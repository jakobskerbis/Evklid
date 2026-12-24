/-
vir: content/lessons/MAT-SS-2/kvadratna-enacba.md
sha256: bfde0ded87f400cd4525fb8adbf8fc6f811145464ba4fcaf7003147861e430ad
Model: D je `discrim a b c` = b² − 4ac; graf f je množica točk (x, ax² + bx + c), presečišče z osjo x ima y = 0, teme je točka z
  najmanjšo (največjo) vrednostjo. Rešitvi x₁, x₂ sta različni rešitvi ali dvojna rešitev pri D = 0. Višina pri navpičnem metu je
  v₀t − (g/2)t² (zakon gibanja je predpostavka; pri žogi g = 9,8). Enote (m, s, cm) so izpuščene. Približki so ocene
  |x − približek| < pol enote zadnjega mesta iz dokazanih mej korenov. Decimalna števila so točna racionalna števila v ℝ.
Ni v Leanu: definicije (splošna oblika, D = b² − 4ac, imena koeficientov, »razcepna enačba«, ničle v povzetku); risbe in simulacija kot
  gibanje (rešitvi »zbežita« v kompleksno ravnino); fizikalni zakon meta in to, kdaj gre telo gor ali dol; postopki reševanja (Razlaga 3
  in 8, Ponovitev) in nasveti kot navodila (računi iz njih so dokazani); vprašanja, besedila nalog, ponujeni odgovori, seznam simbolov
  in točkovanje; »vsak centimeter širine da več kartona« kot opis (dokazana je primerjava ploščin in pozitivnih rešitev).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.KvadratnaEnacba

open Complex

/-! ## Pomožne trditve -/

/-- Pomožno: enačba L = R je enakovredna P = 0, če je L − R = P.
pomozno -/
theorem enacba_iff {R : Type*} [AddGroup R] {L D P : R} (h : L - D = P) : L = D ↔ P = 0 := by rw [← h, sub_eq_zero]
/-- Predpostavka `enacba_iff` se da izpolniti (L = 3, D = 1, P = 2). -/
example : (3 : ℝ) = 1 ↔ (2 : ℝ) = 0 := enacba_iff (by norm_num)
/-- Razlaga 3 (pravilo produkta): A·B = 0 natanko tedaj, ko je A = 0 ali B = 0.
trditev: MAT-SS-2/kvadratna-enacba#produkt-nic
besedilo: »produkt je enak $0$ natanko tedaj, ko je enak $0$ vsaj en faktor.« -/
theorem produkt_nic (A B : ℝ) : A * B = 0 ↔ A = 0 ∨ B = 0 := mul_eq_zero
/-- Pomožno: (x − r)(x − s) = 0 ↔ x = r ∨ x = s (v ℝ in v ℂ).
pomozno -/
theorem dva_faktorja {K : Type*} [CommRing K] [NoZeroDivisors K] (x r s : K) : (x - r) * (x - s) = 0 ↔ x = r ∨ x = s := by
  simp only [mul_eq_zero, sub_eq_zero]
/-- Pomožno: (x − r)(x − s)(x − t) = 0 ↔ x = r ∨ x = s ∨ x = t.
pomozno -/
theorem trije_faktorji (x r s t : ℝ) : (x - r) * (x - s) * (x - t) = 0 ↔ x = r ∨ x = s ∨ x = t := by simp only [mul_eq_zero, sub_eq_zero, or_assoc]
/-- Orodje: (m + ni)(m − ni) = m² + n².
pomozno -/
theorem konjugirani_produkt (m n : ℂ) : (m + n * I) * (m - n * I) = m ^ 2 + n ^ 2 := by linear_combination (-n ^ 2) * I_sq

/-! ## Razlaga -/

/-- Uvod: pri navpičnem metu je višina v₀t − (g/2)t², g = 9,8; če žoga po 1,0 s spet pride v roko (višina 0), je v₀ = 4,9 in h(t) = 4,9t − 4,9t².
trditev: MAT-SS-2/kvadratna-enacba#uvod-model
besedilo: »Recimo, da izmeriš $1{,}0\,\text{s}$. Iz fizike sledi, da je višina žoge nad roko po času $t$ (v sekundah) približno $h(t) = 4{,}9t - 4{,}9t^2$ metrov.« -/
theorem uvod_model (v₀ : ℝ) (h : v₀ * 1 - 9.8 / 2 * 1 ^ 2 = 0) (t : ℝ) : v₀ * t - 9.8 / 2 * t ^ 2 = 4.9 * t - 4.9 * t ^ 2 := by
  rw [show v₀ = 4.9 by linarith]; ring
/-- Predpostavka trditve `uvod_model` se da izpolniti (v₀ = 4,9). -/
example := uvod_model 4.9 (by norm_num) 0.5
/-- Razlaga 1: graf funkcije f(x) = ax² + bx + c in os x (y = 0) se sekata natanko v točkah (x, 0), kjer je x rešitev enačbe.
trditev: MAT-SS-2/kvadratna-enacba#nicle-graf
besedilo: »Rešitve enačbe so natanko ničle kvadratne funkcije $f(x) = ax^2 + bx + c$« -/
theorem nicle_graf (a b c : ℝ) : {p : ℝ × ℝ | p.2 = a * p.1 ^ 2 + b * p.1 + c} ∩ {p | p.2 = 0} =
    (fun x => (x, 0)) '' {x : ℝ | a * x ^ 2 + b * x + c = 0} := by
  ext ⟨x, y⟩
  simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_image, Prod.mk.injEq]
  constructor
  · rintro ⟨h, rfl⟩; exact ⟨x, h.symm, rfl, rfl⟩
  · rintro ⟨z, h, rfl, rfl⟩; exact ⟨h.symm, rfl⟩
/-- Orodje: koeficienti kvadratnega izraza so z njegovimi vrednostmi natanko določeni.
pomozno -/
theorem koeficienti (a b c p q r : ℝ) : (∀ x : ℝ, a * x ^ 2 + b * x + c = p * x ^ 2 + q * x + r) ↔ a = p ∧ b = q ∧ c = r := by
  refine ⟨fun h => ?_, by rintro ⟨rfl, rfl, rfl⟩ x; rfl⟩
  have h0 := h 0; have h1 := h 1; have h2 := h (-1)
  exact ⟨by linarith, by linarith, by linarith⟩
/-- Razlaga 1, Preveri: 3x = 5 − 2x² ima splošno obliko 2x² + 3x − 5 = 0 (a = 2, b = 3, c = −5).
trditev: MAT-SS-2/kvadratna-enacba#preveri-splosna
besedilo: »(Enačba se glasi $2x^2 + 3x - 5 = 0$, torej $a = 2$, $b = 3$, $c = -5$.)« -/
theorem preveri_splosna (x : ℝ) : 3 * x = 5 - 2 * x ^ 2 ↔ 2 * x ^ 2 + 3 * x + (-5) = 0 := by constructor <;> intro h <;> linarith
/-- Razlaga 2 (c = 0): ax² + bx = 0 ⇔ x(ax + b) = 0 ⇔ x = 0 ali x = −b/a (a ≠ 0).
trditev: MAT-SS-2/kvadratna-enacba#nepopolna-c0
besedilo: »Iz $ax^2 + bx = 0$ sledi $x(ax + b) = 0$, torej $x_1 = 0$ in $x_2 = -\dfrac{b}{a}$.« -/
theorem nepopolna_c0 (a b x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + b * x = 0 ↔ x = 0 ∨ x = -b / a := by
  rw [enacba_iff (P := x * (a * x + b)) (by ring), mul_eq_zero]
  apply or_congr Iff.rfl
  constructor
  · intro h; field_simp; linarith
  · intro h; rw [h]; field_simp; ring
/-- Predpostavka `nepopolna_c0` se da izpolniti (a = 1). -/
example := nepopolna_c0 1 2 0 one_ne_zero
/-- Razlaga 2 (b = 0): ax² + c = 0 ⇔ x² = −c/a (a ≠ 0).
trditev: MAT-SS-2/kvadratna-enacba#nepopolna-b0
besedilo: »iz $ax^2 + c = 0$ sledi $x^2 = -\dfrac{c}{a}$.« -/
theorem nepopolna_b0 (a c x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + c = 0 ↔ x ^ 2 = -c / a := by
  rw [eq_div_iff ha]
  constructor <;> intro h <;> linarith
/-- Predpostavka `nepopolna_b0` se da izpolniti (a = 1). -/
example := nepopolna_b0 1 (-9) 3 one_ne_zero
/-- Razlaga 2 (b = 0): če je −c/a < 0, enačba ax² + c = 0 nima realne rešitve, v ℂ pa sta rešitvi x = ±i√(c/a).
trditev: MAT-SS-2/kvadratna-enacba#nepopolna-b0-kompleksno
besedilo: »Če je desna stran negativna, sta rešitvi kompleksni« -/
theorem nepopolna_b0_kompleksno (a c : ℝ) (ha : a ≠ 0) (h : -c / a < 0) : (∀ x : ℝ, a * x ^ 2 + c ≠ 0) ∧ ∀ z : ℂ, (a : ℂ) * z ^ 2 + c = 0 ↔
      z = I * √(c / a) ∨ z = -(I * √(c / a)) := by
  have hca : 0 < c / a := by
    have : -c / a = -(c / a) := neg_div a c
    linarith
  refine ⟨fun x hx => ?_, fun z => ?_⟩
  · have := (nepopolna_b0 a c x ha).1 hx
    nlinarith [sq_nonneg x]
  · have hs : ((√(c / a) : ℝ) : ℂ) ^ 2 = (c : ℂ) / a := by
      rw [← ofReal_pow, Real.sq_sqrt hca.le]; push_cast; ring
    have ha' : (a : ℂ) ≠ 0 := ofReal_ne_zero.mpr ha
    have e : (a : ℂ) * z ^ 2 + c = a * ((z - I * √(c / a)) * (z - -(I * √(c / a)))) := by
      have hc : (c : ℂ) = a * ((c : ℂ) / a) := by field_simp
      linear_combination hc + (a * I ^ 2) * hs + (a * ((c : ℂ) / a)) * I_sq
    rw [e, mul_eq_zero, or_iff_right ha', dva_faktorja]
/-- Predpostavke `nepopolna_b0_kompleksno` se dajo izpolniti (x² + 4, a = 1, c = 4). -/
example := nepopolna_b0_kompleksno 1 4 one_ne_zero (by norm_num)
/-- Razlaga 2: x² = −9 nima realne rešitve, v ℂ pa sta rešitvi x = ±3i.
trditev: MAT-SS-2/kvadratna-enacba#x2-minus9
besedilo: »Če je desna stran negativna, sta rešitvi kompleksni: enačba $x^2 = -9$ da $x_{1,2} = \pm 3i$.« -/
theorem x2_minus9 : (∀ x : ℝ, x ^ 2 ≠ -9) ∧ ∀ z : ℂ, z ^ 2 = -9 ↔ z = 3 * I ∨ z = -(3 * I) := by
  refine ⟨fun x h => by nlinarith [sq_nonneg x], fun z => ?_⟩
  rw [enacba_iff (P := (z - 3 * I) * (z - -(3 * I))) (by linear_combination 9 * I_sq), dva_faktorja]
/-- Razlaga 2 (korenjenje): za k > 0 je x² = k ⇔ x = √k ali x = −√k.
trditev: MAT-SS-2/kvadratna-enacba#korenjenje
besedilo: »Enačbo $x^2 = k$, kjer je $k > 0$, rešiš na dva načina: - **s korenjenjem**: $x_{1,2} = \pm\sqrt{k}$« -/
theorem korenjenje (k x : ℝ) (hk : 0 < k) : x ^ 2 = k ↔ x = √k ∨ x = -√k := by
  have hs : √k ^ 2 = k := Real.sq_sqrt hk.le
  rw [enacba_iff (P := (x - √k) * (x - -√k)) (by linear_combination hs), dva_faktorja]
/-- Predpostavka `korenjenje` se da izpolniti (k = 9). -/
example := korenjenje 9 3 (by norm_num)
/-- Razlaga 2: za vsak k > 0 je x² = k ⇔ x = ±√k; pri k = 9 sta to ±3.
trditev: MAT-SS-2/kvadratna-enacba#korenjenje-9
besedilo: »$x_{1,2} = \pm\sqrt{k}$; enačba $x^2 = 9$ da $x_{1,2} = \pm 3$;« -/
theorem korenjenje_9 : (∀ k : ℝ, 0 < k → {x : ℝ | x ^ 2 = k} = {√k, -√k}) ∧ {x : ℝ | x ^ 2 = 9} = {3, -3} := by
  refine ⟨fun k hk => Set.ext fun x => ?_, Set.ext fun x => ?_⟩
  · exact korenjenje k x hk
  · show x ^ 2 = 9 ↔ x = 3 ∨ x = -3
    rw [enacba_iff (P := (x - 3) * (x - -3)) (by ring), dva_faktorja]
/-- Predpostavka trditve `korenjenje_9` se da izpolniti (k = 9). -/
example := korenjenje_9.1 9 (by norm_num)
/-- Razlaga 2 (razstavljanje): za k ≥ 0 je x² − k = (x − √k)(x + √k).
trditev: MAT-SS-2/kvadratna-enacba#razlika-kvadratov
besedilo: »uporabi razliko kvadratov, $x^2 - k = (x - \sqrt{k})(x + \sqrt{k})$« -/
theorem razlika_kvadratov (k x : ℝ) (hk : 0 ≤ k) : x ^ 2 - k = (x - √k) * (x + √k) := by
  have hs : √k ^ 2 = k := Real.sq_sqrt hk
  linear_combination hs
/-- Predpostavka `razlika_kvadratov` se da izpolniti (k = 5). -/
example (x : ℝ) : x ^ 2 - 5 = (x - √5) * (x + √5) := razlika_kvadratov 5 x (by norm_num)
/-- Razlaga 2: x² = 9 ⇔ x = ±3, in x² − 9 = (x − 3)(x + 3).
trditev: MAT-SS-2/kvadratna-enacba#x2-9
besedilo: »Enačba $x^2 - 9 = 0$ postane $(x - 3)(x + 3) = 0$, torej $x_1 = 3$ ali $x_2 = -3$.« -/
theorem x2_9 (x : ℝ) : (x ^ 2 = 9 ↔ x = 3 ∨ x = -3) ∧ x ^ 2 - 9 = (x - 3) * (x + 3) := by
  refine ⟨?_, by ring⟩
  rw [enacba_iff (P := (x - 3) * (x - -3)) (by ring), dva_faktorja]
/-- Razlaga 2: x² = 5 ⇔ x = ±√5, x² − 5 = (x − √5)(x + √5).
trditev: MAT-SS-2/kvadratna-enacba#x2-5
besedilo: »Gre tudi, kadar $k$ ni popoln kvadrat: $x^2 - 5 = (x - \sqrt{5})(x + \sqrt{5})$, rešitvi sta $\pm\sqrt{5}$.« -/
theorem x2_5 (x : ℝ) : (x ^ 2 = 5 ↔ x = √5 ∨ x = -√5) ∧ x ^ 2 - 5 = (x - √5) * (x + √5) :=
  ⟨korenjenje 5 x (by norm_num), razlika_kvadratov 5 x (by norm_num)⟩
/-- Razlaga 2, Preveri: x² = 5x ⇔ x(x − 5) = 0 ⇔ x = 0 ali x = 5.
trditev: MAT-SS-2/kvadratna-enacba#preveri-x2-5x
besedilo: »(Iz $x(x - 5) = 0$ sledi $x_1 = 0$ in $x_2 = 5$; z $x$ ne deli.)« -/
theorem preveri_x2_5x (x : ℝ) : x ^ 2 = 5 * x ↔ x = 0 ∨ x = 5 := by rw [enacba_iff (P := (x - 0) * (x - 5)) (by ring), dva_faktorja]
/-- Razlaga 3: x³ − 4x = x(x² − 4) = x(x − 2)(x + 2), zato x³ = 4x ⇔ x ∈ {0, 2, −2}.
trditev: MAT-SS-2/kvadratna-enacba#x3-4x
besedilo: »Rešitve so $x_1 = 0$, $x_2 = 2$ in $x_3 = -2$.« -/
theorem x3_4x (x : ℝ) : x ^ 3 = 4 * x ↔ x = 0 ∨ x = 2 ∨ x = -2 := by rw [enacba_iff (P := (x - 0) * (x - 2) * (x - -2)) (by ring), trije_faktorji]
/-- Razlaga 3, Preveri: (x + 1)(x² − 9) = 0 ⇔ x ∈ {−1, 3, −3}.
trditev: MAT-SS-2/kvadratna-enacba#preveri-razcepna
besedilo: »(Iz $x + 1 = 0$ ali $x^2 - 9 = 0$ sledi $x_1 = -1$, $x_2 = 3$ in $x_3 = -3$.)« -/
theorem preveri_razcepna (x : ℝ) : (x + 1) * (x ^ 2 - 9) = 0 ↔ x = -1 ∨ x = 3 ∨ x = -3 := by
  rw [enacba_iff (P := (x - -1) * (x - 3) * (x - -3)) (by ring), trije_faktorji]

/-! ## Obrazec in diskriminanta -/

/-- Razlaga 4, Povzetek: obrazec za rešitvi, za a ≠ 0 in D = b² − 4ac ≥ 0: ax² + bx + c = 0 ⇔ x = (−b ± √D)/(2a).
trditev: MAT-SS-2/kvadratna-enacba#obrazec
besedilo: »in rešitve po obrazcu $$x_{1,2} = \frac{-b \pm \sqrt{D}}{2a}.$$« -/
theorem obrazec (a b c x : ℝ) (ha : a ≠ 0) (hD : 0 ≤ b ^ 2 - 4 * a * c) : a * x ^ 2 + b * x + c = 0 ↔ x = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ∨
      x = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) := by
  have h := quadratic_eq_zero_iff ha (s := √(b ^ 2 - 4 * a * c)) (by rw [discrim, Real.mul_self_sqrt hD]) x
  rw [show a * x ^ 2 + b * x + c = a * (x * x) + b * x + c by ring]
  exact h
/-- Predpostavke `obrazec` se dajo izpolniti (x² − 1 = 0). -/
example := obrazec 1 0 (-1) 1 one_ne_zero (by norm_num)
/-- Razlaga 5 (D > 0): rešitvi iz obrazca sta različni (graf seka os x v dveh točkah).
trditev: MAT-SS-2/kvadratna-enacba#d-poz-razlicni
besedilo: »$D > 0$: dve različni realni rešitvi, graf seka os $x$ v dveh točkah;« -/
theorem D_poz_razlicni (a b c : ℝ) (ha : a ≠ 0) (hD : 0 < b ^ 2 - 4 * a * c) : (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ≠
      (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) := by
  have hs : 0 < √(b ^ 2 - 4 * a * c) := Real.sqrt_pos.2 hD
  intro h
  rw [div_left_inj₀ (mul_ne_zero two_ne_zero ha)] at h
  linarith
/-- Predpostavke `D_poz_razlicni` se dajo izpolniti (x² − 1, D = 4). -/
example := D_poz_razlicni 1 0 (-1) one_ne_zero (by norm_num)
/-- Razlaga 5, Za maturo 2 a): enačba ima dve različni realni rešitvi natanko tedaj, ko je D > 0 (a ≠ 0).
trditev: MAT-SS-2/kvadratna-enacba#dve-realni-iff
besedilo: »$D > 0$: dve različni realni rešitvi, graf seka os $x$ v dveh točkah;« -/
theorem dve_realni_iff (a b c : ℝ) (ha : a ≠ 0) : (∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧ a * x₁ ^ 2 + b * x₁ + c = 0 ∧ a * x₂ ^ 2 + b * x₂ + c = 0) ↔
      0 < b ^ 2 - 4 * a * c := by
  constructor
  · rintro ⟨x₁, x₂, hne, e1, e2⟩
    have hsub : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hne
    have hs : a * (x₁ + x₂) + b = 0 := by
      have h0 : (x₁ - x₂) * (a * (x₁ + x₂) + b) = 0 := by linear_combination e1 - e2
      exact (mul_eq_zero.mp h0).resolve_left hsub
    have hD : b ^ 2 - 4 * a * c = (a * (x₁ - x₂)) ^ 2 := by
      linear_combination (-4 * a) * e1 + (a * (x₁ + x₂) + b + 2 * a * (x₁ - x₂)) * hs
    rw [hD]
    exact lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 (mul_ne_zero ha hsub)))
  · exact fun hD => ⟨_, _, D_poz_razlicni a b c ha hD, (obrazec a b c _ ha hD.le).2 (Or.inl rfl), (obrazec a b c _ ha hD.le).2 (Or.inr rfl)⟩
/-- Predpostavka `dve_realni_iff` se da izpolniti (a = 1). -/
example : (∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧ 1 * x₁ ^ 2 + 0 * x₁ + (-1) = 0 ∧ 1 * x₂ ^ 2 + 0 * x₂ + (-1) = 0) :=
  (dve_realni_iff 1 0 (-1) one_ne_zero).2 (by norm_num)
/-- Razlaga 5 (D = 0): ena dvojna rešitev x = −b/(2a); teme (−b/(2a), 0) leži na osi x.
trditev: MAT-SS-2/kvadratna-enacba#d-nic
besedilo: »$D = 0$: ena dvojna realna rešitev $x_1 = x_2 = -\dfrac{b}{2a}$, teme leži na osi $x$;« -/
theorem D_nic (a b c x : ℝ) (ha : a ≠ 0) (hD : b ^ 2 - 4 * a * c = 0) : (a * x ^ 2 + b * x + c = 0 ↔ x = -b / (2 * a)) := by
  rw [show a * x ^ 2 + b * x + c = a * (x * x) + b * x + c by ring]
  exact quadratic_eq_zero_iff_of_discrim_eq_zero ha (by rw [discrim]; exact hD) x
/-- Predpostavke `D_nic` se dajo izpolniti (x² − 2x + 1, D = 0). -/
example := D_nic 1 (-2) 1 1 one_ne_zero (by norm_num)
/-- Preveri se, vprašanje 1: graf se osi x dotakne v eni sami točki (enačba ima natanko eno realno rešitev) natanko tedaj, ko je D = 0.
trditev: MAT-SS-2/kvadratna-enacba#ena-resitev-iff
besedilo: »dokler se ne zlijeta v eno točko: teme se osi ravno dotakne, $D = 0$« -/
theorem ena_resitev_iff (a b c : ℝ) (ha : a ≠ 0) : (∃! x : ℝ, a * x ^ 2 + b * x + c = 0) ↔ b ^ 2 - 4 * a * c = 0 := by
  have e : ∀ x : ℝ, a * x ^ 2 + b * x + c = a * (x * x) + b * x + c := fun x => by ring
  simp only [e]
  exact (discrim_eq_zero_iff ha).symm.trans (by rw [discrim])
/-- Predpostavka `ena_resitev_iff` se da izpolniti (a = 1). -/
example : (∃! x : ℝ, 1 * x ^ 2 + (-2) * x + 1 = 0) := (ena_resitev_iff 1 (-2) 1 one_ne_zero).2 (by norm_num)
/-- Razlaga 5 (D < 0): realnih rešitev ni, graf ne seka osi x.
trditev: MAT-SS-2/kvadratna-enacba#d-neg
besedilo: »$D < 0$: dve konjugirano kompleksni rešitvi, graf ne seka osi $x$.« -/
theorem D_neg (a b c : ℝ) (hD : b ^ 2 - 4 * a * c < 0) (x : ℝ) : a * x ^ 2 + b * x + c ≠ 0 := by
  rw [show a * x ^ 2 + b * x + c = a * (x * x) + b * x + c by ring]
  exact quadratic_ne_zero_of_discrim_ne_sq (fun s h => by
    rw [discrim] at h; nlinarith [sq_nonneg s]) x
/-- Predpostavka `D_neg` se da izpolniti (x² + 1, D = −4). -/
example := D_neg 1 0 1 (by norm_num) 0
/-- Razlaga 5: število realnih rešitev (presečišč grafa z osjo x) je 2 natanko pri D > 0, 1 natanko pri D = 0, 0 pri D < 0.
trditev: MAT-SS-2/kvadratna-enacba#stevilo-resitev
besedilo: »Pove, kakšne so rešitve in kako graf $f(x) = ax^2 + bx + c$ leži glede na os $x$:« -/
theorem stevilo_resitev (a b c : ℝ) (ha : a ≠ 0) : ({x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 2 ↔ 0 < discrim a b c) ∧
    ({x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 1 ↔ discrim a b c = 0) ∧ ({x : ℝ | a * x ^ 2 + b * x + c = 0} = ∅ ↔ discrim a b c < 0) := by
  have p : 0 < discrim a b c → {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 2 := fun h => by
    rw [show {x : ℝ | a * x ^ 2 + b * x + c = 0} = {_, _} from Set.ext fun x => obrazec a b c x ha h.le]
    exact Set.ncard_pair (D_poz_razlicni a b c ha h)
  have z : discrim a b c = 0 → {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 1 := fun h => by
    rw [show {x : ℝ | a * x ^ 2 + b * x + c = 0} = {_} from Set.ext fun x => D_nic a b c x ha h]
    exact Set.ncard_singleton _
  have n : discrim a b c < 0 → {x : ℝ | a * x ^ 2 + b * x + c = 0} = ∅ := fun h =>
    Set.eq_empty_iff_forall_notMem.2 fun x => D_neg a b c h x
  rcases lt_trichotomy (discrim a b c) 0 with h | h | h
  · simp [n h, h, h.ne, h.le]
  · have e := z h
    refine ⟨by simp [e, h], by simp [e, h], ⟨fun q => by simp [q] at e, fun q => by linarith⟩⟩
  · have e := p h
    refine ⟨by simp [e, h], by simp [e, h.ne'], ⟨fun q => by simp [q] at e, fun q => by linarith⟩⟩
/-- Predpostavka trditve `stevilo_resitev` se da izpolniti (x² − 1). -/
example := stevilo_resitev 1 0 (-1) one_ne_zero
/-- Razlaga 4: pri a ≠ 0 in D ≥ 0 je množica realnih rešitev {(−b + √D)/(2a), (−b − √D)/(2a)}.
trditev: MAT-SS-2/kvadratna-enacba#obrazec-mnozica
besedilo: »x_{1,2} = \frac{-b \pm \sqrt{D}}{2a}« -/
theorem obrazec_mnozica (a b c : ℝ) (ha : a ≠ 0) (hD : 0 ≤ discrim a b c) : {x : ℝ | a * x ^ 2 + b * x + c = 0} =
      {(-b + √(discrim a b c)) / (2 * a), (-b - √(discrim a b c)) / (2 * a)} :=
  Set.ext fun x => obrazec a b c x ha hD
/-- Predpostavke trditve `obrazec_mnozica` se dajo izpolniti (x² − 1). -/
example := obrazec_mnozica 1 0 (-1) one_ne_zero (by norm_num [discrim])
/-- Ponovitev, formule primerov: obrazec velja v vsakem obsegu K (ℝ ali ℂ), kjer ima D kvadratni koren s: x = (−b ± s)/(2a).
trditev: MAT-SS-2/kvadratna-enacba#obrazec-obseg
besedilo: »x_{1,2} = \dfrac{-b \pm \sqrt{D}}{2a}« -/
theorem obrazec_obseg {K : Type*} [Field K] [NeZero (2 : K)] (a b c s : K) (ha : a ≠ 0) (hs : discrim a b c = s ^ 2) :
    {x : K | a * x ^ 2 + b * x + c = 0} = {(-b + s) / (2 * a), (-b - s) / (2 * a)} := by
  ext x
  show a * x ^ 2 + b * x + c = 0 ↔ _
  rw [pow_two]; exact quadratic_eq_zero_iff ha (by rw [hs, pow_two]) x
/-- Predpostavke trditve `obrazec_obseg` se dajo izpolniti (x² − 2x − 15, s = 8). -/
example := obrazec_obseg (1 : ℝ) (-2) (-15) 8 one_ne_zero (by norm_num [discrim])
/-- Ponovitev, postopek 5: pri D < 0 je množica realnih rešitev prazna.
trditev: MAT-SS-2/kvadratna-enacba#d-neg-prazna
besedilo: »pri $D < 0$ realnih rešitev ni.« -/
theorem D_neg_prazna (a b c : ℝ) (hD : discrim a b c < 0) : {x : ℝ | a * x ^ 2 + b * x + c = 0} = ∅ :=
  Set.eq_empty_iff_forall_notMem.2 fun x => D_neg a b c hD x
/-- Predpostavka trditve `D_neg_prazna` se da izpolniti (x² + 1). -/
example := D_neg_prazna 1 0 1 (by norm_num [discrim])
/-- Razlaga 6: za D < 0 je (i√(−D))² = i²·(−D) = D.
trditev: MAT-SS-2/kvadratna-enacba#koren-negativnega
besedilo: »Negativno število $D$ ima kvadratna korena $\pm i\sqrt{-D}$, saj je $\left(i\sqrt{-D}\right)^2 = i^2 \cdot (-D) = D$.« -/
theorem koren_negativnega (D : ℝ) (hD : D < 0) : (I * (√(-D) : ℂ)) ^ 2 = I ^ 2 * ((-D : ℝ) : ℂ) ∧ I ^ 2 * ((-D : ℝ) : ℂ) = D := by
  have hs : ((√(-D) : ℝ) : ℂ) ^ 2 = ((-D : ℝ) : ℂ) := by
    rw [← ofReal_pow, Real.sq_sqrt (by linarith)]
  constructor
  · rw [mul_pow, hs]
  · rw [I_sq]; push_cast; ring
/-- Predpostavka `koren_negativnega` se da izpolniti (D = −16). -/
example := koren_negativnega (-16) (by norm_num)
/-- Razlaga 6, Ustno vprašanje 1, Bolj natančno: za realne a ≠ 0, b, c z D < 0 ima enačba v ℂ rešitvi x = (−b ± i√(−D))/(2a).
trditev: MAT-SS-2/kvadratna-enacba#obrazec-kompleksno
besedilo: »Pri $D < 0$ korenimo v kompleksnih številih in dobimo $x_{1,2} = \frac{-b \pm i\sqrt{-D}}{2a}$.« -/
theorem obrazec_kompleksno (a b c : ℝ) (ha : a ≠ 0) (hD : b ^ 2 - 4 * a * c < 0) (z : ℂ) : (a : ℂ) * z ^ 2 + b * z + c = 0 ↔
      z = (-b + I * √(-(b ^ 2 - 4 * a * c))) / (2 * a) ∨ z = (-b - I * √(-(b ^ 2 - 4 * a * c))) / (2 * a) := by
  have hs : ((√(-(b ^ 2 - 4 * a * c)) : ℝ) : ℂ) ^ 2 = -((b : ℂ) ^ 2 - 4 * a * c) := by
    rw [← ofReal_pow, Real.sq_sqrt (by linarith)]; push_cast; ring
  have hd : discrim (a : ℂ) b c = (I * √(-(b ^ 2 - 4 * a * c))) * (I * √(-(b ^ 2 - 4 * a * c))) := by
    rw [discrim]; linear_combination (-I ^ 2) * hs + ((b : ℂ) ^ 2 - 4 * a * c) * I_sq
  rw [show (a : ℂ) * z ^ 2 + b * z + c = a * (z * z) + b * z + c by ring]
  exact quadratic_eq_zero_iff (ofReal_ne_zero.mpr ha) hd z
/-- Predpostavke `obrazec_kompleksno` se dajo izpolniti (z² + 1 = 0). -/
example := obrazec_kompleksno 1 0 1 one_ne_zero (by norm_num) I
/-- Razlaga 6: kompleksni rešitvi sta konjugirani (razlikujeta se le v predznaku imaginarnega dela).
trditev: MAT-SS-2/kvadratna-enacba#konjugirani
besedilo: »Rešitvi se razlikujeta le v predznaku imaginarnega dela, torej sta konjugirani kompleksni števili.« -/
theorem konjugirani (a b D : ℝ) (_hD : D < 0) (_ha : a ≠ 0) : (starRingEnd ℂ) ((-b + I * √(-D)) / (2 * a)) = (-b - I * √(-D)) / (2 * a) := by
  simp [map_div₀, sub_eq_add_neg, map_ofNat]
/-- Predpostavki `konjugirani` se dasta izpolniti (a = 1, D = −4). -/
example := konjugirani 1 0 (-4) (by norm_num) one_ne_zero

/-- Drugače: Na sliki: (−b + i·s)/(2a) = −b/(2a) + (s/(2a))·i (a ≠ 0), zato je realni del −b/(2a).
trditev: MAT-SS-2/kvadratna-enacba#kompleksna-oblika
besedilo: »realni del obeh kompleksnih rešitev je ravno $-\dfrac{b}{2a}$.« -/
theorem kompleksna_oblika (a b s : ℝ) (ha : a ≠ 0) : (-(b : ℂ) + I * s) / (2 * a) = ((-b / (2 * a) : ℝ) : ℂ) + ((s / (2 * a) : ℝ) : ℂ) * I := by
  have : (a : ℂ) ≠ 0 := ofReal_ne_zero.mpr ha
  push_cast
  field_simp
/-- Predpostavka `kompleksna_oblika` se da izpolniti (a = 1). -/
example := kompleksna_oblika 1 2 4 one_ne_zero
/-- Orodje: pri D < 0 je množica kompleksnih rešitev {z, z̄} z Im z ≠ 0 in Re z = −b/(2a).
pomozno -/
theorem konjugirani_par (a b c : ℝ) (ha : a ≠ 0) (hD : discrim a b c < 0) : ∃ z : ℂ, z.im ≠ 0 ∧
    z.re = -b / (2 * a) ∧ {w : ℂ | (a : ℂ) * w ^ 2 + b * w + c = 0} = {z, (starRingEnd ℂ) z} := by
  have hs : 0 < √(-(discrim a b c)) := Real.sqrt_pos.2 (by linarith)
  refine ⟨(-b + I * √(-(discrim a b c))) / (2 * a), ?_, ?_, Set.ext fun w => ?_⟩
  · rw [kompleksna_oblika a b _ ha]
    simp only [add_im, ofReal_im, mul_im, ofReal_re, I_im, I_re]
    have : √(-(discrim a b c)) / (2 * a) ≠ 0 := div_ne_zero hs.ne' (mul_ne_zero two_ne_zero ha)
    simpa using this
  · rw [kompleksna_oblika a b _ ha]; simp only [add_re, ofReal_re, mul_re, ofReal_im, I_re, I_im]; ring
  · rw [konjugirani a b _ hD ha]; exact obrazec_kompleksno a b c ha hD w
/-- Drugače: Na sliki: pri D < 0 graf ne seka osi x, realni del vsake kompleksne rešitve pa je −b/(2a).
trditev: MAT-SS-2/kvadratna-enacba#realni-del
besedilo: »Pri $D < 0$ simetrijska os ostane, ničel pa ni: realni del obeh kompleksnih rešitev je ravno $-\dfrac{b}{2a}$.« -/
theorem realni_del (a b c : ℝ) (ha : a ≠ 0) (hD : discrim a b c < 0) : (∀ x : ℝ, a * x ^ 2 + b * x + c ≠ 0) ∧
    ∀ w : ℂ, (a : ℂ) * w ^ 2 + b * w + c = 0 → w.re = -b / (2 * a) := by
  obtain ⟨z, -, hr, hz⟩ := konjugirani_par a b c ha hD
  refine ⟨D_neg a b c hD, fun w hw => ?_⟩
  have h : w ∈ ({z, (starRingEnd ℂ) z} : Set ℂ) := hz ▸ hw
  rcases h with rfl | h
  · exact hr
  · rw [Set.mem_singleton_iff.1 h, conj_re, hr]
/-- Predpostavke trditve `realni_del` se dajo izpolniti (w² + 1, w = i). -/
example := (realni_del 1 0 1 one_ne_zero (by norm_num [discrim])).2 I (by push_cast; linear_combination I_sq)
/-- Razlaga 6: pri D < 0 je množica kompleksnih rešitev {(−b + i√(−D))/(2a), (−b − i√(−D))/(2a)}.
trditev: MAT-SS-2/kvadratna-enacba#kompleksna-mnozica
besedilo: »x_{1,2} = \frac{-b \pm i\sqrt{-D}}{2a}« -/
theorem kompleksna_mnozica (a b c : ℝ) (ha : a ≠ 0) (hD : discrim a b c < 0) : {z : ℂ | (a : ℂ) * z ^ 2 + b * z + c = 0} =
      {(-b + I * √(-discrim a b c)) / (2 * a), (-b - I * √(-discrim a b c)) / (2 * a)} :=
  Set.ext fun z => obrazec_kompleksno a b c ha hD z
/-- Predpostavke trditve `kompleksna_mnozica` se dajo izpolniti (z² + 1). -/
example := kompleksna_mnozica 1 0 1 one_ne_zero (by norm_num [discrim])
/-- Primer 2, obrazec: pri D < 0 sta rešitvi (−b ± i√(−D))/(2a) različni.
trditev: MAT-SS-2/kvadratna-enacba#kompleksna-razlicni
besedilo: »pri $D < 0$: $\; x_{1,2} = \dfrac{-b \pm i\sqrt{-D}}{2a}$« -/
theorem kompleksna_razlicni (a b c : ℝ) (ha : a ≠ 0) (hD : discrim a b c < 0) :
    (∀ z : ℂ, (a : ℂ) * z ^ 2 + b * z + c = 0 ↔ z = (-b + I * √(-discrim a b c)) / (2 * a) ∨ z = (-b - I * √(-discrim a b c)) / (2 * a)) ∧
    (-b + I * √(-discrim a b c)) / (2 * a) ≠ (-b - I * √(-discrim a b c)) / (2 * (a : ℂ)) := by
  refine ⟨obrazec_kompleksno a b c ha hD, fun h => ?_⟩
  have hs : (√(-discrim a b c) : ℂ) ≠ 0 := ofReal_ne_zero.2 (Real.sqrt_pos.2 (by linarith)).ne'
  rw [div_left_inj₀ (mul_ne_zero two_ne_zero (ofReal_ne_zero.2 ha))] at h
  exact mul_ne_zero I_ne_zero hs (by linear_combination h / 2)
/-- Predpostavke trditve `kompleksna_razlicni` se dajo izpolniti (z² + 1). -/
example := kompleksna_razlicni 1 0 1 one_ne_zero (by norm_num [discrim])
/-- Razlaga 5, simulacija: pri a = 1, b = −2 je D = 4 − 4c, teme je (1, c − 1); teme je na osi x ⇔ c = 1 ⇔ D = 0.
trditev: MAT-SS-2/kvadratna-enacba#simulacija
besedilo: »Opazuj, pri kateri vrednosti $c$ se teme ravno dotakne osi $x$: tam je $D = 0$.« -/
theorem simulacija (c : ℝ) : discrim 1 (-2) c = 4 - 4 * c ∧ (∀ x : ℝ, (1 : ℝ) ^ 2 - 2 * 1 + c ≤ x ^ 2 - 2 * x + c) ∧ (1 : ℝ) ^ 2 - 2 * 1 + c = c - 1 ∧
    (c - 1 = 0 ↔ c = 1) ∧ (discrim 1 (-2) c = 0 ↔ c = 1) := by
  refine ⟨by rw [discrim]; ring, fun x => by nlinarith [sq_nonneg (x - 1)], by ring, sub_eq_zero, ?_⟩
  rw [discrim]; constructor <;> intro h <;> linarith
/-- Drugače: Na sliki: teme je (−b/(2a), −D/(4a)); pri a > 0 je pod osjo x, na njej ali nad njo natanko pri D > 0, D = 0,
D < 0 (z 2, 1, 0 presečišči: `stevilo_resitev`); z večanjem c se D in razdalja presečišč √D/a zmanjšujeta.
trditev: MAT-SS-2/kvadratna-enacba#d-pada-s-c
besedilo: »Predstavljaj si parabolo, odprto navzgor, ki jo počasi dvigaš (povečuješ $c$). Dokler je njeno teme pod osjo $x$, kraka sekata os $x$ v dveh točkah, $D > 0$. Ko dvigaš naprej, se presečišči bližata simetrijski osi, dokler se ne zlijeta v eno točko: teme se osi ravno dotakne, $D = 0$. Če parabolo dvigneš še više, lebdi nad osjo in presečišč ni več, $D < 0$.« -/
theorem D_pada_s_c (a b c c' : ℝ) (ha : 0 < a) (h : c < c') :
    (b ^ 2 - 4 * a * c' < b ^ 2 - 4 * a * c) ∧ (∀ x : ℝ, -discrim a b c / (4 * a) ≤ a * x ^ 2 + b * x + c) ∧
    a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c = -discrim a b c / (4 * a) ∧
    (-discrim a b c / (4 * a) < 0 ↔ 0 < discrim a b c) ∧ (-discrim a b c / (4 * a) = 0 ↔ discrim a b c = 0) ∧
    (0 < -discrim a b c / (4 * a) ↔ discrim a b c < 0) ∧
    (0 ≤ discrim a b c' → (-b + √(discrim a b c')) / (2 * a) - (-b - √(discrim a b c')) / (2 * a) <
      (-b + √(discrim a b c)) / (2 * a) - (-b - √(discrim a b c)) / (2 * a)) := by
  have h4 : 0 < 4 * a := by linarith
  have hD : discrim a b c' < discrim a b c := by rw [discrim, discrim]; nlinarith
  refine ⟨hD, fun x => ?_, ?_, ?_, ?_, ?_, fun h0 => ?_⟩
  · rw [div_le_iff₀ h4, discrim]; nlinarith [sq_nonneg (2 * a * x + b)]
  · rw [discrim]; field_simp; ring
  · rw [div_lt_iff₀ h4]; constructor <;> intro h <;> linarith
  · rw [div_eq_iff h4.ne']; constructor <;> intro h <;> linarith
  · rw [lt_div_iff₀ h4]; constructor <;> intro h <;> linarith
  · rw [← sub_div, ← sub_div]
    exact div_lt_div_of_pos_right (by linarith [Real.sqrt_lt_sqrt h0 hD]) (by linarith)
/-- Predpostavke `D_pada_s_c` se dajo izpolniti. -/
example := (D_pada_s_c 1 0 (-2) (-1) one_pos (by norm_num)).2.2.2.2.2.2 (by norm_num [discrim])
/-- Razlaga 4, Preveri: pri x² + 2x − 3 = 0 je D = 4 + 12 = 16.
trditev: MAT-SS-2/kvadratna-enacba#preveri-d16
besedilo: »koliko je $D$ pri $x^2 + 2x - 3 = 0$? ($D = 4 + 12 = 16$.)« -/
theorem preveri_D16 : (2 : ℝ) ^ 2 - 4 * 1 * (-3) = 4 + 12 ∧ (4 : ℝ) + 12 = 16 := by norm_num
/-- Razlaga 5, Preveri: x² − 6x + 9 = 0 ima D = 36 − 36 = 0 in eno dvojno rešitev x = 3.
trditev: MAT-SS-2/kvadratna-enacba#preveri-dvojna
besedilo: »($D = 36 - 36 = 0$: ena dvojna, $x = 3$.)« -/
theorem preveri_dvojna (x : ℝ) : ((-6 : ℝ) ^ 2 - 4 * 1 * 9 = 36 - 36 ∧ (36 : ℝ) - 36 = 0) ∧ (x ^ 2 - 6 * x + 9 = 0 ↔ x = 3) := by
  refine ⟨by norm_num, ?_⟩
  rw [enacba_iff (P := (x - 3) * (x - 3)) (by ring), dva_faktorja, or_self]
/-- Razlaga 6, Preveri: x² + 2x + 5 = 0 ima D = −16, rešitvi (−2 ± 4i)/2 = −1 ± 2i.
trditev: MAT-SS-2/kvadratna-enacba#preveri-kompleksna
besedilo: »($D = -16$, $x_{1,2} = \dfrac{-2 \pm 4i}{2} = -1 \pm 2i$.)« -/
theorem preveri_kompleksna (z : ℂ) : ((2 : ℝ) ^ 2 - 4 * 1 * 5 = -16) ∧ ((-2 + 4 * I) / 2 = -1 + 2 * I ∧ (-2 - 4 * I) / 2 = -1 - 2 * I) ∧
    (z ^ 2 + 2 * z + 5 = 0 ↔ z = -1 + 2 * I ∨ z = -1 - 2 * I) := by
  refine ⟨by norm_num, ⟨by ring, by ring⟩, ?_⟩
  rw [enacba_iff (P := (z - (-1 + 2 * I)) * (z - (-1 - 2 * I))) (by linear_combination 4 * I_sq), dva_faktorja]

/-! ## Vietovi formuli in razcep -/

/-- Razlaga 7, Ustno vprašanje 2, Bolj natančno: Vietovi formuli. Če je s·s = D = b² − 4ac (s = √D v ℝ
ali s = i√(−D) v ℂ; pri s = 0 dvojna rešitev), za x₁,₂ = (−b ± s)/(2a) velja x₁ + x₂ = −b/a in x₁x₂ = ((−b)² − s²)/(4a²) = c/a.
trditev: MAT-SS-2/kvadratna-enacba#vieta
besedilo: »Seštejemo rešitvi iz obrazca: korena se odštejeta, $x_1 + x_2 = \dfrac{-2b}{2a} = -\dfrac{b}{a}$. Za produkt uporabimo razliko kvadratov: $$x_1 x_2 = \frac{(-b)^2 - D}{4a^2} = \frac{b^2 - b^2 + 4ac}{4a^2} = \frac{c}{a}.$$« -/
theorem vieta {K : Type*} [Field K] [NeZero (2 : K)] (a b c s : K) (ha : a ≠ 0) (hs : s * s = b ^ 2 - 4 * a * c) :
    (-b + s) / (2 * a) + (-b - s) / (2 * a) = -b / a ∧ (-b + s) / (2 * a) * ((-b - s) / (2 * a)) = ((-b) ^ 2 - s * s) / (4 * a ^ 2) ∧
      ((-b) ^ 2 - s * s) / (4 * a ^ 2) = c / a := by
  have h2 : (2 : K) ≠ 0 := NeZero.ne 2
  refine ⟨?_, ?_, ?_⟩
  · rw [← add_div, div_eq_div_iff (mul_ne_zero h2 ha) ha]; ring
  · rw [div_mul_div_comm]; ring
  · have h4 : (4 : K) ≠ 0 := by
      rw [show (4 : K) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
    rw [div_eq_div_iff (mul_ne_zero h4 (pow_ne_zero 2 ha)) ha, hs]; ring
/-- Predpostavke `vieta` se dajo izpolniti (x² − 1, s = 2). -/
example := vieta (1 : ℝ) 0 (-1) 2 one_ne_zero (by norm_num)
/-- Razlaga 7, Povzetek, Bolj natančno: iz Vietovih formul sledi razcep ax² + bx + c = a(x² − (x₁ + x₂)x + x₁x₂) = a(x − x₁)(x − x₂).
trditev: MAT-SS-2/kvadratna-enacba#razcep
besedilo: »Iz Vietovih formul sledi $a(x - x_1)(x - x_2) = a\left(x^2 - (x_1 + x_2)x + x_1 x_2\right) = ax^2 + bx + c$.« -/
theorem razcep {K : Type*} [Field K] (a b c x₁ x₂ : K) (ha : a ≠ 0) (h1 : x₁ + x₂ = -b / a) (h2 : x₁ * x₂ = c / a) (x : K) :
    a * x ^ 2 + b * x + c = a * (x ^ 2 - (x₁ + x₂) * x + x₁ * x₂) ∧ a * (x ^ 2 - (x₁ + x₂) * x + x₁ * x₂) = a * (x - x₁) * (x - x₂) := by
  have hb : b = -a * (x₁ + x₂) := by rw [h1]; field_simp
  have hc : c = a * (x₁ * x₂) := by rw [h2]; field_simp
  exact ⟨by rw [hb, hc]; ring, by ring⟩
/-- Predpostavke `razcep` se dajo izpolniti (x² − 1 z ničlama 1 in −1). -/
example (x : ℝ) : 1 * x ^ 2 + 0 * x + (-1) = 1 * (x ^ 2 - (1 + -1) * x + 1 * -1) ∧ 1 * (x ^ 2 - (1 + -1) * x + 1 * -1) = 1 * (x - 1) * (x - -1) :=
  razcep 1 0 (-1) 1 (-1) one_ne_zero (by norm_num) (by norm_num) x
/-- Orodje: Vietovi formuli za x₁, x₂ veljata natanko tedaj, ko je ax² + bx + c = a(x − x₁)(x − x₂) za vsak x.
pomozno -/
theorem vieta_iff (a b c x₁ x₂ : ℂ) (ha : a ≠ 0) : (x₁ + x₂ = -b / a ∧ x₁ * x₂ = c / a) ↔
    ∀ x : ℂ, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂) := by
  refine ⟨fun h x => (razcep a b c x₁ x₂ ha h.1 h.2 x).1.trans (razcep a b c x₁ x₂ ha h.1 h.2 x).2, fun h => ?_⟩
  have h0 := h 0; have h1 := h 1
  constructor
  · field_simp; linear_combination h1 - h0
  · field_simp; linear_combination -h0
/-- Razlaga 7: Vietovi formuli za različni rešitvi (tudi kompleksni, x₁ ≠ x₂) in za dvojno (D = 0, x₁ = x₂ = −b/(2a)).
trditev: MAT-SS-2/kvadratna-enacba#vieta-resitvi
besedilo: »x_1 + x_2 = -\frac{b}{a}« -/
theorem vieta_resitvi (a b c x₁ x₂ : ℂ) (ha : a ≠ 0) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) (h : x₁ ≠ x₂ ∨ discrim a b c = 0) : x₁ + x₂ = -b / a ∧ x₁ * x₂ = c / a := by
  have hs : a * (x₁ + x₂) + b = 0 := by
    rcases h with h | h
    · have h0 : (x₁ - x₂) * (a * (x₁ + x₂) + b) = 0 := by linear_combination h1 - h2
      exact (mul_eq_zero.1 h0).resolve_left (sub_ne_zero.2 h)
    · rw [discrim] at h
      have e : ∀ x, a * x ^ 2 + b * x + c = 0 → 2 * a * x + b = 0 := fun x hx =>
        pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination 4 * a * hx + h)
      linear_combination (e x₁ h1 + e x₂ h2) / 2
  constructor
  · field_simp; linear_combination hs
  · field_simp; linear_combination x₁ * hs - h1
/-- Predpostavke trditve `vieta_resitvi` se dajo izpolniti (z² + 4, ±2i). -/
example := vieta_resitvi 1 0 4 (2 * I) (-(2 * I)) one_ne_zero (by linear_combination 4 * I_sq)
  (by linear_combination 4 * I_sq) (Or.inl (fun h => I_ne_zero (by linear_combination h / 4)))
/-- Povzetek, Ponovitev: razcep a(x − x₁)(x − x₂) za rešitvi x₁, x₂ (različni ali dvojna pri D = 0; tudi kompleksni).
trditev: MAT-SS-2/kvadratna-enacba#razcep-resitvi
besedilo: »ax^2 + bx + c = a(x - x_1)(x - x_2)$« -/
theorem razcep_resitvi (a b c x₁ x₂ : ℂ) (ha : a ≠ 0) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) (h : x₁ ≠ x₂ ∨ discrim a b c = 0) (x : ℂ) : a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂) :=
  (vieta_iff a b c x₁ x₂ ha).1 (vieta_resitvi a b c x₁ x₂ ha h1 h2 h) x
/-- Predpostavke trditve `razcep_resitvi` se dajo izpolniti (dvojna rešitev: x² − 2x + 1). -/
example := razcep_resitvi 1 (-2) 1 1 1 one_ne_zero (by norm_num) (by norm_num) (Or.inr (by norm_num [discrim])) 5
/-- Primer 1, Ponovitev: Vietovi formuli za realni rešitvi, tudi pri dvojni rešitvi (D = 0).
trditev: MAT-SS-2/kvadratna-enacba#vieta-realni
besedilo: »x_1 + x_2 = -\dfrac{b}{a}$, $\;x_1 x_2 = \dfrac{c}{a}$« -/
theorem vieta_realni (a b c x₁ x₂ : ℝ) (ha : a ≠ 0) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) (h : x₁ ≠ x₂ ∨ discrim a b c = 0) : x₁ + x₂ = -b / a ∧ x₁ * x₂ = c / a := by
  have := vieta_resitvi a b c x₁ x₂ (by exact_mod_cast ha) (by exact_mod_cast h1) (by exact_mod_cast h2)
    (h.imp (fun h => by exact_mod_cast h) (fun h => by rw [discrim] at *; exact_mod_cast h))
  exact ⟨by exact_mod_cast this.1, by exact_mod_cast this.2⟩
/-- Predpostavke trditve `vieta_realni` se dajo izpolniti (x² − 2x − 15). -/
example := vieta_realni 1 (-2) (-15) 5 (-3) one_ne_zero (by norm_num) (by norm_num) (Or.inl (by norm_num))
/-- Povzetek: x₁ in x₂ (tudi kompleksni) sta natanko rešitvi enačbe x² − (x₁ + x₂)x + x₁x₂ = 0.
trditev: MAT-SS-2/kvadratna-enacba#sestavljanje-mnozica
besedilo: »x^2 - (x_1 + x_2)x + x_1 x_2 = 0« -/
theorem sestavljanje_mnozica (x₁ x₂ : ℂ) : {x : ℂ | x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ = 0} = {x₁, x₂} := by
  ext x
  show _ = 0 ↔ x = x₁ ∨ x = x₂
  rw [show x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ = (x - x₁) * (x - x₂) by ring, dva_faktorja]
/-- Razlaga 7, Povzetek (sestavljanje enačbe): x₁ in x₂ sta rešitvi enačbe x² − (x₁ + x₂)x + x₁x₂ = 0, saj je to (x − x₁)(x − x₂).
trditev: MAT-SS-2/kvadratna-enacba#sestavljanje
besedilo: »z danima rešitvama: $x^2 - (x_1 + x_2)x + x_1 x_2 = 0$« -/
theorem sestavljanje (x₁ x₂ x : ℝ) : x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ = (x - x₁) * (x - x₂) ∧
      (x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ = 0 ↔ x = x₁ ∨ x = x₂) := by
  refine ⟨by ring, ?_⟩
  rw [show x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ = (x - x₁) * (x - x₂) by ring, dva_faktorja]
/-- Bolj natančno: vsaka kvadratna enačba (a ≠ 0) ima v ℂ dve rešitvi (dvojno štejemo dvakrat): ax² + bx + c = a(x − x₁)(x − x₂).
trditev: MAT-SS-2/kvadratna-enacba#razcep-v-c
besedilo: »Zato ima kvadratna enačba z realnimi koeficienti v $\mathbb{C}$ vedno dve rešitvi, če dvojno rešitev štejemo dvakrat.« -/
theorem razcep_v_C (a b c : ℂ) (ha : a ≠ 0) : ∃ x₁ x₂ : ℂ, ∀ x, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂) := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (b ^ 2 - 4 * a * c) (n := 2) two_pos
  have hs' : s * s = b ^ 2 - 4 * a * c := by rw [← hs]; ring
  obtain ⟨h1, h2, h3⟩ := vieta a b c s ha hs'
  refine ⟨(-b + s) / (2 * a), (-b - s) / (2 * a), fun x => ?_⟩
  obtain ⟨e1, e2⟩ := razcep a b c _ _ ha h1 (h2.trans h3) x
  exact e1.trans e2
/-- Predpostavka `razcep_v_C` se da izpolniti (a = 1). -/
example := razcep_v_C 1 0 1 one_ne_zero
/-- Bolj natančno: pri D ≥ 0 (a ≠ 0) se ax² + bx + c v ℝ razstavi na linearna faktorja a(x − x₁)(x − x₂) z x₁,₂ = (−b ± √D)/(2a) (Vieta s s = √D).
trditev: MAT-SS-2/kvadratna-enacba#razcep-v-r
besedilo: »Kvadratni tričlenik z $D \ge 0$ se torej razcepi na linearna faktorja z realnimi koeficienti« -/
theorem razcep_v_R (a b c : ℝ) (ha : a ≠ 0) (hD : 0 ≤ b ^ 2 - 4 * a * c) :
    ∀ x, a * x ^ 2 + b * x + c = a * (x - (-b + √(b ^ 2 - 4 * a * c)) / (2 * a)) * (x - (-b - √(b ^ 2 - 4 * a * c)) / (2 * a)) := by
  obtain ⟨h1, h2, h3⟩ := vieta a b c _ ha (Real.mul_self_sqrt hD)
  intro x
  obtain ⟨e1, e2⟩ := razcep a b c _ _ ha h1 (h2.trans h3) x
  exact e1.trans e2
/-- Predpostavke `razcep_v_R` se dajo izpolniti (x² − 1). -/
example := razcep_v_R 1 0 (-1) one_ne_zero (by norm_num)
/-- Bolj natančno: pri D < 0 se ax² + bx + c v ℝ ne da razstaviti na linearna faktorja a(x − x₁)(x − x₂) (sicer bi bil x₁ realna rešitev).
trditev: MAT-SS-2/kvadratna-enacba#ni-razcepa-v-r
besedilo: »se torej razcepi na linearna faktorja z realnimi koeficienti, pri $D < 0$ pa samo v $\mathbb{C}$« -/
theorem ni_razcepa_v_R (a b c : ℝ) (hD : b ^ 2 - 4 * a * c < 0) : ¬∃ x₁ x₂ : ℝ, ∀ x, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂) := by
  rintro ⟨x₁, x₂, h⟩
  exact D_neg a b c hD x₁ (by rw [h x₁]; ring)
/-- Predpostavka `ni_razcepa_v_R` se da izpolniti (x² + 1, D = −4). -/
example := ni_razcepa_v_R 1 0 1 (by norm_num)
/-- Bolj natančno: za a ≠ 0 je ax² + bx + c = 0 ⇔ (x + b/(2a))² = (b² − 4ac)/(4a²) = D/(4a²); imenovalec 4a² je pozitiven.
trditev: MAT-SS-2/kvadratna-enacba#dopolnjevanje
besedilo: »$$x^2 + \frac{b}{a}x + \frac{c}{a} = 0 \;\Longrightarrow\; \left(x + \frac{b}{2a}\right)^2 = \frac{b^2 - 4ac}{4a^2} = \frac{D}{4a^2}.$$« -/
theorem dopolnjevanje (a b c x : ℝ) (ha : a ≠ 0) : (a * x ^ 2 + b * x + c = 0 ↔ x ^ 2 + b / a * x + c / a = 0) ∧
      (x ^ 2 + b / a * x + c / a = 0 ↔ (x + b / (2 * a)) ^ 2 = (b ^ 2 - 4 * a * c) / (4 * a ^ 2)) ∧ 0 < 4 * a ^ 2 := by
  refine ⟨?_, ?_, by positivity⟩
  · have e : x ^ 2 + b / a * x + c / a = (a * x ^ 2 + b * x + c) / a := by field_simp
    rw [e, div_eq_zero_iff]; simp [ha]
  · have e : (x + b / (2 * a)) ^ 2 - (b ^ 2 - 4 * a * c) / (4 * a ^ 2) = x ^ 2 + b / a * x + c / a := by
      field_simp; ring
    rw [← sub_eq_zero (a := (x + b / (2 * a)) ^ 2), e]
/-- Predpostavka `dopolnjevanje` se da izpolniti (a = 1). -/
example : 0 < 4 * (1 : ℝ) ^ 2 := (dopolnjevanje 1 0 0 0 one_ne_zero).2.2
/-- Bolj natančno: pri D ≥ 0 iz (x + b/(2a))² = D/(4a²) sledi x + b/(2a) = ±√D/(2a).
trditev: MAT-SS-2/kvadratna-enacba#korenjenje-kvadrata
besedilo: »Pri $D \ge 0$ korenimo: $x + \dfrac{b}{2a} = \pm \dfrac{\sqrt{D}}{2a}$« -/
theorem korenjenje_kvadrata (a b c x : ℝ) (_ha : a ≠ 0) (hD : 0 ≤ b ^ 2 - 4 * a * c) : (x + b / (2 * a)) ^ 2 = (b ^ 2 - 4 * a * c) / (4 * a ^ 2) ↔
      x + b / (2 * a) = √(b ^ 2 - 4 * a * c) / (2 * a) ∨ x + b / (2 * a) = -(√(b ^ 2 - 4 * a * c) / (2 * a)) := by
  have hs : √(b ^ 2 - 4 * a * c) ^ 2 = b ^ 2 - 4 * a * c := Real.sq_sqrt hD
  have e : (b ^ 2 - 4 * a * c) / (4 * a ^ 2) = (√(b ^ 2 - 4 * a * c) / (2 * a)) ^ 2 := by
    rw [div_pow, hs]; ring
  rw [e, sq_eq_sq_iff_eq_or_eq_neg]
/-- Predpostavke `korenjenje_kvadrata` se dajo izpolniti (a = 1, b = 0, c = −1). -/
example := korenjenje_kvadrata 1 0 (-1) 1 one_ne_zero (by norm_num)
/-- Drugače: Na sliki: ničli x₁, x₂ sta simetrični glede na os x = m = −b/(2a) (x₁ − m = m − x₂), vsota je 2m = −b/a.
trditev: MAT-SS-2/kvadratna-enacba#vsota-simetrija
besedilo: »ničli sta simetrični glede na os $x = -\dfrac{b}{2a}$, zato je njuna vsota dvakratnik te vrednosti, $-\dfrac{b}{a}$.« -/
theorem vsota_simetrija (a b c x₁ x₂ : ℝ) (ha : a ≠ 0) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) (h : x₁ ≠ x₂ ∨ discrim a b c = 0) :
    x₁ - -b / (2 * a) = -b / (2 * a) - x₂ ∧ x₁ + x₂ = 2 * (-b / (2 * a)) ∧ x₁ + x₂ = -b / a := by
  have e : -b / a = 2 * (-b / (2 * a)) := by field_simp
  have := (vieta_realni a b c x₁ x₂ ha h1 h2 h).1
  exact ⟨by linarith, by linarith, this⟩
/-- Predpostavka `vsota_simetrija` se da izpolniti (a = 1). -/
example := vsota_simetrija 1 (-2) (-15) 5 (-3) one_ne_zero (by norm_num) (by norm_num) (Or.inl (by norm_num))
/-- Razlaga 7, premisli: x² − 10x + 21 = 0 ⇔ x ∈ {3, 7}; edina para celih števil z vsoto 10 in produktom 21 sta (3, 7) in (7, 3).
trditev: MAT-SS-2/kvadratna-enacba#premisli-vieta
besedilo: »Rešitvi sta $3$ in $7$. Po Vietu iščeš dve števili z vsoto $10$ in produktom $21$; med celimi delitelji števila $21$ ustreza le par $3$ in $7$.« -/
theorem premisli_vieta (x : ℝ) : (x ^ 2 - 10 * x + 21 = 0 ↔ x = 3 ∨ x = 7) ∧
    ∀ p q : ℤ, (p + q = 10 ∧ p * q = 21) ↔ (p = 3 ∧ q = 7) ∨ (p = 7 ∧ q = 3) := by
  refine ⟨by rw [enacba_iff (P := (x - 3) * (x - 7)) (by ring), dva_faktorja], fun p q => ?_⟩
  constructor
  · rintro ⟨h1, h2⟩
    have hq : q = 10 - p := by linarith
    subst hq
    have h0 : (p - 3) * (p - 7) = 0 := by linear_combination -h2
    rcases mul_eq_zero.mp h0 with h | h
    · left; constructor <;> linarith
    · right; constructor <;> linarith
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Razlaga 7, Preveri: enačba z rešitvama 1 in 4 je x² − 5x + 4 = 0.
trditev: MAT-SS-2/kvadratna-enacba#preveri-1-4
besedilo: »($x^2 - 5x + 4 = 0$.)« -/
theorem preveri_1_4 (x : ℝ) : x ^ 2 - 5 * x + 4 = 0 ↔ x = 1 ∨ x = 4 := by rw [enacba_iff (P := (x - 1) * (x - 4)) (by ring), dva_faktorja]

/-! ## Žoga iz uvoda -/

/-- Razlaga 4 (žoga): h(t) = 1 ⇔ at² + bt + c = 0 natanko z a = 4,9, b = −4,9, c = 1.
trditev: MAT-SS-2/kvadratna-enacba#zoga-koeficienti
besedilo: »Žoga iz uvoda: v enačbi $4{,}9t^2 - 4{,}9t + 1 = 0$ je $a = 4{,}9$, $b = -4{,}9$, $c = 1$.« -/
theorem zoga_koeficienti : (∀ t : ℝ, 4.9 * t - 4.9 * t ^ 2 = 1 ↔ 4.9 * t ^ 2 + -4.9 * t + 1 = 0) ∧
    ∀ a b c : ℝ, (∀ t : ℝ, a * t ^ 2 + b * t + c = 4.9 * t ^ 2 + -4.9 * t + 1) ↔ a = 4.9 ∧ b = -4.9 ∧ c = 1 :=
  ⟨fun t => by constructor <;> intro h <;> linarith, fun a b c => koeficienti a b c _ _ _⟩
/-- Razlaga 4 (žoga): diskriminanta enačbe 4,9t² − 4,9t + 1 = 0.
trditev: MAT-SS-2/kvadratna-enacba#zoga-diskriminanta
besedilo: »$$D = 4{,}9^2 - 4 \cdot 4{,}9 \cdot 1 = 24{,}01 - 19{,}6 = 4{,}41$$« -/
theorem zoga_diskriminanta : discrim (4.9 : ℝ) (-4.9) 1 = 4.9 ^ 2 - 4 * 4.9 * 1 ∧
    (4.9 : ℝ) ^ 2 - 4 * 4.9 * 1 = 24.01 - 19.6 ∧ (24.01 : ℝ) - 19.6 = 4.41 := by norm_num [discrim]
/-- Uvod: 4,9t − 4,9t² = 1 ⇔ 4,9t² − 4,9t + 1 = 0.
trditev: MAT-SS-2/kvadratna-enacba#uvod-enacba
besedilo: »Iz $4{,}9t - 4{,}9t^2 = 1$ dobiš enačbo $4{,}9t^2 - 4{,}9t + 1 = 0$.« -/
theorem uvod_enacba (t : ℝ) : 4.9 * t - 4.9 * t ^ 2 = 1 ↔ 4.9 * t ^ 2 - 4.9 * t + 1 = 0 := by constructor <;> intro h <;> linarith
/-- Razlaga 4 (žoga): D = 4,9² − 4·4,9·1 = 24,01 − 19,6 = 4,41, √4,41 = 2,1.
trditev: MAT-SS-2/kvadratna-enacba#zoga-d
besedilo: »$$D = 4{,}9^2 - 4 \cdot 4{,}9 \cdot 1 = 24{,}01 - 19{,}6 = 4{,}41$$ Ker je $\sqrt{4{,}41} = 2{,}1$« -/
theorem zoga_D : (4.9 : ℝ) ^ 2 - 4 * 4.9 * 1 = 24.01 - 19.6 ∧ (24.01 : ℝ) - 19.6 = 4.41 ∧ √4.41 = 2.1 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [show (4.41 : ℝ) = 2.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Razlaga 4 (žoga): 4,9t² − 4,9t + 1 = 0 ⇔ t = (4,9 − 2,1)/9,8 ali t = (4,9 + 2,1)/9,8; t₁ ≈ 0,29 s in t₂ ≈ 0,71 s.
trditev: MAT-SS-2/kvadratna-enacba#zoga-resitvi
besedilo: »Ker je $\sqrt{4{,}41} = 2{,}1$, sta rešitvi $t_{1,2} = \dfrac{4{,}9 \pm 2{,}1}{9{,}8}$, torej $t_1 \approx 0{,}29\,\text{s}$ in $t_2 \approx 0{,}71\,\text{s}$. Na višini $1\,\text{m}$ je žoga dvakrat: grede gor in grede dol.« -/
theorem zoga_resitvi (t : ℝ) : (4.9 * t ^ 2 - 4.9 * t + 1 = 0 ↔ t = (4.9 - 2.1) / 9.8 ∨ t = (4.9 + 2.1) / 9.8) ∧
      |(4.9 - 2.1) / 9.8 - (0.29 : ℝ)| < 0.005 ∧ |(4.9 + 2.1) / 9.8 - (0.71 : ℝ)| < 0.005 := by
  refine ⟨?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩
  rw [enacba_iff (P := 4.9 * ((t - (4.9 - 2.1) / 9.8) * (t - (4.9 + 2.1) / 9.8))) (by ring), mul_eq_zero, dva_faktorja, or_iff_right (by norm_num)]
/-- Razlaga 4, premisli: 4,9t² − 4,9t + 1,5 = 0 ima D = 24,01 − 29,4 = −5,39 < 0, zato realnega časa ni;
največja višina 4,9t − 4,9t² je 1,225 m ≈ 1,2 m (pri t = 0,5).
trditev: MAT-SS-2/kvadratna-enacba#zoga-15
besedilo: »Ne doseže. $D = 24{,}01 - 4 \cdot 4{,}9 \cdot 1{,}5 = 24{,}01 - 29{,}4 = -5{,}39 < 0$, zato realnega časa ni. Žoga se dvigne le do približno $1{,}2\,\text{m}$.« -/
theorem zoga_15 : ((4.9 : ℝ) ^ 2 - 4 * 4.9 * 1.5 = 24.01 - 29.4 ∧ (24.01 : ℝ) - 29.4 = -5.39 ∧
    (-5.39 : ℝ) < 0) ∧ (∀ t : ℝ, 4.9 * t ^ 2 - 4.9 * t + 1.5 ≠ 0) ∧
    (∀ t : ℝ, 4.9 * t - 4.9 * t ^ 2 ≤ 1.225) ∧ 4.9 * 0.5 - 4.9 * (0.5 : ℝ) ^ 2 = 1.225 ∧ |(1.225 : ℝ) - 1.2| < 0.05 := by
  exact ⟨by norm_num, fun t h' => D_neg 4.9 (-4.9) 1.5 (by norm_num) t (by linarith),
    fun t => by nlinarith [sq_nonneg (t - 0.5)], by norm_num, by rw [abs_lt]; norm_num⟩
/-- Uvod (Luna): največja višina pri metu z v₀ je v₀²/(2g) (pri t = v₀/g); pri šestkrat manjšem g je šestkrat večja.
trditev: MAT-SS-2/kvadratna-enacba#sestkrat-vise
besedilo: »na Luni je težni pospešek približno šestkrat manjši kot na Zemlji, zato bi isti met žogo dvignil približno šestkrat više.« -/
theorem sestkrat_vise (v₀ g : ℝ) (hg : 0 < g) : (∀ t, v₀ * t - g / 2 * t ^ 2 ≤ v₀ ^ 2 / (2 * g)) ∧
      v₀ * (v₀ / g) - g / 2 * (v₀ / g) ^ 2 = v₀ ^ 2 / (2 * g) ∧ v₀ ^ 2 / (2 * (g / 6)) = 6 * (v₀ ^ 2 / (2 * g)) := by
  have hg0 : g ≠ 0 := hg.ne'
  refine ⟨fun t => ?_, by field_simp; ring, by field_simp⟩
  have e : v₀ ^ 2 / (2 * g) - (v₀ * t - g / 2 * t ^ 2) = g / 2 * (t - v₀ / g) ^ 2 := by
    field_simp; ring
  have : 0 ≤ g / 2 * (t - v₀ / g) ^ 2 := by positivity
  linarith
/-- Predpostavka `sestkrat_vise` se da izpolniti (g = 9,8). -/
example : (9.8 : ℝ) > 0 ∧ (5 : ℝ) ^ 2 / (2 * (9.8 / 6)) = 6 * (5 ^ 2 / (2 * 9.8)) := ⟨by norm_num, (sestkrat_vise 5 9.8 (by norm_num)).2.2⟩

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: D = 64 > 0, zato ima enačba x² − 2x − 15 = 0 natanko dve realni rešitvi.
trditev: MAT-SS-2/kvadratna-enacba#primer1-d
besedilo: »Diskriminanta: $D = (-2)^2 - 4 \cdot 1 \cdot (-15) = 4 + 60 = 64$. Ker je $D > 0$, sta rešitvi dve realni.« -/
theorem primer1_D : discrim (1 : ℝ) (-2) (-15) = (-2) ^ 2 - 4 * 1 * (-15) ∧
    (-2 : ℝ) ^ 2 - 4 * 1 * (-15) = 4 + 60 ∧ (4 : ℝ) + 60 = 64 ∧ 0 < discrim (1 : ℝ) (-2) (-15) ∧ {x : ℝ | 1 * x ^ 2 + -2 * x + -15 = 0}.ncard = 2 :=
  ⟨rfl, by norm_num, by norm_num, by norm_num [discrim], (stevilo_resitev 1 (-2) (-15) one_ne_zero).1.2 (by norm_num [discrim])⟩
/-- Primer 1, korak 2: √D = 8, rešitvi po obrazcu sta (2 ± 8)/2.
trditev: MAT-SS-2/kvadratna-enacba#primer1-obrazec
besedilo: »$\sqrt{D} = 8$, zato $x_{1,2} = \dfrac{2 \pm 8}{2}$.« -/
theorem primer1_obrazec : √(discrim (1 : ℝ) (-2) (-15)) = 8 ∧ ∀ x : ℝ, x ^ 2 - 2 * x - 15 = 0 ↔ x = (2 + 8) / 2 ∨ x = (2 - 8) / 2 := by
  refine ⟨by rw [show discrim (1 : ℝ) (-2) (-15) = 8 ^ 2 by norm_num [discrim], Real.sqrt_sq (by norm_num)], fun x => ?_⟩
  rw [enacba_iff (P := (x - (2 + 8) / 2) * (x - (2 - 8) / 2)) (by ring), dva_faktorja]
/-- Primer 1, korak 3: vrednosti (2 ± 8)/2 sta 5 in −3 in obe rešita enačbo.
trditev: MAT-SS-2/kvadratna-enacba#primer1-vrednosti
besedilo: »$x_1 = \dfrac{2 + 8}{2} = 5$ in $x_2 = \dfrac{2 - 8}{2} = -3$.« -/
theorem primer1_vrednosti : ((2 + 8) / 2 = (5 : ℝ) ∧ (5 : ℝ) ^ 2 - 2 * 5 - 15 = 0) ∧
    (2 - 8) / 2 = (-3 : ℝ) ∧ (-3 : ℝ) ^ 2 - 2 * (-3) - 15 = 0 := by norm_num
/-- Primer 1, koraki 1–3: D = (−2)² − 4·1·(−15) = 4 + 60 = 64 > 0, √D = 8, x₁ = (2 + 8)/2 = 5, x₂ = (2 − 8)/2 = −3;
množica realnih rešitev enačbe x² − 2x − 15 = 0 je {5, −3}.
trditev: MAT-SS-2/kvadratna-enacba#primer1-racun
besedilo: »Diskriminanta: $D = (-2)^2 - 4 \cdot 1 \cdot (-15) = 4 + 60 = 64$. Ker je $D > 0$, sta rešitvi dve realni. 2. $\sqrt{D} = 8$, zato $x_{1,2} = \dfrac{2 \pm 8}{2}$. 3. $x_1 = \dfrac{2 + 8}{2} = 5$ in $x_2 = \dfrac{2 - 8}{2} = -3$.« -/
theorem primer1_racun : ((-2 : ℝ) ^ 2 - 4 * 1 * (-15) = 4 + 60 ∧ (4 : ℝ) + 60 = 64 ∧ (0 : ℝ) < 64) ∧
    √64 = 8 ∧ (2 + 8) / 2 = (5 : ℝ) ∧ (2 - 8) / 2 = (-3 : ℝ) ∧ {x : ℝ | x ^ 2 - 2 * x - 15 = 0} = {5, -3} := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, Set.ext fun x => ?_⟩
  · rw [show (64 : ℝ) = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · show x ^ 2 - 2 * x - 15 = 0 ↔ x = 5 ∨ x = -3
    rw [enacba_iff (P := (x - 5) * (x - -3)) (by ring), dva_faktorja]
/-- Primer 1, odgovor: x² − 2x − 15 = 0 ⇔ x = 5 ali x = −3.
trditev: MAT-SS-2/kvadratna-enacba#primer1
besedilo: »Odgovor: rešitvi enačbe sta $x_1 = 5$ in $x_2 = -3$.« -/
theorem primer1 (x : ℝ) : x ^ 2 - 2 * x - 15 = 0 ↔ x = 5 ∨ x = -3 := by rw [enacba_iff (P := (x - 5) * (x - -3)) (by ring), dva_faktorja]
/-- Primer 1, korak 4 (preverjanje z Vietom): 5 + (−3) = 2 = −(−2)/1 in 5·(−3) = −15 = −15/1.
trditev: MAT-SS-2/kvadratna-enacba#primer1-vieta
besedilo: »Preverjanje: $x_1 + x_2 = 2 = -\dfrac{-2}{1}$ in $x_1 x_2 = -15 = \dfrac{-15}{1}$.« -/
theorem primer1_vieta : ((5 : ℝ) + -3 = 2 ∧ (2 : ℝ) = -(-2) / 1) ∧ ((5 : ℝ) * -3 = -15 ∧ (-15 : ℝ) = -15 / 1) := by norm_num
/-- Primer 2, koraka 1–2: D = 4² − 4·2·5 = 16 − 40 = −24 < 0; √(−D) = √24 = √(4·6) = 2√6 (vrsta rešitev je v `primer2_vrsta`).
trditev: MAT-SS-2/kvadratna-enacba#primer2-d
besedilo: »$D = 4^2 - 4 \cdot 2 \cdot 5 = 16 - 40 = -24 < 0$« -/
theorem primer2_D : ((4 : ℝ) ^ 2 - 4 * 2 * 5 = 16 - 40 ∧ (16 : ℝ) - 40 = -24 ∧ (-24 : ℝ) < 0) ∧ √24 = 2 * √6 := by
  refine ⟨by norm_num, ?_⟩
  calc √24 = √(4 * 6) := by norm_num
    _ = √4 * √6 := Real.sqrt_mul (by norm_num) 6
    _ = 2 * √6 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Primer 2, korak 1: D = −24 < 0, zato realnih rešitev ni, kompleksni pa sta natanko dve, z in z̄ (Im z ≠ 0).
trditev: MAT-SS-2/kvadratna-enacba#primer2-vrsta
besedilo: »$D = 4^2 - 4 \cdot 2 \cdot 5 = 16 - 40 = -24 < 0$. Realnih rešitev ni, v $\mathbb{C}$ sta dve konjugirano kompleksni.« -/
theorem primer2_vrsta : (discrim (2 : ℝ) 4 5 = 4 ^ 2 - 4 * 2 * 5 ∧ (4 : ℝ) ^ 2 - 4 * 2 * 5 = 16 - 40 ∧
    (16 : ℝ) - 40 = -24 ∧ (-24 : ℝ) < 0) ∧ {x : ℝ | 2 * x ^ 2 + 4 * x + 5 = 0} = ∅ ∧
    ∃ z : ℂ, z.im ≠ 0 ∧ {w : ℂ | 2 * w ^ 2 + 4 * w + 5 = 0} = {z, (starRingEnd ℂ) z} := by
  have hD : discrim (2 : ℝ) 4 5 < 0 := by norm_num [discrim]
  obtain ⟨z, hz, -, h⟩ := konjugirani_par 2 4 5 two_ne_zero hD
  exact ⟨by norm_num [discrim], D_neg_prazna 2 4 5 hD, z, hz, by simpa only [ofReal_ofNat] using h⟩
/-- Primer 2, korak 2: √(−D) = √24 = √(4·6) = 2√6.
trditev: MAT-SS-2/kvadratna-enacba#primer2-koren
besedilo: »$\sqrt{-D} = \sqrt{24} = \sqrt{4 \cdot 6} = 2\sqrt{6}$.« -/
theorem primer2_koren : √(-discrim (2 : ℝ) 4 5) = √24 ∧ √(24 : ℝ) = √(4 * 6) ∧ √(4 * 6 : ℝ) = 2 * √6 := by
  refine ⟨by norm_num [discrim], by norm_num, ?_⟩
  rw [show (4 * 6 : ℝ) = 24 by norm_num, primer2_D.2]
/-- Primer 2, korak 3, odgovor: (−4 ± 2√6 i)/4 = −1 ± (√6/2) i; 2z² + 4z + 5 = 0 ⇔ z = −1 ± (√6/2) i.
trditev: MAT-SS-2/kvadratna-enacba#primer2
besedilo: »$x_{1,2} = \dfrac{-4 \pm 2\sqrt{6}\, i}{4} = -1 \pm \dfrac{\sqrt{6}}{2}\, i$« -/
theorem primer2 (z : ℂ) : ((-4 + 2 * (√6 : ℂ) * I) / 4 = -1 + (√6 : ℂ) / 2 * I ∧ (-4 - 2 * (√6 : ℂ) * I) / 4 = -1 - (√6 : ℂ) / 2 * I) ∧
    (2 * z ^ 2 + 4 * z + 5 = 0 ↔ z = -1 + (√6 : ℂ) / 2 * I ∨ z = -1 - (√6 : ℂ) / 2 * I) := by
  have h6 : ((√6 : ℝ) : ℂ) ^ 2 = 6 := by
    rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  refine ⟨⟨by ring, by ring⟩, ?_⟩
  rw [enacba_iff (P := 2 * ((z - (-1 + (√6 : ℂ) / 2 * I)) *
      (z - (-1 - (√6 : ℂ) / 2 * I))))
      (by linear_combination 3 * I_sq + (I ^ 2 / 2) * h6),
    mul_eq_zero, dva_faktorja, or_iff_right two_ne_zero]
/-- Primer 2, odgovor: rešitvi v ℂ sta −1 ± (√6/2)i, nista realni, graf f(x) = 2x² + 4x + 5 pa ne seka osi x.
trditev: MAT-SS-2/kvadratna-enacba#primer2-odgovor
besedilo: »Odgovor: rešitvi sta $x_{1,2} = -1 \pm \dfrac{\sqrt{6}}{2}\, i$; ker sta nerealni, graf funkcije $f$ ne seka osi $x$.« -/
theorem primer2_odgovor : {z : ℂ | 2 * z ^ 2 + 4 * z + 5 = 0} = {-1 + (√6 : ℂ) / 2 * I, -1 - (√6 : ℂ) / 2 * I} ∧
    (-1 + (√6 : ℂ) / 2 * I).im = √6 / 2 ∧ (-1 - (√6 : ℂ) / 2 * I).im = -(√6 / 2) ∧ √6 / 2 ≠ 0 ∧ ∀ x : ℝ, 2 * x ^ 2 + 4 * x + 5 ≠ 0 := by
  have h : (√6 : ℂ) / 2 = ((√6 / 2 : ℝ) : ℂ) := by push_cast; rfl
  refine ⟨Set.ext fun z => (primer2 z).2, ?_, ?_, by positivity, fun x => D_neg 2 4 5 (by norm_num) x⟩ <;>
    rw [h] <;> simp
/-- Primer 2, korak 4 (Vieta): vsota −1 + (−1) = −2 = −4/2; produkt (−1)² + (√6/2)² = 1 + 6/4 = 5/2 = c/a.
trditev: MAT-SS-2/kvadratna-enacba#primer2-vieta
besedilo: »Preverjanje z Vietovima formulama: vsota je $-1 + (-1) = -2 = -\dfrac{4}{2}$; produkt konjugiranih števil je $(m + ni)(m - ni) = m^2 + n^2$, tu $(-1)^2 + \left(\dfrac{\sqrt{6}}{2}\right)^2 = 1 + \dfrac{6}{4} = \dfrac{5}{2}$, kar je $\dfrac{c}{a}$.« -/
theorem primer2_vieta : ((-1 : ℝ) + -1 = -2 ∧ (-2 : ℝ) = -4 / 2) ∧ (∀ m n : ℂ, (m + n * I) * (m - n * I) = m ^ 2 + n ^ 2) ∧
    ((-1 : ℝ) ^ 2 + (√6 / 2) ^ 2 = 1 + 6 / 4 ∧ (1 : ℝ) + 6 / 4 = 5 / 2) := by
  have h6 : √6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  refine ⟨by norm_num, konjugirani_produkt, ?_, by norm_num⟩
  rw [div_pow, h6]; norm_num
/-- Primer 2, korak 5: teme pri x = −4/4 = −1, f(−1) = 2 − 4 + 5 = 3 > 0; f(x) = 2x² + 4x + 5 ≥ 3 > 0 za vse x, graf leži nad osjo x.
trditev: MAT-SS-2/kvadratna-enacba#primer2-graf
besedilo: »Graf: $a = 2 > 0$, teme je pri $x = -\dfrac{4}{4} = -1$, $f(-1) = 2 - 4 + 5 = 3 > 0$. Parabola je odprta navzgor in v celoti leži nad osjo $x$.« -/
theorem primer2_graf : -(4 : ℝ) / 4 = -1 ∧ (2 * (-1 : ℝ) ^ 2 + 4 * (-1) + 5 = 2 - 4 + 5 ∧
    (2 : ℝ) - 4 + 5 = 3) ∧ ∀ x : ℝ, 3 ≤ 2 * x ^ 2 + 4 * x + 5 ∧ 0 < 2 * x ^ 2 + 4 * x + 5 := by
  refine ⟨by norm_num, by norm_num, fun x => ⟨by nlinarith [sq_nonneg (x + 1)], by nlinarith [sq_nonneg (x + 1)]⟩⟩
/-- Primer 3, model: v₀t − (g/2)t² z v₀ = 3,24 in g = 1,62 je 3,24t − 0,81t².
trditev: MAT-SS-2/kvadratna-enacba#primer3-model
besedilo: »Težni pospešek na Luni je $1{,}62\,\text{m/s}^2$, zato je višina kamna nad roko po času $t$ enaka $h(t) = 3{,}24t - 0{,}81t^2$ (v metrih, $t$ v sekundah)« -/
theorem primer3_model (t : ℝ) : 3.24 * t - 1.62 / 2 * t ^ 2 = 3.24 * t - 0.81 * t ^ 2 := by norm_num
/-- Primer 3, obrazec: v₀t − (g/2)t² = h₁ ⇔ (g/2)t² − v₀t + h₁ = 0 ⇔ t = (v₀ ± √D)/(2·g/2), kjer je a = g/2, b = −v₀, c = h₁, D ≥ 0.
trditev: MAT-SS-2/kvadratna-enacba#primer3-obrazec
besedilo: »$h(t) = v_0 t - \dfrac{g}{2}t^2$; enačba $h(t) = h_1$ v splošni obliki: $\dfrac{g}{2}t^2 - v_0 t + h_1 = 0$; $\; D = b^2 - 4ac$, $\; t_{1,2} = \dfrac{-b \pm \sqrt{D}}{2a}$« -/
theorem primer3_obrazec (v₀ g h₁ : ℝ) (hg : 0 < g) (hD : 0 ≤ discrim (g / 2) (-v₀) h₁) (t : ℝ) :
    (v₀ * t - g / 2 * t ^ 2 = h₁ ↔ g / 2 * t ^ 2 - v₀ * t + h₁ = 0) ∧ discrim (g / 2) (-v₀) h₁ = (-v₀) ^ 2 - 4 * (g / 2) * h₁ ∧
    (g / 2 * t ^ 2 - v₀ * t + h₁ = 0 ↔ t = (-(-v₀) + √(discrim (g / 2) (-v₀) h₁)) / (2 * (g / 2)) ∨
      t = (-(-v₀) - √(discrim (g / 2) (-v₀) h₁)) / (2 * (g / 2))) := by
  refine ⟨by constructor <;> intro h <;> linarith, rfl, ?_⟩
  rw [show g / 2 * t ^ 2 - v₀ * t + h₁ = g / 2 * t ^ 2 + -v₀ * t + h₁ by ring]
  exact obrazec (g / 2) (-v₀) h₁ t (by positivity) hD
/-- Predpostavki trditve `primer3_obrazec` se dasta izpolniti (podatki naloge, t = 1). -/
example := primer3_obrazec 3.24 1.62 2.43 (by norm_num) (by norm_num [discrim]) 1
/-- Primer 3, korak 1: 3,24t − 0,81t² = 2,43 ⇔ 0,81t² − 3,24t + 2,43 = 0; model h(t) = v₀t − g/2·t² z v₀ = 3,24 in g = 1,62 (g/2 = 0,81).
trditev: MAT-SS-2/kvadratna-enacba#primer3-enacba
besedilo: »Enačbo $3{,}24t - 0{,}81t^2 = 2{,}43$ preoblikujemo v $0{,}81t^2 - 3{,}24t + 2{,}43 = 0$,« -/
theorem primer3_enacba (t : ℝ) : (3.24 * t - 0.81 * t ^ 2 = 2.43 ↔ 0.81 * t ^ 2 - 3.24 * t + 2.43 = 0) ∧ (1.62 : ℝ) / 2 = 0.81 := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num⟩
/-- Primer 3, korak 2: D = 2,6244 > 0, zato je kamen na višini 2,43 m natanko dvakrat (dve rešitvi, obe z t > 0).
trditev: MAT-SS-2/kvadratna-enacba#primer3-d
besedilo: »Diskriminanta: $D = 3{,}24^2 - 4 \cdot 0{,}81 \cdot 2{,}43 = 10{,}4976 - 7{,}8732 = 2{,}6244$. Ker je $D > 0$, je kamen na tej višini dvakrat.« -/
theorem primer3_D : discrim (0.81 : ℝ) (-3.24) 2.43 = 3.24 ^ 2 - 4 * 0.81 * 2.43 ∧
    (3.24 : ℝ) ^ 2 - 4 * 0.81 * 2.43 = 10.4976 - 7.8732 ∧ (10.4976 : ℝ) - 7.8732 = 2.6244 ∧ (0 : ℝ) < 2.6244 ∧
    {t : ℝ | 3.24 * t - 0.81 * t ^ 2 = 2.43} = {1, 3} ∧ ({1, 3} : Set ℝ).ncard = 2 := by
  refine ⟨by norm_num [discrim], by norm_num, by norm_num, by norm_num, Set.ext fun t => ?_, Set.ncard_pair (by norm_num)⟩
  show 3.24 * t - 0.81 * t ^ 2 = 2.43 ↔ t = 1 ∨ t = 3
  rw [enacba_iff (P := -0.81 * ((t - 1) * (t - 3))) (by ring), mul_eq_zero, dva_faktorja, or_iff_right (by norm_num)]
/-- Primer 3, korak 3: √D = 1,62 = 2a in t₁,₂ = (3,24 ∓ 1,62)/1,62, tj. 1 in 3.
trditev: MAT-SS-2/kvadratna-enacba#primer3-casa
besedilo: »$\sqrt{D} = 1{,}62$ in $2a = 1{,}62$, zato $t_{1,2} = \dfrac{3{,}24 \pm 1{,}62}{1{,}62}$: $t_1 = 1\,\text{s}$ in $t_2 = 3\,\text{s}$.« -/
theorem primer3_casa : √(discrim (0.81 : ℝ) (-3.24) 2.43) = 1.62 ∧ 2 * (0.81 : ℝ) = 1.62 ∧
    (∀ t : ℝ, 0.81 * t ^ 2 - 3.24 * t + 2.43 = 0 ↔ t = (3.24 - 1.62) / 1.62 ∨ t = (3.24 + 1.62) / 1.62) ∧
    (3.24 - 1.62) / 1.62 = (1 : ℝ) ∧ (3.24 + 1.62) / 1.62 = (3 : ℝ) := by
  refine ⟨?_, by norm_num, fun t => ?_, by norm_num, by norm_num⟩
  · rw [show discrim (0.81 : ℝ) (-3.24) 2.43 = 1.62 ^ 2 by norm_num [discrim], Real.sqrt_sq (by norm_num)]
  · rw [enacba_iff (P := 0.81 * ((t - 1) * (t - 3))) (by ring), mul_eq_zero, dva_faktorja, or_iff_right (by norm_num), show ((3.24 - 1.62) / 1.62 : ℝ) = 1 by norm_num, show ((3.24 + 1.62) / 1.62 : ℝ) = 3 by norm_num]
/-- Primer 3, koraki 2–3: D = 3,24² − 4·0,81·2,43 = 10,4976 − 7,8732 = 2,6244 > 0, √D = 1,62, 2a = 1,62, t = (3,24 ± 1,62)/1,62, tj. 3 s in 1 s;
h(t) = 2,43 velja natanko pri t = 1 in t = 3 (dvakrat).
trditev: MAT-SS-2/kvadratna-enacba#primer3-racun
besedilo: »Diskriminanta: $D = 3{,}24^2 - 4 \cdot 0{,}81 \cdot 2{,}43 = 10{,}4976 - 7{,}8732 = 2{,}6244$. Ker je $D > 0$, je kamen na tej višini dvakrat. 3. $\sqrt{D} = 1{,}62$ in $2a = 1{,}62$, zato $t_{1,2} = \dfrac{3{,}24 \pm 1{,}62}{1{,}62}$: $t_1 = 1\,\text{s}$ in $t_2 = 3\,\text{s}$.« -/
theorem primer3_racun : ((3.24 : ℝ) ^ 2 - 4 * 0.81 * 2.43 = 10.4976 - 7.8732 ∧ (10.4976 : ℝ) - 7.8732 = 2.6244 ∧ (0 : ℝ) < 2.6244) ∧ √2.6244 = 1.62 ∧
    2 * (0.81 : ℝ) = 1.62 ∧ (3.24 + 1.62) / 1.62 = (3 : ℝ) ∧ (3.24 - 1.62) / 1.62 = (1 : ℝ) ∧
    {t : ℝ | 3.24 * t - 0.81 * t ^ 2 = 2.43} = {1, 3} := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num, primer3_D.2.2.2.2.1⟩
  rw [show (2.6244 : ℝ) = 1.62 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Primer 3, odgovor: 0,81t² − 3,24t + 2,43 = 0 ⇔ t = 1 ali t = 3.
trditev: MAT-SS-2/kvadratna-enacba#primer3
besedilo: »Odgovor: kamen je $2{,}43\,\text{m}$ nad roko po $1\,\text{s}$ (grede gor) in po $3\,\text{s}$ (grede dol)« -/
theorem primer3 (t : ℝ) : 0.81 * t ^ 2 - 3.24 * t + 2.43 = 0 ↔ t = 1 ∨ t = 3 := by
  rw [enacba_iff (P := 0.81 * ((t - 1) * (t - 3))) (by ring), mul_eq_zero, dva_faktorja, or_iff_right (by norm_num)]
/-- Primer 3, korak 4 (Vieta): 1 + 3 = 4 = 3,24/0,81 in 1·3 = 3 = 2,43/0,81.
trditev: MAT-SS-2/kvadratna-enacba#primer3-vieta
besedilo: »Preverjanje z Vietom: $t_1 + t_2 = 4$, kar je $\dfrac{3{,}24}{0{,}81}$, in $t_1 t_2 = 3$, kar je $\dfrac{2{,}43}{0{,}81}$.« -/
theorem primer3_vieta : ((1 : ℝ) + 3 = 4 ∧ (4 : ℝ) = 3.24 / 0.81) ∧ ((1 : ℝ) * 3 = 3 ∧ (3 : ℝ) = 2.43 / 0.81) := by norm_num
/-- Primer 3, korak 5: pri višini 4 m je D = 10,4976 − 4·0,81·4 = 10,4976 − 12,96 = −2,4624 < 0, realnega
časa ni; najvišja točka: iz 10,4976 = 4·0,81·h sledi h = 3,24 m, in res 3,24t − 0,81t² ≤ 3,24 z enakostjo pri t = 2.
trditev: MAT-SS-2/kvadratna-enacba#primer3-4m
besedilo: »Višina $4\,\text{m}$ da enačbo $0{,}81t^2 - 3{,}24t + 4 = 0$ z diskriminanto $D = 10{,}4976 - 4 \cdot 0{,}81 \cdot 4 = 10{,}4976 - 12{,}96 = -2{,}4624$. Ker je $D < 0$, realnega časa ni. (Najvišjo točko dobimo pri $D = 0$: iz $10{,}4976 = 4 \cdot 0{,}81 \cdot h$ sledi $h = 3{,}24\,\text{m}$.)« -/
theorem primer3_4m : ((3.24 : ℝ) ^ 2 - 4 * 0.81 * 4 = 10.4976 - 12.96 ∧ (10.4976 : ℝ) - 12.96 = -2.4624 ∧
    (-2.4624 : ℝ) < 0) ∧ (∀ t : ℝ, 0.81 * t ^ 2 - 3.24 * t + 4 ≠ 0) ∧ (∀ h : ℝ, (10.4976 : ℝ) = 4 * 0.81 * h ↔ h = 3.24) ∧
    (∀ t : ℝ, 3.24 * t - 0.81 * t ^ 2 ≤ 3.24) ∧ 3.24 * 2 - 0.81 * (2 : ℝ) ^ 2 = 3.24 := by
  exact ⟨by norm_num, fun t h => D_neg 0.81 (-3.24) 4 (by norm_num) t (by linarith), fun h => by constructor <;> intro e <;> linarith,
    fun t => by nlinarith [sq_nonneg (t - 2)], by norm_num⟩
/-- Primer 4, korak 1: za različni rešitvi x² − 7x + 3 = 0 je x₁ + x₂ = 7 in x₁x₂ = 3; D = 37 > 0, zato sta (dve) realni.
trditev: MAT-SS-2/kvadratna-enacba#primer4-vieta
besedilo: »Vietovi formuli: $x_1 + x_2 = 7$, $x_1 x_2 = 3$. (Ker je $D = 49 - 12 = 37 > 0$, sta rešitvi realni.)« -/
theorem primer4_vieta (x₁ x₂ : ℝ) (h1 : x₁ ^ 2 - 7 * x₁ + 3 = 0) (h2 : x₂ ^ 2 - 7 * x₂ + 3 = 0) (h : x₁ ≠ x₂) :
    x₁ + x₂ = 7 ∧ x₁ * x₂ = 3 ∧ (discrim (1 : ℝ) (-7) 3 = 49 - 12 ∧ (49 : ℝ) - 12 = 37 ∧ (0 : ℝ) < 37) ∧
    {x : ℝ | 1 * x ^ 2 + -7 * x + 3 = 0}.ncard = 2 := by
  have v := vieta_realni 1 (-7) 3 x₁ x₂ one_ne_zero (by linarith) (by linarith) (Or.inl h)
  exact ⟨by linarith [v.1], by linarith [v.2], by norm_num [discrim], (stevilo_resitev 1 (-7) 3 one_ne_zero).1.2 (by norm_num [discrim])⟩
/-- Predpostavke trditve `primer4_vieta` se dajo izpolniti (x₁,₂ = (7 ± √37)/2). -/
example := primer4_vieta ((7 + √37) / 2) ((7 - √37) / 2) (by linear_combination (1 / 4) * Real.sq_sqrt (show (0 : ℝ) ≤ 37 by norm_num))
  (by linear_combination (1 / 4) * Real.sq_sqrt (show (0 : ℝ) ≤ 37 by norm_num))
  (fun h => (Real.sqrt_pos.2 (show (0 : ℝ) < 37 by norm_num)).ne' (by linarith))
/-- Primer 4, korak 2: iz x₁ + x₂ = 7 in x₁x₂ = 3 je x₁² + x₂² = (x₁ + x₂)² − 2x₁x₂ = 43.
trditev: MAT-SS-2/kvadratna-enacba#primer4-vsota
besedilo: »Iz $(x_1 + x_2)^2 = x_1^2 + 2x_1 x_2 + x_2^2$ sledi $x_1^2 + x_2^2 = 7^2 - 2 \cdot 3 = 49 - 6 = 43$. To je vsota novih rešitev.« -/
theorem primer4_vsota (x₁ x₂ : ℝ) (hs : x₁ + x₂ = 7) (hp : x₁ * x₂ = 3) :
    (x₁ + x₂) ^ 2 = x₁ ^ 2 + 2 * x₁ * x₂ + x₂ ^ 2 ∧ x₁ ^ 2 + x₂ ^ 2 = 7 ^ 2 - 2 * 3 ∧ (7 : ℝ) ^ 2 - 2 * 3 = 49 - 6 ∧ (49 : ℝ) - 6 = 43 :=
  ⟨by ring, by rw [← hs, ← hp]; ring, by norm_num, by norm_num⟩
/-- Predpostavki trditve `primer4_vsota` se dasta izpolniti (x₁,₂ = (7 ± √37)/2). -/
example := primer4_vsota ((7 + √37) / 2) ((7 - √37) / 2) (by ring) (by linear_combination (-1 / 4) * Real.sq_sqrt (show (0 : ℝ) ≤ 37 by norm_num))
/-- Primer 4: če sta x₁, x₂ rešitvi x² − 7x + 3 = 0 (x² − 7x + 3 = (x − x₁)(x − x₂)), je x₁ + x₂ = 7,
x₁x₂ = 3, x₁² + x₂² = (x₁ + x₂)² − 2x₁x₂ = 7² − 2·3 = 49 − 6 = 43, x₁²x₂² = (x₁x₂)² = 3² = 9, in x₁², x₂² sta rešitvi y² − 43y + 9 = 0.
trditev: MAT-SS-2/kvadratna-enacba#primer4
besedilo: »$x_1^2 x_2^2 = (x_1 x_2)^2 = 3^2 = 9$, zato je enačba $y^2 - 43y + 9 = 0$.« -/
theorem primer4 (x₁ x₂ : ℝ) (h : ∀ x : ℝ, x ^ 2 - 7 * x + 3 = (x - x₁) * (x - x₂)) :
    x₁ + x₂ = 7 ∧ x₁ * x₂ = 3 ∧ x₁ ^ 2 + x₂ ^ 2 = 43 ∧ x₁ ^ 2 * x₂ ^ 2 = 9 ∧ ∀ y : ℝ, y ^ 2 - 43 * y + 9 = (y - x₁ ^ 2) * (y - x₂ ^ 2) := by
  have h0 := h 0
  have h1 := h 1
  have hp : x₁ * x₂ = 3 := by linarith
  have hs : x₁ + x₂ = 7 := by nlinarith
  have hk : x₁ ^ 2 + x₂ ^ 2 = 43 := by
    calc x₁ ^ 2 + x₂ ^ 2 = (x₁ + x₂) ^ 2 - 2 * (x₁ * x₂) := by ring
      _ = 7 ^ 2 - 2 * 3 := by rw [hs, hp]
      _ = 49 - 6 := by norm_num
      _ = 43 := by norm_num
  have hq : x₁ ^ 2 * x₂ ^ 2 = 9 := by
    calc x₁ ^ 2 * x₂ ^ 2 = (x₁ * x₂) ^ 2 := by ring
      _ = 3 ^ 2 := by rw [hp]
      _ = 9 := by norm_num
  refine ⟨hs, hp, hk, hq, fun y => ?_⟩
  linear_combination y * hk - hq

/-- Predpostavke trditve `primer4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ∀ x : ℝ, x ^ 2 - 7 * x + 3 = (x - (7 + √37) / 2) * (x - (7 - √37) / 2) := by
    have hs : √37 ^ 2 = 37 := Real.sq_sqrt (by norm_num)
    intro x
    linear_combination (1 / 4) * hs
  primer4 (h := w)
/-- Primer 4, D = 49 − 12 = 37 > 0 in premisli (približki): x₁ = (7 + √37)/2 ≈ 6,54, x₂ ≈ 0,46, x₁² ≈ 42,79, x₂² ≈ 0,21.
trditev: MAT-SS-2/kvadratna-enacba#primer4-priblizki
besedilo: »Preverjanje s približki: $x_1 \approx 6{,}54$ in $x_2 \approx 0{,}46$, torej $x_1^2 \approx 42{,}79$ in $x_2^2 \approx 0{,}21$« -/
theorem primer4_priblizki : ((-7 : ℝ) ^ 2 - 4 * 1 * 3 = 49 - 12 ∧ (49 : ℝ) - 12 = 37 ∧ (0 : ℝ) < 37) ∧
    |(7 + √37) / 2 - 6.54| < 0.005 ∧ |(7 - √37) / 2 - 0.46| < 0.005 ∧
    |((7 + √37) / 2) ^ 2 - 42.79| < 0.005 ∧ |((7 - √37) / 2) ^ 2 - 0.21| < 0.005 := by
  have h1 : (6.08276 : ℝ) < √37 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √37 < 6.08277 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> nlinarith
/-- Primer 5, obrazca: pravilo ničelnega produkta in razlika kvadratov (k ≥ 0).
trditev: MAT-SS-2/kvadratna-enacba#primer5-obrazca
besedilo: »Iz $A \cdot B = 0$ sledi $A = 0$ ali $B = 0$; $\; x^2 - k = (x - \sqrt{k})(x + \sqrt{k})$« -/
theorem primer5_obrazca : (∀ A B : ℝ, A * B = 0 → A = 0 ∨ B = 0) ∧ ∀ k : ℝ, 0 ≤ k → ∀ x : ℝ, x ^ 2 - k = (x - √k) * (x + √k) :=
  ⟨fun _ _ => mul_eq_zero.1, fun k hk x => razlika_kvadratov k x hk⟩
/-- Predpostavki trditve `primer5_obrazca` se dasta izpolniti. -/
example := And.intro (primer5_obrazca.1 0 5 (by norm_num)) (primer5_obrazca.2 9 (by norm_num) 1)
/-- Primer 5, korak 1.
trditev: MAT-SS-2/kvadratna-enacba#primer5-k1
besedilo: »Vse člene prenesemo na levo: $x^3 - 2x^2 - 9x + 18 = 0$.« -/
theorem primer5_k1 (x : ℝ) : x ^ 3 - 2 * x ^ 2 = 9 * x - 18 ↔ x ^ 3 - 2 * x ^ 2 - 9 * x + 18 = 0 := by constructor <;> intro h <;> linarith
/-- Primer 5, korak 2: združevanje v pare.
trditev: MAT-SS-2/kvadratna-enacba#primer5-k2
besedilo: »zato jih združimo v pare: $x^2(x - 2) - 9(x - 2) = 0$.« -/
theorem primer5_k2 (x : ℝ) : x ^ 3 - 2 * x ^ 2 - 9 * x + 18 = 0 ↔ x ^ 2 * (x - 2) - 9 * (x - 2) = 0 := by ring_nf
/-- Primer 5, korak 3: skupni faktor x − 2.
trditev: MAT-SS-2/kvadratna-enacba#primer5-k3
besedilo: »Izpostavimo skupni faktor $x - 2$: $(x - 2)(x^2 - 9) = 0$.« -/
theorem primer5_k3 (x : ℝ) : x ^ 2 * (x - 2) - 9 * (x - 2) = 0 ↔ (x - 2) * (x ^ 2 - 9) = 0 := by ring_nf
/-- Primer 5, korak 4: razlika kvadratov; x² − 9 = 0 ⇔ x = ±3.
trditev: MAT-SS-2/kvadratna-enacba#primer5-k4
besedilo: »Drugi faktor razstavimo kot razliko kvadratov: $(x - 2)(x - 3)(x + 3) = 0$. (Enačbo $x^2 - 9 = 0$ bi lahko rešili tudi s korenjenjem, $x = \pm 3$.)« -/
theorem primer5_k4 (x : ℝ) : ((x - 2) * (x ^ 2 - 9) = 0 ↔ (x - 2) * (x - 3) * (x + 3) = 0) ∧ (x ^ 2 - 9 = 0 ↔ x = 3 ∨ x = -3) := by
  refine ⟨by ring_nf, ?_⟩
  rw [show x ^ 2 - 9 = (x - 3) * (x - -3) by ring, dva_faktorja]
/-- Primer 5, korak 5: (x − 2)(x − 3)(x + 3) = 0 ⇔ x ∈ {2, 3, −3}.
trditev: MAT-SS-2/kvadratna-enacba#primer5-k5
besedilo: »Vsak faktor izenačimo z $0$: $x_1 = 2$, $x_2 = 3$ in $x_3 = -3$.« -/
theorem primer5_k5 (x : ℝ) : (x - 2) * (x - 3) * (x + 3) = 0 ↔ x = 2 ∨ x = 3 ∨ x = -3 := by rw [show x + 3 = x - -3 by ring, trije_faktorji]
/-- Primer 5: x³ − 2x² = 9x − 18 ⇔ x³ − 2x² − 9x + 18 = 0 ⇔ x²(x − 2) − 9(x − 2) = 0
⇔ (x − 2)(x² − 9) = 0 ⇔ (x − 2)(x − 3)(x + 3) = 0 ⇔ x ∈ {2, 3, −3}.
trditev: MAT-SS-2/kvadratna-enacba#primer5
besedilo: »Odgovor: rešitve enačbe so $x_1 = 2$, $x_2 = 3$ in $x_3 = -3$.« -/
theorem primer5 (x : ℝ) : x ^ 3 - 2 * x ^ 2 = 9 * x - 18 ↔ x = 2 ∨ x = 3 ∨ x = -3 := by
  rw [primer5_k1, primer5_k2, primer5_k3, (primer5_k4 x).1, primer5_k5]
/-- Primer 5, korak 6 (preverjanje): pri x = −3 je leva stran −27 − 18 = −45 in desna −27 − 18 = −45; pri x = 3 sta obe 9, pri x = 2 obe 0.
trditev: MAT-SS-2/kvadratna-enacba#primer5-preverjanje
besedilo: »Preverjanje za $x = -3$: leva stran je $-27 - 18 = -45$, desna $-27 - 18 = -45$. Za $x = 3$ sta obe strani enaki $9$, za $x = 2$ pa obe $0$.« -/
theorem primer5_preverjanje : ((-3 : ℝ) ^ 3 - 2 * (-3) ^ 2 = -27 - 18 ∧ (-27 : ℝ) - 18 = -45) ∧
      (9 * (-3 : ℝ) - 18 = -27 - 18 ∧ (-27 : ℝ) - 18 = -45) ∧ ((3 : ℝ) ^ 3 - 2 * 3 ^ 2 = 9 ∧ 9 * (3 : ℝ) - 18 = 9) ∧
      ((2 : ℝ) ^ 3 - 2 * 2 ^ 2 = 0 ∧ 9 * (2 : ℝ) - 18 = 0) := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1: x² = 3x + 4 ⇔ x² − 3x − 4 = 0 (a = 1, b = −3, c = −4, ne c = 4).
trditev: MAT-SS-2/kvadratna-enacba#napaka-splosna
besedilo: »Pravilno: najprej prenesi vse na levo, $x^2 - 3x - 4 = 0$, šele nato preberi $a = 1$, $b = -3$, $c = -4$.« -/
theorem napaka_splosna (x : ℝ) : x ^ 2 = 3 * x + 4 ↔ 1 * x ^ 2 + (-3) * x + (-4) = 0 := by constructor <;> intro h <;> linarith
/-- Pogoste napake 2: pri b = −3 je b² = (−3)² = 9 (ne −9) in −b = 3.
trditev: MAT-SS-2/kvadratna-enacba#napaka-predznak
besedilo: »Pri $b = -3$ je $b^2 = (-3)^2 = 9$, ne $-9$, in $-b = 3$.« -/
theorem napaka_predznak : (-3 : ℝ) ^ 2 = 9 ∧ (-3 : ℝ) ^ 2 ≠ -9 ∧ -(-3 : ℝ) = 3 := by norm_num
/-- Pogoste napake 3: napačni zapis −b + √D/(2a) pri x² − 2x − 15 = 0 da 2 + 8/2 = 6, kar ni rešitev; pravilni (−b + √D)/(2a) = 5 je.
trditev: MAT-SS-2/kvadratna-enacba#napaka-ulomkova-crta
besedilo: »Zapis $-b \pm \dfrac{\sqrt{D}}{2a}$ je napačen. Razlog: z $2a$ delimo celoten števec. Pravilno: $x_{1,2} = \dfrac{-b \pm \sqrt{D}}{2a}$.« -/
theorem napaka_ulomkova_crta : (2 : ℝ) + 8 / 2 = 6 ∧ (6 : ℝ) ^ 2 - 2 * 6 - 15 ≠ 0 ∧
    ((2 : ℝ) + 8) / 2 = 5 ∧ (5 : ℝ) ^ 2 - 2 * 5 - 15 = 0 := by norm_num
/-- Pogoste napake 4: x² = 3x ⇔ x(x − 3) = 0 ⇔ x = 0 ali x = 3 (deljenje z x izgubi x = 0).
trditev: MAT-SS-2/kvadratna-enacba#napaka-deljenje
besedilo: »Pravilno: $x^2 - 3x = 0$, $x(x - 3) = 0$, $x_1 = 0$, $x_2 = 3$.« -/
theorem napaka_deljenje (x : ℝ) : x ^ 2 = 3 * x ↔ x = 0 ∨ x = 3 := by rw [enacba_iff (P := (x - 0) * (x - 3)) (by ring), dva_faktorja]
/-- Pogoste napake 5: (x − 1)(x − 2) = 6 ⇔ x² − 3x − 4 = 0 ⇔ (x − 4)(x + 1) = 0 ⇔ x ∈ {4, −1}; napačni »x − 1 = 6«, tj. x = 7, ni rešitev.
trditev: MAT-SS-2/kvadratna-enacba#napaka-razcep-ni-nic
besedilo: »Pravilno: najprej $x^2 - 3x - 4 = 0$, nato $(x - 4)(x + 1) = 0$, torej $x_1 = 4$ in $x_2 = -1$.« -/
theorem napaka_razcep_ni_nic (x : ℝ) : ((x - 1) * (x - 2) = 6 ↔ x ^ 2 - 3 * x - 4 = 0) ∧ x ^ 2 - 3 * x - 4 = (x - 4) * (x + 1) ∧
      ((x - 1) * (x - 2) = 6 ↔ x = 4 ∨ x = -1) ∧ ((7 : ℝ) - 1) * (7 - 2) ≠ 6 := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, ?_, by norm_num⟩
  rw [enacba_iff (P := (x - 4) * (x - -1)) (by ring), dva_faktorja]
/-- Pogoste napake 6: vsota različnih rešitev je −b/a in pri b ≠ 0 ni b/a; pri D < 0 v ℝ rešitev ni, v ℂ sta dve, z in z̄.
trditev: MAT-SS-2/kvadratna-enacba#napaka-vieta
besedilo: »Vsota rešitev je $-\dfrac{b}{a}$, ne $\dfrac{b}{a}$. Pri $D < 0$ pa ni res, da enačba nima rešitev: v $\mathbb{R}$ jih nima, v $\mathbb{C}$ ima dve konjugirani.« -/
theorem napaka_vieta (a b c : ℝ) (ha : a ≠ 0) : (∀ x₁ x₂ : ℂ, (a : ℂ) * x₁ ^ 2 + b * x₁ + c = 0 → (a : ℂ) * x₂ ^ 2 + b * x₂ + c = 0 → x₁ ≠ x₂ →
      x₁ + x₂ = -b / a ∧ (b ≠ 0 → x₁ + x₂ ≠ b / a)) ∧ (discrim a b c < 0 → {x : ℝ | a * x ^ 2 + b * x + c = 0} = ∅ ∧
      ∃ z : ℂ, z.im ≠ 0 ∧ {w : ℂ | (a : ℂ) * w ^ 2 + b * w + c = 0} = {z, (starRingEnd ℂ) z}) := by
  have ha' : (a : ℂ) ≠ 0 := ofReal_ne_zero.2 ha
  refine ⟨fun x₁ x₂ h1 h2 h => ?_, fun hD => ⟨D_neg_prazna a b c hD, ?_⟩⟩
  · have e := (vieta_resitvi a b c x₁ x₂ ha' h1 h2 (Or.inl h)).1
    refine ⟨e, fun hb h' => ofReal_ne_zero.2 hb ?_⟩
    rw [e, div_left_inj₀ ha'] at h'
    linear_combination -h' / 2
  · obtain ⟨z, h, -, h'⟩ := konjugirani_par a b c ha hD
    exact ⟨z, h, h'⟩
/-- Predpostavke trditve `napaka_vieta` se dajo izpolniti (z² − 2z + 5, 1 ± 2i). -/
example := And.intro ((napaka_vieta 1 (-2) 5 one_ne_zero).1 (1 + 2 * I) (1 - 2 * I)
  (by push_cast; linear_combination 4 * I_sq) (by push_cast; linear_combination 4 * I_sq)
  (fun h => I_ne_zero (by linear_combination h / 4))) ((napaka_vieta 1 (-2) 5 one_ne_zero).2 (by norm_num [discrim]))

/-! ## Povzetek in ponovitev -/

/-- Povzetek, tabela: D > 0 natanko tedaj, ko ima enačba dve različni realni rešitvi.
trditev: MAT-SS-2/kvadratna-enacba#tabela-poz
besedilo: »| $> 0$ | dve različni realni |« -/
theorem tabela_poz (a b c : ℝ) (ha : a ≠ 0) : 0 < discrim a b c ↔ {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 2 := (stevilo_resitev a b c ha).1.symm
/-- Predpostavka trditve `tabela_poz` se da izpolniti. -/
example := tabela_poz 1 (-2) (-15) one_ne_zero
/-- Povzetek, tabela: D = 0 natanko tedaj, ko je ena realna rešitev; ta je dvojna: ax² + bx + c = a(x − r)².
trditev: MAT-SS-2/kvadratna-enacba#tabela-nic
besedilo: »| $= 0$ | ena dvojna realna |« -/
theorem tabela_nic (a b c : ℝ) (ha : a ≠ 0) : (discrim a b c = 0 ↔ {x : ℝ | a * x ^ 2 + b * x + c = 0}.ncard = 1) ∧
    (discrim a b c = 0 ↔ ∃ r : ℝ, ∀ x : ℝ, a * x ^ 2 + b * x + c = a * (x - r) ^ 2) := by
  refine ⟨(stevilo_resitev a b c ha).2.1.symm, fun h => ⟨-b / (2 * a), fun x => ?_⟩, fun ⟨r, h⟩ => ?_⟩
  · rw [discrim] at h; field_simp; linear_combination -h
  · have h0 := h 0; have h1 := h 1
    have hb : b = -2 * a * r := by linarith
    rw [discrim, hb]; linear_combination (-4 * a) * h0
/-- Predpostavka trditve `tabela_nic` se da izpolniti. -/
example := tabela_nic 1 (-6) 9 one_ne_zero
/-- Povzetek, tabela: D < 0 natanko tedaj, ko sta rešitvi z, z̄ z Im z ≠ 0.
trditev: MAT-SS-2/kvadratna-enacba#tabela-neg
besedilo: »| $< 0$ | dve konjugirano kompleksni |« -/
theorem tabela_neg (a b c : ℝ) (ha : a ≠ 0) : discrim a b c < 0 ↔
    ∃ z : ℂ, z.im ≠ 0 ∧ {w : ℂ | (a : ℂ) * w ^ 2 + b * w + c = 0} = {z, (starRingEnd ℂ) z} := by
  refine ⟨fun h => ?_, fun ⟨z, hz, h⟩ => ?_⟩
  · obtain ⟨z, h1, -, h2⟩ := konjugirani_par a b c ha h
    exact ⟨z, h1, h2⟩
  · by_contra hD
    have e : (((-b + √(discrim a b c)) / (2 * a) : ℝ) : ℂ) ∈ {w : ℂ | (a : ℂ) * w ^ 2 + b * w + c = 0} := by
      have := (obrazec a b c _ ha (not_lt.1 hD)).2 (Or.inl rfl)
      show (a : ℂ) * _ ^ 2 + b * _ + c = 0
      exact_mod_cast this
    rw [h] at e
    rcases e with e | e
    · exact hz (by rw [← e, ofReal_im])
    · have := congrArg Complex.im (Set.mem_singleton_iff.1 e)
      rw [ofReal_im, conj_im] at this
      exact hz (by linarith)
/-- Predpostavka trditve `tabela_neg` se da izpolniti. -/
example := tabela_neg 2 4 5 two_ne_zero
/-- Povzetek: nepopolni enačbi (c = 0 z izpostavljanjem, b = 0 s korenjenjem pri −c/a > 0); deljenje z x izgubi rešitev 0.
trditev: MAT-SS-2/kvadratna-enacba#nepopolni
besedilo: »**Nepopolne enačbe** rešuj z izpostavljanjem ($c = 0$) ali s korenjenjem ($b = 0$); ne deli z $x$.« -/
theorem nepopolni (a b c x : ℝ) (ha : a ≠ 0) : (a * x ^ 2 + b * x = 0 ↔ x = 0 ∨ x = -b / a) ∧
    (0 < -c / a → (a * x ^ 2 + c = 0 ↔ x = √(-c / a) ∨ x = -√(-c / a))) ∧ (b ≠ 0 → a * 0 + b ≠ 0) :=
  ⟨nepopolna_c0 a b x ha, fun h => (nepopolna_b0 a c x ha).trans (korenjenje _ x h), fun h => by simpa using h⟩
/-- Predpostavke trditve `nepopolni` se dajo izpolniti (a = 1, b = −5, c = −9). -/
example := And.intro ((nepopolni 1 (-5) (-9) 3 one_ne_zero).2.1 (by norm_num)) ((nepopolni 1 (-5) (-9) 3 one_ne_zero).2.2 (by norm_num))
/-- Povzetek: x² = k ⇔ (x − √k)(x + √k) = 0 ⇔ x = ±√k (k > 0).
trditev: MAT-SS-2/kvadratna-enacba#povzetek-x2-k
besedilo: »$x^2 = k$, $k > 0$, rešiš s korenjenjem ali z razcepom $(x - \sqrt{k})(x + \sqrt{k}) = 0$.« -/
theorem povzetek_x2_k (k x : ℝ) (hk : 0 < k) : (x ^ 2 = k ↔ (x - √k) * (x + √k) = 0) ∧ (x ^ 2 = k ↔ x = √k ∨ x = -√k) :=
  ⟨by rw [← razlika_kvadratov k x hk.le, sub_eq_zero], korenjenje k x hk⟩
/-- Predpostavka trditve `povzetek_x2_k` se da izpolniti (k = 5). -/
example := povzetek_x2_k 5 2 (by norm_num)
/-- Ponovitev, pazi: (−3)² = 9, brez oklepaja pa −3² = −9.
trditev: MAT-SS-2/kvadratna-enacba#oklepaj
besedilo: »Negativen $b$ vstavi v oklepaj: $(-3)^2 = 9$.« -/
theorem oklepaj : (-3 : ℝ) ^ 2 = 9 ∧ -(3 : ℝ) ^ 2 = -9 ∧ (-3 : ℝ) ^ 2 ≠ -(3 : ℝ) ^ 2 := by norm_num
/-- Ponovitev, pazi: x = 0 je vedno rešitev ax² + bx = 0, pri b ≠ 0 pa ni rešitev enačbe ax + b = 0, dobljene z deljenjem z x.
trditev: MAT-SS-2/kvadratna-enacba#ne-deli
besedilo: »Ne deli z $x$: izpostavi in ohrani rešitev $x = 0$.« -/
theorem ne_deli (a b : ℝ) (hb : b ≠ 0) : a * 0 ^ 2 + b * 0 = 0 ∧ a * 0 + b ≠ 0 ∧ ∀ x : ℝ, a * x ^ 2 + b * x = 0 ↔ x = 0 ∨ a * x + b = 0 := by
  refine ⟨by ring, by simpa using hb, fun x => ?_⟩
  rw [show a * x ^ 2 + b * x = x * (a * x + b) by ring, mul_eq_zero]
/-- Predpostavka trditve `ne_deli` se da izpolniti (x² − 5x). -/
example := ne_deli 1 (-5) (by norm_num)

/-! ## Za maturo -/

/-- Za maturo, naloga 1, korak 1: 2x − 6 = 2(x − 3), zato (x − 3)² = 2x − 6 ⇔ (x − 3)² − 2(x − 3) = 0.
trditev: MAT-SS-2/kvadratna-enacba#matura1-k1
besedilo: »Desno stran zapišemo kot $2x - 6 = 2(x - 3)$ in vse prenesemo na levo: $(x - 3)^2 - 2(x - 3) = 0$.« -/
theorem matura1_k1 (x : ℝ) : 2 * x - 6 = 2 * (x - 3) ∧ ((x - 3) ^ 2 = 2 * x - 6 ↔ (x - 3) ^ 2 - 2 * (x - 3) = 0) :=
  ⟨by ring, by constructor <;> intro h <;> linarith⟩
/-- Za maturo, naloga 1, korak 2: skupni faktor x − 3.
trditev: MAT-SS-2/kvadratna-enacba#matura1-k2
besedilo: »Izpostavimo skupni faktor $x - 3$: $(x - 3)(x - 3 - 2) = 0$, torej $(x - 3)(x - 5) = 0$.« -/
theorem matura1_k2 (x : ℝ) : ((x - 3) ^ 2 - 2 * (x - 3) = 0 ↔ (x - 3) * (x - 3 - 2) = 0) ∧
    ((x - 3) * (x - 3 - 2) = 0 ↔ (x - 3) * (x - 5) = 0) := ⟨by ring_nf, by ring_nf⟩
/-- Za maturo, naloga 1, korak 3: rešitvi sta 3 in 5; po deljenju z x − 3 ostane x − 3 = 2, ki ima le rešitev 5 (x = 3 izgubimo).
trditev: MAT-SS-2/kvadratna-enacba#matura1-k3
besedilo: »Produkt je enak $0$, ko je enak $0$ vsaj en faktor: $x_1 = 3$ ali $x_2 = 5$. Z $x - 3$ ne smemo deliti, ker bi izgubili rešitev $x = 3$.« -/
theorem matura1_k3 (x : ℝ) : ((x - 3) * (x - 5) = 0 ↔ x = 3 ∨ x = 5) ∧ (x - 3 = 2 ↔ x = 5) ∧ ((3 : ℝ) - 3) ^ 2 = 2 * 3 - 6 ∧ (3 : ℝ) - 3 ≠ 2 :=
  ⟨dva_faktorja x 3 5, by constructor <;> intro h <;> linarith, by norm_num, by norm_num⟩
/-- Za maturo, naloga 1: (x − 3)² = 2x − 6 ⇔ (x − 3)² − 2(x − 3) = 0 ⇔ (x − 3)(x − 3 − 2) = 0
⇔ (x − 3)(x − 5) = 0 ⇔ x ∈ {3, 5}; splošna oblika x² − 8x + 15 = 0.
trditev: MAT-SS-2/kvadratna-enacba#matura1
besedilo: »Odgovor: rešitvi sta $x_1 = 3$ in $x_2 = 5$.« -/
theorem matura1 (x : ℝ) : ((x - 3) ^ 2 = 2 * x - 6 ↔ x = 3 ∨ x = 5) ∧ ((x - 3) ^ 2 = 2 * x - 6 ↔ x ^ 2 - 8 * x + 15 = 0) := by
  exact ⟨by rw [(matura1_k1 x).2, (matura1_k2 x).1, (matura1_k2 x).2, (matura1_k3 x).1], by constructor <;> intro h <;> linarith⟩
/-- Za maturo, naloga 1, korak 4 (preverjanje): pri x = 3 sta obe strani 0, pri x = 5 obe 4.
trditev: MAT-SS-2/kvadratna-enacba#matura1-preverjanje
besedilo: »Preverjanje: za $x = 3$ sta obe strani enaki $0$, za $x = 5$ pa obe enaki $4$.« -/
theorem matura1_preverjanje : ((3 : ℝ) - 3) ^ 2 = 0 ∧ 2 * (3 : ℝ) - 6 = 0 ∧ ((5 : ℝ) - 3) ^ 2 = 4 ∧ 2 * (5 : ℝ) - 6 = 4 := by norm_num
/-- Za maturo, naloga 2 a): diskriminanta enačbe x² − 6x + c = 0.
trditev: MAT-SS-2/kvadratna-enacba#matura2-d
besedilo: »a) Diskriminanta je $D = (-6)^2 - 4 \cdot 1 \cdot c = 36 - 4c$.« -/
theorem matura2_D (c : ℝ) : discrim 1 (-6) c = (-6) ^ 2 - 4 * 1 * c ∧ (-6 : ℝ) ^ 2 - 4 * 1 * c = 36 - 4 * c := ⟨rfl, by norm_num⟩
/-- Za maturo, naloga 2 a): D = (−6)² − 4·1·c = 36 − 4c; dve različni realni rešitvi ⇔ 36 − 4c > 0 ⇔ c < 9.
trditev: MAT-SS-2/kvadratna-enacba#matura2a
besedilo: »a) Dve različni realni rešitvi sta pri $D > 0$: iz $36 - 4c > 0$ sledi $c < 9$.« -/
theorem matura2a (c : ℝ) : (-6 : ℝ) ^ 2 - 4 * 1 * c = 36 - 4 * c ∧
    ((∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧ x₁ ^ 2 - 6 * x₁ + c = 0 ∧ x₂ ^ 2 - 6 * x₂ + c = 0) ↔ c < 9) := by
  refine ⟨by norm_num, ?_⟩
  have key := dve_realni_iff 1 (-6) c one_ne_zero
  have e : ∀ x : ℝ, 1 * x ^ 2 + -6 * x + c = x ^ 2 - 6 * x + c := fun x => by ring
  simp only [e] at key
  rw [key]
  constructor <;> intro h <;> linarith
/-- Za maturo, naloga 2 b), korak 3: če sta 2 in x₂ ≠ 2 rešitvi x² − 6x + c = 0, je 2 + x₂ = 6 in x₂ = 6 − 2 = 4.
trditev: MAT-SS-2/kvadratna-enacba#matura2b-druga
besedilo: »b) Po Vietu je $x_1 + x_2 = 6$, zato $x_2 = 6 - 2 = 4$.« -/
theorem matura2b_druga (c x₂ : ℝ) (h1 : (2 : ℝ) ^ 2 - 6 * 2 + c = 0) (h2 : x₂ ^ 2 - 6 * x₂ + c = 0) (h : 2 ≠ x₂) :
    2 + x₂ = 6 ∧ x₂ = 6 - 2 ∧ (6 : ℝ) - 2 = 4 := by
  have v := (vieta_realni 1 (-6) c 2 x₂ one_ne_zero (by linarith) (by linarith) (Or.inl h)).1
  exact ⟨by linarith, by linarith, by norm_num⟩
/-- Predpostavke trditve `matura2b_druga` se dajo izpolniti (c = 8, x₂ = 4). -/
example := matura2b_druga 8 4 (by norm_num) (by norm_num) (by norm_num)
/-- Za maturo, naloga 2 b): iz x₁ = 2 in Vieta x₂ = 6 − 2 = 4, c = 2·4 = 8; 2² − 6·2 + c = 0 ⇔ c = 8, in x² − 6x + 8 = 0 ⇔ x ∈ {2, 4}.
trditev: MAT-SS-2/kvadratna-enacba#matura2b
besedilo: »Po Vietu je $x_1 + x_2 = 6$, zato $x_2 = 6 - 2 = 4$. 4. b) Prav tako je $x_1 x_2 = c$, zato $c = 2 \cdot 4 = 8$. Preverjanje: $2^2 - 6 \cdot 2 + 8 = 0$.« -/
theorem matura2b (c x : ℝ) : ((6 : ℝ) - 2 = 4 ∧ (2 : ℝ) * 4 = 8) ∧ ((2 : ℝ) ^ 2 - 6 * 2 + c = 0 ↔ c = 8) ∧
    (x ^ 2 - 6 * x + 8 = 0 ↔ x = 2 ∨ x = 4) := by
  refine ⟨by norm_num, by constructor <;> intro h <;> linarith, ?_⟩
  rw [enacba_iff (P := (x - 2) * (x - 4)) (by ring), dva_faktorja]
/-- Za maturo, naloga 2 b): če je 2 rešitev x² − 6x + c = 0, je c = 8 in druga rešitev 4 (enolično).
trditev: MAT-SS-2/kvadratna-enacba#matura2b-enolicnost
besedilo: »b) Prav tako je $x_1 x_2 = c$, zato $c = 2 \cdot 4 = 8$. Preverjanje: $2^2 - 6 \cdot 2 + 8 = 0$.« -/
theorem matura2b_enolicnost (c : ℝ) (h : (2 : ℝ) ^ 2 - 6 * 2 + c = 0) : c = 8 ∧ ∀ x : ℝ, x ^ 2 - 6 * x + c = 0 ↔ x = 2 ∨ x = 4 := by
  have hc : c = 8 := by linarith
  subst hc
  exact ⟨rfl, fun x => (matura2b 8 x).2.2⟩
/-- Predpostavka `matura2b_enolicnost` se da izpolniti (c = 8). -/
example := matura2b_enolicnost 8 (by norm_num)
/-- Za maturo, naloga 2 c): pri c = 13 je D = 36 − 52 = −16 < 0, √(−D) = 4, rešitvi (6 ± 4i)/2 = 3 ± 2i; z² − 6z + 13 = 0 ⇔ z = 3 ± 2i.
trditev: MAT-SS-2/kvadratna-enacba#matura2c
besedilo: »c) $D = 36 - 52 = -16 < 0$, zato realnih rešitev ni; $\sqrt{-D} = 4$. 6. c) $x_{1,2} = \dfrac{6 \pm 4i}{2} = 3 \pm 2i$.« -/
theorem matura2c (z : ℂ) : ((36 : ℝ) - 52 = -16 ∧ (-16 : ℝ) < 0 ∧ √(-(-16)) = 4) ∧ ((6 + 4 * I) / 2 = 3 + 2 * I ∧ (6 - 4 * I) / 2 = 3 - 2 * I) ∧
    (z ^ 2 - 6 * z + 13 = 0 ↔ z = 3 + 2 * I ∨ z = 3 - 2 * I) := by
  refine ⟨⟨by norm_num, by norm_num, ?_⟩, ⟨by ring, by ring⟩, ?_⟩
  · rw [show (-(-16) : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [enacba_iff (P := (z - (3 + 2 * I)) * (z - (3 - 2 * I))) (by linear_combination 4 * I_sq), dva_faktorja]
/-- Za maturo, naloga 2 c), korak 5: pri c = 13 je D = 36 − 52 = −16 < 0, realnih rešitev ni, √(−D) = 4.
trditev: MAT-SS-2/kvadratna-enacba#matura2c-d
besedilo: »c) $D = 36 - 52 = -16 < 0$, zato realnih rešitev ni; $\sqrt{-D} = 4$.« -/
theorem matura2c_D : (discrim (1 : ℝ) (-6) 13 = 36 - 52 ∧ (36 : ℝ) - 52 = -16 ∧ (-16 : ℝ) < 0) ∧
    (∀ x : ℝ, x ^ 2 - 6 * x + 13 ≠ 0) ∧ √(-discrim (1 : ℝ) (-6) 13) = 4 := by
  refine ⟨by norm_num [discrim], fun x h => by nlinarith [sq_nonneg (x - 3)], ?_⟩
  rw [show -discrim (1 : ℝ) (-6) 13 = 4 ^ 2 by norm_num [discrim], Real.sqrt_sq (by norm_num)]
/-- Za maturo, naloga 2 c), korak 6: rešitvi x² − 6x + 13 = 0 v ℂ sta (6 ± 4i)/2 = 3 ± 2i.
trditev: MAT-SS-2/kvadratna-enacba#matura2c-resitvi
besedilo: »c) $x_{1,2} = \dfrac{6 \pm 4i}{2} = 3 \pm 2i$.« -/
theorem matura2c_resitvi : {z : ℂ | z ^ 2 - 6 * z + 13 = 0} = {(6 + 4 * I) / 2, (6 - 4 * I) / 2} ∧
    (6 + 4 * I) / 2 = 3 + 2 * I ∧ (6 - 4 * I) / 2 = 3 - 2 * I := by
  have e1 : (6 + 4 * I) / 2 = 3 + 2 * I := by ring
  have e2 : (6 - 4 * I) / 2 = 3 - 2 * I := by ring
  refine ⟨?_, e1, e2⟩
  rw [e1, e2]; exact Set.ext fun z => (matura2c z).2.2
/-- Za maturo, naloga 2 c) (preverjanje, `RACUN`): vsota (3 + 2i) + (3 − 2i) = 6 = −(−6)/1, produkt
(3 + 2i)(3 − 2i) = 9 + 4 = 13 = 13/1; obe števili rešita enačbo.
trditev: MAT-SS-2/kvadratna-enacba#matura2c-vieta
besedilo: »c) Vsota: $(3 + 2i) + (3 - 2i) = 6 = -\dfrac{-6}{1}$. Produkt: $(3 + 2i)(3 - 2i) = 9 + 4 = 13 = \dfrac{13}{1}$.« -/
theorem matura2c_vieta : ((3 + 2 * I) + (3 - 2 * I) = 6 ∧ (6 : ℂ) = -(-6) / 1) ∧
    ((3 + 2 * I) * (3 - 2 * I) = 9 + 4 ∧ (9 : ℂ) + 4 = 13 ∧ (13 : ℂ) = 13 / 1) ∧
    (3 + 2 * I) ^ 2 - 6 * (3 + 2 * I) + 13 = 0 ∧ (3 - 2 * I) ^ 2 - 6 * (3 - 2 * I) + 13 = 0 := by
  refine ⟨⟨by ring, by norm_num⟩, ⟨by linear_combination (-4) * I_sq, by norm_num, by norm_num⟩,
    by linear_combination 4 * I_sq, by linear_combination 4 * I_sq⟩
/-- Za maturo, naloga 2, odgovori: a) dve različni realni rešitvi ⇔ c < 9; b) če je 2 rešitev, je c = 8, druga pa 4; c) 3 ± 2i.
trditev: MAT-SS-2/kvadratna-enacba#matura2-odgovor
besedilo: »Odgovor: a) $c < 9$; b) $x_2 = 4$, $c = 8$; c) $x_{1,2} = 3 \pm 2i$.« -/
theorem matura2_odgovor (c : ℝ) : ((∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧ x₁ ^ 2 - 6 * x₁ + c = 0 ∧ x₂ ^ 2 - 6 * x₂ + c = 0) ↔ c < 9) ∧
    ((2 : ℝ) ^ 2 - 6 * 2 + c = 0 → c = 8 ∧ ∀ x : ℝ, x ^ 2 - 6 * x + c = 0 ↔ x = 2 ∨ x = 4) ∧
    ∀ z : ℂ, z ^ 2 - 6 * z + 13 = 0 ↔ z = 3 + 2 * I ∨ z = 3 - 2 * I :=
  ⟨(matura2a c).2, matura2b_enolicnost c, fun z => (matura2c z).2.2⟩
/-- Predpostavka trditve `matura2_odgovor` se da izpolniti (c = 8). -/
example := (matura2_odgovor 8).2.1 (by norm_num)
/-- Za maturo, naloga 3 a), korak 1: rob širine x na obeh straneh da meri 40 + 2x in 30 + 2x.
trditev: MAT-SS-2/kvadratna-enacba#matura3a-k1
besedilo: »a) Zunanji meri sta $40 + 2x$ in $30 + 2x$, zato je ploščina celotnega pravokotnika $(40 + 2x)(30 + 2x) = 4x^2 + 140x + 1200$.« -/
theorem matura3a_k1 (x : ℝ) : x + 40 + x = 40 + 2 * x ∧ x + 30 + x = 30 + 2 * x ∧ (x + 40 + x) * (x + 30 + x) = (40 + 2 * x) * (30 + 2 * x) ∧
    (40 + 2 * x) * (30 + 2 * x) = 4 * x ^ 2 + 140 * x + 1200 := ⟨by ring, by ring, by ring, by ring⟩
/-- Za maturo, naloga 3 a), korak 2: P(x) je ploščina zunanjega pravokotnika brez slike 40 × 30.
trditev: MAT-SS-2/kvadratna-enacba#matura3a-k2
besedilo: »a) Odštejemo ploščino slike $1200\,\text{cm}^2$: $P(x) = 4x^2 + 140x$.« -/
theorem matura3a_k2 (x : ℝ) : (40 : ℝ) * 30 = 1200 ∧ (40 + 2 * x) * (30 + 2 * x) - 40 * 30 = 4 * x ^ 2 + 140 * x := ⟨by norm_num, by ring⟩
/-- Za maturo, naloga 3 b), korak 3.
trditev: MAT-SS-2/kvadratna-enacba#matura3b-k3
besedilo: »b) Enačba $4x^2 + 140x = 1200$ po deljenju s $4$: $x^2 + 35x - 300 = 0$.« -/
theorem matura3b_k3 (x : ℝ) : (4 * x ^ 2 + 140 * x = 1200 ↔ (4 * x ^ 2 + 140 * x) / 4 = 1200 / 4) ∧
    (4 * x ^ 2 + 140 * x = 1200 ↔ x ^ 2 + 35 * x - 300 = 0) := by constructor <;> constructor <;> intro h <;> linarith
/-- Za maturo, naloga 3 a): (40 + 2x)(30 + 2x) = 4x² + 140x + 1200, ploščina paspartuja P(x) = 4x² + 140x.
trditev: MAT-SS-2/kvadratna-enacba#matura3a
besedilo: »zato je ploščina celotnega pravokotnika $(40 + 2x)(30 + 2x) = 4x^2 + 140x + 1200$. 2. a) Odštejemo ploščino slike $1200\,\text{cm}^2$: $P(x) = 4x^2 + 140x$.« -/
theorem matura3a (x : ℝ) : (40 + 2 * x) * (30 + 2 * x) = 4 * x ^ 2 + 140 * x + 1200 ∧
    (40 + 2 * x) * (30 + 2 * x) - 1200 = 4 * x ^ 2 + 140 * x := ⟨by ring, by ring⟩
/-- Za maturo, naloga 3 b): 4x² + 140x = 1200 ⇔ x² + 35x − 300 = 0; D = 35² + 4·300 = 2425, x = (−35 ± √2425)/2 = −35/2 ± 5√97/2.
trditev: MAT-SS-2/kvadratna-enacba#matura3b
besedilo: »b) Enačba $4x^2 + 140x = 1200$ po deljenju s $4$: $x^2 + 35x - 300 = 0$. 4. b) $D = 35^2 + 4 \cdot 300 = 2425$, $x_{1,2} = \dfrac{-35 \pm \sqrt{2425}}{2}$« -/
theorem matura3b (x : ℝ) : (4 * x ^ 2 + 140 * x = 1200 ↔ x ^ 2 + 35 * x - 300 = 0) ∧ ((35 : ℝ) ^ 2 + 4 * 300 = 2425) ∧
    (x ^ 2 + 35 * x - 300 = 0 ↔ x = (-35 + √2425) / 2 ∨ x = (-35 - √2425) / 2) ∧ √2425 = 5 * √97 := by
  have hs : √2425 ^ 2 = 2425 := Real.sq_sqrt (by norm_num)
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, ?_, ?_⟩
  · rw [enacba_iff (P := (x - (-35 + √2425) / 2) * (x - (-35 - √2425) / 2)) (by linear_combination (1 / 4) * hs), dva_faktorja]
  · calc √2425 = √(5 ^ 2 * 97) := by norm_num
      _ = 5 * √97 := by rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
/-- Za maturo, naloga 3 b): x₁ = (−35 + √2425)/2 ≈ 7,1221, x₂ ≈ −42,1221; ustreza le pozitivna, x₁ ≈ 7,1 cm.
trditev: MAT-SS-2/kvadratna-enacba#matura3b-priblizki
besedilo: »torej $x_1 \approx 7{,}1221$ in $x_2 \approx -42{,}1221$. 5. b) Širina ne more biti negativna, zato ustreza le $x_1 \approx 7{,}1\,\text{cm}$.« -/
theorem matura3b_priblizki : |(-35 + √2425) / 2 - 7.1221| < 0.00005 ∧ |(-35 - √2425) / 2 - (-42.1221)| < 0.00005 ∧ (-35 - √2425) / 2 < 0 ∧
    0 < (-35 + √2425) / 2 ∧ |(-35 + √2425) / 2 - 7.1| < 0.05 := by
  have h1 : (49.24428 : ℝ) < √2425 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √2425 < 49.2443 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨?_, ?_, by linarith, by linarith, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Za maturo, naloga 3 b), korak 4: D = 2425, rešitvi (−35 ± √2425)/2 in njuna približka.
trditev: MAT-SS-2/kvadratna-enacba#matura3b-k4
besedilo: »b) $D = 35^2 + 4 \cdot 300 = 2425$, $x_{1,2} = \dfrac{-35 \pm \sqrt{2425}}{2}$, torej $x_1 \approx 7{,}1221$ in $x_2 \approx -42{,}1221$.« -/
theorem matura3b_k4 : (discrim (1 : ℝ) 35 (-300) = 35 ^ 2 + 4 * 300 ∧ (35 : ℝ) ^ 2 + 4 * 300 = 2425) ∧
    {x : ℝ | x ^ 2 + 35 * x - 300 = 0} = {(-35 + √2425) / 2, (-35 - √2425) / 2} ∧
    |(-35 + √2425) / 2 - 7.1221| < 0.00005 ∧ |(-35 - √2425) / 2 - (-42.1221)| < 0.00005 :=
  ⟨by norm_num [discrim], Set.ext fun x => (matura3b x).2.2.1, matura3b_priblizki.1, matura3b_priblizki.2.1⟩
/-- Za maturo, naloga 3 c): teme pri x = −140/(2·4) = −17,5; P(x) = 4x² + 140x na [0, ∞) strogo
narašča in za vsak S > 0 je natanko en x > 0 s P(x) = S.
trditev: MAT-SS-2/kvadratna-enacba#matura3c
besedilo: »Ker je $P(0) = 0$ in $P$ na $[0, \infty)$ narašča čez vse meje, zavzame vsako pozitivno vrednost $S$ pri natanko enem $x > 0$.« -/
theorem matura3c : -(140 : ℝ) / (2 * 4) = -17.5 ∧ StrictMonoOn (fun x : ℝ => 4 * x ^ 2 + 140 * x) (Set.Ici 0) ∧
    ∀ S : ℝ, 0 < S → ∃! x : ℝ, 0 < x ∧ 4 * x ^ 2 + 140 * x = S := by
  refine ⟨by norm_num, fun x hx y hy hxy => ?_, fun S hS => ?_⟩
  · simp only [Set.mem_Ici] at hx hy
    show 4 * x ^ 2 + 140 * x < 4 * y ^ 2 + 140 * y
    nlinarith [mul_pos (sub_pos.2 hxy) (by linarith : (0 : ℝ) < 4 * (x + y) + 140)]
  · have hs : √(19600 + 16 * S) ^ 2 = 19600 + 16 * S := Real.sq_sqrt (by linarith)
    have h140 : (140 : ℝ) < √(19600 + 16 * S) := Real.lt_sqrt_of_sq_lt (by linarith)
    refine ⟨(-140 + √(19600 + 16 * S)) / 8, ⟨by linarith, by linear_combination (1 / 16) * hs⟩, fun y ⟨hy, hyS⟩ => ?_⟩
    have e : (y - (-140 + √(19600 + 16 * S)) / 8) *
        (4 * (y + (-140 + √(19600 + 16 * S)) / 8) + 140) = 0 := by
      linear_combination hyS - (1 / 16) * hs
    rcases mul_eq_zero.mp e with h | h
    · linarith
    · linarith
/-- Za maturo, naloga 3 c), korak 6: teme pri x = −17,5 (najmanjša vrednost), P strogo narašča na [−17,5; ∞), zato tudi na [0, ∞).
trditev: MAT-SS-2/kvadratna-enacba#matura3c-narasca
besedilo: »c) Graf funkcije $P$ je parabola, odprta navzgor ($4 > 0$), s temenom pri $x = -\dfrac{140}{2 \cdot 4} = -17{,}5$. Desno od temena funkcija narašča, zato narašča na vsem intervalu $[0, \infty)$.« -/
theorem matura3c_narasca : (0 : ℝ) < 4 ∧ -(140 : ℝ) / (2 * 4) = -17.5 ∧ (∀ x : ℝ, 4 * (-17.5 : ℝ) ^ 2 + 140 * (-17.5) ≤ 4 * x ^ 2 + 140 * x) ∧
    StrictMonoOn (fun x : ℝ => 4 * x ^ 2 + 140 * x) (Set.Ici (-17.5)) ∧ StrictMonoOn (fun x : ℝ => 4 * x ^ 2 + 140 * x) (Set.Ici 0) := by
  refine ⟨by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x + 17.5)], fun x hx y _ h => ?_, matura3c.2.1⟩
  have hx' : (-17.5 : ℝ) ≤ x := hx
  show 4 * x ^ 2 + 140 * x < 4 * y ^ 2 + 140 * y
  nlinarith [mul_pos (sub_pos.2 h) (by linarith : (0 : ℝ) < 4 * (x + y) + 140)]
/-- Predpostavka trditve `matura3c` se da izpolniti (S = 1). -/
example := matura3c.2.2 1 one_pos
/-- Za maturo, naloga 3 c) (Vieta): rešitvi 4x² + 140x − S = 0 imata produkt −S/4 < 0, zato je natanko ena pozitivna (in druga negativna).
trditev: MAT-SS-2/kvadratna-enacba#produkt-negativen
besedilo: »zato je natanko ena pozitivna.)« -/
theorem produkt_negativen (r₁ r₂ : ℝ) (h : r₁ * r₂ < 0) : (0 < r₁ ∧ r₂ < 0) ∨ (r₁ < 0 ∧ 0 < r₂) := by
  rcases lt_trichotomy r₁ 0 with h1 | h1 | h1
  · right; exact ⟨h1, by nlinarith⟩
  · subst h1; simp at h
  · left; exact ⟨h1, by nlinarith⟩
/-- Predpostavka `produkt_negativen` se da izpolniti (r₁ = 1, r₂ = −1). -/
example := produkt_negativen 1 (-1) (by norm_num)
/-- Za maturo, naloga 3 c) (Vieta): če sta r₁, r₂ rešitvi 4x² + 140x − S = 0
(4x² + 140x − S = 4(x − r₁)(x − r₂)), je njun produkt r₁r₂ = −S/4 < 0 za S > 0.
trditev: MAT-SS-2/kvadratna-enacba#matura3c-vieta
besedilo: »rešitvi enačbe $4x^2 + 140x - S = 0$ imata produkt $-\dfrac{S}{4} < 0$,« -/
theorem matura3c_vieta (S r₁ r₂ : ℝ) (hS : 0 < S) (h : ∀ x : ℝ, 4 * x ^ 2 + 140 * x - S = 4 * (x - r₁) * (x - r₂)) :
    r₁ * r₂ = -S / 4 ∧ r₁ * r₂ < 0 := by
  have h0 := h 0
  have e : r₁ * r₂ = -S / 4 := by linarith
  exact ⟨e, by rw [e]; linarith⟩
/-- Predpostavki `matura3c_vieta` se dasta izpolniti (S = 800, r₁ = 5, r₂ = −40). -/
example := matura3c_vieta 800 5 (-40) (by norm_num) (fun x => by ring)
/-- Za maturo, naloga 3 d): (60 + 2x)(20 + 2x) − 1200 = 4x² + 160x; 4x² + 160x = 1200 ⇔ x² + 40x − 300 = 0;
D = 1600 + 1200 = 2800; pozitivna rešitev (−40 + √2800)/2 = −20 + 10√7 ≈ 6,4575 ≈ 6,5 cm, negativna (−40 − √2800)/2 = −20 − 10√7.
trditev: MAT-SS-2/kvadratna-enacba#matura3d
besedilo: »d) Ploščina paspartuja je zdaj $(60 + 2x)(20 + 2x) - 1200 = 4x^2 + 160x$. Enačba $4x^2 + 160x = 1200$ da $x^2 + 40x - 300 = 0$. 9. d) $D = 1600 + 1200 = 2800$, pozitivna rešitev je $x = \dfrac{-40 + \sqrt{2800}}{2} \approx 6{,}4575$, torej $x \approx 6{,}5\,\text{cm}$.« -/
theorem matura3d (x : ℝ) : (60 + 2 * x) * (20 + 2 * x) - 1200 = 4 * x ^ 2 + 160 * x ∧
    (4 * x ^ 2 + 160 * x = 1200 ↔ x ^ 2 + 40 * x - 300 = 0) ∧ ((40 : ℝ) ^ 2 + 4 * 300 = 1600 + 1200 ∧ (1600 : ℝ) + 1200 = 2800) ∧
    (x ^ 2 + 40 * x - 300 = 0 ↔ x = (-40 + √2800) / 2 ∨ x = (-40 - √2800) / 2) ∧ (-40 + √2800) / 2 = -20 + 10 * √7 ∧
    (-40 - √2800) / 2 = -20 - 10 * √7 ∧ |(-40 + √2800) / 2 - 6.4575| < 0.00005 ∧ |(-40 + √2800) / 2 - 6.5| < 0.05 := by
  have hs : √2800 ^ 2 = 2800 := Real.sq_sqrt (by norm_num)
  have h1 : (52.915 : ℝ) < √2800 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √2800 < 52.9151 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h7 : √2800 = 20 * √7 := by
    calc √2800 = √(20 ^ 2 * 7) := by norm_num
      _ = 20 * √7 := by rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  refine ⟨by ring, by constructor <;> intro h <;> linarith, by norm_num, ?_, by rw [h7]; ring, by rw [h7]; ring, ?_, ?_⟩
  · rw [enacba_iff (P := (x - (-40 + √2800) / 2) * (x - (-40 - √2800) / 2)) (by linear_combination (1 / 4) * hs), dva_faktorja]
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Za maturo, naloga 3 d), korak 8.
trditev: MAT-SS-2/kvadratna-enacba#matura3d-k8
besedilo: »d) Ploščina paspartuja je zdaj $(60 + 2x)(20 + 2x) - 1200 = 4x^2 + 160x$. Enačba $4x^2 + 160x = 1200$ da $x^2 + 40x - 300 = 0$.« -/
theorem matura3d_k8 (x : ℝ) : (60 + 2 * x) * (20 + 2 * x) - 1200 = 4 * x ^ 2 + 160 * x ∧
    (4 * x ^ 2 + 160 * x = 1200 ↔ x ^ 2 + 40 * x - 300 = 0) := ⟨(matura3d x).1, (matura3d x).2.1⟩
/-- Za maturo, naloga 3 d), korak 9: D = 2800, edina pozitivna rešitev je (−40 + √2800)/2.
trditev: MAT-SS-2/kvadratna-enacba#matura3d-k9
besedilo: »d) $D = 1600 + 1200 = 2800$, pozitivna rešitev je $x = \dfrac{-40 + \sqrt{2800}}{2} \approx 6{,}4575$, torej $x \approx 6{,}5\,\text{cm}$.« -/
theorem matura3d_k9 : (discrim (1 : ℝ) 40 (-300) = 1600 + 1200 ∧ (1600 : ℝ) + 1200 = 2800) ∧
    (∀ x : ℝ, 0 < x → (x ^ 2 + 40 * x - 300 = 0 ↔ x = (-40 + √2800) / 2)) ∧ 0 < (-40 + √2800) / 2 ∧
    |(-40 + √2800) / 2 - 6.4575| < 0.00005 ∧ |(-40 + √2800) / 2 - 6.5| < 0.05 := by
  obtain ⟨-, -, -, -, -, -, h, h'⟩ := matura3d 0
  have hp : 0 < (-40 + √2800) / 2 := by linarith [(abs_lt.1 h).1]
  refine ⟨by norm_num [discrim], fun x hx => ?_, hp, h, h'⟩
  rw [(matura3d x).2.2.2.1]
  exact or_iff_left (fun e => by linarith [Real.sqrt_nonneg 2800])
/-- Predpostavka trditve `matura3d_k9` se da izpolniti (x = 6). -/
example := matura3d_k9.2.1 6 (by norm_num)
/-- Za maturo, naloga 3 d): sliki imata enako ploščino (40·30 = 60·20 = 1200), linearni člen je obseg
krat x (2(40 + 30) = 140, 2(60 + 20) = 160); pri vsakem x > 0 je ploščina drugega paspartuja večja, zato
je njegova pozitivna rešitev manjša: (−40 + √2800)/2 < (−35 + √2425)/2.
trditev: MAT-SS-2/kvadratna-enacba#matura3d-ozji
besedilo: »Linearni člen ploščine paspartuja je obseg slike krat $x$: $140x$ pri prvi in $160x$ pri drugi sliki. Podolgovata slika ima pri enaki ploščini večji obseg, zato da vsak centimeter širine več kartona in zadošča ožji paspartu.« -/
theorem matura3d_ozji : (40 : ℝ) * 30 = 1200 ∧ (60 : ℝ) * 20 = 1200 ∧ 2 * ((40 : ℝ) + 30) = 140 ∧
    2 * ((60 : ℝ) + 20) = 160 ∧ (∀ x : ℝ, 0 < x → 4 * x ^ 2 + 140 * x < 4 * x ^ 2 + 160 * x) ∧ (-40 + √2800) / 2 < (-35 + √2425) / 2 := by
  have h1 : (49.24428 : ℝ) < √2425 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √2800 < 52.9151 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x hx => by linarith, by linarith⟩
/-- Predpostavka trditve `matura3d_ozji` se da izpolniti (x = 1). -/
example := matura3d_ozji.2.2.2.2.1 1 one_pos

/-! ## Ustna vprašanja in Preveri se -/

/-- Ustno vprašanje 2: dokaz Vietovih formul v ℂ za poljuben s z s² = D (s = √D, i√(−D) ali 0 pri dvojni rešitvi).
trditev: MAT-SS-2/kvadratna-enacba#vieta-dokaz
besedilo: »Rešitvi sta $\frac{-b + \sqrt{D}}{2a}$ in $\frac{-b - \sqrt{D}}{2a}$, zato se pri seštevanju korena odštejeta in vsota je $\frac{-2b}{2a} = -\frac{b}{a}$. Pri množenju uporabimo razliko kvadratov in dobimo $\frac{b^2 - D}{4a^2} = \frac{4ac}{4a^2} = \frac{c}{a}$« -/
theorem vieta_dokaz (a b c s : ℂ) (ha : a ≠ 0) (hs : s ^ 2 = discrim a b c) :
    {x : ℂ | a * x ^ 2 + b * x + c = 0} = {(-b + s) / (2 * a), (-b - s) / (2 * a)} ∧
    ((-b + s) / (2 * a) + (-b - s) / (2 * a) = -2 * b / (2 * a) ∧ -2 * b / (2 * a) = -b / a) ∧
    (-b + s) / (2 * a) * ((-b - s) / (2 * a)) = (b ^ 2 - discrim a b c) / (4 * a ^ 2) ∧
    (b ^ 2 - discrim a b c) / (4 * a ^ 2) = 4 * a * c / (4 * a ^ 2) ∧ 4 * a * c / (4 * a ^ 2) = c / a := by
  refine ⟨obrazec_obseg a b c s ha hs.symm, ⟨by ring, by field_simp⟩, ?_, by rw [discrim]; ring_nf, by field_simp⟩
  rw [← hs]; field_simp; ring
/-- Predpostavke trditve `vieta_dokaz` se dajo izpolniti (z² + 4, s = 4i). -/
example := vieta_dokaz 1 0 4 (4 * I) one_ne_zero (by rw [discrim]; linear_combination 16 * I_sq)
/-- Bolj natančno, vsota: pri seštevanju se s (kvadratni koren iz D) odšteje.
trditev: MAT-SS-2/kvadratna-enacba#vieta-vsota
besedilo: »Seštejemo rešitvi iz obrazca: korena se odštejeta, $x_1 + x_2 = \dfrac{-2b}{2a} = -\dfrac{b}{a}$« -/
theorem vieta_vsota (a b s : ℂ) (ha : a ≠ 0) : (-b + s) / (2 * a) + (-b - s) / (2 * a) = -2 * b / (2 * a) ∧ -2 * b / (2 * a) = -b / a :=
  ⟨by ring, by field_simp⟩
/-- Predpostavka trditve `vieta_vsota` se da izpolniti. -/
example := vieta_vsota 1 2 (4 * I) one_ne_zero
/-- Bolj natančno, produkt (D = b² − 4ac, s² = D).
trditev: MAT-SS-2/kvadratna-enacba#vieta-produkt
besedilo: »$$x_1 x_2 = \frac{(-b)^2 - D}{4a^2} = \frac{b^2 - b^2 + 4ac}{4a^2} = \frac{c}{a}.$$« -/
theorem vieta_produkt (a b c s : ℂ) (ha : a ≠ 0) (hs : s ^ 2 = discrim a b c) :
    (-b + s) / (2 * a) * ((-b - s) / (2 * a)) = ((-b) ^ 2 - discrim a b c) / (4 * a ^ 2) ∧
    ((-b) ^ 2 - discrim a b c) / (4 * a ^ 2) = (b ^ 2 - b ^ 2 + 4 * a * c) / (4 * a ^ 2) ∧ (b ^ 2 - b ^ 2 + 4 * a * c) / (4 * a ^ 2) = c / a := by
  refine ⟨?_, by rw [discrim]; ring_nf, by field_simp; ring⟩
  rw [← hs]; field_simp; ring
/-- Predpostavke trditve `vieta_produkt` se dajo izpolniti (z² + 4, s = 4i). -/
example := vieta_produkt 1 0 4 (4 * I) one_ne_zero (by rw [discrim]; linear_combination 16 * I_sq)
/-- Preveri se 1, D < 0: parabola leži v celoti na eni strani osi x (predznak a), v ℂ pa sta dve rešitvi, z in z̄.
trditev: MAT-SS-2/kvadratna-enacba#preveri1-neg
besedilo: »Pri $D < 0$ parabola osi sploh ne doseže. Poleg tega ima enačba takrat v $\mathbb{C}$ dve rešitvi.« -/
theorem preveri1_neg (a b c : ℝ) (ha : a ≠ 0) (hD : discrim a b c < 0) : (∀ x : ℝ, 0 < a * (a * x ^ 2 + b * x + c)) ∧
    ∃ z : ℂ, z.im ≠ 0 ∧ {w : ℂ | (a : ℂ) * w ^ 2 + b * w + c = 0} = {z, (starRingEnd ℂ) z} := by
  refine ⟨fun x => ?_, (tabela_neg a b c ha).1 hD⟩
  rw [discrim] at hD; nlinarith [sq_nonneg (2 * a * x + b)]
/-- Predpostavki trditve `preveri1_neg` se dasta izpolniti (2x² + 4x + 5). -/
example := preveri1_neg 2 4 5 two_ne_zero (by norm_num [discrim])
/-- Preveri se 1: skupna točka z osjo x je ena sama natanko pri D = 0, in takrat je to teme, x = −b/(2a) (dvojna rešitev).
trditev: MAT-SS-2/kvadratna-enacba#preveri1-dotik
besedilo: »Dotikališče je teme na osi $x$: $x_1 = x_2 = -\dfrac{b}{2a}$. To se zgodi natanko pri $D = 0$.« -/
theorem preveri1_dotik (a b c : ℝ) (ha : a ≠ 0) : ((∃! x : ℝ, a * x ^ 2 + b * x + c = 0) ↔ discrim a b c = 0) ∧
    (discrim a b c = 0 → ∀ x : ℝ, a * x ^ 2 + b * x + c = a * (x - -b / (2 * a)) ^ 2) := by
  refine ⟨ena_resitev_iff a b c ha, fun h x => ?_⟩
  rw [discrim] at h; field_simp; linear_combination -h
/-- Predpostavki trditve `preveri1_dotik` se dasta izpolniti (x² − 6x + 9). -/
example := (preveri1_dotik 1 (-6) 9 one_ne_zero).2 (by norm_num [discrim])
/-- Preveri se 2: pri b = −7 je −b = 7, ne −7; z −7 dobimo približno −0,5 in −6,5, kar nista približka rešitev x² − 7x + 3 = 0.
trditev: MAT-SS-2/kvadratna-enacba#preveri2-minus-b
besedilo: »V obrazcu je $-b$: pri $b = -7$ je $-b = 7$, ne $-7$.« -/
theorem preveri2_minus_b : -(-7 : ℝ) = 7 ∧ -(-7 : ℝ) ≠ -7 ∧ ((-7 : ℝ) + 6) / 2 = -0.5 ∧ ((-7 : ℝ) - 6) / 2 = -6.5 ∧
    ∀ x : ℝ, x ^ 2 - 7 * x + 3 = 0 → 0 < x := by exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x h => by nlinarith [sq_nonneg x]⟩
/-- Predpostavka trditve `preveri2_minus_b` se da izpolniti (x = (7 + √37)/2). -/
example := preveri2_minus_b.2.2.2.2 ((7 + √37) / 2) (by linear_combination (1 / 4) * Real.sq_sqrt (show (0 : ℝ) ≤ 37 by norm_num))
/-- Ustno vprašanje 3: x² + 4 = 0 ima D = 0² − 4·1·4 = −16 < 0, realne rešitve ni (kvadrat ni
negativen), v ℂ sta rešitvi ±2i, saj je (2i)² = −4 (`RACUN`: (±2i)² + 4 = 0).
trditev: MAT-SS-2/kvadratna-enacba#ustno3
besedilo: »Primer je enačba $x^2 + 4 = 0$ z diskriminanto $D = -16 < 0$. Kvadrat realnega števila ni negativen, zato realne rešitve ni. V kompleksnih številih sta rešitvi $x_{1,2} = \pm 2i$, saj je $(2i)^2 = -4$.« -/
theorem ustno3 (z : ℂ) : ((0 : ℝ) ^ 2 - 4 * 1 * 4 = -16 ∧ (-16 : ℝ) < 0) ∧ (∀ x : ℝ, x ^ 2 + 4 ≠ 0) ∧
    (2 * I) ^ 2 = -4 ∧ (2 * I) ^ 2 + 4 = 0 ∧ (-2 * I) ^ 2 + 4 = 0 ∧ (z ^ 2 + 4 = 0 ↔ z = 2 * I ∨ z = -(2 * I)) := by
  refine ⟨by norm_num, fun x h => by nlinarith [sq_nonneg x], by linear_combination 4 * I_sq,
    by linear_combination 4 * I_sq, by linear_combination 4 * I_sq, ?_⟩
  rw [enacba_iff (P := (z - 2 * I) * (z - -(2 * I))) (by linear_combination 4 * I_sq), dva_faktorja]
/-- Preveri se, vprašanje 2: x² − 7x + 3 = 0 ⇔ x = (7 ± √37)/2 (D = 49 − 12 = 37); s √37 ≈ 6 dobimo
(7 + 6)/2 = 6,5 in (7 − 6)/2 = 0,5, prava vrednost se od tega razlikuje za manj kot 0,05; vsota 7.
trditev: MAT-SS-2/kvadratna-enacba#preveri-ocena
besedilo: »$D = 49 - 12 = 37$, $x_{1,2} = \dfrac{7 \pm \sqrt{37}}{2} \approx \dfrac{7 \pm 6}{2}$, torej približno $6{,}5$ in $0{,}5$. Vsota $7$ se ujema z Vietom.« -/
theorem preveri_ocena (x : ℝ) : (x ^ 2 - 7 * x + 3 = 0 ↔ x = (7 + √37) / 2 ∨ x = (7 - √37) / 2) ∧ ((7 : ℝ) + 6) / 2 = 6.5 ∧ ((7 : ℝ) - 6) / 2 = 0.5 ∧
    |(7 + √37) / 2 - 6.5| < 0.05 ∧ |(7 - √37) / 2 - 0.5| < 0.05 ∧ (7 + √37) / 2 + (7 - √37) / 2 = 7 := by
  have hs : √37 ^ 2 = 37 := Real.sq_sqrt (by norm_num)
  have h1 : (6.08 : ℝ) < √37 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √37 < 6.09 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨?_, by norm_num, by norm_num, ?_, ?_, by ring⟩
  · rw [enacba_iff (P := (x - (7 + √37) / 2) * (x - (7 - √37) / 2)) (by linear_combination (1 / 4) * hs), dva_faktorja]
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Preveri se, vprašanje 3: če imata a in c različna predznaka (ac < 0), je −4ac > 0 in D = b² − 4ac > 0, produkt rešitev c/a pa je negativen.
trditev: MAT-SS-2/kvadratna-enacba#razlicna-predznaka
besedilo: »Pri različnih predznakih je $ac < 0$, zato $-4ac > 0$ in $D = b^2 - 4ac > 0$. Produkt rešitev $\dfrac{c}{a}$ je negativen: ena rešitev je pozitivna, druga negativna.« -/
theorem razlicna_predznaka (a b c : ℝ) (h : a * c < 0) : 0 < -4 * a * c ∧ 0 < b ^ 2 - 4 * a * c ∧ c / a < 0 := by
  have ha : a ≠ 0 := by rintro rfl; simp at h
  have e : c / a = a * c / a ^ 2 := by field_simp
  refine ⟨by linarith, by nlinarith [sq_nonneg b], ?_⟩
  rw [e]; exact div_neg_of_neg_of_pos h (by positivity)
/-- Predpostavka `razlicna_predznaka` se da izpolniti (a = 1, c = −1). -/
example := razlicna_predznaka 1 0 (-1) (by norm_num)
/-- Preveri se 4: linearni člen je −(x₁ + x₂)x = +3x; enačba x² − 3x − 10 = 0 ima vsoto rešitev 3 (rešitvi 5 in −2).
trditev: MAT-SS-2/kvadratna-enacba#preveri4-vsota
besedilo: »Vsoto $-3$ si vstavil brez minusa iz Vietove formule. Linearni člen je $-(x_1 + x_2)x = +3x$.« -/
theorem preveri4_vsota (x : ℝ) : (2 : ℝ) + -5 = -3 ∧ -((2 : ℝ) + -5) * x = 3 * x ∧ (x ^ 2 - 3 * x - 10 = 0 ↔ x = 5 ∨ x = -2) := by
  refine ⟨by norm_num, by ring, ?_⟩
  rw [enacba_iff (P := (x - 5) * (x - -2)) (by ring), dva_faktorja]
/-- Preveri se 4: produkt je −10, ne 10; enačba x² + 3x + 10 = 0 realnih rešitev sploh nima.
trditev: MAT-SS-2/kvadratna-enacba#preveri4-produkt
besedilo: »Produkt rešitev je $2 \cdot (-5) = -10$, ne $10$.« -/
theorem preveri4_produkt : (2 : ℝ) * (-5) = -10 ∧ (2 : ℝ) * (-5) ≠ 10 ∧ ∀ x : ℝ, x ^ 2 + 3 * x + 10 ≠ 0 :=
  ⟨by norm_num, by norm_num, fun x h => by nlinarith [sq_nonneg (x + 3 / 2)]⟩
/-- Preveri se, vprašanje 4: rešitvi 2 in −5 ima x² + 3x − 10 = 0 (vsota −3, produkt −10); x² − 3x − 10 in x² + 3x + 10 ju nimata.
trditev: MAT-SS-2/kvadratna-enacba#preveri-2-m5
besedilo: »Vsota rešitev je $-3$, produkt $-10$, zato $x^2 - (-3)x + (-10) = x^2 + 3x - 10 = 0$.« -/
theorem preveri_2_m5 (x : ℝ) : (x ^ 2 + 3 * x - 10 = 0 ↔ x = 2 ∨ x = -5) ∧
    ((2 : ℝ) + -5 = -3 ∧ (2 : ℝ) * -5 = -10 ∧ x ^ 2 - (-3) * x + (-10) = x ^ 2 + 3 * x - 10) ∧
    (2 : ℝ) ^ 2 - 3 * 2 - 10 ≠ 0 ∧ (2 : ℝ) ^ 2 + 3 * 2 + 10 ≠ 0 := by
  refine ⟨?_, ⟨by norm_num, by norm_num, by ring⟩, by norm_num, by norm_num⟩
  rw [enacba_iff (P := (x - 2) * (x - -5)) (by ring), dva_faktorja]
/-- Preveri se, vprašanje 5 (Mars): 10t − 1,86t² = 15 ⇔ 1,86t² − 10t + 15 = 0, D = 10² − 4·1,86·15 =
100 − 111,6 = −11,6 < 0; množica takih časov je prazna (∅, 0 krat); največja višina je 100/7,44 ≈ 13,4 m.
trditev: MAT-SS-2/kvadratna-enacba#preveri-mars
besedilo: »$D = 10^2 - 4 \cdot 1{,}86 \cdot 15 = 100 - 111{,}6 = -11{,}6 < 0$. Realnega časa ni; kamen se dvigne le do približno $13{,}4\,\text{m}$.« -/
theorem preveri_mars : ((10 : ℝ) ^ 2 - 4 * 1.86 * 15 = 100 - 111.6 ∧ (100 : ℝ) - 111.6 = -11.6 ∧
    (-11.6 : ℝ) < 0) ∧ {t : ℝ | 10 * t - 1.86 * t ^ 2 = 15} = ∅ ∧ {t : ℝ | 10 * t - 1.86 * t ^ 2 = 15}.ncard = 0 ∧
    (∀ t : ℝ, 10 * t - 1.86 * t ^ 2 ≤ 100 / 7.44) ∧
    10 * (10 / 3.72) - 1.86 * (10 / 3.72 : ℝ) ^ 2 = 100 / 7.44 ∧ |(100 : ℝ) / 7.44 - 13.4| < 0.05 := by
  have : {t : ℝ | 10 * t - 1.86 * t ^ 2 = 15} = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro t ht
    have h := D_neg 1.86 (-10) 15 (by norm_num) t
    apply h
    have ht' : 10 * t - 1.86 * t ^ 2 = 15 := ht
    linarith
  refine ⟨by norm_num, this, by rw [this, Set.ncard_empty], fun t => by nlinarith [sq_nonneg (t - 10 / 3.72)], by norm_num, by rw [abs_lt]; norm_num⟩
/-- Preveri se 5: 1,86t² − 10t + 15 = 0 ima D < 0, zato realnega časa ni, v ℂ pa sta dve (nerealni) rešitvi.
trditev: MAT-SS-2/kvadratna-enacba#preveri5-kompleksni
besedilo: »Enačba $1{,}86t^2 - 10t + 15 = 0$ ima dve rešitvi le v $\mathbb{C}$, čas pa mora biti realen. Pri $D < 0$ realnega časa ni.« -/
theorem preveri5_kompleksni : discrim (1.86 : ℝ) (-10) 15 < 0 ∧ {t : ℝ | 1.86 * t ^ 2 + -10 * t + 15 = 0} = ∅ ∧ ∃ z : ℂ, z.im ≠ 0 ∧
      {t : ℂ | ((1.86 : ℝ) : ℂ) * t ^ 2 + ((-10 : ℝ) : ℂ) * t + ((15 : ℝ) : ℂ) = 0} = {z, (starRingEnd ℂ) z} := by
  have h : discrim (1.86 : ℝ) (-10) 15 < 0 := by norm_num [discrim]
  exact ⟨h, D_neg_prazna _ _ _ h, (tabela_neg 1.86 (-10) 15 (by norm_num)).1 h⟩
/-- Preveri se 5: višina h je dosežena natanko enkrat ⇔ D = 0 ⇔ h je največja višina 100/7,44; pri h = 15 je D negativen.
trditev: MAT-SS-2/kvadratna-enacba#preveri5-ena
besedilo: »Ena sama višina (najvišja točka) bi pomenila $D = 0$, tu pa je $D$ negativen.« -/
theorem preveri5_ena : (∀ h : ℝ, ({t : ℝ | 1.86 * t ^ 2 + -10 * t + h = 0}.ncard = 1 ↔ discrim 1.86 (-10) h = 0) ∧
    (discrim 1.86 (-10) h = 0 ↔ h = 100 / 7.44)) ∧ (∀ t : ℝ, 10 * t - 1.86 * t ^ 2 ≤ 100 / 7.44) ∧ discrim (1.86 : ℝ) (-10) 15 < 0 := by
  refine ⟨fun h => ⟨(stevilo_resitev 1.86 (-10) h (by norm_num)).2.1, ?_⟩, preveri_mars.2.2.2.1, by norm_num [discrim]⟩
  rw [discrim]; constructor <;> intro e <;> linarith
/-- Preveri se 6: deljenje z x da x² = 16 z rešitvama ±4 (brez 0), pozabljeni −4 pa pusti {0, 4}; obakrat sta le dve namesto treh.
trditev: MAT-SS-2/kvadratna-enacba#preveri6-dve
besedilo: »z $x$ si delil in izpustil $x = 0$, ali pa si pri $x^2 = 16$ pozabil na $-4$.« -/
theorem preveri6_dve : {x : ℝ | x ^ 2 = 16} = {4, -4} ∧ (0 : ℝ) ^ 3 = 16 * 0 ∧ (0 : ℝ) ∉ ({4, -4} : Set ℝ) ∧
    (-4 : ℝ) ^ 2 = 16 ∧ (-4 : ℝ) ^ 3 = 16 * -4 ∧ (-4 : ℝ) ∉ ({0, 4} : Set ℝ) ∧ ({4, -4} : Set ℝ).ncard = 2 ∧ ({0, 4} : Set ℝ).ncard = 2 := by
  refine ⟨Set.ext fun x => ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    Set.ncard_pair (by norm_num), Set.ncard_pair (by norm_num)⟩
  show x ^ 2 = 16 ↔ x = 4 ∨ x = -4
  rw [enacba_iff (P := (x - 4) * (x - -4)) (by ring), dva_faktorja]
/-- Preveri se 6: samo x = 4 izpusti rešitvi 0 (deljenje z x) in −4 (korenjenje brez ±).
trditev: MAT-SS-2/kvadratna-enacba#preveri6-ena
besedilo: »Dobil si le $x = 4$: z $x$ si delil in pri korenjenju pozabil na $\pm$.« -/
theorem preveri6_ena : (4 : ℝ) ^ 3 = 16 * 4 ∧ {x : ℝ | x ^ 3 = 16 * x} \ {4} = {0, -4} := by
  refine ⟨by norm_num, Set.ext fun x => ?_⟩
  show x ^ 3 = 16 * x ∧ ¬x = 4 ↔ x = 0 ∨ x = -4
  rw [enacba_iff (P := (x - 0) * (x - 4) * (x - -4)) (by ring), trije_faktorji]
  constructor
  · rintro ⟨h | h | h, h4⟩ <;> simp_all
  · rintro (rfl | rfl) <;> norm_num
/-- Preveri se, vprašanje 6: x³ = 16x ⇔ x(x − 4)(x + 4) = 0; množica rešitev je {0, 4, −4} in ima 3 elemente.
trditev: MAT-SS-2/kvadratna-enacba#preveri-x3-16x
besedilo: »Na levo: $x^3 - 16x = 0$, razcep $x(x - 4)(x + 4) = 0$. Rešitve so $0$, $4$ in $-4$.« -/
theorem preveri_x3_16x : {x : ℝ | x ^ 3 = 16 * x} = {0, 4, -4} ∧ ({0, 4, -4} : Set ℝ).ncard = 3 := by
  refine ⟨?_, ?_⟩
  · ext x
    show x ^ 3 = 16 * x ↔ x = 0 ∨ x = 4 ∨ x = -4
    rw [enacba_iff (P := (x - 0) * (x - 4) * (x - -4)) (by ring), trije_faktorji]
  · rw [Set.ncard_insert_of_notMem (by norm_num), Set.ncard_pair (by norm_num)]

/-! ## Drugače: korak za korakom -/

/-- Drugače: korak za korakom: x(3x + 4) = 2 − x ⇔ 3x² + 4x = 2 − x ⇔ 3x² + 5x − 2 = 0;
D = 5² − 4·3·(−2) = 25 + 24 = 49 = 7²; x = (−5 ± 7)/6: 2/6 = 1/3 in −12/6 = −2.
trditev: MAT-SS-2/kvadratna-enacba#korak-za-korakom
besedilo: »$x_{1,2} = \dfrac{-5 \pm 7}{6}$, torej $x_1 = \dfrac{2}{6} = \dfrac{1}{3}$ in $x_2 = \dfrac{-12}{6} = -2$.« -/
theorem korak_za_korakom (x : ℝ) : (x * (3 * x + 4) = 2 - x ↔ 3 * x ^ 2 + 4 * x = 2 - x) ∧ (3 * x ^ 2 + 4 * x = 2 - x ↔ 3 * x ^ 2 + 5 * x - 2 = 0) ∧
    ((5 : ℝ) ^ 2 - 4 * 3 * (-2) = 25 + 24 ∧ (25 : ℝ) + 24 = 49 ∧ (49 : ℝ) = 7 ^ 2) ∧
    ((-5 + 7) / 6 = (2 : ℝ) / 6 ∧ (2 : ℝ) / 6 = 1 / 3 ∧ (-5 - 7) / 6 = (-12 : ℝ) / 6 ∧ (-12 : ℝ) / 6 = -2) ∧
    (3 * x ^ 2 + 5 * x - 2 = 0 ↔ x = 1 / 3 ∨ x = -2) := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by norm_num, by norm_num, ?_⟩
  rw [enacba_iff (P := 3 * ((x - 1 / 3) * (x - -2))) (by ring), mul_eq_zero, dva_faktorja, or_iff_right (by norm_num)]
/-- Korak za korakom, 1: odprava oklepaja.
trditev: MAT-SS-2/kvadratna-enacba#korak-1
besedilo: »**Odpravi oklepaje:** $3x^2 + 4x = 2 - x$.« -/
theorem korak_1 (x : ℝ) : x * (3 * x + 4) = 2 - x ↔ 3 * x ^ 2 + 4 * x = 2 - x := (korak_za_korakom x).1
/-- Korak za korakom, 2: vsi členi na levi.
trditev: MAT-SS-2/kvadratna-enacba#korak-2
besedilo: »**Vse na levo stran:** $3x^2 + 4x + x - 2 = 0$, torej $3x^2 + 5x - 2 = 0$.« -/
theorem korak_2 (x : ℝ) : (3 * x ^ 2 + 4 * x = 2 - x ↔ 3 * x ^ 2 + 4 * x + x - 2 = 0) ∧
    (3 * x ^ 2 + 4 * x + x - 2 = 0 ↔ 3 * x ^ 2 + 5 * x - 2 = 0) := by constructor <;> constructor <;> intro h <;> linarith
/-- Korak za korakom, 3: 3x² + 5x − 2 = ax² + bx + c za vsak x natanko pri a = 3, b = 5, c = −2.
trditev: MAT-SS-2/kvadratna-enacba#korak-3
besedilo: »**Preberi koeficiente:** $a = 3$, $b = 5$, $c = -2$.« -/
theorem korak_3 (a b c : ℝ) : (∀ x : ℝ, a * x ^ 2 + b * x + c = 3 * x ^ 2 + 5 * x - 2) ↔ a = 3 ∧ b = 5 ∧ c = -2 := by
  simpa only [sub_eq_add_neg] using koeficienti a b c 3 5 (-2)
/-- Korak za korakom, 4: D = 49 = 7² > 0, dve realni rešitvi, obe racionalni.
trditev: MAT-SS-2/kvadratna-enacba#korak-4
besedilo: »**Diskriminanta:** $D = 5^2 - 4 \cdot 3 \cdot (-2) = 25 + 24 = 49$. Ker je $D > 0$, pričakujemo dve realni rešitvi. Ker je $49 = 7^2$, bosta racionalni.« -/
theorem korak_4 : (discrim (3 : ℝ) 5 (-2) = 5 ^ 2 - 4 * 3 * (-2) ∧ (5 : ℝ) ^ 2 - 4 * 3 * (-2) = 25 + 24 ∧
    (25 : ℝ) + 24 = 49 ∧ (49 : ℝ) = 7 ^ 2) ∧ {x : ℝ | 3 * x ^ 2 + 5 * x + -2 = 0}.ncard = 2 ∧
    ∀ x : ℝ, 3 * x ^ 2 + 5 * x + -2 = 0 → ∃ q : ℚ, x = q := by
  refine ⟨by norm_num [discrim], (stevilo_resitev 3 5 (-2) (by norm_num)).1.2 (by norm_num [discrim]), fun x h => ?_⟩
  rcases (korak_za_korakom x).2.2.2.2.1 (by linarith) with rfl | rfl
  · exact ⟨1 / 3, by norm_num⟩
  · exact ⟨-2, by norm_num⟩
/-- Predpostavka trditve `korak_4` se da izpolniti (x = −2). -/
example := korak_4.2.2 (-2) (by norm_num)
/-- Korak za korakom, 6: rešitvi 1/3 in −2 ustrezata Vietovima formulama z a = 3, b = 5, c = −2.
trditev: MAT-SS-2/kvadratna-enacba#korak-6
besedilo: »**Preverjanje z Vietom:** $x_1 + x_2 = \dfrac{1}{3} - 2 = -\dfrac{5}{3} = -\dfrac{b}{a}$ in $x_1 x_2 = -\dfrac{2}{3} = \dfrac{c}{a}$.« -/
theorem korak_6 : ((1 : ℝ) / 3 + -2 = 1 / 3 - 2 ∧ (1 : ℝ) / 3 - 2 = -(5 / 3) ∧ (1 : ℝ) / 3 + -2 = -5 / 3) ∧
    (1 : ℝ) / 3 * -2 = -(2 / 3) ∧ (1 : ℝ) / 3 * -2 = -2 / 3 := by norm_num
/-- Korak za korakom, 7: vrednosti obeh strani enačbe x(3x + 4) = 2 − x pri x = −2 (4) in x = 1/3 (5/3).
trditev: MAT-SS-2/kvadratna-enacba#korak-7
besedilo: »**Preverjanje v prvotni enačbi** za $x = -2$: v oklepaju je $3 \cdot (-2) + 4 = -2$, leva stran je $-2 \cdot (-2) = 4$, desna $2 - (-2) = 4$. Za $x = \dfrac{1}{3}$: leva stran $\dfrac{1}{3} \cdot 5 = \dfrac{5}{3}$, desna $2 - \dfrac{1}{3} = \dfrac{5}{3}$. Obe rešitvi ustrezata.« -/
theorem korak_7 : (3 * (-2 : ℝ) + 4 = -2 ∧ (-2 : ℝ) * (3 * -2 + 4) = -2 * -2 ∧ (-2 : ℝ) * -2 = 4 ∧ 2 - (-2 : ℝ) = 4) ∧
    ((1 : ℝ) / 3 * (3 * (1 / 3) + 4) = 1 / 3 * 5 ∧ (1 : ℝ) / 3 * 5 = 5 / 3 ∧ 2 - (1 : ℝ) / 3 = 5 / 3) := by norm_num
/-- Drugače: korak za korakom, 6.–8.: Vieta 1/3 − 2 = −5/3 = −b/a, (1/3)(−2) = −2/3 = c/a; preverjanje
v prvotni enačbi (x = −2: 3·(−2) + 4 = −2, leva −2·(−2) = 4, desna 2 − (−2) = 4; x = 1/3: leva
(1/3)·5 = 5/3, desna 2 − 1/3 = 5/3); razcep 3x² + 5x − 2 = 3(x − 1/3)(x + 2) = (3x − 1)(x + 2).
trditev: MAT-SS-2/kvadratna-enacba#korak-preverjanje
besedilo: »$3x^2 + 5x - 2 = 3\left(x - \dfrac{1}{3}\right)(x + 2) = (3x - 1)(x + 2)$.« -/
theorem korak_preverjanje (x : ℝ) : ((1 : ℝ) / 3 - 2 = -5 / 3 ∧ (1 : ℝ) / 3 * -2 = -2 / 3) ∧
    (3 * (-2 : ℝ) + 4 = -2 ∧ (-2 : ℝ) * (-2) = 4 ∧ 2 - (-2 : ℝ) = 4) ∧
    ((1 : ℝ) / 3 * (3 * (1 / 3) + 4) = 1 / 3 * 5 ∧ (1 : ℝ) / 3 * 5 = 5 / 3 ∧ 2 - (1 : ℝ) / 3 = 5 / 3) ∧
    3 * x ^ 2 + 5 * x - 2 = 3 * (x - 1 / 3) * (x + 2) ∧ 3 * (x - 1 / 3) * (x + 2) = (3 * x - 1) * (x + 2) :=
  ⟨by norm_num, by norm_num, by norm_num, by ring, by ring⟩


end Evklid.Lekcije.MAT_SS_2.KvadratnaEnacba
