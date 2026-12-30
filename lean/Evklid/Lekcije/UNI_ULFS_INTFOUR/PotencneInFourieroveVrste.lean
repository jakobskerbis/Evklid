/-
vir: content/lessons/UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste.md
sha256: 69e0275d31be9ad2ff2c94606040e589ed7bf1c1c648f2ac2a69f0e89009ec22
Model: `V0 a S` in `V1 a S` pomenita ∑_{n≥0} aₙ = S in ∑_{n≥1} aₙ = S (limita delnih vsot), `K0 a`, `K1 a` konvergenco take vrste, `¬ K1 a` divergenco. `EK f g D` je enakomerna konvergenca iz definicije lekcije, `DV u N` delna vsota s prvimi N členi, zato je ostanek po N členih ∑ po indeksih od N naprej (lekcija šteje s_N do vključno N). `Polmer c x₀ R`: absolutna konvergenca za |x − x₀| < R, divergenca za > R, R ∈ [0, ∞]. `aK f T n`, `bK f T n` sta Fourierova koeficienta z ω₀ = 2π/T, `FD` delna vsota Fourierove vrste. Lihi n je pisan kot 2k + 1, k ≥ 0. Pogoj »odsekoma gladka« je zapisan s tem, kar dokaz rabi: odvod obstaja povsod razen v končno mnogo točkah periode in je integrabilen skupaj s kvadratom. Funkcije iz primerov so podane na eni periodi; napetost stikala je periodična (ulomljeni del t/T). Enote so izpuščene, približki so dokazani z mejami pol enote zadnjega mesta.
Lean: 1/0 = 0, zato je člen z n = 0 v vrstah z 1/n enak 0 in ne vpliva na vsoto.
Ni v Leanu: Dirichletov izrek za splošno odsekoma gladko funkcijo (vsota je dokazana za napetost stikala, hranilnik in odmikač, tudi v skoku; za zvezne funkcije je dokazana enakomerna konvergenca k f), Gibbsov pojav in vrednosti 9 % skoka ter 26,1 V, splošni izrek o členoma odvajanju (dokazan je za potenčne vrste), primer sin(nx)/n iz 3. koraka, vsota v kompleksnem zapisu (dokazana je zveza γₙ = (aₙ − ibₙ)/2), preglednica gladkost–hitrost padanja koeficientov, da vrsta odvodov toka ob preklopu ne konvergira enakomerno in da tok tam nima odvoda, Cauchy-Hadamardova formula in Abelov izrek v splošnem, najboljši približek v povprečju, zvezna funkcija z divergentno Fourierovo vrsto, vsote kvadratov b_n iz Naloge 2 izpeljane iz Parsevala (enakost je dokazana z izračunom obeh strani), zgodbe, risbe, uporaba v stroki, navodila.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_INTFOUR.PotencneInFourieroveVrste

open Filter Topology Real MeasureTheory Set
open scoped ENNReal

/-- ∑_{n≥0} aₙ = S. -/
def V0 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a k) atTop (𝓝 S)

/-- ∑_{n≥1} aₙ = S. -/
def V1 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 S)

/-- Vrsta ∑_{n≥0} aₙ konvergira. -/
def K0 (a : ℕ → ℝ) : Prop := ∃ S, V0 a S

/-- Vrsta ∑_{n≥1} aₙ konvergira. -/
def K1 (a : ℕ → ℝ) : Prop := ∃ S, V1 a S

/-- Enakomerna konvergenca fₙ → g na D, kot v lekciji: N je neodvisen od x. -/
def EK (f : ℕ → ℝ → ℝ) (g : ℝ → ℝ) (D : Set ℝ) : Prop := ∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ x ∈ D, |f n x - g x| < ε

/-- Delna vsota: prvih N členov vrste funkcij. -/
def DV (u : ℕ → ℝ → ℝ) (N : ℕ) (x : ℝ) : ℝ := ∑ n ∈ Finset.range N, u n x

/-! ## Pomožni izreki o vrstah -/
/-- pomozno -/ theorem v0 {a : ℕ → ℝ} {S : ℝ} (h : HasSum a S) : V0 a S := h.tendsto_sum_nat
/-- pomozno -/ theorem v1 {a : ℕ → ℝ} {S : ℝ} (h : HasSum (fun n => a (n + 1)) S) : V1 a S := h.tendsto_sum_nat
/-- pomozno -/ theorem v1_v0 {a : ℕ → ℝ} {S : ℝ} : V1 a S ↔ V0 a (a 0 + S) := by
  (unfold V0 V1; rw [← tendsto_add_atTop_iff_nat (f := fun n => ∑ k ∈ Finset.range n, a k) 1]); simp only [Finset.sum_range_succ']
  constructor
  · intro h; rw [add_comm]; exact h.add_const _
  · intro h; simpa using h.sub_const (a 0)
/-- pomozno -/ theorem k1_k0 {a : ℕ → ℝ} : K1 a ↔ K0 a := ⟨fun ⟨_, h⟩ => ⟨_, v1_v0.mp h⟩, fun ⟨S, h⟩ => ⟨S - a 0, v1_v0.mpr (by simpa using h)⟩⟩
/-- pomozno -/ theorem k0_sum {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : K0 a ↔ Summable a := ⟨fun ⟨S, h⟩ => ⟨S, (hasSum_iff_tendsto_nat_of_nonneg h0 S).mpr h⟩, fun h => ⟨_, v0 h.hasSum⟩⟩
/-- pomozno -/ theorem k1_sum {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : K1 a ↔ Summable a := k1_k0.trans (k0_sum h0)
/-- pomozno -/ theorem k0a {a : ℕ → ℝ} : (K0 fun n => |a n|) ↔ Summable a := (k0_sum fun _ => abs_nonneg _).trans summable_abs_iff
/-- pomozno -/ theorem en0 {a : ℕ → ℝ} {S T : ℝ} (h : V0 a S) (h' : V0 a T) : S = T := tendsto_nhds_unique h h'
/-- Členi konvergentne vrste gredo proti 0.
pomozno -/
theorem pot {a : ℕ → ℝ} (h : K0 a) : Tendsto a atTop (𝓝 0) := by obtain ⟨S, h⟩ := h; have h1 := (h.comp (tendsto_add_atTop_nat 1)).sub h; rw [sub_self] at h1; exact h1.congr fun n => by simp [Finset.sum_range_succ]
/-- pomozno -/ theorem harm : ¬ K1 fun n => 1 / (n : ℝ) := by rw [k1_sum fun n => by positivity]; exact Real.not_summable_one_div_natCast
/-- pomozno -/ theorem lim1n : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
/-- pomozno -/ theorem ekU {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} {D : Set ℝ} : EK f g D ↔ TendstoUniformlyOn f g atTop D := by rw [Metric.tendstoUniformlyOn_iff]; simp only [EK, eventually_atTop, dist_comm (g _), Real.dist_eq]
/-- pomozno -/ theorem ekP {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} {D : Set ℝ} (h : EK f g D) {x : ℝ} (hx : x ∈ D) : Tendsto (fun n => f n x) atTop (𝓝 (g x)) := (ekU.mp h).tendsto_at hx
/-- pomozno -/ theorem ekM {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} {D E : Set ℝ} (h : EK f g D) (hE : E ⊆ D) : EK f g E := fun e he => (h e he).imp fun _ H n hn x hx => H n hn x (hE hx)
/-- Weierstrassov kriterij z oceno ostanka.
pomozno -/
theorem weier {u : ℕ → ℝ → ℝ} {M : ℕ → ℝ} {D : Set ℝ} (h : ∀ n, ∀ x ∈ D, |u n x| ≤ M n) (hM : Summable M) : (∀ x ∈ D, Summable fun n => u n x) ∧ EK (DV u) (fun x => ∑' n, u n x) D ∧ (∀ x ∈ D, ∀ N, |(∑' n, u n x) - DV u N x| ≤ ∑' n, M (N + n)) := by
  (have hs : ∀ x ∈ D, Summable fun n => u n x := fun x hx => Summable.of_norm_bounded hM fun n => h n x hx); refine ⟨hs, ekU.mpr (tendstoUniformlyOn_tsum_nat hM h), fun x hx N => ?_⟩
  (have e := (hs x hx).sum_add_tsum_nat_add N; have : (∑' n, u n x) - DV u N x = ∑' n, u (n + N) x := by rw [← e, DV]; ring); rw [this]
  simp only [add_comm N]; have s1 : Summable fun n => ‖u (n + N) x‖ := Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun n => h (n + N) x hx) ((summable_nat_add_iff N).mpr hM)
  exact (norm_tsum_le_tsum_norm s1).trans (s1.tsum_le_tsum (fun n => h (n + N) x hx) ((summable_nat_add_iff N).mpr hM))

/-! ## Razlaga 1–4: konvergenca zaporedij in vrst funkcij -/
/-- Razlaga 1: xⁿ → 0 za 0 ≤ x < 1 in 1ⁿ = 1, vse fₙ so zvezne, limitna funkcija pa v točki 1 ni zvezna.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#limita-potence
besedilo: »Pri vsakem fiksnem $x < 1$ gre $x^n \to 0$, pri $x = 1$ pa je vrednost ves čas $1$. Limitna funkcija je torej $0$ na $[0, 1)$ in $1$ v točki $1$. Vse $f_n$ so zvezne, limita pa ima skok.« -/
theorem limita_potence : (∀ x : ℝ, 0 ≤ x → x < 1 → Tendsto (fun n : ℕ => x ^ n) atTop (𝓝 0)) ∧ (∀ n : ℕ, (1 : ℝ) ^ n = 1) ∧ (∀ n : ℕ, Continuous fun x : ℝ => x ^ n) ∧ ∀ g : ℝ → ℝ, (∀ x ∈ Icc (0 : ℝ) 1, Tendsto (fun n : ℕ => x ^ n) atTop (𝓝 (g x))) →
      (∀ x ∈ Ico (0 : ℝ) 1, g x = 0) ∧ g 1 = 1 ∧ ¬ ContinuousWithinAt g (Icc 0 1) 1 := by
  (refine ⟨fun x h h1 => tendsto_pow_atTop_nhds_zero_of_lt_one h h1, one_pow, fun n => continuous_pow n, fun g hg => ?_⟩); have h0 : ∀ x ∈ Ico (0 : ℝ) 1, g x = 0 := fun x hx =>
    tendsto_nhds_unique (hg x ⟨hx.1, hx.2.le⟩) (tendsto_pow_atTop_nhds_zero_of_lt_one hx.1 hx.2)
  (have h1 : g 1 = 1 := tendsto_nhds_unique (hg 1 (by simp)) (by simp)); refine ⟨h0, h1, fun hc => ?_⟩
  have a : Tendsto g (𝓝[Ico 0 1] 1) (𝓝 1) := by (have := hc.tendsto.mono_left (nhdsWithin_mono (1 : ℝ) (show Ico (0 : ℝ) 1 ⊆ Icc 0 1 from fun y hy => ⟨hy.1, hy.2.le⟩))); rwa [h1] at this
  (have b : Tendsto g (𝓝[Ico 0 1] 1) (𝓝 0) := tendsto_const_nhds.congr' (by filter_upwards [self_mem_nhdsWithin] with x hx using (h0 x hx).symm)); have : (𝓝[Ico (0 : ℝ) 1] 1).NeBot := by rw [← mem_closure_iff_nhdsWithin_neBot, closure_Ico (by norm_num)]; simp
  exact one_ne_zero (tendsto_nhds_unique a b)
/-- pomozno -/ theorem limP : ∀ x ∈ Icc (0 : ℝ) 1, Tendsto (fun n : ℕ => x ^ n) atTop (𝓝 (if x < 1 then 0 else 1)) := fun x hx => by
  split_ifs with h
  · exact tendsto_pow_atTop_nhds_zero_of_lt_one hx.1 h
  · have : x = 1 := le_antisymm hx.2 (not_lt.mp h); subst this; simp
example := limita_potence.1 (1 / 2) (by norm_num) (by norm_num)
example := limita_potence.2.2.2 (fun x => if x < 1 then 0 else 1) limP
/-- Razlaga 1, hitri preizkus: najmanjši n z 0,5ⁿ < 0,1 je 4, najmanjši n z 0,99ⁿ < 0,1 je 230.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#najmanjsi-n
besedilo: »Že $n = 4$, saj je $0{,}5^4 = 0{,}0625$. Pri $x = 0{,}99$ jih potrebuješ $230$.« -/
theorem najmanjsi_n : IsLeast {n : ℕ | (0.5 : ℝ) ^ n < 0.1} 4 ∧ (0.5 : ℝ) ^ 4 = 0.0625 ∧ IsLeast {n : ℕ | (0.99 : ℝ) ^ n < 0.1} 230 := by
  refine ⟨⟨by simp only [mem_ofPred_eq]; norm_num, fun n hn => ?_⟩, by norm_num, ⟨by simp only [mem_ofPred_eq]; norm_num, fun n hn => ?_⟩⟩
  all_goals
    by_contra h; push Not at h; simp only [mem_ofPred_eq] at hn
  · (have := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 0.5) (by norm_num) (show n ≤ 3 by omega)); norm_num at this hn; linarith
  · (have := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 0.99) (by norm_num) (show n ≤ 229 by omega)); have h2 : (0.1 : ℝ) < 0.99 ^ 229 := by norm_num
    linarith
/-- Razlaga 2: enakomerna konvergenca je enakovredna temu, da gre supremum razlik proti 0 (supremum je v [0, ∞], zato je pogoj smiseln tudi pri neomejenih razlikah).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#enakomerna-supremum
besedilo: »Zaporedje $f_n$ konvergira k $f$ na $D$ **enakomerno**, če za vsak $\varepsilon > 0$ obstaja $N$, neodvisen od $x$, da je $|f_n(x) - f(x)| < \varepsilon$ za vse $n \ge N$ in vse $x \in D$. Enakovreden pogoj je« -/
theorem enakomerna_supremum (f : ℕ → ℝ → ℝ) (g : ℝ → ℝ) (D : Set ℝ) : (∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ x ∈ D, |f n x - g x| < ε) ↔ Tendsto (fun n => ⨆ x ∈ D, ENNReal.ofReal |f n x - g x|) atTop (𝓝 0) := by
  rw [ENNReal.tendsto_atTop_zero]; constructor
  · intro h e he; by_cases ht : e = ⊤
    · exact ⟨0, fun n _ => ht ▸ le_top⟩
    obtain ⟨N, hN⟩ := h e.toReal (ENNReal.toReal_pos he.ne' ht); exact ⟨N, fun n hn => iSup₂_le fun x hx => (ENNReal.ofReal_le_ofReal (hN n hn x hx).le).trans (ENNReal.ofReal_toReal ht).le⟩
  · (intro h e he; obtain ⟨N, hN⟩ := h (ENNReal.ofReal (e / 2)) (by simpa using he)); refine ⟨N, fun n hn x hx => ?_⟩
    (have := (le_iSup₂ (f := fun x (_ : x ∈ D) => ENNReal.ofReal |f n x - g x|) x hx).trans (hN n hn)); have := (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp this
    linarith
example := enakomerna_supremum (fun n x => x ^ n) (fun _ => 0) (Icc 0 0.9)
/-- Supremum xⁿ na [0, a] je aⁿ; na [0, 1) je 1, ki ni dosežen pri n ≥ 1.
pomozno -/
theorem supP (n : ℕ) : IsLUB ((fun x : ℝ => x ^ n) '' Ico 0 1) 1 := by
  (refine ⟨by rintro _ ⟨x, hx, rfl⟩; exact pow_le_one₀ hx.1 hx.2.le, fun b hb => ?_⟩); have hc : Tendsto (fun x : ℝ => x ^ n) (𝓝[Ico 0 1] 1) (𝓝 1) := by simpa using ((continuous_pow n).tendsto (1 : ℝ)).mono_left nhdsWithin_le_nhds
  (have : (𝓝[Ico (0 : ℝ) 1] 1).NeBot := by rw [← mem_closure_iff_nhdsWithin_neBot, closure_Ico (by norm_num)]; simp); exact le_of_tendsto hc (by filter_upwards [self_mem_nhdsWithin] with x hx using hb ⟨x, hx, rfl⟩)
/-- pomozno -/ theorem neP : ¬ EK (fun n x => x ^ n) (fun _ => 0) (Ico 0 1) := fun h => by
  (obtain ⟨N, hN⟩ := h (1 / 2) (by norm_num)); have : (1 : ℝ) ≤ 1 / 2 := (supP N).2 (by rintro _ ⟨x, hx, rfl⟩; have := hN N le_rfl x hx; rw [sub_zero, abs_of_nonneg (pow_nonneg hx.1 _)] at this; exact this.le)
  norm_num at this
/-- Razlaga 2, hitri preizkus: na [0; 0,9] je supremum 0,9ⁿ → 0 in konvergenca je enakomerna; na [0, 1) je supremum pri vsakem n enak 1 in konvergenca ni enakomerna.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#hitri-preizkus-enakomerna
besedilo: »Da: supremum je $0{,}9^n \to 0$. Na $[0, 1)$ ne, ker je supremum pri vsakem $n$ enak $1$.« -/
theorem hitri_enakomerna : (∀ n : ℕ, IsGreatest ((fun x : ℝ => x ^ n) '' Icc 0 0.9) (0.9 ^ n)) ∧ Tendsto (fun n : ℕ => (0.9 : ℝ) ^ n) atTop (𝓝 0) ∧ EK (fun n x => x ^ n) (fun _ => 0) (Icc 0 0.9) ∧ (∀ n : ℕ, IsLUB ((fun x : ℝ => x ^ n) '' Ico 0 1) 1) ∧
    ¬ EK (fun n x => x ^ n) (fun _ => 0) (Ico 0 1) := by
  (have h9 : Tendsto (fun n : ℕ => (0.9 : ℝ) ^ n) atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)); refine ⟨fun n => ⟨⟨0.9, by norm_num, rfl⟩, ?_⟩, h9, fun e he => ?_, supP, neP⟩
  · rintro _ ⟨x, hx, rfl⟩; exact pow_le_pow_left₀ hx.1 hx.2 n
  · (obtain ⟨N, hN⟩ := eventually_atTop.mp (h9.eventually (gt_mem_nhds he)); refine ⟨N, fun n hn x hx => ?_⟩); rw [sub_zero, abs_of_nonneg (pow_nonneg hx.1 _)]
    exact (pow_le_pow_left₀ hx.1 hx.2 n).trans_lt (hN n hn)
/-- pomozno -/ theorem zvl {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} {D : Set ℝ} (hf : ∀ n, ContinuousOn (f n) D) (h : EK f g D) : ContinuousOn g D := (ekU.mp h).continuousOn (Frequently.of_forall hf)
/-- Razlaga 3: enakomerna limita zveznih funkcij je zvezna.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#zveznost-limite
besedilo: »**Izrek (zveznost limite).** Če so $f_n$ zvezne na $D$ in konvergirajo k $f$ enakomerno, je $f$ zvezna na $D$.« -/
theorem zveznost_limite {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} {D : Set ℝ} (hf : ∀ n, ContinuousOn (f n) D) (h : EK f g D) : ContinuousOn g D := zvl hf h
example := zveznost_limite (fun n => (continuous_pow n).continuousOn) hitri_enakomerna.2.2.1
/-- Razlaga 3, dokaz: razlika je največ vsota treh delov; če je |fₙ − f| < ε/3 na D in |fₙ(x) − fₙ(a)| < ε/3, je |f(x) − f(a)| < ε.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#tri-tretjine
besedilo: »Razliko $|f(x) - f(a)|$ ocenimo s tremi deli: $|f(x) - f_n(x)|$, $|f_n(x) - f_n(a)|$ in $|f_n(a) - f(a)|$. Vsak je manjši od $\frac{\varepsilon}{3}$, po trikotniški neenakosti je zato $|f(x) - f(a)| < \varepsilon$.« -/
theorem tri_tretjine {F g : ℝ → ℝ} {D : Set ℝ} {ε a x : ℝ} (h : ∀ y ∈ D, |F y - g y| < ε / 3) (ha : a ∈ D) (hx : x ∈ D) (hF : |F x - F a| < ε / 3) :
    |g x - g a| ≤ |g x - F x| + |F x - F a| + |F a - g a| ∧ |g x - F x| < ε / 3 ∧ |F a - g a| < ε / 3 ∧ |g x - g a| < ε := by
  (have h1 : |g x - F x| < ε / 3 := by rw [abs_sub_comm]; exact h x hx); have h2 := h a ha
  (have h3 : |g x - g a| ≤ |g x - F x| + |F x - F a| + |F a - g a| := by (rw [show g x - g a = (g x - F x) + (F x - F a) + (F a - g a) by ring]); exact (abs_add_le _ _).trans (by gcongr; exact abs_add_le _ _)); exact ⟨h3, h1, h2, by linarith⟩
example := tri_tretjine (F := fun x => x) (g := fun x => x + 0.1) (D := Icc 0 1) (ε := 1) (a := 0) (x := 0.2) (fun y _ => by norm_num [abs_of_pos, abs_of_neg]) (by norm_num) (by norm_num) (by norm_num [abs_of_pos])
/-- pomozno -/ theorem dvc {u : ℕ → ℝ → ℝ} {D : Set ℝ} (hu : ∀ n, ContinuousOn (u n) D) (N : ℕ) : ContinuousOn (DV u N) D := continuousOn_finsetSum _ fun n _ => hu n
/-- pomozno -/ theorem intlim {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ∀ n, ContinuousOn (f n) (Icc a b)) (h : EK f g (Icc a b)) : Tendsto (fun n => ∫ x in a..b, f n x) atTop (𝓝 (∫ x in a..b, g x)) := by
  (have hg := zvl hf h; rw [Metric.tendsto_atTop]; intro e he; obtain ⟨N, hN⟩ := h (e / (b - a + 1)) (div_pos he (by linarith))); refine ⟨N, fun n hn => ?_⟩
  rw [Real.dist_eq, ← intervalIntegral.integral_sub ((hf n).intervalIntegrable_of_Icc hab) (hg.intervalIntegrable_of_Icc hab)]; have := intervalIntegral.norm_integral_le_of_norm_le_const (a := a) (b := b) (f := fun x => f n x - g x) (C := e / (b - a + 1))
    fun x hx => (hN n hn x (by rw [uIoc_of_le hab] at hx; exact ⟨hx.1.le, hx.2⟩)).le
  (refine lt_of_le_of_lt this ?_; rw [abs_of_nonneg (by linarith), div_mul_eq_mul_div, div_lt_iff₀ (by linarith)]); nlinarith
/-- Razlaga 3: enakomerno konvergentno vrsto zveznih funkcij smemo integrirati členoma.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#clenoma-integral
besedilo: »Če $\sum u_n$ konvergira enakomerno, jo smemo na $[a, b]$ integrirati členoma: $\int_a^b \sum u_n\,dx = \sum \int_a^b u_n\,dx$.« -/
theorem clenoma_integral {u : ℕ → ℝ → ℝ} {s : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hu : ∀ n, ContinuousOn (u n) (Icc a b)) (h : EK (DV u) s (Icc a b)) : V0 (fun n => ∫ x in a..b, u n x) (∫ x in a..b, s x) := by
  (refine (intlim hab (dvc hu) h).congr fun N => ?_); simp only [DV]
  exact intervalIntegral.integral_finsetSum fun n _ => (hu n).intervalIntegrable_of_Icc hab
/-- Razlaga 4, Weierstrassov kriterij: iz |u_n(x)| ≤ M_n na D in konvergence ∑ M_n sledi absolutna in enakomerna konvergenca na D.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#weierstrass
besedilo: »Če je $|u_n(x)| \le M_n$ za vse $x \in D$ in vse $n$ ter številska vrsta $\sum M_n$ konvergira, potem $\sum u_n(x)$ konvergira na $D$ absolutno in enakomerno.« -/
theorem weierstrass {u : ℕ → ℝ → ℝ} {M : ℕ → ℝ} {D : Set ℝ} (h : ∀ x ∈ D, ∀ n, |u n x| ≤ M n) (hM : Summable M) : (∀ x ∈ D, K0 fun n => |u n x|) ∧ ∃ s : ℝ → ℝ, EK (DV u) s D := have w := weier (fun n x hx => h x hx n) hM
  ⟨fun x hx => k0a.mpr (w.1 x hx), _, w.2.1⟩
/-- pomozno -/ theorem gx (n : ℕ) (x : ℝ) (hx : x ∈ Icc (0 : ℝ) (1 / 2)) : |x ^ n| ≤ (1 / 2) ^ n := by rw [abs_of_nonneg (pow_nonneg hx.1 _)]; exact pow_le_pow_left₀ hx.1 hx.2 n
example := weierstrass (u := fun n x => x ^ n) (D := Icc 0 (1 / 2)) (fun x hx n => gx n x hx) summable_geometric_two
example := clenoma_integral (u := fun n x => x ^ n) (s := fun x => ∑' n : ℕ, x ^ n) (a := 0) (b := 1 / 2) (by norm_num) (fun n => (continuous_pow n).continuousOn) (weier gx summable_geometric_two).2.1
/-- Razlaga 4, dokaz: |s(x) − s_N(x)| ≤ vsota M_n po členih od N naprej (s_N ima tu N členov); ta meja ni odvisna od x in gre proti 0.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#weierstrass-ocena
besedilo: »$$|s(x) - s_N(x)| \le \sum_{n > N} M_n.$$« -/
theorem weierstrass_ocena {u : ℕ → ℝ → ℝ} {M : ℕ → ℝ} {D : Set ℝ} (h : ∀ x ∈ D, ∀ n, |u n x| ≤ M n) (hM : Summable M) : (∀ x ∈ D, ∀ s N, V0 (fun n => u n x) s → |s - DV u N x| ≤ ∑' n, M (N + n)) ∧ Tendsto (fun N => ∑' n, M (N + n)) atTop (𝓝 0) := by
  (have w := weier (fun n x hx => h x hx n) hM); refine ⟨fun x hx s N hs => ?_, by simpa only [add_comm] using tendsto_sum_nat_add M⟩
  rw [en0 hs (v0 (w.1 x hx).hasSum)]; exact w.2.2 x hx N
example := (weierstrass_ocena (u := fun n x => x ^ n) (D := Icc 0 (1 / 2)) (fun x hx n => gx n x hx) summable_geometric_two).1 (1 / 2) (by norm_num) 2 3 (by simpa using v0 hasSum_geometric_two)
/-- pomozno -/ theorem s2 : Summable fun n : ℕ => 1 / (n : ℝ) ^ 2 := Real.summable_one_div_nat_pow.mpr one_lt_two
/-- Razlaga 4, hitri preizkus: ∑ cos(nx)/n² konvergira enakomerno na ℝ z M_n = 1/n²; vsaka meja M_n za sin(nx)/n na ℝ ima divergentno vrsto, ker je sup |sin nx| = 1, zato kriterij odpove. (Člen pri n = 0 je v Leanu 0.)
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#hitri-preizkus-weierstrass
besedilo: »Da, z $M_n = \frac{1}{n^2}$. Pri $\sum \frac{\sin nx}{n}$ kriterij odpove, ker $\sum \frac1n$ divergira« -/
theorem hitri_weierstrass : (∀ n : ℕ, ∀ x : ℝ, |cos (n * x) / n ^ 2| ≤ 1 / n ^ 2) ∧ (K1 fun n => 1 / (n : ℝ) ^ 2) ∧ (∃ s, EK (DV fun n x => cos (n * x) / n ^ 2) s univ) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧
    ∀ M : ℕ → ℝ, (∀ n : ℕ, ∀ x : ℝ, |sin (n * x) / n| ≤ M n) → ¬ K1 M := by
  have h : ∀ n : ℕ, ∀ x : ℝ, |cos (n * x) / n ^ 2| ≤ 1 / n ^ 2 := fun n x => by (rw [abs_div, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) ^ 2)]); exact div_le_div_of_nonneg_right (abs_cos_le_one _) (by positivity)
  (refine ⟨h, (k1_sum fun n => by positivity).mpr s2, ⟨_, (weier (D := univ) (fun n x _ => h n x) s2).2.1⟩, harm, fun M hM hk => harm ?_⟩); have h0 : ∀ n, 0 ≤ M n := fun n => (abs_nonneg _).trans (hM n 0)
  (refine (k1_sum fun n => by positivity).mpr (Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) ((k1_sum h0).mp hk))); rcases Nat.eq_zero_or_pos n with rfl | hn
  · simpa using h0 0
  · (have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); have := hM n (π / 2 / n)
    rwa [mul_div_cancel₀ _ hn', sin_pi_div_two, abs_of_nonneg (by positivity)] at this
example := hitri_weierstrass.2.2.2.2 (fun n => 1 / (n : ℝ)) (fun n x => by rw [abs_div, Nat.abs_cast]; exact div_le_div_of_nonneg_right (abs_sin_le_one _) (Nat.cast_nonneg _))

/-! ## Razlaga 5 in 6: potenčne vrste -/
/-- R ∈ [0, ∞] je konvergenčni polmer vrste ∑_{n≥0} cₙ(x − x₀)ⁿ: absolutna konvergenca za |x − x₀| < R, divergenca za |x − x₀| > R. -/
def Polmer (c : ℕ → ℝ) (x₀ : ℝ) (R : ℝ≥0∞) : Prop := (∀ x : ℝ, ENNReal.ofReal |x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧ ∀ x : ℝ, R < ENNReal.ofReal |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n
/-- pomozno -/ theorem jedro {c : ℕ → ℝ} {x₀ x₁ r : ℝ} (h : K0 fun n => c n * (x₁ - x₀) ^ n) (hr0 : 0 ≤ r) (hr : r < |x₁ - x₀|) : ∃ K : ℝ, (∀ n, |c n| * |x₁ - x₀| ^ n ≤ K) ∧ (∀ n, ∀ x ∈ Icc (x₀ - r) (x₀ + r), |c n * (x - x₀) ^ n| ≤ |c n| * r ^ n ∧
      |c n * (x - x₀) ^ n| ≤ K * (r / |x₁ - x₀|) ^ n) ∧ Summable fun n => K * (r / |x₁ - x₀|) ^ n := by
  have hp : 0 < |x₁ - x₀| := hr0.trans_lt hr; obtain ⟨K, hK⟩ := (pot h).abs.bddAbove_range; have h1 : ∀ n, |c n| * |x₁ - x₀| ^ n ≤ K := fun n => by rw [← abs_pow, ← abs_mul]; exact hK ⟨n, rfl⟩
  (refine ⟨K, h1, fun n x hx => ?_, (summable_geometric_of_lt_one (by positivity) ((div_lt_one hp).mpr hr)).mul_left K⟩); have hxr : |x - x₀| ≤ r := abs_le.mpr ⟨by linarith [hx.1], by linarith [hx.2]⟩
  (have a : |c n * (x - x₀) ^ n| ≤ |c n| * r ^ n := by rw [abs_mul, abs_pow]; gcongr); refine ⟨a, a.trans ?_⟩
  calc |c n| * r ^ n = |c n| * |x₁ - x₀| ^ n * (r / |x₁ - x₀|) ^ n := by rw [div_pow]; field_simp
    _ ≤ K * (r / |x₁ - x₀|) ^ n := by gcongr; exact h1 n
/-- pomozno -/ theorem jd {c : ℕ → ℝ} {x₀ x₁ x : ℝ} (h : K0 fun n => c n * (x₁ - x₀) ^ n) (hx : |x - x₀| < |x₁ - x₀|) : Summable fun n => c n * (x - x₀) ^ n := by
  obtain ⟨K, -, h2, h3⟩ := jedro h (abs_nonneg _) hx; exact Summable.of_norm_bounded h3 fun n => (h2 n x ⟨by linarith [neg_abs_le (x - x₀)], by linarith [le_abs_self (x - x₀)]⟩).2
/-- pomozno -/ theorem polE {c : ℕ → ℝ} {x₀ : ℝ} {R S : ℝ≥0∞} (h : Polmer c x₀ R) (h' : Polmer c x₀ S) : R = S := by
  have key : ∀ R S : ℝ≥0∞, Polmer c x₀ R → Polmer c x₀ S → ¬ R < S := fun R S h h' hl => by
    obtain ⟨t, h1, h2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hl; have e : ENNReal.ofReal |x₀ + t - x₀| = t := by rw [add_sub_cancel_left, NNReal.abs_eq, ENNReal.ofReal_coe_nnreal]
    exact h.2 (x₀ + t) (e ▸ h1) ⟨_, v0 (k0a.mp (h'.1 (x₀ + t) (e ▸ h2))).hasSum⟩
  exact le_antisymm (not_lt.mp (key S R h' h)) (not_lt.mp (key R S h h'))
/-- pomozno -/ theorem polO (c : ℕ → ℝ) (x₀ : ℝ) : ∃ R, Polmer c x₀ R := by
  refine ⟨⨆ (y : ℝ) (_ : K0 fun n => c n * (y - x₀) ^ n), ENNReal.ofReal |y - x₀|, fun x h => ?_, fun x h hk => ?_⟩
  · obtain ⟨y, hy⟩ := lt_iSup_iff.mp h; obtain ⟨hk, hy⟩ := lt_iSup_iff.mp hy; exact k0a.mpr (jd hk (lt_of_not_ge fun h => absurd hy (not_lt.mpr (ENNReal.ofReal_le_ofReal h))))
  · exact absurd h (not_lt.mpr (le_iSup₂_of_le x hk le_rfl))
/-- Znotraj polmera je točka, v kateri vrsta še konvergira.
pomozno -/
theorem vmes {c : ℕ → ℝ} {x₀ r : ℝ} {R : ℝ≥0∞} (h : Polmer c x₀ R) (hr : 0 ≤ r) (hR : ENNReal.ofReal r < R) : ∃ x₁, r < |x₁ - x₀| ∧ K0 fun n => c n * (x₁ - x₀) ^ n := by
  obtain ⟨t, h1, h2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hR; refine ⟨x₀ + t, ?_, _, v0 (k0a.mp (h.1 _ ?_)).hasSum⟩
  · rw [add_sub_cancel_left, NNReal.abs_eq]; rwa [← ENNReal.ofReal_coe_nnreal, ENNReal.ofReal_lt_ofReal_iff_of_nonneg hr] at h1
  · rw [add_sub_cancel_left, NNReal.abs_eq, ENNReal.ofReal_coe_nnreal]; exact h2
/-- Razlaga 5: vsaka potenčna vrsta ima natanko en konvergenčni polmer R ∈ [0, ∞]; na [x₀ − r, x₀ + r] z 0 < r < R konvergira enakomerno.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#konvergencni-polmer
besedilo: »Za vsako potenčno vrsto obstaja natanko en $R \in [0, \infty]$, da vrsta absolutno konvergira za $|x - x_0| < R$ in divergira za $|x - x_0| > R$. Na vsakem $[x_0 - r, x_0 + r]$ z $0 < r < R$ konvergira enakomerno.« -/
theorem konvergencni_polmer (c : ℕ → ℝ) (x₀ : ℝ) : (∃! R : ℝ≥0∞, (∀ x : ℝ, ENNReal.ofReal |x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧ ∀ x : ℝ, R < ENNReal.ofReal |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) ∧
    ∀ R r, Polmer c x₀ R → 0 < r → ENNReal.ofReal r < R → ∃ s, EK (DV fun n x => c n * (x - x₀) ^ n) s (Icc (x₀ - r) (x₀ + r)) := by
  (obtain ⟨R, hR⟩ := polO c x₀; refine ⟨⟨R, hR, fun S hS => polE hS hR⟩, fun R r h hr hl => ?_⟩); obtain ⟨x₁, h1, h2⟩ := vmes h hr.le hl
  obtain ⟨K, -, h3, h4⟩ := jedro h2 hr.le h1; exact ⟨_, (weier (fun n x hx => (h3 n x hx).2) h4).2.1⟩
/-- pomozno -/ theorem g0 : Polmer (fun _ => 1) 0 1 := by
  refine ⟨fun x hx => ?_, fun x hx hk => ?_⟩
  · rw [ENNReal.ofReal_lt_one, sub_zero] at hx; simp only [one_mul, sub_zero]; exact k0a.mpr (summable_geometric_of_abs_lt_one hx)
  · rw [ENNReal.one_lt_ofReal, sub_zero] at hx; have := pot hk; simp only [one_mul, sub_zero] at this; have h2 := this.abs; simp only [abs_pow, abs_zero] at h2; exact absurd (h2.eventually (gt_mem_nhds one_pos)) (by
      simp only [eventually_atTop, not_exists, not_forall]; exact fun N => ⟨N, le_rfl, not_lt.mpr (one_le_pow₀ hx.le)⟩)
example := (konvergencni_polmer (fun _ => 1) 0).2 1 (1 / 2) g0 (by norm_num) (by rw [ENNReal.ofReal_lt_one]; norm_num)
/-- pomozno -/ theorem g12 : K0 fun n => (fun _ => 1 : ℕ → ℝ) n * ((1 / 2 : ℝ) - 0) ^ n := ⟨2, by simpa using v0 hasSum_geometric_two⟩
/-- Razlaga 5, dokaz: |cₙ(x − x₀)ⁿ| ≤ K(r/ρ)ⁿ, vrsta na desni konvergira.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#polmer-ocena
besedilo: »$$|c_n(x - x_0)^n| \le K\left(\frac{r}{\rho}\right)^n.$$« -/
theorem polmer_ocena {c : ℕ → ℝ} {x₀ x₁ r : ℝ} (h : K0 fun n => c n * (x₁ - x₀) ^ n) (hr0 : 0 ≤ r) (hr : r < |x₁ - x₀|) : ∃ K : ℝ, (∀ n x, |x - x₀| ≤ r → |c n * (x - x₀) ^ n| ≤ K * (r / |x₁ - x₀|) ^ n) ∧ K0 fun n => K * (r / |x₁ - x₀|) ^ n := by
  (obtain ⟨K, -, k2, k3⟩ := jedro h hr0 hr; refine ⟨K, fun n x hx => (k2 n x ?_).2, _, v0 k3.hasSum⟩); rw [abs_le] at hx; exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
example := polmer_ocena (c := fun _ => 1) (x₀ := 0) (x₁ := 1 / 2) (r := 1 / 4) g12 (by norm_num) (by norm_num [abs_of_pos])
/-- Polmer iz limite kvocientov, tudi za limiti 0 in ∞.
pomozno -/
theorem polK {c : ℕ → ℝ} {R : ℝ≥0∞} (x₀ : ℝ) (hc : ∀ᶠ n in atTop, c n ≠ 0) (h : Tendsto (fun n => ENNReal.ofReal |c n / c (n + 1)|) atTop (𝓝 R)) : Polmer c x₀ R := by
  have e : (FormalMultilinearSeries.ofScalars ℝ c).radius = R := by
    rw [FormalMultilinearSeries.ofScalars_radius_eq_inv_of_tendsto_ENNReal ℝ c (r := R⁻¹), inv_inv]; refine (tendsto_inv_iff.mpr h).congr' ?_; filter_upwards [hc, (tendsto_add_atTop_nat 1).eventually hc] with n h1 h2
    rw [← ENNReal.ofReal_inv_of_pos (abs_pos.mpr (div_ne_zero h1 h2)), ← abs_inv, inv_div, abs_div, ENNReal.ofReal_div_of_pos (abs_pos.mpr h1)]; rfl
  (have w : ∀ x : ℝ, ENNReal.ofReal |x - x₀| = ((‖x - x₀‖₊ : NNReal) : ℝ≥0∞) := fun x => by rw [← Real.norm_eq_abs, ofReal_norm]; rfl); refine ⟨fun x hx => ?_, fun x hx hk => ?_⟩
  · (rw [w, ← e] at hx; have := (FormalMultilinearSeries.ofScalars ℝ c).summable_norm_mul_pow hx; rw [k0a, ← summable_abs_iff]; refine this.congr fun n => ?_); rw [FormalMultilinearSeries.ofScalars_norm, abs_mul, abs_pow]; rfl
  · (rw [w, ← e] at hx; refine absurd hx (not_lt.mpr ?_); obtain ⟨K, hK⟩ := (pot hk).abs.bddAbove_range; refine FormalMultilinearSeries.le_radius_of_bound _ K fun n => ?_); rw [FormalMultilinearSeries.ofScalars_norm]
    have := hK ⟨n, rfl⟩; simp only [abs_mul, abs_pow] at this; exact this
/-- Razlaga 5: če so koeficienti od nekega n naprej ≠ 0 in obstaja limita |cₙ/cₙ₊₁| (tudi 0 ali ∞), je ta limita konvergenčni polmer.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#polmer-kvocient
besedilo: »$$R = \lim_{n \to \infty}\left|\frac{c_n}{c_{n+1}}\right|$$« -/
theorem polmer_kvocient {c : ℕ → ℝ} {R : ℝ≥0∞} (x₀ : ℝ) (hc : ∃ N, ∀ n ≥ N, c n ≠ 0) (h : Tendsto (fun n => ENNReal.ofReal |c n / c (n + 1)|) atTop (𝓝 R)) : Polmer c x₀ R ∧ ∀ S, Polmer c x₀ S → S = R := have p := polK x₀ (eventually_atTop.mpr hc) h
  ⟨p, fun _ hS => polE hS p⟩
example := polmer_kvocient (c := fun _ => 1) (R := 1) 0 ⟨0, fun _ _ => one_ne_zero⟩ (by simp)
/-- pomozno -/ theorem polR {c : ℕ → ℝ} {R : ℝ} (x₀ : ℝ) (hc : ∀ᶠ n in atTop, c n ≠ 0) (h : Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R)) : Polmer c x₀ (ENNReal.ofReal R) := polK x₀ hc (ENNReal.tendsto_ofReal h)
/-- Območja konvergence treh osnovnih vrst v spremenljivki y.
pomozno -/
theorem obm (y : ℝ) : ((K1 fun n => y ^ n) ↔ |y| < 1) ∧ ((K1 fun n => y ^ n / n) ↔ -1 ≤ y ∧ y < 1) ∧ ((K1 fun n => y ^ n / (n : ℝ) ^ 2) ↔ |y| ≤ 1) := by
  have big : 1 < |y| → ∀ k : ℕ, ¬ K1 fun n => y ^ n / (n : ℝ) ^ k := fun h k hk => by
    have h1 := (pot (k1_k0.mp hk)).abs; have h2 := tendsto_pow_const_div_const_pow_of_one_lt k h; have h3 := h1.mul h2; simp only [abs_zero, zero_mul] at h3; refine one_ne_zero (tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) h3)
    (filter_upwards [eventually_ge_atTop 1] with n hn; have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); have : |y| ≠ 0 := by linarith
    (rw [abs_div, abs_pow, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) ^ k)]); field_simp
  have small : |y| < 1 → ∀ k : ℕ, K1 fun n => y ^ n / (n : ℝ) ^ k := fun h k => by
    refine k1_k0.mpr ⟨_, v0 (Summable.of_norm_bounded_eventually_nat (summable_geometric_of_lt_one (abs_nonneg y) h) ?_).hasSum⟩; filter_upwards [eventually_ge_atTop 1] with n hn
    (rw [Real.norm_eq_abs, abs_div, abs_pow, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) ^ k)]); exact div_le_self (by positivity) (one_le_pow₀ (by exact_mod_cast hn))
  (have b0 := fun h => big h 0); have b1 := fun h => big h 1
  (have b2 := fun h => big h 2); have a0 := fun h => small h 0
  (have a1 := fun h => small h 1); have a2 := fun h => small h 2
  simp only [pow_zero, div_one, pow_one] at b0 b1 a0 a1; have d1 : ∀ y : ℝ, |y| = 1 → ¬ K1 fun n => y ^ n := fun y h hk => by
    have := (pot (k1_k0.mp hk)).abs; simp only [abs_pow, h, one_pow, abs_zero] at this; exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds this)
  have alt : K1 fun n => (-1) ^ n / (n : ℝ) := by
    have ha : Antitone fun n : ℕ => 1 / ((n : ℝ) + 1) := fun m n h => by (have : (m : ℝ) ≤ n := by exact_mod_cast h); exact one_div_le_one_div_of_le (by positivity) (by linarith)
    (obtain ⟨S, hS⟩ := ha.tendsto_alternating_series_of_tendsto_zero tendsto_one_div_add_atTop_nhds_zero_nat; refine ⟨-S, hS.neg.congr fun n => ?_⟩); rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun k _ => by beta_reduce; rw [pow_succ]; push_cast; ring
  refine ⟨⟨fun h => ?_, a0⟩, ⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => not_lt.mp fun h' => b2 h' h, fun h => ?_⟩⟩
  · rcases lt_trichotomy |y| 1 with h1 | h1 | h1
    · exact h1
    · exact absurd h (d1 y h1)
    · exact absurd h (b0 h1)
  · (have h1 := abs_le.mp (not_lt.mp fun h' => b1 h' h)); refine ⟨h1.1, lt_of_le_of_ne h1.2 ?_⟩
    rintro rfl; simp only [one_pow] at h; exact harm h
  · rcases h.1.eq_or_lt with h1 | h1
    · rw [← h1]; exact alt
    · exact a1 (abs_lt.mpr ⟨h1, h.2⟩)
  · (refine k1_k0.mpr ⟨_, v0 (Summable.of_norm_bounded s2 fun n => ?_).hasSum⟩); rw [Real.norm_eq_abs, abs_div, abs_pow, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) ^ 2)]
    exact div_le_div_of_nonneg_right (pow_le_one₀ (abs_nonneg y) h) (by positivity)
/-- Enako za središče a in polmer ρ.
pomozno -/
theorem obmA {a ρ : ℝ} (hρ : 0 < ρ) : {x : ℝ | K1 fun n => (x - a) ^ n / ρ ^ n} = Ioo (a - ρ) (a + ρ) ∧ {x : ℝ | K1 fun n => (x - a) ^ n / (n * ρ ^ n)} = Ico (a - ρ) (a + ρ) ∧
    {x : ℝ | K1 fun n => (x - a) ^ n / ((n : ℝ) ^ 2 * ρ ^ n)} = Icc (a - ρ) (a + ρ) := by
  have e1 : ∀ x : ℝ, (fun n : ℕ => (x - a) ^ n / ρ ^ n) = fun n : ℕ => ((x - a) / ρ) ^ n := fun x => funext fun n => by rw [div_pow]
  have e2 : ∀ x : ℝ, (fun n : ℕ => (x - a) ^ n / (n * ρ ^ n)) = fun n : ℕ => ((x - a) / ρ) ^ n / n := fun x => funext fun n => by rw [div_pow, div_div, mul_comm]
  have e3 : ∀ x : ℝ, (fun n : ℕ => (x - a) ^ n / ((n : ℝ) ^ 2 * ρ ^ n)) = fun n : ℕ => ((x - a) / ρ) ^ n / (n : ℝ) ^ 2 := fun x => funext fun n => by rw [div_pow, div_div, mul_comm]
  refine ⟨?_, ?_, ?_⟩ <;> ext x <;> simp only [mem_ofPred_eq, mem_Ioo, mem_Ico, mem_Icc, e1, e2, e3]
  · rw [(obm _).1, abs_lt, lt_div_iff₀ hρ, div_lt_iff₀ hρ]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · rw [(obm _).2.1, le_div_iff₀ hρ, div_lt_iff₀ hρ]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · rw [(obm _).2.2, abs_le, le_div_iff₀ hρ, div_le_iff₀ hρ]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
/-- pomozno -/ theorem k3 : Tendsto (fun n : ℕ => (n + 1) * (3 : ℝ) ^ (n + 1) / (n * 3 ^ n)) atTop (𝓝 3) := by
  (have := (lim1n.const_add 1).const_mul (3 : ℝ); rw [add_zero, mul_one] at this; refine this.congr' ?_; filter_upwards [eventually_ge_atTop 1] with n hn; have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); rw [pow_succ]; field_simp
/-- pomozno -/ theorem pol3 : Polmer (fun n => 1 / (n * 3 ^ n)) 2 3 := by
  have := polR (c := fun n => 1 / (n * 3 ^ n)) (R := 3) 2 (by
    (filter_upwards [eventually_ge_atTop 1] with n hn; have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); positivity) (k3.congr fun n => by
      (have : ∀ A B : ℝ, 1 / A / (1 / B) = B / A := fun A B => by simp [div_eq_mul_inv, mul_comm]); rw [this, abs_of_nonneg (by positivity)]; push_cast; rfl)
  rwa [show ENNReal.ofReal 3 = 3 by norm_num] at this
/-- Razlaga 5, zgled ∑ (x − 2)ⁿ/(n·3ⁿ): limita kvocientov in polmer sta 3, pri x = 5 so členi 1/n (divergira), pri x = −1 (−1)ⁿ/n (konvergira); konvergenčno območje je natanko [−1, 5).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#zgled-obmocje
besedilo: »Tu je $R = \lim \frac{(n+1)3^{n+1}}{n\,3^n} = 3$, odprti interval je $(-1, 5)$. Krajišči preveriš **posebej**: pri $x = 5$ nastane harmonična vrsta $\sum \frac1n$, ki divergira; pri $x = -1$ alternirajoča $\sum \frac{(-1)^n}{n}$, ki konvergira. Konvergenčno območje je $[-1, 5)$.« -/
theorem zgled_obmocje : Tendsto (fun n : ℕ => (n + 1) * (3 : ℝ) ^ (n + 1) / (n * 3 ^ n)) atTop (𝓝 3) ∧ Polmer (fun n => 1 / (n * 3 ^ n)) 2 3 ∧ (∀ x : ℝ, |x - 2| < 3 ↔ x ∈ Ioo (-1 : ℝ) 5) ∧
    (∀ n : ℕ, ((5 : ℝ) - 2) ^ n / (n * 3 ^ n) = 1 / n ∧ ((-1 : ℝ) - 2) ^ n / (n * 3 ^ n) = (-1) ^ n / n) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧
    (K1 fun n => (-1) ^ n / (n : ℝ)) ∧ {x : ℝ | K1 fun n => (x - 2) ^ n / (n * 3 ^ n)} = Ico (-1) 5 := by
  refine ⟨k3, pol3, fun x => ?_, fun n => ?_, harm, (obm (-1)).2.1.mpr (by norm_num), ?_⟩
  · rw [abs_lt, mem_Ioo]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  · (have h3 : (3 : ℝ) ^ n ≠ 0 := by positivity); rw [show ((-1 : ℝ) - 2) = -1 * 3 by norm_num, mul_pow, show ((5 : ℝ) - 2) = 1 * 3 by norm_num, mul_pow, one_pow]
    exact ⟨mul_div_mul_right _ _ h3, mul_div_mul_right _ _ h3⟩
  · have := (obmA (a := 2) three_pos).2.1; norm_num at this; exact this
/-- Koeficienti odvajane vrste: (n + 1)cₙ₊₁. -/
def odv (c : ℕ → ℝ) (n : ℕ) : ℝ := (n + 1) * c (n + 1)
/-- pomozno -/ theorem sodv {c : ℕ → ℝ} {x₀ x₁ r : ℝ} (h : K0 fun n => c n * (x₁ - x₀) ^ n) (hr0 : 0 ≤ r) (hr : r < |x₁ - x₀|) : Summable fun n => |odv c n| * r ^ n := by
  have hp : 0 < |x₁ - x₀| := hr0.trans_lt hr; obtain ⟨K, k1, -, -⟩ := jedro h hr0 hr; have hq : ‖r / |x₁ - x₀|‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]; exact (div_lt_one hp).mpr hr
  (have s1 := (summable_pow_mul_geometric_of_norm_lt_one 1 hq).add (summable_geometric_of_norm_lt_one hq); refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) (s1.mul_left (K / |x₁ - x₀|))); have a := k1 (n + 1)
  (rw [odv, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)]); have b : |c (n + 1)| ≤ K / |x₁ - x₀| ^ (n + 1) := (le_div_iff₀ (by positivity)).mpr a
  calc ((n : ℝ) + 1) * |c (n + 1)| * r ^ n ≤ (n + 1) * (K / |x₁ - x₀| ^ (n + 1)) * r ^ n := by gcongr
    _ = _ := by rw [div_pow, pow_succ, pow_one]; field_simp
/-- pomozno -/ theorem polOdv {c : ℕ → ℝ} {x₀ : ℝ} {R : ℝ≥0∞} (h : Polmer c x₀ R) : Polmer (odv c) x₀ R := by
  refine ⟨fun x hx => ?_, fun x hx hk => ?_⟩
  · obtain ⟨x₁, h1, h2⟩ := vmes h (abs_nonneg _) hx; refine (k0_sum fun _ => abs_nonneg _).mpr ((sodv h2 (abs_nonneg _) h1).congr fun n => by rw [abs_mul, abs_pow])
  · (obtain ⟨t, h1, h2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hx; have e : ENNReal.ofReal |x₀ + t - x₀| = t := by rw [add_sub_cancel_left, NNReal.abs_eq, ENNReal.ofReal_coe_nnreal]); refine h.2 (x₀ + t) (e ▸ h1) ⟨_, v0 (Summable.hasSum ?_)⟩
    (have h3 : |x₀ + t - x₀| < |x - x₀| := by rw [← ENNReal.ofReal_lt_ofReal_iff_of_nonneg (abs_nonneg _), e]; exact h2); have s := (jd hk h3).abs.mul_left |x₀ + t - x₀|
    (rw [← summable_nat_add_iff 1]; refine Summable.of_norm_bounded s fun n => ?_); rw [Real.norm_eq_abs, odv, abs_mul, abs_pow, abs_mul, abs_mul, abs_pow, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1), pow_succ]
    (have : 0 ≤ |c (n + 1)| * |x₀ + ↑t - x₀| ^ n * |x₀ + ↑t - x₀| := by positivity); nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) this]
/-- Vsota potenčne vrste. -/
noncomputable def vsota (c : ℕ → ℝ) (x₀ x : ℝ) : ℝ := ∑' n, c n * (x - x₀) ^ n
/-- pomozno -/ theorem derP {c : ℕ → ℝ} {x₀ x : ℝ} {R : ℝ≥0∞} (h : Polmer c x₀ R) (hx : ENNReal.ofReal |x - x₀| < R) : HasDerivAt (vsota c x₀) (vsota (odv c) x₀ x) x := by
  obtain ⟨x₁, h1, h2⟩ := vmes h (abs_nonneg _) hx; obtain ⟨r, r1, r2⟩ := exists_between h1; have r0 : 0 < r := (abs_nonneg _).trans_lt r1; have hs : ∀ y, |y - x₀| < r → Summable fun n => c n * (y - x₀) ^ n := fun y hy => jd h2 (hy.trans r2)
  (have e : ∀ y ∈ Metric.ball x₀ r, vsota c x₀ y = c 0 + ∑' n, c (n + 1) * (y - x₀) ^ (n + 1) := fun y hy => by rw [vsota, (hs y (by simpa [Real.dist_eq] using hy)).tsum_eq_zero_add]; simp); have hb : x ∈ Metric.ball x₀ r := by simpa [Real.dist_eq] using r1
  have k1 : ∀ n, ∀ y ∈ Metric.ball x₀ r, HasDerivAt (fun y => c (n + 1) * (y - x₀) ^ (n + 1)) (odv c n * (y - x₀) ^ n) y := fun n y _ => by
    have := (((hasDerivAt_id y).sub_const x₀).pow (n + 1)).const_mul (c (n + 1)); simp only [id, Nat.add_sub_cancel, mul_one] at this; exact this.congr_deriv (by rw [odv]; push_cast; ring)
  have k2 : ∀ n, ∀ y ∈ Metric.ball x₀ r, ‖odv c n * (y - x₀) ^ n‖ ≤ |odv c n| * r ^ n := fun n y hy => by (rw [Real.norm_eq_abs, abs_mul, abs_pow]; have : |y - x₀| < r := by simpa [Real.dist_eq] using hy); gcongr
  have d := hasDerivAt_tsum_of_isPreconnected (g := fun n y => c (n + 1) * (y - x₀) ^ (n + 1)) (g' := fun n y => odv c n * (y - x₀) ^ n) (sodv h2 r0.le r2) Metric.isOpen_ball (convex_ball x₀ r).isPreconnected k1 k2 (Metric.mem_ball_self r0) (by simp) hb
  exact (d.const_add (c 0)).congr_of_eventuallyEq (by filter_upwards [Metric.isOpen_ball.mem_nhds hb] with y hy using e y hy)
/-- pomozno -/ theorem odvI (c : ℕ → ℝ) : odv (fun n => if n = 0 then 0 else c (n - 1) / n) = c := by (funext n; have : (n : ℝ) + 1 ≠ 0 := by positivity); rw [odv, ite_eq_right (by omega), Nat.add_sub_cancel]; push_cast; field_simp
/-- pomozno -/ theorem polInt {c : ℕ → ℝ} {x₀ : ℝ} {R : ℝ≥0∞} (h : Polmer c x₀ R) : Polmer (fun n => if n = 0 then 0 else c (n - 1) / n) x₀ R := by
  (obtain ⟨S, hS⟩ := polO (fun n => if n = 0 then 0 else c (n - 1) / n) x₀); have := polOdv hS
  rw [odvI] at this; rwa [← polE this h]
/-- Razlaga 6: znotraj konvergenčnega intervala smemo potenčno vrsto odvajati in integrirati členoma; odvajana vrsta ∑ (n+1)cₙ₊₁(x−x₀)ⁿ in integrirana vrsta ∑ cₙ₋₁/n·(x−x₀)ⁿ (n ≥ 1) imata isti polmer.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#odvod-in-integral
besedilo: »Znotraj konvergenčnega intervala jo smemo odvajati in integrirati členoma, polmer pa ostane enak.« -/
theorem odvod_in_integral {c : ℕ → ℝ} {x₀ : ℝ} {R : ℝ≥0∞} (h : Polmer c x₀ R) : Polmer (odv c) x₀ R ∧ Polmer (fun n => if n = 0 then 0 else c (n - 1) / n) x₀ R ∧
    ∀ x, ENNReal.ofReal |x - x₀| < R → HasDerivAt (fun y => ∑' n, c n * (y - x₀) ^ n) (∑' n : ℕ, (n + 1) * c (n + 1) * (x - x₀) ^ n) x ∧ ∫ t in x₀..x, ∑' n, c n * (t - x₀) ^ n = ∑' n : ℕ, c n * (x - x₀) ^ (n + 1) / (n + 1) := by
  (refine ⟨polOdv h, polInt h, fun x hx => ⟨derP h hx, ?_⟩⟩); have hi := polInt h
  have inn : ∀ t ∈ uIcc x₀ x, ENNReal.ofReal |t - x₀| < R := fun t ht => by refine lt_of_le_of_lt (ENNReal.ofReal_le_ofReal ?_) hx; exact abs_sub_left_of_mem_uIcc ht
  have d : ∀ t ∈ uIcc x₀ x, HasDerivAt (vsota (fun n => if n = 0 then 0 else c (n - 1) / n) x₀) (vsota c x₀ t) t := fun t ht => by have := derP hi (inn t ht); rwa [odvI] at this
  (have cont : ContinuousOn (vsota c x₀) (uIcc x₀ x) := fun t ht => (derP h (inn t ht)).continuousAt.continuousWithinAt); have F := intervalIntegral.integral_eq_sub_of_hasDerivAt d cont.intervalIntegrable
  refine F.trans ?_; rw [vsota, vsota, (k0a.mp (hi.1 x hx)).tsum_eq_zero_add, (k0a.mp (hi.1 x₀ (inn x₀ left_mem_uIcc))).tsum_eq_zero_add]
  simp only [↓reduceIte, zero_mul, zero_add, Nat.add_eq_zero_iff, one_ne_zero, and_false, Nat.add_sub_cancel, sub_self, ne_eq, not_false_eq_true, zero_pow, mul_zero, tsum_zero, sub_zero]; exact tsum_congr fun n => by push_cast; ring
example := (odvod_in_integral g0).2.2 (1 / 2) (by rw [ENNReal.ofReal_lt_one]; norm_num [abs_of_pos])
/-- pomozno -/ theorem dg {x : ℝ} (h : |x| < 1) : V1 (fun n => (n : ℝ) * x ^ n) (x / (1 - x) ^ 2) := by have := v0 (hasSum_coe_mul_geometric_of_norm_lt_one (r := x) h); exact v1_v0.mpr (by simpa using this)
/-- pomozno -/ theorem dg1 {x : ℝ} (h : |x| < 1) : V1 (fun n => (n : ℝ) * x ^ (n - 1)) (1 / (1 - x) ^ 2) := by
  (have h2 := derP g0 (x := x) (by rw [ENNReal.ofReal_lt_one, sub_zero]; exact h)); have h1 : 0 < 1 - x := by linarith [(abs_lt.mp h).2]
  have h3 : HasDerivAt (vsota (fun _ => 1) 0) (1 / (1 - x) ^ 2) x := by
    (have : HasDerivAt (fun y : ℝ => (1 - y)⁻¹) (1 / (1 - x) ^ 2) x := by have := ((hasDerivAt_id x).const_sub 1).fun_inv h1.ne'; simpa using this); refine this.congr_of_eventuallyEq ?_
    filter_upwards [(isOpen_lt continuous_abs continuous_const).mem_nhds h] with y hy; simp only [vsota, one_mul, sub_zero]; exact tsum_geometric_of_abs_lt_one hy
  (rw [← h2.unique h3]; have := (k0a.mp ((polOdv g0).1 x (by rw [ENNReal.ofReal_lt_one, sub_zero]; exact h))).hasSum); exact v1 (by simpa [odv, vsota] using this)
/-- Razlaga 6: odvod geometrijske vrste 1/(1 − x) = ∑ xⁿ da 1/(1 − x)² = ∑_{n≥1} n xⁿ⁻¹ za |x| < 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#odvod-geometrijske
besedilo: »$$\frac{1}{(1 - x)^2} = \sum_{n=1}^\infty n x^{n-1}.$$« -/
theorem odvod_geometrijske {x : ℝ} (h : |x| < 1) : V0 (fun n => x ^ n) (1 / (1 - x)) ∧ HasDerivAt (fun y : ℝ => 1 / (1 - y)) (1 / (1 - x) ^ 2) x ∧ V1 (fun n => (n : ℝ) * x ^ (n - 1)) (1 / (1 - x) ^ 2) := by
  (have h1 : 1 - x ≠ 0 := by linarith [(abs_lt.mp h).2]); refine ⟨by rw [one_div]; exact v0 (hasSum_geometric_of_abs_lt_one h), ?_, dg1 h⟩
  have := ((hasDerivAt_id x).const_sub 1).fun_inv h1; simpa using this
example := odvod_geometrijske (x := 1 / 2) (by norm_num [abs_of_pos])
/-- Razlaga 6: n-ti odvod vsote potenčne vrste v središču je n!·cₙ, zato je cₙ = f⁽ⁿ⁾(x₀)/n! (polmer R > 0).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#taylorjevi-koeficienti
besedilo: »Naj bo $f$ vsota potenčne vrste. Če jo $n$-krat odvajaš in vstaviš $x = x_0$, ostane en sam člen, $n!\,c_n$. Zato je $c_n = \frac{f^{(n)}(x_0)}{n!}$ in je vsaka potenčna vrsta s pozitivnim polmerom Taylorjeva vrsta svoje vsote.« -/
theorem taylorjevi_koeficienti {c : ℕ → ℝ} {x₀ : ℝ} {R : ℝ≥0∞} (h : Polmer c x₀ R) (hR : 0 < R) (n : ℕ) : iteratedDeriv n (fun x => ∑' k, c k * (x - x₀) ^ k) x₀ = n.factorial * c n ∧
    c n = iteratedDeriv n (fun x => ∑' k, c k * (x - x₀) ^ k) x₀ / n.factorial := by
  have key : ∀ n (c : ℕ → ℝ), Polmer c x₀ R → iteratedDeriv n (vsota c x₀) x₀ = n.factorial * c n := by
    intro n
    induction n with
    | zero => intro c h; rw [iteratedDeriv_zero, vsota, tsum_eq_single 0 fun n hn => by rw [sub_self, zero_pow hn, mul_zero]]; simp
    | succ n ih =>
      intro c h; have e : deriv (vsota c x₀) =ᶠ[𝓝 x₀] vsota (odv c) x₀ := by
        (obtain ⟨t, t1, t2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hR; filter_upwards [Metric.ball_mem_nhds x₀ (show (0 : ℝ) < t by exact_mod_cast t1)] with y hy); refine (derP h (lt_of_le_of_lt ?_ t2)).deriv
        rw [← ENNReal.ofReal_coe_nnreal]; exact ENNReal.ofReal_le_ofReal (by simpa [Real.dist_eq] using (Metric.mem_ball.mp hy).le)
      rw [iteratedDeriv_succ', e.iteratedDeriv_eq, ih _ (polOdv h), odv, Nat.factorial_succ]; push_cast; ring
  (have k := key n c h; have hf : (n.factorial : ℝ) ≠ 0 := by positivity); exact ⟨k, by rw [show iteratedDeriv n (fun x => ∑' k, c k * (x - x₀) ^ k) x₀ = n.factorial * c n from k, mul_div_cancel_left₀ _ hf]⟩
example := taylorjevi_koeficienti g0 one_pos 3
/-- pomozno -/ theorem kor (x : ℝ) : ((K0 fun n => x ^ n) ↔ |x| < 1) ∧ ((K1 fun n => (n : ℝ) * x ^ (n - 1)) ↔ |x| < 1) ∧ ((K0 fun n => x ^ (n + 1) / ((n : ℝ) + 1)) ↔ -1 ≤ x ∧ x < 1) := by
  refine ⟨k1_k0.symm.trans (obm x).1, ⟨fun h => ?_, fun h => ⟨_, dg1 h⟩⟩, Iff.trans ?_ (obm x).2.1⟩
  · by_contra hx; have h1 := (pot (k1_k0.mp h)).abs; simp only [abs_mul, abs_pow, Nat.abs_cast, abs_zero] at h1; obtain ⟨N, hN⟩ := eventually_atTop.mp (h1.eventually (gt_mem_nhds one_pos)); have a := hN (N + 1) (by omega)
    (have b : 1 ≤ |x| ^ (N + 1 - 1) := one_le_pow₀ (not_lt.mp hx)); rw [Nat.add_sub_cancel] at b
    push_cast at a; nlinarith [Nat.cast_nonneg (α := ℝ) N]
  · (have e : (fun n : ℕ => x ^ (n + 1) / ((n : ℝ) + 1)) = fun n => (fun n : ℕ => x ^ n / (n : ℝ)) (n + 1) := by funext n; push_cast; rfl); rw [e]; exact Iff.rfl
/-- Razlaga 6, premisli: vrste ∑ xⁿ, ∑ n xⁿ⁻¹ in ∑ xⁿ⁺¹/(n+1) konvergirajo na (−1, 1), (−1, 1) in [−1, 1), vse divergirajo za |x| > 1: polmer je pri vseh 1, v točki −1 se tretja obnaša drugače.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#isti-polmer
besedilo: »Vrsta $\sum x^n$ in njena odvajana vrsta $\sum n x^{n-1}$ imata isti polmer $1$. Integrirana vrsta $\sum \frac{x^{n+1}}{n+1}$ prav tako, a se v točki $x = -1$ obnaša drugače kot prvotna.« -/
theorem isti_polmer : {x : ℝ | K0 fun n => x ^ n} = Ioo (-1) 1 ∧ {x : ℝ | K1 fun n => (n : ℝ) * x ^ (n - 1)} = Ioo (-1) 1 ∧ {x : ℝ | K0 fun n => x ^ (n + 1) / ((n : ℝ) + 1)} = Ico (-1) 1 ∧ Polmer (fun _ => 1) 0 1 ∧ Polmer (odv fun _ => 1) 0 1 ∧
    Polmer (fun n => if n = 0 then 0 else 1 / n) 0 1 := by
  refine ⟨?_, ?_, ?_, g0, polOdv g0, polInt (c := fun _ => 1) g0⟩ <;> ext x <;> simp only [mem_ofPred_eq, mem_Ioo, mem_Ico]
  · rw [(kor x).1, abs_lt]
  · rw [(kor x).2.1, abs_lt]
  · exact (kor x).2.2
/-- Razlaga 6, premisli (odgovor): pri x = −1 vrsta ∑ (−1)ⁿ divergira, členi ne gredo proti 0; integrirana ∑ (−1)ⁿ⁺¹/(n+1) konvergira.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#krajisce-minus-ena
besedilo: »Pri $x = -1$ vrsta $\sum (-1)^n$ divergira (členi ne gredo proti $0$), integrirana pa je alternirajoča harmonična in konvergira.« -/
theorem krajisce_minus_ena : (¬ K0 fun n => (-1 : ℝ) ^ n) ∧ (¬ Tendsto (fun n : ℕ => (-1 : ℝ) ^ n) atTop (𝓝 0)) ∧ K0 fun n => (-1 : ℝ) ^ (n + 1) / ((n : ℝ) + 1) := by
  (refine ⟨fun h => by have := (kor (-1)).1.mp h; norm_num at this, fun h => ?_, (kor (-1)).2.2.mpr (by norm_num)⟩); have := h.abs
  simp only [abs_pow, abs_neg, abs_one, one_pow, abs_zero] at this; exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds this)

/-! ## Razlaga 7–9: Fourierove vrste -/
/-- Fourierov koeficient aₙ = (2/T)∫₀ᵀ f(t) cos(nω₀t) dt, ω₀ = 2π/T. -/
noncomputable def aK (f : ℝ → ℝ) (T : ℝ) (n : ℕ) : ℝ := 2 / T * ∫ t in (0 : ℝ)..T, f t * cos (n * (2 * π / T) * t)
/-- Fourierov koeficient bₙ = (2/T)∫₀ᵀ f(t) sin(nω₀t) dt, ω₀ = 2π/T. -/
noncomputable def bK (f : ℝ → ℝ) (T : ℝ) (n : ℕ) : ℝ := 2 / T * ∫ t in (0 : ℝ)..T, f t * sin (n * (2 * π / T) * t)
/-- Delna vsota Fourierove vrste z N harmoniki: a₀/2 + ∑_{n=1}^{N} (aₙ cos nωt + bₙ sin nωt). -/
noncomputable def FD (a b : ℕ → ℝ) (ω : ℝ) (N : ℕ) (t : ℝ) : ℝ := a 0 / 2 + ∑ k ∈ Finset.range N, (a (k + 1) * cos ((k + 1 : ℕ) * ω * t) + b (k + 1) * sin ((k + 1 : ℕ) * ω * t))
/-- pomozno -/ theorem icos {c T : ℝ} (hc : c ≠ 0) : ∫ t in (0 : ℝ)..T, cos (c * t) = sin (c * T) / c := by rw [intervalIntegral.integral_comp_mul_left _ hc, integral_cos, mul_zero, sin_zero, sub_zero, smul_eq_mul]; ring
/-- pomozno -/ theorem isin {c T : ℝ} (hc : c ≠ 0) : ∫ t in (0 : ℝ)..T, sin (c * t) = (1 - cos (c * T)) / c := by rw [intervalIntegral.integral_comp_mul_left _ hc, integral_sin, mul_zero, cos_zero, smul_eq_mul]; ring
/-- pomozno -/ theorem per {T : ℝ} (hT : 0 < T) (k : ℤ) : cos (k * (2 * π / T) * T) = 1 ∧ sin (k * (2 * π / T) * T) = 0 := by
  (have : (k : ℝ) * (2 * π / T) * T = k * (2 * π) := by field_simp); have h := cos_int_mul_two_pi k
  rw [this]; exact ⟨h, by have := sin_int_mul_pi (2 * k); push_cast at this; rw [← this]; ring_nf⟩
/-- pomozno -/ theorem perN {T : ℝ} (hT : 0 < T) (n : ℕ) : cos (n * (2 * π / T) * T) = 1 ∧ sin (n * (2 * π / T) * T) = 0 := by have := per hT n; push_cast at this; exact this
/-- pomozno -/ theorem ck {T : ℝ} (hT : 0 < T) (k : ℤ) : ∫ t in (0 : ℝ)..T, cos (k * (2 * π / T) * t) = if k = 0 then T else 0 := by
  split_ifs with h
  · simp [h]
  · (have : (k : ℝ) * (2 * π / T) ≠ 0 := mul_ne_zero (Int.cast_ne_zero.mpr h) (by positivity)); rw [icos this, (per hT k).2, zero_div]
/-- pomozno -/ theorem sk {T : ℝ} (hT : 0 < T) (k : ℤ) : ∫ t in (0 : ℝ)..T, sin (k * (2 * π / T) * t) = 0 := by
  by_cases h : k = 0
  · simp [h]
  · (have : (k : ℝ) * (2 * π / T) ≠ 0 := mul_ne_zero (Int.cast_ne_zero.mpr h) (by positivity)); rw [isin this, (per hT k).1, sub_self, zero_div]
/-- pomozno -/ theorem prod (a b : ℝ) : cos a * cos b = (cos (a - b) + cos (a + b)) / 2 ∧ sin a * sin b = (cos (a - b) - cos (a + b)) / 2 ∧ sin a * cos b = (sin (a + b) + sin (a - b)) / 2 := by rw [cos_sub, cos_add, sin_add, sin_sub]; refine ⟨?_, ?_, ?_⟩ <;> ring
/-- pomozno -/ theorem ort {T : ℝ} (hT : 0 < T) (n m : ℕ) : (∫ t in (0 : ℝ)..T, cos (n * (2 * π / T) * t) * cos (m * (2 * π / T) * t) = if n = m then (if n = 0 then T else T / 2) else 0) ∧
    (∫ t in (0 : ℝ)..T, sin (n * (2 * π / T) * t) * sin (m * (2 * π / T) * t) = if n = m then (if n = 0 then 0 else T / 2) else 0) ∧
    ∫ t in (0 : ℝ)..T, sin (n * (2 * π / T) * t) * cos (m * (2 * π / T) * t) = 0 := by
  have e1 : ∀ t : ℝ, (n : ℝ) * (2 * π / T) * t - m * (2 * π / T) * t = ((n - m : ℤ) : ℝ) * (2 * π / T) * t := fun t => by push_cast; ring
  have e2 : ∀ t : ℝ, (n : ℝ) * (2 * π / T) * t + m * (2 * π / T) * t = ((n + m : ℤ) : ℝ) * (2 * π / T) * t := fun t => by push_cast; ring
  have cc : ∀ k : ℤ, IntervalIntegrable (fun t => cos (k * (2 * π / T) * t)) volume 0 T := fun k => (by fun_prop : Continuous _).intervalIntegrable _ _
  (have ss : ∀ k : ℤ, IntervalIntegrable (fun t => sin (k * (2 * π / T) * t)) volume 0 T := fun k => (by fun_prop : Continuous _).intervalIntegrable _ _); simp only [(prod _ _).1, (prod _ _).2.1, (prod _ _).2.2, e1, e2, intervalIntegral.integral_div]
  rw [intervalIntegral.integral_add (cc _) (cc _), intervalIntegral.integral_sub (cc _) (cc _), intervalIntegral.integral_add (ss _) (ss _), ck hT, ck hT, sk hT, sk hT]; refine ⟨?_, ?_, by simp⟩
  all_goals
    by_cases h : n = m
    · subst h; by_cases h0 : n = 0
      · simp [h0]
      · (have : ¬ ((n : ℤ) + n = 0) := by omega); simp [h0]
    · (have h1 : ¬ ((n : ℤ) - m = 0) := by omega); have h2 : ¬ ((n : ℤ) + m = 0) := by omega
      simp [h, h1, h2]
/-- Razlaga 7, ortogonalnost: integral produkta dveh različnih funkcij iz družine 1, cos nω₀t, sin nω₀t čez periodo je 0 (1 je cos pri n = 0).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#ortogonalnost
besedilo: »integral produkta dveh različnih funkcij iz družine $1, \cos n\omega_0 t, \sin n\omega_0 t$ čez eno periodo je $0$« -/
theorem ortogonalnost {T : ℝ} (hT : 0 < T) : (∀ n m : ℕ, n ≠ m → ∫ t in (0 : ℝ)..T, cos (n * (2 * π / T) * t) * cos (m * (2 * π / T) * t) = 0) ∧ (∀ n m : ℕ, n ≠ m → ∫ t in (0 : ℝ)..T, sin (n * (2 * π / T) * t) * sin (m * (2 * π / T) * t) = 0) ∧
    (∀ n m : ℕ, ∫ t in (0 : ℝ)..T, sin (n * (2 * π / T) * t) * cos (m * (2 * π / T) * t) = 0) ∧
    ∀ n : ℕ, n ≠ 0 → (∫ t in (0 : ℝ)..T, 1 * cos (n * (2 * π / T) * t) = 0) ∧ ∫ t in (0 : ℝ)..T, 1 * sin (n * (2 * π / T) * t) = 0 := by
  refine ⟨fun n m h => by rw [(ort hT n m).1, ite_eq_right h], fun n m h => by rw [(ort hT n m).2.1, ite_eq_right h], fun n m => (ort hT n m).2.2, fun n hn => ⟨?_, ?_⟩⟩
  · have := ck hT n; simp only [one_mul]; push_cast at this; rw [this]; simp [hn]
  · have := sk hT n; simp only [one_mul]; push_cast at this; exact this
example := (ortogonalnost two_pos).1 1 2 (by norm_num)
example := (ortogonalnost two_pos).2.1 1 2 (by norm_num)
example := (ortogonalnost two_pos).2.2.2 1 one_ne_zero
/-- Razlaga 7: ∫₀ᵀ cos² nω₀t dt = T/2 in enako za sin², n ≥ 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#integral-kvadrata
besedilo: »$$\int_0^T \cos^2 n\omega_0 t\,dt = \frac{T}{2}$$« -/
theorem integral_kvadrata {T : ℝ} (hT : 0 < T) {n : ℕ} (hn : 1 ≤ n) : (∫ t in (0 : ℝ)..T, cos (n * (2 * π / T) * t) ^ 2 = T / 2) ∧ ∫ t in (0 : ℝ)..T, sin (n * (2 * π / T) * t) ^ 2 = T / 2 := by
  (have h := ort hT n n; have h0 : n ≠ 0 := by omega); simp only [↓reduceIte, h0] at h
  simp only [pow_two]; exact ⟨h.1, h.2.1⟩
example := integral_kvadrata two_pos (le_refl 1)
/-- pomozno -/ theorem FDc (a b : ℕ → ℝ) (ω : ℝ) (N : ℕ) : Continuous (FD a b ω N) := by unfold FD; fun_prop
/-- pomozno -/ theorem intFD {T : ℝ} (hT : 0 < T) (a b : ℕ → ℝ) (N m : ℕ) (hm : m ≤ N) : ∫ t in (0 : ℝ)..T, FD a b (2 * π / T) N t * cos (m * (2 * π / T) * t) = a m * (T / 2) ∧
    (1 ≤ m → ∫ t in (0 : ℝ)..T, FD a b (2 * π / T) N t * sin (m * (2 * π / T) * t) = b m * (T / 2)) := by
  have gen : ∀ g : ℝ → ℝ, Continuous g → ∫ t in (0 : ℝ)..T, FD a b (2 * π / T) N t * g t = a 0 / 2 * (∫ t in (0 : ℝ)..T, g t) + ∑ k ∈ Finset.range N, (a (k + 1) * (∫ t in (0 : ℝ)..T, cos ((k + 1 : ℕ) * (2 * π / T) * t) * g t) +
        b (k + 1) * ∫ t in (0 : ℝ)..T, sin ((k + 1 : ℕ) * (2 * π / T) * t) * g t) := fun g hg => by
    simp only [FD, add_mul, Finset.sum_mul, mul_assoc]; rw [intervalIntegral.integral_add ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_finsetSum fun k _ => (by fun_prop : Continuous _).intervalIntegrable _ _]
    (congr 1; refine Finset.sum_congr rfl fun k _ => ?_); rw [intervalIntegral.integral_add ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  constructor
  · (rw [gen _ (by fun_prop)]); have h0 := ck hT m
    push_cast at h0; simp only [(ort hT _ _).1, (ort hT _ _).2.2, h0]; rcases Nat.eq_zero_or_pos m with rfl | hm0
    · simp; ring
    · (obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hm0; have : j < N := by omega); simp [this]; omega
  · (intro hm0; rw [gen _ (by fun_prop)]); have h0 := sk hT m
    push_cast at h0; simp only [(ort hT _ _).2.1, h0]; have h1 : ∀ k, ∫ t in (0 : ℝ)..T, cos ((k + 1 : ℕ) * (2 * π / T) * t) * sin (m * (2 * π / T) * t) = 0 := fun k => by
      exact (intervalIntegral.integral_congr fun t _ => mul_comm _ _).trans (ort hT m (k + 1)).2.2
    (simp only [h1]; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hm0; have : j < N := by omega); simp [this]
/-- pomozno -/ theorem izp {T : ℝ} (hT : 0 < T) {a b : ℕ → ℝ} {f : ℝ → ℝ} (h : EK (FD a b (2 * π / T)) f (Icc 0 T)) (m : ℕ) : ∫ t in (0 : ℝ)..T, f t * cos (m * (2 * π / T) * t) = a m * (T / 2) ∧
    (1 ≤ m → ∫ t in (0 : ℝ)..T, f t * sin (m * (2 * π / T) * t) = b m * (T / 2)) := by
  have key : ∀ g : ℝ → ℝ, Continuous g → (∀ t, |g t| ≤ 1) → Tendsto (fun N => ∫ t in (0 : ℝ)..T, FD a b (2 * π / T) N t * g t) atTop (𝓝 (∫ t in (0 : ℝ)..T, f t * g t)) := fun g hg h1 => by
    (refine intlim hT.le (fun N => ((FDc a b _ N).mul hg).continuousOn) fun e he => ?_); obtain ⟨N, hN⟩ := h e he
    (refine ⟨N, fun n hn x hx => ?_⟩); rw [← sub_mul, abs_mul]
    exact lt_of_le_of_lt (mul_le_of_le_one_right (abs_nonneg _) (h1 x)) (hN n hn x hx)
  refine ⟨tendsto_nhds_unique (key _ (by fun_prop) fun t => abs_cos_le_one _) (tendsto_const_nhds.congr' ?_), fun hm => tendsto_nhds_unique (key _ (by fun_prop) fun t => abs_sin_le_one _) (tendsto_const_nhds.congr' ?_)⟩
  · filter_upwards [eventually_ge_atTop m] with N hN using ((intFD hT a b N m hN).1).symm
  · filter_upwards [eventually_ge_atTop m] with N hN using ((intFD hT a b N m hN).2 hm).symm
/-- pomozno -/ theorem cs1 : EK (FD (fun n => if n = 1 then 1 else 0) (fun n => if n = 1 then 1 else 0) (2 * π / 2)) (fun t => cos (π * t) + sin (π * t)) (Icc 0 2) := by
  (refine fun e he => ⟨1, fun n hn x _ => ?_⟩); obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hn
  (rw [FD, Finset.sum_eq_single_of_mem 0 (by simp) (fun b _ hb => by simp [hb])]); simpa using he
/-- Razlaga 8, izpeljava: iz enakomerno konvergentne vrste po množenju s sin mω₀t in členoma integriranju preživi en sam člen; enako s kosinusi.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#koeficient-prezivi
besedilo: »Zaradi ortogonalnosti preživi en sam člen: $\int_0^T f\sin m\omega_0 t\,dt = b_m\frac{T}{2}$. Enako gre s kosinusi.« -/
theorem koeficient_prezivi {T : ℝ} (hT : 0 < T) {a b : ℕ → ℝ} {f : ℝ → ℝ} (h : EK (FD a b (2 * π / T)) f (Icc 0 T)) : (∀ m : ℕ, 1 ≤ m → ∫ t in (0 : ℝ)..T, f t * sin (m * (2 * π / T) * t) = b m * (T / 2)) ∧
    ∀ m : ℕ, ∫ t in (0 : ℝ)..T, f t * cos (m * (2 * π / T) * t) = a m * (T / 2) :=
  ⟨fun m hm => (izp hT h m).2 hm, fun m => (izp hT h m).1⟩
example := (koeficient_prezivi two_pos cs1).1 1 le_rfl
/-- Razlaga 8: če vrsta a₀/2 + ∑ (aₙ cos nω₀t + bₙ sin nω₀t) konvergira k f enakomerno na periodi, je aₙ = (2/T)∫₀ᵀ f cos nω₀t dt (tudi za n = 0).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#koeficient-a
besedilo: »$$a_n = \frac{2}{T}\int_0^T f(t)\cos n\omega_0 t\,dt$$« -/
theorem koeficient_a {T : ℝ} (hT : 0 < T) {a b : ℕ → ℝ} {f : ℝ → ℝ} (h : EK (FD a b (2 * π / T)) f (Icc 0 T)) (n : ℕ) : a n = 2 / T * ∫ t in (0 : ℝ)..T, f t * cos (n * (2 * π / T) * t) := by rw [(izp hT h n).1]; field_simp
example := koeficient_a two_pos cs1 1
/-- Razlaga 8: pod istim pogojem je bₙ = (2/T)∫₀ᵀ f sin nω₀t dt za n ≥ 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#koeficient-b
besedilo: »$$b_n = \frac{2}{T}\int_0^T f(t)\sin n\omega_0 t\,dt$$« -/
theorem koeficient_b {T : ℝ} (hT : 0 < T) {a b : ℕ → ℝ} {f : ℝ → ℝ} (h : EK (FD a b (2 * π / T)) f (Icc 0 T)) {n : ℕ} (hn : 1 ≤ n) : b n = 2 / T * ∫ t in (0 : ℝ)..T, f t * sin (n * (2 * π / T) * t) := by rw [(izp hT h n).2 hn]; field_simp
example := koeficient_b two_pos cs1 (le_refl 1)
/-- pomozno -/ theorem simP {T : ℝ} {g : ℝ → ℝ} (hp : Function.Periodic g T) (ho : ∀ t, g (-t) = -g t) : ∫ t in (0 : ℝ)..T, g t = 0 := by
  (have h1 := hp.intervalIntegral_add_eq 0 (-(T / 2)); rw [zero_add, show -(T / 2) + T = T / 2 by ring] at h1); rw [h1]
  have h2 := intervalIntegral.integral_comp_neg (a := -(T / 2)) (b := T / 2) g; simp only [ho, neg_neg, intervalIntegral.integral_neg] at h2; linarith
/-- pomozno -/ theorem perG {T : ℝ} (hT : 0 < T) (n : ℕ) : Function.Periodic (fun t => cos (n * (2 * π / T) * t)) T ∧ Function.Periodic (fun t => sin (n * (2 * π / T) * t)) T := by
  constructor <;> intro t <;> simp only [mul_add]
  · rw [cos_add, (perN hT n).1, (perN hT n).2]; ring
  · rw [sin_add, (perN hT n).1, (perN hT n).2]; ring
/-- pomozno -/ theorem sodaLiha {T : ℝ} (hT : 0 < T) {f : ℝ → ℝ} (hp : Function.Periodic f T) : ((∀ t, f (-t) = f t) → ∀ n, bK f T n = 0) ∧ ((∀ t, f (-t) = -f t) → ∀ n, aK f T n = 0) := by
  refine ⟨fun h n => ?_, fun h n => ?_⟩
  · rw [bK, simP (g := fun t => f t * sin (n * (2 * π / T) * t)) (hp.mul (perG hT n).2) fun t => by simp only [h, mul_neg, sin_neg], mul_zero]
  · rw [aK, simP (g := fun t => f t * cos (n * (2 * π / T) * t)) (hp.mul (perG hT n).1) fun t => by simp only [h, mul_neg, cos_neg, neg_mul], mul_zero]
/-- Razlaga 8: soda T-periodična funkcija ima vse bₙ = 0, liha vse aₙ = 0; a₀/2 je povprečje (1/T)∫₀ᵀ f.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#soda-liha
besedilo: »soda funkcija ima vse $b_n = 0$, liha vse $a_n = 0$. Člen $\frac{a_0}{2}$ je **povprečje** funkcije.« -/
theorem soda_liha {T : ℝ} (hT : 0 < T) {f : ℝ → ℝ} (hp : Function.Periodic f T) : ((∀ t, f (-t) = f t) → ∀ n, bK f T n = 0) ∧ ((∀ t, f (-t) = -f t) → ∀ n, aK f T n = 0) ∧ aK f T 0 / 2 = (1 / T) * ∫ t in (0 : ℝ)..T, f t :=
  ⟨(sodaLiha hT hp).1, (sodaLiha hT hp).2, by simp [aK]; ring⟩
example := (soda_liha two_pi_pos cos_periodic).1 cos_neg
example := (soda_liha two_pi_pos sin_periodic).2.1 sin_neg
/-- Kompleksni Fourierov koeficient γₙ = (1/T)∫₀ᵀ f(t)e^(−inω₀t) dt. -/
noncomputable def gK (f : ℝ → ℝ) (T : ℝ) (n : ℤ) : ℂ := 1 / T * ∫ t in (0 : ℝ)..T, (f t : ℂ) * Complex.exp (-(Complex.I * ((n * (2 * π / T) * t : ℝ) : ℂ)))
/-- pomozno -/ theorem gab {f : ℝ → ℝ} {T : ℝ} (hf : IntervalIntegrable f volume 0 T) (n : ℕ) : gK f T n = (aK f T n - Complex.I * bK f T n) / 2 ∧ gK f T (-n) = (aK f T n + Complex.I * bK f T n) / 2 := by
  (have ic : IntervalIntegrable (fun t => f t * cos (n * (2 * π / T) * t)) volume 0 T := hf.mul_continuousOn (by fun_prop)); have is : IntervalIntegrable (fun t => f t * sin (n * (2 * π / T) * t)) volume 0 T := hf.mul_continuousOn (by fun_prop)
  have key : ∀ s : ℝ, ∫ t in (0 : ℝ)..T, (((f t * cos (n * (2 * π / T) * t) : ℝ) : ℂ) + (s * Complex.I) * ((f t * sin (n * (2 * π / T) * t) : ℝ) : ℂ)) =
      ((∫ t in (0 : ℝ)..T, f t * cos (n * (2 * π / T) * t) : ℝ) : ℂ) + s * Complex.I * ((∫ t in (0 : ℝ)..T, f t * sin (n * (2 * π / T) * t) : ℝ) : ℂ) := fun s => by
    (have ic' : IntervalIntegrable (fun t => ((f t * cos (n * (2 * π / T) * t) : ℝ) : ℂ)) volume 0 T := ⟨ic.1.ofReal, ic.2.ofReal⟩); have is' : IntervalIntegrable (fun t => ((f t * sin (n * (2 * π / T) * t) : ℝ) : ℂ)) volume 0 T := ⟨is.1.ofReal, is.2.ofReal⟩
    rw [intervalIntegral.integral_add ic' (is'.const_mul _), intervalIntegral.integral_const_mul, intervalIntegral.integral_ofReal, intervalIntegral.integral_ofReal]
  constructor
  · rw [gK, aK, bK]; have e : ∀ t : ℝ, (f t : ℂ) * Complex.exp (-(Complex.I * ((((n : ℕ) : ℤ) * (2 * π / T) * t : ℝ) : ℂ))) =
        ((f t * cos (n * (2 * π / T) * t) : ℝ) : ℂ) + (((-1 : ℝ) : ℂ) * Complex.I) * ((f t * sin (n * (2 * π / T) * t) : ℝ) : ℂ) := fun t => by
      rw [← mul_neg, mul_comm Complex.I, ← Complex.ofReal_neg, Complex.exp_ofReal_mul_I, cos_neg, sin_neg]; push_cast; ring
    (rw [intervalIntegral.integral_congr fun t _ => e t, key]); push_cast; ring
  · rw [gK, aK, bK]; have e : ∀ t : ℝ, (f t : ℂ) * Complex.exp (-(Complex.I * (((-((n : ℕ) : ℤ) : ℤ) * (2 * π / T) * t : ℝ) : ℂ))) =
        ((f t * cos (n * (2 * π / T) * t) : ℝ) : ℂ) + (((1 : ℝ) : ℂ) * Complex.I) * ((f t * sin (n * (2 * π / T) * t) : ℝ) : ℂ) := fun t => by
      (rw [show -(Complex.I * (((-((n : ℕ) : ℤ) : ℤ) * (2 * π / T) * t : ℝ) : ℂ)) = ((n * (2 * π / T) * t : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.exp_ofReal_mul_I]); push_cast; ring
    (rw [intervalIntegral.integral_congr fun t _ => e t, key]); push_cast; ring
/-- pomozno -/ theorem gFD {f : ℝ → ℝ} {T : ℝ} (hf : IntervalIntegrable f volume 0 T) (n : ℕ) (x : ℝ) : gK f T n * Complex.exp (Complex.I * ((n * x : ℝ) : ℂ)) + gK f T (-n) * Complex.exp (Complex.I * ((-n * x : ℝ) : ℂ)) =
      ((aK f T n * cos (n * x) + bK f T n * sin (n * x) : ℝ) : ℂ) := by
  (have e : ∀ y : ℝ, Complex.exp (Complex.I * (y : ℂ)) = cos y + Complex.I * sin y := fun y => by rw [mul_comm, Complex.exp_ofReal_mul_I, mul_comm Complex.I]); rw [(gab hf n).1, (gab hf n).2, e, e, neg_mul, cos_neg, sin_neg]
  simp only [Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_neg]; linear_combination (-(bK f T n : ℂ) * (sin (n * x) : ℂ)) * Complex.I_sq
/-- Razlaga 8: pri definiciji γₙ = (1/T)∫₀ᵀ f e^(−inω₀t) dt je γₙ = (aₙ − ibₙ)/2 za n ≥ 1 (f integrabilna na periodi).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#gama-koeficient
besedilo: »Za $n \ge 1$ je $\gamma_n = \frac{a_n - ib_n}{2}$.« -/
theorem gama_koeficient {f : ℝ → ℝ} {T : ℝ} (hf : IntervalIntegrable f volume 0 T) {n : ℕ} (_ : 1 ≤ n) : 1 / T * ∫ t in (0 : ℝ)..T, (f t : ℂ) * Complex.exp (-(Complex.I * ((n * (2 * π / T) * t : ℝ) : ℂ))) = (aK f T n - Complex.I * bK f T n) / 2 := by
  have := (gab hf n).1; simp only [gK, Int.cast_natCast] at this; exact this
example := gama_koeficient (f := cos) (T := 1) (continuous_cos.intervalIntegrable _ _) (le_refl 1)
/-- pomozno -/ theorem frA {w X Y c : ℝ} (hw : w ≠ 0) (h : X + w * Y = 0) : c * Y = -(c * X / w) := by rw [show X = -(w * Y) by linarith]; field_simp
/-- pomozno -/ theorem frB {w X Y c : ℝ} (hw : w ≠ 0) (h : X - w * Y = 0) : c * Y = c * X / w := by rw [show X = w * Y by linarith]; field_simp
/-- Koeficienti odvoda (f zvezna na [0, T], f(0) = f(T), f' obstaja povsod razen v končno mnogo točkah in je integrabilen).
pomozno -/
theorem odvK {f f' : ℝ → ℝ} {T : ℝ} (hT : 0 < T) {S : Set ℝ} (hS : S.Finite) (hc : ContinuousOn f (Icc 0 T)) (h0 : f 0 = f T) (hd : ∀ t ∈ Ioo 0 T \ S, HasDerivAt f (f' t) t) (hi : IntervalIntegrable f' volume 0 T) {n : ℕ} (hn : 1 ≤ n) :
    aK f T n = -(bK f' T n / (n * (2 * π / T))) ∧ bK f T n = aK f' T n / (n * (2 * π / T)) := by
  (have hn' : (0 : ℝ) < n := by exact_mod_cast hn); have hw : 0 < (n : ℝ) * (2 * π / T) := by positivity
  (have hfi := hc.intervalIntegrable_of_Icc (μ := volume) hT.le; have ic := hi.mul_continuousOn (g := fun t => cos (n * (2 * π / T) * t)) (by fun_prop)); have is := hi.mul_continuousOn (g := fun t => sin (n * (2 * π / T) * t)) (by fun_prop)
  (have jc := hfi.mul_continuousOn (g := fun t => cos (n * (2 * π / T) * t)) (by fun_prop)); have js := hfi.mul_continuousOn (g := fun t => sin (n * (2 * π / T) * t)) (by fun_prop)
  (have hc' : ContinuousOn f (uIcc 0 T) := by rwa [uIcc_of_le hT.le]); have A := integral_eq_of_hasDerivAt_off_countable (fun t => f t * sin (n * (2 * π / T) * t))
    (fun t => f' t * sin (n * (2 * π / T) * t) + (n * (2 * π / T)) * (f t * cos (n * (2 * π / T) * t))) hS.countable
    (hc'.mul (by fun_prop)) (fun t ht => by
      rw [min_eq_left hT.le, max_eq_right hT.le] at ht; have := (hd t ht).mul (((hasDerivAt_id t).const_mul (n * (2 * π / T))).sin); simp only [id, mul_one] at this; exact this.congr_deriv (by ring)) (is.add (jc.const_mul _))
  have B := integral_eq_of_hasDerivAt_off_countable (fun t => f t * cos (n * (2 * π / T) * t)) (fun t => f' t * cos (n * (2 * π / T) * t) - (n * (2 * π / T)) * (f t * sin (n * (2 * π / T) * t))) hS.countable (hc'.mul (by fun_prop)) (fun t ht => by
      rw [min_eq_left hT.le, max_eq_right hT.le] at ht; have := (hd t ht).mul (((hasDerivAt_id t).const_mul (n * (2 * π / T))).cos); simp only [id, mul_one] at this; exact this.congr_deriv (by ring)) (ic.sub (js.const_mul _))
  rw [intervalIntegral.integral_add is (jc.const_mul _), intervalIntegral.integral_const_mul, (perN hT n).2] at A; simp only [mul_zero, sin_zero, sub_zero] at A
  rw [intervalIntegral.integral_sub ic (js.const_mul _), intervalIntegral.integral_const_mul, (perN hT n).1] at B; simp only [mul_zero, cos_zero, mul_one, h0, sub_self] at B; simp only [aK, bK]; constructor
  · exact frA hw.ne' A
  · exact frB hw.ne' B
/-- Razlaga 9, dokaz: integracija po delih (f zvezna z f(0) = f(T), odvod povsod razen v končno mnogo točkah) da |aₙ| = |bₙ'|/(nω₀), |bₙ| = |aₙ'|/(nω₀).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#koeficienti-odvoda
besedilo: »Integracija po delih (robni členi odpadejo, ker je $f$ zvezna in periodična) da $|a_n| = \frac{|b_n'|}{n\omega_0}$ in $|b_n| = \frac{|a_n'|}{n\omega_0}$.« -/
theorem koeficienti_odvoda {f f' : ℝ → ℝ} {T : ℝ} (hT : 0 < T) {S : Set ℝ} (hS : S.Finite) (hc : ContinuousOn f (Icc 0 T)) (h0 : f 0 = f T) (hd : ∀ t ∈ Ioo 0 T \ S, HasDerivAt f (f' t) t) (hi : IntervalIntegrable f' volume 0 T) {n : ℕ} (hn : 1 ≤ n) :
    |aK f T n| = |bK f' T n| / (n * (2 * π / T)) ∧ |bK f T n| = |aK f' T n| / (n * (2 * π / T)) := by
  (have k := odvK hT hS hc h0 hd hi hn; have hn' : (0 : ℝ) < n := by exact_mod_cast hn); have hw : 0 < (n : ℝ) * (2 * π / T) := by positivity
  rw [k.1, k.2, abs_neg, abs_div, abs_div, abs_of_pos hw]; exact ⟨rfl, rfl⟩
example := koeficienti_odvoda (f := cos) (f' := fun t => -sin t) two_pi_pos finite_empty continuous_cos.continuousOn (by simp) (fun t _ => hasDerivAt_cos t) (continuous_sin.neg.intervalIntegrable _ _) (le_refl 1)
/-- pomozno -/ theorem ocK {f f' : ℝ → ℝ} {T : ℝ} (hT : 0 < T) {S : Set ℝ} (hS : S.Finite) (hc : ContinuousOn f (Icc 0 T)) (h0 : f 0 = f T) (hd : ∀ t ∈ Ioo 0 T \ S, HasDerivAt f (f' t) t) (hi : IntervalIntegrable f' volume 0 T) {n : ℕ} (hn : 1 ≤ n) :
    |aK f T n| + |bK f T n| ≤ 1 / (n ^ 2 * (2 * π / T) ^ 2) + (aK f' T n ^ 2 + bK f' T n ^ 2) / 2 := by
  have k := koeficienti_odvoda hT hS hc h0 hd hi hn; rw [k.1, k.2, ← sq_abs (aK f' T n), ← sq_abs (bK f' T n), ← mul_pow, div_eq_mul_one_div |bK f' T n|, div_eq_mul_one_div |aK f' T n|, ← one_div_pow]
  nlinarith [sq_nonneg (|aK f' T n| - 1 / (n * (2 * π / T))), sq_nonneg (|bK f' T n| - 1 / (n * (2 * π / T)))]
/-- Razlaga 9, dokaz: |aₙ| + |bₙ| ≤ 1/(n²ω₀²) + (aₙ'² + bₙ'²)/2.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#ocena-koeficientov
besedilo: »$$|a_n| + |b_n| \le \frac{1}{n^2\omega_0^2} + \frac{a_n'^2 + b_n'^2}{2}.$$« -/
theorem ocena_koeficientov {f f' : ℝ → ℝ} {T : ℝ} (hT : 0 < T) {S : Set ℝ} (hS : S.Finite) (hc : ContinuousOn f (Icc 0 T)) (h0 : f 0 = f T) (hd : ∀ t ∈ Ioo 0 T \ S, HasDerivAt f (f' t) t) (hi : IntervalIntegrable f' volume 0 T) {n : ℕ} (hn : 1 ≤ n) :
    |aK f T n| + |bK f T n| ≤ 1 / (n ^ 2 * (2 * π / T) ^ 2) + (aK f' T n ^ 2 + bK f' T n ^ 2) / 2 := ocK hT hS hc h0 hd hi hn
example := ocena_koeficientov (f := cos) (f' := fun t => -sin t) two_pi_pos finite_empty continuous_cos.continuousOn (by simp) (fun t _ => hasDerivAt_cos t) (continuous_sin.neg.intervalIntegrable _ _) (le_refl 1)
/-- pomozno -/ theorem gF {T : ℝ} (n : ℤ) (x : ℝ) : fourier (-n) (x : AddCircle T) = Complex.exp (-(Complex.I * ((n * (2 * π / T) * x : ℝ) : ℂ))) := by rw [fourier_coe_apply]; congr 1; push_cast; ring
/-- pomozno -/ theorem parS {f : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hi : IntervalIntegrable f volume 0 T) (h2 : IntervalIntegrable (fun t => f t ^ 2) volume 0 T) :
    HasSum (fun n => aK f T (n + 1) ^ 2 + bK f T (n + 1) ^ 2) (2 / T * (∫ t in (0 : ℝ)..T, f t ^ 2) - aK f T 0 ^ 2 / 2) := by
  have hi' : Integrable f (volume.restrict (Ioc 0 T)) := (intervalIntegrable_iff_integrableOn_Ioc_of_le hT.le).mp hi; have hm : MemLp (fun t => (f t : ℂ)) 2 (volume.restrict (Ioc 0 T)) := by
    (rw [memLp_two_iff_integrable_sq_norm (Complex.continuous_ofReal.comp_aestronglyMeasurable hi'.1)]; refine ((intervalIntegrable_iff_integrableOn_Ioc_of_le hT.le).mp h2).congr (Eventually.of_forall fun t => ?_)); simp
  have P := hasSum_sq_fourierCoeffOn hT hm; have ek : ∀ n : ℤ, fourierCoeffOn hT (fun t => (f t : ℂ)) n = gK f T n := fun n => by
    rw [fourierCoeffOn_eq_integral, gK, sub_zero, Complex.real_smul]; congr 1
    · push_cast; rfl
    · exact intervalIntegral.integral_congr fun t _ => by simp only [gF, smul_eq_mul]; ring
  simp only [ek, sub_zero] at P; have ns : ∀ x y : ℝ, ‖((x : ℂ) - Complex.I * y) / 2‖ ^ 2 = (x ^ 2 + y ^ 2) / 4 ∧ ‖((x : ℂ) + Complex.I * y) / 2‖ ^ 2 = (x ^ 2 + y ^ 2) / 4 := fun x y => by
    constructor <;> rw [← Complex.normSq_eq_norm_sq, Complex.normSq_div] <;> simp [Complex.normSq_apply] <;> ring
  (have Q := P.nat_add_neg; have e0 : gK f T 0 = (aK f T 0 - Complex.I * bK f T 0) / 2 := by simpa using (gab hi 0).1); have b0 : bK f T 0 = 0 := by simp [bK]
  simp only [(gab hi _).1, (gab hi _).2, (ns _ _).1, (ns _ _).2, e0, b0] at Q; have W := (hasSum_nat_add_iff' 1).mpr (Q.mul_left 2); simp only [Finset.range_one, Finset.sum_singleton, b0] at W; convert W using 1
  · funext n; ring
  · simp; ring
/-- Razlaga 9, Parsevalova enakost: (2/T)∫₀ᵀ f² dt = a₀²/2 + ∑_{n≥1} (aₙ² + bₙ²) za f, integrabilno skupaj s f² (odsekoma zvezna taka je).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#parseval
besedilo: »$$\frac{2}{T}\int_0^T f(t)^2\,dt = \frac{a_0^2}{2} + \sum_{n=1}^\infty\left(a_n^2 + b_n^2\right)$$« -/
theorem parseval {f : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hi : IntervalIntegrable f volume 0 T) (h2 : IntervalIntegrable (fun t => f t ^ 2) volume 0 T) : ∃ S, V1 (fun n => aK f T n ^ 2 + bK f T n ^ 2) S ∧ 2 / T * (∫ t in (0 : ℝ)..T, f t ^ 2) = aK f T 0 ^ 2 / 2 + S :=
  ⟨_, v1 (parS hT hi h2), by ring⟩
example := parseval (f := cos) (T := 1) one_pos (continuous_cos.intervalIntegrable _ _) ((continuous_cos.pow 2).intervalIntegrable _ _)
/-- Razlaga 9: T-periodična zvezna funkcija z odvodom povsod razen v končno mnogo točkah periode, f' in (f')² integrabilna (odsekoma gladka je taka): ∑ (|aₙ| + |bₙ|) konvergira in Fourierova vrsta konvergira k f enakomerno na ℝ.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#enakomerna-fourierova
besedilo: »Če je $f$ poleg tega **zvezna** na vsem $\mathbb{R}$, njena Fourierova vrsta konvergira absolutno in enakomerno.« -/
theorem enakomerna_fourierova {f f' : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (hc : Continuous f) (hp : Function.Periodic f T) {S : Set ℝ} (hS : S.Finite)
    (hd : ∀ t ∈ Ioo 0 T \ S, HasDerivAt f (f' t) t) (hi : IntervalIntegrable f' volume 0 T) (h2 : IntervalIntegrable (fun t => f' t ^ 2) volume 0 T) :
    (K1 fun n => |aK f T n| + |bK f T n|) ∧ EK (FD (aK f T) (bK f T) (2 * π / T)) f univ := by
  have hfi : IntervalIntegrable f volume 0 T := hc.intervalIntegrable _ _; have sM : Summable fun n : ℕ => |aK f T (n + 1)| + |bK f T (n + 1)| := by
    refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ocK hT hS hc.continuousOn (by simpa using (hp 0).symm) hd hi (by omega)) (Summable.add ?_ ?_)
    · (refine (((summable_nat_add_iff 1).mpr s2).mul_right (1 / (2 * π / T) ^ 2)).congr fun n => ?_); rw [one_div_mul_one_div]
    · exact ((parS hT hi h2).summable).div_const 2
  (have sM0 : Summable fun n : ℕ => |aK f T n| + |bK f T n| := (summable_nat_add_iff 1).mp sM); have := Fact.mk hT
  let F : C(AddCircle T, ℂ) := ⟨fun x => ((hp.lift x : ℝ) : ℂ), Complex.continuous_ofReal.comp ((QuotientAddGroup.isOpenQuotientMap_mk.isQuotientMap.continuous_iff).mpr (by exact hc))⟩
  (have eF : ∀ t : ℝ, F (t : AddCircle T) = (f t : ℂ) := fun t => rfl); have ek : ∀ n : ℤ, fourierCoeff F n = gK f T n := fun n => by
    rw [fourierCoeff_eq_intervalIntegral F n 0, gK, zero_add, Complex.real_smul]; congr 1
    · push_cast; rfl
    · exact intervalIntegral.integral_congr fun t _ => by simp only [eF, gF, smul_eq_mul]; ring
  have nb : ∀ x y : ℝ, ‖((x : ℂ) - Complex.I * y) / 2‖ ≤ |x| + |y| ∧ ‖((x : ℂ) + Complex.I * y) / 2‖ ≤ |x| + |y| := fun x y => by
    have a1 := norm_sub_le (x : ℂ) (Complex.I * y); have a2 := norm_add_le (x : ℂ) (Complex.I * y); rw [norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs] at a1 a2; have : ‖(2 : ℂ)‖ = 2 := by norm_num
    rw [norm_div, norm_div, this]; constructor <;> linarith [abs_nonneg x, abs_nonneg y]
  have sF : Summable (fourierCoeff F) := by
    refine Summable.of_nat_of_neg (Summable.of_norm_bounded sM0 fun n => ?_) (Summable.of_norm_bounded sM0 fun n => ?_)
    · rw [ek, (gab hfi n).1]; exact (nb _ _).1
    · rw [ek, (gab hfi n).2]; exact (nb _ _).2
  have val : ∀ t : ℝ, HasSum (fun n : ℕ => aK f T (n + 1) * cos ((n + 1 : ℕ) * (2 * π / T) * t) + bK f T (n + 1) * sin ((n + 1 : ℕ) * (2 * π / T) * t)) (f t - aK f T 0 / 2) := fun t => by
    have P := (has_pointwise_sum_fourier_series_of_summable sF (t : AddCircle T)).nat_add_neg; have e : ∀ n : ℤ, fourier n (t : AddCircle T) = Complex.exp (Complex.I * ((n * (2 * π / T * t) : ℝ) : ℂ)) := fun n => by
      rw [fourier_coe_apply]; congr 1; push_cast; ring
    (have g := fun n : ℕ => gFD hfi n (2 * π / T * t)); simp only [ek, eF, e, smul_eq_mul, Int.cast_neg, Int.cast_natCast, g] at P
    (have e0 : gK f T 0 = ((aK f T 0 / 2 : ℝ) : ℂ) := by (have b0 : bK f T 0 = 0 := by simp [bK]); have := (gab hfi 0).1; rw [b0] at this; push_cast; simpa using this); rw [e0] at P
    simp only [Int.cast_zero, zero_mul, Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one, ← Complex.ofReal_add, Complex.hasSum_ofReal] at P; have W := (hasSum_nat_add_iff' 1).mpr P; convert W using 1
    · funext n; simp only [mul_assoc]
    · simp; ring
  (refine ⟨k1_k0.mpr ⟨_, v0 sM0.hasSum⟩, fun e he => ?_⟩); obtain ⟨N, hN⟩ := (weier (u := fun n t => aK f T (n + 1) * cos ((n + 1 : ℕ) * (2 * π / T) * t) + bK f T (n + 1) * sin ((n + 1 : ℕ) * (2 * π / T) * t))
    (D := univ) (fun n x _ => (abs_add_le _ _).trans (by rw [abs_mul, abs_mul]; exact add_le_add (mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)) (mul_le_of_le_one_right (abs_nonneg _) (abs_sin_le_one _)))) sM).2.1 e he
  (refine ⟨N, fun n hn x hx => ?_⟩); have := hN n hn x hx
  beta_reduce at this; rw [(val x).tsum_eq] at this; rw [FD]; rw [DV] at this; rwa [show ∀ a b c : ℝ, a + b - c = b - (c - a) from fun a b c => by ring]
example := enakomerna_fourierova (f := cos) (f' := fun t => -sin t) two_pi_pos continuous_cos cos_periodic finite_empty (fun t _ => hasDerivAt_cos t) (continuous_sin.neg.intervalIntegrable _ _) ((continuous_sin.neg.pow 2).intervalIntegrable _ _)
/-- Vrsta ∑_{n≥1} zⁿ/n na enotski krožnici, z = e^{ix}, x ∈ (0, 2π): delne vsote gredo proti −log(1 − z) (Dirichletov kriterij in Abelov izrek).
pomozno -/
theorem krog {x : ℝ} (h0 : 0 < x) (h1 : x < 2 * π) : Tendsto (fun N => ∑ n ∈ Finset.range N, Complex.exp (x * Complex.I) ^ n / (n : ℂ)) atTop (𝓝 (-Complex.log (1 - Complex.exp (x * Complex.I)))) ∧ 0 < (1 - Complex.exp (x * Complex.I)).re := by
  (obtain ⟨z, hz⟩ : ∃ z, z = Complex.exp (x * Complex.I) := ⟨_, rfl⟩; rw [← hz]; have nz : ‖z‖ = 1 := by rw [hz, Complex.norm_exp_ofReal_mul_I]); have hcos : cos x < 1 := lt_of_le_of_ne (cos_le_one x) fun h => by
    have := (cos_eq_one_iff_of_lt_of_lt (by linarith) h1).mp h; linarith
  (have re : 0 < (1 - z).re := by rw [hz, Complex.sub_re, Complex.one_re, Complex.exp_ofReal_mul_I_re]; linarith); have z1 : z ≠ 1 := fun h => by rw [h] at re; simp at re
  have hb : ∀ n, ‖∑ i ∈ Finset.range n, z ^ (i + 1)‖ ≤ 2 / ‖z - 1‖ := fun n => by
    simp only [pow_succ, ← Finset.sum_mul]; rw [geom_sum_eq z1, norm_mul, nz, mul_one, norm_div]; refine div_le_div_of_nonneg_right ((norm_sub_le _ _).trans ?_) (norm_nonneg _); rw [norm_pow, nz, one_pow, norm_one]; norm_num
  have ha : Antitone fun n : ℕ => 1 / ((n : ℝ) + 1) := fun m n h => by (have : (m : ℝ) ≤ n := by exact_mod_cast h); exact one_div_le_one_div_of_le (by positivity) (by linarith)
  obtain ⟨l, hl⟩ := cauchySeq_tendsto_of_complete (ha.cauchySeq_series_mul_of_tendsto_zero_of_bounded tendsto_one_div_add_atTop_nhds_zero_nat hb); have hl' : Tendsto (fun N => ∑ n ∈ Finset.range N, z ^ n / (n : ℂ)) atTop (𝓝 l) := by
    (rw [← tendsto_add_atTop_iff_nat 1]; refine hl.congr fun N => ?_); rw [Finset.sum_range_succ']
    (simp only [Nat.cast_zero, div_zero, add_zero]; refine Finset.sum_congr rfl fun i _ => ?_); rw [Complex.real_smul]; push_cast; ring
  refine ⟨?_, re⟩; have A := Complex.tendsto_tsum_powerSeries_nhdsWithin_lt hl'; rw [tendsto_map'_iff] at A; have B : Tendsto (fun r : ℝ => -Complex.log (1 - z * (r : ℂ))) (𝓝[<] 1) (𝓝 (-Complex.log (1 - z))) := by
    have : ContinuousAt (fun r : ℝ => -Complex.log (1 - z * (r : ℂ))) 1 := by
      (refine ContinuousAt.neg (ContinuousAt.clog (by fun_prop) ?_)); simp only [Complex.ofReal_one, mul_one]
      exact Or.inl re
    have := this.tendsto; simp only [Complex.ofReal_one, mul_one] at this; exact this.mono_left nhdsWithin_le_nhds
  have C : l = -Complex.log (1 - z) := by
    refine tendsto_nhds_unique (A.congr' ?_) B; filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (lt_mem_nhds (zero_lt_one' ℝ))] with r hr hr0
    (have : ‖z * (r : ℂ)‖ < 1 := by rw [norm_mul, nz, one_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr0]; exact hr); rw [Function.comp, ← (Complex.hasSum_taylorSeries_neg_log this).tsum_eq]
    exact tsum_congr fun n => by rw [mul_pow]; ring
  rw [← C]; exact hl'
/-- Žagasta vrsta: ∑_{n≥1} sin(nx)/n = (π − x)/2 za 0 < x < 2π.
pomozno -/
theorem zaga {x : ℝ} (h0 : 0 < x) (h1 : x < 2 * π) : V1 (fun n => sin (n * x) / n) ((π - x) / 2) := by
  have k := (Complex.continuous_im.tendsto _).comp (krog h0 h1).1; have hs : 0 < sin (x / 2) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have e : (1 : ℂ) - Complex.exp (x * Complex.I) = ((2 * sin (x / 2) : ℝ) : ℂ) * (Complex.cos ((x - π) / 2 : ℝ) + Complex.sin ((x - π) / 2 : ℝ) * Complex.I) := by
    (have c1 : cos x = 1 - 2 * sin (x / 2) ^ 2 := by have a := cos_sq' (x / 2); have b := cos_two_mul (x / 2); rw [mul_div_cancel₀ _ two_ne_zero] at b; linarith); have c2 : sin x = 2 * sin (x / 2) * cos (x / 2) := by
      rw [← sin_two_mul, mul_div_cancel₀ _ two_ne_zero]
    rw [Complex.exp_ofReal_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, show (x - π) / 2 = x / 2 - π / 2 by ring, cos_sub_pi_div_two, sin_sub_pi_div_two, c1, c2]
    simp only [Complex.ofReal_sub, Complex.ofReal_mul, Complex.ofReal_pow, Complex.ofReal_neg, Complex.ofReal_one, Complex.ofReal_ofNat]; ring
  (have ar : (-Complex.log (1 - Complex.exp (x * Complex.I))).im = (π - x) / 2 := by rw [Complex.neg_im, Complex.log_im, e, Complex.arg_mul_cos_add_sin_mul_I (by linarith) ⟨by linarith, by linarith⟩]; ring); rw [ar] at k
  (refine v1_v0.mpr ?_; simp only [Nat.cast_zero, zero_mul, sin_zero, zero_div, zero_add]; refine k.congr fun N => ?_); simp only [Function.comp, Complex.im_sum]
  (refine Finset.sum_congr rfl fun n _ => ?_); rw [← Complex.exp_nat_mul, show (n : ℂ) * (x * Complex.I) = ((n * x : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.div_natCast_im, Complex.exp_ofReal_mul_I_im]
/-- Lihi členi žage: ∑_{k≥0} sin((2k+1)x)/(2k+1) je π/4 na (0, π), −π/4 na (π, 2π) in 0 v 0 in π.
pomozno -/
theorem lihi (x : ℝ) : (0 < x → x < π → V0 (fun k => sin ((2 * k + 1 : ℕ) * x) / (2 * k + 1 : ℕ)) (π / 4)) ∧ (π < x → x < 2 * π → V0 (fun k => sin ((2 * k + 1 : ℕ) * x) / (2 * k + 1 : ℕ)) (-(π / 4))) ∧
    (x = 0 ∨ x = π → V0 (fun k => sin ((2 * k + 1 : ℕ) * x) / (2 * k + 1 : ℕ)) 0) := by
  have gen : ∀ A B : ℝ, V1 (fun n => sin (n * x) / n) A → V1 (fun n => sin (n * (2 * x)) / n) B → V0 (fun k => sin ((2 * k + 1 : ℕ) * x) / (2 * k + 1 : ℕ)) (A - B / 2) := fun A B hA hB => by
    (have h2 : Tendsto (fun N : ℕ => 2 * N) atTop atTop := tendsto_id.const_mul_atTop' two_pos); refine ((hA.comp h2).sub (hB.div_const 2)).congr fun N => ?_
    simp only [Function.comp]
    induction N with
    | zero => simp
    | succ N ih =>
      (rw [show 2 * (N + 1) = 2 * N + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ (n := N), Finset.sum_range_succ (n := N), ← ih]); have : ((2 * N + 1 + 1 : ℕ) : ℝ) = (N + 1 : ℕ) * 2 := by push_cast; ring
      (have t1 : sin ((2 * N + 1 + 1 : ℕ) * x) / ((2 * N + 1 + 1 : ℕ) : ℝ) = sin ((N + 1 : ℕ) * (2 * x)) / ((N + 1 : ℕ) : ℝ) / 2 := by rw [this, mul_assoc, div_div]); rw [t1]; ring
  refine ⟨fun h0 h1 => ?_, fun h0 h1 => ?_, fun h => ?_⟩
  · (have := gen _ _ (zaga h0 (by linarith)) (zaga (x := 2 * x) (by linarith) (by linarith))); rwa [show (π - x) / 2 - (π - 2 * x) / 2 / 2 = π / 4 by ring] at this
  · (have h3 := zaga (x := 2 * x - 2 * π) (by linarith) (by linarith)); have e : (fun n : ℕ => sin (n * (2 * x - 2 * π)) / (n : ℝ)) = fun n : ℕ => sin (n * (2 * x)) / n := funext fun n => by rw [mul_sub, sin_sub_nat_mul_two_pi]
    (rw [e] at h3; have := gen _ _ (zaga (by linarith [pi_pos]) h1) h3); rwa [show (π - x) / 2 - (π - (2 * x - 2 * π)) / 2 / 2 = -(π / 4) by ring] at this
  · have e : (fun k : ℕ => sin ((2 * k + 1 : ℕ) * x) / ((2 * k + 1 : ℕ) : ℝ)) = fun _ => 0 := funext fun k => by
      rcases h with rfl | rfl
      · simp
      · rw [sin_nat_mul_pi, zero_div]
    rw [e]; simp [V0]

/-! ## Razlaga 10: napetost stikala -/
/-- Napetost stikala s periodo T: U na prvi polovici vsake periode, 0 na drugi. -/
noncomputable def stik (U T t : ℝ) : ℝ := if Int.fract (t / T) < 1 / 2 then U else 0
/-- pomozno -/ theorem intS {T : ℝ} (hT : 0 < T) (U : ℝ) {g : ℝ → ℝ} (hg : Continuous g) : ∫ t in (0 : ℝ)..T, stik U T t * g t = U * ∫ t in (0 : ℝ)..(T / 2), g t := by
  (have fr : ∀ t ∈ Ioo 0 T, Int.fract (t / T) = t / T := fun t ht => Int.fract_eq_self.mpr ⟨(div_pos ht.1 hT).le, (div_lt_one hT).mpr ht.2⟩); have e1 : EqOn (fun t => U * g t) (fun t => stik U T t * g t) (Ioo 0 (T / 2)) := fun t ht => by
    (have : t / T < 1 / 2 := by rw [div_lt_iff₀ hT]; linarith [ht.2]); simp only [stik, fr t ⟨ht.1, by linarith [ht.2]⟩, this, ↓reduceIte]
  have e2 : EqOn (fun _ => (0 : ℝ)) (fun t => stik U T t * g t) (Ioo (T / 2) T) := fun t ht => by (have : ¬ t / T < 1 / 2 := by rw [div_lt_iff₀ hT]; linarith [ht.1]); simp only [stik, fr t ⟨by linarith [ht.1], ht.2⟩, this, ↓reduceIte, zero_mul]
  have i1 : IntervalIntegrable (fun t => stik U T t * g t) volume 0 (T / 2) := by
    (rw [intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)]); exact ((intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)).mp ((hg.const_mul U).intervalIntegrable _ _)).congr_fun e1 measurableSet_Ioo
  have i2 : IntervalIntegrable (fun t => stik U T t * g t) volume (T / 2) T := by (rw [intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)]); exact integrableOn_zero.congr_fun e2 measurableSet_Ioo
  (rw [← intervalIntegral.integral_add_adjacent_intervals i1 i2, ← intervalIntegral.integral_congr_Ioo_of_le (by linarith) e1, ← intervalIntegral.integral_congr_Ioo_of_le (by linarith) e2]); simp
/-- pomozno -/ theorem polT {T : ℝ} (hT : 0 < T) (n : ℕ) : cos (n * (2 * π / T) * (T / 2)) = (-1) ^ n ∧ sin (n * (2 * π / T) * (T / 2)) = 0 := by (have : (n : ℝ) * (2 * π / T) * (T / 2) = n * π := by field_simp); rw [this]; exact ⟨cos_nat_mul_pi n, sin_nat_mul_pi n⟩
/-- pomozno -/ theorem stK {T : ℝ} (hT : 0 < T) (U : ℝ) {n : ℕ} (hn : 1 ≤ n) : aK (stik U T) T n = 0 ∧ bK (stik U T) T n = U / (n * π) * (1 - (-1) ^ n) ∧ bK (stik U T) T n = 2 * U / T * ∫ t in (0 : ℝ)..(T / 2), sin (n * (2 * π / T) * t) := by
  (have hn' : (0 : ℝ) < n := by exact_mod_cast hn); have hw : (n : ℝ) * (2 * π / T) ≠ 0 := by positivity
  (rw [aK, bK, intS hT U (by fun_prop), intS hT U (by fun_prop), icos hw, isin hw, (polT hT n).1, (polT hT n).2]); refine ⟨by simp, by field_simp, by ring⟩
/-- Razlaga 10: T = 2 ms da ω₀ = 1000π; odstopanje u − 12 je liho (povsod razen v trenutkih preklopa), zato so aₙ = 0 za n ≥ 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#stikalo-liho
besedilo: »$\omega_0 = 1000\pi\,\mathrm{s^{-1}}$, napetost je $u = U = 24\,\mathrm{V}$ na prvi polovici periode in $0$ na drugi. Odstopanje $u - 12$ je liha funkcija, zato so vsi $a_n$ z $n \ge 1$ enaki $0$.« -/
theorem stikalo_liho : 2 * π / 0.002 = 1000 * π ∧ (∀ t : ℝ, Int.fract (t / 0.002) ≠ 0 → Int.fract (t / 0.002) ≠ 1 / 2 → stik 24 0.002 (-t) - 12 = -(stik 24 0.002 t - 12)) ∧ ∀ n : ℕ, 1 ≤ n → aK (stik 24 0.002) 0.002 n = 0 := by
  (refine ⟨by ring, fun t h0 h1 => ?_, fun n hn => (stK (by norm_num) 24 hn).1⟩); simp only [stik]
  rw [neg_div, Int.fract_neg h0]; rcases lt_or_gt_of_ne h1 with h | h
  · rw [ite_eq_right (by linarith), ite_eq_left h]; norm_num
  · rw [ite_eq_left (by linarith), ite_eq_right (by linarith)]; norm_num
/-- pomozno -/ theorem fr14 : Int.fract ((0.0005 : ℝ) / 0.002) = 1 / 4 := by norm_num
example := stikalo_liho.2.1 0.0005 (by rw [fr14]; norm_num) (by rw [fr14]; norm_num)
example := stikalo_liho.2.2 1 le_rfl
/-- Razlaga 10: bₙ = (2U/T)∫₀^{T/2} sin nω₀t dt = U/(nπ)·(1 − (−1)ⁿ) za n ≥ 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#stikalo-b
besedilo: »$$\begin{aligned} b_n &= \frac{2U}{T}\int_0^{T/2}\sin n\omega_0 t\,dt \\ &= \frac{U}{n\pi}\left(1 - (-1)^n\right). \end{aligned}$$« -/
theorem stikalo_b {T : ℝ} (hT : 0 < T) (U : ℝ) {n : ℕ} (hn : 1 ≤ n) : bK (stik U T) T n = 2 * U / T * ∫ t in (0 : ℝ)..(T / 2), sin (n * (2 * π / T) * t) ∧ 2 * U / T * ∫ t in (0 : ℝ)..(T / 2), sin (n * (2 * π / T) * t) = U / (n * π) * (1 - (-1) ^ n) :=
  have k := stK hT U hn
  ⟨k.2.2, k.2.2.symm.trans k.2.1⟩
example := stikalo_b (T := 0.002) (by norm_num) 24 (le_refl 1)
/-- Razlaga 10: sodi harmoniki so 0, lihi imajo bₙ = 2U/(nπ).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#stikalo-lihi
besedilo: »Sodi harmoniki izginejo, lihi imajo $b_n = \frac{2U}{n\pi}$:« -/
theorem stikalo_lihi {T : ℝ} (hT : 0 < T) (U : ℝ) {n : ℕ} (hn : 1 ≤ n) : (Even n → bK (stik U T) T n = 0) ∧ (Odd n → bK (stik U T) T n = 2 * U / (n * π)) := by
  rw [(stK hT U hn).2.1]; exact ⟨fun h => by rw [h.neg_one_pow]; ring, fun h => by rw [h.neg_one_pow]; ring⟩
example := (stikalo_lihi (T := 0.002) (by norm_num) 24 (le_refl 1)).2 odd_one
example := (stikalo_lihi (T := 0.002) (by norm_num) 24 (show 1 ≤ 2 by norm_num)).1 even_two
/-- pomozno -/ theorem stV (t : ℝ) : ∃ S, V0 (fun k => sin ((2 * k + 1 : ℕ) * (1000 * π) * t) / (2 * k + 1 : ℕ)) S ∧ (Int.fract (t / 0.002) ≠ 0 → Int.fract (t / 0.002) ≠ 1 / 2 → 12 + 48 / π * S = stik 24 0.002 t) ∧
    (Int.fract (t / 0.002) = 0 ∨ Int.fract (t / 0.002) = 1 / 2 → S = 0 ∧ ∀ k : ℕ, sin ((2 * k + 1 : ℕ) * (1000 * π) * t) = 0) := by
  (obtain ⟨y, hy⟩ : ∃ y, y = Int.fract (t / 0.002) := ⟨_, rfl⟩; have y0 : 0 ≤ y := hy ▸ Int.fract_nonneg _); have y1 : y < 1 := hy ▸ Int.fract_lt_one _
  have pp := pi_pos; have e : ∀ k : ℕ, sin ((2 * k + 1 : ℕ) * (1000 * π) * t) = sin ((2 * k + 1 : ℕ) * (2 * π * y)) := fun k => by
    (have : t = 0.002 * (y + ⌊t / 0.002⌋) := by rw [hy, Int.fract_add_floor]; ring); rw [show ((2 * k + 1 : ℕ) : ℝ) * (1000 * π) * t = (2 * k + 1 : ℕ) * (2 * π * y) + (((2 * k + 1 : ℕ) : ℤ) * ⌊t / 0.002⌋ : ℤ) * (2 * π) by
      rw [Int.cast_mul, Int.cast_natCast]; linear_combination (((2 * k + 1 : ℕ) : ℝ) * (1000 * π)) * this, sin_add_int_mul_two_pi]
  simp only [e, ← hy, stik]; have L := lihi (2 * π * y); have pi0 : π ≠ 0 := pi_ne_zero; rcases y0.eq_or_lt with h | h
  · rw [← h]; refine ⟨0, by simp [V0], fun h => absurd rfl h, fun _ => ⟨rfl, fun k => by simp⟩⟩
  rcases lt_trichotomy y (1 / 2) with h2 | h2 | h2
  · (refine ⟨_, L.1 (by positivity) (by nlinarith), fun _ _ => ?_, fun h' => by rcases h' with h' | h' <;> linarith⟩); rw [ite_eq_left h2]; field_simp; norm_num
  · (have e2 : 2 * π * y = π := by rw [h2]; ring); refine ⟨_, L.2.2 (Or.inr e2), fun _ h' => absurd h2 h', fun _ => ⟨rfl, fun k => by rw [e2, sin_nat_mul_pi]⟩⟩
  · (refine ⟨_, L.2.1 (by nlinarith) (by nlinarith), fun _ _ => ?_, fun h' => by rcases h' with h' | h' <;> linarith⟩); rw [ite_eq_right (by linarith)]; field_simp; norm_num
/-- Razlaga 10: vrsta 12 + (48/π)∑_{n lih} sin(nω₀t)/n je enaka u(t) v vsakem trenutku, ko ni preklopa, ob preklopih pa 12 (n = 2k + 1, ω₀ = 1000π).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#stikalo-vrsta
besedilo: »$$u(t) = 12 + \frac{48}{\pi}\sum_{n\ \text{lih}}\frac{\sin n\omega_0 t}{n}$$« -/
theorem stikalo_vrsta (t : ℝ) : ∃ S, V0 (fun k => sin ((2 * k + 1 : ℕ) * (1000 * π) * t) / (2 * k + 1 : ℕ)) S ∧ 12 + 48 / π * S = if Int.fract (t / 0.002) = 0 ∨ Int.fract (t / 0.002) = 1 / 2 then 12 else stik 24 0.002 t := by
  obtain ⟨S, h1, h2, h3⟩ := stV t; refine ⟨S, h1, ?_⟩; split_ifs with h
  · rw [(h3 h).1]; ring
  · push Not at h; exact h2 h.1 h.2
/-- Razlaga 10, odgovori (a)–(c): povprečje 12 V; amplitudi pri 1/T = 500 Hz in 3/T = 1500 Hz sta 48/π ≈ 15,3 V in 16/π ≈ 5,09 V; ob preklopu so vsi sinusi 0 in vrsta da 12 V, sredino med 24 in 0.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#stikalo-odgovor
besedilo: »(a) Povprečje je $12\,\mathrm{V}$. (b) Pri $500\,\mathrm{Hz}$ je amplituda $\frac{48}{\pi} = 15{,}3\,\mathrm{V}$, pri $1500\,\mathrm{Hz}$ pa $\frac{16}{\pi} = 5{,}09\,\mathrm{V}$. (c) Ob preklopu so vsi sinusi $0$, vrsta da $12\,\mathrm{V}$, sredino skoka.« -/
theorem stikalo_odgovor : 1 / 0.002 * (∫ t in (0 : ℝ)..0.002, stik 24 0.002 t) = 12 ∧ (1 : ℝ) / 0.002 = 500 ∧ (3 : ℝ) / 0.002 = 1500 ∧
    bK (stik 24 0.002) 0.002 1 = 48 / π ∧ |48 / π - 15.3| < 0.05 ∧ bK (stik 24 0.002) 0.002 3 = 16 / π ∧ |16 / π - 5.09| < 0.005 ∧
    ∀ t : ℝ, Int.fract (t / 0.002) = 0 ∨ Int.fract (t / 0.002) = 1 / 2 → (∀ k : ℕ, sin ((2 * k + 1 : ℕ) * (1000 * π) * t) = 0) ∧
      ∃ S, V0 (fun k => sin ((2 * k + 1 : ℕ) * (1000 * π) * t) / (2 * k + 1 : ℕ)) S ∧ 12 + 48 / π * S = 12 ∧ (12 : ℝ) = (24 + 0) / 2 := by
  (have p1 := pi_gt_d4; have p2 := pi_lt_d4; have p0 := pi_pos; have i := intS (T := 0.002) (by norm_num) 24 (g := fun _ => 1) continuous_const); simp only [mul_one] at i
  refine ⟨by rw [i]; norm_num, by norm_num, by norm_num, ?_, ?_, ?_, ?_, fun t ht => ?_⟩
  · rw [(stikalo_lihi (by norm_num) 24 (le_refl 1)).2 odd_one]; push_cast; ring
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p0, div_lt_iff₀ p0]; constructor <;> nlinarith
  · rw [(stikalo_lihi (by norm_num) 24 (by norm_num : 1 ≤ 3)).2 (by decide)]; push_cast; field_simp; norm_num
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p0, div_lt_iff₀ p0]; constructor <;> nlinarith
  · obtain ⟨S, h1, -, h3⟩ := stV t; exact ⟨(h3 ht).2, S, h1, by rw [(h3 ht).1]; ring, by norm_num⟩
example := stikalo_odgovor.2.2.2.2.2.2.2 0 (by simp)

/-! ## Primer 1: rastoča renta -/
/-- Formula Primera 1: ∑_{n≥1} n xⁿ⁻¹ = 1/(1 − x)² za |x| < 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#formula-primer-1
besedilo: »$\sum_{n=1}^\infty n x^{n-1} = \frac{1}{(1-x)^2}$ za $|x| < 1$« -/
theorem formula_primer1 {x : ℝ} (h : |x| < 1) : V1 (fun n => (n : ℝ) * x ^ (n - 1)) (1 / (1 - x) ^ 2) := dg1 h
example := formula_primer1 (x := 1 / 2) (by norm_num [abs_of_pos])
/-- pomozno -/ theorem limn : Tendsto (fun n : ℕ => (n : ℝ) / (n + 1)) atTop (𝓝 1) := tendsto_natCast_div_add_atTop 1
/-- Primer 1, korak 1: za cₙ = n je limita n/(n + 1) = 1 konvergenčni polmer.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-1-polmer
besedilo: »Koeficienti so $c_n = n$, zato je $R = \lim \frac{n}{n+1} = 1$.« -/
theorem primer1_polmer : Tendsto (fun n : ℕ => (n : ℝ) / (n + 1)) atTop (𝓝 1) ∧ Polmer (fun n => (n : ℝ)) 0 1 := by
  refine ⟨limn, ?_⟩; have := polR (c := fun n => (n : ℝ)) (R := 1) 0 (by filter_upwards [eventually_ge_atTop 1] with n hn using Nat.cast_ne_zero.mpr (by omega)) (limn.congr fun n => by rw [abs_of_nonneg (by positivity)]; push_cast; rfl)
  rwa [ENNReal.ofReal_one] at this
/-- pomozno -/ theorem x105 : |(1 : ℝ) / 1.05| < 1 := by rw [abs_of_pos (by norm_num)]; norm_num
/-- Primer 1, korak 2: x = 1/1,05 ≈ 0,952 je znotraj (−1, 1), zato vrsta konvergira.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-1-znotraj
besedilo: »Naš $x = \frac{1}{1{,}05} \approx 0{,}952$ leži znotraj konvergenčnega intervala, vsota je končna.« -/
theorem primer1_znotraj : |(1 : ℝ) / 1.05 - 0.952| < 0.0005 ∧ |(1 : ℝ) / 1.05| < 1 ∧ K1 fun n => (n : ℝ) * (1 / 1.05) ^ n := ⟨by norm_num [abs_lt], x105, _, dg x105⟩
/-- Primer 1, korak 3: ∑_{n≥1} n xⁿ = x·∑ n xⁿ⁻¹ = x/(1 − x)² za |x| < 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-1-mnozenje
besedilo: »Odvajano geometrijsko vrsto pomnožimo z $x$, da se potenca ujame: $\sum_{n=1}^\infty n x^n = \frac{x}{(1 - x)^2}$.« -/
theorem primer1_mnozenje {x : ℝ} (h : |x| < 1) : (∀ n : ℕ, 1 ≤ n → x * (n * x ^ (n - 1)) = n * x ^ n) ∧ V1 (fun n => (n : ℝ) * x ^ n) (x / (1 - x) ^ 2) := by
  (refine ⟨fun n hn => ?_, dg h⟩); obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [Nat.add_sub_cancel, pow_succ]; ring
example := (primer1_mnozenje (x := 1 / 2) (by norm_num [abs_of_pos])).1 1 le_rfl
/-- Primer 1, korak 4: za x = 1/1,05 je x/(1 − x)² = 1,05/(1,05 − 1)².
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-1-razsiritev
besedilo: »Ulomek razširimo z $1{,}05^2$, ker se tako znebimo dvojnega ulomka: $\frac{x}{(1-x)^2} = \frac{1{,}05}{(1{,}05 - 1)^2}$.« -/
theorem primer1_razsiritev {x : ℝ} (h : x = 1 / 1.05) : x / (1 - x) ^ 2 = x * 1.05 ^ 2 / ((1 - x) ^ 2 * 1.05 ^ 2) ∧ x / (1 - x) ^ 2 = 1.05 / (1.05 - 1) ^ 2 := by subst h; norm_num
example := primer1_razsiritev rfl
/-- pomozno -/ theorem renta : V1 (fun n => 100 * (n : ℝ) * (1 / 1.05) ^ n) 42000 := by
  (have := (dg x105).const_mul 100; rw [show (100 : ℝ) * (1 / 1.05 / (1 - 1 / 1.05) ^ 2) = 42000 by norm_num] at this); refine this.congr fun N => ?_
  rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun n _ => by ring
/-- Primer 1, korak 5: 1,05/0,05² = 420 in vsota sedanjih vrednosti izplačil 100n € je 42 000 €.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-1-vstavimo
besedilo: »Vstavimo: $\frac{1{,}05}{0{,}05^2} = 420$, torej $S = 100 \cdot 420 = 42\,000\,€$.« -/
theorem primer1_vstavimo : (1.05 : ℝ) / 0.05 ^ 2 = 420 ∧ (100 : ℝ) * 420 = 42000 ∧ V1 (fun n => 100 * (n : ℝ) * (1 / 1.05) ^ n) 42000 := ⟨by norm_num, by norm_num, renta⟩
/-- Primer 1, korak 6: izplačila rastejo čez vse meje, vsota sedanjih vrednosti pa je 42 000 €; pri obrestni meri 0 (x = 1) vrsta divergira.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-1-odgovor
besedilo: »čeprav izplačila rastejo čez vse meje, je njihova skupna sedanja vrednost $42\,000\,€$. Pri obrestni meri $0\,\%$ bi bil $x = 1$, krajišče intervala, in vsota ne bi bila končna.« -/
theorem primer1_odgovor : Tendsto (fun n : ℕ => 100 * (n : ℝ)) atTop atTop ∧ V1 (fun n => 100 * (n : ℝ) * (1 / 1.05) ^ n) 42000 ∧ (1 : ℝ) / (1 + 0) = 1 ∧ ¬ K1 fun n => 100 * (n : ℝ) * 1 ^ n := by
  (have h : Tendsto (fun n : ℕ => 100 * (n : ℝ)) atTop atTop := tendsto_natCast_atTop_atTop.const_mul_atTop (by norm_num)); refine ⟨h, renta, by norm_num, fun hk => ?_⟩
  have := pot (k1_k0.mp hk); simp only [one_pow, mul_one] at this; exact not_tendsto_nhds_of_tendsto_atTop h 0 this

/-! ## Primer 2: hranilnik toplote -/
/-- pomozno -/ theorem itsin {c T : ℝ} (hc : c ≠ 0) : ∫ t in (0 : ℝ)..T, t * sin (c * t) = -(T * cos (c * T) / c) + sin (c * T) / c ^ 2 := by
  have d : ∀ t : ℝ, HasDerivAt (fun t => -(t * cos (c * t) / c) + sin (c * t) / c ^ 2) (t * sin (c * t)) t := fun t => by
    have i := (hasDerivAt_id t).const_mul c; have := ((((hasDerivAt_id t).mul i.cos).div_const c).neg).add (i.sin.div_const (c ^ 2)); simp only [id, mul_one, one_mul] at this; refine this.congr_deriv ?_; field_simp; ring
  (rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => d t) ((by fun_prop : Continuous _).intervalIntegrable _ _)]); simp
/-- pomozno -/ theorem itcos {c T : ℝ} (hc : c ≠ 0) : ∫ t in (0 : ℝ)..T, t * cos (c * t) = T * sin (c * T) / c + (cos (c * T) - 1) / c ^ 2 := by
  have d : ∀ t : ℝ, HasDerivAt (fun t => t * sin (c * t) / c + cos (c * t) / c ^ 2) (t * cos (c * t)) t := fun t => by
    have i := (hasDerivAt_id t).const_mul c; have := (((hasDerivAt_id t).mul i.sin).div_const c).add (i.cos.div_const (c ^ 2)); simp only [id, mul_one, one_mul] at this; refine this.congr_deriv ?_; field_simp; ring
  (rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => d t) ((by fun_prop : Continuous _).intervalIntegrable _ _)]); simp; ring
/-- Temperatura v hranilniku na periodi 0 < t < 6. -/
noncomputable def vt (t : ℝ) : ℝ := 62 - 2 * t
/-- Primer 2, korak 1: a₀/2 = (1/6)∫₀⁶ (62 − 2t) dt = (62 + 50)/2 = 56.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-2-povprecje
besedilo: »$\frac{a_0}{2} = \frac{62 + 50}{2} = 56$.« -/
theorem primer2_povprecje : aK vt 6 0 / 2 = (vt 0 + vt 6) / 2 ∧ (vt 0 + vt 6) / 2 = (62 + 50) / 2 ∧ aK vt 6 0 / 2 = 56 := by
  have : aK vt 6 0 / 2 = 56 := by (simp only [aK, vt, Nat.cast_zero, zero_mul, cos_zero, mul_one]; rw [intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous _).intervalIntegrable _ _), intervalIntegral.integral_const_mul, integral_id]); norm_num
  refine ⟨by rw [this]; norm_num [vt], by norm_num [vt], this⟩
/-- pomozno -/ theorem w6 {n : ℕ} (hn : 1 ≤ n) : (n : ℝ) * (2 * π / 6) ≠ 0 := by (have : (0 : ℝ) < n := by exact_mod_cast hn); positivity
/-- pomozno -/ theorem vtK {n : ℕ} (hn : 1 ≤ n) : aK vt 6 n = 0 ∧ bK vt 6 n = 2 / 6 * ∫ t in (0 : ℝ)..6, -2 * t * sin (n * (2 * π / 6) * t) := by
  (have hw := w6 hn; have P := perN (T := 6) (by norm_num) n); have e1 : ∀ t : ℝ, vt t * cos (n * (2 * π / 6) * t) = 62 * cos (n * (2 * π / 6) * t) - 2 * (t * cos (n * (2 * π / 6) * t)) := fun t => by rw [vt]; ring
  (have e2 : ∀ t : ℝ, vt t * sin (n * (2 * π / 6) * t) = 62 * sin (n * (2 * π / 6) * t) + -2 * t * sin (n * (2 * π / 6) * t) := fun t => by rw [vt]; ring); simp only [aK, bK, e1, e2]
  constructor
  · rw [intervalIntegral.integral_sub ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _), intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, icos hw, itcos hw, P.1, P.2]; simp
  · rw [intervalIntegral.integral_add ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _), intervalIntegral.integral_const_mul, isin hw, P.1]; simp
/-- Primer 2, korak 2: 6 − 2t je liha glede na t = 3, cos(nω₀t) soda glede na t = 3, zato je aₙ = 0 za n ≥ 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-2-a
besedilo: »Odstopanje $\vartheta - 56 = 6 - 2t$ je liho glede na sredino periode $t = 3$. Kosinusi $\cos n\omega_0 t$ so glede nanjo sodi, zato je $a_n = 0$ za $n \ge 1$.« -/
theorem primer2_a : (∀ t : ℝ, vt t - 56 = 6 - 2 * t) ∧ (∀ s : ℝ, vt (3 + s) - 56 = -(vt (3 - s) - 56)) ∧ (∀ (n : ℕ) (s : ℝ), cos (n * (2 * π / 6) * (3 + s)) = cos (n * (2 * π / 6) * (3 - s))) ∧ ∀ n : ℕ, 1 ≤ n → aK vt 6 n = 0 := by
  (refine ⟨fun t => by rw [vt]; ring, fun s => by simp only [vt]; ring, fun n s => ?_, fun n hn => (vtK hn).1⟩); rw [show (n : ℝ) * (2 * π / 6) * (3 + s) = n * (2 * π) - n * (2 * π / 6) * (3 - s) by ring, cos_nat_mul_two_pi_sub]
example := primer2_a.2.2.2 1 le_rfl
/-- Primer 2, korak 3: konstanta ne prispeva, bₙ = (2/6)∫₀⁶ (−2t) sin nω₀t dt (ω₀ = 2π/6).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-2-konstanta
besedilo: »Konstanta k $b_n$ ne prispeva, ostane $b_n = \frac{2}{6}\int_0^6 (-2t)\sin n\omega_0 t\,dt$.« -/
theorem primer2_konstanta {n : ℕ} (hn : 1 ≤ n) : (∫ t in (0 : ℝ)..6, 62 * sin (n * (2 * π / 6) * t) = 0) ∧ bK vt 6 n = 2 / 6 * ∫ t in (0 : ℝ)..6, -2 * t * sin (n * (2 * π / 6) * t) := by
  refine ⟨?_, (vtK hn).2⟩; rw [intervalIntegral.integral_const_mul, isin (w6 hn), (perN (T := 6) (by norm_num) n).1]; simp
example := primer2_konstanta (le_refl 1)
/-- pomozno -/ theorem ts6 {n : ℕ} (hn : 1 ≤ n) : ∫ t in (0 : ℝ)..6, t * sin (n * (2 * π / 6) * t) = -(6 / (n * (2 * π / 6))) := by (have P := perN (T := 6) (by norm_num) n); rw [itsin (w6 hn), P.1, P.2]; simp
/-- Primer 2, korak 4: robni člen, integral kosinusa čez cele periode 0 in ∫₀⁶ t sin nω₀t dt = −6/(nω₀) = −18/(nπ).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-2-po-delih
besedilo: »Po delih: robni člen je $-\frac{t\cos n\omega_0 t}{n\omega_0}$ med $0$ in $6$, preostali integral kosinusa čez cele periode pa je $0$. Zato je $\int_0^6 t\sin n\omega_0 t\,dt = -\frac{6}{n\omega_0}$, kar je $-\frac{18}{n\pi}$.« -/
theorem primer2_po_delih {n : ℕ} (hn : 1 ≤ n) : (∫ t in (0 : ℝ)..6, t * sin (n * (2 * π / 6) * t) = (-(6 * cos (n * (2 * π / 6) * 6) / (n * (2 * π / 6))) - -(0 * cos (n * (2 * π / 6) * 0) / (n * (2 * π / 6)))) +
        1 / (n * (2 * π / 6)) * ∫ t in (0 : ℝ)..6, cos (n * (2 * π / 6) * t)) ∧ (∫ t in (0 : ℝ)..6, cos (n * (2 * π / 6) * t) = 0) ∧
    (∫ t in (0 : ℝ)..6, t * sin (n * (2 * π / 6) * t) = -(6 / (n * (2 * π / 6)))) ∧ -(6 / (n * (2 * π / 6))) = -(18 / (n * π)) := by
  (have hn' : (0 : ℝ) < n := by exact_mod_cast hn); have P := perN (T := 6) (by norm_num) n
  (have c0 : ∫ t in (0 : ℝ)..6, cos (n * (2 * π / 6) * t) = 0 := by rw [icos (w6 hn), P.2, zero_div]); refine ⟨by rw [c0, ts6 hn, P.1]; ring, c0, ts6 hn, by field_simp; norm_num⟩
example := primer2_po_delih (le_refl 1)
/-- pomozno -/ theorem vtb {n : ℕ} (hn : 1 ≤ n) : bK vt 6 n = 12 / (n * π) := by
  (have hn' : (0 : ℝ) < n := by exact_mod_cast hn); rw [(vtK hn).2]; simp only [mul_assoc (-2 : ℝ)]
  rw [intervalIntegral.integral_const_mul]; simp only [← mul_assoc]; rw [ts6 hn]; field_simp; norm_num
/-- Primer 2, korak 5: bₙ = −(2/3)·(−18/(nπ)) = 12/(nπ).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-2-b
besedilo: »Sledi $b_n = -\frac23 \cdot \left(-\frac{18}{n\pi}\right) = \frac{12}{n\pi}$.« -/
theorem primer2_b {n : ℕ} (hn : 1 ≤ n) : bK vt 6 n = -(2 / 3) * -(18 / (n * π)) ∧ -(2 / 3) * -(18 / (n * π)) = 12 / (n * π) := by (have : -(2 / 3) * -(18 / (n * π)) = 12 / (n * π) := by ring); exact ⟨by rw [this, vtb hn], this⟩
example := primer2_b (le_refl 1)
/-- Primer 2, korak 6: za 0 < t < 6 je 62 − 2t = 56 + (12/π)∑_{n≥1} sin(nπt/3)/n; prva amplituda je 12/π ≈ 3,82.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-2-vrsta
besedilo: »Vrsta: $\vartheta(t) = 56 + \frac{12}{\pi}\sum_{n=1}^\infty \frac{1}{n}\sin\frac{n\pi t}{3}$. Prvi harmonik ima amplitudo $\frac{12}{\pi} = 3{,}82\,\mathrm{°C}$.« -/
theorem primer2_vrsta : (∀ t : ℝ, 0 < t → t < 6 → ∃ S, V1 (fun n => 1 / n * sin (n * π * t / 3)) S ∧ vt t = 56 + 12 / π * S) ∧ bK vt 6 1 = 12 / π ∧ |12 / π - 3.82| < 0.005 := by
  have p0 := pi_pos; refine ⟨fun t h0 h1 => ⟨_, (zaga (x := π * t / 3) (by positivity) (by nlinarith)).congr fun N => ?_, ?_⟩, by rw [vtb le_rfl]; simp, ?_⟩
  · exact Finset.sum_congr rfl fun n _ => by beta_reduce; rw [show ((n + 1 : ℕ) : ℝ) * (π * t / 3) = (n + 1 : ℕ) * π * t / 3 by ring]; ring
  · rw [vt]; field_simp; ring
  · have p1 := pi_gt_d4; have p2 := pi_lt_d4; rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p0, div_lt_iff₀ p0]; constructor <;> nlinarith
example := primer2_vrsta.1 1 (by norm_num) (by norm_num)
/-- Primer 2, korak 7: ob t = 0 je leva limita (konec prejšnje periode) 50, desna 62; vsota vrste je (50 + 62)/2 = 56.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-2-skok
besedilo: »Ob $t = 0$ temperatura skoči s $50$ na $62\,\mathrm{°C}$. Vsota vrste je $\frac{50 + 62}{2} = 56\,\mathrm{°C}$.« -/
theorem primer2_skok : Tendsto vt (𝓝[<] 6) (𝓝 50) ∧ Tendsto vt (𝓝[>] 0) (𝓝 62) ∧ ∃ S, V1 (fun n => 1 / n * sin (n * π * 0 / 3)) S ∧ 56 + 12 / π * S = (50 + 62) / 2 ∧ ((50 : ℝ) + 62) / 2 = 56 := by
  (have c : Continuous vt := by unfold vt; fun_prop); refine ⟨?_, ?_, 0, by simp [V1], by norm_num, by norm_num⟩
  · have := (c.tendsto 6).mono_left (nhdsWithin_le_nhds (s := Iio 6)); rwa [show vt 6 = 50 by norm_num [vt]] at this
  · have := (c.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0)); rwa [show vt 0 = 62 by norm_num [vt]] at this

/-! ## Primer 3: dvig odmikača -/
/-- Dvig odmikača na [−π, π]. -/
noncomputable def hd (φ : ℝ) : ℝ := 9 * (φ / π) ^ 2
/-- pomozno -/ theorem rep {N : ℕ} (hN : 1 ≤ N) : Summable (fun n : ℕ => 1 / ((N + 1 + n : ℕ) : ℝ) ^ 2) ∧ ∑' n : ℕ, 1 / ((N + 1 + n : ℕ) : ℝ) ^ 2 < 1 / (N : ℝ) := by
  (have hN' : (0 : ℝ) < N := by exact_mod_cast hN); have s1 : Summable (fun n : ℕ => 1 / ((N + 1 + n : ℕ) : ℝ) ^ 2) := by simpa only [add_comm (N + 1)] using (summable_nat_add_iff (N + 1)).mpr s2
  have T : HasSum (fun n : ℕ => 1 / ((N + n : ℕ) : ℝ) - 1 / ((N + (n + 1) : ℕ) : ℝ)) (1 / N) := by
    refine (hasSum_iff_tendsto_nat_of_nonneg (fun n => ?_) _).mpr ?_
    · rw [sub_nonneg]; exact one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)
    · (simp only [Finset.sum_range_sub' (fun n => 1 / ((N + n : ℕ) : ℝ))]); have : Tendsto (fun n : ℕ => 1 / ((N + n : ℕ) : ℝ)) atTop (𝓝 0) := by simpa only [add_comm N] using (tendsto_add_atTop_iff_nat N).mpr lim1n
      simpa using this.const_sub (1 / ((N + 0 : ℕ) : ℝ))
  refine ⟨s1, ?_⟩; rw [← T.tsum_eq]; have lt : ∀ n : ℕ, 1 / ((N + 1 + n : ℕ) : ℝ) ^ 2 < 1 / ((N + n : ℕ) : ℝ) - 1 / ((N + (n + 1) : ℕ) : ℝ) := fun n => by
    (push_cast; have h1 : (0 : ℝ) < N + n := by positivity); rw [div_sub_div _ _ (by positivity) (by positivity), div_lt_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  exact Summable.tsum_lt_tsum (fun n => (lt n).le) (lt 0) s1 T.summable
/-- Formula Primera 3: ostanek vrste obratnih kvadratov po N ≥ 1 členih je manjši od 1/N.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#formula-ostanek
besedilo: »$\sum_{n > N}\frac{1}{n^2} < \frac1N$« -/
theorem formula_ostanek {N : ℕ} (hN : 1 ≤ N) : ∑' n : ℕ, 1 / ((N + 1 + n : ℕ) : ℝ) ^ 2 < 1 / (N : ℝ) := (rep hN).2
example := formula_ostanek (le_refl 1)
/-- pomozno -/ theorem x2 (n : ℕ) (hn : 1 ≤ n) : (∫ φ in (0 : ℝ)..π, φ ^ 2 * cos (n * φ) = π ^ 2 * sin (n * π) / n - 0 - 2 / n * ∫ φ in (0 : ℝ)..π, φ * sin (n * φ)) ∧ ∫ φ in (0 : ℝ)..π, φ * sin (n * φ) = -(π * cos (n * π) / n) := by
  (have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); have b : ∫ φ in (0 : ℝ)..π, φ * sin (n * φ) = -(π * cos (n * π) / n) := by rw [itsin hn', sin_nat_mul_pi]; simp
  refine ⟨?_, b⟩; rw [b]; have d : ∀ t : ℝ, HasDerivAt (fun t => t ^ 2 * sin (n * t) / n + 2 * t * cos (n * t) / n ^ 2 - 2 * sin (n * t) / n ^ 3) (t ^ 2 * cos (n * t)) t := fun t => by
    have i := (hasDerivAt_id t).const_mul (n : ℝ); have := ((((hasDerivAt_id t).pow 2).mul i.sin).div_const (n : ℝ)).add ((((hasDerivAt_id t).const_mul 2).mul i.cos).div_const ((n : ℝ) ^ 2)) |>.sub ((i.sin.const_mul 2).div_const ((n : ℝ) ^ 3))
    simp only [id, mul_one] at this; refine this.congr_deriv ?_; field_simp; norm_num; ring
  (rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => d t) ((by fun_prop : Continuous _).intervalIntegrable _ _), sin_nat_mul_pi]); simp; field_simp
/-- Primer 3, korak 1: h je soda, zato je bₙ = (1/π)∫_{−π}^{π} h sin nφ dφ = 0; povprečje je (1/π)∫₀^π 9φ²/π² dφ = 3.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-povprecje
besedilo: »Funkcija je soda, zato je $b_n = 0$. Povprečje: $\frac{a_0}{2} = \frac{1}{\pi}\int_0^\pi \frac{9\varphi^2}{\pi^2}\,d\varphi = 3$.« -/
theorem primer3_povprecje : (∀ φ, hd (-φ) = hd φ) ∧ (∀ n : ℕ, 1 / π * ∫ φ in (-π)..π, hd φ * sin (n * φ) = 0) ∧ (1 / (2 * π) * ∫ φ in (-π)..π, hd φ) = 1 / π * ∫ φ in (0 : ℝ)..π, 9 * φ ^ 2 / π ^ 2 ∧ 1 / π * ∫ φ in (0 : ℝ)..π, 9 * φ ^ 2 / π ^ 2 = 3 := by
  have p0 := pi_ne_zero; have i : ∀ a b : ℝ, ∫ φ in a..b, 9 * φ ^ 2 / π ^ 2 = 3 * (b ^ 3 - a ^ 3) / π ^ 2 := fun a b => by rw [intervalIntegral.integral_div, intervalIntegral.integral_const_mul, integral_pow]; norm_num; ring
  refine ⟨fun φ => by simp only [hd]; ring, fun n => ?_, ?_, ?_⟩
  · (have h2 := intervalIntegral.integral_comp_neg (a := -π) (b := π) fun φ => hd φ * sin (n * φ)); have e : ∀ φ, hd (-φ) * sin (n * -φ) = -(hd φ * sin (n * φ)) := fun φ => by rw [mul_neg, sin_neg, hd, hd]; ring
    simp only [e, neg_neg, intervalIntegral.integral_neg] at h2; rw [show ∫ φ in (-π)..π, hd φ * sin (n * φ) = 0 by linarith, mul_zero]
  · simp only [hd, div_pow, ← mul_div_assoc]; rw [i, i]; field_simp; ring
  · rw [i]; field_simp; ring
/-- pomozno -/ theorem x2v {n : ℕ} (hn : 1 ≤ n) : ∫ φ in (0 : ℝ)..π, φ ^ 2 * cos (n * φ) = 2 * π * (-1) ^ n / n ^ 2 := by (have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); rw [(x2 n hn).1, (x2 n hn).2, sin_nat_mul_pi, cos_nat_mul_pi]; field_simp; ring
/-- Primer 3, korak 2: dvakrat po delih je ∫₀^π φ² cos nφ dφ = 2π(−1)ⁿ/n² (prvi robni člen ima sin nπ = 0, drugi cos nπ = (−1)ⁿ).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-po-delih
besedilo: »Dvakrat po delih: $\int_0^\pi \varphi^2\cos n\varphi\,d\varphi = \frac{2\pi(-1)^n}{n^2}$. Pri prvem koraku robni člen odpade zaradi $\sin n\pi = 0$, pri drugem ostane $\cos n\pi = (-1)^n$.« -/
theorem primer3_po_delih {n : ℕ} (hn : 1 ≤ n) : (∫ φ in (0 : ℝ)..π, φ ^ 2 * cos (n * φ) = 2 * π * (-1) ^ n / n ^ 2) ∧ (∫ φ in (0 : ℝ)..π, φ ^ 2 * cos (n * φ) = π ^ 2 * sin (n * π) / n - 0 - 2 / n * ∫ φ in (0 : ℝ)..π, φ * sin (n * φ)) ∧
    (∫ φ in (0 : ℝ)..π, φ * sin (n * φ) = -(π * cos (n * π) / n)) ∧ sin (n * π) = 0 ∧ cos (n * π) = (-1) ^ n :=
  ⟨x2v hn, (x2 n hn).1, (x2 n hn).2, sin_nat_mul_pi n, cos_nat_mul_pi n⟩
example := primer3_po_delih (le_refl 1)
/-- pomozno -/ theorem h3a {n : ℕ} (hn : 1 ≤ n) : 2 / π * ∫ φ in (0 : ℝ)..π, hd φ * cos (n * φ) = 36 * (-1) ^ n / (π ^ 2 * n ^ 2) := by
  (have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); have p0 := pi_ne_zero
  (have e : ∀ φ : ℝ, hd φ * cos (n * φ) = 9 / π ^ 2 * (φ ^ 2 * cos (n * φ)) := fun φ => by rw [hd, div_pow]; ring); simp only [e]; rw [intervalIntegral.integral_const_mul, x2v hn]; field_simp; ring
/-- Primer 3, korak 3: aₙ = (2/π)∫₀^π h cos nφ dφ = (18/π³)·2π(−1)ⁿ/n² = 36(−1)ⁿ/(π²n²).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-a
besedilo: »Pomnožimo s faktorjem $\frac{2}{\pi} \cdot \frac{9}{\pi^2} = \frac{18}{\pi^3}$ in dobimo $a_n = \frac{36(-1)^n}{\pi^2n^2}$.« -/
theorem primer3_a {n : ℕ} (hn : 1 ≤ n) : 2 / π * (9 / π ^ 2) = 18 / π ^ 3 ∧ (2 / π * ∫ φ in (0 : ℝ)..π, hd φ * cos (n * φ)) = 18 / π ^ 3 * (2 * π * (-1) ^ n / n ^ 2) ∧ 2 / π * ∫ φ in (0 : ℝ)..π, hd φ * cos (n * φ) = 36 * (-1) ^ n / (π ^ 2 * n ^ 2) := by
  (have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); have p0 := pi_ne_zero
  refine ⟨by field_simp; norm_num, by rw [h3a hn]; field_simp; norm_num, h3a hn⟩
example := primer3_a (le_refl 1)
/-- n-ti člen vrste dviga (n ≥ 1). -/
noncomputable def hu (n : ℕ) (φ : ℝ) : ℝ := 36 / π ^ 2 * ((-1) ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ 2 * cos ((n + 1 : ℕ) * φ))
/-- pomozno -/ theorem huS {φ : ℝ} (h0 : -π ≤ φ) (h1 : φ ≤ π) : HasSum (fun n => hu n φ) (hd φ - 3) := by
  (have p0 := pi_pos; have B := hasSum_one_div_nat_pow_mul_cos one_ne_zero (x := (φ + π) / (2 * π)) ⟨by apply div_nonneg <;> linarith, by rw [div_le_one (by positivity)]; linarith⟩); have B2 := (hasSum_nat_add_iff' 1).mpr (B.mul_left (36 / π ^ 2))
  have e : (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli (2 * 1))).eval ((φ + π) / (2 * π)) = φ ^ 2 / (4 * π ^ 2) - 1 / 12 := by
    rw [mul_one, Polynomial.bernoulli_def]; simp [Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial, Polynomial.map_monomial]; field_simp; ring
  rw [e] at B2; convert B2 using 1
  · (funext n; rw [hu, show 2 * π * ((n + 1 : ℕ) : ℝ) * ((φ + π) / (2 * π)) = (n + 1 : ℕ) * φ + (n + 1 : ℕ) * π by field_simp, cos_add_nat_mul_pi]); ring
  · rw [hd]; simp [Nat.factorial]; field_simp; ring
/-- pomozno -/ theorem p36 : |36 / π ^ 2 - 3.65| < 0.005 ∧ |3600 / π ^ 2 - 364.8| < 0.05 ∧ |32 / π ^ 2 - 3.24| < 0.005 ∧ |32 / (9 * π ^ 2) - 0.360| < 0.0005 := by
  (have p1 := pi_gt_d6; have p2 := pi_lt_d6; have q1 : 9.86959 < π ^ 2 := by nlinarith); have q2 : π ^ 2 < 9.86961 := by nlinarith
  (have q0 : 0 < π ^ 2 := by positivity); refine ⟨?_, ?_, ?_, ?_⟩
  all_goals
    (rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]); constructor <;> nlinarith
/-- Primer 3, korak 4 (a): za −π ≤ φ ≤ π je h = 3 + (36/π²)∑_{n≥1} (−1)ⁿ/n²·cos nφ; prva amplituda je 36/π² ≈ 3,65 mm.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-vrsta
besedilo: »(a) Dvig je $h = 3 + \frac{36}{\pi^2}\sum \frac{(-1)^n}{n^2}\cos n\varphi$, kjer seštevamo od $n = 1$; prvi harmonik ima amplitudo $\frac{36}{\pi^2} = 3{,}65\,\mathrm{mm}$.« -/
theorem primer3_vrsta : (∀ φ : ℝ, -π ≤ φ → φ ≤ π → ∃ S, V1 (fun n => (-1) ^ n / (n : ℝ) ^ 2 * cos (n * φ)) S ∧ hd φ = 3 + 36 / π ^ 2 * S) ∧
    |(36 : ℝ) * (-1) ^ 1 / (π ^ 2 * 1 ^ 2)| = 36 / π ^ 2 ∧ |36 / π ^ 2 - 3.65| < 0.005 := by
  have p0 := pi_pos; refine ⟨fun φ h0 h1 => ⟨π ^ 2 / 36 * (hd φ - 3), ?_, by field_simp; ring⟩, ?_, p36.1⟩
  · refine v1 (((huS h0 h1).mul_left (π ^ 2 / 36)).congr_fun ?_); intro n; rw [hu]; field_simp
  · rw [abs_div, abs_of_pos (by positivity : 0 < π ^ 2 * 1 ^ 2)]; norm_num
example := primer3_vrsta.1 0 (by linarith [pi_pos]) (by linarith [pi_pos])
/-- pomozno -/ theorem huM (n : ℕ) (φ : ℝ) : |hu n φ| ≤ 36 / π ^ 2 * (1 / ((n + 1 : ℕ) : ℝ) ^ 2) := by
  rw [hu, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ 36 / π ^ 2), abs_mul, abs_div, abs_pow (-1 : ℝ), abs_neg, abs_one, one_pow, abs_of_nonneg (by positivity : (0 : ℝ) ≤ ((n + 1 : ℕ) : ℝ) ^ 2)]
  exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_right (by positivity) (abs_cos_le_one _)) (by positivity)
/-- pomozno -/ theorem huSM : Summable fun n : ℕ => 36 / π ^ 2 * (1 / ((n + 1 : ℕ) : ℝ) ^ 2) := ((summable_nat_add_iff 1).mpr s2).mul_left _
/-- Primer 3, korak 5 (b): n-ti člen (tu z indeksom n + 1) je po velikosti največ M = 36/(π²n²), ∑ M konvergira, zato je konvergenca enakomerna na ℝ; vsota je zvezna, 2π-periodična in na [−π, π] enaka h, torej povsod periodično nadaljevanje h.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-enakomerna
besedilo: »(b) Ker je $|\cos n\varphi| \le 1$, je $n$-ti člen po velikosti največ $M_n = \frac{36}{\pi^2n^2}$ in $\sum M_n$ konvergira. Po Weierstrassovem kriteriju je konvergenca enakomerna na $\mathbb{R}$. Ker je $h$ zvezna in odsekoma gladka, je vsota povsod $h$.« -/
theorem primer3_enakomerna : (∀ x : ℝ, |cos x| ≤ 1) ∧ (∀ (n : ℕ) (φ : ℝ), |hu n φ| ≤ 36 / (π ^ 2 * ((n + 1 : ℕ) : ℝ) ^ 2)) ∧
    (K0 fun n => 36 / (π ^ 2 * ((n + 1 : ℕ) : ℝ) ^ 2)) ∧ ∃ s : ℝ → ℝ, EK (fun N φ => 3 + DV hu N φ) s univ ∧ Continuous s ∧ Function.Periodic s (2 * π) ∧ ∀ φ ∈ Icc (-π) π, s φ = hd φ := by
  (have e : ∀ n : ℕ, 36 / (π ^ 2 * ((n + 1 : ℕ) : ℝ) ^ 2) = 36 / π ^ 2 * (1 / ((n + 1 : ℕ) : ℝ) ^ 2) := fun n => by rw [div_mul_div_comm, mul_one]); have W := weier (D := univ) (fun n x _ => huM n x) huSM
  have E : EK (fun N φ => 3 + DV hu N φ) (fun φ => 3 + ∑' n, hu n φ) univ := fun e he => (W.2.1 e he).imp fun N h n hn x hx => by rw [add_sub_add_left_eq_sub]; exact h n hn x hx
  refine ⟨abs_cos_le_one, fun n φ => by rw [e]; exact huM n φ, by simp only [e]; exact ⟨_, v0 huSM.hasSum⟩, _, E, ?_, fun φ => ?_, fun φ hφ => ?_⟩
  · rw [← continuousOn_univ]; exact zvl (fun N => by unfold DV hu; fun_prop) E
  · beta_reduce; congr 1; exact tsum_congr fun n => by rw [hu, hu, mul_add, cos_add_nat_mul_two_pi]
  · rw [(huS hφ.1 hφ.2).tsum_eq]; ring
example := primer3_enakomerna.2.2.2.choose_spec.2.2.2 0 ⟨by linarith [pi_pos], pi_pos.le⟩
/-- pomozno -/ theorem hOst {N : ℕ} (hN : 1 ≤ N) (φ : ℝ) : |(∑' n, hu n φ) - DV hu N φ| < 36 / (π ^ 2 * N) := by
  (refine ((weier (D := univ) (fun n x _ => huM n x) huSM).2.2 φ (mem_univ _) N).trans_lt ?_); have e : ∀ n, N + n + 1 = N + 1 + n := fun n => by omega
  simp only [tsum_mul_left, e]; exact (mul_lt_mul_of_pos_left (rep hN).2 (by positivity)).trans_eq (by rw [div_mul_div_comm, mul_one])
/-- Primer 3, korak 6 (c): ostanek vrste obratnih kvadratov je < 1/N = ∫_N^∞ dx/x²; napaka po N harmonikih je < 36/(π²N), pogoj 36/(π²N) ≤ 0,01 velja natanko za N ≥ 3600/π² ≈ 364,8, najmanjši tak N je 365.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-stevilo
besedilo: »(c) Vsoto $\sum_{n > N}\frac{1}{n^2}$ omeji integral $\int_N^\infty\frac{dx}{x^2} = \frac1N$. Ostanek po $N$ členih je zato največ $\frac{36}{\pi^2}\sum_{n > N}\frac{1}{n^2} < \frac{36}{\pi^2N}$. Pogoj $\frac{36}{\pi^2N} \le 0{,}01$ da $N \ge \frac{3600}{\pi^2} = 364{,}8$, torej $N = 365$.« -/
theorem primer3_stevilo : (∀ N : ℕ, 1 ≤ N → ∑' n : ℕ, 1 / ((N + 1 + n : ℕ) : ℝ) ^ 2 < 1 / (N : ℝ) ∧ ∫ x in Ioi (N : ℝ), 1 / x ^ 2 = 1 / (N : ℝ)) ∧
    (∀ N : ℕ, 1 ≤ N → ∀ φ, |(∑' n, hu n φ) - DV hu N φ| < 36 / (π ^ 2 * N)) ∧ (∀ N : ℕ, 1 ≤ N → (36 / (π ^ 2 * N) ≤ 0.01 ↔ 3600 / π ^ 2 ≤ N)) ∧
    |3600 / π ^ 2 - 364.8| < 0.05 ∧ IsLeast {N : ℕ | 1 ≤ N ∧ 36 / (π ^ 2 * N) ≤ 0.01} 365 := by
  (have p0 : 0 < π ^ 2 := by positivity); have eq : ∀ N : ℕ, 1 ≤ N → (36 / (π ^ 2 * N) ≤ 0.01 ↔ 3600 / π ^ 2 ≤ N) := fun N hN => by
    (have : (0 : ℝ) < N := by exact_mod_cast hN); rw [div_le_iff₀ (by positivity), div_le_iff₀ p0]; constructor <;> intro h <;> nlinarith
  have b := abs_lt.mp p36.2.1; refine ⟨fun N hN => ⟨(rep hN).2, ?_⟩, fun N hN φ => hOst hN φ, eq, p36.2.1, ⟨by norm_num, (eq 365 (by norm_num)).mpr (by push_cast; linarith [b.2])⟩, fun N hN => ?_⟩
  · (have hN' : (0 : ℝ) < N := by exact_mod_cast hN); have := integral_Ioi_rpow_of_lt (a := -2) (by norm_num) hN'
    (rw [show (-2 : ℝ) + 1 = -1 by norm_num, rpow_neg_one, neg_div_neg_eq, div_one] at this); rw [one_div, ← this]
    exact setIntegral_congr_fun measurableSet_Ioi fun x hx => by rw [rpow_neg (hN'.trans hx).le, one_div]; norm_cast
  · (have := (eq N hN.1).mp hN.2; have : (364 : ℝ) < N := by linarith [b.1]); exact_mod_cast this
example := primer3_stevilo.1 1 le_rfl
example := primer3_stevilo.2.1 1 le_rfl 0
example := primer3_stevilo.2.2.1 365 (by norm_num)
/-- Primer 3, korak 7 (d): pri φ = π je cos nπ = (−1)ⁿ, predznaka se pokrajšata: 9 = h(π) = 3 + (36/π²)∑ 1/n².
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-v-pi
besedilo: »(d) V točki $\varphi = \pi$ je $\cos n\pi = (-1)^n$, predznaka se pokrajšata: $9 = 3 + \frac{36}{\pi^2}\sum\frac{1}{n^2}$.« -/
theorem primer3_v_pi : (∀ n : ℕ, cos (n * π) = (-1) ^ n) ∧ (∀ n : ℕ, (-1 : ℝ) ^ n * (-1) ^ n = 1) ∧ hd π = 9 ∧ ∃ S, V1 (fun n => 1 / (n : ℝ) ^ 2) S ∧ 9 = 3 + 36 / π ^ 2 * S := by
  (have p0 := pi_pos; have q : ∀ n : ℕ, (-1 : ℝ) ^ n * (-1) ^ n = 1 := fun n => by rw [← mul_pow]; norm_num); have h9 : hd π = 9 := by rw [hd, div_self p0.ne']; norm_num
  (obtain ⟨S, h1, h2⟩ := primer3_vrsta.1 π (by linarith) le_rfl); refine ⟨cos_nat_mul_pi, q, h9, S, h1.congr fun N => Finset.sum_congr rfl fun n _ => ?_, by rw [← h9]; exact h2⟩
  beta_reduce; rw [cos_nat_mul_pi, div_mul_eq_mul_div, q]
/-- Primer 3, korak 8: iz 9 = 3 + (36/π²)S sledi S = 6π²/36 = π²/6, torej ∑ 1/n² = π²/6.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-basel
besedilo: »Od tod $\sum_{n=1}^\infty\frac{1}{n^2} = \frac{6\pi^2}{36} = \frac{\pi^2}{6}$.« -/
theorem primer3_basel : (∀ S : ℝ, 9 = 3 + 36 / π ^ 2 * S ↔ S = 6 * π ^ 2 / 36) ∧ 6 * π ^ 2 / 36 = π ^ 2 / 6 ∧ V1 (fun n => 1 / (n : ℝ) ^ 2) (π ^ 2 / 6) := by
  have p0 := pi_ne_zero; have a : ∀ S : ℝ, 9 = 3 + 36 / π ^ 2 * S ↔ S = 6 * π ^ 2 / 36 := fun S => by
    constructor
    · intro h; field_simp at h; linarith
    · rintro rfl; field_simp; norm_num
  obtain ⟨S, h1, h2⟩ := primer3_v_pi.2.2.2; rw [(a S).mp h2] at h1; exact ⟨a, by ring, by rwa [show 6 * π ^ 2 / 36 = π ^ 2 / 6 by ring] at h1⟩
/-- Primer 3, odgovor: 365 harmonikov da pri vsakem zasuku na periodi napako pod 0,01 mm; vsota obratnih kvadratov je π²/6.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-3-odgovor
besedilo: »$365$ harmonikov zagotovi natančnost $0{,}01\,\mathrm{mm}$ pri vsakem zasuku, vsota obratnih kvadratov je $\frac{\pi^2}{6}$.« -/
theorem primer3_odgovor : (∀ φ ∈ Icc (-π) π, |hd φ - (3 + DV hu 365 φ)| < 0.01) ∧ ∑' n : ℕ, 1 / (n : ℝ) ^ 2 = π ^ 2 / 6 := by
  (refine ⟨fun φ h => ?_, hasSum_zeta_two.tsum_eq⟩); have a := hOst (N := 365) (by norm_num) φ
  (rw [(huS h.1 h.2).tsum_eq] at a; rw [show hd φ - (3 + DV hu 365 φ) = hd φ - 3 - DV hu 365 φ by ring]); exact a.trans_le primer3_stevilo.2.2.2.2.1.2
example := primer3_odgovor.1 0 ⟨by linarith [pi_pos], pi_pos.le⟩

/-! ## Primer 4: ubrana struna -/
/-- Trikotna oblika strune: višina H na sredini, 0 v krajiščih 0 in l. -/
noncomputable def yS (H l x : ℝ) : ℝ := if x ≤ l / 2 then 2 * H * x / l else 2 * H * (l - x) / l
/-- pomozno -/ theorem str {l : ℝ} (hl : 0 < l) (H : ℝ) {n : ℕ} (hn : 1 ≤ n) : ∫ x in (0 : ℝ)..l, yS H l x * sin (n * π / l * x) = (1 - (-1) ^ n) * ∫ x in (0 : ℝ)..(l / 2), 2 * H * x / l * sin (n * π / l * x) := by
  have e1 : EqOn (fun x => 2 * H * x / l * sin (n * π / l * x)) (fun x => yS H l x * sin (n * π / l * x)) (Ioo 0 (l / 2)) := fun x hx => by simp only [yS, hx.2.le, ↓reduceIte]
  have e2 : EqOn (fun x => 2 * H * (l - x) / l * sin (n * π / l * x)) (fun x => yS H l x * sin (n * π / l * x)) (Ioo (l / 2) l) := fun x hx => by simp only [yS, not_le.mpr hx.1, ↓reduceIte]
  have i1 : IntervalIntegrable (fun x => yS H l x * sin (n * π / l * x)) volume 0 (l / 2) := by
    (rw [intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)]); exact ((intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)).mp ((by fun_prop : Continuous _).intervalIntegrable _ _)).congr_fun e1 measurableSet_Ioo
  have i2 : IntervalIntegrable (fun x => yS H l x * sin (n * π / l * x)) volume (l / 2) l := by
    (rw [intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)]); exact ((intervalIntegrable_iff_integrableOn_Ioo_of_le (by linarith)).mp ((by fun_prop : Continuous _).intervalIntegrable _ _)).congr_fun e2 measurableSet_Ioo
  (have r := intervalIntegral.integral_comp_sub_left (a := 0) (b := l / 2) (fun x => 2 * H * (l - x) / l * sin (n * π / l * x)) l); rw [show l - l / 2 = l / 2 by ring, sub_zero] at r
  rw [← intervalIntegral.integral_add_adjacent_intervals i1 i2, ← intervalIntegral.integral_congr_Ioo_of_le (by linarith) e1, ← intervalIntegral.integral_congr_Ioo_of_le (by linarith) e2, ← r, one_sub_mul, sub_eq_add_neg, ← intervalIntegral.integral_const_mul,
    ← intervalIntegral.integral_neg]
  (congr 1; refine intervalIntegral.integral_congr fun x _ => ?_); rw [show (n : ℝ) * π / l * (l - x) = n * π - n * π / l * x by field_simp, sin_nat_mul_pi_sub]; ring
/-- pomozno -/ theorem strB {l : ℝ} (hl : 0 < l) (H : ℝ) {n : ℕ} (hn : 1 ≤ n) : 2 / l * ∫ x in (0 : ℝ)..l, yS H l x * sin (n * π / l * x) = 8 * H / (π ^ 2 * n ^ 2) * sin (n * π / 2) := by
  (have hn' : (0 : ℝ) < n := by exact_mod_cast hn); have p0 := pi_pos
  (have e : ∀ x : ℝ, 2 * H * x / l * sin (n * π / l * x) = 2 * H / l * (x * sin (n * π / l * x)) := fun x => by ring); rw [str hl H hn]
  (simp only [e]; rw [intervalIntegral.integral_const_mul, itsin (by positivity), show (n : ℝ) * π / l * (l / 2) = n * π / 2 by field_simp]); rcases Nat.even_or_odd' n with ⟨k, h | h⟩
  · rw [show (n : ℝ) * π / 2 = k * π by rw [h]; push_cast; ring, sin_nat_mul_pi, h, pow_mul]; norm_num
  · (have : cos (n * π / 2) = 0 := cos_eq_zero_iff.mpr ⟨k, by rw [h]; push_cast; ring⟩); rw [this, (show Odd n from ⟨k, h⟩).neg_one_pow]; field_simp; ring
/-- Formula Primera 4: bₙ = (2/l)∫₀^l y sin(nπx/l) dx je za trikotnik višine H enak 8H/(π²n²)·sin(nπ/2), n ≥ 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#formula-primer-4
besedilo: »$b_n = \frac{2}{l}\int_0^l y(x)\sin\frac{n\pi x}{l}\,dx$; za trikotnik $b_n = \frac{8H}{\pi^2n^2}\sin\frac{n\pi}{2}$« -/
theorem formula_primer4 {l : ℝ} (hl : 0 < l) (H : ℝ) {n : ℕ} (hn : 1 ≤ n) : 2 / l * ∫ x in (0 : ℝ)..l, yS H l x * sin (n * π / l * x) = 8 * H / (π ^ 2 * n ^ 2) * sin (n * π / 2) := strB hl H hn
example := formula_primer4 one_pos 4 (le_refl 1)
/-- Primer 4, korak 3: pri lihih n je integral od 0 do l dvakratnik integrala 2Hx/l·sin(nπx/l) od 0 do l/2; izid je 8H/(π²n²)·sin(nπ/2).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-4-podvojimo
besedilo: »Pri lihih $n$ integriramo $y = \frac{2Hx}{l}$ od $0$ do $\frac{l}{2}$ in rezultat podvojimo. Po delih dobimo $b_n = \frac{8H}{\pi^2n^2}\sin\frac{n\pi}{2}$.« -/
theorem primer4_podvojimo {l : ℝ} (hl : 0 < l) (H : ℝ) {n : ℕ} (hn : Odd n) : 2 / l * (2 * ∫ x in (0 : ℝ)..(l / 2), 2 * H * x / l * sin (n * π / l * x)) = 2 / l * ∫ x in (0 : ℝ)..l, yS H l x * sin (n * π / l * x) ∧
    2 / l * (2 * ∫ x in (0 : ℝ)..(l / 2), 2 * H * x / l * sin (n * π / l * x)) = 8 * H / (π ^ 2 * n ^ 2) * sin (n * π / 2) := by
  (have a : 2 / l * (2 * ∫ x in (0 : ℝ)..(l / 2), 2 * H * x / l * sin (n * π / l * x)) = 2 / l * ∫ x in (0 : ℝ)..l, yS H l x * sin (n * π / l * x) := by rw [str hl H hn.pos, hn.neg_one_pow]; norm_num); exact ⟨a, a.trans (strB hl H hn.pos)⟩
example := primer4_podvojimo one_pos 4 odd_one
/-- Primer 4, odgovor (H = 4): b₁ = 32/π² ≈ 3,24, b₃ = −32/(9π²) ≈ −0,360, devetkrat manjši; na sredini je sin(3π/2) = −1, prispevek b₃·sin(3π/2) je pozitiven.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#primer-4-odgovor
besedilo: »$b_1 = \frac{32}{\pi^2} = 3{,}24\,\mathrm{mm}$ in $b_3 = -\frac{32}{9\pi^2} = -0{,}360\,\mathrm{mm}$. Tretji harmonik je devetkrat manjši od osnovnega. Na sredini strune je $\sin\frac{3\pi}{2} = -1$, zato negativni koeficient tam da odmik navzgor: tretji harmonik se prišteje k osnovnemu« -/
theorem primer4_odgovor {l : ℝ} (hl : 0 < l) {b : ℕ → ℝ} (hb : ∀ n, b n = 2 / l * ∫ x in (0 : ℝ)..l, yS 4 l x * sin (n * π / l * x)) :
    b 1 = 32 / π ^ 2 ∧ |b 1 - 3.24| < 0.005 ∧ b 3 = -(32 / (9 * π ^ 2)) ∧ |b 3 - -0.360| < 0.0005 ∧ |b 1| = 9 * |b 3| ∧ sin (3 * π / 2) = -1 ∧
    0 < b 1 * sin (1 * π / l * (l / 2)) ∧ 0 < b 3 * sin (3 * π / l * (l / 2)) := by
  (have p0 := pi_pos; have s3 : sin (3 * π / 2) = -1 := by rw [show 3 * π / 2 = π / 2 + π by ring, sin_add_pi, sin_pi_div_two]); have b1 : b 1 = 32 / π ^ 2 := by rw [hb, strB hl 4 le_rfl]; norm_num
  (have b3 : b 3 = -(32 / (9 * π ^ 2)) := by rw [hb, strB hl 4 (by norm_num)]; push_cast; rw [s3]; field_simp; norm_num); have h := p36.2.2
  refine ⟨b1, b1 ▸ h.1, b3, by rw [b3, neg_sub_neg, abs_sub_comm]; exact h.2, ?_, s3, ?_, ?_⟩
  · rw [b1, b3, abs_neg, abs_of_pos (by positivity), abs_of_pos (by positivity)]; field_simp
  · rw [b1, show 1 * π / l * (l / 2) = π / 2 by field_simp, sin_pi_div_two]; positivity
  · rw [b3, show 3 * π / l * (l / 2) = 3 * π / 2 by field_simp, s3, neg_mul_neg, mul_one]; positivity
example := primer4_odgovor (l := 1) one_pos fun _ => rfl

/-! ## Pogoste napake in povzetek -/
/-- Pogoste napake: polmer 3 in središče 2 dasta odprti interval (−1, 5); v krajiščih je limita kvocientov zaporednih členov 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#napaka-krajisca
besedilo: »Iz $R = 3$ in središča $2$ sledi samo odprti interval $(-1, 5)$. Kvocientni kriterij da v krajiščih $1$ in ne odloči ničesar« -/
theorem napaka_krajisca : (∀ x : ℝ, |x - 2| < 3 ↔ x ∈ Ioo (-1 : ℝ) 5) ∧ ∀ x : ℝ, x = -1 ∨ x = 5 → Tendsto (fun n : ℕ => |(x - 2) ^ (n + 1) / ((n + 1 : ℕ) * 3 ^ (n + 1))| / |(x - 2) ^ n / (n * 3 ^ n)|) atTop (𝓝 1) := by
  (refine ⟨zgled_obmocje.2.2.1, fun x hx => limn.congr fun n => ?_⟩); have h3 : |x - 2| = 3 := by rcases hx with rfl | rfl <;> norm_num
  have : ∀ m : ℕ, |(x - 2) ^ m / (m * 3 ^ m)| = 1 / m := fun m => by
    (rw [abs_div, abs_pow, h3, abs_of_nonneg (by positivity)]); have : (3 : ℝ) ^ m ≠ 0 := by positivity
    rw [mul_comm, div_mul_eq_div_div, div_self this]
  (have q : ∀ A B : ℝ, 1 / A / (1 / B) = B / A := fun A B => by simp [div_eq_mul_inv, mul_comm]); rw [this, this, q]; push_cast; rfl
example := napaka_krajisca.2 5 (Or.inr rfl)
/-- Pogoste napake: a₀ je dvakratnik povprečja, konstantni člen a₀/2 leži med najmanjšo in največjo vrednostjo funkcije.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#napaka-polovica
besedilo: »Formula z $\frac2T$ da pri $n = 0$ dvakratnik povprečja. V vrsti zato stoji $\frac{a_0}{2}$. Preveri: konstantni člen mora ležati med najmanjšo in največjo vrednostjo funkcije.« -/
theorem napaka_polovica {T : ℝ} (hT : 0 < T) {f : ℝ → ℝ} (hf : IntervalIntegrable f volume 0 T) : aK f T 0 = 2 * (1 / T * ∫ t in (0 : ℝ)..T, f t) ∧ ∀ m M : ℝ, (∀ t, m ≤ f t ∧ f t ≤ M) → m ≤ aK f T 0 / 2 ∧ aK f T 0 / 2 ≤ M := by
  (have a : aK f T 0 = 2 * (1 / T * ∫ t in (0 : ℝ)..T, f t) := by simp [aK]; ring); refine ⟨a, fun m M h => ?_⟩
  (have h1 := intervalIntegral.integral_mono_on hT.le (by simp) hf fun t _ => (h t).1); have h2 := intervalIntegral.integral_mono_on hT.le hf (by simp) fun t _ => (h t).2
  rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at h1 h2; rw [a, mul_div_cancel_left₀ _ two_ne_zero, one_div, ← div_eq_inv_mul, le_div_iff₀ hT, div_le_iff₀ hT]; constructor <;> linarith
example := (napaka_polovica one_pos (continuous_cos.intervalIntegrable 0 1)).2 (-1) 1 fun t => ⟨neg_one_le_cos t, cos_le_one t⟩
/-- Povzetek: Weierstrassov kriterij.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#povzetek-weierstrass
besedilo: »iz $|u_n(x)| \le M_n$ in $\sum M_n < \infty$ sledi absolutna in enakomerna konvergenca.« -/
theorem povzetek_weierstrass {u : ℕ → ℝ → ℝ} {M : ℕ → ℝ} {D : Set ℝ} (h : ∀ x ∈ D, ∀ n, |u n x| ≤ M n) (hM : K0 M) (h0 : ∀ n, 0 ≤ M n) : (∀ x ∈ D, K0 fun n => |u n x|) ∧ ∃ s : ℝ → ℝ, EK (DV u) s D := weierstrass h ((k0_sum h0).mp hM)
example := povzetek_weierstrass (u := fun n x => x ^ n) (D := Icc 0 (1 / 2)) (fun x hx n => gx n x hx) ⟨2, v0 hasSum_geometric_two⟩ fun n => by positivity
/-- Povzetek: konvergenčni polmer iz limite kvocientov.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#povzetek-polmer
besedilo: »$$R = \lim\left|\frac{c_n}{c_{n+1}}\right|$$« -/
theorem povzetek_polmer {c : ℕ → ℝ} {R : ℝ≥0∞} (x₀ : ℝ) (hc : ∃ N, ∀ n ≥ N, c n ≠ 0) (h : Tendsto (fun n => ENNReal.ofReal |c n / c (n + 1)|) atTop (𝓝 R)) : Polmer c x₀ R := (polmer_kvocient x₀ hc h).1
example := povzetek_polmer (c := fun _ => 1) (R := 1) 0 ⟨0, fun _ _ => one_ne_zero⟩ (by simp)

/-! ## Naloga 1: tok skozi navitje -/
/-- pomozno -/ theorem lihiV {f : ℕ → ℝ} {a S : ℝ} (h : V0 f S) : V0 (fun k => a * f k) (a * S) := (h.const_mul a).congr fun N => by rw [Finset.mul_sum]
/-- Naloga 1, korak 1: u = 12 + ∑_{n lih} 48/(nπ)·sin nω₀t v vsakem trenutku, ko ni preklopa (n = 2k + 1, ω₀ = 1000π).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-napetost
besedilo: »Iz razlage: $u = 12 + \sum_{n\ \text{lih}} \frac{48}{n\pi}\sin n\omega_0 t$, $\omega_0 = 1000\pi\,\mathrm{s^{-1}}$.« -/
theorem naloga1_napetost (t : ℝ) (h0 : Int.fract (t / 0.002) ≠ 0) (h1 : Int.fract (t / 0.002) ≠ 1 / 2) : ∃ S, V0 (fun k => 48 / ((2 * k + 1 : ℕ) * π) * sin ((2 * k + 1 : ℕ) * (1000 * π) * t)) S ∧ stik 24 0.002 t = 12 + S := by
  (obtain ⟨S, a, b, -⟩ := stV t; refine ⟨_, (lihiV (a := 48 / π) a).congr fun N => Finset.sum_congr rfl fun k _ => ?_, (b h0 h1).symm⟩); beta_reduce; rw [mul_comm ((2 * k + 1 : ℕ) : ℝ) π, ← div_div]; ring
example := naloga1_napetost 0.0005 (by rw [fr14]; norm_num) (by rw [fr14]; norm_num)
/-- pomozno -/ theorem dsc (α β w t : ℝ) : HasDerivAt (fun t => α * sin (w * t) + β * cos (w * t)) (w * α * cos (w * t) - w * β * sin (w * t)) t := by
  have i := (hasDerivAt_id t).const_mul w; simp only [id, mul_one] at i; exact ((i.sin.const_mul α).add (i.cos.const_mul β)).congr_deriv (by ring)
/-- Naloga 1, korak 2: enačba je linearna (odziv na vsoto je vsota odzivov); konstantni odziv na 12 V je natanko 12/2 = 6 A.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-konstanta
besedilo: »Enačba je linearna, zato odziv na vsak člen poiščemo posebej. Na konstantnih $12\,\mathrm{V}$ je odziv $\frac{12}{2} = 6\,\mathrm{A}$.« -/
theorem naloga1_konstanta : (∀ (L R : ℝ) (i j i' j' u v : ℝ → ℝ), (∀ t, HasDerivAt i (i' t) t ∧ L * i' t + R * i t = u t) →
      (∀ t, HasDerivAt j (j' t) t ∧ L * j' t + R * j t = v t) → ∀ t, HasDerivAt (fun t => i t + j t) (i' t + j' t) t ∧ L * (i' t + j' t) + R * (i t + j t) = u t + v t) ∧
    (∀ c : ℝ, (∀ t : ℝ, 0.004 * deriv (fun _ : ℝ => c) t + 2 * c = 12) ↔ c = 12 / 2) ∧ (12 : ℝ) / 2 = 6 := by
  (refine ⟨fun L R i j i' j' u v h k t => ⟨(h t).1.add (k t).1, by linear_combination (h t).2 + (k t).2⟩, fun c => ?_, by norm_num⟩); simp only [deriv_const, mul_zero, zero_add, forall_const]; constructor <;> intro h <;> linarith
example := naloga1_konstanta.1 1 1 (fun _ => 1) (fun _ => 2) (fun _ => 0) (fun _ => 0) (fun _ => 1) (fun _ => 2) (fun t => ⟨hasDerivAt_const t 1, by norm_num⟩) (fun t => ⟨hasDerivAt_const t 2, by norm_num⟩) 0
/-- Naloga 1, korak 3: nastavek α sin wt + β cos wt (w = nω₀ ≠ 0) reši L i' + R₀ i = sin wt natanko tedaj, ko je R₀α − wLβ = 1 in R₀β + wLα = 0.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-nastavek
besedilo: »Za desno stran $\sin n\omega_0 t$ vzamemo nastavek $\alpha\sin n\omega_0 t + \beta\cos n\omega_0 t$. Primerjava koeficientov da $R_0\alpha - n\omega_0L\beta = 1$ in $R_0\beta + n\omega_0L\alpha = 0$.« -/
theorem naloga1_nastavek {L R w : ℝ} (hw : w ≠ 0) (α β : ℝ) : (∀ t, L * deriv (fun t => α * sin (w * t) + β * cos (w * t)) t + R * (α * sin (w * t) + β * cos (w * t)) = sin (w * t)) ↔ R * α - w * L * β = 1 ∧ R * β + w * L * α = 0 := by
  simp only [(dsc α β w _).deriv]; constructor
  · intro h; have a := h 0; have b := h (π / 2 / w); simp only [mul_zero, sin_zero, cos_zero, mul_div_cancel₀ _ hw, sin_pi_div_two, cos_pi_div_two] at a b; constructor <;> linarith
  · rintro ⟨h1, h2⟩ t; linear_combination sin (w * t) * h1 + cos (w * t) * h2
example := naloga1_nastavek (L := 0.004) (R := 2) (w := 1) one_ne_zero 1 1
/-- Naloga 1, korak 4: sistem ima natanko rešitev α = R₀/Z², β = −wL/Z², Z = √(R₀² + (wL)²); amplituda √(α² + β²) je 1/Z (R₀ > 0).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-resitev
besedilo: »Rešitev sistema: $\alpha = \frac{R_0}{Z_n^2}$, $\beta = -\frac{n\omega_0L}{Z_n^2}$, kjer je $Z_n = \sqrt{R_0^2 + (n\omega_0L)^2}$. Amplituda odziva je $\sqrt{\alpha^2 + \beta^2} = \frac{1}{Z_n}$.« -/
theorem naloga1_resitev {L R w Z : ℝ} (hR : 0 < R) (hZ : Z = √(R ^ 2 + (w * L) ^ 2)) : (∀ α β : ℝ, (R * α - w * L * β = 1 ∧ R * β + w * L * α = 0) ↔ α = R / Z ^ 2 ∧ β = -(w * L / Z ^ 2)) ∧ √((R / Z ^ 2) ^ 2 + (-(w * L / Z ^ 2)) ^ 2) = 1 / Z := by
  (have q : 0 < R ^ 2 + (w * L) ^ 2 := by positivity); have z0 : 0 < Z := hZ ▸ sqrt_pos.mpr q
  (have z2 : Z ^ 2 = R ^ 2 + (w * L) ^ 2 := by rw [hZ, sq_sqrt q.le]); refine ⟨fun α β => ⟨fun ⟨h1, h2⟩ => ?_, ?_⟩, ?_⟩
  · rw [z2, eq_div_iff q.ne', ← neg_div, eq_div_iff q.ne']; constructor
    · linear_combination R * h1 + w * L * h2
    · linear_combination R * h2 - w * L * h1
  · rintro ⟨rfl, rfl⟩; constructor
    · field_simp; linear_combination -z2
    · field_simp; ring
  · rw [show (R / Z ^ 2) ^ 2 + (-(w * L / Z ^ 2)) ^ 2 = (1 / Z) ^ 2 by field_simp; linear_combination -z2, sqrt_sq (by positivity)]
example := naloga1_resitev (L := 0.004) (R := 2) (w := 1) two_pos rfl
/-- Odziv wₙ na sin nω₀t (w = nω₀). -/
noncomputable def odz (R L w t : ℝ) : ℝ := (R * sin (w * t) - w * L * cos (w * t)) / (R ^ 2 + (w * L) ^ 2)
/-- Naloga 1, korak 5 (a): wₙ = (R₀ sin nω₀t − nω₀L cos nω₀t)/Zₙ² reši L w' + R₀ w = sin nω₀t; delna vsota 6 + ∑ 48/(nπ)·wₙ zato natanko reši enačbo z delno vsoto 12 + ∑ 48/(nπ) sin nω₀t na desni (n = 2k + 1; R₀ = 2).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-tok
besedilo: »(a) Tok je $i(t) = 6 + \sum_{n\ \text{lih}} \frac{48}{n\pi}\,w_n(t)$, kjer je $w_n = \frac{R_0\sin n\omega_0 t - n\omega_0L\cos n\omega_0 t}{Z_n^2}$.« -/
theorem naloga1_tok (L ω : ℝ) (N : ℕ) (t : ℝ) : (∀ w : ℝ, L * deriv (odz 2 L w) t + 2 * odz 2 L w t = sin (w * t)) ∧ L * deriv (fun t => 6 + ∑ k ∈ Finset.range N, 48 / ((2 * k + 1 : ℕ) * π) * odz 2 L ((2 * k + 1 : ℕ) * ω) t) t +
      2 * (6 + ∑ k ∈ Finset.range N, 48 / ((2 * k + 1 : ℕ) * π) * odz 2 L ((2 * k + 1 : ℕ) * ω) t) =
      12 + ∑ k ∈ Finset.range N, 48 / ((2 * k + 1 : ℕ) * π) * sin ((2 * k + 1 : ℕ) * ω * t) := by
  have d : ∀ w : ℝ, HasDerivAt (odz 2 L w) ((w * 2 * cos (w * t) + w * (w * L) * sin (w * t)) / (2 ^ 2 + (w * L) ^ 2)) t := fun w => by
    have := (dsc 2 (-(w * L)) w t).div_const (2 ^ 2 + (w * L) ^ 2); unfold odz; refine (this.congr_deriv (by ring)).congr_of_eventuallyEq (Eventually.of_forall fun s => by ring)
  have o : ∀ w : ℝ, L * ((w * 2 * cos (w * t) + w * (w * L) * sin (w * t)) / (2 ^ 2 + (w * L) ^ 2)) + 2 * odz 2 L w t = sin (w * t) := fun w => by (have : (2 : ℝ) ^ 2 + (w * L) ^ 2 ≠ 0 := by positivity); rw [odz]; field_simp; ring
  (refine ⟨fun w => by rw [(d w).deriv]; exact o w, ?_⟩); have D := (HasDerivAt.fun_sum (u := Finset.range N) fun k _ => (d ((2 * k + 1 : ℕ) * ω)).const_mul (48 / ((2 * k + 1 : ℕ) * π))).const_add 6
  rw [D.deriv, mul_add, Finset.mul_sum, Finset.mul_sum, ← add_assoc, add_comm (∑ i ∈ Finset.range N, _) (2 * 6), add_assoc, ← Finset.sum_add_distrib]; congr 1
  · norm_num
  · exact Finset.sum_congr rfl fun k _ => by linear_combination 48 / ((2 * k + 1 : ℕ) * π) * o ((2 * k + 1 : ℕ) * ω)
/-- pomozno -/ theorem zap : |4 * π - 12.57| < 0.005 ∧ |12 * π - 37.70| < 0.005 ∧ |√(2 ^ 2 + (4 * π) ^ 2) - 12.72| < 0.005 ∧ |√(2 ^ 2 + (12 * π) ^ 2) - 37.75| < 0.005 ∧
    12.724 < √(2 ^ 2 + (4 * π) ^ 2) ∧ 37.751 < √(2 ^ 2 + (12 * π) ^ 2) ∧ √(2 ^ 2 + (12 * π) ^ 2) < 37.753 := by
  (have p1 := pi_gt_d6; have p2 := pi_lt_d6; have a1 : 12.724 < √(2 ^ 2 + (4 * π) ^ 2) := by rw [lt_sqrt (by norm_num)]; nlinarith); have a2 : √(2 ^ 2 + (4 * π) ^ 2) < 12.725 := by rw [sqrt_lt' (by norm_num)]; nlinarith
  (have b1 : 37.751 < √(2 ^ 2 + (12 * π) ^ 2) := by rw [lt_sqrt (by norm_num)]; nlinarith); have b2 : √(2 ^ 2 + (12 * π) ^ 2) < 37.753 := by rw [sqrt_lt' (by norm_num)]; nlinarith
  refine ⟨?_, ?_, ?_, ?_, a1, b1, b2⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Naloga 1, korak 6 (b): ω₀L = 1000π·0,004 = 4π ≈ 12,57, Z₁ = √(2² + (4π)²) ≈ 12,72, Z₃ = √(2² + (12π)²) ≈ 37,75.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-impedanca
besedilo: »(b) Za $L = 0{,}004\,\mathrm{H}$ je $\omega_0L = 12{,}57\,\Omega$. Impedanci sta $Z_1 = \sqrt{2^2 + 12{,}57^2} = 12{,}72$ in $Z_3 = \sqrt{2^2 + 37{,}70^2} = 37{,}75$, obe v $\Omega$.« -/
theorem naloga1_impedanca : 1000 * π * 0.004 = 4 * π ∧ |4 * π - 12.57| < 0.005 ∧ 3 * (4 * π) = 12 * π ∧ |12 * π - 37.70| < 0.005 ∧
    |√(2 ^ 2 + (4 * π) ^ 2) - 12.72| < 0.005 ∧ |√(2 ^ 2 + (12 * π) ^ 2) - 37.75| < 0.005 :=
  ⟨by ring, zap.1, by ring, zap.2.1, zap.2.2.1, zap.2.2.2.1⟩
/-- pomozno -/ theorem tokA : |48 / π / √(2 ^ 2 + (4 * π) ^ 2) - 1.20| < 0.005 ∧ |16 / π / √(2 ^ 2 + (12 * π) ^ 2) - 0.135| < 0.0005 ∧
    |48 / π / √(2 ^ 2 + (4 * π) ^ 2) / (16 / π / √(2 ^ 2 + (12 * π) ^ 2)) - 8.9| < 0.05 := by
  (have p1 := pi_gt_d6; have p2 := pi_lt_d6; have p0 := pi_pos; obtain ⟨-, -, h1, -, a1, b1, b2⟩ := zap; have a2 := (abs_lt.mp h1).2; have z1 : 0 < √(2 ^ 2 + (4 * π) ^ 2) := by positivity); have z3 : 0 < √(2 ^ 2 + (12 * π) ^ 2) := by positivity
  (rw [show 48 / π / √(2 ^ 2 + (4 * π) ^ 2) / (16 / π / √(2 ^ 2 + (12 * π) ^ 2)) = 3 * √(2 ^ 2 + (12 * π) ^ 2) / √(2 ^ 2 + (4 * π) ^ 2) by field_simp; norm_num]); refine ⟨?_, ?_, ?_⟩
  · rw [div_div, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; constructor <;> nlinarith
  · rw [div_div, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; constructor <;> nlinarith
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ z1, div_lt_iff₀ z1]; constructor <;> linarith
/-- Naloga 1, korak 7: amplitudi toka I = (48/(nπ))/Zₙ sta ≈ 1,20 A in ≈ 0,135 A; povprečni tok je 12/2 = 6 A.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-amplitudi
besedilo: »Amplitudi: $I_1 = \frac{15{,}28}{12{,}72} = 1{,}20\,\mathrm{A}$ in $I_3 = \frac{5{,}093}{37{,}75} = 0{,}135\,\mathrm{A}$. Povprečni tok je $6\,\mathrm{A}$.« -/
theorem naloga1_amplitudi : |48 / π - 15.28| < 0.005 ∧ |48 / π / √(2 ^ 2 + (4 * π) ^ 2) - 1.20| < 0.005 ∧ |48 / (3 * π) - 5.093| < 0.0005 ∧
    |48 / (3 * π) / √(2 ^ 2 + (12 * π) ^ 2) - 0.135| < 0.0005 ∧ (12 : ℝ) / 2 = 6 := by
  (have p1 := pi_gt_d6; have p2 := pi_lt_d6; have p0 := pi_pos; rw [show 48 / (3 * π) = 16 / π by field_simp; norm_num]); refine ⟨?_, tokA.1, ?_, tokA.2.1, by norm_num⟩ <;>
    · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p0, div_lt_iff₀ p0]; constructor <;> nlinarith
/-- Naloga 1, korak 8 (c): Zₙ ≥ nω₀L, členi toka so po velikosti največ 48/(πω₀L)·1/n², zato vrsta za tok konvergira enakomerno na ℝ in ima zvezno vsoto (L, ω₀ > 0, n = 2k + 1).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-enakomerna
besedilo: »(c) Ker je $Z_n \ge n\omega_0L$, so členi po velikosti največ $\frac{48}{\pi\omega_0L} \cdot \frac{1}{n^2}$. Po Weierstrassovem kriteriju konvergira vrsta za $i$ enakomerno, njena vsota je zvezna.« -/
theorem naloga1_enakomerna {L ω : ℝ} (hL : 0 < L) (hω : 0 < ω) : (∀ n : ℕ, n * ω * L ≤ √(2 ^ 2 + (n * ω * L) ^ 2)) ∧ (∀ (n : ℕ) (t : ℝ), 1 ≤ n → |48 / (n * π) * odz 2 L (n * ω) t| ≤ 48 / (π * ω * L) * (1 / n ^ 2)) ∧
    ∃ i : ℝ → ℝ, EK (fun N t => 6 + DV (fun k t => 48 / ((2 * k + 1 : ℕ) * π) * odz 2 L ((2 * k + 1 : ℕ) * ω) t) N t) i univ ∧ Continuous i := by
  (have p0 := pi_pos; have Z : ∀ x : ℝ, x ≤ √(2 ^ 2 + x ^ 2) := fun x => le_sqrt_of_sq_le (by linarith)); have B : ∀ (n : ℕ) (t : ℝ), 1 ≤ n → |48 / (n * π) * odz 2 L (n * ω) t| ≤ 48 / (π * ω * L) * (1 / n ^ 2) := fun n t hn => by
    (have hn' : (0 : ℝ) < n := by exact_mod_cast hn); obtain ⟨y, hy⟩ : ∃ y, y = (n : ℝ) * ω * L := ⟨_, rfl⟩
    (have y0 : 0 < y := hy ▸ by positivity); have q : (0 : ℝ) < 2 ^ 2 + y ^ 2 := by positivity
    have o : |odz 2 L (n * ω) t| ≤ 1 / y := by
      rw [odz, ← hy, abs_div, abs_of_pos q, div_le_div_iff₀ q y0, one_mul]; have a : |2 * sin (n * ω * t) - y * cos (n * ω * t)| ≤ √(2 ^ 2 + y ^ 2) := abs_le_sqrt (by
        nlinarith [sq_nonneg (2 * cos (n * ω * t) + y * sin (n * ω * t)), sin_sq_add_cos_sq (n * ω * t)])
      calc _ ≤ √(2 ^ 2 + y ^ 2) * √(2 ^ 2 + y ^ 2) := mul_le_mul a (Z y) y0.le (sqrt_nonneg _)
        _ = _ := mul_self_sqrt q.le
    (rw [abs_mul, abs_of_pos (by positivity : 0 < 48 / ((n : ℝ) * π))]); refine (mul_le_mul_of_nonneg_left o (by positivity)).trans_eq ?_
    rw [hy]; field_simp
  have sM : Summable fun k : ℕ => 48 / (π * ω * L) * (1 / ((2 * k + 1 : ℕ) : ℝ) ^ 2) := (s2.comp_injective (i := fun k : ℕ => 2 * k + 1) fun a b h => by simpa using h).mul_left _
  have W := (weier (D := univ) (u := fun k t => 48 / ((2 * k + 1 : ℕ) * π) * odz 2 L ((2 * k + 1 : ℕ) * ω) t) (fun k t _ => B (2 * k + 1) t (by omega)) sM).2.1
  have E : EK (fun N t => 6 + DV (fun k t => 48 / ((2 * k + 1 : ℕ) * π) * odz 2 L ((2 * k + 1 : ℕ) * ω) t) N t) (fun t => 6 + ∑' k : ℕ, 48 / ((2 * k + 1 : ℕ) * π) * odz 2 L ((2 * k + 1 : ℕ) * ω) t) univ := fun e he =>
    (W e he).imp fun N h n hn x hx => by rw [add_sub_add_left_eq_sub]; exact h n hn x hx
  exact ⟨fun n => Z _, B, _, E, continuousOn_univ.mp (zvl (fun N => by unfold DV odz; fun_prop) E)⟩
example := naloga1_enakomerna (L := 0.004) (ω := 1) (by norm_num) one_pos
example := (naloga1_enakomerna (L := 0.004) (ω := 1) (by norm_num) one_pos).2.1 1 0 le_rfl
/-- Naloga 1, odgovor: razmerje amplitud napetosti je (48/π)/(16/π) = 3, razmerje amplitud toka pa ≈ 8,9.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-1-razmerje
besedilo: »razmerje amplitud naraste s $3$ na $8{,}9$« -/
theorem naloga1_razmerje : 48 / π / (16 / π) = 3 ∧ |48 / π / √(2 ^ 2 + (4 * π) ^ 2) / (16 / π / √(2 ^ 2 + (12 * π) ^ 2)) - 8.9| < 0.05 := ⟨by have := pi_ne_zero; field_simp; norm_num, tokA.2.2⟩

/-! ## Naloga 2: sinusna vrsta za x(π − x) -/
/-- pomozno -/ theorem n2i {n : ℕ} (hn : 1 ≤ n) : (∫ x in (0 : ℝ)..π, x * (π - x) * sin (n * x) = 1 / n * ∫ x in (0 : ℝ)..π, (π - 2 * x) * cos (n * x)) ∧
    (∫ x in (0 : ℝ)..π, (π - 2 * x) * cos (n * x) = 2 / n * ∫ x in (0 : ℝ)..π, sin (n * x)) ∧ ∫ x in (0 : ℝ)..π, sin (n * x) = (1 - (-1) ^ n) / n := by
  (have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); have c : ∫ x in (0 : ℝ)..π, sin (n * x) = (1 - (-1) ^ n) / n := by rw [isin hn', cos_nat_mul_pi]
  have b : ∫ x in (0 : ℝ)..π, (π - 2 * x) * cos (n * x) = 2 / n * ∫ x in (0 : ℝ)..π, sin (n * x) := by
    (have e : ∀ x : ℝ, (π - 2 * x) * cos (n * x) = π * cos (n * x) - 2 * (x * cos (n * x)) := fun x => by ring); simp only [e]
    rw [intervalIntegral.integral_sub ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, icos hn', itcos hn', c, sin_nat_mul_pi, cos_nat_mul_pi]
    field_simp; ring
  refine ⟨?_, b, c⟩; have e : ∀ x : ℝ, x * (π - x) * sin (n * x) = 1 / n * ((π - 2 * x) * cos (n * x)) - (1 / n * ((π - 2 * x) * cos (n * x)) - x * (π - x) * sin (n * x)) := fun x => by ring
  have d : ∀ t : ℝ, HasDerivAt (fun x => x * (π - x) * cos (n * x) / n) (1 / n * ((π - 2 * t) * cos (n * t)) - t * (π - t) * sin (n * t)) t := fun t => by
    have i := (hasDerivAt_id t).const_mul (n : ℝ); have := (((hasDerivAt_id t).mul ((hasDerivAt_id t).const_sub π)).mul i.cos).div_const (n : ℝ); simp only [Pi.mul_apply, id, mul_one, one_mul] at this; refine this.congr_deriv ?_; field_simp; ring
  have F := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := π) (fun t _ => d t) ((by fun_prop : Continuous _).intervalIntegrable _ _)
  (rw [intervalIntegral.integral_sub ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _), intervalIntegral.integral_const_mul] at F); simp only [zero_mul, mul_zero, sub_self, zero_div] at F; linarith
/-- Sinusni koeficient funkcije x(π − x) na [0, π]. -/
noncomputable def bn (n : ℕ) : ℝ := 2 / π * ∫ x in (0 : ℝ)..π, x * (π - x) * sin (n * x)
/-- Naloga 2, korak 2: robni člen je 0, ker je f(0) = f(π) = 0; ∫₀^π x(π−x) sin nx dx = (1/n)∫₀^π (π − 2x) cos nx dx.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-prvic
besedilo: »robni člen je $0$, ker je $f(0) = f(\pi) = 0$. Ostane $\frac1n\int_0^\pi (\pi - 2x)\cos nx\,dx$.« -/
theorem naloga2_prvic {n : ℕ} (hn : 1 ≤ n) : (0 : ℝ) * (π - 0) = 0 ∧ π * (π - π) = 0 ∧ ∫ x in (0 : ℝ)..π, x * (π - x) * sin (n * x) = 1 / n * ∫ x in (0 : ℝ)..π, (π - 2 * x) * cos (n * x) := ⟨by ring, by ring, (n2i hn).1⟩
example := naloga2_prvic (le_refl 1)
/-- Naloga 2, korak 3: drugič po delih; sin 0 = sin nπ = 0, ostane (2/n²)∫₀^π sin nx dx = (2/n²)·(1 − (−1)ⁿ)/n.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-drugic
besedilo: »robni člen je $0$, ker je $\sin 0 = \sin n\pi = 0$. Ostane $\frac{2}{n^2}\int_0^\pi \sin nx\,dx$, kar je $\frac{2}{n^2} \cdot \frac{1 - (-1)^n}{n}$.« -/
theorem naloga2_drugic {n : ℕ} (hn : 1 ≤ n) : sin 0 = 0 ∧ sin (n * π) = 0 ∧ (1 / n * ∫ x in (0 : ℝ)..π, (π - 2 * x) * cos (n * x)) = 2 / n ^ 2 * ∫ x in (0 : ℝ)..π, sin (n * x) ∧ 2 / n ^ 2 * ∫ x in (0 : ℝ)..π, sin (n * x) = 2 / n ^ 2 * ((1 - (-1) ^ n) / n) :=
  ⟨sin_zero, sin_nat_mul_pi n, by rw [(n2i hn).2.1]; ring, by rw [(n2i hn).2.2]⟩
example := naloga2_drugic (le_refl 1)
/-- pomozno -/ theorem bnV {n : ℕ} (hn : 1 ≤ n) : bn n = 4 * (1 - (-1) ^ n) / (π * n ^ 3) := by
  (have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)); have p0 := pi_ne_zero
  rw [bn, (n2i hn).1, (n2i hn).2.1, (n2i hn).2.2]; field_simp; ring
/-- Naloga 2, korak 4: bₙ = (2/π)∫₀^π x(π − x) sin nx dx = 4(1 − (−1)ⁿ)/(πn³): 8/(πn³) za lihe n, 0 za sode n ≥ 1.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-koeficient
besedilo: »$b_n = \frac{4\left(1 - (-1)^n\right)}{\pi n^3}$, torej $\frac{8}{\pi n^3}$ za lihe $n$ in $0$ za sode.« -/
theorem naloga2_koeficient {n : ℕ} (hn : 1 ≤ n) : bn n = 4 * (1 - (-1) ^ n) / (π * n ^ 3) ∧ (Odd n → bn n = 8 / (π * n ^ 3)) ∧ (Even n → bn n = 0) := by
  rw [bnV hn]; exact ⟨rfl, fun h => by rw [h.neg_one_pow]; norm_num, fun h => by rw [h.neg_one_pow]; norm_num⟩
example := (naloga2_koeficient (le_refl 1)).2.1 odd_one
example := (naloga2_koeficient (show 1 ≤ 2 by norm_num)).2.2 even_two
/-- Vsota lihih členov je razlika vseh in sodih.
pomozno -/
theorem lihS {s : ℕ → ℝ} {A B : ℝ} (hA : HasSum s A) (hB : HasSum (fun k => s (2 * k)) B) : HasSum (fun k => s (2 * k + 1)) (A - B) := by
  (have h := (hA.summable.comp_injective (i := fun k : ℕ => 2 * k + 1) fun a b h => by simpa using h).hasSum); have := (hB.even_add_odd h).unique hA
  rwa [show A - B = ∑' b, (s ∘ fun k => 2 * k + 1) b by linarith]
/-- pomozno -/ theorem kub {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 2 * π) : HasSum (fun n : ℕ => 1 / (n : ℝ) ^ 3 * sin (n * x)) (x * (π - x) * (2 * π - x) / 12) := by
  (have p0 := pi_pos; have B := hasSum_one_div_nat_pow_mul_sin one_ne_zero (x := x / (2 * π)) ⟨by positivity, by rw [div_le_one (by positivity)]; exact h1⟩); have e : (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli (2 * 1 + 1))).eval (x / (2 * π)) =
      (x / (2 * π)) ^ 3 - 3 / 2 * (x / (2 * π)) ^ 2 + 1 / 2 * (x / (2 * π)) := by
    (rw [Polynomial.bernoulli_def]; have : bernoulli 3 = 0 := bernoulli_eq_zero_of_odd (by decide) (by norm_num)); simp [Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial, Polynomial.map_monomial, this, Nat.choose]
    ring
  rw [e] at B; convert B using 1
  · funext n; rw [show 2 * π * (n : ℝ) * (x / (2 * π)) = n * x by field_simp]; norm_num
  · simp [Nat.factorial]; field_simp; ring
/-- pomozno -/ theorem lih3 {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ π) : HasSum (fun k : ℕ => 1 / ((2 * k + 1 : ℕ) : ℝ) ^ 3 * sin ((2 * k + 1 : ℕ) * x)) (π / 8 * (x * (π - x))) := by
  (have b := (kub (x := 2 * x) (by linarith) (by linarith)).mul_left (1 / 8)); have := lihS (B := 1 / 8 * (2 * x * (π - 2 * x) * (2 * π - 2 * x) / 12)) (kub h0 (by linarith)) (b.congr_fun fun k => by
    rw [show ((2 * k : ℕ) : ℝ) * x = k * (2 * x) by push_cast; ring]; push_cast; ring)
  convert this using 1; ring
/-- Naloga 2, korak 5: x(π − x) = (8/π)∑_{k≥1} sin((2k−1)x)/(2k−1)³ za 0 ≤ x ≤ π (tu k ↦ k + 1).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-vrsta
besedilo: »$x(\pi - x) = \frac{8}{\pi}\sum_{k=1}^\infty \frac{\sin(2k-1)x}{(2k-1)^3}$ na $[0, \pi]$.« -/
theorem naloga2_vrsta {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ π) : ∃ S, V0 (fun k => sin ((2 * k + 1 : ℕ) * x) / ((2 * k + 1 : ℕ) : ℝ) ^ 3) S ∧ x * (π - x) = 8 / π * S := by
  (refine ⟨_, v0 ((lih3 h0 h1).congr_fun fun k => by ring), ?_⟩); have := pi_ne_zero
  field_simp
example := naloga2_vrsta zero_le_one (by linarith [pi_gt_three])
/-- pomozno -/ theorem s3v : V0 (fun k => (-1) ^ k / ((2 * k + 1 : ℕ) : ℝ) ^ 3) (π ^ 3 / 32) := by
  (have := v0 (lih3 (x := π / 2) (by positivity) (by linarith [pi_pos]))); rw [show π / 8 * (π / 2 * (π - π / 2)) = π ^ 3 / 32 by ring] at this
  (refine this.congr fun N => Finset.sum_congr rfl fun k _ => ?_); beta_reduce
  rw [show ((2 * k + 1 : ℕ) : ℝ) * (π / 2) = π / 2 + k * π by push_cast; ring, sin_add_nat_mul_pi, sin_pi_div_two]; ring
/-- Naloga 2, korak 6: x = π/2, sin((2k−1)π/2) = (−1)^(k+1), π²/4 = (8/π)S₃, torej S₃ = π³/32 ≈ 0,969 (tu k ↦ k + 1).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-s3
besedilo: »Vstavimo $x = \frac{\pi}{2}$, kjer je $\sin\frac{(2k-1)\pi}{2} = (-1)^{k+1}$: $\frac{\pi^2}{4} = \frac{8}{\pi}S_3$, torej $S_3 = \frac{\pi^3}{32} \approx 0{,}969$.« -/
theorem naloga2_s3 : (∀ k : ℕ, 1 ≤ k → sin ((2 * k - 1) * π / 2) = (-1) ^ (k + 1)) ∧ π / 2 * (π - π / 2) = π ^ 2 / 4 ∧
    (∀ S : ℝ, π ^ 2 / 4 = 8 / π * S ↔ S = π ^ 3 / 32) ∧ V0 (fun k => (-1) ^ k / ((2 * k + 1 : ℕ) : ℝ) ^ 3) (π ^ 3 / 32) ∧ |π ^ 3 / 32 - 0.969| < 0.0005 := by
  have p0 := pi_ne_zero; have p1 := pi_gt_d4; have p2 := pi_lt_d4; refine ⟨fun k hk => ?_, by ring, fun S => ?_, s3v, ?_⟩
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk; rw [show (2 * ((m + 1 : ℕ) : ℝ) - 1) * π / 2 = π / 2 + m * π by push_cast; ring, sin_add_nat_mul_pi, sin_pi_div_two, pow_succ, pow_succ]; ring
  · constructor
    · intro h; field_simp at h; linarith
    · rintro rfl; field_simp; norm_num
  · (have a := pow_lt_pow_left₀ p1 (by norm_num) three_ne_zero); have b := pow_lt_pow_left₀ p2 pi_pos.le three_ne_zero
    norm_num at a b; rw [abs_lt]; constructor <;> linarith
example := naloga2_s3.1 1 le_rfl
/-- pomozno -/ theorem s6v : HasSum (fun k : ℕ => 1 / ((2 * k + 1 : ℕ) : ℝ) ^ 6) (π ^ 6 / 960) := by
  (have h := hasSum_zeta_nat (k := 3) (by norm_num)); have b6 : bernoulli 6 = 1 / 42 := by
    (rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_def]); have h5 : bernoulli' 5 = 0 := bernoulli'_eq_zero_of_odd (by decide) (by norm_num)
    norm_num [Finset.sum_range_succ, h5, Nat.choose]
  (simp only [Nat.reduceMul, b6] at h; have := lihS h ((h.mul_left (1 / 64)).congr_fun fun k => by push_cast; rw [mul_pow, div_mul_div_comm]; norm_num)); convert this using 1
  simp [Nat.factorial]; ring
/-- pomozno -/ theorem int5 : ∫ x in (0 : ℝ)..π, x ^ 2 * (π - x) ^ 2 = π ^ 5 / 30 := by
  (have e : ∀ x : ℝ, x ^ 2 * (π - x) ^ 2 = π ^ 2 * x ^ 2 - 2 * π * x ^ 3 + x ^ 4 := fun x => by ring); simp only [e]
  rw [intervalIntegral.integral_add ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _),
    intervalIntegral.integral_sub ((by fun_prop : Continuous _).intervalIntegrable _ _) ((by fun_prop : Continuous _).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_pow, integral_pow, integral_pow]
  norm_num; ring
/-- Naloga 2, korak 7: enakost (2/π)∫₀^π x²(π − x)² dx = ∑_{n≥1} bₙ² (obe strani izračunani).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-parseval
besedilo: »$\frac{2}{\pi}\int_0^\pi x^2(\pi - x)^2\,dx = \sum b_n^2$.« -/
theorem naloga2_parseval : V1 (fun n => bn n ^ 2) (2 / π * ∫ x in (0 : ℝ)..π, x ^ 2 * (π - x) ^ 2) := by
  have p0 := pi_ne_zero; have z : ∀ k : ℕ, bn (2 * k) ^ 2 = 0 := fun k => by
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp [bn]
    · rw [bnV (by omega), (even_two_mul k).neg_one_pow]; simp
  have o : ∀ k : ℕ, bn (2 * k + 1) ^ 2 = 64 / π ^ 2 * (1 / ((2 * k + 1 : ℕ) : ℝ) ^ 6) := fun k => by rw [bnV (by omega), (odd_two_mul_add_one k).neg_one_pow]; field_simp; norm_num
  (have H := HasSum.even_add_odd (f := fun n => bn n ^ 2) (hasSum_zero.congr_fun fun k => z k) ((s6v.mul_left (64 / π ^ 2)).congr_fun fun k => o k)); refine v1_v0.mpr ?_
  (rw [int5, show bn 0 ^ 2 = 0 from z 0, zero_add, show 2 / π * (π ^ 5 / 30) = 0 + 64 / π ^ 2 * (π ^ 6 / 960) by field_simp; ring]); exact v0 H
/-- Naloga 2, korak 8: integral je π⁵/3 − π⁵/2 + π⁵/5 = π⁵/30, leva stran π⁴/15.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-integral
besedilo: »Integrand je $\pi^2x^2 - 2\pi x^3 + x^4$, integral pa $\frac{\pi^5}{3} - \frac{\pi^5}{2} + \frac{\pi^5}{5} = \frac{\pi^5}{30}$. Leva stran je $\frac{\pi^4}{15}$.« -/
theorem naloga2_integral : (∀ x : ℝ, x ^ 2 * (π - x) ^ 2 = π ^ 2 * x ^ 2 - 2 * π * x ^ 3 + x ^ 4) ∧ (∫ x in (0 : ℝ)..π, x ^ 2 * (π - x) ^ 2 = π ^ 5 / 3 - π ^ 5 / 2 + π ^ 5 / 5) ∧ π ^ 5 / 3 - π ^ 5 / 2 + π ^ 5 / 5 = π ^ 5 / 30 ∧
    2 / π * ∫ x in (0 : ℝ)..π, x ^ 2 * (π - x) ^ 2 = π ^ 4 / 15 := by
  have p0 := pi_ne_zero; exact ⟨fun x => by ring, by rw [int5]; ring, by ring, by rw [int5]; field_simp; norm_num⟩
/-- pomozno -/ theorem p6 : |π ^ 6 / 960 - 1.0014| < 0.00005 := by
  (have a := pow_lt_pow_left₀ pi_gt_d6 (by norm_num) (show 6 ≠ 0 by norm_num)); have b := pow_lt_pow_left₀ pi_lt_d6 pi_pos.le (show 6 ≠ 0 by norm_num)
  norm_num at a b; rw [abs_lt]; constructor <;> linarith
/-- Naloga 2, korak 9: ∑ bₙ² = (64/π²)S₆ = π⁴/15 da S₆ = π⁶/960 ≈ 1,0014 (k ↦ k + 1).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-s6
besedilo: »Desna stran je $\frac{64}{\pi^2}S_6$, zato $S_6 = \frac{\pi^6}{960} \approx 1{,}0014$.« -/
theorem naloga2_s6 : (∀ S : ℝ, 64 / π ^ 2 * S = π ^ 4 / 15 ↔ S = π ^ 6 / 960) ∧ V0 (fun k => 1 / ((2 * k + 1 : ℕ) : ℝ) ^ 6) (π ^ 6 / 960) ∧
    |π ^ 6 / 960 - 1.0014| < 0.00005 := by
  (have p0 := pi_ne_zero; refine ⟨fun S => ?_, v0 s6v, p6⟩); constructor
  · intro h; field_simp at h; linarith
  · rintro rfl; field_simp; norm_num
/-- Naloga 2, odgovor: S₃ = π³/32 in S₆ = π⁶/960; prvi člen je 1, drugi −1/27 oziroma 1/729.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-2-odgovor
besedilo: »$S_3 = \frac{\pi^3}{32}$, $S_6 = \frac{\pi^6}{960}$. Obe vrednosti sta smiselni: prvi člen je $1$, drugi prispeva $-\frac{1}{27}$ oziroma $\frac{1}{729}$.« -/
theorem naloga2_odgovor : V0 (fun k => (-1) ^ k / ((2 * k + 1 : ℕ) : ℝ) ^ 3) (π ^ 3 / 32) ∧ V0 (fun k => 1 / ((2 * k + 1 : ℕ) : ℝ) ^ 6) (π ^ 6 / 960) ∧
    (-1 : ℝ) ^ 0 / ((2 * 0 + 1 : ℕ) : ℝ) ^ 3 = 1 ∧ 1 / ((2 * 0 + 1 : ℕ) : ℝ) ^ 6 = 1 ∧ (-1 : ℝ) ^ 1 / ((2 * 1 + 1 : ℕ) : ℝ) ^ 3 = -(1 / 27) ∧
    1 / ((2 * 1 + 1 : ℕ) : ℝ) ^ 6 = 1 / 729 := ⟨s3v, v0 s6v, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Naloga 3: delna vsota geometrijske vrste -/
/-- s_N(x) = ∑_{n=0}^{N} xⁿ. -/
noncomputable def gs (N : ℕ) (x : ℝ) : ℝ := ∑ n ∈ Finset.range (N + 1), x ^ n
/-- pomozno -/ theorem gsN {x : ℝ} (h : x ≠ 1) (N : ℕ) : 1 / (1 - x) - gs N x = x ^ (N + 1) / (1 - x) := by
  have h1 : 1 - x ≠ 0 := sub_ne_zero.mpr h.symm; have h2 : x - 1 ≠ 0 := sub_ne_zero.mpr h; rw [gs, geom_sum_eq h, div_sub_div _ _ h1 h2, div_eq_div_iff (mul_ne_zero h1 h2) h1]; ring
/-- Naloga 3 (a): natančna izjava Weierstrassovega kriterija.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-3-kriterij
besedilo: »Če je $|u_n(x)| \le M_n$ za vse $x \in D$, vse $n$, in $\sum M_n$ konvergira, potem $\sum u_n$ na $D$ konvergira absolutno in enakomerno.« -/
theorem naloga3_kriterij {u : ℕ → ℝ → ℝ} {M : ℕ → ℝ} {D : Set ℝ} (h : ∀ x ∈ D, ∀ n, |u n x| ≤ M n) (hM : Summable M) : (∀ x ∈ D, K0 fun n => |u n x|) ∧ ∃ s : ℝ → ℝ, EK (DV u) s D := weierstrass h hM
example := naloga3_kriterij (u := fun n x => x ^ n) (D := Icc 0 (1 / 2)) (fun x hx n => gx n x hx) summable_geometric_two
/-- Naloga 3 (a), dokaz: ostanek vrste je za vsak x ∈ D največ ostanek vrste M_n; če je ta za N₀ manjši od ε, je napaka < ε za vse x ∈ D (s_N ima N členov).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-3-dokaz
besedilo: »Za vsak $x \in D$ je $|s(x) - s_N(x)| \le \sum_{n > N} M_n$. Za $\varepsilon > 0$ izberemo $N_0$, da je $\sum_{n > N_0}M_n < \varepsilon$. Isti $N_0$ velja za vse $x \in D$, kar je definicija enakomerne konvergence.« -/
theorem naloga3_dokaz {u : ℕ → ℝ → ℝ} {M : ℕ → ℝ} {D : Set ℝ} (h : ∀ x ∈ D, ∀ n, |u n x| ≤ M n) (hM : Summable M) : (∀ x ∈ D, ∀ N, |(∑' n, u n x) - DV u N x| ≤ ∑' n, M (N + n)) ∧ (∀ ε > 0, ∃ N₀, ∑' n, M (N₀ + n) < ε) ∧
    ∀ ε N₀, ∑' n, M (N₀ + n) < ε → ∀ x ∈ D, |(∑' n, u n x) - DV u N₀ x| < ε := by
  (have w := (weier (fun n x hx => h x hx n) hM).2.2); refine ⟨w, fun e he => ?_, fun e N₀ hN x hx => (w x hx N₀).trans_lt hN⟩
  (have : Tendsto (fun N => ∑' n, M (N + n)) atTop (𝓝 0) := by simpa only [add_comm] using tendsto_sum_nat_add M); exact (this.eventually (gt_mem_nhds he)).exists
example := (naloga3_dokaz (u := fun n x => x ^ n) (D := Icc 0 (1 / 2)) (fun x hx n => gx n x hx) summable_geometric_two).1 0 (by norm_num) 3
/-- Naloga 3 (b): na [0; 0,5] je xⁿ ≤ 0,5ⁿ, ∑ 0,5ⁿ = 2, zato vrsta tam konvergira enakomerno k 1/(1 − x).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-3-skupni-n
besedilo: »(b) Na $[0; 0{,}5]$ je $x^n \le 0{,}5^n = M_n$ in $\sum M_n = 2$. Kriterij zagotovi, da skupni $N$ obstaja.« -/
theorem naloga3_skupni_n : (∀ x ∈ Icc (0 : ℝ) 0.5, ∀ n : ℕ, x ^ n ≤ 0.5 ^ n) ∧ V0 (fun n => (0.5 : ℝ) ^ n) 2 ∧ EK gs (fun x => 1 / (1 - x)) (Icc 0 0.5) := by
  (have g : HasSum (fun n : ℕ => (0.5 : ℝ) ^ n) 2 := by have := hasSum_geometric_two; rwa [show (1 / 2 : ℝ) = 0.5 by norm_num] at this); have m : ∀ x ∈ Icc (0 : ℝ) 0.5, ∀ n : ℕ, x ^ n ≤ 0.5 ^ n := fun x hx n => pow_le_pow_left₀ hx.1 hx.2 n
  (refine ⟨m, v0 g, fun e he => ?_⟩); obtain ⟨N, hN⟩ := (weier (u := fun n x => x ^ n) (D := Icc 0 0.5) (fun n x hx => by rw [abs_of_nonneg (pow_nonneg hx.1 _)]; exact m x hx n) g.summable).2.1 e he
  (refine ⟨N, fun n hn x hx => ?_⟩); have := hN (n + 1) (by omega) x hx
  beta_reduce at this; rwa [tsum_geometric_of_lt_one hx.1 (hx.2.trans_lt (by norm_num)), ← one_div] at this
example := naloga3_skupni_n.1 0.3 (by norm_num) 2
/-- pomozno -/ theorem gsM (N : ℕ) : MonotoneOn (fun x : ℝ => x ^ (N + 1) / (1 - x)) (Ico 0 1) := fun x hx y hy h => div_le_div₀ (pow_nonneg hy.1 _) (pow_le_pow_left₀ hx.1 h _) (by linarith [hy.2]) (by linarith)
/-- Naloga 3 (b): napaka je x^(N+1)/(1 − x), z x narašča na [0, 1), največja na [0; 0,5] je pri 0,5 in znaša 0,5^(N+1)/0,5 = 0,5^N.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-3-napaka
besedilo: »Napaka je natanko $\frac{1}{1 - x} - s_N(x) = \frac{x^{N+1}}{1 - x}$ in z $x$ narašča. Največja je pri $x = 0{,}5$: $\frac{0{,}5^{N+1}}{0{,}5} = 0{,}5^N$.« -/
theorem naloga3_napaka (N : ℕ) : (∀ x : ℝ, x ≠ 1 → 1 / (1 - x) - gs N x = x ^ (N + 1) / (1 - x)) ∧ MonotoneOn (fun x : ℝ => x ^ (N + 1) / (1 - x)) (Ico 0 1) ∧
    (0.5 : ℝ) ^ (N + 1) / 0.5 = 0.5 ^ N ∧ IsGreatest ((fun x : ℝ => 1 / (1 - x) - gs N x) '' Icc 0 0.5) (0.5 ^ N) := by
  (have h5 : (0.5 : ℝ) ^ (N + 1) / 0.5 = 0.5 ^ N := by rw [pow_succ, mul_div_assoc, div_self (by norm_num), mul_one]); have g5 : 1 / (1 - (0.5 : ℝ)) - gs N 0.5 = 0.5 ^ N := by rw [gsN (by norm_num), ← h5]; norm_num
  (refine ⟨fun x hx => gsN hx N, gsM N, h5, ⟨0.5, by norm_num, g5⟩, ?_⟩); rintro _ ⟨x, hx, rfl⟩
  (have x1 : x < 1 := hx.2.trans_lt (by norm_num)); beta_reduce
  (rw [← g5, gsN x1.ne, gsN (by norm_num)]); exact gsM N ⟨hx.1, x1⟩ (by norm_num) hx.2
example := (naloga3_napaka 2).1 0.3 (by norm_num)
/-- Naloga 3 (b): 0,5⁹ ≈ 0,001953 je preveč, 0,5¹⁰ ≈ 0,000977 zadošča; najmanjši N, ki da napako pod 0,001 na vsem [0; 0,5], je 10.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-3-najmanjsi
besedilo: »$0{,}5^9 = 0{,}001953$ je preveč, $0{,}5^{10} = 0{,}000977$ zadošča. Najmanjši je $N = 10$.« -/
theorem naloga3_najmanjsi : |(0.5 : ℝ) ^ 9 - 0.001953| < 0.0000005 ∧ |(0.5 : ℝ) ^ 10 - 0.000977| < 0.0000005 ∧ IsLeast {N : ℕ | ∀ x ∈ Icc (0 : ℝ) 0.5, |1 / (1 - x) - gs N x| < 0.001} 10 := by
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], fun x hx => ?_, fun N hN => ?_⟩
  · (have a := (naloga3_napaka 10).2.2.2.2 ⟨x, hx, rfl⟩; have x1 : x < 1 := hx.2.trans_lt (by norm_num)); rw [abs_of_nonneg (by rw [gsN x1.ne]; exact div_nonneg (pow_nonneg hx.1 _) (by linarith))]
    beta_reduce at a; norm_num at a ⊢; linarith
  · (by_contra h; push Not at h; have a := hN 0.5 (by norm_num)); rw [gsN (by norm_num), show 1 - (0.5 : ℝ) = 0.5 by norm_num, (naloga3_napaka N).2.2.1, abs_of_nonneg (by positivity)] at a
    (have b := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 0.5) (by norm_num) (show N ≤ 9 by omega)); norm_num at a b; linarith
/-- pomozno -/ theorem gsI (N : ℕ) : Tendsto (fun x : ℝ => x ^ (N + 1) / (1 - x)) (𝓝[<] 1) atTop := by
  (have a : Tendsto (fun x : ℝ => x ^ (N + 1)) (𝓝[<] 1) (𝓝 1) := by simpa using ((continuous_pow (N + 1)).tendsto (1 : ℝ)).mono_left nhdsWithin_le_nhds); have b : Tendsto (fun x : ℝ => (1 - x)⁻¹) (𝓝[<] 1) atTop := by
    refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩)
    · simpa using ((continuous_const.sub continuous_id).tendsto (1 : ℝ)).mono_left (nhdsWithin_le_nhds (s := Iio 1)) (f := fun x : ℝ => 1 - x)
    · filter_upwards [self_mem_nhdsWithin] with x hx using sub_pos.mpr hx
  exact a.pos_mul_atTop one_pos b
/-- pomozno -/ theorem gsU (N : ℕ) (C : ℝ) : ∃ x ∈ Ico (0 : ℝ) 1, C < 1 / (1 - x) - gs N x := by
  have e2 : ∀ᶠ x : ℝ in 𝓝[<] 1, 0 < x := mem_nhdsWithin_of_mem_nhds (lt_mem_nhds zero_lt_one); have e3 : ∀ᶠ x : ℝ in 𝓝[<] 1, x < 1 := self_mem_nhdsWithin; obtain ⟨x, h1, h2, h3⟩ := (((gsI N).eventually (eventually_gt_atTop C)).and (e2.and e3)).exists
  exact ⟨x, ⟨h2.le, h3⟩, by rw [gsN (ne_of_lt h3)]; exact h1⟩
/-- Naloga 3 (c): pri vsakem N gre napaka x^(N+1)/(1 − x) → ∞, ko x → 1⁻; na [0, 1) je neomejena, zato noben N ne zadošča.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-3-neomejena
besedilo: »(c) Na $[0, 1)$ gre napaka $\frac{x^{N+1}}{1 - x} \to \infty$, ko $x \to 1^-$, pri vsakem fiksnem $N$. Supremum napake je neskončen, zato tak $N$ ne obstaja.« -/
theorem naloga3_neomejena : (∀ N : ℕ, Tendsto (fun x : ℝ => x ^ (N + 1) / (1 - x)) (𝓝[<] 1) atTop) ∧ (∀ N : ℕ, ¬ BddAbove ((fun x : ℝ => 1 / (1 - x) - gs N x) '' Ico 0 1)) ∧ ¬ ∃ N : ℕ, ∀ x ∈ Ico (0 : ℝ) 1, |1 / (1 - x) - gs N x| < 0.001 := by
  refine ⟨gsI, fun N ⟨C, hC⟩ => ?_, fun ⟨N, hN⟩ => ?_⟩
  · obtain ⟨x, hx, h⟩ := gsU N C; exact absurd (hC ⟨x, hx, rfl⟩) (not_le.mpr h)
  · obtain ⟨x, hx, h⟩ := gsU N 1; have := (abs_lt.mp (hN x hx)).2; linarith
/-- Naloga 3, odgovor: na [0; 0,5] zadošča N = 10, na [0, 1) noben N; vrsta tam konvergira po točkah, enakomerno pa ne.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#naloga-3-odgovor
besedilo: »na $[0; 0{,}5]$ zadošča $N = 10$; na $[0, 1)$ noben $N$. Vrsta tam konvergira po točkah, a ne enakomerno« -/
theorem naloga3_odgovor : (∀ x ∈ Icc (0 : ℝ) 0.5, |1 / (1 - x) - gs 10 x| < 0.001) ∧ (¬ ∃ N : ℕ, ∀ x ∈ Ico (0 : ℝ) 1, |1 / (1 - x) - gs N x| < 0.001) ∧
    (∀ x ∈ Ico (0 : ℝ) 1, Tendsto (fun N => gs N x) atTop (𝓝 (1 / (1 - x)))) ∧ ¬ EK gs (fun x => 1 / (1 - x)) (Ico 0 1) := by
  refine ⟨naloga3_najmanjsi.2.2.1, naloga3_neomejena.2.2, fun x hx => ?_, fun h => ?_⟩
  · rw [one_div]; exact ((hasSum_geometric_of_lt_one hx.1 hx.2).tendsto_sum_nat).comp (tendsto_add_atTop_nat 1)
  · (obtain ⟨N, hN⟩ := h 0.001 (by norm_num)); exact naloga3_neomejena.2.2 ⟨N, fun x hx => by rw [abs_sub_comm]; exact hN N le_rfl x hx⟩
example := naloga3_odgovor.1 0.3 (by norm_num)

/-! ## Bolj natančno in Preveri se -/
/-- Bolj natančno: ∑ 2ⁿx²ⁿ konvergira natanko za |x| < 1/√2, torej je 1/R = √2.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#cauchy-hadamard
besedilo: »Pri $\sum 2^nx^{2n}$ manjkajo lihe potence in kvocientov sploh ne moremo zapisati; formula da $\frac1R = \sqrt2$.« -/
theorem cauchy_hadamard (x : ℝ) : ((K0 fun n => 2 ^ n * x ^ (2 * n)) ↔ |x| < 1 / √2) ∧ 1 / (1 / √2) = √2 := by
  refine ⟨?_, one_div_one_div _⟩; have e : (fun n : ℕ => (2 : ℝ) ^ n * x ^ (2 * n)) = fun n => (2 * x ^ 2) ^ n := funext fun n => by rw [mul_pow, pow_mul]
  rw [e, (kor _).1, abs_of_nonneg (by positivity), lt_div_iff₀ (by positivity), ← sq_lt_one_iff₀ (show 0 ≤ |x| * √2 by positivity), mul_pow |x|, sq_sqrt (by norm_num), sq_abs, mul_comm]
/-- Bolj natančno: ∑_{n≥1} (−1)ⁿ⁺¹/n = ln 2.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#ln-dva
besedilo: »vstaviti $x = 1$ in dobimo $\ln 2$.« -/
theorem ln_dva : V1 (fun n => (-1) ^ (n + 1) * 1 ^ n / (n : ℝ)) (log 2) := by
  (have k := ((Complex.continuous_re.tendsto _).comp (krog pi_pos (by linarith [pi_pos])).1).neg); rw [Complex.exp_pi_mul_I, show (1 : ℂ) - -1 = ((2 : ℝ) : ℂ) by norm_num, Complex.neg_re, Complex.log_ofReal_re, neg_neg] at k
  (refine v1_v0.mpr ?_; simp only [Nat.cast_zero, div_zero, zero_add]; refine k.congr fun N => ?_); simp only [Function.comp, Complex.re_sum, ← Finset.sum_neg_distrib]
  (refine Finset.sum_congr rfl fun n _ => ?_); rw [show (-1 : ℂ) ^ n / (n : ℂ) = (((-1) ^ n / n : ℝ) : ℂ) by push_cast; rfl, Complex.ofReal_re, pow_succ]; ring
/-- Preveri se 1: v skoku je vsota sredina leve in desne limite, (1 + 5)/2 = 3; napačne izbire 5, 1 in 5 − 1 = 4 niso sredina.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#kviz-skok
besedilo: »Po Dirichletovem izreku je vsota v skoku $\frac{1 + 5}{2} = 3\,\mathrm{V}$.« -/
theorem kviz_skok : ((1 : ℝ) + 5) / 2 = 3 ∧ (5 : ℝ) ≠ (1 + 5) / 2 ∧ (1 : ℝ) ≠ (1 + 5) / 2 ∧ (5 : ℝ) - 1 ≠ (1 + 5) / 2 := by norm_num
/-- pomozno -/ theorem e02 : |exp (-0.2) - 0.8187| < 0.00005 := by
  (have h : exp (-0.2) ^ 5 = (exp 1)⁻¹ := by rw [← exp_nat_mul, ← exp_neg]; norm_num); have a := exp_one_gt_d9
  have b := exp_one_lt_d9; have e0 := exp_pos (-0.2); have i1 : (exp 1)⁻¹ < 0.36788 := by rw [inv_lt_comm₀ (exp_pos _) (by norm_num)]; norm_num at a ⊢; linarith
  (have i2 : 0.367879 < (exp 1)⁻¹ := by rw [lt_inv_comm₀ (by norm_num) (exp_pos _)]; norm_num at b ⊢; linarith); rw [abs_lt]
  constructor
  · (by_contra hc; have := pow_le_pow_left₀ e0.le (show exp (-0.2) ≤ 0.81865 by linarith) 5); rw [h] at this; norm_num at this i2; linarith
  · (by_contra hc; have := pow_le_pow_left₀ (by norm_num) (show 0.81875 ≤ exp (-0.2) by linarith) 5); rw [h] at this; norm_num at this i1; linarith
/-- Preveri se 2: 1 − 0,2 + 0,2²/2 = 0,82 (približek), e^(−0,2) ≈ 0,8187.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#kviz-eksponentna
besedilo: »$e^{-0{,}2} \approx 1 - 0{,}2 + \frac{0{,}2^2}{2} = 0{,}82$. Natančna vrednost je $0{,}8187$.« -/
theorem kviz_eksponentna : (∑ n ∈ Finset.range 3, (-0.2 : ℝ) ^ n / n.factorial = 1 - 0.2 + 0.2 ^ 2 / 2) ∧ (1 : ℝ) - 0.2 + 0.2 ^ 2 / 2 = 0.82 ∧
    |exp (-0.2) - 0.8187| < 0.00005 := ⟨by norm_num [Finset.sum_range_succ, Nat.factorial], by norm_num, e02⟩
/-- Preveri se 2, napačna pot 0,80: prva dva člena 1 − 0,2 = 0,8, tretji prispeva še 0,2²/2 = 0,02 do prave 0,82.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#kviz-dva-clena
besedilo: »Vzel si samo dva člena, $1 - 0{,}2$. Tretji člen prispeva še $\frac{0{,}2^2}{2}$.« -/
theorem kviz_dva_clena : (1 : ℝ) - 0.2 = 0.80 ∧ (0.2 : ℝ) ^ 2 / 2 = 0.02 ∧ (0.80 : ℝ) + 0.02 = 0.82 ∧ (0.80 : ℝ) ≠ 0.82 := by norm_num
/-- Preveri se 2, napačna pot 1,22: x = 0,2 namesto −0,2 da 1,22 ≠ 0,82, delež bi rasel (večji od 1).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#kviz-predznak
besedilo: »Vstavil si $x = 0{,}2$ namesto $x = -0{,}2$; delež bi rasel.« -/
theorem kviz_predznak : (1 : ℝ) + 0.2 + 0.2 ^ 2 / 2 = 1.22 ∧ (1.22 : ℝ) ≠ 0.82 ∧ (1 : ℝ) < 1.22 ∧ 1 < exp 0.2 := ⟨by norm_num, by norm_num, by norm_num, one_lt_exp_iff.mpr (by norm_num)⟩
/-- pomozno -/ theorem ob2 : {x : ℝ | K1 fun n => (x - 3) ^ n / 2 ^ n} = Ioo 1 5 ∧ {x : ℝ | K1 fun n => (x - 3) ^ n / (n * 2 ^ n)} = Ico 1 5 ∧ {x : ℝ | K1 fun n => (x - 3) ^ n / ((n : ℝ) ^ 2 * 2 ^ n)} = Icc 1 5 := by
  have := obmA (a := 3) (ρ := 2) two_pos; norm_num at this; exact this
/-- Preveri se 4: ∑ (x−3)ⁿ/2ⁿ konvergira natanko na (1, 5); pri x = 1 so členi (−1)ⁿ in vrsta divergira.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#kviz-odprto
besedilo: »pri $x = 1$ dobimo $\sum(-1)^n$, ki divergira. Območje je $(1, 5)$.« -/
theorem kviz_odprto : (∀ n : ℕ, ((1 : ℝ) - 3) ^ n / 2 ^ n = (-1) ^ n) ∧ (¬ K1 fun n => (-1 : ℝ) ^ n) ∧ {x : ℝ | K1 fun n => (x - 3) ^ n / 2 ^ n} = Ioo 1 5 := by
  (refine ⟨fun n => by rw [← div_pow]; norm_num, fun h => ?_, ob2.1⟩); have := (obm (-1)).1.mp h; norm_num at this
/-- Preveri se 4: ∑ (x−3)ⁿ/(n²2ⁿ): pri x = 5 je vrsta ∑ 1/n², ki konvergira; območje je [1, 5] z obema krajiščema.
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#kviz-obe-krajisci
besedilo: »Pri $x = 5$ nastane $\sum\frac{1}{n^2}$, ki konvergira. Območje vsebuje obe krajišči.« -/
theorem kviz_obe_krajisci : (∀ n : ℕ, ((5 : ℝ) - 3) ^ n / ((n : ℝ) ^ 2 * 2 ^ n) = 1 / (n : ℝ) ^ 2) ∧ (K1 fun n => 1 / (n : ℝ) ^ 2) ∧ {x : ℝ | K1 fun n => (x - 3) ^ n / ((n : ℝ) ^ 2 * 2 ^ n)} = Icc 1 5 := by
  (refine ⟨fun n => ?_, hitri_weierstrass.2.1, ob2.2.2⟩); have : (2 : ℝ) ^ n ≠ 0 := by positivity
  rw [show (5 : ℝ) - 3 = 2 by norm_num, mul_comm, div_mul_eq_div_div, div_self this]
/-- Preveri se 4, pravilna izbira ∑ (x−3)ⁿ/(n2ⁿ): središče 3, polmer 2; pri x = 5 harmonična (divergira), pri x = 1 alternirajoča (konvergira); območje [1, 5).
trditev: UNI-ULFS-INTFOUR/potencne-in-fourierove-vrste#kviz-obmocje
besedilo: »Središče je $3$, polmer $2$. Pri $x = 5$ je vrsta harmonična (divergira), pri $x = 1$ alternirajoča harmonična (konvergira).« -/
theorem kviz_obmocje : (∀ n : ℕ, ((5 : ℝ) - 3) ^ n / (n * 2 ^ n) = 1 / n ∧ ((1 : ℝ) - 3) ^ n / (n * 2 ^ n) = (-1) ^ n / n) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧
    (K1 fun n => (-1) ^ n / (n : ℝ)) ∧ {x : ℝ | K1 fun n => (x - 3) ^ n / (n * 2 ^ n)} = Ico 1 5 ∧ (3 : ℝ) - 2 = 1 ∧ (3 : ℝ) + 2 = 5 := by
  (refine ⟨fun n => ?_, harm, (obm (-1)).2.1.mpr (by norm_num), ob2.2.1, by norm_num, by norm_num⟩); have h3 : (2 : ℝ) ^ n ≠ 0 := by positivity
  (rw [show ((1 : ℝ) - 3) = -1 * 2 by norm_num, mul_pow, show ((5 : ℝ) - 3) = 1 * 2 by norm_num, mul_pow, one_pow]); exact ⟨mul_div_mul_right _ _ h3, mul_div_mul_right _ _ h3⟩

end Evklid.Lekcije.UNI_ULFS_INTFOUR.PotencneInFourieroveVrste
