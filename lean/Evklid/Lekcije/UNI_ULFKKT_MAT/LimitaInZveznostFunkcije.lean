/-
vir: content/lessons/UNI-ULFKKT-MAT/limita-in-zveznost-funkcije.md
sha256: ec4ed1998066f5817d166008960043d57e996922875af3e829dbed71384a2b6d
Model: funkcije so ℝ → ℝ, definirane povsod (izraz z imenovalcem 0 ima v Leanu vrednost 0, zato je »ni definirana«
pri limiti brez pomena: limita vrednosti v točki ne uporablja, `vrednost_ni_pomembna`). Limite so zapisane z ε in δ
kot v lekciji (`Lim`, `LimL`, `LimR`, `LimInf`, `LimNegInf`) in povezane z Mathlibovim `Tendsto`. Enote so izpuščene.
Ni v Leanu: ploščinska primerjava v krogu kot risba (neenakosti so dokazane), »vse elementarne funkcije« kot razred,
razcep polinoma z oklepajem, ki gre proti 1 (Naloga 2, korak 4; posledica v koraku 5 je dokazana), ideja dokaza
Bolzanovega izreka z bisekcijo in splošna formula (b − a)/2ⁿ za dolžino intervala po n korakih (v Primeru 3 je uporabljena pri
štetju korakov), Naloga 1, korak 7 (številski preizkus blizu 0), definicije vrst nezveznosti (odpravljiva, skok, pol) in
vodoravne/navpične asimptote kot pojmi (dokazane so limite), opozorilo o 1/x na [−1, 1] (menja predznak, a ničle nima), odčitek
presečišča premice Lineweaver-Burk z osjo (dokazana je enačba premice), uporaba v stroki kot meritve (fazni prehodi, pH), grafi,
navodila in seznami za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.LimitaInZveznostFunkcije

open Filter Topology Set

/-- Limita funkcije f v točki a z ε in δ (definicija iz lekcije). -/
def Lim (f : ℝ → ℝ) (a L : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, 0 < |x - a| → |x - a| < δ → |f x - L| < ε

/-- Leva limita: gledamo samo a − δ < x < a. -/
def LimL (f : ℝ → ℝ) (a L : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, a - δ < x → x < a → |f x - L| < ε

/-- Desna limita: gledamo samo a < x < a + δ. -/
def LimR (f : ℝ → ℝ) (a L : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, a < x → x < a + δ → |f x - L| < ε

/-- Limita, ko gre x → ∞. -/
def LimInf (f : ℝ → ℝ) (L : ℝ) : Prop := ∀ ε > 0, ∃ M, ∀ x > M, |f x - L| < ε

/-- Limita, ko gre x → −∞. -/
def LimNegInf (f : ℝ → ℝ) (L : ℝ) : Prop := ∀ ε > 0, ∃ M, ∀ x < M, |f x - L| < ε

/-- `Lim` je Mathlibova limita po okolicah brez točke a.
pomozno -/
theorem lim_iff {f : ℝ → ℝ} {a L : ℝ} : Lim f a L ↔ Tendsto f (𝓝[≠] a) (𝓝 L) := by
  rw [Metric.tendsto_nhdsWithin_nhds]
  constructor
  · intro h ε hε
    obtain ⟨δ, hδ, h⟩ := h ε hε
    exact ⟨δ, hδ, fun x hx hd => h x (abs_pos.2 (sub_ne_zero.2 hx)) hd⟩
  · intro h ε hε
    obtain ⟨δ, hδ, h⟩ := h ε hε
    exact ⟨δ, hδ, fun x hx hd => h (sub_ne_zero.1 (abs_pos.1 hx)) hd⟩

/-- `LimL` je Mathlibova leva limita.
pomozno -/
theorem limL_iff {f : ℝ → ℝ} {a L : ℝ} : LimL f a L ↔ Tendsto f (𝓝[<] a) (𝓝 L) := by
  rw [Metric.tendsto_nhdsWithin_nhds]
  constructor
  · intro h ε hε
    obtain ⟨δ, hδ, h⟩ := h ε hε
    refine ⟨δ, hδ, fun x hx hd => h x ?_ hx⟩
    rw [Real.dist_eq, abs_lt] at hd; linarith
  · intro h ε hε
    obtain ⟨δ, hδ, h⟩ := h ε hε
    refine ⟨δ, hδ, fun x h1 h2 => h (show x ∈ Iio a from h2) ?_⟩
    rw [Real.dist_eq, abs_lt]; constructor <;> linarith

/-- `LimR` je Mathlibova desna limita.
pomozno -/
theorem limR_iff {f : ℝ → ℝ} {a L : ℝ} : LimR f a L ↔ Tendsto f (𝓝[>] a) (𝓝 L) := by
  rw [Metric.tendsto_nhdsWithin_nhds]
  constructor
  · intro h ε hε
    obtain ⟨δ, hδ, h⟩ := h ε hε
    refine ⟨δ, hδ, fun x hx hd => h x hx ?_⟩
    rw [Real.dist_eq, abs_lt] at hd; linarith
  · intro h ε hε
    obtain ⟨δ, hδ, h⟩ := h ε hε
    refine ⟨δ, hδ, fun x h1 h2 => h (show x ∈ Ioi a from h1) ?_⟩
    rw [Real.dist_eq, abs_lt]; constructor <;> linarith

/-- `LimInf` je Mathlibova limita v ∞.
pomozno -/
theorem limInf_iff {f : ℝ → ℝ} {L : ℝ} : LimInf f L ↔ Tendsto f atTop (𝓝 L) := by
  rw [Metric.tendsto_atTop]
  constructor
  · intro h ε hε
    obtain ⟨M, h⟩ := h ε hε
    exact ⟨M + 1, fun x hx => h x (by linarith)⟩
  · intro h ε hε
    obtain ⟨M, h⟩ := h ε hε
    exact ⟨M, fun x hx => h x (le_of_lt hx)⟩

/-- `LimNegInf` je Mathlibova limita v −∞.
pomozno -/
theorem limNegInf_iff {f : ℝ → ℝ} {L : ℝ} : LimNegInf f L ↔ Tendsto f atBot (𝓝 L) := by
  rw [Metric.tendsto_nhds]
  constructor
  · intro h ε hε
    obtain ⟨M, h⟩ := h ε hε
    exact (eventually_lt_atBot M).mono fun x hx => h x hx
  · intro h ε hε
    obtain ⟨M, h⟩ := eventually_atBot.1 (h ε hε)
    exact ⟨M, fun x hx => h x (le_of_lt hx)⟩

/-- Limita obstaja natanko tedaj, ko sta enostranski limiti enaki.
pomozno -/
theorem lim_iff_LR {f : ℝ → ℝ} {a L : ℝ} : Lim f a L ↔ LimL f a L ∧ LimR f a L := by
  rw [lim_iff, limL_iff, limR_iff, ← tendsto_sup, nhdsLT_sup_nhdsGT]

/-- Zveznost v točki z enostranskima limitama.
pomozno -/
theorem zvezna_iff_LR {f : ℝ → ℝ} {a : ℝ} : ContinuousAt f a ↔ LimL f a (f a) ∧ LimR f a (f a) := by
  rw [continuousAt_iff_continuous_left'_right', limL_iff, limR_iff]; rfl

/-- Leva limita je ena sama.
pomozno -/
theorem limL_enolicna {f : ℝ → ℝ} {a L K : ℝ} (h : LimL f a L) (k : LimL f a K) : L = K :=
  tendsto_nhds_unique (limL_iff.1 h) (limL_iff.1 k)

/-- Desna limita je ena sama.
pomozno -/
theorem limR_enolicna {f : ℝ → ℝ} {a L K : ℝ} (h : LimR f a L) (k : LimR f a K) : L = K :=
  tendsto_nhds_unique (limR_iff.1 h) (limR_iff.1 k)

/-- Limita kvocienta (f x − f 0)/x v 0 je odvod v 0.
pomozno -/
theorem naklon0 {f : ℝ → ℝ} {d : ℝ} (h : HasDerivAt f d 0) (h0 : f 0 = 0) :
    Tendsto (fun x => f x / x) (𝓝[≠] 0) (𝓝 d) := by
  have := hasDerivAt_iff_tendsto_slope.1 h
  refine this.congr fun x => ?_
  simp [slope_def_field, h0]

/-! ## Razlaga 1: limita -/

/-- Zakaj se tega učimo: (sin x)/x gre proti 1, ko gre x → 0.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#sinx-x-pri-nic
besedilo: »se pri majhnih $x$ vrednosti približujejo $1$« -/
theorem sinx_x : Lim (fun x => Real.sin x / x) 0 1 := by
  rw [lim_iff]
  exact naklon0 (by simpa using Real.hasDerivAt_sin 0) Real.sin_zero

/-- Limita se ne spremeni, če funkcijo v točki a poljubno spremenimo.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#vrednost-ni-pomembna
besedilo: »Vrednost $f(a)$ pri tem ni pomembna« -/
theorem vrednost_ni_pomembna (f : ℝ → ℝ) (a L v : ℝ) :
    Lim (Function.update f a v) a L ↔ Lim f a L := by
  rw [lim_iff, lim_iff]
  refine tendsto_congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  exact Function.update_of_ne hx _ _

/-- Definicija ε-δ se ujema z Mathlibovo limito po okolicah točke a brez a.
izpolnljivo: ročno – ekvivalenca brez predpostavk o f, a in L; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#definicija
besedilo: »Število $L$ je **limita** funkcije $f$ v točki $a$, če za vsak $\varepsilon > 0$ obstaja $\delta > 0$, da za vse $x$ z $0 < |x - a| < \delta$ velja $|f(x) - L| < \varepsilon$.« -/
theorem definicija (f : ℝ → ℝ) (a L : ℝ) :
    Tendsto f (𝓝[≠] a) (𝓝 L) ↔
      ∀ ε > 0, ∃ δ > 0, ∀ x, 0 < |x - a| ∧ |x - a| < δ → |f x - L| < ε := by
  rw [← lim_iff]
  simp only [Lim, and_imp]

/-- Primer: |(3x − 1) − 5| = 3|x − 2|; δ = ε/3 ustreza.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer-tri-x
besedilo: »Pokažimo $\lim_{x \to 2}(3x - 1) = 5$. Velja $|(3x - 1) - 5| = 3|x - 2|$. Za dani $\varepsilon$ izberemo $\delta = \frac{\varepsilon}{3}$; iz $0 < |x - 2| < \delta$ sledi $|(3x - 1) - 5| < 3\delta = \varepsilon$.« -/
theorem primer_tri_x : (∀ x : ℝ, |(3 * x - 1) - 5| = 3 * |x - 2|) ∧ Lim (fun x => 3 * x - 1) 2 5 ∧
    ∀ ε x : ℝ, 0 < ε → 0 < |x - 2| → |x - 2| < ε / 3 →
      |(3 * x - 1) - 5| < 3 * (ε / 3) ∧ 3 * (ε / 3) = ε := by
  have h (x : ℝ) : |(3 * x - 1) - 5| = 3 * |x - 2| := by
    rw [show (3 * x - 1) - 5 = 3 * (x - 2) by ring, abs_mul]; norm_num
  refine ⟨h, fun ε hε => ⟨ε / 3, by positivity, fun x _ hx => ?_⟩, fun ε x _ _ hx => ⟨?_, by ring⟩⟩
  · rw [h]; linarith
  · rw [h]; linarith

example := primer_tri_x.2.2 1 2.1 (by norm_num) (by norm_num) (by norm_num [abs_lt])

/-- Limita obstaja ⇔ obstajata enostranski limiti in sta enaki; |x|/x ima limiti −1 in 1, limite nima.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#leva-desna
besedilo: »Limita obstaja natanko tedaj, ko obstajata obe enostranski limiti in sta enaki. Primer: za $f(x) = \frac{|x|}{x}$ je leva limita v $0$ enaka $-1$, desna $1$, zato limita ne obstaja.« -/
theorem leva_desna :
    (∀ (f : ℝ → ℝ) (a : ℝ), (∃ L, Lim f a L) ↔ ∃ L K, LimL f a L ∧ LimR f a K ∧ L = K) ∧
    LimL (fun x => |x| / x) 0 (-1) ∧ LimR (fun x => |x| / x) 0 1 ∧
      ¬ ∃ L, Lim (fun x => |x| / x) 0 L := by
  have h1 : LimL (fun x => |x| / x) 0 (-1) := fun ε hε => ⟨1, one_pos, fun x _ hx => by
    simp only; rw [abs_of_neg hx, neg_div, div_self hx.ne]; simpa using hε⟩
  have h2 : LimR (fun x => |x| / x) 0 1 := fun ε hε => ⟨1, one_pos, fun x hx _ => by
    simp only; rw [abs_of_pos hx, div_self hx.ne']; simpa using hε⟩
  refine ⟨fun f a => ?_, h1, h2, ?_⟩
  · constructor
    · rintro ⟨L, h⟩
      exact ⟨L, L, (lim_iff_LR.1 h).1, (lim_iff_LR.1 h).2, rfl⟩
    · rintro ⟨L, K, h, k, rfl⟩
      exact ⟨L, lim_iff_LR.2 ⟨h, k⟩⟩
  · rintro ⟨L, h⟩
    have a := limL_enolicna h1 (lim_iff_LR.1 h).1
    have b := limR_enolicna h2 (lim_iff_LR.1 h).2
    linarith

/-- Limita v neskončnosti in neskončna limita (definiciji), 1/x → 0 (M = 1/ε) in 1/x → ∞ v 0 z desne.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#neskoncnost
besedilo: »$\lim_{x \to \infty} f(x) = L$, če za vsak $\varepsilon > 0$ obstaja $M$, da za vse $x > M$ velja $|f(x) - L| < \varepsilon$; $\lim_{x \to a} f(x) = \infty$, če za vsak $M$ obstaja $\delta > 0$, da za $0 < |x - a| < \delta$ velja $f(x) > M$. Tako je $\lim_{x \to \infty} \frac{1}{x} = 0$ (vzamemo $M = \frac{1}{\varepsilon}$), $\lim_{x \to 0^+} \frac{1}{x} = \infty$ pa pomeni, da vrednosti rastejo čez vse meje« -/
theorem neskoncnost :
    (∀ (f : ℝ → ℝ) (L : ℝ), Tendsto f atTop (𝓝 L) ↔ ∀ ε > 0, ∃ M, ∀ x > M, |f x - L| < ε) ∧
    (∀ (f : ℝ → ℝ) (a : ℝ), Tendsto f (𝓝[≠] a) atTop ↔
      ∀ M, ∃ δ > 0, ∀ x, 0 < |x - a| ∧ |x - a| < δ → f x > M) ∧
    LimInf (fun x => 1 / x) 0 ∧ (∀ ε > (0 : ℝ), ∀ x > 1 / ε, |1 / x - 0| < ε) ∧
    ∀ M : ℝ, ∃ δ > 0, ∀ x : ℝ, 0 < x ∧ x < δ → 1 / x > M := by
  have h : ∀ ε > (0 : ℝ), ∀ x > 1 / ε, |1 / x - 0| < ε := fun ε hε x hx => by
    have : 0 < x := lt_trans (by positivity) hx
    rw [sub_zero, abs_of_pos (by positivity)]
    exact (one_div_lt hε this).1 hx
  refine ⟨fun f L => limInf_iff.symm, fun f a => ?_, fun ε hε => ⟨1 / ε, h ε hε⟩, h, fun M => ?_⟩
  · rw [tendsto_atTop]
    constructor
    · intro k M
      obtain ⟨δ, hδ, k⟩ := Metric.mem_nhdsWithin_iff.1 (k (M + 1))
      refine ⟨δ, hδ, fun x hx => ?_⟩
      have : M + 1 ≤ f x := k ⟨hx.2, sub_ne_zero.1 (abs_pos.1 hx.1)⟩
      linarith
    · intro k M
      obtain ⟨δ, hδ, k⟩ := k M
      refine Metric.mem_nhdsWithin_iff.2 ⟨δ, hδ, fun x hx => ?_⟩
      exact (k x ⟨abs_pos.2 (sub_ne_zero.2 hx.2), hx.1⟩).le
  · refine ⟨1 / (|M| + 1), by positivity, fun x hx => ?_⟩
    have := (lt_one_div hx.1 (by positivity)).1 hx.2
    linarith [le_abs_self M]

example := neskoncnost.2.2.2.1 1 (by norm_num) 2 (by norm_num)

/-! ## Razlaga 2: pravila -/

/-- Limita vsote, razlike in produkta.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#pravilo-vsota-produkt
besedilo: »$\lim (f \pm g) = A \pm B$, $\lim (f \cdot g) = A \cdot B$,« -/
theorem pravilo_vsota_produkt {f g : ℝ → ℝ} {a A B : ℝ} (hf : Lim f a A) (hg : Lim g a B) :
    Lim (fun x => f x + g x) a (A + B) ∧ Lim (fun x => f x - g x) a (A - B) ∧
      Lim (fun x => f x * g x) a (A * B) := by
  rw [lim_iff] at hf hg
  exact ⟨lim_iff.2 (hf.add hg), lim_iff.2 (hf.sub hg), lim_iff.2 (hf.mul hg)⟩

example := pravilo_vsota_produkt sinx_x sinx_x

/-- Limita kvocienta, B ≠ 0.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#pravilo-kvocient
besedilo: »$\lim \frac{f}{g} = \frac{A}{B}$, če je $B \neq 0$,« -/
theorem pravilo_kvocient {f g : ℝ → ℝ} {a A B : ℝ} (hf : Lim f a A) (hg : Lim g a B) (hB : B ≠ 0) :
    Lim (fun x => f x / g x) a (A / B) :=
  lim_iff.2 ((lim_iff.1 hf).div (lim_iff.1 hg) hB)

example := pravilo_kvocient sinx_x sinx_x one_ne_zero

/-- Limita kompozituma z zvezno zunanjo funkcijo.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#pravilo-kompozitum
besedilo: »$\lim h(f(x)) = h(A)$, če je $h$ zvezna v $A$.« -/
theorem pravilo_kompozitum {f h : ℝ → ℝ} {a A : ℝ} (hf : Lim f a A) (hh : ContinuousAt h A) :
    Lim (fun x => h (f x)) a (h A) :=
  lim_iff.2 (hh.tendsto.comp (lim_iff.1 hf))

example := pravilo_kompozitum sinx_x (h := Real.exp) (Real.continuous_exp.continuousAt)

/-- Dokaz pravila za vsoto z δ = min(δ₁, δ₂).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#dokaz-vsote
besedilo: »Za dani $\varepsilon > 0$ obstajata $\delta_1$ in $\delta_2$, da je $|f(x) - A| < \frac{\varepsilon}{2}$ za $0 < |x - a| < \delta_1$ in $|g(x) - B| < \frac{\varepsilon}{2}$ za $0 < |x - a| < \delta_2$. Za $\delta = \min(\delta_1, \delta_2)$ po trikotniški neenakosti velja $|f(x) + g(x) - (A + B)| \le |f(x) - A| + |g(x) - B| < \varepsilon$.« -/
theorem dokaz_vsote {f g : ℝ → ℝ} {a A B : ℝ} (hf : Lim f a A) (hg : Lim g a B) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ₁ > 0, ∃ δ₂ > 0, (∀ x, 0 < |x - a| → |x - a| < δ₁ → |f x - A| < ε / 2) ∧
      (∀ x, 0 < |x - a| → |x - a| < δ₂ → |g x - B| < ε / 2) ∧
      ∀ x, 0 < |x - a| → |x - a| < min δ₁ δ₂ →
        |f x + g x - (A + B)| ≤ |f x - A| + |g x - B| ∧ |f x - A| + |g x - B| < ε := by
  obtain ⟨d, hd, h⟩ := hf (ε / 2) (by positivity)
  obtain ⟨e, he, k⟩ := hg (ε / 2) (by positivity)
  refine ⟨d, hd, e, he, h, k, fun x h0 hx => ⟨?_, ?_⟩⟩
  · rw [show f x + g x - (A + B) = (f x - A) + (g x - B) by ring]; exact abs_add_le _ _
  · have := h x h0 (lt_of_lt_of_le hx (min_le_left _ _))
    have := k x h0 (lt_of_lt_of_le hx (min_le_right _ _))
    linarith

example := dokaz_vsote sinx_x sinx_x one_pos

/-- Zvezna funkcija ima v točki limito f(a).
pomozno -/
theorem lim_zvezna {f : ℝ → ℝ} {a : ℝ} (h : ContinuousAt f a) : Lim f a (f a) :=
  lim_iff.2 (h.tendsto.mono_left nhdsWithin_le_nhds)

/-- Polinomi, racionalne, eksponentne, logaritemske in krožne funkcije: limita v točki območja je vrednost; x² + 1 → 5.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#limita-je-vrednost
besedilo: »Za polinome, racionalne, eksponentne, logaritemske in krožne funkcije je limita v točki iz definicijskega območja kar vrednost funkcije, ker so te funkcije zvezne (točka 4): $\lim_{x \to 2} (x^2 + 1) = 5$.« -/
theorem limita_je_vrednost : (∀ (p : Polynomial ℝ) (a : ℝ), Lim (fun x => p.eval x) a (p.eval a)) ∧
    (∀ (p q : Polynomial ℝ) (a : ℝ), q.eval a ≠ 0 → Lim (fun x => p.eval x / q.eval x) a (p.eval a / q.eval a)) ∧
    (∀ c a : ℝ, 0 < c → Lim (fun x => c ^ x) a (c ^ a)) ∧
    (∀ b a : ℝ, 0 < b → b ≠ 1 → 0 < a → Lim (Real.logb b) a (Real.logb b a)) ∧
    (∀ a, Lim Real.sin a (Real.sin a)) ∧ (∀ a, Lim Real.cos a (Real.cos a)) ∧
    (∀ a, Real.cos a ≠ 0 → Lim Real.tan a (Real.tan a)) ∧ (∀ a, Real.sin a ≠ 0 → Lim Real.cot a (Real.cot a)) ∧
    Lim (fun x => x ^ 2 + 1) 2 5 := by
  refine ⟨fun p a => lim_zvezna p.continuous.continuousAt,
    fun p q a h => lim_zvezna (f := fun x => p.eval x / q.eval x) (p.continuous.continuousAt.div q.continuous.continuousAt h),
    fun c a h => lim_zvezna (f := fun x => c ^ x) (Real.continuousAt_const_rpow h.ne'), fun b a _ _ ha => lim_zvezna ?_,
    fun a => lim_zvezna Real.continuous_sin.continuousAt, fun a => lim_zvezna Real.continuous_cos.continuousAt,
    fun a h => lim_zvezna (Real.continuousAt_tan.2 h), fun a h => lim_zvezna ?_, ?_⟩
  · unfold Real.logb
    exact (Real.continuousAt_log ha.ne').div_const _
  · rw [show Real.cot = fun x => Real.cos x / Real.sin x from funext Real.cot_eq_cos_div_sin]
    exact Real.continuous_cos.continuousAt.div Real.continuous_sin.continuousAt h
  · have h5 : Lim (fun x : ℝ => x ^ 2 + 1) 2 ((2 : ℝ) ^ 2 + 1) := lim_zvezna (by fun_prop)
    norm_num at h5; exact h5

example := limita_je_vrednost.2.1 1 1 0 (by simp)
example := limita_je_vrednost.2.2.1 2 1 two_pos
example := limita_je_vrednost.2.2.2.1 2 1 two_pos (by norm_num) one_pos
example := limita_je_vrednost.2.2.2.2.2.2.1 0 (by simp)
example := limita_je_vrednost.2.2.2.2.2.2.2.1 (Real.pi / 2) (by simp)

/-! ## Razlaga 3: nedoločeni izrazi -/

/-- x/x = 1 in x²/x = x za x ≠ 0; limiti sta 1 in 0.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#ista-oblika
besedilo: »Prvi je za $x \neq 0$ enak $1$, drugi enak $x$, zato gresta proti $1$ in $0$« -/
theorem ista_oblika : (∀ x : ℝ, x ≠ 0 → x / x = 1 ∧ x ^ 2 / x = x) ∧
    Lim (fun x => x / x) 0 1 ∧ Lim (fun x => x ^ 2 / x) 0 0 := by
  have h : ∀ x : ℝ, x ≠ 0 → x / x = 1 ∧ x ^ 2 / x = x := fun x hx => ⟨div_self hx, by field_simp⟩
  refine ⟨h, fun ε hε => ⟨1, one_pos, fun x h0 _ => ?_⟩, fun ε hε => ⟨ε, hε, fun x h0 hx => ?_⟩⟩
  · have : x ≠ 0 := by simpa using h0
    simp only [(h x this).1]; simpa using hε
  · have : x ≠ 0 := by simpa using h0
    simpa only [(h x this).2] using hx

example := ista_oblika.1 2 (by norm_num)

/-- Racionalizacija razlike korenov.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#racionalizacija
besedilo: »$\sqrt{u} - \sqrt{v} = \frac{u - v}{\sqrt{u} + \sqrt{v}}$.« -/
theorem racionalizacija {u v : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) (h : √u + √v ≠ 0) :
    √u - √v = (u - v) / (√u + √v) := by
  rw [eq_div_iff h]
  nlinarith [Real.mul_self_sqrt hu, Real.mul_self_sqrt hv]

example := racionalizacija (u := 4) (v := 1) (by norm_num) (by norm_num)
  (by have := Real.sqrt_pos.2 (show (0 : ℝ) < 4 by norm_num); positivity)

/-- (sin x)/x → 1 in (eˣ − 1)/x → 1 v točki 0.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#znani-limiti-sin-exp
besedilo: »$$\lim_{x \to 0} \frac{\sin x}{x} = 1, \quad \lim_{x \to 0} \frac{e^x - 1}{x} = 1,$$« -/
theorem znani_sin_exp : Lim (fun x => Real.sin x / x) 0 1 ∧ Lim (fun x => (Real.exp x - 1) / x) 0 1 := by
  refine ⟨sinx_x, lim_iff.2 (naklon0 ?_ (by simp))⟩
  simpa using (Real.hasDerivAt_exp 0).sub_const 1

/-- ln(1 + x)/x → 1 v 0 in (1 + 1/x)ˣ → e v ∞.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#znani-limiti-ln-e
besedilo: »$$\lim_{x \to 0} \frac{\ln(1 + x)}{x} = 1, \quad \lim_{x \to \infty}\left(1 + \frac{1}{x}\right)^x = e.$$« -/
theorem znani_ln_e : Lim (fun x => Real.log (1 + x) / x) 0 1 ∧
    LimInf (fun x => (1 + 1 / x) ^ x) (Real.exp 1) := by
  refine ⟨lim_iff.2 (naklon0 ?_ (by simp)), limInf_iff.2 (Real.tendsto_one_add_div_rpow_exp 1)⟩
  have h : HasDerivAt (fun x : ℝ => 1 + x) 1 0 := (hasDerivAt_id 0).const_add 1
  simpa using h.log (by norm_num)

/-- f^g = e^(g ln f), kjer je f > 0 (blizu a, razen morda v a); limita eksponenta E da limito e^E.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#potencna-oblika
besedilo: »zapišemo $f^g = e^{g \ln f}$ in izračunamo limito eksponenta« -/
theorem potencna_oblika {f g : ℝ → ℝ} {a E : ℝ} (hf : ∀ᶠ x in 𝓝[≠] a, 0 < f x)
    (h : Lim (fun x => g x * Real.log (f x)) a E) :
    (∀ x, 0 < f x → f x ^ g x = Real.exp (g x * Real.log (f x))) ∧ Lim (fun x => f x ^ g x) a (Real.exp E) := by
  have k : ∀ x, 0 < f x → f x ^ g x = Real.exp (g x * Real.log (f x)) := fun x hx => by
    rw [Real.rpow_def_of_pos hx, mul_comm]
  refine ⟨k, lim_iff.2 ?_⟩
  refine (lim_iff.1 (pravilo_kompozitum h Real.continuous_exp.continuousAt)).congr' ?_
  filter_upwards [hf] with x hx using (k x hx).symm

example := potencna_oblika (f := fun _ => 1) (g := fun x => x) (a := 0) (E := 0) (Eventually.of_forall fun _ => one_pos)
  (fun ε hε => ⟨1, one_pos, fun x _ _ => by simpa using hε⟩)

/-- |x sin(1/x)| je med −|x| in |x|, obe meji gresta proti 0.
pomozno -/
theorem sendvic_zgled : (∀ x : ℝ, -|x| ≤ x * Real.sin (1 / x) ∧ x * Real.sin (1 / x) ≤ |x|) ∧
    Lim (fun x => -|x|) 0 0 ∧ Lim (fun x => |x|) 0 0 := by
  refine ⟨fun x => abs_le.1 ?_, fun ε hε => ⟨ε, hε, fun x _ hx => by simpa using hx⟩,
    fun ε hε => ⟨ε, hε, fun x _ hx => by simpa using hx⟩⟩
  rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)

/-- Izrek o sendviču.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#sendvic
besedilo: »Naj za vse $x$ iz neke okolice točke $a$, razen morda za $x = a$, velja $g(x) \le f(x) \le h(x)$ in naj bo $\lim_{x \to a} g(x) = \lim_{x \to a} h(x) = L$. Tedaj je tudi $\lim_{x \to a} f(x) = L$.« -/
theorem sendvic {f g h : ℝ → ℝ} {a L r : ℝ} (hr : 0 < r)
    (H : ∀ x, 0 < |x - a| → |x - a| < r → g x ≤ f x ∧ f x ≤ h x) (hg : Lim g a L) (hh : Lim h a L) :
    Lim f a L := by
  intro ε hε
  obtain ⟨d, hd, k⟩ := hg ε hε
  obtain ⟨e, he, l⟩ := hh ε hε
  refine ⟨min r (min d e), by positivity, fun x h0 hx => ?_⟩
  simp only [lt_min_iff] at hx
  have h1 := abs_lt.1 (k x h0 hx.2.1)
  have h2 := abs_lt.1 (l x h0 hx.2.2)
  have h3 := H x h0 hx.1
  exact abs_lt.2 ⟨by linarith, by linarith⟩

example := sendvic (f := fun x => x * Real.sin (1 / x)) (g := fun x => -|x|) (h := fun x => |x|) (a := 0) (L := 0) one_pos
  (fun x _ _ => sendvic_zgled.1 x) sendvic_zgled.2.1 sendvic_zgled.2.2

/-- Dokaz sendviča (neenakosti veljajo v okolici a polmera r, razen morda v a): pri dovolj majhnem |x − a| > 0 je L − ε < g ≤ f ≤ h < L + ε.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#dokaz-sendvica
besedilo: »Za dani $\varepsilon > 0$ je pri dovolj majhnem $|x - a| > 0$ hkrati $L - \varepsilon < g(x)$ in $h(x) < L + \varepsilon$, torej $L - \varepsilon < f(x) < L + \varepsilon$.« -/
theorem dokaz_sendvica {f g h : ℝ → ℝ} {a L ε r : ℝ} (hε : 0 < ε) (hr : 0 < r)
    (H : ∀ x, 0 < |x - a| → |x - a| < r → g x ≤ f x ∧ f x ≤ h x) (hg : Lim g a L) (hh : Lim h a L) :
    ∃ δ > 0, ∀ x, 0 < |x - a| → |x - a| < δ →
      (L - ε < g x ∧ h x < L + ε) ∧ (L - ε < f x ∧ f x < L + ε) := by
  obtain ⟨d, hd, k⟩ := hg ε hε
  obtain ⟨e, he, l⟩ := hh ε hε
  refine ⟨min r (min d e), by positivity, fun x h0 hx => ?_⟩
  simp only [lt_min_iff] at hx
  have h1 := abs_lt.1 (k x h0 hx.2.1)
  have h2 := abs_lt.1 (l x h0 hx.2.2)
  have h3 := H x h0 hx.1
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

example := dokaz_sendvica (f := fun x => x * Real.sin (1 / x)) (g := fun x => -|x|) (h := fun x => |x|) (a := 0) (L := 0)
  one_pos one_pos (fun x _ _ => sendvic_zgled.1 x) sendvic_zgled.2.1 sendvic_zgled.2.2

/-- x·sin(1/x) → 0, ker je −|x| ≤ x sin(1/x) ≤ |x|.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#x-sin-ena-x
besedilo: »Tako dokažemo $\lim_{x \to 0} x \sin \frac{1}{x} = 0$, saj je $-|x| \le x \sin\frac{1}{x} \le |x|$.« -/
theorem x_sin : Lim (fun x => x * Real.sin (1 / x)) 0 0 ∧
    ∀ x : ℝ, -|x| ≤ x * Real.sin (1 / x) ∧ x * Real.sin (1 / x) ≤ |x| := by
  have h (x : ℝ) : |x * Real.sin (1 / x)| ≤ |x| := by
    rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)
  refine ⟨fun ε hε => ⟨ε, hε, fun x _ hx => ?_⟩, fun x => abs_le.1 (h x)⟩
  simp only [sub_zero] at *
  exact lt_of_le_of_lt (h x) hx

/-- Neenakosti za 0 < x < π/2, cos x → 1, sodost in limita 1 z obeh strani.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#dokaz-sinx-x
besedilo: »$\frac{\sin x}{2} \le \frac{x}{2} \le \frac{\tan x}{2}$. Delimo s $\frac{\sin x}{2} > 0$ in obrnemo: $\cos x \le \frac{\sin x}{x} \le 1$. Ker je kosinus zvezen, gre $\cos x \to 1$, in izrek o sendviču da limito $1$. Funkcija $\frac{\sin x}{x}$ je soda, zato enako velja za $x \to 0^-$« -/
theorem dokaz_sinx_x : (∀ x : ℝ, 0 < x → x < Real.pi / 2 →
      Real.sin x / 2 ≤ x / 2 ∧ x / 2 ≤ Real.tan x / 2 ∧ 0 < Real.sin x / 2 ∧
      Real.cos x ≤ Real.sin x / x ∧ Real.sin x / x ≤ 1) ∧
    Lim Real.cos 0 1 ∧ (∀ x : ℝ, Real.sin (-x) / (-x) = Real.sin x / x) ∧
    LimR (fun x => Real.sin x / x) 0 1 ∧ LimL (fun x => Real.sin x / x) 0 1 := by
  refine ⟨fun x h0 h1 => ?_, by simpa using lim_zvezna (Real.continuous_cos.continuousAt (x := 0)),
    fun x => by rw [Real.sin_neg, neg_div_neg_eq], (lim_iff_LR.1 sinx_x).2, (lim_iff_LR.1 sinx_x).1⟩
  have a := Real.sin_le h0.le
  have b := Real.le_tan h0.le h1
  have c : 0 < Real.cos x := Real.cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have d : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith [Real.pi_pos])
  refine ⟨by linarith, by linarith, by linarith, ?_, (div_le_one h0).2 a⟩
  rw [Real.tan_eq_sin_div_cos, le_div_iff₀ c] at b
  rw [le_div_iff₀ h0]; linarith

example := dokaz_sinx_x.1 1 one_pos (by linarith [Real.pi_gt_three])

/-! ## Razlaga 4: zveznost -/

/-- Funkcija je zvezna v a natanko tedaj, ko je limita v a enaka f(a).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#zveznost
besedilo: »$$\lim_{x \to a} f(x) = f(a).$$« -/
theorem zveznost (f : ℝ → ℝ) (a : ℝ) : ContinuousAt f a ↔ Lim f a (f a) := by
  rw [lim_iff_LR, zvezna_iff_LR]

/-- Zveznost v točki a ∈ D z ε in δ.
izpolnljivo: ročno – ekvivalenca brez predpostavk o f, a in L; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#zveznost-eps-delta
besedilo: »$f$ je zvezna v $a$, če za vsak $\varepsilon > 0$ obstaja $\delta > 0$, da za vse $x \in D_f$ z $|x - a| < \delta$ velja $|f(x) - f(a)| < \varepsilon$« -/
theorem zveznost_eps_delta (f : ℝ → ℝ) (D : Set ℝ) (a : ℝ) : ContinuousWithinAt f D a ↔
    ∀ ε > 0, ∃ δ > 0, ∀ x ∈ D, |x - a| < δ → |f x - f a| < ε := by
  rw [Metric.continuousWithinAt_iff]; rfl

/-- Vsota, razlika, produkt, kvocient in kompozitum zveznih funkcij.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#racun-z-zveznimi
besedilo: »Če sta $f$ in $g$ zvezni v $a$, so v $a$ zvezne $f \pm g$, $f \cdot g$ in $\frac{f}{g}$ (slednja, če je $g(a) \neq 0$); če je $f$ zvezna v $a$ in $h$ zvezna v $f(a)$, je kompozitum $h \circ f$ zvezen v $a$.« -/
theorem racun_z_zveznimi {f g h : ℝ → ℝ} {a : ℝ} (hf : ContinuousAt f a) (hg : ContinuousAt g a)
    (hh : ContinuousAt h (f a)) :
    ContinuousAt (fun x => f x + g x) a ∧ ContinuousAt (fun x => f x - g x) a ∧
    ContinuousAt (fun x => f x * g x) a ∧ (g a ≠ 0 → ContinuousAt (fun x => f x / g x) a) ∧
    ContinuousAt (h ∘ f) a :=
  ⟨hf.add hg, hf.sub hg, hf.mul hg, fun k => hf.div hg k, hh.comp hf⟩

example := (racun_z_zveznimi (f := Real.exp) (g := Real.exp) (h := Real.exp) (a := 0)
  Real.continuous_exp.continuousAt Real.continuous_exp.continuousAt Real.continuous_exp.continuousAt).2.2.2.1
  (Real.exp_ne_zero 0)

/-! ## Razlaga 5: zaprti interval -/

/-- Zvezna funkcija na [a, b] je omejena.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#omejenost
besedilo: »**Omejenost:** obstaja $M$, da je $|f(x)| \le M$ za vse $x \in [a, b]$.« -/
theorem omejenost {f : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) :
    ∃ M, ∀ x ∈ Icc a b, |f x| ≤ M := by
  obtain ⟨M, h⟩ := isCompact_Icc.exists_bound_of_continuousOn hf
  exact ⟨M, h⟩

example := omejenost (a := 0) (b := 1) Real.continuous_exp.continuousOn

/-- Weierstrassov izrek.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#weierstrass
besedilo: »**Weierstrassov izrek:** obstajata $x_m, x_M \in [a, b]$, da je $f(x_m) \le f(x) \le f(x_M)$ za vse $x \in [a, b]$; $f$ torej doseže najmanjšo in največjo vrednost.« -/
theorem weierstrass {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    ∃ m ∈ Icc a b, ∃ M ∈ Icc a b, ∀ x ∈ Icc a b, f m ≤ f x ∧ f x ≤ f M := by
  obtain ⟨m, hm, h⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 hab) hf
  obtain ⟨M, hM, k⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 hab) hf
  exact ⟨m, hm, M, hM, fun x hx => ⟨h hx, k hx⟩⟩

example := weierstrass (a := 0) (b := 1) zero_le_one Real.continuous_exp.continuousOn

/-- Izrek o vmesni vrednosti.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#vmesna-vrednost
besedilo: »**Izrek o vmesni vrednosti:** za vsak $d$ med $f(a)$ in $f(b)$ obstaja $c \in [a, b]$ z $f(c) = d$.« -/
theorem vmesna_vrednost {f : ℝ → ℝ} {a b d : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hd : d ∈ uIcc (f a) (f b)) : ∃ c ∈ Icc a b, f c = d := by
  have := intermediate_value_uIcc (a := a) (b := b) (f := f) (by rwa [uIcc_of_le hab])
  obtain ⟨c, hc, h⟩ := this hd
  exact ⟨c, by rwa [uIcc_of_le hab] at hc, h⟩

example := vmesna_vrednost (d := Real.exp 0) (a := 0) (b := 1) zero_le_one
  Real.continuous_exp.continuousOn left_mem_uIcc

/-- Bolzanov izrek.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#bolzano
besedilo: »**Bolzanov izrek:** če je $f(a) \cdot f(b) < 0$, obstaja $c \in (a, b)$ z $f(c) = 0$.« -/
theorem bolzano {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b))
    (h : f a * f b < 0) : ∃ c ∈ Ioo a b, f c = 0 := by
  have h0 : (0 : ℝ) ∈ uIcc (f a) (f b) := by
    rcases mul_neg_iff.1 h with h | h
    · exact mem_uIcc.2 (Or.inr ⟨h.2.le, h.1.le⟩)
    · exact mem_uIcc.2 (Or.inl ⟨h.1.le, h.2.le⟩)
  obtain ⟨c, hc, k⟩ := vmesna_vrednost hab.le hf h0
  refine ⟨c, ⟨lt_of_le_of_ne hc.1 ?_, lt_of_le_of_ne hc.2 ?_⟩, k⟩
  · rintro rfl; simp [k] at h
  · rintro rfl; simp [k] at h

example := bolzano (f := fun x => x) (a := -1) (b := 1) (by norm_num) continuousOn_id (by norm_num)

/-- Izrek o vmesni vrednosti iz Bolzanovega izreka za g = f − d (d strogo med f(a) in f(b); če je d = f(a) ali d = f(b), je c = a oziroma c = b).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#vmesna-iz-bolzana
besedilo: »Če je $d = f(a)$ ali $d = f(b)$, je trditev očitna. Sicer je $g(x) = f(x) - d$ zvezna na $[a, b]$ in $g(a) \cdot g(b) < 0$, ker $d$ leži strogo med $f(a)$ in $f(b)$. Po Bolzanovem izreku obstaja $c$ z $g(c) = 0$, torej $f(c) = d$.« -/
theorem vmesna_iz_bolzana {f : ℝ → ℝ} {a b d : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) :
    (d = f a ∨ d = f b → ∃ c ∈ Icc a b, f c = d) ∧
    ((f a < d ∧ d < f b) ∨ (f b < d ∧ d < f a) →
      ContinuousOn (fun x => f x - d) (Icc a b) ∧ (f a - d) * (f b - d) < 0 ∧ ∃ c ∈ Ioo a b, f c - d = 0 ∧ f c = d) := by
  constructor
  · rintro (h | h)
    · exact ⟨a, left_mem_Icc.2 hab.le, h.symm⟩
    · exact ⟨b, right_mem_Icc.2 hab.le, h.symm⟩
  · intro hd
    have k : ContinuousOn (fun x => f x - d) (Icc a b) := hf.sub continuousOn_const
    have n : (f a - d) * (f b - d) < 0 := by
      rcases hd with h | h
      · exact mul_neg_of_neg_of_pos (by linarith) (by linarith)
      · exact mul_neg_of_pos_of_neg (by linarith) (by linarith)
    obtain ⟨c, hc, e⟩ := bolzano hab k n
    exact ⟨k, n, c, hc, e, by linarith⟩

example := (vmesna_iz_bolzana (f := fun x => x ^ 2) (a := 0) (b := 2) (d := 2) two_pos (by fun_prop)).2
  (Or.inl (by norm_num))

/-- Zaloga vrednosti zvezne funkcije na [a, b] je zaprt interval [min, max].
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#zaloga-vrednosti
besedilo: »zaloga vrednosti zvezne funkcije na $[a, b]$ je zaprt interval $[f(x_m), f(x_M)]$.« -/
theorem zaloga_vrednosti {f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    ∃ m ∈ Icc a b, ∃ M ∈ Icc a b, (∀ x ∈ Icc a b, f m ≤ f x ∧ f x ≤ f M) ∧
      f '' Icc a b = Icc (f m) (f M) := by
  obtain ⟨m, hm, M, hM, h⟩ := weierstrass hab hf
  refine ⟨m, hm, M, hM, h, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩; exact h x hx
  · intro d hd
    have hs : uIcc m M ⊆ Icc a b := uIcc_subset_Icc hm hM
    obtain ⟨c, hc, k⟩ := intermediate_value_uIcc (hf.mono hs) (Icc_subset_uIcc hd)
    exact ⟨c, hs hc, k⟩

example := zaloga_vrednosti (a := 0) (b := 1) zero_le_one Real.continuous_exp.continuousOn

/-- 1/x je na (0, 1] zvezna in neomejena; x na (0, 1) nima najmanjše ne največje vrednosti.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#pogoji-so-nujni
besedilo: »Funkcija $\frac{1}{x}$ je na $(0, 1]$ zvezna, a ni omejena (interval ni zaprt). Funkcija $f(x) = x$ na $(0, 1)$ ne doseže ne najmanjše ne največje vrednosti« -/
theorem pogoji_so_nujni : ContinuousOn (fun x : ℝ => 1 / x) (Ioc 0 1) ∧
    (¬ ∃ M, ∀ x ∈ Ioc (0 : ℝ) 1, |1 / x| ≤ M) ∧
    (¬ ∃ m ∈ Ioo (0 : ℝ) 1, ∀ x ∈ Ioo (0 : ℝ) 1, m ≤ x) ∧
    ¬ ∃ m ∈ Ioo (0 : ℝ) 1, ∀ x ∈ Ioo (0 : ℝ) 1, x ≤ m := by
  refine ⟨continuousOn_const.div continuousOn_id fun x hx => hx.1.ne', ?_, ?_, ?_⟩
  · rintro ⟨M, h⟩
    have hp : 0 < |M| + 1 := by positivity
    have := h (1 / (|M| + 1)) ⟨by positivity, by rw [div_le_one hp]; linarith [abs_nonneg M]⟩
    rw [one_div_one_div, abs_of_pos hp] at this
    linarith [le_abs_self M]
  · rintro ⟨m, hm, h⟩
    linarith [h (m / 2) ⟨by linarith [hm.1], by linarith [hm.1, hm.2]⟩, hm.1]
  · rintro ⟨m, hm, h⟩
    linarith [h ((m + 1) / 2) ⟨by linarith [hm.1], by linarith [hm.2]⟩, hm.2]

/-! ## Primer 1 -/

/-- Če sta p(a) = q(a) = 0, okrajšamo (x − a) in vstavimo a.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#okrajsava-faktorja
besedilo: »Pri $\frac{0}{0}$ za racionalno funkcijo števec in imenovalec razstavimo in okrajšamo skupni faktor $(x - a)$. Nato vstavimo $x = a$.« -/
theorem okrajsava_faktorja (p q : Polynomial ℝ) (a : ℝ) (hq : q.eval a ≠ 0) :
    ((Polynomial.X - Polynomial.C a) * p).eval a = 0 ∧ ((Polynomial.X - Polynomial.C a) * q).eval a = 0 ∧
    Lim (fun x => ((Polynomial.X - Polynomial.C a) * p).eval x / ((Polynomial.X - Polynomial.C a) * q).eval x)
      a (p.eval a / q.eval a) := by
  refine ⟨by simp, by simp, lim_iff.2 ?_⟩
  have h : ContinuousAt (fun x => p.eval x / q.eval x) a :=
    p.continuous.continuousAt.div q.continuous.continuousAt hq
  refine (lim_iff.1 (lim_zvezna h)).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  have : x - a ≠ 0 := sub_ne_zero.2 hx
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  rw [mul_div_mul_left _ _ this]

example := okrajsava_faktorja 1 1 0 (by simp)

/-- Vstavljanje x = 3 da 0 v števcu in imenovalcu.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer1-vstavimo
besedilo: »Vstavimo $x = 3$: števec $9 - 9 = 0$, imenovalec $9 - 3 - 6 = 0$« -/
theorem primer1_vstavimo : (3 : ℝ) ^ 2 - 9 = 9 - 9 ∧ (9 : ℝ) - 9 = 0 ∧
    (3 : ℝ) ^ 2 - 3 - 6 = 9 - 3 - 6 ∧ (9 : ℝ) - 3 - 6 = 0 := by norm_num

/-- Razcepa števca in imenovalca.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer1-razcep
besedilo: »Razstavimo: $x^2 - 9 = (x - 3)(x + 3)$ in $x^2 - x - 6 = (x - 3)(x + 2)$.« -/
theorem primer1_razcep (x : ℝ) : x ^ 2 - 9 = (x - 3) * (x + 3) ∧ x ^ 2 - x - 6 = (x - 3) * (x + 2) := by
  constructor <;> ring

/-- Za x ≠ 3 je f(x) = (x + 3)/(x + 2).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer1-krajsanje
besedilo: »Za $x \neq 3$ okrajšamo: $f(x) = \dfrac{x + 3}{x + 2}$.« -/
theorem primer1_krajsanje {x : ℝ} (hx : x ≠ 3) :
    (x ^ 2 - 9) / (x ^ 2 - x - 6) = (x + 3) / (x + 2) := by
  rw [(primer1_razcep x).1, (primer1_razcep x).2, mul_div_mul_left _ _ (sub_ne_zero.2 hx)]

example := primer1_krajsanje (x := 4) (by norm_num)

/-- (x + 3)/(x + 2) je zvezna v 3 z vrednostjo 6/5 = 1,2.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer1-zveznost
besedilo: »Ta funkcija je zvezna v $3$, zato je limita $\dfrac{3 + 3}{3 + 2} = \dfrac{6}{5} = 1{,}2$.« -/
theorem primer1_zveznost : ContinuousAt (fun x : ℝ => (x + 3) / (x + 2)) 3 ∧
    Lim (fun x => (x ^ 2 - 9) / (x ^ 2 - x - 6)) 3 ((3 + 3) / (3 + 2)) ∧
    ((3 : ℝ) + 3) / (3 + 2) = 6 / 5 ∧ (6 : ℝ) / 5 = 1.2 := by
  have h : ContinuousAt (fun x : ℝ => (x + 3) / (x + 2)) 3 :=
    ContinuousAt.div (by fun_prop) (by fun_prop) (by norm_num)
  refine ⟨h, lim_iff.2 ((lim_iff.1 (lim_zvezna h)).congr' ?_), by norm_num, by norm_num⟩
  filter_upwards [self_mem_nhdsWithin] with x hx
  exact (primer1_krajsanje hx).symm

/-- Limita je 6/5 = 1,2; s to vrednostjo v 3 postane funkcija v 3 zvezna (odpravljiva nezveznost).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer1-odgovor
besedilo: »Odgovor: limita je enaka $\frac{6}{5} = 1{,}2$. Funkcija ima v $x = 3$ odpravljivo nezveznost.« -/
theorem primer1_odgovor : Lim (fun x => (x ^ 2 - 9) / (x ^ 2 - x - 6)) 3 (6 / 5) ∧ (6 : ℝ) / 5 = 1.2 ∧
    ContinuousAt (Function.update (fun x : ℝ => (x ^ 2 - 9) / (x ^ 2 - x - 6)) 3 (6 / 5)) 3 := by
  have h := primer1_zveznost.2.1
  rw [primer1_zveznost.2.2.1] at h
  refine ⟨h, by norm_num, ?_⟩
  rw [zveznost, Function.update_self, vrednost_ni_pomembna]; exact h

/-! ## Primer 2 -/

/-- Funkcija iz Primera 2. -/
noncomputable def f2 (a x : ℝ) : ℝ := if x < 0 then (Real.exp (2 * x) - 1) / x else x ^ 2 + a

/-- Zveznost v 0 z enostranskima limitama in znana limita (eᵘ − 1)/u → 1.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer2-pogoj
besedilo: »$f$ je zvezna v $0$, če je $\lim_{x \to 0^-} f(x) = \lim_{x \to 0^+} f(x) = f(0)$. Znana limita: $\lim_{u \to 0} \dfrac{e^u - 1}{u} = 1$.« -/
theorem primer2_pogoj (f : ℝ → ℝ) :
    (ContinuousAt f 0 ↔ LimL f 0 (f 0) ∧ LimR f 0 (f 0)) ∧ Lim (fun u => (Real.exp u - 1) / u) 0 1 :=
  ⟨zvezna_iff_LR, znani_sin_exp.2⟩

/-- Zunaj točke 0 je f zvezna.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer2-zunaj-nicle
besedilo: »Za $x < 0$ in za $x > 0$ je $f$ elementarna funkcija, ki je tam definirana, zato je tam zvezna« -/
theorem primer2_zunaj (a : ℝ) {x : ℝ} (hx : x ≠ 0) : ContinuousAt (f2 a) x := by
  rcases lt_or_gt_of_ne hx with h | h
  · have k : ContinuousAt (fun x : ℝ => (Real.exp (2 * x) - 1) / x) x :=
      ContinuousAt.div (by fun_prop) (by fun_prop) hx
    refine k.congr ?_
    filter_upwards [Iio_mem_nhds h] with y hy
    simp [f2, show y < 0 from hy]
  · have k : ContinuousAt (fun x : ℝ => x ^ 2 + a) x := by fun_prop
    refine k.congr ?_
    filter_upwards [Ioi_mem_nhds h] with y hy
    simp [f2, not_lt.2 (show (0 : ℝ) < y from hy).le]

example := primer2_zunaj 2 (x := 1) (by norm_num)

/-- Leva limita: 2·(e²ˣ − 1)/(2x) → 2.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer2-leva
besedilo: »Leva limita: $\dfrac{e^{2x} - 1}{x} = 2 \cdot \dfrac{e^{2x} - 1}{2x}$. Z $u = 2x \to 0$ dobimo $\lim_{x \to 0^-} f(x) = 2 \cdot 1 = 2$.« -/
theorem primer2_leva (a : ℝ) : (∀ x : ℝ, (Real.exp (2 * x) - 1) / x = 2 * ((Real.exp (2 * x) - 1) / (2 * x))) ∧
    LimL (f2 a) 0 (2 * 1) ∧ (2 : ℝ) * 1 = 2 := by
  have e (x : ℝ) : (Real.exp (2 * x) - 1) / x = 2 * ((Real.exp (2 * x) - 1) / (2 * x)) := by
    rcases eq_or_ne x 0 with rfl | h
    · simp
    · field_simp
  refine ⟨e, ?_, by norm_num⟩
  have d : HasDerivAt (fun x : ℝ => Real.exp (2 * x) - 1) (2 * 1) 0 := by
    have := (((hasDerivAt_id (0 : ℝ)).const_mul 2).exp).sub_const 1
    simpa using this
  have := (naklon0 d (by simp)).mono_left (nhdsWithin_mono (0 : ℝ) (s := Iio 0) (t := {0}ᶜ) (fun x hx => ne_of_lt hx))
  rw [limL_iff]
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  simp [f2, show x < 0 from hx]

/-- Desna limita in vrednost v 0 sta a.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer2-desna
besedilo: »Desna limita in vrednost: $\lim_{x \to 0^+} (x^2 + a) = a = f(0)$.« -/
theorem primer2_desna (a : ℝ) : LimR (f2 a) 0 a ∧ a = f2 a 0 := by
  refine ⟨limR_iff.2 ?_, by simp [f2]⟩
  have h : ContinuousAt (fun x : ℝ => x ^ 2 + a) 0 := by fun_prop
  have h' : Tendsto (fun x : ℝ => x ^ 2 + a) (𝓝[>] 0) (𝓝 a) := by
    simpa using h.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  refine h'.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  simp [f2, not_lt.2 (show (0 : ℝ) < x from hx).le]

/-- f je zvezna v 0 natanko tedaj, ko je a = 2.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer2-pogoj-a
besedilo: »Pogoj za zveznost: $a = 2$.« -/
theorem primer2_a (a : ℝ) : ContinuousAt (f2 a) 0 ↔ a = 2 := by
  have l := (primer2_leva a).2.1
  have r := (primer2_desna a).1
  rw [zvezna_iff_LR, ← (primer2_desna a).2]
  constructor
  · intro h; have := limL_enolicna l h.1; linarith
  · rintro rfl; exact ⟨by simpa using l, r⟩

/-- f je zvezna na ℝ natanko za a = 2; za drug a sta enostranski limiti različni (skok).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer2-odgovor
besedilo: »Odgovor: za $a = 2$ je funkcija zvezna na vsem $\mathbb{R}$; za vsak drug $a$ ima v $0$ skok.« -/
theorem primer2_odgovor (a : ℝ) : (Continuous (f2 a) ↔ a = 2) ∧
    (a ≠ 2 → ∃ L K, LimL (f2 a) 0 L ∧ LimR (f2 a) 0 K ∧ L ≠ K) := by
  refine ⟨⟨fun h => (primer2_a a).1 h.continuousAt, fun h => continuous_iff_continuousAt.2 fun x => ?_⟩,
    fun h => ⟨2, a, by simpa using (primer2_leva a).2.1, (primer2_desna a).1, h.symm⟩⟩
  rcases eq_or_ne x 0 with rfl | hx
  · exact (primer2_a a).2 h
  · exact primer2_zunaj a hx

example := (primer2_odgovor 3).2 (by norm_num)

/-! ## Primer 3 -/

/-- Funkcija iz Primera 3: f(x) = x³ + x − 1. -/
def f3 (x : ℝ) : ℝ := x ^ 3 + x - 1

/-- f3 je zvezna.
pomozno -/
theorem f3_zvezna : Continuous f3 := by unfold f3; fun_prop

/-- Bolzanov izrek (ponovitev).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#bolzano-formula
besedilo: »Bolzanov izrek: $f$ zvezna na $[a, b]$ in $f(a) f(b) < 0 \Rightarrow$ obstaja $c \in (a, b)$ z $f(c) = 0$« -/
theorem bolzano_formula (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) :
    ContinuousOn f (Icc a b) ∧ f a * f b < 0 → ∃ c ∈ Ioo a b, f c = 0 :=
  fun h => bolzano hab h.1 h.2

example := bolzano_formula f3 0 1 one_pos ⟨f3_zvezna.continuousOn, by norm_num [f3]⟩

/-- Zveznost, vrednosti v krajiščih in ničla v (0, 1).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer3-obstoj
besedilo: »$f$ je polinom, torej zvezna. $f(0) = -1 < 0$ in $f(1) = 1 + 1 - 1 = 1 > 0$. Po Bolzanovem izreku obstaja ničla v $(0, 1)$.« -/
theorem primer3_obstoj : Continuous f3 ∧ f3 0 = -1 ∧ (-1 : ℝ) < 0 ∧ f3 1 = 1 + 1 - 1 ∧ (1 : ℝ) + 1 - 1 = 1 ∧
    (1 : ℝ) > 0 ∧ ∃ c ∈ Ioo (0 : ℝ) 1, f3 c = 0 := by
  refine ⟨f3_zvezna, by norm_num [f3], by norm_num, by norm_num [f3], by norm_num, by norm_num, ?_⟩
  exact bolzano one_pos f3_zvezna.continuousOn (by norm_num [f3])

/-- Prvi korak bisekcije.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer3-korak1
besedilo: »Prvi korak: $m = 0{,}5$, $f(0{,}5) = 0{,}125 + 0{,}5 - 1 = -0{,}375 < 0$. Ničla je v $(0{,}5;\ 1)$.« -/
theorem primer3_korak1 : ((0 : ℝ) + 1) / 2 = 0.5 ∧ f3 0.5 = 0.125 + 0.5 - 1 ∧ (0.125 : ℝ) + 0.5 - 1 = -0.375 ∧
    (-0.375 : ℝ) < 0 ∧ ∃ c ∈ Ioo (0.5 : ℝ) 1, f3 c = 0 := by
  refine ⟨by norm_num, by norm_num [f3], by norm_num, by norm_num, ?_⟩
  exact bolzano (by norm_num) f3_zvezna.continuousOn (by norm_num [f3])

/-- Drugi korak bisekcije.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer3-korak2
besedilo: »Drugi korak: $m = 0{,}75$, $f(0{,}75) = 0{,}421875 + 0{,}75 - 1 = 0{,}171875 > 0$. Ničla je v $(0{,}5;\ 0{,}75)$.« -/
theorem primer3_korak2 : ((0.5 : ℝ) + 1) / 2 = 0.75 ∧ f3 0.75 = 0.421875 + 0.75 - 1 ∧
    (0.421875 : ℝ) + 0.75 - 1 = 0.171875 ∧ (0.171875 : ℝ) > 0 ∧ ∃ c ∈ Ioo (0.5 : ℝ) 0.75, f3 c = 0 := by
  refine ⟨by norm_num, by norm_num [f3], by norm_num, by norm_num, ?_⟩
  exact bolzano (by norm_num) f3_zvezna.continuousOn (by norm_num [f3])

/-- Tretji korak bisekcije; interval dolžine 0,125.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer3-korak3
besedilo: »Tretji korak: $m = 0{,}625$, $f(0{,}625) = 0{,}244140625 + 0{,}625 - 1 \approx -0{,}1309 < 0$. Ničla je v $(0{,}625;\ 0{,}75)$, ki ima dolžino $0{,}125$.« -/
theorem primer3_korak3 : ((0.5 : ℝ) + 0.75) / 2 = 0.625 ∧ f3 0.625 = 0.244140625 + 0.625 - 1 ∧
    |f3 0.625 - (-0.1309)| < 0.00005 ∧ f3 0.625 < 0 ∧ (∃ c ∈ Ioo (0.625 : ℝ) 0.75, f3 c = 0) ∧
    (0.75 : ℝ) - 0.625 = 0.125 := by
  refine ⟨by norm_num, by norm_num [f3], by norm_num [f3, abs_lt], by norm_num [f3], ?_, by norm_num⟩
  exact bolzano (by norm_num) f3_zvezna.continuousOn (by norm_num [f3])

/-- Stroga monotonost in največ ena ničla.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer3-enolicnost
besedilo: »Enoličnost: iz $x_1 < x_2$ sledi $x_1^3 < x_2^3$ in zato $f(x_1) < f(x_2)$; $f$ je strogo naraščajoča na vsem $\mathbb{R}$ in ima največ eno ničlo.« -/
theorem primer3_enolicnost : (∀ x₁ x₂ : ℝ, x₁ < x₂ → x₁ ^ 3 < x₂ ^ 3 ∧ f3 x₁ < f3 x₂) ∧ StrictMono f3 ∧
    ¬ ∃ x y, x ≠ y ∧ f3 x = 0 ∧ f3 y = 0 := by
  have h : ∀ x₁ x₂ : ℝ, x₁ < x₂ → x₁ ^ 3 < x₂ ^ 3 ∧ f3 x₁ < f3 x₂ := fun x y hxy => by
    have := (Odd.strictMono_pow (R := ℝ) (show Odd 3 by decide)) hxy
    exact ⟨this, by unfold f3; simp only at this; linarith⟩
  have m : StrictMono f3 := fun x y hxy => (h x y hxy).2
  exact ⟨h, m, fun ⟨x, y, hxy, hx, hy⟩ => hxy (m.injective (hx.trans hy.symm))⟩

example := primer3_enolicnost.1 0 1 one_pos


/-- 1/2ⁿ ≤ 10⁻³ ⇔ 2ⁿ ≥ 1000 ⇔ n ≥ log₂ 1000 ≈ 9,97; najmanjši n je 10.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer3-koraki
besedilo: »Število korakov: zahtevamo $\frac{1 - 0}{2^n} \le 10^{-3}$, torej $2^n \ge 1000$ oziroma $n \ge \log_2 1000 \approx 9{,}97$. Ker je $2^9 = 512 < 1000 \le 1024 = 2^{10}$, je najmanjši $n = 10$.« -/
theorem primer3_koraki : (∀ n : ℕ, ((1 : ℝ) - 0) / 2 ^ n ≤ 10⁻¹ ^ 3 ↔ (2 : ℝ) ^ n ≥ 1000) ∧
    (∀ n : ℕ, (2 : ℝ) ^ n ≥ 1000 ↔ (n : ℝ) ≥ Real.logb 2 1000) ∧ |Real.logb 2 1000 - 9.97| < 0.005 ∧
    2 ^ 9 = 512 ∧ 512 < 1000 ∧ 1000 ≤ 1024 ∧ 1024 = 2 ^ 10 ∧
    IsLeast {n : ℕ | ((1 : ℝ) - 0) / 2 ^ n ≤ 10⁻¹ ^ 3} 10 := by
  refine ⟨fun n => ?_, fun n => ?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · rw [div_le_iff₀ (by positivity)]
    constructor <;> intro h <;> norm_num at * <;> linarith
  · rw [ge_iff_le, ge_iff_le, Real.logb_le_iff_le_rpow (by norm_num) (by norm_num), Real.rpow_natCast]
  · have a1 : (9.965 : ℝ) < Real.logb 2 1000 := by
      rw [Real.lt_logb_iff_rpow_lt (by norm_num) (by norm_num)]
      refine lt_of_pow_lt_pow_left₀ 200 (by norm_num) ?_
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num),
        show (9.965 : ℝ) * (200 : ℕ) = (1993 : ℕ) by norm_num, Real.rpow_natCast]
      set_option exponentiation.threshold 3000 in norm_num
    have a2 : Real.logb 2 1000 < (9.975 : ℝ) := by
      rw [Real.logb_lt_iff_lt_rpow (by norm_num) (by norm_num)]
      refine lt_of_pow_lt_pow_left₀ 200 (by positivity) ?_
      rw [← Real.rpow_natCast (_ ^ _), ← Real.rpow_mul (by norm_num),
        show (9.975 : ℝ) * (200 : ℕ) = (1995 : ℕ) by norm_num, Real.rpow_natCast]
      set_option exponentiation.threshold 3000 in norm_num
    rw [abs_lt]; constructor <;> linarith
  · norm_num
  · intro n hn
    by_contra h
    have h9 : n ≤ 9 := by omega
    have : (2 : ℝ) ^ n ≤ 2 ^ 9 := pow_le_pow_right₀ (by norm_num) h9
    rw [mem_ofPred_eq, div_le_iff₀ (by positivity)] at hn
    norm_num at *; linarith

/-! ## Pogoste napake in povzetek -/

/-- (1 + 1/x)ˣ → e in e ≠ 1.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#napaka-ena-na-neskoncno
besedilo: »$\lim_{x \to \infty} (1 + \frac{1}{x})^x = e$, ne $1$« -/
theorem napaka_e : LimInf (fun x => (1 + 1 / x) ^ x) (Real.exp 1) ∧ Real.exp 1 ≠ 1 :=
  ⟨znani_ln_e.2, by simp⟩

/-- (sin x)/x → 1 v 0, v neskončnosti pa → 0.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#sinx-x-v-neskoncnosti
besedilo: »Znana limita $1$ velja za $x \to 0$. Za $x \to \infty$ je $\lim \frac{\sin x}{x} = 0$ (izrek o sendviču).« -/
theorem sinx_x_inf : Lim (fun x => Real.sin x / x) 0 1 ∧ LimInf (fun x => Real.sin x / x) 0 := by
  refine ⟨sinx_x, fun ε hε => ⟨1 / ε, fun x hx => ?_⟩⟩
  have h0 : 0 < x := lt_trans (by positivity) hx
  rw [sub_zero, abs_div, abs_of_pos h0, div_lt_iff₀ h0]
  have := (div_lt_iff₀ hε).1 hx
  linarith [Real.abs_sin_le_one x]

/-- Če sta leva in desna limita enaki, limita obstaja.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#povzetek-enostranski
besedilo: »Limita obstaja, če sta leva in desna limita enaki.« -/
theorem povzetek_enostranski {f : ℝ → ℝ} {a L K : ℝ} (hl : LimL f a L) (hr : LimR f a K) (h : L = K) :
    Lim f a L := lim_iff_LR.2 ⟨hl, h ▸ hr⟩

example := povzetek_enostranski (hl := (lim_iff_LR.1 sinx_x).1) (hr := (lim_iff_LR.1 sinx_x).2) (h := rfl)

/-- Zveznost v a (povzetek).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#povzetek-zveznost
besedilo: »$f$ je zvezna v $a$, če je $\lim_{x \to a} f(x) = f(a)$« -/
theorem povzetek_zveznost {f : ℝ → ℝ} {a : ℝ} (h : Lim f a (f a)) : ContinuousAt f a := (zveznost f a).2 h

example := povzetek_zveznost (lim_zvezna (Real.continuous_exp.continuousAt (x := 0)))

/-! ## Za izpit, Naloga 1 -/

/-- Funkcija iz Naloge 1. -/
noncomputable def f4 (a b x : ℝ) : ℝ :=
  if x < 0 then (1 - Real.cos (2 * x)) / x ^ 2 else if x = 0 then a else (√(x + 4) - 2) / (b * x)

/-- f je zunaj 0 zvezna, v 0 pa natanko, ko sta enostranski limiti enaki f(0) = a.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga1-zunaj-nicle
besedilo: »Za $x < 0$ in za $x > 0$ je $f$ kvocient zveznih funkcij z neničelnim imenovalcem, zato je tam zvezna. Preveriti moramo le $0$: potrebno je $\lim_{x \to 0^-} f(x) = \lim_{x \to 0^+} f(x) = f(0) = a$.« -/
theorem naloga1_zunaj (a : ℝ) {b : ℝ} (hb : b ≠ 0) : (∀ x, x ≠ 0 → ContinuousAt (f4 a b) x) ∧ f4 a b 0 = a ∧
    (ContinuousAt (f4 a b) 0 ↔ LimL (f4 a b) 0 a ∧ LimR (f4 a b) 0 a) := by
  have h0 : f4 a b 0 = a := by simp [f4]
  refine ⟨fun x hx => ?_, h0, by rw [zvezna_iff_LR, h0]⟩
  rcases lt_or_gt_of_ne hx with h | h
  · have k : ContinuousAt (fun x : ℝ => (1 - Real.cos (2 * x)) / x ^ 2) x :=
      ContinuousAt.div (by fun_prop) (by fun_prop) (pow_ne_zero 2 hx)
    refine k.congr ?_
    filter_upwards [Iio_mem_nhds h] with y hy
    simp [f4, show y < 0 from hy]
  · have k : ContinuousAt (fun x : ℝ => (√(x + 4) - 2) / (b * x)) x :=
      ContinuousAt.div (by fun_prop) (by fun_prop) (mul_ne_zero hb hx)
    refine k.congr ?_
    filter_upwards [Ioi_mem_nhds h] with y hy
    have hy : 0 < y := hy
    simp [f4, not_lt.2 hy.le, hy.ne']

example := (naloga1_zunaj 2 (b := 1) one_ne_zero).1 1 one_ne_zero

/-- Leva limita: 1 − cos 2x = 2 sin² x, zato f(x) → 2.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga1-leva
besedilo: »$1 - \cos 2x = 2\sin^2 x$, je $f(x) = 2\left(\frac{\sin x}{x}\right)^2 \to 2 \cdot 1^2 = 2$ (znana limita in zveznost kvadrata).« -/
theorem naloga1_leva (a b : ℝ) : (∀ x, 1 - Real.cos (2 * x) = 2 * Real.sin x ^ 2) ∧
    (∀ x < 0, f4 a b x = 2 * (Real.sin x / x) ^ 2) ∧ LimL (f4 a b) 0 (2 * 1 ^ 2) ∧ (2 : ℝ) * 1 ^ 2 = 2 := by
  have h (x : ℝ) : 1 - Real.cos (2 * x) = 2 * Real.sin x ^ 2 := by
    rw [Real.cos_two_mul]; linarith [Real.sin_sq_add_cos_sq x]
  have k (x : ℝ) (hx : x < 0) : f4 a b x = 2 * (Real.sin x / x) ^ 2 := by
    simp only [f4, ite_eq_left hx, h, div_pow]; ring
  refine ⟨h, k, limL_iff.2 ?_, by norm_num⟩
  have := ((limL_iff.1 (lim_iff_LR.1 sinx_x).1).pow 2).const_mul 2
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  exact (k x hx).symm

example := (naloga1_leva 2 1).2.1 (-1) (by norm_num)

/-- Racionalizacija razlike √(x + 4) − 2 za x > 0.
pomozno -/
theorem naloga1_rac {b x : ℝ} (hb : b ≠ 0) (hx : 0 < x) :
    (√(x + 4) - 2) / (b * x) = ((x + 4) - 4) / (b * x * (√(x + 4) + 2)) ∧
    ((x + 4) - 4) / (b * x * (√(x + 4) + 2)) = 1 / (b * (√(x + 4) + 2)) := by
  have hs := Real.sqrt_nonneg (x + 4)
  have h2 : √(x + 4) + 2 ≠ 0 := by positivity
  have hq := Real.mul_self_sqrt (show 0 ≤ x + 4 by linarith)
  have hx' := hx.ne'
  constructor
  · rw [div_eq_div_iff (by positivity) (by positivity)]
    linear_combination (b * x) * hq
  · rw [div_eq_div_iff (by positivity) (by positivity)]
    ring

/-- Desna limita funkcije f4 v 0.
pomozno -/
theorem naloga1_desna_lim (a : ℝ) {b : ℝ} (hb : b ≠ 0) : LimR (f4 a b) 0 (1 / (4 * b)) := by
  have hs : √((0 : ℝ) + 4) = 2 := by
    rw [show (0 : ℝ) + 4 = 2 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have h : ContinuousAt (fun x : ℝ => 1 / (b * (√(x + 4) + 2))) 0 :=
    ContinuousAt.div (by fun_prop) (by fun_prop) (by rw [hs]; exact mul_ne_zero hb (by norm_num))
  have h' := h.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  rw [hs, show 1 / (b * (2 + 2)) = 1 / (4 * b) by ring_nf] at h'
  refine limR_iff.2 (h'.congr' ?_)
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hx : 0 < x := hx
  simp only [f4, ite_eq_right (not_lt.2 hx.le), ite_eq_right hx.ne']
  rw [(naloga1_rac hb hx).1, (naloga1_rac hb hx).2]

/-- Desna limita z racionalizacijo: 1/(4b).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga1-desna
besedilo: »Racionaliziramo: $\dfrac{\sqrt{x + 4} - 2}{bx} = \dfrac{(x + 4) - 4}{bx\left(\sqrt{x + 4} + 2\right)} = \dfrac{1}{b\left(\sqrt{x + 4} + 2\right)} \to \dfrac{1}{4b}$.« -/
theorem naloga1_desna (a : ℝ) {b : ℝ} (hb : b ≠ 0) : (∀ x, 0 < x →
      f4 a b x = (√(x + 4) - 2) / (b * x) ∧
      (√(x + 4) - 2) / (b * x) = ((x + 4) - 4) / (b * x * (√(x + 4) + 2)) ∧
      ((x + 4) - 4) / (b * x * (√(x + 4) + 2)) = 1 / (b * (√(x + 4) + 2))) ∧
    LimR (f4 a b) 0 (1 / (4 * b)) :=
  ⟨fun x hx => ⟨by simp [f4, not_lt.2 hx.le, hx.ne'], naloga1_rac hb hx⟩, naloga1_desna_lim a hb⟩

example := (naloga1_desna 2 (b := 1) one_ne_zero).1 1 one_pos

/-- Zveznost v 0 ⇔ a = 2 in 1/(4b) = 2 ⇔ a = 2 in b = 1/8.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga1-parametra
besedilo: »Pogoja za zveznost: $a = 2$ in $\frac{1}{4b} = 2$, torej $b = \frac{1}{8}$.« -/
theorem naloga1_parametra (a : ℝ) {b : ℝ} (hb : b ≠ 0) :
    (ContinuousAt (f4 a b) 0 ↔ a = 2 ∧ 1 / (4 * b) = 2) ∧ (1 / (4 * b) = 2 ↔ b = 1 / 8) := by
  have l := (naloga1_leva a b).2.2.1
  have r := naloga1_desna_lim a hb
  constructor
  · rw [(naloga1_zunaj a hb).2.2]
    constructor
    · rintro ⟨h, k⟩
      have h1 := limL_enolicna l h
      have h2 := limR_enolicna r k
      constructor <;> linarith
    · rintro ⟨rfl, h⟩
      exact ⟨by simpa using l, h ▸ r⟩
  · rw [div_eq_iff (by simpa using hb)]
    constructor <;> intro h <;> linarith

example := naloga1_parametra 2 (b := 1 / 8) (by norm_num)

/-- Vrednost f4 za x > 0 pri b = 1/8.
pomozno -/
theorem f4_poz {x : ℝ} (hx : 0 < x) : f4 2 (1 / 8) x = 8 / (√(x + 4) + 2) := by
  have h := (naloga1_desna 2 (b := 1 / 8) (by norm_num)).1 x hx
  rw [h.1, h.2.1, h.2.2]
  have := Real.sqrt_nonneg (x + 4)
  field_simp

/-- Vrednost f4 za x < 0.
pomozno -/
theorem f4_neg {x : ℝ} (hx : x < 0) : f4 2 (1 / 8) x = (1 - Real.cos (2 * x)) / x ^ 2 := by
  simp [f4, hx]

/-- Za x > 0 je f(x) = 8/(√(x+4)+2) → 0; imenovalec raste čez vse meje.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga1-plus-neskoncno
besedilo: »$x \to \infty$: $f(x) = \dfrac{8}{\sqrt{x + 4} + 2} \to 0$, ker imenovalec raste čez vse meje.« -/
theorem naloga1_plus : (∀ x > 0, f4 2 (1 / 8) x = 8 / (√(x + 4) + 2)) ∧ LimInf (f4 2 (1 / 8)) 0 ∧
    Tendsto (fun x : ℝ => √(x + 4) + 2) atTop atTop := by
  have t : Tendsto (fun x : ℝ => √(x + 4) + 2) atTop atTop :=
    tendsto_atTop_add_const_right _ _
      (Real.tendsto_sqrt_atTop.comp (tendsto_atTop_add_const_right _ _ tendsto_id))
  refine ⟨fun x hx => f4_poz hx, limInf_iff.2 ?_, t⟩
  refine (t.const_div_atTop 8).congr' ?_
  filter_upwards [eventually_gt_atTop 0] with x hx
  exact (f4_poz hx).symm

example := naloga1_plus.1 1 one_pos

/-- 0 ≤ 1 − cos 2x ≤ 2, zato 0 ≤ f(x) ≤ 2/x² in f(x) → 0, ko gre x → −∞.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga1-minus-neskoncno
besedilo: »$x \to -\infty$: ker je $0 \le 1 - \cos 2x \le 2$, je $0 \le f(x) \le \frac{2}{x^2}$; ker gre $\frac{2}{x^2} \to 0$, po izreku o sendviču $f(x) \to 0$.« -/
theorem naloga1_minus : (∀ x : ℝ, 0 ≤ 1 - Real.cos (2 * x) ∧ 1 - Real.cos (2 * x) ≤ 2) ∧
    (∀ x < 0, 0 ≤ f4 2 (1 / 8) x ∧ f4 2 (1 / 8) x ≤ 2 / x ^ 2) ∧ LimNegInf (fun x => 2 / x ^ 2) 0 ∧
    LimNegInf (f4 2 (1 / 8)) 0 := by
  have h (x : ℝ) : 0 ≤ 1 - Real.cos (2 * x) ∧ 1 - Real.cos (2 * x) ≤ 2 :=
    ⟨by linarith [Real.cos_le_one (2 * x)], by linarith [Real.neg_one_le_cos (2 * x)]⟩
  have k : ∀ x < 0, 0 ≤ f4 2 (1 / 8) x ∧ f4 2 (1 / 8) x ≤ 2 / x ^ 2 := fun x hx => by
    rw [f4_neg hx]
    exact ⟨div_nonneg (h x).1 (sq_nonneg x), div_le_div_of_nonneg_right (h x).2 (sq_nonneg x)⟩
  have t : Tendsto (fun x : ℝ => 2 / x ^ 2) atBot (𝓝 0) := by
    refine Tendsto.const_div_atTop ?_ 2
    exact (tendsto_pow_atTop (α := ℝ) two_ne_zero).comp tendsto_abs_atBot_atTop |>.congr fun x => by simp
  refine ⟨h, k, limNegInf_iff.2 t, limNegInf_iff.2 ?_⟩
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds t ?_ ?_
  · filter_upwards [eventually_lt_atBot 0] with x hx using (k x hx).1
  · filter_upwards [eventually_lt_atBot 0] with x hx using (k x hx).2

example := naloga1_minus.2.1 (-1) (by norm_num)

/-- Zveznost na ℝ ⇔ a = 2, b = 1/8; limiti v ±∞ sta 0 (vodoravna asimptota y = 0).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga1-odgovor
besedilo: »$a = 2$ in $b = \frac{1}{8}$; tedaj sta obe limiti v neskončnosti enaki $0$, zato je $y = 0$ vodoravna asimptota na obeh straneh« -/
theorem naloga1_odgovor : (∀ a b : ℝ, b ≠ 0 → (Continuous (f4 a b) ↔ a = 2 ∧ b = 1 / 8)) ∧
    LimInf (f4 2 (1 / 8)) 0 ∧ LimNegInf (f4 2 (1 / 8)) 0 := by
  refine ⟨fun a b hb => ?_, naloga1_plus.2.1, naloga1_minus.2.2.2⟩
  have h := naloga1_parametra a hb
  rw [← h.2, ← h.1]
  refine ⟨fun k => k.continuousAt, fun k => continuous_iff_continuousAt.2 fun x => ?_⟩
  rcases eq_or_ne x 0 with rfl | hx
  · exact k
  · exact (naloga1_zunaj a hb).1 x hx

example := naloga1_odgovor.1 2 (1 / 8) (by norm_num)

/-! ## Naloga 2 -/

/-- Bolzanov izrek z vsemi pogoji.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga2-bolzano
besedilo: »naj bo $f$ zvezna na zaprtem intervalu $[a, b]$ in $f(a) \cdot f(b) < 0$. Tedaj obstaja $c \in (a, b)$ z $f(c) = 0$.« -/
theorem naloga2_bolzano {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b))
    (h : f a * f b < 0) : ∃ c ∈ Ioo a b, f c = 0 := bolzano hab hf h

example := naloga2_bolzano (f := f3) one_pos f3_zvezna.continuousOn (by norm_num [f3])

/-- Protiprimer iz Naloge 2: f(0) = −1 in f(x) = 1 sicer. -/
noncomputable def skok (x : ℝ) : ℝ := if x = 0 then -1 else 1

/-- Na (0, 1) zvezna, produkt v krajiščih −1, ničle ni.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga2-protiprimer
besedilo: »Naj bo $f(0) = -1$ in $f(x) = 1$ za $0 < x \le 1$. Funkcija je na $(0, 1)$ konstantna, torej zvezna, in $f(0) \cdot f(1) = -1 < 0$, ničle pa nima« -/
theorem naloga2_protiprimer : skok 0 = -1 ∧ (∀ x ∈ Ioc (0 : ℝ) 1, skok x = 1) ∧ ContinuousOn skok (Ioo 0 1) ∧
    skok 0 * skok 1 = -1 ∧ (-1 : ℝ) < 0 ∧ ¬ ∃ c ∈ Icc (0 : ℝ) 1, skok c = 0 := by
  have h : ∀ x ∈ Ioc (0 : ℝ) 1, skok x = 1 := fun x hx => by simp [skok, hx.1.ne']
  refine ⟨by simp [skok], h, ?_, by norm_num [skok], by norm_num, ?_⟩
  · exact (continuousOn_const (c := (1 : ℝ))).congr fun x hx => h x ⟨hx.1, hx.2.le⟩
  · rintro ⟨c, _, hc⟩
    unfold skok at hc; split_ifs at hc <;> norm_num at hc

example := naloga2_protiprimer.2.1 1 (by norm_num)

/-- −p ima vodilni koeficient −aₙ in iste ničle kot p.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga2-minus-p
besedilo: »brez škode $a_n > 0$ (sicer obravnavamo $-p$, ki ima iste ničle)« -/
theorem naloga2_minus_p (p : Polynomial ℝ) : (-p).leadingCoeff = -p.leadingCoeff ∧
    (-p).natDegree = p.natDegree ∧ ∀ x, (-p).eval x = 0 ↔ p.eval x = 0 :=
  ⟨Polynomial.leadingCoeff_neg p, Polynomial.natDegree_neg p, fun x => by simp⟩

/-- Polinom lihe stopnje s pozitivnim vodilnim koeficientom gre proti ±∞ v ±∞.
pomozno -/
theorem lih_polinom_limiti {p : Polynomial ℝ} (hn : Odd p.natDegree) (ha : 0 < p.leadingCoeff) :
    Tendsto (fun x => p.eval x) atTop atTop ∧ Tendsto (fun x => p.eval (-x)) atTop atBot := by
  have hd : 0 < p.degree := Polynomial.natDegree_pos_iff_degree_pos.1 hn.pos
  refine ⟨p.tendsto_atTop_of_leadingCoeff_nonneg hd ha.le, ?_⟩
  have hd2 : 0 < (p.comp (-Polynomial.X)).degree := by
    rw [← Polynomial.natDegree_pos_iff_degree_pos, Polynomial.natDegree_comp]
    simpa using hn.pos
  have hl : (p.comp (-Polynomial.X)).leadingCoeff ≤ 0 := by
    rw [Polynomial.leadingCoeff_comp (by simp)]
    simp only [Polynomial.leadingCoeff_neg, Polynomial.leadingCoeff_X, hn.neg_one_pow]
    linarith
  simpa using (p.comp (-Polynomial.X)).tendsto_atBot_of_leadingCoeff_nonpos hd2 hl

/-- xⁿ → ±∞ za lih n in p(M) > 0, p(−M) < 0 za dovolj velik M.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga2-krajisci
besedilo: »gre $x^n \to \infty$ za $x \to \infty$ in $x^n \to -\infty$ za $x \to -\infty$. Za dovolj velik $M > 0$ je oklepaj pri $\pm M$ pozitiven, zato je $p(M) > 0$ in $p(-M) < 0$.« -/
theorem naloga2_krajisci {p : Polynomial ℝ} (hn : Odd p.natDegree) (ha : 0 < p.leadingCoeff) :
    Tendsto (fun x : ℝ => x ^ p.natDegree) atTop atTop ∧ Tendsto (fun x : ℝ => x ^ p.natDegree) atBot atBot ∧
    ∃ M > 0, p.eval M > 0 ∧ p.eval (-M) < 0 := by
  refine ⟨tendsto_pow_atTop hn.pos.ne', ?_, ?_⟩
  · have := tendsto_neg_atTop_atBot.comp ((tendsto_pow_atTop (α := ℝ) hn.pos.ne').comp tendsto_neg_atBot_atTop)
    refine this.congr fun x => ?_
    simp [hn.neg_pow]
  obtain ⟨h1, h2⟩ := lih_polinom_limiti hn ha
  obtain ⟨M, hM⟩ := ((eventually_gt_atTop 0).and
    ((h1.eventually_gt_atTop 0).and (h2.eventually_lt_atBot 0))).exists
  exact ⟨M, hM.1, hM.2.1, hM.2.2⟩

example := naloga2_krajisci (p := Polynomial.X) (by simp) (by simp)

/-- Polinom je na [−M, M] zvezen, zato ima ničlo.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga2-nicla
besedilo: »Polinom je zvezen na $[-M, M]$ in $p(-M) \cdot p(M) < 0$, zato po Bolzanovem izreku obstaja $c \in (-M, M)$ s $p(c) = 0$.« -/
theorem naloga2_nicla {p : Polynomial ℝ} {M : ℝ} (hM : 0 < M) (h1 : 0 < p.eval M) (h2 : p.eval (-M) < 0) :
    ContinuousOn (fun x => p.eval x) (Icc (-M) M) ∧ p.eval (-M) * p.eval M < 0 ∧
      ∃ c ∈ Ioo (-M) M, p.eval c = 0 := by
  have h := mul_neg_of_neg_of_pos h2 h1
  exact ⟨p.continuous.continuousOn, h, bolzano (by linarith) p.continuous.continuousOn h⟩

example := naloga2_nicla (p := Polynomial.X) one_pos (by simp) (by simp)

/-- Vsak polinom lihe stopnje ima realno ničlo; x² + 1 je nima.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga2-odgovor
besedilo: »polinom lihe stopnje ima vsaj eno realno ničlo (za sode stopnje to ne velja, npr. $x^2 + 1$).« -/
theorem naloga2_odgovor : (∀ p : Polynomial ℝ, Odd p.natDegree → ∃ c, p.eval c = 0) ∧
    ¬ ∃ x : ℝ, x ^ 2 + 1 = 0 := by
  refine ⟨fun p hn => ?_, fun ⟨x, hx⟩ => by nlinarith [sq_nonneg x]⟩
  have key : ∀ q : Polynomial ℝ, Odd q.natDegree → 0 < q.leadingCoeff → ∃ c, q.eval c = 0 := fun q h a => by
    obtain ⟨M, hM, h1, h2⟩ := (naloga2_krajisci h a).2.2
    obtain ⟨c, _, hc⟩ := (naloga2_nicla hM h1 h2).2.2
    exact ⟨c, hc⟩
  have h0 : p.leadingCoeff ≠ 0 := by
    intro h; rw [Polynomial.leadingCoeff_eq_zero] at h; subst h; simp at hn
  rcases lt_or_gt_of_ne h0 with h | h
  · obtain ⟨c, hc⟩ := key (-p) (by rwa [Polynomial.natDegree_neg]) (by
      rw [Polynomial.leadingCoeff_neg]; linarith)
    exact ⟨c, by simpa using hc⟩
  · exact key p hn h

example := naloga2_odgovor.1 Polynomial.X (by simp)

/-! ## Naloga 3 -/

/-- |x² − 9| = |x − 3|·|x + 3|.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga3-razcep
besedilo: »Ocenjujemo $|x^2 - 9| = |x - 3| \cdot |x + 3|$.« -/
theorem naloga3_razcep (x : ℝ) : |x ^ 2 - 9| = |x - 3| * |x + 3| := by
  rw [← abs_mul]; congr 1; ring

/-- Iz |x − 3| < 1 sledi 2 < x < 4 in |x + 3| < 7.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga3-omejitev
besedilo: »iz $|x - 3| < 1$ sledi $2 < x < 4$ in zato $|x + 3| < 7$.« -/
theorem naloga3_omejitev {x : ℝ} (h : |x - 3| < 1) : 2 < x ∧ x < 4 ∧ |x + 3| < 7 := by
  rw [abs_lt] at h
  exact ⟨by linarith, by linarith, abs_lt.2 ⟨by linarith, by linarith⟩⟩

example := naloga3_omejitev (x := 3) (by norm_num)

/-- Pri 0 < |x − 3| < 1 je |x² − 9| < 7|x − 3|.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga3-ocena
besedilo: »$|x^2 - 9| < 7|x - 3|$« -/
theorem naloga3_ocena {x : ℝ} (h0 : 0 < |x - 3|) (h : |x - 3| < 1) : |x ^ 2 - 9| < 7 * |x - 3| := by
  rw [naloga3_razcep, mul_comm]
  exact mul_lt_mul_of_pos_right (naloga3_omejitev h).2.2 h0

example := naloga3_ocena (x := 3.5) (by norm_num) (by norm_num [abs_lt])

/-- δ = min(1, ε/7) zadošča, zato je limita 9.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga3-dokaz
besedilo: »Če je $0 < |x - 3| < \delta$, velja $|x^2 - 9| < 7\delta \le \varepsilon$. S tem je limita dokazana. $\square$« -/
theorem naloga3_dokaz : (∀ ε > 0, ∀ δ, δ = min 1 (ε / 7) → ∀ x : ℝ, 0 < |x - 3| → |x - 3| < δ →
    |x ^ 2 - 9| < 7 * δ ∧ 7 * δ ≤ ε) ∧ Lim (fun x => x ^ 2) 3 9 := by
  have h : ∀ ε > 0, ∀ δ, δ = min 1 (ε / 7) → ∀ x : ℝ, 0 < |x - 3| → |x - 3| < δ →
      |x ^ 2 - 9| < 7 * δ ∧ 7 * δ ≤ ε := by
    rintro ε hε δ rfl x h0 hx
    have h1 := naloga3_ocena h0 (lt_of_lt_of_le hx (min_le_left _ _))
    have h2 := min_le_right 1 (ε / 7)
    constructor <;> linarith
  exact ⟨h, fun ε hε => ⟨min 1 (ε / 7), by positivity, fun x h0 hx =>
    lt_of_lt_of_le (h ε hε _ rfl x h0 hx).1 (h ε hε _ rfl x h0 hx).2⟩⟩

example := naloga3_dokaz.1 7 (by norm_num) 1 (by norm_num) 3.5 (by norm_num) (by norm_num [abs_lt])

/-- Za ε = 0,1 je δ = 1/70 ≈ 0,0143.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga3-delta
besedilo: »Za $\varepsilon = 0{,}1$: $\delta = \min\left(1, \frac{0{,}1}{7}\right) = \frac{1}{70} \approx 0{,}0143$.« -/
theorem naloga3_delta : min 1 ((0.1 : ℝ) / 7) = 1 / 70 ∧ |(1 : ℝ) / 70 - 0.0143| < 0.00005 := by
  constructor
  · rw [min_eq_right (by norm_num)]; norm_num
  · norm_num [abs_lt]

/-- Preizkus na robu δ.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga3-preizkus
besedilo: »za $x = 3 + \frac{1}{70}$ je $x^2 - 9 = \frac{6}{70} + \frac{1}{4900} \approx 0{,}0859 < 0{,}1$« -/
theorem naloga3_preizkus : ((3 : ℝ) + 1 / 70) ^ 2 - 9 = 6 / 70 + 1 / 4900 ∧
    |(6 : ℝ) / 70 + 1 / 4900 - 0.0859| < 0.00005 ∧ (6 : ℝ) / 70 + 1 / 4900 < 0.1 := by
  norm_num [abs_lt]

/-- δ = min(1, ε/7) ustreza vsakemu ε > 0; za ε = 0,1 zadošča δ = 1/70.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#naloga3-odgovor
besedilo: »Odgovor: $\delta = \min\left(1, \frac{\varepsilon}{7}\right)$ ustreza vsakemu $\varepsilon > 0$; za $\varepsilon = 0{,}1$ zadošča $\delta = \frac{1}{70}$.« -/
theorem naloga3_odgovor : (∀ ε > 0, ∀ x : ℝ, 0 < |x - 3| → |x - 3| < min 1 (ε / 7) → |x ^ 2 - 9| < ε) ∧
    ∀ x : ℝ, 0 < |x - 3| → |x - 3| < 1 / 70 → |x ^ 2 - 9| < 0.1 := by
  have h : ∀ ε > 0, ∀ x : ℝ, 0 < |x - 3| → |x - 3| < min 1 (ε / 7) → |x ^ 2 - 9| < ε := fun ε hε x h0 hx =>
    lt_of_lt_of_le (naloga3_dokaz.1 ε hε _ rfl x h0 hx).1 (naloga3_dokaz.1 ε hε _ rfl x h0 hx).2
  exact ⟨h, fun x h0 hx => h 0.1 (by norm_num) x h0 (by rwa [naloga3_delta.1])⟩

example := naloga3_odgovor.1 7 (by norm_num) 3.5 (by norm_num) (by norm_num [abs_lt])
example := naloga3_odgovor.2 3.01 (by norm_num) (by norm_num [abs_lt])

/-! ## Drugače -/

/-- f(a) < 0 < f(b) in zveznost dasta ničlo vmes.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#reka
besedilo: »če je ena točka pod gladino ($f(a) < 0$), druga nad njo ($f(b) > 0$), moraš z neprekinjeno potjo vmes vsaj enkrat prečkati gladino $y = 0$« -/
theorem reka {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (ha : f a < 0)
    (hb : f b > 0) : ∃ c ∈ Ioo a b, f c = 0 := bolzano hab hf (mul_neg_of_neg_of_pos ha hb)

example := reka (f := f3) one_pos f3_zvezna.continuousOn (by norm_num [f3]) (by norm_num [f3])

/-- e^(−kt) → 0, c(t) → c∞ in c(t) < c∞ (k, c∞ > 0).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#farmakokinetika
besedilo: »Ker je $\lim_{t \to \infty} e^{-kt} = 0$, je $\lim_{t \to \infty} c(t) = c_\infty$: **stacionarna koncentracija**, ki je infuzija nikoli povsem ne doseže« -/
theorem farmakokinetika {k c : ℝ} (hk : 0 < k) (hc : 0 < c) : LimInf (fun t => Real.exp (-k * t)) 0 ∧
    LimInf (fun t => c * (1 - Real.exp (-k * t))) c ∧ ∀ t, c * (1 - Real.exp (-k * t)) < c := by
  have h : Tendsto (fun t => Real.exp (-k * t)) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (by linarith))
  refine ⟨limInf_iff.2 h, limInf_iff.2 ?_, fun t => by nlinarith [Real.exp_pos (-k * t)]⟩
  simpa using (h.const_sub 1).const_mul c

example := farmakokinetika (k := 1) (c := 1) one_pos one_pos

/-- v(S) = vmax·S/(KM + S) → vmax, ko gre S → ∞.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#encimska-kinetika
besedilo: »Hitrost reakcije je $v(S) = \frac{v_{\max} S}{K_M + S}$ in $\lim_{S \to \infty} v = v_{\max}$« -/
theorem encimska (V K : ℝ) : LimInf (fun S => V * S / (K + S)) V := by
  rw [limInf_iff]
  have h : Tendsto (fun S : ℝ => V / (K / S + 1)) atTop (𝓝 (V / (0 + 1))) :=
    tendsto_const_nhds.div ((tendsto_const_nhds.div_atTop tendsto_id).add_const 1) (by norm_num)
  rw [zero_add, div_one] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with S hS
  rw [div_add_one hS.ne', div_div_eq_mul_div]

/-- Številčna približka pri x = 100 in x = 10 000.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#koraki-obcutek
besedilo: »Za $x = 100$: $\sqrt{10\,400} - 100 \approx 101{,}980 - 100 = 1{,}980$. Za $x = 10\,000$: $\sqrt{100\,040\,000} - 10\,000 \approx 1{,}9998$« -/
theorem koraki_obcutek : (100 : ℝ) ^ 2 + 4 * 100 = 10400 ∧ |√10400 - 101.980| < 0.0005 ∧
    |√10400 - 100 - 1.980| < 0.0005 ∧ (10000 : ℝ) ^ 2 + 4 * 10000 = 100040000 ∧
    |√100040000 - 10000 - 1.9998| < 0.00005 := by
  have a1 : (101.9803 : ℝ) < √10400 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have a2 : √10400 < (101.9804 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have b1 : (10001.99979 : ℝ) < √100040000 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b2 : √100040000 < (10001.99981 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num, ?_, ?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Racionalizacija √(x² + 4x) − x za x > 0.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#koraki-racionalizacija
besedilo: »$$\sqrt{x^2 + 4x} - x = \frac{(x^2 + 4x) - x^2}{\sqrt{x^2 + 4x} + x} = \frac{4x}{\sqrt{x^2 + 4x} + x}.$$« -/
theorem koraki_rac {x : ℝ} (hx : 0 < x) :
    √(x ^ 2 + 4 * x) - x = ((x ^ 2 + 4 * x) - x ^ 2) / (√(x ^ 2 + 4 * x) + x) ∧
    ((x ^ 2 + 4 * x) - x ^ 2) / (√(x ^ 2 + 4 * x) + x) = 4 * x / (√(x ^ 2 + 4 * x) + x) := by
  have hq := Real.mul_self_sqrt (show 0 ≤ x ^ 2 + 4 * x by positivity)
  constructor
  · rw [eq_div_iff (by positivity)]; linear_combination hq
  · ring

example := koraki_rac (x := 1) one_pos

/-- Deljenje z x > 0: √x² = x in izraz je 4/(√(1 + 4/x) + 1).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#koraki-deljenje
besedilo: »**Deljenje z $x$** (za $x > 0$ je $\sqrt{x^2} = x$): $\dfrac{4}{\sqrt{1 + \frac{4}{x}} + 1}$.« -/
theorem koraki_deljenje {x : ℝ} (hx : 0 < x) : √(x ^ 2) = x ∧
    4 * x / (√(x ^ 2 + 4 * x) + x) = 4 / (√(1 + 4 / x) + 1) := by
  have h : √(x ^ 2 + 4 * x) = x * √(1 + 4 / x) := by
    rw [show x ^ 2 + 4 * x = x ^ 2 * (1 + 4 / x) by field_simp, Real.sqrt_mul (sq_nonneg x),
      Real.sqrt_sq hx.le]
  refine ⟨Real.sqrt_sq hx.le, ?_⟩
  rw [h, div_eq_div_iff (by positivity) (by positivity)]; ring

example := koraki_deljenje (x := 1) one_pos

/-- 4/x → 0, zato izraz gre proti 4/(√1 + 1) = 4/2 = 2.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#koraki-limita
besedilo: »**Limita.** $\frac{4}{x} \to 0$, zato izraz gre proti $\frac{4}{\sqrt{1} + 1} = \frac{4}{2} = 2$.« -/
theorem koraki_limita : LimInf (fun x => 4 / x) 0 ∧
    LimInf (fun x => √(x ^ 2 + 4 * x) - x) (4 / (√1 + 1)) ∧ (4 : ℝ) / (√1 + 1) = 4 / 2 ∧ (4 : ℝ) / 2 = 2 := by
  have h : Tendsto (fun x : ℝ => 4 / x) atTop (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_id
  refine ⟨limInf_iff.2 h, limInf_iff.2 ?_, by norm_num, by norm_num⟩
  have k : Tendsto (fun x : ℝ => 4 / (√(1 + 4 / x) + 1)) atTop (𝓝 (4 / (√(1 + 0) + 1))) :=
    tendsto_const_nhds.div (((h.const_add 1).sqrt).add_const 1) (by norm_num)
  rw [add_zero] at k
  refine k.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with x hx
  rw [(koraki_rac hx).1, (koraki_rac hx).2, (koraki_deljenje hx).2]

/-- Definicija limite s kvantifikatorji.
izpolnljivo: ročno – ekvivalenca brez predpostavk o f, a in L; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#definicija-kvantifikatorji
besedilo: »$$\forall \varepsilon > 0 \ \exists \delta > 0 : \ 0 < |x - a| < \delta \Rightarrow |f(x) - L| < \varepsilon.$$« -/
theorem definicija_kvantifikatorji (f : ℝ → ℝ) (a L : ℝ) : Tendsto f (𝓝[≠] a) (𝓝 L) ↔
    ∀ ε > 0, ∃ δ > 0, ∀ x, (0 < |x - a| ∧ |x - a| < δ) → |f x - L| < ε := definicija f a L

/-- Negacija definicije: L ni limita.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#negacija
besedilo: »obstaja $\varepsilon > 0$, da v vsaki okolici $a$ najdemo $x \neq a$ z $|f(x) - L| \ge \varepsilon$.« -/
theorem negacija (f : ℝ → ℝ) (a L : ℝ) :
    ¬ Lim f a L ↔ ∃ ε > 0, ∀ δ > 0, ∃ x, x ≠ a ∧ |x - a| < δ ∧ |f x - L| ≥ ε := by
  unfold Lim; push Not
  simp only [abs_pos, sub_ne_zero, ge_iff_le]

/-- Heinejeva definicija limite.
izpolnljivo: ročno – ekvivalenca brez predpostavk o f, a in L; pogoj je del definicije na eni strani.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#heine
besedilo: »$\lim_{x \to a} f(x) = L$ natanko tedaj, ko za vsako zaporedje $x_n \to a$, $x_n \neq a$, velja $f(x_n) \to L$« -/
theorem heine (f : ℝ → ℝ) (a L : ℝ) : Lim f a L ↔
    ∀ x : ℕ → ℝ, Tendsto x atTop (𝓝 a) ∧ (∀ n, x n ≠ a) → Tendsto (fun n => f (x n)) atTop (𝓝 L) := by
  constructor
  · rintro h x ⟨h1, h2⟩
    exact (lim_iff.1 h).comp (tendsto_nhdsWithin_iff.2 ⟨h1, Eventually.of_forall h2⟩)
  · intro h
    by_contra hn
    obtain ⟨ε, hε, k⟩ := (negacija f a L).1 hn
    choose x hx1 hx2 hx3 using fun n : ℕ => k (1 / ((n : ℝ) + 1)) (by positivity)
    have hx : Tendsto x atTop (𝓝 a) := by
      rw [tendsto_iff_dist_tendsto_zero]
      exact squeeze_zero (fun _ => dist_nonneg) (fun n => (hx2 n).le) tendsto_one_div_add_atTop_nhds_zero_nat
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (h x ⟨hx, hx1⟩) ε hε
    exact absurd (hN N le_rfl) (not_lt.2 (hx3 N))

/-! ## Preveri se -/

/-- (sin 5x)/x = 5·(sin 5x)/(5x) → 5.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#kviz-sin5x
besedilo: »$\frac{\sin 5x}{x} = 5 \cdot \frac{\sin 5x}{5x} \to 5 \cdot 1 = 5$.« -/
theorem kviz_sin5x : (∀ x : ℝ, Real.sin (5 * x) / x = 5 * (Real.sin (5 * x) / (5 * x))) ∧
    Lim (fun x => Real.sin (5 * x) / x) 0 (5 * 1) ∧ (5 : ℝ) * 1 = 5 := by
  refine ⟨fun x => ?_, lim_iff.2 (naklon0 ?_ (by simp)), by norm_num⟩
  · rcases eq_or_ne x 0 with rfl | h
    · simp
    · field_simp
  · simpa using ((hasDerivAt_id (0 : ℝ)).const_mul 5).sin

/-- Vsota dveh količin, ki rasteta čez vse meje, raste čez vse meje.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#kviz-vsota-neskoncno
besedilo: »Vsota dveh količin, ki rasteta čez vse meje, prav tako raste čez vse meje: $\infty + \infty = \infty$« -/
theorem kviz_vsota {f g : ℝ → ℝ} {l : Filter ℝ} (hf : Tendsto f l atTop) (hg : Tendsto g l atTop) :
    Tendsto (fun x => f x + g x) l atTop := hf.atTop_add_atTop hg

example := kviz_vsota (f := id) (g := id) tendsto_id tendsto_id

/-- (x² − 1)/(x − 1) = x + 1 za x ≠ 1; limita 2; z vrednostjo 2 je funkcija zvezna.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#kviz-odpravljiva
besedilo: »Za $x \neq 1$ je $f(x) = x + 1$, zato je $\lim_{x \to 1} f(x) = 2$. Nezveznost je odpravljiva.« -/
theorem kviz_odpravljiva : (∀ x : ℝ, x ≠ 1 → (x ^ 2 - 1) / (x - 1) = x + 1) ∧
    Lim (fun x => (x ^ 2 - 1) / (x - 1)) 1 2 ∧
    ContinuousAt (Function.update (fun x : ℝ => (x ^ 2 - 1) / (x - 1)) 1 2) 1 := by
  have h : ∀ x : ℝ, x ≠ 1 → (x ^ 2 - 1) / (x - 1) = x + 1 := fun x hx => by
    rw [div_eq_iff (sub_ne_zero.2 hx)]; ring
  have k : Lim (fun x => (x ^ 2 - 1) / (x - 1)) 1 2 := by
    refine fun ε hε => ⟨ε, hε, fun x h0 hx => ?_⟩
    simp only [h x (sub_ne_zero.1 (abs_pos.1 h0))]
    rwa [show x + 1 - 2 = x - 1 by ring]
  refine ⟨h, k, ?_⟩
  rw [zveznost, Function.update_self, vrednost_ni_pomembna]; exact k

example := kviz_odpravljiva.1 2 (by norm_num)

/-! ## Dopolnitve -/

/-- Enačba x³ + x − 1 = 0 ima natanko eno realno rešitev, v (0,625; 0,75), ≈ 0,682; najmanjše število korakov za 10⁻³ je 10.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#primer3-odgovor
besedilo: »Odgovor: enačba ima natanko eno realno rešitev, ki leži na intervalu $(0{,}625;\ 0{,}75)$ (natančneje $x \approx 0{,}682$); za natančnost $10^{-3}$ je potrebnih $10$ korakov bisekcije.« -/
theorem primer3_odgovor : (∃! x : ℝ, f3 x = 0) ∧ (∀ x : ℝ, f3 x = 0 → x ∈ Ioo (0.625 : ℝ) 0.75 ∧ |x - 0.682| < 0.0005) ∧
    IsLeast {n : ℕ | ((1 : ℝ) - 0) / 2 ^ n ≤ 10⁻¹ ^ 3} 10 := by
  have m := primer3_enolicnost.2.1
  have key : ∀ x, f3 x = 0 → (0.6815 : ℝ) < x ∧ x < 0.6825 := fun x hx =>
    ⟨m.lt_iff_lt.1 (by rw [hx]; norm_num [f3]), m.lt_iff_lt.1 (by rw [hx]; norm_num [f3])⟩
  obtain ⟨c, -, hc⟩ := primer3_korak3.2.2.2.2.1
  refine ⟨⟨c, hc, fun y hy => m.injective (hy.trans hc.symm)⟩, fun x hx => ?_, primer3_koraki.2.2.2.2.2.2.2⟩
  obtain ⟨h1, h2⟩ := key x hx
  refine ⟨⟨by linarith, by linarith⟩, ?_⟩
  rw [abs_lt]; constructor <;> linarith

example : ∃ x, x ∈ Ioo (0.625 : ℝ) 0.75 := primer3_odgovor.1.exists.imp fun x hx => (primer3_odgovor.2.1 x hx).1

/-- Zaporedji 1/(nπ) (tu n + 1 namesto n) in 1/(π/2 + 2nπ) gresta proti 0, vrednosti sin(1/x) so 0 in 1; limite v 0 ni.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#heine-sinus
besedilo: »za $f(x) = \sin\frac{1}{x}$ dobimo z zaporedjema $x_n = \frac{1}{n\pi}$ in $y_n = \frac{1}{\pi/2 + 2n\pi}$ limiti $0$ in $1$.« -/
theorem heine_sin : Tendsto (fun n : ℕ => 1 / (((n : ℝ) + 1) * Real.pi)) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => 1 / (Real.pi / 2 + 2 * n * Real.pi)) atTop (𝓝 0) ∧
    (∀ n : ℕ, Real.sin (1 / (1 / (((n : ℝ) + 1) * Real.pi))) = 0) ∧
    (∀ n : ℕ, Real.sin (1 / (1 / (Real.pi / 2 + 2 * n * Real.pi))) = 1) ∧
    ¬ ∃ L, Lim (fun x => Real.sin (1 / x)) 0 L := by
  have hp := Real.pi_pos
  have a : Tendsto (fun n : ℕ => 1 / (((n : ℝ) + 1) * Real.pi)) atTop (𝓝 0) := by
    simp only [one_div]
    exact ((tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop).atTop_mul_const hp).inv_tendsto_atTop
  have b : Tendsto (fun n : ℕ => 1 / (Real.pi / 2 + 2 * n * Real.pi)) atTop (𝓝 0) := by
    simp only [one_div]
    exact (tendsto_atTop_add_const_left _ _
      ((tendsto_natCast_atTop_atTop.const_mul_atTop two_pos).atTop_mul_const hp)).inv_tendsto_atTop
  have c : ∀ n : ℕ, Real.sin (1 / (1 / (((n : ℝ) + 1) * Real.pi))) = 0 := fun n => by
    rw [one_div_one_div]; exact_mod_cast Real.sin_nat_mul_pi (n + 1)
  have d : ∀ n : ℕ, Real.sin (1 / (1 / (Real.pi / 2 + 2 * n * Real.pi))) = 1 := fun n => by
    rw [one_div_one_div, show Real.pi / 2 + 2 * n * Real.pi = Real.pi / 2 + n * (2 * Real.pi) by ring,
      Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]
  refine ⟨a, b, c, d, fun ⟨L, hL⟩ => ?_⟩
  rw [lim_iff] at hL
  have a' := hL.comp (tendsto_nhdsWithin_iff.2 ⟨a, Eventually.of_forall fun n => (by positivity : (0 : ℝ) < _).ne'⟩)
  have b' := hL.comp (tendsto_nhdsWithin_iff.2 ⟨b, Eventually.of_forall fun n => (by positivity : (0 : ℝ) < _).ne'⟩)
  have h0 := tendsto_nhds_unique a' (tendsto_const_nhds.congr fun n => (c n).symm)
  have h1 := tendsto_nhds_unique b' (tendsto_const_nhds.congr fun n => (d n).symm)
  linarith

/-- Obratna vrednost hitrosti v(S) je linearna funkcija 1/S.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#lineweaver-burk
besedilo: »$\frac{1}{v} = \frac{K_M}{v_{\max}}\cdot\frac{1}{S} + \frac{1}{v_{\max}}$ (Lineweaver-Burk)« -/
theorem lineweaver_burk {vmax K S : ℝ} (hv : 0 < vmax) (hK : 0 < K) (hS : 0 < S) :
    1 / (vmax * S / (K + S)) = K / vmax * (1 / S) + 1 / vmax := by field_simp

example := lineweaver_burk (vmax := 2) (K := 1) (S := 3) (by norm_num) one_pos (by norm_num)

/-- Po n razpolovnih časih (ln 2)/k je delež 1 − e^(−kt) enak 1 − 2⁻ⁿ; za n = 4 je ≈ 0,94, za n = 5 ≈ 0,97.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#razpolovni-casi
besedilo: »Po štirih razpolovnih časih je dosežen delež $1 - 2^{-4} \approx 94\,\%$, po petih približno $97\,\%$« -/
theorem razpolovni : (∀ (k : ℝ) (n : ℕ), 0 < k → 1 - Real.exp (-k * (n * (Real.log 2 / k))) = 1 - (1 / 2) ^ n) ∧
    |(1 : ℝ) - (1 / 2) ^ 4 - 0.94| < 0.005 ∧ |(1 : ℝ) - (1 / 2) ^ 5 - 0.97| < 0.005 := by
  refine ⟨fun k n hk => ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [show -k * (n * (Real.log 2 / k)) = n * -Real.log 2 by field_simp, Real.exp_nat_mul, Real.exp_neg,
    Real.exp_log two_pos, one_div]

example := razpolovni.1 0.1 4 (by norm_num)

/-- (3x² − x)/(2x² + 7) → 3/2, ko gre x → ∞ (vodilna koeficienta 3 in 2).
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#kviz-racionalna
besedilo: »Stopnji števca in imenovalca sta enaki, zato je limita kvocient vodilnih koeficientov $\frac{3}{2}$.« -/
theorem kviz_racionalna : LimInf (fun x => (3 * x ^ 2 - x) / (2 * x ^ 2 + 7)) (3 / 2) := by
  rw [limInf_iff]
  have h : Tendsto (fun x : ℝ => (3 - x⁻¹) / (2 + 7 * (x⁻¹) ^ 2)) atTop (𝓝 ((3 - 0) / (2 + 7 * 0 ^ 2))) :=
    (tendsto_const_nhds.sub tendsto_inv_atTop_zero).div
      (tendsto_const_nhds.add ((tendsto_inv_atTop_zero.pow 2).const_mul 7)) (by norm_num)
  norm_num at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with x hx
  field_simp

/-- Limita racionalne funkcije za x → ∞ glede na stopnji; pri višji stopnji števca je +∞ ali −∞ glede na predznak kvocienta vodilnih koeficientov.
trditev: UNI-ULFKKT-MAT/limita-in-zveznost-funkcije#racionalna-v-neskoncnosti
besedilo: »za racionalno funkcijo je limita kvocient vodilnih koeficientov, če sta stopnji enaki, $0$, če ima imenovalec višjo stopnjo, in $\pm\infty$, če ima višjo stopnjo števec.« -/
theorem racionalna_neskoncno (p q : Polynomial ℝ) :
    (p.degree = q.degree → LimInf (fun x => p.eval x / q.eval x) (p.leadingCoeff / q.leadingCoeff)) ∧
    (p.degree < q.degree → LimInf (fun x => p.eval x / q.eval x) 0) ∧
    (q.degree < p.degree → 0 < p.leadingCoeff / q.leadingCoeff → Tendsto (fun x => p.eval x / q.eval x) atTop atTop) ∧
    (q.degree < p.degree → p.leadingCoeff / q.leadingCoeff < 0 → Tendsto (fun x => p.eval x / q.eval x) atTop atBot) :=
  ⟨fun h => limInf_iff.2 (Polynomial.div_tendsto_atTop_leadingCoeff_div_of_degree_eq h),
    fun h => limInf_iff.2 (Polynomial.div_tendsto_atTop_zero_of_degree_lt h),
    fun h h0 => Polynomial.div_tendsto_atTop_of_degree_gt' h h0,
    fun h h0 => Polynomial.div_tendsto_atBot_of_degree_gt' h h0⟩

example := (racionalna_neskoncno Polynomial.X Polynomial.X).1 rfl
example := (racionalna_neskoncno 1 Polynomial.X).2.1 (by simp)
example := (racionalna_neskoncno Polynomial.X 1).2.2.1 (by simp) (by simp)
example := (racionalna_neskoncno (-Polynomial.X) 1).2.2.2 (by simp) (by simp)

end Evklid.Lekcije.UNI_ULFKKT_MAT.LimitaInZveznostFunkcije
