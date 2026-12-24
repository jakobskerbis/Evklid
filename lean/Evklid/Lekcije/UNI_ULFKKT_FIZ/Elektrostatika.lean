/-
vir: content/lessons/UNI-ULFKKT-FIZ/elektrostatika.md
sha256: e84a1bcd6421ee437d7aa17c78f9619d62bf98747d33040674b22eeed19ac811
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene; cm, mm, nC, pF, µF so faktorji potenc 10. Naravna
zakona sta predpostavki oziroma definiciji: Coulombov zakon (`silaC k q₁ q₂ A B`, sila naboja q₁ v točki A na naboj q₂ v točki B, vektor v
evklidskem prostoru V; k = 1/(4πε), v snovi z dielektričnostjo ε_r je k/ε_r) in Gaussov zakon za valj okoli razsežne plošče
(`Plosca`: pretok skozi osnovni ploskvi valja je σS₀/ε, plašč ne prispeva, polje je zrcalno simetrično; ε pomeni ε_r·ε₀). Ploščati
kondenzator `Kond` sta dve taki plošči z naboji ±Q pri x = 0 in x = d, U = ∫E dx, Q = CU. Potencial je funkcija z E = −∇φ (`Premik`
vzdolž gladke poti) oziroma v eni dimenziji E = −dφ/dx. Vezave so podane z enačbami za posamezen kondenzator ali upor in z vsoto.
V računih je 1/(4πε₀) = 8,99·10⁹ (`K0`), ε₀ = 8,85·10⁻¹² (`eps0`), e₀ = 1,602·10⁻¹⁹ (`e0`), kot v lekciji. »≈« je dokazan z mejo
pol enote zadnjega zapisanega mesta (pri 0,885 → 0,89 z ≤); tudi »=« pri zaokroženih vrednostih v lekciji je dokazan le kot ≈.
Ni v Leanu: da zakoni veljajo za resnična telesa (izkustvo); Gaussov zakon za poljubno zaprto ploskev (v prevodniku je predpostavka);
zakaj smemo robove zanemariti; da je kapaciteta neodvisna od naboja pri poljubni obliki prevodnikov (dokazano le za ploščati kondenzator); da influenca pri zaporedni vezavi da vsem
enak naboj (predpostavka); v Nalogi 1 stalnost vzdolžne hitrosti (predpostavka l = v₀T); enačbi ∮E·ds = 0 in njen pomen za obstoj potenciala; pogoji veljavnosti (točkastost, homogen dielektrik) kot
opis; mikroskopska razlaga dielektričnosti, raztapljanje soli, influenca, Faradayeva kletka; silnice kot risba; vektor polja iz risbe je
izračunan v Primeru 2; pojemanje potenciala in polja dipola z 1/r² in 1/r³; elektroforeza, iskra, zapestnice; definicije enot;
seznam »Za izpit« kot navodilo (izpeljave same so dokazane); besedila nalog (podatki so v predpostavkah izrekov).
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.Elektrostatika

open Real Matrix

/-- Računska vrednost 1/(4πε₀) iz lekcije. -/
noncomputable def K0 : ℝ := 8.99 * 10 ^ 9
/-- Influenčna konstanta. -/
noncomputable def eps0 : ℝ := 8.85 * 10 ^ (-12 : ℤ)
/-- Osnovni naboj. -/
noncomputable def e0 : ℝ := 1.602 * 10 ^ (-19 : ℤ)
/-- Masa elektrona. -/
noncomputable def me : ℝ := 9.11 * 10 ^ (-31 : ℤ)

/-- Coulombov zakon: sila mirujočega točkastega naboja q₁ v točki A na q₂ v točki B; smer je enotski vektor od A proti B. -/
noncomputable def silaC {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k q₁ q₂ : ℝ) (A B : V) : V :=
  (k * (q₁ * q₂ / ‖B - A‖ ^ 2)) • (‖B - A‖⁻¹ • (B - A))
/-- Gravitacijska sila mase m₁ v točki A na maso m₂ v točki B: kaže proti A. -/
noncomputable def silaG {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (G m₁ m₂ : ℝ) (A B : V) : V :=
  (G * (m₁ * m₂ / ‖B - A‖ ^ 2)) • (‖B - A‖⁻¹ • (A - B))
/-- Polje točkastega naboja Q v točki A, merjeno v točki P. -/
noncomputable def polje {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k Q : ℝ) (A P : V) : V :=
  (k * (Q / ‖P - A‖ ^ 2)) • (‖P - A‖⁻¹ • (P - A))
/-- Potencial točkastega naboja Q na razdalji r. -/
noncomputable def pot (k Q r : ℝ) : ℝ := k * (Q / r)

/-- Razsežna ravna plošča pri x = a s ploskovno gostoto naboja σ; E je komponenta polja, pravokotna na ploščo. Gaussov zakon za valj
z osnovno ploskvijo S₀, ki ploščo prebada (skozi plašč ni pretoka), in zrcalna simetrija. -/
structure Plosca (ε σ a : ℝ) (E : ℝ → ℝ) : Prop where
  gauss : ∀ S₀ x₁ x₂, 0 < S₀ → x₁ < a → a < x₂ → E x₂ * S₀ - E x₁ * S₀ = σ * S₀ / ε
  simetrija : ∀ s, 0 < s → E (a - s) = -E (a + s)

/-- Ploščati kondenzator: plošči z nabojema Q pri x = 0 in −Q pri x = d, ploščina S, skupno polje E, napetost U, kapaciteta C. -/
structure Kond (ε S d Q : ℝ) (E : ℝ → ℝ) (U C : ℝ) : Prop where
  plosci : ∃ E₁ E₂, Plosca ε (Q / S) 0 E₁ ∧ Plosca ε (-(Q / S)) d E₂ ∧ ∀ x, E x = E₁ x + E₂ x
  napetost : U = ∫ x in (0 : ℝ)..d, E x
  kapaciteta : Q = C * U

/-- Vzporedno vezani kondenzatorji: na vseh je ista napetost, naboji se seštejejo; Cn je nadomestna kapaciteta. -/
structure VzpC {n : ℕ} (C Q : Fin n → ℝ) (U Qs Cn : ℝ) : Prop where
  vsak : ∀ i, Q i = C i * U
  vsota : Qs = ∑ i, Q i
  skupaj : Qs = Cn * U
/-- Zaporedno vezani kondenzatorji: na vseh je isti naboj, napetosti se seštejejo. -/
structure ZapC {n : ℕ} (C U : Fin n → ℝ) (Q Us Cn : ℝ) : Prop where
  vsak : ∀ i, Q = C i * U i
  vsota : Us = ∑ i, U i
  skupaj : Q = Cn * Us
/-- Vzporedno vezani upori: ista napetost, tokovi se seštejejo. -/
structure VzpR {n : ℕ} (R I : Fin n → ℝ) (U Is Rn : ℝ) : Prop where
  vsak : ∀ i, U = R i * I i
  vsota : Is = ∑ i, I i
  skupaj : U = Rn * Is
/-- Zaporedno vezani upori: isti tok, napetosti se seštejejo. -/
structure ZapR {n : ℕ} (R U : Fin n → ℝ) (I Us Rn : ℝ) : Prop where
  vsak : ∀ i, U i = R i * I
  vsota : Us = ∑ i, U i
  skupaj : Us = Rn * I

/-- Delo električne sile qE pri premiku vzdolž poti γ (parameter t od 0 do 1, hitrost γ'). -/
noncomputable def delo {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (q : ℝ) (E : V → V) (γ γ' : ℝ → V) : ℝ :=
  ∫ t in (0 : ℝ)..1, inner ℝ (q • E (γ t)) (γ' t)
/-- Gladka pot γ po območju, kjer ima polje E potencial φ (E = −∇φ). -/
structure Premik {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (φ : V → ℝ) (E : V → V) (γ γ' : ℝ → V) : Prop where
  hitrost : ∀ t, HasDerivAt γ (γ' t) t
  zv_hitrost : Continuous γ'
  zv_polje : Continuous fun t => E (γ t)
  potencial : ∀ t, HasFDerivAt φ (-(innerSL ℝ (E (γ t)))) (γ t)

/-! ## Pomožno -/

/-- pomozno -/
theorem sila_polje {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k Q q : ℝ) (A P : V) :
    silaC k Q q A P = q • polje k Q A P := by
  unfold silaC polje; rw [smul_smul q]; congr 1; ring

/-- pomozno -/
theorem norma_enot {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A P : V} (h : P ≠ A) :
    ‖‖P - A‖⁻¹ • (P - A)‖ = 1 := by
  have : ‖P - A‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 h)
  rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ this]

/-- pomozno -/
theorem norma_c {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A P : V} (h : P ≠ A) (c : ℝ) :
    ‖c • (‖P - A‖⁻¹ • (P - A))‖ = |c| := by
  rw [norm_smul, norma_enot h, mul_one, Real.norm_eq_abs]

/-- pomozno -/
theorem norma_sile {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k : ℝ} (hk : 0 < k) (q₁ q₂ : ℝ) {A B : V} (h : B ≠ A) :
    ‖silaC k q₁ q₂ A B‖ = k * (|q₁ * q₂| / ‖B - A‖ ^ 2) := by
  rw [silaC, norm_smul, norma_enot h, mul_one, Real.norm_eq_abs, abs_mul, abs_div, abs_of_pos hk, abs_of_nonneg (sq_nonneg ‖B - A‖)]

/-- pomozno -/
theorem norma_polja {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k : ℝ} (hk : 0 < k) (Q : ℝ) {A P : V} (h : P ≠ A) :
    ‖polje k Q A P‖ = k * (|Q| / ‖P - A‖ ^ 2) := by
  rw [polje, norm_smul, norma_enot h, mul_one, Real.norm_eq_abs, abs_mul, abs_div, abs_of_pos hk, abs_of_nonneg (sq_nonneg ‖P - A‖)]

/-- Smer vektorja (c/r²)·enotski vektor.
pomozno -/
theorem smer {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A P : V} (h : P ≠ A) {c : ℝ} (hc : 0 < c) :
    ∃ a : ℝ, 0 < a ∧ (c / ‖P - A‖ ^ 2) • (‖P - A‖⁻¹ • (P - A)) = a • (P - A) := by
  have : 0 < ‖P - A‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  exact ⟨c / ‖P - A‖ ^ 2 * ‖P - A‖⁻¹, by positivity, smul_smul _ _ _⟩

/-- pomozno -/
theorem smer_sile {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k q₁ q₂ : ℝ} (hk : 0 < k) {A B : V} (h : B ≠ A) :
    (0 < q₁ * q₂ → ∃ a : ℝ, 0 < a ∧ silaC k q₁ q₂ A B = a • (B - A)) ∧ (q₁ * q₂ < 0 → ∃ a : ℝ, 0 < a ∧ silaC k q₁ q₂ A B = a • (A - B)) := by
  constructor <;> intro hq
  · obtain ⟨a, ha, e⟩ := smer h (mul_pos hk hq)
    exact ⟨a, ha, by rw [← e, silaC, mul_div_assoc k]⟩
  · obtain ⟨a, ha, e⟩ := smer h (show 0 < k * -(q₁ * q₂) from mul_pos hk (by linarith))
    refine ⟨a, ha, ?_⟩
    rw [← neg_sub B A, smul_neg, ← e, ← neg_smul, silaC]; congr 1; ring

/-- pomozno -/
theorem smer_polja {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k Q : ℝ} (hk : 0 < k) {A P : V} (h : P ≠ A) :
    (0 < Q → ∃ a : ℝ, 0 < a ∧ polje k Q A P = a • (P - A)) ∧ (Q < 0 → ∃ a : ℝ, 0 < a ∧ polje k Q A P = a • (A - P)) := by
  have := smer_sile (q₁ := Q) (q₂ := 1) hk h
  simpa only [silaC, polje, mul_one] using this

/-- pomozno -/
theorem k_poz {ε : ℝ} (h : 0 < ε) : 0 < 1 / (4 * π * ε) := by have := pi_pos; positivity

/-- Velikost sile v snovi z dielektričnostjo ε_r.
pomozno -/
theorem sila_snov {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (ε εr q₁ q₂ : ℝ) (A B : V) :
    silaC (1 / (4 * π * (εr * ε))) q₁ q₂ A B = εr⁻¹ • silaC (1 / (4 * π * ε)) q₁ q₂ A B := by
  unfold silaC; rw [smul_smul εr⁻¹]; congr 1
  rw [show 4 * π * (εr * ε) = εr * (4 * π * ε) by ring, one_div, one_div, mul_inv]; ring

/-- Polje plošče na obeh straneh.
pomozno -/
theorem plosca_polje {ε σ a : ℝ} {E : ℝ → ℝ} (h : Plosca ε σ a E) (x : ℝ) :
    (a < x → E x = σ / (2 * ε)) ∧ (x < a → E x = -(σ / (2 * ε))) := by
  have key : ∀ s, 0 < s → E (a + s) = σ / (2 * ε) := fun s hs => by
    have g := h.gauss 1 (a - s) (a + s) one_pos (by linarith) (by linarith)
    rw [h.simetrija s hs] at g
    have e : σ / (2 * ε) = σ * 1 / ε / 2 := by rw [mul_one, div_div, mul_comm]
    rw [e, ← g]; ring
  refine ⟨fun hx => ?_, fun hx => ?_⟩
  · simpa using key (x - a) (by linarith)
  · have := h.simetrija (a - x) (by linarith)
    rw [key _ (by linarith)] at this
    simpa using this

/-- Polje, ki ustreza obema zakonoma, obstaja.
pomozno -/
theorem plosca_je (ε σ a : ℝ) : Plosca ε σ a (fun x => if a < x then σ / (2 * ε) else -(σ / (2 * ε))) := by
  constructor
  · intro S₀ x₁ x₂ _ h1 h2
    rw [ite_eq_left h2, ite_eq_right (not_lt.2 h1.le), show σ * S₀ / ε = σ / ε * S₀ by ring, show σ / (2 * ε) = σ / ε / 2 by
      rw [div_div, mul_comm]]
    ring
  · intro s hs
    rw [ite_eq_left (by linarith : a < a + s), ite_eq_right (by linarith : ¬ a < a - s)]

/-- pomozno -/
theorem kond_polje {ε S d Q U C : ℝ} {E : ℝ → ℝ} (h : Kond ε S d Q E U C) (hd : 0 < d) (x : ℝ) :
    (0 < x → x < d → E x = Q / S / ε) ∧ (x < 0 ∨ d < x → E x = 0) := by
  obtain ⟨E₁, E₂, h1, h2, h3⟩ := h.plosci
  have e : Q / S / ε = Q / S / (2 * ε) + Q / S / (2 * ε) := by rw [mul_comm 2 ε, ← div_div (Q / S)]; ring
  refine ⟨fun a b => ?_, fun a => ?_⟩
  · rw [h3, (plosca_polje h1 x).1 a, (plosca_polje h2 x).2 b, e, neg_div, neg_neg]
  · rcases a with a | a
    · rw [h3, (plosca_polje h1 x).2 a, (plosca_polje h2 x).2 (a.trans hd), neg_div]; ring
    · rw [h3, (plosca_polje h1 x).1 (hd.trans a), (plosca_polje h2 x).1 a, neg_div]; ring

/-- Integral funkcije, ki je med a in b stalna.
pomozno -/
theorem int_stalna {f : ℝ → ℝ} {d c : ℝ} (hd : 0 < d) (h : ∀ x, 0 < x → x < d → f x = c) : ∫ x in (0 : ℝ)..d, f x = c * d := by
  rw [intervalIntegral.integral_of_le hd.le, MeasureTheory.integral_Ioc_eq_integral_Ioo,
    MeasureTheory.setIntegral_congr_fun measurableSet_Ioo (g := fun _ => c) (fun x hx => h x hx.1 hx.2)]
  simp [hd.le, mul_comm]

/-- pomozno -/
theorem kond_U {ε S d Q U C : ℝ} {E : ℝ → ℝ} (h : Kond ε S d Q E U C) (hd : 0 < d) : U = Q / S / ε * d := by
  rw [h.napetost]; exact int_stalna hd fun x a b => (kond_polje h hd x).1 a b

/-- pomozno -/
theorem kond_C {ε S d Q U C : ℝ} {E : ℝ → ℝ} (h : Kond ε S d Q E U C) (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0) :
    C = ε * S / d := by
  have e := kond_U h hd
  refine mul_right_cancel₀ hU ?_
  rw [← h.kapaciteta, e]; field_simp

/-- Polje obeh plošč za kondenzator z napetostjo U (za primere).
pomozno -/
noncomputable def kondE (ε S d U : ℝ) (x : ℝ) : ℝ :=
  (if 0 < x then ε * S / d * U / S / (2 * ε) else -(ε * S / d * U / S / (2 * ε))) +
    (if d < x then -(ε * S / d * U / S) / (2 * ε) else -(-(ε * S / d * U / S) / (2 * ε)))

/-- pomozno -/
theorem kond_je {ε S d : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (U : ℝ) :
    Kond ε S d (ε * S / d * U) (kondE ε S d U) U (ε * S / d) := by
  refine ⟨⟨_, _, plosca_je _ _ _, plosca_je _ _ _, fun _ => rfl⟩, ?_, rfl⟩
  rw [int_stalna (c := U / d) hd]
  · field_simp
  · intro x a b
    rw [kondE, ite_eq_left a, ite_eq_right (not_lt.2 b.le)]; field_simp; ring

/-- pomozno -/
theorem kz1 : Kond 1 1 1 (1 * 1 / 1 * 1) (kondE 1 1 1 1) 1 (1 * 1 / 1) := kond_je one_pos one_pos one_pos 1
/-- pomozno -/
theorem kz2 : Kond (2 * 1) 1 1 (2 * 1 * 1 / 1 * 1) (kondE (2 * 1) 1 1 1) 1 (2 * 1 * 1 / 1) := kond_je (by norm_num) one_pos one_pos 1

/-- pomozno -/
theorem vsota_c {n : ℕ} {a x : Fin n → ℝ} {y s c : ℝ} (h1 : ∀ i, x i = a i * y) (h2 : s = ∑ i, x i) (h3 : s = c * y) (hy : y ≠ 0) :
    c = ∑ i, a i := by
  refine mul_right_cancel₀ hy ?_
  rw [← h3, h2, Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => h1 i

/-- pomozno -/
theorem vsota_r {n : ℕ} {a x : Fin n → ℝ} {y s c : ℝ} (h1 : ∀ i, y = a i * x i) (h2 : s = ∑ i, x i) (h3 : y = c * s) (hy : y ≠ 0) :
    1 / c = ∑ i, 1 / a i := by
  have ha : ∀ i, a i ≠ 0 := fun i h0 => hy (by rw [h1 i, h0, zero_mul])
  have hc : c ≠ 0 := fun h0 => hy (by rw [h3, h0, zero_mul])
  have hs : s = y * ∑ i, 1 / a i := by
    rw [h2, Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    have := ha i
    rw [h1 i]; field_simp
  rw [hs] at h3
  rw [div_eq_iff hc]
  refine mul_left_cancel₀ hy ?_
  rw [mul_one]; linarith

/-- Delo pri polnjenju do naboja Q.
pomozno -/
theorem energija_int (Q C : ℝ) : ∫ q in (0 : ℝ)..Q, q / C = Q ^ 2 / (2 * C) := by
  rw [intervalIntegral.integral_div, integral_id, div_div]; ring

/-- pomozno -/
theorem kv_meje {a b v : ℝ} (hv : 0 ≤ v) (hb : 0 ≤ b) (h1 : a ^ 2 < v ^ 2) (h2 : v ^ 2 < b ^ 2) : a < v ∧ v < b :=
  ⟨lt_of_pow_lt_pow_left₀ 2 hv h1, lt_of_pow_lt_pow_left₀ 2 hb h2⟩

/-! ## Naboj in sila -/

/-- Točka 1: možni naboji teles iz p protonov (+e₀) in n elektronov (−e₀) so natanko celoštevilski večkratniki e₀.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kvantizacija
besedilo: »vsak naboj je celoštevilski večkratnik osnovnega naboja $e_0 = 1{,}602 \cdot 10^{-19}\,\mathrm{C}$ (elektron ima $-e_0$, proton $+e_0$)« -/
theorem kvantizacija : e0 = 1.602 * 10 ^ (-19 : ℤ) ∧
    {Q : ℝ | ∃ p n : ℕ, Q = p * e0 + n * (-e0)} = {Q : ℝ | ∃ N : ℤ, Q = N * e0} := by
  refine ⟨rfl, Set.ext fun Q => ⟨?_, ?_⟩⟩
  · rintro ⟨p, n, rfl⟩; exact ⟨p - n, by push_cast; ring⟩
  · rintro ⟨N, rfl⟩
    refine ⟨N.toNat, (-N).toNat, ?_⟩
    have h : ((N.toNat : ℤ) : ℝ) - (((-N).toNat : ℤ) : ℝ) = (N : ℝ) := by rw [← Int.cast_sub, Int.toNat_sub_toNat_neg]
    simp only [Int.cast_natCast] at h
    rw [← h]; ring

/-- Točka 2: velikost Coulombove sile iz vektorskega zakona in vrednost konstante (na tri mesta).
trditev: UNI-ULFKKT-FIZ/elektrostatika#coulomb
besedilo: »F = \frac{1}{4\pi\varepsilon_0}\,\frac{|q_1q_2|}{r^2}, \qquad \frac{1}{4\pi\varepsilon_0} \approx 8{,}99 \cdot 10^9\,\mathrm{\frac{V\,m}{A\,s}},« -/
theorem coulomb {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {ε : ℝ} (hε : 0 < ε) (q₁ q₂ : ℝ) {A B : V} (h : B ≠ A) :
    ‖silaC (1 / (4 * π * ε)) q₁ q₂ A B‖ = 1 / (4 * π * ε) * (|q₁ * q₂| / ‖B - A‖ ^ 2) ∧
      |1 / (4 * π * eps0) - 8.99 * 10 ^ 9| < 0.005 * 10 ^ 9 := by
  refine ⟨norma_sile (k_poz hε) q₁ q₂ h, ?_⟩
  have h1 := pi_gt_d4
  have h2 := pi_lt_d4
  have h0 : 0 < 4 * π * eps0 := by have := pi_pos; unfold eps0; positivity
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]
  unfold eps0
  constructor <;> norm_num <;> linarith

example := coulomb (V := ℝ) (ε := 1) one_pos 2 3 (A := 0) (B := 1) one_ne_zero

/-- Točka 2: predznak produkta nabojev določa smer sile; sila na q₁ je nasprotno enaka.
trditev: UNI-ULFKKT-FIZ/elektrostatika#smer-in-tretji-zakon
besedilo: »Če je $q_1q_2 > 0$, sila kaže stran od $q_1$ (odboj), če je $q_1q_2 < 0$, proti njemu (privlak); po tretjem Newtonovem zakonu je sila na $q_1$ nasprotno enaka.« -/
theorem smer_in_tretji {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {ε q₁ q₂ : ℝ} (hε : 0 < ε) {A B : V} (h : B ≠ A) :
    (0 < q₁ * q₂ → ∃ a : ℝ, 0 < a ∧ silaC (1 / (4 * π * ε)) q₁ q₂ A B = a • (B - A)) ∧
      (q₁ * q₂ < 0 → ∃ a : ℝ, 0 < a ∧ silaC (1 / (4 * π * ε)) q₁ q₂ A B = a • (A - B)) ∧
      silaC (1 / (4 * π * ε)) q₂ q₁ B A = -silaC (1 / (4 * π * ε)) q₁ q₂ A B := by
  refine ⟨(smer_sile (k_poz hε) h).1, (smer_sile (k_poz hε) h).2, ?_⟩
  unfold silaC
  rw [norm_sub_rev A B, ← neg_sub B A, smul_neg, smul_neg, mul_comm q₂ q₁]

example := (smer_in_tretji (V := ℝ) (ε := 1) (q₁ := 1) (q₂ := 2) (A := 0) (B := 1) one_pos one_ne_zero).1 (by norm_num)
example := (smer_in_tretji (V := ℝ) (ε := 1) (q₁ := 1) (q₂ := -2) (A := 0) (B := 1) one_pos one_ne_zero).2.1 (by norm_num)

/-- Točka 2: v dielektriku (ε_r·ε₀ namesto ε₀) je sila ε_r-krat manjša, v vodi (80) 80-krat.
trditev: UNI-ULFKKT-FIZ/elektrostatika#sila-v-dielektriku
besedilo: »je sila $\varepsilon$-krat manjša. Zato se soli v vodi raztapljajo: privlak med ioni je tam okoli osemdesetkrat šibkejši.« -/
theorem sila_v_dielektriku {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {ε εr q₁ q₂ : ℝ} (hr : 0 < εr) (A B : V) :
    ‖silaC (1 / (4 * π * (εr * ε))) q₁ q₂ A B‖ = ‖silaC (1 / (4 * π * ε)) q₁ q₂ A B‖ / εr ∧
      ‖silaC (1 / (4 * π * (80 * ε))) q₁ q₂ A B‖ = ‖silaC (1 / (4 * π * ε)) q₁ q₂ A B‖ / 80 := by
  have key : ∀ c : ℝ, 0 < c → ‖silaC (1 / (4 * π * (c * ε))) q₁ q₂ A B‖ = ‖silaC (1 / (4 * π * ε)) q₁ q₂ A B‖ / c := fun c hc => by
    rw [sila_snov, norm_smul, norm_inv, Real.norm_of_nonneg hc.le, ← div_eq_inv_mul]
  exact ⟨key εr hr, key 80 (by norm_num)⟩

example := sila_v_dielektriku (V := ℝ) (ε := 1) (εr := 2) (q₁ := 1) (q₂ := 1) (by norm_num) 0 1

/-- Tabela: pri masah m₁, m₂ > 0 gravitacijska sila vedno kaže proti drugemu telesu, električna pa pri enih nabojih proti, pri drugih stran.
trditev: UNI-ULFKKT-FIZ/elektrostatika#tabela-smer
besedilo: »| smer sile | vedno privlak | privlak ali odboj |« -/
theorem tabela_smer {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {G k : ℝ} (hG : 0 < G) (hk : 0 < k) {A B : V} (h : B ≠ A) :
    (∀ m₁ m₂ : ℝ, 0 < m₁ → 0 < m₂ → ∃ a : ℝ, 0 < a ∧ silaG G m₁ m₂ A B = a • (A - B)) ∧
      (∃ q₁ q₂ : ℝ, ∃ a : ℝ, 0 < a ∧ silaC k q₁ q₂ A B = a • (A - B)) ∧ ∃ q₁ q₂ : ℝ, ∃ a : ℝ, 0 < a ∧ silaC k q₁ q₂ A B = a • (B - A) := by
  refine ⟨fun m₁ m₂ h1 h2 => ?_, ⟨1, -1, (smer_sile hk h).2 (by norm_num)⟩, 1, 1, (smer_sile hk h).1 (by norm_num)⟩
  obtain ⟨a, ha, e⟩ := smer h.symm (show 0 < G * (m₁ * m₂) by positivity)
  exact ⟨a, ha, by rw [← e, silaG, norm_sub_rev, mul_div_assoc G]⟩

example := (tabela_smer (V := ℝ) (G := 1) (k := 1) (A := 0) (B := 1) one_pos one_pos one_ne_zero).1 1 2 (by norm_num) (by norm_num)

/-- Tabela: obe sili padata s kvadratom razdalje: pri c-krat večji razdalji je velikost c²-krat manjša.
trditev: UNI-ULFKKT-FIZ/elektrostatika#tabela-razdalja
besedilo: »| odvisnost od razdalje | $1/r^2$ | $1/r^2$ |« -/
theorem tabela_razdalja {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {G k c : ℝ} (hc : 0 < c) (m₁ m₂ q₁ q₂ : ℝ) {A B B' : V}
    (h : ‖B' - A‖ = c * ‖B - A‖) (hB : B ≠ A) :
    ‖silaG G m₁ m₂ A B'‖ = ‖silaG G m₁ m₂ A B‖ / c ^ 2 ∧ ‖silaC k q₁ q₂ A B'‖ = ‖silaC k q₁ q₂ A B‖ / c ^ 2 := by
  have h0 : 0 < ‖B - A‖ := norm_pos_iff.2 (sub_ne_zero.2 hB)
  have hB' : B' ≠ A := by
    intro e; rw [e, sub_self, norm_zero] at h; have := mul_pos hc h0; linarith
  have e1 : ∀ x : ℝ, x / (c * ‖B - A‖) ^ 2 = x / ‖B - A‖ ^ 2 / c ^ 2 := fun x => by rw [mul_pow, div_div, mul_comm]
  constructor
  · have n : ∀ X : V, X ≠ A → ‖silaG G m₁ m₂ A X‖ = |G * (m₁ * m₂ / ‖X - A‖ ^ 2)| := fun X hX => by
      rw [silaG, norm_sub_rev X A, norma_c hX.symm]
    rw [n B' hB', n B hB, h, e1, ← mul_div_assoc, abs_div, abs_of_nonneg (sq_nonneg c)]
  · rw [silaC, silaC, norma_c hB', norma_c hB, h, e1, ← mul_div_assoc, abs_div, abs_of_nonneg (sq_nonneg c)]

example := tabela_razdalja (V := ℝ) (G := 1) (k := 1) (c := 2) (by norm_num) 1 1 1 1 (A := 0) (B := 1) (B' := 2) (by norm_num) one_ne_zero

/-- Premisli: oba naboja in razdalja podvojeni.
trditev: UNI-ULFKKT-FIZ/elektrostatika#podvojeno
besedilo: »Ostane enaka: produkt nabojev se poveča štirikrat, kvadrat razdalje pa tudi štirikrat, $2 \cdot 2/2^2 = 1$.« -/
theorem podvojeno {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k : ℝ} (q₁ q₂ : ℝ) {A B B' : V}
    (h : ‖B' - A‖ = 2 * ‖B - A‖) (hB : B ≠ A) :
    ‖silaC k (2 * q₁) (2 * q₂) A B'‖ = ‖silaC k q₁ q₂ A B‖ ∧ 2 * q₁ * (2 * q₂) = 4 * (q₁ * q₂) ∧
      ‖B' - A‖ ^ 2 = 4 * ‖B - A‖ ^ 2 ∧ (2 * 2 / 2 ^ 2 : ℝ) = 1 := by
  refine ⟨?_, by ring, by rw [h]; ring, by norm_num⟩
  rw [(tabela_razdalja (G := 1) (k := k) two_pos 1 1 (2 * q₁) (2 * q₂) h hB).2,
    show silaC k (2 * q₁) (2 * q₂) A B = (4 : ℝ) • silaC k q₁ q₂ A B by unfold silaC; rw [smul_smul (4 : ℝ)]; congr 1; ring,
    norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 4)]
  ring

example := podvojeno (V := ℝ) (k := 1) 1 3 (A := 0) (B := 1) (B' := 2) (by norm_num) one_ne_zero

/-! ## Polje -/

/-- Točka 3: količnik sile poljubnih mirujočih točkastih nabojev in poskusnega naboja q ≠ 0 je za vsak q isti vektor (lastnost točke), zato F = qE.
trditev: UNI-ULFKKT-FIZ/elektrostatika#poljska-jakost
besedilo: »$$\vec{E} = \frac{\vec{F}}{q},$$« -/
theorem poljska_jakost {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {n : ℕ} (k : ℝ) (Q : Fin n → ℝ) (A : Fin n → V) (P : V)
    (F : ℝ → V) (hF : ∀ q, F q = ∑ i, silaC k (Q i) q (A i) P) :
    ∃ E : V, ∀ q, q ≠ 0 → E = q⁻¹ • F q := by
  refine ⟨∑ i, polje k (Q i) (A i) P, fun q hq => ?_⟩
  rw [hF, Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [sila_polje, smul_smul, inv_mul_cancel₀ hq, one_smul]

example : ∃ E : ℝ, ∀ q, q ≠ 0 → E = q⁻¹ • ∑ i, silaC 1 (![1, 2] i) q (![0, 1] i) (3 : ℝ) :=
  poljska_jakost (V := ℝ) 1 (![1, 2]) (![0, 1]) 3 (fun q => ∑ i, silaC 1 (![1, 2] i) q (![0, 1] i) (3 : ℝ)) (fun _ => rfl)

/-- Točka 3: polje točkastega naboja iz Coulombovega zakona in njegova smer.
trditev: UNI-ULFKKT-FIZ/elektrostatika#polje-tockastega
besedilo: »Polje točkastega naboja $Q$ dobimo iz Coulombovega zakona s $q_1 = Q$, $q_2 = q$ in delimo s $q$: kaže radialno navzven (za $Q > 0$) ali navznoter (za $Q < 0$)« -/
theorem polje_tockastega {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {ε Q q : ℝ} (hε : 0 < ε) (hq : q ≠ 0) {A P : V} (h : P ≠ A) :
    q⁻¹ • silaC (1 / (4 * π * ε)) Q q A P = polje (1 / (4 * π * ε)) Q A P ∧
      (0 < Q → ∃ a : ℝ, 0 < a ∧ polje (1 / (4 * π * ε)) Q A P = a • (P - A)) ∧
      (Q < 0 → ∃ a : ℝ, 0 < a ∧ polje (1 / (4 * π * ε)) Q A P = a • (A - P)) := by
  refine ⟨?_, (smer_polja (k_poz hε) h).1, (smer_polja (k_poz hε) h).2⟩
  rw [sila_polje, smul_smul, inv_mul_cancel₀ hq, one_smul]

example := (polje_tockastega (V := ℝ) (ε := 1) (Q := 1) (q := 2) (A := 0) (P := 1) one_pos two_ne_zero one_ne_zero).2.1 one_pos
example := (polje_tockastega (V := ℝ) (ε := 1) (Q := -1) (q := 2) (A := 0) (P := 1) one_pos two_ne_zero one_ne_zero).2.2 (by norm_num)

/-- Točka 3: velikost polja E = F/q.
trditev: UNI-ULFKKT-FIZ/elektrostatika#velikost-polja
besedilo: »$$E = \frac{1}{4\pi\varepsilon_0}\,\frac{|Q|}{r^2}.$$« -/
theorem velikost_polja {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {ε q : ℝ} (hε : 0 < ε) (hq : q ≠ 0) (Q : ℝ) {A P : V} (h : P ≠ A) :
    ‖q⁻¹ • silaC (1 / (4 * π * ε)) Q q A P‖ = 1 / (4 * π * ε) * (|Q| / ‖P - A‖ ^ 2) := by
  rw [(polje_tockastega hε hq h).1, norma_polja (k_poz hε) Q h]

example := velikost_polja (V := ℝ) (ε := 1) (q := 2) one_pos two_ne_zero (-3) (A := 0) (P := 1) one_ne_zero

/-- Točka 3: ker se sile seštevajo, je F/q vektorska vsota polj posameznih nabojev.
trditev: UNI-ULFKKT-FIZ/elektrostatika#superpozicija
besedilo: »Za več nabojev velja **načelo superpozicije**: polje je **vektorska** vsota polj posameznih nabojev.« -/
theorem superpozicija {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {n : ℕ} (k : ℝ) (Q : Fin n → ℝ) (A : Fin n → V) (P : V)
    {q : ℝ} (hq : q ≠ 0) : q⁻¹ • ∑ i, silaC k (Q i) q (A i) P = ∑ i, polje k (Q i) (A i) P := by
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [sila_polje, smul_smul, inv_mul_cancel₀ hq, one_smul]

example := superpozicija (V := ℝ) 1 (![1, 2]) (![0, 1]) 3 (q := 2) two_ne_zero

/-- Točka 4: iz Gaussovega zakona za valja okoli plošč z nabojema ±Q sledi, da je polje med ploščama povsod enako, v zunanjosti 0.
trditev: UNI-ULFKKT-FIZ/elektrostatika#homogeno-polje
besedilo: »Iz njega sledi, da je polje med dvema velikima vzporednima ploščama z nasprotnima nabojema $\pm Q$ in površino $S$ **homogeno**:« -/
theorem homogeno_polje {ε S d Q : ℝ} (hd : 0 < d) {E₁ E₂ : ℝ → ℝ} (h1 : Plosca ε (Q / S) 0 E₁) (h2 : Plosca ε (-(Q / S)) d E₂) :
    (∀ x ∈ Set.Ioo 0 d, ∀ y ∈ Set.Ioo 0 d, E₁ x + E₂ x = E₁ y + E₂ y) ∧ ∀ x, x < 0 ∨ d < x → E₁ x + E₂ x = 0 := by
  have a1 := plosca_polje h1
  have a2 := plosca_polje h2
  refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
  · rw [(a1 x).1 hx.1, (a2 x).2 hx.2, (a1 y).1 hy.1, (a2 y).2 hy.2]
  · rcases hx with hx | hx
    · rw [(a1 x).2 hx, (a2 x).2 (hx.trans hd), neg_div]; ring
    · rw [(a1 x).1 (hd.trans hx), (a2 x).1 hx, neg_div]; ring

example := (homogeno_polje (ε := 1) (S := 1) (d := 1) (Q := 1) one_pos (plosca_je _ _ _) (plosca_je _ _ _)).1 0.2 (by norm_num) 0.7 (by norm_num)
example := (homogeno_polje (ε := 1) (S := 1) (d := 1) (Q := 1) one_pos (plosca_je _ _ _) (plosca_je _ _ _)).2 2 (by norm_num)

/-- Točka 4: jakost polja med ploščama.
trditev: UNI-ULFKKT-FIZ/elektrostatika#polje-med-ploscama
besedilo: »$$E = \frac{\sigma}{\varepsilon_0}, \qquad \sigma = \frac{Q}{S}.$$« -/
theorem polje_med {ε₀ S d Q σ x : ℝ} (hσ : σ = Q / S) {E₁ E₂ : ℝ → ℝ} (h1 : Plosca ε₀ (Q / S) 0 E₁)
    (h2 : Plosca ε₀ (-(Q / S)) d E₂) (hx : 0 < x) (hx' : x < d) : E₁ x + E₂ x = σ / ε₀ := by
  rw [(plosca_polje h1 x).1 hx, (plosca_polje h2 x).2 hx', hσ, mul_comm 2 ε₀, ← div_div (Q / S), ← div_div (-(Q / S))]; ring

example := polje_med (ε₀ := 1) (S := 1) (d := 1) (Q := 1) (σ := 1) (x := 0.5) (by norm_num) (plosca_je _ _ _) (plosca_je _ _ _) (by norm_num) (by norm_num)

/-- Izpeljava: pretok 2ES₀ = σS₀/ε₀, polje ene plošče, vsota med ploščama z ±σ in nič zunaj.
trditev: UNI-ULFKKT-FIZ/elektrostatika#izpeljava-plosci
besedilo: »skozi osnovni ploskvi pa je $2ES_0 = \sigma S_0/\varepsilon_0$, torej $E = \sigma/(2\varepsilon_0)$ za eno ploščo. Med ploščama z $\pm\sigma$ kažeta polji obeh plošč v isto smer in se seštejeta v $\sigma/\varepsilon_0$, zunaj sta nasprotni in se odštejeta v nič.« -/
theorem izpeljava_plosci {ε₀ σ d : ℝ} (hd : 0 < d) {E₁ E₂ : ℝ → ℝ} (h1 : Plosca ε₀ σ 0 E₁) (h2 : Plosca ε₀ (-σ) d E₂) :
    (∀ x S₀, 0 < x → 0 < S₀ → 2 * E₁ x * S₀ = σ * S₀ / ε₀ ∧ E₁ x = σ / (2 * ε₀)) ∧
      (∀ x, 0 < x → x < d → E₁ x = E₂ x ∧ E₁ x + E₂ x = σ / ε₀) ∧ ∀ x, x < 0 ∨ d < x → E₁ x = -E₂ x ∧ E₁ x + E₂ x = 0 := by
  have a1 := plosca_polje h1
  have a2 := plosca_polje h2
  have e : σ / (2 * ε₀) = σ / ε₀ / 2 := by rw [mul_comm, div_div]
  refine ⟨fun x S₀ hx _ => ⟨?_, (a1 x).1 hx⟩, fun x hx hx' => ?_, fun x hx => ?_⟩
  · rw [(a1 x).1 hx, e]; ring
  · rw [(a1 x).1 hx, (a2 x).2 hx', neg_div, neg_neg]; exact ⟨rfl, by rw [e]; ring⟩
  · rcases hx with hx | hx
    · rw [(a1 x).2 hx, (a2 x).2 (hx.trans hd), neg_div]; constructor <;> ring
    · rw [(a1 x).1 (hd.trans hx), (a2 x).1 hx, neg_div]; constructor <;> ring

example := (izpeljava_plosci (ε₀ := 1) (σ := 1) (d := 1) one_pos (plosca_je _ _ _) (plosca_je _ _ _)).1 1 1 (by norm_num) (by norm_num)
example := (izpeljava_plosci (ε₀ := 1) (σ := 1) (d := 1) one_pos (plosca_je _ _ _) (plosca_je _ _ _)).2.1 0.5 (by norm_num) (by norm_num)
example := (izpeljava_plosci (ε₀ := 1) (σ := 1) (d := 1) one_pos (plosca_je _ _ _) (plosca_je _ _ _)).2.2 2 (by norm_num)

/-- Prevodnik v ravnovesju: na mirujoč prost elektron (naboj −e₀) v notranjosti ne deluje sila, zato je polje v vsaki točki notranjosti N nič; za
ploskev (mera μ na N, normala n), za katero velja Gaussov zakon, je naboj v njej nič.
trditev: UNI-ULFKKT-FIZ/elektrostatika#prevodnik
besedilo: »V notranjosti prevodnika v elektrostatičnem ravnovesju je polje nič: sicer bi sila premikala proste elektrone in ravnovesja ne bi bilo. Po Gaussovem zakonu za poljubno ploskev v notranjosti je tam tudi naboj nič« -/
theorem prevodnik {N : Set (EuclideanSpace ℝ (Fin 3))} {E n : EuclideanSpace ℝ (Fin 3) → EuclideanSpace ℝ (Fin 3)}
    (ravn : ∀ x ∈ N, (-e0) • E x = 0) (μ : MeasureTheory.Measure (EuclideanSpace ℝ (Fin 3))) (hμ : ∀ᵐ x ∂μ, x ∈ N)
    {Q ε : ℝ} (hε : 0 < ε) (gauss : ∫ x, inner ℝ (E x) (n x) ∂μ = Q / ε) : (∀ x ∈ N, E x = 0) ∧ Q = 0 := by
  have h0 : ∀ x ∈ N, E x = 0 := fun x hx => by
    have := ravn x hx
    rw [smul_eq_zero] at this
    exact this.resolve_left (by norm_num [e0])
  refine ⟨h0, ?_⟩
  have : ∫ x, inner ℝ (E x) (n x) ∂μ = 0 := by
    refine MeasureTheory.integral_eq_zero_of_ae ?_
    filter_upwards [hμ] with x hx
    rw [h0 x hx, inner_zero_left]; rfl
  rw [this, eq_div_iff hε.ne', zero_mul] at gauss
  exact gauss.symm

example := prevodnik (N := Set.univ) (E := fun _ => 0) (n := fun x => x) (fun _ _ => smul_zero _) MeasureTheory.volume
  (Filter.Eventually.of_forall fun _ => trivial) (Q := 0) (ε := 1) one_pos (by simp)

/-! ## Potencial -/

/-- Delo vzdolž poti je razlika potencialov, pomnožena z nabojem.
pomozno -/
theorem delo_pot {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E : V → V} {γ γ' : ℝ → V} (h : Premik φ E γ γ') (q : ℝ) :
    delo q E γ γ' = q * (φ (γ 0) - φ (γ 1)) := by
  have hd : ∀ t, HasDerivAt (fun t => -(q * φ (γ t))) (inner ℝ (q • E (γ t)) (γ' t)) t := fun t => by
    have := (((h.potencial t).comp_hasDerivAt t (h.hitrost t)).const_mul q).neg
    refine this.congr_deriv ?_
    rw [real_inner_smul_left]; simp
  have hc : Continuous fun t => inner ℝ (q • E (γ t)) (γ' t) := (h.zv_polje.const_smul q).inner h.zv_hitrost
  rw [delo, intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t) (hc.intervalIntegrable _ _)]
  ring

/-- Polje E = 2 na premici ima potencial −2x; pot γ(t) = 3t oziroma 3t².
pomozno -/
theorem premik_1 : Premik (fun x : ℝ => -(2 * x)) (fun _ => 2) (fun t => 3 * t) (fun _ => 3) where
  hitrost t := by simpa using (hasDerivAt_id t).const_mul (3 : ℝ)
  zv_hitrost := continuous_const
  zv_polje := continuous_const
  potencial t := by
    have := ((hasDerivAt_id (3 * t)).const_mul (2 : ℝ)).neg.hasFDerivAt
    refine this.congr_fderiv ?_
    ext; simp
/-- pomozno -/
theorem premik_2 : Premik (fun x : ℝ => -(2 * x)) (fun _ => 2) (fun t => 3 * t ^ 2) (fun t => 6 * t) where
  hitrost t := by
    have := (hasDerivAt_pow 2 t).const_mul (3 : ℝ)
    refine this.congr_deriv ?_
    norm_num; ring
  zv_hitrost := by fun_prop
  zv_polje := continuous_const
  potencial t := by
    have := ((hasDerivAt_id (3 * t ^ 2)).const_mul (2 : ℝ)).neg.hasFDerivAt
    refine this.congr_fderiv ?_
    ext; simp

/-- Točka 5: polje s potencialom opravi po dveh poteh z istim začetkom in koncem enako delo.
trditev: UNI-ULFKKT-FIZ/elektrostatika#neodvisno-od-poti
besedilo: »delo pri premiku naboja ni odvisno od poti.« -/
theorem neodvisno_od_poti {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E : V → V} {γ₁ γ₁' γ₂ γ₂' : ℝ → V}
    (h1 : Premik φ E γ₁ γ₁') (h2 : Premik φ E γ₂ γ₂') (h0 : γ₁ 0 = γ₂ 0) (hk : γ₁ 1 = γ₂ 1) (q : ℝ) :
    delo q E γ₁ γ₁' = delo q E γ₂ γ₂' := by rw [delo_pot h1, delo_pot h2, h0, hk]

example := neodvisno_od_poti premik_1 premik_2 (by norm_num) (by norm_num) 5

/-- Točka 5: delo električne sile (integral qE·ds) od A = γ(0) do B = γ(1) z napetostjo U_AB = φ_A − φ_B.
trditev: UNI-ULFKKT-FIZ/elektrostatika#delo-napetost
besedilo: »$$A = qU_{AB}.$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem delo_napetost {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E : V → V} {γ γ' : ℝ → V} (h : Premik φ E γ γ')
    (q UAB : ℝ) (hU : UAB = φ (γ 0) - φ (γ 1)) : delo q E γ γ' = q * UAB := by rw [delo_pot h, hU]

example := delo_napetost premik_1 5 6 (by norm_num)

/-- Dokaz: delo je zmanjšanje potencialne energije W_p = qφ.
trditev: UNI-ULFKKT-FIZ/elektrostatika#delo-konservativne
besedilo: »delo konservativne sile je enako zmanjšanju potencialne energije, $A = q\varphi_A - q\varphi_B = qU_{AB}$.« -/
theorem delo_konservativne {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E : V → V} {γ γ' : ℝ → V}
    (h : Premik φ E γ γ') (q : ℝ) (Wp : V → ℝ) (hW : ∀ x, Wp x = q * φ x) :
    delo q E γ γ' = Wp (γ 0) - Wp (γ 1) ∧ delo q E γ γ' = q * φ (γ 0) - q * φ (γ 1) ∧
      q * φ (γ 0) - q * φ (γ 1) = q * (φ (γ 0) - φ (γ 1)) := by
  rw [delo_pot h, hW, hW]; refine ⟨by ring, by ring, by ring⟩

example := delo_konservativne premik_1 5 (fun x => 5 * -(2 * x)) (fun _ => rfl)

/-- Primerjava s težo: potencialna energija mase m > 0 (mgh) se zmanjša natanko pri padcu navzdol, naboja qφ pa pri q > 0 proti nižjemu, pri
q < 0 proti višjemu potencialu.
trditev: UNI-ULFKKT-FIZ/elektrostatika#primerjava-s-tezo
besedilo: »kamen vedno pade navzdol, naboj pa »pade« proti nižjemu ali višjemu potencialu, odvisno od svojega predznaka.« -/
theorem primerjava_s_tezo {m g : ℝ} (hm : 0 < m) (hg : 0 < g) (h₁ h₂ φ₁ φ₂ q : ℝ) :
    (m * g * h₂ < m * g * h₁ ↔ h₂ < h₁) ∧ (0 < q → (q * φ₂ < q * φ₁ ↔ φ₂ < φ₁)) ∧ (q < 0 → (q * φ₂ < q * φ₁ ↔ φ₁ < φ₂)) :=
  ⟨mul_lt_mul_iff_right₀ (mul_pos hm hg), fun hq => mul_lt_mul_iff_right₀ hq, fun hq => mul_lt_mul_left_of_neg hq⟩

example := (primerjava_s_tezo (m := 1) (g := 9.81) one_pos (by norm_num) 2 1 2 1 1).2.1 one_pos
example := (primerjava_s_tezo (m := 1) (g := 9.81) one_pos (by norm_num) 2 1 1 2 (-1)).2.2 (by norm_num)

/-- pomozno -/
theorem odvod_kr (c r : ℝ) (hr : r ≠ 0) : HasDerivAt (fun r => c * r⁻¹) (-(c / r ^ 2)) r := by
  refine ((hasDerivAt_inv hr).const_mul c).congr_deriv ?_
  ring

/-- Točka 5: edina funkcija z odvodom −E (E polje točkastega naboja) za vse r > 0 in ničlo v neskončnosti je Q/(4πε₀r).
trditev: UNI-ULFKKT-FIZ/elektrostatika#potencial-tockastega
besedilo: »$$\varphi = \frac{1}{4\pi\varepsilon_0}\,\frac{Q}{r}.$$« -/
theorem potencial_tockastega (ε₀ Q : ℝ) (φ : ℝ → ℝ) :
    ((∀ r, 0 < r → HasDerivAt φ (-(1 / (4 * π * ε₀) * (Q / r ^ 2))) r) ∧ Filter.Tendsto φ Filter.atTop (nhds 0)) ↔
      (∀ r, 0 < r → φ r = 1 / (4 * π * ε₀) * (Q / r)) := by
  generalize 1 / (4 * π * ε₀) = k
  have lim : Filter.Tendsto (fun r : ℝ => k * Q * r⁻¹) Filter.atTop (nhds 0) := by
    simpa using tendsto_inv_atTop_zero.const_mul (k * Q)
  constructor
  · rintro ⟨hd, hl⟩ r hr
    have hg : ∀ x, 0 < x → HasDerivAt (fun x => φ x - k * Q * x⁻¹) 0 x := fun x hx => by
      refine ((hd x hx).sub (odvod_kr (k * Q) x hx.ne')).congr_deriv ?_
      ring
    have hc : ∀ x, 0 < x → φ x - k * Q * x⁻¹ = φ r - k * Q * r⁻¹ := fun x hx =>
      isOpen_Ioi.is_const_of_deriv_eq_zero (s := Set.Ioi (0 : ℝ)) isPreconnected_Ioi
        (fun y hy => (hg y hy).differentiableAt.differentiableWithinAt) (fun y hy => (hg y hy).deriv) hx hr
    have h1 : Filter.Tendsto (fun x => φ x - k * Q * x⁻¹) Filter.atTop (nhds 0) := by simpa using hl.sub lim
    have h2 : Filter.Tendsto (fun x => φ x - k * Q * x⁻¹) Filter.atTop (nhds (φ r - k * Q * r⁻¹)) :=
      tendsto_const_nhds.congr' (Filter.eventually_atTop.2 ⟨1, fun x hx => (hc x (by linarith)).symm⟩)
    have := tendsto_nhds_unique h2 h1
    rw [div_eq_mul_inv, ← mul_assoc]; linarith
  · intro h
    have h' : ∀ r, 0 < r → φ r = k * Q * r⁻¹ := fun r hr => by rw [h r hr, div_eq_mul_inv, mul_assoc]
    refine ⟨fun r hr => ?_, lim.congr' (Filter.eventually_atTop.2 ⟨1, fun x hx => (h' x (by linarith)).symm⟩)⟩
    have := odvod_kr (k * Q) r hr.ne'
    refine (this.congr_of_eventuallyEq (Filter.eventually_of_mem (Ioi_mem_nhds hr) fun x hx => h' x hx)).congr_deriv ?_
    ring

example := ((potencial_tockastega 1 1 (fun r => 1 / (4 * π * 1) * (1 / r))).2 (fun _ _ => rfl)).1 2 (by norm_num)
example := (potencial_tockastega 1 1 (fun r => 1 / (4 * π * 1) * (1 / r))).1 ((potencial_tockastega 1 1 _).2 (fun _ _ => rfl)) 2 (by norm_num)

/-- Izpeljava: delo polja na enoto naboja od r do neskončnosti kot posplošeni integral.
trditev: UNI-ULFKKT-FIZ/elektrostatika#potencial-integral
besedilo: »$\varphi(r) = \int_r^\infty \frac{Q}{4\pi\varepsilon_0r'^2}\,\mathrm{d}r' = \frac{Q}{4\pi\varepsilon_0r}$.« -/
theorem potencial_integral {ε₀ Q r : ℝ} (hr : 0 < r) :
    ∫ x in Set.Ioi r, Q / (4 * π * ε₀ * x ^ 2) = Q / (4 * π * ε₀ * r) := by
  have e : ∀ x ∈ Set.Ioi r, Q / (4 * π * ε₀ * x ^ 2) = Q / (4 * π * ε₀) * x ^ (-2 : ℝ) := fun x hx => by
    have : 0 < x := hr.trans hx
    rw [Real.rpow_neg this.le, Real.rpow_two, ← div_div, div_eq_mul_inv]
  rw [MeasureTheory.setIntegral_congr_fun measurableSet_Ioi e, MeasureTheory.integral_const_mul, integral_Ioi_rpow_of_lt (by norm_num) hr,
    show (-2 : ℝ) + 1 = -1 by norm_num, Real.rpow_neg_one, ← div_div]
  ring

example := potencial_integral (ε₀ := 1) (Q := 1) (r := 2) two_pos

/-- Točka 5: če je E_i = −∇φ_i za vsak naboj posebej, je vsota skalarjev φ_i potencial vsote polj.
trditev: UNI-ULFKKT-FIZ/elektrostatika#vsota-potencialov
besedilo: »Potencial je **skalar**, zato potenciale več nabojev preprosto seštejemo, s predznaki. Polje in potencial povezuje« -/
theorem vsota_potencialov {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {n : ℕ} (φ : Fin n → V → ℝ) (E : Fin n → V) (P : V)
    (h : ∀ i, HasFDerivAt (φ i) (-(innerSL ℝ (E i))) P) :
    HasFDerivAt (fun x => ∑ i, φ i x) (-(innerSL ℝ (∑ i, E i))) P := by
  have := HasFDerivAt.fun_sum (u := Finset.univ) fun i _ => h i
  refine this.congr_fderiv ?_
  rw [map_sum, Finset.sum_neg_distrib]

example := vsota_potencialov (V := ℝ) (n := 1) (fun _ x => -(2 * x)) (fun _ => 2) 0 (fun _ =>
  (by simpa using premik_1.potencial 0 : HasFDerivAt (fun x : ℝ => -(2 * x)) (-(innerSL ℝ (2 : ℝ))) (0 : ℝ)))

/-- Točka 5: potencial φ(x) = φ(x₀) − ∫E_x dx (delo polja na enoto naboja) ima odvod −E_x.
trditev: UNI-ULFKKT-FIZ/elektrostatika#polje-iz-potenciala
besedilo: »$$E_x = -\frac{\mathrm{d}\varphi}{\mathrm{d}x},$$« -/
theorem polje_iz_potenciala {Ex φ : ℝ → ℝ} (hE : Continuous Ex) (x₀ : ℝ) (h : ∀ x, φ x₀ - φ x = ∫ s in x₀..x, Ex s) (x : ℝ) :
    Ex x = -deriv φ x := by
  have e : φ = fun x => φ x₀ - ∫ s in x₀..x, Ex s := by funext x; rw [← h]; ring
  have := (intervalIntegral.integral_hasDerivAt_right (hE.intervalIntegrable x₀ x) (hE.stronglyMeasurableAtFilter _ _) hE.continuousAt).const_sub (φ x₀)
  rw [← e] at this
  rw [this.deriv, neg_neg]

example := polje_iz_potenciala (Ex := fun _ => 2) (φ := fun x => -(2 * x)) continuous_const 0 (fun x => by simp; ring) 1

/-- Točka 5: homogeno polje: na poti d vzdolž polja je delo ∫qE dx = qEd; ker je tudi qU, je E = U/d.
trditev: UNI-ULFKKT-FIZ/elektrostatika#homogeno-e-ud
besedilo: »v homogenem polju preprosto $E = U/d$: na premiku $d$ vzdolž polja sila opravi delo $qEd$, ki je po točki 5 enako $qU$.« -/
theorem homogeno_ud {q E d U A : ℝ} (hq : q ≠ 0) (hd : 0 < d) (hA : A = ∫ _x in (0 : ℝ)..d, q * E) (hU : A = q * U) :
    A = q * E * d ∧ E = U / d := by
  have e : A = q * E * d := by rw [hA, intervalIntegral.integral_const, smul_eq_mul]; ring
  refine ⟨e, ?_⟩
  rw [eq_div_iff hd.ne']
  exact mul_left_cancel₀ hq (by rw [← mul_assoc, ← e, hU])

example := homogeno_ud (q := 2) (E := 3) (d := 4) (U := 12) (A := 24) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Točka 5: sprememba potenciala v smeri v je −⟨E, v⟩. Med enotskimi smermi je največji padec natanko v smeri E; v smeri, v kateri se
potencial ne spreminja, je premik pravokoten na polje.
trditev: UNI-ULFKKT-FIZ/elektrostatika#smer-padanja
besedilo: »Polje kaže v smer najhitrejšega padanja potenciala; ploskve z enakim potencialom (**ekvipotencialne ploskve**) so pravokotne na silnice.« -/
theorem smer_padanja {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E P : V}
    (h : HasFDerivAt φ (-(innerSL ℝ E)) P) :
    (∀ v, ‖v‖ = 1 → -‖E‖ ≤ fderiv ℝ φ P v ∧ (fderiv ℝ φ P v = -‖E‖ ↔ E = ‖E‖ • v)) ∧ ∀ v, fderiv ℝ φ P v = 0 ↔ inner ℝ E v = 0 := by
  have e : ∀ v, fderiv ℝ φ P v = -inner ℝ E v := fun v => by rw [h.fderiv]; simp
  refine ⟨fun v hv => ⟨?_, ?_⟩, fun v => by rw [e, neg_eq_zero]⟩
  · rw [e, neg_le_neg_iff]; have := real_inner_le_norm E v; rwa [hv, mul_one] at this
  · have := inner_eq_norm_mul_iff_real (x := E) (y := v)
    rw [hv, mul_one, one_smul] at this
    rw [e, neg_inj, this]

example := (smer_padanja (V := ℝ) (E := 2) (P := 3 * 0) (premik_1.potencial 0)).1 1 (by norm_num)

/-- Premisli: naboj q spustimo iz mirovanja; energija ½mv² + qφ se ohranja. Ko se giblje (v ≠ 0), je njegova potencialna energija manjša; za
elektron (−e₀) to pomeni višji potencial, za pozitiven naboj nižjega.
trditev: UNI-ULFKKT-FIZ/elektrostatika#elektron-visji-potencial
besedilo: »Proti višjemu. Sila naboj vedno vleče tja, kjer je njegova potencialna energija $W_p = q\varphi$ manjša. Ker je $q = -e_0$ negativen, je $W_p$ manjša tam, kjer je $\varphi$ večji. Pozitiven naboj bi se gibal proti nižjemu potencialu.« -/
theorem elektron_visji {m v q φ₀ φ₁ : ℝ} (hm : 0 < m) (hv : v ≠ 0) (energija : 1 / 2 * m * 0 ^ 2 + q * φ₀ = 1 / 2 * m * v ^ 2 + q * φ₁) :
    q * φ₁ < q * φ₀ ∧ (q = -e0 → φ₀ < φ₁) ∧ (0 < q → φ₁ < φ₀) := by
  have h1 : 0 < 1 / 2 * m * v ^ 2 := by positivity
  have h2 : q * φ₁ < q * φ₀ := by nlinarith
  have he : 0 < e0 := by unfold e0; positivity
  exact ⟨h2, fun hq => (mul_lt_mul_left_of_neg (show q < 0 by rw [hq]; linarith)).1 h2, fun hq => (mul_lt_mul_iff_right₀ hq).1 h2⟩

example := (elektron_visji (m := 1) (v := 2) (q := -e0) (φ₀ := 0) (φ₁ := 2 / e0) one_pos two_ne_zero
  (by have : e0 ≠ 0 := by norm_num [e0]
      field_simp; norm_num)).2.1 rfl
example := (elektron_visji (m := 1) (v := 2) (q := 1) (φ₀ := 3) (φ₁ := 1) one_pos two_ne_zero (by norm_num)).2.2 one_pos

/-- Točka 6: osnovni naboj pri prehodu napetosti 1 V dobi energijo e₀·1 V (delo električne sile).
trditev: UNI-ULFKKT-FIZ/elektrostatika#elektronvolt
besedilo: »$1\,\mathrm{eV}$ je energija, ki jo dobi osnovni naboj, ko preleti napetost $1\,\mathrm{V}$, torej $1\,\mathrm{eV} = 1{,}602 \cdot 10^{-19}\,\mathrm{J}$.« -/
theorem elektronvolt {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E : V → V} {γ γ' : ℝ → V} (h : Premik φ E γ γ')
    (hU : φ (γ 0) - φ (γ 1) = 1) : delo e0 E γ γ' = 1.602 * 10 ^ (-19 : ℤ) := by rw [delo_pot h, hU, mul_one, e0]

/-- pomozno -/
theorem premik_3 : Premik (fun x : ℝ => -(2 * x)) (fun _ => 2) (fun t => 1 / 2 * t) (fun _ => 1 / 2) where
  hitrost t := by simpa using (hasDerivAt_id t).const_mul (1 / 2 : ℝ)
  zv_hitrost := continuous_const
  zv_polje := continuous_const
  potencial t := by
    have := ((hasDerivAt_id (1 / 2 * t)).const_mul (2 : ℝ)).neg.hasFDerivAt
    refine this.congr_fderiv ?_
    ext; simp

example := elektronvolt premik_3 (by norm_num)

/-! ## Kondenzator -/

/-- Točka 7: naboj je sorazmeren z napetostjo s koeficientom C natanko tedaj, ko je C = Q/U (U ≠ 0).
trditev: UNI-ULFKKT-FIZ/elektrostatika#kapaciteta
besedilo: »C = \frac{Q}{U}, \qquad [C] = \mathrm{F} = \mathrm{A\,s/V};$$« -/
theorem kapaciteta {U : ℝ} (hU : U ≠ 0) (C Q : ℝ) : C = Q / U ↔ Q = C * U := by rw [eq_div_iff hU, eq_comm]

example := kapaciteta (U := 3) (by norm_num) 2 6

/-- Točka 7, le za ploščati kondenzator: isti plošči z različnima nabojema imata enako kapaciteto, torej je odvisna le od S, d in snovi.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kapaciteta-neodvisna
besedilo: »odvisna je le od oblike in lege prevodnikov ter snovi med njima, ne od $Q$.« -/
theorem kapaciteta_neodvisna {ε S d Q Q' U U' C C' : ℝ} {E E' : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0) (hU' : U' ≠ 0)
    (h : Kond ε S d Q E U C) (h' : Kond ε S d Q' E' U' C') : C = C' := by rw [kond_C h hε hS hd hU, kond_C h' hε hS hd hU']

example := kapaciteta_neodvisna one_pos one_pos one_pos one_ne_zero two_ne_zero kz1 (kond_je one_pos one_pos one_pos 2)

/-- Točka 7: kapaciteta ploščatega kondenzatorja z dielektrikom ε_r.
trditev: UNI-ULFKKT-FIZ/elektrostatika#ploscati
besedilo: »$$C = \frac{\varepsilon\varepsilon_0S}{d}.$$« -/
theorem ploscati {εr ε₀ S d Q U C : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) : C = εr * ε₀ * S / d := kond_C h (mul_pos hr hε) hS hd hU

example := ploscati two_pos one_pos one_pos one_pos one_ne_zero kz2

/-- Izpeljava: E = σ/(ε_rε₀), U = Ed = Qd/(ε_rε₀S), C = Q/U; dielektrik poveča kapaciteto ε_r-krat.
trditev: UNI-ULFKKT-FIZ/elektrostatika#izpeljava-kapacitete
besedilo: »v dielektriku je polje $E = \sigma/(\varepsilon\varepsilon_0)$, napetost $U = Ed = Qd/(\varepsilon\varepsilon_0S)$, zato $C = Q/U = \varepsilon\varepsilon_0S/d$. Dielektrik poveča kapaciteto $\varepsilon$-krat« -/
theorem izpeljava_kapacitete {εr ε₀ S d Q U C : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) :
    (∀ x ∈ Set.Ioo 0 d, E x = Q / S / (εr * ε₀) ∧ U = E x * d) ∧ U = Q * d / (εr * ε₀ * S) ∧ C = Q / U ∧ C = εr * ε₀ * S / d ∧
      ∀ Q' U' C' E', U' ≠ 0 → Kond ε₀ S d Q' E' U' C' → C = εr * C' := by
  have e := kond_U h hd
  have c := kond_C h (mul_pos hr hε) hS hd hU
  refine ⟨fun x hx => ?_, by rw [e]; field_simp, (kapaciteta hU C Q).2 h.kapaciteta, c, fun Q' U' C' E' hU' h' => ?_⟩
  · have := (kond_polje h hd x).1 hx.1 hx.2
    exact ⟨this, by rw [this, e]⟩
  · rw [c, kond_C h' hε hS hd hU']; ring

example := (izpeljava_kapacitete two_pos one_pos one_pos one_pos one_ne_zero kz2).1 (1 / 2) (by norm_num)
example := (izpeljava_kapacitete two_pos one_pos one_pos one_pos one_ne_zero kz2).2.2.2.2 _ _ _ _ one_ne_zero kz1

/-- pomozno -/
theorem vzpC_je : VzpC (![2, 3]) (![20, 30]) 10 50 5 :=
  ⟨by simp [Fin.forall_fin_two]; norm_num, by simp [Fin.sum_univ_two]; norm_num, by norm_num⟩
/-- pomozno -/
theorem zapC_je : ZapC (![2, 3]) (![3, 2]) 6 5 1.2 :=
  ⟨by simp [Fin.forall_fin_two]; norm_num, by simp [Fin.sum_univ_two]; norm_num, by norm_num⟩
/-- pomozno -/
theorem vzpR_je : VzpR (![2, 3]) (![3, 2]) 6 5 1.2 :=
  ⟨by simp [Fin.forall_fin_two]; norm_num, by simp [Fin.sum_univ_two]; norm_num, by norm_num⟩
/-- pomozno -/
theorem zapR_je : ZapR (![2, 3]) (![20, 30]) 10 50 5 :=
  ⟨by simp [Fin.forall_fin_two]; norm_num, by simp [Fin.sum_univ_two]; norm_num, by norm_num⟩

/-- Točka 8: vzporedna in zaporedna vezava poljubno mnogo kondenzatorjev (napetost oziroma naboj ni 0), z vmesnima korakoma dokaza.
trditev: UNI-ULFKKT-FIZ/elektrostatika#vezava
besedilo: »*Dokaz:* vzporedno je $Q = Q_1 + Q_2 + \dots = (C_1 + C_2 + \dots)U$. Zaporedno sta notranji plošči sosednjih kondenzatorjev povezani in skupaj nevtralni, zato influenca da vsem enak naboj $Q$ in $U = U_1 + U_2 + \dots = Q(1/C_1 + 1/C_2 + \dots)$« -/
theorem vezava {n : ℕ} {C Q U' : Fin n → ℝ} {U Qs Cn Q' Us Cm : ℝ} (h : VzpC C Q U Qs Cn) (hU : U ≠ 0) (h' : ZapC C U' Q' Us Cm) (hQ : Q' ≠ 0) :
    (Qs = ∑ i, Q i ∧ Qs = (∑ i, C i) * U ∧ Cn = ∑ i, C i) ∧
      Us = ∑ i, U' i ∧ Us = Q' * ∑ i, 1 / C i ∧ 1 / Cm = ∑ i, 1 / C i := by
  have a := vsota_c h.vsak h.vsota h.skupaj hU
  have b := vsota_r h'.vsak h'.vsota h'.skupaj hQ
  have hc : Cm ≠ 0 := fun h0 => hQ (by rw [h'.skupaj, h0, zero_mul])
  refine ⟨⟨h.vsota, by rw [← a, h.skupaj], a⟩, h'.vsota, ?_, b⟩
  rw [← b, h'.skupaj]; field_simp

example := vezava vzpC_je (by norm_num) zapC_je (by norm_num)

/-- Tabela, vzporedno: kapacitete se seštejejo, pri uporih se seštejejo obratne vrednosti.
trditev: UNI-ULFKKT-FIZ/elektrostatika#tabela-vzporedna
besedilo: »| vzporedna | napetost | $C = C_1 + C_2 + \dots$ | $1/R = 1/R_1 + 1/R_2 + \dots$ |« -/
theorem tabela_vzporedna {n : ℕ} {C Q R I : Fin n → ℝ} {U Qs Cn U' Is Rn : ℝ} (h : VzpC C Q U Qs Cn) (hU : U ≠ 0) (h' : VzpR R I U' Is Rn)
    (hU' : U' ≠ 0) : Cn = ∑ i, C i ∧ 1 / Rn = ∑ i, 1 / R i :=
  ⟨vsota_c h.vsak h.vsota h.skupaj hU, vsota_r h'.vsak h'.vsota h'.skupaj hU'⟩

example := tabela_vzporedna vzpC_je (by norm_num) vzpR_je (by norm_num)

/-- Tabela, zaporedno: pri kondenzatorjih se seštejejo obratne vrednosti, upori se seštejejo.
trditev: UNI-ULFKKT-FIZ/elektrostatika#tabela-zaporedna
besedilo: »| zaporedna | naboj (pri uporih tok) | $1/C = 1/C_1 + 1/C_2 + \dots$ | $R = R_1 + R_2 + \dots$ |« -/
theorem tabela_zaporedna {n : ℕ} {C U R U' : Fin n → ℝ} {Q Us Cn I Us' Rn : ℝ} (h : ZapC C U Q Us Cn) (hQ : Q ≠ 0) (h' : ZapR R U' I Us' Rn)
    (hI : I ≠ 0) : 1 / Cn = ∑ i, 1 / C i ∧ Rn = ∑ i, R i :=
  ⟨vsota_r h.vsak h.vsota h.skupaj hQ, vsota_c h'.vsak h'.vsota h'.skupaj hI⟩

example := tabela_zaporedna zapC_je (by norm_num) zapR_je (by norm_num)

/-- Točka 9: delo pri polnjenju W = ∫₀^Q (q/C) dq v treh oblikah (C ≠ 0, Q = CU).
trditev: UNI-ULFKKT-FIZ/elektrostatika#energija
besedilo: »$$W = \frac{1}{2}QU = \frac{1}{2}CU^2 = \frac{Q^2}{2C}.$$« -/
theorem energija {C Q U W : ℝ} (hC : C ≠ 0) (hQ : Q = C * U) (hW : W = ∫ q in (0 : ℝ)..Q, q / C) :
    W = 1 / 2 * Q * U ∧ W = 1 / 2 * C * U ^ 2 ∧ W = Q ^ 2 / (2 * C) := by
  rw [energija_int] at hW
  refine ⟨?_, ?_, hW⟩ <;> rw [hW, hQ] <;> field_simp

example := energija (C := 2) (Q := 6) (U := 3) (W := 9) (by norm_num) (by norm_num) (by rw [energija_int]; norm_num)

/-- Izpeljava: integral in gostota energije; W je delo pri polnjenju ploščatega kondenzatorja s poljem E₀ med ploščama.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gostota-energije
besedilo: »$W = \int_0^Q \frac{q}{C}\,\mathrm{d}q = \frac{Q^2}{2C}$. Energija je shranjena v električnem polju: pri ploščatem kondenzatorju je $W = \frac{1}{2}\varepsilon\varepsilon_0\frac{S}{d}(Ed)^2 = \frac{1}{2}\varepsilon\varepsilon_0E^2 \cdot Sd$, zato je gostota energije (energija na prostornino $Sd$) $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$.« -/
theorem gostota_energije {εr ε₀ S d Q U C W E₀ : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) (hE : ∀ x ∈ Set.Ioo 0 d, E x = E₀) (hW : W = ∫ q in (0 : ℝ)..Q, q / C) :
    W = Q ^ 2 / (2 * C) ∧ W = 1 / 2 * (εr * ε₀) * (S / d) * (E₀ * d) ^ 2 ∧ W = 1 / 2 * (εr * ε₀) * E₀ ^ 2 * (S * d) ∧
      W / (S * d) = 1 / 2 * (εr * ε₀) * E₀ ^ 2 := by
  have c := kond_C h (mul_pos hr hε) hS hd hU
  have hC : C ≠ 0 := by rw [c]; positivity
  have w := energija hC h.kapaciteta hW
  have u : U = E₀ * d := by rw [h.napetost]; exact int_stalna hd fun x a b => hE x ⟨a, b⟩
  have g : W = 1 / 2 * (εr * ε₀) * (S / d) * (E₀ * d) ^ 2 := by rw [w.2.1, c, u]; ring
  have g' : W = 1 / 2 * (εr * ε₀) * E₀ ^ 2 * (S * d) := by rw [g]; field_simp
  exact ⟨w.2.2, g, g', by rw [g']; field_simp⟩

example := gostota_energije two_pos one_pos one_pos one_pos one_ne_zero kz2
    (fun x hx => (kond_polje kz2 one_pos x).1 hx.1 hx.2) rfl

/-! ## Primer 1: ionska vez -/

/-- pomozno -/
theorem e0_poz : 0 < e0 := by unfold e0; positivity
/-- pomozno -/
theorem K0_poz : 0 < K0 := by unfold K0; positivity

/-- Primer 1, obrazca: velikost sile v snovi iz vektorskega zakona in potencialna energija W_p = q₂φ₁(r).
trditev: UNI-ULFKKT-FIZ/elektrostatika#obrazca-1
besedilo: »$F = \dfrac{1}{4\pi\varepsilon\varepsilon_0}\dfrac{|q_1q_2|}{r^2}$, $W_p = \dfrac{1}{4\pi\varepsilon_0}\dfrac{q_1q_2}{r}$« -/
theorem obrazca_1 {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {ε₀ εr r : ℝ} (hε : 0 < ε₀) (hr : 0 < εr) (q₁ q₂ : ℝ) {A B : V}
    (h : ‖B - A‖ = r) (h0 : 0 < r) :
    ‖silaC (1 / (4 * π * (εr * ε₀))) q₁ q₂ A B‖ = 1 / (4 * π * εr * ε₀) * (|q₁ * q₂| / r ^ 2) ∧
      q₂ * pot (1 / (4 * π * ε₀)) q₁ r = 1 / (4 * π * ε₀) * (q₁ * q₂ / r) := by
  have hB : B ≠ A := fun e => by rw [e, sub_self, norm_zero] at h; linarith
  refine ⟨by rw [norma_sile (k_poz (mul_pos hr hε)) q₁ q₂ hB, h, mul_assoc (4 * π)], by unfold pot; ring⟩

example := obrazca_1 (V := ℝ) (ε₀ := 1) (εr := 2) (r := 3) one_pos two_pos 1 (-1) (A := 0) (B := 3) (by norm_num) (by norm_num)

/-- pomozno -/
theorem sol_sila {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A B : V} (h : ‖B - A‖ = 2.82 * 10 ^ (-10 : ℤ)) :
    B ≠ A ∧ ‖silaC K0 e0 (-e0) A B‖ = 8.99 * 10 ^ 9 * (1.602 * 10 ^ (-19 : ℤ)) ^ 2 / (2.82 * 10 ^ (-10 : ℤ)) ^ 2 := by
  have hB : B ≠ A := fun e => by rw [e, sub_self, norm_zero] at h; norm_num at h
  refine ⟨hB, ?_⟩
  rw [norma_sile K0_poz _ _ hB, h, abs_mul, abs_neg, abs_of_pos e0_poz, K0, e0]; ring

/-- Primer 1, korak 1: sila med Na⁺ (+e₀) in Cl⁻ (−e₀) na razdalji 0,282 nm, kaže proti drugemu ionu.
trditev: UNI-ULFKKT-FIZ/elektrostatika#sol-1
besedilo: »$F = 8{,}99 \cdot 10^9 \cdot (1{,}602 \cdot 10^{-19})^2/(2{,}82 \cdot 10^{-10})^2\,\mathrm{N} \approx 2{,}90 \cdot 10^{-9}\,\mathrm{N}$; sila je privlačna, ker sta naboja raznoimenska.« -/
theorem sol_1 {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A B : V} (h : ‖B - A‖ = 2.82 * 10 ^ (-10 : ℤ)) :
    ‖silaC K0 e0 (-e0) A B‖ = 8.99 * 10 ^ 9 * (1.602 * 10 ^ (-19 : ℤ)) ^ 2 / (2.82 * 10 ^ (-10 : ℤ)) ^ 2 ∧
      |‖silaC K0 e0 (-e0) A B‖ - 2.90 * 10 ^ (-9 : ℤ)| < 0.005 * 10 ^ (-9 : ℤ) ∧
      ∃ a : ℝ, 0 < a ∧ silaC K0 e0 (-e0) A B = a • (A - B) := by
  obtain ⟨hB, e⟩ := sol_sila h
  refine ⟨e, ?_, (smer_sile K0_poz hB).2 (by have := e0_poz; nlinarith)⟩
  rw [e, abs_lt]; constructor <;> norm_num

example := sol_1 (V := ℝ) (A := 0) (B := 2.82 * 10 ^ (-10 : ℤ)) (by rw [sub_zero, Real.norm_of_nonneg (by positivity)])

/-- Primer 1, korak 2: v vodi (ε_r = 80) je konstanta K₀/80 in sila 80-krat manjša.
trditev: UNI-ULFKKT-FIZ/elektrostatika#sol-2
besedilo: »V vodi: $F_\mathrm{v} = F/80 \approx 3{,}6 \cdot 10^{-11}\,\mathrm{N}$, ker je v snovi z dielektričnostjo $\varepsilon$ sila $\varepsilon$-krat manjša.« -/
theorem sol_2 {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A B : V} (h : ‖B - A‖ = 2.82 * 10 ^ (-10 : ℤ)) :
    (∀ εr : ℝ, 0 < εr → ‖silaC (K0 / εr) e0 (-e0) A B‖ = ‖silaC K0 e0 (-e0) A B‖ / εr) ∧
      |‖silaC (K0 / 80) e0 (-e0) A B‖ - 3.6 * 10 ^ (-11 : ℤ)| < 0.05 * 10 ^ (-11 : ℤ) := by
  obtain ⟨hB, e⟩ := sol_sila h
  have key : ∀ εr : ℝ, 0 < εr → ‖silaC (K0 / εr) e0 (-e0) A B‖ = ‖silaC K0 e0 (-e0) A B‖ / εr := fun εr hr => by
    rw [norma_sile (div_pos K0_poz hr) _ _ hB, norma_sile K0_poz _ _ hB]; ring
  refine ⟨key, ?_⟩
  rw [key 80 (by norm_num), e, abs_lt]; constructor <;> norm_num

example := (sol_2 (V := ℝ) (A := 0) (B := 2.82 * 10 ^ (-10 : ℤ)) (by rw [sub_zero, Real.norm_of_nonneg (by positivity)])).1 2 two_pos

/-- Primer 1, korak 3: potencialna energija naboja −e₀ v potencialu naboja +e₀.
trditev: UNI-ULFKKT-FIZ/elektrostatika#sol-3
besedilo: »$W_p = -8{,}99 \cdot 10^9 \cdot (1{,}602 \cdot 10^{-19})^2/2{,}82 \cdot 10^{-10}\,\mathrm{J} \approx -8{,}18 \cdot 10^{-19}\,\mathrm{J}$.« -/
theorem sol_3 : -e0 * pot K0 e0 (2.82 * 10 ^ (-10 : ℤ)) = -(8.99 * 10 ^ 9) * (1.602 * 10 ^ (-19 : ℤ)) ^ 2 / (2.82 * 10 ^ (-10 : ℤ)) ∧
    |-e0 * pot K0 e0 (2.82 * 10 ^ (-10 : ℤ)) - -(8.18 * 10 ^ (-19 : ℤ))| < 0.005 * 10 ^ (-19 : ℤ) := by
  have e : -e0 * pot K0 e0 (2.82 * 10 ^ (-10 : ℤ)) = -(8.99 * 10 ^ 9) * (1.602 * 10 ^ (-19 : ℤ)) ^ 2 / (2.82 * 10 ^ (-10 : ℤ)) := by
    unfold e0 pot K0; ring
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num

/-- Primer 1, korak 4: v elektronvoltih (1 eV = 1,602·10⁻¹⁹ J), z zaokroženo in z nezaokroženo energijo.
trditev: UNI-ULFKKT-FIZ/elektrostatika#sol-4
besedilo: »V elektronvoltih: $W_p = -8{,}18 \cdot 10^{-19}/1{,}602 \cdot 10^{-19}\,\mathrm{eV} \approx -5{,}1\,\mathrm{eV}$.« -/
theorem sol_4 : |-(8.18 * 10 ^ (-19 : ℤ)) / (1.602 * 10 ^ (-19 : ℤ)) - (-5.1 : ℝ)| < 0.05 ∧
    |-e0 * pot K0 e0 (2.82 * 10 ^ (-10 : ℤ)) / (1.602 * 10 ^ (-19 : ℤ)) - -5.1| < 0.05 := by
  rw [sol_3.1, abs_lt, abs_lt]; norm_num

/-- Primer 1, odgovor (nN = 10⁻⁹ N).
trditev: UNI-ULFKKT-FIZ/elektrostatika#sol-odgovor
besedilo: »ion deluje na ion s privlačno silo približno $2{,}9\,\mathrm{nN}$, v vodi pa le okoli $0{,}036\,\mathrm{nN}$; potencialna energija para je okoli $-5{,}1\,\mathrm{eV}$.« -/
theorem sol_odgovor {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A B : V} (h : ‖B - A‖ = 2.82 * 10 ^ (-10 : ℤ)) :
    |‖silaC K0 e0 (-e0) A B‖ / 10 ^ (-9 : ℤ) - 2.9| < 0.05 ∧ (∃ a : ℝ, 0 < a ∧ silaC K0 e0 (-e0) A B = a • (A - B)) ∧
      |‖silaC (K0 / 80) e0 (-e0) A B‖ / 10 ^ (-9 : ℤ) - 0.036| < 0.0005 ∧
      |-e0 * pot K0 e0 (2.82 * 10 ^ (-10 : ℤ)) / (1.602 * 10 ^ (-19 : ℤ)) - -5.1| < 0.05 := by
  refine ⟨?_, (sol_1 h).2.2, ?_, sol_4.2⟩
  · rw [(sol_1 h).1, abs_lt]; constructor <;> norm_num
  · rw [(sol_2 h).1 80 (by norm_num), (sol_1 h).1, abs_lt]; constructor <;> norm_num

example := sol_odgovor (V := ℝ) (A := 0) (B := 2.82 * 10 ^ (-10 : ℤ)) (by rw [sub_zero, Real.norm_of_nonneg (by positivity)])

/-! ## Primer 2: dipol -/

/-- Lega naboja +4,0 nC. -/
noncomputable def A₁ : EuclideanSpace ℝ (Fin 2) := !₂[-0.030, 0]
/-- Lega naboja −4,0 nC. -/
noncomputable def A₂ : EuclideanSpace ℝ (Fin 2) := !₂[0.030, 0]
/-- Opazovana točka P. -/
noncomputable def P : EuclideanSpace ℝ (Fin 2) := !₂[0, 0.040]
/-- Naboj 4,0 nC. -/
noncomputable def q4 : ℝ := 4.0 * 10 ^ (-9 : ℤ)

/-- pomozno -/
theorem koren {x y : ℝ} (hy : 0 ≤ y) (h : x = y ^ 2) : √x = y := by rw [h, Real.sqrt_sq hy]
/-- pomozno -/
theorem P_A₁ : P - A₁ = !₂[0.030, 0.040] := by ext i; fin_cases i <;> simp [P, A₁]
/-- pomozno -/
theorem P_A₂ : P - A₂ = !₂[-0.030, 0.040] := by ext i; fin_cases i <;> simp [P, A₂]
/-- pomozno -/
theorem raz_1 : ‖P - A₁‖ = 0.050 := by
  rw [P_A₁, EuclideanSpace.norm_eq]; exact koren (by norm_num) (by simp [Fin.sum_univ_two]; norm_num)
/-- pomozno -/
theorem raz_2 : ‖P - A₂‖ = 0.050 := by
  rw [P_A₂, EuclideanSpace.norm_eq]; exact koren (by norm_num) (by simp [Fin.sum_univ_two]; norm_num)
/-- pomozno -/
theorem P_ne₁ : P ≠ A₁ := fun h => by have := raz_1; rw [h, sub_self, norm_zero] at this; norm_num at this
/-- pomozno -/
theorem P_ne₂ : P ≠ A₂ := fun h => by have := raz_2; rw [h, sub_self, norm_zero] at this; norm_num at this
/-- pomozno -/
theorem q4_poz : 0 < q4 := by unfold q4; positivity

/-- Primer 2, obrazci: velikost polja k-tega naboja, polje dveh nabojev iz seštevka sil in vsota potencialov Q_k/(4πε₀r_k).
trditev: UNI-ULFKKT-FIZ/elektrostatika#obrazci-2
besedilo: »$E_k = \dfrac{1}{4\pi\varepsilon_0}\dfrac{|Q_k|}{r_k^2}$, $\vec{E} = \vec{E}_1 + \vec{E}_2$, $\varphi = \dfrac{1}{4\pi\varepsilon_0}\sum_k\dfrac{Q_k}{r_k}$« -/
theorem obrazci_2 {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {n : ℕ} {ε₀ q : ℝ} (hε : 0 < ε₀) (hq : q ≠ 0) (Q : Fin n → ℝ)
    (A : Fin n → V) (R : V) (hA : ∀ i, R ≠ A i) (Q₁ Q₂ : ℝ) (B₁ B₂ : V) :
    (∀ i, ‖polje (1 / (4 * π * ε₀)) (Q i) (A i) R‖ = 1 / (4 * π * ε₀) * (|Q i| / ‖R - A i‖ ^ 2)) ∧
      q⁻¹ • (silaC (1 / (4 * π * ε₀)) Q₁ q B₁ R + silaC (1 / (4 * π * ε₀)) Q₂ q B₂ R) =
        polje (1 / (4 * π * ε₀)) Q₁ B₁ R + polje (1 / (4 * π * ε₀)) Q₂ B₂ R ∧
      ∑ i, pot (1 / (4 * π * ε₀)) (Q i) ‖R - A i‖ = 1 / (4 * π * ε₀) * ∑ i, Q i / ‖R - A i‖ := by
  refine ⟨fun i => norma_polja (k_poz hε) _ (hA i), ?_, by simp only [pot, Finset.mul_sum]⟩
  rw [sila_polje, sila_polje, ← smul_add, smul_smul, inv_mul_cancel₀ hq, one_smul]

example := obrazci_2 (V := ℝ) (n := 1) (ε₀ := 1) (q := 2) one_pos two_ne_zero (fun _ => 1) (fun _ => 0) 1 (fun _ => one_ne_zero) 1 2 0 3

/-- Primer 2, korak 1: razdalja od obeh nabojev do P.
trditev: UNI-ULFKKT-FIZ/elektrostatika#dipol-1
besedilo: »Razdalja od vsakega naboja do $P$: $r = \sqrt{0{,}030^2 + 0{,}040^2}\,\mathrm{m} = 0{,}050\,\mathrm{m}$ (Pitagorov izrek, ker vsak naboj, izhodišče in $P$ tvorijo pravokoten trikotnik).« -/
theorem dipol_1 : ‖P - A₁‖ = √(0.030 ^ 2 + 0.040 ^ 2) ∧ ‖P - A₂‖ = √(0.030 ^ 2 + 0.040 ^ 2) ∧ √(0.030 ^ 2 + 0.040 ^ 2) = 0.050 := by
  have : √(0.030 ^ 2 + 0.040 ^ 2) = 0.050 := koren (by norm_num) (by norm_num)
  exact ⟨by rw [raz_1, this], by rw [raz_2, this], this⟩

/-- pomozno -/
theorem jakost_12 : ‖polje K0 q4 A₁ P‖ = 14384 ∧ ‖polje K0 (-q4) A₂ P‖ = 14384 := by
  rw [norma_polja K0_poz _ P_ne₁, norma_polja K0_poz _ P_ne₂, raz_1, raz_2, abs_neg, abs_of_pos q4_poz, K0, q4]
  norm_num

/-- Primer 2, korak 2: enaki velikosti polj.
trditev: UNI-ULFKKT-FIZ/elektrostatika#dipol-2
besedilo: »Velikost vsakega polja: $E_1 = E_2 = 8{,}99 \cdot 10^9 \cdot 4{,}0 \cdot 10^{-9}/0{,}050^2\,\mathrm{V/m} \approx 1{,}44 \cdot 10^4\,\mathrm{V/m}$; velikosti sta enaki, ker sta naboja enako velika in enako oddaljena.« -/
theorem dipol_2 : ‖polje K0 q4 A₁ P‖ = ‖polje K0 (-q4) A₂ P‖ ∧
    ‖polje K0 q4 A₁ P‖ = 8.99 * 10 ^ 9 * (4.0 * 10 ^ (-9 : ℤ)) / 0.050 ^ 2 ∧ |‖polje K0 q4 A₁ P‖ - 1.44 * 10 ^ 4| < 0.005 * 10 ^ 4 := by
  rw [jakost_12.1, jakost_12.2, abs_lt]; norm_num

/-- Primer 2, korak 3: E₁ ima smer (0,6; 0,8) od Q₁ proti P, E₂ smer (0,6; −0,8) od P proti Q₂.
trditev: UNI-ULFKKT-FIZ/elektrostatika#dipol-3
besedilo: »Smeri: $\vec{E}_1$ kaže od $Q_1$ proti $P$, enotski vektor $(0{,}6;\,0{,}8)$. $\vec{E}_2$ kaže od $P$ proti $Q_2$, enotski vektor $(0{,}6;\,-0{,}8)$, ker polje kaže stran od pozitivnega in k negativnemu naboju.« -/
theorem dipol_3 : ‖P - A₁‖⁻¹ • (P - A₁) = !₂[0.6, 0.8] ∧ polje K0 q4 A₁ P = ‖polje K0 q4 A₁ P‖ • !₂[0.6, 0.8] ∧
    ‖A₂ - P‖⁻¹ • (A₂ - P) = !₂[0.6, -0.8] ∧ polje K0 (-q4) A₂ P = ‖polje K0 (-q4) A₂ P‖ • !₂[0.6, -0.8] := by
  have e1 : ‖P - A₁‖⁻¹ • (P - A₁) = !₂[0.6, 0.8] := by
    rw [raz_1, P_A₁]; ext i; fin_cases i <;> simp <;> norm_num
  have e2 : ‖A₂ - P‖⁻¹ • (A₂ - P) = !₂[0.6, -0.8] := by
    rw [norm_sub_rev, raz_2, ← neg_sub P A₂, P_A₂]; ext i; fin_cases i <;> simp <;> norm_num
  refine ⟨e1, ?_, e2, ?_⟩
  · rw [norma_polja K0_poz _ P_ne₁, polje, e1, abs_of_pos q4_poz]
  · rw [norma_polja K0_poz _ P_ne₂, ← e2, norm_sub_rev A₂ P, ← neg_sub P A₂, polje, abs_neg, abs_of_pos q4_poz, smul_neg, smul_neg, ← neg_smul]
    congr 1; ring

/-- pomozno -/
theorem dipol_vsota : polje K0 q4 A₁ P + polje K0 (-q4) A₂ P = !₂[17260.8, 0] := by
  rw [dipol_3.2.1, dipol_3.2.2.2, jakost_12.1, jakost_12.2]; ext i; fin_cases i
  · simp; norm_num
  · simp

/-- Primer 2, korak 4: skupno polje je E₁·(1,2; 0) ≈ (1,73·10⁴; 0).
trditev: UNI-ULFKKT-FIZ/elektrostatika#dipol-4
besedilo: »Vsota: $\vec{E} = 1{,}44 \cdot 10^4\,\mathrm{V/m} \cdot (1{,}2;\,0) \approx (1{,}73 \cdot 10^4\,\mathrm{V/m};\,0)$. Navpični komponenti se odštejeta.« -/
theorem dipol_4 : polje K0 q4 A₁ P + polje K0 (-q4) A₂ P = ‖polje K0 q4 A₁ P‖ • !₂[1.2, 0] ∧
    |(polje K0 q4 A₁ P + polje K0 (-q4) A₂ P) 0 - 1.73 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧ (polje K0 q4 A₁ P + polje K0 (-q4) A₂ P) 1 = 0 := by
  rw [dipol_vsota, jakost_12.1]
  refine ⟨by ext i; fin_cases i <;> simp; norm_num, ?_, by simp⟩
  simp only [abs_lt]; constructor <;> (simp; norm_num)

/-- Primer 2, korak 5: potencial v P.
trditev: UNI-ULFKKT-FIZ/elektrostatika#dipol-5
besedilo: »Potencial: $\varphi_P = 8{,}99 \cdot 10^9\,(4{,}0 \cdot 10^{-9} - 4{,}0 \cdot 10^{-9})/0{,}050\,\mathrm{V} = 0$; potencial je skalar, zato se prispevka nasprotnih predznakov odštejeta.« -/
theorem dipol_5 : pot K0 q4 ‖P - A₁‖ + pot K0 (-q4) ‖P - A₂‖ = 8.99 * 10 ^ 9 * (4.0 * 10 ^ (-9 : ℤ) - 4.0 * 10 ^ (-9 : ℤ)) / 0.050 ∧
    pot K0 q4 ‖P - A₁‖ + pot K0 (-q4) ‖P - A₂‖ = 0 := by
  rw [raz_1, raz_2]; unfold pot K0 q4; norm_num

/-- pomozno -/
theorem dipol_norma : ‖polje K0 q4 A₁ P + polje K0 (-q4) A₂ P‖ = 17260.8 := by
  rw [dipol_vsota, EuclideanSpace.norm_eq]; exact koren (by norm_num) (by simp [Fin.sum_univ_two])

/-- Primer 2, odgovor: velikost, smer A₂ − A₁ (od pozitivnega proti negativnemu naboju), potencial 0 in neničelno polje.
trditev: UNI-ULFKKT-FIZ/elektrostatika#dipol-odgovor
besedilo: »polje v točki $P$ ima velikost približno $1{,}7 \cdot 10^4\,\mathrm{V/m}$ in kaže vzporedno z zveznico nabojev, od pozitivnega proti negativnemu; potencial v $P$ je nič. Ničeln potencial ne pomeni ničelnega polja.« -/
theorem dipol_odgovor : |‖polje K0 q4 A₁ P + polje K0 (-q4) A₂ P‖ - 1.7 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧
    (∃ a : ℝ, 0 < a ∧ polje K0 q4 A₁ P + polje K0 (-q4) A₂ P = a • (A₂ - A₁)) ∧ pot K0 q4 ‖P - A₁‖ + pot K0 (-q4) ‖P - A₂‖ = 0 ∧
      polje K0 q4 A₁ P + polje K0 (-q4) A₂ P ≠ 0 := by
  refine ⟨by rw [dipol_norma, abs_lt]; norm_num, ⟨287680, by norm_num, ?_⟩, dipol_5.2, fun h => ?_⟩
  · rw [dipol_vsota]; ext i; fin_cases i <;> simp [A₁, A₂]; norm_num
  · have := dipol_norma; rw [h, norm_zero] at this; norm_num at this

/-! ## Primer 3: kondenzator s plastjo dielektrika -/

/-- pomozno -/
theorem eps0_poz : 0 < eps0 := by unfold eps0; positivity

/-- pomozno -/
theorem k3_je : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) (eps0 * 0.020 / (1.0 * 10 ^ (-3 : ℤ)) * 100) (kondE eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) 100) 100
    (eps0 * 0.020 / (1.0 * 10 ^ (-3 : ℤ))) := kond_je eps0_poz (by norm_num) (by norm_num) 100

/-- Primer 3, obrazci: ploščati kondenzator (E je polje med ploščama), dve zaporedni kapaciteti in energija polnjenja.
trditev: UNI-ULFKKT-FIZ/elektrostatika#obrazci-3
besedilo: »$C = \dfrac{\varepsilon\varepsilon_0S}{d}$, $Q = CU$, $E = U/d$, zaporedno $C' = \dfrac{C_\mathrm{z}C_\mathrm{d}}{C_\mathrm{z} + C_\mathrm{d}}$, $W = \tfrac{1}{2}CU^2 = \dfrac{Q^2}{2C}$« -/
theorem obrazci_3 {εr ε₀ S d Q U C : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) {Cz Cd Uz Ud Q' U' C' : ℝ} (h' : ZapC (![Cz, Cd]) (![Uz, Ud]) Q' U' C') (hQ : Q' ≠ 0) (hs : Cz + Cd ≠ 0) :
    C = εr * ε₀ * S / d ∧ Q = C * U ∧ (∀ x ∈ Set.Ioo 0 d, E x = U / d) ∧ C' = Cz * Cd / (Cz + Cd) ∧
      ∫ q in (0 : ℝ)..Q, q / C = 1 / 2 * C * U ^ 2 ∧ 1 / 2 * C * U ^ 2 = Q ^ 2 / (2 * C) := by
  have c := kond_C h (mul_pos hr hε) hS hd hU
  have w := energija (C := C) (by rw [c]; positivity) h.kapaciteta rfl
  refine ⟨c, h.kapaciteta, fun x hx => ?_, ?_, w.2.1, by rw [← w.2.1, w.2.2]⟩
  · rw [(kond_polje h hd x).1 hx.1 hx.2, kond_U h hd]; field_simp
  · have a := vsota_r h'.vsak h'.vsota h'.skupaj hQ
    have z : Cz ≠ 0 := fun h0 => hQ (by have := h'.vsak 0; simpa [h0] using this)
    have dd : Cd ≠ 0 := fun h0 => hQ (by have := h'.vsak 1; simpa [h0] using this)
    have hc : C' ≠ 0 := fun h0 => hQ (by rw [h'.skupaj, h0, zero_mul])
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at a
    field_simp at a ⊢; linarith

example := (obrazci_3 two_pos one_pos one_pos one_pos one_ne_zero kz2 zapC_je (by norm_num) (by norm_num)).2.2.1 (1 / 2) (by norm_num)

/-- Primer 3, korak 1: kapaciteta z zrakom (ε_r = 1), 1 pF = 10⁻¹² F.
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-1
besedilo: »$C = 8{,}85 \cdot 10^{-12} \cdot 0{,}020/1{,}0 \cdot 10^{-3}\,\mathrm{F} \approx 1{,}77 \cdot 10^{-10}\,\mathrm{F} = 177\,\mathrm{pF}$; faktor $\varepsilon$ je $1{,}0$, ker je vmes zrak.« -/
theorem plast_1 {Q C : ℝ} {E : ℝ → ℝ} (h : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) Q E 100 C) :
    C = 8.85 * 10 ^ (-12 : ℤ) * 0.020 / (1.0 * 10 ^ (-3 : ℤ)) ∧ C = 1.77 * 10 ^ (-10 : ℤ) ∧ C = 177 * 10 ^ (-12 : ℤ) := by
  have := kond_C h eps0_poz (by norm_num) (by norm_num) (by norm_num)
  rw [this, eps0]; norm_num

example := plast_1 k3_je

/-- Primer 3, korak 2: naboj.
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-2
besedilo: »$Q = 1{,}77 \cdot 10^{-10}\,\mathrm{F} \cdot 100\,\mathrm{V} \approx 1{,}77 \cdot 10^{-8}\,\mathrm{C}$.« -/
theorem plast_2 {Q C : ℝ} {E : ℝ → ℝ} (h : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) Q E 100 C) :
    Q = 1.77 * 10 ^ (-10 : ℤ) * 100 ∧ Q = 1.77 * 10 ^ (-8 : ℤ) := by
  rw [h.kapaciteta, (plast_1 h).2.1]; norm_num

example := plast_2 k3_je

/-- Primer 3, korak 3: polje med ploščama.
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-3
besedilo: »$E = 100\,\mathrm{V}/1{,}0 \cdot 10^{-3}\,\mathrm{m} = 1{,}0 \cdot 10^5\,\mathrm{V/m}$, ker je polje med ploščama homogeno.« -/
theorem plast_3 {Q C : ℝ} {E : ℝ → ℝ} (h : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) Q E 100 C) :
    ∀ x ∈ Set.Ioo 0 (1.0 * 10 ^ (-3 : ℤ)), E x = 100 / (1.0 * 10 ^ (-3 : ℤ)) ∧ E x = 1.0 * 10 ^ 5 := by
  intro x hx
  rw [(kond_polje h (by norm_num) x).1 hx.1 hx.2, (plast_2 h).2, eps0]; norm_num

example := plast_3 k3_je (0.5 * 10 ^ (-3 : ℤ)) (by norm_num)

/-- Primer 3, korak 4: energija (delo pri polnjenju).
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-4
besedilo: »$W = \tfrac{1}{2} \cdot 1{,}77 \cdot 10^{-10}\,\mathrm{F} \cdot (100\,\mathrm{V})^2 \approx 8{,}85 \cdot 10^{-7}\,\mathrm{J}$.« -/
theorem plast_4 {Q C : ℝ} {E : ℝ → ℝ} (h : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) Q E 100 C) :
    ∫ q in (0 : ℝ)..Q, q / C = 1 / 2 * (1.77 * 10 ^ (-10 : ℤ)) * 100 ^ 2 ∧ ∫ q in (0 : ℝ)..Q, q / C = 8.85 * 10 ^ (-7 : ℤ) := by
  have c := (plast_1 h).2.1
  rw [(energija (C := C) (by rw [c]; norm_num) h.kapaciteta rfl).2.1, c]; norm_num

example := plast_4 k3_je

/-- Naboj Q na ploščah, plast zraka in plast dielektrika (vsaka 0,50 mm) kot zaporedna kondenzatorja z istim nabojem. -/
structure Plasti (Q Uz Ud Cz Cd U' C' : ℝ) (Ez Ed : ℝ → ℝ) : Prop where
  zrak : Kond eps0 0.020 (0.50 * 10 ^ (-3 : ℤ)) Q Ez Uz Cz
  diel : Kond (4.0 * eps0) 0.020 (0.50 * 10 ^ (-3 : ℤ)) Q Ed Ud Cd
  naboj : Q = 1.77 * 10 ^ (-8 : ℤ)
  vsota : U' = Uz + Ud
  skupaj : Q = C' * U'

/-- pomozno -/
theorem plasti_je : Plasti (1.77 * 10 ^ (-8 : ℤ)) 50 12.5 (354 * 10 ^ (-12 : ℤ)) (1416 * 10 ^ (-12 : ℤ)) 62.5 (2.832 * 10 ^ (-10 : ℤ))
    (kondE eps0 0.020 (0.50 * 10 ^ (-3 : ℤ)) 50) (kondE (4.0 * eps0) 0.020 (0.50 * 10 ^ (-3 : ℤ)) 12.5) where
  zrak := by
    have := kond_je (d := 0.50 * 10 ^ (-3 : ℤ)) (S := 0.020) eps0_poz (by norm_num) (by norm_num) 50
    rwa [show eps0 * 0.020 / (0.50 * 10 ^ (-3 : ℤ)) = 354 * 10 ^ (-12 : ℤ) by norm_num [eps0],
      show (354 * 10 ^ (-12 : ℤ) * 50 : ℝ) = 1.77 * 10 ^ (-8 : ℤ) by norm_num] at this
  diel := by
    have := kond_je (ε := 4.0 * eps0) (d := 0.50 * 10 ^ (-3 : ℤ)) (S := 0.020) (by have := eps0_poz; positivity) (by norm_num) (by norm_num) 12.5
    rwa [show 4.0 * eps0 * 0.020 / (0.50 * 10 ^ (-3 : ℤ)) = 1416 * 10 ^ (-12 : ℤ) by norm_num [eps0],
      show (1416 * 10 ^ (-12 : ℤ) * 12.5 : ℝ) = 1.77 * 10 ^ (-8 : ℤ) by norm_num] at this
  naboj := rfl
  vsota := by norm_num
  skupaj := by norm_num

/-- Napetosti, kapacitete in polji plasti.
pomozno -/
theorem plasti_vse {Q Uz Ud Cz Cd U' C' : ℝ} {Ez Ed : ℝ → ℝ} (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    Uz = 50 ∧ Ud = 12.5 ∧ Cz = 354 * 10 ^ (-12 : ℤ) ∧ Cd = 1416 * 10 ^ (-12 : ℤ) ∧ U' = 62.5 ∧ C' = 2.832 * 10 ^ (-10 : ℤ) ∧
      ∀ x ∈ Set.Ioo 0 (0.50 * 10 ^ (-3 : ℤ)), Ez x = 1.0 * 10 ^ 5 ∧ Ed x = 2.5 * 10 ^ 4 := by
  have z : Uz = 50 := by rw [kond_U h.zrak (by norm_num), h.naboj, eps0]; norm_num
  have d : Ud = 12.5 := by rw [kond_U h.diel (by norm_num), h.naboj, eps0]; norm_num
  have u : U' = 62.5 := by rw [h.vsota, z, d]; norm_num
  refine ⟨z, d, ?_, ?_, u, ?_, fun x hx => ⟨?_, ?_⟩⟩
  · rw [kond_C h.zrak eps0_poz (by norm_num) (by norm_num) (by rw [z]; norm_num), eps0]; norm_num
  · rw [kond_C h.diel (by have := eps0_poz; positivity) (by norm_num) (by norm_num) (by rw [d]; norm_num), eps0]; norm_num
  · have := h.skupaj; rw [h.naboj, u] at this; norm_num at this ⊢; linarith
  · rw [(kond_polje h.zrak (by norm_num) x).1 hx.1 hx.2, h.naboj, eps0]; norm_num
  · rw [(kond_polje h.diel (by norm_num) x).1 hx.1 hx.2, h.naboj, eps0]; norm_num

/-- Primer 3, korak 5: kapaciteti plasti, ki sta zaporedno vezani (isti naboj, vsota napetosti).
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-5
besedilo: »Po vstavitvi sta plast zraka in plast dielektrika dva zaporedno vezana kondenzatorja, ker je meja med plastema ekvipotencialna ploskev in imata obe plasti isti $\sigma$: $C_\mathrm{z} = 8{,}85 \cdot 10^{-12} \cdot 0{,}020/0{,}50 \cdot 10^{-3}\,\mathrm{F} = 354\,\mathrm{pF}$, $C_\mathrm{d} = 4{,}0 \cdot 354\,\mathrm{pF} = 1416\,\mathrm{pF}$« -/
theorem plast_5 {Q Uz Ud Cz Cd U' C' : ℝ} {Ez Ed : ℝ → ℝ} (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    ZapC (![Cz, Cd]) (![Uz, Ud]) Q U' C' ∧ Cz = 8.85 * 10 ^ (-12 : ℤ) * 0.020 / (0.50 * 10 ^ (-3 : ℤ)) ∧ Cz = 354 * 10 ^ (-12 : ℤ) ∧
      Cd = 4.0 * (354 * 10 ^ (-12 : ℤ)) ∧ Cd = 1416 * 10 ^ (-12 : ℤ) := by
  have a := plasti_vse h
  refine ⟨⟨?_, by simp [Fin.sum_univ_two, h.vsota], h.skupaj⟩, by rw [a.2.2.1]; norm_num, a.2.2.1, by rw [a.2.2.2.1]; norm_num, a.2.2.2.1⟩
  rw [Fin.forall_fin_two]; exact ⟨h.zrak.kapaciteta, h.diel.kapaciteta⟩

example := plast_5 plasti_je

/-- Primer 3, korak 6: nadomestna kapaciteta (točno 283,2 pF).
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-6
besedilo: »$C' = 354 \cdot 1416/(354 + 1416)\,\mathrm{pF} \approx 283\,\mathrm{pF}$.« -/
theorem plast_6 {Q Uz Ud Cz Cd U' C' : ℝ} {Ez Ed : ℝ → ℝ} (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    C' = 354 * 1416 / (354 + 1416) * 10 ^ (-12 : ℤ) ∧ C' = Cz * Cd / (Cz + Cd) ∧ |C' / 10 ^ (-12 : ℤ) - 283| < 0.5 := by
  have a := plasti_vse h
  rw [a.2.2.1, a.2.2.2.1, a.2.2.2.2.2.1, abs_lt]; norm_num

example := plast_6 plasti_je

/-- Primer 3, korak 7: napetost pri nespremenjenem naboju.
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-7
besedilo: »Naboj odklopljenega kondenzatorja je stalen: $U' = Q/C' = 1{,}77 \cdot 10^{-8}/2{,}832 \cdot 10^{-10}\,\mathrm{V} \approx 62{,}5\,\mathrm{V}$.« -/
theorem plast_7 {Q Uz Ud Cz Cd U' C' : ℝ} {Ez Ed : ℝ → ℝ} (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    U' = Q / C' ∧ U' = 1.77 * 10 ^ (-8 : ℤ) / (2.832 * 10 ^ (-10 : ℤ)) ∧ U' = 62.5 := by
  have a := plasti_vse h
  rw [h.naboj, a.2.2.2.2.1, a.2.2.2.2.2.1]; norm_num

example := plast_7 plasti_je

/-- Primer 3, korak 8: polji v plasteh in preizkus z napetostjo.
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-8
besedilo: »Polji: $E_\mathrm{z} = \sigma/\varepsilon_0 = 1{,}77 \cdot 10^{-8}/(8{,}85 \cdot 10^{-12} \cdot 0{,}020)\,\mathrm{V/m} = 1{,}0 \cdot 10^5\,\mathrm{V/m}$ (kot prej, ker se $\sigma$ ni spremenila), $E_\mathrm{d} = E_\mathrm{z}/4{,}0 = 2{,}5 \cdot 10^4\,\mathrm{V/m}$. Preizkus: $E_\mathrm{z}d_\mathrm{z} + E_\mathrm{d}d_\mathrm{d} = 50\,\mathrm{V} + 12{,}5\,\mathrm{V} = 62{,}5\,\mathrm{V}$ ✓.« -/
theorem plast_8 {Q Uz Ud Cz Cd U' C' : ℝ} {Ez Ed : ℝ → ℝ} (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    ∀ x ∈ Set.Ioo 0 (0.50 * 10 ^ (-3 : ℤ)), Ez x = Q / 0.020 / eps0 ∧ Ez x = 1.77 * 10 ^ (-8 : ℤ) / (8.85 * 10 ^ (-12 : ℤ) * 0.020) ∧
      Ez x = 1.0 * 10 ^ 5 ∧ Ed x = Ez x / 4.0 ∧ Ed x = 2.5 * 10 ^ 4 ∧
      Ez x * (0.50 * 10 ^ (-3 : ℤ)) = 50 ∧ Ed x * (0.50 * 10 ^ (-3 : ℤ)) = 12.5 ∧ (50 + 12.5 : ℝ) = 62.5 ∧ U' = 62.5 := by
  intro x hx
  have a := plasti_vse h
  rw [(a.2.2.2.2.2.2 x hx).1, (a.2.2.2.2.2.2 x hx).2, h.naboj, a.2.2.2.2.1, eps0]; norm_num

example := plast_8 plasti_je (0.25 * 10 ^ (-3 : ℤ)) (by norm_num)

/-- pomozno -/
theorem plast_W {Q Uz Ud Cz Cd U' C' : ℝ} {Ez Ed : ℝ → ℝ} (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    ∫ q in (0 : ℝ)..Q, q / C' = 1 / 2 * Q * U' ∧ ∫ q in (0 : ℝ)..Q, q / C' = 5.53125 * 10 ^ (-7 : ℤ) := by
  have a := plasti_vse h
  have e := (energija (C := C') (by rw [a.2.2.2.2.2.1]; norm_num) h.skupaj rfl).1
  exact ⟨e, by rw [e, h.naboj, a.2.2.2.2.1]; norm_num⟩

/-- Primer 3, korak 9: energija po vstavitvi.
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-9
besedilo: »Energija: $W' = \tfrac{1}{2}QU' = 0{,}5 \cdot 1{,}77 \cdot 10^{-8} \cdot 62{,}5\,\mathrm{J} \approx 5{,}53 \cdot 10^{-7}\,\mathrm{J}$; obliko s $Q$ izberemo, ker je naboj stalen.« -/
theorem plast_9 {Q Uz Ud Cz Cd U' C' : ℝ} {Ez Ed : ℝ → ℝ} (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    ∫ q in (0 : ℝ)..Q, q / C' = 1 / 2 * Q * U' ∧ ∫ q in (0 : ℝ)..Q, q / C' = 0.5 * (1.77 * 10 ^ (-8 : ℤ)) * 62.5 ∧
      |(∫ q in (0 : ℝ)..Q, q / C') - 5.53 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) := by
  have a := plast_W h
  refine ⟨a.1, by rw [a.2]; norm_num, ?_⟩
  rw [a.2, abs_lt]; constructor <;> norm_num

example := plast_9 plasti_je

/-- Primer 3, korak 10: delo polja je zmanjšanje energije.
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-10
besedilo: »Delo polja: $A = W - W' = 8{,}85 \cdot 10^{-7} - 5{,}53 \cdot 10^{-7}\,\mathrm{J} \approx 3{,}3 \cdot 10^{-7}\,\mathrm{J}$; energija se zmanjša« -/
theorem plast_10 {Q C Uz Ud Cz Cd U' C' : ℝ} {E Ez Ed : ℝ → ℝ} (h₀ : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) Q E 100 C)
    (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    |(∫ q in (0 : ℝ)..Q, q / C) - (∫ q in (0 : ℝ)..Q, q / C') - 3.3 * 10 ^ (-7 : ℤ)| < 0.05 * 10 ^ (-7 : ℤ) ∧
      |(8.85 * 10 ^ (-7 : ℤ) - 5.53 * 10 ^ (-7 : ℤ) : ℝ) - 3.3 * 10 ^ (-7 : ℤ)| < 0.05 * 10 ^ (-7 : ℤ) ∧
      ∫ q in (0 : ℝ)..Q, q / C' < ∫ q in (0 : ℝ)..Q, q / C := by
  rw [(plast_4 h₀).2, (plast_W h).2, abs_lt, abs_lt]; norm_num

/-- pomozno -/
theorem k3_je' : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) (1.77 * 10 ^ (-8 : ℤ)) (kondE eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) 100) 100
    (eps0 * 0.020 / (1.0 * 10 ^ (-3 : ℤ))) := by
  have := k3_je
  rwa [show eps0 * 0.020 / (1.0 * 10 ^ (-3 : ℤ)) * 100 = 1.77 * 10 ^ (-8 : ℤ) by norm_num [eps0]] at this

example := plast_10 k3_je' plasti_je

/-- Primer 3, odgovor (µJ = 10⁻⁶ J, nC = 10⁻⁹ C) in primer, ko dielektrik zapolni ves prostor (isti naboj).
trditev: UNI-ULFKKT-FIZ/elektrostatika#plast-odgovor
besedilo: »pred vstavitvijo je kapaciteta $177\,\mathrm{pF}$, naboj $17{,}7\,\mathrm{nC}$, poljska jakost $1{,}0 \cdot 10^5\,\mathrm{V/m}$, energija $0{,}89\,\mu\mathrm{J}$. Po vstavitvi je kapaciteta $283\,\mathrm{pF}$, napetost $62{,}5\,\mathrm{V}$, polje v zraku $1{,}0 \cdot 10^5\,\mathrm{V/m}$ in v dielektriku $2{,}5 \cdot 10^4\,\mathrm{V/m}$, energija $0{,}55\,\mu\mathrm{J}$; polje je opravilo okoli $0{,}33\,\mu\mathrm{J}$ dela. Če bi dielektrik zapolnil ves prostor, bi napetost padla na $25\,\mathrm{V}$.« -/
theorem plast_odgovor {Q C Uz Ud Cz Cd U' C' : ℝ} {E Ez Ed : ℝ → ℝ} (h₀ : Kond eps0 0.020 (1.0 * 10 ^ (-3 : ℤ)) Q E 100 C)
    (h : Plasti Q Uz Ud Cz Cd U' C' Ez Ed) :
    (C = 177 * 10 ^ (-12 : ℤ) ∧ Q = 17.7 * 10 ^ (-9 : ℤ) ∧ E (0.5 * 10 ^ (-3 : ℤ)) = 1.0 * 10 ^ 5 ∧
      |(∫ q in (0 : ℝ)..Q, q / C) / 10 ^ (-6 : ℤ) - 0.89| ≤ 0.005) ∧
    (|C' / 10 ^ (-12 : ℤ) - 283| < 0.5 ∧ U' = 62.5 ∧ Ez (0.25 * 10 ^ (-3 : ℤ)) = 1.0 * 10 ^ 5 ∧ Ed (0.25 * 10 ^ (-3 : ℤ)) = 2.5 * 10 ^ 4 ∧
      |(∫ q in (0 : ℝ)..Q, q / C') / 10 ^ (-6 : ℤ) - 0.55| < 0.005) ∧
    |((∫ q in (0 : ℝ)..Q, q / C) - ∫ q in (0 : ℝ)..Q, q / C') / 10 ^ (-6 : ℤ) - 0.33| < 0.005 ∧
    ∀ E'' U'' C'', Kond (4.0 * eps0) 0.020 (1.0 * 10 ^ (-3 : ℤ)) Q E'' U'' C'' → U'' = 25 := by
  have a := plasti_vse h
  have b := a.2.2.2.2.2.2 (0.25 * 10 ^ (-3 : ℤ)) (by norm_num)
  refine ⟨⟨(plast_1 h₀).2.2, by rw [h.naboj]; norm_num, (plast_3 h₀ _ (by norm_num)).2, ?_⟩,
    ⟨(plast_6 h).2.2, a.2.2.2.2.1, b.1, b.2, ?_⟩, ?_, fun E'' U'' C'' h'' => ?_⟩
  · rw [(plast_4 h₀).2, abs_le]; norm_num
  · rw [(plast_W h).2, abs_lt]; norm_num
  · rw [(plast_4 h₀).2, (plast_W h).2, abs_lt]; norm_num
  · rw [kond_U h'' (by norm_num), h.naboj, eps0]; norm_num

/-- pomozno -/
theorem k3_diel : Kond (4.0 * eps0) 0.020 (1.0 * 10 ^ (-3 : ℤ)) (1.77 * 10 ^ (-8 : ℤ)) (kondE (4.0 * eps0) 0.020 (1.0 * 10 ^ (-3 : ℤ)) 25) 25
    (4.0 * eps0 * 0.020 / (1.0 * 10 ^ (-3 : ℤ))) := by
  have := kond_je (ε := 4.0 * eps0) (S := 0.020) (d := 1.0 * 10 ^ (-3 : ℤ)) (by have := eps0_poz; positivity) (by norm_num) (by norm_num) 25
  rwa [show 4.0 * eps0 * 0.020 / (1.0 * 10 ^ (-3 : ℤ)) * 25 = 1.77 * 10 ^ (-8 : ℤ) by norm_num [eps0]] at this

example := (plast_odgovor k3_je' plasti_je).2.2.2 _ _ _ k3_diel

/-! ## Primer 4: membrana -/

/-- Primer 4, obrazci: naboj dela membrane s površino S in število ionov (Q = N·e₀).
trditev: UNI-ULFKKT-FIZ/elektrostatika#obrazci-4
besedilo: »$Q = CU$, za del membrane $C = C_sS$; $N = Q/e_0$« -/
theorem obrazci_4 {Q C Cs S U N : ℝ} (hQ : Q = C * U) (hC : Cs = C / S) (hS : S ≠ 0) (hN : Q = N * e0) :
    C = Cs * S ∧ Q = Cs * S * U ∧ N = Q / e0 := by
  have c : C = Cs * S := by rw [hC]; field_simp
  exact ⟨c, by rw [hQ, c], by rw [hN, mul_div_cancel_right₀ _ e0_poz.ne']⟩

example := obrazci_4 (Q := 6 * e0) (C := 2 * e0) (Cs := e0) (S := 2) (U := 3) (N := 6) (by ring) (by ring) two_ne_zero rfl

/-- Primer 4, korak 1: 1 µF = 10⁻⁶ F, 1 cm = 10⁻² m.
trditev: UNI-ULFKKT-FIZ/elektrostatika#membrana-1
besedilo: »Pretvorba v enote SI: $C_s = 1{,}0 \cdot 10^{-6}\,\mathrm{F}/10^{-4}\,\mathrm{m^2} = 1{,}0 \cdot 10^{-2}\,\mathrm{F/m^2}$, ker je $1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$.« -/
theorem membrana_1 : (1.0 * 10 ^ (-6 : ℤ) / (10 ^ (-2 : ℤ)) ^ 2 : ℝ) = 1.0 * 10 ^ (-6 : ℤ) / 10 ^ (-4 : ℤ) ∧
    (1.0 * 10 ^ (-6 : ℤ) / 10 ^ (-4 : ℤ) : ℝ) = 1.0 * 10 ^ (-2 : ℤ) ∧ ((10 ^ (-2 : ℤ)) ^ 2 : ℝ) = 10 ^ (-4 : ℤ) := by norm_num

/-- Primer 4, korak 2: za vsak kos membrane s površino S ≠ 0 je Q/S = C_s·U.
trditev: UNI-ULFKKT-FIZ/elektrostatika#membrana-2
besedilo: »Naboj na enoto površine: $\sigma = C_sU = 1{,}0 \cdot 10^{-2} \cdot 0{,}070\,\mathrm{C/m^2} = 7{,}0 \cdot 10^{-4}\,\mathrm{C/m^2}$, ker zveza $Q = CU$ velja za vsak kos membrane posebej.« -/
theorem membrana_2 {Q S σ : ℝ} (hS : S ≠ 0) (hQ : Q = 1.0 * 10 ^ (-2 : ℤ) * S * 0.070) (hσ : σ = Q / S) :
    σ = 1.0 * 10 ^ (-2 : ℤ) * 0.070 ∧ σ = 7.0 * 10 ^ (-4 : ℤ) := by
  have e : σ = 1.0 * 10 ^ (-2 : ℤ) * 0.070 := by rw [hσ, hQ, mul_right_comm, mul_div_cancel_right₀ _ hS]
  exact ⟨e, by rw [e]; norm_num⟩

example := membrana_2 (Q := 1.0 * 10 ^ (-2 : ℤ) * 2 * 0.070) (S := 2) two_ne_zero rfl rfl

/-- Primer 4, odgovor: naboj na 1 µm² = 10⁻¹² m² in število ionov.
trditev: UNI-ULFKKT-FIZ/elektrostatika#membrana-3
besedilo: »$Q = \sigma S = 7{,}0 \cdot 10^{-4} \cdot 1{,}0 \cdot 10^{-12}\,\mathrm{C} = 7{,}0 \cdot 10^{-16}\,\mathrm{C}$, torej $N = Q/e_0 = 7{,}0 \cdot 10^{-16}/1{,}602 \cdot 10^{-19} \approx 4{,}4 \cdot 10^3$ ionov.« -/
theorem membrana_3 {Q N : ℝ} (hQ : Q = 1.0 * 10 ^ (-2 : ℤ) * (1.0 * (10 ^ (-6 : ℤ)) ^ 2) * 0.070) (hN : Q = N * e0) :
    Q = 7.0 * 10 ^ (-4 : ℤ) * (1.0 * 10 ^ (-12 : ℤ)) ∧ Q = 7.0 * 10 ^ (-16 : ℤ) ∧ N = Q / e0 ∧
      N = 7.0 * 10 ^ (-16 : ℤ) / (1.602 * 10 ^ (-19 : ℤ)) ∧ |N - 4.4 * 10 ^ 3| < 0.05 * 10 ^ 3 := by
  have n : N = Q / e0 := by rw [hN, mul_div_cancel_right₀ _ e0_poz.ne']
  have q : Q = 7.0 * 10 ^ (-16 : ℤ) := by rw [hQ]; norm_num
  refine ⟨by rw [q]; norm_num, q, n, by rw [n, q, e0], ?_⟩
  rw [n, q, e0, abs_lt]; constructor <;> norm_num

example := membrana_3 (Q := 1.0 * 10 ^ (-2 : ℤ) * (1.0 * (10 ^ (-6 : ℤ)) ^ 2) * 0.070)
  (N := 1.0 * 10 ^ (-2 : ℤ) * (1.0 * (10 ^ (-6 : ℤ)) ^ 2) * 0.070 / e0) rfl (div_mul_cancel₀ _ e0_poz.ne').symm

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: vsota velikosti obeh polj iz Primera 2 je ≈ 2,9·10⁴, velikost vektorske vsote pa ≈ 1,7·10⁴ V/m.
trditev: UNI-ULFKKT-FIZ/elektrostatika#vsota-velikosti
besedilo: »V Primeru 2 bi seštevanje velikosti dalo $2{,}9 \cdot 10^4\,\mathrm{V/m}$ namesto $1{,}7 \cdot 10^4\,\mathrm{V/m}$.« -/
theorem vsota_velikosti : |‖polje K0 q4 A₁ P‖ + ‖polje K0 (-q4) A₂ P‖ - 2.9 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧
    |‖polje K0 q4 A₁ P + polje K0 (-q4) A₂ P‖ - 1.7 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧
      ‖polje K0 q4 A₁ P + polje K0 (-q4) A₂ P‖ ≠ ‖polje K0 q4 A₁ P‖ + ‖polje K0 (-q4) A₂ P‖ := by
  rw [dipol_norma, jakost_12.1, jakost_12.2, abs_lt, abs_lt]; norm_num

/-- Pogosta napaka: v P iz Primera 2 je potencial 0, polje pa ne; sredi med enakima nabojema Q ≠ 0 je polje 0, potencial pa ne.
trditev: UNI-ULFKKT-FIZ/elektrostatika#nicelni-potencial
besedilo: »Ničeln potencial ne pomeni, da je polje nič, in obratno.« -/
theorem nicelni_potencial : (pot K0 q4 ‖P - A₁‖ + pot K0 (-q4) ‖P - A₂‖ = 0 ∧ polje K0 q4 A₁ P + polje K0 (-q4) A₂ P ≠ 0) ∧
    ∀ {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (k Q : ℝ) (A : V), 0 < k → Q ≠ 0 → A ≠ 0 →
      polje k Q A 0 + polje k Q (-A) 0 = 0 ∧ pot k Q ‖0 - A‖ + pot k Q ‖0 - -A‖ ≠ 0 := by
  refine ⟨⟨dipol_5.2, dipol_odgovor.2.2.2⟩, fun k Q A hk hQ hA => ⟨?_, ?_⟩⟩
  · simp [polje]
  · have := norm_ne_zero_iff.2 hA
    simp only [pot, zero_sub, norm_neg, neg_neg]
    rw [← two_mul]
    exact mul_ne_zero two_ne_zero (mul_ne_zero hk.ne' (div_ne_zero hQ this))

example := nicelni_potencial.2 (V := ℝ) 1 1 1 one_pos one_ne_zero one_ne_zero

/-- Pogosta napaka: pri c-krat večji razdalji sta sila in polje c²-krat, potencial in potencialna energija pa c-krat manjša.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kvadrat-razdalje
besedilo: »Sila in polje točkastega naboja padata z $1/r^2$, potencial in potencialna energija pa z $1/r$.« -/
theorem kvadrat_razdalje {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k c : ℝ} (hc : 0 < c) (q₁ q₂ : ℝ) {A B B' : V}
    (h : ‖B' - A‖ = c * ‖B - A‖) (hB : B ≠ A) :
    ‖silaC k q₁ q₂ A B'‖ = ‖silaC k q₁ q₂ A B‖ / c ^ 2 ∧ ‖polje k q₁ A B'‖ = ‖polje k q₁ A B‖ / c ^ 2 ∧
      pot k q₁ ‖B' - A‖ = pot k q₁ ‖B - A‖ / c ∧ q₂ * pot k q₁ ‖B' - A‖ = q₂ * pot k q₁ ‖B - A‖ / c := by
  have e : pot k q₁ ‖B' - A‖ = pot k q₁ ‖B - A‖ / c := by unfold pot; rw [h, mul_comm c, ← div_div, mul_div_assoc]
  refine ⟨(tabela_razdalja (G := 1) hc 1 1 q₁ q₂ h hB).2, ?_, e, by rw [e, mul_div_assoc]⟩
  have := (tabela_razdalja (G := 1) (k := k) hc 1 1 q₁ 1 h hB).2
  simpa only [silaC, polje, mul_one] using this

example := kvadrat_razdalje (V := ℝ) (k := 1) (c := 2) two_pos 1 1 (A := 0) (B := 1) (B' := 2) (by norm_num) one_ne_zero

/-- Povzetek: velikost Coulombove sile v snovi.
trditev: UNI-ULFKKT-FIZ/elektrostatika#povzetek-coulomb
besedilo: »Coulombov zakon: $F = \dfrac{|q_1q_2|}{4\pi\varepsilon\varepsilon_0r^2}$; v snovi z dielektričnostjo $\varepsilon$ je sila $\varepsilon$-krat manjša.« -/
theorem povzetek_coulomb {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {ε₀ εr : ℝ} (hε : 0 < ε₀) (hr : 0 < εr) (q₁ q₂ : ℝ) {A B : V}
    (h : B ≠ A) :
    ‖silaC (1 / (4 * π * (εr * ε₀))) q₁ q₂ A B‖ = |q₁ * q₂| / (4 * π * εr * ε₀ * ‖B - A‖ ^ 2) ∧
      ‖silaC (1 / (4 * π * (εr * ε₀))) q₁ q₂ A B‖ = ‖silaC (1 / (4 * π * ε₀)) q₁ q₂ A B‖ / εr := by
  refine ⟨?_, (sila_v_dielektriku hr A B).1⟩
  rw [norma_sile (k_poz (mul_pos hr hε)) q₁ q₂ h, div_mul_div_comm, one_mul, ← mul_assoc (4 * π)]

example := povzetek_coulomb (V := ℝ) (ε₀ := 1) (εr := 2) one_pos two_pos 1 1 (A := 0) (B := 1) one_ne_zero

/-- Povzetek: polje kot F/q, velikost polja točkastega naboja in vektorsko seštevanje.
trditev: UNI-ULFKKT-FIZ/elektrostatika#povzetek-polje
besedilo: »Poljska jakost $\vec{E} = \vec{F}/q$; točkasti naboj $E = |Q|/(4\pi\varepsilon_0r^2)$; polja seštevamo vektorsko.« -/
theorem povzetek_polje {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {n : ℕ} {ε₀ q : ℝ} (hε : 0 < ε₀) (hq : q ≠ 0) (Q : Fin n → ℝ)
    (A : Fin n → V) (R : V) (hA : ∀ i, R ≠ A i) :
    (∀ i, q⁻¹ • silaC (1 / (4 * π * ε₀)) (Q i) q (A i) R = polje (1 / (4 * π * ε₀)) (Q i) (A i) R ∧
      ‖polje (1 / (4 * π * ε₀)) (Q i) (A i) R‖ = |Q i| / (4 * π * ε₀ * ‖R - A i‖ ^ 2)) ∧
      q⁻¹ • ∑ i, silaC (1 / (4 * π * ε₀)) (Q i) q (A i) R = ∑ i, polje (1 / (4 * π * ε₀)) (Q i) (A i) R := by
  refine ⟨fun i => ⟨(polje_tockastega hε hq (hA i)).1, ?_⟩, superpozicija _ Q A R hq⟩
  rw [norma_polja (k_poz hε) _ (hA i), div_mul_div_comm, one_mul]

example := povzetek_polje (V := ℝ) (n := 1) (ε₀ := 1) (q := 2) one_pos two_ne_zero (fun _ => 1) (fun _ => 0) 1 (fun _ => one_ne_zero)

/-- Povzetek: delo in napetost, E_x = −dφ/dx, homogeno polje.
trditev: UNI-ULFKKT-FIZ/elektrostatika#povzetek-potencial
besedilo: »napetost $U = \varphi_A - \varphi_B$, delo $A = qU$; $E_x = -\mathrm{d}\varphi/\mathrm{d}x$, homogeno polje $E = U/d$.« -/
theorem povzetek_potencial {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E : V → V} {γ γ' : ℝ → V}
    (h : Premik φ E γ γ') (q : ℝ) {Ex ψ : ℝ → ℝ} (hE : Continuous Ex) (x₀ : ℝ) (hψ : ∀ x, ψ x₀ - ψ x = ∫ s in x₀..x, Ex s) {d E₀ : ℝ}
    (hd : 0 < d) (h₀ : ∀ x, Ex x = E₀) :
    delo q E γ γ' = q * (φ (γ 0) - φ (γ 1)) ∧ (∀ x, Ex x = -deriv ψ x) ∧ E₀ = (ψ x₀ - ψ (x₀ + d)) / d := by
  refine ⟨delo_pot h q, polje_iz_potenciala hE x₀ hψ, ?_⟩
  rw [hψ, intervalIntegral.integral_congr fun x _ => h₀ x, intervalIntegral.integral_const, smul_eq_mul]
  field_simp; ring

example := povzetek_potencial premik_1 5 (Ex := fun _ => 2) (ψ := fun x => -(2 * x)) continuous_const 0 (fun x => by simp; ring) (d := 3)
  (E₀ := 2) (by norm_num) (fun _ => rfl)

/-- Povzetek: kapaciteta, ploščati kondenzator, vezavi.
trditev: UNI-ULFKKT-FIZ/elektrostatika#povzetek-kondenzator
besedilo: »Kondenzator: $C = Q/U$, ploščati $C = \varepsilon\varepsilon_0S/d$; vzporedno $C = \sum C_k$, zaporedno $1/C = \sum 1/C_k$.« -/
theorem povzetek_kondenzator {εr ε₀ S d Q U C : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) {n : ℕ} {Ck Qk Uk : Fin n → ℝ} {Uv Qv Cv Qz Uz Cz : ℝ} (hv : VzpC Ck Qk Uv Qv Cv) (hv0 : Uv ≠ 0)
    (hz : ZapC Ck Uk Qz Uz Cz) (hz0 : Qz ≠ 0) :
    C = Q / U ∧ C = εr * ε₀ * S / d ∧ Cv = ∑ k, Ck k ∧ 1 / Cz = ∑ k, 1 / Ck k :=
  ⟨(kapaciteta hU C Q).2 h.kapaciteta, ploscati hr hε hS hd hU h, vsota_c hv.vsak hv.vsota hv.skupaj hv0, vsota_r hz.vsak hz.vsota hz.skupaj hz0⟩

example := povzetek_kondenzator two_pos one_pos one_pos one_pos one_ne_zero kz2 vzpC_je (by norm_num) zapC_je (by norm_num)

/-- Povzetek: energija (delo pri polnjenju) in gostota energije v ploščatem kondenzatorju.
trditev: UNI-ULFKKT-FIZ/elektrostatika#povzetek-energija
besedilo: »Energija $W = \tfrac{1}{2}CU^2 = Q^2/(2C)$, gostota energije $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$.« -/
theorem povzetek_energija {εr ε₀ S d Q U C W E₀ : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) (hE : ∀ x ∈ Set.Ioo 0 d, E x = E₀) (hW : W = ∫ q in (0 : ℝ)..Q, q / C) :
    W = 1 / 2 * C * U ^ 2 ∧ 1 / 2 * C * U ^ 2 = Q ^ 2 / (2 * C) ∧ W / (S * d) = 1 / 2 * (εr * ε₀) * E₀ ^ 2 := by
  have c := kond_C h (mul_pos hr hε) hS hd hU
  have w := energija (C := C) (by rw [c]; positivity) h.kapaciteta hW
  exact ⟨w.2.1, by rw [← w.2.1, w.2.2], (gostota_energije hr hε hS hd hU h hE hW).2.2.2⟩

example := povzetek_energija two_pos one_pos one_pos one_pos one_ne_zero kz2
  (fun x hx => (kond_polje kz2 one_pos x).1 hx.1 hx.2) rfl

/-! ## Naloga 1: odklon elektrona -/

/-- Delec z nabojem q in maso m: energija po pospeševanju z napetostjo Ua, 2. Newtonov zakon v polju Up/d (prečno), vzdolžna hitrost v₀ je
stalna, zato je čas preleta T iz l = v₀T; y je prečna lega, w prečna hitrost. -/
structure Odklon (q m Ua Up l d v₀ a T : ℝ) (y w : ℝ → ℝ) : Prop where
  energija : 1 / 2 * m * v₀ ^ 2 = q * Ua
  naprej : 0 < v₀
  newton : m * a = q * (Up / d)
  prelet : l = v₀ * T
  zacetek : y 0 = 0 ∧ w 0 = 0
  hy : ∀ t, HasDerivAt y (w t) t
  hw : ∀ t, HasDerivAt w a t

/-- Enakomerno pospešeno gibanje iz odvodov.
pomozno -/
theorem pospeseno {a : ℝ} {y w : ℝ → ℝ} (h0 : y 0 = 0 ∧ w 0 = 0) (hy : ∀ t, HasDerivAt y (w t) t) (hw : ∀ t, HasDerivAt w a t) (t : ℝ) :
    w t = a * t ∧ y t = 1 / 2 * a * t ^ 2 := by
  have k : ∀ (f : ℝ → ℝ), (∀ t, HasDerivAt f 0 t) → ∀ t, f t = f 0 := fun f hf t =>
    is_const_of_deriv_eq_zero (fun t => (hf t).differentiableAt) (fun t => (hf t).deriv) t 0
  have e1 : ∀ t, w t = a * t := fun t => by
    have := k (fun t => w t - a * t) (fun t => ((hw t).sub ((hasDerivAt_id' t).const_mul a)).congr_deriv (by ring)) t
    simp only [h0.2, mul_zero, sub_zero] at this; linarith
  refine ⟨e1 t, ?_⟩
  have := k (fun t => y t - 1 / 2 * a * t ^ 2)
    (fun t => ((hy t).sub ((hasDerivAt_pow 2 t).const_mul (1 / 2 * a))).congr_deriv (by rw [e1]; norm_num; ring)) t
  simp only [h0.1] at this; norm_num at this; linarith

/-- pomozno -/
theorem odklon_splosno {q m Ua Up l d v₀ a T : ℝ} {y w : ℝ → ℝ} (hm : 0 < m) (hd : 0 < d) (hq : q ≠ 0) (hU : Ua ≠ 0)
    (h : Odklon q m Ua Up l d v₀ a T y w) :
    v₀ ^ 2 = 2 * q * Ua / m ∧ a = q * Up / (m * d) ∧ T = l / v₀ ∧ y T = a / 2 * (l ^ 2 / v₀ ^ 2) ∧ y T = Up * l ^ 2 / (4 * Ua * d) ∧
      w T / v₀ = Up * l / (2 * Ua * d) := by
  have v := h.naprej.ne'
  have e1 : v₀ ^ 2 = 2 * q * Ua / m := by rw [eq_div_iff hm.ne']; linarith [h.energija]
  have e2 : a = q * Up / (m * d) := by
    have := h.newton
    field_simp at this ⊢; linarith
  have e3 : T = l / v₀ := by rw [h.prelet]; field_simp
  have p := pospeseno h.zacetek h.hy h.hw T
  have e4 : y T = a / 2 * (l ^ 2 / v₀ ^ 2) := by rw [p.2, e3, div_pow]; ring
  refine ⟨e1, e2, e3, e4, ?_, ?_⟩
  · rw [e4, e1, e2]; field_simp; norm_num; ring
  · rw [p.1, e3, show a * (l / v₀) / v₀ = a * l / v₀ ^ 2 by field_simp, e1, e2]; field_simp

/-- Odklon obstaja za poljubne pozitivne podatke.
pomozno -/
theorem odklon_je {q m Ua Up l d : ℝ} (hq : 0 < q) (hm : 0 < m) (hU : 0 < Ua) :
    Odklon q m Ua Up l d (√(2 * q * Ua / m)) (q * (Up / d) / m) (l / √(2 * q * Ua / m)) (fun t => 1 / 2 * (q * (Up / d) / m) * t ^ 2)
      (fun t => q * (Up / d) / m * t) := by
  have hv : 0 < √(2 * q * Ua / m) := Real.sqrt_pos.2 (by positivity)
  refine ⟨?_, hv, by field_simp, by field_simp, by simp, fun t => ?_, fun t => ?_⟩
  · rw [Real.sq_sqrt (by positivity)]; field_simp
  · exact ((hasDerivAt_pow 2 t).const_mul _).congr_deriv (by norm_num; ring)
  · simpa using (hasDerivAt_id t).const_mul (q * (Up / d) / m)

/-- Naloga 1, korak 1: hitrost po pospeševanju.
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-1
besedilo: »Hitrost po pospeševanju iz $\tfrac{1}{2}m_ev_0^2 = e_0U_a$: $v_0 = \sqrt{2 \cdot 1{,}602 \cdot 10^{-19} \cdot 1000/9{,}11 \cdot 10^{-31}}\,\mathrm{m/s} \approx 1{,}875 \cdot 10^7\,\mathrm{m/s}$.« -/
theorem odklon_1 {v₀ a T : ℝ} {y w : ℝ → ℝ} (h : Odklon e0 me 1000 50 0.040 0.010 v₀ a T y w) :
    v₀ = √(2 * (1.602 * 10 ^ (-19 : ℤ)) * 1000 / (9.11 * 10 ^ (-31 : ℤ))) ∧ |v₀ - 1.875 * 10 ^ 7| < 0.0005 * 10 ^ 7 := by
  have s := (odklon_splosno (by norm_num [me]) (by norm_num) e0_poz.ne' (by norm_num) h).1
  refine ⟨by rw [← e0, ← me, ← s, Real.sqrt_sq h.naprej.le], ?_⟩
  have b := kv_meje (a := 1.8745 * 10 ^ 7) (b := 1.8755 * 10 ^ 7) h.naprej.le (by norm_num) (by rw [s]; norm_num [e0, me]) (by rw [s]; norm_num [e0, me])
  rw [abs_lt]; constructor <;> linarith [b.1, b.2]

/-- Naloga 1, korak 2: polje v ploščatem kondenzatorju pri 50 V in razmiku 1,0 cm.
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-2
besedilo: »Polje v kondenzatorju je homogeno, $E = U_p/d = 50/0{,}010\,\mathrm{V/m} = 5{,}0 \cdot 10^3\,\mathrm{V/m}$« -/
theorem odklon_2 {ε S Q C : ℝ} {E : ℝ → ℝ} (h : Kond ε S 0.010 Q E 50 C) :
    ∀ x ∈ Set.Ioo (0 : ℝ) 0.010, E x = 50 / 0.010 ∧ E x = 5.0 * 10 ^ 3 := by
  intro x hx
  have e := kond_U h (by norm_num)
  have : E x = 50 / 0.010 := by rw [(kond_polje h (by norm_num) x).1 hx.1 hx.2, e]; field_simp
  exact ⟨this, by rw [this]; norm_num⟩

example := odklon_2 (kond_je (ε := 1) (S := 1) (d := 0.010) one_pos one_pos (by norm_num) 50) 0.005 (by norm_num)

/-- Naloga 1, korak 3: prečni pospešek.
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-3
besedilo: »Prečni pospešek: $a = e_0E/m_e = 1{,}602 \cdot 10^{-19} \cdot 5{,}0 \cdot 10^3/9{,}11 \cdot 10^{-31}\,\mathrm{m/s^2} \approx 8{,}79 \cdot 10^{14}\,\mathrm{m/s^2}$.« -/
theorem odklon_3 {v₀ a T : ℝ} {y w : ℝ → ℝ} (h : Odklon e0 me 1000 50 0.040 0.010 v₀ a T y w) :
    a = e0 * (5.0 * 10 ^ 3) / me ∧ a = 1.602 * 10 ^ (-19 : ℤ) * (5.0 * 10 ^ 3) / (9.11 * 10 ^ (-31 : ℤ)) ∧ |a - 8.79 * 10 ^ 14| < 0.005 * 10 ^ 14 := by
  have s := (odklon_splosno (by norm_num [me]) (by norm_num) e0_poz.ne' (by norm_num) h).2.1
  rw [s, e0, me, abs_lt]; norm_num

/-- Naloga 1, korak 4: čas preleta.
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-4
besedilo: »Čas preleta: $t = l/v_0 = 0{,}040/1{,}875 \cdot 10^7\,\mathrm{s} \approx 2{,}13 \cdot 10^{-9}\,\mathrm{s}$.« -/
theorem odklon_4 {v₀ a T : ℝ} {y w : ℝ → ℝ} (h : Odklon e0 me 1000 50 0.040 0.010 v₀ a T y w) :
    T = 0.040 / v₀ ∧ |T - 2.13 * 10 ^ (-9 : ℤ)| < 0.005 * 10 ^ (-9 : ℤ) ∧
      |(0.040 / (1.875 * 10 ^ 7) : ℝ) - 2.13 * 10 ^ (-9 : ℤ)| < 0.005 * 10 ^ (-9 : ℤ) := by
  have s := (odklon_splosno (by norm_num [me]) (by norm_num) e0_poz.ne' (by norm_num) h).2.2.1
  have b := abs_lt.1 (odklon_1 h).2
  have v := h.naprej
  refine ⟨s, ?_, by rw [abs_lt]; norm_num⟩
  rw [s, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ v, div_lt_iff₀ v]
  constructor <;> norm_num at b ⊢ <;> linarith [b.1, b.2]

/-- Naloga 1, korak 5: odmik na izstopu (točno 2,0·10⁻³ m) in račun z zaokroženimi vmesnimi vrednostmi; plošča je pri d/2.
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-5
besedilo: »Odmik: $y = \tfrac{1}{2}at^2 = 0{,}5 \cdot 8{,}79 \cdot 10^{14} \cdot (2{,}13 \cdot 10^{-9})^2\,\mathrm{m} \approx 2{,}0 \cdot 10^{-3}\,\mathrm{m}$; to je manj od $d/2 = 5{,}0\,\mathrm{mm}$, zato elektron plošče ne zadene.« -/
theorem odklon_5 {v₀ a T : ℝ} {y w : ℝ → ℝ} (h : Odklon e0 me 1000 50 0.040 0.010 v₀ a T y w) :
    y T = 1 / 2 * a * T ^ 2 ∧ y T = 2.0 * 10 ^ (-3 : ℤ) ∧
      |(0.5 * (8.79 * 10 ^ 14) * (2.13 * 10 ^ (-9 : ℤ)) ^ 2 : ℝ) - 2.0 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧ y T < 0.010 / 2 ∧
      (0.010 / 2 : ℝ) = 5.0 * 10 ^ (-3 : ℤ) := by
  have s := (odklon_splosno (by norm_num [me]) (by norm_num) e0_poz.ne' (by norm_num) h).2.2.2.2.1
  refine ⟨(pospeseno h.zacetek h.hy h.hw T).2, by rw [s]; norm_num, by rw [abs_lt]; norm_num, by rw [s]; norm_num, by norm_num⟩

/-- arctan 0,1 v stopinjah.
pomozno -/
theorem arc_01 : |arctan 0.1 * 180 / π - 5.7| < 0.05 := by
  have p1 := pi_gt_d4
  have p2 := pi_lt_d4
  have pp := pi_pos
  have h1 : arctan 0.1 < 0.1 := by
    have := Real.arctan_lt_self (x := 0.1) (by norm_num); exact this
  have h2 : 0.099 < arctan 0.1 := by
    have h0 : 0 < arctan 0.1 := Real.arctan_pos.2 (by norm_num)
    refine lt_trans ?_ (Real.sin_lt h0)
    rw [Real.sin_arctan, lt_div_iff₀ (by positivity)]
    have : √(1 + 0.1 ^ 2) < 1.01 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    linarith
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ pp, div_lt_iff₀ pp]
  constructor <;> norm_num at h1 h2 p1 p2 ⊢ <;> linarith

/-- Naloga 1, korak 6: kot tira glede na vpadno smer je arctan(w(T)/v₀); tangens je točno 0,10.
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-6
besedilo: »Kot: $\tan\vartheta = at/v_0 = 8{,}79 \cdot 10^{14} \cdot 2{,}13 \cdot 10^{-9}/1{,}875 \cdot 10^7 \approx 0{,}10$, torej $\vartheta \approx 5{,}7^\circ$.« -/
theorem odklon_6 {v₀ a T : ℝ} {y w : ℝ → ℝ} (h : Odklon e0 me 1000 50 0.040 0.010 v₀ a T y w) :
    w T / v₀ = a * T / v₀ ∧ w T / v₀ = 0.10 ∧
      |(8.79 * 10 ^ 14 * (2.13 * 10 ^ (-9 : ℤ)) / (1.875 * 10 ^ 7) : ℝ) - 0.10| < 0.005 ∧ |arctan (w T / v₀) * 180 / π - 5.7| < 0.05 := by
  have s := (odklon_splosno (by norm_num [me]) (by norm_num) e0_poz.ne' (by norm_num) h).2.2.2.2.2
  have e : w T / v₀ = 0.10 := by rw [s]; norm_num
  refine ⟨by rw [(pospeseno h.zacetek h.hy h.hw T).1], e, by rw [abs_lt]; norm_num, ?_⟩
  rw [e, show (0.10 : ℝ) = 0.1 by norm_num]; exact arc_01

/-- Naloga 1, korak 7: splošna obrazca; q in m se pokrajšata.
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-7
besedilo: »Splošno za delec z nabojem $q$ in maso $m$: $v_0^2 = 2qU_a/m$ in $a = qU_p/(md)$, zato $y = \dfrac{a}{2}\,\dfrac{l^2}{v_0^2} = \dfrac{U_pl^2}{4U_ad}$ in $\tan\vartheta = \dfrac{U_pl}{2U_ad}$; $q$ in $m$ se pokrajšata. Preizkus: $50 \cdot 0{,}040^2/(4 \cdot 1000 \cdot 0{,}010)\,\mathrm{m} = 2{,}0 \cdot 10^{-3}\,\mathrm{m}$ ✓.« -/
theorem odklon_7 {q m Ua Up l d v₀ a T : ℝ} {y w : ℝ → ℝ} (hm : 0 < m) (hd : 0 < d) (hq : q ≠ 0) (hU : Ua ≠ 0)
    (h : Odklon q m Ua Up l d v₀ a T y w) :
    v₀ ^ 2 = 2 * q * Ua / m ∧ a = q * Up / (m * d) ∧ y T = a / 2 * (l ^ 2 / v₀ ^ 2) ∧ y T = Up * l ^ 2 / (4 * Ua * d) ∧
      w T / v₀ = Up * l / (2 * Ua * d) ∧ (50 * 0.040 ^ 2 / (4 * 1000 * 0.010) : ℝ) = 2.0 * 10 ^ (-3 : ℤ) := by
  have s := odklon_splosno hm hd hq hU h
  exact ⟨s.1, s.2.1, s.2.2.2.1, s.2.2.2.2.1, s.2.2.2.2.2, by norm_num⟩

example := odklon_7 (q := 1) (m := 2) (Ua := 3) (Up := 4) (l := 5) (d := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (odklon_je one_pos two_pos (by norm_num))

/-- Naloga 1, odgovor: odmik 2,0 mm, kot 5,7°; dva poljubna delca z nabojema istega predznaka in isto napetostjo opišeta enak tir (isti odmik
pri isti vzdolžni poti l znotraj kondenzatorja).
trditev: UNI-ULFKKT-FIZ/elektrostatika#odklon-odgovor
besedilo: »elektron se odmakne za $2{,}0\,\mathrm{mm}$ in izstopi pod kotom okoli $5{,}7^\circ$ glede na vpadno smer; enak tir bi imel vsak delec z nabojem istega predznaka, pospešen z isto napetostjo.« -/
theorem odklon_odgovor {v₀ a T : ℝ} {y w : ℝ → ℝ} (h : Odklon e0 me 1000 50 0.040 0.010 v₀ a T y w) :
    y T / 10 ^ (-3 : ℤ) = 2.0 ∧ |arctan (w T / v₀) * 180 / π - 5.7| < 0.05 ∧
      ∀ q m q' m' Ua Up l d v a' t v' a'' t' : ℝ, ∀ y₁ w₁ y₂ w₂ : ℝ → ℝ, 0 < m → 0 < m' → 0 < d → 0 < q * q' → Ua ≠ 0 →
        Odklon q m Ua Up l d v a' t y₁ w₁ → Odklon q' m' Ua Up l d v' a'' t' y₂ w₂ → y₁ t = y₂ t' ∧ w₁ t / v = w₂ t' / v' := by
  refine ⟨by rw [(odklon_5 h).2.1]; norm_num, (odklon_6 h).2.2.2, ?_⟩
  intro q m q' m' Ua Up l d v a' t v' a'' t' y₁ w₁ y₂ w₂ hm hm' hd hq hU h1 h2
  have s1 := (odklon_splosno hm hd (left_ne_zero_of_mul hq.ne') hU h1).2.2.2.2
  have s2 := (odklon_splosno hm' hd (right_ne_zero_of_mul hq.ne') hU h2).2.2.2.2
  exact ⟨by rw [s1.1, s2.1], by rw [s1.2, s2.2]⟩

/-- Konkreten odklon za elektron.
pomozno -/
theorem el : Odklon e0 me 1000 50 0.040 0.010 (√(2 * e0 * 1000 / me)) (e0 * (50 / 0.010) / me) (0.040 / √(2 * e0 * 1000 / me))
    (fun t => 1 / 2 * (e0 * (50 / 0.010) / me) * t ^ 2) (fun t => e0 * (50 / 0.010) / me * t) :=
  odklon_je e0_poz (by norm_num [me]) (by norm_num)

example := odklon_1 el
example := odklon_3 el
example := odklon_4 el
example := odklon_5 el
example := odklon_6 el
example := (odklon_odgovor el).2.2 1 2 3 4 5 6 7 8 _ _ _ _ _ _ _ _ _ _ two_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (odklon_je one_pos two_pos (by norm_num)) (odklon_je (by norm_num) (by norm_num) (by norm_num))

/-! ## Naloga 2: Gaussov zakon in kondenzator z dielektrikom -/

/-- Naloga 2, korak 3: valj okoli dela ene plošče v dielektriku.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gauss-3
besedilo: »skozi osnovni ploskvi je $2ES_0$, naboj v valju pa $\sigma S_0$; zato je polje ene plošče $E = \sigma/(2\varepsilon\varepsilon_0)$.« -/
theorem gauss_3 {εr ε₀ σ a : ℝ} {E : ℝ → ℝ} (h : Plosca (εr * ε₀) σ a E) (s S₀ : ℝ) (hs : 0 < s) (hS : 0 < S₀) :
    E (a + s) * S₀ - E (a - s) * S₀ = 2 * E (a + s) * S₀ ∧ 2 * E (a + s) * S₀ = σ * S₀ / (εr * ε₀) ∧ E (a + s) = σ / (2 * (εr * ε₀)) := by
  have g := h.gauss S₀ (a - s) (a + s) hS (by linarith) (by linarith)
  have e : E (a + s) * S₀ - E (a - s) * S₀ = 2 * E (a + s) * S₀ := by rw [h.simetrija s hs]; ring
  exact ⟨e, by rw [← e, g], (plosca_polje h (a + s)).1 (by linarith)⟩

example := gauss_3 (plosca_je (2 * 1) 1 0) 1 1 one_pos one_pos

/-- Naloga 2, korak 4: superpozicija polj plošč z ±σ v dielektriku.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gauss-4
besedilo: »Superpozicija: med ploščama z $\pm\sigma$ kažeta polji obeh plošč od $+$ proti $-$, $E = \sigma/(\varepsilon\varepsilon_0)$; zunaj sta nasprotni, $E = 0$.« -/
theorem gauss_4 {εr ε₀ σ d : ℝ} (hσ : 0 < σ) (hε : 0 < εr * ε₀) (hd : 0 < d) {E₁ E₂ : ℝ → ℝ} (h1 : Plosca (εr * ε₀) σ 0 E₁)
    (h2 : Plosca (εr * ε₀) (-σ) d E₂) :
    (∀ x, 0 < x → x < d → 0 < E₁ x ∧ 0 < E₂ x ∧ E₁ x + E₂ x = σ / (εr * ε₀)) ∧
      ∀ x, x < 0 ∨ d < x → E₁ x = -E₂ x ∧ E₁ x + E₂ x = 0 := by
  have s := izpeljava_plosci hd h1 h2
  refine ⟨fun x a b => ?_, s.2.2⟩
  have p : 0 < E₁ x := by rw [(plosca_polje h1 x).1 a]; positivity
  exact ⟨p, (s.2.1 x a b).1 ▸ p, (s.2.1 x a b).2⟩

example := (gauss_4 (εr := 2) (ε₀ := 1) (σ := 1) (d := 1) one_pos (by norm_num) one_pos (plosca_je _ _ _) (plosca_je _ _ _)).1 0.5 (by norm_num) (by norm_num)
example := (gauss_4 (εr := 2) (ε₀ := 1) (σ := 1) (d := 1) one_pos (by norm_num) one_pos (plosca_je _ _ _) (plosca_je _ _ _)).2 2 (by norm_num)

/-- Naloga 2, korak 5: napetost in kapaciteta.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gauss-5
besedilo: »zato $U = Ed = Qd/(\varepsilon\varepsilon_0S)$ in $C = Q/U = \varepsilon\varepsilon_0S/d$.« -/
theorem gauss_5 {εr ε₀ S d Q U C : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) : (∀ x ∈ Set.Ioo 0 d, U = E x * d) ∧ U = Q * d / (εr * ε₀ * S) ∧ C = Q / U ∧ C = εr * ε₀ * S / d := by
  have s := izpeljava_kapacitete hr hε hS hd hU h
  exact ⟨fun x hx => (s.1 x hx).2, s.2.1, s.2.2.1, s.2.2.2.1⟩

example := (gauss_5 two_pos one_pos one_pos one_pos one_ne_zero kz2).1 (1 / 2) (by norm_num)

/-- Naloga 2, korak 6: energija kot integral.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gauss-6
besedilo: »$W = \int_0^Q (q/C)\,\mathrm{d}q = Q^2/(2C) = \tfrac{1}{2}CU^2$.« -/
theorem gauss_6 {C Q U W : ℝ} (hC : C ≠ 0) (hQ : Q = C * U) (hW : W = ∫ q in (0 : ℝ)..Q, q / C) :
    W = Q ^ 2 / (2 * C) ∧ Q ^ 2 / (2 * C) = 1 / 2 * C * U ^ 2 := by
  have w := energija hC hQ hW
  exact ⟨w.2.2, by rw [← w.2.2, w.2.1]⟩

example := gauss_6 (C := 2) (Q := 6) (U := 3) (W := 9) (by norm_num) (by norm_num) (by rw [energija_int]; norm_num)

/-- Naloga 2, korak 7: energija s poljem in gostota; polje zunaj plošč je nič.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gauss-7
besedilo: »Z $U = Ed$ in izrazom za $C$: $W = \tfrac{1}{2}\varepsilon\varepsilon_0\tfrac{S}{d}E^2d^2 = \tfrac{1}{2}\varepsilon\varepsilon_0E^2 \cdot Sd$. Vse polje je v prostornini $Sd$ med ploščama (točka 4), zato je gostota energije $w = W/(Sd) = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$.« -/
theorem gauss_7 {εr ε₀ S d Q U C W E₀ : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) (hE : ∀ x ∈ Set.Ioo 0 d, E x = E₀) (hW : W = ∫ q in (0 : ℝ)..Q, q / C) :
    U = E₀ * d ∧ W = 1 / 2 * (εr * ε₀) * (S / d) * E₀ ^ 2 * d ^ 2 ∧ W = 1 / 2 * (εr * ε₀) * E₀ ^ 2 * (S * d) ∧
      (∀ x, x < 0 ∨ d < x → E x = 0) ∧ W / (S * d) = 1 / 2 * (εr * ε₀) * E₀ ^ 2 := by
  have s := gostota_energije hr hε hS hd hU h hE hW
  exact ⟨by rw [h.napetost]; exact int_stalna hd fun x a b => hE x ⟨a, b⟩, by rw [s.2.1]; ring, s.2.2.1, fun x => (kond_polje h hd x).2, s.2.2.2⟩

example := (gauss_7 two_pos one_pos one_pos one_pos one_ne_zero kz2
  (fun x hx => (kond_polje kz2 one_pos x).1 hx.1 hx.2) rfl).2.2.2.1 2 (by norm_num)

/-- Naloga 2, odgovor.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gauss-odgovor
besedilo: »$E = \sigma/(\varepsilon\varepsilon_0)$, $C = \varepsilon\varepsilon_0S/d$, $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$« -/
theorem gauss_odgovor {εr ε₀ S d Q U C W : ℝ} {E : ℝ → ℝ} (hr : 0 < εr) (hε : 0 < ε₀) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Kond (εr * ε₀) S d Q E U C) (hW : W = ∫ q in (0 : ℝ)..Q, q / C) :
    (∀ x ∈ Set.Ioo 0 d, E x = Q / S / (εr * ε₀) ∧ W / (S * d) = 1 / 2 * (εr * ε₀) * E x ^ 2) ∧ C = εr * ε₀ * S / d := by
  have k := fun x (hx : x ∈ Set.Ioo 0 d) => (kond_polje h hd x).1 hx.1 hx.2
  refine ⟨fun x hx => ⟨k x hx, ?_⟩, kond_C h (mul_pos hr hε) hS hd hU⟩
  rw [k x hx]; exact (gostota_energije hr hε hS hd hU h k hW).2.2.2

example := (gauss_odgovor two_pos one_pos one_pos one_pos one_ne_zero kz2 rfl).1 (1 / 2) (by norm_num)

/-! ## Na sliki, uporaba, dipol -/

/-- Na sliki: naboja ±q (q > 0) v A in B; v vsaki točki R simetrale (enaka razdalja) kaže polje v smer B − A (vzporedno z zveznico, od + proti −),
potencial je nič.
trditev: UNI-ULFKKT-FIZ/elektrostatika#simetrala
besedilo: »Polje $+$ kaže od njega, polje $-$ k njemu; navpični komponenti se izničita, zato v $P$ polje kaže vodoravno v desno. Simetrala dipola je ekvipotencialna ploskev s potencialom nič.« -/
theorem simetrala {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k q : ℝ} (hk : 0 < k) (hq : 0 < q) {A B R : V} (hA : R ≠ A)
    (h : ‖R - A‖ = ‖R - B‖) :
    (∃ a : ℝ, 0 < a ∧ polje k q A R = a • (R - A)) ∧ (∃ a : ℝ, 0 < a ∧ polje k (-q) B R = a • (B - R)) ∧
      (∃ a : ℝ, 0 < a ∧ polje k q A R + polje k (-q) B R = a • (B - A)) ∧ pot k q ‖R - A‖ + pot k (-q) ‖R - B‖ = 0 := by
  have p : 0 < ‖R - A‖ := norm_pos_iff.2 (sub_ne_zero.2 hA)
  have hB : R ≠ B := fun e => by rw [h, e, sub_self, norm_zero] at p; exact lt_irrefl _ p
  refine ⟨(smer_polja hk hA).1 hq, (smer_polja hk hB).2 (by linarith), ⟨k * (q / ‖R - A‖ ^ 2) * ‖R - A‖⁻¹, by positivity, ?_⟩, ?_⟩
  · unfold polje
    rw [← h, smul_smul, smul_smul, show k * (-q / ‖R - A‖ ^ 2) * ‖R - A‖⁻¹ = -(k * (q / ‖R - A‖ ^ 2) * ‖R - A‖⁻¹) by ring, neg_smul,
      ← sub_eq_add_neg, ← smul_sub]
    congr 1; abel
  · unfold pot; rw [← h]; ring

example := simetrala (V := ℝ) (k := 1) (q := 1) one_pos one_pos (A := -1) (B := 1) (R := 0) (by norm_num) (by norm_num)

/-- Uporaba: gel z dolžino 10 cm pri 100 V v homogenem polju.
trditev: UNI-ULFKKT-FIZ/elektrostatika#gel
besedilo: »Napetost $100\,\mathrm{V}$ na $10\,\mathrm{cm}$ dolgem gelu da polje $1000\,\mathrm{V/m}$« -/
theorem gel {q E A : ℝ} (hq : q ≠ 0) (hA : A = ∫ _x in (0 : ℝ)..(10 * 10 ^ (-2 : ℤ)), q * E) (hU : A = q * 100) : E = 1000 := by
  rw [(homogeno_ud hq (by norm_num) hA hU).2]; norm_num

example := gel (q := 1) (E := 1000) (A := 100) one_ne_zero (by rw [intervalIntegral.integral_const]; norm_num) (by norm_num)

/-- Uporaba: polje v membrani (5 nm, 70 mV).
trditev: UNI-ULFKKT-FIZ/elektrostatika#membrana-polje
besedilo: »napetostjo $70\,\mathrm{mV}$ ima v sebi polje $E = U/d \approx 0{,}070/5 \cdot 10^{-9}\,\mathrm{V/m} = 1{,}4 \cdot 10^7\,\mathrm{V/m}$« -/
theorem membrana_polje {q E A : ℝ} (hq : q ≠ 0) (hA : A = ∫ _x in (0 : ℝ)..(5 * 10 ^ (-9 : ℤ)), q * E) (hU : A = q * (70 * 10 ^ (-3 : ℤ))) :
    E = 0.070 / (5 * 10 ^ (-9 : ℤ)) ∧ E = 1.4 * 10 ^ 7 := by
  rw [(homogeno_ud hq (by norm_num) hA hU).2]; norm_num

example := membrana_polje (q := 1) (E := 1.4 * 10 ^ 7) (A := 0.070) one_ne_zero (by rw [intervalIntegral.integral_const]; norm_num) (by norm_num)

/-- Bolj natančno: če gre pot γ iz točke γ(0) v neskončnost, kjer je potencial 0, je φ(γ(0)) = −(integral E·ds od neskončnosti do točke) =
integral od točke do neskončnosti; E = −∇φ je v predpostavki `Premik`.
trditev: UNI-ULFKKT-FIZ/elektrostatika#potencial-iz-polja
besedilo: »$$\varphi(\vec{r}) = -\int_{\infty}^{\vec{r}}\vec{E} \cdot \mathrm{d}\vec{s}« -/
theorem potencial_iz_polja {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {φ : V → ℝ} {E : V → V} {γ γ' : ℝ → V} (h : Premik φ E γ γ')
    (hl : Filter.Tendsto (fun t => φ (γ t)) Filter.atTop (nhds 0))
    (hi : MeasureTheory.IntegrableOn (fun t => inner ℝ (E (γ t)) (γ' t)) (Set.Ioi 0)) :
    φ (γ 0) = -(-∫ t in Set.Ioi 0, inner ℝ (E (γ t)) (γ' t)) := by
  have hd : ∀ t ∈ Set.Ici (0 : ℝ), HasDerivAt (fun t => -φ (γ t)) (inner ℝ (E (γ t)) (γ' t)) t := fun t _ => by
    refine ((h.potencial t).comp_hasDerivAt t (h.hitrost t)).neg.congr_deriv ?_
    simp
  have := MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto' hd hi (by simpa using hl.neg)
  rw [this]; ring

/-- Polje e^(−x) na premici s potencialom e^(−x).
pomozno -/
theorem premik_exp : Premik (fun x : ℝ => exp (-x)) (fun x => exp (-x)) (fun t => t) (fun _ => 1) where
  hitrost t := hasDerivAt_id t
  zv_hitrost := continuous_const
  zv_polje := by fun_prop
  potencial t := by
    refine ((Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)).hasFDerivAt.congr_fderiv ?_
    ext; simp

example := potencial_iz_polja premik_exp (Real.tendsto_exp_neg_atTop_nhds_zero) (by simpa using integrableOn_exp_neg_Ioi 0)

/-- Bolj natančno: sili ±qE v krajiščih dipola r ± l/2 imata okoli r navor q·(l × E) = p × E; potencialna energija nabojev v homogenem polju
(φ = −E·r) je −p·E.
trditev: UNI-ULFKKT-FIZ/elektrostatika#dipol-navor
besedilo: »V zunanjem homogenem polju na dipol deluje navor $\vec{M} = \vec{p} \times \vec{E}$ in ima energijo $W = -\vec{p} \cdot \vec{E}$.« -/
theorem dipol_navor (q : ℝ) (l r E : Fin 3 → ℝ) :
    ((1 / 2 : ℝ) • l) ⨯₃ (q • E) + (-((1 / 2 : ℝ) • l)) ⨯₃ ((-q) • E) = (q • l) ⨯₃ E ∧
      q * -(E ⬝ᵥ (r + (1 / 2 : ℝ) • l)) + (-q) * -(E ⬝ᵥ (r - (1 / 2 : ℝ) • l)) = -((q • l) ⬝ᵥ E) := by
  constructor
  · ext i; fin_cases i <;> simp [cross_apply] <;> ring
  · simp [dotProduct, Fin.sum_univ_three]; ring

/-! ## Preveri se -/

/-- Preveri se 1: sila pada s kvadratom razdalje, zato pri dvojni razdalji ni polovica.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-1a
besedilo: »Misliš, da sila z razdaljo pada linearno; Coulombova sila pada s kvadratom razdalje.« -/
theorem kviz_1a {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k q₁ q₂ : ℝ} (hk : 0 < k) (hq : q₁ * q₂ ≠ 0) {A B B' : V}
    (h : ‖B' - A‖ = 2 * ‖B - A‖) (hB : B ≠ A) :
    ‖silaC k q₁ q₂ A B'‖ = ‖silaC k q₁ q₂ A B‖ / 2 ^ 2 ∧ ‖silaC k q₁ q₂ A B'‖ ≠ ‖silaC k q₁ q₂ A B‖ / 2 := by
  have e := (tabela_razdalja (G := 1) (k := k) two_pos 1 1 q₁ q₂ h hB).2
  have : 0 < ‖silaC k q₁ q₂ A B‖ := by
    rw [norma_sile hk _ _ hB]
    have := norm_pos_iff.2 (sub_ne_zero.2 hB)
    have := abs_pos.2 hq
    positivity
  exact ⟨e, fun h' => by rw [e] at h'; linarith⟩

/-- Preveri se 1: pri istih nabojih se sila z razdaljo spremeni.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-1b
besedilo: »Naboja se res nista spremenila, a sila je odvisna tudi od razdalje med njima.« -/
theorem kviz_1b {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k q₁ q₂ : ℝ} (hk : 0 < k) (hq : q₁ * q₂ ≠ 0) {A B B' : V}
    (h : ‖B' - A‖ = 2 * ‖B - A‖) (hB : B ≠ A) : ‖silaC k q₁ q₂ A B'‖ ≠ ‖silaC k q₁ q₂ A B‖ := by
  have e := kviz_1a hk hq h hB
  intro h'
  rw [h'] at e
  exact e.2 (by linarith [e.1])

/-- Preveri se 1: četrtina prvotne sile.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-1c
besedilo: »$F \propto 1/r^2$, zato je pri dvojni razdalji sila $1/2^2 = 1/4$ prvotne.« -/
theorem kviz_1c {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {k q₁ q₂ : ℝ} {A B B' : V} (h : ‖B' - A‖ = 2 * ‖B - A‖) (hB : B ≠ A) :
    ‖silaC k q₁ q₂ A B'‖ = 1 / 2 ^ 2 * ‖silaC k q₁ q₂ A B‖ ∧ (1 / 2 ^ 2 : ℝ) = 1 / 4 := by
  rw [(tabela_razdalja (G := 1) (k := k) two_pos 1 1 q₁ q₂ h hB).2]; constructor <;> ring

example := kviz_1a (V := ℝ) (k := 1) (q₁ := 1) (q₂ := 1) one_pos (by norm_num) (A := 0) (B := 1) (B' := 2) (by norm_num) one_ne_zero
example := kviz_1b (V := ℝ) (k := 1) (q₁ := 1) (q₂ := 1) one_pos (by norm_num) (A := 0) (B := 1) (B' := 2) (by norm_num) one_ne_zero
example := kviz_1c (V := ℝ) (k := 1) (q₁ := 1) (q₂ := 1) (A := 0) (B := 1) (B' := 2) (by norm_num) one_ne_zero

/-- Jakost homogenega polja med ploščama iz dela.
pomozno -/
theorem jakost_200 {q E A : ℝ} (hq : q ≠ 0) (hA : A = ∫ _x in (0 : ℝ)..0.0040, q * E) (hU : A = q * 200) : E = 5.0 * 10 ^ 4 := by
  rw [(homogeno_ud hq (by norm_num) hA hU).2]; norm_num

/-- pomozno -/
theorem jakost_200_je : (200 : ℝ) = ∫ _x in (0 : ℝ)..0.0040, 1 * (5.0 * 10 ^ 4) := by rw [intervalIntegral.integral_const]; norm_num

/-- Preveri se 2: 200·4,0 = 800 je zmnožek U·d z milimetri in ni prava jakost.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-2a
besedilo: »To je $U \cdot d$ z razmikom v milimetrih: napetost si pomnožil z razmikom, namesto da bi jo delil.« -/
theorem kviz_2a {q E A : ℝ} (hq : q ≠ 0) (hA : A = ∫ _x in (0 : ℝ)..0.0040, q * E) (hU : A = q * 200) :
    (200 * 4.0 : ℝ) = 800 ∧ E = 200 / 0.0040 ∧ E ≠ 200 * 4.0 := by rw [jakost_200 hq hA hU]; norm_num

/-- Preveri se 2: 200/4,0 = 50 (razmik v milimetrih) ni prava jakost; pravi razmik je 4,0·10⁻³ m.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-2b
besedilo: »Razmik si pustil v milimetrih; v $E = U/d$ mora biti $d$ v metrih.« -/
theorem kviz_2b {q E A : ℝ} (hq : q ≠ 0) (hA : A = ∫ _x in (0 : ℝ)..0.0040, q * E) (hU : A = q * 200) :
    (200 / 4.0 : ℝ) = 50 ∧ E = 200 / (4.0 * 10 ^ (-3 : ℤ)) ∧ E ≠ 50 := by rw [jakost_200 hq hA hU]; norm_num

/-- Preveri se 2: pravi račun in vrednost brez pretvorbe.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-2c
besedilo: »$E = U/d = 200\,\mathrm{V}/0{,}0040\,\mathrm{m} = 5{,}0 \cdot 10^4\,\mathrm{V/m}$. $50\,\mathrm{V/m}$ dobiš, če razmika ne pretvoriš v metre.« -/
theorem kviz_2c {q E A : ℝ} (hq : q ≠ 0) (hA : A = ∫ _x in (0 : ℝ)..0.0040, q * E) (hU : A = q * 200) :
    E = 200 / 0.0040 ∧ E = 5.0 * 10 ^ 4 ∧ (200 / 4.0 : ℝ) = 50 := by rw [jakost_200 hq hA hU]; norm_num

example := kviz_2a (q := 1) (E := 5.0 * 10 ^ 4) (A := 200) one_ne_zero jakost_200_je (by norm_num)
example := kviz_2b (q := 1) (E := 5.0 * 10 ^ 4) (A := 200) one_ne_zero jakost_200_je (by norm_num)
example := kviz_2c (q := 1) (E := 5.0 * 10 ^ 4) (A := 200) one_ne_zero jakost_200_je (by norm_num)

/-- Energija kondenzatorja 10 µF pri 12 V (delo pri polnjenju).
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-3c
besedilo: »$W = \tfrac{1}{2}CU^2 = \tfrac{1}{2} \cdot 10 \cdot 10^{-6} \cdot 144\,\mathrm{J} = 0{,}72\,\mathrm{mJ}$. $1{,}44\,\mathrm{mJ}$ je $CU^2$ brez faktorja $\tfrac{1}{2}$.« -/
theorem kviz_3c {Q W : ℝ} (hQ : Q = 10 * 10 ^ (-6 : ℤ) * 12) (hW : W = ∫ q in (0 : ℝ)..Q, q / (10 * 10 ^ (-6 : ℤ))) :
    W = 1 / 2 * (10 * 10 ^ (-6 : ℤ)) * 12 ^ 2 ∧ W = 1 / 2 * 10 * 10 ^ (-6 : ℤ) * 144 ∧ W = 0.72 * 10 ^ (-3 : ℤ) ∧
      (10 * 10 ^ (-6 : ℤ) * 12 ^ 2 : ℝ) = 1.44 * 10 ^ (-3 : ℤ) := by
  rw [(energija (by norm_num) hQ hW).2.1]; norm_num

/-- Preveri se 3: brez faktorja ½ dobiš CU² = 1,44 mJ, kar je dvakrat preveč; napetost q/C narašča od 0 do U.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-3a
besedilo: »Izpustil si faktor $\tfrac{1}{2}$: napetost med polnjenjem narašča od nič, zato je delo le polovica $CU^2$.« -/
theorem kviz_3a {Q W : ℝ} (hQ : Q = 10 * 10 ^ (-6 : ℤ) * 12) (hW : W = ∫ q in (0 : ℝ)..Q, q / (10 * 10 ^ (-6 : ℤ))) :
    (10 * 10 ^ (-6 : ℤ) * 12 ^ 2 : ℝ) = 1.44 * 10 ^ (-3 : ℤ) ∧ W = (10 * 10 ^ (-6 : ℤ) * 12 ^ 2) / 2 ∧ W ≠ 1.44 * 10 ^ (-3 : ℤ) ∧
      (0 / (10 * 10 ^ (-6 : ℤ)) : ℝ) = 0 ∧ StrictMono fun q : ℝ => q / (10 * 10 ^ (-6 : ℤ)) := by
  rw [(kviz_3c hQ hW).2.2.1]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun a b h => ?_⟩
  exact div_lt_div_of_pos_right h (by norm_num)

/-- Preveri se 3: 0,06 mJ je številska vrednost ½CU (brez kvadrata) in ni prava energija.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-3b
besedilo: »To je $\tfrac{1}{2}CU$; napetost v formuli za energijo nastopa v kvadratu.« -/
theorem kviz_3b {Q W : ℝ} (hQ : Q = 10 * 10 ^ (-6 : ℤ) * 12) (hW : W = ∫ q in (0 : ℝ)..Q, q / (10 * 10 ^ (-6 : ℤ))) :
    (1 / 2 * (10 * 10 ^ (-6 : ℤ)) * 12 : ℝ) = 0.06 * 10 ^ (-3 : ℤ) ∧ W = 1 / 2 * (10 * 10 ^ (-6 : ℤ)) * 12 ^ 2 ∧ W ≠ 0.06 * 10 ^ (-3 : ℤ) := by
  rw [(kviz_3c hQ hW).2.2.1]; norm_num

example := kviz_3a rfl rfl
example := kviz_3b rfl rfl
example := kviz_3c rfl rfl

/-- pomozno -/
theorem zap_23 {U' : Fin 2 → ℝ} {Q Us Cn : ℝ} (h : ZapC (![2.0, 3.0]) U' Q Us Cn) (hQ : Q ≠ 0) : 1 / Cn = 1 / 2.0 + 1 / 3.0 ∧ Cn = 1.2 := by
  have a := vsota_r h.vsak h.vsota h.skupaj hQ
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at a
  refine ⟨a, ?_⟩
  rw [show (1 / 2.0 + 1 / 3.0 : ℝ) = 1 / 1.2 by norm_num, div_eq_div_iff_comm] at a
  have hc : Cn ≠ 0 := fun h0 => hQ (by rw [h.skupaj, h0, zero_mul])
  field_simp at a; linarith

/-- pomozno -/
theorem zap_23_je : ZapC (![2.0, 3.0]) (![3, 2]) 6 5 1.2 :=
  ⟨by simp [Fin.forall_fin_two]; norm_num, by simp [Fin.sum_univ_two]; norm_num, by norm_num⟩
/-- pomozno -/
theorem vzp_23_je : VzpC (![2.0, 3.0]) (![2, 3]) 1 5 5 :=
  ⟨by simp [Fin.forall_fin_two]; norm_num, by simp [Fin.sum_univ_two]; norm_num, by norm_num⟩

/-- Preveri se 4: vsota 5,0 µF ni zaporedna, ampak vzporedna nadomestna kapaciteta; pri uporih se v zaporedni vezavi res seštevajo upornosti.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-4a
besedilo: »Kapacitete si seštel kot pri uporih v zaporedni vezavi; pri kondenzatorjih tako velja za vzporedno vezavo.« -/
theorem kviz_4a {U' Qk : Fin 2 → ℝ} {Q Us Cn U Qs Cv : ℝ} (h : ZapC (![2.0, 3.0]) U' Q Us Cn) (hQ : Q ≠ 0) (hv : VzpC (![2.0, 3.0]) Qk U Qs Cv)
    (hU : U ≠ 0) {R Ur : Fin 2 → ℝ} {I Ut Rn : ℝ} (hr : ZapR R Ur I Ut Rn) (hI : I ≠ 0) :
    Rn = R 0 + R 1 ∧ (2.0 + 3.0 : ℝ) = 5.0 ∧ Cv = 5.0 ∧ Cn ≠ 5.0 := by
  have a := vsota_c hv.vsak hv.vsota hv.skupaj hU
  have b := vsota_c hr.vsak hr.vsota hr.skupaj hI
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at a b
  exact ⟨b, by norm_num, by rw [a]; norm_num, by rw [(zap_23 h hQ).2]; norm_num⟩

example := kviz_4a zap_23_je (by norm_num) vzp_23_je (by norm_num) zapR_je (by norm_num)

/-- Preveri se 4: 2,0·3,0 = 6,0 je le števec; z deljenjem z vsoto dobimo pravo vrednost.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-4b
besedilo: »To je le števec $C_1C_2$ formule $C = C_1C_2/(C_1 + C_2)$; pozabil si deliti z vsoto.« -/
theorem kviz_4b {U' : Fin 2 → ℝ} {Q Us Cn : ℝ} (h : ZapC (![2.0, 3.0]) U' Q Us Cn) (hQ : Q ≠ 0) :
    (2.0 * 3.0 : ℝ) = 6.0 ∧ Cn = 2.0 * 3.0 / (2.0 + 3.0) ∧ Cn ≠ 6.0 := by rw [(zap_23 h hQ).2]; norm_num

example := kviz_4b zap_23_je (by norm_num)

/-- Preveri se 4: pravi račun; 5,0 µF je nadomestna kapaciteta vzporedne vezave.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-4c
besedilo: »$1/C = 1/2{,}0 + 1/3{,}0 = 5/6\,\mu\mathrm{F}^{-1}$, torej $C = 1{,}2\,\mu\mathrm{F}$. $5{,}0\,\mu\mathrm{F}$ velja za vzporedno vezavo.« -/
theorem kviz_4c {U' Qk : Fin 2 → ℝ} {Q Us Cn U Qs Cv : ℝ} (h : ZapC (![2.0, 3.0]) U' Q Us Cn) (hQ : Q ≠ 0) (hv : VzpC (![2.0, 3.0]) Qk U Qs Cv)
    (hU : U ≠ 0) : 1 / Cn = 1 / 2.0 + 1 / 3.0 ∧ (1 / 2.0 + 1 / 3.0 : ℝ) = 5 / 6 ∧ Cn = 1.2 ∧ Cv = 5.0 := by
  have a := vsota_c hv.vsak hv.vsota hv.skupaj hU
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at a
  exact ⟨(zap_23 h hQ).1, by norm_num, (zap_23 h hQ).2, by rw [a]; norm_num⟩

example := kviz_4c zap_23_je (by norm_num) vzp_23_je (by norm_num)

/-- Preveri se 5: razmik se podvoji, naboj ostane; kapaciteta se razpolovi, napetost podvoji, polje med ploščama ostane enako.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-5c
besedilo: »$C = \varepsilon\varepsilon_0S/d$ se pri dvojnem razmiku razpolovi. Naboj odklopljenega kondenzatorja je stalen, zato se $U = Q/C$ podvoji; polje $E = U/d$ ostane enako.« -/
theorem kviz_5c {ε S d Q U U' C C' : ℝ} {E E' : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0) (h : Kond ε S d Q E U C)
    (h' : Kond ε S (2 * d) Q E' U' C') :
    C = ε * S / d ∧ C' = C / 2 ∧ U' = Q / C' ∧ U' = 2 * U ∧ ∀ x ∈ Set.Ioo 0 d, E' x = E x ∧ E' x = U' / (2 * d) := by
  have u : U' = 2 * U := by rw [kond_U h' (by linarith), kond_U h hd]; ring
  have hU' : U' ≠ 0 := by rw [u]; exact mul_ne_zero two_ne_zero hU
  have c := kond_C h hε hS hd hU
  have c' := kond_C h' hε hS (by linarith) hU'
  have hC : C' ≠ 0 := by rw [c']; positivity
  refine ⟨c, by rw [c, c']; field_simp, by rw [h'.kapaciteta]; field_simp, u, fun x hx => ?_⟩
  have e := (kond_polje h' (by linarith) x).1 hx.1 (by linarith [hx.2])
  exact ⟨by rw [e, (kond_polje h hd x).1 hx.1 hx.2], by rw [e, kond_U h' (by linarith)]; field_simp⟩

/-- Preveri se 5: če bi napetost pri dvojnem razmiku ostala enaka, bi se moral spremeniti naboj; pri odklopljenem (isti Q) se napetost spremeni.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-5a
besedilo: »Napetost ostane enaka le, če je kondenzator priključen na vir; odklopljen ohrani naboj.« -/
theorem kviz_5a {ε S d Q Q' U U' C C' : ℝ} {E E' : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0) (h : Kond ε S d Q E U C)
    (h' : Kond ε S (2 * d) Q' E' U' C') : (U' = U → Q' ≠ Q) ∧ (Q' = Q → U' ≠ U) := by
  have k : Q' = Q → U' ≠ U := fun e => by
    subst e; rw [(kviz_5c hε hS hd hU h h').2.2.2.1]; intro h0; exact hU (by linarith)
  exact ⟨fun a b => k b a, k⟩

/-- Preveri se 5: pri stalnem naboju Q > 0 manjša (polovična) kapaciteta pomeni večjo napetost, ne polovične.
trditev: UNI-ULFKKT-FIZ/elektrostatika#kviz-5b
besedilo: »Razpolovi se kapaciteta, ne napetost; pri stalnem naboju je $U = Q/C$, zato manjša kapaciteta pomeni večjo napetost.« -/
theorem kviz_5b {ε S d Q U U' C C' : ℝ} {E E' : ℝ → ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : 0 < U) (h : Kond ε S d Q E U C)
    (h' : Kond ε S (2 * d) Q E' U' C') : C' = C / 2 ∧ U' = Q / C' ∧ C' < C ∧ U < U' ∧ U' ≠ U / 2 := by
  have k := kviz_5c hε hS hd hU.ne' h h'
  have : 0 < C := by rw [k.1]; positivity
  refine ⟨k.2.1, k.2.2.1, by rw [k.2.1]; linarith, by rw [k.2.2.2.1]; linarith, by rw [k.2.2.2.1]; intro h0; linarith⟩

/-- Isti naboj 1 na dvojnem razmiku.
pomozno -/
theorem kz3 : Kond 1 1 (2 * 1) (1 * 1 / 1 * 1) (kondE 1 1 (2 * 1) 2) 2 (1 * 1 / (2 * 1)) := by
  have := kond_je (ε := 1) (S := 1) (d := 2 * 1) one_pos one_pos (by norm_num) 2
  rwa [show (1 * 1 / (2 * 1) * 2 : ℝ) = 1 * 1 / 1 * 1 by norm_num] at this

example := (kviz_5c one_pos one_pos one_pos one_ne_zero kz1 kz3).2.2.2.2 (1 / 2) (by norm_num)
example := (kviz_5a one_pos one_pos one_pos one_ne_zero kz1 kz3).2 rfl
example := (kviz_5a one_pos one_pos one_pos one_ne_zero kz1 (kond_je (ε := 1) (S := 1) (d := 2 * 1) one_pos one_pos (by norm_num) 1)).1 rfl
example := kviz_5b one_pos one_pos one_pos one_pos kz1 kz3

end Evklid.Lekcije.UNI_ULFKKT_FIZ.Elektrostatika
