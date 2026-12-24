/-
vir: content/lessons/MAT-SS-2/eksponentne-enacbe.md
sha256: 9d08b9144c7d7117439d8fcbd2f6afe535541ed16635fbcc02ed2381686bc8d5
Model: aˣ je `Real.rpow`; neznanke so realna števila (tudi število krogov, odbojev in ur), rešitev enačbe je zapisana kot ↔ ali kot množica
  vseh rešitev. ⁿ√(aᵐ) je (aᵐ)^(1/n). Graf funkcije f je množica točk (x, f x) v ℝ × ℝ, presečišče je skupna točka, »graf f je pod grafom g« pri x
  pomeni f x < g x. »Vse strmejša, ukrivljena navzgor« je stroga konveksnost. »≈ v« pomeni interval pol enote zadnjega mesta okoli v.
Ni v Leanu: zgodovinska zgodba o šahovnici (dokazan je račun 2^(n−1) = 1024); opis, kaj je eksponentna enačba (razlaga 2, definicija);
  navodila v postopkih (razlaga 7, 11, Ponovitev), kjer niso trditve; besedila nalog, vprašanja in ponujeni odgovori; tabela v »Na sliki« kot
  tabela; točkovanje; razlaga oznak; risbe in simulacija kot dejanje (dokazane so točke, presečišča in rešitve); analogiji z valuto in dresom
  kot primerjavi (dokazan je njun račun).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.EksponentneEnacbe

/-! ## Pomožne trditve -/
/-- Pomožno (za približke): če je e·q = p in aᵠ < yᵖ < bᵠ (y > 0, b ≥ 0), potem leži y^e med a in b.
pomozno -/
theorem koren_med {y a b e : ℝ} {p : ℤ} {q : ℕ} (hy : 0 < y) (hb : 0 ≤ b) (he : e * q = p) (h1 : a ^ q < y ^ p) (h2 : y ^ p < b ^ q) :
    a < y ^ e ∧ y ^ e < b := by
  have hz0 : 0 ≤ y ^ e := Real.rpow_nonneg hy.le e
  have hz : (y ^ e) ^ q = y ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le, he, Real.rpow_intCast]
  constructor
  · by_contra h
    have := pow_le_pow_left₀ hz0 (not_lt.mp h) q
    linarith
  · by_contra h
    have := pow_le_pow_left₀ hb (not_lt.mp h) q
    linarith
/-- Pomožno: pri a > 1 je aˣ strogo naraščajoča.
pomozno -/
theorem narasca (a : ℝ) (ha : 1 < a) : StrictMono fun x : ℝ => a ^ x :=
  fun _ _ h => (Real.rpow_lt_rpow_left_iff ha).mpr h
/-- Pomožno: pri 0 < a < 1 je aˣ strogo padajoča.
pomozno -/
theorem pada (a : ℝ) (h0 : 0 < a) (h1 : a < 1) : StrictAnti fun x : ℝ => a ^ x :=
  fun _ _ h => (Real.rpow_lt_rpow_left_iff_of_base_lt_one h0 h1).mpr h
/-- Razlaga 3 (ključna lastnost, Povzetek, ustno vprašanje 1): za a > 0, a ≠ 1 je aᵘ = aᵛ ⟺ u = v.
trditev: MAT-SS-2/eksponentne-enacbe#enacenje
besedilo: »$$a^{u} = a^{v} \iff u = v \qquad (a > 0,\ a \ne 1).$$« -/
theorem enacenje (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (u v : ℝ) : a ^ u = a ^ v ↔ u = v := by
  constructor
  · intro h
    rcases lt_or_gt_of_ne ha1 with h1 | h1
    · exact (pada a ha h1).injective h
    · exact (narasca a h1).injective h
  · intro h; rw [h]
example := enacenje (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1))
/-- Pomožno: (t − r)(t − s) = 0 ⟺ t = r ali t = s.
pomozno -/
theorem kvadratna (t r s : ℝ) : (t - r) * (t - s) = 0 ↔ t = r ∨ t = s := by
  rw [mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Pomožno: (a²)ˣ = (aˣ)² za a ≥ 0 (npr. 4ˣ = (2ˣ)², 9ˣ = (3ˣ)²).
pomozno -/
theorem kvad (a x : ℝ) (ha : 0 ≤ a) : (a ^ 2) ^ x = (a ^ x) ^ 2 := by
  rw [← Real.rpow_natCast a 2, ← Real.rpow_mul ha, ← Real.rpow_natCast (a ^ x) 2, ← Real.rpow_mul ha]
  congr 1; push_cast; ring
/-- Pomožno: 4ˣ = (2ˣ)².
pomozno -/
theorem stiri (x : ℝ) : (4 : ℝ) ^ x = ((2 : ℝ) ^ x) ^ 2 := by
  rw [show (4 : ℝ) = 2 ^ 2 by norm_num]; exact kvad 2 x (by norm_num)
/-- Pomožno: 9ˣ = (3ˣ)².
pomozno -/
theorem devet (x : ℝ) : (9 : ℝ) ^ x = ((3 : ℝ) ^ x) ^ 2 := by
  rw [show (9 : ℝ) = 3 ^ 2 by norm_num]; exact kvad 3 x (by norm_num)
/-- Pomožno: če je a^y = c (a > 0, a ≠ 1), je aˣ = c ⟺ x = y.
pomozno -/
theorem pot {a y c : ℝ} (ha : 0 < a) (ha1 : a ≠ 1) (h : a ^ y = c) (x : ℝ) : a ^ x = c ↔ x = y := h ▸ enacenje a ha ha1 x y
/-- Pomožno: a^(x+m) = aᵐ·aˣ (a > 0).
pomozno -/
theorem vsota {a : ℝ} (ha : 0 < a) (x m : ℝ) : a ^ (x + m) = a ^ m * a ^ x := by rw [Real.rpow_add ha, mul_comm]
/-- Pomožno: aˣ > 0 (a > 0).
pomozno -/
theorem poz {a : ℝ} (ha : 0 < a) (x : ℝ) : 0 < a ^ x := Real.rpow_pos_of_pos ha x

/-! ## Razlaga 1: šahovnica -/
/-- Razlaga 1: 2¹ = 2, 2² = 4, 2³ = 8, 2¹⁰ = 1024; 2^(n−1) = 1024 ⟺ 2^(n−1) = 2¹⁰ ⟺ n − 1 = 10 ⟺ n = 11; preizkus 2^(11−1) = 2¹⁰ = 1024.
trditev: MAT-SS-2/eksponentne-enacbe#sahovnica
besedilo: »Desno stran zapišemo kot potenco števila $2$: $2^1 = 2$, $2^2 = 4$, $2^3 = 8$, … in $2^{10} = 1024$. Enačba se glasi $2^{n-1} = 2^{10}$. Ker sta osnovi enaki, morata biti enaka tudi eksponenta: $n - 1 = 10$, torej $n = 11$. Preizkus: $2^{11-1} = 2^{10} = 1024$.« -/
theorem sahovnica (n : ℝ) : ((2 : ℝ) ^ (1 : ℝ) = 2 ∧ (2 : ℝ) ^ (2 : ℝ) = 4 ∧ (2 : ℝ) ^ (3 : ℝ) = 8 ∧ (2 : ℝ) ^ (10 : ℝ) = 1024) ∧
    ((2 : ℝ) ^ (n - 1) = 1024 ↔ n = 11) ∧ (2 : ℝ) ^ ((11 : ℝ) - 1) = 1024 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  calc (2 : ℝ) ^ (n - 1) = 1024 ↔ (2 : ℝ) ^ (n - 1) = (2 : ℝ) ^ (10 : ℝ) := by norm_num
    _ ↔ n - 1 = 10 := enacenje 2 (by norm_num) (by norm_num) _ _
    _ ↔ n = 11 := by constructor <;> intro h <;> linarith

/-! ## Razlaga 3 in 4 -/
/-- Razlaga 3: aˣ je pri a > 1 strogo naraščajoča, pri 0 < a < 1 strogo padajoča, zato vsako svojo vrednost zavzame natanko enkrat (a > 0, a ≠ 1).
trditev: MAT-SS-2/eksponentne-enacbe#kljucna-lastnost
besedilo: »Eksponentna funkcija $f(x) = a^x$ je za $a > 1$ naraščajoča, za $0 < a < 1$ pa padajoča. Zato vsako svojo vrednost zavzame **natanko enkrat**« -/
theorem kljucna_lastnost (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (1 < a → StrictMono fun x : ℝ => a ^ x) ∧
    (a < 1 → StrictAnti fun x : ℝ => a ^ x) ∧ ∀ c ∈ Set.range (fun x : ℝ => a ^ x), ∃! x : ℝ, a ^ x = c := by
  refine ⟨narasca a, pada a ha, ?_⟩
  rintro _ ⟨x, rfl⟩; exact ⟨x, rfl, fun y hy => (enacenje a ha ha1 y x).1 hy⟩
example := kljucna_lastnost (1 / 2) (by norm_num) (by norm_num)
example := (kljucna_lastnost 2 (by norm_num) (by norm_num)).2.2 8 ⟨3, by norm_num⟩
/-- Povzetek in Ponovitev: enačenje osnov, aᵘ = aᵛ ⟺ u = v (a > 0, a ≠ 1).
trditev: MAT-SS-2/eksponentne-enacbe#enacenje-osnov
besedilo: »a^{u} = a^{v} \iff u = v« -/
theorem enacenje_osnov (a u v : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : a ^ u = a ^ v ↔ u = v := enacenje a ha ha1 u v
example := enacenje_osnov 2 3 5 (by norm_num) (by norm_num)
/-- Razlaga 3: pogoj a ≠ 1 je potreben: 1⁵ = 1⁷, a 5 ≠ 7.
trditev: MAT-SS-2/eksponentne-enacbe#ena-osnova
besedilo: »Pogoj $a \ne 1$ je pomemben: $1^5 = 1^7$, pa vendar $5 \ne 7$.« -/
theorem ena_osnova : (1 : ℝ) ^ (5 : ℝ) = (1 : ℝ) ^ (7 : ℝ) ∧ (5 : ℝ) ≠ 7 := by norm_num
/-- Razlaga 4 (in Povzetek, ustno vprašanje 3): za a > 0 in c ≤ 0 enačba aˣ = c nima rešitve; posebej 2ˣ = −4, 3ˣ = 0, 3ˣ = −9 in 3ˣ = −3 nimajo rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#brez-resitve
besedilo: »Ker je $a^x > 0$, enačba $a^x = c$ s $c \le 0$ nima rešitve.« -/
theorem brez_resitve (a c : ℝ) (ha : 0 < a) (hc : c ≤ 0) : ¬ ∃ x : ℝ, a ^ x = c := by
  rintro ⟨x, hx⟩
  have := Real.rpow_pos_of_pos ha x
  linarith
example := brez_resitve (ha := (by norm_num : (0 : ℝ) < 2)) (hc := (by norm_num : (-4 : ℝ) ≤ 0))
/-- Razlaga 4: primeri 2ˣ = −4, 3ˣ = 0, 3ˣ = −9, 3ˣ = −3 brez rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#brez-resitve-primeri
besedilo: »Enačbe $2^x = -4$ ali $3^x = 0$ zato nimajo realne rešitve.« -/
theorem brez_resitve_primeri : (¬ ∃ x : ℝ, (2 : ℝ) ^ x = -4) ∧ (¬ ∃ x : ℝ, (3 : ℝ) ^ x = 0) ∧ (¬ ∃ x : ℝ, (3 : ℝ) ^ x = -9) ∧
    (¬ ∃ x : ℝ, (3 : ℝ) ^ x = -3) :=
  ⟨brez_resitve 2 (-4) (by norm_num) (by norm_num), brez_resitve 3 0 (by norm_num) le_rfl,
    brez_resitve 3 (-9) (by norm_num) (by norm_num), brez_resitve 3 (-3) (by norm_num) (by norm_num)⟩
/-- Razlaga 4, premisli: 2ˣ = 2^(x+1) nima rešitve (x = x + 1 ne velja; 2^(x+1) = 2·2ˣ).
trditev: MAT-SS-2/eksponentne-enacbe#premisli-x-plus-1
besedilo: »Nobene. Z enačenjem eksponentov dobimo enačbo $x = x + 1$, ki ne velja za noben $x$. Drugače: $2^{x+1} = 2 \cdot 2^x$, iz enačbe $2^x = 2 \cdot 2^x$ pa bi sledilo $2^x = 0$, kar je nemogoče.« -/
theorem premisli_x_plus_1 : (∀ x : ℝ, (2 : ℝ) ^ (x + 1) = 2 * (2 : ℝ) ^ x) ∧ ¬ ∃ x : ℝ, (2 : ℝ) ^ x = (2 : ℝ) ^ (x + 1) := by
  refine ⟨fun x => by rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring, ?_⟩
  rintro ⟨x, hx⟩
  have := (enacenje 2 (by norm_num) (by norm_num) _ _).mp hx
  linarith

/-! ## Razlaga 5: enačenje osnov -/
/-- Razlaga 5, tabela: potence števil 2, 3, 5 ter za a > 0 in n ≠ 0: 1 = a⁰, 1/aⁿ = a⁻ⁿ, (aᵐ)^(1/n) = a^(m/n).
trditev: MAT-SS-2/eksponentne-enacbe#tabela-potenc
besedilo: »$1 = a^0$, $\;\dfrac{1}{a^n} = a^{-n}$, $\;\sqrt[n]{a^m} = a^{\frac{m}{n}}$« -/
theorem tabela_potenc : ((2 : ℝ) ^ 2 = 4 ∧ (2 : ℝ) ^ 3 = 8 ∧ (2 : ℝ) ^ 4 = 16 ∧ (2 : ℝ) ^ 5 = 32 ∧ (2 : ℝ) ^ 6 = 64 ∧ (2 : ℝ) ^ 7 = 128 ∧
    (2 : ℝ) ^ 8 = 256) ∧ ((3 : ℝ) ^ 2 = 9 ∧ (3 : ℝ) ^ 3 = 27 ∧ (3 : ℝ) ^ 4 = 81 ∧ (3 : ℝ) ^ 5 = 243) ∧
    ((5 : ℝ) ^ 2 = 25 ∧ (5 : ℝ) ^ 3 = 125 ∧ (5 : ℝ) ^ 4 = 625) ∧ ∀ a n m : ℝ, 0 < a → n ≠ 0 → a ^ (0 : ℝ) = 1 ∧ 1 / a ^ n = a ^ (-n) ∧
    (a ^ m) ^ (1 / n) = a ^ (m / n) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun a n m ha _ => ⟨Real.rpow_zero a, ?_, ?_⟩⟩
  · rw [Real.rpow_neg ha.le, one_div]
  · rw [← Real.rpow_mul ha.le]; congr 1; ring
/-- Razlaga 5, tabela: potence števila 2.
trditev: MAT-SS-2/eksponentne-enacbe#tabela-dva
besedilo: »$4 = 2^2$, $8 = 2^3$, $16 = 2^4$, $32 = 2^5$, $64 = 2^6$, $128 = 2^7$, $256 = 2^8$« -/
theorem tabela_dva : (4 : ℝ) = 2 ^ 2 ∧ (8 : ℝ) = 2 ^ 3 ∧ (16 : ℝ) = 2 ^ 4 ∧ (32 : ℝ) = 2 ^ 5 ∧ (64 : ℝ) = 2 ^ 6 ∧ (128 : ℝ) = 2 ^ 7 ∧
    (256 : ℝ) = 2 ^ 8 := by norm_num
/-- Razlaga 5, tabela: potence števila 3.
trditev: MAT-SS-2/eksponentne-enacbe#tabela-tri
besedilo: »$9 = 3^2$, $27 = 3^3$, $81 = 3^4$, $243 = 3^5$« -/
theorem tabela_tri : (9 : ℝ) = 3 ^ 2 ∧ (27 : ℝ) = 3 ^ 3 ∧ (81 : ℝ) = 3 ^ 4 ∧ (243 : ℝ) = 3 ^ 5 := by norm_num
/-- Razlaga 5, tabela: potence števila 5.
trditev: MAT-SS-2/eksponentne-enacbe#tabela-pet
besedilo: »$25 = 5^2$, $125 = 5^3$, $625 = 5^4$« -/
theorem tabela_pet : (25 : ℝ) = 5 ^ 2 ∧ (125 : ℝ) = 5 ^ 3 ∧ (625 : ℝ) = 5 ^ 4 := by norm_num
/-- Razlaga 5, Povzetek in Ponovitev: 1/aⁿ = a⁻ⁿ in ⁿ√(aᵐ) = a^(m/n) za a > 0 in naravno n ≠ 0; (a^(m/n))ⁿ = aᵐ, torej je to res n-ti koren.
trditev: MAT-SS-2/eksponentne-enacbe#pravili-koren
besedilo: »$$\dfrac{1}{a^n} = a^{-n} \qquad \sqrt[n]{a^m} = a^{\frac{m}{n}}$$« -/
theorem pravili_koren (a m : ℝ) (n : ℕ) (ha : 0 < a) (hn : n ≠ 0) : 1 / a ^ n = a ^ (-n : ℝ) ∧ (a ^ m) ^ (1 / n : ℝ) = a ^ (m / n) ∧
    (a ^ (m / n)) ^ n = a ^ m :=
  ⟨by rw [Real.rpow_neg ha.le, Real.rpow_natCast, one_div], by rw [← Real.rpow_mul ha.le, mul_one_div],
    by rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le, div_mul_cancel₀ m (Nat.cast_ne_zero.2 hn)]⟩
example := pravili_koren 2 5 3 (by norm_num) (by norm_num)
/-- Povzetek: (aᵐ)ⁿ = a^(mn) in a^(x+n) = aⁿ·aˣ (a > 0).
trditev: MAT-SS-2/eksponentne-enacbe#pravili-potenc
besedilo: »$$(a^m)^n = a^{mn} \qquad a^{x+n} = a^n \cdot a^x$$« -/
theorem pravili_potenc (a m n x : ℝ) (ha : 0 < a) : (a ^ m) ^ n = a ^ (m * n) ∧ a ^ (x + n) = a ^ n * a ^ x :=
  ⟨(Real.rpow_mul ha.le m n).symm, vsota ha x n⟩
example := pravili_potenc 2 3 4 5 (by norm_num)
/-- Ponovitev: 1/aⁿ = a⁻ⁿ, ⁿ√(aᵐ) = a^(m/n) (a > 0, n ≠ 0).
trditev: MAT-SS-2/eksponentne-enacbe#ponovitev-koren
besedilo: »$\dfrac{1}{a^n} = a^{-n}$, $\sqrt[n]{a^m} = a^{\frac{m}{n}}$« -/
theorem ponovitev_koren (a m : ℝ) (n : ℕ) (ha : 0 < a) (hn : n ≠ 0) : 1 / a ^ n = a ^ (-n : ℝ) ∧ (a ^ m) ^ (1 / n : ℝ) = a ^ (m / n) :=
  ⟨(pravili_koren a m n ha hn).1, (pravili_koren a m n ha hn).2.1⟩
example := ponovitev_koren 2 5 3 (by norm_num) (by norm_num)
/-- Ponovitev: (aᵐ)ⁿ = a^(mn), a^(x+n) = aⁿ·aˣ (a > 0).
trditev: MAT-SS-2/eksponentne-enacbe#ponovitev-potenc
besedilo: »$(a^m)^n = a^{mn}$, $a^{x+n} = a^n \cdot a^x$« -/
theorem ponovitev_potenc (a m n x : ℝ) (ha : 0 < a) : (a ^ m) ^ n = a ^ (m * n) ∧ a ^ (x + n) = a ^ n * a ^ x := pravili_potenc a m n x ha
example := ponovitev_potenc 3 2 5 1 (by norm_num)
/-- Razlaga 5 (in analogija z valuto): 8ˣ = 4^(x+1) ⟺ 2^(3x) = 2^(2x+2) ⟺ 3x = 2x + 2 ⟺ x = 2.
trditev: MAT-SS-2/eksponentne-enacbe#osem-stiri
besedilo: »Primer: $8^{x} = 4^{x+1}$. Ker je $8 = 2^3$ in $4 = 2^2$, dobimo $2^{3x} = 2^{2x+2}$, torej $3x = 2x + 2$ in $x = 2$.« -/
theorem osem_stiri (x : ℝ) : (8 : ℝ) ^ x = (4 : ℝ) ^ (x + 1) ↔ x = 2 := by
  have h8 : (8 : ℝ) ^ x = (2 : ℝ) ^ (3 * x) := by
    rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
  have h4 : (4 : ℝ) ^ (x + 1) = (2 : ℝ) ^ (2 * x + 2) := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; congr 1; ring
  calc (8 : ℝ) ^ x = (4 : ℝ) ^ (x + 1) ↔ (2 : ℝ) ^ (3 * x) = (2 : ℝ) ^ (2 * x + 2) := by rw [h8, h4]
    _ ↔ 3 * x = 2 * x + 2 := enacenje 2 (by norm_num) (by norm_num) _ _
    _ ↔ x = 2 := by constructor <;> intro h <;> linarith

/-! ## Razlaga 6: izpostavljanje -/
/-- Razlaga 6: 3^(x+1) = 3·3ˣ in 3^(x−1) = (1/3)·3ˣ.
trditev: MAT-SS-2/eksponentne-enacbe#cleni
besedilo: »$3^{x+1} = 3 \cdot 3^x$ in $3^{x-1} = \dfrac{1}{3} \cdot 3^x$« -/
theorem cleni (x : ℝ) : (3 : ℝ) ^ (x + 1) = 3 * 3 ^ x ∧ (3 : ℝ) ^ (x - 1) = 1 / 3 * 3 ^ x :=
  ⟨by rw [vsota (by norm_num)]; norm_num, by rw [sub_eq_add_neg, vsota (by norm_num)]; norm_num⟩
/-- Razlaga 6: 3^(x+1) − 3^(x−1) = 72 je isto kot 3ˣ(3 − 1/3) = 72, to pa isto kot 3ˣ·8/3 = 72.
trditev: MAT-SS-2/eksponentne-enacbe#izpostavimo
besedilo: »$$3^x \left(3 - \frac{1}{3}\right) = 72 \;\Rightarrow\; 3^x \cdot \frac{8}{3} = 72$$« -/
theorem izpostavimo (x : ℝ) : ((3 : ℝ) ^ (x + 1) - 3 ^ (x - 1) = 72 ↔ (3 : ℝ) ^ x * (3 - 1 / 3) = 72) ∧
    ((3 : ℝ) ^ x * (3 - 1 / 3) = 72 ↔ (3 : ℝ) ^ x * (8 / 3) = 72) :=
  ⟨by rw [(cleni x).1, (cleni x).2]; constructor <;> intro h <;> linarith, by norm_num⟩
/-- Povzetek in Ponovitev: iz vsote potenc z isto osnovo (a > 0) se izpostavi aˣ: p·a^(x+m) + q·a^(x+n) = aˣ(p·aᵐ + q·aⁿ).
trditev: MAT-SS-2/eksponentne-enacbe#skupni-faktor
besedilo: »Pri vsoti potenc z isto osnovo izpostavi skupni faktor $a^x$« -/
theorem skupni_faktor (a p q m n x : ℝ) (ha : 0 < a) : p * a ^ (x + m) + q * a ^ (x + n) = a ^ x * (p * a ^ m + q * a ^ n) := by
  rw [vsota ha, vsota ha]; ring
example := skupni_faktor 2 1 1 2 (-1) 3 (by norm_num)
/-- Razlaga 6: 3^(x+1) − 3^(x−1) = 72 ⟺ 3·3ˣ − (1/3)·3ˣ = 72 ⟺ 3ˣ(3 − 1/3) = 72 ⟺ 3ˣ·8/3 = 72 ⟺ 3ˣ = 72·3/8 = 27 = 3³ ⟺ x = 3.
trditev: MAT-SS-2/eksponentne-enacbe#izpostavljanje
besedilo: »$$3^x = 72 \cdot \frac{3}{8} = 27 = 3^3 \;\Rightarrow\; x = 3.$$« -/
theorem izpostavljanje (x : ℝ) : (3 : ℝ) ^ (x + 1) - (3 : ℝ) ^ (x - 1) = 72 ↔ x = 3 := by
  have h1 : (3 : ℝ) ^ (x + 1) = 3 * (3 : ℝ) ^ x := by
    rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring
  have h2 : (3 : ℝ) ^ (x - 1) = 1 / 3 * (3 : ℝ) ^ x := by
    rw [Real.rpow_sub (by norm_num), Real.rpow_one]; ring
  calc (3 : ℝ) ^ (x + 1) - (3 : ℝ) ^ (x - 1) = 72 ↔ 3 * (3 : ℝ) ^ x - 1 / 3 * (3 : ℝ) ^ x = 72 := by
        rw [h1, h2]
    _ ↔ (3 : ℝ) ^ x * (3 - 1 / 3) = 72 := by constructor <;> intro h <;> linarith
    _ ↔ (3 : ℝ) ^ x * (8 / 3) = 72 := by norm_num
    _ ↔ (3 : ℝ) ^ x = 72 * (3 / 8) := by constructor <;> intro h <;> linarith
    _ ↔ (3 : ℝ) ^ x = (3 : ℝ) ^ (3 : ℝ) := by norm_num
    _ ↔ x = 3 := enacenje 3 (by norm_num) (by norm_num) _ _

/-! ## Razlaga 7: nova spremenljivka -/
/-- Razlaga 7: a^(2x) = (aˣ)² in t = aˣ > 0 (a > 0).
trditev: MAT-SS-2/eksponentne-enacbe#kvadrat-potence
besedilo: »Upoštevamo $a^{2x} = \left(a^x\right)^2$ in vpeljemo $t = a^x$. Ker je $a^x > 0$, mora biti tudi $t > 0$« -/
theorem kvadrat_potence (a x : ℝ) (ha : 0 < a) : a ^ (2 * x) = (a ^ x) ^ 2 ∧ 0 < a ^ x :=
  ⟨by rw [mul_comm, Real.rpow_mul ha.le, Real.rpow_two], poz ha x⟩
example := kvadrat_potence 5 2 (by norm_num)
/-- Razlaga 7, korak 1: 4ˣ = (2ˣ)² in 2^(x+1) = 2·2ˣ.
trditev: MAT-SS-2/eksponentne-enacbe#zapis-z-dva
besedilo: »$4^x = \left(2^x\right)^2$, $2^{x+1} = 2 \cdot 2^x$« -/
theorem zapis_z_dva (x : ℝ) : (4 : ℝ) ^ x = ((2 : ℝ) ^ x) ^ 2 ∧ (2 : ℝ) ^ (x + 1) = 2 * 2 ^ x :=
  ⟨stiri x, by rw [vsota (by norm_num), Real.rpow_one]⟩
/-- Razlaga 7, korak 4: vrednosti t ≤ 0 se zavržejo, ker zanje enačba aˣ = t (a > 0) nima rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#zavrzi
besedilo: »**Zavrzi** rešitve $t \le 0$.« -/
theorem zavrzi (a t : ℝ) (ha : 0 < a) (ht : t ≤ 0) : ¬ ∃ x : ℝ, a ^ x = t := brez_resitve a t ha ht
example := zavrzi 2 (-1) (by norm_num) (by norm_num)
/-- Razlaga 7, korak 5: za vsak t > 0 ima enačba aˣ = t (a > 0, a ≠ 1) natanko eno rešitev; če je t = aᵏ, je to x = k.
trditev: MAT-SS-2/eksponentne-enacbe#sprejeti-t
besedilo: »Za vsako sprejeto $t$ reši enačbo $a^x = t$ z enačenjem osnov.« -/
theorem sprejeti_t (a t : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (ht : 0 < t) : (∃! x : ℝ, a ^ x = t) ∧ ∀ k x : ℝ, t = a ^ k → (a ^ x = t ↔ x = k) :=
  ⟨⟨Real.logb a t, Real.rpow_logb ha ha1 ht, fun y hy => (pot ha ha1 (Real.rpow_logb ha ha1 ht) y).1 hy⟩, fun _ x h => pot ha ha1 h.symm x⟩
example := (sprejeti_t 2 8 (by norm_num) (by norm_num) (by norm_num)).2 3 3 (by norm_num)
/-- Povzetek in Ponovitev: x reši p·a^(2x) + q·aˣ + r = 0 natanko tedaj, ko je t = aˣ pozitivna rešitev kvadratne enačbe pt² + qt + r = 0 (a > 0).
trditev: MAT-SS-2/eksponentne-enacbe#nova-spremenljivka
besedilo: »Če nastopata $a^{2x}$ in $a^x$, vpelji $t = a^x$ s pogojem $t > 0$« -/
theorem nova_spremenljivka (a p q r x : ℝ) (ha : 0 < a) : p * a ^ (2 * x) + q * a ^ x + r = 0 ↔ ∃ t, 0 < t ∧ t = a ^ x ∧
    p * t ^ 2 + q * t + r = 0 := by
  rw [(kvadrat_potence a x ha).1]; exact ⟨fun h => ⟨_, poz ha x, rfl, h⟩, by rintro ⟨_, _, rfl, h⟩; exact h⟩
example := nova_spremenljivka 5 1 (-30) 125 2 (by norm_num)
/-- Razlaga 7, premisli: 2ˣ = t pri t ≤ 0 nima rešitve, 2ˣ = 1/2 pa ima rešitev x = −1 (majhen pozitiven t pomeni negativen x).
trditev: MAT-SS-2/eksponentne-enacbe#majhen-t
besedilo: »enačba $2^x = \frac{1}{2}$ ima rešitev $x = -1$« -/
theorem majhen_t (x : ℝ) : (2 : ℝ) ^ x = 1 / 2 ↔ x = -1 := by
  calc (2 : ℝ) ^ x = 1 / 2 ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (-1 : ℝ) := by norm_num
    _ ↔ x = -1 := enacenje 2 (by norm_num) (by norm_num) _ _

/-! ## Razlaga 8: enaka eksponenta -/
/-- Razlaga 8 (in Povzetek): za a, b > 0, a ≠ b iz aᵘ = bᵘ sledi (a/b)ᵘ = 1 = (a/b)⁰ in u = 0.
trditev: MAT-SS-2/eksponentne-enacbe#enaka-eksponenta
besedilo: »Enaki eksponenti, različni osnovi.** Če je $a^{u} = b^{u}$ za različni pozitivni osnovi $a$ in $b$, delimo z $b^u$ in dobimo $\left(\dfrac{a}{b}\right)^u = 1 = \left(\dfrac{a}{b}\right)^0$, zato je $u = 0$.« -/
theorem enaka_eksponenta (a b u : ℝ) (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) (h : a ^ u = b ^ u) : (a / b) ^ u = 1 ∧ (1 : ℝ) = (a / b)
    ^ (0 : ℝ) ∧ u = 0 := by
  have h1 : (a / b) ^ u = 1 := by
    rw [Real.div_rpow ha.le hb.le, h, div_self (Real.rpow_pos_of_pos hb u).ne']
  have hab' : a / b ≠ 1 := by
    intro h2; apply hab; field_simp at h2; linarith
  refine ⟨h1, (Real.rpow_zero _).symm, ?_⟩
  rw [← Real.rpow_zero (a / b)] at h1; exact (enacenje (a / b) (div_pos ha hb) hab' u 0).mp h1
example := enaka_eksponenta (ha := (by norm_num : (0 : ℝ) < 2)) (hb := (by norm_num : (0 : ℝ) < 5)) (hab := (by norm_num : (2 : ℝ) ≠ 5)) (h := (by norm_num : (2 : ℝ) ^ (0 : ℝ) = (5 : ℝ) ^ (0 : ℝ)))
/-- Povzetek: iz aᵘ = bᵘ za različni pozitivni osnovi sledi u = 0 (in obratno).
trditev: MAT-SS-2/eksponentne-enacbe#enaka-eksponenta-povzetek
besedilo: »Iz $a^u = b^u$ za različni pozitivni osnovi sledi $u = 0$« -/
theorem enaka_eksponenta_povzetek (a b u : ℝ) (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) : a ^ u = b ^ u ↔ u = 0 :=
  ⟨fun h => (enaka_eksponenta a b u ha hb hab h).2.2, by rintro rfl; rw [Real.rpow_zero, Real.rpow_zero]⟩
example := enaka_eksponenta_povzetek 2 5 0 (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: za a, b > 0, a ≠ b iz aᵘ = bᵘ sledi u = 0.
trditev: MAT-SS-2/eksponentne-enacbe#enaka-eksponenta-ponovitev
besedilo: »$a^u = b^u$, $a \ne b$ $\Rightarrow$ $u = 0$« -/
theorem enaka_eksponenta_ponovitev (a b u : ℝ) (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) (h : a ^ u = b ^ u) : u = 0 :=
  (enaka_eksponenta a b u ha hb hab h).2.2
example := enaka_eksponenta_ponovitev 2 5 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 8: 2^(x−3) = 5^(x−3) ⟺ x = 3.
trditev: MAT-SS-2/eksponentne-enacbe#dva-pet
besedilo: »Tako je rešitev enačbe $2^{x-3} = 5^{x-3}$ število $x = 3$.« -/
theorem dva_pet (x : ℝ) : (2 : ℝ) ^ (x - 3) = (5 : ℝ) ^ (x - 3) ↔ x = 3 := by
  constructor
  · intro h
    have := (enaka_eksponenta 2 5 (x - 3) (by norm_num) (by norm_num) (by norm_num) h).2.2
    linarith
  · intro h; rw [h]; norm_num

/-! ## Razlaga 10: grafični pogled, obstoj rešitve -/
/-- Razlaga 10: 2ˣ = 8 ⟺ x = 3.
trditev: MAT-SS-2/eksponentne-enacbe#dva-osem
besedilo: »Rešitve enačbe $2^x = 8$ so torej abscise presečišč krivulje $y = 2^x$ in vodoravne premice $y = 8$; presečišče je pri $x = 3$.« -/
theorem dva_osem (x : ℝ) : (2 : ℝ) ^ x = 8 ↔ x = 3 := by
  calc (2 : ℝ) ^ x = 8 ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (3 : ℝ) := by norm_num
    _ ↔ x = 3 := enacenje 2 (by norm_num) (by norm_num) _ _
/-- Razlaga 10 in Bolj natančno (obstoj rešitve): za a > 0, a ≠ 1 in c > 0 ima aˣ = c natanko eno rešitev; pri a = 2: rešitev enačbe 2ˣ = b je pri b = 1
enaka 0, pri 0 < b < 1 pa negativna.
trditev: MAT-SS-2/eksponentne-enacbe#obstoj
besedilo: »Zato ima enačba $a^x = c$ za vsak $c > 0$ natanko eno rešitev« -/
theorem obstoj (a c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : 0 < c) : (∃! x : ℝ, a ^ x = c) ∧ (∀ x : ℝ, (2 : ℝ) ^ x = 1 ↔ x = 0) ∧
    (∀ b x : ℝ, b < 1 → (2 : ℝ) ^ x = b → x < 0) := by
  refine ⟨⟨Real.logb a c, Real.rpow_logb ha ha1 hc, fun y hy => ?_⟩, fun x => ?_, fun b x hb hx => ?_⟩
  · rw [← Real.rpow_logb ha ha1 hc] at hy; exact (enacenje a ha ha1 _ _).mp hy
  · rw [show (1 : ℝ) = (2 : ℝ) ^ (0 : ℝ) by norm_num]; exact enacenje 2 (by norm_num) (by norm_num) _ _
  · have : (2 : ℝ) ^ x < (2 : ℝ) ^ (0 : ℝ) := by rw [Real.rpow_zero]; linarith
    exact (Real.rpow_lt_rpow_left_iff (by norm_num)).mp this
example := obstoj (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hc := (by norm_num : (0 : ℝ) < 5))
/-- Razlaga 10: 2ˣ = 5 ima rešitev, in vsaka rešitev leži med 2,25 in 2,35 (≈ 2,3).
trditev: MAT-SS-2/eksponentne-enacbe#dva-pet-resitev
besedilo: »Rešitev vseeno obstaja, graf jo pokaže blizu $x \approx 2{,}3$.« -/
theorem dva_pet_resitev : (∃ x : ℝ, (2 : ℝ) ^ x = 5) ∧ ∀ x : ℝ, (2 : ℝ) ^ x = 5 → 2.25 < x ∧ x < 2.35 := by
  refine ⟨⟨Real.logb 2 5, Real.rpow_logb (by norm_num) (by norm_num) (by norm_num)⟩, fun x hx => ?_⟩
  have h1 : (0 : ℝ) < (2 : ℝ) ^ (2.25 : ℝ) ∧ (2 : ℝ) ^ (2.25 : ℝ) < 5 :=
    koren_med (p := 9) (q := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (5 : ℝ) < (2 : ℝ) ^ (2.35 : ℝ) ∧ (2 : ℝ) ^ (2.35 : ℝ) < 6 :=
    koren_med (p := 47) (q := 20) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num)
  rw [← hx] at h1 h2
  exact ⟨(Real.rpow_lt_rpow_left_iff (by norm_num)).mp h1.2, (Real.rpow_lt_rpow_left_iff (by norm_num)).mp h2.1⟩

/-! ## Razlaga 11: neenačbe -/
/-- Razlaga 11: rešitve neenačbe f(x) < g(x) so abscise, pri katerih je točka grafa f pod točko grafa g; pri f(x) > g(x) je nad njo.
trditev: MAT-SS-2/eksponentne-enacbe#graficno
besedilo: »Neenačbo $f(x) < g(x)$ rešimo grafično tako, da poiščemo vse $x$, pri katerih leži graf funkcije $f$ **pod** grafom funkcije $g$ (pri $f(x) > g(x)$ iščemo, kje leži **nad** njim)« -/
theorem graficno (f g : ℝ → ℝ) : {x | f x < g x} = {x | ∃ P ∈ {T : ℝ × ℝ | T.2 = f T.1}, ∃ Q ∈ {T : ℝ × ℝ | T.2 = g T.1}, P.1 = x ∧
    Q.1 = x ∧ P.2 < Q.2} ∧ {x | f x > g x} = {x | ∃ P ∈ {T : ℝ × ℝ | T.2 = f T.1}, ∃ Q ∈ {T : ℝ × ℝ | T.2 = g T.1}, P.1 = x ∧ Q.1 = x ∧
    Q.2 < P.2} := by
  constructor <;> ext x <;> constructor
  · exact fun h => ⟨(x, f x), rfl, (x, g x), rfl, rfl, rfl, h⟩
  · rintro ⟨⟨x, y⟩, h1, ⟨z, w⟩, h2, rfl, h3, h⟩; obtain rfl : y = f x := h1
    obtain rfl : z = x := h3
    obtain rfl : w = g z := h2
    exact h
  · exact fun h => ⟨(x, f x), rfl, (x, g x), rfl, rfl, rfl, h⟩
  · rintro ⟨⟨x, y⟩, h1, ⟨z, w⟩, h2, rfl, h3, h⟩; obtain rfl : y = f x := h1
    obtain rfl : z = x := h3
    obtain rfl : w = g z := h2
    exact h
/-- Razlaga 11, korak 4: pri zveznih f, g brez presečišča na [p, q] graf f ostane na isti strani grafa g (na začetku pod njim → povsod pod njim); rešitve z
≤ so rešitve z < skupaj z abscisami presečišč, te pa v rešitev z < ne sodijo.
trditev: MAT-SS-2/eksponentne-enacbe#odcitaj
besedilo: »Odčitaj intervale, na katerih je graf $f$ pod grafom $g$ (pri $>$ in $\ge$ nad njim). Pri znaku $\le$ ali $\ge$ abscise presečišč vključi, pri $<$ ali $>$ ne.« -/
theorem odcitaj (f g : ℝ → ℝ) : {x | f x ≤ g x} = {x | f x < g x} ∪ {x | f x = g x} ∧ Disjoint {x | f x < g x} {x | f x = g x} ∧ ∀ p q : ℝ,
    ContinuousOn f (Set.Icc p q) → ContinuousOn g (Set.Icc p q) → (∀ x ∈ Set.Icc p q, f x ≠ g x) → f p < g p → ∀ x ∈ Set.Icc p q,
    f x < g x := by
  refine ⟨Set.ext fun x => show f x ≤ g x ↔ f x < g x ∨ f x = g x from le_iff_lt_or_eq, Set.disjoint_left.2 fun x h1 h2 => (ne_of_lt h1) h2, fun p q hf hg hn hp x hx => ?_⟩
  by_contra h
  obtain ⟨z, hz, e⟩ := intermediate_value_Icc hx.1 ((hf.sub hg).mono (Set.Icc_subset_Icc_right hx.2))
    (show (0 : ℝ) ∈ Set.Icc (f p - g p) (f x - g x) from ⟨by linarith, by linarith [not_lt.1 h]⟩)
  exact hn z ⟨hz.1, hz.2.trans hx.2⟩ (sub_eq_zero.1 e)
example := (odcitaj (fun x => x) (fun _ => 3)).2.2 0 2 continuousOn_id continuousOn_const (fun x hx h => by
  have h' : x = 3 := h; linarith [hx.2]) (by norm_num) 1 ⟨by norm_num, by norm_num⟩
/-- Razlaga 11: 2ˣ < 8 ⟺ x < 3 in (1/2)ˣ < 8 ⟺ x > −3 (presečišči (3, 8) in (−3, 8)).
trditev: MAT-SS-2/eksponentne-enacbe#neenacbi
besedilo: »Naraščajoča krivulja $y = 2^x$ je pod premico $y = 8$ levo od presečišča $(3, 8)$, zato velja za $x < 3$. Padajoča krivulja $y = \left(\frac{1}{2}\right)^x$ pa je pod premico $y = 8$ desno od presečišča $(-3, 8)$, zato neenačbo $\left(\frac{1}{2}\right)^x < 8$ rešijo vsi $x > -3$.« -/
theorem neenacbi (x : ℝ) : ((2 : ℝ) ^ x < 8 ↔ x < 3) ∧ ((1 / 2 : ℝ) ^ x < 8 ↔ -3 < x) := by
  constructor
  · rw [show (8 : ℝ) = (2 : ℝ) ^ (3 : ℝ) by norm_num]; exact Real.rpow_lt_rpow_left_iff (by norm_num)
  · rw [show (8 : ℝ) = (1 / 2 : ℝ) ^ (-3 : ℝ) by norm_num [Real.rpow_neg]]
    exact Real.rpow_lt_rpow_left_iff_of_base_lt_one (by norm_num) (by norm_num)
/-- Obrazec pri Primeru 1: aᵘ = aᵛ ⟺ u = v; 1/aⁿ = a⁻ⁿ; √a = a^(1/2); (aᵐ)ⁿ = a^(mn) (a > 0, a ≠ 1).
trditev: MAT-SS-2/eksponentne-enacbe#obrazec1
besedilo: »$a^{u} = a^{v} \iff u = v$ (za $a > 0$, $a \ne 1$); $\;\dfrac{1}{a^n} = a^{-n}$, $\;\sqrt{a} = a^{\frac{1}{2}}$, $\;(a^m)^n = a^{mn}$« -/
theorem obrazec1 (a u v m n : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (a ^ u = a ^ v ↔ u = v) ∧ 1 / a ^ n = a ^ (-n) ∧ √a = a ^ (1 / 2 : ℝ) ∧
    (a ^ m) ^ n = a ^ (m * n) :=
  ⟨enacenje a ha ha1 u v, by rw [Real.rpow_neg ha.le, one_div], Real.sqrt_eq_rpow a, (Real.rpow_mul ha.le m n).symm⟩
example := obrazec1 3 2 5 3 4 (by norm_num) (by norm_num)

/-! ## Primer 1 -/
/-- Primer 1 a): 1/27 = 1/3³ = 3^(−3); 3^(2x−1) = 1/27 ⟺ 3^(2x−1) = 3^(−3) ⟺ 2x − 1 = −3 ⟺ 2x = −2 ⟺ x = −1; preizkus 3^(2·(−1)−1) = 3^(−3) = 1/27.
trditev: MAT-SS-2/eksponentne-enacbe#primer1a
besedilo: »Desno stran zapišemo s potenco števila $3$: $\dfrac{1}{27} = \dfrac{1}{3^3} = 3^{-3}$.« -/
theorem primer1a (x : ℝ) : (1 : ℝ) / 27 = 1 / 3 ^ 3 ∧ (1 : ℝ) / 3 ^ 3 = (3 : ℝ) ^ (-3 : ℝ) ∧ ((3 : ℝ) ^ (2 * x - 1) = 1 / 27 ↔ x = -1) ∧
    (3 : ℝ) ^ (2 * (-1 : ℝ) - 1) = (3 : ℝ) ^ (-3 : ℝ) ∧ (3 : ℝ) ^ (-3 : ℝ) = 1 / 27 := by
  refine ⟨by norm_num, by norm_num [Real.rpow_neg], ?_, by norm_num, by norm_num [Real.rpow_neg]⟩
  calc (3 : ℝ) ^ (2 * x - 1) = 1 / 27 ↔ (3 : ℝ) ^ (2 * x - 1) = (3 : ℝ) ^ (-3 : ℝ) := by
        norm_num [Real.rpow_neg]
    _ ↔ 2 * x - 1 = -3 := enacenje 3 (by norm_num) (by norm_num) _ _
    _ ↔ 2 * x = -2 := by constructor <;> intro h <;> linarith
    _ ↔ x = -1 := by constructor <;> intro h <;> linarith
/-- Primer 1 a): 3^(2x−1) = 3⁻³ ⟺ 2x − 1 = −3 ⟺ 2x = −2 ⟺ x = −1.
trditev: MAT-SS-2/eksponentne-enacbe#p1a-resitev
besedilo: »Dobimo $3^{2x-1} = 3^{-3}$, zato je $2x - 1 = -3$, $2x = -2$ in $x = -1$.« -/
theorem p1a_resitev (x : ℝ) : ((3 : ℝ) ^ (2 * x - 1) = 3 ^ (-3 : ℝ) ↔ 2 * x - 1 = -3) ∧ (2 * x - 1 = -3 ↔ 2 * x = -2) ∧
    (2 * x = -2 ↔ x = -1) :=
  ⟨enacenje 3 (by norm_num) (by norm_num) _ _, by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith⟩
/-- Primer 1 a), preizkus: 3^(2·(−1)−1) = 3⁻³ = 1/27.
trditev: MAT-SS-2/eksponentne-enacbe#p1a-preizkus
besedilo: »Preizkus: $3^{2 \cdot (-1) - 1} = 3^{-3} = \dfrac{1}{27}$. Ujema se.« -/
theorem p1a_preizkus : (3 : ℝ) ^ (2 * (-1) - 1 : ℝ) = 3 ^ (-3 : ℝ) ∧ (3 : ℝ) ^ (-3 : ℝ) = 1 / 27 := (primer1a 0).2.2.2
/-- Primer 1 b): 4ˣ = (2²)ˣ = 2^(2x), 8√2 = 2³·2^(1/2) = 2^(7/2); 4ˣ = 8√2 ⟺ 2^(2x) = 2^(7/2) ⟺ 2x = 7/2 ⟺ x = 7/4.
trditev: MAT-SS-2/eksponentne-enacbe#primer1b
besedilo: »Obe strani zapišemo s potenco števila $2$: $4^x = \left(2^2\right)^x = 2^{2x}$ in $8\sqrt{2} = 2^3 \cdot 2^{\frac{1}{2}} = 2^{\frac{7}{2}}$.« -/
theorem primer1b (x : ℝ) : (4 : ℝ) ^ x = (2 : ℝ) ^ (2 * x) ∧ 8 * Real.sqrt 2 = (2 : ℝ) ^ (3 : ℝ) * (2 : ℝ) ^ (1 / 2 : ℝ) ∧ (2 : ℝ)
    ^ (3 : ℝ) * (2 : ℝ) ^ (1 / 2 : ℝ) = (2 : ℝ) ^ (7 / 2 : ℝ) ∧ ((4 : ℝ) ^ x = 8 * Real.sqrt 2 ↔ x = 7 / 4) := by
  have h4 : (4 : ℝ) ^ x = (2 : ℝ) ^ (2 * x) := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
  have hs1 : 8 * Real.sqrt 2 = (2 : ℝ) ^ (3 : ℝ) * (2 : ℝ) ^ (1 / 2 : ℝ) := by
    rw [Real.sqrt_eq_rpow]; norm_num
  have hs2 : (2 : ℝ) ^ (3 : ℝ) * (2 : ℝ) ^ (1 / 2 : ℝ) = (2 : ℝ) ^ (7 / 2 : ℝ) := by
    rw [← Real.rpow_add (by norm_num)]; norm_num
  refine ⟨h4, hs1, hs2, ?_⟩
  calc (4 : ℝ) ^ x = 8 * Real.sqrt 2 ↔ (2 : ℝ) ^ (2 * x) = (2 : ℝ) ^ (7 / 2 : ℝ) := by
        rw [h4, hs1, hs2]
    _ ↔ 2 * x = 7 / 2 := enacenje 2 (by norm_num) (by norm_num) _ _
    _ ↔ x = 7 / 4 := by constructor <;> intro h <;> linarith
/-- Primer 1 b): 2^(2x) = 2^(7/2) ⟺ 2x = 7/2 ⟺ x = 7/4.
trditev: MAT-SS-2/eksponentne-enacbe#p1b-resitev
besedilo: »Iz $2^{2x} = 2^{\frac{7}{2}}$ sledi $2x = \dfrac{7}{2}$ in $x = \dfrac{7}{4}$.« -/
theorem p1b_resitev (x : ℝ) : ((2 : ℝ) ^ (2 * x) = 2 ^ (7 / 2 : ℝ) ↔ 2 * x = 7 / 2) ∧ (2 * x = 7 / 2 ↔ x = 7 / 4) :=
  ⟨enacenje 2 (by norm_num) (by norm_num) _ _, by constructor <;> intro h <;> linarith⟩
/-- Primer 1 b), preizkus: 4^(7/4) = 2^(7/2) ≈ 11,31 in 8·1,414 ≈ 11,31.
trditev: MAT-SS-2/eksponentne-enacbe#primer1b-preizkus
besedilo: »Preizkus: $4^{\frac{7}{4}} = 2^{\frac{7}{2}} \approx 11{,}31$ in $8\sqrt{2} \approx 8 \cdot 1{,}414 \approx 11{,}31$.« -/
theorem primer1b_preizkus : (4 : ℝ) ^ (7 / 4 : ℝ) = (2 : ℝ) ^ (7 / 2 : ℝ) ∧
    (11.305 < (2 : ℝ) ^ (7 / 2 : ℝ) ∧ (2 : ℝ) ^ (7 / 2 : ℝ) < 11.315) ∧ (11.305 < (8 : ℝ) * 1.414 ∧ (8 : ℝ) * 1.414 < 11.315) := by
  refine ⟨?_, koren_med (p := 7) (q := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num), by norm_num⟩
  rw [(primer1b (7 / 4)).1]; norm_num
/-- Primer 1, odgovor: 3^(2x−1) = 1/27 ⟺ x = −1; 4ˣ = 8√2 ⟺ x = 7/4.
trditev: MAT-SS-2/eksponentne-enacbe#p1-odgovor
besedilo: »Odgovor: rešitev enačbe a) je $x = -1$, rešitev enačbe b) je $x = \dfrac{7}{4}$.« -/
theorem p1_odgovor (x : ℝ) : ((3 : ℝ) ^ (2 * x - 1) = 1 / 27 ↔ x = -1) ∧ ((4 : ℝ) ^ x = 8 * √2 ↔ x = 7 / 4) :=
  ⟨(primer1a x).2.2.1, (primer1b x).2.2.2⟩
/-- Obrazec pri Primeru 2: a^(x+n) = aⁿ·aˣ; skupni faktor: p·a^(x+n) + q·aˣ = aˣ(p·aⁿ + q); aᵘ = aᵛ ⟺ u = v (a > 0, a ≠ 1).
trditev: MAT-SS-2/eksponentne-enacbe#obrazec2
besedilo: »$a^{x+n} = a^n \cdot a^x$; izpostavimo skupni faktor $a^x$, nato $a^{u} = a^{v} \iff u = v$« -/
theorem obrazec2 (a p q n x u v : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : a ^ (x + n) = a ^ n * a ^ x ∧ p * a ^ (x + n)
    + q * a ^ x = a ^ x * (p * a ^ n + q) ∧ (a ^ u = a ^ v ↔ u = v) :=
  ⟨vsota ha x n, by rw [vsota ha]; ring, enacenje a ha ha1 u v⟩
example := obrazec2 2 1 1 2 3 4 5 (by norm_num) (by norm_num)

/-! ## Primer 2 -/
/-- Primer 2: 2^(x+2) = 4·2ˣ in 2^(x−1) = (1/2)·2ˣ.
trditev: MAT-SS-2/eksponentne-enacbe#p2-cleni
besedilo: »Člene zapišemo s potenco $2^x$: $2^{x+2} = 4 \cdot 2^x$ in $2^{x-1} = \dfrac{1}{2} \cdot 2^x$.« -/
theorem p2_cleni (x : ℝ) : (2 : ℝ) ^ (x + 2) = 4 * 2 ^ x ∧ (2 : ℝ) ^ (x - 1) = 1 / 2 * 2 ^ x :=
  ⟨by rw [vsota (by norm_num)]; norm_num, by rw [sub_eq_add_neg, vsota (by norm_num)]; norm_num⟩
/-- Primer 2: enačba je enakovredna 2ˣ(4 + 1/2) = 36 in 2ˣ·9/2 = 36.
trditev: MAT-SS-2/eksponentne-enacbe#p2-izpostavimo
besedilo: »Izpostavimo $2^x$: $2^x \left(4 + \dfrac{1}{2}\right) = 36$, torej $2^x \cdot \dfrac{9}{2} = 36$.« -/
theorem p2_izpostavimo (x : ℝ) : ((2 : ℝ) ^ (x + 2) + 2 ^ (x - 1) = 36 ↔ (2 : ℝ) ^ x * (4 + 1 / 2) = 36) ∧
    ((2 : ℝ) ^ x * (4 + 1 / 2) = 36 ↔ (2 : ℝ) ^ x * (9 / 2) = 36) :=
  ⟨by rw [(p2_cleni x).1, (p2_cleni x).2]; constructor <;> intro h <;> linarith, by norm_num⟩
/-- Primer 2: 2ˣ·9/2 = 36 ⟺ 2ˣ = 36·2/9, to pa je 8.
trditev: MAT-SS-2/eksponentne-enacbe#p2-delimo
besedilo: »Delimo z $\dfrac{9}{2}$: $2^x = 36 \cdot \dfrac{2}{9} = 8$.« -/
theorem p2_delimo (x : ℝ) : ((2 : ℝ) ^ x * (9 / 2) = 36 ↔ (2 : ℝ) ^ x = 36 * (2 / 9)) ∧ (36 : ℝ) * (2 / 9) = 8 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num⟩
/-- Primer 2: 8 = 2³, zato je 2ˣ = 8 ⟺ x = 3.
trditev: MAT-SS-2/eksponentne-enacbe#p2-osem
besedilo: »Ker je $8 = 2^3$, je $x = 3$.« -/
theorem p2_osem (x : ℝ) : (8 : ℝ) = 2 ^ (3 : ℝ) ∧ ((2 : ℝ) ^ x = 8 ↔ x = 3) := ⟨by norm_num, dva_osem x⟩
/-- Primer 2, preizkus: pri x = 3 je 2⁵ + 2² = 32 + 4 = 36.
trditev: MAT-SS-2/eksponentne-enacbe#p2-preizkus
besedilo: »Preizkus: $2^{5} + 2^{2} = 32 + 4 = 36$. Ujema se.« -/
theorem p2_preizkus : (2 : ℝ) ^ (3 + 2 : ℝ) + 2 ^ (3 - 1 : ℝ) = 2 ^ 5 + 2 ^ 2 ∧ (2 : ℝ) ^ 5 + 2 ^ 2 = 32 + 4 ∧ (32 : ℝ) + 4 = 36 := by norm_num
/-- Primer 2: 2^(x+2) + 2^(x−1) = 36 ⟺ 4·2ˣ + (1/2)·2ˣ = 36 ⟺ 2ˣ(4 + 1/2) = 36 ⟺ 2ˣ·9/2 = 36 ⟺ 2ˣ = 36·2/9 = 8 = 2³ ⟺ x = 3; preizkus 2⁵ + 2² = 32 + 4 =
36.
trditev: MAT-SS-2/eksponentne-enacbe#primer2
besedilo: »Odgovor: rešitev enačbe je $x = 3$.« -/
theorem primer2 (x : ℝ) : ((2 : ℝ) ^ (x + 2) + (2 : ℝ) ^ (x - 1) = 36 ↔ x = 3) ∧ (2 : ℝ) ^ ((3 : ℝ) + 2) + (2 : ℝ) ^ ((3 : ℝ) - 1)
    = 32 + 4 ∧ (32 : ℝ) + 4 = 36 := by
  have h1 : (2 : ℝ) ^ (x + 2) = 4 * (2 : ℝ) ^ x := by
    rw [Real.rpow_add (by norm_num), mul_comm]; norm_num
  have h2 : (2 : ℝ) ^ (x - 1) = 1 / 2 * (2 : ℝ) ^ x := by
    rw [Real.rpow_sub (by norm_num), Real.rpow_one]; ring
  refine ⟨?_, by norm_num, by norm_num⟩
  calc (2 : ℝ) ^ (x + 2) + (2 : ℝ) ^ (x - 1) = 36 ↔ 4 * (2 : ℝ) ^ x + 1 / 2 * (2 : ℝ) ^ x = 36 := by
        rw [h1, h2]
    _ ↔ (2 : ℝ) ^ x * (4 + 1 / 2) = 36 := by constructor <;> intro h <;> linarith
    _ ↔ (2 : ℝ) ^ x * (9 / 2) = 36 := by norm_num
    _ ↔ (2 : ℝ) ^ x = 36 * (2 / 9) := by constructor <;> intro h <;> linarith
    _ ↔ (2 : ℝ) ^ x = 8 := by norm_num
    _ ↔ x = 3 := dva_osem x

/-! ## Primer 3 -/
/-- Obrazec pri Primeru 3: 9ˣ = (3ˣ)², 3^(x+1) = 3·3ˣ, 3ˣ > 0; pri a ≠ 0 in D = b² − 4ac ≥ 0 sta rešitvi at² + bt + c = 0 natanko (−b ± √D)/(2a).
trditev: MAT-SS-2/eksponentne-enacbe#obrazec3
besedilo: »$9^x = \left(3^x\right)^2$, $\;3^{x+1} = 3 \cdot 3^x$; nova spremenljivka $t = 3^x$, $t > 0$; $\;t_{1,2} = \dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$« -/
theorem obrazec3 (x a b c t : ℝ) (ha : a ≠ 0) (hD : 0 ≤ b ^ 2 - 4 * a * c) : (9 : ℝ) ^ x = ((3 : ℝ) ^ x) ^ 2 ∧ (3 : ℝ) ^ (x + 1)
    = 3 * 3 ^ x ∧ (0 : ℝ) < 3 ^ x ∧ (a * t ^ 2 + b * t + c = 0 ↔ t = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ∨
    t = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a)) :=
  ⟨devet x, (cleni x).1, poz (by norm_num) x, by
    rw [← quadratic_eq_zero_iff ha (show discrim a b c = √(b ^ 2 - 4 * a * c) * √(b ^ 2 - 4 * a * c) by rw [Real.mul_self_sqrt hD, discrim]),
      pow_two]⟩
example := obrazec3 2 1 (-6) (-27) 9 (by norm_num) (by norm_num)
/-- Primer 3: 9ˣ = (3²)ˣ = (3ˣ)² in 2·3^(x+1) = 2·3·3ˣ = 6·3ˣ.
trditev: MAT-SS-2/eksponentne-enacbe#p3-cleni
besedilo: »Vse potence zapišemo s $3^x$: $9^x = \left(3^2\right)^x = \left(3^x\right)^2$ in $2 \cdot 3^{x+1} = 2 \cdot 3 \cdot 3^x = 6 \cdot 3^x$.« -/
theorem p3_cleni (x : ℝ) : ((9 : ℝ) ^ x = (3 ^ 2) ^ x ∧ ((3 : ℝ) ^ 2) ^ x = (3 ^ x) ^ 2) ∧ 2 * (3 : ℝ) ^ (x + 1) = 2 * 3 * 3 ^ x ∧
    2 * 3 * (3 : ℝ) ^ x = 6 * 3 ^ x :=
  ⟨⟨by norm_num, kvad 3 x (by norm_num)⟩, by rw [(cleni x).1]; ring, by ring⟩
/-- Primer 3: enačba je enakovredna (3ˣ)² − 6·3ˣ − 27 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#p3-enacba
besedilo: »Enačba se glasi $\left(3^x\right)^2 - 6 \cdot 3^x - 27 = 0$.« -/
theorem p3_enacba (x : ℝ) : (9 : ℝ) ^ x - 2 * 3 ^ (x + 1) - 27 = 0 ↔ ((3 : ℝ) ^ x) ^ 2 - 6 * 3 ^ x - 27 = 0 := by
  rw [devet, (p3_cleni x).2.1, (p3_cleni x).2.2]
/-- Primer 3: s t = 3ˣ, ki je pozitiven, se enačba glasi t² − 6t − 27 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#p3-uvedba
besedilo: »Vpeljemo $t = 3^x$, kjer je $t > 0$: $\;t^2 - 6t - 27 = 0$.« -/
theorem p3_uvedba (x t : ℝ) (ht : t = 3 ^ x) : 0 < t ∧ ((9 : ℝ) ^ x - 2 * 3 ^ (x + 1) - 27 = 0 ↔ t ^ 2 - 6 * t - 27 = 0) :=
  ⟨ht ▸ poz (by norm_num) x, by rw [p3_enacba, ht]⟩
example := p3_uvedba 2 _ rfl
/-- Primer 3: t = −3 zavržemo, ker 3ˣ ni nikoli negativno.
trditev: MAT-SS-2/eksponentne-enacbe#p3-zavrzemo
besedilo: »Rešitev $t_2 = -3$ zavržemo, ker $3^x$ ne more biti negativno.« -/
theorem p3_zavrzemo : (∀ x : ℝ, ¬ (3 : ℝ) ^ x < 0) ∧ ¬ ∃ x : ℝ, (3 : ℝ) ^ x = -3 :=
  ⟨fun x => (poz (by norm_num) x).le.not_gt, brez_resitve_primeri.2.2.2⟩
/-- Primer 3: 9 = 3² in 3ˣ = 9 ⟺ x = 2.
trditev: MAT-SS-2/eksponentne-enacbe#p3-resitev
besedilo: »Iz $3^x = 9 = 3^2$ dobimo $x = 2$.« -/
theorem p3_resitev (x : ℝ) : (9 : ℝ) = 3 ^ (2 : ℝ) ∧ ((3 : ℝ) ^ x = 9 ↔ x = 2) := ⟨by norm_num, pot (by norm_num) (by norm_num) (by norm_num) x⟩
/-- Primer 3, preizkus: 9² − 2·3³ − 27 = 81 − 54 − 27 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#p3-preizkus
besedilo: »Preizkus: $9^2 - 2 \cdot 3^3 - 27 = 81 - 54 - 27 = 0$. Ujema se.« -/
theorem p3_preizkus : (9 : ℝ) ^ 2 - 2 * 3 ^ 3 - 27 = 81 - 54 - 27 ∧ (81 : ℝ) - 54 - 27 = 0 := by norm_num
/-- Primer 3: 9ˣ = (3ˣ)², 2·3^(x+1) = 6·3ˣ; 9ˣ − 2·3^(x+1) − 27 = 0 ⟺ t² − 6t − 27 = 0 (t = 3ˣ) ⟺ (t − 9)(t + 3) = 0 ⟺ t = 9 ali t = −3 ⟺ t = 9 (t = −3 < 0
zavržemo) ⟺ 3ˣ = 3² ⟺ x = 2.
trditev: MAT-SS-2/eksponentne-enacbe#primer3
besedilo: »enačba ima eno rešitev, $x = 2$« -/
theorem primer3 (x : ℝ) : (9 : ℝ) ^ x - 2 * (3 : ℝ) ^ (x + 1) - 27 = 0 ↔ x = 2 := by
  have ht : 0 < (3 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  have h3 : 2 * (3 : ℝ) ^ (x + 1) = 6 * (3 : ℝ) ^ x := by
    rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring
  calc (9 : ℝ) ^ x - 2 * (3 : ℝ) ^ (x + 1) - 27 = 0
      ↔ ((3 : ℝ) ^ x) ^ 2 - 6 * (3 : ℝ) ^ x - 27 = 0 := by rw [devet, h3]
    _ ↔ ((3 : ℝ) ^ x - 9) * ((3 : ℝ) ^ x - (-3)) = 0 := by
        rw [show ((3 : ℝ) ^ x - 9) * ((3 : ℝ) ^ x - (-3)) = ((3 : ℝ) ^ x) ^ 2 - 6 * (3 : ℝ) ^ x - 27 by
          ring]
    _ ↔ (3 : ℝ) ^ x = 9 ∨ (3 : ℝ) ^ x = -3 := kvadratna _ _ _
    _ ↔ (3 : ℝ) ^ x = 9 := by
        constructor
        · rintro (h | h)
          · exact h
          · linarith
        · exact Or.inl
    _ ↔ (3 : ℝ) ^ x = (3 : ℝ) ^ (2 : ℝ) := by norm_num
    _ ↔ x = 2 := enacenje 3 (by norm_num) (by norm_num) _ _
/-- Primer 3: D = 36 + 108 = 144, t₁,₂ = (6 ± 12)/2 = 9, −3; preizkus 9² − 2·3³ − 27 = 81 − 54 − 27 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#primer3-racun
besedilo: »Diskriminanta je $D = 36 + 108 = 144$, zato je $t_{1,2} = \dfrac{6 \pm 12}{2}$, torej $t_1 = 9$ in $t_2 = -3$.« -/
theorem primer3_racun : (-6 : ℝ) ^ 2 - 4 * 1 * (-27) = 36 + 108 ∧ (36 : ℝ) + 108 = 144 ∧ Real.sqrt 144 = 12 ∧ ((6 : ℝ) + 12) / 2 = 9 ∧
    ((6 : ℝ) - 12) / 2 = -3 ∧ (9 : ℝ) ^ (2 : ℝ) - 2 * (3 : ℝ) ^ ((2 : ℝ) + 1) - 27 = 81 - 54 - 27 ∧ (81 : ℝ) - 54 - 27 = 0 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (144 : ℝ) = 12 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Primer 4: turnir -/
/-- Obrazec pri Primeru 4: (1/2)ⁿ = 1/2ⁿ; aᵘ = aᵛ ⟺ u = v (a > 0, a ≠ 1).
trditev: MAT-SS-2/eksponentne-enacbe#obrazec4
besedilo: »$\left(\frac{1}{2}\right)^n = \dfrac{1}{2^n}$; $\;a^{u} = a^{v} \iff u = v$ (za $a > 0$, $a \ne 1$)« -/
theorem obrazec4 (n a u v : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (1 / 2 : ℝ) ^ n = 1 / 2 ^ n ∧ (a ^ u = a ^ v ↔ u = v) :=
  ⟨by rw [Real.div_rpow (by norm_num) (by norm_num), Real.one_rpow], enacenje a ha ha1 u v⟩
example := obrazec4 7 (1 / 2) 3 5 (by norm_num) (by norm_num)
/-- Primer 4: če je na začetku 256 igralcev in jih po vsakem krogu ostane polovica, sta po n krogih ostala 2 natanko tedaj, ko je 256·(1/2)ⁿ = 2.
trditev: MAT-SS-2/eksponentne-enacbe#p4-enacba
besedilo: »Iščemo krog, po katerem ostaneta $2$ igralca, zato postavimo enačbo $256 \cdot \left(\frac{1}{2}\right)^n = 2$.« -/
theorem p4_enacba (N : ℕ → ℝ) (h0 : N 0 = 256) (h : ∀ n, N (n + 1) = N n / 2) (n : ℕ) : N n = 2 ↔ 256 * (1 / 2 : ℝ) ^ n = 2 := by
  have e : N n = 256 * (1 / 2) ^ n := by
    induction n with
    | zero => simpa using h0
    | succ n ih => rw [h, ih, pow_succ]; ring
  rw [e]
example := p4_enacba (fun n => 256 * (1 / 2) ^ n) (by norm_num) (fun n => by ring) 7
/-- Primer 4: 256·(1/2)ⁿ = 2 ⟺ (1/2)ⁿ = 2/256, to pa je 1/128.
trditev: MAT-SS-2/eksponentne-enacbe#p4-delimo
besedilo: »Delimo z $256$: $\left(\frac{1}{2}\right)^n = \frac{2}{256} = \frac{1}{128}$.« -/
theorem p4_delimo (n : ℝ) : (256 * (1 / 2 : ℝ) ^ n = 2 ↔ (1 / 2 : ℝ) ^ n = 2 / 256) ∧ (2 : ℝ) / 256 = 1 / 128 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num⟩
/-- Primer 4: 256·(1/2)ⁿ = 2 ⟺ (1/2)ⁿ = 2/256 = 1/128 ⟺ (1/2)ⁿ = (1/2)⁷ (128 = 2⁷) ⟺ n = 7.
trditev: MAT-SS-2/eksponentne-enacbe#primer4
besedilo: »Ker je $128 = 2^7$, je $\frac{1}{128} = \left(\frac{1}{2}\right)^7$ in $n = 7$.« -/
theorem primer4 (n : ℝ) : 256 * (1 / 2 : ℝ) ^ n = 2 ↔ n = 7 := by
  calc 256 * (1 / 2 : ℝ) ^ n = 2 ↔ (1 / 2 : ℝ) ^ n = 2 / 256 := by
        constructor <;> intro h <;> linarith
    _ ↔ (1 / 2 : ℝ) ^ n = 1 / 128 := by norm_num
    _ ↔ (1 / 2 : ℝ) ^ n = (1 / 2 : ℝ) ^ (7 : ℝ) := by norm_num
    _ ↔ n = 7 := enacenje (1 / 2) (by norm_num) (by norm_num) _ _
/-- Primer 4, premisli: 128 = 2⁷, 256·1/128 = 2; finale je osmi krog: 256·(1/2)⁸ = 1 zmagovalec.
trditev: MAT-SS-2/eksponentne-enacbe#primer4-racun
besedilo: »Ker je $128 = 2^7$, je $\frac{1}{128} = \left(\frac{1}{2}\right)^7$ in $n = 7$. Preizkus: $256 \cdot \frac{1}{128} = 2$. Po $7$ krogih ostaneta finalista. Finale je še en krog, zato ima turnir $8$ krogov; po njem ostane $256 \cdot \left(\frac{1}{2}\right)^8 = 1$ zmagovalec.« -/
theorem primer4_racun : (128 : ℝ) = 2 ^ 7 ∧ (256 : ℝ) * (1 / 128) = 2 ∧ (7 : ℝ) + 1 = 8 ∧
    256 * (1 / 2 : ℝ) ^ (8 : ℝ) = 1 := by norm_num

/-! ## Primer 5: neenačbi -/
/-- Pomožno: za t < 0 in t > 1 je 2ᵗ > 1 + t, za 0 ≤ t ≤ 1 pa 2ᵗ ≤ 1 + t.
pomozno -/
theorem dve_na_t (t : ℝ) : (t < 0 → 1 + t < (2 : ℝ) ^ t) ∧ (1 < t → 1 + t < (2 : ℝ) ^ t) ∧ (0 ≤ t → t ≤ 1 → (2 : ℝ) ^ t ≤ 1 + t) := by
  have hl1 := Real.log_two_gt_d9
  have hl2 := Real.log_two_lt_d9
  have hdef : ∀ s : ℝ, (2 : ℝ) ^ s = Real.exp (Real.log 2 * s) :=
    fun s => Real.rpow_def_of_pos (by norm_num) s
  refine ⟨fun ht => ?_, fun ht => ?_, fun h0 h1 => ?_⟩
  · rw [hdef]
    have := Real.add_one_le_exp (Real.log 2 * t)
    nlinarith
  · rw [show t = (t - 1) + 1 by ring, Real.rpow_add (by norm_num), Real.rpow_one, hdef]
    have := Real.add_one_le_exp (Real.log 2 * (t - 1))
    nlinarith
  · have hc := convexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ (Real.log 2))
      (show (0 : ℝ) ≤ 1 - t by linarith) h0 (by ring)
    simp only [smul_eq_mul, mul_zero, zero_add, Real.exp_zero, mul_one, Real.exp_log (show (0 : ℝ) < 2 by norm_num)] at hc
    rw [hdef, mul_comm]; linarith
/-- Obrazec pri Primeru 5: neenačbo f(x) < g(x) rešijo abscise točk, v katerih je graf f pod grafom g.
trditev: MAT-SS-2/eksponentne-enacbe#obrazec5
besedilo: »Neenačbo $f(x) < g(x)$ rešijo abscise točk, v katerih je graf $f$ pod grafom $g$« -/
theorem obrazec5 (f g : ℝ → ℝ) : {x | f x < g x} = {x | ∃ P ∈ {T : ℝ × ℝ | T.2 = f T.1}, ∃ Q ∈ {T : ℝ × ℝ | T.2 = g T.1},
    P.1 = x ∧ Q.1 = x ∧ P.2 < Q.2} := (graficno f g).1
/-- Primer 5, točke krivulje: (−1; 0,5), (0, 1), (1, 2), (2, 4), (3, 8); 6 − 2 = 4; 2^(1/2) ≈ 1,41 < 1,5.
trditev: MAT-SS-2/eksponentne-enacbe#primer5-tocke
besedilo: »b) Med presečiščema je krivulja pod premico: pri $x = \frac{1}{2}$ je $2^{\frac{1}{2}} \approx 1{,}41 < 1{,}5$. Levo od $0$ in desno od $1$ je nad njo, na primer $2^{-1} = 0{,}5 > 0$ in $2^3 = 8 > 4$.« -/
theorem primer5_tocke : (2 : ℝ) ^ (-1 : ℝ) = 0.5 ∧ (2 : ℝ) ^ (0 : ℝ) = 1 ∧ (2 : ℝ) ^ (1 : ℝ) = 2 ∧ (2 : ℝ) ^ (2 : ℝ) = 4 ∧ (2 : ℝ)
    ^ (3 : ℝ) = 8 ∧ (6 : ℝ) - 2 = 4 ∧ (0 : ℝ) + 1 = 1 ∧ (1 : ℝ) + 1 = 2 ∧ (1.405 < (2 : ℝ) ^ (1 / 2 : ℝ) ∧ (2 : ℝ) ^ (1 / 2 : ℝ) < 1.415) ∧
    (1.415 : ℝ) < 1.5 ∧ (0.5 : ℝ) > 0 ∧ (8 : ℝ) > 3 + 1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, koren_med (p := 1) (q := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num), by norm_num, by norm_num, by norm_num⟩
/-- Primer 5: točke (−1; 0,5), (0, 1), (1, 2), (2, 4), (3, 8) ležijo na krivulji y = 2ˣ.
trditev: MAT-SS-2/eksponentne-enacbe#p5-skozi
besedilo: »krivuljo $y = 2^x$ skozi točke $(-1; 0{,}5)$; $(0, 1)$; $(1, 2)$; $(2, 4)$ in $(3, 8)$« -/
theorem p5_skozi : ({(-1, 0.5), (0, 1), (1, 2), (2, 4), (3, 8)} : Set (ℝ × ℝ)) ⊆ {T | T.2 = 2 ^ T.1} := by
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := primer5_tocke
  rintro T (rfl | rfl | rfl | rfl | rfl)
  exacts [h1.symm, h2.symm, h3.symm, h4.symm, h5.symm]
/-- Primer 5 a): 2ˣ < 6 − x ⟺ x < 2 (presečišče (2, 4); krivulja narašča, premica pada).
trditev: MAT-SS-2/eksponentne-enacbe#primer5a
besedilo: »Znak $<$ je strog, zato $x = 2$ ni rešitev: rešitev je $x \in (-\infty, 2)$.« -/
theorem primer5a (x : ℝ) : (2 : ℝ) ^ x < 6 - x ↔ x < 2 := by
  have h4 : (2 : ℝ) ^ (2 : ℝ) = 4 := by norm_num
  constructor
  · intro h
    by_contra hx
    have hx' := not_lt.mp hx
    have : (2 : ℝ) ^ (2 : ℝ) ≤ (2 : ℝ) ^ x := (narasca 2 (by norm_num)).monotone hx'
    linarith
  · intro hx
    have : (2 : ℝ) ^ x < (2 : ℝ) ^ (2 : ℝ) := narasca 2 (by norm_num) hx
    linarith
/-- Primer 5 a): 2ˣ narašča, 6 − x pada; krivulja in premica imata edino skupno točko (2, 4), kjer je 2² = 4 in 6 − 2 = 4.
trditev: MAT-SS-2/eksponentne-enacbe#p5a-presecisce
besedilo: »a) Krivulja seka premico $y = 6 - x$ v točki $(2, 4)$. Preizkus: $2^2 = 4$ in $6 - 2 = 4$. Krivulja narašča, premica pada, zato drugega presečišča ni.« -/
theorem p5a_presecisce : {T : ℝ × ℝ | T.2 = 2 ^ T.1 ∧ T.2 = 6 - T.1} = {(2, 4)} ∧ ((2 : ℝ) ^ 2 = 4 ∧ (6 : ℝ) - 2 = 4) ∧
    StrictMono (fun x : ℝ => (2 : ℝ) ^ x) ∧ StrictAnti (fun x : ℝ => 6 - x) := by
  have hm := narasca 2 (by norm_num)
  refine ⟨Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩, by norm_num, hm, fun x y h => sub_lt_sub_left h 6⟩
  · rintro ⟨h1, h2⟩; simp only at h1 h2
    have hx : x = 2 := by
      rcases lt_trichotomy x 2 with h | h | h
      · linarith [(primer5a x).2 h]
      · exact h
      · have := hm h; norm_num at this; linarith
    subst hx; rw [h2]; norm_num
  · intro e; obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Set.mem_singleton_iff.1 e)
    constructor <;> norm_num
/-- Primer 5 a): levo od 2 je krivulja pod premico (pri x = 0 je 1 < 6), desno nad njo, pri x = 2 stroga neenakost ne velja; rešitev je (−∞, 2).
trditev: MAT-SS-2/eksponentne-enacbe#p5a-resitev
besedilo: »a) Levo od $x = 2$ je krivulja pod premico (pri $x = 0$ je $1 < 6$), desno nad njo. Znak $<$ je strog, zato $x = 2$ ni rešitev: rešitev je $x \in (-\infty, 2)$.« -/
theorem p5a_resitev : (∀ x : ℝ, x < 2 → (2 : ℝ) ^ x < 6 - x) ∧ ((2 : ℝ) ^ (0 : ℝ) = 1 ∧ (1 : ℝ) < 6 - 0) ∧
    (∀ x : ℝ, 2 < x → 6 - x < (2 : ℝ) ^ x) ∧ ¬ (2 : ℝ) ^ (2 : ℝ) < 6 - 2 ∧ {x : ℝ | (2 : ℝ) ^ x < 6 - x} = Set.Iio 2 := by
  refine ⟨fun x => (primer5a x).2, by norm_num, fun x hx => ?_, by norm_num, Set.ext primer5a⟩
  have := narasca 2 (by norm_num) hx
  norm_num at this; linarith
example := p5a_resitev.2.2.1 3 (by norm_num)
/-- Primer 5 b): 2ˣ ≤ x + 1 ⟺ x ∈ [0, 1]; enakost (presečišči) natanko pri x = 0 in x = 1, zato tretjega presečišča ni.
trditev: MAT-SS-2/eksponentne-enacbe#primer5b
besedilo: »Znak $\le$ dovoli tudi enakost, zato abscisi presečišč vključimo: rešitev je $x \in [0, 1]$.« -/
theorem primer5b (x : ℝ) : ((2 : ℝ) ^ x ≤ x + 1 ↔ x ∈ Set.Icc 0 1) ∧ ((2 : ℝ) ^ x = x + 1 ↔ x = 0 ∨ x = 1) := by
  obtain ⟨hA, hB, hC⟩ := dve_na_t x
  constructor
  · rw [Set.mem_Icc]; constructor
    · intro h; constructor
      · by_contra hx; have hx' := not_le.mp hx; linarith [hA hx']
      · by_contra hx; have hx' := not_le.mp hx; linarith [hB hx']
    · rintro ⟨h0, h1⟩; linarith [hC h0 h1]
  · constructor
    · intro h
      rcases lt_trichotomy x 0 with hx | hx | hx
      · linarith [hA hx]
      · exact Or.inl hx
      · rcases lt_trichotomy x 1 with hx1 | hx1 | hx1
        · -- strogo med 0 in 1: konveksnost da 2ˣ < 1 + x
          exfalso
          have hm := (convexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ (Real.log 2))
            (show (0 : ℝ) ≤ 1 - x by linarith) hx.le (by ring))
          have hs := (strictConvexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ (Real.log 2))
            (show (0 : ℝ) ≠ Real.log 2 by
              have := Real.log_two_gt_d9; intro h0; rw [← h0] at this; norm_num at this)
            (show (0 : ℝ) < 1 - x by linarith) hx (by ring))
          simp only [smul_eq_mul, mul_zero, zero_add, Real.exp_zero, mul_one, Real.exp_log (show (0 : ℝ) < 2 by norm_num)] at hm hs
          rw [Real.rpow_def_of_pos (by norm_num), mul_comm] at h
          linarith
        · exact Or.inr hx1
        · linarith [hB hx1]
    · rintro (h | h) <;> rw [h] <;> norm_num
/-- Primer 5 b): krivulja in premica y = x + 1 imata natanko skupni točki (0, 1) in (1, 2); krivulja 2ˣ je strogo konveksna.
trditev: MAT-SS-2/eksponentne-enacbe#p5b-presecisci
besedilo: »b) Krivulja seka premico $y = x + 1$ v točkah $(0, 1)$ in $(1, 2)$. Preizkus: $2^0 = 1 = 0 + 1$ in $2^1 = 2 = 1 + 1$. Krivulja $y = 2^x$ je vse strmejša in se ukrivlja navzgor, zato jo premica seka največ v dveh točkah: tretjega presečišča ni.« -/
theorem p5b_presecisci : {T : ℝ × ℝ | T.2 = 2 ^ T.1 ∧ T.2 = T.1 + 1} = {(0, 1), (1, 2)} ∧ ((2 : ℝ) ^ 0 = 1 ∧ (1 : ℝ) = 0 + 1) ∧
    ((2 : ℝ) ^ 1 = 2 ∧ (2 : ℝ) = 1 + 1) ∧ StrictConvexOn ℝ Set.univ fun x : ℝ => (2 : ℝ) ^ x := by
  refine ⟨Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩, by norm_num, by norm_num, convex_univ, fun x _ y _ hxy a b ha hb hab => ?_⟩
  · rintro ⟨h1, h2⟩; simp only at h1 h2
    rcases (primer5b x).2.1 (h1.symm.trans h2) with rfl | rfl
    · exact Or.inl (Prod.ext rfl (by rw [h2]; norm_num))
    · exact Or.inr (Prod.ext rfl (by rw [h2]; norm_num))
  · rintro (e | e) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj e <;> constructor <;> norm_num
  · have hl : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
    have := strictConvexOn_exp.2 (Set.mem_univ (Real.log 2 * x)) (Set.mem_univ (Real.log 2 * y)) (fun h => hxy (mul_left_cancel₀ hl h)) ha hb hab
    simp only [smul_eq_mul, Real.rpow_def_of_pos (show (0 : ℝ) < 2 by norm_num)] at this ⊢
    rwa [show Real.log 2 * (a * x + b * y) = a * (Real.log 2 * x) + b * (Real.log 2 * y) by ring]

/-! ## Pogoste napake -/
/-- Pogoste napake 1: 2ˣ = 4^(x−1) ⟺ 2ˣ = 2^(2x−2) ⟺ x = 2x − 2 ⟺ x = 2 (preizkus 2² = 4 = 4¹).
trditev: MAT-SS-2/eksponentne-enacbe#napaka1
besedilo: »Pravilno: $4^{x-1} = 2^{2x-2}$, zato je $x = 2x - 2$ in $x = 2$ (preizkus: $2^2 = 4 = 4^1$).« -/
theorem napaka1 (x : ℝ) : (2 : ℝ) ^ x = (4 : ℝ) ^ (x - 1) ↔ x = 2 := by
  have h4 : (4 : ℝ) ^ (x - 1) = (2 : ℝ) ^ (2 * x - 2) := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; congr 1; ring
  calc (2 : ℝ) ^ x = (4 : ℝ) ^ (x - 1) ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (2 * x - 2) := by rw [h4]
    _ ↔ x = 2 * x - 2 := enacenje 2 (by norm_num) (by norm_num) _ _
    _ ↔ x = 2 := by constructor <;> intro h <;> linarith
/-- Pogoste napake 2 in 3: 2^(x+3) = 2³·2ˣ = 8·2ˣ (ne 2ˣ + 2³: pri x = 0 je 8 ≠ 9); 2ˣ + 2ˣ = 2·2ˣ = 2^(x+1) (ne 4ˣ: pri x = 2 je 8 ≠ 16); 2·3ˣ ni 6ˣ (pri
x = 2: 2·9 = 18, 6² = 36).
trditev: MAT-SS-2/eksponentne-enacbe#napaka2
besedilo: »$2^{x+3} = 2^x + 2^3$ ni res, saj vsota v eksponentu pomeni **produkt** potenc: $2^{x+3} = 2^3 \cdot 2^x = 8 \cdot 2^x$. Podobno $2^x + 2^x$ ni $4^x$, ampak $2 \cdot 2^x = 2^{x+1}$. - **Koeficient vpleten v osnovo.** $2 \cdot 3^x$ ni enako $6^x$, ker se potencira le osnova $3$, faktor $2$ pa ne. Preizkus z $x = 2$: $2 \cdot 9 = 18$, $6^2 = 36$.« -/
theorem napaka2 (x : ℝ) : (2 : ℝ) ^ (x + 3) = (2 : ℝ) ^ (3 : ℝ) * (2 : ℝ) ^ x ∧ (2 : ℝ) ^ (3 : ℝ) * (2 : ℝ) ^ x = 8 * (2 : ℝ) ^ x ∧ (2 : ℝ)
    ^ ((0 : ℝ) + 3) ≠ (2 : ℝ) ^ (0 : ℝ) + (2 : ℝ) ^ (3 : ℝ) ∧ (2 : ℝ) ^ x + (2 : ℝ) ^ x = 2 * (2 : ℝ) ^ x ∧ 2 * (2 : ℝ) ^ x = (2 : ℝ)
    ^ (x + 1) ∧ (2 : ℝ) ^ (2 : ℝ) + (2 : ℝ) ^ (2 : ℝ) ≠ (4 : ℝ) ^ (2 : ℝ) ∧ (2 : ℝ) * (3 : ℝ) ^ (2 : ℝ) = 18 ∧ (6 : ℝ) ^ (2 : ℝ) = 36 := by
  refine ⟨by rw [Real.rpow_add (by norm_num), mul_comm], by norm_num, by norm_num, by ring,
    by rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring, by norm_num, by norm_num, by norm_num⟩
/-- Pogoste napake: 2^(x+3) = 2³·2ˣ = 8·2ˣ; 2^(x+3) = 2ˣ + 2³ velja le, če je 2ˣ = 8/7 (pri x = 0 ne); 2ˣ + 2ˣ = 2·2ˣ = 2^(x+1), kar je 4ˣ le pri x = 1.
trditev: MAT-SS-2/eksponentne-enacbe#razbijanje
besedilo: »$2^{x+3} = 2^x + 2^3$ ni res, saj vsota v eksponentu pomeni **produkt** potenc: $2^{x+3} = 2^3 \cdot 2^x = 8 \cdot 2^x$. Podobno $2^x + 2^x$ ni $4^x$, ampak $2 \cdot 2^x = 2^{x+1}$.« -/
theorem razbijanje (x : ℝ) : ((2 : ℝ) ^ (x + 3) = 2 ^ 3 * 2 ^ x ∧ (2 : ℝ) ^ 3 * 2 ^ x = 8 * 2 ^ x) ∧
    ((2 : ℝ) ^ (x + 3) = 2 ^ x + 2 ^ 3 ↔ (2 : ℝ) ^ x = 8 / 7) ∧ (2 : ℝ) ^ (0 + 3 : ℝ) ≠ 2 ^ (0 : ℝ) + 2 ^ 3 ∧
    ((2 : ℝ) ^ x + 2 ^ x = 2 * 2 ^ x ∧ 2 * (2 : ℝ) ^ x = 2 ^ (x + 1)) ∧ ((2 : ℝ) ^ x + 2 ^ x = 4 ^ x ↔ x = 1) := by
  have e : (2 : ℝ) ^ (x + 3) = 2 ^ 3 * 2 ^ x := by rw [vsota (by norm_num)]; norm_num
  have p : (0 : ℝ) < 2 ^ x := poz (by norm_num) x
  refine ⟨⟨e, by norm_num⟩, by rw [e]; constructor <;> intro h <;> linarith, by norm_num, ⟨by ring, (zapis_z_dva x).2.symm⟩, ?_⟩
  rw [stiri, ← pot (a := 2) (y := 1) (c := 2) (by norm_num) (by norm_num) (by norm_num) x, ← two_mul, pow_two, mul_left_inj' p.ne', eq_comm]
/-- Pogoste napake: 2·3ˣ = 6ˣ velja le pri x = 1; pri x = 2 je 2·9 = 18, 6² = 36.
trditev: MAT-SS-2/eksponentne-enacbe#koeficient
besedilo: »$2 \cdot 3^x$ ni enako $6^x$, ker se potencira le osnova $3$, faktor $2$ pa ne. Preizkus z $x = 2$: $2 \cdot 9 = 18$, $6^2 = 36$« -/
theorem koeficient (x : ℝ) : (2 * (3 : ℝ) ^ x = 6 ^ x ↔ x = 1) ∧ (2 * (3 : ℝ) ^ 2 = 2 * 9 ∧ (2 : ℝ) * 9 = 18) ∧ (6 : ℝ) ^ 2 = 36 ∧
    2 * (3 : ℝ) ^ 2 ≠ 6 ^ 2 := by
  have p : (0 : ℝ) < 3 ^ x := poz (by norm_num) x
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [show (6 : ℝ) = 2 * 3 by norm_num, Real.mul_rpow (by norm_num) (by norm_num), mul_left_inj' p.ne', eq_comm]
  exact pot (by norm_num) (by norm_num) (by norm_num) x
/-- Pogoste napake: 3ˣ > 0 za vsak x, zato 3ˣ = −3 nima rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#negativen-t
besedilo: »Enačba $3^x = -3$ nima rešitve, ker je $3^x$ vedno pozitivno.« -/
theorem negativen_t : (∀ x : ℝ, (0 : ℝ) < 3 ^ x) ∧ ¬ ∃ x : ℝ, (3 : ℝ) ^ x = -3 := ⟨poz (by norm_num), brez_resitve_primeri.2.2.2⟩
/-- Pogoste napake 5: 1/8 = 2^(−3), ne 2³ ali 2^(1/3) (∛2 = 2^(1/3) ≠ 1/8, ker je 2^(1/3) > 1); (1/2)ⁿ = 1/8 ⟺ n = 3.
trditev: MAT-SS-2/eksponentne-enacbe#napaka5
besedilo: »$\dfrac{1}{8} = 2^{3}$ ali $\dfrac{1}{8} = 2^{\frac{1}{3}}$ je napačno. Obratna vrednost pomeni negativni eksponent: $\dfrac{1}{8} = 2^{-3}$, koren pa ulomek v eksponentu: $\sqrt[3]{2} = 2^{\frac{1}{3}}$. Podobno je število korakov eksponent, ne faktor: iz enačbe $\left(\frac{1}{2}\right)^n = \frac{1}{8}$ sledi $n = 3$, ne $n = 8$.« -/
theorem napaka5 (n : ℝ) : (1 : ℝ) / 8 = (2 : ℝ) ^ (-3 : ℝ) ∧ (1 : ℝ) / 8 ≠ (2 : ℝ) ^ (3 : ℝ) ∧ (1 : ℝ) / 8 ≠ (2 : ℝ) ^ (1 / 3 : ℝ) ∧
    ((1 / 2 : ℝ) ^ n = 1 / 8 ↔ n = 3) := by
  refine ⟨by norm_num [Real.rpow_neg], by norm_num, ?_, ?_⟩
  · have := Real.one_lt_rpow (show (1 : ℝ) < 2 by norm_num) (show (0 : ℝ) < 1 / 3 by norm_num)
    intro h; rw [← h] at this; norm_num at this
  · rw [show (1 / 8 : ℝ) = (1 / 2 : ℝ) ^ (3 : ℝ) by norm_num]; exact enacenje (1 / 2) (by norm_num) (by norm_num) _ _
/-- Ponovitev: za a > 0 in c ≤ 0 enačba aˣ = c nima rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#ponovitev-brez
besedilo: »$a^x = c$ s $c \le 0$ nima rešitve« -/
theorem ponovitev_brez (a c : ℝ) (ha : 0 < a) (hc : c ≤ 0) : ¬ ∃ x : ℝ, a ^ x = c := brez_resitve a c ha hc
example := ponovitev_brez 3 (-9) (by norm_num) (by norm_num)
/-- Ponovitev: 1/8 = 2⁻³.
trditev: MAT-SS-2/eksponentne-enacbe#ponovitev-osmina
besedilo: »npr. $\dfrac{1}{8} = 2^{-3}$.« -/
theorem ponovitev_osmina : (1 : ℝ) / 8 = 2 ^ (-3 : ℝ) := (napaka5 0).1
/-- Ponovitev: 4^(x−1) = 2^(2x−2).
trditev: MAT-SS-2/eksponentne-enacbe#ponovitev-osnovi
besedilo: »$4^{x-1} = 2^{2x-2}$.« -/
theorem ponovitev_osnovi (x : ℝ) : (4 : ℝ) ^ (x - 1) = 2 ^ (2 * x - 2) := by
  rw [stiri, ← (kvadrat_potence 2 (x - 1) (by norm_num)).1]; ring_nf
/-- Ponovitev: 2^(x+3) = 8·2ˣ; to ni 2ˣ + 2³ (enako je le, če je 2ˣ = 8/7).
trditev: MAT-SS-2/eksponentne-enacbe#ponovitev-vsota
besedilo: »Vsota v eksponentu je produkt potenc: $2^{x+3} = 8 \cdot 2^x$, ne $2^x + 2^3$.« -/
theorem ponovitev_vsota (x : ℝ) : (2 : ℝ) ^ (x + 3) = 8 * 2 ^ x ∧ ((2 : ℝ) ^ (x + 3) = 2 ^ x + 2 ^ 3 ↔ (2 : ℝ) ^ x = 8 / 7) :=
  ⟨(razbijanje x).1.1.trans (razbijanje x).1.2, (razbijanje x).2.1⟩
/-- Ponovitev: aˣ (a > 0) ne zavzame vrednosti t ≤ 0; posebej 3ˣ = −3 nima rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#ponovitev-zavrzi
besedilo: »Pri $t = a^x$ zavrzi vrednosti $t \le 0$: $3^x = -3$ nima rešitve.« -/
theorem ponovitev_zavrzi (a t : ℝ) (ha : 0 < a) (ht : t ≤ 0) : (¬ ∃ x : ℝ, a ^ x = t) ∧ ¬ ∃ x : ℝ, (3 : ℝ) ^ x = -3 :=
  ⟨brez_resitve a t ha ht, negativen_t.2⟩
example := ponovitev_zavrzi 3 (-3) (by norm_num) (by norm_num)

/-! ## Za maturo -/
/-- Za maturo, naloga 1: √(27ˣ) = (3^(3x))^(1/2) = 3^(3x/2), 9^(x+1)/3 = 3^(2x+2)/3¹ = 3^(2x+1); √(27ˣ) = 9^(x+1)/3 ⟺ 3x/2 = 2x + 1 ⟺ 3x = 4x + 2 ⟺ x = −2.
trditev: MAT-SS-2/eksponentne-enacbe#matura1
besedilo: »Levo stran zapišemo s potenco števila $3$: $\sqrt{27^x} = \left(3^{3x}\right)^{\frac{1}{2}} = 3^{\frac{3x}{2}}$.« -/
theorem matura1 (x : ℝ) : Real.sqrt ((27 : ℝ) ^ x) = ((3 : ℝ) ^ (3 * x)) ^ (1 / 2 : ℝ) ∧ ((3 : ℝ) ^ (3 * x)) ^ (1 / 2 : ℝ) = (3 : ℝ)
    ^ (3 * x / 2) ∧ (9 : ℝ) ^ (x + 1) / 3 = (3 : ℝ) ^ (2 * x + 2) / (3 : ℝ) ^ (1 : ℝ) ∧ (3 : ℝ) ^ (2 * x + 2) / (3 : ℝ) ^ (1 : ℝ) = (3 : ℝ)
    ^ (2 * x + 1) ∧ (Real.sqrt ((27 : ℝ) ^ x) = (9 : ℝ) ^ (x + 1) / 3 ↔ x = -2) := by
  have hL1 : Real.sqrt ((27 : ℝ) ^ x) = ((3 : ℝ) ^ (3 * x)) ^ (1 / 2 : ℝ) := by
    rw [Real.sqrt_eq_rpow, show (27 : ℝ) = 3 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (show (0 : ℝ) ≤ 3 by norm_num)]
  have hL2 : ((3 : ℝ) ^ (3 * x)) ^ (1 / 2 : ℝ) = (3 : ℝ) ^ (3 * x / 2) := by
    rw [← Real.rpow_mul (by norm_num)]; congr 1; ring
  have hR1 : (9 : ℝ) ^ (x + 1) / 3 = (3 : ℝ) ^ (2 * x + 2) / (3 : ℝ) ^ (1 : ℝ) := by
    rw [show (9 : ℝ) ^ (x + 1) = ((3 : ℝ) ^ (2 : ℝ)) ^ (x + 1) by norm_num, ← Real.rpow_mul (by norm_num), Real.rpow_one]
    congr 2; ring
  have hR2 : (3 : ℝ) ^ (2 * x + 2) / (3 : ℝ) ^ (1 : ℝ) = (3 : ℝ) ^ (2 * x + 1) := by
    rw [← Real.rpow_sub (by norm_num)]; congr 1; ring
  refine ⟨hL1, hL2, hR1, hR2, ?_⟩
  calc Real.sqrt ((27 : ℝ) ^ x) = (9 : ℝ) ^ (x + 1) / 3 ↔ (3 : ℝ) ^ (3 * x / 2) = (3 : ℝ) ^ (2 * x + 1) := by
        rw [hL1, hL2, hR1, hR2]
    _ ↔ 3 * x / 2 = 2 * x + 1 := enacenje 3 (by norm_num) (by norm_num) _ _
    _ ↔ 3 * x = 4 * x + 2 := by constructor <;> intro h <;> linarith
    _ ↔ x = -2 := by constructor <;> intro h <;> linarith
/-- Za maturo, naloga 1: 9^(x+1)/3 = 3^(2x+2)/3¹ = 3^(2x+1).
trditev: MAT-SS-2/eksponentne-enacbe#m1-desna
besedilo: »Desno stran zapišemo s potenco števila $3$: $\dfrac{9^{x+1}}{3} = \dfrac{3^{2x+2}}{3^1} = 3^{2x+1}$.« -/
theorem m1_desna (x : ℝ) : (9 : ℝ) ^ (x + 1) / 3 = 3 ^ (2 * x + 2) / 3 ^ (1 : ℝ) ∧ (3 : ℝ) ^ (2 * x + 2) / 3 ^ (1 : ℝ) = 3 ^ (2 * x + 1) :=
  ⟨(matura1 x).2.2.1, (matura1 x).2.2.2.1⟩
/-- Za maturo, naloga 1: 3^(3x/2) = 3^(2x+1) ⟺ 3x/2 = 2x + 1 ⟺ 3x = 4x + 2 ⟺ x = −2.
trditev: MAT-SS-2/eksponentne-enacbe#m1-eksponenta
besedilo: »Izenačimo eksponenta: $\dfrac{3x}{2} = 2x + 1$, torej $3x = 4x + 2$ in $x = -2$.« -/
theorem m1_eksponenta (x : ℝ) : ((3 : ℝ) ^ (3 * x / 2) = 3 ^ (2 * x + 1) ↔ 3 * x / 2 = 2 * x + 1) ∧
    (3 * x / 2 = 2 * x + 1 ↔ 3 * x = 4 * x + 2) ∧ (3 * x = 4 * x + 2 ↔ x = -2) :=
  ⟨enacenje 3 (by norm_num) (by norm_num) _ _, by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith⟩
/-- Za maturo, naloga 1, preizkus in RAČUN: √(27^(−2)) = √(1/729) = 1/27 in 9^(−1)/3 = 1/27.
trditev: MAT-SS-2/eksponentne-enacbe#matura1-preizkus
besedilo: »Preizkus: $\sqrt{27^{-2}} = \sqrt{\dfrac{1}{729}} = \dfrac{1}{27}$ in $\dfrac{9^{-1}}{3} = \dfrac{1}{27}$.« -/
theorem matura1_preizkus : Real.sqrt ((27 : ℝ) ^ (-2 : ℝ)) = Real.sqrt (1 / 729) ∧ Real.sqrt (1 / 729) = 1 / 27 ∧ (9 : ℝ) ^ (-1 : ℝ)
    / 3 = 1 / 27 := by
  refine ⟨by norm_num [Real.rpow_neg], ?_, by norm_num⟩
  rw [show (1 / 729 : ℝ) = (1 / 27) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Za maturo, naloga 2 a): f(0) = 4⁰ − 6·2⁰ + 8 = 1 − 6 + 8 = 3.
trditev: MAT-SS-2/eksponentne-enacbe#matura2a
besedilo: »$f(0) = 4^0 - 6 \cdot 2^0 + 8 = 1 - 6 + 8 = 3$« -/
theorem matura2a : (4 : ℝ) ^ (0 : ℝ) - 6 * (2 : ℝ) ^ (0 : ℝ) + 8 = 1 - 6 + 8 ∧ (1 : ℝ) - 6 + 8 = 3 := by
  norm_num
/-- Za maturo, naloga 2 b): 4ˣ = (2ˣ)², t = 2ˣ > 0 in f(x) = 0 ⟺ t² − 6t + 8 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#m2-uvedba
besedilo: »b) Ker je $4^x = \left(2^x\right)^2$, vpeljemo $t = 2^x$ s pogojem $t > 0$. Enačba $f(x) = 0$ se glasi $t^2 - 6t + 8 = 0$.« -/
theorem m2_uvedba (x t : ℝ) (ht : t = 2 ^ x) : (4 : ℝ) ^ x = (2 ^ x) ^ 2 ∧ 0 < t ∧
    ((4 : ℝ) ^ x - 6 * 2 ^ x + 8 = 0 ↔ t ^ 2 - 6 * t + 8 = 0) :=
  ⟨stiri x, ht ▸ poz (by norm_num) x, by rw [stiri, ht]⟩
example := m2_uvedba 1 _ rfl
/-- Za maturo, naloga 2 b): t² − 6t + 8 = (t − 2)(t − 4), ničli sta 2 in 4, obe pozitivni.
trditev: MAT-SS-2/eksponentne-enacbe#m2-razcep
besedilo: »b) Razcep $(t - 2)(t - 4) = 0$ da $t_1 = 2$ in $t_2 = 4$; obe vrednosti sta pozitivni.« -/
theorem m2_razcep (t : ℝ) : t ^ 2 - 6 * t + 8 = (t - 2) * (t - 4) ∧ ((t - 2) * (t - 4) = 0 ↔ t = 2 ∨ t = 4) ∧ (0 : ℝ) < 2 ∧ (0 : ℝ) < 4 :=
  ⟨by ring, kvadratna t 2 4, by norm_num, by norm_num⟩
/-- Za maturo, naloga 2 b): 2ˣ = 2 ⟺ x = 1; 4 = 2² in 2ˣ = 4 ⟺ x = 2.
trditev: MAT-SS-2/eksponentne-enacbe#m2-nicli
besedilo: »b) Iz $2^x = 2$ sledi $x_1 = 1$, iz $2^x = 4 = 2^2$ pa $x_2 = 2$.« -/
theorem m2_nicli (x : ℝ) : ((2 : ℝ) ^ x = 2 ↔ x = 1) ∧ (4 : ℝ) = 2 ^ (2 : ℝ) ∧ ((2 : ℝ) ^ x = 4 ↔ x = 2) :=
  ⟨pot (by norm_num) (by norm_num) (by norm_num) x, by norm_num, pot (by norm_num) (by norm_num) (by norm_num) x⟩
/-- Za maturo, naloga 2 b): f(x) = 0 ⟺ t² − 6t + 8 = 0 (t = 2ˣ) ⟺ (t − 2)(t − 4) = 0 ⟺ t = 2 ali t = 4 ⟺ x = 1 ali x = 2.
trditev: MAT-SS-2/eksponentne-enacbe#matura2b
besedilo: »b) ničli sta $x_1 = 1$ in $x_2 = 2$« -/
theorem matura2b (x : ℝ) : (4 : ℝ) ^ x - 6 * (2 : ℝ) ^ x + 8 = 0 ↔ x = 1 ∨ x = 2 := by
  calc (4 : ℝ) ^ x - 6 * (2 : ℝ) ^ x + 8 = 0 ↔ ((2 : ℝ) ^ x) ^ 2 - 6 * (2 : ℝ) ^ x + 8 = 0 := by
        rw [stiri]
    _ ↔ ((2 : ℝ) ^ x - 2) * ((2 : ℝ) ^ x - 4) = 0 := by
        rw [show ((2 : ℝ) ^ x - 2) * ((2 : ℝ) ^ x - 4) = ((2 : ℝ) ^ x) ^ 2 - 6 * (2 : ℝ) ^ x + 8 by ring]
    _ ↔ (2 : ℝ) ^ x = 2 ∨ (2 : ℝ) ^ x = 4 := kvadratna _ _ _
    _ ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (1 : ℝ) ∨ (2 : ℝ) ^ x = (2 : ℝ) ^ (2 : ℝ) := by norm_num
    _ ↔ x = 1 ∨ x = 2 := by
        rw [enacenje 2 (by norm_num) (by norm_num) x 1, enacenje 2 (by norm_num) (by norm_num) x 2]
/-- Za maturo, naloga 2 c): s t = 2ˣ je f(x) = 24 ⟺ t² − 6t + 8 = 24 ⟺ t² − 6t − 16 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#m2c-uvedba
besedilo: »c) Enačba $f(x) = 24$ se s $t = 2^x$ glasi $t^2 - 6t + 8 = 24$, torej $t^2 - 6t - 16 = 0$.« -/
theorem m2c_uvedba (x t : ℝ) (ht : t = 2 ^ x) : ((4 : ℝ) ^ x - 6 * 2 ^ x + 8 = 24 ↔ t ^ 2 - 6 * t + 8 = 24) ∧
    (t ^ 2 - 6 * t + 8 = 24 ↔ t ^ 2 - 6 * t - 16 = 0) := ⟨by rw [stiri, ht], by constructor <;> intro h <;> linarith⟩
example := m2c_uvedba 3 _ rfl
/-- Za maturo, naloga 2 c): t² − 6t − 16 = (t − 8)(t + 2) = 0 ⟺ t = 8 ali t = −2; 2ˣ > 0, zato 2ˣ = −2 nima rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#m2c-razcep
besedilo: »c) Razcep $(t - 8)(t + 2) = 0$ da $t_1 = 8$ in $t_2 = -2$. Vrednost $t_2 = -2$ zavržemo, ker je $2^x > 0$.« -/
theorem m2c_razcep (t : ℝ) : t ^ 2 - 6 * t - 16 = (t - 8) * (t + 2) ∧ ((t - 8) * (t + 2) = 0 ↔ t = 8 ∨ t = -2) ∧ (∀ x : ℝ, (0 : ℝ) < 2 ^ x)
    ∧ ¬ ∃ x : ℝ, (2 : ℝ) ^ x = -2 :=
  ⟨by ring, by rw [← kvadratna, sub_neg_eq_add], poz (by norm_num), brez_resitve 2 (-2) (by norm_num) (by norm_num)⟩
/-- Za maturo, naloga 2 c): f(x) = 24 ⟺ t² − 6t + 8 = 24 ⟺ t² − 6t − 16 = 0 ⟺ (t − 8)(t + 2) = 0 ⟺ t = 8 (t = −2 zavržemo) ⟺ x = 3; preizkus f(3) = 64 − 48
+ 8 = 24.
trditev: MAT-SS-2/eksponentne-enacbe#matura2c
besedilo: »Preizkus: $f(3) = 64 - 48 + 8 = 24$.« -/
theorem matura2c (x : ℝ) : ((4 : ℝ) ^ x - 6 * (2 : ℝ) ^ x + 8 = 24 ↔ x = 3) ∧ (4 : ℝ) ^ (3 : ℝ) - 6 * (2 : ℝ) ^ (3 : ℝ) + 8 = 64 - 48 + 8 ∧
    (64 : ℝ) - 48 + 8 = 24 := by
  have ht : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  refine ⟨?_, by norm_num, by norm_num⟩
  calc (4 : ℝ) ^ x - 6 * (2 : ℝ) ^ x + 8 = 24 ↔ ((2 : ℝ) ^ x) ^ 2 - 6 * (2 : ℝ) ^ x + 8 = 24 := by
        rw [stiri]
    _ ↔ ((2 : ℝ) ^ x) ^ 2 - 6 * (2 : ℝ) ^ x - 16 = 0 := by constructor <;> intro h <;> linarith
    _ ↔ ((2 : ℝ) ^ x - 8) * ((2 : ℝ) ^ x - (-2)) = 0 := by
        rw [show ((2 : ℝ) ^ x - 8) * ((2 : ℝ) ^ x - (-2)) = ((2 : ℝ) ^ x) ^ 2 - 6 * (2 : ℝ) ^ x - 16 by
          ring]
    _ ↔ (2 : ℝ) ^ x = 8 ∨ (2 : ℝ) ^ x = -2 := kvadratna _ _ _
    _ ↔ (2 : ℝ) ^ x = 8 := by
        constructor
        · rintro (h | h)
          · exact h
          · linarith
        · exact Or.inl
    _ ↔ x = 3 := dva_osem x
/-- Za maturo, naloga 2 c): 2ˣ = 8 = 2³ ⟺ x = 3; preizkus f(3) = 64 − 48 + 8 = 24.
trditev: MAT-SS-2/eksponentne-enacbe#m2c-resitev
besedilo: »c) Iz $2^x = 8 = 2^3$ sledi $x = 3$. Preizkus: $f(3) = 64 - 48 + 8 = 24$.« -/
theorem m2c_resitev (x : ℝ) : ((2 : ℝ) ^ x = 8 ↔ x = 3) ∧ (8 : ℝ) = 2 ^ 3 ∧ (4 : ℝ) ^ (3 : ℝ) - 6 * 2 ^ (3 : ℝ) + 8 = 64 - 48 + 8 ∧
    (64 : ℝ) - 48 + 8 = 24 := ⟨dva_osem x, by norm_num, (matura2c x).2⟩
/-- Za maturo, naloga 2, odgovor za f(x) = 4ˣ − 6·2ˣ + 8: točka na osi y je (0, 3), ničli sta 1 in 2, f(x) = 24 ima rešitev 3.
trditev: MAT-SS-2/eksponentne-enacbe#m2-odgovor
besedilo: »Odgovor: a) $(0, 3)$; b) ničli sta $x_1 = 1$ in $x_2 = 2$; c) $x = 3$.« -/
theorem m2_odgovor (f : ℝ → ℝ) (hf : f = fun x => 4 ^ x - 6 * 2 ^ x + 8) : {T : ℝ × ℝ | T.2 = f T.1 ∧ T.1 = 0} = {(0, 3)} ∧ {x | f x = 0}
    = {1, 2} ∧ {x | f x = 24} = {3} := by
  subst hf
  refine ⟨Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩, Set.ext matura2b, Set.ext fun x => (matura2c x).1⟩
  · rintro ⟨h1, h2⟩; simp only at h1 h2; subst h2; rw [h1]; norm_num
  · intro e; obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Set.mem_singleton_iff.1 e)
    constructor <;> norm_num
example := m2_odgovor _ rfl
/-- Za maturo, naloga 3 a): A(0) = 200·2⁰ = 200 in B(0) = 25·4⁰ = 25.
trditev: MAT-SS-2/eksponentne-enacbe#m3-zacetek
besedilo: »a) $A(0) = 200$ in $B(0) = 25$: na začetku je v prvi kulturi $200$, v drugi $25$ bakterij.« -/
theorem m3_zacetek : 200 * (2 : ℝ) ^ (0 : ℝ) = 200 ∧ 25 * (4 : ℝ) ^ (0 : ℝ) = 25 := by norm_num
/-- Za maturo, naloga 3 b): 25·2ˣ ≠ 0; 200·2ˣ = 25·4ˣ ⟺ 8 = 4ˣ/2ˣ, to pa je 2ˣ.
trditev: MAT-SS-2/eksponentne-enacbe#m3-delimo
besedilo: »b) Enačbo $200 \cdot 2^x = 25 \cdot 4^x$ delimo s $25 \cdot 2^x$ (ki ni $0$) in dobimo $8 = \dfrac{4^x}{2^x} = 2^x$.« -/
theorem m3_delimo (x : ℝ) : 25 * (2 : ℝ) ^ x ≠ 0 ∧ (200 * (2 : ℝ) ^ x = 25 * 4 ^ x ↔ 8 = (4 : ℝ) ^ x / 2 ^ x) ∧ (4 : ℝ)
    ^ x / 2 ^ x = 2 ^ x := by
  have p : (0 : ℝ) < 2 ^ x := poz (by norm_num) x
  exact ⟨by positivity, by rw [eq_div_iff p.ne']; constructor <;> intro h <;> linarith, by rw [stiri, pow_two, mul_div_cancel_right₀ _ p.ne']⟩
/-- Za maturo, naloga 3 a), b): A(0) = 200, B(0) = 25; 200·2ˣ = 25·4ˣ ⟺ 8 = 4ˣ/2ˣ = 2ˣ ⟺ x = 3; A(3) = 200·8 = 1600 = 25·64 = B(3).
trditev: MAT-SS-2/eksponentne-enacbe#matura3ab
besedilo: »Takrat je $A(3) = 200 \cdot 8 = 1600$ in $B(3) = 25 \cdot 64 = 1600$.« -/
theorem matura3ab (x : ℝ) : 200 * (2 : ℝ) ^ (0 : ℝ) = 200 ∧ 25 * (4 : ℝ) ^ (0 : ℝ) = 25 ∧ (4 : ℝ) ^ x / (2 : ℝ) ^ x = (2 : ℝ) ^ x ∧
    (200 * (2 : ℝ) ^ x = 25 * (4 : ℝ) ^ x ↔ x = 3) ∧ 200 * (2 : ℝ) ^ (3 : ℝ) = 1600 ∧ 25 * (4 : ℝ) ^ (3 : ℝ) = 1600 := by
  have ht : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  refine ⟨by norm_num, by norm_num, ?_, ?_, by norm_num, by norm_num⟩
  · rw [stiri]; field_simp
  · rw [stiri]; constructor
    · intro h
      have e : 25 * (2 : ℝ) ^ x * ((2 : ℝ) ^ x - 8) = 25 * ((2 : ℝ) ^ x) ^ 2 - 200 * (2 : ℝ) ^ x := by ring
      have h0 : 25 * (2 : ℝ) ^ x * ((2 : ℝ) ^ x - 8) = 0 := by linarith
      rcases mul_eq_zero.mp h0 with h1 | h1
      · linarith
      · exact (dva_osem x).mp (by linarith)
    · intro h; rw [h]; norm_num
/-- Za maturo, naloga 3 b): 2ˣ = 2³ ⟺ x = 3; A(3) = 200·8 = 1600, B(3) = 25·64 = 1600.
trditev: MAT-SS-2/eksponentne-enacbe#m3-enako
besedilo: »b) Iz $2^x = 2^3$ sledi $x = 3$. Takrat je $A(3) = 200 \cdot 8 = 1600$ in $B(3) = 25 \cdot 64 = 1600$.« -/
theorem m3_enako (x : ℝ) : ((2 : ℝ) ^ x = 2 ^ (3 : ℝ) ↔ x = 3) ∧ (200 * (2 : ℝ) ^ (3 : ℝ) = 200 * 8 ∧ (200 : ℝ) * 8 = 1600) ∧ 25 * (4 : ℝ)
    ^ (3 : ℝ) = 25 * 64 ∧ (25 : ℝ) * 64 = 1600 :=
  ⟨enacenje 2 (by norm_num) (by norm_num) x 3, by norm_num, by norm_num, by norm_num⟩
/-- Za maturo, naloga 3 c): s t = 2ˣ > 0 je 200·2ˣ + 25·4ˣ = 9600 ⟺ t² + 8t − 384 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#m3-uvedba
besedilo: »c) Enačba $200 \cdot 2^x + 25 \cdot 4^x = 9600$; delimo s $25$ in vpeljemo $t = 2^x$, $t > 0$: $t^2 + 8t - 384 = 0$.« -/
theorem m3_uvedba (x t : ℝ) (ht : t = 2 ^ x) : 0 < t ∧ (200 * (2 : ℝ) ^ x + 25 * 4 ^ x = 9600 ↔ t ^ 2 + 8 * t - 384 = 0) :=
  ⟨ht ▸ poz (by norm_num) x, by rw [stiri, ← ht]; constructor <;> intro h <;> linarith⟩
example := m3_uvedba 4 _ rfl
/-- Za maturo, naloga 3 c): 200·2ˣ + 25·4ˣ = 9600 ⟺ t² + 8t − 384 = 0 (deljeno s 25, t = 2ˣ) ⟺ (t − 16)(t + 24) = 0 ⟺ t = 16 (t = −24 zavržemo) ⟺ 2ˣ = 2⁴ ⟺
x = 4.
trditev: MAT-SS-2/eksponentne-enacbe#matura3c
besedilo: »c) Enačba $200 \cdot 2^x + 25 \cdot 4^x = 9600$« -/
theorem matura3c (x : ℝ) : 200 * (2 : ℝ) ^ x + 25 * (4 : ℝ) ^ x = 9600 ↔ x = 4 := by
  have ht : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  calc 200 * (2 : ℝ) ^ x + 25 * (4 : ℝ) ^ x = 9600 ↔ ((2 : ℝ) ^ x) ^ 2 + 8 * (2 : ℝ) ^ x - 384 = 0 := by
        rw [stiri]; constructor <;> intro h <;> linarith
    _ ↔ ((2 : ℝ) ^ x - 16) * ((2 : ℝ) ^ x - (-24)) = 0 := by
        rw [show ((2 : ℝ) ^ x - 16) * ((2 : ℝ) ^ x - (-24)) = ((2 : ℝ) ^ x) ^ 2 + 8 * (2 : ℝ) ^ x - 384 by
          ring]
    _ ↔ (2 : ℝ) ^ x = 16 ∨ (2 : ℝ) ^ x = -24 := kvadratna _ _ _
    _ ↔ (2 : ℝ) ^ x = 16 := by
        constructor
        · rintro (h | h)
          · exact h
          · linarith
        · exact Or.inl
    _ ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (4 : ℝ) := by norm_num
    _ ↔ x = 4 := enacenje 2 (by norm_num) (by norm_num) _ _
/-- Za maturo, naloga 3 c) in d), RAČUN: D = 64 + 1536 = 1600, t = (−8 ± 40)/2 = 16, −24; A(4) + B(4) = 3200 + 6400 = 9600; točke A: 200, 400, 800, 1600,
3200; B: 25, 100, 400, 1600, 6400.
trditev: MAT-SS-2/eksponentne-enacbe#matura3-racun
besedilo: »Diskriminanta je $D = 64 + 1536 = 1600$, zato je $t_{1,2} = \dfrac{-8 \pm 40}{2}$, torej $t_1 = 16$ in $t_2 = -24$.« -/
theorem matura3_racun : (8 : ℝ) ^ 2 - 4 * 1 * (-384) = 64 + 1536 ∧ (64 : ℝ) + 1536 = 1600 ∧ Real.sqrt 1600 = 40 ∧ ((-8 : ℝ) + 40)
    / 2 = 16 ∧ ((-8 : ℝ) - 40) / 2 = -24 ∧ 200 * (2 : ℝ) ^ (4 : ℝ) + 25 * (4 : ℝ) ^ (4 : ℝ) = 3200 + 6400 ∧ (3200 : ℝ) + 6400 = 9600 ∧
    (200 * (2 : ℝ) ^ (1 : ℝ) = 400 ∧ 200 * (2 : ℝ) ^ (2 : ℝ) = 800) ∧ (25 * (4 : ℝ) ^ (1 : ℝ) = 100 ∧ 25 * (4 : ℝ) ^ (2 : ℝ) = 400) := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (1600 : ℝ) = 40 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Za maturo, naloga 3 c): t² + 8t − 384 = 0 ⟺ t = 16 ali t = −24; 2ˣ > 0, zato 2ˣ = −24 nima rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#m3-zavrzemo
besedilo: »Vrednost $t_2 = -24$ zavržemo, ker je $2^x > 0$.« -/
theorem m3_zavrzemo (t : ℝ) : (t ^ 2 + 8 * t - 384 = 0 ↔ t = 16 ∨ t = -24) ∧ (∀ x : ℝ, (0 : ℝ) < 2 ^ x) ∧ ¬ ∃ x : ℝ, (2 : ℝ) ^ x = -24 :=
  ⟨by rw [← kvadratna, show (t - 16) * (t - -24) = t ^ 2 + 8 * t - 384 by ring], poz (by norm_num),
    brez_resitve 2 (-24) (by norm_num) (by norm_num)⟩
/-- Za maturo, naloga 3 c): 16 = 2⁴ in 2ˣ = 16 ⟺ x = 4; preizkus A(4) + B(4) = 3200 + 6400 = 9600.
trditev: MAT-SS-2/eksponentne-enacbe#m3-stiri
besedilo: »c) Iz $2^x = 16 = 2^4$ sledi $x = 4$. Preizkus: $A(4) + B(4) = 3200 + 6400 = 9600$.« -/
theorem m3_stiri (x : ℝ) : (16 : ℝ) = 2 ^ (4 : ℝ) ∧ ((2 : ℝ) ^ x = 16 ↔ x = 4) ∧ 200 * (2 : ℝ) ^ (4 : ℝ) + 25 * 4 ^ (4 : ℝ) = 3200 + 6400 ∧
    (3200 : ℝ) + 6400 = 9600 := ⟨by norm_num, pot (by norm_num) (by norm_num) (by norm_num) x, by norm_num, by norm_num⟩
/-- Za maturo, naloga 3 d): točke grafov A in B pri x = 0, 1, 2, 3, 4; edina skupna točka ima absciso 3 in ordinato 1600, za x > 3 je B nad A.
trditev: MAT-SS-2/eksponentne-enacbe#m3-grafa
besedilo: »d) Točke grafa $A$: $(0, 200)$, $(1, 400)$, $(2, 800)$, $(3, 1600)$, $(4, 3200)$; točke grafa $B$: $(0, 25)$, $(1, 100)$, $(2, 400)$, $(3, 1600)$, $(4, 6400)$. Grafa se sekata v točki $(3, 1600)$, desno od nje leži graf $B$ nad grafom $A$.« -/
theorem m3_grafa (A B : ℝ → ℝ) (hA : A = fun x => 200 * 2 ^ x) (hB : B = fun x => 25 * 4 ^ x) :
    (A 0 = 200 ∧ A 1 = 400 ∧ A 2 = 800 ∧ A 3 = 1600 ∧ A 4 = 3200) ∧ (B 0 = 25 ∧ B 1 = 100 ∧ B 2 = 400 ∧ B 3 = 1600 ∧ B 4 = 6400) ∧
    (∀ x, A x = B x ↔ x = 3) ∧ ∀ x, 3 < x → A x < B x := by
  subst hA hB
  exact ⟨by norm_num, by norm_num, fun x => (matura3ab x).2.2.2.1, fun x hx => by
    have := narasca 2 (by norm_num) hx
    have p : (0 : ℝ) < 2 ^ x := poz (by norm_num) x
    norm_num at this; show 200 * (2 : ℝ) ^ x < 25 * 4 ^ x
    rw [stiri]; nlinarith⟩
example := (m3_grafa _ _ rfl rfl).2.2.2 4 (by norm_num)
/-- Za maturo, naloga 3 d): 25·4ˣ > 200·2ˣ ⟺ 2ˣ > 8 = 2³ ⟺ x > 3.
trditev: MAT-SS-2/eksponentne-enacbe#matura3d
besedilo: »neenačbo $25 \cdot 4^x > 200 \cdot 2^x$ delimo s pozitivnim številom $25 \cdot 2^x$ in dobimo $2^x > 8 = 2^3$. Ker je $2^x$ strogo naraščajoča, to velja natanko za $x > 3$.« -/
theorem matura3d (x : ℝ) : 200 * (2 : ℝ) ^ x < 25 * (4 : ℝ) ^ x ↔ 3 < x := by
  have ht : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  calc 200 * (2 : ℝ) ^ x < 25 * (4 : ℝ) ^ x ↔ 8 < (2 : ℝ) ^ x := by
        rw [stiri]; constructor
        · intro h; nlinarith
        · intro h; nlinarith
    _ ↔ (2 : ℝ) ^ (3 : ℝ) < (2 : ℝ) ^ x := by norm_num
    _ ↔ 3 < x := Real.rpow_lt_rpow_left_iff (by norm_num)
/-- Za maturo, naloga 1, odgovor: √(27ˣ) = 9^(x+1)/3 ⟺ x = −2.
trditev: MAT-SS-2/eksponentne-enacbe#m1-odgovor
besedilo: »Odgovor: $x = -2$.« -/
theorem m1_odgovor (x : ℝ) : √((27 : ℝ) ^ x) = 9 ^ (x + 1) / 3 ↔ x = -2 := (matura1 x).2.2.2.2
/-- Za maturo, naloga 3, odgovor: A(0) = 200, B(0) = 25; A = B natanko pri x = 3 (1600); A + B = 9600 natanko pri x = 4; B > A natanko pri x > 3.
trditev: MAT-SS-2/eksponentne-enacbe#m3-odgovor
besedilo: »Odgovor: a) $200$ in $25$ bakterij; b) po $3$ urah, takrat jih je v vsaki $1600$; c) po $4$ urah; d) v drugi kulturi je več bakterij za $x > 3$, torej po treh urah.« -/
theorem m3_odgovor (x : ℝ) : (200 * (2 : ℝ) ^ (0 : ℝ) = 200 ∧ 25 * (4 : ℝ) ^ (0 : ℝ) = 25) ∧
    ((200 * (2 : ℝ) ^ x = 25 * 4 ^ x ↔ x = 3) ∧ 200 * (2 : ℝ) ^ (3 : ℝ) = 1600 ∧ 25 * (4 : ℝ) ^ (3 : ℝ) = 1600) ∧
    (200 * (2 : ℝ) ^ x + 25 * 4 ^ x = 9600 ↔ x = 4) ∧ (200 * (2 : ℝ) ^ x < 25 * 4 ^ x ↔ 3 < x) :=
  ⟨m3_zacetek, (matura3ab x).2.2.2, matura3c x, matura3d x⟩
/-- Ustno vprašanje 1: za a > 0, a ≠ 1 je aˣ strogo monotona (a > 1 narašča, a < 1 pada), zato iz aᵘ = aᵛ sledi u = v; pri a = 1 je 1ᵘ = 1 za vsak u.
trditev: MAT-SS-2/eksponentne-enacbe#ustno1
besedilo: »Pri takih osnovah je funkcija $a^x$ strogo monotona: za $a > 1$ narašča, za $0 < a < 1$ pada. Strogo monotona funkcija nobene vrednosti ne zavzame dvakrat, zato iz $a^u = a^v$ sledi $u = v$. Pri $a = 1$ sklep ne velja, ker je $1^u = 1$ za vsak eksponent $u$.« -/
theorem ustno1 (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : ((1 < a → StrictMono fun x : ℝ => a ^ x) ∧ (a < 1 → StrictAnti fun x : ℝ => a ^ x)) ∧
    (∀ u v : ℝ, a ^ u = a ^ v → u = v) ∧ ∀ u : ℝ, (1 : ℝ) ^ u = 1 :=
  ⟨⟨narasca a, pada a ha⟩, fun u v => (enacenje a ha ha1 u v).1, Real.one_rpow⟩
example := ustno1 (1 / 2) (by norm_num) (by norm_num)
example := (ustno1 2 (by norm_num) (by norm_num)).2.1 3 3 rfl
/-- Ustno vprašanje 2: a^(2x) = (aˣ)²; x reši p·a^(2x) + q·aˣ + r = 0 natanko tedaj, ko je t = aˣ rešitev pt² + qt + r = 0; aˣ > 0, zato aˣ = t pri t ≤ 0
nima rešitve, pri t > 0 pa jo ima (a > 0, a ≠ 1).
trditev: MAT-SS-2/eksponentne-enacbe#ustno2
besedilo: »Novo spremenljivko uvedemo, kadar v enačbi nastopata $a^{2x}$ in $a^x$, saj je $a^{2x} = \left(a^x\right)^2$. Vpeljemo $t = a^x$ in dobimo kvadratno enačbo za $t$, ki jo rešimo. Ker je $a^x > 0$ za vsak $x$, zavržemo vse rešitve $t \le 0$.« -/
theorem ustno2 (a p q r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (∀ x : ℝ, a ^ (2 * x) = (a ^ x) ^ 2 ∧ 0 < a ^ x) ∧
    (∀ x t : ℝ, t = a ^ x → (p * a ^ (2 * x) + q * a ^ x + r = 0 ↔ p * t ^ 2 + q * t + r = 0)) ∧ ∀ t : ℝ, (∃ x : ℝ, a ^ x = t) ↔ 0 < t := by
  refine ⟨fun x => kvadrat_potence a x ha, fun x t h => by rw [(kvadrat_potence a x ha).1, h], fun t => ⟨?_, fun h => ?_⟩⟩
  · rintro ⟨x, rfl⟩; exact poz ha x
  · exact ⟨_, Real.rpow_logb ha ha1 h⟩
example := (ustno2 5 1 (-30) 125 (by norm_num) (by norm_num)).2.1 2 25 (by norm_num)
/-- Ustno vprašanje 3: 3ˣ > 0, zato 3ˣ = −9 nima rešitve; enako aˣ = c za a > 0, c ≤ 0.
trditev: MAT-SS-2/eksponentne-enacbe#ustno3
besedilo: »Primer je enačba $3^x = -9$. Potenca s pozitivno osnovo je pozitivna pri vsakem realnem eksponentu. Zato $3^x$ ne more biti enako negativnemu številu in enačba nima rešitve. Enako velja za vsako enačbo $a^x = c$, kjer je $a > 0$ in $c \le 0$.« -/
theorem ustno3 (a c : ℝ) (ha : 0 < a) (hc : c ≤ 0) : (∀ x : ℝ, 0 < a ^ x) ∧ (¬ ∃ x : ℝ, (3 : ℝ) ^ x = -9) ∧ ¬ ∃ x : ℝ, a ^ x = c :=
  ⟨poz ha, brez_resitve_primeri.2.2.1, brez_resitve a c ha hc⟩
example := ustno3 3 (-9) (by norm_num) (by norm_num)
/-- Na sliki: premica y = 8 seka krivuljo y = 2ˣ natanko v (3, 8); krivulja ves čas raste in leži nad osjo x, zato je premica y = −4 ne seka.
trditev: MAT-SS-2/eksponentne-enacbe#na-sliki
besedilo: »Reševati enačbo $2^x = 8$ pomeni na grafu poiskati točko, ki ima **višino** $8$, in prebrati njeno **absciso**. Nariši vodoravno premico $y = 8$: krivuljo seka natanko v eni točki, $(3, 8)$, zato je $x = 3$. Ker krivulja ves čas raste, presečišče ne more biti več kot eno; ker krivulja leži nad osjo $x$, premica $y = -4$ krivulje sploh ne seka, zato enačba $2^x = -4$ nima rešitve.« -/
theorem na_sliki (x : ℝ) : ((2 : ℝ) ^ x = 8 ↔ x = 3) ∧ {T : ℝ × ℝ | T.2 = 2 ^ T.1 ∧ T.2 = 8} = {(3, 8)} ∧
    StrictMono (fun x : ℝ => (2 : ℝ) ^ x) ∧ (∀ x : ℝ, (0 : ℝ) < 2 ^ x) ∧ {T : ℝ × ℝ | T.2 = 2 ^ T.1 ∧ T.2 = -4} = ∅ ∧ ¬ ∃ x : ℝ, (2 : ℝ)
    ^ x = -4 := by
  refine ⟨dva_osem x, Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩, narasca 2 (by norm_num), poz (by norm_num),
    Set.eq_empty_iff_forall_notMem.2 fun ⟨x, y⟩ ⟨h1, h2⟩ => brez_resitve_primeri.1 ⟨x, h1.symm.trans h2⟩, brez_resitve_primeri.1⟩
  · rintro ⟨h1, h2⟩; exact Prod.ext ((dva_osem x).1 (h1.symm.trans h2)) h2
  · intro e; obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Set.mem_singleton_iff.1 e)
    exact ⟨((dva_osem 3).2 rfl).symm, rfl⟩
/-- Na sliki: na vsaki pozitivni višini t je natanko ena točka grafa 2ˣ, na negativni nobene.
trditev: MAT-SS-2/eksponentne-enacbe#visine
besedilo: »za vsako pozitivno višino narišeš vodoravno premico in prebereš absciso presečišča. Negativne višine na grafu sploh ne obstajajo.« -/
theorem visine : (∀ t : ℝ, 0 < t → ∃! x : ℝ, (2 : ℝ) ^ x = t) ∧ ∀ t : ℝ, t < 0 → ¬ ∃ x : ℝ, (2 : ℝ) ^ x = t :=
  ⟨fun t ht => (sprejeti_t 2 t (by norm_num) (by norm_num) ht).1, fun t ht => brez_resitve 2 t (by norm_num) ht.le⟩
example := visine.1 5 (by norm_num)
example := visine.2 (-4) (by norm_num)
/-- Z analogijo: 8ˣ = 2^(3x), 4^(x+1) = 2^(2x+2), zato je 8ˣ = 4^(x+1) ⟺ 2^(3x) = 2^(2x+2) ⟺ 3x = 2x + 2.
trditev: MAT-SS-2/eksponentne-enacbe#valuta
besedilo: »Pri enačbi $8^x = 4^{x+1}$ je »valuta« osnova: obe strani pretvoriš v osnovo $2$, dobiš $2^{3x} = 2^{2x+2}$ in nato primerjaš le eksponenta.« -/
theorem valuta (x : ℝ) : ((8 : ℝ) ^ x = 2 ^ (3 * x) ∧ (4 : ℝ) ^ (x + 1) = 2 ^ (2 * x + 2)) ∧
    ((8 : ℝ) ^ x = 4 ^ (x + 1) ↔ (2 : ℝ) ^ (3 * x) = 2 ^ (2 * x + 2)) ∧ ((2 : ℝ) ^ (3 * x) = 2 ^ (2 * x + 2) ↔ 3 * x = 2 * x + 2) := by
  have h8 : (8 : ℝ) ^ x = 2 ^ (3 * x) := by rw [Real.rpow_mul (by norm_num)]; norm_num
  have h4 : (4 : ℝ) ^ (x + 1) = 2 ^ (2 * x + 2) := by rw [stiri, ← (kvadrat_potence 2 (x + 1) (by norm_num)).1]; ring_nf
  exact ⟨⟨h8, h4⟩, by rw [h8, h4], enacenje 2 (by norm_num) (by norm_num) _ _⟩
/-- Z analogijo: vrednosti t = 2ˣ so natanko pozitivna števila.
trditev: MAT-SS-2/eksponentne-enacbe#dres
besedilo: »Dres $t$ pa smejo nositi le pozitivna števila.« -/
theorem dres : Set.range (fun x : ℝ => (2 : ℝ) ^ x) = Set.Ioi 0 :=
  Set.ext fun t => (ustno2 2 0 0 0 (by norm_num) (by norm_num)).2.2 t

/-! ## Drugače -/
/-- Korak za korakom: 5^(2x) = (5ˣ)².
trditev: MAT-SS-2/eksponentne-enacbe#k5-kvadrat
besedilo: »Opazimo, da je $5^{2x} = \left(5^x\right)^2$« -/
theorem k5_kvadrat (x : ℝ) : (5 : ℝ) ^ (2 * x) = (5 ^ x) ^ 2 := (kvadrat_potence 5 x (by norm_num)).1
/-- Korak za korakom: s t = 5ˣ > 0 je 5^(2x) − 30·5ˣ + 125 = 0 ⟺ t² − 30t + 125 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#k5-uvedba
besedilo: »Vpeljemo $t = 5^x$, $t > 0$. Enačba postane $t^2 - 30t + 125 = 0$.« -/
theorem k5_uvedba (x t : ℝ) (ht : t = 5 ^ x) : 0 < t ∧ ((5 : ℝ) ^ (2 * x) - 30 * 5 ^ x + 125 = 0 ↔ t ^ 2 - 30 * t + 125 = 0) :=
  ⟨ht ▸ poz (by norm_num) x, by rw [k5_kvadrat, ht]⟩
example := k5_uvedba 2 _ rfl
/-- Korak za korakom: t² − 30t + 125 = 0 ⟺ t = 25 ali t = 5; (30 + 20)/2 = 25, (30 − 20)/2 = 5, obe pozitivni.
trditev: MAT-SS-2/eksponentne-enacbe#k5-resitvi
besedilo: »Rešitvi: $t_1 = \dfrac{30 + 20}{2} = 25$ in $t_2 = \dfrac{30 - 20}{2} = 5$. Obe sta pozitivni, zato obe obdržimo.« -/
theorem k5_resitvi (t : ℝ) : (t ^ 2 - 30 * t + 125 = 0 ↔ t = 25 ∨ t = 5) ∧ ((30 : ℝ) + 20) / 2 = 25 ∧ ((30 : ℝ) - 20) / 2 = 5 ∧ (0 : ℝ)
    < 25 ∧ (0 : ℝ) < 5 :=
  ⟨by rw [← kvadratna, show (t - 25) * (t - 5) = t ^ 2 - 30 * t + 125 by ring], by norm_num, by norm_num, by norm_num, by norm_num⟩
/-- Korak za korakom: 25 = 5², 5ˣ = 25 ⟺ x = 2; 5 = 5¹, 5ˣ = 5 ⟺ x = 1.
trditev: MAT-SS-2/eksponentne-enacbe#k5-nazaj
besedilo: »Vrnemo se k $x$: iz $5^x = 25 = 5^2$ dobimo $x_1 = 2$, iz $5^x = 5 = 5^1$ dobimo $x_2 = 1$.« -/
theorem k5_nazaj (x : ℝ) : ((25 : ℝ) = 5 ^ (2 : ℝ) ∧ ((5 : ℝ) ^ x = 25 ↔ x = 2)) ∧ (5 : ℝ) = 5 ^ (1 : ℝ) ∧ ((5 : ℝ) ^ x = 5 ↔ x = 1) :=
  ⟨⟨by norm_num, pot (by norm_num) (by norm_num) (by norm_num) x⟩, by norm_num, pot (by norm_num) (by norm_num) (by norm_num) x⟩
/-- Korak za korakom, preizkus za x = 2: 5⁴ = 625, 5² = 25 in 625 − 30·25 + 125 = 625 − 750 + 125 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#k5-preizkus2
besedilo: »Preizkus za $x = 2$: $625 - 30 \cdot 25 + 125 = 625 - 750 + 125 = 0$.« -/
theorem k5_preizkus2 : (5 : ℝ) ^ (2 * 2 : ℝ) - 30 * 5 ^ (2 : ℝ) + 125 = 625 - 30 * 25 + 125 ∧ (625 : ℝ) - 30 * 25 + 125 = 625 - 750 + 125 ∧
    (625 : ℝ) - 750 + 125 = 0 := by norm_num
/-- Korak za korakom, preizkus za x = 1: 5² = 25, 5¹ = 5 in 25 − 30·5 + 125 = 25 − 150 + 125 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#k5-preizkus1
besedilo: »Preizkus za $x = 1$: $25 - 30 \cdot 5 + 125 = 25 - 150 + 125 = 0$.« -/
theorem k5_preizkus1 : (5 : ℝ) ^ (2 * 1 : ℝ) - 30 * 5 ^ (1 : ℝ) + 125 = 25 - 30 * 5 + 125 ∧ (25 : ℝ) - 30 * 5 + 125 = 25 - 150 + 125 ∧
    (25 : ℝ) - 150 + 125 = 0 := by norm_num
/-- Drugače, korak za korakom: 5^(2x) = (5ˣ)²; 5^(2x) − 30·5ˣ + 125 = 0 ⟺ t² − 30t + 125 = 0 ⟺ (t − 25)(t − 5) = 0 ⟺ t = 25 ali t = 5 ⟺ x = 2 ali x = 1.
trditev: MAT-SS-2/eksponentne-enacbe#korak-pet
besedilo: »Rešitvi enačbe sta $x_1 = 2$ in $x_2 = 1$.« -/
theorem korak_pet (x : ℝ) : (5 : ℝ) ^ (2 * x) - 30 * (5 : ℝ) ^ x + 125 = 0 ↔ x = 2 ∨ x = 1 := by
  have h5 : (5 : ℝ) ^ (2 * x) = ((5 : ℝ) ^ x) ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; congr 1; push_cast; ring
  calc (5 : ℝ) ^ (2 * x) - 30 * (5 : ℝ) ^ x + 125 = 0 ↔ ((5 : ℝ) ^ x) ^ 2 - 30 * (5 : ℝ) ^ x + 125 = 0 := by
        rw [h5]
    _ ↔ ((5 : ℝ) ^ x - 25) * ((5 : ℝ) ^ x - 5) = 0 := by
        rw [show ((5 : ℝ) ^ x - 25) * ((5 : ℝ) ^ x - 5) = ((5 : ℝ) ^ x) ^ 2 - 30 * (5 : ℝ) ^ x + 125 by ring]
    _ ↔ (5 : ℝ) ^ x = 25 ∨ (5 : ℝ) ^ x = 5 := kvadratna _ _ _
    _ ↔ (5 : ℝ) ^ x = (5 : ℝ) ^ (2 : ℝ) ∨ (5 : ℝ) ^ x = (5 : ℝ) ^ (1 : ℝ) := by norm_num
    _ ↔ x = 2 ∨ x = 1 := by
        rw [enacenje 5 (by norm_num) (by norm_num) x 2, enacenje 5 (by norm_num) (by norm_num) x 1]
/-- Drugače, korak za korakom (račun): D = (−30)² − 4·1·125 = 900 − 500 = 400, √D = 20, t = (30 ± 20)/2 = 25, 5; preizkusa 625 − 750 + 125 = 0 in 25 − 150
+ 125 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#korak-pet-racun
besedilo: »Diskriminanta: $D = (-30)^2 - 4 \cdot 1 \cdot 125 = 900 - 500 = 400$, $\sqrt{D} = 20$.« -/
theorem korak_pet_racun : (-30 : ℝ) ^ 2 - 4 * 1 * 125 = 900 - 500 ∧ (900 : ℝ) - 500 = 400 ∧ Real.sqrt 400 = 20 ∧ ((30 : ℝ) + 20) / 2 = 25 ∧
    ((30 : ℝ) - 20) / 2 = 5 ∧ (5 : ℝ) ^ (2 * (2 : ℝ)) - 30 * (5 : ℝ) ^ (2 : ℝ) + 125 = 625 - 750 + 125 ∧ (625 : ℝ) - 750 + 125 = 0 ∧
    (5 : ℝ) ^ (2 * (1 : ℝ)) - 30 * (5 : ℝ) ^ (1 : ℝ) + 125 = 25 - 150 + 125 ∧ (25 : ℝ) - 150 + 125 = 0 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (400 : ℝ) = 20 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Drugače, bolj natančno (zakaj smemo izenačiti): pri a > 1 in u < v je a^(v−u) > 1 in a^v = a^u·a^(v−u) > a^u; pri 0 < a < 1 se neenakost obrne.
trditev: MAT-SS-2/eksponentne-enacbe#zakaj-izenaciti
besedilo: »Naj bo $a > 1$ in $u < v$. Potem je $v - u > 0$ in $a^{v-u} > 1$, ker je potenca števila, večjega od $1$, s pozitivnim eksponentom večja od $1$. Zato je $a^v = a^u \cdot a^{v-u} > a^u$. Različna eksponenta torej dasta različni potenci. Za $0 < a < 1$ je sklep enak, le neenakost se obrne.« -/
theorem zakaj_izenaciti (a u v : ℝ) (ha : 0 < a) (h : u < v) : a ^ v = a ^ u * a ^ (v - u) ∧ (1 < a → 1 < a ^ (v - u) ∧ a ^ u < a ^ v) ∧
    (a < 1 → a ^ (v - u) < 1 ∧ a ^ v < a ^ u) := by
  have hsplit : a ^ v = a ^ u * a ^ (v - u) := by rw [← Real.rpow_add ha]; congr 1; ring
  have hp : 0 < a ^ u := Real.rpow_pos_of_pos ha u
  have hd : 0 < v - u := by linarith
  refine ⟨hsplit, fun ha1 => ?_, fun ha1 => ?_⟩
  · have h1 : 1 < a ^ (v - u) := Real.one_lt_rpow ha1 hd
    exact ⟨h1, by rw [hsplit]; nlinarith⟩
  · have h1 : a ^ (v - u) < 1 := Real.rpow_lt_one ha.le ha1 hd
    exact ⟨h1, by rw [hsplit]; nlinarith⟩
example := zakaj_izenaciti (ha := (by norm_num : (0 : ℝ) < 2)) (h := (by norm_num : (0 : ℝ) < 1))
/-- Drugače, bolj natančno: 2ˣ + 2^(−x) = 5/2 ⟺ t + 1/t = 5/2 (t = 2ˣ) ⟺ 2t² − 5t + 2 = 0 (pomnožimo z 2t > 0) ⟺ t = 2 ali t = 1/2 ⟺ x = 1 ali x = −1.
trditev: MAT-SS-2/eksponentne-enacbe#plus-minus
besedilo: »Enačbe z $a^x$ in $a^{-x}$.** Enačbo $2^x + 2^{-x} = \dfrac{5}{2}$ rešimo s $t = 2^x$: $t + \dfrac{1}{t} = \dfrac{5}{2}$. Pomnožimo z $2t$ (smemo, ker je $t > 0$): $2t^2 - 5t + 2 = 0$, torej $t = 2$ ali $t = \dfrac{1}{2}$ in $x = 1$ ali $x = -1$.« -/
theorem plus_minus (x : ℝ) : (2 : ℝ) ^ x + (2 : ℝ) ^ (-x) = 5 / 2 ↔ x = 1 ∨ x = -1 := by
  have ht : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  have hu : (2 : ℝ) ^ x * (1 / (2 : ℝ) ^ x) = 1 := mul_one_div_cancel ht.ne'
  calc (2 : ℝ) ^ x + (2 : ℝ) ^ (-x) = 5 / 2 ↔ (2 : ℝ) ^ x + 1 / (2 : ℝ) ^ x = 5 / 2 := by
        rw [Real.rpow_neg (by norm_num), inv_eq_one_div]
    _ ↔ 2 * ((2 : ℝ) ^ x) ^ 2 - 5 * (2 : ℝ) ^ x + 2 = 0 := by
        constructor
        · intro h; linear_combination 2 * (2 : ℝ) ^ x * h - 2 * hu
        · intro h; linear_combination (1 / (2 : ℝ) ^ x) / 2 * h - ((2 : ℝ) ^ x - 5 / 2) * hu
    _ ↔ ((2 : ℝ) ^ x - 2) * ((2 : ℝ) ^ x - 1 / 2) = 0 := by
        constructor
        · intro h; linear_combination h / 2
        · intro h; linear_combination 2 * h
    _ ↔ (2 : ℝ) ^ x = 2 ∨ (2 : ℝ) ^ x = 1 / 2 := kvadratna _ _ _
    _ ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (1 : ℝ) ∨ (2 : ℝ) ^ x = (2 : ℝ) ^ (-1 : ℝ) := by norm_num
    _ ↔ x = 1 ∨ x = -1 := by
        rw [enacenje 2 (by norm_num) (by norm_num) x 1, enacenje 2 (by norm_num) (by norm_num) x (-1)]

/-! ## Preveri se -/
/-- Preveri se 1: 1/25 = 1/5² = 5^(−2), zato 5ˣ = 1/25 ⟺ x = −2; napačni: 5^(1/2) = √5 in 5^(−1/2) = 1/√5 nista 1/25.
trditev: MAT-SS-2/eksponentne-enacbe#kviz1
besedilo: »$\dfrac{1}{25} = \dfrac{1}{5^2} = 5^{-2}$, zato je $x = -2$.« -/
theorem kviz1 (x : ℝ) : ((5 : ℝ) ^ x = 1 / 25 ↔ x = -2) ∧ (5 : ℝ) ^ (1 / 2 : ℝ) ≠ 1 / 25 ∧ (5 : ℝ) ^ (-1 / 2 : ℝ) ≠ 1 / 25 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [show (1 / 25 : ℝ) = (5 : ℝ) ^ (-2 : ℝ) by norm_num [Real.rpow_neg]]; exact enacenje 5 (by norm_num) (by norm_num) _ _
  · rw [show (1 / 25 : ℝ) = (5 : ℝ) ^ (-2 : ℝ) by norm_num [Real.rpow_neg]]
    intro h; have := (enacenje 5 (by norm_num) (by norm_num) _ _).mp h; norm_num at this
  · rw [show (1 / 25 : ℝ) = (5 : ℝ) ^ (-2 : ℝ) by norm_num [Real.rpow_neg]]
    intro h; have := (enacenje 5 (by norm_num) (by norm_num) _ _).mp h; norm_num at this
/-- Preveri se 1, odgovor 2: 25 = 5², a 5² ni 1/25; 1/25 = 5⁻².
trditev: MAT-SS-2/eksponentne-enacbe#kviz1-dva
besedilo: »Ker je $25 = 5^2$, je $\frac{1}{25}$ obratna vrednost, zato potrebuje negativni eksponent: $\frac{1}{25} = 5^{-2}$.« -/
theorem kviz1_dva : (25 : ℝ) = 5 ^ (2 : ℝ) ∧ (5 : ℝ) ^ (2 : ℝ) ≠ 1 / 25 ∧ (1 : ℝ) / 25 = 5 ^ (-2 : ℝ) := by norm_num [Real.rpow_neg]
/-- Preveri se 1, odgovor 0,5: 5^(1/2) = √5 (kvadrat tega števila je 5), kar ni 1/25.
trditev: MAT-SS-2/eksponentne-enacbe#kviz1-koren
besedilo: »Ulomek v eksponentu pomeni koren: $5^{\frac{1}{2}} = \sqrt{5}$, ne $\frac{1}{25}$.« -/
theorem kviz1_koren : (5 : ℝ) ^ (1 / 2 : ℝ) = √5 ∧ √5 ^ 2 = (5 : ℝ) ∧ (5 : ℝ) ^ (1 / 2 : ℝ) ≠ 1 / 25 :=
  ⟨(Real.sqrt_eq_rpow 5).symm, Real.sq_sqrt (by norm_num), (kviz1 0).2.1⟩
/-- Preveri se 1, odgovor −0,5: 5^(−1/2) = 1/√5, kar ni 1/25.
trditev: MAT-SS-2/eksponentne-enacbe#kviz1-oboje
besedilo: »Tu sta zamešana koren in obratna vrednost: $5^{-\frac{1}{2}} = \frac{1}{\sqrt{5}}$, ne $\frac{1}{25}$.« -/
theorem kviz1_oboje : (5 : ℝ) ^ (-(1 / 2) : ℝ) = 1 / √5 ∧ (5 : ℝ) ^ (-(1 / 2) : ℝ) ≠ 1 / 25 :=
  ⟨by rw [Real.rpow_neg (by norm_num), ← Real.sqrt_eq_rpow, one_div], by rw [← neg_div]; exact (kviz1 0).2.2⟩
/-- Preveri se 2: 2^(x+2) = 2²·2ˣ = 4·2ˣ, zato 2^(x+2) + 2ˣ = 5·2ˣ in 2^(x+2) + 2ˣ = 40 ⟺ 5·2ˣ = 40 ⟺ x = 3 (preizkus 32 + 8 = 40).
trditev: MAT-SS-2/eksponentne-enacbe#kviz2
besedilo: »$2^{x+2} = 4 \cdot 2^x$, zato je $2^x(4 + 1) = 5 \cdot 2^x = 40$. Sledi $2^x = 8 = 2^3$ in $x = 3$; preizkus: $32 + 8 = 40$.« -/
theorem kviz2 (x : ℝ) : (2 : ℝ) ^ (x + 2) + (2 : ℝ) ^ x = 5 * (2 : ℝ) ^ x ∧ ((2 : ℝ) ^ (x + 2) + (2 : ℝ) ^ x = 40 ↔ x = 3) ∧ (32 : ℝ)
    + 8 = 40 := by
  have h1 : (2 : ℝ) ^ (x + 2) + (2 : ℝ) ^ x = 5 * (2 : ℝ) ^ x := by
    rw [Real.rpow_add (by norm_num)]; norm_num; ring
  refine ⟨h1, ?_, by norm_num⟩
  rw [h1, ← dva_osem x]; constructor <;> intro h <;> linarith
/-- Preveri se 2, napačni odgovor 2·2ˣ + 4 = 40: pravilno je 2^(x+2) = 2²·2ˣ; pri x = 3 (rešitev prvotne enačbe) je 2·2ˣ + 4 = 20, ne 40.
trditev: MAT-SS-2/eksponentne-enacbe#kviz2-razbit
besedilo: »Vsota v eksponentu pomeni produkt: $2^{x+2} = 2^2 \cdot 2^x$.« -/
theorem kviz2_razbit (x : ℝ) : (2 : ℝ) ^ (x + 2) = 2 ^ 2 * 2 ^ x ∧ 2 * (2 : ℝ) ^ (3 : ℝ) + 4 = 20 ∧ 2 * (2 : ℝ) ^ (3 : ℝ) + 4 ≠ 40 :=
  ⟨by rw [vsota (by norm_num)]; norm_num, by norm_num, by norm_num⟩
/-- Preveri se 2, napačni odgovor 3·2ˣ = 40: pravilno je 2^(x+2) = 2²·2ˣ = 4·2ˣ, ne 2·2ˣ; pri x = 3 (rešitev prvotne enačbe) je 3·2ˣ = 24, ne 40.
trditev: MAT-SS-2/eksponentne-enacbe#kviz2-faktor
besedilo: »Pravilno je $2^{x+2} = 2^2 \cdot 2^x = 4 \cdot 2^x$.« -/
theorem kviz2_faktor (x : ℝ) : ((2 : ℝ) ^ (x + 2) = 2 ^ 2 * 2 ^ x ∧ (2 : ℝ) ^ 2 * 2 ^ x = 4 * 2 ^ x) ∧ (2 : ℝ) ^ (x + 2) ≠ 2 * 2 ^ x ∧
    3 * (2 : ℝ) ^ (3 : ℝ) = 24 ∧ 3 * (2 : ℝ) ^ (3 : ℝ) ≠ 40 :=
  ⟨⟨(kviz2_razbit x).1, by norm_num⟩, by rw [(kviz2_razbit x).1]; linarith [poz (show (0 : ℝ) < 2 by norm_num) x], by norm_num, by norm_num⟩
/-- Preveri se 3: 4ˣ − 2ˣ − 12 = 0 ⟺ t = 4 ali t = −3 (t = 2ˣ); 2ˣ = −3 nima rešitve, zato x = 2; negativni x so dovoljeni: 2^(−1) = 1/2.
trditev: MAT-SS-2/eksponentne-enacbe#kviz3
besedilo: »Nova spremenljivka $t = 2^x$ zavzame le pozitivne vrednosti. Ostane enačba $2^x = 4$, torej $x = 2$.« -/
theorem kviz3 (x : ℝ) : (4 : ℝ) ^ x - (2 : ℝ) ^ x - 12 = 0 ↔ x = 2 := by
  have ht : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  calc (4 : ℝ) ^ x - (2 : ℝ) ^ x - 12 = 0 ↔ ((2 : ℝ) ^ x - 4) * ((2 : ℝ) ^ x - (-3)) = 0 := by
        rw [stiri, show ((2 : ℝ) ^ x - 4) * ((2 : ℝ) ^ x - (-3)) = ((2 : ℝ) ^ x) ^ 2 - (2 : ℝ) ^ x - 12 by
          ring]
    _ ↔ (2 : ℝ) ^ x = 4 ∨ (2 : ℝ) ^ x = -3 := kvadratna _ _ _
    _ ↔ (2 : ℝ) ^ x = 4 := by
        constructor
        · rintro (h | h)
          · exact h
          · linarith
        · exact Or.inl
    _ ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (2 : ℝ) := by norm_num
    _ ↔ x = 2 := enacenje 2 (by norm_num) (by norm_num) _ _
/-- Preveri se 3: pri 5^(2x) − 30·5ˣ + 125 = 0 sta obe rešitvi t = 25 in t = 5 pozitivni in obe dasta x (2 oziroma 1).
trditev: MAT-SS-2/eksponentne-enacbe#kviz3-obe
besedilo: »pri enačbi $5^{2x} - 30 \cdot 5^x + 125 = 0$ sta obe rešitvi za $t$ pozitivni in obe dasta $x$« -/
theorem kviz3_obe (x : ℝ) : ((5 : ℝ) ^ (2 * x) - 30 * 5 ^ x + 125 = 0 ↔ (5 : ℝ) ^ x = 25 ∨ (5 : ℝ) ^ x = 5) ∧ ((0 : ℝ) < 25 ∧ (0 : ℝ) < 5)
    ∧ ((5 : ℝ) ^ x = 25 ↔ x = 2) ∧ ((5 : ℝ) ^ x = 5 ↔ x = 1) :=
  ⟨(k5_uvedba x _ rfl).2.trans (k5_resitvi _).1, by norm_num, (k5_nazaj x).1.2, (k5_nazaj x).2.2⟩
/-- Preveri se 3: negativni x so dovoljeni: 2⁻¹ = 1/2; težava je negativni t: 2ˣ = t pri t < 0 nima rešitve.
trditev: MAT-SS-2/eksponentne-enacbe#kviz3-negativni
besedilo: »Negativni $x$ so dovoljeni, na primer $2^{-1} = \frac{1}{2}$. Težava je negativni $t$, ne negativni $x$.« -/
theorem kviz3_negativni : (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 ∧ ∀ t : ℝ, t < 0 → ¬ ∃ x : ℝ, (2 : ℝ) ^ x = t := ⟨by norm_num, visine.2⟩
example := kviz3_negativni.2 (-3) (by norm_num)
/-- Preveri se 4: Maja: t² − 3t − 4 = (t − 4)(t + 1), t = 4 ali t = −1 (koraka 1 in 2 pravilna); 2ˣ = −1 nima rešitve (korak 3 napačen), x = −1 ni rešitev;
edina rešitev je x = 2 (16 − 12 − 4 = 0).
trditev: MAT-SS-2/eksponentne-enacbe#kviz4
besedilo: »Enačba $2^x = -1$ nima rešitve, ker je $2^x > 0$. Vrednost $t = -1$ je treba zavreči, ne pa iz nje izpeljati $x = -1$. Edina rešitev je $x = 2$; preizkus: $16 - 12 - 4 = 0$.« -/
theorem kviz4 (x : ℝ) : ((4 : ℝ) ^ x - 3 * (2 : ℝ) ^ x - 4 = 0 ↔ x = 2) ∧ (¬ ∃ y : ℝ, (2 : ℝ) ^ y = -1) ∧ (4 : ℝ) ^ (-1 : ℝ) - 3 * (2 : ℝ)
    ^ (-1 : ℝ) - 4 ≠ 0 ∧ (16 : ℝ) - 12 - 4 = 0 := by
  have ht : 0 < (2 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x
  refine ⟨?_, brez_resitve 2 (-1) (by norm_num) (by norm_num), by norm_num, by norm_num⟩
  calc (4 : ℝ) ^ x - 3 * (2 : ℝ) ^ x - 4 = 0 ↔ ((2 : ℝ) ^ x - 4) * ((2 : ℝ) ^ x - (-1)) = 0 := by
        rw [stiri, show ((2 : ℝ) ^ x - 4) * ((2 : ℝ) ^ x - (-1)) = ((2 : ℝ) ^ x) ^ 2 - 3 * (2 : ℝ) ^ x - 4 by
          ring]
    _ ↔ (2 : ℝ) ^ x = 4 ∨ (2 : ℝ) ^ x = -1 := kvadratna _ _ _
    _ ↔ (2 : ℝ) ^ x = 4 := by
        constructor
        · rintro (h | h)
          · exact h
          · linarith
        · exact Or.inl
    _ ↔ (2 : ℝ) ^ x = (2 : ℝ) ^ (2 : ℝ) := by norm_num
    _ ↔ x = 2 := enacenje 2 (by norm_num) (by norm_num) _ _
/-- Preveri se 4: 4ˣ = (2ˣ)², zato je s t = 2ˣ enačba enakovredna t² − 3t − 4 = 0.
trditev: MAT-SS-2/eksponentne-enacbe#kviz4-ena
besedilo: »Ker je $4^x = \left(2^x\right)^2$, je kvadratna enačba $t^2 - 3t - 4 = 0$ pravilna.« -/
theorem kviz4_ena (x t : ℝ) (ht : t = 2 ^ x) : (4 : ℝ) ^ x = (2 ^ x) ^ 2 ∧ ((4 : ℝ) ^ x - 3 * 2 ^ x - 4 = 0 ↔ t ^ 2 - 3 * t - 4 = 0) :=
  ⟨stiri x, by rw [stiri, ht]⟩
example := kviz4_ena 2 _ rfl
/-- Preveri se 4: t² − 3t − 4 = (t − 4)(t + 1) = 0 ⟺ t = 4 ali t = −1; t = −1 ni vrednost potence 2ˣ.
trditev: MAT-SS-2/eksponentne-enacbe#kviz4-razcep
besedilo: »Razcep $(t - 4)(t + 1) = 0$ res da $t = 4$ in $t = -1$. Kvadratna enačba je rešena pravilno, le $t = -1$ ni uporaben.« -/
theorem kviz4_razcep (t : ℝ) : t ^ 2 - 3 * t - 4 = (t - 4) * (t + 1) ∧ ((t - 4) * (t + 1) = 0 ↔ t = 4 ∨ t = -1) ∧ ¬ ∃ x : ℝ, (2 : ℝ)
    ^ x = -1 :=
  ⟨by ring, by rw [← kvadratna, sub_neg_eq_add], (kviz4 0).2.1⟩
/-- Preveri se 5: 4·(1/2)ⁿ = 0,5 ⟺ (1/2)ⁿ = 1/8 = (1/2)³ ⟺ n = 3 (razmerje 4 : 0,5 = 8 je število 8 = 2³, ne število odbojev).
trditev: MAT-SS-2/eksponentne-enacbe#kviz5
besedilo: »Enačba $4 \cdot \left(\frac{1}{2}\right)^n = 0{,}5$ da $\left(\frac{1}{2}\right)^n = \frac{1}{8} = \left(\frac{1}{2}\right)^3$, zato je $n = 3$.« -/
theorem kviz5 (n : ℝ) : (4 * (1 / 2 : ℝ) ^ n = 0.5 ↔ n = 3) ∧ (4 : ℝ) / 0.5 = 8 := by
  refine ⟨?_, by norm_num⟩
  calc 4 * (1 / 2 : ℝ) ^ n = 0.5 ↔ (1 / 2 : ℝ) ^ n = 1 / 8 := by
        constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
    _ ↔ n = 3 := (napaka5 n).2.2.2
/-- Preveri se 5, odgovor 8: 8 = 4 : 0,5 = 2³; (1/2)ⁿ = 1/8 ⟺ n = 3; pri n = 8 je 4·(1/2)ⁿ = 1/64, ne 0,5.
trditev: MAT-SS-2/eksponentne-enacbe#kviz5-osem
besedilo: »Število $8$ je razmerje $4 : 0{,}5$, ne število razpolovitev. Iz enačbe $\left(\frac{1}{2}\right)^n = \frac{1}{8}$ sledi $n = 3$, ker je $8 = 2^3$.« -/
theorem kviz5_osem (n : ℝ) : ((4 : ℝ) / 0.5 = 8 ∧ (8 : ℝ) = 2 ^ 3) ∧ ((1 / 2 : ℝ) ^ n = 1 / 8 ↔ n = 3) ∧ 4 * (1 / 2 : ℝ) ^ (8 : ℝ) = 1 / 64 ∧
    4 * (1 / 2 : ℝ) ^ (8 : ℝ) ≠ 0.5 := ⟨by norm_num, (napaka5 n).2.2.2, by norm_num, by norm_num⟩
/-- Preveri se 6: (1/2)ˣ ≤ x + 3 ⟺ x ∈ [−1, ∞) (presečišče (−1, 2): (1/2)^(−1) = 2 = −1 + 3).
trditev: MAT-SS-2/eksponentne-enacbe#kviz6
besedilo: »Preizkus presečišča: $\left(\frac{1}{2}\right)^{-1} = 2$ in $-1 + 3 = 2$. Desno od $x = -1$ je padajoča krivulja pod naraščajočo premico, zato je rešitev $x \in [-1, \infty)$.« -/
theorem kviz6 (x : ℝ) : ((1 / 2 : ℝ) ^ x ≤ x + 3 ↔ x ∈ Set.Ici (-1)) ∧ (1 / 2 : ℝ) ^ (-1 : ℝ) = 2 ∧ (-1 : ℝ) + 3 = 2 := by
  have h2 : (1 / 2 : ℝ) ^ (-1 : ℝ) = 2 := by norm_num
  refine ⟨?_, h2, by norm_num⟩
  rw [Set.mem_Ici]; constructor
  · intro h
    by_contra hx
    have hx' := not_le.mp hx
    have : (1 / 2 : ℝ) ^ (-1 : ℝ) < (1 / 2 : ℝ) ^ x := pada (1 / 2) (by norm_num) (by norm_num) hx'
    linarith
  · intro hx
    have : (1 / 2 : ℝ) ^ x ≤ (1 / 2 : ℝ) ^ (-1 : ℝ) := (pada (1 / 2) (by norm_num) (by norm_num)).antitone hx
    linarith
example := tabela_potenc.2.2.2 2 1 1 (by norm_num) (by norm_num)
example := dva_pet_resitev.2 _ dva_pet_resitev.1.choose_spec

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Preveri se 6, odgovor (−∞, −1]: to je rešitev neenačbe z ≥; levo od −1 je krivulja nad premico, zato to ni rešitev neenačbe z ≤.
trditev: MAT-SS-2/eksponentne-enacbe#kviz6-levo
besedilo: »Tam je krivulja **nad** premico; to bi bila rešitev neenačbe z znakom $\ge$.« -/
theorem kviz6_levo : (∀ x : ℝ, x < -1 → x + 3 < (1 / 2 : ℝ) ^ x) ∧ {x : ℝ | (1 / 2 : ℝ) ^ x ≥ x + 3} = Set.Iic (-1) ∧
    {x : ℝ | (1 / 2 : ℝ) ^ x ≤ x + 3} ≠ Set.Iic (-1) := by
  have h : ∀ x : ℝ, x < -1 → x + 3 < (1 / 2 : ℝ) ^ x := fun x hx => not_le.1 fun h => absurd ((kviz6 x).1.1 h) (not_le.2 hx)
  refine ⟨h, Set.ext fun x => ⟨fun hx => not_lt.1 fun h1 => ?_, fun hx => ?_⟩, fun e => ?_⟩
  · have hx' : x + 3 ≤ (1 / 2 : ℝ) ^ x := hx
    have := pada (1 / 2) (by norm_num) (by norm_num) h1
    norm_num at this hx'; linarith
  · rcases lt_or_eq_of_le (Set.mem_Iic.1 hx) with h1 | rfl
    · exact (h x h1).le
    · show (-1 : ℝ) + 3 ≤ (1 / 2) ^ (-1 : ℝ); norm_num
  · have : (0 : ℝ) ∈ Set.Iic (-1) := e ▸ (show (1 / 2 : ℝ) ^ (0 : ℝ) ≤ 0 + 3 by norm_num)
    norm_num at this
example := kviz6_levo.1 (-2) (by norm_num)
/-- Preveri se 6, odgovor (−1, ∞): pri x = −1 velja enakost, zato −1 reši neenačbo z ≤; množica (−1, ∞) ni cela rešitev.
trditev: MAT-SS-2/eksponentne-enacbe#kviz6-enakost
besedilo: »Znak $\le$ dovoli enakost, zato abscisa presečišča $-1$ sodi zraven.« -/
theorem kviz6_enakost : (1 / 2 : ℝ) ^ (-1 : ℝ) = -1 + 3 ∧ (-1 : ℝ) ∈ {x : ℝ | (1 / 2 : ℝ) ^ x ≤ x + 3} ∧ {x : ℝ | (1 / 2 : ℝ) ^ x ≤ x + 3}
    ≠ Set.Ioi (-1) := by
  have h : (-1 : ℝ) ∈ {x : ℝ | (1 / 2 : ℝ) ^ x ≤ x + 3} := (kviz6 (-1)).1.2 (Set.mem_Ici.2 le_rfl)
  exact ⟨by norm_num, h, fun e => lt_irrefl _ (Set.mem_Ioi.1 (e ▸ h))⟩
/-- Preveri se 6, odgovor [2, ∞): presečišče je (−1, 2), torej je −1 abscisa, 2 pa ordinata; 0 reši neenačbo, a ni v [2, ∞).
trditev: MAT-SS-2/eksponentne-enacbe#kviz6-ordinata
besedilo: »$2$ je ordinata presečišča. Rešitev beremo na osi $x$, abscisa presečišča je $-1$.« -/
theorem kviz6_ordinata : ((1 / 2 : ℝ) ^ (-1 : ℝ) = 2 ∧ (-1 : ℝ) + 3 = 2) ∧ (1 / 2 : ℝ) ^ (0 : ℝ) ≤ 0 + 3 ∧ (0 : ℝ) ∉ Set.Ici (2 : ℝ) :=
  ⟨(kviz6 0).2, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_SS_2.EksponentneEnacbe
