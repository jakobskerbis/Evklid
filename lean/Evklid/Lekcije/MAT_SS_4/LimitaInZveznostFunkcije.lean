/-
vir: content/lessons/MAT-SS-4/limita-in-zveznost-funkcije.md
sha256: 3de9ce4407b607965e69f5202c1d5536ba47954ae2df786bd728dace7bd75d75
Model: funkcija je `ℝ → ℝ`; limita v a je `Tendsto f (𝓝[≠] a) (𝓝 L)` (vrednost v a ne šteje), leva `𝓝[<] a`, desna
`𝓝[>] a`, neskončna `atTop`/`atBot`. V Leanu je vsaka funkcija povsod definirana (deljenje z 0 da 0), zato »f(a) ne
obstaja« pomeni, da je v a imenovalec 0 oziroma a ni v definicijskem območju; »luknja« je limita v taki točki, »pol« je
|f(x)| → ∞ (tedaj nobena vrednost f(a) ne naredi zveznosti), vodoravna asimptota y = L je f(x) − L → 0. 0/0 je nedoločen
izraz, ker enačbo c · 0 = 0 reši vsako število c. »Imenovalec raste čez vse meje« je `atTop`. »Koreni«: √ⁿ na [0, ∞) za
vsak n ≥ 1, za lihe n na vsem ℝ. Vrednosti v tabeli so zaokrožene: dokazana je napaka pod pol enote zadnjega mesta.
Ni v Leanu: zvočnik in akustika v uvodu, formula za jakost I = P/(4πr²) (fizikalni zakon; dokazane so njene limite in
četrtina pri 2r), pok v zvočniku, »Drugače: Z analogijo« (praska, skok tona, piskanje) in simulacija; gole definicije
funkcij (sin x/x, g, v, f v primerih in nalogah) ter opis in zapis limite v povzetku; geometrijski dokaz sin x < x < tan x
s ploščinami (neenakosti so dokazane z Mathlibom, ne s ploščinami); trditev »√x nima leve limite v 0« (v Mathlibu je
√x = 0 za x < 0, zato tam leva limita obstaja); vprašanja in ponujeni odgovori v Preveri se; točkovanje maturitetnih nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.LimitaInZveznostFunkcije

open Real Filter Topology Set

/-- Pomožna: levi poltrak brez točke a leži v {a}ᶜ.
pomozno -/
theorem lt_podmn (a : ℝ) : Iio a ⊆ {a}ᶜ := fun x hx => by
  simp only [mem_compl_iff, mem_singleton_iff]; exact ne_of_lt hx

/-- Pomožna: desni poltrak brez točke a leži v {a}ᶜ.
pomozno -/
theorem gt_podmn (a : ℝ) : Ioi a ⊆ {a}ᶜ := fun x hx => by
  simp only [mem_compl_iff, mem_singleton_iff]; exact ne_of_gt hx

/-- Pomožna trditev za krajšanje: če je f(x) = g(x) za x ≠ a in je g zvezna v a, je
lim_{x→a} f(x) = g(a).
pomozno -/
theorem limita_okrajsaj (f g : ℝ → ℝ) (a : ℝ) (h : ∀ x, x ≠ a → f x = g x) (hg : ContinuousAt g a) :
    Tendsto f (𝓝[≠] a) (𝓝 (g a)) :=
  (hg.tendsto.mono_left nhdsWithin_le_nhds).congr' (eventually_nhdsWithin_of_forall fun x hx => (h x hx).symm)

/-- Predpostavke trditve `limita_okrajsaj` se dajo izpolniti (f = g = x). -/
example : (∀ x : ℝ, x ≠ 0 → x = x) ∧ ContinuousAt (fun x : ℝ => x) 0 := ⟨fun _ _ => rfl, continuousAt_id⟩

/-- Pomožna trditev za pol: če gre števec proti c > 0, imenovalec pa proti 0 s pozitivne strani,
ulomek raste čez vse meje.
pomozno -/
theorem pol_atTop {l : Filter ℝ} (f g : ℝ → ℝ) (c : ℝ) (hc : 0 < c) (hf : Tendsto f l (𝓝 c))
    (hg : Tendsto g l (𝓝[>] 0)) : Tendsto (fun x => f x / g x) l atTop := by
  have := hf.pos_mul_atTop hc (tendsto_inv_nhdsGT_zero.comp hg)
  simpa [div_eq_mul_inv] using this

/-- Predpostavke trditve `pol_atTop` se dajo izpolniti (f = 1, g = x na 𝓝[>] 0). -/
example : Tendsto (fun _ : ℝ => (1:ℝ)) (𝓝[>] 0) (𝓝 1) ∧ Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝[>] 0) :=
  ⟨tendsto_const_nhds, tendsto_id⟩

/-- Pomožna trditev za pol: števec proti c > 0, imenovalec proti 0 z negativne strani ⇒ ulomek gre
proti −∞.
pomozno -/
theorem pol_atBot {l : Filter ℝ} (f g : ℝ → ℝ) (c : ℝ) (hc : 0 < c) (hf : Tendsto f l (𝓝 c))
    (hg : Tendsto g l (𝓝[<] 0)) : Tendsto (fun x => f x / g x) l atBot := by
  have := hf.pos_mul_atBot hc (tendsto_inv_nhdsLT_zero.comp hg)
  simpa [div_eq_mul_inv] using this

/-- Predpostavke trditve `pol_atBot` se dajo izpolniti (f = 1, g = x na 𝓝[<] 0). -/
example : Tendsto (fun _ : ℝ => (1:ℝ)) (𝓝[<] 0) (𝓝 1) ∧ Tendsto (fun x : ℝ => x) (𝓝[<] 0) (𝓝[<] 0) :=
  ⟨tendsto_const_nhds, tendsto_id⟩

/-- Uvod: pri x = 0 je števec sin 0 = 0 in imenovalec 0; 0/0 ni število, ker c · 0 = sin 0 velja za vsak c (količnik ni določen).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#uvod-nic-nic
besedilo: »Ko pa v formulo vstaviš $x = 0$, dobiš $\dfrac{\sin 0}{0} = \dfrac{0}{0}$« -/
theorem uvod_nic_nic : sin (0:ℝ) = 0 ∧ ∀ c : ℝ, c * 0 = sin 0 := by rw [sin_zero]; exact ⟨rfl, fun c => mul_zero c⟩

/-- Razlaga, blok 1: f(x) = sin x / x je soda, f(−x) = f(x).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#sinc-soda
besedilo: »Ker je $\sin(-x) = -\sin x$, je $f(-x) = f(x)$, zato sta stolpca enaka.« -/
theorem sinc_soda (x : ℝ) : sin (-x) / (-x) = sin x / x := by
  rw [sin_neg, neg_div_neg_eq]

/-- Razlaga, blok 1, tabela: sin(0,01)/0,01 ≈ 0,999983 in sin(0,001)/0,001 ≈ 0,9999998.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#tabela
besedilo: »| $0{,}01$ | $0{,}999983$ | $0{,}999983$ | | $0{,}001$ | $0{,}9999998$ | $0{,}9999998$ |« -/
theorem tabela : |sin (0.01:ℝ) / 0.01 - 0.999983| < 0.0000005 ∧
    |sin (0.001:ℝ) / 0.001 - 0.9999998| < 0.00000005 := by
  have b1 := sin_bound (x := (0.01:ℝ)) (by norm_num [abs_of_pos])
  have b2 := sin_bound (x := (0.001:ℝ)) (by norm_num [abs_of_pos])
  rw [abs_le] at b1 b2
  norm_num [abs_of_pos] at b1 b2
  constructor <;> rw [abs_lt] <;> constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; linarith
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; linarith

/-- Pomožno: Taylorjeva ocena sinusa do sedme potence za |x| ≤ 1.
pomozno -/
theorem sinus_meja (x : ℝ) (hx : |x| ≤ 1) : |sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040)| ≤ |x| ^ 8 * (9 / 322560) := by
  have hn : ‖(x : ℂ) * Complex.I‖ ≤ 1 := by simpa using hx
  have h := Complex.exp_bound hn (n := 8) (by norm_num)
  have h2 := (Complex.abs_im_le_norm _).trans h
  have e : (Complex.exp ((x : ℂ) * Complex.I) - ∑ m ∈ Finset.range 8, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ)).im =
      sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040) := by
    have hs : ∑ m ∈ Finset.range 8, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
        ((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 : ℝ) : ℂ) +
          ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 : ℝ) : ℂ) * Complex.I := by
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, Nat.factorial]
      push_cast
      linear_combination ((x:ℂ) ^ 2 / 2 + x ^ 3 / 6 * Complex.I + x ^ 6 / 720 + x ^ 7 / 5040 * Complex.I) * Complex.I_sq
    rw [hs, Complex.sub_im, Complex.exp_ofReal_mul_I_im, Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im]
    ring
  rw [e] at h2
  refine h2.trans (le_of_eq ?_)
  simp [Nat.factorial]; norm_num

/-- Razlaga, blok 1, tabela: f(0,5) = f(−0,5) ≈ 0,958851.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#tabela-05
besedilo: »| $0{,}5$ | $0{,}958851$ | $0{,}958851$ |« -/
theorem tabela_05 : |sin (0.5:ℝ) / 0.5 - 0.958851| < 0.0000005 ∧ |sin (-0.5:ℝ) / (-0.5) - 0.958851| < 0.0000005 := by
  rw [sinc_soda, and_self]
  have b := sinus_meja 0.5 (by norm_num [abs_of_pos])
  rw [abs_of_pos (show (0:ℝ) < 0.5 by norm_num), abs_le] at b
  norm_num at b ⊢
  rw [abs_lt]; constructor <;> linarith

/-- Razlaga, blok 1, tabela: f(0,1) = f(−0,1) ≈ 0,998334.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#tabela-01
besedilo: »| $0{,}1$ | $0{,}998334$ | $0{,}998334$ |« -/
theorem tabela_01 : |sin (0.1:ℝ) / 0.1 - 0.998334| < 0.0000005 ∧ |sin (-0.1:ℝ) / (-0.1) - 0.998334| < 0.0000005 := by
  rw [sinc_soda, and_self]
  have b := sinus_meja 0.1 (by norm_num [abs_of_pos])
  rw [abs_of_pos (show (0:ℝ) < 0.1 by norm_num), abs_le] at b
  norm_num at b ⊢
  rw [abs_lt]; constructor <;> linarith

/-- Razlaga, blok 1, tabela: f(0,01) = f(−0,01) ≈ 0,999983.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#tabela-001
besedilo: »| $0{,}01$ | $0{,}999983$ | $0{,}999983$ |« -/
theorem tabela_001 : |sin (0.01:ℝ) / 0.01 - 0.999983| < 0.0000005 ∧
    |sin (-0.01:ℝ) / (-0.01) - 0.999983| < 0.0000005 := by rw [sinc_soda, and_self]; exact tabela.1

/-- Razlaga, blok 1, tabela: f(0,001) = f(−0,001) ≈ 0,9999998.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#tabela-0001
besedilo: »| $0{,}001$ | $0{,}9999998$ | $0{,}9999998$ |« -/
theorem tabela_0001 : |sin (0.001:ℝ) / 0.001 - 0.9999998| < 0.00000005 ∧
    |sin (-0.001:ℝ) / (-0.001) - 0.9999998| < 0.00000005 := by rw [sinc_soda, and_self]; exact tabela.2

/-- Razlaga, blok 1 (in povzetek): lim_{x→0} sin x / x = 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#limita-sinc
besedilo: »$$\lim_{x \to 0} \frac{\sin x}{x} = 1$$« -/
theorem limita_sinc : Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) := tendsto_sin_div_nhdsNE_zero

/-- Povzetek in ponovitev: lim_{x→0} sin x / x = 1, enako tudi leva in desna limita.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#limita-sinc-povzetek
besedilo: »$\lim\limits_{x \to 0} \frac{\sin x}{x} = 1$« -/
theorem limita_sinc_povzetek : Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) ∧
    Tendsto (fun x : ℝ => sin x / x) (𝓝[<] 0) (𝓝 1) ∧ Tendsto (fun x : ℝ => sin x / x) (𝓝[>] 0) (𝓝 1) :=
  ⟨limita_sinc, limita_sinc.mono_left (nhdsWithin_mono _ (lt_podmn 0)),
    limita_sinc.mono_left (nhdsWithin_mono _ (gt_podmn 0))⟩

/-- Razlaga, blok 2: L je limita f v a natanko tedaj, ko za vsako okolico števila L (»poljubno blizu«) obstaja
okolica točke a (»dovolj blizu«), da so vrednosti f(x) za x ≠ a iz nje v izbrani okolici L.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#limita-okolice
besedilo: »Število $L$ je **limita funkcije** $f$ v točki $a$, če se vrednosti $f(x)$ poljubno približajo $L$, ko se $x$ dovolj približa $a$, pri tem pa je $x \ne a$. Pišemo $\lim\limits_{x \to a} f(x) = L$« -/
theorem limita_okolice (f : ℝ → ℝ) (a L : ℝ) : Tendsto f (𝓝[≠] a) (𝓝 L) ↔ ∀ U ∈ 𝓝 L, ∃ V ∈ 𝓝 a, ∀ x ∈ V, x ≠ a → f x ∈ U := by
  refine ⟨fun h U hU => ?_, fun h U hU => ?_⟩
  · obtain ⟨V, hV, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (h hU)
    exact ⟨V, hV, fun x hx hxa => hs ⟨hx, hxa⟩⟩
  · obtain ⟨V, hV, hs⟩ := h U hU
    exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨V, hV, fun x hx => hs x hx.1 hx.2⟩
example := (limita_okolice (fun x => sin x / x) 0 1).mp limita_sinc univ univ_mem

/-- Razlaga, blok 2 (limita z zaporedji): f ima v a limito L natanko tedaj, ko za vsako zaporedje xₙ → a s členi xₙ ≠ a velja f(xₙ) → L.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#zaporedja
besedilo: »vzemi katerokoli zaporedje $x_n$, ki ima limito $a$ in nobenega člena enakega $a$. Potem ima zaporedje $f(x_n)$ limito $L$« -/
theorem zaporedja (f : ℝ → ℝ) (a L : ℝ) : Tendsto f (𝓝[≠] a) (𝓝 L) ↔
    ∀ x : ℕ → ℝ, Tendsto x atTop (𝓝 a) → (∀ n, x n ≠ a) → Tendsto (fun n => f (x n)) atTop (𝓝 L) := by
  constructor
  · intro h x hx hn
    exact h.comp (tendsto_nhdsWithin_iff.mpr ⟨hx, Eventually.of_forall hn⟩)
  · intro h
    refine tendsto_of_seq_tendsto fun u hu => ?_
    obtain ⟨h1, h2⟩ := tendsto_nhdsWithin_iff.mp hu
    obtain ⟨N, hN⟩ := eventually_atTop.mp h2
    rw [← tendsto_add_atTop_iff_nat N]
    exact h (fun n => u (n + N)) ((tendsto_add_atTop_iff_nat N).mpr h1) fun n => hN _ (Nat.le_add_left _ _)
example := (zaporedja (fun x => sin x / x) 0 1).mp limita_sinc (fun n => 1 / ((n:ℝ) + 1))
  tendsto_one_div_add_atTop_nhds_zero_nat (fun n => by positivity)

/-- Povzetek: sprememba vrednosti f(a) na limito v a ne vpliva.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#vrednost-ne-vpliva
besedilo: »Vrednost $f(a)$ na limito ne vpliva.« -/
theorem vrednost_ne_vpliva (f : ℝ → ℝ) (a c L : ℝ) : Tendsto (Function.update f a c) (𝓝[≠] a) (𝓝 L) ↔ Tendsto f (𝓝[≠] a) (𝓝 L) :=
  tendsto_congr' (eventually_nhdsWithin_of_forall fun _ hx => Function.update_of_ne hx _ _)

/-- Razlaga, blok 2, »Premisli«: če funkciji sin x / x dodamo f(0) = 5, ostane limita 1
(limita ne gleda vrednosti v točki).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#limita-ne-gleda-f0
besedilo: »Ne, limita ostane $1$. Limita opazuje le vrednosti pri $x \ne 0$, te pa se niso spremenile.« -/
theorem limita_ne_gleda_f0 :
    Tendsto (Function.update (fun x : ℝ => sin x / x) 0 5) (𝓝[≠] 0) (𝓝 1) := by
  refine limita_sinc.congr' (eventually_nhdsWithin_of_forall fun x hx => ?_)
  rw [Function.update_of_ne hx]

/-- Razlaga, blok 3: funkcija s skokom g(x) = x za x < 1, g(x) = x + 1 za x ≥ 1. -/
noncomputable def g (x : ℝ) : ℝ := if x < 1 then x else x + 1

/-- Razlaga, blok 3: leva limita g v 1 je 1, desna 2, limite v 1 ni; »Pogoste napake«: g(1) = 2.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#skok
besedilo: »Ko gre $x$ proti $1$ z leve ($x < 1$), se $g(x)$ bliža $1$. Pišemo $\lim\limits_{x \to 1^-} g(x) = 1$ (**leva limita**). Z desne se bliža $2$: $\lim\limits_{x \to 1^+} g(x) = 2$ (**desna limita**). Limita obstaja natanko tedaj, ko obstajata leva in desna limita in sta enaki. Pri $g$ v točki $1$ torej limite ni.« -/
theorem skok : Tendsto g (𝓝[<] 1) (𝓝 1) ∧ Tendsto g (𝓝[>] 1) (𝓝 2) ∧
    (¬ ∃ L, Tendsto g (𝓝[≠] 1) (𝓝 L)) ∧ g 1 = 2 := by
  have hl : Tendsto g (𝓝[<] 1) (𝓝 1) := by
    have : Tendsto (fun x : ℝ => x) (𝓝[<] 1) (𝓝 1) := tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
    refine this.congr' (eventually_nhdsWithin_of_forall fun x hx => ?_)
    simp [g, show x < 1 from hx]
  have hr : Tendsto g (𝓝[>] 1) (𝓝 2) := by
    have : Tendsto (fun x : ℝ => x + 1) (𝓝[>] 1) (𝓝 (1 + 1)) :=
      tendsto_nhdsWithin_of_tendsto_nhds ((continuous_id.add continuous_const).tendsto 1)
    norm_num at this
    refine this.congr' (eventually_nhdsWithin_of_forall fun x hx => ?_)
    simp [g, not_lt.mpr (le_of_lt (show 1 < x from hx))]
  refine ⟨hl, hr, ?_, by norm_num [g]⟩
  rintro ⟨L, hL⟩
  have h1 := tendsto_nhds_unique (hL.mono_left (nhdsWithin_mono _ (lt_podmn 1))) hl
  have h2 := tendsto_nhds_unique (hL.mono_left (nhdsWithin_mono _ (gt_podmn 1))) hr
  linarith

/-- Razlaga, »Pogoste napake«: g(1) = 2, leva limita pa je 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#g1
besedilo: »Pri $g$ s skokom je $g(1) = 2$, leva limita pa $1$.« -/
theorem g1 : g 1 = 2 := by norm_num [g]

/-- Razlaga, blok 3: limita obstaja natanko tedaj, ko obstajata leva in desna limita in sta enaki.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#leva-desna
besedilo: »Limita obstaja natanko tedaj, ko obstajata leva in desna limita in sta enaki.« -/
theorem leva_desna (f : ℝ → ℝ) (a L : ℝ) :
    Tendsto f (𝓝[≠] a) (𝓝 L) ↔ Tendsto f (𝓝[<] a) (𝓝 L) ∧ Tendsto f (𝓝[>] a) (𝓝 L) := by
  rw [← nhdsLT_sup_nhdsGT, tendsto_sup]

/-- Povzetek in ponovitev: limita v a obstaja natanko tedaj, ko leva in desna limita obstajata in sta enaki.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#limita-obstaja
besedilo: »Limita obstaja, ko sta leva in desna limita enaki.« -/
theorem limita_obstaja (f : ℝ → ℝ) (a : ℝ) : (∃ L, Tendsto f (𝓝[≠] a) (𝓝 L)) ↔
    ∃ A B, Tendsto f (𝓝[<] a) (𝓝 A) ∧ Tendsto f (𝓝[>] a) (𝓝 B) ∧ A = B := by
  constructor
  · rintro ⟨L, h⟩; exact ⟨L, L, ((leva_desna f a L).mp h).1, ((leva_desna f a L).mp h).2, rfl⟩
  · rintro ⟨A, B, h1, h2, rfl⟩; exact ⟨A, (leva_desna f a A).mpr ⟨h1, h2⟩⟩

/-- Razlaga, blok 4: pravila za računanje z limitami (vsota, razlika, produkt, količnik pri B ≠ 0).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#pravila
besedilo: »Potem je limita vsote $A + B$, razlike $A - B$, produkta $A \cdot B$ in količnika $\dfrac{A}{B}$, če je $B \ne 0$.« -/
theorem pravila (f h : ℝ → ℝ) (a A B : ℝ) (hf : Tendsto f (𝓝[≠] a) (𝓝 A))
    (hh : Tendsto h (𝓝[≠] a) (𝓝 B)) :
    Tendsto (fun x => f x + h x) (𝓝[≠] a) (𝓝 (A + B)) ∧
      Tendsto (fun x => f x - h x) (𝓝[≠] a) (𝓝 (A - B)) ∧
      Tendsto (fun x => f x * h x) (𝓝[≠] a) (𝓝 (A * B)) ∧
      (B ≠ 0 → Tendsto (fun x => f x / h x) (𝓝[≠] a) (𝓝 (A / B))) :=
  ⟨hf.add hh, hf.sub hh, hf.mul hh, fun hB => hf.div hh hB⟩

/-- Predpostavke trditve `pravila` se dajo izpolniti (f = sin x / x, h = sin x / x v 0). -/
example : Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) := limita_sinc

/-- Povzetek: pravila za limito vsote, razlike, produkta in količnika (B ≠ 0) za vsako vrsto limite (v točki, enostransko, v neskončnosti; `l` je poljuben filter).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#pravila-povzetek
besedilo: »Limita vsote, razlike, produkta in količnika (imenovalec $\ne 0$) je vsota, razlika, produkt in količnik limit.« -/
theorem pravila_povzetek (l : Filter ℝ) (f h : ℝ → ℝ) (A B : ℝ) (hf : Tendsto f l (𝓝 A)) (hh : Tendsto h l (𝓝 B))
    (hB : B ≠ 0) : Tendsto (fun x => f x + h x) l (𝓝 (A + B)) ∧ Tendsto (fun x => f x - h x) l (𝓝 (A - B)) ∧
      Tendsto (fun x => f x * h x) l (𝓝 (A * B)) ∧ Tendsto (fun x => f x / h x) l (𝓝 (A / B)) := ⟨hf.add hh, hf.sub hh, hf.mul hh, hf.div hh hB⟩
example := pravila_povzetek (𝓝[≠] 0) (fun x => sin x / x) (fun x => sin x / x) 1 1 limita_sinc limita_sinc one_ne_zero

/-- Razlaga, blok 4: lim_{x→2} (x³ − 4x + 1) = 8 − 8 + 1 = 1 (vstavljanje pri polinomu).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#polinom
besedilo: »Na primer $\lim\limits_{x \to 2} (x^3 - 4x + 1) = 8 - 8 + 1 = 1$.« -/
theorem polinom : Tendsto (fun x : ℝ => x ^ 3 - 4 * x + 1) (𝓝 2) (𝓝 1) := by
  have h : Tendsto (fun x : ℝ => x ^ 3 - 4 * x + 1) (𝓝 2) (𝓝 (2 ^ 3 - 4 * 2 + 1)) :=
    (by fun_prop : Continuous fun x : ℝ => x ^ 3 - 4 * x + 1).tendsto 2
  have e : (2:ℝ) ^ 3 - 4 * 2 + 1 = 1 := by
    calc (2:ℝ) ^ 3 - 4 * 2 + 1 = 8 - 8 + 1 := by norm_num
      _ = 1 := by norm_num
  rwa [e] at h

/-- Razlaga, blok 5: za x ≠ a smemo skupni faktor (x − a) krajšati, limita se pri tem ne spremeni.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#krajsanje-faktorja
besedilo: »števec in imenovalec razstavimo in okrajšamo skupni faktor $(x - a)$; to smemo, ker je $x \ne a$;« -/
theorem krajsanje_faktorja (p q : ℝ → ℝ) (a L : ℝ) : (∀ x, x ≠ a → ((x - a) * p x) / ((x - a) * q x) = p x / q x) ∧
      (Tendsto (fun x => ((x - a) * p x) / ((x - a) * q x)) (𝓝[≠] a) (𝓝 L) ↔
        Tendsto (fun x => p x / q x) (𝓝[≠] a) (𝓝 L)) := by
  have h : ∀ x, x ≠ a → ((x - a) * p x) / ((x - a) * q x) = p x / q x := fun x hx =>
    mul_div_mul_left _ _ (sub_ne_zero.mpr hx)
  exact ⟨h, tendsto_congr' (eventually_nhdsWithin_of_forall h)⟩
example := (krajsanje_faktorja (fun x => x + 3) (fun _ => 1) 3 6).1 0 (by norm_num)

/-- Razlaga, blok 6, in ustno vprašanje 2: lim_{x→∞} 1/x = 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#ena-skozi-x
besedilo: »$\lim\limits_{x \to \infty} \dfrac{1}{x} = 0$« -/
theorem ena_skozi_x : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) := by
  simpa using tendsto_inv_atTop_zero (𝕜 := ℝ)

/-- Povzetek in ponovitev: lim_{x→∞} 1/x = 0; za vsak ε > 0 so vrednosti od nekega M naprej manjše od ε.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#ena-skozi-x-povzetek
besedilo: »$\lim\limits_{x \to \infty} \frac{1}{x} = 0$« -/
theorem ena_skozi_x_povzetek : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) ∧ ∀ ε > 0, ∃ M : ℝ, ∀ x > M, |1 / x| < ε := by
  refine ⟨ena_skozi_x, fun ε hε => ⟨1 / ε, fun x hx => ?_⟩⟩
  have h0 : 0 < 1 / ε := by positivity
  have hx0 : 0 < x := h0.trans hx
  rw [abs_of_pos (by positivity)]
  exact (one_div_lt hε hx0).mp hx
example := ena_skozi_x_povzetek.2 1 one_pos

/-- Primer 2, formula: lim_{x→∞} c/xⁿ = 0 za n > 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#c-skozi-xn
besedilo: »$\lim\limits_{x \to \infty} \dfrac{c}{x^n} = 0$ za $n > 0$« -/
theorem c_skozi_xn (c : ℝ) (n : ℕ) (hn : 0 < n) : Tendsto (fun x : ℝ => c / x ^ n) atTop (𝓝 0) := (tendsto_pow_atTop hn.ne').const_div_atTop c
example := c_skozi_xn 5 1 one_pos

/-- Razlaga, blok 6: za P > 0 gre I = P/(4πr²) proti 0, ko r → ∞, in čez vse meje, ko r → 0⁺ (pol).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#jakost
besedilo: »Ko gre $r \to \infty$, gre $I \to 0$: daleč od odra glasbe skoraj ne slišiš. Ko gre $r \to 0$, $I$ raste čez vse meje.« -/
theorem jakost (P : ℝ) (hP : 0 < P) :
    Tendsto (fun r : ℝ => P / (4 * π * r ^ 2)) atTop (𝓝 0) ∧
      Tendsto (fun r : ℝ => P / (4 * π * r ^ 2)) (𝓝[>] 0) atTop := by
  constructor
  · have h1 : Tendsto (fun r : ℝ => 4 * π * r ^ 2) atTop atTop :=
      (tendsto_pow_atTop two_ne_zero).const_mul_atTop (by positivity)
    exact h1.const_div_atTop P
  · refine pol_atTop _ _ P hP tendsto_const_nhds ?_
    rw [tendsto_nhdsWithin_iff]
    refine ⟨?_, eventually_nhdsWithin_of_forall fun r (hr : 0 < r) => by simp only [mem_Ioi]; positivity⟩
    have : Tendsto (fun r : ℝ => 4 * π * r ^ 2) (𝓝 0) (𝓝 (4 * π * 0 ^ 2)) :=
      (by fun_prop : Continuous fun r : ℝ => 4 * π * r ^ 2).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds

/-- Predpostavka trditve `jakost` se da izpolniti (P = 1). -/
example : (0 : ℝ) < 1 := one_pos

/-- Predpostavke trditve `jakost` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 1 := one_pos
  jakost (hP := w)

/-- Razlaga, blok 6, »Premisli«: pri podvojeni razdalji je jakost četrtina, P/(4π(2r)²) = I/4.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#podvojena-razdalja
besedilo: »Jakost se zmanjša na četrtino. Razdalja je v imenovalcu na kvadrat: $(2r)^2 = 4r^2$, zato je nova jakost $\dfrac{P}{4\pi \cdot 4r^2} = \dfrac{I}{4}$.« -/
theorem podvojena_razdalja (P r : ℝ) : P / (4 * π * (2 * r) ^ 2) = (P / (4 * π * r ^ 2)) / 4 := by
  rw [div_div]; congr 1; ring

/-- Razlaga, blok 7, pogoj 3, povzetek in ponovitev: f je zvezna v a natanko tedaj, ko je lim_{x→a} f(x) = f(a), torej ko limita L obstaja in je L = f(a).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#zveznost
besedilo: »$\lim\limits_{x \to a} f(x) = f(a)$« -/
theorem zveznost (f : ℝ → ℝ) (a : ℝ) : (ContinuousAt f a ↔ Tendsto f (𝓝[≠] a) (𝓝 (f a))) ∧
    (ContinuousAt f a ↔ ∃ L, Tendsto f (𝓝[≠] a) (𝓝 L) ∧ L = f a) := by
  refine ⟨continuousAt_iff_punctured_nhds, ?_⟩
  rw [continuousAt_iff_punctured_nhds]
  exact ⟨fun h => ⟨f a, h, rfl⟩, fun ⟨L, h, e⟩ => e ▸ h⟩

/-- Formula v primeru 4: v točki stika je f zvezna natanko tedaj, ko sta leva in desna limita enaki f(a).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#tocka-stika
besedilo: »$a$: $\lim\limits_{x \to a^-} f(x) = \lim\limits_{x \to a^+} f(x) = f(a)$« -/
theorem tocka_stika (f : ℝ → ℝ) (a : ℝ) :
    ContinuousAt f a ↔ Tendsto f (𝓝[<] a) (𝓝 (f a)) ∧ Tendsto f (𝓝[>] a) (𝓝 (f a)) := by rw [(zveznost f a).1, leva_desna]

/-- Razlaga, blok 7: luknjo pri sin x / x zakrpamo z f(0) = 1; tako dopolnjena funkcija je zvezna v 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#luknja-zakrpana
besedilo: »luknjo »zakrpamo« z dodatkom $f(0) = 1$« -/
theorem luknja_zakrpana : ContinuousAt (Function.update (fun x : ℝ => sin x / x) 0 1) 0 :=
  continuousAt_update_same.mpr limita_sinc

/-- Razlaga, blok 7, skok: če sta leva in desna limita različni, f v a ni zvezna (in limite ni); tak je g v točki 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#skok-nezveznost
besedilo: »**skok**: leva in desna limita sta različni, kot pri $g$ v točki $1$;« -/
theorem skok_nezveznost : (∀ (f : ℝ → ℝ) (a A B : ℝ), Tendsto f (𝓝[<] a) (𝓝 A) → Tendsto f (𝓝[>] a) (𝓝 B) → A ≠ B →
    ¬ ContinuousAt f a ∧ ¬ ∃ L, Tendsto f (𝓝[≠] a) (𝓝 L)) ∧
    Tendsto g (𝓝[<] 1) (𝓝 1) ∧ Tendsto g (𝓝[>] 1) (𝓝 2) ∧ ¬ ContinuousAt g 1 := by
  have h : ∀ (f : ℝ → ℝ) (a A B : ℝ), Tendsto f (𝓝[<] a) (𝓝 A) → Tendsto f (𝓝[>] a) (𝓝 B) → A ≠ B →
      ¬ ContinuousAt f a ∧ ¬ ∃ L, Tendsto f (𝓝[≠] a) (𝓝 L) := by
    intro f a A B hA hB hAB
    have hL : ¬ ∃ L, Tendsto f (𝓝[≠] a) (𝓝 L) := by
      rintro ⟨L, hL⟩
      obtain ⟨h1, h2⟩ := (leva_desna f a L).mp hL
      exact hAB ((tendsto_nhds_unique hA h1).trans (tendsto_nhds_unique h2 hB))
    exact ⟨fun hc => hL ⟨_, (zveznost f a).1.mp hc⟩, hL⟩
  exact ⟨h, skok.1, skok.2.1, (h g 1 1 2 skok.1 skok.2.1 (by norm_num)).1⟩
example := skok_nezveznost.1 g 1 1 2 skok.1 skok.2.1 (by norm_num)

/-- Pomožno: če |f(x)| raste čez vse meje, ko x → a, f v a ni zvezna pri nobeni izbiri vrednosti v a.
pomozno -/
theorem pol_ni_zvezna (f : ℝ → ℝ) (a c : ℝ) (h : Tendsto (fun x => |f x|) (𝓝[≠] a) atTop) :
    ¬ ContinuousAt (Function.update f a c) a := fun hc => by
  have h1 := (vrednost_ne_vpliva f a c _).mp ((zveznost _ a).1.mp hc)
  exact not_tendsto_nhds_of_tendsto_atTop h _ h1.abs

/-- Razlaga, blok 7, pol: |I(r)| = P/(4πr²) raste čez vse meje, ko r → 0, zato nobena vrednost v 0 ne naredi zveznosti.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#pol-jakost
besedilo: »**pol**: vrednosti rastejo čez vse meje, kot $I$ pri $r = 0$.« -/
theorem pol_jakost (P : ℝ) (hP : 0 < P) : Tendsto (fun r : ℝ => P / (4 * π * r ^ 2)) (𝓝[≠] 0) atTop ∧
    ∀ c, ¬ ContinuousAt (Function.update (fun r : ℝ => P / (4 * π * r ^ 2)) 0 c) 0 := by
  have h : Tendsto (fun r : ℝ => P / (4 * π * r ^ 2)) (𝓝[≠] 0) atTop := by
    refine pol_atTop _ _ P hP tendsto_const_nhds (tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩)
    · have : Tendsto (fun r : ℝ => 4 * π * r ^ 2) (𝓝 0) (𝓝 (4 * π * 0 ^ 2)) :=
        (by fun_prop : Continuous fun r : ℝ => 4 * π * r ^ 2).tendsto 0
      simpa using this.mono_left nhdsWithin_le_nhds
    · exact eventually_nhdsWithin_of_forall fun r (hr : r ≠ 0) => by simp only [mem_Ioi]; positivity
  exact ⟨h, fun c => pol_ni_zvezna _ 0 c (tendsto_abs_atTop_atTop.comp h)⟩
example := pol_jakost 1 one_pos

/-- Razlaga, blok 7: polinomi, racionalne funkcije (kjer imenovalec ni 0), koreni (√ⁿ na [0, ∞), za lihe n na ℝ), sin,
cos, eksponentne (a > 0) in logaritemske funkcije (na (0, ∞)) so zvezne, kjer so definirane.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#elementarne
besedilo: »Polinomi, racionalne funkcije, koreni, $\sin x$, $\cos x$, eksponentna in logaritemska funkcija so zvezne povsod, kjer so definirane« -/
theorem elementarne : (∀ p : Polynomial ℝ, Continuous fun x => p.eval x) ∧
    (∀ p q : Polynomial ℝ, ContinuousOn (fun x => p.eval x / q.eval x) {x | q.eval x ≠ 0}) ∧
    (∀ (n : ℕ) (k : ℝ → ℝ), n ≠ 0 → (∀ x, 0 ≤ x → 0 ≤ k x ∧ k x ^ n = x) → ContinuousOn k (Ici 0)) ∧
    (∀ (n : ℕ) (k : ℝ → ℝ), Odd n → (∀ x, k x ^ n = x) → Continuous k) ∧
    Continuous sin ∧ Continuous cos ∧ (∀ a : ℝ, 0 < a → Continuous fun x : ℝ => a ^ x) ∧
    (∀ a : ℝ, 0 < a → a ≠ 1 → ContinuousOn (logb a) (Ioi 0)) := by
  refine ⟨fun p => p.continuous, fun p q => p.continuous.continuousOn.div q.continuous.continuousOn fun x hx => hx,
    fun n k hn hk => ?_, fun n k hn hk => ?_, continuous_sin, continuous_cos,
    fun a ha => continuous_const.rpow continuous_id fun _ => Or.inl ha.ne', fun a _ _ => ?_⟩
  · have hc : ContinuousOn (fun x : ℝ => x ^ (1 / (n:ℝ))) (Ici 0) :=
      (continuous_id.rpow_const fun _ => Or.inr (by positivity)).continuousOn
    refine hc.congr fun x hx => ?_
    obtain ⟨h0, h1⟩ := hk x hx
    have : (k x ^ n) ^ (1 / (n:ℝ)) = k x := by rw [one_div]; exact pow_rpow_inv_natCast h0 hn
    rw [h1] at this; exact this.symm
  · have hm : StrictMono fun x : ℝ => x ^ n := hn.strictMono_pow
    refine Monotone.continuous_of_surjective (fun x y hxy => ?_) fun y => ⟨y ^ n, hm.injective (hk _)⟩
    exact hm.le_iff_le.mp (by simpa only [hk] using hxy)
  · exact (continuousOn_log.mono (gt_podmn 0)).div_const _
example := elementarne.2.2.1 2 Real.sqrt two_ne_zero fun x hx => ⟨sqrt_nonneg x, sq_sqrt hx⟩
example := elementarne.2.2.2.1 1 id odd_one fun x => pow_one x
example := elementarne.2.2.2.2.2.2.2 2 two_pos (by norm_num)

/-- Razlaga, blok 8: √x je zvezna na [0, ∞) (v krajišču 0 šteje le desna limita).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#sqrt-zvezna
besedilo: »Zato je $\sqrt{x}$ zvezna na $[0, \infty)$« -/
theorem sqrt_zvezna : ContinuousOn Real.sqrt (Ici 0) := Real.continuous_sqrt.continuousOn

/-- Razlaga, blok 8, primer (in vrstica `resi: x^2-4=0`): x² − 4 = 0 natanko pri x = ±2;
f(x) = (x + 1)/(x² − 4) je zvezna, kjer je x² − 4 ≠ 0 (torej na (−∞, −2), (−2, 2), (2, ∞)),
in f(−1) = 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#intervali-zveznosti
besedilo: »Na primer $f(x) = \dfrac{x + 1}{x^2 - 4}$ ni definirana pri $x = -2$ in $x = 2$, zato je zvezna na intervalih $(-\infty, -2)$, $(-2, 2)$ in $(2, \infty)$. Ničla števca $x = -1$ ni nezveznost, tam je le $f(-1) = 0$.« -/
theorem intervali_zveznosti :
    (∀ x : ℝ, x ^ 2 - 4 = 0 ↔ x = -2 ∨ x = 2) ∧
      ContinuousOn (fun x : ℝ => (x + 1) / (x ^ 2 - 4)) {x | x ^ 2 - 4 ≠ 0} ∧
      ((-1 : ℝ) + 1) / ((-1) ^ 2 - 4) = 0 := by
  refine ⟨fun x => ?_, ?_, by norm_num⟩
  · rw [show x ^ 2 - 4 = (x + 2) * (x - 2) by ring, mul_eq_zero]
    constructor
    · rintro (h | h)
      · left; linarith
      · right; linarith
    · rintro (h | h)
      · left; linarith
      · right; linarith
  · exact ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx => hx

/-- Primer 1, koraki 1–4: pri x = 3 sta števec 9 − 9 = 0 in imenovalec 3 − 3 = 0;
(x² − 9)/(x − 3) = x + 3 za x ≠ 3 in lim_{x→3} (x² − 9)/(x − 3) = 3 + 3 = 6.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer1
besedilo: »Vstavimo $x = 3$: števec je $9 - 9 = 0$, imenovalec $3 - 3 = 0$. Dobimo $\frac{0}{0}$, zato moramo preoblikovati. 2. Razstavimo števec kot razliko kvadratov: $\dfrac{(x - 3)(x + 3)}{x - 3}$. 3. Okrajšamo $(x - 3)$; to smemo, ker je pri limiti $x \ne 3$. Ostane $x + 3$. 4. Vstavimo: $3 + 3 = 6$.« -/
theorem primer1 : (3:ℝ) ^ 2 - 9 = 0 ∧ (3:ℝ) - 3 = 0 ∧
    (∀ x : ℝ, x ≠ 3 → (x ^ 2 - 9) / (x - 3) = x + 3) ∧
    Tendsto (fun x : ℝ => (x ^ 2 - 9) / (x - 3)) (𝓝[≠] 3) (𝓝 6) := by
  have hk : ∀ x : ℝ, x ≠ 3 → (x ^ 2 - 9) / (x - 3) = x + 3 := fun x hx => by
    have : x - 3 ≠ 0 := sub_ne_zero.mpr hx
    rw [show x ^ 2 - 9 = (x - 3) * (x + 3) by ring]; field_simp
  refine ⟨by norm_num, by norm_num, hk, ?_⟩
  have := limita_okrajsaj _ (fun x => x + 3) 3 hk (by fun_prop)
  norm_num at this; exact this

example := primer1.2.2.1 0 (by norm_num)

/-- Primer 1, formula: x² − 9 = (x − 3)(x + 3), okrajšano (x ≠ 3) je količnik x + 3, vstavimo x = 3.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer1-formula
besedilo: »razstavimo in okrajšamo: $x^2 - 9 = (x - 3)(x + 3)$, nato vstavimo« -/
theorem primer1_formula : (∀ x : ℝ, x ^ 2 - 9 = (x - 3) * (x + 3)) ∧ (∀ x : ℝ, x ≠ 3 → (x ^ 2 - 9) / (x - 3) = x + 3) ∧
    Tendsto (fun x : ℝ => (x ^ 2 - 9) / (x - 3)) (𝓝[≠] 3) (𝓝 (3 + 3)) :=
  ⟨fun x => by ring, primer1.2.2.1, by convert primer1.2.2.2 using 2; norm_num⟩
example := primer1_formula.2.1 0 (by norm_num)

/-- Primer 1, korak 1: pri x = 3 je števec x² − 9 = 9 − 9 = 0 in imenovalec x − 3 = 3 − 3 = 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer1-vstavimo
besedilo: »Vstavimo $x = 3$: števec je $9 - 9 = 0$, imenovalec $3 - 3 = 0$. Dobimo $\frac{0}{0}$« -/
theorem primer1_vstavimo (x : ℝ) (hx : x = 3) :
    (x ^ 2 - 9 = 9 - 9 ∧ (9:ℝ) - 9 = 0) ∧ (x - 3 = 3 - 3 ∧ (3:ℝ) - 3 = 0) := by subst hx; norm_num
example := primer1_vstavimo 3 rfl

/-- Primer 1, korak 3: za x ≠ 3 smemo krajšati (x − 3), ostane x + 3.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer1-okrajsamo
besedilo: »Okrajšamo $(x - 3)$; to smemo, ker je pri limiti $x \ne 3$. Ostane $x + 3$.« -/
theorem primer1_okrajsamo (x : ℝ) (hx : x ≠ 3) : (x - 3) * (x + 3) / (x - 3) = x + 3 := mul_div_cancel_left₀ _ (sub_ne_zero.mpr hx)
example := primer1_okrajsamo 0 (by norm_num)

/-- Primer 1, korak 4: limita okrajšanega izraza x + 3 v 3 je 3 + 3 = 6.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer1-vstavi
besedilo: »Vstavimo: $3 + 3 = 6$.« -/
theorem primer1_vstavi : Tendsto (fun x : ℝ => x + 3) (𝓝[≠] 3) (𝓝 (3 + 3)) ∧ (3:ℝ) + 3 = 6 :=
  ⟨((by fun_prop : Continuous fun x : ℝ => x + 3).tendsto 3).mono_left nhdsWithin_le_nhds, by norm_num⟩

/-- Primer 1, odgovor: limita je 6, imenovalec pa je 0 natanko pri x = 3 (tam funkcija ni definirana).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer1-odgovor
besedilo: »Odgovor: limita je $6$, čeprav funkcija pri $x = 3$ ni definirana.« -/
theorem primer1_odgovor : Tendsto (fun x : ℝ => (x ^ 2 - 9) / (x - 3)) (𝓝[≠] 3) (𝓝 6) ∧
    ∀ x : ℝ, x - 3 = 0 ↔ x = 3 := ⟨primer1.2.2.2, fun _ => sub_eq_zero⟩

/-- Pogoste napake, »Krajšanje členov«: (x² − 9)/(x − 3) ni x − 3 (za x ≠ 3 je enako x + 3).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#krajsanje-clenov
besedilo: »Krajšanje členov namesto faktorjev.** »$\dfrac{x^2 - 9}{x - 3} = \dfrac{x^2}{x} - \dfrac{9}{3} = x - 3$« je napačno,« -/
theorem krajsanje_clenov (x : ℝ) (hx : x ≠ 3) : (x ^ 2 - 9) / (x - 3) ≠ x - 3 := by
  rw [primer1.2.2.1 x hx]; intro h; linarith

/-- Predpostavka trditve `krajsanje_clenov` se da izpolniti (x = 0). -/
example : (0 : ℝ) ≠ 3 := by norm_num

/-- Predpostavke trditve `krajsanje_clenov` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≠ 3 := by norm_num
  krajsanje_clenov (hx := w)

/-- Primer 2: (3x² − 5x)/(6x² + 1) = (3 − 5/x)/(6 + 1/x²) za x ≠ 0 in
lim_{x→∞} (3x² − 5x)/(6x² + 1) = 3/6 = 0,5.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer2
besedilo: »Delimo z $x^2$, najvišjo potenco v imenovalcu: $\dfrac{3 - \frac{5}{x}}{6 + \frac{1}{x^2}}$. 3. Ko gre $x \to \infty$, gresta $\frac{5}{x}$ in $\frac{1}{x^2}$ proti $0$. 4. Ostane $\dfrac{3}{6} = 0{,}5$.« -/
theorem primer2 : (∀ x : ℝ, x ≠ 0 → (3 * x ^ 2 - 5 * x) / (6 * x ^ 2 + 1) = (3 - 5 / x) / (6 + 1 / x ^ 2)) ∧
    Tendsto (fun x : ℝ => (3 * x ^ 2 - 5 * x) / (6 * x ^ 2 + 1)) atTop (𝓝 0.5) := by
  have hdel : ∀ x : ℝ, x ≠ 0 → (3 * x ^ 2 - 5 * x) / (6 * x ^ 2 + 1) = (3 - 5 / x) / (6 + 1 / x ^ 2) := by
    intro x hx
    have h1 : 6 * x ^ 2 + 1 ≠ 0 := by positivity
    have h2 : 6 + 1 / x ^ 2 ≠ 0 := by positivity
    field_simp
  refine ⟨hdel, ?_⟩
  have hi := tendsto_inv_atTop_zero (𝕜 := ℝ)
  have h : Tendsto (fun x : ℝ => (3 - 5 * x⁻¹) / (6 + (x⁻¹) ^ 2)) atTop (𝓝 ((3 - 5 * 0) / (6 + 0 ^ 2))) :=
    (tendsto_const_nhds.sub (hi.const_mul 5)).div (tendsto_const_nhds.add (hi.pow 2)) (by norm_num)
  rw [show (0.5 : ℝ) = (3 - 5 * 0) / (6 + 0 ^ 2) by norm_num]
  refine h.congr' ?_
  filter_upwards [eventually_ne_atTop 0] with x hx
  rw [hdel x hx]; simp [div_eq_mul_inv, inv_pow]

/-- Primer 3: ovojnica glasnosti s parametrom k (v(t) = (t² + t − 6)/(t − 2) za t < 2, k t − 3 za t ≥ 2). -/
noncomputable def v (k t : ℝ) : ℝ := if t < 2 then (t ^ 2 + t - 6) / (t - 2) else k * t - 3

example := primer2.1 1 one_ne_zero

/-- Primer 2, korak 3: ko gre x → ∞, gresta 5/x in 1/x² proti 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer2-cleni
besedilo: »Ko gre $x \to \infty$, gresta $\frac{5}{x}$ in $\frac{1}{x^2}$ proti $0$.« -/
theorem primer2_cleni : Tendsto (fun x : ℝ => 5 / x) atTop (𝓝 0) ∧ Tendsto (fun x : ℝ => 1 / x ^ 2) atTop (𝓝 0) :=
  ⟨by simpa using c_skozi_xn 5 1 one_pos, c_skozi_xn 1 2 two_pos⟩

/-- Primer 2, korak 4: limita (3 − 5/x)/(6 + 1/x²) je 3/6 = 0,5.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer2-ostane
besedilo: »Ostane $\dfrac{3}{6} = 0{,}5$.« -/
theorem primer2_ostane : Tendsto (fun x : ℝ => (3 - 5 / x) / (6 + 1 / x ^ 2)) atTop (𝓝 (3 / 6)) ∧ (3:ℝ) / 6 = 0.5 := by
  refine ⟨?_, by norm_num⟩
  have h : Tendsto (fun x : ℝ => (3 - 5 / x) / (6 + 1 / x ^ 2)) atTop (𝓝 ((3 - 0) / (6 + 0))) :=
    (tendsto_const_nhds.sub primer2_cleni.1).div (tendsto_const_nhds.add primer2_cleni.2) (by norm_num)
  rwa [sub_zero, add_zero] at h

/-- Primer 2, odgovor: limita je 0,5, zato gre razlika f(x) − 0,5 proti 0 (vodoravna asimptota y = 0,5).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer2-odgovor
besedilo: »Odgovor: limita je $0{,}5$. Graf ima vodoravno asimptoto $y = 0{,}5$.« -/
theorem primer2_odgovor : Tendsto (fun x : ℝ => (3 * x ^ 2 - 5 * x) / (6 * x ^ 2 + 1)) atTop (𝓝 0.5) ∧
    Tendsto (fun x : ℝ => (3 * x ^ 2 - 5 * x) / (6 * x ^ 2 + 1) - 0.5) atTop (𝓝 0) := ⟨primer2.2, by simpa using primer2.2.sub_const 0.5⟩

/-- Pogoste napake, »∞/∞ je 1«: v (3x² − 5x)/(6x² + 1) rasteta števec in imenovalec čez vse meje, količnik
imenovalca in števca gre proti 2 (imenovalec je približno dvakrat večji), limita je 0,5 in ne 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#napaka-nesk-nesk
besedilo: »Pri $\dfrac{3x^2 - 5x}{6x^2 + 1}$ oba dela rasteta, a imenovalec je pri velikih $x$ približno dvakrat večji od števca, zato je limita $0{,}5$« -/
theorem napaka_nesk_nesk : Tendsto (fun x : ℝ => 3 * x ^ 2 - 5 * x) atTop atTop ∧ Tendsto (fun x : ℝ => 6 * x ^ 2 + 1) atTop atTop ∧
    Tendsto (fun x : ℝ => (6 * x ^ 2 + 1) / (3 * x ^ 2 - 5 * x)) atTop (𝓝 2) ∧
    Tendsto (fun x : ℝ => (3 * x ^ 2 - 5 * x) / (6 * x ^ 2 + 1)) atTop (𝓝 0.5) ∧
    ¬ Tendsto (fun x : ℝ => (3 * x ^ 2 - 5 * x) / (6 * x ^ 2 + 1)) atTop (𝓝 1) := by
  refine ⟨?_, ?_, ?_, primer2.2, fun h => ?_⟩
  · refine tendsto_atTop_mono' _ ?_ tendsto_id
    filter_upwards [eventually_ge_atTop 2] with x hx
    simp only [id]; nlinarith
  · exact tendsto_atTop_add_const_right _ 1 ((tendsto_pow_atTop two_ne_zero).const_mul_atTop (by norm_num))
  · have h := primer2.2.inv₀ (by norm_num)
    rw [show (0.5:ℝ)⁻¹ = 2 by norm_num] at h
    exact h.congr fun x => inv_div _ _
  · have := tendsto_nhds_unique h primer2.2; norm_num at this

/-- Primer 3, koraki 1–2: t² + t − 6 = (t − 2)(t + 3) in leva limita v 2 je 2 + 3 = 5.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-leva
besedilo: »Leva limita: vstavljanje da $\frac{0}{0}$, zato razstavimo $t^2 + t - 6 = (t - 2)(t + 3)$. 2. Okrajšamo $(t - 2)$, ostane $t + 3$, zato je $\lim\limits_{t \to 2^-} v(t) = 2 + 3 = 5$.« -/
theorem primer3_leva (k : ℝ) : (∀ t : ℝ, t ^ 2 + t - 6 = (t - 2) * (t + 3)) ∧
    Tendsto (v k) (𝓝[<] 2) (𝓝 5) := by
  refine ⟨fun t => by ring, ?_⟩
  have : Tendsto (fun t : ℝ => t + 3) (𝓝[<] 2) (𝓝 (2 + 3)) :=
    tendsto_nhdsWithin_of_tendsto_nhds ((by fun_prop : Continuous fun t : ℝ => t + 3).tendsto 2)
  norm_num at this
  refine this.congr' (eventually_nhdsWithin_of_forall fun t (ht : t < 2) => ?_)
  have : t - 2 ≠ 0 := by linarith
  simp only [v, ht, ↓reduceIte]
  rw [show t ^ 2 + t - 6 = (t - 2) * (t + 3) by ring]; field_simp

/-- Primer 3, formula: v je zvezna v 2 natanko tedaj, ko sta leva in desna limita v 2 enaki v(2).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-formula
besedilo: »Zveznost pri $t = 2$: $\lim\limits_{t \to 2^-} v(t) = \lim\limits_{t \to 2^+} v(t) = v(2)$« -/
theorem primer3_formula (v : ℝ → ℝ) : ContinuousAt v 2 ↔ Tendsto v (𝓝[<] 2) (𝓝 (v 2)) ∧ Tendsto v (𝓝[>] 2) (𝓝 (v 2)) := tocka_stika v 2

/-- Primer 3, korak 1: pri t = 2 sta števec t² + t − 6 in imenovalec t − 2 enaka 0; t² + t − 6 = (t − 2)(t + 3).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-razstavimo
besedilo: »Leva limita: vstavljanje da $\frac{0}{0}$, zato razstavimo $t^2 + t - 6 = (t - 2)(t + 3)$.« -/
theorem primer3_razstavimo : (2:ℝ) ^ 2 + 2 - 6 = 0 ∧ (2:ℝ) - 2 = 0 ∧
    ∀ t : ℝ, t ^ 2 + t - 6 = (t - 2) * (t + 3) := ⟨by norm_num, by norm_num, fun t => by ring⟩

/-- Primer 3, korak 2: za t < 2 je v(t) = t + 3, zato je leva limita 2 + 3 = 5.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-okrajsamo
besedilo: »Okrajšamo $(t - 2)$, ostane $t + 3$, zato je $\lim\limits_{t \to 2^-} v(t) = 2 + 3 = 5$.« -/
theorem primer3_okrajsamo (k : ℝ) : (∀ t < 2, v k t = t + 3) ∧ Tendsto (v k) (𝓝[<] 2) (𝓝 (2 + 3)) ∧ (2:ℝ) + 3 = 5 := by
  refine ⟨fun t ht => ?_, ?_, by norm_num⟩
  · have h : t - 2 ≠ 0 := by linarith
    simp only [v, ht, ↓reduceIte]
    rw [(primer3_leva k).1 t, mul_div_cancel_left₀ _ h]
  · convert (primer3_leva k).2 using 2; norm_num
example := (primer3_okrajsamo 4).1 0 (by norm_num)

/-- Primer 3, korak 3: desna limita v 2 je enaka v(2) = 2k − 3.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-desna
besedilo: »Desni del je polinom, torej zvezen: desna limita je enaka $v(2) = 2k - 3$.« -/
theorem primer3_desna (k : ℝ) : Tendsto (v k) (𝓝[>] 2) (𝓝 (v k 2)) ∧ v k 2 = 2 * k - 3 := by
  have h2 : v k 2 = 2 * k - 3 := by simp [v]; ring
  refine ⟨?_, h2⟩
  have : Tendsto (fun t : ℝ => k * t - 3) (𝓝[>] 2) (𝓝 (k * 2 - 3)) :=
    tendsto_nhdsWithin_of_tendsto_nhds ((by fun_prop : Continuous fun t : ℝ => k * t - 3).tendsto 2)
  rw [h2, mul_comm 2 k]
  exact this.congr' (eventually_nhdsWithin_of_forall fun t (ht : 2 < t) => by simp [v, not_lt.mpr ht.le])

/-- Primer 3, koraki 3–6: v je zvezna pri t = 2 natanko tedaj, ko je 2k − 3 = 5, torej k = 4
(preizkus 4 · 2 − 3 = 5).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3
besedilo: »Desni del je polinom, torej zvezen: desna limita je enaka $v(2) = 2k - 3$. 4. Brez skoka morata biti enaki: $2k - 3 = 5$, od tod $2k = 8$ in $k = 4$. 5. Preizkus: $4 \cdot 2 - 3 = 5$, kar se ujema z levo limito. 6. Odgovor: pri $k = 4$ ovojnica nima skoka in zvočnik ne poči.« -/
theorem primer3 (k : ℝ) : ContinuousAt (v k) 2 ↔ k = 4 := by
  have hv2 : v k 2 = 2 * k - 3 := by simp [v]; ring
  constructor
  · intro h
    have h1 : Tendsto (v k) (𝓝[<] 2) (𝓝 (v k 2)) := h.tendsto.mono_left nhdsWithin_le_nhds
    have := tendsto_nhds_unique h1 (primer3_leva k).2
    rw [hv2] at this; linarith
  · rintro rfl
    rw [continuousAt_iff_continuous_left'_right']
    constructor
    · show Tendsto (v 4) (𝓝[<] 2) (𝓝 (v 4 2))
      rw [hv2]; norm_num; exact (primer3_leva 4).2
    · show Tendsto (v 4) (𝓝[>] 2) (𝓝 (v 4 2))
      have : Tendsto (fun t : ℝ => 4 * t - 3) (𝓝[>] 2) (𝓝 (4 * 2 - 3)) :=
        tendsto_nhdsWithin_of_tendsto_nhds ((by fun_prop : Continuous fun t : ℝ => 4 * t - 3).tendsto 2)
      rw [hv2]; norm_num at this ⊢
      refine this.congr' (eventually_nhdsWithin_of_forall fun t (ht : 2 < t) => ?_)
      simp [v, not_lt.mpr ht.le]

/-- Primer 3, korak 4: 2k − 3 = 5 ⇔ k = 4.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-k
besedilo: »Brez skoka morata biti enaki: $2k - 3 = 5$, od tod $2k = 8$ in $k = 4$.« -/
theorem primer3_k (k : ℝ) : 2 * k - 3 = 5 ↔ k = 4 := by constructor <;> intro h <;> linarith

/-- Primer 4: f(x) = x + 2 za x ≤ 0, (x + 6)/(3 − x) za x > 0. -/
noncomputable def f4 (x : ℝ) : ℝ := if x ≤ 0 then x + 2 else (x + 6) / (3 - x)

/-- Primer 3, korak 5: pri k = 4 je v(2) = 4 · 2 − 3 = 5, enako levi limiti.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-preizkus
besedilo: »Preizkus: $4 \cdot 2 - 3 = 5$, kar se ujema z levo limito.« -/
theorem primer3_preizkus : v 4 2 = 4 * 2 - 3 ∧ (4:ℝ) * 2 - 3 = 5 ∧ Tendsto (v 4) (𝓝[<] 2) (𝓝 5) := ⟨by simp [v], by norm_num, (primer3_leva 4).2⟩

/-- Primer 3, odgovor: pri k = 4 je v zvezna v 2 (brez skoka), pri vsakem drugem k ima skok.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer3-odgovor
besedilo: »pri $k = 4$ ovojnica nima skoka« -/
theorem primer3_odgovor : ContinuousAt (v 4) 2 ∧ ∀ k, k ≠ 4 → ¬ ContinuousAt (v k) 2 := ⟨(primer3 4).mpr rfl, fun k hk h => hk ((primer3 k).mp h)⟩
example := primer3_odgovor.2 0 (by norm_num)

/-- Primer 4, korak 4 (in vrstica `limita: (x+6)/(3-x)`): f(0) = 2, leva limita 2, desna (0 + 6)/(3 − 0) = 2,
zato je f zvezna v 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer4-stik
besedilo: »Točka stika $x = 0$: vrednost $f(0) = 0 + 2 = 2$, leva limita je $2$, desna pa $\dfrac{0 + 6}{3 - 0} = 2$. Vse tri se ujemajo, zato je $f$ v $0$ zvezna.« -/
theorem primer4_stik : f4 0 = 2 ∧ Tendsto f4 (𝓝[<] 0) (𝓝 2) ∧ Tendsto f4 (𝓝[>] 0) (𝓝 2) ∧
    ContinuousAt f4 0 := by
  have h0 : f4 0 = 2 := by simp [f4]
  have hl : Tendsto f4 (𝓝[<] 0) (𝓝 2) := by
    have : Tendsto (fun x : ℝ => x + 2) (𝓝[<] 0) (𝓝 (0 + 2)) :=
      tendsto_nhdsWithin_of_tendsto_nhds ((by fun_prop : Continuous fun x : ℝ => x + 2).tendsto 0)
    norm_num at this
    exact this.congr' (eventually_nhdsWithin_of_forall fun x (hx : x < 0) => by simp [f4, hx.le])
  have hr : Tendsto f4 (𝓝[>] 0) (𝓝 2) := by
    have : Tendsto (fun x : ℝ => (x + 6) / (3 - x)) (𝓝[>] 0) (𝓝 ((0 + 6) / (3 - 0))) :=
      tendsto_nhdsWithin_of_tendsto_nhds
        (((continuous_id.add continuous_const).tendsto 0).div
          ((continuous_const.sub continuous_id).tendsto 0) (by norm_num))
    norm_num at this
    exact this.congr' (eventually_nhdsWithin_of_forall fun x (hx : 0 < x) => by simp [f4, not_le.mpr hx])
  refine ⟨h0, hl, hr, ?_⟩
  rw [continuousAt_iff_continuous_left'_right']
  exact ⟨by rw [ContinuousWithinAt, h0]; exact hl, by rw [ContinuousWithinAt, h0]; exact hr⟩

/-- Primer 4, koraka 2–3 (in vrstica `resi: 3-x=0`): 3 − x = 0 natanko pri x = 3; pri x → 3 gre števec proti 9,
imenovalec proti 0 in |f(x)| raste čez vse meje (pol), zato f v 3 ni zvezna.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer4-pol
besedilo: »Imenovalec $3 - x$ je enak $0$ pri $x = 3$, ta točka pa leži v območju $x > 0$. Tam $f(3)$ ne obstaja, zato $f$ v $3$ ni zvezna. Na $(0, 3)$ in $(3, \infty)$ je zvezna. 3. Pri $x \to 3$ gre števec proti $9$, imenovalec proti $0$: absolutne vrednosti funkcije rastejo čez vse meje, to je pol.« -/
theorem primer4_pol : (∀ x : ℝ, 3 - x = 0 ↔ x = 3) ∧
    Tendsto (fun x => |f4 x|) (𝓝[≠] 3) atTop ∧ ¬ ContinuousAt f4 3 := by
  have hpol : Tendsto (fun x => |f4 x|) (𝓝[≠] 3) atTop := by
    have hnum : Tendsto (fun x : ℝ => |x + 6|) (𝓝[≠] 3) (𝓝 9) := by
      have : Tendsto (fun x : ℝ => |x + 6|) (𝓝 3) (𝓝 |3 + 6|) :=
        (by fun_prop : Continuous fun x : ℝ => |x + 6|).tendsto 3
      norm_num at this
      exact this.mono_left nhdsWithin_le_nhds
    have hden : Tendsto (fun x : ℝ => |3 - x|) (𝓝[≠] 3) (𝓝[>] 0) := by
      rw [tendsto_nhdsWithin_iff]
      refine ⟨?_, eventually_nhdsWithin_of_forall fun x (hx : x ≠ 3) => ?_⟩
      · have : Tendsto (fun x : ℝ => |3 - x|) (𝓝 3) (𝓝 |3 - 3|) :=
          (by fun_prop : Continuous fun x : ℝ => |3 - x|).tendsto 3
        norm_num at this
        exact this.mono_left nhdsWithin_le_nhds
      · simp only [mem_Ioi, abs_pos]; exact sub_ne_zero.mpr (Ne.symm hx)
    have := pol_atTop _ _ 9 (by norm_num) hnum hden
    refine this.congr' ?_
    filter_upwards [nhdsWithin_le_nhds (Ioi_mem_nhds (show (0:ℝ) < 3 by norm_num))] with x hx
    simp only [mem_Ioi] at hx
    simp [f4, not_le.mpr hx, abs_div]
  refine ⟨fun x => by constructor <;> intro h <;> linarith, hpol, fun h => ?_⟩
  have h1 : Tendsto (fun x => |f4 x|) (𝓝[≠] 3) (𝓝 |f4 3|) :=
    (h.tendsto.abs).mono_left nhdsWithin_le_nhds
  exact not_tendsto_nhds_of_tendsto_atTop hpol _ h1

/-- Primer 4, odgovor: f je zvezna na (−∞, 3) in na (3, ∞).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer4-intervali
besedilo: »Odgovor: $f$ je zvezna na intervalih $(-\infty, 3)$ in $(3, \infty)$; edina nezveznost je pol pri $x = 3$.« -/
theorem primer4_intervali : ContinuousOn f4 (Iio 3) ∧ ContinuousOn f4 (Ioi 3) := by
  have hat : ∀ x : ℝ, x ≠ 3 → ContinuousAt f4 x := by
    intro x hx
    rcases lt_trichotomy x 0 with h | h | h
    · have e : (fun x : ℝ => x + 2) =ᶠ[𝓝 x] f4 := by
        filter_upwards [Iio_mem_nhds h] with y hy
        simp [f4, le_of_lt (show y < 0 from hy)]
      exact ((by fun_prop : Continuous fun x : ℝ => x + 2).continuousAt).congr e
    · rw [h]; exact primer4_stik.2.2.2
    · have e : (fun x : ℝ => (x + 6) / (3 - x)) =ᶠ[𝓝 x] f4 := by
        filter_upwards [Ioi_mem_nhds h] with y hy
        simp [f4, not_le.mpr (show 0 < y from hy)]
      have hd : (3:ℝ) - x ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
      exact (((continuous_id.add continuous_const).continuousAt).div
        ((continuous_const.sub continuous_id).continuousAt) hd).congr e
  exact ⟨fun x hx => (hat x (ne_of_lt hx)).continuousWithinAt,
    fun x hx => (hat x (ne_of_gt hx)).continuousWithinAt⟩

/-- Primer 4, korak 1: na (−∞, 0) je f(x) = x + 2 in je zvezna.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer4-levi
besedilo: »Levi del $x + 2$ je polinom, zato je $f$ zvezna na $(-\infty, 0)$.« -/
theorem primer4_levi : (∀ x < 0, f4 x = x + 2) ∧ ContinuousOn f4 (Iio 0) :=
  ⟨fun x hx => by simp [f4, hx.le], primer4_intervali.1.mono fun x (hx : x < 0) => show x < 3 by linarith⟩
example := primer4_levi.1 (-1) (by norm_num)

/-- Primer 4, korak 2: na x > 0 je f(x) = (x + 6)/(3 − x), imenovalec je 0 natanko pri x = 3 > 0; nobena vrednost v 3
ne naredi f zvezne v 3; na (0, 3) in (3, ∞) je f zvezna.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer4-desni
besedilo: »Desni del je racionalna funkcija. Imenovalec $3 - x$ je enak $0$ pri $x = 3$, ta točka pa leži v območju $x > 0$. Tam $f(3)$ ne obstaja, zato $f$ v $3$ ni zvezna. Na $(0, 3)$ in $(3, \infty)$ je zvezna.« -/
theorem primer4_desni : (∀ x > 0, f4 x = (x + 6) / (3 - x)) ∧ (∀ x : ℝ, 3 - x = 0 ↔ x = 3) ∧ (0:ℝ) < 3 ∧
    (∀ c, ¬ ContinuousAt (Function.update f4 3 c) 3) ∧ ContinuousOn f4 (Ioo 0 3) ∧ ContinuousOn f4 (Ioi 3) :=
  ⟨fun x hx => by simp [f4, not_le.mpr hx], primer4_pol.1, by norm_num,
    fun c => pol_ni_zvezna f4 3 c primer4_pol.2.1,
    primer4_intervali.1.mono fun _ hx => hx.2, primer4_intervali.2⟩
example := primer4_desni.1 1 one_pos

/-- Primer 4, korak 3: pri x → 3 gre števec x + 6 proti 9, imenovalec 3 − x proti 0 in |f(x)| čez vse meje (pol).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer4-stevec
besedilo: »Pri $x \to 3$ gre števec proti $9$, imenovalec proti $0$: absolutne vrednosti funkcije rastejo čez vse meje, to je pol.« -/
theorem primer4_stevec : Tendsto (fun x : ℝ => x + 6) (𝓝[≠] 3) (𝓝 9) ∧
    Tendsto (fun x : ℝ => 3 - x) (𝓝[≠] 3) (𝓝 0) ∧ Tendsto (fun x => |f4 x|) (𝓝[≠] 3) atTop := by
  refine ⟨?_, ?_, primer4_pol.2.1⟩
  · convert ((by fun_prop : Continuous fun x : ℝ => x + 6).tendsto 3).mono_left nhdsWithin_le_nhds using 2; norm_num
  · convert ((by fun_prop : Continuous fun x : ℝ => 3 - x).tendsto 3).mono_left nhdsWithin_le_nhds using 2; norm_num

/-- Primer 5 (premisli): √4 − 2 = 0, 4 − 4 = 0; (√x − 2)(√x + 2) = x − 4 za x ≥ 0 in
lim_{x→4} (√x − 2)/(x − 4) = 1/(2 + 2) = 1/4 = 0,25.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer5
besedilo: »Po krajšanju ostane $\dfrac{1}{\sqrt{x} + 2}$. Pri $x = 4$: $\dfrac{1}{2 + 2} = \dfrac{1}{4} = 0{,}25$.« -/
theorem primer5 : √(4:ℝ) - 2 = 0 ∧ (4:ℝ) - 4 = 0 ∧
    (∀ x : ℝ, 0 ≤ x → (√x - 2) * (√x + 2) = x - 4) ∧
    Tendsto (fun x : ℝ => (√x - 2) / (x - 4)) (𝓝[≠] 4) (𝓝 0.25) := by
  have h4 : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  have hr : ∀ x : ℝ, 0 ≤ x → (√x - 2) * (√x + 2) = x - 4 := fun x hx => by
    have := sq_sqrt hx; nlinarith
  refine ⟨by rw [h4]; norm_num, by norm_num, hr, ?_⟩
  have hc : ContinuousAt (fun x : ℝ => 1 / (√x + 2)) 4 :=
    ((continuous_const.div (continuous_sqrt.add continuous_const)
      (fun x => (add_pos_of_nonneg_of_pos (sqrt_nonneg _) two_pos).ne')).continuousAt)
  have ht : Tendsto (fun x : ℝ => 1 / (√x + 2)) (𝓝[≠] 4) (𝓝 (1 / (√4 + 2))) :=
    hc.tendsto.mono_left nhdsWithin_le_nhds
  rw [h4, show (1 / (2 + 2) : ℝ) = 0.25 by norm_num] at ht
  refine ht.congr' ?_
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Ioi_mem_nhds (show (0:ℝ) < 4 by norm_num))]
    with x hx hpos
  have hx4 : x - 4 ≠ 0 := sub_ne_zero.mpr hx
  have h2 : √x - 2 ≠ 0 := by intro h; apply hx4; rw [← hr x (le_of_lt hpos), h, zero_mul]
  rw [← hr x (le_of_lt hpos)]
  field_simp

example := primer5.2.2.1 1 zero_le_one

/-- Primer 5, formula: (√x − 2)(√x + 2) = x − 4 za vsak x ≥ 0 (kjer je √x definiran).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer5-formula
besedilo: »Ulomek razširimo s $\sqrt{x} + 2$: $(\sqrt{x} - 2)(\sqrt{x} + 2) = x - 4$.« -/
theorem primer5_formula (x : ℝ) (hx : 0 ≤ x) : (√x - 2) * (√x + 2) = x - 4 := primer5.2.2.1 x hx
example := primer5_formula 1 zero_le_one

/-- Primer 5, korak 1: pri x = 4 sta √4 − 2 = 0 in 4 − 4 = 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer5-vstavimo
besedilo: »Vstavimo $x = 4$: $\sqrt{4} - 2 = 0$ in $4 - 4 = 0$. Spet $\frac{0}{0}$.« -/
theorem primer5_vstavimo (x : ℝ) (hx : x = 4) : √x - 2 = 0 ∧ x - 4 = 0 := by subst hx; exact ⟨primer5.1, primer5.2.1⟩
example := primer5_vstavimo 4 rfl

/-- Primer 5, korak 2: po razširitvi s √x + 2 je ulomek (x − 4)/((x − 4)(√x + 2)) (x ≥ 0, x ≠ 4: sicer ulomka ni).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#primer5-razsirimo
besedilo: »Razširimo s $\sqrt{x} + 2$. Števec postane $x - 4$, ulomek pa $\dfrac{x - 4}{(x - 4)(\sqrt{x} + 2)}$.« -/
theorem primer5_razsirimo (x : ℝ) (hx : 0 ≤ x) (_h4 : x ≠ 4) :
    (√x - 2) / (x - 4) = ((√x - 2) * (√x + 2)) / ((x - 4) * (√x + 2)) ∧
      ((√x - 2) * (√x + 2)) / ((x - 4) * (√x + 2)) = (x - 4) / ((x - 4) * (√x + 2)) :=
  ⟨(mul_div_mul_right _ _ (add_pos_of_nonneg_of_pos (sqrt_nonneg _) two_pos).ne').symm, by rw [primer5_formula x hx]⟩
example := primer5_razsirimo 1 zero_le_one (by norm_num)

/-- Pogoste napake, »0/0 je 0 (ali 1)«: v primeru 1 vstavljanje da 0/0, limita pa je 6 in ni ne 0 ne 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#napaka-nic-nic
besedilo: »Vstavljanje v Primeru 1 da $\frac{0}{0}$, limita pa je $6$« -/
theorem napaka_nic_nic : ((3:ℝ) ^ 2 - 9 = 0 ∧ (3:ℝ) - 3 = 0) ∧ Tendsto (fun x : ℝ => (x ^ 2 - 9) / (x - 3)) (𝓝[≠] 3) (𝓝 6) ∧
    ¬ Tendsto (fun x : ℝ => (x ^ 2 - 9) / (x - 3)) (𝓝[≠] 3) (𝓝 0) ∧
    ¬ Tendsto (fun x : ℝ => (x ^ 2 - 9) / (x - 3)) (𝓝[≠] 3) (𝓝 1) := by
  refine ⟨⟨primer1.1, primer1.2.1⟩, primer1.2.2.2, fun h => ?_, fun h => ?_⟩ <;>
  · have := tendsto_nhds_unique h primer1.2.2.2; norm_num at this

/-- Matura, naloga 1 (in vrstica `limita`): pri x = 1 sta števec 1 + 2 − 3 = 0 in imenovalec 1 − 1 = 0;
x² + 2x − 3 = (x − 1)(x + 3), x² − 1 = (x − 1)(x + 1); po krajšanju (x + 3)/(x + 1) in limita
(1 + 3)/(1 + 1) = 2.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura1
besedilo: »Vstavimo $x = 1$: števec je $1 + 2 - 3 = 0$, imenovalec $1 - 1 = 0$. Dobimo nedoločeni izraz $\frac{0}{0}$, zato izraz preoblikujemo. 2. Razstavimo: $x^2 + 2x - 3 = (x - 1)(x + 3)$ in $x^2 - 1 = (x - 1)(x + 1)$. 3. Okrajšamo $(x - 1)$, kar smemo, ker je pri limiti $x \ne 1$: ostane $\dfrac{x + 3}{x + 1}$. 4. Vstavimo: $\dfrac{1 + 3}{1 + 1} = 2$.« -/
theorem matura1 : (1:ℝ) + 2 - 3 = 0 ∧ (1:ℝ) - 1 = 0 ∧
    (∀ x : ℝ, x ^ 2 + 2 * x - 3 = (x - 1) * (x + 3) ∧ x ^ 2 - 1 = (x - 1) * (x + 1)) ∧
    Tendsto (fun x : ℝ => (x ^ 2 + 2 * x - 3) / (x ^ 2 - 1)) (𝓝[≠] 1) (𝓝 2) := by
  refine ⟨by norm_num, by norm_num, fun x => ⟨by ring, by ring⟩, ?_⟩
  have hc : ContinuousAt (fun x : ℝ => (x + 3) / (x + 1)) 1 :=
    ((continuous_id.add continuous_const).continuousAt).div
      ((continuous_id.add continuous_const).continuousAt) (by norm_num)
  have ht : Tendsto (fun x : ℝ => (x + 3) / (x + 1)) (𝓝[≠] 1) (𝓝 ((1 + 3) / (1 + 1))) :=
    hc.tendsto.mono_left nhdsWithin_le_nhds
  norm_num at ht
  refine ht.congr' ?_
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Ioi_mem_nhds (show (0:ℝ) < 1 by norm_num))]
    with x hx hpos
  have h1 : x - 1 ≠ 0 := sub_ne_zero.mpr hx
  have h2 : x + 1 ≠ 0 := by simp only [mem_Ioi] at hpos; linarith
  rw [show x ^ 2 + 2 * x - 3 = (x - 1) * (x + 3) by ring, show x ^ 2 - 1 = (x - 1) * (x + 1) by ring]
  field_simp

/-- Matura, naloga 1, korak 1: pri x = 1 je števec 1 + 2 − 3 = 0 in imenovalec 1 − 1 = 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura1-vstavimo
besedilo: »Vstavimo $x = 1$: števec je $1 + 2 - 3 = 0$, imenovalec $1 - 1 = 0$. Dobimo nedoločeni izraz $\frac{0}{0}$« -/
theorem matura1_vstavimo (x : ℝ) (hx : x = 1) : (x ^ 2 + 2 * x - 3 = 1 + 2 - 3 ∧ (1:ℝ) + 2 - 3 = 0) ∧
    (x ^ 2 - 1 = 1 - 1 ∧ (1:ℝ) - 1 = 0) := by subst hx; norm_num
example := matura1_vstavimo 1 rfl

/-- Matura, naloga 1, korak 2: razcepa števca in imenovalca.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura1-razstavimo
besedilo: »Razstavimo: $x^2 + 2x - 3 = (x - 1)(x + 3)$ in $x^2 - 1 = (x - 1)(x + 1)$.« -/
theorem matura1_razstavimo (x : ℝ) : x ^ 2 + 2 * x - 3 = (x - 1) * (x + 3) ∧ x ^ 2 - 1 = (x - 1) * (x + 1) := ⟨by ring, by ring⟩

/-- Matura, naloga 1, korak 3: za x ≠ 1 (in x ≠ −1, kjer je imenovalec 0) ostane (x + 3)/(x + 1).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura1-okrajsamo
besedilo: »Okrajšamo $(x - 1)$, kar smemo, ker je pri limiti $x \ne 1$: ostane $\dfrac{x + 3}{x + 1}$.« -/
theorem matura1_okrajsamo (x : ℝ) (h1 : x ≠ 1) (h2 : x ≠ -1) : x ^ 2 - 1 ≠ 0 ∧ (x ^ 2 + 2 * x - 3) / (x ^ 2 - 1) = (x + 3) / (x + 1) := by
  have h1' : x - 1 ≠ 0 := sub_ne_zero.mpr h1
  have h2' : x + 1 ≠ 0 := fun h => h2 (by linarith)
  obtain ⟨e1, e2⟩ := matura1_razstavimo x
  rw [e1, e2]; exact ⟨mul_ne_zero h1' h2', mul_div_mul_left _ _ h1'⟩
example := matura1_okrajsamo 0 (by norm_num) (by norm_num)

/-- Matura, naloga 1, korak 4: limita je (1 + 3)/(1 + 1) = 2.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura1-vstavi
besedilo: »Vstavimo: $\dfrac{1 + 3}{1 + 1} = 2$.« -/
theorem matura1_vstavi : Tendsto (fun x : ℝ => (x ^ 2 + 2 * x - 3) / (x ^ 2 - 1)) (𝓝[≠] 1) (𝓝 ((1 + 3) / (1 + 1))) ∧
    ((1:ℝ) + 3) / (1 + 1) = 2 := by
  have h : ((1:ℝ) + 3) / (1 + 1) = 2 := by norm_num
  rw [h]; exact ⟨matura1.2.2.2, rfl⟩

/-- Matura, naloga 2 a): x² − x − 2 = (x − 2)(x + 1) je 0 natanko pri x = 2 ali x = −1, zato
D_f = ℝ ∖ {−1, 2}.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura2a
besedilo: »a) Imenovalec razstavimo: $x^2 - x - 2 = (x - 2)(x + 1)$. Enak je $0$ pri $x = 2$ in $x = -1$, zato je $D_f = \mathbb{R} \setminus \{-1, 2\}$.« -/
theorem matura2a (x : ℝ) : x ^ 2 - x - 2 = (x - 2) * (x + 1) ∧ (x ^ 2 - x - 2 = 0 ↔ x = 2 ∨ x = -1) := by
  have h : x ^ 2 - x - 2 = (x - 2) * (x + 1) := by ring
  refine ⟨h, ?_⟩
  rw [h, mul_eq_zero]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; linarith
    · right; linarith

/-- Matura, naloga 2 b) (in vrstica `enako`): 2 · 4 − 8 = 0; 2x² − 8 = 2(x − 2)(x + 2) in na D_f je
f(x) = 2(x + 2)/(x + 1).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura2-okrajsano
besedilo: »b) Pri $x = 2$ sta števec $2 \cdot 4 - 8 = 0$ in imenovalec enaka $0$, zato preoblikujemo. Števec: $2x^2 - 8 = 2(x - 2)(x + 2)$. Po krajšanju $(x - 2)$ ostane $\dfrac{2(x + 2)}{x + 1}$.« -/
theorem matura2_okrajsano (x : ℝ) (h1 : x - 2 ≠ 0) (h2 : x + 1 ≠ 0) :
    (2:ℝ) * 4 - 8 = 0 ∧ 2 * x ^ 2 - 8 = 2 * (x - 2) * (x + 2) ∧
      (2 * x ^ 2 - 8) / (x ^ 2 - x - 2) = 2 * (x + 2) / (x + 1) := by
  refine ⟨by norm_num, by ring, ?_⟩
  rw [(matura2a x).1, show 2 * x ^ 2 - 8 = 2 * (x - 2) * (x + 2) by ring]
  field_simp

/-- Predpostavke trditve `matura2_okrajsano` se dajo izpolniti (x = 0). -/
example : (0:ℝ) - 2 ≠ 0 ∧ (0:ℝ) + 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `matura2_okrajsano` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) - 2 ≠ 0 ∧ (0:ℝ) + 1 ≠ 0 := by norm_num
  matura2_okrajsano (h1 := w.1) (h2 := w.2)

/-- Matura, naloga 2 b) (in vrstica `limita ... | 2 | 8/3`): lim_{x→2} f(x) = 2 · 4/3 = 8/3; pri x = 2 je
imenovalec 0 (luknja), z dodatkom f(2) = 8/3 pa je funkcija tam zvezna.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura2b
besedilo: »b) $\lim\limits_{x \to 2} f(x) = \dfrac{2 \cdot 4}{3} = \dfrac{8}{3}$. Limita obstaja, vrednost $f(2)$ pa ne, zato ima $f$ pri $x = 2$ luknjo; zakrpamo jo z dodatkom $f(2) = \frac{8}{3}$.« -/
theorem matura2b : Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) (𝓝[≠] 2) (𝓝 (8 / 3)) ∧
    (2 * 4 / 3 : ℝ) = 8 / 3 ∧ (2:ℝ) ^ 2 - 2 - 2 = 0 ∧
    ContinuousAt (Function.update (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) 2 (8 / 3)) 2 := by
  refine and_iff_left_of_imp (fun h => ⟨by norm_num, by norm_num, continuousAt_update_same.2 h⟩) |>.2 ?_
  have hc : ContinuousAt (fun x : ℝ => 2 * (x + 2) / (x + 1)) 2 :=
    ((continuous_const.mul (continuous_id.add continuous_const)).continuousAt).div
      ((continuous_id.add continuous_const).continuousAt) (by norm_num)
  have ht : Tendsto (fun x : ℝ => 2 * (x + 2) / (x + 1)) (𝓝[≠] 2) (𝓝 (2 * (2 + 2) / (2 + 1))) :=
    hc.tendsto.mono_left nhdsWithin_le_nhds
  norm_num at ht
  refine ht.congr' ?_
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Ioi_mem_nhds (show (0:ℝ) < 2 by norm_num))]
    with x hx hpos
  simp only [mem_Ioi] at hpos
  rw [(matura2_okrajsano x (sub_ne_zero.mpr hx) (by linarith)).2.2]

/-- Matura, naloga 2 c): pri x → −1 gre števec 2(x + 2) proti 2 > 0; leva limita je −∞, desna +∞
(pol, navpična asimptota x = −1).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura2c
besedilo: »c) Za $x$ blizu $-1$ je $f(x) = \dfrac{2(x + 2)}{x + 1}$. Števec gre proti $2 \cdot 1 = 2 > 0$, imenovalec proti $0$. Z leve je $x + 1 < 0$, zato $\lim\limits_{x \to -1^-} f(x) = -\infty$; z desne je $x + 1 > 0$, zato $\lim\limits_{x \to -1^+} f(x) = +\infty$.« -/
theorem matura2c :
    Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) (𝓝[<] (-1)) atBot ∧
      Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) (𝓝[>] (-1)) atTop := by
  have hnum : Tendsto (fun x : ℝ => 2 * (x + 2)) (𝓝 (-1)) (𝓝 2) := by
    have : Tendsto (fun x : ℝ => 2 * (x + 2)) (𝓝 (-1)) (𝓝 (2 * (-1 + 2))) :=
      (by fun_prop : Continuous fun x : ℝ => 2 * (x + 2)).tendsto (-1)
    norm_num at this; exact this
  have hden0 : Tendsto (fun x : ℝ => x + 1) (𝓝 (-1)) (𝓝 0) := by
    have : Tendsto (fun x : ℝ => x + 1) (𝓝 (-1)) (𝓝 (-1 + 1)) :=
      (by fun_prop : Continuous fun x : ℝ => x + 1).tendsto (-1)
    norm_num at this; exact this
  have hnear : ∀ᶠ x in 𝓝 (-1 : ℝ), x - 2 ≠ 0 := by
    filter_upwards [Iio_mem_nhds (show (-1:ℝ) < 2 by norm_num)] with x hx
    simp only [mem_Iio] at hx; linarith
  constructor
  · have hden : Tendsto (fun x : ℝ => x + 1) (𝓝[<] (-1)) (𝓝[<] 0) := by
      rw [tendsto_nhdsWithin_iff]
      exact ⟨hden0.mono_left nhdsWithin_le_nhds,
        eventually_nhdsWithin_of_forall fun x (hx : x < -1) => by simp only [mem_Iio]; linarith⟩
    refine (pol_atBot _ _ 2 (by norm_num) (hnum.mono_left nhdsWithin_le_nhds) hden).congr' ?_
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hnear] with x hx h2
    simp only [mem_Iio] at hx
    rw [(matura2_okrajsano x h2 (by linarith)).2.2]
  · have hden : Tendsto (fun x : ℝ => x + 1) (𝓝[>] (-1)) (𝓝[>] 0) := by
      rw [tendsto_nhdsWithin_iff]
      exact ⟨hden0.mono_left nhdsWithin_le_nhds,
        eventually_nhdsWithin_of_forall fun x (hx : -1 < x) => by simp only [mem_Ioi]; linarith⟩
    refine (pol_atTop _ _ 2 (by norm_num) (hnum.mono_left nhdsWithin_le_nhds) hden).congr' ?_
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hnear] with x hx h2
    simp only [mem_Ioi] at hx
    rw [(matura2_okrajsano x h2 (by linarith)).2.2]

/-- Matura, naloga 2 d) (in vrstica `limita ... | oo | 2`): f(x) = (2 − 8/x²)/(1 − 1/x − 2/x²) in
lim_{x→∞} f(x) = 2/1 = 2 (vodoravna asimptota y = 2).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura2d
besedilo: »d) Števec in imenovalec delimo z $x^2$: $\dfrac{2 - \frac{8}{x^2}}{1 - \frac{1}{x} - \frac{2}{x^2}}$. Ulomki z $x$ v imenovalcu gredo proti $0$, zato je limita $\dfrac{2}{1} = 2$.« -/
theorem matura2d : Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) atTop (𝓝 2) := by
  have hi := tendsto_inv_atTop_zero (𝕜 := ℝ)
  have h : Tendsto (fun x : ℝ => (2 - 8 * (x⁻¹) ^ 2) / (1 - x⁻¹ - 2 * (x⁻¹) ^ 2)) atTop
      (𝓝 ((2 - 8 * 0 ^ 2) / (1 - 0 - 2 * 0 ^ 2))) :=
    (tendsto_const_nhds.sub ((hi.pow 2).const_mul 8)).div
      ((tendsto_const_nhds.sub hi).sub ((hi.pow 2).const_mul 2)) (by norm_num)
  norm_num at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 2] with x hx
  have hx0 : x ≠ 0 := by linarith
  have hd : x ^ 2 - x - 2 ≠ 0 := by rw [(matura2a x).1]; exact mul_ne_zero (by linarith) (by linarith)
  have hd' : 1 - x⁻¹ - 2 * (x⁻¹) ^ 2 ≠ 0 := by
    rw [show 1 - x⁻¹ - 2 * (x⁻¹) ^ 2 = (x ^ 2 - x - 2) / x ^ 2 by field_simp]
    exact div_ne_zero hd (by positivity)
  field_simp

/-- Matura, naloga 3: f(x) = sin 2x / x za x < 0, f(0) = c, b(√(x + 4) − 2)/x za x > 0. -/
noncomputable def f3 (b c x : ℝ) : ℝ :=
  if x < 0 then sin (2 * x) / x else if x = 0 then c else b * (√(x + 4) - 2) / x

/-- Pomožno: |f(x)| raste čez vse meje, ko x → −1 (z obeh strani), za f(x) = (2x² − 8)/(x² − x − 2).
pomozno -/
theorem matura2_abs : Tendsto (fun x : ℝ => |(2 * x ^ 2 - 8) / (x ^ 2 - x - 2)|) (𝓝[≠] (-1)) atTop := by
  rw [← nhdsLT_sup_nhdsGT, tendsto_sup]
  exact ⟨tendsto_abs_atBot_atTop.comp matura2c.1, tendsto_abs_atTop_atTop.comp matura2c.2⟩

/-- Matura, naloga 2 c), korak 5: pri x = −1 je imenovalec 0 in |f(x)| raste čez vse meje (pol, navpična asimptota x = −1).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura2c-pol
besedilo: »c) Pri $x = -1$ je pol, navpična asimptota je $x = -1$.« -/
theorem matura2c_pol : (-1:ℝ) ^ 2 - (-1) - 2 = 0 ∧ Tendsto (fun x : ℝ => |(2 * x ^ 2 - 8) / (x ^ 2 - x - 2)|) (𝓝[≠] (-1)) atTop ∧
    ∀ c, ¬ ContinuousAt (Function.update (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) (-1) c) (-1) :=
  ⟨by norm_num, matura2_abs, fun c => pol_ni_zvezna _ _ c matura2_abs⟩

/-- Matura, naloga 2, odgovor: a) imenovalec ni 0 natanko na ℝ ∖ {−1, 2}; b) limita v 2 je 8/3, točka 2 pa ni v D_f
(luknja); c) leva limita v −1 je −∞, desna +∞ (asimptota x = −1); d) limita v ∞ je 2, f(x) − 2 → 0 (asimptota y = 2).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura2-odgovor
besedilo: »Odgovor: a) $D_f = \mathbb{R} \setminus \{-1, 2\}$; b) limita je $\frac{8}{3}$, pri $x = 2$ je luknja; c) leva limita je $-\infty$, desna $+\infty$, asimptota $x = -1$; d) limita je $2$, vodoravna asimptota je $y = 2$.« -/
theorem matura2_odgovor : {x : ℝ | x ^ 2 - x - 2 ≠ 0} = univ \ {-1, 2} ∧
    (Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) (𝓝[≠] 2) (𝓝 (8 / 3)) ∧
      (2:ℝ) ∉ {x : ℝ | x ^ 2 - x - 2 ≠ 0}) ∧
    (Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) (𝓝[<] (-1)) atBot ∧
      Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) (𝓝[>] (-1)) atTop) ∧
    Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2)) atTop (𝓝 2) ∧
    Tendsto (fun x : ℝ => (2 * x ^ 2 - 8) / (x ^ 2 - x - 2) - 2) atTop (𝓝 0) := by
  refine ⟨?_, ⟨matura2b.1, fun h => h (by norm_num)⟩, matura2c, matura2d, by simpa using matura2d.sub_const 2⟩
  ext x
  have h := (matura2a x).2
  simp only [mem_ofPred_eq, Set.mem_sdiff, mem_univ, true_and, mem_insert_iff, mem_singleton_iff, ne_eq, h]
  tauto

/-- Matura, naloga 3 a), koraka 1–2 (in vrstica `limita: sin(2*x)/x`): sin 2x / x = 2 · sin 2x/(2x) za
x ≠ 0 in lim_{x→0} sin 2x / x = 2 · 1 = 2 (dvostranska, torej tudi leva limita).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3a
besedilo: »a) Za $x < 0$ ulomek pomnožimo in delimo z $2$: $\dfrac{\sin 2x}{x} = 2 \cdot \dfrac{\sin 2x}{2x}$. Zdaj je v imenovalcu isti kot $2x$ kot v sinusu. Ko gre $x \to 0$, gre tudi $2x \to 0$, zato se po znani limiti $\lim\limits_{x \to 0} \dfrac{\sin x}{x} = 1$, v kateri namesto $x$ stoji $2x$, ulomek $\dfrac{\sin 2x}{2x}$ približuje $1$. (Sam $\dfrac{\sin 2x}{x}$ ne gre proti $1$, ker kot v sinusu ($2x$) ni enak imenovalcu ($x$).) 2. a) $\lim\limits_{x \to 0^-} f(x) = 2 \cdot 1 = 2$.« -/
theorem matura3a : (∀ x : ℝ, x ≠ 0 → sin (2 * x) / x = 2 * (sin (2 * x) / (2 * x))) ∧
    Tendsto (fun x : ℝ => sin (2 * x) / x) (𝓝[≠] 0) (𝓝 2) := by
  have hk : ∀ x : ℝ, x ≠ 0 → sin (2 * x) / x = 2 * (sin (2 * x) / (2 * x)) := fun x hx => by
    field_simp
  refine ⟨hk, ?_⟩
  have h2 : Tendsto (fun x : ℝ => 2 * x) (𝓝[≠] 0) (𝓝[≠] 0) := by
    rw [tendsto_nhdsWithin_iff]
    refine ⟨?_, eventually_nhdsWithin_of_forall fun x (hx : x ≠ 0) => by
      simp only [mem_compl_iff, mem_singleton_iff]; exact mul_ne_zero two_ne_zero hx⟩
    have : Tendsto (fun x : ℝ => 2 * x) (𝓝 0) (𝓝 (2 * 0)) := (continuous_const.mul continuous_id).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds
  have := (limita_sinc.comp h2).const_mul 2
  norm_num at this
  refine this.congr' (eventually_nhdsWithin_of_forall fun x hx => ?_)
  exact (hk x hx).symm

example := matura3a.1 1 one_ne_zero

/-- Matura, naloga 3 a), korak 1: za x < 0 je sin 2x / x = 2 · sin 2x/(2x); ko x → 0, gre 2x → 0 in sin 2x/(2x) → 1; sin 2x / x sam ne gre proti 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3a-korak1
besedilo: »a) Za $x < 0$ ulomek pomnožimo in delimo z $2$: $\dfrac{\sin 2x}{x} = 2 \cdot \dfrac{\sin 2x}{2x}$. Zdaj je v imenovalcu isti kot $2x$ kot v sinusu. Ko gre $x \to 0$, gre tudi $2x \to 0$, zato se po znani limiti $\lim\limits_{x \to 0} \dfrac{\sin x}{x} = 1$, v kateri namesto $x$ stoji $2x$, ulomek $\dfrac{\sin 2x}{2x}$ približuje $1$. (Sam $\dfrac{\sin 2x}{x}$ ne gre proti $1$, ker kot v sinusu ($2x$) ni enak imenovalcu ($x$).)« -/
theorem matura3a_korak1 : (∀ x < 0, sin (2 * x) / x = 2 * (sin (2 * x) / (2 * x))) ∧ Tendsto (fun x : ℝ => 2 * x) (𝓝[≠] 0) (𝓝[≠] 0) ∧
    Tendsto (fun x : ℝ => sin (2 * x) / (2 * x)) (𝓝[≠] 0) (𝓝 1) ∧
    ¬ Tendsto (fun x : ℝ => sin (2 * x) / x) (𝓝[≠] 0) (𝓝 1) := by
  have h2 : Tendsto (fun x : ℝ => 2 * x) (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, eventually_nhdsWithin_of_forall fun x hx => mul_ne_zero two_ne_zero hx⟩
    simpa using ((by fun_prop : Continuous fun x : ℝ => 2 * x).tendsto 0).mono_left nhdsWithin_le_nhds
  refine ⟨fun x hx => matura3a.1 x hx.ne, h2, limita_sinc.comp h2, fun h => ?_⟩
  have := tendsto_nhds_unique h matura3a.2; norm_num at this
example := matura3a_korak1.1 (-1) (by norm_num)

/-- Matura, naloga 3 a), korak 2: leva limita f v 0 je 2 · 1 = 2 (za vsak b in vsako vrednost v 0).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3a-leva
besedilo: »a) $\lim\limits_{x \to 0^-} f(x) = 2 \cdot 1 = 2$.« -/
theorem matura3a_leva (b c : ℝ) : Tendsto (f3 b c) (𝓝[<] 0) (𝓝 (2 * 1)) ∧ (2:ℝ) * 1 = 2 := by
  refine ⟨?_, by norm_num⟩
  rw [mul_one]
  exact (matura3a.2.mono_left (nhdsWithin_mono _ (lt_podmn 0))).congr'
    (eventually_nhdsWithin_of_forall fun x (hx : x < 0) => by simp [f3, hx])

/-- Matura, naloga 3 b), koraki 3–5 (in vrstica `limita: (sqrt(x+4)-2)/x`):
(√(x + 4) − 2)(√(x + 4) + 2) = x za x ≥ −4; po krajšanju b/(√(x + 4) + 2) in
lim_{x→0} b(√(x + 4) − 2)/x = b/(√4 + 2) = b/4.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3b
besedilo: »b) Vstavljanje da $\frac{0}{0}$, zato ulomek razširimo s $\sqrt{x + 4} + 2$: $\dfrac{b\,(\sqrt{x + 4} - 2)(\sqrt{x + 4} + 2)}{x\,(\sqrt{x + 4} + 2)} = \dfrac{b\,(x + 4 - 4)}{x\,(\sqrt{x + 4} + 2)}$. 4. b) Okrajšamo $x$ (pri limiti je $x \ne 0$): ostane $\dfrac{b}{\sqrt{x + 4} + 2}$. 5. b) $\lim\limits_{x \to 0^+} f(x) = \dfrac{b}{\sqrt{4} + 2} = \dfrac{b}{4}$.« -/
theorem matura3b (b : ℝ) : (∀ x : ℝ, -4 ≤ x → (√(x + 4) - 2) * (√(x + 4) + 2) = x + 4 - 4) ∧
    Tendsto (fun x : ℝ => b * (√(x + 4) - 2) / x) (𝓝[≠] 0) (𝓝 (b / 4)) := by
  have hr : ∀ x : ℝ, -4 ≤ x → (√(x + 4) - 2) * (√(x + 4) + 2) = x + 4 - 4 := fun x hx => by
    have := sq_sqrt (show 0 ≤ x + 4 by linarith); nlinarith
  refine ⟨hr, ?_⟩
  have h4 : √((0:ℝ) + 4) = 2 := by rw [show (0:ℝ) + 4 = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  have hc : ContinuousAt (fun x : ℝ => b / (√(x + 4) + 2)) 0 :=
    (continuous_const.div ((continuous_sqrt.comp (continuous_id.add continuous_const)).add continuous_const)
      (fun x => (add_pos_of_nonneg_of_pos (sqrt_nonneg _) two_pos).ne')).continuousAt
  have ht : Tendsto (fun x : ℝ => b / (√(x + 4) + 2)) (𝓝[≠] 0) (𝓝 (b / (√(0 + 4) + 2))) :=
    hc.tendsto.mono_left nhdsWithin_le_nhds
  rw [h4, show (2:ℝ) + 2 = 4 by norm_num] at ht
  refine ht.congr' ?_
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Ioi_mem_nhds (show (-4:ℝ) < 0 by norm_num))]
    with x hx hpos
  simp only [mem_Ioi] at hpos
  have hs : √(x + 4) + 2 ≠ 0 := (add_pos_of_nonneg_of_pos (sqrt_nonneg _) two_pos).ne'
  have hx0 : x ≠ 0 := hx
  rw [show b * (√(x + 4) - 2) / x = b * ((√(x + 4) - 2) * (√(x + 4) + 2)) / (x * (√(x + 4) + 2)) by
    field_simp, hr x hpos.le]
  field_simp; ring

example := (matura3b 1).1 0 (by norm_num)

/-- Matura, naloga 3 b), korak 3: pri x = 0 sta števec in imenovalec 0; za x ≥ −4, x ≠ 0 je razširjeni ulomek enak b(x + 4 − 4)/(x(√(x + 4) + 2)).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3b-razsirimo
besedilo: »b) Vstavljanje da $\frac{0}{0}$, zato ulomek razširimo s $\sqrt{x + 4} + 2$: $\dfrac{b\,(\sqrt{x + 4} - 2)(\sqrt{x + 4} + 2)}{x\,(\sqrt{x + 4} + 2)} = \dfrac{b\,(x + 4 - 4)}{x\,(\sqrt{x + 4} + 2)}$.« -/
theorem matura3b_razsirimo (b : ℝ) : b * (√(0 + 4) - 2) = 0 ∧ ∀ x : ℝ, x ≠ 0 → -4 ≤ x →
    b * (√(x + 4) - 2) / x = b * (√(x + 4) - 2) * (√(x + 4) + 2) / (x * (√(x + 4) + 2)) ∧
      b * (√(x + 4) - 2) * (√(x + 4) + 2) / (x * (√(x + 4) + 2)) = b * (x + 4 - 4) / (x * (√(x + 4) + 2)) := by
  refine ⟨by rw [zero_add, primer5.1, mul_zero], fun x _ hx => ⟨?_, by rw [mul_assoc, (matura3b b).1 x hx]⟩⟩
  exact (mul_div_mul_right _ _ (add_pos_of_nonneg_of_pos (sqrt_nonneg _) two_pos).ne').symm
example := (matura3b_razsirimo 1).2 1 one_ne_zero (by norm_num)

/-- Matura, naloga 3 b), korak 4: za x ≠ 0 smemo krajšati x, ostane b/(√(x + 4) + 2).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3b-okrajsamo
besedilo: »b) Okrajšamo $x$ (pri limiti je $x \ne 0$): ostane $\dfrac{b}{\sqrt{x + 4} + 2}$.« -/
theorem matura3b_okrajsamo (b x : ℝ) (hx : x ≠ 0) (h4 : -4 ≤ x) : b * (x + 4 - 4) / (x * (√(x + 4) + 2)) = b / (√(x + 4) + 2) ∧
      b * (√(x + 4) - 2) / x = b / (√(x + 4) + 2) := by
  have h : b * (x + 4 - 4) / (x * (√(x + 4) + 2)) = b / (√(x + 4) + 2) := by
    rw [add_sub_cancel_right, mul_comm b x, mul_div_mul_left _ _ hx]
  obtain ⟨h1, h2⟩ := (matura3b_razsirimo b).2 x hx h4
  exact ⟨h, h1.trans (h2.trans h)⟩
example := matura3b_okrajsamo 1 1 one_ne_zero (by norm_num)

/-- Matura, naloga 3 b), korak 5: desna limita f v 0 je b/(√4 + 2) = b/4.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3b-desna
besedilo: »b) $\lim\limits_{x \to 0^+} f(x) = \dfrac{b}{\sqrt{4} + 2} = \dfrac{b}{4}$.« -/
theorem matura3b_desna (b c : ℝ) : Tendsto (f3 b c) (𝓝[>] 0) (𝓝 (b / (√4 + 2))) ∧ b / (√4 + 2) = b / 4 := by
  have h : b / (√4 + 2) = b / 4 := by rw [sub_eq_zero.mp primer5.1]; norm_num
  refine ⟨?_, h⟩
  rw [h]
  exact ((matura3b b).2.mono_left (nhdsWithin_mono _ (gt_podmn 0))).congr'
    (eventually_nhdsWithin_of_forall fun x (hx : 0 < x) => by simp [f3, not_lt.mpr hx.le, hx.ne'])

/-- Matura, naloga 3 c): f je zvezna v 0 natanko tedaj, ko je b = 8 in f(0) = 2 (b/4 = 2).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3c
besedilo: »c) Iz $\dfrac{b}{4} = 2$ sledi $b = 8$. Tedaj je $\lim\limits_{x \to 0} f(x) = 2$, zato mora biti $f(0) = 2$.« -/
theorem matura3c (b c : ℝ) : ContinuousAt (f3 b c) 0 ↔ b = 8 ∧ c = 2 := by
  have hc0 : f3 b c 0 = c := by simp [f3]
  have hl : Tendsto (f3 b c) (𝓝[<] 0) (𝓝 2) := by
    refine (matura3a.2.mono_left (nhdsWithin_mono _ (lt_podmn 0))).congr'
      (eventually_nhdsWithin_of_forall fun x (hx : x < 0) => ?_)
    simp [f3, hx]
  have hr : Tendsto (f3 b c) (𝓝[>] 0) (𝓝 (b / 4)) := by
    refine ((matura3b b).2.mono_left (nhdsWithin_mono _ (gt_podmn 0))).congr'
      (eventually_nhdsWithin_of_forall fun x (hx : 0 < x) => ?_)
    simp [f3, not_lt.mpr hx.le, hx.ne']
  rw [continuousAt_iff_continuous_left'_right', ContinuousWithinAt, ContinuousWithinAt, hc0]
  constructor
  · rintro ⟨h1, h2⟩
    have e1 := tendsto_nhds_unique h1 hl
    have e2 := tendsto_nhds_unique h2 hr
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    refine ⟨hl, ?_⟩
    norm_num at hr; exact hr

/-- Matura, naloga 3 d) (in vrstici `limita: 8*(sqrt(x+4)-2)/x`): pri b = 8, f(0) = 2 je f zvezna na ℝ,
za x > 0 je f(x) = 8/(√(x + 4) + 2) in lim_{x→∞} f(x) = 0; dvostranska limita 8(√(x + 4) − 2)/x v 0 je 2.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3d
besedilo: »d) Za $x < 0$ je $f$ količnik zveznih funkcij z neničelnim imenovalcem, za $x > 0$ prav tako (koren je definiran za $x \ge -4$). V točki $0$ je $f$ zvezna po c), zato je zvezna na vsem $\mathbb{R}$. 9. d) Za $x > 0$ je $f(x) = \dfrac{8}{\sqrt{x + 4} + 2}$. Imenovalec raste čez vse meje, zato je $\lim\limits_{x \to \infty} f(x) = 0$.« -/
theorem matura3d : Continuous (f3 8 2) ∧ Tendsto (f3 8 2) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => 8 * (√(x + 4) - 2) / x) (𝓝[≠] 0) (𝓝 2) := by
  have hkr : ∀ x : ℝ, 0 < x → f3 8 2 x = 8 / (√(x + 4) + 2) := by
    intro x hx
    have hs : √(x + 4) + 2 ≠ 0 := (add_pos_of_nonneg_of_pos (sqrt_nonneg _) two_pos).ne'
    have := (matura3b 8).1 x (by linarith)
    simp only [f3, not_lt.mpr hx.le, hx.ne', ↓reduceIte]
    rw [div_eq_div_iff hx.ne' hs]
    nlinarith
  refine ⟨continuous_iff_continuousAt.mpr fun x => ?_, ?_, ?_⟩
  · rcases lt_trichotomy x 0 with h | h | h
    · have e : (fun x : ℝ => sin (2 * x) / x) =ᶠ[𝓝 x] f3 8 2 := by
        filter_upwards [Iio_mem_nhds h] with y hy
        simp [f3, show y < 0 from hy]
      exact ((((continuous_sin.comp (continuous_const.mul continuous_id)).continuousAt).div
        continuousAt_id h.ne)).congr e
    · rw [h]; exact (matura3c 8 2).mpr ⟨rfl, rfl⟩
    · have e : (fun x : ℝ => 8 / (√(x + 4) + 2)) =ᶠ[𝓝 x] f3 8 2 := by
        filter_upwards [Ioi_mem_nhds h] with y hy
        exact (hkr y hy).symm
      exact ((continuous_const.div ((continuous_sqrt.comp (continuous_id.add continuous_const)).add
        continuous_const) (fun x => (add_pos_of_nonneg_of_pos (sqrt_nonneg _) two_pos).ne')).continuousAt).congr e
  · have hden : Tendsto (fun x : ℝ => √(x + 4) + 2) atTop atTop :=
      tendsto_atTop_add_const_right _ 2
        ((tendsto_sqrt_atTop).comp (tendsto_atTop_add_const_right _ 4 tendsto_id))
    refine (hden.const_div_atTop 8).congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    exact (hkr x hx).symm
  · have := (matura3b 8).2; norm_num at this; exact this

/-- Matura, naloga 3 d), korak 8: za x < 0 je f(x) = sin 2x / x z x ≠ 0, za x > 0 je f(x) = 8(√(x + 4) − 2)/x z x ≠ 0
in x ≥ −4; na obeh delih je f zvezna, v 0 tudi, zato je zvezna na vsem ℝ.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3d-zvezna
besedilo: »d) Za $x < 0$ je $f$ količnik zveznih funkcij z neničelnim imenovalcem, za $x > 0$ prav tako (koren je definiran za $x \ge -4$). V točki $0$ je $f$ zvezna po c), zato je zvezna na vsem $\mathbb{R}$.« -/
theorem matura3d_zvezna : (∀ x < 0, f3 8 2 x = sin (2 * x) / x ∧ x ≠ 0) ∧
    (∀ x > 0, f3 8 2 x = 8 * (√(x + 4) - 2) / x ∧ x ≠ 0 ∧ -4 ≤ x) ∧ (∀ x : ℝ, 0 ≤ x + 4 ↔ -4 ≤ x) ∧
    ContinuousOn (f3 8 2) (Iio 0) ∧ ContinuousOn (f3 8 2) (Ioi 0) ∧ ContinuousAt (f3 8 2) 0 ∧
    Continuous (f3 8 2) :=
  ⟨fun x hx => ⟨by simp [f3, hx], hx.ne⟩,
    fun x hx => ⟨by simp [f3, not_lt.mpr (le_of_lt hx), ne_of_gt hx], ne_of_gt hx, by linarith⟩,
    fun x => by constructor <;> intro h <;> linarith, matura3d.1.continuousOn, matura3d.1.continuousOn,
    matura3d.1.continuousAt, matura3d.1⟩
example := And.intro (matura3d_zvezna.1 (-1) (by norm_num)) (matura3d_zvezna.2.1 1 one_pos)

/-- Matura, naloga 3 d), korak 9: za x > 0 je f(x) = 8/(√(x + 4) + 2), imenovalec raste čez vse meje, limita v ∞ je 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3d-neskoncno
besedilo: »d) Za $x > 0$ je $f(x) = \dfrac{8}{\sqrt{x + 4} + 2}$. Imenovalec raste čez vse meje, zato je $\lim\limits_{x \to \infty} f(x) = 0$.« -/
theorem matura3d_neskoncno : (∀ x > 0, f3 8 2 x = 8 / (√(x + 4) + 2)) ∧
    Tendsto (fun x : ℝ => √(x + 4) + 2) atTop atTop ∧ Tendsto (f3 8 2) atTop (𝓝 0) :=
  ⟨fun x hx => (matura3d_zvezna.2.1 x hx).1.trans (matura3b_okrajsamo 8 x (ne_of_gt hx) (by linarith)).2,
    tendsto_atTop_add_const_right _ 2 (tendsto_sqrt_atTop.comp (tendsto_atTop_add_const_right _ 4 tendsto_id)),
    matura3d.2.1⟩
example := matura3d_neskoncno.1 1 one_pos

/-- Matura, naloga 3, odgovor: leva limita v 0 je 2, desna b/4; f je zvezna v 0 natanko pri b = 8 in f(0) = 2, tedaj je zvezna na ℝ in ima v neskončnosti limito 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3-odgovor
besedilo: »Odgovor: leva limita je $2$, desna $\frac{b}{4}$; $f$ je zvezna v $0$ pri $b = 8$ in $f(0) = 2$, tedaj je zvezna na $\mathbb{R}$, njena limita v neskončnosti pa je $0$.« -/
theorem matura3_odgovor : (∀ b c, Tendsto (f3 b c) (𝓝[<] 0) (𝓝 2) ∧ Tendsto (f3 b c) (𝓝[>] 0) (𝓝 (b / 4))) ∧
    (∀ b c, ContinuousAt (f3 b c) 0 ↔ b = 8 ∧ c = 2) ∧ Continuous (f3 8 2) ∧ Tendsto (f3 8 2) atTop (𝓝 0) := by
  refine ⟨fun b c => ⟨?_, ?_⟩, matura3c, matura3d.1, matura3d.2.1⟩
  · have h := (matura3a_leva b c).1; rwa [mul_one] at h
  · have h := matura3b_desna b c; rw [h.2] at h; exact h.1

/-- Matura, naloga 3 c), korak 7: b/4 = 2 ⇔ b = 8.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#matura3-b
besedilo: »c) Iz $\dfrac{b}{4} = 2$ sledi $b = 8$.« -/
theorem matura3_b (b : ℝ) : b / 4 = 2 ↔ b = 8 := by constructor <;> intro h <;> linarith

/-- Ustno vprašanje 2: lim_{x→0} 1/x² = ∞ (pol, navpična asimptota).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#ena-skozi-x2
besedilo: »$\lim\limits_{x \to 0} \frac{1}{x^2} = \infty$« -/
theorem ena_skozi_x2 : Tendsto (fun x : ℝ => 1 / x ^ 2) (𝓝[≠] 0) atTop := by
  refine pol_atTop _ _ 1 one_pos tendsto_const_nhds ?_
  rw [tendsto_nhdsWithin_iff]
  refine ⟨?_, eventually_nhdsWithin_of_forall fun x (hx : x ≠ 0) => by
    simp only [mem_Ioi]; positivity⟩
  have : Tendsto (fun x : ℝ => x ^ 2) (𝓝 0) (𝓝 (0 ^ 2)) := (continuous_pow 2).tendsto 0
  simpa using this.mono_left nhdsWithin_le_nhds

/-- Ustno vprašanje 3 in »Drugače: Bolj natančno«: za 0 < x < π/2 je sin x < x < tan x in zato
cos x < sin x / x < 1; zaradi sodosti isto velja za −π/2 < x < 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#sendvic
besedilo: »Za $0 < x < \frac{\pi}{2}$ na enotski krožnici primerjamo ploščine dveh trikotnikov in krožnega izseka, kar da $\sin x < x < \tan x$. Neenakosti delimo s pozitivnim $\sin x$ in vzamemo obratne vrednosti, pa dobimo $\cos x < \frac{\sin x}{x} < 1$. Ker je $\frac{\sin x}{x}$ soda funkcija, ista neenakost velja tudi za $-\frac{\pi}{2} < x < 0$.« -/
theorem sendvic (x : ℝ) (h0 : 0 < |x|) (h1 : |x| < π / 2) : cos x < sin x / x ∧ sin x / x < 1 := by
  have key : ∀ y : ℝ, 0 < y → y < π / 2 → cos y < sin y / y ∧ sin y / y < 1 := by
    intro y hy hy2
    have hs := sin_lt hy
    have ht := lt_tan hy hy2
    have hc : 0 < cos y := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], hy2⟩
    rw [tan_eq_sin_div_cos, lt_div_iff₀ hc] at ht
    constructor
    · rw [lt_div_iff₀ hy]; linarith
    · rw [div_lt_one hy]; exact hs
  rcases lt_or_gt_of_ne (abs_pos.mp h0) with h | h
  · have := key (-x) (by linarith) (by rw [abs_of_neg h] at h1; linarith)
    rwa [cos_neg, sinc_soda] at this
  · exact key x h (by rwa [abs_of_pos h] at h1)

/-- Predpostavke trditve `sendvic` se dajo izpolniti (x = 1). -/
example : (0:ℝ) < |1| ∧ |(1:ℝ)| < π / 2 := by
  rw [abs_one]; exact ⟨one_pos, by linarith [pi_gt_three]⟩

/-- Predpostavke trditve `sendvic` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < |1| ∧ |(1:ℝ)| < π / 2 := by
    rw [abs_one]; exact ⟨one_pos, by linarith [pi_gt_three]⟩
  sendvic (h0 := w.1) (h1 := w.2)

/-- Drugače, bolj natančno: lim_{x→a} f(x) = L natanko tedaj, ko za vsak ε > 0 obstaja δ > 0, da iz 0 < |x − a| < δ sledi |f(x) − L| < ε.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#definicija-epsilon-delta
besedilo: »$\lim\limits_{x \to a} f(x) = L$ pomeni: za vsak $\varepsilon > 0$ obstaja $\delta > 0$, da iz $0 < |x - a| < \delta$ sledi $|f(x) - L| < \varepsilon$.« -/
theorem definicija_epsilon_delta (f : ℝ → ℝ) (a L : ℝ) : Tendsto f (𝓝[≠] a) (𝓝 L) ↔
    ∀ ε > 0, ∃ δ > 0, ∀ x, 0 < |x - a| ∧ |x - a| < δ → |f x - L| < ε := by
  rw [Metric.tendsto_nhdsWithin_nhds]
  simp only [Real.dist_eq, mem_compl_iff, mem_singleton_iff, abs_pos, sub_ne_zero, ne_eq, and_imp]
example := (definicija_epsilon_delta (fun x => sin x / x) 0 1).mp limita_sinc 1 one_pos

/-- Drugače, bolj natančno: sin x < x < tan x in zato cos x < sin x / x < 1 za 0 < x < π/2, zaradi sodosti drugi par
neenakosti tudi za −π/2 < x < 0; cos x → 1 in izrek o sendviču dasta limito 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#sendvic-natancno
besedilo: »$\sin x < x < \tan x$. Delimo s $\sin x$ in vzamemo obratne vrednosti: $\cos x < \dfrac{\sin x}{x} < 1$. Ulomek je soda funkcija, zato isto velja za $-\frac{\pi}{2} < x < 0$. Ker gre $\cos x \to 1$, je ulomek »stisnjen« med dve funkciji z limito $1$, zato ima tudi sam limito $1$ (izrek o sendviču)« -/
theorem sendvic_natancno : (∀ x : ℝ, 0 < x → x < π / 2 → (sin x < x ∧ x < tan x) ∧ cos x < sin x / x ∧ sin x / x < 1) ∧
    (∀ x : ℝ, -(π / 2) < x → x < 0 → cos x < sin x / x ∧ sin x / x < 1) ∧
    Tendsto cos (𝓝[≠] 0) (𝓝 1) ∧ Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) := by
  have hc : Tendsto cos (𝓝[≠] 0) (𝓝 1) := by
    simpa using (continuous_cos.tendsto 0).mono_left nhdsWithin_le_nhds
  refine ⟨fun x h0 h1 => ⟨⟨sin_lt h0, lt_tan h0 h1⟩, sendvic x (abs_pos.mpr h0.ne') (by rwa [abs_of_pos h0])⟩,
    fun x h0 h1 => sendvic x (abs_pos.mpr h1.ne) (by rw [abs_of_neg h1]; linarith), hc, ?_⟩
  have hn : ∀ᶠ x : ℝ in 𝓝[≠] 0, cos x < sin x / x ∧ sin x / x < 1 := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Ioo_mem_nhds (show -(π / 2) < (0:ℝ) by
      linarith [pi_pos]) (show (0:ℝ) < π / 2 by linarith [pi_pos]))] with x hx h
    exact sendvic x (abs_pos.mpr hx) (abs_lt.mpr h)
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' hc tendsto_const_nhds (hn.mono fun x h => h.1.le)
    (hn.mono fun x h => h.2.le)
example := And.intro (sendvic_natancno.1 1 one_pos (by linarith [pi_gt_three]))
  (sendvic_natancno.2.1 (-1) (by linarith [pi_gt_three]) (by norm_num))

/-- Drugače, bolj natančno: |2x + 1 − 7| = 2|x − 3| in z δ = ε/2 je lim_{x→3} (2x + 1) = 7 po
definiciji ε-δ.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#epsilon-delta
besedilo: »Primer: $\lim\limits_{x \to 3} (2x + 1) = 7$. Velja $|2x + 1 - 7| = 2\,|x - 3|$. Če izberemo $\delta = \dfrac{\varepsilon}{2}$, iz $|x - 3| < \delta$ sledi $|2x + 1 - 7| < 2 \cdot \dfrac{\varepsilon}{2} = \varepsilon$.« -/
theorem epsilon_delta : (∀ x : ℝ, |2 * x + 1 - 7| = 2 * |x - 3|) ∧
    ∀ ε > 0, ∃ δ > 0, ∀ x : ℝ, 0 < |x - 3| → |x - 3| < δ → |2 * x + 1 - 7| < ε := by
  have he : ∀ x : ℝ, |2 * x + 1 - 7| = 2 * |x - 3| := fun x => by
    rw [show 2 * x + 1 - 7 = 2 * (x - 3) by ring, abs_mul]; norm_num
  refine ⟨he, fun ε hε => ⟨ε / 2, by positivity, fun x _ hx => ?_⟩⟩
  rw [he]; linarith

example := epsilon_delta.2 1 one_pos

/-- Preveri se, vprašanje 1, prvi napačni odgovor: funkcija s skokom ima vrednost v(2) (tu 7 pri k = 5), pa v 2 ni zvezna.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz1-vrednost
besedilo: »funkcija s skokom ima $v(2)$« -/
theorem kviz1_vrednost : v 5 2 = 7 ∧ ¬ ContinuousAt (v 5) 2 := ⟨by norm_num [v], primer3_odgovor.2 5 (by norm_num)⟩

/-- Preveri se, vprašanje 1, drugi napačni odgovor: pri k = 5 leva limita obstaja (5), desna je drugačna (7), zato limite ni.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz1-leva
besedilo: »Desna limita je lahko drugačna; potem limite ni« -/
theorem kviz1_leva : Tendsto (v 5) (𝓝[<] 2) (𝓝 5) ∧ Tendsto (v 5) (𝓝[>] 2) (𝓝 7) ∧ ¬ ∃ L, Tendsto (v 5) (𝓝[≠] 2) (𝓝 L) := by
  have h := (primer3_desna 5).1
  rw [kviz1_vrednost.1] at h
  exact ⟨(primer3_leva 5).2, h, (skok_nezveznost.1 (v 5) 2 5 7 (primer3_leva 5).2 h (by norm_num)).2⟩

/-- Preveri se, vprašanje 1, tretji napačni odgovor: vrednost 0 in zveznost sta neodvisni (k = 3/2: v(2) = 0 in ni zvezna; k = 4: v(2) = 5 ≠ 0 in je zvezna).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz1-nic
besedilo: »Vrednost $0$ nima nobene zveze z zveznostjo« -/
theorem kviz1_nic : (v (3 / 2) 2 = 0 ∧ ¬ ContinuousAt (v (3 / 2)) 2) ∧ v 4 2 ≠ 0 ∧ ContinuousAt (v 4) 2 :=
  ⟨⟨by norm_num [v], primer3_odgovor.2 _ (by norm_num)⟩, by norm_num [v], primer3_odgovor.1⟩

/-- Preveri se, vprašanje 2: A = lim_{x→∞} (2x + 1)/(x − 3) = 2, B = 1, C = lim_{x→2} (x² − 4)/(x − 2) = 4;
torej B < A < C.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz2
besedilo: »$B = 1$, $A = \dfrac{2}{1} = 2$ (deljenje z $x$), $C = 4$ (razstavljanje $(x - 2)(x + 2)$).« -/
theorem kviz2 : Tendsto (fun x : ℝ => (2 * x + 1) / (x - 3)) atTop (𝓝 2) ∧
    Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) ∧
    Tendsto (fun x : ℝ => (x ^ 2 - 4) / (x - 2)) (𝓝[≠] 2) (𝓝 4) ∧ (1:ℝ) < 2 ∧ (2:ℝ) < 4 := by
  refine ⟨?_, limita_sinc, ?_, by norm_num, by norm_num⟩
  · have hi := tendsto_inv_atTop_zero (𝕜 := ℝ)
    have h : Tendsto (fun x : ℝ => (2 + x⁻¹) / (1 - 3 * x⁻¹)) atTop (𝓝 ((2 + 0) / (1 - 3 * 0))) :=
      (tendsto_const_nhds.add hi).div (tendsto_const_nhds.sub (hi.const_mul 3)) (by norm_num)
    norm_num at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 3] with x hx
    have hx0 : x ≠ 0 := by linarith
    have h3 : x - 3 ≠ 0 := by linarith
    have h3' : 1 - 3 * x⁻¹ ≠ 0 := by
      rw [show 1 - 3 * x⁻¹ = (x - 3) / x by field_simp]; exact div_ne_zero h3 hx0
    field_simp
  · have hk : ∀ x : ℝ, x ≠ 2 → (x ^ 2 - 4) / (x - 2) = x + 2 := fun x hx => by
      have : x - 2 ≠ 0 := sub_ne_zero.mpr hx
      rw [show x ^ 2 - 4 = (x - 2) * (x + 2) by ring]; field_simp
    have := limita_okrajsaj _ (fun x => x + 2) 2 hk (by fun_prop)
    norm_num at this; exact this

/-- Preveri se, vprašanje 2, napačna pot C = 0: tedaj bi bilo C < B < A (0 < 1 < 2), a C = 2 + 2 = 4 in ne 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz2-c
besedilo: »Tako dobiš, če $C$ izračunaš kot $\frac{0}{0} = 0$. Po razstavljanju je $C = 2 + 2 = 4$.« -/
theorem kviz2_c : ((0:ℝ) < 1 ∧ (1:ℝ) < 2) ∧ ((2:ℝ) ^ 2 - 4 = 0 ∧ (2:ℝ) - 2 = 0) ∧ (∀ x : ℝ, x ^ 2 - 4 = (x - 2) * (x + 2)) ∧
    Tendsto (fun x : ℝ => (x ^ 2 - 4) / (x - 2)) (𝓝[≠] 2) (𝓝 (2 + 2)) ∧ (2:ℝ) + 2 = 4 ∧
    ¬ Tendsto (fun x : ℝ => (x ^ 2 - 4) / (x - 2)) (𝓝[≠] 2) (𝓝 0) := by
  have h := kviz2.2.2.1
  refine ⟨by norm_num, by norm_num, fun x => by ring, by convert h using 2; norm_num, by norm_num, fun h0 => ?_⟩
  have := tendsto_nhds_unique h0 h; norm_num at this

/-- Preveri se, vprašanje 2, napačna pot A = 1: tedaj bi bilo A = B < C (1 = 1 < 4), a A = 2 in ne 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz2-a
besedilo: »Tako dobiš, če vzameš $\frac{\infty}{\infty} = 1$. Po deljenju z $x$ je $A = 2$.« -/
theorem kviz2_a : ((1:ℝ) = 1 ∧ (1:ℝ) < 4) ∧ (∀ x : ℝ, x ≠ 0 → (2 * x + 1) / (x - 3) = (2 + 1 / x) / (1 - 3 / x)) ∧
    Tendsto (fun x : ℝ => (2 * x + 1) / (x - 3)) atTop (𝓝 2) ∧
    ¬ Tendsto (fun x : ℝ => (2 * x + 1) / (x - 3)) atTop (𝓝 1) := by
  refine ⟨by norm_num, fun x hx => ?_, kviz2.1, fun h => ?_⟩
  · rw [show 2 * x + 1 = x * (2 + 1 / x) by field_simp, show x - 3 = x * (1 - 3 / x) by field_simp,
      mul_div_mul_left _ _ hx]
  · have := tendsto_nhds_unique h kviz2.1; norm_num at this
example := kviz2_a.2.1 1 one_ne_zero

/-- Preveri se, vprašanje 3: f(x) = 1/(x − 1)² raste čez vse meje, ko x → 1 (z obeh strani); pol pri 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz3
besedilo: »Imenovalec je pozitiven in gre proti $0$, zato $f(x)$ raste čez vse meje: $\lim\limits_{x \to 1} f(x) = \infty$, navpična asimptota $x = 1$.« -/
theorem kviz3 : Tendsto (fun x : ℝ => 1 / (x - 1) ^ 2) (𝓝[≠] 1) atTop := by
  refine pol_atTop _ _ 1 one_pos tendsto_const_nhds ?_
  rw [tendsto_nhdsWithin_iff]
  refine ⟨?_, eventually_nhdsWithin_of_forall fun x (hx : x ≠ 1) => by
    simp only [mem_Ioi]; have : x - 1 ≠ 0 := sub_ne_zero.mpr hx; positivity⟩
  have : Tendsto (fun x : ℝ => (x - 1) ^ 2) (𝓝 1) (𝓝 ((1 - 1) ^ 2)) :=
    (by fun_prop : Continuous fun x : ℝ => (x - 1) ^ 2).tendsto 1
  simpa using this.mono_left nhdsWithin_le_nhds

/-- Preveri se, vprašanje 3, napačna pot: 1/(x − 1) gre z leve proti −∞ in z desne proti +∞, f(x) = 1/(x − 1)² pa je
pozitivna na obeh straneh (in zato z leve ne gre proti −∞).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz3-napacno
besedilo: »To velja za $\dfrac{1}{x - 1}$. Kvadrat je vedno pozitiven, zato je $f(x) > 0$ na obeh straneh.« -/
theorem kviz3_napacno : Tendsto (fun x : ℝ => 1 / (x - 1)) (𝓝[<] 1) atBot ∧
    Tendsto (fun x : ℝ => 1 / (x - 1)) (𝓝[>] 1) atTop ∧ (∀ x : ℝ, x ≠ 1 → 0 < 1 / (x - 1) ^ 2) ∧
    ¬ Tendsto (fun x : ℝ => 1 / (x - 1) ^ 2) (𝓝[<] 1) atBot := by
  have h0 : Tendsto (fun x : ℝ => x - 1) (𝓝 1) (𝓝 0) := by
    simpa using (by fun_prop : Continuous fun x : ℝ => x - 1).tendsto 1
  refine ⟨pol_atBot _ _ 1 one_pos tendsto_const_nhds (tendsto_nhdsWithin_iff.mpr ⟨h0.mono_left nhdsWithin_le_nhds,
      eventually_nhdsWithin_of_forall fun x (hx : x < 1) => sub_neg.mpr hx⟩),
    pol_atTop _ _ 1 one_pos tendsto_const_nhds (tendsto_nhdsWithin_iff.mpr ⟨h0.mono_left nhdsWithin_le_nhds,
      eventually_nhdsWithin_of_forall fun x (hx : 1 < x) => sub_pos.mpr hx⟩), fun x hx => ?_, fun h => ?_⟩
  · have : x - 1 ≠ 0 := sub_ne_zero.mpr hx
    positivity
  · obtain ⟨x, hx⟩ := (h.eventually (eventually_lt_atBot 0)).exists
    exact absurd hx (not_lt.mpr (by positivity))
example := kviz3_napacno.2.2.1 0 (by norm_num)

/-- Preveri se, vprašanje 4: x² + 5x + 6 = (x + 2)(x + 3) in lim_{x→−2} (x² + 5x + 6)/(x + 2) = −2 + 3 = 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz4
besedilo: »$x^2 + 5x + 6 = (x + 2)(x + 3)$; po krajšanju ostane $x + 3$, pri $x = -2$ je to $1$.« -/
theorem kviz4 : Tendsto (fun x : ℝ => (x ^ 2 + 5 * x + 6) / (x + 2)) (𝓝[≠] (-2)) (𝓝 1) := by
  have hk : ∀ x : ℝ, x ≠ -2 → (x ^ 2 + 5 * x + 6) / (x + 2) = x + 3 := fun x hx => by
    have : x + 2 ≠ 0 := fun h => hx (by linarith)
    rw [show x ^ 2 + 5 * x + 6 = (x + 2) * (x + 3) by ring]; field_simp
  have := limita_okrajsaj _ (fun x => x + 3) (-2) hk (by fun_prop)
  norm_num at this; exact this

/-- Preveri se, vprašanje 5: v(0) = 1 in lim_{t→∞} (12t² + 5)/(4t² + 5) = 12/4 = 3.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz5
besedilo: »$\dfrac{12 + \frac{5}{t^2}}{4 + \frac{5}{t^2}} \to \dfrac{12}{4} = 3$« -/
theorem kviz5 : ((12:ℝ) * 0 ^ 2 + 5) / (4 * 0 ^ 2 + 5) = 1 ∧
    Tendsto (fun t : ℝ => (12 * t ^ 2 + 5) / (4 * t ^ 2 + 5)) atTop (𝓝 3) := by
  refine ⟨by norm_num, ?_⟩
  have hi := tendsto_inv_atTop_zero (𝕜 := ℝ)
  have h : Tendsto (fun t : ℝ => (12 + 5 * (t⁻¹) ^ 2) / (4 + 5 * (t⁻¹) ^ 2)) atTop
      (𝓝 ((12 + 5 * 0 ^ 2) / (4 + 5 * 0 ^ 2))) :=
    (tendsto_const_nhds.add ((hi.pow 2).const_mul 5)).div
      (tendsto_const_nhds.add ((hi.pow 2).const_mul 5)) (by norm_num)
  norm_num at h
  refine h.congr' ?_
  filter_upwards [eventually_ne_atTop 0] with t ht
  have h1 : 4 * t ^ 2 + 5 ≠ 0 := by positivity
  have h2 : 4 + 5 * (t⁻¹) ^ 2 ≠ 0 := by positivity
  field_simp

/-- Preveri se, vprašanje 5, napačna pot 1: v(0) = 1, limita v neskončnosti pa ni 1.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz5-ena
besedilo: »To je $\frac{\infty}{\infty} = 1$, kar ne velja. (Vrednost $1$ ima glasnost ob vklopu, pri $t = 0$.)« -/
theorem kviz5_ena : ((12:ℝ) * 0 ^ 2 + 5) / (4 * 0 ^ 2 + 5) = 1 ∧ ¬ Tendsto (fun t : ℝ => (12 * t ^ 2 + 5) / (4 * t ^ 2 + 5)) atTop (𝓝 1) :=
  ⟨kviz5.1, fun h => by have := tendsto_nhds_unique h kviz5.2; norm_num at this⟩

/-- Preveri se, vprašanje 5, napačna pot 12: vodilni koeficient imenovalca je 4, limita je 12/4 = 3 in ne 12.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz5-dvanajst
besedilo: »Upoštevati moraš tudi vodilni koeficient imenovalca, $4$« -/
theorem kviz5_dvanajst : Tendsto (fun t : ℝ => (12 * t ^ 2 + 5) / (4 * t ^ 2 + 5)) atTop (𝓝 (12 / 4)) ∧
    ¬ Tendsto (fun t : ℝ => (12 * t ^ 2 + 5) / (4 * t ^ 2 + 5)) atTop (𝓝 12) :=
  ⟨by convert kviz5.2 using 2; norm_num, fun h => by have := tendsto_nhds_unique h kviz5.2; norm_num at this⟩

/-- Preveri se, vprašanje 6 (in vrstica `resi: x^2-4*x=0`): x² − 4x = x(x − 4) = 0 natanko pri x = 0 ali
x = 4; f(x) = (x + 1)/(x² − 4x) je zvezna na (−∞, 0), (0, 4) in (4, ∞); f(−1) = 0.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz6
besedilo: »$x^2 - 4x = x(x - 4)$ je enak $0$ pri $x = 0$ in $x = 4$. Drugod je $f$ racionalna funkcija z neničelnim imenovalcem, zato je zvezna na $(-\infty, 0)$, $(0, 4)$ in $(4, \infty)$.« -/
theorem kviz6 : (∀ x : ℝ, x ^ 2 - 4 * x = 0 ↔ x = 0 ∨ x = 4) ∧
    ContinuousOn (fun x : ℝ => (x + 1) / (x ^ 2 - 4 * x)) (Iio 0) ∧
    ContinuousOn (fun x : ℝ => (x + 1) / (x ^ 2 - 4 * x)) (Ioo 0 4) ∧
    ContinuousOn (fun x : ℝ => (x + 1) / (x ^ 2 - 4 * x)) (Ioi 4) ∧
    ((-1:ℝ) + 1) / ((-1) ^ 2 - 4 * (-1)) = 0 := by
  have hz : ∀ x : ℝ, x ^ 2 - 4 * x = 0 ↔ x = 0 ∨ x = 4 := fun x => by
    rw [show x ^ 2 - 4 * x = x * (x - 4) by ring, mul_eq_zero]
    constructor
    · rintro (h | h)
      · left; exact h
      · right; linarith
    · rintro (h | h)
      · left; exact h
      · right; linarith
  have hc : ∀ s : Set ℝ, (∀ x ∈ s, x ≠ 0 ∧ x ≠ 4) →
      ContinuousOn (fun x : ℝ => (x + 1) / (x ^ 2 - 4 * x)) s := fun s hs =>
    ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx h => by
      rcases (hz x).mp h with h | h
      · exact (hs x hx).1 h
      · exact (hs x hx).2 h
  refine ⟨hz, hc _ fun x (hx : x < 0) => ⟨by linarith, by linarith⟩,
    hc _ fun x hx => ⟨hx.1.ne', hx.2.ne⟩, hc _ fun x (hx : 4 < x) => ⟨by linarith, by linarith⟩,
    by norm_num⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/

/-- Predpostavke trditve `pravila` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Tendsto (fun x : ℝ => sin x / x) (𝓝[≠] 0) (𝓝 1) := limita_sinc
  pravila (hf := w) (hh := w)

/-- Preveri se, vprašanje 6, prva napačna pot: v ničli števca je f(−1) = 0 in f je tam zvezna; f ni definirana v ničlah imenovalca 0 in 4.
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz6-nicla
besedilo: »Ničla števca ni nezveznost: tam je le $f(-1) = 0$. Funkcija ni definirana v ničlah imenovalca.« -/
theorem kviz6_nicla : ((-1:ℝ) + 1) / ((-1) ^ 2 - 4 * (-1)) = 0 ∧
    ContinuousAt (fun x : ℝ => (x + 1) / (x ^ 2 - 4 * x)) (-1) ∧ ∀ x : ℝ, x ^ 2 - 4 * x = 0 ↔ x = 0 ∨ x = 4 :=
  ⟨kviz6.2.2.2.2, kviz6.2.1.continuousAt (Iio_mem_nhds (by norm_num)), kviz6.1⟩

/-- Preveri se, vprašanje 6, druga napačna pot: imenovalec je x(x − 4) in ima dve ničli, tudi x = 0 (tam funkcija ni definirana).
trditev: MAT-SS-4/limita-in-zveznost-funkcije#kviz6-imenovalec
besedilo: »Imenovalec je $x(x - 4)$, zato ima dve ničli: tudi pri $x = 0$ funkcija ni definirana.« -/
theorem kviz6_imenovalec : (∀ x : ℝ, x ^ 2 - 4 * x = x * (x - 4)) ∧ {x : ℝ | x * (x - 4) = 0} = {0, 4} ∧ (0:ℝ) ^ 2 - 4 * 0 = 0 := by
  refine ⟨fun x => by ring, ?_, by norm_num⟩
  ext x; simp [sub_eq_zero]

end Evklid.Lekcije.MAT_SS_4.LimitaInZveznostFunkcije
