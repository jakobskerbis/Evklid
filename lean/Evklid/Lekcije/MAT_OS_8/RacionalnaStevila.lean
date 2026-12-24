/-
vir: content/lessons/MAT-OS-8/racionalna-stevila.md
sha256: ceb6e93346c25852f4843c87e2ac5de20dffd10d0e98e80f75c01e321ddcd3c1
Model: računi so v ℚ (decimalna števila so točni ulomki, npr. (2.8 : ℚ) = 28/10); »x je racionalno« za realno
število x pomeni x ∈ Set.range (Rat.cast : ℚ → ℝ). Periodično število 0,333… je vrsta ∑ 3/10ⁿ⁺¹ v ℝ (in
0,666… vrsta ∑ 6/10ⁿ⁺¹). Pravilo a/c + b/c = (a + b)/c velja v Leanu brez pogoja (tudi pri c = 0, ker je
x/0 = 0); lekcija tu pogoja ne navaja. Pravila z deljenjem imajo pogoje lekcije (b, c, d ≠ 0); pri `deljenje`
jih Lean za dokaz ne potrebuje (enakost zaradi x/0 = 0 velja tudi brez njih), navedeni so le zaradi lekcije.
Splošen decimalni zapis je z + ∑ cₙ/10ⁿ⁺¹ (`ostanek`) s števkami cₙ ∈ {0, …, 9} ali nasprotna vrednost
takega števila (negativna decimalna števila); periodičen je, če je od nekega mesta
naprej cₙ₊ₗ = cₙ. Povprečje seznama je vsota : število členov (`povprecje`). Enota kvadratka na premici je 1/4.
Ni v Leanu: zgodba o vremenski postaji in pomen temperatur/gladin kot podatki (dokazani so računi in
primerjave); risbe številskih premic in simulacija (dokazane so lege kot neenakosti, razdalje in razpolovišča);
»premik po premici« in »zrcaljenje čez 0« kot geometrijska slika (dokazani so računi −1,5 + 2 = 0,5 in
(−2)·0,5 = −1 ter |−1| = 2·|0,5|); vrstni red računskih operacij kot pravilo zapisa (Lean ga ima vgrajenega;
dokazani sta obe branji 2 − 3·(−4) = 14 in (2 − 3)·(−4) = 4); »seštevamo le enako velike dele« (razlaga); »najnižja je bila gladina ...« kot besedilo (dokazan je vrstni red); nasvet »pred
primerjanjem števila zapišemo v isti obliki« (Razlaga 2, Povzetek 2; dokazane so pretvorbe, npr. −3/4 = −0,75).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.RacionalnaStevila

/-! ## 1. Nova množica -/

/-- Razlaga 1 in Povzetek 1: realno število je racionalno natanko tedaj, ko ga lahko zapišemo kot a/b s celima
a, b in b ≠ 0.
trditev: MAT-OS-8/racionalna-stevila#racionalno-iff
besedilo: »**Racionalno število** je vsako število, ki ga lahko zapišemo kot ulomek $\frac{a}{b}$, kjer sta $a$ in $b$ celi števili in $b \neq 0$.« -/
theorem racionalno_iff (x : ℝ) : x ∈ Set.range ((↑) : ℚ → ℝ) ↔ ∃ a b : ℤ, b ≠ 0 ∧ x = a / b := by
  constructor
  · rintro ⟨q, rfl⟩
    refine ⟨q.num, q.den, by exact_mod_cast q.den_nz, ?_⟩
    push_cast
    exact Rat.cast_def q
  · rintro ⟨a, b, -, rfl⟩
    exact ⟨a / b, by push_cast; rfl⟩

/-- Razlaga 1 in Preveri se 1: vsako celo število n je racionalno (kot realno število je v Set.range Rat.cast),
ker je n = n/1 (npr. 5 = 5/1, −3 = −3/1, −7 = −7/1).
trditev: MAT-OS-8/racionalna-stevila#celo-je-racionalno
besedilo: »Vsako celo število $n$ lahko zapišemo kot $\frac{n}{1}$, zato je racionalno.« -/
theorem celo_je_racionalno (n : ℤ) :
    (n : ℝ) ∈ Set.range ((↑) : ℚ → ℝ) ∧ ∃ a b : ℤ, b ≠ 0 ∧ (n : ℚ) = a / b :=
  ⟨⟨n, by push_cast; rfl⟩, n, 1, one_ne_zero, by simp⟩

/-- Razlaga 1: 5 = 5/1, −3 = −3/1, −7 = −7/1, −0,4 = −2/5, −3/4 = (−3)/4.
trditev: MAT-OS-8/racionalna-stevila#zapisi
besedilo: »$5 = \frac{5}{1}$, $-3 = \frac{-3}{1}$« -/
theorem zapisi : (5 : ℚ) = 5 / 1 ∧ (-3 : ℚ) = -3 / 1 ∧ (-7 : ℚ) = -7 / 1 ∧ (-0.4 : ℚ) = -(2 / 5) ∧
    -((3 : ℚ) / 4) = (-3) / 4 := by
  norm_num

/-- Pomožno: 0,ccc… = ∑ c/10ⁿ⁺¹ = c/9.
pomozno – pomožna vrsta 0,ccc… = c/9, iz katere sledita tretjina in dve_tretjini -/
theorem periodicno (c : ℝ) : ∑' n : ℕ, c / 10 ^ (n + 1) = c / 9 := by
  have h : ∀ n : ℕ, c / 10 ^ (n + 1) = c / 10 * (1 / 10) ^ n := by
    intro n; rw [pow_succ, one_div_pow]; field_simp
  simp_rw [h]
  rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
  norm_num
  ring

/-- Razlaga 1 in Preveri se 1: periodično število 0,333… je enako 1/3.
trditev: MAT-OS-8/racionalna-stevila#tretjina
besedilo: »$\frac{1}{3} = 0{,}333\ldots$« -/
theorem tretjina : ∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1) = 1 / 3 := by
  rw [periodicno]; norm_num

/-- Razlaga 1 in Preveri se 1: periodično število 0,333… = 1/3 je racionalno.
trditev: MAT-OS-8/racionalna-stevila#tretjina-racionalna
besedilo: »Periodično decimalno število je racionalno: $0{,}333\ldots = \frac{1}{3}$.« -/
theorem tretjina_racionalna : (∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1)) ∈ Set.range ((↑) : ℚ → ℝ) :=
  ⟨1 / 3, by rw [tretjina]; push_cast; rfl⟩

/-- Bolj natančno, »Periodično število kot ulomek«: premik vrste — 10·0,333… = 3,333… = 3 + 0,333…
(prvi člen 10·3/10 = 3, ostali členi so spet vrsta 0,333…).
trditev: MAT-OS-8/racionalna-stevila#tretjina-premik
besedilo: »Naj bo $x = 0{,}333\ldots$ Potem je $10x = 3{,}333\ldots$« -/
theorem tretjina_premik :
    10 * ∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1) = 3 + ∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1) := by
  have hg : (fun n : ℕ => 10 * ((3 : ℝ) / 10 ^ (n + 1))) = fun n => 3 * (1 / 10) ^ n := by
    funext n; rw [pow_succ, one_div_pow]; field_simp
  have hs : Summable (fun n : ℕ => 10 * ((3 : ℝ) / 10 ^ (n + 1))) := by
    rw [hg]; exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left 3
  rw [← tsum_mul_left, hs.tsum_eq_zero_add]
  congr 1
  · norm_num
  · congr 1; funext n; rw [pow_succ]; field_simp

/-- Bolj natančno, »Periodično število kot ulomek«: za x = 0,333… je 10x = 3 + x (premik vrste, to je 3,333…),
zato 9x = 3 in x = 1/3 (brez uporabe že znane vrednosti vrste).
trditev: MAT-OS-8/racionalna-stevila#tretjina-korak
besedilo: »Če odštejemo, dobimo $9x = 3$, torej $x = \frac{1}{3}$.« -/
theorem tretjina_korak (x : ℝ) (hx : x = ∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1)) :
    10 * x = 3 + x ∧ 9 * x = 3 ∧ x = 1 / 3 := by
  have h : 10 * x = 3 + x := by rw [hx]; exact tretjina_premik
  refine ⟨h, by linarith, by linarith⟩

/-- Predpostavka `tretjina_korak` se da izpolniti (x = 0,333…). -/
example := tretjina_korak (∑' n : ℕ, (3 : ℝ) / 10 ^ (n + 1)) rfl

/-- Vrednost 0,c₀c₁c₂… decimalnega zapisa s števkami c m, c (m + 1), … za vejico: ∑ c (m + n) / 10ⁿ⁺¹. -/
noncomputable def ostanek (c : ℕ → Fin 10) (m : ℕ) : ℝ := ∑' n : ℕ, ((c (m + n)).val : ℝ) / 10 ^ (n + 1)

/-- Ostanek zapisa leži med 0 in 1, množenje z 10 pa izlušči prvo števko.
pomozno -/
theorem ostanek_dejstva (c : ℕ → Fin 10) (m : ℕ) : 0 ≤ ostanek c m ∧ ostanek c m ≤ 1 ∧
    10 * ostanek c m = (c m).val + ostanek c (m + 1) := by
  have h9 : ∀ n : ℕ, (9 : ℝ) / 10 ^ (n + 1) = 9 / 10 * (1 / 10) ^ n := fun n => by
    rw [pow_succ, one_div_pow]; field_simp
  have s9 : Summable fun n : ℕ => (9 : ℝ) / 10 ^ (n + 1) := by
    simp_rw [h9]; exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have t9 : ∑' n : ℕ, (9 : ℝ) / 10 ^ (n + 1) = 1 := by
    simp_rw [h9]; rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  have h0 : ∀ n : ℕ, 0 ≤ ((c (m + n)).val : ℝ) / 10 ^ (n + 1) := fun n => by positivity
  have hle : ∀ n : ℕ, ((c (m + n)).val : ℝ) / 10 ^ (n + 1) ≤ 9 / 10 ^ (n + 1) := fun n => by
    gcongr; exact_mod_cast Nat.le_of_lt_succ (c (m + n)).isLt
  have s := Summable.of_nonneg_of_le h0 hle s9
  refine ⟨tsum_nonneg h0, t9 ▸ s.tsum_le_tsum hle s9, ?_⟩
  rw [ostanek, s.tsum_eq_zero_add, mul_add, ostanek, ← tsum_mul_left]
  congr 1
  · simp; ring
  · refine tsum_congr fun n => ?_
    rw [show m + (n + 1) = m + 1 + n by ring, pow_succ]; field_simp

/-- Premik vejice za k mest: 10ᵏ · 0,cₘcₘ₊₁… = celo število + ostanek po k mestih.
pomozno -/
theorem ostanek_premik (c : ℕ → Fin 10) (m k : ℕ) : ∃ A : ℤ, 10 ^ k * ostanek c m = A + ostanek c (m + k) := by
  induction k with
  | zero => exact ⟨0, by simp⟩
  | succ k ih =>
    obtain ⟨A, hA⟩ := ih
    refine ⟨10 * A + (c (m + k)).val, ?_⟩
    have := (ostanek_dejstva c (m + k)).2.2
    rw [pow_succ, mul_right_comm, hA, add_mul, mul_comm (ostanek c (m + k)), this]
    push_cast; ring_nf

/-- Povzetek 1: ℚ so natanko števila a/b s celima a, b in b ≠ 0; mednje sodijo vsa cela števila, vsa končna decimalna števila
m/10ᵏ in vsa periodična decimalna števila (števke se od mesta N naprej ponavljajo s periodo L)
skupaj z njihovimi nasprotnimi vrednostmi.
trditev: MAT-OS-8/racionalna-stevila#povzetek-mnozica
besedilo: »Racionalna števila $\mathbb{Q}$ so števila oblike $\frac{a}{b}$, kjer sta $a$ in $b$ celi števili, $b \neq 0$: cela števila, ulomki, končna in periodična decimalna števila.« -/
theorem povzetek_mnozica :
    (∀ x : ℝ, x ∈ Set.range ((↑) : ℚ → ℝ) ↔ ∃ a b : ℤ, b ≠ 0 ∧ x = a / b) ∧
      (∀ n : ℤ, (n : ℝ) ∈ Set.range ((↑) : ℚ → ℝ)) ∧
      (∀ (m : ℤ) (k : ℕ), (m : ℝ) / 10 ^ k ∈ Set.range ((↑) : ℚ → ℝ)) ∧
      ∀ (z : ℤ) (c : ℕ → Fin 10) (N L : ℕ), 0 < L → (∀ n, N ≤ n → c (n + L) = c n) →
        (z : ℝ) + ostanek c 0 ∈ Set.range ((↑) : ℚ → ℝ) ∧ -((z : ℝ) + ostanek c 0) ∈ Set.range ((↑) : ℚ → ℝ) := by
  refine ⟨racionalno_iff, fun n => (celo_je_racionalno n).1, fun m k => ⟨m / 10 ^ k, by push_cast; rfl⟩, ?_⟩
  intro z c N L hL h
  have hT : ostanek c (N + L) = ostanek c N := tsum_congr fun n => by
    rw [show N + L + n = N + n + L by ring, h _ (Nat.le_add_right N n)]
  obtain ⟨A, hA⟩ := ostanek_premik c 0 N
  obtain ⟨B, hB⟩ := ostanek_premik c N L
  rw [zero_add] at hA
  rw [hT] at hB
  have h1 : (1 : ℝ) < 10 ^ L := one_lt_pow₀ (by norm_num) hL.ne'
  suffices h : (z : ℝ) + ostanek c 0 ∈ Set.range ((↑) : ℚ → ℝ) from
    ⟨h, by obtain ⟨q, hq⟩ := h; exact ⟨-q, by rw [← hq]; push_cast; rfl⟩⟩
  refine ⟨z + (A + B / (10 ^ L - 1)) / 10 ^ N, ?_⟩
  have hN : ostanek c N = B / (10 ^ L - 1) := by
    rw [eq_div_iff (by linarith)]; linarith
  push_cast
  rw [← hN, ← hA]; field_simp
/-- Predpostavki trditve `povzetek_mnozica` se dasta izpolniti (0,333…: vse števke 3, perioda 1). -/
example := povzetek_mnozica.2.2.2 0 (fun _ => 3) 0 1 (by norm_num) (fun _ _ => rfl)

/-- Hiter preizkus: −7 = (−7)/1 je racionalno število.
trditev: MAT-OS-8/racionalna-stevila#preizkus-minus-7
besedilo: »Da, $-7 = \frac{-7}{1}$« -/
theorem preizkus_minus_7 : (-7 : ℝ) = ((-7 : ℤ) : ℝ) / ((1 : ℤ) : ℝ) ∧ (-7 : ℝ) ∈ Set.range ((↑) : ℚ → ℝ) :=
  ⟨by norm_num, ⟨-7, by norm_num⟩⟩

/-! ## 2. Na premici -/

/-- Razlaga 2: −2,5 je na sredini med −3 in −2; −2,8 je bližje −3 kot −2.
trditev: MAT-OS-8/racionalna-stevila#na-premici
besedilo: »Na številski premici leži $-2{,}5$ točno na sredini med $-3$ in $-2$; $-2{,}8$ pa je bližje $-3$« -/
theorem na_premici : ((-3 : ℚ) + (-2)) / 2 = -2.5 ∧ |(-2.8 : ℚ) - (-3)| < |(-2.8 : ℚ) - (-2)| := by
  norm_num [abs_of_pos, abs_of_neg]

/-- Razlaga 2 in Povzetek 2: od dveh negativnih števil je manjše tisto z večjo absolutno vrednostjo.
trditev: MAT-OS-8/racionalna-stevila#negativni
besedilo: »Zato ima od dveh negativnih števil večjo vrednost tisto z manjšo absolutno vrednostjo.« -/
theorem negativni (a b : ℚ) (ha : a < 0) (hb : b < 0) : a < b ↔ |b| < |a| := by
  rw [abs_of_neg ha, abs_of_neg hb]
  constructor <;> intro h <;> linarith

/-- Predpostavke `negativni` se dajo izpolniti (a = −2,8, b = −2,5). -/
example := negativni (-2.8) (-2.5) (by norm_num) (by norm_num)

/-- Zakaj se tega učimo, Razlaga 2, Pogoste napake 1: |−2,8| = 2,8 > 2,5 = |−2,5|, zato −2,8 < −2,5
(Luka nima prav, zjutraj je bilo hladneje); sprememba −2,8 − (−2,5) = −0,3.
trditev: MAT-OS-8/racionalna-stevila#luka
besedilo: »Absolutna vrednost $|{-2{,}8}| = 2{,}8$ je večja od $|{-2{,}5}| = 2{,}5$, torej je $-2{,}8 < -2{,}5$.« -/
theorem luka : |(-2.8 : ℚ)| = 2.8 ∧ |(-2.5 : ℚ)| = 2.5 ∧ (-2.8 : ℚ) < -2.5 ∧ ¬ ((-2.8 : ℚ) > -2.5) ∧
    (-2.8 : ℚ) - (-2.5) = -0.3 := by
  norm_num [abs_of_neg]

/-- Luka: zjutraj (−2,8) je bilo hladneje kot opolnoči (−2,5); edina sprememba s, ki z −2,5 pripelje na −2,8, je
s = −2,8 − (−2,5) = −0,3.
trditev: MAT-OS-8/racionalna-stevila#luka-sprememba
besedilo: »Luka se je zmotil. Zjutraj je bilo hladneje, temperatura se je spremenila za $-2{,}8 - (-2{,}5) = -0{,}3$ stopinje.« -/
theorem luka_sprememba : (-2.8 : ℚ) < -2.5 ∧ (∀ s : ℚ, -2.5 + s = -2.8 ↔ s = -2.8 - (-2.5)) ∧
    (-2.8 : ℚ) - (-2.5) = -0.3 := by
  refine ⟨by norm_num, fun s => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Razlaga 2 (simulacija): −3/4 = −0,75 leži bolj levo kot −0,5.
pomozno – besedilo ob simulaciji trditve −3/4 < −0,5 ne izreče, le vabi k opazovanju -/
theorem sim : -((3 : ℚ) / 4) < -0.5 := by norm_num

/-- Razlaga 2, »Hiter preizkus«: −1,2 > −1,25, ker |−1,2| < |−1,25|.
trditev: MAT-OS-8/racionalna-stevila#preizkus-12
besedilo: »Število $-1{,}2$, ker ima manjšo absolutno vrednost.« -/
theorem preizkus_12 : (-1.25 : ℚ) < -1.2 ∧ |(-1.2 : ℚ)| < |(-1.25 : ℚ)| := by
  norm_num [abs_of_neg]

/-! ## 3. Seštevanje in odštevanje -/

/-- Razlaga 3: −2,4 + 5,1 = 2,7.
trditev: MAT-OS-8/racionalna-stevila#segreje
besedilo: »torej $-2{,}4 + 5{,}1 = 2{,}7$« -/
theorem segreje : (-2.4 : ℚ) + 5.1 = 2.7 := by norm_num

/-- Razlaga 3: odštevanje je prištevanje nasprotnega števila, a − b = a + (−b).
trditev: MAT-OS-8/racionalna-stevila#odstevanje
besedilo: »Odštevanje je prištevanje nasprotnega števila.« -/
theorem odstevanje (a b : ℚ) : a - b = a + (-b) := sub_eq_add_neg a b

/-- Razlaga 3 (formula): a/c + b/c = (a + b)/c.
trditev: MAT-OS-8/racionalna-stevila#skupni-imenovalec
besedilo: »\frac{a}{c} + \frac{b}{c} = \frac{a + b}{c}« -/
theorem skupni_imenovalec (a b c : ℚ) : a / c + b / c = (a + b) / c := (add_div a b c).symm

/-- Razlaga 3: −1/2 − 1/3 = −3/6 − 2/6 = −5/6.
trditev: MAT-OS-8/racionalna-stevila#polovica-tretjina
besedilo: »Tako je $-\frac{1}{2} - \frac{1}{3} = -\frac{3}{6} - \frac{2}{6} = -\frac{5}{6}$.« -/
theorem polovica_tretjina : -(1 : ℚ) / 2 - 1 / 3 = -5 / 6 := by
  calc -(1 : ℚ) / 2 - 1 / 3 = -3 / 6 - 2 / 6 := by norm_num
    _ = -5 / 6 := by norm_num

/-- Razlaga 3, »Premisli« in Pogoste napake 2: 1/2 + 1/3 ≠ 2/5; 2/5 = 0,4 < 0,5 = 1/2; pravilno
3/6 + 2/6 = 5/6.
trditev: MAT-OS-8/racionalna-stevila#napaka-stevci
besedilo: »Ker bi bil rezultat $\frac{2}{5} = 0{,}4$ manjši od $\frac{1}{2} = 0{,}5$, čeprav smo $\frac{1}{2}$ prišteli pozitivno število.« -/
theorem napaka_stevci : (1 : ℚ) / 2 + 1 / 3 ≠ 2 / 5 ∧ (2 : ℚ) / 5 = 0.4 ∧ (0.4 : ℚ) < 0.5 ∧ (1 : ℚ) / 2 = 0.5 ∧
    (1 : ℚ) / 2 + 1 / 3 = 3 / 6 + 2 / 6 ∧ (3 : ℚ) / 6 + 2 / 6 = 5 / 6 := by
  norm_num

/-! ## 4. Množenje in deljenje -/

/-- Razlaga 4: predznak produkta in količnika: enaka predznaka dasta +, različna −.
trditev: MAT-OS-8/racionalna-stevila#predznaki
besedilo: »Predznak določimo kot pri celih številih: enaka predznaka dasta $+$, različna $-$.« -/
theorem predznaki (a b : ℚ) :
    (a < 0 → b < 0 → 0 < a * b ∧ 0 < a / b) ∧ (0 < a → 0 < b → 0 < a * b ∧ 0 < a / b) ∧
      (a < 0 → 0 < b → a * b < 0 ∧ a / b < 0) ∧ (0 < a → b < 0 → a * b < 0 ∧ a / b < 0) := by
  refine ⟨fun ha hb => ⟨mul_pos_of_neg_of_neg ha hb, div_pos_of_neg_of_neg ha hb⟩,
    fun ha hb => ⟨mul_pos ha hb, div_pos ha hb⟩,
    fun ha hb => ⟨mul_neg_of_neg_of_pos ha hb, div_neg_of_neg_of_pos ha hb⟩,
    fun ha hb => ⟨mul_neg_of_pos_of_neg ha hb, div_neg_of_pos_of_neg ha hb⟩⟩
/-- Predpostavke trditve `predznaki` se dajo izpolniti. -/
example : (0 : ℚ) < (-1 / 2) * (-4 / 3) ∧ (-3 / 4 : ℚ) / (1 / 4) < 0 :=
  ⟨((predznaki (-1 / 2) (-4 / 3)).1 (by norm_num) (by norm_num)).1, ((predznaki (-3 / 4) (1 / 4)).2.2.1 (by norm_num) (by norm_num)).2⟩

/-- Razlaga 4: absolutni vrednosti zmnožimo ali delimo: |a·b| = |a|·|b| in |a : b| = |a| : |b|.
trditev: MAT-OS-8/racionalna-stevila#absolutni
besedilo: »Absolutni vrednosti nato zmnožimo ali delimo kot doslej.« -/
theorem absolutni (a b : ℚ) : |a * b| = |a| * |b| ∧ |a / b| = |a| / |b| := ⟨abs_mul a b, abs_div a b⟩

/-- Razlaga 4: ulomke množimo števec s števcem, imenovalec z imenovalcem.
trditev: MAT-OS-8/racionalna-stevila#mnozenje
besedilo: »Ulomke množimo števec s števcem in imenovalec z imenovalcem.« -/
theorem mnozenje (a b c d : ℚ) : a / b * (c / d) = (a * c) / (b * d) := div_mul_div_comm a b c d

/-- Razlaga 4 (formula): a/b : c/d = a/b · d/c, pri čemer so b, c, d ≠ 0.
trditev: MAT-OS-8/racionalna-stevila#deljenje
besedilo: »\frac{a}{b} : \frac{c}{d} = \frac{a}{b} \cdot \frac{d}{c}« -/
theorem deljenje (a b c d : ℚ) (_hb : b ≠ 0) (_hc : c ≠ 0) (_hd : d ≠ 0) : a / b / (c / d) = a / b * (d / c) := by
  rw [div_div_eq_mul_div, mul_div_assoc]

/-- Predpostavke `deljenje` se dajo izpolniti (b = 4, c = 1, d = 4). -/
example := deljenje (-3) 4 1 4 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4, Pogoste napake 4, Preveri se 2: (−1/2)·(−4/3) = 4/6 = 2/3 (ne −2/3); napačna odgovora: vsota
−1/2 + (−4/3) = −11/6 in količnik 1/2 : 4/3 = 3/8.
trditev: MAT-OS-8/racionalna-stevila#produkt
besedilo: »$\left(-\frac{1}{2}\right)\cdot\left(-\frac{4}{3}\right) = \frac{4}{6} = \frac{2}{3}$« -/
theorem produkt : (-(1 : ℚ) / 2) * (-(4 : ℚ) / 3) = 4 / 6 ∧ (4 : ℚ) / 6 = 2 / 3 ∧
    (-(1 : ℚ) / 2) * (-(4 : ℚ) / 3) ≠ -2 / 3 ∧ (1 * 4 : ℚ) / (2 * 3) = 4 / 6 ∧
    -(1 : ℚ) / 2 + (-(4 : ℚ) / 3) = -11 / 6 ∧ (1 : ℚ) / 2 / (4 / 3) = 3 / 8 := by
  norm_num

/-- Razlaga 4: (−3/4) : (1/4) = −3/4 · 4 = −3; »Hiter preizkus«: (−0,5)·4 = −2.
trditev: MAT-OS-8/racionalna-stevila#kolicnik
besedilo: »$\left(-\frac{3}{4}\right) : \frac{1}{4} = -\frac{3}{4} \cdot 4 = -3$« -/
theorem kolicnik : (-(3 : ℚ) / 4) / (1 / 4) = -(3 : ℚ) / 4 * 4 ∧ -(3 : ℚ) / 4 * 4 = -3 ∧ (-0.5 : ℚ) * 4 = -2 := by
  norm_num

/-- Pogoste napake 3: 1/2 : 1/4 = 1/2 · 4 = 2, ne 1/8.
trditev: MAT-OS-8/racionalna-stevila#napaka-obrat
besedilo: »Polovica vsebuje dve četrtini, zato $\frac{1}{2} \cdot 4 = 2$.« -/
theorem napaka_obrat : (1 : ℚ) / 2 / (1 / 4) = 1 / 2 * 4 ∧ (1 : ℚ) / 2 * 4 = 2 ∧ (1 : ℚ) / 2 / (1 / 4) ≠ 1 / 8 := by
  norm_num

/-! ## 5. Številski izrazi -/

/-- Razlaga 5 »Premisli«, Pogoste napake 5, Preveri se 3: 2 − 3·(−4) = 2 − (−12) = 14; Rokov (2 − 3)·(−4) =
(−1)·(−4) = 4 je drug izraz.
trditev: MAT-OS-8/racionalna-stevila#vrstni-red
besedilo: »Najprej množimo: $3 \cdot (-4) = -12$, nato $2 - (-12) = 14$. Če bi najprej odštel, bi računal $(2 - 3)\cdot(-4) = 4$, kar je drug izraz.« -/
theorem vrstni_red : (3 : ℚ) * (-4) = -12 ∧ (2 : ℚ) - 3 * (-4) = 2 - (-12) ∧ (2 : ℚ) - (-12) = 14 ∧
    ((2 : ℚ) - 3) * (-4) = (-1) * (-4) ∧ (-1 : ℚ) * (-4) = 4 ∧ (2 : ℚ) - 3 * (-4) ≠ 4 := by
  norm_num

/-! ## Rešeni primeri -/

/-- Primer 1: −3/4 = −0,75; 0,8 > 0,75 ⇒ −0,8 < −0,75; 0,5 < 2/3; vrstni red −0,8 < −3/4 < 0,5 < 2/3.
trditev: MAT-OS-8/racionalna-stevila#primer1
besedilo: »Odgovor: $-0{,}8\,\mathrm{m} < -\frac{3}{4}\,\mathrm{m} < 0{,}5\,\mathrm{m} < \frac{2}{3}\,\mathrm{m}$.« -/
theorem primer1 : -((3 : ℚ) / 4) = -0.75 ∧ (-0.75 : ℚ) < 0 ∧ (-0.8 : ℚ) < 0 ∧ (0.8 : ℚ) > 0.75 ∧
    (-0.8 : ℚ) < -0.75 ∧ (0.5 : ℚ) < 2 / 3 ∧ ((-0.8 : ℚ) < -(3 / 4) ∧ -((3 : ℚ) / 4) < 0.5 ∧ (0.5 : ℚ) < 2 / 3) := by
  norm_num

/-- Primer 1, korak 3: 0,8 > 0,75, zato −0,8 < −0,75; splošno je od nasprotnih števil −a, −b manjše tisto z večjim a.
trditev: MAT-OS-8/racionalna-stevila#primer1-korak3
besedilo: »Ker je $0{,}8 > 0{,}75$, je $-0{,}8 < -0{,}75$: večja absolutna vrednost pomeni bolj levo.« -/
theorem primer1_korak3 : (0.8 : ℚ) > 0.75 ∧ (-0.8 : ℚ) < -0.75 ∧ |(-0.8 : ℚ)| > |(-0.75 : ℚ)| ∧
    ∀ a b : ℚ, a > b ↔ -a < -b := by
  refine ⟨by norm_num, by norm_num, by norm_num [abs_of_neg], fun a b => neg_lt_neg_iff.symm⟩

/-- Primer 1, korak 1: 2/3 = 0,666… (vrsta ∑ 6/10ⁿ⁺¹).
trditev: MAT-OS-8/racionalna-stevila#dve-tretjini
besedilo: »$\frac{2}{3} = 0{,}666\ldots$« -/
theorem dve_tretjini : ∑' n : ℕ, (6 : ℝ) / 10 ^ (n + 1) = 2 / 3 := by
  rw [periodicno]; norm_num

/-- Primer 1, korak 4: 0,5 < 0,666… (vrsta ∑ 6/10ⁿ⁺¹ = 2/3).
trditev: MAT-OS-8/racionalna-stevila#primer1-korak4
besedilo: »Med pozitivnima je $0{,}5 < 0{,}666\ldots$« -/
theorem primer1_korak4 : (0.5 : ℝ) < ∑' n : ℕ, (6 : ℝ) / 10 ^ (n + 1) := by rw [dve_tretjini]; norm_num

/-- Primer 2, korak 2: razširimo s 4, 2 in 3: 2/3 = (2·4)/(3·4) = 8/12, 5/6 = (5·2)/(6·2) = 10/12, 1/4 = (1·3)/(4·3) = 3/12.
trditev: MAT-OS-8/racionalna-stevila#primer2-korak2
besedilo: »Razširimo: $\frac{2}{3} = \frac{8}{12}$, $\frac{5}{6} = \frac{10}{12}$, $\frac{1}{4} = \frac{3}{12}$.« -/
theorem primer2_korak2 : ((2 : ℚ) / 3 = (2 * 4) / (3 * 4) ∧ (2 : ℚ) / 3 = 8 / 12) ∧
    ((5 : ℚ) / 6 = (5 * 2) / (6 * 2) ∧ (5 : ℚ) / 6 = 10 / 12) ∧
    ((1 : ℚ) / 4 = (1 * 3) / (4 * 3) ∧ (1 : ℚ) / 4 = 3 / 12) := by norm_num

/-- Primer 2, korak 3: 8/12 − 10/12 + 3/12 = (8 − 10 + 3)/12 = 1/12, kar je vrednost izraza 2/3 − 5/6 + 1/4.
trditev: MAT-OS-8/racionalna-stevila#primer2-korak3
besedilo: »Računamo s števci, imenovalec ostane: $\frac{8 - 10 + 3}{12} = \frac{1}{12}$.« -/
theorem primer2_korak3 : (2 : ℚ) / 3 - 5 / 6 + 1 / 4 = (8 - 10 + 3) / 12 ∧ ((8 : ℚ) - 10 + 3) / 12 = 1 / 12 ∧
    ∀ a b c d : ℚ, a / d - b / d + c / d = (a - b + c) / d :=
  ⟨by norm_num, by norm_num, fun a b c d => by ring⟩

/-- Primer 2: skupni imenovalec 12 (najmanjši skupni večkratnik 3, 6, 4); 2/3 = 8/12, 5/6 = 10/12, 1/4 = 3/12;
2/3 − 5/6 + 1/4 = (8 − 10 + 3)/12 = 1/12, ki se ne da krajšati.
trditev: MAT-OS-8/racionalna-stevila#primer2
besedilo: »Odgovor: vrednost izraza je $\frac{1}{12}$, ki se ne da več krajšati.« -/
theorem primer2 : Nat.lcm (Nat.lcm 3 6) 4 = 12 ∧ (2 : ℚ) / 3 = 8 / 12 ∧ (5 : ℚ) / 6 = 10 / 12 ∧
    (1 : ℚ) / 4 = 3 / 12 ∧ Nat.gcd 1 12 = 1 ∧ (2 : ℚ) / 3 - 5 / 6 + 1 / 4 = 1 / 12 := by
  refine ⟨by decide, by norm_num, by norm_num, by norm_num, by decide, ?_⟩
  calc (2 : ℚ) / 3 - 5 / 6 + 1 / 4 = 8 / 12 - 10 / 12 + 3 / 12 := by norm_num
    _ = (8 - 10 + 3) / 12 := by ring
    _ = 1 / 12 := by norm_num

/-- Povprečje meritev: vsota vseh, deljena s številom meritev. -/
def povprecje (s : List ℚ) : ℚ := s.sum / s.length

/-- Primer 3, obrazec: povprečje treh temperatur je (t₁ + t₂ + t₃) : 3, to je edina vrednost, ki trikrat vzeta da isto vsoto.
trditev: MAT-OS-8/racionalna-stevila#povprecje-treh
besedilo: »$\bar{t} = (t_1 + t_2 + t_3) : 3$« -/
theorem povprecje_treh (t₁ t₂ t₃ : ℚ) : povprecje [t₁, t₂, t₃] = (t₁ + t₂ + t₃) / 3 ∧
    ∀ x : ℚ, x + x + x = t₁ + t₂ + t₃ ↔ x = (t₁ + t₂ + t₃) / 3 := by
  refine ⟨by simp [povprecje]; ring, fun x => ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Primer 3, korak 1: predznaka −3,5 in 1,2 sta različna, večjo absolutno vrednost ima −3,5: −3,5 + 1,2 = −(3,5 − 1,2) = −2,3.
trditev: MAT-OS-8/racionalna-stevila#primer3-korak1
besedilo: »Najprej oklepaj: $-3{,}5 + 1{,}2 = -2{,}3$ (različna predznaka, predznak večje absolutne vrednosti).« -/
theorem primer3_korak1 : |(-3.5 : ℚ)| > |(1.2 : ℚ)| ∧ (-3.5 : ℚ) + 1.2 = -(3.5 - 1.2) ∧ (-3.5 : ℚ) + 1.2 = -2.3 := by
  norm_num [abs_of_neg, abs_of_pos]

/-- Primer 3, korak 2: oba seštevanca sta negativna, absolutni vrednosti seštejemo: −2,3 + (−2,8) = −(2,3 + 2,8) = −5,1.
trditev: MAT-OS-8/racionalna-stevila#primer3-korak2
besedilo: »Nadaljujemo: $-2{,}3 + (-2{,}8) = -5{,}1$ (enaka predznaka, absolutni vrednosti seštejemo).« -/
theorem primer3_korak2 : (-2.3 : ℚ) + (-2.8) = -(|-2.3| + |-2.8|) ∧ (-2.3 : ℚ) + (-2.8) = -5.1 := by
  norm_num [abs_of_neg]

/-- Primer 3, korak 3: povprečje je −5,1 : 3 = −1,7 (različna predznaka, količnik negativen).
trditev: MAT-OS-8/racionalna-stevila#primer3-korak3
besedilo: »Delimo s številom dni: $-5{,}1 : 3 = -1{,}7$ (različna predznaka, količnik je negativen).« -/
theorem primer3_korak3 : povprecje [-3.5, 1.2, -2.8] = -5.1 / 3 ∧ (-5.1 : ℚ) / 3 = -1.7 ∧ (-1.7 : ℚ) < 0 := by
  rw [(povprecje_treh _ _ _).1]; norm_num

/-- Primer 3: povprečje (−3,5 + 1,2 + (−2,8)) : 3 = (−2,3 + (−2,8)) : 3 = −5,1 : 3 = −1,7; leži med −3,5 in 1,2.
trditev: MAT-OS-8/racionalna-stevila#primer3
besedilo: »Odgovor: povprečna jutranja temperatura je $-1{,}7\,^\circ\mathrm{C}$.« -/
theorem primer3 : ((-3.5 : ℚ) + 1.2 + (-2.8)) / 3 = -1.7 ∧ (-3.5 : ℚ) < -1.7 ∧ (-1.7 : ℚ) < 1.2 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc ((-3.5 : ℚ) + 1.2 + (-2.8)) / 3 = (-2.3 + (-2.8)) / 3 := by norm_num
    _ = -5.1 / 3 := by norm_num
    _ = -1.7 := by norm_num

/-- Primer 4, korak 1: 1/2 = 2/4, zato je oklepaj −3/4 + 1/2 = −3/4 + 2/4 = −1/4.
trditev: MAT-OS-8/racionalna-stevila#primer4-korak1
besedilo: »Oklepaj: $-\frac{3}{4} + \frac{2}{4} = -\frac{1}{4}$.« -/
theorem primer4_korak1 : -(3 : ℚ) / 4 + 1 / 2 = -(3 : ℚ) / 4 + 2 / 4 ∧ -(3 : ℚ) / 4 + 2 / 4 = -(1 / 4) := by norm_num

/-- Primer 4, korak 2: −1/4 : (−1/8) = −1/4 · (−8) = 2; −8 je obratna vrednost od −1/8.
trditev: MAT-OS-8/racionalna-stevila#primer4-korak2
besedilo: »Deljenje z obratno vrednostjo: $-\frac{1}{4} : \left(-\frac{1}{8}\right) = -\frac{1}{4} \cdot (-8) = 2$, ker enaka predznaka dasta plus.« -/
theorem primer4_korak2 : (-(1 : ℚ) / 8) * (-8) = 1 ∧ -(1 / 4 : ℚ) / (-(1 / 8)) = -(1 / 4) * (-8) ∧
    -(1 / 4 : ℚ) * (-8) = 2 := by norm_num

/-- Primer 4: (−3/4 + 1/2) : (−1/8) − 3·5/6 = (−3/4 + 2/4) : (−1/8) − 3·5/6 = (−1/4)·(−8) − 3·5/6 =
2 − 15/6 = 2 − 5/2 = 4/2 − 5/2 = −1/2; 3·5/6 > 2, zato je rezultat negativen.
trditev: MAT-OS-8/racionalna-stevila#primer4
besedilo: »Vrednost izraza je $-\frac{1}{2}$.« -/
theorem primer4 : (-(3 : ℚ) / 4 + 1 / 2) / (-(1 : ℚ) / 8) - 3 * (5 / 6) = -1 / 2 ∧ (3 : ℚ) * (5 / 6) > 2 := by
  refine ⟨?_, by norm_num⟩
  calc (-(3 : ℚ) / 4 + 1 / 2) / (-(1 : ℚ) / 8) - 3 * (5 / 6)
      = (-(3 : ℚ) / 4 + 2 / 4) / (-(1 : ℚ) / 8) - 3 * (5 / 6) := by norm_num
    _ = (-(1 : ℚ) / 4) / (-(1 : ℚ) / 8) - 3 * (5 / 6) := by norm_num
    _ = (-(1 : ℚ) / 4) * (-8) - 3 * (5 / 6) := by norm_num
    _ = 2 - 15 / 6 := by norm_num
    _ = 2 - 5 / 2 := by norm_num
    _ = 4 / 2 - 5 / 2 := by norm_num
    _ = -1 / 2 := by norm_num

/-! ## Drugače: Na sliki -/

/-- Pogoste napake 1: pri pozitivnih številih je večje tisto z večjo absolutno vrednostjo, pri negativnih tisto z manjšo
(bližje 0); zato −2,8 < −2,5, čeprav je 2,8 > 2,5.
trditev: MAT-OS-8/racionalna-stevila#napaka-vecje-stevilke
besedilo: »To velja le za pozitivna števila. Pri negativnih je večje tisto, ki je bližje $0$, zato $-2{,}8 < -2{,}5$.« -/
theorem napaka_vecje_stevilke : (∀ a b : ℚ, 0 < a → 0 < b → (a > b ↔ |a| > |b|)) ∧
    (∀ a b : ℚ, a < 0 → b < 0 → (a > b ↔ |a| < |b|)) ∧ (2.8 : ℚ) > 2.5 ∧ (-2.8 : ℚ) < -2.5 :=
  ⟨fun a b ha hb => by rw [abs_of_pos ha, abs_of_pos hb], fun a b ha hb => negativni b a hb ha, by norm_num, by norm_num⟩
/-- Predpostavke trditve `napaka_vecje_stevilke` se dajo izpolniti (2,8 in 2,5; −2,5 in −2,8). -/
example : ((2.8 : ℚ) > 2.5 ↔ |(2.8 : ℚ)| > |2.5|) ∧ ((-2.5 : ℚ) > -2.8 ↔ |(-2.5 : ℚ)| < |-2.8|) :=
  ⟨napaka_vecje_stevilke.1 2.8 2.5 (by norm_num) (by norm_num), napaka_vecje_stevilke.2.1 (-2.5) (-2.8) (by norm_num) (by norm_num)⟩

/-- Pogoste napake 2: 1/2 + 1/3 ni 2/5 (dela 1/2 in 1/3 nista enako velika); prek skupnega imenovalca 3/6 + 2/6 = 5/6.
trditev: MAT-OS-8/racionalna-stevila#napaka-stevci-imenovalci
besedilo: »$\frac{1}{2} + \frac{1}{3} = \frac{2}{5}$ je napačno, ker seštevamo različno velike dele. Prava pot gre prek skupnega imenovalca: $\frac{3}{6} + \frac{2}{6} = \frac{5}{6}$« -/
theorem napaka_stevci_imenovalci : (1 : ℚ) / 2 + 1 / 3 ≠ 2 / 5 ∧ (1 : ℚ) / 2 ≠ 1 / 3 ∧
    (1 : ℚ) / 2 + 1 / 3 = 3 / 6 + 2 / 6 ∧ (3 : ℚ) / 6 + 2 / 6 = 5 / 6 := by norm_num

/-- Na sliki: kvadratek je 1/4; −3/4 = −0,75 leži tri kvadratke levo od 0.
trditev: MAT-OS-8/racionalna-stevila#slika-tri-kvadratke
besedilo: »$-\frac{3}{4} = -0{,}75$ leži tri kvadratke levo od $0$.« -/
theorem slika_tri_kvadratke : -((3 : ℚ) / 4) = -0.75 ∧ (-0.75 : ℚ) = 0 - 3 * (1 / 4) ∧ (-0.75 : ℚ) < 0 := by norm_num

/-- Na sliki: kvadratek je 1/4 = 0,25; −3/4 je tri kvadratke levo od 0, 0,5 dva desno; −1,5 je na sredini med
−2 in −1; −1,5 < −0,75 < 0,5; −1,5 + 2 = 0,5, 2 = 8 kvadratkov; (−2)·0,5 = −1, |−1| = 2·|0,5|.
trditev: MAT-OS-8/racionalna-stevila#na-sliki
besedilo: »Branje od leve proti desni da urejenost: $-1{,}5 < -0{,}75 < 0{,}5$.« -/
theorem na_sliki : (1 : ℚ) / 4 = 0.25 ∧ -((3 : ℚ) / 4) = 0 - 3 * (1 / 4) ∧ (0.5 : ℚ) = 0 + 2 * (1 / 4) ∧
    ((-2 : ℚ) + (-1)) / 2 = -1.5 ∧ ((-1.5 : ℚ) < -0.75 ∧ (-0.75 : ℚ) < 0.5) ∧ (-1.5 : ℚ) + 2 = 0.5 ∧
    (2 : ℚ) = 8 * (1 / 4) ∧ (-2 : ℚ) * 0.5 = -1 ∧ |(-1 : ℚ)| = 2 * |(0.5 : ℚ)| := by
  norm_num [abs_of_pos]

/-! ## Drugače: Bolj natančno -/

/-- Bolj natančno, »Enakost ulomkov«: a/b = c/d natanko tedaj, ko a·d = b·c (b, d ≠ 0).
trditev: MAT-OS-8/racionalna-stevila#enakost-ulomkov
besedilo: »Ulomka $\frac{a}{b}$ in $\frac{c}{d}$ sta isto racionalno število natanko tedaj, ko je $a \cdot d = b \cdot c$.« -/
theorem enakost_ulomkov (a b c d : ℤ) (hb : b ≠ 0) (hd : d ≠ 0) :
    (a : ℚ) / b = c / d ↔ a * d = b * c := by
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  rw [div_eq_div_iff hb' hd']
  constructor
  · intro h; have : ((a * d : ℤ) : ℚ) = ((b * c : ℤ) : ℚ) := by push_cast; linarith
    exact_mod_cast this
  · intro h; have : ((a * d : ℤ) : ℚ) = ((b * c : ℤ) : ℚ) := by rw [h]
    push_cast at this; linarith

/-- Predpostavke `enakost_ulomkov` se dajo izpolniti (b = 3, d = 12). -/
example := enakost_ulomkov 2 3 8 12 (by norm_num) (by norm_num)

/-- Bolj natančno: 2/3 = 8/12, ker 2·12 = 3·8 = 24.
trditev: MAT-OS-8/racionalna-stevila#dve-tretjini-osem
besedilo: »Zato je $\frac{2}{3} = \frac{8}{12}$: velja $2 \cdot 12 = 3 \cdot 8 = 24$.« -/
theorem dve_tretjini_osem : (2 : ℚ) / 3 = 8 / 12 ∧ (2 : ℤ) * 12 = 24 ∧ (3 : ℤ) * 8 = 24 := by norm_num

/-- Bolj natančno: eno racionalno število ima neskončno zapisov: a/b = (k·a)/(k·b) za vsak k ≠ 0.
pomozno – lekcija pove le, da je zapisov neskončno (to dokaže neskoncno_celih_zapisov); enakosti a/b = ka/kb ne izreče -/
theorem neskoncno_zapisov (a b k : ℚ) (hk : k ≠ 0) : a / b = (k * a) / (k * b) := by
  rw [mul_div_mul_left a b hk]

/-- Predpostavka `neskoncno_zapisov` se da izpolniti (k = 4). -/
example : (4 : ℚ) ≠ 0 := by norm_num

/-- Bolj natančno: ulomek a/b s celima a, b (b ≠ 0) ima neskončno zapisov s celimi števili: za vsak celi k ≠ 0 je
a/b = (k·a)/(k·b), različni k pa dajo različne pare (k·a, k·b).
trditev: MAT-OS-8/racionalna-stevila#neskoncno-celih-zapisov
besedilo: »Eno racionalno število ima torej neskončno zapisov.« -/
theorem neskoncno_celih_zapisov (a b : ℤ) (hb : b ≠ 0) :
    (∀ k : ℤ, k ≠ 0 → (a : ℚ) / b = ((k * a : ℤ) : ℚ) / ((k * b : ℤ) : ℚ)) ∧
      Function.Injective (fun k : ℤ => (k * a, k * b)) := by
  refine ⟨fun k hk => ?_, fun k m h => ?_⟩
  · push_cast; rw [mul_div_mul_left _ _ (by exact_mod_cast hk)]
  · exact mul_right_cancel₀ hb (congrArg Prod.snd h)

/-- Predpostavka `neskoncno_celih_zapisov` se da izpolniti (b = 3). -/
example := (neskoncno_celih_zapisov 2 3 (by norm_num)).1 4 (by norm_num)

/-- Bolj natančno, »Gostota«: med dvema različnima racionalnima številoma je njuno povprečje; zato ni
»naslednjega« racionalnega števila.
trditev: MAT-OS-8/racionalna-stevila#gostota
besedilo: »Med dvema različnima racionalnima številoma je vedno še eno, na primer njuno povprečje.« -/
theorem gostota (a b : ℚ) (h : a < b) : a < (a + b) / 2 ∧ (a + b) / 2 < b := by
  constructor <;> linarith

/-- Predpostavka `gostota` se da izpolniti (−2,8 < −2,5). -/
example := gostota (-2.8) (-2.5) (by norm_num)

/-- Bolj natančno: noben racionalni a nima naslednika: za vsak b > a obstaja c z a < c < b.
trditev: MAT-OS-8/racionalna-stevila#ni-naslednika
besedilo: »Zato pri racionalnih številih ni »naslednjega« števila« -/
theorem ni_naslednika (a : ℚ) : ¬ ∃ b, a < b ∧ ∀ c, a < c → b ≤ c := by
  rintro ⟨b, hab, hb⟩
  have := hb ((a + b) / 2) (by linarith)
  linarith

/-- Bolj natančno: med −2,8 in −2,5 leži (−2,8 + (−2,5)) : 2 = −2,65.
trditev: MAT-OS-8/racionalna-stevila#med-28-25
besedilo: »Med $-2{,}8$ in $-2{,}5$ leži $(-2{,}8 + (-2{,}5)) : 2 = -2{,}65$.« -/
theorem med_28_25 : ((-2.8 : ℚ) + (-2.5)) / 2 = -2.65 ∧ (-2.8 : ℚ) < -2.65 ∧ (-2.65 : ℚ) < -2.5 := by norm_num

/-- Preveri se 1: med −1 in 0 ležita npr. −0,5 in −3/4.
trditev: MAT-OS-8/racionalna-stevila#med-m1-0
besedilo: »Med $-1$ in $0$ ležijo npr. $-0{,}5$ in $-\frac{3}{4}$.« -/
theorem med_m1_0 : (-1 : ℚ) < -0.5 ∧ (-0.5 : ℚ) < 0 ∧ (-1 : ℚ) < -(3 / 4) ∧ -((3 : ℚ) / 4) < 0 := by norm_num

/-- Bolj natančno, »Zakaj obratna vrednost?«: c/d · d/c = 1 in (a/b · d/c)·(c/d) = a/b (c, d ≠ 0).
trditev: MAT-OS-8/racionalna-stevila#obratna
besedilo: »Ker je $\frac{c}{d} \cdot \frac{d}{c} = 1$, je $\frac{a}{b} \cdot \frac{d}{c}$ tisto število, ki ga moramo pomnožiti s $\frac{c}{d}$, da dobimo $\frac{a}{b}$.« -/
theorem obratna (a b c d : ℚ) (hc : c ≠ 0) (hd : d ≠ 0) : c / d * (d / c) = 1 ∧ a / b * (d / c) * (c / d) = a / b := by
  constructor
  · field_simp
  · field_simp

/-- Predpostavke `obratna` se dajo izpolniti (c = 1, d = 4). -/
example := obratna (-3) 4 1 4 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: ulomek a/b sme imeti negativen celi števec, npr. −3/4 = (−3)/4, zato so tudi negativni ulomki racionalna
števila.
trditev: MAT-OS-8/racionalna-stevila#kviz1-negativni
besedilo: »V $\frac{a}{b}$ je $a$ lahko negativno celo število, npr. $-\frac{3}{4} = \frac{-3}{4}$.« -/
theorem kviz1_negativni : -((3 : ℝ) / 4) = ((-3 : ℤ) : ℝ) / ((4 : ℤ) : ℝ) ∧
    ∀ a b : ℤ, b ≠ 0 → -((a : ℝ) / b) = ((-a : ℤ) : ℝ) / b ∧ -((a : ℝ) / b) ∈ Set.range ((↑) : ℚ → ℝ) := by
  refine ⟨by norm_num, fun a b hb => ?_⟩
  have e : -((a : ℝ) / b) = ((-a : ℤ) : ℝ) / b := by push_cast; ring
  exact ⟨e, (racionalno_iff _).2 ⟨-a, b, hb, e⟩⟩
/-- Predpostavka trditve `kviz1_negativni` se da izpolniti (3/4). -/
example := kviz1_negativni.2 3 4 (by norm_num)

/-- Preveri se 2: enaka predznaka dasta +; števec s števcem, imenovalec z imenovalcem: (1·4)/(2·3) = 4/6 = 2/3.
trditev: MAT-OS-8/racionalna-stevila#kviz2-produkt
besedilo: »Enaka predznaka dasta $+$. Števec s števcem, imenovalec z imenovalcem: $\frac{1 \cdot 4}{2 \cdot 3} = \frac{4}{6} = \frac{2}{3}$.« -/
theorem kviz2_produkt : (0 : ℚ) < (-(1 / 2)) * (-(4 / 3)) ∧ (-(1 / 2 : ℚ)) * (-(4 / 3)) = (1 * 4) / (2 * 3) ∧
    (1 * 4 : ℚ) / (2 * 3) = 4 / 6 ∧ (4 : ℚ) / 6 = 2 / 3 := by norm_num

/-- Preveri se 3: 3·(−4) = −12, nato 2 − (−12) = 14; Rokov rezultat 4 = (2 − 3)·(−4) ni enak.
trditev: MAT-OS-8/racionalna-stevila#kviz3-vrstni-red
besedilo: »Množenje ima prednost: $3 \cdot (-4) = -12$, nato $2 - (-12) = 14$.« -/
theorem kviz3_vrstni_red : (3 : ℚ) * (-4) = -12 ∧ (2 : ℚ) - 3 * (-4) = 2 - (-12) ∧ (2 : ℚ) - (-12) = 14 ∧
    ((2 : ℚ) - 3) * (-4) = 4 ∧ (2 : ℚ) - 3 * (-4) ≠ (2 - 3) * (-4) := by norm_num

/-- Preveri se 4: −2/3 = −0,666… je večje od −3/4 = −0,75 (manjša absolutna vrednost), ulomka nista enaka.
trditev: MAT-OS-8/racionalna-stevila#kviz4
besedilo: »Prvo ima manjšo absolutno vrednost, zato je bližje $0$ in večje.« -/
theorem kviz4 : -((3 : ℚ) / 4) < -(2 / 3) ∧ |(-(2 : ℚ) / 3)| < |(-(3 : ℚ) / 4)| ∧ -((2 : ℚ) / 3) ≠ -(3 / 4) ∧
    -((3 : ℚ) / 4) = -0.75 := by
  norm_num [abs_of_neg]

/-- Preveri se 4: −2/3 = −0,666… (vrsta).
trditev: MAT-OS-8/racionalna-stevila#kviz4-periodicno
besedilo: »$-\frac{2}{3} = -0{,}666\ldots$« -/
theorem kviz4_periodicno : -∑' n : ℕ, (6 : ℝ) / 10 ^ (n + 1) = -(2 / 3) := by rw [dve_tretjini]

/-- Preveri se 4: 3 − 2 = 1 in 4 − 3 = 1 (enaka razlika), a −0,666… = −2/3 ≠ −3/4 = −0,75.
trditev: MAT-OS-8/racionalna-stevila#kviz4-razlika
besedilo: »Enaka razlika med števcem in imenovalcem ne pomeni enake vrednosti: $-0{,}666\ldots \neq -0{,}75$.« -/
theorem kviz4_razlika : (3 : ℤ) - 2 = 1 ∧ (4 : ℤ) - 3 = 1 ∧ -((3 : ℝ) / 4) = -0.75 ∧
    -∑' n : ℕ, (6 : ℝ) / 10 ^ (n + 1) ≠ -0.75 := by
  rw [dve_tretjini]; norm_num

/-- Preveri se 5: sprememba 4,2 − (−1,5) = 4,2 + 1,5 = 5,7; napačna: 4,2 − 1,5 = 2,7 in −1,5 − 4,2 = −5,7.
trditev: MAT-OS-8/racionalna-stevila#kviz5
besedilo: »Sprememba je $4{,}2 - (-1{,}5) = 4{,}2 + 1{,}5 = 5{,}7$ stopinje.« -/
theorem kviz5 : (4.2 : ℚ) - (-1.5) = 4.2 + 1.5 ∧ (4.2 : ℚ) + 1.5 = 5.7 ∧ (4.2 : ℚ) - 1.5 = 2.7 ∧
    (-1.5 : ℚ) - 4.2 = -5.7 := by
  norm_num

end Evklid.Lekcije.MAT_OS_8.RacionalnaStevila
