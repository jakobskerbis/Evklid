/-
vir: content/lessons/MAT-SS-3/racionalne-funkcije.md
sha256: bc16b72bb340cb255fae0bf7203fe00c8bb68c974b9c52646f59895a9ae9c93e
Ni v Leanu: skice in opisi grafov z besedami (dokazani so le predznaki, lega vej nad oziroma pod asimptoto,
limite ob polih in v ±∞), simulacija, analogije (tekoči trak, zaprt mostiček; taksi je dokazan), smisel naloge (»pri hoji je smiseln
le x > 0«; izbira v > 3 pri čolnu je dokazana kot pogoj); »funkcija tam ni definirana« in »navpične asimptote graf ne more sekati«
(glej Model); definicija racionalne funkcije in D_f ter natančna definicija asimptote z razdaljo (definicije); postopek v 6 korakih,
besedila nalog, vprašanja in ponujeni odgovori, točkovanje.
Model: v Leanu je vsaka funkcija ℝ → ℝ definirana povsod in x/0 = 0, zato imajo trditve pogoje »imenovalec ≠ 0«, pri enačbah na levi
strani ↔ (sicer bi npr. x = 2 pri x/(x − 2) = 2/(x − 2) dal 0 = 0). Asimptota je limita v +∞ in v −∞ (čas, taksi in 2. vprašanje: v +∞), pol je limita |f| → ∞ ob c
(oziroma ±∞ z vsake strani), luknja je končna limita ob ničli imenovalca. V splošnih pravilih sta p in q polinoma (`ℝ[X]`), »po
krajšanju« pomeni, da sta tuja (`IsCoprime`). Enote (km, h, €) so izpuščene; decimalke so ulomki.
Približki: »≈ 5,94«, »≈ 5,982«, »≈ 6,018« so dokazani kot ocene napake zaokrožitve.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.RacionalneFunkcije

open Filter Topology Set Polynomial

/-! ## Pomožne trditve -/

/-- Pomožna (razlaga, »daleč levo in desno«): če je f(x) = R(1/x) za velike |x| in je R zvezna v 0, gre f v +∞ in v −∞ proti R(0). Tako
lekcija dobi asimptoto: števec in imenovalec deli z x.
pomozno -/
theorem asimptota_inv {f R : ℝ → ℝ} {L : ℝ} (M : ℝ) (hR : ContinuousAt R 0) (hL : R 0 = L) (h : ∀ x, M < |x| → f x = R x⁻¹) :
    Tendsto f atTop (𝓝 L) ∧ Tendsto f atBot (𝓝 L) := by
  subst hL
  constructor
  · refine (hR.tendsto.comp tendsto_inv_atTop_zero).congr' ?_
    filter_upwards [eventually_gt_atTop M, eventually_gt_atTop 0] with x hx h0
    exact (h x (by rw [abs_of_pos h0]; exact hx)).symm
  · refine (hR.tendsto.comp tendsto_inv_atBot_zero).congr' ?_
    filter_upwards [eventually_lt_atBot (-M), eventually_lt_atBot 0] with x hx h0
    exact (h x (by rw [abs_of_neg h0]; linarith)).symm

/-- Predpostavke `asimptota_inv` se dajo izpolniti (f(x) = R(1/x) = 1/x). -/
example := asimptota_inv (f := fun x : ℝ => x⁻¹) (R := id) 0 continuousAt_id rfl fun _ _ => rfl

/-- Pomožna: (ax + b)/(cx + d) gre pri c ≠ 0 v +∞ in −∞ proti a/c (števec in imenovalec delimo z x).
pomozno -/
theorem ulomek1 (a b c d : ℝ) (hc : c ≠ 0) {f : ℝ → ℝ} (hf : ∀ x, f x = (a * x + b) / (c * x + d)) {L : ℝ} (hL : a / c = L) :
    Tendsto f atTop (𝓝 L) ∧ Tendsto f atBot (𝓝 L) :=
  asimptota_inv (R := fun t => (a + b * t) / (c + d * t)) 0 (by fun_prop (disch := simpa using hc)) (by simpa using hL) fun x hx => by
    have h0 : x ≠ 0 := abs_pos.1 hx
    rw [hf, show a * x + b = x * (a + b * x⁻¹) by field_simp, show c * x + d = x * (c + d * x⁻¹) by field_simp,
      mul_div_mul_left _ _ h0]

/-- Pomožna: (ax² + bx + c)/(dx² + ex + k) gre pri d ≠ 0 v +∞ in −∞ proti a/d (števec in imenovalec delimo z x²).
pomozno -/
theorem ulomek2 (a b c d e k : ℝ) (hd : d ≠ 0) {f : ℝ → ℝ} (hf : ∀ x, f x = (a * x ^ 2 + b * x + c) / (d * x ^ 2 + e * x + k)) {L : ℝ}
    (hL : a / d = L) : Tendsto f atTop (𝓝 L) ∧ Tendsto f atBot (𝓝 L) :=
  asimptota_inv (R := fun t => (a + b * t + c * t ^ 2) / (d + e * t + k * t ^ 2)) 0 (by fun_prop (disch := simpa using hd))
    (by simpa using hL) fun x hx => by
    have h0 : x ≠ 0 := abs_pos.1 hx
    rw [hf, show a * x ^ 2 + b * x + c = x ^ 2 * (a + b * x⁻¹ + c * x⁻¹ ^ 2) by field_simp,
      show d * x ^ 2 + e * x + k = x ^ 2 * (d + e * x⁻¹ + k * x⁻¹ ^ 2) by field_simp, mul_div_mul_left _ _ (pow_ne_zero 2 h0)]

/-- Predpostavke `ulomek1` in `ulomek2` se dajo izpolniti. -/
example := And.intro (ulomek1 6 0 1 3 one_ne_zero (fun _ => rfl) rfl) (ulomek2 1 0 0 2 0 1 two_ne_zero (fun _ => rfl) rfl)

/-- Pomožna: (x − c)ᵐ gre za x → c proti 0 (m ≥ 1).
pomozno -/
theorem potenca_lim (c : ℝ) {m : ℕ} (hm : 1 ≤ m) : Tendsto (fun x : ℝ => (x - c) ^ m) (𝓝 c) (𝓝 0) := by
  have h : ContinuousAt (fun x : ℝ => (x - c) ^ m) c := by fun_prop
  simpa [ContinuousAt, zero_pow (show m ≠ 0 by omega)] using h

/-- Pomožna: desno od c je (x − c)ᵐ pozitiven in gre proti 0 (m ≥ 1).
pomozno -/
theorem potenca_desno (c : ℝ) {m : ℕ} (hm : 1 ≤ m) : Tendsto (fun x : ℝ => (x - c) ^ m) (𝓝[>] c) (𝓝[>] 0) := by
  refine tendsto_nhdsWithin_iff.2 ⟨(potenca_lim c hm).mono_left nhdsWithin_le_nhds,
    eventually_nhdsWithin_of_forall fun x hx => Set.mem_Ioi.2 (pow_pos (sub_pos.2 hx) m)⟩

/-- Pomožna: levo od c je (x − c)ᵐ pri sodem m ≥ 1 pozitiven in gre proti 0.
pomozno -/
theorem potenca_levo_soda (c : ℝ) {m : ℕ} (hm : Even m) (hm1 : 1 ≤ m) : Tendsto (fun x : ℝ => (x - c) ^ m) (𝓝[<] c) (𝓝[>] 0) := by
  refine tendsto_nhdsWithin_iff.2 ⟨(potenca_lim c hm1).mono_left nhdsWithin_le_nhds,
    eventually_nhdsWithin_of_forall fun x hx => Set.mem_Ioi.2 (hm.pow_pos (sub_ne_zero.2 (ne_of_lt hx)))⟩

/-- Pomožna: levo od c je (x − c)ᵐ pri lihem m negativen in gre proti 0.
pomozno -/
theorem potenca_levo_liha (c : ℝ) {m : ℕ} (hm : Odd m) : Tendsto (fun x : ℝ => (x - c) ^ m) (𝓝[<] c) (𝓝[<] 0) := by
  refine tendsto_nhdsWithin_iff.2 ⟨(potenca_lim c hm.pos).mono_left nhdsWithin_le_nhds,
    eventually_nhdsWithin_of_forall fun x hx => Set.mem_Iio.2 (hm.pow_neg (sub_neg.2 hx))⟩

/-- Predpostavke `potenca_lim`, `potenca_desno`, `potenca_levo_soda` in `potenca_levo_liha` se dajo izpolniti (m = 2 oziroma m = 1). -/
example := And.intro (And.intro (potenca_lim 0 one_le_two) (potenca_desno 0 one_le_two))
  (And.intro (potenca_levo_soda 0 even_two one_le_two) (potenca_levo_liha 0 odd_one))

/-! ## Razlaga: pravila -/

/-- Razlaga, »Ničle, poli in luknje« (in Povzetek): ulomek p/q z imenovalcem q ≠ 0 je enak 0 natanko tedaj, ko je števec p = 0 (ničle
funkcije dá števec).
trditev: MAT-SS-3/racionalne-funkcije#nicle-iz-stevca
besedilo: »Ulomek je enak $0$, ko je števec $0$, imenovalec pa ne.« -/
theorem nicle_iz_stevca (p q : ℝ) (hq : q ≠ 0) : p / q = 0 ↔ p = 0 := by rw [div_eq_zero_iff]; tauto

/-- Predpostavka `nicle_iz_stevca` se da izpolniti (q = 1). -/
example := nicle_iz_stevca 0 1 one_ne_zero

/-- Razlaga, »Stopnja pola«, pol lihe stopnje (in »Drugače: Bolj natančno«): f(x) = g(x)/(x − c)ᵐ, g zvezna v c, g(c) > 0, m lih: levo
od c gre f v −∞, desno v +∞ (veji na nasprotnih straneh).
trditev: MAT-SS-3/racionalne-funkcije#pol-liha-stopnja
besedilo: »pri lihi stopnji ima graf na obeh straneh pola nasproten predznak (ena veja $+\infty$, druga $-\infty$)« -/
theorem pol_liha_stopnja {g : ℝ → ℝ} {c : ℝ} {m : ℕ} (hg : ContinuousAt g c) (h0 : 0 < g c) (hm : Odd m) :
    Tendsto (fun x => g x / (x - c) ^ m) (𝓝[<] c) atBot ∧
      Tendsto (fun x => g x / (x - c) ^ m) (𝓝[>] c) atTop := by
  have hm1 : 1 ≤ m := by obtain ⟨k, rfl⟩ := hm; omega
  constructor
  · simpa [div_eq_mul_inv] using (hg.tendsto.mono_left nhdsWithin_le_nhds).pos_mul_atBot h0
      (tendsto_inv_nhdsLT_zero.comp (potenca_levo_liha c hm))
  · simpa [div_eq_mul_inv] using (hg.tendsto.mono_left nhdsWithin_le_nhds).pos_mul_atTop h0
      (tendsto_inv_nhdsGT_zero.comp (potenca_desno c hm1))

/-- Predpostavke `pol_liha_stopnja` se dajo izpolniti (g = 1, c = 0, m = 1). -/
example := pol_liha_stopnja (g := fun _ => 1) (c := 0) continuousAt_const one_pos odd_one

/-- Razlaga, »Stopnja pola«, pol lihe stopnje pri g(c) < 0: levo +∞, desno −∞.
trditev: MAT-SS-3/racionalne-funkcije#pol-liha-stopnja-crtica
besedilo: »pri lihi stopnji ima graf na obeh straneh pola nasproten predznak (ena veja $+\infty$, druga $-\infty$)« -/
theorem pol_liha_stopnja' {g : ℝ → ℝ} {c : ℝ} {m : ℕ} (hg : ContinuousAt g c) (h0 : g c < 0) (hm : Odd m) :
    Tendsto (fun x => g x / (x - c) ^ m) (𝓝[<] c) atTop ∧
      Tendsto (fun x => g x / (x - c) ^ m) (𝓝[>] c) atBot := by
  have h := pol_liha_stopnja (g := fun x => -g x) hg.neg (by linarith) hm
  simp only [neg_div] at h
  exact ⟨tendsto_neg_atBot_iff.1 h.1, tendsto_neg_atTop_iff.1 h.2⟩

/-- Predpostavke `pol_liha_stopnja'` se dajo izpolniti (g = −1, c = 0, m = 1). -/
example := pol_liha_stopnja' (g := fun _ => -1) (c := 0) continuousAt_const (by norm_num) odd_one

/-- Razlaga, »Stopnja pola«, pol sode stopnje: g zvezna v c, g(c) > 0, m sod, m ≥ 1: obe veji gresta v +∞.
trditev: MAT-SS-3/racionalne-funkcije#pol-soda-stopnja
besedilo: »pri sodi stopnji gresta obe veji v isto smer.« -/
theorem pol_soda_stopnja {g : ℝ → ℝ} {c : ℝ} {m : ℕ} (hg : ContinuousAt g c) (h0 : 0 < g c) (hm : Even m) (hm1 : 1 ≤ m) :
    Tendsto (fun x => g x / (x - c) ^ m) (𝓝[<] c) atTop ∧
      Tendsto (fun x => g x / (x - c) ^ m) (𝓝[>] c) atTop := by
  constructor
  · simpa [div_eq_mul_inv] using (hg.tendsto.mono_left nhdsWithin_le_nhds).pos_mul_atTop h0
      (tendsto_inv_nhdsGT_zero.comp (potenca_levo_soda c hm hm1))
  · simpa [div_eq_mul_inv] using (hg.tendsto.mono_left nhdsWithin_le_nhds).pos_mul_atTop h0
      (tendsto_inv_nhdsGT_zero.comp (potenca_desno c hm1))

/-- Predpostavke `pol_soda_stopnja` se dajo izpolniti (g = 1, c = 0, m = 2). -/
example := pol_soda_stopnja (g := fun _ => 1) (c := 0) continuousAt_const one_pos even_two (by norm_num)

/-- Razlaga, »Stopnja pola«, pol sode stopnje pri g(c) < 0: obe veji gresta v −∞.
trditev: MAT-SS-3/racionalne-funkcije#pol-soda-stopnja-crtica
besedilo: »pri sodi stopnji gresta obe veji v isto smer.« -/
theorem pol_soda_stopnja' {g : ℝ → ℝ} {c : ℝ} {m : ℕ} (hg : ContinuousAt g c) (h0 : g c < 0) (hm : Even m) (hm1 : 1 ≤ m) :
    Tendsto (fun x => g x / (x - c) ^ m) (𝓝[<] c) atBot ∧
      Tendsto (fun x => g x / (x - c) ^ m) (𝓝[>] c) atBot := by
  have h := pol_soda_stopnja (g := fun x => -g x) hg.neg (by linarith) hm hm1
  simp only [neg_div] at h
  exact ⟨tendsto_neg_atTop_iff.1 h.1, tendsto_neg_atTop_iff.1 h.2⟩

/-- Predpostavke `pol_soda_stopnja'` se dajo izpolniti (g = −1, c = 0, m = 2). -/
example := pol_soda_stopnja' (g := fun _ => -1) (c := 0) continuousAt_const (by norm_num) even_two (by norm_num)

/-- Pomožna: pol stopnje 1: f(x) = g(x)/(x − c) za x ≠ c, g zvezna v c. Pri g(c) > 0 gre f levo v −∞ in desno v +∞.
pomozno -/
theorem pol1 {f g : ℝ → ℝ} {c : ℝ} (hg : ContinuousAt g c) (h0 : 0 < g c) (h : ∀ x, x ≠ c → f x = g x / (x - c)) :
    Tendsto f (𝓝[<] c) atBot ∧ Tendsto f (𝓝[>] c) atTop := by
  have k := pol_liha_stopnja hg h0 odd_one
  simp only [pow_one] at k
  exact ⟨k.1.congr' (eventually_nhdsWithin_of_forall fun x hx => (h x (ne_of_lt hx)).symm),
    k.2.congr' (eventually_nhdsWithin_of_forall fun x hx => (h x (ne_of_gt hx)).symm)⟩

/-- Pomožna: kot `pol1`, pri g(c) < 0 gre f levo v +∞ in desno v −∞.
pomozno -/
theorem pol1' {f g : ℝ → ℝ} {c : ℝ} (hg : ContinuousAt g c) (h0 : g c < 0) (h : ∀ x, x ≠ c → f x = g x / (x - c)) :
    Tendsto f (𝓝[<] c) atTop ∧ Tendsto f (𝓝[>] c) atBot := by
  have k := pol1 (f := fun x => -f x) (g := fun x => -g x) hg.neg (neg_pos.2 h0) fun x hx => by rw [h x hx, ← neg_div]
  exact ⟨tendsto_neg_atBot_iff.1 k.1, tendsto_neg_atTop_iff.1 k.2⟩

/-- Predpostavke `pol1` in `pol1'` se dajo izpolniti (g = 1 in g = −1, c = 0). -/
example := And.intro (pol1 (g := fun _ => 1) (c := 0) continuousAt_const one_pos fun _ _ => rfl)
  (pol1' (g := fun _ => -1) (c := 0) continuousAt_const (by norm_num) fun _ _ => rfl)

/-- Drugače, »Pol in njegova stopnja«: f(x) = g(x)/(x − c)ᵐ, g zvezna v c, g(c) ≠ 0, m ≥ 1. Blizu c števec ostane blizu g(c),
imenovalec gre proti 0, |f(x)| čez vse meje, g ima stalen predznak; (x − c)ᵐ ima levo in desno od c nasproten predznak natanko pri
lihem m.
trditev: MAT-SS-3/racionalne-funkcije#pol-in-stopnja
besedilo: »Če je po krajšanju $f(x) = \dfrac{g(x)}{(x - c)^m}$ in $g(c) \ne 0$, je $|f(x)|$ blizu $c$ poljubno velik, saj je števec blizu $g(c)$, imenovalec pa blizu $0$. Predznak $g$ je blizu $c$ stalen, $(x - c)^m$ pa zamenja predznak natanko pri lihem $m$.« -/
theorem pol_in_stopnja {g : ℝ → ℝ} {c : ℝ} {m : ℕ} (hg : ContinuousAt g c) (h0 : g c ≠ 0) (hm : 1 ≤ m) :
    Tendsto g (𝓝[≠] c) (𝓝 (g c)) ∧ Tendsto (fun x => (x - c) ^ m) (𝓝[≠] c) (𝓝 0) ∧
    Tendsto (fun x => |g x / (x - c) ^ m|) (𝓝[≠] c) atTop ∧ (∀ᶠ x in 𝓝 c, 0 < g x * g c) ∧ (Odd m ↔
    ∀ x y : ℝ, x < c → c < y → (x - c) ^ m * (y - c) ^ m < 0) := by
  have hi : Tendsto (fun x : ℝ => (x - c) ^ m) (𝓝[≠] c) (𝓝 0) := (potenca_lim c hm).mono_left nhdsWithin_le_nhds
  refine ⟨hg.tendsto.mono_left nhdsWithin_le_nhds, hi, ?_, ?_, fun h x y hx hy => ?_, fun h => ?_⟩
  · have h1 : Tendsto (fun x : ℝ => |(x - c) ^ m|) (𝓝[≠] c) (𝓝[>] 0) :=
      tendsto_nhdsWithin_iff.2 ⟨by simpa using hi.abs, eventually_nhdsWithin_of_forall fun x hx =>
        Set.mem_Ioi.2 (abs_pos.2 (pow_ne_zero _ (sub_ne_zero.2 hx)))⟩
    have h2 := (hg.abs.tendsto.mono_left nhdsWithin_le_nhds).pos_mul_atTop (abs_pos.2 h0)
      (tendsto_inv_nhdsGT_zero.comp h1)
    simpa [abs_div, div_eq_mul_inv] using h2
  · exact (hg.mul continuousAt_const).eventually (lt_mem_nhds (mul_self_pos.2 h0))
  · exact mul_neg_of_neg_of_pos (h.pow_neg (sub_neg.2 hx)) (pow_pos (sub_pos.2 hy) m)
  · by_contra ho
    have h1 := h (c - 1) (c + 1) (by linarith) (by linarith)
    rw [show c - 1 - c = -1 by ring, show c + 1 - c = 1 by ring, (Nat.not_odd_iff_even.1 ho).neg_one_pow] at h1
    norm_num at h1

/-- Predpostavke `pol_in_stopnja` se dajo izpolniti (1/(x − 2)²). -/
example := pol_in_stopnja (g := fun _ => 1) (c := 2) (m := 2) continuousAt_const one_ne_zero (by norm_num)

/-- Pomožna: če sta polinoma P in Q tuja (vse je okrajšano) in Q ≠ 0, je c ničla imenovalca natanko tedaj, ko gre |P(x)/Q(x)| ob c čez
vse meje (c je pol).
pomozno -/
theorem pol_natanko (P Q : ℝ[X]) (h : IsCoprime P Q) (hQ : Q ≠ 0) (c : ℝ) : Q.eval c = 0 ↔
    Tendsto (fun x => |P.eval x / Q.eval x|) (𝓝[≠] c) atTop := by
  constructor
  · intro hc
    have hP : P.eval c ≠ 0 := by
      obtain ⟨u, v, e⟩ := h
      intro hp; simpa [hp, hc] using congrArg (eval c) e
    have h1 : Tendsto (fun x => |Q.eval x|) (𝓝[≠] c) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have := (Q.continuous.abs.tendsto c).mono_left (nhdsWithin_le_nhds (s := {c}ᶜ))
        simpa [hc] using this
      · exact ((eventually_eval_ne_zero_cofinite hQ).filter_mono (nhdsNE_le_cofinite _)).mono
          fun x hx => Set.mem_Ioi.2 (abs_pos.2 hx)
    have h2 := ((P.continuous.abs.tendsto c).mono_left nhdsWithin_le_nhds).pos_mul_atTop (abs_pos.2 hP)
      (tendsto_inv_nhdsGT_zero.comp h1)
    simpa [abs_div, div_eq_mul_inv] using h2
  · intro ht
    by_contra hc
    exact not_tendsto_nhds_of_tendsto_atTop ht _
      (((P.continuousAt.div Q.continuousAt hc).abs).tendsto.mono_left nhdsWithin_le_nhds)

/-- Predpostavke `pol_natanko` se dajo izpolniti (1/x, pol 0). -/
example := (pol_natanko 1 X isCoprime_one_left X_ne_zero 0).1 (by simp)

/-- Razlaga, »luknja« (in Povzetek »okrajšan skupni faktor pusti luknjo«): če je f(x) = k(x) za vse x ≠ c (po krajšanju) in je k zvezna
v c, ima f v c limito k(c): graf je graf k brez ene točke.
trditev: MAT-SS-3/racionalne-funkcije#luknja
besedilo: »Če ga po krajšanju v imenovalcu ni več, namesto pola ostane v grafu le prazna točka, **luknja**.« -/
theorem luknja {f k : ℝ → ℝ} {c : ℝ} (h : ∀ x, x ≠ c → f x = k x) (hk : ContinuousAt k c) : Tendsto f (𝓝[≠] c) (𝓝 (k c)) :=
  (hk.tendsto.mono_left nhdsWithin_le_nhds).congr'
    (eventually_nhdsWithin_of_forall fun x hx => (h x hx).symm)

/-- Predpostavke `luknja` se dajo izpolniti (f = k = id). -/
example := luknja (f := id) (k := id) (c := 0) (fun _ _ => rfl) continuousAt_id

/-- Ustno vprašanje 1 (in Razlaga, »Ničle, poli in luknje«): števec D·P₁, imenovalec D·Q₁, po krajšanju skupnih faktorjev D sta P₁ in
Q₁ tuja. Kjer je funkcija definirana, je enaka P₁/Q₁ in ima ničle natanko v ničlah P₁; poli so natanko ničle Q₁; ničla imenovalca, ki
po krajšanju ni več ničla Q₁, je luknja (limita je končna).
trditev: MAT-SS-3/racionalne-funkcije#ustno1
besedilo: »Ko števec in imenovalec razcepimo in okrajšamo skupne faktorje, so ničle funkcije ničle števca (razen v luknjah), poli pa ničle imenovalca. Če se faktor $(x - c)$ iz imenovalca povsem okrajša, ima graf pri $x = c$ luknjo in ne pola.« -/
theorem ustno1 (D P₁ Q₁ : ℝ[X]) (hD : D ≠ 0) (hQ : Q₁ ≠ 0) (h : IsCoprime P₁ Q₁) :
    (∀ x, (D * Q₁).eval x ≠ 0 → (D * P₁).eval x / (D * Q₁).eval x = P₁.eval x / Q₁.eval x ∧
      ((D * P₁).eval x / (D * Q₁).eval x = 0 ↔ P₁.eval x = 0)) ∧
    (∀ c, Q₁.eval c = 0 ↔ Tendsto (fun x => |(D * P₁).eval x / (D * Q₁).eval x|) (𝓝[≠] c) atTop) ∧
    ∀ c, (D * Q₁).eval c = 0 → Q₁.eval c ≠ 0 →
      Tendsto (fun x => (D * P₁).eval x / (D * Q₁).eval x) (𝓝[≠] c) (𝓝 (P₁.eval c / Q₁.eval c)) := by
  have k : ∀ x, D.eval x ≠ 0 → (D * P₁).eval x / (D * Q₁).eval x = P₁.eval x / Q₁.eval x := fun x hx => by
    rw [eval_mul, eval_mul, mul_div_mul_left _ _ hx]
  have ev : ∀ c, ∀ᶠ x in 𝓝[≠] c, D.eval x ≠ 0 := fun c =>
    (eventually_eval_ne_zero_cofinite hD).filter_mono (nhdsNE_le_cofinite _)
  refine ⟨fun x hx => ?_, fun c => (pol_natanko P₁ Q₁ h hQ c).trans (tendsto_congr' ?_), fun c _ hc => ?_⟩
  · rw [eval_mul] at hx
    have e := k x (left_ne_zero_of_mul hx)
    exact ⟨e, by rw [e, nicle_iz_stevca _ _ (right_ne_zero_of_mul hx)]⟩
  · exact (ev c).mono fun x hx => by simp only [k x hx]
  · exact ((P₁.continuousAt.div Q₁.continuousAt hc).tendsto.mono_left nhdsWithin_le_nhds).congr'
      ((ev c).mono fun x hx => (k x hx).symm)

/-- Predpostavke `ustno1` se dajo izpolniti ((x − 1)·1/((x − 1)·x): luknja pri 1). -/
example := (ustno1 (X - C 1) 1 X (X_sub_C_ne_zero 1) X_ne_zero isCoprime_one_left).2.2 1 (by simp) (by simp)

/-- Razlaga, »Asimptote iz deljenja«: pri deljenju polinoma P s Q ≠ 0 dobimo količnik P / Q in ostanek P % Q nižje stopnje od Q.
trditev: MAT-SS-3/racionalne-funkcije#deljenje-polinomov
besedilo: »Splošno števec delimo z imenovalcem, kot znaš iz lekcije o polinomih: $p(x) = q(x)\,k(x) + r(x)$, stopnja ostanka $r$ je manjša od stopnje $q$.« -/
theorem deljenje_polinomov (P Q : ℝ[X]) (hQ : Q ≠ 0) : ∃ K R : ℝ[X], P = Q * K + R ∧
    (∀ x, P.eval x = Q.eval x * K.eval x + R.eval x) ∧ R.degree < Q.degree := by
  have h := (EuclideanDomain.div_add_mod P Q).symm
  exact ⟨P / Q, P % Q, h, fun x => by conv_lhs => rw [h, eval_add, eval_mul], degree_mod_lt P hQ⟩

/-- Predpostavka `deljenje_polinomov` se da izpolniti ((x² + 1) : x). -/
example := deljenje_polinomov (X ^ 2 + 1) X X_ne_zero

/-- Razlaga, »Asimptote iz deljenja«: iz p(x) = q(x)k(x) + r(x) in q(x) ≠ 0 sledi f(x) = p(x)/q(x) = k(x) + r(x)/q(x).
trditev: MAT-SS-3/racionalne-funkcije#deljenje
besedilo: »$p(x) = q(x)\,k(x) + r(x)$, stopnja ostanka $r$ je manjša od stopnje $q$. Potem je $$f(x) = k(x) + \frac{r(x)}{q(x)}$$« -/
theorem deljenje (p q k r : ℝ) (h : p = q * k + r) (hq : q ≠ 0) : p / q = k + r / q := by rw [h]; field_simp

/-- Predpostavke `deljenje` se dajo izpolniti (5 = 2·2 + 1). -/
example := deljenje 5 2 2 1 (by norm_num) (by norm_num)

/-- Razlaga, »Asimptote iz deljenja« (»Bolj natančno«, ustno vprašanje 2): če je P = Q·K + R in ima ostanek R nižjo stopnjo kot Q, gre
P(x)/Q(x) − K(x) = R(x)/Q(x) proti 0 v +∞ in v −∞: graf se bliža grafu količnika K (poševna asimptota, ko je K stopnje 1).
trditev: MAT-SS-3/racionalne-funkcije#asimptota-kolicnik
besedilo: »Ulomek $\frac{r(x)}{q(x)}$ gre za velike $|x|$ proti $0$, zato se graf bliža grafu količnika $k$.« -/
theorem asimptota_kolicnik (P Q K R : ℝ[X]) (h : P = Q * K + R) (hdeg : R.degree < Q.degree) :
    Tendsto (fun x => P.eval x / Q.eval x - K.eval x) atTop (𝓝 0) ∧
      Tendsto (fun x => P.eval x / Q.eval x - K.eval x) atBot (𝓝 0) := by
  have hQ : Q ≠ 0 := by rintro rfl; simp at hdeg
  have key : ∀ x, Q.eval x ≠ 0 → P.eval x / Q.eval x - K.eval x = R.eval x / Q.eval x := by
    intro x hx; rw [h]; simp only [eval_add, eval_mul]; field_simp; ring
  have ev := eventually_eval_ne_zero_cofinite hQ
  exact ⟨(div_tendsto_atTop_zero_of_degree_lt hdeg).congr'
      ((ev.filter_mono atTop_le_cofinite).mono fun x hx => (key x hx).symm),
    (div_tendsto_atBot_zero_of_degree_lt hdeg).congr'
      ((ev.filter_mono atBot_le_cofinite).mono fun x hx => (key x hx).symm)⟩

/-- Predpostavke `asimptota_kolicnik` se dajo izpolniti (x² + 1 = x·x + 1, »Bolj natančno«). -/
example := asimptota_kolicnik (X ^ 2 + 1) X X 1 (by ring) (by rw [degree_one, degree_X]; exact zero_lt_one)

/-- Razlaga, »Asimptote iz deljenja«: s količnikom K in ostankom R (stopnja R manjša od stopnje Q) je f(x) = K(x) + R(x)/Q(x) povsod,
kjer je Q(x) ≠ 0.
trditev: MAT-SS-3/racionalne-funkcije#kolicnik-in-ostanek
besedilo: »$$f(x) = k(x) + \frac{r(x)}{q(x)}$$« -/
theorem kolicnik_in_ostanek (P Q : ℝ[X]) (hQ : Q ≠ 0) : ∃ K R : ℝ[X], R.degree < Q.degree ∧
    ∀ x, Q.eval x ≠ 0 → P.eval x / Q.eval x = K.eval x + R.eval x / Q.eval x := by
  obtain ⟨K, R, -, h, hR⟩ := deljenje_polinomov P Q hQ
  exact ⟨K, R, hR, fun x hx => deljenje _ _ _ _ (h x) hx⟩

/-- Predpostavka `kolicnik_in_ostanek` se da izpolniti ((x² + 1) : x). -/
example := kolicnik_in_ostanek (X ^ 2 + 1) X X_ne_zero

/-- Pomožna: če je stopnja P za d večja od stopnje Q ≠ 0, ima količnik P / Q stopnjo d, razlika P(x)/Q(x) − (P / Q)(x) pa gre v ±∞
proti 0.
pomozno -/
theorem visji_stevec (P Q : ℝ[X]) (hQ : Q ≠ 0) (d : ℕ) (h : P.degree = Q.degree + d) : (P / Q).degree = d ∧
    Tendsto (fun x => P.eval x / Q.eval x - (P / Q).eval x) atTop (𝓝 0) ∧ Tendsto (fun x => P.eval x / Q.eval x - (P / Q).eval x) atBot
    (𝓝 0) := by
  refine ⟨?_, asimptota_kolicnik P Q _ _ (EuclideanDomain.div_add_mod P Q).symm (degree_mod_lt P hQ)⟩
  have e := degree_add_div hQ (h ▸ le_add_of_nonneg_right (by exact_mod_cast Nat.zero_le d))
  rw [h] at e
  exact (WithBot.add_left_inj (degree_ne_bot.2 hQ)).1 e

/-- Predpostavke `visji_stevec` se dajo izpolniti (x² : x, d = 1). -/
example := visji_stevec (X ^ 2) X X_ne_zero 1 (by rw [degree_X_pow, degree_X]; rfl)

/-- Ponovitev: števec stopnje za 1 višje od imenovalca: količnik k ima stopnjo 1 in graf se bliža (poševni) premici y = k(x).
trditev: MAT-SS-3/racionalne-funkcije#asimptota-posevna
besedilo: »števec višji za $1$: poševna asimptota $y = k(x)$, $k$ je količnik $p : q$ (na pamet)« -/
theorem asimptota_posevna (P Q : ℝ[X]) (hQ : Q ≠ 0) (h : P.degree = Q.degree + 1) : ∃ k n : ℝ, k ≠ 0 ∧ P / Q = C k * X + C n ∧
    Tendsto (fun x => P.eval x / Q.eval x - (k * x + n)) atTop (𝓝 0) ∧ Tendsto (fun x => P.eval x / Q.eval x - (k * x + n)) atBot (𝓝 0)
    := by
  obtain ⟨hd, h1, h2⟩ := visji_stevec P Q hQ 1 h
  obtain ⟨k, hk, n, e⟩ := natDegree_eq_one.1 (natDegree_eq_of_degree_eq_some hd)
  refine ⟨k, n, hk, e.symm, ?_⟩
  rw [← e] at h1 h2
  simpa using And.intro h1 h2

/-- Predpostavke `asimptota_posevna` se dajo izpolniti (x² : x). -/
example := asimptota_posevna (X ^ 2) X X_ne_zero (by rw [degree_X_pow, degree_X]; rfl)

/-- Razlaga: če je števec za 2 ali več stopenj višji, se graf bliža grafu količnika K (stopnje vsaj 2), nobena premica y = kx + n pa ni
asimptota, ne desno ne levo.
trditev: MAT-SS-3/racionalne-funkcije#asimptota-premice-ni
besedilo: »Če je števec višji za $2$ ali več, se graf daleč zunaj obnaša kot polinom $k$, asimptote v obliki premice pa ni.« -/
theorem asimptota_premice_ni (P Q : ℝ[X]) (hQ : Q ≠ 0) (d : ℕ) (hd : 2 ≤ d) (h : P.degree = Q.degree + d) :
    (P / Q).degree = d ∧ Tendsto (fun x => P.eval x / Q.eval x - (P / Q).eval x) atTop (𝓝 0) ∧
    Tendsto (fun x => P.eval x / Q.eval x - (P / Q).eval x) atBot (𝓝 0) ∧
    ∀ k n : ℝ, ¬ Tendsto (fun x => P.eval x / Q.eval x - (k * x + n)) atTop (𝓝 0) ∧
      ¬ Tendsto (fun x => P.eval x / Q.eval x - (k * x + n)) atBot (𝓝 0) := by
  obtain ⟨h0, h1, h2⟩ := visji_stevec P Q hQ d h
  refine ⟨h0, h1, h2, fun k n => ?_⟩
  have hn : ¬ (P / Q - (C k * X + C n)).degree < (1 : ℝ[X]).degree := by
    have hl : (C k * X + C n).degree < (P / Q).degree := by
      rw [h0]; exact degree_linear_le.trans_lt (by exact_mod_cast hd)
    rw [degree_sub_eq_left_of_degree_lt hl, h0, degree_one]; exact_mod_cast Nat.not_lt_zero d
  constructor <;> intro t <;> apply hn
  · refine (div_tendsto_atTop_zero_iff_degree_lt one_ne_zero).1 ?_
    simpa using t.sub h1
  · refine (div_tendsto_atBot_zero_iff_degree_lt one_ne_zero).1 ?_
    simpa using t.sub h2

/-- Predpostavke `asimptota_premice_ni` se dajo izpolniti (x³ : x). -/
example := asimptota_premice_ni (X ^ 3) X X_ne_zero 2 le_rfl (by rw [degree_X_pow, degree_X]; rfl)

/-- Razlaga, vodoravna asimptota, »števec nižje stopnje: y = 0«.
trditev: MAT-SS-3/racionalne-funkcije#asimptota-nizja-stopnja
besedilo: »Če ima števec nižjo stopnjo kot imenovalec, je asimptota $y = 0$.« -/
theorem asimptota_nizja_stopnja (P Q : ℝ[X]) (hdeg : P.degree < Q.degree) :
    Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 0) ∧
      Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 0) :=
  ⟨div_tendsto_atTop_zero_of_degree_lt hdeg, div_tendsto_atBot_zero_of_degree_lt hdeg⟩

/-- Predpostavka `asimptota_nizja_stopnja` se da izpolniti (P = 5, Q = X). -/
example := asimptota_nizja_stopnja (C 5) X (by rw [degree_X]; exact (degree_C_le).trans_lt (by decide))

/-- Razlaga, vodoravna asimptota, »enaki stopnji: y = aₙ/bₙ« (vodilna koeficienta).
trditev: MAT-SS-3/racionalne-funkcije#asimptota-enaki-stopnji
besedilo: »Pri enakih stopnjah je asimptota $y = \frac{a_n}{b_n}$, kjer sta $a_n$ in $b_n$ vodilna koeficienta števca in imenovalca.« -/
theorem asimptota_enaki_stopnji (P Q : ℝ[X]) (hdeg : P.degree = Q.degree) :
    Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 (P.leadingCoeff / Q.leadingCoeff)) ∧
      Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 (P.leadingCoeff / Q.leadingCoeff)) :=
  ⟨div_tendsto_atTop_leadingCoeff_div_of_degree_eq hdeg,
    div_tendsto_atBot_leadingCoeff_div_of_degree_eq hdeg⟩

/-- Predpostavka `asimptota_enaki_stopnji` se da izpolniti (P = Q = X). -/
example := asimptota_enaki_stopnji X X rfl

/-- Razlaga, »števec nižje stopnje: y = 0« s primerom 5/(x + 4).
trditev: MAT-SS-3/racionalne-funkcije#nizja-primer
besedilo: »Števec nižje stopnje: $y = 0$, npr. $\frac{5}{x + 4}$.« -/
theorem nizja_primer : (∀ P Q : ℝ[X], P.degree < Q.degree → Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 0) ∧
      Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 0)) ∧
    Tendsto (fun x : ℝ => 5 / (x + 4)) atTop (𝓝 0) ∧ Tendsto (fun x : ℝ => 5 / (x + 4)) atBot (𝓝 0) := by
  refine ⟨asimptota_nizja_stopnja, ?_⟩
  have h := asimptota_nizja_stopnja (C 5) (X + C 4) (by rw [degree_X_add_C]; exact degree_C_le.trans_lt (by decide))
  simpa only [eval_C, eval_add, eval_X] using h

/-- Predpostavka v `nizja_primer` se da izpolniti (5/x). -/
example := nizja_primer.1 (C 5) X (by rw [degree_X]; exact degree_C_le.trans_lt (by decide))

/-- Razlaga, »enaki stopnji: y = aₙ/bₙ« s primerom 6x/(x + 3).
trditev: MAT-SS-3/racionalne-funkcije#enaki-primer
besedilo: »Enaki stopnji: $y = \frac{a_n}{b_n}$, npr. $\frac{6x}{x + 3}$ ima $y = 6$.« -/
theorem enaki_primer : (∀ P Q : ℝ[X], P.degree = Q.degree →
      Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 (P.leadingCoeff / Q.leadingCoeff)) ∧
      Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 (P.leadingCoeff / Q.leadingCoeff))) ∧
    Tendsto (fun x : ℝ => 6 * x / (x + 3)) atTop (𝓝 6) ∧ Tendsto (fun x : ℝ => 6 * x / (x + 3)) atBot (𝓝 6) := by
  refine ⟨asimptota_enaki_stopnji, ?_⟩
  have h := asimptota_enaki_stopnji (C 6 * X) (X + C 3) (by rw [degree_X_add_C, degree_C_mul_X (by norm_num)])
  simpa only [eval_mul, eval_C, eval_add, eval_X, leadingCoeff_mul, leadingCoeff_C, leadingCoeff_X,
    leadingCoeff_X_add_C, mul_one, div_one] using h

/-- Predpostavka v `enaki_primer` se da izpolniti (P = Q = X). -/
example := enaki_primer.1 X X rfl

/-- Razlaga, »števec višji za 1: poševna asimptota y = k(x)« s primerom (x² + 1)/x, ki ima asimptoto y = x.
trditev: MAT-SS-3/racionalne-funkcije#visji-primer
besedilo: »Števec višji za $1$: poševna asimptota $y = k(x)$, npr. $\frac{x^2 + 1}{x}$ ima $y = x$.« -/
theorem visji_primer : (∀ P Q : ℝ[X], Q ≠ 0 → P.degree = Q.degree + 1 → (P / Q).degree = 1 ∧
      Tendsto (fun x => P.eval x / Q.eval x - (P / Q).eval x) atTop (𝓝 0) ∧
      Tendsto (fun x => P.eval x / Q.eval x - (P / Q).eval x) atBot (𝓝 0)) ∧
    Tendsto (fun x : ℝ => (x ^ 2 + 1) / x - x) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => (x ^ 2 + 1) / x - x) atBot (𝓝 0) := by
  refine ⟨fun P Q hQ h => visji_stevec P Q hQ 1 h, ?_⟩
  have h := asimptota_kolicnik (X ^ 2 + 1) X X 1 (by ring) (by rw [degree_one, degree_X]; exact zero_lt_one)
  simpa only [eval_add, eval_pow, eval_X, eval_one] using h

/-- Predpostavke v `visji_primer` se dajo izpolniti (x² : x). -/
example := visji_primer.1 (X ^ 2) X X_ne_zero (by rw [degree_X_pow, degree_X]; rfl)

/-- Povzetek, tabela, druga vrstica: enaki stopnji n, y = aₙ/bₙ s koeficientoma pri xⁿ.
trditev: MAT-SS-3/racionalne-funkcije#tabela-enaka
besedilo: »| enaka | $y = \frac{a_n}{b_n}$ |« -/
theorem tabela_enaka (P Q : ℝ[X]) (n : ℕ) (hP : P.degree = n) (hQ : Q.degree = n) :
    Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 (P.coeff n / Q.coeff n)) ∧ Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 (P.coeff
    n / Q.coeff n)) := by
  have h := asimptota_enaki_stopnji P Q (hP.trans hQ.symm)
  rwa [leadingCoeff, leadingCoeff, natDegree_eq_of_degree_eq_some hP, natDegree_eq_of_degree_eq_some hQ] at h

/-- Predpostavke `tabela_enaka` se dajo izpolniti (P = Q = X, n = 1). -/
example := tabela_enaka X X 1 degree_X degree_X

/-- Ponovitev: števec nižje stopnje kot imenovalec, vodoravna asimptota y = 0; pri Q ≠ 0 velja tudi obratno.
trditev: MAT-SS-3/racionalne-funkcije#ponovitev-nizja
besedilo: »števec nižje stopnje: vodoravna asimptota $y = 0$« -/
theorem ponovitev_nizja (P Q : ℝ[X]) (hQ : Q ≠ 0) : (P.degree < Q.degree ↔ Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 0)) ∧
    (P.degree < Q.degree ↔ Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 0)) :=
  ⟨(div_tendsto_atTop_zero_iff_degree_lt hQ).symm, (div_tendsto_atBot_zero_iff_degree_lt hQ).symm⟩

/-- Predpostavka `ponovitev_nizja` se da izpolniti (1/x). -/
example := (ponovitev_nizja 1 X X_ne_zero).1.1 (by rw [degree_one, degree_X]; exact zero_lt_one)

/-- Ponovitev: enaki stopnji n, vodoravna asimptota y = aₙ/bₙ, števec in imenovalec zapisana s koeficienti.
trditev: MAT-SS-3/racionalne-funkcije#ponovitev-enaki
besedilo: »enaki stopnji: vodoravna asimptota $y = \frac{a_n}{b_n}$« -/
theorem ponovitev_enaki (n : ℕ) (a b : ℕ → ℝ) (ha : a n ≠ 0) (hb : b n ≠ 0) : Tendsto (fun x => (∑ i ∈ Finset.range (n + 1), a i * x ^
    i) / ∑ i ∈ Finset.range (n + 1), b i * x ^ i) atTop (𝓝 (a n / b n)) ∧ Tendsto (fun x => (∑ i ∈ Finset.range (n + 1), a i * x ^ i) /
    ∑ i ∈ Finset.range (n + 1), b i * x ^ i) atBot (𝓝 (a n / b n)) := by
  have hd : ∀ c : ℕ → ℝ, c n ≠ 0 → (∑ i ∈ Finset.range (n + 1), C (c i) * X ^ i).degree = (n : WithBot ℕ) := fun c hc => by
    refine degree_eq_of_le_of_coeff_ne_zero ((degree_sum_le _ _).trans (Finset.sup_le fun i hi => ?_)) (by simpa using hc)
    exact (degree_C_mul_X_pow_le i _).trans (by exact_mod_cast Nat.lt_succ_iff.1 (Finset.mem_range.1 hi))
  simpa [eval_finsetSum] using tabela_enaka _ _ n (hd a ha) (hd b hb)

/-- Predpostavke `ponovitev_enaki` se dajo izpolniti (n = 1, vsi koeficienti 1). -/
example := ponovitev_enaki 1 1 1 one_ne_zero one_ne_zero

/-- Primer 1, obrazec: števec P in imenovalec Q ≠ 0 brez skupnih faktorjev. Ničle so rešitve P(x) = 0, poli rešitve Q(x) = 0, pri
enakih stopnjah je asimptota količnik vodilnih koeficientov.
trditev: MAT-SS-3/racionalne-funkcije#primer1-obrazec
besedilo: »Ničle: $p(x) = 0$; poli: $q(x) = 0$; pri enakih stopnjah $y = \dfrac{a_n}{b_n}$« -/
theorem primer1_obrazec (P Q : ℝ[X]) (h : IsCoprime P Q) (hQ : Q ≠ 0) :
    (∀ x, (Q.eval x ≠ 0 ∧ P.eval x / Q.eval x = 0) ↔ P.eval x = 0) ∧
    (∀ c, Tendsto (fun x => |P.eval x / Q.eval x|) (𝓝[≠] c) atTop ↔ Q.eval c = 0) ∧
    (P.degree = Q.degree → Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 (P.leadingCoeff / Q.leadingCoeff)) ∧
      Tendsto (fun x => P.eval x / Q.eval x) atBot (𝓝 (P.leadingCoeff / Q.leadingCoeff))) := by
  refine ⟨fun x => ⟨fun ⟨hx, e⟩ => (nicle_iz_stevca _ _ hx).1 e, fun e => ⟨fun hx => ?_, by simp [e]⟩⟩,
    fun c => (pol_natanko P Q h hQ c).symm, asimptota_enaki_stopnji P Q⟩
  obtain ⟨u, v, i⟩ := h
  simpa [e, hx] using congrArg (eval x) i

/-- Predpostavke `primer1_obrazec` se dajo izpolniti (1/1). -/
example := (primer1_obrazec 1 1 isCoprime_one_left one_ne_zero).2.2 rfl

/-- Primer 2, obrazec: skupni faktor (x − c) okrajšamo (x ≠ c); pri enakih stopnjah asimptota y = aₙ/bₙ ostane količnik vodilnih
koeficientov prvotnega ulomka.
trditev: MAT-SS-3/racionalne-funkcije#primer2-obrazec
besedilo: »Razcep, nato krajšanje skupnega faktorja $(x - c)$; pri enakih stopnjah $y = \dfrac{a_n}{b_n}$« -/
theorem primer2_obrazec (P Q : ℝ[X]) (c : ℝ) :
    (∀ x, x ≠ c → ((X - C c) * P).eval x / ((X - C c) * Q).eval x = P.eval x / Q.eval x) ∧
    (((X - C c) * P).degree = ((X - C c) * Q).degree → ∀ F ∈ ({atTop, atBot} : Set (Filter ℝ)),
      Tendsto (fun x => P.eval x / Q.eval x) F (𝓝 (((X - C c) * P).leadingCoeff / ((X - C c) * Q).leadingCoeff))) := by
  refine ⟨fun x hx => ?_, fun h F hF => ?_⟩
  · rw [eval_mul, eval_mul, eval_sub, eval_X, eval_C, mul_div_mul_left _ _ (sub_ne_zero.2 hx)]
  · have e : P.degree = Q.degree := by
      rw [degree_mul, degree_mul] at h
      exact (WithBot.add_left_inj (degree_ne_bot.2 (X_sub_C_ne_zero c))).1 h
    rw [leadingCoeff_mul, leadingCoeff_mul, leadingCoeff_X_sub_C, one_mul, one_mul]
    rcases hF with rfl | rfl
    exacts [(asimptota_enaki_stopnji P Q e).1, (asimptota_enaki_stopnji P Q e).2]

/-- Predpostavke `primer2_obrazec` se dajo izpolniti ((x + 2)/(x + 1), c = 2). -/
example := (primer2_obrazec (X + C 2) (X + C 1) 2).2 (by rw [degree_mul, degree_mul, degree_X_add_C, degree_X_add_C]) atTop (by simp)

/-- Povzetek, racionalna enačba (tudi Razlaga, najmanjši skupni imenovalec): enačba ∑ Aᵢ/Bᵢ = 0 s polinomi, M je najmanjši skupni
imenovalec, M = Bᵢ·Kᵢ. (1) M(x) ≠ 0 natanko tedaj, ko so vsi Bᵢ(x) ≠ 0. (2) Pri teh pogojih ima prvotna enačba iste rešitve kot
pomnožena ∑ Aᵢ·Kᵢ = 0; kandidat, ki je ničla imenovalca, odpade.
trditev: MAT-SS-3/racionalne-funkcije#racionalna-enacba
besedilo: »**Racionalna enačba:** pogoji (imenovalci $\ne 0$), množenje z najmanjšim skupnim imenovalcem, rešitev, preizkus.« -/
theorem racionalna_enacba {ι : Type} (s : Finset ι) (A B K : ι → ℝ[X]) (M : ℝ[X]) (hK : ∀ i ∈ s, M = B i * K i)
    (hmin : ∀ N, (∀ i ∈ s, B i ∣ N) → M ∣ N) (x : ℝ) : (M.eval x ≠ 0 ↔ ∀ i ∈ s, (B i).eval x ≠ 0) ∧
    (((∀ i ∈ s, (B i).eval x ≠ 0) ∧ ∑ i ∈ s, (A i).eval x / (B i).eval x = 0) ↔
      (∀ i ∈ s, (B i).eval x ≠ 0) ∧ ∑ i ∈ s, (A i).eval x * (K i).eval x = 0) := by
  have h1 : M.eval x ≠ 0 ↔ ∀ i ∈ s, (B i).eval x ≠ 0 := by
    refine ⟨fun h i hi h0 => h (by rw [hK i hi, eval_mul, h0, zero_mul]), fun h h0 => ?_⟩
    obtain ⟨T, hT⟩ := hmin (∏ i ∈ s, B i) fun i hi => Finset.dvd_prod_of_mem B hi
    have h2 : (∏ i ∈ s, B i).eval x = 0 := by rw [hT, eval_mul, h0, zero_mul]
    rw [eval_prod] at h2
    exact Finset.prod_ne_zero_iff.2 h h2
  refine ⟨h1, and_congr_right fun h => ?_⟩
  have h3 : M.eval x * ∑ i ∈ s, (A i).eval x / (B i).eval x = ∑ i ∈ s, (A i).eval x * (K i).eval x := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    have := h i hi
    rw [hK i hi, eval_mul]; field_simp
  rw [← h3, mul_eq_zero, or_iff_right (h1.2 h)]

/-- Predpostavke `racionalna_enacba` se dajo izpolniti (en ulomek (x − 1)/x). -/
example := racionalna_enacba {()} (fun _ => X - C 1) (fun _ => X) (fun _ => 1) X (by simp) (by simp) 1

/-- Primer 4, obrazec za enačbo a/b = c/d: pri pogojih b ≠ 0, d ≠ 0 obe strani pomnožimo s skupnim imenovalcem m = b·k = d·l ≠ 0;
rešitve pomnožene enačbe a·k = c·l, ki izpolnijo pogoje, so natanko rešitve prvotne.
trditev: MAT-SS-3/racionalne-funkcije#primer4-obrazec
besedilo: »Pogoji: imenovalci $\ne 0$; obe strani pomnožimo z najmanjšim skupnim imenovalcem; preizkus s pogoji« -/
theorem primer4_obrazec (a b c d k l m : ℝ) (hb : b ≠ 0) (hd : d ≠ 0) (hk : k ≠ 0) (h1 : m = b * k) (h2 : m = d * l) :
    (a / b * m = a * k ∧ c / d * m = c * l) ∧ (a / b = c / d ↔ a * k = c * l) := by
  have e1 : a / b * m = a * k := by rw [h1]; field_simp
  have e2 : c / d * m = c * l := by rw [h2]; field_simp
  refine ⟨⟨e1, e2⟩, ?_⟩
  rw [← e1, ← e2, mul_left_inj' (by rw [h1]; exact mul_ne_zero hb hk)]

/-- Predpostavke `primer4_obrazec` se dajo izpolniti (1/2 in 2/4, m = 4). -/
example := primer4_obrazec 1 2 2 4 2 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Zakaj se tega učimo (uvod) -/

/-- Uvod: za 6 km s povprečjem 6 km/h imaš natanko 6/6 = 1 uro, vzpon (3 km s 3 km/h) pa traja 3/3 = 1 uro.
trditev: MAT-SS-3/racionalne-funkcije#uvod-ura
besedilo: »Za $6\,\mathrm{km}$ s povprečjem $6\,\mathrm{km/h}$ imaš na voljo natanko eno uro, to uro pa si porabil že za vzpon.« -/
theorem uvod_ura : (6 : ℝ) / 6 = 1 ∧ (3 : ℝ) / 3 = 1 := by norm_num

/-- Uvod: čas poti je 3/3 + 3/v = 1 + 3/v ur, povprečna hitrost 6/(1 + 3/v), po razširitvi z v je v̄(v) = 6v/(v + 3) (v > 0).
trditev: MAT-SS-3/racionalne-funkcije#uvod-povprecna
besedilo: »Če greš nazaj s hitrostjo $v$, porabiš za vso pot $1 + \frac{3}{v}$ ur. Povprečna hitrost je pot, deljena s časom: $\bar v = \dfrac{6}{1 + \frac{3}{v}}$. Ko ulomek razširimo z $v$, dobimo $$\bar v(v) = \frac{6v}{v + 3}.$$« -/
theorem uvod_povprecna (v : ℝ) (hv : 0 < v) : (6 : ℝ) / (3 / 3 + 3 / v) = 6 / (1 + 3 / v) ∧
    (6 : ℝ) / (1 + 3 / v) = 6 * v / (v + 3) := by
  have h3 : v + 3 ≠ 0 := by linarith
  exact ⟨by norm_num, by field_simp⟩

/-- Predpostavka `uvod_povprecna` se da izpolniti (v = 9). -/
example := uvod_povprecna 9 (by norm_num)

/-- Uvod: 3 km s hitrostjo 3 km/h in 3 km s hitrostjo v (km/h) trajata skupaj 1 + 3/v ur, povprečna hitrost (vsa pot 3 + 3 deljeno z
vsem časom) je 6/(1 + 3/v). Časa t₁, t₂ sta določena s pot = hitrost · čas.
trditev: MAT-SS-3/racionalne-funkcije#uvod-cas
besedilo: »Če greš nazaj s hitrostjo $v$, porabiš za vso pot $1 + \frac{3}{v}$ ur. Povprečna hitrost je pot, deljena s časom: $\bar v = \dfrac{6}{1 + \frac{3}{v}}$.« -/
theorem uvod_cas (v t₁ t₂ : ℝ) (hv : 0 < v) (h1 : 3 * t₁ = 3) (h2 : v * t₂ = 3) : t₁ + t₂ = 1 + 3 / v ∧
    (3 + 3) / (t₁ + t₂) = 6 / (1 + 3 / v) := by
  have e1 : t₁ = 1 := by linarith
  have e2 : t₂ = 3 / v := by rw [eq_div_iff hv.ne']; linarith
  rw [e1, e2]; exact ⟨rfl, by norm_num⟩

/-- Predpostavke `uvod_cas` se dajo izpolniti (v = 3). -/
example := uvod_cas 3 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Uvod: povprečna hitrost (vsa pot 6 km, deljena s časom 3/3 + 3/v) je za vsak v > 0 enaka 6v/(v + 3).
trditev: MAT-SS-3/racionalne-funkcije#uvod-obrazec
besedilo: »$$\bar v(v) = \frac{6v}{v + 3}.$$« -/
theorem uvod_obrazec (h : ℝ → ℝ) (hh : ∀ v, h v = 6 / (3 / 3 + 3 / v)) : ∀ v, 0 < v → h v = 6 * v / (v + 3) :=
  fun v hv => (hh v).trans ((uvod_povprecna v hv).1.trans (uvod_povprecna v hv).2)

/-- Predpostavki `uvod_obrazec` se dasta izpolniti (v = 9). -/
example := uvod_obrazec _ (fun _ => rfl) 9 (by norm_num)

/-- Uvod: pri v = 9 km/h je povprečna hitrost le 4,5 km/h.
trditev: MAT-SS-3/racionalne-funkcije#uvod-v9
besedilo: »Pri $v = 9\,\mathrm{km/h}$ dobiš le $4{,}5\,\mathrm{km/h}$.« -/
theorem uvod_v9 : (6 : ℝ) * 9 / (9 + 3) = 9 / 2 := by norm_num

/-- Uvod: pri v = 300 km/h je povprečna hitrost približno 5,94 km/h (na dve decimalki).
trditev: MAT-SS-3/racionalne-funkcije#uvod-v300
besedilo: »Pri $v = 300\,\mathrm{km/h}$ dobiš približno $5{,}94\,\mathrm{km/h}$.« -/
theorem uvod_v300 : |(6 : ℝ) * 300 / (300 + 3) - 594 / 100| < 5 / 1000 := by rw [abs_lt]; constructor <;> norm_num

/-- Uvod: povprečna hitrost 6v/(v + 3) pri v > 0 nikoli ne doseže 6 (je manjša od 6) in se 6 bliža, ko v raste.
trditev: MAT-SS-3/racionalne-funkcije#uvod-nikoli-6
besedilo: »Vrednost se številu $6$ vedno bolj približuje, a ga nikoli ne doseže.« -/
theorem uvod_nikoli_6 : (∀ v : ℝ, 0 < v → 6 * v / (v + 3) < 6) ∧
    Tendsto (fun v : ℝ => 6 * v / (v + 3)) atTop (𝓝 6) := ⟨fun v hv => by rw [div_lt_iff₀ (by linarith)]; linarith,
  (ulomek1 6 0 1 3 one_ne_zero (fun x => by congr 1 <;> ring) (by norm_num)).1⟩

/-- Predpostavka v `uvod_nikoli_6` se da izpolniti (v = 9). -/
example := uvod_nikoli_6.1 9 (by norm_num)

/-! ## Razlaga: prvi primer f(x) = 6x/(x + 3) -/

/-- Razlaga: prvi primer f(x) = 6x/(x + 3). -/
noncomputable def f₀ (x : ℝ) : ℝ := 6 * x / (x + 3)

/-- Razlaga, »Kje ni definirana«: x + 3 ≠ 0 natanko tedaj, ko x ≠ −3.
trditev: MAT-SS-3/racionalne-funkcije#f0-definicija
besedilo: »Z ničlo ne smemo deliti, zato mora biti $x + 3 \ne 0$, torej $x \ne -3$.« -/
theorem f₀_definicija (x : ℝ) : x + 3 ≠ 0 ↔ x ≠ -3 := by constructor <;> intro h e <;> apply h <;> linarith

/-- Razlaga, »Ničla«: za x ≠ −3 je f(x) = 0 natanko pri x = 0.
trditev: MAT-SS-3/racionalne-funkcije#f0-nicla
besedilo: »Ulomek je enak $0$, ko je števec $0$, imenovalec pa ne. To je pri $x = 0$.« -/
theorem f₀_nicla (x : ℝ) (hx : x ≠ -3) : f₀ x = 0 ↔ x = 0 := by
  have : x + 3 ≠ 0 := (f₀_definicija x).2 hx
  rw [f₀, nicle_iz_stevca _ _ this]; constructor <;> intro h <;> linarith

/-- Predpostavka `f₀_nicla` se da izpolniti (x = 0). -/
example : f₀ 0 = 0 ↔ (0 : ℝ) = 0 := f₀_nicla 0 (by norm_num)

/-- Razlaga, tabela blizu −3: x + 3 in f(x) pri x = −3,1; −3,01; −2,99; −2,9.
trditev: MAT-SS-3/racionalne-funkcije#f0-tabela
besedilo: »| $-3{,}1$ | $-0{,}1$ | $186$ | | $-3{,}01$ | $-0{,}01$ | $1806$ | | $-2{,}99$ | $0{,}01$ | $-1794$ | | $-2{,}9$ | $0{,}1$ | $-174$ |« -/
theorem f₀_tabela : ((-31 / 10 : ℝ) + 3 = -1 / 10 ∧ f₀ (-31 / 10) = 186) ∧ ((-301 / 100 : ℝ) + 3 = -1 / 100 ∧
    f₀ (-301 / 100) = 1806) ∧ ((-299 / 100 : ℝ) + 3 = 1 / 100 ∧ f₀ (-299 / 100) = -1794) ∧ ((-29 / 10 : ℝ) + 3 = 1 / 10 ∧
    f₀ (-29 / 10) = -174) := by unfold f₀; norm_num

/-- Razlaga, »Blizu −3«: števec 6x gre proti −18; levo od −3 gre f v +∞, desno v −∞ (pol stopnje 1).
trditev: MAT-SS-3/racionalne-funkcije#f0-pol
besedilo: »Števec ostaja blizu $-18$, imenovalec pa postaja vedno manjši. Količnik je zato po absolutni vrednosti ogromen. Levo od $-3$ sta števec in imenovalec negativna, zato gre graf v $+\infty$. Desno je imenovalec pozitiven in graf gre v $-\infty$.« -/
theorem f₀_pol : Tendsto (fun x : ℝ => 6 * x) (𝓝 (-3)) (𝓝 (-18)) ∧ Tendsto f₀ (𝓝[<] (-3)) atTop ∧ Tendsto f₀ (𝓝[>] (-3)) atBot := by
  have h : Tendsto (fun x : ℝ => 6 * x) (𝓝 (-3)) (𝓝 (6 * -3)) := (continuous_const_mul 6).tendsto (-3)
  rw [show (6 : ℝ) * -3 = -18 by norm_num] at h
  exact ⟨h, pol1' (g := fun x => 6 * x) (by fun_prop) (by norm_num) fun x _ => by rw [f₀, sub_neg_eq_add]⟩

/-- Razlaga, »Daleč levo in desno«: f(1000) ≈ 5,982 in f(−1000) ≈ 6,018 (na tri decimalke).
trditev: MAT-SS-3/racionalne-funkcije#f0-dalec
besedilo: »$f(1000) \approx 5{,}982$ in $f(-1000) \approx 6{,}018$.« -/
theorem f₀_daleč : |f₀ 1000 - 5982 / 1000| < 5 / 10000 ∧ |f₀ (-1000) - 6018 / 1000| < 5 / 10000 := by
  unfold f₀; constructor <;> rw [abs_lt] <;> constructor <;> norm_num

/-- Razlaga: deljenje števca in imenovalca z x da f(x) = 6/(1 + 3/x) (x ≠ 0, x ≠ −3).
trditev: MAT-SS-3/racionalne-funkcije#f0-deljeno
besedilo: »Razlog vidiš, če števec in imenovalec delimo z $x$: $f(x) = \dfrac{6}{1 + \frac{3}{x}}$.« -/
theorem f₀_deljeno (x : ℝ) (hx : x ≠ 0) (hx3 : x ≠ -3) : f₀ x = 6 / (1 + 3 / x) := by
  have : x + 3 ≠ 0 := (f₀_definicija x).2 hx3
  unfold f₀; field_simp

/-- Predpostavke `f₀_deljeno` se dajo izpolniti (x = 1). -/
example : f₀ 1 = 6 / (1 + 3 / 1) := f₀_deljeno 1 one_ne_zero (by norm_num)

/-- Razlaga: y = 6 je vodoravna asimptota (f → 6 v +∞ in v −∞); desno od −3 je graf pod njo, levo nad njo (»desno se ji bliža od
spodaj, levo od zgoraj«).
trditev: MAT-SS-3/racionalne-funkcije#f0-asimptota
besedilo: »Premica $y = 6$ je **vodoravna asimptota**. Desno se ji graf bliža od spodaj, levo od zgoraj.« -/
theorem f₀_asimptota : Tendsto f₀ atTop (𝓝 6) ∧ Tendsto f₀ atBot (𝓝 6) ∧ (∀ x, -3 < x → f₀ x < 6) ∧ (∀ x, x < -3 → 6 < f₀ x) := by
  have h := ulomek1 6 0 1 3 one_ne_zero (f := f₀) (fun x => by unfold f₀; congr 1 <;> ring) (div_one 6)
  refine ⟨h.1, h.2, fun x hx => ?_, fun x hx => ?_⟩ <;> unfold f₀
  · rw [div_lt_iff₀ (by linarith)]; linarith
  · rw [lt_div_iff_of_neg (by linarith)]; linarith

/-- Predpostavki v `f₀_asimptota` se dasta izpolniti (x = 0 in x = −4). -/
example := And.intro (f₀_asimptota.2.2.1 0 (by norm_num)) (f₀_asimptota.2.2.2 (-4) (by norm_num))

/-- Razlaga, »Slika«: desna veja (x > −3) pride iz −∞, gre skozi izhodišče, leži pod y = 6 in se ji bliža; leva (x < −3) leži nad y = 6
in gre ob −3 v +∞.
trditev: MAT-SS-3/racionalne-funkcije#f0-slika
besedilo: »Desna pride iz $-\infty$ tik ob premici $x = -3$, gre skozi izhodišče in se od spodaj bliža premici $y = 6$. Leva veja leži nad $y = 6$ in se ob $x = -3$ dviga v $+\infty$.« -/
theorem f₀_slika : Tendsto f₀ (𝓝[>] (-3)) atBot ∧ f₀ 0 = 0 ∧ (∀ x, -3 < x → f₀ x < 6) ∧ Tendsto f₀ atTop (𝓝 6) ∧
    (∀ x, x < -3 → 6 < f₀ x) ∧ Tendsto f₀ (𝓝[<] (-3)) atTop :=
  ⟨f₀_pol.2.2, by simp [f₀], f₀_asimptota.2.2.1, f₀_asimptota.1, f₀_asimptota.2.2.2, f₀_pol.2.1⟩

/-- Predpostavki v `f₀_slika` se dasta izpolniti (x = 0 in x = −4). -/
example := And.intro (f₀_slika.2.2.1 0 (by norm_num)) (f₀_slika.2.2.2.2.1 (-4) (by norm_num))

/-! ## Razlaga: premisli, racionalne enačbe -/

/-- Razlaga, premisli: g(x) = 1/(x − 2)² ima pol sode stopnje 2; obe veji gresta v +∞.
trditev: MAT-SS-3/racionalne-funkcije#premisli-pol-sod
besedilo: »Na obeh straneh gre v $+\infty$. Imenovalec je kvadrat, torej pozitiven in zelo majhen, števec $1$ pa pozitiven.« -/
theorem premisli_pol_sod : Tendsto (fun x : ℝ => 1 / (x - 2) ^ 2) (𝓝[<] 2) atTop ∧
    Tendsto (fun x : ℝ => 1 / (x - 2) ^ 2) (𝓝[>] 2) atTop :=
  pol_soda_stopnja (g := fun _ => 1) continuousAt_const one_pos even_two (by norm_num)

/-- Razlaga, premisli: h(x) = (2x² − 2x)/(x² + 1) ima asimptoto y = 2 (enaki stopnji, 2/1), graf pa jo seka pri x = −1: h(−1) = (2 +
2)/(1 + 1) = 2.
trditev: MAT-SS-3/racionalne-funkcije#premisli-seka
besedilo: »Lahko. Asimptota je $y = 2$ (enaki stopnji, $\frac{2}{1}$), in $h(-1) = \frac{2 + 2}{1 + 1} = 2$.« -/
theorem premisli_seka : Tendsto (fun x : ℝ => (2 * x ^ 2 - 2 * x) / (x ^ 2 + 1)) atTop (𝓝 2) ∧
    Tendsto (fun x : ℝ => (2 * x ^ 2 - 2 * x) / (x ^ 2 + 1)) atBot (𝓝 2) ∧ (2 * (-1 : ℝ) ^ 2 - 2 * (-1)) / ((-1) ^ 2 + 1) = 2 := by
  have h := ulomek2 2 (-2) 0 1 0 1 one_ne_zero (f := fun x : ℝ => (2 * x ^ 2 - 2 * x) / (x ^ 2 + 1))
    (fun x => by congr 1 <;> ring) (div_one 2)
  exact ⟨h.1, h.2, by norm_num⟩

/-- Razlaga, racionalne enačbe: za v > 0 je povprečna hitrost cele poti (6 km v času 3/3 + 3/v) enaka 5 natanko tedaj, ko 6v/(v + 3) =
5.
trditev: MAT-SS-3/racionalne-funkcije#enacba-nastavek
besedilo: »Rešiti moramo $\dfrac{6v}{v + 3} = 5$.« -/
theorem enacba_nastavek (v : ℝ) (hv : 0 < v) : 6 / (3 / 3 + 3 / v) = 5 ↔ 6 * v / (v + 3) = 5 := by
  rw [(uvod_povprecna v hv).1, (uvod_povprecna v hv).2]

/-- Predpostavka `enacba_nastavek` se da izpolniti (v = 15). -/
example := (enacba_nastavek 15 (by norm_num)).2 (by norm_num)

/-- Racionalne enačbe, korak 1: v + 3 ≠ 0 natanko tedaj, ko v ≠ −3.
trditev: MAT-SS-3/racionalne-funkcije#enacba-korak1
besedilo: »Z ničlo ne smemo deliti, zato $v + 3 \ne 0$, torej $v \ne -3$.« -/
theorem enacba_korak1 (v : ℝ) : v + 3 ≠ 0 ↔ v ≠ -3 := f₀_definicija v

/-- Racionalne enačbe, korak 2: pri pogoju v + 3 ≠ 0 je 6v/(v + 3) = 5 enakovredno 6v = 5(v + 3), desna stran je 5v + 15.
trditev: MAT-SS-3/racionalne-funkcije#enacba-korak2
besedilo: »Obe strani pomnožimo s skupnim imenovalcem $v + 3$: $6v = 5(v + 3) = 5v + 15$.« -/
theorem enacba_korak2 (v : ℝ) (hv : v + 3 ≠ 0) :
    (6 * v / (v + 3) = 5 ↔ 6 * v = 5 * (v + 3)) ∧ 5 * (v + 3) = 5 * v + 15 := ⟨div_eq_iff hv, by ring⟩

/-- Predpostavka `enacba_korak2` se da izpolniti (v = 0). -/
example := enacba_korak2 0 (by norm_num)

/-- Racionalne enačbe, korak 3: enačba brez ulomkov 6v = 5v + 15 ima natanko rešitev v = 15.
trditev: MAT-SS-3/racionalne-funkcije#enacba-korak3
besedilo: »*Rešimo* enačbo brez ulomkov: $v = 15$.« -/
theorem enacba_korak3 (v : ℝ) : 6 * v = 5 * v + 15 ↔ v = 15 := by constructor <;> intro h <;> linarith

/-- Razlaga, racionalne enačbe: 6v/(v + 3) = 5 s pogojem v ≠ −3 ima natanko rešitev v = 15 (koraki 6v = 5(v + 3) = 5v + 15, v = 15).
trditev: MAT-SS-3/racionalne-funkcije#enacba-sestop
besedilo: »Sestopiti moraš s hitrostjo $15\,\mathrm{km/h}$.« -/
theorem enacba_sestop (v : ℝ) : (v ≠ -3 ∧ 6 * v / (v + 3) = 5) ↔ v = 15 := by
  refine ⟨fun ⟨hv, h⟩ => ?_, by rintro rfl; norm_num⟩
  rw [div_eq_iff ((f₀_definicija v).2 hv)] at h; linarith

/-- Razlaga, preizkus: 15 ≠ −3 in 6·15/18 = 5.
trditev: MAT-SS-3/racionalne-funkcije#enacba-sestop-preizkus
besedilo: »Število $15$ ustreza pogoju $v \ne -3$. Res: $\frac{6 \cdot 15}{18} = 5$.« -/
theorem enacba_sestop_preizkus : (15 : ℝ) ≠ -3 ∧ 6 * (15 : ℝ) / 18 = 5 := by norm_num

/-- Razlaga, »Zakaj je preizkus nujen«: pri imenovalcu b ≠ 0 je a/b = c/b natanko tedaj, ko a = c (pomnožena enačba ima vse rešitve
prvotne).
trditev: MAT-SS-3/racionalne-funkcije#mnozenje-ohrani
besedilo: »Pomnožena enačba ima vse rešitve prvotne, lahko pa še kakšno več.« -/
theorem mnozenje_ohrani (a b c : ℝ) (hb : b ≠ 0) : a / b = c / b ↔ a = c := div_left_inj₀ hb

/-- Predpostavka `mnozenje_ohrani` se da izpolniti (b = 1). -/
example : (1 : ℝ) / 1 = 1 / 1 ↔ (1 : ℝ) = 1 := mnozenje_ohrani 1 1 1 one_ne_zero

/-- Razlaga, »Zakaj je preizkus nujen«: po množenju obeh strani z M(x) ostanejo vse rešitve prvotne enačbe A(x) = B(x), lahko pa se
pojavi nova: enačba x = 1 po množenju z x dobi rešitev 0.
trditev: MAT-SS-3/racionalne-funkcije#pomnozena-vec
besedilo: »Pomnožena enačba ima vse rešitve prvotne, lahko pa še kakšno več.« -/
theorem pomnozena_vec : (∀ (A B M : ℝ → ℝ) (x : ℝ), A x = B x → A x * M x = B x * M x) ∧
    ∃ (A B M : ℝ → ℝ) (x : ℝ), A x * M x = B x * M x ∧ A x ≠ B x :=
  ⟨fun _ _ _ _ h => by rw [h], id, fun _ => 1, id, 0, by simp, by simp⟩

/-- Predpostavka v `pomnozena_vec` se da izpolniti (x = 1). -/
example := pomnozena_vec.1 id (fun _ => 1) id 1 rfl

/-- Razlaga, navidezna rešitev: x/(x − 2) = 2/(x − 2) s pogojem x ≠ 2 nima rešitve (pomnožena enačba x = 2 ima rešitev, ki jo pogoj
prepoveduje).
trditev: MAT-SS-3/racionalne-funkcije#enacba-navidezna
besedilo: »Primer: $\dfrac{x}{x - 2} = \dfrac{2}{x - 2}$, pogoj $x \ne 2$. Po množenju z $x - 2$ dobimo $x = 2$, kar pogoj prepoveduje. Enačba nima rešitve.« -/
theorem enacba_navidezna (x : ℝ) : (x ≠ 2 ∧ x / (x - 2) = 2 / (x - 2)) ↔ False :=
  iff_false_intro fun ⟨hx, h⟩ => hx ((mnozenje_ohrani x _ 2 (sub_ne_zero.2 hx)).1 h)

/-- Razlaga: za x ≠ 2 je enačba po množenju z x − 2 enakovredna x = 2, število 2 pa je ničla imenovalca x − 2.
trditev: MAT-SS-3/racionalne-funkcije#navidezna-kandidat
besedilo: »Po množenju z $x - 2$ dobimo $x = 2$, kar pogoj prepoveduje.« -/
theorem navidezna_kandidat (x : ℝ) (hx : x ≠ 2) : (x / (x - 2) * (x - 2) = 2 / (x - 2) * (x - 2) ↔ x = 2) ∧ (2 : ℝ) - 2 = 0 := by
  have h : x - 2 ≠ 0 := sub_ne_zero.2 hx
  rw [div_mul_cancel₀ _ h, div_mul_cancel₀ _ h]; exact ⟨Iff.rfl, sub_self 2⟩

/-- Predpostavka `navidezna_kandidat` se da izpolniti (x = 3). -/
example := navidezna_kandidat 3 (by norm_num)

/-- Razlaga: razlika x/(x − 2) − 2/(x − 2) = (x − 2)/(x − 2) je za x ≠ 2 enaka 1 (premica y = 1 z luknjo pri x = 2, ki osi x ne seka).
trditev: MAT-SS-3/racionalne-funkcije#navidezna-razlika
besedilo: »Na grafu vidiš isto: razlika leve in desne strani je $\frac{x - 2}{x - 2}$, torej premica $y = 1$ z luknjo pri $x = 2$, ki osi $x$ nikjer ne seka.« -/
theorem navidezna_razlika (x : ℝ) (hx : x ≠ 2) : x / (x - 2) - 2 / (x - 2) = (x - 2) / (x - 2) ∧ (x - 2) / (x - 2) = 1 := by
  have h2 : x - 2 ≠ 0 := sub_ne_zero.2 hx
  exact ⟨by ring, div_self h2⟩

/-- Predpostavka `navidezna_razlika` se da izpolniti (x = 3). -/
example := navidezna_razlika 3 (by norm_num)

/-- Razlaga, uganka: 6v/(v + 3) = 6 s pogojem v ≠ −3 nima rešitve (6v = 6v + 18, torej 0 = 18).
trditev: MAT-SS-3/racionalne-funkcije#enacba-uganka
besedilo: »Iz $\dfrac{6v}{v + 3} = 6$ po množenju dobimo $6v = 6v + 18$, torej $0 = 18$. To ne velja za noben $v$« -/
theorem enacba_uganka (v : ℝ) : (v ≠ -3 ∧ 6 * v / (v + 3) = 6) ↔ False := by
  refine iff_false_intro fun ⟨hv, h⟩ => ?_
  rw [div_eq_iff ((f₀_definicija v).2 hv)] at h; linarith

/-! ## Primer 1: f(x) = (2x − 4)/(x + 1) -/

/-- Primer 1: f(x) = (2x − 4)/(x + 1). -/
noncomputable def f₁ (x : ℝ) : ℝ := (2 * x - 4) / (x + 1)

/-- Primer 1, korak 1–2: x + 1 ≠ 0 ↔ x ≠ −1; števec je 2(x − 2).
trditev: MAT-SS-3/racionalne-funkcije#f1-korak12
besedilo: »Imenovalec: $x + 1 \ne 0$, torej $x \ne -1$; $D_f = \mathbb{R} \setminus \{-1\}$.« -/
theorem f₁_korak12 (x : ℝ) : (x + 1 ≠ 0 ↔ x ≠ -1) ∧ 2 * x - 4 = 2 * (x - 2) := by
  refine ⟨by constructor <;> intro h e <;> apply h <;> linarith, by ring⟩

/-- Primer 1, korak 3: za x ≠ −1 je f(x) = 0 natanko pri x = 2.
trditev: MAT-SS-3/racionalne-funkcije#f1-nicla
besedilo: »Ničla: $2x - 4 = 0$, $x = 2$.« -/
theorem f₁_nicla (x : ℝ) (hx : x ≠ -1) : f₁ x = 0 ↔ x = 2 := by
  have : x + 1 ≠ 0 := ((f₁_korak12 x).1).2 hx
  rw [f₁, nicle_iz_stevca _ _ this]; constructor <;> intro h <;> linarith

/-- Predpostavka `f₁_nicla` se da izpolniti (x = 2). -/
example : f₁ 2 = 0 ↔ (2 : ℝ) = 2 := f₁_nicla 2 (by norm_num)

/-- Primer 1, koraka 3 in 6: pol x = −1 stopnje 1: levo +∞, desno −∞ (števec tam −6 < 0).
trditev: MAT-SS-3/racionalne-funkcije#f1-pol
besedilo: »torej levo $+\infty$, desno $-\infty$.« -/
theorem f₁_pol : Tendsto f₁ (𝓝[<] (-1)) atTop ∧ Tendsto f₁ (𝓝[>] (-1)) atBot :=
  pol1' (g := fun x => 2 * x - 4) (by fun_prop) (by norm_num) fun x _ => by rw [f₁, sub_neg_eq_add]

/-- Primer 1, korak 4: vodoravna asimptota y = 2 (vodilna koeficienta 2 in 1).
trditev: MAT-SS-3/racionalne-funkcije#f1-asimptota
besedilo: »Stopnji števca in imenovalca sta obe $1$, vodilna koeficienta $2$ in $1$: vodoravna asimptota $y = 2$.« -/
theorem f₁_asimptota : Tendsto f₁ atTop (𝓝 2) ∧ Tendsto f₁ atBot (𝓝 2) :=
  ulomek1 2 (-4) 1 1 one_ne_zero (fun x => by unfold f₁; congr 1; ring) (div_one 2)

/-- Primer 1, korak 5: f(0) = −4/1 = −4.
trditev: MAT-SS-3/racionalne-funkcije#f1-0
besedilo: »$f(0) = \dfrac{-4}{1} = -4$« -/
theorem f₁_0 : f₁ 0 = -4 := by unfold f₁; norm_num

/-- Primer 1, korak 6: predznaki (x < −1: +, −1 < x < 2: −, x > 2: +) in f(−1,1) = 62, f(−0,9) = −58.
trditev: MAT-SS-3/racionalne-funkcije#f1-predznaki
besedilo: »Predznaki: za $x < -1$ pozitiven, med $-1$ in $2$ negativen, za $x > 2$ pozitiven. Ob polu: $f(-1{,}1) = 62$, $f(-0{,}9) = -58$, torej levo $+\infty$, desno $-\infty$.« -/
theorem f₁_predznaki : (∀ x, x < -1 → 0 < f₁ x) ∧ (∀ x, -1 < x → x < 2 → f₁ x < 0) ∧ (∀ x, 2 < x → 0 < f₁ x) ∧ f₁ (-11 / 10) = 62 ∧
    f₁ (-9 / 10) = -58 ∧ Tendsto f₁ (𝓝[<] (-1)) atTop ∧ Tendsto f₁ (𝓝[>] (-1)) atBot := by
  refine ⟨fun x hx => div_pos_of_neg_of_neg (by linarith) (by linarith),
    fun x h1 h2 => div_neg_of_neg_of_pos (by linarith) (by linarith),
    fun x hx => div_pos (by linarith) (by linarith), by unfold f₁; norm_num, by unfold f₁; norm_num, f₁_pol⟩

/-- Predpostavke v `f₁_predznaki` se dajo izpolniti (x = −2, 0, 3). -/
example := And.intro (f₁_predznaki.1 (-2) (by norm_num))
  (And.intro (f₁_predznaki.2.1 0 (by norm_num) (by norm_num)) (f₁_predznaki.2.2.1 3 (by norm_num)))

/-- Primer 1, korak 7: leva veja leži nad y = 2, desna pod njo; desna gre skozi (0, −4) in (2, 0).
trditev: MAT-SS-3/racionalne-funkcije#f1-veji
besedilo: »Odgovor: leva veja leži nad $y = 2$ in se ob $x = -1$ dviga v $+\infty$. Desna veja pride iz $-\infty$, gre skozi $(0, -4)$ in $(2, 0)$ ter se od spodaj bliža premici $y = 2$.« -/
theorem f₁_veji : (∀ x, x < -1 → 2 < f₁ x) ∧ (∀ x, -1 < x → f₁ x < 2) ∧ f₁ 0 = -4 ∧ f₁ 2 = 0 ∧ Tendsto f₁ (𝓝[<] (-1)) atTop ∧
    Tendsto f₁ (𝓝[>] (-1)) atBot ∧ Tendsto f₁ atTop (𝓝 2) := by
  refine ⟨fun x hx => ?_, fun x hx => ?_, f₁_0, by unfold f₁; norm_num, f₁_pol.1, f₁_pol.2, f₁_asimptota.1⟩
  · unfold f₁; rw [lt_div_iff_of_neg (by linarith)]; linarith
  · unfold f₁; rw [div_lt_iff₀ (by linarith)]; linarith

/-- Predpostavki v `f₁_veji` se dasta izpolniti (x = −2 in x = 0). -/
example := And.intro (f₁_veji.1 (-2) (by norm_num)) (f₁_veji.2.1 0 (by norm_num))

/-! ## Primer 2: f(x) = (x² − 4)/(x² − x − 2) -/

/-- Primer 2: f(x) = (x² − 4)/(x² − x − 2). -/
noncomputable def f₂ (x : ℝ) : ℝ := (x ^ 2 - 4) / (x ^ 2 - x - 2)

/-- Primer 2, korak 1: razcep x² − 4 = (x − 2)(x + 2), x² − x − 2 = (x − 2)(x + 1).
trditev: MAT-SS-3/racionalne-funkcije#f2-razcep
besedilo: »Razcep: $x^2 - 4 = (x - 2)(x + 2)$ in $x^2 - x - 2 = (x - 2)(x + 1)$.« -/
theorem f₂_razcep (x : ℝ) : x ^ 2 - 4 = (x - 2) * (x + 2) ∧ x ^ 2 - x - 2 = (x - 2) * (x + 1) := ⟨by ring, by ring⟩

/-- Primer 2, korak 2: imenovalec je ≠ 0 natanko pri x ≠ 2 in x ≠ −1.
trditev: MAT-SS-3/racionalne-funkcije#f2-definicija
besedilo: »Definicijsko območje: $x \ne 2$ in $x \ne -1$, ker sta to ničli imenovalca.« -/
theorem f₂_definicija (x : ℝ) : x ^ 2 - x - 2 ≠ 0 ↔ x ≠ 2 ∧ x ≠ -1 := by
  rw [(f₂_razcep x).2, mul_ne_zero_iff, sub_ne_zero]
  constructor <;> rintro ⟨h1, h2⟩ <;> refine ⟨h1, fun e => h2 ?_⟩ <;> linarith

/-- Primer 2, korak 3: f(x) = (x + 2)/(x + 1) za x ≠ 2 (in x ≠ −1).
trditev: MAT-SS-3/racionalne-funkcije#f2-okrajsano
besedilo: »$f(x) = \dfrac{x + 2}{x + 1}$ za $x \ne 2$.« -/
theorem f₂_okrajsano (x : ℝ) (h2 : x ≠ 2) (h1 : x ≠ -1) : f₂ x = (x + 2) / (x + 1) := by
  have a : x - 2 ≠ 0 := sub_ne_zero.2 h2
  have b : x + 1 ≠ 0 := fun e => h1 (by linarith)
  unfold f₂; rw [(f₂_razcep x).1, (f₂_razcep x).2, mul_div_mul_left _ _ a]

/-- Predpostavke `f₂_okrajsano` se dajo izpolniti (x = 0). -/
example : f₂ 0 = (0 + 2) / (0 + 1) := f₂_okrajsano 0 (by norm_num) (by norm_num)

/-- Primer 2, korak 3: pri x = 2 je luknja z višino (2 + 2)/(2 + 1) = 4/3 (limita f v 2).
trditev: MAT-SS-3/racionalne-funkcije#f2-luknja
besedilo: »zato je pri $x = 2$ luknja, ne pol. Njena višina je $\frac{2 + 2}{2 + 1} = \frac{4}{3}$.« -/
theorem f₂_luknja : Tendsto f₂ (𝓝[≠] 2) (𝓝 (4 / 3)) ∧ ((2 : ℝ) + 2) / (2 + 1) = 4 / 3 := by
  refine ⟨?_, by norm_num⟩
  have h : ContinuousAt (fun x : ℝ => (x + 2) / (x + 1)) 2 := by fun_prop (disch := norm_num)
  have e : ∀ x : ℝ, x ≠ 2 → f₂ x = (x + 2) / (x + 1) := fun x hx => by
    unfold f₂; rw [(f₂_razcep x).1, (f₂_razcep x).2, mul_div_mul_left _ _ (sub_ne_zero.2 hx)]
  have l := luknja e h
  rwa [show ((2 : ℝ) + 2) / (2 + 1) = 4 / 3 by norm_num] at l

/-- Primer 2, korak 4: ničla x = −2 (pogoji x ≠ 2, x ≠ −1).
trditev: MAT-SS-3/racionalne-funkcije#f2-nicla
besedilo: »Po krajšanju: ničla $x = -2$ (števec)« -/
theorem f₂_nicla (x : ℝ) (h2 : x ≠ 2) (h1 : x ≠ -1) : f₂ x = 0 ↔ x = -2 := by
  have b : x + 1 ≠ 0 := fun e => h1 (by linarith)
  rw [f₂_okrajsano x h2 h1, nicle_iz_stevca _ _ b]; constructor <;> intro h <;> linarith

/-- Predpostavke `f₂_nicla` se dajo izpolniti (x = −2). -/
example : f₂ (-2) = 0 ↔ (-2 : ℝ) = -2 := f₂_nicla (-2) (by norm_num) (by norm_num)

/-- Primer 2, korak 4: pol x = −1 stopnje 1 (števec po krajšanju tam 1 > 0: levo −∞, desno +∞).
trditev: MAT-SS-3/racionalne-funkcije#f2-pol
besedilo: »pol $x = -1$ (imenovalec), stopnje $1$.« -/
theorem f₂_pol : Tendsto f₂ (𝓝[<] (-1)) atBot ∧ Tendsto f₂ (𝓝[>] (-1)) atTop :=
  pol1 (g := fun x => (x ^ 2 - 4) / (x - 2)) (by fun_prop (disch := norm_num)) (by norm_num) fun x _ => by
    rw [f₂, (f₂_razcep x).2, div_div, sub_neg_eq_add]

/-- Primer 2, korak 5: vodoravna asimptota y = 1 (prvotni stopnji 2, vodilna koeficienta 1 in 1) in f(0) = 2 (po krajšanju 2/1).
trditev: MAT-SS-3/racionalne-funkcije#f2-asimptota
besedilo: »Prvotni stopnji sta obe $2$, vodilna koeficienta $1$ in $1$: vodoravna asimptota $y = 1$. Še $f(0) = \frac{2}{1} = 2$.« -/
theorem f₂_asimptota : Tendsto f₂ atTop (𝓝 1) ∧ Tendsto f₂ atBot (𝓝 1) ∧ f₂ 0 = 2 := by
  have h := ulomek2 1 0 (-4) 1 (-1) (-2) one_ne_zero (f := f₂) (fun x => by unfold f₂; congr 1 <;> ring) (div_one 1)
  exact ⟨h.1, h.2, by unfold f₂; norm_num⟩

/-- Primer 2, odgovor: ob −1 je pol (levo −∞, desno +∞), pri 2 (ničli imenovalca) luknja na višini 4/3, edina ničla je −2, vodoravna
asimptota y = 1.
trditev: MAT-SS-3/racionalne-funkcije#f2-odgovor
besedilo: »pol in navpična asimptota pri $x = -1$, luknja v točki $\left(2, \frac{4}{3}\right)$, ničla $-2$, vodoravna asimptota $y = 1$.« -/
theorem f₂_odgovor : (Tendsto f₂ (𝓝[<] (-1)) atBot ∧ Tendsto f₂ (𝓝[>] (-1)) atTop) ∧ ((2 : ℝ) ^ 2 - 2 - 2 = 0 ∧
    Tendsto f₂ (𝓝[≠] 2) (𝓝 (4 / 3))) ∧ (∀ x, (x ^ 2 - x - 2 ≠ 0 ∧ f₂ x = 0) ↔ x = -2) ∧ Tendsto f₂ atTop (𝓝 1) ∧
    Tendsto f₂ atBot (𝓝 1) := by
  refine ⟨f₂_pol, ⟨by norm_num, f₂_luknja.1⟩, fun x => ⟨fun ⟨h, e⟩ => ?_, ?_⟩, f₂_asimptota.1, f₂_asimptota.2.1⟩
  · obtain ⟨h2, h1⟩ := (f₂_definicija x).1 h
    exact (f₂_nicla x h2 h1).1 e
  · rintro rfl; unfold f₂; norm_num

/-! ## Primer 3: čoln proti toku in nazaj -/

/-- Primer 3: skupni čas t(v) = 12/(v − 3) + 12/(v + 3). -/
noncomputable def t₃ (v : ℝ) : ℝ := 12 / (v - 3) + 12 / (v + 3)

/-- Primer 3, obrazec: pot s proti toku (hitrost v − u) in nazaj s tokom (hitrost v + u) traja skupaj s/(v − u) + s/(v + u); časa sta
določena s pot = hitrost · čas, čoln je hitrejši od reke (v > u ≥ 0).
trditev: MAT-SS-3/racionalne-funkcije#t3-obrazec
besedilo: »$t(v) = \dfrac{s}{v - u} + \dfrac{s}{v + u}$« -/
theorem t₃_obrazec (s u v t₁ t₂ : ℝ) (hu : 0 ≤ u) (hv : u < v) (h1 : (v - u) * t₁ = s) (h2 : (v + u) * t₂ = s) :
    t₁ + t₂ = s / (v - u) + s / (v + u) := by
  have a : v - u ≠ 0 := by linarith
  have b : v + u ≠ 0 := by linarith
  rw [← h1, mul_div_cancel_left₀ _ a, h1, ← h2, mul_div_cancel_left₀ _ b]

/-- Predpostavke `t₃_obrazec` se dajo izpolniti (12 km, u = 3, v = 9: 2 h in 1 h). -/
example := t₃_obrazec 12 3 9 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 2: skupni imenovalec t(v) = (12(v + 3) + 12(v − 3))/((v − 3)(v + 3)) = 24v/(v² − 9) (v ≠ ±3).
trditev: MAT-SS-3/racionalne-funkcije#t3-skupni
besedilo: »Skupni imenovalec: $t(v) = \dfrac{12(v + 3) + 12(v - 3)}{(v - 3)(v + 3)} = \dfrac{24v}{v^2 - 9}$.« -/
theorem t₃_skupni (v : ℝ) (h1 : v ≠ 3) (h2 : v ≠ -3) : t₃ v = 24 * v / (v ^ 2 - 9) := by
  have a : v - 3 ≠ 0 := sub_ne_zero.2 h1
  have b : v + 3 ≠ 0 := fun e => h2 (by linarith)
  calc t₃ v = (12 * (v + 3) + 12 * (v - 3)) / ((v - 3) * (v + 3)) := by
        unfold t₃; field_simp
    _ = 24 * v / (v ^ 2 - 9) := by congr 1 <;> ring

/-- Predpostavke `t₃_skupni` se dajo izpolniti (v = 5). -/
example : t₃ 5 = 24 * 5 / (5 ^ 2 - 9) := t₃_skupni 5 (by norm_num) (by norm_num)

/-- Primer 3, korak 3: pri v tik nad 3 čas raste čez vse meje (pol v = 3); v = −3 je drugi pol.
trditev: MAT-SS-3/racionalne-funkcije#t3-pol
besedilo: »Pola sta $v = 3$ in $v = -3$; smisel ima le $v > 3$. Pri $v$ tik nad $3$ se čoln proti toku komaj premika, zato čas raste čez vse meje.« -/
theorem t₃_pol : Tendsto t₃ (𝓝[>] 3) atTop ∧ (3 : ℝ) ^ 2 - 9 = 0 ∧ (-3 : ℝ) ^ 2 - 9 = 0 := by
  refine ⟨(pol1 (g := fun v => 12 + (v - 3) * (12 / (v + 3))) (by fun_prop (disch := norm_num)) (by norm_num) fun v hv => ?_).2,
    by norm_num, by norm_num⟩
  rw [add_div, mul_div_cancel_left₀ _ (sub_ne_zero.2 hv), t₃]

/-- Primer 3, korak 3: tudi v = −3 je pol (lihe stopnje): levo od −3 gre t(v) v −∞, desno v +∞.
trditev: MAT-SS-3/racionalne-funkcije#t3-pol-minus3
besedilo: »Pola sta $v = 3$ in $v = -3$; smisel ima le $v > 3$.« -/
theorem t₃_pol_minus3 : Tendsto t₃ (𝓝[<] (-3)) atBot ∧ Tendsto t₃ (𝓝[>] (-3)) atTop := by
  refine pol1 (g := fun v => (v - -3) * (12 / (v - 3)) + 12) (by fun_prop (disch := norm_num)) (by norm_num) fun v hv => ?_
  rw [add_div, mul_div_cancel_left₀ _ (sub_ne_zero.2 hv), t₃, sub_neg_eq_add]

/-- Primer 3, korak 4: asimptota t = 0 (števec nižje stopnje; dokazano za v → +∞, saj je v Primeru v > 3) in t(5) = 120/16 = 7,5 h.
trditev: MAT-SS-3/racionalne-funkcije#t3-asimptota
besedilo: »Števec ima nižjo stopnjo kot imenovalec, asimptota je $t = 0$: zelo hiter čoln porabi zelo malo časa. Za primer $t(5) = \dfrac{120}{16} = 7{,}5\,\mathrm{h}$.« -/
theorem t₃_asimptota : Tendsto t₃ atTop (𝓝 0) ∧ t₃ 5 = 120 / 16 ∧ (120 : ℝ) / 16 = 15 / 2 := by
  refine ⟨(ulomek2 0 24 0 1 0 (-9) one_ne_zero (f := fun v => 24 * v / (v ^ 2 - 9)) (fun v => by congr 1 <;> ring)
    (zero_div 1)).1.congr' ?_, by unfold t₃; norm_num, by norm_num⟩
  filter_upwards [eventually_gt_atTop 3] with v hv
  exact (t₃_skupni v (by linarith) (by linarith)).symm

/-- Primer 3, korak 5: pri v² − 9 ≠ 0 je 24v/(v² − 9) = 3 enakovredno 24v = 3v² − 27 in to v² − 8v − 9 = 0.
trditev: MAT-SS-3/racionalne-funkcije#t3-korak5
besedilo: »Pogoj $\dfrac{24v}{v^2 - 9} = 3$ pomnožimo z $v^2 - 9$: $24v = 3v^2 - 27$, po deljenju s $3$ dobimo $v^2 - 8v - 9 = 0$.« -/
theorem t₃_korak5 (v : ℝ) (hv : v ^ 2 - 9 ≠ 0) : (24 * v / (v ^ 2 - 9) = 3 ↔ 24 * v = 3 * v ^ 2 - 27) ∧ (24 * v = 3 * v ^ 2 - 27 ↔
    v ^ 2 - 8 * v - 9 = 0) := by
  rw [div_eq_iff hv]
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Predpostavka `t₃_korak5` se da izpolniti (v = 9). -/
example := (t₃_korak5 9 (by norm_num)).1.1 (by norm_num)

/-- Primer 3, korak 5 in premisli: 24v/(v² − 9) = 3 s pogojema v ≠ ±3 ↔ v = 9 ali v = −1 (24v = 3v² − 27, v² − 8v − 9 = 0, (v − 9)(v +
1) = 0).
trditev: MAT-SS-3/racionalne-funkcije#t3-enacba
besedilo: »$v^2 - 8v - 9 = (v - 9)(v + 1) = 0$, torej $v = 9$ ali $v = -1$.« -/
theorem t₃_enacba (v : ℝ) : (v ≠ 3 ∧ v ≠ -3 ∧ 24 * v / (v ^ 2 - 9) = 3) ↔ (v = 9 ∨ v = -1) := by
  refine ⟨fun ⟨h1, h2, h⟩ => ?_, by rintro (rfl | rfl) <;> norm_num⟩
  have hq : v ^ 2 - 9 ≠ 0 := by
    rw [show v ^ 2 - 9 = (v - 3) * (v + 3) by ring]
    exact mul_ne_zero (sub_ne_zero.2 h1) fun e => h2 (by linarith)
  rw [div_eq_iff hq] at h
  have k7 : (v - 9) * (v + 1) = 0 := by linarith
  rcases mul_eq_zero.1 k7 with e | e
  exacts [.inl (by linarith), .inr (by linarith)]

/-- Primer 3, premisli: hitrost mora biti večja od 3 km/h, zato je v = 9; preizkus t(9) = 216/72 = 3.
trditev: MAT-SS-3/racionalne-funkcije#t3-odgovor
besedilo: »Hitrost mora biti večja od $3\,\mathrm{km/h}$, zato je $v = 9\,\mathrm{km/h}$. Preizkus: $t(9) = \dfrac{216}{72} = 3\,\mathrm{h}$.« -/
theorem t₃_odgovor (v : ℝ) : (3 < v ∧ t₃ v = 3) ↔ v = 9 := by
  refine ⟨fun ⟨hv, h⟩ => ?_, by rintro rfl; unfold t₃; norm_num⟩
  rw [t₃_skupni v (by linarith) (by linarith)] at h
  rcases (t₃_enacba v).1 ⟨by linarith, by linarith, h⟩ with e | e <;> linarith

/-! ## Primer 4: enačba z navidezno rešitvijo -/

/-- Primer 4: x/(x − 1) − 2/(x + 1) = 4/(x² − 1) s pogojema x ≠ 1, x ≠ −1 ima natanko rešitev x = 2 (x = −1 je navidezna; koraki so
spodaj).
trditev: MAT-SS-3/racionalne-funkcije#primer4
besedilo: »Odgovor: enačba ima eno rešitev, $x = 2$.« -/
theorem primer4 (x : ℝ) : (x ≠ 1 ∧ x ≠ -1 ∧ x / (x - 1) - 2 / (x + 1) = 4 / (x ^ 2 - 1)) ↔ x = 2 := by
  refine ⟨fun ⟨h1, h2, h⟩ => ?_, by rintro rfl; norm_num⟩
  have a : x - 1 ≠ 0 := sub_ne_zero.2 h1
  have b : x + 1 ≠ 0 := fun e => h2 (by linarith)
  rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring] at h
  have k5 : (x - 2) * (x + 1) = 0 := by field_simp at h; linarith
  exact sub_eq_zero.1 ((mul_eq_zero.1 k5).resolve_right b)

/-- Primer 4, korak 1 in 5: x² − 1 = (x − 1)(x + 1), x² − x − 2 = (x − 2)(x + 1) ima rešitvi −1 in 2 (RACUN: resi x^2-x-2=0).
trditev: MAT-SS-3/racionalne-funkcije#primer4-kvadratna
besedilo: »Razcep: $(x - 2)(x + 1) = 0$, kandidata sta $x = 2$ in $x = -1$.« -/
theorem primer4_kvadratna (x : ℝ) : x ^ 2 - 1 = (x - 1) * (x + 1) ∧ (x ^ 2 - x - 2 = 0 ↔ x = -1 ∨ x = 2) := by
  refine ⟨by ring, ?_⟩
  rw [show x ^ 2 - x - 2 = (x + 1) * (x - 2) by ring, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Primer 4, korak 1: razcep in najmanjši skupni imenovalec: (x − 1)(x + 1) je večkratnik vseh treh imenovalcev in deli vsak njihov
skupni večkratnik.
trditev: MAT-SS-3/racionalne-funkcije#primer4-korak1
besedilo: »Razcep: $x^2 - 1 = (x - 1)(x + 1)$. Najmanjši skupni imenovalec je $(x - 1)(x + 1)$.« -/
theorem primer4_korak1 : (X ^ 2 - 1 : ℝ[X]) = (X - 1) * (X + 1) ∧ ((X - 1 : ℝ[X]) ∣ (X - 1) * (X + 1) ∧
    (X + 1 : ℝ[X]) ∣ (X - 1) * (X + 1) ∧ (X ^ 2 - 1 : ℝ[X]) ∣ (X - 1) * (X + 1)) ∧
    ∀ N : ℝ[X], (X - 1) ∣ N → (X + 1) ∣ N → (X ^ 2 - 1) ∣ N → (X - 1) * (X + 1) ∣ N := by
  have e : (X ^ 2 - 1 : ℝ[X]) = (X - 1) * (X + 1) := by ring
  exact ⟨e, ⟨dvd_mul_right _ _, dvd_mul_left _ _, e ▸ dvd_rfl⟩, fun N _ _ h => e ▸ h⟩

/-- Predpostavke v `primer4_korak1` se dajo izpolniti (N = 0). -/
example := primer4_korak1.2.2 0 (dvd_zero _) (dvd_zero _) (dvd_zero _)

/-- Primer 4, korak 2: vsi trije imenovalci so različni od 0 natanko pri x ≠ 1 in x ≠ −1.
trditev: MAT-SS-3/racionalne-funkcije#primer4-korak2
besedilo: »Pogoji: $x \ne 1$ in $x \ne -1$.« -/
theorem primer4_korak2 (x : ℝ) : (x - 1 ≠ 0 ∧ x + 1 ≠ 0 ∧ x ^ 2 - 1 ≠ 0) ↔ x ≠ 1 ∧ x ≠ -1 := by
  rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring, mul_ne_zero_iff, sub_ne_zero, ne_eq (x + 1), add_eq_zero_iff_eq_neg]
  tauto

/-- Primer 4, korak 3: pri pogojih je enačba po množenju z (x − 1)(x + 1) enakovredna x(x + 1) − 2(x − 1) = 4.
trditev: MAT-SS-3/racionalne-funkcije#primer4-korak3
besedilo: »Pomnožimo z $(x - 1)(x + 1)$: $x(x + 1) - 2(x - 1) = 4$.« -/
theorem primer4_korak3 (x : ℝ) (h1 : x ≠ 1) (h2 : x ≠ -1) : x / (x - 1) - 2 / (x + 1) = 4 / (x ^ 2 - 1) ↔
    x * (x + 1) - 2 * (x - 1) = 4 := by
  obtain ⟨a, b, c⟩ := (primer4_korak2 x).2 ⟨h1, h2⟩
  rw [div_sub_div _ _ a b, show x ^ 2 - 1 = (x - 1) * (x + 1) by ring, div_left_inj₀ (mul_ne_zero a b)]
  constructor <;> intro h <;> linarith

/-- Predpostavki `primer4_korak3` se dasta izpolniti (x = 2). -/
example := (primer4_korak3 2 (by norm_num) (by norm_num)).2 (by norm_num)

/-- Primer 4, korak 4: x(x + 1) − 2(x − 1) = x² + x − 2x + 2, enačba je enakovredna x² − x − 2 = 0.
trditev: MAT-SS-3/racionalne-funkcije#primer4-korak4
besedilo: »Odpravimo oklepaje: $x^2 + x - 2x + 2 = 4$, torej $x^2 - x - 2 = 0$.« -/
theorem primer4_korak4 (x : ℝ) : x * (x + 1) - 2 * (x - 1) = x ^ 2 + x - 2 * x + 2 ∧ (x ^ 2 + x - 2 * x + 2 = 4 ↔ x ^ 2 - x - 2 = 0) :=
  ⟨by ring, by constructor <;> intro h <;> linarith⟩

/-- Primer 4, korak 6: pri x = −1 sta imenovalca x + 1 in x² − 1 enaka 0; pri x = 2 je leva stran 2/1 − 2/3 = 4/3 in desna 4/3.
trditev: MAT-SS-3/racionalne-funkcije#primer4-korak6
besedilo: »Preizkus s pogoji: $x = -1$ je ničla imenovalca, zato je navidezna rešitev. Za $x = 2$: leva stran je $\frac{2}{1} - \frac{2}{3} = \frac{4}{3}$, desna $\frac{4}{3}$.« -/
theorem primer4_korak6 : ((-1 : ℝ) + 1 = 0 ∧ (-1 : ℝ) ^ 2 - 1 = 0) ∧
    (2 : ℝ) / (2 - 1) - 2 / (2 + 1) = 2 / 1 - 2 / 3 ∧ (2 : ℝ) / 1 - 2 / 3 = 4 / 3 ∧ (4 : ℝ) / (2 ^ 2 - 1) = 4 / 3 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake: (x − 5)/(x + 2) ima ničlo 5 (za x ≠ −2) in pol −2 (levo +∞, desno −∞).
trditev: MAT-SS-3/racionalne-funkcije#napaka-pol-nicla
besedilo: »Ničle dá števec, pole imenovalec: ničla je $5$, pol $-2$.« -/
theorem napaka_pol_nicla : (∀ x : ℝ, x ≠ -2 → ((x - 5) / (x + 2) = 0 ↔ x = 5)) ∧ Tendsto (fun x : ℝ => (x - 5) / (x + 2)) (𝓝[<] (-2))
    atTop ∧ Tendsto (fun x : ℝ => (x - 5) / (x + 2)) (𝓝[>] (-2)) atBot := by
  refine ⟨fun x hx => ?_, pol1' (g := fun x => x - 5) (by fun_prop) (by norm_num) fun x _ => by rw [sub_neg_eq_add]⟩
  rw [nicle_iz_stevca _ _ fun e => hx (by linarith), sub_eq_zero]

/-- Predpostavka v `napaka_pol_nicla` se da izpolniti (x = 5). -/
example := napaka_pol_nicla.1 5 (by norm_num)

/-- Pogoste napake, »Ne okrajšaš«: 2 je ničla imenovalca iz primera 2, a faktor (x − 2) se okrajša, f ima tam končno limito in |f| ne
gre čez vse meje: 2 ni pol, ampak luknja.
trditev: MAT-SS-3/racionalne-funkcije#napaka-ne-okrajsas
besedilo: »Ni vsaka ničla imenovalca pol. V primeru 2 je pri $x = 2$ le luknja, ker se faktor $(x - 2)$ okrajša.« -/
theorem napaka_ne_okrajsas : (2 : ℝ) ^ 2 - 2 - 2 = 0 ∧ (∀ x : ℝ, x ≠ 2 → f₂ x = (x + 2) / (x + 1)) ∧
    Tendsto f₂ (𝓝[≠] 2) (𝓝 (4 / 3)) ∧ ¬ Tendsto (fun x => |f₂ x|) (𝓝[≠] 2) atTop := by
  refine ⟨by norm_num, fun x hx => ?_, f₂_luknja.1, fun h => not_tendsto_nhds_of_tendsto_atTop h _ f₂_luknja.1.abs⟩
  unfold f₂; rw [(f₂_razcep x).1, (f₂_razcep x).2, mul_div_mul_left _ _ (sub_ne_zero.2 hx)]

/-- Predpostavka v `napaka_ne_okrajsas` se da izpolniti (x = 0). -/
example := napaka_ne_okrajsas.2.1 0 (by norm_num)

/-- Pogoste napake: asimptota (3x + 1)/(x − 2) je y = 3 (vodilna koeficienta), ne −1/2 in ne 0.
trditev: MAT-SS-3/racionalne-funkcije#napaka-asimptota
besedilo: »Pri $\dfrac{3x + 1}{x - 2}$ asimptota ni $y = -\frac{1}{2}$ (prosta člena) in ne $y = 0$, ampak $y = 3$.« -/
theorem napaka_asimptota : Tendsto (fun x : ℝ => (3 * x + 1) / (x - 2)) atTop (𝓝 3) ∧
    Tendsto (fun x : ℝ => (3 * x + 1) / (x - 2)) atBot (𝓝 3) := ulomek1 3 1 1 (-2) one_ne_zero (fun x => by congr 1; ring) (div_one 3)

/-- Pogoste napake: h(x) = (2x² − 2x)/(x² + 1) ima vodoravno asimptoto y = 2 in jo v x = −1 seka, saj je h(−1) = 2; h − 2 tam zamenja
predznak (levo od −1 je h > 2, desno h < 2).
trditev: MAT-SS-3/racionalne-funkcije#napaka-seka
besedilo: »Vodoravno lahko seka, kot $h(-1) = 2$ v razlagi.« -/
theorem napaka_seka (h : ℝ → ℝ) (hh : ∀ x, h x = (2 * x ^ 2 - 2 * x) / (x ^ 2 + 1)) : Tendsto h atTop (𝓝 2) ∧ Tendsto h atBot (𝓝 2) ∧
    h (-1) = 2 ∧ (∀ x, x < -1 → 2 < h x) ∧ ∀ x, -1 < x → h x < 2 := by
  obtain rfl : h = fun x => (2 * x ^ 2 - 2 * x) / (x ^ 2 + 1) := funext hh
  refine ⟨premisli_seka.1, premisli_seka.2.1, premisli_seka.2.2, fun x hx => ?_, fun x hx => ?_⟩
  · show 2 < (2 * x ^ 2 - 2 * x) / (x ^ 2 + 1); rw [lt_div_iff₀ (by positivity)]; linarith
  · show (2 * x ^ 2 - 2 * x) / (x ^ 2 + 1) < 2; rw [div_lt_iff₀ (by positivity)]; linarith

/-- Predpostavke `napaka_seka` se dajo izpolniti (x = −2 in x = 0). -/
example := And.intro ((napaka_seka _ fun _ => rfl).2.2.2.1 (-2) (by norm_num)) ((napaka_seka _ fun _ => rfl).2.2.2.2 0 (by norm_num))

/-- Pogoste napake: v = −1 reši enačbo t(v) = 3, ne izpolni pa pogoja naloge v > 3 (hitrost je negativna).
trditev: MAT-SS-3/racionalne-funkcije#napaka-smisel
besedilo: »Pri čolnu je $v = -1$ rešitev enačbe, ne pa naloge.« -/
theorem napaka_smisel : t₃ (-1) = 3 ∧ ¬ (3 : ℝ) < -1 := by unfold t₃; norm_num

/-- Pogoste napake: kvadratna enačba iz primera 4 ima tudi rešitev −1, ki je ničla imenovalcev x + 1 in x² − 1, zato ne reši prvotne.
trditev: MAT-SS-3/racionalne-funkcije#napaka-brez-pogojev
besedilo: »V primeru 4 kvadratna enačba da tudi $x = -1$, ki pa je ničla imenovalca.« -/
theorem napaka_brez_pogojev : (-1 : ℝ) ^ 2 - -1 - 2 = 0 ∧ (-1 : ℝ) + 1 = 0 ∧ (-1 : ℝ) ^ 2 - 1 = 0 := by norm_num

/-! ## Za maturo -/

/-- Naloga 1, korak 1: števec v x = 1 je 1 − 3 + 4 = 2 ≠ 0, imenovalec 0.
trditev: MAT-SS-3/racionalne-funkcije#matura1-korak1
besedilo: »Imenovalec je enak $0$ pri $x = 1$. Števec tam ni $0$, saj je $1 - 3 + 4 = 2$« -/
theorem matura1_korak1 : (1 : ℝ) ^ 2 - 3 * 1 + 4 = 1 - 3 + 4 ∧ (1 : ℝ) - 3 + 4 = 2 ∧ (1 : ℝ) - 1 = 0 := by norm_num

/-- Naloga 1, korak 1: x = 1 je pol (navpična asimptota x = 1): levo −∞, desno +∞.
trditev: MAT-SS-3/racionalne-funkcije#matura1-pol
besedilo: »Števec tam ni $0$, saj je $1 - 3 + 4 = 2$, zato je $x = 1$ pol in premica $x = 1$ navpična asimptota.« -/
theorem matura1_pol : Tendsto (fun x : ℝ => (x ^ 2 - 3 * x + 4) / (x - 1)) (𝓝[<] 1) atBot ∧
    Tendsto (fun x : ℝ => (x ^ 2 - 3 * x + 4) / (x - 1)) (𝓝[>] 1) atTop :=
  pol1 (g := fun x => x ^ 2 - 3 * x + 4) (by fun_prop) (by norm_num) fun _ _ => rfl

/-- Naloga 1, korak 2 (RACUN enako): x² − 3x + 4 = (x − 1)(x − 2) + 2, zato f(x) = x − 2 + 2/(x − 1) za x ≠ 1.
trditev: MAT-SS-3/racionalne-funkcije#matura1-deljenje
besedilo: »Števec delimo z imenovalcem: količnik je $x - 2$, ostanek $2$, saj je $x^2 - 3x + 4 = (x - 1)(x - 2) + 2$. Torej je $f(x) = x - 2 + \dfrac{2}{x - 1}$.« -/
theorem matura1_deljenje (x : ℝ) (hx : x ≠ 1) : x ^ 2 - 3 * x + 4 = (x - 1) * (x - 2) + 2 ∧
    (x ^ 2 - 3 * x + 4) / (x - 1) = x - 2 + 2 / (x - 1) := by
  have h1 : x - 1 ≠ 0 := sub_ne_zero.2 hx
  have e : x ^ 2 - 3 * x + 4 = (x - 1) * (x - 2) + 2 := by ring
  exact ⟨e, deljenje _ _ _ _ e h1⟩

/-- Predpostavka `matura1_deljenje` se da izpolniti (x = 0). -/
example := matura1_deljenje 0 (by norm_num)

/-- Naloga 1, korak 3 (RACUN limita): razlika f(x) − (x − 2) = 2/(x − 1) gre proti 0 v ±∞: poševna asimptota y = x − 2.
trditev: MAT-SS-3/racionalne-funkcije#matura1-posevna
besedilo: »Ulomek $\dfrac{2}{x - 1}$ gre za velike $|x|$ proti $0$, zato se graf bliža premici $y = x - 2$. Asimptota je poševna, ker je stopnja števca za $1$ višja od stopnje imenovalca.« -/
theorem matura1_posevna : Tendsto (fun x : ℝ => (x ^ 2 - 3 * x + 4) / (x - 1) - (x - 2)) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => (x ^ 2 - 3 * x + 4) / (x - 1) - (x - 2)) atBot (𝓝 0) :=
  asimptota_inv (R := fun t => 2 * t / (1 - t)) 10 (by fun_prop (disch := norm_num)) (by norm_num) (by
    intro x hx
    have hx0 : x ≠ 0 := by rintro rfl; norm_num at hx
    have hx1 : x - 1 ≠ 0 := by rcases lt_abs.mp hx with h | h <;> intro e <;> linarith
    field_simp; ring)

/-- Naloga 1, odgovor: x = 1 je navpična asimptota (levo −∞, desno +∞), y = x − 2 poševna (razlika gre proti 0 v +∞ in −∞).
trditev: MAT-SS-3/racionalne-funkcije#matura1-odgovor
besedilo: »Odgovor: navpična asimptota je $x = 1$, poševna asimptota je $y = x - 2$.« -/
theorem matura1_odgovor (f : ℝ → ℝ) (hf : ∀ x, f x = (x ^ 2 - 3 * x + 4) / (x - 1)) : (Tendsto f (𝓝[<] 1) atBot ∧
    Tendsto f (𝓝[>] 1) atTop) ∧ Tendsto (fun x => f x - (x - 2)) atTop (𝓝 0) ∧ Tendsto (fun x => f x - (x - 2)) atBot (𝓝 0) := by
  obtain rfl : f = fun x => (x ^ 2 - 3 * x + 4) / (x - 1) := funext hf
  exact ⟨matura1_pol, matura1_posevna⟩

/-- Predpostavka `matura1_odgovor` se da izpolniti. -/
example := matura1_odgovor _ fun _ => rfl

/-- Naloga 2: f(x) = (x² − 4x + 3)/(x² − 2x). -/
noncomputable def g₂ (x : ℝ) : ℝ := (x ^ 2 - 4 * x + 3) / (x ^ 2 - 2 * x)

/-- Naloga 2 a) (RACUN enako, resi): razcepa (x − 1)(x − 3) in x(x − 2); f = (x − 1)(x − 3)/(x(x − 2)); ničli števca 1 in 3, ničli
imenovalca 0 in 2.
trditev: MAT-SS-3/racionalne-funkcije#matura2-razcep
besedilo: »a) Razcepimo: $x^2 - 4x + 3 = (x - 1)(x - 3)$ in $x^2 - 2x = x(x - 2)$.« -/
theorem matura2_razcep (x : ℝ) : x ^ 2 - 4 * x + 3 = (x - 1) * (x - 3) ∧ x ^ 2 - 2 * x = x * (x - 2) ∧
    g₂ x = (x - 1) * (x - 3) / (x * (x - 2)) ∧ (x ^ 2 - 4 * x + 3 = 0 ↔ x = 1 ∨ x = 3) ∧ (x ^ 2 - 2 * x = 0 ↔ x = 0 ∨ x = 2) := by
  have e1 : x ^ 2 - 4 * x + 3 = (x - 1) * (x - 3) := by ring
  have e2 : x ^ 2 - 2 * x = x * (x - 2) := by ring
  refine ⟨e1, e2, by rw [g₂, e1, e2], ?_, ?_⟩
  · rw [e1, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · rw [e2, mul_eq_zero, sub_eq_zero]

/-- Naloga 2 a): D_f = ℝ ∖ {0, 2}; v D_f sta ničli 1 in 3.
trditev: MAT-SS-3/racionalne-funkcije#matura2-nicle
besedilo: »Imenovalec je $0$ pri $x = 0$ in $x = 2$, zato je $D_f = \mathbb{R} \setminus \{0, 2\}$. Ničli sta $x = 1$ in $x = 3$« -/
theorem matura2_nicle (x : ℝ) : (x ^ 2 - 2 * x ≠ 0 ↔ x ≠ 0 ∧ x ≠ 2) ∧ (x ^ 2 - 2 * x ≠ 0 → (g₂ x = 0 ↔ x = 1 ∨ x = 3)) := by
  refine ⟨by rw [ne_eq, (matura2_razcep x).2.2.2.2]; tauto, fun h => ?_⟩
  rw [g₂, nicle_iz_stevca _ _ h, (matura2_razcep x).2.2.2.1]

/-- Predpostavka v `matura2_nicle` se da izpolniti (x = 1). -/
example := (matura2_nicle 1).2 (by norm_num)

/-- Naloga 2 b) in d): pola 0 in 2 sta lihe stopnje; ob 0: levo +∞, desno −∞; ob 2: levo +∞, desno −∞.
trditev: MAT-SS-3/racionalne-funkcije#matura2-pola
besedilo: »d) Oba pola sta lihe stopnje, zato graf ob vsakem zamenja predznak.« -/
theorem matura2_pola : Tendsto g₂ (𝓝[<] 0) atTop ∧ Tendsto g₂ (𝓝[>] 0) atBot ∧ Tendsto g₂ (𝓝[<] 2) atTop ∧
    Tendsto g₂ (𝓝[>] 2) atBot := by
  have h0 := pol1' (f := g₂) (g := fun x => (x ^ 2 - 4 * x + 3) / (x - 2)) (c := 0) (by fun_prop (disch := norm_num)) (by norm_num)
    fun x _ => by rw [g₂, div_div]; congr 1; ring
  have h2 := pol1' (f := g₂) (g := fun x => (x ^ 2 - 4 * x + 3) / x) (c := 2) (by fun_prop (disch := norm_num)) (by norm_num)
    fun x _ => by rw [g₂, div_div]; congr 1; ring
  exact ⟨h0.1, h0.2, h2.1, h2.2⟩

/-- Naloga 2 b): vodoravna asimptota y = 1/1 = 1 (RACUN limita).
trditev: MAT-SS-3/racionalne-funkcije#matura2-asimptota
besedilo: »Števec in imenovalec imata stopnjo $2$ in vodilna koeficienta $1$ in $1$, zato je vodoravna asimptota $y = \frac{1}{1} = 1$.« -/
theorem matura2_asimptota : Tendsto g₂ atTop (𝓝 1) ∧ Tendsto g₂ atBot (𝓝 1) :=
  ulomek2 1 (-4) 3 1 (-2) 0 one_ne_zero (fun x => by unfold g₂; congr 1 <;> ring) (div_one 1)

/-- Naloga 2 c), nastavek: v D_f je f(x) = 1 po množenju z x² − 2x enakovredno x² − 4x + 3 = x² − 2x.
trditev: MAT-SS-3/racionalne-funkcije#matura2-nastavek
besedilo: »c) Rešimo enačbo $\dfrac{x^2 - 4x + 3}{x^2 - 2x} = 1$. Za $x \in D_f$ jo pomnožimo z $x^2 - 2x$ in dobimo $x^2 - 4x + 3 = x^2 - 2x$.« -/
theorem matura2_nastavek (x : ℝ) (hx : x ^ 2 - 2 * x ≠ 0) :
    (x ^ 2 - 4 * x + 3) / (x ^ 2 - 2 * x) = 1 ↔ x ^ 2 - 4 * x + 3 = x ^ 2 - 2 * x := div_eq_one_iff_eq hx

/-- Predpostavka `matura2_nastavek` se da izpolniti (x = 3/2). -/
example := (matura2_nastavek (3 / 2) (by norm_num)).2 (by norm_num)

/-- Naloga 2 c) (RACUN resi): f(x) = 1 v D_f ↔ x = 3/2 (koraka x² − 4x + 3 = x² − 2x, −2x = −3).
trditev: MAT-SS-3/racionalne-funkcije#matura2-presecisce
besedilo: »c) Kvadratna člena se odštejeta: $-2x = -3$, torej $x = \frac{3}{2}$. To število je v $D_f$, zato je presečišče $\left(\frac{3}{2}, 1\right)$.« -/
theorem matura2_presecisce (x : ℝ) : (x ^ 2 - 2 * x ≠ 0 ∧ g₂ x = 1) ↔ x = 3 / 2 := by
  refine ⟨fun ⟨h, e⟩ => ?_, by rintro rfl; unfold g₂; norm_num⟩
  rw [g₂, div_eq_iff h] at e; linarith

/-- Naloga 2 d): predznaki na intervalih (pozitivna na (−∞, 0), (1, 2), (3, ∞), negativna na (0, 1), (2, 3)) in vrednosti v testnih
številih −1, 1/2, 3/2, 5/2, 4.
trditev: MAT-SS-3/racionalne-funkcije#matura2-predznaki
besedilo: »d) Predznaki na intervalih (testna števila $-1$, $\frac{1}{2}$, $\frac{3}{2}$, $\frac{5}{2}$, $4$): $f$ je pozitivna na $(-\infty, 0)$, $(1, 2)$ in $(3, \infty)$, negativna na $(0, 1)$ in $(2, 3)$.« -/
theorem matura2_predznaki : (∀ x, x < 0 → 0 < g₂ x) ∧ (∀ x, 0 < x → x < 1 → g₂ x < 0) ∧ (∀ x, 1 < x → x < 2 → 0 < g₂ x) ∧
    (∀ x, 2 < x → x < 3 → g₂ x < 0) ∧ (∀ x, 3 < x → 0 < g₂ x) ∧ g₂ (-1) = 8 / 3 ∧ g₂ (1 / 2) = -5 / 3 ∧ g₂ (3 / 2) = 1 ∧
    g₂ (5 / 2) = -3 / 5 ∧ g₂ 4 = 3 / 8 := by
  unfold g₂
  refine ⟨fun x h => ?_, fun x h1 h2 => ?_, fun x h1 h2 => ?_, fun x h1 h2 => ?_, fun x h => ?_, by norm_num⟩
  · exact div_pos (by nlinarith) (by nlinarith)
  · exact div_neg_of_pos_of_neg (by nlinarith) (by nlinarith)
  · exact div_pos_of_neg_of_neg (by nlinarith) (by nlinarith)
  · exact div_neg_of_neg_of_pos (by nlinarith) (by nlinarith)
  · exact div_pos (by nlinarith) (by nlinarith)

/-- Predpostavke v `matura2_predznaki` se dajo izpolniti (po eno testno število na interval). -/
example := And.intro (matura2_predznaki.1 (-1) (by norm_num))
  (And.intro (matura2_predznaki.2.1 (1 / 2) (by norm_num) (by norm_num))
  (And.intro (matura2_predznaki.2.2.1 (3 / 2) (by norm_num) (by norm_num))
  (And.intro (matura2_predznaki.2.2.2.1 (5 / 2) (by norm_num) (by norm_num)) (matura2_predznaki.2.2.2.2.1 4 (by norm_num)))))

/-- Naloga 2 d): leva veja (x < 0) leži nad y = 1, desna (x > 2) pod y = 1; srednja gre skozi (1, 0) in (3/2, 1), desna skozi (3, 0).
trditev: MAT-SS-3/racionalne-funkcije#matura2-veje
besedilo: »Leva veja leži nad premico $y = 1$, se ji daleč levo bliža od zgoraj in se ob $x = 0$ dviga v $+\infty$. Srednja veja pride iz $-\infty$ desno od $x = 0$, gre skozi $(1, 0)$ in $\left(\frac{3}{2}, 1\right)$ ter se ob $x = 2$ dviga v $+\infty$. Desna veja pride iz $-\infty$ desno od $x = 2$, gre skozi $(3, 0)$ in se od spodaj bliža premici $y = 1$.« -/
theorem matura2_veje : (∀ x, x < 0 → 1 < g₂ x) ∧ (∀ x, 2 < x → g₂ x < 1) ∧ g₂ 1 = 0 ∧ g₂ (3 / 2) = 1 ∧ g₂ 3 = 0 ∧
    Tendsto g₂ atBot (𝓝 1) ∧ Tendsto g₂ atTop (𝓝 1) ∧ Tendsto g₂ (𝓝[<] 0) atTop ∧ Tendsto g₂ (𝓝[>] 0) atBot ∧
    Tendsto g₂ (𝓝[<] 2) atTop ∧ Tendsto g₂ (𝓝[>] 2) atBot := by
  refine ⟨fun x h => ?_, fun x h => ?_, by unfold g₂; norm_num, by unfold g₂; norm_num,
    by unfold g₂; norm_num, matura2_asimptota.2, matura2_asimptota.1, matura2_pola⟩ <;> unfold g₂
  · rw [lt_div_iff₀ (by nlinarith)]; nlinarith
  · rw [div_lt_iff₀ (by nlinarith)]; nlinarith

/-- Predpostavki v `matura2_veje` se dasta izpolniti (x = −1 in x = 3). -/
example := And.intro (matura2_veje.1 (-1) (by norm_num)) (matura2_veje.2.1 3 (by norm_num))

/-- Naloga 2, odgovor: imenovalec je 0 natanko pri 0 in 2; ničli 1 in 3; ob 0 in 2 gre |f| čez vse meje (pola, navpični asimptoti);
vodoravna asimptota y = 1; graf jo seka natanko v (3/2, 1).
trditev: MAT-SS-3/racionalne-funkcije#matura2-odgovor
besedilo: »Odgovor: $D_f = \mathbb{R} \setminus \{0, 2\}$, ničli $1$ in $3$, pola $0$ in $2$; asimptote $x = 0$, $x = 2$ in $y = 1$; graf seka vodoravno asimptoto v točki $\left(\frac{3}{2}, 1\right)$.« -/
theorem matura2_odgovor : (∀ x : ℝ, x ^ 2 - 2 * x ≠ 0 ↔ x ∉ ({0, 2} : Set ℝ)) ∧ (∀ x : ℝ, (x ^ 2 - 2 * x ≠ 0 ∧ g₂ x = 0) ↔
    x = 1 ∨ x = 3) ∧ (Tendsto (fun x => |g₂ x|) (𝓝[≠] 0) atTop ∧ Tendsto (fun x => |g₂ x|) (𝓝[≠] 2) atTop) ∧
    (Tendsto g₂ atTop (𝓝 1) ∧ Tendsto g₂ atBot (𝓝 1)) ∧ ∀ x : ℝ, (x ^ 2 - 2 * x ≠ 0 ∧ g₂ x = 1) ↔ x = 3 / 2 := by
  refine ⟨fun x => ?_, fun x => ⟨fun ⟨h, e⟩ => ((matura2_nicle x).2 h).1 e, ?_⟩, ⟨?_, ?_⟩, matura2_asimptota, matura2_presecisce⟩
  · rw [(matura2_nicle x).1]; simp
  · rintro (rfl | rfl) <;> unfold g₂ <;> norm_num
  all_goals rw [← nhdsLT_sup_nhdsGT, tendsto_sup]
  · exact ⟨tendsto_abs_atTop_atTop.comp matura2_pola.1, tendsto_abs_atBot_atTop.comp matura2_pola.2.1⟩
  · exact ⟨tendsto_abs_atTop_atTop.comp matura2_pola.2.2.1, tendsto_abs_atBot_atTop.comp matura2_pola.2.2.2⟩

/-! ## Ustno vprašanje 3, Bolj natančno, analogija, Preveri se -/

/-- Ustno vprašanje 3 (RACUN enako): (x² − 1)/(x − 1) = x + 1 za x ≠ 1; pri x = 1 je luknja (1, 2).
trditev: MAT-SS-3/racionalne-funkcije#ustno3
besedilo: »Po krajšanju je $f(x) = x + 1$ za $x \ne 1$, faktor $(x - 1)$ v imenovalcu torej ne ostane. Graf je premica $y = x + 1$ brez točke $(1, 2)$, ki ji rečemo luknja.« -/
theorem ustno3 : (∀ x : ℝ, x ≠ 1 → (x ^ 2 - 1) / (x - 1) = x + 1) ∧ Tendsto (fun x : ℝ => (x ^ 2 - 1) / (x - 1)) (𝓝[≠] 1) (𝓝 2) := by
  have h : ∀ x : ℝ, x ≠ 1 → (x ^ 2 - 1) / (x - 1) = x + 1 := fun x hx => by
    rw [div_eq_iff (sub_ne_zero.2 hx)]; ring
  exact ⟨h, by simpa [one_add_one_eq_two] using luknja (k := fun x : ℝ => x + 1) h (by fun_prop)⟩

/-- Predpostavka v `ustno3` se da izpolniti (x = 0). -/
example := ustno3.1 0 (by norm_num)

/-- Bolj natančno: (x² + 1)/x = x + 1/x (x ≠ 0), razlika do premice y = x je 1/x in gre proti 0.
trditev: MAT-SS-3/racionalne-funkcije#natancno-posevna
besedilo: »Primer: $\frac{x^2 + 1}{x} = x + \frac{1}{x}$, razlika do premice $y = x$ je $\frac{1}{x}$.« -/
theorem natancno_posevna : (∀ x : ℝ, x ≠ 0 → (x ^ 2 + 1) / x = x + 1 / x) ∧ Tendsto (fun x : ℝ => (x ^ 2 + 1) / x - x) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => (x ^ 2 + 1) / x - x) atBot (𝓝 0) := by
  refine ⟨fun x hx => by field_simp, ?_⟩
  exact asimptota_inv (R := id) 0 continuousAt_id rfl fun x hx => by
    have hx0 : x ≠ 0 := abs_pos.1 hx
    simp only [id]; field_simp; ring

/-- Predpostavka v `natancno_posevna` se da izpolniti (x = 1). -/
example := natancno_posevna.1 1 one_ne_zero

/-- Analogija s tekočim trakom: 12/(v − 3) raste čez vse meje, ko gre v od zgoraj proti 3 (tudi Preveri se, vprašanje 1).
trditev: MAT-SS-3/racionalne-funkcije#trak
besedilo: »Tako se obnaša $\frac{12}{v - 3}$ pri $v$ tik nad $3$.« -/
theorem trak : Tendsto (fun v : ℝ => 12 / (v - 3)) (𝓝[>] 3) atTop :=
  (pol1 (g := fun _ => 12) continuousAt_const (by norm_num) fun _ _ => rfl).2

/-- Preveri se, vprašanje 1: v = 3 je ničla imenovalca, čas 12/(v − 3) pa pri nobenem v ≠ 3 ni 0 (števec 12 nima ničle).
trditev: MAT-SS-3/racionalne-funkcije#preveri1-nicla
besedilo: »To bi bila ničla funkcije. Ničle dá števec, $v = 3$ pa je ničla imenovalca.« -/
theorem preveri1_nicla : (3 : ℝ) - 3 = 0 ∧ ∀ v : ℝ, v ≠ 3 → 12 / (v - 3) ≠ 0 :=
  ⟨sub_self 3, fun _ hv => div_ne_zero (by norm_num) (sub_ne_zero.2 hv)⟩

/-- Predpostavka v `preveri1_nicla` se da izpolniti (v = 5). -/
example := preveri1_nicla.2 5 (by norm_num)

/-- Preveri se, vprašanje 1: vodoravna asimptota je t = 0; ob v = 3 gre t v −∞ (levo) in +∞ (desno): navpična asimptota.
trditev: MAT-SS-3/racionalne-funkcije#preveri1-asimptoti
besedilo: »Vodoravna asimptota je $t = 0$; pri polu $v = 3$ je navpična asimptota« -/
theorem preveri1_asimptoti (t : ℝ → ℝ) (ht : ∀ v, t v = 12 / (v - 3)) : (Tendsto t atTop (𝓝 0) ∧ Tendsto t atBot (𝓝 0)) ∧
    Tendsto t (𝓝[<] 3) atBot ∧ Tendsto t (𝓝[>] 3) atTop := by
  obtain rfl : t = fun v => 12 / (v - 3) := funext ht
  constructor
  · have h := asimptota_nizja_stopnja (C 12) (X - C 3) (by rw [degree_X_sub_C]; exact degree_C_le.trans_lt (by decide))
    simpa only [eval_C, eval_sub, eval_X] using h
  · exact pol1 (g := fun _ => 12) continuousAt_const (by norm_num) fun _ _ => rfl

/-- Predpostavka `preveri1_asimptoti` se da izpolniti. -/
example := preveri1_asimptoti _ fun _ => rfl

/-- Analogija s taksijem (in Preveri se, vprašanje 4): cena na km (4 + 0,8x)/x je pri 100 km 0,84 €, pri 1 km 4,80 €, nikoli ne pade
pod 0,80 € in se 0,80 € bliža (asimptota y = 0,8).
trditev: MAT-SS-3/racionalne-funkcije#taksi
besedilo: »Pri $100\,\mathrm{km}$ je že $0{,}84\,€$ na kilometer. Nikoli pa ne pade pod $0{,}80\,€$: vstopnina se razredči, ne izgine. Funkcija $\frac{4 + 0{,}8x}{x}$ ima asimptoto $y = 0{,}8$.« -/
theorem taksi : (4 + 8 / 10 * 100 : ℝ) / 100 = 84 / 100 ∧ (4 + 8 / 10 * 1 : ℝ) / 1 = 48 / 10 ∧
    (∀ x : ℝ, 0 < x → 8 / 10 < (4 + 8 / 10 * x) / x) ∧
    Tendsto (fun x : ℝ => (4 + 8 / 10 * x) / x) atTop (𝓝 (8 / 10)) :=
  ⟨by norm_num, by norm_num, fun x hx => by rw [lt_div_iff₀ hx]; linarith,
    (ulomek1 (8 / 10) 4 1 0 one_ne_zero (fun x => by congr 1 <;> ring) (div_one _)).1⟩

/-- Predpostavka v `taksi` se da izpolniti (x = 100). -/
example := taksi.2.2.1 100 (by norm_num)

/-- Preveri se, vprašanje 2: asimptote h → 0, g → 1/2, f → 3, in 0 < 1/2 < 3 (vrstni red h, g, f).
trditev: MAT-SS-3/racionalne-funkcije#preveri2
besedilo: »Asimptote: $h$ ima $y = 0$ (števec nižji), $g$ ima $y = \frac{1}{2}$, $f$ ima $y = 3$.« -/
theorem preveri2 : Tendsto (fun x : ℝ => 5 / (x + 4)) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => x ^ 2 / (2 * x ^ 2 + 1)) atTop (𝓝 (1 / 2)) ∧
    Tendsto (fun x : ℝ => (3 * x + 1) / (x - 2)) atTop (𝓝 3) ∧ (0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 3 :=
  ⟨(ulomek1 0 5 1 4 one_ne_zero (fun x => by congr 1 <;> ring) (zero_div 1)).1,
    (ulomek2 1 0 0 2 0 1 two_ne_zero (fun x => by congr 1 <;> ring) rfl).1, napaka_asimptota.1, by norm_num, by norm_num⟩

/-- Preveri se, vprašanje 2, napačna pot: h(x) = 5/(x + 4) ima števec stopnje 0 in imenovalec stopnje 1, zato asimptoto y = 0, ne y =
5.
trditev: MAT-SS-3/racionalne-funkcije#preveri2-h
besedilo: »Pri $h$ je števec nižje stopnje kot imenovalec, zato je asimptota $y = 0$, ne $y = 5$.« -/
theorem preveri2_h : (C 5 : ℝ[X]).degree < (X + C 4 : ℝ[X]).degree ∧ (Tendsto (fun x : ℝ => 5 / (x + 4)) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => 5 / (x + 4)) atBot (𝓝 0)) ∧ ¬ Tendsto (fun x : ℝ => 5 / (x + 4)) atTop (𝓝 5) ∧
    ¬ Tendsto (fun x : ℝ => 5 / (x + 4)) atBot (𝓝 5) := by
  refine ⟨by rw [degree_X_add_C]; exact degree_C_le.trans_lt (by decide), nizja_primer.2, fun h => ?_, fun h => ?_⟩
  · exact absurd (tendsto_nhds_unique h nizja_primer.2.1) (by norm_num)
  · exact absurd (tendsto_nhds_unique h nizja_primer.2.2) (by norm_num)

/-- Preveri se, vprašanje 3: pri a = 1 je (x − 1)/(x − 1) = 1 za x ≠ 1 (premica y = 1 z luknjo).
trditev: MAT-SS-3/racionalne-funkcije#preveri3
besedilo: »Pozabil si okrajšati: $\frac{x - 1}{x - 1} = 1$ za $x \ne 1$, pol izgine.« -/
theorem preveri3 (x : ℝ) (hx : x ≠ 1) : (x - 1) / (x - 1) = 1 := div_self (sub_ne_zero.2 hx)

/-- Predpostavka `preveri3` se da izpolniti (x = 0). -/
example : ((0 : ℝ) - 1) / (0 - 1) = 1 := preveri3 0 (by norm_num)

/-- Preveri se, vprašanje 3: v (x − 1)/(x − 1) je števec 0 le pri x = 1, tam je 0 tudi imenovalec; drugod je ulomek 1.
trditev: MAT-SS-3/racionalne-funkcije#preveri3-stevec
besedilo: »Števec je $0$ le pri $x = 1$, tam pa je $0$ tudi imenovalec. Drugod je ulomek enak $1$.« -/
theorem preveri3_stevec : (∀ x : ℝ, x - 1 = 0 ↔ x = 1) ∧ (1 : ℝ) - 1 = 0 ∧ ∀ x : ℝ, x ≠ 1 → (x - 1) / (x - 1) = 1 :=
  ⟨fun _ => sub_eq_zero, sub_self 1, preveri3⟩

/-- Predpostavka v `preveri3_stevec` se da izpolniti (x = 0). -/
example := preveri3_stevec.2.2 0 (by norm_num)

/-- Preveri se, vprašanje 3: (x − 1)/(x − 1) je 1 za x ≠ 1; pri 1 je imenovalec 0, limita pa 1: luknja (1, 1) namesto pola.
trditev: MAT-SS-3/racionalne-funkcije#preveri3-luknja
besedilo: »Števec in imenovalec imata isti faktor $(x - 1)$. Po krajšanju ostane $f(x) = 1$, ki pa pri $x = 1$ ni definirana: luknja namesto pola.« -/
theorem preveri3_luknja : (∀ x : ℝ, x ≠ 1 → (x - 1) / (x - 1) = 1) ∧ (1 : ℝ) - 1 = 0 ∧
    Tendsto (fun x : ℝ => (x - 1) / (x - 1)) (𝓝[≠] 1) (𝓝 1) ∧ ¬ Tendsto (fun x : ℝ => |(x - 1) / (x - 1)|) (𝓝[≠] 1) atTop := by
  have h : Tendsto (fun x : ℝ => (x - 1) / (x - 1)) (𝓝[≠] 1) (𝓝 1) := luknja (k := fun _ => 1) preveri3 continuousAt_const
  exact ⟨preveri3, sub_self 1, h, fun t => not_tendsto_nhds_of_tendsto_atTop t _ h.abs⟩

/-- Predpostavka v `preveri3_luknja` se da izpolniti (x = 0). -/
example := preveri3_luknja.1 0 (by norm_num)

/-- Preveri se, vprašanje 4: asimptota P/Q je y = 0 le, če je stopnja P nižja od stopnje Q; tu (4 + 0,8x)/x sta stopnji enaki (1), zato
y = 0 ni asimptota.
trditev: MAT-SS-3/racionalne-funkcije#preveri4-nic
besedilo: »Asimptota je $y = 0$ le, če je števec nižje stopnje. Tu sta stopnji enaki.« -/
theorem preveri4_nic : (∀ P Q : ℝ[X], Q ≠ 0 → Tendsto (fun x => P.eval x / Q.eval x) atTop (𝓝 0) → P.degree < Q.degree) ∧
    (C (8 / 10) * X + C 4 : ℝ[X]).degree = (X : ℝ[X]).degree ∧ ¬ Tendsto (fun x : ℝ => (4 + 8 / 10 * x) / x) atTop (𝓝 0) :=
  ⟨fun P Q hQ => (div_tendsto_atTop_zero_iff_degree_lt hQ).1, by rw [degree_linear (by norm_num), degree_X],
    fun h => absurd (tendsto_nhds_unique h taksi.2.2.2) (by norm_num)⟩

/-- Predpostavki v `preveri4_nic` se dasta izpolniti (0/x). -/
example := preveri4_nic.1 0 X X_ne_zero (by simp)

/-- Preveri se, vprašanje 4: števec 0,8x + 4 in imenovalec x sta stopnje 1 z vodilnima koeficientoma 0,8 in 1, zato je asimptota y =
0,8.
trditev: MAT-SS-3/racionalne-funkcije#preveri4-odgovor
besedilo: »Stopnji števca in imenovalca sta $1$, vodilna koeficienta $0{,}8$ in $1$, zato je asimptota $y = 0{,}8$.« -/
theorem preveri4_odgovor : ((C (8 / 10) * X + C 4 : ℝ[X]).degree = 1 ∧ (X : ℝ[X]).degree = 1) ∧
    ((C (8 / 10) * X + C 4 : ℝ[X]).leadingCoeff = 8 / 10 ∧ (X : ℝ[X]).leadingCoeff = 1) ∧
    Tendsto (fun x : ℝ => (4 + 8 / 10 * x) / x) atTop (𝓝 (8 / 10)) :=
  ⟨⟨degree_linear (by norm_num), degree_X⟩, ⟨leadingCoeff_linear (by norm_num), leadingCoeff_X⟩, taksi.2.2.2⟩

/-- Preveri se, vprašanje 5: 20/(v − 4) = 2 s pogojem v ≠ 4 ↔ v = 14 (v − 4 = 10).
trditev: MAT-SS-3/racionalne-funkcije#preveri5
besedilo: »$\dfrac{20}{v - 4} = 2$, torej $v - 4 = 10$ in $v = 14\,\mathrm{km/h}$.« -/
theorem preveri5 (v : ℝ) : (v ≠ 4 ∧ 20 / (v - 4) = 2) ↔ v = 14 := by
  refine ⟨fun ⟨hv, h⟩ => ?_, by rintro rfl; norm_num⟩
  rw [div_eq_iff (sub_ne_zero.2 hv)] at h; linarith

/-- Preveri se, vprašanje 5, napačna pot 44: 20·2 + 4 = 44 ni rešitev; iz 20/(v − 4) = 2 sledi v − 4 = 20/2, ne 20·2.
trditev: MAT-SS-3/racionalne-funkcije#preveri5-44
besedilo: »To je $20 \cdot 2 + 4$. Iz $\frac{20}{v - 4} = 2$ sledi $v - 4 = \frac{20}{2}$, ne $20 \cdot 2$.« -/
theorem preveri5_44 : (20 * 2 + 4 = (44 : ℝ) ∧ (20 : ℝ) / (44 - 4) ≠ 2) ∧ ∀ v : ℝ, v - 4 ≠ 0 → 20 / (v - 4) = 2 → v - 4 = 20 / 2 ∧
    v - 4 ≠ 20 * 2 := by
  refine ⟨by norm_num, fun v hv h => ?_⟩
  rw [div_eq_iff hv] at h
  exact ⟨by linarith, fun e => by linarith⟩

/-- Predpostavki v `preveri5_44` se dasta izpolniti (v = 14). -/
example := preveri5_44.2 14 (by norm_num) (by norm_num)

/-- Preveri se, vprašanje 6 (RACUN resi): x/(x − 3) − 1/x = 3/(x² − 3x) s pogojema x ≠ 0, x ≠ 3 ↔ x = 1 (x² − (x − 3) = 3, x² − x = 0,
x = 0 je navidezna).
trditev: MAT-SS-3/racionalne-funkcije#preveri6
besedilo: »Pogoja: $x \ne 0$, $x \ne 3$. Množimo z $x(x - 3)$: $x^2 - (x - 3) = 3$, torej $x^2 - x = 0$ in $x = 0$ ali $x = 1$. Število $0$ je ničla imenovalca, ostane $x = 1$.« -/
theorem preveri6 (x : ℝ) : (x ≠ 0 ∧ x ≠ 3 ∧ x / (x - 3) - 1 / x = 3 / (x ^ 2 - 3 * x)) ↔ x = 1 := by
  refine ⟨fun ⟨h0, h3, h⟩ => ?_, by rintro rfl; norm_num⟩
  have a : x - 3 ≠ 0 := sub_ne_zero.2 h3
  rw [show x ^ 2 - 3 * x = x * (x - 3) by ring] at h
  have k3 : x * (x - 1) = 0 := by field_simp at h; linarith
  exact sub_eq_zero.1 ((mul_eq_zero.1 k3).resolve_left h0)

/-- RACUN: resi x^2-x=0 ↔ x = 0 ali x = 1.
trditev: MAT-SS-3/racionalne-funkcije#racun-x2-x
besedilo: »torej $x^2 - x = 0$ in $x = 0$ ali $x = 1$.« -/
theorem racun_x2_x (x : ℝ) : x ^ 2 - x = 0 ↔ x = 0 ∨ x = 1 := by rw [show x ^ 2 - x = x * (x - 1) by ring, mul_eq_zero, sub_eq_zero]

/-- Preveri se, vprašanje 6, napačna pot 0: število 0 reši x² − x = 0, a je ničla imenovalcev x in x² − 3x.
trditev: MAT-SS-3/racionalne-funkcije#preveri6-0
besedilo: »Število $0$ reši pomnoženo enačbo $x^2 - x = 0$, a je ničla imenovalcev $x$ in $x^2 - 3x$: navidezna rešitev.« -/
theorem preveri6_0 : (∀ x : ℝ, x ^ 2 - x = 0 ↔ x = 0 ∨ x = 1) ∧ (0 : ℝ) ^ 2 - 3 * 0 = 0 ∧
    ∀ x : ℝ, x ≠ 0 → x ≠ 3 → (x / (x - 3) - 1 / x = 3 / (x ^ 2 - 3 * x) ↔ x ^ 2 - x = 0) := by
  refine ⟨racun_x2_x, by norm_num, fun x h0 h3 => ?_⟩
  have e := preveri6 x
  rw [racun_x2_x]; tauto

/-- Predpostavki v `preveri6_0` se dasta izpolniti (x = 1). -/
example := preveri6_0.2.2 1 one_ne_zero (by norm_num)

/-- Preveri se, vprašanje 6, napačna pot 3: pri x = 3 je x − 3 = 0; vsi imenovalci so ≠ 0 natanko pri x ≠ 0 in x ≠ 3.
trditev: MAT-SS-3/racionalne-funkcije#preveri6-3
besedilo: »Pri $x = 3$ je imenovalec $x - 3$ enak $0$. Pogoja sta $x \ne 0$ in $x \ne 3$.« -/
theorem preveri6_3 : (3 : ℝ) - 3 = 0 ∧ ∀ x : ℝ, (x - 3 ≠ 0 ∧ x ≠ 0 ∧ x ^ 2 - 3 * x ≠ 0) ↔ x ≠ 0 ∧ x ≠ 3 := by
  refine ⟨sub_self 3, fun x => ?_⟩
  rw [show x ^ 2 - 3 * x = x * (x - 3) by ring, mul_ne_zero_iff, sub_ne_zero]; tauto

end Evklid.Lekcije.MAT_SS_3.RacionalneFunkcije
