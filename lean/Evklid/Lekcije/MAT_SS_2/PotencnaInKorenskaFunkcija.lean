/-
vir: content/lessons/MAT-SS-2/potencna-in-korenska-funkcija.md
sha256: 5544ca500ed93819c0dc8ab70a8f7dc184070091a9998dd1d5eb92bd4e439672
Model: graf funkcije f na D je množica točk (x, f(x)), x ∈ D (`graf`); premik, razteg v smeri osi y in zrcaljenje čez y = x so
preslikave ravnine, trditve o grafih so enakosti množic. Asimptota x = p (`AsimX`): |f(x)| → ∞, ko x → p; asimptota y = q (`AsimY`):
f(x) → q, ko x → ∞ in ko x → −∞. n-ti koren je `koren n` (za a < 0 je −(−a)^(1/n)); pri lihem n je edino število b z bⁿ = a
(`koren_lih`). x⁻ⁿ je zpow; v Leanu je 0⁻ⁿ = 0 in 1/0 = 0, zato je definicijsko območje vedno zapisano kot pogoj x ≠ 0 (x ≠ p),
zaloga vrednosti pa kot slika tega območja. Obrazci x⁻ⁿ = 1/xⁿ, c·x⁻¹ = c/x in podvojitev so zapisani brez pogoja; pri x = 0 veljajo le
zaradi dogovora 0⁻¹ = 0, v lekciji x = 0 ni v D. Primer 6: enakost f(x) = 2(x − 1)⁻¹ − 1 velja v Leanu tudi pri x = 1, a le zaradi 2/0 = 0;
v lekciji x = 1 ni v D_f. »Bolj sploščen graf«: za 0 < |x| < 1 in m < n je |xⁿ| < |xᵐ|, za |x| > 1 pa |xᵐ| < |xⁿ|. »≈ v« pomeni,
da se število od v razlikuje za manj kot pol enote zadnjega mesta; enote (m, s, km/h, kg) so izpuščene.
Ni v Leanu: risbe grafov, drsniki v simulacijah; opisi oblike (»spominja na parabolo«, »strm«, »položen«; dokazane so primerjave
vrednosti, monotonost, sodost/lihost, limite); uporabe pri mizarjih, zidarjih, polagalcih; veljavnost modela zavorne poti (le suha
cesta, na mokri je c večji, zunaj meritev groba ocena; Preveri se, 8) in meritve kot empirična dejstva; risanje kvadrata v Kot zgodba
(dokazano 4² = 4 · 2²); gole definicije (f(x) = xⁿ, n ∈ ℤ, »modeliramo«); vprašanja, besedila nalog, ponujeni odgovori, točkovanje,
seznam simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.PotencnaInKorenskaFunkcija
open Real Filter Topology Set

/-! ## Pomožne trditve: n-ti koren -/

/-- Realni n-ti koren: za a ≥ 0 je a^(1/n), za a < 0 je −(−a)^(1/n). -/
noncomputable def koren (n : ℕ) (a : ℝ) : ℝ := if 0 ≤ a then a ^ ((n : ℝ)⁻¹) else -((-a) ^ ((n : ℝ)⁻¹))
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_nenegativen {n : ℕ} {a : ℝ} (ha : 0 ≤ a) : 0 ≤ koren n a := by
  simp only [koren, ha, ↓reduceIte]; exact Real.rpow_nonneg ha _
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_pot {n : ℕ} (hn : n ≠ 0) {a : ℝ} (ha : 0 ≤ a) : koren n a ^ n = a := by
  simp only [koren, ha, ↓reduceIte]; exact Real.rpow_inv_natCast_pow ha hn
example : (2:ℕ) ≠ 0 ∧ (0:ℝ) ≤ 4 := by norm_num
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_eq {n : ℕ} (hn : n ≠ 0) {a b : ℝ} (hb : 0 ≤ b) (h : b ^ n = a) : koren n a = b := by
  subst h; simp only [koren, pow_nonneg hb n, ↓reduceIte]; exact Real.pow_rpow_inv_natCast hb hn
example : (2:ℕ) ≠ 0 ∧ (0:ℝ) ≤ 2 ∧ (2:ℝ) ^ 2 = 4 := by norm_num
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_lih_pot {n : ℕ} (hn : Odd n) (a : ℝ) : koren n a ^ n = a := by
  have hn0 : n ≠ 0 := by rintro rfl; exact Nat.not_odd_zero hn
  by_cases ha : 0 ≤ a
  · exact koren_pot hn0 ha
  · have ha' : 0 ≤ -a := le_of_lt (neg_pos.mpr (not_le.mp ha))
    simp only [koren, ha, ↓reduceIte]; rw [hn.neg_pow, Real.rpow_inv_natCast_pow ha' hn0, neg_neg]
example : Odd 3 := ⟨1, rfl⟩
/-- Pri lihem n je ⁿ√a edino realno število b z bⁿ = a.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#koren-lih
besedilo: »Pri lihem $n$ funkcija $x^n$ narašča na vsem $\mathbb{R}$, zato ima inverzno funkcijo $\sqrt[n]{x}$, definirano za vsa realna števila.« -/
theorem koren_lih {n : ℕ} (hn : Odd n) (a b : ℝ) : b ^ n = a ↔ b = koren n a := by
  constructor
  · intro h; exact hn.pow_inj.mp (by rw [h, koren_lih_pot hn])
  · rintro rfl; exact koren_lih_pot hn a
example := have w : Odd 3 := ⟨1, rfl⟩; koren_lih (hn := w)
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_med {n : ℕ} (hn : n ≠ 0) {a lo hi : ℝ} (ha : 0 ≤ a) (hhi : 0 ≤ hi)
    (h1 : lo ^ n < a) (h2 : a < hi ^ n) : lo < koren n a ∧ koren n a < hi := by
  have hr := koren_pot hn ha
  exact ⟨lt_of_pow_lt_pow_left₀ n (koren_nenegativen ha) (by rw [hr]; exact h1), lt_of_pow_lt_pow_left₀ n hhi (by rw [hr]; exact h2)⟩
example : (3:ℕ) ≠ 0 ∧ (0:ℝ) ≤ 50 ∧ (0:ℝ) ≤ 4 ∧ (3:ℝ) ^ 3 < 50 ∧ (50:ℝ) < 4 ^ 3 := by norm_num
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem sqrt_kv {k : ℝ} (hk : 0 ≤ k) : √(k ^ 2) = k := Real.sqrt_sq hk
example : (0:ℝ) ≤ 2 := by norm_num

/-! ## Zakaj se tega učimo -/

/-- Uvod: kocke z robom 2, 3, 4 porabijo 8, 27, 64 kock; iz 50 kock zgradiš največ kocko z robom 3 (3³ = 27 ≤ 50 < 64 = 4³), ne 50 : 3.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#uvod
besedilo: »Odgovor ni $50 : 3$, ampak največje celo število, katerega tretja potenca ne preseže $50$: to je $3$, ker je $4^3 = 64$ že preveč.« -/
theorem uvod : (2:ℕ) ^ 3 = 8 ∧ (3:ℕ) ^ 3 = 27 ∧ (4:ℕ) ^ 3 = 64 ∧ (∀ a : ℕ, a ^ 3 ≤ 50 ↔ a ≤ 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun a => ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra hc
    have : 4 ≤ a := by omega
    have : 4 ^ 3 ≤ a ^ 3 := Nat.pow_le_pow_left this 3
    omega
  · calc a ^ 3 ≤ 3 ^ 3 := Nat.pow_le_pow_left h 3
      _ ≤ 50 := by norm_num

/-! ## Razlaga: potenčna funkcija xⁿ -/

/-- Razlaga: pri n = 1 je xⁿ = x, pri n = 0 konstanta 1 (za x ≠ 0; 0⁰ = 1 je v Leanu le dogovor).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#n-ena-nic
besedilo: »Pri $n = 1$ dobimo premico $y = x$, pri $n = 0$ konstanto $1$ (za $x \ne 0$).« -/
theorem n_ena_nic (x : ℝ) (_hx : x ≠ 0) : x ^ (1:ℤ) = x ∧ x ^ (0:ℤ) = 1 := ⟨zpow_one x, zpow_zero x⟩
example := have w : (2:ℝ) ≠ 0 := (by norm_num); n_ena_nic (_hx := w)
/-- Najprej opazuj (tabela): vrednosti x², x³, x⁴ pri x = −2, −1, 0, 1, 2.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#tabela
besedilo: »| $-2$ | $4$ | $-8$ | $16$ | | $-1$ | $1$ | $-1$ | $1$ | | $0$ | $0$ | $0$ | $0$ | | $1$ | $1$ | $1$ | $1$ | | $2$ | $4$ | $8$ | $16$ |« -/
theorem tabela : ((-2:ℝ) ^ 2 = 4 ∧ (-2:ℝ) ^ 3 = -8 ∧ (-2:ℝ) ^ 4 = 16) ∧ ((-1:ℝ) ^ 2 = 1 ∧ (-1:ℝ) ^ 3 = -1 ∧ (-1:ℝ) ^ 4 = 1) ∧
    ((0:ℝ) ^ 2 = 0 ∧ (0:ℝ) ^ 3 = 0 ∧ (0:ℝ) ^ 4 = 0) ∧ ((1:ℝ) ^ 2 = 1 ∧ (1:ℝ) ^ 3 = 1 ∧ (1:ℝ) ^ 4 = 1) ∧ ((2:ℝ) ^ 2 = 4 ∧ (2:ℝ) ^ 3 = 8 ∧
    (2:ℝ) ^ 4 = 16) := by
  norm_num
/-- Pravilo za sode eksponente: (−x)ⁿ = xⁿ (soda funkcija), vrednosti niso negativne.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#sod-eksponent
besedilo: »Pri sodem $n \ge 2$ je $(-x)^n = x^n$, zato je funkcija **soda**: graf je simetričen glede na os $y$. Vrednosti niso nikoli negativne« -/
theorem sod_eksponent {n : ℕ} (hn : Even n) (x : ℝ) : (-x) ^ n = x ^ n ∧ 0 ≤ x ^ n := ⟨hn.neg_pow x, hn.pow_nonneg x⟩
example := have w : Even 2 := even_two; sod_eksponent (hn := w)
/-- Pravilo za sode eksponente: Z_f = [0, ∞) (n sod, n ≥ 2).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#sod-zaloga
besedilo: »Vrednosti niso nikoli negativne, $Z_f = [0, \infty)$.« -/
theorem sod_zaloga {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) : Set.range (fun x : ℝ => x ^ n) = Set.Ici 0 := by
  ext y; constructor
  · rintro ⟨x, rfl⟩; exact hn.pow_nonneg x
  · intro hy; exact ⟨koren n y, koren_pot hn0 hy⟩
example := have w : Even 4 ∧ (4:ℕ) ≠ 0 := ⟨⟨2, rfl⟩, by norm_num⟩; sod_zaloga (hn := w.1) (hn0 := w.2)
/-- Pravilo za sode eksponente: graf gre skozi (−1, 1), (0, 0), (1, 1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#sod-tocke
besedilo: »Graf gre skozi točke $(-1, 1)$, $(0, 0)$ in $(1, 1)$.« -/
theorem sod_tocke {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) : (-1:ℝ) ^ n = 1 ∧ (0:ℝ) ^ n = 0 ∧ (1:ℝ) ^ n = 1 :=
  ⟨hn.neg_one_pow, zero_pow hn0, one_pow n⟩
example := have w : Even 4 ∧ (4:ℕ) ≠ 0 := ⟨⟨2, rfl⟩, by norm_num⟩; sod_tocke (hn := w.1) (hn0 := w.2)
/-- Pravilo za sode eksponente: na [0, ∞) narašča, na (−∞, 0] pada.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#sod-monotonost
besedilo: »Na $(-\infty, 0]$ pada, na $[0, \infty)$ narašča.« -/
theorem sod_monotonost {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) :
    StrictMonoOn (fun x : ℝ => x ^ n) (Set.Ici 0) ∧ StrictAntiOn (fun x : ℝ => x ^ n) (Set.Iic 0) := by
  refine ⟨fun a ha b _ hab => pow_lt_pow_left₀ hab ha hn0, fun a _ b hb hab => ?_⟩; simp only; rw [← hn.neg_pow a, ← hn.neg_pow b]
  exact pow_lt_pow_left₀ (neg_lt_neg hab) (neg_nonneg.mpr hb) hn0
example := have w : Even 4 ∧ (4:ℕ) ≠ 0 := ⟨⟨2, rfl⟩, by norm_num⟩; sod_monotonost (hn := w.1) (hn0 := w.2)
/-- Pravilo za lihe eksponente: (−x)ⁿ = −xⁿ (liha funkcija), povsod narašča, Z_f = R, skozi (−1, −1), (0, 0), (1, 1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#lih-eksponent
besedilo: »Pri lihem $n \ge 3$ je $(-x)^n = -x^n$, funkcija je **liha**: graf je simetričen glede na izhodišče. Funkcija povsod narašča in doseže vsa realna števila, $Z_f = \mathbb{R}$. Graf gre skozi $(-1, -1)$, $(0, 0)$ in $(1, 1)$.« -/
theorem lih_eksponent {n : ℕ} (hn : Odd n) :
    (∀ x : ℝ, (-x) ^ n = -x ^ n) ∧ StrictMono (fun x : ℝ => x ^ n) ∧ Set.range (fun x : ℝ => x ^ n) = Set.univ ∧ (-1:ℝ) ^ n = -1 ∧
    (0:ℝ) ^ n = 0 ∧ (1:ℝ) ^ n = 1 := by
  have hn0 : n ≠ 0 := by rintro rfl; exact Nat.not_odd_zero hn
  refine ⟨fun x => hn.neg_pow x, hn.strictMono_pow, ?_, hn.neg_one_pow, zero_pow hn0, one_pow n⟩
  ext y; simp only [Set.mem_range, Set.mem_univ, iff_true]; exact ⟨koren n y, koren_lih_pot hn y⟩
example := have w : Odd 3 := ⟨1, rfl⟩; lih_eksponent (hn := w)
/-- Premisli in Povzetek (splošno): večji eksponent – na (−1, 1) bolj sploščen graf, zunaj strmejši: za 0 < |x| < 1 in m < n je |xⁿ| <
|xᵐ|, za |x| > 1 je |xᵐ| < |xⁿ|.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#splosceni-graf
besedilo: »Večji eksponent: na $(-1, 1)$ bolj sploščen graf, zunaj strmejši.« -/
theorem splosceni_graf {m n : ℕ} (hmn : m < n) (x : ℝ) : (0 < |x| → |x| < 1 → |x ^ n| < |x ^ m|) ∧ (1 < |x| → |x ^ m| < |x ^ n|) := by
  rw [abs_pow, abs_pow]; exact ⟨fun h0 h1 => pow_lt_pow_right_of_lt_one₀ h0 h1 hmn, fun h1 => pow_lt_pow_right₀ h1 hmn⟩
example := have w : (2:ℕ) < 4 ∧ (0:ℝ) < |0.5| ∧ |(0.5:ℝ)| < 1 ∧ (1:ℝ) < |3| := (by norm_num [abs_of_pos]); splosceni_graf (hmn := w.1)
/-- Premisli: 0,5² = 0,25 > 0,5⁴ = 0,0625, 3² = 9 < 81 = 3⁴; splošno je za 0 < |x| < 1 x⁴ < x², za |x| > 1 x⁴ > x²; grafa se sekata v x
∈ {−1, 0, 1}.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#premisli-x2-x4
besedilo: »$0{,}5^2 = 0{,}25$ je večje od $0{,}5^4 = 0{,}0625$, pri $3$ pa je obratno ($9 < 81$). Med $-1$ in $1$ je graf $x^4$ bolj sploščen ob osi $x$, zunaj tega intervala pa strmejši. Grafa se sekata v $(-1, 1)$, $(0, 0)$ in $(1, 1)$.« -/
theorem premisli_x2_x4 : (0.5:ℝ) ^ 2 = 0.25 ∧ (0.5:ℝ) ^ 4 = 0.0625 ∧ (0.0625:ℝ) < 0.25 ∧ (3:ℝ) ^ 2 = 9 ∧ (3:ℝ) ^ 4 = 81 ∧ (∀ x : ℝ,
    0 < |x| → |x| < 1 → x ^ 4 < x ^ 2) ∧ (∀ x : ℝ, 1 < |x| → x ^ 2 < x ^ 4) ∧ (∀ x : ℝ, x ^ 4 = x ^ 2 ↔ x = -1 ∨ x = 0 ∨ x = 1) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun x h0 h1 => ?_, fun x h1 => ?_, fun x => ?_⟩
  · have e : x ^ 2 = |x| ^ 2 := (sq_abs x).symm; have h2 : 0 < x ^ 2 := by rw [e]; positivity
    have h3 : x ^ 2 < 1 := by rw [e]; nlinarith
    nlinarith
  · have e : x ^ 2 = |x| ^ 2 := (sq_abs x).symm; have h3 : 1 < x ^ 2 := by rw [e]; nlinarith
    nlinarith
  · have : x ^ 4 - x ^ 2 = (x - (-1)) * x * (x - 1) * x := by ring
    constructor
    · intro h; have h0 : (x - (-1)) * x * (x - 1) * x = 0 := by rw [← this]; linarith
      rcases mul_eq_zero.mp h0 with h | h
      · rcases mul_eq_zero.mp h with h | h
        · rcases mul_eq_zero.mp h with h | h
          · left; linarith
          · right; left; exact h
        · right; right; linarith
      · right; left; exact h
    · rintro (rfl | rfl | rfl) <;> norm_num

example := (premisli_x2_x4.2.2.2.2.2.1) 0.5 (by norm_num) (by norm_num [abs_of_pos])

/-! ## Negativni eksponent -/

/-- Negativni eksponent: x^(−n) = 1/xⁿ (za x ≠ 0; v Leanu velja tudi pri x = 0, kjer sta obe strani 0).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni
besedilo: »$x^{-n} = \frac{1}{x^n}$, $x \ne 0$ (na pamet)« -/
theorem negativni (x : ℝ) (n : ℕ) : x ^ (-(n:ℤ)) = 1 / x ^ n := by rw [zpow_neg, zpow_natCast, one_div]
/-- Obrazec negativnega eksponenta: pri x ≠ 0 je xⁿ ≠ 0 in x⁻ⁿ = 1/xⁿ, torej x⁻ⁿ · xⁿ = 1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-obrazec
besedilo: »$$x^{-n} = \frac{1}{x^n}$$« -/
theorem negativni_obrazec {x : ℝ} (hx : x ≠ 0) (n : ℕ) : x ^ n ≠ 0 ∧ x ^ (-(n:ℤ)) = 1 / x ^ n ∧ x ^ (-(n:ℤ)) * x ^ n = 1 := by
  have h := pow_ne_zero n hx; exact ⟨h, negativni x n, by rw [negativni]; exact one_div_mul_cancel h⟩
example := negativni_obrazec (x := 2) (by norm_num) 3

/-- Negativni eksponent: definicijsko območje R \ {0}: imenovalec xⁿ je nič natanko pri x = 0 (n ≥ 1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-d
besedilo: »Deliti z $0$ ne smemo, zato je $D_f = \mathbb{R} \setminus \{0\}$.« -/
theorem negativni_D {n : ℕ} (hn : n ≠ 0) (x : ℝ) : x ^ n ≠ 0 ↔ x ≠ 0 := not_congr (pow_eq_zero_iff hn)
example := have w : (1:ℕ) ≠ 0 := (by norm_num); negativni_D (hn := w)
/-- Negativni eksponent: ko gre x proti ±∞, gre x^(−n) proti 0 (asimptota y = 0).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-v-neskoncnosti
besedilo: »Ko se $x$ oddaljuje od $0$, gre vrednost proti $0$.« -/
theorem negativni_v_neskoncnosti {n : ℕ} (hn : n ≠ 0) :
    Tendsto (fun x : ℝ => x ^ (-(n:ℤ))) atTop (𝓝 0) ∧ Tendsto (fun x : ℝ => x ^ (-(n:ℤ))) atBot (𝓝 0) := by
  refine ⟨tendsto_pow_neg_atTop hn, ?_⟩
  have h : Tendsto (fun x : ℝ => (|x| ^ n)⁻¹) atBot (𝓝 0) :=
    tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop hn).comp tendsto_abs_atBot_atTop)
  rw [tendsto_zero_iff_abs_tendsto_zero]; refine h.congr (fun x => ?_); simp [zpow_neg, abs_inv, abs_pow]
example := have w : (2:ℕ) ≠ 0 := (by norm_num); negativni_v_neskoncnosti (hn := w)
/-- Negativni eksponent: ko gre x z desne proti 0, x^(−n) raste čez vse meje (asimptota x = 0).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-pri-nic
besedilo: »graf se ob osi $y$ dviga (pri lihem $n$ levo od nje spušča) čez vse meje« -/
theorem negativni_pri_nic {n : ℕ} (hn : n ≠ 0) : Tendsto (fun x : ℝ => x ^ (-(n:ℤ))) (𝓝[>] 0) atTop := by
  have h1 : Tendsto (fun x : ℝ => x ^ n) (𝓝[>] 0) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun x : ℝ => x ^ n) (𝓝 0) (𝓝 (0 ^ n)) := (continuous_pow n).tendsto 0; rw [zero_pow hn] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx using pow_pos hx n
  refine h1.inv_tendsto_nhdsGT_zero.congr (fun x => ?_); simp [zpow_neg]
example := have w : (1:ℕ) ≠ 0 := (by norm_num); negativni_pri_nic (hn := w)
/-- Negativni eksponent, lihi n: ko gre x z leve proti 0, gre x^(−n) proti −∞.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-lih-z-leve
besedilo: »graf se ob osi $y$ dviga (pri lihem $n$ levo od nje spušča) čez vse meje« -/
theorem negativni_lih_z_leve {n : ℕ} (hn : Odd n) : Tendsto (fun x : ℝ => x ^ (-(n:ℤ))) (𝓝[<] 0) atBot := by
  have hn0 : n ≠ 0 := by rintro rfl; exact Nat.not_odd_zero hn
  have h1 : Tendsto (fun x : ℝ => x ^ n) (𝓝[<] 0) (𝓝[<] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun x : ℝ => x ^ n) (𝓝 0) (𝓝 (0 ^ n)) := (continuous_pow n).tendsto 0; rw [zero_pow hn0] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx using hn.pow_neg hx
  refine h1.inv_tendsto_nhdsLT_zero.congr (fun x => ?_); simp [zpow_neg]
example := have w : Odd 1 := ⟨0, rfl⟩; negativni_lih_z_leve (hn := w)
/-- Negativni eksponent, sodi n: ko gre x z leve proti 0, gre x^(−n) proti +∞.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-sod-z-leve
besedilo: »graf se ob osi $y$ dviga (pri lihem $n$ levo od nje spušča) čez vse meje« -/
theorem negativni_sod_z_leve {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) : Tendsto (fun x : ℝ => x ^ (-(n:ℤ))) (𝓝[<] 0) atTop := by
  have h1 : Tendsto (fun x : ℝ => x ^ n) (𝓝[<] 0) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun x : ℝ => x ^ n) (𝓝 0) (𝓝 (0 ^ n)) := (continuous_pow n).tendsto 0; rw [zero_pow hn0] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx using hn.pow_pos (ne_of_lt hx)
  refine h1.inv_tendsto_nhdsGT_zero.congr (fun x => ?_); simp [zpow_neg]
example := have w : Even 2 ∧ (2:ℕ) ≠ 0 := ⟨even_two, by norm_num⟩; negativni_sod_z_leve (hn := w.1) (hn0 := w.2)
/-- Negativni eksponent, zaloga vrednosti: pri sodem n (n ≥ 2) je Z = (0, ∞), pri lihem n je Z = R \ {0} (D = R \ {0}).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-zaloga
besedilo: »Pri sodem $n$ je funkcija soda, vse vrednosti so pozitivne in graf gre skozi točki $(-1, 1)$ in $(1, 1)$. Pri lihem $n$ je funkcija liha, $Z_f = \mathbb{R} \setminus \{0\}$« -/
theorem negativni_zaloga {n : ℕ} (hn0 : n ≠ 0) : (Even n → (fun x : ℝ => x ^ (-(n:ℤ))) '' {x | x ≠ 0} = Ioi 0) ∧
    (Odd n → (fun x : ℝ => x ^ (-(n:ℤ))) '' {x | x ≠ 0} = {y | y ≠ 0}) := by
  have val : ∀ b : ℝ, b ^ n ≠ 0 → b ≠ 0 ∧ b ^ (-(n:ℤ)) = (b ^ n)⁻¹ := fun b hb =>
    ⟨fun h => hb (by rw [h, zero_pow hn0]), by rw [zpow_neg, zpow_natCast]⟩
  refine ⟨fun hn => ?_, fun hn => ?_⟩
  · ext y; constructor
    · rintro ⟨x, hx, rfl⟩; simp only [mem_Ioi]; rw [zpow_neg, zpow_natCast]; exact inv_pos.mpr (hn.pow_pos hx)
    · intro hy; rw [mem_Ioi] at hy; have hp := koren_pot hn0 (inv_nonneg.mpr hy.le)
      obtain ⟨h1, h2⟩ := val (koren n y⁻¹) (by rw [hp]; exact (inv_pos.mpr hy).ne')
      exact ⟨koren n y⁻¹, h1, by simp only; rw [h2, hp, inv_inv]⟩
  · ext y; constructor
    · rintro ⟨x, hx, rfl⟩; simp only [mem_ofPred_eq]; exact zpow_ne_zero _ hx
    · intro hy; simp only [mem_ofPred_eq] at hy; have hp := koren_lih_pot hn y⁻¹
      obtain ⟨h1, h2⟩ := val (koren n y⁻¹) (by rw [hp]; exact inv_ne_zero hy)
      exact ⟨koren n y⁻¹, h1, by simp only; rw [h2, hp, inv_inv]⟩
example := have w : (3:ℕ) ≠ 0 := (by norm_num); negativni_zaloga (hn0 := w)
/-- Negativni eksponent, sodi n (x⁻², x⁻⁴, …): soda funkcija, veji nad osjo x, skozi (−1, 1) in (1, 1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-sod
besedilo: »$x^{-2}$, $x^{-4}$, … so sode funkcije; obe veji ležita nad osjo $x$ in gresta skozi $(-1, 1)$ in $(1, 1)$.« -/
theorem negativni_sod {n : ℕ} (hn : Even n) : (∀ x : ℝ, (-x) ^ (-(n:ℤ)) = x ^ (-(n:ℤ))) ∧ (∀ x : ℝ, x ≠ 0 → 0 < x ^ (-(n:ℤ))) ∧
    (-1:ℝ) ^ (-(n:ℤ)) = 1 ∧ (1:ℝ) ^ (-(n:ℤ)) = 1 := by
  refine ⟨fun x => by rw [negativni, negativni, hn.neg_pow], fun x hx => ?_, ?_, by simp⟩
  · rw [negativni]; have := hn.pow_pos hx; positivity
  · rw [negativni, hn.neg_one_pow]; norm_num
example := have w : Even 2 := even_two; negativni_sod (hn := w)
/-- Negativni eksponent, lihi n (x⁻¹, x⁻³, …): liha funkcija, veji v 1. in 3. kvadrantu, skozi (1, 1) in (−1, −1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#negativni-lih
besedilo: »$x^{-1}$, $x^{-3}$, … so lihe funkcije; veji ležita v 1. in 3. kvadrantu in gresta skozi $(1, 1)$ in $(-1, -1)$.« -/
theorem negativni_lih {n : ℕ} (hn : Odd n) : (∀ x : ℝ, (-x) ^ (-(n:ℤ)) = -x ^ (-(n:ℤ))) ∧ (∀ x : ℝ, 0 < x → 0 < x ^ (-(n:ℤ))) ∧
    (∀ x : ℝ, x < 0 → x ^ (-(n:ℤ)) < 0) ∧ (1:ℝ) ^ (-(n:ℤ)) = 1 ∧ (-1:ℝ) ^ (-(n:ℤ)) = -1 := by
  refine ⟨fun x => by rw [negativni, negativni, hn.neg_pow]; ring, fun x hx => ?_, fun x hx => ?_, by simp, ?_⟩
  · rw [negativni]; have := pow_pos hx n; positivity
  · rw [negativni]; have := hn.pow_neg hx; exact one_div_neg.mpr this
  · rw [negativni, hn.neg_one_pow]; norm_num
example := have w : Odd 1 := ⟨0, rfl⟩; negativni_lih (hn := w)

/-! ## Graf kot množica točk: premik, razteg, zrcaljenje, asimptoti -/

/-- Graf funkcije f z definicijskim območjem D: vse točke (x, y) z x ∈ D in y = f(x). -/
@[expose] def graf (D : Set ℝ) (f : ℝ → ℝ) : Set (ℝ × ℝ) := {t | t.1 ∈ D ∧ t.2 = f t.1}
/-- Premik ravnine za p v smeri osi x in za q v smeri osi y. -/
@[expose] def premik (p q : ℝ) (t : ℝ × ℝ) : ℝ × ℝ := (t.1 + p, t.2 + q)
/-- Razteg za faktor a v smeri osi y. -/
@[expose] def raztegY (a : ℝ) (t : ℝ × ℝ) : ℝ × ℝ := (t.1, a * t.2)
/-- Zrcaljenje čez premico y = x: (x, y) preide v (y, x). -/
@[expose] def zrcali (t : ℝ × ℝ) : ℝ × ℝ := (t.2, t.1)
/-- Navpična asimptota x = p: ko gre x (z leve ali z desne) proti p, gre |f(x)| čez vse meje. -/
@[expose] def AsimX (f : ℝ → ℝ) (p : ℝ) : Prop := Tendsto (fun x => |f x|) (𝓝[≠] p) atTop
/-- Vodoravna asimptota y = q: f(x) → q, ko x → ∞ in ko x → −∞. -/
@[expose] def AsimY (f : ℝ → ℝ) (q : ℝ) : Prop := Tendsto f atTop (𝓝 q) ∧ Tendsto f atBot (𝓝 q)
/-- Graf a·f(x − p) + q je graf f, raztegnjen za a v smeri osi y in nato premaknjen za (p, q).
pomozno -/
theorem slika (D : Set ℝ) (f : ℝ → ℝ) (a p q : ℝ) :
    graf {x | x - p ∈ D} (fun x => a * f (x - p) + q) = premik p q '' (raztegY a '' graf D f) := by
  ext ⟨x, y⟩; constructor
  · rintro ⟨hd, h⟩; exact ⟨(x - p, a * f (x - p)), ⟨(x - p, f (x - p)), ⟨hd, rfl⟩, rfl⟩, Prod.ext (by simp [premik]) (Eq.symm h)⟩
  · rintro ⟨_, ⟨⟨u, v⟩, ⟨hd, h⟩, rfl⟩, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; have h' : v = f u := h; refine ⟨?_, ?_⟩
    · change u + p - p ∈ D; rwa [add_sub_cancel_right]
    · change a * v + q = a * f (u + p - p) + q; rw [h', add_sub_cancel_right]
/-- Če je x ∈ D, y = g(x) isto kot y ∈ E, x = f(y), je graf g zrcalna slika grafa f čez y = x.
pomozno -/
theorem zrcalna_slika {D E : Set ℝ} {f g : ℝ → ℝ} (h : ∀ x y, (x ∈ D ∧ y = g x) ↔ (y ∈ E ∧ x = f y)) : graf D g = zrcali '' graf E f := by
  ext ⟨x, y⟩; constructor
  · intro ht; exact ⟨(y, x), (h x y).mp ht, rfl⟩
  · rintro ⟨⟨u, v⟩, hu, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; exact (h _ _).mpr hu
/-- Graf n-tega korena je zrcalna slika grafa xⁿ: pri lihem n celega, sicer desne polovice.
pomozno -/
theorem zrcalo_korena {n : ℕ} (hn : n ≠ 0) : (Odd n → graf univ (koren n) = zrcali '' graf univ (fun x => x ^ n)) ∧
    graf (Ici 0) (koren n) = zrcali '' graf (Ici 0) (fun x => x ^ n) := by
  refine ⟨fun ho => zrcalna_slika fun x y => ?_, zrcalna_slika fun x y => ⟨?_, ?_⟩⟩
  · rw [← koren_lih ho]; simp [eq_comm]
  · rintro ⟨hx, rfl⟩; exact ⟨koren_nenegativen hx, (koren_pot hn hx).symm⟩
  · rintro ⟨hy, rfl⟩; exact ⟨pow_nonneg hy n, (koren_eq hn hy rfl).symm⟩
/-- Asimptoti funkcije a(x − p)⁻ⁿ + q (a ≠ 0, n ≥ 1) sta premici x = p in y = q.
pomozno -/
theorem asimptoti {a : ℝ} (ha : a ≠ 0) (p q : ℝ) {n : ℕ} (hn : n ≠ 0) :
    AsimX (fun x => a * (x - p) ^ (-(n:ℤ)) + q) p ∧ AsimY (fun x => a * (x - p) ^ (-(n:ℤ)) + q) q := by
  have e : 𝓝 q = 𝓝 (a * 0 + q) := by rw [mul_zero, zero_add]
  obtain ⟨l1, l2⟩ := negativni_v_neskoncnosti hn; refine ⟨?_, ?_, ?_⟩
  · have h1 : Tendsto (fun x : ℝ => |(x - p) ^ n|) (𝓝[≠] p) (𝓝[>] 0) := by
      apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
      · have : Tendsto (fun x : ℝ => |(x - p) ^ n|) (𝓝 p) (𝓝 |(p - p) ^ n|) := (((continuous_id.sub continuous_const).pow n).abs).tendsto p
        rw [sub_self, zero_pow hn, abs_zero] at this; exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with x hx
        exact abs_pos.mpr (pow_ne_zero n (sub_ne_zero.mpr hx))
    have h2 := tendsto_atTop_add_const_right _ (-|q|) (Tendsto.const_mul_atTop (abs_pos.mpr ha) h1.inv_tendsto_nhdsGT_zero)
    refine tendsto_atTop_mono (fun x => ?_) h2; have h3 := abs_sub_abs_le_abs_sub (a * (x - p) ^ (-(n:ℤ))) (-q)
    rw [abs_neg, sub_neg_eq_add, abs_mul, zpow_neg, zpow_natCast, abs_inv] at h3
    simpa [sub_eq_add_neg] using h3
  · rw [e]; exact ((l1.comp (tendsto_atTop_add_const_right _ (-p) tendsto_id)).const_mul a).add_const q
  · rw [e]; exact ((l2.comp (tendsto_atBot_add_const_right _ (-p) tendsto_id)).const_mul a).add_const q
/-- Negativni celi eksponent: asimptoti a(x − p)ᵐ + q, m < 0.
pomozno -/
theorem asimptoti_celi {a : ℝ} (ha : a ≠ 0) (p q : ℝ) {m : ℤ} (hm : m < 0) :
    AsimX (fun x => a * (x - p) ^ m + q) p ∧ AsimY (fun x => a * (x - p) ^ m + q) q := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, m = -(n:ℤ) := ⟨m.toNat + (-m).toNat, by omega⟩; exact asimptoti ha p q (by omega)
/-- Če je a³ prostornina, da dvakratna prostornina rob, ki je ∛2-krat daljši.
pomozno -/
theorem koren_dvakrat {V : ℝ} (hV : 0 ≤ V) : koren 3 (2 * V) = koren 3 2 * koren 3 V :=
  koren_eq (by norm_num) (mul_nonneg (koren_nenegativen (by norm_num)) (koren_nenegativen hV))
    (by rw [mul_pow, koren_pot (by norm_num) (by norm_num), koren_pot (by norm_num) hV])

/-! ## Korenska funkcija kot inverzna -/

/-- Korenska funkcija kot inverzna: x³ je injektivna na R, ∛x je njena inverzna funkcija na R (∛(x³) = x in (∛x)³ = x); ∛(−8) = −2, ker
je (−2)³ = −8.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kubicni-inverz
besedilo: »Funkcija $x^3$ je injektivna na vsem $\mathbb{R}$, zato ima inverzno $\sqrt[3]{x}$, definirano za vsa realna števila: $\sqrt[3]{-8} = -2$, ker je $(-2)^3 = -8$.« -/
theorem kubicni_inverz : Function.Injective (fun x : ℝ => x ^ 3) ∧ (∀ x : ℝ, koren 3 (x ^ 3) = x) ∧ (∀ x : ℝ, koren 3 x ^ 3 = x) ∧
    koren 3 (-8) = -2 := by
  have h3 : Odd 3 := ⟨1, rfl⟩
  exact ⟨h3.strictMono_pow.injective, fun x => ((koren_lih h3 _ _).mp rfl).symm, koren_lih_pot h3,
    ((koren_lih h3 _ _).mp (by norm_num)).symm⟩
/-- Premisli: x² ni injektivna, f(−3) = f(3) = 9; na [0, ∞) je inverzna funkcija √x (√(x²) = x in (√x)² = x za x ≥ 0).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kvadrat-inverz
besedilo: »Tega ne more odločiti, ker $x^2$ ni injektivna: $f(-3) = f(3) = 9$, zato iz vrednosti $9$ ne vemo, ali je bil $x$ enak $3$ ali $-3$. Definicijsko območje zato zožimo na $[0, \infty)$. Tam $x^2$ narašča, inverzna funkcija je $\sqrt{x}$.« -/
theorem kvadrat_inverz : ¬ Function.Injective (fun x : ℝ => x ^ 2) ∧ (-3:ℝ) ^ 2 = 9 ∧ (3:ℝ) ^ 2 = 9 ∧
    Set.InjOn (fun x : ℝ => x ^ 2) (Set.Ici 0) ∧ (∀ x : ℝ, 0 ≤ x → √(x ^ 2) = x) ∧ (∀ x : ℝ, 0 ≤ x → √x ^ 2 = x) := by
  refine ⟨fun h => by have := @h (-3) 3 (by norm_num); norm_num at this, by norm_num, by norm_num,
    (pow_left_strictMonoOn₀ (by norm_num)).injOn, fun x hx => Real.sqrt_sq hx, fun x hx => Real.sq_sqrt hx⟩
example := (kvadrat_inverz.2.2.2.2.1) 3 (by norm_num)

/-- Splošno: za lihi n je ⁿ√x inverz xⁿ na R; za sodi n je xⁿ injektivna na [0, ∞), inverz ⁿ√x pa ima D = [0, ∞); ⁿ√x = x^(1/n) za x ≥
0.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#splosno-inverz
besedilo: »Splošno: za lihi $n$ je inverzna funkcija od $x^n$ koren $\sqrt[n]{x}$ z $D = \mathbb{R}$. Za sodi $n$ vzamemo $x^n$ le na $[0, \infty)$; njen inverz $\sqrt[n]{x}$ ima $D = [0, \infty)$. Velja $\sqrt[n]{x} = x^{1/n}$ za $x \ge 0$.« -/
theorem splosno_inverz (n : ℕ) (hn0 : n ≠ 0) : (Odd n → ∀ x : ℝ, koren n (x ^ n) = x ∧ koren n x ^ n = x) ∧
    (Set.InjOn (fun x : ℝ => x ^ n) (Set.Ici 0)) ∧ (∀ x : ℝ, 0 ≤ x → koren n (x ^ n) = x ∧ koren n x ^ n = x) ∧ (∀ x : ℝ,
    0 ≤ x → koren n x = x ^ ((1:ℝ) / n)) := by
  refine ⟨fun hn x => ⟨((koren_lih hn _ _).mp rfl).symm, koren_lih_pot hn x⟩, (pow_left_strictMonoOn₀ hn0).injOn,
    fun x hx => ⟨koren_eq hn0 hx rfl, koren_pot hn0 hx⟩, fun x hx => ?_⟩
  simp only [koren, hx, ↓reduceIte, one_div]
example := have w : (3:ℕ) ≠ 0 := (by norm_num); splosno_inverz (hn0 := w)
/-- Ustno vprašanje 2: pri sodem n funkcija xⁿ ni injektivna, ker je (−1)ⁿ = 1ⁿ in −1 ≠ 1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#sod-ni-injektivna
besedilo: »Pri sodem $n$ je $(-x)^n = x^n$, zato funkcija ni injektivna.« -/
theorem sod_ni_injektivna {n : ℕ} (hn : Even n) : (-1:ℝ) ^ n = 1 ^ n ∧ ¬ Function.Injective (fun x : ℝ => x ^ n) := by
  have h : (-1:ℝ) ^ n = 1 ^ n := by rw [hn.neg_one_pow, one_pow]
  exact ⟨h, fun hi => by have := hi h; norm_num at this⟩
example := have w : Even 2 := even_two; sod_ni_injektivna (hn := w)
/-- Slika v besedah: točka (2, 8) na grafu x³ preide v (8, 2) na grafu ∛x.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#zrcalna-tocka
besedilo: »točka $(2, 8)$ na grafu $x^3$ preide v $(8, 2)$ na grafu $\sqrt[3]{x}$« -/
theorem zrcalna_tocka : (2:ℝ) ^ 3 = 8 ∧ koren 3 8 = 2 := ⟨by norm_num, koren_eq (by norm_num) (by norm_num) (by norm_num)⟩
/-- Ker je √x inverz le desne polovice parabole, je √(x²) = |x|.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#koren-kvadrata
besedilo: »Ker je $\sqrt{x}$ inverz le desne polovice parabole, velja $\sqrt{x^2} = |x|$, ne $x$.« -/
theorem koren_kvadrata (x : ℝ) : √(x ^ 2) = |x| := Real.sqrt_sq_eq_abs x

/-- Simulacija: pri n = 3 je graf korena zrcalna slika grafa x³ čez y = x; pri n = 2 je graf korena zrcalna slika desne polovice
parabole in nima točk levo od osi y (za x < 0 kvadratnega korena ni: nobeno število nima kvadrata x).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#simulacija
besedilo: »grafa potence in korena zrcalna čez premico $y = x$. Nato nastavi $n = 2$: levo od osi $y$ koren izgine.« -/
theorem simulacija : graf univ (koren 3) = zrcali '' graf univ (fun x => x ^ 3) ∧
    graf (Ici 0) (koren 2) = zrcali '' graf (Ici 0) (fun x => x ^ 2) ∧ (∀ t ∈ zrcali '' graf univ (fun x => x ^ 2), 0 ≤ t.1) := by
  refine ⟨(zrcalo_korena (by norm_num)).1 ⟨1, rfl⟩, (zrcalo_korena (by norm_num)).2, ?_⟩; rintro _ ⟨⟨u, v⟩, ⟨_, h⟩, rfl⟩
  have h' : v = u ^ 2 := h; change 0 ≤ v; rw [h']; positivity
example := (simulacija.2.2) (4, 2) ⟨(2, 4), ⟨mem_univ _, by norm_num⟩, rfl⟩

/-! ## Transformacije -/

/-- Transformacije: graf √(x − 2) + 1 (x ≥ 2) je graf √x, premaknjen za 2 v desno in 1 navzgor, in se začne v točki (2, 1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#premik-korena
besedilo: »Graf $\sqrt{x - 2} + 1$ je graf $\sqrt{x}$, premaknjen za $2$ v desno in za $1$ navzgor; začne se v točki $(2, 1)$.« -/
theorem premik_korena : √((2:ℝ) - 2) + 1 = 1 ∧ (∀ x : ℝ, 2 ≤ x → 1 ≤ √(x - 2) + 1) ∧
    graf (Ici 2) (fun x => √(x - 2) + 1) = premik 2 1 '' graf (Ici 0) (fun x => √x) := by
  refine ⟨by norm_num, fun x _ => by have := Real.sqrt_nonneg (x - 2); linarith, ?_⟩; have h := slika (Ici 0) (fun x => √x) 1 2 1
  have r : raztegY 1 = id := by funext t; simp [raztegY]
  have d : {x : ℝ | x - 2 ∈ Ici 0} = Ici 2 := by ext x; simp
  rw [d, r, image_id] at h; simpa using h
/-- Transformacije: pri y = a(x − p)ⁿ + q (n ≥ 1) točka (0, 0) preide v (p, q).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#premik-tocka
besedilo: »Pri $y = a \cdot (x - p)^n + q$ točka $(0, 0)$ preide v $(p, q)$« -/
theorem premik_tocka (a p q : ℝ) {n : ℕ} (hn : n ≠ 0) : a * (p - p) ^ n + q = q := by rw [sub_self, zero_pow hn]; ring
example := have w : (3:ℕ) ≠ 0 := (by norm_num); premik_tocka (hn := w)
/-- Transformacije, negativni eksponent: pri y = a(x − p)^(−n) + q (a ≠ 0) je D = R \ {p} (imenovalec (x − p)ⁿ je nič le pri x = p),
vrednosti q funkcija ne doseže.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#premik-asimptota
besedilo: »Zato je $D = \mathbb{R} \setminus \{p\}$, vrednosti $q$ pa funkcija ne doseže« -/
theorem premik_asimptota {a p q : ℝ} (ha : a ≠ 0) {n : ℕ} (hn : n ≠ 0) (x : ℝ) :
    ((x - p) ^ n ≠ 0 ↔ x ≠ p) ∧ (x ≠ p → a * (x - p) ^ (-(n:ℤ)) + q ≠ q) := by
  refine ⟨by rw [Ne, pow_eq_zero_iff hn, sub_eq_zero], fun hx => ?_⟩
  have h1 : (x - p) ^ (-(n:ℤ)) ≠ 0 := zpow_ne_zero _ (sub_ne_zero.mpr hx)
  intro h; exact h1 ((mul_eq_zero.mp (by linarith : a * (x - p) ^ (-(n:ℤ)) = 0)).resolve_left ha)
/-- Predpostavke trditve `premik_asimptota` se dajo izpolniti. -/
example : (2:ℝ) ≠ 0 ∧ (1:ℕ) ≠ 0 := by norm_num
example := have w : (2:ℝ) ≠ 0 ∧ (1:ℕ) ≠ 0 := (by norm_num); premik_asimptota (p := 0) (q := 0) (ha := w.1) (hn := w.2)
/-- Transformacije: pri lihem n je (p, q) središče simetrije grafa y = a(x − p)ⁿ + q: točki pri x = p + t in x = p − t sta simetrični
glede na (p, q), f(p + t) + f(p − t) = 2q.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#premik-sredisce
besedilo: »Točka $(0, 0)$ preide v $(p, q)$: pri lihem $n$ je to novo središče simetrije« -/
theorem premik_sredisce {n : ℕ} (hn : Odd n) (a p q t : ℝ) : (a * ((p + t) - p) ^ n + q) + (a * ((p - t) - p) ^ n + q) = 2 * q := by
  rw [show (p + t) - p = t by ring, show (p - t) - p = -t by ring, hn.neg_pow]; ring
example := have w : Odd 3 := ⟨1, rfl⟩; premik_sredisce (hn := w)

/-! ## Potenčna odvisnost in modeliranje -/

/-- Potenčna odvisnost: c(2x)ⁿ = 2ⁿ · c · xⁿ; pri V = a³ dvakrat daljši rob da 8-krat večjo prostornino; pri y = c x⁻² se y zmanjša na
četrtino.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#podvojitev
besedilo: »$$c \cdot (2x)^n = 2^n \cdot c \cdot x^n$$ Pri premem sorazmerju se $y$ le podvoji, pri $V = a^3$ se poveča $8$-krat, pri $y = c \cdot x^{-2}$ pa pade na četrtino.« -/
theorem podvojitev (c x : ℝ) (n : ℕ) : c * (2 * x) ^ n = 2 ^ n * c * x ^ n ∧ (2 * x) ^ 3 = 8 * x ^ 3 ∧
    c * (2 * x) ^ (-2:ℤ) = c * x ^ (-2:ℤ) / 4 := by
  refine ⟨by rw [mul_pow]; ring, by ring, ?_⟩; rw [mul_zpow]; norm_num; ring
/-- Premo sorazmerje je potenčna odvisnost z n = 1, obratno sorazmerje z n = −1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#premo-obratno
besedilo: »Premo sorazmerje $y = c \cdot x$ je le poseben primer z $n = 1$, obratno sorazmerje $y = \dfrac{c}{x}$ pa primer z $n = -1$.« -/
theorem premo_obratno (c x : ℝ) : c * x ^ (1:ℤ) = c * x ∧ c * x ^ (-1:ℤ) = c / x := by simp [div_eq_mul_inv]
/-- Podvojitev x pri potenčni odvisnosti s poljubnim celim eksponentom (tudi negativnim) pomnoži vrednost z 2ⁿ.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#podvojitev-splosno
besedilo: »$$c \cdot (2x)^n = 2^n \cdot c \cdot x^n$$« -/
theorem podvojitev_splosno (c x : ℝ) (n : ℤ) : c * (2 * x) ^ n = 2 ^ n * c * x ^ n := by rw [mul_zpow]; ring
/-- Podvojitev v treh primerih: c·x se podvoji, a³ se poveča 8-krat, c·x⁻² pade na četrtino.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#podvojitev-trije
besedilo: »Pri premem sorazmerju se $y$ le podvoji, pri $V = a^3$ se poveča $8$-krat, pri $y = c \cdot x^{-2}$ pa pade na četrtino.« -/
theorem podvojitev_trije (c x a : ℝ) : c * (2 * x) = 2 * (c * x) ∧ (2 * a) ^ 3 = 8 * a ^ 3 ∧
    c * (2 * x) ^ (-2:ℤ) = 1 / 4 * (c * x ^ (-2:ℤ)) := by
  refine ⟨by ring, by ring, ?_⟩; rw [podvojitev_splosno]; norm_num; ring

/-- Lesene kocke: količniki m/a so 0,6; 2,4; 5,4 (masa ni premo sorazmerna z robom), količniki m/a³ so vsi 0,6, zato m = 0,6 a³ (0,6 ·
3³ = 16,2; 16,2 : 3 = 5,4).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#lesene-kocke
besedilo: »Količniki $\frac{m}{a}$ so $0{,}6$; $2{,}4$ in $5{,}4$, torej masa ni premo sorazmerna z robom. Količniki $\frac{m}{a^3}$ pa so vsi enaki $0{,}6$: masa je potenčno odvisna od roba, $m = 0{,}6 \cdot a^3$« -/
theorem lesene_kocke : (0.6:ℝ) / 1 = 0.6 ∧ (4.8:ℝ) / 2 = 2.4 ∧ (16.2:ℝ) / 3 = 5.4 ∧ (0.6:ℝ) / 1 ^ 3 = 0.6 ∧ (4.8:ℝ) / 2 ^ 3 = 0.6 ∧
    (16.2:ℝ) / 3 ^ 3 = 0.6 ∧ (0.6:ℝ) * 3 ^ 3 = 16.2 := by
  norm_num
/-- Pozor: graf xⁿ gre za n ≥ 1 skozi (0, 0), premica pa je le pri n = 1: za vsak n ≥ 2 točke (0, 0), (1, 1ⁿ), (2, 2ⁿ) niso kolinearne
(determinanta (1 − 0)(2ⁿ − 0) − (1ⁿ − 0)(2 − 0) ≠ 0), pri n = 1 pa so.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#skozi-izhodisce
besedilo: »Pozor: skozi $(0, 0)$ gre graf vsake potence $x^n$ z $n \ge 1$, a le pri $n = 1$ je to premica.« -/
theorem skozi_izhodisce (n : ℕ) (hn : n ≠ 0) : (0:ℝ) ^ n = 0 ∧ (2 ≤ n → (1 - 0) * ((2:ℝ) ^ n - 0) - ((1:ℝ) ^ n - 0) * (2 - 0) ≠ 0) ∧
    (n = 1 → (1 - 0) * ((2:ℝ) ^ n - 0) - ((1:ℝ) ^ n - 0) * (2 - 0) = 0) := by
  refine ⟨zero_pow hn, fun h2 => ?_, fun h1 => by subst h1; norm_num⟩; have : (2:ℝ) ^ 2 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) h2
  rw [one_pow]; nlinarith
example := have w : (1:ℕ) ≠ 0 := (by norm_num); skozi_izhodisce (hn := w)
/-- Modeliranje, korak 1: iz 2ⁿ = 4 sledi n = 2 (n celo število).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#eksponent-iz-podvojitve
besedilo: »Iz $2^n = 4$ sledi $n = 2$.« -/
theorem eksponent_iz_podvojitve (n : ℤ) : (2:ℝ) ^ n = 4 ↔ n = 2 := by
  rw [show (4:ℝ) = 2 ^ (2:ℤ) by norm_num, zpow_right_inj₀ (by norm_num) (by norm_num)]
/-- Modeliranje: skozi dve točki gre premica in tudi parabola (npr. skozi (30; 4,5) in (60; 18) gresta s = 0,45v − 9 in s = 0,005v²),
zato dve meritvi ne zadoščata za izbiro modela.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#dve-tocki
besedilo: »Skozi dve točki gre premica, pa tudi parabola in marsikatera krivulja, zato dve meritvi ne zadoščata za izbiro modela.« -/
theorem dve_tocki : (0.45:ℝ) * 30 - 9 = 4.5 ∧ (0.45:ℝ) * 60 - 9 = 18 ∧ (0.005:ℝ) * 30 ^ 2 = 4.5 ∧ (0.005:ℝ) * 60 ^ 2 = 18 := by norm_num

/-- Koeficient: pri x ≠ 0 en par (x, y) določi c, saj je y = c·xⁿ natanko tedaj, ko je c = y/xⁿ.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#koeficient
besedilo: »Iz enega para podatkov izračunamo $c = \dfrac{y}{x^n}$.« -/
theorem koeficient {x : ℝ} (hx : x ≠ 0) (n : ℤ) (c y : ℝ) : y = c * x ^ n ↔ c = y / x ^ n := by
  rw [eq_div_iff (zpow_ne_zero n hx)]; exact eq_comm
example := koeficient (x := 30) (by norm_num) 2 0.005 4.5

/-! ## Rešeni primeri -/

/-- Primer 1: f(x) = x⁻³ = 1/x³; D_f = R \ {0}; Z_f = R \ {0}; f(−x) = −f(x) (liha); f(2) = 1/2³ = 1/8 = 0,125; f(−1/2) = 1/(−1/2)³ =
1/(−1/8) = −8.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer1
besedilo: »Odgovor: $D_f = Z_f = \mathbb{R} \setminus \{0\}$, funkcija je liha, $f(2) = 0{,}125$ in $f\left(-\tfrac{1}{2}\right) = -8$.« -/
theorem primer1 : (∀ x : ℝ, x ^ (-3:ℤ) = 1 / x ^ 3) ∧ (∀ x : ℝ, x ^ 3 ≠ 0 ↔ x ≠ 0) ∧
    (fun x : ℝ => x ^ (-3:ℤ)) '' {x | x ≠ 0} = {y | y ≠ 0} ∧ (∀ x : ℝ, (-x) ^ (-3:ℤ) = -x ^ (-3:ℤ)) ∧ (2:ℝ) ^ (-3:ℤ) = 1 / 2 ^ 3 ∧
    (1:ℝ) / 2 ^ 3 = 1 / 8 ∧ (1:ℝ) / 8 = 0.125 ∧ (-1/2:ℝ) ^ (-3:ℤ) = 1 / (-1/2) ^ 3 ∧ (1:ℝ) / (-1/2) ^ 3 = 1 / (-1/8) ∧
    (1:ℝ) / (-1/8) = -8 := by
  have hf : ∀ x : ℝ, x ^ (-3:ℤ) = 1 / x ^ 3 := fun x => negativni x 3
  have h3 : Odd 3 := ⟨1, rfl⟩
  refine ⟨hf, fun x => negativni_D (by norm_num) x, ?_, (negativni_lih h3).1, hf 2, by norm_num, by norm_num, hf _, by norm_num,
    by norm_num⟩
  ext y; simp only [Set.mem_image, Set.mem_ofPred_eq]; constructor
  · rintro ⟨x, hx, rfl⟩; rw [hf]; exact one_div_ne_zero (pow_ne_zero 3 hx)
  · intro hy; refine ⟨koren 3 (1 / y), ?_, ?_⟩
    · intro h0; have := koren_lih_pot h3 (1 / y); rw [h0] at this; norm_num at this; exact hy this.symm
    · rw [hf, koren_lih_pot h3]; field_simp
/-- Obrazca iz primera 1: x⁻ⁿ = 1/xⁿ; pri lihem n je funkcija x⁻ⁿ liha, f(−x) = −f(x).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer1-obrazec
besedilo: »$x^{-n} = \dfrac{1}{x^n}$; liha funkcija: $f(-x) = -f(x)$« -/
theorem primer1_obrazec (x : ℝ) (n : ℕ) : x ^ (-(n:ℤ)) = 1 / x ^ n ∧ (Odd n → (-x) ^ (-(n:ℤ)) = -x ^ (-(n:ℤ))) :=
  ⟨negativni x n, fun h => (negativni_lih h).1 x⟩
example := (primer1_obrazec 2 3).2 ⟨1, rfl⟩
/-- Primer 1, korak 1: x⁻³ = 1/x³; imenovalec je 0 natanko pri x = 0, zato je D_f = ℝ \ {0}.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer1-obmocje
besedilo: »$f(x) = \dfrac{1}{x^3}$, z $0$ ne smemo deliti, zato $D_f = \mathbb{R} \setminus \{0\}$.« -/
theorem primer1_obmocje : (∀ x : ℝ, x ^ (-3:ℤ) = 1 / x ^ 3) ∧ {x : ℝ | x ^ 3 ≠ 0} = {0}ᶜ := ⟨primer1.1, by ext x; simp⟩
/-- Primer 1, korak 2: slika množice ℝ \ {0} s funkcijo 1/x³ je ℝ \ {0} (vrednosti 0 ni, vsaka druga je dosežena).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer1-zaloga
besedilo: »Ulomek $\dfrac{1}{x^3}$ ni nikoli $0$, doseže pa vsa druga števila, zato $Z_f = \mathbb{R} \setminus \{0\}$.« -/
theorem primer1_zaloga : (fun x : ℝ => 1 / x ^ 3) '' {x | x ≠ 0} = {y | y ≠ 0} := by
  have h := primer1.2.2.1; simp only [primer1.1] at h; exact h
/-- Primer 1, korak 3: (−x)³ = −x³, zato f(−x) = −f(x) za f(x) = x⁻³; eksponent −3 je lih.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer1-liha
besedilo: »$(-x)^3 = -x^3$, torej $f(-x) = -f(x)$: funkcija je liha, eksponent $-3$ je lih.« -/
theorem primer1_liha (x : ℝ) : (-x) ^ 3 = -x ^ 3 ∧ (-x) ^ (-3:ℤ) = -x ^ (-3:ℤ) ∧ Odd (-3:ℤ) := ⟨by ring, primer1.2.2.2.1 x, ⟨-2, rfl⟩⟩
/-- Primer 1, korak 4: vrednost funkcije x⁻³ pri 2.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer1-f2
besedilo: »$f(2) = \dfrac{1}{2^3} = \dfrac{1}{8} = 0{,}125$.« -/
theorem primer1_f2 : (2:ℝ) ^ (-3:ℤ) = 1 / 2 ^ 3 ∧ (1:ℝ) / 2 ^ 3 = 1 / 8 ∧ (1:ℝ) / 8 = 0.125 := by norm_num
/-- Primer 1, korak 5: vrednost funkcije x⁻³ pri −1/2; deliti z a/b je isto kot množiti z b/a.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer1-fpol
besedilo: »$f\left(-\tfrac{1}{2}\right) = \dfrac{1}{\left(-\tfrac{1}{2}\right)^3} = \dfrac{1}{-\tfrac{1}{8}} = -8$; deljenje z ulomkom je množenje z obratno vrednostjo.« -/
theorem primer1_fpol : (-(1/2):ℝ) ^ (-3:ℤ) = 1 / (-(1/2)) ^ 3 ∧ (1:ℝ) / (-(1/2)) ^ 3 = 1 / (-(1/8)) ∧ (1:ℝ) / (-(1/8)) = -8 ∧
    ∀ x a b : ℝ, x / (a / b) = x * (b / a) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x a b => ?_⟩; rw [div_eq_mul_inv, inv_div]

/-- Primer 2: f(x) = x³ − 2 je injektivna; iz y = x³ − 2 sledi x³ = y + 2 in x = ∛(y + 2) (tudi za negativne y + 2), zato je f⁻¹(x) =
∛(x + 2) z D = R (f(f⁻¹(x)) = x in f⁻¹(f(x)) = x); f⁻¹(6) = ∛8 = 2 (preizkus 2³ − 2 = 6), f⁻¹(−6) = ∛(−4) ≈ −1,59.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer2
besedilo: »Odgovor: $f^{-1}(x) = \sqrt[3]{x + 2}$, $f^{-1}(6) = 2$ in $f^{-1}(-6) \approx -1{,}59$.« -/
theorem primer2 : Function.Injective (fun x : ℝ => x ^ 3 - 2) ∧ (∀ x y : ℝ, y = x ^ 3 - 2 ↔ x = koren 3 (y + 2)) ∧ (∀ x : ℝ,
    koren 3 (x + 2) ^ 3 - 2 = x) ∧ (∀ x : ℝ, koren 3 ((x ^ 3 - 2) + 2) = x) ∧ koren 3 (6 + 2) = 2 ∧ (2:ℝ) ^ 3 - 2 = 6 ∧
    koren 3 (-6 + 2) = koren 3 (-4) ∧ -1.595 < koren 3 (-4) ∧ koren 3 (-4) < -1.585 := by
  have h3 : Odd 3 := ⟨1, rfl⟩; have e4 : koren 3 (-4) = -koren 3 4 := by simp only [koren]; norm_num
  obtain ⟨a, b⟩ := koren_med (n := 3) (a := 4) (lo := 1.585) (hi := 1.595) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  refine ⟨fun x y h => h3.strictMono_pow.injective (by simpa using h), fun x y => ?_, fun x => ?_, fun x => ?_,
    koren_eq (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num, by rw [e4]; linarith, by rw [e4]; linarith⟩
  · rw [← koren_lih h3]; constructor <;> intro h <;> linarith
  · rw [koren_lih_pot h3]; ring
  · rw [sub_add_cancel]; exact ((koren_lih h3 _ _).mp rfl).symm
/-- Inverz funkcije x³ na vsem ℝ je ∛x (v obe smeri).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer2-obrazec
besedilo: »inverz od $x^3$ je $\sqrt[3]{x}$.« -/
theorem primer2_obrazec : Function.LeftInverse (koren 3) (fun x : ℝ => x ^ 3) ∧ Function.RightInverse (koren 3) (fun x : ℝ => x ^ 3) :=
  ⟨kubicni_inverz.2.1, kubicni_inverz.2.2.1⟩
/-- Primer 2, korak 2: enačbi y = x³ − 2 in x³ = y + 2 sta enakovredni.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer2-pristejemo
besedilo: »$y = x^3 - 2$, prištejemo $2$: $x^3 = y + 2$.« -/
theorem primer2_pristejemo (x y : ℝ) : y = x ^ 3 - 2 ↔ x ^ 3 = y + 2 := by constructor <;> intro h <;> linarith
/-- Primer 2, korak 3: x³ = y + 2 natanko za x = ∛(y + 2), za vsak realen y (tudi pri y + 2 < 0).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer2-korenimo
besedilo: »Tretji koren obeh strani: $x = \sqrt[3]{y + 2}$, kar velja tudi za negativne $y + 2$.« -/
theorem primer2_korenimo (x y : ℝ) : x ^ 3 = y + 2 ↔ x = koren 3 (y + 2) := koren_lih ⟨1, rfl⟩ _ _
/-- Primer 2, korak 4: ∛(x + 2) je na vsem ℝ inverzna funkcija funkcije x³ − 2 (v obe smeri).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer2-inverz
besedilo: »Zamenjamo oznaki: $f^{-1}(x) = \sqrt[3]{x + 2}$, $D_{f^{-1}} = \mathbb{R}$.« -/
theorem primer2_inverz : Function.LeftInverse (fun x => koren 3 (x + 2)) (fun x : ℝ => x ^ 3 - 2) ∧
    Function.RightInverse (fun x => koren 3 (x + 2)) (fun x : ℝ => x ^ 3 - 2) := ⟨primer2.2.2.2.1, primer2.2.2.1⟩
/-- Primer 2, korak 5: vrednost inverza pri 6 in preizkus.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer2-sest
besedilo: »$f^{-1}(6) = \sqrt[3]{8} = 2$; preizkus: $2^3 - 2 = 6$.« -/
theorem primer2_sest : koren 3 (6 + 2) = koren 3 8 ∧ koren 3 8 = 2 ∧ (2:ℝ) ^ 3 - 2 = 6 := ⟨by norm_num, zrcalna_tocka.2, by norm_num⟩
/-- Primer 2, korak 6: vrednost inverza pri −6 je ∛(−4), na dve decimalki −1,59.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer2-minus-sest
besedilo: »$f^{-1}(-6) = \sqrt[3]{-4} \approx -1{,}59$.« -/
theorem primer2_minus_sest : koren 3 (-6 + 2) = koren 3 (-4) ∧ -1.595 < koren 3 (-4) ∧ koren 3 (-4) < -1.585 := primer2.2.2.2.2.2.2

/-- Primer 3: a₁ = ∛0,5 ≈ 0,794 m (≈ 79 cm), preizkus 0,794³ ≈ 0,5; a₂ = ∛1 = 1; a₂/a₁ = 1/∛0,5 = ∛2 ≈ 1,26, tudi 1/0,794 ≈ 1,26 (rob le
≈ 1,26-krat daljši, ne dvakrat).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer3
besedilo: »Rob je inverzna funkcija prostornine: $a_1 = \sqrt[3]{0{,}5}\,\mathrm{m} \approx 0{,}794\,\mathrm{m}$. 2. Preizkus: $0{,}794^3 \approx 0{,}5$, kar se ujema. 3. Za $V_2 = 1\,\mathrm{m^3}$ je $a_2 = \sqrt[3]{1}\,\mathrm{m} = 1\,\mathrm{m}$. 4. Razmerje: $\dfrac{a_2}{a_1} \approx \dfrac{1}{0{,}794} \approx 1{,}26$; točna vrednost je $\sqrt[3]{2}$, ker se je prostornina podvojila.« -/
theorem primer3 : 0.7935 < koren 3 0.5 ∧ koren 3 0.5 < 0.7945 ∧ 0.785 < koren 3 0.5 ∧ koren 3 0.5 < 0.795 ∧ 0.45 < (0.794:ℝ) ^ 3 ∧
    (0.794:ℝ) ^ 3 < 0.55 ∧ koren 3 1 = 1 ∧ 1 / koren 3 0.5 = koren 3 2 ∧ 1.255 < koren 3 2 ∧ koren 3 2 < 1.265 ∧ 1.255 < 1 / (0.794:ℝ) ∧
    1 / (0.794:ℝ) < 1.265 ∧ koren 3 2 ≠ 2 := by
  obtain ⟨a, b⟩ := koren_med (n := 3) (a := 0.5) (lo := 0.7935) (hi := 0.7945) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c, d⟩ := koren_med (n := 3) (a := 2) (lo := 1.255) (hi := 1.265) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  have hprod : koren 3 0.5 * koren 3 2 = 1 := by
    have := koren_eq (n := 3) (a := 0.5 * 2) (b := koren 3 0.5 * koren 3 2) (by norm_num)
      (by positivity) (by rw [mul_pow, koren_pot (by norm_num) (by norm_num), koren_pot (by norm_num) (by norm_num)])
    rw [← this, show (0.5:ℝ) * 2 = 1 by norm_num]; exact koren_eq (by norm_num) (by norm_num) (by norm_num)
  refine ⟨a, b, by linarith, by linarith, by norm_num, by norm_num, koren_eq (by norm_num) (by norm_num) (by norm_num), ?_, c, d,
    by norm_num, by norm_num, by linarith⟩
  rw [div_eq_iff (by linarith)]; linarith
/-- Obrazec primera 3: V = a³ natanko tedaj, ko je a = ∛V.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer3-obrazec
besedilo: »$V = a^3$, zato $a = \sqrt[3]{V}$« -/
theorem primer3_obrazec (V a : ℝ) : V = a ^ 3 ↔ a = koren 3 V := eq_comm.trans (koren_lih ⟨1, rfl⟩ V a)
/-- Primer 3, korak 1: rob kocke s prostornino 0,5 je ∛0,5, na tri decimalke 0,794.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer3-rob1
besedilo: »Rob je inverzna funkcija prostornine: $a_1 = \sqrt[3]{0{,}5}\,\mathrm{m} \approx 0{,}794\,\mathrm{m}$.« -/
theorem primer3_rob1 (a : ℝ) : (a ^ 3 = 0.5 ↔ a = koren 3 0.5) ∧ 0.7935 < koren 3 0.5 ∧ koren 3 0.5 < 0.7945 :=
  ⟨koren_lih ⟨1, rfl⟩ _ _, primer3.1, primer3.2.1⟩
/-- Primer 3, korak 3: rob kocke s prostornino 1 je ∛1 = 1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer3-rob2
besedilo: »Za $V_2 = 1\,\mathrm{m^3}$ je $a_2 = \sqrt[3]{1}\,\mathrm{m} = 1\,\mathrm{m}$.« -/
theorem primer3_rob2 (a : ℝ) : (a ^ 3 = 1 ↔ a = koren 3 1) ∧ koren 3 1 = 1 := ⟨koren_lih ⟨1, rfl⟩ _ _, primer3.2.2.2.2.2.2.1⟩
/-- Primer 3, korak 4: a₂/a₁ = ∛1/∛0,5 = ∛2 ≈ 1,26 (toliko je na dve decimalki tudi 1/0,794); isto razmerje ∛2 da vsaka podvojitev
prostornine V > 0.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer3-razmerje
besedilo: »Razmerje: $\dfrac{a_2}{a_1} \approx \dfrac{1}{0{,}794} \approx 1{,}26$; točna vrednost je $\sqrt[3]{2}$, ker se je prostornina podvojila.« -/
theorem primer3_razmerje : koren 3 1 / koren 3 0.5 = koren 3 2 ∧ 1.255 < koren 3 2 ∧ koren 3 2 < 1.265 ∧ 1.255 < 1 / (0.794:ℝ) ∧
    1 / (0.794:ℝ) < 1.265 ∧ ∀ V : ℝ, 0 < V → koren 3 (2 * V) / koren 3 V = koren 3 2 := by
  obtain ⟨-, -, -, -, -, -, h1, h2, h3, h4, h5, h6, -⟩ := primer3; refine ⟨by rw [h1]; exact h2, h3, h4, h5, h6, fun V hV => ?_⟩
  have h : koren 3 V ≠ 0 := fun h => by have := koren_pot (n := 3) (by norm_num) hV.le; rw [h] at this; norm_num at this; linarith
  rw [koren_dvakrat hV.le, mul_div_assoc, div_self h, mul_one]
example := (primer3_razmerje.2.2.2.2.2) 0.5 (by norm_num)

/-- Primer 4: b = S · a⁻¹; b₁ = 1,2/0,8 = 1,5 m, b₂ = 1,2/1,6 = 0,75 m (dvakrat daljša → dvakrat ožja), preizkus 1,6 · 0,75 = 1,2.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer4
besedilo: »$b_1 = 1{,}5 \mathrm{m}$. Pri dvakrat daljši plošči je širina dvakrat manjša: $b_2 = 0{,}75 \mathrm{m}$ (preizkus: $1{,}6 \cdot 0{,}75 = 1{,}2$).« -/
theorem primer4 : (1.2:ℝ) * 0.8⁻¹ = 1.2 / 0.8 ∧ (1.2:ℝ) / 0.8 = 1.5 ∧ (1.2:ℝ) / 1.6 = 0.75 ∧ (1.2:ℝ) / (2 * 0.8) = (1.2 / 0.8) / 2 ∧
    (1.6:ℝ) * 0.75 = 1.2 := by norm_num
/-- Obrazec primera 4: pri a ≠ 0 je S = a·b natanko tedaj, ko je b = S·a⁻¹.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer4-obrazec
besedilo: »$S = a \cdot b$, zato $b = S \cdot a^{-1}$« -/
theorem primer4_obrazec {a : ℝ} (ha : a ≠ 0) (S b : ℝ) : S = a * b ↔ b = S * a ^ (-1:ℤ) := by
  rw [zpow_neg_one, eq_mul_inv_iff_mul_eq₀ ha, mul_comm b a]; exact eq_comm
example := primer4_obrazec (a := 0.8) (by norm_num) 1.2 1.5
/-- Primer 4, korak 2: širina plošče z dolžino 0,8 in ploščino 1,2 je 1,2/0,8 (= 1,5).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer4-b1
besedilo: »$b_1 = \dfrac{1{,}2\,\mathrm{m^2}}{0{,}8\,\mathrm{m}}$« -/
theorem primer4_b1 (b : ℝ) : (1.2 = 0.8 * b ↔ b = 1.2 / 0.8) ∧ (1.2:ℝ) / 0.8 = 1.5 := by
  refine ⟨?_, by norm_num⟩; rw [eq_div_iff (by norm_num), mul_comm b]; exact eq_comm

/-- Primer 5: količniki s/v so 0,15; 0,3; 0,45; 0,6 (niso stalni); Janova premica k = (18 − 4,5)/(60 − 30) = 0,45, s = 0,45v − 9; pri
90: 31,5 ≠ 40,5; pri 10: −4,5 < 0; podvojitev: 4 · 4,5 = 18, 4 · 18 = 72, 2ⁿ = 4 ⇒ n = 2; c = 4,5/30² = 4,5/900 = 0,005; preizkus 0,005
· 90² = 40,5, 0,005 · 120² = 72, pri v = 0 pot 0; ocena 0,005 · 50² = 12,5.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5
besedilo: »Količniki $\dfrac{s}{v}$ so $\dfrac{4{,}5}{30} = 0{,}15$; $\dfrac{18}{60} = 0{,}3$; $\dfrac{40{,}5}{90} = 0{,}45$ in $\dfrac{72}{120} = 0{,}6$. Niso stalni, zato zavorna pot ni premo sorazmerna s hitrostjo. 2. Janova premica skozi $(30; 4{,}5)$ in $(60; 18)$ ima smerni koeficient $k = \dfrac{18 - 4{,}5}{60 - 30} = 0{,}45$, njen predpis je $s = 0{,}45 \cdot v - 9$. 3. Preizkus pri $90\,\mathrm{km/h}$: $0{,}45 \cdot 90 - 9 = 31{,}5$, izmerili pa so $40{,}5\,\mathrm{m}$. Pri $10\,\mathrm{km/h}$ bi bila pot $0{,}45 \cdot 10 - 9 = -4{,}5$ metra, kar je nesmiselno. Linearni model zavrnemo. 4. Ko se hitrost podvoji (s $30$ na $60$ in s $60$ na $120\,\mathrm{km/h}$), se pot početveri: $4 \cdot 4{,}5 = 18$ in $4 \cdot 18 = 72$. Iz $2^n = 4$ sledi $n = 2$. 5. $c = \dfrac{4{,}5}{30^2} = \dfrac{4{,}5}{900} = 0{,}005$, model je $s = 0{,}005 \cdot v^2$. 6. Preizkus: $0{,}005 \cdot 90^2 = 40{,}5$ in $0{,}005 \cdot 120^2 = 72$. Model se ujema z vsemi meritvami, pri $v = 0$ pa smiselno da pot $0$. 7. Ocena: $0{,}005 \cdot 50^2 = 12{,}5$.« -/
theorem primer5 : (4.5:ℝ) / 30 = 0.15 ∧ (18:ℝ) / 60 = 0.3 ∧ (40.5:ℝ) / 90 = 0.45 ∧ (72:ℝ) / 120 = 0.6 ∧
    ((18:ℝ) - 4.5) / (60 - 30) = 0.45 ∧ (0.45:ℝ) * 30 - 9 = 4.5 ∧ (0.45:ℝ) * 60 - 9 = 18 ∧ (0.45:ℝ) * 90 - 9 = 31.5 ∧ (31.5:ℝ) ≠ 40.5 ∧
    (0.45:ℝ) * 10 - 9 = -4.5 ∧ (4:ℝ) * 4.5 = 18 ∧ (4:ℝ) * 18 = 72 ∧ (∀ n : ℤ, (2:ℝ) ^ n = 4 ↔ n = 2) ∧ (4.5:ℝ) / 30 ^ 2 = 4.5 / 900 ∧
    (4.5:ℝ) / 900 = 0.005 ∧ (0.005:ℝ) * 30 ^ 2 = 4.5 ∧ (0.005:ℝ) * 60 ^ 2 = 18 ∧ (0.005:ℝ) * 90 ^ 2 = 40.5 ∧
    (0.005:ℝ) * 120 ^ 2 = 72 ∧ (0.005:ℝ) * 0 ^ 2 = 0 ∧ (0.005:ℝ) * 50 ^ 2 = 12.5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, eksponent_iz_podvojitve, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num⟩
/-- Obrazci primera 5: s = k·v natanko tedaj, ko je količnik s/v enak k; pri s = c·vⁿ podvojena hitrost pomnoži pot z 2ⁿ; c = s/vⁿ.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-obrazci
besedilo: »Premo sorazmerje: stalen količnik $\dfrac{s}{v}$. Potenčni model $s = c \cdot v^n$: pri podvojeni hitrosti se pot pomnoži z $2^n$; $c = \dfrac{s}{v^n}$.« -/
theorem primer5_obrazci {v : ℝ} (hv : v ≠ 0) (s k c : ℝ) (n : ℤ) : (s = k * v ↔ s / v = k) ∧ c * (2 * v) ^ n = 2 ^ n * (c * v ^ n) ∧
    (s = c * v ^ n ↔ c = s / v ^ n) :=
  ⟨(div_eq_iff hv).symm, by rw [podvojitev_splosno]; ring, koeficient hv n c s⟩
example := primer5_obrazci (v := 30) (by norm_num) 4.5 0.15 0.005 2
/-- Primer 5, korak 1: količniki s/v so različni, zato nobeno premo sorazmerje s = k·v ne da vseh štirih meritev.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-kolicniki
besedilo: »Količniki $\dfrac{s}{v}$ so $\dfrac{4{,}5}{30} = 0{,}15$; $\dfrac{18}{60} = 0{,}3$; $\dfrac{40{,}5}{90} = 0{,}45$ in $\dfrac{72}{120} = 0{,}6$. Niso stalni, zato zavorna pot ni premo sorazmerna s hitrostjo.« -/
theorem primer5_kolicniki : (4.5:ℝ) / 30 = 0.15 ∧ (18:ℝ) / 60 = 0.3 ∧ (40.5:ℝ) / 90 = 0.45 ∧ (72:ℝ) / 120 = 0.6 ∧ ¬ ∃ k : ℝ,
    4.5 = k * 30 ∧ 18 = k * 60 ∧ 40.5 = k * 90 ∧ 72 = k * 120 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩; rintro ⟨k, h1, h2, -⟩; linarith
/-- Primer 5, korak 2: premica s = k·v + n gre skozi obe točki natanko pri k = 0,45 in n = −9.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-premica
besedilo: »Janova premica skozi $(30; 4{,}5)$ in $(60; 18)$ ima smerni koeficient $k = \dfrac{18 - 4{,}5}{60 - 30} = 0{,}45$, njen predpis je $s = 0{,}45 \cdot v - 9$.« -/
theorem primer5_premica (k n : ℝ) : ((18:ℝ) - 4.5) / (60 - 30) = 0.45 ∧ ((4.5 = k * 30 + n ∧ 18 = k * 60 + n) ↔ (k = 0.45 ∧ n = -9)) := by
  refine ⟨by norm_num, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩; rintro ⟨rfl, rfl⟩; norm_num
/-- Primer 5, korak 3: Janova premica da pri 90 pot 31,5 (izmerjeno 40,5), pri 10 pa negativno pot −4,5.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-zavrnitev
besedilo: »Preizkus pri $90\,\mathrm{km/h}$: $0{,}45 \cdot 90 - 9 = 31{,}5$, izmerili pa so $40{,}5\,\mathrm{m}$. Pri $10\,\mathrm{km/h}$ bi bila pot $0{,}45 \cdot 10 - 9 = -4{,}5$ metra, kar je nesmiselno. Linearni model zavrnemo.« -/
theorem primer5_zavrnitev : (0.45:ℝ) * 90 - 9 = 31.5 ∧ (31.5:ℝ) ≠ 40.5 ∧ (0.45:ℝ) * 10 - 9 = -4.5 ∧ (-4.5:ℝ) < 0 := by norm_num
/-- Primer 5, korak 5: iz para (30; 4,5) je pri n = 2 koeficient natanko c = 4,5/30² = 0,005.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-koeficient
besedilo: »$c = \dfrac{4{,}5}{30^2} = \dfrac{4{,}5}{900} = 0{,}005$, model je $s = 0{,}005 \cdot v^2$.« -/
theorem primer5_koeficient (c : ℝ) : (4.5 = c * 30 ^ 2 ↔ c = 0.005) ∧ (4.5:ℝ) / 30 ^ 2 = 4.5 / 900 ∧ (4.5:ℝ) / 900 = 0.005 := by
  refine ⟨⟨fun h => by linarith, ?_⟩, by norm_num, by norm_num⟩; rintro rfl; norm_num
/-- Primer 5, korak 6: model 0,005·v² da vse štiri izmerjene poti, pri v = 0 pa pot 0.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-preizkus
besedilo: »Preizkus: $0{,}005 \cdot 90^2 = 40{,}5$ in $0{,}005 \cdot 120^2 = 72$. Model se ujema z vsemi meritvami, pri $v = 0$ pa smiselno da pot $0$.« -/
theorem primer5_preizkus : (0.005:ℝ) * 90 ^ 2 = 40.5 ∧ (0.005:ℝ) * 120 ^ 2 = 72 ∧ (0.005:ℝ) * 30 ^ 2 = 4.5 ∧ (0.005:ℝ) * 60 ^ 2 = 18 ∧
    (0.005:ℝ) * 0 ^ 2 = 0 := by norm_num
/-- Primer 5, korak 7: ocena zavorne poti pri 50 km/h po modelu.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-ocena
besedilo: »Ocena: $0{,}005 \cdot 50^2 = 12{,}5$.« -/
theorem primer5_ocena : (0.005:ℝ) * 50 ^ 2 = 12.5 := by norm_num
/-- Primer 5, odgovor: z meritvami se ne ujemata ne s = k·v ne s = k·v + n (že prve tri meritve niso na isti premici); model da pri 50
km/h pot 12,5 m.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer5-odgovor
besedilo: »zavorna pot ni premo sorazmerna s hitrostjo, linearni model odpove. Model $s = 0{,}005 \cdot v^2$ da pri $50\,\mathrm{km/h}$ približno $12{,}5\,\mathrm{m}$.« -/
theorem primer5_odgovor : (¬ ∃ k : ℝ, 4.5 = k * 30 ∧ 18 = k * 60) ∧ (¬ ∃ k n : ℝ, 4.5 = k * 30 + n ∧ 18 = k * 60 + n ∧
    40.5 = k * 90 + n) ∧ (0.005:ℝ) * 50 ^ 2 = 12.5 := by
  refine ⟨?_, ?_, by norm_num⟩
  · rintro ⟨k, h1, h2⟩; linarith
  · rintro ⟨k, n, h1, h2, h3⟩; linarith

/-- Primer 6: f(x) = 2/(x − 1) − 1 = 2(x − 1)⁻¹ − 1. -/
noncomputable def f6 (x : ℝ) : ℝ := 2 / (x - 1) - 1
/-- Primer 6: f(x) = 2 · (x − 1)⁻¹ − 1; razteg (1, 1) → (1, 2), premik (1, 2) → (2, 1), središče (0, 0) → (1, −1); D_f = R \ {1}
(imenovalec je nič le pri x = 1); Z_f = R \ {−1}; ničla x = 3 (2/(x − 1) = 1, x − 1 = 2); f(0) = 2/(−1) − 1 = −3; f(−1) = −2, f(2) = 1,
f(5) = −0,5.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6
besedilo: »Faktor $2$ jo raztegne v smeri osi $y$: $(1, 1)$ preide v $(1, 2)$. Premik za $1$ v desno in za $1$ navzdol prestavi $(1, 2)$ v $(2, 1)$, središče $(0, 0)$ pa v $(1, -1)$. 3. Asimptoti imata enačbi $x = 1$ in $y = -1$. Zato je $D_f = \mathbb{R} \setminus \{1\}$. Ulomek $\frac{2}{x - 1}$ ni nikoli $0$, doseže pa vsa druga števila, zato je $Z_f = \mathbb{R} \setminus \{-1\}$. 4. Ničla je rešitev enačbe $\dfrac{2}{x - 1} = 1$: $x - 1 = 2$, torej $x = 3$. 5. Presečišče z osjo $y$: $f(0) = \dfrac{2}{-1} - 1 = -3$, točka $(0, -3)$. 6. Še nekaj točk: $f(-1) = -2$; $f(2) = 1$; $f(5) = -0{,}5$.« -/
theorem primer6 : (∀ x : ℝ, f6 x = 2 * (x - 1) ^ (-1:ℤ) - 1) ∧ (2 * (1:ℝ) = 2) ∧ ((1:ℝ) + 1 = 2 ∧ (2:ℝ) - 1 = 1) ∧ ((0:ℝ) + 1 = 1 ∧
    (0:ℝ) - 1 = -1) ∧ (∀ x : ℝ, x - 1 ≠ 0 ↔ x ≠ 1) ∧ f6 '' {x | x ≠ 1} = {y | y ≠ -1} ∧ (∀ x : ℝ,
    x ≠ 1 → (f6 x = 0 ↔ x = 3)) ∧ f6 0 = 2 / (-1) - 1 ∧ f6 0 = -3 ∧ f6 (-1) = -2 ∧ f6 2 = 1 ∧ f6 5 = -0.5 := by
  refine ⟨fun x => by simp [f6, zpow_neg, div_eq_mul_inv], by norm_num, by norm_num, by norm_num, fun x => by rw [Ne, sub_eq_zero], ?_,
    fun x hx => ?_, by simp [f6], by simp [f6]; norm_num, by simp [f6]; norm_num, by simp [f6]; norm_num, by simp [f6]; norm_num⟩
  · ext y; simp only [Set.mem_image, Set.mem_ofPred_eq]; constructor
    · rintro ⟨x, hx, rfl⟩ h; have : 2 / (x - 1) = 0 := by unfold f6 at h; linarith
      rcases div_eq_zero_iff.mp this with h1 | h1
      · norm_num at h1
      · exact hx (by linarith)
    · intro hy; have hy1 : y + 1 ≠ 0 := fun h => hy (by linarith)
      refine ⟨2 / (y + 1) + 1, fun h => ?_, ?_⟩
      · have : 2 / (y + 1) = 0 := by linarith
        rcases div_eq_zero_iff.mp this with h1 | h1
        · norm_num at h1
        · exact hy1 h1
      · unfold f6; rw [add_sub_cancel_right, div_div_eq_mul_div]; field_simp; ring
  · have hx1 : x - 1 ≠ 0 := sub_ne_zero.mpr hx; unfold f6; constructor
    · intro h; rw [sub_eq_zero, div_eq_one_iff_eq hx1] at h; linarith
    · rintro rfl; norm_num
example := (primer6.2.2.2.2.2.2.1) 3 (by norm_num)

/-- Primer 6, korak 7: f pada na (−∞, 1) in na (1, ∞), na vsem D_f pa ne: f(0) = −3 < f(2) = 1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-monotonost
besedilo: »Zato $f$ pada na $(-\infty, 1)$ in na $(1, \infty)$, na vsem $D_f$ pa ne: $f(0) = -3 < f(2) = 1$.« -/
theorem primer6_monotonost : StrictAntiOn f6 (Set.Iio 1) ∧ StrictAntiOn f6 (Set.Ioi 1) ∧ f6 0 < f6 2 := by
  refine ⟨fun a ha b hb hab => ?_, fun a ha b hb hab => ?_, by simp [f6]; norm_num⟩
  · simp only [Set.mem_Iio] at ha hb; unfold f6; have h1 : a - 1 < 0 := by linarith
    have h2 : b - 1 < 0 := by linarith
    have h1' : a - 1 ≠ 0 := h1.ne; have h2' : b - 1 ≠ 0 := h2.ne
    have e : 2 / (b - 1) - 2 / (a - 1) = 2 * (a - b) / ((b - 1) * (a - 1)) := by field_simp; ring
    have : 2 * (a - b) / ((b - 1) * (a - 1)) < 0 := div_neg_of_neg_of_pos (by linarith) (by nlinarith); linarith
  · simp only [Set.mem_Ioi] at ha hb; unfold f6
    have : 2 / (b - 1) < 2 / (a - 1) := div_lt_div_of_pos_left (by norm_num) (by linarith) (by linarith); linarith
/-- Primer 6 in RACUN: f(x) → −1, ko x → ∞ (asimptota y = −1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-limita
besedilo: »Asimptoti imata enačbi $x = 1$ in $y = -1$.« -/
theorem primer6_limita : Tendsto f6 atTop (𝓝 (-1)) := by
  have h1 : Tendsto (fun x : ℝ => x - 1) atTop atTop := tendsto_atTop_add_const_right _ (-1) tendsto_id
  have h2 : Tendsto (fun x : ℝ => 2 * (x - 1)⁻¹) atTop (𝓝 (2 * 0)) := (tendsto_inv_atTop_zero.comp h1).const_mul 2
  have h3 := h2.sub_const 1; simp only [mul_zero, zero_sub] at h3; refine h3.congr (fun x => ?_); simp [f6, div_eq_mul_inv]
/-- Primer 6: asimptota x = 1 – ko gre x z desne proti 1, f(x) raste čez vse meje.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-asimptota-x
besedilo: »Asimptoti imata enačbi $x = 1$ in $y = -1$.« -/
theorem primer6_asimptota_x : Tendsto f6 (𝓝[>] 1) atTop := by
  have h1 : Tendsto (fun x : ℝ => x - 1) (𝓝[>] 1) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun x : ℝ => x - 1) (𝓝 1) (𝓝 (1 - 1)) := (continuous_id.sub continuous_const).tendsto 1
      rw [sub_self] at this; exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx; exact sub_pos.mpr hx
  have h2 := Tendsto.const_mul_atTop (show (0:ℝ) < 2 by norm_num) h1.inv_tendsto_nhdsGT_zero
  have h3 := tendsto_atTop_add_const_right _ (-1) h2; refine h3.congr (fun x => ?_); simp [f6, div_eq_mul_inv]; ring
/-- Primer 6: f(x) → −1 tudi, ko x → −∞.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-limita-minus
besedilo: »Asimptoti imata enačbi $x = 1$ in $y = -1$.« -/
theorem primer6_limita_minus : Tendsto f6 atBot (𝓝 (-1)) := by
  have h1 : Tendsto (fun x : ℝ => x - 1) atBot atBot := tendsto_atBot_add_const_right _ (-1) tendsto_id
  have h2 : Tendsto (fun x : ℝ => 2 * (x - 1)⁻¹) atBot (𝓝 (2 * 0)) := (tendsto_inv_atBot_zero.comp h1).const_mul 2
  have h3 := h2.sub_const 1; simp only [mul_zero, zero_sub] at h3; refine h3.congr (fun x => ?_); simp [f6, div_eq_mul_inv]
/-- Primer 6: asimptota x = 1 – ko gre x z leve proti 1, gre f(x) proti −∞.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-asimptota-x-leve
besedilo: »Asimptoti imata enačbi $x = 1$ in $y = -1$.« -/
theorem primer6_asimptota_x_leve : Tendsto f6 (𝓝[<] 1) atBot := by
  have h1 : Tendsto (fun x : ℝ => x - 1) (𝓝[<] 1) (𝓝[<] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun x : ℝ => x - 1) (𝓝 1) (𝓝 (1 - 1)) := (continuous_id.sub continuous_const).tendsto 1
      rw [sub_self] at this; exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx; exact sub_neg.mpr hx
  have h2 := Tendsto.const_mul_atBot (show (0:ℝ) < 2 by norm_num) h1.inv_tendsto_nhdsLT_zero
  have h3 := tendsto_atBot_add_const_right _ (-1) h2; refine h3.congr (fun x => ?_); simp [f6, div_eq_mul_inv]; ring

/-- Obrazec primera 6: graf a(x − p)ⁿ + q je graf xⁿ, raztegnjen za a v smeri osi y in premaknjen za (p, q); isto velja za x⁻ⁿ (brez x =
0 oziroma x = p), kjer sta pri a ≠ 0 in n ≥ 1 asimptoti x = p in y = q.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-obrazec
besedilo: »Graf $y = a \cdot (x - p)^n + q$: graf $x^n$ raztegnemo s faktorjem $a$ v smeri osi $y$ ter premaknemo za $p$ v desno in za $q$ navzgor; pri negativnem $n$ imata asimptoti enačbi $x = p$ in $y = q$.« -/
theorem primer6_obrazec {a : ℝ} (ha : a ≠ 0) (p q : ℝ) {n : ℕ} (hn : n ≠ 0) :
    graf univ (fun x => a * (x - p) ^ n + q) = premik p q '' (raztegY a '' graf univ (fun x => x ^ n)) ∧
    graf {x | x ≠ p} (fun x => a * (x - p) ^ (-(n:ℤ)) + q) = premik p q '' (raztegY a '' graf {x | x ≠ 0} (fun x => x ^ (-(n:ℤ)))) ∧
    AsimX (fun x => a * (x - p) ^ (-(n:ℤ)) + q) p ∧ AsimY (fun x => a * (x - p) ^ (-(n:ℤ)) + q) q := by
  refine ⟨?_, ?_, asimptoti ha p q hn⟩
  · simpa using slika univ (fun x => x ^ n) a p q
  · have h := slika {x | x ≠ 0} (fun x => x ^ (-(n:ℤ))) a p q
    simpa only [Set.mem_ofPred_eq, sub_ne_zero] using h
example := primer6_obrazec (a := 2) (by norm_num) 1 (-1) (n := 1) (by norm_num)
/-- Primer 6, korak 1: točke grafa y = x⁻¹ (x ≠ 0) ležijo v 1. kvadrantu (x > 0, y > 0) ali v 3. (x < 0, y < 0), v vsakem je veja.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-osnovni
besedilo: »Osnovni graf je hiperbola $y = x^{-1}$ z vejama v 1. in 3. kvadrantu.« -/
theorem primer6_osnovni : (∀ x : ℝ, 0 < x → 0 < x ^ (-1:ℤ)) ∧ (∀ x : ℝ, x < 0 → x ^ (-1:ℤ) < 0) ∧ ∀ x : ℝ, x ^ (-1:ℤ) = 1 / x := by
  refine ⟨fun x h => by rw [zpow_neg_one]; exact inv_pos.mpr h, fun x h => by rw [zpow_neg_one]; exact inv_lt_zero.mpr h, by simp⟩
example := (primer6_osnovni.1) 2 (by norm_num)
example := (primer6_osnovni.2.1) (-2) (by norm_num)
/-- Primer 6, korak 4: za x ≠ 1 je f(x) = 0 natanko, ko je 2/(x − 1) = 1, to je x − 1 = 2, to je x = 3.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-nicla
besedilo: »Ničla je rešitev enačbe $\dfrac{2}{x - 1} = 1$: $x - 1 = 2$, torej $x = 3$.« -/
theorem primer6_nicla {x : ℝ} (hx : x ≠ 1) : (f6 x = 0 ↔ 2 / (x - 1) = 1) ∧ (2 / (x - 1) = 1 ↔ x - 1 = 2) ∧ (x - 1 = 2 ↔ x = 3) := by
  refine ⟨by unfold f6; exact sub_eq_zero, ?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [div_eq_one_iff_eq (sub_ne_zero.mpr hx)]; exact eq_comm
example := primer6_nicla (x := 3) (by norm_num)
/-- Primer 6, korak 5: f(0) = −3, točka (0, −3) je na grafu in je edina njegova točka na osi y.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-os-y
besedilo: »Presečišče z osjo $y$: $f(0) = \dfrac{2}{-1} - 1 = -3$, točka $(0, -3)$.« -/
theorem primer6_os_y : f6 0 = 2 / (-1) - 1 ∧ f6 0 = -3 ∧ ∀ y : ℝ, ((0, y) ∈ graf {x | x ≠ 1} f6 ↔ y = -3) := by
  have h : f6 0 = -3 := by simp [f6]; norm_num
  refine ⟨by simp [f6], h, fun y => ?_⟩; simp [graf, h]
/-- Primer 6, korak 6: tri točke grafa.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-tocke
besedilo: »Še nekaj točk: $f(-1) = -2$; $f(2) = 1$; $f(5) = -0{,}5$.« -/
theorem primer6_tocke : f6 (-1) = -2 ∧ f6 2 = 1 ∧ f6 5 = -0.5 := by unfold f6; norm_num
/-- Primer 6, odgovor: graf je raztegnjena in premaknjena hiperbola 1/x, (1, −1) je njegovo središče simetrije, asimptoti x = 1 in y =
−1, D_f, Z_f, ničla, presečišče z osjo y in padanje na (−∞, 1) in (1, ∞).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#primer6-odgovor
besedilo: »Odgovor: hiperbola s središčem $(1, -1)$ in asimptotama $x = 1$, $y = -1$; $D_f = \mathbb{R} \setminus \{1\}$, $Z_f = \mathbb{R} \setminus \{-1\}$, ničla $x = 3$, presečišče z osjo $y$ je $(0, -3)$, funkcija pada na obeh intervalih.« -/
theorem primer6_odgovor : graf {x | x ≠ 1} f6 = premik 1 (-1) '' (raztegY 2 '' graf {x | x ≠ 0} (fun x => 1 / x)) ∧ (∀ t : ℝ,
    f6 (1 + t) + f6 (1 - t) = 2 * (-1)) ∧ AsimX f6 1 ∧ AsimY f6 (-1) ∧ {x : ℝ | x - 1 ≠ 0} = {1}ᶜ ∧ f6 '' {x | x ≠ 1} = {y | y ≠ -1} ∧
    {x | x ≠ 1 ∧ f6 x = 0} = {3} ∧ f6 0 = -3 ∧ StrictAntiOn f6 (Iio 1) ∧ StrictAntiOn f6 (Ioi 1) := by
  have e : (fun x : ℝ => 2 * (x - 1) ^ (-((1:ℕ):ℤ)) + -1) = f6 := by funext x; rw [primer6.1]; norm_num [sub_eq_add_neg]
  obtain ⟨-, g, u, v⟩ := primer6_obrazec (a := 2) (by norm_num) 1 (-1) (n := 1) (by norm_num); rw [e] at g u v
  refine ⟨by simpa using g, fun t => ?_, u, v, by ext x; simp [sub_eq_zero], primer6.2.2.2.2.2.1, ?_, primer6_os_y.2.1,
    primer6_monotonost.1, primer6_monotonost.2.1⟩
  · unfold f6; rw [show 1 + t - 1 = t by ring, show 1 - t - 1 = -t by ring, div_neg]; ring
  · ext x; constructor
    · rintro ⟨h, h0⟩; exact (primer6.2.2.2.2.2.2.1 x h).mp h0
    · rintro rfl; exact ⟨by norm_num, by unfold f6; norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: 2⁻² = 1/4 (ne −4), x⁻² > 0 za x ≠ 0; pri lihem n je (−1)ⁿ = −1; √9 = 3 ≠ −3; ∛(−8) = −2; dvakrat daljši rob da 2³ =
8-krat večjo prostornino; pri podvojeni prostornini rob zraste za ∛2 ≈ 1,26.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#pogoste-napake
besedilo: »Negativni eksponent pomeni obratno vrednost: $2^{-2} = \frac{1}{4}$. Graf $x^{-2}$ leži v celoti nad osjo $x$. - **»Vsi grafi gredo skozi $(-1, 1)$.«** To velja le za sode eksponente. Pri lihem $n$ je $(-1)^n = -1$, graf gre skozi $(-1, -1)$. Pred risanjem preveri parnost eksponenta. - **»$\sqrt{x^2} = x$« (napačno).** Za $x = -3$ dobimo $\sqrt{9} = 3$, ne $-3$. Koren je inverz le desne polovice parabole, zato $\sqrt{x^2} = |x|$. - **»$\sqrt[3]{-8}$ ne obstaja.«** Prepoved negativnih števil velja za korene sode stopnje. Liha potenca je injektivna na vsem $\mathbb{R}$, zato $\sqrt[3]{-8} = -2$. - **»Dvakrat večji rob, dvakrat več lesa.«** Prostornina raste s tretjo potenco: dvakrat daljši rob da $2^3 = 8$-krat večjo prostornino. Obratno pri podvojeni prostornini rob zraste le za faktor $\sqrt[3]{2} \approx 1{,}26$.« -/
theorem pogoste_napake : (2:ℝ) ^ (-2:ℤ) = 1 / 4 ∧ (2:ℝ) ^ (-2:ℤ) ≠ -4 ∧ (∀ x : ℝ, x ≠ 0 → 0 < x ^ (-2:ℤ)) ∧ (-1:ℝ) ^ 3 = -1 ∧
    √((-3:ℝ) ^ 2) = 3 ∧ koren 3 (-8) = -2 ∧ (2:ℝ) ^ 3 = 8 ∧ 1.255 < koren 3 2 ∧ koren 3 2 < 1.265 := by
  obtain ⟨c, d⟩ := koren_med (n := 3) (a := 2) (lo := 1.255) (hi := 1.265) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num, by norm_num, fun x hx => (negativni_sod (n := 2) even_two).2.1 x hx, by norm_num,
    by rw [show ((-3:ℝ)) ^ 2 = 3 ^ 2 by norm_num]; exact sqrt_kv (by norm_num), kubicni_inverz.2.2.2, by norm_num, c, d⟩

example := (pogoste_napake.2.2.1) 2 (by norm_num)
/-- Napaka »x⁻² je negativno«: negativni eksponent da obratno vrednost, 2⁻² = 1/4 (ne −4), graf x⁻² (x ≠ 0) je nad osjo x.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#napaka-minus
besedilo: »Negativni eksponent pomeni obratno vrednost: $2^{-2} = \frac{1}{4}$. Graf $x^{-2}$ leži v celoti nad osjo $x$.« -/
theorem napaka_minus : (∀ (x : ℝ) (n : ℕ), x ^ (-(n:ℤ)) = (x ^ n)⁻¹) ∧ (2:ℝ) ^ (-2:ℤ) = 1 / 4 ∧ (2:ℝ) ^ (-2:ℤ) ≠ -4 ∧
    ∀ t ∈ graf {x | x ≠ 0} (fun x => x ^ (-2:ℤ)), 0 < t.2 := by
  refine ⟨fun x n => by rw [zpow_neg, zpow_natCast], by norm_num, by norm_num, ?_⟩; rintro ⟨x, y⟩ ⟨hx, hy⟩
  have h' : y = x ^ (-2:ℤ) := hy; change 0 < y; rw [h']; exact (negativni_sod (n := 2) even_two).2.1 x hx
example := (napaka_minus.2.2.2) (2, 1 / 4) ⟨by norm_num, by norm_num⟩
/-- Napaka »vsi grafi gredo skozi (−1, 1)«: (−1, 1) je na grafu xⁿ natanko pri sodem n; pri lihem n je na grafu (−1, −1).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#napaka-minus-ena
besedilo: »To velja le za sode eksponente. Pri lihem $n$ je $(-1)^n = -1$, graf gre skozi $(-1, -1)$.« -/
theorem napaka_minus_ena (n : ℕ) : ((-1, 1) ∈ graf univ (fun x => x ^ n) ↔ Even n) ∧ (Odd n → (-1:ℝ) ^ n = -1 ∧ (-1,
    -1) ∈ graf univ (fun x => x ^ n)) := by
  refine ⟨?_, fun h => ⟨h.neg_one_pow, mem_univ _, h.neg_one_pow.symm⟩⟩; rw [← neg_one_pow_eq_one_iff_even (R := ℝ) (by norm_num)]
  exact ⟨fun h => h.2.symm, fun h => ⟨mem_univ _, h.symm⟩⟩
example := (napaka_minus_ena 3).2 ⟨1, rfl⟩
/-- Napaka »√(x²) = x«: pri x = −3 dobimo 3, ne −3; enakost √(x²) = x velja natanko za x ≥ 0, za vse x pa √(x²) = |x|.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#napaka-koren-kvadrata
besedilo: »Za $x = -3$ dobimo $\sqrt{9} = 3$, ne $-3$. Koren je inverz le desne polovice parabole, zato $\sqrt{x^2} = |x|$.« -/
theorem napaka_koren_kvadrata : √((-3:ℝ) ^ 2) = √9 ∧ √(9:ℝ) = 3 ∧ √((-3:ℝ) ^ 2) ≠ -3 ∧ (∀ x : ℝ, √(x ^ 2) = x ↔ 0 ≤ x) ∧ ∀ x : ℝ,
    √(x ^ 2) = |x| := by
  have h : √(9:ℝ) = 3 := by rw [show (9:ℝ) = 3 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
  have h' : √((-3:ℝ) ^ 2) = √9 := by norm_num
  exact ⟨h', h, by rw [h', h]; norm_num, fun x => by rw [koren_kvadrata]; exact abs_eq_self, koren_kvadrata⟩
/-- Napaka »∛(−8) ne obstaja«: pri sodem n negativno število ni n-ta potenca; pri lihem n je xⁿ injektivna na ℝ; ∛(−8) = −2.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#napaka-kubicni
besedilo: »Prepoved negativnih števil velja za korene sode stopnje. Liha potenca je injektivna na vsem $\mathbb{R}$, zato $\sqrt[3]{-8} = -2$.« -/
theorem napaka_kubicni (n : ℕ) : (Even n → ∀ a : ℝ, a < 0 → ¬ ∃ b : ℝ, b ^ n = a) ∧ (Odd n → Function.Injective (fun x : ℝ => x ^ n)) ∧
    koren 3 (-8) = -2 := by
  refine ⟨fun h a ha => ?_, fun h => h.strictMono_pow.injective, kubicni_inverz.2.2.2⟩
  rintro ⟨b, rfl⟩; exact absurd (h.pow_nonneg b) (not_le.mpr ha)
example := (napaka_kubicni 2).1 even_two (-8) (by norm_num)
example := (napaka_kubicni 3).2.1 ⟨1, rfl⟩
/-- Napaka »dvakrat večji rob, dvakrat več lesa«: (2a)³ = 8a³; dvakratna prostornina da rob, daljši za faktor ∛2 ≈ 1,26.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#napaka-rob
besedilo: »Prostornina raste s tretjo potenco: dvakrat daljši rob da $2^3 = 8$-krat večjo prostornino. Obratno pri podvojeni prostornini rob zraste le za faktor $\sqrt[3]{2} \approx 1{,}26$.« -/
theorem napaka_rob (a V : ℝ) (hV : 0 ≤ V) : (2 * a) ^ 3 = 2 ^ 3 * a ^ 3 ∧ (2:ℝ) ^ 3 = 8 ∧ koren 3 (2 * V) = koren 3 2 * koren 3 V ∧
    1.255 < koren 3 2 ∧ koren 3 2 < 1.265 :=
  ⟨by ring, by norm_num, koren_dvakrat hV, primer3_razmerje.2.1, primer3_razmerje.2.2.1⟩
example := napaka_rob 1 0.5 (by norm_num)

/-! ## Povzetek, na pamet, pri risanju in pogoste pasti -/

/-- Povzetek, negativni eksponent: imenovalec xⁿ je 0 le pri x = 0, asimptoti funkcije x⁻ⁿ (n ≥ 1) sta x = 0 in y = 0.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#povzetek-negativni
besedilo: »$D_f = \mathbb{R} \setminus \{0\}$, graf je hiperbola z asimptotama $x = 0$ in $y = 0$.« -/
theorem povzetek_negativni {n : ℕ} (hn : n ≠ 0) : {x : ℝ | x ^ n ≠ 0} = {0}ᶜ ∧ AsimX (fun x => x ^ (-(n:ℤ))) 0 ∧
    AsimY (fun x => x ^ (-(n:ℤ))) 0 := by
  refine ⟨by ext x; simp [hn], ?_⟩
  simpa using asimptoti (a := 1) one_ne_zero 0 0 hn
example := povzetek_negativni (n := 1) (by norm_num)
/-- Povzetek, koren: na [0, ∞) sta xⁿ in ⁿ√x inverzni (n ≥ 1), graf korena je zrcalna slika grafa xⁿ čez y = x.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#povzetek-koren
besedilo: »**Koren** $\sqrt[n]{x}$ je inverz od $x^n$; graf zrcalimo čez $y = x$.« -/
theorem povzetek_koren {n : ℕ} (hn : n ≠ 0) : (∀ x : ℝ, 0 ≤ x → koren n (x ^ n) = x ∧ koren n x ^ n = x) ∧
    graf (Ici 0) (koren n) = zrcali '' graf (Ici 0) (fun x => x ^ n) ∧ (Odd n → graf univ (koren n) = zrcali '' graf univ (fun x => x ^ n)) :=
  ⟨(splosno_inverz n hn).2.2.1, (zrcalo_korena hn).2, (zrcalo_korena hn).1⟩
example := (povzetek_koren (n := 3) (by norm_num)).1 2 (by norm_num)
example := (povzetek_koren (n := 3) (by norm_num)).2.2 ⟨1, rfl⟩
/-- Povzetek, D korena: pri lihem n ima vsako realno število n-ti koren; pri sodem n ≥ 1 ga imajo natanko x ≥ 0, xⁿ pa je injektivna na
[0, ∞), na ℝ ne.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#povzetek-koren-d
besedilo: »Lihi $n$: $D = \mathbb{R}$. Sodi $n$: le za $x \ge 0$, potenco zožimo na $[0, \infty)$.« -/
theorem povzetek_koren_d {n : ℕ} (hn : n ≠ 0) : (Odd n → ∀ x : ℝ, ∃ y : ℝ, y ^ n = x) ∧ (Even n → (∀ x : ℝ, (∃ y : ℝ, y ^ n = x) ↔ 0 ≤ x) ∧
    ¬ Function.Injective (fun x : ℝ => x ^ n)) ∧ InjOn (fun x : ℝ => x ^ n) (Ici 0) := by
  refine ⟨fun h x => ⟨_, koren_lih_pot h x⟩, fun h => ⟨fun x => ⟨?_, fun hx => ⟨_, koren_pot hn hx⟩⟩, (sod_ni_injektivna h).2⟩,
    (pow_left_strictMonoOn₀ hn).injOn⟩
  rintro ⟨y, rfl⟩; exact h.pow_nonneg y
example := (povzetek_koren_d (n := 3) (by norm_num)).1 ⟨1, rfl⟩
example := (povzetek_koren_d (n := 2) (by norm_num)).2.1 even_two
/-- Na pamet: √(x²) = |x|; to je x za x ≥ 0 in −x za x ≤ 0.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#povzetek-abs
besedilo: »$$\sqrt{x^2} = |x|$$« -/
theorem povzetek_abs (x : ℝ) : √(x ^ 2) = |x| ∧ (0 ≤ x → √(x ^ 2) = x) ∧ (x ≤ 0 → √(x ^ 2) = -x) :=
  ⟨koren_kvadrata x, fun h => by rw [koren_kvadrata, abs_of_nonneg h], fun h => by rw [koren_kvadrata, abs_of_nonpos h]⟩
example := (povzetek_abs 3).2.1 (by norm_num)
example := (povzetek_abs (-3)).2.2 (by norm_num)
/-- Povzetek, modeliranje: V = a³ in a = ∛V sta inverzni zvezi (za vsak a in V velja ena natanko tedaj kot druga).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#povzetek-kocka
besedilo: »Pri modeliranju: $V = a^3$ ima inverz $a = \sqrt[3]{V}$.« -/
theorem povzetek_kocka : (∀ V a : ℝ, V = a ^ 3 ↔ a = koren 3 V) ∧ Function.LeftInverse (koren 3) (fun a : ℝ => a ^ 3) :=
  ⟨primer3_obrazec, primer2_obrazec.1⟩
/-- Povzetek, model y = c·xⁿ: pri x ≠ 0 je y/xⁿ = c, podvojeni x pomnoži y z 2ⁿ.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#povzetek-model
besedilo: »**Model** $y = c \cdot x^n$: količnik $\frac{y}{x^n}$ je stalen, podvojeni $x$ pomnoži $y$ z $2^n$.« -/
theorem povzetek_model {x : ℝ} (hx : x ≠ 0) (c : ℝ) (n : ℤ) : c * x ^ n / x ^ n = c ∧ c * (2 * x) ^ n = 2 ^ n * (c * x ^ n) :=
  ⟨mul_div_cancel_right₀ c (zpow_ne_zero n hx), by rw [podvojitev_splosno]; ring⟩
example := povzetek_model (x := 3) (by norm_num) 0.6 3
/-- Povzetek: pri c ≠ 0 je y = c·xⁿ (n cel, x > 0) premo sorazmerje y = k·x natanko tedaj, ko je n = 1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#povzetek-premo
besedilo: »Premo sorazmerje ima $n = 1$.« -/
theorem povzetek_premo {c : ℝ} (hc : c ≠ 0) (n : ℤ) : (∃ k : ℝ, ∀ x : ℝ, 0 < x → c * x ^ n = k * x) ↔ n = 1 := by
  constructor
  · rintro ⟨k, h⟩; have h1 := h 1 one_pos; have h2 := h 2 two_pos; rw [one_zpow, mul_one, mul_one] at h1; rw [← h1] at h2
    have h3 : (2:ℝ) ^ n = 2 ^ (1:ℤ) := by rw [zpow_one]; exact mul_left_cancel₀ hc h2
    exact (zpow_right_inj₀ (by norm_num) (by norm_num)).mp h3
  · rintro rfl; exact ⟨c, fun x _ => by rw [zpow_one]⟩
example := povzetek_premo (c := 0.15) (by norm_num) 1
/-- Na pamet: pri lihem n sta xⁿ in ⁿ√x inverzni na ℝ, pri sodem n ≥ 1 za x ≥ 0 (za x < 0 n-tega korena ni).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#pamet-koren
besedilo: »$\sqrt[n]{x}$ je inverz od $x^n$; pri sodem $n$ le za $x \ge 0$« -/
theorem pamet_koren {n : ℕ} (hn : n ≠ 0) : (Odd n → ∀ x y : ℝ, y = koren n x ↔ y ^ n = x) ∧ (Even n → (∀ x y : ℝ,
    0 ≤ x → 0 ≤ y → (y = koren n x ↔ y ^ n = x)) ∧ ∀ x : ℝ, x < 0 → ¬ ∃ y : ℝ, y ^ n = x) := by
  refine ⟨fun h x y => (koren_lih h x y).symm, fun h => ⟨fun x y hx hy => ⟨?_, fun e => (koren_eq hn hy e).symm⟩, (napaka_kubicni n).1 h⟩⟩
  rintro rfl; exact koren_pot hn hx
example := (pamet_koren (n := 3) (by norm_num)).1 ⟨1, rfl⟩
example := ((pamet_koren (n := 2) (by norm_num)).2 even_two).1 9 3 (by norm_num) (by norm_num)
example := ((pamet_koren (n := 2) (by norm_num)).2 even_two).2 (-9) (by norm_num)
/-- Na pamet: √(x²) = |x| za vsak x; z x se ujema natanko pri x ≥ 0.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#pamet-abs
besedilo: »$\sqrt{x^2} = |x|$ (na pamet)« -/
theorem pamet_abs (x : ℝ) : √(x ^ 2) = |x| ∧ (√(x ^ 2) = x ↔ 0 ≤ x) := ⟨koren_kvadrata x, napaka_koren_kvadrata.2.2.2.1 x⟩
/-- Na pamet: točka (0, 0) grafa a·xⁿ (n ≥ 1) s premikom preide v (p, q), ki je na grafu a(x − p)ⁿ + q.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#pamet-premik
besedilo: »$y = a \cdot (x - p)^n + q$: $(0, 0)$ preide v $(p, q)$ (na pamet)« -/
theorem pamet_premik (a p q : ℝ) {n : ℕ} (hn : n ≠ 0) : (0, 0) ∈ graf univ (fun x => a * x ^ n) ∧ premik p q (0, 0) = (p, q) ∧ (p,
    q) ∈ graf univ (fun x => a * (x - p) ^ n + q) := by
  refine ⟨⟨mem_univ _, by simp [hn]⟩, by simp [premik], mem_univ _, ?_⟩; exact (premik_tocka a p q hn).symm
example := pamet_premik 2 1 (-1) (n := 3) (by norm_num)
/-- Na pamet: y(2x) = 2ⁿ·y(x) za y(x) = c·xⁿ; tako je, recimo, faktor 8 pri n = 3 in 1/4 pri n = −2.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#pamet-podvojitev
besedilo: »$y = c \cdot x^n$: podvojeni $x$ pomnoži $y$ z $2^n$ (na pamet)« -/
theorem pamet_podvojitev (c x : ℝ) (n : ℤ) : c * (2 * x) ^ n = 2 ^ n * (c * x ^ n) ∧ (2:ℝ) ^ (3:ℤ) = 8 ∧ (2:ℝ) ^ (-2:ℤ) = 1 / 4 :=
  ⟨by rw [podvojitev_splosno]; ring, by norm_num, by norm_num⟩
/-- Risanje: pri celem m < 0 in a ≠ 0 ima a(x − p)ᵐ + q asimptoti x = p in y = q.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#risanje-asimptoti
besedilo: »Pri $n < 0$ vriši asimptoti $x = p$ in $y = q$.« -/
theorem risanje_asimptoti {a : ℝ} (ha : a ≠ 0) (p q : ℝ) {m : ℤ} (hm : m < 0) :
    AsimX (fun x => a * (x - p) ^ m + q) p ∧ AsimY (fun x => a * (x - p) ^ m + q) q := asimptoti_celi ha p q hm
example := risanje_asimptoti (a := 1) (by norm_num) 1 2 (m := -2) (by norm_num)
/-- Past: 2⁻² je obratna vrednost števila 2², ne nasprotna.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#past-minus
besedilo: »$2^{-2} = \frac{1}{4}$, ne $-4$: negativni eksponent da obratno vrednost.« -/
theorem past_minus : (2:ℝ) ^ (-2:ℤ) = 1 / 4 ∧ (2:ℝ) ^ (-2:ℤ) ≠ -4 ∧ ∀ (x : ℝ) (n : ℤ), x ^ (-n) = (x ^ n)⁻¹ :=
  ⟨by norm_num, by norm_num, fun x n => zpow_neg x n⟩
/-- Past: √(x²) je |x|, ki pri x = −3 ni x; ∛(−8) = −2, ker je (−2)³ = −8.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#past-koren
besedilo: »$\sqrt{x^2} = |x|$, ne $x$; $\sqrt[3]{-8} = -2$ obstaja.« -/
theorem past_koren : (∀ x : ℝ, √(x ^ 2) = |x|) ∧ √((-3:ℝ) ^ 2) ≠ -3 ∧ koren 3 (-8) = -2 ∧ (-2:ℝ) ^ 3 = -8 :=
  ⟨koren_kvadrata, napaka_koren_kvadrata.2.2.1, kubicni_inverz.2.2.2, by norm_num⟩

/-! ## Za maturo -/

/-- Naloga 1: g(x) = (x − 1)⁻² + 2 = 1/(x − 1)² + 2. -/
noncomputable def g1 (x : ℝ) : ℝ := (x - 1) ^ (-2:ℤ) + 2
/-- Naloga 1: g(x) = 1/(x − 1)² + 2; D_g = R \ {1}; zaloga x⁻² je (0, ∞), Z_g = (2, ∞).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura1
besedilo: »Odgovor: $D_g = \mathbb{R} \setminus \{1\}$, $Z_g = (2, \infty)$« -/
theorem matura1 : (∀ x : ℝ, g1 x = 1 / (x - 1) ^ 2 + 2) ∧ (∀ x : ℝ, (x - 1) ^ 2 ≠ 0 ↔ x ≠ 1) ∧
    (fun x : ℝ => x ^ (-2:ℤ)) '' {x | x ≠ 0} = Set.Ioi 0 ∧ g1 '' {x | x ≠ 1} = Set.Ioi 2 := by
  have hg : ∀ x : ℝ, g1 x = 1 / (x - 1) ^ 2 + 2 := fun x => by unfold g1; simp [zpow_neg, one_div]
  refine ⟨hg, fun x => by rw [Ne, pow_eq_zero_iff (by norm_num), sub_eq_zero], ?_, ?_⟩
  · ext y; simp only [Set.mem_image, Set.mem_ofPred_eq, Set.mem_Ioi]; constructor
    · rintro ⟨x, hx, rfl⟩; exact (negativni_sod (n := 2) even_two).2.1 x hx
    · intro hy; refine ⟨√(1 / y), by positivity, ?_⟩
      rw [show (-2:ℤ) = -((2:ℕ):ℤ) by norm_num, negativni, Real.sq_sqrt (by positivity)]; field_simp
  · ext y; simp only [Set.mem_image, Set.mem_ofPred_eq, Set.mem_Ioi]; constructor
    · rintro ⟨x, hx, rfl⟩; rw [hg]
      have : 0 < (x - 1) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 (sub_ne_zero.mpr hx)))
      have : 0 < 1 / (x - 1) ^ 2 := by positivity
      linarith
    · intro hy; have hy2 : 0 < y - 2 := by linarith
      refine ⟨√(1 / (y - 2)) + 1, ?_, ?_⟩
      · have : 0 < √(1 / (y - 2)) := by positivity
        intro h; linarith
      · rw [hg, add_sub_cancel_right, Real.sq_sqrt (by positivity)]; field_simp; ring
/-- Naloga 1 in RACUN: asimptoti x = 1 in y = 2: g(x) → 2, ko x → ∞ in ko x → −∞, in g(x) → ∞, ko x → 1; asimptoti x⁻² sta x = 0 in y =
0.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura1-asimptoti
besedilo: »Asimptoti funkcije $y = x^{-2}$ sta $x = 0$ in $y = 0$; po premiku sta to premici $x = 1$ in $y = 2$.« -/
theorem matura1_asimptoti : Tendsto g1 atTop (𝓝 2) ∧ Tendsto g1 (𝓝[≠] 1) atTop ∧ Tendsto g1 atBot (𝓝 2) ∧
    AsimX (fun x => x ^ (-2:ℤ)) 0 ∧ AsimY (fun x => x ^ (-2:ℤ)) 0 := by
  have k1 := (asimptoti_celi (a := 1) one_ne_zero 1 2 (m := -2) (by norm_num)).2.2
  have k2 := asimptoti_celi (a := 1) one_ne_zero 0 0 (m := -2) (by norm_num); simp only [one_mul, sub_zero, add_zero] at k1 k2
  have hg : ∀ x : ℝ, g1 x = ((x - 1) ^ 2)⁻¹ + 2 := fun x => by unfold g1; rw [zpow_neg]; norm_num
  refine ⟨?_, ?_, k1, k2⟩
  · have h1 : Tendsto (fun x : ℝ => x - 1) atTop atTop := tendsto_atTop_add_const_right _ (-1) tendsto_id
    have h2 : Tendsto (fun x : ℝ => ((x - 1) ^ 2)⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop (by norm_num)).comp h1)
    have h3 := h2.add_const 2; rw [zero_add] at h3; exact h3.congr (fun x => (hg x).symm)
  · have h1 : Tendsto (fun x : ℝ => (x - 1) ^ 2) (𝓝[≠] 1) (𝓝[>] 0) := by
      apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
      · have : Tendsto (fun x : ℝ => (x - 1) ^ 2) (𝓝 1) (𝓝 ((1 - 1) ^ 2)) := ((continuous_id.sub continuous_const).pow 2).tendsto 1
        rw [sub_self, zero_pow (by norm_num)] at this; exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with x hx
        have : x - 1 ≠ 0 := sub_ne_zero.mpr hx; exact lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 this))
    have h2 := tendsto_atTop_add_const_right _ 2 h1.inv_tendsto_nhdsGT_zero; exact h2.congr (fun x => (hg x).symm)
/-- Naloga 1, korak 1: g(x) = 1/(x − 1)² + 2, graf g je graf x⁻², premaknjen za 1 v desno in 2 navzgor.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura1-premik
besedilo: »$g(x) = \dfrac{1}{(x - 1)^2} + 2$; graf funkcije $g$ je graf funkcije $y = x^{-2}$, premaknjen za $1$ v desno in za $2$ navzgor.« -/
theorem matura1_premik : (∀ x : ℝ, g1 x = 1 / (x - 1) ^ 2 + 2) ∧
    graf {x | x ≠ 1} g1 = premik 1 2 '' graf {x | x ≠ 0} (fun x => x ^ (-2:ℤ)) := by
  refine ⟨matura1.1, ?_⟩; have h := slika {x | x ≠ 0} (fun x => x ^ (-2:ℤ)) 1 1 2
  have r : raztegY 1 = id := by funext t; simp [raztegY]
  simp only [Set.mem_ofPred_eq, sub_ne_zero, one_mul, r, image_id] at h; exact h
/-- Naloga 1, korak 2: imenovalec (x − 1)² je 0 natanko pri x = 1, zato je D_g = ℝ \ {1}.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura1-obmocje
besedilo: »Imenovalec je $0$ pri $x = 1$, zato je $D_g = \mathbb{R} \setminus \{1\}$.« -/
theorem matura1_obmocje : (∀ x : ℝ, (x - 1) ^ 2 = 0 ↔ x = 1) ∧ {x : ℝ | (x - 1) ^ 2 ≠ 0} = {1}ᶜ :=
  ⟨fun x => by simp [sub_eq_zero], by ext x; simp [sub_eq_zero]⟩
/-- Naloga 1, korak 3: zaloga funkcije x⁻² (x ≠ 0) je (0, ∞); premik y ↦ y + 2 jo prestavi v (2, ∞), kar je zaloga funkcije g.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura1-zaloga
besedilo: »Funkcija $y = x^{-2}$ ima zalogo vrednosti $(0, \infty)$; premik za $2$ navzgor da $Z_g = (2, \infty)$.« -/
theorem matura1_zaloga : (fun x : ℝ => x ^ (-2:ℤ)) '' {x | x ≠ 0} = Ioi 0 ∧ (fun y : ℝ => y + 2) '' Ioi 0 = Ioi 2 ∧
    g1 '' {x | x ≠ 1} = Ioi 2 := by
  refine ⟨matura1.2.2.1, ?_, matura1.2.2.2⟩; rw [image_add_const_Ioi, zero_add]

/-- Naloga 2 a): T/l: 1,0/0,25 = 4; 2,0/1,00 = 2; 3,0/2,25 ≈ 1,33; 4,0/4,00 = 1 (ni stalen); štirikratna dolžina (1 → 4) da le dvakraten
čas (2 → 4).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2a
besedilo: »Iz tabele je $\dfrac{1{,}0}{0{,}25} = 4$; $\dfrac{2{,}0}{1{,}00} = 2$; $\dfrac{3{,}0}{2{,}25} \approx 1{,}33$ in $\dfrac{4{,}0}{4{,}00} = 1$. 2. a) Količnik ni stalen: ko se dolžina poveča z $1\,\mathrm{m}$ na $4\,\mathrm{m}$ (štirikrat), se nihajni čas le podvoji.« -/
theorem matura2a : (1.0:ℝ) / 0.25 = 4 ∧ (2.0:ℝ) / 1.00 = 2 ∧ 1.325 < (3.0:ℝ) / 2.25 ∧ (3.0:ℝ) / 2.25 < 1.335 ∧ (4.0:ℝ) / 4.00 = 1 ∧
    (1.0:ℝ) / 0.25 ≠ 2.0 / 1.00 ∧ (4:ℝ) = 4 * 1 ∧ (4.0:ℝ) = 2 * 2.0 := by norm_num
/-- Naloga 2 b): √0,25 = 0,5; √1 = 1; √2,25 = 1,5; √4 = 2; količniki T/√l so vsi 2, zato T = 2√l, c = 2.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2b
besedilo: »b) Korenimo dolžine: $\sqrt{0{,}25} = 0{,}5$; $\sqrt{1} = 1$; $\sqrt{2{,}25} = 1{,}5$; $\sqrt{4} = 2$. Količniki $\dfrac{T}{\sqrt{l}}$ so $\dfrac{1{,}0}{0{,}5} = \dfrac{2{,}0}{1} = \dfrac{3{,}0}{1{,}5} = \dfrac{4{,}0}{2} = 2$, torej stalni.« -/
theorem matura2b : √(0.25:ℝ) = 0.5 ∧ √(1:ℝ) = 1 ∧ √(2.25:ℝ) = 1.5 ∧ √(4:ℝ) = 2 ∧ (1.0:ℝ) / 0.5 = 2 ∧ (2.0:ℝ) / 1 = 2 ∧
    (3.0:ℝ) / 1.5 = 2 ∧ (4.0:ℝ) / 2 = 2 := by
  refine ⟨?_, Real.sqrt_one, ?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · rw [show (0.25:ℝ) = 0.5 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
  · rw [show (2.25:ℝ) = 1.5 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
  · rw [show (4:ℝ) = 2 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
/-- Naloga 2 c): T = 2√1,5 ≈ 2,4495 ≈ 2,45 s.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2c
besedilo: »c) $T = 2\sqrt{1{,}5} \approx 2{,}4495$, torej približno $2{,}45 \mathrm{s}$.« -/
theorem matura2c : 2.44945 < 2 * √(1.5:ℝ) ∧ 2 * √(1.5:ℝ) < 2.44955 ∧ 2.445 < 2 * √(1.5:ℝ) ∧ 2 * √(1.5:ℝ) < 2.455 := by
  have a : (1.224725:ℝ) < √1.5 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have b : √(1.5:ℝ) < 1.224775 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩
/-- Naloga 2 d): iz T = 2√l (T ≥ 0) sledi √l = T/2 in l = T²/4 (inverz); za T = 1,5: l = 1,5²/4 = 2,25/4 = 0,5625 m ≈ 56 cm; RACUN: 2√l
= 1,5 ⇔ l = 0,5625.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2d
besedilo: »Iz $T = 2\sqrt{l}$ dobimo $\sqrt{l} = \dfrac{T}{2}$ in po kvadriranju $l = \dfrac{T^2}{4}$. Dolžina je potenčna funkcija nihajnega časa z eksponentom $2$, inverzna h korenski funkciji $T = 2\sqrt{l}$. 7. d) Za $T = 1{,}5\,\mathrm{s}$: $l = \dfrac{1{,}5^2}{4} = \dfrac{2{,}25}{4} = 0{,}5625\,\mathrm{m}$, torej približno $56\,\mathrm{cm}$.« -/
theorem matura2d (T l : ℝ) (hT : 0 ≤ T) (hl : 0 ≤ l) : (T = 2 * √l ↔ √l = T / 2) ∧ (T = 2 * √l ↔ l = T ^ 2 / 4) ∧
    (1.5:ℝ) ^ 2 / 4 = 2.25 / 4 ∧ (2.25:ℝ) / 4 = 0.5625 ∧ (55.5:ℝ) ≤ 0.5625 * 100 ∧ (0.5625:ℝ) * 100 < 56.5 ∧
    (2 * √l = 1.5 ↔ l = 0.5625) := by
  have key : ∀ T : ℝ, 0 ≤ T → (T = 2 * √l ↔ l = T ^ 2 / 4) := by
    intro T hT; constructor
    · intro h; rw [h, mul_pow, Real.sq_sqrt hl]; ring
    · intro h; rw [h, Real.sqrt_div' _ (by norm_num), Real.sqrt_sq hT, show (4:ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; ring
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, key T hT, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [eq_comm, key 1.5 (by norm_num)]; norm_num
example := have w : (0:ℝ) ≤ 1.5 ∧ (0:ℝ) ≤ 0.5625 := (by norm_num); matura2d (hT := w.1) (hl := w.2)

/-- Naloga 2 a): premo sorazmerje T = k·l bi dalo T/l = k pri vsaki dolžini, količniki iz tabele pa so 4; 2; ≈ 1,33 in 1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2-kolicniki
besedilo: »a) Pri premem sorazmerju bi bil količnik $\dfrac{T}{l}$ stalen. Iz tabele je $\dfrac{1{,}0}{0{,}25} = 4$; $\dfrac{2{,}0}{1{,}00} = 2$; $\dfrac{3{,}0}{2{,}25} \approx 1{,}33$ in $\dfrac{4{,}0}{4{,}00} = 1$.« -/
theorem matura2_kolicniki : (∀ k l : ℝ, l ≠ 0 → k * l / l = k) ∧ (1.0:ℝ) / 0.25 = 4 ∧ (2.0:ℝ) / 1.00 = 2 ∧ 1.325 < (3.0:ℝ) / 2.25 ∧
    (3.0:ℝ) / 2.25 < 1.335 ∧ (4.0:ℝ) / 4.00 = 1 :=
  ⟨fun k _ h => mul_div_cancel_right₀ k h, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
example := (matura2_kolicniki.1) 2 0.25 (by norm_num)
/-- Naloga 2 b): T = c·√l gre skozi vse štiri podatke natanko pri c = 2.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2-model
besedilo: »b) Podatki ustrezajo modelu $T = 2\sqrt{l}$, konstanta je $c = 2$ (za $l$ v metrih in $T$ v sekundah).« -/
theorem matura2_model (c : ℝ) : (1.0 = c * √0.25 ∧ 2.0 = c * √1 ∧ 3.0 = c * √2.25 ∧ 4.0 = c * √4) ↔ c = 2 := by
  obtain ⟨h1, h2, h3, h4, -⟩ := matura2b; rw [h1, h2, h3, h4]; constructor
  · rintro ⟨-, h, -⟩; linarith
  · rintro rfl; norm_num
/-- Naloga 2 d): za l, T ≥ 0 je T = 2√l natanko, ko je √l = T/2, in natanko, ko je l = T²/4; funkciji 2√l in T²/4 sta na [0, ∞)
inverzni.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2-inverz
besedilo: »d) Iz $T = 2\sqrt{l}$ dobimo $\sqrt{l} = \dfrac{T}{2}$ in po kvadriranju $l = \dfrac{T^2}{4}$. Dolžina je potenčna funkcija nihajnega časa z eksponentom $2$, inverzna h korenski funkciji $T = 2\sqrt{l}$.« -/
theorem matura2_inverz {T l : ℝ} (hT : 0 ≤ T) (hl : 0 ≤ l) : (T = 2 * √l ↔ √l = T / 2) ∧ (√l = T / 2 ↔ l = T ^ 2 / 4) ∧
    (2 * √l) ^ 2 / 4 = l ∧ 2 * √(T ^ 2 / 4) = T := by
  have h := matura2d T l hT hl; have k := (matura2d T (T ^ 2 / 4) hT (by positivity)).2.1.mpr rfl
  exact ⟨h.1, h.1.symm.trans h.2.1, by rw [mul_pow, Real.sq_sqrt hl]; ring, k.symm⟩
example := matura2_inverz (T := 1.5) (l := 0.5625) (by norm_num) (by norm_num)
/-- Naloga 2 d): dolžina nihala s časom 1,5 s je 0,5625 m, na cele centimetre 56 cm.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2-dolzina
besedilo: »d) Za $T = 1{,}5\,\mathrm{s}$: $l = \dfrac{1{,}5^2}{4} = \dfrac{2{,}25}{4} = 0{,}5625\,\mathrm{m}$, torej približno $56\,\mathrm{cm}$.« -/
theorem matura2_dolzina {l : ℝ} (hl : 0 ≤ l) : (1.5 = 2 * √l ↔ l = 0.5625) ∧ (1.5:ℝ) ^ 2 / 4 = 2.25 / 4 ∧ (2.25:ℝ) / 4 = 0.5625 ∧
    |(0.5625:ℝ) * 100 - 56| < 0.5 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num [abs_of_pos]⟩; rw [(matura2d 1.5 l (by norm_num) hl).2.1]; norm_num
example := matura2_dolzina (l := 0.5625) (by norm_num)
/-- Naloga 2, odgovor: količnika T/l pri 0,25 m in 1 m sta različna; T = 2√l gre skozi vse podatke; 2√1,5 ≈ 2,45; l = T²/4, pri T = 1,5
je l = 0,5625 ≈ 0,56.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#matura2-odgovor
besedilo: »Odgovor: količnik $\frac{T}{l}$ ni stalen; model je $T = 2\sqrt{l}$; nihalo z dolžino $1{,}5\,\mathrm{m}$ ima nihajni čas približno $2{,}45\,\mathrm{s}$; $l = \frac{T^2}{4}$, za $T = 1{,}5\,\mathrm{s}$ je $l \approx 56\,\mathrm{cm}$.« -/
theorem matura2_odgovor {T l : ℝ} (hT : 0 ≤ T) (hl : 0 ≤ l) : (1.0:ℝ) / 0.25 ≠ 2.0 / 1.00 ∧ (1.0 = 2 * √0.25 ∧ 2.0 = 2 * √1 ∧ 3.0 = 2 * √2.25 ∧
    4.0 = 2 * √4) ∧ 2.445 < 2 * √(1.5:ℝ) ∧ 2 * √(1.5:ℝ) < 2.455 ∧ (T = 2 * √l ↔ l = T ^ 2 / 4) ∧ |(1.5:ℝ) ^ 2 / 4 - 0.56| < 0.005 :=
  ⟨by norm_num, (matura2_model 2).mpr rfl, matura2c.2.2.1, matura2c.2.2.2, (matura2d T l hT hl).2.1, by norm_num [abs_of_pos]⟩
example := matura2_odgovor (T := 1.5) (l := 0.5625) (by norm_num) (by norm_num)
/-- Ustno 3: pri y = k·x je y/x = k in y(2x) = 2y(x); pri y = c·xⁿ je y/xⁿ = c in y(2x) = 2ⁿ·y(x); pri kocki je (2a)³ = 8a³, zato V = a³
ni oblike k·a.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#ustno-premo
besedilo: »Primer je prostornina kocke v odvisnosti od roba, $V = a^3$. Pri premem sorazmerju je količnik $\frac{y}{x}$ stalen, zato se pri dvakrat večjem $x$ tudi $y$ poveča dvakrat. Pri potenčni odvisnosti $y = c \cdot x^n$ je stalen količnik $\frac{y}{x^n}$, zato se pri dvakrat večjem $x$ vrednost $y$ poveča $2^n$-krat. Pri kocki dvakrat daljši rob da osemkrat večjo prostornino, zato prostornina ni premo sorazmerna z robom.« -/
theorem ustno_premo {x : ℝ} (hx : x ≠ 0) (k c a : ℝ) (n : ℤ) : (k * x / x = k ∧ k * (2 * x) = 2 * (k * x)) ∧ (c * x ^ n / x ^ n = c ∧
    c * (2 * x) ^ n = 2 ^ n * (c * x ^ n)) ∧ (2 * a) ^ 3 = 8 * a ^ 3 ∧ ¬ ∃ k : ℝ, ∀ a : ℝ, 0 < a → a ^ 3 = k * a := by
  refine ⟨⟨mul_div_cancel_right₀ k hx, by ring⟩, povzetek_model hx c n, by ring, ?_⟩
  rintro ⟨k, h⟩; have h1 := h 1 one_pos; have h2 := h 2 two_pos; linarith
example := ustno_premo (x := 2) (by norm_num) 3 0.6 1 3

/-! ## Drugače -/

/-- Korak za korakom: zamenjani stolpci tabele x³ dajo točke grafa ∛x: (−8, −2), (−1, −1), (0, 0), (1, 1), (8, 2); iz tabele x² za x ≥ 0
točke grafa √x: (0, 0), (1, 1), (4, 2), (9, 3).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#korak-tocke
besedilo: »Dobiš točke grafa $y = \sqrt[3]{x}$: $(-8, -2)$, $(-1, -1)$, $(0, 0)$, $(1, 1)$, $(8, 2)$. 3. Vriši jih in poveži. Med $-1$ in $1$ je graf strm, dlje od izhodišča pa zelo položen: da $y$ naraste z $1$ na $2$, mora $x$ zrasti z $1$ na $8$. 4. Za $\sqrt{x}$ vzameš le vrstice z $x \ge 0$ iz tabele $x^2$: $(0, 0)$, $(1, 1)$, $(4, 2)$, $(9, 3)$.« -/
theorem korak_tocke : koren 3 (-8) = -2 ∧ koren 3 (-1) = -1 ∧ koren 3 0 = 0 ∧ koren 3 1 = 1 ∧ koren 3 8 = 2 ∧ √(0:ℝ) = 0 ∧ √(1:ℝ) = 1 ∧
    √(4:ℝ) = 2 ∧ √(9:ℝ) = 3 := by
  have h3 : Odd 3 := ⟨1, rfl⟩
  refine ⟨((koren_lih h3 _ _).mp (by norm_num)).symm, ((koren_lih h3 _ _).mp (by norm_num)).symm,
    koren_eq (by norm_num) le_rfl (by norm_num), koren_eq (by norm_num) (by norm_num) (by norm_num),
    koren_eq (by norm_num) (by norm_num) (by norm_num), Real.sqrt_zero, Real.sqrt_one, ?_, ?_⟩
  · rw [show (4:ℝ) = 2 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
  · rw [show (9:ℝ) = 3 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
/-- Tabela za ∛x: pet točk iz tabele x³ z zamenjanima stolpcema leži na grafu ∛x.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#korak-zamenjava
besedilo: »Zamenjaj stolpca. Dobiš točke grafa $y = \sqrt[3]{x}$: $(-8, -2)$, $(-1, -1)$, $(0, 0)$, $(1, 1)$, $(8, 2)$.« -/
theorem korak_zamenjava : ({(-8, -2), (-1, -1), (0, 0), (1, 1), (8, 2)} : Set (ℝ × ℝ)) ⊆ graf univ (koren 3) ∧ ({(-8, -2), (-1, -1), (0,
    0), (1, 1), (8, 2)} : Set (ℝ × ℝ)) ⊆ zrcali '' graf univ (fun x => x ^ 3) := by
  have h : ({(-8, -2), (-1, -1), (0, 0), (1, 1), (8, 2)} : Set (ℝ × ℝ)) ⊆ graf univ (koren 3) := by
    obtain ⟨h1, h2, h3, h4, h5, -⟩ := korak_tocke; rintro t (rfl | rfl | rfl | rfl | rfl)
    exacts [⟨mem_univ _, h1.symm⟩, ⟨mem_univ _, h2.symm⟩, ⟨mem_univ _, h3.symm⟩, ⟨mem_univ _, h4.symm⟩, ⟨mem_univ _, h5.symm⟩]
  exact ⟨h, simulacija.1 ▸ h⟩
/-- Tabela za √x: iz vrstic x = 0, 1, 2, 3 tabele x² z zamenjavo dobimo štiri točke grafa √x.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#korak-koren
besedilo: »Za $\sqrt{x}$ vzameš le vrstice z $x \ge 0$ iz tabele $x^2$: $(0, 0)$, $(1, 1)$, $(4, 2)$, $(9, 3)$.« -/
theorem korak_koren : ({(0, 0), (1, 1), (4, 2), (9, 3)} : Set (ℝ × ℝ)) ⊆ graf (Ici 0) (fun x => √x) ∧ (2:ℝ) ^ 2 = 4 ∧
    (3:ℝ) ^ 2 = 9 := by
  obtain ⟨-, -, -, -, -, h1, h2, h3, h4⟩ := korak_tocke; refine ⟨?_, by norm_num, by norm_num⟩; rintro t (rfl | rfl | rfl | rfl)
  exacts [⟨by simp, h1.symm⟩, ⟨by simp, h2.symm⟩, ⟨by simp, h3.symm⟩, ⟨by simp, h4.symm⟩]

/-- Kot zgodba: stranica z 2 na 4 m da štirikrat več ploščic (4² = 4 · 2²); za 20 m² je stranica √20 ≈ 4,5 m.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#zgodba
besedilo: »Maja nariše kvadrat in ga razdeli na četrtine: štirikrat več. Ploščina je $a^2$, soda potenca; dolžina stranice ni nikoli negativna, zato šteje le desna polovica parabole. Naslednji teden naročnik kupi $20\,\mathrm{m^2}$ ploščic po akciji in vpraša, kako veliko teraso bo s tem pokril. Maja zdaj računa nazaj, s korenom: $\sqrt{20} \approx 4{,}5$« -/
theorem zgodba : (4:ℝ) ^ 2 = 4 * 2 ^ 2 ∧ 4.45 < √(20:ℝ) ∧ √(20:ℝ) < 4.55 :=
  ⟨by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-! ## Preveri se -/

/-- Preveri se, 1: x⁻² da pri −2, −1, 1, 2 vrednosti 1/4, 1, 1, 1/4; x² da pri 2 vrednost 4, x⁻¹ pri −1 vrednost −1, −x² da negativne
vrednosti.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#preveri1
besedilo: »$x^{-2} = \frac{1}{x^2}$ je soda: $f(\pm 1) = 1$ in $f(\pm 2) = \frac{1}{4}$.« -/
theorem preveri1 : (-2:ℝ) ^ (-2:ℤ) = 1 / 4 ∧ (-1:ℝ) ^ (-2:ℤ) = 1 ∧ (1:ℝ) ^ (-2:ℤ) = 1 ∧ (2:ℝ) ^ (-2:ℤ) = 1 / 4 ∧ (2:ℝ) ^ 2 = 4 ∧
    (-1:ℝ) ^ (-1:ℤ) = -1 ∧ -(1:ℝ) ^ 2 < 0 := by norm_num
/-- Preveri se, 1, napačni odgovor x²: funkcija je soda, a pri 2 da 4 in ne 1/4.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz1-kvadrat
besedilo: »$x^2$ je res soda, vendar da pri $x = 2$ vrednost $4$, ne $\frac{1}{4}$.« -/
theorem kviz1_kvadrat : (∀ x : ℝ, (-x) ^ 2 = x ^ 2) ∧ (2:ℝ) ^ 2 = 4 ∧ (2:ℝ) ^ 2 ≠ 1 / 4 := ⟨fun x => by ring, by norm_num, by norm_num⟩
/-- Preveri se, 1, napačni odgovor x⁻¹: funkcija je liha, pri −1 da −1 in ne 1.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz1-obratna
besedilo: »$x^{-1}$ je liha: pri $x = -1$ da $-1$, v tabeli pa je $1$.« -/
theorem kviz1_obratna : (∀ x : ℝ, (-x) ^ (-1:ℤ) = -x ^ (-1:ℤ)) ∧ (-1:ℝ) ^ (-1:ℤ) = -1 ∧ (-1:ℝ) ^ (-1:ℤ) ≠ 1 :=
  ⟨fun x => by rw [zpow_neg_one, zpow_neg_one, inv_neg], by norm_num, by norm_num⟩

/-- Preveri se, 2: 3³ = 27 < 30 < 64 = 4³, ∛30 ≈ 3,1 (natančneje ≈ 3,11); 10³ = 1000; 5,5² ≈ 30, 5,5³ ≈ 166; 2,5³ ≈ 15,6.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#preveri2
besedilo: »$3^3 = 27$ in $4^3 = 64$, $30$ je malo nad $27$, zato je $\sqrt[3]{30}$ malo nad $3$ (približno $3{,}11$).« -/
theorem preveri2 : 3.105 < koren 3 30 ∧ koren 3 30 < 3.115 ∧ 3.05 < koren 3 30 ∧ koren 3 30 < 3.15 ∧ (10:ℝ) ^ 3 = 1000 ∧
    (5.5:ℝ) ^ 2 = 30.25 ∧ (5.5:ℝ) ^ 3 = 166.375 ∧ (2.5:ℝ) ^ 3 = 15.625 ∧ (27:ℝ) < 30 ∧ (30:ℝ) < 64 := by
  obtain ⟨a, b⟩ := koren_med (n := 3) (a := 30) (lo := 3.105) (hi := 3.115) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨a, b, by linarith, by linarith, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
/-- Preveri se, 2, napačni odgovor 10 = 30 : 3: 10³ = 1000 je več kot 30, zato 10 ni ∛30.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz2-deljenje
besedilo: »Tretji koren ni deljenje s $3$: $10^3 = 1000$, kar je veliko preveč.« -/
theorem kviz2_deljenje : (30:ℝ) / 3 = 10 ∧ (10:ℝ) ^ 3 = 1000 ∧ (30:ℝ) < 1000 ∧ koren 3 30 ≠ 10 :=
  ⟨by norm_num, by norm_num, by norm_num, fun h => by have := preveri2.2.1; rw [h] at this; norm_num at this⟩

/-- Preveri se, 3: x³ je injektivna, x² ni ((−2)² = 2²); vodoravna premica y = 4 seka parabolo dvakrat.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#preveri3
besedilo: »Vodoravna premica $y = 4$ seka parabolo dvakrat, graf $x^3$ pa vsaka vodoravna premica le enkrat.« -/
theorem preveri3 : Function.Injective (fun x : ℝ => x ^ 3) ∧ (-2:ℝ) ^ 2 = 2 ^ 2 ∧ (-2:ℝ) ≠ 2 :=
  ⟨kubicni_inverz.1, by norm_num, by norm_num⟩
/-- Preveri se, 4: 2ⁿ = 1/8 ⇔ n = −3 (2⁻³ = 1/2³ = 1/8); 2³ = 8, 2⁻⁸ = 1/256, 2⁻⁴ = 1/16.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#preveri4
besedilo: »$2^{-3} = \frac{1}{2^3} = \frac{1}{8}$.« -/
theorem preveri4 (n : ℤ) : ((2:ℝ) ^ n = 1 / 8 ↔ n = -3) ∧ (2:ℝ) ^ (-3:ℤ) = 1 / 2 ^ 3 ∧ (2:ℝ) ^ (-8:ℤ) = 1 / 256 ∧
    (2:ℝ) ^ (-4:ℤ) = 1 / 16 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [show (1:ℝ) / 8 = 2 ^ (-3:ℤ) by norm_num, zpow_right_inj₀ (by norm_num) (by norm_num)]
/-- Preveri se, 4, napačni odgovor 3: 2³ = 8, ne 1/8; 1/8 je obratna vrednost, torej 2⁻³.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz4-tri
besedilo: »$2^3 = 8$, ne $\frac{1}{8}$; pozabil si, da ulomek pomeni obratno vrednost.« -/
theorem kviz4_tri : (2:ℝ) ^ (3:ℤ) = 8 ∧ (2:ℝ) ^ (3:ℤ) ≠ 1 / 8 ∧ (1:ℝ) / 8 = ((2:ℝ) ^ (3:ℤ))⁻¹ := by norm_num
/-- Preveri se, 4, napačni odgovor −8: 2⁻⁸ = 1/256, kar ni 1/8.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz4-osem
besedilo: »Eksponent ni vrednost funkcije: $2^{-8} = \frac{1}{256}$.« -/
theorem kviz4_osem : (2:ℝ) ^ (-8:ℤ) = 1 / 256 ∧ (2:ℝ) ^ (-8:ℤ) ≠ 1 / 8 := by norm_num
/-- Preveri se, 4, napačni odgovor −4: 2⁻⁴ = 1/16, kar ni 1/8; 1/8 = 1/2³.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz4-stiri
besedilo: »$2^{-4} = \frac{1}{16}$; ulomek $\frac{1}{8}$ ustreza $2^3$ v imenovalcu.« -/
theorem kviz4_stiri : (2:ℝ) ^ (-4:ℤ) = 1 / 16 ∧ (2:ℝ) ^ (-4:ℤ) ≠ 1 / 8 ∧ (1:ℝ) / 8 = 1 / 2 ^ 3 := by norm_num

/-- Preveri se, 5: (3a)³ = 27a³ (3² = 9 je razmerje ploščin ploskev).
trditev: MAT-SS-2/potencna-in-korenska-funkcija#preveri5
besedilo: »$V = a^3$, zato $(3a)^3 = 27a^3$.« -/
theorem preveri5 (a : ℝ) : (3 * a) ^ 3 = 27 * a ^ 3 ∧ (3 * a) ^ 2 = 9 * a ^ 2 := ⟨by ring, by ring⟩
/-- Preveri se, 5, napačni odgovor 9-krat: ploščina ploskve se poveča 9-krat, prostornina (a ≠ 0) pa ne.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz5-ploscina
besedilo: »$3^2 = 9$ je razmerje ploščin ene ploskve, ne prostornin.« -/
theorem kviz5_ploscina {a : ℝ} (ha : a ≠ 0) : (3:ℝ) ^ 2 = 9 ∧ (3 * a) ^ 2 = 9 * a ^ 2 ∧ (3 * a) ^ 3 ≠ 9 * a ^ 3 := by
  refine ⟨by norm_num, by ring, fun h => pow_ne_zero 3 ha ?_⟩; have : (3 * a) ^ 3 = 27 * a ^ 3 := by ring
  linarith
example := kviz5_ploscina (a := 2) (by norm_num)

/-- Preveri se, 6: y = c xⁿ z vrednostmi 3, 24, 192 pri x = 1, 2, 4: 24/3 = 192/24 = 8 = 2³, torej n = 3, c = 3.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#preveri6
besedilo: »Ko se $x$ podvoji, se $y$ poveča $8$-krat: $\frac{24}{3} = \frac{192}{24} = 8 = 2^3$. Zato je $n = 3$ in $c = 3$, odvisnost je $y = 3x^3$.« -/
theorem preveri6 (c : ℝ) (n : ℤ) (h1 : c * 1 ^ n = 3) (h2 : c * 2 ^ n = 24) : n = 3 ∧ c = 3 ∧ (24:ℝ) / 3 = 8 ∧ (192:ℝ) / 24 = 8 ∧
    (3:ℝ) * 4 ^ (3:ℤ) = 192 := by
  have hc : c = 3 := by simpa using h1
  subst hc; have : (2:ℝ) ^ n = 8 := by linarith
  refine ⟨?_, rfl, by norm_num, by norm_num, by norm_num⟩
  rwa [show (8:ℝ) = 2 ^ (3:ℤ) by norm_num, zpow_right_inj₀ (by norm_num) (by norm_num)] at this
example := have w : (3:ℝ) * 1 ^ (3:ℤ) = 3 ∧ (3:ℝ) * 2 ^ (3:ℤ) = 24 := (by norm_num); preveri6 (h1 := w.1) (h2 := w.2)
/-- Preveri se, 6, napačni odgovor 1: pri n = 1 se y ob podvojitvi x podvoji; tu je 24 = 8 · 3, zato y = c·x podatkom ne ustreza.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz6-ena
besedilo: »Pri $n = 1$ bi bilo premo sorazmerje: $y$ bi se ob podvojitvi $x$ le podvojil, tu pa se poveča $8$-krat.« -/
theorem kviz6_ena : (∀ c x : ℝ, c * (2 * x) ^ (1:ℤ) = 2 * (c * x ^ (1:ℤ))) ∧ (24:ℝ) = 8 * 3 ∧ ¬ ∃ c : ℝ, 3 = c * 1 ^ (1:ℤ) ∧
    24 = c * 2 ^ (1:ℤ) := by
  refine ⟨fun c x => by rw [zpow_one, zpow_one]; ring, by norm_num, ?_⟩; rintro ⟨c, h1, h2⟩; rw [zpow_one] at h1 h2; linarith

/-- Preveri se, 7: središče (2, 1), f(x) = (x − 2)³ + 1; f(4) = 2³ + 1 = 9; graf skozi (1, 0) in (3, 2); napačni odgovori (4 + 2)³ + 1 =
217, (4 − 1)³ + 2 = 29, (4 − 2)³ − 1 = 7.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#preveri7
besedilo: »Središče je $(2, 1)$, zato je $p = 2$, $q = 1$ in $f(x) = (x - 2)^3 + 1$. Torej $f(4) = 2^3 + 1 = 9$.« -/
theorem preveri7 : ((4:ℝ) - 2) ^ 3 + 1 = 2 ^ 3 + 1 ∧ (2:ℝ) ^ 3 + 1 = 9 ∧ ((2:ℝ) - 2) ^ 3 + 1 = 1 ∧ ((1:ℝ) - 2) ^ 3 + 1 = 0 ∧
    ((3:ℝ) - 2) ^ 3 + 1 = 2 ∧ ((4:ℝ) + 2) ^ 3 + 1 = 217 ∧ ((4:ℝ) - 1) ^ 3 + 2 = 29 ∧ ((4:ℝ) - 2) ^ 3 - 1 = 7 := by norm_num
/-- Preveri se, 7, napačni odgovor 217 = (4 + 2)³ + 1: graf (x − 2)³ + 1 je graf x³, premaknjen za 2 v desno in 1 navzgor, središče (0,
0) pride v (2, 1); (x + 2)³ + 1 pri x = 2 nima vrednosti 1, pravilna vrednost pri 4 je 9.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#kviz7-predznak
besedilo: »Predznak: središče $(2, 1)$ pomeni premik za $2$ v desno, torej $p = 2$ in predpis $(x - 2)^3 + 1$, ne $(x + 2)^3 + 1$.« -/
theorem kviz7_predznak : ((4:ℝ) + 2) ^ 3 + 1 = 217 ∧ ((4:ℝ) - 2) ^ 3 + 1 = 9 ∧ ((2:ℝ) - 2) ^ 3 + 1 = 1 ∧ ((2:ℝ) + 2) ^ 3 + 1 ≠ 1 ∧
    premik 2 1 (0, 0) = (2, 1) ∧ graf univ (fun x => (x - 2) ^ 3 + 1) = premik 2 1 '' graf univ (fun x => x ^ 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by simp [premik], ?_⟩; have h := slika univ (fun x => x ^ 3) 1 2 1
  have r : raztegY 1 = id := by funext t; simp [raztegY]
  simpa [r] using h

/-- RACUN: 3,0/√2,25 = 2, 1,0/√0,25 = 2, 1,5²/4 = 0,5625, 0,6 · 3³ = 16,2, 16,2/3 = 5,4, 2/(0 − 1) − 1 = −3, 2/(5 − 1) − 1 = −0,5, 2/(x
− 1) − 1 = 0 ⇔ x = 3 (za x ≠ 1), 3 · 2ⁿ = 24 ⇔ n = 3, (4 − 2)³ + 1 = 9.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#racun
besedilo: »b) Korenimo dolžine: $\sqrt{0{,}25} = 0{,}5$; $\sqrt{1} = 1$; $\sqrt{2{,}25} = 1{,}5$; $\sqrt{4} = 2$. Količniki $\dfrac{T}{\sqrt{l}}$ so $\dfrac{1{,}0}{0{,}5} = \dfrac{2{,}0}{1} = \dfrac{3{,}0}{1{,}5} = \dfrac{4{,}0}{2} = 2$, torej stalni.« -/
theorem racun (n : ℤ) : (3.0:ℝ) / √2.25 = 2 ∧ (1.0:ℝ) / √0.25 = 2 ∧ (1.5:ℝ) ^ 2 / 4 = 0.5625 ∧ (0.6:ℝ) * 3 ^ 3 = 16.2 ∧
    (16.2:ℝ) / 3 = 5.4 ∧ (2:ℝ) / (0 - 1) - 1 = -3 ∧ (2:ℝ) / (5 - 1) - 1 = -0.5 ∧ (∀ x : ℝ, x ≠ 1 → (2 / (x - 1) - 1 = 0 ↔ x = 3)) ∧
    ((4:ℝ) - 2) ^ 3 + 1 = 9 ∧ ((3:ℝ) * 2 ^ n = 24 ↔ n = 3) := by
  have e1 : √(2.25:ℝ) = 1.5 := by rw [show (2.25:ℝ) = 1.5 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
  have e2 : √(0.25:ℝ) = 0.5 := by rw [show (0.25:ℝ) = 0.5 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
  refine ⟨by rw [e1]; norm_num, by rw [e2]; norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    fun x hx => primer6.2.2.2.2.2.2.1 x hx, by norm_num, ?_⟩
  rw [show ((3:ℝ) * 2 ^ n = 24) ↔ (2:ℝ) ^ n = 2 ^ (3:ℤ) from ⟨fun h => by norm_num; linarith, fun h => by rw [h]; norm_num⟩,
    zpow_right_inj₀ (by norm_num) (by norm_num)]
example := ((racun 3).2.2.2.2.2.2.2.1) 3 (by norm_num)

/-- Modeliranje (realni eksponent): 2^r = 4 ⇔ r = 2 in 3 · 2^r = 24 ⇔ r = 3 tudi za realni r.
trditev: MAT-SS-2/potencna-in-korenska-funkcija#eksponent-realni
besedilo: »če se pri podvojenem $x$ vrednost $y$ pomnoži s $4$, je $2^n = 4$ in $n = 2$« -/
theorem eksponent_realni (r : ℝ) : ((2:ℝ) ^ r = 4 ↔ r = 2) ∧ ((3:ℝ) * 2 ^ r = 24 ↔ r = 3) := by
  have inj : ∀ a b : ℝ, (2:ℝ) ^ a = 2 ^ b ↔ a = b := fun a b =>
    ⟨fun h => le_antisymm ((Real.rpow_le_rpow_left_iff (by norm_num)).mp h.le)
      ((Real.rpow_le_rpow_left_iff (by norm_num)).mp h.ge), fun h => by rw [h]⟩
  refine ⟨?_, ?_⟩
  · rw [show (4:ℝ) = 2 ^ (2:ℝ) by norm_num, inj]
  · rw [show ((3:ℝ) * 2 ^ r = 24) ↔ (2:ℝ) ^ r = 2 ^ (3:ℝ) from ⟨fun h => by norm_num; linarith, fun h => by rw [h]; norm_num⟩, inj]

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `premik_korena` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := (premik_korena.2.1) 3 (by norm_num)
end Evklid.Lekcije.MAT_SS_2.PotencnaInKorenskaFunkcija
