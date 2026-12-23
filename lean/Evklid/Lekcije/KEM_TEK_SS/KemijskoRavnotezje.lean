/-
vir: content/lessons/KEM-TEK-SS/kemijsko-ravnotezje.md
sha256: fcb218f7134ccaabc87580580d48e368ad2c2138292018ed1e1c4bd45add8f6c
Model: koncentracije (mol/L), množine (mol) in delni tlaki (kPa) so realna števila, enote so izpuščene. Stran enačbe je seznam parov (koeficient, koncentracija); `Kv r p` je zmnožek potenc
produktov, deljen z zmnožkom potenc reaktantov (izraz za K oziroma Q; snovi, ki se v izraz ne pišejo, v seznamu ni). Hitrosti sta po zakonu o učinku mas k₁·(zmnožek reaktantov) in
k₂·(zmnožek produktov); ravnotežje: hitrosti sta enaki, »teče v desno«: hitrost v desno je večja. Zato je K = k₁/k₂, odvisna le od k₁ in k₂ (temperatura je v dokazih stalna).
Zaokrožene vrednosti (tudi pri »=«) so dokazane z mejo pol enote zadnjega mesta.
Ni v Leanu: da je K odvisna samo od temperature, da velika oziroma majhna K pomeni skoraj samo produkt oziroma reaktant pri poljubni reakciji (dokazano za A ⇌ B), vpliv segrevanja na K, trdne snovi in topilo v izrazu za K, vrednosti K in izmerjene koncentracije (podatki), dinamičnost na ravni molekul
(označeni jod), časovni potek na grafih, da katalizator pospeši reakcijo, hemoglobin v pljučih in na Triglavu, zdravljenje, stotinka odstotka CO v zraku, dvorani, pijače, simulacija, vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.KemijskoRavnotezje

/-! ## Model -/

/-- Zmnožek koncentracij s koeficienti kot potencami. -/
noncomputable def zm (l : List (ℕ × ℝ)) : ℝ := (l.map fun p => p.2 ^ p.1).prod

/-- Izraz za K (ravnotežne koncentracije) oziroma Q (trenutne): produkti / reaktanti. -/
noncomputable def Kv (r p : List (ℕ × ℝ)) : ℝ := zm p / zm r

/-- Ravnotežje: hitrosti v obe smeri sta enaki. -/
def Ravnotezje (k₁ k₂ : ℝ) (r p : List (ℕ × ℝ)) : Prop := k₁ * zm r = k₂ * zm p
/-- Reakcija teče v desno: hitrost v desno je večja. -/
def Desno (k₁ k₂ : ℝ) (r p : List (ℕ × ℝ)) : Prop := k₂ * zm p < k₁ * zm r
/-- Reakcija teče v levo: hitrost v levo je večja. -/
def Levo (k₁ k₂ : ℝ) (r p : List (ℕ × ℝ)) : Prop := k₁ * zm r < k₂ * zm p

/-- Vse koncentracije so pozitivne. -/
def Poz (l : List (ℕ × ℝ)) : Prop := ∀ q ∈ l, 0 < q.2

/-- Vse koncentracije pomnožene s faktorjem s (stiskanje na s-ti del prostornine). -/
def skal (s : ℝ) (l : List (ℕ × ℝ)) : List (ℕ × ℝ) := l.map fun q => (q.1, s * q.2)

/-- Vsota koeficientov (število molekul, število potenc) na eni strani. -/
def red (l : List (ℕ × ℝ)) : ℕ := (l.map Prod.fst).sum

/-- pomozno -/
theorem zm_poz {l : List (ℕ × ℝ)} (h : Poz l) : 0 < zm l := by
  unfold zm
  apply List.prod_pos
  intro a ha
  obtain ⟨q, hq, rfl⟩ := List.mem_map.1 ha
  exact pow_pos (h q hq) _

/-- pomozno -/
theorem zm_skal (s : ℝ) (l : List (ℕ × ℝ)) : zm (skal s l) = s ^ red l * zm l := by
  induction l with
  | nil => simp [zm, skal, red]
  | cons q l ih =>
    simp only [zm, skal, red, List.map_cons, List.prod_cons, List.sum_cons] at ih ⊢
    rw [ih, mul_pow, pow_add]; ring

/-- pomozno -/
theorem zm2 (a b : ℕ) (A B : ℝ) : zm [(a, A), (b, B)] = A ^ a * B ^ b := by simp [zm]
/-- pomozno -/
theorem zm1 (a : ℕ) (A : ℝ) : zm [(a, A)] = A ^ a := by simp [zm]

/-- pomozno -/
theorem poz2 {a b : ℕ} {A B : ℝ} (h : 0 < A) (h' : 0 < B) : Poz [(a, A), (b, B)] := by simp [Poz, h, h']
/-- pomozno -/
theorem poz1 {a : ℕ} {A : ℝ} (h : 0 < A) : Poz [(a, A)] := by simp [Poz, h]

/-- pomozno -/
theorem smer_p {k₁ k₂ : ℝ} {r p : List (ℕ × ℝ)} (hk : 0 < k₂) (hr : Poz r) :
    (Desno k₁ k₂ r p ↔ Kv r p < k₁ / k₂) ∧ (Levo k₁ k₂ r p ↔ k₁ / k₂ < Kv r p) ∧ (Ravnotezje k₁ k₂ r p ↔ Kv r p = k₁ / k₂) := by
  have z := zm_poz hr
  unfold Desno Levo Ravnotezje Kv
  refine ⟨?_, ?_, ?_⟩
  · rw [div_lt_div_iff₀ z hk, mul_comm]
  · rw [div_lt_div_iff₀ hk z, mul_comm k₂]
  · rw [div_eq_div_iff z.ne' hk.ne', eq_comm, mul_comm k₂]

/-- pomozno -/
theorem koren_m {l u x : ℝ} (hl : 0 ≤ l) (hu : 0 < u) (h1 : l ^ 2 < x) (h2 : x < u ^ 2) : l < √x ∧ √x < u :=
  ⟨(Real.lt_sqrt hl).2 h1, (Real.sqrt_lt' hu).2 h2⟩

/-- H₂ + I₂ ⇌ 2 HI z začetnima koncentracijama c: rešitev x (0 < x < c) ravnotežne enačbe s K = 54,3.
pomozno -/
theorem hi_resitev {c x : ℝ} (h1 : x < c) (h0 : 0 < x) (e : Kv [(1, c - x), (1, c - x)] [(2, 2 * x)] = 54.3) : 2 * x / (c - x) = √54.3 ∧ x = c * (√54.3 / (2 + √54.3)) := by
  have p : 0 < c - x := by linarith
  have s := Real.sqrt_nonneg 54.3
  have q : (2 * x / (c - x)) ^ 2 = 54.3 := by rw [← e, Kv, zm1, zm2, div_pow]; ring
  have r : 2 * x / (c - x) = √54.3 := by rw [← q, Real.sqrt_sq (by positivity)]
  refine ⟨r, ?_⟩
  rw [div_eq_iff p.ne'] at r
  generalize √54.3 = y at *
  field_simp; linarith

/-- pomozno -/
theorem k543 : 7.368 < √54.3 ∧ √54.3 < 7.369 := koren_m (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem hi_meje : 0.7865 < √54.3 / (2 + √54.3) ∧ √54.3 / (2 + √54.3) < 0.78655 := by
  have k := k543
  generalize √54.3 = y at *
  have p : 0 < 2 + y := by linarith [k.1]
  constructor
  · rw [lt_div_iff₀ p]; linarith [k.1]
  · rw [div_lt_iff₀ p]; linarith [k.2]

/-- pomozno -/
theorem hi_prica {c : ℝ} (hc : 0 < c) : c * (√54.3 / (2 + √54.3)) < c ∧ 0 < c * (√54.3 / (2 + √54.3)) ∧
    Kv [(1, c - c * (√54.3 / (2 + √54.3))), (1, c - c * (√54.3 / (2 + √54.3)))] [(2, 2 * (c * (√54.3 / (2 + √54.3))))] = 54.3 := by
  have m := hi_meje
  have s := Real.sq_sqrt (show (0 : ℝ) ≤ 54.3 by norm_num)
  have k := k543
  refine ⟨by nlinarith [m.2], mul_pos hc (by linarith [m.1]), ?_⟩
  generalize √54.3 = y at *
  have p : 0 < 2 + y := by linarith [k.1]
  rw [Kv, zm1, zm2, show c - c * (y / (2 + y)) = 2 * c / (2 + y) by field_simp; ring, ← s]
  field_simp

/-- pomozno -/
theorem hi_w : (2 * (0.500 * (√54.3 / (2 + √54.3)))) ^ 2 / (0.500 - 0.500 * (√54.3 / (2 + √54.3))) ^ 2 = 54.3 := by
  have h := (hi_prica (c := 0.500) (by norm_num)).2.2
  rw [Kv, zm1, zm2] at h
  refine Eq.trans ?_ h
  rw [pow_one, ← sq]

/-! ## Razlaga 2: preglednica poskusov -/

/-- Količnika iz zapisanih vrednosti; ravnotežna zmes za 1,00 in 1,00 mol/L pri K = 54,3 je [H₂] = [I₂] = 0,2135 in [HI] = 1,573.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#poskus-a
besedilo: »$0{,}2135$; $0{,}2135$; $1{,}573$ | $35$ | $54$ |« -/
theorem poskus_a {x : ℝ} (h1 : x < 1.00) (h0 : 0 < x) (e : Kv [(1, 1.00 - x), (1, 1.00 - x)] [(2, 2 * x)] = 54.3) : |1.573 / (0.2135 * 0.2135) - (35 : ℝ)| < 0.5 ∧
    |Kv [(1, 0.2135), (1, 0.2135)] [(2, 1.573)] - 54| < 0.5 ∧ |1.00 - x - 0.2135| < 0.00005 ∧ |2 * x - 1.573| < 0.0005 := by
  have m := hi_meje
  have r := (hi_resitev h1 h0 e).2
  generalize √54.3 / (2 + √54.3) = y at *
  rw [Kv, zm1, zm2]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> first | (norm_num; done) | (norm_num at r; linarith [m.1, m.2])

example := poskus_a ((hi_prica (c := 1.00) (by norm_num)).1) ((hi_prica (c := 1.00) (by norm_num)).2.1) ((hi_prica (c := 1.00) (by norm_num)).2.2)

/-- Količnika iz zapisanih vrednosti; porabi se enako H₂ in I₂ (0,469), nastane dvakrat toliko HI (na 0,001).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#poskus-b
besedilo: »$0{,}531$; $0{,}0306$; $0{,}939$ | $58$ | $54$ |« -/
theorem poskus_b : |0.939 / (0.531 * 0.0306) - (58 : ℝ)| < 0.5 ∧ |Kv [(1, 0.531), (1, 0.0306)] [(2, 0.939)] - 54| < 0.5 ∧ |(1.00 - 0.531) - (0.50 - 0.0306 : ℝ)| < 0.001 ∧
    |2 * (1.00 - 0.531) - (0.939 : ℝ)| ≤ 0.001 := by
  rw [Kv, zm1, zm2, abs_lt, abs_lt, abs_lt, abs_le]; norm_num

/-- Količnika iz zapisanih vrednosti; na vsak H₂ in I₂ razpadeta dva HI (na 0,001).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#poskus-c
besedilo: »$0{,}107$; $0{,}107$; $0{,}787$ | $69$ | $54$ |« -/
theorem poskus_c : |0.787 / (0.107 * 0.107) - (69 : ℝ)| < 0.5 ∧ |Kv [(1, 0.107), (1, 0.107)] [(2, 0.787)] - 54| < 0.5 ∧ |1.00 - 2 * 0.107 - (0.787 : ℝ)| ≤ 0.001 := by
  rw [Kv, zm1, zm2, abs_lt, abs_lt, abs_le]; norm_num

/-! ## Razlaga 3: konstanta ravnotežja -/

/-- Pri enakih hitrostih (k₁, k₂ > 0) ima količnik ravnotežnih koncentracij vedno isto vrednost K = k₁/k₂, in obratno.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#konstanta
besedilo: »$$K = \frac{[\mathrm{C}]^c\,[\mathrm{D}]^d}{[\mathrm{A}]^a\,[\mathrm{B}]^b}$$« -/
theorem konstanta {k₁ k₂ A B C D : ℝ} (a b c d : ℕ) (hk : 0 < k₂) (hA : 0 < A) (hB : 0 < B) :
    k₁ * (A ^ a * B ^ b) = k₂ * (C ^ c * D ^ d) ↔ k₁ / k₂ = C ^ c * D ^ d / (A ^ a * B ^ b) := by
  have := (smer_p (k₁ := k₁) (p := [(c, C), (d, D)]) hk (poz2 (a := a) (b := b) hA hB)).2.2
  rw [Ravnotezje, Kv, zm2, zm2] at this
  rw [this, eq_comm]

example := konstanta (k₁ := 2) (k₂ := 1) (A := 1) (B := 1) (C := 1) (D := 2) 1 1 1 1 one_pos one_pos one_pos

/-- Delež produkta pri A ⇌ B je K/(1 + K): pri K = 10⁵ več kot 0,9999, pri 10⁻⁵ manj kot 0,0001.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#velika-mala
besedilo: »Velika $K$ (na primer $10^5$) pomeni, da je v ravnotežju skoraj samo produkt; majhna ($10^{-5}$), da reakcija komaj steče.« -/
theorem velika_mala {A B K : ℝ} (hA : 0 < A) (hB : 0 < B) (hK : K = Kv [(1, A)] [(1, B)]) : B / (A + B) = K / (1 + K) ∧ (K = 10 ^ 5 → 0.9999 < B / (A + B)) ∧
    (K = 1 / 10 ^ 5 → B / (A + B) < 0.0001) := by
  have q : B / (A + B) = K / (1 + K) := by rw [hK, Kv, zm1, zm1, pow_one, pow_one]; field_simp
  refine ⟨q, ?_, ?_⟩ <;> intro h <;> rw [q, h] <;> norm_num

example := (velika_mala (A := 1) (B := 10 ^ 5) one_pos (by norm_num) (by norm_num [Kv, zm])).2.1 rfl
example := (velika_mala (A := 10 ^ 5) (B := 1) (by norm_num) one_pos (by norm_num [Kv, zm])).2.2 rfl

/-- pomozno -/
theorem pravila_p : (∀ r p, Kv p r = 1 / Kv r p) ∧ (∀ r p, Kv (r.map fun q => (2 * q.1, q.2)) (p.map fun q => (2 * q.1, q.2)) = Kv r p ^ 2) ∧
    ∀ r p r' p', Kv (r ++ r') (p ++ p') = Kv r p * Kv r' p' := by
  have z : ∀ l, zm (l.map fun q => (2 * q.1, q.2)) = zm l ^ 2 := by
    intro l
    induction l with
    | nil => simp [zm]
    | cons q l ih =>
      simp only [zm, List.map_cons, List.prod_cons] at ih ⊢
      rw [ih]; ring
  refine ⟨fun r p => by rw [Kv, Kv, one_div_div], fun r p => by rw [Kv, Kv, z, z, div_pow], fun r p r' p' => ?_⟩
  simp only [Kv, zm, List.map_append, List.prod_append]
  rw [mul_div_mul_comm]

/-- Zamenjani strani dasta 1/K, podvojeni koeficienti K², seštevek dveh enačb zmnožek konstant (za poljubni enačbi).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#pravila
besedilo: »Obrnjena enačba ima konstanto $\frac{1}{K}$, podvojena $K^2$. Pri seštevanju enačb se konstante zmnožijo« -/
theorem pravila : (∀ r p, Kv p r = 1 / Kv r p) ∧ (∀ r p, Kv (r.map fun q => (2 * q.1, q.2)) (p.map fun q => (2 * q.1, q.2)) = Kv r p ^ 2) ∧
    ∀ r p r' p', Kv (r ++ r') (p ++ p') = Kv r p * Kv r' p' := pravila_p

/-! ## Razlaga 4: Q in smer -/

/-- Ko reakcija steče v desno (večji obseg ξ), Q naraste.
pomozno -/
theorem q_raste {A B C D x y : ℝ} {a b c d : ℕ} (hc : 0 < c) (h : x < y) (hA : 0 < A - a * y) (hB : 0 < B - b * y) (hC : 0 < C + c * x) (hD : 0 < D + d * x) :
    Kv [(a, A - a * x), (b, B - b * x)] [(c, C + c * x), (d, D + d * x)] < Kv [(a, A - a * y), (b, B - b * y)] [(c, C + c * y), (d, D + d * y)] := by
  have ea : (a : ℝ) * x ≤ a * y := mul_le_mul_of_nonneg_left h.le (Nat.cast_nonneg _)
  have eb : (b : ℝ) * x ≤ b * y := mul_le_mul_of_nonneg_left h.le (Nat.cast_nonneg _)
  have ed : (d : ℝ) * x ≤ d * y := mul_le_mul_of_nonneg_left h.le (Nat.cast_nonneg _)
  have ec : (c : ℝ) * x < c * y := mul_lt_mul_of_pos_left h (by exact_mod_cast hc)
  simp only [Kv, zm2]
  refine div_lt_div₀ ?_ ?_ ?_ (mul_pos (pow_pos hA _) (pow_pos hB _))
  · exact mul_lt_mul (pow_lt_pow_left₀ (by linarith) hC.le hc.ne') (pow_le_pow_left₀ hD.le (by linarith) _) (pow_pos hD _) (pow_nonneg (by linarith) _)
  · exact mul_le_mul (pow_le_pow_left₀ hA.le (by linarith) _) (pow_le_pow_left₀ hB.le (by linarith) _) (pow_nonneg hB.le _) (pow_nonneg (by linarith) _)
  · exact mul_nonneg (pow_nonneg (by linarith) _) (pow_nonneg (by linarith) _)

/-- Pri Q < K = k₁/k₂ teče v desno in Q ob tem (večji obseg y > x) raste, pri Q > K teče v levo in Q pada (manjši obseg), pri Q = K sta hitrosti enaki.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#smer
besedilo: »Reakcija vedno teče tako, da se $Q$ približuje $K$. Pri $Q = K$ je zmes v ravnotežju.« -/
theorem smer {k₁ k₂ A B C D x y : ℝ} {a b c d : ℕ} (hk : 0 < k₂) (hc : 0 < c) (h : x < y) (hA : 0 < A - a * y) (hB : 0 < B - b * y) (hC : 0 < C + c * x) (hD : 0 < D + d * x) :
    (∀ r p, Poz r → (Desno k₁ k₂ r p ↔ Kv r p < k₁ / k₂) ∧ (Levo k₁ k₂ r p ↔ k₁ / k₂ < Kv r p) ∧ (Ravnotezje k₁ k₂ r p ↔ Kv r p = k₁ / k₂)) ∧
    Kv [(a, A - a * x), (b, B - b * x)] [(c, C + c * x), (d, D + d * x)] < Kv [(a, A - a * y), (b, B - b * y)] [(c, C + c * y), (d, D + d * y)] :=
  ⟨fun _ _ hr => smer_p hk hr, q_raste hc h hA hB hC hD⟩

example := (smer (k₁ := 1) (k₂ := 1) (A := 2) (B := 2) (C := 1) (D := 1) (x := 0) (y := 1) (a := 1) (b := 1) (c := 1) (d := 1) one_pos one_pos one_pos (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).1 [(1, 1)] [(1, 1)] (poz1 one_pos)

/-- Ravnotežni zmesi s K = 54,3 dodamo HI (HI' > HI).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#dodatek-hi
besedilo: »Števec se poveča, zato je $Q > K$. Reakcija teče v levo« -/
theorem dodatek_hi {k₁ k₂ H I X X' : ℝ} (hk : 0 < k₂) (hH : 0 < H) (hI : 0 < I) (hX : 0 < X) (hK : k₁ / k₂ = 54.3) (e : Ravnotezje k₁ k₂ [(1, H), (1, I)] [(2, X)]) (d : X < X') :
    X ^ 2 < X' ^ 2 ∧ 54.3 < Kv [(1, H), (1, I)] [(2, X')] ∧ Levo k₁ k₂ [(1, H), (1, I)] [(2, X')] := by
  have p := poz2 (a := 1) (b := 1) hH hI
  have q := (smer_p hk p).2.2.1 e
  have s : X ^ 2 < X' ^ 2 := pow_lt_pow_left₀ d hX.le two_ne_zero
  have w : k₁ / k₂ < Kv [(1, H), (1, I)] [(2, X')] := by
    rw [← q, Kv, Kv, zm1, zm1]; exact div_lt_div_of_pos_right s (zm_poz p)
  exact ⟨s, hK ▸ w, (smer_p hk p).2.1.2 w⟩

example := dodatek_hi (k₁ := 54.3) (k₂ := 1) (H := 1 / 54.3) (I := 1) (X := 1) (X' := 2) one_pos (by norm_num) one_pos one_pos (by norm_num) (by norm_num [Ravnotezje, zm]) (by norm_num)

/-! ## Razlaga 5: Le Chatelierovo načelo -/

/-- Več reaktanta A (ali manj produkta C) kot v ravnotežju: teče v desno; v vsakem novem ravnotežju je količnik spet k₁/k₂.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#dodan-reaktant
besedilo: »**Dodaš reaktant ali odvzameš produkt:** premik v desno, $K$ ostane enaka.« -/
theorem dodan_reaktant {k₁ k₂ A B C D A' C' : ℝ} {a b c d : ℕ} (h₁ : 0 < k₁) (hk : 0 < k₂) (hA : 0 < A) (hB : 0 < B) (hC' : 0 < C') (hD : 0 < D) (ha : a ≠ 0) (hc : c ≠ 0)
    (e : Ravnotezje k₁ k₂ [(a, A), (b, B)] [(c, C), (d, D)]) (dA : A < A') (dC : C' < C) :
    Desno k₁ k₂ [(a, A'), (b, B)] [(c, C), (d, D)] ∧ Desno k₁ k₂ [(a, A), (b, B)] [(c, C'), (d, D)] ∧
    ∀ r p, Poz r → Ravnotezje k₁ k₂ r p → Kv r p = Kv [(a, A), (b, B)] [(c, C), (d, D)] := by
  have q := (smer_p hk (poz2 (a := a) (b := b) hA hB)).2.2.1 e
  refine ⟨?_, ?_, fun r p hr h => by rw [q]; exact (smer_p hk hr).2.2.1 h⟩
  · unfold Desno; rw [Ravnotezje] at e; rw [← e, zm2, zm2]
    exact mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_right (pow_lt_pow_left₀ dA hA.le ha) (pow_pos hB _)) h₁
  · unfold Desno; rw [Ravnotezje] at e; rw [e, zm2, zm2]
    exact mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_right (pow_lt_pow_left₀ dC hC'.le hc) (pow_pos hD _)) hk

example := (dodan_reaktant (k₁ := 1) (k₂ := 1) (A := 1) (B := 1) (C := 1) (D := 1) (A' := 2) (C' := 1 / 2) (a := 1) (b := 1) (c := 1) (d := 1) one_pos one_pos one_pos one_pos (by norm_num) one_pos
  one_ne_zero one_ne_zero (by norm_num [Ravnotezje, zm]) (by norm_num) (by norm_num)).2.2 [(1, 1)] [(1, 1)] (poz1 one_pos) (by norm_num [Ravnotezje, zm])

/-- Zmanjšanje prostornine pomnoži vse koncentracije plinov s s > 1: teče na stran z manjšo vsoto koeficientov (manj molekul), pri enaki vsoti ostane ravnotežje; K v novem ravnotežju je ista.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#stiskanje
besedilo: »**Zmanjšaš prostornino (večji tlak):** premik na stran z manj molekulami plina, $K$ ostane enaka.« -/
theorem stiskanje {k₁ k₂ s : ℝ} {r p : List (ℕ × ℝ)} (hk : 0 < k₂) (hr : Poz r) (hp : Poz p) (hs : 1 < s) (e : Ravnotezje k₁ k₂ r p) :
    (red p < red r → Desno k₁ k₂ (skal s r) (skal s p)) ∧ (red r < red p → Levo k₁ k₂ (skal s r) (skal s p)) ∧ (red r = red p → Ravnotezje k₁ k₂ (skal s r) (skal s p)) ∧
    ∀ r' p', Poz r' → Ravnotezje k₁ k₂ r' p' → Kv r' p' = Kv r p := by
  have z : 0 < k₂ * zm p := mul_pos hk (zm_poz hp)
  have q := (smer_p hk hr).2.2.1 e
  have w1 : k₁ * (s ^ red r * zm r) = s ^ red r * (k₂ * zm p) := by have e' : k₁ * zm r = k₂ * zm p := e; rw [← e']; ring
  have w2 : k₂ * (s ^ red p * zm p) = s ^ red p * (k₂ * zm p) := by ring
  unfold Desno Levo
  simp only [Ravnotezje, zm_skal, w1, w2]
  refine ⟨fun h => ?_, fun h => ?_, fun h => by rw [h], fun r' p' hr' h => by rw [q]; exact (smer_p hk hr').2.2.1 h⟩ <;>
    exact mul_lt_mul_of_pos_right (pow_lt_pow_right₀ hs h) z

example := (stiskanje (k₁ := 1) (k₂ := 1) (s := 2) (r := [(2, 1)]) (p := [(1, 1)]) one_pos (poz1 one_pos) (poz1 one_pos) (by norm_num) (by norm_num [Ravnotezje, zm])).1 (by decide)

/-- Katalizator pomnoži obe konstanti hitrosti z istim faktorjem f > 0: ravnotežne zmesi in K so iste.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#katalizator
besedilo: »**Dodaš katalizator:** ni premika« -/
theorem katalizator {f k₁ k₂ : ℝ} {r p : List (ℕ × ℝ)} (hf : 0 < f) : (Ravnotezje (f * k₁) (f * k₂) r p ↔ Ravnotezje k₁ k₂ r p) ∧ f * k₁ / (f * k₂) = k₁ / k₂ := by
  refine ⟨?_, mul_div_mul_left _ _ hf.ne'⟩
  unfold Ravnotezje
  rw [mul_assoc, mul_assoc, mul_right_inj' hf.ne']

example := katalizator (f := 2) (k₁ := 1) (k₂ := 1) (r := [(1, 1)]) (p := [(1, 1)]) (by norm_num)

/-! ## Primer 1: glikoliza -/

/-- Za G6P ⇌ F6P (hitrosti k₁, k₂) je v ravnotežju K = k₁/k₂ = [F6P]/[G6P]; enak izraz s trenutnimi koncentracijami je Q.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p1-obrazec
besedilo: »$K = \dfrac{[\mathrm{F6P}]}{[\mathrm{G6P}]}$, za celico enak izraz $Q$ s trenutnimi koncentracijami« -/
theorem p1_obrazec {k₁ k₂ G F : ℝ} (hk : 0 < k₂) (hG : 0 < G) : (Ravnotezje k₁ k₂ [(1, G)] [(1, F)] ↔ k₁ / k₂ = F / G) ∧ ∀ G' F', Kv [(1, G')] [(1, F')] = F' / G' := by
  have z : ∀ G' F', Kv [(1, G')] [(1, F')] = F' / G' := fun G' F' => by rw [Kv, zm1, zm1, pow_one, pow_one]
  exact ⟨by rw [(smer_p hk (poz1 hG)).2.2, z, eq_comm], z⟩

example := p1_obrazec (k₁ := 1) (k₂ := 1) (G := 1) (F := 1) one_pos one_pos

/-- Faktor enote u (npr. 1/1000 za mmol/L) se pokrajša.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p1-k
besedilo: »$K = \dfrac{0{,}84}{2{,}0} = 0{,}42$. Enote se pokrajšajo, ker sta koeficienta enaka.« -/
theorem p1_k {u : ℝ} (hu : 0 < u) : Kv [(1, 2.0)] [(1, 0.84)] = 0.84 / 2.0 ∧ (0.84 / 2.0 : ℝ) = 0.42 ∧ Kv [(1, u * 2.0)] [(1, u * 0.84)] = 0.42 := by
  refine ⟨by norm_num [Kv, zm], by norm_num, ?_⟩
  rw [Kv, zm1, zm1, pow_one, pow_one, mul_div_mul_left _ _ hu.ne']; norm_num

example := p1_k (u := 1 / 1000) (by norm_num)

/-- trditev: KEM-TEK-SS/kemijsko-ravnotezje#p1-manj
besedilo: »$K < 1$, zato je v ravnotežju več G6P kot F6P.« -/
theorem p1_manj {G F : ℝ} (hG : 0 < G) : Kv [(1, G)] [(1, F)] < 1 ↔ F < G := by rw [Kv, zm1, zm1, pow_one, pow_one, div_lt_one hG]

example := p1_manj (G := 2.0) (F := 0.84) (by norm_num)

/-- trditev: KEM-TEK-SS/kemijsko-ravnotezje#p1-q
besedilo: »V celici: $Q = \dfrac{0{,}10}{1{,}0} = 0{,}10$.« -/
theorem p1_q : Kv [(1, 1.0)] [(1, 0.10)] = 0.10 / 1.0 ∧ (0.10 / 1.0 : ℝ) = 0.10 := by constructor <;> norm_num [Kv, zm]

/-- pomozno -/
theorem p1_p {k₁ k₂ : ℝ} (hk : 0 < k₂) (e : Ravnotezje k₁ k₂ [(1, 2.0)] [(1, 0.84)]) : k₁ / k₂ = 0.42 ∧ Desno k₁ k₂ [(1, 1.0)] [(1, 0.10)] := by
  have q := (smer_p hk (poz1 (by norm_num))).2.2.1 e
  have w : k₁ / k₂ = 0.42 := by rw [← q]; norm_num [Kv, zm]
  exact ⟨w, (smer_p hk (poz1 (by norm_num))).1.2 (by rw [w]; norm_num [Kv, zm])⟩

/-- Hitrosti iz epruvete (ravnotežje 2,0 in 0,84), zmes v celici (1,0 in 0,10).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p1-smer
besedilo: »$Q < K$, zato reakcija teče v desno, proti F6P.« -/
theorem p1_smer {k₁ k₂ : ℝ} (hk : 0 < k₂) (e : Ravnotezje k₁ k₂ [(1, 2.0)] [(1, 0.84)]) : Kv [(1, 1.0)] [(1, 0.10)] < k₁ / k₂ ∧ Desno k₁ k₂ [(1, 1.0)] [(1, 0.10)] :=
  ⟨by rw [(p1_p hk e).1]; norm_num [Kv, zm], (p1_p hk e).2⟩

example := p1_smer (k₁ := 0.42) (k₂ := 1) one_pos (by norm_num [Ravnotezje, zm])

/-- trditev: KEM-TEK-SS/kemijsko-ravnotezje#p1-odgovor
besedilo: »$K = 0{,}42$. V celici nastaja F6P, ker ga naslednji korak glikolize sproti porablja in ravnotežje nikoli ni doseženo.« -/
theorem p1_odgovor {k₁ k₂ : ℝ} (hk : 0 < k₂) (e : Ravnotezje k₁ k₂ [(1, 2.0)] [(1, 0.84)]) : k₁ / k₂ = 0.42 ∧ Desno k₁ k₂ [(1, 1.0)] [(1, 0.10)] := p1_p hk e

example := p1_odgovor (k₁ := 0.42) (k₂ := 1) one_pos (by norm_num [Ravnotezje, zm])

/-! ## Primer 2: ester -/

/-- Izraz za K pri kislina + etanol ⇌ ester + voda (vsi koeficienti 1) v ravnotežju.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-obrazec
besedilo: »$K = \dfrac{[\mathrm{ester}]\,[\mathrm{H_2O}]}{[\mathrm{kislina}]\,[\mathrm{etanol}]}$« -/
theorem p2_obrazec {k₁ k₂ k e s w : ℝ} (hk : 0 < k₂) (h1 : 0 < k) (h2 : 0 < e) : Ravnotezje k₁ k₂ [(1, k), (1, e)] [(1, s), (1, w)] ↔ k₁ / k₂ = s * w / (k * e) := by
  rw [(smer_p hk (poz2 h1 h2)).2.2, Kv, zm2, zm2, eq_comm]; norm_num

example := p2_obrazec (k₁ := 4) (k₂ := 1) (k := 1) (e := 1) (s := 2) (w := 2) one_pos one_pos one_pos

/-- Iz ohranitve atomov C, H in O (CH₃COOH, C₂H₅OH, CH₃COOC₂H₅, H₂O) z začetnima 1,00 in 2,00 mol: ob x mol estra je tudi vode x, kisline 1,00 − x, etanola 2,00 − x.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-tabela
besedilo: »| ravnotežje | $1{,}00 - x$ | $2{,}00 - x$ | $x$ |« -/
theorem p2_tabela {k e s w x : ℝ} (hC : 2 * k + 2 * e + 4 * s = 2 * 1.00 + 2 * 2.00) (hH : 4 * k + 6 * e + 8 * s + 2 * w = 4 * 1.00 + 6 * 2.00) (hO : 2 * k + e + 2 * s + w = 2 * 1.00 + 2.00)
    (hx : s = x) : k = 1.00 - x ∧ e = 2.00 - x ∧ s = x ∧ w = x := by
  refine ⟨?_, ?_, hx, ?_⟩ <;> linarith

example := p2_tabela (k := 1) (e := 2) (s := 0) (w := 0) (x := 0) (by norm_num) (by norm_num) (by norm_num) rfl

/-- pomozno -/
theorem p2_v {k e s w V : ℝ} (hV : 0 < V) : Kv [(1, k / V), (1, e / V)] [(1, s / V), (1, w / V)] = s * w / (k * e) := by
  rw [Kv, zm2, zm2]; simp only [pow_one]
  rw [div_mul_div_comm, div_mul_div_comm, div_div_div_cancel_right₀ (mul_pos hV hV).ne']

/-- Koncentracije n/V: prostornina se pokrajša.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-prostornina
besedilo: »Vsako koncentracijo dobimo kot $\frac{n}{V}$. Zgoraj in spodaj sta po dva $V$, zato se prostornina pokrajša in lahko računamo kar z množinami.« -/
theorem p2_prostornina {k e s w V : ℝ} (hV : 0 < V) : Kv [(1, k / V), (1, e / V)] [(1, s / V), (1, w / V)] = Kv [(1, k), (1, e)] [(1, s), (1, w)] := by
  rw [p2_v hV, Kv, zm2, zm2]; simp only [pow_one]

example := p2_prostornina (k := 1) (e := 1) (s := 1) (w := 1) (V := 2) (by norm_num)

/-- Enačba za x iz K = 4,00 in množin v prostornini V.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-enacba
besedilo: »$$\frac{x^2}{(1{,}00 - x)(2{,}00 - x)} = 4{,}00$$« -/
theorem p2_enacba {x V : ℝ} (hV : 0 < V) : Kv [(1, (1.00 - x) / V), (1, (2.00 - x) / V)] [(1, x / V), (1, x / V)] = 4.00 ↔ x ^ 2 / ((1.00 - x) * (2.00 - x)) = 4.00 := by
  rw [p2_v hV, sq]

example := p2_enacba (x := 0) (V := 1) one_pos

/-- pomozno -/
theorem p2_ulomek {x : ℝ} (h1 : x ≠ 1) (h2 : x ≠ 2) : x ^ 2 / ((1.00 - x) * (2.00 - x)) = 4.00 ↔ x ^ 2 = 4 * (2 - 3 * x + x ^ 2) := by
  have a : (1.00 - x) * (2.00 - x) ≠ 0 := mul_ne_zero (by norm_num; exact sub_ne_zero.2 h1.symm) (by norm_num; exact sub_ne_zero.2 h2.symm)
  rw [div_eq_iff a]; constructor <;> intro h <;> linarith

/-- Množenje z imenovalcem (x ≠ 1, x ≠ 2) in zmnožek oklepajev.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-uredimo
besedilo: »Odpravimo ulomek in uredimo: $x^2 = 4(2 - 3x + x^2)$, torej« -/
theorem p2_uredimo {x : ℝ} (h1 : x ≠ 1) (h2 : x ≠ 2) : x ^ 2 / ((1.00 - x) * (2.00 - x)) = 4.00 ↔ x ^ 2 = 4 * (2 - 3 * x + x ^ 2) := p2_ulomek h1 h2

example := p2_uredimo (x := 0) (by norm_num) (by norm_num)

/-- Urejena kvadratna enačba, enakovredna ulomku.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-kvadratna
besedilo: »$$3x^2 - 12x + 8 = 0$$« -/
theorem p2_kvadratna {x : ℝ} (h1 : x ≠ 1) (h2 : x ≠ 2) : x ^ 2 / ((1.00 - x) * (2.00 - x)) = 4.00 ↔ 3 * x ^ 2 - 12 * x + 8 = 0 := by
  rw [p2_ulomek h1 h2]; constructor <;> intro h <;> linarith

example := p2_kvadratna (x := 0) (by norm_num) (by norm_num)

/-- pomozno -/
theorem k48 : 6.928 < √48 ∧ √48 < 6.929 := koren_m (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem p2_koreni (x : ℝ) : 3 * x ^ 2 - 12 * x + 8 = 0 ↔ x = (12 - √48) / 6 ∨ x = (12 + √48) / 6 := by
  have s := Real.sq_sqrt (show (0 : ℝ) ≤ 48 by norm_num)
  generalize √48 = r at *
  constructor
  · intro h
    have : (6 * x - 12 + r) * (6 * x - 12 - r) = 0 := by linear_combination 12 * h - s
    rcases mul_eq_zero.1 this with z | z
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> linear_combination s / 12

/-- Obe rešitvi; druga presega 1 mol kisline.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-resitvi
besedilo: »Rešitvi sta $x = \frac{12 \pm \sqrt{48}}{6}$: $x_1 \approx 0{,}845$ in $x_2 \approx 3{,}15$. Druga ni mogoča, ker bi porabili več kisline, kot je imamo.« -/
theorem p2_resitvi : (∀ x : ℝ, 3 * x ^ 2 - 12 * x + 8 = 0 ↔ x = (12 - √48) / 6 ∨ x = (12 + √48) / 6) ∧ |(12 - √48) / 6 - 0.845| < 0.0005 ∧ |(12 + √48) / 6 - 3.15| < 0.005 ∧
    1.00 < (12 + √48) / 6 := by
  have k := k48
  refine ⟨p2_koreni, ?_, ?_, by linarith [k.1]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2]

/-- Ravnotežna množina estra (x < 1 mol kisline); z 1 mol obeh reaktantov (y < 1) natanko 2/3 mol, kar je manj.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p2-odgovor
besedilo: »v ravnotežju je $0{,}845\,\mathrm{mol}$ estra. Z enako množino obeh reaktantov bi dobili le $\frac{2}{3}\,\mathrm{mol}$« -/
theorem p2_odgovor {x y V : ℝ} (hV : 0 < V) (h1 : x < 1) (e : Kv [(1, (1.00 - x) / V), (1, (2.00 - x) / V)] [(1, x / V), (1, x / V)] = 4.00) (g1 : y < 1)
    (e' : Kv [(1, (1.00 - y) / V), (1, (1.00 - y) / V)] [(1, y / V), (1, y / V)] = 4.00) : |x - 0.845| < 0.0005 ∧ y = 2 / 3 ∧ y < x := by
  have k := k48
  rw [p2_enacba hV, p2_kvadratna h1.ne (by linarith), p2_koreni] at e
  have q : |x - 0.845| < 0.0005 := by
    rcases e with e | e
    · rw [e]; exact p2_resitvi.2.1
    · linarith [k.1]
  have gg : 0 < 1.00 - y := by norm_num; linarith
  rw [p2_v hV, div_eq_iff (mul_pos gg gg).ne'] at e'
  have w : (3 * y - 2) * (y - 2) = 0 := by norm_num at e'; linarith
  have r : y = 2 / 3 := by rcases mul_eq_zero.1 w with z | z <;> linarith
  exact ⟨q, r, by linarith [(abs_lt.1 q).1]⟩

/-- pomozno -/
theorem p2_w : 0 < (12 - √48) / 6 ∧ (12 - √48) / 6 < 1 ∧ Kv [(1, (1.00 - (12 - √48) / 6) / 1), (1, (2.00 - (12 - √48) / 6) / 1)] [(1, (12 - √48) / 6 / 1), (1, (12 - √48) / 6 / 1)] = 4.00 := by
  have k := k48
  have a : (12 - √48) / 6 < 1 := by linarith [k.1]
  exact ⟨by linarith [k.2], a, (p2_enacba one_pos).2 ((p2_kvadratna a.ne (by linarith)).2 ((p2_koreni _).2 (Or.inl rfl)))⟩

example := p2_odgovor (y := 2 / 3) one_pos p2_w.2.1 p2_w.2.2 (by norm_num) (by norm_num [Kv, zm])

/-! ## Primer 3: ogljikov monoksid -/

/-- pomozno -/
theorem p3_p {K c o pc po : ℝ} (ho : 0 < o) (h1 : 0 < pc) (h2 : 0 < po) : K = Kv [(1, o), (1, pc)] [(1, c), (1, po)] ↔ c / o = K * (pc / po) := by
  rw [Kv, zm2, zm2]; simp only [pow_one]
  constructor
  · rintro rfl; field_simp
  · intro h; rw [show c = K * (pc / po) * o by rw [← h]; field_simp]; field_simp

/-- c = [HbCO], o = [HbO₂]: iz izraza za K (vse količine pozitivne) razmerje oblik hemoglobina, in obratno.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p3-obrazec
besedilo: »$\dfrac{[\mathrm{HbCO}]}{[\mathrm{HbO_2}]} = K\,\dfrac{p(\mathrm{CO})}{p(\mathrm{O_2})}$« -/
theorem p3_obrazec {K c o pc po : ℝ} (ho : 0 < o) (h1 : 0 < pc) (h2 : 0 < po) : K = Kv [(1, o), (1, pc)] [(1, c), (1, po)] ↔ c / o = K * (pc / po) := p3_p ho h1 h2

example := p3_obrazec (K := 1) (c := 1) (o := 1) (pc := 1) (po := 1) one_pos one_pos one_pos

/-- pomozno -/
theorem p3_r {c o : ℝ} (ho : 0 < o) (e : 230 = Kv [(1, o), (1, 0.010)] [(1, c), (1, 14)]) : c / o = 230 * (0.010 / 14) := (p3_p ho (by norm_num) (by norm_num)).1 e

/-- pomozno -/
theorem p3_w : (230 : ℝ) = Kv [(1, 1), (1, 0.010)] [(1, 230 * (0.010 / 14)), (1, 14)] := by norm_num [Kv, zm]

/-- trditev: KEM-TEK-SS/kemijsko-ravnotezje#p3-razmerje
besedilo: »$\dfrac{[\mathrm{HbCO}]}{[\mathrm{HbO_2}]} = 230 \cdot \dfrac{0{,}010}{14} \approx 0{,}164$.« -/
theorem p3_razmerje {c o : ℝ} (ho : 0 < o) (e : 230 = Kv [(1, o), (1, 0.010)] [(1, c), (1, 14)]) : c / o = 230 * (0.010 / 14) ∧ |c / o - 0.164| < 0.0005 := by
  refine ⟨p3_r ho e, ?_⟩
  rw [p3_r ho e, abs_lt]; constructor <;> norm_num

example := p3_razmerje one_pos p3_w

/-- Na 1000 molekul HbO₂ je (na celo število) 164 molekul HbCO.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p3-tisoc
besedilo: »Na vsakih $1000$ molekul $\mathrm{HbO_2}$ je torej $164$ molekul HbCO« -/
theorem p3_tisoc {c o : ℝ} (ho : 0 < o) (e : 230 = Kv [(1, o), (1, 0.010)] [(1, c), (1, 14)]) (h : o = 1000) : |c - 164| < 0.5 := by
  have r := p3_r ho e
  rw [h, div_eq_iff (by norm_num)] at r
  rw [r, abs_lt]; constructor <;> norm_num

example := p3_tisoc (o := 1000) (c := 1000 * (230 * (0.010 / 14))) (by norm_num) (by norm_num [Kv, zm]) rfl

/-- Delež c/(c + o) = r/(1 + r) za r = c/o; 0,141 je okoli 14 %.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p3-delez
besedilo: »Delež je $\dfrac{0{,}164}{1 + 0{,}164} \approx 0{,}141$, torej okoli $14\,\%$« -/
theorem p3_delez {c o : ℝ} (hc : 0 < c) (ho : 0 < o) (e : 230 = Kv [(1, o), (1, 0.010)] [(1, c), (1, 14)]) : c / (c + o) = c / o / (1 + c / o) ∧ |(0.164 / (1 + 0.164) : ℝ) - 0.141| < 0.0005 ∧
    |c / (c + o) - 0.141| < 0.0005 ∧ |c / (c + o) - 0.14| < 0.005 := by
  have q : c / (c + o) = c / o / (1 + c / o) := by field_simp; ring
  refine ⟨q, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num
  all_goals rw [q, p3_r ho e, abs_lt]; constructor <;> norm_num

example := p3_delez (by norm_num) one_pos p3_w

/-- Iz ravnotežja z večjim p(O₂) postane Q > K, reakcija teče v levo (HbCO razpada).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#p3-kisik
besedilo: »Velik $p(\mathrm{O_2})$ premakne ravnotežje v levo« -/
theorem p3_kisik {k₁ k₂ o pc c po po' : ℝ} (hk : 0 < k₂) (ho : 0 < o) (h1 : 0 < pc) (hc : 0 < c) (e : Ravnotezje k₁ k₂ [(1, o), (1, pc)] [(1, c), (1, po)]) (h : po < po') :
    Kv [(1, o), (1, pc)] [(1, c), (1, po)] < Kv [(1, o), (1, pc)] [(1, c), (1, po')] ∧ Levo k₁ k₂ [(1, o), (1, pc)] [(1, c), (1, po')] := by
  have p := poz2 (a := 1) (b := 1) ho h1
  have q := (smer_p hk p).2.2.1 e
  have w : Kv [(1, o), (1, pc)] [(1, c), (1, po)] < Kv [(1, o), (1, pc)] [(1, c), (1, po')] := by
    have z := zm_poz p
    unfold Kv; rw [zm2 1 1 c, zm2 1 1 c]; simp only [pow_one]
    exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left h hc) z
  exact ⟨w, (smer_p hk p).2.1.2 (by rw [← q]; exact w)⟩

example := p3_kisik (k₁ := 1) (k₂ := 1) (o := 1) (pc := 1) (c := 1) (po := 1) (po' := 2) one_pos one_pos one_pos one_pos rfl (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pri HI (1,00 mol/L obeh reaktantov, K = 54,3) je produkta 7,37-krat, na celo število sedemkrat toliko kot vsakega reaktanta; pri A ⇌ B enaki koncentraciji pomenita K = 1, in obratno.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#napaka-enake
besedilo: »Pri HI je v ravnotežju sedemkrat več produkta kot vsakega reaktanta. Enake koncentracije bi pri reakciji tipa $\mathrm{A \rightleftharpoons B}$ pomenile $K = 1$« -/
theorem napaka_enake {x A B : ℝ} (h1 : x < 1.00) (h0 : 0 < x) (e : Kv [(1, 1.00 - x), (1, 1.00 - x)] [(2, 2 * x)] = 54.3) (hA : 0 < A) : |2 * x / (1.00 - x) - 7| < 0.5 ∧
    (A = B ↔ Kv [(1, A)] [(1, B)] = 1) := by
  have k := k543
  constructor
  · rw [(hi_resitev h1 h0 e).1, abs_lt]; constructor <;> linarith [k.1, k.2]
  · rw [Kv, zm1, zm1, pow_one, pow_one, div_eq_one_iff_eq hA.ne', eq_comm]

example := napaka_enake (A := 1) (B := 1) ((hi_prica (c := 1.00) (by norm_num)).1) ((hi_prica (c := 1.00) (by norm_num)).2.1) ((hi_prica (c := 1.00) (by norm_num)).2.2) one_pos

/-- Koncentracije n/V: izraz z množinami je za vsako prostornino enak izrazu s koncentracijami natanko tedaj, ko je vsota potenc v števcu in imenovalcu enaka; pri N₂O₄ ⇌ 2 NO₂ (1 in 2) ni.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#napaka-mnozine
besedilo: »Prostornina se pokrajša le, če je potenc v števcu in imenovalcu enako. Pri $\mathrm{N_2O_4 \rightleftharpoons 2\,NO_2}$ se ne« -/
theorem napaka_mnozine {r p : List (ℕ × ℝ)} (hr : Poz r) (hp : Poz p) : ((∀ V : ℝ, 0 < V → Kv (skal V⁻¹ r) (skal V⁻¹ p) = Kv r p) ↔ red p = red r) ∧
    ∀ N M : ℝ, 0 < N → 0 < M → Kv (skal (2 : ℝ)⁻¹ [(1, N)]) (skal (2 : ℝ)⁻¹ [(2, M)]) ≠ Kv [(1, N)] [(2, M)] := by
  have a := zm_poz hr
  have b := zm_poz hp
  constructor
  · constructor
    · intro h
      have h := h 2 two_pos
      rw [Kv, Kv, zm_skal, zm_skal, div_eq_div_iff (by positivity) a.ne'] at h
      have z : ((2 : ℝ)⁻¹ ^ red p - (2 : ℝ)⁻¹ ^ red r) * (zm p * zm r) = 0 := by linear_combination h
      rcases mul_eq_zero.1 z with z | z
      · exact pow_right_injective₀ (by norm_num) (by norm_num) (sub_eq_zero.1 z)
      · exact absurd z (mul_pos b a).ne'
    · intro h V hV
      rw [Kv, Kv, zm_skal, zm_skal, h, mul_div_mul_left _ _ (pow_pos (inv_pos.2 hV) _).ne']
  · intro N M hN hM h
    simp only [Kv, skal, zm, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, pow_one] at h
    rw [div_eq_div_iff (by positivity) hN.ne'] at h
    have : 0 < M ^ 2 * N := by positivity
    nlinarith

example := (napaka_mnozine (r := [(1, 1), (1, 1)]) (p := [(2, 1)]) (poz2 one_pos one_pos) (poz1 one_pos)).2 1 1 one_pos one_pos

/-- trditev: KEM-TEK-SS/kemijsko-ravnotezje#povzetek-pravila
besedilo: »Obrnjena enačba ima $\frac{1}{K}$, podvojena $K^2$, vsota enačb produkt konstant.« -/
theorem povzetek_pravila : (∀ r p, Kv p r = 1 / Kv r p) ∧ (∀ r p, Kv (r.map fun q => (2 * q.1, q.2)) (p.map fun q => (2 * q.1, q.2)) = Kv r p ^ 2) ∧
    ∀ r p r' p', Kv (r ++ r') (p ++ p') = Kv r p * Kv r' p' := pravila_p

/-- Za poljubno reakcijo s pozitivnimi koncentracijami reaktantov, K = k₁/k₂.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#povzetek-smer
besedilo: »$Q$ s trenutnimi koncentracijami: $Q < K$ teče v desno, $Q > K$ v levo.« -/
theorem povzetek_smer {k₁ k₂ : ℝ} {r p : List (ℕ × ℝ)} (hk : 0 < k₂) (hr : Poz r) : (Desno k₁ k₂ r p ↔ Kv r p < k₁ / k₂) ∧ (Levo k₁ k₂ r p ↔ k₁ / k₂ < Kv r p) :=
  ⟨(smer_p hk hr).1, (smer_p hk hr).2.1⟩

example := povzetek_smer (k₁ := 1) (k₂ := 1) (r := [(1, 1)]) (p := [(1, 1)]) one_pos (poz1 one_pos)

/-! ## Preveri se -/

/-- Delež produkta pri A ⇌ B raste s K; obratna reakcija ima 1/0,42 ≈ 2,4, med 0,42 in 4 (in 0,05 je pod 0,42).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-vrstni-red
besedilo: »Delež produkta raste s $K$. Obratna reakcija ima $K = \frac{1}{0{,}42} \approx 2{,}4$, zato je med $0{,}42$ in $4$.« -/
theorem kviz_vrstni_red {A B A' B' : ℝ} (hA : 0 < A) (hB : 0 < B) (hA' : 0 < A') (hB' : 0 < B') : (B / (A + B) < B' / (A' + B') ↔ Kv [(1, A)] [(1, B)] < Kv [(1, A')] [(1, B')]) ∧
    (Kv [(1, A)] [(1, B)] = 0.42 → Kv [(1, B)] [(1, A)] = 1 / 0.42) ∧ |(1 / 0.42 : ℝ) - 2.4| < 0.05 ∧ (0.05 : ℝ) < 0.42 ∧ (0.42 : ℝ) < 1 / 0.42 ∧ (1 / 0.42 : ℝ) < 4 := by
  refine ⟨?_, fun h => by rw [pravila_p.1, h], by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num, by norm_num⟩
  simp only [Kv, zm1, pow_one]
  rw [div_lt_div_iff₀ (by positivity) (by positivity), div_lt_div_iff₀ hA hA']
  constructor <;> intro h <;> linarith

example := (kviz_vrstni_red (A := 1) (B := 0.42) (A' := 1) (B' := 1) one_pos (by norm_num) one_pos one_pos).2.1 (by norm_num [Kv, zm])

/-- pomozno -/
theorem k_hi {x : ℝ} (h1 : x < 0.500) (h0 : 0 < x) (e : Kv [(1, 0.500 - x), (1, 0.500 - x)] [(2, 2 * x)] = 54.3) : |2 * x / (0.500 - x) - 7.37| < 0.005 ∧ |x - 0.393| < 0.0005 ∧
    |2 * x - 0.787| < 0.0005 ∧ |0.500 - x - 0.107| < 0.0005 := by
  have k := k543
  have m := hi_meje
  have r := hi_resitev h1 h0 e
  rw [r.1]
  have r := r.2
  generalize √54.3 / (2 + √54.3) = y at *
  norm_num at r
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, m.1, m.2]

/-- Vrednost 0,393 je x (poraba H₂), ne 2x = [HI].
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-x
besedilo: »To je $x$. HI nastaja z dvojnim koeficientom, zato je $[\mathrm{HI}] = 2x$.« -/
theorem kviz_x {x : ℝ} (h1 : x < 0.500) (h0 : 0 < x) (e : Kv [(1, 0.500 - x), (1, 0.500 - x)] [(2, 2 * x)] = 54.3) : |x - 0.393| < 0.0005 ∧ 0.393 + 0.3 < 2 * x := by
  have r := k_hi h1 h0 e
  exact ⟨r.2.1, by linarith [(abs_lt.1 r.2.2.1).1]⟩

example := kviz_x ((hi_prica (c := 0.500) (by norm_num)).1) ((hi_prica (c := 0.500) (by norm_num)).2.1) ((hi_prica (c := 0.500) (by norm_num)).2.2)

/-- Vrednost 0,107 je 0,500 − x.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-ostanek
besedilo: »To je ravnotežna koncentracija $\mathrm{H_2}$ ali $\mathrm{I_2}$, ne HI.« -/
theorem kviz_ostanek {x : ℝ} (h1 : x < 0.500) (h0 : 0 < x) (e : Kv [(1, 0.500 - x), (1, 0.500 - x)] [(2, 2 * x)] = 54.3) : |0.500 - x - 0.107| < 0.0005 ∧ 0.107 < 2 * x := by
  have r := k_hi h1 h0 e
  exact ⟨r.2.2.2, by linarith [(abs_lt.1 r.2.2.1).1]⟩

example := kviz_ostanek ((hi_prica (c := 0.500) (by norm_num)).1) ((hi_prica (c := 0.500) (by norm_num)).2.1) ((hi_prica (c := 0.500) (by norm_num)).2.2)

/-- Iz ravnotežne enačbe (0 < x < 0,500) koren, x in [HI].
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-hi
besedilo: »Iz $\frac{(2x)^2}{(0{,}500 - x)^2} = 54{,}3$ sledi $\frac{2x}{0{,}500 - x} \approx 7{,}37$, torej $x \approx 0{,}393\,\mathrm{mol/L}$ in $[\mathrm{HI}] = 2x \approx 0{,}787\,\mathrm{mol/L}$.« -/
theorem kviz_hi {x : ℝ} (h1 : x < 0.500) (h0 : 0 < x) (e : (2 * x) ^ 2 / (0.500 - x) ^ 2 = 54.3) : |2 * x / (0.500 - x) - 7.37| < 0.005 ∧ |x - 0.393| < 0.0005 ∧ |2 * x - 0.787| < 0.0005 := by
  have r := k_hi h1 h0 (by rw [Kv, zm1, zm2, ← e]; ring)
  exact ⟨r.1, r.2.1, r.2.2.1⟩

example := kviz_hi ((hi_prica (c := 0.500) (by norm_num)).1) ((hi_prica (c := 0.500) (by norm_num)).2.1) hi_w

/-- Brez kvadrata dobiš 0,120/0,040 = 3 namesto 0,36.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-kvadrat
besedilo: »Pozabil si kvadrirati $[\mathrm{NO_2}]$: koeficient 2 je potenca.« -/
theorem kviz_kvadrat : (0.120 / 0.040 : ℝ) = 3 ∧ Kv [(1, 0.040)] [(2, 0.120)] = 0.36 ∧ (3 : ℝ) ≠ 0.36 := by
  refine ⟨by norm_num, by norm_num [Kv, zm], by norm_num⟩

/-- Obrnjeni ulomek je 1/0,36 ≈ 2,78.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-obrnjen
besedilo: »Obrnil si ulomek: produkt je v števcu.« -/
theorem kviz_obrnjen : |Kv [(2, 0.120)] [(1, 0.040)] - 2.78| < 0.005 ∧ Kv [(2, 0.120)] [(1, 0.040)] ≠ Kv [(1, 0.040)] [(2, 0.120)] := by
  rw [abs_lt]; refine ⟨⟨?_, ?_⟩, ?_⟩ <;> norm_num [Kv, zm]

/-- Z začetno koncentracijo 0,100 dobiš 0,144 namesto 0,36.
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-zacetna
besedilo: »Vstavil si začetno koncentracijo $\mathrm{N_2O_4}$ namesto ravnotežne.« -/
theorem kviz_zacetna : Kv [(1, 0.100)] [(2, 0.120)] = 0.144 ∧ (0.144 : ℝ) ≠ Kv [(1, 0.040)] [(2, 0.120)] := by constructor <;> norm_num [Kv, zm]

/-- Ravnotežni koncentraciji ustrezata razpadu x = 0,060 od začetnih 0,100 (nastane 2x NO₂).
trditev: KEM-TEK-SS/kemijsko-ravnotezje#kviz-no2
besedilo: »$K = \frac{[\mathrm{NO_2}]^2}{[\mathrm{N_2O_4}]} = \frac{0{,}120^2}{0{,}040} = 0{,}36\,\mathrm{mol/L}$.« -/
theorem kviz_no2 : Kv [(1, 0.040)] [(2, 0.120)] = 0.120 ^ 2 / 0.040 ∧ (0.120 ^ 2 / 0.040 : ℝ) = 0.36 ∧ (0.120 : ℝ) = 2 * (0.100 - 0.040) := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Kv, zm]

end Evklid.Lekcije.KEM_TEK_SS.KemijskoRavnotezje
