/-
vir: content/lessons/MAT-SS-4/zaporedja.md
sha256: 24c03c4d50e9da114f886ff9bb91a1ef2bb1c0a23c48b8a68ee1d2c1e80b2931
Model: zaporedje je funkcija a : ℕ → ℝ, gledana pri n ≥ 1; lim aₙ = L je `Tendsto a atTop (𝓝 L)` (izreka `def_limite` in
  `povzetek_limita` povesta, da je to definicija iz lekcije); okolica je odprti interval (L − ε, L + ε). Enote so izpuščene.
Ni v Leanu: zapis lim aₙ = L in imena pojmov (definicije), besedila nalog, vprašanja in navodila;
  graf in simulacija (pike, pas okoli premice); analogija s cesto in sodnikom kot zgodba
  (dokazana sta oba primera iz nje: 1/n z n₀ = 10 in n₀ = 1000 ter (−1)ⁿ pri ε = 1/2); modeliranje
  zgodb (pohod, avto, zdravilo, potovanje): dokazane so formule in računi iz lekcije, ne to, da opisujejo
  resničnost; zaokrožene vrednosti (≈ 67, 80, 86, 89; ≈ 98,99; ≈ 1,01; ≈ 99,01; ≈ 1,667) so dokazane kot
  meje; zaporedje približkov √2 je dokazano kot ⌊10ⁿ√2⌋/10ⁿ (naraščajoče, < 1,5, limita √2), štirje
  zapisani približki pa kot števila; definicije (zaporedje, končno/neskončno, rekurziven zapis) niso
  trditve; točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.Zaporedja

open Filter Topology Finset

/-- Pomožno: lim 1/n = 0 (razlaga 9, »znane limite«).
trditev: MAT-SS-4/zaporedja#lim-1-n
besedilo: »$$\lim\limits_{n \to \infty} \frac{1}{n} = 0$$« -/
theorem lim_1_n : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) :=
  tendsto_one_div_atTop_nhds_zero_nat

/-- Razlaga 9: limita konstantnega zaporedja je ta konstanta (lim c = c).
trditev: MAT-SS-4/zaporedja#lim-konst
besedilo: »$\lim\limits_{n \to \infty} c = c$ za konstanto $c$« -/
theorem lim_konst (c : ℝ) : Tendsto (fun _ : ℕ => c) atTop (𝓝 c) := tendsto_const_nhds

/-- Razlaga 9: za konvergentni zaporedji je limita vsote vsota limit, limita produkta produkt limit
in limita količnika količnik limit (če limita imenovalca ni 0).
trditev: MAT-SS-4/zaporedja#lim-pravila
besedilo: »Za konvergentni zaporedji velja: limita vsote je vsota limit, limita produkta je produkt limit, limita količnika je količnik limit (če limita imenovalca ni $0$).« -/
theorem lim_pravila (a b : ℕ → ℝ) (A B : ℝ) (ha : Tendsto a atTop (𝓝 A))
    (hb : Tendsto b atTop (𝓝 B)) :
    Tendsto (fun n => a n + b n) atTop (𝓝 (A + B)) ∧ Tendsto (fun n => a n * b n) atTop (𝓝 (A * B)) ∧
    (B ≠ 0 → Tendsto (fun n => a n / b n) atTop (𝓝 (A / B))) :=
  ⟨ha.add hb, ha.mul hb, fun h => ha.div hb h⟩

/-- Predpostavke trditev `lim_pravila`, `konvergentno_omejeno` in `limita_enolicna` se dajo izpolniti
(konstantni zaporedji 0 in 1). -/
example : Tendsto (fun _ : ℕ => (0:ℝ)) atTop (𝓝 0) ∧ Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1) :=
  ⟨tendsto_const_nhds, tendsto_const_nhds⟩
/-- Predpostavke trditve `lim_pravila` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Tendsto (fun _ : ℕ => (0:ℝ)) atTop (𝓝 0) ∧ Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1) :=
    ⟨tendsto_const_nhds, tendsto_const_nhds⟩
  lim_pravila (ha := w.1) (hb := w.2)

/-- Primer 4, obrazec: lim 1/n = 0, povedano z ε: za vsak ε > 0 je 1/n od nekega n₀ naprej manj kot ε od 0.
trditev: MAT-SS-4/zaporedja#lim-1-n-eps
besedilo: »$\lim\limits_{n \to \infty} \dfrac{1}{n} = 0$« -/
theorem lim_1_n_eps : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧
    ∀ ε > (0 : ℝ), ∃ n₀ : ℕ, ∀ n > n₀, |1 / (n : ℝ) - 0| < ε := by
  refine ⟨lim_1_n, fun ε hε => ?_⟩
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 lim_1_n ε hε
  exact ⟨N, fun n hn => hN n hn.le⟩
/-- Predpostavka trditve `lim_1_n_eps` se da izpolniti (ε = 0,1). -/
example := lim_1_n_eps.2 0.1 (by norm_num)

/-- Ponovitev: lim 1/n = 0; pri danem ε > 0 so v okolici (−ε, ε) vsi členi z n > 1/ε.
trditev: MAT-SS-4/zaporedja#ponovitev-1-n
besedilo: »$\lim\limits_{n \to \infty} \frac{1}{n} = 0$ (na pamet)« -/
theorem ponovitev_1_n : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧
    ∀ (ε : ℝ) (n : ℕ), 0 < ε → 1 / ε < n → |1 / (n : ℝ)| < ε := by
  refine ⟨lim_1_n, fun ε n hε hn => ?_⟩
  have h0 : (0 : ℝ) < n := (by positivity : (0 : ℝ) < 1 / ε).trans hn
  rw [abs_of_pos (by positivity)]
  rw [div_lt_iff₀ hε] at hn
  rw [div_lt_iff₀ h0]; linarith
/-- Predpostavke trditve `ponovitev_1_n` se dajo izpolniti (ε = 0,1, n = 11). -/
example := ponovitev_1_n.2 0.1 11 (by norm_num) (by norm_num)

/-- Razlaga 9: ulomek s konstanto c v števcu in potenco nᵏ (k ≥ 1) v imenovalcu gre proti 0.
trditev: MAT-SS-4/zaporedja#lim-c-nk
besedilo: »ulomki s konstanto v števcu in potenco $n$ v imenovalcu, ki gredo proti $0$« -/
theorem lim_c_nk (c : ℝ) (k : ℕ) (hk : 1 ≤ k) : Tendsto (fun n : ℕ => c / (n : ℝ) ^ k) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop ((tendsto_pow_atTop (by omega)).comp tendsto_natCast_atTop_atTop)
/-- Predpostavka trditve `lim_c_nk` se da izpolniti (3/n²). -/
example := lim_c_nk 3 2 (by norm_num)

/-- Pomožno: če sta zaporedji enaki za vse n ≥ 1, imata isto limito.
pomozno -/
theorem lim_od_1 {f g : ℕ → ℝ} {L : ℝ} (h : ∀ n, 1 ≤ n → f n = g n) (hg : Tendsto g atTop (𝓝 L)) :
    Tendsto f atTop (𝓝 L) :=
  hg.congr' (eventually_atTop.2 ⟨1, fun n hn => (h n hn).symm⟩)

/-! ## Uvod: pohod in vožnja -/

/-- Zaporedje, ki se od vsakega n ≥ 1 do n + 1 strogo poveča, je strogo naraščajoče od indeksa 1 naprej.
pomozno -/
theorem strogo_od_1 (a : ℕ → ℝ) (h : ∀ n, 1 ≤ n → a n < a (n + 1)) (m n : ℕ) (hm : 1 ≤ m) (hmn : m < n) :
    a m < a n := by
  induction n, hmn using Nat.le_induction with
  | base => exact h m hm
  | succ n hn ih => exact ih.trans (h n (by omega))

/-- Zaporedje, ki od indeksa 1 naprej narašča in je navzgor omejeno, ima limito; ta je zgornja meja.
pomozno -/
theorem konvergira_od_1 (a : ℕ → ℝ) (M : ℝ) (hm : ∀ n, 1 ≤ n → a n ≤ a (n + 1)) (hb : ∀ n, 1 ≤ n → a n ≤ M) :
    ∃ L, Tendsto a atTop (𝓝 L) ∧ ∀ n, 1 ≤ n → a n ≤ L := by
  have mo : Monotone fun n => a (n + 1) := monotone_nat_of_le_succ fun n => hm (n + 1) (by omega)
  have bd : BddAbove (Set.range fun n => a (n + 1)) := ⟨M, by rintro _ ⟨n, rfl⟩; exact hb (n + 1) (by omega)⟩
  refine ⟨_, (tendsto_add_atTop_iff_nat 1).1 (tendsto_atTop_ciSup mo bd), fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact le_ciSup bd k

/-- Uvod, razlaga 2: pohod, a₁ = 8, aₙ₊₁ = aₙ/2 ⇒ 8; 4; 2; 1; 0,5 in aₙ → 0.
trditev: MAT-SS-4/zaporedja#pohod
besedilo: »Oddaljenosti od koče ob polnih urah so $8$; $4$; $2$; $1$; $0{,}5$ … kilometra.« -/
theorem pohod (a : ℕ → ℝ) (h1 : a 1 = 8) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2) :
    (a 2 = 4 ∧ a 3 = 2 ∧ a 4 = 1 ∧ a 5 = 1 / 2) ∧ Tendsto a atTop (𝓝 0) := by
  have e : ∀ n, 1 ≤ n → a n = 16 * (1 / 2) ^ n := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih => rw [h n hn, ih, pow_succ]; ring
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rw [e 2 (by norm_num)]; norm_num
  · rw [e 3 (by norm_num)]; norm_num
  · rw [e 4 (by norm_num)]; norm_num
  · rw [e 5 (by norm_num)]; norm_num
  · have := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num)).const_mul 16
    rw [mul_zero] at this
    exact lim_od_1 e this
/-- Predpostavke trditve `pohod` se dajo izpolniti. -/
example : ∃ a : ℕ → ℝ, a 1 = 8 ∧ ∀ n, 1 ≤ n → a (n + 1) = a n / 2 :=
  ⟨fun n => 16 * (1 / 2) ^ n, by norm_num, fun n _ => by simp only [pow_succ]; ring⟩
/-- Predpostavke trditve `pohod` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a : ℕ → ℝ, a 1 = 8 ∧ ∀ n, 1 ≤ n → a (n + 1) = a n / 2 :=
    ⟨fun n => 16 * (1 / 2) ^ n, by norm_num, fun n _ => by simp only [pow_succ]; ring⟩
  (fun _ => trivial) (pohod (a := w.choose) (h1 := w.choose_spec.1) (h := w.choose_spec.2))

/-- Uvod, primer 2: povprečna hitrost vₙ = 200n/(2n + 1): v₁ ≈ 67, v₂ = 80, v₃ ≈ 86, v₄ ≈ 89
(vse zaokrožene na celo), vₙ < 100 za vsak n in vₙ narašča.
trditev: MAT-SS-4/zaporedja#hitrosti
besedilo: »Navigacija po vsaki uri vožnje izpiše povprečno hitrost celotne poti: približno $67$, $80$, $86$, $89$ … $\text{km/h}$.« -/
theorem hitrosti :
    (66.5 ≤ (200 * 1 / (2 * 1 + 1) : ℝ) ∧ (200 * 1 / (2 * 1 + 1) : ℝ) < 67.5) ∧
    (200 * 2 / (2 * 2 + 1) : ℝ) = 80 ∧
    (85.5 ≤ (200 * 3 / (2 * 3 + 1) : ℝ) ∧ (200 * 3 / (2 * 3 + 1) : ℝ) < 86.5) ∧
    (88.5 ≤ (200 * 4 / (2 * 4 + 1) : ℝ) ∧ (200 * 4 / (2 * 4 + 1) : ℝ) < 89.5) ∧
    (∀ n : ℕ, 200 * (n : ℝ) / (2 * n + 1) < 100) ∧
    (∀ n : ℕ, 200 * (n : ℝ) / (2 * n + 1) < 200 * ((n : ℝ) + 1) / (2 * (n + 1) + 1)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun n => ?_, fun n => ?_⟩
  · rw [div_lt_iff₀ (by positivity)]; linarith
  · rw [div_lt_div_iff₀ (by positivity) (by positivity)]; nlinarith

/-! ## Razlaga 2–5: aₙ = 2 − 1/n -/

/-- Razlaga 2–3: aₙ = 2 − 1/n: a₁ = 1, a₂ = 1,5, a₃ = 5/3 ≈ 1,667; tabela a₅ = 1,8, a₁₀ = 1,9,
a₁₀₀ = 1,99; razdalja do 2 je 1/n.
trditev: MAT-SS-4/zaporedja#tabela
besedilo: »Člen izračunaš tako, da vstaviš indeks: $a_1 = 1$, $a_2 = 1{,}5$, $a_3 \approx 1{,}667$.« -/
theorem tabela :
    (2 - 1 / 1 : ℝ) = 1 ∧ (2 - 1 / 2 : ℝ) = 1.5 ∧ (2 - 1 / 3 : ℝ) = 5 / 3 ∧
    (1.6665 ≤ (5 / 3 : ℝ) ∧ (5 / 3 : ℝ) < 1.6675) ∧
    (2 - 1 / 5 : ℝ) = 1.8 ∧ (2 - 1 / 10 : ℝ) = 1.9 ∧ (2 - 1 / 100 : ℝ) = 1.99 ∧
    ∀ n : ℕ, |(2 - 1 / (n : ℝ)) - 2| = 1 / n := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    fun n => ?_⟩
  rw [show (2 - 1 / (n : ℝ)) - 2 = -(1 / n) by ring, abs_neg, abs_of_nonneg (by positivity)]

/-- Razlaga 3, tabela za aₙ = 2 − 1/n: vrstice (n, aₙ, razdalja do 2) so (1; 1; 1), (2; 1,5; 0,5), (5; 1,8; 0,2),
(10; 1,9; 0,1) in (100; 1,99; 0,01).
trditev: MAT-SS-4/zaporedja#tabela-vrstice
besedilo: »| 1 | $1$ | $1$ | | 2 | $1{,}5$ | $0{,}5$ | | 5 | $1{,}8$ | $0{,}2$ | | 10 | $1{,}9$ | $0{,}1$ | | 100 | $1{,}99$ | $0{,}01$ |« -/
theorem tabela_vrstice :
    let a : ℕ → ℝ := fun n => 2 - 1 / (n : ℝ)
    (a 1 = 1 ∧ |a 1 - 2| = 1) ∧ (a 2 = 1.5 ∧ |a 2 - 2| = 0.5) ∧ (a 5 = 1.8 ∧ |a 5 - 2| = 0.2) ∧
    (a 10 = 1.9 ∧ |a 10 - 2| = 0.1) ∧ (a 100 = 1.99 ∧ |a 100 - 2| = 0.01) := by
  intro a
  simp only [a, (tabela).2.2.2.2.2.2.2]
  norm_num

/-- Razlaga 4: pri aₙ = 2 − 1/n je vsaka pika višje od prejšnje (aₙ < aₙ₊₁, n ≥ 1), pri zaporedju s pohoda (a₁ = 8,
aₙ₊₁ = aₙ/2) pa vsaka nižje od prejšnje.
trditev: MAT-SS-4/zaporedja#pike-gor-dol
besedilo: »Na grafu zaporedja $2 - \dfrac{1}{n}$ je vsaka pika višje od prejšnje, kot cesta, ki gre ves čas navkreber. Pike s pohoda se ves čas spuščajo.« -/
theorem pike_gor_dol :
    (∀ n : ℕ, 1 ≤ n → 2 - 1 / (n : ℝ) < 2 - 1 / ((n + 1 : ℕ) : ℝ)) ∧
    ∀ p : ℕ → ℝ, p 1 = 8 → (∀ n, 1 ≤ n → p (n + 1) = p n / 2) → ∀ n, 1 ≤ n → p (n + 1) < p n := by
  refine ⟨fun n hn => ?_, fun p h1 h n hn => ?_⟩
  · have : (0 : ℝ) < n := by exact_mod_cast hn
    have := one_div_lt_one_div_of_lt this (show (n : ℝ) < ((n + 1 : ℕ) : ℝ) by push_cast; linarith)
    linarith
  · have pos : 0 < p n := by
      induction n, hn using Nat.le_induction with
      | base => rw [h1]; norm_num
      | succ n hn ih => rw [h n hn]; linarith
    rw [h n hn]; linarith
/-- Predpostavke trditve `pike_gor_dol` se dajo izpolniti (pₙ = 16·(1/2)ⁿ). -/
example := pike_gor_dol.2 (fun n => 16 * (1 / 2) ^ n) (by norm_num) (fun n _ => by simp only [pow_succ]; ring) 1 le_rfl

/-- Razlaga 4: če je razlika aₙ₊₁ − aₙ pozitivna za vsak n ≥ 1, je aₘ < aₙ za vse 1 ≤ m < n.
trditev: MAT-SS-4/zaporedja#razlika-pozitivna
besedilo: »če je pozitivna za vsak $n$, zaporedje strogo narašča.« -/
theorem razlika_pozitivna (a : ℕ → ℝ) (h : ∀ n, 1 ≤ n → 0 < a (n + 1) - a n) :
    ∀ m n, 1 ≤ m → m < n → a m < a n := strogo_od_1 a fun n hn => sub_pos.1 (h n hn)
/-- Predpostavke trditve `razlika_pozitivna` se dajo izpolniti (aₙ = n). -/
example := razlika_pozitivna (fun n => (n : ℝ)) (fun n _ => by push_cast; linarith) 1 5 le_rfl (by norm_num)

/-- Razlaga 4: aₙ₊₁ − aₙ = 1/n − 1/(n + 1) = 1/(n(n + 1)) > 0 za aₙ = 2 − 1/n, zato je zaporedje
strogo naraščajoče (n ≥ 1).
trditev: MAT-SS-4/zaporedja#narasca
besedilo: »$$a_{n+1} - a_n = \frac{1}{n} - \frac{1}{n+1} = \frac{1}{n(n+1)} > 0,$$« -/
theorem narasca (n : ℕ) (hn : 1 ≤ n) :
    (2 - 1 / ((n : ℝ) + 1)) - (2 - 1 / (n : ℝ)) = 1 / n - 1 / (n + 1) ∧
    1 / (n : ℝ) - 1 / (n + 1) = 1 / (n * (n + 1)) ∧ 0 < 1 / ((n : ℝ) * (n + 1)) := by
  have : (1 : ℝ) ≤ n := by exact_mod_cast hn
  refine ⟨by ring, ?_, by positivity⟩
  field_simp; ring

/-- Predpostavka `1 ≤ n` trditev `narasca`, `omejeno`, `pas_01`, `primer1` in `napaka_blizje` se da izpolniti
(n = 1). -/
example : 1 ≤ (1:ℕ) := le_rfl
/-- Predpostavke trditve `narasca` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ (1:ℕ) := le_rfl
  narasca (hn := w)

/-- Razlaga 4: za zaporedje s pozitivnimi členi je aₙ₊₁ > aₙ natanko tedaj, ko je aₙ₊₁/aₙ > 1.
trditev: MAT-SS-4/zaporedja#kolicnik
besedilo: »Pri zaporedju s samimi pozitivnimi členi lahko namesto razlike pogledamo količnik $\dfrac{a_{n+1}}{a_n}$ in ga primerjamo z $1$.« -/
theorem kolicnik (x y : ℝ) (hx : 0 < x) : x < y ↔ 1 < y / x := by
  rw [lt_div_iff₀ hx, one_mul]
/-- Predpostavka trditve `kolicnik` se da izpolniti (x = 1). -/
example : (0:ℝ) < 1 := one_pos
/-- Predpostavke trditve `kolicnik` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 1 := one_pos
  kolicnik (hx := w)

/-- Razlaga 5 in »Premisli«: 1 ≤ 2 − 1/n < 2 za vsak n ≥ 1; noben člen ni enak 2.
trditev: MAT-SS-4/zaporedja#omejeno
besedilo: »Pri našem zaporedju velja $1 \le a_n < 2$.« -/
theorem omejeno (n : ℕ) (hn : 1 ≤ n) :
    1 ≤ 2 - 1 / (n : ℝ) ∧ 2 - 1 / (n : ℝ) < 2 ∧ 2 - 1 / (n : ℝ) ≠ 2 := by
  have h : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have h1 : 1 / (n : ℝ) ≤ 1 := by rw [div_le_one (by linarith)]; exact h
  have h2 : 0 < 1 / (n : ℝ) := by positivity
  exact ⟨by linarith, by linarith, by linarith⟩
/-- Predpostavke trditve `omejeno` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ (1:ℕ) := le_rfl
  omejeno (hn := w)

/-- Razlaga 5, »Premisli«: za n ≥ 1 je 1/n > 0, zato je aₙ = 2 − 1/n < 2: 2 je zgornja meja, ki je ne doseže noben člen
(tudi a₁₀₀₀₀₀₀ = 1,999999 ne).
trditev: MAT-SS-4/zaporedja#premisli-2
besedilo: »Ulomek $\dfrac{1}{n}$ je vedno pozitiven, zato je $a_n < 2$. Število $2$ je zgornja meja, a ga noben člen ne doseže.« -/
theorem premisli_2 :
    (∀ n : ℕ, 1 ≤ n → 0 < 1 / (n : ℝ) ∧ 2 - 1 / (n : ℝ) < 2) ∧
    (¬ ∃ n : ℕ, 1 ≤ n ∧ 2 - 1 / (n : ℝ) = 2) ∧ (2 - 1 / ((1000000 : ℕ) : ℝ) : ℝ) = 1.999999 := by
  refine ⟨fun n hn => ?_, fun ⟨n, hn, h⟩ => (omejeno n hn).2.2 h, by norm_num⟩
  have : (0 : ℝ) < n := by exact_mod_cast hn
  exact ⟨by positivity, (omejeno n hn).2.1⟩
/-- Predpostavka trditve `premisli_2` se da izpolniti (n = 1000000). -/
example := premisli_2.1 1000000 (by norm_num)

/-- Razlaga 6: okolica s polmerom ε: |x − L| < ε ⇔ x ∈ (L − ε, L + ε).
trditev: MAT-SS-4/zaporedja#okolica
besedilo: »Na navpični osi pas zajame odprti interval $(L - \varepsilon, L + \varepsilon)$: vsa števila, ki so od $L$ oddaljena manj kot $\varepsilon$.« -/
theorem okolica (x L ε : ℝ) : |x - L| < ε ↔ x ∈ Set.Ioo (L - ε) (L + ε) := by
  rw [abs_sub_lt_iff, Set.mem_Ioo]; constructor <;> intro h <;> constructor <;> linarith [h.1, h.2]

/-- Razlaga 7: pri ε = 0,1 je |aₙ − 2| < 0,1 natanko za n > 10 (a₁, …, a₁₀ so zunaj, a₁₀ = 1,9 na robu).
trditev: MAT-SS-4/zaporedja#pas-01
besedilo: »Razdalja pike do $2$ je $\dfrac{1}{n}$, zato so pike $a_1$ do $a_{10}$ zunaj pasu ($a_{10} = 1{,}9$ leži ravno na robu), vse od $a_{11}$ naprej pa v njem.« -/
theorem pas_01 (n : ℕ) (hn : 1 ≤ n) : |(2 - 1 / (n : ℝ)) - 2| < 0.1 ↔ 10 < n := by
  rw [(tabela).2.2.2.2.2.2.2 n]
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  rw [div_lt_iff₀ h]
  constructor
  · intro h'; have : (10 : ℝ) < n := by linarith
    exact_mod_cast this
  · intro h'; have : (10 : ℝ) < n := by exact_mod_cast h'
    linarith
/-- Predpostavke trditve `pas_01` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ (1:ℕ) := le_rfl
  pas_01 (hn := w)

/-- Razlaga 7, »Premisli«: zunaj okolice 2 s polmerom 0,01 je natanko 100 členov: a₁, …, a₁₀₀
(a₁₀₀ = 1,99 je na robu).
trditev: MAT-SS-4/zaporedja#pas-001
besedilo: »Natanko $100$. Razdalja do $2$ je $\dfrac{1}{n}$, ta je manjša od $0{,}01$ šele pri $n > 100$. Členi $a_1, \ldots, a_{100}$ so zunaj okolice (člen $a_{100} = 1{,}99$ je ravno na robu, ki ne spada v odprti interval), vsi od $a_{101}$ naprej pa znotraj.« -/
theorem pas_001 :
    {n : ℕ | 1 ≤ n ∧ ¬ |(2 - 1 / (n : ℝ)) - 2| < 0.01} = Set.Icc 1 100 ∧
    (Set.Icc 1 100 : Set ℕ).ncard = 100 := by
  refine ⟨?_, ?_⟩
  · ext n
    simp only [Set.mem_ofPred_eq, Set.mem_Icc]
    constructor
    · rintro ⟨hn, h⟩
      refine ⟨hn, ?_⟩
      by_contra hc
      apply h
      rw [(tabela).2.2.2.2.2.2.2 n]
      have : (100 : ℝ) < n := by exact_mod_cast (show 100 < n by omega)
      rw [div_lt_iff₀ (by linarith)]; linarith
    · rintro ⟨hn, h⟩
      refine ⟨hn, ?_⟩
      rw [(tabela).2.2.2.2.2.2.2 n, not_lt]
      have : (n : ℝ) ≤ 100 := by exact_mod_cast h
      have : (0 : ℝ) < n := by exact_mod_cast hn
      rw [le_div_iff₀ (by linarith)]; linarith
  · rw [← Finset.coe_Icc, Set.ncard_coe_finset]; simp

/-- Razlaga 7: lim (2 − 1/n) = 2.
trditev: MAT-SS-4/zaporedja#lim-2
besedilo: »se stiskajo k vodoravni premici $y = 2$, ki je nikoli ne dosežejo« -/
theorem lim_2 : Tendsto (fun n : ℕ => 2 - 1 / (n : ℝ)) atTop (𝓝 2) := by
  simpa using (tendsto_const_nhds (x := (2 : ℝ))).sub lim_1_n

/-- Razlaga 7 in »Bolj natančno«: definicija limite v Mathlibu se ujema z lekcijino: lim aₙ = L
natanko tedaj, ko za vsak ε > 0 obstaja n₀, da je |aₙ − L| < ε za vse n > n₀.
trditev: MAT-SS-4/zaporedja#def-limite
besedilo: »Definicija limite s simboli: $\lim\limits_{n \to \infty} a_n = L$ natanko tedaj, ko za vsak $\varepsilon > 0$ obstaja tak $n_0 \in \mathbb{N}$, da za vse $n > n_0$ velja $|a_n - L| < \varepsilon$.« -/
theorem def_limite (a : ℕ → ℝ) (L : ℝ) :
    Tendsto a atTop (𝓝 L) ↔ ∀ ε > 0, ∃ n₀ : ℕ, ∀ n > n₀, |a n - L| < ε := by
  rw [Metric.tendsto_atTop]
  simp only [Real.dist_eq]
  constructor
  · intro h ε hε
    obtain ⟨N, hN⟩ := h ε hε
    exact ⟨N, fun n hn => hN n hn.le⟩
  · intro h ε hε
    obtain ⟨n₀, h0⟩ := h ε hε
    exact ⟨n₀ + 1, fun n hn => h0 n (by omega)⟩
/-- Predpostavke trditve `def_limite` se dajo izpolniti (aₙ = 1/n, L = 0, ε = 0,1). -/
example := (def_limite _ 0).1 lim_1_n 0.1 (by norm_num)

/-- Razlaga 7: »zunaj poljubne okolice števila L je le končno mnogo členov« je enakovredno limiti.
trditev: MAT-SS-4/zaporedja#def-limite-koncno
besedilo: »zunaj poljubne okolice števila $L$ je le končno mnogo členov.« -/
theorem def_limite_koncno (a : ℕ → ℝ) (L : ℝ) :
    Tendsto a atTop (𝓝 L) ↔ ∀ ε > 0, {n | ¬ |a n - L| < ε}.Finite := by
  rw [← Nat.cofinite_eq_atTop, Metric.tendsto_nhds]
  simp only [Real.dist_eq, eventually_cofinite]
/-- Predpostavke trditve `def_limite_koncno` se dajo izpolniti (aₙ = 1/n, L = 0, ε = 0,1). -/
example := (def_limite_koncno _ 0).1 lim_1_n 0.1 (by norm_num)

/-- Razlaga 7 in pogoste napake: (−1)ⁿ je omejeno (−1 ≤ (−1)ⁿ ≤ 1), a divergentno.
trditev: MAT-SS-4/zaporedja#minus1-divergira
besedilo: »Obratno ne velja: $(-1)^n$ je omejeno, pa ni konvergentno.« -/
theorem minus1_divergira :
    (∀ n : ℕ, -1 ≤ ((-1 : ℝ) ^ n) ∧ (-1 : ℝ) ^ n ≤ 1) ∧
    ¬ ∃ L, Tendsto (fun n : ℕ => (-1 : ℝ) ^ n) atTop (𝓝 L) := by
  refine ⟨fun n => ?_, ?_⟩
  · rcases neg_one_pow_eq_or ℝ n with h | h <;> rw [h] <;> norm_num
  · rintro ⟨L, hL⟩
    have hm : Tendsto (fun n : ℕ => 2 * n) atTop atTop := tendsto_id.const_mul_atTop' (by norm_num)
    have he : Tendsto (fun n : ℕ => (-1 : ℝ) ^ (2 * n)) atTop (𝓝 L) := hL.comp hm
    have ho : Tendsto (fun n : ℕ => (-1 : ℝ) ^ (2 * n + 1)) atTop (𝓝 L) :=
      hL.comp ((tendsto_add_atTop_nat 1).comp hm)
    have e1 : ∀ n : ℕ, (-1 : ℝ) ^ (2 * n) = 1 := fun n => by rw [pow_mul]; norm_num
    have e2 : ∀ n : ℕ, (-1 : ℝ) ^ (2 * n + 1) = -1 := fun n => by rw [pow_succ, pow_mul]; norm_num
    simp only [e1, e2] at he ho
    have h1 := tendsto_nhds_unique he tendsto_const_nhds
    have h2 := tendsto_nhds_unique ho tendsto_const_nhds
    rw [h1] at h2; norm_num at h2

/-- Razlaga 7: (−1)ⁿ ima vrednosti −1 (lihi n) in 1 (sodi n) in je divergentno: pri nobenem L in nobenem polmeru ε ≤ 1
niso od nekega n₀ naprej vsi členi v pasu (L − ε, L + ε).
trditev: MAT-SS-4/zaporedja#minus1-pas
besedilo: »Zaporedje $a_n = (-1)^n$ skače med $-1$ in $1$, zato je divergentno: nobenega ozkega pasu ne moreš postaviti tako, da bi bile v njem vse pike od nekod naprej.« -/
theorem minus1_pas :
    (∀ n : ℕ, (-1 : ℝ) ^ (2 * n) = 1 ∧ (-1 : ℝ) ^ (2 * n + 1) = -1) ∧
    (¬ ∃ L, Tendsto (fun n : ℕ => (-1 : ℝ) ^ n) atTop (𝓝 L)) ∧
    ∀ L ε : ℝ, ε ≤ 1 → ¬ ∃ n₀ : ℕ, ∀ n > n₀, (-1 : ℝ) ^ n ∈ Set.Ioo (L - ε) (L + ε) := by
  have e : ∀ n : ℕ, (-1 : ℝ) ^ (2 * n) = 1 ∧ (-1 : ℝ) ^ (2 * n + 1) = -1 := fun n => by
    rw [pow_succ, pow_mul]; norm_num
  refine ⟨e, minus1_divergira.2, fun L ε hε ⟨n₀, h⟩ => ?_⟩
  have h1 := h (2 * (n₀ + 1)) (by omega)
  have h2 := h (2 * (n₀ + 1) + 1) (by omega)
  rw [(e _).1] at h1
  rw [(e _).2] at h2
  linarith [h1.2, h2.1, h1.1, h2.2]
/-- Predpostavka trditve `minus1_pas` se da izpolniti (L = 0, ε = 1/2). -/
example := minus1_pas.2.2 0 (1 / 2) (by norm_num)

/-- Razlaga 8: vsako konvergentno zaporedje je omejeno (obstajata m in M z m ≤ aₙ ≤ M).
trditev: MAT-SS-4/zaporedja#konvergentno-omejeno
besedilo: »Vsako konvergentno zaporedje je omejeno.« -/
theorem konvergentno_omejeno (a : ℕ → ℝ) (L : ℝ) (h : Tendsto a atTop (𝓝 L)) :
    ∃ m M, ∀ n, m ≤ a n ∧ a n ≤ M := by
  obtain ⟨M, hM⟩ := h.bddAbove_range
  obtain ⟨m, hm⟩ := h.bddBelow_range
  exact ⟨m, M, fun n => ⟨hm ⟨n, rfl⟩, hM ⟨n, rfl⟩⟩⟩

/-- Razlaga 8: vsako monotono in omejeno zaporedje je konvergentno (naraščajoče in navzgor omejeno
ali padajoče in navzdol omejeno).
trditev: MAT-SS-4/zaporedja#monotono-omejeno
besedilo: »Vsako **monotono in omejeno** zaporedje je konvergentno.« -/
theorem monotono_omejeno (a : ℕ → ℝ) :
    (Monotone a → BddAbove (Set.range a) → ∃ L, Tendsto a atTop (𝓝 L)) ∧
    (Antitone a → BddBelow (Set.range a) → ∃ L, Tendsto a atTop (𝓝 L)) :=
  ⟨fun hm hb => ⟨_, tendsto_atTop_ciSup hm hb⟩, fun hm hb => ⟨_, tendsto_atTop_ciInf hm hb⟩⟩
/-- Predpostavke trditve `monotono_omejeno` se dajo izpolniti (aₙ = 1/(n + 1) pada in je navzdol omejeno z 0). -/
example := (monotono_omejeno (fun n => 1 / ((n : ℝ) + 1))).2
  (fun m n h => one_div_le_one_div_of_le (by positivity) (by gcongr))
  ⟨0, by rintro _ ⟨n, rfl⟩; positivity⟩

/-- »Bolj natančno«: limita je ena sama.
trditev: MAT-SS-4/zaporedja#limita-enolicna
besedilo: »Limita je ena sama: če bi imelo zaporedje limiti $L_1 \ne L_2$, bi izbrali $\varepsilon$ manjši od polovice njune razdalje.« -/
theorem limita_enolicna (a : ℕ → ℝ) (L₁ L₂ : ℝ) (h₁ : Tendsto a atTop (𝓝 L₁))
    (h₂ : Tendsto a atTop (𝓝 L₂)) : L₁ = L₂ := tendsto_nhds_unique h₁ h₂
/-- Predpostavke trditve `limita_enolicna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Tendsto (fun _ : ℕ => (0:ℝ)) atTop (𝓝 0) ∧ Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1) :=
    ⟨tendsto_const_nhds, tendsto_const_nhds⟩
  limita_enolicna (h₁ := w.1) (h₂ := w.1)

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: aₙ₊₁ − aₙ < 0 za vsak n ≥ 1 velja natanko tedaj, ko zaporedje strogo pada (aₙ < aₘ za 1 ≤ m < n).
trditev: MAT-SS-4/zaporedja#primer1-obrazec
besedilo: »Zaporedje je strogo padajoče, če je $a_{n+1} - a_n < 0$ za vsak $n$.« -/
theorem primer1_obrazec (a : ℕ → ℝ) :
    (∀ n, 1 ≤ n → a (n + 1) - a n < 0) ↔ ∀ m n, 1 ≤ m → m < n → a n < a m := by
  refine ⟨fun h m n hm hmn => ?_, fun h n hn => sub_neg.2 (h n (n + 1) hn (by omega))⟩
  have := strogo_od_1 (fun n => -a n) (fun n hn => by linarith [h n hn]) m n hm hmn
  linarith
/-- Predpostavke trditve `primer1_obrazec` se dajo izpolniti (aₙ = −n). -/
example := (primer1_obrazec (fun n => -(n : ℝ))).1 (fun n _ => by push_cast; linarith) 1 5 le_rfl (by norm_num)

/-- Primer 1, korak 1: aₙ = (n + 2)/(2n) da a₁ = 3/2, a₂ = 1, a₃ = 5/6, a₄ = 3/4; ti členi se manjšajo.
trditev: MAT-SS-4/zaporedja#primer1-cleni
besedilo: »Vstavimo indekse: $a_1 = \dfrac{3}{2}$, $a_2 = 1$, $a_3 = \dfrac{5}{6}$, $a_4 = \dfrac{3}{4}$. Členi se manjšajo« -/
theorem primer1_cleni :
    let a : ℕ → ℝ := fun n => ((n : ℝ) + 2) / (2 * n)
    (a 1 = 3 / 2 ∧ a 2 = 1 ∧ a 3 = 5 / 6 ∧ a 4 = 3 / 4) ∧ a 1 > a 2 ∧ a 2 > a 3 ∧ a 3 > a 4 := by
  intro a; simp only [a]; norm_num

/-- Primer 1, korak 2: (n + 2)/(2n) = n/(2n) + 2/(2n) = 1/2 + 1/n za vsak n ≥ 1.
trditev: MAT-SS-4/zaporedja#primer1-preoblikovan
besedilo: »Člen preoblikujemo: $a_n = \dfrac{n}{2n} + \dfrac{2}{2n} = \dfrac{1}{2} + \dfrac{1}{n}$.« -/
theorem primer1_preoblikovan (n : ℕ) (hn : 1 ≤ n) :
    ((n : ℝ) + 2) / (2 * n) = n / (2 * n) + 2 / (2 * n) ∧ (n : ℝ) / (2 * n) + 2 / (2 * n) = 1 / 2 + 1 / n := by
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  exact ⟨by ring, by field_simp⟩
/-- Predpostavka trditve `primer1_preoblikovan` se da izpolniti (n = 3). -/
example := primer1_preoblikovan 3 (by norm_num)

/-- Primer 1, korak 3: za aₙ = (n + 2)/(2n) je aₙ₊₁ − aₙ = 1/(n + 1) − 1/n = −1/(n(n + 1)) (n ≥ 1).
trditev: MAT-SS-4/zaporedja#primer1-razlika
besedilo: »Razlika zaporednih členov: $a_{n+1} - a_n = \dfrac{1}{n+1} - \dfrac{1}{n} = -\dfrac{1}{n(n+1)}$.« -/
theorem primer1_razlika (n : ℕ) (hn : 1 ≤ n) :
    ((n : ℝ) + 1 + 2) / (2 * (n + 1)) - ((n : ℝ) + 2) / (2 * n) = 1 / (n + 1) - 1 / n ∧
    1 / ((n : ℝ) + 1) - 1 / n = -(1 / (n * (n + 1))) := by
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  constructor <;> field_simp <;> ring
/-- Predpostavka trditve `primer1_razlika` se da izpolniti (n = 3). -/
example := primer1_razlika 3 (by norm_num)

/-- Primer 1, korak 4: za n ≥ 1 je n(n + 1) > 0, zato je razlika −1/(n(n + 1)) negativna.
trditev: MAT-SS-4/zaporedja#primer1-negativna
besedilo: »Imenovalec $n(n+1)$ je pozitiven, zato je razlika za vsak $n$ negativna.« -/
theorem primer1_negativna (n : ℕ) (hn : 1 ≤ n) :
    0 < (n : ℝ) * (n + 1) ∧ ((n : ℝ) + 1 + 2) / (2 * (n + 1)) - ((n : ℝ) + 2) / (2 * n) < 0 := by
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  have p : 0 < (n : ℝ) * (n + 1) := by positivity
  refine ⟨p, ?_⟩
  rw [(primer1_razlika n hn).1, (primer1_razlika n hn).2]
  exact neg_neg_of_pos (by positivity)
/-- Predpostavka trditve `primer1_negativna` se da izpolniti (n = 3). -/
example := primer1_negativna 3 (by norm_num)

/-- Primer 1: aₙ = (n + 2)/(2n): a₁ = 3/2, a₂ = 1, a₃ = 5/6, a₄ = 3/4; aₙ = n/(2n) + 2/(2n) = 1/2 + 1/n;
aₙ₊₁ − aₙ = 1/(n + 1) − 1/n = −1/(n(n + 1)) < 0, zato strogo pada (n ≥ 1).
trditev: MAT-SS-4/zaporedja#primer1
besedilo: »Odgovor: prvi štirje členi so $\dfrac{3}{2}$, $1$, $\dfrac{5}{6}$ in $\dfrac{3}{4}$; zaporedje je strogo padajoče.« -/
theorem primer1 (n : ℕ) (hn : 1 ≤ n) :
    ((1 + 2) / (2 * 1) : ℝ) = 3 / 2 ∧ ((2 + 2) / (2 * 2) : ℝ) = 1 ∧ ((3 + 2) / (2 * 3) : ℝ) = 5 / 6 ∧
    ((4 + 2) / (2 * 4) : ℝ) = 3 / 4 ∧
    ((n : ℝ) + 2) / (2 * n) = n / (2 * n) + 2 / (2 * n) ∧
    (n : ℝ) / (2 * n) + 2 / (2 * n) = 1 / 2 + 1 / n ∧
    (1 / 2 + 1 / ((n : ℝ) + 1)) - (1 / 2 + 1 / n) = 1 / (n + 1) - 1 / n ∧
    1 / ((n : ℝ) + 1) - 1 / n = -(1 / (n * (n + 1))) ∧
    (((n : ℝ) + 1 + 2) / (2 * (n + 1))) - ((n + 2) / (2 * n)) < 0 := by
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring, ?_, by ring, ?_, ?_⟩
  · field_simp
  · field_simp; ring
  · rw [sub_neg, div_lt_div_iff₀ (by positivity) (by positivity)]; nlinarith
/-- Predpostavke trditve `primer1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ (1:ℕ) := le_rfl
  primer1 (hn := w)

/-- Primer 2, obrazca: lim 1/n = 0; pogoj |vₙ − L| < ε pomeni, da je člen v okolici (L − ε, L + ε).
trditev: MAT-SS-4/zaporedja#primer2-obrazca
besedilo: »$\lim\limits_{n \to \infty} \dfrac{1}{n} = 0$; člen je v okolici, če je $|v_n - L| < \varepsilon$.« -/
theorem primer2_obrazca : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧
    ∀ (v : ℕ → ℝ) (L ε : ℝ) (n : ℕ), |v n - L| < ε ↔ v n ∈ Set.Ioo (L - ε) (L + ε) :=
  ⟨lim_1_n, fun v L ε n => okolica (v n) L ε⟩

/-- Primer 2, korak 1: 200n/(2n + 1) = 200/(2 + 1/n) za n ≥ 1 (števec in imenovalec delimo z n).
trditev: MAT-SS-4/zaporedja#primer2-deljenje
besedilo: »Števec in imenovalec delimo z $n$, ker je to najvišja potenca v imenovalcu: $v_n = \dfrac{200}{2 + \frac{1}{n}}$.« -/
theorem primer2_deljenje (n : ℕ) (hn : 1 ≤ n) :
    200 * (n : ℝ) / (2 * n + 1) = (200 * n / n) / ((2 * n + 1) / n) ∧
    200 * (n : ℝ) / (2 * n + 1) = 200 / (2 + 1 / n) := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  constructor <;> field_simp
/-- Predpostavka trditve `primer2_deljenje` se da izpolniti (n = 50). -/
example := primer2_deljenje 50 (by norm_num)

/-- Primer 2: vₙ = 100n/(n + 1/2) = 200n/(2n + 1) = 200/(2 + 1/n) (n ≥ 1); lim vₙ = 200/(2 + 0) = 100.
trditev: MAT-SS-4/zaporedja#primer2-limita
besedilo: »Ker gre $\dfrac{1}{n}$ proti $0$, je $L = \dfrac{200}{2 + 0} = 100$.« -/
theorem primer2_limita :
    (∀ n : ℕ, 1 ≤ n → 100 * (n : ℝ) / (n + 1 / 2) = 200 * n / (2 * n + 1) ∧
      200 * (n : ℝ) / (2 * n + 1) = 200 / (2 + 1 / n)) ∧
    Tendsto (fun n : ℕ => 200 * (n : ℝ) / (2 * n + 1)) atTop (𝓝 100) := by
  have e : ∀ n : ℕ, 1 ≤ n → 200 * (n : ℝ) / (2 * n + 1) = 200 / (2 + 1 / n) := by
    intro n hn
    have : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp
  refine ⟨fun n hn => ⟨?_, e n hn⟩, ?_⟩
  · have : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp; ring
  · have t := (tendsto_const_nhds (x := (200 : ℝ))).div
      ((tendsto_const_nhds (x := (2 : ℝ))).add lim_1_n) (by norm_num)
    refine lim_od_1 e ?_
    convert t using 2; norm_num
/-- Predpostavke trditve `primer2_limita` se dajo izpolniti (n = 3). -/
example := primer2_limita.1 3 (by norm_num)

/-- Primer 2, koraki 3–6: 100 − vₙ = (100(2n + 1) − 200n)/(2n + 1) = 100/(2n + 1) > 0;
100/(2n + 1) < 1 ⇔ 2n + 1 > 100 ⇔ n > 49,5, za naravni n torej n ≥ 50; v₄₉ = 9800/99 ≈ 98,99
(do 100 manjka ≈ 1,01), v₅₀ = 10000/101 ≈ 99,01.
trditev: MAT-SS-4/zaporedja#primer2-okolica
besedilo: »od $50$. ure vožnje naprej se povprečna hitrost od nje razlikuje za manj kot $1\,\text{km/h}$« -/
theorem primer2_okolica (n : ℕ) :
    100 - 200 * (n : ℝ) / (2 * n + 1) = (100 * (2 * n + 1) - 200 * n) / (2 * n + 1) ∧
    (100 * (2 * (n : ℝ) + 1) - 200 * n) / (2 * n + 1) = 100 / (2 * n + 1) ∧
    0 < 100 / (2 * (n : ℝ) + 1) ∧
    (100 / (2 * (n : ℝ) + 1) < 1 ↔ 2 * (n : ℝ) + 1 > 100) ∧
    (2 * (n : ℝ) + 1 > 100 ↔ (n : ℝ) > 49.5) ∧ ((n : ℝ) > 49.5 ↔ 50 ≤ n) ∧
    (200 * 49 / (2 * 49 + 1) : ℝ) = 9800 / 99 ∧
    (98.985 ≤ (9800 / 99 : ℝ) ∧ (9800 / 99 : ℝ) < 98.995) ∧
    (1.005 ≤ 100 - (9800 / 99 : ℝ) ∧ 100 - (9800 / 99 : ℝ) < 1.015) ∧
    (200 * 50 / (2 * 50 + 1) : ℝ) = 10000 / 101 ∧
    (99.005 ≤ (10000 / 101 : ℝ) ∧ (10000 / 101 : ℝ) < 99.015) := by
  have hp : (0 : ℝ) < 2 * n + 1 := by positivity
  refine ⟨by field_simp, by ring, by positivity, by rw [div_lt_one hp], ⟨fun h => by linarith,
    fun h => by linarith⟩, ⟨fun h => ?_, fun h => ?_⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  · have : (49 : ℝ) < n := by linarith
    have : 49 < n := by exact_mod_cast this
    omega
  · have : (50 : ℝ) ≤ n := by exact_mod_cast h
    linarith

/-- Primer 2, korak 3: 100 − vₙ = (100(2n + 1) − 200n)/(2n + 1) = 100/(2n + 1) > 0, zato je vₙ < 100.
trditev: MAT-SS-4/zaporedja#primer2-razdalja
besedilo: »Razdalja do limite: $100 - v_n = \dfrac{100(2n+1) - 200n}{2n+1} = \dfrac{100}{2n+1}$. Ta je pozitivna, zato je povprečna hitrost vedno pod $100\,\text{km/h}$.« -/
theorem primer2_razdalja (n : ℕ) :
    100 - 200 * (n : ℝ) / (2 * n + 1) = (100 * (2 * n + 1) - 200 * n) / (2 * n + 1) ∧
    (100 * (2 * (n : ℝ) + 1) - 200 * n) / (2 * n + 1) = 100 / (2 * n + 1) ∧
    0 < 100 / (2 * (n : ℝ) + 1) ∧ 200 * (n : ℝ) / (2 * n + 1) < 100 := by
  obtain ⟨h1, h2, h3, -⟩ := primer2_okolica n
  exact ⟨h1, h2, h3, by linarith⟩

/-- Primer 2, korak 4: ker je 2n + 1 > 0, je 100/(2n + 1) < 1 ⇔ 2n + 1 > 100 ⇔ n > 49,5.
trditev: MAT-SS-4/zaporedja#primer2-pogoj
besedilo: »Pogoj $\dfrac{100}{2n+1} < 1$ pomeni $2n + 1 > 100$, torej $n > 49{,}5$. Imenovalec je pozitiven, zato smemo množiti brez obračanja neenačaja.« -/
theorem primer2_pogoj (n : ℕ) : 0 < 2 * (n : ℝ) + 1 ∧ (100 / (2 * (n : ℝ) + 1) < 1 ↔ 2 * (n : ℝ) + 1 > 100) ∧
    (2 * (n : ℝ) + 1 > 100 ↔ (n : ℝ) > 49.5) :=
  ⟨by positivity, (primer2_okolica n).2.2.2.1, (primer2_okolica n).2.2.2.2.1⟩

/-- Primer 2, korak 5: v₄₉ = 9800/99 ≈ 98,99 je zunaj okolice 100 s polmerom 1 (manjka ≈ 1,01), v₅₀ = 10000/101 ≈ 99,01
pa je v njej (približki kot meje na polovico zadnjega mesta).
trditev: MAT-SS-4/zaporedja#primer2-meja
besedilo: »Preverimo mejo: $v_{49} = \dfrac{9800}{99} \approx 98{,}99$ je še zunaj (do $100$ manjka približno $1{,}01$), $v_{50} = \dfrac{10000}{101} \approx 99{,}01$ pa je že znotraj.« -/
theorem primer2_meja :
    let v : ℕ → ℝ := fun n => 200 * (n : ℝ) / (2 * n + 1)
    (v 49 = 9800 / 99 ∧ |v 49 - 98.99| < 0.005 ∧ ¬ |v 49 - 100| < 1 ∧ |100 - v 49 - 1.01| < 0.005) ∧
    (v 50 = 10000 / 101 ∧ |v 50 - 99.01| < 0.005 ∧ |v 50 - 100| < 1) := by
  intro v; simp only [v, abs_lt]; norm_num

/-- Primer 3, obrazci: če je aₙ₊₁ = aₙ/2 + 100 in je zaporedje naraščajoče in navzgor omejeno, je konvergentno, za njegovo
limito pa velja L = L/2 + 100.
trditev: MAT-SS-4/zaporedja#primer3-obrazci
besedilo: »$a_{n+1} = \dfrac{a_n}{2} + 100$; monotono in omejeno zaporedje je konvergentno; za limito velja $L = \dfrac{L}{2} + 100$.« -/
theorem primer3_obrazci (a : ℕ → ℝ) (M : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100)
    (hm : ∀ n, 1 ≤ n → a n ≤ a (n + 1)) (hb : ∀ n, 1 ≤ n → a n ≤ M) :
    ∃ L, Tendsto a atTop (𝓝 L) ∧ L = L / 2 + 100 := by
  obtain ⟨L, hL, -⟩ := konvergira_od_1 a M hm hb
  exact ⟨L, hL, tendsto_nhds_unique ((tendsto_add_atTop_iff_nat 1).2 hL)
    (lim_od_1 (fun n hn => h n hn) ((hL.div_const 2).add_const 100))⟩
/-- Predpostavke trditve `primer3_obrazci` se dajo izpolniti (aₙ = 200 − 200·(1/2)ⁿ, M = 200). -/
example := primer3_obrazci (fun n => 200 - 200 * (1 / 2) ^ n) 200 (fun n _ => by simp only [pow_succ]; ring)
  (fun n _ => by simp only [pow_succ]; linarith [pow_pos (show (0 : ℝ) < 1 / 2 by norm_num) n])
  (fun n _ => by linarith [pow_pos (show (0 : ℝ) < 1 / 2 by norm_num) n])

/-- Primer 3, korak 1: če se od aₙ izloči polovica, ostane aₙ − aₙ/2 = aₙ/2; po novem odmerku 100 je aₙ₊₁ = aₙ/2 + 100.
trditev: MAT-SS-4/zaporedja#primer3-pravilo
besedilo: »Pravilo: do jutra ostane $\dfrac{a_n}{2}$, nato bolnik doda $100\,\text{mg}$, zato $a_{n+1} = \dfrac{a_n}{2} + 100$.« -/
theorem primer3_pravilo (a ostane : ℕ → ℝ) (ho : ∀ n, ostane n = a n - a n / 2)
    (h : ∀ n, 1 ≤ n → a (n + 1) = ostane n + 100) (n : ℕ) (hn : 1 ≤ n) :
    ostane n = a n / 2 ∧ a (n + 1) = a n / 2 + 100 := by
  have e : ostane n = a n / 2 := by rw [ho]; ring
  exact ⟨e, by rw [h n hn, e]⟩
/-- Predpostavke trditve `primer3_pravilo` se dajo izpolniti (aₙ = 200 − 200·(1/2)ⁿ). -/
example := primer3_pravilo (fun n => 200 - 200 * (1 / 2) ^ n) (fun n => 100 - 100 * (1 / 2) ^ n) (fun n => by ring)
  (fun n _ => by simp only [pow_succ]; ring) 1 le_rfl

/-- Primer 3, korak 2: prvi členi so 100; 150; 175; 187,5; 193,75, prirastki 50 > 25 > 12,5 > 6,25 pa so vedno manjši
(in vsak prirastek je polovica prejšnjega).
trditev: MAT-SS-4/zaporedja#primer3-cleni
besedilo: »Prvi členi: $100$; $150$; $175$; $187{,}5$; $193{,}75$ (v mg). Rastejo vedno počasneje.« -/
theorem primer3_cleni (a : ℕ → ℝ) (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) :
    (a 1 = 100 ∧ a 2 = 150 ∧ a 3 = 175 ∧ a 4 = 187.5 ∧ a 5 = 193.75) ∧
    (a 2 - a 1 = 50 ∧ a 3 - a 2 = 25 ∧ a 4 - a 3 = 12.5 ∧ a 5 - a 4 = 6.25) ∧
    ∀ n, 1 ≤ n → a (n + 2) - a (n + 1) = (a (n + 1) - a n) / 2 := by
  have a2 : a 2 = 150 := by rw [h 1 le_rfl, h1]; norm_num
  have a3 : a 3 = 175 := by rw [h 2 (by norm_num), a2]; norm_num
  have a4 : a 4 = 187.5 := by rw [h 3 (by norm_num), a3]; norm_num
  have a5 : a 5 = 193.75 := by rw [h 4 (by norm_num), a4]; norm_num
  refine ⟨⟨h1, a2, a3, a4, a5⟩, by rw [h1, a2, a3, a4, a5]; norm_num, fun n hn => ?_⟩
  have e := h (n + 1) (by omega)
  rw [show n + 1 + 1 = n + 2 from rfl] at e
  rw [e, h n hn]; ring
/-- Predpostavke trditve `primer3_cleni` se dajo izpolniti (aₙ = 200 − 200·(1/2)ⁿ). -/
example := primer3_cleni (fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num) (fun n _ => by simp only [pow_succ]; ring)

/-- Primer 3, korak 3: iz aₙ < 200 sledi aₙ₊₁ < 200/2 + 100 = 200; ker je a₁ = 100 < 200, so po indukciji vsi členi < 200.
trditev: MAT-SS-4/zaporedja#primer3-omejeno
besedilo: »Omejenost: če je $a_n < 200$, je $a_{n+1} < \dfrac{200}{2} + 100 = 200$. Ker je $a_1 = 100 < 200$, so po matematični indukciji vsi členi manjši od $200$.« -/
theorem primer3_omejeno (a : ℕ → ℝ) (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) :
    (∀ n, 1 ≤ n → a n < 200 → a (n + 1) < 200 / 2 + 100) ∧ (200 / 2 + 100 : ℝ) = 200 ∧ a 1 < 200 ∧
    ∀ n, 1 ≤ n → a n < 200 := by
  have s : ∀ n, 1 ≤ n → a n < 200 → a (n + 1) < 200 / 2 + 100 := fun n hn hs => by rw [h n hn]; linarith
  have b : a 1 < 200 := by rw [h1]; norm_num
  refine ⟨s, by norm_num, b, fun n hn => ?_⟩
  induction n, hn using Nat.le_induction with
  | base => exact b
  | succ n hn ih => linarith [s n hn ih]
/-- Predpostavke trditve `primer3_omejeno` se dajo izpolniti (aₙ = 200 − 200·(1/2)ⁿ). -/
example := (primer3_omejeno (fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num)
  (fun n _ => by simp only [pow_succ]; ring)).1 1 le_rfl (by norm_num)

/-- Primer 3, korak 4: aₙ₊₁ − aₙ = 100 − aₙ/2, kar je pozitivno, ker je aₙ < 200; zato aₘ < aₙ za 1 ≤ m < n.
trditev: MAT-SS-4/zaporedja#primer3-narasca
besedilo: »Monotonost: $a_{n+1} - a_n = 100 - \dfrac{a_n}{2}$, kar je pozitivno, ker je $a_n < 200$. Zaporedje strogo narašča.« -/
theorem primer3_narasca (a : ℕ → ℝ) (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) :
    (∀ n, 1 ≤ n → a (n + 1) - a n = 100 - a n / 2 ∧ a n < 200 ∧ 0 < 100 - a n / 2) ∧
    ∀ m n, 1 ≤ m → m < n → a m < a n := by
  have e : ∀ n, 1 ≤ n → a (n + 1) - a n = 100 - a n / 2 ∧ a n < 200 ∧ 0 < 100 - a n / 2 := fun n hn => by
    have := (primer3_omejeno a h1 h).2.2.2 n hn
    exact ⟨by rw [h n hn]; ring, this, by linarith⟩
  exact ⟨e, strogo_od_1 a fun n hn => by linarith [(e n hn).1, (e n hn).2.2]⟩
/-- Predpostavke trditve `primer3_narasca` se dajo izpolniti (aₙ = 200 − 200·(1/2)ⁿ). -/
example := (primer3_narasca (fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num)
  (fun n _ => by simp only [pow_succ]; ring)).2 1 2 le_rfl (by norm_num)

/-- Primer 3, korak 5: zaporedje a₁ = 100, aₙ₊₁ = aₙ/2 + 100 narašča in je navzgor omejeno z 200, zato ima limito L; tudi
aₙ₊₁ gre proti L in iz pravila sledi L = L/2 + 100.
trditev: MAT-SS-4/zaporedja#primer3-limita
besedilo: »Zaporedje je naraščajoče in navzgor omejeno, zato je konvergentno. Ker gresta $a_n$ in $a_{n+1}$ proti isti limiti $L$, iz pravila dobimo $L = \dfrac{L}{2} + 100$.« -/
theorem primer3_limita (a : ℕ → ℝ) (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) :
    (∀ n, 1 ≤ n → a n < a (n + 1) ∧ a n < 200) ∧
    ∃ L, Tendsto a atTop (𝓝 L) ∧ Tendsto (fun n => a (n + 1)) atTop (𝓝 L) ∧ L = L / 2 + 100 := by
  have b := (primer3_omejeno a h1 h).2.2.2
  have i : ∀ n, 1 ≤ n → a n < a (n + 1) := fun n hn => (primer3_narasca a h1 h).2 n (n + 1) hn (by omega)
  obtain ⟨L, hL, e⟩ := primer3_obrazci a 200 h (fun n hn => (i n hn).le) (fun n hn => (b n hn).le)
  exact ⟨fun n hn => ⟨i n hn, b n hn⟩, L, hL, (tendsto_add_atTop_iff_nat 1).2 hL, e⟩
/-- Predpostavke trditve `primer3_limita` se dajo izpolniti (aₙ = 200 − 200·(1/2)ⁿ). -/
example := primer3_limita (fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num) (fun n _ => by simp only [pow_succ]; ring)

/-- Primer 3, korak 6: L = L/2 + 100 ⇔ L/2 = 100 ⇔ L = 200.
trditev: MAT-SS-4/zaporedja#primer3-resitev
besedilo: »Rešimo: $\dfrac{L}{2} = 100$, torej $L = 200$.« -/
theorem primer3_resitev (L : ℝ) : (L = L / 2 + 100 ↔ L / 2 = 100) ∧ (L / 2 = 100 ↔ L = 200) := by
  constructor <;> constructor <;> intro <;> linarith

/-- Primer 3: zdravilo, a₁ = 100, aₙ₊₁ = aₙ/2 + 100: prvi členi 100; 150; 175; 187,5; 193,75;
aₙ < 200 (indukcija); aₙ₊₁ − aₙ = 100 − aₙ/2 > 0, zato strogo narašča; L = L/2 + 100 ⇔ L = 200;
zaporedje konvergira in lim aₙ = 200.
trditev: MAT-SS-4/zaporedja#primer3
besedilo: »Odgovor: količina zdravila po odmerku narašča in se ustali pri $200\,\text{mg}$, ki jih nikoli ne preseže.« -/
theorem primer3 (a : ℕ → ℝ) (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) :
    (a 2 = 150 ∧ a 3 = 175 ∧ a 4 = 187.5 ∧ a 5 = 193.75) ∧
    (∀ n, 1 ≤ n → a n < 200) ∧
    (∀ n, 1 ≤ n → a (n + 1) - a n = 100 - a n / 2 ∧ 0 < a (n + 1) - a n) ∧
    (∀ L : ℝ, L = L / 2 + 100 ↔ L = 200) ∧
    Tendsto a atTop (𝓝 200) := by
  have a2 : a 2 = 150 := by rw [h 1 le_rfl, h1]; norm_num
  have a3 : a 3 = 175 := by rw [h 2 (by norm_num), a2]; norm_num
  have a4 : a 4 = 187.5 := by rw [h 3 (by norm_num), a3]; norm_num
  have a5 : a 5 = 193.75 := by rw [h 4 (by norm_num), a4]; norm_num
  have lt : ∀ n, 1 ≤ n → a n < 200 := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih => rw [h n hn]; linarith
  have e : ∀ n, 1 ≤ n → a n = 200 - 200 * (1 / 2) ^ n := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih => rw [h n hn, ih, pow_succ]; ring
  refine ⟨⟨a2, a3, a4, a5⟩, lt, fun n hn => ⟨by rw [h n hn]; ring, ?_⟩,
    fun L => ⟨fun hL => by linarith, fun hL => by rw [hL]; norm_num⟩, ?_⟩
  · rw [h n hn]; linarith [lt n hn]
  · have t := (tendsto_const_nhds (x := (200 : ℝ))).sub
      ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num)).const_mul 200)
    rw [mul_zero, sub_zero] at t
    exact lim_od_1 e t
/-- Predpostavke trditve `primer3` se dajo izpolniti. -/
example : ∃ a : ℕ → ℝ, a 1 = 100 ∧ ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100 :=
  ⟨fun n => 200 - 200 * (1 / 2) ^ n, by norm_num, fun n _ => by simp only [pow_succ]; ring⟩

/-- Primer 3, korak 5: če zaporedje s tem pravilom konvergira k L, mora biti L = L/2 + 100, torej
L = 200 (sklep iz pravila, ne iz formule).
trditev: MAT-SS-4/zaporedja#primer3-sklep
besedilo: »Ker gresta $a_n$ in $a_{n+1}$ proti isti limiti $L$, iz pravila dobimo $L = \dfrac{L}{2} + 100$. 6. Rešimo: $\dfrac{L}{2} = 100$, torej $L = 200$.« -/
theorem primer3_sklep (a : ℕ → ℝ) (L : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100)
    (hL : Tendsto a atTop (𝓝 L)) : L = L / 2 + 100 ∧ L = 200 := by
  have t1 : Tendsto (fun n => a (n + 1)) atTop (𝓝 L) := (tendsto_add_atTop_iff_nat 1).2 hL
  have t2 : Tendsto (fun n => a (n + 1)) atTop (𝓝 (L / 2 + 100)) :=
    lim_od_1 (fun n hn => h n hn) ((hL.div_const 2).add_const 100)
  have := tendsto_nhds_unique t1 t2
  exact ⟨this, by linarith⟩
/-- Predpostavke trditve `primer3_sklep` se dajo izpolniti (aₙ = 200 − 200·(1/2)ⁿ, L = 200; limita iz
`primer3`). -/
example : ∃ (a : ℕ → ℝ) (L : ℝ), (∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) ∧ Tendsto a atTop (𝓝 L) :=
  ⟨fun n => 200 - 200 * (1 / 2) ^ n, 200, fun n _ => by simp only [pow_succ]; ring,
    (primer3 (fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num)
      (fun n _ => by simp only [pow_succ]; ring)).2.2.2.2⟩
/-- Predpostavke trditve `primer3_sklep` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ (a : ℕ → ℝ) (L : ℝ), (∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) ∧ Tendsto a atTop (𝓝 L) :=
    ⟨fun n => 200 - 200 * (1 / 2) ^ n, 200, fun n _ => by simp only [pow_succ]; ring,
      (primer3 (fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num)
        (fun n _ => by simp only [pow_succ]; ring)).2.2.2.2⟩
  (fun _ => trivial) (primer3_sklep (a := w.choose) (L := w.choose_spec.choose) (h := w.choose_spec.choose_spec.1) (hL := w.choose_spec.choose_spec.2))

/-- Primer 4: (2n² − n)/(n² + 3) = (2 − 1/n)/(1 + 3/n²) (n ≥ 1) in limita je (2 − 0)/(1 + 0) = 2.
trditev: MAT-SS-4/zaporedja#primer4
besedilo: »Oba ulomka gresta proti $0$, zato je $\lim\limits_{n \to \infty} a_n = \dfrac{2 - 0}{1 + 0} = 2$.« -/
theorem primer4 :
    (∀ n : ℕ, 1 ≤ n → (2 * (n : ℝ) ^ 2 - n) / (n ^ 2 + 3) = (2 - 1 / n) / (1 + 3 / n ^ 2)) ∧
    Tendsto (fun n : ℕ => (2 * (n : ℝ) ^ 2 - n) / (n ^ 2 + 3)) atTop (𝓝 2) := by
  have e : ∀ n : ℕ, 1 ≤ n → (2 * (n : ℝ) ^ 2 - n) / (n ^ 2 + 3) = (2 - 1 / n) / (1 + 3 / n ^ 2) := by
    intro n hn
    have : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp
  refine ⟨e, lim_od_1 e ?_⟩
  have t2 : Tendsto (fun n : ℕ => 3 / (n : ℝ) ^ 2) atTop (𝓝 0) := by
    have := (lim_1_n.pow 2).const_mul 3
    simp only [one_div, inv_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      mul_zero] at this
    simpa [div_eq_mul_inv] using this
  have := ((tendsto_const_nhds (x := (2 : ℝ))).sub lim_1_n).div
    ((tendsto_const_nhds (x := (1 : ℝ))).add t2) (by norm_num)
  convert this using 2; norm_num
/-- Predpostavke trditve `primer4` se dajo izpolniti (n = 2). -/
example := primer4.1 2 (by norm_num)

/-- Primer 4, korak 2: po deljenju z n² je (2n² − n)/(n² + 3) = (2 − 1/n)/(1 + 3/n²) za vsak n ≥ 1.
trditev: MAT-SS-4/zaporedja#primer4-deljenje
besedilo: »Dobimo $a_n = \dfrac{2 - \frac{1}{n}}{1 + \frac{3}{n^2}}$.« -/
theorem primer4_deljenje (n : ℕ) (hn : 1 ≤ n) :
    (2 * (n : ℝ) ^ 2 - n) / (n ^ 2 + 3) = (2 - 1 / n) / (1 + 3 / n ^ 2) := primer4.1 n hn
/-- Predpostavka trditve `primer4_deljenje` se da izpolniti (n = 2). -/
example := primer4_deljenje 2 (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake 1: členi 1/n se z vsakim korakom približajo tudi −1, pa −1 ni limita.
trditev: MAT-SS-4/zaporedja#napaka-blizje
besedilo: »Členi $\dfrac{1}{n}$ so z vsakim korakom bližje tudi številu $-1$, pa $-1$ ni limita.« -/
theorem napaka_blizje (n : ℕ) (hn : 1 ≤ n) :
    |1 / ((n : ℝ) + 1) - (-1)| < |1 / (n : ℝ) - (-1)| ∧
    ¬ Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 (-1)) := by
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨?_, fun ht => by have := tendsto_nhds_unique ht lim_1_n; norm_num at this⟩
  have p1 : 0 < 1 / ((n : ℝ) + 1) := by positivity
  have p2 : 0 < 1 / (n : ℝ) := by positivity
  rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]
  have : 1 / ((n : ℝ) + 1) < 1 / n := one_div_lt_one_div_of_lt h (by linarith)
  linarith
/-- Predpostavke trditve `napaka_blizje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ (1:ℕ) := le_rfl
  napaka_blizje (hn := w)

/-- Pogoste napake 2: 1/n ima limito 0, ki ni noben člen (n ≥ 1); konstantno zaporedje 5 ima limito 5.
trditev: MAT-SS-4/zaporedja#napaka-dosezena
besedilo: »Zaporedje $\dfrac{1}{n}$ ima limito $0$, ki ni noben člen; konstantno zaporedje $5, 5, 5, \ldots$ pa ima limito $5$, ki je vsak člen.« -/
theorem napaka_dosezena : (∀ n : ℕ, 1 ≤ n → 1 / (n : ℝ) ≠ 0) ∧
    Tendsto (fun _ : ℕ => (5 : ℝ)) atTop (𝓝 5) :=
  ⟨fun n hn => by have : (0 : ℝ) < n := by exact_mod_cast hn
                  positivity, tendsto_const_nhds⟩
/-- Predpostavke trditve `napaka_dosezena` se dajo izpolniti (n = 7). -/
example := napaka_dosezena.1 7 (by norm_num)

/-- Pogoste napake 4: (n − 3)² da 4, 1, 0, 1, 4, 9 (n = 1, …, 6), zato ni monotono: a₂ < a₁ (ni naraščajoče)
in a₃ < a₄ (ni padajoče).
trditev: MAT-SS-4/zaporedja#napaka-n3
besedilo: »Pri $a_n = (n-3)^2$ so prvi členi $4, 1, 0$, kar je videti padajoče, nato pa $1, 4, 9$ rastejo.« -/
theorem napaka_n3 :
    (List.range 6).map (fun k : ℕ => ((k : ℤ) + 1 - 3) ^ 2) = [4, 1, 0, 1, 4, 9] ∧
    ¬ Monotone (fun n : ℕ => ((n : ℤ) - 3) ^ 2) ∧ ¬ Antitone (fun n : ℕ => ((n : ℤ) - 3) ^ 2) := by
  refine ⟨by decide, fun h => ?_, fun h => ?_⟩
  · have := h (show (1 : ℕ) ≤ 2 by norm_num)
    simp only at this
    norm_num at this
  · have := h (show (3 : ℕ) ≤ 4 by norm_num)
    simp only at this
    norm_num at this

/-- Pogoste napake 5: lim (2n + 1)/(n + 3) = 2, ne 1.
trditev: MAT-SS-4/zaporedja#napaka-2
besedilo: »Pri $\dfrac{2n+1}{n+3}$ rasteta števec in imenovalec, a limita je $2$, ne $1$.« -/
theorem napaka_2 : Tendsto (fun n : ℕ => (2 * (n : ℝ) + 1) / (n + 3)) atTop (𝓝 2) := by
  have e : ∀ n : ℕ, 1 ≤ n → (2 * (n : ℝ) + 1) / (n + 3) = (2 + 1 / n) / (1 + 3 * (1 / n)) := by
    intro n hn
    have : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp
  refine lim_od_1 e ?_
  have := ((tendsto_const_nhds (x := (2 : ℝ))).add lim_1_n).div
    ((tendsto_const_nhds (x := (1 : ℝ))).add (lim_1_n.const_mul 3)) (by norm_num)
  convert this using 2; norm_num

/-! ## Povzetek in ponovitev -/

/-- Povzetek: pogoj aₙ₊₁ > aₙ za vsak n ≥ 1 je enakovreden temu, da je vsak kasnejši člen večji od prejšnjih.
trditev: MAT-SS-4/zaporedja#povzetek-narascajoce
besedilo: »Strogo naraščajoče:** $a_{n+1} > a_n$ za vsak $n$.« -/
theorem povzetek_narascajoce (a : ℕ → ℝ) :
    (∀ n, 1 ≤ n → a (n + 1) > a n) ↔ ∀ m n, 1 ≤ m → m < n → a n > a m :=
  ⟨strogo_od_1 a, fun h n hn => h n (n + 1) hn (by omega)⟩
/-- Predpostavke trditve `povzetek_narascajoce` se dajo izpolniti (aₙ = n). -/
example := (povzetek_narascajoce (fun n => (n : ℝ))).1 (fun n _ => by push_cast; linarith) 1 5 le_rfl (by norm_num)

/-- Povzetek: pogoj aₙ₊₁ < aₙ za vsak n ≥ 1 je enakovreden temu, da je vsak kasnejši člen manjši od prejšnjih.
trditev: MAT-SS-4/zaporedja#povzetek-padajoce
besedilo: »Strogo padajoče:** $a_{n+1} < a_n$ za vsak $n$.« -/
theorem povzetek_padajoce (a : ℕ → ℝ) :
    (∀ n, 1 ≤ n → a (n + 1) < a n) ↔ ∀ m n, 1 ≤ m → m < n → a n < a m := by
  rw [← primer1_obrazec]; simp only [sub_neg]
/-- Predpostavke trditve `povzetek_padajoce` se dajo izpolniti (aₙ = −n). -/
example := (povzetek_padajoce (fun n => -(n : ℝ))).1 (fun n _ => by push_cast; linarith) 1 5 le_rfl (by norm_num)

/-- Povzetek, ponovitev: števili m in M z m ≤ aₙ ≤ M za vsak n ≥ 1 obstajata natanko tedaj, ko je zaporedje omejeno navzdol
in navzgor, in tudi natanko tedaj, ko je |aₙ| ≤ K za neki K.
trditev: MAT-SS-4/zaporedja#povzetek-omejeno
besedilo: »$m \le a_n \le M$ za vsak $n$« -/
theorem povzetek_omejeno (a : ℕ → ℝ) :
    ((∃ m M : ℝ, ∀ n, 1 ≤ n → m ≤ a n ∧ a n ≤ M) ↔
      (∃ m : ℝ, ∀ n, 1 ≤ n → m ≤ a n) ∧ ∃ M : ℝ, ∀ n, 1 ≤ n → a n ≤ M) ∧
    ((∃ m M : ℝ, ∀ n, 1 ≤ n → m ≤ a n ∧ a n ≤ M) ↔ ∃ K : ℝ, ∀ n, 1 ≤ n → |a n| ≤ K) := by
  refine ⟨⟨fun ⟨m, M, h⟩ => ⟨⟨m, fun n hn => (h n hn).1⟩, M, fun n hn => (h n hn).2⟩,
    fun ⟨⟨m, hm⟩, M, hM⟩ => ⟨m, M, fun n hn => ⟨hm n hn, hM n hn⟩⟩⟩,
    fun ⟨m, M, h⟩ => ⟨max (-m) M, fun n hn => abs_le.2 ⟨?_, (h n hn).2.trans (le_max_right _ _)⟩⟩,
    fun ⟨K, h⟩ => ⟨-K, K, fun n hn => abs_le.1 (h n hn)⟩⟩
  linarith [(h n hn).1, le_max_left (-m) M]
/-- Predpostavka trditve `povzetek_omejeno` se da izpolniti (aₙ = 5). -/
example := (povzetek_omejeno fun _ => 5).1.1 ⟨5, 5, fun _ _ => by norm_num⟩

/-- Povzetek, ponovitev: lim aₙ = L pomeni: v vsaki okolici (L − ε, L + ε), ε > 0, so vsi členi od nekega indeksa naprej.
trditev: MAT-SS-4/zaporedja#povzetek-limita
besedilo: »v vsaki okolici $(L - \varepsilon, L + \varepsilon)$ so vsi členi od nekega indeksa naprej« -/
theorem povzetek_limita (a : ℕ → ℝ) (L : ℝ) :
    Tendsto a atTop (𝓝 L) ↔ ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, a n ∈ Set.Ioo (L - ε) (L + ε) := by
  rw [Metric.tendsto_atTop]; simp only [Real.dist_eq, okolica]
/-- Predpostavke trditve `povzetek_limita` se dajo izpolniti (1/n → 0). -/
example := (povzetek_limita _ 0).1 lim_1_n 0.1 (by norm_num)

/-- Ponovitev: aₙ₊₁ − aₙ > 0 za vsak n ≥ 1 ⇔ aₙ₊₁ > aₙ za vsak n ≥ 1 ⇔ zaporedje strogo narašča (aₘ < aₙ za m < n).
trditev: MAT-SS-4/zaporedja#ponovitev-narascajoce
besedilo: »strogo naraščajoče: $a_{n+1} - a_n > 0$ za vsak $n$ (na pamet)« -/
theorem ponovitev_narascajoce (a : ℕ → ℝ) :
    ((∀ n, 1 ≤ n → a (n + 1) - a n > 0) ↔ ∀ n, 1 ≤ n → a (n + 1) > a n) ∧
    ((∀ n, 1 ≤ n → a (n + 1) - a n > 0) ↔ ∀ m n, 1 ≤ m → m < n → a m < a n) := by
  have e : (∀ n, 1 ≤ n → a (n + 1) - a n > 0) ↔ ∀ n, 1 ≤ n → a (n + 1) > a n :=
    forall_congr' fun n => forall_congr' fun _ => sub_pos
  exact ⟨e, e.trans (povzetek_narascajoce a)⟩
/-- Predpostavke trditve `ponovitev_narascajoce` se dajo izpolniti (aₙ = n). -/
example := (ponovitev_narascajoce (fun n => (n : ℝ))).2.1 (fun n _ => by push_cast; linarith) 1 5 le_rfl (by norm_num)

/-- Ponovitev: zaporedje, ki je od n = 1 naprej monotono (naraščajoče ali padajoče) in omejeno (m ≤ aₙ ≤ M), ima limito.
trditev: MAT-SS-4/zaporedja#ponovitev-monotono-omejeno
besedilo: »monotono in omejeno $\Rightarrow$ konvergentno (na pamet)« -/
theorem ponovitev_monotono_omejeno (a : ℕ → ℝ) (m M : ℝ)
    (hm : (∀ n, 1 ≤ n → a n ≤ a (n + 1)) ∨ ∀ n, 1 ≤ n → a (n + 1) ≤ a n)
    (hb : ∀ n, 1 ≤ n → m ≤ a n ∧ a n ≤ M) : ∃ L, Tendsto a atTop (𝓝 L) := by
  rcases hm with h | h
  · obtain ⟨L, hL, -⟩ := konvergira_od_1 a M h fun n hn => (hb n hn).2
    exact ⟨L, hL⟩
  · obtain ⟨L, hL, -⟩ := konvergira_od_1 (fun n => -a n) (-m) (fun n hn => by linarith [h n hn])
      fun n hn => by linarith [(hb n hn).1]
    exact ⟨-L, by simpa using hL.neg⟩
/-- Predpostavke trditve `ponovitev_monotono_omejeno` se dajo izpolniti (aₙ = 5). -/
example := ponovitev_monotono_omejeno (fun _ => 5) 5 5 (Or.inl fun _ _ => le_rfl) (fun _ _ => by norm_num)

/-- Pazi na: (2n + 1)/(n + 3) gre proti 2 in ne proti 1.
trditev: MAT-SS-4/zaporedja#pazi-neskoncno
besedilo: »»Neskončno deljeno z neskončno« ni $1$: $\frac{2n + 1}{n + 3} \to 2$.« -/
theorem pazi_neskoncno : Tendsto (fun n : ℕ => (2 * (n : ℝ) + 1) / (n + 3)) atTop (𝓝 2) ∧
    ¬ Tendsto (fun n : ℕ => (2 * (n : ℝ) + 1) / (n + 3)) atTop (𝓝 1) :=
  ⟨napaka_2, fun h => by have := tendsto_nhds_unique h napaka_2; norm_num at this⟩

/-! ## Za maturo -/

/-- Naloga 1: a₁ = 3, aₙ₊₁ = 2aₙ − 1 ⇒ a₂ = 5, a₃ = 9, a₄ = 17, a₅ = 33, a₆ = 65, a₇ = 2·65 − 1 = 129;
aₙ = 2ⁿ + 1; 129 = 2⁷ + 1 je člen natanko pri n = 7.
trditev: MAT-SS-4/zaporedja#matura1
besedilo: »Odgovor: $a_2 = 5$, $a_3 = 9$, $a_4 = 17$; število $129$ je sedmi člen zaporedja, $a_7 = 129$.« -/
theorem matura1 (a : ℕ → ℤ) (h1 : a 1 = 3) (h : ∀ n, 1 ≤ n → a (n + 1) = 2 * a n - 1) :
    (a 2 = 5 ∧ a 3 = 9 ∧ a 4 = 17 ∧ a 5 = 33 ∧ a 6 = 65 ∧ a 7 = 129) ∧
    (∀ n, 1 ≤ n → a n = 2 ^ n + 1) ∧ (∀ n, 1 ≤ n → (a n = 129 ↔ n = 7)) := by
  have e : ∀ n, 1 ≤ n → a n = 2 ^ n + 1 := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih => rw [h n hn, ih, pow_succ]; ring
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, e, fun n hn => ?_⟩
  · rw [h 1 le_rfl, h1]; norm_num
  · rw [e 3 (by norm_num)]; norm_num
  · rw [e 4 (by norm_num)]; norm_num
  · rw [e 5 (by norm_num)]; norm_num
  · rw [e 6 (by norm_num)]; norm_num
  · calc a 7 = 2 * a 6 - 1 := h 6 (by norm_num)
      _ = 2 * 65 - 1 := by rw [e 6 (by norm_num)]; norm_num
      _ = 129 := by norm_num
  · rw [e n hn]
    constructor
    · intro hc
      have h2 : (2 : ℤ) ^ n = 2 ^ 7 := by linarith
      exact Nat.pow_right_injective (le_refl 2) (by exact_mod_cast h2)
    · rintro rfl; norm_num
/-- Predpostavke trditve `matura1` se dajo izpolniti. -/
example : ∃ a : ℕ → ℤ, a 1 = 3 ∧ ∀ n, 1 ≤ n → a (n + 1) = 2 * a n - 1 :=
  ⟨fun n => 2 ^ n + 1, by norm_num, fun n _ => by simp only [pow_succ]; ring⟩
/-- Predpostavke trditve `matura1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a : ℕ → ℤ, a 1 = 3 ∧ ∀ n, 1 ≤ n → a (n + 1) = 2 * a n - 1 :=
    ⟨fun n => 2 ^ n + 1, by norm_num, fun n _ => by simp only [pow_succ]; ring⟩
  (fun _ => trivial) (matura1 (a := w.choose) (h1 := w.choose_spec.1) (h := w.choose_spec.2))

/-- Naloga 1, korak 2: po pravilu a₁ = 3, aₙ₊₁ = 2aₙ − 1 je a₅ = 33, a₆ = 65, a₇ = 2·65 − 1 = 129; za vsak n ≥ 1 je
aₙ = 2ⁿ + 1, in 129 = 2⁷ + 1.
trditev: MAT-SS-4/zaporedja#matura1-nadaljevanje
besedilo: »Nadaljujemo po istem pravilu: $a_5 = 33$, $a_6 = 65$, $a_7 = 2 \cdot 65 - 1 = 129$. (Vsak člen je za $1$ večji od potence števila $2$: $a_n = 2^n + 1$, in $129 = 2^7 + 1$.)« -/
theorem matura1_nadaljevanje (a : ℕ → ℤ) (h1 : a 1 = 3) (h : ∀ n, 1 ≤ n → a (n + 1) = 2 * a n - 1) :
    a 5 = 33 ∧ a 6 = 65 ∧ a 7 = 2 * 65 - 1 ∧ a 7 = 129 ∧ (∀ n, 1 ≤ n → a n = 2 ^ n + 1) ∧ (129 : ℤ) = 2 ^ 7 + 1 := by
  obtain ⟨⟨-, -, -, h5, h6, h7⟩, e, -⟩ := matura1 a h1 h
  exact ⟨h5, h6, by rw [h7]; norm_num, h7, e, by norm_num⟩
/-- Predpostavke trditve `matura1_nadaljevanje` se dajo izpolniti (aₙ = 2ⁿ + 1). -/
example := matura1_nadaljevanje (fun n => 2 ^ n + 1) (by norm_num) (fun n _ => by simp only [pow_succ]; ring)

/-- Naloga 2 a): aₙ = (2n + 5)/(n + 1) da a₁ = 7/2, a₂ = 9/3 = 3, a₃ = 11/4.
trditev: MAT-SS-4/zaporedja#matura2a
besedilo: »a) $a_1 = \dfrac{7}{2}$, $a_2 = \dfrac{9}{3} = 3$, $a_3 = \dfrac{11}{4}$.« -/
theorem matura2a :
    let a : ℕ → ℝ := fun n => (2 * (n : ℝ) + 5) / (n + 1)
    a 1 = 7 / 2 ∧ a 2 = 9 / 3 ∧ (9 / 3 : ℝ) = 3 ∧ a 3 = 11 / 4 := by
  intro a; simp only [a]; norm_num

/-- Naloga 2 b): (2n + 5)/(n + 1) = (2(n + 1) + 3)/(n + 1) = 2 + 3/(n + 1) za vsak n.
trditev: MAT-SS-4/zaporedja#matura2b-clen
besedilo: »b) Člen preoblikujemo: $a_n = \dfrac{2(n + 1) + 3}{n + 1} = 2 + \dfrac{3}{n + 1}$.« -/
theorem matura2b_clen (n : ℕ) : (2 * (n : ℝ) + 5) / (n + 1) = (2 * (n + 1) + 3) / (n + 1) ∧
    (2 * ((n : ℝ) + 1) + 3) / (n + 1) = 2 + 3 / (n + 1) := by
  constructor
  · ring_nf
  · field_simp

/-- Naloga 2 a)–b): aₙ = (2n + 5)/(n + 1): a₁ = 7/2, a₂ = 9/3 = 3, a₃ = 11/4;
aₙ = (2(n + 1) + 3)/(n + 1) = 2 + 3/(n + 1); aₙ₊₁ − aₙ = 3/(n + 2) − 3/(n + 1)
= (3(n + 1) − 3(n + 2))/((n + 1)(n + 2)) = −3/((n + 1)(n + 2)) < 0.
trditev: MAT-SS-4/zaporedja#matura2ab
besedilo: »b) $a_{n+1} - a_n = \dfrac{3}{n + 2} - \dfrac{3}{n + 1} = \dfrac{3(n + 1) - 3(n + 2)}{(n + 1)(n + 2)} = -\dfrac{3}{(n + 1)(n + 2)}$. Imenovalec je pozitiven, zato je razlika za vsak $n$ negativna in zaporedje strogo pada.« -/
theorem matura2ab (n : ℕ) :
    ((2 * 1 + 5) / (1 + 1) : ℝ) = 7 / 2 ∧ ((2 * 2 + 5) / (2 + 1) : ℝ) = 9 / 3 ∧ (9 / 3 : ℝ) = 3 ∧
    ((2 * 3 + 5) / (3 + 1) : ℝ) = 11 / 4 ∧
    (2 * (n : ℝ) + 5) / (n + 1) = (2 * (n + 1) + 3) / (n + 1) ∧
    (2 * ((n : ℝ) + 1) + 3) / (n + 1) = 2 + 3 / (n + 1) ∧
    3 / ((n : ℝ) + 2) - 3 / (n + 1) = (3 * (n + 1) - 3 * (n + 2)) / ((n + 1) * (n + 2)) ∧
    (3 * ((n : ℝ) + 1) - 3 * (n + 2)) / ((n + 1) * (n + 2)) = -3 / ((n + 1) * (n + 2)) ∧
    -3 / (((n : ℝ) + 1) * (n + 2)) < 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring_nf, ?_, ?_, by ring, ?_⟩
  · field_simp
  · field_simp
  · apply div_neg_of_neg_of_pos (by norm_num); positivity

/-- Naloga 2 c): 2 < aₙ ≤ a₁ = 7/2 za vsak n ≥ 1 in lim aₙ = 2 (RAČUN: limita (2n+5)/(n+1) = 2).
trditev: MAT-SS-4/zaporedja#matura2c
besedilo: »c) $2 < a_n \le \dfrac{7}{2}$, limita je $2$« -/
theorem matura2c :
    (∀ n : ℕ, 1 ≤ n → 2 < (2 * (n : ℝ) + 5) / (n + 1) ∧ (2 * (n : ℝ) + 5) / (n + 1) ≤ 7 / 2) ∧
    Tendsto (fun n : ℕ => (2 * (n : ℝ) + 5) / (n + 1)) atTop (𝓝 2) := by
  refine ⟨fun n hn => ?_, ?_⟩
  · have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    constructor
    · rw [lt_div_iff₀ (by positivity)]; linarith
    · rw [div_le_iff₀ (by positivity)]; linarith
  · have e : ∀ n : ℕ, (2 * (n : ℝ) + 5) / (n + 1) = 2 + 3 * (1 / ((n : ℝ) + 1)) := fun n => by
      field_simp; ring
    simp only [e]
    simpa using (tendsto_const_nhds (x := (2 : ℝ))).add
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 3)
/-- Predpostavke trditve `matura2c` se dajo izpolniti (n = 3). -/
example := matura2c.1 3 (by norm_num)

/-- Naloga 2 d): |aₙ − 2| = 3/(n + 1); 3/(n + 1) < 0,05 ⇔ n > 59; a₅₉ = 2 + 3/60 = 2,05 (rob);
zunaj okolice je natanko 59 členov, a₁, …, a₅₉ (RAČUN: 3/(n+1) = 0,05 ⇔ n = 59).
trditev: MAT-SS-4/zaporedja#matura2d
besedilo: »d) zunaj okolice je $59$ členov, od $a_1$ do $a_{59}$.« -/
theorem matura2d :
    (∀ n : ℕ, |(2 * (n : ℝ) + 5) / (n + 1) - 2| = 3 / (n + 1)) ∧
    (∀ n : ℕ, 3 / ((n : ℝ) + 1) < 0.05 ↔ 59 < n) ∧
    (∀ x : ℝ, x ≠ -1 → (3 / (x + 1) = 0.05 ↔ x = 59)) ∧
    (2 + 3 / 60 : ℝ) = 2.05 ∧
    {n : ℕ | 1 ≤ n ∧ ¬ |(2 * (n : ℝ) + 5) / (n + 1) - 2| < 0.05} = Set.Icc 1 59 ∧
    (Set.Icc 1 59 : Set ℕ).ncard = 59 := by
  have ab : ∀ n : ℕ, |(2 * (n : ℝ) + 5) / (n + 1) - 2| = 3 / (n + 1) := fun n => by
    rw [show (2 * (n : ℝ) + 5) / (n + 1) - 2 = 3 / (n + 1) by field_simp; ring]
    exact abs_of_pos (by positivity)
  have lt : ∀ n : ℕ, 3 / ((n : ℝ) + 1) < 0.05 ↔ 59 < n := fun n => by
    rw [div_lt_iff₀ (by positivity)]
    constructor
    · intro h; have : (59 : ℝ) < n := by linarith
      exact_mod_cast this
    · intro h; have : (59 : ℝ) < n := by exact_mod_cast h
      linarith
  refine ⟨ab, lt, fun x hx => ?_, by norm_num, ?_, ?_⟩
  · have : x + 1 ≠ 0 := fun h => hx (by linarith)
    rw [div_eq_iff this]; constructor <;> intro h <;> linarith
  · ext n
    simp only [Set.mem_ofPred_eq, Set.mem_Icc, ab, lt]
    omega
  · rw [← Finset.coe_Icc, Set.ncard_coe_finset]; simp
/-- Predpostavke trditve `matura2d` se dajo izpolniti (x = 59, n = 60). -/
example := (matura2d.2.2.1 59 (by norm_num)).2 rfl
example := (matura2d.2.1 60).2 (by norm_num)

/-- Naloga 2 c): 3/(n + 1) > 0, zato aₙ > 2; zaporedje pada, zato aₙ ≤ a₁ = 7/2; skupaj 2 < aₙ ≤ 7/2 (n ≥ 1).
trditev: MAT-SS-4/zaporedja#matura2c-meji
besedilo: »c) Ker je $\dfrac{3}{n + 1} > 0$, je $a_n > 2$. Ker zaporedje pada, je $a_n \le a_1 = \dfrac{7}{2}$. Torej je $2 < a_n \le \dfrac{7}{2}$ in zaporedje je omejeno.« -/
theorem matura2c_meji :
    let a : ℕ → ℝ := fun n => (2 * (n : ℝ) + 5) / (n + 1)
    (∀ n : ℕ, 0 < 3 / ((n : ℝ) + 1) ∧ a n = 2 + 3 / (n + 1) ∧ 2 < a n) ∧ (∀ n, a (n + 1) < a n) ∧ a 1 = 7 / 2 ∧
    ∀ n, 1 ≤ n → a n ≤ a 1 ∧ 2 < a n ∧ a n ≤ 7 / 2 := by
  intro a
  have e : ∀ n : ℕ, a n = 2 + 3 / ((n : ℝ) + 1) := fun n => (matura2b_clen n).1.trans (matura2b_clen n).2
  have p : ∀ n : ℕ, 0 < 3 / ((n : ℝ) + 1) := fun n => by positivity
  have a1 : a 1 = 7 / 2 := by rw [e]; norm_num
  have d : ∀ n, a (n + 1) < a n := fun n => by
    rw [e, e]
    have := div_lt_div_of_pos_left (show (0 : ℝ) < 3 by norm_num) (show (0 : ℝ) < n + 1 by positivity)
      (show (n : ℝ) + 1 < ((n + 1 : ℕ) : ℝ) + 1 by push_cast; linarith)
    linarith
  have g : ∀ n, 2 < a n := fun n => by rw [e]; linarith [p n]
  have l : ∀ n, 1 ≤ n → a n ≤ a 1 := fun n hn => by
    induction n, hn using Nat.le_induction with
    | base => exact le_rfl
    | succ n hn ih => exact (d n).le.trans ih
  exact ⟨fun n => ⟨p n, e n, g n⟩, d, a1, fun n hn => ⟨l n hn, g n, a1 ▸ l n hn⟩⟩
/-- Predpostavka trditve `matura2c_meji` se da izpolniti (n = 3). -/
example := matura2c_meji.2.2.2 3 (by norm_num)

/-- Naloga 2 c): 3/(n + 1) → 0, zato aₙ = 2 + 3/(n + 1) → 2.
trditev: MAT-SS-4/zaporedja#matura2c-limita
besedilo: »c) Ker gre $\dfrac{3}{n + 1}$ proti $0$, je $\lim\limits_{n \to \infty} a_n = 2$.« -/
theorem matura2c_limita : Tendsto (fun n : ℕ => 3 / ((n : ℝ) + 1)) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => (2 * (n : ℝ) + 5) / (n + 1)) atTop (𝓝 2) := by
  refine ⟨?_, matura2c.2⟩
  have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 3
  simpa [div_eq_mul_inv] using this

/-- Naloga 2 d): |aₙ − 2| = 3/(n + 1); 3/(n + 1) < 0,05 ⇔ n + 1 > 60 ⇔ n > 59.
trditev: MAT-SS-4/zaporedja#matura2d-razdalja
besedilo: »d) Razdalja člena do limite je $|a_n - 2| = \dfrac{3}{n + 1}$. Pogoj $\dfrac{3}{n + 1} < 0{,}05$ da $n + 1 > 60$, torej $n > 59$.« -/
theorem matura2d_razdalja (n : ℕ) : |(2 * (n : ℝ) + 5) / (n + 1) - 2| = 3 / (n + 1) ∧
    (3 / ((n : ℝ) + 1) < 0.05 ↔ (n : ℝ) + 1 > 60) ∧ ((n : ℝ) + 1 > 60 ↔ n > 59) := by
  refine ⟨matura2d.1 n, ?_, ?_⟩
  · rw [div_lt_iff₀ (by positivity)]; constructor <;> intro <;> linarith
  · constructor
    · intro h; have : (59 : ℝ) < n := by linarith
      exact_mod_cast this
    · intro h; have : (59 : ℝ) < n := by exact_mod_cast h
      linarith

/-- Naloga 2 d): a₅₉ = 2 + 3/60 = 2,05 je krajišče okolice (1,95; 2,05) in zato ni v njej; vsi členi od a₆₀ naprej so v njej.
trditev: MAT-SS-4/zaporedja#matura2d-rob
besedilo: »d) Člen $a_{59} = 2 + \dfrac{3}{60} = 2{,}05$ leži natanko na robu okolice, rob pa ne spada v okolico (odprti interval); od $a_{60}$ naprej so vsi členi v okolici.« -/
theorem matura2d_rob :
    let a : ℕ → ℝ := fun n => (2 * (n : ℝ) + 5) / (n + 1)
    a 59 = 2 + 3 / 60 ∧ (2 + 3 / 60 : ℝ) = 2.05 ∧ a 59 = 2 + 0.05 ∧ a 59 ∉ Set.Ioo (2 - 0.05) (2 + 0.05) ∧
    ∀ n, 60 ≤ n → a n ∈ Set.Ioo (2 - 0.05) (2 + 0.05) := by
  intro a
  have e : a 59 = 2 + 0.05 := by simp only [a]; norm_num
  refine ⟨by rw [e]; norm_num, by norm_num, e, fun h => by rw [e] at h; exact lt_irrefl _ h.2, fun n hn => ?_⟩
  rw [← okolica, (matura2d_razdalja n).1]
  exact ((matura2d.2.1 n).2 (by omega))
/-- Predpostavka trditve `matura2d_rob` se da izpolniti (n = 60). -/
example := matura2d_rob.2.2.2.2 60 le_rfl

/-- Ustno vprašanje 3: a₁ = 1, aₙ₊₁ = aₙ + 2 ⇒ 1, 3, 5, 7 in aₙ = 2n − 1.
trditev: MAT-SS-4/zaporedja#ustno3
besedilo: »Primer je zaporedje z $a_1 = 1$ in $a_{n+1} = a_n + 2$, ki ima člene $1, 3, 5, 7$ in tako naprej.« -/
theorem ustno3 (a : ℕ → ℝ) (h1 : a 1 = 1) (h : ∀ n, 1 ≤ n → a (n + 1) = a n + 2) :
    (∀ n, 1 ≤ n → a n = 2 * n - 1) ∧ a 2 = 3 ∧ a 3 = 5 ∧ a 4 = 7 := by
  have e : ∀ n, 1 ≤ n → a n = 2 * n - 1 := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih => rw [h n hn, ih]; push_cast; ring
  refine ⟨e, ?_, ?_, ?_⟩ <;> (rw [e _ (by norm_num)]; norm_num)
/-- Predpostavke trditve `ustno3` se dajo izpolniti. -/
example : ∃ a : ℕ → ℝ, a 1 = 1 ∧ ∀ n, 1 ≤ n → a (n + 1) = a n + 2 :=
  ⟨fun n => 2 * n - 1, by norm_num, fun n _ => by push_cast; ring⟩
/-- Predpostavke trditve `ustno3` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a : ℕ → ℝ, a 1 = 1 ∧ ∀ n, 1 ≤ n → a (n + 1) = a n + 2 :=
    ⟨fun n => 2 * n - 1, by norm_num, fun n _ => by push_cast; ring⟩
  (fun _ => trivial) (ustno3 (a := w.choose) (h1 := w.choose_spec.1) (h := w.choose_spec.2))

/-! ## Drugače -/

/-- Z analogijo: pri 1/n in L = 0 za ε = 0,1 zadošča n₀ = 10, za ε = 0,001 pa n₀ = 1000.
trditev: MAT-SS-4/zaporedja#sodnik-1n
besedilo: »Pri $\dfrac{1}{n}$ in $L = 0$ vedno zmagaš: za $\varepsilon = 0{,}1$ pokažeš $n_0 = 10$, za $\varepsilon = 0{,}001$ pa $n_0 = 1000$.« -/
theorem sodnik_1n :
    (∀ n : ℕ, 10 < n → |1 / (n : ℝ) - 0| < 0.1) ∧ (∀ n : ℕ, 1000 < n → |1 / (n : ℝ) - 0| < 0.001) := by
  constructor <;> intro n hn
  · have : (10 : ℝ) < n := by exact_mod_cast hn
    rw [sub_zero, abs_of_pos (by positivity), div_lt_iff₀ (by linarith)]; linarith
  · have : (1000 : ℝ) < n := by exact_mod_cast hn
    rw [sub_zero, abs_of_pos (by positivity), div_lt_iff₀ (by linarith)]; linarith
/-- Predpostavke trditve `sodnik_1n` se dajo izpolniti (n = 11, n = 1001). -/
example := sodnik_1n.1 11 (by norm_num)
example := sodnik_1n.2 1001 (by norm_num)

/-- Z analogijo: pri (−1)ⁿ in ε = 1/2 izgubiš za vsak L: ni n₀, da bi bili vsi členi za n > n₀ v pasu.
trditev: MAT-SS-4/zaporedja#sodnik-minus1
besedilo: »Pri $(-1)^n$ izgubiš že pri $\varepsilon = \dfrac{1}{2}$, ne glede na to, kateri $L$ izbereš« -/
theorem sodnik_minus1 (L : ℝ) : ¬ ∃ n₀ : ℕ, ∀ n > n₀, |(-1 : ℝ) ^ n - L| < 1 / 2 := by
  rintro ⟨n₀, h⟩
  have h1 := h (2 * n₀ + 2) (by omega)
  have h2 := h (2 * n₀ + 3) (by omega)
  rw [show 2 * n₀ + 2 = 2 * (n₀ + 1) by ring, pow_mul] at h1
  rw [show 2 * n₀ + 3 = 2 * (n₀ + 1) + 1 by ring, pow_succ, pow_mul] at h2
  norm_num at h1 h2
  rw [abs_lt] at h1 h2
  linarith [h1.1, h2.2]

/-- Iz vsakdanjega življenja: 1,4 < 1,41 < 1,414 < 1,4142 < √2 < 1,5.
trditev: MAT-SS-4/zaporedja#koren2-priblizki
besedilo: »Predstavljaj si, da s kalkulatorjem iščeš $\sqrt{2}$ po korakih: $1{,}4$; nato $1{,}41$; $1{,}414$; $1{,}4142$ … To je zaporedje približkov.« -/
theorem koren2_priblizki :
    (1.4 : ℝ) < 1.41 ∧ (1.41 : ℝ) < 1.414 ∧ (1.414 : ℝ) < 1.4142 ∧ (1.4142 : ℝ) < Real.sqrt 2 ∧
    Real.sqrt 2 < 1.5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Iz vsakdanjega življenja: zaporedje decimalnih približkov xₙ = ⌊10ⁿ√2⌋/10ⁿ je naraščajoče,
navzgor omejeno z 1,5 in ima limito √2.
trditev: MAT-SS-4/zaporedja#koren2-zaporedje
besedilo: »Je naraščajoče, saj vsakič dodaš števko. Je navzgor omejeno, saj noben približek ne preseže $1{,}5$. Zato ima limito, in ta limita je natanko $\sqrt{2}$« -/
theorem koren2_zaporedje :
    let x : ℕ → ℝ := fun n => ⌊Real.sqrt 2 * 10 ^ n⌋ / 10 ^ n
    Monotone x ∧ (∀ n, x n < 1.5) ∧ Tendsto x atTop (𝓝 (Real.sqrt 2)) := by
  intro x
  have le : ∀ n, x n ≤ Real.sqrt 2 := fun n => by
    simp only [x]; rw [div_le_iff₀ (by positivity)]; exact Int.floor_le _
  have gt : ∀ n, Real.sqrt 2 - 1 / 10 ^ n < x n := fun n => by
    simp only [x]
    rw [lt_div_iff₀ (by positivity), sub_mul, one_div_mul_cancel (by positivity)]
    linarith [Int.lt_floor_add_one (Real.sqrt 2 * 10 ^ n)]
  refine ⟨monotone_nat_of_le_succ fun n => ?_, fun n => (le n).trans_lt koren2_priblizki.2.2.2.2, ?_⟩
  · simp only [x]
    rw [div_le_div_iff₀ (by positivity) (by positivity), pow_succ]
    have : (10 : ℝ) * ⌊Real.sqrt 2 * 10 ^ n⌋ ≤ ⌊Real.sqrt 2 * (10 ^ n * 10)⌋ := by
      have : ((10 * ⌊Real.sqrt 2 * 10 ^ n⌋ : ℤ) : ℝ) ≤ Real.sqrt 2 * (10 ^ n * 10) := by
        push_cast; nlinarith [Int.floor_le (Real.sqrt 2 * 10 ^ n)]
      exact_mod_cast Int.le_floor.mpr this
    nlinarith [pow_pos (show (0 : ℝ) < 10 by norm_num) n]
  · have t : Tendsto (fun n : ℕ => Real.sqrt 2 - 1 / (10 : ℝ) ^ n) atTop (𝓝 (Real.sqrt 2)) := by
      have := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 10)
        (by norm_num))
      simpa [one_div, inv_pow] using (tendsto_const_nhds (x := Real.sqrt 2)).sub this
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le t tendsto_const_nhds (fun n => (gt n).le) le

/-! ## Preveri se -/

/-- Preveri se 1: navzgor omejeno s 50 ne pomeni, da je 50 dosežen: aₙ = 50 − 1/n (n ≥ 1) ima vse člene ≤ 50,
noben pa ni enak 50.
trditev: MAT-SS-4/zaporedja#kviz1
besedilo: »Navzgor omejeno s $50$ pomeni $a_n \le 50$ za vsak $n$: vsi členi hkrati so pod mejo ali na njej.« -/
theorem kviz1 : (∀ n : ℕ, 1 ≤ n → 50 - 1 / (n : ℝ) ≤ 50) ∧ (∀ n : ℕ, 1 ≤ n → 50 - 1 / (n : ℝ) ≠ 50) := by
  refine ⟨fun n hn => ?_, fun n hn => ?_⟩ <;> have : (0 : ℝ) < n := by exact_mod_cast hn
  · have : 0 < 1 / (n : ℝ) := by positivity
    linarith
  · have : 0 < 1 / (n : ℝ) := by positivity
    intro h; linarith
/-- Predpostavke trditve `kviz1` se dajo izpolniti (n = 2). -/
example := kviz1.2 2 (by norm_num)

/-- Preveri se 2: če prvih 1000 členov 1/n zamenjamo s 7, ostane limita 0; zaporedje je (za n ≥ 1) še vedno
padajoče, le ne strogo (a₁ = a₂ = 7).
trditev: MAT-SS-4/zaporedja#kviz2
besedilo: »Zaporedje je še vedno padajoče (le ne več strogo), pa tudi sicer monotonost ni pogoj za limito. Od $a_{1001}$ naprej so členi enaki kot prej in se bližajo $0$.« -/
theorem kviz2 : Tendsto (fun n : ℕ => if n ≤ 1000 then (7 : ℝ) else 1 / (n : ℝ)) atTop (𝓝 0) ∧
    (∀ m n : ℕ, 1 ≤ m → m ≤ n →
      (if n ≤ 1000 then (7 : ℝ) else 1 / (n : ℝ)) ≤ (if m ≤ 1000 then (7 : ℝ) else 1 / (m : ℝ))) ∧
    (if 1 ≤ 1000 then (7 : ℝ) else 1 / ((1 : ℕ) : ℝ)) = (if 2 ≤ 1000 then (7 : ℝ) else 1 / ((2 : ℕ) : ℝ)) := by
  refine ⟨lim_1_n.congr' (eventually_atTop.2 ⟨1001, fun n hn => by simp [show ¬ n ≤ 1000 by omega]⟩),
    fun m n hm hmn => ?_, ?_⟩
  · have hm2 : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have hn2 : (1 : ℝ) ≤ n := by exact_mod_cast hm.trans hmn
    by_cases h1 : m ≤ 1000
    · by_cases h2 : n ≤ 1000
      · simp only [h1, h2, ↓reduceIte, le_refl]
      · simp only [h1, h2, ↓reduceIte]
        have : 1 / (n : ℝ) ≤ 1 := by rw [div_le_one (by linarith)]; exact hn2
        linarith
    · have h2 : ¬ n ≤ 1000 := fun h => h1 (hmn.trans h)
      simp only [h1, h2, ↓reduceIte]
      exact one_div_le_one_div_of_le (by linarith) (by exact_mod_cast hmn)
  · simp only [show 1 ≤ 1000 by norm_num, show 2 ≤ 1000 by norm_num, ↓reduceIte]
/-- Predpostavke trditve `kviz2` se dajo izpolniti (m = 1000, n = 1001). -/
example := kviz2.2.1 1000 1001 (by norm_num) (by norm_num)

/-- Preveri se 3: aₙ = (3n − 1)/(n + 4) → 3, bₙ = (n + 1)/(2n) → 1/2, cₙ = (2n² + 6)/(n² + 1) → 2;
prvi členi a₁ = 0,4, b₁ = 1, c₁ = 4; vrstni red limit b, c, a.
trditev: MAT-SS-4/zaporedja#kviz3
besedilo: »Po deljenju z najvišjo potenco dobiš $\lim b_n = \dfrac{1}{2}$, $\lim c_n = 2$ in $\lim a_n = 3$.« -/
theorem kviz3 :
    Tendsto (fun n : ℕ => (3 * (n : ℝ) - 1) / (n + 4)) atTop (𝓝 3) ∧
    Tendsto (fun n : ℕ => ((n : ℝ) + 1) / (2 * n)) atTop (𝓝 (1 / 2)) ∧
    Tendsto (fun n : ℕ => (2 * (n : ℝ) ^ 2 + 6) / (n ^ 2 + 1)) atTop (𝓝 2) ∧
    ((3 * 1 - 1) / (1 + 4) : ℝ) = 0.4 ∧ ((1 + 1) / (2 * 1) : ℝ) = 1 ∧ ((2 * 1 ^ 2 + 6) / (1 ^ 2 + 1) : ℝ) = 4 ∧
    (1 / 2 : ℝ) < 2 ∧ (2 : ℝ) < 3 := by
  have t2 : Tendsto (fun n : ℕ => 1 / (n : ℝ) ^ 2) atTop (𝓝 0) := by
    simpa [one_div, inv_pow] using lim_1_n.pow 2
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · have e : ∀ n : ℕ, 1 ≤ n → (3 * (n : ℝ) - 1) / (n + 4) = (3 - 1 / n) / (1 + 4 * (1 / n)) := by
      intro n hn; have : (0 : ℝ) < n := by exact_mod_cast hn
      field_simp
    refine lim_od_1 e ?_
    have := ((tendsto_const_nhds (x := (3 : ℝ))).sub lim_1_n).div
      ((tendsto_const_nhds (x := (1 : ℝ))).add (lim_1_n.const_mul 4)) (by norm_num)
    convert this using 2; norm_num
  · have e : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) / (2 * n) = (1 + 1 / n) / 2 := by
      intro n hn; have : (0 : ℝ) < n := by exact_mod_cast hn
      field_simp
    refine lim_od_1 e ?_
    have := ((tendsto_const_nhds (x := (1 : ℝ))).add lim_1_n).div_const 2
    convert this using 2; norm_num
  · have e : ∀ n : ℕ, 1 ≤ n →
        (2 * (n : ℝ) ^ 2 + 6) / (n ^ 2 + 1) = (2 + 6 * (1 / n ^ 2)) / (1 + 1 / n ^ 2) := by
      intro n hn; have : (0 : ℝ) < n := by exact_mod_cast hn
      field_simp
    refine lim_od_1 e ?_
    have := ((tendsto_const_nhds (x := (2 : ℝ))).add (t2.const_mul 6)).div
      ((tendsto_const_nhds (x := (1 : ℝ))).add t2) (by norm_num)
    convert this using 2; norm_num

/-- Preveri se 3, napačna pot: prvi členi so a₁ = 0,4 < b₁ = 1 < c₁ = 4 (red a, b, c), limite pa 1/2 < 2 < 3 dajo red
b, c, a.
trditev: MAT-SS-4/zaporedja#kviz3-prvi-cleni
besedilo: »Tak vrstni red imajo prvi členi ($a_1 = 0{,}4$, $b_1 = 1$, $c_1 = 4$). Limita pa opisuje zelo velike $n$.« -/
theorem kviz3_prvi_cleni :
    ((3 * 1 - 1) / (1 + 4) : ℝ) = 0.4 ∧ ((1 + 1) / (2 * 1) : ℝ) = 1 ∧ ((2 * 1 ^ 2 + 6) / (1 ^ 2 + 1) : ℝ) = 4 ∧
    ((0.4 : ℝ) < 1 ∧ (1 : ℝ) < 4) ∧
    ∃ A B C : ℝ, Tendsto (fun n : ℕ => (3 * (n : ℝ) - 1) / (n + 4)) atTop (𝓝 A) ∧
      Tendsto (fun n : ℕ => ((n : ℝ) + 1) / (2 * n)) atTop (𝓝 B) ∧
      Tendsto (fun n : ℕ => (2 * (n : ℝ) ^ 2 + 6) / (n ^ 2 + 1)) atTop (𝓝 C) ∧ B < C ∧ C < A := by
  obtain ⟨tA, tB, tC, a1, b1, c1, h1, h2⟩ := kviz3
  exact ⟨a1, b1, c1, by norm_num, 3, 1 / 2, 2, tA, tB, tC, h1, h2⟩

/-- Preveri se 4: lim (5n² − 2)/(2n² + n) = 5/2 = 2,5; a₁ = 1.
trditev: MAT-SS-4/zaporedja#kviz4
besedilo: »$\dfrac{5 - \frac{2}{n^2}}{2 + \frac{1}{n}} \to \dfrac{5}{2} = 2{,}5$« -/
theorem kviz4 : Tendsto (fun n : ℕ => (5 * (n : ℝ) ^ 2 - 2) / (2 * n ^ 2 + n)) atTop (𝓝 2.5) ∧
    ((5 * 1 ^ 2 - 2) / (2 * 1 ^ 2 + 1) : ℝ) = 1 := by
  refine ⟨?_, by norm_num⟩
  have t2 : Tendsto (fun n : ℕ => 1 / (n : ℝ) ^ 2) atTop (𝓝 0) := by
    simpa [one_div, inv_pow] using lim_1_n.pow 2
  have e : ∀ n : ℕ, 1 ≤ n →
      (5 * (n : ℝ) ^ 2 - 2) / (2 * n ^ 2 + n) = (5 - 2 * (1 / n ^ 2)) / (2 + 1 / n) := by
    intro n hn; have : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp
  refine lim_od_1 e ?_
  have := ((tendsto_const_nhds (x := (5 : ℝ))).sub (t2.const_mul 2)).div
    ((tendsto_const_nhds (x := (2 : ℝ))).add lim_1_n) (by norm_num)
  convert this using 2; norm_num

/-- Preveri se 5: vₙ = 90 − 30/n; v₁ = 60; |vₙ − 90| = 30/n < 2 ⇔ n > 15, torej od n = 16 naprej;
pri n = 15 je razlika natanko 2.
trditev: MAT-SS-4/zaporedja#kviz5
besedilo: »$|v_n - 90| = \dfrac{30}{n} < 2$ velja za $n > 15$, torej od $n = 16$ naprej.« -/
theorem kviz5 :
    (90 - 30 / 1 : ℝ) = 60 ∧ (∀ n : ℕ, 1 ≤ n → (|90 - 30 / (n : ℝ) - 90| < 2 ↔ 16 ≤ n)) ∧
    (30 / 15 : ℝ) = 2 := by
  refine ⟨by norm_num, fun n hn => ?_, by norm_num⟩
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  rw [show 90 - 30 / (n : ℝ) - 90 = -(30 / n) by ring, abs_neg, abs_of_pos (by positivity),
    div_lt_iff₀ h]
  constructor
  · intro h'; have : (15 : ℝ) < n := by linarith
    have : 15 < n := by exact_mod_cast this
    omega
  · intro h'; have : (16 : ℝ) ≤ n := by exact_mod_cast h'
    linarith
/-- Predpostavke trditve `kviz5` se dajo izpolniti (n = 16). -/
example := (kviz5.2.1 16 (by norm_num)).2 le_rfl

/-- Preveri se 5, napačna pot 15: pri n = 15 je razlika do 90 natanko 30/15 = 2, kar ni manj kot 2; rob ni v okolici
(88, 92).
trditev: MAT-SS-4/zaporedja#kviz5-rob
besedilo: »Pri $n = 15$ je razlika $\dfrac{30}{15} = 2$, kar ni manj kot $2$. Rob okolice ne spada v okolico.« -/
theorem kviz5_rob : |90 - 30 / 15 - (90 : ℝ)| = 30 / 15 ∧ (30 / 15 : ℝ) = 2 ∧ ¬ (30 / 15 : ℝ) < 2 ∧
    (90 - 30 / 15 : ℝ) ∉ Set.Ioo (90 - 2 : ℝ) (90 + 2) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun h => ?_⟩
  have := h.1; norm_num at this

/-- Preveri se 5, napačna pot 60 = 30·2: za n ≥ 1 je 30/n < 2 ⇔ n > 30/2 = 15, pogoj n > 30·2 pa je drugačen (n = 16).
trditev: MAT-SS-4/zaporedja#kviz5-obrat
besedilo: »To je $30 \cdot 2$. Iz $\dfrac{30}{n} < 2$ sledi $n > \dfrac{30}{2}$, ne $n > 30 \cdot 2$.« -/
theorem kviz5_obrat : (30 * 2 : ℕ) = 60 ∧ (∀ n : ℕ, 1 ≤ n → (30 / (n : ℝ) < 2 ↔ (n : ℝ) > 30 / 2)) ∧
    ¬ ∀ n : ℕ, 1 ≤ n → (30 / (n : ℝ) < 2 ↔ (n : ℝ) > 30 * 2) := by
  have e : ∀ n : ℕ, 1 ≤ n → (30 / (n : ℝ) < 2 ↔ (n : ℝ) > 30 / 2) := fun n hn => by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    rw [div_lt_iff₀ this]; constructor <;> intro <;> linarith
  refine ⟨by norm_num, e, fun h => ?_⟩
  have := (h 16 (by norm_num)).1 (by norm_num)
  norm_num at this
/-- Predpostavka trditve `kviz5_obrat` se da izpolniti (n = 16). -/
example := kviz5_obrat.2.1 16 (by norm_num)

/-- RAČUN: 2·3 − 1 = 5, 2·5 − 1 = 9, 2·9 − 1 = 17, 2·65 − 1 = 129, 2⁷ + 1 = 129, (2·1 + 5)/(1 + 1) = 7/2,
(2·3 + 5)/(3 + 1) = 11/4, 2 + 3/60 = 2,05.
trditev: MAT-SS-4/zaporedja#racun
besedilo: »$a_2 = 2 \cdot 3 - 1 = 5$, $a_3 = 2 \cdot 5 - 1 = 9$, $a_4 = 2 \cdot 9 - 1 = 17$.« -/
theorem racun : (2 * 3 - 1 : ℝ) = 5 ∧ (2 * 5 - 1 : ℝ) = 9 ∧ (2 * 9 - 1 : ℝ) = 17 ∧
    (2 * 65 - 1 : ℝ) = 129 ∧ (2 ^ 7 + 1 : ℝ) = 129 ∧ ((2 * 1 + 5) / (1 + 1) : ℝ) = 7 / 2 ∧
    ((2 * 3 + 5) / (3 + 1) : ℝ) = 11 / 4 ∧ (2 + 3 / 60 : ℝ) = 2.05 := by norm_num

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `konvergentno_omejeno` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Tendsto (fun _ : ℕ => (0:ℝ)) atTop (𝓝 0) ∧ Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1) :=
    ⟨tendsto_const_nhds, tendsto_const_nhds⟩
  konvergentno_omejeno (h := w.1)

end Evklid.Lekcije.MAT_SS_4.Zaporedja
