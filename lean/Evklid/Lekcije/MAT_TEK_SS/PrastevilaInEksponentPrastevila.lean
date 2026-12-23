/-
vir: content/lessons/MAT-TEK-SS/prastevila-in-eksponent-prastevila.md
sha256: 08f477870154d672a61aaf9fa993e2d010825280811f7ad32609216000c4dbc5
Model: eksponent v_p(n) je `v p n` = največji k, za katerega p^k deli celo število n, z vrednostjo v ℕ∞ (za n = 0 je
∞; povezava z največjim k in z eksponentom v razcepu je `definicija`), zato formule LTE veljajo tudi brez pogojev
a ≠ b (pri p = 2: a ≠ ±b) in n ≠ 0; da so ob teh pogojih vsi eksponenti naravna števila, povesta `lte_pogoji` in
`lte_dva_pogoji`. »Število ničel na koncu zapisa v osnovi b« je `v b n` (tudi za sestavljeno b, npr. `v 10 n`); da je to
res število ničel na koncu seznama števk `Nat.digits b n`, dokažeta `nicle` in `nicle_natanko`; odgovori o
ničlah (tudi 25!, 30!, 100!) so zapisani še neposredno s števkami. Celi del ⌊n/m⌋ je celoštevilsko deljenje `n / m` v ℕ. Neskončna Legendrova vsota je vsota prvih K členov za vsak K z n < p^K (naprej so
členi 0). Enot (piksli) ni.
Ni v Leanu: zgodbe (kalkulator, telefon, fotografija, aplikacije) kot besedilo; risbi stolpcev in simulacija kot slika
(vrednosti stolpcev so dokazane); primerjava z logaritmom; vprašanja in ponujeni odgovori kviza; tabela simbolov;
navodila in ocene dolžine računa.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.PrastevilaInEksponentPrastevila

/-- Eksponent v_p(n): največji k, za katerega p^k ∣ n (∞ za n = 0). -/
noncomputable def v (p : ℕ) (n : ℤ) : ℕ∞ := emultiplicity (p : ℤ) n

/-! ## Orodja -/

/-- v_p(n) = k natanko tedaj, ko p^k ∣ n in p^(k+1) ∤ n.
pomozno -/
theorem v_je {p k : ℕ} {n : ℤ} : v p n = (k : ℕ∞) ↔ (p : ℤ) ^ k ∣ n ∧ ¬ (p : ℤ) ^ (k + 1) ∣ n :=
  emultiplicity_eq_coe

/-- p^k ∣ n natanko tedaj, ko je k ≤ v_p(n).
pomozno -/
theorem v_ge {p k : ℕ} {n : ℤ} : (p : ℤ) ^ k ∣ n ↔ (k : ℕ∞) ≤ v p n := pow_dvd_iff_le_emultiplicity

/-- Eksponent naravnega števila, izražen v naravnih številih.
pomozno -/
theorem v_nat (p n : ℕ) : v p n = emultiplicity p n := Int.natCast_emultiplicity p n

/-- p^k ∣ n v naravnih številih natanko tedaj, ko je k ≤ v_p(n).
pomozno -/
theorem v_ge_nat {p k n : ℕ} : p ^ k ∣ n ↔ (k : ℕ∞) ≤ v p n := by
  rw [v_nat]
  exact pow_dvd_iff_le_emultiplicity

/-- Legendrova formula s K členi.
pomozno -/
theorem legendre {p : ℕ} (hp : p.Prime) {n K : ℕ} (hK : n < p ^ K) :
    v p (Nat.factorial n) = ((∑ k ∈ Finset.Icc 1 K, n / p ^ k : ℕ) : ℕ∞) := by
  have hlog : Nat.log p n < K + 1 := by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · by_contra hc
      have h1 : p ^ (K + 1) ≤ n := Nat.pow_le_of_le_log hn.ne' (by omega)
      have h2 : p ^ K ≤ p ^ (K + 1) := Nat.pow_le_pow_right hp.pos (by omega)
      omega
  rw [v_nat, hp.emultiplicity_factorial hlog]
  congr 1

/-- Legendrova formula z izračunano vsoto.
pomozno -/
theorem legendre_je {p : ℕ} (hp : p.Prime) {n : ℕ} (K : ℕ) {s : ℕ} (hK : n < p ^ K)
    (hs : ∑ k ∈ Finset.Icc 1 K, n / p ^ k = s) : v p (Nat.factorial n) = (s : ℕ∞) := by
  rw [legendre hp hK, hs]

/-- Za tuja q in r je največji k z (qr)^k ∣ n manjši od eksponentov pri q in r.
pomozno -/
theorem v_tuj_produkt {q r : ℕ} (h : Nat.Coprime q r) (n : ℤ) : v (q * r) n = min (v q n) (v r n) := by
  refine ENat.eq_of_forall_natCast_le_iff fun k => ?_
  rw [le_min_iff, ← v_ge, ← v_ge, ← v_ge, Nat.cast_mul, mul_pow]
  have hc : IsCoprime ((q : ℤ) ^ k) ((r : ℤ) ^ k) := (Nat.isCoprime_iff_coprime.2 h).pow
  exact ⟨fun h1 => ⟨(dvd_mul_right _ _).trans h1, (dvd_mul_left _ _).trans h1⟩, fun h1 => hc.mul_dvd h1.1 h1.2⟩

/-- Končnih ničel v desetiškem zapisu je min(v₂, v₅).
pomozno -/
theorem v_deset (n : ℤ) : v 10 n = min (v 2 n) (v 5 n) := v_tuj_produkt (q := 2) (r := 5) (by norm_num) n

/-- V n! je dvojk vsaj toliko kot petic.
pomozno -/
theorem petic_manj (n : ℕ) : v 5 (Nat.factorial n) ≤ v 2 (Nat.factorial n) := by
  have h2 : n < 2 ^ n := Nat.lt_two_pow_self
  have h5 : n < 5 ^ n := h2.trans_le (Nat.pow_le_pow_left (by norm_num) n)
  rw [legendre Nat.prime_five h5, legendre Nat.prime_two h2, Nat.cast_le]
  exact Finset.sum_le_sum fun k _ =>
    Nat.div_le_div_left (Nat.pow_le_pow_left (by norm_num) k) (pow_pos (by norm_num) k)

/-- Ničel na koncu n! je v₅(n!).
pomozno -/
theorem nicle_fakultete (n : ℕ) : v 10 (Nat.factorial n) = v 5 (Nat.factorial n) := by
  rw [v_deset, min_eq_right (petic_manj n)]

/-- LTE za liho praštevilo p.
pomozno -/
theorem lte {p : ℕ} (hp : p.Prime) (hp2 : Odd p) {a b : ℤ} (hab : (p : ℤ) ∣ a - b) (ha : ¬ (p : ℤ) ∣ a) (n : ℕ) :
    v p (a ^ n - b ^ n) = v p (a - b) + v p n := by
  rw [v_nat]
  exact Int.emultiplicity_pow_sub_pow hp hp2 hab ha n

/-- LTE za p = 2 (a, b liha, n sod).
pomozno -/
theorem lte2 {a b : ℤ} (ha : Odd a) (hb : Odd b) {n : ℕ} (hn : Even n) :
    v 2 (a ^ n - b ^ n) = v 2 (a - b) + v 2 (a + b) + v 2 n - 1 := by
  have h1 : (2 : ℤ) ∣ a - b := (ha.sub_odd hb).two_dvd
  have h2 : ¬ (2 : ℤ) ∣ a := by
    rw [← even_iff_two_dvd, Int.not_even_iff_odd]
    exact ha
  have h := Int.two_pow_sub_pow h1 h2 hn
  have h3 : v 2 (a ^ n - b ^ n) + 1 = v 2 (a - b) + v 2 (a + b) + v 2 n := by
    rw [add_comm (v 2 (a - b))]
    exact h
  rw [← h3]
  exact ((ENat.addLECancellable_of_ne_top ENat.one_ne_top).add_tsub_cancel_right).symm

/-- Eksponent praštevila p v razcepu n ≠ 0 je v_p(n).
pomozno -/
theorem v_razcep {p n : ℕ} (hp : p.Prime) (hn : n ≠ 0) : v p n = (n.factorization p : ℕ∞) := by
  rw [v_nat]
  exact emultiplicity_eq_coe.2 ⟨Nat.ordProj_dvd n p, Nat.pow_succ_factorization_not_dvd hn hp⟩

/-- k ≤ v_b(n) natanko tedaj, ko je zadnjih k števk zapisa n v osnovi b ≥ 2 enakih 0 (števke od zadnje naprej).
pomozno -/
theorem nicle {b n : ℕ} (hb : 2 ≤ b) (k : ℕ) :
    (k : ℕ∞) ≤ v b n ↔ ∀ i < k, (Nat.digits b n).getD i 0 = 0 := by
  rw [← v_ge_nat]
  induction k with
  | zero => simp
  | succ k ih =>
    have h : (b ^ (k + 1) ∣ n) ↔ (b ^ k ∣ n ∧ n / b ^ k % b = 0) := by
      constructor
      · rintro ⟨c, rfl⟩
        refine ⟨⟨b * c, by ring⟩, ?_⟩
        rw [pow_succ, mul_assoc, Nat.mul_div_cancel_left _ (pow_pos (by omega) k), Nat.mul_mod_right]
      · rintro ⟨⟨c, rfl⟩, h2⟩
        rw [Nat.mul_div_cancel_left _ (pow_pos (by omega) k)] at h2
        rw [pow_succ]
        exact Nat.mul_dvd_mul_left _ (Nat.dvd_of_mod_eq_zero h2)
    rw [h, ih, ← Nat.getD_digits n k hb]
    constructor
    · rintro ⟨h1, h2⟩ i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h3 | rfl
      · exact h1 i h3
      · exact h2
    · exact fun h1 => ⟨fun i hi => h1 i (by omega), h1 k (by omega)⟩

/-- v_b(n) = m natanko tedaj, ko se zapis n v osnovi b ≥ 2 konča z natanko m ničlami: zadnjih m števk je 0, naslednja
pa ni 0.
pomozno -/
theorem nicle_natanko {b n : ℕ} (hb : 2 ≤ b) (m : ℕ) :
    v b n = m ↔ (∀ i < m, (Nat.digits b n).getD i 0 = 0) ∧ (Nat.digits b n).getD m 0 ≠ 0 := by
  rw [v_je, v_ge, v_ge, nicle hb, nicle hb]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨h1, fun h3 => h2 fun i hi => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h4 | rfl
    · exact h1 i h4
    · exact h3
  · rintro ⟨h1, h2⟩
    exact ⟨h1, fun h3 => h2 (h3 m (by omega))⟩

/-- Desetiški zapis n se konča z natanko m ničlami natanko tedaj, ko je min(v₂(n), v₅(n)) = m.
pomozno -/
theorem nicle_min (n m : ℕ) :
    ((∀ i < m, (Nat.digits 10 n).getD i 0 = 0) ∧ (Nat.digits 10 n).getD m 0 ≠ 0) ↔
      min (v 2 n) (v 5 n) = m := by
  rw [← v_deset]
  exact (nicle_natanko (b := 10) (by norm_num) m).symm

/-- Desetiški zapis n! se konča z natanko m ničlami natanko tedaj, ko je v₅(n!) = m.
pomozno -/
theorem nicle_fakultete_stevke (n m : ℕ) :
    ((∀ i < m, (Nat.digits 10 (Nat.factorial n)).getD i 0 = 0) ∧
      (Nat.digits 10 (Nat.factorial n)).getD m 0 ≠ 0) ↔ v 5 (Nat.factorial n) = m := by
  rw [← nicle_fakultete]
  exact (nicle_natanko (b := 10) (by norm_num) m).symm

/-- Za p ≠ 1 in n ≠ 0 je v_p(n) naravno število (končen).
pomozno -/
theorem v_koncen {p : ℕ} (hp : p ≠ 1) {n : ℤ} (hn : n ≠ 0) : ∃ k : ℕ, v p n = k :=
  ⟨_, (Int.finiteMultiplicity_iff.2 ⟨by simpa using hp, hn⟩).emultiplicity_eq_multiplicity⟩

/-! ## Razlaga 1: eksponent praštevila -/

/-- 25! ima 26 števk.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#stevke
besedilo: »Število ima $26$ števk« -/
theorem stevke : (Nat.digits 10 (Nat.factorial 25)).length = 26 := by
  rw [show Nat.factorial 25 = 15511210043330985984000000 by decide]
  norm_num

/-- 40 → 20 → 10 → 5: trikrat razpolovimo do lihega števila.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#razpolavljanje
besedilo: »$40 \to 20 \to 10 \to 5$, torej trikrat.« -/
theorem razpolavljanje :
    40 = 2 * 20 ∧ 20 = 2 * 10 ∧ 10 = 2 * 5 ∧ ¬ 2 ∣ 5 ∧ v 2 40 = (3 : ℕ) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, v_je.2 (by norm_num)⟩

/-- v_p(n) = m natanko tedaj, ko je m največji k s p^k ∣ n; 40 = 2³·5, v₂(40) = 3, v₅(40) = 1; p ∤ n da v_p(n) = 0;
za praštevilo q in m ≠ 0 je v_q(m) eksponent q v razcepu m.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#definicija
besedilo: »Je največji $k$, za katerega velja $p^k \mid n$. Iz razcepa ga prebereš kar kot eksponent: $40 = 2^3 \cdot 5$, zato $v_2(40) = 3$ in $v_5(40) = 1$. Če $p \nmid n$, je $v_p(n) = 0$.« -/
theorem definicija (p : ℕ) (n : ℤ) :
    (∀ m : ℕ, v p n = m ↔ IsGreatest {k : ℕ | (p : ℤ) ^ k ∣ n} m) ∧ 40 = 2 ^ 3 * 5 ∧ v 2 40 = (3 : ℕ) ∧
      v 5 40 = (1 : ℕ) ∧ (v p n = 0 ↔ ¬ (p : ℤ) ∣ n) ∧
      ∀ q m : ℕ, q.Prime → m ≠ 0 → v q m = (m.factorization q : ℕ∞) := by
  refine ⟨fun m => ?_, by norm_num, v_je.2 (by norm_num), v_je.2 (by norm_num), emultiplicity_eq_zero,
    fun _ _ => v_razcep⟩
  constructor
  · intro h
    refine ⟨(v_je.1 h).1, fun k hk => ?_⟩
    have h1 := v_ge.1 (show (p : ℤ) ^ k ∣ n from hk)
    rw [h] at h1
    exact_mod_cast h1
  · rintro ⟨h1, h2⟩
    refine v_je.2 ⟨h1, fun h3 => ?_⟩
    have := h2 (show m + 1 ∈ {k : ℕ | (p : ℤ) ^ k ∣ n} from h3)
    omega

example := (definicija 2 40).2.2.2.2.2 3 45 Nat.prime_three (by norm_num)

/-- Tabela: 45 = 3²·5, 96 = 2⁵·3, 1024 = 2^10; v₂ je 3, 0, 5, 10; le 45 je liho. Dvojiški zapis 96 je 1100000
(števke od zadnje naprej 0, 0, 0, 0, 0, 1, 1); desetiški zapis n (zadnje števke) ima natanko min(v₂(n), v₅(n)) ničel na koncu.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#tabela-in-nicle
besedilo: »Stolpec »ali« loči samo $45$ od ostalih. Stolpec $v_2$ loči vsa štiri števila. Telefon računa dvojiško: $96 = 1100000_2$ se konča s petimi ničlami, ker je $v_2(96) = 5$. V desetiškem zapisu potrebuje vsaka ničla en faktor $2$ in en faktor $5$, zato je ničel na koncu $\min(v_2(n), v_5(n))$.« -/
theorem tabela_in_nicle :
    (2 ∣ 40 ∧ ¬ 2 ∣ 45 ∧ 2 ∣ 96 ∧ 2 ∣ 1024) ∧ (45 = 3 ^ 2 * 5 ∧ 96 = 2 ^ 5 * 3 ∧ 1024 = 2 ^ 10) ∧
      v 2 40 = (3 : ℕ) ∧ v 2 45 = (0 : ℕ) ∧ v 2 96 = (5 : ℕ) ∧ v 2 1024 = (10 : ℕ) ∧
      Nat.digits 2 96 = [0, 0, 0, 0, 0, 1, 1] ∧
      (∀ n : ℤ, v 10 n = min (v 2 n) (v 5 n)) ∧
      ∀ n m : ℕ, ((∀ i < m, (Nat.digits 10 n).getD i 0 = 0) ∧ (Nat.digits 10 n).getD m 0 ≠ 0) ↔
        min (v 2 n) (v 5 n) = m :=
  ⟨by norm_num, by norm_num, v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num),
    v_je.2 (by norm_num), by norm_num, v_deset, nicle_min⟩

example := ((tabela_in_nicle.2.2.2.2.2.2.2.2 100 2).2 (by rw [← v_deset]; exact v_je.2 (by norm_num))).1 1 (by norm_num)

/-! ## Razlaga 2: pravila -/

/-- v_p(ab) = v_p(a) + v_p(b) za praštevilo p.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#produkt
besedilo: »$$v_p(ab) = v_p(a) + v_p(b)$$« -/
theorem produkt {p : ℕ} (hp : p.Prime) (a b : ℤ) : v p (a * b) = v p a + v p b :=
  emultiplicity_mul (Nat.prime_iff_prime_int.1 hp)

example := produkt Nat.prime_two 40 24

/-- Za vsoto velja le v_p(a + b) ≥ min(v_p(a), v_p(b)); enakost velja, če sta eksponenta različna.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#vsota
besedilo: »Za vsoto takega pravila ni. Velja le $v_p(a + b) \ge \min(v_p(a), v_p(b))$, z enakostjo, kadar sta eksponenta različna.« -/
theorem vsota (p : ℕ) (a b : ℤ) :
    v 2 (1 + 1) ≠ v 2 1 + v 2 1 ∧ v p (a + b) ≥ min (v p a) (v p b) ∧
      (v p a ≠ v p b → v p (a + b) = min (v p a) (v p b)) := by
  refine ⟨?_, min_le_emultiplicity_add, emultiplicity_add_eq_min⟩
  have h1 : v 2 1 = (0 : ℕ) := v_je.2 (by norm_num)
  have h2 : v 2 (1 + 1) = (1 : ℕ) := v_je.2 (by norm_num)
  rw [h1, h2]
  norm_num

example := (vsota 2 40 1).2.2 (by
  have h1 : v 2 40 = (3 : ℕ) := v_je.2 (by norm_num)
  have h2 : v 2 1 = (0 : ℕ) := v_je.2 (by norm_num)
  rw [h1, h2]
  norm_num)

/-- a ∣ b natanko tedaj, ko je v_p(a) ≤ v_p(b) za vsa praštevila p; D(a, b) ima manjši, najmanjši skupni večkratnik
pa večji eksponent (a, b naravni).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#deljivost-d-v
besedilo: »$a \mid b$ natanko tedaj, ko je $v_p(a) \le v_p(b)$ za vsako praštevilo $p$. Pri največjem skupnem delitelju $D(a, b)$ vzameš manjši eksponent vsakega praštevila, pri najmanjšem skupnem večkratniku $v(a, b)$ (ne zamenjaj ga z $v_p$) pa večjega.« -/
theorem deljivost_D_v {q : ℕ} (hq : q.Prime) (a b : ℕ) :
    (a ∣ b ↔ ∀ p : ℕ, p.Prime → v p a ≤ v p b) ∧ v q (Nat.gcd a b) = min (v q a) (v q b) ∧
      v q (Nat.lcm a b) = max (v q a) (v q b) := by
  have hg : v q (Nat.gcd a b) = min (v q a) (v q b) := by
    refine ENat.eq_of_forall_natCast_le_iff fun k => ?_
    rw [le_min_iff, ← v_ge_nat, ← v_ge_nat, ← v_ge_nat, Nat.dvd_gcd_iff]
  refine ⟨?_, hg, ?_⟩
  · rw [Nat.dvd_iff_prime_pow_dvd_dvd]
    constructor
    · intro h p hp
      rw [v_nat, v_nat, emultiplicity_le_emultiplicity_iff]
      exact fun k => h p k hp
    · intro h p k hp hk
      exact v_ge_nat.2 ((v_ge_nat.1 hk).trans (h p hp))
  · rcases eq_or_ne (min (v q a) (v q b)) ⊤ with ht | ht
    · have h1 : v q a = ⊤ := top_le_iff.1 (ht ▸ min_le_left _ _)
      have h2 : v q a ≤ v q (Nat.lcm a b) := by
        rw [v_nat, v_nat]
        exact emultiplicity_le_emultiplicity_of_dvd_right (Nat.dvd_lcm_left a b)
      rw [h1] at h2 ⊢
      rw [top_le_iff.1 h2, max_eq_left le_top]
    · have h1 : v q (Nat.gcd a b) + v q (Nat.lcm a b) = v q a + v q b := by
        rw [← produkt hq, ← produkt hq, ← Nat.cast_mul, ← Nat.cast_mul, Nat.gcd_mul_lcm]
      rw [hg, ← min_add_max (v q a)] at h1
      exact (ENat.addLECancellable_of_ne_top ht).inj_right.1 h1

example := (deljivost_D_v Nat.prime_two 4 8).1.1 (by norm_num) 2 Nat.prime_two

/-- Premisli: v₂(40) = v₂(24) = 3, a 40 + 24 = 64 = 2⁶, v₂(64) = 6; 2³·5 + 2³·3 = 2³·8.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#poravna
besedilo: »Ni: $40 + 24 = 64 = 2^6$, torej $v_2(64) = 6$. Pri enakih eksponentih se vsota lahko »poravna«: $2^3 \cdot 5 + 2^3 \cdot 3 = 2^3 \cdot 8$.« -/
theorem poravna :
    40 + 24 = 64 ∧ 64 = 2 ^ 6 ∧ v 2 64 = (6 : ℕ) ∧ v 2 40 = (3 : ℕ) ∧ v 2 24 = (3 : ℕ) ∧
      2 ^ 3 * 5 + 2 ^ 3 * 3 = 2 ^ 3 * 8 :=
  ⟨by norm_num, by norm_num, v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num), by norm_num⟩

/-- Podatek naloge: v₂(40) = 3 in v₂(24) = 3.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#enaka-eksponenta
besedilo: »Velja $v_2(40) = 3$ in $v_2(24) = 3$.« -/
theorem enaka_eksponenta : v 2 40 = (3 : ℕ) ∧ v 2 24 = (3 : ℕ) := ⟨poravna.2.2.2.1, poravna.2.2.2.2.1⟩

/-! ## Razlaga 3: Legendrova formula -/

/-- ⌊x⌋ je največje celo število, ki ni večje od x; ⌊7,8⌋ = 7; ⌊n/m⌋ je število večkratnikov m med 1 in n.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#celi-del
besedilo: »$\lfloor x \rfloor$ je **celi del** (spodnji), največje celo število, ki ni večje od $x$, na primer $\lfloor 7{,}8 \rfloor = 7$. Število $\lfloor n/m \rfloor$ pove, koliko večkratnikov $m$ je med $1$ in $n$.« -/
theorem celi_del :
    (∀ x : ℝ, IsGreatest {z : ℤ | (z : ℝ) ≤ x} ⌊x⌋) ∧ ⌊(78 / 10 : ℝ)⌋ = 7 ∧
      ∀ n m : ℕ, ⌊(n : ℚ) / m⌋ = ((n / m : ℕ) : ℤ) ∧ n / m = ((Finset.Ioc 0 n).filter fun x => m ∣ x).card := by
  refine ⟨fun x => ⟨Int.floor_le x, fun z hz => Int.le_floor.2 hz⟩, ?_, fun n m => ⟨?_, ?_⟩⟩
  · rw [Int.floor_eq_iff]
    norm_num
  · rw [Rat.floor_natCast_div_natCast]
    norm_cast
  · rw [Nat.Ioc_filter_dvd_card_eq_div]

/-- v₅(25!): večkratnikov 5 je 25/5 = 5, večkratnikov 25 je 25/25 = 1, skupaj 6.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#po-plasteh
besedilo: »Vsak večkratnik $5$ prispeva eno petico, takih je $\lfloor 25/5 \rfloor = 5$. Vsak večkratnik $25$ prispeva še drugo, takih je $\lfloor 25/25 \rfloor = 1$. Skupaj $6$.« -/
theorem po_plasteh :
    ((Finset.Ioc 0 25).filter fun x => 5 ∣ x).card = 25 / 5 ∧ 25 / 5 = 5 ∧
      ((Finset.Ioc 0 25).filter fun x => 25 ∣ x).card = 25 / 25 ∧ 25 / 25 = 1 ∧ 5 + 1 = 6 ∧
      v 5 (Nat.factorial 25) = (6 : ℕ) :=
  ⟨by decide, by norm_num, by decide, by norm_num, by norm_num,
    legendre_je Nat.prime_five 3 (by norm_num) (by decide)⟩

/-- Legendrova formula: v_p(n!) = ⌊n/p⌋ + ⌊n/p²⌋ + ⌊n/p³⌋ + …; vsota prvih K členov za vsak K z n < p^K.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#legendrova-formula
besedilo: »$$v_p(n!) = \left\lfloor \frac{n}{p} \right\rfloor + \left\lfloor \frac{n}{p^2} \right\rfloor + \left\lfloor \frac{n}{p^3} \right\rfloor + \dots$$« -/
theorem legendrova_formula {p : ℕ} (hp : p.Prime) {n K : ℕ} (hK : n < p ^ K) :
    v p (Nat.factorial n) = ((∑ k ∈ Finset.Icc 1 K, n / p ^ k : ℕ) : ℕ∞) := legendre hp hK

example := legendrova_formula Nat.prime_five (n := 25) (K := 3) (by norm_num)

/-- Ko je p^k > n, so ta in vsi naslednji členi 0.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#vsota-se-ustavi
besedilo: »Vsota se ustavi, ko je $p^k > n$; naprej so vsi členi $0$.« -/
theorem vsota_se_ustavi {p n k : ℕ} (hp : p.Prime) (hk : p ^ k > n) (j : ℕ) (hj : k ≤ j) : n / p ^ j = 0 :=
  Nat.div_eq_of_lt (lt_of_lt_of_le hk (Nat.pow_le_pow_right hp.pos hj))

example := vsota_se_ustavi (p := 5) (n := 25) (k := 3) Nat.prime_five (by norm_num) 4 (by norm_num)

/-- 25!: dvojk 12 + 6 + 3 + 1 = 22, petic 5 + 1 = 6, ničel 6; v vsakem n! je dvojk vsaj toliko kot petic, zato je
ničel na koncu n! kar v₅(n!); to velja za števke: zadnjih 6 števk 25! je 0, sedma ne.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#uganka
besedilo: »Dvojk je v $25!$ $12 + 6 + 3 + 1 = 22$, petic $5 + 1 = 6$. Par $2 \cdot 5$ sestaviš le šestkrat, zato se $25!$ konča s $6$ ničlami. V vsakem $n!$ je dvojk vsaj toliko kot petic, zato je ničel na koncu $n!$ kar $v_5(n!)$.« -/
theorem uganka :
    12 + 6 + 3 + 1 = 22 ∧ v 2 (Nat.factorial 25) = (22 : ℕ) ∧ 5 + 1 = 6 ∧ v 5 (Nat.factorial 25) = (6 : ℕ) ∧
      v 10 (Nat.factorial 25) = (6 : ℕ) ∧
      (∀ n : ℕ, v 5 (Nat.factorial n) ≤ v 2 (Nat.factorial n) ∧
        v 10 (Nat.factorial n) = v 5 (Nat.factorial n)) ∧
      ((∀ i < 6, (Nat.digits 10 (Nat.factorial 25)).getD i 0 = 0) ∧
      (Nat.digits 10 (Nat.factorial 25)).getD 6 0 ≠ 0) ∧
      ∀ n m : ℕ, ((∀ i < m, (Nat.digits 10 (Nat.factorial n)).getD i 0 = 0) ∧
        (Nat.digits 10 (Nat.factorial n)).getD m 0 ≠ 0) ↔ v 5 (Nat.factorial n) = m :=
  ⟨by norm_num, legendre_je Nat.prime_two 5 (by norm_num) (by decide), by norm_num, po_plasteh.2.2.2.2.2,
    by rw [nicle_fakultete]; exact po_plasteh.2.2.2.2.2, fun n => ⟨petic_manj n, nicle_fakultete n⟩,
    (nicle_fakultete_stevke 25 6).2 po_plasteh.2.2.2.2.2, nicle_fakultete_stevke⟩

example := uganka.2.2.2.2.2.2.1.1 5 (by norm_num)

/-- Simulacija: v₅(25) = 2, v₅(24!) = 4, v₅(25!) = 6 = 4 + 2.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#simulacija
besedilo: »polje $25$ dobi dve piki, vsota pa skoči za $2$, ne za $1$.« -/
theorem simulacija :
    v 5 25 = (2 : ℕ) ∧ v 5 (Nat.factorial 24) = (4 : ℕ) ∧ v 5 (Nat.factorial 25) = (6 : ℕ) ∧ 6 = 4 + 2 :=
  ⟨v_je.2 (by norm_num), legendre_je Nat.prime_five 2 (by norm_num) (by decide), po_plasteh.2.2.2.2.2, by norm_num⟩

/-- Premisli: s p = 6 bi dobili 12/6 = 2, pravi odgovor je 5: v₂(12!) = 6 + 3 + 1 = 10, v₃(12!) = 4 + 1 = 5, največji
k s 6^k ∣ 12! je 5.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#sest-in-dvanajst
besedilo: »Formula bi dala $\lfloor 12/6 \rfloor = 2$, pravi odgovor pa je $5$. Faktorja $2$ in $3$ v številu $6$ lahko prideta iz različnih števil, na primer $2$ iz $4$ in $3$ iz $9$. Pravilno: $v_2(12!) = 6 + 3 + 1 = 10$ in $v_3(12!) = 4 + 1 = 5$, torej je največja potenca $6^5$.« -/
theorem sest_in_dvanajst :
    ∑ k ∈ Finset.Icc 1 2, 12 / 6 ^ k = 2 ∧ 12 / 6 = 2 ∧ (2 ∣ 4 ∧ 3 ∣ 9 ∧ ¬ 6 ∣ 4 ∧ ¬ 6 ∣ 9) ∧ 6 + 3 + 1 = 10 ∧
      v 2 (Nat.factorial 12) = (10 : ℕ) ∧ 4 + 1 = 5 ∧ v 3 (Nat.factorial 12) = (5 : ℕ) ∧
      6 ^ 5 ∣ Nat.factorial 12 ∧ ¬ 6 ^ 6 ∣ Nat.factorial 12 :=
  ⟨by decide, by norm_num, by norm_num, by norm_num, legendre_je Nat.prime_two 4 (by norm_num) (by decide),
    by norm_num, legendre_je Nat.prime_three 3 (by norm_num) (by decide), by decide, by decide⟩

/-! ## Razlaga 4: LTE -/

/-- 3 ∣ 4^n − 1, ker je 4 ≡ 1 (mod 3).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kongruenca-stiri
besedilo: »Kongruence povedo, da $3 \mid 4^n - 1$, ker $4 \equiv 1 \pmod 3$.« -/
theorem kongruenca_stiri (n : ℕ) : 4 ≡ 1 [ZMOD 3] ∧ (3 : ℤ) ∣ 4 ^ n - 1 := by
  have h : 4 ≡ 1 [ZMOD 3] := by decide
  have h1 := (h.pow n).symm.dvd
  rw [one_pow] at h1
  exact ⟨h, h1⟩

/-- Tabela: 4^n − 1 je 3, 15, 63, 262143 pri n = 1, 2, 3, 9; v₃(4^n − 1) = 1 + v₃(n), 1 = v₃(4 − 1).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#tabela-stiri
besedilo: »Zadnji stolpec je vedno za $1$ večji od tretjega, $1$ pa je ravno $v_3(4 - 1)$.« -/
theorem tabela_stiri :
    ((4 : ℤ) ^ 1 - 1 = 3 ∧ (4 : ℤ) ^ 2 - 1 = 15 ∧ (4 : ℤ) ^ 3 - 1 = 63 ∧ (4 : ℤ) ^ 9 - 1 = 262143) ∧
      (v 3 3 = (1 : ℕ) ∧ v 3 15 = (1 : ℕ) ∧ v 3 63 = (2 : ℕ) ∧ v 3 262143 = (3 : ℕ)) ∧
      (v 3 1 = (0 : ℕ) ∧ v 3 2 = (0 : ℕ) ∧ v 3 9 = (2 : ℕ)) ∧ v 3 (4 - 1) = (1 : ℕ) ∧
      ∀ n : ℕ, v 3 (4 ^ n - 1) = v 3 (4 - 1) + v 3 n := by
  refine ⟨by norm_num, ⟨v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num)⟩,
    ⟨v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num)⟩, v_je.2 (by norm_num), fun n => ?_⟩
  have := lte Nat.prime_three (by decide) (a := 4) (b := 1) (by norm_num) (by norm_num) n
  rwa [one_pow] at this

/-- LTE: za liho praštevilo p, p ∣ a − b, p ∤ a, p ∤ b in vsak naravni n je v_p(a^n − b^n) = v_p(a − b) + v_p(n).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#lte
besedilo: »$$v_p(a^n - b^n) = v_p(a - b) + v_p(n)$$« -/
theorem lte_formula {p : ℕ} (hp : p.Prime) (hp2 : Odd p) {a b : ℤ} (hab : (p : ℤ) ∣ a - b)
    (ha : ¬ (p : ℤ) ∣ a) (_hb : ¬ (p : ℤ) ∣ b) (n : ℕ) : v p (a ^ n - b ^ n) = v p (a - b) + v p n :=
  lte hp hp2 hab ha n

example := lte_formula Nat.prime_three (by decide) (a := 7) (b := 1) (by norm_num) (by norm_num) (by norm_num) 81

/-- LTE s pogoji iz lekcije (a ≠ b, n ≥ 1): vsi trije eksponenti so naravna števila in x + y je eksponent a^n − b^n.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#lte-pogoji
besedilo: »Naj bo $p$ **liho** praštevilo, $a \ne b$, $p \mid a - b$, $p \nmid a$ in $p \nmid b$. Potem za vsak naravni $n$ velja« -/
theorem lte_pogoji {p : ℕ} (hp : p.Prime) (hp2 : Odd p) {a b : ℤ} (hne : a ≠ b) (hab : (p : ℤ) ∣ a - b)
    (ha : ¬ (p : ℤ) ∣ a) (hb : ¬ (p : ℤ) ∣ b) {n : ℕ} (hn : 0 < n) :
    ∃ x y : ℕ, v p (a - b) = x ∧ v p n = y ∧ v p (a ^ n - b ^ n) = ((x + y : ℕ) : ℕ∞) := by
  obtain ⟨x, hx⟩ := v_koncen hp.ne_one (sub_ne_zero.2 hne)
  obtain ⟨y, hy⟩ := v_koncen hp.ne_one (n := (n : ℤ)) (by exact_mod_cast hn.ne')
  exact ⟨x, y, hx, hy, by rw [lte_formula hp hp2 hab ha hb, hx, hy, Nat.cast_add]⟩

example := lte_pogoji Nat.prime_three (by decide) (a := 7) (b := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (n := 81) (by norm_num)

/-- Zakaj LTE: a^n − b^n = (a − b)·∑ a^i b^(n−1−i); drugi oklepaj je ≡ n·a^(n−1) (mod p); če p ∤ n, ni deljiv s p; pri
n = p (p lih) je deljiv s p natanko enkrat.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#zakaj-lte
besedilo: »Razcepimo $a^n - b^n = (a - b)(a^{n-1} + a^{n-2}b + \dots + b^{n-1})$. Ker je $a \equiv b \pmod p$, je drugi oklepaj kongruenten $n a^{n-1}$ po modulu $p$. Če $p \nmid n$, ne prinese nobenega $p$. Pri $n = p$ prinese natanko enega« -/
theorem zakaj_lte {p : ℕ} (hp : p.Prime) (hp2 : Odd p) {a b : ℤ} (hab : (p : ℤ) ∣ a - b) (ha : ¬ (p : ℤ) ∣ a)
    (n : ℕ) :
    a ^ n - b ^ n = (a - b) * ∑ i ∈ Finset.range n, a ^ i * b ^ (n - 1 - i) ∧
      ∑ i ∈ Finset.range n, a ^ i * b ^ (n - 1 - i) ≡ n * a ^ (n - 1) [ZMOD p] ∧
      (¬ p ∣ n → v p (∑ i ∈ Finset.range n, a ^ i * b ^ (n - 1 - i)) = 0) ∧
      v p (∑ i ∈ Finset.range p, a ^ i * b ^ (p - 1 - i)) = 1 := by
  refine ⟨?_, ?_, fun hn => ?_, emultiplicity_geom_sum₂_eq_one (Nat.prime_iff_prime_int.1 hp) hp2 hab ha⟩
  · rw [mul_comm, geom_sum₂_mul]
  · rw [← ZMod.intCast_eq_intCast_iff]
    have h : (b : ZMod p) = (a : ZMod p) := (ZMod.intCast_eq_intCast_iff_dvd_sub b a p).2 hab
    push_cast
    rw [h, Finset.sum_congr rfl (fun i hi => ?_), Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    rw [← pow_add]
    congr 1
    have := Finset.mem_range.1 hi
    omega
  · refine emultiplicity_eq_zero.2 (not_dvd_geom_sum₂ (Nat.prime_iff_prime_int.1 hp) hab ha ?_)
    exact fun h => hn (by exact_mod_cast h)

example := (zakaj_lte Nat.prime_three (by decide) (a := 7) (b := 1) (by norm_num) (by norm_num) 2).2.2.1
  (by norm_num)

/-- LTE za p = 2: liha a, b in sod n.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#lte-dva
besedilo: »$$v_2(a^n - b^n) = v_2(a - b) + v_2(a + b) + v_2(n) - 1$$« -/
theorem lte_dva {a b : ℤ} (ha : Odd a) (hb : Odd b) {n : ℕ} (hn : Even n) :
    v 2 (a ^ n - b ^ n) = v 2 (a - b) + v 2 (a + b) + v 2 n - 1 := lte2 ha hb hn

example := lte_dva (a := 3) (b := 1) (n := 64) (by decide) (by decide) (by decide)

/-- LTE za p = 2 s pogoji iz lekcije (a, b liha, a ≠ b, a ≠ −b, n sod in n ≥ 1): vsi eksponenti so naravna števila.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#lte-dva-pogoji
besedilo: »Za liha $a$, $b$ (kjer je $a \ne \pm b$) in sod $n$ velja« -/
theorem lte_dva_pogoji {a b : ℤ} (ha : Odd a) (hb : Odd b) (h1 : a ≠ b) (h2 : a ≠ -b) {n : ℕ} (hn : Even n)
    (h0 : 0 < n) :
    ∃ x y t : ℕ, v 2 (a - b) = x ∧ v 2 (a + b) = y ∧ v 2 n = t ∧ v 2 (a ^ n - b ^ n) = ((x + y + t - 1 : ℕ) : ℕ∞) := by
  obtain ⟨x, hx⟩ := v_koncen (p := 2) (by norm_num) (sub_ne_zero.2 h1)
  obtain ⟨y, hy⟩ := v_koncen (p := 2) (n := a + b) (by norm_num) (fun h => h2 (eq_neg_of_add_eq_zero_left h))
  obtain ⟨t, ht⟩ := v_koncen (p := 2) (n := (n : ℤ)) (by norm_num) (by exact_mod_cast h0.ne')
  refine ⟨x, y, t, hx, hy, ht, ?_⟩
  rw [lte2 ha hb hn, hx, hy, ht]
  push_cast
  rfl

example := lte_dva_pogoji (a := 3) (b := 1) (n := 64) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

/-- Pri lihem n (a, b liha) je v₂(a^n − b^n) = v₂(a − b); pri 2^n − 1 in p = 3 pogoj ne velja (3 ∤ 2 − 1) in formula
odpove: v₃(2² − 1) = 1 ≠ v₃(2 − 1) + v₃(2) = 0.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#lih-eksponent
besedilo: »Pri lihem $n$ pa je $v_2(a^n - b^n) = v_2(a - b)$. Pogoje vedno preveri: pri $2^n - 1$ in $p = 3$ LTE ne velja, ker $3 \nmid 2 - 1$.« -/
theorem lih_eksponent {a b : ℤ} (ha : Odd a) (hb : Odd b) {n : ℕ} (hn : Odd n) :
    v 2 (a ^ n - b ^ n) = v 2 (a - b) ∧ ¬ (3 : ℤ) ∣ 2 - 1 ∧ v 3 (2 ^ 2 - 1) = (1 : ℕ) ∧ v 3 (2 - 1) = (0 : ℕ) ∧
      v 3 2 = (0 : ℕ) := by
  refine ⟨?_, by norm_num, v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num)⟩
  refine emultiplicity_pow_sub_pow_of_prime Int.prime_two (ha.sub_odd hb).two_dvd ?_ ?_
  · rw [← even_iff_two_dvd, Int.not_even_iff_odd]
    exact ha
  · rw [← even_iff_two_dvd, Int.not_even_iff_odd]
    exact_mod_cast hn

example := lih_eksponent (a := 5) (b := 3) (n := 3) (by decide) (by decide) (by decide)

/-! ## Primer 1 -/

/-- Primer 1, formula: Legendrova formula za p = 2 (vsota K členov, n < 2^K; prvi členi so n/2, n/4, n/8).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-1-formula
besedilo: »$v_2(n!) = \left\lfloor \frac{n}{2} \right\rfloor + \left\lfloor \frac{n}{4} \right\rfloor + \left\lfloor \frac{n}{8} \right\rfloor + \dots$« -/
theorem primer1_formula {n K : ℕ} (hK : n < 2 ^ K) :
    v 2 (Nat.factorial n) = ((∑ k ∈ Finset.Icc 1 K, n / 2 ^ k : ℕ) : ℕ∞) ∧ 2 ^ 1 = 2 ∧ 2 ^ 2 = 4 ∧ 2 ^ 3 = 8 :=
  ⟨legendre Nat.prime_two hK, by norm_num⟩

example := primer1_formula (n := 100) (K := 7) (by norm_num)

/-- Primer 1, 1. korak: zadnjih k števk dvojiškega zapisa n je 0 natanko tedaj, ko 2^k ∣ n (vsaka ničla je en faktor
2), zato je ničel na koncu natanko v₂(n), pri 100! torej v₂(100!).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-1-nicle
besedilo: »Vsaka ničla na koncu dvojiškega zapisa je en faktor $2$, zato iščemo $v_2(100!)$.« -/
theorem primer1_nicle (n : ℕ) :
    (∀ k : ℕ, (∀ i < k, (Nat.digits 2 n).getD i 0 = 0) ↔ 2 ^ k ∣ n) ∧
      ∀ m : ℕ, ((∀ i < m, (Nat.digits 2 n).getD i 0 = 0) ∧ (Nat.digits 2 n).getD m 0 ≠ 0) ↔ v 2 n = m :=
  ⟨fun k => by rw [v_ge_nat, nicle le_rfl], fun m => (nicle_natanko le_rfl m).symm⟩

example := (primer1_nicle (Nat.factorial 100)).2 97

/-- Primer 1, 2. korak: plasti 50, 25, 12, 6, 3, 1.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-1-plasti
besedilo: »Plasti: $\lfloor 100/2 \rfloor = 50$, $\lfloor 100/4 \rfloor = 25$, $\lfloor 100/8 \rfloor = 12$, $\lfloor 100/16 \rfloor = 6$, $\lfloor 100/32 \rfloor = 3$, $\lfloor 100/64 \rfloor = 1$.« -/
theorem primer1_plasti :
    100 / 2 = 50 ∧ 100 / 4 = 25 ∧ 100 / 8 = 12 ∧ 100 / 16 = 6 ∧ 100 / 32 = 3 ∧ 100 / 64 = 1 := by norm_num

/-- Primer 1, 3. korak: 128 = 2⁷ > 100, naprej so členi 0.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-1-konec
besedilo: »Ker je $128 > 100$, so naslednji členi $0$.« -/
theorem primer1_konec (j : ℕ) : 128 > 100 ∧ 128 = 2 ^ 7 ∧ 100 / 2 ^ (7 + j) = 0 :=
  ⟨by norm_num, by norm_num, vsota_se_ustavi Nat.prime_two (k := 7) (by norm_num) _ (by omega)⟩

/-- Primer 1, 4. korak: v₂(100!) = 97.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-1-vsota
besedilo: »Seštejemo: $50 + 25 + 12 + 6 + 3 + 1 = 97$.« -/
theorem primer1_vsota : 50 + 25 + 12 + 6 + 3 + 1 = 97 ∧ v 2 (Nat.factorial 100) = (97 : ℕ) :=
  ⟨by norm_num, legendre_je Nat.prime_two 7 (by norm_num) (by decide)⟩

/-- Primer 1, odgovor: 2^97 deli 100!, 2^98 ne; zadnjih 97 dvojiških števk 100! je 0, naslednja ni 0.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-1
besedilo: »Odgovor: dvojiški zapis $100!$ se konča s $97$ ničlami.« -/
theorem primer1 :
    ((2 : ℤ) ^ 97 ∣ (Nat.factorial 100 : ℕ) ∧ ¬ (2 : ℤ) ^ (97 + 1) ∣ (Nat.factorial 100 : ℕ)) ∧
      (∀ i < 97, (Nat.digits 2 (Nat.factorial 100)).getD i 0 = 0) ∧
      (Nat.digits 2 (Nat.factorial 100)).getD 97 0 ≠ 0 :=
  ⟨v_je.1 primer1_vsota.2, (nicle_natanko le_rfl 97).1 primer1_vsota.2⟩

example := primer1.2.1 5 (by norm_num)

/-! ## Primer 2 -/

/-- v₂(50!) = 47.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-2-dvojke
besedilo: »$v_2(50!) = 25 + 12 + 6 + 3 + 1 = 47$.« -/
theorem primer2_dvojke : v 2 (Nat.factorial 50) = ((25 + 12 + 6 + 3 + 1 : ℕ) : ℕ∞) ∧ 25 + 12 + 6 + 3 + 1 = 47 :=
  ⟨legendre_je Nat.prime_two 6 (by norm_num) (by decide), by norm_num⟩

/-- v₃(50!) = 22.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-2-trojke
besedilo: »$v_3(50!) = 16 + 5 + 1 = 22$.« -/
theorem primer2_trojke : v 3 (Nat.factorial 50) = ((16 + 5 + 1 : ℕ) : ℕ∞) ∧ 16 + 5 + 1 = 22 :=
  ⟨legendre_je Nat.prime_three 4 (by norm_num) (by decide), by norm_num⟩

/-- 12^k ∣ n natanko tedaj, ko 2^(2k) ∣ n in 3^k ∣ n.
pomozno -/
theorem dvanajst_potenca (k n : ℕ) : 12 ^ k ∣ n ↔ 2 ^ (2 * k) ∣ n ∧ 3 ^ k ∣ n := by
  rw [show 12 ^ k = 2 ^ (2 * k) * 3 ^ k by rw [pow_mul, ← mul_pow]; norm_num]
  have hc : Nat.Coprime (2 ^ (2 * k)) (3 ^ k) := Nat.Coprime.pow _ _ (by norm_num)
  exact ⟨fun h => ⟨(dvd_mul_right _ _).trans h, (dvd_mul_left _ _).trans h⟩, fun h => hc.mul_dvd_of_dvd_of_dvd h.1 h.2⟩

/-- Primer 2, formula: 12^k ∣ 50! natanko tedaj, ko je 2k ≤ v₂(50!) in k ≤ v₃(50!).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-2-formula
besedilo: »$12^k \mid 50!$ natanko tedaj, ko je $2k \le v_2(50!)$ in $k \le v_3(50!)$« -/
theorem primer2_formula (k : ℕ) :
    12 ^ k ∣ Nat.factorial 50 ↔
      ((2 * k : ℕ) : ℕ∞) ≤ v 2 (Nat.factorial 50) ∧ (k : ℕ∞) ≤ v 3 (Nat.factorial 50) := by
  rw [dvanajst_potenca, v_ge_nat, v_ge_nat]

/-- Primer 2, 1. korak: 12 = 2²·3 ni praštevilo; v₂(12^k) = 2k, v₃(12^k) = k.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-2-razcep
besedilo: »Za $12$ Legendrove formule ne smemo uporabiti, ker ni praštevilo. Razcep da $v_2(12^k) = 2k$ in $v_3(12^k) = k$.« -/
theorem primer2_razcep (k : ℕ) :
    ¬ Nat.Prime 12 ∧ 12 = 2 ^ 2 * 3 ∧ v 2 (12 ^ k) = ((2 * k : ℕ) : ℕ∞) ∧ v 3 (12 ^ k) = (k : ℕ∞) := by
  have h2 : v 2 12 = (2 : ℕ) := v_je.2 (by norm_num)
  have h3 : v 3 12 = (1 : ℕ) := v_je.2 (by norm_num)
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩
  · have h : v 2 (12 ^ k) = k * v 2 12 := emultiplicity_pow Int.prime_two
    rw [h, h2, mul_comm 2 k, Nat.cast_mul]
  · have h : v 3 (12 ^ k) = k * v 3 12 := emultiplicity_pow Int.prime_three
    rw [h, h3, Nat.cast_one, mul_one]

/-- Primer 2, 4. korak: 2k ≤ 47 pomeni k ≤ 23, trojke dajo k ≤ 22.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-2-pogoja
besedilo: »Iz $2k \le 47$ sledi $k \le 23$, iz trojk pa $k \le 22$.« -/
theorem primer2_pogoja (k : ℕ) :
    (2 * k ≤ 47 ↔ k ≤ 23) ∧ (3 ^ k ∣ Nat.factorial 50 ↔ k ≤ 22) := by
  refine ⟨by omega, ?_⟩
  rw [v_ge_nat, primer2_trojke.1, Nat.cast_le]

/-- Primer 2, 5. korak: oba pogoja hkrati veljata natanko za k ≤ 22; največji k s 12^k ∣ 50! je 22.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-2-strozji
besedilo: »Veljati morata oba pogoja, zato odloča strožji: $k = 22$.« -/
theorem primer2_strozji :
    (∀ k : ℕ, 12 ^ k ∣ Nat.factorial 50 ↔ k ≤ 23 ∧ k ≤ 22) ∧ IsGreatest {k : ℕ | 12 ^ k ∣ Nat.factorial 50} 22 := by
  have h : ∀ k : ℕ, 12 ^ k ∣ Nat.factorial 50 ↔ k ≤ 23 ∧ k ≤ 22 := by
    intro k
    rw [primer2_formula, primer2_dvojke.1, primer2_trojke.1, Nat.cast_le, Nat.cast_le]
    omega
  exact ⟨h, (h 22).2 (by norm_num), fun k hk => ((h k).1 hk).2⟩

/-- Primer 2, odgovor: največji k je 22; dvojk (47) je več kot dvakrat toliko kot trojk (22).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-2
besedilo: »Odgovor: največji $k$ je $22$. Ozko grlo so trojke, čeprav je dvojk več kot dvakrat toliko.« -/
theorem primer2 : IsGreatest {k : ℕ | 12 ^ k ∣ Nat.factorial 50} 22 ∧ 22 < 23 ∧ 2 * 22 < 47 :=
  ⟨primer2_strozji.2, by norm_num, by norm_num⟩

/-! ## Primer 3 -/

/-- Primer 3, formula: LTE (p praštevilo, liho, p ∣ a − b, p ∤ ab); velja tudi pri a = b, ko sta obe strani ∞.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-3-formula
besedilo: »$v_p(a^n - b^n) = v_p(a - b) + v_p(n)$, če je $p$ liho, $a \ne b$, $p \mid a - b$ in $p \nmid ab$« -/
theorem primer3_formula {p : ℕ} (hp : p.Prime) (hp2 : Odd p) {a b : ℤ} (hab : (p : ℤ) ∣ a - b)
    (h : ¬ (p : ℤ) ∣ a * b) (n : ℕ) : v p (a ^ n - b ^ n) = v p (a - b) + v p n :=
  lte hp hp2 hab (fun ha => h (ha.mul_right b)) n

example := primer3_formula Nat.prime_three (by decide) (a := 7) (b := 1) (by norm_num) (by norm_num) 81

/-- Primer 3, 1. korak: pogoji LTE.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-3-pogoji
besedilo: »Pogoji: $3$ je liho, $7 - 1 = 6$ je deljivo s $3$, $3 \nmid 7$ in $3 \nmid 1$.« -/
theorem primer3_pogoji : Odd 3 ∧ Nat.Prime 3 ∧ (7 : ℤ) - 1 = 6 ∧ (3 : ℤ) ∣ 6 ∧ ¬ (3 : ℤ) ∣ 7 ∧ ¬ (3 : ℤ) ∣ 1 :=
  ⟨by decide, Nat.prime_three, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, 2. korak: v₃(7^n − 1) = 1 + v₃(n) za vsak n.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-3-lte
besedilo: »$v_3(7 - 1) = v_3(6) = 1$, zato je $v_3(7^n - 1) = 1 + v_3(n)$ za vsak $n$.« -/
theorem primer3_lte (n : ℕ) :
    v 3 (7 - 1) = v 3 6 ∧ v 3 6 = (1 : ℕ) ∧ v 3 (7 ^ n - 1) = (1 : ℕ) + v 3 n := by
  have h1 : v 3 (7 - 1) = v 3 6 := by norm_num
  have h2 : v 3 6 = (1 : ℕ) := v_je.2 (by norm_num)
  refine ⟨h1, h2, ?_⟩
  have := lte Nat.prime_three (by decide) (a := 7) (b := 1) (by norm_num) (by norm_num) n
  rwa [one_pow, h1, h2] at this

/-- 1 + v ≥ 5 je isto kot v ≥ 4 (tudi pri v = ∞).
pomozno -/
theorem ena_plus (x : ℕ∞) : ((5 : ℕ) : ℕ∞) ≤ (1 : ℕ) + x ↔ ((4 : ℕ) : ℕ∞) ≤ x := by
  induction x using ENat.recTopCoe with
  | top => simp
  | coe m =>
    rw [← Nat.cast_add, Nat.cast_le, Nat.cast_le]
    omega

/-- Primer 3, 3. korak: 1 + v₃(n) ≥ 5 ⇔ v₃(n) ≥ 4 ⇔ 81 ∣ n.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-3-pogoj
besedilo: »Pogoj $1 + v_3(n) \ge 5$ pomeni $v_3(n) \ge 4$, torej $81 \mid n$.« -/
theorem primer3_pogoj (n : ℕ) :
    ((1 : ℕ) + v 3 n ≥ (5 : ℕ) ↔ v 3 n ≥ (4 : ℕ)) ∧ (v 3 n ≥ (4 : ℕ) ↔ 81 ∣ n) :=
  ⟨ena_plus _, by rw [ge_iff_le, ← v_ge_nat]; norm_num⟩

/-- 243 ∣ 7^n − 1 natanko tedaj, ko 81 ∣ n.
pomozno -/
theorem dvestotriinstirideset (n : ℕ) : (243 : ℤ) ∣ 7 ^ n - 1 ↔ 81 ∣ n := by
  have h : ((3 : ℕ) : ℤ) ^ 5 ∣ 7 ^ n - 1 ↔ 81 ∣ n := by
    rw [v_ge, (primer3_lte n).2.2, ena_plus]
    exact (primer3_pogoj n).2
  norm_num at h
  exact h

/-- Primer 3, 4. korak: najmanjši n > 0, deljiv z 81, je 81; to je tudi najmanjši n > 0 z 243 ∣ 7^n − 1;
v₃(7^27 − 1) = 1 + 3 = 4 < 5.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-3-najmanjsi
besedilo: »Najmanjši tak $n$ je $81$. Pri $n = 27$ je $v_3(7^{27} - 1) = 1 + 3 = 4$, kar je premalo.« -/
theorem primer3_najmanjsi :
    IsLeast {n : ℕ | 0 < n ∧ 81 ∣ n} 81 ∧ v 3 27 = (3 : ℕ) ∧ v 3 (7 ^ 27 - 1) = ((1 + 3 : ℕ) : ℕ∞) ∧ 1 + 3 = 4 ∧
      4 < 5 ∧ IsLeast {n : ℕ | 0 < n ∧ (243 : ℤ) ∣ 7 ^ n - 1} 81 :=
  ⟨⟨by norm_num, fun n hn => Nat.le_of_dvd hn.1 hn.2⟩, v_je.2 (by norm_num), v_je.2 (by norm_num), by norm_num,
    by norm_num, ⟨by norm_num, (dvestotriinstirideset 81).2 dvd_rfl⟩,
    fun n hn => Nat.le_of_dvd hn.1 ((dvestotriinstirideset n).1 hn.2)⟩

/-- Primer 3, odgovor: najmanjše naravno n, za katero 243 = 3⁵ deli 7^n − 1, je 81.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-3
besedilo: »Odgovor: $n = 81$.« -/
theorem primer3 : 3 ^ 5 = 243 ∧ IsLeast {n : ℕ | 0 < n ∧ (243 : ℤ) ∣ 7 ^ n - 1} 81 :=
  ⟨by norm_num, primer3_najmanjsi.2.2.2.2.2⟩

/-! ## Primer 4 -/

/-- Primer 4, formula: LTE za p = 2.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-4-formula
besedilo: »$v_2(a^n - b^n) = v_2(a - b) + v_2(a + b) + v_2(n) - 1$ za liha $a$, $b$ ($a \ne \pm b$) in sod $n$« -/
theorem primer4_formula {a b : ℤ} (ha : Odd a) (hb : Odd b) {n : ℕ} (hn : Even n) :
    v 2 (a ^ n - b ^ n) = v 2 (a - b) + v 2 (a + b) + v 2 n - 1 := lte2 ha hb hn

example := primer4_formula (a := 3) (b := 1) (n := 64) (by decide) (by decide) (by decide)

/-- Primer 4, 1. korak: 3 in 1 sta liha, 64 je sod.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-4-pogoji
besedilo: »$3$ in $1$ sta liha, $64$ je sod.« -/
theorem primer4_pogoji : Odd 3 ∧ Odd 1 ∧ Even 64 := by decide

/-- Primer 4, 2. korak.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-4-cleni
besedilo: »$v_2(3 - 1) = 1$, $v_2(3 + 1) = 2$, $v_2(64) = 6$.« -/
theorem primer4_cleni : v 2 (3 - 1) = (1 : ℕ) ∧ v 2 (3 + 1) = (2 : ℕ) ∧ v 2 64 = (6 : ℕ) :=
  ⟨v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num)⟩

/-- Primer 4: v₂(3^64 − 1) = 1 + 2 + 6 − 1 = 8, 256 deli, 1024 ne; brez člena v₂(a + b) − 1 bi dobili 1 + 6 = 7.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#primer-4
besedilo: »$v_2(3^{64} - 1) = 1 + 2 + 6 - 1 = 8$. Število je deljivo z $2^8 = 256$, s $1024$ pa ne. Kdor pozabi člen $v_2(a + b) - 1$, dobi napačno $7$.« -/
theorem primer4 :
    v 2 (3 ^ 64 - 1) = ((1 + 2 + 6 - 1 : ℕ) : ℕ∞) ∧ 1 + 2 + 6 - 1 = 8 ∧ 2 ^ 8 = 256 ∧ (256 : ℤ) ∣ 3 ^ 64 - 1 ∧
      ¬ (1024 : ℤ) ∣ 3 ^ 64 - 1 ∧ 1 + 6 = 7 ∧ 7 ≠ 8 :=
  ⟨v_je.2 (by norm_num), by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- 25 prinese dve petici; plast ⌊n/p^k⌋ (p > 0) je neničelna natanko tedaj, ko je p^k ≤ n, zato seštevamo do tam;
25! ima 6 ničel, ne 5 (zadnjih 6 števk je 0, sedma ne).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#napaka-prva-plast
besedilo: »Število $25$ prinese dve petici, pa jo šteješ enkrat. Popravek: seštevaj $\lfloor n/p^k \rfloor$, dokler je $p^k \le n$; $25!$ ima $6$ ničel.« -/
theorem napaka_prva_plast :
    v 5 25 = (2 : ℕ) ∧ (∀ p n k : ℕ, 0 < p → (n / p ^ k ≠ 0 ↔ p ^ k ≤ n)) ∧
      v 10 (Nat.factorial 25) = (6 : ℕ) ∧ (∀ i < 6, (Nat.digits 10 (Nat.factorial 25)).getD i 0 = 0) ∧
      (Nat.digits 10 (Nat.factorial 25)).getD 6 0 ≠ 0 := by
  refine ⟨simulacija.1, fun p n k hp => ?_, uganka.2.2.2.2.1, uganka.2.2.2.2.2.2.1⟩
  rw [Nat.div_ne_zero_iff]
  exact ⟨fun h => h.2, fun h => ⟨(pow_pos hp k).ne', h⟩⟩

example := napaka_prva_plast.2.1 5 25 2 (by norm_num)

/-- 4·25 = 100 ima dve ničli, čeprav niti 4 niti 25 nista večkratnika 10; v₅(100!) = 20 + 4 = 24, zato je
zadnjih 24 števk 100! enakih 0, naslednja ne.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#napaka-deljenje-z-deset
besedilo: »Ničle ne dajejo le večkratniki $10$: že $4 \cdot 25 = 100$ prinese dve. Popravek: štej petice, $v_5(100!) = 20 + 4 = 24$.« -/
theorem napaka_deljenje_z_deset :
    4 * 25 = 100 ∧ ¬ 10 ∣ 4 ∧ ¬ 10 ∣ 25 ∧ v 10 100 = (2 : ℕ) ∧
      v 5 (Nat.factorial 100) = ((20 + 4 : ℕ) : ℕ∞) ∧ 20 + 4 = 24 ∧ v 10 (Nat.factorial 100) = (24 : ℕ) ∧
      (∀ i < 24, (Nat.digits 10 (Nat.factorial 100)).getD i 0 = 0) ∧
      (Nat.digits 10 (Nat.factorial 100)).getD 24 0 ≠ 0 := by
  have h : v 5 (Nat.factorial 100) = (24 : ℕ) := legendre_je Nat.prime_five 3 (by norm_num) (by decide)
  exact ⟨by norm_num, by norm_num, by norm_num, v_je.2 (by norm_num), h, by norm_num, by rw [nicle_fakultete, h],
    (nicle_fakultete_stevke 100 24).2 h⟩

example := napaka_deljenje_z_deset.2.2.2.2.2.2.2.1 23 (by norm_num)

/-- Legendre z osnovo 12 bi dal 50/12 + 50/144 = 4, pravilno je 22.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#napaka-sestavljena-osnova
besedilo: »Popravek: razcepi osnovo in vzemi najstrožji pogoj (Primer 2 da $22$).« -/
theorem napaka_sestavljena_osnova :
    50 / 12 + 50 / 144 = 4 ∧ IsGreatest {k : ℕ | 12 ^ k ∣ Nat.factorial 50} 22 :=
  ⟨by norm_num, primer2_strozji.2⟩

/-- v₂(40 + 24) = 6 = 3 + 3 po naključju; v₂(8 + 8) = 4, čeprav je v₂(8) + v₂(8) = 6; velja le spodnja meja.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#napaka-vsota
besedilo: »Tu se izide po naključju; pri $v_2(8 + 8)$ bi dobil napačno $6$ namesto $4$. Za vsoto velja le spodnja meja z minimumom.« -/
theorem napaka_vsota (p : ℕ) (a b : ℤ) :
    v 2 (40 + 24) = v 2 40 + v 2 24 ∧ v 2 (8 + 8) = (4 : ℕ) ∧ v 2 8 + v 2 8 = (6 : ℕ) ∧
      min (v p a) (v p b) ≤ v p (a + b) := by
  have h1 : v 2 (40 + 24) = (6 : ℕ) := v_je.2 (by norm_num)
  have h8 : v 2 8 = (3 : ℕ) := v_je.2 (by norm_num)
  refine ⟨?_, v_je.2 (by norm_num), ?_, min_le_emultiplicity_add⟩
  · rw [h1, poravna.2.2.2.1, poravna.2.2.2.2.1, ← Nat.cast_add]
  · rw [h8, ← Nat.cast_add]

/-- v₂(7^16 − 1) = 1 + 3 + 4 − 1 = 7 (v₂(6) = 1, v₂(8) = 3, v₂(16) = 4), ne 1 + 4 = 5; 3 ∤ 2 − 1;
splošno pri p = 2 (a, b liha, n sod) formula vsebuje še člen v₂(a + b) − 1.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#napaka-lte
besedilo: »pravilno je $1 + 3 + 4 - 1 = 7$. Ali pa LTE za $v_3(2^n - 1)$, kjer $3 \nmid 2 - 1$. Popravek: najprej preveri pogoje, pri $p = 2$ in sodem $n$ dodaj $v_2(a + b) - 1$.« -/
theorem napaka_lte :
    v 2 (7 - 1) = (1 : ℕ) ∧ v 2 (7 + 1) = (3 : ℕ) ∧ v 2 16 = (4 : ℕ) ∧
      v 2 (7 ^ 16 - 1) = ((1 + 3 + 4 - 1 : ℕ) : ℕ∞) ∧ 1 + 3 + 4 - 1 = 7 ∧ 1 + 4 = 5 ∧ ¬ (3 : ℤ) ∣ 2 - 1 ∧
      ∀ a b : ℤ, Odd a → Odd b → ∀ n : ℕ, Even n →
        v 2 (a ^ n - b ^ n) = v 2 (a - b) + v 2 (a + b) + v 2 n - 1 :=
  ⟨v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num), by norm_num,
    by norm_num, by norm_num, fun _ _ ha hb _ hn => lte2 ha hb hn⟩

example := napaka_lte.2.2.2.2.2.2.2 3 1 (by decide) (by decide) 64 (by decide)

/-! ## Povzetek -/

/-- Povzetek: v_p(n) je največji k s p^k ∣ n in (pri n ≠ 0) eksponent p v razcepu; produkt in vsota.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#povzetek-pravila
besedilo: »$v_p(n)$ je največji $k$ s $p^k \mid n$, torej eksponent $p$ v razcepu. Velja $v_p(ab) = v_p(a) + v_p(b)$; za vsoto le $v_p(a + b) \ge \min(v_p(a), v_p(b))$.« -/
theorem povzetek_pravila {p : ℕ} (hp : p.Prime) (a b n : ℤ) :
    (∀ m : ℕ, v p n = m ↔ IsGreatest {k : ℕ | (p : ℤ) ^ k ∣ n} m) ∧ v p (a * b) = v p a + v p b ∧
      v p (a + b) ≥ min (v p a) (v p b) ∧
      ∀ q m : ℕ, q.Prime → m ≠ 0 → v q m = (m.factorization q : ℕ∞) :=
  ⟨(definicija p n).1, produkt hp a b, (vsota p a b).2.1, fun _ _ => v_razcep⟩

example := povzetek_pravila Nat.prime_two 40 24 96

/-- Povzetek: ničle na koncu desetiškega zapisa so min(v₂, v₅), pri n! kar v₅(n!).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#povzetek-nicle
besedilo: »Ničle na koncu desetiškega zapisa: $\min(v_2, v_5)$; pri $n!$ kar $v_5(n!)$.« -/
theorem povzetek_nicle :
    (∀ n : ℤ, v 10 n = min (v 2 n) (v 5 n)) ∧
      (∀ n : ℕ, v 10 (Nat.factorial n) = v 5 (Nat.factorial n)) ∧
      (∀ n m : ℕ, ((∀ i < m, (Nat.digits 10 n).getD i 0 = 0) ∧ (Nat.digits 10 n).getD m 0 ≠ 0) ↔
        min (v 2 n) (v 5 n) = m) ∧
      ∀ n m : ℕ, ((∀ i < m, (Nat.digits 10 (Nat.factorial n)).getD i 0 = 0) ∧
        (Nat.digits 10 (Nat.factorial n)).getD m 0 ≠ 0) ↔ v 5 (Nat.factorial n) = m :=
  ⟨v_deset, nicle_fakultete, nicle_min, nicle_fakultete_stevke⟩

example := ((povzetek_nicle.2.2.2 25 6).2 po_plasteh.2.2.2.2.2).1 5 (by norm_num)

/-- Povzetek: Legendrova formula; za sestavljeno osnovo (6 pri 12!) odpove.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#povzetek-legendre
besedilo: »Legendrova formula (samo za praštevilo $p$): $v_p(n!) = \lfloor n/p \rfloor + \lfloor n/p^2 \rfloor + \dots$« -/
theorem povzetek_legendre {p : ℕ} (hp : p.Prime) {n K : ℕ} (hK : n < p ^ K) :
    v p (Nat.factorial n) = ((∑ k ∈ Finset.Icc 1 K, n / p ^ k : ℕ) : ℕ∞) ∧
      v 6 (Nat.factorial 12) = (5 : ℕ) ∧ ∑ k ∈ Finset.Icc 1 2, 12 / 6 ^ k = 2 :=
  ⟨legendre hp hK, v_je.2 (by norm_num [Nat.factorial]), by decide⟩

example := povzetek_legendre Nat.prime_five (n := 25) (K := 3) (by norm_num)

/-- Povzetek: LTE za liho p; pri p = 2 in sodem m (c, d liha) dodamo v₂(c + d) − 1; pogoja a ≠ b
zaradi vrednosti v ℕ∞ ni treba.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#povzetek-lte
besedilo: »LTE za liho $p$, $a \ne b$, $p \mid a - b$, $p \nmid ab$: $v_p(a^n - b^n) = v_p(a - b) + v_p(n)$. Pri $p = 2$, sodem $n$ in $a \ne \pm b$ dodaj $v_2(a + b) - 1$.« -/
theorem povzetek_lte {p : ℕ} (hp : p.Prime) (hp2 : Odd p) {a b : ℤ} (hab : (p : ℤ) ∣ a - b)
    (h : ¬ (p : ℤ) ∣ a * b) (n : ℕ) {c d : ℤ} (hc : Odd c) (hd : Odd d) {m : ℕ} (hm : Even m) :
    v p (a ^ n - b ^ n) = v p (a - b) + v p n ∧ v 2 (c ^ m - d ^ m) = v 2 (c - d) + v 2 (c + d) + v 2 m - 1 :=
  ⟨primer3_formula hp hp2 hab h n, lte2 hc hd hm⟩

example := povzetek_lte Nat.prime_three (by decide) (a := 7) (b := 1) (by norm_num) (by norm_num) 81 (c := 3)
  (d := 1) (m := 64) (by decide) (by decide) (by decide)

/-! ## Na sliki in iz vsakdanjega življenja -/

/-- Kocke: v₅ števil 5, 10, 15, 20, 25 je 1, 1, 1, 1, 2 (skupaj 6); po vrsticah 25/5 = 5 in 25/25 = 1.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kocke
besedilo: »spodnja vrstica ima $5$ kock, to je $\lfloor 25/5 \rfloor$; druga vrstica ima $1$ kocko, to je $\lfloor 25/25 \rfloor$.« -/
theorem kocke :
    (v 5 5 = (1 : ℕ) ∧ v 5 10 = (1 : ℕ) ∧ v 5 15 = (1 : ℕ) ∧ v 5 20 = (1 : ℕ) ∧ v 5 25 = (2 : ℕ)) ∧
      25 / 5 = 5 ∧ 25 / 25 = 1 ∧ 1 + 1 + 1 + 1 + 2 = 5 + 1 :=
  ⟨⟨v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num),
    v_je.2 (by norm_num)⟩, by norm_num, by norm_num, by norm_num⟩

/-- 4096 = 2^12, v₂(4096) = 12.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#fotografija
besedilo: »$4096 = 2^{12}$, torej $12$-krat: to je $v_2(4096)$.« -/
theorem fotografija : 4096 = 2 ^ 12 ∧ v 2 4096 = (12 : ℕ) := ⟨by norm_num, v_je.2 (by norm_num)⟩

/-- Video 1920 × 1080: polovice 960 × 540, 480 × 270, 240 × 135; 135 je liho; 1920 = 2⁷·15, 1080 = 2³·135; obe strani
sta deljivi z 2^k natanko za k ≤ 3.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#video
besedilo: »Polovice: $960 \times 540$, $480 \times 270$, $240 \times 135$. Naprej ne gre, ker je $135$ liho. Širina bi zdržala $7$ razpolovitev ($1920 = 2^7 \cdot 15$), višina samo $3$ ($1080 = 2^3 \cdot 135$). Odloči manjša, kot pri $12^k$ v Primeru 2: veljati morata oba pogoja hkrati.« -/
theorem video :
    (1920 / 2 = 960 ∧ 1080 / 2 = 540 ∧ 960 / 2 = 480 ∧ 540 / 2 = 270 ∧ 480 / 2 = 240 ∧ 270 / 2 = 135) ∧
      Odd 135 ∧ 1920 = 2 ^ 7 * 15 ∧ v 2 1920 = (7 : ℕ) ∧ 1080 = 2 ^ 3 * 135 ∧ v 2 1080 = (3 : ℕ) ∧
      ∀ k : ℕ, ((2 : ℤ) ^ k ∣ 1920 ∧ (2 : ℤ) ^ k ∣ 1080) ↔ k ≤ 3 := by
  have h7 : v 2 1920 = (7 : ℕ) := v_je.2 (by norm_num)
  have h3 : v 2 1080 = (3 : ℕ) := v_je.2 (by norm_num)
  refine ⟨by norm_num, by decide, by norm_num, h7, by norm_num, h3, fun k => ?_⟩
  have h1 : (2 : ℤ) ^ k ∣ 1920 ↔ k ≤ 7 := by
    have := v_ge (p := 2) (k := k) (n := 1920)
    rwa [h7, Nat.cast_le] at this
  have h2 : (2 : ℤ) ^ k ∣ 1080 ↔ k ≤ 3 := by
    have := v_ge (p := 2) (k := k) (n := 1080)
    rwa [h3, Nat.cast_le] at this
  rw [h1, h2]
  omega

/-! ## Preveri se -/

/-- Kviz 1: v₂(1 + 1) = 1, v₂(1) + v₂(1) = 0.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-1-vsota
besedilo: »Seštevanje eksponentov velja za produkt, ne za vsoto. Že $v_2(1 + 1) = 1$, desna stran pa je $0$.« -/
theorem kviz1_vsota (a b : ℤ) :
    v 2 (a * b) = v 2 a + v 2 b ∧ v 2 (1 + 1) = (1 : ℕ) ∧ v 2 1 + v 2 1 = 0 := by
  have h1 : v 2 1 = (0 : ℕ) := v_je.2 (by norm_num)
  exact ⟨produkt Nat.prime_two a b, v_je.2 (by norm_num), by rw [h1]; norm_num⟩

/-- Kviz 1, razlaga: v_p(ab) = v_p(a) + v_p(b) za vsako praštevilo p.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-1
besedilo: »Pri množenju se eksponenti v razcepu seštejejo, zato $v_p(ab) = v_p(a) + v_p(b)$.« -/
theorem kviz1 {p : ℕ} (hp : p.Prime) (a b : ℤ) : v p (a * b) = v p a + v p b := produkt hp a b

example := kviz1 Nat.prime_three 6 9

/-- Kviz 2: prva plast je 8/2 = 4; 4 prinese dve dvojki, 8 tri.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-2-prva-plast
besedilo: »Preštel si le soda števila (prva plast, $\lfloor 8/2 \rfloor$). Število $4$ prinese dve dvojki, $8$ pa tri.« -/
theorem kviz2_prva_plast :
    ((Finset.Ioc 0 8).filter fun x => 2 ∣ x).card = 8 / 2 ∧ 8 / 2 = 4 ∧ v 2 4 = (2 : ℕ) ∧ v 2 8 = (3 : ℕ) :=
  ⟨by decide, by norm_num, v_je.2 (by norm_num), v_je.2 (by norm_num)⟩

/-- Kviz 2: tretja plast: 2³ ∣ 8, 8/8 = 1; brez nje bi bilo 4 + 2 = 6.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-2-tretja-plast
besedilo: »Pozabil si tretjo plast: $8$ je deljivo z $2^3$, to doda še $\lfloor 8/8 \rfloor = 1$.« -/
theorem kviz2_tretja_plast : 2 ^ 3 ∣ 8 ∧ 8 / 8 = 1 ∧ 8 / 2 + 8 / 4 = 6 ∧ 6 + 1 = 7 := by norm_num

/-- Kviz 2, razlaga: v₂(1), …, v₂(8) so 0, 1, 0, 2, 0, 1, 0, 3 z vsoto 7; Legendre: 4 + 2 + 1 = 7 = v₂(8!).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-2
besedilo: »Vsota višin: $0 + 1 + 0 + 2 + 0 + 1 + 0 + 3 = 7$. Po Legendru: $\lfloor 8/2 \rfloor + \lfloor 8/4 \rfloor + \lfloor 8/8 \rfloor = 4 + 2 + 1 = 7$.« -/
theorem kviz2 :
    (v 2 1 = (0 : ℕ) ∧ v 2 2 = (1 : ℕ) ∧ v 2 3 = (0 : ℕ) ∧ v 2 4 = (2 : ℕ) ∧ v 2 5 = (0 : ℕ) ∧ v 2 6 = (1 : ℕ) ∧
      v 2 7 = (0 : ℕ) ∧ v 2 8 = (3 : ℕ)) ∧ 0 + 1 + 0 + 2 + 0 + 1 + 0 + 3 = 7 ∧
      8 / 2 + 8 / 4 + 8 / 8 = 4 + 2 + 1 ∧ 4 + 2 + 1 = 7 ∧ v 2 (Nat.factorial 8) = (7 : ℕ) :=
  ⟨⟨v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num),
    v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num), v_je.2 (by norm_num)⟩, by norm_num,
    by norm_num, by norm_num, legendre_je Nat.prime_two 4 (by norm_num) (by decide)⟩

/-- Kviz 3: osnovna oblika velja za liho praštevilo; pri p = 2 odpove: v₂(7^16 − 1) = 7, v₂(7 − 1) + v₂(16) = 5.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-3-osnovna
besedilo: »Osnovna oblika LTE velja le za liho praštevilo. Pri $p = 2$ manjka člen.« -/
theorem kviz3_osnovna {p : ℕ} (hp : p.Prime) (hp2 : Odd p) {a b : ℤ} (hab : (p : ℤ) ∣ a - b)
    (ha : ¬ (p : ℤ) ∣ a) (n : ℕ) :
    v p (a ^ n - b ^ n) = v p (a - b) + v p n ∧ v 2 (7 ^ 16 - 1) = (7 : ℕ) ∧
      v 2 (7 - 1) + v 2 16 = (5 : ℕ) := by
  refine ⟨lte hp hp2 hab ha n, v_je.2 (by norm_num), ?_⟩
  rw [napaka_lte.1, napaka_lte.2.2.1, ← Nat.cast_add]

example := kviz3_osnovna Nat.prime_three (by decide) (a := 10) (b := 1) (by norm_num) (by norm_num) 9

/-- Kviz 3: pogoj je 2 ∣ 7 − 1 (velja), ne 2 ∣ 7; 7 in 1 sta liha.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-3-pogoj
besedilo: »Res $2 \mid 7 - 1$, liha $a$ in $b$ pa sta ravno zahtevana.« -/
theorem kviz3_pogoj : (2 : ℤ) ∣ 7 - 1 ∧ Odd (7 : ℤ) ∧ Odd (1 : ℤ) ∧ ¬ (2 : ℤ) ∣ 7 :=
  ⟨by norm_num, by decide, by decide, by norm_num⟩

/-- Kviz 3, razlaga: formula za p = 2; pri 7^16 − 1 da 1 + 3 + 4 − 1 = 7.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-3
besedilo: »Za liha $a$, $b$ in sod $n$: $v_2(a^n - b^n) = v_2(a - b) + v_2(a + b) + v_2(n) - 1 = 1 + 3 + 4 - 1 = 7$.« -/
theorem kviz3 {a b : ℤ} (ha : Odd a) (hb : Odd b) {n : ℕ} (hn : Even n) :
    v 2 (a ^ n - b ^ n) = v 2 (a - b) + v 2 (a + b) + v 2 n - 1 ∧ v 2 (7 - 1) = (1 : ℕ) ∧
      v 2 (7 + 1) = (3 : ℕ) ∧ v 2 16 = (4 : ℕ) ∧ v 2 (7 ^ 16 - 1 ^ 16) = ((1 + 3 + 4 - 1 : ℕ) : ℕ∞) ∧
      1 + 3 + 4 - 1 = 7 :=
  ⟨lte2 ha hb hn, napaka_lte.1, napaka_lte.2.1, napaka_lte.2.2.1, v_je.2 (by norm_num), by norm_num⟩

example := kviz3 (a := 7) (b := 1) (n := 16) (by decide) (by decide) (by decide)

/-- Kviz 4: v₃(9) = 2, v₃(6) = 1.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-4-clen
besedilo: »Pozabil si člen $v_3(n)$: eksponent $9$ prinese dve trojki, eksponent $6$ le eno.« -/
theorem kviz4_clen : v 3 9 = (2 : ℕ) ∧ v 3 6 = (1 : ℕ) := ⟨v_je.2 (by norm_num), v_je.2 (by norm_num)⟩

/-- Kviz 4: 999999 ima šest devetk, a v₃(999999) = 3.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-4-stevke
besedilo: »ima šest devetk, a le $v_3 = 3$.« -/
theorem kviz4_stevke : Nat.digits 10 999999 = [9, 9, 9, 9, 9, 9] ∧ v 3 999999 = (3 : ℕ) :=
  ⟨by norm_num, v_je.2 (by norm_num)⟩

/-- Kviz 4, razlaga: v₃(10^n − 1) = v₃(9) + v₃(n) = 2 + v₃(n); pri n = 9 je 4, pri n = 6 je 3.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-4
besedilo: »LTE pri $p = 3$, $a = 10$, $b = 1$: $v_3(10^n - 1) = v_3(9) + v_3(n) = 2 + v_3(n)$. Za $n = 9$ dobiš $4$, za $n = 6$ pa $3$.« -/
theorem kviz4 (n : ℕ) :
    v 3 (10 ^ n - 1) = v 3 9 + v 3 n ∧ v 3 9 = (2 : ℕ) ∧ v 3 (10 ^ 9 - 1) = (4 : ℕ) ∧
      v 3 (10 ^ 6 - 1) = (3 : ℕ) := by
  refine ⟨?_, kviz4_clen.1, v_je.2 (by norm_num), v_je.2 (by norm_num)⟩
  have := lte Nat.prime_three (by decide) (a := 10) (b := 1) (by norm_num) (by norm_num) n
  rwa [one_pow, show (10 : ℤ) - 1 = 9 by norm_num] at this

/-- Kviz 5: v₂(30!) = 26 ni število ničel, petic je manj (7).
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-5-dvojke
besedilo: »To je $v_2(30!)$. Dvojk je več kot petic, zato število ničel določajo petice.« -/
theorem kviz5_dvojke :
    v 2 (Nat.factorial 30) = (26 : ℕ) ∧ v 5 (Nat.factorial 30) < v 2 (Nat.factorial 30) ∧
      v 10 (Nat.factorial 30) = v 5 (Nat.factorial 30) := by
  have h2 : v 2 (Nat.factorial 30) = (26 : ℕ) := legendre_je Nat.prime_two 5 (by norm_num) (by decide)
  have h5 : v 5 (Nat.factorial 30) = (7 : ℕ) := legendre_je Nat.prime_five 3 (by norm_num) (by decide)
  exact ⟨h2, by rw [h2, h5, Nat.cast_lt]; norm_num, nicle_fakultete 30⟩

/-- Kviz 5, razlaga: v₅(30!) = 6 + 1 = 7, dvojk je 26, ničel 7: zadnjih 7 števk 30! je 0, osma ne.
trditev: MAT-TEK-SS/prastevila-in-eksponent-prastevila#kviz-5
besedilo: »$v_5(30!) = \lfloor 30/5 \rfloor + \lfloor 30/25 \rfloor = 6 + 1 = 7$, dvojk pa je $26$, zato je ničel $7$.« -/
theorem kviz5 :
    v 5 (Nat.factorial 30) = ((30 / 5 + 30 / 25 : ℕ) : ℕ∞) ∧ 30 / 5 + 30 / 25 = 6 + 1 ∧ 6 + 1 = 7 ∧
      v 2 (Nat.factorial 30) = (26 : ℕ) ∧ v 10 (Nat.factorial 30) = (7 : ℕ) ∧
      (∀ i < 7, (Nat.digits 10 (Nat.factorial 30)).getD i 0 = 0) ∧
      (Nat.digits 10 (Nat.factorial 30)).getD 7 0 ≠ 0 := by
  have h5 : v 5 (Nat.factorial 30) = (7 : ℕ) := legendre_je Nat.prime_five 3 (by norm_num) (by decide)
  exact ⟨h5, by norm_num, by norm_num, kviz5_dvojke.1, by rw [nicle_fakultete, h5],
    (nicle_fakultete_stevke 30 7).2 h5⟩

example := kviz5.2.2.2.2.2.1 6 (by norm_num)

end Evklid.Lekcije.MAT_TEK_SS.PrastevilaInEksponentPrastevila
