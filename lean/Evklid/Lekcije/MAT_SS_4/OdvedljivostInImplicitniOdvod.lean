/-
vir: content/lessons/MAT-SS-4/odvedljivost-in-implicitni-odvod.md
sha256: 18e44b7361830796b244982bb9e6562e7002fa92176316c90c0c5b54a280be6e
Model: ∛x je `koren3` (za x < 0 je −∛(−x)), edino realno število s kubom x. »Smerni koeficient z leve/z desne« je
odvod glede na (−∞, a] oziroma [a, ∞) (`HasDerivWithinAt`). »y je implicitno podana« pomeni: y je v x₀ odvedljiva
in enačba krivulje velja za (x, y(x)) za vse x blizu x₀. »Navpična tangenta« na krožnico ali K pomeni: navpična
premica ima s krivuljo le to skupno točko, vsaka nenavpična premica skozi njo pa krivuljo seka še drugje.
Funkcija c iz Primera 1 je zapisana na vsem ℝ (za t < 0 kot 4t), kar zveznosti in odvedljivosti v t = 2 ne
spremeni; graf iz Preveri se 1 je zapisan s predpisom iz opisa risbe. Enote (mg/L, h, mm, m) so izpuščene.
Ni v Leanu: zgodba o medicinski sestri, povečevalno steklo in simulacija kot poskus, risbe, analogije (vlak, vrv,
EKG); lom žarka na leči; besedila nalog, vprašanja in ponujeni odgovori; formula 2x + 2y y' = 0 v svoji vrstici
(dokazana je z izrekom `krog_implicitno`, a je zapis prekratek za citat); kviz 4 (1/x na (0, 5) ni definirana v
0: pojem definicijskega območja); razvrščanje korakov (kviz 6); točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.OdvedljivostInImplicitniOdvod

open Real Filter Topology Set

/-! ## Pomožne trditve -/

/-- Pomožna trditev (Razlaga 1, Povzetek): f je v a odvedljiva z odvodom f' natanko tedaj, ko imata
diferenčna količnika (f(a + h) − f(a))/h z leve in z desne limito f'.
pomozno -/
theorem odvedljiva_leva_desna (f : ℝ → ℝ) (a f' : ℝ) :
    HasDerivAt f f' a ↔
      Tendsto (fun h => (f (a + h) - f a) / h) (𝓝[<] 0) (𝓝 f') ∧
      Tendsto (fun h => (f (a + h) - f a) / h) (𝓝[>] 0) (𝓝 f') := by
  rw [hasDerivAt_iff_tendsto_slope_zero, ← Iio_union_Ioi, nhdsWithin_union, tendsto_sup]
  simp only [smul_eq_mul, div_eq_inv_mul]

/-- Pomožna trditev (smerna koeficienta z leve in z desne): če se f levo od a (do a) ujema z g, desno pa s k, sta
enostranska odvoda f v a enaka g'(a) in k'(a).
pomozno -/
theorem strani {f g k : ℝ → ℝ} {a g' k' δ : ℝ} (hδ : 0 < δ)
    (hl : ∀ t, a - δ < t → t ≤ a → f t = g t) (hr : ∀ t, a ≤ t → t < a + δ → f t = k t)
    (hg : HasDerivAt g g' a) (hk : HasDerivAt k k' a) :
    HasDerivWithinAt f g' (Iic a) a ∧ HasDerivWithinAt f k' (Ici a) a := by
  have hU : Ioo (a - δ) (a + δ) ∈ 𝓝 a := Ioo_mem_nhds (by linarith) (by linarith)
  constructor
  · refine hg.hasDerivWithinAt.congr_of_eventuallyEq ?_ (hl a (by linarith) le_rfl)
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hU] with t ht1 ht2 using hl t ht2.1 ht1
  · refine hk.hasDerivWithinAt.congr_of_eventuallyEq ?_ (hr a le_rfl (by linarith))
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hU] with t ht1 ht2 using hr t ht1 ht2.2

/-- Pomožna trditev: (x − a)² = 0 da x = a.
pomozno -/
theorem nic {x a : ℝ} (h : (x - a) ^ 2 = 0) : x = a := sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h)

/-- Pomožna trditev (vogal): če se f levo od a (do a) ujema z g, desno (od a) pa s k, in sta smerna
koeficienta g'(a) ≠ k'(a) različna, f v a ni odvedljiva.
pomozno -/
theorem ni_odvedljiva_vogal {f g k : ℝ → ℝ} {a g' k' δ : ℝ} (hδ : 0 < δ)
    (hl : ∀ t, a - δ < t → t ≤ a → f t = g t) (hr : ∀ t, a ≤ t → t < a + δ → f t = k t)
    (hg : HasDerivAt g g' a) (hk : HasDerivAt k k' a) (hne : g' ≠ k') : ¬ DifferentiableAt ℝ f a := by
  obtain ⟨h1, h2⟩ := strani hδ hl hr hg hk
  exact fun hd => hne (((uniqueDiffWithinAt_Iic a).eq_deriv _ h1 hd.hasDerivAt.hasDerivWithinAt).trans
    ((uniqueDiffWithinAt_Ici a).eq_deriv _ hd.hasDerivAt.hasDerivWithinAt h2))

/-- Pomožna trditev (zveznost v točki stika): če se f levo od a ujema z zvezno g, desno z zvezno k,
je f v a zvezna.
pomozno -/
theorem zvezna_stik {f g k : ℝ → ℝ} {a δ : ℝ} (hδ : 0 < δ)
    (hl : ∀ t, a - δ < t → t ≤ a → f t = g t) (hr : ∀ t, a ≤ t → t < a + δ → f t = k t)
    (hg : ContinuousAt g a) (hk : ContinuousAt k a) : ContinuousAt f a := by
  have hU : Ioo (a - δ) (a + δ) ∈ 𝓝 a := Ioo_mem_nhds (by linarith) (by linarith)
  rw [continuousAt_iff_continuous_left_right]
  constructor
  · refine hg.continuousWithinAt.congr_of_eventuallyEq ?_ (hl a (by linarith) le_rfl)
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hU] with t ht1 ht2
    exact hl t ht2.1 ht1
  · refine hk.continuousWithinAt.congr_of_eventuallyEq ?_ (hr a le_rfl (by linarith))
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hU] with t ht1 ht2
    exact hr t ht1 ht2.2

/-- Pomožna trditev: odvod je limita diferenčnega količnika pri h → 0, h ≠ 0.
pomozno -/
theorem odvod_kot_limita (f : ℝ → ℝ) (a f' : ℝ) : HasDerivAt f f' a ↔ Tendsto (fun h => (f (a + h) - f a) / h) (𝓝[≠] 0) (𝓝 f') := by
  rw [hasDerivAt_iff_tendsto_slope_zero]; simp only [smul_eq_mul, div_eq_inv_mul]

/-- Pomožna trditev (skok): če je f desno od a enaka zvezni funkciji k in je f(a) ≠ k(a), f v a ni zvezna.
pomozno -/
theorem ni_zvezna_skok {f k : ℝ → ℝ} {a δ : ℝ} (hδ : 0 < δ) (hr : ∀ t, a < t → t < a + δ → f t = k t)
    (hk : ContinuousAt k a) (hne : f a ≠ k a) : ¬ ContinuousAt f a := by
  intro hc
  have h1 : Tendsto k (𝓝[>] a) (𝓝 (f a)) := by
    refine (hc.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_
    filter_upwards [Ioo_mem_nhdsGT (show a < a + δ by linarith)] with t ht using hr t ht.1 ht.2
  exact hne (tendsto_nhds_unique h1 (hk.tendsto.mono_left nhdsWithin_le_nhds))

/-- Kubični koren na vsem ℝ: x^(1/3) za x ≥ 0 in −(−x)^(1/3) za x < 0. -/
noncomputable def koren3 (x : ℝ) : ℝ := if 0 ≤ x then x ^ ((1:ℝ) / 3) else -(-x) ^ ((1:ℝ) / 3)

/-- Pomožna trditev: ∛x je edino realno število, katerega kub je x.
pomozno -/
theorem koren3_iff (x y : ℝ) : koren3 x = y ↔ y ^ 3 = x := by
  have h : ∀ y : ℝ, 0 ≤ y → (y ^ ((1:ℝ) / 3)) ^ 3 = y := fun y hy => by
    rw [← rpow_natCast, ← rpow_mul hy]; norm_num
  have hk : koren3 x ^ 3 = x := by
    unfold koren3; split_ifs with hx
    · exact h x hx
    · have := h (-x) (by linarith)
      linear_combination -this
  exact ⟨fun e => e ▸ hk, fun e => (Odd.strictMono_pow (by decide : Odd 3)).injective (hk.trans e.symm)⟩

/-- Pomožna trditev: ∛x je zvezna funkcija.
pomozno -/
theorem koren3_zvezna : Continuous koren3 := by
  unfold koren3
  refine Continuous.if_le ?_ ?_ continuous_const continuous_id ?_
  · exact continuous_rpow_const (by norm_num)
  · exact ((continuous_rpow_const (by norm_num)).comp continuous_neg).neg
  · intro x hx; have hx : 0 = x := hx
    subst hx; norm_num

/-- Pomožna trditev: ∛0 = 0, ∛h ≠ 0 za h ≠ 0 in ∛h ima isti predznak kot h.
pomozno -/
theorem koren3_predznak : koren3 0 = 0 ∧ ∀ h : ℝ, (0 < koren3 h ↔ 0 < h) ∧ (koren3 h < 0 ↔ h < 0) := by
  refine ⟨(koren3_iff 0 0).mpr (by norm_num), fun h => ?_⟩
  have e := (koren3_iff h _).mp rfl
  have ho : Odd 3 := by decide
  constructor
  · rw [← ho.pow_pos_iff, e]
  · rw [← ho.pow_neg_iff, e]

/-! ## Razlaga, 1: povečevalno steklo -/

/-- Razlaga 1: za f(x) = x² je f'(1) = 2.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kvadrat-v-1
besedilo: »tangenta s smernim koeficientom $f'(1) = 2$« -/
theorem kvadrat_v_1 : HasDerivAt (fun x : ℝ => x ^ 2) 2 1 :=
  (hasDerivAt_pow 2 (1:ℝ)).congr_deriv (by norm_num)

/-- Razlaga 1: krak |x| levo je premica z naklonom −1, desno z naklonom 1; povečava s faktorjem c > 0 graf |x| preslika vase; premica skozi izhodišče, ki bi se grafu
prilegala (odvod), ne obstaja.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#abs-kraka
besedilo: »Ne glede na povečavo vidiš vedno isto črko V. Levi krak ima naklon $-1$, desni $+1$. Ene same premice, ki bi se grafu prilegala, ni.« -/
theorem abs_kraka : (∀ c x : ℝ, 0 < c → c * |x / c| = |x|) ∧ (∀ x : ℝ, x ≤ 0 → |x| = -1 * x) ∧
    (∀ x : ℝ, 0 ≤ x → |x| = 1 * x) ∧ ¬ ∃ k : ℝ, HasDerivAt (fun x : ℝ => |x|) k 0 := by
  refine ⟨fun c x hc => ?_, fun x hx => by rw [abs_of_nonpos hx]; ring,
    fun x hx => by rw [abs_of_nonneg hx]; ring, fun ⟨k, hk⟩ => ?_⟩
  · rw [abs_div, abs_of_pos hc]; field_simp
  · exact ni_odvedljiva_vogal (g := fun t => -t) (k := fun t => t) one_pos (fun t _ h => abs_of_nonpos h)
      (fun t h _ => abs_of_nonneg h) (hasDerivAt_id' 0).neg (hasDerivAt_id' 0) (by norm_num) hk.differentiableAt
example := And.intro (abs_kraka.1 2 3 two_pos) (And.intro (abs_kraka.2.1 (-1) (by norm_num)) (abs_kraka.2.2.1 1 one_pos.le))

/-- Razlaga 1: diferenčni količnik |x| v 0 je (|0 + h| − |0|)/h = |h|/h.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#abs-kolicnik-v-nic
besedilo: »diferenčnih količnikov $\frac{f(0 + h) - f(0)}{h} = \frac{|h|}{h}$« -/
theorem abs_kolicnik_v_nic (h : ℝ) : (|0 + h| - |(0:ℝ)|) / h = |h| / h := by rw [zero_add, abs_zero, sub_zero]

/-- Razlaga 1: diferenčni količnik |h|/h je −1 za h < 0 in 1 za h > 0; tabela pri ±0,1 in ±0,01.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#abs-kvocient
besedilo: »| $-0{,}1$ | $-1$ | | $-0{,}01$ | $-1$ | | $0{,}01$ | $1$ | | $0{,}1$ | $1$ |« -/
theorem abs_kvocient :
    (∀ h : ℝ, h < 0 → |h| / h = -1) ∧ (∀ h : ℝ, 0 < h → |h| / h = 1) ∧
    |(-0.1:ℝ)| / (-0.1) = -1 ∧ |(-0.01:ℝ)| / (-0.01) = -1 ∧ |(0.01:ℝ)| / 0.01 = 1 ∧
    |(0.1:ℝ)| / 0.1 = 1 := by
  refine ⟨fun h hh => ?_, fun h hh => ?_, by norm_num [abs_of_neg], by norm_num [abs_of_neg],
    by norm_num, by norm_num⟩
  · rw [abs_of_neg hh, neg_div, div_self hh.ne]
  · rw [abs_of_pos hh, div_self hh.ne']
example := And.intro (abs_kvocient.1 (-1) (by norm_num)) (abs_kvocient.2.1 1 one_pos)

/-- Razlaga 1: z leve je limita |h|/h enaka −1, z desne 1; ker se razlikujeta, |x| v 0 ni odvedljiva.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#abs-v-nic
besedilo: »Z leve je limita $-1$, z desne $1$. Ker se razlikujeta, limita ne obstaja in $f'(0)$ ne obstaja.« -/
theorem abs_v_nic :
    Tendsto (fun h : ℝ => |h| / h) (𝓝[<] 0) (𝓝 (-1)) ∧
    Tendsto (fun h : ℝ => |h| / h) (𝓝[>] 0) (𝓝 1) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 := by
  refine ⟨?_, ?_, ?_⟩
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with h hh using (abs_kvocient.1 h hh).symm
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with h hh using (abs_kvocient.2.1 h hh).symm
  · exact ni_odvedljiva_vogal (g := fun t => -t) (k := fun t => t) one_pos
      (fun t _ h => abs_of_nonpos h) (fun t h _ => abs_of_nonneg h) (hasDerivAt_id' 0).neg
      (hasDerivAt_id' 0) (by norm_num)

/-- Razlaga 1: sekanta grafa |x| skozi (0, 0) in (h, |h|) je za vsak h < 0 premica y = −x (levi krak), za vsak h > 0 pa premica y = x (desni krak).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#abs-sekante
besedilo: »Pri $|x|$ v izhodišču bi se sekante z leve ustalile na enem kraku, z desne na drugem.« -/
theorem abs_sekante : (∀ h x : ℝ, h < 0 → |(0:ℝ)| + (|0 + h| - |(0:ℝ)|) / h * (x - 0) = -x) ∧
    (∀ h x : ℝ, 0 < h → |(0:ℝ)| + (|0 + h| - |(0:ℝ)|) / h * (x - 0) = x) := by
  constructor <;> intro h x hh <;> rw [abs_kolicnik_v_nic]
  · rw [abs_kvocient.1 h hh, abs_zero]; ring
  · rw [abs_kvocient.2.1 h hh, abs_zero]; ring
example := And.intro (abs_sekante.1 (-1) 2 (by norm_num)) (abs_sekante.2 1 2 one_pos)

/-! ## Razlaga, 2: znaki na grafu (Premisli: ∛x) -/

/-- Razlaga 2, navpična tangenta: diferenčni količnik ∛h/h pri h → 0 (z obeh strani) raste čez vse meje, sekante se postavijo navpično; ∛x v 0 ni odvedljiva.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#navpicna-tangenta
besedilo: »**Navpična tangenta**, primer $\sqrt[3]{x}$ pri $0$. Tangenta: navpična premica.« -/
theorem navpicna_tangenta : Tendsto (fun h : ℝ => (koren3 (0 + h) - koren3 0) / h) (𝓝[≠] 0) atTop ∧ ¬ DifferentiableAt ℝ koren3 0 := by
  have h1 : Tendsto (fun h : ℝ => (koren3 (0 + h) - koren3 0) / h) (𝓝[≠] 0) atTop := by
    have hn : ∀ h : ℝ, h ≠ 0 → koren3 h ≠ 0 := fun h hh e => hh (by rw [koren3_iff] at e; linarith)
    have h2 : Tendsto (fun h => koren3 h ^ 2) (𝓝[≠] 0) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
      · have := ((koren3_zvezna.pow 2).tendsto 0).mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
        simpa [koren3_predznak.1, Pi.pow_def] using this
      · filter_upwards [self_mem_nhdsWithin] with h hh
        exact sq_pos_of_ne_zero (hn h hh)
    refine h2.inv_tendsto_nhdsGT_zero.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with h hh
    have e := (koren3_iff h _).mp rfl
    have := hn h hh
    rw [zero_add, koren3_predznak.1, sub_zero, Pi.inv_apply, eq_div_iff hh]
    nth_rewrite 2 [← e]; field_simp
  exact ⟨h1, fun hd => not_tendsto_nhds_of_tendsto_atTop h1 _ ((odvod_kot_limita _ _ _).mp hd.hasDerivAt)⟩

/-- Razlaga 2, ost: diferenčni količnik ∛(h²)/h funkcije ∛(x²) gre pri h → 0 z desne proti +∞, z leve proti −∞ (oba kraka se stikata navpično); funkcija v 0 ni
odvedljiva.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#ost
besedilo: »**Ost**, primer $\sqrt[3]{x^2}$ pri $0$. Tangenta: kraka se stikata navpično.« -/
theorem ost : Tendsto (fun h : ℝ => (koren3 ((0 + h) ^ 2) - koren3 (0 ^ 2)) / h) (𝓝[>] 0) atTop ∧
    Tendsto (fun h : ℝ => (koren3 ((0 + h) ^ 2) - koren3 (0 ^ 2)) / h) (𝓝[<] 0) atBot ∧
    ¬ DifferentiableAt ℝ (fun x => koren3 (x ^ 2)) 0 := by
  have hq : ∀ h : ℝ, h ≠ 0 → (koren3 h)⁻¹ = (koren3 ((0 + h) ^ 2) - koren3 (0 ^ 2)) / h := fun h hh => by
    have e := (koren3_iff h _).mp rfl
    have e2 : koren3 (h ^ 2) = koren3 h ^ 2 := (koren3_iff _ _).mpr (by rw [← pow_mul, mul_comm, pow_mul, e])
    have hn : koren3 h ≠ 0 := fun e0 => hh (by rw [koren3_iff] at e0; linarith)
    rw [zero_add, zero_pow two_ne_zero, koren3_predznak.1, sub_zero, e2, eq_div_iff hh]
    nth_rewrite 2 [← e]; field_simp
  have h0 : ∀ s : Set ℝ, Tendsto koren3 (𝓝[s] 0) (𝓝 0) := fun s => by
    simpa [koren3_predznak.1] using (koren3_zvezna.tendsto 0).mono_left (nhdsWithin_le_nhds (s := s))
  have h1 : Tendsto (fun h : ℝ => (koren3 ((0 + h) ^ 2) - koren3 (0 ^ 2)) / h) (𝓝[>] 0) atTop := by
    have : Tendsto koren3 (𝓝[>] 0) (𝓝[>] 0) := tendsto_nhdsWithin_iff.mpr ⟨h0 _, by
      filter_upwards [self_mem_nhdsWithin] with h hh using ((koren3_predznak.2 h).1).mpr hh⟩
    refine (tendsto_inv_nhdsGT_zero.comp this).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with h hh using hq h (ne_of_gt hh)
  refine ⟨h1, ?_, fun hd => ?_⟩
  · have : Tendsto koren3 (𝓝[<] 0) (𝓝[<] 0) := tendsto_nhdsWithin_iff.mpr ⟨h0 _, by
      filter_upwards [self_mem_nhdsWithin] with h hh using ((koren3_predznak.2 h).2).mpr hh⟩
    refine (tendsto_inv_nhdsLT_zero.comp this).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with h hh using hq h (ne_of_lt hh)
  · exact not_tendsto_nhds_of_tendsto_atTop h1 _
      (((odvod_kot_limita _ _ _).mp hd.hasDerivAt).mono_left (nhdsWithin_mono _ fun h hh => ne_of_gt hh))

/-- Razlaga 2, Premisli: diferenčni količnik ∛x v 0 je ∛h/h.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kubicni-koren-kolicnik
besedilo: »Za $f(x) = \sqrt[3]{x}$ je diferenčni količnik v $0$ enak $\frac{\sqrt[3]{h}}{h}$« -/
theorem kubicni_koren_kolicnik (h : ℝ) : (koren3 (0 + h) - koren3 0) / h = koren3 h / h := by
  rw [zero_add, koren3_predznak.1, sub_zero]

/-- Razlaga 2, Premisli: ∛0,001 = 0,1 (ker je 0,1³ = 0,001) in 0,1/0,001 = 100; pri h = 0,000001 je
∛h = 0,01 in količnik 10 000.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kubicni-koren-stevila
besedilo: »Pri $h = 0{,}001$ je $\sqrt[3]{0{,}001} = 0{,}1$ in količnik $\frac{0{,}1}{0{,}001} = 100$, pri $h = 0{,}000001$ že $10 000$.« -/
theorem kubicni_koren_stevila :
    (0.1:ℝ) ^ 3 = 0.001 ∧ (0.1:ℝ) / 0.001 = 100 ∧ (0.01:ℝ) ^ 3 = 0.000001 ∧
    (0.01:ℝ) / 0.000001 = 10000 := by norm_num

/-- Razlaga 2, Premisli: za h > 0 količnik ∛h/h = h^(1/3)/h pri h → 0⁺ raste čez vse meje.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kubicni-koren-kvocient
besedilo: »Raste čez vse meje. Pri $h = 0{,}001$ je $\sqrt[3]{0{,}001} = 0{,}1$ in količnik $\frac{0{,}1}{0{,}001} = 100$, pri $h = 0{,}000001$ že $10 000$. Sekante so vse bolj navpične, končnega odvoda ni.« -/
theorem kubicni_koren_kvocient :
    Tendsto (fun h : ℝ => h ^ ((1:ℝ) / 3) / h) (𝓝[>] 0) atTop := by
  have := tendsto_rpow_neg_nhdsGT_zero (y := (1:ℝ) / 3 - 1) (by norm_num)
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with h hh
  exact rpow_sub_one (ne_of_gt hh) _

/-! ## Razlaga, 3: odvedljiva funkcija je zvezna (višja raven) -/

/-- Razlaga 3 in Ustno vprašanje 2: f(a + h) − f(a) = (f(a + h) − f(a))/h · h za h ≠ 0, in odvedljiva
funkcija je zvezna.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#odvedljiva-je-zvezna
besedilo: »Če je $f$ v točki $a$ odvedljiva, je tam tudi zvezna. Razliko vrednosti zapišemo kot produkt: $$f(a + h) - f(a) = \frac{f(a + h) - f(a)}{h} \cdot h$$« -/
theorem odvedljiva_je_zvezna {f : ℝ → ℝ} {a f' : ℝ} (hf : HasDerivAt f f' a) :
    (∀ h : ℝ, h ≠ 0 → f (a + h) - f a = (f (a + h) - f a) / h * h) ∧ ContinuousAt f a :=
  ⟨fun h hh => by field_simp, hf.continuousAt⟩
example :=
  have w : HasDerivAt (fun x : ℝ => x ^ 2) 2 1 := kvadrat_v_1
  odvedljiva_je_zvezna (hf := w)

/-- Razlaga 3: razlika vrednosti kot produkt diferenčnega količnika in h (h ≠ 0).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#razlika-produkt
besedilo: »f(a + h) - f(a) = \frac{f(a + h) - f(a)}{h} \cdot h« -/
theorem razlika_produkt (f : ℝ → ℝ) (a h : ℝ) (hh : h ≠ 0) : f (a + h) - f a = (f (a + h) - f a) / h * h := (div_mul_cancel₀ _ hh).symm
example := razlika_produkt (fun x => x ^ 2) 1 1 one_ne_zero

/-- Razlaga 3: prvi faktor gre proti f'(a), drugi proti 0, produkt proti f'(a) · 0 = 0, zato f(a + h) → f(a), kar je zveznost f v a.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#zveznost-dokaz
besedilo: »Ko gre $h \to 0$, gre prvi faktor proti $f'(a)$, drugi proti $0$. Produkt gre proti $f'(a) \cdot 0 = 0$, torej $f(a + h) \to f(a)$. To je natanko zveznost.« -/
theorem zveznost_dokaz {f : ℝ → ℝ} {a : ℝ} (hf : DifferentiableAt ℝ f a) :
    Tendsto (fun h => (f (a + h) - f a) / h) (𝓝[≠] 0) (𝓝 (deriv f a)) ∧ Tendsto (fun h : ℝ => h) (𝓝[≠] 0) (𝓝 0) ∧
    Tendsto (fun h => (f (a + h) - f a) / h * h) (𝓝[≠] 0) (𝓝 (deriv f a * 0)) ∧ deriv f a * 0 = 0 ∧
    Tendsto (fun h => f (a + h)) (𝓝[≠] 0) (𝓝 (f a)) ∧ (Tendsto (fun h => f (a + h)) (𝓝[≠] 0) (𝓝 (f a)) ↔ ContinuousAt f a) := by
  have h1 := (odvod_kot_limita _ _ _).mp hf.hasDerivAt
  have h2 : Tendsto (fun h : ℝ => h) (𝓝[≠] 0) (𝓝 0) := tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
  have h3 := h1.mul h2
  have h4 : Tendsto (fun h => f (a + h)) (𝓝[≠] 0) (𝓝 (f a)) := by
    have := h3.const_add (f a)
    rw [mul_zero, add_zero] at this
    refine this.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with h hh
    rw [← razlika_produkt f a h hh]; ring
  exact ⟨h1, h2, h3, mul_zero _, h4, fun _ => hf.continuousAt, fun _ => h4⟩
example := zveznost_dokaz (f := fun x : ℝ => x ^ 2) (a := 1) (by fun_prop)

/-- Razlaga 3 (višja raven): obrat ne velja, |x| je v 0 zvezna, odvedljiva pa ne.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#obrat-ne-velja
besedilo: »(višja raven) Obrat ne velja: $|x|$ je v $0$ zvezna, odvedljiva pa ne.« -/
theorem obrat_ne_velja :
    ContinuousAt (fun x : ℝ => |x|) 0 ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 :=
  ⟨by fun_prop, abs_v_nic.2.2⟩

/-- Razlaga 3 in Preveri se 3: kjer funkcija ni zvezna (skok, luknja, pol), ni odvedljiva.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#nezvezna-ni-odvedljiva
besedilo: »Velja pa enakovreden zapis izreka: kjer je funkcija nezvezna, ni odvedljiva.« -/
theorem nezvezna_ni_odvedljiva {f : ℝ → ℝ} {a : ℝ} (h : ¬ ContinuousAt f a) :
    ¬ DifferentiableAt ℝ f a := fun hd => h hd.continuousAt
example := nezvezna_ni_odvedljiva (f := fun x : ℝ => if x ≤ 0 then 0 else 1) (a := 0)
  (h := ni_zvezna_skok (k := fun _ => 1) one_pos (fun t h _ => ite_eq_right (not_le.mpr h)) continuousAt_const (by simp))

/-- Razlaga 3 in Preveri se 4: funkcija, odvedljiva v vsaki točki intervala, je na njem zvezna.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#odvedljiva-na-intervalu
besedilo: »(višja raven) Izrek velja v vsaki točki posebej, zato tudi na intervalu: funkcija, ki je odvedljiva v vsaki točki intervala, je na tem intervalu zvezna.« -/
theorem odvedljiva_na_intervalu {f : ℝ → ℝ} {s : Set ℝ} (h : DifferentiableOn ℝ f s) :
    ContinuousOn f s := h.continuousOn
example :=
  have w : DifferentiableOn ℝ (fun x : ℝ => x ^ 2) (Ioo 0 5) := by fun_prop
  odvedljiva_na_intervalu (h := w)

/-- Razlaga 3: x³ − 2x je odvedljiva na ℝ, zato zvezna na ℝ.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer-x3-2x
besedilo: »Na primer $x^3 - 2x$ je odvedljiva na $\mathbb{R}$, zato je na $\mathbb{R}$ zvezna.« -/
theorem primer_x3_2x :
    Differentiable ℝ (fun x : ℝ => x ^ 3 - 2 * x) ∧ Continuous (fun x : ℝ => x ^ 3 - 2 * x) :=
  ⟨by fun_prop, by fun_prop⟩

/-- Razlaga 3: |x| je zvezna na (−1, 1), odvedljiva na (−1, 0) in (0, 1), v 0 pa ne.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#abs-na-intervalu
besedilo: »Zvezna funkcija pa na intervalu ni nujno odvedljiva: $|x|$ je zvezna na $(-1, 1)$, odvedljiva pa le na $(-1, 0)$ in $(0, 1)$.« -/
theorem abs_na_intervalu :
    ContinuousOn (fun x : ℝ => |x|) (Ioo (-1) 1) ∧
    DifferentiableOn ℝ (fun x : ℝ => |x|) (Ioo (-1) 0) ∧
    DifferentiableOn ℝ (fun x : ℝ => |x|) (Ioo 0 1) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 :=
  ⟨by fun_prop, fun x hx => (differentiableAt_id.abs hx.2.ne).differentiableWithinAt,
    fun x hx => (differentiableAt_id.abs hx.1.ne').differentiableWithinAt, abs_v_nic.2.2⟩

/-! ## Razlaga, 4: implicitni odvod krožnice (višja raven) -/

/-- Razlaga 4: točka T(3, 4) leži na krožnici x² + y² = 25.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#krog-tocka-t
besedilo: »krožnico $x^2 + y^2 = 25$ in na njej točko $T(3, 4)$« -/
theorem krog_tocka_T : (3:ℝ) ^ 2 + 4 ^ 2 = 25 := by norm_num

/-- Razlaga 4: krožnica ni graf funkcije; nad x = 3 ležita natanko (3, 4) in (3, −4); v zgornji polravnini (y > 0), torej tudi blizu T, je krožnica graf funkcije y = √(25
− x²).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#krog-ni-graf
besedilo: »Krožnica ni graf ene funkcije: nad $x = 3$ ležita točki $(3, 4)$ in $(3, -4)$. Blizu točke $T$ pa je zgornji lok graf funkcije $y(x)$.« -/
theorem krog_ni_graf : (¬ ∃ f : ℝ → ℝ, ∀ x y : ℝ, x ^ 2 + y ^ 2 = 25 ↔ y = f x) ∧ (∀ y : ℝ, (3:ℝ) ^ 2 + y ^ 2 = 25 ↔ y = 4 ∨ y = -4) ∧
    ∀ x y : ℝ, 0 < y → (x ^ 2 + y ^ 2 = 25 ↔ y = √(25 - x ^ 2)) := by
  refine ⟨fun ⟨f, hf⟩ => ?_, fun y => ⟨fun h => ?_, ?_⟩, fun x y hy => ⟨fun h => ?_, fun h => ?_⟩⟩
  · have h1 := (hf 3 4).mp (by norm_num)
    have h2 := (hf 3 (-4)).mp (by norm_num)
    linarith
  · have : (y - 4) * (y + 4) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num
  · rw [show 25 - x ^ 2 = y ^ 2 by linarith, sqrt_sq hy.le]
  · have h0 : 0 < 25 - x ^ 2 := sqrt_pos.mp (h ▸ hy)
    rw [h, sq_sqrt h0.le]; ring
example := krog_ni_graf.2.2 3 4 (by norm_num)

/-- Razlaga 4: (y²)' = 2y · y' po verižnem pravilu (y funkcija x), odvod konstante 25 je 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#clen-y-kvadrat
besedilo: »Člen $y^2$ odvajamo po verižnem pravilu, $(y^2)' = 2y \cdot y'$. Desna stran je konstanta, njen odvod je $0$« -/
theorem clen_y_kvadrat {y : ℝ → ℝ} {x₀ y' : ℝ} (hy : HasDerivAt y y' x₀) :
    HasDerivAt (fun x => y x ^ 2) (2 * y x₀ * y') x₀ ∧ HasDerivAt (fun _ : ℝ => (25:ℝ)) 0 x₀ :=
  ⟨(hy.pow 2).congr_deriv (by push_cast; ring), hasDerivAt_const _ _⟩
example := clen_y_kvadrat (hasDerivAt_sin 0)

/-- Razlaga 4 in Ustno vprašanje 3: če je y odvedljiva v x₀ in blizu x₀ velja x² + y(x)² = C
(krožnica, C = r²), je 2x₀ + 2y y' = 0, za y ≠ 0 pa y' = −x/y.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#krog-implicitno
besedilo: »Pri krožnici dobimo $2x + 2y y' = 0$, torej $y' = -\frac{x}{y}$ za $y \ne 0$.« -/
theorem krog_implicitno {y : ℝ → ℝ} {x₀ y' C : ℝ} (hy : HasDerivAt y y' x₀)
    (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 + y x ^ 2 = C) :
    2 * x₀ + 2 * y x₀ * y' = 0 ∧ (y x₀ ≠ 0 → y' = -x₀ / y x₀) := by
  have h1 : HasDerivAt (fun x => x ^ 2 + y x ^ 2) (2 * x₀ + 2 * y x₀ * y') x₀ :=
    ((hasDerivAt_pow 2 x₀).add (hy.pow 2)).congr_deriv (by push_cast; ring)
  have e := h1.unique ((hasDerivAt_const x₀ C).congr_of_eventuallyEq he)
  refine ⟨e, fun hne => ?_⟩
  field_simp; linarith

/-- Pomožna trditev: skozi vsako točko (x₀, y₀), y₀ ≠ 0, krožnice x² + y² = C gre blizu x₀ odvedljiva implicitno podana funkcija (zgornji ali spodnji lok).
pomozno -/
theorem krog_lok (x₀ y₀ : ℝ) {C : ℝ} (h : x₀ ^ 2 + y₀ ^ 2 = C) (h0 : y₀ ≠ 0) :
    ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' x₀ ∧ y x₀ = y₀ ∧ ∀ᶠ x in 𝓝 x₀, x ^ 2 + y x ^ 2 = C := by
  have hp : 0 < C - x₀ ^ 2 := by have := sq_pos_of_ne_zero h0; linarith
  have hd : DifferentiableAt ℝ (fun x : ℝ => y₀ / |y₀| * √(C - x ^ 2)) x₀ :=
    ((by fun_prop : DifferentiableAt ℝ (fun x : ℝ => C - x ^ 2) x₀).sqrt hp.ne').const_mul _
  have ha : |y₀| ≠ 0 := abs_ne_zero.mpr h0
  refine ⟨_, _, hd.hasDerivAt, ?_, ?_⟩
  · rw [show C - x₀ ^ 2 = y₀ ^ 2 by linarith, sqrt_sq_eq_abs, div_mul_cancel₀ _ ha]
  · have hc : ContinuousAt (fun x : ℝ => C - x ^ 2) x₀ := by fun_prop
    filter_upwards [hc.eventually (lt_mem_nhds hp)] with x hx
    rw [mul_pow, sq_sqrt hx.le, div_pow, sq_abs, div_self (pow_ne_zero 2 h0)]; ring

/-- Razlaga 4: za implicitno podano y na krožnici x² + y² = C (C = 25 ali r²) je y' = −x/y, če je y(x₀) ≠ 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#krog-formula
besedilo: »y' = -\frac{x}{y}« -/
theorem krog_formula {y : ℝ → ℝ} {x₀ C : ℝ} (hy : DifferentiableAt ℝ y x₀)
    (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 + y x ^ 2 = C) (h0 : y x₀ ≠ 0) : deriv y x₀ = -(x₀ / y x₀) := by
  rw [(krog_implicitno hy.hasDerivAt he).2 h0, neg_div]
example : True :=
  have w := krog_lok 3 4 (C := 25) (by norm_num) (by norm_num)
  (fun _ => trivial) (krog_formula (hy := w.choose_spec.choose_spec.1.differentiableAt)
    (he := w.choose_spec.choose_spec.2.2) (h0 := by rw [w.choose_spec.choose_spec.2.1]; norm_num))

/-- RACUN: zgornji lok y = √(25 − x²) ima za x² < 25 odvod −x/√(25 − x²); v 3 je to −3/4.
pomozno -/
theorem zgornji_lok (x : ℝ) (hx : x ^ 2 < 25) :
    HasDerivAt (fun x => √(25 - x ^ 2)) (-x / √(25 - x ^ 2)) x := by
  have hp : 0 < 25 - x ^ 2 := by linarith
  have h1 := hasDerivAt_sqrt hp.ne'
  have h2 : HasDerivAt (fun x : ℝ => 25 - x ^ 2) (-(2 * x)) x :=
    ((hasDerivAt_pow 2 x).const_sub 25).congr_deriv (by norm_num)
  have hs : 0 < √(25 - x ^ 2) := sqrt_pos.mpr hp
  exact (h1.comp x h2).congr_deriv (by field_simp)
example :=
  have w : (3:ℝ) ^ 2 < 25 := by norm_num
  zgornji_lok (hx := w)

/-- Razlaga 4: predpostavke trditve `krog_implicitno` so izpolnljive: zgornji lok y = √(25 − x²) blizu
x = 3, y(3) = 4, y'(3) = −3/4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#krog-lok-v-3
besedilo: »V točki $T$: $y' = -\frac{3}{4}$.« -/
theorem krog_lok_v_3 :
    HasDerivAt (fun x => √(25 - x ^ 2)) (-3 / 4) 3 ∧
    (∀ᶠ x in 𝓝 (3:ℝ), x ^ 2 + √(25 - x ^ 2) ^ 2 = 25) ∧ √(25 - (3:ℝ) ^ 2) = 4 := by
  have s : √(25 - (3:ℝ) ^ 2) = 4 := by
    rw [show (25:ℝ) - 3 ^ 2 = 4 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  refine ⟨(zgornji_lok 3 (by norm_num)).congr_deriv (by norm_num [s]), ?_, s⟩
  filter_upwards [Ioo_mem_nhds (show (2:ℝ) < 3 by norm_num) (show (3:ℝ) < 4 by norm_num)] with x hx
  rw [sq_sqrt (by nlinarith [hx.1, hx.2])]; ring

/-- Razlaga 4: v T(3, 4) je y' = −3/4; tangenta y − 4 = −3/4 (x − 3) je y = −3/4 x + 25/4; polmer ima
naklon 4/3 in produkt naklonov je −1.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#krog-tangenta
besedilo: »V točki $T$: $y' = -\frac{3}{4}$. Tangenta je $y - 4 = -\frac{3}{4}(x - 3)$ oziroma $y = -\frac{3}{4}x + \frac{25}{4}$. Polmer do $T$ ima naklon $\frac{4}{3}$, produkt naklonov je $-1$: tangenta je pravokotna na polmer, kot ve geometrija.« -/
theorem krog_tangenta (x y : ℝ) :
    -(3:ℝ) / 4 = -3 / 4 ∧ (y - 4 = -3 / 4 * (x - 3) ↔ y = -3 / 4 * x + 25 / 4) ∧
    ((4:ℝ) - 0) / (3 - 0) = 4 / 3 ∧ (-3 / 4 : ℝ) * (4 / 3) = -1 := by
  refine ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- RACUN: tangenta y = −3/4 x + 25/4 ima s krožnico x² + y² = 25 skupno le točko x = 3.
pomozno -/
theorem krog_tangenta_dotik (x : ℝ) : x ^ 2 + (-3 / 4 * x + 25 / 4) ^ 2 = 25 ↔ x = 3 :=
  ⟨fun h => nic (by nlinarith), by rintro rfl; norm_num⟩

/-- Razlaga 4, Premisli: v točki (5, 0) ni odvedljive implicitne funkcije (iz 2x + 2y y' = 0 bi sledilo
10 = 0): formula −x/y ima tam imenovalec 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#krog-v-5
besedilo: »Imenovalec je $0$, odvod ne obstaja. Na sliki se vidi zakaj: v točki $(5, 0)$ je tangenta na krožnico navpična premica $x = 5$. Implicitni odvod sam opozori na navpično tangento.« -/
theorem krog_v_5 :
    ¬ ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' 5 ∧ y 5 = 0 ∧ ∀ᶠ x in 𝓝 (5:ℝ), x ^ 2 + y x ^ 2 = 25 := by
  rintro ⟨y, y', hy, h0, he⟩
  have := (krog_implicitno hy he).1
  rw [h0] at this; norm_num at this

/-! ## Rešeni primeri -/

/-- Koncentracija iz Primera 1: 4t do ustavitve črpalke (t = 2), nato 8e^{−0,5(t − 2)}. -/
noncomputable def konc (t : ℝ) : ℝ := if t ≤ 2 then 4 * t else 8 * exp (-0.5 * (t - 2))

/-- Primer 1, koraki 1–4: c(2) = 4 · 2 = 8, desni del gre proti 8e⁰ = 8, c je v t = 2 zvezna; z leve je
smerni koeficient 4, z desne c'(t) = 8e^{−0,5(t − 2)} · (−0,5) = −4e^{−0,5(t − 2)}, v 2 je to −4; ker
4 ≠ −4, c v t = 2 ni odvedljiva.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer1
besedilo: »Vrednost: $c(2) = 4 \cdot 2 = 8$. Desni del se pri $t \to 2$ približuje $8e^0 = 8$. Funkcija je zvezna, graf se ne pretrga. 2. Z leve je $c(t) = 4t$ premica, njen smerni koeficient je $4$. 3. Z desne: $c'(t) = 8e^{-0{,}5(t - 2)} \cdot (-0{,}5) = -4e^{-0{,}5(t - 2)}$, verižno pravilo. Pri $t = 2$ je to $-4$. 4. Smerna koeficienta $4$ in $-4$ se razlikujeta. Na grafu je vogal.« -/
theorem primer1 :
    (4:ℝ) * 2 = 8 ∧ (8:ℝ) * exp (-0.5 * (2 - 2)) = 8 ∧
    ContinuousAt (fun t : ℝ => if t ≤ 2 then 4 * t else 8 * exp (-0.5 * (t - 2))) 2 ∧
    HasDerivAt (fun t : ℝ => 4 * t) 4 2 ∧
    (∀ t : ℝ, HasDerivAt (fun t : ℝ => 8 * exp (-0.5 * (t - 2)))
      (8 * (exp (-0.5 * (t - 2)) * (-0.5))) t ∧
      8 * (exp (-0.5 * (t - 2)) * (-0.5)) = -4 * exp (-0.5 * (t - 2))) ∧
    -4 * exp (-0.5 * ((2:ℝ) - 2)) = -4 ∧ (4:ℝ) ≠ -4 ∧
    ¬ DifferentiableAt ℝ (fun t : ℝ => if t ≤ 2 then 4 * t else 8 * exp (-0.5 * (t - 2))) 2 := by
  have hd : ∀ t : ℝ, HasDerivAt (fun t : ℝ => 8 * exp (-0.5 * (t - 2)))
      (8 * (exp (-0.5 * (t - 2)) * (-0.5))) t := fun t =>
    (((hasDerivAt_id' t).sub_const 2).const_mul (-0.5)).exp.const_mul 8 |>.congr_deriv (by ring)
  have hl : ∀ t : ℝ, 2 - 1 < t → t ≤ 2 → konc t = 4 * t := fun t _ h => ite_eq_left h
  have hr : ∀ t : ℝ, 2 ≤ t → t < 2 + 1 → konc t = 8 * exp (-0.5 * (t - 2)) := fun t h _ => by
    rcases eq_or_lt_of_le h with rfl | h
    · norm_num [konc]
    · exact ite_eq_right (not_le.mpr h)
  have hl4 : HasDerivAt (fun t : ℝ => 4 * t) 4 2 := ((hasDerivAt_id' 2).const_mul 4).congr_deriv (by ring)
  refine ⟨by norm_num, by norm_num, zvezna_stik one_pos hl hr (by fun_prop) (by fun_prop), hl4,
    fun t => ⟨hd t, by ring⟩, by norm_num, by norm_num, ?_⟩
  exact ni_odvedljiva_vogal (k' := -4) one_pos hl hr hl4 ((hd 2).congr_deriv (by norm_num)) (by norm_num)

/-- Primer 1, korak 1: c(2) = 4 · 2 = 8, desna limita je 8e⁰ = 8, zato je c v 2 zvezna.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer1-zveznost
besedilo: »Vrednost: $c(2) = 4 \cdot 2 = 8$. Desni del se pri $t \to 2$ približuje $8e^0 = 8$. Funkcija je zvezna, graf se ne pretrga.« -/
theorem primer1_zveznost : konc 2 = 4 * 2 ∧ (4:ℝ) * 2 = 8 ∧ Tendsto konc (𝓝[>] 2) (𝓝 (8 * exp 0)) ∧ (8:ℝ) * exp 0 = 8 ∧
    ContinuousAt konc 2 := by
  have h2 : konc 2 = 4 * 2 := by simp [konc]
  have hc : ContinuousAt konc 2 := primer1.2.2.1
  refine ⟨h2, by norm_num, ?_, by norm_num, hc⟩
  have := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 2))
  rw [h2] at this
  rwa [exp_zero, mul_one, show (8:ℝ) = 4 * 2 by norm_num]

/-- Pomožna trditev: enostranska odvoda c v t = 2 sta 4 (z leve) in −4 (z desne).
pomozno -/
theorem konc_strani : HasDerivWithinAt konc 4 (Iic 2) 2 ∧ HasDerivWithinAt konc (-4) (Ici 2) 2 := by
  refine strani (g := fun t => 4 * t) (k := fun t => 8 * exp (-0.5 * (t - 2))) one_pos
    (fun t _ h => ite_eq_left h) (fun t h _ => ?_) primer1.2.2.2.1
    ((primer1.2.2.2.2.1 2).1.congr_deriv (by norm_num))
  rcases eq_or_lt_of_le h with h | h
  · subst h; norm_num [konc]
  · exact ite_eq_right (not_le.mpr h)

/-- Primer 1, korak 2: za t ≤ 2 je c(t) = 4t, smerni koeficient z leve v 2 je 4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer1-levo
besedilo: »Z leve je $c(t) = 4t$ premica, njen smerni koeficient je $4$.« -/
theorem primer1_levo : (∀ t : ℝ, t ≤ 2 → konc t = 4 * t) ∧ HasDerivWithinAt konc 4 (Iic 2) 2 :=
  ⟨fun _ h => ite_eq_left h, konc_strani.1⟩
example := primer1_levo.1 1 (by norm_num)

/-- Primer 1, korak 3: za t > 2 je c'(t) = 8e^{−0,5(t − 2)} · (−0,5) = −4e^{−0,5(t − 2)}; v 2 je smerni koeficient z desne −4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer1-desno
besedilo: »Z desne: $c'(t) = 8e^{-0{,}5(t - 2)} \cdot (-0{,}5) = -4e^{-0{,}5(t - 2)}$, verižno pravilo. Pri $t = 2$ je to $-4$.« -/
theorem primer1_desno : (∀ t : ℝ, 2 < t → HasDerivAt konc (8 * exp (-0.5 * (t - 2)) * (-0.5)) t) ∧
    (∀ t : ℝ, 8 * exp (-0.5 * (t - 2)) * (-0.5) = -4 * exp (-0.5 * (t - 2))) ∧
    -4 * exp (-0.5 * ((2:ℝ) - 2)) = -4 ∧ HasDerivWithinAt konc (-4) (Ici 2) 2 := by
  refine ⟨fun t ht => ?_, fun t => by ring, by norm_num, konc_strani.2⟩
  have : konc =ᶠ[𝓝 t] fun t => 8 * exp (-0.5 * (t - 2)) := by
    filter_upwards [Ioi_mem_nhds ht] with s hs using ite_eq_right (not_le.mpr hs)
  exact ((primer1.2.2.2.2.1 t).1.congr_deriv (by ring)).congr_of_eventuallyEq this
example := primer1_desno.1 3 (by norm_num)

/-- Primer 1, odgovor: c je v 2 zvezna, ni odvedljiva; z leve je hitrost 4, z desne −4, enega števila c'(2) ni.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer1-odgovor
besedilo: »Odgovor: $c$ je v $t = 2$ zvezna, ni pa odvedljiva. Monitor je imel prav: hitrost spreminjanja tik pred ustavitvijo je $4\,\mathrm{mg/(L\,h)}$, tik po njej $-4\,\mathrm{mg/(L\,h)}$, ene vrednosti ni.« -/
theorem primer1_odgovor : ContinuousAt konc 2 ∧ ¬ DifferentiableAt ℝ konc 2 ∧ HasDerivWithinAt konc 4 (Iic 2) 2 ∧
    HasDerivWithinAt konc (-4) (Ici 2) 2 ∧ ¬ ∃ d : ℝ, HasDerivAt konc d 2 :=
  have h : ¬ DifferentiableAt ℝ konc 2 := primer1.2.2.2.2.2.2.2
  ⟨primer1_zveznost.2.2.2.2, h, konc_strani.1, konc_strani.2, fun ⟨_, hd⟩ => h hd.differentiableAt⟩

/-- Primer 2, obrazec tangente: premica y − y₀ = k(x − x₀) za y₀ = f(x₀), k = f'(x₀) se grafu f v x₀ prilega: razlika je zanemarljiva v primerjavi z x − x₀, in to velja
le za ta k.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#tangenta-obrazec
besedilo: »$y - y_0 = k(x - x_0)$« -/
theorem tangenta_obrazec (f : ℝ → ℝ) (x₀ k : ℝ) : (∀ x y : ℝ, y - f x₀ = k * (x - x₀) ↔ y = f x₀ + k * (x - x₀)) ∧
    ((fun x => f x - (f x₀ + k * (x - x₀))) =o[𝓝 x₀] (fun x => x - x₀) ↔ HasDerivAt f k x₀) := by
  refine ⟨fun x y => sub_eq_iff_eq_add', ?_⟩
  rw [hasDerivAt_iff_isLittleO]
  simp only [smul_eq_mul, sub_sub, mul_comm]

/-- Primer 2, korak 1: T(4; 1,8) leži na elipsi.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer2-tocka
besedilo: »Točka leži na elipsi: $\frac{16}{25} + \frac{3{,}24}{9} = 0{,}64 + 0{,}36 = 1$.« -/
theorem primer2_tocka : (4:ℝ) ^ 2 / 25 + 1.8 ^ 2 / 9 = 16 / 25 + 3.24 / 9 ∧ (16:ℝ) / 25 + 3.24 / 9 = 0.64 + 0.36 ∧ (0.64:ℝ) + 0.36 = 1 := by norm_num

/-- Primer 2 (višja raven): če je y odvedljiva v x₀ in blizu x₀ velja x²/25 + y²/9 = 1, je
2x/25 + 2y y'/9 = 0 in za y ≠ 0 y' = −9x/(25y).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#elipsa-implicitno
besedilo: »Odvajamo: $\frac{2x}{25} + \frac{2y y'}{9} = 0$, zato $y' = -\frac{9x}{25y}$ (za $y \ne 0$).« -/
theorem elipsa_implicitno {y : ℝ → ℝ} {x₀ y' : ℝ} (hy : HasDerivAt y y' x₀)
    (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 / 25 + y x ^ 2 / 9 = 1) :
    2 * x₀ / 25 + 2 * y x₀ * y' / 9 = 0 ∧ (y x₀ ≠ 0 → y' = -(9 * x₀) / (25 * y x₀)) := by
  have h1 : HasDerivAt (fun x => x ^ 2 / 25 + y x ^ 2 / 9) (2 * x₀ / 25 + 2 * y x₀ * y' / 9) x₀ :=
    (((hasDerivAt_pow 2 x₀).div_const 25).add ((hy.pow 2).div_const 9)).congr_deriv
      (by push_cast; ring)
  have e := h1.unique ((hasDerivAt_const x₀ (1:ℝ)).congr_of_eventuallyEq he)
  refine ⟨e, fun hne => ?_⟩
  field_simp; linarith

/-- Pomožna trditev: y = 3√(1 − x²/25) je blizu x = 4 implicitno podana z enačbo elipse, y(4) = 1,8.
pomozno -/
theorem elipsa_lok : ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' 4 ∧ y 4 = 1.8 ∧ ∀ᶠ x in 𝓝 (4:ℝ), x ^ 2 / 25 + y x ^ 2 / 9 = 1 := by
  have hd : DifferentiableAt ℝ (fun x : ℝ => 3 * √(1 - x ^ 2 / 25)) 4 :=
    ((by fun_prop : DifferentiableAt ℝ (fun x : ℝ => 1 - x ^ 2 / 25) 4).sqrt (by norm_num)).const_mul 3
  refine ⟨_, _, hd.hasDerivAt, ?_, ?_⟩
  · rw [show (1:ℝ) - 4 ^ 2 / 25 = (3 / 5) ^ 2 by norm_num, sqrt_sq (by norm_num)]; norm_num
  · filter_upwards [Ioo_mem_nhds (show (3:ℝ) < 4 by norm_num) (show (4:ℝ) < 5 by norm_num)] with x hx
    rw [mul_pow, sq_sqrt (by nlinarith [hx.1, hx.2])]; ring

/-- Primer 2, korak 3: za implicitno podano y z y(4) = 1,8 je y'(4) = −(9 · 4)/(25 · 1,8) = −36/45 = −0,8.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer2-koeficient
besedilo: »Vstavimo $T$: $k = -\frac{9 \cdot 4}{25 \cdot 1{,}8} = -\frac{36}{45} = -0{,}8$.« -/
theorem primer2_koeficient {y : ℝ → ℝ} {y' : ℝ} (hy : HasDerivAt y y' 4) (h4 : y 4 = 1.8)
    (he : ∀ᶠ x in 𝓝 (4:ℝ), x ^ 2 / 25 + y x ^ 2 / 9 = 1) :
    y' = -((9 * 4) / (25 * 1.8)) ∧ -((9 * 4 : ℝ) / (25 * 1.8)) = -(36 / 45) ∧ -(36 / 45 : ℝ) = -0.8 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [(elipsa_implicitno hy he).2 (by rw [h4]; norm_num), h4]; norm_num
example : True :=
  have w := elipsa_lok.choose_spec.choose_spec
  (fun _ => trivial) (primer2_koeficient (hy := w.1) (h4 := w.2.1) (he := w.2.2))

/-- Primer 2, korak 4: y − 1,8 = −0,8(x − 4) je ista premica kot y = −0,8x + 5.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer2-tangenta
besedilo: »Tangenta: $y - 1{,}8 = -0{,}8(x - 4)$, torej $y = -0{,}8x + 5$.« -/
theorem primer2_tangenta (x y : ℝ) : y - 1.8 = -0.8 * (x - 4) ↔ y = -0.8 * x + 5 := by
  constructor <;> intro h <;> linarith

/-- Primer 2, koraki 1–4: T(4; 1,8) leži na elipsi (16/25 + 3,24/9 = 0,64 + 0,36 = 1); za implicitno podano y je v vsaki točki
2x/25 + 2y y'/9 = 0 in za y ≠ 0 y' = −9x/(25y); v T je k = y'(4) = −(9 · 4)/(25 · 1,8) = −36/45 = −0,8; tangenta
y − 1,8 = −0,8(x − 4) je y = −0,8x + 5.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer2
besedilo: »Točka leži na elipsi: $\frac{16}{25} + \frac{3{,}24}{9} = 0{,}64 + 0{,}36 = 1$. 2. Odvajamo: $\frac{2x}{25} + \frac{2y\,y'}{9} = 0$, zato $y' = -\frac{9x}{25y}$ (za $y \ne 0$). 3. Vstavimo $T$: $k = -\frac{9 \cdot 4}{25 \cdot 1{,}8} = -\frac{36}{45} = -0{,}8$. 4. Tangenta: $y - 1{,}8 = -0{,}8(x - 4)$, torej $y = -0{,}8x + 5$.« -/
theorem primer2 {y : ℝ → ℝ} {k : ℝ} (hy : HasDerivAt y k 4) (h4 : y 4 = 1.8)
    (he : ∀ᶠ x in 𝓝 (4:ℝ), x ^ 2 / 25 + y x ^ 2 / 9 = 1) :
    ((4:ℝ) ^ 2 / 25 + y 4 ^ 2 / 9 = 16 / 25 + 3.24 / 9 ∧ (16:ℝ) / 25 + 3.24 / 9 = 0.64 + 0.36 ∧ (0.64:ℝ) + 0.36 = 1) ∧
    (∀ x₀ y' : ℝ, HasDerivAt y y' x₀ → (∀ᶠ x in 𝓝 x₀, x ^ 2 / 25 + y x ^ 2 / 9 = 1) →
      2 * x₀ / 25 + 2 * y x₀ * y' / 9 = 0 ∧ (y x₀ ≠ 0 → y' = -(9 * x₀) / (25 * y x₀))) ∧
    (k = -((9 * 4) / (25 * 1.8)) ∧ -((9 * 4 : ℝ) / (25 * 1.8)) = -(36 / 45) ∧ -(36 / 45 : ℝ) = -0.8) ∧
    ∀ x t : ℝ, (t - y 4 = k * (x - 4) ↔ t - 1.8 = -0.8 * (x - 4)) ∧ (t - 1.8 = -0.8 * (x - 4) ↔ t = -0.8 * x + 5) := by
  have hk := primer2_koeficient hy h4 he
  refine ⟨by rw [h4]; exact primer2_tocka, fun _ _ => elipsa_implicitno, hk, fun x t => ⟨?_, primer2_tangenta x t⟩⟩
  rw [h4, hk.1, hk.2.1, hk.2.2]
example : True :=
  have w := elipsa_lok.choose_spec.choose_spec
  (fun _ => trivial) (primer2 (hy := w.1) (h4 := w.2.1) (he := w.2.2))

/-- RACUN: tangenta y = −4/5 x + 5 ima z elipso skupno le točko x = 4.
pomozno -/
theorem primer2_dotik (x : ℝ) : x ^ 2 / 25 + (-4 / 5 * x + 5) ^ 2 / 9 = 1 ↔ x = 4 :=
  ⟨fun h => nic (by nlinarith), by rintro rfl; norm_num⟩

/-- Primer 2, odgovor: tangenta y(4) + y'(4)(x − 4) na elipso v T je y = −0,8x + 5; z elipso ima skupno le točko T.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer2-odgovor
besedilo: »tangenta na lečo v $T$ je $y = -0{,}8x + 5$« -/
theorem primer2_odgovor {y : ℝ → ℝ} {y' : ℝ} (hy : HasDerivAt y y' 4) (h4 : y 4 = 1.8)
    (he : ∀ᶠ x in 𝓝 (4:ℝ), x ^ 2 / 25 + y x ^ 2 / 9 = 1) (x : ℝ) :
    y 4 + y' * (x - 4) = -0.8 * x + 5 ∧ (x ^ 2 / 25 + (-0.8 * x + 5) ^ 2 / 9 = 1 ↔ x = 4) := by
  obtain ⟨h1, h2, h3⟩ := primer2_koeficient hy h4 he
  refine ⟨by rw [h1, h2, h3, h4]; ring, ?_⟩
  rw [← primer2_dotik x]; norm_num
example : True :=
  have w := elipsa_lok.choose_spec.choose_spec
  (fun _ => trivial) (primer2_odgovor (hy := w.1) (h4 := w.2.1) (he := w.2.2) (x := 0))

/-- Primer 3, obrazec: na krožnici x² + y² = r² je za implicitno podano y z y(x₀) ≠ 0 y' = −x/y, zato je smerni koeficient enak k natanko tedaj, ko je −x₀/y(x₀) = k.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-obrazec
besedilo: »$y' = -\dfrac{x}{y}$ za krožnico $x^2 + y^2 = r^2$; pogoj $-\dfrac{x}{y} = k$« -/
theorem primer3_obrazec {y : ℝ → ℝ} {x₀ y' r : ℝ} (hy : HasDerivAt y y' x₀)
    (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 + y x ^ 2 = r ^ 2) (h0 : y x₀ ≠ 0) (k : ℝ) : y' = -(x₀ / y x₀) ∧ (y' = k ↔ -(x₀ / y x₀) = k) := by
  have h : y' = -(x₀ / y x₀) := hy.deriv ▸ krog_formula hy.differentiableAt he h0
  exact ⟨h, by rw [h]⟩
example : True :=
  have w := (krog_lok 15 (-20) (C := 25 ^ 2) (by norm_num) (by norm_num)).choose_spec.choose_spec
  (fun _ => trivial) (primer3_obrazec (hy := w.1) (he := w.2.2) (h0 := by rw [w.2.1]; norm_num) (k := 3 / 4))

/-- Primer 3, korak 2: za y ≠ 0 je −x/y = 3/4 natanko tedaj, ko je y = −4/3 x.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-pogoj
besedilo: »Pogoj: $-\frac{x}{y} = \frac{3}{4}$, zato $y = -\frac{4}{3}x$.« -/
theorem primer3_pogoj (x y : ℝ) (hy : y ≠ 0) : -(x / y) = 3 / 4 ↔ y = -(4 / 3) * x := by
  rw [← neg_div, div_eq_iff hy]; constructor <;> intro h <;> linarith
example := primer3_pogoj 15 (-20) (by norm_num)

/-- Primer 3, koraki 2–4: točke krožnice x² + y² = 625 (y ≠ 0) s smernim koeficientom −x/y = 3/4 so
natanko (15, −20) in (−15, 20).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-tocki
besedilo: »Pogoj: $-\frac{x}{y} = \frac{3}{4}$, zato $y = -\frac{4}{3}x$. 3. Vstavimo v krožnico: $x^2 + \frac{16}{9}x^2 = 625$, torej $\frac{25}{9}x^2 = 625$ in $x^2 = 225$. 4. Dobimo $x = 15$, $y = -20$ ali $x = -15$, $y = 20$.« -/
theorem primer3_tocki (x y : ℝ) :
    (x ^ 2 + y ^ 2 = 625 ∧ y ≠ 0 ∧ -x / y = 3 / 4) ↔ (x = 15 ∧ y = -20) ∨ (x = -15 ∧ y = 20) := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    obtain rfl : y = -4 / 3 * x := by field_simp at h3; linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (show x ^ 2 = 15 ^ 2 by linarith) with rfl | rfl <;> norm_num
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Primer 3, korak 3 (RACUN): x² + (−4/3 x)² = x² + 16/9 x² = 25/9 x², enako 625 natanko pri x = ±15.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-enacba
besedilo: »Vstavimo v krožnico: $x^2 + \frac{16}{9}x^2 = 625$, torej $\frac{25}{9}x^2 = 625$ in $x^2 = 225$. 4. Dobimo $x = 15$, $y = -20$ ali $x = -15$, $y = 20$.« -/
theorem primer3_enacba (x : ℝ) :
    x ^ 2 + (-4 * x / 3) ^ 2 = x ^ 2 + 16 / 9 * x ^ 2 ∧ x ^ 2 + 16 / 9 * x ^ 2 = 25 / 9 * x ^ 2 ∧
    (x ^ 2 + (-4 * x / 3) ^ 2 = 625 ↔ x = -15 ∨ x = 15) := by
  refine ⟨by ring, by ring, ?_⟩
  rw [or_comm, ← sq_eq_sq_iff_eq_or_eq_neg]; constructor <;> intro h <;> linarith

/-- Primer 3, korak 3: z y = −4/3 x je enačba krožnice x² + 16/9 x² = 625, torej 25/9 x² = 625 in x² = 225.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-kvadrat
besedilo: »Vstavimo v krožnico: $x^2 + \frac{16}{9}x^2 = 625$, torej $\frac{25}{9}x^2 = 625$ in $x^2 = 225$.« -/
theorem primer3_kvadrat (x : ℝ) : (x ^ 2 + (-(4 / 3) * x) ^ 2 = 625 ↔ x ^ 2 + 16 / 9 * x ^ 2 = 625) ∧
    (x ^ 2 + 16 / 9 * x ^ 2 = 625 ↔ 25 / 9 * x ^ 2 = 625) ∧ (25 / 9 * x ^ 2 = 625 ↔ x ^ 2 = 225) := by
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 3, korak 4: x² = 225 in y = −4/3 x dasta natanko (15, −20) in (−15, 20).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-resitvi
besedilo: »Dobimo $x = 15$, $y = -20$ ali $x = -15$, $y = 20$.« -/
theorem primer3_resitvi (x y : ℝ) : (x ^ 2 = 225 ∧ y = -(4 / 3) * x) ↔ (x = 15 ∧ y = -20) ∨ (x = -15 ∧ y = 20) := by
  constructor
  · rintro ⟨h1, rfl⟩
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (h1.trans (by norm_num : (225:ℝ) = 15 ^ 2)) with rfl | rfl <;> norm_num
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Primer 3, korak 5: premica z naklonom 3/4 skozi (15, −20) je y = 3/4 x − 125/4, skozi (−15, 20) y = 3/4 x + 125/4; vsaka ima s krožnico le to skupno točko.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-premici
besedilo: »Tangenti: skozi $(15, -20)$ je $y = \frac{3}{4}x - \frac{125}{4}$, skozi $(-15, 20)$ je $y = \frac{3}{4}x + \frac{125}{4}$.« -/
theorem primer3_premici (x y : ℝ) : (y - (-20) = 3 / 4 * (x - 15) ↔ y = 3 / 4 * x - 125 / 4) ∧
    (y - 20 = 3 / 4 * (x - (-15)) ↔ y = 3 / 4 * x + 125 / 4) ∧
    ∀ x : ℝ, (x ^ 2 + (3 / 4 * x - 125 / 4) ^ 2 = 625 ↔ x = 15) ∧ (x ^ 2 + (3 / 4 * x + 125 / 4) ^ 2 = 625 ↔ x = -15) := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, fun x =>
    ⟨⟨fun h => ?_, by rintro rfl; norm_num⟩, ⟨fun h => ?_, by rintro rfl; norm_num⟩⟩⟩
  · linarith [pow_eq_zero_iff two_ne_zero |>.mp (show (x - 15) ^ 2 = 0 by nlinarith)]
  · linarith [pow_eq_zero_iff two_ne_zero |>.mp (show (x + 15) ^ 2 = 0 by nlinarith)]

/-- Primer 3, korak 6: premica y = 3/4 x − 125/4 ima v x = 15 vrednost (45 − 125)/4 = −20.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-preizkus
besedilo: »Preizkus: $\frac{3}{4} \cdot 15 - \frac{125}{4} = \frac{45 - 125}{4} = -20$.« -/
theorem primer3_preizkus : (3:ℝ) / 4 * 15 - 125 / 4 = (45 - 125) / 4 ∧ ((45:ℝ) - 125) / 4 = -20 := by norm_num

/-- Primer 3, koraka 5–6: tangenti y = 3/4 x − 125/4 skozi (15, −20) in y = 3/4 x + 125/4 skozi
(−15, 20); preizkus 3/4 · 15 − 125/4 = (45 − 125)/4 = −20. Drugače (avto v krožišču):
y' = −15/(−20) = 3/4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer3-tangenti
besedilo: »Tangenti: skozi $(15, -20)$ je $y = \frac{3}{4}x - \frac{125}{4}$, skozi $(-15, 20)$ je $y = \frac{3}{4}x + \frac{125}{4}$. 6. Preizkus: $\frac{3}{4} \cdot 15 - \frac{125}{4} = \frac{45 - 125}{4} = -20$.« -/
theorem primer3_tangenti :
    (3:ℝ) / 4 * 15 - 125 / 4 = (45 - 125) / 4 ∧ ((45:ℝ) - 125) / 4 = -20 ∧
    (3:ℝ) / 4 * (-15) + 125 / 4 = 20 ∧ -(15:ℝ) / (-20) = 3 / 4 ∧ -(-15:ℝ) / 20 = 3 / 4 := by
  norm_num

/-- RACUN: tangenta y = 3/4 x − 125/4 ima s krožnico x² + y² = 625 skupno le točko x = 15.
pomozno -/
theorem primer3_dotik (x : ℝ) : x ^ 2 + (3 / 4 * x - 125 / 4) ^ 2 = 625 ↔ x = 15 :=
  ⟨fun h => nic (by nlinarith), by rintro rfl; norm_num⟩

/-- Primer 4, obrazec: (xy)' = 1 · y + x · y' in (y²)' = 2y y', če je y funkcija x.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer4-obrazec
besedilo: »$(xy)' = 1 \cdot y + x \cdot y'$ (pravilo za odvod produkta), $(y^2)' = 2y\,y'$.« -/
theorem primer4_obrazec {y : ℝ → ℝ} {x₀ y' : ℝ} (hy : HasDerivAt y y' x₀) :
    HasDerivAt (fun x => x * y x) (1 * y x₀ + x₀ * y') x₀ ∧ HasDerivAt (fun x => y x ^ 2) (2 * y x₀ * y') x₀ :=
  ⟨(hasDerivAt_id' x₀).mul hy, (clen_y_kvadrat hy).1⟩
example := primer4_obrazec (hasDerivAt_sin 0)

/-- Primer 4, korak 1: T(1, 2) leži na krivulji x² + xy + y² = 7.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer4-tocka
besedilo: »Preverimo točko: $1 + 2 + 4 = 7$.« -/
theorem primer4_tocka : (1:ℝ) ^ 2 + 1 * 2 + 2 ^ 2 = 1 + 2 + 4 ∧ (1:ℝ) + 2 + 4 = 7 := by norm_num

/-- Primer 4 (višja raven): če je y odvedljiva v x₀ in blizu x₀ velja x² + xy + y² = 7, je
2x + y + x y' + 2y y' = 0, torej y'(x + 2y) = −(2x + y) in za x + 2y ≠ 0 y' = −(2x + y)/(x + 2y).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer4-implicitno
besedilo: »Odvajamo: $2x + y + x\,y' + 2y\,y' = 0$. 3. Izrazimo: $y'(x + 2y) = -(2x + y)$, torej $y' = -\frac{2x + y}{x + 2y}$ (za $x + 2y \ne 0$).« -/
theorem primer4_implicitno {y : ℝ → ℝ} {x₀ y' : ℝ} (hy : HasDerivAt y y' x₀)
    (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 + x * y x + y x ^ 2 = 7) :
    2 * x₀ + y x₀ + x₀ * y' + 2 * y x₀ * y' = 0 ∧ y' * (x₀ + 2 * y x₀) = -(2 * x₀ + y x₀) ∧
    (x₀ + 2 * y x₀ ≠ 0 → y' = -(2 * x₀ + y x₀) / (x₀ + 2 * y x₀)) := by
  have h1 : HasDerivAt (fun x => x ^ 2 + x * y x + y x ^ 2)
      (2 * x₀ + y x₀ + x₀ * y' + 2 * y x₀ * y') x₀ :=
    (((hasDerivAt_pow 2 x₀).add ((hasDerivAt_id' x₀).mul hy)).add (hy.pow 2)).congr_deriv
      (by push_cast; ring)
  have e := h1.unique ((hasDerivAt_const x₀ (7:ℝ)).congr_of_eventuallyEq he)
  have e2 : y' * (x₀ + 2 * y x₀) = -(2 * x₀ + y x₀) := by linarith
  exact ⟨e, e2, fun hne => by field_simp; linarith⟩

/-- Pomožna trditev: y = (−x + √(28 − 3x²))/2 je blizu x = 1 implicitno podana z x² + xy + y² = 7, y(1) = 2.
pomozno -/
theorem krivulja7_lok : ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' 1 ∧ y 1 = 2 ∧ ∀ᶠ x in 𝓝 (1:ℝ), x ^ 2 + x * y x + y x ^ 2 = 7 := by
  have hd : DifferentiableAt ℝ (fun x : ℝ => (-x + √(28 - 3 * x ^ 2)) / 2) 1 :=
    ((differentiableAt_id.neg.add
      ((by fun_prop : DifferentiableAt ℝ (fun x : ℝ => 28 - 3 * x ^ 2) 1).sqrt (by norm_num))).div_const 2)
  refine ⟨_, _, hd.hasDerivAt, ?_, ?_⟩
  · rw [show (28:ℝ) - 3 * 1 ^ 2 = 5 ^ 2 by norm_num, sqrt_sq (by norm_num)]; norm_num
  · filter_upwards [Ioo_mem_nhds (show (0:ℝ) < 1 by norm_num) (show (1:ℝ) < 2 by norm_num)] with x hx
    have hs := sq_sqrt (show (0:ℝ) ≤ 28 - 3 * x ^ 2 by nlinarith [hx.1, hx.2])
    nlinarith [hs]

/-- Primer 4, korak 2: odvod leve strani je 2x + y + x y' + 2y y', odvod desne 0, zato sta enaka.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer4-odvajanje
besedilo: »Odvajamo: $2x + y + x\,y' + 2y\,y' = 0$.« -/
theorem primer4_odvajanje {y : ℝ → ℝ} {x₀ y' : ℝ} (hy : HasDerivAt y y' x₀) (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 + x * y x + y x ^ 2 = 7) :
    HasDerivAt (fun x => x ^ 2 + x * y x + y x ^ 2) (2 * x₀ + y x₀ + x₀ * y' + 2 * y x₀ * y') x₀ ∧
    2 * x₀ + y x₀ + x₀ * y' + 2 * y x₀ * y' = 0 :=
  ⟨(((hasDerivAt_pow 2 x₀).add ((hasDerivAt_id' x₀).mul hy)).add (hy.pow 2)).congr_deriv (by push_cast; ring),
    (primer4_implicitno hy he).1⟩
example : True :=
  have w := krivulja7_lok.choose_spec.choose_spec
  (fun _ => trivial) (primer4_odvajanje (hy := w.1) (he := w.2.2))

/-- Primer 4, korak 3: 2x + y + x y' + 2y y' = 0 je enakovredno y'(x + 2y) = −(2x + y), za x + 2y ≠ 0 pa y' = −(2x + y)/(x + 2y).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer4-izrazi
besedilo: »Izrazimo: $y'(x + 2y) = -(2x + y)$, torej $y' = -\frac{2x + y}{x + 2y}$ (za $x + 2y \ne 0$).« -/
theorem primer4_izrazi (x y y' : ℝ) : (2 * x + y + x * y' + 2 * y * y' = 0 ↔ y' * (x + 2 * y) = -(2 * x + y)) ∧
    (x + 2 * y ≠ 0 → (y' * (x + 2 * y) = -(2 * x + y) ↔ y' = -((2 * x + y) / (x + 2 * y)))) := by
  refine ⟨by constructor <;> intro h <;> linarith, fun h => ?_⟩
  rw [← neg_div, eq_div_iff h]
example := (primer4_izrazi 1 2 (-0.8)).2 (by norm_num)

/-- Primer 4: T(1, 2) leži na krivulji (1 + 2 + 4 = 7), k = −(2 + 2)/(1 + 4) = −4/5 = −0,8, tangenta
y − 2 = −0,8(x − 1) je y = −0,8x + 2,8.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#primer4
besedilo: »$k = -\frac{2 + 2}{1 + 4} = -\frac{4}{5} = -0{,}8$. Tangenta: $y - 2 = -0{,}8(x - 1)$, torej $y = -0{,}8x + 2{,}8$.« -/
theorem primer4 (x y : ℝ) :
    (1:ℝ) ^ 2 + 1 * 2 + 2 ^ 2 = 1 + 2 + 4 ∧ (1:ℝ) + 2 + 4 = 7 ∧
    -((2:ℝ) * 1 + 2) / (1 + 2 * 2) = -(2 + 2) / (1 + 4) ∧ -((2:ℝ) + 2) / (1 + 4) = -4 / 5 ∧
    (-4:ℝ) / 5 = -0.8 ∧ (y - 2 = -0.8 * (x - 1) ↔ y = -0.8 * x + 2.8) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- RACUN: tangenta y = −4/5 x + 14/5 ima s krivuljo x² + xy + y² = 7 skupno le točko x = 1.
pomozno -/
theorem primer4_dotik (x : ℝ) :
    x ^ 2 + x * (-4 / 5 * x + 14 / 5) + (-4 / 5 * x + 14 / 5) ^ 2 = 7 ↔ x = 1 :=
  ⟨fun h => nic (by nlinarith), by rintro rfl; norm_num⟩

/-! ## Pogoste napake, Povzetek, Ponovitev -/

/-- Pogoste napake 2: povprečje naklonov (−1 + 1)/2 = 0 ni odvod |x| v 0; splošno: če sta smerna koeficienta z leve in z desne različna, odvoda ni.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#napaka-povprecje
besedilo: »Pri $|x|$ v $0$ kdo izračuna $\frac{-1 + 1}{2} = 0$ in reče, da je tangenta vodoravna. Odvod ni povprečje smeri; ko sta smeri različni, ga ni.« -/
theorem napaka_povprecje : ((-1:ℝ) + 1) / 2 = 0 ∧ ¬ HasDerivAt (fun x : ℝ => |x|) 0 0 ∧
    ∀ (f : ℝ → ℝ) (a l d : ℝ), HasDerivWithinAt f l (Iic a) a → HasDerivWithinAt f d (Ici a) a → l ≠ d → ¬ DifferentiableAt ℝ f a := by
  refine ⟨by norm_num, fun h => abs_v_nic.2.2 h.differentiableAt, fun f a l d h1 h2 hne hd => hne ?_⟩
  exact ((uniqueDiffWithinAt_Iic a).eq_deriv _ h1 hd.hasDerivAt.hasDerivWithinAt).trans
    ((uniqueDiffWithinAt_Ici a).eq_deriv _ hd.hasDerivAt.hasDerivWithinAt h2)
example := napaka_povprecje.2.2 konc 2 4 (-4) konc_strani.1 konc_strani.2 (by norm_num)

/-- Pogoste napake 4: (g(x)²)' = 2g(x) g'(x); brez faktorja g'(x) izraz ni odvod (g(x) = 2x v 1: 8, ne 4).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#napaka-notranji-odvod
besedilo: »Iz $y^2$ nastane $2y$ namesto $2y\,y'$. Ker je $y$ funkcija od $x$, odvajaš po verižnem pravilu, tako kot $(g(x)^2)' = 2g(x)\,g'(x)$.« -/
theorem napaka_notranji_odvod : (∀ (g : ℝ → ℝ) (x : ℝ), DifferentiableAt ℝ g x → deriv (fun x => g x ^ 2) x = 2 * g x * deriv g x) ∧
    deriv (fun x : ℝ => (2 * x) ^ 2) 1 = 8 ∧ (2:ℝ) * (2 * 1) ≠ 8 := by
  refine ⟨fun g x hg => (clen_y_kvadrat hg.hasDerivAt).1.deriv, ?_, by norm_num⟩
  exact (clen_y_kvadrat ((hasDerivAt_id' (1:ℝ)).const_mul 2)).1.deriv.trans (by norm_num)
example := napaka_notranji_odvod.1 sin 0 differentiableAt_sin

/-- Pogoste napake 5: odvod konstante 25 je 0 in ne 25; če točko (3, 4) vstaviš pred odvajanjem, dobiš 25 = 25.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#napaka-konstanta
besedilo: »Pri $x^2 + y^2 = 25$ nekdo pusti desno stran $25$. Odvod konstante je $0$. Prav tako ne vstavljaj točke pred odvajanjem: dobiš $25 = 25$« -/
theorem napaka_konstanta : (∀ x : ℝ, deriv (fun _ : ℝ => (25:ℝ)) x = 0) ∧ (0:ℝ) ≠ 25 ∧ (3:ℝ) ^ 2 + 4 ^ 2 = 25 :=
  ⟨fun _ => (hasDerivAt_const _ _).deriv, by norm_num, by norm_num⟩

/-- Povzetek: vogal |x|, ost ∛(x²) in navpična tangenta ∛x v 0 ter vsaka točka nezveznosti so točke, kjer odvoda ni.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#povzetek-znaki
besedilo: »Na grafu $f$ ni odvedljiva v vogalu ($|x|$), osti ($\sqrt[3]{x^2}$), pri navpični tangenti ($\sqrt[3]{x}$) in v točki nezveznosti.« -/
theorem povzetek_znaki : ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 ∧ ¬ DifferentiableAt ℝ (fun x => koren3 (x ^ 2)) 0 ∧
    ¬ DifferentiableAt ℝ koren3 0 ∧ ∀ (f : ℝ → ℝ) (a : ℝ), ¬ ContinuousAt f a → ¬ DifferentiableAt ℝ f a :=
  ⟨abs_v_nic.2.2, ost.2.2, navpicna_tangenta.2, fun _ _ => nezvezna_ni_odvedljiva⟩
example := povzetek_znaki.2.2.2 (fun x : ℝ => if x ≤ 0 then 0 else 1) 0
  (ni_zvezna_skok (k := fun _ => 1) one_pos (fun t h _ => ite_eq_right (not_le.mpr h)) continuousAt_const (by simp))

/-- Povzetek: (y²)' = 2y y' kot enakost funkcij (y odvedljiva).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#povzetek-y-kvadrat
besedilo: »$$(y^2)' = 2y\,y'$$« -/
theorem povzetek_y_kvadrat {y : ℝ → ℝ} (hy : Differentiable ℝ y) : deriv (fun x => y x ^ 2) = fun x => 2 * y x * deriv y x :=
  funext fun x => (clen_y_kvadrat (hy x).hasDerivAt).1.deriv
example := povzetek_y_kvadrat differentiable_sin

/-- Povzetek: (xy)' = y + x y' kot enakost funkcij (y odvedljiva).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#povzetek-xy
besedilo: »$$(xy)' = y + x\,y'$$« -/
theorem povzetek_xy {y : ℝ → ℝ} (hy : Differentiable ℝ y) : deriv (fun x => x * y x) = fun x => y x + x * deriv y x :=
  funext fun x => (primer4_obrazec (hy x).hasDerivAt).1.deriv.trans (by rw [one_mul])
example := povzetek_xy differentiable_sin

/-- Povzetek: x² + y² = r² (r ≥ 0) je krožnica: točke, ki so od izhodišča oddaljene r.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#povzetek-kroznica
besedilo: »**Krožnica** $x^2 + y^2 = r^2$:« -/
theorem povzetek_kroznica (x y r : ℝ) (hr : 0 ≤ r) : dist !₂[x, y] !₂[0, 0] = r ↔ x ^ 2 + y ^ 2 = r ^ 2 := by
  rw [EuclideanSpace.dist_eq, sqrt_eq_iff_eq_sq (by positivity) hr]
  simp [Real.dist_eq, sq_abs]
example := povzetek_kroznica 3 4 5 (by norm_num)

/-- Povzetek: v točki (x₀, 0) krožnice x² + y² = r² (x₀² = r², x₀ ≠ 0) ima premica x = x₀ s krožnico eno samo skupno točko, vsaka nenavpična premica skozi točko pa
krožnico seka še drugje: tangenta je navpična. Odvedljive implicitne funkcije skozi točko ni.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#povzetek-navpicna
besedilo: »Pri $y = 0$ je tangenta navpična.« -/
theorem povzetek_navpicna (x₀ r : ℝ) (h : x₀ ^ 2 = r ^ 2) (h0 : x₀ ≠ 0) : (∀ y : ℝ, x₀ ^ 2 + y ^ 2 = r ^ 2 ↔ y = 0) ∧
    (∀ m : ℝ, ∃ x : ℝ, x ≠ x₀ ∧ x ^ 2 + (m * (x - x₀)) ^ 2 = r ^ 2) ∧
    ¬ ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' x₀ ∧ y x₀ = 0 ∧ ∀ᶠ x in 𝓝 x₀, x ^ 2 + y x ^ 2 = r ^ 2 := by
  refine ⟨fun y => ⟨fun e => pow_eq_zero_iff two_ne_zero |>.mp (by linarith), by rintro rfl; linarith⟩,
    fun m => ⟨x₀ * (m ^ 2 - 1) / (m ^ 2 + 1), fun e => ?_, ?_⟩, fun ⟨y, y', hy, hy0, he⟩ => ?_⟩
  · have hm : m ^ 2 + 1 ≠ 0 := by positivity
    rw [div_eq_iff hm] at e
    exact h0 (by linarith)
  · have hm : m ^ 2 + 1 ≠ 0 := by positivity
    rw [← h]; field_simp; ring
  · have := (krog_implicitno hy he).1
    rw [hy0] at this; exact h0 (by linarith)
example := povzetek_navpicna 5 5 rfl (by norm_num)

/-- Ponovitev: odvod je limita diferenčnega količnika pri h → 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#ponovitev-definicija
besedilo: »f'(a) = \lim\limits_{h \to 0} \frac{f(a + h) - f(a)}{h}« -/
theorem ponovitev_definicija {f : ℝ → ℝ} {a : ℝ} (hf : DifferentiableAt ℝ f a) :
    deriv f a = limUnder (𝓝[≠] 0) fun h => (f (a + h) - f a) / h :=
  ((odvod_kot_limita _ _ _).mp hf.hasDerivAt).limUnder_eq.symm
example := ponovitev_definicija (a := 0) differentiableAt_sin

/-- Ponovitev: odvedljiva ⇒ zvezna za vsako funkcijo in točko; obrat ne velja, protiprimer je |x| v 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#ponovitev-zvezna
besedilo: »odvedljiva $\Rightarrow$ zvezna, obrat ne velja: $|x|$« -/
theorem ponovitev_zvezna : (∀ (f : ℝ → ℝ) (a : ℝ), DifferentiableAt ℝ f a → ContinuousAt f a) ∧
    ¬ ∀ (f : ℝ → ℝ) (a : ℝ), ContinuousAt f a → DifferentiableAt ℝ f a :=
  ⟨fun _ _ h => h.continuousAt, fun h => obrat_ne_velja.2 (h _ 0 obrat_ne_velja.1)⟩
example := ponovitev_zvezna.1 sin 0 differentiableAt_sin

/-- Ponovitev: (y²)' = 2y y' in (xy)' = y + x y' v točki, kjer je y odvedljiva.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#ponovitev-pravili
besedilo: »$(y^2)' = 2y\,y'$, $(xy)' = y + x\,y'$« -/
theorem ponovitev_pravili {y : ℝ → ℝ} {x : ℝ} (hy : DifferentiableAt ℝ y x) :
    deriv (fun x => y x ^ 2) x = 2 * y x * deriv y x ∧ deriv (fun x => x * y x) x = y x + x * deriv y x :=
  ⟨(clen_y_kvadrat hy.hasDerivAt).1.deriv,
    (primer4_obrazec hy.hasDerivAt).1.deriv.trans (by rw [one_mul])⟩
example := ponovitev_pravili (x := 0) differentiableAt_sin

/-- Pazi na: (y²)' = 2y y' in ne 2y (y = x² v 1: 4, ne 2); odvod konstante je 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#pazi-y-kvadrat
besedilo: »$(y^2)' = 2y\,y'$, ne $2y$; odvod konstante je $0$« -/
theorem pazi_y_kvadrat : (∀ (y : ℝ → ℝ) (x : ℝ), DifferentiableAt ℝ y x → deriv (fun x => y x ^ 2) x = 2 * y x * deriv y x) ∧
    deriv (fun x : ℝ => (x ^ 2) ^ 2) 1 ≠ 2 * 1 ^ 2 ∧ ∀ C x : ℝ, deriv (fun _ : ℝ => C) x = 0 := by
  refine ⟨napaka_notranji_odvod.1, ?_, fun _ _ => (hasDerivAt_const _ _).deriv⟩
  rw [(clen_y_kvadrat kvadrat_v_1).1.deriv]; norm_num
example := pazi_y_kvadrat.1 sin 0 differentiableAt_sin

/-! ## Za maturo -/

/-- Naloga 1, korak 1: predpis |x + 1| + |x − 2| po intervalih: −2x + 1 za x < −1, 3 za −1 ≤ x ≤ 2,
2x − 1 za x > 2.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura1-predpis
besedilo: »Predpis po intervalih: za $x < -1$ je $f(x) = -(x + 1) - (x - 2) = -2x + 1$, za $-1 \le x \le 2$ je $f(x) = (x + 1) - (x - 2) = 3$, za $x > 2$ je $f(x) = (x + 1) + (x - 2) = 2x - 1$.« -/
theorem matura1_predpis (x : ℝ) :
    (x < -1 → |x + 1| + |x - 2| = -(x + 1) - (x - 2) ∧ -(x + 1) - (x - 2) = -2 * x + 1) ∧
    (-1 ≤ x → x ≤ 2 → |x + 1| + |x - 2| = (x + 1) - (x - 2) ∧ (x + 1) - (x - 2) = 3) ∧
    (2 < x → |x + 1| + |x - 2| = (x + 1) + (x - 2) ∧ (x + 1) + (x - 2) = 2 * x - 1) := by
  refine ⟨fun h => ⟨?_, by ring⟩, fun h1 h2 => ⟨?_, by ring⟩, fun h => ⟨?_, by ring⟩⟩
  · rw [abs_of_neg (by linarith), abs_of_neg (by linarith)]; ring
  · rw [abs_of_nonneg (by linarith), abs_of_nonpos (by linarith)]; ring
  · rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]
example := And.intro ((matura1_predpis (-2)).1 (by norm_num))
  (And.intro ((matura1_predpis 0).2.1 (by norm_num) (by norm_num)) ((matura1_predpis 3).2.2 (by norm_num)))

/-- Naloga 1, korak 2 (RACUN): f(−2) = 5, f(−1) = 3, f(3) = 5.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura1-vrednosti
besedilo: »Graf je lomljena črta: premica s smernim koeficientom $-2$ (na primer skozi $(-2, 5)$) se v točki $(-1, 3)$ nadaljuje v vodoravno daljico do točke $(2, 3)$, ta pa v premico s smernim koeficientom $2$ (na primer skozi $(3, 5)$).« -/
theorem matura1_vrednosti :
    |(-2:ℝ) + 1| + |(-2:ℝ) - 2| = 5 ∧ |(-1:ℝ) + 1| + |(-1:ℝ) - 2| = 3 ∧
    |(3:ℝ) + 1| + |(3:ℝ) - 2| = 5 := by
  norm_num [abs_of_neg, abs_of_pos]

/-- Pomožna trditev: smerna koeficienta |x + 1| + |x − 2| v −1 sta −2 in 0, v 2 pa 0 in 2.
pomozno -/
theorem matura1_strani :
    (HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) (-2) (Iic (-1)) (-1) ∧
      HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) 0 (Ici (-1)) (-1)) ∧
    (HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) 0 (Iic 2) 2 ∧
      HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) 2 (Ici 2) 2) := by
  constructor
  · refine strani (g := fun t => -2 * t + 1) (k := fun _ => 3) one_pos (fun t _ h => ?_) (fun t h h2 => ?_)
      ((((hasDerivAt_id' _).const_mul (-2)).add_const 1).congr_deriv (by ring)) (hasDerivAt_const _ _)
    · rw [abs_of_nonpos (by linarith), abs_of_neg (by linarith)]; ring
    · rw [abs_of_nonneg (by linarith), abs_of_neg (by linarith)]; ring
  · refine strani (g := fun _ => 3) (k := fun t => 2 * t - 1) one_pos (fun t h1 h => ?_) (fun t h _ => ?_)
      (hasDerivAt_const _ _) ((((hasDerivAt_id' _).const_mul 2).sub_const 1).congr_deriv (by ring))
    · rw [abs_of_pos (by linarith), abs_of_nonpos (by linarith)]; ring
    · rw [abs_of_pos (by linarith), abs_of_nonneg (by linarith)]; ring

/-- Naloga 1, koraka 3–4: f(x) = |x + 1| + |x − 2| je odvedljiva natanko v x ≠ −1, 2 (v x = −1 se smerni
koeficient spremeni z −2 na 0, v x = 2 z 0 na 2).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura1
besedilo: »V točkah $(-1, 3)$ in $(2, 3)$ ima graf vogal: v $x = -1$ se smerni koeficient spremeni z $-2$ na $0$, v $x = 2$ pa z $0$ na $2$. Tam tangente ni in odvod ne obstaja; drugod je graf del premice in odvod obstaja. 4. Odgovor: $f$ ni odvedljiva v točkah $x = -1$ in $x = 2$, kjer ima graf vogal.« -/
theorem matura1 (x : ℝ) :
    DifferentiableAt ℝ (fun x : ℝ => |x + 1| + |x - 2|) x ↔ x ≠ -1 ∧ x ≠ 2 := by
  obtain ⟨⟨a1, a2⟩, b1, b2⟩ := matura1_strani
  refine ⟨fun hd => ⟨?_, ?_⟩, fun ⟨h1, h2⟩ => ?_⟩
  · rintro rfl; exact napaka_povprecje.2.2 _ _ _ _ a1 a2 (by norm_num) hd
  · rintro rfl; exact napaka_povprecje.2.2 _ _ _ _ b1 b2 (by norm_num) hd
  · exact ((by fun_prop : DifferentiableAt ℝ (fun x : ℝ => x + 1) x).abs fun h => h1 (by linarith)).add
      ((by fun_prop : DifferentiableAt ℝ (fun x : ℝ => x - 2) x).abs fun h => h2 (by linarith))

/-- Naloga 1, korak 3: f(−1) = f(2) = 3; smerna koeficienta z leve in z desne sta v −1 −2 in 0, v 2 pa 0 in 2, odvoda tam ni; v okolici vsake druge točke je f enaka premici kx + n in odvod obstaja.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura1-vogala
besedilo: »V točkah $(-1, 3)$ in $(2, 3)$ ima graf vogal: v $x = -1$ se smerni koeficient spremeni z $-2$ na $0$, v $x = 2$ pa z $0$ na $2$. Tam tangente ni in odvod ne obstaja; drugod je graf del premice in odvod obstaja.« -/
theorem matura1_vogala : (|(-1:ℝ) + 1| + |(-1:ℝ) - 2| = 3 ∧ |(2:ℝ) + 1| + |(2:ℝ) - 2| = 3) ∧
    (HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) (-2) (Iic (-1)) (-1) ∧
      HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) 0 (Ici (-1)) (-1)) ∧
    (HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) 0 (Iic 2) 2 ∧ HasDerivWithinAt (fun x : ℝ => |x + 1| + |x - 2|) 2 (Ici 2) 2) ∧
    ¬ DifferentiableAt ℝ (fun x : ℝ => |x + 1| + |x - 2|) (-1) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x + 1| + |x - 2|) 2 ∧
    ∀ x : ℝ, x ≠ -1 → x ≠ 2 → DifferentiableAt ℝ (fun x : ℝ => |x + 1| + |x - 2|) x ∧
      ∃ k n : ℝ, ∀ᶠ t in 𝓝 x, |t + 1| + |t - 2| = k * t + n := by
  refine ⟨by norm_num [abs_of_neg], matura1_strani.1, matura1_strani.2, fun h => ((matura1 _).mp h).1 rfl,
    fun h => ((matura1 _).mp h).2 rfl, fun x h1 h2 => ⟨(matura1 x).mpr ⟨h1, h2⟩, ?_⟩⟩
  rcases lt_or_gt_of_ne h1 with h | h
  · exact ⟨-2, 1, by filter_upwards [Iio_mem_nhds h] with t (ht : t < -1); linarith [((matura1_predpis t).1 ht).1]⟩
  rcases lt_or_gt_of_ne h2 with g | g
  · exact ⟨0, 3, by filter_upwards [Ioo_mem_nhds h g] with t ht; linarith [((matura1_predpis t).2.1 ht.1.le ht.2.le).1]⟩
  · exact ⟨2, -1, by filter_upwards [Ioi_mem_nhds g] with t (ht : 2 < t); linarith [((matura1_predpis t).2.2 ht).1]⟩
example := matura1_vogala.2.2.2.2.2 0 (by norm_num) (by norm_num)

/-- Naloga 1, odgovor: množica točk, v katerih f ni odvedljiva, je {−1, 2}.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura1-odgovor
besedilo: »Odgovor: $f$ ni odvedljiva v točkah $x = -1$ in $x = 2$, kjer ima graf vogal.« -/
theorem matura1_odgovor : {x : ℝ | ¬ DifferentiableAt ℝ (fun x : ℝ => |x + 1| + |x - 2|) x} = {-1, 2} := by
  ext x
  rw [mem_ofPred_eq, matura1 x, mem_insert_iff, mem_singleton_iff]; tauto

/-- Naloga 2 a): (x + 1)|x − 1| = (x + 1)(x − 1) = x² − 1 za x ≥ 1 in (x + 1)(1 − x) = 1 − x² za x < 1.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2a
besedilo: »a) Za $x \ge 1$ je $\lvert x - 1 \rvert = x - 1$ in $f(x) = x^2 - 1$. Za $x < 1$ je $\lvert x - 1 \rvert = 1 - x$ in $f(x) = 1 - x^2$.« -/
theorem matura2a (x : ℝ) :
    (1 ≤ x → (x + 1) * |x - 1| = (x + 1) * (x - 1) ∧ (x + 1) * (x - 1) = x ^ 2 - 1) ∧
    (x < 1 → (x + 1) * |x - 1| = (x + 1) * (1 - x) ∧ (x + 1) * (1 - x) = 1 - x ^ 2) := by
  refine ⟨fun h => ⟨by rw [abs_of_nonneg (by linarith)], by ring⟩,
    fun h => ⟨by rw [abs_of_neg (by linarith)]; ring, by ring⟩⟩

/-- Pomožna trditev: smerna koeficienta (x + 1)|x − 1| v 1 sta −2 (z leve) in 2 (z desne).
pomozno -/
theorem matura2_strani :
    HasDerivWithinAt (fun x : ℝ => (x + 1) * |x - 1|) (-2) (Iic 1) 1 ∧
    HasDerivWithinAt (fun x : ℝ => (x + 1) * |x - 1|) 2 (Ici 1) 1 := by
  refine strani (g := fun t => 1 - t ^ 2) (k := fun t => t ^ 2 - 1) one_pos (fun t _ h => ?_) (fun t h _ => ?_)
    (((hasDerivAt_pow 2 (1:ℝ)).const_sub 1).congr_deriv (by norm_num))
    (((hasDerivAt_pow 2 (1:ℝ)).sub_const 1).congr_deriv (by norm_num))
  · rw [abs_of_nonpos (by linarith)]; ring
  · rw [abs_of_nonneg (by linarith)]; ring
example := And.intro ((matura2a 2).1 (by norm_num)) ((matura2a 0).2 one_pos)

/-- Naloga 2 b): f(1) = 0 in f je v 1 zvezna; z leve (1 − x²)' = −2x, v 1 je −2 · 1 = −2, z desne
(x² − 1)' = 2x, v 1 je 2; smerna koeficienta se razlikujeta, zato f'(1) ne obstaja.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2b
besedilo: »b) Oba kosa imata pri $x = 1$ vrednost $0$, graf se ne pretrga: $f$ je v $x = 1$ zvezna in $f(1) = 0$. 4. b) Z leve: $(1 - x^2)' = -2x$, pri $x = 1$ je smerni koeficient $-2$. Z desne: $(x^2 - 1)' = 2x$, pri $x = 1$ je $2$. Smerna koeficienta se razlikujeta, zato $f'(1)$ ne obstaja.« -/
theorem matura2b :
    (1 + 1) * |(1:ℝ) - 1| = 0 ∧ ContinuousAt (fun x : ℝ => (x + 1) * |x - 1|) 1 ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => 1 - x ^ 2) (-2 * x) x) ∧ (-2:ℝ) * 1 = -2 ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 - 1) (2 * x) x) ∧ (2:ℝ) * 1 = 2 ∧
    ¬ DifferentiableAt ℝ (fun x : ℝ => (x + 1) * |x - 1|) 1 := by
  have dl : ∀ x : ℝ, HasDerivAt (fun x : ℝ => 1 - x ^ 2) (-2 * x) x := fun x =>
    ((hasDerivAt_pow 2 x).const_sub 1).congr_deriv (by norm_num)
  have dr : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 - 1) (2 * x) x := fun x =>
    ((hasDerivAt_pow 2 x).sub_const 1).congr_deriv (by norm_num)
  exact ⟨by norm_num, by fun_prop, dl, by norm_num, dr, by norm_num,
    napaka_povprecje.2.2 _ _ _ _ matura2_strani.1 matura2_strani.2 (by norm_num)⟩

/-- Naloga 2 a), graf: za x ≤ 1 je f(x) = 1 − x² (največja vrednost 1 pri x = 0, na tem kosu edina ničla poleg stika −1), za x ≥ 1 je f(x) = x² − 1; stik je (1, 0),
smerna koeficienta tam sta različna (−2 in 2).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2a-graf
besedilo: »a) Graf: levo od $x = 1$ je navzdol odprta parabola $y = 1 - x^2$ (teme $(0, 1)$, ničla $-1$), desno navzgor odprta parabola $y = x^2 - 1$. Kosa se stikata v točki $(1, 0)$, kjer je vogal.« -/
theorem matura2a_graf : (∀ x : ℝ, x ≤ 1 → (x + 1) * |x - 1| = 1 - x ^ 2) ∧ (∀ x : ℝ, 1 - x ^ 2 ≤ 1 - 0 ^ 2) ∧ (1:ℝ) - 0 ^ 2 = 1 ∧
    (∀ x : ℝ, x < 1 → (1 - x ^ 2 = 0 ↔ x = -1)) ∧ (∀ x : ℝ, 1 ≤ x → (x + 1) * |x - 1| = x ^ 2 - 1) ∧
    ((1:ℝ) + 1) * |(1:ℝ) - 1| = 0 ∧ HasDerivWithinAt (fun x : ℝ => (x + 1) * |x - 1|) (-2) (Iic 1) 1 ∧
    HasDerivWithinAt (fun x : ℝ => (x + 1) * |x - 1|) 2 (Ici 1) 1 := by
  refine ⟨fun x h => ?_, fun x => ?_, by norm_num, fun x h => ⟨fun e => ?_, ?_⟩, fun x h => ?_, by norm_num,
    matura2_strani⟩
  · rw [abs_of_nonpos (by linarith)]; ring
  · linarith [sq_nonneg x]
  · have : (x - 1) * (x + 1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h' | h' <;> linarith
  · rintro rfl; norm_num
  · rw [abs_of_nonneg (by linarith)]; ring
example := And.intro (matura2a_graf.1 0 (by norm_num)) (And.intro (matura2a_graf.2.2.2.1 (-1) (by norm_num))
  (matura2a_graf.2.2.2.2.1 2 (by norm_num)))

/-- Naloga 2 b), korak 3: 1 − x² in x² − 1 imata v 1 vrednost 0; f(1) = 0 in f je v 1 zvezna.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2b-zveznost
besedilo: »b) Oba kosa imata pri $x = 1$ vrednost $0$, graf se ne pretrga: $f$ je v $x = 1$ zvezna in $f(1) = 0$.« -/
theorem matura2b_zveznost : (1:ℝ) - 1 ^ 2 = 0 ∧ (1:ℝ) ^ 2 - 1 = 0 ∧ ContinuousAt (fun x : ℝ => (x + 1) * |x - 1|) 1 ∧
    ((1:ℝ) + 1) * |(1:ℝ) - 1| = 0 := ⟨by norm_num, by norm_num, matura2b.2.1, matura2b.1⟩

/-- Naloga 2 b), korak 4: (1 − x²)' = −2x (v 1 je −2), (x² − 1)' = 2x (v 1 je 2); f'(1) ne obstaja.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2b-odvoda
besedilo: »b) Z leve: $(1 - x^2)' = -2x$, pri $x = 1$ je smerni koeficient $-2$. Z desne: $(x^2 - 1)' = 2x$, pri $x = 1$ je $2$. Smerna koeficienta se razlikujeta, zato $f'(1)$ ne obstaja.« -/
theorem matura2b_odvoda : ((∀ x : ℝ, deriv (fun x : ℝ => 1 - x ^ 2) x = -2 * x) ∧ deriv (fun x : ℝ => 1 - x ^ 2) 1 = -2) ∧
    ((∀ x : ℝ, deriv (fun x : ℝ => x ^ 2 - 1) x = 2 * x) ∧ deriv (fun x : ℝ => x ^ 2 - 1) 1 = 2) ∧ (-2:ℝ) ≠ 2 ∧
    ¬ ∃ d : ℝ, HasDerivAt (fun x : ℝ => (x + 1) * |x - 1|) d 1 := by
  obtain ⟨-, -, h1, e1, h2, e2, h3⟩ := matura2b
  exact ⟨⟨fun x => (h1 x).deriv, (h1 1).deriv.trans e1⟩, ⟨fun x => (h2 x).deriv, (h2 1).deriv.trans e2⟩,
    by norm_num, fun ⟨_, h⟩ => h3 h.differentiableAt⟩

/-- Naloga 2 c): g(x) = (x − 1)|x − 1|, g(1) = 0, diferenčni količnik (1 + h − 1)|1 + h − 1|/h = |h|
(h ≠ 0) gre proti 0, zato g'(1) = 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2c
besedilo: »c) $g(1) = 0$, zato je diferenčni količnik $\dfrac{g(1 + h) - g(1)}{h} = \dfrac{h\,\lvert h \rvert}{h} = \lvert h \rvert$. 6. c) Ko gre $h \to 0$ z leve ali z desne, gre $\lvert h \rvert \to 0$. Limita obstaja, zato je $g$ v $x = 1$ odvedljiva in $g'(1) = 0$.« -/
theorem matura2c :
    ((1:ℝ) - 1) * |(1:ℝ) - 1| = 0 ∧
    (∀ h : ℝ, h ≠ 0 → (1 + h - 1) * |1 + h - 1| / h = |h|) ∧
    Tendsto (fun h : ℝ => |h|) (𝓝 0) (𝓝 0) ∧
    HasDerivAt (fun x : ℝ => (x - 1) * |x - 1|) 0 1 := by
  have hq : ∀ h : ℝ, h ≠ 0 → (1 + h - 1) * |1 + h - 1| / h = |h| := by
    intro h hh; rw [show (1:ℝ) + h - 1 = h by ring]; field_simp
  have ht : Tendsto (fun h : ℝ => |h|) (𝓝 0) (𝓝 0) := by
    simpa using (continuous_abs.tendsto (0:ℝ))
  refine ⟨by norm_num, hq, ht, ?_⟩
  rw [hasDerivAt_iff_tendsto_slope_zero]
  refine (ht.mono_left nhdsWithin_le_nhds).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with h hh
  have hh' : h ≠ 0 := hh
  simp only [smul_eq_mul, sub_self, abs_zero, mul_zero, sub_zero]
  rw [← div_eq_inv_mul, hq h hh']
example := matura2c.2.1 1 one_ne_zero

/-- Naloga 2 c), korak 5: g(1) = 0, (g(1 + h) − g(1))/h = h|h|/h = |h| za h ≠ 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2c-kolicnik
besedilo: »c) $g(1) = 0$, zato je diferenčni količnik $\dfrac{g(1 + h) - g(1)}{h} = \dfrac{h\,\lvert h \rvert}{h} = \lvert h \rvert$.« -/
theorem matura2c_kolicnik (h : ℝ) (hh : h ≠ 0) : ((1:ℝ) - 1) * |(1:ℝ) - 1| = 0 ∧
    ((1 + h - 1) * |1 + h - 1| - (1 - 1) * |(1:ℝ) - 1|) / h = h * |h| / h ∧ h * |h| / h = |h| :=
  ⟨by norm_num, by rw [add_sub_cancel_left, sub_self, zero_mul, sub_zero], mul_div_cancel_left₀ _ hh⟩
example := matura2c_kolicnik 1 one_ne_zero

/-- Naloga 2 c), korak 6: |h| → 0 pri h → 0 z leve in z desne, zato je g v 1 odvedljiva in g'(1) = 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2c-limita
besedilo: »c) Ko gre $h \to 0$ z leve ali z desne, gre $\lvert h \rvert \to 0$. Limita obstaja, zato je $g$ v $x = 1$ odvedljiva in $g'(1) = 0$.« -/
theorem matura2c_limita : Tendsto (fun h : ℝ => |h|) (𝓝[<] 0) (𝓝 0) ∧ Tendsto (fun h : ℝ => |h|) (𝓝[>] 0) (𝓝 0) ∧
    DifferentiableAt ℝ (fun x : ℝ => (x - 1) * |x - 1|) 1 ∧ deriv (fun x : ℝ => (x - 1) * |x - 1|) 1 = 0 :=
  ⟨matura2c.2.2.1.mono_left nhdsWithin_le_nhds, matura2c.2.2.1.mono_left nhdsWithin_le_nhds,
    matura2c.2.2.2.differentiableAt, matura2c.2.2.2.deriv⟩

/-- Naloga 2, odgovor: f je v 1 zvezna s smernima koeficientoma −2 in 2, zato ni odvedljiva; g'(1) = 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura2-odgovor
besedilo: »Odgovor: $f$ je v $x = 1$ zvezna, ima pa vogal (smerna koeficienta $-2$ in $2$), zato tam ni odvedljiva; $g$ je v $x = 1$ odvedljiva, $g'(1) = 0$.« -/
theorem matura2_odgovor : ContinuousAt (fun x : ℝ => (x + 1) * |x - 1|) 1 ∧
    HasDerivWithinAt (fun x : ℝ => (x + 1) * |x - 1|) (-2) (Iic 1) 1 ∧ HasDerivWithinAt (fun x : ℝ => (x + 1) * |x - 1|) 2 (Ici 1) 1 ∧
    ¬ DifferentiableAt ℝ (fun x : ℝ => (x + 1) * |x - 1|) 1 ∧ HasDerivAt (fun x : ℝ => (x - 1) * |x - 1|) 0 1 :=
  ⟨matura2b.2.1, matura2_strani.1, matura2_strani.2, matura2b.2.2.2.2.2.2, matura2c.2.2.2⟩

/-- Naloga 3 a): če je y odvedljiva v x₀ in blizu x₀ velja x² − xy + y² = 12, je
2x − y − x y' + 2y y' = 0, y'(2y − x) = y − 2x in za 2y − x ≠ 0 y' = (y − 2x)/(2y − x).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3a
besedilo: »a) Obe strani odvajamo po $x$, pri tem je $(xy)' = y + x\,y'$ in $(y^2)' = 2y\,y'$: $2x - y - x\,y' + 2y\,y' = 0$. 2. a) $y'(2y - x) = y - 2x$, torej $y' = \dfrac{y - 2x}{2y - x}$ (za $2y - x \ne 0$).« -/
theorem matura3a {y : ℝ → ℝ} {x₀ y' : ℝ} (hy : HasDerivAt y y' x₀)
    (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 - x * y x + y x ^ 2 = 12) :
    2 * x₀ - y x₀ - x₀ * y' + 2 * y x₀ * y' = 0 ∧ y' * (2 * y x₀ - x₀) = y x₀ - 2 * x₀ ∧
    (2 * y x₀ - x₀ ≠ 0 → y' = (y x₀ - 2 * x₀) / (2 * y x₀ - x₀)) := by
  have h1 : HasDerivAt (fun x => x ^ 2 - x * y x + y x ^ 2)
      (2 * x₀ - y x₀ - x₀ * y' + 2 * y x₀ * y') x₀ :=
    (((hasDerivAt_pow 2 x₀).sub ((hasDerivAt_id' x₀).mul hy)).add (hy.pow 2)).congr_deriv
      (by push_cast; ring)
  have e := h1.unique ((hasDerivAt_const x₀ (12:ℝ)).congr_of_eventuallyEq he)
  have e2 : y' * (2 * y x₀ - x₀) = y x₀ - 2 * x₀ := by linarith
  exact ⟨e, e2, fun hne => by rw [eq_div_iff hne]; linarith⟩

/-- Naloga 3 (RACUN): −(2x − y)/(2y − x) = (y − 2x)/(2y − x).
pomozno -/
theorem matura3a_racun (x y : ℝ) : -(2 * x - y) / (2 * y - x) = (y - 2 * x) / (2 * y - x) := by ring

/-- Pomožna trditev: y = (x + √(48 − 3x²))/2 je blizu x = −2 implicitno podana z enačbo krivulje K, y(−2) = 2.
pomozno -/
theorem K_lok : ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' (-2) ∧ y (-2) = 2 ∧ ∀ᶠ x in 𝓝 (-2:ℝ), x ^ 2 - x * y x + y x ^ 2 = 12 := by
  have hd : DifferentiableAt ℝ (fun x : ℝ => (x + √(48 - 3 * x ^ 2)) / 2) (-2) :=
    ((differentiableAt_id.add
      ((by fun_prop : DifferentiableAt ℝ (fun x : ℝ => 48 - 3 * x ^ 2) (-2)).sqrt (by norm_num))).div_const 2)
  refine ⟨_, _, hd.hasDerivAt, ?_, ?_⟩
  · rw [show (48:ℝ) - 3 * (-2) ^ 2 = 6 ^ 2 by norm_num, sqrt_sq (by norm_num)]; norm_num
  · filter_upwards [Ioo_mem_nhds (show (-3:ℝ) < -2 by norm_num) (show (-2:ℝ) < -1 by norm_num)] with x hx
    have hs := sq_sqrt (show (0:ℝ) ≤ 48 - 3 * x ^ 2 by nlinarith [hx.1, hx.2])
    nlinarith [hs]

/-- Naloga 3 a), korak 1: (xy)' = y + x y', (y²)' = 2y y', zato je za točke krivulje K 2x − y − x y' + 2y y' = 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3a-odvajanje
besedilo: »a) Obe strani odvajamo po $x$, pri tem je $(xy)' = y + x\,y'$ in $(y^2)' = 2y\,y'$: $2x - y - x\,y' + 2y\,y' = 0$.« -/
theorem matura3a_odvajanje {y : ℝ → ℝ} {x₀ y' : ℝ} (hy : HasDerivAt y y' x₀) (he : ∀ᶠ x in 𝓝 x₀, x ^ 2 - x * y x + y x ^ 2 = 12) :
    HasDerivAt (fun x => x * y x) (y x₀ + x₀ * y') x₀ ∧ HasDerivAt (fun x => y x ^ 2) (2 * y x₀ * y') x₀ ∧
    2 * x₀ - y x₀ - x₀ * y' + 2 * y x₀ * y' = 0 :=
  ⟨(primer4_obrazec hy).1.congr_deriv (by ring), (primer4_obrazec hy).2, (matura3a hy he).1⟩
example : True :=
  have w := K_lok.choose_spec.choose_spec
  (fun _ => trivial) (matura3a_odvajanje (hy := w.1) (he := w.2.2))

/-- Naloga 3 a), korak 2: enačba iz koraka 1 je enakovredna y'(2y − x) = y − 2x, za 2y − x ≠ 0 pa y' = (y − 2x)/(2y − x).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3a-izrazi
besedilo: »a) $y'(2y - x) = y - 2x$, torej $y' = \dfrac{y - 2x}{2y - x}$ (za $2y - x \ne 0$).« -/
theorem matura3a_izrazi (x y y' : ℝ) : (2 * x - y - x * y' + 2 * y * y' = 0 ↔ y' * (2 * y - x) = y - 2 * x) ∧
    (2 * y - x ≠ 0 → (y' * (2 * y - x) = y - 2 * x ↔ y' = (y - 2 * x) / (2 * y - x))) :=
  ⟨by constructor <;> intro h <;> linarith, fun h => (eq_div_iff h).symm⟩
example := (matura3a_izrazi (-2) 2 1).2 (by norm_num)

/-- Naloga 3 b), korak 3: A(−2, 2) leži na K.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3b-tocka
besedilo: »b) Preizkus: $(-2)^2 - (-2) \cdot 2 + 2^2 = 4 + 4 + 4 = 12$, točka $A$ leži na $K$.« -/
theorem matura3b_tocka : (-2:ℝ) ^ 2 - (-2) * 2 + 2 ^ 2 = 4 + 4 + 4 ∧ (4:ℝ) + 4 + 4 = 12 := by norm_num

/-- Naloga 3 b), korak 4: za implicitno podano y z y(−2) = 2 je k = y'(−2) = (2 + 4)/(4 + 2) = 1; tangenta y − 2 = k(x + 2), torej y − 2 = x + 2, je y = x + 4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3b-tangenta
besedilo: »b) $k = \dfrac{2 + 4}{4 + 2} = 1$. Tangenta: $y - 2 = x + 2$, torej $y = x + 4$.« -/
theorem matura3b_tangenta {f : ℝ → ℝ} {k : ℝ} (hf : HasDerivAt f k (-2)) (h2 : f (-2) = 2)
    (he : ∀ᶠ x in 𝓝 (-2:ℝ), x ^ 2 - x * f x + f x ^ 2 = 12) (x y : ℝ) :
    k = (2 + 4) / (4 + 2) ∧ (2 + 4 : ℝ) / (4 + 2) = 1 ∧ (y - 2 = k * (x - (-2)) ↔ y - 2 = x + 2) ∧ (y - 2 = x + 2 ↔ y = x + 4) := by
  have hk : k = (2 + 4) / (4 + 2) := by
    rw [(matura3a hf he).2.2 (by rw [h2]; norm_num), h2]; norm_num
  refine ⟨hk, by norm_num, ?_, by constructor <;> intro h <;> linarith⟩
  rw [hk]; constructor <;> intro h <;> linarith
example : True :=
  have w := K_lok.choose_spec.choose_spec
  (fun _ => trivial) (matura3b_tangenta (hf := w.1) (h2 := w.2.1) (he := w.2.2) (x := 0) (y := 4))

/-- Naloga 3 b), korak 5: za implicitno podano f z f(−2) = 2 je normala pravokotna na tangento z naklonom f'(−2) = 1 (produkt naklonov −1), zato ima naklon −1; premica y − 2 = −(x + 2) je y = −x.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3b-normala
besedilo: »b) Normala ima smerni koeficient $-1$: $y - 2 = -(x + 2)$, torej $y = -x$.« -/
theorem matura3b_normala {f : ℝ → ℝ} {k : ℝ} (hf : HasDerivAt f k (-2)) (h2 : f (-2) = 2)
    (he : ∀ᶠ x in 𝓝 (-2:ℝ), x ^ 2 - x * f x + f x ^ 2 = 12) (x y : ℝ) :
    (∀ m : ℝ, k * m = -1 ↔ m = -1) ∧ (y - 2 = -(x + 2) ↔ y = -x) := by
  have hk : k = 1 := (matura3b_tangenta hf h2 he 0 0).1.trans (by norm_num)
  exact ⟨fun m => by rw [hk, one_mul], by constructor <;> intro h <;> linarith⟩
example : True :=
  have w := K_lok.choose_spec.choose_spec
  (fun _ => trivial) (matura3b_normala (hf := w.1) (h2 := w.2.1) (he := w.2.2) (x := 0) (y := 0))

/-- Naloga 3 b): A(−2, 2) leži na K (4 + 4 + 4 = 12), k = (2 + 4)/(4 + 2) = 1, tangenta y − 2 = x + 2 je
y = x + 4, normala y − 2 = −(x + 2) je y = −x.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3b
besedilo: »b) Preizkus: $(-2)^2 - (-2) \cdot 2 + 2^2 = 4 + 4 + 4 = 12$, točka $A$ leži na $K$. 4. b) $k = \dfrac{2 + 4}{4 + 2} = 1$. Tangenta: $y - 2 = x + 2$, torej $y = x + 4$. 5. b) Normala ima smerni koeficient $-1$: $y - 2 = -(x + 2)$, torej $y = -x$.« -/
theorem matura3b (x y : ℝ) :
    (-2:ℝ) ^ 2 - (-2) * 2 + 2 ^ 2 = 4 + 4 + 4 ∧ (4:ℝ) + 4 + 4 = 12 ∧
    ((2:ℝ) - 2 * (-2)) / (2 * 2 - (-2)) = (2 + 4) / (4 + 2) ∧ ((2:ℝ) + 4) / (4 + 2) = 1 ∧
    (y - 2 = x + 2 ↔ y = x + 4) ∧ (y - 2 = -(x + 2) ↔ y = -x) ∧ (1:ℝ) * (-1) = -1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- RACUN: tangenta y = x + 4 ima s K skupno le točko x = −2.
pomozno -/
theorem matura3b_dotik (x : ℝ) : x ^ 2 - x * (x + 4) + (x + 4) ^ 2 = 12 ↔ x = -2 :=
  ⟨fun h => nic (a := -2) (by nlinarith), by rintro rfl; norm_num⟩

/-- Naloga 3 c): točke K z vodoravno tangento (števec y − 2x = 0, imenovalec 2y − x ≠ 0) so natanko
(2, 4) in (−2, −4): y = 2x, 3x² = 12; imenovalca sta 6 in −6.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3c
besedilo: »c) Tangenta je vodoravna, kjer je $y' = 0$: števec $y - 2x = 0$ (imenovalec pa ni $0$), torej $y = 2x$. 7. c) Vstavimo v enačbo $K$: $x^2 - 2x^2 + 4x^2 = 3x^2 = 12$, zato $x = 2$ ali $x = -2$. 8. c) Točki sta $(2, 4)$ in $(-2, -4)$; v njiju je imenovalec $2y - x$ enak $6$ oziroma $-6$, torej različen od $0$.« -/
theorem matura3c (x y : ℝ) :
    (x ^ 2 - x * y + y ^ 2 = 12 ∧ y - 2 * x = 0 ∧ 2 * y - x ≠ 0) ↔
      (x = 2 ∧ y = 4) ∨ (x = -2 ∧ y = -4) := by
  constructor
  · rintro ⟨h1, h2, -⟩
    obtain rfl : y = 2 * x := by linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (show x ^ 2 = 2 ^ 2 by linarith) with rfl | rfl <;> norm_num
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Naloga 3 c), korak 7 (RACUN): x² − x · 2x + (2x)² = 3x², enako 12 natanko pri x = ±2; imenovalca
2 · 4 − 2 = 6 in 2 · (−4) − (−2) = −6.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3c-racun
besedilo: »c) Vstavimo v enačbo $K$: $x^2 - 2x^2 + 4x^2 = 3x^2 = 12$, zato $x = 2$ ali $x = -2$. 8. c) Točki sta $(2, 4)$ in $(-2, -4)$; v njiju je imenovalec $2y - x$ enak $6$ oziroma $-6$« -/
theorem matura3c_racun (x : ℝ) :
    x ^ 2 - x * (2 * x) + (2 * x) ^ 2 = 3 * x ^ 2 ∧
    (x ^ 2 - x * (2 * x) + (2 * x) ^ 2 = 12 ↔ x = -2 ∨ x = 2) ∧
    (2:ℝ) * 4 - 2 = 6 ∧ (2:ℝ) * (-4) - (-2) = -6 := by
  refine ⟨by ring, ?_, by norm_num, by norm_num⟩
  rw [or_comm, ← sq_eq_sq_iff_eq_or_eq_neg]; constructor <;> intro h <;> linarith

/-- Naloga 3 c), korak 6: kjer imenovalec 2y − x ni 0, je y' = 0 natanko tedaj, ko je števec y − 2x = 0, torej y = 2x.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3c-pogoj
besedilo: »c) Tangenta je vodoravna, kjer je $y' = 0$: števec $y - 2x = 0$ (imenovalec pa ni $0$), torej $y = 2x$.« -/
theorem matura3c_pogoj (x y : ℝ) (h : 2 * y - x ≠ 0) : ((y - 2 * x) / (2 * y - x) = 0 ↔ y - 2 * x = 0) ∧ (y - 2 * x = 0 ↔ y = 2 * x) :=
  ⟨by rw [div_eq_zero_iff, or_iff_left h], sub_eq_zero⟩
example := matura3c_pogoj 2 4 (by norm_num)

/-- Naloga 3 c), korak 7: z y = 2x je leva stran enačbe K x² − 2x² + 4x² = 3x², enaka 12 natanko za x = 2 ali x = −2.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3c-enacba
besedilo: »c) Vstavimo v enačbo $K$: $x^2 - 2x^2 + 4x^2 = 3x^2 = 12$, zato $x = 2$ ali $x = -2$.« -/
theorem matura3c_enacba (x : ℝ) : x ^ 2 - x * (2 * x) + (2 * x) ^ 2 = x ^ 2 - 2 * x ^ 2 + 4 * x ^ 2 ∧
    x ^ 2 - 2 * x ^ 2 + 4 * x ^ 2 = 3 * x ^ 2 ∧ (3 * x ^ 2 = 12 ↔ x = 2 ∨ x = -2) := by
  refine ⟨by ring, by ring, ?_⟩
  rw [← sq_eq_sq_iff_eq_or_eq_neg]; constructor <;> intro h <;> linarith

/-- Naloga 3 d): B(4, 2) leži na K (16 − 8 + 4 = 12); imenovalec 2y − x = 4 − 4 = 0, števec y − 2x = −6 ≠ 0;
v B ni odvedljive implicitne funkcije (odvod y' ne obstaja); premica x = 4 seka K le v B.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3d
besedilo: »d) V točki $B$ je imenovalec $2y - x = 4 - 4 = 0$, števec pa $y - 2x = -6 \ne 0$. Odvod $y'$ tam ne obstaja: tangenta je navpična. 10. d) Navpična premica skozi $B(4, 2)$ je $x = 4$.« -/
theorem matura3d :
    (4:ℝ) ^ 2 - 4 * 2 + 2 ^ 2 = 12 ∧ (2:ℝ) * 2 - 4 = 0 ∧ (2:ℝ) - 2 * 4 = -6 ∧
    (¬ ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' 4 ∧ y 4 = 2 ∧
      ∀ᶠ x in 𝓝 (4:ℝ), x ^ 2 - x * y x + y x ^ 2 = 12) ∧
    ∀ y : ℝ, (4:ℝ) ^ 2 - 4 * y + y ^ 2 = 12 ↔ y = 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, fun y => ⟨fun h => nic (by nlinarith), ?_⟩⟩
  · rintro ⟨y, y', hy, h0, he⟩
    have := (matura3a hy he).2.1
    rw [h0] at this; norm_num at this
  · rintro rfl; norm_num

/-- Naloga 3 d), korak 9: v B(4, 2) je imenovalec 0, števec −6; odvedljive implicitne funkcije skozi B ni; vsaka nenavpična premica y = 2 + m(x − 4) skozi B seka K še v
drugi točki, x = 4 pa le v B: tangenta je navpična.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3d-navpicna
besedilo: »d) V točki $B$ je imenovalec $2y - x = 4 - 4 = 0$, števec pa $y - 2x = -6 \ne 0$. Odvod $y'$ tam ne obstaja: tangenta je navpična.« -/
theorem matura3d_navpicna : ((2:ℝ) * 2 - 4 = 4 - 4 ∧ (4:ℝ) - 4 = 0) ∧ ((2:ℝ) - 2 * 4 = -6 ∧ (-6:ℝ) ≠ 0) ∧
    (¬ ∃ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' 4 ∧ y 4 = 2 ∧ ∀ᶠ x in 𝓝 (4:ℝ), x ^ 2 - x * y x + y x ^ 2 = 12) ∧
    (∀ m : ℝ, ∃ x : ℝ, x ≠ 4 ∧ x ^ 2 - x * (2 + m * (x - 4)) + (2 + m * (x - 4)) ^ 2 = 12) ∧
    ∀ y : ℝ, (4:ℝ) ^ 2 - 4 * y + y ^ 2 = 12 ↔ y = 2 := by
  refine ⟨by norm_num, by norm_num, matura3d.2.2.2.1, fun m => ?_, matura3d.2.2.2.2⟩
  have hm : m ^ 2 - m + 1 ≠ 0 := by nlinarith [sq_nonneg (m - 1 / 2)]
  obtain ⟨u, hu⟩ : ∃ u, u * (m ^ 2 - m + 1) = -6 := ⟨-6 / (m ^ 2 - m + 1), div_mul_cancel₀ _ hm⟩
  refine ⟨4 + u, fun h => ?_, by linear_combination u * hu⟩
  rw [show u = 0 by linarith] at hu; norm_num at hu

/-- Naloga 3 d), korak 10: navpična premica skozi B(4, 2) (vse točke z absciso kot B) je x = 4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3d-premica
besedilo: »d) Navpična premica skozi $B(4, 2)$ je $x = 4$.« -/
theorem matura3d_premica : {p : ℝ × ℝ | p.1 = 4} = {p | ∃ t : ℝ, p = (4, 2) + t • ((0:ℝ), (1:ℝ))} := by
  ext ⟨x, y⟩
  constructor
  · rintro (rfl : x = 4)
    exact ⟨y - 2, by ext <;> simp⟩
  · rintro ⟨t, h⟩
    simpa using congrArg Prod.fst h

/-- Naloga 3, odgovor: y' = (y − 2x)/(2y − x) (2y − x ≠ 0); v A je y' = 1, tangenta y = x + 4 ima s K skupno le točko A, normala y = −x gre skozi A in je pravokotna; y' = 0 na K natanko v (2, 4)
in (−2, −4); x = 4 ima s K skupno le B.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#matura3-odgovor
besedilo: »Odgovor: $y' = \frac{y - 2x}{2y - x}$; v $A$ je tangenta $y = x + 4$ in normala $y = -x$; vodoravna tangenta je v točkah $(2, 4)$ in $(-2, -4)$; tangenta v $B$ je navpična premica $x = 4$.« -/
theorem matura3_odgovor : (∀ (y : ℝ → ℝ) (x₀ y' : ℝ), HasDerivAt y y' x₀ → (∀ᶠ x in 𝓝 x₀, x ^ 2 - x * y x + y x ^ 2 = 12) →
      2 * y x₀ - x₀ ≠ 0 → y' = (y x₀ - 2 * x₀) / (2 * y x₀ - x₀)) ∧
    (∀ x : ℝ, x ^ 2 - x * (x + 4) + (x + 4) ^ 2 = 12 ↔ x = -2) ∧ ((2:ℝ) = -(-2) ∧ ∀ (y : ℝ → ℝ) (y' : ℝ), HasDerivAt y y' (-2) → y (-2) = 2 →
      (∀ᶠ x in 𝓝 (-2:ℝ), x ^ 2 - x * y x + y x ^ 2 = 12) → y' = 1 ∧ y' * (-1) = -1) ∧
    (∀ x y : ℝ, (x ^ 2 - x * y + y ^ 2 = 12 ∧ 2 * y - x ≠ 0 ∧ (y - 2 * x) / (2 * y - x) = 0) ↔ (x = 2 ∧ y = 4) ∨ (x = -2 ∧ y = -4)) ∧
    ∀ y : ℝ, (4:ℝ) ^ 2 - 4 * y + y ^ 2 = 12 ↔ y = 2 := by
  refine ⟨fun y x₀ y' hy he h => (matura3a hy he).2.2 h, matura3b_dotik, ⟨by norm_num, fun y y' hy h2 he => ?_⟩, fun x y => ?_,
    matura3d.2.2.2.2⟩
  · have k : y' = 1 := (matura3b_tangenta hy h2 he 0 0).1.trans (by norm_num)
    exact ⟨k, by rw [k]; norm_num⟩
  rw [← matura3c x y]
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, (matura3c_pogoj x y h2).1.mp h3, h2⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, h3, (matura3c_pogoj x y h3).1.mpr h2⟩
example : True :=
  have w := K_lok.choose_spec.choose_spec
  (fun _ => trivial) (And.intro (matura3_odgovor.1 _ _ _ w.1 w.2.2 (by rw [w.2.1]; norm_num)) (matura3_odgovor.2.2.1.2 _ _ w.1 w.2.1 w.2.2))

/-- Drugače, avto v krožišču: v točki (15, −20) krožnice x² + y² = 625 je y' = −15/(−20) = 3/4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#avto-v-kroziscu
besedilo: »gre avto naravnost po tangenti s smernim koeficientom $y' = -\frac{x}{y} = \frac{3}{4}$« -/
theorem avto_v_kroziscu {y : ℝ → ℝ} {y' : ℝ} (hy : HasDerivAt y y' 15) (h0 : y 15 = -20)
    (he : ∀ᶠ x in 𝓝 (15:ℝ), x ^ 2 + y x ^ 2 = 625) : y' = -(15 / -20) ∧ -(15 / -20 : ℝ) = 3 / 4 := by
  refine ⟨?_, by norm_num⟩
  rw [(krog_implicitno hy he).2 (by rw [h0]; norm_num), h0, neg_div]
example : True :=
  have w := (krog_lok 15 (-20) (C := 625) (by norm_num) (by norm_num)).choose_spec.choose_spec
  (fun _ => trivial) (avto_v_kroziscu (hy := w.1) (h0 := w.2.1) (he := w.2.2))

/-! ## Preveri se -/

/-- Preveri se 1: graf 1 + |x − 2| je pri x = 1 del premice y = 3 − x z odvodom −1 (A ni posebna točka),
pri x = 2 pa ima vogal (B, nakloni −1 in 1).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz1
besedilo: »Pri $x = 1$ je graf del premice $y = 3 - x$, odvod je $-1$. V B (vogal), C (skok) in D (navpična tangenta) odvod ne obstaja.« -/
theorem kviz1 :
    HasDerivAt (fun x : ℝ => 1 + |x - 2|) (-1) 1 ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => 1 + |x - 2|) 2 := by
  constructor
  · have : (fun x : ℝ => 1 + |x - 2|) =ᶠ[𝓝 1] fun x => 3 - x := by
      filter_upwards [Iio_mem_nhds (show (1:ℝ) < 2 by norm_num)] with t ht
      have ht' : t < 2 := ht
      rw [abs_of_neg (by linarith)]; ring
    exact (((hasDerivAt_id' (1:ℝ)).const_sub 3).congr_deriv (by ring)).congr_of_eventuallyEq this
  · exact ni_odvedljiva_vogal (g := fun t => 3 - t) (k := fun t => t - 1) one_pos
      (fun t _ h => by rw [abs_of_nonpos (by linarith)]; ring) (fun t h _ => by rw [abs_of_nonneg (by linarith)]; ring)
      ((hasDerivAt_id' 2).const_sub 3) ((hasDerivAt_id' 2).sub_const 1) (by norm_num)

/-- Graf iz Preveri se 1: 1 + |x − 2| do vključno x = 3, nato 4 + ∛(x − 4). -/
noncomputable def graf1 (x : ℝ) : ℝ := if x ≤ 3 then 1 + |x - 2| else 4 + koren3 (x - 4)

/-- Preveri se 1, B: v x = 2 sta smerna koeficienta −1 (z leve) in 1 (z desne), odvoda ni.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz1-vogal
besedilo: »Pri $x = 2$ je vogal: kraka imata naklon $-1$ in $1$, odvoda ni.« -/
theorem kviz1_vogal : HasDerivWithinAt graf1 (-1) (Iic 2) 2 ∧ HasDerivWithinAt graf1 1 (Ici 2) 2 ∧ ¬ DifferentiableAt ℝ graf1 2 := by
  have hs : HasDerivWithinAt graf1 (-1) (Iic 2) 2 ∧ HasDerivWithinAt graf1 1 (Ici 2) 2 := by
    refine strani (g := fun t => 3 - t) (k := fun t => t - 1) one_pos (fun t _ h => ?_) (fun t h h2 => ?_)
      ((hasDerivAt_id' 2).const_sub 3) ((hasDerivAt_id' 2).sub_const 1) <;>
      rw [graf1, ite_eq_left (by linarith)]
    · rw [abs_of_nonpos (by linarith)]; ring
    · rw [abs_of_nonneg (by linarith)]; ring
  exact ⟨hs.1, hs.2, napaka_povprecje.2.2 graf1 2 (-1) 1 hs.1 hs.2 (by norm_num)⟩

/-- Preveri se 1, C: v x = 3 je vrednost 2, desno od 3 pa se graf nadaljuje z višine 3 (skok), zato graf1 v 3 ni zvezna in ni odvedljiva; splošno nezvezna funkcija ni
odvedljiva.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz1-skok
besedilo: »Pri $x = 3$ graf skoči. Nezvezna funkcija ni odvedljiva« -/
theorem kviz1_skok : graf1 3 = 2 ∧ Tendsto graf1 (𝓝[>] 3) (𝓝 3) ∧ ¬ ContinuousAt graf1 3 ∧ ¬ DifferentiableAt ℝ graf1 3 := by
  have hk : ContinuousAt (fun t => 4 + koren3 (t - 4)) 3 := by have := koren3_zvezna; fun_prop
  have h3 : (4:ℝ) + koren3 (3 - 4) = 3 := by rw [(koren3_iff (3 - 4) (-1)).mpr (by norm_num)]; norm_num
  have h2 : graf1 3 = 2 := by rw [graf1, ite_eq_left le_rfl]; norm_num
  have hn : ¬ ContinuousAt graf1 3 := ni_zvezna_skok (k := fun t => 4 + koren3 (t - 4)) one_pos
    (fun t h _ => ite_eq_right (not_le.mpr h)) hk (by rw [h2, h3]; norm_num)
  refine ⟨h2, ?_, hn, nezvezna_ni_odvedljiva hn⟩
  have := hk.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 3))
  rw [h3] at this
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht using (ite_eq_right (not_le.mpr ht)).symm

/-- Preveri se 1, D: v x = 4 diferenčni količnik raste čez vse meje (navpična tangenta), odvod ne obstaja.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz1-navpicna
besedilo: »Pri $x = 4$ je tangenta navpična in odvod ne obstaja« -/
theorem kviz1_navpicna : Tendsto (fun h => (graf1 (4 + h) - graf1 4) / h) (𝓝[≠] 0) atTop ∧ ¬ DifferentiableAt ℝ graf1 4 := by
  have h4 : ∀ h : ℝ, -1 < h → graf1 (4 + h) = 4 + koren3 h := fun h hh => by
    rw [graf1, ite_eq_right (by linarith), add_sub_cancel_left]
  have h1 : Tendsto (fun h => (graf1 (4 + h) - graf1 4) / h) (𝓝[≠] 0) atTop := by
    refine navpicna_tangenta.1.congr' ?_
    filter_upwards [nhdsWithin_le_nhds (Ioi_mem_nhds (show (-1:ℝ) < 0 by norm_num))] with h hh
    have e := h4 0 (by norm_num)
    rw [add_zero] at e
    rw [h4 h hh, e, zero_add, add_sub_add_left_eq_sub]
  exact ⟨h1, fun hd => not_tendsto_nhds_of_tendsto_atTop h1 _ ((odvod_kot_limita _ _ _).mp hd.hasDerivAt)⟩

/-- Preveri se 1, odgovor: v A (x = 1) je odvod −1, v B, C in D (x = 2, 3, 4) odvod ne obstaja.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz1-odgovor
besedilo: »V B (vogal), C (skok) in D (navpična tangenta) odvod ne obstaja.« -/
theorem kviz1_odgovor : HasDerivAt graf1 (-1) 1 ∧ ¬ DifferentiableAt ℝ graf1 2 ∧ ¬ DifferentiableAt ℝ graf1 3 ∧
    ¬ DifferentiableAt ℝ graf1 4 := by
  refine ⟨kviz1.1.congr_of_eventuallyEq ?_, kviz1_vogal.2.2, kviz1_skok.2.2.2, kviz1_navpicna.2⟩
  filter_upwards [Iio_mem_nhds (show (1:ℝ) < 3 by norm_num)] with t ht using ite_eq_left (le_of_lt ht)

/-- Preveri se 2: |x² − 4| je zvezna povsod in odvedljiva natanko v x ≠ ±2; pri 0 je f'(0) = 0
(vrh 4 − 0² = 4, 3² − 4 = 5), pri 2 sta naklona −2 · 2 = −4 in 2 · 2 = 4.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz2
besedilo: »Med $-2$ in $2$ absolutna vrednost prezrcali parabolo čez os $x$. Pri $x = 2$ je naklon z leve $(4 - x^2)' = -2x = -4$, z desne $(x^2 - 4)' = 2x = 4$: vogal. Enako pri $x = -2$. Funkcija je povsod zvezna, odvoda ni le v teh dveh točkah.« -/
theorem kviz2 :
    Continuous (fun x : ℝ => |x ^ 2 - 4|) ∧
    (∀ x : ℝ, DifferentiableAt ℝ (fun x : ℝ => |x ^ 2 - 4|) x ↔ x ≠ 2 ∧ x ≠ -2) ∧
    HasDerivAt (fun x : ℝ => |x ^ 2 - 4|) 0 0 ∧ (4:ℝ) - 0 ^ 2 = 4 ∧ (3:ℝ) ^ 2 - 4 = 5 ∧
    (-2:ℝ) * 2 = -4 ∧ (2:ℝ) * 2 = 4 := by
  have dl : ∀ x : ℝ, HasDerivAt (fun x : ℝ => 4 - x ^ 2) (-2 * x) x := fun x =>
    ((hasDerivAt_pow 2 x).const_sub 4).congr_deriv (by norm_num)
  have dr : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 - 4) (2 * x) x := fun x =>
    ((hasDerivAt_pow 2 x).sub_const 4).congr_deriv (by norm_num)
  have h0 : HasDerivAt (fun x : ℝ => |x ^ 2 - 4|) 0 0 := by
    have : (fun x : ℝ => |x ^ 2 - 4|) =ᶠ[𝓝 0] fun x => 4 - x ^ 2 := by
      filter_upwards [Ioo_mem_nhds (show (-1:ℝ) < 0 by norm_num) (show (0:ℝ) < 1 by norm_num)]
        with t ht
      rw [abs_of_neg (by nlinarith [ht.1, ht.2])]; ring
    exact ((dl 0).congr_deriv (by norm_num)).congr_of_eventuallyEq this
  refine ⟨by fun_prop, fun x => ⟨fun hd => ⟨?_, ?_⟩, fun ⟨h1, h2⟩ => ?_⟩, h0, by norm_num, by norm_num,
    by norm_num, by norm_num⟩
  · rintro rfl
    exact ni_odvedljiva_vogal (g := fun t => 4 - t ^ 2) (k := fun t => t ^ 2 - 4) one_pos
      (fun t _ _ => by rw [abs_of_nonpos (by nlinarith)]; ring) (fun t _ _ => abs_of_nonneg (by nlinarith))
      (dl 2) (dr 2) (by norm_num) hd
  · rintro rfl
    exact ni_odvedljiva_vogal (g := fun t => t ^ 2 - 4) (k := fun t => 4 - t ^ 2) one_pos
      (fun t _ _ => abs_of_nonneg (by nlinarith)) (fun t _ _ => by rw [abs_of_nonpos (by nlinarith)]; ring)
      (dr (-2)) (dl (-2)) (by norm_num) hd
  · refine DifferentiableAt.abs (by fun_prop) fun h => ?_
    rcases mul_eq_zero.mp (show (x - 2) * (x + 2) = 0 by linarith) with h | h
    · exact h1 (by linarith)
    · exact h2 (by linarith)

/-- Preveri se 2, odgovor 3: za −2 ≤ x ≤ 2 je |x² − 4| = 4 − x², zato je f'(0) = 0 (vodoravna tangenta, ne vogal).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz2-vrh
besedilo: »Pri $x = 0$ je vrh zaobljen: tam je $f(x) = 4 - x^2$, $f'(0) = 0$, tangenta je vodoravna.« -/
theorem kviz2_vrh : (∀ x : ℝ, -2 ≤ x → x ≤ 2 → |x ^ 2 - 4| = 4 - x ^ 2) ∧ deriv (fun x : ℝ => |x ^ 2 - 4|) 0 = 0 ∧
    DifferentiableAt ℝ (fun x : ℝ => |x ^ 2 - 4|) 0 := by
  refine ⟨fun x h1 h2 => ?_, kviz2.2.2.1.deriv, kviz2.2.2.1.differentiableAt⟩
  rw [abs_of_nonpos (by nlinarith)]; ring
example := kviz2_vrh.1 1 (by norm_num) (by norm_num)

/-- Preveri se 2, odgovor 1: graf je simetričen (f(−x) = f(x)), odvoda ni v 2 in tudi ne v −2.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz2-simetrija
besedilo: »Graf je simetričen: vogal je pri $x = 2$ in tudi pri $x = -2$.« -/
theorem kviz2_simetrija : (∀ x : ℝ, |(-x) ^ 2 - 4| = |x ^ 2 - 4|) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x ^ 2 - 4|) 2 ∧
    ¬ DifferentiableAt ℝ (fun x : ℝ => |x ^ 2 - 4|) (-2) :=
  ⟨fun x => by rw [neg_sq], fun h => ((kviz2.2.1 2).mp h).1 rfl, fun h => ((kviz2.2.1 (-2)).mp h).2 rfl⟩

/-- Preveri se 3: če sta limiti f v a z leve in z desne različni (skok), je vsaj z ene strani limita različna od f(a);
tam razlika f(a + h) − f(a) ne gre proti 0, diferenčni količnik pa po velikosti raste čez vse meje.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz3-neomejen
besedilo: »Tudi pri vzporednih kosih $f(a + h) - f(a)$ ne gre proti $0$, zato diferenčni količnik z ene strani raste čez vse meje.« -/
theorem kviz3_neomejen {f : ℝ → ℝ} {a L₁ L₂ : ℝ} (h₁ : Tendsto (fun h => f (a + h)) (𝓝[<] 0) (𝓝 L₁))
    (h₂ : Tendsto (fun h => f (a + h)) (𝓝[>] 0) (𝓝 L₂)) (hs : L₁ ≠ L₂) :
    (¬ Tendsto (fun h => f (a + h) - f a) (𝓝[<] 0) (𝓝 0) ∧ Tendsto (fun h => |(f (a + h) - f a) / h|) (𝓝[<] 0) atTop) ∨
    (¬ Tendsto (fun h => f (a + h) - f a) (𝓝[>] 0) (𝓝 0) ∧ Tendsto (fun h => |(f (a + h) - f a) / h|) (𝓝[>] 0) atTop) := by
  have key : ∀ (l : Filter ℝ) [l.NeBot] (L : ℝ), l ≤ 𝓝[≠] 0 → Tendsto (fun h => f (a + h)) l (𝓝 L) → L ≠ f a →
      ¬ Tendsto (fun h => f (a + h) - f a) l (𝓝 0) ∧ Tendsto (fun h => |(f (a + h) - f a) / h|) l atTop := fun l _ L hl h hL => by
    have d := h.sub_const (f a)
    refine ⟨fun e => sub_ne_zero.mpr hL (tendsto_nhds_unique d e), ?_⟩
    simp only [div_eq_mul_inv, abs_mul, abs_inv]
    exact d.abs.pos_mul_atTop (abs_pos.mpr (sub_ne_zero.mpr hL)) (tendsto_inv_nhdsGT_zero.comp (tendsto_abs_nhdsNE_zero.mono_left hl))
  by_cases h : L₁ = f a
  · exact .inr (key _ L₂ (nhdsWithin_mono _ fun _ hx => ne_of_gt hx) h₂ fun e => hs (h.trans e.symm))
  · exact .inl (key _ L₁ (nhdsWithin_mono _ fun _ hx => ne_of_lt hx) h₁ h)
example := kviz3_neomejen (f := fun x : ℝ => if x ≤ 0 then 0 else 1) (a := 0) (L₁ := 0) (L₂ := 1)
  (tendsto_const_nhds.congr' (by filter_upwards [self_mem_nhdsWithin] with h (hh : h < 0); simp [hh.le]))
  (tendsto_const_nhds.congr' (by filter_upwards [self_mem_nhdsWithin] with h (hh : 0 < h); simp [hh])) zero_ne_one

/-- Preveri se 4: |x − 2| je zvezna na (0, 5), v 2 pa ni odvedljiva; (x − 2)² je odvedljiva na (0, 5) in
ima v 2 odvod 0.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz4
besedilo: »Odvedljivost ne izključuje vodoravne tangente: $(x - 2)^2$ je odvedljiva na $(0, 5)$, pa je njen odvod pri $x = 2$ enak $0$.« -/
theorem kviz4 :
    ContinuousOn (fun x : ℝ => |x - 2|) (Ioo 0 5) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x - 2|) 2 ∧
    DifferentiableOn ℝ (fun x : ℝ => (x - 2) ^ 2) (Ioo 0 5) ∧
    HasDerivAt (fun x : ℝ => (x - 2) ^ 2) 0 2 := by
  exact ⟨by fun_prop, ni_odvedljiva_vogal (g := fun t => 2 - t) (k := fun t => t - 2) one_pos
    (fun t _ h => by rw [abs_of_nonpos (by linarith)]; ring) (fun t h _ => abs_of_nonneg (by linarith))
    ((hasDerivAt_id' 2).const_sub 2) ((hasDerivAt_id' 2).sub_const 2) (by norm_num), by fun_prop,
    (((hasDerivAt_id' (2:ℝ)).sub_const 2).pow 2).congr_deriv (by norm_num)⟩

/-- Preveri se 4, povratna informacija: |x − 2| je zvezna na (0, 5), v 2 pa ima vogal (naklona −1 in 1).
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz4-obrat
besedilo: »Obrat ne velja: $\lvert x - 2 \rvert$ je zvezna na $(0, 5)$, v $x = 2$ pa ima vogal.« -/
theorem kviz4_obrat : ContinuousOn (fun x : ℝ => |x - 2|) (Ioo 0 5) ∧ (2:ℝ) ∈ Ioo (0:ℝ) 5 ∧
    HasDerivWithinAt (fun x : ℝ => |x - 2|) (-1) (Iic 2) 2 ∧ HasDerivWithinAt (fun x : ℝ => |x - 2|) 1 (Ici 2) 2 ∧
    ¬ DifferentiableAt ℝ (fun x : ℝ => |x - 2|) 2 := by
  have hs := strani (f := fun x : ℝ => |x - 2|) (g := fun t => 2 - t) (k := fun t => t - 2) (a := 2) one_pos
    (fun t _ h => by rw [abs_of_nonpos (by linarith)]; ring) (fun t h _ => abs_of_nonneg (by linarith))
    ((hasDerivAt_id' 2).const_sub 2) ((hasDerivAt_id' 2).sub_const 2)
  exact ⟨kviz4.1, by norm_num, hs.1, hs.2, kviz4.2.1⟩

/-- Preveri se 5: smerni koeficient tangente na x² + y² = 25 v (−3, 4) je −(−3)/4 = 3/4 = 0,75.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz5
besedilo: »$y' = -\frac{x}{y} = -\frac{-3}{4} = \frac{3}{4} = 0{,}75$.« -/
theorem kviz5 : -(-3:ℝ) / 4 = 3 / 4 ∧ (3:ℝ) / 4 = 0.75 := by norm_num

/-- Pomožna trditev: zgornji lok krožnice x² + y² = 25 ima v x = −3 višino 4 in odvod 3/4.
pomozno -/
theorem lok_v_minus_3 : √(25 - (-3:ℝ) ^ 2) = 4 ∧ deriv (fun x : ℝ => √(25 - x ^ 2)) (-3) = 3 / 4 := by
  have s : √(25 - (-3:ℝ) ^ 2) = 4 := by
    rw [show (25:ℝ) - (-3) ^ 2 = 4 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  exact ⟨s, by rw [(zgornji_lok (-3) (by norm_num)).deriv, s]; norm_num⟩

/-- Preveri se 5, odgovor −0,75: to je smerni koeficient v (3, 4); v (−3, 4) je 0,75.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz5-druga-tocka
besedilo: »To je smerni koeficient v točki $(3, 4)$. Pozor na minus pri $x = -3$.« -/
theorem kviz5_druga_tocka : (√(25 - (3:ℝ) ^ 2) = 4 ∧ deriv (fun x : ℝ => √(25 - x ^ 2)) 3 = -0.75) ∧
    √(25 - (-3:ℝ) ^ 2) = 4 ∧ deriv (fun x : ℝ => √(25 - x ^ 2)) (-3) = 0.75 :=
  ⟨⟨krog_lok_v_3.2.2, by rw [krog_lok_v_3.1.deriv]; norm_num⟩, lok_v_minus_3.1,
    by rw [lok_v_minus_3.2]; norm_num⟩

/-- Preveri se 5, odgovor −1,33: 4/(−3) je naklon polmera do (−3, 4), tangenta z naklonom 3/4 je nanj pravokotna.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz5-polmer
besedilo: »To je naklon polmera do točke, $\frac{4}{-3}$. Tangenta je nanj pravokotna.« -/
theorem kviz5_polmer : ((4:ℝ) - 0) / (-3 - 0) = 4 / -3 ∧ (-1.335:ℝ) < 4 / -3 ∧ (4:ℝ) / -3 < -1.325 ∧
    4 / -3 * deriv (fun x : ℝ => √(25 - x ^ 2)) (-3) = -1 := by
  rw [lok_v_minus_3.2]; norm_num

/-- Preveri se 5, odgovor 1,33: −y/x = 4/3 ≈ 1,33 je obrnjen ulomek; odvod v (−3, 4) je −x/y = 3/4 in ne 4/3.
trditev: MAT-SS-4/odvedljivost-in-implicitni-odvod#kviz5-obrnjen
besedilo: »Obrnil si ulomek: $y' = -\frac{x}{y}$, ne $-\frac{y}{x}$.« -/
theorem kviz5_obrnjen : -((4:ℝ) / -3) = 4 / 3 ∧ (1.325:ℝ) < 4 / 3 ∧ (4:ℝ) / 3 < 1.335 ∧
    deriv (fun x : ℝ => √(25 - x ^ 2)) (-3) = -(-3 / 4) ∧ deriv (fun x : ℝ => √(25 - x ^ 2)) (-3) ≠ 4 / 3 := by
  rw [lok_v_minus_3.2]; norm_num

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
example := krog_implicitno (hy := krog_lok_v_3.1) (he := krog_lok_v_3.2.1)
example : True :=
  have w := elipsa_lok.choose_spec.choose_spec
  (fun _ => trivial) (elipsa_implicitno (hy := w.1) (he := w.2.2))
example : True :=
  have w := krivulja7_lok.choose_spec.choose_spec
  (fun _ => trivial) (primer4_implicitno (hy := w.1) (he := w.2.2))
example : True :=
  have w := K_lok.choose_spec.choose_spec
  (fun _ => trivial) (matura3a (hy := w.1) (he := w.2.2))

end Evklid.Lekcije.MAT_SS_4.OdvedljivostInImplicitniOdvod
