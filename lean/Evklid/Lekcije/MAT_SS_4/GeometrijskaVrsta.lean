/-
vir: content/lessons/MAT-SS-4/geometrijska-vrsta.md
sha256: ebfe108576ce24f4c600c9caf0609fc586a697c4bbf556b3cbda286ccf1d4f37
Model: S a₁ q n = Sₙ = a₁ + a₁q + … + a₁qⁿ⁻¹; vsota vrste je limita teh delnih vsot. Decimalno število s števkami d₀, d₁, …
  za vejico je limita vsot ∑ dₖ/10ᵏ⁺¹ (`dec`). Enote (m, s) so izpuščene. Kjer lekcija pri »konvergira natanko tedaj, ko
  je |q| < 1« in »sicer divergira« pogoja a₁ ≠ 0 ne ponovi, ga ima izrek v predpostavki.
Ni v Leanu: definiciji vrste in vsote, besedila nalog, vprašanja in navodila (»izračunaj S in okrajšaj«);
  zgodovina (Zenon, Arhimed); simulacija; modeliranje zgodb (Ahil in želva, žoga,
  čokolada): dokazani so računi in vsote vrst, ne to, da opisujejo gibanje; trditev »prava žoga
  obmiruje po končno mnogo odbojih« (fizika); zaokrožitve (t ≈ 11,1 s, napaka ≈ 0,0011 m, ≈ 11,4) so
  dokazane kot meje; definicije (vrsta, delna vsota) niso trditve; točkovanje.
  Vrsta a₁ + a₁q + … je zapisana z delnimi vsotami Sₙ = ∑_{k<n} a₁qᵏ, »konvergira« pa pomeni, da ima
  (Sₙ) limito, kot v lekciji.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.GeometrijskaVrsta

open Filter Topology Finset

/-- n-ta delna vsota geometrijske vrste: Sₙ = a₁ + a₁q + … + a₁qⁿ⁻¹. -/
noncomputable def S (a₁ q : ℝ) (n : ℕ) : ℝ := ∑ k ∈ range n, a₁ * q ^ k

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem S_succ (a₁ q : ℝ) (n : ℕ) : S a₁ q (n + 1) = S a₁ q n + a₁ * q ^ n := by
  simp [S, sum_range_succ]

/-! ## Razlaga -/

/-- Ahilovi odseki: ko Ahil (10 m/s) preteče odsek aₖ v času aₖ/10, želva (1 m/s) prehodi 1·aₖ/10, kar je naslednji odsek.
Zato je vsak odsek desetina prejšnjega, količnik je 1/10 in aₖ₊₁ = 100·(1/10)ᵏ.
trditev: MAT-SS-4/geometrijska-vrsta#ahil-odseki
besedilo: »Vsak naslednji odsek je desetina prejšnjega. Ahilovi odseki so torej geometrijsko zaporedje s prvim členom $a_1 = 100\,\mathrm{m}$ in količnikom $q = \frac{1}{10}$« -/
theorem ahil_odseki (a : ℕ → ℝ) (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = 1 * (a n / 10)) :
    (∀ n, 1 ≤ n → a (n + 1) = a n / 10 ∧ a (n + 1) / a n = 1 / 10) ∧ ∀ k, a (k + 1) = 100 * (1 / 10) ^ k := by
  have e : ∀ k, a (k + 1) = 100 * (1 / 10) ^ k := fun k => by
    induction k with
    | zero => simpa using h1
    | succ k ih => rw [h (k + 1) (by omega), ih, pow_succ]; ring
  refine ⟨fun n hn => ?_, e⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have p : a (k + 1) ≠ 0 := by rw [e]; positivity
  exact ⟨by rw [h _ hn]; ring, by rw [h _ hn]; field_simp⟩
/-- Predpostavke trditve `ahil_odseki` se dajo izpolniti (aₙ = 1000·(1/10)ⁿ). -/
example := ahil_odseki (fun n => 1000 * (1 / 10) ^ n) (by norm_num) (fun n _ => by simp only [pow_succ]; ring)

/-- Razlaga, Ahil: a₁ = 100, q = 1/10: odseki 100, 10, 1, 0,1, 0,01 in delne vsote 100, 110, 111,
111,1, 111,11.
trditev: MAT-SS-4/geometrijska-vrsta#ahil-tabela
besedilo: »| 1 | 100 | 100 | | 2 | 10 | 110 | | 3 | 1 | 111 | | 4 | 0,1 | 111,1 | | 5 | 0,01 | 111,11 |« -/
theorem ahil_tabela :
    (List.range 5).map (fun k => (100 : ℝ) * (1 / 10) ^ k) = [100, 10, 1, 0.1, 0.01] ∧
    S 100 (1 / 10) 1 = 100 ∧ S 100 (1 / 10) 2 = 110 ∧ S 100 (1 / 10) 3 = 111 ∧
    S 100 (1 / 10) 4 = 111.1 ∧ S 100 (1 / 10) 5 = 111.11 := by
  refine ⟨by norm_num [List.range_succ], ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]

/-- Razlaga, »Premisli«: nobena delna vsota ne preseže 112, ker so vse manjše od 1000/9 = 111,1̄ < 112.
trditev: MAT-SS-4/geometrijska-vrsta#ahil-112
besedilo: »Vsak nov odsek doda le enico na naslednjem decimalnem mestu: $111{,}1$; $111{,}11$; $111{,}111$ … Vse te vsote so manjše od $111{,}\overline{1}$, to pa je manj kot $112$.« -/
theorem ahil_112 (n : ℕ) : S 100 (1 / 10) n < 1000 / 9 ∧ (1000 / 9 : ℝ) < 112 := by
  refine ⟨?_, by norm_num⟩
  have : S 100 (1 / 10) n = 1000 / 9 - 1000 / 9 * (1 / 10) ^ n := by
    induction n with
    | zero => simp [S]
    | succ n ih => rw [S_succ, ih, pow_succ]; ring
  rw [this]
  have : (0 : ℝ) < (1 / 10) ^ n := by positivity
  linarith

/-- Razlaga, gibanje: 10t = 100 + t ⇔ t = 100/9 (≈ 11,1 s); takrat Ahil preteče 10·100/9 = 1000/9 m.
trditev: MAT-SS-4/geometrijska-vrsta#ahil-gibanje
besedilo: »Ahil jo ujame, ko je $10t = 100 + t$, torej pri $t = \frac{100}{9}\,\mathrm{s} \approx 11{,}1\,\mathrm{s}$. Takrat je pretekel $\frac{1000}{9}\,\mathrm{m} = 111{,}\overline{1}\,\mathrm{m}$.« -/
theorem ahil_gibanje (t : ℝ) :
    (10 * t = 100 + t ↔ t = 100 / 9) ∧ (10 : ℝ) * (100 / 9) = 1000 / 9 ∧
    (11.05 ≤ (100 / 9 : ℝ) ∧ (100 / 9 : ℝ) < 11.15) := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; ring⟩, by norm_num, by norm_num⟩

/-- Od primera k formuli: za q ≠ 1 je Sₙ = a₁(qⁿ − 1)/(q − 1) = a₁(1 − qⁿ)/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#s-formula
besedilo: »Za $q \ne 1$ je $n$-ta delna vsota geometrijske vrste $S_n = a_1 \cdot \dfrac{1 - q^n}{1 - q}$.« -/
theorem S_formula (a₁ q : ℝ) (hq : q ≠ 1) (n : ℕ) :
    S a₁ q n = a₁ * ((q ^ n - 1) / (q - 1)) ∧
    a₁ * ((q ^ n - 1) / (q - 1)) = a₁ * ((1 - q ^ n) / (1 - q)) := by
  refine ⟨by rw [S, ← mul_sum, geom_sum_eq hq], ?_⟩
  have h1 : q - 1 ≠ 0 := sub_ne_zero.mpr hq
  have h2 : 1 - q ≠ 0 := sub_ne_zero.mpr (Ne.symm hq)
  field_simp; ring

/-- Predpostavke trditev `S_formula`, `negativna` in `napaka_delne` se dajo izpolniti (q = 1/2, n = 1). -/
example : (1 / 2 : ℝ) ≠ 1 ∧ |(1 / 2 : ℝ)| < 1 ∧ 1 ≤ (1:ℕ) := by norm_num [abs_of_pos]
/-- Predpostavke trditve `S_formula` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 / 2 : ℝ) ≠ 1 ∧ |(1 / 2 : ℝ)| < 1 ∧ 1 ≤ (1:ℕ) := by norm_num [abs_of_pos]
  S_formula (hq := w.1)

/-- Od primera k formuli, povzetek: Sₙ = a₁·(1 − qⁿ)/(1 − q) za q ≠ 1 (torej tudi za vsak |q| < 1).
trditev: MAT-SS-4/geometrijska-vrsta#s-formula-minus
besedilo: »$$S_n = a_1 \cdot \frac{1 - q^n}{1 - q}$$« -/
theorem S_formula_minus (a₁ q : ℝ) (hq : q ≠ 1) (n : ℕ) : S a₁ q n = a₁ * ((1 - q ^ n) / (1 - q)) :=
  (S_formula a₁ q hq n).1.trans (S_formula a₁ q hq n).2
/-- Predpostavka trditve `S_formula_minus` se da izpolniti (Ahil: a₁ = 100, q = 1/10, n = 5). -/
example := S_formula_minus 100 (1 / 10) (by norm_num) 5

/-- Od primera k formuli: pri |q| < 1 in n ≥ 1 sta števec qⁿ − 1 in imenovalec q − 1 negativna.
trditev: MAT-SS-4/geometrijska-vrsta#negativna
besedilo: »Pri $|q| < 1$ sta števec in imenovalec negativna,« -/
theorem negativna (q : ℝ) (hq : |q| < 1) (n : ℕ) (hn : 1 ≤ n) : q ^ n - 1 < 0 ∧ q - 1 < 0 := by
  have h1 : |q ^ n| < 1 := by
    rw [abs_pow]; exact pow_lt_one₀ (abs_nonneg q) hq (by omega)
  exact ⟨by linarith [le_abs_self (q ^ n)], by linarith [le_abs_self q]⟩
/-- Predpostavke trditve `negativna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 / 2 : ℝ) ≠ 1 ∧ |(1 / 2 : ℝ)| < 1 ∧ 1 ≤ (1:ℕ) := by norm_num [abs_of_pos]
  negativna (hq := w.2.1) (hn := w.2.2)

/-- Od primera k formuli: pri |q| < 1 gre qⁿ proti 0.
trditev: MAT-SS-4/geometrijska-vrsta#pot-nic
besedilo: »Če je $|q| < 1$, gre $q^n$ proti $0$, ko gre $n$ proti neskončnosti.« -/
theorem pot_nic (q : ℝ) (hq : |q| < 1) : Tendsto (fun n : ℕ => q ^ n) atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_abs_lt_one hq

/-- Vsota geometrijske vrste: pri |q| < 1 delne vsote konvergirajo k S = a₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#vsota
besedilo: »Tako dobimo vsoto geometrijske vrste: $$S = \frac{a_1}{1 - q}, \qquad |q| < 1$$« -/
theorem vsota (a₁ q : ℝ) (hq : |q| < 1) : Tendsto (S a₁ q) atTop (𝓝 (a₁ / (1 - q))) := by
  have := ((hasSum_geometric_of_abs_lt_one hq).mul_left a₁).tendsto_sum_nat
  rw [div_eq_mul_inv]
  exact this

/-- Če je |q| < 1 in a₁/(1 − q) = L, gredo delne vsote proti L.
pomozno -/
theorem vsota_je (a₁ q L : ℝ) (hq : |q| < 1) (h : a₁ / (1 - q) = L) : Tendsto (S a₁ q) atTop (𝓝 L) := h ▸ vsota a₁ q hq

/-- Vsota geometrijske vrste: pri |q| < 1 je edina limita delnih vsot S = a₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#vsota-iff
besedilo: »$$S = \frac{a_1}{1 - q}, \qquad |q| < 1$$« -/
theorem vsota_iff (a₁ q L : ℝ) (hq : |q| < 1) : Tendsto (S a₁ q) atTop (𝓝 L) ↔ L = a₁ / (1 - q) :=
  ⟨fun h => tendsto_nhds_unique h (vsota a₁ q hq), fun h => h ▸ vsota a₁ q hq⟩
/-- Predpostavka trditve `vsota_iff` se da izpolniti (a₁ = 6, q = 1/3, L = 9). -/
example := vsota_iff 6 (1 / 3) 9 (by rw [abs_lt]; norm_num)

/-- Ahil: delne vsote gredo proti 100/(1 − 0,1) = 1000/9.
trditev: MAT-SS-4/geometrijska-vrsta#ahil-vsota
besedilo: »delne vsote pa proti $\frac{100}{1 - 0{,}1} = \frac{1000}{9}$.« -/
theorem ahil_vsota : Tendsto (S 100 (1 / 10)) atTop (𝓝 (1000 / 9)) := by
  have := vsota 100 (1 / 10) (by rw [abs_of_pos (by norm_num)]; norm_num)
  convert this using 2; norm_num

/-- Kdaj vrsta divergira, »Premisli« in »Bolj natančno«: zaporedni delni vsoti se razlikujeta za člen
(Sₙ₊₁ − Sₙ = a₁qⁿ); pri |q| ≥ 1 je vsak člen po absolutni vrednosti vsaj |a₁|.
trditev: MAT-SS-4/geometrijska-vrsta#razlika-clen
besedilo: »Zaporedni delni vsoti se razlikujeta za cel člen: $S_n - S_{n-1} = a_n$. Pri $|q| \ge 1$ je vsak člen po absolutni vrednosti vsaj $|a_1|$.« -/
theorem razlika_clen (a₁ q : ℝ) (hq : 1 ≤ |q|) (n : ℕ) :
    S a₁ q (n + 1) - S a₁ q n = a₁ * q ^ n ∧ |a₁| ≤ |a₁ * q ^ n| := by
  refine ⟨by rw [S_succ]; ring, ?_⟩
  rw [abs_mul, abs_pow]
  exact le_mul_of_one_le_right (abs_nonneg _) (one_le_pow₀ hq)
/-- Predpostavka trditve `razlika_clen` se da izpolniti (q = 1). -/
example : 1 ≤ |(1:ℝ)| := by norm_num
/-- Predpostavke trditve `razlika_clen` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ |(1:ℝ)| := by norm_num
  razlika_clen (hq := w)

/-- Vrsta konvergira natanko tedaj, ko je |q| < 1 (pri a₁ ≠ 0). Smer ⇒ je dokaz iz »Bolj natančno«:
če Sₙ → S, gredo členi a₁qⁿ = Sₙ₊₁ − Sₙ proti 0, pri |q| ≥ 1 pa je |a₁qⁿ| ≥ |a₁| > 0.
trditev: MAT-SS-4/geometrijska-vrsta#konvergira-iff
besedilo: »Vrsta z $a_1 \ne 0$ torej konvergira natanko tedaj, ko je $|q| < 1$.« -/
theorem konvergira_iff (a₁ q : ℝ) (ha : a₁ ≠ 0) :
    (∃ L, Tendsto (S a₁ q) atTop (𝓝 L)) ↔ |q| < 1 := by
  constructor
  · rintro ⟨L, hL⟩
    by_contra hq
    replace hq := not_lt.mp hq
    have t1 : Tendsto (fun n => S a₁ q (n + 1)) atTop (𝓝 L) := (tendsto_add_atTop_iff_nat 1).2 hL
    have t : Tendsto (fun n => a₁ * q ^ n) atTop (𝓝 0) := by
      have := t1.sub hL
      rw [sub_self] at this
      exact this.congr (fun n => (razlika_clen a₁ q hq n).1)
    have ta : Tendsto (fun n => |a₁ * q ^ n|) atTop (𝓝 0) := by simpa using t.abs
    have hpos : 0 < |a₁| := abs_pos.mpr ha
    have ev := ta.eventually (gt_mem_nhds hpos)
    obtain ⟨N, hN⟩ := eventually_atTop.1 ev
    have := (razlika_clen a₁ q hq N).2
    linarith [hN N le_rfl]
  · intro hq; exact ⟨_, vsota a₁ q hq⟩

/-- Predpostavka a₁ ≠ 0 trditve `konvergira_iff` se da izpolniti (npr. a₁ = 1, q = 1/2).
Trditve: `pot_nic`, `vsota` in `qn_dokaz` (|q| < 1). -/
example : ∃ a₁ q : ℝ, a₁ ≠ 0 ∧ |q| < 1 := ⟨1, 1 / 2, one_ne_zero, by norm_num [abs_of_pos]⟩
/-- Predpostavke trditve `konvergira_iff` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a₁ q : ℝ, a₁ ≠ 0 ∧ |q| < 1 := ⟨1, 1 / 2, one_ne_zero, by norm_num [abs_of_pos]⟩
  (fun _ => trivial) (konvergira_iff (a₁ := w.choose) (q := w.choose_spec.choose) (ha := w.choose_spec.choose_spec.1))
/-- Predpostavke trditve `vsota` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a₁ q : ℝ, a₁ ≠ 0 ∧ |q| < 1 := ⟨1, 1 / 2, one_ne_zero, by norm_num [abs_of_pos]⟩
  (fun _ => trivial) (vsota (a₁ := w.choose) (q := w.choose_spec.choose) (hq := w.choose_spec.choose_spec.2))
/-- Predpostavke trditve `pot_nic` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a₁ q : ℝ, a₁ ≠ 0 ∧ |q| < 1 := ⟨1, 1 / 2, one_ne_zero, by norm_num [abs_of_pos]⟩
  (fun _ => trivial) (pot_nic (q := w.choose_spec.choose) (hq := w.choose_spec.choose_spec.2))

/-- Kdaj vrsta divergira: pri |q| ≥ 1 in a₁ ≠ 0 delne vsote nimajo limite.
trditev: MAT-SS-4/geometrijska-vrsta#ni-vsote
besedilo: »Pri $|q| \ge 1$ (in $a_1 \ne 0$) vsote ni:« -/
theorem ni_vsote (a₁ q : ℝ) (ha : a₁ ≠ 0) (hq : 1 ≤ |q|) : ¬ ∃ L, Tendsto (S a₁ q) atTop (𝓝 L) := by
  rw [konvergira_iff a₁ q ha]; exact not_lt.2 hq
/-- Predpostavke trditve `ni_vsote` se dajo izpolniti (a₁ = 1, q = 2). -/
example := ni_vsote 1 2 one_ne_zero (by norm_num)

/-- Pri a₁ > 0 in q ≥ 1 delne vsote rastejo čez vse meje, ker je Sₙ ≥ n·a₁.
pomozno -/
theorem raste (a₁ q : ℝ) (ha : 0 < a₁) (hq : 1 ≤ q) : Tendsto (S a₁ q) atTop atTop := by
  have h : ∀ n : ℕ, (n : ℝ) * a₁ ≤ S a₁ q n := fun n => by
    induction n with
    | zero => simp [S]
    | succ n ih =>
      have := le_mul_of_one_le_right ha.le (one_le_pow₀ hq (n := n))
      rw [S_succ]; push_cast; linarith
  exact tendsto_atTop_mono h (tendsto_natCast_atTop_atTop.atTop_mul_const ha)

/-- Delna vsota pri q = 1: Sₙ = 5n.
pomozno -/
theorem divergenca_primeri_1 (n : ℕ) : S 5 1 n = 5 * n := by simp [S]; ring

/-- Divergenca, q = 1: vrsta 5 + 5 + 5 + … ima Sₙ = 5n, kar gre čez vse meje.
trditev: MAT-SS-4/geometrijska-vrsta#divergenca-1
besedilo: »$q = 1$: $5 + 5 + 5 + \dots$ ima $S_n = 5n$, kar raste čez vse meje.« -/
theorem divergenca_1 : (∀ n : ℕ, S 5 1 n = 5 * n) ∧ Tendsto (fun n : ℕ => 5 * (n : ℝ)) atTop atTop ∧
    Tendsto (S 5 1) atTop atTop := by
  have e : ∀ n : ℕ, S 5 1 n = 5 * n := divergenca_primeri_1
  have t := raste 5 1 (by norm_num) le_rfl
  exact ⟨e, t.congr e, t⟩

/-- Divergenca, q > 1: delne vsote 2ⁿ − 1 vrste 1 + 2 + 4 + 8 + … gredo čez vse meje in od n = 5 naprej presežejo 5n.
trditev: MAT-SS-4/geometrijska-vrsta#divergenca-2
besedilo: »$q > 1$: pri $1 + 2 + 4 + 8 + \dots$ delne vsote rastejo še hitreje.« -/
theorem divergenca_2 : (∀ n : ℕ, S 1 2 n = 2 ^ n - 1) ∧ Tendsto (S 1 2) atTop atTop ∧
    ∀ n : ℕ, 5 ≤ n → S 5 1 n < S 1 2 n := by
  have e : ∀ n : ℕ, S 1 2 n = 2 ^ n - 1 := fun n => by rw [(S_formula 1 2 (by norm_num) n).1]; norm_num
  refine ⟨e, raste 1 2 one_pos (by norm_num), fun n hn => ?_⟩
  rw [divergenca_primeri_1, e]
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have : (5 : ℝ) ≤ n := by exact_mod_cast hn
    push_cast; rw [pow_succ]; linarith
/-- Predpostavka trditve `divergenca_2` se da izpolniti (n = 5). -/
example := divergenca_2.2.2 5 le_rfl

/-- Divergenca, q = −1: delne vsote vrste 1 − 1 + 1 − … so izmenično 1 (lihi n) in 0 (sodi n) in nimajo limite.
trditev: MAT-SS-4/geometrijska-vrsta#divergenca-minus1
besedilo: »$q = -1$: pri $1 - 1 + 1 - 1 + \dots$ delne vsote skačejo $1, 0, 1, 0, \dots$ in se ne ustalijo.« -/
theorem divergenca_minus1 : (∀ n : ℕ, S 1 (-1) (2 * n + 1) = 1 ∧ S 1 (-1) (2 * n + 2) = 0) ∧
    ¬ ∃ L, Tendsto (S 1 (-1)) atTop (𝓝 L) := by
  refine ⟨fun n => ?_, ni_vsote 1 (-1) one_ne_zero (by norm_num)⟩
  rw [(S_formula 1 (-1) (by norm_num) _).1, (S_formula 1 (-1) (by norm_num) _).1, pow_add, pow_add, pow_mul]
  norm_num

/-- Divergenca, q < −1 (a₁ ≠ 0): vsak člen je po absolutni vrednosti večji od prejšnjega; koraka delnih vsot Sₙ₊₁ − Sₙ in
Sₙ₊₂ − Sₙ₊₁ imata nasprotna predznaka (gor in dol), drugi pa je po absolutni vrednosti večji.
trditev: MAT-SS-4/geometrijska-vrsta#divergenca-pod-minus1
besedilo: »$q < -1$: členi so po absolutni vrednosti vse večji, delne vsote skačejo vse dlje gor in dol.« -/
theorem divergenca_pod_minus1 (a₁ q : ℝ) (ha : a₁ ≠ 0) (hq : q < -1) (n : ℕ) :
    |a₁ * q ^ n| < |a₁ * q ^ (n + 1)| ∧ (S a₁ q (n + 2) - S a₁ q (n + 1)) * (S a₁ q (n + 1) - S a₁ q n) < 0 ∧
    |S a₁ q (n + 1) - S a₁ q n| < |S a₁ q (n + 2) - S a₁ q (n + 1)| := by
  have hx : a₁ * q ^ n ≠ 0 := mul_ne_zero ha (pow_ne_zero _ (by linarith))
  have e : a₁ * q ^ (n + 1) = q * (a₁ * q ^ n) := by rw [pow_succ]; ring
  have k : |a₁ * q ^ n| < |a₁ * q ^ (n + 1)| := by
    have h1 : 1 < |q| := by rw [abs_of_neg (by linarith)]; linarith
    rw [e, abs_mul q]
    exact lt_mul_of_one_lt_left (abs_pos.2 hx) h1
  have d1 : S a₁ q (n + 1) - S a₁ q n = a₁ * q ^ n := by rw [S_succ]; ring
  have d2 : S a₁ q (n + 2) - S a₁ q (n + 1) = a₁ * q ^ (n + 1) := by rw [S_succ a₁ q (n + 1)]; ring
  rw [d1, d2]
  refine ⟨k, ?_, k⟩
  rw [e, mul_assoc]
  exact mul_neg_of_neg_of_pos (by linarith) (mul_self_pos.2 hx)
/-- Predpostavki trditve `divergenca_pod_minus1` se dajo izpolniti (a₁ = 12, q = −3/2). -/
example := divergenca_pod_minus1 12 (-3 / 2) (by norm_num) (by norm_num) 0

/-- Kdaj vrsta divergira: q = 1: 5 + 5 + … ima Sₙ = 5n; q > 1: 1 + 2 + 4 + … ima Sₙ = 2ⁿ − 1 ≥ n;
q = −1: 1 − 1 + 1 − … ima delne vsote 1, 0, 1, 0.
trditev: MAT-SS-4/geometrijska-vrsta#divergenca-primeri
besedilo: »$q = 1$: $5 + 5 + 5 + \dots$ ima $S_n = 5n$, kar raste čez vse meje. - $q > 1$: pri $1 + 2 + 4 + 8 + \dots$ delne vsote rastejo še hitreje. - $q = -1$: pri $1 - 1 + 1 - 1 + \dots$ delne vsote skačejo $1, 0, 1, 0, \dots$ in se ne ustalijo.« -/
theorem divergenca_primeri (n : ℕ) :
    S 5 1 n = 5 * n ∧ S 1 2 n = 2 ^ n - 1 ∧ (n : ℝ) ≤ S 1 2 n ∧
    (S 1 (-1) 1 = 1 ∧ S 1 (-1) 2 = 0 ∧ S 1 (-1) 3 = 1 ∧ S 1 (-1) 4 = 0) := by
  have h2 : S 1 2 n = 2 ^ n - 1 := by rw [(S_formula 1 2 (by norm_num) n).1]; norm_num
  refine ⟨by simp [S]; ring, h2, ?_, ?_⟩
  · have : n + 1 ≤ 2 ^ n := Nat.lt_two_pow_self
    have : (n : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast this
    rw [h2]; linarith
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]

/-- Simulacija: a₁ = 1, q = 0,5 ⇒ vsota 2; q = −0,5 ⇒ vsota 2/3; q = 1,1 ⇒ ne konvergira.
trditev: MAT-SS-4/geometrijska-vrsta#simulacija
besedilo: »Pri $q = 0{,}5$ se od spodaj bližajo vsoti $2$. Pri $q = -0{,}5$ skačejo nad in pod vsoto $\frac{2}{3}$, a vedno bliže. Pri $q = 1{,}1$ rastejo brez meje.« -/
theorem simulacija :
    Tendsto (S 1 0.5) atTop (𝓝 2) ∧ Tendsto (S 1 (-0.5)) atTop (𝓝 (2 / 3)) ∧
    ¬ ∃ L, Tendsto (S 1 1.1) atTop (𝓝 L) := by
  refine ⟨?_, ?_, ?_⟩
  · convert vsota 1 0.5 (by rw [abs_of_pos (by norm_num)]; norm_num) using 2; norm_num
  · convert vsota 1 (-0.5) (by rw [abs_of_neg (by norm_num)]; norm_num) using 2; norm_num
  · rw [konvergira_iff 1 1.1 one_ne_zero, abs_of_pos (by norm_num)]; norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, obrazca: v geometrijski vrsti (a₁, q ≠ 0; členi aₙ = a₁·qⁿ⁻¹) je q = a₂/a₁ in pri |q| < 1 gredo delne vsote
proti a₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#primer1-obrazca
besedilo: »$q = \dfrac{a_2}{a_1}$; za $|q| < 1$: $S = \dfrac{a_1}{1 - q}$« -/
theorem primer1_obrazca (a : ℕ → ℝ) (q : ℝ) (h1 : a 1 ≠ 0) (h : ∀ k, a (k + 1) = a 1 * q ^ k) :
    q = a 2 / a 1 ∧ (|q| < 1 → Tendsto (fun n => ∑ k ∈ range n, a (k + 1)) atTop (𝓝 (a 1 / (1 - q)))) := by
  refine ⟨by rw [h 1]; field_simp, fun hq => ?_⟩
  exact (vsota (a 1) q hq).congr fun n => sum_congr rfl fun k _ => (h k).symm
/-- Predpostavke trditve `primer1_obrazca` se dajo izpolniti (6 + 2 + 2/3 + …). -/
example := (primer1_obrazca (fun n => 6 * (1 / 3) ^ (n - 1)) (1 / 3) (by norm_num) (fun k => by norm_num)).2
  (by rw [abs_lt]; norm_num)

/-- Primer 1, korak 1: q = 2/6 = 1/3; tudi (2/3) : 2 = 1/3 in (2/9) : (2/3) = 1/3; členi so 6·(1/3)ᵏ.
trditev: MAT-SS-4/geometrijska-vrsta#primer1-kolicnik
besedilo: »Količnik: $q = \dfrac{2}{6} = \dfrac{1}{3}$. Enak količnik dobimo tudi iz $a_3 : a_2$ in $a_4 : a_3$, zato je vrsta res geometrijska.« -/
theorem primer1_kolicnik : ((2 : ℝ) / 6 = 1 / 3 ∧ (2 / 3 : ℝ) / 2 = 1 / 3 ∧ (2 / 9 : ℝ) / (2 / 3) = 1 / 3) ∧
    (List.range 4).map (fun k => (6 : ℝ) * (1 / 3) ^ k) = [6, 2, 2 / 3, 2 / 9] := by
  norm_num [List.range_succ]

/-- Primer 1, korak 2: |q| = 1/3 < 1, zato vrsta konvergira.
trditev: MAT-SS-4/geometrijska-vrsta#primer1-konvergira
besedilo: »Ker je $|q| = \frac{1}{3} < 1$, vrsta konvergira.« -/
theorem primer1_konvergira : |(1 / 3 : ℝ)| = 1 / 3 ∧ (1 / 3 : ℝ) < 1 ∧ ∃ L, Tendsto (S 6 (1 / 3)) atTop (𝓝 L) :=
  ⟨abs_of_pos (by norm_num), by norm_num, 9, vsota_je _ _ _ (by rw [abs_lt]; norm_num) (by norm_num)⟩

/-- Primer 1, korak 3: S = 6/(1 − 1/3) = 6/(2/3) = 9, in to je limita delnih vsot.
trditev: MAT-SS-4/geometrijska-vrsta#primer1-vsota
besedilo: »$S = \dfrac{6}{1 - \frac{1}{3}} = \dfrac{6}{\frac{2}{3}} = 9$.« -/
theorem primer1_vsota : (6 : ℝ) / (1 - 1 / 3) = 6 / (2 / 3) ∧ (6 : ℝ) / (2 / 3) = 9 ∧
    Tendsto (S 6 (1 / 3)) atTop (𝓝 (6 / (1 - 1 / 3))) :=
  ⟨by norm_num, by norm_num, vsota _ _ (by rw [abs_lt]; norm_num)⟩

/-- Primer 2, obrazec: vrsta z a₁ ≠ 0 konvergira natanko pri |q| < 1; takrat je vsota a₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#primer2-obrazec
besedilo: »vrsta konvergira natanko tedaj, ko je $|q| < 1$; takrat je $S = \dfrac{a_1}{1 - q}$« -/
theorem primer2_obrazec (a₁ q : ℝ) (ha : a₁ ≠ 0) :
    ((∃ L, Tendsto (S a₁ q) atTop (𝓝 L)) ↔ |q| < 1) ∧ (|q| < 1 → Tendsto (S a₁ q) atTop (𝓝 (a₁ / (1 - q)))) :=
  ⟨konvergira_iff a₁ q ha, vsota a₁ q⟩
/-- Predpostavki trditve `primer2_obrazec` se dajo izpolniti (a₁ = 12, q = −1/2). -/
example := (primer2_obrazec 12 (-1 / 2) (by norm_num)).2 (by rw [abs_lt]; norm_num)

/-- Primer 1: 6 + 2 + 2/3 + 2/9 + …: q = 2/6 = 1/3 (enako a₃/a₂ in a₄/a₃), |q| < 1,
S = 6/(1 − 1/3) = 6/(2/3) = 9.
trditev: MAT-SS-4/geometrijska-vrsta#primer1
besedilo: »Odgovor: vrsta konvergira, njena vsota je $9$.« -/
theorem primer1 :
    ((2 : ℝ) / 6 = 1 / 3 ∧ (2 / 3 : ℝ) / 2 = 1 / 3 ∧ (2 / 9 : ℝ) / (2 / 3) = 1 / 3) ∧
    |(1 / 3 : ℝ)| < 1 ∧
    (6 : ℝ) / (1 - 1 / 3) = 6 / (2 / 3) ∧ (6 : ℝ) / (2 / 3) = 9 ∧
    Tendsto (S 6 (1 / 3)) atTop (𝓝 9) := by
  have hq : |(1 / 3 : ℝ)| < 1 := by rw [abs_of_pos (by norm_num)]; norm_num
  refine ⟨by norm_num, hq, by norm_num, by norm_num, ?_⟩
  convert vsota 6 (1 / 3) hq using 2; norm_num

/-- Primer 2: 12 − 6 + 3 − 3/2 + …: q = −6/12 = −1/2, S = 12/(1 − (−1/2)) = 12/(3/2) = 8; delne vsote
12, 6, 9, 7,5. Vrsta 12 − 18 + 27 − …: q = −18/12 = −3/2, |q| > 1, divergira; formula bi dala
12/(5/2) = 4,8; delne vsote 12, −6, 21.
trditev: MAT-SS-4/geometrijska-vrsta#primer2
besedilo: »Odgovor: prva vrsta konvergira in ima vsoto $8$; druga divergira in vsote nima.« -/
theorem primer2 :
    (-6 : ℝ) / 12 = -1 / 2 ∧ (1 : ℝ) - (-1 / 2) = 3 / 2 ∧ (12 : ℝ) / (1 - (-1 / 2)) = 12 / (3 / 2) ∧
    (12 : ℝ) / (3 / 2) = 8 ∧ Tendsto (S 12 (-1 / 2)) atTop (𝓝 8) ∧
    (S 12 (-1 / 2) 1 = 12 ∧ S 12 (-1 / 2) 2 = 6 ∧ S 12 (-1 / 2) 3 = 9 ∧ S 12 (-1 / 2) 4 = 7.5) ∧
    (-18 : ℝ) / 12 = -3 / 2 ∧ ¬ (∃ L, Tendsto (S 12 (-3 / 2)) atTop (𝓝 L)) ∧
    (12 : ℝ) / (1 - (-3 / 2)) = 12 / (5 / 2) ∧ (12 : ℝ) / (5 / 2) = 4.8 ∧
    (S 12 (-3 / 2) 1 = 12 ∧ S 12 (-3 / 2) 2 = -6 ∧ S 12 (-3 / 2) 3 = 21) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_, by norm_num, ?_, by norm_num,
    by norm_num, ?_⟩
  · convert vsota 12 (-1 / 2) (by rw [abs_of_neg (by norm_num)]; norm_num) using 2; norm_num
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]
  · rw [konvergira_iff 12 (-3 / 2) (by norm_num), abs_of_neg (by norm_num)]; norm_num
  · refine ⟨?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]

/-- Primer 2, korak 1: q = −6/12 = −1/2, |q| = 1/2 < 1, zato prva vrsta (členi 12, −6, 3, −3/2) konvergira.
trditev: MAT-SS-4/geometrijska-vrsta#primer2-prva
besedilo: »Prva vrsta: $q = \dfrac{-6}{12} = -\dfrac{1}{2}$. Ker je $|q| = \frac{1}{2} < 1$, vrsta konvergira.« -/
theorem primer2_prva : (-6 : ℝ) / 12 = -(1 / 2) ∧ |(-(1 / 2) : ℝ)| = 1 / 2 ∧ (1 / 2 : ℝ) < 1 ∧
    (List.range 4).map (fun k => (12 : ℝ) * (-(1 / 2)) ^ k) = [12, -6, 3, -(3 / 2)] ∧
    ∃ L, Tendsto (S 12 (-(1 / 2))) atTop (𝓝 L) := by
  refine ⟨by norm_num, by rw [abs_neg, abs_of_pos (by norm_num)], by norm_num, by norm_num [List.range_succ], 8, ?_⟩
  exact vsota_je _ _ _ (by rw [abs_lt]; norm_num) (by norm_num)

/-- Primer 2, korak 2: S = 12/(1 − (−1/2)) = 12/(3/2) = 8, ker je 1 − (−1/2) = 3/2; to je limita delnih vsot.
trditev: MAT-SS-4/geometrijska-vrsta#primer2-vsota
besedilo: »$S = \dfrac{12}{1 - \left(-\frac{1}{2}\right)} = \dfrac{12}{\frac{3}{2}} = 8$. Pazi na predznak: $1 - \left(-\frac{1}{2}\right) = \frac{3}{2}$.« -/
theorem primer2_vsota : (12 : ℝ) / (1 - -(1 / 2)) = 12 / (3 / 2) ∧ (12 : ℝ) / (3 / 2) = 8 ∧
    (1 : ℝ) - -(1 / 2) = 3 / 2 ∧ Tendsto (S 12 (-(1 / 2))) atTop (𝓝 (12 / (1 - -(1 / 2)))) :=
  ⟨by norm_num, by norm_num, by norm_num, vsota _ _ (by rw [abs_lt]; norm_num)⟩

/-- Primer 2, korak 3: delne vsote so 12; 6; 9; 7,5; zaporedni ležita na nasprotnih straneh števila 8, druga je bliže
(razdalja do 8 se vsakič razpolovi).
trditev: MAT-SS-4/geometrijska-vrsta#primer2-smiselnost
besedilo: »delne vsote so $12; 6; 9; 7{,}5; \dots$ Skačejo okoli $8$ in se mu bližajo.« -/
theorem primer2_smiselnost :
    (S 12 (-(1 / 2)) 1 = 12 ∧ S 12 (-(1 / 2)) 2 = 6 ∧ S 12 (-(1 / 2)) 3 = 9 ∧ S 12 (-(1 / 2)) 4 = 7.5) ∧
    ∀ n, (S 12 (-(1 / 2)) n - 8) * (S 12 (-(1 / 2)) (n + 1) - 8) < 0 ∧
      |S 12 (-(1 / 2)) (n + 1) - 8| = 1 / 2 * |S 12 (-(1 / 2)) n - 8| := by
  have e : ∀ n, S 12 (-(1 / 2)) n = 8 - 8 * (-(1 / 2)) ^ n := fun n => by
    rw [S_formula_minus _ _ (by norm_num)]; ring
  refine ⟨by simp only [e]; norm_num, fun n => ?_⟩
  have s : S 12 (-(1 / 2)) (n + 1) - 8 = -(1 / 2) * (S 12 (-(1 / 2)) n - 8) := by rw [e, e, pow_succ]; ring
  have z : S 12 (-(1 / 2)) n - 8 ≠ 0 := by
    rw [e]; simp
  refine ⟨?_, by rw [s, abs_mul, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]⟩
  rw [s]; nlinarith [mul_self_pos.2 z]

/-- Primer 2, korak 4: q = −18/12 = −3/2, |q| = 3/2 > 1, zato druga vrsta divergira; formula bi dala 12/(5/2) = 4,8, kar ni
limita; delne vsote 12, −6, 21 delajo vse večje korake z izmeničnim predznakom.
trditev: MAT-SS-4/geometrijska-vrsta#primer2-druga
besedilo: »Druga vrsta: $q = \dfrac{-18}{12} = -\dfrac{3}{2}$. Ker je $|q| = \frac{3}{2} > 1$, vrsta divergira. Formula bi dala $\frac{12}{5/2} = 4{,}8$, a te številke ne smemo zapisati kot vsote: delne vsote $12, -6, 21, \dots$ skačejo vse dlje.« -/
theorem primer2_druga : (-18 : ℝ) / 12 = -(3 / 2) ∧ |(-(3 / 2) : ℝ)| = 3 / 2 ∧ (3 / 2 : ℝ) > 1 ∧
    (¬ ∃ L, Tendsto (S 12 (-(3 / 2))) atTop (𝓝 L)) ∧
    (12 : ℝ) / (1 - -(3 / 2)) = 12 / (5 / 2) ∧ (12 : ℝ) / (5 / 2) = 4.8 ∧ ¬ Tendsto (S 12 (-(3 / 2))) atTop (𝓝 4.8) ∧
    (S 12 (-(3 / 2)) 1 = 12 ∧ S 12 (-(3 / 2)) 2 = -6 ∧ S 12 (-(3 / 2)) 3 = 21) ∧
    ∀ n, |S 12 (-(3 / 2)) (n + 1) - S 12 (-(3 / 2)) n| < |S 12 (-(3 / 2)) (n + 2) - S 12 (-(3 / 2)) (n + 1)| := by
  have a : |(-(3 / 2) : ℝ)| = 3 / 2 := by rw [abs_neg, abs_of_pos (by norm_num)]
  have d := ni_vsote 12 (-(3 / 2)) (by norm_num) (by rw [a]; norm_num)
  refine ⟨by norm_num, a, by norm_num, d, by norm_num, by norm_num, fun h => d ⟨_, h⟩, ?_,
    fun n => (divergenca_pod_minus1 12 _ (by norm_num) (by norm_num) n).2.2⟩
  norm_num [S, sum_range_succ]

/-- Primer 3, obrazca: višine dvigov so hₖ₊₁ = q·hₖ, |q| < 1; h₁ + h₂ + … ima vsoto
h₁/(1 − q), pot prvega padca in n dvigov z vrnitvijo (hₖ gor in hₖ dol) pa gre proti h₀ + 2·h₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#primer3-obrazca
besedilo: »$s = h_0 + 2\,(h_1 + h_2 + h_3 + \dots)$, kjer je $h_1 + h_2 + \dots = \dfrac{h_1}{1 - q}$« -/
theorem primer3_obrazca (h : ℕ → ℝ) (q : ℝ) (hh : ∀ k, h (k + 1) = q * h k) (hq : |q| < 1) :
    Tendsto (fun n => ∑ k ∈ range n, h (k + 1)) atTop (𝓝 (h 1 / (1 - q))) ∧
    Tendsto (fun n => h 0 + ∑ k ∈ range n, (h (k + 1) + h (k + 1))) atTop (𝓝 (h 0 + 2 * (h 1 / (1 - q)))) := by
  have e : ∀ k, h (k + 1) = h 1 * q ^ k := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [hh (k + 1), ih, pow_succ]; ring
  have t : Tendsto (fun n => ∑ k ∈ range n, h (k + 1)) atTop (𝓝 (h 1 / (1 - q))) :=
    (vsota (h 1) q hq).congr fun n => sum_congr rfl fun k _ => (e k).symm
  refine ⟨t, ((t.const_mul 2).const_add (h 0)).congr fun n => ?_⟩
  rw [mul_sum]; simp only [two_mul]
/-- Predpostavke trditve `primer3_obrazca` se dajo izpolniti (hₖ = 2·0,6ᵏ). -/
example := primer3_obrazca (fun k => 2 * 0.6 ^ k) 0.6 (fun k => by rw [pow_succ]; ring) (by rw [abs_lt]; norm_num)

/-- Primer 3, korak 2: če je h₀ = 2 in je vsak dvig 60 % prejšnje višine, je h₁ = 0,6·2 = 1,2, h₂ = 0,6·1,2 = 0,72 in
hₖ₊₁ = 1,2·0,6ᵏ (geometrijska vrsta s q = 0,6).
trditev: MAT-SS-4/geometrijska-vrsta#primer3-visine
besedilo: »Višine dvigov so $h_1 = 0{,}6 \cdot 2\,\mathrm{m} = 1{,}2\,\mathrm{m}$, $h_2 = 0{,}6 \cdot 1{,}2\,\mathrm{m} = 0{,}72\,\mathrm{m}$ … To je geometrijska vrsta s $q = 0{,}6$.« -/
theorem primer3_visine (h : ℕ → ℝ) (h0 : h 0 = 2) (hh : ∀ k, h (k + 1) = 60 / 100 * h k) :
    h 1 = 0.6 * 2 ∧ h 1 = 1.2 ∧ h 2 = 0.6 * 1.2 ∧ h 2 = 0.72 ∧ ∀ k, h (k + 1) = 1.2 * 0.6 ^ k := by
  have h1 : h 1 = 1.2 := by rw [hh 0, h0]; norm_num
  have h2 : h 2 = 0.72 := by rw [hh 1, h1]; norm_num
  refine ⟨by rw [h1]; norm_num, h1, by rw [h2]; norm_num, h2, fun k => ?_⟩
  induction k with
  | zero => rw [h1]; norm_num
  | succ k ih => rw [hh, ih, pow_succ]; ring
/-- Predpostavke trditve `primer3_visine` se dajo izpolniti (hₖ = 2·(60/100)ᵏ). -/
example := primer3_visine (fun k => 2 * (60 / 100) ^ k) (by norm_num) (fun k => by rw [pow_succ]; ring)

/-- Primer 3, korak 3: |0,6| < 1, zato je h₁ + h₂ + … = 1,2/(1 − 0,6) = 1,2/0,4 = 3.
trditev: MAT-SS-4/geometrijska-vrsta#primer3-vsota
besedilo: »Ker je $|q| < 1$, ima vsoto: $h_1 + h_2 + \dots = \dfrac{1{,}2\,\mathrm{m}}{1 - 0{,}6} = \dfrac{1{,}2\,\mathrm{m}}{0{,}4} = 3\,\mathrm{m}$.« -/
theorem primer3_vsota : |(0.6 : ℝ)| < 1 ∧ (1.2 : ℝ) / (1 - 0.6) = 1.2 / 0.4 ∧ (1.2 : ℝ) / 0.4 = 3 ∧
    Tendsto (S 1.2 0.6) atTop (𝓝 3) := by
  have q : |(0.6 : ℝ)| < 1 := by rw [abs_lt]; norm_num
  exact ⟨q, by norm_num, by norm_num, vsota_je _ _ _ q (by norm_num)⟩

/-- Primer 3: žoga, h₀ = 2, q = 0,6: h₁ = 0,6·2 = 1,2, h₂ = 0,6·1,2 = 0,72; h₁ + h₂ + … =
1,2/(1 − 0,6) = 1,2/0,4 = 3; s = 2 + 2·3 = 8 (pot po n dvigih gre proti 8).
trditev: MAT-SS-4/geometrijska-vrsta#primer3
besedilo: »Celotna pot: $s = 2\,\mathrm{m} + 2 \cdot 3\,\mathrm{m} = 8\,\mathrm{m}$.« -/
theorem primer3 :
    (0.6 : ℝ) * 2 = 1.2 ∧ (0.6 : ℝ) * 1.2 = 0.72 ∧
    (1.2 : ℝ) / (1 - 0.6) = 1.2 / 0.4 ∧ (1.2 : ℝ) / 0.4 = 3 ∧ (2 : ℝ) + 2 * 3 = 8 ∧
    Tendsto (fun n => 2 + 2 * S 1.2 0.6 n) atTop (𝓝 8) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  have := ((vsota 1.2 0.6 (by rw [abs_of_pos (by norm_num)]; norm_num)).const_mul 2).const_add 2
  convert this using 2; norm_num

/-- Decimalni približek 0,d₀d₁…dₙ₋₁: vsota dₖ/10ᵏ⁺¹ prvih n števk. -/
noncomputable def dec (d : ℕ → ℕ) (n : ℕ) : ℝ := ∑ k ∈ range n, (d k : ℝ) / 10 ^ (k + 1)

/-- Pisno deljenje: če so rₖ ostanki (x = r₀, 10·rₖ = dₖ + rₖ₊₁, 0 ≤ rₖ ≤ 1), je x = 0,d₀d₁d₂… (limita približkov).
pomozno -/
theorem dec_lim (d : ℕ → ℕ) (r : ℕ → ℝ) (h : ∀ k, 10 * r k = d k + r (k + 1)) (hb : ∀ k, 0 ≤ r k ∧ r k ≤ 1) :
    Tendsto (dec d) atTop (𝓝 (r 0)) := by
  have e : ∀ n, dec d n = r 0 - r n * (1 / 10) ^ n := fun n => by
    induction n with
    | zero => simp [dec]
    | succ n ih =>
      have s : dec d (n + 1) = dec d n + d n / 10 ^ (n + 1) := by simp [dec, sum_range_succ]
      have hn : (d n : ℝ) = 10 * r n - r (n + 1) := by linarith [h n]
      rw [s, ih, hn, one_div_pow, one_div_pow, pow_succ]; field_simp; ring
  have p : Tendsto (fun n : ℕ => (1 / 10 : ℝ) ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have z : Tendsto (fun n => r n * (1 / 10 : ℝ) ^ n) atTop (𝓝 0) :=
    squeeze_zero (fun n => mul_nonneg (hb n).1 (by positivity))
      (fun n => mul_le_of_le_one_left (by positivity) (hb n).2) p
  have := z.const_sub (r 0)
  rw [sub_zero] at this
  exact this.congr fun n => (e n).symm

/-- Primer 4, obrazca: členi 0,36·0,01ᵏ so 0,36; 0,0036; 0,000036; … in njihove delne vsote so približki 0,3636…36
(n skupin); število 0,363636… (števke 3, 6, 3, 6, …) je vsota te vrste, S = a₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#primer4-obrazca
besedilo: »$0{,}\overline{36} = 0{,}36 + 0{,}0036 + 0{,}000036 + \dots$ in $S = \dfrac{a_1}{1 - q}$« -/
theorem primer4_obrazca :
    let d : ℕ → ℕ := fun k => if k % 2 = 0 then 3 else 6
    (List.range 3).map (fun k => (0.36 : ℝ) * 0.01 ^ k) = [0.36, 0.0036, 0.000036] ∧
    (∀ n, S 0.36 0.01 n = dec d (2 * n)) ∧
    Tendsto (dec d) atTop (𝓝 (0.36 / (1 - 0.01))) ∧ Tendsto (S 0.36 0.01) atTop (𝓝 (0.36 / (1 - 0.01))) := by
  intro d
  refine ⟨by norm_num [List.range_succ], fun n => ?_, ?_, vsota _ _ (by rw [abs_lt]; norm_num)⟩
  · induction n with
    | zero => simp [S, dec]
    | succ n ih =>
      have s : dec d (2 * (n + 1)) = dec d (2 * n) + 3 / 10 ^ (2 * n + 1) + 6 / 10 ^ (2 * n + 1 + 1) := by
        have h1 : d (2 * n) = 3 := by simp [d]
        have h2 : d (2 * n + 1) = 6 := by simp [d, Nat.add_mod]
        rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, dec, sum_range_succ, sum_range_succ, h1, h2, ← dec]
        norm_num
      rw [S_succ, s, ih, show (0.01 : ℝ) = 1 / 10 ^ 2 by norm_num, one_div_pow, ← pow_mul, pow_succ _ (2 * n + 1),
        pow_succ _ (2 * n)]
      field_simp; norm_num; ring
  · have := dec_lim d (fun k => if k % 2 = 0 then 4 / 11 else 7 / 11) (fun k => ?_) (fun k => ?_)
    · convert this using 2; norm_num
    · rcases Nat.mod_two_eq_zero_or_one k with h | h
      · simp only [d, h, show (k + 1) % 2 = 1 by omega]; norm_num
      · simp only [d, h, show (k + 1) % 2 = 0 by omega]; norm_num
    · split_ifs <;> norm_num

/-- Primer 4, korak 1: prvi člen je 0,36; če je vsak naslednji 100-krat manjši, je količnik 0,01 in aₖ₊₁ = 0,36·0,01ᵏ.
trditev: MAT-SS-4/geometrijska-vrsta#primer4-kolicnik
besedilo: »Prvi člen je $a_1 = 0{,}36$. Vsak naslednji je $100$-krat manjši, zato je $q = 0{,}01$.« -/
theorem primer4_kolicnik (a : ℕ → ℝ) (h1 : a 1 = 0.36) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 100) :
    (∀ k, a (k + 1) = 0.36 * 0.01 ^ k) ∧ ∀ n, 1 ≤ n → a (n + 1) / a n = 0.01 := by
  have e : ∀ k, a (k + 1) = 0.36 * 0.01 ^ k := fun k => by
    induction k with
    | zero => rw [h1]; norm_num
    | succ k ih => rw [h (k + 1) (by omega), ih, pow_succ]; ring
  refine ⟨e, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have p : a (k + 1) ≠ 0 := by rw [e]; positivity
  rw [div_eq_iff p, h _ hn]; norm_num; ring
/-- Predpostavke trditve `primer4_kolicnik` se dajo izpolniti (aₙ = 36·0,01ⁿ). -/
example := primer4_kolicnik (fun n => 36 * 0.01 ^ n) (by norm_num) (fun n _ => by rw [pow_succ]; ring)

/-- Primer 4, korak 2: |q| < 1, zato vrsta konvergira (za vsak a₁; tu q = 0,01).
trditev: MAT-SS-4/geometrijska-vrsta#primer4-konvergira
besedilo: »Ker je $|q| < 1$, vrsta konvergira.« -/
theorem primer4_konvergira : (∀ a₁ q : ℝ, |q| < 1 → ∃ L, Tendsto (S a₁ q) atTop (𝓝 L)) ∧ |(0.01 : ℝ)| < 1 :=
  ⟨fun a₁ q hq => ⟨_, vsota a₁ q hq⟩, by rw [abs_lt]; norm_num⟩
/-- Predpostavka trditve `primer4_konvergira` se da izpolniti (a₁ = 0,36, q = 0,01). -/
example := primer4_konvergira.1 0.36 0.01 (by rw [abs_lt]; norm_num)

/-- Primer 4: 0,3̄6̄ = 0,36 + 0,0036 + …: a₁ = 0,36, q = 0,01, S = 0,36/(1 − 0,01) = 0,36/0,99 = 36/99 = 4/11.
trditev: MAT-SS-4/geometrijska-vrsta#primer4
besedilo: »$S = \dfrac{0{,}36}{0{,}99} = \dfrac{36}{99} = \dfrac{4}{11}$« -/
theorem primer4 :
    (0.36 : ℝ) / (1 - 0.01) = 0.36 / 0.99 ∧ (0.36 : ℝ) / 0.99 = 36 / 99 ∧ (36 / 99 : ℝ) = 4 / 11 ∧
    Tendsto (S 0.36 0.01) atTop (𝓝 (4 / 11)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  convert vsota 0.36 0.01 (by rw [abs_of_pos (by norm_num)]; norm_num) using 2; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1 in »Preveri se« 4: 1 + 2 + 4 + … (in 3 + 6 + 12 + …) divergira; formula bi dala
1/(1 − 2) = −1 oziroma 3/(1 − 2) = −3; delne vsote 3, 9, 21 rastejo.
trditev: MAT-SS-4/geometrijska-vrsta#napaka-formula
besedilo: »Vsota pozitivnih števil ne more biti negativna. Formula $S = \frac{a_1}{1-q}$ velja le pri $|q| < 1$.« -/
theorem napaka_formula :
    ¬ (∃ L, Tendsto (S 1 2) atTop (𝓝 L)) ∧ (1 : ℝ) / (1 - 2) = -1 ∧
    ¬ (∃ L, Tendsto (S 3 2) atTop (𝓝 L)) ∧ (3 : ℝ) / (1 - 2) = -3 ∧
    (S 3 2 1 = 3 ∧ S 3 2 2 = 9 ∧ S 3 2 3 = 21) ∧ (6 : ℝ) / 3 = 2 ∧ (12 : ℝ) / 6 = 2 := by
  refine ⟨?_, by norm_num, ?_, by norm_num, ?_, by norm_num, by norm_num⟩
  · rw [konvergira_iff 1 2 one_ne_zero]; norm_num
  · rw [konvergira_iff 3 2 (by norm_num)]; norm_num
  · refine ⟨?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]

/-- Pogoste napake 2 in »Z analogijo«: 1/2 + 1/4 + 1/8 + … ima vsoto (1/2)/(1 − 1/2) = 1; delne vsote
1/2, 3/4, 7/8, splošno Sₙ = 1 − (1/2)ⁿ.
trditev: MAT-SS-4/geometrijska-vrsta#napaka-polovice
besedilo: »Vrsta $\frac{1}{2} + \frac{1}{4} + \frac{1}{8} + \dots$ ima vsoto $1$.« -/
theorem napaka_polovice :
    Tendsto (S (1 / 2) (1 / 2)) atTop (𝓝 1) ∧ ((1 / 2 : ℝ) / (1 - 1 / 2) = 1) ∧
    (S (1 / 2) (1 / 2) 1 = 1 / 2 ∧ S (1 / 2) (1 / 2) 2 = 3 / 4 ∧ S (1 / 2) (1 / 2) 3 = 7 / 8) ∧
    ∀ n, S (1 / 2) (1 / 2) n = 1 - (1 / 2) ^ n := by
  refine ⟨?_, by norm_num, ?_, fun n => ?_⟩
  · convert vsota (1 / 2) (1 / 2) (by rw [abs_of_pos (by norm_num)]; norm_num) using 2; norm_num
  · refine ⟨?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]
  · induction n with
    | zero => simp [S]
    | succ n ih => rw [S_succ, ih, pow_succ]; ring

/-- Pogoste napake 3–5: 12/(1/2) = 24 (napačen 1 − q); obrnjen količnik 6/2 = 3; žoga brez dvojnega
odseka 2/(1 − 0,6) = 5.
trditev: MAT-SS-4/geometrijska-vrsta#napaka-racuni
besedilo: »Kdor to zamenja, dobi v primeru 2 vsoto $24$ namesto $8$. Negativen $q$ vstavi v oklepaju. - **Obrnjen količnik.** $q = \frac{a_1}{a_2}$ namesto $\frac{a_2}{a_1}$. Pri vrsti $6 + 2 + \dots$ bi dobil $q = 3$ in zmotno sklepal, da vrsta divergira. Količnik je vedno »naslednji deljeno s prejšnjim«. - **Pozabljen dvojni odsek.** Pri žogi nekateri seštejejo $2 + 1{,}2 + 0{,}72 + \dots = \frac{2}{1 - 0{,}6} = 5\,\mathrm{m}$.« -/
theorem napaka_racuni : (12 : ℝ) / (1 / 2) = 24 ∧ (6 : ℝ) / 2 = 3 ∧ (2 : ℝ) / (1 - 0.6) = 5 := by
  norm_num

/-- Pogoste napake 3: pri q = −1/2 je 1 − q = 3/2 in ne 1/2; z napačnim imenovalcem dobimo 12/(1/2) = 24, prava vsota je
12/(3/2) = 8.
trditev: MAT-SS-4/geometrijska-vrsta#napaka-predznak
besedilo: »Pri $q = -\frac{1}{2}$ je $1 - q = \frac{3}{2}$, ne $\frac{1}{2}$. Kdor to zamenja, dobi v primeru 2 vsoto $24$ namesto $8$.« -/
theorem napaka_predznak : (1 : ℝ) - -(1 / 2) = 3 / 2 ∧ (1 : ℝ) - -(1 / 2) ≠ 1 / 2 ∧ (12 : ℝ) / (1 / 2) = 24 ∧
    Tendsto (S 12 (-(1 / 2))) atTop (𝓝 8) ∧ ¬ Tendsto (S 12 (-(1 / 2))) atTop (𝓝 24) := by
  have t := vsota_je 12 (-(1 / 2)) 8 (by rw [abs_lt]; norm_num) (by norm_num)
  exact ⟨by norm_num, by norm_num, by norm_num, t, fun h => by have := tendsto_nhds_unique h t; norm_num at this⟩

/-- Pogoste napake 4: pri 6 + 2 + … obrnjeni količnik a₁/a₂ = 6/2 = 3 (> 1) zmotno kaže divergenco; pravi je
a₂/a₁ = 2/6 = 1/3 in vrsta konvergira. Splošno je v zaporedju z aₙ₊₁ = q·aₙ, aₙ ≠ 0, količnik q = aₙ₊₁/aₙ.
trditev: MAT-SS-4/geometrijska-vrsta#napaka-obrnjen
besedilo: »$q = \frac{a_1}{a_2}$ namesto $\frac{a_2}{a_1}$. Pri vrsti $6 + 2 + \dots$ bi dobil $q = 3$ in zmotno sklepal, da vrsta divergira. Količnik je vedno »naslednji deljeno s prejšnjim«.« -/
theorem napaka_obrnjen : (6 : ℝ) / 2 = 3 ∧ (3 : ℝ) > 1 ∧ (2 : ℝ) / 6 = 1 / 3 ∧ (2 : ℝ) / 6 ≠ 6 / 2 ∧
    (∃ L, Tendsto (S 6 (2 / 6)) atTop (𝓝 L)) ∧ ∀ x y q : ℝ, x ≠ 0 → y = q * x → q = y / x :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, ⟨_, vsota 6 (2 / 6) (by rw [abs_lt]; norm_num)⟩,
    fun x y q hx h => by rw [h]; field_simp⟩
/-- Predpostavki trditve `napaka_obrnjen` se dajo izpolniti (x = 6, y = 2, q = 1/3). -/
example := napaka_obrnjen.2.2.2.2.2 6 2 (1 / 3) (by norm_num) (by norm_num)

/-- Pogoste napake 5: vsota 2 + 1,2 + 0,72 + … = 2/(1 − 0,6) = 5 šteje vsako višino enkrat; ker žoga vsako višino po odboju
prepotuje dvakrat, je pot 2 + 2·(1,2 + 0,72 + …) = 8 in ne 5.
trditev: MAT-SS-4/geometrijska-vrsta#napaka-dvojni
besedilo: »Pri žogi nekateri seštejejo $2 + 1{,}2 + 0{,}72 + \dots = \frac{2}{1 - 0{,}6} = 5\,\mathrm{m}$. Vsako višino po odboju žoga prepotuje dvakrat, zato je pravilno $8\,\mathrm{m}$« -/
theorem napaka_dvojni : (List.range 3).map (fun k => (2 : ℝ) * 0.6 ^ k) = [2, 1.2, 0.72] ∧
    (2 : ℝ) / (1 - 0.6) = 5 ∧ Tendsto (S 2 0.6) atTop (𝓝 5) ∧
    Tendsto (fun n => 2 + 2 * S 1.2 0.6 n) atTop (𝓝 8) ∧ ¬ Tendsto (fun n => 2 + 2 * S 1.2 0.6 n) atTop (𝓝 5) := by
  have t := primer3.2.2.2.2.2
  exact ⟨by norm_num [List.range_succ], by norm_num, vsota_je _ _ _ (by rw [abs_lt]; norm_num) (by norm_num), t,
    fun h => by have := tendsto_nhds_unique h t; norm_num at this⟩

/-! ## Povzetek in ponovitev -/

/-- Povzetek: vrsta z a₁ ≠ 0 konvergira natanko pri |q| < 1.
trditev: MAT-SS-4/geometrijska-vrsta#povzetek-konvergira
besedilo: »Pri $a_1 \ne 0$ konvergira natanko tedaj, ko je $|q| < 1$.« -/
theorem povzetek_konvergira (a₁ q : ℝ) (ha : a₁ ≠ 0) :
    (|q| < 1 → ∃ L, Tendsto (S a₁ q) atTop (𝓝 L)) ∧ ((∃ L, Tendsto (S a₁ q) atTop (𝓝 L)) → |q| < 1) :=
  ⟨(konvergira_iff a₁ q ha).2, (konvergira_iff a₁ q ha).1⟩
/-- Predpostavke trditve `povzetek_konvergira` se dajo izpolniti (a₁ = 6, q = 1/3). -/
example := (povzetek_konvergira 6 (1 / 3) (by norm_num)).1 (by rw [abs_lt]; norm_num)

/-- Povzetek, vsota pri |q| < 1: neskončna vsota členov a₁, a₁q, a₁q², … (HasSum v Mathlibu) je S = a₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#povzetek-vsota
besedilo: »$$S = \frac{a_1}{1 - q}$$« -/
theorem povzetek_vsota (a₁ q : ℝ) (hq : |q| < 1) : HasSum (fun k : ℕ => a₁ * q ^ k) (a₁ / (1 - q)) := by
  rw [div_eq_mul_inv]; exact (hasSum_geometric_of_abs_lt_one hq).mul_left a₁
/-- Predpostavka trditve `povzetek_vsota` se da izpolniti (a₁ = 6, q = 1/3). -/
example := povzetek_vsota 6 (1 / 3) (by rw [abs_lt]; norm_num)

/-- Povzetek: pri |q| ≥ 1 in a₁ ≠ 0 vsote ni; tudi število a₁/(1 − q) iz formule ni limita delnih vsot.
trditev: MAT-SS-4/geometrijska-vrsta#povzetek-divergira
besedilo: »Pri $|q| \ge 1$ (in $a_1 \ne 0$) vrsta **divergira** in vsote nima; formule ne smemo uporabiti.« -/
theorem povzetek_divergira (a₁ q : ℝ) (ha : a₁ ≠ 0) (hq : 1 ≤ |q|) :
    (¬ ∃ L, Tendsto (S a₁ q) atTop (𝓝 L)) ∧ ¬ Tendsto (S a₁ q) atTop (𝓝 (a₁ / (1 - q))) :=
  ⟨ni_vsote a₁ q ha hq, fun h => ni_vsote a₁ q ha hq ⟨_, h⟩⟩
/-- Predpostavke trditve `povzetek_divergira` se dajo izpolniti (a₁ = 3, q = 2). -/
example := povzetek_divergira 3 2 (by norm_num) (by norm_num)

/-- Ponovitev: količnik geometrijskega zaporedja z a₁ ≠ 0 in aₙ₊₁ = aₙ·q je q = a₂/a₁.
trditev: MAT-SS-4/geometrijska-vrsta#ponovitev-kolicnik
besedilo: »$q = \frac{a_2}{a_1}$« -/
theorem ponovitev_kolicnik (a : ℕ → ℝ) (q : ℝ) (h1 : a 1 ≠ 0) (h : ∀ n, 1 ≤ n → a (n + 1) = a n * q) :
    q = a 2 / a 1 := by rw [h 1 le_rfl]; field_simp
/-- Predpostavke trditve `ponovitev_kolicnik` se dajo izpolniti (aₙ = 2·3ⁿ). -/
example := ponovitev_kolicnik (fun n => 2 * 3 ^ n) 3 (by norm_num) (fun n _ => by rw [pow_succ]; ring)

/-- Ponovitev: Sₙ = a₁·(qⁿ − 1)/(q − 1) za q ≠ 1.
trditev: MAT-SS-4/geometrijska-vrsta#ponovitev-delna
besedilo: »$S_n = a_1 \cdot \frac{q^n - 1}{q - 1}$, $q \ne 1$ (priloga)« -/
theorem ponovitev_delna (a₁ q : ℝ) (hq : q ≠ 1) (n : ℕ) : S a₁ q n = a₁ * ((q ^ n - 1) / (q - 1)) :=
  (S_formula a₁ q hq n).1
/-- Predpostavka trditve `ponovitev_delna` se da izpolniti (a₁ = 1, q = 2, n = 5). -/
example := ponovitev_delna 1 2 (by norm_num) 5

/-- Ponovitev: množica količnikov, pri katerih vrsta z a₁ ≠ 0 konvergira, je odprti interval (−1, 1).
trditev: MAT-SS-4/geometrijska-vrsta#ponovitev-konvergenca
besedilo: »Konvergenca pri $a_1 \ne 0$ natanko pri $|q| < 1$ (na pamet)« -/
theorem ponovitev_konvergenca (a₁ : ℝ) (ha : a₁ ≠ 0) :
    {q : ℝ | ∃ L, Tendsto (S a₁ q) atTop (𝓝 L)} = {q | |q| < 1} ∧ {q : ℝ | |q| < 1} = Set.Ioo (-1) 1 :=
  ⟨Set.ext fun q => konvergira_iff a₁ q ha, Set.ext fun _ => by rw [Set.mem_Ioo, ← abs_lt]; exact Iff.rfl⟩
/-- Predpostavka trditve `ponovitev_konvergenca` se da izpolniti (a₁ = 1). -/
example := ponovitev_konvergenca 1 one_ne_zero

/-- Ponovitev: pri |q| < 1 je vsota S = a₁/(1 − q) (vsako drugo število ni limita delnih vsot).
trditev: MAT-SS-4/geometrijska-vrsta#ponovitev-vsota
besedilo: »$S = \frac{a_1}{1 - q}$ pri $|q| < 1$ (na pamet)« -/
theorem ponovitev_vsota (a₁ q : ℝ) (hq : |q| < 1) : Tendsto (S a₁ q) atTop (𝓝 (a₁ / (1 - q))) ∧
    ∀ L ≠ a₁ / (1 - q), ¬ Tendsto (S a₁ q) atTop (𝓝 L) :=
  ⟨vsota a₁ q hq, fun _ hL h => hL ((vsota_iff a₁ q _ hq).1 h)⟩
/-- Predpostavke trditve `ponovitev_vsota` se dajo izpolniti (a₁ = 6, q = 1/3, L = 8). -/
example := (ponovitev_vsota 6 (1 / 3) (by rw [abs_lt]; norm_num)).2 8 (by norm_num)

/-- Ponovitev, postopek: če pogoj |q| < 1 ne velja, vrsta (a₁ ≠ 0) divergira.
trditev: MAT-SS-4/geometrijska-vrsta#ponovitev-sicer
besedilo: »Preveri $|q| < 1$; sicer vrsta divergira.« -/
theorem ponovitev_sicer (a₁ q : ℝ) (ha : a₁ ≠ 0) (hq : ¬ |q| < 1) : ¬ ∃ L, Tendsto (S a₁ q) atTop (𝓝 L) :=
  ni_vsote a₁ q ha (not_lt.1 hq)
/-- Predpostavke trditve `ponovitev_sicer` se dajo izpolniti (a₁ = 1, q = −1). -/
example := ponovitev_sicer 1 (-1) one_ne_zero (by norm_num)

/-- Pazi na: pri a₁ ≠ 0 je a₁/(1 − q) limita delnih vsot natanko tedaj, ko je |q| < 1.
trditev: MAT-SS-4/geometrijska-vrsta#pazi-formula
besedilo: »Formulo $S = \frac{a_1}{1 - q}$ uporabi le pri $|q| < 1$.« -/
theorem pazi_formula (a₁ q : ℝ) (ha : a₁ ≠ 0) : Tendsto (S a₁ q) atTop (𝓝 (a₁ / (1 - q))) ↔ |q| < 1 :=
  ⟨fun h => (konvergira_iff a₁ q ha).1 ⟨_, h⟩, vsota a₁ q⟩
/-- Predpostavka trditve `pazi_formula` se da izpolniti (a₁ = 6). -/
example := pazi_formula 6 (1 / 3) (by norm_num)

/-- Pazi na: pri q = −1/2 je 1 − q = 3/2 (brez oklepaja bi 1 − 1/2 dalo 1/2).
trditev: MAT-SS-4/geometrijska-vrsta#pazi-predznak
besedilo: »Negativen $q$ vstavi v oklepaju: pri $q = -\frac{1}{2}$ je $1 - q = \frac{3}{2}$.« -/
theorem pazi_predznak : (∀ q : ℝ, q = -(1 / 2) → 1 - q = 3 / 2) ∧ (1 : ℝ) - 1 / 2 ≠ 3 / 2 :=
  ⟨fun q h => by rw [h]; norm_num, by norm_num⟩
/-- Predpostavka trditve `pazi_predznak` se da izpolniti. -/
example := pazi_predznak.1 (-(1 / 2)) rfl

/-! ## Drugače: Z analogijo -/

/-- Z analogijo: členi 1/2·(1/2)ᵏ so 1/2, 1/4, 1/8, vsota je (1/2)/(1 − 1/2) = 1.
trditev: MAT-SS-4/geometrijska-vrsta#analogija-cokolada
besedilo: »To je vrsta $\frac{1}{2} + \frac{1}{4} + \frac{1}{8} + \dots$ s $q = \frac{1}{2}$. Formula pove isto: $\frac{1/2}{1 - 1/2} = 1$.« -/
theorem analogija_cokolada : (List.range 3).map (fun k => (1 / 2 : ℝ) * (1 / 2) ^ k) = [1 / 2, 1 / 4, 1 / 8] ∧
    (1 / 2 : ℝ) / (1 - 1 / 2) = 1 ∧ Tendsto (S (1 / 2) (1 / 2)) atTop (𝓝 1) :=
  ⟨by norm_num [List.range_succ], by norm_num, napaka_polovice.1⟩

/-- Z analogijo: pri q ≥ 1 in pozitivnem prvem koščku delne vsote rastejo brez meje.
trditev: MAT-SS-4/geometrijska-vrsta#analogija-raste
besedilo: »Kaj pa $q \ge 1$? To je, kot da bi ti vsak dan nekdo prinesel novo tablico, enako veliko ali še večjo. Tvoja pojedena količina bi rasla brez meje.« -/
theorem analogija_raste (a₁ q : ℝ) (ha : 0 < a₁) (hq : 1 ≤ q) :
    (∀ k, a₁ ≤ a₁ * q ^ k) ∧ ∀ M : ℝ, ∃ N : ℕ, ∀ n ≥ N, M ≤ S a₁ q n :=
  ⟨fun _ => le_mul_of_one_le_right ha.le (one_le_pow₀ hq),
    fun M => eventually_atTop.1 ((raste a₁ q ha hq).eventually_ge_atTop M)⟩
/-- Predpostavke trditve `analogija_raste` se dajo izpolniti (a₁ = 1, q = 1). -/
example := analogija_raste 1 1 one_pos le_rfl

/-! ## Drugače: Bolj natančno -/

/-- Bolj natančno: Sₙ − qSₙ = a₁ − a₁qⁿ.
trditev: MAT-SS-4/geometrijska-vrsta#odstej
besedilo: »$S_n - q S_n = a_1 - a_1 q^n$« -/
theorem odstej (a₁ q : ℝ) (n : ℕ) : S a₁ q n - q * S a₁ q n = a₁ - a₁ * q ^ n := by
  induction n with
  | zero => simp [S]
  | succ n ih => rw [S_succ, pow_succ]; linear_combination ih

/-- Bolj natančno: xₙ = |q|ⁿ je padajoče in navzdol omejeno z 0; če je limita L, velja L = |q|L, in
ker |q| ≠ 1, je L = 0.
trditev: MAT-SS-4/geometrijska-vrsta#qn-dokaz
besedilo: »Zaporedje $x_n = |q|^n$ je padajoče ($x_{n+1} = |q|\,x_n \le x_n$) in navzdol omejeno z $0$. Monotono in omejeno zaporedje je konvergentno, recimo z limito $L$. Iz $x_{n+1} = |q|\,x_n$ v limiti dobimo $L = |q|\,L$. Ker je $|q| \ne 1$, je $L = 0$.« -/
theorem qn_dokaz (q : ℝ) (hq : |q| < 1) :
    Antitone (fun n : ℕ => |q| ^ n) ∧ (∀ n : ℕ, 0 ≤ |q| ^ n) ∧
    ∀ L, Tendsto (fun n : ℕ => |q| ^ n) atTop (𝓝 L) → L = |q| * L ∧ L = 0 := by
  refine ⟨fun m n hmn => pow_le_pow_of_le_one (abs_nonneg q) hq.le hmn, fun n => by positivity,
    fun L hL => ?_⟩
  have t1 : Tendsto (fun n : ℕ => |q| ^ (n + 1)) atTop (𝓝 L) := (tendsto_add_atTop_iff_nat 1).2 hL
  have t2 : Tendsto (fun n : ℕ => |q| ^ (n + 1)) atTop (𝓝 (|q| * L)) := by
    simpa [pow_succ, mul_comm] using hL.const_mul |q|
  have e := tendsto_nhds_unique t1 t2
  refine ⟨e, ?_⟩
  have : (1 - |q|) * L = 0 := by linarith
  rcases mul_eq_zero.mp this with h | h
  · linarith
  · exact h
/-- Predpostavke trditve `qn_dokaz` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a₁ q : ℝ, a₁ ≠ 0 ∧ |q| < 1 := ⟨1, 1 / 2, one_ne_zero, by norm_num [abs_of_pos]⟩
  (fun _ => trivial) (qn_dokaz (q := w.choose_spec.choose) (hq := w.choose_spec.choose_spec.2))

/-- Bolj natančno, divergenca: iz Sₙ → L bi sledilo Sₙ₋₁ → L in aₙ = Sₙ − Sₙ₋₁ = a₁qⁿ⁻¹ → 0, pri |q| ≥ 1 in a₁ ≠ 0 pa je
|aₙ| = |a₁|·|q|ⁿ⁻¹ ≥ |a₁| > 0; zato limite ni.
trditev: MAT-SS-4/geometrijska-vrsta#divergenca-dokaz
besedilo: »Če bi $S_n \to S$, bi tudi $S_{n-1} \to S$, zato bi šli členi $a_n = S_n - S_{n-1}$ proti $0$. Pri $|q| \ge 1$ in $a_1 \ne 0$ pa je $|a_n| = |a_1|\,|q|^{n-1} \ge |a_1| > 0$. Protislovje.« -/
theorem divergenca_dokaz (a₁ q : ℝ) (ha : a₁ ≠ 0) (hq : 1 ≤ |q|) :
    (∀ L, Tendsto (S a₁ q) atTop (𝓝 L) → Tendsto (fun n => S a₁ q (n - 1)) atTop (𝓝 L) ∧
      Tendsto (fun n => S a₁ q n - S a₁ q (n - 1)) atTop (𝓝 0)) ∧
    (∀ n, 1 ≤ n → S a₁ q n - S a₁ q (n - 1) = a₁ * q ^ (n - 1) ∧ |a₁ * q ^ (n - 1)| = |a₁| * |q| ^ (n - 1) ∧
      |a₁| ≤ |a₁| * |q| ^ (n - 1)) ∧ 0 < |a₁| ∧ ¬ ∃ L, Tendsto (S a₁ q) atTop (𝓝 L) := by
  refine ⟨fun L h => ?_, fun n hn => ⟨?_, by rw [abs_mul, abs_pow], ?_⟩, abs_pos.2 ha, ni_vsote a₁ q ha hq⟩
  · have t : Tendsto (fun n => S a₁ q (n - 1)) atTop (𝓝 L) := h.comp (tendsto_sub_atTop_nat 1)
    exact ⟨t, by simpa using h.sub t⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    rw [Nat.add_sub_cancel, S_succ]; ring
  · exact le_mul_of_one_le_right (abs_nonneg _) (one_le_pow₀ hq)
/-- Predpostavke trditve `divergenca_dokaz` se dajo izpolniti (a₁ = 1, q = 2, n = 3). -/
example := (divergenca_dokaz 1 2 one_ne_zero (by norm_num)).2.1 3 (by norm_num)

/-- Bolj natančno: napaka delne vsote S − Sₙ = a₁qⁿ/(1 − q) (q ≠ 1); pri Ahilu po petih odsekih
100·0,1⁵/0,9 ≈ 0,0011 m.
trditev: MAT-SS-4/geometrijska-vrsta#napaka-delne
besedilo: »Napaka delne vsote je $S - S_n = \frac{a_1 q^n}{1 - q}$. Pri Ahilu po petih odsekih: $\frac{100 \cdot 0{,}1^5}{0{,}9} \approx 0{,}0011\,\mathrm{m}$, kar je približno milimeter.« -/
theorem napaka_delne (a₁ q : ℝ) (hq : q ≠ 1) (n : ℕ) :
    a₁ / (1 - q) - S a₁ q n = a₁ * q ^ n / (1 - q) ∧
    (0.00105 ≤ (100 : ℝ) * 0.1 ^ 5 / 0.9 ∧ (100 : ℝ) * 0.1 ^ 5 / 0.9 < 0.00115) := by
  refine ⟨?_, by norm_num⟩
  rw [(S_formula a₁ q hq n).1, (S_formula a₁ q hq n).2]
  have : 1 - q ≠ 0 := sub_ne_zero.mpr (Ne.symm hq)
  field_simp; ring
/-- Predpostavke trditve `napaka_delne` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 / 2 : ℝ) ≠ 1 ∧ |(1 / 2 : ℝ)| < 1 ∧ 1 ≤ (1:ℕ) := by norm_num [abs_of_pos]
  napaka_delne (hq := w.1)

/-- Bolj natančno (iz `napaka_delne`): pri −1 < q < 0 in a₁ ≠ 0 delne vsote skačejo okoli vsote: napaki
S − Sₙ = a₁qⁿ/(1 − q) in S − Sₙ₊₁ imata vedno nasprotna predznaka.
trditev: MAT-SS-4/geometrijska-vrsta#skace-okoli
besedilo: »Pri negativnem $q$ delne vsote skačejo okoli vsote.« -/
theorem skace_okoli (a₁ q : ℝ) (ha : a₁ ≠ 0) (hq1 : -1 < q) (hq : q < 0) (n : ℕ) :
    (a₁ / (1 - q) - S a₁ q n) * (a₁ / (1 - q) - S a₁ q (n + 1)) < 0 := by
  have h1 : q ≠ 1 := by intro h; linarith
  rw [(napaka_delne a₁ q h1 n).1, (napaka_delne a₁ q h1 (n + 1)).1]
  have hx : a₁ * q ^ n / (1 - q) ≠ 0 :=
    div_ne_zero (mul_ne_zero ha (pow_ne_zero _ hq.ne)) (by intro h; linarith)
  have e : a₁ * q ^ n / (1 - q) * (a₁ * q ^ (n + 1) / (1 - q)) = q * (a₁ * q ^ n / (1 - q)) ^ 2 := by
    rw [pow_succ]; ring
  rw [e]
  exact mul_neg_of_neg_of_pos hq (by positivity)
/-- Predpostavke trditve `skace_okoli` se dajo izpolniti (a₁ = 12, q = −1/2 kot v Primeru 2). -/
example : (12 : ℝ) ≠ 0 ∧ (-1 : ℝ) < -1 / 2 ∧ (-1 / 2 : ℝ) < 0 := by norm_num
/-- Predpostavke trditve `skace_okoli` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (12 : ℝ) ≠ 0 ∧ (-1 : ℝ) < -1 / 2 ∧ (-1 / 2 : ℝ) < 0 := by norm_num
  skace_okoli (ha := w.1) (hq1 := w.2.1) (hq := w.2.2)

/-- Bolj natančno, trivialni primer: pri a₁ = 0 je vsota 0 za vsak q.
trditev: MAT-SS-4/geometrijska-vrsta#trivialni
besedilo: »Če je $a_1 = 0$, so vsi členi $0$ in vsota je $0$ za vsak $q$.« -/
theorem trivialni (q : ℝ) : Tendsto (S 0 q) atTop (𝓝 0) := by
  have : S 0 q = fun _ => 0 := by funext n; simp [S]
  rw [this]; exact tendsto_const_nhds

/-! ## Za maturo -/

/-- Naloga 1: 1,27̄ = 1,2 + 0,07 + 0,007 + …; 0,07/(1 − 0,1) = 0,07/0,9 = 7/90;
1,2 + 7/90 = 108/90 + 7/90 = 115/90 = 23/18.
trditev: MAT-SS-4/geometrijska-vrsta#matura1
besedilo: »Odgovor: $1{,}2\overline{7} = \dfrac{23}{18}$.« -/
theorem matura1 :
    (0.07 : ℝ) / (1 - 0.1) = 0.07 / 0.9 ∧ (0.07 : ℝ) / 0.9 = 7 / 90 ∧
    (1.2 : ℝ) + 7 / 90 = 108 / 90 + 7 / 90 ∧ (108 / 90 + 7 / 90 : ℝ) = 115 / 90 ∧
    (115 / 90 : ℝ) = 23 / 18 ∧ Tendsto (fun n => 1.2 + S 0.07 0.1 n) atTop (𝓝 (23 / 18)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  convert (vsota 0.07 0.1 (by rw [abs_of_pos (by norm_num)]; norm_num)).const_add 1.2 using 2
  norm_num

/-- Naloga 1, korak 1: 1,2777… (števke 2, 7, 7, … za vejico) = 1,2 + 0,07 + 0,007 + 0,0007 + …; od drugega člena naprej so
členi 0,07·0,1ᵏ, približek z n + 1 števkami pa je 1,2 + Sₙ.
trditev: MAT-SS-4/geometrijska-vrsta#matura1-zapis
besedilo: »$1{,}2\overline{7} = 1{,}2 + 0{,}07 + 0{,}007 + 0{,}0007 + \ldots$ Od drugega člena naprej je to geometrijska vrsta s prvim členom $0{,}07$ in količnikom $q = 0{,}1$.« -/
theorem matura1_zapis :
    let d : ℕ → ℕ := fun k => if k = 0 then 2 else 7
    (List.range 3).map (fun k => (0.07 : ℝ) * 0.1 ^ k) = [0.07, 0.007, 0.0007] ∧
    (∀ n, 1 + dec d (n + 1) = 1.2 + S 0.07 0.1 n) ∧ Tendsto (fun n => 1 + dec d n) atTop (𝓝 (23 / 18)) := by
  intro d
  have e : ∀ n, 1 + dec d (n + 1) = 1.2 + S 0.07 0.1 n := fun n => by
    induction n with
    | zero => norm_num [S, dec, d]
    | succ n ih =>
      have s : dec d (n + 1 + 1) = dec d (n + 1) + 7 / 10 ^ (n + 1 + 1) := by
        rw [dec, sum_range_succ, ← dec, show d (n + 1) = 7 by simp [d]]; norm_num
      rw [S_succ, s, ← add_assoc, ih, show (0.1 : ℝ) = 1 / 10 by norm_num, one_div_pow, pow_succ, pow_succ]
      field_simp; norm_num; ring
  refine ⟨by norm_num [List.range_succ], e, (tendsto_add_atTop_iff_nat 1).1 ?_⟩
  exact matura1.2.2.2.2.2.congr fun n => (e n).symm

/-- Naloga 1, korak 2: |0,1| < 1, vsota je 0,07/(1 − 0,1) = 0,07/0,9 = 7/90.
trditev: MAT-SS-4/geometrijska-vrsta#matura1-vsota
besedilo: »Ker je $|q| < 1$, vrsta konvergira, njena vsota je $\dfrac{0{,}07}{1 - 0{,}1} = \dfrac{0{,}07}{0{,}9} = \dfrac{7}{90}$.« -/
theorem matura1_vsota : |(0.1 : ℝ)| < 1 ∧ (0.07 : ℝ) / (1 - 0.1) = 0.07 / 0.9 ∧ (0.07 : ℝ) / 0.9 = 7 / 90 ∧
    Tendsto (S 0.07 0.1) atTop (𝓝 (7 / 90)) := by
  have q : |(0.1 : ℝ)| < 1 := by rw [abs_lt]; norm_num
  exact ⟨q, by norm_num, by norm_num, vsota_je _ _ _ q (by norm_num)⟩

/-- Naloga 1, korak 3: 1,2 + 7/90 = 108/90 + 7/90 = 115/90 = 23/18 in ulomek 23/18 je okrajšan.
trditev: MAT-SS-4/geometrijska-vrsta#matura1-sestevek
besedilo: »Seštejemo: $1{,}2 + \dfrac{7}{90} = \dfrac{108}{90} + \dfrac{7}{90} = \dfrac{115}{90} = \dfrac{23}{18}$.« -/
theorem matura1_sestevek : (1.2 : ℝ) + 7 / 90 = 108 / 90 + 7 / 90 ∧ (108 / 90 + 7 / 90 : ℝ) = 115 / 90 ∧
    (115 / 90 : ℝ) = 23 / 18 ∧ Nat.Coprime 23 18 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by decide⟩

/-- Naloga 2 a): za x ≠ 2 ima vrsta 3 + 3(x − 2) + … prvi člen 3 in količnik x − 2; konvergira ⇔ |x − 2| < 1
⇔ −1 < x − 2 < 1.
trditev: MAT-SS-4/geometrijska-vrsta#matura2a-kolicnik
besedilo: »a) Za $x \ne 2$ je to geometrijska vrsta s prvim členom $a_1 = 3$ in količnikom $q = x - 2$. Konvergira natanko tedaj, ko je $|x - 2| < 1$, torej $-1 < x - 2 < 1$.« -/
theorem matura2a_kolicnik (x : ℝ) (hx : x ≠ 2) :
    3 * (x - 2) ^ 0 = 3 ∧ (∀ k : ℕ, 3 * (x - 2) ^ k ≠ 0 ∧ 3 * (x - 2) ^ (k + 1) / (3 * (x - 2) ^ k) = x - 2) ∧
    ((∃ L, Tendsto (S 3 (x - 2)) atTop (𝓝 L)) ↔ |x - 2| < 1) ∧ (|x - 2| < 1 ↔ -1 < x - 2 ∧ x - 2 < 1) := by
  have h : x - 2 ≠ 0 := sub_ne_zero.2 hx
  refine ⟨by simp, fun k => ?_, konvergira_iff 3 _ (by norm_num), abs_lt⟩
  have p : 3 * (x - 2) ^ k ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ h)
  exact ⟨p, by rw [div_eq_iff p, pow_succ]; ring⟩
/-- Predpostavka trditve `matura2a_kolicnik` se da izpolniti (x = 3/2). -/
example := matura2a_kolicnik (3 / 2) (by norm_num)

/-- Naloga 2 a): vrsta 3 + 3(x − 2) + 3(x − 2)² + … konvergira natanko za 1 < x < 3 (tudi pri x = 2,
kjer so vse delne vsote 3); RAČUN: |x − 2| < 1 ⇔ x ∈ (1, 3).
trditev: MAT-SS-4/geometrijska-vrsta#matura2a
besedilo: »a) Vrsta konvergira za $1 < x < 3$, to je za $x \in (1, 3)$, vključno z $x = 2$.« -/
theorem matura2a (x : ℝ) :
    ((∃ L, Tendsto (S 3 (x - 2)) atTop (𝓝 L)) ↔ x ∈ Set.Ioo 1 3) ∧
    (|x - 2| < 1 ↔ x ∈ Set.Ioo 1 3) ∧ (∀ n, 1 ≤ n → S 3 (2 - 2) n = 3) := by
  have h : |x - 2| < 1 ↔ x ∈ Set.Ioo 1 3 := by
    rw [abs_sub_lt_iff, Set.mem_Ioo]; constructor <;> intro h <;> constructor <;> linarith [h.1, h.2]
  refine ⟨by rw [konvergira_iff 3 _ (by norm_num), h], h, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  simp only [S, sub_self]
  rw [sum_range_succ']
  simp
/-- Predpostavke trditve `matura2a` se dajo izpolniti (x = 9/4 leži na (1, 3); pri x = 2 je S₃ = 3). -/
example := (matura2a (9 / 4)).1.2 (by norm_num)
example := (matura2a 2).2.2 3 (by norm_num)

/-- Naloga 2 a), x = 2: členi po prvem so 0, vse delne vsote (n ≥ 1) so 3 in vsota je 3.
trditev: MAT-SS-4/geometrijska-vrsta#matura2a-dva
besedilo: »a) Pri $x = 2$ je vrsta $3 + 0 + 0 + \ldots$: vse delne vsote so enake $3$, zato vrsta konvergira in ima vsoto $3$.« -/
theorem matura2a_dva : (3 * (2 - 2) ^ 0 = (3 : ℝ) ∧ ∀ k : ℕ, 3 * (2 - 2 : ℝ) ^ (k + 1) = 0) ∧
    (∀ n, 1 ≤ n → S 3 (2 - 2) n = 3) ∧ Tendsto (S 3 (2 - 2)) atTop (𝓝 3) :=
  ⟨⟨by simp, fun k => by simp⟩, (matura2a 2).2.2, vsota_je _ _ _ (by norm_num) (by norm_num)⟩
/-- Predpostavka trditve `matura2a_dva` se da izpolniti (n = 4). -/
example := matura2a_dva.2.1 4 (by norm_num)

/-- Naloga 2 b): pri x = 3/2 je q = −1/2, S = 3/(1 − (−1/2)) = 3/(3/2) = 2.
trditev: MAT-SS-4/geometrijska-vrsta#matura2b
besedilo: »b) Pri $x = \dfrac{3}{2}$ je $q = -\dfrac{1}{2}$ in $|q| < 1$, zato je $S = \dfrac{3}{1 - \left(-\frac{1}{2}\right)} = \dfrac{3}{\frac{3}{2}} = 2$.« -/
theorem matura2b :
    (3 / 2 : ℝ) - 2 = -1 / 2 ∧ (3 : ℝ) / (1 - (-1 / 2)) = 3 / (3 / 2) ∧ (3 : ℝ) / (3 / 2) = 2 ∧
    Tendsto (S 3 (3 / 2 - 2)) atTop (𝓝 2) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  convert vsota 3 (3 / 2 - 2) (by norm_num [abs_of_neg]) using 2; norm_num

/-- Naloga 2 c): za x ∈ (1, 3) je vsota 3/(1 − (x − 2)) = 3/(3 − x) (pri x = 2 je 3/(3 − 2) = 3);
3/(3 − x) = 4 ⇔ 3 − x = 3/4 ⇔ x = 9/4; 9/4 ∈ (1, 3), q = 1/4, 3/(1 − 1/4) = 4.
trditev: MAT-SS-4/geometrijska-vrsta#matura2c
besedilo: »c) Za $x \in (1, 3)$ je vsota $S = \dfrac{3}{1 - (x - 2)} = \dfrac{3}{3 - x}$ (tudi pri $x = 2$, kjer je $S = 3$). Iz enačbe $\dfrac{3}{3 - x} = 4$ sledi $3 - x = \dfrac{3}{4}$ in $x = \dfrac{9}{4}$.« -/
theorem matura2c (x : ℝ) (hx : x ∈ Set.Ioo 1 3) :
    Tendsto (S 3 (x - 2)) atTop (𝓝 (3 / (3 - x))) ∧ (3 : ℝ) / (1 - (x - 2)) = 3 / (3 - x) ∧
    (3 : ℝ) / (3 - 2) = 3 ∧
    (3 / (3 - x) = 4 ↔ 3 - x = 3 / 4) ∧ (3 - x = 3 / 4 ↔ x = 9 / 4) ∧
    (9 / 4 : ℝ) ∈ Set.Ioo 1 3 ∧ (9 / 4 : ℝ) - 2 = 1 / 4 ∧ (3 : ℝ) / (1 - 1 / 4) = 4 := by
  have h3 : 3 - x ≠ 0 := by linarith [hx.2]
  have hq : |x - 2| < 1 := by rw [abs_sub_lt_iff]; constructor <;> linarith [hx.1, hx.2]
  refine ⟨?_, by ring_nf, by norm_num, ⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => by linarith,
    fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩
  · convert vsota 3 (x - 2) hq using 2; ring_nf
  · rw [div_eq_iff h3] at h; linarith
  · rw [h]; norm_num
/-- Predpostavka trditve `matura2c` se da izpolniti (x = 2). -/
example : (2:ℝ) ∈ Set.Ioo 1 3 := by norm_num
/-- Predpostavke trditve `matura2c` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2:ℝ) ∈ Set.Ioo 1 3 := by norm_num
  matura2c (hx := w)

/-- Naloga 2 c), preizkus: 9/4 ∈ (1, 3), q = 9/4 − 2 = 1/4 in vsota je 3/(3/4) = 4.
trditev: MAT-SS-4/geometrijska-vrsta#matura2c-preizkus
besedilo: »c) Preverimo pogoj konvergence: $\dfrac{9}{4}$ leži na intervalu $(1, 3)$, količnik je $q = \dfrac{1}{4}$, vsota pa $\dfrac{3}{3/4} = 4$.« -/
theorem matura2c_preizkus : (9 / 4 : ℝ) ∈ Set.Ioo 1 3 ∧ (9 / 4 : ℝ) - 2 = 1 / 4 ∧ (3 : ℝ) / (1 - 1 / 4) = 3 / (3 / 4) ∧
    (3 : ℝ) / (3 / 4) = 4 ∧ Tendsto (S 3 (9 / 4 - 2)) atTop (𝓝 4) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, vsota_je _ _ _ (by rw [abs_lt]; norm_num) (by norm_num)⟩

/-- Naloga 2 c), RAČUN: 3/(3 − x) = 4 ⇔ x = 9/4 (za x ≠ 3).
trditev: MAT-SS-4/geometrijska-vrsta#matura2c-resi
besedilo: »Iz enačbe $\dfrac{3}{3 - x} = 4$ sledi $3 - x = \dfrac{3}{4}$ in $x = \dfrac{9}{4}$.« -/
theorem matura2c_resi (x : ℝ) (hx : x ≠ 3) : 3 / (3 - x) = 4 ↔ x = 9 / 4 := by
  have h3 : 3 - x ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
  rw [div_eq_iff h3]; constructor <;> intro h <;> linarith
/-- Predpostavka trditve `matura2c_resi` se da izpolniti (x = 0). -/
example : (0:ℝ) ≠ 3 := by norm_num
/-- Predpostavke trditve `matura2c_resi` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≠ 3 := by norm_num
  matura2c_resi (hx := w)

/-- Naloga 2 d): 3/(3 − x) = 1 ⇔ x = 0 (x ≠ 3), 0 ∉ (1, 3), pri x = 0 je q = −2 in vrsta divergira;
za 1 < x < 3 je 3/(3 − x) > 3/2. Torej ni x, za katerega bi vrsta konvergirala z vsoto 1.
trditev: MAT-SS-4/geometrijska-vrsta#matura2d
besedilo: »d) Enačba $\dfrac{3}{3 - x} = 1$ ima edino rešitev $x = 0$. Ta ne leži na intervalu $(1, 3)$: pri $x = 0$ je $q = -2$, vrsta divergira in vsote nima.« -/
theorem matura2d :
    (∀ x : ℝ, x ≠ 3 → (3 / (3 - x) = 1 ↔ x = 0)) ∧ (0 : ℝ) ∉ Set.Ioo 1 3 ∧
    ¬ (∃ L, Tendsto (S 3 (0 - 2)) atTop (𝓝 L)) ∧
    (∀ x ∈ Set.Ioo (1 : ℝ) 3, 3 / 2 < 3 / (3 - x)) ∧
    ¬ ∃ x : ℝ, Tendsto (S 3 (x - 2)) atTop (𝓝 1) := by
  refine ⟨fun x hx => ?_, by norm_num, ?_, fun x hx => ?_, ?_⟩
  · have h3 : 3 - x ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
    rw [div_eq_iff h3]; constructor <;> intro h <;> linarith
  · rw [konvergira_iff 3 _ (by norm_num)]; norm_num
  · rw [div_lt_div_iff₀ (by norm_num) (by linarith [hx.2])]; linarith [hx.1]
  · rintro ⟨x, hx⟩
    have hI := ((matura2a x).1).mp ⟨1, hx⟩
    have := tendsto_nhds_unique hx (matura2c x hI).1
    have h3 : 3 - x ≠ 0 := by linarith [hI.2]
    rw [eq_div_iff h3] at this
    linarith [hI.1]
/-- Predpostavke trditve `matura2d` se dajo izpolniti (x = 2). -/
example := matura2d.2.2.2.1 2 (by norm_num)
example := (matura2d.1 0 (by norm_num)).2 rfl

/-- Naloga 2, odgovor: vrsta konvergira ⇔ 1 < x < 3; pri x = 3/2 je vsota 2; vsota je 4 ⇔ x = 9/4; vsota ni 1 pri nobenem x.
trditev: MAT-SS-4/geometrijska-vrsta#matura2-odgovor
besedilo: »Odgovor: a) vrsta konvergira za $1 < x < 3$; b) vsota je $2$; c) $x = \dfrac{9}{4}$; d) ne, takega $x$ ni.« -/
theorem matura2_odgovor :
    (∀ x : ℝ, (∃ L, Tendsto (S 3 (x - 2)) atTop (𝓝 L)) ↔ 1 < x ∧ x < 3) ∧ Tendsto (S 3 (3 / 2 - 2)) atTop (𝓝 2) ∧
    (∀ x : ℝ, Tendsto (S 3 (x - 2)) atTop (𝓝 4) ↔ x = 9 / 4) ∧ ¬ ∃ x : ℝ, Tendsto (S 3 (x - 2)) atTop (𝓝 1) := by
  refine ⟨fun x => (matura2a x).1, matura2b.2.2.2, fun x => ⟨fun h => ?_, fun h => ?_⟩, matura2d.2.2.2.2⟩
  · have hI := (matura2a x).1.1 ⟨4, h⟩
    have c := matura2c x hI
    exact c.2.2.2.2.1.1 (c.2.2.2.1.1 (tendsto_nhds_unique c.1 h))
  · rw [h]; exact matura2c_preizkus.2.2.2.2

/-- Ustno vprašanje 2: za q ≠ 1 je Sₙ = a₁(1 − qⁿ)/(1 − q), pri |q| < 1 pa Sₙ → a₁/(1 − q)
(trditvi `S_formula`, `vsota`). Ustno vprašanje 3: 1 − 2 + 4 − 8 + … ima delne vsote 1, −1, 3, −5,
divergira; formula bi dala 1/(1 − (−2)) = 1/3.
trditev: MAT-SS-4/geometrijska-vrsta#ustno3
besedilo: »Primer je vrsta $1 - 2 + 4 - 8 + \ldots$ s količnikom $q = -2$. Njene delne vsote so $1, -1, 3, -5, \ldots$ in skačejo vse dlje gor in dol. Zaporedje delnih vsot zato nima limite in vrsta divergira. Formula $\dfrac{a_1}{1 - q}$ bi dala $\dfrac{1}{3}$« -/
theorem ustno3 :
    (S 1 (-2) 1 = 1 ∧ S 1 (-2) 2 = -1 ∧ S 1 (-2) 3 = 3 ∧ S 1 (-2) 4 = -5) ∧
    (1 - 2 + 4 - 8 : ℝ) = -5 ∧
    ¬ (∃ L, Tendsto (S 1 (-2)) atTop (𝓝 L)) ∧ (1 : ℝ) / (1 - (-2)) = 1 / 3 := by
  refine ⟨?_, by norm_num, ?_, by norm_num⟩
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]
  · rw [konvergira_iff 1 _ one_ne_zero]; norm_num

/-! ## Preveri se -/

/-- Preveri se 1: 9 + 3 + 1 + … ima vsoto 9/(1 − 1/3) = 13,5; 10 − 5 + 2,5 − … ima vsoto 20/3;
0,5 + 0,05 + … ima vsoto 5/9; 1 − 1 + 1 − … (q = −1) divergira.
trditev: MAT-SS-4/geometrijska-vrsta#kviz1
besedilo: »Tu je $q = \frac{1}{3}$, torej $|q| < 1$. Vrsta konvergira, vsota je $\frac{9}{1 - 1/3} = 13{,}5$.« -/
theorem kviz1 :
    Tendsto (S 9 (1 / 3)) atTop (𝓝 13.5) ∧ Tendsto (S 10 (-1 / 2)) atTop (𝓝 (20 / 3)) ∧
    Tendsto (S 0.5 0.1) atTop (𝓝 (5 / 9)) ∧ ¬ (∃ L, Tendsto (S 1 (-1)) atTop (𝓝 L)) ∧
    (9 : ℝ) / (1 - 1 / 3) = 13.5 ∧ (0.5 : ℝ) / 0.9 = 5 / 9 := by
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · convert vsota 9 (1 / 3) (by rw [abs_of_pos (by norm_num)]; norm_num) using 2; norm_num
  · convert vsota 10 (-1 / 2) (by rw [abs_of_neg (by norm_num)]; norm_num) using 2; norm_num
  · convert vsota 0.5 0.1 (by rw [abs_of_pos (by norm_num)]; norm_num) using 2; norm_num
  · rw [konvergira_iff 1 _ one_ne_zero]; norm_num

/-- Preveri se 1: vrsta 10 − 5 + 2,5 − … ima izmenične predznake, q = −1/2, |q| < 1 in vsoto 10/(1 + 1/2) = 20/3.
trditev: MAT-SS-4/geometrijska-vrsta#kviz1-menjajoca
besedilo: »Menjajoči predznaki ne pomenijo divergence. $q = -\frac{1}{2}$, $|q| < 1$, vsota je $\frac{20}{3}$.« -/
theorem kviz1_menjajoca : (List.range 3).map (fun k => (10 : ℝ) * (-(1 / 2)) ^ k) = [10, -5, 2.5] ∧
    |(-(1 / 2) : ℝ)| < 1 ∧ (10 : ℝ) / (1 - -(1 / 2)) = 20 / 3 ∧ Tendsto (S 10 (-(1 / 2))) atTop (𝓝 (20 / 3)) := by
  have q : |(-(1 / 2) : ℝ)| < 1 := by rw [abs_lt]; norm_num
  exact ⟨by norm_num [List.range_succ], q, by norm_num, vsota_je _ _ _ q (by norm_num)⟩

/-- Preveri se 1: vrsta 0,5 + 0,05 + 0,005 + … ima q = 0,1 in konvergira k 0,5/0,9 = 5/9.
trditev: MAT-SS-4/geometrijska-vrsta#kviz1-desetinke
besedilo: »Tu je $q = 0{,}1$; vrsta konvergira k $\frac{0{,}5}{0{,}9} = \frac{5}{9}$.« -/
theorem kviz1_desetinke : (List.range 3).map (fun k => (0.5 : ℝ) * 0.1 ^ k) = [0.5, 0.05, 0.005] ∧
    (0.5 : ℝ) / (1 - 0.1) = 0.5 / 0.9 ∧ (0.5 : ℝ) / 0.9 = 5 / 9 ∧ Tendsto (S 0.5 0.1) atTop (𝓝 (5 / 9)) :=
  ⟨by norm_num [List.range_succ], by norm_num, by norm_num, vsota_je _ _ _ (by rw [abs_lt]; norm_num) (by norm_num)⟩

/-- Preveri se 1, odgovor: pri 1 − 1 + 1 − … je q = −1, |q| = 1, delne vsote 1, 0, 1, 0 nimajo limite.
trditev: MAT-SS-4/geometrijska-vrsta#kviz1-izjema
besedilo: »Pri $1 - 1 + 1 - \dots$ je $q = -1$, torej $|q| = 1$. Delne vsote $1, 0, 1, 0, \dots$ se ne ustalijo, zato vrsta divergira.« -/
theorem kviz1_izjema : |(-1 : ℝ)| = 1 ∧ (S 1 (-1) 1 = 1 ∧ S 1 (-1) 2 = 0 ∧ S 1 (-1) 3 = 1 ∧ S 1 (-1) 4 = 0) ∧
    ¬ ∃ L, Tendsto (S 1 (-1)) atTop (𝓝 L) :=
  ⟨by norm_num, (divergenca_primeri 0).2.2.2, divergenca_minus1.2⟩

/-- Preveri se 2: 1 + 1 + 1 + … (pozitivni členi) divergira.
trditev: MAT-SS-4/geometrijska-vrsta#kviz2
besedilo: »Pozitivni členi ne zadoščajo ($1 + 1 + 1 + \dots$ divergira),« -/
theorem kviz2 : ¬ (∃ L, Tendsto (S 1 1) atTop (𝓝 L)) := by
  rw [konvergira_iff 1 _ one_ne_zero]; norm_num

/-- Preveri se 2: v Sₙ = a₁(1 − qⁿ)/(1 − q) gre pri |q| < 1 potenca qⁿ proti 0, zato gre Sₙ proti a₁/(1 − q).
trditev: MAT-SS-4/geometrijska-vrsta#kviz2-odgovor
besedilo: »V $S_n = a_1 \cdot \frac{1 - q^n}{1 - q}$ gre pri $|q| < 1$ potenca $q^n$ proti $0$, zato gre $S_n$ proti $\frac{a_1}{1 - q}$.« -/
theorem kviz2_odgovor (a₁ q : ℝ) (hq : |q| < 1) : (∀ n, S a₁ q n = a₁ * ((1 - q ^ n) / (1 - q))) ∧
    Tendsto (fun n : ℕ => q ^ n) atTop (𝓝 0) ∧ Tendsto (S a₁ q) atTop (𝓝 (a₁ / (1 - q))) :=
  ⟨S_formula_minus a₁ q (fun h => by rw [h] at hq; norm_num at hq), pot_nic q hq, vsota a₁ q hq⟩
/-- Predpostavka trditve `kviz2_odgovor` se da izpolniti (a₁ = 6, q = 1/3). -/
example := kviz2_odgovor 6 (1 / 3) (by rw [abs_lt]; norm_num)

/-- Preveri se 3: 20 + 15 + 11,25 + …: q = 15/20 = 0,75, S = 20/(1 − 0,75) = 20/0,25 = 80;
napačni odgovori: 20 + 15 + 11,25 = 46,25 in 20/(1 + 0,75) ≈ 11,4.
trditev: MAT-SS-4/geometrijska-vrsta#kviz3
besedilo: »$q = \frac{15}{20} = 0{,}75$, $S = \frac{20}{1 - 0{,}75} = \frac{20}{0{,}25} = 80$.« -/
theorem kviz3 :
    (15 : ℝ) / 20 = 0.75 ∧ (11.25 : ℝ) / 15 = 0.75 ∧ (20 : ℝ) / (1 - 0.75) = 20 / 0.25 ∧
    (20 : ℝ) / 0.25 = 80 ∧ Tendsto (S 20 0.75) atTop (𝓝 80) ∧ (20 + 15 + 11.25 : ℝ) = 46.25 ∧
    (11.35 ≤ (20 : ℝ) / (1 + 0.75) ∧ (20 : ℝ) / (1 + 0.75) < 11.45) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  convert vsota 20 0.75 (by rw [abs_of_pos (by norm_num)]; norm_num) using 2; norm_num

/-- Preveri se 4, korak (1) ni napačen: 6/3 = 12/6 = 2.
trditev: MAT-SS-4/geometrijska-vrsta#kviz4-kolicnik
besedilo: »$\frac{6}{3} = \frac{12}{6} = 2$.« -/
theorem kviz4_kolicnik : (6 : ℝ) / 3 = 12 / 6 ∧ (12 : ℝ) / 6 = 2 := by norm_num

/-- Preveri se 4, korak (3): račun 3/(1 − 2) = 3/(−1) = −3 je pravilen, a −3 ni vsota vrste 3 + 6 + 12 + …, ker ta divergira.
trditev: MAT-SS-4/geometrijska-vrsta#kviz4-racun
besedilo: »Račun $\frac{3}{-1} = -3$ je pravilen. Napaka je prej: formule tu sploh ne smemo uporabiti.« -/
theorem kviz4_racun : (3 : ℝ) / (1 - 2) = 3 / -1 ∧ (3 : ℝ) / -1 = -3 ∧ ¬ Tendsto (S 3 2) atTop (𝓝 (-3)) :=
  ⟨by norm_num, by norm_num, fun h => napaka_formula.2.2.1 ⟨_, h⟩⟩

/-- Preveri se 4: delne vsote 3, 9, 21, … vrste 3 + 6 + 12 + … so pozitivne in rastejo brez meje, zato vsota ne more biti −3.
trditev: MAT-SS-4/geometrijska-vrsta#kviz4-delne
besedilo: »Vsota pozitivnih števil ne more biti negativna. Delne vsote $3, 9, 21, \dots$ rastejo brez meje.« -/
theorem kviz4_delne : (S 3 2 1 = 3 ∧ S 3 2 2 = 9 ∧ S 3 2 3 = 21) ∧ Tendsto (S 3 2) atTop atTop ∧
    ∀ (a : ℕ → ℝ) (L : ℝ), (∀ k, 0 < a k) → Tendsto (fun n => ∑ k ∈ range n, a k) atTop (𝓝 L) → 0 < L := by
  refine ⟨napaka_formula.2.2.2.2.1, raste 3 2 (by norm_num) (by norm_num), fun a L ha hL => ?_⟩
  have hm : Monotone fun n => ∑ k ∈ range n, a k :=
    monotone_nat_of_le_succ fun n => by rw [sum_range_succ]; linarith [ha n]
  have := hm.ge_of_tendsto hL 1
  simp only [sum_range_one] at this
  linarith [ha 0]
/-- Predpostavke trditve `kviz4_delne` se dajo izpolniti (1/2 + 1/4 + … = 1). -/
example := kviz4_delne.2.2 (fun k => 1 / 2 * (1 / 2) ^ k) 1 (fun k => by positivity) napaka_polovice.1

/-- Preveri se 4, odgovor: pri q = 2 je |q| > 1, zato vrsta 3 + 6 + 12 + … divergira in a₁/(1 − q) ni njena vsota.
trditev: MAT-SS-4/geometrijska-vrsta#kviz4-odgovor
besedilo: »Pri $q = 2$ je $|q| > 1$, zato vrsta divergira. Formula $S = \frac{a_1}{1-q}$ tu ne velja.« -/
theorem kviz4_odgovor : |(2 : ℝ)| > 1 ∧ (¬ ∃ L, Tendsto (S 3 2) atTop (𝓝 L)) ∧
    ¬ Tendsto (S 3 2) atTop (𝓝 (3 / (1 - 2))) :=
  ⟨by norm_num, napaka_formula.2.2.1, fun h => napaka_formula.2.2.1 ⟨_, h⟩⟩

/-- Preveri se 5: žogica z 1 m, q = 0,5: dvigi 0,5/(1 − 0,5) = 1, s = 1 + 2·1 = 3; napačni odgovori
1/(1 − 0,5) = 2 in 2·2 = 4.
trditev: MAT-SS-4/geometrijska-vrsta#kviz5
besedilo: »Prvi padec $1\,\mathrm{m}$, dvigi $0{,}5 + 0{,}25 + \dots = \frac{0{,}5}{1 - 0{,}5} = 1\,\mathrm{m}$, ki jih žogica prepotuje dvakrat: $s = 1\,\mathrm{m} + 2 \cdot 1\,\mathrm{m} = 3\,\mathrm{m}$.« -/
theorem kviz5 :
    (0.5 : ℝ) / (1 - 0.5) = 1 ∧ (1 : ℝ) + 2 * 1 = 3 ∧ Tendsto (fun n => 1 + 2 * S 0.5 0.5 n) atTop (𝓝 3) ∧
    (1 : ℝ) / (1 - 0.5) = 2 ∧ (2 : ℝ) * 2 = 4 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  have := ((vsota 0.5 0.5 (by rw [abs_of_pos (by norm_num)]; norm_num)).const_mul 2).const_add 1
  convert this using 2; norm_num

/-- RAČUN: 0,07/(1 − 0,1) = 7/90, 6/5 + 7/90 = 23/18, 115/90 = 23/18, 3/(1 − (−1/2)) = 2, 3/(3 − 2) = 3,
3/(1 − 1/4) = 4, 1 − 2 + 4 − 8 = −5, 1/(1 − (−2)) = 1/3; 3/(1 − (x − 2)) = 3/(3 − x).
pomozno -/
theorem racun :
    (0.07 : ℝ) / (1 - 0.1) = 7 / 90 ∧ (6 / 5 + 7 / 90 : ℝ) = 23 / 18 ∧ (115 / 90 : ℝ) = 23 / 18 ∧
    (3 : ℝ) / (1 - (-1 / 2)) = 2 ∧ (3 : ℝ) / (3 - 2) = 3 ∧ (3 : ℝ) / (1 - 1 / 4) = 4 ∧
    (1 - 2 + 4 - 8 : ℝ) = -5 ∧ (1 : ℝ) / (1 - (-2)) = 1 / 3 ∧
    ∀ x : ℝ, (3 : ℝ) / (1 - (x - 2)) = 3 / (3 - x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, fun x => by ring_nf⟩

end Evklid.Lekcije.MAT_SS_4.GeometrijskaVrsta
