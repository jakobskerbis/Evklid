/-
vir: content/lessons/MAT-SS-3/polinomi.md
sha256: 81832abe76cf25ba26778308560081dfb6d5437e09b9161fe489fd4593b676ea
Model: polinom je element ℝ[X] (ℤ[X], ℂ[X]), njegova vrednost p(a) je `eval a p`. Deljenje vodilnih členov »a : b = c« je zapisano kot
a = b·c v ℝ[X]. Hornerjeva shema za poljubno stopnjo: zgornja vrstica je zaporedje c₀, c₁, … (od najvišje potence), spodnja vrstica
`spodnja a c` je b₀ = c₀, bᵢ₊₁ = bᵢ·a + cᵢ₊₁. Količnik in ostanek sta podana s `/ₘ` in `%ₘ` (deljenje z moničnim polinomom v Mathlibu);
»ničle, štete s stopnjo« so `Polynomial.roots` (večkratna množica). Škatla iz naloge 3 je kvader [x, 16 − x] × [x, 10 − x] × [0, x],
prostornina je njegova mera; enote (min, m, cm) so izpuščene. Vrstice `<<RACUN` s `/` veljajo za x ≠ 2 oz. x ≠ 3 (v Leanu je x/0 = 0).
Ni v Leanu: simulacija »Polinom in njegove ničle«, risba grafa in opis »graf seka os v teh točkah« / »pri dvojni ničli se graf osi le
dotakne« (dokazani so predznaki po intervalih); navodila (Ponovitev/Postopek, »Hornerja ne moremo uporabiti« pri delitelju x² + 1);
zgodba o teleskopu in sondi (dokazana so števila); definicija f(t) v uvodu, besedila nalog, vprašanja in ponujeni odgovori, točkovanje.
-/
module

public import Mathlib
public section
namespace Evklid.Lekcije.MAT_SS_3.Polinomi

open Polynomial
/-! ## Splošna pravila -/

/-- Bolj natančno, izrek o deljenju (in Ustno vprašanje 1): za polinoma `p` in `q ≠ 0` obstajata količnik `k` in ostanek `r` z `p = q·k
+ r`, kjer je `r = 0` ali je stopnja `r` manjša od stopnje `q`; taka `k` in `r` sta ena sama.
trditev: MAT-SS-3/polinomi#izrek-o-deljenju
besedilo: »Za polinoma $p$ in $q \ne 0$ obstajata natanko en količnik $k$ in natanko en ostanek $r$, da velja $p = q k + r$ in je $r = 0$ ali pa je stopnja $r$ manjša od stopnje $q$.« -/
theorem izrek_o_deljenju (p q : ℝ[X]) (hq : q ≠ 0) :
    (∃ k r : ℝ[X], p = q * k + r ∧ (r = 0 ∨ r.degree < q.degree)) ∧
    ∀ k r k' r' : ℝ[X], p = q * k + r → (r = 0 ∨ r.degree < q.degree) →
      p = q * k' + r' → (r' = 0 ∨ r'.degree < q.degree) → k = k' ∧ r = r' := by
  have hbot : ∀ s : ℝ[X], (s = 0 ∨ s.degree < q.degree) → s.degree < q.degree := by
    rintro s (rfl | h)
    · rw [degree_zero]; exact bot_lt_iff_ne_bot.mpr (degree_ne_bot.mpr hq)
    · exact h
  refine ⟨⟨p / q, p % q, (EuclideanDomain.div_add_mod p q).symm, Or.inr (degree_mod_lt p hq)⟩, ?_⟩
  intro k r k' r' h hr h' hr'
  have hr := hbot r hr
  have hr' := hbot r' hr'
  have h1 : q * (k - k') = r' - r := by linear_combination h' - h
  by_cases hk : k - k' = 0
  · have : r' - r = 0 := by rw [← h1, hk, mul_zero]
    exact ⟨sub_eq_zero.mp hk, (sub_eq_zero.mp this).symm⟩
  · exfalso
    have hdeg : q.degree ≤ (q * (k - k')).degree := degree_le_mul_left q hk
    have hlt : (r' - r).degree < q.degree := (degree_sub_le r' r).trans_lt (max_lt hr' hr)
    rw [h1] at hdeg
    exact absurd hdeg (not_le.mpr hlt)
/-- Predpostavke trditve `izrek_o_deljenju` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := izrek_o_deljenju (hq := (one_ne_zero : (1 : ℝ[X]) ≠ 0))

/-- Ničla `a` neničelnega polinoma odcepi faktor `x − a`, količnik ima stopnjo za ena manjšo (nad poljubnim obsegom).
pomozno -/
theorem odcep {K : Type*} [Field K] (p : K[X]) (hp : p ≠ 0) (a : K) (h : p.eval a = 0) : ∃ k : K[X], p = (X - C a) * k ∧
    k.natDegree + 1 = p.natDegree := by
  obtain ⟨k, rfl⟩ := dvd_iff_isRoot.mpr h
  have hk : k ≠ 0 := by rintro rfl; simp at hp
  exact ⟨k, rfl, by rw [natDegree_mul (X_sub_C_ne_zero a) hk, natDegree_X_sub_C, add_comm]⟩

/-- Blok 4 in Ustno vprašanje 3: ničla `a` polinoma `p ≠ 0` odcepi faktor `x − a`; količnik ima stopnjo za ena manjšo.
trditev: MAT-SS-3/polinomi#stopnja-kolicnika
besedilo: »Vsaka najdena ničla torej odcepi faktor $x - a$ in polinom zniža za eno stopnjo.« -/
theorem stopnja_kolicnika (p : ℝ[X]) (hp : p ≠ 0) (a : ℝ) (h : p.eval a = 0) : p = (X - C a) * (p /ₘ (X - C a)) ∧
    (p /ₘ (X - C a)).natDegree + 1 = p.natDegree := by
  obtain ⟨k, hk, hd⟩ := odcep p hp a h
  rw [show p /ₘ (X - C a) = k by rw [hk]; exact mul_divByMonic_cancel_left k (monic_X_sub_C a)]
  exact ⟨hk, hd⟩
/-- Predpostavke trditve `stopnja_kolicnika` se dajo izpolniti (p = x² − 1, a = 1). -/
example := stopnja_kolicnika (X ^ 2 - C 1) (X_pow_sub_C_ne_zero (by norm_num) 1) 1 (by simp)

/-- Blok 4 in Bolj natančno, izrek o ostanku: pri deljenju z `x − a` je ostanek število `p(a)`, torej `p(x) = (x − a)·k(x) + p(a)`.
trditev: MAT-SS-3/polinomi#izrek-o-ostanku
besedilo: »Pri deljenju z $x - a$ je ostanek število in velja $$p(x) = (x - a)\,k(x) + r, \qquad r = p(a).$$« -/
theorem izrek_o_ostanku (p : ℝ[X]) (a : ℝ) : p %ₘ (X - C a) = C (p.eval a) ∧ p = (X - C a) * (p /ₘ (X - C a)) + C (p.eval a) := by
  refine ⟨modByMonic_X_sub_C_eq_C_eval p a, ?_⟩
  rw [← modByMonic_X_sub_C_eq_C_eval p a, add_comm]
  exact (modByMonic_add_div p (X - C a)).symm

/-- Blok 4 in Povzetek: `a` je ničla polinoma natanko tedaj, ko je `p` deljiv z `x − a`.
trditev: MAT-SS-3/polinomi#nicla-iff-deljiv
besedilo: »$a$ je ničla polinoma natanko tedaj, ko je $p$ deljiv z $x - a$.« -/
theorem nicla_iff_deljiv (p : ℝ[X]) (a : ℝ) : p.eval a = 0 ↔ X - C a ∣ p := dvd_iff_isRoot.symm

/-- Blok 6 in Ustno vprašanje 2: cela ničla `a` polinoma s celimi koeficienti deli prosti člen `a₀`.
trditev: MAT-SS-3/polinomi#cela-nicla-deli-prosti-clen
besedilo: »Če ima polinom cele koeficiente, je vsaka cela ničla delitelj prostega člena.« -/
theorem cela_nicla_deli_prosti_clen (p : ℤ[X]) (a : ℤ) (h : p.eval a = 0) : a ∣ p.coeff 0 := by
  obtain ⟨k, hk⟩ := dvd_iff_isRoot.mpr h
  rw [hk, mul_coeff_zero]
  simp
/-- Predpostavke trditve `cela_nicla_deli_prosti_clen` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := cela_nicla_deli_prosti_clen (h := (show (X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℤ[X]).eval 1 = 0 by norm_num))

/-- Blok 6 in Povzetek: polinom stopnje `n` ima največ `n` ničel (štetih s stopnjo, `roots` je večkratna množica), torej tudi največ
`n` različnih.
trditev: MAT-SS-3/polinomi#najvec-n-nicel
besedilo: »Polinom stopnje $n$ ima največ $n$ ničel,« -/
theorem najvec_n_nicel (p : ℝ[X]) : Multiset.card p.roots ≤ p.natDegree ∧ p.roots.toFinset.card ≤ p.natDegree :=
  ⟨card_roots' p, (Multiset.toFinset_card_le _).trans (card_roots' p)⟩

/-- Blok 7, osnovni izrek algebre: polinom stopnje `n ≥ 1` ima vsaj eno kompleksno ničlo.
trditev: MAT-SS-3/polinomi#osnovni-izrek-algebre
besedilo: »vsak polinom stopnje $n \ge 1$ ima vsaj eno kompleksno ničlo.« -/
theorem osnovni_izrek_algebre (f : ℂ[X]) (hf : 1 ≤ f.natDegree) : ∃ z : ℂ, f.eval z = 0 := by
  have : 0 < f.degree := natDegree_pos_iff_degree_pos.mp hf
  exact Complex.exists_root this
/-- Predpostavke trditve `osnovni_izrek_algebre` se dajo izpolniti. -/
example := osnovni_izrek_algebre (X ^ 2 + C 1) (by rw [natDegree_X_pow_add_C]; norm_num)

/-- Blok 7, posledici 1 in 2: polinom stopnje `n` ima natanko `n` kompleksnih ničel (štetih s stopnjo) in `p(x) = aₙ(x − z₁)⋯(x − zₙ)`.
trditev: MAT-SS-3/polinomi#razcep-nad-c
besedilo: »Ko to ponovimo $n$-krat, dobimo $p(x) = a_n (x - z_1)(x - z_2)\cdots(x - z_n)$. 2. **Natanko $n$ ničel.** Polinom stopnje $n$ ima natanko $n$ kompleksnih ničel, če vsako štejemo tolikokrat, kolikor je njena stopnja.« -/
theorem razcep_nad_C (p : ℂ[X]) : Multiset.card p.roots = p.natDegree ∧ p = C p.leadingCoeff * (p.roots.map fun z => X - C z).prod :=
  ⟨IsAlgClosed.card_roots_eq_natDegree,
    (C_leadingCoeff_mul_prod_multiset_X_sub_C IsAlgClosed.card_roots_eq_natDegree).symm⟩

/-- Blok 7, posledica 1: ničla z₁ odcepi faktor `x − z₁`; količnik ima stopnjo n − 1 in (če je n − 1 ≥ 1) spet ničlo; na koncu je `p =
aₙ(x − z₁)⋯(x − zₙ)` z natanko n faktorji.
trditev: MAT-SS-3/polinomi#razcep-na-linearne
besedilo: »**Razcep na linearne faktorje.** Ničla $z_1$ odcepi faktor $x - z_1$. Količnik ima stopnjo $n - 1$ in po izreku spet ničlo. Ko to ponovimo $n$-krat, dobimo $p(x) = a_n (x - z_1)(x - z_2)\cdots(x - z_n)$.« -/
theorem razcep_na_linearne (p : ℂ[X]) (hp : p ≠ 0) :
    (∀ z₁ : ℂ, p.eval z₁ = 0 → ∃ k : ℂ[X], p = (X - C z₁) * k ∧ k.natDegree + 1 = p.natDegree ∧
      (1 ≤ k.natDegree → ∃ z : ℂ, k.eval z = 0)) ∧
    ∃ s : Multiset ℂ, Multiset.card s = p.natDegree ∧ p = C p.leadingCoeff * (s.map fun z => X - C z).prod := by
  refine ⟨fun z hz => ?_, p.roots, razcep_nad_C p⟩
  obtain ⟨k, h1, h2⟩ := odcep p hp z hz
  exact ⟨k, h1, h2, osnovni_izrek_algebre k⟩
/-- Predpostavke trditve `razcep_na_linearne` se dajo izpolniti (p = x² − 1, z₁ = 1). -/
example := (razcep_na_linearne (X ^ 2 - C 1) (X_pow_sub_C_ne_zero (by norm_num) 1)).1 1 (by simp)

/-- Povzetek, osnovni izrek algebre: polinom stopnje n ≥ 1 ima kompleksno ničlo in natanko n kompleksnih ničel, štetih s stopnjo.
trditev: MAT-SS-3/polinomi#povzetek-osnovni-izrek
besedilo: »**Osnovni izrek algebre:** polinom stopnje $n \ge 1$ ima kompleksno ničlo, zato natanko $n$ kompleksnih ničel (štetih s stopnjo).« -/
theorem povzetek_osnovni_izrek (p : ℂ[X]) (hp : 1 ≤ p.natDegree) : (∃ z : ℂ, p.eval z = 0) ∧ Multiset.card p.roots = p.natDegree :=
  ⟨osnovni_izrek_algebre p hp, (razcep_nad_C p).1⟩
/-- Predpostavke trditve `povzetek_osnovni_izrek` se dajo izpolniti (p = x² + 1). -/
example := povzetek_osnovni_izrek (X ^ 2 + C 1) (by rw [natDegree_X_pow_add_C]; norm_num)

/-- Blok 7, posledica 2: `(x − 2)²(x + 1)` ima ničle 2, 2 in −1.
trditev: MAT-SS-3/polinomi#nicle-dvojna
besedilo: »Polinom $(x - 2)^2(x + 1)$ ima ničle $2$, $2$ in $-1$.« -/
theorem nicle_dvojna : ((X - C 2) ^ 2 * (X - C (-1)) : ℂ[X]).roots = {2, 2, -1} := by
  rw [roots_mul (mul_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero 2)) (X_sub_C_ne_zero _)), roots_pow,
    roots_X_sub_C, roots_X_sub_C]
  rfl

/-- Blok 7, posledica 3 (prvi del): če ima polinom realne koeficiente in je `z` njegova ničla, je ničla tudi `z̄`, ker `p(z̄) =
conj(p(z)) = 0`.
trditev: MAT-SS-3/polinomi#konjugirana-nicla
besedilo: »Konjugiranje namreč ohrani vsote in produkte, realnih koeficientov pa ne spremeni, zato je $p(\bar{z}) = \overline{p(z)} = \bar{0} = 0$.« -/
theorem konjugirana_nicla (p : ℝ[X]) (z : ℂ) (h : aeval z p = 0) : aeval (starRingEnd ℂ z) p = 0 := by
  have := aeval_algHom_apply (Complex.conjAe : ℂ →ₐ[ℝ] ℂ) z p
  rw [h, map_zero] at this
  simpa using this
/-- Predpostavke trditve `konjugirana_nicla` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := konjugirana_nicla (h := (show aeval Complex.I (X ^ 2 + 1 : ℝ[X]) = 0 by simp))

/-- Različne kompleksne ničle realnega polinoma p ≠ 0 so vse v večkratni množici ničel; največ jih je toliko, kot je stopnja.
pomozno -/
theorem razlicne_nicle (p : ℝ[X]) (hp : p ≠ 0) (s : Finset ℂ) (hs : ∀ z ∈ s, aeval z p = 0) :
    s.val ≤ (p.map (algebraMap ℝ ℂ)).roots ∧ s.card ≤ p.natDegree := by
  have h : s.val ≤ (p.map (algebraMap ℝ ℂ)).roots := by
    rw [Multiset.le_iff_subset s.nodup]
    intro z hz
    rw [mem_roots ((Polynomial.map_ne_zero_iff (algebraMap ℝ ℂ).injective).mpr hp), IsRoot.def, eval_map, ← aeval_def]
    exact hs z hz
  exact ⟨h, (Multiset.card_le_card h).trans (natDegree_map (algebraMap ℝ ℂ) ▸ card_roots' _)⟩

/-- Blok 7, posledica 3 (drugi del): `z` in `z̄` sta ničli z enako stopnjo.
trditev: MAT-SS-3/polinomi#konjugirana-stopnja
besedilo: »Če ima polinom realne koeficiente in je $z$ njegova ničla, je ničla tudi $\bar{z}$, in to z enako stopnjo.« -/
theorem konjugirana_stopnja (p : ℝ[X]) (z : ℂ) :
    rootMultiplicity (starRingEnd ℂ z) (p.map (algebraMap ℝ ℂ)) =
      rootMultiplicity z (p.map (algebraMap ℝ ℂ)) := by
  have hinj : Function.Injective (starRingEnd ℂ) := (starRingEnd ℂ).injective
  rw [eq_rootMultiplicity_map hinj z, map_map]
  congr 2
  ext r
  simp

/-- Blok 7, hitri test: polinom z realnimi koeficienti z ničlo `3 − 2i` ima zagotovo še ničlo `3 + 2i`.
trditev: MAT-SS-3/polinomi#hitri-test-konjugirana
besedilo: »polinom z realnimi koeficienti ima ničlo $3 - 2i$. Katera je zagotovo še njegova ničla? *Odgovor: $3 + 2i$.« -/
theorem hitri_test_konjugirana (p : ℝ[X]) (h : aeval (3 - 2 * Complex.I) p = 0) : aeval (3 + 2 * Complex.I) p = 0 := by
  have := konjugirana_nicla p _ h
  simpa [map_sub, map_ofNat] using this
/-- Predpostavke trditve `hitri_test_konjugirana` se dajo izpolniti. -/
example := hitri_test_konjugirana (X ^ 2 - 6 * X + 13) (by
  simp only [map_add, map_sub, map_mul, map_pow, aeval_X, map_ofNat]; linear_combination (4 : ℂ) * Complex.I_sq)

/-- Blok 7, posledica 4: za nerealno ničlo `z = u + wi` (`w ≠ 0`) je `(x − z)(x − z̄) = x² − 2ux + u² + w²`, kvadratni polinom z
realnimi koeficienti in negativno diskriminanto `(2u)² − 4(u² + w²) = −4w²`.
trditev: MAT-SS-3/polinomi#konjugirani-par
besedilo: »Za nerealno ničlo $z = u + wi$ ($w \ne 0$) je $(x - z)(x - \bar{z}) = x^2 - 2ux + u^2 + w^2$ kvadratni polinom z realnimi koeficienti in negativno diskriminanto.« -/
theorem konjugirani_par (u w : ℝ) (hw : w ≠ 0) (x : ℂ) : (x - (u + w * Complex.I)) * (x - (u - w * Complex.I)) = x ^ 2 - 2 * u * x + (u
    ^ 2 + w ^ 2) ∧ (-2 * u) ^ 2 - 4 * 1 * (u ^ 2 + w ^ 2) < 0 := by
  constructor
  · linear_combination (-(w : ℂ) ^ 2) * Complex.I_sq
  · nlinarith [sq_pos_of_ne_zero hw]
/-- Predpostavke trditve `konjugirani_par` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := konjugirani_par (hw := (one_ne_zero : (1 : ℝ) ≠ 0))

/-- Blok 7, posledica 4 (realni razcep): vsak polinom `p ≠ 0` z realnimi koeficienti je produkt konstante in faktorjev z realnimi
koeficienti, ki so linearni ali kvadratni brez realnih ničel.
trditev: MAT-SS-3/polinomi#nerazcepni-realni
besedilo: »Zato vsak polinom z realnimi koeficienti razcepimo na faktorje z realnimi koeficienti: linearne in kvadratne brez realnih ničel.« -/
theorem nerazcepni_realni (p : ℝ[X]) (hp : p ≠ 0) : ∃ (c : ℝ) (s : Multiset ℝ[X]), c ≠ 0 ∧ p = C c * s.prod ∧
    ∀ f ∈ s, f.natDegree = 1 ∨ (f.natDegree = 2 ∧ ∀ x : ℝ, f.eval x ≠ 0) := by
  obtain ⟨s, hs, u, hu⟩ := WfDvdMonoid.exists_factors p hp
  obtain ⟨c, hc, hcu⟩ := isUnit_iff.mp u.isUnit
  refine ⟨c, s, hc.ne_zero, by rw [← hu, hcu, mul_comm], fun f hf => ?_⟩
  have h2 := (hs f hf).natDegree_le_two
  have h0 := (hs f hf).natDegree_pos
  by_cases h1 : f.natDegree = 1
  · exact Or.inl h1
  · refine Or.inr ⟨by omega, fun x hx => ?_⟩
    exact h1 (natDegree_eq_of_degree_eq_some (degree_eq_one_of_irreducible_of_root (hs f hf) hx))
/-- Predpostavke trditve `nerazcepni_realni` se dajo izpolniti. -/
example := nerazcepni_realni (X ^ 3 - C 1) (X_pow_sub_C_ne_zero (by norm_num) 1)

/-- Blok 7, posledica 5: polinom lihe stopnje z realnimi koeficienti ima vsaj eno realno ničlo.
trditev: MAT-SS-3/polinomi#liha-stopnja
besedilo: »Polinom lihe stopnje z realnimi koeficienti ima torej vsaj eno realno ničlo.« -/
theorem liha_stopnja (p : ℝ[X]) (hp : Odd p.natDegree) : ∃ x : ℝ, p.eval x = 0 := IsRealClosed.exists_isRoot_of_odd_natDegree hp
/-- Predpostavke trditve `liha_stopnja` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := liha_stopnja (hp := (show Odd (X : ℝ[X]).natDegree by rw [natDegree_X]; exact odd_one))

/-- Bolj natančno, racionalne ničle: če ima polinom s celimi koeficienti ničlo `m/s` (okrajšan ulomek, `s ≠ 0`), potem `m` deli `a₀` in
`s` deli `aₙ`.
trditev: MAT-SS-3/polinomi#racionalne-nicle
besedilo: »Če ima polinom s celimi koeficienti ničlo $\frac{m}{s}$ (okrajšan ulomek), potem $m$ deli $a_0$ in $s$ deli $a_n$.« -/
theorem racionalne_nicle (p : ℤ[X]) (m s : ℤ) (hms : IsCoprime m s) (hs : s ≠ 0) (h : aeval ((m : ℚ) / s) p = 0) : m ∣ p.coeff 0 ∧
    s ∣ p.leadingCoeff := by
  set r : ℚ := (m : ℚ) / s
  have hn := num_dvd_of_is_root (A := ℤ) h
  have hd := den_dvd_of_is_root (A := ℤ) h
  have hden : (IsFractionRing.den ℤ r : ℤ) ≠ 0 := nonZeroDivisors.coe_ne_zero _
  have hq := IsFractionRing.mk'_num_den' ℤ r
  have heq : m * (IsFractionRing.den ℤ r : ℤ) = IsFractionRing.num ℤ r * s := by
    have hs' : (s : ℚ) ≠ 0 := by exact_mod_cast hs
    have hd' : ((IsFractionRing.den ℤ r : ℤ) : ℚ) ≠ 0 := by exact_mod_cast hden
    have : ((IsFractionRing.num ℤ r : ℤ) : ℚ) / ((IsFractionRing.den ℤ r : ℤ) : ℚ) = (m : ℚ) / s := hq
    rw [div_eq_div_iff hd' hs'] at this
    exact_mod_cast this.symm
  constructor
  · have : m ∣ IsFractionRing.num ℤ r * s := ⟨_, heq.symm⟩
    exact (hms.dvd_of_dvd_mul_right this).trans hn
  · have : s ∣ m * (IsFractionRing.den ℤ r : ℤ) := ⟨_, heq.trans (mul_comm _ _)⟩
    exact (hms.symm.dvd_of_dvd_mul_left this).trans hd
/-- Predpostavke trditve `racionalne_nicle` se dajo izpolniti. -/
example := racionalne_nicle (C 2 * X - 1) 1 2 isCoprime_one_left (by norm_num)
  (by rw [map_sub, map_mul, aeval_C, aeval_X, map_one]; norm_num)

/-- Bolj natančno: pri `aₙ = 1` je vsaka racionalna ničla celo število (imenovalec deli 1).
trditev: MAT-SS-3/polinomi#racionalne-nicle-monic
besedilo: »Pri $a_n = 1$ so zato vse racionalne ničle cela števila.« -/
theorem racionalne_nicle_monic (p : ℤ[X]) (hp : p.leadingCoeff = 1) (m s : ℤ) (hms : IsCoprime m s) (hs : s ≠ 0) (h : aeval ((m :
    ℚ) / s) p = 0) : s = 1 ∨ s = -1 := by
  have := (racionalne_nicle p m s hms hs h).2
  rw [hp] at this
  exact Int.isUnit_iff.mp (isUnit_of_dvd_one this)

/-! ## Zakaj se tega učimo, bloki 1–7 -/

/-- Zakaj se tega učimo: vstavimo 0, 1, 2, 3, 4 v `f(t) = t³ − 6t² + 11t − 6` in dobimo −6, 0, 0, 0, 6.
trditev: MAT-SS-3/polinomi#uganka-vrednosti
besedilo: »Če si vztrajal, si našel tri trenutke: $t = 1$, $t = 2$ in $t = 3$.« -/
theorem uganka_vrednosti :
    (0:ℝ) ^ 3 - 6 * 0 ^ 2 + 11 * 0 - 6 = -6 ∧ (1:ℝ) ^ 3 - 6 * 1 ^ 2 + 11 * 1 - 6 = 0 ∧
    (2:ℝ) ^ 3 - 6 * 2 ^ 2 + 11 * 2 - 6 = 0 ∧ (3:ℝ) ^ 3 - 6 * 3 ^ 2 + 11 * 3 - 6 = 0 ∧
    (4:ℝ) ^ 3 - 6 * 4 ^ 2 + 11 * 4 - 6 = 6 := by norm_num

/-- Produkt (t − a)(t − b)(t − c) je 0 natanko tedaj, ko je t eno od števil a, b, c.
pomozno -/
theorem tri_nicle (a b c t : ℝ) : (t - a) * (t - b) * (t - c) = 0 ↔ t = a ∨ t = b ∨ t = c := by
  simp [mul_eq_zero, sub_eq_zero, or_assoc]

/-- Zakaj se tega učimo in Blok 6: `f(t) = 0` natanko pri `t = 1`, `2`, `3`; četrtega trenutka ni.
trditev: MAT-SS-3/polinomi#uganka-nicle
besedilo: »$$f(t) = (t - 1)(t - 2)(t - 3).$$ Polinom stopnje $n$ ima največ $n$ ničel, zato četrtega trenutka ni.« -/
theorem uganka_nicle (t : ℝ) : t ^ 3 - 6 * t ^ 2 + 11 * t - 6 = 0 ↔ t = 1 ∨ t = 2 ∨ t = 3 := by
  rw [← tri_nicle]; constructor <;> intro h <;> linear_combination h

/-- Blok 1: polinom `p ≠ 0` stopnje `n` je vsota členov `aₙxⁿ + … + a₁x + a₀` z `aₙ ≠ 0` (koeficienti `p.coeff i`).
trditev: MAT-SS-3/polinomi#splosni-zapis
besedilo: »$$p(x) = a_n x^n + a_{n-1}x^{n-1} + \dots + a_1 x + a_0, \quad a_n \ne 0.$$« -/
theorem splosni_zapis (p : ℝ[X]) (hp : p ≠ 0) : p.coeff p.natDegree ≠ 0 ∧ ∀ x : ℝ, p.eval x = ∑ i ∈ Finset.range (p.natDegree + 1),
    p.coeff i * x ^ i := ⟨by simpa using hp, fun x => eval_eq_sum_range x⟩
/-- Predpostavke trditve `splosni_zapis` se dajo izpolniti (p = x² − 1). -/
example := splosni_zapis (X ^ 2 - C 1) (X_pow_sub_C_ne_zero (by norm_num) 1)

/-- Vsota aₙxⁿ + … + a₁x + a₀ ima stopnjo največ n, koeficient pri xⁿ je aₙ, pri x⁰ je a₀.
pomozno -/
theorem vsota_clenov (a : ℕ → ℝ) (n : ℕ) : (∑ i ∈ Finset.range (n + 1), C (a i) * X ^ i).natDegree ≤ n ∧
    ∀ k ≤ n, (∑ i ∈ Finset.range (n + 1), C (a i) * X ^ i).coeff k = a k := by
  constructor
  · refine natDegree_sum_le_of_forall_le _ _ fun i hi => (natDegree_C_mul_X_pow_le _ _).trans ?_
    have := Finset.mem_range.mp hi; omega
  · intro k hk
    rw [finsetSum_coeff, Finset.sum_eq_single k]
    · simp
    · intro i _ hi; rw [coeff_C_mul, coeff_X_pow, ite_eq_right (Ne.symm hi), mul_zero]
    · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h

/-- Povzetek: vsota aₙxⁿ + … + a₁x + a₀ (n ≥ 1) je polinom stopnje n natanko tedaj, ko je aₙ ≠ 0.
trditev: MAT-SS-3/polinomi#povzetek-stopnja
besedilo: »Polinom** stopnje $n$ ($a_n \ne 0$)« -/
theorem povzetek_stopnja (a : ℕ → ℝ) (n : ℕ) (hn : 1 ≤ n) : (∑ i ∈ Finset.range (n + 1), C (a i) * X ^ i).natDegree = n ↔ a n ≠ 0 := by
  obtain ⟨h1, h2⟩ := vsota_clenov a n
  constructor
  · intro h h0
    have h3 : (∑ i ∈ Finset.range (n + 1), C (a i) * X ^ i).leadingCoeff = 0 := by
      rw [leadingCoeff, h, h2 n le_rfl, h0]
    rw [leadingCoeff_eq_zero.mp h3, natDegree_zero] at h
    omega
  · intro h
    exact natDegree_eq_of_le_of_coeff_ne_zero h1 (by rwa [h2 n le_rfl])
/-- Predpostavke trditve `povzetek_stopnja` se dajo izpolniti (n = 3). -/
example := povzetek_stopnja (fun i => (i : ℝ)) 3 (by norm_num)

/-- Povzetek: pri aₙ ≠ 0 ima polinom aₙxⁿ + … + a₁x + a₀ v točki x vrednost ∑ aᵢxⁱ, vodilni koeficient aₙ, prosti člen a₀.
trditev: MAT-SS-3/polinomi#povzetek-zapis
besedilo: »$$p(x) = a_n x^n + \dots + a_1 x + a_0$$« -/
theorem povzetek_zapis (a : ℕ → ℝ) (n : ℕ) (hn : a n ≠ 0) (p : ℝ[X]) (hp : p = ∑ i ∈ Finset.range (n + 1), C (a i) * X ^ i) : (∀ x :
    ℝ, p.eval x = ∑ i ∈ Finset.range (n + 1), a i * x ^ i) ∧ p.leadingCoeff = a n ∧ p.coeff 0 = a 0 := by
  obtain ⟨h1, h2⟩ := vsota_clenov a n
  subst hp
  refine ⟨fun x => by simp [eval_finsetSum], ?_, h2 0 (Nat.zero_le n)⟩
  rw [leadingCoeff, natDegree_eq_of_le_of_coeff_ne_zero h1 (by rwa [h2 n le_rfl]), h2 n le_rfl]
/-- Predpostavke trditve `povzetek_zapis` se dajo izpolniti (3x³ + 2x² + x). -/
example := povzetek_zapis (fun i => (i : ℝ)) 3 (by norm_num) _ rfl

/-- Blok 1, hitri test: `p(x) = 4 − 2x³ + x` ima stopnjo 3, vodilni koeficient −2 in prosti člen 4.
trditev: MAT-SS-3/polinomi#hitri-test-stopnja
besedilo: »kakšne so stopnja, vodilni koeficient in prosti člen polinoma $p(x) = 4 - 2x^3 + x$? *Odgovor: stopnja $3$, vodilni koeficient $-2$, prosti člen $4$; vrstni red zapisa ne šteje.« -/
theorem hitri_test_stopnja : (4 - 2 * X ^ 3 + X : ℝ[X]).natDegree = 3 ∧ (4 - 2 * X ^ 3 + X : ℝ[X]).leadingCoeff = -2 ∧
    (4 - 2 * X ^ 3 + X : ℝ[X]).coeff 0 = 4 := by
  have hd : (4 - 2 * X ^ 3 + X : ℝ[X]).natDegree = 3 := by compute_degree!
  refine ⟨hd, ?_, ?_⟩
  · rw [leadingCoeff, hd]; simp [coeff_X]
  · simp [coeff_X]

/-- Blok 1: linearna funkcija `kx + n` (`k ≠ 0`) je polinom stopnje 1 z vodilnim koeficientom `k` in prostim členom `n`; ima natanko
eno ničlo `x = −n/k`.
trditev: MAT-SS-3/polinomi#linearna
besedilo: »$kx + n$ ($k \ne 0$): stopnja $1$, vodilni koeficient je smerni koeficient $k$, prosti člen je začetna vrednost $n$.« -/
theorem linearna (k n : ℝ) (hk : k ≠ 0) : (C k * X + C n).natDegree = 1 ∧ (C k * X + C n).leadingCoeff = k ∧
    (C k * X + C n).coeff 0 = n ∧ ∀ x : ℝ, k * x + n = 0 ↔ x = -n / k := by
  refine ⟨natDegree_linear hk, leadingCoeff_linear hk, by simp, fun x => ?_⟩
  rw [eq_div_iff hk]
  constructor <;> intro h <;> linarith
/-- Predpostavke trditve `linearna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := linearna (hk := (one_ne_zero : (1:ℝ) ≠ 0))

/-- Blok 1: kvadratna funkcija `ax² + bx + c` (`a ≠ 0`) je polinom stopnje 2 z vodilnim koeficientom `a` in prostim členom `c`; ima
največ dve ničli.
trditev: MAT-SS-3/polinomi#kvadratna
besedilo: »$ax^2 + bx + c$ ($a \ne 0$): stopnja $2$, vodilni koeficient $a$, prosti člen $c$.« -/
theorem kvadratna (a b c : ℝ) (ha : a ≠ 0) : (C a * X ^ 2 + C b * X + C c).natDegree = 2 ∧
    (C a * X ^ 2 + C b * X + C c).leadingCoeff = a ∧ (C a * X ^ 2 + C b * X + C c).coeff 0 = c ∧
    Multiset.card (C a * X ^ 2 + C b * X + C c).roots ≤ 2 := by
  refine ⟨natDegree_quadratic ha, leadingCoeff_quadratic ha, by simp, ?_⟩
  exact (card_roots' _).trans (natDegree_quadratic ha).le
/-- Predpostavke trditve `kvadratna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := kvadratna (ha := (one_ne_zero : (1:ℝ) ≠ 0))

/-- Blok 1: konstantna funkcija `p(x) = a₀`, `a₀ ≠ 0`, je polinom stopnje 0 in nima ničel.
trditev: MAT-SS-3/polinomi#konstantna
besedilo: »Konstantna funkcija $p(x) = a_0$ z $a_0 \ne 0$ je polinom stopnje $0$.« -/
theorem konstantna (a₀ : ℝ) (h : a₀ ≠ 0) : (C a₀).natDegree = 0 ∧ ∀ x : ℝ, (C a₀).eval x ≠ 0 :=
  ⟨natDegree_C a₀, fun x => by simpa using h⟩
/-- Predpostavke trditve `konstantna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := konstantna (h := (one_ne_zero : (1:ℝ) ≠ 0))

/-- Blok 2: f(t) = 0 natanko tedaj, ko je t ničla polinoma f = x³ − 6x² + 11x − 6; te ničle so 1, 2 in 3.
trditev: MAT-SS-3/polinomi#uganka-so-nicle
besedilo: »Rešitve uganke so torej ničle polinoma $f$.« -/
theorem uganka_so_nicle (t : ℝ) : (t ^ 3 - 6 * t ^ 2 + 11 * t - 6 = 0 ↔ (X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℝ[X]).IsRoot t) ∧
    ((X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℝ[X]).IsRoot t ↔ t = 1 ∨ t = 2 ∨ t = 3) := by
  have h : (X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℝ[X]).IsRoot t ↔ t ^ 3 - 6 * t ^ 2 + 11 * t - 6 = 0 := by simp
  exact ⟨h.symm, h.trans (uganka_nicle t)⟩

/-- Blok 2, hitri test: `t = 4` ni ničla `f`, ker `f(4) = 64 − 96 + 44 − 6 = 6`.
trditev: MAT-SS-3/polinomi#hitri-test-f4
besedilo: »ali je $t = 4$ ničla $f$? *Odgovor: ne, $f(4) = 64 - 96 + 44 - 6 = 6$.« -/
theorem hitri_test_f4 : (4:ℝ) ^ 3 - 6 * 4 ^ 2 + 11 * 4 - 6 ≠ 0 := by
  have : (4:ℝ) ^ 3 - 6 * 4 ^ 2 + 11 * 4 - 6 = 6 := by
    calc (4:ℝ) ^ 3 - 6 * 4 ^ 2 + 11 * 4 - 6 = 64 - 96 + 44 - 6 := by norm_num
      _ = 6 := by norm_num
  rw [this]; norm_num

/-- Blok 3: `157 = 12·13 + 1`, ostanek 1 je manjši od delitelja 12.
trditev: MAT-SS-3/polinomi#deljenje-stevil
besedilo: »Pri številih velja $157 = 12 \cdot 13 + 1$: deljenec je delitelj krat količnik plus ostanek, ostanek pa je manjši od delitelja.« -/
theorem deljenje_stevil : (157:ℕ) = 12 * 13 + 1 ∧ 1 < 12 := by norm_num

/-- Blok 3 in Povzetek: za `p` in `q ≠ 0` obstajata `k` in `r`, da je `p(x) = q(x)·k(x) + r(x)` za vsak x; ostanek ima nižjo stopnjo od
`q` (pri deljitelju druge stopnje torej manjšo od 2).
trditev: MAT-SS-3/polinomi#deljenje-vrednosti
besedilo: »$p(x) = q(x)\,k(x) + r(x)$« -/
theorem deljenje_vrednosti (p q : ℝ[X]) (hq : q ≠ 0) : ∃ k r : ℝ[X], (∀ x : ℝ, p.eval x = q.eval x * k.eval x + r.eval x) ∧
    r.degree < q.degree := by
  refine ⟨p / q, p % q, fun x => ?_, degree_mod_lt p hq⟩
  rw [← eval_mul, ← eval_add, EuclideanDomain.div_add_mod]
/-- Predpostavke trditve `deljenje_vrednosti` se dajo izpolniti (q = x² − 1). -/
example := deljenje_vrednosti X (X ^ 2 - C 1) (X_pow_sub_C_ne_zero (by norm_num) 1)

/-- Pomožna trditev: iz `f = (x − a)·k + r` (r število) sledi, da sta `k` količnik in `r` ostanek pri deljenju z `x − a` (enolično,
`div_modByMonic_unique`).
pomozno -/
theorem deljenje_z_linearnim (f k : ℝ[X]) (a r : ℝ) (h : f = (X - C a) * k + C r) : f /ₘ (X - C a) = k ∧ f %ₘ (X - C a) = C r :=
  div_modByMonic_unique k (C r) (monic_X_sub_C a)
    ⟨by rw [h]; ring, by rw [degree_X_sub_C]; exact degree_C_le.trans_lt (by norm_num)⟩

/-- Blok 3: koraki deljenja `(2x³ − 3x² + 4x − 5) : (x − 2)`: ostane `x² + 4x − 5`, nato `6x − 5`, nato 7.
trditev: MAT-SS-3/polinomi#blok3-koraki
besedilo: »$2x^3 : x = 2x^2$. Pomnožimo z $x - 2$: $2x^3 - 4x^2$. Ostane $x^2 + 4x - 5$. 2. $x^2 : x = x$. Pomnožimo z $x - 2$: $x^2 - 2x$. Ostane $6x - 5$. 3. $6x : x = 6$. Pomnožimo z $x - 2$: $6x - 12$. Ostane $7$.« -/
theorem blok3_koraki (x : ℝ) : 2 * x ^ 3 - 3 * x ^ 2 + 4 * x - 5 = (x - 2) * (2 * x ^ 2 + x + 6) + 7 := by ring

/-- Blok 3, korak 1: 2x³ : x = 2x², 2x²(x − 2) = 2x³ − 4x²; ko to odštejemo od deljenca, ostane x² + 4x − 5.
trditev: MAT-SS-3/polinomi#blok3-korak1
besedilo: »$2x^3 : x = 2x^2$. Pomnožimo z $x - 2$: $2x^3 - 4x^2$. Ostane $x^2 + 4x - 5$.« -/
theorem blok3_korak1 : (2 * X ^ 3 : ℝ[X]) = X * (2 * X ^ 2) ∧ (2 * X ^ 2 * (X - 2) : ℝ[X]) = 2 * X ^ 3 - 4 * X ^ 2 ∧
    (2 * X ^ 3 - 3 * X ^ 2 + 4 * X - 5 : ℝ[X]) - (2 * X ^ 3 - 4 * X ^ 2) = X ^ 2 + 4 * X - 5 := ⟨by ring, by ring, by ring⟩

/-- Blok 3, korak 2: x² : x = x, x(x − 2) = x² − 2x; od x² + 4x − 5 ostane 6x − 5.
trditev: MAT-SS-3/polinomi#blok3-korak2
besedilo: »$x^2 : x = x$. Pomnožimo z $x - 2$: $x^2 - 2x$. Ostane $6x - 5$.« -/
theorem blok3_korak2 : (X ^ 2 : ℝ[X]) = X * X ∧ (X * (X - 2) : ℝ[X]) = X ^ 2 - 2 * X ∧
    (X ^ 2 + 4 * X - 5 : ℝ[X]) - (X ^ 2 - 2 * X) = 6 * X - 5 := ⟨by ring, by ring, by ring⟩

/-- Blok 3, korak 3: 6x : x = 6, 6(x − 2) = 6x − 12; od 6x − 5 ostane 7.
trditev: MAT-SS-3/polinomi#blok3-korak3
besedilo: »$6x : x = 6$. Pomnožimo z $x - 2$: $6x - 12$. Ostane $7$.« -/
theorem blok3_korak3 : (6 * X : ℝ[X]) = X * 6 ∧ (6 * (X - 2) : ℝ[X]) = 6 * X - 12 ∧
    (6 * X - 5 : ℝ[X]) - (6 * X - 12) = 7 := ⟨by ring, by ring, by ring⟩

/-- Blok 3 in Blok 5: količnik je `k(x) = 2x² + x + 6`, ostanek `r = 7`.
trditev: MAT-SS-3/polinomi#blok3-deljenje
besedilo: »Količnik je $k(x) = 2x^2 + x + 6$, ostanek $r = 7$.« -/
theorem blok3_deljenje : (2 * X ^ 3 - 3 * X ^ 2 + 4 * X - 5 : ℝ[X]) /ₘ (X - C 2) = 2 * X ^ 2 + X + 6 ∧
    (2 * X ^ 3 - 3 * X ^ 2 + 4 * X - 5 : ℝ[X]) %ₘ (X - C 2) = C 7 := deljenje_z_linearnim _ _ 2 7 (by simp only [map_ofNat]; ring)

/-- Blok 3, premisli: `p(2) = 16 − 12 + 8 − 5 = 7`, kar je ostanek.
trditev: MAT-SS-3/polinomi#blok3-premisli
besedilo: »$p(2) = 16 - 12 + 8 - 5 = 7$, kar je točno ostanek.« -/
theorem blok3_premisli : (2:ℝ) * 2 ^ 3 - 3 * 2 ^ 2 + 4 * 2 - 5 = 7 := by
  calc (2:ℝ) * 2 ^ 3 - 3 * 2 ^ 2 + 4 * 2 - 5 = 16 - 12 + 8 - 5 := by norm_num
    _ = 7 := by norm_num

/-- Blok 4: zapis `p = (x − a)·k + r` s številom `r` velja natanko tedaj, ko je `r = p(a)` in `k` količnik pri deljenju.
trditev: MAT-SS-3/polinomi#ostanek-je-vrednost
besedilo: »$$p(x) = (x - a)\,k(x) + r, \qquad r = p(a).$$« -/
theorem ostanek_je_vrednost (p k : ℝ[X]) (a r : ℝ) : p = (X - C a) * k + C r ↔ r = p.eval a ∧ k = p /ₘ (X - C a) := by
  constructor
  · intro h
    exact ⟨by rw [h]; simp, (deljenje_z_linearnim p k a r h).1.symm⟩
  · rintro ⟨rfl, rfl⟩
    exact (izrek_o_ostanku p a).2

/-- Blok 4, hitri test: ostanek pri deljenju `x² + 1` z `x − 3` je `3² + 1 = 10`.
trditev: MAT-SS-3/polinomi#blok4-hitri-test
besedilo: »kolikšen je ostanek pri deljenju $x^2 + 1$ z $x - 3$? *Odgovor: $3^2 + 1 = 10$, deliti ni treba.« -/
theorem blok4_hitri_test : (X ^ 2 + 1 : ℝ[X]) %ₘ (X - C 3) = C 10 := by rw [modByMonic_X_sub_C_eq_C_eval]; norm_num

/-- Hornerjeva spodnja vrstica za `a` in koeficiente c₀, c₁, … (od najvišje potence): b₀ = c₀, bᵢ₊₁ = bᵢ·a + cᵢ₊₁. -/
noncomputable def spodnja (a : ℝ) (c : ℕ → ℝ) : ℕ → ℝ
  | 0 => c 0
  | i + 1 => spodnja a c i * a + c (i + 1)

/-- Polinom stopnje (največ) n s koeficienti c₀, …, cₙ od najvišje potence: c₀xⁿ + c₁xⁿ⁻¹ + … + cₙ. -/
noncomputable def izVrstice (c : ℕ → ℝ) (n : ℕ) : ℝ[X] := ∑ i ∈ Finset.range (n + 1), C (c i) * X ^ (n - i)

/-- Zgornja vrstica sheme, dana s končnim seznamom. -/
noncomputable def vr (l : List ℝ) : ℕ → ℝ := fun i => l.getD i 0

/-- Dodan koeficient v vrstici: c₀xⁿ⁺¹ + … + cₙ₊₁ = (c₀xⁿ + … + cₙ)·x + cₙ₊₁.
pomozno -/
theorem izVrstice_succ (c : ℕ → ℝ) (n : ℕ) : izVrstice c (n + 1) = izVrstice c n * X + C (c (n + 1)) := by
  unfold izVrstice
  rw [Finset.sum_range_succ, Finset.sum_mul, Nat.sub_self, pow_zero, mul_one]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  have : n + 1 - i = n - i + 1 := by have := Finset.mem_range.mp hi; omega
  rw [this, pow_succ, mul_assoc]

/-- Hornerjev algoritem za poljubno stopnjo n + 1: spodnja vrstica brez zadnjega števila je količnik, zadnje število ostanek.
pomozno -/
theorem horner_zapis (a : ℝ) (c : ℕ → ℝ) (n : ℕ) : izVrstice c (n + 1) = (X - C a) * izVrstice (spodnja a c) n + C (spodnja a c (n +
    1)) := by
  induction n with
  | zero => simp [izVrstice, spodnja, Finset.sum_range_succ]; ring
  | succ n ih =>
    rw [izVrstice_succ c, ih, izVrstice_succ (spodnja a c) n]
    simp only [spodnja, map_add, map_mul]; ring

/-- Blok 5: spodnjo vrstico začnemo s prvim koeficientom, vsako naslednje število je prejšnje krat `a` plus naslednji koeficient; za
poljuben polinom stopnje n + 1 tako dobimo količnik in ostanek pri deljenju z `x − a`.
trditev: MAT-SS-3/polinomi#horner-postopek
besedilo: »Prvi koeficient prepišemo v spodnjo vrstico. Nato ponavljamo: zadnje spodnje število pomnožimo z $a$, zmnožek zapišemo v srednjo vrstico pod naslednji koeficient in ju seštejemo.« -/
theorem horner_postopek (a : ℝ) (c : ℕ → ℝ) (n : ℕ) : spodnja a c 0 = c 0 ∧ (∀ i, spodnja a c (i + 1) = spodnja a c i * a + c (i + 1))
    ∧ izVrstice c (n + 1) /ₘ (X - C a) = izVrstice (spodnja a c) n ∧ izVrstice c (n + 1) %ₘ (X - C a) = C (spodnja a c (n + 1)) :=
  ⟨rfl, fun _ => rfl, deljenje_z_linearnim _ _ a _ (horner_zapis a c n)⟩

/-- Povzetek: Hornerjev algoritem da hkrati `p(a)` (zadnje število) in količnik (ostala spodnja števila); pri delitelju `x + c` je `a =
−c`. Primer z 0 za manjkajočo potenco: vrstica 2, 0, −5, 3 je 2x³ − 5x + 3.
trditev: MAT-SS-3/polinomi#horner-povzetek
besedilo: »**Hornerjev algoritem** da hkrati $p(a)$ in količnik; manjkajoče potence nadomesti $0$, pri $x + c$ vzemi $a = -c$.« -/
theorem horner_povzetek (n : ℕ) (k : ℕ → ℝ) :
    (∀ a : ℝ, (izVrstice k (n + 1)).eval a = spodnja a k (n + 1) ∧
      izVrstice k (n + 1) /ₘ (X - C a) = izVrstice (spodnja a k) n) ∧
    (∀ c : ℝ, (X + C c : ℝ[X]) = X - C (-c) ∧ ∀ x : ℝ, x + c = 0 ↔ x = -c) ∧
    izVrstice (vr [2, 0, -5, 3]) 3 = 2 * X ^ 3 - 5 * X + 3 := by
  refine ⟨fun a => ⟨by rw [horner_zapis a k n]; simp, (horner_postopek a k n).2.2.1⟩,
    fun c => ⟨by simp, fun x => add_eq_zero_iff_eq_neg⟩, ?_⟩
  simp only [izVrstice, vr, Finset.sum_range_succ, Finset.sum_range_zero, List.getD_cons_zero, List.getD_cons_succ,
    map_neg, map_zero, map_ofNat]; ring

/-- Blok 5: Hornerjev algoritem za polinom tretje stopnje (vsi primeri lekcije): prepišemo `c₃`, nato »pomnoži z `a`, prištej
naslednjega«; spodnja vrstica so koeficienti količnika, zadnje število je ostanek `p(a)`. (Za poljubno stopnjo glej glavo.)
trditev: MAT-SS-3/polinomi#horner-3
besedilo: »Hornerjev algoritem: prepiši prvi koeficient, nato »pomnoži z $a$, prištej naslednjega«; zadnje število je $p(a)$.« -/
theorem horner_3 (c₃ c₂ c₁ c₀ a x : ℝ) :
    let b₂ := c₃; let b₁ := b₂ * a + c₂; let b₀ := b₁ * a + c₁; let r := b₀ * a + c₀
    c₃ * x ^ 3 + c₂ * x ^ 2 + c₁ * x + c₀ = (x - a) * (b₂ * x ^ 2 + b₁ * x + b₀) + r ∧
      r = c₃ * a ^ 3 + c₂ * a ^ 2 + c₁ * a + c₀ := by
  intro b₂ b₁ b₀ r
  constructor <;> (simp only [b₂, b₁, b₀, r]; ring)

/-- Blok 5, tabela za `a = 2`: srednja vrstica 4, 2, 12, spodnja 2, 1, 6, 7.
trditev: MAT-SS-3/polinomi#blok5-tabela
besedilo: »| | $4$ | $2$ | $12$ | | $2$ | $1$ | $6$ | $\mathbf{7}$ |« -/
theorem blok5_tabela : (2:ℝ) * 2 = 4 ∧ (-3:ℝ) + 4 = 1 ∧ (1:ℝ) * 2 = 2 ∧ (4:ℝ) + 2 = 6 ∧ (6:ℝ) * 2 = 12 ∧ (-5:ℝ) + 12 = 7 := by
  norm_num

/-- Blok 5, premisli: pri deljenju z `x + 3` množimo z `a = −3`, ker `x + 3 = x − (−3)`.
trditev: MAT-SS-3/polinomi#blok5-premisli
besedilo: »Število $-3$, ker je $x + 3 = x - (-3)$.« -/
theorem blok5_premisli (x : ℝ) : x + 3 = x - (-3) := by ring

/-- Pomožna trditev: delitelji števila `n` (`0 < n`) so med `−n, …, n`; uporabljeno za kandidate.
pomozno -/
theorem delitelj_meje (a n : ℤ) (hn : 0 < n) (h : a ∣ n) : -n ≤ a ∧ a ≤ n := by
  have h1 := Int.le_of_dvd hn h
  have h2 := Int.le_of_dvd hn (neg_dvd.mpr h)
  constructor <;> linarith

/-- Delitelje števila n > 0 preberemo iz končnega pregleda števil −n, …, n.
pomozno -/
theorem delitelji (n : ℤ) (hn : 0 < n) (S : Finset ℤ) (h : ∀ a ∈ Finset.Icc (-n) n, (a ∣ n ↔ a ∈ S)) (hS :
    S ⊆ Finset.Icc (-n) n) (a : ℤ) : a ∣ n ↔ a ∈ S :=
  ⟨fun h1 => (h a (Finset.mem_Icc.2 (delitelj_meje a n hn h1))).1 h1, fun h1 => (h a (hS h1)).2 h1⟩

/-- Blok 6: kandidati za cele ničle `f` so delitelji prostega člena −6: `±1, ±2, ±3, ±6`.
trditev: MAT-SS-3/polinomi#kandidati-uganka
besedilo: »Pri uganki je prosti člen $-6$, zato so kandidati $\pm 1, \pm 2, \pm 3, \pm 6$.« -/
theorem kandidati_uganka (a : ℤ) : a ∣ -6 ↔ a ∈ ({1, -1, 2, -2, 3, -3, 6, -6} : Finset ℤ) := by
  rw [dvd_neg]; exact delitelji 6 (by norm_num) _ (by decide) (by decide) a

/-- Blok 6: s Hornerjem iz ničle 1 dobimo količnik `t² − 5t + 6 = (t − 2)(t − 3)`, zato `f(t) = (t − 1)(t − 2)(t − 3)`.
trditev: MAT-SS-3/polinomi#uganka-razcep
besedilo: »Ko najdemo $t = 1$, s Hornerjem dobimo količnik $t^2 - 5t + 6$, ta pa ima ničli $2$ in $3$: $$f(t) = (t - 1)(t - 2)(t - 3).$$« -/
theorem uganka_razcep (t : ℝ) : t ^ 3 - 6 * t ^ 2 + 11 * t - 6 = (t - 1) * (t ^ 2 - 5 * t + 6) ∧
    t ^ 2 - 5 * t + 6 = (t - 2) * (t - 3) ∧ t ^ 3 - 6 * t ^ 2 + 11 * t - 6 = (t - 1) * (t - 2) * (t - 3) := by
  refine ⟨by ring, by ring, by ring⟩

/-- Blok 6: enakost polinomov f = (t − 1)(t − 2)(t − 3); ničle, štete s stopnjo, so torej 1, 2 in 3.
trditev: MAT-SS-3/polinomi#uganka-faktorji
besedilo: »$$f(t) = (t - 1)(t - 2)(t - 3).$$« -/
theorem uganka_faktorji : (X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℝ[X]) = (X - C 1) * (X - C 2) * (X - C 3) ∧
    (X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℝ[X]).roots = {1, 2, 3} := by
  have h : (X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℝ[X]) = (X - C 1) * (X - C 2) * (X - C 3) := by
    simp only [map_one, map_ofNat]; ring
  refine ⟨h, ?_⟩
  rw [h, roots_mul (mul_ne_zero (mul_ne_zero (X_sub_C_ne_zero _) (X_sub_C_ne_zero _)) (X_sub_C_ne_zero _)),
    roots_mul (mul_ne_zero (X_sub_C_ne_zero _) (X_sub_C_ne_zero _)), roots_X_sub_C, roots_X_sub_C, roots_X_sub_C]
  rfl

/-- Blok 6, hitri test (kandidati): delitelji −5 so natanko `±1` in `±5`.
trditev: MAT-SS-3/polinomi#delitelji-5
besedilo: »kateri kandidati za cele ničle pridejo v poštev pri $x^3 + 2x - 5$? *Odgovor: $\pm 1$ in $\pm 5$.« -/
theorem delitelji_5 (a : ℤ) : a ∣ -5 ↔ a ∈ ({1, -1, 5, -5} : Finset ℤ) := by
  rw [dvd_neg]; exact delitelji 5 (by norm_num) _ (by decide) (by decide) a

/-- Blok 6, hitri test: prosti člen `x³ + 2x − 5` je −5, zato so kandidati za cele ničle le njegovi delitelji `±1` in `±5` (glej
`cela_nicla_deli_prosti_clen`).
trditev: MAT-SS-3/polinomi#hitri-test-kandidati
besedilo: »kateri kandidati za cele ničle pridejo v poštev pri $x^3 + 2x - 5$? *Odgovor: $\pm 1$ in $\pm 5$.« -/
theorem hitri_test_kandidati :
    (X ^ 3 + 2 * X - 5 : ℤ[X]).coeff 0 = -5 ∧
      ∀ a : ℤ, a ∣ (X ^ 3 + 2 * X - 5 : ℤ[X]).coeff 0 ↔ a ∈ ({1, -1, 5, -5} : Finset ℤ) := by
  have h : (X ^ 3 + 2 * X - 5 : ℤ[X]).coeff 0 = -5 := by simp [coeff_X, coeff_X_pow]
  exact ⟨h, fun a => by rw [h]; exact delitelji_5 a⟩

/-- Blok 7: `x² + 1` nima realne ničle; med kompleksnimi ima ničli `i` in `−i`, ker `x² + 1 = (x − i)(x + i)`.
trditev: MAT-SS-3/polinomi#x2-plus-1
besedilo: »Polinom $x^2 + 1$ nima nobene realne ničle. Med kompleksnimi števili pa ima dve: $i$ in $-i$, saj je $x^2 + 1 = (x - i)(x + i)$.« -/
theorem x2_plus_1 : (∀ x : ℝ, x ^ 2 + 1 ≠ 0) ∧ (∀ z : ℂ, z ^ 2 + 1 = (z - Complex.I) * (z + Complex.I)) ∧ ∀ z : ℂ, z ^ 2 + 1 = 0 ↔
    z = Complex.I ∨ z = -Complex.I := by
  have hf : ∀ z : ℂ, z ^ 2 + 1 = (z - Complex.I) * (z + Complex.I) := fun z => by
    linear_combination Complex.I_sq
  refine ⟨fun x => by positivity, hf, fun z => ?_⟩
  rw [hf, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Blok 7, primer: `x³ − 1 = (x − 1)(x² + x + 1)`; kvadratni faktor ima diskriminanto `1 − 4 = −3` in ničli `−1/2 ± (√3/2)i`.
trditev: MAT-SS-3/polinomi#x3-minus-1
besedilo: »Primer: $x^3 - 1 = (x - 1)(x^2 + x + 1)$. Kvadratni faktor ima diskriminanto $1 - 4 = -3$ in konjugirani ničli $-\frac{1}{2} \pm \frac{\sqrt{3}}{2}\,i$.« -/
theorem x3_minus_1 :
    (∀ x : ℂ, x ^ 3 - 1 = (x - 1) * (x ^ 2 + x + 1)) ∧ (1:ℝ) ^ 2 - 4 * 1 * 1 = 1 - 4 ∧ (1:ℝ) - 4 = -3 ∧
    ∀ s : ℝ, s = 1 ∨ s = -1 →
      let z : ℂ := -1 / 2 + (s : ℂ) * ((Real.sqrt 3 : ℂ) / 2) * Complex.I
      z ^ 2 + z + 1 = 0 := by
  refine ⟨fun x => by ring, by norm_num, by norm_num, fun s hs => ?_⟩
  intro z
  have h3 : ((Real.sqrt 3 : ℝ) : ℂ) ^ 2 = 3 := by
    rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have hs2 : (s : ℂ) ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
  have hb : ((s : ℂ) * ((Real.sqrt 3 : ℂ) / 2)) ^ 2 = 3 / 4 := by
    rw [mul_pow, div_pow, h3, hs2]; norm_num
  simp only [z]
  linear_combination (Complex.I ^ 2) * hb + (3 / 4 : ℂ) * Complex.I_sq

/-- Blok 7, primer: `x³ − 1` ima eno samo realno ničlo, `x = 1`.
trditev: MAT-SS-3/polinomi#x3-minus-1-realna
besedilo: »Polinom ima tri kompleksne ničle, od tega eno realno.« -/
theorem x3_minus_1_realna (x : ℝ) : x ^ 3 - 1 = 0 ↔ x = 1 := by
  rw [show x ^ 3 - 1 = (x - 1) * (x ^ 2 + x + 1) by ring, mul_eq_zero, or_iff_left (by nlinarith [sq_nonneg (x + 1 / 2)]),
    sub_eq_zero]

/-! ## Rešeni primeri -/

/-- Primer 1, korak 2: Horner z `a = 3` na `1, −2, −5, 6`: `1·3 − 2 = 1`, `1·3 − 5 = −2`, `−2·3 + 6 = 0`.
trditev: MAT-SS-3/polinomi#primer1-horner
besedilo: »Naprej: $1 \cdot 3 - 2 = 1$, nato $1 \cdot 3 - 5 = -2$, nato $-2 \cdot 3 + 6 = 0$.« -/
theorem primer1_horner : (1:ℝ) * 3 - 2 = 1 ∧ (1:ℝ) * 3 - 5 = -2 ∧ (-2:ℝ) * 3 + 6 = 0 := by norm_num

/-- Primer 1, koraka 3 in 4: `p(3) = 0`, torej je 3 ničla in `p(x) = (x − 3)(x² + x − 2)`.
trditev: MAT-SS-3/polinomi#primer1
besedilo: »Odgovor: $x = 3$ je ničla, količnik je $k(x) = x^2 + x - 2$, zato $p(x) = (x - 3)(x^2 + x - 2)$.« -/
theorem primer1 : (3:ℝ) ^ 3 - 2 * 3 ^ 2 - 5 * 3 + 6 = 0 ∧ ∀ x : ℝ, x ^ 3 - 2 * x ^ 2 - 5 * x + 6 = (x - 3) * (x ^ 2 + x - 2) :=
  ⟨by norm_num, fun x => by ring⟩

/-- Primer 1, korak 3: spodnja vrstica za koeficiente 1, −2, −5, 6 in `a = 3` je 1, 1, −2, 0; zadnje število je 0 in enako `p(3)`.
trditev: MAT-SS-3/polinomi#primer1-zadnje
besedilo: »Zadnje število je $0$, torej $p(3) = 0$.« -/
theorem primer1_zadnje : izVrstice (vr [1, -2, -5, 6]) 3 = X ^ 3 - 2 * X ^ 2 - 5 * X + 6 ∧
    spodnja 3 (vr [1, -2, -5, 6]) 1 = 1 ∧ spodnja 3 (vr [1, -2, -5, 6]) 2 = -2 ∧ spodnja 3 (vr [1, -2, -5, 6]) 3 = 0 ∧
    (X ^ 3 - 2 * X ^ 2 - 5 * X + 6 : ℝ[X]).eval 3 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp only [izVrstice, vr, Finset.sum_range_succ, Finset.sum_range_zero, List.getD_cons_zero, List.getD_cons_succ,
    map_neg, map_one, map_ofNat]; ring
  all_goals norm_num [spodnja, vr]

/-- Primer 1: količnik pri deljenju z `x − 3` je `x² + x − 2`, ostanek 0.
trditev: MAT-SS-3/polinomi#primer1-deljenje
besedilo: »količnik je $k(x) = x^2 + x - 2$, zato $p(x) = (x - 3)(x^2 + x - 2)$« -/
theorem primer1_deljenje : (X ^ 3 - 2 * X ^ 2 - 5 * X + 6 : ℝ[X]) /ₘ (X - C 3) = X ^ 2 + X - 2 ∧ (X ^ 3 - 2 * X ^ 2 - 5 * X + 6 :
    ℝ[X]) %ₘ (X - C 3) = C 0 := deljenje_z_linearnim _ _ 3 0 (by simp only [map_ofNat, map_zero]; ring)

/-- Primer 2, koraki 2–4: deljenje `(x⁴ − 3x³ + x − 5) : (x² + 1)`; ostane `−3x³ − x² + x − 5`, nato `−x² + 4x − 5`, nato `4x − 4`.
trditev: MAT-SS-3/polinomi#primer2-koraki
besedilo: »$x^4 : x^2 = x^2$; $x^2(x^2 + 1) = x^4 + x^2$; ostane $-3x^3 - x^2 + x - 5$. 3. $-3x^3 : x^2 = -3x$; $-3x(x^2 + 1) = -3x^3 - 3x$; ostane $-x^2 + 4x - 5$. 4. $-x^2 : x^2 = -1$; $-1 \cdot (x^2 + 1) = -x^2 - 1$; ostane $4x - 4$.« -/
theorem primer2_koraki (x : ℝ) :
    x ^ 4 - 3 * x ^ 3 + x - 5 = (x ^ 2 + 1) * (x ^ 2 - 3 * x - 1) + (4 * x - 4) := by ring

/-- Primer 2, korak 2: x⁴ : x² = x², x²(x² + 1) = x⁴ + x²; od deljenca ostane −3x³ − x² + x − 5.
trditev: MAT-SS-3/polinomi#primer2-korak2
besedilo: »$x^4 : x^2 = x^2$; $x^2(x^2 + 1) = x^4 + x^2$; ostane $-3x^3 - x^2 + x - 5$.« -/
theorem primer2_korak2 : (X ^ 4 : ℝ[X]) = X ^ 2 * X ^ 2 ∧ (X ^ 2 * (X ^ 2 + 1) : ℝ[X]) = X ^ 4 + X ^ 2 ∧
    (X ^ 4 - 3 * X ^ 3 + X - 5 : ℝ[X]) - (X ^ 4 + X ^ 2) = -3 * X ^ 3 - X ^ 2 + X - 5 := ⟨by ring, by ring, by ring⟩

/-- Primer 2, korak 3: −3x³ : x² = −3x, −3x(x² + 1) = −3x³ − 3x; ostane −x² + 4x − 5.
trditev: MAT-SS-3/polinomi#primer2-korak3
besedilo: »$-3x^3 : x^2 = -3x$; $-3x(x^2 + 1) = -3x^3 - 3x$; ostane $-x^2 + 4x - 5$.« -/
theorem primer2_korak3 : (-3 * X ^ 3 : ℝ[X]) = X ^ 2 * (-3 * X) ∧ (-3 * X * (X ^ 2 + 1) : ℝ[X]) = -3 * X ^ 3 - 3 * X ∧
    (-3 * X ^ 3 - X ^ 2 + X - 5 : ℝ[X]) - (-3 * X ^ 3 - 3 * X) = -X ^ 2 + 4 * X - 5 := ⟨by ring, by ring, by ring⟩

/-- Primer 2, korak 4: −x² : x² = −1, −1·(x² + 1) = −x² − 1; ostane 4x − 4, ki je prve stopnje.
trditev: MAT-SS-3/polinomi#primer2-korak4
besedilo: »$-x^2 : x^2 = -1$; $-1 \cdot (x^2 + 1) = -x^2 - 1$; ostane $4x - 4$. Ta je prve stopnje, zato končamo.« -/
theorem primer2_korak4 : (-X ^ 2 : ℝ[X]) = X ^ 2 * (-1) ∧ (-1 * (X ^ 2 + 1) : ℝ[X]) = -X ^ 2 - 1 ∧ (-X ^ 2 + 4 * X - 5 :
    ℝ[X]) - (-X ^ 2 - 1) = 4 * X - 4 ∧ (4 * X - 4 : ℝ[X]).natDegree = 1 := ⟨by ring, by ring, by ring, by compute_degree!⟩

/-- Primer 2, korak 5: preizkus pri `x = 2`: `p(2) = −11` in `5·(−3) + 4 = −11`.
trditev: MAT-SS-3/polinomi#primer2-preizkus
besedilo: »Preizkus pri $x = 2$: $p(2) = -11$, desna stran $5 \cdot (-3) + 4 = -11$.« -/
theorem primer2_preizkus : (2:ℝ) ^ 4 - 3 * 2 ^ 3 + 2 - 5 = -11 ∧ ((2:ℝ) ^ 2 + 1) * (2 ^ 2 - 3 * 2 - 1) + (4 * 2 - 4) = 5 * (-3) + 4 ∧
    (5:ℝ) * (-3) + 4 = -11 := by norm_num

/-- Primer 2, odgovor: količnik je `x² − 3x − 1`, ostanek `4x − 4` (enolično, ostanek stopnje manj kot 2).
trditev: MAT-SS-3/polinomi#primer2-deljenje
besedilo: »Odgovor: $k(x) = x^2 - 3x - 1$, $r(x) = 4x - 4$.« -/
theorem primer2_deljenje : (X ^ 4 - 3 * X ^ 3 + X - 5 : ℝ[X]) /ₘ (X ^ 2 + C 1) = X ^ 2 - 3 * X - 1 ∧ (X ^ 4 - 3 * X ^ 3 + X - 5 :
    ℝ[X]) %ₘ (X ^ 2 + C 1) = C 4 * X + C (-4) := by
  apply div_modByMonic_unique _ _ (monic_X_pow_add_C 1 (by norm_num))
  refine ⟨by simp only [map_ofNat, map_neg, map_one]; ring, ?_⟩
  rw [degree_X_pow_add_C (by norm_num)]
  exact degree_linear_le.trans_lt (by norm_num)

/-- Primer 3, korak 1: kandidati za cele ničle so delitelji 15: `±1, ±3, ±5, ±15`.
trditev: MAT-SS-3/polinomi#primer3-kandidati
besedilo: »Kandidati so delitelji $15$: $\pm 1, \pm 3, \pm 5, \pm 15$.« -/
theorem primer3_kandidati (a : ℤ) : a ∣ 15 ↔ a ∈ ({1, -1, 3, -3, 5, -5, 15, -15} : Finset ℤ) :=   delitelji 15 (by norm_num) _ (by decide) (by decide) a

/-- Primer 3, obrazec: cela ničla `a` polinoma s celimi koeficienti deli prosti člen, polinom pa je `(t − a)·k(t)`.
trditev: MAT-SS-3/polinomi#primer3-obrazec
besedilo: »Cele ničle so med delitelji prostega člena; ko najdeš ničlo $a$, s Hornerjem dobiš $h(t) = (t - a)\,k(t)$.« -/
theorem primer3_obrazec (h : ℤ[X]) (a : ℤ) (ha : h.eval a = 0) : a ∣ h.coeff 0 ∧ ∃ k : ℤ[X], ∀ t :
    ℤ, h.eval t = (t - a) * k.eval t := by
  refine ⟨cela_nicla_deli_prosti_clen h a ha, ?_⟩
  obtain ⟨k, rfl⟩ := dvd_iff_isRoot.mpr ha
  exact ⟨k, fun t => by simp⟩
/-- Predpostavke trditve `primer3_obrazec` se dajo izpolniti (h = t³ − 7t² + 7t + 15, a = −1). -/
example := primer3_obrazec (X ^ 3 - 7 * X ^ 2 + 7 * X + 15) (-1) (by norm_num)

/-- Primer 3, koraka 2 in 3: `h(1) = 1 − 7 + 7 + 15 = 16`, `h(−1) = −1 − 7 − 7 + 15 = 0`; Horner z `a = −1`: `1`, `1·(−1) − 7 = −8`,
`−8·(−1) + 7 = 15`, `15·(−1) + 15 = 0`.
trditev: MAT-SS-3/polinomi#primer3-koraki
besedilo: »$h(1) = 1 - 7 + 7 + 15 = 16$, ni ničla. $h(-1) = -1 - 7 - 7 + 15 = 0$, je ničla. 3. Horner z $a = -1$: $1$; $1 \cdot (-1) - 7 = -8$; $-8 \cdot (-1) + 7 = 15$; $15 \cdot (-1) + 15 = 0$. Količnik je $t^2 - 8t + 15$.« -/
theorem primer3_koraki :
    (1:ℝ) ^ 3 - 7 * 1 ^ 2 + 7 * 1 + 15 = 1 - 7 + 7 + 15 ∧ (1:ℝ) - 7 + 7 + 15 = 16 ∧
    (-1:ℝ) ^ 3 - 7 * (-1) ^ 2 + 7 * (-1) + 15 = -1 - 7 - 7 + 15 ∧ (-1:ℝ) - 7 - 7 + 15 = 0 ∧
    (1:ℝ) * (-1) - 7 = -8 ∧ (-8:ℝ) * (-1) + 7 = 15 ∧ (15:ℝ) * (-1) + 15 = 0 := by norm_num

/-- Primer 3, korak 2: h(1) = 1 − 7 + 7 + 15 = 16 ≠ 0, h(−1) = −1 − 7 − 7 + 15 = 0.
trditev: MAT-SS-3/polinomi#primer3-poskusa
besedilo: »$h(1) = 1 - 7 + 7 + 15 = 16$, ni ničla. $h(-1) = -1 - 7 - 7 + 15 = 0$, je ničla.« -/
theorem primer3_poskusa (h : ℝ → ℝ) (hh : ∀ t, h t = t ^ 3 - 7 * t ^ 2 + 7 * t + 15) : h 1 = 1 - 7 + 7 + 15 ∧ h 1 = 16 ∧ h 1 ≠ 0 ∧
    h (-1) = -1 - 7 - 7 + 15 ∧ h (-1) = 0 := by simp only [hh]; norm_num
/-- Predpostavke trditve `primer3_poskusa` se dajo izpolniti (h je polinom iz primera). -/
example := primer3_poskusa _ fun _ => rfl

/-- Primer 3, korak 3: Hornerjeva spodnja vrstica za 1, −7, 7, 15 in a = −1 je 1, −8, 15, 0; količnik je t² − 8t + 15.
trditev: MAT-SS-3/polinomi#primer3-horner
besedilo: »Horner z $a = -1$: $1$; $1 \cdot (-1) - 7 = -8$; $-8 \cdot (-1) + 7 = 15$; $15 \cdot (-1) + 15 = 0$. Količnik je $t^2 - 8t + 15$.« -/
theorem primer3_horner : spodnja (-1) (vr [1, -7, 7, 15]) 0 = 1 ∧ spodnja (-1) (vr [1, -7, 7, 15]) 1 = 1 * (-1) - 7 ∧
    (1:ℝ) * (-1) - 7 = -8 ∧ spodnja (-1) (vr [1, -7, 7, 15]) 2 = -8 * (-1) + 7 ∧ (-8:ℝ) * (-1) + 7 = 15 ∧
    spodnja (-1) (vr [1, -7, 7, 15]) 3 = 15 * (-1) + 15 ∧ (15:ℝ) * (-1) + 15 = 0 ∧ (X ^ 3 - 7 * X ^ 2 + 7 * X + 15 :
    ℝ[X]) /ₘ (X - C (-1)) = X ^ 2 - 8 * X + 15 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  on_goal 8 => exact (deljenje_z_linearnim _ _ (-1) 0 (by simp only [map_neg, map_one, map_zero]; ring)).1
  all_goals norm_num [spodnja, vr]

/-- Primer 3, koraki 3–5: `h(t) = (t + 1)(t² − 8t + 15)`, `t² − 8t + 15 = (t − 3)(t − 5)` (`3·5 = 15`, `3 + 5 = 8`), torej `h(t) = (t +
1)(t − 3)(t − 5)`.
trditev: MAT-SS-3/polinomi#primer3-razcep
besedilo: »Kvadratni del razstavimo: $t^2 - 8t + 15 = (t - 3)(t - 5)$, ker $3 \cdot 5 = 15$ in $3 + 5 = 8$. 5. Torej $h(t) = (t + 1)(t - 3)(t - 5)$« -/
theorem primer3_razcep (t : ℝ) : t ^ 3 - 7 * t ^ 2 + 7 * t + 15 = (t + 1) * (t ^ 2 - 8 * t + 15) ∧
    t ^ 2 - 8 * t + 15 = (t - 3) * (t - 5) ∧ (3:ℝ) * 5 = 15 ∧ (3:ℝ) + 5 = 8 ∧ t ^ 3 - 7 * t ^ 2 + 7 * t + 15 = (t + 1) * (t - 3) * (t -
    5) := ⟨by ring, by ring, by norm_num, by norm_num, by ring⟩

/-- Primer 3, korak 4: t² − 8t + 15 = (t − 3)(t − 5), ker je 3·5 = 15 in 3 + 5 = 8 (razcep (t − a)(t − b) da vsoto in produkt).
trditev: MAT-SS-3/polinomi#primer3-kvadratni
besedilo: »Kvadratni del razstavimo: $t^2 - 8t + 15 = (t - 3)(t - 5)$, ker $3 \cdot 5 = 15$ in $3 + 5 = 8$.« -/
theorem primer3_kvadratni : (∀ t : ℝ, t ^ 2 - 8 * t + 15 = (t - 3) * (t - 5)) ∧ (3:ℝ) * 5 = 15 ∧ (3:ℝ) + 5 = 8 ∧ ∀ a b t :
    ℝ, a * b = 15 → a + b = 8 → t ^ 2 - 8 * t + 15 = (t - a) * (t - b) :=
  ⟨fun t => by ring, by norm_num, by norm_num, fun a b t h1 h2 => by linear_combination t * h2 - h1⟩
/-- Predpostavke trditve `primer3_kvadratni` se dajo izpolniti (a = 3, b = 5). -/
example := primer3_kvadratni.2.2.2 3 5 1 (by norm_num) (by norm_num)

/-- Primer 3, korak 5: ničle `h` so natanko −1, 3 in 5.
trditev: MAT-SS-3/polinomi#primer3-nicle
besedilo: »Torej $h(t) = (t + 1)(t - 3)(t - 5)$, ničle so $-1$, $3$ in $5$.« -/
theorem primer3_nicle (t : ℝ) : t ^ 3 - 7 * t ^ 2 + 7 * t + 15 = 0 ↔ t = -1 ∨ t = 3 ∨ t = 5 := by
  rw [← tri_nicle]; constructor <;> intro h <;> linear_combination h

/-- Primer 3, korak 6: edina ničla polinoma h zunaj časa popravka 0 ≤ t ≤ 6 je t = −1, ki je pred začetkom (t < 0).
trditev: MAT-SS-3/polinomi#primer3-izlocena
besedilo: »Ničla $t = -1$ je pred začetkom popravka, zato je za nalogo nesmiselna.« -/
theorem primer3_izlocena (t : ℝ) : t ^ 3 - 7 * t ^ 2 + 7 * t + 15 = 0 ∧ ¬(0 ≤ t ∧ t ≤ 6) ↔ t = -1 ∧ t < 0 := by
  rw [primer3_nicle]
  constructor
  · rintro ⟨rfl | rfl | rfl, h⟩
    · norm_num
    all_goals exact absurd (by norm_num) h
  · rintro ⟨rfl, _⟩; norm_num

/-- Primer 3, koraka 6 in 7: za `0 ≤ t ≤ 6` je sonda na tirnici natanko pri `t = 3` in `t = 5` minut.
trditev: MAT-SS-3/polinomi#primer3-odgovor
besedilo: »Odgovor: sonda je na tirnici $3$ minute in $5$ minut po začetku popravka.« -/
theorem primer3_odgovor (t : ℝ) (h0 : 0 ≤ t) (_h6 : t ≤ 6) : t ^ 3 - 7 * t ^ 2 + 7 * t + 15 = 0 ↔ t = 3 ∨ t = 5 := by
  rw [primer3_nicle, or_iff_right (by linarith)]
/-- Predpostavke trditve `primer3_odgovor` se dajo izpolniti. -/
example := primer3_odgovor 3 (by norm_num) (by norm_num)

/-- Primer 4, obrazec: x + 2 = x − (−2), zato je ostanek pri deljenju z x + 2 vrednost p(−2), za vsak polinom p.
trditev: MAT-SS-3/polinomi#primer4-obrazec
besedilo: »$x + 2 = x - (-2)$, zato Horner z $a = -2$; ostanek $r = p(-2)$.« -/
theorem primer4_obrazec : (X + C 2 : ℝ[X]) = X - C (-2) ∧ ∀ p : ℝ[X], p %ₘ (X + C 2) = C (p.eval (-2)) := by
  have h : (X + C 2 : ℝ[X]) = X - C (-2) := by simp
  exact ⟨h, fun p => by rw [h, modByMonic_X_sub_C_eq_C_eval]⟩

/-- Primer 4, korak 1: koeficienti p = 2x³ + x² − 8x + 1 od najvišje potence so 2, 1, −8, 1; x + 2 je 0 pri a = −2.
trditev: MAT-SS-3/polinomi#primer4-koeficienti
besedilo: »Vzamemo $a = -2$, v zgornjo vrstico napišemo koeficiente $2, 1, -8, 1$.« -/
theorem primer4_koeficienti : (2 * X ^ 3 + X ^ 2 - 8 * X + 1 : ℝ[X]) = izVrstice (vr [2, 1, -8, 1]) 3 ∧ ∀ a : ℝ, a + 2 = 0 ↔
    a = -2 := by
  refine ⟨?_, fun a => by constructor <;> intro h <;> linarith⟩
  simp only [izVrstice, vr, Finset.sum_range_succ, Finset.sum_range_zero, List.getD_cons_zero, List.getD_cons_succ,
    map_neg, map_one, map_ofNat]; ring

/-- Primer 4, korak 2: spodnja vrstica se začne z 2, naslednje število je 2·(−2) + 1 = −3.
trditev: MAT-SS-3/polinomi#primer4-prva-koraka
besedilo: »Prepišemo $2$, nato $2 \cdot (-2) + 1 = -3$.« -/
theorem primer4_prva_koraka : spodnja (-2) (vr [2, 1, -8, 1]) 0 = 2 ∧ spodnja (-2) (vr [2, 1, -8, 1]) 1 = 2 * (-2) + 1 ∧
    (2:ℝ) * (-2) + 1 = -3 := by refine ⟨?_, ?_, ?_⟩ <;> norm_num [spodnja, vr]

/-- Ponovitev: pri deljenju z x + 2 je ostanek p(−2) in ne p(2); pri p = x sta to različni števili −2 in 2.
trditev: MAT-SS-3/polinomi#ponovitev-predznak
besedilo: »Pri deljenju z $x + 2$ vzemi $a = -2$, ne $2$.« -/
theorem ponovitev_predznak : (∀ p : ℝ[X], p %ₘ (X + C 2) = C (p.eval (-2))) ∧ ∃ p : ℝ[X], p %ₘ (X + C 2) ≠ C (p.eval 2) := by
  refine ⟨primer4_obrazec.2, X, ?_⟩
  rw [primer4_obrazec.2, Ne, C_inj]; norm_num

/-- Primer 4: Horner z `a = −2` na `2, 1, −8, 1`: `2·(−2) + 1 = −3`, `−3·(−2) − 8 = −2`, `−2·(−2) + 1 = 5`; preizkus `p(−2) = −16 + 4 +
16 + 1 = 5`.
trditev: MAT-SS-3/polinomi#primer4-koraki
besedilo: »$-3 \cdot (-2) - 8 = -2$ in $-2 \cdot (-2) + 1 = 5$. Količnik je $2x^2 - 3x - 2$, ostanek $5$. Preizkus: $p(-2) = -16 + 4 + 16 + 1 = 5$.« -/
theorem primer4_koraki : (2:ℝ) * (-2) + 1 = -3 ∧ (-3:ℝ) * (-2) - 8 = -2 ∧ (-2:ℝ) * (-2) + 1 = 5 ∧
    (2:ℝ) * (-2) ^ 3 + (-2) ^ 2 - 8 * (-2) + 1 = -16 + 4 + 16 + 1 ∧ (-16:ℝ) + 4 + 16 + 1 = 5 := by norm_num

/-- Primer 4: pri deljenju z `x + 2 = x − (−2)` je količnik `2x² − 3x − 2`, ostanek 5.
trditev: MAT-SS-3/polinomi#primer4-deljenje
besedilo: »Količnik je $2x^2 - 3x - 2$, ostanek $5$.« -/
theorem primer4_deljenje : (2 * X ^ 3 + X ^ 2 - 8 * X + 1 : ℝ[X]) /ₘ (X - C (-2)) = 2 * X ^ 2 - 3 * X - 2 ∧
    (2 * X ^ 3 + X ^ 2 - 8 * X + 1 : ℝ[X]) %ₘ (X - C (-2)) = C 5 :=
  deljenje_z_linearnim _ _ (-2) 5 (by simp only [map_ofNat, map_neg]; ring)

/-- Primer 5, obrazec: polinom tretje stopnje z vodilnim koeficientom 1 je (x − z₁)(x − z₂)(x − z₃) s kompleksnimi ničlami; pri realnih
koeficientih je z z ničla tudi z̄.
trditev: MAT-SS-3/polinomi#primer5-obrazec
besedilo: »$p(x) = (x - z_1)(x - z_2)(x - z_3)$; pri realnih koeficientih je z $z$ ničla tudi $\bar{z}$.« -/
theorem primer5_obrazec (p : ℝ[X]) (hm : p.Monic) (hd : p.natDegree = 3) : (∃ z₁ z₂ z₃ :
    ℂ, p.map (algebraMap ℝ ℂ) = (X - C z₁) * (X - C z₂) * (X - C z₃)) ∧ ∀ z : ℂ, aeval z p = 0 → aeval (starRingEnd ℂ z) p = 0 := by
  refine ⟨?_, konjugirana_nicla p⟩
  obtain ⟨h1, h2⟩ := razcep_nad_C (p.map (algebraMap ℝ ℂ))
  rw [natDegree_map, hd] at h1
  obtain ⟨a, b, c, h⟩ := Multiset.card_eq_three.mp h1
  rw [(hm.map _).leadingCoeff, h] at h2
  exact ⟨a, b, c, by rw [h2]; simp [mul_assoc]⟩
/-- Predpostavke trditve `primer5_obrazec` se dajo izpolniti (p = x³, z = 0). -/
example := (primer5_obrazec (X ^ 3) (monic_X_pow 3) (natDegree_X_pow 3)).2 0 (by simp)

/-- Primer 5, korak 1: realni polinom stopnje 3 z ničlama 2 in 1 + i ima natanko ničle 2, 1 + i in 1 − i = conj(1 + i).
trditev: MAT-SS-3/polinomi#primer5-nicle
besedilo: »Koeficienti so realni, zato je ničla tudi $\overline{1 + i} = 1 - i$. Ničle so $2$, $1 + i$ in $1 - i$. Več jih ni, ker ima polinom stopnje $3$ natanko tri.« -/
theorem primer5_nicle (p : ℝ[X]) (hd : p.natDegree = 3) (h2 : aeval (2 : ℂ) p = 0) (hi : aeval (1 + Complex.I) p = 0) :
    starRingEnd ℂ (1 + Complex.I) = 1 - Complex.I ∧ (p.map (algebraMap ℝ ℂ)).roots = {2, 1 + Complex.I, 1 - Complex.I} := by
  have hc' : starRingEnd ℂ (1 + Complex.I) = 1 - Complex.I := by
    simp [map_add, Complex.conj_I, sub_eq_add_neg]
  refine ⟨hc', ?_⟩
  have hc := konjugirana_nicla p _ hi
  rw [hc'] at hc
  have hne1 : (2 : ℂ) ≠ 1 + Complex.I := by simp [Complex.ext_iff]
  have hne2 : (2 : ℂ) ≠ 1 - Complex.I := by simp [Complex.ext_iff]
  have hne3 : (1 + Complex.I : ℂ) ≠ 1 - Complex.I := by simp [Complex.ext_iff]; norm_num
  have h := (razlicne_nicle p (by rintro rfl; simp at hd) {2, 1 + Complex.I, 1 - Complex.I} (by simp [h2, hi, hc])).1
  rw [show ({2, 1 + Complex.I, 1 - Complex.I} : Finset ℂ).val = {2, 1 + Complex.I, 1 - Complex.I} by
    simp [Finset.insert_val, hne1, hne2, hne3]] at h
  exact (Multiset.eq_of_le_of_card_le h (by
    have := card_roots' (p.map (algebraMap ℝ ℂ)); rw [natDegree_map, hd] at this; simpa using this)).symm
/-- Predpostavke trditve `primer5_nicle` se dajo izpolniti (p = (x − 2)(x² − 2x + 2)). -/
example := primer5_nicle ((X - C 2) * (X ^ 2 - C 2 * X + C 2)) (by compute_degree!) (by simp)
  (by simp; right; linear_combination Complex.I_sq)

/-- Primer 5, korak 2: `(x − 1 − i)(x − 1 + i) = (x − 1)² − i² = x² − 2x + 2`.
trditev: MAT-SS-3/polinomi#primer5-konjugirana
besedilo: »$(x - 1 - i)(x - 1 + i) = (x - 1)^2 - i^2 = x^2 - 2x + 2$« -/
theorem primer5_konjugirana (x : ℂ) : (x - 1 - Complex.I) * (x - 1 + Complex.I) = x ^ 2 - 2 * x + 2 := by
  calc (x - 1 - Complex.I) * (x - 1 + Complex.I) = (x - 1) ^ 2 - Complex.I ^ 2 := by ring
    _ = x ^ 2 - 2 * x + 2 := by rw [Complex.I_sq]; ring

/-- Primer 5, koraka 3 in 4: `(x − 2)(x² − 2x + 2) = x³ − 4x² + 6x − 4`; preizkus `p(2) = 8 − 16 + 12 − 4 = 0`.
trditev: MAT-SS-3/polinomi#primer5-razvoj
besedilo: »$p(x) = (x - 2)(x^2 - 2x + 2) = x^3 - 4x^2 + 6x - 4$. 4. Preizkus: $p(2) = 8 - 16 + 12 - 4 = 0$.« -/
theorem primer5_razvoj : (∀ x : ℝ, (x - 2) * (x ^ 2 - 2 * x + 2) = x ^ 3 - 4 * x ^ 2 + 6 * x - 4) ∧
    (2:ℝ) ^ 3 - 4 * 2 ^ 2 + 6 * 2 - 4 = 8 - 16 + 12 - 4 ∧ (8:ℝ) - 16 + 12 - 4 = 0 := ⟨fun x => by ring, by norm_num, by norm_num⟩

/-- Primer 5, korak 3: p(x) = (x − 2)(x² − 2x + 2) = x³ − 4x² + 6x − 4 (enakost polinomov).
trditev: MAT-SS-3/polinomi#primer5-produkt
besedilo: »$p(x) = (x - 2)(x^2 - 2x + 2) = x^3 - 4x^2 + 6x - 4$.« -/
theorem primer5_produkt : ((X - 2) * (X ^ 2 - 2 * X + 2) : ℝ[X]) = X ^ 3 - 4 * X ^ 2 + 6 * X - 4 := by ring

/-- Primer 5, korak 4: preizkus p(2) = 8 − 16 + 12 − 4 = 0.
trditev: MAT-SS-3/polinomi#primer5-preizkus
besedilo: »Preizkus: $p(2) = 8 - 16 + 12 - 4 = 0$.« -/
theorem primer5_preizkus : (X ^ 3 - 4 * X ^ 2 + 6 * X - 4 : ℝ[X]).eval 2 = 8 - 16 + 12 - 4 ∧
    (8:ℝ) - 16 + 12 - 4 = 0 := by norm_num

/-- Primer 5 (enoličnost): edini polinom tretje stopnje z realnimi koeficienti in vodilnim koeficientom 1 z ničlama 2 in `1 + i` je `x³
− 4x² + 6x − 4` (ničle so 2, `1 + i`, `1 − i` in več jih ni).
trditev: MAT-SS-3/polinomi#primer5-enolicnost
besedilo: »Odgovor: $p(x) = x^3 - 4x^2 + 6x - 4$.« -/
theorem primer5_enolicnost (p : ℝ[X]) (hm : p.Monic) (hd : p.natDegree = 3) (h2 : aeval (2 : ℂ) p = 0) (hi :
    aeval (1 + Complex.I) p = 0) : p = X ^ 3 - 4 * X ^ 2 + 6 * X - 4 := by
  set P := p.map (algebraMap ℝ ℂ) with hPdef
  have hPm : P.Monic := hm.map _
  have hPd : P.natDegree = 3 := by rw [hPdef, natDegree_map]; exact hd
  have hroots : P.roots = {2, 1 + Complex.I, 1 - Complex.I} := (primer5_nicle p hd h2 hi).2
  have hprod := prod_multiset_X_sub_C_of_monic_of_roots_card_eq hPm (by rw [hroots, hPd]; rfl)
  rw [hroots] at hprod
  simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.prod_cons, Multiset.map_singleton,
    Multiset.prod_singleton] at hprod
  have hq : (X - C (1 + Complex.I)) * (X - C (1 - Complex.I)) = (X ^ 2 - 2 * X + 2 : ℂ[X]) := by
    have e : (C Complex.I * C Complex.I : ℂ[X]) = -1 := by rw [← C_mul, Complex.I_mul_I, map_neg, map_one]
    simp only [map_add, map_sub, map_one]; linear_combination -e
  apply map_injective (algebraMap ℝ ℂ) (algebraMap ℝ ℂ).injective
  rw [← hPdef, ← hprod, hq]
  simp only [Polynomial.map_sub, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow, map_X,
    Polynomial.map_ofNat, map_ofNat]
  ring
/-- Predpostavke trditve `primer5_enolicnost` se dajo izpolniti. -/
example := primer5_enolicnost (X ^ 3 - 4 * X ^ 2 + 6 * X - 4) (by monicity!) (by compute_degree!)
  (by simp only [map_add, map_sub, map_mul, map_pow, aeval_X, map_ofNat]; norm_num)
  (by simp only [map_add, map_sub, map_mul, map_pow, aeval_X, map_ofNat]
      linear_combination (Complex.I - 1) * Complex.I_sq)

/-! ## Pogoste napake -/

/-- Pogoste napake (manjkajoča potenca): koeficienti `2x³ − 5x + 3` od najvišje potence so 2, 0, −5, 3.
trditev: MAT-SS-3/polinomi#napaka-manjkajoca-potenca
besedilo: »Vsaka potenca od najvišje do $x^0$ mora imeti svoje mesto, zato $2, 0, -5, 3$.« -/
theorem napaka_manjkajoca_potenca : (2 * X ^ 3 - 5 * X + 3 : ℝ[X]).coeff 3 = 2 ∧ (2 * X ^ 3 - 5 * X + 3 : ℝ[X]).coeff 2 = 0 ∧
    (2 * X ^ 3 - 5 * X + 3 : ℝ[X]).coeff 1 = -5 ∧ (2 * X ^ 3 - 5 * X + 3 : ℝ[X]).coeff 0 = 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [coeff_X, coeff_X_pow]

/-- Pogoste napake (predznak `a`): delitelj `x + 2` je enak 0 natanko pri `x = −2`.
trditev: MAT-SS-3/polinomi#napaka-predznak
besedilo: »Algoritem pa računa v točki, kjer je delitelj enak $0$: $x + 2 = 0$ pri $x = -2$.« -/
theorem napaka_predznak (x : ℝ) : x + 2 = 0 ↔ x = -2 := by constructor <;> intro h <;> linarith

/-- Pogoste napake (odštevanje celega oklepaja): `−3x² − (−4x²) = x²`, ne `−7x²`.
trditev: MAT-SS-3/polinomi#napaka-odstevanje
besedilo: »Odštevaš cel oklepaj, zato se spremenijo vsi predznaki: $-3x^2 - (-4x^2) = x^2$.« -/
theorem napaka_odstevanje (x : ℝ) : -3 * x ^ 2 - (-4 * x ^ 2) = x ^ 2 := by ring

/-- Pogoste napake (kandidati samo pozitivni): v Primeru 3 je ničla tudi negativni kandidat −1.
trditev: MAT-SS-3/polinomi#napaka-negativni
besedilo: »Kdor preizkusi le $1, 3, 5, 15$, v Primeru 3 spregleda ničlo $-1$.« -/
theorem napaka_negativni : (-1:ℝ) ^ 3 - 7 * (-1) ^ 2 + 7 * (-1) + 15 = 0 := by norm_num

/-- Pogoste napake in Ustno vprašanje 3: `x³ + x = x(x² + 1)` ima eno samo realno ničlo, 0, ker je `x² + 1 > 0`.
trditev: MAT-SS-3/polinomi#x3-plus-x
besedilo: »Primer je $p(x) = x^3 + x = x(x^2 + 1)$: faktor $x^2 + 1$ je vedno pozitiven, zato je edina realna ničla $0$.« -/
theorem x3_plus_x (x : ℝ) : x ^ 3 + x = x * (x ^ 2 + 1) ∧ 0 < x ^ 2 + 1 ∧ (x ^ 3 + x = 0 ↔ x = 0) := by
  have hp : 0 < x ^ 2 + 1 := by positivity
  exact ⟨by ring, hp, by rw [show x ^ 3 + x = x * (x ^ 2 + 1) by ring, mul_eq_zero, or_iff_left hp.ne']⟩

/-- Pogoste napake in Ustno vprašanje 3: `x³ + x` ima stopnjo 3 in eno samo realno ničlo, 0.
trditev: MAT-SS-3/polinomi#x3-plus-x-stopnja
besedilo: »»Stopnja $3$ pomeni tri ničle.«** Stopnja pove, koliko ničel je **največ**. Polinom $x^3 + x$ ima eno samo realno ničlo, $0$.« -/
theorem x3_plus_x_stopnja : (X ^ 3 + X : ℝ[X]).natDegree = 3 ∧ ∀ x : ℝ, (X ^ 3 + X : ℝ[X]).eval x = 0 ↔ x = 0 :=
  ⟨by compute_degree!, fun x => by simpa using (x3_plus_x x).2.2⟩

/-! ## Za maturo -/

/-- Naloga 1, koraki 1 in 2: `x³ + mx² − 4x + 12` je deljiv z `x − 2` natanko tedaj, ko `p(2) = 8 + 4m − 8 + 12 = 4m + 12 = 0`, torej
`m = −3`.
trditev: MAT-SS-3/polinomi#matura1
besedilo: »$p(2) = 8 + 4m - 8 + 12 = 4m + 12$. Iz $4m + 12 = 0$ sledi $m = -3$.« -/
theorem matura1 (m : ℝ) : X - C 2 ∣ (X ^ 3 + C m * X ^ 2 - 4 * X + 12 : ℝ[X]) ↔ m = -3 := by
  have hp : (X ^ 3 + C m * X ^ 2 - 4 * X + 12 : ℝ[X]).eval 2 = 4 * m + 12 := by
    simp; ring
  rw [dvd_iff_isRoot, IsRoot.def, hp]
  have : (2:ℝ) ^ 3 + 4 * m - 8 + 12 = 4 * m + 12 := by ring
  constructor <;> intro h <;> linarith

/-- Naloga 1, korak 1: za vsak m je p = x³ + mx² − 4x + 12 deljiv z x − 2 natanko tedaj, ko je p(2) = 0.
trditev: MAT-SS-3/polinomi#matura1-pogoj
besedilo: »Po izreku o ostanku je $p$ deljiv z $x - 2$ natanko tedaj, ko je $p(2) = 0$.« -/
theorem matura1_pogoj (m : ℝ) : X - C 2 ∣ (X ^ 3 + C m * X ^ 2 - 4 * X + 12 : ℝ[X]) ↔
    (X ^ 3 + C m * X ^ 2 - 4 * X + 12 : ℝ[X]).eval 2 = 0 := (nicla_iff_deljiv _ 2).symm

/-- Naloga 1, korak 2: `p(2) = 8 + 4m − 8 + 12 = 4m + 12`.
trditev: MAT-SS-3/polinomi#matura1-p2
besedilo: »$p(2) = 8 + 4m - 8 + 12 = 4m + 12$.« -/
theorem matura1_p2 (m : ℝ) : (2:ℝ) ^ 3 + m * 2 ^ 2 - 4 * 2 + 12 = 8 + 4 * m - 8 + 12 ∧
    8 + 4 * m - 8 + 12 = 4 * m + 12 := ⟨by ring, by ring⟩

/-- Naloga 1, korak 3: Horner z `a = 2` na `1, −3, −4, 12`: `1·2 − 3 = −1`, `−1·2 − 4 = −6`, `−6·2 + 12 = 0`; količnik je `x² − x − 6`.
trditev: MAT-SS-3/polinomi#matura1-horner
besedilo: »Hornerjev algoritem z $a = 2$ na koeficientih $1, -3, -4, 12$: $1$; $1 \cdot 2 - 3 = -1$; $-1 \cdot 2 - 4 = -6$; $-6 \cdot 2 + 12 = 0$. 4. Odgovor: $m = -3$, količnik je $k(x) = x^2 - x - 6$.« -/
theorem matura1_horner : (1:ℝ) * 2 - 3 = -1 ∧ (-1:ℝ) * 2 - 4 = -6 ∧ (-6:ℝ) * 2 + 12 = 0 ∧ (X ^ 3 - 3 * X ^ 2 - 4 * X + 12 :
    ℝ[X]) /ₘ (X - C 2) = X ^ 2 - X - 6 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  exact (deljenje_z_linearnim _ _ 2 0 (by simp only [map_ofNat, map_zero]; ring)).1

/-- Naloga 1, korak 3: Hornerjeva spodnja vrstica za 1, −3, −4, 12 in a = 2 je 1, −1, −6, 0.
trditev: MAT-SS-3/polinomi#matura1-shema
besedilo: »Hornerjev algoritem z $a = 2$ na koeficientih $1, -3, -4, 12$: $1$; $1 \cdot 2 - 3 = -1$; $-1 \cdot 2 - 4 = -6$; $-6 \cdot 2 + 12 = 0$.« -/
theorem matura1_shema : spodnja 2 (vr [1, -3, -4, 12]) 0 = 1 ∧ spodnja 2 (vr [1, -3, -4, 12]) 1 = 1 * 2 - 3 ∧
    (1:ℝ) * 2 - 3 = -1 ∧ spodnja 2 (vr [1, -3, -4, 12]) 2 = -1 * 2 - 4 ∧ (-1:ℝ) * 2 - 4 = -6 ∧
    spodnja 2 (vr [1, -3, -4, 12]) 3 = -6 * 2 + 12 ∧ (-6:ℝ) * 2 + 12 = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [spodnja, vr]

/-- Naloga 2 a): `p(3) = 54 − 27 − 33 + 6 = 0`.
trditev: MAT-SS-3/polinomi#matura2a
besedilo: »$p(3) = 54 - 27 - 33 + 6 = 0$, zato je $3$ ničla.« -/
theorem matura2a : (2:ℝ) * 3 ^ 3 - 3 * 3 ^ 2 - 11 * 3 + 6 = 54 - 27 - 33 + 6 ∧ (54:ℝ) - 27 - 33 + 6 = 0 := by norm_num

/-- Naloga 2 b), korak 2: Horner z `a = 3` na `2, −3, −11, 6`: `2·3 − 3 = 3`, `3·3 − 11 = −2`, `−2·3 + 6 = 0`; količnik `2x² + 3x − 2`.
trditev: MAT-SS-3/polinomi#matura2b-horner
besedilo: »b) Hornerjev algoritem z $a = 3$ na koeficientih $2, -3, -11, 6$: $2$; $2 \cdot 3 - 3 = 3$; $3 \cdot 3 - 11 = -2$; $-2 \cdot 3 + 6 = 0$. Količnik je $2x^2 + 3x - 2$.« -/
theorem matura2b_horner : (2:ℝ) * 3 - 3 = 3 ∧ (3:ℝ) * 3 - 11 = -2 ∧ (-2:ℝ) * 3 + 6 = 0 ∧ (2 * X ^ 3 - 3 * X ^ 2 - 11 * X + 6 :
    ℝ[X]) /ₘ (X - C 3) = 2 * X ^ 2 + 3 * X - 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  exact (deljenje_z_linearnim _ _ 3 0 (by simp only [map_ofNat, map_zero]; ring)).1

/-- Naloga 2 b), korak 3: `x = (−3 ± √(9 + 16))/4 = (−3 ± 5)/4`, torej `1/2` ali `−2`, in `2x² + 3x − 2 = (2x − 1)(x + 2)`; to sta
edini ničli.
trditev: MAT-SS-3/polinomi#matura2b-kvadratna
besedilo: »b) Ničle količnika: $x = \dfrac{-3 \pm \sqrt{9 + 16}}{4} = \dfrac{-3 \pm 5}{4}$, torej $x = \dfrac{1}{2}$ ali $x = -2$. Zato je $2x^2 + 3x - 2 = (2x - 1)(x + 2)$.« -/
theorem matura2b_kvadratna : Real.sqrt (9 + 16) = 5 ∧ ((-3:ℝ) + 5) / 4 = 1 / 2 ∧ ((-3:ℝ) - 5) / 4 = -2 ∧ (∀ x :
    ℝ, 2 * x ^ 2 + 3 * x - 2 = (2 * x - 1) * (x + 2)) ∧ ∀ x : ℝ, 2 * x ^ 2 + 3 * x - 2 = 0 ↔ x = 1 / 2 ∨ x = -2 := by
  refine ⟨?_, by norm_num, by norm_num, fun x => by ring, fun x => ?_⟩
  · rw [show (9:ℝ) + 16 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show 2 * x ^ 2 + 3 * x - 2 = 2 * ((x - 1 / 2) * (x - -2)) by ring, mul_eq_zero_iff_left two_ne_zero,
      mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Naloga 2 b), korak 4 (in `<<RACUN`): `p(x) = (x − 3)(2x − 1)(x + 2)`, ničle so natanko 3, 1/2 in −2.
trditev: MAT-SS-3/polinomi#matura2b
besedilo: »b) $p(x) = (x - 3)(2x - 1)(x + 2)$; ničle so $3$, $\dfrac{1}{2}$ in $-2$.« -/
theorem matura2b (x : ℝ) : 2 * x ^ 3 - 3 * x ^ 2 - 11 * x + 6 = (x - 3) * (2 * x - 1) * (x + 2) ∧
    (2 * x ^ 3 - 3 * x ^ 2 - 11 * x + 6 = 0 ↔ x = 3 ∨ x = 1 / 2 ∨ x = -2) := by
  refine ⟨by ring, ?_⟩
  rw [show 2 * x ^ 3 - 3 * x ^ 2 - 11 * x + 6 = 2 * ((x - 3) * (x - 1 / 2) * (x - -2)) by ring,
    mul_eq_zero_iff_left two_ne_zero, tri_nicle]

/-- Naloga 2 c), koraki 5–6: deljenje z `x² − 1`; ostane `−3x² − 9x + 6`, nato `−9x + 3`.
trditev: MAT-SS-3/polinomi#matura2c-koraki
besedilo: »c) $2x^3 : x^2 = 2x$; $2x(x^2 - 1) = 2x^3 - 2x$; ostane $-3x^2 - 9x + 6$. 6. c) $-3x^2 : x^2 = -3$; $-3(x^2 - 1) = -3x^2 + 3$; ostane $-9x + 3$, ki je prve stopnje, zato končamo.« -/
theorem matura2c_koraki (x : ℝ) :
    2 * x ^ 3 - 3 * x ^ 2 - 11 * x + 6 = (x ^ 2 - 1) * (2 * x - 3) + (-9 * x + 3) := by ring

/-- Naloga 2 c), korak 5: 2x³ : x² = 2x, 2x(x² − 1) = 2x³ − 2x; od deljenca ostane −3x² − 9x + 6.
trditev: MAT-SS-3/polinomi#matura2c-korak5
besedilo: »c) $2x^3 : x^2 = 2x$; $2x(x^2 - 1) = 2x^3 - 2x$; ostane $-3x^2 - 9x + 6$.« -/
theorem matura2c_korak5 : (2 * X ^ 3 : ℝ[X]) = X ^ 2 * (2 * X) ∧ (2 * X * (X ^ 2 - 1) : ℝ[X]) = 2 * X ^ 3 - 2 * X ∧
    (2 * X ^ 3 - 3 * X ^ 2 - 11 * X + 6 : ℝ[X]) - (2 * X ^ 3 - 2 * X) = -3 * X ^ 2 - 9 * X + 6 := ⟨by ring, by ring, by ring⟩

/-- Naloga 2 c), korak 6: −3x² : x² = −3, −3(x² − 1) = −3x² + 3; ostane −9x + 3, ki je prve stopnje.
trditev: MAT-SS-3/polinomi#matura2c-korak6
besedilo: »c) $-3x^2 : x^2 = -3$; $-3(x^2 - 1) = -3x^2 + 3$; ostane $-9x + 3$, ki je prve stopnje, zato končamo.« -/
theorem matura2c_korak6 : (-3 * X ^ 2 : ℝ[X]) = X ^ 2 * (-3) ∧ (-3 * (X ^ 2 - 1) : ℝ[X]) = -3 * X ^ 2 + 3 ∧
    (-3 * X ^ 2 - 9 * X + 6 : ℝ[X]) - (-3 * X ^ 2 + 3) = -9 * X + 3 ∧ (-9 * X + 3 : ℝ[X]).natDegree = 1 :=
  ⟨by ring, by ring, by ring, by compute_degree!⟩

/-- Naloga 2 c), korak 7: preizkus pri `x = 1`: `p(1) = 2 − 3 − 11 + 6 = −6` in ostanek `−9 + 3 = −6`.
trditev: MAT-SS-3/polinomi#matura2c-preizkus
besedilo: »c) Preizkus pri $x = 1$, kjer je $x^2 - 1 = 0$: $p(1) = 2 - 3 - 11 + 6 = -6$ in ostanek $-9 + 3 = -6$. Ujema se.« -/
theorem matura2c_preizkus : (2:ℝ) * 1 ^ 3 - 3 * 1 ^ 2 - 11 * 1 + 6 = 2 - 3 - 11 + 6 ∧
    (2:ℝ) - 3 - 11 + 6 = -6 ∧ (-9:ℝ) + 3 = -6 := by norm_num

/-- Naloga 2 c), odgovor: količnik `2x − 3`, ostanek `−9x + 3` (enolično).
trditev: MAT-SS-3/polinomi#matura2c
besedilo: »pri deljenju z $x^2 - 1$ je količnik $2x - 3$, ostanek $-9x + 3$« -/
theorem matura2c : (2 * X ^ 3 - 3 * X ^ 2 - 11 * X + 6 : ℝ[X]) /ₘ (X ^ 2 + C (-1)) = 2 * X - 3 ∧
    (2 * X ^ 3 - 3 * X ^ 2 - 11 * X + 6 : ℝ[X]) %ₘ (X ^ 2 + C (-1)) = C (-9) * X + C 3 := by
  apply div_modByMonic_unique _ _ (monic_X_pow_add_C (-1) (by norm_num))
  refine ⟨by simp only [map_ofNat, map_neg, map_one]; ring, ?_⟩
  rw [degree_X_pow_add_C (by norm_num)]
  exact degree_linear_le.trans_lt (by norm_num)

/-- Naloga 3 a), korak 1: ko iz kartona [0, 16] × [0, 10] odrežemo vogale s stranico x in robove zapognemo, je škatla kvader [x, 16 −
x] × [x, 10 − x] × [0, x]; dno meri (16 − 2x) krat (10 − 2x), prostornina je x(16 − 2x)(10 − 2x).
trditev: MAT-SS-3/polinomi#matura3a-prostornina
besedilo: »a) Dno škatle meri $(16 - 2x)$ krat $(10 - 2x)$, višina je $x$. Zato $V(x) = x(16 - 2x)(10 - 2x)$.« -/
theorem matura3a_prostornina (x : ℝ) (_h0 : 0 < x) (h5 : x < 5) :
    (16 - x) - x = 16 - 2 * x ∧ (10 - x) - x = 10 - 2 * x ∧
    MeasureTheory.volume (Set.Icc (![x, x, 0] : Fin 3 → ℝ) ![16 - x, 10 - x, x]) =
      ENNReal.ofReal (x * (16 - 2 * x) * (10 - 2 * x)) := by
  refine ⟨by ring, by ring, ?_⟩
  rw [Real.volume_Icc_pi, Fin.prod_univ_three]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  rw [← ENNReal.ofReal_mul (by linarith), ← ENNReal.ofReal_mul (mul_nonneg (by linarith) (by linarith))]
  congr 1; ring
/-- Predpostavke trditve `matura3a_prostornina` se dajo izpolniti (x = 2). -/
example := matura3a_prostornina 2 (by norm_num) (by norm_num)

/-- Naloga 3 a), koraka 1 in 2: `V(x) = x(16 − 2x)(10 − 2x)`, `(16 − 2x)(10 − 2x) = 160 − 52x + 4x²`, torej `V(x) = 4x³ − 52x² + 160x`.
trditev: MAT-SS-3/polinomi#matura3a
besedilo: »a) $(16 - 2x)(10 - 2x) = 160 - 52x + 4x^2$, torej $V(x) = 4x^3 - 52x^2 + 160x$.« -/
theorem matura3a (x : ℝ) : (16 - 2 * x) * (10 - 2 * x) = 160 - 52 * x + 4 * x ^ 2 ∧
    x * (16 - 2 * x) * (10 - 2 * x) = 4 * x ^ 3 - 52 * x ^ 2 + 160 * x := ⟨by ring, by ring⟩

/-- Naloga 3 a), korak 3: vse tri mere so pozitivne natanko za `0 < x < 5`.
trditev: MAT-SS-3/polinomi#matura3a-smisel
besedilo: »a) Vse tri mere morajo biti pozitivne: $x > 0$ in $10 - 2x > 0$ (takrat je tudi $16 - 2x > 0$). Naloga ima smisel za $0 < x < 5$.« -/
theorem matura3a_smisel (x : ℝ) : (0 < x ∧ 0 < 16 - 2 * x ∧ 0 < 10 - 2 * x) ↔ (0 < x ∧ x < 5) := by
  constructor
  · rintro ⟨h1, -, h3⟩; exact ⟨h1, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith, by linarith⟩

/-- Naloga 3 b), koraki 4–6: `4x³ − 52x² + 160x = 144` je enakovredno `x³ − 13x² + 40x − 36 = 0`; `x = 1` da −8, `x = 2` da 0; Horner z
`a = 2`: 1, −11, 18, 0; `x² − 11x + 18 = (x − 2)(x − 9)`.
trditev: MAT-SS-3/polinomi#matura3b-koraki
besedilo: »b) $4x^3 - 52x^2 + 160x = 144$; delimo s $4$ in prenesemo: $x^3 - 13x^2 + 40x - 36 = 0$. 5. b) Cele ničle iščemo med delitelji $36$. $x = 1$: $1 - 13 + 40 - 36 = -8$; $x = 2$: $8 - 52 + 80 - 36 = 0$. Ničla je $2$. 6. b) Horner z $a = 2$ na $1, -13, 40, -36$: $1$; $-11$; $18$; $0$. Količnik $x^2 - 11x + 18 = (x - 2)(x - 9)$.« -/
theorem matura3b_koraki : (∀ x : ℝ, 4 * x ^ 3 - 52 * x ^ 2 + 160 * x = 144 ↔ x ^ 3 - 13 * x ^ 2 + 40 * x - 36 = 0) ∧
    (1:ℝ) - 13 + 40 - 36 = -8 ∧ (8:ℝ) - 52 + 80 - 36 = 0 ∧ (1:ℝ) * 2 - 13 = -11 ∧ (-11:ℝ) * 2 + 40 = 18 ∧ (18:ℝ) * 2 - 36 = 0 ∧
    (∀ x : ℝ, x ^ 3 - 13 * x ^ 2 + 40 * x - 36 = (x - 2) * (x ^ 2 - 11 * x + 18)) ∧ (∀ x :
    ℝ, x ^ 2 - 11 * x + 18 = (x - 2) * (x - 9)) := by
  refine ⟨fun x => ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    fun x => by ring, fun x => by ring⟩
  constructor <;> intro h <;> linarith

/-- Naloga 3 b), korak 4: 4x³ − 52x² + 160x = 144 je enakovredno x³ − 13x² + 40x − 36 = 0.
trditev: MAT-SS-3/polinomi#matura3b-enacba
besedilo: »b) $4x^3 - 52x^2 + 160x = 144$; delimo s $4$ in prenesemo: $x^3 - 13x^2 + 40x - 36 = 0$.« -/
theorem matura3b_enacba (x : ℝ) : 4 * x ^ 3 - 52 * x ^ 2 + 160 * x = 144 ↔ x ^ 3 - 13 * x ^ 2 + 40 * x - 36 = 0 := by
  constructor <;> intro h <;> linarith

/-- Naloga 3 b), korak 5: cela ničla polinoma g = x³ − 13x² + 40x − 36 deli 36; g(1) = −8, g(2) = 0.
trditev: MAT-SS-3/polinomi#matura3b-poskusa
besedilo: »b) Cele ničle iščemo med delitelji $36$. $x = 1$: $1 - 13 + 40 - 36 = -8$; $x = 2$: $8 - 52 + 80 - 36 = 0$. Ničla je $2$.« -/
theorem matura3b_poskusa (g : ℤ → ℤ) (hg : ∀ x, g x = x ^ 3 - 13 * x ^ 2 + 40 * x - 36) : (∀ a, g a = 0 → a ∣ 36) ∧
    g 1 = 1 - 13 + 40 - 36 ∧ g 1 = -8 ∧ g 2 = 8 - 52 + 80 - 36 ∧ g 2 = 0 := by
  simp only [hg]
  refine ⟨fun a h => ⟨a ^ 2 - 13 * a + 40, by linear_combination -h⟩, ?_⟩
  norm_num
/-- Predpostavke trditve `matura3b_poskusa` se dajo izpolniti (g je polinom iz naloge, a = 2). -/
example := (matura3b_poskusa (fun x => x ^ 3 - 13 * x ^ 2 + 40 * x - 36) fun _ => rfl).1 2 (by norm_num)

/-- Naloga 3 b), korak 7 (in `<<RACUN`): `x³ − 13x² + 40x − 36 = (x − 2)²(x − 9)`; `V(x) = 144` natanko pri `x = 2` ali `x = 9`.
trditev: MAT-SS-3/polinomi#matura3b-nicle
besedilo: »b) $x^3 - 13x^2 + 40x - 36 = (x - 2)^2(x - 9)$, ničli sta $2$ (dvojna) in $9$.« -/
theorem matura3b_nicle (x : ℝ) : x ^ 3 - 13 * x ^ 2 + 40 * x - 36 = (x - 2) ^ 2 * (x - 9) ∧ (4 * x ^ 3 - 52 * x ^ 2 + 160 * x = 144 ↔
    x = 2 ∨ x = 9) := by
  refine ⟨by ring, ?_⟩
  rw [← sub_eq_zero, show 4 * x ^ 3 - 52 * x ^ 2 + 160 * x - 144 = 4 * ((x - 2) * (x - 2) * (x - 9)) by ring,
    mul_eq_zero_iff_left four_ne_zero, tri_nicle, ← or_assoc, or_self]

/-- Naloga 3 b), odgovor: za `0 < x < 5` ima škatla prostornino 144 cm³ natanko pri `x = 2`.
trditev: MAT-SS-3/polinomi#matura3b
besedilo: »prostornina je $144\,\mathrm{cm^3}$ le pri $x = 2\,\mathrm{cm}$« -/
theorem matura3b (x : ℝ) (_h0 : 0 < x) (h5 : x < 5) : x * (16 - 2 * x) * (10 - 2 * x) = 144 ↔ x = 2 := by
  rw [(matura3a x).2, (matura3b_nicle x).2, or_iff_left (by linarith)]
/-- Predpostavke trditve `matura3b` se dajo izpolniti. -/
example := matura3b 2 (by norm_num) (by norm_num)

/-- Naloga 3 c): `V(x) − 144 = 4(x − 2)²(x − 9)`; za `0 < x < 5` je `V(x) ≤ 144`, enakost le pri `x = 2`, torej je 144 cm³ največja
prostornina.
trditev: MAT-SS-3/polinomi#matura3c
besedilo: »c) Iz korakov 4–7: $V(x) - 144 = 4(x^3 - 13x^2 + 40x - 36) = 4(x - 2)^2(x - 9)$. 9. c) Za $0 < x < 5$ je $(x - 2)^2 \ge 0$ in $x - 9 < 0$, zato je $V(x) - 144 \le 0$, enakost pa velja le pri $x = 2$. Torej je $V(x) \le 144$.« -/
theorem matura3c : (∀ x : ℝ, 4 * x ^ 3 - 52 * x ^ 2 + 160 * x - 144 = 4 * (x - 2) ^ 2 * (x - 9)) ∧ IsGreatest ((fun x :
    ℝ => x * (16 - 2 * x) * (10 - 2 * x)) '' Set.Ioo 0 5) 144 := by
  refine ⟨fun x => by ring, ⟨⟨2, ⟨by norm_num, by norm_num⟩, by norm_num⟩, ?_⟩⟩
  rintro _ ⟨x, ⟨h0, h5⟩, rfl⟩
  have : x * (16 - 2 * x) * (10 - 2 * x) - 144 = 4 * (x - 2) ^ 2 * (x - 9) := by ring
  have hn : 4 * (x - 2) ^ 2 * (x - 9) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
  simp only
  linarith

/-- Naloga 3 c), korak 8: V(x) − 144 = 4(x³ − 13x² + 40x − 36) = 4(x − 2)²(x − 9), kjer je V(x) = x(16 − 2x)(10 − 2x).
trditev: MAT-SS-3/polinomi#matura3c-razcep
besedilo: »c) Iz korakov 4–7: $V(x) - 144 = 4(x^3 - 13x^2 + 40x - 36) = 4(x - 2)^2(x - 9)$.« -/
theorem matura3c_razcep (x : ℝ) :
    x * (16 - 2 * x) * (10 - 2 * x) - 144 = 4 * (x ^ 3 - 13 * x ^ 2 + 40 * x - 36) ∧
    4 * (x ^ 3 - 13 * x ^ 2 + 40 * x - 36) = 4 * (x - 2) ^ 2 * (x - 9) := ⟨by ring, by ring⟩

/-- Naloga 3 c), korak 9: za 0 < x < 5 je (x − 2)² ≥ 0 in x − 9 < 0, zato V(x) − 144 ≤ 0 z enakostjo le pri x = 2.
trditev: MAT-SS-3/polinomi#matura3c-neenakost
besedilo: »c) Za $0 < x < 5$ je $(x - 2)^2 \ge 0$ in $x - 9 < 0$, zato je $V(x) - 144 \le 0$, enakost pa velja le pri $x = 2$. Torej je $V(x) \le 144$.« -/
theorem matura3c_neenakost (x : ℝ) (h0 : 0 < x) (h5 : x < 5) : 0 ≤ (x - 2) ^ 2 ∧ x - 9 < 0 ∧
    x * (16 - 2 * x) * (10 - 2 * x) - 144 ≤ 0 ∧ (x * (16 - 2 * x) * (10 - 2 * x) - 144 = 0 ↔ x = 2) ∧
    x * (16 - 2 * x) * (10 - 2 * x) ≤ 144 := by
  have h := (matura3c_razcep x).1.trans (matura3c_razcep x).2
  have hn : 4 * (x - 2) ^ 2 * (x - 9) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
  refine ⟨sq_nonneg _, by linarith, by linarith, ?_, by linarith⟩
  rw [sub_eq_zero]; exact matura3b x h0 h5
/-- Predpostavke trditve `matura3c_neenakost` se dajo izpolniti (x = 1). -/
example := matura3c_neenakost 1 (by norm_num) (by norm_num)

/-! ## Ustna vprašanja, Na sliki -/

/-- Ustno vprašanje 1: izrek o deljenju (natanko en par k, r), pri x − a je ostanek konstanta, ta je enaka p(a), in a je ničla natanko
tedaj, ko je p deljiv z x − a.
trditev: MAT-SS-3/polinomi#ustno1
besedilo: »Za polinoma $p$ in $q \ne 0$ obstajata natanko en količnik $k$ in natanko en ostanek $r$, da velja $p = q k + r$, pri čemer je $r = 0$ ali pa ima $r$ nižjo stopnjo kot $q$. Pri deljenju z $x - a$ je ostanek zato konstanta. Ko v $p(x) = (x - a)\,k(x) + r$ vstavimo $x = a$, dobimo $r = p(a)$. Od tod sledi, da je $a$ ničla polinoma $p$ natanko tedaj, ko je $p$ deljiv z $x - a$.« -/
theorem ustno1 (p q : ℝ[X]) (hq : q ≠ 0) : (∃! kr : ℝ[X] × ℝ[X], p = q * kr.1 + kr.2 ∧ (kr.2 = 0 ∨ kr.2.degree < q.degree)) ∧
    (∀ (a : ℝ) (r : ℝ[X]), (r = 0 ∨ r.degree < (X - C a).degree) → ∃ c : ℝ, r = C c) ∧ (∀ (a r : ℝ) (k :
    ℝ[X]), p = (X - C a) * k + C r → r = p.eval a) ∧ ∀ a : ℝ, p.eval a = 0 ↔ X - C a ∣ p := by
  obtain ⟨⟨k, r, h1, h2⟩, h3⟩ := izrek_o_deljenju p q hq
  refine ⟨⟨(k, r), ⟨h1, h2⟩, fun s hs => ?_⟩, fun a r h => ?_, fun a r k h => ((ostanek_je_vrednost p k a r).1 h).1,
    nicla_iff_deljiv p⟩
  · obtain ⟨e1, e2⟩ := h3 _ _ _ _ hs.1 hs.2 h1 h2
    exact Prod.ext e1 e2
  · rcases h with rfl | h
    · exact ⟨0, by simp⟩
    · rw [degree_X_sub_C] at h
      exact ⟨r.coeff 0, eq_C_of_degree_le_zero (Order.le_of_lt_succ h)⟩
/-- Predpostavke trditve `ustno1` se dajo izpolniti (p = q = x, a = 2, r = 1). -/
example := (ustno1 X X X_ne_zero).2.1 2 1 (Or.inr (by rw [degree_X_sub_C, degree_one]; norm_num))
/-- Predpostavke trditve `ustno1` se dajo izpolniti (p = x = (x − 2)·1 + 2). -/
example := (ustno1 X X X_ne_zero).2.2.1 2 2 1 (by simp)

/-- Ustno vprašanje 2: iz aₙaⁿ + … + a₁a + a₀ = 0 s celimi števili sledi a₀ = −a(aₙaⁿ⁻¹ + … + a₁), zato a deli a₀.
trditev: MAT-SS-3/polinomi#ustno2
besedilo: »Naj bo celo število $a$ ničla polinoma $p(x) = a_n x^n + \dots + a_1 x + a_0$ s celimi koeficienti, torej $a_n a^n + \dots + a_1 a + a_0 = 0$. Od tod je $a_0 = -a\,(a_n a^{n-1} + \dots + a_1)$. Izraz v oklepaju je celo število, ker so koeficienti in $a$ cela števila. Zato je $a_0$ večkratnik števila $a$, torej je $a$ delitelj prostega člena.« -/
theorem ustno2 (c : ℕ → ℤ) (n : ℕ) (a : ℤ) (h : ∑ i ∈ Finset.range (n + 1), c i * a ^ i = 0) :
    c 0 = -a * ∑ i ∈ Finset.range n, c (i + 1) * a ^ i ∧ a ∣ c 0 := by
  have h1 : c 0 = -a * ∑ i ∈ Finset.range n, c (i + 1) * a ^ i := by
    rw [Finset.sum_range_succ', pow_zero, mul_one] at h
    have h2 : ∑ i ∈ Finset.range n, c (i + 1) * a ^ (i + 1) = a * ∑ i ∈ Finset.range n, c (i + 1) * a ^ i := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
    rw [h2] at h; linear_combination h
  exact ⟨h1, by rw [h1]; exact ⟨-∑ i ∈ Finset.range n, c (i + 1) * a ^ i, by ring⟩⟩
/-- Predpostavke trditve `ustno2` se dajo izpolniti (2 − 3a + a² = 0 pri a = 2). -/
example := ustno2 (fun i => [2, -3, 1].getD i 0) 2 2 (by decide)

/-- Bolj natančno, dokaz izreka o ostanku: pri delitelju x − a je ostanek r konstanta; vstavimo x = a: p(a) = (a − a)k(a) + r = r.
trditev: MAT-SS-3/polinomi#natancno-ostanek
besedilo: »Pri $q(x) = x - a$ je stopnja ostanka manjša od $1$, zato je $r$ konstanta. Vstavimo $x = a$: $p(a) = (a - a)\,k(a) + r = r$.« -/
theorem natancno_ostanek (p k r : ℝ[X]) (a : ℝ) (hr : r = 0 ∨ r.degree < (X - C a).degree) (h : p = (X - C a) * k + r) :
    (X - C a).degree = 1 ∧ ∃ c : ℝ, r = C c ∧ p.eval a = (a - a) * k.eval a + c ∧ (a - a) * k.eval a + c = c := by
  obtain ⟨c, rfl⟩ := (ustno1 p 1 one_ne_zero).2.1 a r hr
  exact ⟨degree_X_sub_C a, c, rfl, by rw [h]; simp, by ring⟩
/-- Predpostavke trditve `natancno_ostanek` se dajo izpolniti (x = (x − 2)·1 + 2). -/
example := natancno_ostanek X 1 (C 2) 2
  (Or.inr (by rw [degree_X_sub_C]; exact degree_C_le.trans_lt (by norm_num))) (by simp)

/-- Bolj natančno, največ n ničel: ničla odcepi linearni faktor in zniža stopnjo za 1; ko odcepimo n = stopnja p faktorjev, ostane
konstanta aₙ ≠ 0 brez ničel; 2 je dvojna ničla (x − 2)²(x + 1).
trditev: MAT-SS-3/polinomi#natancno-najvec-n
besedilo: »Vsaka ničla odcepi en linearni faktor in zniža stopnjo za $1$. Po $n$ korakih ostane konstanta $a_n \ne 0$, ki nima ničel. Ničla se lahko ponovi, npr. pri $(x - 2)^2(x + 1)$ je $2$ **dvojna** ničla« -/
theorem natancno_najvec_n (p : ℝ[X]) (hp : p ≠ 0) :
    (∀ a : ℝ, p.eval a = 0 → ∃ k : ℝ[X], p = (X - C a) * k ∧ k.natDegree + 1 = p.natDegree) ∧
    (∀ (s : Multiset ℝ) (k : ℝ[X]), Multiset.card s = p.natDegree → p = (s.map fun a => X - C a).prod * k →
      k = C p.leadingCoeff ∧ p.leadingCoeff ≠ 0 ∧ ∀ x : ℝ, k.eval x ≠ 0) ∧
    rootMultiplicity 2 ((X - C 2) ^ 2 * (X + 1) : ℝ[X]) = 2 := by
  refine ⟨odcep p hp, fun s k hs h => ?_, ?_⟩
  · have hM : (s.map fun a => X - C a).prod.Monic := monic_multiset_prod_of_monic _ _ fun a _ => monic_X_sub_C a
    have hk : k ≠ 0 := by rintro rfl; simp at h; exact hp h
    have hd : p.natDegree = Multiset.card s + k.natDegree := by
      conv_lhs => rw [h, hM.natDegree_mul' hk, natDegree_multiset_prod_X_sub_C_eq_card]
    have hl : p.leadingCoeff = k.leadingCoeff := by
      conv_lhs => rw [h, leadingCoeff_monic_mul hM]
    have hC : k = C p.leadingCoeff := by
      rw [hl, leadingCoeff, show k.natDegree = 0 by omega]
      exact eq_C_of_natDegree_eq_zero (by omega)
    have h0 := leadingCoeff_ne_zero.mpr hp
    exact ⟨hC, h0, fun x => by rw [hC, eval_C]; exact h0⟩
  · have h1 : (X + 1 : ℝ[X]) = X - C (-1) := by simp
    rw [rootMultiplicity_mul (mul_ne_zero (pow_ne_zero _ (X_sub_C_ne_zero 2)) (h1 ▸ X_sub_C_ne_zero _)),
      rootMultiplicity_X_sub_C_pow, h1, rootMultiplicity_X_sub_C]
    norm_num
/-- Predpostavke trditve `natancno_najvec_n` se dajo izpolniti (p = x − 2, ničla 2). -/
example := (natancno_najvec_n (X - C 2) (X_sub_C_ne_zero 2)).1 2 (by simp)
/-- Predpostavke trditve `natancno_najvec_n` se dajo izpolniti (p = x − 2, s = {2}, k = 1). -/
example := (natancno_najvec_n (X - C 2) (X_sub_C_ne_zero 2)).2.1 {2} 1 (by simp) (by simp)

/-- Ponovitev: p(a) = 0 natanko tedaj, ko je p(x) = (x − a)·k(x) za neki polinom k, torej ko x − a deli p.
trditev: MAT-SS-3/polinomi#ponovitev-deli
besedilo: »$p(a) = 0 \iff (x - a)$ deli $p(x)$ (na pamet)« -/
theorem ponovitev_deli (p : ℝ[X]) (a : ℝ) :
    p.eval a = 0 ↔ ∃ k : ℝ[X], p = (X - C a) * k := nicla_iff_deljiv p a

/-- Ustno vprašanje 3: polinom stopnje `n` ima največ `n` različnih ničel (vsaka množica ničel ima največ `n` elementov).
trditev: MAT-SS-3/polinomi#ustno3-razlicne
besedilo: »Ker stopnja pri vsakem odcepu pade za $1$ in polinom stopnje $0$ nima ničel, ima polinom stopnje $n$ največ $n$ različnih ničel.« -/
theorem ustno3_razlicne (p : ℝ[X]) (hp : p ≠ 0) (Z : Finset ℝ) (hZ : ∀ z ∈ Z, p.eval z = 0) : Z.card ≤ p.natDegree := by
  apply card_le_degree_of_subset_roots
  intro z hz
  rw [mem_roots hp]
  exact hZ z hz
/-- Predpostavke trditve `ustno3_razlicne` se dajo izpolniti. -/
example := ustno3_razlicne (X - C 2) (X_sub_C_ne_zero 2) {2} (by simp)

/-- Ustno vprašanje 3: če je `p(x) = (x − a)k(x)` in je `b ≠ a` ničla, je `b` ničla količnika.
trditev: MAT-SS-3/polinomi#ustno3-kolicnik
besedilo: »Vsaka druga ničla $b \ne a$ je ničla količnika, saj iz $(b - a)\,k(b) = 0$ in $b - a \ne 0$ sledi $k(b) = 0$.« -/
theorem ustno3_kolicnik (a b kb : ℝ) (hab : b ≠ a) (h : (b - a) * kb = 0) : kb = 0 := by
  rcases mul_eq_zero.mp h with h1 | h1
  · exact absurd (sub_eq_zero.mp h1) hab
  · exact h1
/-- Predpostavke trditve `ustno3_kolicnik` se dajo izpolniti. -/
example := ustno3_kolicnik 0 1 0 (by norm_num) (by norm_num)

/-- Na sliki: predznaki `f(t) = (t − 1)(t − 2)(t − 3)` po intervalih so −, +, −, +.
trditev: MAT-SS-3/polinomi#na-sliki
besedilo: »Produkt je zaporedoma negativen, pozitiven, negativen in pozitiven.« -/
theorem na_sliki (t : ℝ) : (t < 1 → (t - 1) * (t - 2) * (t - 3) < 0) ∧ (1 < t → t < 2 → 0 < (t - 1) * (t - 2) * (t - 3)) ∧
    (2 < t → t < 3 → (t - 1) * (t - 2) * (t - 3) < 0) ∧ (3 < t → 0 < (t - 1) * (t - 2) * (t - 3)) := by
  refine ⟨fun h => ?_, fun h1 h2 => ?_, fun h1 h2 => ?_, fun h => ?_⟩
  · exact mul_neg_of_pos_of_neg (mul_pos_of_neg_of_neg (by linarith) (by linarith)) (by linarith)
  · exact mul_pos_of_neg_of_neg (mul_neg_of_pos_of_neg (by linarith) (by linarith)) (by linarith)
  · exact mul_neg_of_pos_of_neg (mul_pos (by linarith) (by linarith)) (by linarith)
  · exact mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)

/-- Na sliki, prva vrstica tabele: pri t < 1 so faktorji t − 1, t − 2, t − 3 negativni, f(t) < 0.
trditev: MAT-SS-3/polinomi#tabela-1
besedilo: »| $t < 1$ | $-\ -\ -$ | $-$ |« -/
theorem tabela_1 (t : ℝ) (h : t < 1) : t - 1 < 0 ∧ t - 2 < 0 ∧ t - 3 < 0 ∧ (t - 1) * (t - 2) * (t - 3) < 0 :=
  ⟨by linarith, by linarith, by linarith, (na_sliki t).1 h⟩
/-- Predpostavke trditve `tabela_1` se dajo izpolniti (t = 0). -/
example := tabela_1 0 (by norm_num)

/-- Na sliki, druga vrstica tabele: pri 1 < t < 2 so predznaki faktorjev +, −, −, zato f(t) > 0.
trditev: MAT-SS-3/polinomi#tabela-2
besedilo: »| $1 < t < 2$ | $+\ -\ -$ | $+$ |« -/
theorem tabela_2 (t : ℝ) (h : 1 < t) (h' : t < 2) : 0 < t - 1 ∧ t - 2 < 0 ∧ t - 3 < 0 ∧ 0 < (t - 1) * (t - 2) * (t - 3) :=
  ⟨by linarith, by linarith, by linarith, (na_sliki t).2.1 h h'⟩
/-- Predpostavke trditve `tabela_2` se dajo izpolniti (t = 3/2). -/
example := tabela_2 (3 / 2) (by norm_num) (by norm_num)

/-- Na sliki, tretja vrstica tabele: pri 2 < t < 3 so predznaki faktorjev +, +, −, zato f(t) < 0.
trditev: MAT-SS-3/polinomi#tabela-3
besedilo: »| $2 < t < 3$ | $+\ +\ -$ | $-$ |« -/
theorem tabela_3 (t : ℝ) (h : 2 < t) (h' : t < 3) : 0 < t - 1 ∧ 0 < t - 2 ∧ t - 3 < 0 ∧ (t - 1) * (t - 2) * (t - 3) < 0 :=
  ⟨by linarith, by linarith, by linarith, (na_sliki t).2.2.1 h h'⟩
/-- Predpostavke trditve `tabela_3` se dajo izpolniti (t = 5/2). -/
example := tabela_3 (5 / 2) (by norm_num) (by norm_num)

/-- Na sliki, četrta vrstica tabele: pri t > 3 so vsi trije faktorji pozitivni, f(t) > 0.
trditev: MAT-SS-3/polinomi#tabela-4
besedilo: »| $t > 3$ | $+\ +\ +$ | $+$ |« -/
theorem tabela_4 (t : ℝ) (h : 3 < t) : 0 < t - 1 ∧ 0 < t - 2 ∧ 0 < t - 3 ∧ 0 < (t - 1) * (t - 2) * (t - 3) :=
  ⟨by linarith, by linarith, by linarith, (na_sliki t).2.2.2 h⟩
/-- Predpostavke trditve `tabela_4` se dajo izpolniti (t = 4). -/
example := tabela_4 4 (by norm_num)
/-- Predpostavke trditve `na_sliki` se dajo izpolniti (t = 0, 3/2, 5/2, 4). -/
example := And.intro ((na_sliki 0).1 (by norm_num)) (And.intro ((na_sliki (3 / 2)).2.1 (by norm_num) (by norm_num))
  (And.intro ((na_sliki (5 / 2)).2.2.1 (by norm_num) (by norm_num)) ((na_sliki 4).2.2.2 (by norm_num))))

/-! ## Preveri se -/

/-- Preveri se 1: `p(x) = 3x⁴ − x + 7` ima stopnjo 4 (ne 3), vodilni koeficient 3 (ne 7) in prosti člen 7.
trditev: MAT-SS-3/polinomi#kviz1
besedilo: »Najvišja potenca je $x^4$ s koeficientom $3$; člen brez $x$ je $7$.« -/
theorem kviz1 : (3 * X ^ 4 - X + 7 : ℝ[X]).natDegree = 4 ∧ (3 * X ^ 4 - X + 7 : ℝ[X]).leadingCoeff = 3 ∧
    (3 * X ^ 4 - X + 7 : ℝ[X]).coeff 0 = 7 := by
  have hd : (3 * X ^ 4 - X + 7 : ℝ[X]).natDegree = 4 := by compute_degree!
  refine ⟨hd, ?_, ?_⟩
  · rw [leadingCoeff, hd]; simp [coeff_X]
  · simp [coeff_X]

/-- Preveri se 2: ostanek pri deljenju `x³ − 2x + 4` z `x − 3` je `p(3) = 27 − 6 + 4 = 25`; `−17 = p(−3)`; 7 dobimo, če v Hornerju
izpustimo 0 (1, `1·3 − 2 = 1`, `1·3 + 4 = 7`).
trditev: MAT-SS-3/polinomi#kviz2
besedilo: »Izrek o ostanku: $p(3) = 27 - 6 + 4 = 25$.« -/
theorem kviz2 : (X ^ 3 - 2 * X + 4 : ℝ[X]) %ₘ (X - C 3) = C 25 ∧ (3:ℝ) ^ 3 - 2 * 3 + 4 = 27 - 6 + 4 ∧
    (-3:ℝ) ^ 3 - 2 * (-3) + 4 = -17 ∧ (1:ℝ) * 3 - 2 = 1 ∧ (1:ℝ) * 3 + 4 = 7 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [modByMonic_X_sub_C_eq_C_eval]; norm_num

/-- Preveri se 3, napačna pot: pri x − 2 vstavimo a = 2; a = −2 bi bil pravi pri x + 2.
trditev: MAT-SS-3/polinomi#kviz3-predznak
besedilo: »Pri $x - 2$ je $a = 2$; minus bi potrebovala pri $x + 2$.« -/
theorem kviz3_predznak (x : ℝ) : (x - 2 = 0 ↔ x = 2) ∧ (x + 2 = 0 ↔ x = -2) ∧ x + 2 = x - (-2) :=
  ⟨sub_eq_zero, add_eq_zero_iff_eq_neg, by ring⟩

/-- Preveri se 3, napačna pot »ostanek je 1«: p(2) = 16 − 10 + 3 = 9, zato ostanek ni 1.
trditev: MAT-SS-3/polinomi#kviz3-preizkus
besedilo: »Preizkus pove drugače: $p(2) = 16 - 10 + 3 = 9$.« -/
theorem kviz3_preizkus : (2 * X ^ 3 - 5 * X + 3 : ℝ[X]).eval 2 = 16 - 10 + 3 ∧ (16:ℝ) - 10 + 3 = 9 ∧ (2 * X ^ 3 - 5 * X + 3 :
    ℝ[X]) %ₘ (X - C 2) ≠ C 1 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [modByMonic_X_sub_C_eq_C_eval, Ne, C_inj]; norm_num

/-- Preveri se 3: Ana z napačnimi koeficienti 2, −5, 3 dobi 2, −1, 1; pravilni 2, 0, −5, 3 dajo 2, 4, 3, 9, in `p(2) = 16 − 10 + 3 =
9`.
trditev: MAT-SS-3/polinomi#kviz3
besedilo: »S koeficienti $2, 0, -5, 3$: $2$; $4$; $3$; $9$. Ostanek je $9$.« -/
theorem kviz3 : ((2:ℝ) * 2 - 5 = -1 ∧ (-1:ℝ) * 2 + 3 = 1) ∧ ((2:ℝ) * 2 + 0 = 4 ∧ (4:ℝ) * 2 - 5 = 3 ∧ (3:ℝ) * 2 + 3 = 9) ∧
    (2:ℝ) * 2 ^ 3 - 5 * 2 + 3 = 16 - 10 + 3 ∧ (16:ℝ) - 10 + 3 = 9 ∧ (2 * X ^ 3 - 5 * X + 3 : ℝ[X]) %ₘ (X - C 2) = C 9 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [modByMonic_X_sub_C_eq_C_eval]; norm_num

/-- Preveri se 4, napačna pot »oba sta 6«: lihe potence spremenijo predznak, (−2)³ = −8, zato je p(−2) ≠ p(2) za p = x³ − x.
trditev: MAT-SS-3/polinomi#kviz4-lihe
besedilo: »Lihe potence spremenijo predznak: $(-2)^3 = -8$, zato $p(-2) \ne p(2)$.« -/
theorem kviz4_lihe : (∀ (n : ℕ) (x : ℝ), Odd n → (-x) ^ n = -x ^ n) ∧ (-2:ℝ) ^ 3 = -8 ∧ (X ^ 3 - X :
    ℝ[X]).eval (-2) ≠ (X ^ 3 - X : ℝ[X]).eval 2 := ⟨fun _ x h => h.neg_pow x, by norm_num, by norm_num⟩
/-- Predpostavke trditve `kviz4_lihe` se dajo izpolniti (n = 3, x = 2). -/
example := kviz4_lihe.1 3 2 (by decide)

/-- Preveri se 4: za `p(x) = x³ − x` je ostanek pri deljenju z `x − 2` enak `p(2) = 6`, z `x + 2` pa `p(−2) = −6`.
trditev: MAT-SS-3/polinomi#kviz4
besedilo: »$p(2) = 8 - 2 = 6$ in $p(-2) = -8 + 2 = -6$.« -/
theorem kviz4 : (X ^ 3 - X : ℝ[X]) %ₘ (X - C 2) = C 6 ∧ (X ^ 3 - X : ℝ[X]) %ₘ (X - C (-2)) = C (-6) := by
  constructor <;> (rw [modByMonic_X_sub_C_eq_C_eval]; norm_num)

/-- Preveri se 5: `h(t) = t³ − 2t² − 9t + 18 = (t − 2)(t − 3)(t + 3)`; za `t ≥ 0` je sonda na tirnici natanko pri `t = 2` in `t = 3`;
`h(18) ≠ 0`.
trditev: MAT-SS-3/polinomi#kviz5
besedilo: »Ničle so $2$, $3$ in $-3$; v poštev prideta le nenegativni.« -/
theorem kviz5 : (∀ t : ℝ, t ^ 3 - 2 * t ^ 2 - 9 * t + 18 = (t - 2) * (t - 3) * (t + 3)) ∧ (∀ t :
    ℝ, 0 ≤ t → (t ^ 3 - 2 * t ^ 2 - 9 * t + 18 = 0 ↔ t = 2 ∨ t = 3)) ∧ (18:ℝ) ^ 3 - 2 * 18 ^ 2 - 9 * 18 + 18 ≠ 0 := by
  refine ⟨fun t => by ring, fun t ht => ?_, by norm_num⟩
  rw [show t ^ 3 - 2 * t ^ 2 - 9 * t + 18 = (t - 2) * (t - 3) * (t - -3) by ring, tri_nicle, ← or_assoc,
    or_iff_left (by linarith)]
/-- Predpostavke trditve `kviz5` se dajo izpolniti (t = 2). -/
example := kviz5.2.1 2 (by norm_num)

/-- Preveri se 5, napačna pot »samo t = 2«: h(t) = (t − 2)(t² − 9), količnik t² − 9 pa ima pri t ≥ 0 še ničlo t = 3.
trditev: MAT-SS-3/polinomi#kviz5-kolicnik
besedilo: »Po prvi ničli se iskanje ne konča; količnik $t^2 - 9$ da še $t = 3$.« -/
theorem kviz5_kolicnik : (∀ t : ℝ, t ^ 3 - 2 * t ^ 2 - 9 * t + 18 = (t - 2) * (t ^ 2 - 9)) ∧ ∀ t : ℝ, 0 ≤ t → (t ^ 2 - 9 = 0 ↔
    t = 3) := by
  refine ⟨fun t => by ring, fun t ht => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩
  have h' : (t - 3) * (t + 3) = 0 := by linear_combination h
  rcases mul_eq_zero.mp h' with h1 | h1 <;> linarith
/-- Predpostavke trditve `kviz5_kolicnik` se dajo izpolniti (t = 3). -/
example := kviz5_kolicnik.2 3 (by norm_num)

/-- Preveri se 5, napačna pot »t = 18«: 18 je prosti člen polinoma h, ni pa njegova ničla, h(18) ≠ 0.
trditev: MAT-SS-3/polinomi#kviz5-prosti-clen
besedilo: »$18$ je prosti člen, ne ničla: $h(18) \ne 0$.« -/
theorem kviz5_prosti_clen : (X ^ 3 - 2 * X ^ 2 - 9 * X + 18 : ℝ[X]).coeff 0 = 18 ∧ (X ^ 3 - 2 * X ^ 2 - 9 * X + 18 :
    ℝ[X]).eval 18 ≠ 0 := by
  constructor
  · simp [coeff_X_pow]
  · norm_num

/-- Preveri se 6 (in `<<RACUN`): `(2x − 1)² − 4x² = 4x² − 4x + 1 − 4x² = −4x + 1`, polinom stopnje 1.
trditev: MAT-SS-3/polinomi#kviz6
besedilo: »$p(x) = 4x^2 - 4x + 1 - 4x^2 = -4x + 1$. To je linearna funkcija, torej polinomska funkcija stopnje $1$.« -/
theorem kviz6 : (∀ x : ℝ, (2 * x - 1) ^ 2 - 4 * x ^ 2 = 4 * x ^ 2 - 4 * x + 1 - 4 * x ^ 2 ∧
      4 * x ^ 2 - 4 * x + 1 - 4 * x ^ 2 = -4 * x + 1) ∧
    ((2 * X - 1) ^ 2 - 4 * X ^ 2 : ℝ[X]).natDegree = 1 := by
  refine ⟨fun x => ⟨by ring, by ring⟩, ?_⟩
  rw [show ((2 * X - 1) ^ 2 - 4 * X ^ 2 : ℝ[X]) = -4 * X + 1 by ring]
  compute_degree!

/-- Preveri se 7: polinom četrte stopnje z realnimi koeficienti in ničlama `1 + 2i`, `−3i` nima realnih ničel (ničle so še `1 − 2i` in
`3i`, skupaj štiri).
trditev: MAT-SS-3/polinomi#kviz7
besedilo: »Pri realnih koeficientih sta ničli tudi $1 - 2i$ in $3i$. Polinom stopnje $4$ ima natanko štiri ničle, zato realnih ni.« -/
theorem kviz7 (p : ℝ[X]) (hd : p.natDegree = 4) (h1 : aeval (1 + 2 * Complex.I) p = 0) (h2 : aeval (-3 * Complex.I) p = 0) : ∀ x :
    ℝ, p.eval x ≠ 0 := by
  intro x hx
  have h1c := konjugirana_nicla p _ h1
  have h2c := konjugirana_nicla p _ h2
  rw [show starRingEnd ℂ (1 + 2 * Complex.I) = 1 - 2 * Complex.I by
    rw [map_add, map_mul, map_one, Complex.conj_I, map_ofNat]; ring] at h1c
  rw [show starRingEnd ℂ (-3 * Complex.I) = 3 * Complex.I by
    rw [map_mul, map_neg, Complex.conj_I, map_ofNat]; ring] at h2c
  have hx' : aeval (x : ℂ) p = 0 := by
    rw [show (x : ℂ) = algebraMap ℝ ℂ x from rfl, aeval_algebraMap_apply_eq_algebraMap_eval, hx, map_zero]
  have h := (razlicne_nicle p (by rintro rfl; simp at hd)
    {1 + 2 * Complex.I, 1 - 2 * Complex.I, -3 * Complex.I, 3 * Complex.I, (x : ℂ)} (by
      simp only [Finset.mem_insert, Finset.mem_singleton]; rintro z (rfl | rfl | rfl | rfl | rfl) <;> assumption)).2
  rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_insert_of_notMem,
    Finset.card_insert_of_notMem, Finset.card_singleton, hd] at h
  · norm_num at h
  all_goals simp [Complex.ext_iff]
  all_goals norm_num
/-- Predpostavke trditve `kviz7` se dajo izpolniti. -/
example := kviz7 ((X ^ 2 - C 2 * X + C 5) * (X ^ 2 + C 9)) (by compute_degree!)
  (by simp; left; linear_combination (4 : ℂ) * Complex.I_sq) (by simp; right; linear_combination (9 : ℂ) * Complex.I_sq)

/-! ## `<<RACUN` (vrstice, ki niso že zgoraj) -/

/-- `<<RACUN`: `resi: 4m + 12 = 0 → m = −3`; `vrednost: 2³ − 3·2² − 4·2 + 12 = 0`; `vrednost: 2·3³ − 3·3² − 11·3 + 6 = 0`; `vrednost:
2³ − 4·2² + 6·2 − 4 = 0`.
trditev: MAT-SS-3/polinomi#racun-vrednosti
besedilo: »Iz $4m + 12 = 0$ sledi $m = -3$.« -/
theorem racun_vrednosti : (∀ m : ℝ, 4 * m + 12 = 0 ↔ m = -3) ∧ (2:ℝ) ^ 3 - 3 * 2 ^ 2 - 4 * 2 + 12 = 0 ∧
    (2:ℝ) * 3 ^ 3 - 3 * 3 ^ 2 - 11 * 3 + 6 = 0 ∧ (2:ℝ) ^ 3 - 4 * 2 ^ 2 + 6 * 2 - 4 = 0 := by
  refine ⟨fun m => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num,
    by norm_num⟩

/-- `<<RACUN`: `enako: (x³ − 3x² − 4x + 12)/(x − 2) = x² − x − 6` (za `x ≠ 2`, kot racionalni izraz).
trditev: MAT-SS-3/polinomi#racun-kolicnik-1
besedilo: »količnik je $k(x) = x^2 - x - 6$« -/
theorem racun_kolicnik_1 (x : ℝ) (h2 : x ≠ 2) : (x ^ 3 - 3 * x ^ 2 - 4 * x + 12) / (x - 2) = x ^ 2 - x - 6 := by
  rw [div_eq_iff (sub_ne_zero.mpr h2)]; ring

/-- `<<RACUN`: `enako: (2x³ − 3x² − 11x + 6)/(x − 3) = 2x² + 3x − 2` (za `x ≠ 3`, kot racionalni izraz).
trditev: MAT-SS-3/polinomi#racun-kolicnik-2
besedilo: »Količnik je $2x^2 + 3x - 2$.« -/
theorem racun_kolicnik_2 (x : ℝ) (h3 : x ≠ 3) : (2 * x ^ 3 - 3 * x ^ 2 - 11 * x + 6) / (x - 3) = 2 * x ^ 2 + 3 * x - 2 := by
  rw [div_eq_iff (sub_ne_zero.mpr h3)]; ring

/-- `<<RACUN`: `enako: (x³ − 13x² + 40x − 36)/(x − 2) = x² − 11x + 18` (za `x ≠ 2`, kot racionalni izraz).
trditev: MAT-SS-3/polinomi#racun-kolicnik-3
besedilo: »Količnik $x^2 - 11x + 18 = (x - 2)(x - 9)$« -/
theorem racun_kolicnik_3 (x : ℝ) (h2 : x ≠ 2) : (x ^ 3 - 13 * x ^ 2 + 40 * x - 36) / (x - 2) = x ^ 2 - 11 * x + 18 := by
  rw [div_eq_iff (sub_ne_zero.mpr h2)]; ring
/-- Predpostavke trditve `racun_kolicnik_3` se dajo izpolniti. -/
example := racun_kolicnik_3 1 (by norm_num)
/-- Predpostavke trditve `racun_kolicnik_2` se dajo izpolniti. -/
example := racun_kolicnik_2 1 (by norm_num)
/-- Predpostavke trditve `racun_kolicnik_1` se dajo izpolniti. -/
example := racun_kolicnik_1 1 (by norm_num)

/-- `<<RACUN`: `enako: 2x³ − 3x² − 11x + 6 = (x² − 1)(2x − 3) − 9x + 3`.
trditev: MAT-SS-3/polinomi#racun-deljenje-kvadratni
besedilo: »pri deljenju z $x^2 - 1$ je količnik $2x - 3$, ostanek $-9x + 3$« -/
theorem racun_deljenje_kvadratni (x : ℝ) :
    2 * x ^ 3 - 3 * x ^ 2 - 11 * x + 6 = (x ^ 2 - 1) * (2 * x - 3) - 9 * x + 3 := by ring
/-- Predpostavke trditve `racionalne_nicle_monic` se dajo izpolniti. -/
example := racionalne_nicle_monic (X - C 2) (leadingCoeff_X_sub_C 2) 2 1 isCoprime_one_right one_ne_zero
  (by rw [map_sub, aeval_X, aeval_C]; norm_num)
/-- Predpostavke trditve `x3_minus_1` se dajo izpolniti. -/
example := x3_minus_1.2.2.2 1 (Or.inl rfl)

end Evklid.Lekcije.MAT_SS_3.Polinomi
