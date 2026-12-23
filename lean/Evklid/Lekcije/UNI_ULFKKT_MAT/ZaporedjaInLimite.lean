/-
vir: content/lessons/UNI-ULFKKT-MAT/zaporedja-in-limite.md
sha256: 444e0f78a9b579eac2309f2c31e68ad48460f5ce376eb391f949f90025ffbd1a
Model: zaporedje je funkcija ℕ → ℝ. V lekciji indeksi tečejo od 1; pri formulah z deljenjem z n je zato pogoj n ≥ 1
(limita od prvih členov ni odvisna), rekurzivna zaporedja pa so zapisana od 0: aₙ₊₁ iz lekcije je `kor c n`, `kvad c n`,
`odm n` (začetni člen je člen 0). `Gre a L` pomeni limito zaporedja (Mathlibov `Tendsto`), povezava z ε in N je v
`definicija_limite`. Enote (mL, mg, mol/L) so izpuščene; ≈ je dokazan z mejo napake.
Ni v Leanu: definicije besed (zaporedje, omejeno, monotono) kot poimenovanja, skica dokaza Bolzano-Weierstrassovega izreka
z razpolavljanjem (izrek sam je dokazan), definicija stekališča in stekališči −1 in 1 zaporedja (−1)ⁿ (dokazane so vrednosti sodih in
lihih členov in divergenca), decimalni približki √2 kot Cauchyjevo zaporedje brez limite v ℚ, formula za splošni člen
aritmetičnega zaporedja, test monotonosti z razliko ali kvocientom kot splošno pravilo, pH ocetne kisline, risbe (pas, pajkova mreža), uvodne zgodbe, seznam za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.ZaporedjaInLimite

open Filter Topology Set Finset

/-- Zaporedje a ima limito L. -/
abbrev Gre (a : ℕ → ℝ) (L : ℝ) : Prop := Tendsto a atTop (𝓝 L)

/-- Zaporedje je konvergentno. -/
def Konvergira (a : ℕ → ℝ) : Prop := ∃ L, Gre a L

/-! ## Razlaga 1–3 -/

/-- Vsota geometrijskega zaporedja, njena limita za |q| < 1 in 1 + 1/2 + 1/4 + … = 2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#geometrijska-vsota
besedilo: »$S_n = a_1\frac{1 - q^n}{1 - q}$ za $q \neq 1$; ker gre $q^n \to 0$ za $|q| < 1$, gre $S_n \to \frac{a_1}{1 - q}$. Tako je na primer $1 + \frac{1}{2} + \frac{1}{4} + \dots = 2$« -/
theorem geometrijska_vsota : (∀ (a q : ℝ) (n : ℕ), q ≠ 1 →
      ∑ k ∈ range n, a * q ^ k = a * ((1 - q ^ n) / (1 - q))) ∧
    (∀ (a q : ℝ), |q| < 1 → Gre (fun n => q ^ n) 0 ∧ Gre (fun n => ∑ k ∈ range n, a * q ^ k) (a / (1 - q))) ∧
    HasSum (fun k : ℕ => (1 / 2 : ℝ) ^ k) 2 := by
  have h : ∀ (a q : ℝ) (n : ℕ), q ≠ 1 → ∑ k ∈ range n, a * q ^ k = a * ((1 - q ^ n) / (1 - q)) :=
    fun a q n hq => by
      rw [← mul_sum, geom_sum_eq hq, ← neg_sub 1 (q ^ n), ← neg_sub 1 q, neg_div_neg_eq]
  refine ⟨h, fun a q hq => ?_, hasSum_geometric_two⟩
  have h0 := tendsto_pow_atTop_nhds_zero_of_abs_lt_one hq
  have h1 : q ≠ 1 := by rintro rfl; simp at hq
  refine ⟨h0, ?_⟩
  simp only [Gre, h a q _ h1]
  have := ((h0.const_sub 1).div_const (1 - q)).const_mul a
  simpa [div_eq_mul_inv] using this

example := geometrijska_vsota.1 1 2 3 (by norm_num)
example := geometrijska_vsota.2.1 1 (1 / 2) (by norm_num [abs_lt])

/-- Opis supremuma z ε.
pomozno -/
theorem supremum_opis (a : ℕ → ℝ) (s : ℝ) :
    IsLUB (Set.range a) s ↔ (∀ n, a n ≤ s) ∧ ∀ ε > 0, ∃ n, a n > s - ε := by
  constructor
  · intro h
    refine ⟨fun n => h.1 ⟨n, rfl⟩, fun ε hε => ?_⟩
    obtain ⟨_, ⟨n, rfl⟩, hn, _⟩ := h.exists_between (show s - ε < s by linarith)
    exact ⟨n, hn⟩
  · rintro ⟨h, k⟩
    refine ⟨by rintro _ ⟨n, rfl⟩; exact h n, fun b hb => ?_⟩
    by_contra hlt
    obtain ⟨n, hn⟩ := k (s - b) (by linarith [not_le.1 hlt])
    linarith [hb ⟨n, rfl⟩]

/-- Opis supremuma z ε; vsaka neprazna navzgor omejena množica ga ima.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#supremum
besedilo: »$s = \sup a_n$, če je $s$ zgornja meja ($a_n \le s$ za vse $n$) in nobeno manjše število ni zgornja meja: za vsak $\varepsilon > 0$ obstaja $n$ z $a_n > s - \varepsilon$« -/
theorem supremum (a : ℕ → ℝ) (s : ℝ) :
    (IsLUB (Set.range a) s ↔ (∀ n, a n ≤ s) ∧ ∀ ε > 0, ∃ n, a n > s - ε) ∧
    ∀ S : Set ℝ, S.Nonempty → BddAbove S → ∃ s, IsLUB S s :=
  ⟨supremum_opis a s, fun _ => Real.exists_isLUB⟩

example := (supremum (fun _ => 1) 1).2 {0} (Set.singleton_nonempty 0) bddAbove_singleton

/-- Definicija limite z ε in N.
izpolnljivo: ročno – ekvivalenca brez predpostavk o zaporedju; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#definicija-limite
besedilo: »Število $L$ je **limita** zaporedja $(a_n)$, če za vsak $\varepsilon > 0$ obstaja $N \in \mathbb{N}$, da je« -/
theorem definicija_limite (a : ℕ → ℝ) (L : ℝ) :
    Gre a L ↔ ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, |a n - L| < ε := Metric.tendsto_atTop

/-- Zunaj vsake ε-okolice limite je le končno mnogo členov (in obratno).
izpolnljivo: ročno – ekvivalenca brez predpostavk o zaporedju; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koncno-zunaj
besedilo: »Interval $(L - \varepsilon, L + \varepsilon)$ je **$\varepsilon$-okolica** limite: zunaj nje je le končno mnogo členov« -/
theorem koncno_zunaj (a : ℕ → ℝ) (L : ℝ) :
    Gre a L ↔ ∀ ε > 0, {n | a n ∉ Set.Ioo (L - ε) (L + ε)}.Finite := by
  rw [show Gre a L ↔ Tendsto a atTop (𝓝 L) from Iff.rfl, Metric.tendsto_nhds]
  refine forall₂_congr fun ε _ => ?_
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  simp only [Real.dist_eq, abs_lt, Set.mem_Ioo, sub_lt_iff_lt_add', neg_lt_sub_iff_lt_add]

/-- Zaporedje, ki gre čez vse meje, ni konvergentno.
pomozno -/
theorem ne_konvergira {a : ℕ → ℝ} (h : Tendsto a atTop atTop) : ¬ Konvergira a := fun ⟨_, hL⟩ =>
  not_tendsto_nhds_of_tendsto_atTop h _ hL

/-- (−1)ⁿ ne konvergira.
pomozno -/
theorem alt_ne : ¬ Konvergira fun n => (-1 : ℝ) ^ n := by
  rintro ⟨L, h⟩
  have h1 : Gre (fun n => (-1 : ℝ) ^ (2 * n)) L :=
    h.comp (tendsto_id.const_mul_atTop' (by norm_num : 0 < 2))
  have h2 : Gre (fun n => (-1 : ℝ) ^ (n + 1)) L := h.comp (tendsto_add_atTop_nat 1)
  have h3 : Gre (fun n => (-1 : ℝ) ^ (n + 1)) (-L) := by
    simpa [pow_succ] using h.neg
  have e1 := tendsto_nhds_unique h1 (by simp : Gre (fun n => (-1 : ℝ) ^ (2 * n)) 1)
  have e2 := tendsto_nhds_unique h2 h3
  linarith

/-- aₙ = n gre čez vse meje in ne konvergira; (−1)ⁿ ima vrednosti −1 in 1 in ne konvergira.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#divergenca
besedilo: »Primeri divergence: $a_n = n$ gre čez vse meje (pišemo $a_n \to \infty$, a to ni konvergenca), $a_n = (-1)^n$ skače med $-1$ in $1$.« -/
theorem divergenca : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop ∧ ¬ Konvergira (fun n => (n : ℝ)) ∧
    (∀ n : ℕ, (-1 : ℝ) ^ (2 * n) = 1 ∧ (-1 : ℝ) ^ (2 * n + 1) = -1) ∧ ¬ Konvergira fun n => (-1 : ℝ) ^ n :=
  ⟨tendsto_natCast_atTop_atTop, ne_konvergira tendsto_natCast_atTop_atTop, fun n => by simp [pow_succ], alt_ne⟩

/-- |(−1)ⁿ/n − 0| = 1/n < ε za n > 1/ε, zato gre (−1)ⁿ/n proti 0; (−1)ⁿ divergira.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#alternirajoce-proti-nic
besedilo: »Konvergira k $0$. Členi skačejo z ene strani ničle na drugo, a je $|a_n - 0| = \frac{1}{n} < \varepsilon$ za vse $n > \frac{1}{\varepsilon}$« -/
theorem alternirajoce : (∀ n : ℕ, |(-1 : ℝ) ^ n / n - 0| = 1 / n) ∧
    (∀ ε > (0 : ℝ), ∀ n : ℕ, (n : ℝ) > 1 / ε → 1 / (n : ℝ) < ε) ∧
    Gre (fun n => (-1 : ℝ) ^ n / n) 0 ∧ ¬ Konvergira fun n => (-1 : ℝ) ^ n := by
  have h : ∀ n : ℕ, |(-1 : ℝ) ^ n / n - 0| = 1 / n := fun n => by simp [abs_div]
  have k : ∀ ε > (0 : ℝ), ∀ n : ℕ, (n : ℝ) > 1 / ε → 1 / (n : ℝ) < ε := fun ε hε n hn =>
    (one_div_lt hε (lt_trans (by positivity) hn)).1 hn
  refine ⟨h, k, (definicija_limite _ _).2 fun ε hε => ?_, alt_ne⟩
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  exact ⟨N, fun n hn => by rw [h]; exact k ε hε n (lt_of_lt_of_le hN (by exact_mod_cast hn))⟩

example := alternirajoce.2.1 1 one_pos 2 (by norm_num)

/-- Limita je ena sama.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#enolicnost
besedilo: »Konvergentno zaporedje ima natanko eno limito« -/
theorem enolicnost {a : ℕ → ℝ} (h : Konvergira a) : ∃! L, Gre a L := by
  obtain ⟨L, hL⟩ := h
  exact ⟨L, hL, fun K hK => tendsto_nhds_unique hK hL⟩

example := enolicnost (a := fun n => 1 / (n : ℝ)) ⟨0, tendsto_one_div_atTop_nhds_zero_nat⟩

/-- Sprememba končno mnogo členov limite ne spremeni.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koncno-mnogo-clenov
besedilo: »Sprememba končno mnogo členov limite ne spremeni« -/
theorem koncno_mnogo {a b : ℕ → ℝ} (L : ℝ) (h : {n | a n ≠ b n}.Finite) : Gre a L ↔ Gre b L := by
  refine tendsto_congr' ?_
  rw [← Nat.cofinite_eq_atTop]
  exact h

example := koncno_mnogo (a := fun n : ℕ => 1 / (n : ℝ)) (b := Function.update (fun n : ℕ => 1 / (n : ℝ)) 0 5) 0
  ((finite_singleton 0).subset fun n h => by
    by_contra k
    have k : n ≠ 0 := k
    exact h (by rw [Function.update_of_ne k]))

/-! ## Razlaga 4–5 -/

/-- Limite vsote, razlike, produkta in kvocienta.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#pravila
besedilo: »$$a_n \pm b_n \to A \pm B, \quad a_n b_n \to AB, \quad \frac{a_n}{b_n} \to \frac{A}{B} \ \text{če je } B \neq 0.$$« -/
theorem pravila {a b : ℕ → ℝ} {A B : ℝ} (ha : Gre a A) (hb : Gre b B) :
    Gre (fun n => a n + b n) (A + B) ∧ Gre (fun n => a n - b n) (A - B) ∧
    Gre (fun n => a n * b n) (A * B) ∧ (B ≠ 0 → Gre (fun n => a n / b n) (A / B)) :=
  ⟨ha.add hb, ha.sub hb, ha.mul hb, fun h => ha.div hb h⟩

example := (pravila (a := fun _ => 1) (b := fun _ => 1) tendsto_const_nhds tendsto_const_nhds).2.2.2 one_ne_zero

/-- Dokaz pravila za vsoto z max{N₁, N₂}.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#dokaz-vsote
besedilo: »Za $\varepsilon > 0$ izberemo $N_1$ z $|a_n - A| < \frac{\varepsilon}{2}$ za $n \ge N_1$ in $N_2$ z $|b_n - B| < \frac{\varepsilon}{2}$ za $n \ge N_2$. Za $n \ge \max\{N_1, N_2\}$ je $|(a_n + b_n) - (A + B)| \le |a_n - A| + |b_n - B| < \varepsilon$.« -/
theorem dokaz_vsote {a b : ℕ → ℝ} {A B ε : ℝ} (ha : Gre a A) (hb : Gre b B) (hε : 0 < ε) :
    ∃ N₁ N₂ : ℕ, (∀ n ≥ N₁, |a n - A| < ε / 2) ∧ (∀ n ≥ N₂, |b n - B| < ε / 2) ∧
      ∀ n ≥ max N₁ N₂, |(a n + b n) - (A + B)| ≤ |a n - A| + |b n - B| ∧ |a n - A| + |b n - B| < ε := by
  obtain ⟨N, hN⟩ := (definicija_limite _ _).1 ha (ε / 2) (by positivity)
  obtain ⟨M, hM⟩ := (definicija_limite _ _).1 hb (ε / 2) (by positivity)
  refine ⟨N, M, hN, hM, fun n hn => ⟨?_, ?_⟩⟩
  · rw [show (a n + b n) - (A + B) = (a n - A) + (b n - B) by ring]; exact abs_add_le _ _
  · linarith [hN n (le_trans (le_max_left _ _) hn), hM n (le_trans (le_max_right _ _) hn)]

example := dokaz_vsote (a := fun _ => 1) (b := fun _ => 1) (ε := 1) tendsto_const_nhds tendsto_const_nhds one_pos

/-- 1/nᵏ → 0 za k > 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#potence-proti-nic
besedilo: »gre $\frac{1}{n^k} \to 0$ za $k > 0$.« -/
theorem potence_nic {k : ℝ} (hk : 0 < k) : Gre (fun n => 1 / (n : ℝ) ^ k) 0 := by
  refine ((tendsto_rpow_neg_atTop hk).comp tendsto_natCast_atTop_atTop).congr fun n => ?_
  simp [Real.rpow_neg]

example := potence_nic (k := 2) (by norm_num)

/-- −1/n ≤ sin n/n ≤ 1/n in obe meji gresta proti 0.
pomozno -/
theorem sin_med : (∀ n ≥ 0, -1 / ((n : ℕ) : ℝ) ≤ Real.sin n / n ∧ Real.sin n / n ≤ 1 / (n : ℝ)) ∧
    Gre (fun n => -1 / (n : ℝ)) 0 ∧ Gre (fun n => 1 / (n : ℝ)) 0 :=
  ⟨fun n _ => ⟨div_le_div_of_nonneg_right (Real.neg_one_le_sin n) n.cast_nonneg,
    div_le_div_of_nonneg_right (Real.sin_le_one n) n.cast_nonneg⟩, tendsto_const_div_atTop_nhds_zero_nat _,
    tendsto_const_div_atTop_nhds_zero_nat _⟩

/-- Izrek o sendviču.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#sendvic
besedilo: »Naj velja $b_n \le a_n \le c_n$ za vse $n \ge n_0$ in $\lim b_n = \lim c_n = L$. Potem je $(a_n)$ konvergentno in $\lim a_n = L$.« -/
theorem sendvic {a b c : ℕ → ℝ} {L : ℝ} {n₀ : ℕ} (h : ∀ n ≥ n₀, b n ≤ a n ∧ a n ≤ c n)
    (hb : Gre b L) (hc : Gre c L) : Konvergira a ∧ Gre a L := by
  have : Gre a L := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hb hc ?_ ?_
    · filter_upwards [eventually_ge_atTop n₀] with n hn using (h n hn).1
    · filter_upwards [eventually_ge_atTop n₀] with n hn using (h n hn).2
  exact ⟨⟨L, this⟩, this⟩

example := sendvic sin_med.1 sin_med.2.1 sin_med.2.2

/-- qⁿ → 0 za |q| < 1, qⁿ → ∞ za q > 1, za q ≤ −1 divergira.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#limita-potence
besedilo: »$q^n \to 0$ za $|q| < 1$; $q^n \to \infty$ za $q > 1$; za $q \le -1$ divergira,« -/
theorem limita_potence (q : ℝ) : (|q| < 1 → Gre (fun n => q ^ n) 0) ∧
    (1 < q → Tendsto (fun n => q ^ n) atTop atTop) ∧ (q ≤ -1 → ¬ Konvergira fun n => q ^ n) := by
  refine ⟨tendsto_pow_atTop_nhds_zero_of_abs_lt_one, tendsto_pow_atTop_atTop_of_one_lt, fun hq => ?_⟩
  rintro ⟨L, h⟩
  have h2 : Gre (fun n => q ^ (n + 1) - q ^ n) (L - L) := (h.comp (tendsto_add_atTop_nat 1)).sub h
  obtain ⟨N, hN⟩ := (definicija_limite _ _).1 h2 1 one_pos
  have h3 := hN N le_rfl
  rw [sub_self, sub_zero, show q ^ (N + 1) - q ^ N = q ^ N * (q - 1) by ring, abs_mul, abs_pow] at h3
  have a1 : 1 ≤ |q| := by rw [abs_of_neg (by linarith)]; linarith
  have a2 : 2 ≤ |q - 1| := by rw [abs_of_neg (by linarith)]; linarith
  nlinarith [one_le_pow₀ (n := N) a1]

example := (limita_potence (1 / 2)).1 (by norm_num [abs_lt])
example := (limita_potence 2).2.1 (by norm_num)
example := (limita_potence (-1)).2.2 le_rfl

/-- n-ti koren iz a > 0 in n-ti koren iz n gresta proti 1.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#limita-korena
besedilo: »$\sqrt[n]{a} \to 1$ za $a > 0$ in $\sqrt[n]{n} \to 1$,« -/
theorem limita_korena : (∀ a : ℝ, 0 < a → Gre (fun n => a ^ ((1 : ℝ) / n)) 1) ∧
    Gre (fun n => (n : ℝ) ^ ((1 : ℝ) / n)) 1 := by
  refine ⟨fun a ha => ?_, tendsto_rpow_div.comp tendsto_natCast_atTop_atTop⟩
  have := (Real.continuousAt_const_rpow (b := 0) ha.ne').tendsto.comp
    (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ))
  simpa [Function.comp_def] using this

example := limita_korena.1 2 (by norm_num)

/-- nᵏ/aⁿ → 0 za a > 1 in vsak realni k.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#potenca-in-eksponentna
besedilo: »$\frac{n^k}{a^n} \to 0$ za $a > 1$ (eksponentna funkcija raste hitreje od vsake potence),« -/
theorem potenca_eksponentna (k : ℝ) {a : ℝ} (ha : 1 < a) : Gre (fun n => (n : ℝ) ^ k / a ^ n) 0 := by
  have h := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero k (Real.log a) (Real.log_pos ha)).comp tendsto_natCast_atTop_atTop
  refine h.congr fun n => ?_
  simp only [Function.comp]
  rw [div_eq_mul_inv, neg_mul, Real.exp_neg, mul_comm (Real.log a), Real.exp_nat_mul, Real.exp_log (by linarith)]

example := potenca_eksponentna 3 (a := 2) (by norm_num)
example := potenca_eksponentna (1 / 2) (a := 2) (by norm_num)

/-- aⁿ/n! → 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#eksponentna-in-fakulteta
besedilo: »$\frac{a^n}{n!} \to 0$ (fakulteta raste hitreje od eksponentne).« -/
theorem eksponentna_fakulteta (a : ℝ) : Gre (fun n => a ^ n / (n.factorial : ℝ)) 0 :=
  FloorSemiring.tendsto_pow_div_factorial_atTop a

/-- Bernoullijeva neenakost in ocena |q|ⁿ < 1/(nh), kjer je 1/|q| = 1 + h.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#dokaz-potence
besedilo: »Pišemo $\frac{1}{|q|} = 1 + h$ s $h > 0$. Po Bernoullijevi neenakosti, $(1 + h)^n \ge 1 + nh$ za $h > -1$ (dokaz z indukcijo), je $(1 + h)^n > nh$, zato $0 < |q^n - 0| = |q|^n < \frac{1}{nh}$, in po sendviču $q^n \to 0$. $\square$« -/
theorem dokaz_potence : (∀ (h : ℝ) (n : ℕ), -1 < h → (1 + h) ^ n ≥ 1 + n * h) ∧
    ∀ (q h : ℝ), 0 < |q| → |q| < 1 → 1 / |q| = 1 + h → 0 < h ∧
      (∀ n : ℕ, 1 ≤ n → (1 + h) ^ n > n * h ∧ 0 < |q ^ n - 0| ∧ |q ^ n - 0| = |q| ^ n ∧
        |q| ^ n < 1 / (n * h)) ∧ Gre (fun n => q ^ n) 0 := by
  have B : ∀ (h : ℝ) (n : ℕ), -1 < h → (1 + h) ^ n ≥ 1 + n * h := fun h n hh =>
    one_add_mul_le_pow (by linarith) n
  refine ⟨B, fun q h h0 h1 he => ?_⟩
  have hh : 0 < h := by
    have := (one_lt_div h0).2 h1
    linarith
  refine ⟨hh, fun n hn => ?_, tendsto_pow_atTop_nhds_zero_of_abs_lt_one h1⟩
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have b : (1 + h) ^ n > n * h := by linarith [B h n (by linarith)]
  refine ⟨b, by rw [sub_zero, abs_pow]; positivity, by rw [sub_zero, abs_pow], ?_⟩
  have e : |q| ^ n = 1 / (1 + h) ^ n := by rw [← he]; simp
  rw [e]
  exact one_div_lt_one_div_of_lt (by positivity) b

example := dokaz_potence.1 1 3 (by norm_num)
example := dokaz_potence.2 (1 / 2) 1 (by norm_num) (by norm_num [abs_lt]) (by norm_num [abs_of_pos])

/-- Konvergentno zaporedje je omejeno.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#konvergentno-je-omejeno
besedilo: »Vsako konvergentno zaporedje je omejeno« -/
theorem konvergentno_omejeno {a : ℕ → ℝ} (h : Konvergira a) : ∃ M, ∀ n, |a n| ≤ M := by
  obtain ⟨L, h⟩ := h
  obtain ⟨M, hM⟩ := h.abs.bddAbove_range
  exact ⟨M, fun n => hM ⟨n, rfl⟩⟩

example := konvergentno_omejeno (a := fun n => 1 / (n : ℝ)) ⟨0, tendsto_one_div_atTop_nhds_zero_nat⟩

/-- (−1)ⁿ je omejeno in ne konvergira.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#obrat-ne-velja
besedilo: »Obratno ne velja: $(-1)^n$ je omejeno, a ne konvergira.« -/
theorem obrat_ne_velja : (∃ M : ℝ, ∀ n : ℕ, |(-1 : ℝ) ^ n| ≤ M) ∧ ¬ Konvergira fun n => (-1 : ℝ) ^ n :=
  ⟨⟨1, fun n => by simp⟩, alt_ne⟩

/-! ## Razlaga 6–9 -/

/-- Naraščajoče navzgor omejeno zaporedje gre proti sup, padajoče navzdol omejeno proti inf.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#monotono-in-omejeno
besedilo: »Naj bo $(a_n)$ naraščajoče in navzgor omejeno. Potem je konvergentno in $\lim a_n = \sup a_n$. Enako je padajoče in navzdol omejeno zaporedje konvergentno z limito $\inf a_n$.« -/
theorem monotono_omejeno (a : ℕ → ℝ) :
    (Monotone a → BddAbove (Set.range a) → Konvergira a ∧ Gre a (sSup (Set.range a))) ∧
    (Antitone a → BddBelow (Set.range a) → Konvergira a ∧ Gre a (sInf (Set.range a))) := by
  refine ⟨fun h k => ?_, fun h k => ?_⟩
  · exact ⟨⟨_, tendsto_atTop_ciSup h k⟩, tendsto_atTop_ciSup h k⟩
  · exact ⟨⟨_, tendsto_atTop_ciInf h k⟩, tendsto_atTop_ciInf h k⟩

example := (monotono_omejeno fun _ => 1).1 monotone_const (by simp)
example := (monotono_omejeno fun _ => 1).2 antitone_const (by simp)

/-- Za naraščajoče navzgor omejeno zaporedje: s = sup obstaja in od nekega N je s − ε < a_N ≤ aₙ ≤ s.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#dokaz-monotono
besedilo: »Množica členov je neprazna in navzgor omejena, zato $s = \sup a_n$ obstaja po aksiomu o supremumu. Naj bo $\varepsilon > 0$. Ker $s - \varepsilon$ ni zgornja meja, obstaja $N$ z $a_N > s - \varepsilon$. Za $n \ge N$ je zaradi naraščanja $s - \varepsilon < a_N \le a_n \le s$, torej $|a_n - s| < \varepsilon$. $\square$« -/
theorem dokaz_monotono {a : ℕ → ℝ} (h : Monotone a) (k : BddAbove (Set.range a)) :
    ∃ s, IsLUB (Set.range a) s ∧ ∀ ε > 0, ∃ N, a N > s - ε ∧
      ∀ n ≥ N, s - ε < a N ∧ a N ≤ a n ∧ a n ≤ s ∧ |a n - s| < ε := by
  have hs := isLUB_csSup (Set.range_nonempty a) k
  refine ⟨_, hs, fun ε hε => ?_⟩
  obtain ⟨h1, h2⟩ := (supremum a _).1.1 hs
  obtain ⟨N, hN⟩ := h2 ε hε
  refine ⟨N, hN, fun n hn => ⟨hN, h hn, h1 n, abs_lt.2 ⟨?_, ?_⟩⟩⟩
  · linarith [h hn]
  · linarith [h1 n]

example := dokaz_monotono (a := fun _ => 1) monotone_const (by simp)

/-- Splošni člen zaporedja (1 + x/n)ⁿ. -/
noncomputable def ex (x : ℝ) (n : ℕ) : ℝ := (1 + x / n) ^ n

/-- Za x > 0 zaporedje (1 + x/n)ⁿ od n = 1 naprej strogo narašča (Bernoullijeva neenakost).
pomozno -/
theorem ex_narasca {x : ℝ} (hx : 0 < x) {n : ℕ} (hn : 1 ≤ n) : ex x n < ex x (n + 1) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hp : (1 : ℝ) < ((n : ℝ) + 1) / n := by rw [one_lt_div hn']; linarith
  have hs : 0 < x / ((n : ℝ) + 1) := by positivity
  have b := one_add_mul_self_lt_rpow_one_add (s := x / ((n : ℝ) + 1)) (by linarith) hs.ne' hp
  have e1 : 1 + ((n : ℝ) + 1) / n * (x / ((n : ℝ) + 1)) = 1 + x / n := by field_simp
  rw [e1] at b
  have c := pow_lt_pow_left₀ b (by positivity) (by omega : n ≠ 0)
  rw [← Real.rpow_natCast ((1 + x / ((n : ℝ) + 1)) ^ _), ← Real.rpow_mul (by positivity),
    div_mul_cancel₀ _ hn'.ne'] at c
  unfold ex
  push_cast
  calc _ < _ := c
    _ = _ := by rw [← Real.rpow_natCast]; push_cast; rfl

/-- (1 + x/n)ⁿ → eˣ.
pomozno -/
theorem ex_limita (x : ℝ) : Gre (ex x) (Real.exp x) := Real.tendsto_one_add_div_pow_exp x

/-- (1 + 1/n)ⁿ ≤ e < 3.
pomozno -/
theorem ex_meja (n : ℕ) : ex 1 n < 3 := by
  have h : ex 1 n ≤ Real.exp 1 := by
    unfold ex
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · have : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
      calc (1 + 1 / (n : ℝ)) ^ n ≤ Real.exp (1 / n) ^ n :=
            pow_le_pow_left₀ (by positivity) (by linarith [Real.add_one_le_exp (1 / (n : ℝ))]) n
        _ = Real.exp 1 := by rw [← Real.exp_nat_mul]; congr 1; field_simp
  linarith [Real.exp_one_lt_d9]

/-- eₙ = (1 + 1/n)ⁿ narašča, je omejeno s 3 in konvergira.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#stevilo-e
besedilo: »Zaporedje $e_n = \left(1 + \frac{1}{n}\right)^n$ je naraščajoče in navzgor omejeno s $3$, zato konvergira« -/
theorem stevilo_e : (∀ n : ℕ, 1 ≤ n → ex 1 n < ex 1 (n + 1)) ∧ (∀ n, ex 1 n < 3) ∧ Konvergira (ex 1) :=
  ⟨fun _ hn => ex_narasca one_pos hn, ex_meja, _, ex_limita 1⟩

example := stevilo_e.1 1 le_rfl

/-- e je limita (1 + 1/n)ⁿ in e ≈ 2,71828.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#e-priblizek
besedilo: »$$e = \lim_{n \to \infty}\left(1 + \frac{1}{n}\right)^n \approx 2{,}718\,28.$$« -/
theorem e_priblizek : Gre (fun n => (1 + 1 / (n : ℝ)) ^ n) (Real.exp 1) ∧ |Real.exp 1 - 2.71828| < 0.000005 := by
  refine ⟨ex_limita 1, ?_⟩
  rw [abs_lt]; constructor <;> linarith [Real.exp_one_gt_d9, Real.exp_one_lt_d9]

/-- Binomski koeficient, deljen z nᵏ, kot produkt.
pomozno -/
theorem binom_produkt {n : ℕ} (hn : 1 ≤ n) : ∀ k ≤ n, (n.choose k : ℝ) * (1 / (n : ℝ) ^ k) =
    1 / (k.factorial : ℝ) * ∏ j ∈ range k, (1 - (j : ℝ) / n) := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    intro hk
    have h := ih (by omega)
    have c : (n.choose (k + 1) : ℝ) * (k + 1) = n.choose k * (n - k) := by
      have := Nat.choose_succ_right_eq n k
      have h2 : ((n - k : ℕ) : ℝ) = n - k := Nat.cast_sub (by omega)
      rw [← h2]; exact_mod_cast this
    have hk1 : (k : ℝ) + 1 ≠ 0 := by positivity
    have c' : (n.choose (k + 1) : ℝ) = n.choose k * (n - k) / (k + 1) := by
      rw [eq_div_iff hk1, c]
    rw [prod_range_succ, Nat.factorial_succ, c']
    push_cast
    calc (n.choose k : ℝ) * (n - k) / (k + 1) * (1 / (n : ℝ) ^ (k + 1))
        = ((n.choose k : ℝ) * (1 / (n : ℝ) ^ k)) * ((1 - (k : ℝ) / n) / (k + 1)) := by
          field_simp; ring
      _ = _ := by rw [h]; field_simp

/-- eₙ po binomskem izreku, s produktom faktorjev 1 − j/n (faktor j = 0 je 1) in ocena z vsoto 1/k!.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#e-binomska-vrsta
besedilo: »$$e_n = \sum_{k=0}^{n} \binom{n}{k}\frac{1}{n^k} = \sum_{k=0}^{n} \frac{1}{k!}\left(1 - \frac{1}{n}\right)\left(1 - \frac{2}{n}\right)\cdots\left(1 - \frac{k-1}{n}\right) \le \sum_{k=0}^{n} \frac{1}{k!}.$$« -/
theorem e_binomska {n : ℕ} (hn : 1 ≤ n) :
    ex 1 n = ∑ k ∈ range (n + 1), (n.choose k : ℝ) * (1 / (n : ℝ) ^ k) ∧
    ∑ k ∈ range (n + 1), (n.choose k : ℝ) * (1 / (n : ℝ) ^ k) =
      ∑ k ∈ range (n + 1), 1 / (k.factorial : ℝ) * ∏ j ∈ range k, (1 - (j : ℝ) / n) ∧
    ∑ k ∈ range (n + 1), 1 / (k.factorial : ℝ) * ∏ j ∈ range k, (1 - (j : ℝ) / n) ≤
      ∑ k ∈ range (n + 1), 1 / (k.factorial : ℝ) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨?_, sum_congr rfl fun k hk => binom_produkt hn k (by simpa [Nat.lt_succ_iff] using hk),
    sum_le_sum fun k hk => ?_⟩
  · unfold ex
    rw [add_comm, add_pow]
    refine sum_congr rfl fun k _ => ?_
    rw [one_pow, div_pow, one_pow]; ring
  · have hk' : k ≤ n := by simpa [Nat.lt_succ_iff] using hk
    refine mul_le_of_le_one_right (by positivity) (prod_le_one₀ (fun j hj => ?_) fun j _ => ?_)
    · have : (j : ℝ) ≤ n := by exact_mod_cast (by have := Finset.mem_range.1 hj; omega : j ≤ n)
      rw [sub_nonneg, div_le_one hn']; exact this
    · have : 0 ≤ (j : ℝ) / n := by positivity
      linarith

example := e_binomska (n := 3) (by norm_num)

/-- Faktor 1 − j/n (j ≥ 1) je pri večjem n večji.
pomozno -/
theorem faktor (n j : ℕ) (hn : 1 ≤ n) (hj : 1 ≤ j) : 1 - (j : ℝ) / n < 1 - (j : ℝ) / (n + 1) := by
  have : (0 : ℝ) < j := by exact_mod_cast hj
  have : (0 : ℝ) < n := by exact_mod_cast hn
  gcongr
  linarith

/-- k! ≥ 2ᵏ⁻¹, vsota 1/k! je največ 1 + (1 + 1/2 + 1/4 + …) < 3; faktor 1 − j/n z n raste, členi vsote (0 ≤ k ≤ n) so pozitivni; eₙ₊₁ > eₙ.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#e-omejenost
besedilo: »Ker je $k! \ge 2^{k-1}$, je to največ $1 + 1 + \frac{1}{2} + \frac{1}{4} + \dots < 3$. Pri večjem $n$ je vsak faktor $1 - \frac{j}{n}$ večji in pozitivnih členov vsote je več, zato je $e_{n+1} > e_n$. $\square$« -/
theorem e_omejenost : (∀ k : ℕ, 1 ≤ k → k.factorial ≥ 2 ^ (k - 1)) ∧
    (∀ n : ℕ, ∑ k ∈ range (n + 1), 1 / (k.factorial : ℝ) ≤ 1 + ∑ k ∈ range n, (1 / 2 : ℝ) ^ k ∧
      1 + ∑ k ∈ range n, (1 / 2 : ℝ) ^ k < 3) ∧
    (∀ n j : ℕ, 1 ≤ n → 1 ≤ j → 1 - (j : ℝ) / n < 1 - (j : ℝ) / (n + 1)) ∧
    (∀ n k : ℕ, k ≤ n → 0 < 1 / (k.factorial : ℝ) * ∏ j ∈ range k, (1 - (j : ℝ) / n)) ∧
    ∀ n : ℕ, 1 ≤ n → ex 1 (n + 1) > ex 1 n := by
  have h : ∀ k : ℕ, 2 ^ k ≤ (k + 1).factorial := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [Nat.factorial_succ, pow_succ]; nlinarith
  refine ⟨fun k hk => ?_, fun n => ⟨?_, ?_⟩, faktor, fun n k hk => ?_, fun n hn => ex_narasca one_pos hn⟩
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk
    exact h m
  · rw [sum_range_succ', add_comm]
    simp only [Nat.factorial_zero, Nat.cast_one, div_one]
    gcongr with k _
    rw [div_pow, one_pow]
    exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast h k)
  · rw [geom_sum_eq (by norm_num), show ((1 / 2 : ℝ) ^ n - 1) / (1 / 2 - 1) = 2 - 2 * (1 / 2) ^ n by ring]
    have : (0 : ℝ) < (1 / 2) ^ n := by positivity
    linarith
  · refine mul_pos (by positivity) (prod_pos fun j hj => ?_)
    have hj : j < n := (Finset.mem_range.1 hj).trans_le hk
    have hn : (0 : ℝ) < n := by exact_mod_cast (Nat.zero_le j).trans_lt hj
    rw [sub_pos, div_lt_one hn]; exact_mod_cast hj

example := e_omejenost.1 3 (by norm_num)
example := e_omejenost.2.2.1 3 1 (by norm_num) le_rfl
example := e_omejenost.2.2.2.1 3 2 (by norm_num)
example := e_omejenost.2.2.2.2 3 (by norm_num)

/-- (1 + x/n)ⁿ → eˣ za vsak realni x.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#e-na-x
besedilo: »$\lim_{n \to \infty}\left(1 + \frac{x}{n}\right)^n = e^x$ za vsak realni $x$« -/
theorem e_na_x (x : ℝ) : Gre (fun n => (1 + x / (n : ℝ)) ^ n) (Real.exp x) := ex_limita x

/-- e⁻¹ na štiri decimalke.
pomozno -/
theorem e_inv : 0.3678 < Real.exp (-1) ∧ Real.exp (-1) < 0.3679 := by
  rw [Real.exp_neg]
  constructor
  · rw [lt_inv_comm₀ (by norm_num) (Real.exp_pos 1)]; linarith [Real.exp_one_lt_d9]
  · rw [inv_lt_comm₀ (Real.exp_pos 1) (by norm_num)]
    refine lt_trans ?_ Real.exp_one_gt_d9; norm_num

/-- (1 − 1/n)ⁿ → e⁻¹ ≈ 0,368; 0,99¹⁰⁰ ≈ 0,366.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#spremenljiva-osnova
besedilo: »Ne, gre proti $e^{-1} \approx 0{,}368$ (zgornja formula pri $x = -1$); pri $n = 100$ je $0{,}99^{100} \approx 0{,}366$« -/
theorem spremenljiva_osnova : Gre (fun n => (1 - 1 / (n : ℝ)) ^ n) (Real.exp (-1)) ∧
    |Real.exp (-1) - 0.368| < 0.0005 ∧ (1 - 1 / 100 : ℝ) = 0.99 ∧ |(0.99 : ℝ) ^ 100 - 0.366| < 0.0005 := by
  refine ⟨(ex_limita (-1)).congr fun n => by unfold ex; ring, ?_, by norm_num, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith [e_inv.1, e_inv.2]

/-- Podzaporedje konvergentnega zaporedja ima isto limito, ker je n_k ≥ k.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#podzaporedje
besedilo: »Če je $a_n \to L$, gre proti $L$ tudi vsako podzaporedje. *Dokaz.* Naj bo $\varepsilon > 0$ in $N$ kot v definiciji limite. Ker indeksi strogo naraščajo, je $n_k \ge k$, zato za $k \ge N$ velja $n_k \ge N$ in zato $|a_{n_k} - L| < \varepsilon$.« -/
theorem podzaporedje {a : ℕ → ℝ} {L : ℝ} (h : Gre a L) {φ : ℕ → ℕ} (hφ : StrictMono φ) :
    (∀ k, φ k ≥ k) ∧ Gre (fun k => a (φ k)) L :=
  ⟨fun _ => hφ.le_apply, h.comp hφ.tendsto_atTop⟩

example := podzaporedje (a := fun n => 1 / (n : ℝ)) (L := 0) tendsto_one_div_atTop_nhds_zero_nat (φ := fun k => 2 * k)
  (fun _ _ h => by dsimp only; omega)

/-- Bolzano-Weierstrassov izrek.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#bolzano-weierstrass
besedilo: »vsako omejeno zaporedje realnih števil ima vsaj eno konvergentno podzaporedje.« -/
theorem bolzano_weierstrass {a : ℕ → ℝ} {M : ℝ} (h : ∀ n, |a n| ≤ M) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Konvergira fun k => a (φ k) := by
  obtain ⟨L, _, φ, hφ, k⟩ := isCompact_Icc.tendsto_subseq (x := a) (s := Set.Icc (-M) M)
    (fun n => abs_le.1 (h n))
  exact ⟨φ, hφ, L, k⟩

example := bolzano_weierstrass (a := fun n => (-1) ^ n) (M := 1) (by simp)

/-- Definicija Cauchyjevega zaporedja se ujema z Mathlibovo.
izpolnljivo: ročno – ekvivalenca brez predpostavk o zaporedju; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#cauchy-definicija
besedilo: »$$|a_m - a_n| < \varepsilon \quad \text{za vse } m, n \ge N.$$« -/
theorem cauchy_definicija (a : ℕ → ℝ) :
    CauchySeq a ↔ ∀ ε > 0, ∃ N, ∀ m ≥ N, ∀ n ≥ N, |a m - a n| < ε := Metric.cauchySeq_iff

/-- Konvergentno ⇔ Cauchyjevo.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#cauchyjev-kriterij
besedilo: »Zaporedje realnih števil je konvergentno natanko tedaj, ko je Cauchyjevo« -/
theorem cauchyjev_kriterij (a : ℕ → ℝ) : Konvergira a ↔ CauchySeq a :=
  ⟨fun ⟨_, h⟩ => h.cauchySeq, fun h => cauchySeq_tendsto_of_complete h⟩

/-! ## Primer 1 -/

/-- Preoblikovan racionalni člen, deljen z n².
pomozno -/
theorem clen1 {n : ℕ} (hn : 1 ≤ n) : (3 * (n : ℝ) ^ 2 - n + 2) / (5 * (n : ℝ) ^ 2 + 4) =
    (3 - 1 / (n : ℝ) + 2 / (n : ℝ) ^ 2) / (5 + 4 / (n : ℝ) ^ 2) := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  field_simp

/-- 1/n → 0 in c/n² → 0.
pomozno -/
theorem nic2 (c : ℝ) : Gre (fun n => c / (n : ℝ)) 0 ∧ Gre (fun n => c / (n : ℝ) ^ 2) 0 := by
  constructor
  · exact tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  · exact tendsto_const_nhds.div_atTop
      ((tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop)

/-- Deljenje števca in imenovalca z n².
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer1-delimo
besedilo: »Delimo z $n^2$: $a_n = \dfrac{3 - \frac{1}{n} + \frac{2}{n^2}}{5 + \frac{4}{n^2}}$.« -/
theorem primer1_delimo {n : ℕ} (hn : 1 ≤ n) : (3 * (n : ℝ) ^ 2 - n + 2) / (5 * (n : ℝ) ^ 2 + 4) =
    (3 - 1 / (n : ℝ) + 2 / (n : ℝ) ^ 2) / (5 + 4 / (n : ℝ) ^ 2) := clen1 hn

example := primer1_delimo (n := 1) le_rfl

/-- Limita po pravilih je 3/5.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer1-limita
besedilo: »Po pravilih za limite: $a_n \to \dfrac{3 - 0 + 0}{5 + 0} = \dfrac{3}{5}$.« -/
theorem primer1_limita : Gre (fun n => (3 * (n : ℝ) ^ 2 - n + 2) / (5 * (n : ℝ) ^ 2 + 4)) ((3 - 0 + 0) / (5 + 0)) ∧
    ((3 : ℝ) - 0 + 0) / (5 + 0) = 3 / 5 := by
  refine ⟨?_, by norm_num⟩
  have := (((nic2 1).1.const_sub 3).add (nic2 2).2).div ((nic2 4).2.const_add 5) (by norm_num)
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  exact (clen1 hn).symm

/-- Vrednost pri n = 10⁶.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer1-preizkus
besedilo: »Preizkus: za $n = 10^6$ je $a_n \approx 0{,}5999998$.« -/
theorem primer1_preizkus :
    |(3 * ((10 : ℝ) ^ 6) ^ 2 - 10 ^ 6 + 2) / (5 * ((10 : ℝ) ^ 6) ^ 2 + 4) - 0.5999998| < 0.00000005 := by
  norm_num [abs_lt]

/-- Limita je 3/5 = 0,6.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer1-odgovor
besedilo: »Odgovor: limita je $\frac{3}{5} = 0{,}6$.« -/
theorem primer1_odgovor : Gre (fun n => (3 * (n : ℝ) ^ 2 - n + 2) / (5 * (n : ℝ) ^ 2 + 4)) (3 / 5) ∧
    (3 : ℝ) / 5 = 0.6 := by
  refine ⟨?_, by norm_num⟩
  have := primer1_limita.1
  rwa [primer1_limita.2] at this

/-! ## Primer 2 -/

/-- Definicija limite z ε in N kot ekvivalenca.
izpolnljivo: ročno – ekvivalenca brez predpostavk o zaporedju; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer2-definicija
besedilo: »$a_n \to L \iff \forall \varepsilon > 0\ \exists N:\ n \ge N \Rightarrow |a_n - L| < \varepsilon$« -/
theorem primer2_definicija (a : ℕ → ℝ) (L : ℝ) :
    Gre a L ↔ ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, |a n - L| < ε := definicija_limite a L

/-- aₙ − 2 = −5/(n + 3) in |aₙ − 2| = 5/(n + 3).
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer2-razlika
besedilo: »Razlika: $a_n - 2 = \dfrac{2n + 1 - 2(n + 3)}{n + 3} = \dfrac{-5}{n + 3}$, torej $|a_n - 2| = \dfrac{5}{n + 3}$.« -/
theorem primer2_razlika (n : ℕ) :
    (2 * (n : ℝ) + 1) / (n + 3) - 2 = (2 * n + 1 - 2 * (n + 3)) / (n + 3) ∧
    (2 * (n : ℝ) + 1 - 2 * (n + 3)) / (n + 3) = -5 / (n + 3) ∧
    |(2 * (n : ℝ) + 1) / (n + 3) - 2| = 5 / (n + 3) := by
  have h : (0 : ℝ) < n + 3 := by positivity
  have h1 : (2 * (n : ℝ) + 1) / (n + 3) - 2 = (2 * n + 1 - 2 * (n + 3)) / (n + 3) := by
    field_simp
  have h2 : (2 * (n : ℝ) + 1 - 2 * (n + 3)) / (n + 3) = -5 / (n + 3) := by congr 1; ring
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2, abs_div, abs_of_pos h]; norm_num

/-- 5/(n + 3) < ε ⇔ n > 5/ε − 3; limita je 2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer2-splosno
besedilo: »Splošno: $\frac{5}{n + 3} < \varepsilon \iff n > \frac{5}{\varepsilon} - 3$. Za vsak $\varepsilon > 0$ torej obstaja ustrezen $N$, zato je limita $2$.« -/
theorem primer2_splosno : (∀ (n : ℕ) {ε : ℝ}, 0 < ε → (5 / ((n : ℝ) + 3) < ε ↔ (n : ℝ) > 5 / ε - 3)) ∧
    Gre (fun n => (2 * (n : ℝ) + 1) / (n + 3)) 2 := by
  have h : ∀ (n : ℕ) {ε : ℝ}, 0 < ε → (5 / ((n : ℝ) + 3) < ε ↔ (n : ℝ) > 5 / ε - 3) := fun n ε hε => by
    rw [div_lt_iff₀ (by positivity), gt_iff_lt, sub_lt_iff_lt_add, div_lt_iff₀ hε, mul_comm]
  refine ⟨h, (definicija_limite _ _).2 fun ε hε => ?_⟩
  obtain ⟨N, hN⟩ := exists_nat_gt (5 / ε - 3)
  refine ⟨N, fun n hn => ?_⟩
  rw [(primer2_razlika n).2.2, h n hε]
  exact lt_of_lt_of_le hN (by exact_mod_cast hn)

example := primer2_splosno.1 498 (ε := 0.01) (by norm_num)

/-- Za ε = 0,01 je pogoj n > 497.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer2-epsilon
besedilo: »Za $\varepsilon = 0{,}01$: $n > \frac{5}{0{,}01} - 3 = 500 - 3 = 497$.« -/
theorem primer2_epsilon : (∀ n : ℕ, |(2 * (n : ℝ) + 1) / (n + 3) - 2| < 0.01 ↔ (n : ℝ) > 5 / 0.01 - 3) ∧
    (5 : ℝ) / 0.01 - 3 = 500 - 3 ∧ (500 : ℝ) - 3 = 497 := by
  refine ⟨fun n => ?_, by norm_num, by norm_num⟩
  rw [(primer2_razlika n).2.2, primer2_splosno.1 n (by norm_num)]

/-- Pri n = 497 je odstopanje natanko 0,01, pri n = 498 manj, za večje n še manj.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer2-preizkus
besedilo: »Preizkus: za $n = 497$ je $|a_n - 2| = \frac{5}{500} = 0{,}01$, kar ni strogo manjše od $0{,}01$; za $n = 498$ je $\frac{5}{501} \approx 0{,}00998 < 0{,}01$. Ker $\frac{5}{n + 3}$ pada, velja neenakost tudi za vse večje $n$.« -/
theorem primer2_preizkus : |(2 * (497 : ℝ) + 1) / (497 + 3) - 2| = 5 / 500 ∧ (5 : ℝ) / 500 = 0.01 ∧
    ¬ (5 : ℝ) / 500 < 0.01 ∧ |(5 : ℝ) / 501 - 0.00998| < 0.000005 ∧ (5 : ℝ) / 501 < 0.01 ∧
    (StrictAnti fun n : ℕ => 5 / ((n : ℝ) + 3)) ∧ ∀ n : ℕ, 498 ≤ n → 5 / ((n : ℝ) + 3) < 0.01 := by
  refine ⟨by norm_num [abs_of_neg], by norm_num, by norm_num, by norm_num [abs_lt], by norm_num,
    fun m n hmn => ?_, fun n hn => ?_⟩
  · have : (m : ℝ) < n := by exact_mod_cast hmn
    exact div_lt_div_of_pos_left (by norm_num) (by positivity) (by linarith)
  · have : (498 : ℝ) ≤ n := by exact_mod_cast hn
    rw [div_lt_iff₀ (by positivity)]; linarith

example := primer2_preizkus.2.2.2.2.2.2 500 (by norm_num)

/-- Limita 2; najmanjši N je 498.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer2-odgovor
besedilo: »Odgovor: limita je $2$; od indeksa $N = 498$ naprej so vsi členi za manj kot $0{,}01$ oddaljeni od $2$.« -/
theorem primer2_odgovor : Gre (fun n => (2 * (n : ℝ) + 1) / (n + 3)) 2 ∧
    IsLeast {N : ℕ | ∀ n ≥ N, |(2 * (n : ℝ) + 1) / (n + 3) - 2| < 0.01} 498 := by
  refine ⟨primer2_splosno.2, fun n hn => ?_, fun N hN => ?_⟩
  · rw [(primer2_razlika n).2.2]; exact primer2_preizkus.2.2.2.2.2.2 n hn
  · by_contra h
    have := hN 497 (by omega)
    rw [primer2_epsilon.1] at this
    norm_num at this

/-! ## Primer 3 -/

/-- Zaporedje iz Primera 3: začetni člen c, naslednji √(2 + prejšnji). -/
noncomputable def kor (c : ℝ) : ℕ → ℝ
  | 0 => c
  | n + 1 => √(2 + kor c n)

/-- Vsi členi so nenegativni, od drugega naprej vsaj √2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer3-nenegativni
besedilo: »Vsi členi so nenegativni: $a_1 = c \ge 0$, in če je $a_n \ge 0$, je $a_{n+1} = \sqrt{2 + a_n} \ge \sqrt{2} > 0$.« -/
theorem primer3_nenegativni {c : ℝ} (hc : 0 ≤ c) :
    (∀ n, 0 ≤ kor c n) ∧ (∀ n, kor c (n + 1) = √(2 + kor c n) ∧ √(2 + kor c n) ≥ √2) ∧ √(2 : ℝ) > 0 := by
  have h : ∀ n, 0 ≤ kor c n := fun n => by
    cases n with
    | zero => exact hc
    | succ n => exact Real.sqrt_nonneg _
  exact ⟨h, fun n => ⟨rfl, Real.sqrt_le_sqrt (by linarith [h n])⟩, by positivity⟩

example := primer3_nenegativni (c := 1) zero_le_one

/-- Ključna enakost za √(2 + x) − 2.
pomozno -/
theorem kljucna {x : ℝ} (hx : 0 ≤ x) : √(2 + x) - 2 = (x - 2) / (√(2 + x) + 2) := by
  have h := Real.mul_self_sqrt (show 0 ≤ 2 + x by linarith)
  have := Real.sqrt_nonneg (2 + x)
  rw [eq_div_iff (by positivity)]; linear_combination h

/-- Racionalizacija; aₙ ostane na isti strani števila 2 kot c.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer3-predznak
besedilo: »Ključna enakost (racionalizacija): $a_{n+1} - 2 = \sqrt{2 + a_n} - 2 = \dfrac{a_n - 2}{\sqrt{2 + a_n} + 2}$. Imenovalec je pozitiven, zato imata $a_{n+1} - 2$ in $a_n - 2$ enak predznak. Z indukcijo: če je $c < 2$, je $a_n < 2$ za vse $n$; če je $c > 2$, je $a_n > 2$ za vse $n$; pri $c = 2$ je $a_n = 2$ za vse $n$.« -/
theorem primer3_predznak {c : ℝ} (hc : 0 ≤ c) :
    (∀ n, kor c (n + 1) - 2 = √(2 + kor c n) - 2 ∧
      √(2 + kor c n) - 2 = (kor c n - 2) / (√(2 + kor c n) + 2) ∧ 0 < √(2 + kor c n) + 2) ∧
    (c < 2 → ∀ n, kor c n < 2) ∧ (c > 2 → ∀ n, kor c n > 2) ∧ (c = 2 → ∀ n, kor c n = 2) := by
  have h0 := (primer3_nenegativni hc).1
  have p : ∀ n, 0 < √(2 + kor c n) + 2 := fun n => by have := Real.sqrt_nonneg (2 + kor c n); linarith
  have k : ∀ n, kor c (n + 1) - 2 = (kor c n - 2) / (√(2 + kor c n) + 2) := fun n => kljucna (h0 n)
  refine ⟨fun n => ⟨rfl, kljucna (h0 n), p n⟩, fun h n => ?_, fun h n => ?_, fun h n => ?_⟩
  · induction n with
    | zero => exact h
    | succ n ih => have := div_neg_of_neg_of_pos (sub_neg.2 ih) (p n); rw [← k] at this; linarith
  · induction n with
    | zero => exact h
    | succ n ih => have := div_pos (sub_pos.2 ih) (p n); rw [← k] at this; linarith
  · induction n with
    | zero => exact h
    | succ n ih => have := k n; rw [ih] at this; norm_num at this; linarith

example := (primer3_predznak (c := 1) zero_le_one).2.1 (by norm_num)
example := (primer3_predznak (c := 7) (by norm_num)).2.2.1 (by norm_num)
example := (primer3_predznak (c := 2) (by norm_num)).2.2.2 rfl

/-- √(2 + x) > x natanko za x < 2 (x ≥ 0).
pomozno -/
theorem mon_ekv {x : ℝ} (hx : 0 ≤ x) : (√(2 + x) > x ↔ 2 + x > x ^ 2) ∧
    (2 + x > x ^ 2 ↔ (2 - x) * (1 + x) > 0) ∧ ((2 - x) * (1 + x) > 0 ↔ x < 2) := by
  refine ⟨Real.lt_sqrt hx, ⟨fun h => by nlinarith, fun h => by nlinarith⟩, ?_⟩
  rw [gt_iff_lt, mul_pos_iff_of_pos_right (by linarith), sub_pos]

/-- Veriga ekvivalenc; za c < 2 zaporedje narašča, za c > 2 pada.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer3-monotonost
besedilo: »Monotonost: $a_{n+1} > a_n \iff 2 + a_n > a_n^2 \iff (2 - a_n)(1 + a_n) > 0 \iff a_n < 2$, ker je $1 + a_n > 0$. Za $c < 2$ zaporedje torej narašča, za $c > 2$ pada.« -/
theorem primer3_monotonost {c : ℝ} (hc : 0 ≤ c) :
    (∀ n, (kor c (n + 1) > kor c n ↔ 2 + kor c n > kor c n ^ 2) ∧
      (2 + kor c n > kor c n ^ 2 ↔ (2 - kor c n) * (1 + kor c n) > 0) ∧
      ((2 - kor c n) * (1 + kor c n) > 0 ↔ kor c n < 2) ∧ 1 + kor c n > 0) ∧
    (c < 2 → StrictMono (kor c)) ∧ (c > 2 → StrictAnti (kor c)) := by
  have h0 := (primer3_nenegativni hc).1
  refine ⟨fun n => ⟨(mon_ekv (h0 n)).1, (mon_ekv (h0 n)).2.1, (mon_ekv (h0 n)).2.2, by linarith [h0 n]⟩,
    fun h => strictMono_nat_of_lt_succ fun n => ?_, fun h => strictAnti_nat_of_succ_lt fun n => ?_⟩
  · have := (primer3_predznak hc).2.1 h n
    exact (mon_ekv (h0 n)).1.2 ((mon_ekv (h0 n)).2.1.2 ((mon_ekv (h0 n)).2.2.2 this))
  · have := (primer3_predznak hc).2.2.1 h n
    show √(2 + kor c n) < kor c n
    rw [Real.sqrt_lt' (by linarith)]; nlinarith

example := (primer3_monotonost (c := 1) zero_le_one).2.1 (by norm_num)
example := (primer3_monotonost (c := 7) (by norm_num)).2.2 (by norm_num)

/-- Napaka se vsaj razpolovi, zato gre zaporedje proti 2.
pomozno -/
theorem kor_limita {c : ℝ} (hc : 0 ≤ c) : Gre (kor c) 2 := by
  have h0 := (primer3_nenegativni hc).1
  have b : ∀ n, |kor c n - 2| ≤ |c - 2| * (1 / 2) ^ n := fun n => by
    induction n with
    | zero => simp [kor]
    | succ n ih =>
      have := Real.sqrt_nonneg (2 + kor c n)
      rw [((primer3_predznak hc).1 n).1, ((primer3_predznak hc).1 n).2.1, abs_div,
        abs_of_pos ((primer3_predznak hc).1 n).2.2, div_le_iff₀ ((primer3_predznak hc).1 n).2.2, pow_succ]
      have h3 : 0 ≤ |c - 2| * (1 / 2) ^ n := by positivity
      nlinarith [mul_nonneg h3 this]
  rw [Gre, tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero (fun _ => dist_nonneg) b ?_
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1)).const_mul |c - 2|

/-- Monotonost in meja 2 v obeh primerih; konvergira k nekemu L ≥ 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer3-konvergenca
besedilo: »Konvergenca: za $c < 2$ je naraščajoče in navzgor omejeno z $2$, za $c > 2$ padajoče in navzdol omejeno z $2$. V obeh primerih po izreku o monotonih zaporedjih konvergira k nekemu $L \ge 0$.« -/
theorem primer3_konvergenca {c : ℝ} (hc : 0 ≤ c) :
    (c < 2 → Monotone (kor c) ∧ (∀ n, kor c n ≤ 2) ∧ ∃ L ≥ 0, Gre (kor c) L) ∧
    (c > 2 → Antitone (kor c) ∧ (∀ n, kor c n ≥ 2) ∧ ∃ L ≥ 0, Gre (kor c) L) :=
  ⟨fun h => ⟨((primer3_monotonost hc).2.1 h).monotone, fun n => ((primer3_predznak hc).2.1 h n).le,
    2, by norm_num, kor_limita hc⟩,
   fun h => ⟨((primer3_monotonost hc).2.2 h).antitone, fun n => ((primer3_predznak hc).2.2.1 h n).le,
    2, by norm_num, kor_limita hc⟩⟩

example := (primer3_konvergenca (c := 1) zero_le_one).1 (by norm_num)
example := (primer3_konvergenca (c := 7) (by norm_num)).2 (by norm_num)

/-- Limita ustreza L² = 2 + L, torej (L − 2)(L + 1) = 0; ker je L ≥ 0, je L = 2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer3-enacba
besedilo: »Rekurzivno formulo kvadriramo, $a_{n+1}^2 = 2 + a_n$, in po pravilih za limite preidemo k limiti (tudi $a_{n+1} \to L$): $L^2 = 2 + L$, torej $L^2 - L - 2 = 0$, $(L - 2)(L + 1) = 0$. Rešitev $L = -1$ odpade, ker je $L \ge 0$. Ostane $L = 2$.« -/
theorem primer3_enacba {c L : ℝ} (hc : 0 ≤ c) (h : Gre (kor c) L) :
    (∀ n, kor c (n + 1) ^ 2 = 2 + kor c n) ∧ L ^ 2 = 2 + L ∧ L ^ 2 - L - 2 = 0 ∧
    (L - 2) * (L + 1) = 0 ∧ L ≥ 0 ∧ L ≠ -1 ∧ L = 2 := by
  have h0 := (primer3_nenegativni hc).1
  have e : ∀ n, kor c (n + 1) ^ 2 = 2 + kor c n := fun n => Real.sq_sqrt (by linarith [h0 n])
  have h1 : Gre (fun n => kor c (n + 1) ^ 2) (L ^ 2) := (h.comp (tendsto_add_atTop_nat 1)).pow 2
  have h2 : Gre (fun n => kor c (n + 1) ^ 2) (2 + L) := (h.const_add 2).congr fun n => (e n).symm
  have h3 := tendsto_nhds_unique h1 h2
  have hL : 0 ≤ L := ge_of_tendsto' h h0
  have h4 : (L - 2) * (L + 1) = 0 := by linear_combination h3
  refine ⟨e, h3, by linarith, h4, hL, by linarith, ?_⟩
  rcases mul_eq_zero.1 h4 with h | h <;> linarith

example := primer3_enacba (c := 1) zero_le_one (kor_limita zero_le_one)

/-- Meji za koren.
pomozno -/
theorem kor_meji {x l u : ℝ} (hl : 0 ≤ l) (hu : 0 < u) (h1 : l ^ 2 < x) (h2 : x < u ^ 2) : l < √x ∧ √x < u :=
  ⟨(Real.lt_sqrt hl).2 h1, (Real.sqrt_lt' hu).2 h2⟩

/-- Prvi členi za c = 1 in c = 7 (na štiri decimalke).
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer3-cleni
besedilo: »Za $c = 1$: $a_2 = \sqrt{3} \approx 1{,}7321$, $a_3 = \sqrt{3{,}7321} \approx 1{,}9319$, $a_4 \approx 1{,}9829$, $a_5 \approx 1{,}9957$ (narašča). Za $c = 7$: $a_2 = \sqrt{9} = 3$, $a_3 = \sqrt{5} \approx 2{,}2361$, $a_4 \approx 2{,}0582$ (pada).« -/
theorem primer3_cleni : kor 1 1 = √3 ∧ |kor 1 1 - 1.7321| < 0.00005 ∧ |kor 1 2 - 1.9319| < 0.0001 ∧
    |kor 1 3 - 1.9829| < 0.0001 ∧ |kor 1 4 - 1.9957| < 0.0001 ∧ kor 7 1 = √9 ∧ √(9 : ℝ) = 3 ∧ kor 7 2 = √5 ∧
    |kor 7 2 - 2.2361| < 0.00005 ∧ |kor 7 3 - 2.0582| < 0.0001 := by
  have a1 : kor 1 1 = √3 := by simp only [kor]; norm_num
  have h9 : √(9 : ℝ) = 3 := by rw [show (9 : ℝ) = 3 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have b1 : kor 7 1 = √9 := by simp only [kor]; norm_num
  have b2 : kor 7 2 = √5 := by show √(2 + kor 7 1) = _; rw [b1, h9]; norm_num
  have A1 := kor_meji (x := 3) (l := 1.73205) (u := 1.73206) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← a1] at A1
  have A2 : 1.93185 < kor 1 2 ∧ kor 1 2 < 1.93186 := kor_meji (x := 2 + kor 1 1) (by norm_num) (by norm_num)
    (by norm_num; linarith [A1.1]) (by norm_num; linarith [A1.2])
  have A3 : 1.98288 < kor 1 3 ∧ kor 1 3 < 1.98290 := kor_meji (x := 2 + kor 1 2) (by norm_num) (by norm_num)
    (by norm_num; linarith [A2.1]) (by norm_num; linarith [A2.2])
  have A4 : 1.99571 < kor 1 4 ∧ kor 1 4 < 1.99573 := kor_meji (x := 2 + kor 1 3) (by norm_num) (by norm_num)
    (by norm_num; linarith [A3.1]) (by norm_num; linarith [A3.2])
  have B2 := kor_meji (x := 5) (l := 2.23606) (u := 2.23607) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← b2] at B2
  have B3 : 2.05816 < kor 7 3 ∧ kor 7 3 < 2.05818 := kor_meji (x := 2 + kor 7 2) (by norm_num) (by norm_num)
    (by norm_num; linarith [B2.1]) (by norm_num; linarith [B2.2])
  refine ⟨a1, ?_, ?_, ?_, ?_, b1, h9, b2, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [A1.1, A1.2,
    A2.1, A2.2, A3.1, A3.2, A4.1, A4.2, B2.1, B2.2, B3.1, B3.2]

/-- Narašča za 0 ≤ c < 2, pada za c > 2, konstantno za c = 2; limita je 2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#primer3-odgovor
besedilo: »Odgovor: za $0 \le c < 2$ zaporedje narašča, za $c > 2$ pada, za $c = 2$ je konstantno; za vsak $c \ge 0$ konvergira k $L = 2$.« -/
theorem primer3_odgovor {c : ℝ} (hc : 0 ≤ c) : (c < 2 → StrictMono (kor c)) ∧ (c > 2 → StrictAnti (kor c)) ∧
    (c = 2 → ∀ n, kor c n = 2) ∧ Gre (kor c) 2 :=
  ⟨(primer3_monotonost hc).2.1, (primer3_monotonost hc).2.2, (primer3_predznak hc).2.2.2, kor_limita hc⟩

example := (primer3_odgovor (c := 1) zero_le_one).1 (by norm_num)
example := (primer3_odgovor (c := 7) (by norm_num)).2.1 (by norm_num)
example := (primer3_odgovor (c := 2) (by norm_num)).2.2.1 rfl

/-! ## Pogoste napake in povzetek -/

/-- a₁ = 1, aₙ₊₁ = 2aₙ + 1. -/
def dva : ℕ → ℝ
  | 0 => 1
  | n + 1 => 2 * dva n + 1

/-- L = 2L + 1 da L = −1, zaporedje 1, 3, 7, 15, … pa gre proti ∞.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#napaka-pred-limito
besedilo: »Pri $a_1 = 1$, $a_{n+1} = 2a_n + 1$ enačba $L = 2L + 1$ da $L = -1$, a zaporedje $1, 3, 7, 15, \dots$ gre proti $\infty$.« -/
theorem napaka_dva : (∀ L : ℝ, L = 2 * L + 1 ↔ L = -1) ∧ (dva 0 = 1 ∧ dva 1 = 3 ∧ dva 2 = 7 ∧ dva 3 = 15) ∧
    Tendsto dva atTop atTop := by
  refine ⟨fun L => by constructor <;> intro h <;> linarith, by norm_num [dva], ?_⟩
  refine tendsto_atTop_mono (fun n => ?_) (tendsto_natCast_atTop_atTop (R := ℝ))
  induction n with
  | zero => simp [dva]
  | succ n ih => rw [dva]; push_cast; have : (0 : ℝ) ≤ n := by positivity
                 linarith

/-- Limita je e ≈ 2,718 in ne 1.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#napaka-ena
besedilo: »$\left(1 + \frac{1}{n}\right)^n \to e \approx 2{,}718$, ne $1$« -/
theorem napaka_ena : Gre (fun n => (1 + 1 / (n : ℝ)) ^ n) (Real.exp 1) ∧ |Real.exp 1 - 2.718| < 0.0005 ∧
    Real.exp 1 ≠ 1 := by
  refine ⟨ex_limita 1, ?_, by simp⟩
  rw [abs_lt]; constructor <;> linarith [Real.exp_one_gt_d9, Real.exp_one_lt_d9]

/-- Definicija limite (povzetek).
izpolnljivo: ročno – ekvivalenca brez predpostavk o zaporedju; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#povzetek-definicija
besedilo: »$a_n \to L$: za vsak $\varepsilon > 0$ obstaja $N$, da je $|a_n - L| < \varepsilon$ za $n \ge N$.« -/
theorem povzetek_definicija (a : ℕ → ℝ) (L : ℝ) :
    Gre a L ↔ ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, |a n - L| < ε := definicija_limite a L

/-- Pomembne limite (povzetek).
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#povzetek-limite
besedilo: »Pomembne limite: $q^n \to 0$ ($|q| < 1$), $\sqrt[n]{n} \to 1$, $\frac{n^k}{a^n} \to 0$ ($a > 1$).« -/
theorem povzetek_limite : (∀ q : ℝ, |q| < 1 → Gre (fun n => q ^ n) 0) ∧ Gre (fun n => (n : ℝ) ^ ((1 : ℝ) / n)) 1 ∧
    ∀ k a : ℝ, 1 < a → Gre (fun n => (n : ℝ) ^ k / a ^ n) 0 :=
  ⟨fun q => (limita_potence q).1, limita_korena.2, fun k _ ha => potenca_eksponentna k ha⟩

example := povzetek_limite.1 (1 / 2) (by norm_num [abs_lt])
example := povzetek_limite.2.2 3 2 (by norm_num)

/-- Monotono in omejeno zaporedje konvergira; limita rekurzije aₙ₊₁ = f(aₙ) z zvezno f reši L = f(L).
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#povzetek-rekurzivno
besedilo: »Monotono in omejeno zaporedje konvergira; limito rekurzivnega zaporedja dobimo iz $L = f(L)$.« -/
theorem povzetek_rekurzivno (a : ℕ → ℝ) : ((Monotone a ∨ Antitone a) → (∃ M, ∀ n, |a n| ≤ M) → Konvergira a) ∧
    ∀ (f : ℝ → ℝ) (L : ℝ), Continuous f → (∀ n, a (n + 1) = f (a n)) → Gre a L → L = f L := by
  refine ⟨?_, fun f L hf h hL => ?_⟩
  · rintro (h | h) ⟨M, hM⟩
    · exact ((monotono_omejeno a).1 h ⟨M, by rintro _ ⟨n, rfl⟩; exact (abs_le.1 (hM n)).2⟩).1
    · exact ((monotono_omejeno a).2 h ⟨-M, by rintro _ ⟨n, rfl⟩; exact (abs_le.1 (hM n)).1⟩).1
  · exact tendsto_nhds_unique (hL.comp (tendsto_add_atTop_nat 1))
      (((hf.tendsto L).comp hL).congr fun n => (h n).symm)

example := (povzetek_rekurzivno fun n => (1 / 2) ^ n).1
  (Or.inr fun _ _ h => pow_le_pow_of_le_one (by norm_num) (by norm_num) h)
  ⟨1, fun n => by rw [abs_of_nonneg (by positivity)]; exact pow_le_one₀ (by norm_num) (by norm_num)⟩
example := (povzetek_rekurzivno fun n => (1 / 2) ^ n).2 (fun x => x / 2) 0 (by fun_prop) (fun n => by rw [pow_succ]; ring)
  ((limita_potence (1 / 2)).1 (by norm_num [abs_lt]))

/-- e kot limita, približek in eˣ.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#povzetek-e
besedilo: »$e = \lim \left(1 + \frac{1}{n}\right)^n \approx 2{,}718$, $\left(1 + \frac{x}{n}\right)^n \to e^x$.« -/
theorem povzetek_e : Gre (fun n => (1 + 1 / (n : ℝ)) ^ n) (Real.exp 1) ∧ |Real.exp 1 - 2.718| < 0.0005 ∧
    ∀ x : ℝ, Gre (fun n => (1 + x / (n : ℝ)) ^ n) (Real.exp x) :=
  ⟨ex_limita 1, napaka_ena.2.1, ex_limita⟩

/-! ## Naloga 1 -/

/-- Zaporedje iz Naloge 1: začetni člen c, naslednji (x² + 3)/4. -/
noncomputable def kvad (c : ℝ) : ℕ → ℝ
  | 0 => c
  | n + 1 => (kvad c n ^ 2 + 3) / 4

/-- Limita ustreza L = (L² + 3)/4, torej L² − 4L + 3 = 0 in L ∈ {1, 3}.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-mozne-limite
besedilo: »Možne limite: če $a_n \to L$, je $L = \frac{L^2 + 3}{4}$, torej $L^2 - 4L + 3 = 0$ in $L \in \{1, 3\}$.« -/
theorem naloga1_mozne {c L : ℝ} (h : Gre (kvad c) L) :
    L = (L ^ 2 + 3) / 4 ∧ L ^ 2 - 4 * L + 3 = 0 ∧ L ∈ ({1, 3} : Set ℝ) := by
  have h1 : L = (L ^ 2 + 3) / 4 := tendsto_nhds_unique (h.comp (tendsto_add_atTop_nat 1))
    (((h.pow 2).add_const 3).div_const 4)
  have h2 : (L - 1) * (L - 3) = 0 := by linear_combination -4 * h1
  refine ⟨h1, by linarith, ?_⟩
  rcases mul_eq_zero.1 h2 with h | h
  · left; linarith
  · right; exact (by linarith : L = 3)

example := naloga1_mozne (c := 1) (L := 1) (tendsto_const_nhds.congr fun n => by
  induction n with
  | zero => rfl
  | succ n ih => rw [kvad, ← ih]; norm_num)

/-- Razlika zaporednih členov.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-razlika
besedilo: »Razlika zaporednih členov: $a_{n+1} - a_n = \dfrac{a_n^2 - 4a_n + 3}{4} = \dfrac{(a_n - 1)(a_n - 3)}{4}$.« -/
theorem naloga1_razlika (c : ℝ) (n : ℕ) :
    kvad c (n + 1) - kvad c n = (kvad c n ^ 2 - 4 * kvad c n + 3) / 4 ∧
    (kvad c n ^ 2 - 4 * kvad c n + 3) / 4 = (kvad c n - 1) * (kvad c n - 3) / 4 := by
  constructor
  · rw [kvad]; ring
  · ring

/-- f(x) = (x² + 3)/4 na [0, ∞) narašča, f(1) = 1, f(3) = 3; lega členov glede na 1 in 3.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-funkcija
besedilo: »Funkcija $f(x) = \frac{x^2 + 3}{4}$ na $[0, \infty)$ narašča, $f(1) = 1$ in $f(3) = 3$. Zato z indukcijo: iz $0 \le a_n < 1$ sledi $\frac{3}{4} \le a_{n+1} < 1$, iz $1 < a_n < 3$ sledi $1 < a_{n+1} < 3$, iz $a_n > 3$ sledi $a_{n+1} > 3$.« -/
theorem naloga1_funkcija : StrictMonoOn (fun x : ℝ => (x ^ 2 + 3) / 4) (Set.Ici 0) ∧
    ((1 : ℝ) ^ 2 + 3) / 4 = 1 ∧ ((3 : ℝ) ^ 2 + 3) / 4 = 3 ∧
    ∀ (c : ℝ) (n : ℕ), (0 ≤ kvad c n ∧ kvad c n < 1 → 3 / 4 ≤ kvad c (n + 1) ∧ kvad c (n + 1) < 1) ∧
      (1 < kvad c n ∧ kvad c n < 3 → 1 < kvad c (n + 1) ∧ kvad c (n + 1) < 3) ∧
      (3 < kvad c n → 3 < kvad c (n + 1)) := by
  refine ⟨fun x hx y _ hxy => ?_, by norm_num, by norm_num, fun c n => ?_⟩
  · have hx : 0 ≤ x := hx
    show (x ^ 2 + 3) / 4 < (y ^ 2 + 3) / 4
    nlinarith
  · rw [kvad]
    refine ⟨fun h => ⟨?_, ?_⟩, fun h => ⟨?_, ?_⟩, fun h => ?_⟩ <;> nlinarith [sq_nonneg (kvad c n)]

example := (naloga1_funkcija.2.2.2 0 0).1 (by norm_num [kvad])
example := (naloga1_funkcija.2.2.2 2 0).2.1 (by norm_num [kvad])
example := (naloga1_funkcija.2.2.2 4 0).2.2 (by norm_num [kvad])

/-- Členi ostanejo v istem območju.
pomozno -/
theorem kvad_obmocje (c : ℝ) : (0 ≤ c ∧ c < 1 → ∀ n, 0 ≤ kvad c n ∧ kvad c n < 1) ∧
    (1 < c ∧ c < 3 → ∀ n, 1 < kvad c n ∧ kvad c n < 3) ∧ (3 < c → ∀ n, 3 < kvad c n) := by
  refine ⟨fun h n => ?_, fun h n => ?_, fun h n => ?_⟩
  · induction n with
    | zero => exact h
    | succ n ih => have := (naloga1_funkcija.2.2.2 c n).1 ih; exact ⟨by linarith, this.2⟩
  · induction n with
    | zero => exact h
    | succ n ih => exact (naloga1_funkcija.2.2.2 c n).2.1 ih
  · induction n with
    | zero => exact h
    | succ n ih => exact (naloga1_funkcija.2.2.2 c n).2.2 ih

/-- Za 0 ≤ c < 3 gre zaporedje proti 1.
pomozno -/
theorem kvad_ena {c : ℝ} (h0 : 0 ≤ c) (h3 : c < 3) : Gre (kvad c) 1 := by
  obtain ⟨m, hm1, hcm, hm3⟩ : ∃ m : ℝ, 1 ≤ m ∧ c ≤ m ∧ m < 3 :=
    ⟨max c 1, le_max_right _ _, le_max_left _ _, max_lt h3 (by norm_num)⟩
  have hb : ∀ n, 0 ≤ kvad c n ∧ kvad c n ≤ m := fun n => by
    induction n with
    | zero => exact ⟨h0, hcm⟩
    | succ n ih => rw [kvad]; constructor <;> nlinarith [ih.1, ih.2]
  have b : ∀ n, |kvad c n - 1| ≤ |c - 1| * ((m + 1) / 4) ^ n := fun n => by
    induction n with
    | zero => simp [kvad]
    | succ n ih =>
      have e : kvad c (n + 1) - 1 = (kvad c n - 1) * ((kvad c n + 1) / 4) := by rw [kvad]; ring
      rw [e, abs_mul, abs_of_nonneg (by linarith [(hb n).1] : 0 ≤ (kvad c n + 1) / 4), pow_succ, ← mul_assoc]
      exact mul_le_mul ih (by linarith [(hb n).2]) (by linarith [(hb n).1]) (by positivity)
  rw [Gre, tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero (fun _ => dist_nonneg) b ?_
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by linarith) (by linarith : (m + 1) / 4 < 1)).const_mul |c - 1|

/-- Za c > 3 gre zaporedje čez vse meje.
pomozno -/
theorem kvad_inf {c : ℝ} (h : 3 < c) : Tendsto (kvad c) atTop atTop := by
  have b : ∀ n, (c - 3) * (3 / 2 : ℝ) ^ n + 3 ≤ kvad c n := fun n => by
    induction n with
    | zero => simp [kvad]
    | succ n ih =>
      have h1 : 0 < (c - 3) * (3 / 2 : ℝ) ^ n := mul_pos (by linarith) (by positivity)
      rw [kvad, pow_succ]; nlinarith
  refine tendsto_atTop_mono b (tendsto_atTop_add_const_right _ _ ?_)
  exact (tendsto_pow_atTop_atTop_of_one_lt (by norm_num)).const_mul_atTop (by linarith)

/-- 0 ≤ c < 1: členi so v [0, 1), zaporedje narašča in gre proti 1; členi za c = 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-pod-ena
besedilo: »$0 \le c < 1$: vsi členi so v $[0, 1)$, razlika iz koraka 2 je pozitivna, zaporedje narašča in je omejeno z $1$. Konvergira k $L \le 1$, torej $L = 1$. Za $c = 0$: $0$; $0{,}75$; $0{,}890625$; $0{,}9483$ in tako naprej.« -/
theorem naloga1_pod_ena {c : ℝ} (h0 : 0 ≤ c) (h1 : c < 1) :
    (∀ n, 0 ≤ kvad c n ∧ kvad c n < 1 ∧ kvad c (n + 1) - kvad c n > 0) ∧ StrictMono (kvad c) ∧ Gre (kvad c) 1 ∧
    kvad 0 0 = 0 ∧ kvad 0 1 = 0.75 ∧ kvad 0 2 = 0.890625 ∧ |kvad 0 3 - 0.9483| < 0.00005 := by
  have h := (kvad_obmocje c).1 ⟨h0, h1⟩
  have d : ∀ n, kvad c (n + 1) - kvad c n > 0 := fun n => by
    rw [(naloga1_razlika c n).1, (naloga1_razlika c n).2]; nlinarith [(h n).1, (h n).2]
  refine ⟨fun n => ⟨(h n).1, (h n).2, d n⟩, strictMono_nat_of_lt_succ fun n => by linarith [d n],
    kvad_ena h0 (by linarith), ?_, ?_, ?_, ?_⟩ <;> norm_num [kvad, abs_lt]

example := naloga1_pod_ena (c := 0) le_rfl one_pos

/-- 1 < c < 3: členi so v (1, 3), zaporedje pada in gre proti 1.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-med
besedilo: »$1 < c < 3$: vsi členi so v $(1, 3)$, razlika je negativna, zaporedje pada in je navzdol omejeno z $1$. Konvergira k $L \le c < 3$, torej $L = 1$.« -/
theorem naloga1_med {c : ℝ} (h1 : 1 < c) (h3 : c < 3) :
    (∀ n, 1 < kvad c n ∧ kvad c n < 3 ∧ kvad c (n + 1) - kvad c n < 0) ∧ StrictAnti (kvad c) ∧
    Gre (kvad c) 1 ∧ ∀ L, Gre (kvad c) L → L ≤ c ∧ L = 1 := by
  have h := (kvad_obmocje c).2.1 ⟨h1, h3⟩
  have d : ∀ n, kvad c (n + 1) - kvad c n < 0 := fun n => by
    rw [(naloga1_razlika c n).1, (naloga1_razlika c n).2]; nlinarith [(h n).1, (h n).2]
  have l := kvad_ena (by linarith) h3
  refine ⟨fun n => ⟨(h n).1, (h n).2, d n⟩, strictAnti_nat_of_succ_lt fun n => by linarith [d n], l, fun L hL => ?_⟩
  have := tendsto_nhds_unique hL l
  exact ⟨by linarith, this⟩

example := naloga1_med (c := 2) (by norm_num) (by norm_num)

/-- Za c = 1 ali c = 3 je zaporedje konstantno z limito c.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-konstantno
besedilo: »$c = 1$ ali $c = 3$: zaporedje je konstantno z limito $c$.« -/
theorem naloga1_konstantno {c : ℝ} (h : c = 1 ∨ c = 3) : (∀ n, kvad c n = c) ∧ Gre (kvad c) c := by
  have k : ∀ n, kvad c n = c := fun n => by
    induction n with
    | zero => rfl
    | succ n ih => rw [kvad, ih]; rcases h with rfl | rfl <;> norm_num
  exact ⟨k, tendsto_const_nhds.congr fun n => (k n).symm⟩

example := naloga1_konstantno (Or.inl rfl)

/-- c > 3: členi so večji od 3, zaporedje narašča, ne konvergira, ni omejeno in gre proti ∞; členi za c = 4.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-nad-tri
besedilo: »$c > 3$: vsi členi so večji od $3$, razlika je pozitivna, zaporedje narašča. Če bi konvergiralo, bi bila limita $L \ge c > 3$, kar ni ne $1$ ne $3$. Naraščajoče zaporedje, ki ne konvergira, ni navzgor omejeno, zato $a_n \to \infty$. Za $c = 4$: $4$; $4{,}75$; $6{,}390625$ in tako naprej.« -/
theorem naloga1_nad_tri {c : ℝ} (h : 3 < c) : (∀ n, 3 < kvad c n ∧ kvad c (n + 1) - kvad c n > 0) ∧
    StrictMono (kvad c) ∧ ¬ Konvergira (kvad c) ∧ ¬ BddAbove (Set.range (kvad c)) ∧ Tendsto (kvad c) atTop atTop ∧
    kvad 4 0 = 4 ∧ kvad 4 1 = 4.75 ∧ kvad 4 2 = 6.390625 := by
  have k := (kvad_obmocje c).2.2 h
  have d : ∀ n, kvad c (n + 1) - kvad c n > 0 := fun n => by
    rw [(naloga1_razlika c n).1, (naloga1_razlika c n).2]; nlinarith [k n]
  refine ⟨fun n => ⟨k n, d n⟩, strictMono_nat_of_lt_succ fun n => by linarith [d n],
    ne_konvergira (kvad_inf h), not_bddAbove_of_tendsto_atTop (kvad_inf h), kvad_inf h, ?_, ?_, ?_⟩ <;>
    norm_num [kvad]

example := naloga1_nad_tri (c := 4) (by norm_num)

/-- Konvergira natanko za c ≤ 3 (c ≥ 0); limita 1 za c < 3, 3 za c = 3, sicer ∞.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga1-odgovor
besedilo: »Odgovor: zaporedje konvergira natanko za $0 \le c \le 3$; limita je $1$ za $0 \le c < 3$ in $3$ za $c = 3$. Za $c > 3$ divergira proti $\infty$.« -/
theorem naloga1_odgovor {c : ℝ} (h0 : 0 ≤ c) : (Konvergira (kvad c) ↔ c ≤ 3) ∧ (c < 3 → Gre (kvad c) 1) ∧
    (c = 3 → Gre (kvad c) 3) ∧ (c > 3 → Tendsto (kvad c) atTop atTop) := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, kvad_ena h0, fun h => h ▸ (naloga1_konstantno (Or.inr rfl)).2, kvad_inf⟩
  · by_contra hc; exact ne_konvergira (kvad_inf (not_le.1 hc)) h
  · rcases lt_or_eq_of_le h with h | h
    · exact ⟨1, kvad_ena h0 h⟩
    · exact ⟨c, (naloga1_konstantno (Or.inr h)).2⟩

example := (naloga1_odgovor (c := 2) (by norm_num)).2.1 (by norm_num)
example := (naloga1_odgovor (c := 3) (by norm_num)).2.2.1 rfl
example := (naloga1_odgovor (c := 4) (by norm_num)).2.2.2 (by norm_num)

/-! ## Naloga 2 -/

/-- Racionalizacija, deljenje z n in limita 3/2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga2-a
besedilo: »a) Oblika $\infty - \infty$; pomnožimo z $\frac{\sqrt{n^2 + 3n} + n}{\sqrt{n^2 + 3n} + n}$: dobimo $\dfrac{3n}{\sqrt{n^2 + 3n} + n} = \dfrac{3}{\sqrt{1 + \frac{3}{n}} + 1} \to \dfrac{3}{2}$.« -/
theorem naloga2_a : (∀ n : ℕ, 1 ≤ n →
      √((n : ℝ) ^ 2 + 3 * n) - n =
        (√((n : ℝ) ^ 2 + 3 * n) - n) * ((√((n : ℝ) ^ 2 + 3 * n) + n) / (√((n : ℝ) ^ 2 + 3 * n) + n)) ∧
      √((n : ℝ) ^ 2 + 3 * n) - n = 3 * n / (√((n : ℝ) ^ 2 + 3 * n) + n) ∧
      3 * (n : ℝ) / (√((n : ℝ) ^ 2 + 3 * n) + n) = 3 / (√(1 + 3 / (n : ℝ)) + 1)) ∧
    Gre (fun n => √((n : ℝ) ^ 2 + 3 * n) - n) (3 / 2) := by
  have h : ∀ n : ℕ, 1 ≤ n → √((n : ℝ) ^ 2 + 3 * n) - n =
        (√((n : ℝ) ^ 2 + 3 * n) - n) * ((√((n : ℝ) ^ 2 + 3 * n) + n) / (√((n : ℝ) ^ 2 + 3 * n) + n)) ∧
      √((n : ℝ) ^ 2 + 3 * n) - n = 3 * n / (√((n : ℝ) ^ 2 + 3 * n) + n) ∧
      3 * (n : ℝ) / (√((n : ℝ) ^ 2 + 3 * n) + n) = 3 / (√(1 + 3 / (n : ℝ)) + 1) := fun n hn => by
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    have hq := Real.mul_self_sqrt (show 0 ≤ (n : ℝ) ^ 2 + 3 * n by positivity)
    have hs : √((n : ℝ) ^ 2 + 3 * n) = n * √(1 + 3 / (n : ℝ)) := by
      rw [show (n : ℝ) ^ 2 + 3 * n = (n : ℝ) ^ 2 * (1 + 3 / n) by field_simp, Real.sqrt_mul (sq_nonneg _),
        Real.sqrt_sq hn'.le]
    refine ⟨?_, ?_, ?_⟩
    · rw [div_self (by positivity), mul_one]
    · rw [eq_div_iff (by positivity)]; linear_combination hq
    · rw [hs, div_eq_div_iff (by positivity) (by positivity)]; ring
  refine ⟨h, ?_⟩
  have k : Gre (fun n => 3 / (√(1 + 3 / (n : ℝ)) + 1)) (3 / (√(1 + 0) + 1)) :=
    tendsto_const_nhds.div ((((nic2 3).1.const_add 1).sqrt).add_const 1) (by norm_num)
  rw [show (3 : ℝ) / (√(1 + 0) + 1) = 3 / 2 by norm_num] at k
  refine k.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  rw [(h n hn).2.1, (h n hn).2.2]

example := naloga2_a.1 1 le_rfl

/-- (n + 3)/(n − 1) = 1 + 4/(n − 1) in razcep potence z m = n − 1.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga2-b-preoblikovanje
besedilo: »$\frac{n + 3}{n - 1} = 1 + \frac{4}{n - 1}$. Z $m = n - 1$ je izraz $\left(1 + \frac{4}{m}\right)^{2m + 2} = \left[\left(1 + \frac{4}{m}\right)^m\right]^2 \cdot \left(1 + \frac{4}{m}\right)^2$.« -/
theorem naloga2_b_preobl {n m : ℕ} (hm : 1 ≤ m) (h : m = n - 1) :
    ((n : ℝ) + 3) / (n - 1) = 1 + 4 / ((n : ℝ) - 1) ∧
    (((n : ℝ) + 3) / (n - 1)) ^ (2 * n) = (1 + 4 / (m : ℝ)) ^ (2 * m + 2) ∧
    (1 + 4 / (m : ℝ)) ^ (2 * m + 2) = ((1 + 4 / (m : ℝ)) ^ m) ^ 2 * (1 + 4 / (m : ℝ)) ^ 2 := by
  obtain rfl : n = m + 1 := by omega
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have e : (((m + 1 : ℕ) : ℝ) + 3) / (((m + 1 : ℕ) : ℝ) - 1) = 1 + 4 / (m : ℝ) := by
    push_cast; rw [add_sub_cancel_right]; field_simp; ring
  refine ⟨by rw [e]; push_cast; rw [add_sub_cancel_right], by rw [e]; rfl, by ring⟩

example := naloga2_b_preobl (n := 2) (m := 1) le_rfl rfl

/-- Prvi faktor gre proti (e⁴)² = e⁸, drugi proti 1; e⁸ ≈ 2981.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga2-b-limita
besedilo: »Prvi faktor gre proti $(e^4)^2 = e^8$, drugi proti $1$; po pravilu za produkt je limita $e^8 \approx 2981$.« -/
theorem naloga2_b : Gre (fun m => ((1 + 4 / (m : ℝ)) ^ m) ^ 2) (Real.exp 4 ^ 2) ∧ Real.exp 4 ^ 2 = Real.exp 8 ∧
    Gre (fun m => (1 + 4 / (m : ℝ)) ^ 2) 1 ∧ Gre (fun n => (((n : ℝ) + 3) / (n - 1)) ^ (2 * n)) (Real.exp 8) ∧
    |Real.exp 8 - 2981| < 0.5 := by
  have e : Real.exp 4 ^ 2 = Real.exp 8 := by rw [← Real.exp_nat_mul]; norm_num
  have a1 : Gre (fun m => ((1 + 4 / (m : ℝ)) ^ m) ^ 2) (Real.exp 4 ^ 2) := (ex_limita 4).pow 2
  have a2 : Gre (fun m => (1 + 4 / (m : ℝ)) ^ 2) 1 := by simpa using ((nic2 4).1.const_add 1).pow 2
  refine ⟨a1, e, a2, ?_, ?_⟩
  · have := a1.mul a2
    rw [e, mul_one] at this
    rw [Gre, ← tendsto_add_atTop_iff_nat 1]
    refine this.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with m hm
    have h := naloga2_b_preobl (n := m + 1) hm rfl
    rw [h.2.1, h.2.2]
  · have e8 : Real.exp 8 = Real.exp 1 ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
    have l := pow_lt_pow_left₀ Real.exp_one_gt_d9 (by norm_num) (by norm_num : 8 ≠ 0)
    have u := pow_lt_pow_left₀ Real.exp_one_lt_d9 (Real.exp_pos 1).le (by norm_num : 8 ≠ 0)
    rw [← e8] at l u
    norm_num at l u
    rw [abs_lt]; constructor <;> linarith

/-- Sendvič: 3 ≤ (2ⁿ + 3ⁿ)^(1/n) ≤ 3·2^(1/n), limita je 3.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga2-c
besedilo: »c) Sendvič: $3^n \le 2^n + 3^n \le 2 \cdot 3^n$, zato $3 \le \sqrt[n]{2^n + 3^n} \le 3\sqrt[n]{2}$. Ker gre $\sqrt[n]{2} \to 1$, gresta obe meji proti $3$.« -/
theorem naloga2_c : (∀ n : ℕ, 1 ≤ n → (3 : ℝ) ^ n ≤ 2 ^ n + 3 ^ n ∧ (2 : ℝ) ^ n + 3 ^ n ≤ 2 * 3 ^ n ∧
      3 ≤ ((2 : ℝ) ^ n + 3 ^ n) ^ ((1 : ℝ) / n) ∧
      ((2 : ℝ) ^ n + 3 ^ n) ^ ((1 : ℝ) / n) ≤ 3 * 2 ^ ((1 : ℝ) / n)) ∧
    Gre (fun n => (2 : ℝ) ^ ((1 : ℝ) / n)) 1 ∧ Gre (fun n => 3 * (2 : ℝ) ^ ((1 : ℝ) / n)) 3 ∧
    Gre (fun n => ((2 : ℝ) ^ n + 3 ^ n) ^ ((1 : ℝ) / n)) 3 := by
  have h : ∀ n : ℕ, 1 ≤ n → (3 : ℝ) ^ n ≤ 2 ^ n + 3 ^ n ∧ (2 : ℝ) ^ n + 3 ^ n ≤ 2 * 3 ^ n ∧
      3 ≤ ((2 : ℝ) ^ n + 3 ^ n) ^ ((1 : ℝ) / n) ∧
      ((2 : ℝ) ^ n + 3 ^ n) ^ ((1 : ℝ) / n) ≤ 3 * 2 ^ ((1 : ℝ) / n) := fun n hn => by
    have a : (3 : ℝ) ^ n ≤ 2 ^ n + 3 ^ n := by have : (0 : ℝ) < 2 ^ n := by positivity
                                               linarith
    have b : (2 : ℝ) ^ n + 3 ^ n ≤ 2 * 3 ^ n := by
      have : (2 : ℝ) ^ n ≤ 3 ^ n := pow_le_pow_left₀ (by norm_num) (by norm_num) n
      linarith
    have r : ((3 : ℝ) ^ n) ^ ((1 : ℝ) / n) = 3 := by
      rw [one_div]; exact Real.pow_rpow_inv_natCast (by norm_num) (by omega)
    refine ⟨a, b, ?_, ?_⟩
    · calc (3 : ℝ) = ((3 : ℝ) ^ n) ^ ((1 : ℝ) / n) := r.symm
        _ ≤ _ := Real.rpow_le_rpow (by positivity) a (by positivity)
    · calc _ ≤ (2 * (3 : ℝ) ^ n) ^ ((1 : ℝ) / n) := Real.rpow_le_rpow (by positivity) b (by positivity)
        _ = _ := by rw [Real.mul_rpow (by norm_num) (by positivity), r, mul_comm]
  have k := limita_korena.1 2 (by norm_num)
  have k3 : Gre (fun n => 3 * (2 : ℝ) ^ ((1 : ℝ) / n)) 3 := by simpa using k.const_mul 3
  exact ⟨h, k, k3, (sendvic (n₀ := 1) (fun n hn => (h n hn).2.2) tendsto_const_nhds k3).2⟩

example := naloga2_c.1 1 le_rfl

/-! ## Naloga 3 -/

/-- Izrek o sendviču (navedba).
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga3-izrek
besedilo: »naj velja $b_n \le a_n \le c_n$ za vse $n \ge n_0$ in $\lim b_n = \lim c_n = L$. Potem je $(a_n)$ konvergentno in $\lim a_n = L$.« -/
theorem naloga3_izrek {a b c : ℕ → ℝ} {L : ℝ} {n₀ : ℕ} (h : ∀ n ≥ n₀, b n ≤ a n ∧ a n ≤ c n)
    (hb : Gre b L) (hc : Gre c L) : Konvergira a ∧ Gre a L := sendvic h hb hc

example := naloga3_izrek sin_med.1 sin_med.2.1 sin_med.2.2

/-- Dokaz sendviča z max{n₀, N₁, N₂}.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga3-dokaz
besedilo: »za $\varepsilon > 0$ obstajata $N_1$ z $b_n > L - \varepsilon$ za $n \ge N_1$ in $N_2$ s $c_n < L + \varepsilon$ za $n \ge N_2$. Za $n \ge \max\{n_0, N_1, N_2\}$ je $L - \varepsilon < b_n \le a_n \le c_n < L + \varepsilon$, torej $|a_n - L| < \varepsilon$.« -/
theorem naloga3_dokaz {a b c : ℕ → ℝ} {L ε : ℝ} {n₀ : ℕ} (hε : 0 < ε)
    (h : ∀ n ≥ n₀, b n ≤ a n ∧ a n ≤ c n) (hb : Gre b L) (hc : Gre c L) :
    ∃ N₁ N₂, (∀ n ≥ N₁, b n > L - ε) ∧ (∀ n ≥ N₂, c n < L + ε) ∧ ∀ n ≥ max n₀ (max N₁ N₂),
      L - ε < b n ∧ b n ≤ a n ∧ a n ≤ c n ∧ c n < L + ε ∧ |a n - L| < ε := by
  obtain ⟨N, hN⟩ := (definicija_limite _ _).1 hb ε hε
  obtain ⟨M, hM⟩ := (definicija_limite _ _).1 hc ε hε
  have h1 : ∀ n ≥ N, b n > L - ε := fun n hn => by linarith [(abs_lt.1 (hN n hn)).1]
  have h2 : ∀ n ≥ M, c n < L + ε := fun n hn => by linarith [(abs_lt.1 (hM n hn)).2]
  refine ⟨N, M, h1, h2, fun n hn => ?_⟩
  simp only [ge_iff_le, max_le_iff] at hn
  have a1 := h1 n hn.2.1
  have a2 := h2 n hn.2.2
  have a3 := h n hn.1
  exact ⟨a1, a3.1, a3.2, a2, abs_lt.2 ⟨by linarith, by linarith⟩⟩

example := naloga3_dokaz one_pos sin_med.1 sin_med.2.1 sin_med.2.2

/-- Omejeno krat zaporedje z limito 0 ima limito 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga3-produkt
besedilo: »Naj bo $|a_n| \le M$ za vse $n$. Tedaj je $0 \le |a_n b_n| \le M|b_n|$ in $M|b_n| \to 0$, zato po sendviču $|a_n b_n| \to 0$. Ker je $|a_n b_n - 0| = |a_n b_n|$, je po definiciji tudi $a_n b_n \to 0$.« -/
theorem naloga3_produkt {a b : ℕ → ℝ} {M : ℝ} (ha : ∀ n, |a n| ≤ M) (hb : Gre b 0) :
    (∀ n, 0 ≤ |a n * b n| ∧ |a n * b n| ≤ M * |b n|) ∧ Gre (fun n => M * |b n|) 0 ∧
    Gre (fun n => |a n * b n|) 0 ∧ Gre (fun n => a n * b n) 0 := by
  have h : ∀ n, 0 ≤ |a n * b n| ∧ |a n * b n| ≤ M * |b n| := fun n =>
    ⟨abs_nonneg _, by rw [abs_mul]; exact mul_le_mul_of_nonneg_right (ha n) (abs_nonneg _)⟩
  have k : Gre (fun n => M * |b n|) 0 := by simpa using hb.abs.const_mul M
  have l : Gre (fun n => |a n * b n|) 0 := squeeze_zero (fun n => (h n).1) (fun n => (h n).2) k
  exact ⟨h, k, l, (tendsto_zero_iff_abs_tendsto_zero _).2 l⟩

example := naloga3_produkt (a := fun n => Real.sin n) (b := fun n => 1 / (n : ℝ)) (M := 1)
  (fun n => Real.abs_sin_le_one n) (nic2 1).1

/-- (sin n)/n → 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga3-zgled
besedilo: »Zgled: $\frac{\sin n}{n} \to 0$, saj je $|\sin n| \le 1$ in $\frac{1}{n} \to 0$.« -/
theorem naloga3_zgled : Gre (fun n => Real.sin n / n) 0 ∧ (∀ n : ℕ, |Real.sin n| ≤ 1) ∧
    Gre (fun n => 1 / (n : ℝ)) 0 := by
  refine ⟨?_, fun n => Real.abs_sin_le_one _, (nic2 1).1⟩
  refine (naloga3_produkt (M := 1) (fun n => Real.abs_sin_le_one n) (nic2 1).1).2.2.2.congr fun n => ?_
  ring

/-- aₙ = n, bₙ = 1/n → 0, produkt pa je 1.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#naloga3-protiprimer
besedilo: »Omejenosti ne smemo izpustiti: za $a_n = n$ in $b_n = \frac{1}{n} \to 0$ je $a_n b_n = 1 \to 1 \ne 0$.« -/
theorem naloga3_protiprimer : Gre (fun n => 1 / (n : ℝ)) 0 ∧ (∀ n : ℕ, 1 ≤ n → (n : ℝ) * (1 / n) = 1) ∧
    Gre (fun n => (n : ℝ) * (1 / n)) 1 ∧ (1 : ℝ) ≠ 0 := by
  have h : ∀ n : ℕ, 1 ≤ n → (n : ℝ) * (1 / n) = 1 := fun n hn =>
    mul_one_div_cancel (by exact_mod_cast (by omega : n ≠ 0))
  refine ⟨(nic2 1).1, h, tendsto_const_nhds.congr' ?_, one_ne_zero⟩
  filter_upwards [eventually_ge_atTop 1] with n hn using (h n hn).symm

example := naloga3_protiprimer.2.1 2 (by norm_num)

/-! ## Drugače -/

/-- Točke za n = 1, 2, 3, 10; členi so pod 2, naraščajo in gredo proti 2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#slika-tocke
besedilo: »Za $a_n = \frac{2n + 1}{n + 3}$ dobiš točke $(1;\ 0{,}75)$; $(2;\ 1)$; $(3;\ 1{,}17)$; $(10;\ 1{,}62)$, ki se od spodaj približujejo vodoravni premici $y = 2$« -/
theorem slika_tocke : ((2 * 1 + 1 : ℝ) / (1 + 3) = 0.75 ∧ (2 * 2 + 1 : ℝ) / (2 + 3) = 1 ∧
      |(2 * 3 + 1 : ℝ) / (3 + 3) - 1.17| < 0.005 ∧ |(2 * 10 + 1 : ℝ) / (10 + 3) - 1.62| < 0.005) ∧
    (∀ n : ℕ, (2 * (n : ℝ) + 1) / (n + 3) < 2) ∧ Gre (fun n => (2 * (n : ℝ) + 1) / (n + 3)) 2 := by
  refine ⟨by norm_num [abs_lt], fun n => ?_, primer2_splosno.2⟩
  rw [div_lt_iff₀ (by positivity)]; linarith

/-- Deleži po eni in treh ekstrakcijah; (1 + 4/n)⁻ⁿ pada proti e⁻⁴.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#ekstrakcija
besedilo: »Pri eni ekstrakciji ostane v vodi delež $\frac{1}{1 + 4} = 0{,}2$. Če topilo razdelimo na $n$ enakih obrokov, ostane $\left(1 + \frac{4}{n}\right)^{-n}$: pri $n = 3$ je to $\left(\frac{3}{7}\right)^3 \approx 0{,}0787$. Zaporedje pada proti $e^{-4} \approx 0{,}0183$« -/
theorem ekstrakcija : (1 : ℝ) / (1 + 4) = 0.2 ∧ ((1 : ℝ) + 4 / 3)⁻¹ ^ 3 = (3 / 7) ^ 3 ∧
    |((3 : ℝ) / 7) ^ 3 - 0.0787| < 0.00005 ∧ (∀ n : ℕ, 1 ≤ n → (ex 4 (n + 1))⁻¹ < (ex 4 n)⁻¹) ∧
    Gre (fun n => ((1 + 4 / (n : ℝ)) ^ n)⁻¹) (Real.exp (-4)) ∧ |Real.exp (-4) - 0.0183| < 0.00005 := by
  refine ⟨by norm_num, by norm_num, by norm_num [abs_lt], fun n hn => ?_, ?_, ?_⟩
  · exact inv_strictAnti₀ (by unfold ex; positivity) (ex_narasca (by norm_num) hn)
  · rw [Real.exp_neg]; exact (ex_limita 4).inv₀ (Real.exp_ne_zero 4)
  · have e : Real.exp (-4) = Real.exp (-1) ^ 4 := by rw [← Real.exp_nat_mul]; norm_num
    have l := pow_lt_pow_left₀ e_inv.1 (by norm_num) (by norm_num : 4 ≠ 0)
    have u := pow_lt_pow_left₀ e_inv.2 (Real.exp_pos _).le (by norm_num : 4 ≠ 0)
    rw [← e] at l u; norm_num at l u
    rw [abs_lt]; constructor <;> linarith

example := ekstrakcija.2.2.2.1 1 le_rfl

/-- Prva dva približka iteracije x ↦ √(Kₐ(c − x)) od x₀ = 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#iteracija-ravnotezja
besedilo: »$x_1 \approx 1{,}342 \cdot 10^{-3}$, $x_2 \approx 1{,}333 \cdot 10^{-3}« -/
theorem iteracija : |√(1.8e-5 * (0.10 - 0)) - 1.342e-3| < 0.0005e-3 ∧
    |√(1.8e-5 * (0.10 - √(1.8e-5 * (0.10 - 0)))) - 1.333e-3| < 0.0005e-3 := by
  have a := kor_meji (x := 1.8e-5 * (0.10 - 0)) (l := 1.3416e-3) (u := 1.3417e-3) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
  have b := kor_meji (x := 1.8e-5 * (0.10 - √(1.8e-5 * (0.10 - 0)))) (l := 1.3326e-3) (u := 1.3327e-3) (by norm_num)
    (by norm_num) (by norm_num at a ⊢; linarith [a.2]) (by norm_num at a ⊢; linarith [a.1])
  constructor <;> rw [abs_lt] <;> constructor <;> norm_num at a b ⊢ <;> linarith [a.1, a.2, b.1, b.2]

/-- Količina zdravila: a₁ = 100, aₙ₊₁ = 0,5aₙ + 100. -/
noncomputable def odm : ℕ → ℝ
  | 0 => 100
  | n + 1 => 0.5 * odm n + 100

/-- Členi 100, 150, 175, 187,5; L = 0,5L + 100 ⇔ L = 200, in to je res limita.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#farmakokinetika
besedilo: »$100$; $150$; $175$; $187{,}5$ ... Limita iz $L = 0{,}5L + 100$ je $L = 200« -/
theorem farmakokinetika : (odm 0 = 100 ∧ odm 1 = 150 ∧ odm 2 = 175 ∧ odm 3 = 187.5) ∧
    (∀ L : ℝ, L = 0.5 * L + 100 ↔ L = 200) ∧ Gre odm 200 := by
  refine ⟨by norm_num [odm], fun L => by constructor <;> intro h <;> linarith, ?_⟩
  have h : ∀ n, 200 - 100 * (1 / 2 : ℝ) ^ n = odm n := fun n => by
    induction n with
    | zero => norm_num [odm]
    | succ n ih => rw [odm, ← ih, pow_succ]; ring
  have k := ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
    (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 100).const_sub 200
  rw [mul_zero, sub_zero] at k
  exact k.congr h

/-- Člen e₁ = 2.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koraki-1
besedilo: »$n = 1$: $(1 + 1)^1 = 2$.« -/
theorem koraki1 : ((1 : ℝ) + 1) ^ 1 = 2 ∧ ex 1 1 = 2 := by norm_num [ex]

/-- Člen e₂ = 2,25.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koraki-2
besedilo: »$n = 2$: $1{,}5^2 = 2{,}25$.« -/
theorem koraki2 : (1.5 : ℝ) ^ 2 = 2.25 ∧ ex 1 2 = 2.25 := by norm_num [ex]

/-- Člen e₅ = 2,48832.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koraki-5
besedilo: »$n = 5$: $1{,}2^5 = 2{,}48832$.« -/
theorem koraki5 : (1.2 : ℝ) ^ 5 = 2.48832 ∧ ex 1 5 = 2.48832 := by norm_num [ex]

/-- Člen e₁₀ ≈ 2,59374.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koraki-10
besedilo: »$n = 10$: $1{,}1^{10} \approx 2{,}59374$.« -/
theorem koraki10 : |(1.1 : ℝ) ^ 10 - 2.59374| < 0.000005 ∧ ex 1 10 = 1.1 ^ 10 := by norm_num [abs_lt, ex]

/-- Člen e₁₀₀ ≈ 2,70481.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koraki-100
besedilo: »$n = 100$: $1{,}01^{100} \approx 2{,}70481$.« -/
theorem koraki100 : |(1.01 : ℝ) ^ 100 - 2.70481| < 0.000005 ∧ ex 1 100 = 1.01 ^ 100 := by norm_num [abs_lt, ex]

/-- Člen e₁₀₀₀ ≈ 2,71692.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#koraki-1000
besedilo: »$n = 1000$: $1{,}001^{1000} \approx 2{,}71692$.« -/
theorem koraki1000 : |(1.001 : ℝ) ^ 1000 - 2.71692| < 0.000005 ∧ ex 1 1000 = 1.001 ^ 1000 := by
  refine ⟨?_, by unfold ex; congr 1; norm_num⟩
  set_option exponentiation.threshold 2000 in norm_num [abs_lt]

/-- Napaka pri n = 1000 je približno 0,00136; prvih deset členov vrste da napako približno 3·10⁻⁷ in šest pravilnih decimalk.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#hitrost-konvergence
besedilo: »**Hitrost konvergence.** Pri $n = 1000$ je razlika do $e$ še približno $0{,}00136$. Za natančno računanje števila $e$ je zato veliko boljša vrsta $1 + 1 + \frac{1}{2!} + \frac{1}{3!} + \dots$, ki že po desetih členih da šest pravilnih decimalk (napaka je približno $3 \cdot 10^{-7}$).« -/
theorem hitrost : |Real.exp 1 - 1.001 ^ 1000 - 0.00136| < 0.00001 ∧
    |Real.exp 1 - ∑ k ∈ range 10, 1 / (k.factorial : ℝ) - 3e-7| < 0.5e-7 ∧
    2.718281 < Real.exp 1 ∧ Real.exp 1 < 2.718282 ∧ 2.718281 < ∑ k ∈ range 10, 1 / (k.factorial : ℝ) ∧
    ∑ k ∈ range 10, 1 / (k.factorial : ℝ) < 2.718282 := by
  have s : ∑ k ∈ range 10, 1 / (k.factorial : ℝ) = 98641 / 36288 := by
    norm_num [sum_range_succ, Nat.factorial]
  have p : (2.716923 : ℝ) < 1.001 ^ 1000 ∧ (1.001 : ℝ) ^ 1000 < 2.716925 := by
    constructor <;> set_option exponentiation.threshold 2000 in norm_num
  have l := Real.exp_one_gt_d9
  have u := Real.exp_one_lt_d9
  rw [s]
  refine ⟨?_, ?_, by linarith, by linarith, by norm_num, by norm_num⟩
  · obtain ⟨p1, p2⟩ := p
    generalize (1.001 : ℝ) ^ 1000 = y at *
    rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> norm_num at l u ⊢ <;> linarith

/-- Cauchyjevo zaporedje je omejeno in konvergentno.
pomozno -/
theorem cauchy_polnost {a : ℕ → ℝ} (h : CauchySeq a) : (∃ M, ∀ n, |a n| ≤ M) ∧ Konvergira a :=
  ⟨konvergentno_omejeno ((cauchyjev_kriterij a).2 h), (cauchyjev_kriterij a).2 h⟩

/-- Cauchyjevo zaporedje: členi od N v (a_N − 1, a_N + 1), omejenost, konvergentno podzaporedje, ocena z ε/2 in konvergenca (polnost ℝ).
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#cauchyjevo-konvergentno
besedilo: »Cauchyjevo zaporedje je omejeno (za $\varepsilon = 1$ so vsi členi od $N$ naprej v $(a_N - 1, a_N + 1)$). Po Bolzano-Weierstrassovem izreku ima podzaporedje $a_{n_k} \to L$. Za $\varepsilon > 0$ izberemo $N$ iz Cauchyjevega pogoja za $\frac{\varepsilon}{2}$ in $k$ z $n_k \ge N$ in $|a_{n_k} - L| < \frac{\varepsilon}{2}$; za $n \ge N$ je $|a_n - L| \le |a_n - a_{n_k}| + |a_{n_k} - L| < \varepsilon$. Polnost realnih števil je pri tem bistvena.« -/
theorem cauchyjevo_omejeno {a : ℕ → ℝ} (h : CauchySeq a) : (∃ N, ∀ n ≥ N, a n ∈ Set.Ioo (a N - 1) (a N + 1)) ∧
    (∃ M, ∀ n, |a n| ≤ M) ∧ (∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ L, Gre (a ∘ φ) L) ∧
    (∀ (φ : ℕ → ℕ) (L : ℝ), StrictMono φ → Gre (a ∘ φ) L → ∀ ε > 0, ∃ N k, φ k ≥ N ∧ |a (φ k) - L| < ε / 2 ∧
      ∀ n ≥ N, |a n - L| ≤ |a n - a (φ k)| + |a (φ k) - L| ∧ |a n - a (φ k)| + |a (φ k) - L| < ε) ∧ Konvergira a := by
  obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete h
  refine ⟨?_, (cauchy_polnost h).1, ⟨id, strictMono_id, L, hL⟩, fun φ L hφ hφL ε hε => ?_, (cauchy_polnost h).2⟩
  · obtain ⟨N, hN⟩ := Metric.cauchySeq_iff'.1 h 1 one_pos
    refine ⟨N, fun n hn => ?_⟩
    have := abs_lt.1 (Real.dist_eq _ _ ▸ hN n hn)
    exact ⟨by linarith [this.1], by linarith [this.2]⟩
  · obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.1 h (ε / 2) (half_pos hε)
    obtain ⟨K, hK⟩ := Metric.tendsto_atTop.1 hφL (ε / 2) (half_pos hε)
    have hk := hK (max K N) (le_max_left _ _)
    have hn : φ (max K N) ≥ N := (le_max_right _ _).trans (hφ.id_le _)
    rw [Real.dist_eq] at hk
    refine ⟨N, max K N, hn, hk, fun n h' => ⟨abs_sub_le _ _ _, ?_⟩⟩
    have := hN n h' _ hn
    rw [Real.dist_eq] at this
    simp only [Function.comp] at hk
    linarith

example := cauchyjevo_omejeno (a := fun _ => 1) (cauchySeq_const 1)

/-! ## Preveri se -/

/-- (1 + 1/n)²ⁿ = ((1 + 1/n)ⁿ)² → e².
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#kviz-e-kvadrat
besedilo: »$\left(1 + \frac{1}{n}\right)^{2n} = \left[\left(1 + \frac{1}{n}\right)^n\right]^2 \to e^2$« -/
theorem kviz_e : (∀ n : ℕ, (1 + 1 / (n : ℝ)) ^ (2 * n) = ((1 + 1 / (n : ℝ)) ^ n) ^ 2) ∧
    Gre (fun n => (1 + 1 / (n : ℝ)) ^ (2 * n)) (Real.exp 1 ^ 2) := by
  have h : ∀ n : ℕ, (1 + 1 / (n : ℝ)) ^ (2 * n) = ((1 + 1 / (n : ℝ)) ^ n) ^ 2 := fun n => by
    rw [← pow_mul, mul_comm]
  exact ⟨h, ((ex_limita 1).pow 2).congr fun n => (h n).symm⟩

/-- Deljenje z n³ in limita 0.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#kviz-stopnji
besedilo: »po deljenju z $n^3$ dobimo $\frac{1/n + 1/n^3}{2 - 1/n^2} \to \frac{0}{2} = 0$.« -/
theorem kviz_stopnji : (∀ n : ℕ, 1 ≤ n → ((n : ℝ) ^ 2 + 1) / (2 * (n : ℝ) ^ 3 - n) =
      (1 / (n : ℝ) + 1 / (n : ℝ) ^ 3) / (2 - 1 / (n : ℝ) ^ 2)) ∧
    Gre (fun n => ((n : ℝ) ^ 2 + 1) / (2 * (n : ℝ) ^ 3 - n)) (0 / 2) ∧ (0 : ℝ) / 2 = 0 := by
  have h : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) ^ 2 + 1) / (2 * (n : ℝ) ^ 3 - n) =
      (1 / (n : ℝ) + 1 / (n : ℝ) ^ 3) / (2 - 1 / (n : ℝ) ^ 2) := fun n hn => by
    have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have h1 : 2 * (n : ℝ) ^ 3 - n ≠ 0 := by nlinarith [mul_pos (by linarith : (0 : ℝ) < n) (by linarith : (0 : ℝ) < n)]
    have h2 : (n : ℝ) ≠ 0 := by linarith
    have e1 : (1 / (n : ℝ) + 1 / (n : ℝ) ^ 3) = ((n : ℝ) ^ 2 + 1) / (n : ℝ) ^ 3 := by field_simp
    have e2 : (2 - 1 / (n : ℝ) ^ 2) = (2 * (n : ℝ) ^ 3 - n) / (n : ℝ) ^ 3 := by field_simp
    rw [e1, e2, div_div_div_cancel_right₀ (pow_ne_zero 3 h2)]
  refine ⟨h, ?_, by norm_num⟩
  have c3 : Gre (fun n => 1 / (n : ℝ) ^ 3) 0 :=
    tendsto_const_nhds.div_atTop ((tendsto_pow_atTop three_ne_zero).comp tendsto_natCast_atTop_atTop)
  have := ((nic2 1).1.add c3).div ((nic2 1).2.const_sub 2) (by norm_num)
  rw [add_zero, sub_zero] at this
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn using (h n hn).symm

example := kviz_stopnji.1 1 le_rfl

/-- aₙ = n narašča in gre proti ∞, zato ne konvergira.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#kviz-monotonost
besedilo: »Monotonost sama ne zadošča, potrebna je še omejenost: $a_n = n$ narašča in gre proti $\infty$.« -/
theorem kviz_monotonost : (StrictMono fun n : ℕ => (n : ℝ)) ∧ Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop ∧
    ¬ Konvergira fun n => (n : ℝ) := ⟨Nat.strictMono_cast, divergenca.1, divergenca.2.1⟩

/-- (−1)ⁿ je omejeno in ne konvergira; n je monotono in ne konvergira.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#kviz-protiprimera
besedilo: »Protiprimera za drugo in tretjo trditev sta $(-1)^n$ (omejeno, ne konvergira) in $a_n = n$ (monotono, ne konvergira).« -/
theorem kviz_protiprimera : ((∃ M : ℝ, ∀ n : ℕ, |(-1 : ℝ) ^ n| ≤ M) ∧ ¬ Konvergira fun n => (-1 : ℝ) ^ n) ∧
    (Monotone fun n : ℕ => (n : ℝ)) ∧ ¬ Konvergira fun n => (n : ℝ) :=
  ⟨obrat_ne_velja, Nat.mono_cast, divergenca.2.1⟩

/-- Zaporedje iz kviza: a₁ = 2, aₙ₊₁ = 0,5aₙ + 3 (indeks teče od 0). -/
noncomputable def kvizR : ℕ → ℝ
  | 0 => 2
  | n + 1 => 0.5 * kvizR n + 3

/-- Zaporedje a₁ = 2, aₙ₊₁ = 0,5aₙ + 3 res gre proti 6; L = 0,5L + 3 ⇔ 0,5L = 3 ⇔ L = 6.
trditev: UNI-ULFKKT-MAT/zaporedja-in-limite#kviz-rekurzija
besedilo: »Iz $L = 0{,}5L + 3$ sledi $0{,}5L = 3$, torej $L = 6$.« -/
theorem kviz_rekurzija : (kvizR 0 = 2 ∧ ∀ n, kvizR (n + 1) = 0.5 * kvizR n + 3) ∧ Gre kvizR 6 ∧
    ∀ L : ℝ, (L = 0.5 * L + 3 ↔ 0.5 * L = 3) ∧ (0.5 * L = 3 ↔ L = 6) := by
  have c (n : ℕ) : kvizR n = 6 - 4 * 0.5 ^ n := by
    induction n with
    | zero => norm_num [kvizR]
    | succ n ih => rw [kvizR, ih, pow_succ]; ring
  refine ⟨⟨by rw [kvizR], fun n => by rw [kvizR]⟩, ?_, fun L => by constructor <;> constructor <;> intro h <;> linarith⟩
  have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (0.5 : ℝ)) (by norm_num) (by norm_num)).const_mul 4).const_sub 6
  simpa [Gre, funext c] using this

end Evklid.Lekcije.UNI_ULFKKT_MAT.ZaporedjaInLimite
