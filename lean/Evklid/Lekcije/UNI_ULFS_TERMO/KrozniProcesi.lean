/-
vir: content/lessons/UNI-ULFS-TERMO/krozni-procesi.md
sha256: 92ded786bb251ce854cf3f818001fec1cd55c2cf7ecb232b89bc04e6e70b779d
Model: temperature so v kelvinih, energije v kJ/kg, tlaki v barih (razen kjer izrek piše kPa), prostornine v poljubni isti enoti. Delovna snov je idealni plin s stalnima c_p in c_v; adiabata je
T·V^(κ−1) = konst. oziroma T·p^((1−κ)/κ) = konst. (`adiabata`: izpeljano iz prvega zakona za adiabatno spremembo). Ottov, Dieslov in Joulov proces so strukture z enačbami adiabat, izohor
in izobar, izkoristek je w/q_dov z w = q_dov − q_odv. κ = 1,4 je po lekciji zapisana vrednost; c_p/c_v = 1,005/0,718 je 1,3997, zato se računi s c_p in c_v od obrazcev s κ minimalno
razlikujejo. V lekciji zapisane zaokrožene vrednosti z »=« so tu meje pol enote zadnjega mesta; kjer se zaokroževanje po korakih nabere, izrek mejo zapiše. Vrednosti iz parnih tabel so podatki.
Ni v Leanu: Carnotova meja iz drugega zakona, opisi strojev in naprav, klenkanje in samovžig, da so pravi stroji blizu idealnim procesom, diagram p–V, uporaba v stroki, izboljšave elektrarn, notranji
izkoristek, primerjava elektrarn, kateri proces opisuje letalski motor, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFS_TERMO.KrozniProcesi

open Real Set Finset

/-! ## Orodje: potence -/

/-- Meje za x^e z e = m/n iz celih potenc.
pomozno -/
theorem pw {x a b l h e : ℝ} (m n : ℕ) (_hn : n ≠ 0) (he : e * n = m) (ha : 0 < a) (h1 : a ≤ x) (h2 : x ≤ b) (hh : 0 < h) (h3 : l ^ n < a ^ m) (h4 : b ^ m < h ^ n) : l < x ^ e ∧ x ^ e < h := by
  have x0 : 0 < x := ha.trans_le h1
  have k : (x ^ e) ^ n = x ^ m := by rw [← rpow_natCast, ← rpow_mul x0.le, he, rpow_natCast]
  have p : 0 < x ^ e := rpow_pos_of_pos x0 e
  exact ⟨lt_of_pow_lt_pow_left₀ n p.le (h3.trans_le (by rw [k]; exact pow_le_pow_left₀ ha.le h1 m)),
    lt_of_pow_lt_pow_left₀ n hh.le (lt_of_le_of_lt (by rw [k]; exact pow_le_pow_left₀ x0.le h2 m) h4)⟩

/-- pomozno -/
theorem p8 : 2.29739 < (8 : ℝ) ^ (0.4 : ℝ) ∧ (8 : ℝ) ^ (0.4 : ℝ) < 2.2974 := pw (a := 8) (b := 8) 2 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem p9 : 2.40822 < (9 : ℝ) ^ (0.4 : ℝ) ∧ (9 : ℝ) ^ (0.4 : ℝ) < 2.40823 := pw (a := 9) (b := 9) 2 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem p10 : 2.51188 < (10 : ℝ) ^ (0.4 : ℝ) ∧ (10 : ℝ) ^ (0.4 : ℝ) < 2.51189 := pw (a := 10) (b := 10) 2 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem p11 : 2.60949 < (11 : ℝ) ^ (0.4 : ℝ) ∧ (11 : ℝ) ^ (0.4 : ℝ) < 2.6095 := pw (a := 11) (b := 11) 2 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem p18 : 3.17767 < (18 : ℝ) ^ (0.4 : ℝ) ∧ (18 : ℝ) ^ (0.4 : ℝ) < 3.17768 := pw (a := 18) (b := 18) 2 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem j10 : 1.93069 < (10 : ℝ) ^ (2 / 7 : ℝ) ∧ (10 : ℝ) ^ (2 / 7 : ℝ) < 1.9307 := pw (a := 10) (b := 10) 2 7 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
/-- Potenca z eksponentom, zaokroženim na 0,2857.
pomozno -/
theorem j10z : 1.9306 < (10 : ℝ) ^ (0.2857 : ℝ) ∧ (10 : ℝ) ^ (0.2857 : ℝ) < 1.9307 := by
  have a := j10
  have b : (10 : ℝ) ^ (0.2857 : ℝ) < 10 ^ (2 / 7 : ℝ) := rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)
  have c := pw (x := (10 : ℝ)) (a := 10) (b := 10) (l := 1) (h := 1.39) (e := 1 / 7) 1 7 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
  have d : ((10 : ℝ) ^ (1 / 7 : ℝ)) ^ (1 / 10000 : ℝ) ≤ 1 + 1 / 10000 * ((10 : ℝ) ^ (1 / 7 : ℝ) - 1) := by
    have := rpow_one_add_le_one_add_mul_self (s := (10 : ℝ) ^ (1 / 7 : ℝ) - 1) (p := 1 / 10000) (by linarith) (by norm_num) (by norm_num)
    rwa [add_sub_cancel] at this
  have e : (10 : ℝ) ^ (2 / 7 : ℝ) = 10 ^ (0.2857 : ℝ) * ((10 : ℝ) ^ (1 / 7 : ℝ)) ^ (1 / 10000 : ℝ) := by
    rw [← rpow_mul (by norm_num), ← rpow_add (by norm_num)]; norm_num
  have q : 0 < (10 : ℝ) ^ (0.2857 : ℝ) := by positivity
  have r : (10 : ℝ) ^ (2 / 7 : ℝ) ≤ 10 ^ (0.2857 : ℝ) * 1.000039 := by rw [e]; exact mul_le_mul_of_nonneg_left (by norm_num at c d ⊢; linarith) q.le
  exact ⟨by linarith, by linarith⟩

/-- pomozno -/
theorem meja {x a e : ℝ} (h1 : a - e ≤ x) (h2 : x ≤ a + e) : |x - a| ≤ e := abs_le.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem ulomek {x y : ℝ} (hy : 0 < y) (a e : ℝ) (h1 : (a - e) * y ≤ x) (h2 : x ≤ (a + e) * y) : |x / y - a| ≤ e :=
  meja ((le_div_iff₀ hy).2 h1) ((div_le_iff₀ hy).2 h2)
/-- Meja za 1 − 1/y.
pomozno -/
theorem izk {y : ℝ} (hy : 0 < y) (a e : ℝ) (h1 : (1 - a - e) * y ≤ 1) (h2 : 1 ≤ (1 - a + e) * y) : |1 - 1 / y - a| ≤ e := by
  have := abs_le.1 (ulomek hy (1 - a) e h1 h2)
  exact meja (by linarith [this.2]) (by linarith [this.1])
/-- pomozno -/
theorem kor {x a b : ℝ} (hb : 0 < b) (h1 : a ^ 2 < x) (h2 : x < b ^ 2) : a < √x ∧ √x < b := ⟨lt_sqrt_of_sq_lt h1, (sqrt_lt' hb).2 h2⟩

/-! ## Orodje: procesi -/

/-- Dve stanji na isti adiabati: razmerje temperatur iz razmerja prostornin.
pomozno -/
theorem adi {T U V W k : ℝ} (hV : 0 < V) (hW : 0 < W) (h : T * V ^ k = U * W ^ k) : U = T * (V / W) ^ k := by
  have := (rpow_pos_of_pos hW k).ne'
  rw [div_rpow hV.le hW.le]; field_simp; linarith

/-- Ottov proces: adiabati 1–2 in 3–4 med prostorninama V₁ > V₂, izohori 2–3 in 4–1; k = κ (kapa), e = ε (kompresijsko razmerje). -/
structure Otto (cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ) : Prop where
  toplota : 0 < cv
  kapa : 1 < k
  vpos : 0 < V₂
  stisk : V₂ < V₁
  razmerje : e = V₁ / V₂
  tpos : 0 < T₁
  segrevanje : T₂ < T₃
  adiabata12 : T₁ * V₁ ^ (k - 1) = T₂ * V₂ ^ (k - 1)
  adiabata34 : T₃ * V₂ ^ (k - 1) = T₄ * V₁ ^ (k - 1)

/-- pomozno -/
theorem otto {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) :
    1 < e ∧ 1 < e ^ (k - 1) ∧ T₂ = T₁ * e ^ (k - 1) ∧ T₃ = T₄ * e ^ (k - 1) ∧ T₃ - T₂ = e ^ (k - 1) * (T₄ - T₁) ∧ T₁ < T₄ := by
  have h1 := c.vpos.trans c.stisk
  have he : 1 < e := by rw [c.razmerje]; exact (one_lt_div c.vpos).2 c.stisk
  have p : 1 < e ^ (k - 1) := one_lt_rpow he (by linarith [c.kapa])
  have a : T₂ = T₁ * e ^ (k - 1) := by rw [c.razmerje]; exact adi h1 c.vpos c.adiabata12
  have b : T₃ = T₄ * e ^ (k - 1) := by rw [c.razmerje]; exact adi h1 c.vpos c.adiabata34.symm
  have s := c.segrevanje
  rw [a, b] at s
  exact ⟨he, p, a, b, by rw [a, b]; ring, lt_of_mul_lt_mul_right s (by linarith)⟩

/-- Izkoristek Ottovega procesa.
pomozno -/
theorem otto_i {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) : (cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) = 1 - 1 / e ^ (k - 1) := by
  obtain ⟨-, p, -, -, d, l⟩ := otto c
  have h1 := c.toplota.ne'; have h2 : T₄ - T₁ ≠ 0 := by linarith
  have h3 : e ^ (k - 1) ≠ 0 := by linarith
  rw [d]; field_simp

/-- pomozno -/
theorem otto_z {cv k e T₁ T₂ T₃ T₄ : ℝ} (h1 : 0 < cv) (h2 : 1 < k) (h3 : 1 < e) (h4 : 0 < T₁) (h5 : T₂ < T₃) (a : T₂ = T₁ * e ^ (k - 1)) (b : T₃ = T₄ * e ^ (k - 1)) :
    Otto cv k e T₁ T₂ T₃ T₄ e 1 where
  toplota := h1
  kapa := h2
  vpos := one_pos
  stisk := h3
  razmerje := by rw [div_one]
  tpos := h4
  segrevanje := h5
  adiabata12 := by rw [one_rpow, a, mul_one]
  adiabata34 := by rw [one_rpow, b, mul_one]

/-- Dieslov proces: adiabata 1–2, izobara 2–3 (V₃/T₃ = V₂/T₂), adiabata 3–4 od V₃ do V₁, izohora 4–1; f = φ (razmerje izobarnega raztezanja). -/
structure Diesel (cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ) : Prop where
  toplota : 0 < cv
  toplotap : 0 < cp
  kapa : 1 < k
  vpos : 0 < V₂
  raztezanje : V₂ < V₃
  stisk : V₃ < V₁
  razmerje : e = V₁ / V₂
  razmerjef : f = V₃ / V₂
  tpos : 0 < T₁
  adiabata12 : T₁ * V₁ ^ (k - 1) = T₂ * V₂ ^ (k - 1)
  izobara : V₃ / T₃ = V₂ / T₂
  tpos3 : 0 < T₃
  adiabata34 : T₃ * V₃ ^ (k - 1) = T₄ * V₁ ^ (k - 1)

/-- pomozno -/
theorem diesel {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) :
    1 < f ∧ 1 < e ^ (k - 1) ∧ T₂ = T₁ * e ^ (k - 1) ∧ T₃ = f * T₂ ∧ T₄ = T₃ * (f / e) ^ (k - 1) ∧ T₄ = T₁ * f ^ k ∧ 0 < T₂ := by
  have h2 := c.vpos; have h3 := h2.trans c.raztezanje; have h1 := h3.trans c.stisk
  have hf : 1 < f := by rw [c.razmerjef]; exact (one_lt_div h2).2 c.raztezanje
  have he : 1 < e := by rw [c.razmerje]; exact (one_lt_div h2).2 (c.raztezanje.trans c.stisk)
  have p : 1 < e ^ (k - 1) := one_lt_rpow he (by linarith [c.kapa])
  have a : T₂ = T₁ * e ^ (k - 1) := by rw [c.razmerje]; exact adi h1 h2 c.adiabata12
  have t2 : 0 < T₂ := by rw [a]; exact mul_pos c.tpos (by linarith)
  have b : T₃ = f * T₂ := by
    have := c.izobara
    rw [div_eq_div_iff c.tpos3.ne' t2.ne'] at this
    rw [c.razmerjef]; field_simp; linarith
  have d : T₄ = T₃ * (f / e) ^ (k - 1) := by
    rw [c.razmerjef, c.razmerje, div_div_div_cancel_right₀ h2.ne']; exact adi h3 h1 c.adiabata34
  refine ⟨hf, p, a, b, d, ?_, t2⟩
  have f0 : 0 < f := by linarith
  have q : f ^ k = f * f ^ (k - 1) := by rw [rpow_sub_one f0.ne']; field_simp
  have p0 : e ^ (k - 1) ≠ 0 := by linarith
  rw [d, b, a, div_rpow f0.le (by linarith), q]; field_simp

/-- pomozno -/
theorem diesel_z {cp cv k e f T₁ T₂ T₃ T₄ : ℝ} (h1 : 0 < cp) (h2 : 0 < cv) (h3 : 1 < k) (h4 : 1 < f) (h5 : f < e) (h6 : 0 < T₁) (a : T₂ = T₁ * e ^ (k - 1)) (b : T₃ = f * T₂)
    (d : T₄ = T₁ * f ^ k) : Diesel cp cv k e f T₁ T₂ T₃ T₄ e 1 f := by
  have f0 : 0 < f := by linarith
  have e0 : 0 < e := by linarith
  have t2 : 0 < T₂ := by rw [a]; positivity
  have q : f ^ k = f * f ^ (k - 1) := by rw [rpow_sub_one f0.ne']; field_simp
  refine ⟨h2, h1, h3, one_pos, h4, h5, by rw [div_one], by rw [div_one], h6, by rw [one_rpow, a, mul_one], by rw [b]; field_simp, by rw [b]; positivity, ?_⟩
  rw [b, d, a, q]; ring

/-- Bernoullijeva neenakost za realni eksponent.
pomozno -/
theorem bern {f k : ℝ} (hf : 1 < f) (hk : 1 < k) : k * (f - 1) < f ^ k - 1 := by
  have := one_add_mul_self_lt_rpow_one_add (s := f - 1) (p := k) (by linarith) (by linarith) hk
  rw [add_sub_cancel] at this; linarith

/-- Izkoristek Dieslovega procesa pri cₚ = κ·cᵥ.
pomozno -/
theorem diesel_i {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) (h : cp = k * cv) :
    (cp * (T₃ - T₂) - cv * (T₄ - T₁)) / (cp * (T₃ - T₂)) = 1 - 1 / e ^ (k - 1) * ((f ^ k - 1) / (k * (f - 1))) := by
  obtain ⟨hf, p, a, b, -, d, -⟩ := diesel c
  have h1 := c.toplota.ne'; have h2 := c.tpos.ne'; have h3 : f - 1 ≠ 0 := by linarith
  have h4 : e ^ (k - 1) ≠ 0 := by linarith
  have h5 : k ≠ 0 := by linarith [c.kapa]
  have x : cp * (T₃ - T₂) = k * cv * (T₁ * e ^ (k - 1) * (f - 1)) := by rw [h, b, a]; ring
  have y : cv * (T₄ - T₁) = cv * (T₁ * (f ^ k - 1)) := by rw [d]; ring
  rw [x, y]; field_simp

/-- Joulov proces: adiabati 1–2 in 3–4 med tlakoma p₁ < p₂, izobari 2–3 in 4–1; r = p₂/p₁. -/
structure Joule (cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ) : Prop where
  toplota : 0 < cp
  kapa : 1 < k
  ppos : 0 < p₁
  stisk : p₁ < p₂
  razmerje : r = p₂ / p₁
  tpos : 0 < T₁
  segrevanje : T₂ < T₃
  adiabata12 : T₁ * p₁ ^ ((1 - k) / k) = T₂ * p₂ ^ ((1 - k) / k)
  adiabata34 : T₃ * p₂ ^ ((1 - k) / k) = T₄ * p₁ ^ ((1 - k) / k)

/-- pomozno -/
theorem joule {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂) :
    1 < r ∧ 1 < r ^ ((k - 1) / k) ∧ T₂ = T₁ * r ^ ((k - 1) / k) ∧ T₃ = T₄ * r ^ ((k - 1) / k) ∧ 0 < T₂ ∧ T₁ < T₄ := by
  have h1 := c.ppos; have h2 := h1.trans c.stisk; have hk := c.kapa
  have hr : 1 < r := by rw [c.razmerje]; exact (one_lt_div c.ppos).2 c.stisk
  have p : 1 < r ^ ((k - 1) / k) := one_lt_rpow hr (div_pos (by linarith) (by linarith))
  have q : (p₁ / p₂) ^ ((1 - k) / k) = r ^ ((k - 1) / k) := by
    rw [c.razmerje, ← inv_div p₂ p₁, inv_rpow (by positivity), ← rpow_neg (by positivity)]; congr 1; ring
  have a : T₂ = T₁ * r ^ ((k - 1) / k) := by rw [← q]; exact adi c.ppos h2 c.adiabata12
  have b : T₃ = T₄ * r ^ ((k - 1) / k) := by rw [← q]; exact adi c.ppos h2 c.adiabata34.symm
  have s := c.segrevanje
  rw [a, b] at s
  exact ⟨hr, p, a, b, by rw [a]; exact mul_pos c.tpos (by linarith), lt_of_mul_lt_mul_right s (by linarith)⟩

/-- pomozno -/
theorem joule_i {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂) :
    (cp * (T₃ - T₂) - cp * (T₄ - T₁)) / (cp * (T₃ - T₂)) = 1 - 1 / r ^ ((k - 1) / k) ∧ 1 - 1 / r ^ ((k - 1) / k) = 1 - T₁ / T₂ := by
  obtain ⟨-, p, a, b, -, l⟩ := joule c
  have h1 := c.toplota.ne'; have h2 := c.tpos.ne'; have h3 : r ^ ((k - 1) / k) ≠ 0 := by linarith
  have h4 : T₄ - T₁ ≠ 0 := by linarith
  refine ⟨?_, by rw [a]; field_simp⟩
  rw [show T₃ - T₂ = (T₄ - T₁) * r ^ ((k - 1) / k) by rw [a, b]; ring]; field_simp

/-- pomozno -/
theorem joule_z {cp k r T₁ T₂ T₃ T₄ : ℝ} (h1 : 0 < cp) (h2 : 1 < k) (h3 : 1 < r) (h4 : 0 < T₁) (h5 : T₂ < T₃) (a : T₂ = T₁ * r ^ ((k - 1) / k)) (b : T₃ = T₄ * r ^ ((k - 1) / k)) :
    Joule cp k r T₁ T₂ T₃ T₄ 1 r := by
  have r0 : 0 < r := by linarith
  have q : r ^ ((k - 1) / k) * r ^ ((1 - k) / k) = 1 := by rw [← rpow_add r0, show (k - 1) / k + (1 - k) / k = 0 by ring, rpow_zero]
  exact ⟨h1, h2, one_pos, h3, by rw [div_one], h4, h5, by rw [one_rpow, a, mul_one, mul_assoc, q, mul_one], by rw [one_rpow, b, mul_one, mul_assoc, q, mul_one]⟩

/-! ## Razlaga: krožni proces in izkoristek -/

/-- Krožni proces iz n sprememb (U funkcija stanja, prvi zakon za vsako spremembo z dovedeno toploto q in oddanim delom a): vsota dela je dovedena minus oddana toplota.
trditev: UNI-ULFS-TERMO/krozni-procesi#krozni-proces
besedilo: »Ker je notranja energija funkcija stanja, je po enem obhodu $\Delta U = 0$. Iz prvega zakona sledi, da je opravljeno delo enako razliki toplot:« -/
theorem krozni_proces (n : ℕ) (U q a : ℕ → ℝ) (h : ∀ i < n, U (i + 1) - U i = q i - a i) (z : U n = U 0) :
    U n - U 0 = 0 ∧ ∑ i ∈ range n, a i = ∑ i ∈ range n, max (q i) 0 - ∑ i ∈ range n, max (-q i) 0 := by
  refine ⟨by rw [z, sub_self], ?_⟩
  have s := Finset.sum_range_sub U n
  rw [Finset.sum_congr rfl fun i hi => h i (Finset.mem_range.1 hi), Finset.sum_sub_distrib, z, sub_self] at s
  rw [← Finset.sum_sub_distrib, show ∑ i ∈ range n, (max (q i) 0 - max (-q i) 0) = ∑ i ∈ range n, q i from
    Finset.sum_congr rfl fun i _ => by rcases le_total (q i) 0 with l | l <;> simp [l]]
  linarith

example := krozni_proces 2 (fun i => if i = 1 then 5 else 3) (fun i => if i = 0 then 7 else -4) (fun i => if i = 0 then 5 else -2)
  (fun i hi => by interval_cases i <;> norm_num) (by norm_num)

/-- Izkoristek w/q_dov pri w = q_dov − q_odv; w iz bilance obhoda dveh toplot (q_dov prejme, q_odv odda, ΔU = 0).
trditev: UNI-ULFS-TERMO/krozni-procesi#izkoristek
besedilo: »$$\eta = \frac{w}{q_\mathrm{dov}} = 1 - \frac{q_\mathrm{odv}}{q_\mathrm{dov}}.$$« -/
theorem izkoristek (qd qo w U : ℝ) (hq : 0 < qd) (h : U - U = qd - qo - w) : w / qd = (qd - qo) / qd ∧ w / qd = 1 - qo / qd := by
  have : w = qd - qo := by linarith
  rw [this]; exact ⟨rfl, by field_simp⟩

example := izkoristek 900 374 526 10 (by norm_num) (by norm_num)

/-- Delo krožnega procesa iz prvega zakona za celoten obhod.
trditev: UNI-ULFS-TERMO/krozni-procesi#delo-obhoda
besedilo: »$$w = q_\mathrm{dov} - q_\mathrm{odv}.$$« -/
theorem delo_obhoda (n : ℕ) (U q a : ℕ → ℝ) (h : ∀ i < n, U (i + 1) - U i = q i - a i) (z : U n = U 0) (w qd qo : ℝ) (hw : w = ∑ i ∈ range n, a i)
    (hd : qd = ∑ i ∈ range n, max (q i) 0) (ho : qo = ∑ i ∈ range n, max (-q i) 0) : w = qd - qo := by rw [hw, hd, ho]; exact (krozni_proces n U q a h z).2

example := delo_obhoda 2 (fun i => if i = 1 then 5 else 3) (fun i => if i = 0 then 7 else -4) (fun i => if i = 0 then 5 else -2)
  (fun i hi => by interval_cases i <;> norm_num) (by norm_num) _ _ _ rfl rfl rfl

/-- Povračljiva adiabatna sprememba idealnega plina (parameter s): prvi zakon cᵥT' + p v' = 0, p = RT/v, R = cₚ − cᵥ, κ = cₚ/cᵥ. Produkta T v^(κ−1) in T p^((1−κ)/κ) sta stalna.
trditev: UNI-ULFS-TERMO/krozni-procesi#adiabata
besedilo: »Za adiabato velja $Tv^{\kappa - 1} = \mathrm{konst.}$ in $Tp^{(1-\kappa)/\kappa} = \mathrm{konst.}$« -/
theorem adiabata {cp cv R k : ℝ} {T v T' v' : ℝ → ℝ} (hc : 0 < cv) (hR : R = cp - cv) (hR0 : 0 < R) (hk : k = cp / cv) (hT : ∀ s, 0 < T s) (hv : ∀ s, 0 < v s)
    (dT : ∀ s, HasDerivAt T (T' s) s) (dv : ∀ s, HasDerivAt v (v' s) s) (h : ∀ s, cv * T' s + R * T s / v s * v' s = 0) :
    (∀ s t, T s * v s ^ (k - 1) = T t * v t ^ (k - 1)) ∧ ∀ s t, T s * (R * T s / v s) ^ ((1 - k) / k) = T t * (R * T t / v t) ^ ((1 - k) / k) := by
  have k1 : k - 1 = R / cv := by rw [hk, hR]; field_simp
  have k0 : k ≠ 0 := by have := div_pos hR0 hc; linarith
  have D : ∀ s, HasDerivAt (fun s => T s * v s ^ (k - 1)) 0 s := fun s => by
    have g := (dT s).mul ((dv s).rpow_const (p := k - 1) (Or.inl (hv s).ne'))
    refine g.congr_deriv ?_
    have e := h s
    have v0 := (hv s).ne'
    have e2 : T' s * v s + T s * (k - 1) * v' s = 0 := by
      rw [k1]; field_simp at e ⊢; linarith
    rw [rpow_sub_one v0 (k - 1)]; field_simp; linear_combination v s ^ (k - 1) * e2
  have a : ∀ s t, T s * v s ^ (k - 1) = T t * v t ^ (k - 1) := fun s t => is_const_of_deriv_eq_zero (fun s => (D s).differentiableAt) (fun s => (D s).deriv) s t
  have b : ∀ s, T s * (R * T s / v s) ^ ((1 - k) / k) = R ^ ((1 - k) / k) * (T s * v s ^ (k - 1)) ^ (1 / k) := fun s => by
    have t0 := hT s; have v0 := hv s
    have x : T s * T s ^ ((1 - k) / k) = T s ^ (1 / k) := by
      nth_rewrite 1 [← rpow_one (T s)]
      rw [← rpow_add t0]; congr 1; field_simp; ring
    have y : (v s ^ (k - 1)) ^ (1 / k) = (v s ^ ((1 - k) / k))⁻¹ := by
      rw [← rpow_mul v0.le, ← rpow_neg v0.le]; congr 1; field_simp; ring
    rw [div_rpow (by positivity) v0.le, mul_rpow hR0.le t0.le, mul_rpow t0.le (by positivity), y, ← x]; ring
  exact ⟨a, fun s t => by rw [b s, b t, a s t]⟩

example := adiabata (cp := 2) (cv := 1) (R := 1) (k := 2) (T := fun s => exp (-s)) (v := fun s => exp s) (T' := fun s => -exp (-s)) (v' := fun s => exp s) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (fun s => exp_pos _) (fun s => exp_pos _) (fun s => by simpa using (hasDerivAt_neg s).exp) (fun s => hasDerivAt_exp s) (fun s => by field_simp; ring)

/-! ## Razlaga: Ottov proces -/

/-- Izpeljava: toploti pri izohorah, temperaturi iz adiabat, razlika.
trditev: UNI-ULFS-TERMO/krozni-procesi#otto-izpeljava
besedilo: »Obe adiabati potekata med istima prostorninama, zato $T_2 = T_1\varepsilon^{\kappa-1}$ in $T_3 = T_4\varepsilon^{\kappa-1}$. Od tod $T_3 - T_2 = \varepsilon^{\kappa-1}(T_4 - T_1)$ in« -/
theorem otto_izpeljava {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) :
    T₂ = T₁ * e ^ (k - 1) ∧ T₃ = T₄ * e ^ (k - 1) ∧ T₃ - T₂ = e ^ (k - 1) * (T₄ - T₁) := by obtain ⟨-, -, a, b, d, -⟩ := otto c; exact ⟨a, b, d⟩

/-- Zgled Ottovega procesa: κ = 2, ε = 2.
pomozno -/
theorem oz : Otto 1 2 2 300 600 1000 500 2 1 := otto_z one_pos one_lt_two one_lt_two (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := otto_izpeljava oz

/-- Izkoristek w/q_dov, w = q_dov − q_odv, q_dov = cᵥ(T₃ − T₂), q_odv = cᵥ(T₄ − T₁).
trditev: UNI-ULFS-TERMO/krozni-procesi#otto-izkoristek
besedilo: »$$\eta_\mathrm{O} = 1 - \frac{1}{\varepsilon^{\kappa - 1}}.$$« -/
theorem otto_izkoristek {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) (qd qo : ℝ) (hd : qd = cv * (T₃ - T₂)) (ho : qo = cv * (T₄ - T₁)) :
    (qd - qo) / qd = 1 - 1 / e ^ (k - 1) := by rw [hd, ho]; exact otto_i c

example := otto_izkoristek oz _ _ rfl rfl

/-- pomozno -/
theorem e04 : (1.4 - 1 : ℝ) = 0.4 := by norm_num

/-- Isti motor (ε = 9, isto stanje 1) z 600 in 1200 kJ/kg: isti izkoristek, dvojno delo, višji T₃ in (plinski zakon pV₂/T₃ = p₁V₁/T₁) višji tlak p₃; tlak je premo sorazmeren s T₃.
trditev: UNI-ULFS-TERMO/krozni-procesi#dvojna-toplota
besedilo: »Izkoristek ostane $0{,}585$, ker je odvisen le od $\varepsilon$. Delo se podvoji ($w = \eta q_\mathrm{dov}$). Najvišji tlak $p_3$ močno naraste, ker je $T_3$ višja pri isti prostornini $V_2$« -/
theorem dvojna_toplota {cv T₁ T₂ T₃ T₄ S₃ S₄ V₁ V₂ p₁ p₃ s₃ : ℝ} (a : Otto cv 1.4 9 T₁ T₂ T₃ T₄ V₁ V₂) (b : Otto cv 1.4 9 T₁ T₂ S₃ S₄ V₁ V₂) (h : cv * (T₃ - T₂) = 600)
    (h' : cv * (S₃ - T₂) = 1200) (hp : 0 < p₁) (g : p₃ * V₂ / T₃ = p₁ * V₁ / T₁) (g' : s₃ * V₂ / S₃ = p₁ * V₁ / T₁) :
    |(cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) - 0.585| ≤ 0.0005 ∧
      (cv * (S₃ - T₂) - cv * (S₄ - T₁)) / (cv * (S₃ - T₂)) = (cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) ∧
      cv * (S₃ - T₂) - cv * (S₄ - T₁) = 2 * (cv * (T₃ - T₂) - cv * (T₄ - T₁)) ∧ T₃ < S₃ ∧ p₃ < s₃ ∧ s₃ / p₃ = S₃ / T₃ := by
  have p := p9
  have i := otto_i a; have i' := otto_i b
  have c0 := a.toplota; have t1 := a.tpos; have v2 := a.vpos; have v1 := v2.trans a.stisk
  have t2 : 0 < T₂ := by have := otto a; rw [this.2.2.1]; exact mul_pos t1 (by linarith [this.2.1])
  have t3 := t2.trans a.segrevanje; have s3 := t2.trans b.segrevanje
  have l : T₃ < S₃ := by nlinarith
  have q : 0 < p₁ * V₁ / T₁ := by positivity
  have e : p₃ = p₁ * V₁ / T₁ * T₃ / V₂ := by rw [← g]; field_simp
  have e' : s₃ = p₁ * V₁ / T₁ * S₃ / V₂ := by rw [← g']; field_simp
  refine ⟨?_, by rw [i, i'], ?_, l, ?_, by rw [e, e']; field_simp⟩
  · rw [i, e04]; refine izk (by linarith) _ _ ?_ ?_ <;> norm_num at p ⊢ <;> linarith
  · rw [← i, div_eq_div_iff (by linarith) (by linarith), h, h'] at i'
    rw [h, h']; linarith
  · rw [e, e']; exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left l q) v2

/-- pomozno -/
theorem oz9 (q : ℝ) (hq : 0 < q) : Otto 1 1.4 9 300 (300 * 9 ^ (1.4 - 1 : ℝ)) (300 * 9 ^ (1.4 - 1 : ℝ) + q) ((300 * 9 ^ (1.4 - 1 : ℝ) + q) / 9 ^ (1.4 - 1 : ℝ)) 9 1 :=
  otto_z one_pos (by norm_num) (by norm_num) (by norm_num) (by linarith) rfl (by have : (0 : ℝ) < 9 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp)
example := dvojna_toplota (oz9 600 (by norm_num)) (oz9 1200 (by norm_num)) (by ring) (by ring) (p₁ := 1) (by norm_num)
  (p₃ := 1 * 9 / 300 * (300 * 9 ^ (1.4 - 1 : ℝ) + 600)) (by have : (0 : ℝ) < 9 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp)
  (s₃ := 1 * 9 / 300 * (300 * 9 ^ (1.4 - 1 : ℝ) + 1200)) (by have : (0 : ℝ) < 9 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp)

/-! ## Razlaga: Dieslov in Joulov proces -/

/-- Temperature v Dieslovem procesu iz izobare in adiabat.
trditev: UNI-ULFS-TERMO/krozni-procesi#diesel-izpeljava
besedilo: »Iz izobare je $T_3 = \varphi T_2$; adiabata 3–4 pelje od $V_3 = \varphi V_2$ do $V_1 = \varepsilon V_2$, zato $T_4 = T_3\left(\frac{\varphi}{\varepsilon}\right)^{\kappa-1} = T_1\varphi^\kappa$« -/
theorem diesel_izpeljava {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) :
    T₃ = f * T₂ ∧ V₃ = f * V₂ ∧ V₁ = e * V₂ ∧ T₄ = T₃ * (f / e) ^ (k - 1) ∧ T₄ = T₁ * f ^ k := by
  obtain ⟨-, -, -, b, d, d', -⟩ := diesel c
  have := c.vpos.ne'
  exact ⟨b, by rw [c.razmerjef]; field_simp, by rw [c.razmerje]; field_simp, d, d'⟩

/-- Zgled Dieslovega procesa: κ = 2, ε = 4, φ = 2.
pomozno -/
theorem dz : Diesel 2 1 2 4 2 300 1200 2400 1200 4 1 2 := diesel_z (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := diesel_izpeljava dz

/-- Izkoristek Dieslovega procesa (cₚ = κcᵥ), q_dov = cₚ(T₃ − T₂), q_odv = cᵥ(T₄ − T₁).
trditev: UNI-ULFS-TERMO/krozni-procesi#diesel-izkoristek
besedilo: »$$\eta_\mathrm{D} = 1 - \frac{1}{\varepsilon^{\kappa-1}} \cdot \frac{\varphi^\kappa - 1}{\kappa(\varphi - 1)}.$$« -/
theorem diesel_izkoristek {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) (h : cp = k * cv) (qd qo : ℝ) (hd : qd = cp * (T₃ - T₂))
    (ho : qo = cv * (T₄ - T₁)) : (qd - qo) / qd = 1 - 1 / e ^ (k - 1) * ((f ^ k - 1) / (k * (f - 1))) := by rw [hd, ho]; exact diesel_i c h

example := diesel_izkoristek dz (by norm_num) _ _ rfl rfl

/-- Faktor je večji od 1, zato je Dieslov proces pri istem ε slabši od Ottovega.
trditev: UNI-ULFS-TERMO/krozni-procesi#diesel-slabsi
besedilo: »Drugi faktor je za $\varphi > 1$ večji od $1$ (glej Nalogo 2). Pri **enakem** $\varepsilon$ je Diesel torej slabši od Otta« -/
theorem diesel_slabsi {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) (h : cp = k * cv) {cv' S₁ S₂ S₃ S₄ W₁ W₂ : ℝ}
    (o : Otto cv' k e S₁ S₂ S₃ S₄ W₁ W₂) : 1 < (f ^ k - 1) / (k * (f - 1)) ∧
      (cp * (T₃ - T₂) - cv * (T₄ - T₁)) / (cp * (T₃ - T₂)) < (cv' * (S₃ - S₂) - cv' * (S₄ - S₁)) / (cv' * (S₃ - S₂)) := by
  obtain ⟨hf, p, -⟩ := diesel c
  have hk := c.kapa
  have g : 1 < (f ^ k - 1) / (k * (f - 1)) := by rw [one_lt_div (mul_pos (by linarith) (by linarith))]; exact bern hf hk
  refine ⟨g, ?_⟩
  rw [diesel_i c h, otto_i o]
  have : 0 < 1 / e ^ (k - 1) := by positivity
  nlinarith

example := diesel_slabsi dz (by norm_num) (otto_z (cv := 1) (k := 2) (e := 4) (T₁ := 300) (T₂ := 1200) (T₃ := 2000) (T₄ := 500) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num))

/-- Razmerji temperatur v Joulovem procesu.
trditev: UNI-ULFS-TERMO/krozni-procesi#joule-izpeljava
besedilo: »Adiabati potekata med istima tlakoma, zato $\frac{T_2}{T_1} = \frac{T_3}{T_4} = r_p^{(\kappa-1)/\kappa}$« -/
theorem joule_izpeljava {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂) : T₂ / T₁ = T₃ / T₄ ∧ T₃ / T₄ = r ^ ((k - 1) / k) := by
  obtain ⟨-, -, a, b, -, l⟩ := joule c
  have h1 := c.tpos.ne'; have h4 := (c.tpos.trans l).ne'
  have x : T₃ / T₄ = r ^ ((k - 1) / k) := by rw [b]; field_simp
  exact ⟨by rw [x, a]; field_simp, x⟩

/-- Zgled Joulovega procesa: κ = 2, r = 4.
pomozno -/
theorem jz : Joule 1 2 4 300 600 1000 500 1 4 := by
  have e : (4 : ℝ) ^ ((2 - 1) / 2 : ℝ) = 2 := by rw [show ((2 - 1) / 2 : ℝ) = 1 / 2 by norm_num, ← sqrt_eq_rpow, show (4 : ℝ) = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  exact joule_z one_pos one_lt_two (by norm_num) (by norm_num) (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)

example := joule_izpeljava jz

/-- Izkoristek Joulovega procesa, q_dov = cₚ(T₃ − T₂), q_odv = cₚ(T₄ − T₁).
trditev: UNI-ULFS-TERMO/krozni-procesi#joule-izkoristek
besedilo: »$$\eta_\mathrm{J} = 1 - \frac{1}{r_p^{(\kappa-1)/\kappa}} = 1 - \frac{T_1}{T_2}.$$« -/
theorem joule_izkoristek {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂) (qd qo : ℝ) (hd : qd = cp * (T₃ - T₂)) (ho : qo = cp * (T₄ - T₁)) :
    (qd - qo) / qd = 1 - 1 / r ^ ((k - 1) / k) ∧ 1 - 1 / r ^ ((k - 1) / k) = 1 - T₁ / T₂ := by rw [hd, ho]; exact joule_i c

example := joule_izkoristek jz _ _ rfl rfl

/-- Delo Joulovega procesa: razlika toplot je delo turbine minus delo kompresorja.
trditev: UNI-ULFS-TERMO/krozni-procesi#joule-delo
besedilo: »$$w = c_p\big[(T_3 - T_4) - (T_2 - T_1)\big].$$« -/
theorem joule_delo (cp T₁ T₂ T₃ T₄ qd qo : ℝ) (hd : qd = cp * (T₃ - T₂)) (ho : qo = cp * (T₄ - T₁)) :
    qd - qo = cp * ((T₃ - T₄) - (T₂ - T₁)) ∧ cp * ((T₃ - T₄) - (T₂ - T₁)) = cp * (T₃ - T₄) - cp * (T₂ - T₁) := by rw [hd, ho]; constructor <;> ring

example := joule_delo 1.005 300 579 1300 673 _ _ rfl rfl

/-- Specifično delo pri razmerju a = T₂/T₁ = T₃/T₄. -/
noncomputable def delo (cp T₁ T₃ a : ℝ) : ℝ := cp * (T₃ * (1 - 1 / a) - T₁ * (a - 1))

/-- pomozno -/
theorem delo_max {cp T₁ T₃ : ℝ} (hc : 0 < cp) (h1 : 0 < T₁) (h3 : 0 < T₃) (a : ℝ) (ha : 0 < a) :
    delo cp T₁ T₃ a = cp * (√T₃ - √T₁) ^ 2 - cp * (√T₁ * a - √T₃) ^ 2 / a ∧ (delo cp T₁ T₃ a = cp * (√T₃ - √T₁) ^ 2 ↔ a = √(T₃ / T₁)) ∧ delo cp T₁ T₃ a ≤ cp * (√T₃ - √T₁) ^ 2 := by
  have s1 := sq_sqrt h1.le; have s3 := sq_sqrt h3.le
  have r1 := sqrt_pos.2 h1
  have e : delo cp T₁ T₃ a = cp * (√T₃ - √T₁) ^ 2 - cp * (√T₁ * a - √T₃) ^ 2 / a := by
    rw [delo]; nth_rewrite 1 [← s3, ← s1]; field_simp; ring
  refine ⟨e, ?_, by rw [e]; have : 0 ≤ cp * (√T₁ * a - √T₃) ^ 2 / a := by positivity
                    linarith⟩
  rw [e, sqrt_div h3.le, eq_div_iff r1.ne']
  constructor
  · intro h
    have : cp * (√T₁ * a - √T₃) ^ 2 / a = 0 := by linarith
    rw [div_eq_zero_iff] at this
    rcases this with h | h
    · have := (mul_eq_zero.1 h).resolve_left hc.ne'
      have := pow_eq_zero_iff (two_ne_zero) |>.1 this
      linarith
    · exact absurd h ha.ne'
  · intro h; rw [show √T₁ * a - √T₃ = 0 by linarith]; ring

/-- Največje delo pri danih T₁ < T₃ po vseh tlačnih razmerjih: množica vrednosti dela po T₂ med T₁ in T₃ (T₄ = T₁T₃/T₂ iz adiabat) ima največji element, dosežen natanko pri
T₂ = √(T₁T₃), in tedaj je tudi T₄ = √(T₁T₃).
trditev: UNI-ULFS-TERMO/krozni-procesi#najvecje-delo
besedilo: »Pri danih $T_1$ in $T_3$ je $w$ največje, ko je $T_2 = T_4 = \sqrt{T_1T_3}$; tedaj $w_\mathrm{max} = c_p\left(\sqrt{T_3} - \sqrt{T_1}\right)^2$« -/
theorem najvecje_delo {cp T₁ T₃ : ℝ} (hc : 0 < cp) (h1 : 0 < T₁) (h3 : T₁ < T₃) :
    IsGreatest {w | ∃ T₂ T₄, T₁ < T₂ ∧ T₂ < T₃ ∧ T₂ / T₁ = T₃ / T₄ ∧ 0 < T₄ ∧ w = cp * ((T₃ - T₄) - (T₂ - T₁))} (cp * (√T₃ - √T₁) ^ 2) ∧
      ∀ T₂ T₄, 0 < T₂ → 0 < T₄ → T₂ / T₁ = T₃ / T₄ → (cp * ((T₃ - T₄) - (T₂ - T₁)) = cp * (√T₃ - √T₁) ^ 2 ↔ T₂ = √(T₁ * T₃) ∧ T₄ = √(T₁ * T₃)) := by
  have t3 := h1.trans h3
  have m0 : 0 < √(T₁ * T₃) := sqrt_pos.2 (mul_pos h1 t3)
  have ms := sq_sqrt (mul_pos h1 t3).le
  have key : ∀ T₂ T₄, 0 < T₂ → 0 < T₄ → T₂ / T₁ = T₃ / T₄ → cp * ((T₃ - T₄) - (T₂ - T₁)) = delo cp T₁ T₃ (T₂ / T₁) := fun T₂ T₄ a b h => by
    have : T₄ = T₃ / (T₂ / T₁) := by rw [h]; field_simp
    rw [delo, this]; field_simp
  have eq : ∀ T₂ T₄, 0 < T₂ → 0 < T₄ → T₂ / T₁ = T₃ / T₄ → (cp * ((T₃ - T₄) - (T₂ - T₁)) = cp * (√T₃ - √T₁) ^ 2 ↔ T₂ = √(T₁ * T₃) ∧ T₄ = √(T₁ * T₃)) := fun T₂ T₄ a b h => by
    rw [key T₂ T₄ a b h, (delo_max hc h1 t3 _ (div_pos a h1)).2.1, show √(T₃ / T₁) = √(T₁ * T₃) / T₁ by
      rw [show T₃ / T₁ = T₁ * T₃ / T₁ ^ 2 by field_simp, sqrt_div (mul_pos h1 t3).le, sqrt_sq h1.le], div_left_inj₀ h1.ne']
    refine ⟨fun e => ⟨e, ?_⟩, fun e => e.1⟩
    rw [div_eq_div_iff h1.ne' b.ne'] at h
    refine mul_left_cancel₀ m0.ne' ?_
    rw [← e] at ms ⊢; nlinarith
  have q : √(T₁ * T₃) / T₁ = T₃ / √(T₁ * T₃) := by rw [div_eq_div_iff h1.ne' m0.ne']; linarith
  refine ⟨⟨⟨_, _, ?_, ?_, q, m0, ((eq _ _ m0 m0 q).2 ⟨rfl, rfl⟩).symm⟩, ?_⟩, eq⟩
  · exact lt_sqrt_of_sq_lt (by nlinarith)
  · exact (sqrt_lt' t3).2 (by nlinarith)
  · rintro _ ⟨T₂, T₄, a, -, h, b, rfl⟩
    rw [key T₂ T₄ (h1.trans a) b h]; exact (delo_max hc h1 t3 _ (div_pos (h1.trans a) h1)).2.2

example := (najvecje_delo (cp := 1.005) (T₁ := 300) (T₃ := 1200) (by norm_num) (by norm_num) (by norm_num)).2 600 600 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga: Rankinov proces -/

/-- Rankinov proces: prvi zakon za odprte sisteme (delo turbine in črpalke ter toploti kotla in kondenzatorja so razlike entalpij); izkoristek iz del in iz toplot je isti.
trditev: UNI-ULFS-TERMO/krozni-procesi#rankine-izkoristek
besedilo: »$$\eta_\mathrm{R} = \frac{(h_3 - h_4) - (h_2 - h_1)}{h_3 - h_2}.$$« -/
theorem rankine_izkoristek (h₁ h₂ h₃ h₄ wT wc qd qo : ℝ) (a : wT = h₃ - h₄) (b : wc = h₂ - h₁) (c : qd = h₃ - h₂) (d : qo = h₄ - h₁) :
    (wT - wc) / qd = ((h₃ - h₄) - (h₂ - h₁)) / (h₃ - h₂) ∧ wT - wc = qd - qo := by rw [a, b, c, d]; exact ⟨rfl, by ring⟩

example := rankine_izkoristek 200 205 3400 2300 _ _ _ _ rfl rfl rfl rfl

/-- Mokra para: masa je zmes deleža x suhe pare in 1 − x vrele kapljevine; iz s₄ = s₃ je suhost enolična, entalpija je linearna v x.
trditev: UNI-ULFS-TERMO/krozni-procesi#suhost
besedilo: »Pri izentropni ekspanziji je $s_4 = s_3$. Iz tega določimo **suhost** $x_4$ (masni delež pare) in $h_4 = h' + x_4(h'' - h')$, kjer sta $h'$ in $h''$ entalpiji vrele kapljevine in suhe pare« -/
theorem suhost (s₃ s₄ s' s'' h' h'' h₄ x : ℝ) (hs : s' < s'') (e : s₄ = s₃) (m : s₄ = x * s'' + (1 - x) * s') (mh : h₄ = x * h'' + (1 - x) * h') :
    x = (s₃ - s') / (s'' - s') ∧ h₄ = h' + x * (h'' - h') := by
  have : s'' - s' ≠ 0 := by linarith
  refine ⟨?_, by rw [mh]; ring⟩
  rw [eq_div_iff this, ← e, m]; ring

example := suhost 5 5 1 9 200 2600 1400 0.5 (by norm_num) rfl (by norm_num) (by norm_num)

/-! ## Rešeni primer 1 -/

/-- Izkoristek, delo in oddana toplota Ottovega procesa.
trditev: UNI-ULFS-TERMO/krozni-procesi#otto-obrazci
besedilo: »$\eta_\mathrm{O} = 1 - \frac{1}{\varepsilon^{\kappa-1}}$; $w = \eta\,q_\mathrm{dov}$; $q_\mathrm{odv} = q_\mathrm{dov} - w$« -/
theorem otto_obrazci {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) (qd qo n w : ℝ) (hd : qd = cv * (T₃ - T₂)) (ho : qo = cv * (T₄ - T₁)) (hw : w = qd - qo) (hn : n = w / qd) :
    n = 1 - 1 / e ^ (k - 1) ∧ w = n * qd ∧ qo = qd - w := by
  have q0 : qd ≠ 0 := by rw [hd]; exact (mul_pos c.toplota (sub_pos.2 c.segrevanje)).ne'
  exact ⟨by rw [hn, hw]; exact otto_izkoristek c qd qo hd ho, by rw [hn]; field_simp, by linarith⟩

example := otto_obrazci oz _ _ _ _ rfl rfl rfl rfl

/-- Potenca z eksponentom κ − 1.
trditev: UNI-ULFS-TERMO/krozni-procesi#motor-potenca
besedilo: »Eksponent je $\kappa - 1 = 0{,}4$, zato $9^{0{,}4} = 2{,}408$.« -/
theorem motor_potenca : (1.4 - 1 : ℝ) = 0.4 ∧ |(9 : ℝ) ^ (0.4 : ℝ) - 2.408| ≤ 0.0005 := by
  have p := p9; exact ⟨by norm_num, by rw [abs_le]; constructor <;> linarith⟩

/-- Izkoristek motorja z ε = 9.
trditev: UNI-ULFS-TERMO/krozni-procesi#motor-izkoristek
besedilo: »Izkoristek: $\eta = 1 - \frac{1}{2{,}408} = 0{,}585$.« -/
theorem motor_izkoristek {cv T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv 1.4 9 T₁ T₂ T₃ T₄ V₁ V₂) :
    |(cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) - 0.585| ≤ 0.0005 ∧ |1 - 1 / 2.408 - (0.585 : ℝ)| ≤ 0.0005 := by
  have p := p9
  rw [otto_i c, e04]
  refine ⟨?_, by rw [abs_le]; constructor <;> norm_num⟩
  refine izk (by linarith) _ _ ?_ ?_ <;> norm_num at p ⊢ <;> linarith

example := motor_izkoristek (oz9 600 (by norm_num))

/-- pomozno -/
theorem motor {cv T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv 1.4 9 T₁ T₂ T₃ T₄ V₁ V₂) (h : cv * (T₃ - T₂) = 900) :
    cv * (T₃ - T₂) - cv * (T₄ - T₁) = (1 - 1 / 9 ^ (0.4 : ℝ)) * 900 ∧ |1 - 1 / 9 ^ (0.4 : ℝ) - (0.58475 : ℝ)| ≤ 0.00001 := by
  have p := p9
  have i := otto_i c
  rw [e04, h, div_eq_iff (by norm_num)] at i
  refine ⟨by rw [h]; exact i, ?_⟩
  refine izk (by linarith) _ _ ?_ ?_ <;> norm_num at p ⊢ <;> linarith

/-- Delo na kilogram zraka.
trditev: UNI-ULFS-TERMO/krozni-procesi#motor-delo
besedilo: »Delo: $w = 0{,}5848 \cdot 900\,\mathrm{kJ/kg} = 526{,}3\,\mathrm{kJ/kg}$.« -/
theorem motor_delo {cv T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv 1.4 9 T₁ T₂ T₃ T₄ V₁ V₂) (h : cv * (T₃ - T₂) = 900) :
    |cv * (T₃ - T₂) - cv * (T₄ - T₁) - 526.3| ≤ 0.05 ∧ |0.5848 * 900 - (526.3 : ℝ)| ≤ 0.05 := by
  obtain ⟨e, m⟩ := motor c h
  have m := abs_le.1 m
  rw [e]
  refine ⟨?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := motor_delo (oz9 900 (by norm_num)) (by ring)

/-- Oddana toplota na kilogram zraka.
trditev: UNI-ULFS-TERMO/krozni-procesi#motor-oddana
besedilo: »Oddana toplota: $q_\mathrm{odv} = 900 - 526{,}3 = 373{,}7\,\mathrm{kJ/kg}$.« -/
theorem motor_oddana {cv T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv 1.4 9 T₁ T₂ T₃ T₄ V₁ V₂) (h : cv * (T₃ - T₂) = 900) : |cv * (T₄ - T₁) - 373.7| ≤ 0.05 ∧ (900 - 526.3 : ℝ) = 373.7 := by
  obtain ⟨e, m⟩ := motor c h
  have m := abs_le.1 m
  have e' : cv * (T₄ - T₁) = 900 - (1 - 1 / 9 ^ (0.4 : ℝ)) * 900 := by rw [← e, h]; ring
  rw [e']
  exact ⟨by rw [abs_le]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2], by norm_num⟩

example := motor_oddana (oz9 900 (by norm_num)) (by ring)

/-! ## Rešeni primer 2: parna elektrarna -/

/-- Obrazci Rankinovega procesa: mokra para z s₄ = s₃, delo črpalke w (h₁ = h', h₂ = h' + w).
trditev: UNI-ULFS-TERMO/krozni-procesi#elektrarna-obrazci
besedilo: »$s_4 = s_3$, $x_4 = \frac{s_4 - s'}{s'' - s'}$, $h_4 = h' + x_4(h'' - h')$; $w_\mathrm{č} = v'(p_2 - p_1)$; $\eta_\mathrm{R} = \frac{(h_3 - h_4) - w_\mathrm{č}}{h_3 - h_2}$« -/
theorem elektrarna_obrazci (s₃ s₄ s' s'' h' h'' h₂ h₃ h₄ x w v p₁ p₂ : ℝ) (hs : s' < s'') (e : s₄ = s₃) (m : s₄ = x * s'' + (1 - x) * s') (mh : h₄ = x * h'' + (1 - x) * h')
    (hw : w = v * (p₂ - p₁)) (h : h₂ = h' + w) :
    s₄ = s₃ ∧ x = (s₄ - s') / (s'' - s') ∧ h₄ = h' + x * (h'' - h') ∧ w = v * (p₂ - p₁) ∧ ((h₃ - h₄) - (h₂ - h')) / (h₃ - h₂) = ((h₃ - h₄) - w) / (h₃ - h₂) := by
  have a := suhost s₃ s₄ s' s'' h' h'' h₄ x hs e m mh
  exact ⟨e, by rw [a.1, e], a.2, hw, by rw [h, add_sub_cancel_left]⟩

example := elektrarna_obrazci 5 5 1 9 200 2600 205 3000 1400 0.5 5 1 0 5 (by norm_num) rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Suhost: x je delež pare, pri katerem ima mokra para entropijo s₃.
trditev: UNI-ULFS-TERMO/krozni-procesi#elektrarna-suhost
besedilo: »Ekspanzija je izentropna: $x_4 = \frac{6{,}769 - 0{,}6493}{7{,}5009} = 0{,}816$.« -/
theorem elektrarna_suhost (x : ℝ) (h : 0.6493 + x * 7.5009 = 6.769) : x = (6.769 - 0.6493) / 7.5009 ∧ |x - 0.816| ≤ 0.0005 := by
  have e : x = (6.769 - 0.6493) / 7.5009 := by rw [eq_div_iff (by norm_num)]; linarith
  exact ⟨e, by rw [e, abs_le]; constructor <;> norm_num⟩

example := elektrarna_suhost ((6.769 - 0.6493) / 7.5009) (by norm_num)

/-- Entalpija na izstopu iz turbine; z zaokroženo suhostjo 0,8159 je račun 2144,09, zato je zanj meja 0,1.
trditev: UNI-ULFS-TERMO/krozni-procesi#elektrarna-entalpija
besedilo: »Entalpija na izstopu: $h_4 = 191{,}8 + 0{,}8159 \cdot 2392{,}8 = 2144{,}0\,\mathrm{kJ/kg}$.« -/
theorem elektrarna_entalpija (x : ℝ) (h : 0.6493 + x * 7.5009 = 6.769) : |x - 0.8159| ≤ 0.00005 ∧ |191.8 + x * 2392.8 - 2144.0| ≤ 0.05 ∧ |191.8 + 0.8159 * 2392.8 - (2144.0 : ℝ)| ≤ 0.1 := by
  rw [(elektrarna_suhost x h).1]; refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := elektrarna_entalpija ((6.769 - 0.6493) / 7.5009) (by norm_num)

/-- Delo turbine.
trditev: UNI-ULFS-TERMO/krozni-procesi#elektrarna-turbina
besedilo: »Delo turbine: $h_3 - h_4 = 3213{,}6 - 2144{,}0 = 1069{,}6\,\mathrm{kJ/kg}$.« -/
theorem elektrarna_turbina (x : ℝ) (h : 0.6493 + x * 7.5009 = 6.769) : |3213.6 - (191.8 + x * 2392.8) - 1069.6| ≤ 0.05 ∧ (3213.6 - 2144.0 : ℝ) = 1069.6 := by
  rw [(elektrarna_suhost x h).1]; exact ⟨by rw [abs_le]; constructor <;> norm_num, by norm_num⟩

example := elektrarna_turbina ((6.769 - 0.6493) / 7.5009) (by norm_num)

/-- Delo črpalke: tlaka 40 bar in 0,1 bar v kPa.
trditev: UNI-ULFS-TERMO/krozni-procesi#elektrarna-crpalka
besedilo: »razlika tlakov $3990\,\mathrm{kPa}$): $w_\mathrm{č} = 0{,}00101 \cdot 3990 = 4{,}03\,\mathrm{kJ/kg}$.« -/
theorem elektrarna_crpalka : (40 * 100 - 0.1 * 100 : ℝ) = 3990 ∧ |0.00101 * (40 * 100 - 0.1 * 100) - (4.03 : ℝ)| ≤ 0.005 := by
  exact ⟨by norm_num, by rw [abs_le]; constructor <;> norm_num⟩

/-- Entalpija za črpalko in toplota v kotlu.
trditev: UNI-ULFS-TERMO/krozni-procesi#elektrarna-kotel
besedilo: »Za črpalko je $h_2 = h' + w_\mathrm{č} = 195{,}8\,\mathrm{kJ/kg}$; v kotlu se dovede $q_\mathrm{dov} = 3213{,}6 - 195{,}8 = 3017{,}8\,\mathrm{kJ/kg}$.« -/
theorem elektrarna_kotel (h₂ : ℝ) (h : h₂ = 191.8 + 0.00101 * 3990) : |h₂ - 195.8| ≤ 0.05 ∧ |3213.6 - h₂ - 3017.8| ≤ 0.05 ∧ (3213.6 - 195.8 : ℝ) = 3017.8 := by
  rw [h]; refine ⟨?_, ?_, by norm_num⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := elektrarna_kotel _ rfl

/-- Izkoristek elektrarne iz nezaokroženih podatkov naloge in iz zaokroženih vmesnih vrednosti.
trditev: UNI-ULFS-TERMO/krozni-procesi#elektrarna-izkoristek
besedilo: »Izkoristek: $\eta_\mathrm{R} = \frac{1069{,}6 - 4{,}03}{3017{,}8} = 0{,}353$.« -/
theorem elektrarna_izkoristek (x h₂ h₄ : ℝ) (h : 0.6493 + x * 7.5009 = 6.769) (e : h₄ = 191.8 + x * 2392.8) (e' : h₂ = 191.8 + 0.00101 * 3990) :
    |((3213.6 - h₄) - (h₂ - 191.8)) / (3213.6 - h₂) - 0.353| ≤ 0.0005 ∧ |(1069.6 - 4.03) / 3017.8 - (0.353 : ℝ)| ≤ 0.0005 := by
  rw [e, e', (elektrarna_suhost x h).1]; refine ⟨?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num

example := elektrarna_izkoristek ((6.769 - 0.6493) / 7.5009) _ _ (by norm_num) rfl rfl

/-! ## Rešeni primer 3: Dieslov motor -/

/-- Obrazci Dieslovega procesa; tlak iz plinskega zakona p₁V₁/T₁ = p₂V₂/T₂.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-obrazci
besedilo: »$T_2 = T_1\varepsilon^{\kappa-1}$, $p_2 = p_1\varepsilon^\kappa$; $\varphi = \frac{T_3}{T_2}$; $T_4 = T_1\varphi^\kappa$« -/
theorem dizel_obrazci {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ p₁ p₂ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) (g : p₁ * V₁ / T₁ = p₂ * V₂ / T₂) :
    T₂ = T₁ * e ^ (k - 1) ∧ p₂ = p₁ * e ^ k ∧ f = T₃ / T₂ ∧ T₄ = T₁ * f ^ k := by
  obtain ⟨-, p, a, b, -, d, t2⟩ := diesel c
  have h1 := c.tpos; have v2 := c.vpos; have v1 := (v2.trans c.raztezanje).trans c.stisk
  have e0 : 0 < e := by rw [c.razmerje]; positivity
  refine ⟨a, ?_, by rw [b]; field_simp, d⟩
  have q : e ^ k = e * e ^ (k - 1) := by rw [rpow_sub_one e0.ne']; field_simp
  have : p₂ = p₁ * (V₁ / V₂) * (T₂ / T₁) := by field_simp at g ⊢; linarith
  rw [this, ← c.razmerje, q, a]; field_simp

example := dizel_obrazci (p₁ := 1) (p₂ := 16) dz (by norm_num)

/-- Dieslov proces z ε = 18, T₁ = 300, T₃ = 2000: vmesne vrednosti.
pomozno -/
theorem dizel {cp cv f T₂ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) :
    T₂ = 300 * 18 ^ (0.4 : ℝ) ∧ f = 2000 / T₂ ∧ T₄ = 300 * f ^ (1.4 : ℝ) ∧ (953.301 < T₂ ∧ T₂ < 953.304) ∧ (2.09796 < f ∧ f < 2.09798) ∧ (846.51 < T₄ ∧ T₄ < 846.54) := by
  obtain ⟨-, -, a, b, -, d, t2⟩ := diesel c
  have p := p18
  rw [e04] at a
  have m : 953.301 < T₂ ∧ T₂ < 953.304 := by rw [a]; constructor <;> norm_num at p ⊢ <;> linarith
  have f' : f = 2000 / T₂ := by rw [b]; field_simp
  have n : 2.09796 < f ∧ f < 2.09798 := by
    rw [f', lt_div_iff₀ t2, div_lt_iff₀ t2]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]
  have q := pw (x := f) (a := 2.09796) (b := 2.09798) (l := 2.82173) (h := 2.82179) (e := 1.4) 7 5 (by norm_num) (by norm_num) (by norm_num) n.1.le n.2.le (by norm_num) (by norm_num) (by norm_num)
  exact ⟨a, f', d, m, n, by rw [d]; constructor <;> norm_num at q ⊢ <;> linarith [q.1, q.2]⟩

/-- Dieslov proces s temi vrednostmi.
pomozno -/
theorem dizel_z : Diesel 1.005 0.718 1.4 18 (2000 / (300 * 18 ^ (1.4 - 1 : ℝ))) 300 (300 * 18 ^ (1.4 - 1 : ℝ)) 2000 (300 * (2000 / (300 * 18 ^ (1.4 - 1 : ℝ))) ^ (1.4 : ℝ)) 18 1
    (2000 / (300 * 18 ^ (1.4 - 1 : ℝ))) := by
  have p := p18
  have q : (0 : ℝ) < 300 * 18 ^ (1.4 - 1 : ℝ) := by positivity
  refine diesel_z (by norm_num) (by norm_num) (by norm_num) ?_ ?_ (by norm_num) rfl (by field_simp) rfl
  · rw [one_lt_div q, e04]; linarith
  · rw [div_lt_iff₀ q, e04]; linarith

/-- Temperatura po kompresiji (nezaokroženo 300·18^0,4; produkt 300·3,178 je 953,4).
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-kompresija
besedilo: »Adiabatna kompresija: $18^{0{,}4} = 3{,}178$, zato $T_2 = 300 \cdot 3{,}178 = 953{,}3\,\mathrm{K}$.« -/
theorem dizel_kompresija {cp cv f T₂ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) :
    |(18 : ℝ) ^ (0.4 : ℝ) - 3.178| ≤ 0.0005 ∧ T₂ = 300 * 18 ^ (0.4 : ℝ) ∧ |T₂ - 953.3| ≤ 0.05 ∧ |300 * 3.178 - (953.3 : ℝ)| ≤ 0.1 := by
  obtain ⟨a, -, -, m, -⟩ := dizel c
  have p := p18
  refine ⟨?_, a, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at m p ⊢ <;> linarith [m.1, m.2, p.1, p.2]

example := dizel_kompresija (dizel_z)

/-- Tlak po kompresiji iz plinskega zakona (p₁ = 1 bar); med izobaro (V₃/T₃ = V₂/T₂) ostane isti.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-tlak
besedilo: »Tlak po kompresiji: $p_2 = 1\,\mathrm{bar} \cdot 18^{1{,}4} = 57{,}2\,\mathrm{bar}$. Ta tlak ostane med vso izobaro 2–3.« -/
theorem dizel_tlak {cp cv f T₂ T₄ V₁ V₂ V₃ p₂ p₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) (g : 1 * V₁ / 300 = p₂ * V₂ / T₂) (g' : p₃ * V₃ / 2000 = p₂ * V₂ / T₂) :
    p₂ = 1 * 18 ^ (1.4 : ℝ) ∧ |p₂ - 57.2| ≤ 0.05 ∧ p₃ = p₂ := by
  have a := (dizel_obrazci c g).2.1
  have q := pw (x := 18) (a := 18) (b := 18) (l := 57.19) (h := 57.2) (e := 1.4) 7 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
  refine ⟨a, by rw [a, abs_le]; constructor <;> norm_num at q ⊢ <;> linarith [q.1, q.2], ?_⟩
  have i := c.izobara
  have v3 : V₃ / 2000 ≠ 0 := (div_pos (c.vpos.trans c.raztezanje) (by norm_num)).ne'
  refine mul_right_cancel₀ v3 ?_
  rw [← mul_div_assoc, g', mul_div_assoc, ← i]

example := dizel_tlak (dizel_z) (p₂ := 18 * 18 ^ (1.4 - 1 : ℝ)) (p₃ := 18 * 18 ^ (1.4 - 1 : ℝ)) (by have : (0 : ℝ) < 18 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp) (by have : (0 : ℝ) < 18 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp)

/-- Razmerje izobarnega raztezanja.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-fi
besedilo: »Iz izobare: $\varphi = \frac{2000}{953{,}3} = 2{,}098$.« -/
theorem dizel_fi {cp cv f T₂ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) : f = 2000 / T₂ ∧ |f - 2.098| ≤ 0.0005 ∧ |2000 / 953.3 - (2.098 : ℝ)| ≤ 0.0005 := by
  obtain ⟨-, a, -, -, m, -⟩ := dizel c
  refine ⟨a, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := dizel_fi (dizel_z)

/-- Temperatura po ekspanziji po obeh obrazcih.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-ekspanzija
besedilo: »Po ekspanziji: $T_4 = 300 \cdot 2{,}098^{1{,}4} = 846{,}5\,\mathrm{K}$. (Preizkus po adiabati: $T_4 = 2000\left(\frac{2{,}098}{18}\right)^{0{,}4}$ da isto.)« -/
theorem dizel_ekspanzija {cp cv f T₂ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) :
    T₄ = 300 * f ^ (1.4 : ℝ) ∧ |T₄ - 846.5| ≤ 0.05 ∧ |300 * (2.098 : ℝ) ^ (1.4 : ℝ) - 846.5| ≤ 0.05 ∧ 2000 * (f / 18) ^ (0.4 : ℝ) = T₄ ∧
      |2000 * (2.098 / 18 : ℝ) ^ (0.4 : ℝ) - 846.5| ≤ 0.05 := by
  have z := pw (x := 2.098 / 18) (a := 2.098 / 18) (b := 2.098 / 18) (l := 0.42326) (h := 0.42327) (e := 0.4) 2 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨-, -, a, -, -, m⟩ := dizel c
  have q := pw (x := 2.098) (a := 2.098) (b := 2.098) (l := 2.82175) (h := 2.82183) (e := 1.4) 7 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
  have d := (diesel c).2.2.2.2.1
  rw [e04] at d
  refine ⟨a, ?_, ?_, d.symm, meja (by linarith [z.1]) (by linarith [z.2])⟩ <;> rw [abs_le] <;> constructor <;> norm_num at m q ⊢ <;> linarith [m.1, m.2, q.1, q.2]

example := dizel_ekspanzija (dizel_z)

/-- Dovedena toplota.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-dovedena
besedilo: »Dovedena toplota: $q_\mathrm{dov} = 1{,}005 \cdot (2000 - 953{,}3) = 1051{,}9\,\mathrm{kJ/kg}$.« -/
theorem dizel_dovedena {cp cv f T₂ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) :
    |1.005 * (2000 - T₂) - 1051.9| ≤ 0.05 ∧ |1.005 * (2000 - 953.3) - (1051.9 : ℝ)| ≤ 0.05 := by
  obtain ⟨-, -, -, m, -⟩ := dizel c
  refine ⟨?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := dizel_dovedena (dizel_z)

/-- Oddana toplota.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-oddana
besedilo: »Oddana toplota: $q_\mathrm{odv} = 0{,}718 \cdot (846{,}5 - 300) = 392{,}4\,\mathrm{kJ/kg}$.« -/
theorem dizel_oddana {cp cv f T₂ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) :
    |0.718 * (T₄ - 300) - 392.4| ≤ 0.05 ∧ |0.718 * (846.5 - 300) - (392.4 : ℝ)| ≤ 0.05 := by
  obtain ⟨-, -, -, -, -, m⟩ := dizel c
  refine ⟨?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := dizel_oddana (dizel_z)

/-- Delo in izkoristek.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-izkoristek
besedilo: »Delo in izkoristek: $w = 1051{,}9 - 392{,}4 = 659{,}5\,\mathrm{kJ/kg}$, $\eta = \frac{659{,}5}{1051{,}9} = 0{,}627$.« -/
theorem dizel_izkoristek {cp cv f T₂ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 f 300 T₂ 2000 T₄ V₁ V₂ V₃) :
    |1.005 * (2000 - T₂) - 0.718 * (T₄ - 300) - 659.5| ≤ 0.05 ∧ (1051.9 - 392.4 : ℝ) = 659.5 ∧ |(1.005 * (2000 - T₂) - 0.718 * (T₄ - 300)) / (1.005 * (2000 - T₂)) - 0.627| ≤ 0.0005 ∧
      |659.5 / 1051.9 - (0.627 : ℝ)| ≤ 0.0005 := by
  obtain ⟨-, -, -, m, -, n⟩ := dizel c
  refine ⟨?_, by norm_num, ulomek ?_ _ _ ?_ ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [abs_le]; constructor <;> norm_num at m n ⊢ <;> linarith [m.1, m.2, n.1, n.2]
  all_goals norm_num at m n ⊢; linarith [m.1, m.2, n.1, n.2]

example := dizel_izkoristek (dizel_z)

/-- Carnotov izkoristek med 300 K in 2000 K ter Ottov pri ε = 18; Dieslov je manjši od obeh.
trditev: UNI-ULFS-TERMO/krozni-procesi#dizel-primerjava
besedilo: »Carnot: $1 - \frac{300}{2000} = 0{,}85$. Otto pri $\varepsilon = 18$: $1 - \frac{1}{3{,}178} = 0{,}685$.« -/
theorem dizel_primerjava {cv T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv 1.4 18 T₁ T₂ T₃ T₄ V₁ V₂) :
    (1 - 300 / 2000 : ℝ) = 0.85 ∧ |(cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) - 0.685| ≤ 0.0005 ∧ |1 - 1 / 3.178 - (0.685 : ℝ)| ≤ 0.0005 ∧
      ∀ {cp' cv' f S₂ S₄ W₁ W₂ W₃ : ℝ}, Diesel cp' cv' 1.4 18 f 300 S₂ 2000 S₄ W₁ W₂ W₃ →
        (1.005 * (2000 - S₂) - 0.718 * (S₄ - 300)) / (1.005 * (2000 - S₂)) < (cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) := by
  have p := p18
  have k : |(cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) - 0.685| ≤ 0.0005 := by
    rw [otto_i c, e04]; refine izk (by linarith) _ _ ?_ ?_ <;> norm_num at p ⊢ <;> linarith
  refine ⟨by norm_num, k, by rw [abs_le]; constructor <;> norm_num, fun d => ?_⟩
  have a := abs_le.1 (dizel_izkoristek d).2.2.1; have b := abs_le.1 k
  linarith [a.2, b.1]

/-- pomozno -/
theorem oz18 : Otto 1 1.4 18 300 (300 * 18 ^ (1.4 - 1 : ℝ)) (400 * 18 ^ (1.4 - 1 : ℝ)) 400 18 1 :=
  otto_z one_pos (by norm_num) (by norm_num) (by norm_num) (by have : (0 : ℝ) < 18 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; linarith) rfl rfl
example := (dizel_primerjava (oz18)).2.2.2 (dizel_z)

/-! ## Rešeni primer 4: plinska turbina -/

/-- pomozno -/
theorem e27 : ((1.4 - 1) / 1.4 : ℝ) = 2 / 7 := by norm_num

/-- Razmerji temperatur in delo kot razlika toplot.
trditev: UNI-ULFS-TERMO/krozni-procesi#turbina-obrazci
besedilo: »$\frac{T_2}{T_1} = \frac{T_3}{T_4} = r_p^{(\kappa-1)/\kappa}$; $w = c_p\big[(T_3 - T_4) - (T_2 - T_1)\big]$« -/
theorem turbina_obrazci {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂) :
    T₂ / T₁ = T₃ / T₄ ∧ T₃ / T₄ = r ^ ((k - 1) / k) ∧ cp * (T₃ - T₂) - cp * (T₄ - T₁) = cp * ((T₃ - T₄) - (T₂ - T₁)) :=
  ⟨(joule_izpeljava c).1, (joule_izpeljava c).2, by ring⟩

example := turbina_obrazci jz

/-- Razmerje temperatur; eksponent 0,2857 je zaokrožen (κ − 1)/κ = 2/7.
trditev: UNI-ULFS-TERMO/krozni-procesi#turbina-razmerje
besedilo: »Razmerje temperatur: $10^{0{,}2857} = 1{,}931$.« -/
theorem turbina_razmerje : |(1.4 - 1) / 1.4 - (0.2857 : ℝ)| ≤ 0.00005 ∧ |(10 : ℝ) ^ (0.2857 : ℝ) - 1.931| ≤ 0.0005 ∧ |(10 : ℝ) ^ ((1.4 - 1) / 1.4 : ℝ) - 1.931| ≤ 0.0005 := by
  have p := j10; have q := j10z
  rw [e27]
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num at p q ⊢ <;> linarith [p.1, p.2, q.1, q.2]

/-- pomozno -/
theorem turbina {cp T₂ T₄ p₁ p₂ : ℝ} (c : Joule cp 1.4 10 300 T₂ 1300 T₄ p₁ p₂) : (579.207 < T₂ ∧ T₂ < 579.21) ∧ (673.32 < T₄ ∧ T₄ < 673.34) ∧
    (cp * (1300 - T₂) - cp * (T₄ - 300)) / (cp * (1300 - T₂)) = 1 - 300 / T₂ := by
  obtain ⟨-, -, a, b, -, l⟩ := joule c
  have p := j10
  rw [e27] at a b
  refine ⟨by rw [a]; constructor <;> norm_num at p ⊢ <;> linarith [p.1, p.2], ?_, by rw [(joule_i c).1, (joule_i c).2]⟩
  constructor <;> norm_num at p b ⊢ <;> nlinarith [p.1, p.2]

/-- pomozno -/
theorem turbina_z : Joule 1.005 1.4 10 300 (300 * 10 ^ ((1.4 - 1) / 1.4 : ℝ)) 1300 (1300 / 10 ^ ((1.4 - 1) / 1.4 : ℝ)) 1 10 := by
  have p := j10
  refine joule_z (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [e27]; linarith) rfl ?_
  rw [div_mul_cancel₀ _ (by rw [e27]; linarith)]

/-- Temperatura za kompresorjem (nezaokroženo; produkt 300·1,931 je 579,3) in izkoristek.
trditev: UNI-ULFS-TERMO/krozni-procesi#turbina-izkoristek
besedilo: »Po kompresorju: $T_2 = 300 \cdot 1{,}931 = 579{,}2\,\mathrm{K}$; izkoristek $\eta = 1 - \frac{300}{579{,}2} = 0{,}482$.« -/
theorem turbina_izkoristek {cp T₂ T₄ p₁ p₂ : ℝ} (c : Joule cp 1.4 10 300 T₂ 1300 T₄ p₁ p₂) :
    |T₂ - 579.2| ≤ 0.05 ∧ |300 * 1.931 - (579.2 : ℝ)| ≤ 0.1 ∧ (cp * (1300 - T₂) - cp * (T₄ - 300)) / (cp * (1300 - T₂)) = 1 - 300 / T₂ ∧ |1 - 300 / T₂ - 0.482| ≤ 0.0005 ∧
      |1 - 300 / 579.2 - (0.482 : ℝ)| ≤ 0.0005 := by
  obtain ⟨m, -, i⟩ := turbina c
  refine ⟨by rw [abs_le]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2], by rw [abs_le]; constructor <;> norm_num, i, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  have t : 0 < T₂ := by linarith [m.1]
  have k := abs_le.1 (ulomek (x := 300) t 0.518 0.0005 (by norm_num at m ⊢; linarith [m.1, m.2]) (by norm_num at m ⊢; linarith [m.1, m.2]))
  rw [abs_le]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]

example := turbina_izkoristek (turbina_z)

/-- Temperatura za turbino, deli turbine in kompresorja, koristno delo in delež kompresorja (kvocient 1300/1,931 je 673,2).
trditev: UNI-ULFS-TERMO/krozni-procesi#turbina-delo
besedilo: »$T_4 = \frac{1300}{1{,}931} = 673{,}3\,\mathrm{K}$. Turbina: $1{,}005 \cdot (1300 - 673{,}3) = 629{,}8\,\mathrm{kJ/kg}$; kompresor: $1{,}005 \cdot (579{,}2 - 300) = 280{,}6\,\mathrm{kJ/kg}$; $w = 349{,}2\,\mathrm{kJ/kg}$. Kompresor porabi $45\,\%$ dela turbine.« -/
theorem turbina_delo {cp T₂ T₄ p₁ p₂ : ℝ} (c : Joule cp 1.4 10 300 T₂ 1300 T₄ p₁ p₂) :
    |T₄ - 673.3| ≤ 0.05 ∧ |1300 / 1.931 - (673.3 : ℝ)| ≤ 0.1 ∧ |1.005 * (1300 - T₄) - 629.8| ≤ 0.05 ∧ |1.005 * (1300 - 673.3) - (629.8 : ℝ)| ≤ 0.05 ∧ |1.005 * (T₂ - 300) - 280.6| ≤ 0.05 ∧
      |1.005 * (579.2 - 300) - (280.6 : ℝ)| ≤ 0.05 ∧ |1.005 * ((1300 - T₄) - (T₂ - 300)) - 349.2| ≤ 0.05 ∧ |1.005 * (T₂ - 300) / (1.005 * (1300 - T₄)) - 0.45| ≤ 0.005 := by
  obtain ⟨m, n, -⟩ := turbina c
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ulomek ?_ _ _ ?_ ?_⟩
  all_goals first | (rw [abs_le]; constructor <;> norm_num at m n ⊢ <;> linarith [m.1, m.2, n.1, n.2]) | (norm_num at m n ⊢; linarith [m.1, m.2, n.1, n.2])

example := turbina_delo (turbina_z)

/-! ## Pogoste napake in povzetek -/

/-- Kdor pri Dieslu obakrat vzame cᵥ, dobi drugačen (manjši) izkoristek od pravega (cₚ = κcᵥ).
trditev: UNI-ULFS-TERMO/krozni-procesi#napacna-toplota
besedilo: »Pri Dieslu je dovajanje izobarno, oddajanje izohorno; kdor obakrat vzame $c_v$, dobi napačen $\eta$.« -/
theorem napacna_toplota {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) (h : cp = k * cv) :
    (cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) < (cp * (T₃ - T₂) - cv * (T₄ - T₁)) / (cp * (T₃ - T₂)) := by
  obtain ⟨hf, p, a, b, -, d, t2⟩ := diesel c
  have c0 := c.toplota; have hk := c.kapa; have t1 := c.tpos
  have D : 0 < T₃ - T₂ := by rw [b]; nlinarith
  have q : 0 < cv * (T₄ - T₁) := by
    have : 1 < f ^ k := one_lt_rpow hf (by linarith)
    rw [d]; exact mul_pos c0 (by nlinarith)
  have x : 0 < cv * (T₃ - T₂) := mul_pos c0 D
  have y : cv * (T₃ - T₂) < cp * (T₃ - T₂) := by rw [h]; nlinarith
  rw [sub_div, sub_div, div_self x.ne', div_self (x.trans y).ne']
  linarith [div_lt_div_of_pos_left q x y]

example := napacna_toplota dz (by norm_num)

/-- Razmerje temperatur iz prostornin in iz tlakov; pri tlačnem razmerju 10 je eksponent κ − 1 napačen.
trditev: UNI-ULFS-TERMO/krozni-procesi#zamenjana-razmerja
besedilo: »**Zamenjana razmerja.** Pri Ottu je $\frac{T_2}{T_1} = \varepsilon^{\kappa-1}$ (razmerje prostornin), pri Joulu $\frac{T_2}{T_1} = r_p^{(\kappa-1)/\kappa}$ (razmerje tlakov). Pri $r_p = 10$ je $10^{0{,}4} = 2{,}51$ napačno, pravilno je $1{,}93$.« -/
theorem zamenjana_razmerja : (∀ {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ}, Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂ → T₂ / T₁ = e ^ (k - 1)) ∧
    (∀ {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ}, Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂ → T₂ / T₁ = r ^ ((k - 1) / k)) ∧ |(10 : ℝ) ^ (0.4 : ℝ) - 2.51| ≤ 0.005 ∧ |(10 : ℝ) ^ ((1.4 - 1) / 1.4 : ℝ) - 1.93| ≤ 0.005 ∧
      (10 : ℝ) ^ (0.4 : ℝ) ≠ 10 ^ ((1.4 - 1) / 1.4 : ℝ) := by
  have p := p10; have q := j10
  refine ⟨fun c => by have := c.tpos.ne'; rw [(otto c).2.2.1]; field_simp, fun c => by rw [(joule_izpeljava c).1, (joule_izpeljava c).2], ?_, ?_, ?_⟩
  · rw [abs_le]; constructor <;> norm_num at p ⊢ <;> linarith [p.1, p.2]
  · rw [e27, abs_le]; constructor <;> norm_num at q ⊢ <;> linarith [q.1, q.2]
  · rw [e27]; exact fun h => by linarith [p.1, q.2]

example := zamenjana_razmerja.1 (oz)
example := zamenjana_razmerja.2.1 (jz)

/-- 27 °C je 300 K, zaokroženo na cel kelvin; z 27 namesto 300 bi bila Carnotova meja do 2000 K napačna.
trditev: UNI-ULFS-TERMO/krozni-procesi#celzij
besedilo: »$T_1 = 27\,\mathrm{°C}$ vstavi kot $300\,\mathrm{K}$.« -/
theorem celzij : |27 + 273.15 - (300 : ℝ)| ≤ 0.5 ∧ (1 - 27 / 2000 : ℝ) ≠ 1 - 300 / 2000 := ⟨by rw [abs_le]; constructor <;> norm_num, by norm_num⟩

/-- Para s s' < s₄ = s₃ < s'' je mokra (0 < x < 1), zato je h₄ < h''.
trditev: UNI-ULFS-TERMO/krozni-procesi#rankine-mokra
besedilo: »$h_4$ ni $h''$ pri tlaku kondenzatorja; para iz turbine je mokra« -/
theorem rankine_mokra (s₃ s' s'' h' h'' h₄ x : ℝ) (a : s' < s₃) (b : s₃ < s'') (hh : h' < h'') (m : s₃ = x * s'' + (1 - x) * s') (mh : h₄ = x * h'' + (1 - x) * h') : 0 < x ∧ x < 1 ∧ h₄ < h'' ∧ h₄ ≠ h'' := by
  have x0 : 0 < x := by by_contra h; nlinarith
  have x1 : x < 1 := by by_contra h; nlinarith
  have l : h₄ < h'' := by rw [mh]; nlinarith
  exact ⟨x0, x1, l, l.ne⟩

example := rankine_mokra 5 1 9 200 2600 1400 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Krožni proces iz n sprememb: ΔU, delo in izkoristek.
trditev: UNI-ULFS-TERMO/krozni-procesi#krozni-povzetek
besedilo: »Krožni proces: $\Delta U = 0$, $w = q_\mathrm{dov} - q_\mathrm{odv}$, $\eta = 1 - \frac{q_\mathrm{odv}}{q_\mathrm{dov}}$« -/
theorem krozni_povzetek (n : ℕ) (U q a : ℕ → ℝ) (h : ∀ i < n, U (i + 1) - U i = q i - a i) (z : U n = U 0) (w qd qo : ℝ) (hw : w = ∑ i ∈ range n, a i)
    (hd : qd = ∑ i ∈ range n, max (q i) 0) (ho : qo = ∑ i ∈ range n, max (-q i) 0) (h0 : qd ≠ 0) : U n - U 0 = 0 ∧ w = qd - qo ∧ w / qd = 1 - qo / qd := by
  have e := delo_obhoda n U q a h z w qd qo hw hd ho
  exact ⟨by rw [z, sub_self], e, by rw [e]; field_simp⟩

example := krozni_povzetek 2 (fun i => if i = 1 then 5 else 3) (fun i => if i = 0 then 7 else -4) (fun i => if i = 0 then 5 else -2)
  (fun i hi => by interval_cases i <;> norm_num) (by norm_num) _ _ _ rfl rfl rfl (by norm_num [Finset.sum_range_succ])

/-- Ottov izkoristek je odvisen le od ε (in κ): dva procesa z istim ε imata isti izkoristek pri poljubnih temperaturah, prostorninah in toplotah.
trditev: UNI-ULFS-TERMO/krozni-procesi#otto-povzetek
besedilo: »Otto (2 adiabati, 2 izohori): $\eta = 1 - \varepsilon^{1-\kappa}$, odvisen le od kompresijskega razmerja.« -/
theorem otto_povzetek {cv k e T₁ T₂ T₃ T₄ V₁ V₂ cv' S₁ S₂ S₃ S₄ W₁ W₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) (d : Otto cv' k e S₁ S₂ S₃ S₄ W₁ W₂) :
    (cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) = 1 - e ^ (1 - k) ∧
      (cv' * (S₃ - S₂) - cv' * (S₄ - S₁)) / (cv' * (S₃ - S₂)) = (cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) := by
  refine ⟨?_, by rw [otto_i c, otto_i d]⟩
  rw [otto_i c, show 1 - k = -(k - 1) by ring, rpow_neg (by linarith [(otto c).1]), one_div]

example := otto_povzetek oz (otto_z (cv := 3) (T₁ := 280) (T₂ := 560) (T₃ := 800) (T₄ := 400) (by norm_num) one_lt_two one_lt_two (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Dieslov izkoristek in primerjava z Ottovim pri istem ε (cₚ = κcᵥ).
trditev: UNI-ULFS-TERMO/krozni-procesi#diesel-povzetek
besedilo: »Diesel (izobarno dovajanje): $\eta = 1 - \varepsilon^{1-\kappa}\frac{\varphi^\kappa - 1}{\kappa(\varphi - 1)}$; pri enakem $\varepsilon$ slabši od Otta« -/
theorem diesel_povzetek {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) (h : cp = k * cv) :
    (cp * (T₃ - T₂) - cv * (T₄ - T₁)) / (cp * (T₃ - T₂)) = 1 - e ^ (1 - k) * ((f ^ k - 1) / (k * (f - 1))) ∧
      (cp * (T₃ - T₂) - cv * (T₄ - T₁)) / (cp * (T₃ - T₂)) < 1 - e ^ (1 - k) := by
  obtain ⟨hf, p, -⟩ := diesel c
  have e0 : 0 < e := by rw [c.razmerje]; have := c.vpos; have := c.raztezanje; have := c.stisk; exact div_pos (by linarith) (by linarith)
  have r : e ^ (1 - k) = 1 / e ^ (k - 1) := by rw [show 1 - k = -(k - 1) by ring, rpow_neg e0.le, one_div]
  have g : 1 < (f ^ k - 1) / (k * (f - 1)) := by rw [one_lt_div (mul_pos (by linarith [c.kapa]) (by linarith))]; exact bern hf c.kapa
  rw [diesel_i c h, r]
  have : 0 < 1 / e ^ (k - 1) := by positivity
  exact ⟨rfl, by nlinarith⟩

example := diesel_povzetek dz (by norm_num)

/-- Joulov izkoristek in točka največjega dela (delo pri T₂ = √(T₁T₃) ni manjše od dela pri nobenem T₂ > 0 z istima T₁, T₃).
trditev: UNI-ULFS-TERMO/krozni-procesi#joule-povzetek
besedilo: »Joule (2 adiabati, 2 izobari): $\eta = 1 - r_p^{(1-\kappa)/\kappa}$; največje delo pri $T_2 = \sqrt{T_1T_3}$.« -/
theorem joule_povzetek {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂) :
    (cp * (T₃ - T₂) - cp * (T₄ - T₁)) / (cp * (T₃ - T₂)) = 1 - r ^ ((1 - k) / k) ∧ cp * ((T₃ - T₄) - (T₂ - T₁)) = delo cp T₁ T₃ (T₂ / T₁) ∧
      ∀ S > 0, delo cp T₁ T₃ (S / T₁) ≤ delo cp T₁ T₃ (√(T₁ * T₃) / T₁) := by
  obtain ⟨hr, p, a, b, t2, l⟩ := joule c
  have h1 := c.tpos; have t3 := t2.trans c.segrevanje; have t4 := h1.trans l
  refine ⟨?_, ?_, fun S hS => ?_⟩
  · rw [(joule_i c).1, show (1 - k) / k = -((k - 1) / k) by ring, rpow_neg (by linarith), one_div]
  · have e : T₄ = T₃ / (T₂ / T₁) := by rw [(joule_izpeljava c).1]; field_simp
    rw [delo, e]; field_simp
  · have m0 : 0 < √(T₁ * T₃) / T₁ := by have := sqrt_pos.2 (mul_pos h1 t3); positivity
    have e := ((delo_max c.toplota h1 t3 _ m0).2.1).2 (by rw [show T₃ / T₁ = T₁ * T₃ / T₁ ^ 2 by field_simp, sqrt_div (mul_pos h1 t3).le, sqrt_sq h1.le])
    rw [e]; exact (delo_max c.toplota h1 t3 _ (div_pos hS h1)).2.2

example := (joule_povzetek jz).2.2 400 (by norm_num)

/-- Izkoristek Rankinovega procesa in suhost iz s₄ = s₃.
trditev: UNI-ULFS-TERMO/krozni-procesi#rankine-povzetek
besedilo: »Rankine (para): $\eta = \frac{(h_3 - h_4) - (h_2 - h_1)}{h_3 - h_2}$; $x_4$ iz $s_4 = s_3$« -/
theorem rankine_povzetek (s₃ s₄ s' s'' h' h'' h₁ h₂ h₃ h₄ x qd qo : ℝ) (hs : s' < s'') (e : s₄ = s₃) (m : s₄ = x * s'' + (1 - x) * s') (mh : h₄ = x * h'' + (1 - x) * h')
    (c : qd = h₃ - h₂) (d : qo = h₄ - h₁) : (qd - qo) / qd = ((h₃ - h₄) - (h₂ - h₁)) / (h₃ - h₂) ∧ x = (s₃ - s') / (s'' - s') := by
  refine ⟨by rw [c, d]; congr 1; ring, (suhost s₃ s₄ s' s'' h' h'' h₄ x hs e m mh).1⟩

example := rankine_povzetek 5 5 1 9 200 2600 200 205 3000 1400 0.5 _ _ (by norm_num) rfl (by norm_num) (by norm_num) rfl rfl

/-! ## Naloga 1: največje delo Joulovega procesa -/

/-- Delo kot funkcija razmerja a.
trditev: UNI-ULFS-TERMO/krozni-procesi#delo-od-a
besedilo: »Označimo $a = \frac{T_2}{T_1} = \frac{T_3}{T_4}$. Tedaj $T_4 = \frac{T_3}{a}$ in $w(a) = c_p\left[T_3\left(1 - \frac1a\right) - T_1(a - 1)\right]$.« -/
theorem delo_od_a {cp k r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp k r T₁ T₂ T₃ T₄ p₁ p₂) (a : ℝ) (ha : a = T₂ / T₁) :
    a = T₃ / T₄ ∧ T₄ = T₃ / a ∧ cp * (T₃ - T₂) - cp * (T₄ - T₁) = cp * (T₃ * (1 - 1 / a) - T₁ * (a - 1)) := by
  have e : a = T₃ / T₄ := by rw [ha]; exact (joule_izpeljava c).1
  obtain ⟨-, -, -, -, t2, l⟩ := joule c
  have h1 := c.tpos; have t3 := t2.trans c.segrevanje; have t4 := h1.trans l
  have f : T₄ = T₃ / a := by rw [e]; field_simp
  refine ⟨e, f, ?_⟩
  rw [← delo, ha, ← (joule_povzetek c).2.1]; ring

example := delo_od_a jz 2 (by norm_num)

/-- Odvoda dela po a > 0, enolična ničla prvega odvoda in negativen drugi odvod; v ničli je največja vrednost.
trditev: UNI-ULFS-TERMO/krozni-procesi#odvod-dela
besedilo: »Odvod: $w'(a) = c_p\left(\frac{T_3}{a^2} - T_1\right)$, ničla pri $a = \sqrt{T_3/T_1}$; $w''(a) = -\frac{2c_pT_3}{a^3} < 0$, torej maksimum.« -/
theorem odvod_dela {cp T₁ T₃ : ℝ} (hc : 0 < cp) (h1 : 0 < T₁) (h3 : 0 < T₃) : (∀ a > 0, HasDerivAt (delo cp T₁ T₃) (cp * (T₃ / a ^ 2 - T₁)) a ∧ (cp * (T₃ / a ^ 2 - T₁) = 0 ↔ a = √(T₃ / T₁)) ∧
    HasDerivAt (fun a => cp * (T₃ / a ^ 2 - T₁)) (-(2 * cp * T₃ / a ^ 3)) a ∧ -(2 * cp * T₃ / a ^ 3) < 0) ∧ IsMaxOn (delo cp T₁ T₃) (Ioi 0) √(T₃ / T₁) := by
  have s0 : 0 < √(T₃ / T₁) := sqrt_pos.2 (div_pos h3 h1)
  refine ⟨fun a ha => ⟨?_, ?_, ?_, neg_neg_of_pos (by positivity)⟩, fun a ha => ?_⟩
  · have i := ((hasDerivAt_inv ha.ne').const_sub 1).const_mul T₃
    have g := (i.sub (((hasDerivAt_id' a).sub_const 1).const_mul T₁)).const_mul cp
    refine (g.congr_deriv (by field_simp)).congr_of_eventuallyEq (Filter.Eventually.of_forall fun x => ?_)
    simp only [delo, one_div, Pi.sub_apply]
  · rw [mul_eq_zero, or_iff_right hc.ne', sub_eq_zero, div_eq_iff (by positivity), eq_comm (a := a), sqrt_eq_iff_eq_sq (by positivity) ha.le, div_eq_iff h1.ne', mul_comm]
  · have i := ((((hasDerivAt_pow 2 a).inv (by positivity)).const_mul T₃).sub_const T₁).const_mul cp
    refine (i.congr_deriv (by push_cast; field_simp)).congr_of_eventuallyEq (Filter.Eventually.of_forall fun x => ?_)
    simp only [div_eq_mul_inv, Pi.inv_apply]
  · rw [Set.mem_ofPred_eq, ((delo_max hc h1 h3 _ s0).2.1).2 rfl]; exact (delo_max hc h1 h3 a ha).2.2

example := (odvod_dela (cp := 1.005) (T₁ := 290) (T₃ := 1400) (by norm_num) (by norm_num) (by norm_num)).1 2 (by norm_num)

/-- Temperaturi in delo pri a = √(T₃/T₁).
trditev: UNI-ULFS-TERMO/krozni-procesi#delo-v-optimumu
besedilo: »Tedaj $T_2 = T_1a = \sqrt{T_1T_3}$ in $T_4 = \frac{T_3}{a} = \sqrt{T_1T_3}$. Vstavimo: $w_\mathrm{max} = c_p\left(T_3 - 2\sqrt{T_1T_3} + T_1\right) = c_p\left(\sqrt{T_3} - \sqrt{T_1}\right)^2$« -/
theorem delo_v_optimumu {cp T₁ T₃ a : ℝ} (h1 : 0 < T₁) (h3 : 0 < T₃) (ha : a = √(T₃ / T₁)) :
    T₁ * a = √(T₁ * T₃) ∧ T₃ / a = √(T₁ * T₃) ∧ delo cp T₁ T₃ a = cp * (T₃ - 2 * √(T₁ * T₃) + T₁) ∧ cp * (T₃ - 2 * √(T₁ * T₃) + T₁) = cp * (√T₃ - √T₁) ^ 2 := by
  have s1 := sq_sqrt h1.le; have s3 := sq_sqrt h3.le
  have r1 := sqrt_pos.2 h1; have r3 := sqrt_pos.2 h3
  rw [sqrt_div h3.le] at ha
  have m : √(T₁ * T₃) = √T₁ * √T₃ := sqrt_mul h1.le _
  have x : T₁ * a = √(T₁ * T₃) := by rw [ha, m]; nth_rewrite 1 [← s1]; field_simp
  have y : T₃ / a = √(T₁ * T₃) := by rw [ha, m]; nth_rewrite 1 [← s3]; field_simp
  refine ⟨x, y, ?_, by rw [m]; linear_combination -cp * s3 - cp * s1⟩
  rw [delo, show T₃ * (1 - 1 / a) - T₁ * (a - 1) = T₃ - T₃ / a - (T₁ * a - T₁) by ring, x, y]; ring

example := delo_v_optimumu (cp := 1.005) (T₁ := 290) (T₃ := 1400) (by norm_num) (by norm_num) rfl

/-- pomozno -/
theorem koreni : (17.0293 < √(290 : ℝ) ∧ √(290 : ℝ) < 17.0294) ∧ (37.4165 < √(1400 : ℝ) ∧ √(1400 : ℝ) < 37.4166) ∧ √(1600 : ℝ) = 40 ∧ (637.18 < √(290 * 1400 : ℝ) ∧ √(290 * 1400 : ℝ) < 637.19) ∧
    681.17 < √(290 * 1600 : ℝ) ∧ √(290 * 1600 : ℝ) < 681.18 :=
  ⟨kor (by norm_num) (by norm_num) (by norm_num), kor (by norm_num) (by norm_num) (by norm_num), by rw [show (1600 : ℝ) = 40 ^ 2 by norm_num, sqrt_sq (by norm_num)],
    kor (by norm_num) (by norm_num) (by norm_num), kor (by norm_num) (by norm_num) (by norm_num)⟩

/-- Tlačno razmerje pri največjem delu: r = a^(κ/(κ−1)) z a = T₂/T₁, torej r = (T₃/T₁)^1,75 pri κ = 1,4.
pomozno -/
theorem optimum {cp r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule cp 1.4 r T₁ T₂ T₃ T₄ p₁ p₂) (h : T₂ = √(T₁ * T₃)) : r = (T₂ / T₁) ^ (1.4 / (1.4 - 1) : ℝ) ∧ r = (T₃ / T₁) ^ (1.75 : ℝ) := by
  obtain ⟨hr, -, a, -, t2, -⟩ := joule c
  have h1 := c.tpos; have t3 := t2.trans c.segrevanje
  have r0 : 0 < r := by linarith
  have e : T₂ / T₁ = r ^ ((1.4 - 1) / 1.4 : ℝ) := by rw [a]; field_simp
  have x : r = (T₂ / T₁) ^ (1.4 / (1.4 - 1) : ℝ) := by rw [e, ← rpow_mul r0.le]; norm_num
  refine ⟨x, ?_⟩
  have y : T₂ / T₁ = (T₃ / T₁) ^ (1 / 2 : ℝ) := by
    rw [← sqrt_eq_rpow, h, show T₃ / T₁ = T₁ * T₃ / T₁ ^ 2 by field_simp, sqrt_div (mul_pos h1 t3).le, sqrt_sq h1.le]
  rw [x, y, ← rpow_mul (div_pos t3 h1).le]; norm_num

/-- Optimalno razmerje pri T₃ = 1400 K.
trditev: UNI-ULFS-TERMO/krozni-procesi#optimum-1400
besedilo: »$T_2 = \sqrt{290 \cdot 1400} = 637{,}2\,\mathrm{K}$; ker je $r_p = a^{\kappa/(\kappa-1)}$, je $r_p = \left(\frac{1400}{290}\right)^{1{,}75} = 15{,}7$.« -/
theorem optimum_1400 {r T₂ T₄ p₁ p₂ : ℝ} (c : Joule 1.005 1.4 r 290 T₂ 1400 T₄ p₁ p₂) (h : T₂ = √(290 * 1400)) :
    |T₂ - 637.2| ≤ 0.05 ∧ r = (T₂ / 290) ^ (1.4 / (1.4 - 1) : ℝ) ∧ r = (1400 / 290) ^ (1.75 : ℝ) ∧ |r - 15.7| ≤ 0.05 := by
  obtain ⟨a, b⟩ := optimum c h
  obtain ⟨-, -, -, m, -⟩ := koreni
  have q := pw (x := 1400 / 290) (a := 1400 / 290) (b := 1400 / 290) (l := 15.72) (h := 15.73) (e := 1.75) 7 4 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [h]; exact meja (by linarith [m.1]) (by linarith [m.2]), a, b, ?_⟩
  rw [← b] at q; exact meja (by linarith [q.1]) (by linarith [q.2])

/-- Optimalni Joulov proces pri T₁ = 290 in dani T₃.
pomozno -/
theorem optimum_z (T₃ : ℝ) (h3 : 290 < T₃) : Joule 1.005 1.4 ((T₃ / 290) ^ (1.75 : ℝ)) 290 √(290 * T₃) T₃ √(290 * T₃) 1 ((T₃ / 290) ^ (1.75 : ℝ)) := by
  have t3 : 0 < T₃ := by linarith
  have g : 1 < T₃ / 290 := (one_lt_div (by norm_num)).2 h3
  have m0 : 0 < √(290 * T₃) := sqrt_pos.2 (by positivity)
  have ms := sq_sqrt (show 0 ≤ 290 * T₃ by positivity)
  have e : ((T₃ / 290) ^ (1.75 : ℝ)) ^ ((1.4 - 1) / 1.4 : ℝ) = √(290 * T₃) / 290 := by
    rw [← rpow_mul (by positivity), show (1.75 * ((1.4 - 1) / 1.4) : ℝ) = 1 / 2 by norm_num, ← sqrt_eq_rpow, show T₃ / 290 = 290 * T₃ / 290 ^ 2 by field_simp, sqrt_div (by positivity), sqrt_sq (by norm_num)]
  refine joule_z (by norm_num) (by norm_num) (one_lt_rpow g (by norm_num)) (by norm_num) ((sqrt_lt' t3).2 (by nlinarith)) (by rw [e]; field_simp) (by rw [e, ← mul_div_assoc, ← sq, ms]; field_simp)

example := optimum_1400 (optimum_z 1400 (by norm_num)) rfl

/-- pomozno -/
theorem optimum_w {r T₁ T₂ T₃ T₄ p₁ p₂ : ℝ} (c : Joule 1.005 1.4 r T₁ T₂ T₃ T₄ p₁ p₂) (h : T₂ = √(T₁ * T₃)) :
    1.005 * (T₃ - T₂) - 1.005 * (T₄ - T₁) = 1.005 * (√T₃ - √T₁) ^ 2 := by
  obtain ⟨-, -, -, -, t2, l⟩ := joule c
  have h1 := c.tpos; have t4 := h1.trans l
  have h3 : T₁ < T₃ := by
    refine lt_trans ?_ c.segrevanje
    rw [(joule c).2.2.1]; exact lt_mul_of_one_lt_right h1 (joule c).2.1
  have := ((najvecje_delo c.toplota h1 h3).2 T₂ T₄ t2 t4 (joule_izpeljava c).1).2
    ⟨h, by
      have e := (joule_izpeljava c).1
      have t3 := t2.trans c.segrevanje
      rw [div_eq_div_iff h1.ne' t4.ne'] at e
      have ms := sq_sqrt (mul_pos h1 t3).le
      rw [← h] at ms ⊢
      exact mul_left_cancel₀ t2.ne' (by nlinarith)⟩
  linarith

/-- Največje delo pri T₃ = 1400 K.
trditev: UNI-ULFS-TERMO/krozni-procesi#najvecje-1400
besedilo: »$w_\mathrm{max} = 1{,}005 \cdot (37{,}417 - 17{,}029)^2 = 417{,}7\,\mathrm{kJ/kg}$.« -/
theorem najvecje_1400 {r T₂ T₄ p₁ p₂ : ℝ} (c : Joule 1.005 1.4 r 290 T₂ 1400 T₄ p₁ p₂) (h : T₂ = √(290 * 1400)) :
    1.005 * (1400 - T₂) - 1.005 * (T₄ - 290) = 1.005 * (√1400 - √290) ^ 2 ∧ |√1400 - 37.417| ≤ 0.0005 ∧ |√290 - 17.029| ≤ 0.0005 ∧
      |1.005 * (√1400 - √290) ^ 2 - 417.7| ≤ 0.05 ∧ |1.005 * (37.417 - 17.029) ^ 2 - (417.7 : ℝ)| ≤ 0.05 := by
  obtain ⟨a, b, -⟩ := koreni
  refine ⟨optimum_w c h, meja (by linarith [b.1]) (by linarith [b.2]), meja (by linarith [a.1]) (by linarith [a.2]), ?_, by rw [abs_le]; constructor <;> norm_num⟩
  have u : 20.3871 < √1400 - √290 := by linarith [a.2, b.1]
  have v : √1400 - √290 < 20.3873 := by linarith [a.1, b.2]
  refine meja ?_ ?_ <;> norm_num at u v ⊢ <;> nlinarith

example := najvecje_1400 (optimum_z 1400 (by norm_num)) rfl

/-- Izkoristek pri optimumu za 1400 K.
trditev: UNI-ULFS-TERMO/krozni-procesi#izkoristek-1400
besedilo: »Izkoristek: $\eta = 1 - \frac{290}{637{,}2} = 0{,}545$.« -/
theorem izkoristek_1400 {r T₂ T₄ p₁ p₂ : ℝ} (c : Joule 1.005 1.4 r 290 T₂ 1400 T₄ p₁ p₂) (h : T₂ = √(290 * 1400)) :
    (1.005 * (1400 - T₂) - 1.005 * (T₄ - 290)) / (1.005 * (1400 - T₂)) = 1 - 290 / T₂ ∧ |1 - 290 / T₂ - 0.545| ≤ 0.0005 ∧ |1 - 290 / 637.2 - (0.545 : ℝ)| ≤ 0.0005 := by
  obtain ⟨-, -, -, m, -⟩ := koreni
  rw [← h] at m
  refine ⟨(joule_i c).1.trans (joule_i c).2, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  have k := abs_le.1 (ulomek (x := 290) (by linarith [m.1] : 0 < T₂) 0.455 0.0005 (by linarith [m.1, m.2]) (by linarith [m.1, m.2]))
  exact meja (by linarith [k.2]) (by linarith [k.1])

example := izkoristek_1400 (optimum_z 1400 (by norm_num)) rfl

/-- Optimalno razmerje pri T₃ = 1600 K.
trditev: UNI-ULFS-TERMO/krozni-procesi#optimum-1600
besedilo: »(c) Pri $T_3 = 1600\,\mathrm{K}$: $T_2 = \sqrt{290 \cdot 1600} = 681{,}2\,\mathrm{K}$, $r_p = \left(\frac{1600}{290}\right)^{1{,}75} = 19{,}9$.« -/
theorem optimum_1600 {r T₂ T₄ p₁ p₂ : ℝ} (c : Joule 1.005 1.4 r 290 T₂ 1600 T₄ p₁ p₂) (h : T₂ = √(290 * 1600)) :
    |T₂ - 681.2| ≤ 0.05 ∧ r = (1600 / 290) ^ (1.75 : ℝ) ∧ |r - 19.9| ≤ 0.05 := by
  obtain ⟨-, b⟩ := optimum c h
  obtain ⟨-, -, -, -, m⟩ := koreni
  have q := pw (x := 1600 / 290) (a := 1600 / 290) (b := 1600 / 290) (l := 19.86) (h := 19.87) (e := 1.75) 7 4 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [h]; exact meja (by linarith [m.1]) (by linarith [m.2]), b, ?_⟩
  rw [← b] at q; exact meja (by linarith [q.1]) (by linarith [q.2])

example := optimum_1600 (optimum_z 1600 (by norm_num)) rfl

/-- Največje delo pri T₃ = 1600 K in razmerje do prejšnjega.
trditev: UNI-ULFS-TERMO/krozni-procesi#najvecje-1600
besedilo: »$w_\mathrm{max} = 1{,}005 \cdot (40 - 17{,}029)^2 = 530{,}3\,\mathrm{kJ/kg}$, kar je $\frac{530{,}3}{417{,}7} = 1{,}27$-krat več.« -/
theorem najvecje_1600 {r T₂ T₄ p₁ p₂ : ℝ} (c : Joule 1.005 1.4 r 290 T₂ 1600 T₄ p₁ p₂) (h : T₂ = √(290 * 1600)) :
    1.005 * (1600 - T₂) - 1.005 * (T₄ - 290) = 1.005 * (40 - √290) ^ 2 ∧ |1.005 * (40 - √290) ^ 2 - 530.3| ≤ 0.05 ∧ |1.005 * (40 - 17.029) ^ 2 - (530.3 : ℝ)| ≤ 0.05 ∧
      |1.005 * (40 - √290) ^ 2 / (1.005 * (√1400 - √290) ^ 2) - 1.27| ≤ 0.005 ∧ |530.3 / 417.7 - (1.27 : ℝ)| ≤ 0.005 := by
  obtain ⟨a, b, d, -⟩ := koreni
  have w := optimum_w c h
  rw [d] at w
  have u : 20.3871 < √1400 - √290 := by linarith [a.2, b.1]
  have v : √1400 - √290 < 20.3873 := by linarith [a.1, b.2]
  have x : 22.9706 < 40 - √290 := by linarith [a.2]
  have y : 40 - √290 < 22.9707 := by linarith [a.1]
  have u2 : 415.633 < (√1400 - √290) ^ 2 ∧ (√1400 - √290) ^ 2 < 415.643 := by constructor <;> norm_num at u v ⊢ <;> nlinarith
  have x2 : 527.648 < (40 - √290) ^ 2 ∧ (40 - √290) ^ 2 < 527.654 := by constructor <;> norm_num at x y ⊢ <;> nlinarith
  refine ⟨w, meja (by linarith [x2.1]) (by linarith [x2.2]), by rw [abs_le]; constructor <;> norm_num, ulomek (by linarith [u2.1]) _ _ ?_ ?_, by rw [abs_le]; constructor <;> norm_num⟩ <;>
    linarith [u2.1, u2.2, x2.1, x2.2]

example := najvecje_1600 (optimum_z 1600 (by norm_num)) rfl

/-- Izkoristek pri optimumu za 1600 K.
trditev: UNI-ULFS-TERMO/krozni-procesi#izkoristek-1600
besedilo: »Novi izkoristek: $\eta = 1 - \frac{290}{681{,}2} = 0{,}574$.« -/
theorem izkoristek_1600 {r T₂ T₄ p₁ p₂ : ℝ} (c : Joule 1.005 1.4 r 290 T₂ 1600 T₄ p₁ p₂) (h : T₂ = √(290 * 1600)) :
    (1.005 * (1600 - T₂) - 1.005 * (T₄ - 290)) / (1.005 * (1600 - T₂)) = 1 - 290 / T₂ ∧ |1 - 290 / T₂ - 0.574| ≤ 0.0005 ∧ |1 - 290 / 681.2 - (0.574 : ℝ)| ≤ 0.0005 := by
  obtain ⟨-, -, -, -, m⟩ := koreni
  rw [← h] at m
  refine ⟨(joule_i c).1.trans (joule_i c).2, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  have k := abs_le.1 (ulomek (x := 290) (by linarith [m.1] : 0 < T₂) 0.426 0.0005 (by linarith [m.1, m.2]) (by linarith [m.1, m.2]))
  exact meja (by linarith [k.2]) (by linarith [k.1])

example := izkoristek_1600 (optimum_z 1600 (by norm_num)) rfl

/-! ## Naloga 2 -/

/-- Ottov izkoristek s temperaturami.
trditev: UNI-ULFS-TERMO/krozni-procesi#naloga-otto-toploti
besedilo: »(a) Toploti: $q_\mathrm{dov} = c_v(T_3 - T_2)$, $q_\mathrm{odv} = c_v(T_4 - T_1)$, zato $\eta = 1 - \frac{T_4 - T_1}{T_3 - T_2}$.« -/
theorem naloga_otto_toploti {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) (qd qo : ℝ) (hd : qd = cv * (T₃ - T₂)) (ho : qo = cv * (T₄ - T₁)) :
    (qd - qo) / qd = 1 - (T₄ - T₁) / (T₃ - T₂) := by
  have h1 := c.toplota.ne'; have h2 : T₃ - T₂ ≠ 0 := (sub_pos.2 c.segrevanje).ne'
  rw [hd, ho]; field_simp

example := naloga_otto_toploti oz _ _ rfl rfl

/-- Temperaturi iz obeh adiabat med istima prostorninama, za splošni eksponent κ in V₁, V₂ > 0.
trditev: UNI-ULFS-TERMO/krozni-procesi#naloga-otto-adiabati
besedilo: »Adiabati 1–2 in 3–4 potekata med $V_1$ in $V_2$: iz $TV^{\kappa-1} = \mathrm{konst.}$ je $T_2 = T_1\varepsilon^{\kappa-1}$ in $T_3 = T_4\varepsilon^{\kappa-1}$.« -/
theorem naloga_otto_adiabati {k T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (h1 : 0 < V₁) (h2 : 0 < V₂) (a : T₁ * V₁ ^ (k - 1) = T₂ * V₂ ^ (k - 1)) (b : T₃ * V₂ ^ (k - 1) = T₄ * V₁ ^ (k - 1)) :
    T₂ = T₁ * (V₁ / V₂) ^ (k - 1) ∧ T₃ = T₄ * (V₁ / V₂) ^ (k - 1) := ⟨adi h1 h2 a, adi h1 h2 b.symm⟩

example := naloga_otto_adiabati (k := 2) (T₁ := 300) (T₂ := 600) (T₃ := 1000) (T₄ := 500) (V₁ := 2) (V₂ := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlika temperatur in izkoristek 1 − ε^(1−κ).
trditev: UNI-ULFS-TERMO/krozni-procesi#naloga-otto-izid
besedilo: »Odštejemo: $T_3 - T_2 = \varepsilon^{\kappa-1}(T_4 - T_1)$, torej $\eta_\mathrm{O} = 1 - \varepsilon^{1-\kappa}$.« -/
theorem naloga_otto_izid {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) :
    T₃ - T₂ = e ^ (k - 1) * (T₄ - T₁) ∧ (cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) = 1 - e ^ (1 - k) := ⟨(otto c).2.2.2.2.1, (otto_povzetek c c).1⟩

example := naloga_otto_izid oz

/-- Pomožna funkcija iz naloge 2. -/
noncomputable def gf (k x : ℝ) : ℝ := x ^ k - 1 - k * (x - 1)

/-- Vrednost v 1 je 0; 1 je za κ > 1 edina ničla na [1, ∞).
trditev: UNI-ULFS-TERMO/krozni-procesi#funkcija-g
besedilo: »(b) Naj bo $g(\varphi) = \varphi^\kappa - 1 - \kappa(\varphi - 1)$. Velja $g(1) = 0$.« -/
theorem funkcija_g (k : ℝ) (hk : 1 < k) : (∀ x, gf k x = x ^ k - 1 - k * (x - 1)) ∧ gf k 1 = 0 ∧ ∀ x ≥ 1, gf k x = 0 → x = 1 := by
  refine ⟨fun x => rfl, by simp [gf], fun x hx h => ?_⟩
  by_contra n
  have := bern (lt_of_le_of_ne hx (Ne.symm n)) hk
  rw [gf] at h; linarith

example := (funkcija_g 1.4 (by norm_num)).2.2 1 (by norm_num) (by simp [gf])

/-- Odvod in njegov predznak.
trditev: UNI-ULFS-TERMO/krozni-procesi#odvod-g
besedilo: »Odvod: $g'(\varphi) = \kappa\left(\varphi^{\kappa-1} - 1\right)$, ki je za $\varphi > 1$ in $\kappa > 1$ pozitiven.« -/
theorem odvod_g (k x : ℝ) (hk : 1 < k) (hx : 1 < x) : HasDerivAt (gf k) (k * (x ^ (k - 1) - 1)) x ∧ 0 < k * (x ^ (k - 1) - 1) := by
  have x0 : x ≠ 0 := by linarith
  refine ⟨?_, mul_pos (by linarith) (sub_pos.2 (one_lt_rpow hx (by linarith)))⟩
  exact (((hasDerivAt_rpow_const (Or.inl x0)).sub_const 1).sub (((hasDerivAt_id' x).sub_const 1).const_mul k)).congr_deriv (by ring)

example := odvod_g 1.4 2 (by norm_num) (by norm_num)

/-- Neenakost in kvocient.
trditev: UNI-ULFS-TERMO/krozni-procesi#neenakost-g
besedilo: »Zato je $g(\varphi) > 0$ za $\varphi > 1$, torej $\varphi^\kappa - 1 > \kappa(\varphi - 1)$ in kvocient je večji od $1$ (to je Bernoullijeva neenakost).« -/
theorem neenakost_g (k x : ℝ) (hk : 1 < k) (hx : 1 < x) : 0 < gf k x ∧ k * (x - 1) < x ^ k - 1 ∧ 1 < (x ^ k - 1) / (k * (x - 1)) := by
  have b := bern hx hk
  exact ⟨by rw [gf]; linarith, b, by rw [one_lt_div (mul_pos (by linarith) (by linarith))]; exact b⟩

example := neenakost_g 1.4 2 (by norm_num) (by norm_num)

/-- Dieslov izkoristek je manjši od Ottovega pri istem ε in κ (cₚ = κcᵥ).
trditev: UNI-ULFS-TERMO/krozni-procesi#naloga-odgovor
besedilo: »Odgovor: $\eta_\mathrm{D} = 1 - \varepsilon^{1-\kappa} \cdot (\text{faktor} > 1) < \eta_\mathrm{O}$« -/
theorem naloga_odgovor {cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv k e f T₁ T₂ T₃ T₄ V₁ V₂ V₃) (h : cp = k * cv) {cv' S₁ S₂ S₃ S₄ W₁ W₂ : ℝ}
    (o : Otto cv' k e S₁ S₂ S₃ S₄ W₁ W₂) : ∃ q > 1, (cp * (T₃ - T₂) - cv * (T₄ - T₁)) / (cp * (T₃ - T₂)) = 1 - e ^ (1 - k) * q ∧
      1 - e ^ (1 - k) * q < (cv' * (S₃ - S₂) - cv' * (S₄ - S₁)) / (cv' * (S₃ - S₂)) := by
  obtain ⟨a, b⟩ := diesel_povzetek c h
  exact ⟨_, (diesel_slabsi c h o).1, a, by rw [← a, (otto_povzetek o o).1]; exact b⟩

example := naloga_odgovor dz (by norm_num) (otto_z (cv := 1) (k := 2) (e := 4) (T₁ := 300) (T₂ := 1200) (T₃ := 2000) (T₄ := 500) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num))

/-! ## Naloga 3: Ottov motor z omejenim tlakom -/

/-- Tlaka p₂ in p₃ v Ottovem procesu iz plinskega zakona.
pomozno -/
theorem otto_p {cv k e T₁ T₂ T₃ T₄ V₁ V₂ p₁ p₂ p₃ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) (g : p₂ * V₂ / T₂ = p₁ * V₁ / T₁) (g' : p₃ * V₂ / T₃ = p₁ * V₁ / T₁) :
    p₂ = p₁ * (e * e ^ (k - 1)) ∧ p₃ = p₁ * e * T₃ / T₁ ∧ p₃ / T₃ = p₂ / T₂ ∧ 0 < T₂ ∧ 0 < T₃ ∧ e * e ^ (k - 1) = e ^ k := by
  obtain ⟨he, p, a, -⟩ := otto c
  have t1 := c.tpos; have v2 := c.vpos
  have t2 : 0 < T₂ := by rw [a]; exact mul_pos t1 (by linarith)
  have t3 := t2.trans c.segrevanje
  have v : V₁ = e * V₂ := by rw [c.razmerje]; field_simp
  have x : p₂ = p₁ * e * T₂ / T₁ := by rw [v] at g; field_simp at g ⊢; linarith
  have y : p₃ = p₁ * e * T₃ / T₁ := by rw [v] at g'; field_simp at g' ⊢; linarith
  exact ⟨by rw [x, a]; field_simp, y, by rw [x, y]; field_simp, t2, t3, by rw [rpow_sub_one (by linarith)]; field_simp⟩

/-- Stanje po kompresiji.
trditev: UNI-ULFS-TERMO/krozni-procesi#tlak-kompresija
besedilo: »Po kompresiji: $T_2 = 300 \cdot 10^{0{,}4} = 753{,}6\,\mathrm{K}$ in $p_2 = 10^{1{,}4}\,\mathrm{bar} = 25{,}12\,\mathrm{bar}$.« -/
theorem tlak_kompresija {cv T₂ T₃ T₄ V₁ V₂ p₂ : ℝ} (c : Otto cv 1.4 10 300 T₂ T₃ T₄ V₁ V₂) (g : p₂ * V₂ / T₂ = 1 * V₁ / 300) :
    T₂ = 300 * 10 ^ (0.4 : ℝ) ∧ |T₂ - 753.6| ≤ 0.05 ∧ p₂ = 10 ^ (1.4 : ℝ) ∧ |p₂ - 25.12| ≤ 0.005 := by
  have a := (otto c).2.2.1
  have t3 : 0 < T₃ := by have := otto c; exact lt_trans (by rw [this.2.2.1]; exact mul_pos (by norm_num) (by linarith [this.2.1])) c.segrevanje
  obtain ⟨x, -, -, -, -, y⟩ := otto_p (p₃ := V₁ / 300 * T₃ / V₂) c g (by have := c.vpos; field_simp)
  have p := p10
  rw [e04] at a x y
  refine ⟨a, by rw [a]; exact meja (by linarith [p.1]) (by linarith [p.2]), by rw [x, y, one_mul], by rw [x]; exact meja (by linarith [p.1]) (by linarith [p.2])⟩

/-- pomozno -/
theorem tlak_z (T₃ : ℝ) (h : 300 * (10 : ℝ) ^ (1.4 - 1 : ℝ) < T₃) : Otto 0.718 1.4 10 300 (300 * 10 ^ (1.4 - 1 : ℝ)) T₃ (T₃ / 10 ^ (1.4 - 1 : ℝ)) 10 1 :=
  otto_z (by norm_num) (by norm_num) (by norm_num) (by norm_num) h rfl (by rw [div_mul_cancel₀ _ (by positivity)])
/-- pomozno -/
theorem tlak_z' : 300 * (10 : ℝ) ^ (1.4 - 1 : ℝ) < 2400 := by rw [e04]; linarith [p10.2]

example := tlak_kompresija (tlak_z 2400 (tlak_z')) (p₂ := 10 * 10 ^ (1.4 - 1 : ℝ)) (by have : (0 : ℝ) < 10 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp)

/-- Temperatura pri p₃ = 80 bar je natanko 2400 K; tlak ne preseže 80 bar natanko tedaj, ko T₃ ≤ 2400.
trditev: UNI-ULFS-TERMO/krozni-procesi#tlak-izohora
besedilo: »Izohora 2–3: $\frac{p_3}{T_3} = \frac{p_2}{T_2}$, zato pri $p_3 = 80\,\mathrm{bar}$ dobimo $T_3 = 753{,}6 \cdot \frac{80}{25{,}12} = 2400\,\mathrm{K}$.« -/
theorem tlak_izohora {cv T₂ T₃ T₄ V₁ V₂ p₂ p₃ : ℝ} (c : Otto cv 1.4 10 300 T₂ T₃ T₄ V₁ V₂) (g : p₂ * V₂ / T₂ = 1 * V₁ / 300) (g' : p₃ * V₂ / T₃ = 1 * V₁ / 300) :
    p₃ / T₃ = p₂ / T₂ ∧ (p₃ = 80 → T₃ = T₂ * (80 / p₂) ∧ T₃ = 2400) ∧ (p₃ ≤ 80 ↔ T₃ ≤ 2400) ∧ 753.6 * (80 / 25.12) = (2400 : ℝ) := by
  obtain ⟨-, y, z, t2, t3, -⟩ := otto_p c g g'
  refine ⟨z, fun h => ⟨?_, by rw [h] at y; linarith⟩, by rw [y]; constructor <;> intro h <;> linarith, by norm_num⟩
  have p2 : p₂ ≠ 0 := fun w => by rw [w, zero_div, h, div_eq_zero_iff] at z; rcases z with z | z <;> linarith
  rw [h, div_eq_div_iff t3.ne' t2.ne'] at z; field_simp; linarith

example := (tlak_izohora (tlak_z 2400 (tlak_z')) (p₂ := 10 * 10 ^ (1.4 - 1 : ℝ)) (p₃ := 80) (by have : (0 : ℝ) < 10 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp) (by norm_num)).2.1 rfl

/-- Največja toplota: pri vsakem procesu s p₃ ≤ 80 bar je q_dov ≤ 0,718·(2400 − T₂), enakost velja natanko pri p₃ = 80 bar.
trditev: UNI-ULFS-TERMO/krozni-procesi#najvecja-toplota
besedilo: »Največja toplota: $q_\mathrm{dov} = 0{,}718 \cdot (2400 - 753{,}6) = 1182\,\mathrm{kJ/kg}$.« -/
theorem najvecja_toplota {T₂ T₃ T₄ V₁ V₂ p₂ p₃ : ℝ} (c : Otto 0.718 1.4 10 300 T₂ T₃ T₄ V₁ V₂) (g : p₂ * V₂ / T₂ = 1 * V₁ / 300) (g' : p₃ * V₂ / T₃ = 1 * V₁ / 300) :
    (p₃ ≤ 80 → 0.718 * (T₃ - T₂) ≤ 0.718 * (2400 - T₂)) ∧ (p₃ = 80 ↔ 0.718 * (T₃ - T₂) = 0.718 * (2400 - T₂)) ∧ |0.718 * (2400 - T₂) - 1182| ≤ 0.5 ∧ |0.718 * (2400 - 753.6) - (1182 : ℝ)| ≤ 0.5 := by
  have y := (otto_p c g g').2.1
  have m := abs_le.1 (tlak_kompresija c g).2.1
  refine ⟨fun h => ?_, by rw [y]; constructor <;> intro h <;> linarith, meja (by linarith [m.2]) (by linarith [m.1]), by rw [abs_le]; constructor <;> norm_num⟩
  have := (tlak_izohora c g g').2.2.1.1 h; linarith

example := (najvecja_toplota (tlak_z 2400 (tlak_z')) (p₂ := 10 * 10 ^ (1.4 - 1 : ℝ)) (p₃ := 80) (by have : (0 : ℝ) < 10 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp) (by norm_num)).1 le_rfl

/-- Izkoristek in delo pri največji dovedeni toploti (T₃ = 2400 K).
trditev: UNI-ULFS-TERMO/krozni-procesi#tlak-delo
besedilo: »Izkoristek je $\eta = 1 - \frac{1}{2{,}512} = 0{,}602$, zato $w = 0{,}6019 \cdot 1182 = 711{,}5\,\mathrm{kJ/kg}$.« -/
theorem tlak_delo {T₂ T₄ V₁ V₂ : ℝ} (c : Otto 0.718 1.4 10 300 T₂ 2400 T₄ V₁ V₂) :
    |(0.718 * (2400 - T₂) - 0.718 * (T₄ - 300)) / (0.718 * (2400 - T₂)) - 0.602| ≤ 0.0005 ∧ |1 - 1 / 2.512 - (0.602 : ℝ)| ≤ 0.0005 ∧
      |0.718 * (2400 - T₂) - 0.718 * (T₄ - 300) - 711.5| ≤ 0.05 ∧ |0.6019 * 1182 - (711.5 : ℝ)| ≤ 0.1 := by
  have p := p10
  obtain ⟨-, -, a, b, -⟩ := otto c
  rw [e04] at a b
  have t4 : 955.45 < T₄ ∧ T₄ < 955.465 := by constructor <;> nlinarith [p.1, p.2]
  refine ⟨?_, by rw [abs_le]; constructor <;> norm_num, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [otto_i c, e04]; refine izk (by linarith [p.1]) _ _ ?_ ?_ <;> linarith [p.1, p.2]
  · rw [a]; exact meja (by linarith [p.2, t4.2]) (by linarith [p.1, t4.1])

example := tlak_delo (tlak_z 2400 (tlak_z'))

/-- Temperatura izpuha (nezaokroženo 955,46; z imenovalcem 2,512 je kvocient 955,41).
trditev: UNI-ULFS-TERMO/krozni-procesi#tlak-izpuh
besedilo: »Izpuh: $T_4 = \frac{2400}{2{,}512} = 955{,}4\,\mathrm{K}$.« -/
theorem tlak_izpuh {cv T₂ T₄ V₁ V₂ : ℝ} (c : Otto cv 1.4 10 300 T₂ 2400 T₄ V₁ V₂) : T₄ = 2400 / 10 ^ (0.4 : ℝ) ∧ |T₄ - 955.4| ≤ 0.1 ∧ |2400 / 2.512 - (955.4 : ℝ)| ≤ 0.05 := by
  have p := p10
  have b := (otto c).2.2.2.1
  rw [e04] at b
  have r : (0 : ℝ) < 10 ^ (0.4 : ℝ) := by linarith [p.1]
  have e : T₄ = 2400 / 10 ^ (0.4 : ℝ) := by rw [eq_div_iff r.ne', ← b]
  exact ⟨e, by rw [e]; exact ulomek r _ _ (by linarith [p.2]) (by linarith [p.1]), by rw [abs_le]; constructor <;> norm_num⟩

example := tlak_izpuh (tlak_z 2400 (tlak_z'))

/-! ## Korak za korakom: Otto z ε = 8 -/

/-- pomozno -/
theorem osem {T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto 0.718 1.4 8 300 T₂ T₃ T₄ V₁ V₂) (h : 0.718 * (T₃ - T₂) = 1000) :
    T₂ = 300 * 8 ^ (0.4 : ℝ) ∧ T₃ = T₄ * 8 ^ (0.4 : ℝ) ∧ (689.217 < T₂ ∧ T₂ < 689.22) ∧ (2081.97 < T₃ ∧ T₃ < 2081.98) ∧ (906.22 < T₄ ∧ T₄ < 906.24) := by
  have p := p8
  obtain ⟨-, -, a, b, -⟩ := otto c
  rw [e04] at a b
  have m : 689.217 < T₂ ∧ T₂ < 689.22 := by rw [a]; exact ⟨by linarith [p.1], by linarith [p.2]⟩
  have n : 2081.97 < T₃ ∧ T₃ < 2081.98 := ⟨by linarith [m.1], by linarith [m.2]⟩
  exact ⟨a, b, m, n, by constructor <;> nlinarith [p.1, p.2, n.1, n.2]⟩

/-- pomozno -/
theorem osem_z : Otto 0.718 1.4 8 300 (300 * 8 ^ (1.4 - 1 : ℝ)) (300 * 8 ^ (1.4 - 1 : ℝ) + 1000 / 0.718) ((300 * 8 ^ (1.4 - 1 : ℝ) + 1000 / 0.718) / 8 ^ (1.4 - 1 : ℝ)) 8 1 :=
  otto_z (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by rw [div_mul_cancel₀ _ (by positivity)])

/-- Stanje po kompresiji.
trditev: UNI-ULFS-TERMO/krozni-procesi#osem-kompresija
besedilo: »$T_2 = 300 \cdot 8^{0{,}4} = 689{,}2\,\mathrm{K}$, $p_2 = 8^{1{,}4}\,\mathrm{bar} = 18{,}38\,\mathrm{bar}$.« -/
theorem osem_kompresija {T₂ T₃ T₄ V₁ V₂ p₂ : ℝ} (c : Otto 0.718 1.4 8 300 T₂ T₃ T₄ V₁ V₂) (h : 0.718 * (T₃ - T₂) = 1000) (g : p₂ * V₂ / T₂ = 1 * V₁ / 300) :
    T₂ = 300 * 8 ^ (0.4 : ℝ) ∧ |T₂ - 689.2| ≤ 0.05 ∧ p₂ = 8 ^ (1.4 : ℝ) ∧ |p₂ - 18.38| ≤ 0.005 := by
  obtain ⟨a, -, m, n, -⟩ := osem c h
  obtain ⟨x, -, -, -, -, y⟩ := otto_p (p₃ := V₁ / 300 * T₃ / V₂) c g (by have := c.vpos; have : T₃ ≠ 0 := (show (0 : ℝ) < T₃ from lt_trans (by norm_num) n.1).ne'; field_simp)
  have p := p8
  rw [e04] at x y
  exact ⟨a, meja (by linarith [m.1]) (by linarith [m.2]), by rw [x, y, one_mul], by rw [x]; exact meja (by linarith [p.1]) (by linarith [p.2])⟩

example := osem_kompresija (osem_z) (by ring) (p₂ := 8 * 8 ^ (1.4 - 1 : ℝ)) (by have : (0 : ℝ) < 8 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp)

/-- Stanje po izohornem dovajanju.
trditev: UNI-ULFS-TERMO/krozni-procesi#osem-dovajanje
besedilo: »Izohorno dovajanje: $T_3 = 689{,}2 + \frac{1000}{0{,}718} = 2082\,\mathrm{K}$; $p_3 = 18{,}38 \cdot \frac{2082}{689{,}2} = 55{,}5\,\mathrm{bar}$.« -/
theorem osem_dovajanje {T₂ T₃ T₄ V₁ V₂ p₂ p₃ : ℝ} (c : Otto 0.718 1.4 8 300 T₂ T₃ T₄ V₁ V₂) (h : 0.718 * (T₃ - T₂) = 1000) (g : p₂ * V₂ / T₂ = 1 * V₁ / 300) (g' : p₃ * V₂ / T₃ = 1 * V₁ / 300) :
    T₃ = T₂ + 1000 / 0.718 ∧ |T₃ - 2082| ≤ 0.5 ∧ p₃ = p₂ * (T₃ / T₂) ∧ |p₃ - 55.5| ≤ 0.05 ∧ |689.2 + 1000 / 0.718 - (2082 : ℝ)| ≤ 0.5 ∧ |18.38 * (2082 / 689.2) - (55.5 : ℝ)| ≤ 0.05 := by
  obtain ⟨-, -, -, n, -⟩ := osem c h
  obtain ⟨-, y, z, t2, t3, -⟩ := otto_p c g g'
  refine ⟨by norm_num at h ⊢; linarith, meja (by linarith [n.1]) (by linarith [n.2]), ?_, by rw [y]; exact meja (by linarith [n.1]) (by linarith [n.2]), ?_, ?_⟩
  · rw [div_eq_div_iff t3.ne' t2.ne'] at z; field_simp; linarith
  · rw [abs_le]; constructor <;> norm_num
  · rw [abs_le]; constructor <;> norm_num

example := osem_dovajanje (osem_z) (by ring) (p₂ := 8 * 8 ^ (1.4 - 1 : ℝ)) (p₃ := 8 / 300 * (300 * 8 ^ (1.4 - 1 : ℝ) + 1000 / 0.718))
  (by have : (0 : ℝ) < 8 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; field_simp) (by rw [mul_one, mul_div_cancel_right₀ _ (by positivity)]; norm_num)

/-- Stanje po ekspanziji; nezaokroženo je T₄ = 906,23, iz zaokroženih 2082 in 2,297 pa 906,40.
trditev: UNI-ULFS-TERMO/krozni-procesi#osem-ekspanzija
besedilo: »Ekspanzija: $T_4 = \frac{2082}{2{,}297} = 906{,}4\,\mathrm{K}$; $p_4 = \frac{55{,}5}{18{,}38} = 3{,}02\,\mathrm{bar}$.« -/
theorem osem_ekspanzija {T₂ T₃ T₄ V₁ V₂ p₄ : ℝ} (c : Otto 0.718 1.4 8 300 T₂ T₃ T₄ V₁ V₂) (h : 0.718 * (T₃ - T₂) = 1000) (g : p₄ * V₁ / T₄ = 1 * V₁ / 300) :
    T₄ = T₃ / 8 ^ (0.4 : ℝ) ∧ |T₄ - 906.4| ≤ 0.2 ∧ |2082 / 2.297 - (906.4 : ℝ)| ≤ 0.05 ∧ |p₄ - 3.02| ≤ 0.005 ∧ |55.5 / 18.38 - (3.02 : ℝ)| ≤ 0.005 := by
  obtain ⟨-, b, -, -, q⟩ := osem c h
  have r : (0 : ℝ) < 8 ^ (0.4 : ℝ) := by positivity
  have v : V₁ ≠ 0 := (c.vpos.trans c.stisk).ne'
  have t : T₄ ≠ 0 := by linarith [q.1]
  have e : p₄ = T₄ / 300 := by field_simp at g ⊢; linarith
  refine ⟨by rw [b]; field_simp, meja (by linarith [q.1]) (by linarith [q.2]), by rw [abs_le]; constructor <;> norm_num, by rw [e]; exact meja (by linarith [q.1]) (by linarith [q.2]),
    by rw [abs_le]; constructor <;> norm_num⟩

/-- pomozno -/
theorem osem_p (T : ℝ) (h : T ≠ 0) : T / 300 * 8 / T = 1 * 8 / 300 := by field_simp

example := osem_ekspanzija (osem_z) (by ring) (osem_p _ (by positivity))

/-- Oddana toplota (nezaokroženo 435,28; iz zaokroženega T₄ 435,40).
trditev: UNI-ULFS-TERMO/krozni-procesi#osem-oddana
besedilo: »Oddana toplota: $q_\mathrm{odv} = 0{,}718 \cdot (906{,}4 - 300) = 435{,}4\,\mathrm{kJ/kg}$.« -/
theorem osem_oddana {T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto 0.718 1.4 8 300 T₂ T₃ T₄ V₁ V₂) (h : 0.718 * (T₃ - T₂) = 1000) :
    |0.718 * (T₄ - 300) - 435.4| ≤ 0.15 ∧ |0.718 * (906.4 - 300) - (435.4 : ℝ)| ≤ 0.05 := by
  obtain ⟨-, -, -, -, q⟩ := osem c h
  exact ⟨meja (by linarith [q.1]) (by linarith [q.2]), by rw [abs_le]; constructor <;> norm_num⟩

example := osem_oddana (osem_z) (by ring)

/-- Delo (nezaokroženo 564,72) in izkoristek.
trditev: UNI-ULFS-TERMO/krozni-procesi#osem-delo
besedilo: »Delo $w = 1000 - 435{,}4 = 564{,}6\,\mathrm{kJ/kg}$, izkoristek $0{,}565$.« -/
theorem osem_delo {T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto 0.718 1.4 8 300 T₂ T₃ T₄ V₁ V₂) (h : 0.718 * (T₃ - T₂) = 1000) :
    |1000 - 0.718 * (T₄ - 300) - 564.6| ≤ 0.15 ∧ (1000 - 435.4 : ℝ) = 564.6 ∧ |(1000 - 0.718 * (T₄ - 300)) / 1000 - 0.565| ≤ 0.0005 := by
  obtain ⟨-, -, -, -, q⟩ := osem c h
  exact ⟨meja (by linarith [q.1]) (by linarith [q.2]), by norm_num, ulomek (by norm_num) _ _ (by linarith [q.2]) (by linarith [q.1])⟩

example := osem_delo (osem_z) (by ring)

/-- Preizkus: delo, deljeno s toploto, je natanko 1 − 1/8^0,4.
trditev: UNI-ULFS-TERMO/krozni-procesi#osem-preizkus
besedilo: »Preizkus s formulo: $1 - \frac{1}{2{,}297} = 0{,}565$. Ujema se, kot mora.« -/
theorem osem_preizkus {T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto 0.718 1.4 8 300 T₂ T₃ T₄ V₁ V₂) (h : 0.718 * (T₃ - T₂) = 1000) :
    (1000 - 0.718 * (T₄ - 300)) / 1000 = 1 - 1 / 8 ^ (0.4 : ℝ) ∧ |1 - 1 / 8 ^ (0.4 : ℝ) - (0.565 : ℝ)| ≤ 0.0005 ∧ |1 - 1 / 2.297 - (0.565 : ℝ)| ≤ 0.0005 := by
  have p := p8
  have i := otto_i c
  rw [h, e04] at i
  exact ⟨i, izk (by linarith [p.1]) _ _ (by linarith [p.2]) (by linarith [p.1]), by rw [abs_le]; constructor <;> norm_num⟩

example := osem_preizkus (osem_z) (by ring)

/-- Razmerji temperatur v Ottovem procesu sta enaki.
trditev: UNI-ULFS-TERMO/krozni-procesi#razmerji-otto
besedilo: »Opazi: $\frac{T_4}{T_1} = \frac{T_3}{T_2}$« -/
theorem razmerji_otto {cv k e T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv k e T₁ T₂ T₃ T₄ V₁ V₂) : T₄ / T₁ = T₃ / T₂ := by
  obtain ⟨-, p, a, b, -⟩ := otto c
  have h1 := c.tpos.ne'; have h2 : e ^ (k - 1) ≠ 0 := by linarith
  rw [a, b]; field_simp

example := razmerji_otto oz

/-! ## Bolj natančno in Preveri se -/

/-- Srednji temperaturi: proces z dvema adiabatama (izentropama) s₂ = s₁ in s₄ = s₃ > s₂ ima pri dovajanju in oddajanju isto spremembo entropije Δs.
trditev: UNI-ULFS-TERMO/krozni-procesi#srednja-temperatura
besedilo: »Če vpeljemo srednji temperaturi $\bar T_\mathrm{dov} = \frac{q_\mathrm{dov}}{\Delta s}$ in $\bar T_\mathrm{odv} = \frac{q_\mathrm{odv}}{\Delta s}$, velja za vsak krožni proces z dvema adiabatama $\eta = 1 - \frac{\bar T_\mathrm{odv}}{\bar T_\mathrm{dov}}$« -/
theorem srednja_temperatura (s₁ s₂ s₃ s₄ qd qo Td To : ℝ) (a : s₂ = s₁) (b : s₄ = s₃) (h : s₂ < s₃) (hq : 0 < qd) (hd : Td = qd / (s₃ - s₂)) (ho : To = qo / (s₄ - s₁)) :
    s₄ - s₁ = s₃ - s₂ ∧ (qd - qo) / qd = 1 - To / Td := by
  have e : s₄ - s₁ = s₃ - s₂ := by rw [a, b]
  have d : s₃ - s₂ ≠ 0 := by linarith
  refine ⟨e, ?_⟩
  rw [hd, ho, e]; field_simp

example := srednja_temperatura 1 1 3 3 900 400 450 200 rfl rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Tlačno razmerje 10 da temperaturno razmerje 1,93, ne 10 na κ − 1 kot kompresijsko razmerje.
trditev: UNI-ULFS-TERMO/krozni-procesi#kviz-razmerje
besedilo: »Tlačno razmerje $10$ ni kompresijsko razmerje; temperaturno razmerje je le $10^{0{,}2857} = 1{,}93$.« -/
theorem kviz_razmerje : (∀ {cp T₁ T₂ T₃ T₄ p₁ p₂ : ℝ}, Joule cp 1.4 10 T₁ T₂ T₃ T₄ p₁ p₂ → |T₂ / T₁ - 1.93| ≤ 0.005) ∧ |(10 : ℝ) ^ (0.2857 : ℝ) - 1.93| ≤ 0.005 ∧ (10 : ℝ) ^ (0.2857 : ℝ) < 10 ^ (0.4 : ℝ) := by
  have p := j10; have q := j10z; have r := p10
  refine ⟨fun c => ?_, meja (by linarith [q.1]) (by linarith [q.2]), by linarith [q.2, r.1]⟩
  rw [zamenjana_razmerja.2.1 c, e27]; exact meja (by linarith [p.1]) (by linarith [p.2])

example := kviz_razmerje.1 (turbina_z)

/-- Izkoristka Joulovega (r = 10) in Ottovega procesa (ε = 8); Ottov je večji.
trditev: UNI-ULFS-TERMO/krozni-procesi#kviz-joule-otto
besedilo: »Joule z $r_p = 10$ ima $\eta = 0{,}482$, Otto z $\varepsilon = 8$ pa $0{,}565$.« -/
theorem kviz_joule_otto {cp T₁ T₂ T₃ T₄ p₁ p₂ cv S₁ S₂ S₃ S₄ V₁ V₂ : ℝ} (c : Joule cp 1.4 10 T₁ T₂ T₃ T₄ p₁ p₂) (d : Otto cv 1.4 8 S₁ S₂ S₃ S₄ V₁ V₂) :
    |(cp * (T₃ - T₂) - cp * (T₄ - T₁)) / (cp * (T₃ - T₂)) - 0.482| ≤ 0.0005 ∧ |(cv * (S₃ - S₂) - cv * (S₄ - S₁)) / (cv * (S₃ - S₂)) - 0.565| ≤ 0.0005 ∧
      (cp * (T₃ - T₂) - cp * (T₄ - T₁)) / (cp * (T₃ - T₂)) < (cv * (S₃ - S₂) - cv * (S₄ - S₁)) / (cv * (S₃ - S₂)) := by
  have p := p8; have q := j10
  rw [(joule_i c).1, otto_i d, e27, e04]
  have x := izk (y := (10 : ℝ) ^ (2 / 7 : ℝ)) (by linarith [q.1]) 0.482 0.0005 (by linarith [q.2]) (by linarith [q.1])
  have y := izk (y := (8 : ℝ) ^ (0.4 : ℝ)) (by linarith [p.1]) 0.565 0.0005 (by linarith [p.2]) (by linarith [p.1])
  exact ⟨x, y, by linarith [(abs_le.1 x).2, (abs_le.1 y).1]⟩

example := kviz_joule_otto (turbina_z) (osem_z)

/-- Vsi trije izkoristki (cₚ = κcᵥ pri Dieslu) in njihov vrstni red.
trditev: UNI-ULFS-TERMO/krozni-procesi#kviz-razvrstitev
besedilo: »$\eta_\mathrm{D} = 0{,}632$, $\eta_\mathrm{O} = 1 - 8^{-0{,}4} = 0{,}565$, $\eta_\mathrm{J} = 1 - 10^{-0{,}2857} = 0{,}482$.« -/
theorem kviz_razvrstitev {cp cv e₁ T₁ T₂ T₃ T₄ V₁ V₂ V₃ : ℝ} (c : Diesel cp cv 1.4 18 2 T₁ T₂ T₃ T₄ V₁ V₂ V₃) (h : cp = 1.4 * cv) (hD : e₁ = (cp * (T₃ - T₂) - cv * (T₄ - T₁)) / (cp * (T₃ - T₂))) :
    |e₁ - 0.632| ≤ 0.0005 ∧ |1 - (8 : ℝ) ^ (-0.4 : ℝ) - 0.565| ≤ 0.0005 ∧ |1 - (10 : ℝ) ^ (-0.2857 : ℝ) - 0.482| ≤ 0.0005 ∧ 1 - (8 : ℝ) ^ (-0.4 : ℝ) < e₁ ∧
      1 - (10 : ℝ) ^ (-0.2857 : ℝ) < 1 - (8 : ℝ) ^ (-0.4 : ℝ) := by
  have p := p8; have q := j10z; have r := p18
  have w := pw (x := 2) (a := 2) (b := 2) (l := 2.639) (h := 2.63903) (e := 1.4) 7 5 (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
  have E : e₁ = 1 - ((2 : ℝ) ^ (1.4 : ℝ) - 1) / (18 ^ (0.4 : ℝ) * 1.4) := by
    rw [hD, diesel_i c h, e04]
    have : (18 : ℝ) ^ (0.4 : ℝ) ≠ 0 := by linarith [r.1]
    norm_num; field_simp
  have z := ulomek (x := (2 : ℝ) ^ (1.4 : ℝ) - 1) (y := 18 ^ (0.4 : ℝ) * 1.4) (by linarith [r.1]) 0.368 0.0005 (by linarith [w.1, r.2]) (by linarith [w.2, r.1])
  rw [rpow_neg (by norm_num), rpow_neg (by norm_num), ← one_div, ← one_div]
  have x := izk (y := (10 : ℝ) ^ (0.2857 : ℝ)) (by linarith [q.1]) 0.482 0.0005 (by linarith [q.2]) (by linarith [q.1])
  have y := izk (y := (8 : ℝ) ^ (0.4 : ℝ)) (by linarith [p.1]) 0.565 0.0005 (by linarith [p.2]) (by linarith [p.1])
  have z' : |e₁ - 0.632| ≤ 0.0005 := by rw [E]; exact meja (by linarith [(abs_le.1 z).2]) (by linarith [(abs_le.1 z).1])
  exact ⟨z', y, x, by linarith [(abs_le.1 y).2, (abs_le.1 z').1], by linarith [(abs_le.1 x).2, (abs_le.1 y).1]⟩

example := kviz_razvrstitev (diesel_z (cp := 1.4) (cv := 1) (T₁ := 300) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl rfl) (by norm_num) rfl

/-- Ottov proces z ε = 11.
trditev: UNI-ULFS-TERMO/krozni-procesi#kviz-enajst
besedilo: »$11^{0{,}4} = 2{,}609$, $\eta = 1 - \frac{1}{2{,}609} = 0{,}617$.« -/
theorem kviz_enajst {cv T₁ T₂ T₃ T₄ V₁ V₂ : ℝ} (c : Otto cv 1.4 11 T₁ T₂ T₃ T₄ V₁ V₂) :
    |(11 : ℝ) ^ (0.4 : ℝ) - 2.609| ≤ 0.0005 ∧ |(cv * (T₃ - T₂) - cv * (T₄ - T₁)) / (cv * (T₃ - T₂)) - 0.617| ≤ 0.0005 ∧ |1 - 1 / 2.609 - (0.617 : ℝ)| ≤ 0.0005 := by
  have p := p11
  rw [otto_i c, e04]
  exact ⟨meja (by linarith [p.1]) (by linarith [p.2]), izk (by linarith [p.1]) _ _ (by linarith [p.2]) (by linarith [p.1]), by rw [abs_le]; constructor <;> norm_num⟩

/-- pomozno -/
theorem oz11 : Otto 1 1.4 11 300 (300 * 11 ^ (1.4 - 1 : ℝ)) (400 * 11 ^ (1.4 - 1 : ℝ)) 400 11 1 :=
  otto_z one_pos (by norm_num) (by norm_num) (by norm_num) (by have : (0 : ℝ) < 11 ^ (1.4 - 1 : ℝ) := rpow_pos_of_pos (by norm_num) _; linarith) rfl rfl
example := kviz_enajst (oz11)

/-- Rankinov proces z danimi entalpijami.
trditev: UNI-ULFS-TERMO/krozni-procesi#kviz-rankine
besedilo: »$w = (3400 - 2300) - (205 - 200) = 1095\,\mathrm{kJ/kg}$, $q_\mathrm{dov} = 3400 - 205 = 3195\,\mathrm{kJ/kg}$, $\eta = 0{,}343$.« -/
theorem kviz_rankine (w qd : ℝ) (hw : w = (3400 - 2300) - (205 - 200)) (hq : qd = 3400 - 205) : w = 1095 ∧ qd = 3195 ∧ |w / qd - 0.343| ≤ 0.0005 := by
  rw [hw, hq]; exact ⟨by norm_num, by norm_num, by rw [abs_le]; constructor <;> norm_num⟩

example := kviz_rankine _ _ rfl rfl

end Evklid.Lekcije.UNI_ULFS_TERMO.KrozniProcesi
