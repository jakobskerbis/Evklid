/-
vir: content/lessons/UNI-ULFKKT-MAT/vrste.md
sha256: 3bf450a9928c241bd52fc79c11fc1557c112e69f02f91ec8943a9c04aa66053e
Model: vsota vrste je limita delnih vsot, kot v lekciji. Za zaporedje `a : ℕ → ℝ` je `V0 a S` trditev ∑_{n≥0} aₙ = S (delne vsote
a₀ + … + a_{n−1} gredo proti S), `V1 a S` pa ∑_{n≥1} aₙ = S (delne vsote a₁ + … + aₙ gredo proti S); `K0 a`, `K1 a` pomenita, da taka
vrsta konvergira (obstaja S), `¬ K1 a`, da divergira. Zajema tudi pogojno konvergenco (Mathlibov `Summable` pomeni absolutno).
Enote (mg, h, K, cm⁻¹) so izpuščene; numerični približki so dokazani z mejami.
Ni v Leanu: Riemannov izrek o prerazporeditvi pogojno konvergentnih vrst (za absolutno konvergentne je neodvisnost vsote dokazana),
enakomerna konvergenca, splošni izrek o členoma odvajanju in integriranju, polmer R = 0 ali ∞ v formuli z limito kvocientov (dokazano
za 0 < R < ∞; korenska formula zajame tudi R = ∞, Cauchy-Hadamardova vse primere), delne vsote harmonične vrste 14,4 pri milijonu in 21
pri milijardi členov ter primerjava z ln n, relativna napaka 0,5 % približka ln(1 − x) ≈ −x, dokaz konvergence ∑ 1/nᵖ za p > 1 z
združevanjem v skupine (konvergenca sama je dokazana), nasveti za izbiro kriterija, spektroskopske konstante, risba.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.Vrste

open Filter Topology Real

/-- ∑_{n≥0} aₙ = S. -/
def V0 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a k) atTop (𝓝 S)

/-- ∑_{n≥1} aₙ = S. -/
def V1 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 S)

/-- Vrsta ∑_{n≥0} aₙ konvergira. -/
def K0 (a : ℕ → ℝ) : Prop := ∃ S, V0 a S

/-- Vrsta ∑_{n≥1} aₙ konvergira. -/
def K1 (a : ℕ → ℝ) : Prop := ∃ S, V1 a S

/-- pomozno -/
theorem v0 {a : ℕ → ℝ} {S : ℝ} (h : HasSum a S) : V0 a S := h.tendsto_sum_nat

/-- pomozno -/
theorem v1 {a : ℕ → ℝ} {S : ℝ} (h : HasSum (fun n => a (n + 1)) S) : V1 a S := h.tendsto_sum_nat

/-- pomozno -/
theorem v1_v0 {a : ℕ → ℝ} {S : ℝ} : V1 a S ↔ V0 a (a 0 + S) := by
  unfold V0 V1
  rw [← tendsto_add_atTop_iff_nat (f := fun n => ∑ k ∈ Finset.range n, a k) 1]
  simp only [Finset.sum_range_succ']
  constructor
  · intro h; rw [add_comm]; exact h.add_const _
  · intro h
    have := h.sub_const (a 0)
    simpa using this

/-- pomozno -/
theorem k1_k0 {a : ℕ → ℝ} : K1 a ↔ K0 a := by
  constructor
  · rintro ⟨S, h⟩; exact ⟨_, v1_v0.mp h⟩
  · rintro ⟨S, h⟩; exact ⟨S - a 0, v1_v0.mpr (by simpa using h)⟩

/-- pomozno -/
theorem k0_sum {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : K0 a ↔ Summable a :=
  ⟨fun ⟨S, h⟩ => ⟨S, (hasSum_iff_tendsto_nat_of_nonneg h0 S).mpr h⟩, fun h => ⟨_, v0 h.hasSum⟩⟩

/-- pomozno -/
theorem k1_sum {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : K1 a ↔ Summable a := k1_k0.trans (k0_sum h0)

/-- pomozno -/
theorem enolicna {a : ℕ → ℝ} {S T : ℝ} (h : V0 a S) (h' : V0 a T) : S = T := tendsto_nhds_unique h h'

/-- Potrebni pogoj.
pomozno -/
theorem pot {a : ℕ → ℝ} (h : K0 a) : Tendsto a atTop (𝓝 0) := by
  obtain ⟨S, h⟩ := h
  have h1 := (h.comp (tendsto_add_atTop_nat 1)).sub h
  rw [sub_self] at h1
  refine h1.congr fun n => ?_
  simp [Finset.sum_range_succ]

/-- Sprememba končno mnogo členov ne vpliva na konvergenco.
pomozno -/
theorem koncno {a b : ℕ → ℝ} (N : ℕ) (h : ∀ n ≥ N, a n = b n) (ha : K0 a) : K0 b := by
  obtain ⟨S, hS⟩ := ha
  refine ⟨S + (∑ k ∈ Finset.range N, b k - ∑ k ∈ Finset.range N, a k), ?_⟩
  refine (hS.add_const (∑ k ∈ Finset.range N, b k - ∑ k ∈ Finset.range N, a k)).congr' ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  simp only [Finset.sum_range_add]
  rw [Finset.sum_congr rfl fun k _ => h (N + k) (Nat.le_add_right _ _)]
  ring

/-- Harmonična vrsta divergira.
pomozno -/
theorem harm : ¬ K1 fun n => 1 / (n : ℝ) := by
  rw [k1_sum fun n => by positivity]; exact Real.not_summable_one_div_natCast

/-- pomozno -/
theorem pser (p : ℝ) : (K1 fun n => 1 / (n : ℝ) ^ p) ↔ 1 < p := by
  rw [k1_sum fun n => by positivity]; exact Real.summable_one_div_nat_rpow

/-- pomozno -/
theorem pser2 : K1 fun n => 1 / (n : ℝ) ^ 2 := by
  rw [k1_sum fun n => by positivity]; exact Real.summable_one_div_nat_pow.mpr one_lt_two

/-- pomozno -/
theorem lim1n : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat

/-! ## Razlaga -/

/-- Definicija: vrsta konvergira, če konvergira zaporedje delnih vsot Sₙ = a₁ + … + aₙ; vsota je njegova limita (ena sama).
trditev: UNI-ULFKKT-MAT/vrste#konvergenca-vrste
besedilo: »Vrsta **konvergira**, če zaporedje delnih vsot $(S_n)$ konvergira; limito $S = \lim_{n \to \infty} S_n$ imenujemo **vsota vrste** in pišemo $\sum a_n = S$. Če limita ne obstaja (ali je neskončna), vrsta **divergira**.« -/
theorem konvergenca_vrste (a : ℕ → ℝ) :
    (K1 a ↔ ∃ S, Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 S)) ∧
    (∀ S, V1 a S ↔ Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 S)) ∧ ∀ S T, V1 a S → V1 a T → S = T :=
  ⟨Iff.rfl, fun _ => Iff.rfl, fun _ _ h h' => tendsto_nhds_unique h h'⟩

example := (konvergenca_vrste fun _ => 0).2.2 0 0 (by simp [V1]) (by simp [V1])

/-- pomozno -/
theorem geoK {a : ℝ} (ha : a ≠ 0) (q : ℝ) : (K0 fun n => a * q ^ n) ↔ |q| < 1 := by
  constructor
  · intro h
    by_contra hq
    have hq := not_lt.mp hq
    have h1 := (pot h).abs
    rw [abs_zero] at h1
    have := ge_of_tendsto' h1 (b := |a|) fun n => by
      rw [abs_mul, abs_pow]; exact le_mul_of_one_le_right (abs_nonneg a) (one_le_pow₀ hq)
    exact ha (abs_nonpos_iff.mp this)
  · intro h; exact ⟨_, v0 ((hasSum_geometric_of_abs_lt_one h).mul_left a)⟩

/-- pomozno -/
theorem geoV (a : ℝ) {q : ℝ} (h : |q| < 1) : V0 (fun n => a * q ^ n) (a / (1 - q)) := by
  rw [div_eq_mul_inv]; exact v0 ((hasSum_geometric_of_abs_lt_one h).mul_left a)

/-- Geometrijska vrsta (a ≠ 0) konvergira natanko za |q| < 1; vsota je a/(1 − q).
trditev: UNI-ULFKKT-MAT/vrste#geometrijska-izrek
besedilo: »*Izrek.* Naj bo $a \ne 0$. Geometrijska vrsta konvergira natanko tedaj, ko je $|q| < 1$, in tedaj je« -/
theorem geometrijska_izrek {a : ℝ} (ha : a ≠ 0) (q : ℝ) : ((K0 fun n => a * q ^ n) ↔ |q| < 1) ∧
    (|q| < 1 → V0 (fun n => a * q ^ n) (a / (1 - q))) := ⟨geoK ha q, geoV a⟩

example := (geometrijska_izrek one_ne_zero (1 / 2)).2 (by norm_num [abs_of_pos])

/-- Vsota geometrijske vrste.
trditev: UNI-ULFKKT-MAT/vrste#geometrijska-vsota
besedilo: »$$\sum_{n=0}^{\infty} a\,q^n = \frac{a}{1 - q}, \qquad |q| < 1.$$« -/
theorem geometrijska_vsota (a : ℝ) {q : ℝ} (h : |q| < 1) : V0 (fun n => a * q ^ n) (a / (1 - q)) := geoV a h

example := geometrijska_vsota 1 (q := 1 / 2) (by norm_num [abs_of_pos])

/-- Dokaz: (1 − q)Sₙ = a(1 − qⁿ⁺¹), Sₙ = a(1 − qⁿ⁺¹)/(1 − q); |q| < 1: qⁿ⁺¹ → 0 in Sₙ → a/(1 − q); |q| ≥ 1: |aqⁿ| ≥ |a| > 0, divergira; pravilo »prvi člen/(1 − q)« pri vsakem začetnem indeksu m.
trditev: UNI-ULFKKT-MAT/vrste#geometrijska-dokaz
besedilo: »*Dokaz.* Za $q \ne 1$ odštejemo $S_n = a + aq + \dots + aq^n$ in $qS_n = aq + \dots + aq^{n+1}$: $(1 - q)S_n = a(1 - q^{n+1})$, torej $S_n = a\,\dfrac{1 - q^{n+1}}{1 - q}$. Če je $|q| < 1$, gre $q^{n+1} \to 0$ in $S_n \to \frac{a}{1 - q}$. Če je $|q| \ge 1$, je $|aq^n| \ge |a| > 0$, členi ne gredo proti $0$ in vrsta po potrebnem pogoju (točka 4) divergira. Pravilo »vsota = prvi člen deljeno z $(1 - q)$« velja ne glede na to, pri katerem indeksu se vrsta začne.« -/
theorem geometrijska_dokaz {a : ℝ} (ha : a ≠ 0) (q : ℝ) :
    (∀ n : ℕ, (1 - q) * ∑ k ∈ Finset.range (n + 1), a * q ^ k = a * (1 - q ^ (n + 1))) ∧
    (q ≠ 1 → ∀ n : ℕ, ∑ k ∈ Finset.range (n + 1), a * q ^ k = a * ((1 - q ^ (n + 1)) / (1 - q))) ∧
    (|q| < 1 → Tendsto (fun n : ℕ => q ^ (n + 1)) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ => ∑ k ∈ Finset.range (n + 1), a * q ^ k) atTop (𝓝 (a / (1 - q))) ∧
      ∀ m : ℕ, V0 (fun n => a * q ^ (m + n)) (a * q ^ m / (1 - q))) ∧
    (1 ≤ |q| → (∀ n : ℕ, |a| ≤ |a * q ^ n|) ∧ 0 < |a| ∧ ¬ Tendsto (fun n : ℕ => a * q ^ n) atTop (𝓝 0) ∧
      ¬ K0 fun n => a * q ^ n) := by
  have h1 : ∀ n : ℕ, (1 - q) * ∑ k ∈ Finset.range (n + 1), a * q ^ k = a * (1 - q ^ (n + 1)) := fun n => by
    rw [← Finset.mul_sum]
    linear_combination (-a) * geom_sum_mul q (n + 1)
  refine ⟨h1, fun hq n => ?_, fun hq => ⟨?_, (tendsto_add_atTop_iff_nat 1).mpr (geoV a hq), fun m => ?_⟩, fun hq => ?_⟩
  · have : 1 - q ≠ 0 := sub_ne_zero.mpr hq.symm
    rw [← mul_div_assoc, eq_div_iff this, mul_comm, h1]
  · exact (tendsto_add_atTop_iff_nat 1).mpr (tendsto_pow_atTop_nhds_zero_of_abs_lt_one hq)
  · have := geoV (a * q ^ m) hq
    simpa only [mul_assoc, ← pow_add] using this
  · have h2 : ∀ n : ℕ, |a| ≤ |a * q ^ n| := fun n => by
      rw [abs_mul, abs_pow]; exact le_mul_of_one_le_right (abs_nonneg a) (one_le_pow₀ hq)
    refine ⟨h2, abs_pos.mpr ha, fun h => ?_, fun h => absurd ((geoK ha q).mp h) (not_lt.mpr hq)⟩
    have := h.abs
    rw [abs_zero] at this
    exact ha (abs_nonpos_iff.mp (ge_of_tendsto' this h2))

example := (geometrijska_dokaz one_ne_zero (1 / 2)).2.1 (by norm_num)
example := (geometrijska_dokaz one_ne_zero (1 / 2)).2.2.1 (by norm_num [abs_of_pos])
example := (geometrijska_dokaz one_ne_zero 2).2.2.2 (by norm_num)

/-- 0,999… = 0,9/(1 − 0,1) = 1; vsaka delna vsota je manjša od 1, limita je 1.
trditev: UNI-ULFKKT-MAT/vrste#premisli-devet
besedilo: »To je geometrijska vrsta s prvim členom $0{,}9$ in $q = 0{,}1$, zato je vsota $\frac{0{,}9}{1 - 0{,}1} = 1$. Vsaka delna vsota je manjša od $1$, limita delnih vsot pa je natanko $1$.« -/
theorem premisli_devet : V0 (fun n => 0.9 * 0.1 ^ n) (0.9 / (1 - 0.1)) ∧ (0.9 : ℝ) / (1 - 0.1) = 1 ∧
    V0 (fun n => 0.9 * 0.1 ^ n) 1 ∧ ∀ n : ℕ, ∑ k ∈ Finset.range n, (0.9 : ℝ) * 0.1 ^ k < 1 := by
  have h : V0 (fun n => 0.9 * 0.1 ^ n) (0.9 / (1 - 0.1)) := geoV 0.9 (by norm_num [abs_of_pos])
  have e : (0.9 : ℝ) / (1 - 0.1) = 1 := by norm_num
  refine ⟨h, e, by rwa [e] at h, fun n => ?_⟩
  have k : ∑ k ∈ Finset.range n, (0.9 : ℝ) * 0.1 ^ k = 1 - 0.1 ^ n := by
    rw [← Finset.mul_sum]
    linear_combination (-1) * geom_sum_mul (0.1 : ℝ) n
  rw [k]
  have : (0 : ℝ) < 0.1 ^ n := by positivity
  linarith

/-- Odvzem ali dodajanje prvih m členov ne vpliva na konvergenco.
pomozno -/
theorem zamik (c : ℕ → ℝ) (m : ℕ) : K0 (fun n => c (n + m)) ↔ K0 c := by
  induction m with
  | zero => exact Iff.rfl
  | succ m ih =>
    have e : (fun n => c (n + (m + 1))) = fun n => c (n + 1 + m) := funext fun n => by congr 1; ring
    rw [e, ← ih]
    exact k1_k0 (a := fun n => c (n + m))

/-- Linearnost in neobčutljivost na končno mnogo členov.
trditev: UNI-ULFKKT-MAT/vrste#lastnosti
besedilo: »**3. Lastnosti.** Če konvergirata $\sum a_n$ in $\sum b_n$, konvergira tudi $\sum(\alpha a_n + \beta b_n) = \alpha\sum a_n + \beta\sum b_n$. Konvergenca se ne spremeni, če spremenimo, dodamo ali odvzamemo končno mnogo členov (vsota se seveda spremeni).« -/
theorem lastnosti {a b : ℕ → ℝ} {A B : ℝ} (ha : V0 a A) (hb : V0 b B) (α β : ℝ) :
    V0 (fun n => α * a n + β * b n) (α * A + β * B) ∧
    (∀ (c : ℕ → ℝ) (N : ℕ), (∀ n ≥ N, a n = c n) → K0 c) ∧ ∀ (c : ℕ → ℝ) (m : ℕ), K0 (fun n => c (n + m)) ↔ K0 c := by
  refine ⟨?_, fun c N h => koncno N h ⟨A, ha⟩, fun c m => zamik c m⟩
  refine ((ha.const_mul α).add (hb.const_mul β)).congr fun n => ?_
  rw [Finset.sum_add_distrib, Finset.mul_sum, Finset.mul_sum]

example := lastnosti (a := fun n => (1 / 2) ^ n) (b := fun n => (1 / 3) ^ n) (v0 hasSum_geometric_two)
  (v0 (hasSum_geometric_of_lt_one (r := 1 / 3) (by norm_num) (by norm_num))) 2 3
example := (lastnosti (v0 hasSum_geometric_two) (v0 hasSum_geometric_two) 2 3).2.1
  (Function.update (fun n => (1 / 2 : ℝ) ^ n) 0 7) 1 (fun n hn => (Function.update_of_ne (by omega) _ _).symm)

/-- pomozno -/
theorem harm_sk (k : ℕ) : 1 + (k : ℝ) / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((i + 1 : ℕ) : ℝ) ∧
    1 / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((2 ^ k + i + 1 : ℕ) : ℝ) := by
  have g : ∀ k : ℕ, 1 / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((2 ^ k + i + 1 : ℕ) : ℝ) := by
    intro k
    have : ∑ _i ∈ Finset.range (2 ^ k), 1 / (2 * (2 : ℝ) ^ k) ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((2 ^ k + i + 1 : ℕ) : ℝ) := by
      refine Finset.sum_le_sum fun i hi => ?_
      have hi : i + 1 ≤ 2 ^ k := Finset.mem_range.mp hi
      refine one_div_le_one_div_of_le (by positivity) ?_
      have : ((i + 1 : ℕ) : ℝ) ≤ ((2 ^ k : ℕ) : ℝ) := Nat.cast_le.mpr hi
      push_cast at this ⊢
      linarith
    refine le_trans ?_ this
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    push_cast
    have : (2 : ℝ) ^ k ≠ 0 := by positivity
    field_simp
    exact le_rfl
  refine ⟨?_, g k⟩
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, mul_two, Finset.sum_range_add]
    have := g k
    push_cast at this ih ⊢
    linarith

/-- Potrebni pogoj z dokazom (aₙ = Sₙ − Sₙ₋₁), harmonična vrsta: 1/n → 0, S_{2^k} ≥ 1 + k/2 (vsaka skupina vsaj 1/2), divergira; aₙ ↛ 0 ⟹ divergenca.
trditev: UNI-ULFKKT-MAT/vrste#potrebni-pogoj
besedilo: »**4. Potrebni pogoj.** *Izrek.* Če vrsta $\sum a_n$ konvergira, potem je $\lim_{n \to \infty} a_n = 0$. *Dokaz:* $a_n = S_n - S_{n-1} \to S - S = 0$. Obratno ne velja: **harmonična vrsta** $\sum \dfrac1n$ ima $a_n \to 0$, pa vendar divergira, ker je $S_{2^k} = 1 + \frac12 + \big(\frac13 + \frac14\big) + \big(\frac15 + \dots + \frac18\big) + \dots \ge 1 + \frac{k}{2}$ (vsaka skupina prispeva vsaj $\frac12$), zato delne vsote niso omejene. Pogoj zato uporabljamo le za dokaz divergence: če $a_n \not\to 0$, vrsta divergira.« -/
theorem potrebni_pogoj :
    (∀ a : ℕ → ℝ, K1 a → Tendsto a atTop (𝓝 0)) ∧
    (∀ (a : ℕ → ℝ) (n : ℕ), a (n + 1) = ∑ k ∈ Finset.range (n + 1), a (k + 1) - ∑ k ∈ Finset.range n, a (k + 1)) ∧
    Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧
    (∀ k : ℕ, 1 + (k : ℝ) / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((i + 1 : ℕ) : ℝ)) ∧
    (∀ k : ℕ, 1 / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((2 ^ k + i + 1 : ℕ) : ℝ)) ∧
    (¬ K1 fun n => 1 / (n : ℝ)) ∧ ∀ a : ℕ → ℝ, ¬ Tendsto a atTop (𝓝 0) → ¬ K1 a :=
  ⟨fun _ h => pot (k1_k0.mp h), fun a n => by rw [Finset.sum_range_succ]; ring, lim1n, fun k => (harm_sk k).1,
    fun k => (harm_sk k).2, harm, fun _ h h' => h (pot (k1_k0.mp h'))⟩

example := potrebni_pogoj.1 (fun n => 1 / (n : ℝ) ^ 2) pser2
example := potrebni_pogoj.2.2.2.2.2.2 (fun _ => 1) (fun h => one_ne_zero (tendsto_nhds_unique tendsto_const_nhds h))

/-- pomozno -/
theorem omej {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : Monotone (fun n => ∑ k ∈ Finset.range n, a (k + 1)) ∧
    (K1 a ↔ ∃ M, ∀ n, ∑ k ∈ Finset.range n, a (k + 1) ≤ M) := by
  have hm : Monotone (fun n => ∑ k ∈ Finset.range n, a (k + 1)) := fun m n h =>
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h) fun i _ _ => h0 _
  refine ⟨hm, fun ⟨S, h⟩ => ⟨S, fun n => hm.ge_of_tendsto h n⟩, fun ⟨M, h⟩ => ⟨_, tendsto_atTop_ciSup hm ⟨M, ?_⟩⟩⟩
  rintro _ ⟨n, rfl⟩; exact h n

/-- Za aₙ ≥ 0 delne vsote naraščajo; vrsta konvergira natanko tedaj, ko so omejene.
trditev: UNI-ULFKKT-MAT/vrste#pozitivni-cleni
besedilo: »Če je $a_n \ge 0$, so delne vsote naraščajoče; ker naraščajoče zaporedje konvergira natanko tedaj, ko je omejeno, vrsta konvergira natanko tedaj, ko so delne vsote omejene.« -/
theorem pozitivni_cleni {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : Monotone (fun n => ∑ k ∈ Finset.range n, a (k + 1)) ∧
    (K1 a ↔ ∃ M, ∀ n, ∑ k ∈ Finset.range n, a (k + 1) ≤ M) := omej h0

example := pozitivni_cleni (a := fun _ => 0) (fun _ => le_rfl)

/-- Primerjalni kriterij (od nekod naprej).
pomozno -/
theorem prim {a b : ℕ → ℝ} (h : ∀ᶠ n in atTop, 0 ≤ a n ∧ a n ≤ b n) (hb : K0 b) : K0 a := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  have hb' : K0 fun n => if N ≤ n then b n else 0 := koncno N (fun n hn => by simp [show N ≤ n from hn]) hb
  have hs := (k0_sum (a := fun n => if N ≤ n then b n else 0) fun n => by
    split_ifs with hn
    · exact (hN n hn).1.trans (hN n hn).2
    · exact le_rfl).mp hb'
  have ha : K0 fun n => if N ≤ n then a n else 0 := by
    have nn : ∀ n, 0 ≤ if N ≤ n then a n else 0 := fun n => by
      split_ifs with hn
      · exact (hN n hn).1
      · exact le_rfl
    refine (k0_sum nn).mpr (Summable.of_nonneg_of_le nn (fun n => ?_) hs)
    split_ifs with hn
    · exact (hN n hn).2
    · exact le_rfl
  exact koncno N (fun n hn => by simp [show N ≤ n from hn]) ha

/-- Primerjalni kriterij: 0 ≤ aₙ ≤ bₙ za dovolj velike n.
trditev: UNI-ULFKKT-MAT/vrste#primerjalni-kriterij
besedilo: »Naj bo $0 \le a_n \le b_n$ za vse dovolj velike $n$. Če $\sum b_n$ konvergira, konvergira tudi $\sum a_n$. Če $\sum a_n$ divergira, divergira tudi $\sum b_n$.« -/
theorem primerjalni_kriterij {a b : ℕ → ℝ} (h : ∀ᶠ n in atTop, 0 ≤ a n ∧ a n ≤ b n) :
    (K1 b → K1 a) ∧ (¬ K1 a → ¬ K1 b) := by
  have k : K1 b → K1 a := fun hb => k1_k0.mpr (prim h (k1_k0.mp hb))
  exact ⟨k, mt k⟩

example := (primerjalni_kriterij (a := fun _ => 0) (b := fun n => 1 / (n : ℝ) ^ 2)
  (Eventually.of_forall fun n => ⟨le_rfl, by positivity⟩)).1 pser2
example := (primerjalni_kriterij (a := fun n => 1 / (n : ℝ)) (b := fun n => 1 / (n : ℝ))
  (Eventually.of_forall fun n => ⟨by positivity, le_rfl⟩)).2 harm

/-- pomozno -/
theorem limprim {a b : ℕ → ℝ} {L : ℝ} (ha : ∀ᶠ n in atTop, 0 < a n) (hb : ∀ᶠ n in atTop, 0 < b n) (hL : 0 < L)
    (h : Tendsto (fun n => a n / b n) atTop (𝓝 L)) : K1 a ↔ K1 b := by
  have hc : ∀ (c : ℕ → ℝ) (k : ℝ), K0 c → K0 fun n => k * c n := fun c k ⟨S, hS⟩ =>
    ⟨k * S, (hS.const_mul k).congr fun n => by rw [Finset.mul_sum]⟩
  rw [k1_k0, k1_k0]
  constructor
  · intro hs
    refine prim (b := fun n => 2 / L * a n) ?_ (hc a _ hs)
    filter_upwards [ha, hb, h.eventually_const_lt (half_lt_self hL)] with n h1 h2 h3
    rw [lt_div_iff₀ h2] at h3
    refine ⟨h2.le, ?_⟩
    rw [div_mul_eq_mul_div, le_div_iff₀ hL]; linarith
  · intro hs
    refine prim (b := fun n => 2 * L * b n) ?_ (hc b _ hs)
    filter_upwards [ha, hb, h.eventually_lt_const (show L < 2 * L by linarith)] with n h1 h2 h3
    rw [div_lt_iff₀ h2] at h3
    exact ⟨h1.le, h3.le⟩

/-- Limitni primerjalni kriterij.
trditev: UNI-ULFKKT-MAT/vrste#limitni-primerjalni
besedilo: »**Limitni primerjalni kriterij.** Če je $a_n, b_n > 0$ in $\lim a_n/b_n = L$ z $0 < L < \infty$, vrsti hkrati konvergirata ali divergirata.« -/
theorem limitni_primerjalni {a b : ℕ → ℝ} {L : ℝ} (ha : ∀ᶠ n in atTop, 0 < a n) (hb : ∀ᶠ n in atTop, 0 < b n) (hL : 0 < L)
    (h : Tendsto (fun n => a n / b n) atTop (𝓝 L)) : (K1 a ↔ K1 b) ∧ (¬ K1 a ↔ ¬ K1 b) :=
  ⟨limprim ha hb hL h, not_congr (limprim ha hb hL h)⟩

example := limitni_primerjalni (a := fun _ => 1) (b := fun _ => 1) (L := 1) (Eventually.of_forall fun _ => one_pos)
  (Eventually.of_forall fun _ => one_pos) one_pos (by simp)

/-- Kvocientni kriterij.
pomozno -/
theorem kvoc {a : ℕ → ℝ} {L : ℝ} (ha : ∀ᶠ n in atTop, 0 < a n) (h : Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 L)) :
    (L < 1 → K1 a) ∧ (1 < L → ¬ K1 a) := by
  have hn : Tendsto (fun n => ‖a (n + 1)‖ / ‖a n‖) atTop (𝓝 L) := by
    refine h.congr' ?_
    filter_upwards [ha, (tendsto_add_atTop_nat 1).eventually ha] with n h1 h2
    rw [Real.norm_of_nonneg h1.le, Real.norm_of_nonneg h2.le]
  refine ⟨fun hL => k1_k0.mpr ⟨_, v0 (summable_of_ratio_test_tendsto_lt_one hL (ha.mono fun n h => h.ne') hn).hasSum⟩,
    fun hL hk => ?_⟩
  have h0 := pot (k1_k0.mp hk)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ha.and (h.eventually_const_lt hL))
  have hm : ∀ m, a N ≤ a (N + m) := fun m => by
    induction m with
    | zero => exact le_rfl
    | succ m ih =>
      have := hN (N + m) (Nat.le_add_right _ _)
      have h2 := (lt_div_iff₀ this.1).mp this.2
      rw [one_mul] at h2
      exact ih.trans h2.le
  have := ge_of_tendsto' ((tendsto_add_atTop_iff_nat N).mpr h0) fun m => by rw [add_comm]; exact hm m
  exact absurd (hN N le_rfl).1 (not_lt.mpr this)

/-- pomozno -/
theorem kvoc1 : Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) ∧
    Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ) ^ 2) / (1 / (n : ℝ) ^ 2)) atTop (𝓝 1) := by
  have h : Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) := by
    refine tendsto_natCast_div_add_atTop (1 : ℝ) |>.congr fun n => ?_
    push_cast
    rw [div_div_eq_mul_div, div_one, one_div, inv_mul_eq_div]
  refine ⟨h, ?_⟩
  have h2 := h.pow 2
  rw [one_pow] at h2
  exact h2.congr fun n => by rw [div_pow, div_pow, div_pow, one_pow]

/-- Kvocientni kriterij; pri L = 1 ne odloči (∑ 1/n divergira, ∑ 1/n² konvergira, obe imata L = 1).
trditev: UNI-ULFKKT-MAT/vrste#kvocientni-kriterij
besedilo: »Naj bo $a_n > 0$ in naj obstaja $L = \lim \dfrac{a_{n+1}}{a_n}$. Pri $L < 1$ vrsta konvergira, pri $L > 1$ divergira, pri $L = 1$ kriterij ne odloči.« -/
theorem kvocientni_kriterij : (∀ (a : ℕ → ℝ) (L : ℝ), (∀ n ≥ 1, 0 < a n) → Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 L) →
      (L < 1 → K1 a) ∧ (1 < L → ¬ K1 a)) ∧
    (Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) ∧ ¬ K1 fun n => 1 / (n : ℝ)) ∧
    Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ) ^ 2) / (1 / (n : ℝ) ^ 2)) atTop (𝓝 1) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 :=
  ⟨fun _ _ h0 h => kvoc (eventually_atTop.mpr ⟨1, h0⟩) h, ⟨kvoc1.1, harm⟩, kvoc1.2, pser2⟩

example := (kvocientni_kriterij.1 (fun n => (1 / 2 : ℝ) ^ n) (1 / 2) (fun n _ => by positivity)
  (tendsto_const_nhds.congr fun n => by rw [pow_succ]; field_simp)).1 (by norm_num)
example := (kvocientni_kriterij.1 (fun n => (2 : ℝ) ^ n) 2 (fun n _ => by positivity)
  (tendsto_const_nhds.congr fun n => by rw [pow_succ]; field_simp)).2 (by norm_num)

/-- pomozno -/
theorem koren {a : ℕ → ℝ} {L : ℝ} (h0 : ∀ n, 0 ≤ a n) (h : Tendsto (fun n : ℕ => a n ^ (1 / (n : ℝ))) atTop (𝓝 L)) :
    (L < 1 → K1 a) ∧ (1 < L → ¬ K1 a) := by
  have e : ∀ n ≥ 1, (a n ^ (1 / (n : ℝ))) ^ n = a n := fun n hn => by
    rw [one_div]; exact Real.rpow_inv_natCast_pow (h0 n) (by omega)
  have hL0 : 0 ≤ L := ge_of_tendsto' h fun n => Real.rpow_nonneg (h0 n) _
  constructor
  · intro hL
    obtain ⟨q, hq1, hq2⟩ := exists_between hL
    refine k1_k0.mpr (prim (b := fun n => 1 * q ^ n) ?_
      ((geoK one_ne_zero q).mpr (by rw [abs_of_pos (hL0.trans_lt hq1)]; exact hq2)))
    filter_upwards [h.eventually_lt_const hq1, eventually_ge_atTop 1] with n h1 h2
    refine ⟨h0 n, ?_⟩
    rw [one_mul, ← e n h2]
    exact pow_le_pow_left₀ (Real.rpow_nonneg (h0 n) _) h1.le n
  · intro hL hk
    have h1 := pot (k1_k0.mp hk)
    obtain ⟨n, hn1, hn2, hn3⟩ := ((h.eventually_const_lt hL).and ((eventually_ge_atTop 1).and
      (h1.eventually_lt_const one_pos))).exists
    have := one_le_pow₀ (n := n) hn1.le
    rw [e n hn2] at this
    linarith

/-- Korenski kriterij (ⁿ√aₙ = aₙ^(1/n)); pri L = 1 ne odloči: aₙ = 1 divergira, 1/n² konvergira in obe imata L = 1.
trditev: UNI-ULFKKT-MAT/vrste#korenski-kriterij
besedilo: »**Korenski (Cauchyjev) kriterij.** Naj bo $a_n \ge 0$ in naj obstaja $L = \lim \sqrt[n]{a_n}$. Pri $L < 1$ konvergira, pri $L > 1$ divergira, pri $L = 1$ ne odloči.« -/
theorem korenski_kriterij : (∀ (a : ℕ → ℝ) (L : ℝ), (∀ n, 0 ≤ a n) →
      Tendsto (fun n : ℕ => a n ^ (1 / (n : ℝ))) atTop (𝓝 L) → (L < 1 → K1 a) ∧ (1 < L → ¬ K1 a)) ∧
    (Tendsto (fun n : ℕ => (1 : ℝ) ^ (1 / (n : ℝ))) atTop (𝓝 1) ∧ ¬ K1 fun _ => 1) ∧
    Tendsto (fun n : ℕ => (1 / (n : ℝ) ^ 2) ^ (1 / (n : ℝ))) atTop (𝓝 1) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 := by
  refine ⟨fun _ _ => koren, ⟨by simp, fun h => one_ne_zero (tendsto_nhds_unique tendsto_const_nhds (pot (k1_k0.mp h)))⟩, ?_,
    pser2⟩
  have h := ((tendsto_rpow_div.comp tendsto_natCast_atTop_atTop).pow 2).inv₀ (by norm_num)
  simp only [one_pow, inv_one] at h
  refine h.congr fun n => ?_
  have hn : (0 : ℝ) ≤ n := n.cast_nonneg
  simp only [Function.comp]
  rw [one_div ((n : ℝ) ^ 2), Real.inv_rpow (by positivity), ← Real.rpow_natCast, ← Real.rpow_natCast,
    ← Real.rpow_mul hn, ← Real.rpow_mul hn, mul_comm]

example := (korenski_kriterij.1 (fun _ => 0) 0 (fun _ => le_rfl) (by
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  rw [Real.zero_rpow (by have : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
                         positivity)])).1 one_pos
example := (korenski_kriterij.1 (fun n => 2 ^ n) 2 (fun n => by positivity) (by
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  rw [one_div]; exact (Real.pow_rpow_inv_natCast (by norm_num) (by omega)).symm)).2 one_lt_two

/-- pomozno -/
theorem integ {f : ℝ → ℝ} (h0 : ∀ x ≥ 1, 0 < f x) (hf : AntitoneOn f (Set.Ici 1)) :
    (∀ n : ℕ, ∑ k ∈ Finset.range n, f ((k + 1 : ℕ) + 1) ≤ ∫ x in (1 : ℝ)..(1 + n), f x ∧
      ∫ x in (1 : ℝ)..(1 + n), f x ≤ ∑ k ∈ Finset.range n, f ((k + 1 : ℕ))) ∧
    ((K1 fun n => f n) ↔ ∃ L, Tendsto (fun x : ℝ => ∫ t in (1 : ℝ)..x, f t) atTop (𝓝 L)) := by
  have hs : ∀ n : ℕ, AntitoneOn f (Set.Icc 1 (1 + n)) := fun n => hf.mono fun x hx => hx.1
  have key : ∀ n : ℕ, ∑ k ∈ Finset.range n, f ((k + 1 : ℕ) + 1) ≤ ∫ x in (1 : ℝ)..(1 + n), f x ∧
      ∫ x in (1 : ℝ)..(1 + n), f x ≤ ∑ k ∈ Finset.range n, f ((k + 1 : ℕ)) := fun n => by
    have a := (hs n).sum_le_integral
    have b := (hs n).integral_le_sum
    refine ⟨le_trans (le_of_eq (Finset.sum_congr rfl fun k _ => ?_)) a, b.trans (le_of_eq (Finset.sum_congr rfl fun k _ => ?_))⟩
    · congr 1; push_cast; ring
    · congr 1; push_cast; ring
  refine ⟨key, ?_⟩
  have hi : ∀ x y : ℝ, 1 ≤ x → 1 ≤ y → IntervalIntegrable f MeasureTheory.volume x y := fun x y hx hy =>
    (hf.mono fun z (hz : z ∈ Set.uIcc x y) => (le_min hx hy).trans hz.1).intervalIntegrable
  have hm : ∀ x y : ℝ, 1 ≤ x → x ≤ y → ∫ t in (1 : ℝ)..x, f t ≤ ∫ t in (1 : ℝ)..y, f t := fun x y hx hxy => by
    rw [← intervalIntegral.integral_add_adjacent_intervals (hi 1 x le_rfl hx) (hi x y hx (hx.trans hxy))]
    have := intervalIntegral.integral_nonneg (μ := MeasureTheory.volume) hxy fun t ht => (h0 t (hx.trans ht.1)).le
    linarith
  have hsum : Monotone fun n => ∑ k ∈ Finset.range n, f ((k + 1 : ℕ)) := fun m n h =>
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h) fun i _ _ => (h0 _ (by simp)).le
  constructor
  · rintro ⟨S, hS⟩
    have hb : ∀ n : ℕ, ∫ x in (1 : ℝ)..(1 + n), f x ≤ S := fun n => (key n).2.trans (hsum.ge_of_tendsto hS n)
    have hb' : ∀ x : ℝ, 1 ≤ x → ∫ t in (1 : ℝ)..x, f t ≤ S := fun x hx => by
      obtain ⟨n, hn⟩ := exists_nat_ge x
      exact (hm x (1 + n) hx (by linarith)).trans (hb n)
    have hmon : Monotone fun x : ℝ => ∫ t in (1 : ℝ)..(max 1 x), f t := fun x y hxy =>
      hm _ _ (le_max_left _ _) (max_le_max le_rfl hxy)
    refine ⟨_, (tendsto_atTop_ciSup hmon ⟨S, ?_⟩).congr' ?_⟩
    · rintro _ ⟨x, rfl⟩; exact hb' _ (le_max_left _ _)
    · filter_upwards [eventually_ge_atTop 1] with x hx
      simp only [max_eq_right hx]
  · rintro ⟨L, hL⟩
    have h1 : ∀ n : ℕ, ∫ x in (1 : ℝ)..(1 + n), f x ≤ L := fun n =>
      ge_of_tendsto hL (by filter_upwards [eventually_ge_atTop (1 + n : ℝ)] with y hy
                           exact hm _ _ (by simp) hy)
    have hbd : ∀ n, ∑ k ∈ Finset.range n, f ((k + 1 : ℕ)) ≤ f 1 + L := fun n => by
      refine (hsum (Nat.le_succ n)).trans ?_
      simp only [Nat.succ_eq_add_one, Finset.sum_range_succ']
      have := (key n).1.trans (h1 n)
      push_cast at this ⊢
      linarith
    exact ⟨_, tendsto_atTop_ciSup hsum ⟨f 1 + L, by rintro _ ⟨n, rfl⟩; exact hbd n⟩⟩

/-- Integralski kriterij (∫₁^∞ konvergira: ∫₁ˣ f ima limito) z ocenama a₂ + … + aₙ₊₁ ≤ ∫₁ⁿ⁺¹ f ≤ a₁ + … + aₙ.
trditev: UNI-ULFKKT-MAT/vrste#integralski-kriterij
besedilo: »Če je $f$ pozitivna in padajoča na $[1, \infty)$ in $a_n = f(n)$, potem $\sum a_n$ konvergira natanko tedaj, ko konvergira posplošeni integral $\int_1^\infty f(x)\,\mathrm{d}x$.« -/
theorem integralski_kriterij {f : ℝ → ℝ} (h0 : ∀ x ≥ 1, 0 < f x) (hf : AntitoneOn f (Set.Ici 1)) :
    (∀ n : ℕ, ∑ k ∈ Finset.range n, f ((k + 1 : ℕ) + 1) ≤ ∫ x in (1 : ℝ)..(1 + n), f x ∧
      ∫ x in (1 : ℝ)..(1 + n), f x ≤ ∑ k ∈ Finset.range n, f ((k + 1 : ℕ))) ∧
    ((K1 fun n => f n) ↔ ∃ L, Tendsto (fun x : ℝ => ∫ t in (1 : ℝ)..x, f t) atTop (𝓝 L)) := integ h0 hf

example := integralski_kriterij (f := fun _ => 1) (fun _ _ => one_pos) (fun _ _ _ _ _ => le_rfl)

/-- ∑ 1/nᵖ konvergira natanko za p > 1.
trditev: UNI-ULFKKT-MAT/vrste#posplosena-harmonicna
besedilo: »$$\sum_{n=1}^{\infty} \frac{1}{n^p} \quad \text{konvergira natanko tedaj, ko je } p > 1.$$« -/
theorem posplosena_harmonicna (p : ℝ) : (K1 fun n => 1 / (n : ℝ) ^ p) ↔ 1 < p := pser p

/-- pomozno -/
theorem koren_div : ¬ K1 fun n => 1 / √(n : ℝ) := by
  have := pser (1 / 2)
  simp only [← Real.sqrt_eq_rpow] at this
  rw [this]; norm_num

/-- ∑ 1/n² = π²/6, ∑ 1/√n divergira.
trditev: UNI-ULFKKT-MAT/vrste#zgled-pi
besedilo: »Tako $\sum \frac{1}{n^2}$ konvergira (vsota je $\pi^2/6$), $\sum \frac{1}{\sqrt n}$ pa divergira.« -/
theorem zgled_pi : V1 (fun n => 1 / (n : ℝ) ^ 2) (π ^ 2 / 6) ∧ ¬ K1 fun n => 1 / √(n : ℝ) := by
  refine ⟨v1_v0.mpr ?_, koren_div⟩
  simpa using v0 hasSum_zeta_two

/-- pomozno -/
theorem n2lim : Tendsto (fun n : ℕ => (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 + 1)) atTop (𝓝 1) := by
  have h := (tendsto_natCast_div_add_atTop (1 : ℝ)).comp (tendsto_pow_atTop (α := ℕ) two_ne_zero)
  refine h.congr fun n => ?_
  simp

/-- √n/(n² + 1)·n^(3/2) = n²/(n² + 1) → 1, p = 3/2 > 1, vrsta konvergira.
trditev: UNI-ULFKKT-MAT/vrste#premisli-koren
besedilo: »Stopnja števca je $\frac12$, imenovalca $2$, zato primerjamo z $\frac{1}{n^{3/2}}$: $\frac{\sqrt n}{n^2 + 1} \cdot n^{3/2} = \frac{n^2}{n^2 + 1} \to 1$. Ker je $p = \frac32 > 1$, vrsta konvergira (limitni primerjalni kriterij).« -/
theorem premisli_koren : (2 : ℝ) - 1 / 2 = 3 / 2 ∧
    (∀ n : ℕ, √(n : ℝ) / ((n : ℝ) ^ 2 + 1) * (n : ℝ) ^ (3 / 2 : ℝ) = (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 + 1)) ∧
    Tendsto (fun n : ℕ => (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 + 1)) atTop (𝓝 1) ∧ (3 / 2 : ℝ) > 1 ∧
    K1 fun n => √(n : ℝ) / ((n : ℝ) ^ 2 + 1) := by
  have e : ∀ n : ℕ, √(n : ℝ) / ((n : ℝ) ^ 2 + 1) * (n : ℝ) ^ (3 / 2 : ℝ) = (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 + 1) := fun n => by
    have hn : (0 : ℝ) ≤ n := n.cast_nonneg
    rw [div_mul_eq_mul_div, Real.sqrt_eq_rpow, ← Real.rpow_add_of_nonneg hn (by norm_num) (by norm_num),
      show (1 / 2 + 3 / 2 : ℝ) = (2 : ℕ) by norm_num, Real.rpow_natCast]
  refine ⟨by norm_num, e, n2lim, by norm_num, ?_⟩
  refine (limprim (b := fun n => 1 / (n : ℝ) ^ (3 / 2 : ℝ)) (L := 1) ?_ ?_ one_pos ?_).mpr ((pser _).mpr (by norm_num))
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    positivity
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    positivity
  · refine n2lim.congr fun n => ?_
    rw [← e n, div_div_eq_mul_div, div_one]

/-- Leibnizov kriterij za vrsto ∑_{n≥1} (−1)ⁿ⁺¹ bₙ (delna vsota z n členi).
pomozno -/
theorem leib {b : ℕ → ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) :
    ∃ S, V1 (fun n => (-1) ^ (n + 1) * b n) S ∧
      (∀ m : ℕ, ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) ≤ S ∧
        S ≤ ∑ k ∈ Finset.range (2 * m + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) ∧
      ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ≤ b (n + 1) := by
  have ha : Antitone fun n => b (n + 1) := antitone_nat_of_succ_le fun n => hb (n + 1) (by omega)
  have h1 : Tendsto (fun n => b (n + 1)) atTop (𝓝 0) := (tendsto_add_atTop_iff_nat 1).mpr h0
  obtain ⟨S, hS⟩ := ha.tendsto_alternating_series_of_tendsto_zero h1
  have e : ∀ n : ℕ, ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) = ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b (k + 1) :=
    fun n => Finset.sum_congr rfl fun k _ => by rw [pow_succ, pow_succ]; ring
  have lo := fun m => ha.alternating_series_le_tendsto hS m
  have up := fun m => ha.tendsto_le_alternating_series hS m
  refine ⟨S, by unfold V1; simp only [e]; exact hS, fun m => by rw [e, e]; exact ⟨lo m, up m⟩, fun n => ?_⟩
  rw [e]
  rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
  · have a := lo m
    have b' := up m
    rw [Finset.sum_range_succ, pow_mul] at b'
    norm_num at b'
    rw [abs_le]
    have : 0 ≤ b (2 * m + 1) := le_of_tendsto h1 (by
      filter_upwards [eventually_ge_atTop (2 * m)] with k hk using ha hk)
    constructor <;> linarith
  · have a := lo (m + 1)
    have b' := up m
    rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, Finset.sum_range_succ, pow_succ, pow_mul] at a
    norm_num at a
    rw [abs_le]
    have : 0 ≤ b (2 * m + 1 + 1) := le_of_tendsto h1 (by
      filter_upwards [eventually_ge_atTop (2 * m + 1)] with k hk using ha hk)
    constructor <;> linarith

/-- 1/(1 + t) = ∑_{n<N} (−t)ⁿ + (−t)ᴺ/(1 + t), zato je ln 2 vsota alternirajoče harmonične vrste.
pomozno -/
theorem log2_ocena (N : ℕ) : |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)| ≤ 1 / (N + 1) := by
  have h1 : ∫ t in (0 : ℝ)..1, (1 + t)⁻¹ = log 2 := by
    have := intervalIntegral.integral_comp_add_left (a := 0) (b := 1) (fun x : ℝ => x⁻¹) 1
    rw [this, integral_inv_of_pos (by norm_num) (by norm_num)]; norm_num
  have h2 : ∫ t in (0 : ℝ)..1, ∑ k ∈ Finset.range N, (-t) ^ k = ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1) := by
    rw [intervalIntegral.integral_finsetSum fun i _ => (by fun_prop : Continuous fun t : ℝ => (-t) ^ i).intervalIntegrable _ _]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [intervalIntegral.integral_congr (g := fun t : ℝ => (-1) ^ k * t ^ k) fun t _ => neg_pow t k, intervalIntegral.integral_const_mul, integral_pow]; simp; ring
  have ci : ContinuousOn (fun t : ℝ => (1 + t)⁻¹) (Set.uIcc 0 1) := by
    refine ContinuousOn.inv₀ (by fun_prop) fun t ht => ?_
    rw [Set.uIcc_of_le zero_le_one] at ht
    linarith [ht.1]
  have cs : Continuous fun t : ℝ => ∑ k ∈ Finset.range N, (-t) ^ k := by fun_prop
  rw [← h1, ← h2, ← intervalIntegral.integral_sub ci.intervalIntegrable (cs.intervalIntegrable _ _), ← Real.norm_eq_abs]
  have h3 : ∫ t in (0 : ℝ)..1, t ^ N = 1 / (N + 1) := by rw [integral_pow]; simp
  rw [← h3]
  refine intervalIntegral.norm_integral_le_of_norm_le zero_le_one ?_ ((continuous_pow N).intervalIntegrable _ _)
  refine Eventually.of_forall fun t ht => ?_
  have ht0 : 0 < 1 + t := by linarith [ht.1]
  have g := geom_sum_mul (-t) N
  have e : (1 + t)⁻¹ - ∑ k ∈ Finset.range N, (-t) ^ k = (-t) ^ N * (1 + t)⁻¹ := by
    field_simp
    linear_combination g
  rw [e, norm_mul, norm_pow, norm_neg, Real.norm_of_nonneg ht.1.le, Real.norm_of_nonneg (inv_nonneg.mpr ht0.le)]
  exact mul_le_of_le_one_right (pow_nonneg ht.1.le _) (inv_le_one_of_one_le₀ (by linarith [ht.1]))

/-- Vrsta za ln(1 + u), −1 < u ≤ 1.
pomozno -/
theorem vlog {u : ℝ} (h1 : -1 < u) (h2 : u ≤ 1) : V1 (fun n => (-1) ^ (n + 1) * u ^ n / n) (log (1 + u)) := by
  rcases h2.lt_or_eq with h | rfl
  · have := (hasSum_pow_div_log_of_abs_lt_one (x := -u) (by rw [abs_neg, abs_lt]; exact ⟨h1, h⟩)).neg
    rw [neg_neg, sub_neg_eq_add] at this
    refine v1 (this.congr_fun fun n => ?_)
    rw [neg_pow u (n + 1), pow_succ (-1 : ℝ) (n + 1)]; push_cast; ring
  · unfold V1
    rw [show (1 : ℝ) + 1 = 2 by norm_num, tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) (fun N => ?_) tendsto_one_div_add_atTop_nhds_zero_nat
    have := log2_ocena N
    rw [abs_sub_comm] at this
    rw [Real.norm_eq_abs]
    refine le_trans (le_of_eq ?_) this
    congr 2
    refine Finset.sum_congr rfl fun k _ => ?_
    beta_reduce
    rw [one_pow, pow_succ, pow_succ]; push_cast; ring

/-- Vsota alternirajoče harmonične vrste je ln 2.
trditev: UNI-ULFKKT-MAT/vrste#alternirajoca-harmonicna
besedilo: »Primer: $1 - \frac12 + \frac13 - \frac14 + \dots$ konvergira (vsota je $\ln 2$).« -/
theorem alth : V1 (fun n => (-1) ^ (n + 1) / (n : ℝ)) (log 2) := by
  have := vlog (u := 1) (by norm_num) le_rfl
  norm_num at this ⊢
  exact this

/-- Leibnizov kriterij z oceno napake (bₙ pada proti 0; bₙ ≥ 0 iz tega sledi, zato pogoja bₙ > 0 ne potrebujemo).
trditev: UNI-ULFKKT-MAT/vrste#leibniz
besedilo: »**Leibnizov kriterij:** naj bo $b_n > 0$, zaporedje $(b_n)$ padajoče in $\lim b_n = 0$; potem vrsta $\sum (-1)^{n+1} b_n$ konvergira in za napako velja ocena $|S - S_n| \le b_{n+1}$.« -/
theorem leibniz {b : ℕ → ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) :
    ∃ S, V1 (fun n => (-1) ^ (n + 1) * b n) S ∧
      ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ≤ b (n + 1) := by
  obtain ⟨S, h1, -, h2⟩ := leib hb h0
  exact ⟨S, h1, h2⟩

/-- pomozno -/
theorem pad (n : ℕ) (hn : n ≥ 1) : 1 / ((n + 1 : ℕ) : ℝ) ≤ 1 / (n : ℝ) :=
  one_div_le_one_div_of_le (by exact_mod_cast hn) (by push_cast; linarith)

example := leibniz (b := fun n => 1 / (n : ℝ)) pad lim1n

/-- pomozno -/
theorem absk {a : ℕ → ℝ} (h : K1 fun n => |a n|) : K1 a :=
  k1_k0.mpr ⟨_, v0 ((k1_sum fun n => abs_nonneg (a n)).mp h).of_abs.hasSum⟩

/-- pomozno -/
theorem altabs : (fun n : ℕ => |(-1) ^ (n + 1) / (n : ℝ)|) = fun n : ℕ => 1 / (n : ℝ) := by
  ext n; rw [abs_div, abs_pow, abs_neg, abs_one, one_pow, Nat.abs_cast]

/-- Absolutna konvergenca ⟹ konvergenca (0 ≤ aₙ + |aₙ| ≤ 2|aₙ|); ∑ (−1)ⁿ⁺¹/n konvergira pogojno.
trditev: UNI-ULFKKT-MAT/vrste#absolutna-konvergenca
besedilo: »*Izrek:* **absolutna konvergenca implicira konvergenco**. *Dokaz:* $0 \le a_n + |a_n| \le 2|a_n|$, zato po primerjalnem kriteriju konvergira $\sum (a_n + |a_n|)$, in $\sum a_n = \sum (a_n + |a_n|) - \sum |a_n|$ je razlika konvergentnih vrst. Vrsta, ki konvergira, a ne absolutno, **pogojno konvergira**; primer je $\sum \frac{(-1)^{n+1}}{n}$.« -/
theorem absolutna_konvergenca : (∀ a : ℕ → ℝ, (K1 fun n => |a n|) → K1 a ∧ (K1 fun n => a n + |a n|)) ∧
    (∀ x : ℝ, 0 ≤ x + |x| ∧ x + |x| ≤ 2 * |x| ∧ x = (x + |x|) - |x|) ∧
    (K1 fun n => (-1) ^ (n + 1) / (n : ℝ)) ∧ ¬ K1 fun n : ℕ => |(-1) ^ (n + 1) / (n : ℝ)| := by
  have h2 : ∀ x : ℝ, 0 ≤ x + |x| ∧ x + |x| ≤ 2 * |x| ∧ x = (x + |x|) - |x| := fun x =>
    ⟨by linarith [neg_abs_le x], by linarith [le_abs_self x], by ring⟩
  refine ⟨fun a h => ⟨absk h, ?_⟩, h2, ⟨_, alth⟩, by rw [altabs]; exact harm⟩
  have hs := (k1_sum fun n => abs_nonneg (a n)).mp h
  exact (k1_sum fun n => (h2 (a n)).1).mpr (Summable.of_nonneg_of_le (fun n => (h2 (a n)).1) (fun n => (h2 (a n)).2.1)
    (hs.mul_left 2))

example := absolutna_konvergenca.1 (fun n => 1 / (n : ℝ) ^ 2) (by
  have e : (fun n : ℕ => |1 / (n : ℝ) ^ 2|) = fun n : ℕ => 1 / (n : ℝ) ^ 2 := funext fun n => abs_of_nonneg (by positivity)
  rw [e]; exact pser2)

/-- Jedro izreka o konvergenčnem polmeru (členi so omejeni z M θⁿ).
pomozno -/
theorem jedro {c : ℕ → ℝ} {x₀ x₁ x : ℝ} (h : K0 fun n => c n * (x₁ - x₀) ^ n) (hx : |x - x₀| < |x₁ - x₀|) :
    (∃ M : ℝ, (∀ n, |c n * (x₁ - x₀) ^ n| ≤ M) ∧ ∀ n, |c n * (x - x₀) ^ n| ≤ M * (|x - x₀| / |x₁ - x₀|) ^ n) ∧
      |x - x₀| / |x₁ - x₀| < 1 ∧ K0 fun n => |c n * (x - x₀) ^ n| := by
  have hp : 0 < |x₁ - x₀| := (abs_nonneg _).trans_lt hx
  have hθ : |x - x₀| / |x₁ - x₀| < 1 := (div_lt_one hp).mpr hx
  obtain ⟨M, hM⟩ := (pot h).abs.bddAbove_range
  have h1 : ∀ n, |c n * (x₁ - x₀) ^ n| ≤ M := fun n => hM ⟨n, rfl⟩
  have h2 : ∀ n, |c n * (x - x₀) ^ n| ≤ M * (|x - x₀| / |x₁ - x₀|) ^ n := fun n => by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right (h1 n) (by positivity))
    rw [abs_mul, abs_mul, abs_pow, abs_pow, div_pow]
    have : |x₁ - x₀| ^ n ≠ 0 := by positivity
    field_simp
  refine ⟨⟨M, h1, h2⟩, hθ, (k0_sum fun n => abs_nonneg _).mpr (Summable.of_nonneg_of_le (fun n => abs_nonneg _) h2
    ((summable_geometric_of_lt_one (by positivity) hθ).mul_left M))⟩

open ENNReal in
/-- Vsaka potenčna vrsta ima konvergenčni polmer R ∈ [0, ∞]; jedro dokaza: |cₙ(x − x₀)ⁿ| ≤ Mθⁿ, θ < 1.
trditev: UNI-ULFKKT-MAT/vrste#konvergencni-polmer
besedilo: »*Izrek.* Za vsako potenčno vrsto obstaja **konvergenčni polmer** $R \in [0, \infty]$: vrsta absolutno konvergira za $|x - x_0| < R$ in divergira za $|x - x_0| > R$. *Jedro dokaza:* če vrsta konvergira v točki $x_1$, gredo členi $c_n (x_1 - x_0)^n$ proti $0$ (potrebni pogoj), zato so po absolutni vrednosti omejeni z nekim $M$; za $|x - x_0| < |x_1 - x_0|$ je zato $|c_n (x - x_0)^n| \le M\theta^n$ s $\theta = \frac{|x - x_0|}{|x_1 - x_0|} < 1$, kar je člen konvergentne geometrijske vrste.« -/
theorem konvergencni_polmer (c : ℕ → ℝ) (x₀ : ℝ) :
    (∃ R : ℝ≥0∞, ∀ x : ℝ, (ENNReal.ofReal |x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧
      (R < ENNReal.ofReal |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n)) ∧
    ∀ x₁ x : ℝ, (K0 fun n => c n * (x₁ - x₀) ^ n) → |x - x₀| < |x₁ - x₀| →
      Tendsto (fun n => c n * (x₁ - x₀) ^ n) atTop (𝓝 0) ∧
      (∃ M : ℝ, (∀ n, |c n * (x₁ - x₀) ^ n| ≤ M) ∧ ∀ n, |c n * (x - x₀) ^ n| ≤ M * (|x - x₀| / |x₁ - x₀|) ^ n) ∧
      |x - x₀| / |x₁ - x₀| < 1 := by
  refine ⟨⟨⨆ (y : ℝ) (_ : K0 fun n => c n * (y - x₀) ^ n), ENNReal.ofReal |y - x₀|, fun x => ⟨fun h => ?_, fun h hk => ?_⟩⟩,
    fun x₁ x h hx => ⟨pot h, (jedro h hx).1, (jedro h hx).2.1⟩⟩
  · obtain ⟨y, hy⟩ := lt_iSup_iff.mp h
    obtain ⟨hk, hy⟩ := lt_iSup_iff.mp hy
    exact (jedro hk (lt_of_not_ge fun h => absurd hy (not_lt.mpr (ENNReal.ofReal_le_ofReal h)))).2.2
  · exact absurd h (not_lt.mpr (le_iSup₂_of_le x hk le_rfl))

example := (konvergencni_polmer (fun _ => 1) 0).2 (1 / 2) (1 / 4) ⟨2, by simpa using v0 hasSum_geometric_two⟩
  (by norm_num [abs_of_pos])

/-- pomozno -/
theorem kvk {c : ℕ → ℝ} {x₀ R x : ℝ} (hc : ∀ᶠ n in atTop, c n ≠ 0) (hR : 0 < R)
    (h : Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R)) (hx : x ≠ x₀) :
    Tendsto (fun n => |c (n + 1) * (x - x₀) ^ (n + 1)| / |c n * (x - x₀) ^ n|) atTop (𝓝 (|x - x₀| / R)) := by
  have hx' : |x - x₀| ≠ 0 := abs_ne_zero.mpr (sub_ne_zero.mpr hx)
  refine ((h.inv₀ hR.ne').const_mul |x - x₀|).congr' ?_
  filter_upwards [hc, (tendsto_add_atTop_nat 1).eventually hc] with n h1 h2
  have h1' := abs_ne_zero.mpr h1
  have h2' := abs_ne_zero.mpr h2
  rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_div]
  field_simp
  ring

/-- Polmer iz limite kvocientov.
pomozno -/
theorem polmer {c : ℕ → ℝ} {x₀ R : ℝ} (hc : ∀ᶠ n in atTop, c n ≠ 0) (hR : 0 < R)
    (h : Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R)) (x : ℝ) :
    (x ≠ x₀ → Tendsto (fun n => |c (n + 1) * (x - x₀) ^ (n + 1)| / |c n * (x - x₀) ^ n|) atTop (𝓝 (|x - x₀| / R))) ∧
    (|x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧ (R < |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) := by
  have k := fun hx : x ≠ x₀ => kvk hc hR h hx
  have pos : x ≠ x₀ → ∀ᶠ n in atTop, 0 < |c n * (x - x₀) ^ n| := fun hx => hc.mono fun n hn =>
    abs_pos.mpr (mul_ne_zero hn (pow_ne_zero _ (sub_ne_zero.mpr hx)))
  refine ⟨k, fun hx => ?_, fun hx => ?_⟩
  · by_cases hxx : x = x₀
    · refine (k0_sum fun n => abs_nonneg _).mpr (summable_of_ne_finset_zero (s := {0}) fun n hn => ?_)
      rw [hxx, sub_self, zero_pow (by simpa using hn), mul_zero, abs_zero]
    · exact k1_k0.mp ((kvoc (pos hxx) (k hxx)).1 ((div_lt_one hR).mpr hx))
  · have hxx : x ≠ x₀ := by rintro rfl; rw [sub_self, abs_zero] at hx; linarith
    intro hk
    obtain ⟨R', h1, h2⟩ := exists_between hx
    have hR' : 0 < R' := hR.trans h1
    have := (jedro (x₁ := x) (x := x₀ + R') hk (by rw [add_sub_cancel_left, abs_of_pos hR']; exact h2)).2.2
    have hne : x₀ + R' ≠ x₀ := by linarith
    have hp : ∀ᶠ n in atTop, 0 < |c n * (x₀ + R' - x₀) ^ n| := hc.mono fun n hn =>
      abs_pos.mpr (mul_ne_zero hn (pow_ne_zero _ (sub_ne_zero.mpr hne)))
    refine (kvoc (a := fun n => |c n * (x₀ + R' - x₀) ^ n|) hp (kvk hc hR h hne)).2 ?_ (k1_k0.mpr this)
    rw [add_sub_cancel_left, abs_of_pos hR', lt_div_iff₀ hR]; linarith

/-- Polmer R = lim |cₙ/cₙ₊₁| (0 < R): limita kvocientov je |x − x₀|/R < 1 natanko za |x − x₀| < R; tam absolutna konvergenca, za > R divergenca.
trditev: UNI-ULFKKT-MAT/vrste#polmer-kvocient
besedilo: »Prva formula sledi iz kvocientnega kriterija za $\sum |c_n|\,|x - x_0|^n$: limita kvocientov je $\frac{|x - x_0|}{R}$, ki je manjša od $1$ natanko za $|x - x_0| < R$.« -/
theorem polmer_kvocient {c : ℕ → ℝ} {x₀ R : ℝ} (hc : ∀ᶠ n in atTop, c n ≠ 0) (hR : 0 < R)
    (h : Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R)) (x : ℝ) :
    (x ≠ x₀ → Tendsto (fun n => |c (n + 1) * (x - x₀) ^ (n + 1)| / |c n * (x - x₀) ^ n|) atTop (𝓝 (|x - x₀| / R))) ∧
    (|x - x₀| / R < 1 ↔ |x - x₀| < R) ∧ (|x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧
    (R < |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) :=
  ⟨fun hx => kvk hc hR h hx, div_lt_one hR, (polmer hc hR h x).2.1, (polmer hc hR h x).2.2⟩

example := (polmer_kvocient (c := fun _ => 1) (x₀ := 0) (R := 1) (Eventually.of_forall fun _ => one_ne_zero) one_pos
  (by simp) (1 / 2)).1 (by norm_num)
example := (polmer_kvocient (c := fun _ => 1) (x₀ := 0) (R := 1) (Eventually.of_forall fun _ => one_ne_zero) one_pos
  (by simp) (1 / 2)).2.2.1 (by norm_num [abs_of_pos])
example := (polmer_kvocient (c := fun _ => 1) (x₀ := 0) (R := 1) (Eventually.of_forall fun _ => one_ne_zero) one_pos
  (by simp) 2).2.2.2 (by norm_num)

/-- pomozno -/
theorem vexp (x : ℝ) : V0 (fun n => x ^ n / (n.factorial : ℝ)) (exp x) := by
  have := NormedSpace.expSeries_div_hasSum_exp x
  rw [← Real.exp_eq_exp_ℝ] at this
  exact v0 this

/-- Geometrijska, eksponentna in logaritemska vrsta z območji.
trditev: UNI-ULFKKT-MAT/vrste#znane-vrste
besedilo: »$$\frac{1}{1 - x} = \sum_{n=0}^\infty x^n\ (|x| < 1), \quad \mathrm{e}^x = \sum_{n=0}^\infty \frac{x^n}{n!}\ (x \in \mathbb{R}), \quad \ln(1 + x) = \sum_{n=1}^\infty \frac{(-1)^{n+1}x^n}{n}\ (-1 < x \le 1).$$« -/
theorem znane_vrste : (∀ x : ℝ, |x| < 1 → V0 (fun n => x ^ n) (1 / (1 - x))) ∧
    (∀ x : ℝ, V0 (fun n => x ^ n / (n.factorial : ℝ)) (exp x)) ∧
    ∀ x : ℝ, -1 < x → x ≤ 1 → V1 (fun n => (-1) ^ (n + 1) * x ^ n / n) (log (1 + x)) :=
  ⟨fun x h => by simpa using geoV 1 h, vexp, fun _ => vlog⟩

example := znane_vrste.1 (1 / 2) (by norm_num [abs_of_pos])
example := znane_vrste.2.2 1 (by norm_num) le_rfl

/-! ## Rešeni primeri -/

/-- pomozno -/
theorem p1c (n : ℕ) : (2 : ℝ) ^ (n + 1) / 3 ^ n = 2 * (2 / 3) ^ n := by rw [pow_succ, div_pow]; ring

/-- pomozno -/
theorem p1 : V1 (fun n => (2 : ℝ) ^ (n + 1) / 3 ^ n) 4 := by
  rw [v1_v0]
  have := geoV 2 (q := 2 / 3) (by norm_num [abs_of_pos])
  simp only [p1c]
  norm_num at this ⊢
  exact this

/-- Vsota geometrijske vrste je prvi člen/(1 − q), pri vsakem začetnem indeksu m.
trditev: UNI-ULFKKT-MAT/vrste#formula-primer-1
besedilo: »Geometrijska vrsta: $\displaystyle\sum a\,q^{k} = \frac{\text{prvi člen}}{1 - q}$ za $|q| < 1$.« -/
theorem formula_primer1 (a : ℝ) {q : ℝ} (hq : |q| < 1) (m : ℕ) : V0 (fun k => a * q ^ (m + k)) (a * q ^ m / (1 - q)) := by
  have := geoV (a * q ^ m) hq
  simpa only [mul_assoc, ← pow_add] using this

example := formula_primer1 2 (q := 2 / 3) (by norm_num [abs_of_pos]) 1

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-MAT/vrste#primer-1-clen
besedilo: »Zapišemo člen kot potenco: $\dfrac{2^{n+1}}{3^n} = 2 \cdot \left(\dfrac23\right)^n$.« -/
theorem primer1_clen (n : ℕ) : (2 : ℝ) ^ (n + 1) / 3 ^ n = 2 * (2 / 3) ^ n := p1c n

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-MAT/vrste#primer-1-kolicnik
besedilo: »To je geometrijska vrsta s količnikom $q = \frac23$; ker je $|q| < 1$, konvergira.« -/
theorem primer1_kolicnik : |(2 : ℝ) / 3| < 1 ∧ (∀ n : ℕ, (2 : ℝ) * (2 / 3) ^ (n + 1) = 2 / 3 * (2 * (2 / 3) ^ n)) ∧
    K1 fun n => (2 : ℝ) ^ (n + 1) / 3 ^ n := ⟨by norm_num [abs_of_pos], fun n => by ring, _, p1⟩

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-MAT/vrste#primer-1-prvi
besedilo: »Prvi člen ($n = 1$): $a_1 = 2 \cdot \frac23 = \frac43$.« -/
theorem primer1_prvi : (2 : ℝ) ^ (1 + 1) / 3 ^ 1 = 2 * (2 / 3) ∧ (2 : ℝ) * (2 / 3) = 4 / 3 := by norm_num

/-- Primer 1, korak 4.
trditev: UNI-ULFKKT-MAT/vrste#primer-1-vsota
besedilo: »Vsota: $S = \dfrac{4/3}{1 - 2/3} = \dfrac{4/3}{1/3} = 4$.« -/
theorem primer1_vsota : V1 (fun n => (2 : ℝ) ^ (n + 1) / 3 ^ n) (4 / 3 / (1 - 2 / 3)) ∧
    (4 / 3 : ℝ) / (1 - 2 / 3) = 4 / 3 / (1 / 3) ∧ (4 / 3 : ℝ) / (1 / 3) = 4 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [show (4 / 3 : ℝ) / (1 - 2 / 3) = 4 by norm_num]; exact p1

/-- Primer 1, korak 5: prve delne vsote (na tri decimalke) in limita 4.
trditev: UNI-ULFKKT-MAT/vrste#primer-1-preizkus
besedilo: »Preizkus z delnimi vsotami: $S_1 = 1{,}333$, $S_2 = 1{,}333 + 0{,}889 = 2{,}222$, $S_3 = 2{,}815$; vrednosti se bližajo $4$.« -/
theorem primer1_preizkus : |∑ k ∈ Finset.range 1, (2 : ℝ) ^ (k + 1 + 1) / 3 ^ (k + 1) - 1.333| < 0.0005 ∧
    |(2 : ℝ) ^ (2 + 1) / 3 ^ 2 - 0.889| < 0.0005 ∧ (1.333 : ℝ) + 0.889 = 2.222 ∧
    |∑ k ∈ Finset.range 2, (2 : ℝ) ^ (k + 1 + 1) / 3 ^ (k + 1) - 2.222| < 0.0005 ∧
    |∑ k ∈ Finset.range 3, (2 : ℝ) ^ (k + 1 + 1) / 3 ^ (k + 1) - 2.815| < 0.0005 ∧
    V1 (fun n => (2 : ℝ) ^ (n + 1) / 3 ^ n) 4 := by
  refine ⟨?_, ?_, by norm_num, ?_, ?_, p1⟩ <;> norm_num [Finset.sum_range_succ, abs_lt]

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-MAT/vrste#primer-1
besedilo: »Odgovor: vrsta konvergira in njena vsota je $4$.« -/
theorem primer1 : (K1 fun n => (2 : ℝ) ^ (n + 1) / 3 ^ n) ∧ V1 (fun n => (2 : ℝ) ^ (n + 1) / 3 ^ n) 4 := ⟨⟨_, p1⟩, p1⟩

/-- Limitni primerjalni in kvocientni kriterij (pozitivni členi).
trditev: UNI-ULFKKT-MAT/vrste#formula-primer-2
besedilo: »Limitni primerjalni kriterij: $\lim \dfrac{a_n}{b_n} = L \in (0, \infty)$ ⇒ $\sum a_n$ in $\sum b_n$ se obnašata enako. $\quad$ Kvocientni kriterij: $L = \lim \dfrac{a_{n+1}}{a_n} < 1$ ⇒ konvergenca.« -/
theorem formula_primer2 {a : ℕ → ℝ} (ha : ∀ n ≥ 1, 0 < a n) :
    (∀ (b : ℕ → ℝ) (L : ℝ), (∀ n ≥ 1, 0 < b n) → 0 < L → Tendsto (fun n => a n / b n) atTop (𝓝 L) → (K1 a ↔ K1 b)) ∧
    ∀ L < 1, Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 L) → K1 a :=
  ⟨fun _ _ hb hL h => limprim (eventually_atTop.mpr ⟨1, ha⟩) (eventually_atTop.mpr ⟨1, hb⟩) hL h,
    fun _ hL h => (kvoc (eventually_atTop.mpr ⟨1, ha⟩) h).1 hL⟩

example := (formula_primer2 (a := fun _ => 1) fun _ _ => one_pos).1 (fun _ => 1) 1 (fun _ _ => one_pos) one_pos (by simp)
example := (formula_primer2 (a := fun n => (1 / 2 : ℝ) ^ n) (fun n _ => by positivity)).2 (1 / 2) (by norm_num)
  (tendsto_const_nhds.congr fun n => by rw [pow_succ]; field_simp)

/-- pomozno -/
theorem p2k (n : ℕ) : (n : ℝ) / ((n : ℝ) ^ 2 + 1) / (1 / n) = (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 + 1) := by
  rw [div_div_eq_mul_div, div_one]; ring

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-MAT/vrste#primer-2-kvocient
besedilo: »$\dfrac{a_n}{b_n} = \dfrac{n^2}{n^2 + 1} \to 1$, kar je med $0$ in $\infty$.« -/
theorem primer2_kvocient : (∀ n : ℕ, (n : ℝ) / ((n : ℝ) ^ 2 + 1) / (1 / n) = (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 + 1)) ∧
    Tendsto (fun n : ℕ => (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 + 1)) atTop (𝓝 1) ∧ (0 : ℝ) < 1 := ⟨p2k, n2lim, one_pos⟩

/-- pomozno -/
theorem p2a : ¬ K1 fun n => (n : ℝ) / ((n : ℝ) ^ 2 + 1) := by
  rw [limprim (b := fun n => 1 / (n : ℝ)) (L := 1) ?_ ?_ one_pos (n2lim.congr fun n => (p2k n).symm)]
  · exact harm
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    positivity
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    positivity

/-- Primer 2, korak 3: harmonična in vrsta (a) divergirata, čeprav aₙ → 0.
trditev: UNI-ULFKKT-MAT/vrste#primer-2-a
besedilo: »Harmonična vrsta $\sum \frac1n$ divergira, zato divergira tudi vrsta (a), čeprav $a_n \to 0$.« -/
theorem primer2_a : (¬ K1 fun n => 1 / (n : ℝ)) ∧ (¬ K1 fun n => (n : ℝ) / ((n : ℝ) ^ 2 + 1)) ∧
    Tendsto (fun n : ℕ => (n : ℝ) / ((n : ℝ) ^ 2 + 1)) atTop (𝓝 0) := by
  refine ⟨harm, p2a, ?_⟩
  have := n2lim.mul lim1n
  rw [mul_zero] at this
  refine this.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  field_simp

/-- pomozno -/
theorem p2b (n : ℕ) (hn : 1 ≤ n) : ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) / ((n : ℝ) ^ 2 / 2 ^ n) = 1 / 2 * (1 + 1 / n) ^ 2 := by
  have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  push_cast; rw [pow_succ (2 : ℝ) n]; field_simp

/-- pomozno -/
theorem p2l : Tendsto (fun n : ℕ => 1 / 2 * (1 + 1 / (n : ℝ)) ^ 2) atTop (𝓝 (1 / 2)) := by
  have := ((lim1n.const_add 1).pow 2).const_mul (1 / 2 : ℝ)
  norm_num at this ⊢
  exact this

/-- Primer 2, korak 4 (n ≥ 1).
trditev: UNI-ULFKKT-MAT/vrste#primer-2-kvocient-b
besedilo: »(b) Zaradi potence $2^n$ uporabimo kvocientni kriterij: $\dfrac{a_{n+1}}{a_n} = \dfrac{(n+1)^2}{2^{n+1}} \cdot \dfrac{2^n}{n^2} = \dfrac12\left(1 + \dfrac1n\right)^2$.« -/
theorem primer2_kvocient_b (n : ℕ) (hn : 1 ≤ n) :
    ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) / ((n : ℝ) ^ 2 / 2 ^ n) = ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) * (2 ^ n / (n : ℝ) ^ 2) ∧
    ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) * (2 ^ n / (n : ℝ) ^ 2) = 1 / 2 * (1 + 1 / n) ^ 2 := by
  have e : ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) / ((n : ℝ) ^ 2 / 2 ^ n) =
    ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) * (2 ^ n / (n : ℝ) ^ 2) := by rw [div_eq_mul_inv, inv_div]
  exact ⟨e, by rw [← e, p2b n hn]⟩

example := primer2_kvocient_b 1 le_rfl

/-- Primer 2, korak 5: limita kvocientov je 1/2 < 1, vrsta (b) konvergira.
trditev: UNI-ULFKKT-MAT/vrste#primer-2-b
besedilo: »Limita: $L = \frac12 \cdot 1 = \frac12 < 1$, zato vrsta (b) konvergira.« -/
theorem primer2_b : Tendsto (fun n : ℕ => ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) / ((n : ℝ) ^ 2 / 2 ^ n)) atTop (𝓝 (1 / 2 * 1)) ∧
    (1 / 2 : ℝ) * 1 = 1 / 2 ∧ (1 / 2 : ℝ) < 1 ∧ K1 fun n => (n : ℝ) ^ 2 / 2 ^ n := by
  have h : Tendsto (fun n : ℕ => ((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1) / ((n : ℝ) ^ 2 / 2 ^ n)) atTop (𝓝 (1 / 2)) := by
    refine p2l.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with n hn using (p2b n hn).symm
  refine ⟨by rwa [mul_one], by norm_num, by norm_num, (kvoc (a := fun n : ℕ => (n : ℝ) ^ 2 / 2 ^ n) ?_ h).1 (by norm_num)⟩
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  positivity

/-- ∑ n²xⁿ = x(1 + x)/(1 − x)³ za |x| < 1.
pomozno -/
theorem n2x {x : ℝ} (h : |x| < 1) : V1 (fun n => (n : ℝ) ^ 2 * x ^ n) (x * (1 + x) / (1 - x) ^ 3) := by
  rw [v1_v0]
  simpa using v0 (hasSum_sq_mul_geometric_of_norm_lt_one (r := x) h)

/-- pomozno -/
theorem n2h : V1 (fun n => (n : ℝ) ^ 2 / 2 ^ n) 6 ∧ V1 (fun n => (-1) ^ n * (n : ℝ) ^ 2 / 3 ^ n) (-3 / 32) := by
  have a := n2x (x := 1 / 2) (by norm_num [abs_of_pos])
  have b := n2x (x := -(1 / 3)) (by norm_num [abs_of_pos])
  constructor
  · rw [show (1 / 2 : ℝ) * (1 + 1 / 2) / (1 - 1 / 2) ^ 3 = 6 by norm_num] at a
    refine a.congr fun n => Finset.sum_congr rfl fun k _ => ?_
    beta_reduce
    rw [one_div, inv_pow]; rfl
  · rw [show (-(1 / 3) : ℝ) * (1 + -(1 / 3)) / (1 - -(1 / 3)) ^ 3 = -3 / 32 by norm_num] at b
    refine b.congr fun n => Finset.sum_congr rfl fun k _ => ?_
    beta_reduce
    rw [neg_pow, one_div, inv_pow]; ring

/-- Primer 2, odgovor: (a) divergira, (b) konvergira z vsoto 6.
trditev: UNI-ULFKKT-MAT/vrste#primer-2
besedilo: »Odgovor: vrsta (a) divergira, vrsta (b) konvergira (njena vsota je, kot lahko pokažemo z odvajanjem geometrijske vrste, enaka $6$).« -/
theorem primer2 : (¬ K1 fun n => (n : ℝ) / ((n : ℝ) ^ 2 + 1)) ∧ V1 (fun n => (n : ℝ) ^ 2 / 2 ^ n) 6 := ⟨p2a, n2h.1⟩

/-- pomozno -/
theorem p3c (n : ℕ) (hn : 1 ≤ n) : 1 / ((n : ℝ) * 3 ^ n) / (1 / (((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1))) = 3 * ((n + 1) / n) := by
  have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  push_cast; rw [pow_succ]; field_simp

/-- pomozno -/
theorem p3l : Tendsto (fun n : ℕ => 3 * (((n : ℝ) + 1) / n)) atTop (𝓝 3) := by
  have := (lim1n.const_add 1).const_mul (3 : ℝ)
  rw [add_zero, mul_one] at this
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  field_simp

/-- pomozno -/
theorem p3 (x : ℝ) : (|x - 2| < 3 → K1 fun n => |1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n|) ∧
    (3 < |x - 2| → ¬ K1 fun n => 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n) := by
  have hc : ∀ᶠ n : ℕ in atTop, 1 / ((n : ℝ) * 3 ^ n) ≠ 0 := by
    filter_upwards [eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    positivity
  have h : Tendsto (fun n : ℕ => |1 / ((n : ℝ) * 3 ^ n) / (1 / (((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1)))|) atTop (𝓝 3) := by
    refine p3l.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    rw [abs_of_nonneg (by positivity), p3c n hn]
  have := polmer (x₀ := 2) hc three_pos h x
  rw [k1_k0, k1_k0]
  exact this.2

/-- Primer 3, korak 1 (n ≥ 1): kvocient koeficientov gre proti 3 in polmer je 3 (absolutna konvergenca za |x − 2| < 3, divergenca za |x − 2| > 3).
trditev: UNI-ULFKKT-MAT/vrste#primer-3-polmer
besedilo: »$\dfrac{c_n}{c_{n+1}} = \dfrac{(n+1)\,3^{n+1}}{n\,3^n} = 3 \cdot \dfrac{n+1}{n} \to 3$, torej $R = 3$.« -/
theorem primer3_polmer : (∀ n : ℕ, 1 ≤ n → 1 / ((n : ℝ) * 3 ^ n) / (1 / (((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1))) =
      ((n : ℝ) + 1) * 3 ^ (n + 1) / (n * 3 ^ n) ∧ ((n : ℝ) + 1) * 3 ^ (n + 1) / (n * 3 ^ n) = 3 * ((n + 1) / n)) ∧
    Tendsto (fun n : ℕ => 3 * (((n : ℝ) + 1) / n)) atTop (𝓝 3) ∧
    ∀ x : ℝ, (|x - 2| < 3 → K1 fun n => |1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n|) ∧
      (3 < |x - 2| → ¬ K1 fun n => 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n) := by
  refine ⟨fun n hn => ?_, p3l, p3⟩
  have h : ((n : ℝ) + 1) * 3 ^ (n + 1) / (n * 3 ^ n) = 3 * ((n + 1) / n) := by
    have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    rw [pow_succ]; field_simp
  exact ⟨by rw [p3c n hn, h], h⟩

example := primer3_polmer.1 1 le_rfl

/-- Primer 3, korak 2: absolutna konvergenca za −1 < x < 5, divergenca za |x − 2| > 3.
trditev: UNI-ULFKKT-MAT/vrste#primer-3-obmocje
besedilo: »Vrsta absolutno konvergira za $|x - 2| < 3$, tj. za $-1 < x < 5$, in divergira za $|x - 2| > 3$.« -/
theorem primer3_obmocje (x : ℝ) : (|x - 2| < 3 → K1 fun n => |1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n|) ∧
    (|x - 2| < 3 ↔ -1 < x ∧ x < 5) ∧ (3 < |x - 2| → ¬ K1 fun n => 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n) := by
  refine ⟨(p3 x).1, ?_, (p3 x).2⟩
  rw [abs_lt]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

example := (primer3_obmocje 2).1 (by norm_num)
example := (primer3_obmocje 6).2.2 (by norm_num [abs_of_pos])

/-- pomozno -/
theorem p3t (x : ℝ) (n : ℕ) : 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n = ((x - 2) / 3) ^ n / n := by
  rw [div_pow]; ring

/-- Primer 3, korak 3: pri x = 5 je vrsta harmonična in divergira.
trditev: UNI-ULFKKT-MAT/vrste#primer-3-desni-rob
besedilo: »Rob $x = 5$: $(x - 2)^n = 3^n$, vrsta je $\sum \dfrac{3^n}{n\,3^n} = \sum \dfrac1n$, harmonična vrsta, ki divergira.« -/
theorem primer3_desni_rob : (∀ n : ℕ, ((5 : ℝ) - 2) ^ n = 3 ^ n) ∧ (∀ n : ℕ, (3 : ℝ) ^ n / (n * 3 ^ n) = 1 / n) ∧
    ¬ K1 fun n => 1 / ((n : ℝ) * 3 ^ n) * (5 - 2) ^ n := by
  have e : (fun n : ℕ => 1 / ((n : ℝ) * 3 ^ n) * (5 - 2) ^ n) = fun n : ℕ => 1 / (n : ℝ) := by
    ext n; rw [p3t]; norm_num
  refine ⟨fun n => by norm_num, fun n => ?_, by rw [e]; exact harm⟩
  have : (3 : ℝ) ^ n ≠ 0 := by positivity
  rw [mul_comm, div_mul_eq_div_div, div_self this]

/-- Primer 3, korak 4: pri x = −1 je vrsta ∑ (−1)ⁿ/n = −∑ (−1)ⁿ⁺¹/n, konvergira pogojno.
trditev: UNI-ULFKKT-MAT/vrste#primer-3-levi-rob
besedilo: »Rob $x = -1$: $(x - 2)^n = (-3)^n$, vrsta je $\sum \dfrac{(-1)^n}{n} = -\sum \dfrac{(-1)^{n+1}}{n}$. Ker $\frac1n$ monotono pada proti $0$, po Leibnizovem kriteriju konvergira; vrsta absolutnih vrednosti $\sum \frac1n$ pa divergira, zato je konvergenca pogojna.« -/
theorem primer3_levi_rob : (∀ n : ℕ, ((-1 : ℝ) - 2) ^ n = (-3) ^ n) ∧
    (∀ n : ℕ, 1 / ((n : ℝ) * 3 ^ n) * (-1 - 2) ^ n = (-1) ^ n / n ∧ (-1 : ℝ) ^ n / n = -((-1) ^ (n + 1) / n)) ∧
    (K1 fun n => 1 / ((n : ℝ) * 3 ^ n) * (-1 - 2) ^ n) ∧ ¬ K1 fun n => |1 / ((n : ℝ) * 3 ^ n) * (-1 - 2) ^ n| := by
  have e : ∀ n : ℕ, 1 / ((n : ℝ) * 3 ^ n) * (-1 - 2) ^ n = (-1) ^ n / n := fun n => by rw [p3t]; norm_num
  have e2 : ∀ n : ℕ, (-1 : ℝ) ^ n / n = -((-1) ^ (n + 1) / n) := fun n => by rw [pow_succ]; ring
  refine ⟨fun n => by norm_num, fun n => ⟨e n, e2 n⟩, ⟨-log 2, ?_⟩, ?_⟩
  · refine alth.neg.congr fun n => ?_
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun k _ => by beta_reduce; rw [e, e2]
  · have : (fun n : ℕ => |1 / ((n : ℝ) * 3 ^ n) * (-1 - 2) ^ n|) = fun n : ℕ => 1 / (n : ℝ) := by
      ext n; rw [e, abs_div, abs_pow, abs_neg, abs_one, one_pow, Nat.abs_cast]
    rw [this]; exact harm

/-- Primer 3, korak 5: t = (x − 2)/3, člen tⁿ/n, [−1, 5) ustreza −1 ≤ t < 1.
trditev: UNI-ULFKKT-MAT/vrste#primer-3-t
besedilo: »Vsota: označimo $t = \frac{x - 2}{3}$; člen je $\frac{t^n}{n}$, območje $[-1, 5)$ pa ustreza $-1 \le t < 1$.« -/
theorem primer3_t (x t : ℝ) (ht : t = (x - 2) / 3) : (∀ n : ℕ, 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n = t ^ n / n) ∧
    (x ∈ Set.Ico (-1 : ℝ) 5 ↔ -1 ≤ t ∧ t < 1) := by
  refine ⟨fun n => by rw [ht, p3t], ?_⟩
  rw [ht]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

example := primer3_t 2 0 (by norm_num)

/-- pomozno -/
theorem p3v {t : ℝ} (h1 : -1 ≤ t) (h2 : t < 1) : V1 (fun n => t ^ n / n) (-log (1 - t)) := by
  have := (vlog (u := -t) (by linarith) (by linarith)).neg
  rw [← sub_eq_add_neg] at this
  refine this.congr fun n => ?_
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  beta_reduce
  rw [neg_pow t, pow_succ (-1 : ℝ) (k + 1)]
  have : ((-1 : ℝ) ^ (k + 1)) * (-1) ^ (k + 1) = 1 := by rw [← mul_pow]; norm_num
  linear_combination (t ^ (k + 1) / ((k + 1 : ℕ) : ℝ)) * this

/-- Primer 3, korak 6: ln(1 − t) = −∑ tⁿ/n za −1 ≤ t < 1.
trditev: UNI-ULFKKT-MAT/vrste#primer-3-log
besedilo: »V vrsto za $\ln(1 + u)$ vstavimo $u = -t$: $\ln(1 - t) = \sum \frac{(-1)^{n+1}(-t)^n}{n} = -\sum \frac{t^n}{n}$, kar velja za $-1 < -t \le 1$, torej ravno za $-1 \le t < 1$.« -/
theorem primer3_log (t : ℝ) : (∀ n : ℕ, (-1 : ℝ) ^ (n + 1) * (-t) ^ n / n = -(t ^ n / n)) ∧
    (-1 < -t ∧ -t ≤ 1 ↔ -1 ≤ t ∧ t < 1) ∧ (-1 ≤ t → t < 1 → V1 (fun n => (-1) ^ (n + 1) * (-t) ^ n / n) (log (1 - t)) ∧
      V1 (fun n => -(t ^ n / n)) (log (1 - t))) := by
  have e : ∀ n : ℕ, (-1 : ℝ) ^ (n + 1) * (-t) ^ n / n = -(t ^ n / n) := fun n => by
    have : ((-1 : ℝ) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; norm_num
    rw [neg_pow t, pow_succ (-1 : ℝ) n]
    linear_combination (-(t ^ n / (n : ℝ))) * this
  refine ⟨e, by constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith, fun h1 h2 => ?_⟩
  have := vlog (u := -t) (by linarith) (by linarith)
  rw [← sub_eq_add_neg] at this
  exact ⟨this, by simpa only [e] using this⟩

example := (primer3_log 0).2.2 (by norm_num) (by norm_num)

/-- pomozno -/
theorem p3S {x : ℝ} (h1 : -1 ≤ x) (h2 : x < 5) : V1 (fun n => 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n) (log (3 / (5 - x))) := by
  have := p3v (t := (x - 2) / 3) (by linarith) (by linarith)
  simp only [p3t]
  rw [show 3 / (5 - x) = (1 - (x - 2) / 3)⁻¹ by rw [show 1 - (x - 2) / 3 = (5 - x) / 3 by ring, inv_div], log_inv]
  exact this

/-- Primer 3, korak 7: S(x) = −ln(1 − (x − 2)/3) = ln(3/(5 − x)) za −1 ≤ x < 5; S(2) = 0.
trditev: UNI-ULFKKT-MAT/vrste#primer-3-vsota
besedilo: »Zato je $S(x) = -\ln\big(1 - \frac{x - 2}{3}\big) = \ln\dfrac{3}{5 - x}$ za $-1 \le x < 5$. Preizkus: $S(2) = \ln 1 = 0$, kar se ujema, saj so pri $x = 2$ vsi členi $0$.« -/
theorem primer3_vsota (x : ℝ) (h1 : -1 ≤ x) (h2 : x < 5) :
    V1 (fun n => 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n) (-log (1 - (x - 2) / 3)) ∧ -log (1 - (x - 2) / 3) = log (3 / (5 - x)) ∧
    log (3 / (5 - 2 : ℝ)) = log 1 ∧ log 1 = 0 ∧ ∀ n : ℕ, 1 ≤ n → 1 / ((n : ℝ) * 3 ^ n) * ((2 : ℝ) - 2) ^ n = 0 := by
  have a := p3v (t := (x - 2) / 3) (by linarith) (by linarith)
  simp only [← p3t] at a
  refine ⟨a, tendsto_nhds_unique a (p3S h1 h2), by norm_num, log_one, fun n hn => ?_⟩
  rw [sub_self, zero_pow (by omega), mul_zero]

example := primer3_vsota 2 (by norm_num) (by norm_num)

/-- Primer 3, korak 8: S(−1) = ln(3/6) = −ln 2 ≈ −0,693; prve štiri delne vsote.
trditev: UNI-ULFKKT-MAT/vrste#primer-3-leva-tocka
besedilo: »Leva robna točka: $S(-1) = \ln\frac{3}{6} = -\ln 2 \approx -0{,}693$. Delne vsote $-1$; $-0{,}5$; $-0{,}833$; $-0{,}583$« -/
theorem primer3_leva_tocka : V1 (fun n => 1 / ((n : ℝ) * 3 ^ n) * (-1 - 2) ^ n) (log (3 / 6)) ∧ log (3 / 6) = -log 2 ∧
    |-log 2 - (-0.693)| < 0.0005 ∧ ∑ k ∈ Finset.range 1, (-1 : ℝ) ^ (k + 1) / ((k : ℝ) + 1) = -1 ∧
    ∑ k ∈ Finset.range 2, (-1 : ℝ) ^ (k + 1) / ((k : ℝ) + 1) = -0.5 ∧
    |∑ k ∈ Finset.range 3, (-1 : ℝ) ^ (k + 1) / ((k : ℝ) + 1) - (-0.833)| < 0.0005 ∧
    |∑ k ∈ Finset.range 4, (-1 : ℝ) ^ (k + 1) / ((k : ℝ) + 1) - (-0.583)| < 0.0005 := by
  have := p3S (x := -1) le_rfl (by norm_num)
  rw [show (5 : ℝ) - -1 = 6 by norm_num] at this
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  refine ⟨this, by rw [show (3 / 6 : ℝ) = 2⁻¹ by norm_num, log_inv], by rw [abs_lt]; constructor <;> linarith, ?_, ?_, ?_, ?_⟩ <;>
  norm_num [Finset.sum_range_succ, abs_lt]

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-MAT/vrste#primer-3
besedilo: »Odgovor: $R = 3$; vrsta konvergira na intervalu $[-1, 5)$, absolutno na $(-1, 5)$, v točki $x = -1$ pogojno, v $x = 5$ in zunaj intervala divergira; vsota je $S(x) = \ln\frac{3}{5 - x}$, v $x = -1$ je $-\ln 2$.« -/
theorem primer3 : (∀ x : ℝ, (K1 fun n => 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n) ↔ x ∈ Set.Ico (-1 : ℝ) 5) ∧
    (∀ x ∈ Set.Ioo (-1 : ℝ) 5, K1 fun n => |1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n|) ∧
    (¬ K1 fun n => |1 / ((n : ℝ) * 3 ^ n) * (-1 - 2) ^ n|) ∧
    (∀ x ∈ Set.Ico (-1 : ℝ) 5, V1 (fun n => 1 / ((n : ℝ) * 3 ^ n) * (x - 2) ^ n) (log (3 / (5 - x)))) ∧
    log (3 / (5 - (-1))) = -log 2 := by
  refine ⟨fun x => ⟨fun h => ?_, fun h => ⟨_, p3S h.1 h.2⟩⟩, fun x h => (p3 x).1 (by rw [abs_lt]; constructor <;> linarith [h.1, h.2]),
    primer3_levi_rob.2.2.2, fun x h => p3S h.1 h.2, ?_⟩
  · have h3 : |x - 2| ≤ 3 := not_lt.mp fun h' => (p3 x).2 h' h
    rw [abs_le] at h3
    refine ⟨by linarith, lt_of_le_of_ne (by linarith) ?_⟩
    rintro rfl
    exact primer3_desni_rob.2.2 h
  · rw [show (3 / (5 - (-1)) : ℝ) = 2⁻¹ by norm_num, log_inv]

example := primer3.2.1 2 (by norm_num)
example := primer3.2.2.2.1 2 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Harmonična vrsta: členi gredo proti 0, vrsta divergira.
trditev: UNI-ULFKKT-MAT/vrste#napaka-pogoj
besedilo: »**»Členi gredo proti nič, torej vrsta konvergira.«** Napačno: harmonična vrsta je protiprimer. Pogoj $a_n \to 0$ je le potreben.« -/
theorem napaka_pogoj : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧ ¬ K1 fun n => 1 / (n : ℝ) := ⟨lim1n, harm⟩

/-- Zaporedje 1/n konvergira proti 0, vrsta ∑ 1/n divergira.
trditev: UNI-ULFKKT-MAT/vrste#napaka-zaporedje
besedilo: »Zaporedje $a_n = \frac1n$ konvergira (proti $0$), vrsta $\sum \frac1n$ pa divergira.« -/
theorem napaka_zaporedje : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧ ¬ K1 fun n => 1 / (n : ℝ) := ⟨lim1n, harm⟩

/-- ∑_{n≥1} qⁿ = q/(1 − q), prvi člen je q.
trditev: UNI-ULFKKT-MAT/vrste#napaka-prvi-clen
besedilo: »**Geometrijska vrsta z napačnim prvim členom.** Pri $\sum_{n=1}^\infty q^n$ je prvi člen $q$, ne $1$, zato je vsota $\dfrac{q}{1 - q}$.« -/
theorem napaka_prvi_clen {q : ℝ} (h : |q| < 1) : q ^ 1 = q ∧ V1 (fun n => q ^ n) (q / (1 - q)) := by
  refine ⟨pow_one q, ?_⟩
  have := formula_primer1 1 h 1
  simpa only [V0, V1, one_mul, pow_one, add_comm 1] using this

example := napaka_prvi_clen (q := 1 / 2) (by norm_num [abs_of_pos])

/-- Pri L = 1: ∑ 1/n divergira, ∑ 1/n² konvergira.
trditev: UNI-ULFKKT-MAT/vrste#napaka-kvocientni
besedilo: »**Kvocientni kriterij pri $L = 1$.** Pri $L = 1$ ne moremo sklepati nič; tako $\sum \frac1n$ kot $\sum \frac1{n^2}$ imata $L = 1$, prva divergira, druga konvergira.« -/
theorem napaka_kvocientni : Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) ∧
    Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ) ^ 2) / (1 / (n : ℝ) ^ 2)) atTop (𝓝 1) ∧
    (¬ K1 fun n => 1 / (n : ℝ)) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 := ⟨kvoc1.1, kvoc1.2, harm, pser2⟩

/-- 0 ≤ aₙ ≤ bₙ, ∑ bₙ divergira: ∑ aₙ lahko konvergira (1/n²) ali divergira (1/n); manjša podeduje konvergenco, večja divergenco.
trditev: UNI-ULFKKT-MAT/vrste#napaka-smer
besedilo: »Če je $a_n \le b_n$ in $\sum b_n$ **divergira**, o $\sum a_n$ ne vemo nič. Manjša vrsta podeduje konvergenco, večja divergenco.« -/
theorem napaka_smer : (∃ a b : ℕ → ℝ, (∀ n, 0 ≤ a n ∧ a n ≤ b n) ∧ ¬ K1 b ∧ K1 a) ∧
    (∃ a b : ℕ → ℝ, (∀ n, 0 ≤ a n ∧ a n ≤ b n) ∧ ¬ K1 b ∧ ¬ K1 a) ∧
    ∀ a b : ℕ → ℝ, (∀ n, 0 ≤ a n ∧ a n ≤ b n) → (K1 b → K1 a) ∧ (¬ K1 a → ¬ K1 b) := by
  refine ⟨⟨fun n => 1 / (n : ℝ) ^ 2, fun n => 1 / (n : ℝ), fun n => ⟨by positivity, ?_⟩, harm, pser2⟩,
    ⟨fun n => 1 / (n : ℝ), fun n => 1 / (n : ℝ), fun n => ⟨by positivity, le_rfl⟩, harm, harm⟩,
    fun a b h => primerjalni_kriterij (Eventually.of_forall h)⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    exact one_div_le_one_div_of_le (by linarith) (by nlinarith)

example := (napaka_smer.2.2 (fun _ => 0) (fun _ => 0) (fun _ => ⟨le_rfl, le_rfl⟩)).1 ⟨0, by simp [V1]⟩
example := (napaka_smer.2.2 (fun n => 1 / (n : ℝ)) (fun n => 1 / (n : ℝ)) (fun n => ⟨by positivity, le_rfl⟩)).2 harm

/-- Povzetek: konvergenca in vsota vrste.
trditev: UNI-ULFKKT-MAT/vrste#povzetek-delne-vsote
besedilo: »$\sum a_n$ konvergira, če konvergirajo delne vsote $S_n = a_1 + \dots + a_n$; vsota je $\lim S_n$.« -/
theorem povzetek_delne_vsote (a : ℕ → ℝ) (S : ℝ) :
    (K1 a ↔ ∃ T, Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 T)) ∧
    (V1 a S ↔ Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 S)) := ⟨Iff.rfl, Iff.rfl⟩

/-- Povzetek: geometrijska vrsta (a ≠ 0).
trditev: UNI-ULFKKT-MAT/vrste#povzetek-geometrijska
besedilo: »Geometrijska vrsta: $\sum_{n=0}^\infty aq^n = \dfrac{a}{1 - q}$ za $|q| < 1$, sicer divergira.« -/
theorem povzetek_geometrijska {a : ℝ} (ha : a ≠ 0) (q : ℝ) : (|q| < 1 → V0 (fun n => a * q ^ n) (a / (1 - q))) ∧
    (¬ |q| < 1 → ¬ K0 fun n => a * q ^ n) := ⟨geoV a, mt (geoK ha q).mp⟩

example := (povzetek_geometrijska one_ne_zero (1 / 2)).1 (by norm_num [abs_of_pos])
example := (povzetek_geometrijska one_ne_zero 2).2 (by norm_num)

/-- Povzetek: potrebni pogoj, obratno ne velja.
trditev: UNI-ULFKKT-MAT/vrste#povzetek-potrebni
besedilo: »Potrebni pogoj: konvergenca ⇒ $a_n \to 0$ (obratno ne velja).« -/
theorem povzetek_potrebni : (∀ a : ℕ → ℝ, K1 a → Tendsto a atTop (𝓝 0)) ∧
    ¬ ∀ a : ℕ → ℝ, Tendsto a atTop (𝓝 0) → K1 a := ⟨potrebni_pogoj.1, fun h => harm (h _ lim1n)⟩

example := povzetek_potrebni.1 (fun n => 1 / (n : ℝ) ^ 2) pser2

/-- Povzetek: ∑ 1/nᵖ in harmonična vrsta.
trditev: UNI-ULFKKT-MAT/vrste#povzetek-p
besedilo: »$\sum \frac{1}{n^p}$ konvergira natanko za $p > 1$; harmonična vrsta divergira.« -/
theorem povzetek_p : (∀ p : ℝ, (K1 fun n => 1 / (n : ℝ) ^ p) ↔ 1 < p) ∧ ¬ K1 fun n => 1 / (n : ℝ) := ⟨pser, harm⟩

/-- Povzetek: absolutna ⟹ konvergenca, obstaja pogojno konvergentna vrsta.
trditev: UNI-ULFKKT-MAT/vrste#povzetek-absolutna
besedilo: »Absolutna konvergenca ($\sum |a_n|$ konv.) ⇒ konvergenca; konvergentna, a ne absolutno: pogojna.« -/
theorem povzetek_absolutna : (∀ a : ℕ → ℝ, (K1 fun n => |a n|) → K1 a) ∧ ∃ a : ℕ → ℝ, K1 a ∧ ¬ K1 fun n => |a n| :=
  ⟨fun _ => absk, _, absolutna_konvergenca.2.2.1, absolutna_konvergenca.2.2.2⟩

example := povzetek_absolutna.1 (fun _ => 0) ⟨0, by simp [V1]⟩

/-! ## Za izpit -/

/-- pomozno -/
theorem n1l : Tendsto (fun n : ℕ => (n : ℝ) ^ 2 / ((n : ℝ) + 1) ^ 2) atTop (𝓝 1) := by
  have := (tendsto_natCast_div_add_atTop (1 : ℝ)).pow 2
  simpa only [div_pow, one_pow] using this

/-- Naloga 1, korak 1: kvocient gre proti 1; |x| < 1 absolutna konvergenca, |x| > 1 divergenca.
trditev: UNI-ULFKKT-MAT/vrste#naloga-1-polmer
besedilo: »(a) $\left|\dfrac{c_n}{c_{n+1}}\right| = \dfrac{n^2}{(n + 1)^2} \to 1$, torej $R = 1$.« -/
theorem naloga1_polmer : (∀ n : ℕ, |(n : ℝ) ^ 2 / ((n + 1 : ℕ) : ℝ) ^ 2| = (n : ℝ) ^ 2 / ((n : ℝ) + 1) ^ 2) ∧
    Tendsto (fun n : ℕ => (n : ℝ) ^ 2 / ((n : ℝ) + 1) ^ 2) atTop (𝓝 1) ∧
    ∀ x : ℝ, (|x| < 1 → K1 fun n => |(n : ℝ) ^ 2 * x ^ n|) ∧ (1 < |x| → ¬ K1 fun n => (n : ℝ) ^ 2 * x ^ n) := by
  have e : ∀ n : ℕ, |(n : ℝ) ^ 2 / ((n + 1 : ℕ) : ℝ) ^ 2| = (n : ℝ) ^ 2 / ((n : ℝ) + 1) ^ 2 := fun n => by
    rw [abs_of_nonneg (by positivity)]; push_cast; rfl
  refine ⟨e, n1l, fun x => ?_⟩
  have := polmer (c := fun n : ℕ => (n : ℝ) ^ 2) (x₀ := 0) (R := 1) (by
    filter_upwards [eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    positivity) one_pos (n1l.congr fun n => (e n).symm) x
  simp only [sub_zero] at this
  rw [k1_k0, k1_k0]
  exact this.2

example := (naloga1_polmer.2.2 0).1 (by simp)
example := (naloga1_polmer.2.2 2).2 (by norm_num)

/-- pomozno -/
theorem n1r (x : ℝ) (hx : x = 1 ∨ x = -1) : (∀ n : ℕ, |(n : ℝ) ^ 2 * x ^ n| = (n : ℝ) ^ 2) ∧ ¬ K1 fun n => (n : ℝ) ^ 2 * x ^ n := by
  have hx1 : |x| = 1 := by rcases hx with rfl | rfl <;> simp
  have e : ∀ n : ℕ, |(n : ℝ) ^ 2 * x ^ n| = (n : ℝ) ^ 2 := fun n => by
    rw [abs_mul, abs_pow x, hx1, one_pow, mul_one, abs_of_nonneg (by positivity)]
  refine ⟨e, fun h => ?_⟩
  have h1 := (pot (k1_k0.mp h)).abs
  simp only [e, abs_zero] at h1
  obtain ⟨n, h2, h3⟩ := ((h1.eventually_lt_const one_pos).and (eventually_ge_atTop 1)).exists
  have : (1 : ℝ) ≤ n := by exact_mod_cast h3
  nlinarith

/-- Naloga 1, korak 2: pri x = ±1 divergira; območje konvergence je (−1, 1).
trditev: UNI-ULFKKT-MAT/vrste#naloga-1-rob
besedilo: »Robni točki: pri $x = \pm 1$ so členi $n^2(\pm 1)^n$ po absolutni vrednosti enaki $n^2 \not\to 0$, zato vrsta po potrebnem pogoju divergira. Območje je $(-1, 1)$.« -/
theorem naloga1_rob : (∀ x : ℝ, x = 1 ∨ x = -1 → (∀ n : ℕ, |(n : ℝ) ^ 2 * x ^ n| = (n : ℝ) ^ 2) ∧
      ¬ K1 fun n => (n : ℝ) ^ 2 * x ^ n) ∧
    (¬ Tendsto (fun n : ℕ => (n : ℝ) ^ 2) atTop (𝓝 0)) ∧
    ∀ x : ℝ, (K1 fun n => (n : ℝ) ^ 2 * x ^ n) ↔ x ∈ Set.Ioo (-1 : ℝ) 1 := by
  refine ⟨n1r, fun h => ?_, fun x => ⟨fun h => ?_, fun h => ⟨_, n2x (abs_lt.mpr h)⟩⟩⟩
  · obtain ⟨n, h2, h3⟩ := ((h.eventually_lt_const one_pos).and (eventually_ge_atTop 1)).exists
    have : (1 : ℝ) ≤ n := by exact_mod_cast h3
    nlinarith
  · have h1 : |x| ≤ 1 := not_lt.mp fun h' => (naloga1_polmer.2.2 x).2 h' h
    refine abs_lt.mp (lt_of_le_of_ne h1 fun h2 => (n1r x ?_).2 h)
    rwa [abs_eq zero_le_one] at h2

example := naloga1_rob.1 1 (Or.inl rfl)

/-- Naloga 1, korak 3: ∑ xⁿ = 1/(1 − x), njen odvod 1/(1 − x)², ∑ n xⁿ = x/(1 − x)² (|x| < 1).
trditev: UNI-ULFKKT-MAT/vrste#naloga-1-odvajanje
besedilo: »Za $|x| < 1$ je $\sum_{n=0}^\infty x^n = \frac{1}{1 - x}$. Odvajamo členoma (polmer se ne spremeni) in pomnožimo z $x$: $\sum_{n=1}^\infty n x^n = \dfrac{x}{(1 - x)^2}$.« -/
theorem naloga1_odvajanje (x : ℝ) (h : |x| < 1) : V0 (fun n => x ^ n) (1 / (1 - x)) ∧
    HasDerivAt (fun x : ℝ => 1 / (1 - x)) (1 / (1 - x) ^ 2) x ∧ V1 (fun n => (n : ℝ) * x ^ n) (x / (1 - x) ^ 2) := by
  have h1 : 1 - x ≠ 0 := by linarith [(abs_lt.mp h).2]
  refine ⟨by simpa using geoV 1 h, ?_, ?_⟩
  · simp only [one_div]
    exact (((hasDerivAt_id' x).const_sub 1).fun_inv h1).congr_deriv (by ring)
  · rw [v1_v0]
    simpa using v0 (hasSum_coe_mul_geometric_of_norm_lt_one (r := x) h)

example := naloga1_odvajanje (1 / 2) (by norm_num [abs_of_pos])

/-- Naloga 1, korak 4: odvod x/(1 − x)² je (1 + x)/(1 − x)³ in je vsota ∑ n² xⁿ⁻¹ (|x| < 1).
trditev: UNI-ULFKKT-MAT/vrste#naloga-1-drugi-odvod
besedilo: »Še enkrat odvajamo: $\Big(\dfrac{x}{(1 - x)^2}\Big)' = \dfrac{(1 - x)^2 + 2x(1 - x)}{(1 - x)^4} = \dfrac{1 + x}{(1 - x)^3}$, kar je $\sum_{n=1}^\infty n^2 x^{n-1}$.« -/
theorem naloga1_drugi_odvod (x : ℝ) (h : |x| < 1) :
    HasDerivAt (fun x : ℝ => x / (1 - x) ^ 2) (((1 - x) ^ 2 + 2 * x * (1 - x)) / (1 - x) ^ 4) x ∧
    ((1 - x) ^ 2 + 2 * x * (1 - x)) / (1 - x) ^ 4 = (1 + x) / (1 - x) ^ 3 ∧
    V1 (fun n => (n : ℝ) ^ 2 * x ^ (n - 1)) ((1 + x) / (1 - x) ^ 3) := by
  have h1 : 1 - x ≠ 0 := by linarith [(abs_lt.mp h).2]
  refine ⟨?_, by field_simp; ring, ?_⟩
  · refine ((hasDerivAt_id' x).fun_div (((hasDerivAt_id' x).const_sub 1).fun_pow 2) (pow_ne_zero 2 h1)).congr_deriv ?_
    rw [← pow_mul]; congr 1; norm_num; ring
  · by_cases hx : x = 0
    · subst hx
      refine v1 ?_
      have := hasSum_ite_eq (0 : ℕ) (1 : ℝ)
      norm_num
      refine this.congr_fun fun n => ?_
      rcases n with _ | n <;> simp
    · have := (n2x h).const_mul x⁻¹
      refine (this.congr fun n => ?_).trans (le_of_eq ?_)
      · rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun k _ => ?_
        beta_reduce
        rw [Nat.add_sub_cancel, pow_succ x]; field_simp
      · congr 1; field_simp

example := naloga1_drugi_odvod (1 / 2) (by norm_num [abs_of_pos])

/-- Naloga 1, korak 5: ∑ n² xⁿ = x(1 + x)/(1 − x)³ za |x| < 1.
trditev: UNI-ULFKKT-MAT/vrste#naloga-1-vsota
besedilo: »Pomnožimo z $x$: $\displaystyle\sum_{n=1}^\infty n^2 x^n = \frac{x(1 + x)}{(1 - x)^3}$ za $|x| < 1$.« -/
theorem naloga1_vsota (x : ℝ) (h : |x| < 1) : V1 (fun n => (n : ℝ) ^ 2 * x ^ n) (x * (1 + x) / (1 - x) ^ 3) := n2x h

example := naloga1_vsota (1 / 2) (by norm_num [abs_of_pos])

/-- Naloga 1, korak 6.
trditev: UNI-ULFKKT-MAT/vrste#naloga-1-polovica
besedilo: »(c) Pri $x = \frac12$: $\dfrac{\frac12 \cdot \frac32}{\left(\frac12\right)^3} = \dfrac{3/4}{1/8} = 6$, kar potrdi trditev iz Primera 2.« -/
theorem naloga1_polovica : (1 / 2 : ℝ) * (1 + 1 / 2) / (1 - 1 / 2) ^ 3 = 1 / 2 * (3 / 2) / (1 / 2) ^ 3 ∧
    (1 / 2 : ℝ) * (3 / 2) / (1 / 2) ^ 3 = 3 / 4 / (1 / 8) ∧ (3 / 4 : ℝ) / (1 / 8) = 6 ∧
    V1 (fun n => (n : ℝ) ^ 2 / 2 ^ n) 6 := ⟨by norm_num, by norm_num, by norm_num, n2h.1⟩

/-- Naloga 1, korak 7.
trditev: UNI-ULFKKT-MAT/vrste#naloga-1-tretjina
besedilo: »Pri $x = -\frac13$: $\dfrac{-\frac13 \cdot \frac23}{\left(\frac43\right)^3} = \dfrac{-2/9}{64/27} = -\dfrac{3}{32} = -0{,}09375$.« -/
theorem naloga1_tretjina : (-(1 / 3) : ℝ) * (1 + -(1 / 3)) / (1 - -(1 / 3)) ^ 3 = -(1 / 3) * (2 / 3) / (4 / 3) ^ 3 ∧
    (-(1 / 3) : ℝ) * (2 / 3) / (4 / 3) ^ 3 = (-2 / 9) / (64 / 27) ∧ (-2 / 9 : ℝ) / (64 / 27) = -(3 / 32) ∧
    (-(3 / 32) : ℝ) = -0.09375 := by norm_num

/-- Naloga 1, odgovor.
trditev: UNI-ULFKKT-MAT/vrste#naloga-1
besedilo: »Odgovor: $R = 1$, območje $(-1, 1)$, vsota $\frac{x(1 + x)}{(1 - x)^3}$; $\sum \frac{n^2}{2^n} = 6$ in $\sum \frac{(-1)^n n^2}{3^n} = -\frac{3}{32}$.« -/
theorem naloga1 : (∀ x : ℝ, (K1 fun n => (n : ℝ) ^ 2 * x ^ n) ↔ x ∈ Set.Ioo (-1 : ℝ) 1) ∧
    (∀ x ∈ Set.Ioo (-1 : ℝ) 1, V1 (fun n => (n : ℝ) ^ 2 * x ^ n) (x * (1 + x) / (1 - x) ^ 3)) ∧
    V1 (fun n => (n : ℝ) ^ 2 / 2 ^ n) 6 ∧ V1 (fun n => (-1) ^ n * (n : ℝ) ^ 2 / 3 ^ n) (-3 / 32) :=
  ⟨naloga1_rob.2.2, fun _ h => n2x (abs_lt.mpr h), n2h.1, n2h.2⟩

example := naloga1.2.1 0 (by norm_num)

/-- Naloga 2, izrek (Leibniz).
trditev: UNI-ULFKKT-MAT/vrste#naloga-2-izrek
besedilo: »Izrek: naj bo $b_n > 0$, $(b_n)$ padajoče in $\lim b_n = 0$. Potem $\sum (-1)^{n+1} b_n$ konvergira in $|S - S_n| \le b_{n+1}$.« -/
theorem naloga2_izrek {b : ℕ → ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) :
    ∃ S, V1 (fun n => (-1) ^ (n + 1) * b n) S ∧
      ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ≤ b (n + 1) := leibniz hb h0

example := naloga2_izrek (b := fun n => 1 / (n : ℝ)) pad lim1n

/-- pomozno -/
theorem sode (b : ℕ → ℝ) (m : ℕ) : ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) =
    ∑ j ∈ Finset.range m, (b (2 * j + 1) - b (2 * j + 2)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ, ih, Finset.sum_range_succ]
    have : (-1 : ℝ) ^ (2 * m) = 1 := by rw [pow_mul]; norm_num
    simp only [pow_succ, this]
    ring

/-- Naloga 2, korak 2: S₂ₘ = (b₁ − b₂) + … + (b₂ₘ₋₁ − b₂ₘ), oklepaji ≥ 0, S₂ₘ narašča.
trditev: UNI-ULFKKT-MAT/vrste#naloga-2-sode
besedilo: »Sode delne vsote: $S_{2m} = (b_1 - b_2) + (b_3 - b_4) + \dots + (b_{2m-1} - b_{2m})$; vsak oklepaj je $\ge 0$, zato $(S_{2m})$ narašča.« -/
theorem naloga2_sode {b : ℕ → ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) :
    (∀ m : ℕ, ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) =
      ∑ j ∈ Finset.range m, (b (2 * j + 1) - b (2 * j + 2))) ∧ (∀ j, 0 ≤ b (2 * j + 1) - b (2 * j + 2)) ∧
    Monotone fun m : ℕ => ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) := by
  have h : ∀ j, 0 ≤ b (2 * j + 1) - b (2 * j + 2) := fun j => sub_nonneg.mpr (hb _ (by omega))
  refine ⟨sode b, h, monotone_nat_of_le_succ fun m => ?_⟩
  rw [sode, sode, Finset.sum_range_succ]; linarith [h m]

example := naloga2_sode (b := fun n => 1 / (n : ℝ)) pad

/-- pomozno -/
theorem sode2 (b : ℕ → ℝ) (m : ℕ) : ∑ k ∈ Finset.range (2 * (m + 1)), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) =
    b 1 - (∑ j ∈ Finset.range m, (b (2 * j + 2) - b (2 * j + 3))) - b (2 * m + 2) := by
  rw [sode]
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ih, Finset.sum_range_succ]
    rw [show 2 * (m + 1) + 1 = 2 * m + 3 by ring, show 2 * (m + 1) + 2 = 2 * m + 4 by ring]
    ring

/-- Naloga 2, korak 3: S₂ₘ = b₁ − (b₂ − b₃) − … − b₂ₘ ≤ b₁ (m ≥ 1), zato S₂ₘ konvergira.
trditev: UNI-ULFKKT-MAT/vrste#naloga-2-omejenost
besedilo: »Hkrati $S_{2m} = b_1 - (b_2 - b_3) - \dots - (b_{2m-2} - b_{2m-1}) - b_{2m} \le b_1$, zato je $(S_{2m})$ omejeno in konvergira proti neki $S$.« -/
theorem naloga2_omejenost {b : ℕ → ℝ} (hp : ∀ n ≥ 1, 0 < b n) (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) :
    (∀ m : ℕ, ∑ k ∈ Finset.range (2 * (m + 1)), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) =
      b 1 - (∑ j ∈ Finset.range m, (b (2 * j + 2) - b (2 * j + 3))) - b (2 * m + 2)) ∧
    (∀ m : ℕ, ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) ≤ b 1) ∧
    ∃ S, Tendsto (fun m : ℕ => ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) atTop (𝓝 S) := by
  have h : ∀ m : ℕ, ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) ≤ b 1 := fun m => by
    rcases m with _ | m
    · simpa using (hp 1 le_rfl).le
    · rw [sode2]
      have h1 := Finset.sum_nonneg (s := Finset.range m) (f := fun j => b (2 * j + 2) - b (2 * j + 3))
        fun j _ => sub_nonneg.mpr (hb _ (by omega))
      linarith [hp (2 * m + 2) (by omega)]
  exact ⟨sode2 b, h, _, tendsto_atTop_ciSup (naloga2_sode hb).2.2 ⟨b 1, by rintro _ ⟨m, rfl⟩; exact h m⟩⟩

example := naloga2_omejenost (b := fun n => 1 / (n : ℝ)) (fun n hn => one_div_pos.mpr (by exact_mod_cast hn)) pad

/-- Naloga 2, korak 4: S₂ₘ₊₁ = S₂ₘ + b₂ₘ₊₁; če S₂ₘ → S in b → 0, gre tudi S₂ₘ₊₁ → S in cela vrsta ima vsoto S.
trditev: UNI-ULFKKT-MAT/vrste#naloga-2-lihe
besedilo: »Lihe: $S_{2m+1} = S_{2m} + b_{2m+1} \to S + 0 = S$. Ker sode in lihe delne vsote konvergirajo proti $S$, je $\lim S_n = S$.« -/
theorem naloga2_lihe {b : ℕ → ℝ} {S : ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0))
    (hS : Tendsto (fun m : ℕ => ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) atTop (𝓝 S)) :
    (∀ m : ℕ, ∑ k ∈ Finset.range (2 * m + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) =
      ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) + b (2 * m + 1)) ∧
    Tendsto (fun m : ℕ => ∑ k ∈ Finset.range (2 * m + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) atTop (𝓝 (S + 0)) ∧
    V1 (fun n => (-1) ^ (n + 1) * b n) S := by
  have e : ∀ m : ℕ, ∑ k ∈ Finset.range (2 * m + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) =
      ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) + b (2 * m + 1) := fun m => by
    rw [Finset.sum_range_succ, pow_succ, pow_succ, pow_mul]; norm_num
  have h2 : Tendsto (fun m : ℕ => 2 * m) atTop atTop := tendsto_id.const_mul_atTop' two_pos
  refine ⟨e, ?_, ?_⟩
  · simp only [e]
    exact hS.add (h0.comp ((tendsto_add_atTop_nat 1).comp h2))
  · obtain ⟨T, hT, -⟩ := leib hb h0
    have := tendsto_nhds_unique hS (hT.comp h2)
    rwa [this]

example := naloga2_lihe (b := fun n => 1 / (n : ℝ)) pad lim1n
  (naloga2_omejenost (fun n hn => one_div_pos.mpr (by exact_mod_cast hn)) pad).2.2.choose_spec

/-- Naloga 2, korak 5: lihe delne vsote padajo, sode naraščajo, S₂ₘ ≤ S ≤ S₂ₘ₊₁ in |S − Sₙ| ≤ |Sₙ₊₁ − Sₙ| = bₙ₊₁.
trditev: UNI-ULFKKT-MAT/vrste#naloga-2-ocena
besedilo: »Ocena: na enak način lihe delne vsote padajo. Sode torej naraščajo proti $S$, lihe padajo proti $S$, zato je $S_{2m} \le S \le S_{2m+1}$ in $S$ vedno leži med zaporednima delnima vsotama $S_n$ in $S_{n+1}$, torej $|S - S_n| \le |S_{n+1} - S_n| = b_{n+1}$.« -/
theorem naloga2_ocena {b : ℕ → ℝ} (hp : ∀ n ≥ 1, 0 < b n) (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) :
    (Antitone fun m : ℕ => ∑ k ∈ Finset.range (2 * m + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) ∧
    (Monotone fun m : ℕ => ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) ∧
    ∃ S, V1 (fun n => (-1) ^ (n + 1) * b n) S ∧
      (∀ m : ℕ, ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) ≤ S ∧
        S ≤ ∑ k ∈ Finset.range (2 * m + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) ∧
      ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ≤
          |∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ∧
        |∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| =
          b (n + 1) := by
  obtain ⟨S, h1, h2, h3⟩ := leib hb h0
  have e : ∀ n : ℕ, |∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) -
      ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| = b (n + 1) := fun n => by
    rw [Finset.sum_range_succ, add_sub_cancel_left, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
      abs_of_pos (hp _ (by omega))]
  refine ⟨antitone_nat_of_succ_le fun m => ?_, (naloga2_sode hb).2.2, S, h1, h2, fun n => ⟨by rw [e]; exact h3 n, e n⟩⟩
  rw [show 2 * (m + 1) + 1 = 2 * m + 1 + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ]
  have p : (-1 : ℝ) ^ (2 * m) = 1 := by rw [pow_mul]; norm_num
  simp only [pow_succ, p]
  have := hb (2 * m + 1 + 1) (by omega)
  linarith

example := naloga2_ocena (b := fun n => 1 / (n : ℝ)) (fun n hn => one_div_pos.mpr (by exact_mod_cast hn)) pad lim1n

/-- Naloga 2, korak 6: b = 1/n² izpolnjuje pogoje; 1/(n + 1)² < 10⁻³ natanko za (n + 1)² > 1000, tj. n + 1 ≥ 32.
trditev: UNI-ULFKKT-MAT/vrste#naloga-2-stevilo
besedilo: »Za $b_n = \frac{1}{n^2}$ so pogoji izpolnjeni. Zahtevamo $b_{n+1} = \frac{1}{(n + 1)^2} < 10^{-3}$, torej $(n + 1)^2 > 1000$. Ker je $31^2 = 961$ in $32^2 = 1024$, mora biti $n + 1 \ge 32$.« -/
theorem naloga2_stevilo : ((∀ n : ℕ, n ≥ 1 → 0 < 1 / (n : ℝ) ^ 2 ∧ 1 / ((n + 1 : ℕ) : ℝ) ^ 2 ≤ 1 / (n : ℝ) ^ 2) ∧
      Tendsto (fun n : ℕ => 1 / (n : ℝ) ^ 2) atTop (𝓝 0)) ∧
    (∀ n : ℕ, 1 / ((n : ℝ) + 1) ^ 2 < 10⁻¹ ^ 3 ↔ (n + 1) ^ 2 > 1000) ∧ 31 ^ 2 = 961 ∧ 32 ^ 2 = 1024 ∧
    ∀ n : ℕ, (n + 1) ^ 2 > 1000 ↔ n + 1 ≥ 32 := by
  refine ⟨⟨fun n hn => ?_, pot (k1_k0.mp pser2)⟩, fun n => ?_, by norm_num, by norm_num, fun n => ⟨fun h => ?_, fun h => ?_⟩⟩
  · have : (0 : ℝ) < n := by exact_mod_cast hn
    exact ⟨by positivity, one_div_le_one_div_of_le (by positivity) (by push_cast; nlinarith)⟩
  · rw [show (10⁻¹ : ℝ) ^ 3 = 1 / 1000 by norm_num, one_div_lt_one_div (by positivity) (by norm_num)]
    constructor
    · intro h; exact_mod_cast h
    · intro h; exact_mod_cast h
  · by_contra h'; have : n + 1 ≤ 31 := by omega
    nlinarith
  · nlinarith

example := naloga2_stevilo.1.1 1 le_rfl

/-- Naloga 2, odgovor: vsota je π²/12 ≈ 0,8225, pri 31 členih je napaka strogo manjša od 1/1024 < 10⁻³.
trditev: UNI-ULFKKT-MAT/vrste#naloga-2
besedilo: »Odgovor: zadošča $31$ členov (napaka je tedaj manjša od $\frac{1}{1024} < 10^{-3}$; prava vsota je $\frac{\pi^2}{12} \approx 0{,}8225$).« -/
theorem naloga2 : V1 (fun n => (-1) ^ (n + 1) * (1 / (n : ℝ) ^ 2)) (π ^ 2 / 12) ∧
    |π ^ 2 / 12 - ∑ k ∈ Finset.range 31, (-1 : ℝ) ^ (k + 1 + 1) * (1 / ((k + 1 : ℕ) : ℝ) ^ 2)| < 1 / 1024 ∧
    (1 / 1024 : ℝ) < 10⁻¹ ^ 3 ∧ |π ^ 2 / 12 - 0.8225| < 0.00005 := by
  have z := hasSum_zeta_two
  have e : HasSum (fun n : ℕ => 1 / ((2 * n : ℕ) : ℝ) ^ 2) (1 / 4 * (π ^ 2 / 6)) := by
    refine (z.mul_left (1 / 4)).congr_fun fun n => ?_
    push_cast; ring
  have d : HasSum (fun n : ℕ => if Even n then 1 / (n : ℝ) ^ 2 else 0) (1 / 4 * (π ^ 2 / 6)) := by
    rw [← Function.Injective.hasSum_iff (g := fun n : ℕ => 2 * n) (fun a b h => by simpa using h)]
    · simpa [Function.comp_def] using e
    · intro n hn
      refine ite_eq_right fun hh => hn ?_
      obtain ⟨m, rfl⟩ := hh
      exact ⟨m, by simp only; ring⟩
  have t : HasSum (fun n : ℕ => (-1 : ℝ) ^ (n + 1) * (1 / (n : ℝ) ^ 2)) (π ^ 2 / 12) := by
    have := z.sub (d.mul_left 2)
    rw [show π ^ 2 / 6 - 2 * (1 / 4 * (π ^ 2 / 6)) = π ^ 2 / 12 by ring] at this
    refine this.congr_fun fun n => ?_
    rcases Nat.even_or_odd n with h | h
    · simp only [h, ite_true, pow_succ, h.neg_one_pow]; ring
    · simp only [Nat.not_even_iff_odd.2 h, ite_false, pow_succ, h.neg_one_pow]; ring
  have v : V1 (fun n => (-1) ^ (n + 1) * (1 / (n : ℝ) ^ 2)) (π ^ 2 / 12) := v1_v0.2 (by simpa using v0 t)
  obtain ⟨S, hS, hl, -⟩ := leib (b := fun n => 1 / (n : ℝ) ^ 2) (fun n hn => (naloga2_stevilo.1.1 n hn).2) naloga2_stevilo.1.2
  obtain rfl : S = π ^ 2 / 12 := tendsto_nhds_unique hS v
  refine ⟨v, ?_, by norm_num, ?_⟩
  · have a := (hl 15).2
    have b := (hl 17).1
    simp only [Nat.reduceMul, Nat.reduceAdd] at a b
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ] at b
    generalize ∑ k ∈ Finset.range 31, (-1 : ℝ) ^ (k + 1 + 1) * (1 / ((k + 1 : ℕ) : ℝ) ^ 2) = T at a b ⊢
    norm_num at b
    rw [abs_lt]; constructor <;> linarith
  · have h1 := pi_gt_d6
    have h2 := pi_lt_d6
    rw [abs_lt]; constructor <;> nlinarith

/-- pomozno -/
theorem n3 {a : ℕ → ℝ} (h0 : ∀ n ≥ 1, 0 < a n) (h : K1 a) : (∃ N, ∀ n ≥ N, 0 < a n ∧ a n < 1) ∧ K1 fun n => a n ^ 2 := by
  have h1 := (pot (k1_k0.mp h)).eventually_lt_const one_pos
  have h2 := (eventually_atTop.mpr ⟨1, h0⟩).and h1
  refine ⟨eventually_atTop.mp h2, k1_k0.mpr (prim (h2.mono fun n hn => ⟨sq_nonneg _, by nlinarith [hn.1, hn.2]⟩) (k1_k0.mp h))⟩

/-- Naloga 3, korak 1.
trditev: UNI-ULFKKT-MAT/vrste#naloga-3-omejeni
besedilo: »(a) Velja. Ker vrsta konvergira, je $a_n \to 0$ (potrebni pogoj), zato je od nekega $N$ naprej $0 < a_n < 1$.« -/
theorem naloga3_omejeni {a : ℕ → ℝ} (h0 : ∀ n ≥ 1, 0 < a n) (h : K1 a) : Tendsto a atTop (𝓝 0) ∧
    (∃ N, ∀ n ≥ N, 0 < a n ∧ a n < 1) ∧ K1 fun n => a n ^ 2 := ⟨pot (k1_k0.mp h), n3 h0 h⟩

example := naloga3_omejeni (a := fun n => 1 / (n : ℝ) ^ 2) (fun n hn => (naloga2_stevilo.1.1 n hn).1) pser2

/-- Naloga 3, korak 2: 0 < aₙ < 1 da aₙ² ≤ aₙ; konvergenca ∑ aₙ².
trditev: UNI-ULFKKT-MAT/vrste#naloga-3-kvadrati
besedilo: »Za $n \ge N$ je tedaj $a_n^2 = a_n \cdot a_n \le a_n$, po primerjalnem kriteriju konvergira $\sum a_n^2$.« -/
theorem naloga3_kvadrati {a : ℕ → ℝ} (N : ℕ) (hN : ∀ n ≥ N, 0 < a n ∧ a n < 1) (h : K1 a) :
    (∀ n ≥ N, a n ^ 2 = a n * a n ∧ a n * a n ≤ a n) ∧ K1 fun n => a n ^ 2 := by
  have k : ∀ n ≥ N, a n ^ 2 = a n * a n ∧ a n * a n ≤ a n := fun n hn => ⟨sq _, by nlinarith [(hN n hn).1, (hN n hn).2]⟩
  exact ⟨k, k1_k0.mpr (prim (eventually_atTop.mpr ⟨N, fun n hn => ⟨sq_nonneg _, (k n hn).1.trans_le (k n hn).2⟩⟩) (k1_k0.mp h))⟩

example := naloga3_kvadrati (a := fun n => (1 / 2 : ℝ) ^ n) 1 (fun n hn => ⟨by positivity,
  pow_lt_one₀ (by norm_num) (by norm_num) (by omega)⟩) ⟨_, napaka_prvi_clen (q := 1 / 2) (by norm_num [abs_of_pos]) |>.2⟩

/-- pomozno -/
theorem n3b : (K1 fun n => (-1) ^ (n + 1) / √(n : ℝ)) ∧ (∀ n : ℕ, ((-1) ^ (n + 1) / √(n : ℝ)) ^ 2 = 1 / n) := by
  refine ⟨?_, fun n => ?_⟩
  · have hp : ∀ n : ℕ, n ≥ 1 → 1 / √((n + 1 : ℕ) : ℝ) ≤ 1 / √(n : ℝ) := fun n hn =>
      one_div_le_one_div_of_le (sqrt_pos.mpr (by exact_mod_cast hn)) (sqrt_le_sqrt (by push_cast; linarith))
    have hl : Tendsto (fun n : ℕ => 1 / √(n : ℝ)) atTop (𝓝 0) := by
      simp only [one_div]
      exact tendsto_inv_atTop_zero.comp (tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
    obtain ⟨S, h, -⟩ := leib (b := fun n => 1 / √(n : ℝ)) hp hl
    exact ⟨S, h.congr fun n => Finset.sum_congr rfl fun k _ => mul_one_div _ _⟩
  · rw [div_pow, ← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow, sq_sqrt n.cast_nonneg]

/-- Naloga 3, korak 3: ∑ (−1)ⁿ⁺¹/√n konvergira po Leibnizu.
trditev: UNI-ULFKKT-MAT/vrste#naloga-3-protiprimer
besedilo: »(b) Ne velja. Protiprimer: $a_n = \frac{(-1)^{n+1}}{\sqrt n}$; $\frac{1}{\sqrt n}$ pada proti $0$, zato $\sum a_n$ konvergira po Leibnizu.« -/
theorem naloga3_protiprimer : (∀ n : ℕ, n ≥ 1 → 1 / √((n + 1 : ℕ) : ℝ) ≤ 1 / √(n : ℝ)) ∧
    Tendsto (fun n : ℕ => 1 / √(n : ℝ)) atTop (𝓝 0) ∧ (K1 fun n => (-1) ^ (n + 1) / √(n : ℝ)) ∧
    ¬ ∀ a : ℕ → ℝ, K1 a → K1 fun n => a n ^ 2 := by
  refine ⟨fun n hn => one_div_le_one_div_of_le (sqrt_pos.mpr (by exact_mod_cast hn)) (sqrt_le_sqrt (by push_cast; linarith)),
    ?_, n3b.1, fun h => harm ?_⟩
  · simp only [one_div]
    exact tendsto_inv_atTop_zero.comp (tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
  · simpa only [n3b.2] using h _ n3b.1

example := naloga3_protiprimer.1 1 le_rfl

/-- Naloga 3, korak 4: kvadrati so 1/n, vrsta divergira.
trditev: UNI-ULFKKT-MAT/vrste#naloga-3-harmonicna
besedilo: »Toda kvadrati členov so $\frac{1}{n}$, vrsta kvadratov je torej harmonična in divergira.« -/
theorem naloga3_harmonicna : (∀ n : ℕ, ((-1) ^ (n + 1) / √(n : ℝ)) ^ 2 = 1 / n) ∧
    ¬ K1 fun n => ((-1) ^ (n + 1) / √(n : ℝ)) ^ 2 := ⟨n3b.2, by simp only [n3b.2]; exact harm⟩

/-! ## Drugače -/

/-- ∑ 1/2ⁿ = 1; delne vsote 0,5; 0,75; 0,875; 0,9375 in vse so manjše od 1.
trditev: UNI-ULFKKT-MAT/vrste#polovice
besedilo: »delne vsote $0{,}5$; $0{,}75$; $0{,}875$; $0{,}9375$ se bližajo $1$.« -/
theorem polovice : V1 (fun n => 1 / (2 : ℝ) ^ n) 1 ∧ (∀ n : ℕ, ∑ k ∈ Finset.range n, 1 / (2 : ℝ) ^ (k + 1) < 1) ∧
    ∑ k ∈ Finset.range 1, 1 / (2 : ℝ) ^ (k + 1) = 0.5 ∧ ∑ k ∈ Finset.range 2, 1 / (2 : ℝ) ^ (k + 1) = 0.75 ∧
    ∑ k ∈ Finset.range 3, 1 / (2 : ℝ) ^ (k + 1) = 0.875 ∧ ∑ k ∈ Finset.range 4, 1 / (2 : ℝ) ^ (k + 1) = 0.9375 := by
  have e : ∀ n : ℕ, ∑ k ∈ Finset.range n, 1 / (2 : ℝ) ^ (k + 1) = 1 - 1 / 2 ^ n := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih, pow_succ]; field_simp; ring
  refine ⟨?_, fun n => ?_, ?_, ?_, ?_, ?_⟩
  · have := (napaka_prvi_clen (q := 1 / 2) (by norm_num [abs_of_pos])).2
    rw [show (1 / 2 : ℝ) / (1 - 1 / 2) = 1 by norm_num] at this
    refine this.congr fun n => Finset.sum_congr rfl fun k _ => ?_
    beta_reduce
    rw [one_div, inv_pow, one_div]
  · rw [e]; have : (0 : ℝ) < 1 / 2 ^ n := by positivity
    linarith
  all_goals norm_num [Finset.sum_range_succ]

/-- Odmerki 100 mg z ostankom 25 %: vsota 100/(1 − 0,25) ≈ 133, delne vsote so pod njo, pred odmerkom ≈ 33.
trditev: UNI-ULFKKT-MAT/vrste#farmakokinetika
besedilo: »Tik po $n$-tem odmerku je v telesu $100 + 100 \cdot 0{,}25 + 100 \cdot 0{,}25^2 + \dots + 100 \cdot 0{,}25^{n-1}\,\mathrm{mg}$. Po dolgem času je to geometrijska vrsta z vsoto $\dfrac{100}{1 - 0{,}25} \approx 133\,\mathrm{mg}$ (največja količina), tik pred odmerkom pa $133 - 100 = 33\,\mathrm{mg}$ (najmanjša).« -/
theorem farmakokinetika : V0 (fun n => 100 * 0.25 ^ n) (100 / (1 - 0.25)) ∧
    |(100 : ℝ) / (1 - 0.25) - 133| < 0.5 ∧ (133 : ℝ) - 100 = 33 ∧ |(100 : ℝ) / (1 - 0.25) - 100 - 33| < 0.5 ∧
    ∀ n : ℕ, ∑ k ∈ Finset.range n, (100 : ℝ) * 0.25 ^ k ≤ 100 / (1 - 0.25) := by
  have h := geoV 100 (q := 0.25) (by norm_num [abs_of_pos])
  refine ⟨h, by norm_num [abs_lt], by norm_num, by norm_num [abs_lt], fun n => ?_⟩
  have hm : Monotone fun n : ℕ => ∑ k ∈ Finset.range n, (100 : ℝ) * 0.25 ^ k := fun m n h =>
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h) fun i _ _ => by positivity
  exact hm.ge_of_tendsto h n

/-- Nihajna particijska funkcija: ∑_{v≥0} e^(−vx) = 1/(1 − e^(−x)) za x > 0.
trditev: UNI-ULFKKT-MAT/vrste#particijska-funkcija
besedilo: »Nihajna particijska funkcija dvoatomne molekule je geometrijska vrsta: $q = \sum_{v=0}^\infty \mathrm{e}^{-vx} = \frac{1}{1 - \mathrm{e}^{-x}}$« -/
theorem particijska_funkcija {x : ℝ} (hx : 0 < x) : V0 (fun v => exp (-(v * x))) (1 / (1 - exp (-x))) := by
  have h := geoV 1 (q := exp (-x)) (by rw [abs_of_pos (Real.exp_pos _)]; rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by linarith))
  refine h.congr fun n => Finset.sum_congr rfl fun k _ => ?_
  beta_reduce
  rw [one_mul, ← Real.exp_nat_mul]; congr 1; ring

example := particijska_funkcija one_pos

/-- ln(1 − x) = −∑ xⁿ/n; pri x = 0,01 je drugi člen x²/2 = 5·10⁻⁵.
trditev: UNI-ULFKKT-MAT/vrste#priblizek-log
besedilo: »Pri $x_B = 0{,}01$ je prvi izpuščeni člen $5 \cdot 10^{-5}$« -/
theorem priblizek_log : V1 (fun n => (0.01 : ℝ) ^ n / n) (-log (1 - 0.01)) ∧ (0.01 : ℝ) ^ 2 / 2 = 5 * 10⁻¹ ^ 5 :=
  ⟨p3v (by norm_num) (by norm_num), by norm_num⟩

/-- Teleskopska vrsta 1: razcep (n ≥ 1).
trditev: UNI-ULFKKT-MAT/vrste#teleskop-razcep
besedilo: »**Razstavimo člen** na delne ulomke: $\dfrac{1}{n(n+1)} = \dfrac1n - \dfrac{1}{n+1}$ (preizkus: $\dfrac{(n+1) - n}{n(n+1)}$).« -/
theorem teleskop_razcep (n : ℕ) (hn : 1 ≤ n) : 1 / ((n : ℝ) * (n + 1)) = 1 / n - 1 / (n + 1) ∧
    1 / (n : ℝ) - 1 / (n + 1) = ((n + 1) - n) / (n * (n + 1)) := by
  have h : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have h1 : (n : ℝ) + 1 ≠ 0 := by positivity
  constructor
  · field_simp; ring
  · field_simp

example := teleskop_razcep 1 le_rfl

/-- pomozno -/
theorem tel (n : ℕ) : ∑ k ∈ Finset.range n, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) = 1 - 1 / ((n : ℝ) + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]; push_cast
    have h1 : (n : ℝ) + 1 ≠ 0 := by positivity
    have h2 : (n : ℝ) + 1 + 1 ≠ 0 := by positivity
    field_simp; ring

/-- Teleskopska vrsta 2: S₁ = 0,5, S₂ ≈ 0,6667, S₃ = 0,75, S₄ = 0,8.
trditev: UNI-ULFKKT-MAT/vrste#teleskop-delne
besedilo: »**Prve delne vsote numerično:** $S_1 = 0{,}5$, $S_2 = 0{,}5 + 0{,}1667 = 0{,}6667$, $S_3 = 0{,}75$, $S_4 = 0{,}8$.« -/
theorem teleskop_delne : ∑ k ∈ Finset.range 1, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) = 0.5 ∧
    |1 / ((2 : ℝ) * (2 + 1)) - 0.1667| < 0.00005 ∧ 
    |∑ k ∈ Finset.range 2, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) - 0.6667| < 0.00005 ∧
    ∑ k ∈ Finset.range 3, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) = 0.75 ∧
    ∑ k ∈ Finset.range 4, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) = 0.8 := by
  simp only [tel]; norm_num [abs_lt]

/-- Teleskopska vrsta 3: Sₙ = ∑ (1/k − 1/(k + 1)) = 1 − 1/(n + 1) = n/(n + 1).
trditev: UNI-ULFKKT-MAT/vrste#teleskop-vsota
besedilo: »**Splošna delna vsota:** $S_n = \left(1 - \tfrac12\right) + \left(\tfrac12 - \tfrac13\right) + \dots + \left(\tfrac1n - \tfrac{1}{n+1}\right)$. Notranji členi se odštejejo (**teleskopska vsota**), ostane $S_n = 1 - \dfrac{1}{n+1} = \dfrac{n}{n+1}$.« -/
theorem teleskop_vsota (n : ℕ) : ∑ k ∈ Finset.range n, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) =
      ∑ k ∈ Finset.range n, (1 / ((k + 1 : ℕ) : ℝ) - 1 / (((k + 1 : ℕ) : ℝ) + 1)) ∧
    ∑ k ∈ Finset.range n, (1 / ((k + 1 : ℕ) : ℝ) - 1 / (((k + 1 : ℕ) : ℝ) + 1)) = 1 - 1 / ((n : ℝ) + 1) ∧
    1 - 1 / ((n : ℝ) + 1) = n / (n + 1) := by
  have e : ∑ k ∈ Finset.range n, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) =
      ∑ k ∈ Finset.range n, (1 / ((k + 1 : ℕ) : ℝ) - 1 / (((k + 1 : ℕ) : ℝ) + 1)) :=
    Finset.sum_congr rfl fun k _ => (teleskop_razcep (k + 1) (by omega)).1
  have h1 : (n : ℝ) + 1 ≠ 0 := by positivity
  exact ⟨e, by rw [← e, tel], by field_simp; ring⟩

/-- Teleskopska vrsta 4: S₄ = 4/5, S₁₀ = 10/11 ≈ 0,9091.
trditev: UNI-ULFKKT-MAT/vrste#teleskop-preizkus
besedilo: »**Preizkus:** $S_4 = \frac45 = 0{,}8$ in $S_{10} = \frac{10}{11} = 0{,}9091$.« -/
theorem teleskop_preizkus : ∑ k ∈ Finset.range 4, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) = 4 / 5 ∧ (4 / 5 : ℝ) = 0.8 ∧
    ∑ k ∈ Finset.range 10, 1 / (((k + 1 : ℕ) : ℝ) * ((k + 1 : ℕ) + 1)) = 10 / 11 ∧ |(10 / 11 : ℝ) - 0.9091| < 0.00005 := by
  simp only [tel]; norm_num [abs_lt]

/-- pomozno -/
theorem telV : V1 (fun n => 1 / ((n : ℝ) * (n + 1))) 1 := by
  unfold V1
  simp only [tel]
  have := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ) |>.const_sub 1
  rwa [sub_zero] at this

/-- Teleskopska vrsta 5: S = lim n/(n + 1) = 1.
trditev: UNI-ULFKKT-MAT/vrste#teleskop-limita
besedilo: »**Limita:** $S = \lim_{n \to \infty} \dfrac{n}{n+1} = 1$.« -/
theorem teleskop_limita : Tendsto (fun n : ℕ => (n : ℝ) / (n + 1)) atTop (𝓝 1) ∧ V1 (fun n => 1 / ((n : ℝ) * (n + 1))) 1 :=
  ⟨tendsto_natCast_div_add_atTop (1 : ℝ), telV⟩

/-- Teleskopska vrsta 6: 1/(n(n + 1)) ≤ 1/n² ≤ 2/(n(n + 1)) (n ≥ 1), zato ∑ 1/n² konvergira.
trditev: UNI-ULFKKT-MAT/vrste#teleskop-primerjava
besedilo: »**Primerjava:** ker je $\frac{1}{n(n+1)} \le \frac{1}{n^2}$ in obratno $\frac{1}{n^2} \le \frac{2}{n(n+1)}$, iz te vrste po primerjalnem kriteriju sledi tudi konvergenca $\sum \frac{1}{n^2}$.« -/
theorem teleskop_primerjava : (∀ n : ℕ, 1 ≤ n → 1 / ((n : ℝ) * (n + 1)) ≤ 1 / (n : ℝ) ^ 2 ∧
      1 / (n : ℝ) ^ 2 ≤ 2 / ((n : ℝ) * (n + 1))) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 := by
  refine ⟨fun n hn => ?_, pser2⟩
  have h : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have h0 : (0 : ℝ) < n := by linarith
  refine ⟨one_div_le_one_div_of_le (by positivity) (by nlinarith), ?_⟩
  rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith

example := teleskop_primerjava.1 1 le_rfl

/-- pomozno -/
theorem cauchy (a : ℕ → ℝ) : K1 a ↔ ∀ ε > 0, ∃ N, ∀ m n, n ≥ N → m > n → |∑ k ∈ Finset.Ico n m, a (k + 1)| < ε := by
  have : K1 a ↔ CauchySeq fun n => ∑ k ∈ Finset.range n, a (k + 1) := ⟨fun ⟨S, h⟩ => h.cauchySeq, cauchySeq_tendsto_of_complete⟩
  rw [this, Metric.cauchySeq_iff']
  constructor
  · intro h ε hε
    obtain ⟨N, hN⟩ := h (ε / 2) (half_pos hε)
    refine ⟨N, fun m n hn hm => ?_⟩
    have h1 := hN n hn
    have h2 := hN m (by omega)
    rw [Real.dist_eq, abs_lt] at h1 h2
    rw [Finset.sum_Ico_eq_sub _ hm.le, abs_lt]
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  · intro h ε hε
    obtain ⟨N, hN⟩ := h ε hε
    refine ⟨N, fun n hn => ?_⟩
    rcases eq_or_lt_of_le hn with rfl | hn
    · simpa using hε
    · rw [Real.dist_eq, ← Finset.sum_Ico_eq_sub _ hn.le]; exact hN n N le_rfl hn

/-- Cauchyjev pogoj: vrsta konvergira natanko tedaj, ko so odseki aₙ₊₁ + … + aₘ poljubno majhni.
trditev: UNI-ULFKKT-MAT/vrste#cauchyjev-pogoj
besedilo: »$$\left|a_{n+1} + a_{n+2} + \dots + a_{m}\right| < \varepsilon \qquad \text{za vse } m > n \ge N.$$« -/
theorem cauchyjev_pogoj (a : ℕ → ℝ) :
    K1 a ↔ ∀ ε > 0, ∃ N, ∀ m n, n ≥ N → m > n → |∑ k ∈ Finset.Ico n m, a (k + 1)| < ε := cauchy a

example := (cauchyjev_pogoj fun _ => 0).mpr (fun ε hε => ⟨0, fun _ _ _ _ => by simpa using hε⟩)

/-- Za m = n + 1 dobimo |aₙ₊₁| < ε, torej aₙ → 0.
trditev: UNI-ULFKKT-MAT/vrste#cauchyjev-potrebni
besedilo: »Za $m = n + 1$ dobimo $|a_{n+1}| < \varepsilon$, kar je dokaz potrebnega pogoja $a_n \to 0$.« -/
theorem cauchyjev_potrebni {a : ℕ → ℝ} (h : ∀ ε > 0, ∃ N, ∀ m n, n ≥ N → m > n → |∑ k ∈ Finset.Ico n m, a (k + 1)| < ε) :
    (∀ ε > 0, ∃ N, ∀ n ≥ N, |a (n + 1)| < ε) ∧ Tendsto a atTop (𝓝 0) := by
  refine ⟨fun ε hε => ?_, pot (k1_k0.mp ((cauchy a).mpr h))⟩
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun n hn => by simpa using hN (n + 1) n hn (Nat.lt_succ_self n)⟩

example := cauchyjev_potrebni (a := fun _ => 0) (fun ε hε => ⟨0, fun _ _ _ _ => by simpa using hε⟩)

/-- S_{2^k} ≥ 1 + k/2 (vsaka skupina dolžine 2^j prispeva vsaj 1/2).
trditev: UNI-ULFKKT-MAT/vrste#harmonicna-skupine
besedilo: »$$S_{2^k} = 1 + \tfrac12 + \left(\tfrac13 + \tfrac14\right) + \left(\tfrac15 + \dots + \tfrac18\right) + \dots \ge 1 + \tfrac12 + \tfrac12 + \dots + \tfrac12 = 1 + \tfrac{k}{2}.$$« -/
theorem harmonicna_skupine (k : ℕ) : 1 + (k : ℝ) / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((i + 1 : ℕ) : ℝ) ∧
    1 / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), 1 / ((2 ^ k + i + 1 : ℕ) : ℝ) := harm_sk k

/-- Absolutna konvergenca ⟹ konvergenca prek trikotniške neenakosti in Cauchyjevega pogoja.
trditev: UNI-ULFKKT-MAT/vrste#absolutna-cauchy
besedilo: »**Absolutna konvergenca ⇒ konvergenca.** Če $\sum |a_n|$ konvergira, je za $m > n \ge N$: $\left|\sum_{k=n+1}^m a_k\right| \le \sum_{k=n+1}^m |a_k| < \varepsilon$ (trikotniška neenakost in Cauchyjev pogoj za $\sum |a_n|$). Torej $\sum a_n$ zadošča Cauchyjevemu pogoju.« -/
theorem absolutna_cauchy (a : ℕ → ℝ) : (∀ n m : ℕ, |∑ k ∈ Finset.Ico n m, a (k + 1)| ≤ ∑ k ∈ Finset.Ico n m, |a (k + 1)|) ∧
    ((K1 fun n => |a n|) → (∀ ε > 0, ∃ N, ∀ m n, n ≥ N → m > n → ∑ k ∈ Finset.Ico n m, |a (k + 1)| < ε ∧
      |∑ k ∈ Finset.Ico n m, a (k + 1)| < ε) ∧ K1 a) := by
  have t : ∀ n m : ℕ, |∑ k ∈ Finset.Ico n m, a (k + 1)| ≤ ∑ k ∈ Finset.Ico n m, |a (k + 1)| := fun n m =>
    Finset.abs_sum_le_sum_abs _ _
  refine ⟨t, fun h => ⟨fun ε hε => ?_, absk h⟩⟩
  obtain ⟨N, hN⟩ := (cauchy _).mp h ε hε
  refine ⟨N, fun m n hn hm => ?_⟩
  have := (le_abs_self _).trans_lt (hN m n hn hm)
  exact ⟨this, (t n m).trans_lt this⟩

example := (absolutna_cauchy fun _ => 0).2 ⟨0, by simp [V1]⟩

/-- Dokaz kvocientnega kriterija: aₙ₊₁ ≤ q aₙ od N naprej ⟹ a_{N+k} ≤ a_N qᵏ, konvergira; pri L > 1 členi od nekod naraščajo in aₙ ↛ 0.
trditev: UNI-ULFKKT-MAT/vrste#kvocientni-dokaz
besedilo: »**Dokaz kvocientnega kriterija.** Naj bo $\lim a_{n+1}/a_n = L < 1$ in izberimo $q$ z $L < q < 1$. Od nekega $N$ naprej je $a_{n+1} \le q\,a_n$, torej $a_{N+k} \le a_N q^k$. Vrsta je od $N$ naprej omejena z geometrijsko vrsto $a_N\sum q^k$, ki konvergira. Pri $L > 1$ členi od nekod naraščajo, zato $a_n \not\to 0$.« -/
theorem kvocientni_dokaz {a : ℕ → ℝ} {L : ℝ} (h0 : ∀ n, 0 < a n) (h : Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 L)) :
    (∀ q, L < q → ∃ N, (∀ n ≥ N, a (n + 1) ≤ q * a n) ∧ ∀ k, a (N + k) ≤ a N * q ^ k) ∧ (L < 1 → K1 a) ∧
    (1 < L → (∃ N, ∀ n ≥ N, a n < a (n + 1)) ∧ ¬ Tendsto a atTop (𝓝 0)) := by
  refine ⟨fun q hq => ?_, (kvoc (Eventually.of_forall h0) h).1, fun hL => ?_⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (h.eventually_lt_const hq)
    have k1 : ∀ n ≥ N, a (n + 1) ≤ q * a n := fun n hn => ((div_lt_iff₀ (h0 n)).mp (hN n hn)).le
    have hq0 : 0 ≤ q := by
      have := (h0 (N + 1)).trans_le (k1 N le_rfl)
      exact (pos_of_mul_pos_left this (h0 N).le).le
    refine ⟨N, k1, fun k => ?_⟩
    induction k with
    | zero => simp
    | succ k ih =>
      calc a (N + (k + 1)) ≤ q * a (N + k) := k1 (N + k) (Nat.le_add_right _ _)
        _ ≤ q * (a N * q ^ k) := mul_le_mul_of_nonneg_left ih hq0
        _ = a N * q ^ (k + 1) := by ring
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (h.eventually_const_lt hL)
    have k1 : ∀ n ≥ N, a n < a (n + 1) := fun n hn => by
      have := (lt_div_iff₀ (h0 n)).mp (hN n hn); linarith
    refine ⟨⟨N, k1⟩, fun ht => ?_⟩
    have hm : ∀ m, a N ≤ a (m + N) := fun m => by
      induction m with
      | zero => simp
      | succ m ih =>
        refine ih.trans ?_
        rw [show m + 1 + N = m + N + 1 by ring]
        exact (k1 _ (Nat.le_add_left _ _)).le
    exact absurd (h0 N) (not_lt.mpr (ge_of_tendsto' ((tendsto_add_atTop_iff_nat N).mpr ht) hm))

example := (kvocientni_dokaz (a := fun n => (1 / 2 : ℝ) ^ n) (L := 1 / 2) (fun n => by positivity)
  (tendsto_const_nhds.congr fun n => by rw [pow_succ]; field_simp)).1 1 (by norm_num)
example := (kvocientni_dokaz (a := fun n => (1 / 2 : ℝ) ^ n) (L := 1 / 2) (fun n => by positivity)
  (tendsto_const_nhds.congr fun n => by rw [pow_succ]; field_simp)).2.1 (by norm_num)
example := (kvocientni_dokaz (a := fun n => (2 : ℝ) ^ n) (L := 2) (fun n => by positivity)
  (tendsto_const_nhds.congr fun n => by rw [pow_succ]; field_simp)).2.2 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: ∑_{n≥0} (1/3)ⁿ = 3/2, od n = 1 naprej 1/2.
trditev: UNI-ULFKKT-MAT/vrste#kviz-geometrijska
besedilo: »Geometrijska vrsta s prvim členom $1$ in $q = \frac13$: $\dfrac{1}{1 - 1/3} = \dfrac32$. $\frac12$ bi dobil, če bi seštevanje začel pri $n = 1$.« -/
theorem kviz_geometrijska : V0 (fun n => (1 / 3 : ℝ) ^ n) (1 / (1 - 1 / 3)) ∧ (1 : ℝ) / (1 - 1 / 3) = 3 / 2 ∧
    V1 (fun n => (1 / 3 : ℝ) ^ n) (1 / 2) := by
  have h : |(1 / 3 : ℝ)| < 1 := by norm_num [abs_of_pos]
  refine ⟨by simpa using geoV 1 h, by norm_num, ?_⟩
  have := (napaka_prvi_clen h).2
  norm_num at this ⊢; exact this

/-- Preveri se 2: p = 2 > 1, ∑ 1/n² konvergira.
trditev: UNI-ULFKKT-MAT/vrste#kviz-kvadrat
besedilo: »To je posplošena harmonična vrsta s $p = 2 > 1$, ki konvergira.« -/
theorem kviz_kvadrat : (2 : ℝ) > 1 ∧ (K1 fun n => 1 / (n : ℝ) ^ (2 : ℝ)) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 :=
  ⟨one_lt_two, (pser 2).mpr one_lt_two, pser2⟩

/-- Preveri se 2: alternirajoča harmonična vrsta konvergira, vrsta absolutnih vrednosti divergira.
trditev: UNI-ULFKKT-MAT/vrste#kviz-alternirajoca
besedilo: »Ta vrsta konvergira po Leibnizovem kriteriju; divergira le vrsta njenih absolutnih vrednosti.« -/
theorem kviz_alternirajoca : (K1 fun n => (-1) ^ (n + 1) / (n : ℝ)) ∧ ¬ K1 fun n : ℕ => |(-1) ^ (n + 1) / (n : ℝ)| :=
  absolutna_konvergenca.2.2

/-- Preveri se 2: ∑ 1/nᵖ konvergira le za p > 1; ∑ 1/√n divergira, ∑ 1/n² konvergira, alternirajoča pogojno.
trditev: UNI-ULFKKT-MAT/vrste#kviz-divergira
besedilo: »$\sum \frac{1}{n^p}$ konvergira le za $p > 1$; pri $\frac{1}{\sqrt n}$ je $p = \frac12$. Vrsta $\sum \frac{1}{n^2}$ konvergira ($p = 2$), alternirajoča harmonična pa po Leibnizu (pogojno).« -/
theorem kviz_divergira : (∀ p : ℝ, (K1 fun n => 1 / (n : ℝ) ^ p) ↔ 1 < p) ∧ (∀ x : ℝ, √x = x ^ (1 / 2 : ℝ)) ∧
    (¬ K1 fun n => 1 / √(n : ℝ)) ∧ (K1 fun n => 1 / (n : ℝ) ^ 2) ∧ (K1 fun n => (-1) ^ (n + 1) / (n : ℝ)) ∧
    ¬ K1 fun n : ℕ => |(-1) ^ (n + 1) / (n : ℝ)| := ⟨pser, Real.sqrt_eq_rpow, koren_div, pser2, absolutna_konvergenca.2.2⟩

/-- Preveri se 3: iz aₙ → 0 ne sledi ne konvergenca ne divergenca.
trditev: UNI-ULFKKT-MAT/vrste#kviz-potrebni
besedilo: »Pogoj $a_n \to 0$ je potreben, ni pa zadosten: $\sum \frac1{n^2}$ konvergira, $\sum \frac1n$ divergira, pri obeh pa členi gredo proti $0$.« -/
theorem kviz_potrebni : (K1 fun n => 1 / (n : ℝ) ^ 2) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧
    Tendsto (fun n : ℕ => 1 / (n : ℝ) ^ 2) atTop (𝓝 0) ∧ Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) :=
  ⟨pser2, harm, naloga2_stevilo.1.2, lim1n⟩

/-- Preveri se 4: |cₙ/cₙ₊₁| = n + 1 → ∞; vrsta ∑ xⁿ/n! konvergira za vsak x z vsoto eˣ.
trditev: UNI-ULFKKT-MAT/vrste#kviz-polmer
besedilo: »$\left|\dfrac{c_n}{c_{n+1}}\right| = \dfrac{(n+1)!}{n!} = n + 1 \to \infty$. Vrsta konvergira za vsak realni $x$; njena vsota je $\mathrm{e}^x$.« -/
theorem kviz_polmer : (∀ n : ℕ, |1 / (n.factorial : ℝ) / (1 / ((n + 1).factorial : ℝ))| = (n + 1).factorial / n.factorial ∧
      ((n + 1).factorial : ℝ) / n.factorial = n + 1) ∧ Tendsto (fun n : ℕ => (n : ℝ) + 1) atTop atTop ∧
    ∀ x : ℝ, V0 (fun n => x ^ n / (n.factorial : ℝ)) (exp x) := by
  refine ⟨fun n => ⟨?_, ?_⟩, tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop, vexp⟩
  · rw [abs_of_nonneg (by positivity), div_div_eq_mul_div, div_one, one_div, inv_mul_eq_div]
  · have : (n.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr n.factorial_ne_zero
    rw [Nat.factorial_succ]; push_cast; field_simp

/-! ## Dopolnitve -/

/-- Če je ∑ |aₙ| konvergentna, ima vsaka prerazporeditev (permutacija σ) isto vsoto in tudi absolutno konvergira.
trditev: UNI-ULFKKT-MAT/vrste#prerazporeditev
besedilo: »Pri absolutno konvergentnih vrstah lahko člene poljubno prerazporedimo in vsota ostane enaka« -/
theorem prerazporeditev (a : ℕ → ℝ) (σ : Equiv.Perm ℕ) (h : K0 fun n => |a n|) :
    ∃ S, V0 a S ∧ V0 (fun n => a (σ n)) S ∧ K0 fun n => |a (σ n)| := by
  have hs : Summable a := ((k0_sum fun n => abs_nonneg _).1 h).of_abs
  have hp : HasSum (fun n => a (σ n)) (∑' n, a n) := σ.hasSum_iff.2 hs.hasSum
  exact ⟨_, v0 hs.hasSum, v0 hp, (k0_sum fun n => abs_nonneg _).2 hp.summable.abs⟩

example := prerazporeditev (fun n => (-1 / 2) ^ n) (Equiv.swap 0 1)
  ⟨2, by simpa [abs_pow, abs_div] using v0 hasSum_geometric_two⟩

/-- Polmer iz limite korenov: za l·|x − x₀| < 1 absolutna konvergenca, za > 1 divergenca.
pomozno -/
theorem polmer_koren {c : ℕ → ℝ} {x₀ l : ℝ} (h : Tendsto (fun n : ℕ => |c n| ^ (1 / (n : ℝ))) atTop (𝓝 l)) (x : ℝ) :
    (l * |x - x₀| < 1 → K0 fun n => |c n * (x - x₀) ^ n|) ∧ (1 < l * |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) := by
  have t : Tendsto (fun n : ℕ => |c n * (x - x₀) ^ n| ^ (1 / (n : ℝ))) atTop (𝓝 (l * |x - x₀|)) := by
    refine (h.mul_const |x - x₀|).congr' ?_
    filter_upwards [eventually_ne_atTop 0] with n hn
    rw [abs_mul, abs_pow, Real.mul_rpow (abs_nonneg _) (by positivity), one_div, Real.pow_rpow_inv_natCast (abs_nonneg _) hn]
  refine ⟨fun h1 => k1_k0.1 ((koren (fun n => abs_nonneg _) t).1 h1), fun h1 k => ?_⟩
  have z := (pot k).abs
  rw [abs_zero] at z
  have g : ∀ᶠ n : ℕ in atTop, 1 < |c n * (x - x₀) ^ n| := by
    filter_upwards [t.eventually_const_lt h1, eventually_ne_atTop 0] with n hn h0
    by_contra hc
    exact absurd (Real.rpow_le_one (abs_nonneg _) (not_lt.1 hc) (by positivity)) (not_le.2 hn)
  obtain ⟨n, h2, h3⟩ := (g.and (z.eventually_lt_const one_pos)).exists
  linarith

/-- Formuli za polmer: iz limite |cₙ/cₙ₊₁| → R (0 < R) in iz limite ⁿ√|cₙ| → l (1/R = l > 0, pri l = 0 vrsta absolutno konvergira povsod, R = ∞).
trditev: UNI-ULFKKT-MAT/vrste#polmer-formuli
besedilo: »$$R = \lim_{n \to \infty}\left|\frac{c_n}{c_{n+1}}\right| \qquad \text{ali} \qquad \frac1R = \lim_{n \to \infty}\sqrt[n]{|c_n|},$$« -/
theorem polmer_formuli {c : ℕ → ℝ} (x₀ : ℝ) :
    (∀ R : ℝ, (∀ᶠ n in atTop, c n ≠ 0) → 0 < R → Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R) → ∀ x,
      (|x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧ (R < |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n)) ∧
    (∀ R : ℝ, 0 < R → Tendsto (fun n : ℕ => |c n| ^ (1 / (n : ℝ))) atTop (𝓝 (1 / R)) → ∀ x,
      (|x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧ (R < |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n)) ∧
    (Tendsto (fun n : ℕ => |c n| ^ (1 / (n : ℝ))) atTop (𝓝 0) → ∀ x, K0 fun n => |c n * (x - x₀) ^ n|) := by
  refine ⟨fun R hc hR h x => (polmer hc hR h x).2, fun R hR h x => ⟨fun hx => ?_, fun hx => ?_⟩,
    fun h x => (polmer_koren h x).1 (by simp)⟩
  · exact (polmer_koren h x).1 (by rw [one_div_mul_eq_div]; exact (div_lt_one hR).2 hx)
  · exact (polmer_koren h x).2 (by rw [one_div_mul_eq_div]; exact (one_lt_div hR).2 hx)

example := (polmer_formuli (c := fun _ => 1) 0).1 1 (Eventually.of_forall fun _ => one_ne_zero) one_pos (by simp) (1 / 2)
example := (polmer_formuli (c := fun _ => 1) 0).2.1 1 one_pos (by simp) (1 / 2)

open ENNReal in
/-- Za R z 1/R = limsup ⁿ√|cₙ| (v [0, ∞], 1/0 = ∞, 1/∞ = 0) vrsta absolutno konvergira za |x − x₀| < R in divergira za |x − x₀| > R; brez pogojev o koeficientih.
trditev: UNI-ULFKKT-MAT/vrste#cauchy-hadamard
besedilo: »$$\frac{1}{R} = \limsup_{n \to \infty} \sqrt[n]{|c_n|}$$« -/
theorem cauchy_hadamard (c : ℕ → ℝ) (x₀ : ℝ) : ∃ R : ℝ≥0∞,
    1 / R = limsup (fun n : ℕ => ENNReal.ofReal (|c n| ^ (1 / (n : ℝ)))) atTop ∧
    ∀ x : ℝ, (ENNReal.ofReal |x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧
      (R < ENNReal.ofReal |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) := by
  have hn (n : ℕ) : ‖FormalMultilinearSeries.ofScalars ℝ c n‖ = |c n| := FormalMultilinearSeries.ofScalars_norm ℝ c n
  have ha (x : ℝ) : ENNReal.ofReal |x - x₀| = (Real.nnabs (x - x₀) : ℝ≥0∞) := by
    rw [← ENNReal.ofReal_coe_nnreal, Real.coe_nnabs]
  refine ⟨(FormalMultilinearSeries.ofScalars ℝ c).radius, ?_, fun x => ⟨fun h => ?_, fun h hk => ?_⟩⟩
  · rw [FormalMultilinearSeries.radius_eq_liminf, one_div, ENNReal.inv_liminf]
    congr 1
    funext n
    rw [one_div, inv_inv, ← ENNReal.ofReal_coe_nnreal, NNReal.coe_rpow, coe_nnNorm, hn]
  · rw [ha] at h
    refine (k0_sum fun n => abs_nonneg _).2 ?_
    refine ((FormalMultilinearSeries.ofScalars ℝ c).summable_norm_mul_pow h).congr fun n => ?_
    rw [hn, Real.coe_nnabs, abs_mul, abs_pow]
  · rw [ha] at h
    refine absurd h (not_lt.2 ((FormalMultilinearSeries.ofScalars ℝ c).le_radius_of_tendsto (l := 0) ?_))
    have := (pot hk).abs
    rw [abs_zero] at this
    refine this.congr fun n => ?_
    rw [hn, Real.coe_nnabs, abs_mul, abs_pow]

end Evklid.Lekcije.UNI_ULFKKT_MAT.Vrste
