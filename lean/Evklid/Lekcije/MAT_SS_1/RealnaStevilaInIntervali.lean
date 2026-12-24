/-
vir: content/lessons/MAT-SS-1/realna-stevila-in-intervali.md
sha256: c61141bf4189d06b7c5fe7f9a09a8036cb050aae678cfca409a43ad0950492e8
Ni v Leanu: zgodbe (zdravnica, izvid, Nina) kot besedilo, njihove številke so dokazane; »vsakemu realnemu številu
pripada natanko ena točka premice in obratno« (geometrijski aksiom, ne trditev o številih); rokovanje z ravnilom in
šestilom (dokazane so lastnosti konstruiranih točk: pravi kot, dolžini katet in hipotenuze, prenos na premico); risbe,
krožci in simulacija (dokazani so preseki
[1, 5] ∩ [3, 8] = [3, 5] in [1, 5) ∩ [3, 8] = [3, 5)); dogovori o zapisu: oklepaji ob ∞, podpičje med decimalnimi
krajišči, »odprt, zaprt, polodprt« (imena; dokazano je, kaj vsak zapis vsebuje); oznaka 𝕀 (v Leanu `Irrational`);
besedila nalog, vprašanja, ponujeni odgovori, točkovanje, tabela simbolov.
Model: razdalja na premici je `dist` v ℝ; ravnina pri konstrukcijah je `EuclideanSpace ℝ (Fin 2)`, številska premica v njej
so točke (r, 0); enote (°C, mmol/L, mg, utripi na minuto) so izpuščene.
Dogovori: intervali so Mathlibovi `Set.Ioo`, `Set.Icc`, `Set.Ico`, `Set.Ioc`, `Set.Ioi`, `Set.Ici`, `Set.Iio`,
`Set.Iic`, (−∞, ∞) je `Set.univ`. Periodični decimalni zapis `rep p L` (perioda p z L mesti) je enak kot v
`RacionalnaStevila.lean`: ∑ₖ p · (10^L)^−(k+1). Dolžina intervala je mera `volume`.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.RealnaStevilaInIntervali

open Real MeasureTheory

/-! ## Razlaga 1: iracionalna in realna števila -/

/-- Periodični del 0,(p)(p)(p)…: perioda p z L mesti (enako kot v `RacionalnaStevila.lean`). -/
noncomputable def rep (p : ℝ) (L : ℕ) : ℝ := ∑' k : ℕ, p * ((10 : ℝ) ^ L)⁻¹ ^ (k + 1)

/-- Pomožno: 0,(p)(p)… = p / (10^L − 1).
pomozno – orodje: vrednost periodičnega zapisa 0,(p) -/
theorem rep_eq (p : ℝ) {L : ℕ} (hL : 1 ≤ L) : rep p L = p / (10 ^ L - 1) := by
  have h1 : (1 : ℝ) < 10 ^ L := one_lt_pow₀ (by norm_num) (by omega)
  have hr0 : 0 ≤ ((10 : ℝ) ^ L)⁻¹ := by positivity
  have hr1 : ((10 : ℝ) ^ L)⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
  have hs : ∀ k : ℕ, p * ((10 : ℝ) ^ L)⁻¹ ^ (k + 1) = (p * ((10 : ℝ) ^ L)⁻¹) * ((10 : ℝ) ^ L)⁻¹ ^ k :=
    fun k => by ring
  unfold rep
  rw [tsum_congr hs, tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1]
  have ht : (10 : ℝ) ^ L ≠ 0 := by positivity
  have ht1 : (10 : ℝ) ^ L - 1 ≠ 0 := by linarith
  have h2 : 1 - ((10 : ℝ) ^ L)⁻¹ = ((10 : ℝ) ^ L - 1) / 10 ^ L := by field_simp
  rw [h2, inv_div]
  field_simp

/-- Razlaga 1 in Povzetek: iracionalno število nima končnega (m / 10ᵏ) ne periodičnega
(d / 10ⁿ + 0,(p)… / 10ⁿ) decimalnega zapisa.
trditev: MAT-SS-1/realna-stevila-in-intervali#iracionalno-neperiodicno
besedilo: »Decimalni zapis iracionalnega števila je neskončen in **neperiodičen**.« -/
theorem iracionalno_neperiodicno (x : ℝ) (hx : Irrational x) :
    (¬ ∃ m : ℤ, ∃ k : ℕ, x = m / 10 ^ k) ∧
    ¬ ∃ d p : ℤ, ∃ n L : ℕ, 1 ≤ L ∧ x = d / 10 ^ n + rep p L / 10 ^ n := by
  constructor
  · rintro ⟨m, k, rfl⟩
    exact hx ⟨(m : ℚ) / 10 ^ k, by push_cast; rfl⟩
  · rintro ⟨d, p, n, L, hL, rfl⟩
    refine hx ⟨(d : ℚ) / 10 ^ n + ((p : ℚ) / (10 ^ L - 1)) / 10 ^ n, ?_⟩
    rw [rep_eq _ hL]; push_cast; ring

/-- Predpostavke `iracionalno_neperiodicno` se dajo izpolniti hkrati. -/
example := iracionalno_neperiodicno (√2) irrational_sqrt_two

/-- Razlaga 1: vsako racionalno število je oblike d / 10ⁿ + 0,(p)(p)… / 10ⁿ s periodo p dolžine L ≥ 1 mest
(0 ≤ p < 10ᴸ − 1; pri p = 0 je zapis končen; za q < 0 vzamemo zapis −q z minusom). Dokaz: potence 10ⁱ imajo pri deljenju z imenovalcem le končno mnogo
ostankov, zato imenovalec deli neko število 10ⁿ · (10ᴸ − 1).
trditev: MAT-SS-1/realna-stevila-in-intervali#racionalno-periodicno
besedilo: »Decimalni zapis racionalnega števila je končen ali periodičen.« -/
theorem racionalno_periodicno (q : ℚ) : ∃ d p : ℤ, ∃ n L : ℕ, 1 ≤ L ∧ 0 ≤ p ∧ p < 10 ^ L - 1 ∧
    (q : ℝ) = d / 10 ^ n + rep p L / 10 ^ n := by
  have : NeZero q.den := ⟨q.den_nz⟩
  obtain ⟨i, j, hne, hij⟩ := Finite.exists_ne_map_eq_of_infinite (fun k : ℕ => (10 : ZMod q.den) ^ k)
  wlog hlt : i < j generalizing i j
  · exact this j i hne.symm hij.symm (by omega)
  obtain ⟨L, rfl⟩ := Nat.exists_eq_add_of_lt hlt
  have h1 : ((10 ^ i * (10 ^ (L + 1) - 1) : ℤ) : ZMod q.den) = 0 := by
    have h2 : (10 : ZMod q.den) ^ i = 10 ^ (i + L + 1) := hij
    push_cast
    rw [mul_sub, ← pow_add, ← add_assoc, ← h2, mul_one, sub_self]
  obtain ⟨c, hc⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h1
  have hM : (0 : ℤ) < 10 ^ (L + 1) - 1 := by
    have : (1 : ℤ) < 10 ^ (L + 1) := one_lt_pow₀ (by norm_num) (by omega)
    omega
  refine ⟨q.num * c / (10 ^ (L + 1) - 1), q.num * c % (10 ^ (L + 1) - 1), i, L + 1, by omega,
    Int.emod_nonneg _ hM.ne', Int.emod_lt_of_pos _ hM, ?_⟩
  rw [rep_eq _ (by omega)]
  have h3 : ((q.num * c : ℤ) : ℝ) = (q.num * c / (10 ^ (L + 1) - 1) : ℤ) * (10 ^ (L + 1) - 1) +
      (q.num * c % (10 ^ (L + 1) - 1) : ℤ) := by
    exact_mod_cast (Int.ediv_mul_add_emod (q.num * c) (10 ^ (L + 1) - 1)).symm
  have h4 : (10 : ℝ) ^ i * (10 ^ (L + 1) - 1) = q.den * c := by exact_mod_cast hc
  have hM' : ((10 : ℝ) ^ (L + 1) - 1) ≠ 0 := by
    have : ((0 : ℤ) : ℝ) < ((10 ^ (L + 1) - 1 : ℤ) : ℝ) := by exact_mod_cast hM
    push_cast at this; exact this.ne'
  have hd : (q.den : ℝ) ≠ 0 := by exact_mod_cast q.den_nz
  have hq : (q : ℝ) = q.num / q.den := Rat.cast_def q
  have h10 : (10 : ℝ) ^ i ≠ 0 := by positivity
  set A : ℝ := ((q.num * c / (10 ^ (L + 1) - 1) : ℤ) : ℝ)
  set B : ℝ := ((q.num * c % (10 ^ (L + 1) - 1) : ℤ) : ℝ)
  have h5 : A / 10 ^ i + B / (10 ^ (L + 1) - 1) / 10 ^ i = (q.num * c) / (10 ^ i * (10 ^ (L + 1) - 1)) := by
    push_cast at h3; rw [h3]; field_simp
  have hc0 : (c : ℝ) ≠ 0 := by
    intro h; rw [h, mul_zero] at h4; exact mul_ne_zero h10 hM' h4
  rw [h5, h4, hq, mul_div_mul_right _ _ hc0]

/-- Zakaj se tega učimo in Razlaga 1: diagonala kvadrata s stranico 1 ima d² = 1² + 1² = 2, zato d = √2; nobeno
racionalno število na kvadrat ni 2, √2 je iracionalno.
trditev: MAT-SS-1/realna-stevila-in-intervali#diagonala
besedilo: »za katero velja $d^2 = 1^2 + 1^2 = 2$. Diagonala ima neko dolžino, ulomka, ki bi pomnožen sam s seboj dal $2$, pa ni.« -/
theorem diagonala (d : ℝ) (hd : 0 < d) (h : d ^ 2 = 1 ^ 2 + 1 ^ 2) :
    (1 : ℝ) ^ 2 + 1 ^ 2 = 2 ∧ d = √2 ∧ (∀ q : ℚ, q ^ 2 ≠ 2) ∧ Irrational (√2) := by
  have h2 : d ^ 2 = 2 := by rw [h]; norm_num
  refine ⟨by norm_num, ?_, fun q hq => ?_, irrational_sqrt_two⟩
  · rw [← h2, Real.sqrt_sq hd.le]
  · have : ((q : ℝ)) ^ 2 = 2 := by exact_mod_cast hq
    have h' : |(q : ℝ)| = √2 := by rw [← Real.sqrt_sq_eq_abs, this]
    exact irrational_sqrt_two ⟨|q|, by push_cast; exact h'⟩

/-- Predpostavke `diagonala` se dajo izpolniti hkrati. -/
example := diagonala (√2) (by positivity) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- Razlaga 1: π je iracionalen; √2 = 1,41421356… in π = 3,14159265… (prvih osem decimalk).
trditev: MAT-SS-1/realna-stevila-in-intervali#pi-sqrt2
besedilo: »Primera sta $\sqrt{2} = 1{,}41421356\ldots$ in $\pi = 3{,}14159265\ldots$.« -/
theorem pi_sqrt2 : Irrational π ∧ (1.41421356 : ℝ) < √2 ∧ √2 < 1.41421357 ∧ (3.14159265 : ℝ) < π ∧
    π < 3.14159266 := by
  refine ⟨irrational_pi, ?_, ?_, ?_, ?_⟩
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
  · linarith [pi_gt_d20]
  · linarith [pi_lt_d20]

/-- Razlaga 1 in Povzetek: ℝ = ℚ ∪ 𝕀 (vsako realno število je racionalno ali iracionalno; v Leanu to sledi iz
definicije `Irrational`); ℚ ⊂ ℝ je prava (vsebina: √2 ni racionalno).
trditev: MAT-SS-1/realna-stevila-in-intervali#r-q-i
besedilo: »\mathbb{R} = \mathbb{Q} \cup \mathbb{I}« -/
theorem r_q_i : Set.range ((↑) : ℚ → ℝ) ∪ {x | Irrational x} = Set.univ ∧
    Set.range ((↑) : ℚ → ℝ) ≠ Set.univ := by
  constructor
  · ext x; simp only [Set.mem_union, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    by_cases h : x ∈ Set.range ((↑) : ℚ → ℝ)
    · exact Or.inl h
    · exact Or.inr h
  · intro h
    exact irrational_sqrt_two (h ▸ Set.mem_univ (√2))

/-- Razlaga 1: koren naravnega števila je iracionalen natanko tedaj, ko število ni popoln kvadrat;
če je n popoln kvadrat, je √n naravno število; √9 = 3, √16 = 4; √2, √3, √5 so iracionalni.
trditev: MAT-SS-1/realna-stevila-in-intervali#koreni
besedilo: »Koren naravnega števila je celo število, če je število popoln kvadrat ($\sqrt{9} = 3$, $\sqrt{16} = 4$), sicer je iracionalen ($\sqrt{2}$, $\sqrt{3}$, $\sqrt{5}$).« -/
theorem koreni (n : ℕ) : (Irrational (√(n : ℝ)) ↔ ¬ IsSquare n) ∧ (IsSquare n → ∃ m : ℕ, √(n : ℝ) = m) ∧
    √(9 : ℝ) = 3 ∧ √(16 : ℝ) = 4 ∧
    Irrational (√(2 : ℝ)) ∧ Irrational (√(3 : ℝ)) ∧ Irrational (√(5 : ℝ)) := by
  refine ⟨irrational_sqrt_natCast_iff, ?_, ?_, ?_, irrational_sqrt_two, ?_, ?_⟩
  · rintro ⟨m, rfl⟩
    exact ⟨m, by push_cast; rw [Real.sqrt_mul_self (Nat.cast_nonneg m)]⟩
  · rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · have := (irrational_sqrt_natCast_iff (n := 3)).mpr (by
      rintro ⟨r, hr⟩; have : r ≤ 2 := by nlinarith
      interval_cases r <;> omega)
    simpa using this
  · have := (irrational_sqrt_natCast_iff (n := 5)).mpr (by
      rintro ⟨r, hr⟩; have : r ≤ 3 := by nlinarith
      interval_cases r <;> omega)
    simpa using this

/-- Predpostavke `koreni` se dajo izpolniti hkrati. -/
example := (koreni 9).2.1 ⟨3, rfl⟩

/-- Razlaga 1: 1,41² = 1,9881 in 1,42² = 2,0164, zato 1,41 < √2 < 1,42.
trditev: MAT-SS-1/realna-stevila-in-intervali#ocena-sqrt2
besedilo: »ker je $1{,}41^2 = 1{,}9881$ in $1{,}42^2 = 2{,}0164$, velja $1{,}41 < \sqrt{2} < 1{,}42$« -/
theorem ocena_sqrt2 : (1.41 : ℝ) ^ 2 = 1.9881 ∧ (1.42 : ℝ) ^ 2 = 2.0164 ∧ (1.41 : ℝ) < √2 ∧ √2 < 1.42 := by
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Zakaj se tega učimo in Razlaga 3: med temperaturami t < 38 ni največje ((t + 38)/2 je večja in še pod 38);
37,9 < 37,99 < 37,999 < 38; pri t ≤ 38 je največja 38.
trditev: MAT-SS-1/realna-stevila-in-intervali#ni-najvisje
besedilo: »Za vsako tako temperaturo $t$ je število $\dfrac{t + 38}{2}$ bližje $38$ in še vedno manjše od $38$. Zato največjega elementa ni. Pri pogoju $t \le 38$ bi bil največji element ravno $38$.« -/
theorem ni_najvisje : (¬ ∃ t : ℝ, t < 38 ∧ ∀ s, s < 38 → s ≤ t) ∧
    (∀ t : ℝ, t < 38 → t < (t + 38) / 2 ∧ (t + 38) / 2 < 38) ∧
    ((37.9 : ℝ) < 37.99 ∧ (37.99 : ℝ) < 37.999 ∧ (37.999 : ℝ) < 38) ∧ IsGreatest (Set.Iic (38 : ℝ)) 38 := by
  refine ⟨fun ⟨t, ht, h⟩ => ?_, fun t ht => ⟨by linarith, by linarith⟩, by norm_num, isGreatest_Iic⟩
  have := h ((t + 38) / 2) (by linarith)
  linarith

/-- Predpostavke `ni_najvisje` se dajo izpolniti hkrati. -/
example := ni_najvisje.2.1 37.9 (by norm_num)

/-! ## Razlaga 2: absolutna vrednost -/

/-- Razlaga 2: |x| je razdalja x od 0 in zato nikoli negativna; »brisanje minusa« |x| = x bi pri x = −5 dalo −5, prav pa je 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-razdalja
besedilo: »Za $x = -5$ bi bilo to $-5$, razdalja pa ne more biti negativna. Popravek je v pomenu: absolutna vrednost števila $x$ je njegova **razdalja od $0$** na številski premici« -/
theorem abs_razdalja : (|(-5 : ℝ)| ≠ -5 ∧ |(-5 : ℝ)| = 5) ∧ ∀ x : ℝ, |x| = dist x 0 ∧ 0 ≤ dist x 0 :=
  ⟨by norm_num, fun x => ⟨by rw [Real.dist_eq, sub_zero], dist_nonneg⟩⟩

/-- Razlaga 2: predpis absolutne vrednosti po delih.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-predpis
besedilo: »$$|x| = \begin{cases} x, & x \ge 0 \\ -x, & x < 0 \end{cases}$$« -/
theorem abs_predpis (x : ℝ) : |x| = if 0 ≤ x then x else -x := by
  split_ifs with h
  · exact abs_of_nonneg h
  · exact abs_of_neg (not_le.mp h)

/-- Razlaga 2 in Ustno vprašanje 1: |x| = x za x ≥ 0, |x| = −x za x < 0; |5| = 5, |−5| = 5, |0| = 0;
|√2 − 2| = 2 − √2.
trditev: MAT-SS-1/realna-stevila-in-intervali#absolutna
besedilo: »Primeri: $|5| = 5$, $|-5| = 5$, $|0| = 0$. Pri $|\sqrt{2} - 2|$ je izraz znotraj absolutne vrednosti negativen, ker je $\sqrt{2} < 2$, zato je $|\sqrt{2} - 2| = 2 - \sqrt{2}$.« -/
theorem absolutna (x : ℝ) : (0 ≤ x → |x| = x) ∧ (x < 0 → |x| = -x) ∧ |(5 : ℝ)| = 5 ∧ |(-5 : ℝ)| = 5 ∧
    |(0 : ℝ)| = 0 ∧ |√2 - 2| = 2 - √2 := by
  refine ⟨abs_of_nonneg, abs_of_neg, by norm_num, by norm_num, by norm_num, ?_⟩
  have : √2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [abs_of_neg (by linarith)]; ring

/-- Predpostavke `absolutna` se dajo izpolniti hkrati. -/
example := (absolutna 5).1 (by norm_num)
example := (absolutna (-5)).2.1 (by norm_num)

/-- Razlaga 2, premisli: |x| = −x natanko za x ≤ 0.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-eq-neg
besedilo: »Za vsa $x \le 0$.« -/
theorem abs_eq_neg (x : ℝ) : |x| = -x ↔ x ≤ 0 := abs_eq_neg_self

/-- Razlaga 2, Povzetek in Ustno vprašanje 1: lastnosti absolutne vrednosti in razdalje.
trditev: MAT-SS-1/realna-stevila-in-intervali#lastnosti
besedilo: »je $|a - b| = |b - a|$. Lastnosti: - $|x| \ge 0$ in $|x| = 0$ natanko tedaj, ko je $x = 0$, - $|-x| = |x|$, - $|a \cdot b| = |a| \cdot |b|$ in $\left|\dfrac{a}{b}\right| = \dfrac{|a|}{|b|}$ za $b \neq 0$, - trikotniška neenakost: $|a + b| \le |a| + |b|$.« -/
theorem lastnosti (a b x : ℝ) :
    |a - b| = |b - a| ∧ 0 ≤ |x| ∧ (|x| = 0 ↔ x = 0) ∧ |-x| = |x| ∧ |a * b| = |a| * |b| ∧
    (b ≠ 0 → |a / b| = |a| / |b|) ∧ |a + b| ≤ |a| + |b| :=
  ⟨abs_sub_comm a b, abs_nonneg x, abs_eq_zero, abs_neg x, abs_mul a b, fun _ => abs_div a b, abs_add_le a b⟩

/-- Predpostavke `lastnosti` se dajo izpolniti hkrati. -/
example := (lastnosti 3 (-5) 1).2.2.2.2.2.1 (by norm_num)

/-- Razlaga 2, premisli: |x| = −x natanko za x ≤ 0; pri x < 0 je −x > 0 in enako razdalji od 0 (|−4| = 4 = −(−4)); velja
tudi pri 0; pri x > 0 je desna stran negativna.
trditev: MAT-SS-1/realna-stevila-in-intervali#premisli-abs-neg
besedilo: »Za vsa $x \le 0$. Pri negativnem $x$ je $-x$ pozitivno in enako razdalji od $0$, npr. pri $x = -4$ je $|-4| = 4 = -(-4)$. Velja tudi za $x = 0$. Za pozitivni $x$ ne velja, ker bi bila desna stran negativna.« -/
theorem premisli_abs_neg : (∀ x : ℝ, |x| = -x ↔ x ≤ 0) ∧ (∀ x : ℝ, x < 0 → 0 < -x ∧ -x = dist x 0) ∧
    (|(-4 : ℝ)| = 4 ∧ (4 : ℝ) = -(-4)) ∧ |(0 : ℝ)| = -0 ∧ ∀ x : ℝ, 0 < x → -x < 0 ∧ |x| ≠ -x := by
  refine ⟨abs_eq_neg, fun x hx => ⟨by linarith, by rw [Real.dist_eq, sub_zero, abs_of_neg hx]⟩, by norm_num,
    by norm_num, fun x hx => ⟨by linarith, fun h => ?_⟩⟩
  linarith [(abs_eq_neg x).mp h]

/-- Razlaga 2, premisli: predpostavki sta izpolnjeni pri x = −4 in x = 4. -/
example := premisli_abs_neg.2.1 (-4) (by norm_num)
example := premisli_abs_neg.2.2.2.2 4 (by norm_num)

/-- Razlaga 2: razdalja med točkama a in b na premici je |a − b| = |b − a|.
trditev: MAT-SS-1/realna-stevila-in-intervali#razdalja
besedilo: »**Razdalja** med točkama, ki jima na premici pripadata števili $a$ in $b$ (njuni **abscisi**), je $|a - b| = |b - a|$« -/
theorem razdalja (a b : ℝ) : dist a b = |a - b| ∧ |a - b| = |b - a| := ⟨Real.dist_eq a b, abs_sub_comm a b⟩

/-- Razlaga 2, lastnosti: |x| ≥ 0 z enakostjo le pri x = 0.
trditev: MAT-SS-1/realna-stevila-in-intervali#lastnost-nenegativna
besedilo: »$|x| \ge 0$ in $|x| = 0$ natanko tedaj, ko je $x = 0$,« -/
theorem lastnost_nenegativna (x : ℝ) : |x| ≥ 0 ∧ (|x| = 0 ↔ x = 0) := ⟨abs_nonneg x, abs_eq_zero⟩

/-- Razlaga 2, lastnosti: nasprotni števili imata enako absolutno vrednost (in le x ter −x jo imata enako).
trditev: MAT-SS-1/realna-stevila-in-intervali#lastnost-nasprotno
besedilo: »$|-x| = |x|$,«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem lastnost_nasprotno (x : ℝ) : |-x| = |x| ∧ ∀ y : ℝ, |y| = |x| ↔ y = x ∨ y = -x :=
  ⟨abs_neg x, fun _ => abs_eq_abs⟩

/-- Razlaga 2, lastnosti: zmnožek in količnik (b ≠ 0; |b| tedaj ni 0).
trditev: MAT-SS-1/realna-stevila-in-intervali#lastnost-zmnozek
besedilo: »$|a \cdot b| = |a| \cdot |b|$ in $\left|\dfrac{a}{b}\right| = \dfrac{|a|}{|b|}$ za $b \neq 0$,« -/
theorem lastnost_zmnozek (a b : ℝ) (hb : b ≠ 0) : |a * b| = |a| * |b| ∧ |b| ≠ 0 ∧ |a / b| = |a| / |b| :=
  ⟨abs_mul a b, abs_ne_zero.mpr hb, abs_div a b⟩

/-- Predpostavke `lastnost_zmnozek` se dajo izpolniti hkrati. -/
example := lastnost_zmnozek 3 (-5) (by norm_num)

/-- Razlaga 2, lastnosti: trikotniška neenakost; stroga je npr. pri a = 3, b = −5.
trditev: MAT-SS-1/realna-stevila-in-intervali#lastnost-trikotniska
besedilo: »trikotniška neenakost: $|a + b| \le |a| + |b|$« -/
theorem lastnost_trikotniska : (∀ a b : ℝ, |a + b| ≤ |a| + |b|) ∧ |(3 : ℝ) + (-5)| < |(3 : ℝ)| + |(-5 : ℝ)| :=
  ⟨abs_add_le, by norm_num⟩

/-- Razlaga 2: |x| = a pomeni, da je x od 0 oddaljen za a.
trditev: MAT-SS-1/realna-stevila-in-intervali#enacba-pomen
besedilo: »Enačba $|x| = a$ pomeni »točka $x$ je od $0$ oddaljena za $a$«« -/
theorem enacba_pomen (x a : ℝ) : |x| = a ↔ dist x 0 = a := by rw [Real.dist_eq, sub_zero]

/-- Razlaga 2 in Povzetek: enačba |x| = a: pri a > 0 je x = a ali x = −a, pri a = 0 je x = 0, pri a < 0 ni
rešitve.
trditev: MAT-SS-1/realna-stevila-in-intervali#enacba-abs
besedilo: »za $a > 0$ sta rešitvi $x = a$ in $x = -a$, - za $a = 0$ je edina rešitev $x = 0$, - za $a < 0$ rešitve ni, ker absolutna vrednost ni negativna.« -/
theorem enacba_abs (x a : ℝ) : (0 < a → (|x| = a ↔ x = a ∨ x = -a)) ∧ (|x| = 0 ↔ x = 0) ∧ (a < 0 → |x| ≠ a) :=
  ⟨fun ha => abs_eq ha.le, abs_eq_zero, fun ha h => by linarith [abs_nonneg x]⟩

/-- Predpostavke `enacba_abs` se dajo izpolniti hkrati. -/
example := (enacba_abs 5 5).1 (by norm_num)
example := (enacba_abs 5 (-1)).2.2 (by norm_num)

/-- Razlaga 2: pri a > 0 je množica rešitev enačbe |x| = a enaka {a, −a}, rešitvi sta različni.
trditev: MAT-SS-1/realna-stevila-in-intervali#enacba-pozitiven
besedilo: »za $a > 0$ sta rešitvi $x = a$ in $x = -a$,« -/
theorem enacba_pozitiven (a : ℝ) (ha : 0 < a) : {x : ℝ | |x| = a} = {a, -a} ∧ a ≠ -a :=
  ⟨Set.ext fun x => (enacba_abs x a).1 ha, by linarith⟩

/-- Predpostavke `enacba_pozitiven` se dajo izpolniti hkrati. -/
example := enacba_pozitiven 5 (by norm_num)

/-- Razlaga 2: pri a = 0 je edina rešitev 0.
trditev: MAT-SS-1/realna-stevila-in-intervali#enacba-nic
besedilo: »za $a = 0$ je edina rešitev $x = 0$,« -/
theorem enacba_nic : {x : ℝ | |x| = 0} = {0} := Set.ext fun _ => abs_eq_zero

/-- Razlaga 2: pri a < 0 enačba nima rešitve, ker je |x| ≥ 0.
trditev: MAT-SS-1/realna-stevila-in-intervali#enacba-negativen
besedilo: »za $a < 0$ rešitve ni, ker absolutna vrednost ni negativna.« -/
theorem enacba_negativen (a : ℝ) (ha : a < 0) : (∀ x : ℝ, 0 ≤ |x|) ∧ {x : ℝ | |x| = a} = ∅ :=
  ⟨abs_nonneg, Set.eq_empty_of_forall_notMem fun x hx => (enacba_abs x a).2.2 ha hx⟩

/-- Predpostavke `enacba_negativen` se dajo izpolniti hkrati. -/
example := enacba_negativen (-1) (by norm_num)

/-- Razlaga 2: |x − c| = r (r > 0) ⇔ x = c − r ali x = c + r.
trditev: MAT-SS-1/realna-stevila-in-intervali#enacba-abs-c
besedilo: »Podobno je $|x - c| = r$ ($r > 0$) enačba točk, ki so od $c$ oddaljene za $r$: $x = c - r$ ali $x = c + r$.« -/
theorem enacba_abs_c (x c r : ℝ) (hr : 0 < r) : |x - c| = r ↔ x = c - r ∨ x = c + r := by
  rw [abs_eq hr.le]
  constructor
  · rintro (h | h)
    · right; linarith
    · left; linarith
  · rintro (h | h)
    · right; linarith
    · left; linarith

/-- Predpostavke `enacba_abs_c` se dajo izpolniti hkrati. -/
example := enacba_abs_c 5 2 3 (by norm_num)

/-- Razlaga 2 in RACUN: |2x − 1| = 7 ⇔ x = 4 ali x = −3.
trditev: MAT-SS-1/realna-stevila-in-intervali#enacba-2x1
besedilo: »Enačba $|2x - 1| = 7$ da $2x - 1 = 7$, torej $x = 4$, ali $2x - 1 = -7$, torej $x = -3$.« -/
theorem enacba_2x1 (x : ℝ) : |2 * x - 1| = 7 ↔ x = 4 ∨ x = -3 := by
  rw [abs_eq (by norm_num : (0 : ℝ) ≤ 7)]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; rw [h]; norm_num
    · right; rw [h]; norm_num

/-- Razlaga 2: predznak izraza x − 3 določa ničla x = 3: desno od nje je pozitiven, levo negativen.
trditev: MAT-SS-1/realna-stevila-in-intervali#nicla-x3
besedilo: »Pri $|x - 3|$ ne vemo, ali je $x - 3$ pozitiven ali negativen. Odloči ničla izraza v absolutni vrednosti, tu $x = 3$« -/
theorem nicla_x3 (x : ℝ) : (x - 3 = 0 ↔ x = 3) ∧ (0 < x - 3 ↔ 3 < x) ∧ (x - 3 < 0 ↔ x < 3) :=
  ⟨sub_eq_zero, sub_pos, sub_neg⟩

/-- Razlaga 2: predpis za |x − 3| po delih.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-x3-predpis
besedilo: »$$|x - 3| = \begin{cases} x - 3, & x \ge 3 \\ 3 - x, & x < 3 \end{cases}$$« -/
theorem abs_x3_predpis (x : ℝ) : |x - 3| = if 3 ≤ x then x - 3 else 3 - x := by
  split_ifs with h
  · exact abs_of_nonneg (by linarith)
  · rw [abs_of_neg (by linarith [not_le.mp h])]; ring

/-- Razlaga 2: |x − 3| = x − 3 za x ≥ 3, 3 − x za x < 3; za x < 3 je |x − 3| + x = (3 − x) + x = 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-x3
besedilo: »|x - 3| = \begin{cases} x - 3, & x \ge 3 \\ 3 - x, & x < 3 \end{cases}$$ Če vemo, na katerem intervalu leži $x$, absolutno vrednost odpravimo. Za $x < 3$ je $|x - 3| + x = (3 - x) + x = 3$« -/
theorem abs_x3 (x : ℝ) : (3 ≤ x → |x - 3| = x - 3) ∧ (x < 3 → |x - 3| = 3 - x) ∧
    (x < 3 → |x - 3| + x = (3 - x) + x ∧ (3 - x) + x = 3) := by
  refine ⟨fun h => abs_of_nonneg (by linarith), fun h => by rw [abs_of_neg (by linarith)]; ring, fun h => ?_⟩
  rw [abs_of_neg (by linarith)]; constructor <;> ring

/-- Predpostavke `abs_x3` se dajo izpolniti hkrati. -/
example := (abs_x3 5).1 (by norm_num)
example := (abs_x3 1).2.1 (by norm_num)
example := (abs_x3 1).2.2 (by norm_num)

/-- Razlaga 2: za x < 3 je |x − 3| + x = (3 − x) + x = 3 (stalno); za x > 3 izraz ni 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-x3-stalen
besedilo: »Za $x < 3$ je $|x - 3| + x = (3 - x) + x = 3$, izraz je tam stalen« -/
theorem abs_x3_stalen : (∀ x : ℝ, x < 3 → |x - 3| + x = (3 - x) + x ∧ (3 - x) + x = 3) ∧
    ∀ x : ℝ, 3 < x → |x - 3| + x ≠ 3 := by
  refine ⟨fun x h => (abs_x3 x).2.2 h, fun x h => ?_⟩
  rw [(abs_x3 x).1 h.le]; intro h'; linarith

/-- Razlaga 2: predpostavki sta izpolnjeni pri x = 1 in x = 4. -/
example := abs_x3_stalen.1 1 (by norm_num)
example := abs_x3_stalen.2 4 (by norm_num)

/-! ## Razlaga 3–4: intervali in operacije -/

/-- Razlaga 3 (tabela): pomen vseh devetih vrst intervalov.
trditev: MAT-SS-1/realna-stevila-in-intervali#intervali
besedilo: »| $(a, b)$ | $a < x < b$ | | $[a, b]$ | $a \le x \le b$ | | $[a, b)$ | $a \le x < b$ | | $(a, b]$ | $a < x \le b$ | | $(a, \infty)$ | $x > a$ | | $[a, \infty)$ | $x \ge a$ | | $(-\infty, b)$ | $x < b$ | | $(-\infty, b]$ | $x \le b$ | | $(-\infty, \infty)$ | vsak $x$ |« -/
theorem intervali (a b x : ℝ) :
    (x ∈ Set.Ioo a b ↔ a < x ∧ x < b) ∧ (x ∈ Set.Icc a b ↔ a ≤ x ∧ x ≤ b) ∧
    (x ∈ Set.Ico a b ↔ a ≤ x ∧ x < b) ∧ (x ∈ Set.Ioc a b ↔ a < x ∧ x ≤ b) ∧
    (x ∈ Set.Ioi a ↔ a < x) ∧ (x ∈ Set.Ici a ↔ a ≤ x) ∧ (x ∈ Set.Iio b ↔ x < b) ∧ (x ∈ Set.Iic b ↔ x ≤ b) ∧
    x ∈ (Set.univ : Set ℝ) :=
  ⟨Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Set.mem_univ x⟩

/-- Razlaga 3 (tabela): (a, b) je množica vseh x z a < x in x < b; levo krajišče izpusti, desno krajišče izpusti.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-ab-odprti
besedilo: »$(a, b)$ | $a < x < b$« -/
theorem interval_ab_odprti (a b : ℝ) : Set.Ioo a b = {x : ℝ | a < x ∧ x < b} ∧ a ∉ Set.Ioo a b ∧ b ∉ Set.Ioo a b :=
  ⟨rfl, fun h => lt_irrefl _ h.1, fun h => lt_irrefl _ h.2⟩

/-- Razlaga 3 (tabela): [a, b] je množica vseh x z a ≤ x in x ≤ b; levo krajišče vsebuje, desno krajišče vsebuje.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-ab-zaprti
besedilo: »$[a, b]$ | $a \le x \le b$« -/
theorem interval_ab_zaprti (a b : ℝ) (hab : a < b) : Set.Icc a b = {x : ℝ | a ≤ x ∧ x ≤ b} ∧ a ∈ Set.Icc a b ∧ b ∈ Set.Icc a b :=
  ⟨rfl, ⟨le_rfl, hab.le⟩, ⟨hab.le, le_rfl⟩⟩

/-- Predpostavke `interval_ab_zaprti` se dajo izpolniti hkrati. -/
example := interval_ab_zaprti 2 5 (by norm_num)

/-- Razlaga 3 (tabela): [a, b) je množica vseh x z a ≤ x in x < b; levo krajišče vsebuje, desno krajišče izpusti.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-ab-levo-zaprti
besedilo: »$[a, b)$ | $a \le x < b$« -/
theorem interval_ab_levo_zaprti (a b : ℝ) (hab : a < b) : Set.Ico a b = {x : ℝ | a ≤ x ∧ x < b} ∧ a ∈ Set.Ico a b ∧ b ∉ Set.Ico a b :=
  ⟨rfl, ⟨le_rfl, hab⟩, fun h => lt_irrefl _ h.2⟩

/-- Predpostavke `interval_ab_levo_zaprti` se dajo izpolniti hkrati. -/
example := interval_ab_levo_zaprti 2 5 (by norm_num)

/-- Razlaga 3 (tabela): (a, b] je množica vseh x z a < x in x ≤ b; levo krajišče izpusti, desno krajišče vsebuje.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-ab-desno-zaprti
besedilo: »$(a, b]$ | $a < x \le b$« -/
theorem interval_ab_desno_zaprti (a b : ℝ) (hab : a < b) : Set.Ioc a b = {x : ℝ | a < x ∧ x ≤ b} ∧ a ∉ Set.Ioc a b ∧ b ∈ Set.Ioc a b :=
  ⟨rfl, fun h => lt_irrefl _ h.1, ⟨hab, le_rfl⟩⟩

/-- Predpostavke `interval_ab_desno_zaprti` se dajo izpolniti hkrati. -/
example := interval_ab_desno_zaprti 2 5 (by norm_num)

/-- Razlaga 3 (tabela): neomejeni interval z enim krajiščem a, ki ga izpusti; v desno preseže vsako mejo M.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-a-neskoncno-odprt
besedilo: »$(a, \infty)$ | $x > a$« -/
theorem interval_a_neskoncno_odprt (a : ℝ) : Set.Ioi a = {x : ℝ | a < x} ∧ a ∉ Set.Ioi a ∧ ∀ M : ℝ, ∃ x ∈ Set.Ioi a, M < x :=
  ⟨rfl, fun h => lt_irrefl _ h, fun M => ⟨max a M + 1, show a < _ by linarith [le_max_left a M], by linarith [le_max_right a M]⟩⟩

/-- Razlaga 3 (tabela): neomejeni interval z enim krajiščem a, ki ga vsebuje; v desno preseže vsako mejo M.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-a-neskoncno-zaprt
besedilo: »$[a, \infty)$ | $x \ge a$« -/
theorem interval_a_neskoncno_zaprt (a : ℝ) : Set.Ici a = {x : ℝ | a ≤ x} ∧ a ∈ Set.Ici a ∧ ∀ M : ℝ, ∃ x ∈ Set.Ici a, M < x :=
  ⟨rfl, le_refl a, fun M => ⟨max a M + 1, show a ≤ _ by linarith [le_max_left a M], by linarith [le_max_right a M]⟩⟩

/-- Razlaga 3 (tabela): neomejeni interval z enim krajiščem b, ki ga izpusti; v levo preseže vsako mejo M.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-neskoncno-b-odprt
besedilo: »$(-\infty, b)$ | $x < b$« -/
theorem interval_neskoncno_b_odprt (b : ℝ) : Set.Iio b = {x : ℝ | x < b} ∧ b ∉ Set.Iio b ∧ ∀ M : ℝ, ∃ x ∈ Set.Iio b, x < M :=
  ⟨rfl, fun h => lt_irrefl _ h, fun M => ⟨min b M - 1, show _ < b by linarith [min_le_left b M], by linarith [min_le_right b M]⟩⟩

/-- Razlaga 3 (tabela): neomejeni interval z enim krajiščem b, ki ga vsebuje; v levo preseže vsako mejo M.
trditev: MAT-SS-1/realna-stevila-in-intervali#interval-neskoncno-b-zaprt
besedilo: »$(-\infty, b]$ | $x \le b$« -/
theorem interval_neskoncno_b_zaprt (b : ℝ) : Set.Iic b = {x : ℝ | x ≤ b} ∧ b ∈ Set.Iic b ∧ ∀ M : ℝ, ∃ x ∈ Set.Iic b, x < M :=
  ⟨rfl, le_refl b, fun M => ⟨min b M - 1, show _ ≤ b by linarith [min_le_left b M], by linarith [min_le_right b M]⟩⟩

/-- Razlaga 3, pravila: ob okroglem oklepaju krajišče ni v množici (vsi intervali s strogim znakom).
trditev: MAT-SS-1/realna-stevila-in-intervali#okrogel-oklepaj
besedilo: »**Okrogel oklepaj** pomeni, da krajišče **ni** v množici (strogi znak $<$ ali $>$).« -/
theorem okrogel_oklepaj (a b : ℝ) : (a ∉ Set.Ioo a b ∧ b ∉ Set.Ioo a b) ∧ b ∉ Set.Ico a b ∧ a ∉ Set.Ioc a b ∧
    a ∉ Set.Ioi a ∧ b ∉ Set.Iio b :=
  ⟨⟨fun h => lt_irrefl _ h.1, fun h => lt_irrefl _ h.2⟩, fun h => lt_irrefl _ h.2, fun h => lt_irrefl _ h.1,
    fun h => lt_irrefl a h, fun h => lt_irrefl b h⟩

/-- Razlaga 3, pravila: ob oglatem oklepaju krajišče je v množici (a < b).
trditev: MAT-SS-1/realna-stevila-in-intervali#oglat-oklepaj
besedilo: »**Oglat oklepaj** pomeni, da krajišče **je** v množici ($\le$ ali $\ge$).« -/
theorem oglat_oklepaj (a b : ℝ) (hab : a < b) : (a ∈ Set.Icc a b ∧ b ∈ Set.Icc a b) ∧ a ∈ Set.Ico a b ∧
    b ∈ Set.Ioc a b ∧ a ∈ Set.Ici a ∧ b ∈ Set.Iic b :=
  ⟨⟨⟨le_rfl, hab.le⟩, hab.le, le_rfl⟩, ⟨le_rfl, hab⟩, ⟨hab, le_rfl⟩, le_refl a, le_refl b⟩

/-- Predpostavke `oglat_oklepaj` se dajo izpolniti hkrati. -/
example := oglat_oklepaj 2 5 (by norm_num)

/-- Razlaga 3 in Pogoste napake 5: [2, 5] vsebuje tudi 2,5, π in √10; [3,5; 5,1] vsebuje 4,27 in √20.
trditev: MAT-SS-1/realna-stevila-in-intervali#vsa-stevila
besedilo: »ampak vsebuje tudi $2{,}5$, $\pi$ in $\sqrt{10}$« -/
theorem vsa_stevila : (2.5 : ℝ) ∈ Set.Icc (2 : ℝ) 5 ∧ π ∈ Set.Icc (2 : ℝ) 5 ∧ √10 ∈ Set.Icc (2 : ℝ) 5 ∧
    (4.27 : ℝ) ∈ Set.Icc (3.5 : ℝ) 5.1 ∧ √20 ∈ Set.Icc (3.5 : ℝ) 5.1 := by
  refine ⟨by norm_num, ⟨by linarith [pi_gt_three], by linarith [pi_lt_four]⟩, ⟨?_, ?_⟩, by norm_num, ⟨?_, ?_⟩⟩
  · rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  · rw [Real.sqrt_le_left (by norm_num)]; norm_num
  · rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  · rw [Real.sqrt_le_left (by norm_num)]; norm_num

/-- Razlaga 3: dolžina intervala [a, b] je b − a, središče (a + b)/2 leži v njem.
trditev: MAT-SS-1/realna-stevila-in-intervali#dolzina-sredisce
besedilo: »Dolžina intervala je $b - a$, njegovo središče pa $\dfrac{a + b}{2}$.« -/
theorem dolzina_sredisce (a b : ℝ) (h : a < b) :
    volume (Set.Icc a b) = ENNReal.ofReal (b - a) ∧ (a + b) / 2 ∈ Set.Ioo a b :=
  ⟨Real.volume_Icc, ⟨by linarith, by linarith⟩⟩

/-- Predpostavke `dolzina_sredisce` se dajo izpolniti hkrati. -/
example := dolzina_sredisce 1 5 (by norm_num)

/-- Razlaga 4: A = [1, 5], B = (3, 8): A ∩ B = (3, 5], A ∪ B = [1, 8), A ∖ B = [1, 3].
trditev: MAT-SS-1/realna-stevila-in-intervali#operacije-1-5-3-8
besedilo: »Za $A = [1, 5]$ in $B = (3, 8)$ je $$A \cap B = (3, 5], \qquad A \cup B = [1, 8), \qquad A \setminus B = [1, 3].$$« -/
theorem operacije_1_5_3_8 :
    Set.Icc (1 : ℝ) 5 ∩ Set.Ioo 3 8 = Set.Ioc 3 5 ∧ Set.Icc (1 : ℝ) 5 ∪ Set.Ioo 3 8 = Set.Ico 1 8 ∧
    Set.Icc (1 : ℝ) 5 \ Set.Ioo 3 8 = Set.Icc 1 3 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext x <;>
    simp only [Set.mem_inter_iff, Set.mem_union, Set.mem_sdiff, Set.mem_Icc, Set.mem_Ioo, Set.mem_Ioc,
      Set.mem_Ico, not_and_or, not_lt]
  · constructor
    · rintro ⟨⟨_, h2⟩, h3, _⟩; exact ⟨h3, h2⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, h1, by linarith⟩
  · constructor
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · exact ⟨h1, by linarith⟩
      · exact ⟨by linarith, h2⟩
    · rintro ⟨h1, h2⟩
      rcases le_or_gt x 5 with h | h
      · exact Or.inl ⟨h1, h⟩
      · exact Or.inr ⟨by linarith, h2⟩
  · constructor
    · rintro ⟨⟨h1, h2⟩, h3 | h3⟩
      · exact ⟨h1, h3⟩
      · exact ⟨h1, by linarith⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨h1, by linarith⟩, Or.inl h2⟩

/-- Razlaga 4: pomen preseka, unije in razlike množic realnih števil.
trditev: MAT-SS-1/realna-stevila-in-intervali#operacije-pomen
besedilo: »**presek** $A \cap B$ (elementi, ki so v obeh), **unija** $A \cup B$ (elementi, ki so v vsaj eni) in **razlika** $A \setminus B$ (elementi iz $A$, ki niso v $B$)« -/
theorem operacije_pomen (A B : Set ℝ) : A ∩ B = {x | x ∈ A ∧ x ∈ B} ∧ A ∪ B = {x | x ∈ A ∨ x ∈ B} ∧
    A \ B = {x | x ∈ A ∧ x ∉ B} := ⟨rfl, rfl, rfl⟩

/-- Razlaga 4: rezultati za A = [1, 5], B = (3, 8), s krajišči: 3 ∉ A ∩ B, 5 ∈ A ∩ B, 3 ∈ A ∖ B, 8 ∉ A ∪ B.
trditev: MAT-SS-1/realna-stevila-in-intervali#operacije-rezultat
besedilo: »$$A \cap B = (3, 5], \qquad A \cup B = [1, 8), \qquad A \setminus B = [1, 3].$$« -/
theorem operacije_rezultat (A B : Set ℝ) (hA : A = Set.Icc 1 5) (hB : B = Set.Ioo 3 8) :
    A ∩ B = Set.Ioc 3 5 ∧ A ∪ B = Set.Ico 1 8 ∧ A \ B = Set.Icc 1 3 ∧
    3 ∉ A ∩ B ∧ 5 ∈ A ∩ B ∧ 3 ∈ A \ B ∧ 8 ∉ A ∪ B := by
  subst hA hB
  obtain ⟨h1, h2, h3⟩ := operacije_1_5_3_8
  rw [h1, h2, h3]
  exact ⟨rfl, rfl, rfl, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Predpostavke `operacije_rezultat` se dajo izpolniti hkrati. -/
example := operacije_rezultat (Set.Icc 1 5) (Set.Ioo 3 8) rfl rfl

/-- Razlaga 4 (simulacija): [1, 5] ∩ [3, 8] = [3, 5] in [1, 5) ∩ [3, 8] = [3, 5).
trditev: MAT-SS-1/realna-stevila-in-intervali#simulacija
besedilo: »Opazuj, kako se presek iz $[3, 5]$ spremeni v $[3, 5)$« -/
theorem simulacija : Set.Icc (1 : ℝ) 5 ∩ Set.Icc 3 8 = Set.Icc 3 5 ∧ Set.Ico (1 : ℝ) 5 ∩ Set.Icc 3 8 = Set.Ico 3 5 := by
  constructor
  · rw [Set.Icc_inter_Icc]; norm_num
  · ext x; simp only [Set.mem_inter_iff, Set.mem_Ico, Set.mem_Icc]
    constructor
    · rintro ⟨⟨_, h2⟩, h3, _⟩; exact ⟨h3, h2⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, h1, by linarith⟩

/-- Razlaga 4: (−∞, −2) ∪ (3, ∞) ni en interval: vsebuje −3 in 4, ne pa 0 med njima.
trditev: MAT-SS-1/realna-stevila-in-intervali#dva-dela
besedilo: »Če se intervala ne dotikata, unija ostane iz dveh delov, npr. $(-\infty, -2) \cup (3, \infty)$.« -/
theorem dva_dela : (-3 : ℝ) ∈ Set.Iio (-2) ∪ Set.Ioi 3 ∧ (4 : ℝ) ∈ Set.Iio (-2) ∪ Set.Ioi 3 ∧
    (0 : ℝ) ∉ Set.Iio (-2) ∪ Set.Ioi 3 := by
  simp only [Set.mem_union, Set.mem_Iio, Set.mem_Ioi]; norm_num

/-! ## Razlaga 5: absolutna vrednost in intervali -/

/-- Razlaga 5, Povzetek in Ustno vprašanje 3: |x − c| < r, ≤ r, > r, ≥ r kot interval oziroma unija.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-intervali
besedilo: »$|x - c| < r \iff c - r < x < c + r \iff x \in (c - r,\, c + r)$, - $|x - c| \le r \iff x \in [c - r,\, c + r]$, - $|x - c| > r \iff x \in (-\infty,\, c - r) \cup (c + r,\, \infty)$, - $|x - c| \ge r \iff x \in (-\infty,\, c - r] \cup [c + r,\, \infty)$.« -/
theorem abs_intervali (x c r : ℝ) :
    (|x - c| < r ↔ x ∈ Set.Ioo (c - r) (c + r)) ∧ (|x - c| ≤ r ↔ x ∈ Set.Icc (c - r) (c + r)) ∧
    (r < |x - c| ↔ x ∈ Set.Iio (c - r) ∪ Set.Ioi (c + r)) ∧
    (r ≤ |x - c| ↔ x ∈ Set.Iic (c - r) ∪ Set.Ici (c + r)) := by
  simp only [Set.mem_Ioo, Set.mem_Icc, Set.mem_union, Set.mem_Iio, Set.mem_Ioi, Set.mem_Iic, Set.mem_Ici]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · rw [abs_le]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · rw [lt_abs]; constructor
    · rintro (h | h)
      · right; linarith
      · left; linarith
    · rintro (h | h)
      · right; linarith
      · left; linarith
  · rw [le_abs']; constructor
    · rintro (h | h)
      · left; linarith
      · right; linarith
    · rintro (h | h)
      · left; linarith
      · right; linarith

/-- Razlaga 5, uvod: x > 3 je le del rešitve |x| > 3: −4 je od 0 oddaljen za več kot 3, a ni večji od 3; celotna rešitev
je (−∞, −3) ∪ (3, ∞).
trditev: MAT-SS-1/realna-stevila-in-intervali#polovica-resitev
besedilo: »Kdor reši $|x| > 3$ kot $x > 3$, izgubi polovico rešitev: tudi $-4$ je od $0$ oddaljen za več kot $3$.« -/
theorem polovica_resitev : (3 : ℝ) < |(-4 : ℝ)| ∧ ¬ (3 : ℝ) < -4 ∧ {x : ℝ | 3 < x} ⊂ {x : ℝ | 3 < |x|} ∧
    {x : ℝ | 3 < |x|} = Set.Iio (-3) ∪ Set.Ioi 3 := by
  refine ⟨by norm_num, by norm_num, ⟨fun x (hx : 3 < x) => lt_of_lt_of_le hx (le_abs_self x), fun h => ?_⟩, ?_⟩
  · have : (3 : ℝ) < -4 := h (show (3 : ℝ) < |(-4 : ℝ)| by norm_num)
    norm_num at this
  · ext x; have h := (abs_intervali x 0 3).2.2.1
    simp only [sub_zero, zero_sub, zero_add] at h; exact h

/-- Razlaga 5: |x − c| < r je odprti interval okoli c.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-manj
besedilo: »$|x - c| < r \iff c - r < x < c + r \iff x \in (c - r,\, c + r)$,« -/
theorem abs_manj (x c r : ℝ) : (|x - c| < r ↔ c - r < x ∧ x < c + r) ∧
    (c - r < x ∧ x < c + r ↔ x ∈ Set.Ioo (c - r) (c + r)) := ⟨(abs_intervali x c r).1, Iff.rfl⟩

/-- Razlaga 5: |x − c| ≤ r je zaprti interval; krajišči sta pri r > 0 rešitvi.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-manj-enako
besedilo: »$|x - c| \le r \iff x \in [c - r,\, c + r]$,« -/
theorem abs_manj_enako (c r : ℝ) (hr : 0 < r) : (∀ x, |x - c| ≤ r ↔ x ∈ Set.Icc (c - r) (c + r)) ∧
    |c - r - c| = r ∧ |c + r - c| = r := by
  refine ⟨fun x => (abs_intervali x c r).2.1, ?_, ?_⟩
  · rw [show c - r - c = -r by ring, abs_neg, abs_of_pos hr]
  · rw [show c + r - c = r by ring, abs_of_pos hr]

/-- Predpostavke `abs_manj_enako` se dajo izpolniti hkrati. -/
example := abs_manj_enako 2 3 (by norm_num)

/-- Razlaga 5: |x − c| > r je unija dveh odprtih neomejenih intervalov.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-vec
besedilo: »$|x - c| > r \iff x \in (-\infty,\, c - r) \cup (c + r,\, \infty)$,« -/
theorem abs_vec (x c r : ℝ) : |x - c| > r ↔ x ∈ Set.Iio (c - r) ∪ Set.Ioi (c + r) := (abs_intervali x c r).2.2.1

/-- Razlaga 5: |x − c| ≥ r je unija dveh neomejenih intervalov s krajiščema.
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-vec-enako
besedilo: »$|x - c| \ge r \iff x \in (-\infty,\, c - r] \cup [c + r,\, \infty)$.« -/
theorem abs_vec_enako (x c r : ℝ) : |x - c| ≥ r ↔ x ∈ Set.Iic (c - r) ∪ Set.Ici (c + r) := (abs_intervali x c r).2.2.2

/-- Razlaga 5 in Pogoste napake 3: |x| > 3 ni isto kot x > 3 (−4 je rešitev); |x| < 3 je (−3, 3), |x| > 3 je
(−∞, −3) ∪ (3, ∞); |x − 2| < 3 ⇔ x ∈ (−1, 5).
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-primeri
besedilo: »Pravilno: $|x| < 3$ je $(-3, 3)$, $|x| > 3$ pa je $(-\infty, -3) \cup (3, \infty)$.« -/
theorem abs_primeri (x : ℝ) : (3 < |(-4 : ℝ)| ∧ ¬ (3 < (-4 : ℝ))) ∧ (|x| < 3 ↔ x ∈ Set.Ioo (-3) 3) ∧
    (3 < |x| ↔ x ∈ Set.Iio (-3) ∪ Set.Ioi 3) ∧ (|x - 2| < 3 ↔ x ∈ Set.Ioo (-1) 5) := by
  have h0 := abs_intervali x 0 3
  have h2 := abs_intervali x 2 3
  simp only [sub_zero, zero_sub, zero_add] at h0
  norm_num at h2
  refine ⟨by norm_num, h0.1, h0.2.2.1, h2.1⟩

/-- Razlaga 5: |x − 2| < 3 ima množico rešitev (−1, 5).
trditev: MAT-SS-1/realna-stevila-in-intervali#abs-x2-3
besedilo: »Primer: $|x - 2| < 3$ da $x \in (-1, 5)$« -/
theorem abs_x2_3 : {x : ℝ | |x - 2| < 3} = Set.Ioo (-1) 5 := Set.ext fun x => (abs_primeri x).2.2.2

/-- Razlaga 5, premisli: |x − 4| ≥ 1 ⇔ x ∈ (−∞, 3] ∪ [5, ∞); 4 ni rešitev, 3 in 5 sta.
trditev: MAT-SS-1/realna-stevila-in-intervali#premisli-4-1
besedilo: »Iz dveh kosov, $(-\infty, 3] \cup [5, \infty)$: »vsaj $1$ stran od $4$« pomeni levo ali desno. Število $4$ ni v rešitvi, ker je $|4 - 4| = 0 < 1$. Krajišči $3$ in $5$ sta vključeni zaradi znaka $\ge$.« -/
theorem premisli_4_1 (x : ℝ) : (1 ≤ |x - 4| ↔ x ∈ Set.Iic 3 ∪ Set.Ici 5) ∧ ¬ (1 ≤ |(4 : ℝ) - 4|) ∧
    1 ≤ |(3 : ℝ) - 4| ∧ 1 ≤ |(5 : ℝ) - 4| := by
  have h := (abs_intervali x 4 1).2.2.2
  norm_num at h
  refine ⟨by rw [h]; simp only [Set.mem_union, Set.mem_Iic, Set.mem_Ici], by norm_num, by norm_num, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: |x| po delih in razdalja |AB| = |b − a|.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer1-obrazec
besedilo: »$|x| = x$ za $x \ge 0$ in $|x| = -x$ za $x < 0$. Razdalja točk $A(a)$ in $B(b)$ je $|AB| = |b - a|$.« -/
theorem primer1_obrazec (a b x : ℝ) : (0 ≤ x → |x| = x) ∧ (x < 0 → |x| = -x) ∧ dist a b = |b - a| :=
  ⟨abs_of_nonneg, abs_of_neg, by rw [Real.dist_eq, abs_sub_comm]⟩

/-- Predpostavke `primer1_obrazec` se dajo izpolniti hkrati. -/
example := (primer1_obrazec (-4) 3 5).1 (by norm_num)
example := (primer1_obrazec (-4) 3 (-5)).2.1 (by norm_num)

/-- Primer 1, korak 1: −3 < 0, zato |−3| = −(−3) = 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer1-korak1
besedilo: »Število $-3$ je negativno, zato je $|{-3}| = 3$.« -/
theorem primer1_korak1 : (-3 : ℝ) < 0 ∧ |(-3 : ℝ)| = 3 := by norm_num

/-- Primer 1, korak 2: 5 − 9 = −4, |5 − 9| = |−4| = 4.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer1-korak2
besedilo: »Najprej izračunamo vrednost znotraj absolutne vrednosti: $5 - 9 = -4$, torej $|5 - 9| = |{-4}| = 4$.« -/
theorem primer1_korak2 : (5 : ℝ) - 9 = -4 ∧ |(5 : ℝ) - 9| = |(-4 : ℝ)| ∧ |(-4 : ℝ)| = 4 := by norm_num

/-- Primer 1, korak 3: |−2| = 2.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer1-korak3
besedilo: »Podobno $|{-2}| = 2$.« -/
theorem primer1_korak3 : |(-2 : ℝ)| = 2 := by norm_num

/-- Primer 1, korak 4: celotni izraz je 3 + 4 − 2 = 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer1-korak4
besedilo: »Vrednost izraza: $3 + 4 - 2 = 5$.« -/
theorem primer1_korak4 : |(-3 : ℝ)| + |(5 : ℝ) - 9| - |(-2 : ℝ)| = 3 + 4 - 2 ∧ (3 : ℝ) + 4 - 2 = 5 := by norm_num

/-- Primer 1, korak 5: razdalja točk −4 in 3 je 7, v obeh smereh.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer1-korak5
besedilo: »Razdalja: $|AB| = |3 - (-4)| = |7| = 7$. Preverba v drugi smeri: $|{-4} - 3| = |{-7}| = 7$.« -/
theorem primer1_korak5 : dist (-4 : ℝ) 3 = |(3 : ℝ) - (-4)| ∧ |(3 : ℝ) - (-4)| = |(7 : ℝ)| ∧ |(7 : ℝ)| = 7 ∧
    |(-4 : ℝ) - 3| = |(-7 : ℝ)| ∧ |(-7 : ℝ)| = 7 :=
  ⟨by rw [Real.dist_eq, abs_sub_comm], by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 1: |−3| + |5 − 9| − |−2| = 3 + 4 − 2 = 5; |AB| = |3 − (−4)| = |7| = 7 = |−4 − 3|.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer1
besedilo: »vrednost izraza je $5$, točki $A$ in $B$ sta oddaljeni za $7$ enot.« -/
theorem primer1 : |(-3 : ℝ)| + |(5 : ℝ) - 9| - |(-2 : ℝ)| = 3 + 4 - 2 ∧ (3 : ℝ) + 4 - 2 = 5 ∧ (5 : ℝ) - 9 = -4 ∧
    |(3 : ℝ) - (-4)| = |(7 : ℝ)| ∧ |(7 : ℝ)| = 7 ∧ |(-4 : ℝ) - 3| = 7 := by norm_num

/-- Primer 2: A = [−2, 4), B = (1, 6]: A ∩ B = (1, 4), A ∪ B = [−2, 6], A ∖ B = [−2, 1]; 1 ∈ A ∖ B, 4 ∈ A ∪ B,
4 ∉ A ∩ B.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer2
besedilo: »Odgovor: $A \cap B = (1, 4)$, $A \cup B = [-2, 6]$, $A \setminus B = [-2, 1]$.« -/
theorem primer2 :
    Set.Ico (-2 : ℝ) 4 ∩ Set.Ioc 1 6 = Set.Ioo 1 4 ∧ Set.Ico (-2 : ℝ) 4 ∪ Set.Ioc 1 6 = Set.Icc (-2) 6 ∧
    Set.Ico (-2 : ℝ) 4 \ Set.Ioc 1 6 = Set.Icc (-2) 1 ∧ (1 : ℝ) ∈ Set.Ico (-2 : ℝ) 4 \ Set.Ioc 1 6 ∧
    (4 : ℝ) ∈ Set.Ico (-2 : ℝ) 4 ∪ Set.Ioc 1 6 ∧ (4 : ℝ) ∉ Set.Ico (-2 : ℝ) 4 ∩ Set.Ioc 1 6 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext x; simp only [Set.mem_inter_iff, Set.mem_Ico, Set.mem_Ioc, Set.mem_Ioo]
    constructor
    · rintro ⟨⟨_, h2⟩, h3, _⟩; exact ⟨h3, h2⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, h1, by linarith⟩
  · ext x; simp only [Set.mem_union, Set.mem_Ico, Set.mem_Ioc, Set.mem_Icc]
    constructor
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · exact ⟨h1, by linarith⟩
      · exact ⟨by linarith, h2⟩
    · rintro ⟨h1, h2⟩
      rcases lt_or_ge x 4 with h | h
      · exact Or.inl ⟨h1, h⟩
      · exact Or.inr ⟨by linarith, h2⟩
  · ext x; simp only [Set.mem_sdiff, Set.mem_Ico, Set.mem_Ioc, Set.mem_Icc, not_and_or, not_lt]
    constructor
    · rintro ⟨⟨h1, _⟩, h3 | h3⟩
      · exact ⟨h1, h3⟩
      · exact ⟨h1, by linarith⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨h1, by linarith⟩, Or.inl h2⟩
  · simp only [Set.mem_sdiff, Set.mem_Ico, Set.mem_Ioc]; norm_num
  · simp only [Set.mem_union, Set.mem_Ico, Set.mem_Ioc]; norm_num
  · simp only [Set.mem_inter_iff, Set.mem_Ico, Set.mem_Ioc]; norm_num

/-- Primer 2, obrazec: pripadnost preseku, uniji in razliki.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer2-obrazec
besedilo: »$x \in A \cap B \iff x \in A \text{ in } x \in B$; $\;x \in A \cup B \iff x \in A \text{ ali } x \in B$; $\;x \in A \setminus B \iff x \in A \text{ in } x \notin B$« -/
theorem primer2_obrazec (A B : Set ℝ) (x : ℝ) : (x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B) ∧ (x ∈ A ∪ B ↔ x ∈ A ∨ x ∈ B) ∧
    (x ∈ A \ B ↔ x ∈ A ∧ x ∉ B) := ⟨Iff.rfl, Iff.rfl, Iff.rfl⟩

/-- Primer 2, korak 1: A = [−2, 4) in B = (1, 6] z neenačbami.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer2-korak1
besedilo: »Z neenačbami: $A$ so števila z $-2 \le x < 4$, $B$ pa števila z $1 < x \le 6$.« -/
theorem primer2_korak1 : Set.Ico (-2 : ℝ) 4 = {x | -2 ≤ x ∧ x < 4} ∧ Set.Ioc (1 : ℝ) 6 = {x | 1 < x ∧ x ≤ 6} :=
  ⟨rfl, rfl⟩

/-- Primer 2, korak 2: večja leva meja je 1 (1 ∉ B), manjša desna 4 (4 ∉ A); A ∩ B = (1, 4).
trditev: MAT-SS-1/realna-stevila-in-intervali#primer2-presek
besedilo: »**Presek:** hkrati morata veljati obe neenačbi. Večja leva meja je $1$ (izključena, ker $1 \notin B$), manjša desna meja je $4$ (izključena, ker $4 \notin A$). Torej $A \cap B = (1, 4)$.« -/
theorem primer2_presek : max (-2 : ℝ) 1 = 1 ∧ (1 : ℝ) ∉ Set.Ioc (1 : ℝ) 6 ∧ min (4 : ℝ) 6 = 4 ∧
    (4 : ℝ) ∉ Set.Ico (-2 : ℝ) 4 ∧ Set.Ico (-2 : ℝ) 4 ∩ Set.Ioc 1 6 = Set.Ioo 1 4 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, primer2.1⟩

/-- Primer 2, korak 3: A ∪ B = [−2, 6] z najmanjšim elementom −2 (v A) in največjim 6 (v B); A in B se prekrivata,
1 ∈ A in 4 ∈ B.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer2-unija
besedilo: »**Unija:** najmanjši element je $-2$ (v $A$), največji je $6$ (v $B$). Intervala se prekrivata, zato vmes ni vrzeli. Torej $A \cup B = [-2, 6]$. Preverimo krajišči: $1 \in A$, $4 \in B$, zato ni luknje.« -/
theorem primer2_unija : IsLeast (Set.Ico (-2 : ℝ) 4 ∪ Set.Ioc 1 6) (-2) ∧ (-2 : ℝ) ∈ Set.Ico (-2 : ℝ) 4 ∧
    IsGreatest (Set.Ico (-2 : ℝ) 4 ∪ Set.Ioc 1 6) 6 ∧ (6 : ℝ) ∈ Set.Ioc (1 : ℝ) 6 ∧
    (Set.Ico (-2 : ℝ) 4 ∩ Set.Ioc 1 6).Nonempty ∧ Set.Ico (-2 : ℝ) 4 ∪ Set.Ioc 1 6 = Set.Icc (-2) 6 ∧
    (1 : ℝ) ∈ Set.Ico (-2 : ℝ) 4 ∧ (4 : ℝ) ∈ Set.Ioc (1 : ℝ) 6 := by
  rw [primer2.2.1, primer2.1]
  exact ⟨isLeast_Icc (by norm_num), by norm_num, isGreatest_Icc (by norm_num), by norm_num, ⟨2, by norm_num⟩, rfl,
    by norm_num, by norm_num⟩

/-- Primer 2, korak 4: iz A odstranimo števila z x > 1, ostanejo −2 ≤ x ≤ 1; 1 ∉ B ostane; A ∖ B = [−2, 1].
trditev: MAT-SS-1/realna-stevila-in-intervali#primer2-razlika
besedilo: »**Razlika:** iz $A$ odstranimo vse, kar je v $B$, to je števila z $x > 1$. Ostanejo števila z $-2 \le x \le 1$. Število $1$ ni v $B$, zato ostane: $A \setminus B = [-2, 1]$.« -/
theorem primer2_razlika : (∀ x ∈ Set.Ico (-2 : ℝ) 4, x ∈ Set.Ioc (1 : ℝ) 6 ↔ 1 < x) ∧
    Set.Ico (-2 : ℝ) 4 \ Set.Ioc 1 6 = {x | -2 ≤ x ∧ x ≤ 1} ∧ (1 : ℝ) ∉ Set.Ioc (1 : ℝ) 6 ∧
    Set.Ico (-2 : ℝ) 4 \ Set.Ioc 1 6 = Set.Icc (-2) 1 :=
  ⟨fun x hx => ⟨fun h => h.1, fun h => ⟨h, by linarith [hx.2]⟩⟩, primer2.2.2.1, by norm_num, primer2.2.2.1⟩

/-- Primer 2, korak 4: predpostavka je izpolnjena pri x = 2. -/
example := primer2_razlika.1 2 (by norm_num)

/-- Primer 2, korak 5: 1 je v A in ne v B, torej v razliki; 4 je v B in ne v A, torej v uniji, a ne v preseku.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer2-preverba
besedilo: »Preverba s števili: $x = 1$ je v $A$, ni v $B$, torej je v razliki. Število $x = 4$ je v $B$, ni v $A$, torej je v uniji, ne pa v preseku.« -/
theorem primer2_preverba : ((1 : ℝ) ∈ Set.Ico (-2 : ℝ) 4 ∧ (1 : ℝ) ∉ Set.Ioc (1 : ℝ) 6 ∧
      (1 : ℝ) ∈ Set.Ico (-2 : ℝ) 4 \ Set.Ioc 1 6) ∧
    (4 : ℝ) ∈ Set.Ioc (1 : ℝ) 6 ∧ (4 : ℝ) ∉ Set.Ico (-2 : ℝ) 4 ∧ (4 : ℝ) ∈ Set.Ico (-2 : ℝ) 4 ∪ Set.Ioc 1 6 ∧
    (4 : ℝ) ∉ Set.Ico (-2 : ℝ) 4 ∩ Set.Ioc 1 6 :=
  ⟨⟨by norm_num, by norm_num, primer2.2.2.2.1⟩, by norm_num, by norm_num, primer2.2.2.2.2.1, primer2.2.2.2.2.2⟩

/-- Primer 3, obrazec: za c = (a + b)/2 in r = (b − a)/2 je |x − c| ≤ r ⇔ x ∈ [c − r, c + r], in ta interval je [a, b].
trditev: MAT-SS-1/realna-stevila-in-intervali#primer3-obrazec
besedilo: »$c = \dfrac{a + b}{2}$, $\; r = \dfrac{b - a}{2}$ in $|x - c| \le r \iff x \in [c - r,\, c + r]$« -/
theorem primer3_obrazec (a b c r x : ℝ) (hc : c = (a + b) / 2) (hr : r = (b - a) / 2) :
    (|x - c| ≤ r ↔ x ∈ Set.Icc (c - r) (c + r)) ∧ c - r = a ∧ c + r = b :=
  ⟨(abs_intervali x c r).2.1, by rw [hc, hr]; ring, by rw [hc, hr]; ring⟩

/-- Predpostavke `primer3_obrazec` se dajo izpolniti hkrati. -/
example := primer3_obrazec 60 100 80 20 96 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: 60 ≤ x ≤ 100 je [60, 100], obe meji sta vključeni.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer3-korak1
besedilo: »»Obe meji vključno« pomeni $60 \le x \le 100$, zato sta oklepaja oglata: $x \in [60, 100]$.« -/
theorem primer3_korak1 : (∀ x : ℝ, 60 ≤ x ∧ x ≤ 100 ↔ x ∈ Set.Icc (60 : ℝ) 100) ∧ (60 : ℝ) ∈ Set.Icc (60 : ℝ) 100 ∧
    (100 : ℝ) ∈ Set.Icc (60 : ℝ) 100 := ⟨fun _ => Iff.rfl, by norm_num, by norm_num⟩

/-- Primer 3, korak 2: 80 = (60 + 100)/2 je edina točka, enako oddaljena od obeh mej.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer3-korak2
besedilo: »Središče leži na sredini med mejama: $c = \dfrac{60 + 100}{2} = 80$.« -/
theorem primer3_korak2 : ((60 : ℝ) + 100) / 2 = 80 ∧ ∀ c : ℝ, |c - 60| = |c - 100| ↔ c = 80 := by
  refine ⟨by norm_num, fun c => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩
  rcases abs_eq_abs.mp h with h | h <;> linarith

/-- Primer 3, korak 3: polmer (100 − 60)/2 = 20 je razdalja od 80 do obeh mej.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer3-korak3
besedilo: »Polmer je pol dolžine intervala, ker sega od središča enako daleč v obe smeri: $r = \dfrac{100 - 60}{2} = 20$.« -/
theorem primer3_korak3 : ((100 : ℝ) - 60) / 2 = 20 ∧ |(60 : ℝ) - 80| = 20 ∧ |(100 : ℝ) - 80| = 20 := by norm_num

/-- Primer 3: [60, 100]; c = (60 + 100)/2 = 80, r = (100 − 60)/2 = 20; |x − 80| ≤ 20 ⇔ x ∈ [60, 100];
|58 − 80| = 22 > 20 (ni normalen), |96 − 80| = 16 ≤ 20 (je normalen).
trditev: MAT-SS-1/realna-stevila-in-intervali#primer3
besedilo: »Odgovor: pogoj je $|x - 80| \le 20$, normalen je le utrip $96$ na minuto.« -/
theorem primer3 (x : ℝ) :
    ((60 : ℝ) + 100) / 2 = 80 ∧ ((100 : ℝ) - 60) / 2 = 20 ∧ (|x - 80| ≤ 20 ↔ x ∈ Set.Icc (60 : ℝ) 100) ∧
    (80 : ℝ) - 20 = 60 ∧ (80 : ℝ) + 20 = 100 ∧ |(58 : ℝ) - 80| = 22 ∧ (20 : ℝ) < 22 ∧ |(96 : ℝ) - 80| = 16 ∧
    (16 : ℝ) ≤ 20 := by
  have h := (abs_intervali x 80 20).2.1
  norm_num at h
  exact ⟨by norm_num, by norm_num, h, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, korak 4: |x − 80| ≤ 20 opisuje natanko [60, 100]; 80 − 20 = 60, 80 + 20 = 100.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer3-korak4
besedilo: »Pogoj je $|x - 80| \le 20$. Preverba: $80 - 20 = 60$ in $80 + 20 = 100$, to sta ravno meji.« -/
theorem primer3_korak4 : {x : ℝ | |x - 80| ≤ 20} = Set.Icc 60 100 ∧ (80 : ℝ) - 20 = 60 ∧ (80 : ℝ) + 20 = 100 :=
  ⟨Set.ext fun x => (primer3 x).2.2.1, by norm_num, by norm_num⟩

/-- Primer 4, obrazec: |u| po delih in |u| = a (a > 0) ⇔ u = a ali u = −a.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4-obrazec
besedilo: »$|u| = u$ za $u \ge 0$ in $|u| = -u$ za $u < 0$; $\;|u| = a$ z $a > 0$ $\iff u = a$ ali $u = -a$« -/
theorem primer4_obrazec (u a : ℝ) : (0 ≤ u → |u| = u) ∧ (u < 0 → |u| = -u) ∧ (0 < a → (|u| = a ↔ u = a ∨ u = -a)) :=
  ⟨abs_of_nonneg, abs_of_neg, fun ha => abs_eq ha.le⟩

/-- Predpostavke `primer4_obrazec` se dajo izpolniti hkrati. -/
example := (primer4_obrazec 3 3).1 (by norm_num)
example := (primer4_obrazec (-3) 3).2.1 (by norm_num)
example := (primer4_obrazec (-3) 3).2.2 (by norm_num)

/-- Primer 4, korak 1: ničli sta −1 in 3; na vsakem od treh delov premice imata x + 1 in x − 3 stalen predznak.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4-korak1
besedilo: »Ničli izrazov v absolutnih vrednostih sta $x = -1$ in $x = 3$. Na vsakem intervalu med njima ima vsak izraz stalen predznak.« -/
theorem primer4_korak1 (x : ℝ) : (x + 1 = 0 ↔ x = -1) ∧ (x - 3 = 0 ↔ x = 3) ∧
    (x < -1 → x + 1 < 0 ∧ x - 3 < 0) ∧ (-1 < x → x < 3 → 0 < x + 1 ∧ x - 3 < 0) ∧ (3 < x → 0 < x + 1 ∧ 0 < x - 3) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    fun h => ⟨by linarith, by linarith⟩, fun h h' => ⟨by linarith, by linarith⟩, fun h => ⟨by linarith, by linarith⟩⟩

/-- Predpostavke `primer4_korak1` se dajo izpolniti hkrati. -/
example := (primer4_korak1 (-2)).2.2.1 (by norm_num)
example := (primer4_korak1 0).2.2.2.1 (by norm_num) (by norm_num)
example := (primer4_korak1 5).2.2.2.2 (by norm_num)

/-- Primer 4 a): E = |x + 1| + |x − 3| je za −1 ≤ x < 3 enak (x + 1) + (3 − x) = 4, za x ≥ 3 pa
(x + 1) + (x − 3) = 2x − 2; preizkusa |1| + |−3| = 4 in |6| + |2| = 8 = 2 · 5 − 2.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4a
besedilo: »za $-1 \le x < 3$ je $E = 4$, za $x \ge 3$ je $E = 2x - 2$.« -/
theorem primer4a (x : ℝ) :
    (-1 ≤ x → x < 3 → |x + 1| + |x - 3| = (x + 1) + (3 - x) ∧ (x + 1) + (3 - x) = 4) ∧
    (3 ≤ x → |x + 1| + |x - 3| = (x + 1) + (x - 3) ∧ (x + 1) + (x - 3) = 2 * x - 2) ∧
    |(1 : ℝ)| + |(-3 : ℝ)| = 4 ∧ |(6 : ℝ)| + |(2 : ℝ)| = 8 ∧ (8 : ℝ) = 2 * 5 - 2 := by
  refine ⟨fun h1 h2 => ⟨?_, by ring⟩, fun h => ⟨?_, by ring⟩, by norm_num, by norm_num, by norm_num⟩
  · rw [abs_of_nonneg (by linarith), abs_of_neg (by linarith)]; ring
  · rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]

/-- Predpostavke `primer4a` se dajo izpolniti hkrati. -/
example := (primer4a 0).1 (by norm_num) (by norm_num)
example := (primer4a 5).2.1 (by norm_num)

/-- Primer 4, korak 2: za −1 ≤ x < 3 je x + 1 ≥ 0, x − 3 < 0 in E = (x + 1) + (3 − x) = 4; preizkus pri x = 0.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4-korak2
besedilo: »Za $-1 \le x < 3$ je $x + 1 \ge 0$ in $x - 3 < 0$, zato je $E = (x + 1) + (3 - x) = 4$. Preizkus z $x = 0$: $|1| + |-3| = 4$.« -/
theorem primer4_korak2 : (∀ x : ℝ, -1 ≤ x → x < 3 → x + 1 ≥ 0 ∧ x - 3 < 0 ∧
      |x + 1| + |x - 3| = (x + 1) + (3 - x) ∧ (x + 1) + (3 - x) = 4) ∧
    |(0 : ℝ) + 1| + |(0 : ℝ) - 3| = |(1 : ℝ)| + |(-3 : ℝ)| ∧ |(1 : ℝ)| + |(-3 : ℝ)| = 4 :=
  ⟨fun x h1 h2 => ⟨by linarith, by linarith, (primer4a x).1 h1 h2⟩, by norm_num, by norm_num⟩

/-- Primer 4, korak 2: predpostavki sta izpolnjeni pri x = 2. -/
example := primer4_korak2.1 2 (by norm_num) (by norm_num)

/-- Primer 4, korak 3: za x ≥ 3 sta oba izraza nenegativna in E = (x + 1) + (x − 3) = 2x − 2; preizkus pri x = 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4-korak3
besedilo: »Za $x \ge 3$ sta oba izraza nenegativna, zato je $E = (x + 1) + (x - 3) = 2x - 2$. Preizkus z $x = 5$: $|6| + |2| = 8 = 2 \cdot 5 - 2$.« -/
theorem primer4_korak3 : (∀ x : ℝ, 3 ≤ x → 0 ≤ x + 1 ∧ 0 ≤ x - 3 ∧
      |x + 1| + |x - 3| = (x + 1) + (x - 3) ∧ (x + 1) + (x - 3) = 2 * x - 2) ∧
    |(5 : ℝ) + 1| + |(5 : ℝ) - 3| = |(6 : ℝ)| + |(2 : ℝ)| ∧ |(6 : ℝ)| + |(2 : ℝ)| = 8 ∧ (8 : ℝ) = 2 * 5 - 2 :=
  ⟨fun x h => ⟨by linarith, by linarith, (primer4a x).2.1 h⟩, by norm_num, by norm_num, by norm_num⟩

/-- Primer 4, korak 3: predpostavka je izpolnjena pri x = 5. -/
example := primer4_korak3.1 5 (by norm_num)

/-- Primer 4, korak 4: E je vsota razdalj točke x od −1 in 3; za točke med njima je enaka razdalji 4 med −1 in 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4-korak4
besedilo: »Na premici je $E$ vsota razdalj točke $x$ od $-1$ in od $3$. Za točke med njima je ta vsota enaka razdalji $4$ med $-1$ in $3$.« -/
theorem primer4_korak4 : (∀ x : ℝ, |x + 1| + |x - 3| = dist x (-1) + dist x 3) ∧ dist (-1 : ℝ) 3 = 4 ∧
    ∀ x ∈ Set.Icc (-1 : ℝ) 3, dist x (-1) + dist x 3 = dist (-1 : ℝ) 3 := by
  have h : dist (-1 : ℝ) 3 = 4 := by rw [Real.dist_eq]; norm_num
  refine ⟨fun x => by rw [Real.dist_eq, Real.dist_eq, sub_neg_eq_add], h, fun x hx => ?_⟩
  rw [h, Real.dist_eq, Real.dist_eq, sub_neg_eq_add, abs_of_nonneg (by linarith [hx.1]),
    abs_of_nonpos (by linarith [hx.2])]
  ring

/-- Primer 4, korak 4: predpostavka je izpolnjena pri x = 1. -/
example := primer4_korak4.2.2 1 (by norm_num)

/-- Primer 4, korak 5: 5 − 2x = 3 ⇔ −2x = −2 ⇔ x = 1; 5 − 2x = −3 ⇔ −2x = −8 ⇔ x = 4; oboje skupaj je |5 − 2x| = 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4-korak5
besedilo: »Enačba: $5 - 2x = 3$ ali $5 - 2x = -3$. Prva da $-2x = -2$ in $x = 1$, druga $-2x = -8$ in $x = 4$.« -/
theorem primer4_korak5 (x : ℝ) : (|5 - 2 * x| = 3 ↔ 5 - 2 * x = 3 ∨ 5 - 2 * x = -3) ∧
    ((5 - 2 * x = 3 ↔ -2 * x = -2) ∧ (-2 * x = -2 ↔ x = 1)) ∧
    (5 - 2 * x = -3 ↔ -2 * x = -8) ∧ (-2 * x = -8 ↔ x = 4) := by
  refine ⟨abs_eq (by norm_num), ⟨?_, ?_⟩, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 4, korak 6: preizkus rešitev 1 in 4 v izrazu |5 − 2x|.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4-korak6
besedilo: »Preizkus: $|5 - 2| = 3$ in $|5 - 8| = |-3| = 3$.« -/
theorem primer4_korak6 : (|(5 : ℝ) - 2 * 1| = |(5 : ℝ) - 2| ∧ |(5 : ℝ) - 2| = 3) ∧
    |(5 : ℝ) - 2 * 4| = |(5 : ℝ) - 8| ∧ |(5 : ℝ) - 8| = |(-3 : ℝ)| ∧ |(-3 : ℝ)| = 3 := by norm_num

/-- Primer 4 b) in RACUN: |5 − 2x| = 3 ⇔ x = 1 ali x = 4 (5 − 2x = 3: −2x = −2; 5 − 2x = −3: −2x = −8);
preizkus |5 − 2| = 3, |5 − 8| = 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#primer4b
besedilo: »Rešitvi enačbe sta $x = 1$ in $x = 4$.« -/
theorem primer4b (x : ℝ) : (|5 - 2 * x| = 3 ↔ x = 1 ∨ x = 4) ∧ |(5 : ℝ) - 2| = 3 ∧ |(5 : ℝ) - 8| = 3 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [abs_eq (by norm_num : (0 : ℝ) ≤ 3)]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; rw [h]; norm_num
    · right; rw [h]; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1: |a + b| = |a| + |b| velja natanko pri istem predznaku; |3 + (−5)| = 2, |3| + |−5| = 8.
trditev: MAT-SS-1/realna-stevila-in-intervali#napaka-vsota
besedilo: »To velja le, če imata $a$ in $b$ isti predznak (ali je eno od njiju $0$). Za $a = 3$, $b = -5$ je $|3 + (-5)| = |{-2}| = 2$, medtem ko je $|3| + |{-5}| = 8$.« -/
theorem napaka_vsota (a b : ℝ) : (|a + b| = |a| + |b| ↔ 0 ≤ a ∧ 0 ≤ b ∨ a ≤ 0 ∧ b ≤ 0) ∧
    |(3 : ℝ) + (-5)| = 2 ∧ |(3 : ℝ)| + |(-5 : ℝ)| = 8 :=
  ⟨abs_add_eq_add_abs_iff a b, by norm_num, by norm_num⟩

/-- Pogoste napake 2: |2 − 5| = |−3| = 3, ne 7.
trditev: MAT-SS-1/realna-stevila-in-intervali#napaka-minus
besedilo: »Pravilno: $2 - 5 = -3$, ta vrednost je negativna, zato jo zamenjaš z nasprotno: $|{-3}| = 3$.« -/
theorem napaka_minus : (2 : ℝ) - 5 = -3 ∧ |(2 : ℝ) - 5| = 3 ∧ |(2 : ℝ) - 5| ≠ 7 := by norm_num

/-- Pogoste napake 4: x ≥ 2 je [2, ∞), 2 ≤ x ≤ 5 je [2, 5] in ne (2, 5) (2 ni v (2, 5)).
trditev: MAT-SS-1/realna-stevila-in-intervali#napaka-oklepaji
besedilo: »Pravilno: $2 \le x \le 5$ je $[2, 5]$.« -/
theorem napaka_oklepaji (x : ℝ) : (2 ≤ x ↔ x ∈ Set.Ici (2 : ℝ)) ∧ (2 ≤ x ∧ x ≤ 5 ↔ x ∈ Set.Icc (2 : ℝ) 5) ∧
    (2 : ℝ) ∉ Set.Ioo (2 : ℝ) 5 :=
  ⟨Iff.rfl, Iff.rfl, fun h => lt_irrefl _ h.1⟩

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: |x| je x za x ≥ 0 in −x za x < 0, torej vedno večje od števil x in −x.
trditev: MAT-SS-1/realna-stevila-in-intervali#povzetek-abs
besedilo: »**Absolutna vrednost**: $|x| = x$ za $x \ge 0$, $|x| = -x$ za $x < 0$.« -/
theorem povzetek_abs (x : ℝ) : (0 ≤ x → |x| = x) ∧ (x < 0 → |x| = -x) ∧ |x| = max x (-x) :=
  ⟨abs_of_nonneg, abs_of_neg, rfl⟩

/-- Predpostavke `povzetek_abs` se dajo izpolniti hkrati. -/
example := (povzetek_abs 5).1 (by norm_num)
example := (povzetek_abs (-5)).2.1 (by norm_num)

/-- Povzetek: lastnosti absolutne vrednosti.
trditev: MAT-SS-1/realna-stevila-in-intervali#povzetek-lastnosti
besedilo: »Lastnosti: $|{-x}| = |x|$, $|ab| = |a||b|$, $|a + b| \le |a| + |b|$.« -/
theorem povzetek_lastnosti (a b x : ℝ) : |-x| = |x| ∧ |a * b| = |a| * |b| ∧ |a + b| ≤ |a| + |b| :=
  ⟨abs_neg x, abs_mul a b, abs_add_le a b⟩

/-- Povzetek (tabela): množica rešitev |x| = a pri a > 0, a = 0 in a < 0.
trditev: MAT-SS-1/realna-stevila-in-intervali#povzetek-enacba
besedilo: »$x = \pm a$ | $x = 0$ | ni rešitve« -/
theorem povzetek_enacba (a : ℝ) : (0 < a → {x : ℝ | |x| = a} = {a, -a}) ∧ (a = 0 → {x : ℝ | |x| = a} = {0}) ∧
    (a < 0 → {x : ℝ | |x| = a} = ∅) :=
  ⟨fun h => (enacba_pozitiven a h).1, fun h => by rw [h]; exact enacba_nic, fun h => (enacba_negativen a h).2⟩

/-- Predpostavke `povzetek_enacba` se dajo izpolniti hkrati. -/
example := (povzetek_enacba 5).1 (by norm_num)
example := (povzetek_enacba 0).2.1 rfl
example := (povzetek_enacba (-1)).2.2 (by norm_num)

/-- Povzetek: |u| = a (a > 0) za poljuben izraz u = f(x).
trditev: MAT-SS-1/realna-stevila-in-intervali#povzetek-u
besedilo: »Iz $|u| = a$ ($a > 0$) sledi $u = a$ ali $u = -a$.« -/
theorem povzetek_u (f : ℝ → ℝ) (a : ℝ) (ha : 0 < a) (x : ℝ) : |f x| = a ↔ f x = a ∨ f x = -a := abs_eq ha.le

/-- Predpostavke `povzetek_u` se dajo izpolniti hkrati. -/
example := povzetek_u (fun x => 2 * x - 1) 7 (by norm_num) 4

/-- Povzetek (višja raven): »manj kot« je odprti interval okoli c.
trditev: MAT-SS-1/realna-stevila-in-intervali#povzetek-med
besedilo: »$$|x - c| < r \iff x \in (c - r,\, c + r)$$« -/
theorem povzetek_med (x c r : ℝ) : |x - c| < r ↔ x ∈ Set.Ioo (c - r) (c + r) := (abs_intervali x c r).1

/-- Ponovitev (na pamet): |x| po delih.
trditev: MAT-SS-1/realna-stevila-in-intervali#ponovitev-abs
besedilo: »$|x| = x$ za $x \ge 0$, $|x| = -x$ za $x < 0$ (na pamet)« -/
theorem ponovitev_abs : (∀ x : ℝ, 0 ≤ x → |x| = x) ∧ ∀ x : ℝ, x < 0 → |x| = -x :=
  ⟨fun _ => abs_of_nonneg, fun _ => abs_of_neg⟩

/-- Ponovitev (na pamet): predpostavki sta izpolnjeni pri 5 in −5. -/
example := ponovitev_abs.1 5 (by norm_num)
example := ponovitev_abs.2 (-5) (by norm_num)

/-- Ponovitev (na pamet): zmnožek in trikotniška neenakost.
trditev: MAT-SS-1/realna-stevila-in-intervali#ponovitev-lastnosti
besedilo: »$|ab| = |a||b|$, $|a + b| \le |a| + |b|$ (na pamet)« -/
theorem ponovitev_lastnosti (a b : ℝ) : |a * b| = |a| * |b| ∧ |a + b| ≤ |a| + |b| := ⟨abs_mul a b, abs_add_le a b⟩

/-- Ponovitev (na pamet): enačba |u| = a pri a > 0 in a < 0.
trditev: MAT-SS-1/realna-stevila-in-intervali#ponovitev-enacba
besedilo: »$|u| = a$, $a > 0$ $\Rightarrow$ $u = a$ ali $u = -a$; za $a < 0$ ni rešitve (na pamet)« -/
theorem ponovitev_enacba (u a : ℝ) : (0 < a → |u| = a → u = a ∨ u = -a) ∧ (a < 0 → |u| ≠ a) :=
  ⟨fun ha h => (abs_eq ha.le).mp h, (enacba_abs u a).2.2⟩

/-- Predpostavke `ponovitev_enacba` se dajo izpolniti hkrati. -/
example := (ponovitev_enacba (-7) 7).1 (by norm_num) (by norm_num)
example := (ponovitev_enacba 2 (-7)).2 (by norm_num)

/-- Ponovitev (na pamet, višja raven): |x − c| < r kot množica rešitev.
trditev: MAT-SS-1/realna-stevila-in-intervali#ponovitev-visja
besedilo: »višja raven: $|x - c| < r \iff x \in (c - r,\, c + r)$ (na pamet)« -/
theorem ponovitev_visja (c r : ℝ) : {x : ℝ | |x - c| < r} = Set.Ioo (c - r) (c + r) :=
  Set.ext fun x => (abs_intervali x c r).1

/-- Pazi na (višja raven): |x| > 3 je (−∞, −3) ∪ (3, ∞) in ne (−3, 3) (množici nimata skupnega elementa).
trditev: MAT-SS-1/realna-stevila-in-intervali#pazi-zunaj
besedilo: »Višja raven: $|x| > 3$ je zunaj: $(-\infty, -3) \cup (3, \infty)$, ne $(-3, 3)$.« -/
theorem pazi_zunaj : {x : ℝ | |x| > 3} = Set.Iio (-3) ∪ Set.Ioi 3 ∧ {x : ℝ | |x| > 3} ∩ Set.Ioo (-3) 3 = ∅ := by
  refine ⟨polovica_resitev.2.2.2, Set.eq_empty_of_forall_notMem ?_⟩
  rintro x ⟨h1, h2⟩
  exact lt_asymm h1 (abs_lt.mpr h2)

/-- Pazi na: x ≥ 2 je [2, ∞): krajišče 2 je vključeno, navzgor pa ni največjega elementa.
trditev: MAT-SS-1/realna-stevila-in-intervali#pazi-oklepaj
besedilo: »Pri $\le$ in $\ge$ oglat oklepaj, ob $\infty$ vedno okrogel: $[2, \infty)$.« -/
theorem pazi_oklepaj : {x : ℝ | x ≥ 2} = Set.Ici 2 ∧ (2 : ℝ) ∈ Set.Ici (2 : ℝ) ∧ ¬ ∃ m, IsGreatest (Set.Ici (2 : ℝ)) m := by
  refine ⟨rfl, le_refl _, fun ⟨m, h1, h2⟩ => ?_⟩
  have h1 : 2 ≤ m := h1
  have := h2 (show m + 1 ∈ Set.Ici (2 : ℝ) from (by linarith : (2 : ℝ) ≤ m + 1))
  linarith

/-! ## Za maturo -/

/-- Naloga 1 in RACUN: 2|x + 1| − 3 = 5 ⇔ |x + 1| = 4 ⇔ x = 3 ali x = −5; preizkus 2|4| − 3 = 5, 2|−4| − 3 = 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga1
besedilo: »Odgovor: rešitvi sta $x = 3$ in $x = -5$.« -/
theorem naloga1 (x : ℝ) : (2 * |x + 1| - 3 = 5 ↔ |x + 1| = 4) ∧ (|x + 1| = 4 ↔ x = 3 ∨ x = -5) ∧
    2 * |(4 : ℝ)| - 3 = 5 ∧ 2 * |(-4 : ℝ)| - 3 = 5 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ?_, by norm_num, by norm_num⟩
  rw [abs_eq (by norm_num : (0 : ℝ) ≤ 4)]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; rw [h]; norm_num
    · right; rw [h]; norm_num

/-- Naloga 1, korak 1: 2|x + 1| − 3 = 5 ⇔ 2|x + 1| = 8 ⇔ |x + 1| = 4.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga1-korak1
besedilo: »Absolutno vrednost osamimo: $2|x + 1| = 8$, torej $|x + 1| = 4$.« -/
theorem naloga1_korak1 (x : ℝ) : (2 * |x + 1| - 3 = 5 ↔ 2 * |x + 1| = 8) ∧ (2 * |x + 1| = 8 ↔ |x + 1| = 4) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Naloga 1, korak 2: |x + 1| = 4 pomeni razdaljo 4 od 0, torej x + 1 = 4 ali x + 1 = −4.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga1-korak2
besedilo: »Število $x + 1$ je od $0$ oddaljeno za $4$, zato je $x + 1 = 4$ ali $x + 1 = -4$.« -/
theorem naloga1_korak2 (x : ℝ) : (|x + 1| = 4 ↔ dist (x + 1) 0 = 4) ∧ (|x + 1| = 4 ↔ x + 1 = 4 ∨ x + 1 = -4) :=
  ⟨enacba_pomen _ _, abs_eq (by norm_num)⟩

/-- Naloga 1, korak 3: x + 1 = 4 ⇔ x = 3, x + 1 = −4 ⇔ x = −5; obe vrednosti dasta v prvotni enačbi 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga1-korak3
besedilo: »Iz prve enačbe dobimo $x = 3$, iz druge $x = -5$. Preizkus: $2|4| - 3 = 5$ in $2|{-4}| - 3 = 5$.« -/
theorem naloga1_korak3 : (∀ x : ℝ, (x + 1 = 4 ↔ x = 3) ∧ (x + 1 = -4 ↔ x = -5)) ∧
    ((3 : ℝ) + 1 = 4 ∧ 2 * |(4 : ℝ)| - 3 = 5) ∧ (-5 : ℝ) + 1 = -4 ∧ 2 * |(-4 : ℝ)| - 3 = 5 := by
  refine ⟨fun x => ⟨?_, ?_⟩, by norm_num, by norm_num, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Konstrukcija v ravnini: O = (0, 0), P = (a, 0), Q = (a, b): pri P je pravi kot, kateti merita a in b, hipotenuza
√(a² + b²); točka (r, 0) na premici je od O oddaljena r.
pomozno -/
theorem pravokotni_trikotnik (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    EuclideanGeometry.angle (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, 0] !₂[a, b] = π / 2 ∧
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, 0] = a ∧ dist (!₂[a, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, b] = b ∧
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, b] = √(a ^ 2 + b ^ 2) ∧
    ∀ r : ℝ, 0 ≤ r → dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[r, 0] = r := by
  have hr : ∀ r : ℝ, 0 ≤ r → dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[r, 0] = r := fun r h => by
    simp [EuclideanSpace.dist_eq, Real.sqrt_sq_eq_abs, abs_of_nonneg h]
  refine ⟨?_, hr a ha.le, ?_, ?_, hr⟩
  · unfold EuclideanGeometry.angle
    rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [PiLp.inner_apply, Fin.sum_univ_two]
  · simp [EuclideanSpace.dist_eq, Real.sqrt_sq_eq_abs, abs_of_pos hb]
  · simp [EuclideanSpace.dist_eq]

/-- Naloga 2 a), b): 10 = 3² + 1², hipotenuza s katetama 3 in 1 je √(3² + 1²) = √10; 3² = 9 < 10 < 16 = 4², zato
3 < √10 < 4.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga2-ab
besedilo: »Ker je $3^2 = 9 < 10 < 16 = 4^2$, velja $3 < \sqrt{10} < 4$.« -/
theorem naloga2_ab : (10 : ℝ) = 3 ^ 2 + 1 ^ 2 ∧ √((3 : ℝ) ^ 2 + 1 ^ 2) = √10 ∧ (3 : ℝ) ^ 2 = 9 ∧ (9 : ℝ) < 10 ∧
    (10 : ℝ) < 16 ∧ (16 : ℝ) = 4 ^ 2 ∧ 3 < √10 ∧ √10 < 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Naloga 2 a), korak 1: 10 = 3² + 1²; točke O = (0, 0), P = (3, 0), Q = (3, 1): |OP| = 3, OP ⟂ PQ, |PQ| = 1.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga2a-kateti
besedilo: »a) Velja $10 = 3^2 + 1^2$. Na številski premici narišemo daljico od $0$ do $3$, v točki $3$ postavimo pravokotnico in nanjo nanesemo daljico dolžine $1$.« -/
theorem naloga2a_kateti : (10 : ℝ) = 3 ^ 2 + 1 ^ 2 ∧
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[3, 0] = 3 ∧
    EuclideanGeometry.angle (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[3, 0] !₂[3, 1] = π / 2 ∧
    dist (!₂[3, 0] : EuclideanSpace ℝ (Fin 2)) !₂[3, 1] = 1 :=
  have h := pravokotni_trikotnik 3 1 (by norm_num) (by norm_num)
  ⟨by norm_num, h.2.1, h.1, h.2.2.1⟩

/-- Naloga 2 a), korak 2: hipotenuza OQ meri √(3² + 1²) = √10; krožnica s središčem O skozi Q seka pozitivni del premice v
točki (√10, 0) in v nobeni drugi.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga2a-hipotenuza
besedilo: »a) Hipotenuza pravokotnega trikotnika s katetama $3$ in $1$ meri po Pitagorovem izreku $\sqrt{3^2 + 1^2} = \sqrt{10}$. S šestilom s središčem v $0$ jo prenesemo na številsko premico in dobimo točko $\sqrt{10}$.« -/
theorem naloga2a_hipotenuza :
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[3, 1] = √(3 ^ 2 + 1 ^ 2) ∧ √((3 : ℝ) ^ 2 + 1 ^ 2) = √10 ∧
    ∀ r : ℝ, 0 ≤ r → (dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[r, 0] =
      dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[3, 1] ↔ r = √10) := by
  have h := pravokotni_trikotnik 3 1 (by norm_num) (by norm_num)
  have e : √((3 : ℝ) ^ 2 + 1 ^ 2) = √10 := naloga2_ab.2.1
  exact ⟨h.2.2.2.1, e, fun r hr => by rw [h.2.2.2.2 r hr, h.2.2.2.1, e]⟩

/-- Naloga 2 a), korak 2: predpostavka je izpolnjena pri r = 4. -/
example := naloga2a_hipotenuza.2.2 4 (by norm_num)

/-- Naloga 2 c), d): A = (−3, √10], B = [0, 6): A ∩ B = [0, √10], A ∪ B = (−3, 6), A ∖ B = (−3, 0), celi števili
v A ∖ B sta −2 in −1.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga2-cd
besedilo: »$A \cap B = [0, \sqrt{10}\,]$, $A \cup B = (-3, 6)$, v $A \setminus B$ sta celi števili $-2$ in $-1$« -/
theorem naloga2_cd :
    Set.Ioc (-3 : ℝ) √10 ∩ Set.Ico 0 6 = Set.Icc 0 √10 ∧ Set.Ioc (-3 : ℝ) √10 ∪ Set.Ico 0 6 = Set.Ioo (-3) 6 ∧
    Set.Ioc (-3 : ℝ) √10 \ Set.Ico 0 6 = Set.Ioo (-3) 0 ∧
    {n : ℤ | (n : ℝ) ∈ Set.Ioc (-3 : ℝ) √10 \ Set.Ico 0 6} = {-2, -1} := by
  have h3 := naloga2_ab.2.2.2.2.2.2.1
  have h4 := naloga2_ab.2.2.2.2.2.2.2
  have hd : Set.Ioc (-3 : ℝ) √10 \ Set.Ico 0 6 = Set.Ioo (-3) 0 := by
    ext x; simp only [Set.mem_sdiff, Set.mem_Ioc, Set.mem_Ico, Set.mem_Ioo, not_and_or, not_le, not_lt]
    constructor
    · rintro ⟨⟨h1, h2⟩, h | h⟩
      · exact ⟨h1, h⟩
      · exact absurd h (by linarith)
    · rintro ⟨h1, h2⟩; exact ⟨⟨h1, by linarith⟩, Or.inl h2⟩
  refine ⟨?_, ?_, hd, ?_⟩
  · ext x; simp only [Set.mem_inter_iff, Set.mem_Ioc, Set.mem_Ico, Set.mem_Icc]
    constructor
    · rintro ⟨⟨_, h2⟩, h3, _⟩; exact ⟨h3, h2⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, h1, by linarith⟩
  · ext x; simp only [Set.mem_union, Set.mem_Ioc, Set.mem_Ico, Set.mem_Ioo]
    constructor
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · exact ⟨h1, by linarith⟩
      · exact ⟨by linarith, h2⟩
    · rintro ⟨h1, h2⟩
      rcases lt_or_ge x 0 with h | h
      · exact Or.inl ⟨h1, by linarith⟩
      · exact Or.inr ⟨h, h2⟩
  · rw [hd]; ext n
    simp only [Set.mem_ofPred_eq, Set.mem_Ioo, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have a : -3 < n := by exact_mod_cast h1
      have b : n < 0 := by exact_mod_cast h2
      omega
    · rintro (rfl | rfl) <;> norm_num

/-- Naloga 2 c), presek: A = (−3, √10], B = [0, 6): večja leva meja 0 je v obeh, manjša desna √10 tudi; A ∩ B = [0, √10].
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga2c-presek
besedilo: »c) $A$ so števila z $-3 < x \le \sqrt{10}$, $B$ pa števila z $0 \le x < 6$. Za presek vzamemo večjo levo mejo $0$ (vključena, ker $0 \in A$ in $0 \in B$) in manjšo desno mejo $\sqrt{10}$ (vključena, ker $\sqrt{10} \in A$ in $\sqrt{10} \in B$): $A \cap B = [0, \sqrt{10}\,]$.« -/
theorem naloga2c_presek : Set.Ioc (-3 : ℝ) √10 = {x | -3 < x ∧ x ≤ √10} ∧ Set.Ico (0 : ℝ) 6 = {x | 0 ≤ x ∧ x < 6} ∧
    (max (-3 : ℝ) 0 = 0 ∧ (0 : ℝ) ∈ Set.Ioc (-3 : ℝ) √10 ∧ (0 : ℝ) ∈ Set.Ico (0 : ℝ) 6) ∧
    (min (√10) 6 = √10 ∧ √10 ∈ Set.Ioc (-3 : ℝ) √10 ∧ √10 ∈ Set.Ico (0 : ℝ) 6) ∧
    Set.Ioc (-3 : ℝ) √10 ∩ Set.Ico 0 6 = Set.Icc 0 √10 := by
  have h3 := naloga2_ab.2.2.2.2.2.2.1
  have h4 := naloga2_ab.2.2.2.2.2.2.2
  exact ⟨rfl, rfl, ⟨by norm_num, ⟨by norm_num, by linarith⟩, by norm_num⟩,
    ⟨min_eq_left (by linarith), ⟨by linarith, le_rfl⟩, by linarith, by linarith⟩, naloga2_cd.1⟩

/-- Naloga 2 c), unija: A in B se prekrivata, najmanjša meja je −3, največja 6; A ∪ B = (−3, 6).
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga2c-unija
besedilo: »c) Intervala se prekrivata, zato je unija en interval od najmanjše do največje meje: $A \cup B = (-3, 6)$.« -/
theorem naloga2c_unija : (Set.Ioc (-3 : ℝ) √10 ∩ Set.Ico 0 6).Nonempty ∧ min (-3 : ℝ) 0 = -3 ∧ max (√10) 6 = 6 ∧
    Set.Ioc (-3 : ℝ) √10 ∪ Set.Ico 0 6 = Set.Ioo (-3) 6 :=
  ⟨⟨0, naloga2c_presek.2.2.1.2⟩, by norm_num, max_eq_right (by linarith [naloga2_ab.2.2.2.2.2.2.2]), naloga2_cd.2.1⟩

/-- Naloga 2 d): A ∖ B so števila z −3 < x < 0, celi med njimi sta natanko −2 in −1.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga2d
besedilo: »d) $A \setminus B$ so števila iz $A$, ki niso v $B$, torej $-3 < x < 0$: $A \setminus B = (-3, 0)$. Cela števila v njem sta $-2$ in $-1$.« -/
theorem naloga2d : Set.Ioc (-3 : ℝ) √10 \ Set.Ico 0 6 = {x | -3 < x ∧ x < 0} ∧
    Set.Ioc (-3 : ℝ) √10 \ Set.Ico 0 6 = Set.Ioo (-3) 0 ∧ {n : ℤ | (n : ℝ) ∈ Set.Ioo (-3 : ℝ) 0} = {-2, -1} := by
  have h := naloga2_cd.2.2
  refine ⟨h.1, h.1, ?_⟩
  have h2 := h.2; rw [h.1] at h2; exact h2

/-- Naloga 3 a) in RACUN: števila, oddaljena od 2 največ za 3: |x − 2| ≤ 3 ⇔ x ∈ [2 − 3, 2 + 3] = [−1, 5].
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3a
besedilo: »pogoj je $|x - 2| \le 3$. Zato je $2 - 3 \le x \le 2 + 3$ in $A = [-1, 5]$.« -/
theorem naloga3a (x : ℝ) : (|x - 2| ≤ 3 ↔ x ∈ Set.Icc (2 - 3 : ℝ) (2 + 3)) ∧ Set.Icc (2 - 3 : ℝ) (2 + 3) = Set.Icc (-1) 5 :=
  ⟨(abs_intervali x 2 3).2.1, by norm_num⟩

/-- Naloga 3 b) in RACUN: |3 − 2x| > 5 ⇔ 3 − 2x < −5 ali 3 − 2x > 5 ⇔ x > 4 ali x < −1.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3b
besedilo: »zato je $3 - 2x < -5$ ali $3 - 2x > 5$. 3. b) Prvi primer: $-2x < -8$. Delimo z negativnim številom $-2$, zato se znak obrne: $x > 4$. 4. b) Drugi primer: $-2x > 2$, po deljenju z $-2$ dobimo $x < -1$. Torej $B = (-\infty, -1) \cup (4, \infty)$.« -/
theorem naloga3b (x : ℝ) : (5 < |3 - 2 * x| ↔ 3 - 2 * x < -5 ∨ 5 < 3 - 2 * x) ∧
    (3 - 2 * x < -5 ↔ 4 < x) ∧ (5 < 3 - 2 * x ↔ x < -1) ∧
    (5 < |3 - 2 * x| ↔ x ∈ Set.Iio (-1) ∪ Set.Ioi 4) := by
  have e1 : (5 < |3 - 2 * x| ↔ 3 - 2 * x < -5 ∨ 5 < 3 - 2 * x) := by
    rw [lt_abs]; constructor
    · rintro (h | h)
      · right; exact h
      · left; linarith
    · rintro (h | h)
      · right; linarith
      · left; exact h
  have e2 : (3 - 2 * x < -5 ↔ 4 < x) := ⟨fun h => by linarith, fun h => by linarith⟩
  have e3 : (5 < 3 - 2 * x ↔ x < -1) := ⟨fun h => by linarith, fun h => by linarith⟩
  refine ⟨e1, e2, e3, ?_⟩
  rw [e1, e2, e3, Set.mem_union, Set.mem_Iio, Set.mem_Ioi, or_comm]

/-- Naloga 3 b), korak 2: |3 − 2x| > 5 ⇔ 3 − 2x < −5 ali 3 − 2x > 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3b-razdelitev
besedilo: »b) Izraz $3 - 2x$ je od $0$ oddaljen za več kot $5$, zato je $3 - 2x < -5$ ali $3 - 2x > 5$.« -/
theorem naloga3b_razdelitev (x : ℝ) : (|3 - 2 * x| > 5 ↔ dist (3 - 2 * x) 0 > 5) ∧
    (|3 - 2 * x| > 5 ↔ 3 - 2 * x < -5 ∨ 3 - 2 * x > 5) := ⟨by rw [Real.dist_eq, sub_zero], (naloga3b x).1⟩

/-- Naloga 3 b), korak 3: 3 − 2x < −5 ⇔ −2x < −8 ⇔ x > 4 (deljenje z −2 obrne znak).
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3b-prvi
besedilo: »b) Prvi primer: $-2x < -8$. Delimo z negativnim številom $-2$, zato se znak obrne: $x > 4$.« -/
theorem naloga3b_prvi (x : ℝ) : (3 - 2 * x < -5 ↔ -2 * x < -8) ∧ (-2 * x < -8 ↔ x > 4) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Naloga 3 b), korak 4: 3 − 2x > 5 ⇔ −2x > 2 ⇔ x < −1; množica rešitev neenačbe je B = (−∞, −1) ∪ (4, ∞).
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3b-drugi
besedilo: »b) Drugi primer: $-2x > 2$, po deljenju z $-2$ dobimo $x < -1$. Torej $B = (-\infty, -1) \cup (4, \infty)$.« -/
theorem naloga3b_drugi : (∀ x : ℝ, (3 - 2 * x > 5 ↔ -2 * x > 2) ∧ (-2 * x > 2 ↔ x < -1)) ∧
    {x : ℝ | |3 - 2 * x| > 5} = Set.Iio (-1) ∪ Set.Ioi 4 := by
  refine ⟨fun x => ?_, Set.ext fun x => (naloga3b x).2.2.2⟩
  constructor <;> constructor <;> intro h <;> linarith

/-- Naloga 3 c), d) in RACUN: A = [−1, 5], B = (−∞, −1) ∪ (4, ∞): A ∩ B = (4, 5], A ∪ B = ℝ, A ∖ B = [−1, 4];
c = (−1 + 4)/2 = 3/2, r = (4 − (−1))/2 = 5/2; [−1, 4] je množica rešitev |x − 3/2| ≤ 5/2 in |2x − 3| ≤ 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3cd
besedilo: »$A \cap B = (4, 5]$, $A \cup B = \mathbb{R}$, $A \setminus B = [-1, 4]$, kar je množica rešitev neenačbe $\left|x - \dfrac{3}{2}\right| \le \dfrac{5}{2}$« -/
theorem naloga3cd :
    Set.Icc (-1 : ℝ) 5 ∩ (Set.Iio (-1) ∪ Set.Ioi 4) = Set.Ioc 4 5 ∧
    Set.Icc (-1 : ℝ) 5 ∪ (Set.Iio (-1) ∪ Set.Ioi 4) = Set.univ ∧
    Set.Icc (-1 : ℝ) 5 \ (Set.Iio (-1) ∪ Set.Ioi 4) = Set.Icc (-1) 4 ∧
    ((-1 : ℝ) + 4) / 2 = 3 / 2 ∧ ((4 : ℝ) - (-1)) / 2 = 5 / 2 ∧
    {x : ℝ | |x - 3 / 2| ≤ 5 / 2} = Set.Icc (-1) 4 ∧ {x : ℝ | |2 * x - 3| ≤ 5} = Set.Icc (-1) 4 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, ?_, ?_⟩
  · ext x; simp only [Set.mem_inter_iff, Set.mem_union, Set.mem_Icc, Set.mem_Iio, Set.mem_Ioi, Set.mem_Ioc]
    constructor
    · rintro ⟨⟨h1, h2⟩, h | h⟩
      · exact absurd h (by linarith)
      · exact ⟨h, h2⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, Or.inr h1⟩
  · ext x; simp only [Set.mem_union, Set.mem_Icc, Set.mem_Iio, Set.mem_Ioi, Set.mem_univ, iff_true]
    rcases lt_or_ge x (-1) with h | h
    · exact Or.inr (Or.inl h)
    · rcases le_or_gt x 5 with h' | h'
      · exact Or.inl ⟨h, h'⟩
      · exact Or.inr (Or.inr (by linarith))
  · ext x; simp only [Set.mem_sdiff, Set.mem_union, Set.mem_Icc, Set.mem_Iio, Set.mem_Ioi, not_or, not_lt]
    constructor
    · rintro ⟨⟨h1, _⟩, _, h4⟩; exact ⟨h1, h4⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨h1, by linarith⟩, h1, h2⟩
  · ext x; simp only [Set.mem_ofPred_eq, Set.mem_Icc, abs_le]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · ext x; simp only [Set.mem_ofPred_eq, Set.mem_Icc, abs_le]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Naloga 3 c), presek: v A = [−1, 5] ni števil, manjših od −1, zato je A ∩ B = (4, 5].
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3c-presek
besedilo: »c) V preseku so števila iz $[-1, 5]$, ki so manjša od $-1$ ali večja od $4$. Manjših od $-1$ v $A$ ni, zato je $A \cap B = (4, 5]$.« -/
theorem naloga3c_presek : Set.Icc (-1 : ℝ) 5 ∩ (Set.Iio (-1) ∪ Set.Ioi 4) = {x | x ∈ Set.Icc (-1 : ℝ) 5 ∧ (x < -1 ∨ 4 < x)} ∧
    (¬ ∃ x ∈ Set.Icc (-1 : ℝ) 5, x < -1) ∧ Set.Icc (-1 : ℝ) 5 ∩ (Set.Iio (-1) ∪ Set.Ioi 4) = Set.Ioc 4 5 :=
  ⟨rfl, fun ⟨_, h1, h2⟩ => not_lt.mpr h1.1 h2, naloga3cd.1⟩

/-- Naloga 3 c), unija: vsako število je levo od −1, desno od 4 ali med −1 in 5, zato je A ∪ B = ℝ.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3c-unija
besedilo: »c) Unija: $B$ pokrije vsa števila levo od $-1$ in desno od $4$, $A$ pa vse od $-1$ do $5$. Vrzeli ni, zato je $A \cup B = \mathbb{R} = (-\infty, \infty)$.« -/
theorem naloga3c_unija : (∀ x : ℝ, x < -1 ∨ 4 < x ∨ (-1 ≤ x ∧ x ≤ 5)) ∧
    Set.Icc (-1 : ℝ) 5 ∪ (Set.Iio (-1) ∪ Set.Ioi 4) = Set.univ := by
  refine ⟨fun x => ?_, naloga3cd.2.1⟩
  rcases lt_or_ge x (-1) with h | h
  · exact Or.inl h
  · rcases lt_or_ge 4 x with h' | h'
    · exact Or.inr (Or.inl h')
    · exact Or.inr (Or.inr ⟨h, by linarith⟩)

/-- Naloga 3 d), razlika: iz [−1, 5] odstranimo števila, večja od 4, ostane [−1, 4].
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3d-razlika
besedilo: »d) Iz $A = [-1, 5]$ odstranimo števila, večja od $4$: $A \setminus B = [-1, 4]$.« -/
theorem naloga3d_razlika : Set.Icc (-1 : ℝ) 5 \ Set.Ioi 4 = Set.Icc (-1) 4 ∧
    Set.Icc (-1 : ℝ) 5 \ (Set.Iio (-1) ∪ Set.Ioi 4) = Set.Icc (-1) 4 := by
  refine ⟨?_, naloga3cd.2.2.1⟩
  ext x; simp only [Set.mem_sdiff, Set.mem_Icc, Set.mem_Ioi, not_lt]
  exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, by linarith [h.2]⟩, h.2⟩⟩

/-- Naloga 3 d), neenačba: središče 3/2 in polmer 5/2 intervala [−1, 4]; A ∖ B je množica rešitev |x − 3/2| ≤ 5/2.
trditev: MAT-SS-1/realna-stevila-in-intervali#naloga3d-neenacba
besedilo: »d) Središče intervala je $c = \dfrac{-1 + 4}{2} = \dfrac{3}{2}$, polmer pa $r = \dfrac{4 - (-1)}{2} = \dfrac{5}{2}$. Krajišči sta vključeni, zato je $A \setminus B$ množica rešitev neenačbe $\left|x - \dfrac{3}{2}\right| \le \dfrac{5}{2}$.« -/
theorem naloga3d_neenacba : ((-1 : ℝ) + 4) / 2 = 3 / 2 ∧ ((4 : ℝ) - (-1)) / 2 = 5 / 2 ∧
    ((-1 : ℝ) ∈ Set.Icc (-1 : ℝ) 4 ∧ (4 : ℝ) ∈ Set.Icc (-1 : ℝ) 4) ∧
    Set.Icc (-1 : ℝ) 5 \ (Set.Iio (-1) ∪ Set.Ioi 4) = {x : ℝ | |x - 3 / 2| ≤ 5 / 2} :=
  ⟨by norm_num, by norm_num, by norm_num, naloga3cd.2.2.1.trans naloga3cd.2.2.2.2.2.1.symm⟩

/-- Ustno vprašanje 1: predpis, pomen kot razdalja od 0, razdalja med a in b, zmnožek in trikotniška neenakost.
trditev: MAT-SS-1/realna-stevila-in-intervali#ustno1
besedilo: »Absolutna vrednost je definirana z $|x| = x$ za $x \ge 0$ in $|x| = -x$ za $x < 0$. Na številski premici pomeni razdaljo točke $x$ od izhodišča $0$, zato je vedno nenegativna. Razdalja med točkama z abscisama $a$ in $b$ je $|a - b| = |b - a|$. Veljata še $|a \cdot b| = |a| \cdot |b|$ in trikotniška neenakost $|a + b| \le |a| + |b|$.« -/
theorem ustno1 : ((∀ x : ℝ, 0 ≤ x → |x| = x) ∧ ∀ x : ℝ, x < 0 → |x| = -x) ∧ (∀ x : ℝ, |x| = dist x 0 ∧ 0 ≤ |x|) ∧
    ∀ a b : ℝ, (dist a b = |a - b| ∧ |a - b| = |b - a|) ∧ |a * b| = |a| * |b| ∧ |a + b| ≤ |a| + |b| :=
  ⟨ponovitev_abs, fun x => ⟨(abs_razdalja.2 x).1, abs_nonneg x⟩, fun a b => ⟨razdalja a b, ponovitev_lastnosti a b⟩⟩

/-- Ustno vprašanje 1: predpostavki sta izpolnjeni pri 5 in −5. -/
example := ustno1.1.1 5 (by norm_num)
example := ustno1.1.2 (-5) (by norm_num)

/-- Ustno vprašanje 2: hipotenuza s katetama 1 in 1 meri √(1² + 1²) = √2.
trditev: MAT-SS-1/realna-stevila-in-intervali#ustno2
besedilo: »Njegova hipotenuza po Pitagorovem izreku meri $\sqrt{1^2 + 1^2} = \sqrt{2}$.« -/
theorem ustno2 : √((1 : ℝ) ^ 2 + 1 ^ 2) = √2 := by norm_num

/-- Ustno vprašanje 2: √2 je iracionalno; trikotnik s katetama 1 (O = (0, 0), P = (1, 0), Q = (1, 1)) ima hipotenuzo √2, ki jo
šestilo prenese v točko (√2, 0).
trditev: MAT-SS-1/realna-stevila-in-intervali#ustno2-konstrukcija
besedilo: »Za $\sqrt{2}$ narišemo pravokotni trikotnik s katetama dolžine $1$ tako, da ena kateta leži na premici od $0$ do $1$. Njegova hipotenuza po Pitagorovem izreku meri $\sqrt{1^2 + 1^2} = \sqrt{2}$« -/
theorem ustno2_konstrukcija : EuclideanGeometry.angle (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[1, 0] !₂[1, 1] = π / 2 ∧
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[1, 0] = 1 ∧ dist (!₂[1, 0] : EuclideanSpace ℝ (Fin 2)) !₂[1, 1] = 1 ∧
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[1, 1] = √(1 ^ 2 + 1 ^ 2) ∧ √((1 : ℝ) ^ 2 + 1 ^ 2) = √2 ∧
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[√2, 0] = √2 ∧ Irrational √2 :=
  have h := pravokotni_trikotnik 1 1 (by norm_num) (by norm_num)
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, ustno2, h.2.2.2.2 _ (Real.sqrt_nonneg 2), irrational_sqrt_two⟩

/-- Ustno vprašanje 3: |x − c| je razdalja; < r da (c − r, c + r), > r da (−∞, c − r) ∪ (c + r, ∞); pri ≤ in ≥ sta
krajišči vključeni.
trditev: MAT-SS-1/realna-stevila-in-intervali#ustno3
besedilo: »Izraz $|x - c|$ je razdalja števila $x$ od števila $c$ na številski premici. Neenačba $|x - c| < r$ pomeni, da je $x$ od $c$ oddaljen manj kot $r$, zato je $c - r < x < c + r$ in rešitev je interval $(c - r, c + r)$. Neenačba $|x - c| > r$ pomeni, da je $x$ od $c$ oddaljen več kot $r$, zato je rešitev unija $(-\infty, c - r) \cup (c + r, \infty)$. Pri znakih $\le$ in $\ge$ sta krajišči $c - r$ in $c + r$ vključeni v rešitev.« -/
theorem ustno3 (c r : ℝ) (hr : 0 < r) : (∀ x : ℝ, |x - c| = dist x c) ∧
    (∀ x : ℝ, |x - c| < r ↔ c - r < x ∧ x < c + r) ∧ {x : ℝ | |x - c| < r} = Set.Ioo (c - r) (c + r) ∧
    {x : ℝ | |x - c| > r} = Set.Iio (c - r) ∪ Set.Ioi (c + r) ∧
    (∀ x ∈ ({c - r, c + r} : Set ℝ), |x - c| ≤ r ∧ |x - c| ≥ r) := by
  refine ⟨fun x => (Real.dist_eq x c).symm, fun x => (abs_intervali x c r).1, Set.ext fun x => (abs_intervali x c r).1,
    Set.ext fun x => (abs_intervali x c r).2.2.1, fun x hx => ?_⟩
  have h := abs_manj_enako c r hr
  rcases hx with rfl | hx
  · exact ⟨h.2.1.le, h.2.1.ge⟩
  · rw [Set.mem_singleton_iff.mp hx]; exact ⟨h.2.2.le, h.2.2.ge⟩

/-- Ustno vprašanje 3: predpostavke so izpolnjene pri c = 1, r = 2, x = 1 + 2. -/
example := (ustno3 1 2 (by norm_num)).2.2.2.2 (1 + 2) (Or.inr rfl)

/-! ## Drugače -/

/-- Kot zgodba: razlika od 37 za več kot 0,5 pomeni |t − 37| > 0,5, torej t < 36,5 ali t > 37,5.
trditev: MAT-SS-1/realna-stevila-in-intervali#zgodba-pogoj
besedilo: »kliči, če je $|t - 37| > 0{,}5$« -/
theorem zgodba_pogoj (t : ℝ) : (|t - 37| > 0.5 ↔ dist t 37 > 0.5) ∧ (|t - 37| > 0.5 ↔ t < 36.5 ∨ t > 37.5) := by
  refine ⟨by rw [Real.dist_eq], ?_⟩
  rw [gt_iff_lt, lt_abs]
  constructor
  · rintro (h | h)
    · right; norm_num at h ⊢; linarith
    · left; norm_num at h ⊢; linarith
  · rintro (h | h)
    · right; norm_num at h ⊢; linarith
    · left; norm_num at h ⊢; linarith

/-- Kot zgodba: 38,2 je nad 37, 35,8 pod njim, odmika sta enaka 1,2 in večja od 0,5, zato velja pogoj za klic pri obeh.
trditev: MAT-SS-1/realna-stevila-in-intervali#zgodba-polnoc
besedilo: »Ob polnoči ima gospod Kovač $38{,}2\,°\text{C}$, gospa Novak pa $35{,}8\,°\text{C}$. Ena vrednost je nad $37$, druga pod njo, a Nina izračuna $|38{,}2 - 37| = 1{,}2$ in $|35{,}8 - 37| = 1{,}2$. Oba sta enako daleč od $37$, zato pokliče za oba. Smer ni pomembna, šteje le razdalja.« -/
theorem zgodba_polnoc : ((38.2 : ℝ) > 37 ∧ (35.8 : ℝ) < 37) ∧ |(38.2 : ℝ) - 37| = 1.2 ∧ |(35.8 : ℝ) - 37| = 1.2 ∧
    |(38.2 : ℝ) - 37| = |(35.8 : ℝ) - 37| ∧ |(38.2 : ℝ) - 37| > 0.5 ∧ |(35.8 : ℝ) - 37| > 0.5 := by norm_num

/-- Kot zgodba: |38,2 − 37| = 1,2 = |35,8 − 37| (> 0,5, kliče); |37,3 − 37| = 0,3 ≤ 0,5 (ne kliče); mirne vrednosti
|t − 37| ≤ 0,5 so [36,5; 37,5], klicati mora pri t ∈ (−∞; 36,5) ∪ (37,5; ∞).
trditev: MAT-SS-1/realna-stevila-in-intervali#kot-zgodba
besedilo: »Mirne vrednosti so $|t - 37| \le 0{,}5$, torej interval $[36{,}5;\,37{,}5]$ s polnima krožcema. Klicati mora, ko je temperatura v enem od dveh kosov zunaj njega: $(-\infty;\,36{,}5) \cup (37{,}5;\,\infty)$.« -/
theorem kot_zgodba (t : ℝ) :
    |(38.2 : ℝ) - 37| = 1.2 ∧ |(35.8 : ℝ) - 37| = 1.2 ∧ (0.5 : ℝ) < 1.2 ∧ |(37.3 : ℝ) - 37| = 0.3 ∧
    (0.3 : ℝ) ≤ 0.5 ∧ (|t - 37| ≤ 0.5 ↔ t ∈ Set.Icc (36.5 : ℝ) 37.5) ∧
    (0.5 < |t - 37| ↔ t ∈ Set.Iio (36.5 : ℝ) ∪ Set.Ioi 37.5) := by
  have h := abs_intervali t 37 0.5
  rw [show (37 : ℝ) - 0.5 = 36.5 by norm_num, show (37 : ℝ) + 0.5 = 37.5 by norm_num] at h
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, h.2.1, h.2.2.1⟩

/-- Korak za korakom: |2x − 1| < 5 ⇔ −5 < 2x − 1 < 5 ⇔ −4 < 2x < 6 ⇔ −2 < x < 3; preverbe pri 0, 3, −2, 4.
trditev: MAT-SS-1/realna-stevila-in-intervali#korak-za-korakom
besedilo: »| 1 | Pogoj »manj kot« pomeni, da je izraz $2x - 1$ med $-5$ in $5$. | $-5 < 2x - 1 < 5$ | | 2 | Vsem trem delom prištejemo $1$. | $-4 < 2x < 6$ | | 3 | Vse tri dele delimo z $2$ (pozitivno število, znaka se ne obrneta). | $-2 < x < 3$ | | 4 | Zapišemo interval. | $x \in (-2, 3)$ | | 5 | Preverba v sredini: $x = 0$ da $\lvert{-1}\rvert = 1 < 5$. | velja | | 6 | Preverba na krajiščih: $x = 3$ da $\lvert 5 \rvert = 5$, $x = -2$ da $\lvert{-5}\rvert = 5$. | ne velja, krajišči izključeni | | 7 | Preverba zunaj: $x = 4$ da $\lvert 7 \rvert = 7$. | ne velja |« -/
theorem korak_za_korakom (x : ℝ) :
    (|2 * x - 1| < 5 ↔ -5 < 2 * x - 1 ∧ 2 * x - 1 < 5) ∧ (-5 < 2 * x - 1 ∧ 2 * x - 1 < 5 ↔ -4 < 2 * x ∧ 2 * x < 6) ∧
    (-4 < 2 * x ∧ 2 * x < 6 ↔ -2 < x ∧ x < 3) ∧ (-2 < x ∧ x < 3 ↔ x ∈ Set.Ioo (-2 : ℝ) 3) ∧
    |2 * (0 : ℝ) - 1| = 1 ∧ (1 : ℝ) < 5 ∧ |2 * (3 : ℝ) - 1| = 5 ∧ |2 * (-2 : ℝ) - 1| = 5 ∧
    |2 * (4 : ℝ) - 1| = 7 ∧ ¬ ((7 : ℝ) < 5) := by
  refine ⟨abs_lt, ⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩,
    ⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩, Iff.rfl,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Korak za korakom 1: |2x − 1| < 5 ⇔ −5 < 2x − 1 < 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#korak1
besedilo: »Pogoj »manj kot« pomeni, da je izraz $2x - 1$ med $-5$ in $5$. | $-5 < 2x - 1 < 5$« -/
theorem korak1 (x : ℝ) : |2 * x - 1| < 5 ↔ -5 < 2 * x - 1 ∧ 2 * x - 1 < 5 := abs_lt

/-- Korak za korakom 2: prištejemo 1, dobimo −4 < 2x < 6.
trditev: MAT-SS-1/realna-stevila-in-intervali#korak2
besedilo: »Vsem trem delom prištejemo $1$. | $-4 < 2x < 6$« -/
theorem korak2 (x : ℝ) : (-5 < 2 * x - 1 ∧ 2 * x - 1 < 5) ↔ (-4 < 2 * x ∧ 2 * x < 6) := (korak_za_korakom x).2.1

/-- Korak za korakom 3: delimo z 2 > 0, dobimo −2 < x < 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#korak3
besedilo: »Vse tri dele delimo z $2$ (pozitivno število, znaka se ne obrneta). | $-2 < x < 3$« -/
theorem korak3 (x : ℝ) : (-4 < 2 * x ∧ 2 * x < 6) ↔ (-2 < x ∧ x < 3) := (korak_za_korakom x).2.2.1

/-- Korak za korakom 5: x = 0 da |−1| = 1 < 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#korak5
besedilo: »Preverba v sredini: $x = 0$ da $\lvert{-1}\rvert = 1 < 5$. | velja« -/
theorem korak5 : |2 * (0 : ℝ) - 1| = |(-1 : ℝ)| ∧ |(-1 : ℝ)| = 1 ∧ |2 * (0 : ℝ) - 1| < 5 := by norm_num

/-- Korak za korakom 6: krajišči 3 in −2 dasta 5, kar ni manj kot 5, zato nista rešitvi.
trditev: MAT-SS-1/realna-stevila-in-intervali#korak6
besedilo: »Preverba na krajiščih: $x = 3$ da $\lvert 5 \rvert = 5$, $x = -2$ da $\lvert{-5}\rvert = 5$. | ne velja, krajišči izključeni« -/
theorem korak6 : (|2 * (3 : ℝ) - 1| = |(5 : ℝ)| ∧ |(5 : ℝ)| = 5) ∧ (|2 * (-2 : ℝ) - 1| = |(-5 : ℝ)| ∧ |(-5 : ℝ)| = 5) ∧
    ¬ |2 * (3 : ℝ) - 1| < 5 ∧ ¬ |2 * (-2 : ℝ) - 1| < 5 := by norm_num

/-- Korak za korakom 7: x = 4 da |7| = 7, kar ni manj kot 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#korak7
besedilo: »Preverba zunaj: $x = 4$ da $\lvert 7 \rvert = 7$. | ne velja« -/
theorem korak7 : |2 * (4 : ℝ) - 1| = |(7 : ℝ)| ∧ |(7 : ℝ)| = 7 ∧ ¬ |2 * (4 : ℝ) - 1| < 5 := by norm_num

/-- Korak za korakom: |x + 1| ≥ 2 ⇔ x ≤ −3 ali x ≥ 1; preverbe pri −3, 1 (|±2| = 2 ≥ 2) in 0 (|1| = 1 < 2).
trditev: MAT-SS-1/realna-stevila-in-intervali#korak-ge
besedilo: »Prvi primer da $x \le -3$, drugi $x \ge 1$. Rešitev: $(-\infty, -3] \cup [1, \infty)$. Preverba: $x = -3$ da $|{-2}| = 2 \ge 2$, $x = 1$ da $|2| = 2 \ge 2$, $x = 0$ da $|1| = 1 < 2$« -/
theorem korak_ge (x : ℝ) : (2 ≤ |x + 1| ↔ x ∈ Set.Iic (-3 : ℝ) ∪ Set.Ici 1) ∧ |(-3 : ℝ) + 1| = 2 ∧
    |(1 : ℝ) + 1| = 2 ∧ |(0 : ℝ) + 1| = 1 ∧ (1 : ℝ) < 2 := by
  have h := (abs_intervali x (-1) 2).2.2.2
  norm_num at h
  refine ⟨by rw [h]; simp only [Set.mem_union, Set.mem_Iic, Set.mem_Ici], by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-! ## Preveri se -/

/-- Preveri se 1: [3,5; 5,1] vsebuje obe krajišči in vse vmes (npr. 4,27); (3,5; 5,1) krajišč ne vsebuje.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz1
besedilo: »Oglata oklepaja povesta, da sta tudi $3{,}5$ in $5{,}1$ normalni vrednosti.« -/
theorem kviz1 : (3.5 : ℝ) ∈ Set.Icc (3.5 : ℝ) 5.1 ∧ (5.1 : ℝ) ∈ Set.Icc (3.5 : ℝ) 5.1 ∧
    (4.27 : ℝ) ∈ Set.Icc (3.5 : ℝ) 5.1 ∧ (3.5 : ℝ) ∉ Set.Ioo (3.5 : ℝ) 5.1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun h => lt_irrefl _ h.1⟩

/-- Preveri se 2: p = |−7| = 7, q = |3 − 5| = 2, u = −|4| = −4, v = |0| = 0, zato u < v < q < p.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz2
besedilo: »Vrednosti so $p = 7$, $q = 2$, $u = -4$ in $v = 0$.« -/
theorem kviz2 : |(-7 : ℝ)| = 7 ∧ |(3 : ℝ) - 5| = 2 ∧ -|(4 : ℝ)| = -4 ∧ |(0 : ℝ)| = 0 ∧
    -|(4 : ℝ)| < |(0 : ℝ)| ∧ |(0 : ℝ)| < |(3 : ℝ) - 5| ∧ |(3 : ℝ) - 5| < |(-7 : ℝ)| := by norm_num

/-- Preveri se 2, napačna pot: u = −|4| je −4, ne 4.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz2-minus
besedilo: »Minus stoji zunaj absolutne vrednosti, zato je $u = -|4| = -4$« -/
theorem kviz2_minus : -|(4 : ℝ)| = -4 ∧ -|(4 : ℝ)| ≠ 4 := by norm_num

/-- Preveri se 2, napačna pot: |3 − 5| ni 3 + 5 = 8; 3 − 5 = −2 in |−2| = 2.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz2-vsota
besedilo: »Najprej izračunaj $3 - 5 = -2$« -/
theorem kviz2_vsota : (3 : ℝ) - 5 = -2 ∧ |(-2 : ℝ)| = 2 ∧ |(3 : ℝ) - 5| ≠ 3 + 5 := by norm_num

/-- Preveri se 3: |x − 1| < 2 ⇔ x ∈ (−1, 3), |x − 1| ≥ 2 ⇔ x ∈ (−∞, −1] ∪ [3, ∞).
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz3
besedilo: »Nova rešitev so vsa števila, ki jih stara ni vsebovala: dva kosa zunaj, s krajiščema, ker sta oddaljeni natanko $2$.« -/
theorem kviz3 (x : ℝ) : (|x - 1| < 2 ↔ x ∈ Set.Ioo (-1 : ℝ) 3) ∧ (2 ≤ |x - 1| ↔ x ∈ Set.Iic (-1 : ℝ) ∪ Set.Ici 3) := by
  have h := abs_intervali x 1 2
  norm_num at h
  exact ⟨h.1, h.2.2.2⟩

/-- Preveri se 3, napačna pot [−1, 3]: znak ≥ da števila, ki so vsaj 2 stran od 1, to je zunaj (−1, 3); npr. 1 je v
[−1, 3], a ni rešitev.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz3-zunaj
besedilo: »Znak $\ge$ pomeni »vsaj $2$ stran od $1$«, to pa je zunaj, ne med.« -/
theorem kviz3_zunaj : (∀ x : ℝ, |x - 1| ≥ 2 ↔ dist x 1 ≥ 2) ∧ (∀ x : ℝ, |x - 1| ≥ 2 ↔ x ∉ Set.Ioo (-1 : ℝ) 3) ∧
    (1 : ℝ) ∈ Set.Icc (-1 : ℝ) 3 ∧ ¬ |(1 : ℝ) - 1| ≥ 2 := by
  refine ⟨fun x => by rw [Real.dist_eq], fun x => ?_, by norm_num, by norm_num⟩
  rw [← (kviz3 x).1, not_lt]

/-- Preveri se 3, napačna pot z odprtima kosoma: krajišči −1 in 3 sta od 1 oddaljeni natanko 2, zato sta rešitvi.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz3-krajisci
besedilo: »krajišči $-1$ in $3$ sta oddaljeni natanko $2$, zato ju znak $\ge$ vključi« -/
theorem kviz3_krajisci : (|(-1 : ℝ) - 1| = 2 ∧ |(3 : ℝ) - 1| = 2) ∧ |(-1 : ℝ) - 1| ≥ 2 ∧ |(3 : ℝ) - 1| ≥ 2 ∧
    (-1 : ℝ) ∉ Set.Iio (-1 : ℝ) ∪ Set.Ioi 3 ∧ (3 : ℝ) ∉ Set.Iio (-1 : ℝ) ∪ Set.Ioi 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_⟩ <;>
    simp only [Set.mem_union, Set.mem_Iio, Set.mem_Ioi] <;> norm_num

/-- Preveri se 4: |3 − 8| − |−2| = 5 − 2 = 3.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz4
besedilo: »Najprej $3 - 8 = -5$, torej $|{-5}| = 5$. Nato $|{-2}| = 2$. Rezultat je $5 - 2 = 3$.« -/
theorem kviz4 : |(3 : ℝ) - 8| - |(-2 : ℝ)| = 5 - 2 ∧ (5 : ℝ) - 2 = 3 := by norm_num

/-- Preveri se 4, napačna pot −7 = −5 − 2: prva absolutna vrednost je |3 − 8| = |−5| = 5, zato −7 ni pravilno.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz4-minus7
besedilo: »Prvo absolutno vrednost si izpustil: $-5 - 2$. Najprej $|3 - 8| = |-5| = 5$« -/
theorem kviz4_minus7 : ((3 : ℝ) - 8) - |(-2 : ℝ)| = -5 - 2 ∧ (-5 : ℝ) - 2 = -7 ∧ |(3 : ℝ) - 8| = |(-5 : ℝ)| ∧
    |(-5 : ℝ)| = 5 ∧ |(3 : ℝ) - 8| - |(-2 : ℝ)| ≠ -7 := by norm_num

/-- Preveri se 5: |m − 250| ≤ 15 ⇔ m ∈ [235, 265]; 234 ne ustreza (16 > 15), 265, 236, 250 ustrezajo.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz5
besedilo: »Dovoljene mase so $[235, 265]\,\text{mg}$. Pri $234\,\text{mg}$ je odmik $|234 - 250| = 16 > 15$, zato tableta ne ustreza.« -/
theorem kviz5 (m : ℝ) : (|m - 250| ≤ 15 ↔ m ∈ Set.Icc (235 : ℝ) 265) ∧ |(234 : ℝ) - 250| = 16 ∧
    ¬ (|(234 : ℝ) - 250| ≤ 15) ∧ |(265 : ℝ) - 250| ≤ 15 ∧ |(236 : ℝ) - 250| ≤ 15 ∧ |(250 : ℝ) - 250| ≤ 15 := by
  have h := (abs_intervali m 250 15).2.1
  norm_num at h
  refine ⟨h, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 5, 265 mg: odmik je natanko 15, kar ≤ dovoli.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz5-265
besedilo: »Odmik je $|265 - 250| = 15$, kar je dovoljeno, saj znak $\le$ krajišče vključi« -/
theorem kviz5_265 : |(265 : ℝ) - 250| = 15 ∧ |(265 : ℝ) - 250| ≤ 15 := by norm_num

/-- Preveri se 5, 236 mg: razlika je −14, razdalja 14 ≤ 15.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz5-236
besedilo: »Razlika $236 - 250 = -14$ je negativna, a šteje razdalja: $|-14| = 14 \le 15$« -/
theorem kviz5_236 : (236 : ℝ) - 250 = -14 ∧ (-14 : ℝ) < 0 ∧ |(-14 : ℝ)| = 14 ∧ (14 : ℝ) ≤ 15 := by norm_num

/-- Preveri se 6 in RACUN: |2x − 5| = 9 ⇔ x = 7 ali x = −2; vsota 7 + (−2) = 5.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz6
besedilo: »$2x - 5 = 9$ da $x = 7$, $2x - 5 = -9$ pa $x = -2$. Vsota je $7 + (-2) = 5$.« -/
theorem kviz6 (x : ℝ) : (|2 * x - 5| = 9 ↔ x = 7 ∨ x = -2) ∧ (7 : ℝ) + (-2) = 5 := by
  refine ⟨?_, by norm_num⟩
  rw [abs_eq (by norm_num : (0 : ℝ) ≤ 9)]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; rw [h]; norm_num
    · right; rw [h]; norm_num

/-- Preveri se 6, napačna pot 7: 7 reši le 2x − 5 = 9, druga rešitev −2 je iz 2x − 5 = −9; vsota obeh ni 7.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz6-samo7
besedilo: »To je le rešitev enačbe $2x - 5 = 9$. Druga je iz $2x - 5 = -9$, to je $x = -2$.« -/
theorem kviz6_samo7 (x : ℝ) : (2 * x - 5 = 9 ↔ x = 7) ∧ (2 * x - 5 = -9 ↔ x = -2) ∧ (7 : ℝ) + (-2) ≠ 7 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    by norm_num⟩

/-- Preveri se 6, napačna pot −2: −2 reši le 2x − 5 = −9, druga rešitev 7 je iz 2x − 5 = 9; vsota obeh ni −2.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz6-samo-minus2
besedilo: »To je le rešitev enačbe $2x - 5 = -9$. Druga je iz $2x - 5 = 9$, to je $x = 7$.« -/
theorem kviz6_samo_minus2 (x : ℝ) : (2 * x - 5 = -9 ↔ x = -2) ∧ (2 * x - 5 = 9 ↔ x = 7) ∧ (7 : ℝ) + (-2) ≠ -2 :=
  ⟨(kviz6_samo7 x).2.1, (kviz6_samo7 x).1, by norm_num⟩

/-- Preveri se 7: za x > 2 je |2 − x| = x − 2 in |2 − x| + x = 2x − 2.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz7
besedilo: »Za $x > 2$ je $2 - x < 0$, zato je $|2 - x| = x - 2$ in $|2 - x| + x = x - 2 + x = 2x - 2$.« -/
theorem kviz7 (x : ℝ) (hx : 2 < x) : |2 - x| = x - 2 ∧ |2 - x| + x = 2 * x - 2 := by
  rw [abs_of_neg (by linarith)]; constructor <;> ring

/-- Predpostavke `kviz7` se dajo izpolniti hkrati. -/
example := kviz7 3 (by norm_num)

/-- Preveri se 7, napačna pot 2: za x > 2 je 2 − x < 0 in |2 − x| = −(2 − x) = x − 2; izraz zato ni 2.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz7-izpuscena
besedilo: »Za $x > 2$ je $2 - x < 0$, zato je $|2 - x| = -(2 - x) = x - 2$« -/
theorem kviz7_izpuscena (x : ℝ) (hx : 2 < x) : 2 - x < 0 ∧ |2 - x| = -(2 - x) ∧ -(2 - x) = x - 2 ∧ |2 - x| + x ≠ 2 := by
  have h : 2 - x < 0 := by linarith
  refine ⟨h, abs_of_neg h, by ring, fun h' => ?_⟩
  rw [abs_of_neg h] at h'; linarith

/-- Predpostavke `kviz7_izpuscena` se dajo izpolniti hkrati. -/
example := kviz7_izpuscena 3 (by norm_num)

/-- Preveri se 7, napačna pot 2x + 2: −(2 − x) = −2 + x za vsak x, nikoli 2 + x.
trditev: MAT-SS-1/realna-stevila-in-intervali#kviz7-oklepaj
besedilo: »Minus pred oklepajem spremeni predznak obema členoma: $-(2 - x) = -2 + x$, ne $2 + x$.« -/
theorem kviz7_oklepaj (x : ℝ) : -(2 - x) = -2 + x ∧ -(2 - x) ≠ 2 + x := ⟨by ring, fun h => by linarith⟩

/-- RACUN: vrstice »vrednost« (»resi« in »neenacba« so v `enacba_2x1`, `primer4b`, `kviz6`, `naloga1`,
`naloga3a`, `naloga3b`, `naloga3cd`).
pomozno – računi iz bloka RACUN, ki ga učenec ne vidi -/
theorem racun : |(2 : ℝ) - 5| + 5 = 8 ∧ |(0 : ℝ) + 1| + |(0 : ℝ) - 3| = 4 ∧ |(5 : ℝ) + 1| + |(5 : ℝ) - 3| = 8 ∧
    (2 : ℝ) * 5 - 2 = 8 ∧ 2 * |(4 : ℝ)| - 3 = 5 ∧ 2 * |(-4 : ℝ)| - 3 = 5 ∧ (3 : ℝ) ^ 2 + 1 ^ 2 = 10 ∧
    ((-1 : ℝ) + 4) / 2 = 3 / 2 ∧ ((4 : ℝ) - (-1)) / 2 = 5 / 2 := by norm_num

end Evklid.Lekcije.MAT_SS_1.RealnaStevilaInIntervali
