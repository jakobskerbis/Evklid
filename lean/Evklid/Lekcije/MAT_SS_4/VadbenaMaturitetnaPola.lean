/-
vir: content/lessons/MAT-SS-4/vadbena-maturitetna-pola.md
sha256: ce0079cb405e4fe1e3ec817a42cdbd0f4c0ce44f1db0663b2e8e98f8d4bc1b98
Model: enote so izpuščene (dolžine v m ali cm, časi v min, h ali letih, kot so v nalogi), koti so v radianih, stopinje so
`x·180/π` oziroma `x·(π/180)`. »≈« je |vrednost − približek| ≤ pol enote zadnjega mesta, »4,2766…« pa spodnja in zgornja
meja na zapisano število decimalk. Pri besedilnih nalogah je model tisti iz lekcije: `N(t) = 12 400·aᵗ`, pH `= −log₁₀ c`,
`T(t) = 22 + 68e^(−kt)`, `c(t) = 10t·e^(−0,5t)`, obrestovanje z množenjem s stalnim faktorjem, števila naloge 8 so četverice
različnih števk, semena naloge 28 so števila `0, …, 19` (rdeča `0, …, 13`), prizma in stožec imata prostornino po formuli.
Presečišča, območja in rešitve enačb so zapisani kot množice. Kot trikotnika je `arccos` izraza iz kosinusnega izreka (nalogi
23 in 25) oziroma razmerja stranic (naloga 17). Podatki o razdelitvi točk (`5 = 1 + 2 + 2`) so le računi.
Ploščina lika v nalogah 15 in 27 je po definiciji integral ∫|g − f| (ne mera množice točk; to je splošno dokazano v
`DoloceniIntegral`, izrek `ploscina_med`).
Ni v Leanu: zgradba mature, delež ocene, priloga, vrstni red reševanja, pravilo preskoka, vrstice »Točkovanje« in pravila za
zapis (organizacija izpita, ne matematične trditve; dokazani so le računi minut in točk); besedila nalog in vprašanj; risbe in
simulacija razen ničel in temena; zgodba o Neži; ključni besedi »natančno« in »pol« sta dokazani le kot `sin 60°` in kot pol
racionalne funkcije. Naloga 21: da je mnogokotnik iz devetih skladnih trikotnikov, je vzeto kot formula ploščine (dokazani so
polmer, kot in dolžina stranice). Naloga 22: model geometrijske verjetnosti (enakomerna porazdelitev, ploščina
četrtine kroga kot mera množice); dokazani so nezdružljivost območij in računi ploščin. Naloga 28: verjetnosti so ulomki; vse
izbire in izbire samih rdečih semen so preštete kot množice, pri `B` so prešteti pari (rumeno seme, trojica rdečih), dogodek
`C` je izračunan kot `1 − P(A) − P(B)`, ne kot dogodek v verjetnostnem prostoru. Naloga 31: kot med premicama je
določen s formulo za tangens, ploščina odseka je formula
`r²φ/2 − ploščina trikotnika` (ne mera množice točk), splošni izrek o kotu med tangento in tetivo ni dokazan (le za to krožnico).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.VadbenaMaturitetnaPola

open Set Filter Topology Real intervalIntegral

/-! ## Pomožne trditve -/
/-- Pomožna trditev: približek »≈ v« dokažemo z mejama `v − e ≤ x ≤ v + e`.
pomozno -/
theorem blizu {x v e : ℝ} (h1 : v - e ≤ x) (h2 : x ≤ v + e) : |x - v| ≤ e := abs_le.mpr ⟨by linarith, by linarith⟩
/-- Pomožna trditev: iz `xᵠ = A` in `loᵠ < A < hiᵠ` (vse nenegativno) sledi `lo < x < hi`.
pomozno -/
theorem koren_meje (x A lo hi : ℝ) (q : ℕ) (hx : 0 ≤ x) (hhi : 0 ≤ hi) (hxA : x ^ q = A)
    (h1 : lo ^ q < A) (h2 : A < hi ^ q) : lo < x ∧ x < hi :=
  ⟨lt_of_pow_lt_pow_left₀ q hx (hxA ▸ h1), lt_of_pow_lt_pow_left₀ q hhi (hxA ▸ h2)⟩
/-- Pomožna trditev: meje za `√A` iz `lo² < A < hi²`.
pomozno -/
theorem koren2 (A lo hi : ℝ) (hA : 0 ≤ A) (hhi : 0 ≤ hi) (h1 : lo ^ 2 < A) (h2 : A < hi ^ 2) :
    lo < Real.sqrt A ∧ Real.sqrt A < hi := koren_meje _ A lo hi 2 (Real.sqrt_nonneg A) hhi (Real.sq_sqrt hA) h1 h2
/-- Pomožna trditev: meje za `eʳ` pri `r·q = m` iz mej za `e` (`2,7182818283 < e < 2,7182818286`).
pomozno -/
theorem ocena_exp (r : ℝ) (q m : ℕ) (hm : m ≠ 0) (hr : (q:ℝ) * r = m) (lo hi : ℝ) (hhi : 0 ≤ hi)
    (h1 : lo ^ q ≤ (2.7182818283:ℝ) ^ m) (h2 : (2.7182818286:ℝ) ^ m ≤ hi ^ q) : lo < Real.exp r ∧ Real.exp r < hi := by
  have e : Real.exp r ^ q = Real.exp 1 ^ m := by
    rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, hr, mul_one]
  have a := pow_lt_pow_left₀ Real.exp_one_gt_d9 (by norm_num) hm; have b := pow_lt_pow_left₀ Real.exp_one_lt_d9 (Real.exp_pos 1).le hm
  exact koren_meje _ _ lo hi q (Real.exp_pos r).le hhi e (by linarith) (by linarith)
/-- Pomožna trditev: meje za `ln(1 − x)` iz vrste `−(x + x²/2 + … + xⁿ/n)` z oceno ostanka.
pomozno -/
theorem log_meje (x : ℝ) (n : ℕ) (hx : |x| < 1) (lo hi : ℝ)
    (h1 : lo ≤ -(∑ i ∈ Finset.range n, x ^ (i + 1) / (i + 1)) - |x| ^ (n + 1) / (1 - |x|))
    (h2 : -(∑ i ∈ Finset.range n, x ^ (i + 1) / (i + 1)) + |x| ^ (n + 1) / (1 - |x|) ≤ hi) :
    lo ≤ Real.log (1 - x) ∧ Real.log (1 - x) ≤ hi := by
  have := Real.abs_log_sub_add_sum_range_le hx n; rw [abs_le] at this
  constructor <;> linarith [this.1, this.2]
/-- Pomožna trditev (Newton-Leibnizova formula).
pomozno -/
theorem newton_leibniz (F f : ℝ → ℝ) (a b : ℝ) (hF : ∀ x, HasDerivAt F (f x) x) (hf : Continuous f) :
    ∫ x in a..b, f x = F b - F a := integral_eq_sub_of_hasDerivAt (fun x _ => hF x) (hf.intervalIntegrable a b)
/-- Pomožna trditev: `bʳ` z naravnim eksponentom.
pomozno -/
theorem rp (b : ℝ) (n : ℕ) : b ^ (n:ℝ) = b ^ n := Real.rpow_natCast b n
/-- Pomožna trditev: Taylorjeva polinoma za kosinus in sinus (stopnja 9) z oceno ostanka, `|x| ≤ 1`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) :
    |cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤ |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq; have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
  have h4 : Complex.I ^ 4 = 1 := by rw [pow_succ, h3]; ring_nf; rw [h2]; ring
  have h5 : Complex.I ^ 5 = Complex.I := by rw [pow_succ, h4, one_mul]
  have h6 : Complex.I ^ 6 = -1 := by rw [pow_succ, h5, Complex.I_mul_I]
  have h7 : Complex.I ^ 7 = -Complex.I := by rw [pow_succ, h6]; ring
  have h8 : Complex.I ^ 8 = 1 := by rw [pow_succ, h7]; ring_nf; rw [h2]; ring
  have h9 : Complex.I ^ 9 = Complex.I := by rw [pow_succ, h8, one_mul]
  have hsum : ∑ m ∈ Finset.range 10, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9, Nat.factorial]; push_cast; ring
  rw [hsum, Complex.exp_ofReal_mul_I] at hb; have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [hn] at hb; have e : (cos x : ℂ) + (sin x : ℂ) * Complex.I - (((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I) =
      ((cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) * Complex.I := by push_cast; ring
  rw [e] at hb; have hk : |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) := by norm_num [Nat.factorial]
  rw [hk] at hb; constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]
/-- Taylorjev polinom kosinusa stopnje 8. -/
noncomputable def tC (q : ℝ) : ℝ := 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320
/-- Taylorjev polinom sinusa stopnje 9. -/
noncomputable def tS (q : ℝ) : ℝ := q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880
/-- Ocena napake pri kotu `θ°` (približek za `π` in ostanek vrste). -/
noncomputable def tE (θ : ℝ) : ℝ := θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)
/-- Pomožna trditev: meje za `cos θ°` in `sin θ°` (`0 ≤ θ ≤ 57`); pogoje na meje preveri `norm_num`.
pomozno -/
theorem sc_meja (θ lc hc ls hs : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (c1 : lc < tC (θ * 3.1415926536 / 180) - tE θ) (c2 : tC (θ * 3.1415926536 / 180) + tE θ < hc)
    (s1 : ls < tS (θ * 3.1415926536 / 180) - tE θ) (s2 : tS (θ * 3.1415926536 / 180) + tE θ < hs) :
    (lc < cos (θ * π / 180) ∧ cos (θ * π / 180) < hc) ∧ ls < sin (θ * π / 180) ∧ sin (θ * π / 180) < hs := by
  have pb : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
    have h1 := pi_gt_d20; have h2 := pi_lt_d20; rw [abs_le]; constructor <;> norm_num at * <;> linarith
  set q := θ * 3.1415926536 / 180 with hq
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have ht := taylor_sin_cos q (by rw [abs_of_nonneg hq0, hq]; linarith); rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pb (by positivity)
  have d1 := abs_le.mp ((Real.abs_cos_sub_cos_le _ _).trans hd); have d2 := abs_le.mp ((Real.abs_sin_sub_sin_le _ _).trans hd)
  have t1 := abs_le.mp ht.1; have t2 := abs_le.mp ht.2; unfold tC tE at c1 c2; unfold tS tE at s1 s2; rw [← hq] at c1 c2 s1 s2
  exact ⟨⟨by linarith [d1.1, t1.1], by linarith [d1.2, t1.2]⟩, by linarith [d2.1, t2.1], by linarith [d2.2, t2.2]⟩
/-- Pomožna trditev: `cos θ° = sin (90 − θ)°` in `cos θ° = −cos (180 − θ)°`.
pomozno -/
theorem cos_kompl (θ : ℝ) : cos (θ * π / 180) = sin ((90 - θ) * π / 180) ∧ cos (θ * π / 180) = -cos ((180 - θ) * π / 180) := by
  rw [show (90 - θ) * π / 180 = π / 2 - θ * π / 180 by ring, Real.sin_pi_div_two_sub,
    show (180 - θ) * π / 180 = π - θ * π / 180 by ring, Real.cos_pi_sub, neg_neg]
  exact ⟨rfl, rfl⟩
/-- Pomožna trditev: iz `cos hi° < v < cos lo°` (`lo, hi ∈ [0, 180]`) sledi `lo < arccos v < hi` v stopinjah.
pomozno -/
theorem arccos_stopinj (v lo hi : ℝ) (h0 : 0 ≤ lo) (h1 : lo ≤ 180) (h2 : 0 ≤ hi) (h3 : hi ≤ 180)
    (a : cos (hi * π / 180) < v) (b : v < cos (lo * π / 180)) : lo < arccos v * 180 / π ∧ arccos v * 180 / π < hi := by
  have hp := Real.pi_pos; have v1 := (Real.neg_one_le_cos (hi * π / 180)).trans a.le; have v2 := b.le.trans (Real.cos_le_one _)
  have x := Real.strictAntiOn_arccos ⟨Real.neg_one_le_cos _, Real.cos_le_one _⟩ ⟨v1, v2⟩ a
  have y := Real.strictAntiOn_arccos ⟨v1, v2⟩ ⟨Real.neg_one_le_cos _, Real.cos_le_one _⟩ b
  rw [Real.arccos_cos (by positivity) (by nlinarith)] at x y; rw [lt_div_iff₀ hp, div_lt_iff₀ hp]
  constructor <;> linarith
/-- Pomožna trditev: iz `sin lo° < v·cos lo°` in `v·cos hi° < sin hi°` (`lo, hi ∈ [0, 57]`) sledi `lo < arctan v < hi` v stopinjah.
pomozno -/
theorem arctan_stopinj (v lo hi : ℝ) (h0 : 0 ≤ lo) (h1 : lo ≤ 57) (h2 : 0 ≤ hi) (h3 : hi ≤ 57)
    (hs1 : sin (lo * π / 180) < v * cos (lo * π / 180)) (hs2 : v * cos (hi * π / 180) < sin (hi * π / 180)) :
    lo < arctan v * 180 / π ∧ arctan v * 180 / π < hi := by
  have hp := Real.pi_pos; have m : ∀ θ : ℝ, 0 ≤ θ → θ ≤ 57 → -(π / 2) < θ * π / 180 ∧ θ * π / 180 < π / 2 :=
    fun θ a b => ⟨by nlinarith [mul_nonneg a hp.le], by nlinarith⟩
  have c1 := Real.cos_pos_of_mem_Ioo (m lo h0 h1); have c2 := Real.cos_pos_of_mem_Ioo (m hi h2 h3)
  have t1 : tan (lo * π / 180) < v := by rwa [Real.tan_eq_sin_div_cos, div_lt_iff₀ c1]
  have t2 : v < tan (hi * π / 180) := by rwa [Real.tan_eq_sin_div_cos, lt_div_iff₀ c2]
  have a1 := Real.arctan_strictMono t1; have a2 := Real.arctan_strictMono t2; rw [Real.arctan_tan (m lo h0 h1).1 (m lo h0 h1).2] at a1
  rw [Real.arctan_tan (m hi h2 h3).1 (m hi h2 h3).2] at a2; rw [lt_div_iff₀ hp, div_lt_iff₀ hp]; constructor <;> linarith

/-! ## Uganka: štiri naloge v 20 minutah -/
/-- Točke nalog A, B, C, D. -/
def tocke : Fin 4 → ℕ := ![2, 6, 8, 3]
/-- Čas nalog A, B, C, D v minutah. -/
def cas : Fin 4 → ℕ := ![3, 10, 18, 4]
/-- Uganka: C ima največ točk in traja `18` minut; ob njej v `20` minutah ne gre nobena druga naloga.
trditev: MAT-SS-4/vadbena-maturitetna-pola#uganka-c
besedilo: »C prinese največ točk, a sama pobere $18$ minut. Nobena druga naloga ne gre več zraven« -/
theorem uganka_c : (∀ i : Fin 4, i ≠ 2 → tocke i < tocke 2) ∧ cas 2 = 18 ∧ ∀ i : Fin 4, i ≠ 2 → 20 < cas 2 + cas i := by decide
example := uganka_c.2.2 0 (by decide)
/-- Uganka: A, B in D vzamejo `3 + 10 + 4 = 17` minut in prinesejo `2 + 6 + 3 = 11` točk; ob C ne gre
nobena druga naloga (`18 + 3 > 20`); nobena izbira nalog v `20` minutah ne prinese več kot `11` točk.
trditev: MAT-SS-4/vadbena-maturitetna-pola#uganka
besedilo: »A, B in D skupaj vzamejo $3 + 10 + 4 = 17$ minut in prinesejo $2 + 6 + 3 = 11$ točk. Najbogatejša naloga torej ni najboljša izbira.« -/
theorem uganka : (∑ i ∈ ({0, 1, 3} : Finset (Fin 4)), cas i = 3 + 10 + 4) ∧ 3 + 10 + 4 = 17 ∧
      (∑ i ∈ ({0, 1, 3} : Finset (Fin 4)), tocke i = 2 + 6 + 3) ∧ 2 + 6 + 3 = 11 ∧ (∀ i : Fin 4, i ≠ 2 → cas 2 + cas i > 20) ∧
      ∀ s : Finset (Fin 4), ∑ i ∈ s, cas i ≤ 20 → ∑ i ∈ s, tocke i ≤ 11 := by
  refine ⟨by decide, by norm_num, by decide, by norm_num, by decide, ?_⟩
  decide

/-! ## Razlaga: zgradba pole in čas za točko -/
/-- Razlaga 1 in 2: osnovna raven `20 + 40 = 60` točk (`8` kratkih po največ `3`, `6` krajših po `5` do `8`),
višja `40 + 20 = 60` (`2` nalogi po `9` do `11`); minut na točko `30 : 20 = 60 : 40 = 90 : 60 = 1,5`;
`1,5·3 = 4,5`, `1,5·7 = 10,5`; `90 − 15 = 75`, `75 : 60 = 1,25`; stolpci `5 + 25 + 50 + 10 = 90`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#cas-za-tocko
besedilo: »V vsaki vrstici pride na točko enako minut, $1{,}5$: $30 : 20 = 60 : 40 = 90 : 60 = 1{,}5$. To je **pravilo minute in pol**. Naloga s $k$ točkami naj ti vzame približno $$m = 1{,}5 \cdot k$$ minut. Kratka naloga s $3$ točkami ima torej $4{,}5$ minute, strukturirana s $7$ točkami $10{,}5$ minute. Pravilo ima luknjo: ne pusti časa za pregled pole in za preverjanje. Pametneje je prvih $5$ minut nameniti pregledu, zadnjih $10$ pa preverjanju. Za reševanje ostane $90 - 15 = 75$ minut, to je $75 : 60 = 1{,}25$ minute na točko.« -/
theorem cas_za_tocko : 20 + 40 = 60 ∧ 20 ≤ 8 * 3 ∧ 6 * 5 ≤ 40 ∧ 40 ≤ 6 * 8 ∧ 2 * 9 ≤ 20 ∧ 20 ≤ 2 * 11 ∧
      (30:ℝ) / 20 = 1.5 ∧ (60:ℝ) / 40 = 1.5 ∧ (90:ℝ) / 60 = 1.5 ∧ (1.5:ℝ) * 3 = 4.5 ∧
      (1.5:ℝ) * 7 = 10.5 ∧ 90 - 15 = 75 ∧ (75:ℝ) / 60 = 1.25 ∧ 5 + 25 + 50 + 10 = 90 := by norm_num
/-- Razlaga 2, tabela (kratke, krajše, dve dolgi, cela pola): v vsaki vrstici je minut na točko `1,5`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#minute-vrstice
besedilo: »V vsaki vrstici pride na točko enako minut, $1{,}5$: $30 : 20 = 60 : 40 = 90 : 60 = 1{,}5$« -/
theorem minute_vrstice : ([(20, 30), (40, 60), (20, 30), (60, 90)] : List (ℝ × ℝ)).map (fun v => v.2 / v.1) = [1.5, 1.5, 1.5, 1.5] ∧
      (30:ℝ) / 20 = 60 / 40 ∧ (60:ℝ) / 40 = 90 / 60 ∧ (90:ℝ) / 60 = 1.5 := by norm_num
/-- Razlaga 2: `m` minut za `k` točk je v istem razmerju kot `90` minut za `60` točk natanko tedaj, ko je `m = 1,5·k`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#minute-pravilo
besedilo: »$$m = 1{,}5 \cdot k$$« -/
theorem minute_pravilo (m k : ℝ) (hk : 0 < k) : m / k = 90 / 60 ↔ m = 1.5 * k := by
  rw [div_eq_div_iff hk.ne' (by norm_num)]; constructor <;> intro h <;> linarith
example := minute_pravilo 4.5 3 (by norm_num)
/-- Razlaga 2: po odštetih `5 + 10 = 15` minutah ostane `75` minut za `60` točk.
trditev: MAT-SS-4/vadbena-maturitetna-pola#minute-rezerva
besedilo: »Za reševanje ostane $90 - 15 = 75$ minut, to je $75 : 60 = 1{,}25$ minute na točko.« -/
theorem minute_rezerva : (90:ℝ) - (5 + 10) = 90 - 15 ∧ (90:ℝ) - 15 = 75 ∧ (75:ℝ) / 60 = 1.25 := by norm_num
/-- Razlaga 4: `log₃(x − 1) = 2` (pogoj `x > 1`) ⇔ `x − 1 = 3² = 9` ⇔ `x = 10`; Cenetov `x = 11` ni rešitev.
trditev: MAT-SS-4/vadbena-maturitetna-pola#razlaga-log
besedilo: »**Ana** zapiše $x - 1 = 9$, zato $x = 10$« -/
theorem razlaga_log (x : ℝ) (hx : 1 < x) : (Real.logb 3 (x - 1) = 2 ↔ x - 1 = 3 ^ 2) ∧ (Real.logb 3 (x - 1) = 2 ↔ x = 10) ∧
      Real.logb 3 (11 - 1) ≠ 2 := by
  have key : ∀ y : ℝ, 1 < y → (Real.logb 3 (y - 1) = 2 ↔ y - 1 = 3 ^ 2) := by
    intro y hy; rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by linarith), show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, rp]
    exact eq_comm
  refine ⟨key x hx, ?_, ?_⟩ <;> [(rw [key x hx]; constructor <;> intro h <;> linarith); (rw [Ne, key 11 (by norm_num)]; norm_num)]
example := razlaga_log 10 (by norm_num)
/-- Razlaga 5 (ključna beseda »deljiv«, izrek o ostanku): polinom `p` je deljiv z `x − a` natanko tedaj, ko je `p(a) = 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#izrek-o-ostanku
besedilo: »polinom $p$ je deljiv z $x - a$ natanko tedaj, ko je $p(a) = 0$« -/
theorem izrek_o_ostanku (p : Polynomial ℝ) (a : ℝ) : Polynomial.X - Polynomial.C a ∣ p ↔ p.eval a = 0 := Polynomial.dvd_iff_isRoot
/-- Razlaga 5: presečišče grafov funkcij `f` in `g` so točke, katerih abscisa reši enačbo `f(x) = g(x)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kljuc-presecisce
besedilo: »»presečišče« → enačba, $f(x) = g(x)$« -/
theorem kljuc_presecisce (f g : ℝ → ℝ) : {p : ℝ × ℝ | p.2 = f p.1} ∩ {p | p.2 = g p.1} = {p | f p.1 = g p.1 ∧ p.2 = f p.1} := by
  ext p; constructor <;> [(rintro ⟨h1, h2⟩; exact ⟨h1.symm.trans h2, h1⟩); (rintro ⟨h1, h2⟩; exact ⟨h2, h2.trans h1⟩)]
/-- Razlaga 5: `logₐ x` obstaja (enačba `aʸ = x` ima rešitev `y`) natanko za `x > 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kljuc-log
besedilo: »»$\log_a x$« → pogoj, $x > 0$« -/
theorem kljuc_log (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (∃ y : ℝ, a ^ y = x) ↔ 0 < x :=
  ⟨fun ⟨y, h⟩ => h ▸ Real.rpow_pos_of_pos ha y, fun hx => ⟨logb a x, Real.rpow_logb ha ha1 hx⟩⟩
example := kljuc_log 2 8 (by norm_num) (by norm_num)
/-- Razlaga 5: vektorja v prostoru oklepata pravi kot (`π/2`) natanko tedaj, ko je skalarni produkt `a₁b₁ + a₂b₂ + a₃b₃` enak `0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kljuc-pravokotna
besedilo: »»pravokotna« → produkt, $\vec a \cdot \vec b = 0$« -/
theorem kljuc_pravokotna (a b : EuclideanSpace ℝ (Fin 3)) :
    InnerProductGeometry.angle a b = π / 2 ↔ a 0 * b 0 + a 1 * b 1 + a 2 * b 2 = 0 := by
  rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, PiLp.inner_apply, Fin.sum_univ_three]
  simp only [RCLike.inner_apply, conj_trivial]; rw [mul_comm (b 0), mul_comm (b 1), mul_comm (b 2)]
/-- Razlaga 5: ostanek pri deljenju `p` z `x − a` je `p(a)`, zato je `p` deljiv z `x − a` natanko za `p(a) = 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kljuc-deljiv
besedilo: »»deljiv« → ostanek, $p(a) = 0$« -/
theorem kljuc_deljiv (p : Polynomial ℝ) (a : ℝ) : p %ₘ (Polynomial.X - Polynomial.C a) = Polynomial.C (p.eval a) ∧
      (Polynomial.X - Polynomial.C a ∣ p ↔ p.eval a = 0) := ⟨Polynomial.modByMonic_X_sub_C_eq_C_eval p a, Polynomial.dvd_iff_isRoot⟩
/-- Razlaga 5: racionalna funkcija `p/q` (`q ≠ 0`, `p(a) ≠ 0`) ima v `a` pol (`|p(x)/q(x)| → ∞`) natanko tedaj, ko je `q(a) = 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kljuc-pol
besedilo: »»pol« → ulomek, $q(x) = 0$« -/
theorem kljuc_pol (p q : Polynomial ℝ) (a : ℝ) (hq : q ≠ 0) (hp : p.eval a ≠ 0) :
    Tendsto (fun x => |p.eval x / q.eval x|) (𝓝[≠] a) atTop ↔ q.eval a = 0 := by
  have cp : Tendsto (fun x => p.eval x) (𝓝[≠] a) (𝓝 (p.eval a)) := p.continuous.continuousAt.tendsto.mono_left
    nhdsWithin_le_nhds
  have cq : Tendsto (fun x => q.eval x) (𝓝[≠] a) (𝓝 (q.eval a)) := q.continuous.continuousAt.tendsto.mono_left
    nhdsWithin_le_nhds
  constructor
  · intro h
    by_contra h0
    exact not_tendsto_nhds_of_tendsto_atTop h _ (cp.div cq h0).abs
  · intro h0; have fin : {x | q.eval x = 0}.Finite := Polynomial.finite_setOfPred_isRoot hq; have ev : ∀ᶠ x in 𝓝[≠] a, q.eval x ≠ 0 := by
      have := (fin.subset (Set.sdiff_subset (t := {a}))).isClosed.isOpen_compl.mem_nhds
        (show a ∈ ({x | q.eval x = 0} \ {a})ᶜ from fun h => h.2 rfl)
      filter_upwards [nhdsWithin_le_nhds this, self_mem_nhdsWithin] with x hx hxa h
      exact hx ⟨h, hxa⟩
    have hz : Tendsto (fun x => |q.eval x|) (𝓝[≠] a) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨by simpa [h0] using cq.abs, ?_⟩
      filter_upwards [ev] with x hx using abs_pos.mpr hx
    simp only [div_eq_mul_inv, abs_mul, abs_inv]; exact cp.abs.pos_mul_atTop (abs_pos.mpr hp) (tendsto_inv_nhdsGT_zero.comp hz)
example := kljuc_pol 1 Polynomial.X 0 Polynomial.X_ne_zero (by simp)
/-- Razlaga 5 (ključna beseda »natančno«): `sin 60° = √3/2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#sin60
besedilo: »$\sin 60° = \tfrac{\sqrt{3}}{2}$« -/
theorem sin60 : Real.sin (60 * (π / 180)) = Real.sqrt 3 / 2 := by rw [show 60 * (π / 180) = π / 3 by ring, Real.sin_pi_div_three]
/-- Razlaga 6 (simulacija): kvadratna funkcija `(x − 2)² − 1` ima ničli `1` in `3` ter teme `(2, −1)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#simulacija
besedilo: »Preberi ničli $1$ in $3$ ter teme $(2, -1)$« -/
theorem simulacija : (∀ x : ℝ, (x - 2) ^ 2 - 1 = 0 ↔ x = 1 ∨ x = 3) ∧ (∀ x : ℝ, -1 ≤ (x - 2) ^ 2 - 1) ∧ ((2:ℝ) - 2) ^ 2 - 1 = -1 := by
  refine ⟨fun x => ⟨fun h => ?_, ?_⟩, fun x => by nlinarith [sq_nonneg (x - 2)], by norm_num⟩
  · have : (x - 1) * (x - 3) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h1 | h1
    exacts [.inl (by linarith), .inr (by linarith)]
  · rintro (rfl | rfl) <;> norm_num
/-- Primer 1, formula: zaporedje, v katerem je vsak člen `q`-kratnik prejšnjega, je `Pₙ = P₀·qⁿ`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#lokvanji-formula
besedilo: »Površine po tednih so geometrijsko zaporedje: $P_n = P_0 \cdot q^n$« -/
theorem lokvanji_formula (P : ℕ → ℝ) (q : ℝ) (h : ∀ n, P (n + 1) = q * P n) (n : ℕ) : P n = P 0 * q ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [h, ih]; ring
example := lokvanji_formula (fun n => 3 * 3 ^ n) 3 (fun n => by ring) 4
/-- Primer 1, korak 1: površina se začne s `3` in se vsak teden potroji; `243` doseže, ko je `3·3ⁿ = 243`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#lokvanji-k1
besedilo: »Besede »vsak teden se potroji« pomenijo geometrijsko zaporedje s $q = 3$, zato velja enačba $3 \cdot 3^n = 243$.« -/
theorem lokvanji_k1 (P : ℕ → ℝ) (h0 : P 0 = 3) (h : ∀ n, P (n + 1) = 3 * P n) (n : ℕ) :
    P n = 3 * 3 ^ n ∧ (P n = 243 ↔ 3 * (3:ℝ) ^ n = 243) := by
  have := lokvanji_formula P 3 h n; rw [h0] at this; rw [this]; exact ⟨rfl, Iff.rfl⟩
example := lokvanji_k1 (fun n => 3 * 3 ^ n) (by norm_num) (fun n => by ring) 4

/-! ## Primer 1: lokvanji -/
/-- Primer 1: `3·3ⁿ = 243` ⇔ `3ⁿ = 81 = 3⁴` ⇔ `n = 4` (za realni `n`); preverba `3·3⁴ = 3·81 = 243`; zaporedje `3, 9, 27, 81, 243`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#primer1
besedilo: »Delimo s $3$: $3^n = 81 = 3^4$. Potenci z enako osnovo sta enaki, ko sta enaka eksponenta, zato $n = 4$.« -/
theorem primer1 : (∀ n : ℝ, 3 * (3:ℝ) ^ n = 243 ↔ (3:ℝ) ^ n = 81) ∧ (81:ℝ) = 3 ^ 4 ∧
      (∀ n : ℝ, 3 * (3:ℝ) ^ n = 243 ↔ n = 4) ∧ 3 * (3:ℝ) ^ 4 = 3 * 81 ∧ (3:ℝ) * 81 = 243 ∧
      (List.range 5).map (fun k => 3 * 3 ^ k) = [3, 9, 27, 81, 243] := by
  have h1 : ∀ n : ℝ, 3 * (3:ℝ) ^ n = 243 ↔ (3:ℝ) ^ n = 81 := fun n => by
    constructor <;> intro h <;> linarith
  refine ⟨h1, by norm_num, fun n => ?_, by norm_num, by norm_num, by decide⟩
  rw [h1, show (81:ℝ) = 3 ^ ((4:ℕ):ℝ) by rw [rp]; norm_num]
  constructor
  · intro h; have := (Real.rpow_right_inj (by norm_num : (0:ℝ) < 3) (by norm_num)).mp h
    exact_mod_cast this
  · rintro rfl; norm_num
/-- Primer 1, korak 3.
trditev: MAT-SS-4/vadbena-maturitetna-pola#lokvanji-k3
besedilo: »Preverba: $3 \cdot 3^4 = 3 \cdot 81 = 243$.« -/
theorem lokvanji_k3 : 3 * (3:ℝ) ^ 4 = 3 * 81 ∧ 3 * (81:ℝ) = 243 := by norm_num

/-! ## Primer 2: jesenski dan -/
/-- Temperatura iz primera 2: `T(t) = −t²/4 + 3t + 2`. -/
noncomputable def T₂ (t : ℝ) : ℝ := -(1 / 4) * t ^ 2 + 3 * t + 2
/-- Primer 2 a): `T(0) = 2` in `T(12) = −36 + 36 + 2 = 2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#primer2-a
besedilo: »a) $T(0) = 2$ in $T(12) = -36 + 36 + 2 = 2$,« -/
theorem primer2_a : T₂ 0 = 2 ∧ T₂ 12 = -36 + 36 + 2 ∧ (-36:ℝ) + 36 + 2 = 2 := by norm_num [T₂]
/-- Primer 2 b): `T'(t) = −t/2 + 3`, ničla `t = 6`; pred njo je odvod pozitiven, za njo negativen;
`T(6) = −9 + 18 + 2 = 11` je največja temperatura; `6 + 6 = 12` (ob 12. uri).
trditev: MAT-SS-4/vadbena-maturitetna-pola#primer2-b
besedilo: »b) Odvod je $T'(t) = -\frac{1}{2}t + 3$. Enačba $-\frac{1}{2}t + 3 = 0$ da $t = 6$. 3. b) Pred $t = 6$ je odvod pozitiven, za njim negativen, zato je tam maksimum: $T(6) = -9 + 18 + 2 = 11$. 4. b) Čas $t = 6$ pomeni šest ur po 6. uri. Najtopleje je ob 12. uri, ko je $11\,°\mathrm{C}$.« -/
theorem primer2_b : (∀ t, HasDerivAt T₂ (-(1 / 2) * t + 3) t) ∧ (∀ t : ℝ, -(1 / 2) * t + 3 = 0 ↔ t = 6) ∧
      (∀ t : ℝ, t < 6 → 0 < -(1 / 2) * t + 3) ∧ (∀ t : ℝ, 6 < t → -(1 / 2) * t + 3 < 0) ∧
      T₂ 6 = -9 + 18 + 2 ∧ (-9:ℝ) + 18 + 2 = 11 ∧ (∀ t, T₂ t ≤ 11) ∧ 6 + 6 = 12 := by
  refine ⟨fun t => ?_, fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun t h => by linarith, fun t h => by linarith, by norm_num [T₂], by norm_num,
    fun t => by unfold T₂; nlinarith [sq_nonneg (t - 6)], by norm_num⟩
  unfold T₂; exact ((((hasDerivAt_pow 2 t).const_mul (-(1 / 4))).add ((hasDerivAt_id' t).const_mul 3)).add_const 2)
    |>.congr_deriv (by norm_num; ring)
/-- Primer 2, formula: v točki lokalnega maksimuma je odvod enak `0` (Fermatov izrek).
trditev: MAT-SS-4/vadbena-maturitetna-pola#dan-formula
besedilo: »Največja vrednost: $T'(t) = 0$« -/
theorem dan_formula (T : ℝ → ℝ) (T' t : ℝ) (h : HasDerivAt T T' t) (hm : IsLocalMax T t) : T' = 0 := hm.hasDerivAt_eq_zero h
example := dan_formula T₂ _ 6 (primer2_b.1 6)
  (Filter.Eventually.of_forall fun t => (primer2_b.2.2.2.2.2.2.1 t).trans (by norm_num [T₂]))
/-- Primer 2 b), korak 2: odvod in njegova edina ničla.
trditev: MAT-SS-4/vadbena-maturitetna-pola#dan-k2
besedilo: »b) Odvod je $T'(t) = -\frac{1}{2}t + 3$. Enačba $-\frac{1}{2}t + 3 = 0$ da $t = 6$.« -/
theorem dan_k2 : (∀ t, HasDerivAt T₂ (-(1 / 2) * t + 3) t) ∧ ∀ t : ℝ, -(1 / 2) * t + 3 = 0 ↔ t = 6 := ⟨primer2_b.1, primer2_b.2.1⟩
/-- Primer 2 b), korak 3: predznak odvoda in največja vrednost.
trditev: MAT-SS-4/vadbena-maturitetna-pola#dan-k3
besedilo: »b) Pred $t = 6$ je odvod pozitiven, za njim negativen, zato je tam maksimum: $T(6) = -9 + 18 + 2 = 11$.« -/
theorem dan_k3 : {t : ℝ | 0 < -(1 / 2) * t + 3} = Iio 6 ∧ {t : ℝ | -(1 / 2) * t + 3 < 0} = Ioi 6 ∧
    (∀ t, T₂ t ≤ T₂ 6) ∧ T₂ 6 = -9 + 18 + 2 ∧ (-9:ℝ) + 18 + 2 = 11 := by
  refine ⟨?_, ?_, fun t => (primer2_b.2.2.2.2.2.2.1 t).trans (by norm_num [T₂]), by norm_num [T₂], by norm_num⟩ <;>
    ext t <;> simp only [Set.mem_ofPred_eq, mem_Iio, mem_Ioi] <;> constructor <;> intro h <;> linarith
/-- Primer 2 b), korak 4: ob `6 + 6 = 12.` uri je `11 °C`; to je največja temperatura, dosežena samo pri `t = 6`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#dan-k4
besedilo: »b) Čas $t = 6$ pomeni šest ur po 6. uri. Najtopleje je ob 12. uri, ko je $11\,°\mathrm{C}$.« -/
theorem dan_k4 : 6 + 6 = 12 ∧ T₂ 6 = 11 ∧ (∀ t, T₂ t ≤ 11) ∧ ∀ t, T₂ t = 11 ↔ t = 6 := by
  refine ⟨rfl, by norm_num [T₂], primer2_b.2.2.2.2.2.2.1, fun t => ⟨fun h => ?_, fun h => by rw [h]; norm_num [T₂]⟩⟩
  have : (t - 6) ^ 2 = 0 := by unfold T₂ at h; linarith
  exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this)
/-- Primer 2 c): `T(t) > 10` ⇔ `t² − 12t + 32 < 0` ⇔ `(t − 4)(t − 8) < 0` ⇔ `4 < t < 8`, torej med
`6 + 4 = 10.` in `6 + 8 = 14.` uro; Rok dobi `1 + 2 + 2 = 5` točk.
trditev: MAT-SS-4/vadbena-maturitetna-pola#primer2-c
besedilo: »c) Neenačba $-\frac{1}{4}t^2 + 3t + 2 > 10$; pomnožimo z $-4$ in obrnemo neenačaj: $t^2 - 12t + 32 < 0$. 6. c) Razcep $(t - 4)(t - 8)$ da ničli $4$ in $8$. Parabola je odprta navzgor, zato je negativna med ničlama: $4 < t < 8$. 7. c) Odgovor: topleje kot $10\,°\mathrm{C}$ je med 10. in 14. uro.« -/
theorem primer2_c (t : ℝ) : (T₂ t > 10 ↔ t ^ 2 - 12 * t + 32 < 0) ∧ t ^ 2 - 12 * t + 32 = (t - 4) * (t - 8) ∧
      (T₂ t > 10 ↔ 4 < t ∧ t < 8) ∧ 6 + 4 = 10 ∧ 6 + 8 = 14 ∧ 1 + 2 + 2 = 5 := by
  have h1 : T₂ t > 10 ↔ t ^ 2 - 12 * t + 32 < 0 := by
    unfold T₂; constructor <;> intro h <;> linarith
  refine ⟨h1, by ring, ?_, by norm_num, by norm_num, by norm_num⟩; rw [h1]
  constructor
  · intro h; constructor <;> nlinarith
  · rintro ⟨h4, h8⟩; nlinarith
/-- Primer 2 c), korak 5: množenje neenačbe z `−4` obrne neenačaj.
trditev: MAT-SS-4/vadbena-maturitetna-pola#dan-k5
besedilo: »c) Neenačba $-\frac{1}{4}t^2 + 3t + 2 > 10$; pomnožimo z $-4$ in obrnemo neenačaj: $t^2 - 12t + 32 < 0$.« -/
theorem dan_k5 (t : ℝ) : -(1 / 4) * t ^ 2 + 3 * t + 2 > 10 ↔ t ^ 2 - 12 * t + 32 < 0 := by constructor <;> intro h <;> linarith
/-- Primer 2 c), korak 6: ničli in predznak kvadratne funkcije.
trditev: MAT-SS-4/vadbena-maturitetna-pola#dan-k6
besedilo: »c) Razcep $(t - 4)(t - 8)$ da ničli $4$ in $8$. Parabola je odprta navzgor, zato je negativna med ničlama: $4 < t < 8$.« -/
theorem dan_k6 (t : ℝ) : t ^ 2 - 12 * t + 32 = (t - 4) * (t - 8) ∧ ((t - 4) * (t - 8) = 0 ↔ t = 4 ∨ t = 8) ∧
    (t ^ 2 - 12 * t + 32 < 0 ↔ 4 < t ∧ t < 8) :=
  ⟨by ring, by rw [mul_eq_zero, sub_eq_zero, sub_eq_zero], (primer2_c t).1.symm.trans (primer2_c t).2.2.1⟩
/-- Primer 2, Rokove točke: `1` od `1`, `2` od `3` in `2` od `3`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#dan-rok
besedilo: »Po tem točkovniku dobi $1 + 2 + 2 = 5$ od $7$ točk.« -/
theorem dan_rok : 1 + (3 - 1) + (3 - 1) = 5 ∧ 1 + 2 + 2 = 5 ∧ 1 + 3 + 3 = 7 := by decide
/-- Primer 3, formula: če je `v` (zvezna) hitrost spreminjanja vodostaja `h`, na intervalu z `v(t) > 0` vodostaj
narašča, dvig pa je `h(b) − h(a) = ∫ₐᵇ v(t) dt`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naliv-formula
besedilo: »Vodostaj narašča, kjer je $v(t) > 0$. Dvig: $\Delta h = \int_a^b v(t)\,dt$« -/
theorem naliv_formula (h v : ℝ → ℝ) (a b : ℝ) (hd : ∀ t, HasDerivAt h (v t) t) (hc : Continuous v)
    (hp : ∀ t ∈ Ioo a b, 0 < v t) : StrictMonoOn h (Icc a b) ∧ h b - h a = ∫ t in a..b, v t := by
  refine ⟨strictMonoOn_of_deriv_pos (convex_Icc a b) (fun t _ => (hd t).continuousAt.continuousWithinAt) ?_,
    (newton_leibniz h v a b hd hc).symm⟩
  intro t ht; rw [interior_Icc] at ht; rw [(hd t).deriv]; exact hp t ht

/-! ## Primer 3: vodostaj po nalivu -/
/-- Primer 3, korak 1: `v(t) = 6t − t² = t(6 − t)` je pozitivna natanko za `0 < t < 6`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#primer3-narasca
besedilo: »Razcep $v(t) = t(6 - t)$ ima ničli $0$ in $6$. Parabola je odprta navzdol, zato je $v(t) > 0$ med ničlama.« -/
theorem primer3_narasca (t : ℝ) : 6 * t - t ^ 2 = t * (6 - t) ∧ (0 < 6 * t - t ^ 2 ↔ 0 < t ∧ t < 6) := by
  refine ⟨by ring, ⟨fun h => ?_, fun ⟨h0, h6⟩ => by nlinarith⟩⟩
  by_contra hn
  rw [not_and_or, not_lt, not_lt] at hn; rcases hn with hn | hn <;> nlinarith
/-- Primer 3, korak 3: odvod funkcije `3t² − t³/3` je `6t − t²`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naliv-k3
besedilo: »Primitivna funkcija je $3t^2 - \frac{t^3}{3}$.« -/
theorem naliv_k3 (t : ℝ) : HasDerivAt (fun t : ℝ => 3 * t ^ 2 - t ^ 3 / 3) (6 * t - t ^ 2) t :=
  (((hasDerivAt_pow 2 t).const_mul 3).sub ((hasDerivAt_pow 3 t).div_const 3)).congr_deriv (by norm_num; ring)
example := naliv_formula _ _ 0 6 naliv_k3 (by fun_prop) (fun t ht => by nlinarith [ht.1, ht.2])
/-- Primer 3, korak 2: za vsak vodostaj `h` s hitrostjo spreminjanja `6t − t²` je dvig `Δh = h(6) − h(0)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naliv-k2
besedilo: »Dvig je integral hitrosti po času: $\Delta h = \int_0^6 (6t - t^2)\,dt$.« -/
theorem naliv_k2 (h : ℝ → ℝ) (hd : ∀ t, HasDerivAt h (6 * t - t ^ 2) t) : h 6 - h 0 = ∫ t in (0:ℝ)..6, (6 * t - t ^ 2) :=
  (newton_leibniz h _ 0 6 hd (by fun_prop)).symm
example := naliv_k2 _ naliv_k3
/-- Primer 3, koraki 2–4 in premisli: `Δh = ∫₀⁶ (6t − t²) dt = [3t² − t³/3]₀⁶ = 3·36 − 216/3 = 108 − 72 = 36`;
največja hitrost `v(3) = 9`, zato je dvig manjši od `6·9 = 54`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#primer3-dvig
besedilo: »$3 \cdot 36 - \frac{216}{3} = 108 - 72 = 36$, vodostaj se dvigne za $36\,\mathrm{cm}$. Smiselnost: največja hitrost je $v(3) = 9\,\mathrm{cm/h}$, v šestih urah torej manj kot $6 \cdot 9 = 54\,\mathrm{cm}$. Rezultat $36\,\mathrm{cm}$ je pod to mejo.« -/
theorem primer3_dvig : ∫ t in (0:ℝ)..6, (6 * t - t ^ 2) = 36 ∧ (∀ t : ℝ, 6 * t - t ^ 2 ≤ 9) ∧ 6 * (3:ℝ) - 3 ^ 2 = 9 ∧
      (6:ℝ) * 9 = 54 ∧ (36:ℝ) < 54 := by
  have hF : ∀ t, HasDerivAt (fun t : ℝ => 3 * t ^ 2 - t ^ 3 / 3) (6 * t - t ^ 2) t := by
    intro t; exact (((hasDerivAt_pow 2 t).const_mul 3).sub ((hasDerivAt_pow 3 t).div_const 3)).congr_deriv
      (by norm_num; ring)
  refine ⟨?_, fun t => by nlinarith [sq_nonneg (t - 3)], by norm_num, by norm_num, by norm_num⟩
  calc ∫ t in (0:ℝ)..6, (6 * t - t ^ 2)
      = (3 * 6 ^ 2 - 6 ^ 3 / 3) - (3 * 0 ^ 2 - 0 ^ 3 / 3) := newton_leibniz _ _ 0 6 hF (by fun_prop)
    _ = 3 * 36 - 216 / 3 := by norm_num
    _ = 108 - 72 := by norm_num
    _ = 36 := by norm_num

/-! ## Pola 1, naloge 1–8 -/
/-- Naloga 1: `4ˣ⁺¹ = (2²)ˣ⁺¹ = 2²ˣ⁺²`; `2³ˣ⁻¹ = 2²ˣ⁺²` ⇔ `3x − 1 = 2x + 2` ⇔ `x = 3`; preverba `2⁸ = 256 = 4⁴`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga1
besedilo: »$4^{x + 1} = (2^2)^{x + 1} = 2^{2x + 2}$, zato dobimo enačbo $2^{3x - 1} = 2^{2x + 2}$. 2. Osnovi sta enaki, zato sta enaka eksponenta: enačba $3x - 1 = 2x + 2$ da $x = 3$.« -/
theorem naloga1 : (∀ x : ℝ, (4:ℝ) ^ (x + 1) = (2:ℝ) ^ (2 * x + 2)) ∧
      (∀ x : ℝ, (2:ℝ) ^ (3 * x - 1) = (4:ℝ) ^ (x + 1) ↔ x = 3) ∧ (2:ℝ) ^ 8 = 256 ∧ (4:ℝ) ^ 4 = 256 := by
  have h4 : ∀ x : ℝ, (4:ℝ) ^ (x + 1) = (2:ℝ) ^ (2 * x + 2) := by
    intro x; rw [show (4:ℝ) = 2 ^ (2:ℝ) by rw [show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, rp]; norm_num,
      ← Real.rpow_mul (by norm_num)]
    ring_nf
  refine ⟨h4, fun x => ?_, by norm_num, by norm_num⟩
  rw [h4]
  constructor <;> [(intro h; have := (Real.rpow_right_inj (by norm_num : (0:ℝ) < 2) (by norm_num)).mp h; linarith); (rintro rfl; norm_num)]
/-- Naloga 1, korak 1: obe strani zapišemo s potenco z osnovo `2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga1-k1
besedilo: »$4^{x + 1} = (2^2)^{x + 1} = 2^{2x + 2}$, zato dobimo enačbo $2^{3x - 1} = 2^{2x + 2}$.« -/
theorem naloga1_k1 (x : ℝ) : (4:ℝ) ^ (x + 1) = ((2:ℝ) ^ 2) ^ (x + 1) ∧ ((2:ℝ) ^ 2) ^ (x + 1) = 2 ^ (2 * x + 2) ∧
    ((2:ℝ) ^ (3 * x - 1) = 4 ^ (x + 1) ↔ (2:ℝ) ^ (3 * x - 1) = 2 ^ (2 * x + 2)) := by
  have h : (4:ℝ) = 2 ^ 2 := by norm_num
  exact ⟨by rw [h], by rw [← h, naloga1.1], by rw [naloga1.1]⟩
/-- Naloga 1, korak 2: enaki osnovi, zato enaka eksponenta.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga1-k2
besedilo: »Osnovi sta enaki, zato sta enaka eksponenta: enačba $3x - 1 = 2x + 2$ da $x = 3$.« -/
theorem naloga1_k2 (x : ℝ) : ((2:ℝ) ^ (3 * x - 1) = 2 ^ (2 * x + 2) ↔ 3 * x - 1 = 2 * x + 2) ∧ (3 * x - 1 = 2 * x + 2 ↔ x = 3) :=
  ⟨Real.rpow_right_inj (by norm_num) (by norm_num), by constructor <;> intro h <;> linarith⟩
/-- Naloga 1, korak 3: pri `x = 3` sta eksponenta `8` in `4`, obe strani sta `256`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga1-k3
besedilo: »Preverba: $2^8 = 256$ in $4^4 = 256$.« -/
theorem naloga1_k3 : 3 * 3 - 1 = 8 ∧ 3 + 1 = 4 ∧ (2:ℝ) ^ 8 = 256 ∧ (4:ℝ) ^ 4 = 256 := by norm_num
/-- Naloga 1, korak 4: množica rešitev je `{3}`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga1-odgovor
besedilo: »Odgovor: rešitev je $x = 3$.« -/
theorem naloga1_odgovor : {x : ℝ | (2:ℝ) ^ (3 * x - 1) = 4 ^ (x + 1)} = {3} := Set.ext naloga1.2.1
/-- Naloga 2: `x² − 2x − 3 = x + 1` ⇔ `x² − 3x − 4 = (x − 4)(x + 1) = 0` ⇔ `x = 4` ali `x = −1`;
`g(4) = 5`, `g(−1) = 0`: presečišči `A(4, 5)` in `B(−1, 0)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga2
besedilo: »Odgovor: presečišči sta $A(4, 5)$ in $B(-1, 0)$.« -/
theorem naloga2 (x : ℝ) : (x ^ 2 - 2 * x - 3 = x + 1 ↔ x ^ 2 - 3 * x - 4 = 0) ∧ x ^ 2 - 3 * x - 4 = (x - 4) * (x + 1) ∧
      (x ^ 2 - 2 * x - 3 = x + 1 ↔ x = 4 ∨ x = -1) ∧ (4:ℝ) + 1 = 5 ∧ (-1:ℝ) + 1 = 0 := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, ⟨fun h => ?_, ?_⟩, by norm_num, by norm_num⟩
  · have : (x - 4) * (x + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h1 | h1
    exacts [.inl (by linarith), .inr (by linarith)]
  · rintro (rfl | rfl) <;> norm_num
/-- Naloga 2, korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga2-k1
besedilo: »V presečišču velja enačba $x^2 - 2x - 3 = x + 1$, torej $x^2 - 3x - 4 = 0$.« -/
theorem naloga2_k1 (x : ℝ) : x ^ 2 - 2 * x - 3 = x + 1 ↔ x ^ 2 - 3 * x - 4 = 0 := (naloga2 x).1
/-- Naloga 2, korak 2.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga2-k2
besedilo: »Razcep $(x - 4)(x + 1) = 0$ da $x_1 = 4$ in $x_2 = -1$.« -/
theorem naloga2_k2 (x : ℝ) : x ^ 2 - 3 * x - 4 = (x - 4) * (x + 1) ∧ ((x - 4) * (x + 1) = 0 ↔ x = 4 ∨ x = -1) := by
  refine ⟨by ring, ?_⟩; rw [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
/-- Naloga 2, korak 3: ordinati iz `g(x) = x + 1`; enaki sta tudi `f(4) = 5` in `f(−1) = 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga2-k3
besedilo: »$g(4) = 5$ in $g(-1) = 0$.« -/
theorem naloga2_k3 : (fun x : ℝ => x + 1) 4 = 5 ∧ (fun x : ℝ => x + 1) (-1) = 0 ∧
    (fun x : ℝ => x ^ 2 - 2 * x - 3) 4 = 5 ∧ (fun x : ℝ => x ^ 2 - 2 * x - 3) (-1) = 0 := by norm_num
/-- Naloga 3: `sin 120° = sin 60° = √3/2`, `cos 150° = −cos 30° = −√3/2`; izraz je
`(√3/2)/(1 + √3/2) = √3/(2 + √3) = √3(2 − √3)/(4 − 3) = 2√3 − 3`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga3
besedilo: »Odgovor: vrednost izraza je $2\sqrt{3} - 3$.« -/
theorem naloga3 : Real.sin (120 * (π / 180)) = Real.sin (60 * (π / 180)) ∧ Real.sin (60 * (π / 180)) = Real.sqrt 3 / 2 ∧
      Real.cos (150 * (π / 180)) = -Real.cos (30 * (π / 180)) ∧ Real.cos (30 * (π / 180)) = Real.sqrt 3 / 2 ∧
      Real.sin (120 * (π / 180)) / (1 - Real.cos (150 * (π / 180))) = (Real.sqrt 3 / 2) / (1 + Real.sqrt 3 / 2) ∧
      (Real.sqrt 3 / 2) / (1 + Real.sqrt 3 / 2) = Real.sqrt 3 / (2 + Real.sqrt 3) ∧
      Real.sqrt 3 / (2 + Real.sqrt 3) = Real.sqrt 3 * (2 - Real.sqrt 3) / (4 - 3) ∧
      Real.sqrt 3 * (2 - Real.sqrt 3) / (4 - 3) = 2 * Real.sqrt 3 - 3 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num); have s120 : Real.sin (120 * (π / 180)) = Real.sin (60 * (π / 180)) := by
    rw [show 120 * (π / 180) = π - 60 * (π / 180) by ring, Real.sin_pi_sub]
  have s60 := sin60; have c150 : Real.cos (150 * (π / 180)) = -Real.cos (30 * (π / 180)) := by
    rw [show 150 * (π / 180) = π - 30 * (π / 180) by ring, Real.cos_pi_sub]
  have c30 : Real.cos (30 * (π / 180)) = Real.sqrt 3 / 2 := by
    rw [show 30 * (π / 180) = π / 6 by ring, Real.cos_pi_div_six]
  have hp : 0 < 2 + Real.sqrt 3 := by positivity
  refine ⟨s120, s60, c150, c30, by rw [s120, s60, c150, c30, sub_neg_eq_add], ?_, ?_, ?_⟩
  · rw [div_eq_div_iff (by positivity) hp.ne']; ring
  · rw [div_eq_div_iff hp.ne' (by norm_num)]; linear_combination Real.sqrt 3 * h3
  · rw [show (4:ℝ) - 3 = 1 by norm_num, div_one]; linear_combination -h3
/-- Naloga 3, korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga3-k1
besedilo: »$\sin 120° = \sin 60° = \frac{\sqrt{3}}{2}$ in $\cos 150° = -\cos 30° = -\frac{\sqrt{3}}{2}$.« -/
theorem naloga3_k1 : sin (120 * (π / 180)) = sin (60 * (π / 180)) ∧
    sin (60 * (π / 180)) = √3 / 2 ∧ cos (150 * (π / 180)) = -cos (30 * (π / 180)) ∧ -cos (30 * (π / 180)) = -(√3 / 2) :=
  ⟨naloga3.1, naloga3.2.1, naloga3.2.2.1, by rw [naloga3.2.2.2.1]⟩
/-- Naloga 3, korak 2: vrednosti vstavimo v `sin 120°/(1 − cos 150°)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga3-k2
besedilo: »Izraz je $\dfrac{\frac{\sqrt{3}}{2}}{1 + \frac{\sqrt{3}}{2}} = \dfrac{\sqrt{3}}{2 + \sqrt{3}}$.« -/
theorem naloga3_k2 : sin (120 * (π / 180)) / (1 - cos (150 * (π / 180))) = (√3 / 2) / (1 + √3 / 2) ∧
    (√3 / 2) / (1 + √3 / 2) = √3 / (2 + √3) := ⟨naloga3.2.2.2.2.1, naloga3.2.2.2.2.2.1⟩
/-- Naloga 3, korak 3: razširitev z `2 − √3`; imenovalec je `(2 + √3)(2 − √3) = 4 − 3`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga3-k3
besedilo: »Razširimo z $2 - \sqrt{3}$: $\dfrac{\sqrt{3}\,(2 - \sqrt{3})}{4 - 3} = 2\sqrt{3} - 3$.« -/
theorem naloga3_k3 : (2 + √3) * (2 - √3) = 4 - 3 ∧ √3 / (2 + √3) = √3 * (2 - √3) / (4 - 3) ∧ √3 * (2 - √3) / (4 - 3) = 2 * √3 - 3 :=
  ⟨by linear_combination -Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num), naloga3.2.2.2.2.2.2⟩
/-- Naloga 4: `p(2) = 8 + 4a − 8 − 4 = 0` ⇔ `a = 1`; tedaj
`p(x) = x²(x + 1) − 4(x + 1) = (x + 1)(x² − 4) = (x + 1)(x − 2)(x + 2)`, ničle `−2`, `−1`, `2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga4
besedilo: »Odgovor: $a = 1$, ničle so $-2$, $-1$ in $2$.« -/
theorem naloga4 : (∀ a : ℝ, (2:ℝ) ^ 3 + a * 2 ^ 2 - 4 * 2 - 4 = 8 + 4 * a - 8 - 4) ∧ (∀ a : ℝ, 8 + 4 * a - 8 - 4 = 0 ↔ a = 1) ∧
      (∀ x : ℝ, x ^ 3 + x ^ 2 - 4 * x - 4 = x ^ 2 * (x + 1) - 4 * (x + 1) ∧ x ^ 2 * (x + 1) - 4 * (x + 1) = (x + 1) * (x ^ 2 - 4) ∧
        (x + 1) * (x ^ 2 - 4) = (x + 1) * (x - 2) * (x + 2)) ∧ ∀ x : ℝ, x ^ 3 + x ^ 2 - 4 * x - 4 = 0 ↔ x = -2 ∨ x = -1 ∨ x = 2 := by
  refine ⟨fun a => by ring, fun a => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun x => ⟨by ring, by ring, by ring⟩, fun x => ⟨fun h => ?_, ?_⟩⟩
  · have : (x + 1) * (x - 2) * (x + 2) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h1 | h1
    · rcases mul_eq_zero.mp h1 with h2 | h2 <;> [(right; left; linarith); (right; right; linarith)]
    · left; linarith
  · rintro (rfl | rfl | rfl) <;> norm_num
/-- Naloga 4, korak 1: polinom `x³ + ax² − 4x − 4` je deljiv z `x − 2` natanko za `p(2) = 0`, torej za `a = 1`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga4-k1
besedilo: »Polinom je deljiv z $x - 2$, zato velja enačba $p(2) = 0$: $8 + 4a - 8 - 4 = 0$, torej $a = 1$.« -/
theorem naloga4_k1 (a : ℝ) : let p : Polynomial ℝ := .X ^ 3 + .C a * .X ^ 2 - .C 4 * .X - .C 4
    (Polynomial.X - Polynomial.C 2 ∣ p ↔ p.eval 2 = 0) ∧ p.eval 2 = 8 + 4 * a - 8 - 4 ∧ (8 + 4 * a - 8 - 4 = 0 ↔ a = 1) := by
  refine ⟨Polynomial.dvd_iff_isRoot, ?_, naloga4.2.1 a⟩
  simp only [Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_C]; ring
/-- Naloga 4, korak 2.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga4-k2
besedilo: »$p(x) = x^3 + x^2 - 4x - 4 = x^2(x + 1) - 4(x + 1) = (x + 1)(x^2 - 4)$.« -/
theorem naloga4_k2 (x : ℝ) : x ^ 3 + x ^ 2 - 4 * x - 4 = x ^ 2 * (x + 1) - 4 * (x + 1) ∧
    x ^ 2 * (x + 1) - 4 * (x + 1) = (x + 1) * (x ^ 2 - 4) := ⟨by ring, by ring⟩
/-- Naloga 4, korak 3.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga4-k3
besedilo: »$p(x) = (x + 1)(x - 2)(x + 2)$.« -/
theorem naloga4_k3 (x : ℝ) : x ^ 3 + x ^ 2 - 4 * x - 4 = (x + 1) * (x - 2) * (x + 2) := by ring
/-- Naloga 5: `a₁ + 2d = 7`, `a₁ + 7d = 22` ⇔ `a₁ = 1`, `d = 3` (`5d = 15`, `a₁ = 7 − 6`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga5
besedilo: »Odštejemo prvo enačbo od druge: $5d = 15$, $d = 3$; nato $a_1 = 7 - 6 = 1$.« -/
theorem naloga5 (a₁ d : ℝ) : ((a₁ + 2 * d = 7 ∧ a₁ + 7 * d = 22) → 5 * d = 15) ∧
      ((a₁ + 2 * d = 7 ∧ a₁ + 7 * d = 22) ↔ (a₁ = 1 ∧ d = 3)) ∧ (7:ℝ) - 6 = 1 := by
  refine ⟨fun ⟨h1, h2⟩ => by linarith, ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num
/-- Naloga 5, korak 1: za zaporedje `aₙ = a₁ + (n − 1)d` sta pogoja `a₃ = 7`, `a₈ = 22` enakovredna sistemu.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga5-k1
besedilo: »Iz $a_n = a_1 + (n - 1)d$ dobimo sistem $a_1 + 2d = 7$ in $a_1 + 7d = 22$.« -/
theorem naloga5_k1 (a : ℕ → ℝ) (d : ℝ) (h : ∀ n : ℕ, a n = a 1 + ((n:ℝ) - 1) * d) :
    (a 3 = 7 ∧ a 8 = 22) ↔ (a 1 + 2 * d = 7 ∧ a 1 + 7 * d = 22) := by rw [h 3, h 8]; norm_num
example := naloga5_k1 (fun n => 1 + ((n:ℝ) - 1) * 3) 3 (fun n => by norm_num)
/-- Naloga 5, korak 3: edina rešitev sistema.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga5-odgovor
besedilo: »Odgovor: $a_1 = 1$ in $d = 3$.« -/
theorem naloga5_odgovor (a₁ d : ℝ) : (a₁ + 2 * d = 7 ∧ a₁ + 7 * d = 22) ↔ (a₁ = 1 ∧ d = 3) := (naloga5 a₁ d).2.1
/-- Naloga 6: `a⃗·b⃗ = m·m + 2·m + (−1)·8 = m² + 2m − 8 = (m + 4)(m − 2)`; vektorja `(m, 2, −1)` in `(m, m, 8)` sta pravokotna
(kot `π/2`) natanko za `m = −4` ali `m = 2`; preverba `4 + 4 − 8 = 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga6
besedilo: »Odgovor: vektorja sta pravokotna za $m = -4$ in za $m = 2$.« -/
theorem naloga6 (m : ℝ) : m * m + 2 * m + (-1) * 8 = m ^ 2 + 2 * m - 8 ∧ m ^ 2 + 2 * m - 8 = (m + 4) * (m - 2) ∧
      (m * m + 2 * m + (-1) * 8 = 0 ↔ m = -4 ∨ m = 2) ∧ (4:ℝ) + 4 - 8 = 0 ∧
      (InnerProductGeometry.angle (!₂[m, 2, -1] : EuclideanSpace ℝ (Fin 3)) !₂[m, m, 8] = π / 2 ↔ m = -4 ∨ m = 2) := by
  have e : m * m + 2 * m + (-1) * 8 = 0 ↔ m = -4 ∨ m = 2 := by
    refine ⟨fun h => ?_, by rintro (rfl | rfl) <;> norm_num⟩
    rcases mul_eq_zero.mp (show (m + 4) * (m - 2) = 0 by linear_combination h) with h1 | h1
    exacts [.inl (by linarith), .inr (by linarith)]
  exact ⟨by ring, by ring, e, by norm_num, (kljuc_pravokotna _ _).trans e⟩
/-- Naloga 6, korak 1 (skalarni produkt v prostoru, zapisan z `dotProduct`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga6-k1
besedilo: »Vektorja sta pravokotna natanko tedaj, ko je $\vec a \cdot \vec b = 0$.« -/
theorem naloga6_k1 (a b : EuclideanSpace ℝ (Fin 3)) : InnerProductGeometry.angle a b = π / 2 ↔ dotProduct (a : Fin 3 → ℝ) b = 0 := by
  rw [kljuc_pravokotna]; simp [dotProduct, Fin.sum_univ_three]
/-- Naloga 6, korak 2: skalarni produkt vektorjev `(m, 2, −1)` in `(m, m, 8)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga6-k2
besedilo: »$\vec a \cdot \vec b = m^2 + 2m - 8$, zato rešujemo enačbo $m^2 + 2m - 8 = 0$.« -/
theorem naloga6_k2 (m : ℝ) : dotProduct ![m, 2, -1] ![m, m, 8] = m ^ 2 + 2 * m - 8 ∧
    (dotProduct ![m, 2, -1] ![m, m, 8] = 0 ↔ m ^ 2 + 2 * m - 8 = 0) := by
  have h : dotProduct ![m, 2, -1] ![m, m, 8] = m ^ 2 + 2 * m - 8 := by
    simp [dotProduct, Fin.sum_univ_three]; ring
  exact ⟨h, by rw [h]⟩
/-- Naloga 6, korak 3.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga6-k3
besedilo: »Razcep $(m + 4)(m - 2) = 0$ da $m = -4$ ali $m = 2$.« -/
theorem naloga6_k3 (m : ℝ) : m ^ 2 + 2 * m - 8 = (m + 4) * (m - 2) ∧ ((m + 4) * (m - 2) = 0 ↔ m = -4 ∨ m = 2) := by
  refine ⟨by ring, ?_⟩; rw [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
/-- Naloga 6, korak 4: pri `m = 2` je produkt vektorjev `(2, 2, −1)` in `(2, 2, 8)` enak `4 + 4 − 8 = 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga6-k4
besedilo: »Preverba za $m = 2$: $4 + 4 - 8 = 0$.« -/
theorem naloga6_k4 : dotProduct ![(2:ℝ), 2, -1] ![2, 2, 8] = 4 + 4 - 8 ∧ (4:ℝ) + 4 - 8 = 0 := by
  constructor <;> [(simp [dotProduct, Fin.sum_univ_three]; norm_num); norm_num]
/-- Naloga 7: za `x ≠ 3`, `x ≠ 0` je `(x² − 9)/(x² − 3x) = (x + 3)/x`, zato je `lim_{x→3} (x² − 9)/(x² − 3x) = 6/3 = 2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga7
besedilo: »Odgovor: limita je $2$.« -/
theorem naloga7 : (∀ x : ℝ, x ≠ 3 → x ≠ 0 → (x ^ 2 - 9) / (x ^ 2 - 3 * x) = (x + 3) / x) ∧ (3 + 3 : ℝ) / 3 = 2 ∧
      Tendsto (fun x : ℝ => (x ^ 2 - 9) / (x ^ 2 - 3 * x)) (𝓝[≠] 3) (𝓝 2) := by
  have kr : ∀ x : ℝ, x ≠ 3 → x ≠ 0 → (x ^ 2 - 9) / (x ^ 2 - 3 * x) = (x + 3) / x := by
    intro x h3 h0; have h3' : x - 3 ≠ 0 := sub_ne_zero.mpr h3; have : x ^ 2 - 3 * x ≠ 0 := by
      rw [show x ^ 2 - 3 * x = x * (x - 3) by ring]; exact mul_ne_zero h0 h3'
    rw [div_eq_div_iff this h0]; ring
  refine ⟨kr, by norm_num, ?_⟩; have hc : ContinuousAt (fun x : ℝ => (x + 3) / x) 3 :=
    ContinuousAt.div (by fun_prop) continuousAt_id (by norm_num)
  have h2 : Tendsto (fun x : ℝ => (x + 3) / x) (𝓝[≠] 3) (𝓝 2) := by
    have := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := {3}ᶜ)); norm_num at this; exact this
  apply h2.congr'
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (eventually_ne_nhds (show (3:ℝ) ≠ 0 by norm_num))] with x hx hx0
  exact (kr x hx hx0).symm
/-- Naloga 7, korak 1: pri `x = 3` sta števec in imenovalec `0`; za `x ≠ 3` (in `x ≠ 0`) krajšamo `x − 3`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga7-k1
besedilo: »Vstavljanje $x = 3$ da $\frac{0}{0}$, zato števec in imenovalec razstavimo: $\dfrac{(x - 3)(x + 3)}{x(x - 3)} = \dfrac{x + 3}{x}$ za $x \neq 3$ in $x \neq 0$.« -/
theorem naloga7_k1 : (3:ℝ) ^ 2 - 9 = 0 ∧ (3:ℝ) ^ 2 - 3 * 3 = 0 ∧ (∀ x : ℝ, x ^ 2 - 9 = (x - 3) * (x + 3) ∧ x ^ 2 - 3 * x = x * (x - 3)) ∧
    ∀ x : ℝ, x ≠ 3 → x ≠ 0 → (x - 3) * (x + 3) / (x * (x - 3)) = (x + 3) / x := by
  refine ⟨by norm_num, by norm_num, fun x => ⟨by ring, by ring⟩, fun x h3 h0 => ?_⟩
  rw [← naloga7.1 x h3 h0]; congr 1 <;> ring
example := naloga7_k1.2.2.2 1 (by norm_num) (by norm_num)
/-- Naloga 7, korak 2.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga7-k2
besedilo: »$\lim\limits_{x \to 3} \dfrac{x + 3}{x} = \dfrac{6}{3} = 2$.« -/
theorem naloga7_k2 : Tendsto (fun x : ℝ => (x + 3) / x) (𝓝[≠] 3) (𝓝 (6 / 3)) ∧ (6:ℝ) / 3 = 2 := by
  refine ⟨?_, by norm_num⟩; have hc : ContinuousAt (fun x : ℝ => (x + 3) / x) 3 :=
    ContinuousAt.div (by fun_prop) continuousAt_id (by norm_num)
  have := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := {3}ᶜ)); norm_num at this ⊢; exact this
/-- Štirimestna števila iz različnih števk `1, …, 5` (števka `i + 1` za `i : Fin 5`). -/
def stevila : Finset (Fin 5 × Fin 5 × Fin 5 × Fin 5) :=
  Finset.univ.filter fun t => t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2.1 ∧ t.1 ≠ t.2.2.2 ∧ t.2.1 ≠ t.2.2.1 ∧ t.2.1 ≠ t.2.2.2 ∧ t.2.2.1 ≠ t.2.2.2
/-- Vrednost štirimestnega števila. -/
def vrednost (t : Fin 5 × Fin 5 × Fin 5 × Fin 5) : ℕ :=
  1000 * (t.1.val + 1) + 100 * (t.2.1.val + 1) + 10 * (t.2.2.1.val + 1) + (t.2.2.2.val + 1)
set_option maxRecDepth 100000 in
/-- Naloga 8: vseh števil je `5·4·3·2 = 120`; število je deljivo s `4` natanko tedaj, ko je deljivo
zadnje dvomestno; končnice so `12`, `24`, `32`, `52`; deljivih je `4·(3·2) = 24`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga8
besedilo: »Odgovor: vseh števil je $120$, deljivih s $4$ jih je $24$.« -/
theorem naloga8 : stevila.card = 5 * 4 * 3 * 2 ∧ 5 * 4 * 3 * 2 = 120 ∧ (∀ n : ℕ, 4 ∣ n ↔ 4 ∣ n % 100) ∧
      ((Finset.univ.filter fun p : Fin 5 × Fin 5 => p.1 ≠ p.2 ∧ 4 ∣ 10 * (p.1.val + 1) + (p.2.val + 1)).image
          fun p => 10 * (p.1.val + 1) + (p.2.val + 1)) = {12, 24, 32, 52} ∧
      (stevila.filter fun t => 4 ∣ vrednost t).card = 4 * (3 * 2) ∧ 4 * (3 * 2) = 24 := by
  refine ⟨by decide, by norm_num, fun n => by omega, by decide, by decide, by norm_num⟩
/-- Naloga 8 a), korak 1: moč množice vseh takih števil po izbirah števk (`stevila`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga8-k1
besedilo: »a) Prvo števko izberemo na $5$ načinov, drugo na $4$, tretjo na $3$, četrto na $2$: $5 \cdot 4 \cdot 3 \cdot 2 = 120$.« -/
theorem naloga8_k1 : stevila.card = 5 * 4 * 3 * 2 ∧ 5 * 4 * 3 * 2 = 120 := ⟨naloga8.1, naloga8.2.1⟩
/-- Naloga 8 b), korak 2: deljivost s `4` in štiri končnice iz danih števk brez ponavljanja.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga8-k2
besedilo: »b) Število je deljivo s $4$, če je s $4$ deljivo dvomestno število iz njegovih zadnjih dveh števk. Iz danih števk brez ponavljanja so to $12$, $24$, $32$ in $52$: štiri končnice.« -/
theorem naloga8_k2 : (∀ n : ℕ, 4 ∣ n ↔ 4 ∣ n % 100) ∧
    ((Finset.univ.filter fun p : Fin 5 × Fin 5 => p.1 ≠ p.2 ∧ 4 ∣ 10 * (p.1.val + 1) + (p.2.val + 1)).image
      fun p => 10 * (p.1.val + 1) + (p.2.val + 1)) = {12, 24, 32, 52} := ⟨naloga8.2.2.1, naloga8.2.2.2.1⟩
set_option maxRecDepth 100000 in
/-- Naloga 8 b), korak 3: vsaka od končnic `12`, `24`, `32`, `52` se pojavi pri `3·2 = 6` številih.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga8-k3
besedilo: »b) Za vsako končnico prvi dve števki izberemo iz preostalih treh na $3 \cdot 2 = 6$ načinov, skupaj $4 \cdot 6 = 24$.« -/
theorem naloga8_k3 : ([12, 24, 32, 52].map fun k => (stevila.filter fun t => vrednost t % 100 = k).card) =
      [3 * 2, 3 * 2, 3 * 2, 3 * 2] ∧ 3 * 2 = 6 ∧ (stevila.filter fun t => 4 ∣ vrednost t).card = 4 * 6 ∧ 4 * 6 = 24 :=
  ⟨by decide, rfl, naloga8.2.2.2.2.1, rfl⟩

/-! ## Pola 1, naloge 9–16 -/
/-- Naloga 9 a): definicijsko območje `x + 2 > 0`, tj. `x > −2`; ničla `log₂(x + 2) = 0` ⇔ `x + 2 = 1` ⇔ `x = −1`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-a
besedilo: »a) Argument mora biti pozitiven: $x + 2 > 0$, zato $D_f = (-2, \infty)$. 2. a) Ničla: $\log_2 (x + 2) = 0$ pomeni $x + 2 = 1$, torej $x = -1$.« -/
theorem naloga9_a : (∀ x : ℝ, 0 < x + 2 ↔ -2 < x) ∧ {x : ℝ | 0 < x + 2} = Set.Ioi (-2) ∧ ∀ x : ℝ, -2 < x →
        (Real.logb 2 (x + 2) = 0 ↔ x + 2 = 1) ∧ (Real.logb 2 (x + 2) = 0 ↔ x = -1) := by
  have hd : ∀ x : ℝ, 0 < x + 2 ↔ -2 < x := fun x => by constructor <;> intro h <;> linarith
  refine ⟨hd, Set.ext fun x => hd x, fun x hx => ?_⟩; have h : Real.logb 2 (x + 2) = 0 ↔ x + 2 = 1 := by
    rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by linarith), Real.rpow_zero]; exact eq_comm
  refine ⟨h, ?_⟩; rw [h]; constructor <;> intro h <;> linarith
/-- Naloga 9 b): pri pogoju `x > 2` je `log₂(x + 2) + log₂(x − 2) = log₂((x + 2)(x − 2))`, enačba je
`x² − 4 = 32`, `x² = 36`; rešitev je le `x = 6` (`−6` ne izpolni pogoja); preverba `log₂ 8 + log₂ 4 = 3 + 2 = 5`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-b
besedilo: »b) Pogoj za oba logaritma je $x > 2$. Vsota logaritmov je logaritem produkta: $\log_2 \big((x + 2)(x - 2)\big) = 5$, zato enačba $x^2 - 4 = 32$. 4. b) $x^2 = 36$, $x = 6$ ali $x = -6$. Rešitev $x = -6$ ne izpolni pogoja $x > 2$.« -/
theorem naloga9_b : (∀ x : ℝ, 2 < x → Real.logb 2 (x + 2) + Real.logb 2 (x - 2) = Real.logb 2 ((x + 2) * (x - 2))) ∧
      (∀ x : ℝ, 2 < x → (Real.logb 2 ((x + 2) * (x - 2)) = 5 ↔ x ^ 2 - 4 = 32)) ∧
      (∀ x : ℝ, x ^ 2 - 4 = 32 ↔ x = 6 ∨ x = -6) ∧ ¬ (2 < (-6:ℝ)) ∧
      (∀ x : ℝ, (2 < x ∧ Real.logb 2 (x + 2) + Real.logb 2 (x - 2) = 5) ↔ x = 6) ∧
      Real.logb 2 8 = 3 ∧ Real.logb 2 4 = 2 ∧ (3:ℝ) + 2 = 5 := by
  have hsum : ∀ x : ℝ, 2 < x → Real.logb 2 (x + 2) + Real.logb 2 (x - 2) = Real.logb 2 ((x + 2) * (x - 2)) := by
    intro x hx; rw [Real.logb_mul (by linarith) (by linarith)]
  have heq : ∀ x : ℝ, 2 < x → (Real.logb 2 ((x + 2) * (x - 2)) = 5 ↔ x ^ 2 - 4 = 32) := by
    intro x hx; rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by nlinarith), show (5:ℝ) = ((5:ℕ):ℝ) by norm_num, rp]
    constructor <;> intro h <;> nlinarith
  have hkv : ∀ x : ℝ, x ^ 2 - 4 = 32 ↔ x = 6 ∨ x = -6 := by
    intro x; constructor
    · intro h; have : (x - 6) * (x + 6) = 0 := by linear_combination h
      rcases mul_eq_zero.mp this with h1 | h1
      exacts [.inl (by linarith), .inr (by linarith)]
    · rintro (rfl | rfl) <;> norm_num
  have l8 : Real.logb 2 8 = 3 := by
    rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by norm_num), show (3:ℝ) = ((3:ℕ):ℝ) by norm_num, rp]; norm_num
  have l4 : Real.logb 2 4 = 2 := by
    rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by norm_num), show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, rp]; norm_num
  refine ⟨hsum, heq, hkv, by norm_num, fun x => ⟨fun ⟨hx, h⟩ => ?_, ?_⟩, l8, l4, by norm_num⟩
  · rw [hsum x hx, heq x hx, hkv] at h; rcases h with h | h <;> [exact h; linarith]
  · rintro rfl
    refine ⟨by norm_num, ?_⟩; norm_num [l8, l4]
/-- Naloga 9 c): pri `x > −2` je `log₂(x + 2) < 3` ⇔ `x + 2 < 8` ⇔ `x < 6`; rešitev `(−2, 6)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-c
besedilo: »c) Funkcija $\log_2$ je naraščajoča, zato iz $\log_2 (x + 2) < 3$ sledi $0 < x + 2 < 8$, torej $-2 < x < 6$.« -/
theorem naloga9_c : {x : ℝ | -2 < x ∧ Real.logb 2 (x + 2) < 3} = Ioo (-2) 6 := by
  ext x; simp only [Set.mem_ofPred_eq, mem_Ioo]; constructor
  · rintro ⟨hx, h⟩; rw [Real.logb_lt_iff_lt_rpow (by norm_num) (by linarith), show (3:ℝ) = ((3:ℕ):ℝ) by norm_num,
      rp] at h
    exact ⟨hx, by norm_num at h; linarith⟩
  · rintro ⟨hx, h6⟩
    refine ⟨hx, ?_⟩; rw [Real.logb_lt_iff_lt_rpow (by norm_num) (by linarith), show (3:ℝ) = ((3:ℕ):ℝ) by norm_num, rp]; norm_num; linarith
/-- Naloga 9 a), korak 1: definicijsko območje.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-k1
besedilo: »a) Argument mora biti pozitiven: $x + 2 > 0$, zato $D_f = (-2, \infty)$.« -/
theorem naloga9_k1 : {x : ℝ | 0 < x + 2} = Ioi (-2) := naloga9_a.2.1
/-- Naloga 9 a), korak 2: ničla (na definicijskem območju `x > −2`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-k2
besedilo: »a) Ničla: $\log_2 (x + 2) = 0$ pomeni $x + 2 = 1$, torej $x = -1$.« -/
theorem naloga9_k2 (x : ℝ) (hx : -2 < x) : (logb 2 (x + 2) = 0 ↔ x + 2 = 1) ∧ (x + 2 = 1 ↔ x = -1) :=
  ⟨(naloga9_a.2.2 x hx).1, by constructor <;> intro h <;> linarith⟩
example := naloga9_k2 0 (by norm_num)
/-- Naloga 9 b), korak 3: oba logaritma obstajata natanko za `x > 2`; tedaj ju združimo in enačbo prevedemo.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-k3
besedilo: »b) Pogoj za oba logaritma je $x > 2$. Vsota logaritmov je logaritem produkta: $\log_2 \big((x + 2)(x - 2)\big) = 5$, zato enačba $x^2 - 4 = 32$.« -/
theorem naloga9_k3 (x : ℝ) : ((0 < x + 2 ∧ 0 < x - 2) ↔ 2 < x) ∧ (2 < x → logb 2 (x + 2) + logb 2 (x - 2) = logb 2 ((x + 2) * (x - 2)) ∧
      (logb 2 ((x + 2) * (x - 2)) = 5 ↔ x ^ 2 - 4 = 32)) :=
  ⟨⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩, fun h => ⟨naloga9_b.1 x h, naloga9_b.2.1 x h⟩⟩
example := (naloga9_k3 6).2 (by norm_num)
/-- Naloga 9 b), korak 4.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-k4
besedilo: »b) $x^2 = 36$, $x = 6$ ali $x = -6$. Rešitev $x = -6$ ne izpolni pogoja $x > 2$.« -/
theorem naloga9_k4 : (∀ x : ℝ, x ^ 2 - 4 = 32 ↔ x ^ 2 = 36) ∧ (∀ x : ℝ, x ^ 2 = 36 ↔ x = 6 ∨ x = -6) ∧ ¬ (2 < (-6:ℝ)) ∧ (2:ℝ) < 6 :=
  ⟨fun x => by constructor <;> intro h <;> linarith,
    fun x => by rw [← naloga9_b.2.2.1]; constructor <;> intro h <;> linarith, by norm_num, by norm_num⟩
/-- Naloga 9 b), korak 5: preverba pri `x = 6`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-k5
besedilo: »b) Preverba: $\log_2 8 + \log_2 4 = 3 + 2 = 5$.« -/
theorem naloga9_k5 : logb 2 (6 + 2) + logb 2 (6 - 2) = logb 2 8 + logb 2 4 ∧ logb 2 8 + logb 2 4 = 3 + 2 ∧ (3:ℝ) + 2 = 5 :=
  ⟨by norm_num, by rw [naloga9_b.2.2.2.2.2.1, naloga9_b.2.2.2.2.2.2.1], by norm_num⟩
/-- Naloga 9, odgovor: vsi trije deli kot množice (logaritmi le na definicijskih območjih).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga9-odgovor
besedilo: »Odgovor: $D_f = (-2, \infty)$, ničla $x = -1$; rešitev enačbe je $x = 6$; $f(x) < 3$ za $x \in (-2, 6)$.« -/
theorem naloga9_odgovor : {x : ℝ | 0 < x + 2} = Ioi (-2) ∧ {x : ℝ | -2 < x ∧ logb 2 (x + 2) = 0} = {-1} ∧
    {x : ℝ | 2 < x ∧ logb 2 (x + 2) + logb 2 (x - 2) = 5} = {6} ∧ {x : ℝ | -2 < x ∧ logb 2 (x + 2) < 3} = Ioo (-2) 6 := by
  refine ⟨naloga9_a.2.1, Set.ext fun x => ⟨fun h => ((naloga9_a.2.2 x h.1).2.mp h.2), fun h => ?_⟩, Set.ext naloga9_b.2.2.2.2.1, naloga9_c⟩
  have h1 : -2 < x := by rw [show x = -1 from h]; norm_num
  exact ⟨h1, (naloga9_a.2.2 x h1).2.mpr h⟩
/-- Funkcija iz naloge 10: `f(x) = (2x² − 2)/(x² − 4)`. -/
noncomputable def f₁₀ (x : ℝ) : ℝ := (2 * x ^ 2 - 2) / (x ^ 2 - 4)
/-- Naloga 10 a): `f(x) = 2(x − 1)(x + 1)/((x − 2)(x + 2))`; ničli `±1`, pola `±2` (imenovalec 0, števec `6 ≠ 0`), `f(0) = −2/−4 = 1/2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-a
besedilo: »a) Razstavimo: $f(x) = \dfrac{2(x - 1)(x + 1)}{(x - 2)(x + 2)}$. Ničli sta $-1$ in $1$, pola sta $-2$ in $2$. 2. a) Začetna vrednost: $f(0) = \dfrac{-2}{-4} = \dfrac{1}{2}$.« -/
theorem naloga10_a : (∀ x : ℝ, f₁₀ x = 2 * (x - 1) * (x + 1) / ((x - 2) * (x + 2))) ∧ (∀ x : ℝ, x ^ 2 ≠ 4 → (f₁₀ x = 0 ↔ x = 1 ∨ x = -1)) ∧
      (∀ x : ℝ, x ^ 2 - 4 = 0 ↔ x = 2 ∨ x = -2) ∧ 2 * (2:ℝ) ^ 2 - 2 ≠ 0 ∧ 2 * (-2:ℝ) ^ 2 - 2 ≠ 0 ∧
      f₁₀ 0 = -2 / -4 ∧ (-2:ℝ) / -4 = 1 / 2 := by
  refine ⟨fun x => by unfold f₁₀; congr 1 <;> ring, fun x hx => ?_, fun x => ⟨fun h => ?_, ?_⟩,
    by norm_num, by norm_num, by norm_num [f₁₀], by norm_num⟩
  · have hd : x ^ 2 - 4 ≠ 0 := sub_ne_zero.mpr hx; unfold f₁₀; rw [div_eq_zero_iff, or_iff_left hd]; constructor
    · intro h; have : (x - 1) * (x + 1) = 0 := by linear_combination h / 2
      rcases mul_eq_zero.mp this with h1 | h1
      exacts [.inl (by linarith), .inr (by linarith)]
    · rintro (rfl | rfl) <;> norm_num
  · have : (x - 2) * (x + 2) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h1 | h1
    exacts [.inl (by linarith), .inr (by linarith)]
  · rintro (rfl | rfl) <;> norm_num
/-- Naloga 10 b): vodoravna asimptota je `y = 2` (`f(x) → 2` za `x → ±∞`); enačba
`2x² − 2 = 2(x² − 4)` vodi v `−2 = −8`, zato graf asimptote ne seka.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-b
besedilo: »b) Števec in imenovalec imata enako stopnjo, zato je vodoravna asimptota $y = \frac{2}{1} = 2$. 4. b) Presečišče z asimptoto bi rešilo enačbo $2x^2 - 2 = 2(x^2 - 4)$, torej $-2 = -8$, kar ne drži. Graf asimptote ne seka.« -/
theorem naloga10_b : Tendsto f₁₀ atTop (𝓝 2) ∧ Tendsto f₁₀ atBot (𝓝 2) ∧ ∀ x : ℝ, x ^ 2 ≠ 4 → f₁₀ x ≠ 2 := by
  have key : ∀ x : ℝ, x ^ 2 - 4 ≠ 0 → 2 + 6 / (x ^ 2 - 4) = f₁₀ x := by
    intro x hx; unfold f₁₀; field_simp; ring
  have hT : Tendsto (fun x : ℝ => x ^ 2 - 4) atTop atTop := by
    simpa [sub_eq_add_neg] using tendsto_atTop_add_const_right atTop (-4) (tendsto_pow_atTop two_ne_zero)
  have hB : Tendsto (fun x : ℝ => x ^ 2 - 4) atBot atTop := by
    have := hT.comp tendsto_neg_atBot_atTop
    convert this using 1
    funext x
    simp [Function.comp]
  have lim : ∀ l : Filter ℝ, Tendsto (fun x : ℝ => x ^ 2 - 4) l atTop → Tendsto f₁₀ l (𝓝 2) := by
    intro l hl; have h2 : Tendsto (fun x : ℝ => 2 + 6 / (x ^ 2 - 4)) l (𝓝 2) := by
      simpa using tendsto_const_nhds.add (tendsto_const_nhds.div_atTop hl)
    apply h2.congr'
    filter_upwards [hl.eventually_gt_atTop 0] with x hx
    exact key x hx.ne'
  refine ⟨lim _ hT, lim _ hB, fun x hx h => ?_⟩
  have hd : x ^ 2 - 4 ≠ 0 := sub_ne_zero.mpr hx; rw [← key x hd] at h; have : 6 / (x ^ 2 - 4) = 0 := by linarith
  rw [div_eq_zero_iff] at this; rcases this with h6 | h6 <;> [norm_num at h6; exact hd h6]
/-- Naloga 10 c): pri `x ≠ ±2` je `f(x) = 5/2` ⇔ `4x² − 4 = 5x² − 20` ⇔ `x² = 16` ⇔ `x = ±4`; preverba `f(4) = 30/12 = 5/2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-c
besedilo: »c) Pogoj je $x \neq \pm 2$. Enačbo $\frac{2x^2 - 2}{x^2 - 4} = \frac{5}{2}$ pomnožimo z $2(x^2 - 4)$: $4x^2 - 4 = 5x^2 - 20$, torej $x^2 = 16$. 6. c) Rešitvi $x = -4$ in $x = 4$ izpolnjujeta pogoj. Preverba: $f(4) = \frac{30}{12} = \frac{5}{2}$.« -/
theorem naloga10_c : (∀ x : ℝ, x ^ 2 ≠ 4 → (f₁₀ x = 5 / 2 ↔ 4 * x ^ 2 - 4 = 5 * x ^ 2 - 20)) ∧
      (∀ x : ℝ, 4 * x ^ 2 - 4 = 5 * x ^ 2 - 20 ↔ x = 4 ∨ x = -4) ∧ f₁₀ 4 = 30 / 12 ∧ (30:ℝ) / 12 = 5 / 2 := by
  refine ⟨fun x hx => ?_, fun x => ⟨fun h => ?_, ?_⟩, by norm_num [f₁₀], by norm_num⟩
  · have hd : x ^ 2 - 4 ≠ 0 := sub_ne_zero.mpr hx; unfold f₁₀; rw [div_eq_div_iff hd (by norm_num)]
    constructor <;> intro h <;> linarith
  · have : (x - 4) * (x + 4) = 0 := by linear_combination -h
    rcases mul_eq_zero.mp this with h1 | h1
    exacts [.inl (by linarith), .inr (by linarith)]
  · rintro (rfl | rfl) <;> norm_num
/-- Naloga 10 a), korak 1: razcep; `f(x) = 0` (na definicijskem območju) natanko za `±1`; pri `±2` gre
`|f(x)| → ∞`, imenovalec pa je `0` samo tam.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-k1
besedilo: »a) Razstavimo: $f(x) = \dfrac{2(x - 1)(x + 1)}{(x - 2)(x + 2)}$. Ničli sta $-1$ in $1$, pola sta $-2$ in $2$.« -/
theorem naloga10_k1 : (∀ x : ℝ, f₁₀ x = 2 * (x - 1) * (x + 1) / ((x - 2) * (x + 2))) ∧
    {x : ℝ | x ^ 2 - 4 ≠ 0 ∧ f₁₀ x = 0} = {-1, 1} ∧ {x : ℝ | x ^ 2 - 4 = 0} = {-2, 2} ∧
    Tendsto (fun x => |f₁₀ x|) (𝓝[≠] (-2)) atTop ∧ Tendsto (fun x => |f₁₀ x|) (𝓝[≠] 2) atTop := by
  have pol : ∀ a : ℝ, a ^ 2 = 4 → Tendsto (fun x => |f₁₀ x|) (𝓝[≠] a) atTop := by
    intro a ha; have := (kljuc_pol (.C 2 * .X ^ 2 - .C 2) (.X ^ 2 - .C 4) a
      (Polynomial.X_pow_sub_C_ne_zero two_pos 4) (by simp; rw [ha]; norm_num)).mpr (by simp [ha])
    simpa [f₁₀] using this
  refine ⟨naloga10_a.1, Set.ext fun x => ⟨fun h => ?_, fun h => ?_⟩, Set.ext fun x => ?_, pol _ (by norm_num), pol _ (by norm_num)⟩
  · exact ((naloga10_a.2.1 x fun e => h.1 (by linarith)).mp h.2).symm
  · have hx : x ^ 2 ≠ 4 := by rcases h with rfl | h <;> [norm_num; (rw [show x = 1 from h]; norm_num)]
    exact ⟨sub_ne_zero.mpr hx, (naloga10_a.2.1 x hx).mpr h.symm⟩
  · exact (naloga10_a.2.2.1 x).trans or_comm
/-- Naloga 10 a), korak 2: `f(0) = (2·0² − 2)/(0² − 4)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-k2
besedilo: »a) Začetna vrednost: $f(0) = \dfrac{-2}{-4} = \dfrac{1}{2}$.« -/
theorem naloga10_k2 : f₁₀ 0 = -2 / -4 ∧ (-2:ℝ) / -4 = 1 / 2 := naloga10_a.2.2.2.2.2
/-- Naloga 10 b), korak 3: `f(x) → 2/1 = 2`, ko gre `x` proti `∞` ali `−∞`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-k3
besedilo: »b) Števec in imenovalec imata enako stopnjo, zato je vodoravna asimptota $y = \frac{2}{1} = 2$.« -/
theorem naloga10_k3 : Tendsto f₁₀ atTop (𝓝 (2 / 1)) ∧ Tendsto f₁₀ atBot (𝓝 (2 / 1)) ∧ (2:ℝ) / 1 = 2 := by
  rw [show (2:ℝ) / 1 = 2 by norm_num]; exact ⟨naloga10_b.1, naloga10_b.2.1, rfl⟩
/-- Naloga 10 b), korak 4: enačba je enakovredna neresnici `−2 = −8`, zato `f` vrednosti `2` ne zavzame.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-k4
besedilo: »b) Presečišče z asimptoto bi rešilo enačbo $2x^2 - 2 = 2(x^2 - 4)$, torej $-2 = -8$, kar ne drži. Graf asimptote ne seka.« -/
theorem naloga10_k4 : (∀ x : ℝ, 2 * x ^ 2 - 2 = 2 * (x ^ 2 - 4) ↔ (-2:ℝ) = -8) ∧ (-2:ℝ) ≠ -8 ∧ {x : ℝ | x ^ 2 ≠ 4 ∧ f₁₀ x = 2} = ∅ :=
  ⟨fun x => by constructor <;> intro h <;> linarith, by norm_num,
    Set.eq_empty_iff_forall_notMem.mpr fun x h => naloga10_b.2.2 x h.1 h.2⟩
/-- Naloga 10 c), korak 5: pri pogoju `x ≠ ±2` je enačba enakovredna `x² = 16`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-k5
besedilo: »c) Pogoj je $x \neq \pm 2$. Enačbo $\frac{2x^2 - 2}{x^2 - 4} = \frac{5}{2}$ pomnožimo z $2(x^2 - 4)$: $4x^2 - 4 = 5x^2 - 20$, torej $x^2 = 16$.« -/
theorem naloga10_k5 (x : ℝ) : (x ^ 2 - 4 ≠ 0 ↔ x ≠ 2 ∧ x ≠ -2) ∧
    (x ^ 2 - 4 ≠ 0 → ((2 * x ^ 2 - 2) / (x ^ 2 - 4) = 5 / 2 ↔ 4 * x ^ 2 - 4 = 5 * x ^ 2 - 20)) ∧
    (4 * x ^ 2 - 4 = 5 * x ^ 2 - 20 ↔ x ^ 2 = 16) :=
  ⟨by rw [Ne, naloga10_a.2.2.1 x, not_or], fun h => naloga10_c.1 x fun e => h (by linarith),
    by constructor <;> intro h <;> linarith⟩
example := (naloga10_k5 4).2.1 (by norm_num)
/-- Naloga 10 c), korak 6: rešitvi `±4` izpolnita pogoj; preverba.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-k6
besedilo: »c) Rešitvi $x = -4$ in $x = 4$ izpolnjujeta pogoj. Preverba: $f(4) = \frac{30}{12} = \frac{5}{2}$.« -/
theorem naloga10_k6 : {x : ℝ | x ^ 2 ≠ 4 ∧ f₁₀ x = 5 / 2} = {-4, 4} ∧ f₁₀ 4 = 30 / 12 ∧ (30:ℝ) / 12 = 5 / 2 := by
  refine ⟨Set.ext fun x => ⟨fun h => ((naloga10_c.2.1 x).mp ((naloga10_c.1 x h.1).mp h.2)).symm, fun h => ?_⟩, naloga10_c.2.2⟩
  have hx : x ^ 2 ≠ 4 := by rcases h with rfl | h <;> [norm_num; (rw [show x = 4 from h]; norm_num)]
  exact ⟨hx, (naloga10_c.1 x hx).mpr ((naloga10_c.2.1 x).mpr h.symm)⟩
/-- Naloga 10, odgovor (ničli, pola, začetna vrednost, asimptota, rešitvi enačbe).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga10-odgovor
besedilo: »Odgovor: ničli $\pm 1$, pola $\pm 2$, začetna vrednost $\frac{1}{2}$; asimptota $y = 2$; $f(x) = \frac{5}{2}$ za $x = -4$ in $x = 4$.« -/
theorem naloga10_odgovor : {x : ℝ | x ^ 2 - 4 ≠ 0 ∧ f₁₀ x = 0} = {-1, 1} ∧
    (Tendsto (fun x => |f₁₀ x|) (𝓝[≠] (-2)) atTop ∧ Tendsto (fun x => |f₁₀ x|) (𝓝[≠] 2) atTop) ∧ f₁₀ 0 = 1 / 2 ∧
    (Tendsto f₁₀ atTop (𝓝 2) ∧ Tendsto f₁₀ atBot (𝓝 2)) ∧ {x : ℝ | x ^ 2 ≠ 4 ∧ f₁₀ x = 5 / 2} = {-4, 4} :=
  ⟨naloga10_k1.2.1, naloga10_k1.2.2.2, naloga10_k2.1.trans naloga10_k2.2, ⟨naloga10_b.1, naloga10_b.2.1⟩, naloga10_k6.1⟩
/-- Funkcija iz naloge 11: `f(x) = x³ − 3x² − 9x + 5`. -/
noncomputable def f₁₁ (x : ℝ) : ℝ := x ^ 3 - 3 * x ^ 2 - 9 * x + 5
/-- Naloga 11 a): `f'(x) = 3x² − 6x − 9 = 3(x² − 2x − 3) = 3(x − 3)(x + 1)`, ničli `−1` in `3`;
`f(−1) = −1 − 3 + 9 + 5 = 10`, `f(3) = 27 − 27 − 27 + 5 = −22`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-odvod
besedilo: »a) $f'(x) = 3x^2 - 6x - 9 = 3(x^2 - 2x - 3) = 3(x - 3)(x + 1)$; enačba $f'(x) = 0$ ima rešitvi $-1$ in $3$. 2. a) $f(-1) = -1 - 3 + 9 + 5 = 10$ in $f(3) = 27 - 27 - 27 + 5 = -22$.« -/
theorem naloga11_odvod : (∀ x, HasDerivAt f₁₁ (3 * x ^ 2 - 6 * x - 9) x) ∧
      (∀ x : ℝ, 3 * x ^ 2 - 6 * x - 9 = 3 * (x ^ 2 - 2 * x - 3) ∧ 3 * (x ^ 2 - 2 * x - 3) = 3 * (x - 3) * (x + 1)) ∧
      (∀ x : ℝ, 3 * x ^ 2 - 6 * x - 9 = 0 ↔ x = -1 ∨ x = 3) ∧
      f₁₁ (-1) = -1 - 3 + 9 + 5 ∧ (-1:ℝ) - 3 + 9 + 5 = 10 ∧ f₁₁ 3 = 27 - 27 - 27 + 5 ∧ (27:ℝ) - 27 - 27 + 5 = -22 := by
  refine ⟨fun x => ?_, fun x => ⟨by ring, by ring⟩, fun x => ⟨fun h => ?_, ?_⟩, by norm_num [f₁₁],
    by norm_num, by norm_num [f₁₁], by norm_num⟩
  · unfold f₁₁; exact (((((hasDerivAt_pow 3 x).sub ((hasDerivAt_pow 2 x).const_mul 3)).sub
      ((hasDerivAt_id' x).const_mul 9)).add_const 5)).congr_deriv (by norm_num; ring)
  · have : (x + 1) * (x - 3) = 0 := by linear_combination h / 3
    rcases mul_eq_zero.mp this with h1 | h1
    exacts [.inl (by linarith), .inr (by linarith)]
  · rintro (rfl | rfl) <;> norm_num
/-- Naloga 11 a), b): odvod je pozitiven za `x < −1` in `x > 3`, negativen med `−1` in `3`; `(−1, 10)` je
lokalni maksimum, `(3, −22)` lokalni minimum; `f` narašča na `(−∞, −1)` in na `(3, ∞)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-vrsta
besedilo: »a) Odvod je pozitiven za $x < -1$, negativen med $-1$ in $3$ ter pozitiven za $x > 3$. Točka $(-1, 10)$ je lokalni maksimum, $(3, -22)$ lokalni minimum. 4. b) Funkcija narašča na $(-\infty, -1)$ in na $(3, \infty)$.« -/
theorem naloga11_vrsta : (∀ x : ℝ, x < -1 → 0 < 3 * x ^ 2 - 6 * x - 9) ∧ (∀ x : ℝ, -1 < x → x < 3 → 3 * x ^ 2 - 6 * x - 9 < 0) ∧
      (∀ x : ℝ, 3 < x → 0 < 3 * x ^ 2 - 6 * x - 9) ∧ IsLocalMax f₁₁ (-1) ∧ IsLocalMin f₁₁ 3 ∧
      StrictMonoOn f₁₁ (Iio (-1)) ∧ StrictMonoOn f₁₁ (Ioi 3) := by
  refine ⟨fun x h => by nlinarith, fun x h1 h2 => by nlinarith, fun x h => by nlinarith, ?_, ?_, ?_, ?_⟩
  · filter_upwards [Iio_mem_nhds (show (-1:ℝ) < 5 by norm_num)] with x hx
    have e : f₁₁ x - f₁₁ (-1) = (x + 1) ^ 2 * (x - 5) := by unfold f₁₁; ring
    have : (x + 1) ^ 2 * (x - 5) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (by linarith [mem_Iio.mp hx]); linarith
  · filter_upwards [Ioi_mem_nhds (show (-3:ℝ) < 3 by norm_num)] with x hx
    have e : f₁₁ x - f₁₁ 3 = (x - 3) ^ 2 * (x + 3) := by unfold f₁₁; ring
    have : 0 ≤ (x - 3) ^ 2 * (x + 3) := mul_nonneg (sq_nonneg _) (by linarith [mem_Ioi.mp hx]); linarith
  · intro x hx y hy hxy; have hx' : x < -1 := hx; have hy' : y < -1 := hy
    have e : f₁₁ y - f₁₁ x = (y - x) * (y ^ 2 + x * y + x ^ 2 - 3 * (x + y) - 9) := by unfold f₁₁; ring
    have : 0 < y ^ 2 + x * y + x ^ 2 - 3 * (x + y) - 9 := by nlinarith
    nlinarith [mul_pos (sub_pos.mpr hxy) this]
  · intro x hx y hy hxy; have hx' : 3 < x := hx; have hy' : 3 < y := hy
    have e : f₁₁ y - f₁₁ x = (y - x) * (y ^ 2 + x * y + x ^ 2 - 3 * (x + y) - 9) := by unfold f₁₁; ring
    have : 0 < y ^ 2 + x * y + x ^ 2 - 3 * (x + y) - 9 := by nlinarith
    nlinarith [mul_pos (sub_pos.mpr hxy) this]
/-- Naloga 11 c): `f(0) = 5`, `f'(0) = −9`, tangenta `y = −9x + 5`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-tangenta
besedilo: »c) $f(0) = 5$ in $f'(0) = -9$, zato je tangenta $y = -9x + 5$.« -/
theorem naloga11_tangenta : f₁₁ 0 = 5 ∧ 3 * (0:ℝ) ^ 2 - 6 * 0 - 9 = -9 ∧ ∀ x : ℝ, 5 + -9 * (x - 0) = -9 * x + 5 :=
  ⟨by norm_num [f₁₁], by norm_num, fun x => by ring⟩
/-- Naloga 11 a), korak 1: odvod, razcep in stacionarni točki.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-k1
besedilo: »a) $f'(x) = 3x^2 - 6x - 9 = 3(x^2 - 2x - 3) = 3(x - 3)(x + 1)$; enačba $f'(x) = 0$ ima rešitvi $-1$ in $3$.« -/
theorem naloga11_k1 (x : ℝ) : HasDerivAt f₁₁ (3 * x ^ 2 - 6 * x - 9) x ∧
    3 * x ^ 2 - 6 * x - 9 = 3 * (x ^ 2 - 2 * x - 3) ∧ 3 * (x ^ 2 - 2 * x - 3) = 3 * (x - 3) * (x + 1) ∧
    (3 * x ^ 2 - 6 * x - 9 = 0 ↔ x = -1 ∨ x = 3) :=
  ⟨naloga11_odvod.1 x, (naloga11_odvod.2.1 x).1, (naloga11_odvod.2.1 x).2, naloga11_odvod.2.2.1 x⟩
/-- Naloga 11 a), korak 2.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-k2
besedilo: »a) $f(-1) = -1 - 3 + 9 + 5 = 10$ in $f(3) = 27 - 27 - 27 + 5 = -22$.« -/
theorem naloga11_k2 : f₁₁ (-1) = -1 - 3 + 9 + 5 ∧ (-1:ℝ) - 3 + 9 + 5 = 10 ∧ f₁₁ 3 = 27 - 27 - 27 + 5 ∧
    (27:ℝ) - 27 - 27 + 5 = -22 := naloga11_odvod.2.2.2
/-- Naloga 11 a), korak 3: predznak odvoda (množici) in vrsta stacionarnih točk.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-k3
besedilo: »a) Odvod je pozitiven za $x < -1$, negativen med $-1$ in $3$ ter pozitiven za $x > 3$. Točka $(-1, 10)$ je lokalni maksimum, $(3, -22)$ lokalni minimum.« -/
theorem naloga11_k3 : {x : ℝ | 0 < 3 * x ^ 2 - 6 * x - 9} = Iio (-1) ∪ Ioi 3 ∧
    {x : ℝ | 3 * x ^ 2 - 6 * x - 9 < 0} = Ioo (-1) 3 ∧ f₁₁ (-1) = 10 ∧ IsLocalMax f₁₁ (-1) ∧ f₁₁ 3 = -22 ∧ IsLocalMin f₁₁ 3 := by
  refine ⟨Set.ext fun x => ⟨fun h => ?_, fun h => ?_⟩, Set.ext fun x => ⟨fun h => ⟨?_, ?_⟩, fun h => ?_⟩,
    by norm_num [f₁₁], naloga11_vrsta.2.2.2.1, by norm_num [f₁₁], naloga11_vrsta.2.2.2.2.1⟩
  · simp only [Set.mem_ofPred_eq] at h
    by_contra hn
    simp only [mem_union, mem_Iio, mem_Ioi, not_or, not_lt] at hn
    nlinarith [mul_nonneg (show 0 ≤ x + 1 by linarith [hn.1]) (show 0 ≤ 3 - x by linarith [hn.2])]
  · exact h.elim (naloga11_vrsta.1 x) (naloga11_vrsta.2.2.1 x)
  · simp only [Set.mem_ofPred_eq] at h; nlinarith
  · simp only [Set.mem_ofPred_eq] at h; nlinarith
  · exact naloga11_vrsta.2.1 x h.1 h.2
/-- Naloga 11 b), korak 4.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-k4
besedilo: »b) Funkcija narašča na $(-\infty, -1)$ in na $(3, \infty)$.« -/
theorem naloga11_k4 : StrictMonoOn f₁₁ (Iio (-1)) ∧ StrictMonoOn f₁₁ (Ioi 3) := naloga11_vrsta.2.2.2.2.2
/-- Naloga 11, odgovor; premica `y = −9x + 5` gre skozi `(0, f(0))` in ima smerni koeficient `f'(0)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga11-odgovor
besedilo: »Odgovor: maksimum $(-1, 10)$, minimum $(3, -22)$; narašča na $(-\infty, -1)$ in $(3, \infty)$; tangenta $y = -9x + 5$.« -/
theorem naloga11_odgovor : (IsLocalMax f₁₁ (-1) ∧ f₁₁ (-1) = 10) ∧ (IsLocalMin f₁₁ 3 ∧ f₁₁ 3 = -22) ∧
    (StrictMonoOn f₁₁ (Iio (-1)) ∧ StrictMonoOn f₁₁ (Ioi 3)) ∧ HasDerivAt f₁₁ (-9) 0 ∧ ∀ x : ℝ, f₁₁ 0 + -9 * (x - 0) = -9 * x + 5 :=
  ⟨⟨naloga11_k3.2.2.2.1, naloga11_k3.2.2.1⟩, ⟨naloga11_k3.2.2.2.2.2, naloga11_k3.2.2.2.2.1⟩, naloga11_k4,
    (naloga11_odvod.1 0).congr_deriv (by norm_num), fun x => by rw [naloga11_tangenta.1]; ring⟩
/-- Naloga 12 a), b): `a₁₀ = 2 + 9·3 = 29`; vsota prvih `n` vrst je `Sₙ = n/2·(2a₁ + (n − 1)d) = n/2·(4 + 3n − 3) = n(3n + 1)/2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-ab
besedilo: »a) Števila smrek v vrstah so aritmetično zaporedje z $a_1 = 2$ in $d = 3$: $a_{10} = 2 + 9 \cdot 3 = 29$. 2. b) $S_n = \frac{n}{2}\big(2a_1 + (n - 1)d\big) = \frac{n}{2}(4 + 3n - 3) = \frac{n(3n + 1)}{2}$.« -/
theorem naloga12_ab (n : ℕ) : (2:ℝ) + 9 * 3 = 29 ∧ ∑ i ∈ Finset.range n, ((2:ℝ) + i * 3) = n / 2 * (2 * 2 + (n - 1) * 3) ∧
      (n:ℝ) / 2 * (2 * 2 + (n - 1) * 3) = n / 2 * (4 + 3 * n - 3) ∧ (n:ℝ) / 2 * (4 + 3 * n - 3) = n * (3 * n + 1) / 2 := by
  refine ⟨by norm_num, ?_, by ring, by ring⟩
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring
/-- Naloga 12 c): `n(3n + 1)/2 = 155` ⇔ `3n² + n − 310 = 0`; `D = 1 + 12·310 = 3721 = 61²`;
`n = (−1 ± 61)/6`, torej `n = 10` ali `n = −31/3`; med naravnimi števili le `n = 10` (`10·31/2 = 155`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-c
besedilo: »c) Enačba $\frac{n(3n + 1)}{2} = 155$ da $3n^2 + n - 310 = 0$. 4. c) Diskriminanta je $1 + 12 \cdot 310 = 3721 = 61^2$, zato $n = \frac{-1 \pm 61}{6}$: $n = 10$ ali $n = -\frac{31}{3}$. 5. c) Število vrst je naravno število, zato je $n = 10$. Preverba: $\frac{10 \cdot 31}{2} = 155$.« -/
theorem naloga12_c : (∀ n : ℝ, n * (3 * n + 1) / 2 = 155 ↔ 3 * n ^ 2 + n - 310 = 0) ∧ (1:ℝ) + 12 * 310 = 3721 ∧
      (3721:ℝ) = 61 ^ 2 ∧ (∀ n : ℝ, 3 * n ^ 2 + n - 310 = 0 ↔ n = 10 ∨ n = -31 / 3) ∧
      (-1 + 61 : ℝ) / 6 = 10 ∧ (-1 - 61 : ℝ) / 6 = -31 / 3 ∧ (10:ℝ) * 31 / 2 = 155 ∧ ∀ n : ℕ, (n:ℝ) * (3 * n + 1) / 2 = 155 ↔ n = 10 := by
  have kv : ∀ n : ℝ, 3 * n ^ 2 + n - 310 = 0 ↔ n = 10 ∨ n = -31 / 3 := by
    intro n; constructor
    · intro h; have : (n - 10) * (3 * n + 31) = 0 := by linear_combination h
      rcases mul_eq_zero.mp this with h1 | h1
      exacts [.inl (by linarith), .inr (by linarith)]
    · rintro (rfl | rfl) <;> norm_num
  have e1 : ∀ n : ℝ, n * (3 * n + 1) / 2 = 155 ↔ 3 * n ^ 2 + n - 310 = 0 := fun n => by
    constructor <;> intro h <;> linarith
  refine ⟨e1, by norm_num, by norm_num, kv, by norm_num, by norm_num, by norm_num, fun n => ?_⟩
  rw [e1, kv]; constructor
  · rintro (h | h) <;> [(exact_mod_cast h); (have : (0:ℝ) ≤ n := Nat.cast_nonneg n; linarith)]
  · rintro rfl; left; norm_num
/-- Naloga 12 a), korak 1: v prvi vrsti sta `2` smreki, v vsaki naslednji `3` več; splošni člen in deseta vrsta.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-k1
besedilo: »a) Števila smrek v vrstah so aritmetično zaporedje z $a_1 = 2$ in $d = 3$: $a_{10} = 2 + 9 \cdot 3 = 29$.« -/
theorem naloga12_k1 (a : ℕ → ℕ) (h1 : a 1 = 2) (h : ∀ n, 1 ≤ n → a (n + 1) = a n + 3) :
    (∀ n, a (n + 1) = 2 + n * 3) ∧ a 10 = 2 + 9 * 3 ∧ 2 + 9 * 3 = 29 := by
  have g : ∀ n, a (n + 1) = 2 + n * 3 := fun n => by
    induction n with
    | zero => simpa using h1
    | succ n ih => rw [h (n + 1) (by omega), ih]; ring
  exact ⟨g, g 9, rfl⟩
example := naloga12_k1 (fun n => 3 * n - 1) rfl (fun n hn => by omega)
/-- Naloga 12 b), korak 2: vsota prvih `n` členov `2 + (i − 1)·3`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-k2
besedilo: »b) $S_n = \frac{n}{2}\big(2a_1 + (n - 1)d\big) = \frac{n}{2}(4 + 3n - 3) = \frac{n(3n + 1)}{2}$.« -/
theorem naloga12_k2 (n : ℕ) : ∑ i ∈ Finset.range n, ((2:ℝ) + i * 3) = n / 2 * (2 * 2 + (n - 1) * 3) ∧
    (n:ℝ) / 2 * (2 * 2 + (n - 1) * 3) = n / 2 * (4 + 3 * n - 3) ∧ (n:ℝ) / 2 * (4 + 3 * n - 3) = n * (3 * n + 1) / 2 := (naloga12_ab n).2
/-- Naloga 12 c), korak 3.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-k3
besedilo: »c) Enačba $\frac{n(3n + 1)}{2} = 155$ da $3n^2 + n - 310 = 0$.« -/
theorem naloga12_k3 (n : ℝ) : n * (3 * n + 1) / 2 = 155 ↔ 3 * n ^ 2 + n - 310 = 0 := naloga12_c.1 n
/-- Naloga 12 c), korak 4: diskriminanta in obe rešitvi.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-k4
besedilo: »c) Diskriminanta je $1 + 12 \cdot 310 = 3721 = 61^2$, zato $n = \frac{-1 \pm 61}{6}$: $n = 10$ ali $n = -\frac{31}{3}$.« -/
theorem naloga12_k4 : (1:ℝ) ^ 2 - 4 * 3 * (-310) = 1 + 12 * 310 ∧ (1:ℝ) + 12 * 310 = 3721 ∧ (3721:ℝ) = 61 ^ 2 ∧
    (∀ n : ℝ, 3 * n ^ 2 + n - 310 = 0 ↔ n = (-1 + 61) / 6 ∨ n = (-1 - 61) / 6) ∧
    (-1 + 61 : ℝ) / 6 = 10 ∧ (-1 - 61 : ℝ) / 6 = -(31 / 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun n => ?_, by norm_num, by norm_num⟩
  rw [naloga12_c.2.2.2.1 n]; norm_num
/-- Naloga 12 c), korak 5: med naravnimi števili je edina rešitev `10`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-k5
besedilo: »c) Število vrst je naravno število, zato je $n = 10$. Preverba: $\frac{10 \cdot 31}{2} = 155$.« -/
theorem naloga12_k5 : (∀ n : ℕ, (n:ℝ) * (3 * n + 1) / 2 = 155 ↔ n = 10) ∧ (10:ℝ) * 31 / 2 = 155 := ⟨naloga12_c.2.2.2.2.2.2.2, by norm_num⟩
/-- Naloga 12, odgovor: skupno število smrek v prvih `n` vrstah je `155` natanko za `n = 10`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga12-odgovor
besedilo: »Odgovor: v deseti vrsti je $29$ smrek, s $155$ sadikami gozdar zasadi $10$ vrst.« -/
theorem naloga12_odgovor : 2 + 9 * 3 = 29 ∧ ∀ n : ℕ, ∑ i ∈ Finset.range n, ((2:ℝ) + i * 3) = 155 ↔ n = 10 :=
  ⟨rfl, fun n => by rw [(naloga12_k2 n).1, (naloga12_k2 n).2.1, (naloga12_k2 n).2.2]; exact naloga12_k5.1 n⟩
/-- Naloga 13 a)–c): `AB⃗ = (1, 1, 0)`, `AC⃗ = (0, 1, 1)`, `BC⃗ = (−1, 0, 1)`, vse dolžine `√2`; `cos α = 1/(√2·√2) = 1/2`, `α = 60°`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga13-abc
besedilo: »a) $\vec{AB} = (1, 1, 0)$ in $\vec{AC} = (0, 1, 1)$; $|\vec{AB}| = |\vec{AC}| = \sqrt{2}$. 2. b) $\cos \alpha = \dfrac{\vec{AB} \cdot \vec{AC}}{|\vec{AB}|\,|\vec{AC}|} = \dfrac{1}{\sqrt{2} \cdot \sqrt{2}} = \dfrac{1}{2}$, zato je $\alpha = 60°$. 3. c) $\vec{BC} = (-1, 0, 1)$ in $|\vec{BC}| = \sqrt{2}$: vse tri stranice so dolge $\sqrt{2}$.« -/
theorem naloga13_abc : ((2:ℝ) - 1, (3:ℝ) - 2, (0:ℝ) - 0) = (1, 1, 0) ∧ ((1:ℝ) - 1, (3:ℝ) - 2, (1:ℝ) - 0) = (0, 1, 1) ∧
      ((1:ℝ) - 2, (3:ℝ) - 3, (1:ℝ) - 0) = (-1, 0, 1) ∧
      Real.sqrt (1 ^ 2 + 1 ^ 2 + 0 ^ 2) = Real.sqrt 2 ∧ Real.sqrt (0 ^ 2 + 1 ^ 2 + 1 ^ 2) = Real.sqrt 2 ∧
      Real.sqrt ((-1) ^ 2 + 0 ^ 2 + 1 ^ 2) = Real.sqrt 2 ∧ ((1:ℝ) * 0 + 1 * 1 + 0 * 1) / (Real.sqrt 2 * Real.sqrt 2) = 1 / 2 ∧
      Real.arccos (1 / 2) = 60 * (π / 180) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · rw [Real.mul_self_sqrt (by norm_num)]; norm_num
  · rw [show 60 * (π / 180) = π / 3 by ring, ← Real.cos_pi_div_three,
      Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])]
/-- Naloga 13 d): v paralelogramu `ABDC` je `CD⃗ = AB⃗`, zato `D = C + AB⃗ = (2, 4, 1)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga13-d
besedilo: »d) V paralelogramu $ABDC$ je $\vec{CD} = \vec{AB}$, zato $D = C + \vec{AB} = (2, 4, 1)$.« -/
theorem naloga13_d : ((1:ℝ) + 1, (3:ℝ) + 1, (1:ℝ) + 0) = (2, 4, 1) ∧
    ((2:ℝ) - 1, (4:ℝ) - 3, (1:ℝ) - 1) = ((2:ℝ) - 1, (3:ℝ) - 2, (0:ℝ) - 0) := by norm_num
/-- Točke naloge 13 kot vektorji v `ℝ³`. -/
def A₁₃ : Fin 3 → ℝ := ![1, 2, 0]
/-- Točka `B` naloge 13. -/
def B₁₃ : Fin 3 → ℝ := ![2, 3, 0]
/-- Točka `C` naloge 13. -/
def C₁₃ : Fin 3 → ℝ := ![1, 3, 1]
/-- Točka `D = C + AB⃗` naloge 13. -/
def D₁₃ : Fin 3 → ℝ := C₁₃ + (B₁₃ - A₁₃)
/-- Skalarni produkt v `ℝ³`. -/
def skal (u v : Fin 3 → ℝ) : ℝ := ∑ i, u i * v i
/-- Dolžina vektorja v `ℝ³`. -/
noncomputable def dolz (u : Fin 3 → ℝ) : ℝ := Real.sqrt (skal u u)
/-- Naloga 13 s točkami `A(1, 2, 0)`, `B(2, 3, 0)`, `C(1, 3, 1)`: `AB⃗ = (1, 1, 0)`, `AC⃗ = (0, 1, 1)`,
`BC⃗ = (−1, 0, 1)`; `|AB⃗| = |AC⃗| = |BC⃗| = √2` (trikotnik je enakostraničen);
`cos α = AB⃗·AC⃗/(|AB⃗||AC⃗|) = 1/2`, `α = 60°`; `D = C + AB⃗ = (2, 4, 1)` in `CD⃗ = AB⃗`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga13-tocke
besedilo: »Odgovor: $\vec{AB} = (1, 1, 0)$, $\vec{AC} = (0, 1, 1)$, obe dolžini $\sqrt{2}$; $\alpha = 60°$; trikotnik je enakostraničen; $D(2, 4, 1)$.« -/
theorem naloga13_tocke : B₁₃ - A₁₃ = ![1, 1, 0] ∧ C₁₃ - A₁₃ = ![0, 1, 1] ∧ C₁₃ - B₁₃ = ![-1, 0, 1] ∧
      dolz (B₁₃ - A₁₃) = Real.sqrt 2 ∧ dolz (C₁₃ - A₁₃) = Real.sqrt 2 ∧ dolz (C₁₃ - B₁₃) = Real.sqrt 2 ∧
      skal (B₁₃ - A₁₃) (C₁₃ - A₁₃) / (dolz (B₁₃ - A₁₃) * dolz (C₁₃ - A₁₃)) = 1 / 2 ∧
      Real.arccos (skal (B₁₃ - A₁₃) (C₁₃ - A₁₃) / (dolz (B₁₃ - A₁₃) * dolz (C₁₃ - A₁₃))) = 60 * (π / 180) ∧
      D₁₃ = ![2, 4, 1] ∧ D₁₃ - C₁₃ = B₁₃ - A₁₃ := by
  have e1 : B₁₃ - A₁₃ = ![1, 1, 0] := by
    funext i; fin_cases i <;> norm_num [A₁₃, B₁₃]
  have e2 : C₁₃ - A₁₃ = ![0, 1, 1] := by
    funext i; fin_cases i <;> norm_num [A₁₃, C₁₃]
  have e3 : C₁₃ - B₁₃ = ![-1, 0, 1] := by
    funext i; fin_cases i <;> norm_num [B₁₃, C₁₃]
  have d1 : dolz (B₁₃ - A₁₃) = Real.sqrt 2 := by
    rw [e1, dolz, skal]; simp [Fin.sum_univ_three]; norm_num
  have d2 : dolz (C₁₃ - A₁₃) = Real.sqrt 2 := by
    rw [e2, dolz, skal]; simp [Fin.sum_univ_three]; norm_num
  have d3 : dolz (C₁₃ - B₁₃) = Real.sqrt 2 := by
    rw [e3, dolz, skal]; simp [Fin.sum_univ_three]; norm_num
  have c : skal (B₁₃ - A₁₃) (C₁₃ - A₁₃) / (dolz (B₁₃ - A₁₃) * dolz (C₁₃ - A₁₃)) = 1 / 2 := by
    rw [d1, d2, Real.mul_self_sqrt (by norm_num), e1, e2, skal]; simp [Fin.sum_univ_three]
  have dD : D₁₃ = ![2, 4, 1] := by
    rw [D₁₃, e1]; funext i; fin_cases i <;> simp [C₁₃] <;> norm_num
  refine ⟨e1, e2, e3, d1, d2, d3, c, ?_, dD, by rw [D₁₃]; abel⟩; rw [c, show 60 * (π / 180) = π / 3 by ring, ← Real.cos_pi_div_three,
    Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])]
/-- Naloga 13 a), korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga13-k1
besedilo: »a) $\vec{AB} = (1, 1, 0)$ in $\vec{AC} = (0, 1, 1)$; $|\vec{AB}| = |\vec{AC}| = \sqrt{2}$.« -/
theorem naloga13_k1 : B₁₃ - A₁₃ = ![1, 1, 0] ∧ C₁₃ - A₁₃ = ![0, 1, 1] ∧ dolz (B₁₃ - A₁₃) = dolz (C₁₃ - A₁₃) ∧ dolz (C₁₃ - A₁₃) = √2 :=
  have h := naloga13_tocke; ⟨h.1, h.2.1, h.2.2.2.1.trans h.2.2.2.2.1.symm, h.2.2.2.2.1⟩
/-- Naloga 13 b), korak 2.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga13-k2
besedilo: »b) $\cos \alpha = \dfrac{\vec{AB} \cdot \vec{AC}}{|\vec{AB}|\,|\vec{AC}|} = \dfrac{1}{\sqrt{2} \cdot \sqrt{2}} = \dfrac{1}{2}$, zato je $\alpha = 60°$.« -/
theorem naloga13_k2 : skal (B₁₃ - A₁₃) (C₁₃ - A₁₃) / (dolz (B₁₃ - A₁₃) * dolz (C₁₃ - A₁₃)) = 1 / (√2 * √2) ∧ 1 / (√2 * √2) = 1 / 2 ∧
    arccos (skal (B₁₃ - A₁₃) (C₁₃ - A₁₃) / (dolz (B₁₃ - A₁₃) * dolz (C₁₃ - A₁₃))) = 60 * (π / 180) := by
  have h := naloga13_tocke.2.2.2.2.2.2; have e : 1 / (√2 * √2) = 1 / 2 := by rw [Real.mul_self_sqrt (by norm_num)]
  exact ⟨h.1.trans e.symm, e, h.2.1⟩
/-- Naloga 13 c), korak 3.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga13-k3
besedilo: »c) $\vec{BC} = (-1, 0, 1)$ in $|\vec{BC}| = \sqrt{2}$: vse tri stranice so dolge $\sqrt{2}$.« -/
theorem naloga13_k3 : C₁₃ - B₁₃ = ![-1, 0, 1] ∧ dolz (C₁₃ - B₁₃) = √2 ∧ dolz (B₁₃ - A₁₃) = √2 ∧ dolz (C₁₃ - A₁₃) = √2 :=
  have h := naloga13_tocke; ⟨h.2.2.1, h.2.2.2.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩
/-- Naloga 14 a): splošni člen `C(6, k)·(x²)⁶⁻ᵏ·(−2/x)ᵏ = C(6, k)·(−2)ᵏ·x¹²⁻³ᵏ` za `k = 0, …, 6`
(`x ≠ 0`) in razvoj `(x² − 2/x)⁶ = Σₖ C(6, k)(−2)ᵏ x¹²⁻³ᵏ`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga14-a
besedilo: »a) $\binom{6}{k} (x^2)^{6 - k} \left(-\frac{2}{x}\right)^k = \binom{6}{k} (-2)^k x^{12 - 3k}$ za $k = 0, 1, \ldots, 6$.« -/
theorem naloga14_a (x : ℝ) (hx : x ≠ 0) : (∀ k : ℕ, k ≤ 6 → (Nat.choose 6 k : ℝ) * (x ^ 2) ^ (6 - k) * (-2 / x) ^ k =
      Nat.choose 6 k * (-2) ^ k * x ^ ((12:ℤ) - 3 * k)) ∧
    (x ^ 2 - 2 / x) ^ 6 = ∑ k ∈ Finset.range 7, (Nat.choose 6 k : ℝ) * (-2) ^ k * x ^ ((12:ℤ) - 3 * k) := by
  constructor
  · intro k hk
    interval_cases k <;> norm_num [zpow_neg, div_pow] <;> field_simp <;> ring
  · simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num [zpow_neg, Nat.choose]; field_simp; ring
example := naloga14_a 1 one_ne_zero
/-- Naloga 14 b)–d): `12 − 3k = 0` ⇔ `k = 4`, člen `C(6, 4)·16 = 15·16 = 240`; `12 − 3k = 3` ⇔ `k = 3`,
koeficient `C(6, 3)·(−8) = 20·(−8) = −160`; vsota koeficientov `(1 − 2)⁶ = 1`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga14-bcd
besedilo: »b) Brez $x$: enačba $12 - 3k = 0$ da $k = 4$; člen je $\binom{6}{4} \cdot 16 = 15 \cdot 16 = 240$. 3. c) Pri $x^3$: enačba $12 - 3k = 3$ da $k = 3$; koeficient je $\binom{6}{3} \cdot (-8) = 20 \cdot (-8) = -160$. 4. d) Vsoto koeficientov dobimo pri $x = 1$: $(1 - 2)^6 = 1$.« -/
theorem naloga14_bcd : (∀ k : ℕ, (12:ℤ) - 3 * k = 0 ↔ k = 4) ∧ (Nat.choose 6 4 : ℤ) * (-2) ^ 4 = 15 * 16 ∧
      (15:ℤ) * 16 = 240 ∧ (∀ k : ℕ, (12:ℤ) - 3 * k = 3 ↔ k = 3) ∧ (Nat.choose 6 3 : ℤ) * (-2) ^ 3 = 20 * (-8) ∧ (20:ℤ) * (-8) = -160 ∧
      ((1:ℝ) ^ 2 - 2 / 1) ^ 6 = (1 - 2) ^ 6 ∧ ((1:ℝ) - 2) ^ 6 = 1 ∧ ∑ k ∈ Finset.range 7, (Nat.choose 6 k : ℤ) * (-2) ^ k = 1 := by
  refine ⟨fun k => by omega, by decide, by norm_num, fun k => by omega, by decide, by norm_num,
    by norm_num, by norm_num, by decide⟩
/-- Naloga 14 b), korak 2: eksponent `12 − 3k` je `0` natanko pri `k = 4`, člen je `C(6,4)·(−2)⁴`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga14-k2
besedilo: »b) Brez $x$: enačba $12 - 3k = 0$ da $k = 4$; člen je $\binom{6}{4} \cdot 16 = 15 \cdot 16 = 240$.« -/
theorem naloga14_k2 : (∀ k : ℕ, (12:ℤ) - 3 * k = 0 ↔ k = 4) ∧ (Nat.choose 6 4 : ℤ) * (-2) ^ 4 = Nat.choose 6 4 * 16 ∧
    (Nat.choose 6 4 : ℤ) * 16 = 15 * 16 ∧ (15:ℤ) * 16 = 240 := ⟨naloga14_bcd.1, by norm_num, by decide, by norm_num⟩
/-- Naloga 14 c), korak 3: eksponent `12 − 3k` je `3` natanko pri `k = 3`, koeficient je `C(6,3)·(−2)³`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga14-k3
besedilo: »c) Pri $x^3$: enačba $12 - 3k = 3$ da $k = 3$; koeficient je $\binom{6}{3} \cdot (-8) = 20 \cdot (-8) = -160$.« -/
theorem naloga14_k3 : (∀ k : ℕ, (12:ℤ) - 3 * k = 3 ↔ k = 3) ∧
    (Nat.choose 6 3 : ℤ) * (-2) ^ 3 = Nat.choose 6 3 * (-8) ∧ (Nat.choose 6 3 : ℤ) * (-8) = 20 * (-8) ∧
    (20:ℤ) * (-8) = -160 := ⟨naloga14_bcd.2.2.2.1, by norm_num, by decide, by norm_num⟩
/-- Naloga 14 d), korak 4: vsota koeficientov razvoja je vrednost izraza pri `x = 1`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga14-k4
besedilo: »d) Vsoto koeficientov dobimo pri $x = 1$: $(1 - 2)^6 = 1$.« -/
theorem naloga14_k4 : ∑ k ∈ Finset.range 7, (Nat.choose 6 k : ℝ) * (-2) ^ k = ((1:ℝ) ^ 2 - 2 / 1) ^ 6 ∧
    ((1:ℝ) ^ 2 - 2 / 1) ^ 6 = (1 - 2) ^ 6 ∧ ((1:ℝ) - 2) ^ 6 = 1 := by
  refine ⟨?_, by norm_num, by norm_num⟩; rw [(naloga14_a 1 one_ne_zero).2]; simp
/-- Naloga 14, odgovor: razvoj za vsak `x ≠ 0`, člen pri `x⁰`, koeficient pri `x³` in vsota koeficientov.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga14-odgovor
besedilo: »Odgovor: splošni člen $\binom{6}{k} (-2)^k x^{12 - 3k}$; člen brez $x$ je $240$; koeficient pri $x^3$ je $-160$; vsota koeficientov je $1$.« -/
theorem naloga14_odgovor (x : ℝ) (hx : x ≠ 0) :
    (x ^ 2 - 2 / x) ^ 6 = ∑ k ∈ Finset.range 7, (Nat.choose 6 k : ℝ) * (-2) ^ k * x ^ ((12:ℤ) - 3 * k) ∧
    (x ^ 2 - 2 / x) ^ 6 = x ^ 12 - 12 * x ^ 9 + 60 * x ^ 6 + -160 * x ^ 3 + 240 - 192 / x ^ 3 + 64 / x ^ 6 ∧
    (1:ℝ) - 12 + 60 + -160 + 240 - 192 + 64 = 1 := by refine ⟨(naloga14_a x hx).2, by field_simp; ring, by norm_num⟩
example := naloga14_odgovor 1 one_ne_zero
/-- Naloga 15 a): `sin 2x = sin x` ⇔ `sin x(2 cos x − 1) = 0`; na `[0, π]` so rešitve `0`, `π/3`, `π`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-a
besedilo: »a) Z dvojnim kotom dobimo enačbo $2 \sin x \cos x = \sin x$, torej $\sin x\,(2 \cos x - 1) = 0$. Enačbe ne delimo s $\sin x$, ker bi izgubili rešitve. 2. a) Enačba $\sin x = 0$ da na $[0, \pi]$ rešitvi $x = 0$ in $x = \pi$, enačba $\cos x = \frac{1}{2}$ pa $x = \frac{\pi}{3}$.« -/
theorem naloga15_a : (∀ x : ℝ, Real.sin (2 * x) - Real.sin x = Real.sin x * (2 * Real.cos x - 1)) ∧
      ∀ x ∈ Icc 0 π, Real.sin (2 * x) = Real.sin x ↔ x = 0 ∨ x = π / 3 ∨ x = π := by
  have raz : ∀ x : ℝ, Real.sin (2 * x) - Real.sin x = Real.sin x * (2 * Real.cos x - 1) := by
    intro x; rw [Real.sin_two_mul]; ring
  refine ⟨raz, fun x hx => ⟨fun h => ?_, ?_⟩⟩
  · have : Real.sin x * (2 * Real.cos x - 1) = 0 := by rw [← raz]; linarith
    rcases mul_eq_zero.mp this with h1 | h1
    · rcases hx.1.eq_or_lt with h0 | h0
      · left; exact h0.symm
      · rcases hx.2.eq_or_lt with hp | hp <;> [(right; right; exact hp); exact absurd h1 (Real.sin_pos_of_pos_of_lt_pi h0 hp).ne']
    · right; left
      have hc : Real.cos x = Real.cos (π / 3) := by rw [Real.cos_pi_div_three]; linarith
      exact Real.injOn_cos hx ⟨by positivity, by linarith [Real.pi_pos]⟩ hc
  · rintro (rfl | rfl | rfl) <;> [simp; (rw [show 2 * (π / 3) = π - π / 3 by ring, Real.sin_pi_sub]); (rw [Real.sin_two_pi, Real.sin_pi])]
/-- Naloga 15 a), korak 1: dvojni kot in razstavljanje.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k1
besedilo: »a) Z dvojnim kotom dobimo enačbo $2 \sin x \cos x = \sin x$, torej $\sin x\,(2 \cos x - 1) = 0$.« -/
theorem naloga15_k1 (x : ℝ) : (sin (2 * x) = sin x ↔ 2 * sin x * cos x = sin x) ∧
    (2 * sin x * cos x = sin x ↔ sin x * (2 * cos x - 1) = 0) := ⟨by rw [Real.sin_two_mul], by constructor <;> intro h <;> linarith⟩
/-- Naloga 15 a), korak 2: rešitve obeh enačb na `[0, π]`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k2
besedilo: »a) Enačba $\sin x = 0$ da na $[0, \pi]$ rešitvi $x = 0$ in $x = \pi$, enačba $\cos x = \frac{1}{2}$ pa $x = \frac{\pi}{3}$.« -/
theorem naloga15_k2 : {x ∈ Icc 0 π | sin x = 0} = {0, π} ∧ {x ∈ Icc 0 π | cos x = 1 / 2} = {π / 3} := by
  have hp := Real.pi_pos; constructor <;> ext x <;> simp only [Set.mem_ofPred_eq, mem_Icc, mem_insert_iff, mem_singleton_iff]
  · refine ⟨fun ⟨⟨h0, h1⟩, h⟩ => ?_, ?_⟩
    · by_contra hn
      rw [not_or] at hn; exact (Real.sin_pos_of_pos_of_lt_pi (lt_of_le_of_ne h0 (Ne.symm hn.1)) (lt_of_le_of_ne h1 hn.2)).ne' h
    · rintro (rfl | rfl) <;> [(exact ⟨⟨le_rfl, hp.le⟩, Real.sin_zero⟩); (exact ⟨⟨hp.le, le_rfl⟩, Real.sin_pi⟩)]
  · refine ⟨fun ⟨h, hc⟩ => Real.injOn_cos h ⟨by positivity, by linarith⟩ (hc.trans Real.cos_pi_div_three.symm), ?_⟩
    rintro rfl; exact ⟨⟨by positivity, by linarith⟩, Real.cos_pi_div_three⟩
/-- Naloga 15 b): na `[0, π]` leži graf `g(x) = sin 2x` nad grafom `f(x) = sin x` natanko na `(0, π/3)`
(na `(0, π)` je `sin x > 0`, zato ima razlika predznak `2 cos x − 1`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-b
besedilo: »b) Graf funkcije $g$ leži nad grafom funkcije $f$ na intervalu $\left(0, \frac{\pi}{3}\right)$.« -/
theorem naloga15_b : {x ∈ Icc 0 π | Real.sin x < Real.sin (2 * x)} = Ioo 0 (π / 3) := by
  have raz := naloga15_a.1; have hpi := Real.pi_pos; ext x; simp only [Set.mem_ofPred_eq, mem_Icc, mem_Ioo]; constructor
  · rintro ⟨⟨h0, hp⟩, h⟩; have hd : 0 < Real.sin x * (2 * Real.cos x - 1) := by rw [← raz]; linarith
    rcases h0.eq_or_lt with h0' | h0'
    · subst h0'; simp at hd
    · have hs : 0 < Real.sin x := by
        rcases hp.eq_or_lt with hp' | hp' <;> [(subst hp'; simp at hd); exact Real.sin_pos_of_pos_of_lt_pi h0' hp']
      have hc : 1 / 2 < Real.cos x := by
        have := (pos_iff_pos_of_mul_pos hd).mp hs; linarith
      refine ⟨h0', ?_⟩
      by_contra hx
      push Not at hx; have : Real.cos x ≤ Real.cos (π / 3) := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) hp hx
      rw [Real.cos_pi_div_three] at this; linarith
  · rintro ⟨h0, h3⟩; have hs : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith); have hc : Real.cos (π / 3) < Real.cos x :=
      Real.cos_lt_cos_of_nonneg_of_le_pi h0.le (by linarith) h3
    rw [Real.cos_pi_div_three] at hc
    refine ⟨⟨h0.le, by linarith⟩, ?_⟩; have : 0 < Real.sin x * (2 * Real.cos x - 1) := mul_pos hs (by linarith); linarith [raz x]
/-- Naloga 15 b), korak 3: predznak razlike `g − f` na `(0, π)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k3
besedilo: »b) Razlika je $g(x) - f(x) = \sin x\,(2 \cos x - 1)$. Na $(0, \pi)$ je $\sin x > 0$, zato ima razlika predznak izraza $2 \cos x - 1$: pozitiven za $0 < x < \frac{\pi}{3}$ in negativen za $\frac{\pi}{3} < x < \pi$.« -/
theorem naloga15_k3 : (∀ x : ℝ, sin (2 * x) - sin x = sin x * (2 * cos x - 1)) ∧
    Ioo 0 π ⊆ {x | 0 < sin x} ∧ {x ∈ Ioo 0 π | 0 < 2 * cos x - 1} = Ioo 0 (π / 3) ∧ {x ∈ Ioo 0 π | 2 * cos x - 1 < 0} = Ioo (π / 3) π := by
  have hp := Real.pi_pos; have h3 : π / 3 ∈ Icc 0 π := ⟨by positivity, by linarith⟩
  have k : ∀ x ∈ Icc 0 π, (cos (π / 3) < cos x ↔ x < π / 3) ∧ (cos x < cos (π / 3) ↔ π / 3 < x) :=
    fun x hx => ⟨Real.strictAntiOn_cos.lt_iff_gt h3 hx, Real.strictAntiOn_cos.lt_iff_gt hx h3⟩
  rw [Real.cos_pi_div_three] at k
  refine ⟨naloga15_a.1, fun x hx => Real.sin_pos_of_mem_Ioo hx, ?_, ?_⟩ <;> ext x <;> simp only [Set.mem_ofPred_eq, mem_Ioo]
  · exact ⟨fun ⟨h, a⟩ => ⟨h.1, (k x ⟨h.1.le, h.2.le⟩).1.mp (by linarith)⟩, fun ⟨a, b⟩ =>
      ⟨⟨a, by linarith⟩, by linarith [(k x ⟨a.le, by linarith⟩).1.mpr b]⟩⟩
  · exact ⟨fun ⟨h, a⟩ => ⟨(k x ⟨h.1.le, h.2.le⟩).2.mp (by linarith), h.2⟩, fun ⟨a, b⟩ =>
      ⟨⟨by linarith, b⟩, by linarith [(k x ⟨by linarith, b.le⟩).2.mpr a]⟩⟩
/-- Naloga 15 c): `F(x) = −½ cos 2x + cos x` je primitivna funkcija za `sin 2x − sin x`;
`F(π/3) = 1/4 + 1/2 = 3/4`, `F(0) = −1/2 + 1 = 1/2`, `F(π) = −1/2 − 1 = −3/2`;
`S₁ = 3/4 − 1/2 = 1/4`, `S₂ = 3/4 + 3/2 = 9/4`, `S = 1/4 + 9/4 = 5/2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-c
besedilo: »c) Primitivna funkcija za $\sin 2x - \sin x$ je $F(x) = -\frac{1}{2} \cos 2x + \cos x$, za $\sin x - \sin 2x$ pa $-F(x)$. 7. c) $F\left(\frac{\pi}{3}\right) = \frac{1}{4} + \frac{1}{2} = \frac{3}{4}$, $F(0) = -\frac{1}{2} + 1 = \frac{1}{2}$ in $F(\pi) = -\frac{1}{2} - 1 = -\frac{3}{2}$. 8. c) $S_1 = \frac{3}{4} - \frac{1}{2} = \frac{1}{4}$ in $S_2 = \frac{3}{4} + \frac{3}{2} = \frac{9}{4}$. 9. c) $S = \frac{1}{4} + \frac{9}{4} = \frac{5}{2}$.« -/
theorem naloga15_c :
    let F : ℝ → ℝ := fun x => -(1 / 2) * Real.cos (2 * x) + Real.cos x
    (∀ x, HasDerivAt F (Real.sin (2 * x) - Real.sin x) x) ∧ F (π / 3) = 1 / 4 + 1 / 2 ∧ F 0 = -(1 / 2) + 1 ∧ F π = -(1 / 2) - 1 ∧
      ∫ x in (0:ℝ)..(π / 3), (Real.sin (2 * x) - Real.sin x) = 3 / 4 - 1 / 2 ∧ (3 / 4 - 1 / 2 : ℝ) = 1 / 4 ∧
      ∫ x in (π / 3)..π, (Real.sin x - Real.sin (2 * x)) = 3 / 4 + 3 / 2 ∧ (3 / 4 + 3 / 2 : ℝ) = 9 / 4 ∧
      (1 / 4 + 9 / 4 : ℝ) = 5 / 2 := by
  intro F; have hF : ∀ x, HasDerivAt F (Real.sin (2 * x) - Real.sin x) x := by
    intro x; have h1 := (((hasDerivAt_id' x).const_mul 2).cos).const_mul (-(1 / 2))
    exact (h1.add (Real.hasDerivAt_cos x)).congr_deriv (by ring)
  have hG : ∀ x, HasDerivAt (fun x => -F x) (Real.sin x - Real.sin (2 * x)) x := by
    intro x; exact (hF x).neg.congr_deriv (by ring)
  have c23 : Real.cos (2 * (π / 3)) = -(1 / 2) := by
    rw [show 2 * (π / 3) = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]
  have F3 : F (π / 3) = 3 / 4 := by
    show -(1 / 2) * Real.cos (2 * (π / 3)) + Real.cos (π / 3) = 3 / 4
    rw [c23, Real.cos_pi_div_three]; norm_num
  have F0 : F 0 = 1 / 2 := by
    show -(1 / 2) * Real.cos (2 * 0) + Real.cos 0 = 1 / 2
    simp; norm_num
  have Fp : F π = -(3 / 2) := by
    show -(1 / 2) * Real.cos (2 * π) + Real.cos π = -(3 / 2)
    rw [Real.cos_two_pi, Real.cos_pi]; norm_num
  refine ⟨hF, by rw [F3]; norm_num, by rw [F0]; norm_num, by rw [Fp]; norm_num, ?_, by norm_num, ?_,
    by norm_num, by norm_num⟩
  · rw [newton_leibniz F _ 0 (π / 3) hF (by fun_prop), F3, F0]
  · rw [newton_leibniz (fun x => -F x) _ (π / 3) π hG (by fun_prop), F3, Fp]; norm_num
/-- Naloga 15 c), korak 5: ploščina med grafoma je `S = ∫₀^π |g(x) − f(x)| dx = S₁ + S₂`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k5
besedilo: »c) Lik razdelimo na dva dela, $S = S_1 + S_2$. Pri tem je $S_1 = \int_0^{\pi/3} (\sin 2x - \sin x)\,dx$ in $S_2 = \int_{\pi/3}^{\pi} (\sin x - \sin 2x)\,dx$.« -/
theorem naloga15_k5 : ∫ x in (0:ℝ)..π, |sin (2 * x) - sin x| =
    (∫ x in (0:ℝ)..(π / 3), (sin (2 * x) - sin x)) + ∫ x in (π / 3)..π, (sin x - sin (2 * x)) := by
  have hp := Real.pi_pos; have hc : Continuous fun x : ℝ => |sin (2 * x) - sin x| := by fun_prop
  have k := naloga15_b; rw [← intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable 0 (π / 3))
    (hc.intervalIntegrable (π / 3) π)]
  congr 1 <;> refine intervalIntegral.integral_congr fun x hx => ?_
  · rw [uIcc_of_le (by positivity)] at hx; have s := Real.sin_nonneg_of_nonneg_of_le_pi hx.1 (by linarith [hx.2])
    have c := Real.cos_le_cos_of_nonneg_of_le_pi hx.1 (by linarith) hx.2; rw [Real.cos_pi_div_three] at c
    exact abs_of_nonneg (by rw [naloga15_a.1]; exact mul_nonneg s (by linarith))
  · rw [uIcc_of_le (by linarith)] at hx; have s := Real.sin_nonneg_of_nonneg_of_le_pi (le_trans (by positivity) hx.1) hx.2
    have c := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) hx.2 hx.1; rw [Real.cos_pi_div_three] at c
    rw [abs_of_nonpos (by rw [naloga15_a.1]; exact mul_nonpos_of_nonneg_of_nonpos s (by linarith)), neg_sub]
/-- Primitivna funkcija iz naloge 15: `F(x) = −½ cos 2x + cos x`. -/
noncomputable def F₁₅ (x : ℝ) : ℝ := -(1 / 2) * cos (2 * x) + cos x
/-- Naloga 15 c), korak 6.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k6
besedilo: »c) Primitivna funkcija za $\sin 2x - \sin x$ je $F(x) = -\frac{1}{2} \cos 2x + \cos x$, za $\sin x - \sin 2x$ pa $-F(x)$.« -/
theorem naloga15_k6 (x : ℝ) : HasDerivAt F₁₅ (sin (2 * x) - sin x) x ∧ HasDerivAt (fun x => -F₁₅ x) (sin x - sin (2 * x)) x :=
  ⟨naloga15_c.1 x, (naloga15_c.1 x).neg.congr_deriv (by ring)⟩
/-- Naloga 15 c), korak 7.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k7
besedilo: »c) $F\left(\frac{\pi}{3}\right) = \frac{1}{4} + \frac{1}{2} = \frac{3}{4}$, $F(0) = -\frac{1}{2} + 1 = \frac{1}{2}$ in $F(\pi) = -\frac{1}{2} - 1 = -\frac{3}{2}$.« -/
theorem naloga15_k7 : (F₁₅ (π / 3) = 1 / 4 + 1 / 2 ∧ (1 / 4 + 1 / 2 : ℝ) = 3 / 4) ∧
    (F₁₅ 0 = -(1 / 2) + 1 ∧ (-(1 / 2) + 1 : ℝ) = 1 / 2) ∧ F₁₅ π = -(1 / 2) - 1 ∧ (-(1 / 2) - 1 : ℝ) = -(3 / 2) :=
  ⟨⟨naloga15_c.2.1, by norm_num⟩, ⟨naloga15_c.2.2.1, by norm_num⟩, naloga15_c.2.2.2.1, by norm_num⟩
/-- Naloga 15 c), korak 8: `S₁ = F(π/3) − F(0)`, `S₂ = F(π/3) − F(π)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k8
besedilo: »c) $S_1 = \frac{3}{4} - \frac{1}{2} = \frac{1}{4}$ in $S_2 = \frac{3}{4} + \frac{3}{2} = \frac{9}{4}$.« -/
theorem naloga15_k8 : (∫ x in (0:ℝ)..(π / 3), (sin (2 * x) - sin x) = 3 / 4 - 1 / 2 ∧
      (3 / 4 - 1 / 2 : ℝ) = 1 / 4) ∧ ∫ x in (π / 3)..π, (sin x - sin (2 * x)) = 3 / 4 + 3 / 2 ∧
    (3 / 4 + 3 / 2 : ℝ) = 9 / 4 := have h := naloga15_c.2.2.2.2; ⟨⟨h.1, h.2.1⟩, h.2.2.1, h.2.2.2.1⟩
/-- Naloga 15 c), korak 9: ploščina med grafoma.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-k9
besedilo: »c) $S = \frac{1}{4} + \frac{9}{4} = \frac{5}{2}$.« -/
theorem naloga15_k9 : ∫ x in (0:ℝ)..π, |sin (2 * x) - sin x| = 1 / 4 + 9 / 4 ∧ (1 / 4 + 9 / 4 : ℝ) = 5 / 2 := by
  rw [naloga15_k5, naloga15_k8.1.1, naloga15_k8.2.1]; norm_num
/-- Naloga 15, odgovor.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga15-odgovor
besedilo: »Odgovor: rešitve enačbe so $0$, $\frac{\pi}{3}$ in $\pi$; graf $g$ leži nad grafom $f$ na $\left(0, \frac{\pi}{3}\right)$; ploščina lika je $\frac{5}{2}$.« -/
theorem naloga15_odgovor : {x ∈ Icc 0 π | sin (2 * x) = sin x} = {0, π / 3, π} ∧ {x ∈ Icc 0 π | sin x < sin (2 * x)} = Ioo 0 (π / 3) ∧
    ∫ x in (0:ℝ)..π, |sin (2 * x) - sin x| = 5 / 2 := by
  refine ⟨Set.ext fun x => ⟨fun h => (naloga15_a.2 x h.1).mp h.2, fun h => ?_⟩, naloga15_b, naloga15_k9.1.trans naloga15_k9.2⟩
  have hx : x ∈ Icc 0 π := by
    have hp := Real.pi_pos; rcases h with rfl | rfl | h
    exacts [⟨le_rfl, hp.le⟩, ⟨by positivity, by linarith⟩, by rw [show x = π from h]; exact ⟨hp.le, le_rfl⟩]
  exact ⟨hx, (naloga15_a.2 x hx).mpr h⟩
/-- Zaporedje iz naloge 16: `aₙ = (2n + 1)/(n + 3)`. -/
noncomputable def a₁₆ (n : ℕ) : ℝ := (2 * n + 1) / (n + 3)
/-- Naloga 16 a), c): `aₙ = (2 + 1/n)/(1 + 3/n) = 2 − 5/(n + 3)`, limita je `2`, `aₙ < 2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-limita
besedilo: »a) Števec in imenovalec delimo z $n$: $a_n = \dfrac{2 + \frac{1}{n}}{1 + \frac{3}{n}}$, zato je limita $2$.« -/
theorem naloga16_limita : (∀ n : ℕ, 1 ≤ n → a₁₆ n = (2 + 1 / n) / (1 + 3 / n)) ∧ (∀ n : ℕ, a₁₆ n = 2 - 5 / (n + 3)) ∧
      Tendsto a₁₆ atTop (𝓝 2) ∧ ∀ n, a₁₆ n < 2 := by
  have e : ∀ n : ℕ, a₁₆ n = 2 - 5 / (n + 3) := by
    intro n; have : (n:ℝ) + 3 ≠ 0 := by positivity
    unfold a₁₆; field_simp; ring
  refine ⟨fun n hn => ?_, e, ?_, fun n => ?_⟩
  · have : (n:ℝ) ≠ 0 := by positivity
    have : (n:ℝ) + 3 ≠ 0 := by positivity
    unfold a₁₆; field_simp
  · have h3 : Tendsto (fun n : ℕ => (n:ℝ) + 3) atTop atTop := tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
    have := tendsto_const_nhds (x := (2:ℝ)).sub (tendsto_const_nhds (x := (5:ℝ)).div_atTop h3); rw [sub_zero] at this
    exact this.congr (fun n => (e n).symm)
  · rw [e]; have : 0 < 5 / ((n:ℝ) + 3) := by positivity
    linarith
/-- Naloga 16 b): `aₙ₊₁ − aₙ = ((2n + 3)(n + 3) − (2n + 1)(n + 4))/((n + 3)(n + 4))`, števec
`(2n² + 9n + 9) − (2n² + 9n + 4) = 5`, zato `aₙ₊₁ − aₙ = 5/((n + 3)(n + 4)) > 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-narasca
besedilo: »b) Števec je $(2n^2 + 9n + 9) - (2n^2 + 9n + 4) = 5$, zato je $a_{n+1} - a_n = \dfrac{5}{(n + 3)(n + 4)} > 0$ za vsak $n$.« -/
theorem naloga16_narasca (n : ℕ) : a₁₆ (n + 1) - a₁₆ n = ((2 * n + 3) * (n + 3) - (2 * n + 1) * (n + 4)) / ((n + 3) * (n + 4)) ∧
      ((2 * n + 3) * (n + 3) - (2 * n + 1) * (n + 4) : ℝ) = (2 * n ^ 2 + 9 * n + 9) - (2 * n ^ 2 + 9 * n + 4) ∧
      ((2 * n ^ 2 + 9 * n + 9) - (2 * n ^ 2 + 9 * n + 4) : ℝ) = 5 ∧
      a₁₆ (n + 1) - a₁₆ n = 5 / ((n + 3) * (n + 4)) ∧ a₁₆ n < a₁₆ (n + 1) := by
  have h1 : a₁₆ (n + 1) - a₁₆ n = ((2 * n + 3) * (n + 3) - (2 * n + 1) * (n + 4)) / ((n + 3) * (n + 4)) := by
    have : (n:ℝ) + 3 ≠ 0 := by positivity
    have : (n:ℝ) + 4 ≠ 0 := by positivity
    unfold a₁₆; push_cast; field_simp; ring
  have h2 : a₁₆ (n + 1) - a₁₆ n = 5 / ((n + 3) * (n + 4)) := by rw [h1]; congr 1; ring
  refine ⟨h1, by ring, by ring, h2, ?_⟩; have : 0 < 5 / (((n:ℝ) + 3) * (n + 4)) := by positivity
  linarith
/-- Naloga 16 c): zaporedje narašča, zato je natančna spodnja meja `a₁ = 3/4`: `3/4 ≤ aₙ < 2` za `n ≥ 1`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-meje
besedilo: »c) Zaporedje narašča, zato je natančna (največja) spodnja meja prvi člen $a_1 = \frac{3}{4}$. 5. c) Zapis $a_n = 2 - \dfrac{5}{n + 3}$ pokaže, da je $a_n < 2$ za vsak $n$: $2$ je zgornja meja.« -/
theorem naloga16_meje : a₁₆ 1 = 3 / 4 ∧ IsLeast {y | ∃ n : ℕ, 1 ≤ n ∧ a₁₆ n = y} (3 / 4) ∧ ∀ n : ℕ, 1 ≤ n → 3 / 4 ≤ a₁₆ n ∧ a₁₆ n < 2 := by
  have mono : Monotone a₁₆ := monotone_nat_of_le_succ fun n => (naloga16_narasca n).2.2.2.2.le; have a1 : a₁₆ 1 = 3 / 4 := by norm_num [a₁₆]
  have low : ∀ n : ℕ, 1 ≤ n → 3 / 4 ≤ a₁₆ n := fun n hn => a1 ▸ mono hn
  refine ⟨a1, ⟨⟨1, le_rfl, a1⟩, ?_⟩, fun n hn => ⟨low n hn, naloga16_limita.2.2.2 n⟩⟩; rintro y ⟨n, hn, rfl⟩; exact low n hn
/-- Naloga 16 d): `|aₙ − 2| = 5/(n + 3)`; `5/(n + 3) < 1/100` ⇔ `n + 3 > 500` ⇔ `n > 497`; pri `n = 497`
je razlika natanko `5/500 = 0,01`; od `498.` člena naprej je razlika manjša od `0,01`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-d
besedilo: »d) $|a_n - 2| = \dfrac{5}{n + 3}$, zahtevamo $\dfrac{5}{n + 3} < \dfrac{1}{100}$, torej $n + 3 > 500$ in $n > 497$. 7. d) Za $n = 497$ je razlika natanko $\frac{5}{500} = 0{,}01$, kar ni manj kot $0{,}01$.« -/
theorem naloga16_d : (∀ n : ℕ, |a₁₆ n - 2| = 5 / (n + 3)) ∧ (∀ n : ℕ, (5:ℝ) / (n + 3) < 1 / 100 ↔ 497 < n) ∧
      |a₁₆ 497 - 2| = 5 / 500 ∧ (5:ℝ) / 500 = 0.01 ∧ ∀ n : ℕ, |a₁₆ n - 2| < 0.01 ↔ 498 ≤ n := by
  have habs : ∀ n : ℕ, |a₁₆ n - 2| = 5 / (n + 3) := by
    intro n; rw [(naloga16_limita.2.1 n), show (2:ℝ) - 5 / (n + 3) - 2 = -(5 / (n + 3)) by ring, abs_neg,
      abs_of_pos (by positivity)]
  have hlt : ∀ n : ℕ, (5:ℝ) / (n + 3) < 1 / 100 ↔ 497 < n := by
    intro n; rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
    constructor
    · intro h; have : (497:ℝ) < n := by linarith
      exact_mod_cast this
    · intro h; have : (498:ℝ) ≤ n := by exact_mod_cast h
      linarith
  refine ⟨habs, hlt, by rw [habs]; norm_num, by norm_num, fun n => ?_⟩
  rw [habs, show (0.01:ℝ) = 1 / 100 by norm_num, hlt]
  omega
/-- Naloga 16 b), korak 2: razlika zaporednih členov in števec na skupnem imenovalcu.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-k2
besedilo: »b) $a_{n+1} - a_n = \dfrac{2n + 3}{n + 4} - \dfrac{2n + 1}{n + 3}$. Na skupnem imenovalcu $(n + 3)(n + 4)$ je števec $(2n + 3)(n + 3) - (2n + 1)(n + 4)$.« -/
theorem naloga16_k2 (n : ℕ) : a₁₆ (n + 1) - a₁₆ n = (2 * n + 3) / (n + 4) - (2 * n + 1) / (n + 3) ∧
    (2 * (n:ℝ) + 3) / (n + 4) - (2 * n + 1) / (n + 3) = ((2 * n + 3) * (n + 3) - (2 * n + 1) * (n + 4)) / ((n + 3) * (n + 4)) := by
  have h : a₁₆ (n + 1) - a₁₆ n = (2 * n + 3) / (n + 4) - (2 * n + 1) / (n + 3) := by
    unfold a₁₆; push_cast; congr 2 <;> ring
  exact ⟨h, h.symm.trans (naloga16_narasca n).1⟩
/-- Naloga 16 c), korak 4: `3/4` je natančna spodnja meja množice členov (`n ≥ 1`) in je prvi člen.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-k4
besedilo: »c) Zaporedje narašča, zato je natančna (največja) spodnja meja prvi člen $a_1 = \frac{3}{4}$.« -/
theorem naloga16_k4 : StrictMono a₁₆ ∧ a₁₆ 1 = 3 / 4 ∧ IsGLB {y | ∃ n : ℕ, 1 ≤ n ∧ a₁₆ n = y} (3 / 4) :=
  ⟨strictMono_nat_of_lt_succ fun n => (naloga16_narasca n).2.2.2.2, naloga16_meje.1, naloga16_meje.2.1.isGLB⟩
/-- Naloga 16 c), korak 5.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-k5
besedilo: »c) Zapis $a_n = 2 - \dfrac{5}{n + 3}$ pokaže, da je $a_n < 2$ za vsak $n$: $2$ je zgornja meja.« -/
theorem naloga16_k5 (n : ℕ) : a₁₆ n = 2 - 5 / (n + 3) ∧ a₁₆ n < 2 := ⟨naloga16_limita.2.1 n, naloga16_limita.2.2.2 n⟩
/-- Naloga 16 d), korak 6.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-k6
besedilo: »d) $|a_n - 2| = \dfrac{5}{n + 3}$, zahtevamo $\dfrac{5}{n + 3} < \dfrac{1}{100}$, torej $n + 3 > 500$ in $n > 497$.« -/
theorem naloga16_k6 (n : ℕ) : |a₁₆ n - 2| = 5 / (n + 3) ∧ ((5:ℝ) / (n + 3) < 1 / 100 ↔ n + 3 > 500) ∧ (n + 3 > 500 ↔ n > 497) :=
  ⟨naloga16_d.1 n, by rw [naloga16_d.2.1 n]; omega, by omega⟩
/-- Naloga 16 d), korak 7: pri `n = 497` neenačba še ni izpolnjena.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-k7
besedilo: »d) Za $n = 497$ je razlika natanko $\frac{5}{500} = 0{,}01$, kar ni manj kot $0{,}01$.« -/
theorem naloga16_k7 : |a₁₆ 497 - 2| = 5 / 500 ∧ (5:ℝ) / 500 = 0.01 ∧ ¬ |a₁₆ 497 - 2| < 0.01 :=
  ⟨naloga16_d.2.2.1, by norm_num, by rw [naloga16_d.2.2.1]; norm_num⟩
/-- Naloga 16, odgovor.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga16-odgovor
besedilo: »Odgovor: limita je $2$; zaporedje narašča; $\frac{3}{4} \leq a_n < 2$; od $498.$ člena naprej je razlika do limite manjša od $0{,}01$.« -/
theorem naloga16_odgovor : Tendsto a₁₆ atTop (𝓝 2) ∧ StrictMono a₁₆ ∧
    a₁₆ '' Ici 1 ⊆ Ico (3 / 4) 2 ∧ ∀ n : ℕ, |a₁₆ n - 2| < 0.01 ↔ 498 ≤ n :=
  ⟨naloga16_limita.2.2.1, naloga16_k4.1, by rintro _ ⟨n, hn, rfl⟩; exact naloga16_meje.2.2 n hn, naloga16_d.2.2.2.2⟩

/-! ## Pola 2, naloge 17–24 -/
/-- Naloga 17: `cos α = 1,4/4,5 = 0,3111…`; višina `h = √(4,5² − 1,4²) = √18,29 = 4,2766… ≈ 4,28 m`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga17
besedilo: »Višina: $h = \sqrt{4{,}5^2 - 1{,}4^2} = \sqrt{18{,}29} = 4{,}2766\ldots\,\text{m} \approx 4{,}28\,\text{m}$.« -/
theorem naloga17 : (0.3111:ℝ) ≤ 1.4 / 4.5 ∧ (1.4:ℝ) / 4.5 < 0.3112 ∧ (4.5:ℝ) ^ 2 - 1.4 ^ 2 = 18.29 ∧
      (4.2766:ℝ) < Real.sqrt 18.29 ∧ Real.sqrt 18.29 < 4.2767 ∧ |Real.sqrt 18.29 - 4.28| ≤ 0.005 := by
  obtain ⟨h1, h2⟩ := koren2 18.29 4.2766 4.2767 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by norm_num, by norm_num, by norm_num, h1, h2, blizu (by linarith) (by linarith)⟩
/-- Naloga 17, korak 2: kosinus kota ob tleh in kot `α = arccos(1,4/4,5)` v stopinjah.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga17-k2
besedilo: »Kot $\alpha$ ob tleh: $\cos \alpha = \dfrac{1{,}4}{4{,}5} = 0{,}3111\ldots$, zato $\alpha = 71{,}873\ldots^\circ \approx 71{,}9^\circ$.« -/
theorem naloga17_k2 : (0.3111:ℝ) ≤ 1.4 / 4.5 ∧ (1.4:ℝ) / 4.5 < 0.3112 ∧
    71.873 < arccos (1.4 / 4.5) * 180 / π ∧ arccos (1.4 / 4.5) * 180 / π < 71.874 ∧ |arccos (1.4 / 4.5) * 180 / π - 71.9| ≤ 0.05 := by
  have a := (sc_meja 18.126 0 2 0 0.311109 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).2.2
  have b := (sc_meja 18.127 0 2 0.311118 1 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).2.1
  obtain ⟨x, y⟩ := arccos_stopinj (1.4 / 4.5) 71.873 71.874 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [(cos_kompl _).1, show (90:ℝ) - 71.874 = 18.126 by norm_num]; exact a.trans (by norm_num))
    (by rw [(cos_kompl _).1, show (90:ℝ) - 71.873 = 18.127 by norm_num]; exact lt_trans (by norm_num) b)
  exact ⟨by norm_num, by norm_num, x, y, blizu (by linarith) (by linarith)⟩
/-- Naloga 17, odgovor: kot na desetinko stopinje, višina na centimeter.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga17-odgovor
besedilo: »Odgovor: lestev oklepa s tlemi kot približno $71{,}9^\circ$ in seže do višine približno $4{,}28\,\text{m}$.« -/
theorem naloga17_odgovor : |arccos (1.4 / 4.5) * 180 / π - 71.9| ≤ 0.05 ∧ |√(4.5 ^ 2 - 1.4 ^ 2) - 4.28| ≤ 0.005 :=
  ⟨naloga17_k2.2.2.2.2, by rw [naloga17.2.2.1]; exact naloga17.2.2.2.2.2⟩
/-- Naloga 18: `12 400·a⁵ = 13 900` ⇔ `a⁵ = 13 900/12 400 = 1,12096…`; `a = ⁵√1,12096… = 1,023101… ≈ 1,02310`;
`N(15) = 12 400·a¹⁵ = 17 466,3… ≈ 17 466`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga18
besedilo: »Odgovor: $a \approx 1{,}02310$, leta $2035$ bo imelo mesto približno $17\,466$ prebivalcev.« -/
theorem naloga18 :
    let a : ℝ := (13900 / 12400 : ℝ) ^ (1 / 5 : ℝ)
    (∀ b : ℝ, 0 < b → (12400 * b ^ 5 = 13900 ↔ b = a)) ∧ (1.12096:ℝ) ≤ 13900 / 12400 ∧
      (13900 / 12400 : ℝ) < 1.12097 ∧ (1.023101:ℝ) < a ∧ a < 1.023102 ∧ |a - 1.02310| ≤ 0.000005 ∧
      (17466.3:ℝ) ≤ 12400 * a ^ 15 ∧ 12400 * a ^ 15 < 17466.4 ∧ |12400 * a ^ 15 - 17466| ≤ 0.5 := by
  intro a; have ha0 : 0 < a := Real.rpow_pos_of_pos (by norm_num) _; have ha5 : a ^ 5 = 13900 / 12400 := by
    show ((13900 / 12400 : ℝ) ^ (1 / 5 : ℝ)) ^ 5 = _
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  have ha15 : a ^ 15 = (13900 / 12400) ^ 3 := by rw [show 15 = 5 * 3 by rfl, pow_mul, ha5]
  obtain ⟨b1, b2⟩ := koren_meje a (13900 / 12400) 1.023101 1.023102 5 ha0.le (by norm_num) ha5
    (by norm_num) (by norm_num)
  refine ⟨fun b hb => ⟨fun h => ?_, fun h => ?_⟩, by norm_num, by norm_num, b1, b2,
    blizu (by linarith) (by linarith), by rw [ha15]; norm_num, by rw [ha15]; norm_num,
    blizu (by rw [ha15]; norm_num) (by rw [ha15]; norm_num)⟩
  · have : b ^ 5 = a ^ 5 := by rw [ha5]; linarith
    exact (pow_left_inj₀ hb.le ha0.le (by norm_num)).mp this
  · rw [h, ha5]; norm_num
/-- Naloga 18, korak 1: `N(5) = 12 400·a⁵ = 13 900`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga18-k1
besedilo: »Iz $N(5) = 13\,900$ dobimo $12\,400 \cdot a^5 = 13\,900$, torej $a^5 = \dfrac{13\,900}{12\,400} = 1{,}12096\ldots$« -/
theorem naloga18_k1 (a : ℝ) : (12400 * a ^ 5 = 13900 ↔ a ^ 5 = 13900 / 12400) ∧ (1.12096:ℝ) ≤ 13900 / 12400 ∧
    (13900:ℝ) / 12400 < 1.12097 := ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num⟩
/-- Naloga 18, korak 2: `a` je edina pozitivna rešitev enačbe `a⁵ = 13 900/12 400`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga18-k2
besedilo: »$a = \sqrt[5]{1{,}12096\ldots} = 1{,}023101\ldots \approx 1{,}02310$.« -/
theorem naloga18_k2 (a : ℝ) (ha : 0 < a) (h : a ^ 5 = 13900 / 12400) :
    a = (13900 / 12400 : ℝ) ^ (1 / 5 : ℝ) ∧ (1.023101:ℝ) ≤ a ∧ a < 1.023102 ∧ |a - 1.02310| ≤ 0.000005 := by
  have e := (naloga18.1 a ha).mp (by rw [h]; norm_num); have k := naloga18.2.2.2
  exact ⟨e, by rw [e]; exact k.1.le, by rw [e]; exact k.2.1, by rw [e]; exact k.2.2.1⟩
/-- Pomožna trditev: peti koren zadošča pogojema prejšnjega izreka.
pomozno -/
theorem a₁₈_ok : 0 < (13900 / 12400 : ℝ) ^ (1 / 5 : ℝ) ∧ ((13900 / 12400 : ℝ) ^ (1 / 5 : ℝ)) ^ 5 = 13900 / 12400 := by
  have h : 0 < (13900 / 12400 : ℝ) ^ (1 / 5 : ℝ) := by positivity
  exact ⟨h, by linarith [(naloga18.1 _ h).mpr rfl]⟩
example := naloga18_k2 _ a₁₈_ok.1 a₁₈_ok.2
/-- Naloga 18, korak 3: leto `2035` je `15` let po letu `2020`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga18-k3
besedilo: »Leto $2035$ je $t = 15$: $N(15) = 12\,400 \cdot a^{15} = 17\,466{,}3\ldots \approx 17\,466$.« -/
theorem naloga18_k3 (a : ℝ) (h : a ^ 5 = 13900 / 12400) : 2035 - 2020 = 15 ∧ (17466.3:ℝ) ≤ 12400 * a ^ 15 ∧
    12400 * a ^ 15 < 17466.4 ∧ |12400 * a ^ 15 - 17466| ≤ 0.5 := by
  rw [show a ^ 15 = (a ^ 5) ^ 3 by ring, h]; exact ⟨rfl, by norm_num, by norm_num, blizu (by norm_num) (by norm_num)⟩
example := naloga18_k3 _ a₁₈_ok.2
/-- Naloga 19 a): `pH = −log(3,2·10⁻⁵) = 6 − 5·log 2 / log 10 = 4,4948… ≈ 4,49`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga19-a
besedilo: »$\text{pH} = -\log\left(3{,}2 \cdot 10^{-5}\right) = 4{,}4948\ldots \approx 4{,}49$« -/
theorem naloga19_a : -Real.logb 10 (3.2 * 10 ^ (-5:ℤ)) = 6 - 5 * Real.log 2 / Real.log 10 ∧
      (4.4948:ℝ) ≤ -Real.logb 10 (3.2 * 10 ^ (-5:ℤ)) ∧ -Real.logb 10 (3.2 * 10 ^ (-5:ℤ)) < 4.4949 ∧
      |-Real.logb 10 (3.2 * 10 ^ (-5:ℤ)) - 4.49| ≤ 0.005 := by
  have hl10 : Real.log 10 = 3 * Real.log 2 - Real.log (1 - 0.2) := by
    rw [show (10:ℝ) = 2 ^ 3 / (1 - 0.2) by norm_num, Real.log_div (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  have e : -Real.logb 10 (3.2 * 10 ^ (-5:ℤ)) = 6 - 5 * Real.log 2 / Real.log 10 := by
    have hpos : 0 < Real.log 10 := Real.log_pos (by norm_num); rw [show (3.2:ℝ) * 10 ^ (-5:ℤ) = 2 ^ 5 / 10 ^ 6 by norm_num, Real.logb,
      Real.log_div (by norm_num) (by norm_num), Real.log_pow, Real.log_pow]
    field_simp
    push_cast; ring
  obtain ⟨l1, l2⟩ := log_meje 0.2 20 (by norm_num [abs_of_pos]) (-0.2231435514) (-0.2231435512)
    (by norm_num [Finset.sum_range_succ, abs_of_pos]) (by norm_num [Finset.sum_range_succ, abs_of_pos])
  have t1 := Real.log_two_gt_d9; have t2 := Real.log_two_lt_d9; have hpos : 0 < Real.log 10 := Real.log_pos (by norm_num)
  have q1 : 5 * Real.log 2 / Real.log 10 ≤ 1.5052 := by
    rw [div_le_iff₀ hpos]; rw [hl10]; nlinarith
  have q2 : 1.5051 < 5 * Real.log 2 / Real.log 10 := by
    rw [lt_div_iff₀ hpos]; rw [hl10]; nlinarith
  rw [e]; exact ⟨rfl, by linarith, by linarith, blizu (by linarith) (by linarith)⟩
/-- Naloga 19 b): iz `pH₂ = pH₁ + 1,5` (`c₁, c₂ > 0`) sledi `log(c₁/c₂) = 1,5` in `c₁/c₂ = 10^1,5`;
`10^1,5 = 10√10 = 31,62… ≈ 31,6`; `c₂ = 3,2·10⁻⁵/10^1,5 = 1,0119…·10⁻⁶ ≈ 1,01·10⁻⁶`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga19-b
besedilo: »b) Če je $\text{pH}_2 = \text{pH}_1 + 1{,}5$, je $-\log c_2 = -\log c_1 + 1{,}5$, torej $\log \dfrac{c_1}{c_2} = 1{,}5$ in $\dfrac{c_1}{c_2} = 10^{1{,}5} = 31{,}62\ldots \approx 31{,}6$ (logaritem + potence z racionalnimi eksponenti). 3. b) $c_2 = \dfrac{3{,}2 \cdot 10^{-5}}{10^{1{,}5}} = 1{,}0119\ldots \cdot 10^{-6} \approx 1{,}01 \cdot 10^{-6}\,\text{mol/l}$« -/
theorem naloga19_b : (∀ c₁ c₂ : ℝ, 0 < c₁ → 0 < c₂ → (-Real.logb 10 c₂ = -Real.logb 10 c₁ + 1.5 ↔
      Real.logb 10 (c₁ / c₂) = 1.5) ∧ (Real.logb 10 (c₁ / c₂) = 1.5 ↔ c₁ / c₂ = 10 ^ (1.5:ℝ))) ∧
      (10:ℝ) ^ (1.5:ℝ) = 10 * Real.sqrt 10 ∧ (31.62:ℝ) ≤ 10 ^ (1.5:ℝ) ∧ (10:ℝ) ^ (1.5:ℝ) < 31.63 ∧ |(10:ℝ) ^ (1.5:ℝ) - 31.6| ≤ 0.05 ∧
      (1.0119:ℝ) ≤ 3.2 * 10 ^ (-5:ℤ) / 10 ^ (1.5:ℝ) * 10 ^ 6 ∧ 3.2 * 10 ^ (-5:ℤ) / (10:ℝ) ^ (1.5:ℝ) * 10 ^ 6 < 1.0120 ∧
      |3.2 * 10 ^ (-5:ℤ) / (10:ℝ) ^ (1.5:ℝ) * 10 ^ 6 - 1.01| ≤ 0.005 := by
  have h15 : (10:ℝ) ^ (1.5:ℝ) = 10 * Real.sqrt 10 := by
    rw [show (1.5:ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add (by norm_num), Real.rpow_one,
      Real.sqrt_eq_rpow]
  obtain ⟨s1, s2⟩ := koren2 10 3.16227 3.16228 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hs : 0 < Real.sqrt 10 := by positivity
  have c2 : 3.2 * 10 ^ (-5:ℤ) / (10:ℝ) ^ (1.5:ℝ) * 10 ^ 6 = 3.2 / Real.sqrt 10 := by
    rw [h15]; field_simp
  refine ⟨fun c₁ c₂ h1 h2 => ⟨?_, ?_⟩, h15, by rw [h15]; linarith, by rw [h15]; linarith,
    blizu (by rw [h15]; linarith) (by rw [h15]; linarith), ?_, ?_, ?_⟩
  · rw [Real.logb_div h1.ne' h2.ne']; constructor <;> intro h <;> linarith
  · exact Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (div_pos h1 h2) |>.trans eq_comm
  · rw [c2, le_div_iff₀ hs]; nlinarith
  · rw [c2, div_lt_iff₀ hs]; nlinarith
  · rw [c2]; have a1 : (1.0119:ℝ) ≤ 3.2 / Real.sqrt 10 := by rw [le_div_iff₀ hs]; nlinarith
    have a2 : 3.2 / Real.sqrt 10 < (1.0120:ℝ) := by rw [div_lt_iff₀ hs]; nlinarith
    exact blizu (by linarith) (by linarith)
/-- Naloga 19 b), korak 2: povečanje pH za `1,5` pomeni razmerje koncentracij `10^1,5`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga19-k2
besedilo: »b) Če je $\text{pH}_2 = \text{pH}_1 + 1{,}5$, je $-\log c_2 = -\log c_1 + 1{,}5$, torej $\log \dfrac{c_1}{c_2} = 1{,}5$ in $\dfrac{c_1}{c_2} = 10^{1{,}5} = 31{,}62\ldots \approx 31{,}6$« -/
theorem naloga19_k2 (c₁ c₂ : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) : (-logb 10 c₂ = -logb 10 c₁ + 1.5 ↔ logb 10 (c₁ / c₂) = 1.5) ∧
    (logb 10 (c₁ / c₂) = 1.5 ↔ c₁ / c₂ = 10 ^ (1.5:ℝ)) ∧ (31.62:ℝ) ≤ 10 ^ (1.5:ℝ) ∧
    (10:ℝ) ^ (1.5:ℝ) < 31.63 ∧ |(10:ℝ) ^ (1.5:ℝ) - 31.6| ≤ 0.05 :=
  have h := naloga19_b; ⟨(h.1 c₁ c₂ h1 h2).1, (h.1 c₁ c₂ h1 h2).2, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩
example := naloga19_k2 1 2 (by norm_num) (by norm_num)
/-- Naloga 19 b), korak 3: `c₂ = c₁/10^1,5`; številke zapisa `a·10⁻⁶` so vrednost, pomnožena z `10⁶`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga19-k3
besedilo: »b) $c_2 = \dfrac{3{,}2 \cdot 10^{-5}}{10^{1{,}5}} = 1{,}0119\ldots \cdot 10^{-6} \approx 1{,}01 \cdot 10^{-6}\,\text{mol/l}$« -/
theorem naloga19_k3 : (∀ c₂ : ℝ, c₂ ≠ 0 → (3.2 * 10 ^ (-5:ℤ) / c₂ = 10 ^ (1.5:ℝ) ↔ c₂ = 3.2 * 10 ^ (-5:ℤ) / 10 ^ (1.5:ℝ))) ∧
    (1.0119:ℝ) ≤ 3.2 * 10 ^ (-5:ℤ) / 10 ^ (1.5:ℝ) * 10 ^ 6 ∧ 3.2 * 10 ^ (-5:ℤ) / (10:ℝ) ^ (1.5:ℝ) * 10 ^ 6 < 1.0120 ∧
    |3.2 * 10 ^ (-5:ℤ) / (10:ℝ) ^ (1.5:ℝ) * 10 ^ 6 - 1.01| ≤ 0.005 := by
  refine ⟨fun c hc => ?_, naloga19_b.2.2.2.2.2⟩; have : (0:ℝ) < 10 ^ (1.5:ℝ) := by positivity
  rw [div_eq_iff hc, eq_div_iff this.ne', eq_comm, mul_comm]
example := naloga19_k3.1 1 one_ne_zero
/-- Naloga 19, odgovor.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga19-odgovor
besedilo: »Odgovor: pH je približno $4{,}49$; koncentracija se zmanjša približno $31{,}6$-krat, na približno $1{,}01 \cdot 10^{-6}\,\text{mol/l}$.« -/
theorem naloga19_odgovor : |-logb 10 (3.2 * 10 ^ (-5:ℤ)) - 4.49| ≤ 0.005 ∧ |(10:ℝ) ^ (1.5:ℝ) - 31.6| ≤ 0.05 ∧
    |3.2 * 10 ^ (-5:ℤ) / (10:ℝ) ^ (1.5:ℝ) * 10 ^ 6 - 1.01| ≤ 0.005 := ⟨naloga19_a.2.2.2, naloga19_b.2.2.2.2.1, naloga19_b.2.2.2.2.2.2.2⟩
/-- Podatki iz naloge 20. -/
def sklece : List ℝ := [12, 15, 11, 18, 14, 16, 13, 19]
/-- Naloga 20: vsota `118`, `x̄ = 118/8 = 14,75`; kvadrati odklonov `7,5625 + 0,0625 + 14,0625 + 10,5625 +
0,5625 + 1,5625 + 3,0625 + 18,0625 = 55,5`; `σ = √(55,5/8) = √6,9375 = 2,6339… ≈ 2,63`; pri deljenju
s `7` je odklon `≈ 2,82`; na `(x̄ − σ, x̄ + σ)` (zaokroženo `(12,12; 17,38)`) ležijo `13`, `14`, `15`, `16`, ne pa `11`, `12`, `18`, `19`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga20
besedilo: »Odgovor: $\bar x = 14{,}75$, $\sigma \approx 2{,}63$, na intervalu so $4$ podatki.« -/
theorem naloga20 : sklece.sum = 118 ∧ (118:ℝ) / 8 = 14.75 ∧ (sklece.map fun v => (v - 14.75) ^ 2) =
        [7.5625, 0.0625, 14.0625, 10.5625, 0.5625, 1.5625, 3.0625, 18.0625] ∧
      (sklece.map fun v => (v - 14.75) ^ 2).sum = 55.5 ∧ (55.5:ℝ) / 8 = 6.9375 ∧
      (2.6339:ℝ) < Real.sqrt 6.9375 ∧ Real.sqrt 6.9375 < 2.6340 ∧ |Real.sqrt 6.9375 - 2.63| ≤ 0.005 ∧
      |Real.sqrt (55.5 / 7) - 2.82| ≤ 0.005 ∧ |14.75 - Real.sqrt 6.9375 - 12.12| ≤ 0.005 ∧ |14.75 + Real.sqrt 6.9375 - 17.38| ≤ 0.005 ∧
      (∀ v ∈ ({13, 14, 15, 16} : Set ℝ), 14.75 - Real.sqrt 6.9375 < v ∧ v < 14.75 + Real.sqrt 6.9375) ∧
      (∀ v ∈ ({11, 12, 18, 19} : Set ℝ), ¬ (14.75 - Real.sqrt 6.9375 < v ∧ v < 14.75 + Real.sqrt 6.9375)) := by
  obtain ⟨s1, s2⟩ := koren2 6.9375 2.6339 2.6340 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨t1, t2⟩ := koren2 (55.5 / 7) 2.8157 2.8158 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [sklece], by norm_num, by norm_num [sklece], by norm_num [sklece], by norm_num,
    s1, s2, blizu (by linarith) (by linarith), blizu (by linarith) (by linarith),
    blizu (by linarith) (by linarith), blizu (by linarith) (by linarith), ?_, ?_⟩
  · intro v hv; simp only [mem_insert_iff, mem_singleton_iff] at hv; rcases hv with rfl | rfl | rfl | rfl <;> constructor <;> linarith
  · intro v hv h; simp only [mem_insert_iff, mem_singleton_iff] at hv; rcases hv with rfl | rfl | rfl | rfl <;> linarith [h.1, h.2]
/-- Naloga 20, točkovanje: z `s = √(55,5/7) ≈ 2,82` je interval `(x̄ − s, x̄ + s)` zaokroženo
`(11,93; 17,57)`; v njem leži natanko `5` podatkov (`12`, `13`, `14`, `15`, `16`), ne pa `11`, `18`, `19` (podatki so prav teh osem števil).
pomozno -/
theorem naloga20_s : |14.75 - Real.sqrt (55.5 / 7) - 11.93| ≤ 0.005 ∧ |14.75 + Real.sqrt (55.5 / 7) - 17.57| ≤ 0.005 ∧
      (∀ v ∈ ({12, 13, 14, 15, 16} : Set ℝ), 14.75 - Real.sqrt (55.5 / 7) < v ∧ v < 14.75 + Real.sqrt (55.5 / 7)) ∧
      (∀ v ∈ ({11, 18, 19} : Set ℝ), ¬ (14.75 - Real.sqrt (55.5 / 7) < v ∧ v < 14.75 + Real.sqrt (55.5 / 7))) ∧
      sklece.length = 8 ∧ sklece.Nodup ∧ ∀ v : ℝ, v ∈ sklece ↔ v ∈ ({12, 13, 14, 15, 16, 11, 18, 19} : Set ℝ) := by
  obtain ⟨t1, t2⟩ := koren2 (55.5 / 7) 2.8157 2.8158 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨blizu (by linarith) (by linarith), blizu (by linarith) (by linarith), ?_, ?_, rfl, ?_, ?_⟩
  · intro v hv; simp only [mem_insert_iff, mem_singleton_iff] at hv; rcases hv with rfl | rfl | rfl | rfl | rfl <;> constructor <;> linarith
  · intro v hv h; simp only [mem_insert_iff, mem_singleton_iff] at hv; rcases hv with rfl | rfl | rfl <;> linarith [h.1, h.2]
  · simp [sklece]
  · intro v; simp only [sklece, List.mem_cons, List.not_mem_nil, mem_insert_iff, mem_singleton_iff, or_false]
    tauto
/-- Naloga 20, korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga20-k1
besedilo: »Vsota podatkov je $12 + 15 + 11 + 18 + 14 + 16 + 13 + 19 = 118$, zato $\bar x = \dfrac{118}{8} = 14{,}75$« -/
theorem naloga20_k1 : sklece.sum = 12 + 15 + 11 + 18 + 14 + 16 + 13 + 19 ∧ sklece.sum = 118 ∧ sklece.length = 8 ∧
    (118:ℝ) / 8 = 14.75 := ⟨by norm_num [sklece], naloga20.1, rfl, naloga20.2.1⟩
/-- Naloga 20, korak 2: kvadrati odklonov od `x̄ = 14,75` in njihova vsota.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga20-k2
besedilo: »Vsota kvadratov odklonov: $7{,}5625 + 0{,}0625 + 14{,}0625 + 10{,}5625 + 0{,}5625 + 1{,}5625 + 3{,}0625 + 18{,}0625 = 55{,}5$.« -/
theorem naloga20_k2 : (sklece.map fun v => (v - 14.75) ^ 2) = [7.5625, 0.0625, 14.0625, 10.5625, 0.5625, 1.5625, 3.0625, 18.0625] ∧
    (7.5625 + 0.0625 + 14.0625 + 10.5625 + 0.5625 + 1.5625 + 3.0625 + 18.0625 : ℝ) = 55.5 := ⟨naloga20.2.2.1, by norm_num⟩
/-- Naloga 20, korak 3: standardni odklon in odklon pri deljenju s `7`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga20-k3
besedilo: »$\sigma = \sqrt{\dfrac{55{,}5}{8}} = \sqrt{6{,}9375} = 2{,}6339\ldots \approx 2{,}63$. Na računalu je to tipka $\sigma_x$; tipka $s_x$ deli z $N - 1 = 7$ in da $2{,}82$, kar tu ni iskani odklon.« -/
theorem naloga20_k3 : (55.5:ℝ) / 8 = 6.9375 ∧ (2.6339:ℝ) ≤ √(55.5 / 8) ∧ √(55.5 / 8) < 2.6340 ∧
    |√(55.5 / 8) - 2.63| ≤ 0.005 ∧ 8 - 1 = 7 ∧ |√(55.5 / 7) - 2.82| ≤ 0.005 := by
  have h := naloga20.2.2.2.2; rw [h.1]; exact ⟨rfl, h.2.1.le, h.2.2.1, h.2.2.2.1, rfl, h.2.2.2.2.1⟩
/-- Naloga 20, korak 4: krajišči intervala (na stotinko) in vsi podatki v njem (`σ = √6,9375`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga20-k4
besedilo: »Interval je $(12{,}12; 17{,}38)$ (realna števila in intervali). V njem ležijo podatki $13$, $14$, $15$ in $16$, torej $4$ podatki.« -/
theorem naloga20_k4 : |14.75 - √6.9375 - 12.12| ≤ 0.005 ∧ |14.75 + √6.9375 - 17.38| ≤ 0.005 ∧
    {v | v ∈ sklece ∧ 14.75 - √6.9375 < v ∧ v < 14.75 + √6.9375} = {13, 14, 15, 16} ∧ ({13, 14, 15, 16} : Finset ℕ).card = 4 := by
  have h := naloga20.2.2.2.2.2.2.2.2.2; refine ⟨h.1, h.2.1, Set.ext fun v => ⟨fun ⟨m, i⟩ => ?_, fun m => ⟨?_, h.2.2.1 v m⟩⟩, rfl⟩
  · by_contra hn
    refine h.2.2.2 v ?_ i; simp only [sklece, List.mem_cons, List.not_mem_nil, or_false, mem_insert_iff, mem_singleton_iff] at m hn ⊢
    tauto
  · simp only [sklece, List.mem_cons, List.not_mem_nil, or_false, mem_insert_iff, mem_singleton_iff] at m ⊢
    tauto
/-- Naloga 21: kot ob središču `360°/9 = 40°`; iz `a/2 = r sin 20°` sledi `a = 10 sin 20°`;
`S = 9·r² sin 40°/2 = 225 sin 40°/2`; delež je `S/(πr²)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga21
besedilo: »S = 9 \cdot \dfrac{r^2 \sin 40^\circ}{2} = \dfrac{225 \sin 40^\circ}{2}« -/
theorem naloga21 (a S : ℝ) : (360:ℝ) / 9 = 40 ∧ (a / 2 = 5 * Real.sin (20 * (π / 180)) → a = 10 * Real.sin (20 * (π / 180))) ∧
      9 * (5 ^ 2 * Real.sin (40 * (π / 180)) / 2) = 225 * Real.sin (40 * (π / 180)) / 2 ∧ (S = 225 * Real.sin (40 * (π / 180)) / 2 →
        S / (π * 5 ^ 2) = 9 * Real.sin (40 * (π / 180)) / (2 * π)) := by
  refine ⟨by norm_num, fun h => by linarith, by ring, fun h => ?_⟩
  rw [h]; field_simp; ring
/-- Naloga 21, števila: `a = 10 sin 20° = 3,4202… ≈ 3,42`, `S = 225 sin 40°/2 = 72,3136… ≈ 72,31`,
delež `S/(πr²) = 9 sin 40°/(2π) = 0,920725… ≈ 92,07 %`. Meje za `s = sin 20°` dobimo iz
`3s − 4s³ = sin 60° = √3/2` (funkcija `3s − 4s³` narašča na `[0, 1/2]`, `0 < s < sin 30° = 1/2`), nato `sin² 40° = 4s²(1 − s²)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga21-stevila
besedilo: »Odgovor: stranica meri približno $3{,}42\,\text{cm}$, ploščina je približno $72{,}31\,\text{cm}^2$, devetkotnik pokriva približno $92{,}07\,\%$ kroga.« -/
theorem naloga21_stevila : (3.4202:ℝ) ≤ 10 * Real.sin (20 * (π / 180)) ∧ 10 * Real.sin (20 * (π / 180)) < 3.4203 ∧
      |10 * Real.sin (20 * (π / 180)) - 3.42| ≤ 0.005 ∧ (72.3136:ℝ) ≤ 225 * Real.sin (40 * (π / 180)) / 2 ∧
      225 * Real.sin (40 * (π / 180)) / 2 < 72.3137 ∧ |225 * Real.sin (40 * (π / 180)) / 2 - 72.31| ≤ 0.005 ∧
      (0.920725:ℝ) ≤ 9 * Real.sin (40 * (π / 180)) / (2 * π) ∧ 9 * Real.sin (40 * (π / 180)) / (2 * π) < 0.920726 ∧
      |100 * (9 * Real.sin (40 * (π / 180)) / (2 * π)) - 92.07| ≤ 0.005 := by
  rw [show 20 * (π / 180) = π / 9 by ring, show 40 * (π / 180) = 2 * (π / 9) by ring]; have hp := Real.pi_pos; have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  set s := Real.sin (π / 9) with hs
  have s0 : 0 < s := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith); have s12 : s < 1 / 2 := by
    rw [← Real.sin_pi_div_six]; exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  have h3 : 3 * s - 4 * s ^ 3 = Real.sqrt 3 / 2 := by
    rw [hs, ← Real.sin_three_mul, ← Real.sin_pi_div_three]; congr 1; ring
  obtain ⟨r1, r2⟩ := koren2 3 1.7320508075 1.7320508076 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  have sl : (0.34202014:ℝ) < s := by
    by_contra h
    replace h := not_lt.mp h
    have m : 0 ≤ ((0.34202014:ℝ) - s) * (3 - 4 * ((0.34202014:ℝ) ^ 2 + 0.34202014 * s + s ^ 2)) := mul_nonneg (by linarith) (by nlinarith)
    have key : 3 * s - 4 * s ^ 3 ≤ 3 * 0.34202014 - 4 * (0.34202014:ℝ) ^ 3 := by nlinarith [m]
    norm_num at key; linarith
  have su : s < (0.34202015:ℝ) := by
    by_contra h
    replace h := not_lt.mp h
    have m : 0 ≤ (s - (0.34202015:ℝ)) * (3 - 4 * (s ^ 2 + s * 0.34202015 + (0.34202015:ℝ) ^ 2)) := mul_nonneg (by linarith) (by nlinarith)
    have key : 3 * 0.34202015 - 4 * (0.34202015:ℝ) ^ 3 ≤ 3 * s - 4 * s ^ 3 := by nlinarith [m]
    norm_num at key; linarith
  set t := Real.sin (2 * (π / 9)) with ht
  have t2 : t ^ 2 = 4 * s ^ 2 * (1 - s ^ 2) := by
    rw [ht, Real.sin_two_mul, mul_pow, mul_pow, Real.cos_sq']; ring
  have t0 : 0 < t := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith); have a1 : (0.34202014:ℝ) ^ 2 < s ^ 2 := by nlinarith
  have a2 : s ^ 2 < (0.34202015:ℝ) ^ 2 := by nlinarith
  obtain ⟨tl, tu⟩ := koren_meje t (4 * s ^ 2 * (1 - s ^ 2)) 0.6427876 0.6427877 2 t0.le (by norm_num) t2
    (by nlinarith [mul_pos (sub_pos.2 a1) (show 0 < 1 - s ^ 2 - (0.34202014:ℝ) ^ 2 by nlinarith)])
    (by nlinarith [mul_pos (sub_pos.2 a2) (show 0 < 1 - s ^ 2 - (0.34202015:ℝ) ^ 2 by nlinarith)])
  have q1 : (0.920725:ℝ) ≤ 9 * t / (2 * π) := by rw [le_div_iff₀ (by positivity)]; nlinarith
  have q2 : 9 * t / (2 * π) < 0.920726 := by rw [div_lt_iff₀ (by positivity)]; nlinarith
  refine ⟨by linarith, by linarith, blizu (by linarith) (by linarith), by linarith, by linarith,
    blizu (by linarith) (by linarith), q1, q2, blizu (by linarith) (by linarith)⟩
/-- Oglišče `k` pravilnega devetkotnika v krogu s polmerom `5` in središčem v izhodišču (kot `k·40°`). -/
noncomputable def d₂₁ (k : ℕ) : ℝ × ℝ := (5 * cos (k * (40 * (π / 180))), 5 * sin (k * (40 * (π / 180))))
/-- Naloga 21, korak 1: oglišča so od središča oddaljena `5`, sosednji sta zasukani za `360°/9 = 40°`, po devetih korakih se vrnemo v prvo.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga21-k1
besedilo: »Devetkotnik razdelimo na $9$ enakokrakih trikotnikov s krakoma $r = 5\,\text{cm}$ in kotom ob središču $\dfrac{360^\circ}{9} = 40^\circ$« -/
theorem naloga21_k1 : (360:ℝ) / 9 = 40 ∧ (∀ k, √((d₂₁ k).1 ^ 2 + (d₂₁ k).2 ^ 2) = 5) ∧ d₂₁ 9 = d₂₁ 0 := by
  refine ⟨by norm_num, fun k => ?_, ?_⟩
  · rw [show (d₂₁ k).1 ^ 2 + (d₂₁ k).2 ^ 2 = 5 ^ 2 by
      unfold d₂₁; linear_combination 25 * Real.cos_sq_add_sin_sq (k * (40 * (π / 180)))]
    exact Real.sqrt_sq (by norm_num)
  · unfold d₂₁; rw [show ((9:ℕ):ℝ) * (40 * (π / 180)) = 2 * π by push_cast; ring]; simp
/-- Naloga 21, korak 2: razdalja sosednjih oglišč je `a = 10 sin 20°` (`a/2 = 5 sin 20°`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga21-k2
besedilo: »Stranica: višina na osnovnico razpolovi trikotnik, zato $\dfrac{a}{2} = r \sin 20^\circ$ in $a = 10 \sin 20^\circ = 3{,}4202\ldots \approx 3{,}42\,\text{cm}$.« -/
theorem naloga21_k2 : √(((d₂₁ 1).1 - (d₂₁ 0).1) ^ 2 + ((d₂₁ 1).2 - (d₂₁ 0).2) ^ 2) = 10 * sin (20 * (π / 180)) ∧
    (∀ a : ℝ, a / 2 = 5 * sin (20 * (π / 180)) ↔ a = 10 * sin (20 * (π / 180))) ∧
    (3.4202:ℝ) ≤ 10 * sin (20 * (π / 180)) ∧ 10 * sin (20 * (π / 180)) < 3.4203 ∧ |10 * sin (20 * (π / 180)) - 3.42| ≤ 0.005 := by
  have h := naloga21_stevila; refine ⟨?_, fun a => by constructor <;> intro h <;> linarith, h.1, h.2.1, h.2.2.1⟩
  have c : cos (40 * (π / 180)) = 1 - 2 * sin (20 * (π / 180)) ^ 2 := by
    rw [show 40 * (π / 180) = 2 * (20 * (π / 180)) by ring, Real.cos_two_mul, Real.cos_sq']; ring
  rw [show ((d₂₁ 1).1 - (d₂₁ 0).1) ^ 2 + ((d₂₁ 1).2 - (d₂₁ 0).2) ^ 2 = (10 * sin (20 * (π / 180))) ^ 2 by
    simp only [d₂₁, Nat.cast_one, one_mul, Nat.cast_zero, zero_mul, Real.cos_zero, Real.sin_zero]
    linear_combination 25 * Real.cos_sq_add_sin_sq (40 * (π / 180)) - 50 * c]
  exact Real.sqrt_sq (by linarith [h.1])
/-- Naloga 21, korak 3: ploščina devetih trikotnikov s krakoma `5` in vmesnim kotom `40°`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga21-k3
besedilo: »Ploščina: $S = 9 \cdot \dfrac{r^2 \sin 40^\circ}{2} = \dfrac{225 \sin 40^\circ}{2} = 72{,}3136\ldots \approx 72{,}31\,\text{cm}^2$.« -/
theorem naloga21_k3 : 9 * (5 ^ 2 * sin (40 * (π / 180)) / 2) = 225 * sin (40 * (π / 180)) / 2 ∧
    (72.3136:ℝ) ≤ 225 * sin (40 * (π / 180)) / 2 ∧ 225 * sin (40 * (π / 180)) / 2 < 72.3137 ∧
    |225 * sin (40 * (π / 180)) / 2 - 72.31| ≤ 0.005 := have h := naloga21_stevila; ⟨by ring, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩
/-- Naloga 21, korak 4: ploščina kroga `25π = 78,5398…` in delež.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga21-k4
besedilo: »Delež: $\dfrac{S}{\pi r^2} = \dfrac{72{,}3136\ldots}{78{,}5398\ldots} = 0{,}920725\ldots \approx 92{,}07\,\%$.« -/
theorem naloga21_k4 : (78.5398:ℝ) ≤ π * 5 ^ 2 ∧ π * 5 ^ 2 < 78.5399 ∧ (0.920725:ℝ) ≤ 225 * sin (40 * (π / 180)) / 2 / (π * 5 ^ 2) ∧
    225 * sin (40 * (π / 180)) / 2 / (π * 5 ^ 2) < 0.920726 ∧ |100 * (225 * sin (40 * (π / 180)) / 2 / (π * 5 ^ 2)) - 92.07| ≤ 0.005 := by
  have h := naloga21_stevila.2.2.2.2.2.2; rw [(naloga21 0 _).2.2.2 rfl]
  exact ⟨by linarith [Real.pi_gt_d6], by linarith [Real.pi_lt_d6], h.1, h.2.1, h.2.2⟩
/-- Naloga 22: diagonala `√89 ≈ 9,43 > 3 + 3`, zato se četrtini ne prekrivata; ugodna ploščina
`2·π·3²/4 = 9π/2 = 14,137…`; `P = (9π/2)/(8·5) = 9π/80 = 0,353429… ≈ 0,3534`.
Ni v Leanu: model geometrijske verjetnosti (enakomerna porazdelitev na pravokotniku, ugodna množica kot
unija četrtin kroga in njena mera); dokazan je le račun ploščin in količnika.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga22
besedilo: »Četrtini se ne prekrivata, ker je diagonala $|AC| = \sqrt{89} \approx 9{,}43\,\text{cm}$ daljša od $3 + 3 = 6\,\text{cm}$. Ugodna ploščina je $2 \cdot \dfrac{\pi \cdot 3^2}{4} = \dfrac{9\pi}{2} = 14{,}137\ldots\,\text{cm}^2$. 3. $P = \dfrac{9\pi/2}{8 \cdot 5} = \dfrac{9\pi}{80} = 0{,}353429\ldots \approx 0{,}3534$.« -/
theorem naloga22 : (8:ℝ) ^ 2 + 5 ^ 2 = 89 ∧ |Real.sqrt 89 - 9.43| ≤ 0.005 ∧ (3 + 3 : ℝ) < Real.sqrt 89 ∧
      2 * (π * 3 ^ 2 / 4) = 9 * π / 2 ∧ (14.137:ℝ) ≤ 9 * π / 2 ∧ 9 * π / 2 < 14.138 ∧
      (9 * π / 2) / (8 * 5) = 9 * π / 80 ∧ (0.353429:ℝ) ≤ 9 * π / 80 ∧ 9 * π / 80 < 0.353430 ∧ |9 * π / 80 - 0.3534| ≤ 0.00005 := by
  obtain ⟨s1, s2⟩ := koren2 89 9.433 9.434 (by norm_num) (by norm_num) (by norm_num) (by norm_num); have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6; refine ⟨by norm_num, blizu (by linarith) (by linarith), by linarith, by ring, by linarith, by linarith,
    by ring, by linarith, by linarith, blizu (by linarith) (by linarith)⟩
/-- Naloga 22, korak 2: v koordinatah `A(0, 0)`, `C(8, 5)` nobena točka ni od obeh oglišč oddaljena manj kot `3`;
diagonala in ploščina dveh četrtin kroga.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga22-k2
besedilo: »Četrtini se ne prekrivata, ker je diagonala $|AC| = \sqrt{89} \approx 9{,}43\,\text{cm}$ daljša od $3 + 3 = 6\,\text{cm}$. Ugodna ploščina je $2 \cdot \dfrac{\pi \cdot 3^2}{4} = \dfrac{9\pi}{2} = 14{,}137\ldots\,\text{cm}^2$.« -/
theorem naloga22_k2 : {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 < 3 ^ 2} ∩ {p | (p.1 - 8) ^ 2 + (p.2 - 5) ^ 2 < 3 ^ 2} = ∅ ∧
    √(8 ^ 2 + 5 ^ 2) = √89 ∧ |√89 - 9.43| ≤ 0.005 ∧ (3:ℝ) + 3 = 6 ∧ 6 < √89 ∧
    2 * (π * 3 ^ 2 / 4) = 9 * π / 2 ∧ (14.137:ℝ) ≤ 9 * π / 2 ∧ 9 * π / 2 < 14.138 := by
  have h := naloga22; refine ⟨Set.eq_empty_iff_forall_notMem.mpr ?_, by rw [h.1], h.2.1, by norm_num, by linarith [h.2.2.1], h.2.2.2.1,
    h.2.2.2.2.1, h.2.2.2.2.2.1⟩
  rintro ⟨x, y⟩ ⟨h1, h2⟩; simp only [Set.mem_ofPred_eq] at h1 h2; nlinarith [sq_nonneg (2 * x - 8), sq_nonneg (2 * y - 5)]
/-- Naloga 22, korak 3: količnik ugodne ploščine in ploščine pravokotnika.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga22-k3
besedilo: »$P = \dfrac{9\pi/2}{8 \cdot 5} = \dfrac{9\pi}{80} = 0{,}353429\ldots \approx 0{,}3534$.« -/
theorem naloga22_k3 : (9 * π / 2) / (8 * 5) = 9 * π / 80 ∧ (0.353429:ℝ) ≤ 9 * π / 80 ∧ 9 * π / 80 < 0.353430 ∧
    |9 * π / 80 - 0.3534| ≤ 0.00005 := naloga22.2.2.2.2.2.2
/-- Naloga 23: `a = 4`, `b = 3`, `e = √(16 − 9) = √7`; `T(2, y)`: `4/16 + y²/9 = 1` ⇔ `y² = 27/4`, v prvem
kvadrantu `y = 3√3/2 ≈ 2,598`; `|F₁T| = √((2 + √7)² + 27/4) = 4 + √7/2 = 5,3228… ≈ 5,32`,
`|F₂T| = 4 − √7/2 = 2,6771… ≈ 2,68`, vsota `8 = 2a`; `|F₁T|² + |F₂T|² = 35,5`, `|F₁T|·|F₂T| = 14,25`, `cos φ = (35,5 − 28)/28,5 = 5/19`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga23
besedilo: »Kosinusni izrek v trikotniku $F_1TF_2$ z $|F_1F_2| = 2\sqrt{7}$: $\cos \varphi = \dfrac{|F_1T|^2 + |F_2T|^2 - 28}{2\,|F_1T|\,|F_2T|} = \dfrac{35{,}5 - 28}{28{,}5} = \dfrac{5}{19}$.« -/
theorem naloga23 : Real.sqrt (4 ^ 2 - 3 ^ 2) = Real.sqrt 7 ∧ (∀ y : ℝ, (2:ℝ) ^ 2 / 16 + y ^ 2 / 9 = 1 ↔ y ^ 2 = 27 / 4) ∧
      (3 * Real.sqrt 3 / 2) ^ 2 = 27 / 4 ∧ 0 < 3 * Real.sqrt 3 / 2 ∧ |3 * Real.sqrt 3 / 2 - 2.598| ≤ 0.0005 ∧
      Real.sqrt ((2 + Real.sqrt 7) ^ 2 + 27 / 4) = 4 + Real.sqrt 7 / 2 ∧ Real.sqrt ((2 - Real.sqrt 7) ^ 2 + 27 / 4) = 4 - Real.sqrt 7 / 2 ∧
      (5.3228:ℝ) ≤ 4 + Real.sqrt 7 / 2 ∧ 4 + Real.sqrt 7 / 2 < (5.3229:ℝ) ∧
      (2.6771:ℝ) ≤ 4 - Real.sqrt 7 / 2 ∧ 4 - Real.sqrt 7 / 2 < (2.6772:ℝ) ∧
      |4 + Real.sqrt 7 / 2 - 5.32| ≤ 0.005 ∧ |4 - Real.sqrt 7 / 2 - 2.68| ≤ 0.005 ∧ (4 + Real.sqrt 7 / 2) + (4 - Real.sqrt 7 / 2) = 2 * 4 ∧
      ((2 + Real.sqrt 7) ^ 2 + 27 / 4) + ((2 - Real.sqrt 7) ^ 2 + 27 / 4) = 2 * (4 + 7) + 27 / 2 ∧
      (2 * (4 + 7) + 27 / 2 : ℝ) = 35.5 ∧ (4 + Real.sqrt 7 / 2) * (4 - Real.sqrt 7 / 2) = 14.25 ∧
      (2 * Real.sqrt 7) ^ 2 = 28 ∧ ((35.5:ℝ) - 28) / (2 * 14.25) = 5 / 19 := by
  have h7 : Real.sqrt 7 ^ 2 = 7 := Real.sq_sqrt (by norm_num); have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  obtain ⟨a1, a2⟩ := koren2 7 2.645751 2.645752 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨b1, b2⟩ := koren2 3 1.73205 1.73206 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have r1 : Real.sqrt ((2 + Real.sqrt 7) ^ 2 + 27 / 4) = 4 + Real.sqrt 7 / 2 := by
    rw [Real.sqrt_eq_iff_mul_self_eq (by positivity) (by linarith)]; linear_combination (3 / 4) * h7
  have r2 : Real.sqrt ((2 - Real.sqrt 7) ^ 2 + 27 / 4) = 4 - Real.sqrt 7 / 2 := by
    rw [Real.sqrt_eq_iff_mul_self_eq (by positivity) (by linarith)]; linear_combination (3 / 4) * h7
  refine ⟨by norm_num, fun y => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    by linear_combination (9 / 4) * h3, by positivity, blizu (by linarith) (by linarith), r1, r2,
    by linarith, by linarith, by linarith, by linarith, blizu (by linarith) (by linarith),
    blizu (by linarith) (by linarith), by ring, by linear_combination 2 * h7, by norm_num,
    by linear_combination (-1 / 4) * h7, by linear_combination 4 * h7, by norm_num⟩
/-- Naloga 23, korak 1: `F₁(−√7, 0)`, `F₂(√7, 0)` sta gorišči: vsota razdalj vsake točke elipse do njiju je `8 = 2a`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga23-k1
besedilo: »$a = 4$, $b = 3$, $e = \sqrt{a^2 - b^2} = \sqrt{7}$, zato $F_1(-\sqrt{7}, 0)$ in $F_2(\sqrt{7}, 0)$« -/
theorem naloga23_k1 : √(4 ^ 2 - 3 ^ 2) = √7 ∧ ∀ x y : ℝ, x ^ 2 / 16 + y ^ 2 / 9 = 1 →
    √((x + √7) ^ 2 + y ^ 2) + √((x - √7) ^ 2 + y ^ 2) = 2 * 4 := by
  refine ⟨naloga23.1, fun x y h => ?_⟩; have h7 : √7 ^ 2 = 7 := Real.sq_sqrt (by norm_num)
  obtain ⟨a1, a2⟩ := koren2 7 2 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hx : |x| ≤ 4 := abs_le_of_sq_le_sq (by nlinarith [sq_nonneg y]) (by norm_num)
  have hb := abs_le.mp ((abs_mul (√7) x).trans_le (mul_le_mul (show |√7| ≤ 3 by rw [abs_of_pos (by linarith)]; exact a2.le) hx
    (abs_nonneg _) (by norm_num)))
  rw [show (x + √7) ^ 2 + y ^ 2 = (4 + √7 * x / 4) ^ 2 by
      linear_combination 9 * h + (1 - x ^ 2 / 16) * h7,
    show (x - √7) ^ 2 + y ^ 2 = (4 - √7 * x / 4) ^ 2 by
      linear_combination 9 * h + (1 - x ^ 2 / 16) * h7,
    Real.sqrt_sq (by linarith [hb.1]), Real.sqrt_sq (by linarith [hb.2])]
  ring
example := naloga23_k1.2 4 0 (by norm_num)
/-- Naloga 23, korak 2: ordinata točke `T(2, y)` elipse v prvem kvadrantu.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga23-k2
besedilo: »$T$: $\dfrac{4}{16} + \dfrac{y^2}{9} = 1$ da $y^2 = \dfrac{27}{4}$ in $y = \dfrac{3\sqrt{3}}{2} \approx 2{,}598$, torej $T\left(2, \tfrac{3\sqrt{3}}{2}\right)$.« -/
theorem naloga23_k2 : (∀ y : ℝ, (4:ℝ) / 16 + y ^ 2 / 9 = 1 ↔ y ^ 2 = 27 / 4) ∧
    {y : ℝ | 0 < y ∧ y ^ 2 = 27 / 4} = {3 * √3 / 2} ∧ |3 * √3 / 2 - 2.598| ≤ 0.0005 := by
  have h := naloga23.2.2; refine ⟨fun y => by constructor <;> intro h <;> linarith, Set.ext fun y => ⟨fun k => ?_, fun k => ?_⟩, h.2.2.1⟩
  · exact (pow_left_inj₀ k.1.le h.2.1.le two_ne_zero).mp (k.2.trans h.1.symm)
  · rw [show y = 3 * √3 / 2 from k]; exact ⟨h.2.1, h.1⟩
/-- Naloga 23, korak 3 (razdalji od `F₁` in `F₂` do `T`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga23-k3
besedilo: »Razdalja med točkama: $|F_1T| = \sqrt{(2 + \sqrt{7})^2 + \tfrac{27}{4}} = 5{,}3228\ldots \approx 5{,}32$ in $|F_2T| = \sqrt{(2 - \sqrt{7})^2 + \tfrac{27}{4}} = 2{,}6771\ldots \approx 2{,}68$ (koordinatni sistem). Preverba: vsota je $8 = 2a$.« -/
theorem naloga23_k3 : let d₁ := √((2 + √7) ^ 2 + 27 / 4)
    let d₂ := √((2 - √7) ^ 2 + 27 / 4)
    ((5.3228:ℝ) ≤ d₁ ∧ d₁ < 5.3229 ∧ |d₁ - 5.32| ≤ 0.005) ∧ ((2.6771:ℝ) ≤ d₂ ∧ d₂ < 2.6772 ∧ |d₂ - 2.68| ≤ 0.005) ∧
      d₁ + d₂ = 8 ∧ (8:ℝ) = 2 * 4 := by
  obtain ⟨-, -, -, -, -, r1, r2, h⟩ := naloga23; rw [r1, r2]
  exact ⟨⟨h.1, h.2.1, h.2.2.2.2.1⟩, ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1⟩, by ring, by norm_num⟩
/-- Naloga 23, korak 4.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga23-k4
besedilo: »Natančno je $|F_1T|^2 + |F_2T|^2 = 2(4 + 7) + \tfrac{27}{2} = 35{,}5$ in $|F_1T| \cdot |F_2T| = 14{,}25$.« -/
theorem naloga23_k4 : let d₁ := √((2 + √7) ^ 2 + 27 / 4)
    let d₂ := √((2 - √7) ^ 2 + 27 / 4)
    d₁ ^ 2 + d₂ ^ 2 = 2 * (4 + 7) + 27 / 2 ∧ (2 * (4 + 7) + 27 / 2 : ℝ) = 35.5 ∧ d₁ * d₂ = 14.25 := by
  have h := naloga23.2.2.2.2.2; refine ⟨?_, by norm_num, ?_⟩
  · rw [Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]; exact h.2.2.2.2.2.2.2.2.2.1
  · rw [h.1, h.2.1]; exact h.2.2.2.2.2.2.2.2.2.2.2.1
/-- Naloga 23, korak 6: `φ = arccos(5/19)` v stopinjah.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga23-k6
besedilo: »$\varphi = 74{,}742\ldots^\circ \approx 74{,}7^\circ$.« -/
theorem naloga23_k6 : 74.742 < arccos (5 / 19) * 180 / π ∧ arccos (5 / 19) * 180 / π < 74.743 ∧
    |arccos (5 / 19) * 180 / π - 74.7| ≤ 0.05 := by
  have a := (sc_meja 15.257 0 2 0 0.263155 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).2.2
  have b := (sc_meja 15.258 0 2 0.263160 1 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).2.1
  obtain ⟨x, y⟩ := arccos_stopinj (5 / 19) 74.742 74.743 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [(cos_kompl _).1, show (90:ℝ) - 74.743 = 15.257 by norm_num]; exact a.trans (by norm_num))
    (by rw [(cos_kompl _).1, show (90:ℝ) - 74.742 = 15.258 by norm_num]; exact lt_trans (by norm_num) b)
  exact ⟨x, y, blizu (by linarith) (by linarith)⟩
/-- Naloga 23, odgovor: točka `T(2, 3√3/2)`, `y² = 27/4`; kot pri `T` po kosinusnem izreku z `|F₁F₂|² = 28`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga23-odgovor
besedilo: »Odgovor: $F_1(-\sqrt{7}, 0)$, $F_2(\sqrt{7}, 0)$, $|F_1T| \approx 5{,}32$, $|F_2T| \approx 2{,}68$, kot meri približno $74{,}7^\circ$.« -/
theorem naloga23_odgovor : let d₁ := √((2 - -√7) ^ 2 + (3 * √3 / 2 - 0) ^ 2)
    let d₂ := √((2 - √7) ^ 2 + (3 * √3 / 2 - 0) ^ 2)
    |d₁ - 5.32| ≤ 0.005 ∧ |d₂ - 2.68| ≤ 0.005 ∧
      |arccos ((d₁ ^ 2 + d₂ ^ 2 - (2 * √7) ^ 2) / (2 * d₁ * d₂)) * 180 / π - 74.7| ≤ 0.05 := by
  have h := naloga23.2.2; have k := naloga23_k4; rw [sub_neg_eq_add, sub_zero, h.1]; refine ⟨naloga23_k3.1.2.2, naloga23_k3.2.1.2.2, ?_⟩
  rw [k.1, k.2.1, mul_assoc, k.2.2, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2]; exact naloga23_k6.2.2
/-- Naloga 24: `0,5 l = 500 cm³`; iz `500 = π r²·11` je `r = √(500/(11π)) = 3,8037… ≈ 3,8 cm`;
`P = 2πr² + 2πr·11 = 1000/11 + √(22 000 π) = 90,90… + 262,89… = 353,80… ≈ 354 cm²`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga24
besedilo: »Odgovor: polmer meri približno $3{,}8\,\text{cm}$, površina je približno $354\,\text{cm}^2$.« -/
theorem naloga24 :
    let r : ℝ := Real.sqrt (500 / (11 * π))
    (0.5:ℝ) * 1000 = 500 ∧ π * r ^ 2 * 11 = 500 ∧ (3.8037:ℝ) ≤ r ∧ r < 3.8038 ∧ |r - 3.8| ≤ 0.05 ∧
      2 * π * r ^ 2 = 1000 / 11 ∧ (90.90:ℝ) ≤ 1000 / 11 ∧ (1000:ℝ) / 11 < 90.91 ∧
      2 * π * r * 11 = Real.sqrt (22000 * π) ∧ (262.89:ℝ) ≤ Real.sqrt (22000 * π) ∧
      Real.sqrt (22000 * π) < 262.90 ∧ (353.80:ℝ) ≤ 2 * π * r ^ 2 + 2 * π * r * 11 ∧
      2 * π * r ^ 2 + 2 * π * r * 11 < 353.81 ∧ |2 * π * r ^ 2 + 2 * π * r * 11 - 354| ≤ 0.5 := by
  intro r; have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have hp : 0 < π := Real.pi_pos
  have hr2 : r ^ 2 = 500 / (11 * π) := Real.sq_sqrt (by positivity); have hr0 : 0 ≤ r := Real.sqrt_nonneg _
  have e1 : π * r ^ 2 * 11 = 500 := by rw [hr2]; field_simp
  have e2 : 2 * π * r ^ 2 = 1000 / 11 := by rw [hr2]; field_simp; ring
  have e3 : 2 * π * r * 11 = Real.sqrt (22000 * π) := by
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
    have : (2 * π * r * 11) * (2 * π * r * 11) = 484 * π ^ 2 * r ^ 2 := by ring
    rw [this, hr2]; field_simp; ring
  have rb : (3.8037:ℝ) ≤ r ∧ r < 3.8038 := by
    have hA : 0 < 500 / (11 * π) := by positivity
    have l : (3.8037:ℝ) ^ 2 < 500 / (11 * π) := by rw [lt_div_iff₀ (by positivity)]; nlinarith
    have u : 500 / (11 * π) < (3.8038:ℝ) ^ 2 := by rw [div_lt_iff₀ (by positivity)]; nlinarith
    obtain ⟨x1, x2⟩ := koren2 _ 3.8037 3.8038 hA.le (by norm_num) l u; exact ⟨x1.le, x2⟩
  have sb : (262.897:ℝ) < Real.sqrt (22000 * π) ∧ Real.sqrt (22000 * π) < 262.898 :=
    koren2 _ 262.897 262.898 (by positivity) (by norm_num) (by nlinarith) (by nlinarith)
  have t1 : (353.80:ℝ) ≤ 2 * π * r ^ 2 + 2 * π * r * 11 := by rw [e2, e3]; linarith [sb.1]
  have t2 : 2 * π * r ^ 2 + 2 * π * r * 11 < 353.81 := by rw [e2, e3]; linarith [sb.2]
  refine ⟨by norm_num, e1, rb.1, rb.2, blizu (by linarith) (by linarith), e2, by norm_num, by norm_num,
    e3, by linarith [sb.1], by linarith [sb.2], t1, t2, blizu (by linarith) (by linarith)⟩
/-- Naloga 24, korak 1: `1 l = 1000 cm³`; polmer iz `500 = π r²·11`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga24-k1
besedilo: »$0{,}5\,\text{l} = 500\,\text{cm}^3$ (pretvarjanje enot). Iz $V = \pi r^2 v$ dobimo $r = \sqrt{\dfrac{500}{11\pi}} = 3{,}8037\ldots\,\text{cm} \approx 3{,}8\,\text{cm}$« -/
theorem naloga24_k1 : (0.5:ℝ) * 1000 = 500 ∧ (∀ r : ℝ, 0 < r → (500 = π * r ^ 2 * 11 ↔ r = √(500 / (11 * π)))) ∧
    (3.8037:ℝ) ≤ √(500 / (11 * π)) ∧ √(500 / (11 * π)) < 3.8038 ∧ |√(500 / (11 * π)) - 3.8| ≤ 0.05 := by
  have h := naloga24; refine ⟨h.1, fun r hr => ⟨fun e => ?_, fun e => by rw [e]; exact h.2.1.symm⟩, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩
  refine (pow_left_inj₀ hr.le (Real.sqrt_nonneg _) two_ne_zero).mp ?_
  exact mul_left_cancel₀ (show π * 11 ≠ 0 by positivity) (by linarith [h.2.1])
example := naloga24_k1.2.1 1 one_pos
/-- Naloga 24, korak 2: osnovni ploskvi, plašč in površina pri `r = √(500/(11π))`, `v = 11`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga24-k2
besedilo: »$P = 2\pi r^2 + 2\pi r v = 90{,}90\ldots + 262{,}89\ldots = 353{,}80\ldots\,\text{cm}^2 \approx 354\,\text{cm}^2$.« -/
theorem naloga24_k2 : let r := √(500 / (11 * π))
    ((90.90:ℝ) ≤ 2 * π * r ^ 2 ∧ 2 * π * r ^ 2 < 90.91) ∧ ((262.89:ℝ) ≤ 2 * π * r * 11 ∧ 2 * π * r * 11 < 262.90) ∧
      (353.80:ℝ) ≤ 2 * π * r ^ 2 + 2 * π * r * 11 ∧ 2 * π * r ^ 2 + 2 * π * r * 11 < 353.81 ∧
      |2 * π * r ^ 2 + 2 * π * r * 11 - 354| ≤ 0.5 := by
  obtain ⟨-, -, -, -, -, e1, a1, a2, e2, b1, b2, h⟩ := naloga24
  exact ⟨⟨by rw [e1]; exact a1, by rw [e1]; exact a2⟩, ⟨by rw [e2]; exact b1, by rw [e2]; exact b2⟩, h⟩

/-! ## Pola 2, naloge 25–32 -/
/-- Naloga 25 c), d) (le računi, ki ne potrebujejo `sin 58°`): `S` v arih je `S/100`, višina je `v_a = 2S/a` (ploščina `S = a·v_a/2`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga25
besedilo: »v_a = \dfrac{2S}{a}« -/
theorem naloga25 (S a v : ℝ) (ha : a ≠ 0) : (2234.606:ℝ) / 100 = 22.34606 ∧ (v = 2 * S / a ↔ S = a * v / 2) := by
  refine ⟨by norm_num, ?_⟩
  constructor <;> [(rintro rfl; field_simp); (intro h; rw [h]; field_simp)]
example := naloga25 2234.6 74.05 60.4 (by norm_num)
/-- Naloga 25 simbolno (z `cos 58°`, `sin 58°`): a) kosinusni izrek `a² = 62² + 85² − 2·62·85·cos 58°` za
`a = √(…)`, izraz pod korenom je pozitiven; b) `b = 62 < a` (ker je `cos 58° = sin 32° < 32° < 85/124`), zato je
`cos β = (a² + 85² − 62²)/(2·a·85) > 0` in kot `β ∈ (0, π)` je oster, torej `β = arcsin(sin β)`; sinusni izrek
`a/sin 58° = 62/sin β` ⇔ `sin β = 62·sin 58°/a`; c) `S = b·c·sin α/2 = 62·85·sin 58°/2 = 2635·sin 58°`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga25-simbolno
besedilo: »a^2 = 62^2 + 85^2 - 2 \cdot 62 \cdot 85 \cos 58^\circ« -/
theorem naloga25_simbolno :
    let α : ℝ := 58 * (π / 180)
    let a : ℝ := Real.sqrt (62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos α)
    0 < 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos α ∧ a ^ 2 = 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos α ∧ (62:ℝ) < a ∧
      (∀ β : ℝ, 0 < β → β < π → Real.cos β = (a ^ 2 + 85 ^ 2 - 62 ^ 2) / (2 * a * 85) →
        0 < Real.cos β ∧ β < π / 2 ∧ β = Real.arcsin (Real.sin β)) ∧
      (∀ β : ℝ, 0 < β → β < π → (a / Real.sin α = 62 / Real.sin β ↔ Real.sin β = 62 * Real.sin α / a)) ∧
      (62:ℝ) * 85 * Real.sin α / 2 = 2635 * Real.sin α := by
  intro α a; have hp := Real.pi_pos; have p2 := Real.pi_lt_d6; have hc : Real.cos α < 85 / 124 := by
    have : Real.cos α = Real.sin (32 * (π / 180)) := by
      rw [← Real.sin_pi_div_two_sub]; congr 1; ring
    rw [this]; have := Real.sin_lt (show 0 < 32 * (π / 180) by positivity); linarith
  have hc1 := Real.neg_one_le_cos α; have hpos : 0 < 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos α := by nlinarith
  have ha2 : a ^ 2 = 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * Real.cos α := Real.sq_sqrt hpos.le; have ha0 : 0 < a := Real.sqrt_pos.mpr hpos
  have hba : (62:ℝ) < a := by nlinarith
  have hsa : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi (show (0:ℝ) < 58 * (π / 180) by positivity)
    (show 58 * (π / 180) < π by linarith)
  refine ⟨hpos, ha2, hba, fun β h0 hπ hcos => ?_, fun β h0 hπ => ?_, by ring⟩
  · have hc0 : 0 < Real.cos β := by
      rw [hcos]; apply div_pos _ (by positivity); nlinarith
    have hlt : β < π / 2 := by
      by_contra h
      replace h := not_lt.mp h
      have := Real.cos_nonpos_of_pi_div_two_le_of_le h (by linarith); linarith
    exact ⟨hc0, hlt, (Real.arcsin_sin (by linarith) hlt.le).symm⟩
  · have hsb : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi h0 hπ; rw [div_eq_div_iff hsa.ne' hsb.ne', eq_div_iff ha0.ne']
    constructor <;> intro h <;> linarith
/-- Stranica `a = |BC|` iz naloge 25 (kosinusni izrek, `b = 62`, `c = 85`, `α = 58°`). -/
noncomputable def a₂₅ : ℝ := √(62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * cos (58 * (π / 180)))
/-- Kot `β` pri oglišču `B` iz naloge 25 (iz stranic `a`, `62`, `85`). -/
noncomputable def β₂₅ : ℝ := arccos ((a₂₅ ^ 2 + 85 ^ 2 - 62 ^ 2) / (2 * a₂₅ * 85))
/-- Pomožna trditev: `cos 58° = 0,52991926…`, `sin 58° = 0,84804809…`.
pomozno -/
theorem kot58 : (0.5299192 < cos (58 * (π / 180)) ∧ cos (58 * (π / 180)) < 0.5299193) ∧
    0.8480480 < sin (58 * (π / 180)) ∧ sin (58 * (π / 180)) < 0.8480481 := by
  have h := sc_meja 32 0.8480480 0.8480481 0.5299192 0.5299193 (by norm_num) (by norm_num) (by norm_num [tC, tE])
    (by norm_num [tC, tE]) (by norm_num [tS, tE]) (by norm_num [tS, tE])
  rw [show 58 * (π / 180) = π / 2 - 32 * π / 180 by ring, Real.cos_pi_div_two_sub, Real.sin_pi_div_two_sub]; exact ⟨h.2, h.1⟩
/-- Naloga 25 a), korak 1 (števila): `a² = 5483,65…`, `a = 74,0516… ≈ 74,1`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga25-k1
besedilo: »a) Kosinusni izrek: $a^2 = 62^2 + 85^2 - 2 \cdot 62 \cdot 85 \cos 58^\circ = 5483{,}65\ldots$, zato $a = |BC| = 74{,}0516\ldots\,\text{m} \approx 74{,}1\,\text{m}$« -/
theorem naloga25_k1 : a₂₅ ^ 2 = 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * cos (58 * (π / 180)) ∧
    ((5483.65:ℝ) ≤ a₂₅ ^ 2 ∧ a₂₅ ^ 2 < 5483.66) ∧ (74.0516:ℝ) < a₂₅ ∧ a₂₅ < 74.0517 ∧ |a₂₅ - 74.1| ≤ 0.05 := by
  have e : a₂₅ ^ 2 = 62 ^ 2 + 85 ^ 2 - 2 * 62 * 85 * cos (58 * (π / 180)) := naloga25_simbolno.2.1; obtain ⟨⟨c1, c2⟩, -⟩ := kot58
  obtain ⟨x, y⟩ := koren_meje a₂₅ _ 74.0516 74.0517 2 (Real.sqrt_nonneg _) (by norm_num) e (by linarith) (by linarith)
  exact ⟨e, ⟨by linarith, by linarith⟩, x, y, blizu (by linarith) (by linarith)⟩
/-- Naloga 25 b), korak 2: `β` leži nasproti krajše stranice in je oster, `sin β = 62 sin 58°/a = 0,71003…`, `β = 45,237…° ≈ 45,2°`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga25-k2
besedilo: »b) Kot $\beta$ leži nasproti stranice $b = 62\,\text{m}$, ki je krajša od $a$, zato je oster. Sinusni izrek: $\sin \beta = \dfrac{62 \sin 58^\circ}{a} = 0{,}71003\ldots$, torej $\beta = 45{,}237\ldots^\circ \approx 45{,}2^\circ$.« -/
theorem naloga25_k2 : 62 < a₂₅ ∧ (0 < β₂₅ ∧ β₂₅ < π / 2) ∧ sin β₂₅ = 62 * sin (58 * (π / 180)) / a₂₅ ∧
    ((0.71003:ℝ) ≤ sin β₂₅ ∧ sin β₂₅ < 0.71004) ∧ 45.237 < β₂₅ * 180 / π ∧ β₂₅ * 180 / π < 45.238 ∧ |β₂₅ * 180 / π - 45.2| ≤ 0.05 := by
  have hp := Real.pi_pos; obtain ⟨e, -, a1, a2, -⟩ := naloga25_k1; obtain ⟨⟨c1, c2⟩, s1, s2⟩ := kot58
  have sc := Real.sin_sq_add_cos_sq (58 * (π / 180))
  set c := cos (58 * (π / 180))
  set s := sin (58 * (π / 180))
  have a0 : 0 < a₂₅ := by linarith
  have ec : (a₂₅ ^ 2 + 85 ^ 2 - 62 ^ 2) / (2 * a₂₅ * 85) = (85 - 62 * c) / a₂₅ := by
    rw [e]; field_simp; ring
  have sq : 1 - ((85 - 62 * c) / a₂₅) ^ 2 = (62 * s / a₂₅) ^ 2 := by
    field_simp; linear_combination e - 3844 * sc
  have hs : sin β₂₅ = 62 * s / a₂₅ := by
    rw [β₂₅, Real.sin_arccos, ec, sq]; exact Real.sqrt_sq (by positivity)
  have hl : 0 < β₂₅ := by
    refine Real.arccos_pos.mpr ?_; rw [ec, div_lt_one a0]; linarith
  have hu : β₂₅ < π / 2 := by
    refine Real.arccos_lt_pi_div_two.mpr ?_; rw [ec]; exact div_pos (by linarith) a0
  have b1 : (0.7100305:ℝ) < sin β₂₅ := by rw [hs, lt_div_iff₀ a0]; linarith
  have b2 : sin β₂₅ < 0.710032 := by rw [hs, div_lt_iff₀ a0]; linarith
  have x := (sc_meja 45.237 0 1 0 0.710026 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).2.2
  have y := (sc_meja 45.238 0 1 0.710036 1 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).2.1
  have m : ∀ {u v : ℝ}, u ∈ Icc (-(π / 2)) (π / 2) → v ∈ Icc (-(π / 2)) (π / 2) → sin u < sin v → u < v :=
    fun hu hv h => (Real.strictMonoOn_sin.lt_iff_lt hu hv).mp h
  have hβ : β₂₅ ∈ Icc (-(π / 2)) (π / 2) := ⟨by linarith, hu.le⟩
  have k1 := m (u := 45.237 * π / 180) ⟨by linarith, by linarith⟩ hβ (by linarith)
  have k2 := m (v := 45.238 * π / 180) hβ ⟨by linarith, by linarith⟩ (by linarith)
  have q1 : 45.237 < β₂₅ * 180 / π := by rw [lt_div_iff₀ hp]; linarith
  have q2 : β₂₅ * 180 / π < 45.238 := by rw [div_lt_iff₀ hp]; linarith
  exact ⟨by linarith, ⟨hl, hu⟩, hs, ⟨by linarith, by linarith⟩, q1, q2, blizu (by linarith) (by linarith)⟩
/-- Naloga 25 c), korak 3 (števila): `S = 62·85·sin 58°/2 = 2234,606… m²`, v arih (`/100`) `≈ 22,35`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga25-k3
besedilo: »c) $S = \dfrac{b c \sin \alpha}{2} = \dfrac{62 \cdot 85 \cdot \sin 58^\circ}{2} = 2234{,}606\ldots\,\text{m}^2 \approx 22{,}35\,\text{a}$« -/
theorem naloga25_k3 : (2234.606:ℝ) ≤ 62 * 85 * sin (58 * (π / 180)) / 2 ∧ 62 * 85 * sin (58 * (π / 180)) / 2 < 2234.607 ∧
    |62 * 85 * sin (58 * (π / 180)) / 2 / 100 - 22.35| ≤ 0.005 := by
  obtain ⟨-, s1, s2⟩ := kot58; exact ⟨by linarith, by linarith, blizu (by linarith) (by linarith)⟩
/-- Naloga 25 d), korak 4: višina `v` na stranico `a` iz `S = a·v/2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga25-k4
besedilo: »d) Razdalja je višina na stranico $a$: $v_a = \dfrac{2S}{a} = \dfrac{4469{,}21\ldots}{74{,}0516\ldots} = 60{,}352\ldots\,\text{m} \approx 60{,}4\,\text{m}$.« -/
theorem naloga25_k4 : let S := 62 * 85 * sin (58 * (π / 180)) / 2
    (∀ v : ℝ, S = a₂₅ * v / 2 ↔ v = 2 * S / a₂₅) ∧ ((4469.21:ℝ) ≤ 2 * S ∧ 2 * S < 4469.22) ∧
      (60.352:ℝ) ≤ 2 * S / a₂₅ ∧ 2 * S / a₂₅ < 60.353 ∧ |2 * S / a₂₅ - 60.4| ≤ 0.05 := by
  intro S; obtain ⟨-, s1, s2⟩ := kot58; obtain ⟨-, -, a1, a2, -⟩ := naloga25_k1; have a0 : 0 < a₂₅ := by linarith
  have h1 : (4469.212:ℝ) < 2 * S := by show _ < 2 * (62 * 85 * sin (58 * (π / 180)) / 2); linarith
  have h2 : 2 * S < 4469.214 := by show 2 * (62 * 85 * sin (58 * (π / 180)) / 2) < _; linarith
  have q1 : (60.352:ℝ) ≤ 2 * S / a₂₅ := by rw [le_div_iff₀ a0]; linarith
  have q2 : 2 * S / a₂₅ < 60.353 := by rw [div_lt_iff₀ a0]; linarith
  exact ⟨fun v => by rw [eq_div_iff a0.ne']; constructor <;> intro h <;> linarith, ⟨by linarith, by linarith⟩, q1, q2,
    blizu (by linarith) (by linarith)⟩
/-- Naloga 25, odgovor.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga25-odgovor
besedilo: »Odgovor: $|BC| \approx 74{,}1\,\text{m}$, $\angle ABC \approx 45{,}2^\circ$, ploščina je približno $22{,}35\,\text{a}$, razdalja od $A$ do $BC$ je približno $60{,}4\,\text{m}$.« -/
theorem naloga25_odgovor : |a₂₅ - 74.1| ≤ 0.05 ∧ |β₂₅ * 180 / π - 45.2| ≤ 0.05 ∧
    |62 * 85 * sin (58 * (π / 180)) / 2 / 100 - 22.35| ≤ 0.005 ∧ |2 * (62 * 85 * sin (58 * (π / 180)) / 2) / a₂₅ - 60.4| ≤ 0.05 :=
  ⟨naloga25_k1.2.2.2.2, naloga25_k2.2.2.2.2.2.2, naloga25_k3.2.2, naloga25_k4.2.2.2.2⟩
/-- Konstanta ohlajanja iz naloge 26: `k = ln(68/38)/10`. -/
noncomputable def k₂₆ : ℝ := Real.log (68 / 38) / 10
/-- Naloga 26 a), b): `T(0) = 22 + 68e⁰ = 90`; `22 + 68e^(−10k) = 60` ⇔ `e^(−10k) = 38/68` ⇔ `k = ln(68/38)/10 = 0,058192… ≈ 0,0582`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-ab
besedilo: »a) $T(0) = 22 + 68 \cdot e^0 = 90\,^\circ\text{C}$ (eksponentna funkcija). 2. b) $22 + 68 e^{-10k} = 60$ da $e^{-10k} = \dfrac{38}{68}$, logaritmiramo: $-10k = \ln \dfrac{38}{68}$ (logaritemska enačba). 3. b) $k = \dfrac{1}{10} \ln \dfrac{68}{38} = 0{,}058192\ldots \approx 0{,}0582$.« -/
theorem naloga26_ab : (22:ℝ) + 68 * Real.exp 0 = 90 ∧ (∀ k : ℝ, 22 + 68 * Real.exp (-k * 10) = 60 ↔ Real.exp (-k * 10) = 38 / 68) ∧
      (∀ k : ℝ, Real.exp (-k * 10) = 38 / 68 ↔ k = k₂₆) ∧ (0.058192:ℝ) ≤ k₂₆ ∧ k₂₆ < 0.058193 ∧ |k₂₆ - 0.0582| ≤ 0.00005 := by
  have hl : Real.log (68 / 38) = -Real.log (1 - 15 / 34) := by
    rw [show (1:ℝ) - 15 / 34 = (68 / 38)⁻¹ by norm_num, Real.log_inv, neg_neg]
  obtain ⟨l1, l2⟩ := log_meje (15 / 34) 40 (by norm_num [abs_of_pos]) (-0.5819216) (-0.5819214)
    (by norm_num [Finset.sum_range_succ, abs_of_pos]) (by norm_num [Finset.sum_range_succ, abs_of_pos])
  have kb1 : (0.058192:ℝ) ≤ k₂₆ := by unfold k₂₆; rw [hl]; linarith
  have kb2 : k₂₆ < 0.058193 := by unfold k₂₆; rw [hl]; linarith
  refine ⟨by norm_num, fun k => by constructor <;> intro h <;> linarith, fun k => ?_, kb1, kb2,
    blizu (by linarith) (by linarith)⟩
  have hinv : Real.log (68 / 38) = -Real.log (38 / 68) := by rw [← Real.log_inv]; norm_num
  constructor
  · intro h; have := congrArg Real.log h; rw [Real.log_exp] at this; unfold k₂₆; rw [hinv]; linarith
  · intro h; rw [h, show -k₂₆ * 10 = Real.log (38 / 68) by unfold k₂₆; rw [hinv]; ring]; exact Real.exp_log (by norm_num)
/-- Naloga 26 c), d): `22 + 68e^(−kt) = 40` ⇔ `e^(−kt) = 18/68` ⇔ `t = ln(68/18)/k`;
`ln(68/18) = 1,32913…`, `t = 22,84… ≈ 22,8` minute; `T'(t) = −68k e^(−kt)`, `T'(0) = −68k = −3,957… ≈ −3,96`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-cd
besedilo: »c) $22 + 68 e^{-kt} = 40$ da $e^{-kt} = \dfrac{18}{68}$, torej $t = \dfrac{\ln \frac{68}{18}}{k} = \dfrac{1{,}32913\ldots}{0{,}058192\ldots} = 22{,}84\ldots \approx 22{,}8$ minute. 5. d) $T'(t) = -68k\, e^{-kt}$, zato $T'(0) = -68k = -3{,}957\ldots \approx -3{,}96\,^\circ\text{C/min}$ (odvod).« -/
theorem naloga26_cd : (∀ t : ℝ, 22 + 68 * Real.exp (-k₂₆ * t) = 40 ↔ t = Real.log (68 / 18) / k₂₆) ∧
      (1.32913:ℝ) ≤ Real.log (68 / 18) ∧ Real.log (68 / 18) < 1.32914 ∧
      (22.84:ℝ) ≤ Real.log (68 / 18) / k₂₆ ∧ Real.log (68 / 18) / k₂₆ < 22.85 ∧ |Real.log (68 / 18) / k₂₆ - 22.8| ≤ 0.05 ∧
      (∀ t, HasDerivAt (fun t => 22 + 68 * Real.exp (-k₂₆ * t)) (-68 * k₂₆ * Real.exp (-k₂₆ * t)) t) ∧
      -68 * k₂₆ * Real.exp (-k₂₆ * 0) = -68 * k₂₆ ∧ (-3.958:ℝ) < -68 * k₂₆ ∧ -68 * k₂₆ ≤ -3.957 ∧ |-68 * k₂₆ - (-3.96)| ≤ 0.005 := by
  obtain ⟨-, -, -, kb1, kb2, -⟩ := naloga26_ab; have hk : 0 < k₂₆ := by linarith
  have hL : Real.log (68 / 18) = 2 * Real.log 2 + Real.log (1 - 1 / 18) := by
    rw [show (68 / 18 : ℝ) = 2 ^ 2 * (1 - 1 / 18) by norm_num, Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]; norm_num
  obtain ⟨l1, l2⟩ := log_meje (1 / 18) 15 (by norm_num [abs_of_pos]) (-0.0571584139) (-0.0571584137)
    (by norm_num [Finset.sum_range_succ, abs_of_pos]) (by norm_num [Finset.sum_range_succ, abs_of_pos])
  have t1 := Real.log_two_gt_d9; have t2 := Real.log_two_lt_d9; have L1 : (1.32913:ℝ) ≤ Real.log (68 / 18) := by rw [hL]; linarith
  have L2 : Real.log (68 / 18) < 1.32914 := by rw [hL]; linarith
  have hinv : Real.log (68 / 18) = -Real.log (18 / 68) := by rw [← Real.log_inv]; norm_num
  refine ⟨fun t => ⟨fun h => ?_, fun h => ?_⟩, L1, L2, ?_, ?_, ?_, fun t => ?_, by simp, by linarith,
    by linarith, blizu (by linarith) (by linarith)⟩
  · have h2 : Real.exp (-k₂₆ * t) = 18 / 68 := by linarith
    have := congrArg Real.log h2; rw [Real.log_exp] at this; rw [eq_div_iff hk.ne', hinv]; linarith
  · rw [h, show -k₂₆ * (Real.log (68 / 18) / k₂₆) = Real.log (18 / 68) by
      rw [hinv]; field_simp, Real.exp_log (by norm_num)]
    norm_num
  · rw [le_div_iff₀ hk]; nlinarith
  · rw [div_lt_iff₀ hk]; nlinarith
  · have a1 : (22.84:ℝ) ≤ Real.log (68 / 18) / k₂₆ := by rw [le_div_iff₀ hk]; nlinarith
    have a2 : Real.log (68 / 18) / k₂₆ < 22.85 := by rw [div_lt_iff₀ hk]; nlinarith
    exact blizu (by linarith) (by linarith)
  · have := ((((hasDerivAt_id' t).const_mul (-k₂₆)).exp).const_mul 68).const_add 22; exact this.congr_deriv (by ring)
/-- Temperatura čaja iz naloge 26. -/
noncomputable def T₂₆ (t : ℝ) : ℝ := 22 + 68 * exp (-k₂₆ * t)
/-- Naloga 26 a), korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-k1
besedilo: »a) $T(0) = 22 + 68 \cdot e^0 = 90\,^\circ\text{C}$« -/
theorem naloga26_k1 : T₂₆ 0 = 22 + 68 * exp 0 ∧ 22 + 68 * exp 0 = 90 := by unfold T₂₆; rw [mul_zero]; exact ⟨rfl, naloga26_ab.1⟩
/-- Naloga 26 b), korak 2.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-k2
besedilo: »b) $22 + 68 e^{-10k} = 60$ da $e^{-10k} = \dfrac{38}{68}$, logaritmiramo: $-10k = \ln \dfrac{38}{68}$« -/
theorem naloga26_k2 (k : ℝ) : (22 + 68 * exp (-10 * k) = 60 ↔ exp (-10 * k) = 38 / 68) ∧
    (exp (-10 * k) = 38 / 68 ↔ -10 * k = log (38 / 68)) :=
  ⟨by constructor <;> intro h <;> linarith,
    ⟨fun h => by rw [← h, Real.log_exp], fun h => by rw [h, Real.exp_log (by norm_num)]⟩⟩
/-- Naloga 26 b), korak 3: `k = 1/10·ln(68/38)` reši enačbo koraka 2; `T(10) = 60`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-k3
besedilo: »b) $k = \dfrac{1}{10} \ln \dfrac{68}{38} = 0{,}058192\ldots \approx 0{,}0582$.« -/
theorem naloga26_k3 : (∀ k : ℝ, -10 * k = log (38 / 68) ↔ k = 1 / 10 * log (68 / 38)) ∧
    k₂₆ = 1 / 10 * log (68 / 38) ∧ T₂₆ 10 = 60 ∧ (0.058192:ℝ) ≤ k₂₆ ∧ k₂₆ < 0.058193 ∧ |k₂₆ - 0.0582| ≤ 0.00005 := by
  have h := naloga26_ab; have e : log (68 / 38) = -log (38 / 68) := by rw [← Real.log_inv]; norm_num
  exact ⟨fun k => by rw [e]; constructor <;> intro h <;> linarith, by unfold k₂₆; ring,
    (h.2.1 _).mpr ((h.2.2.1 _).mpr rfl), h.2.2.2⟩
/-- Naloga 26 c), korak 4.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-k4
besedilo: »c) $22 + 68 e^{-kt} = 40$ da $e^{-kt} = \dfrac{18}{68}$, torej $t = \dfrac{\ln \frac{68}{18}}{k} = \dfrac{1{,}32913\ldots}{0{,}058192\ldots} = 22{,}84\ldots \approx 22{,}8$ minute.« -/
theorem naloga26_k4 : (∀ t : ℝ, T₂₆ t = 40 ↔ exp (-k₂₆ * t) = 18 / 68) ∧
    (∀ t : ℝ, T₂₆ t = 40 ↔ t = log (68 / 18) / k₂₆) ∧ ((1.32913:ℝ) ≤ log (68 / 18) ∧
    log (68 / 18) < 1.32914) ∧ (22.84:ℝ) ≤ log (68 / 18) / k₂₆ ∧ log (68 / 18) / k₂₆ < 22.85 ∧ |log (68 / 18) / k₂₆ - 22.8| ≤ 0.05 :=
  have h := naloga26_cd
  ⟨fun t => by unfold T₂₆; constructor <;> intro h <;> linarith, h.1, ⟨h.2.1, h.2.2.1⟩, h.2.2.2.1, h.2.2.2.2.1,
    h.2.2.2.2.2.1⟩
/-- Naloga 26 d), korak 5.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-k5
besedilo: »d) $T'(t) = -68k\, e^{-kt}$, zato $T'(0) = -68k = -3{,}957\ldots \approx -3{,}96\,^\circ\text{C/min}$« -/
theorem naloga26_k5 : (∀ t, HasDerivAt T₂₆ (-68 * k₂₆ * exp (-k₂₆ * t)) t) ∧ HasDerivAt T₂₆ (-68 * k₂₆) 0 ∧
    (-3.958:ℝ) < -68 * k₂₆ ∧ -68 * k₂₆ ≤ -3.957 ∧ |-68 * k₂₆ - (-3.96)| ≤ 0.005 :=
  have h := naloga26_cd.2.2.2.2.2.2; ⟨h.1, (h.1 0).congr_deriv h.2.1, h.2.2⟩
/-- Naloga 26, odgovor: `t₄₀ = ln(68/18)/k` je edini čas s `T = 40`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga26-odgovor
besedilo: »Odgovor: začetna temperatura je $90\,^\circ\text{C}$; $k \approx 0{,}0582$; na $40\,^\circ\text{C}$ se čaj ohladi po približno $22{,}8$ minute; na začetku se ohlaja s hitrostjo približno $3{,}96\,^\circ\text{C}$ na minuto ($T'(0) \approx -3{,}96$).« -/
theorem naloga26_odgovor : T₂₆ 0 = 90 ∧ |k₂₆ - 0.0582| ≤ 0.00005 ∧
    (∀ t : ℝ, T₂₆ t = 40 ↔ t = log (68 / 18) / k₂₆) ∧ |log (68 / 18) / k₂₆ - 22.8| ≤ 0.05 ∧
    HasDerivAt T₂₆ (-68 * k₂₆) 0 ∧ -68 * k₂₆ < 0 ∧ |-68 * k₂₆ - (-3.96)| ≤ 0.005 :=
  ⟨naloga26_k1.1.trans naloga26_k1.2, naloga26_k3.2.2.2.2.2, naloga26_k4.2.1, naloga26_k4.2.2.2.2.2, naloga26_k5.2.1,
    by linarith [naloga26_k5.2.2.2.1], naloga26_k5.2.2.2.2⟩
/-- Pomožna trditev: `arctan 0,8` je med `38,659°` in `38,660°`.
pomozno -/
theorem fi₂₇ : 38.659 < arctan 0.8 * 180 / π ∧ arctan 0.8 * 180 / π < 38.660 := by
  obtain ⟨⟨a1, a2⟩, a3, a4⟩ := sc_meja 38.659 0.780876 0.780879 0.624682 0.624686 (by norm_num) (by norm_num)
    (by norm_num [tC, tE]) (by norm_num [tC, tE]) (by norm_num [tS, tE]) (by norm_num [tS, tE])
  obtain ⟨⟨b1, b2⟩, b3, b4⟩ := sc_meja 38.660 0.780865 0.780868 0.624696 0.624699 (by norm_num) (by norm_num)
    (by norm_num [tC, tE]) (by norm_num [tC, tE]) (by norm_num [tS, tE]) (by norm_num [tS, tE])
  exact arctan_stopinj 0.8 38.659 38.660 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
/-- Naloga 27: `0,08x² − 2 = 0` ⇔ `x² = 25` ⇔ `x = ±5`; širina `10 m`, globina `|y(0)| = 2 m`; med ničlama
je parabola pod osjo; `S = ∫₋₅⁵ (2 − 0,08x²) dx = [2x − 0,08x³/3]₋₅⁵ = 2(10 − 10/3) = 40/3 = 13,333… ≈ 13,33`;
`V = 250·S = 3333,3… ≈ 3333 m³`; `y' = 0,16x`, `y'(5) = 0,8` (`tan φ = 0,8`, `φ ≈ 38,7°`), `y'(−5) = −0,8`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga27
besedilo: »Odgovor: širina $10\,\text{m}$, globina $2\,\text{m}$; prerez meri približno $13{,}33\,\text{m}^2$; v kanalu je približno $3333\,\text{m}^3$ vode; brežina oklepa z vodoravnico kot približno $38{,}7^\circ$.« -/
theorem naloga27 : (∀ x : ℝ, 0.08 * x ^ 2 - 2 = 0 ↔ x = 5 ∨ x = -5) ∧ (5:ℝ) - (-5) = 10 ∧ |0.08 * (0:ℝ) ^ 2 - 2| = 2 ∧
      (∀ x : ℝ, -2 ≤ 0.08 * x ^ 2 - 2) ∧ (∀ x ∈ Ioo (-5:ℝ) 5, 0.08 * x ^ 2 - 2 < 0) ∧
      ∫ x in (-5:ℝ)..5, (2 - 0.08 * x ^ 2) = 2 * (10 - 10 / 3) ∧ (2 * (10 - 10 / 3) : ℝ) = 40 / 3 ∧
      |(40 / 3 : ℝ) - 13.33| ≤ 0.005 ∧ (40 / 3 : ℝ) * 250 = 10000 / 3 ∧ |(10000 / 3 : ℝ) - 3333| ≤ 0.5 ∧
      (∀ x, HasDerivAt (fun x : ℝ => 0.08 * x ^ 2 - 2) (0.16 * x) x) ∧ (0.16:ℝ) * 5 = 0.8 ∧ (0.16:ℝ) * (-5) = -0.8 ∧
      |arctan 0.8 * 180 / π - 38.7| ≤ 0.05 := by
  have hF : ∀ x, HasDerivAt (fun x : ℝ => 2 * x - 0.08 * x ^ 3 / 3) (2 - 0.08 * x ^ 2) x := by
    intro x; exact (((hasDerivAt_id' x).const_mul 2).sub (((hasDerivAt_pow 3 x).const_mul 0.08).div_const 3))
      |>.congr_deriv (by norm_num; ring)
  refine ⟨fun x => ⟨fun h => ?_, ?_⟩, by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg x],
    fun x hx => by nlinarith [hx.1, hx.2], ?_, by norm_num, blizu (by norm_num) (by norm_num),
    by norm_num, blizu (by norm_num) (by norm_num), fun x => ?_, by norm_num, by norm_num,
    blizu (by linarith [fi₂₇.1]) (by linarith [fi₂₇.2])⟩
  · have : (x - 5) * (x + 5) = 0 := by linear_combination h / 0.08
    rcases mul_eq_zero.mp this with h1 | h1
    exacts [.inl (by linarith), .inr (by linarith)]
  · rintro (rfl | rfl) <;> norm_num
  · rw [newton_leibniz _ _ (-5) 5 hF (by fun_prop)]; norm_num
  · exact (((hasDerivAt_pow 2 x).const_mul 0.08).sub_const 2).congr_deriv (by norm_num; ring)
/-- Naloga 27 a), korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga27-k1
besedilo: »a) $0{,}08x^2 - 2 = 0$ da $x^2 = 25$ in $x = \pm 5$. Širina je $10\,\text{m}$, največja globina pa $|y(0)| = 2\,\text{m}$« -/
theorem naloga27_k1 : (∀ x : ℝ, 0.08 * x ^ 2 - 2 = 0 ↔ x ^ 2 = 25) ∧ (∀ x : ℝ, x ^ 2 = 25 ↔ x = 5 ∨ x = -5) ∧
    (5:ℝ) - (-5) = 10 ∧ |0.08 * (0:ℝ) ^ 2 - 2| = 2 ∧ ∀ x : ℝ, -2 ≤ 0.08 * x ^ 2 - 2 := by
  have e : ∀ x : ℝ, 0.08 * x ^ 2 - 2 = 0 ↔ x ^ 2 = 25 := fun x => by constructor <;> intro h <;> linarith
  exact ⟨e, fun x => (e x).symm.trans (naloga27.1 x), naloga27.2.1, naloga27.2.2.1, naloga27.2.2.2.1⟩
/-- Naloga 27 b), korak 2: na `(−5, 5)` je parabola pod osjo, ploščina je integral nasprotne funkcije.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga27-k2
besedilo: »b) Parabola leži med ničlama pod osjo $x$, zato $S = \int_{-5}^{5} \left(2 - 0{,}08x^2\right) dx$« -/
theorem naloga27_k2 : Ioo (-5:ℝ) 5 ⊆ {x | 0.08 * x ^ 2 - 2 < 0} ∧
    ∫ x in (-5:ℝ)..5, |0.08 * x ^ 2 - 2| = ∫ x in (-5:ℝ)..5, (2 - 0.08 * x ^ 2) := by
  refine ⟨naloga27.2.2.2.2.1, intervalIntegral.integral_congr fun x hx => ?_⟩
  rw [uIcc_of_le (by norm_num)] at hx; exact (abs_of_nonpos (by nlinarith [hx.1, hx.2])).trans (by ring)
/-- Naloga 27 b), korak 3: primitivna funkcija `2x − 0,08x³/3` in vrednost integrala.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga27-k3
besedilo: »b) $S = \left[2x - \dfrac{0{,}08x^3}{3}\right]_{-5}^{5} = 2\left(10 - \dfrac{10}{3}\right) = \dfrac{40}{3} = 13{,}333\ldots\,\text{m}^2 \approx 13{,}33\,\text{m}^2$.« -/
theorem naloga27_k3 : (∀ x, HasDerivAt (fun x : ℝ => 2 * x - 0.08 * x ^ 3 / 3) (2 - 0.08 * x ^ 2) x) ∧
    ∫ x in (-5:ℝ)..5, (2 - 0.08 * x ^ 2) = (2 * 5 - 0.08 * 5 ^ 3 / 3) - (2 * (-5) - 0.08 * (-5) ^ 3 / 3) ∧
    ((2 * 5 - 0.08 * 5 ^ 3 / 3) - (2 * (-5) - 0.08 * (-5) ^ 3 / 3) : ℝ) = 2 * (10 - 10 / 3) ∧
    (2 * (10 - 10 / 3) : ℝ) = 40 / 3 ∧ (13.333:ℝ) ≤ 40 / 3 ∧ (40:ℝ) / 3 < 13.334 ∧ |(40 / 3 : ℝ) - 13.33| ≤ 0.005 := by
  refine ⟨fun x => ?_, by rw [naloga27.2.2.2.2.2.1]; norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    naloga27.2.2.2.2.2.2.2.1⟩
  exact (((hasDerivAt_id' x).const_mul 2).sub (((hasDerivAt_pow 3 x).const_mul 0.08).div_const 3))
    |>.congr_deriv (by norm_num; ring)
/-- Naloga 27 c), korak 4: prostornina prizme z osnovno ploskvijo `40/3` in višino `250`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga27-k4
besedilo: »c) Kanal je pokončna prizma s prerezom kot osnovno ploskvijo: $V = S \cdot 250 = 3333{,}3\ldots\,\text{m}^3 \approx 3333\,\text{m}^3$« -/
theorem naloga27_k4 : (∫ x in (-5:ℝ)..5, (2 - 0.08 * x ^ 2)) * 250 = 10000 / 3 ∧ (3333.3:ℝ) ≤ 10000 / 3 ∧
    (10000:ℝ) / 3 < 3333.4 ∧ |(10000 / 3 : ℝ) - 3333| ≤ 0.5 :=
  ⟨by rw [naloga27.2.2.2.2.2.1]; norm_num, by norm_num, by norm_num, naloga27.2.2.2.2.2.2.2.2.2.1⟩
/-- Naloga 27 d), korak 5: odvod na robovih in naklonski kot `φ = arctan 0,8`; na levem robu je smerni
koeficient `−0,8`, kot pa po velikosti enak.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga27-k5
besedilo: »d) Na robu $x = 5$: $y' = 0{,}16x$ in $y'(5) = 0{,}8$. Naklonski kot tangente: $\tan \varphi = 0{,}8$, $\varphi = 38{,}659\ldots^\circ \approx 38{,}7^\circ$ (odvod + naklonski kot premice). Zaradi simetrije je kot na levem robu enak.« -/
theorem naloga27_k5 : (∀ x, HasDerivAt (fun x : ℝ => 0.08 * x ^ 2 - 2) (0.16 * x) x) ∧ (0.16:ℝ) * 5 = 0.8 ∧
    tan (arctan 0.8) = 0.8 ∧ 38.659 < arctan 0.8 * 180 / π ∧ arctan 0.8 * 180 / π < 38.660 ∧
    |arctan 0.8 * 180 / π - 38.7| ≤ 0.05 ∧ |arctan (0.16 * (-5))| = arctan 0.8 := by
  refine ⟨naloga27.2.2.2.2.2.2.2.2.2.2.1, by norm_num, Real.tan_arctan _, fi₂₇.1, fi₂₇.2, naloga27.2.2.2.2.2.2.2.2.2.2.2.2.2, ?_⟩
  rw [show (0.16:ℝ) * (-5) = -0.8 by norm_num, Real.arctan_neg, abs_neg,
    abs_of_pos (Real.arctan_pos.mpr (by norm_num))]
/-- Naloga 28: `C(20, 4) = 4845`, `C(14, 4) = 1001`, `C(14, 3) = 364`, `6·364 = 2184`;
`P(A) = 1001/4845 = 0,20660… ≈ 0,2066`, `P(B) = 2184/4845 = 0,45077… ≈ 0,4508`,
`P(C) = 1 − (1001 + 2184)/4845 = 1660/4845 = 0,34262… ≈ 0,3426` (kar je tudi `C(6,2)C(14,2) + C(6,3)C(14,1) + C(6,4)` ugodnih izbir).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga28
besedilo: »Odgovor: a) $0{,}2066$; b) $0{,}4508$; c) $0{,}3426$.« -/
theorem naloga28 : Nat.choose 20 4 = 4845 ∧ Nat.choose 14 4 = 1001 ∧ Nat.choose 14 3 = 364 ∧ 6 * 364 = 2184 ∧
      (0.20660:ℝ) ≤ 1001 / 4845 ∧ (1001:ℝ) / 4845 < 0.20661 ∧ |(1001:ℝ) / 4845 - 0.2066| ≤ 0.00005 ∧
      (0.45077:ℝ) ≤ 2184 / 4845 ∧ (2184:ℝ) / 4845 < 0.45078 ∧ |(2184:ℝ) / 4845 - 0.4508| ≤ 0.00005 ∧
      1 - ((1001:ℝ) + 2184) / 4845 = 1660 / 4845 ∧ (0.34262:ℝ) ≤ 1660 / 4845 ∧ (1660:ℝ) / 4845 < 0.34263 ∧
      |(1660:ℝ) / 4845 - 0.3426| ≤ 0.00005 ∧
      Nat.choose 6 2 * Nat.choose 14 2 + Nat.choose 6 3 * Nat.choose 14 1 + Nat.choose 6 4 = 1660 := by
  refine ⟨by decide, by decide, by decide, by norm_num, by norm_num, by norm_num,
    blizu (by norm_num) (by norm_num), by norm_num, by norm_num, blizu (by norm_num) (by norm_num),
    by norm_num, by norm_num, by norm_num, blizu (by norm_num) (by norm_num), by decide⟩
/-- Naloga 28 a), korak 1: vse izbire `4` od `20` semen in izbire, ki so v celoti med `14` rdečimi (semena `0, …, 13`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga28-k1
besedilo: »a) Vseh izbir $4$ semen od $20$ je $\binom{20}{4} = 4845$, ugodnih $\binom{14}{4} = 1001$« -/
theorem naloga28_k1 : (Finset.powersetCard 4 (Finset.range 20)).card = Nat.choose 20 4 ∧ Nat.choose 20 4 = 4845 ∧
    ((Finset.powersetCard 4 (Finset.range 20)).filter (· ⊆ Finset.range 14)).card = Nat.choose 14 4 ∧ Nat.choose 14 4 = 1001 := by
  refine ⟨by simp, by decide, ?_, by decide⟩; rw [show (Finset.powersetCard 4 (Finset.range 20)).filter (· ⊆ Finset.range 14) =
    Finset.powersetCard 4 (Finset.range 14) from ?_]
  · simp
  · ext s; simp only [Finset.mem_filter, Finset.mem_powersetCard]
    exact ⟨fun h => ⟨h.2, h.1.2⟩, fun h => ⟨⟨h.1.trans (Finset.range_mono (by norm_num)), h.2⟩, h.1⟩⟩
/-- Naloga 28 a), korak 2.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga28-k2
besedilo: »a) $P(A) = \dfrac{1001}{4845} = 0{,}20660\ldots \approx 0{,}2066$.« -/
theorem naloga28_k2 : (0.20660:ℝ) ≤ 1001 / 4845 ∧ (1001:ℝ) / 4845 < 0.20661 ∧ |(1001:ℝ) / 4845 - 0.2066| ≤ 0.00005 :=
  ⟨naloga28.2.2.2.2.1, naloga28.2.2.2.2.2.1, naloga28.2.2.2.2.2.2.1⟩
/-- Naloga 28 b), korak 3: pari (rumeno seme iz `14, …, 19`, trojica rdečih) in verjetnost.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga28-k3
besedilo: »b) Rumeno seme izberemo na $6$ načinov, tri rdeča na $\binom{14}{3} = 364$ načinov: $P(B) = \dfrac{6 \cdot 364}{4845} = \dfrac{2184}{4845} = 0{,}45077\ldots \approx 0{,}4508$.« -/
theorem naloga28_k3 : (Finset.Ico 14 20).card = 6 ∧ Nat.choose 14 3 = 364 ∧
    (Finset.Ico 14 20 ×ˢ Finset.powersetCard 3 (Finset.range 14)).card = 6 * 364 ∧ 6 * 364 = 2184 ∧
    (0.45077:ℝ) ≤ 2184 / 4845 ∧ (2184:ℝ) / 4845 < 0.45078 ∧ |(2184:ℝ) / 4845 - 0.4508| ≤ 0.00005 :=
  ⟨rfl, by decide, by rw [Finset.card_product, Finset.card_powersetCard, Finset.card_range]; rfl, rfl,
    naloga28.2.2.2.2.2.2.2.1, naloga28.2.2.2.2.2.2.2.2.1, naloga28.2.2.2.2.2.2.2.2.2.1⟩
/-- Naloga 28 c), korak 5.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga28-k5
besedilo: »c) $P(C) = 1 - \dfrac{1001 + 2184}{4845} = \dfrac{1660}{4845} = 0{,}34262\ldots \approx 0{,}3426$.« -/
theorem naloga28_k5 : 1 - ((1001:ℝ) + 2184) / 4845 = 1660 / 4845 ∧ (0.34262:ℝ) ≤ 1660 / 4845 ∧
    (1660:ℝ) / 4845 < 0.34263 ∧ |(1660:ℝ) / 4845 - 0.3426| ≤ 0.00005 := by
  refine ⟨by norm_num, by norm_num, by norm_num, blizu (by norm_num) (by norm_num)⟩
/-- Prostornina stožca s stranico `20 cm` v odvisnosti od višine `h`. -/
noncomputable def V₂₉ (h : ℝ) : ℝ := π / 3 * (400 * h - h ^ 3)
/-- Naloga 29 a), b): iz `h² + r² = 400` je `r² = 400 − h²` in `V = πr²h/3 = π/3·(400h − h³)`;
`V'(h) = π/3·(400 − 3h²)`, za `h > 0` je `V' = 0` natanko pri `h = 20/√3 = 11,547… ≈ 11,55`; pred tem
`V' > 0`, za tem `V' < 0`; pri `h₀ = 20/√3` je prostornina največja (`V(h) ≤ V(h₀)` za vsak `h ≥ 0`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-ab
besedilo: »a) V osnem preseku višina $h$, polmer $r$ in stranica $s$ tvorijo pravokotni trikotnik s hipotenuzo $s$. Pitagorov izrek: $r^2 = 400 - h^2$ (Pitagorov izrek + stožec). 2. a) $V(h) = \dfrac{\pi r^2 h}{3} = \dfrac{\pi}{3}\left(400h - h^3\right)$ za $0 < h < 20$. 3. b) $V'(h) = \dfrac{\pi}{3}\left(400 - 3h^2\right) = 0$ da $h^2 = \dfrac{400}{3}$ in $h = \dfrac{20}{\sqrt{3}} = 11{,}547\ldots \approx 11{,}55\,\text{cm}$ (odvod, ekstremalni problem). 4. b) Za $h < \frac{20}{\sqrt{3}}$ je $V'(h) > 0$, za $h > \frac{20}{\sqrt{3}}$ je $V'(h) < 0$, funkcija torej najprej narašča, nato pada, zato je to maksimum.« -/
theorem naloga29_ab : (∀ h : ℝ, (0 < h ∧ 0 < 400 - h ^ 2) ↔ (0 < h ∧ h < 20)) ∧
    (∀ h r : ℝ, h ^ 2 + r ^ 2 = 400 → r ^ 2 = 400 - h ^ 2 ∧ π * r ^ 2 * h / 3 = V₂₉ h) ∧
      (∀ h, HasDerivAt V₂₉ (π / 3 * (400 - 3 * h ^ 2)) h) ∧ (∀ h : ℝ, 0 < h → (π / 3 * (400 - 3 * h ^ 2) = 0 ↔ h = 20 / Real.sqrt 3)) ∧
      (∀ h : ℝ, 0 ≤ h → h < 20 / Real.sqrt 3 → 0 < π / 3 * (400 - 3 * h ^ 2)) ∧
      (∀ h : ℝ, 20 / Real.sqrt 3 < h → π / 3 * (400 - 3 * h ^ 2) < 0) ∧ (∀ h : ℝ, 0 ≤ h → V₂₉ h ≤ V₂₉ (20 / Real.sqrt 3)) ∧
      (11.547:ℝ) ≤ 20 / Real.sqrt 3 ∧ 20 / Real.sqrt 3 < 11.548 ∧ |20 / Real.sqrt 3 - 11.55| ≤ 0.005 := by
  have hp : 0 < π := Real.pi_pos; have s3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num); have s0 : 0 < Real.sqrt 3 := by positivity
  set h₀ := 20 / Real.sqrt 3 with hh₀
  have h0sq : h₀ ^ 2 = 400 / 3 := by rw [hh₀, div_pow, s3]; norm_num
  have h0pos : 0 < h₀ := by positivity
  obtain ⟨b1, b2⟩ := koren2 3 1.7320508 1.7320509 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hb1 : (11.547:ℝ) ≤ h₀ := by rw [hh₀, le_div_iff₀ s0]; nlinarith
  have hb2 : h₀ < 11.548 := by rw [hh₀, div_lt_iff₀ s0]; nlinarith
  have hv : ∀ h r : ℝ, h ^ 2 + r ^ 2 = 400 → r ^ 2 = 400 - h ^ 2 ∧ π * r ^ 2 * h / 3 = V₂₉ h := by
    intro h r hr; have e : r ^ 2 = 400 - h ^ 2 := by linarith
    refine ⟨e, ?_⟩; unfold V₂₉; rw [e]; ring
  have hdom : ∀ h : ℝ, (0 < h ∧ 0 < 400 - h ^ 2) ↔ (0 < h ∧ h < 20) := fun h =>
    ⟨fun ⟨a, b⟩ => ⟨a, by nlinarith⟩, fun ⟨a, b⟩ => ⟨a, by nlinarith⟩⟩
  refine ⟨hdom, hv, fun h => ?_, fun h hh => ⟨fun e => ?_, fun e => ?_⟩, fun h hh hl => ?_, fun h hl => ?_,
    fun h hh => ?_, hb1, hb2, blizu (by linarith) (by linarith)⟩
  · unfold V₂₉; exact ((((hasDerivAt_id' h).const_mul 400).sub (hasDerivAt_pow 3 h)).const_mul (π / 3)).congr_deriv
      (by norm_num)
  · have : 400 - 3 * h ^ 2 = 0 := by
      rcases mul_eq_zero.mp e with e1 | e1 <;> [exact absurd e1 (by positivity); exact e1]
    have : h ^ 2 = h₀ ^ 2 := by rw [h0sq]; linarith
    exact (pow_left_inj₀ hh.le h0pos.le (by norm_num)).mp this
  · rw [e, h0sq]; ring
  · have : h ^ 2 < h₀ ^ 2 := pow_lt_pow_left₀ hl hh (by norm_num); rw [h0sq] at this; exact mul_pos (by positivity) (by linarith)
  · have : h₀ ^ 2 < h ^ 2 := pow_lt_pow_left₀ hl h0pos.le (by norm_num); rw [h0sq] at this
    exact mul_neg_of_pos_of_neg (by positivity) (by linarith)
  · unfold V₂₉; have e : 400 * h₀ - h₀ ^ 3 - (400 * h - h ^ 3) = (h - h₀) ^ 2 * (h + 2 * h₀) := by
      have : h₀ ^ 3 = h₀ * h₀ ^ 2 := by ring
      rw [this, h0sq]; nlinarith [h0sq]
    have : 0 ≤ (h - h₀) ^ 2 * (h + 2 * h₀) := mul_nonneg (sq_nonneg _) (by linarith)
    have : 400 * h - h ^ 3 ≤ 400 * h₀ - h₀ ^ 3 := by linarith
    exact mul_le_mul_of_nonneg_left this (by positivity)
/-- Naloga 29 a), korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-k1
besedilo: »a) V osnem preseku višina $h$, polmer $r$ in stranica $s$ tvorijo pravokotni trikotnik s hipotenuzo $s$. Pitagorov izrek: $r^2 = 400 - h^2$« -/
theorem naloga29_k1 (h r : ℝ) : h ^ 2 + r ^ 2 = 20 ^ 2 ↔ r ^ 2 = 400 - h ^ 2 := by constructor <;> intro h <;> linarith
/-- Naloga 29 a), korak 2: prostornina stožca z višino `h`, polmerom `r` in stranico `20`; naloga ima smisel
(`r > 0` obstaja) natanko za `0 < h < 20`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-k2
besedilo: »a) $V(h) = \dfrac{\pi r^2 h}{3} = \dfrac{\pi}{3}\left(400h - h^3\right)$ za $0 < h < 20$.« -/
theorem naloga29_k2 : (∀ h r : ℝ, h ^ 2 + r ^ 2 = 20 ^ 2 → π * r ^ 2 * h / 3 = π / 3 * (400 * h - h ^ 3)) ∧
    {h : ℝ | 0 < h ∧ ∃ r > 0, h ^ 2 + r ^ 2 = 20 ^ 2} = Ioo 0 20 := by
  refine ⟨fun h r e => (naloga29_ab.2.1 h r (by linarith)).2, Set.ext fun h => ⟨?_, fun k => ⟨k.1, ?_⟩⟩⟩
  · rintro ⟨h0, r, hr, e⟩; exact ⟨h0, by nlinarith [mul_pos hr hr]⟩
  · have : 0 < 400 - h ^ 2 := by nlinarith [k.1, k.2]
    exact ⟨√(400 - h ^ 2), Real.sqrt_pos.mpr this, by rw [Real.sq_sqrt this.le]; ring⟩
example := naloga29_k2.1 16 12 (by norm_num)
/-- Naloga 29 b), korak 3 (`h > 0`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-k3
besedilo: »b) $V'(h) = \dfrac{\pi}{3}\left(400 - 3h^2\right) = 0$ da $h^2 = \dfrac{400}{3}$ in $h = \dfrac{20}{\sqrt{3}} = 11{,}547\ldots \approx 11{,}55\,\text{cm}$« -/
theorem naloga29_k3 : (∀ h, HasDerivAt V₂₉ (π / 3 * (400 - 3 * h ^ 2)) h) ∧ (∀ h : ℝ, π / 3 * (400 - 3 * h ^ 2) = 0 ↔ h ^ 2 = 400 / 3) ∧
    {h : ℝ | 0 < h ∧ h ^ 2 = 400 / 3} = {20 / √3} ∧ (11.547:ℝ) ≤ 20 / √3 ∧ 20 / √3 < 11.548 ∧ |20 / √3 - 11.55| ≤ 0.005 := by
  have k := naloga29_ab; have e : ∀ h : ℝ, π / 3 * (400 - 3 * h ^ 2) = 0 ↔ h ^ 2 = 400 / 3 := fun h => by
    rw [mul_eq_zero, or_iff_right (by positivity)]; constructor <;> intro h <;> linarith
  refine ⟨k.2.2.1, e, Set.ext fun h => ⟨fun a => (k.2.2.2.1 h a.1).mp ((e h).mpr a.2), fun a => ?_⟩, k.2.2.2.2.2.2.2⟩
  have h0 : 0 < h := by rw [show h = 20 / √3 from a]; positivity
  exact ⟨h0, (e h).mp ((k.2.2.2.1 h h0).mpr a)⟩
/-- Naloga 29 b), korak 4 (na `0 < h < 20`): predznak odvoda, naraščanje, padanje in maksimum.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-k4
besedilo: »b) Za $h < \frac{20}{\sqrt{3}}$ je $V'(h) > 0$, za $h > \frac{20}{\sqrt{3}}$ je $V'(h) < 0$, funkcija torej najprej narašča, nato pada, zato je to maksimum.« -/
theorem naloga29_k4 : Ioo 0 (20 / √3) ⊆ {h : ℝ | 0 < π / 3 * (400 - 3 * h ^ 2)} ∧
    Ioi (20 / √3) ⊆ {h : ℝ | π / 3 * (400 - 3 * h ^ 2) < 0} ∧ StrictMonoOn V₂₉ (Icc 0 (20 / √3)) ∧
    StrictAntiOn V₂₉ (Ici (20 / √3)) ∧ IsMaxOn V₂₉ (Ioo 0 20) (20 / √3) := by
  have k := naloga29_ab
  refine ⟨fun h a => k.2.2.2.2.1 h a.1.le a.2, fun h a => k.2.2.2.2.2.1 h a, ?_, ?_, fun h a => k.2.2.2.2.2.2.1 h a.1.le⟩
  · refine strictMonoOn_of_deriv_pos (convex_Icc _ _) (fun h _ => (k.2.2.1 h).continuousAt.continuousWithinAt) fun h a => ?_
    rw [interior_Icc] at a; rw [(k.2.2.1 h).deriv]; exact k.2.2.2.2.1 h a.1.le a.2
  · refine strictAntiOn_of_deriv_neg (convex_Ici _) (fun h _ => (k.2.2.1 h).continuousAt.continuousWithinAt) fun h a => ?_
    rw [interior_Ici] at a; rw [(k.2.2.1 h).deriv]; exact k.2.2.2.2.2.1 h a
/-- Naloga 29 c): `r² = 400 − 400/3 = 800/3`, `r = 16,329…`; `V = π/3·800/3·20/√3 = 3224,53… ≈ 3225 cm³`; `tan(φ/2) = r/h = √2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-c
besedilo: »c) $r^2 = 400 - \dfrac{400}{3} = \dfrac{800}{3}$, $r = 16{,}329\ldots\,\text{cm}$, $V = \dfrac{\pi}{3} \cdot \dfrac{800}{3} \cdot \dfrac{20}{\sqrt{3}} = 3224{,}53\ldots\,\text{cm}^3 \approx 3225\,\text{cm}^3$.« -/
theorem naloga29_c : (400:ℝ) - 400 / 3 = 800 / 3 ∧ (16.329:ℝ) ≤ Real.sqrt (800 / 3) ∧ Real.sqrt (800 / 3) < 16.330 ∧
      V₂₉ (20 / Real.sqrt 3) = π / 3 * (800 / 3) * (20 / Real.sqrt 3) ∧ (3224.53:ℝ) ≤ π / 3 * (800 / 3) * (20 / Real.sqrt 3) ∧
      π / 3 * (800 / 3) * (20 / Real.sqrt 3) < 3224.54 ∧ |π / 3 * (800 / 3) * (20 / Real.sqrt 3) - 3225| ≤ 0.5 ∧
      Real.sqrt (800 / 3) / (20 / Real.sqrt 3) = Real.sqrt 2 := by
  have s3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num); have s0 : 0 < Real.sqrt 3 := by positivity
  obtain ⟨b1, b2⟩ := koren2 3 1.7320508 1.7320509 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨r1, r2⟩ := koren2 (800 / 3) 16.329 16.330 (by norm_num) (by norm_num) (by norm_num) (by norm_num); have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6; have hV : V₂₉ (20 / Real.sqrt 3) = π / 3 * (800 / 3) * (20 / Real.sqrt 3) := by
    unfold V₂₉; have : (20 / Real.sqrt 3) ^ 2 = 400 / 3 := by rw [div_pow, s3]; norm_num
    rw [show (20 / Real.sqrt 3) ^ 3 = (20 / Real.sqrt 3) * (20 / Real.sqrt 3) ^ 2 by ring, this]; ring
  have e : π / 3 * (800 / 3) * (20 / Real.sqrt 3) = 16000 * π / 9 / Real.sqrt 3 := by
    field_simp; ring
  have v1 : (3224.53:ℝ) ≤ 16000 * π / 9 / Real.sqrt 3 := by rw [le_div_iff₀ s0]; nlinarith
  have v2 : 16000 * π / 9 / Real.sqrt 3 < 3224.54 := by rw [div_lt_iff₀ s0]; nlinarith
  refine ⟨by norm_num, r1.le, r2, hV, by rw [e]; exact v1, by rw [e]; exact v2,
    blizu (by rw [e]; linarith) (by rw [e]; linarith), ?_⟩
  rw [div_div_eq_mul_div, ← Real.sqrt_mul (by norm_num), show (800 / 3 : ℝ) * 3 = 2 * 20 ^ 2 by norm_num,
    Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  field_simp
/-- Naloga 29 c), korak 6: `tan(φ/2) = r/h` pri `r = √(800/3)`, `h = 20/√3`; kot ob vrhu `φ = 2·arctan √2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-k6
besedilo: »c) Polovica kota ob vrhu: $\tan \dfrac{\varphi}{2} = \dfrac{r}{h} = \sqrt{2}$, $\dfrac{\varphi}{2} = 54{,}735\ldots^\circ$, torej $\varphi = 109{,}47\ldots^\circ \approx 109{,}5^\circ$« -/
theorem naloga29_k6 : √(800 / 3) / (20 / √3) = √2 ∧ tan (arctan (√2)) = √2 ∧ (54.735 < arctan (√2) * 180 / π ∧
    arctan (√2) * 180 / π < 54.736) ∧ 109.47 < 2 * arctan (√2) * 180 / π ∧
    2 * arctan (√2) * 180 / π < 109.48 ∧ |2 * arctan (√2) * 180 / π - 109.5| ≤ 0.05 := by
  obtain ⟨w1, w2⟩ := koren2 2 1.4142135 1.4142136 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨⟨a1, a2⟩, a3, a4⟩ := sc_meja 54.735 0.577358 0.577360 0.816489 0.816491 (by norm_num) (by norm_num)
    (by norm_num [tC, tE]) (by norm_num [tC, tE]) (by norm_num [tS, tE]) (by norm_num [tS, tE])
  obtain ⟨⟨b1, b2⟩, b3, b4⟩ := sc_meja 54.736 0.577343 0.577346 0.816499 0.816502 (by norm_num) (by norm_num)
    (by norm_num [tC, tE]) (by norm_num [tC, tE]) (by norm_num [tS, tE]) (by norm_num [tS, tE])
  obtain ⟨x, y⟩ := arctan_stopinj (√2) 54.735 54.736 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by nlinarith) (by nlinarith)
  have e : 2 * arctan (√2) * 180 / π = 2 * (arctan (√2) * 180 / π) := by ring
  rw [e]; exact ⟨naloga29_c.2.2.2.2.2.2.2, Real.tan_arctan _, ⟨x, y⟩, by linarith, by linarith, blizu (by linarith) (by linarith)⟩
/-- Naloga 29, odgovor.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga29-odgovor
besedilo: »Odgovor: $V(h) = \frac{\pi}{3}(400h - h^3)$ za $0 < h < 20$; največja prostornina je pri $h \approx 11{,}55\,\text{cm}$ in znaša približno $3225\,\text{cm}^3$; kot ob vrhu osnega preseka meri približno $109{,}5^\circ$.« -/
theorem naloga29_odgovor : (∀ h r : ℝ, h ^ 2 + r ^ 2 = 20 ^ 2 → π * r ^ 2 * h / 3 = V₂₉ h) ∧
    V₂₉ = (fun h => π / 3 * (400 * h - h ^ 3)) ∧ {h : ℝ | 0 < h ∧ ∃ r > 0, h ^ 2 + r ^ 2 = 20 ^ 2} = Ioo 0 20 ∧
    IsMaxOn V₂₉ (Ioo 0 20) (20 / √3) ∧ |20 / √3 - 11.55| ≤ 0.005 ∧
    |V₂₉ (20 / √3) - 3225| ≤ 0.5 ∧ |2 * arctan (√2) * 180 / π - 109.5| ≤ 0.05 :=
  ⟨naloga29_k2.1, rfl, naloga29_k2.2, naloga29_k4.2.2.2.2, naloga29_k3.2.2.2.2.2,
    by rw [naloga29_c.2.2.2.1]; exact naloga29_c.2.2.2.2.2.2.1, naloga29_k6.2.2.2.2.2⟩
example := naloga29_odgovor.1 16 12 (by norm_num)
/-- Mesečni obrestovalni faktor iz naloge 30: `r₁₂ = ¹²√1,032`. -/
noncomputable def r₃₀ : ℝ := (1.032:ℝ) ^ (1 / 12 : ℝ)
/-- Pomožna trditev: `r₁₂¹² = 1,032`.
pomozno -/
theorem r₃₀_pow : r₃₀ ^ 12 = 1.032 := by unfold r₃₀; rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
/-- Pomožna trditev: `1,00262833695 < r₃₀ < 1,00262833697` (r₃₀ = ¹²√1,032).
pomozno -/
theorem r₃₀_meje : (1.00262833695:ℝ) < r₃₀ ∧ r₃₀ < 1.00262833697 :=
  koren_meje _ _ _ _ 12 (Real.rpow_nonneg (by norm_num) _) (by norm_num) r₃₀_pow (by norm_num) (by norm_num)
/-- Naloga 30 a), b): `K₆ = 8000·1,032⁶ = 9664,2503… ≈ 9664,25 €`; `r₁₂¹² = 1,032`, `r₁₂ = 1,0026283…`, `p_k = (r₁₂ − 1)·100 % ≈ 0,2628 %`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-ab
besedilo: »a) $K_6 = 8000 \cdot 1{,}032^6 = 9664{,}2503\ldots \approx 9664{,}25\,\text{€}$ (obrestni račun). 2. b) Mesečni obrestovalni faktor $r_{12}$ mora izpolniti $r_{12}^{12} = 1{,}032$, zato $r_{12} = \sqrt[12]{1{,}032} = 1{,}0026283\ldots$ (koreni). 3. b) $p_k = (r_{12} - 1) \cdot 100\,\% \approx 0{,}2628\,\%$.« -/
theorem naloga30_ab : (9664.2503:ℝ) ≤ 8000 * 1.032 ^ 6 ∧ 8000 * (1.032:ℝ) ^ 6 < 9664.2504 ∧
      |8000 * (1.032:ℝ) ^ 6 - 9664.25| ≤ 0.005 ∧ r₃₀ ^ 12 = 1.032 ∧ (1.0026283:ℝ) ≤ r₃₀ ∧
      r₃₀ < 1.0026284 ∧ |(r₃₀ - 1) * 100 - 0.2628| ≤ 0.00005 := by
  obtain ⟨a, b⟩ := r₃₀_meje; exact ⟨by norm_num, by norm_num, blizu (by norm_num) (by norm_num), r₃₀_pow, by linarith, by linarith,
    blizu (by linarith) (by linarith)⟩
/-- Naloga 30 a), korak 1: glavnica `8000`, vsako leto se pomnoži z `1,032`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-k1
besedilo: »a) $K_6 = 8000 \cdot 1{,}032^6 = 9664{,}2503\ldots \approx 9664{,}25\,\text{€}$« -/
theorem naloga30_k1 (K : ℕ → ℝ) (h0 : K 0 = 8000) (h : ∀ n, K (n + 1) = K n * (1 + 3.2 / 100)) :
    K 6 = 8000 * 1.032 ^ 6 ∧ (9664.2503:ℝ) ≤ 8000 * 1.032 ^ 6 ∧ 8000 * (1.032:ℝ) ^ 6 < 9664.2504 ∧
    |8000 * (1.032:ℝ) ^ 6 - 9664.25| ≤ 0.005 := ⟨by rw [h, h, h, h, h, h, h0]; norm_num, naloga30_ab.1, naloga30_ab.2.1, naloga30_ab.2.2.1⟩
example := naloga30_k1 (fun n => 8000 * 1.032 ^ n) (by norm_num) (fun n => by ring)
/-- Naloga 30 b), korak 2: `r₁₂` je edino pozitivno število z `r₁₂¹² = 1,032`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-k2
besedilo: »b) Mesečni obrestovalni faktor $r_{12}$ mora izpolniti $r_{12}^{12} = 1{,}032$, zato $r_{12} = \sqrt[12]{1{,}032} = 1{,}0026283\ldots$« -/
theorem naloga30_k2 : (∀ r : ℝ, (0 < r ∧ r ^ 12 = 1.032) ↔ r = r₃₀) ∧ r₃₀ = (1.032:ℝ) ^ (1 / 12 : ℝ) ∧
    (1.0026283:ℝ) ≤ r₃₀ ∧ r₃₀ < 1.0026284 := by
  have h0 : 0 < r₃₀ := by linarith [r₃₀_meje.1]
  refine ⟨fun r => ⟨fun h => (pow_left_inj₀ h.1.le h0.le (by norm_num)).mp (h.2.trans r₃₀_pow.symm), fun h => ?_⟩, rfl,
    naloga30_ab.2.2.2.2.1, naloga30_ab.2.2.2.2.2.1⟩
  rw [h]; exact ⟨h0, r₃₀_pow⟩
/-- Naloga 30 b), korak 3 (v odstotkih).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-k3
besedilo: »b) $p_k = (r_{12} - 1) \cdot 100\,\% \approx 0{,}2628\,\%$.« -/
theorem naloga30_k3 : |(r₃₀ - 1) * 100 - 0.2628| ≤ 0.00005 := naloga30_ab.2.2.2.2.2.2
/-- Naloga 30 c): `1,032ⁿ ≥ 2` ⇔ `n ≥ ln 2 / ln 1,032 = 22,0056…`; med celimi števili natanko `n ≥ 23`;
preverba `1,032²² ≈ 1,9996 < 2`, `1,032²³ ≈ 2,0636 ≥ 2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-c
besedilo: »c) Zahtevamo $1{,}032^n \ge 2$, logaritmiramo: $n \ge \dfrac{\ln 2}{\ln 1{,}032} = 22{,}0056\ldots$ (logaritem). Ker je $n$ celo število, je $n = 23$. Preverba: $1{,}032^{22} \approx 1{,}9996 < 2$; $1{,}032^{23} \approx 2{,}0636 \ge 2$.« -/
theorem naloga30_c : (∀ n : ℝ, (1.032:ℝ) ^ n ≥ 2 ↔ n ≥ Real.log 2 / Real.log 1.032) ∧
      (22.0056:ℝ) ≤ Real.log 2 / Real.log 1.032 ∧ Real.log 2 / Real.log 1.032 < 22.0057 ∧
      (∀ n : ℕ, (1.032:ℝ) ^ n ≥ 2 ↔ 23 ≤ n) ∧ |(1.032:ℝ) ^ 22 - 1.9996| ≤ 0.00005 ∧
      (1.032:ℝ) ^ 22 < 2 ∧ |(1.032:ℝ) ^ 23 - 2.0636| ≤ 0.00005 ∧ (1.032:ℝ) ^ 23 ≥ 2 := by
  have hl : 0 < Real.log 1.032 := Real.log_pos (by norm_num); have hL : Real.log 1.032 = -Real.log (1 - 4 / 129) := by
    rw [show (1:ℝ) - 4 / 129 = (1.032)⁻¹ by norm_num, Real.log_inv, neg_neg]
  obtain ⟨l1, l2⟩ := log_meje (4 / 129) 10 (by norm_num [abs_of_pos]) (-0.0314986671) (-0.0314986670)
    (by norm_num [Finset.sum_range_succ, abs_of_pos]) (by norm_num [Finset.sum_range_succ, abs_of_pos])
  have t1 := Real.log_two_gt_d9; have t2 := Real.log_two_lt_d9
  refine ⟨fun n => ?_, ?_, ?_, fun n => ⟨fun h => ?_, fun h => ?_⟩, blizu (by norm_num) (by norm_num),
    by norm_num, blizu (by norm_num) (by norm_num), by norm_num⟩
  · rw [ge_iff_le, ge_iff_le, ← Real.log_le_log_iff (by norm_num) (Real.rpow_pos_of_pos (by norm_num) n),
      Real.log_rpow (by norm_num), div_le_iff₀ hl]
  · rw [le_div_iff₀ hl, hL]; nlinarith
  · rw [div_lt_iff₀ hl, hL]; nlinarith
  · by_contra hn
    push Not at hn; have : (1.032:ℝ) ^ n ≤ 1.032 ^ 22 := pow_le_pow_right₀ (by norm_num) (by omega)
    have : (1.032:ℝ) ^ 22 < 2 := by norm_num
    linarith
  · have : (1.032:ℝ) ^ 23 ≤ 1.032 ^ n := pow_le_pow_right₀ (by norm_num) h; have : (2:ℝ) ≤ 1.032 ^ 23 := by norm_num
    exact le_trans this (by assumption)
/-- Naloga 30 d): stanje po `72.` vlogi je vsota geometrijskega zaporedja
`S₇₂ = Σ 100·r₁₂ⁱ = 100·(r₁₂⁷² − 1)/(r₁₂ − 1)`; `r₁₂⁷² = 1,032⁶ = 1,20803…`; `S₇₂ = 7914,939… ≈ 7914,94 €`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-d
besedilo: »d) Prva vloga se obrestuje $71$ mesecev, zadnja $0$, zato je stanje vsota geometrijskega zaporedja s prvim členom $100$ in količnikom $r_{12}$: $S_{72} = 100 \cdot \dfrac{r_{12}^{72} - 1}{r_{12} - 1}$ (geometrijsko zaporedje). 6. d) $r_{12}^{72} = 1{,}032^6 = 1{,}20803\ldots$, zato $S_{72} = 100 \cdot \dfrac{0{,}20803\ldots}{0{,}0026283\ldots} = 7914{,}939\ldots \approx 7914{,}94\,\text{€}$.« -/
theorem naloga30_d : ∑ i ∈ Finset.range 72, 100 * r₃₀ ^ i = 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) ∧ r₃₀ ^ 72 = 1.032 ^ 6 ∧
      (1.20803:ℝ) ≤ 1.032 ^ 6 ∧ (1.032:ℝ) ^ 6 < 1.20804 ∧
      (7914.939:ℝ) ≤ 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) ∧ 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) < 7914.940 ∧
      |100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) - 7914.94| ≤ 0.005 := by
  obtain ⟨a, b⟩ := r₃₀_meje; have h72 : r₃₀ ^ 72 = 1.032 ^ 6 := by rw [show 72 = 12 * 6 by rfl, pow_mul, r₃₀_pow]
  have hr : r₃₀ - 1 ≠ 0 := by intro h; linarith
  have hr0 : 0 < r₃₀ - 1 := by linarith
  have hsum : ∑ i ∈ Finset.range 72, 100 * r₃₀ ^ i = 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) := by
    rw [← Finset.mul_sum, geom_sum_eq (by intro h; linarith) 72]; ring
  have s1 : (7914.939:ℝ) ≤ 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) := by
    rw [le_div_iff₀ hr0, h72]; norm_num; linarith
  have s2 : 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) < 7914.940 := by
    rw [div_lt_iff₀ hr0, h72]; norm_num; linarith
  exact ⟨hsum, h72, by norm_num, by norm_num, s1, s2, blizu (by linarith) (by linarith)⟩
/-- Naloga 30 d), korak 5: stanje `S` se vsak mesec obrestuje z `r₁₂`, nato dodamo `100`; po `72` vlogah je to
vsota `100·r₁₂⁷¹ + … + 100·r₁₂⁰`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-k5
besedilo: »d) Prva vloga se obrestuje $71$ mesecev, zadnja $0$, zato je stanje vsota geometrijskega zaporedja s prvim členom $100$ in količnikom $r_{12}$: $S_{72} = 100 \cdot \dfrac{r_{12}^{72} - 1}{r_{12} - 1}$« -/
theorem naloga30_k5 (S : ℕ → ℝ) (h0 : S 0 = 0) (h : ∀ n, S (n + 1) = S n * r₃₀ + 100) :
    S 72 = ∑ i ∈ Finset.range 72, 100 * r₃₀ ^ i ∧ S 72 = 100 * ((r₃₀ ^ 72 - 1) / (r₃₀ - 1)) := by
  have g : ∀ n, S n = ∑ i ∈ Finset.range n, 100 * r₃₀ ^ i := fun n => by
    induction n with
    | zero => simpa using h0
    | succ n ih => rw [h, ih, Finset.sum_range_succ', Finset.sum_mul, pow_zero, mul_one]
                   congr 1; exact Finset.sum_congr rfl fun i _ => by ring
  exact ⟨g 72, by rw [g 72, naloga30_d.1, mul_div_assoc]⟩
example := naloga30_k5 (fun n => ∑ i ∈ Finset.range n, 100 * r₃₀ ^ i) (by simp) (fun n => by
  simp only [Finset.sum_range_succ', Finset.sum_mul, pow_zero, mul_one]
  congr 1; exact Finset.sum_congr rfl fun i _ => by ring)
/-- Naloga 30 d), korak 6.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga30-k6
besedilo: »d) $r_{12}^{72} = 1{,}032^6 = 1{,}20803\ldots$, zato $S_{72} = 100 \cdot \dfrac{0{,}20803\ldots}{0{,}0026283\ldots} = 7914{,}939\ldots \approx 7914{,}94\,\text{€}$.« -/
theorem naloga30_k6 : r₃₀ ^ 72 = 1.032 ^ 6 ∧ ((1.20803:ℝ) ≤ 1.032 ^ 6 ∧ (1.032:ℝ) ^ 6 < 1.20804) ∧
    ((0.20803:ℝ) ≤ r₃₀ ^ 72 - 1 ∧ r₃₀ ^ 72 - 1 < 0.20804) ∧ ((0.0026283:ℝ) ≤ r₃₀ - 1 ∧ r₃₀ - 1 < 0.0026284) ∧
    (7914.939:ℝ) ≤ 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) ∧ 100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) < 7914.940 ∧
    |100 * (r₃₀ ^ 72 - 1) / (r₃₀ - 1) - 7914.94| ≤ 0.005 := by
  have h := naloga30_d.2; have k := r₃₀_meje
  exact ⟨h.1, ⟨h.2.1, h.2.2.1⟩, by rw [h.1]; norm_num, ⟨by linarith [k.1], by linarith [k.2]⟩, h.2.2.2⟩
/-- Naloga 31 a), b): `x² + y² − 6x − 4y − 12 = 0` ⇔ `(x − 3)² + (y − 2)² = 25` (`S(3, 2)`, `r = 5`);
z `x = 3y − 8`: `(3y − 11)² + (y − 2)² = 25` ⇔ `10y² − 70y + 100 = 0` ⇔ `y² − 7y + 10 = 0`; presečišči `A(7, 5)` in `B(−2, 2)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-ab
besedilo: »a) Dopolnimo do popolnih kvadratov: $(x - 3)^2 - 9 + (y - 2)^2 - 4 - 12 = 0$, torej $(x - 3)^2 + (y - 2)^2 = 25$ (krožnica). 2. a) $S(3, 2)$, $r = 5$. 3. b) Iz $p$: $x = 3y - 8$. Vstavimo: $(3y - 11)^2 + (y - 2)^2 = 25$ da $10y^2 - 70y + 100 = 0$ oziroma $y^2 - 7y + 10 = 0$ (sistem + kvadratna enačba). 4. b) $y_1 = 5$, $y_2 = 2$, zato $A(7, 5)$ in $B(-2, 2)$.« -/
theorem naloga31_ab : (∀ x y : ℝ, x ^ 2 + y ^ 2 - 6 * x - 4 * y - 12 = 0 ↔ (x - 3) ^ 2 + (y - 2) ^ 2 = 25) ∧
      (∀ y : ℝ, (3 * y - 8 - 3) ^ 2 + (y - 2) ^ 2 = 25 ↔ 10 * y ^ 2 - 70 * y + 100 = 0) ∧
      (∀ y : ℝ, 10 * y ^ 2 - 70 * y + 100 = 0 ↔ y ^ 2 - 7 * y + 10 = 0) ∧
      ∀ x y : ℝ, (x ^ 2 + y ^ 2 - 6 * x - 4 * y - 12 = 0 ∧ x - 3 * y + 8 = 0) ↔ (x = 7 ∧ y = 5) ∨ (x = -2 ∧ y = 2) := by
  refine ⟨fun x y => by constructor <;> intro h <;> linarith, fun y => by constructor <;> intro h <;> linarith,
    fun y => by constructor <;> intro h <;> linarith, fun x y => ⟨fun ⟨h1, h2⟩ => ?_, ?_⟩⟩
  · have hx : x = 3 * y - 8 := by linarith
    subst hx; have : (y - 5) * (y - 2) = 0 := by linear_combination h1 / 10
    rcases mul_eq_zero.mp this with h | h
    exacts [.inl (by constructor <;> linarith), .inr (by constructor <;> linarith)]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Naloga 31 a), korak 1: dopolnitev do popolnih kvadratov.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k1
besedilo: »a) Dopolnimo do popolnih kvadratov: $(x - 3)^2 - 9 + (y - 2)^2 - 4 - 12 = 0$, torej $(x - 3)^2 + (y - 2)^2 = 25$« -/
theorem naloga31_k1 (x y : ℝ) : x ^ 2 + y ^ 2 - 6 * x - 4 * y - 12 = (x - 3) ^ 2 - 9 + (y - 2) ^ 2 - 4 - 12 ∧
    ((x - 3) ^ 2 - 9 + (y - 2) ^ 2 - 4 - 12 = 0 ↔ (x - 3) ^ 2 + (y - 2) ^ 2 = 25) := ⟨by ring, by constructor <;> intro h <;> linarith⟩
/-- Naloga 31 a), korak 2: krožnica so natanko točke, ki so od `S(3, 2)` oddaljene `5`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k2
besedilo: »a) $S(3, 2)$, $r = 5$.« -/
theorem naloga31_k2 : {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 - 6 * p.1 - 4 * p.2 - 12 = 0} = {p | √((p.1 - 3) ^ 2 + (p.2 - 2) ^ 2) = 5} := by
  ext p; simp only [Set.mem_ofPred_eq]; rw [naloga31_ab.1, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]
  constructor <;> intro h <;> linarith
/-- Naloga 31 b), korak 3: iz enačbe premice izrazimo `x` in ga vstavimo v enačbo krožnice.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k3
besedilo: »b) Iz $p$: $x = 3y - 8$. Vstavimo: $(3y - 11)^2 + (y - 2)^2 = 25$ da $10y^2 - 70y + 100 = 0$ oziroma $y^2 - 7y + 10 = 0$« -/
theorem naloga31_k3 (x y : ℝ) : (x - 3 * y + 8 = 0 ↔ x = 3 * y - 8) ∧ ((3 * y - 8 - 3) ^ 2 + (y - 2) ^ 2 = (3 * y - 11) ^ 2 + (y - 2) ^ 2) ∧
    ((3 * y - 11) ^ 2 + (y - 2) ^ 2 = 25 ↔ 10 * y ^ 2 - 70 * y + 100 = 0) ∧ (10 * y ^ 2 - 70 * y + 100 = 0 ↔ y ^ 2 - 7 * y + 10 = 0) := by
  refine ⟨?_, by ring, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith
/-- Naloga 31 b), korak 4: rešitvi kvadratne enačbe in presečišči premice s krožnico.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k4
besedilo: »b) $y_1 = 5$, $y_2 = 2$, zato $A(7, 5)$ in $B(-2, 2)$.« -/
theorem naloga31_k4 : (∀ y : ℝ, y ^ 2 - 7 * y + 10 = 0 ↔ y = 5 ∨ y = 2) ∧
    {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 - 6 * p.1 - 4 * p.2 - 12 = 0 ∧ p.1 - 3 * p.2 + 8 = 0} = {(7, 5), (-2, 2)} := by
  refine ⟨fun y => ?_, Set.ext fun p => (naloga31_ab.2.2.2 p.1 p.2).trans ?_⟩
  · rw [show y ^ 2 - 7 * y + 10 = (y - 5) * (y - 2) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · simp only [mem_insert_iff, mem_singleton_iff, Prod.ext_iff]
/-- Naloga 31 c), d): `SA⃗ = (4, 3)`, `SB⃗ = (−5, 0)`, `cos φ = −20/25 = −0,8`, `sin φ = 0,6` za
`φ = arccos(−0,8)`; tangenta `4(x − 7) + 3(y − 5) = 0`, tj. `4x + 3y − 43 = 0`, je pravokotna na `SA⃗`;
`k_t = −4/3`, `k_p = 1/3`, `tan δ = |(5/3)/(5/9)| = 3`; kot med tangento in tetivo je polovica središčnega
kota: `2·arctan 3 = arccos(−0,8)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-cd
besedilo: »d) Tangenta v $A$ je pravokotna na $\vec{SA} = (4, 3)$: $4(x - 7) + 3(y - 5) = 0$, torej $t\colon 4x + 3y - 43 = 0$. 9. d) Smerna koeficienta: $k_t = -\dfrac{4}{3}$, $k_p = \dfrac{1}{3}$. $\tan \delta = \left|\dfrac{k_p - k_t}{1 + k_p k_t}\right| = \left|\dfrac{\frac{5}{3}}{\frac{5}{9}}\right| = 3$« -/
theorem naloga31_cd : ((7:ℝ) - 3, (5:ℝ) - 2) = (4, 3) ∧ ((-2:ℝ) - 3, (2:ℝ) - 2) = (-5, 0) ∧
      (4:ℝ) * (-5) + 3 * 0 = -20 ∧ Real.sqrt (4 ^ 2 + 3 ^ 2) = 5 ∧ Real.sqrt ((-5) ^ 2 + 0 ^ 2) = 5 ∧
      (-20:ℝ) / (5 * 5) = -0.8 ∧ Real.sin (Real.arccos (-0.8)) = 0.6 ∧
      (∀ x y : ℝ, 4 * (x - 7) + 3 * (y - 5) = 0 ↔ 4 * x + 3 * y - 43 = 0) ∧ (3:ℝ) * 4 + (-4) * 3 = 0 ∧
      (∀ x y : ℝ, 4 * x + 3 * y - 43 = 0 ↔ y = -4 / 3 * x + 43 / 3) ∧ (∀ x y : ℝ, x - 3 * y + 8 = 0 ↔ y = 1 / 3 * x + 8 / 3) ∧
      |((1:ℝ) / 3 - (-4 / 3)) / (1 + 1 / 3 * (-4 / 3))| = 3 ∧ 2 * Real.arctan 3 = Real.arccos (-0.8) := by
  have a0 : 0 < Real.arctan 3 := by
    have := Real.arctan_strictMono (show (0:ℝ) < 3 by norm_num); rwa [Real.arctan_zero] at this
  have a1 := Real.arctan_lt_pi_div_two 3; have c10 : Real.cos (Real.arctan 3) ^ 2 = 1 / 10 := by
    rw [Real.cos_arctan, div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, by norm_num, ?_,
    fun x y => by constructor <;> intro h <;> linarith, by norm_num,
    fun x y => by constructor <;> intro h <;> linarith, fun x y => by constructor <;> intro h <;> linarith,
    by norm_num [abs_of_pos], ?_⟩
  · rw [show (4:ℝ) ^ 2 + 3 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (-5:ℝ) ^ 2 + 0 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [Real.sin_arccos, show (1:ℝ) - (-0.8) ^ 2 = 0.6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (-0.8:ℝ) = Real.cos (2 * Real.arctan 3) by rw [Real.cos_two_mul, c10]; norm_num,
      Real.arccos_cos (by linarith) (by linarith)]
/-- Pomožna trditev: `arccos(−0,8)` je med `143,13005°` in `143,1302°`.
pomozno -/
theorem fi₃₁ : 143.13005 < arccos (-0.8) * 180 / π ∧ arccos (-0.8) * 180 / π < 143.1302 := by
  have a := (sc_meja 36.8698 0.8000005 1 0 1 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).1.1
  have b := (sc_meja 36.86995 0 0.7999996 0 1 (by norm_num) (by norm_num) (by norm_num [tC, tE]) (by norm_num [tC, tE])
    (by norm_num [tS, tE]) (by norm_num [tS, tE])).1.2
  exact arccos_stopinj (-0.8) 143.13005 143.1302 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [(cos_kompl _).2, show (180:ℝ) - 143.1302 = 36.8698 by norm_num]; linarith)
    (by rw [(cos_kompl _).2, show (180:ℝ) - 143.13005 = 36.86995 by norm_num]; linarith)
/-- Naloga 31 c), korak 5: vektorja iz središča `S(3, 2)` do `A(7, 5)` in `B(−2, 2)`, kosinus in središčni kot.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k5
besedilo: »c) $\vec{SA} = (4, 3)$, $\vec{SB} = (-5, 0)$, $\cos \varphi = \dfrac{\vec{SA} \cdot \vec{SB}}{|\vec{SA}|\,|\vec{SB}|} = \dfrac{-20}{25} = -0{,}8$, torej $\varphi = 143{,}130\ldots^\circ \approx 143{,}13^\circ$« -/
theorem naloga31_k5 : (![7, 5] - ![3, 2] : Fin 2 → ℝ) = ![4, 3] ∧ (![-2, 2] - ![3, 2] : Fin 2 → ℝ) = ![-5, 0] ∧
    dotProduct ![(4:ℝ), 3] ![-5, 0] / (√(4 ^ 2 + 3 ^ 2) * √((-5) ^ 2 + 0 ^ 2)) = -20 / 25 ∧
    (-20:ℝ) / 25 = -0.8 ∧ 143.130 ≤ arccos (-0.8) * 180 / π ∧ arccos (-0.8) * 180 / π < 143.131 ∧
    |arccos (-0.8) * 180 / π - 143.13| ≤ 0.005 := by
  have h := naloga31_cd; obtain ⟨a, b⟩ := fi₃₁
  refine ⟨?_, ?_, ?_, by norm_num, by linarith, by linarith, blizu (by linarith) (by linarith)⟩
  · funext i; fin_cases i <;> norm_num
  · funext i; fin_cases i <;> norm_num
  · rw [h.2.2.2.1, h.2.2.2.2.1]; simp [dotProduct, Fin.sum_univ_two]; norm_num
/-- Naloga 31 c), korak 6: izsek `r²φ/2` brez trikotnika `ASB` (ploščina iz koordinat `SA⃗ = (4, 3)`, `SB⃗ = (−5, 0)`
je `r² sin φ/2`); `φ` v radianih in `sin φ`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k6
besedilo: »c) Odsek je izsek brez trikotnika $ASB$: $S_o = \dfrac{r^2}{2}(\varphi - \sin \varphi)$ s $\varphi$ v radianih, $\varphi = 2{,}49809\ldots$ in $\sin \varphi = 0{,}6$« -/
theorem naloga31_k6 : let φ := arccos (-0.8)
    |(4:ℝ) * 0 - 3 * (-5)| / 2 = 5 ^ 2 * sin φ / 2 ∧ 5 ^ 2 * φ / 2 - |(4:ℝ) * 0 - 3 * (-5)| / 2 = 5 ^ 2 / 2 * (φ - sin φ) ∧
      (2.49809:ℝ) ≤ φ ∧ φ < 2.49810 ∧ sin φ = 0.6 := by
  intro φ; have hs : sin φ = 0.6 := naloga31_cd.2.2.2.2.2.2.1; obtain ⟨a, b⟩ := fi₃₁; rw [lt_div_iff₀ Real.pi_pos] at a
  rw [div_lt_iff₀ Real.pi_pos] at b; have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have e : |(4:ℝ) * 0 - 3 * (-5)| = 15 := by norm_num
  rw [hs, e]; exact ⟨by norm_num, by ring, by show _ ≤ arccos (-0.8); linarith, by show arccos (-0.8) < _; linarith, rfl⟩
/-- Naloga 31 c), korak 7.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k7
besedilo: »c) $S_o = 12{,}5 \cdot (2{,}49809\ldots - 0{,}6) = 31{,}226\ldots - 7{,}5 = 23{,}726\ldots \approx 23{,}73$ kvadratnih enot.« -/
theorem naloga31_k7 : let φ := arccos (-0.8)
    (5 ^ 2 / 2 * (φ - sin φ) = 12.5 * (φ - 0.6) ∧ 12.5 * (φ - 0.6) = 12.5 * φ - 7.5) ∧
      ((31.226:ℝ) ≤ 12.5 * φ ∧ 12.5 * φ < 31.227) ∧ (23.726:ℝ) ≤ 12.5 * φ - 7.5 ∧ 12.5 * φ - 7.5 < 23.727 ∧
      |12.5 * φ - 7.5 - 23.73| ≤ 0.005 := by
  intro φ; obtain ⟨-, -, a, b, hs⟩ := naloga31_k6
  change 2.49809 ≤ φ at a
  change φ < 2.49810 at b
  rw [show sin φ = 0.6 from hs]
  exact ⟨⟨by norm_num, by ring⟩, ⟨by linarith, by linarith⟩, by linarith, by linarith, blizu (by linarith) (by linarith)⟩
/-- Naloga 31 d), korak 8: premica skozi `A`, pravokotna na `SA⃗`, je `4x + 3y − 43 = 0`; s krožnico ima skupno samo točko `A(7, 5)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k8
besedilo: »d) Tangenta v $A$ je pravokotna na $\vec{SA} = (4, 3)$: $4(x - 7) + 3(y - 5) = 0$, torej $t\colon 4x + 3y - 43 = 0$.« -/
theorem naloga31_k8 : (∀ x y : ℝ, dotProduct ![4, 3] ![x - 7, y - 5] = 4 * (x - 7) + 3 * (y - 5)) ∧
    (∀ x y : ℝ, 4 * (x - 7) + 3 * (y - 5) = 0 ↔ 4 * x + 3 * y - 43 = 0) ∧
    {p : ℝ × ℝ | (p.1 - 3) ^ 2 + (p.2 - 2) ^ 2 = 25 ∧ 4 * p.1 + 3 * p.2 - 43 = 0} = {(7, 5)} := by
  refine ⟨fun x y => by simp [dotProduct, Fin.sum_univ_two], naloga31_cd.2.2.2.2.2.2.2.1, Set.ext fun ⟨x, y⟩ => ?_⟩
  simp only [Set.mem_ofPred_eq, mem_singleton_iff, Prod.mk.injEq]; constructor
  · rintro ⟨h, k⟩; have hy : y = (43 - 4 * x) / 3 := by linarith
    have : (x - 7) ^ 2 = 0 := by rw [hy] at h; linarith
    have hx := sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this); exact ⟨hx, by rw [hy, hx]; norm_num⟩
  · rintro ⟨rfl, rfl⟩; norm_num
/-- Naloga 31 d), korak 9: smerna koeficienta premic `t` in `p`, tangens kota in kot v stopinjah.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k9
besedilo: »d) Smerna koeficienta: $k_t = -\dfrac{4}{3}$, $k_p = \dfrac{1}{3}$. $\tan \delta = \left|\dfrac{k_p - k_t}{1 + k_p k_t}\right| = \left|\dfrac{\frac{5}{3}}{\frac{5}{9}}\right| = 3$, zato $\delta = 71{,}565\ldots^\circ \approx 71{,}57^\circ$« -/
theorem naloga31_k9 : (∀ x y : ℝ, 4 * x + 3 * y - 43 = 0 ↔ y = -4 / 3 * x + 43 / 3) ∧
    (∀ x y : ℝ, x - 3 * y + 8 = 0 ↔ y = 1 / 3 * x + 8 / 3) ∧
    ((1:ℝ) / 3 - (-4 / 3)) / (1 + 1 / 3 * (-4 / 3)) = (5 / 3) / (5 / 9) ∧ |(5 / 3 : ℝ) / (5 / 9)| = 3 ∧
    (71.565:ℝ) ≤ arctan 3 * 180 / π ∧ arctan 3 * 180 / π < 71.566 ∧ |arctan 3 * 180 / π - 71.57| ≤ 0.005 := by
  have h := naloga31_cd.2.2.2.2.2.2.2.2.2; have e : arctan 3 * 180 / π = arccos (-0.8) * 180 / π / 2 := by rw [← h.2.2.2]; ring
  obtain ⟨a, b⟩ := fi₃₁; rw [e]
  exact ⟨h.1, h.2.1, by norm_num, by norm_num [abs_of_pos], by linarith, by linarith, blizu (by linarith) (by linarith)⟩
/-- Naloga 31 d), korak 10: kot med tangento in tetivo je natanko polovica središčnega kota.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-k10
besedilo: »d) $\dfrac{143{,}130\ldots^\circ}{2} = 71{,}565\ldots^\circ$: kot med tangento in tetivo je polovica središčnega kota nad isto tetivo.« -/
theorem naloga31_k10 : arccos (-0.8) / 2 = arctan 3 ∧ (143.130:ℝ) ≤ arccos (-0.8) * 180 / π ∧
    arccos (-0.8) * 180 / π < 143.131 ∧ (71.565:ℝ) ≤ arccos (-0.8) * 180 / π / 2 ∧ arccos (-0.8) * 180 / π / 2 < 71.566 := by
  obtain ⟨a, b⟩ := fi₃₁; exact ⟨by linarith [naloga31_cd.2.2.2.2.2.2.2.2.2.2.2.2], by linarith, by linarith, by linarith, by linarith⟩
/-- Naloga 31, odgovor.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga31-odgovor
besedilo: »Odgovor: a) $S(3, 2)$, $r = 5$; b) $A(7, 5)$, $B(-2, 2)$; c) $\angle ASB \approx 143{,}13^\circ$, odsek meri približno $23{,}73$ kvadratnih enot; d) $t\colon 4x + 3y - 43 = 0$, kot med $t$ in $p$ je približno $71{,}57^\circ$, kar je polovica središčnega kota.« -/
theorem naloga31_odgovor : {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 - 6 * p.1 - 4 * p.2 - 12 = 0} = {p | √((p.1 - 3) ^ 2 + (p.2 - 2) ^ 2) = 5} ∧
    {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 - 6 * p.1 - 4 * p.2 - 12 = 0 ∧ p.1 - 3 * p.2 + 8 = 0} = {(7, 5), (-2, 2)} ∧
    |arccos (-0.8) * 180 / π - 143.13| ≤ 0.005 ∧ |5 ^ 2 / 2 * (arccos (-0.8) - sin (arccos (-0.8))) - 23.73| ≤ 0.005 ∧
    {p : ℝ × ℝ | (p.1 - 3) ^ 2 + (p.2 - 2) ^ 2 = 25 ∧ 4 * p.1 + 3 * p.2 - 43 = 0} = {(7, 5)} ∧
    |arctan 3 * 180 / π - 71.57| ≤ 0.005 ∧ arctan 3 = arccos (-0.8) / 2 :=
  ⟨naloga31_k2, naloga31_k4.2, naloga31_k5.2.2.2.2.2.2,
    by rw [naloga31_k7.1.1, naloga31_k7.1.2]; exact naloga31_k7.2.2.2.2, naloga31_k8.2.2, naloga31_k9.2.2.2.2.2.2,
    naloga31_k10.1.symm⟩
/-- Koncentracija zdravila iz naloge 32: `c(t) = 10t·e^(−0,5t)`. -/
noncomputable def c₃₂ (t : ℝ) : ℝ := 10 * t * Real.exp (-0.5 * t)
/-- Pomožna trditev: odvod `c'(t) = 10e^(−0,5t) + 10t·(−0,5)e^(−0,5t) = 10e^(−0,5t)(1 − 0,5t)`.
pomozno -/
theorem c₃₂_odvod (t : ℝ) : HasDerivAt c₃₂ (10 * Real.exp (-0.5 * t) * (1 - 0.5 * t)) t := by
  unfold c₃₂; exact (((hasDerivAt_id' t).const_mul 10).mul (((hasDerivAt_id' t).const_mul (-0.5)).exp)).congr_deriv
    (by ring)
/-- Naloga 32 a): `c'(t) = 10e^(−0,5t) + 10t·(−0,5)e^(−0,5t) = 10e^(−0,5t)(1 − 0,5t)`; `c'(t) = 0` natanko
pri `t = 2`, pred tem `c' > 0`, za tem `c' < 0`; maksimum `c(2) = 20e^(−1) = 7,3575… ≈ 7,36 mg/l` (`c(t) ≤ c(2)` za vsak `t`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-a
besedilo: »a) Odvod produkta: $c'(t) = 10e^{-0{,}5t} + 10t \cdot (-0{,}5)e^{-0{,}5t} = 10e^{-0{,}5t}(1 - 0{,}5t)$ (eksponentna funkcija + odvod). 2. a) Ker je $e^{-0{,}5t} > 0$, je $c'(t) = 0$ natanko pri $t = 2$. Za $t < 2$ je $c'(t) > 0$, za $t > 2$ je $c'(t) < 0$, zato je pri $t = 2$ maksimum. 3. a) $c(2) = 20e^{-1} = 7{,}3575\ldots \approx 7{,}36\,\text{mg/l}$.« -/
theorem naloga32_a : (∀ t : ℝ, 10 * Real.exp (-0.5 * t) + 10 * t * (-0.5) * Real.exp (-0.5 * t) =
      10 * Real.exp (-0.5 * t) * (1 - 0.5 * t)) ∧ (∀ t : ℝ, 10 * Real.exp (-0.5 * t) * (1 - 0.5 * t) = 0 ↔ t = 2) ∧
      (∀ t : ℝ, t < 2 → 0 < 10 * Real.exp (-0.5 * t) * (1 - 0.5 * t)) ∧ (∀ t : ℝ, 2 < t → 10 * Real.exp (-0.5 * t) * (1 - 0.5 * t) < 0) ∧
      (∀ t, c₃₂ t ≤ c₃₂ 2) ∧ c₃₂ 2 = 20 * Real.exp (-1) ∧ (7.3575:ℝ) ≤ 20 * Real.exp (-1) ∧
      20 * Real.exp (-1) < 7.3576 ∧ |20 * Real.exp (-1) - 7.36| ≤ 0.005 ∧
      ∀ t, HasDerivAt c₃₂ (10 * Real.exp (-0.5 * t) + 10 * t * (-0.5) * Real.exp (-0.5 * t)) t := by
  have e1 := Real.exp_one_gt_d9; have e2 := Real.exp_one_lt_d9; have em : Real.exp (-1) = 1 / Real.exp 1 := by rw [Real.exp_neg, one_div]
  have epos : 0 < Real.exp 1 := Real.exp_pos 1; have v1 : (7.3575:ℝ) ≤ 20 * Real.exp (-1) := by
    rw [em, mul_one_div, le_div_iff₀ epos]; nlinarith
  have v2 : 20 * Real.exp (-1) < 7.3576 := by
    rw [em, mul_one_div, div_lt_iff₀ epos]; nlinarith
  refine ⟨fun t => by ring, fun t => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩,
    fun t h => mul_pos (by positivity) (by linarith), fun t h => mul_neg_of_pos_of_neg (by positivity)
      (by linarith), fun t => ?_, by unfold c₃₂; norm_num, v1, v2, blizu (by linarith) (by linarith),
      fun t => (c₃₂_odvod t).congr_deriv (by ring)⟩
  · rcases mul_eq_zero.mp h with h1 | h1 <;> [exact absurd h1 (by positivity); linarith]
  · unfold c₃₂; have h := Real.add_one_le_exp (t / 2 - 1); have hE : Real.exp (t / 2 - 1) * Real.exp (-0.5 * t) = Real.exp (-1) := by
      rw [← Real.exp_add]; congr 1; ring
    have := mul_le_mul_of_nonneg_right h (Real.exp_pos (-0.5 * t)).le; rw [hE] at this; rw [show (-0.5:ℝ) * 2 = -1 by norm_num]; nlinarith
/-- Naloga 32 b): `c(7) = 70e^(−3,5) ≈ 2,114 > 2`, `c(8) = 80e^(−4) ≈ 1,465 < 2`; za `t > 2` funkcija pada;
`c(7,5) ≈ 1,764 < 2`, `c(7,25) ≈ 1,932 < 2`; koncentracija pade pod `2 mg/l` natanko enkrat za `t ≥ 2`, in sicer med `7` in `7,25` ure.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-b
besedilo: »b) Za $t > 2$ funkcija pada. $c(7) = 70e^{-3{,}5} \approx 2{,}114 > 2$ in $c(8) = 80e^{-4} \approx 1{,}465 < 2$. Funkcija $c(t) - 2$ je zvezna in na krajiščih $[7, 8]$ zamenja predznak, zato ima vmes ničlo (zvezne funkcije in bisekcija). 5. b) $c(7{,}5) \approx 1{,}764 < 2$, zato ničla leži na $[7; 7{,}5]$. $c(7{,}25) \approx 1{,}932 < 2$, zato ničla leži na $[7; 7{,}25]$.« -/
theorem naloga32_b : |c₃₂ 7 - 2.114| ≤ 0.0005 ∧ |c₃₂ 8 - 1.465| ≤ 0.0005 ∧ |c₃₂ 7.5 - 1.764| ≤ 0.0005 ∧
      |c₃₂ 7.25 - 1.932| ≤ 0.0005 ∧ 2 < c₃₂ 7 ∧ c₃₂ 8 < 2 ∧ c₃₂ 7.5 < 2 ∧ c₃₂ 7.25 < 2 ∧
      StrictAntiOn c₃₂ (Ici 2) ∧ ∃ t ∈ Ioo (7:ℝ) 7.25, c₃₂ t = 2 ∧ ∀ s ∈ Ici (2:ℝ), c₃₂ s = 2 → s = t := by
  obtain ⟨x1, x2⟩ := ocena_exp 3.5 2 7 (by norm_num) (by norm_num) 33.115 33.116 (by norm_num)
    (by norm_num) (by norm_num)
  obtain ⟨y1, y2⟩ := ocena_exp 4 1 4 (by norm_num) (by norm_num) 54.598 54.599 (by norm_num)
    (by norm_num) (by norm_num)
  obtain ⟨z1, z2⟩ := ocena_exp 3.75 4 15 (by norm_num) (by norm_num) 42.52 42.522 (by norm_num)
    (by norm_num) (by norm_num)
  obtain ⟨w1, w2⟩ := ocena_exp 3.625 8 29 (by norm_num) (by norm_num) 37.524 37.526 (by norm_num)
    (by norm_num) (by norm_num)
  have ev : ∀ t r : ℝ, -0.5 * t = -r → c₃₂ t = 10 * t / Real.exp r := by
    intro t r h; unfold c₃₂; rw [h, Real.exp_neg]; field_simp
  have c7 : c₃₂ 7 = 70 / Real.exp 3.5 := by rw [ev 7 3.5 (by norm_num)]; norm_num
  have c8 : c₃₂ 8 = 80 / Real.exp 4 := by rw [ev 8 4 (by norm_num)]; norm_num
  have c75 : c₃₂ 7.5 = 75 / Real.exp 3.75 := by rw [ev 7.5 3.75 (by norm_num)]; norm_num
  have c725 : c₃₂ 7.25 = 72.5 / Real.exp 3.625 := by rw [ev 7.25 3.625 (by norm_num)]; norm_num
  have p1 := Real.exp_pos 3.5; have p2 := Real.exp_pos 4; have p3 := Real.exp_pos 3.75; have p4 := Real.exp_pos 3.625
  have b7 : (2.1135:ℝ) ≤ c₃₂ 7 ∧ c₃₂ 7 ≤ 2.1145 := by
    rw [c7, le_div_iff₀ p1, div_le_iff₀ p1]; constructor <;> nlinarith
  have b8 : (1.4645:ℝ) ≤ c₃₂ 8 ∧ c₃₂ 8 ≤ 1.4655 := by
    rw [c8, le_div_iff₀ p2, div_le_iff₀ p2]; constructor <;> nlinarith
  have b75 : (1.7635:ℝ) ≤ c₃₂ 7.5 ∧ c₃₂ 7.5 ≤ 1.7645 := by
    rw [c75, le_div_iff₀ p3, div_le_iff₀ p3]; constructor <;> nlinarith
  have b725 : (1.9315:ℝ) ≤ c₃₂ 7.25 ∧ c₃₂ 7.25 ≤ 1.9325 := by
    rw [c725, le_div_iff₀ p4, div_le_iff₀ p4]; constructor <;> nlinarith
  have hc : Continuous c₃₂ := by unfold c₃₂; fun_prop
  have anti : StrictAntiOn c₃₂ (Ici 2) := by
    apply strictAntiOn_of_deriv_neg (convex_Ici 2) hc.continuousOn; intro x hx; rw [interior_Ici] at hx; rw [(c₃₂_odvod x).deriv]
    exact mul_neg_of_pos_of_neg (by positivity) (by linarith [mem_Ioi.mp hx])
  obtain ⟨t, ht, hct⟩ := intermediate_value_Ioo' (show (7:ℝ) ≤ 7.25 by norm_num) hc.continuousOn
    (show (2:ℝ) ∈ Ioo (c₃₂ 7.25) (c₃₂ 7) from ⟨by linarith [b725.2], by linarith [b7.1]⟩)
  refine ⟨blizu (by linarith) (by linarith), blizu (by linarith) (by linarith),
    blizu (by linarith) (by linarith), blizu (by linarith) (by linarith), by linarith, by linarith,
    by linarith, by linarith, anti, t, ht, hct, fun s hs hcs => ?_⟩
  have ht2 : t ∈ Ici (2:ℝ) := by simp only [mem_Ici]; linarith [ht.1]
  exact anti.injOn hs ht2 (hcs.trans hct.symm)
/-- Naloga 32 c): per partes `∫ t e^(−0,5t) dt = −2t e^(−0,5t) − 4e^(−0,5t) + C`;
`∫₀⁶ t e^(−0,5t) dt = −16e^(−3) + 4 = 3,2034…`; `c̄ = (1/6)·10·3,2034… = 5,3390… ≈ 5,34 mg/l`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-c
besedilo: »c) Per partes z $u = t$, $dv = e^{-0{,}5t}\,dt$, $v = -2e^{-0{,}5t}$: $\int t e^{-0{,}5t}\,dt = -2te^{-0{,}5t} + 2\int e^{-0{,}5t}\,dt = -2te^{-0{,}5t} - 4e^{-0{,}5t} + C$ (integracija per partes). 7. c) $\int_0^6 t e^{-0{,}5t}\,dt = \left[-2te^{-0{,}5t} - 4e^{-0{,}5t}\right]_0^6 = -16e^{-3} + 4 = 3{,}2034\ldots$ (določeni integral). 8. c) $\bar c = \dfrac{1}{6} \cdot 10 \cdot 3{,}2034\ldots = 5{,}3390\ldots \approx 5{,}34\,\text{mg/l}$.« -/
theorem naloga32_c : (∀ t, HasDerivAt (fun t => -2 * t * Real.exp (-0.5 * t) - 4 * Real.exp (-0.5 * t)) (t * Real.exp (-0.5 * t)) t) ∧
      ∫ t in (0:ℝ)..6, t * Real.exp (-0.5 * t) = -16 * Real.exp (-3) + 4 ∧
      (3.2034:ℝ) ≤ -16 * Real.exp (-3) + 4 ∧ -16 * Real.exp (-3) + 4 < 3.2035 ∧
      1 / 6 * ∫ t in (0:ℝ)..6, c₃₂ t = 1 / 6 * 10 * (-16 * Real.exp (-3) + 4) ∧
      (5.3390:ℝ) ≤ 1 / 6 * 10 * (-16 * Real.exp (-3) + 4) ∧ 1 / 6 * 10 * (-16 * Real.exp (-3) + 4) < 5.3391 ∧
      |1 / 6 * 10 * (-16 * Real.exp (-3) + 4) - 5.34| ≤ 0.005 := by
  have hF : ∀ t, HasDerivAt (fun t => -2 * t * Real.exp (-0.5 * t) - 4 * Real.exp (-0.5 * t))
      (t * Real.exp (-0.5 * t)) t := by
    intro t; have hE := ((hasDerivAt_id' t).const_mul (-0.5)).exp
    exact ((((hasDerivAt_id' t).const_mul (-2)).mul hE).sub (hE.const_mul 4)).congr_deriv (by ring)
  have hI : ∫ t in (0:ℝ)..6, t * Real.exp (-0.5 * t) = -16 * Real.exp (-3) + 4 := by
    rw [newton_leibniz _ _ 0 6 hF (by fun_prop)]; norm_num; ring
  have e1 := Real.exp_one_gt_d9; have e2 := Real.exp_one_lt_d9; have e3 : Real.exp (-3) = 1 / Real.exp 1 ^ 3 := by
    rw [Real.exp_neg, show (3:ℝ) = (3:ℕ) * 1 by norm_num, Real.exp_nat_mul, one_div]
  have ep : 0 < Real.exp 1 ^ 3 := by positivity
  have q1 : (20.0855369:ℝ) < Real.exp 1 ^ 3 := by nlinarith [pow_lt_pow_left₀ e1 (by norm_num) (show 3 ≠ 0 by norm_num)]
  have q2 : Real.exp 1 ^ 3 < 20.0855370 := by
    nlinarith [pow_lt_pow_left₀ e2 (Real.exp_pos 1).le (show 3 ≠ 0 by norm_num)]
  have m1 : 16 * Real.exp (-3) < 16 / 20.0855369 := by
    rw [e3]; rw [mul_one_div]; exact div_lt_div_of_pos_left (by norm_num) (by norm_num) q1
  have m2 : 16 / 20.0855370 < 16 * Real.exp (-3) := by
    rw [e3]; rw [mul_one_div]; exact div_lt_div_of_pos_left (by norm_num) ep q2
  have hc : ∫ t in (0:ℝ)..6, c₃₂ t = 10 * ∫ t in (0:ℝ)..6, t * Real.exp (-0.5 * t) := by
    rw [← intervalIntegral.integral_const_mul]
    congr 1; ext t; unfold c₃₂; ring
  refine ⟨hF, hI, by norm_num at m1 m2 ⊢; linarith, by norm_num at m1 m2 ⊢; linarith,
    by rw [hc, hI]; ring, by norm_num at m1 m2 ⊢; linarith, by norm_num at m1 m2 ⊢; linarith,
    blizu (by norm_num at m1 m2 ⊢; linarith) (by norm_num at m1 m2 ⊢; linarith)⟩
/-- Naloga 32 a), korak 1.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k1
besedilo: »a) Odvod produkta: $c'(t) = 10e^{-0{,}5t} + 10t \cdot (-0{,}5)e^{-0{,}5t} = 10e^{-0{,}5t}(1 - 0{,}5t)$« -/
theorem naloga32_k1 (t : ℝ) : HasDerivAt c₃₂ (10 * exp (-0.5 * t) + 10 * t * (-0.5) * exp (-0.5 * t)) t ∧
    10 * exp (-0.5 * t) + 10 * t * (-0.5) * exp (-0.5 * t) = 10 * exp (-0.5 * t) * (1 - 0.5 * t) :=
  ⟨(c₃₂_odvod t).congr_deriv (naloga32_a.1 t).symm, naloga32_a.1 t⟩
/-- Naloga 32 a), korak 2: ničla in predznak odvoda; največja vrednost je pri `t = 2`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k2
besedilo: »a) Ker je $e^{-0{,}5t} > 0$, je $c'(t) = 0$ natanko pri $t = 2$. Za $t < 2$ je $c'(t) > 0$, za $t > 2$ je $c'(t) < 0$, zato je pri $t = 2$ maksimum.« -/
theorem naloga32_k2 : (∀ t : ℝ, 0 < exp (-0.5 * t)) ∧ (∀ t : ℝ, deriv c₃₂ t = 0 ↔ t = 2) ∧
    {t | 0 < deriv c₃₂ t} = Iio 2 ∧ {t | deriv c₃₂ t < 0} = Ioi 2 ∧ ∀ t, c₃₂ t ≤ c₃₂ 2 := by
  have e : ∀ t : ℝ, 0 < exp (-0.5 * t) := fun t => Real.exp_pos _; have d := fun t => (c₃₂_odvod t).deriv; simp only [d]
  refine ⟨e, naloga32_a.2.1, Set.ext fun t => ⟨fun h => ?_, naloga32_a.2.2.1 t⟩, Set.ext fun t => ⟨fun h => ?_,
    naloga32_a.2.2.2.1 t⟩, naloga32_a.2.2.2.2.1⟩
  · have := pos_of_mul_pos_right (show 0 < 10 * exp (-0.5 * t) * (1 - 0.5 * t) from h) (by positivity)
    show t < 2; linarith
  · have := neg_of_mul_neg_right (show 10 * exp (-0.5 * t) * (1 - 0.5 * t) < 0 from h) (by positivity)
    show 2 < t; linarith
/-- Naloga 32 a), korak 3.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k3
besedilo: »a) $c(2) = 20e^{-1} = 7{,}3575\ldots \approx 7{,}36\,\text{mg/l}$.« -/
theorem naloga32_k3 : c₃₂ 2 = 20 * exp (-1) ∧ (7.3575:ℝ) ≤ 20 * exp (-1) ∧ 20 * exp (-1) < 7.3576 ∧
    |20 * exp (-1) - 7.36| ≤ 0.005 :=
  have h := naloga32_a.2.2.2.2.2; ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩
/-- Naloga 32 b), korak 4: padanje, vrednosti na krajiščih in ničla funkcije `c(t) − 2` na `(7, 8)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k4
besedilo: »b) Za $t > 2$ funkcija pada. $c(7) = 70e^{-3{,}5} \approx 2{,}114 > 2$ in $c(8) = 80e^{-4} \approx 1{,}465 < 2$. Funkcija $c(t) - 2$ je zvezna in na krajiščih $[7, 8]$ zamenja predznak, zato ima vmes ničlo« -/
theorem naloga32_k4 : StrictAntiOn c₃₂ (Ici 2) ∧ (c₃₂ 7 = 70 * exp (-3.5) ∧ |c₃₂ 7 - 2.114| ≤ 0.0005 ∧ 2 < c₃₂ 7) ∧
    (c₃₂ 8 = 80 * exp (-4) ∧ |c₃₂ 8 - 1.465| ≤ 0.0005 ∧ c₃₂ 8 < 2) ∧ ContinuousOn (fun t => c₃₂ t - 2) (Icc 7 8) ∧
    ∃ t ∈ Ioo (7:ℝ) 8, c₃₂ t - 2 = 0 := by
  obtain ⟨h7, h8, -, -, g7, g8, -, -, anti, t, ht, e, -⟩ := naloga32_b
  exact ⟨anti, ⟨by unfold c₃₂; norm_num, h7, g7⟩, ⟨by unfold c₃₂; norm_num, h8, g8⟩, by unfold c₃₂; fun_prop,
    t, ⟨ht.1, by linarith [ht.2]⟩, by linarith⟩
/-- Naloga 32 b), korak 5: dva koraka bisekcije; ničla (edina za `t ≥ 2`) je na obeh zoženih intervalih.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k5
besedilo: »b) $c(7{,}5) \approx 1{,}764 < 2$, zato ničla leži na $[7; 7{,}5]$. $c(7{,}25) \approx 1{,}932 < 2$, zato ničla leži na $[7; 7{,}25]$.« -/
theorem naloga32_k5 : (|c₃₂ 7.5 - 1.764| ≤ 0.0005 ∧ c₃₂ 7.5 < 2) ∧ (|c₃₂ 7.25 - 1.932| ≤ 0.0005 ∧ c₃₂ 7.25 < 2) ∧
    (7 + 8 : ℝ) / 2 = 7.5 ∧ (7 + 7.5 : ℝ) / 2 = 7.25 ∧ ∃ t, {s ∈ Ici (2:ℝ) | c₃₂ s = 2} = {t} ∧ t ∈ Icc (7:ℝ) 7.5 ∧ t ∈ Icc (7:ℝ) 7.25 := by
  obtain ⟨-, -, a, b, -, -, a', b', -, t, ht, e, u⟩ := naloga32_b
  refine ⟨⟨a, a'⟩, ⟨b, b'⟩, by norm_num, by norm_num, t, Set.ext fun s => ⟨fun h => u s h.1 h.2, fun h => ?_⟩,
    ⟨ht.1.le, by linarith [ht.2]⟩, ⟨ht.1.le, ht.2.le⟩⟩
  rw [show s = t from h]; exact ⟨show (2:ℝ) ≤ t by linarith [ht.1], e⟩
/-- Naloga 32 c), korak 6: `v = −2e^(−0,5t)` ima odvod `e^(−0,5t)`; vsaka primitivna funkcija za `t·e^(−0,5t)` je
`−2te^(−0,5t) − 4e^(−0,5t) + C`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k6
besedilo: »c) Per partes z $u = t$, $dv = e^{-0{,}5t}\,dt$, $v = -2e^{-0{,}5t}$: $\int t e^{-0{,}5t}\,dt = -2te^{-0{,}5t} + 2\int e^{-0{,}5t}\,dt = -2te^{-0{,}5t} - 4e^{-0{,}5t} + C$« -/
theorem naloga32_k6 : (∀ t : ℝ, HasDerivAt (fun t => -2 * exp (-0.5 * t)) (exp (-0.5 * t)) t) ∧
    (∀ t : ℝ, HasDerivAt (fun t => -2 * t * exp (-0.5 * t)) (t * exp (-0.5 * t) - 2 * exp (-0.5 * t)) t) ∧
    ∀ G : ℝ → ℝ, (∀ t, HasDerivAt G (t * exp (-0.5 * t)) t) ↔ ∃ C, ∀ t, G t = -2 * t * exp (-0.5 * t) - 4 * exp (-0.5 * t) + C := by
  have e : ∀ t : ℝ, HasDerivAt (fun t => exp (-0.5 * t)) (exp (-0.5 * t) * (-0.5)) t := fun t =>
    ((hasDerivAt_id' t).const_mul (-0.5)).exp.congr_deriv (by ring)
  refine ⟨fun t => ((e t).const_mul (-2)).congr_deriv (by ring), fun t =>
    (((hasDerivAt_id' t).const_mul (-2)).mul (e t)).congr_deriv (by ring), fun G => ⟨fun h => ?_, ?_⟩⟩
  · set F : ℝ → ℝ := fun t => -2 * t * exp (-0.5 * t) - 4 * exp (-0.5 * t) with hF
    have d : ∀ t, HasDerivAt (fun t => G t - F t) 0 t := fun t => ((h t).sub (naloga32_c.1 t)).congr_deriv (sub_self _)
    have c := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) fun t => (d t).deriv
    exact ⟨G 0 - F 0, fun t => sub_eq_iff_eq_add'.mp (c t 0)⟩
  · rintro ⟨C, h⟩ t; rw [show G = fun t => _ from funext h]; exact (naloga32_c.1 t).add_const C
/-- Naloga 32 c), korak 7.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k7
besedilo: »c) $\int_0^6 t e^{-0{,}5t}\,dt = \left[-2te^{-0{,}5t} - 4e^{-0{,}5t}\right]_0^6 = -16e^{-3} + 4 = 3{,}2034\ldots$« -/
theorem naloga32_k7 : ∫ t in (0:ℝ)..6, t * exp (-0.5 * t) =
      (-2 * 6 * exp (-0.5 * 6) - 4 * exp (-0.5 * 6)) - (-2 * 0 * exp (-0.5 * 0) - 4 * exp (-0.5 * 0)) ∧
    ∫ t in (0:ℝ)..6, t * exp (-0.5 * t) = -16 * exp (-3) + 4 ∧ (3.2034:ℝ) ≤ -16 * exp (-3) + 4 ∧ -16 * exp (-3) + 4 < 3.2035 := by
  have h := naloga32_c.2; refine ⟨?_, h.1, h.2.1, h.2.2.1⟩; rw [h.1, show (-0.5:ℝ) * 6 = -3 by norm_num, show (-0.5:ℝ) * 0 = 0 by norm_num,
    Real.exp_zero]; ring
/-- Naloga 32 c), korak 8: povprečna koncentracija `1/6·∫₀⁶ c(t) dt`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-k8
besedilo: »c) $\bar c = \dfrac{1}{6} \cdot 10 \cdot 3{,}2034\ldots = 5{,}3390\ldots \approx 5{,}34\,\text{mg/l}$.« -/
theorem naloga32_k8 : 1 / 6 * ∫ t in (0:ℝ)..6, c₃₂ t = 1 / 6 * 10 * (-16 * exp (-3) + 4) ∧
    (5.3390:ℝ) ≤ 1 / 6 * ∫ t in (0:ℝ)..6, c₃₂ t ∧ 1 / 6 * ∫ t in (0:ℝ)..6, c₃₂ t < 5.3391 ∧
    |1 / 6 * (∫ t in (0:ℝ)..6, c₃₂ t) - 5.34| ≤ 0.005 := by
  have h := naloga32_c.2.2.2.2; rw [h.1]; exact ⟨rfl, h.2⟩
/-- Naloga 32, odgovor.
trditev: MAT-SS-4/vadbena-maturitetna-pola#naloga32-odgovor
besedilo: »Odgovor: a) največja koncentracija je $2$ uri po zaužitju in znaša približno $7{,}36\,\text{mg/l}$; b) koncentracija pade pod $2\,\text{mg/l}$ med $7$ in $7{,}25$ ure po zaužitju; c) povprečna koncentracija v prvih šestih urah je približno $5{,}34\,\text{mg/l}$.« -/
theorem naloga32_odgovor : (∀ t, c₃₂ t ≤ c₃₂ 2) ∧ |c₃₂ 2 - 7.36| ≤ 0.005 ∧
    (∃ t ∈ Ioo (7:ℝ) 7.25, c₃₂ t = 2 ∧ Ioi t ⊆ {s | c₃₂ s < 2} ∧ Ico 2 t ⊆ {s | 2 < c₃₂ s}) ∧
    |1 / 6 * (∫ t in (0:ℝ)..6, c₃₂ t) - 5.34| ≤ 0.005 := by
  obtain ⟨-, -, -, -, -, -, -, -, anti, t, ht, e, -⟩ := naloga32_b; have t2 : t ∈ Ici (2:ℝ) := show (2:ℝ) ≤ t by linarith [ht.1]
  refine ⟨naloga32_a.2.2.2.2.1, by rw [naloga32_k3.1]; exact naloga32_k3.2.2.2, ⟨t, ht, e, fun s hs => ?_, fun s hs => ?_⟩,
    naloga32_k8.2.2.2⟩
  · exact (anti t2 (le_trans t2 (le_of_lt hs) : (2:ℝ) ≤ s) hs).trans_eq e
  · exact e.symm.trans_lt (anti hs.1 t2 hs.2)

/-! ## Ustna vprašanja -/
/-- Ustno vprašanje 1: za `a > 0`, `a ≠ 1`, `x > 0` je `log_a x = y` ⇔ `aʸ = x`; potenca s pozitivno osnovo
je pozitivna, zato nobena potenca ni enaka `x ≤ 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#ustno1
besedilo: »Za $a > 0$, $a \neq 1$ in $x > 0$ je $\log_a x$ tisti eksponent $y$, za katerega velja $a^y = x$. Potenca $a^y$ s pozitivno osnovo je pozitivna za vsak realni $y$, zato nobena potenca ni enaka negativnemu številu ali $0$.« -/
theorem ustno1 (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (∀ x y : ℝ, 0 < x → (Real.logb a x = y ↔ a ^ y = x)) ∧ (∀ y : ℝ, 0 < a ^ y) ∧
      ∀ x : ℝ, x ≤ 0 → ¬ ∃ y : ℝ, a ^ y = x :=
  ⟨fun x y hx => Real.logb_eq_iff_rpow_eq ha ha1 hx, fun y => Real.rpow_pos_of_pos ha y,
    fun x hx ⟨y, hy⟩ => by have := Real.rpow_pos_of_pos ha y; linarith⟩
example := ustno1 2 (by norm_num) (by norm_num)
/-- Ustno vprašanje 2 v splošni obliki: za polinoma `P`, `Q` je pri manjši stopnji števca
`P(x)/Q(x) → 0` (asimptota `y = 0`), pri enakih stopnjah `P(x)/Q(x) → a/b` (vodilna koeficienta), pri večji
stopnji števca pa `|P(x)/Q(x)| → ∞` (vodoravne asimptote ni); vse za `x → ∞` in `x → −∞`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#ustno2
besedilo: »Če je stopnja števca manjša od stopnje imenovalca, je vodoravna asimptota $y = 0$. Če sta stopnji enaki, je asimptota $y = \frac{a}{b}$, kjer sta $a$ in $b$ vodilna koeficienta števca in imenovalca. Če je stopnja števca večja, vodoravne asimptote ni« -/
theorem ustno2 (P Q : Polynomial ℝ) : (P.degree < Q.degree → Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 0) ∧
      Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 0)) ∧ (P.degree = Q.degree →
      Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 (P.leadingCoeff / Q.leadingCoeff)) ∧
      Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 (P.leadingCoeff / Q.leadingCoeff))) ∧
    (Q.degree < P.degree → Q ≠ 0 → Tendsto (fun x => |P.eval x / Q.eval x|) atTop atTop ∧
      Tendsto (fun x => |P.eval x / Q.eval x|) atBot atTop) :=
  ⟨fun h => ⟨Polynomial.div_tendsto_atTop_zero_of_degree_lt h, Polynomial.div_tendsto_atBot_zero_of_degree_lt h⟩,
    fun h => ⟨Polynomial.div_tendsto_atTop_leadingCoeff_div_of_degree_eq h, Polynomial.div_tendsto_atBot_leadingCoeff_div_of_degree_eq h⟩,
    fun h hQ => ⟨Polynomial.abs_div_tendsto_atTop_atTop_of_degree_gt h hQ, Polynomial.abs_div_tendsto_atBot_atTop_of_degree_gt h hQ⟩⟩
/-- Ustno vprašanje 2: če je stopnja števca za `1` večja, je asimptota poševna premica `y = kx + n`, `k ≠ 0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#ustno2-posevna
besedilo: »pri stopnji, večji za $1$, je asimptota poševna premica« -/
theorem ustno2_posevna (P Q : Polynomial ℝ) (hQ : Q ≠ 0) (h : P.degree = Q.degree + 1) :
    ∃ k n : ℝ, k ≠ 0 ∧ Tendsto (fun x => P.eval x / Q.eval x - (k * x + n)) atTop (𝓝 0) ∧
      Tendsto (fun x => P.eval x / Q.eval x - (k * x + n)) atBot (𝓝 0) := by
  have hle : Q.degree ≤ P.degree := by
    rw [h, Polynomial.degree_eq_natDegree hQ]; exact_mod_cast Nat.le_succ _
  have hd : (P / Q).degree = 1 := by
    have := Polynomial.degree_add_div hQ hle; rw [h, Polynomial.degree_eq_natDegree hQ] at this
    exact WithBot.add_left_cancel (by simp) this
  have hD := Polynomial.eq_X_add_C_of_degree_le_one hd.le; have k0 : (P / Q).coeff 1 ≠ 0 := by
    have := Polynomial.coeff_natDegree (p := P / Q); rw [Polynomial.natDegree_eq_of_degree_eq_some (n := 1) hd] at this
    rw [this]; exact Polynomial.leadingCoeff_ne_zero.mpr fun e => by simp [e] at hd
  have fin : {x | Q.eval x = 0}.Finite := Polynomial.finite_setOfPred_isRoot hQ; have key : ∀ x, Q.eval x ≠ 0 → (P % Q).eval x / Q.eval x =
      P.eval x / Q.eval x - ((P / Q).coeff 1 * x + (P / Q).coeff 0) := fun x hx => by
    have e := congrArg (Polynomial.eval x) (EuclideanDomain.div_add_mod P Q); have f := congrArg (Polynomial.eval x) hD
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X] at e f
    rw [← f, eq_sub_iff_add_eq, div_add' _ _ _ hx, ← e]; ring
  have r := Polynomial.degree_mod_lt P hQ
  refine ⟨(P / Q).coeff 1, (P / Q).coeff 0, k0, (Polynomial.div_tendsto_atTop_zero_of_degree_lt r).congr' ?_,
    (Polynomial.div_tendsto_atBot_zero_of_degree_lt r).congr' ?_⟩
  · filter_upwards [atTop_le_cofinite fin.compl_mem_cofinite] with x hx using key x hx
  · filter_upwards [atBot_le_cofinite fin.compl_mem_cofinite] with x hx using key x hx
example := ustno2_posevna Polynomial.X 1 one_ne_zero (by simp)
/-- Ustno vprašanje 2: funkcija `x/(x² + 1)` ima vodoravno asimptoto `y = 0` in jo pri `x = 0` seka.
trditev: MAT-SS-4/vadbena-maturitetna-pola#ustno2-seka
besedilo: »Graf vodoravno asimptoto lahko tudi seka« -/
theorem ustno2_seka : Tendsto (fun x : ℝ => x / (x ^ 2 + 1)) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => x / (x ^ 2 + 1)) atBot (𝓝 0) ∧ {x : ℝ | x / (x ^ 2 + 1) = 0} = {0} := by
  have h := (ustno2 .X (.X ^ 2 + .C 1)).1 (by
    rw [Polynomial.degree_X_pow_add_C two_pos, Polynomial.degree_X]; exact_mod_cast one_lt_two)
  simp only [Polynomial.eval_X, Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_C] at h; refine ⟨h.1, h.2, Set.ext fun x => ?_⟩
  simp only [Set.mem_ofPred_eq, mem_singleton_iff, div_eq_zero_iff]; exact or_iff_left (by positivity)
/-- Ustno vprašanje 3: istoležna člena `aᵢ + aₙ₋₁₋ᵢ = a₁ + aₙ`, zato `2Sₙ = n(a₁ + aₙ)`, `Sₙ = n/2·(a₁ + aₙ) = n/2·(2a₁ + (n − 1)d)`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#ustno3
besedilo: »Seštejemo istoležne člene: vsak par ima vsoto $a_1 + a_n$, ker se en člen poveča za $d$, ko se drugi zmanjša za $d$. Parov je $n$, zato $2S_n = n(a_1 + a_n)$ in $S_n = \frac{n}{2}(a_1 + a_n)$. Z $a_n = a_1 + (n - 1)d$ dobimo še $S_n = \frac{n}{2}\big(2a_1 + (n - 1)d\big)$.« -/
theorem ustno3 (a₁ d : ℝ) (n : ℕ) : (∀ i : ℕ, i < n → (a₁ + i * d) + (a₁ + ((n - 1 - i : ℕ) : ℝ) * d) = a₁ + (a₁ + ((n:ℝ) - 1) * d)) ∧
      2 * ∑ i ∈ Finset.range n, (a₁ + i * d) = n * (a₁ + (a₁ + ((n:ℝ) - 1) * d)) ∧
      ∑ i ∈ Finset.range n, (a₁ + i * d) = n / 2 * (2 * a₁ + ((n:ℝ) - 1) * d) := by
  have hs : ∑ i ∈ Finset.range n, (a₁ + i * d) = n / 2 * (2 * a₁ + ((n:ℝ) - 1) * d) := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring
  refine ⟨fun i hi => ?_, by rw [hs]; ring, hs⟩
  rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]
  push_cast; ring

/-! ## Drugače in Preveri se -/
/-- Drugače, korak za korakom: `40 + 20 = 60`; `90 − 5 − 10 = 75`; `75 : 60 = 1,25`; `40·1,25 = 50`,
`20·1,25 = 25`, `10·1,25 = 12,5`, dvojni čas `2·12,5 = 25`; Preveri se 2: `60 : 75 = 0,8` (točke na minuto).
trditev: MAT-SS-4/vadbena-maturitetna-pola#nacrt
besedilo: »Točke: šest krajših strukturiranih nalog prinese $40$ točk, dve dolgi $20$, skupaj $60$. 2. Čas za reševanje: od $90$ minut odšteješ $5$ za pregled in $10$ za preverjanje, ostane $75$ minut. 3. Minut na točko: $75 : 60 = 1{,}25$. 4. Krajše strukturirane naloge: $40 \cdot 1{,}25 = 50$ minut, dve dolgi nalogi $20 \cdot 1{,}25 = 25$ minut. 5. Ena dolga naloga z $10$ točkami ima $10 \cdot 1{,}25 = 12{,}5$ minute. 6. Pravilo preskoka: ko ta naloga preseže dvojni čas, torej $25$ minut, jo označiš in greš naprej.« -/
theorem nacrt : 40 + 20 = 60 ∧ 90 - 5 - 10 = 75 ∧ (75:ℝ) / 60 = 1.25 ∧ (40:ℝ) * 1.25 = 50 ∧ (20:ℝ) * 1.25 = 25 ∧
      (10:ℝ) * 1.25 = 12.5 ∧ (2:ℝ) * 12.5 = 25 ∧ (60:ℝ) / 75 = 0.8 := by norm_num
/-- Drugače, korak 3.
trditev: MAT-SS-4/vadbena-maturitetna-pola#nacrt-k3
besedilo: »Minut na točko: $75 : 60 = 1{,}25$.« -/
theorem nacrt_k3 : (75:ℝ) / 60 = 1.25 := nacrt.2.2.1
/-- Drugače, korak 4; časa skupaj porabita vseh `75` minut.
trditev: MAT-SS-4/vadbena-maturitetna-pola#nacrt-k4
besedilo: »Krajše strukturirane naloge: $40 \cdot 1{,}25 = 50$ minut, dve dolgi nalogi $20 \cdot 1{,}25 = 25$ minut.« -/
theorem nacrt_k4 : (40:ℝ) * 1.25 = 50 ∧ (20:ℝ) * 1.25 = 25 ∧ 50 + 25 = 75 := by norm_num
/-- Drugače, korak 5.
trditev: MAT-SS-4/vadbena-maturitetna-pola#nacrt-k5
besedilo: »Ena dolga naloga z $10$ točkami ima $10 \cdot 1{,}25 = 12{,}5$ minute.« -/
theorem nacrt_k5 : (10:ℝ) * 1.25 = 12.5 := nacrt.2.2.2.2.2.1
/-- Drugače, osnovna raven: kratke naloge (skupaj `20` točk); stolpci na sliki so `5 + 25 + 50 + 10 = 90`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#nacrt-osnovna
besedilo: »$20 \cdot 1{,}25 = 25$ minut« -/
theorem nacrt_osnovna : (20:ℝ) * 1.25 = 25 ∧ 5 + 25 + 50 + 10 = 90 := by norm_num
/-- Preveri se 2: čas za reševanje, deljen s točkami.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz2
besedilo: »Za reševanje ostane $90 - 15 = 75$ minut, $75 : 60 = 1{,}25$ minute na točko.« -/
theorem kviz2 : (90:ℝ) - 15 = 75 ∧ 5 + 10 = 15 ∧ (75:ℝ) / 60 = 1.25 := by norm_num
/-- Preveri se 3: pri `x ≠ 1` velja `(x² + 2x)/(x − 1) = 3/(x − 1)` natanko za `x = −3`
(`x² + 2x − 3 = (x − 1)(x + 3)`); pri `x = −3` sta obe strani `−3/4`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz3
besedilo: »Pogoj $x \neq 1$ izloči $x = 1$; preverba za $x = -3$: obe strani sta enaki $-\frac{3}{4}$. Edina rešitev je $x = -3$.« -/
theorem kviz3 : (∀ x : ℝ, x ^ 2 + 2 * x - 3 = (x - 1) * (x + 3)) ∧ (∀ x : ℝ, (x ≠ 1 ∧ (x ^ 2 + 2 * x) / (x - 1) = 3 / (x - 1)) ↔ x = -3) ∧
      ((-3:ℝ) ^ 2 + 2 * (-3)) / (-3 - 1) = -3 / 4 ∧ (3:ℝ) / (-3 - 1) = -3 / 4 := by
  refine ⟨fun x => by ring, fun x => ⟨fun ⟨h1, h⟩ => ?_, ?_⟩, by norm_num, by norm_num⟩
  · have hd : x - 1 ≠ 0 := sub_ne_zero.mpr h1; rw [div_eq_div_iff hd hd] at h
    have : (x - 1) * ((x - 1) * (x + 3)) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h2 | h2
    · exact absurd h2 hd
    · rcases mul_eq_zero.mp h2 with h3 | h3 <;> [exact absurd h3 hd; linarith]
  · rintro rfl; norm_num
/-- Preveri se 3: za `x ≠ 1` je enačba po množenju z `x − 1` enakovredna `x² + 2x = 3`; pri `x = 1`, ki reši
pomnoženo enačbo, je imenovalec `0`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz3-mnozenje
besedilo: »Množenje z imenovalcem je pravilen korak; napaka nastane šele, ker dijak ni preveril pogoja $x \neq 1$.« -/
theorem kviz3_mnozenje : (∀ x : ℝ, x ≠ 1 → ((x ^ 2 + 2 * x) / (x - 1) = 3 / (x - 1) ↔ x ^ 2 + 2 * x = 3)) ∧
    (1:ℝ) ^ 2 + 2 * 1 = 3 ∧ (1:ℝ) - 1 = 0 := ⟨fun _ h => div_left_inj₀ (sub_ne_zero.mpr h), by norm_num, by norm_num⟩
example := kviz3_mnozenje.1 (-3) (by norm_num)
/-- Preveri se 3: razcep in obe ničli kvadratne enačbe.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz3-razcep
besedilo: »Razcep $(x - 1)(x + 3) = 0$ da ravno $1$ in $-3$; računsko je korak (3) pravilen.« -/
theorem kviz3_razcep (x : ℝ) : x ^ 2 + 2 * x - 3 = (x - 1) * (x + 3) ∧ ((x - 1) * (x + 3) = 0 ↔ x = 1 ∨ x = -3) :=
  ⟨by ring, by rw [mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]⟩
/-- Preveri se 4: po pravilu minute in pol imata nalogi z `2` točkama `1,5·2 = 3` minute, nalogi s `3`
točkami `1,5·3 = 4,5`; prekoračitve so `0`, `9,5`, `−0,5`, `2` minute, največja pri nalogi 2; `14 > 3·4,5`, dvojni čas `2·4,5 = 9`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz4
besedilo: »Naloga 2 ima po pravilu $1{,}5 \cdot 3 = 4{,}5$ minute, Luka je porabil $14$, več kot trikrat toliko. Po pravilu preskoka bi jo moral označiti že po $9$ minutah.« -/
theorem kviz4 : (1.5:ℝ) * 2 = 3 ∧ (1.5:ℝ) * 3 = 4.5 ∧ (3:ℝ) - 3 = 0 ∧ (14:ℝ) - 4.5 = 9.5 ∧ (4:ℝ) - 4.5 = -0.5 ∧
      (5:ℝ) - 3 = 2 ∧ (14:ℝ) > 3 * 4.5 ∧ (2:ℝ) * 4.5 = 9 := by norm_num
/-- Preveri se 5: `3·2^(t/5) = 48` ⇔ `2^(t/5) = 16 = 2⁴` ⇔ `t/5 = 4` ⇔ `t = 20` dni.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz5
besedilo: »Enačba $3 \cdot 2^{t/5} = 48$ da $2^{t/5} = 16 = 2^4$, torej $\frac{t}{5} = 4$ in $t = 20$ dni.« -/
theorem kviz5 : (∀ t : ℝ, 3 * (2:ℝ) ^ (t / 5) = 48 ↔ (2:ℝ) ^ (t / 5) = 16) ∧ (16:ℝ) = 2 ^ 4 ∧
      ∀ t : ℝ, 3 * (2:ℝ) ^ (t / 5) = 48 ↔ t = 20 := by
  have h1 : ∀ t : ℝ, 3 * (2:ℝ) ^ (t / 5) = 48 ↔ (2:ℝ) ^ (t / 5) = 16 := fun t => by
    constructor <;> intro h <;> linarith
  refine ⟨h1, by norm_num, fun t => ?_⟩
  rw [h1, show (16:ℝ) = 2 ^ ((4:ℕ):ℝ) by rw [rp]; norm_num]
  constructor
  · intro h; have := (Real.rpow_right_inj (by norm_num : (0:ℝ) < 2) (by norm_num)).mp h
    push_cast at this; linarith
  · rintro rfl; norm_num
/-- Pomožna trditev za napačni poti: enačba velja le pri `t = 20`, zato `4` in `80` nista rešitvi.
pomozno – za napačna odgovora pri nalogi o algah -/
theorem alge_ne (t : ℝ) (h : t ≠ 20) : 3 * (2:ℝ) ^ (t / 5) ≠ 48 := fun e => h ((kviz5.2.2 t).mp e)
/-- Preveri se 5, napačna pot `4`: `4` je število podvojitev, ne dni (`4·5 = 20`).
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz5-podvojitve
besedilo: »To je število podvojitev ($2^4 = 16$); vsaka traja $5$ dni.« -/
theorem kviz5_podvojitve : (2:ℝ) ^ 4 = 16 ∧ 3 * (2:ℝ) ^ 4 = 48 ∧ 4 * 5 = 20 ∧ 3 * (2:ℝ) ^ ((4:ℝ) / 5) ≠ 48 :=
  ⟨by norm_num, by norm_num, rfl, alge_ne 4 (by norm_num)⟩
/-- Preveri se 5, napačna pot `80 = 16·5`: podvojitve so `4`, ne `16`.
trditev: MAT-SS-4/vadbena-maturitetna-pola#kviz5-faktor
besedilo: »Pomnožil si faktor $16$ s $5$; podvojitev je samo $4$, ker je $2^4 = 16$.« -/
theorem kviz5_faktor : 16 * 5 = 80 ∧ 3 * (2:ℝ) ^ ((80:ℝ) / 5) ≠ 48 ∧ (2:ℝ) ^ 4 = 16 ∧ ∀ n : ℕ, 2 ^ n = 16 ↔ n = 4 :=
  ⟨rfl, alge_ne 80 (by norm_num), by norm_num, fun n => ⟨fun h => Nat.pow_right_injective le_rfl
    (h.trans (by norm_num : 16 = 2 ^ 4)), fun h => by rw [h]; rfl⟩⟩

/-! ## Primeri izpolnljivosti: izreki s predpostavkami, uporabljeni na konkretnih vrednostih -/
example := blizu (x := 1) (v := 1) (e := 0.5) (by norm_num) (by norm_num)
example := koren_meje 2 4 1 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := koren2 4 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := ocena_exp 1 1 1 one_ne_zero (by norm_num) 2 3 (by norm_num) (by norm_num) (by norm_num)
example := log_meje 0 1 (by norm_num) 0 0 (by norm_num) (by norm_num)
example := newton_leibniz (fun x => x) (fun _ => 1) 0 1 (fun x => hasDerivAt_id' x) continuous_const
example := uganka.2.2.2.2.2 {0, 1, 3} (by decide)
example := naloga9_a.2.2 0 (by norm_num)
example := naloga10_b.2.2 0 (by norm_num)
example := naloga16_meje.2.2 1 le_rfl
example := uganka.2.2.2.2.1 0 (by decide)
example := primer2_b.2.2.1 0 (by norm_num)
example := (naloga5 1 3).1 (by norm_num)
example := naloga7.1 1 (by norm_num) (by norm_num)
example := naloga9_b.1 6 (by norm_num)
example := naloga10_a.2.1 1 (by norm_num)
example := naloga10_c.1 4 (by norm_num)
example := naloga11_vrsta.1 (-2) (by norm_num)
example := naloga15_a.2 0 (by constructor <;> positivity)
example := naloga16_limita.1 1 (by norm_num)
example := naloga19_b.1 1 2 (by norm_num) (by norm_num)
example := (naloga21 (10 * Real.sin (20 * (π / 180))) 0).2.1 (by ring)
example := naloga27.2.2.2.2.1 0 (by constructor <;> norm_num)
example := naloga29_ab.2.1 16 12 (by norm_num)
example := naloga32_a.2.2.1 1 (by norm_num)
example := (ustno2 1 Polynomial.X).1 (by simp)
example := (ustno2 Polynomial.X Polynomial.X).2.1 rfl
example := (ustno2 Polynomial.X 1).2.2 (by simp) one_ne_zero
example := (ustno3 1 2 3).1 0 (by norm_num)

end Evklid.Lekcije.MAT_SS_4.VadbenaMaturitetnaPola
