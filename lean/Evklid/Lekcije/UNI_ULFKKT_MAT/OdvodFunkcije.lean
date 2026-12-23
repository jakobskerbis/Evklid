/-
vir: content/lessons/UNI-ULFKKT-MAT/odvod-funkcije.md
sha256: 66af32bdd788e471e75ccc98a54638e581f6e41793cb2659914899ba8bc49b2b
Model: »(f(x))' = d v točki x« je Mathlibov `HasDerivAt f d x`; povezava z limito diferenčnega kvocienta je v `definicija`.
Funkcije so ℝ → ℝ. Kot v stopinjah je arctan·180/π. Enote so izpuščene; ≈ je dokazan z
mejo napake.
Realni kubični koren ∛x je `kub` (tudi za x < 0), karakteriziran z y³ = x.
Tangenta v (x₀, f(x₀)) je premica skozi to točko, katere koeficient je limita koeficientov sekant (`tangenta`).
Ni v Leanu: geometrijski opis s sliko (vrtenje sekante, lupa, špica, navpična tangenta), enote odvoda, začetna hitrost
0,037 in hitrost 0,023 po 10 min pri reakciji prvega reda, Faradayev zakon I/(zF), pravilo, da je relativna napaka prostornine krogle
trikratnik relativne napake polmera, termodinamične količine in titracija (poimenovanja), zamisel in natančen dokaz verižnega pravila
z o(h) (pravilo samo je dokazano), limitni zapis dokaza za inverzno funkcijo s k in h (izrek je dokazan), zgodovina.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.OdvodFunkcije

open Filter Topology Set

/-- Diferenčni kvocient funkcije f v točki x s korakom h. -/
noncomputable def kv (f : ℝ → ℝ) (x h : ℝ) : ℝ := (f (x + h) - f x) / h

/-! ## Razlaga 2–3 -/

/-- Odvod je limita diferenčnega kvocienta, ko gre h → 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#definicija
besedilo: »$$f'(x_0) = \lim_{h \to 0} \frac{f(x_0 + h) - f(x_0)}{h},$$« -/
theorem definicija (f : ℝ → ℝ) (d x : ℝ) :
    HasDerivAt f d x ↔ Tendsto (fun h => (f (x + h) - f x) / h) (𝓝[≠] 0) (𝓝 d) := by
  rw [hasDerivAt_iff_tendsto_slope_zero]
  simp only [smul_eq_mul, div_eq_inv_mul]

/-- Odvedljivost ⇔ levi in desni odvod obstajata in sta enaka.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#levi-desni-odvod
besedilo: »$f$ je odvedljiva v $x_0$ natanko tedaj, ko oba obstajata in sta enaka« -/
theorem levi_desni (f : ℝ → ℝ) (x : ℝ) : (∃ d, HasDerivAt f d x) ↔
    ∃ l r, Tendsto (kv f x) (𝓝[<] 0) (𝓝 l) ∧ Tendsto (kv f x) (𝓝[>] 0) (𝓝 r) ∧ l = r := by
  constructor
  · rintro ⟨d, h⟩
    have h := (definicija f d x).1 h
    rw [← nhdsLT_sup_nhdsGT, tendsto_sup] at h
    exact ⟨d, d, h.1, h.2, rfl⟩
  · rintro ⟨l, r, h, k, rfl⟩
    refine ⟨l, (definicija f l x).2 ?_⟩
    rw [← nhdsLT_sup_nhdsGT, tendsto_sup]
    exact ⟨h, k⟩

/-- Odvedljiva funkcija je zvezna.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#odvedljiva-je-zvezna
besedilo: »Če je $f$ odvedljiva v $x_0$, je v $x_0$ tudi zvezna.« -/
theorem odvedljiva_zvezna {f : ℝ → ℝ} {x : ℝ} (h : DifferentiableAt ℝ f x) : ContinuousAt f x := h.continuousAt

example := odvedljiva_zvezna (f := Real.exp) (x := 0) Real.differentiable_exp.differentiableAt

/-- Dokaz: f(x) − f(x₀) je produkt kvocienta in (x − x₀), zato gre proti f'(x₀)·0 = 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#dokaz-zveznosti
besedilo: »*Dokaz.* Za $x \neq x_0$ je $f(x) - f(x_0) = \frac{f(x) - f(x_0)}{x - x_0} \cdot (x - x_0)$. Ko gre $x \to x_0$, gre prvi faktor proti $f'(x_0)$, drugi proti $0$, zato $f(x) - f(x_0) \to f'(x_0) \cdot 0 = 0$, torej $\lim_{x \to x_0} f(x) = f(x_0)$. $\square$« -/
theorem dokaz_zveznosti {f : ℝ → ℝ} {d x₀ : ℝ} (h : HasDerivAt f d x₀) :
    (∀ x, x ≠ x₀ → f x - f x₀ = (f x - f x₀) / (x - x₀) * (x - x₀)) ∧
    Tendsto (fun x => (f x - f x₀) / (x - x₀)) (𝓝[≠] x₀) (𝓝 d) ∧
    Tendsto (fun x => x - x₀) (𝓝[≠] x₀) (𝓝 0) ∧
    Tendsto (fun x => f x - f x₀) (𝓝[≠] x₀) (𝓝 (d * 0)) ∧ Tendsto f (𝓝[≠] x₀) (𝓝 (f x₀)) := by
  have a : ∀ x, x ≠ x₀ → f x - f x₀ = (f x - f x₀) / (x - x₀) * (x - x₀) := fun x hx =>
    (div_mul_cancel₀ _ (sub_ne_zero.2 hx)).symm
  have b : Tendsto (fun x => (f x - f x₀) / (x - x₀)) (𝓝[≠] x₀) (𝓝 d) := by
    refine (hasDerivAt_iff_tendsto_slope.1 h).congr fun x => ?_
    rw [slope_def_field]
  have c : Tendsto (fun x => x - x₀) (𝓝[≠] x₀) (𝓝 0) := by
    have : ContinuousAt (fun x => x - x₀) x₀ := by fun_prop
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := {x₀}ᶜ))
  refine ⟨a, b, c, (b.mul c).congr' ?_, h.continuousAt.tendsto.mono_left nhdsWithin_le_nhds⟩
  filter_upwards [self_mem_nhdsWithin] with x hx using (a x hx).symm

example := (dokaz_zveznosti (Real.hasDerivAt_exp 0)).1 1 one_ne_zero

/-- Enostranska kvocienta |x| v 0 in neodvedljivost.
pomozno -/
theorem abs_nic : Tendsto (kv (fun x => |x|) 0) (𝓝[<] 0) (𝓝 (-1)) ∧
    Tendsto (kv (fun x => |x|) 0) (𝓝[>] 0) (𝓝 1) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 := by
  refine ⟨tendsto_const_nhds.congr' ?_, tendsto_const_nhds.congr' ?_, not_differentiableAt_abs_zero⟩
  · filter_upwards [self_mem_nhdsWithin] with h hh
    have hh : h < 0 := hh
    simp only [kv, zero_add, abs_zero, sub_zero]; rw [abs_of_neg hh, neg_div, div_self hh.ne]
  · filter_upwards [self_mem_nhdsWithin] with h hh
    have hh : 0 < h := hh
    simp only [kv, zero_add, abs_zero, sub_zero]; rw [abs_of_pos hh, div_self hh.ne']

/-- |x| je v 0 zvezna, limiti kvocienta sta −1 in 1, odvoda ni.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#abs-ni-odvedljiva
besedilo: »$f(x) = |x|$ je zvezna v $0$, a leva limita diferenčnega kvocienta je $-1$, desna $1$, zato odvod ne obstaja« -/
theorem abs_ni_odvedljiva : ContinuousAt (fun x : ℝ => |x|) 0 ∧ Tendsto (kv (fun x => |x|) 0) (𝓝[<] 0) (𝓝 (-1)) ∧
    Tendsto (kv (fun x => |x|) 0) (𝓝[>] 0) (𝓝 1) ∧ ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 :=
  ⟨continuous_abs.continuousAt, abs_nic⟩

/-! ## Razlaga 4: tabela -/

/-- Odvod konstante je 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tabela-konstanta
besedilo: »| $c$ (konstanta) | $0$ |« -/
theorem tabela_konstanta (c x : ℝ) : HasDerivAt (fun _ : ℝ => c) 0 x := hasDerivAt_const x c

/-- (tan x)' = 1/cos² x za cos x ≠ 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tabela-tangens
besedilo: »| $\tan x$ | $\frac{1}{\cos^2 x}$ |« -/
theorem tabela_tangens {x : ℝ} (hx : Real.cos x ≠ 0) : HasDerivAt Real.tan (1 / Real.cos x ^ 2) x := Real.hasDerivAt_tan hx

example := tabela_tangens (x := Real.pi) (by simp)

/-- (xʳ)' = r xʳ⁻¹ (x > 0, r realen).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tabela-potenca
besedilo: »| $x^r$ ($r \in \mathbb{R}$) | $r x^{r-1}$ |« -/
theorem tabela_potenca (r : ℝ) {x : ℝ} (hx : 0 < x) : HasDerivAt (fun x => x ^ r) (r * x ^ (r - 1)) x :=
  Real.hasDerivAt_rpow_const (Or.inl hx.ne')

example := tabela_potenca (1 / 2) (x := 1) one_pos

/-- (aˣ)' = aˣ ln a.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tabela-eksponentna
besedilo: »| $a^x$ ($a > 0$) | $a^x \ln a$ |« -/
theorem tabela_eksponentna {a : ℝ} (ha : 0 < a) (x : ℝ) : HasDerivAt (fun x => a ^ x) (a ^ x * Real.log a) x :=
  (Real.hasStrictDerivAt_const_rpow ha x).hasDerivAt

example := tabela_eksponentna (a := 2) (by norm_num) 1

/-- (logₐ x)' = 1/(x ln a).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tabela-logaritem
besedilo: »| $\log_a x$ ($a > 0$, $a \neq 1$) | $\frac{1}{x \ln a}$ |« -/
theorem tabela_logaritem {a x : ℝ} (_ha : 0 < a) (_h1 : a ≠ 1) (hx : 0 < x) :
    HasDerivAt (Real.logb a) (1 / (x * Real.log a)) x := by
  have := (Real.hasDerivAt_log hx.ne').div_const (Real.log a)
  have e : Real.logb a = fun x => Real.log x / Real.log a := funext fun x => Real.log_div_log.symm
  rw [e]
  convert this using 1
  rw [one_div, mul_inv, div_eq_mul_inv]

example := tabela_logaritem (a := 2) (x := 1) (by norm_num) (by norm_num) one_pos

/-- Odvod arctan v obliki 1/(1 + x²).
pomozno -/
theorem arctan_odvod (x : ℝ) : HasDerivAt Real.arctan (1 / (1 + x ^ 2)) x := Real.hasDerivAt_arctan x

/-- Odvod arccos (in arcsin) za |x| < 1.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tabela-arcus
besedilo: »| $\arccos x$ | $-\frac{1}{\sqrt{1 - x^2}}$ |« -/
theorem tabela_arcus {x : ℝ} (h1 : -1 < x) (h2 : x < 1) : HasDerivAt Real.arccos (-(1 / √(1 - x ^ 2))) x ∧
    HasDerivAt Real.arcsin (1 / √(1 - x ^ 2)) x :=
  ⟨Real.hasDerivAt_arccos h1.ne' h2.ne, Real.hasDerivAt_arcsin h1.ne' h2.ne⟩

example := tabela_arcus (x := 0) (by norm_num) (by norm_num)

/-- Odvoda √x in 1/x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tabela-koren
besedilo: »$(\sqrt{x})' = \frac{1}{2\sqrt{x}}$ in $\left(\frac{1}{x}\right)' = -\frac{1}{x^2}$« -/
theorem tabela_koren : (∀ x : ℝ, 0 < x → HasDerivAt (fun x => √x) (1 / (2 * √x)) x) ∧
    ∀ x : ℝ, x ≠ 0 → HasDerivAt (fun x => 1 / x) (-(1 / x ^ 2)) x := by
  refine ⟨fun x hx => Real.hasDerivAt_sqrt hx.ne', fun x hx => ?_⟩
  simpa using hasDerivAt_inv hx

example := tabela_koren.1 1 one_pos
example := tabela_koren.2 1 one_ne_zero

/-- (x + h)ⁿ − xⁿ po binomski formuli; kvocient gre proti n xⁿ⁻¹.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#izpeljava-potenca
besedilo: »$x^n$, $n \in \mathbb{N}$: po binomski formuli je $(x + h)^n - x^n = n x^{n-1} h + \binom{n}{2} x^{n-2} h^2 + \dots + h^n$; po deljenju s $h$ ostanejo poleg $n x^{n-1}$ le členi s faktorjem $h$, ki gredo proti $0$.« -/
theorem izpeljava_potenca (n : ℕ) (x : ℝ) : (∀ h : ℝ, (x + h) ^ (n + 1) - x ^ (n + 1) = (n + 1) * x ^ n * h +
      ∑ j ∈ Finset.range n, ((n + 1).choose (j + 2) : ℝ) * x ^ (n + 1 - (j + 2)) * h ^ (j + 2)) ∧
    (∀ h : ℝ, h ≠ 0 → ((x + h) ^ (n + 1) - x ^ (n + 1)) / h = (n + 1) * x ^ n +
      h * ∑ j ∈ Finset.range n, ((n + 1).choose (j + 2) : ℝ) * x ^ (n + 1 - (j + 2)) * h ^ j) ∧
    Tendsto (fun h => ((x + h) ^ (n + 1) - x ^ (n + 1)) / h) (𝓝[≠] 0) (𝓝 ((n + 1) * x ^ n)) := by
  have e : ∀ h : ℝ, (x + h) ^ (n + 1) - x ^ (n + 1) = (n + 1) * x ^ n * h +
      ∑ j ∈ Finset.range n, ((n + 1).choose (j + 2) : ℝ) * x ^ (n + 1 - (j + 2)) * h ^ (j + 2) := fun h => by
    rw [add_comm x h, add_pow, Finset.sum_range_succ', Finset.sum_range_succ']
    simp only [zero_add, pow_zero, pow_one, one_mul, Nat.sub_zero, Nat.choose_zero_right, Nat.choose_one_right,
      Nat.add_sub_cancel, Nat.cast_one, mul_one, Nat.cast_add]
    rw [Finset.sum_congr rfl fun j _ => show h ^ (j + 1 + 1) * x ^ (n + 1 - (j + 1 + 1)) *
      ((n + 1).choose (j + 1 + 1) : ℝ) = ((n + 1).choose (j + 2) : ℝ) * x ^ (n + 1 - (j + 2)) * h ^ (j + 2) by ring]
    ring
  refine ⟨e, fun h hh => ?_, ?_⟩
  · rw [e, add_div, mul_div_cancel_right₀ _ hh, Finset.sum_div, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    field_simp
    ring
  · have := (definicija _ _ _).1 (hasDerivAt_pow (n + 1) x)
    simpa using this

example := (izpeljava_potenca 2 1).2.1 1 one_ne_zero

/-- Kvocient za sinus po adicijskem izreku in potrebni limiti.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#izpeljava-sinus
besedilo: »$\sin x$: po adicijskem izreku je $\frac{\sin(x + h) - \sin x}{h} = \sin x \cdot \frac{\cos h - 1}{h} + \cos x \cdot \frac{\sin h}{h} \to \sin x \cdot 0 + \cos x \cdot 1$, kjer smo uporabili $\lim_{h \to 0}\frac{\sin h}{h} = 1$ in $\lim_{h \to 0}\frac{\cos h - 1}{h} = 0$.« -/
theorem izpeljava_sinus (x : ℝ) : (∀ h : ℝ, (Real.sin (x + h) - Real.sin x) / h =
      Real.sin x * ((Real.cos h - 1) / h) + Real.cos x * (Real.sin h / h)) ∧
    Tendsto (fun h => (Real.sin (x + h) - Real.sin x) / h) (𝓝[≠] 0) (𝓝 (Real.sin x * 0 + Real.cos x * 1)) ∧
    Tendsto (fun h => Real.sin h / h) (𝓝[≠] 0) (𝓝 1) ∧
    Tendsto (fun h => (Real.cos h - 1) / h) (𝓝[≠] 0) (𝓝 0) := by
  refine ⟨fun h => by rw [Real.sin_add]; ring, ?_, ?_, ?_⟩
  · simpa using (definicija _ _ _).1 (Real.hasDerivAt_sin x)
  · simpa using (definicija _ _ _).1 (Real.hasDerivAt_sin 0)
  · simpa using (definicija _ _ _).1 (Real.hasDerivAt_cos 0)

/-- Kvocient za eˣ.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#izpeljava-eksponentna
besedilo: »$e^x$: $\frac{e^{x + h} - e^x}{h} = e^x \cdot \frac{e^h - 1}{h} \to e^x$, ker je $\lim_{h \to 0}\frac{e^h - 1}{h} = 1$.« -/
theorem izpeljava_exp (x : ℝ) : (∀ h : ℝ, (Real.exp (x + h) - Real.exp x) / h =
      Real.exp x * ((Real.exp h - 1) / h)) ∧
    Tendsto (fun h => (Real.exp (x + h) - Real.exp x) / h) (𝓝[≠] 0) (𝓝 (Real.exp x)) ∧
    Tendsto (fun h => (Real.exp h - 1) / h) (𝓝[≠] 0) (𝓝 1) := by
  refine ⟨fun h => by rw [Real.exp_add]; ring, (definicija _ _ _).1 (Real.hasDerivAt_exp x), ?_⟩
  simpa using (definicija _ _ _).1 (Real.hasDerivAt_exp 0)

/-! ## Razlaga 5: pravila -/

/-- Odvedljivost cf, f ± g, fg in f/g.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#pravila-odvedljivost
besedilo: »Naj bosta $f$ in $g$ odvedljivi v točki $x$ in $c \in \mathbb{R}$. Potem so v $x$ odvedljive tudi $cf$, $f \pm g$, $fg$ in, če je $g(x) \neq 0$, $\frac{f}{g}$« -/
theorem pravila_odvedljivost {f g : ℝ → ℝ} {x : ℝ} (c : ℝ) (hf : DifferentiableAt ℝ f x)
    (hg : DifferentiableAt ℝ g x) : DifferentiableAt ℝ (fun x => c * f x) x ∧
    DifferentiableAt ℝ (fun x => f x + g x) x ∧ DifferentiableAt ℝ (fun x => f x - g x) x ∧
    DifferentiableAt ℝ (fun x => f x * g x) x ∧ (g x ≠ 0 → DifferentiableAt ℝ (fun x => f x / g x) x) :=
  ⟨hf.const_mul c, hf.add hg, hf.sub hg, hf.mul hg, fun h => hf.div hg h⟩

example := (pravila_odvedljivost (f := Real.exp) (g := Real.exp) (x := 0) 1
  Real.differentiable_exp.differentiableAt Real.differentiable_exp.differentiableAt).2.2.2.2 (Real.exp_ne_zero 0)

/-- (cf)' = cf' in (f ± g)' = f' ± g'.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#pravilo-vsota
besedilo: »$(c f)' = c f'$ in $(f \pm g)' = f' \pm g'$,« -/
theorem pravilo_vsota {f g : ℝ → ℝ} {f' g' x : ℝ} (c : ℝ) (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x) :
    HasDerivAt (fun x => c * f x) (c * f') x ∧ HasDerivAt (fun x => f x + g x) (f' + g') x ∧
    HasDerivAt (fun x => f x - g x) (f' - g') x := ⟨hf.const_mul c, hf.add hg, hf.sub hg⟩

example := pravilo_vsota 2 (Real.hasDerivAt_exp 0) (Real.hasDerivAt_sin 0)

/-- (fg)' = f'g + fg'.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#pravilo-produkt
besedilo: »**produkt:** $(f g)' = f' g + f g'$,« -/
theorem pravilo_produkt {f g : ℝ → ℝ} {f' g' x : ℝ} (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x) :
    HasDerivAt (fun x => f x * g x) (f' * g x + f x * g') x := hf.mul hg

example := pravilo_produkt (Real.hasDerivAt_exp 0) (Real.hasDerivAt_sin 0)

/-- (f/g)' = (f'g − fg')/g².
trditev: UNI-ULFKKT-MAT/odvod-funkcije#pravilo-kvocient
besedilo: »**kvocient:** $\left(\dfrac{f}{g}\right)' = \dfrac{f' g - f g'}{g^2}$.« -/
theorem pravilo_kvocient {f g : ℝ → ℝ} {f' g' x : ℝ} (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x)
    (h : g x ≠ 0) : HasDerivAt (fun x => f x / g x) ((f' * g x - f x * g') / g x ^ 2) x := hf.div hg h

example := pravilo_kvocient (Real.hasDerivAt_sin 0) (Real.hasDerivAt_exp 0) (Real.exp_ne_zero 0)

/-- Preoblikovan diferenčni kvocient produkta.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#dokaz-produkta
besedilo: »$$\frac{f(x+h)g(x+h) - f(x)g(x)}{h} = f(x + h)\frac{g(x + h) - g(x)}{h} + g(x)\frac{f(x + h) - f(x)}{h}.$$« -/
theorem dokaz_produkta (f g : ℝ → ℝ) (x h : ℝ) : (f (x + h) * g (x + h) - f x * g x) / h =
    f (x + h) * ((g (x + h) - g x) / h) + g x * ((f (x + h) - f x) / h) := by ring

/-- Dokaz pravila za produkt, limitni korak: f je v x zvezna, kvocienta gresta proti g'(x) in f'(x), limita je f g' + f' g.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#dokaz-produkta-limita
besedilo: »Ker je $f$ odvedljiva v $x$, je tam zvezna (izrek 3), zato $f(x + h) \to f(x)$; kvocienta gresta proti $g'(x)$ in $f'(x)$. Dobimo $f g' + f' g$.« -/
theorem dokaz_produkta_limita {f g : ℝ → ℝ} {f' g' x : ℝ} (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x) :
    ContinuousAt f x ∧ Tendsto (fun h => f (x + h)) (𝓝[≠] 0) (𝓝 (f x)) ∧
    Tendsto (fun h => (g (x + h) - g x) / h) (𝓝[≠] 0) (𝓝 g') ∧ Tendsto (fun h => (f (x + h) - f x) / h) (𝓝[≠] 0) (𝓝 f') ∧
    Tendsto (fun h => (f (x + h) * g (x + h) - f x * g x) / h) (𝓝[≠] 0) (𝓝 (f x * g' + f' * g x)) := by
  have q {u : ℝ → ℝ} {d : ℝ} (h : HasDerivAt u d x) : Tendsto (fun h => (u (x + h) - u x) / h) (𝓝[≠] 0) (𝓝 d) :=
    (definicija u d x).1 h
  have c : Tendsto (fun h => f (x + h)) (𝓝[≠] 0) (𝓝 (f x)) := by
    have : Tendsto (fun h : ℝ => x + h) (𝓝[≠] 0) (𝓝 x) := by
      simpa using (tendsto_const_nhds (x := x)).add (tendsto_nhdsWithin_of_tendsto_nhds (tendsto_id (x := 𝓝 (0 : ℝ))))
    exact hf.continuousAt.tendsto.comp this
  exact ⟨hf.continuousAt, c, q hg, q hf, by
    simpa only [dokaz_produkta, mul_comm f'] using (c.mul (q hg)).add ((q hf).const_mul (g x))⟩

example := dokaz_produkta_limita (Real.hasDerivAt_exp 0) (Real.hasDerivAt_sin 0)

/-- Limitni korak za 1/g: preoblikovanje kvocienta, g(x + h) ≠ 0 za majhne h in limita −g'(x)/g(x)².
trditev: UNI-ULFKKT-MAT/odvod-funkcije#dokaz-reciprocne
besedilo: »$\frac{1}{h}\left(\frac{1}{g(x + h)} - \frac{1}{g(x)}\right) = -\frac{g(x + h) - g(x)}{h} \cdot \frac{1}{g(x + h)g(x)} \to -\frac{g'(x)}{g(x)^2}$ (zveznost $g$ zagotovi $g(x + h) \neq 0$ za majhne $h$)« -/
theorem dokaz_reciprocne {g : ℝ → ℝ} {g' x : ℝ} (hg : HasDerivAt g g' x) (h0 : g x ≠ 0) :
    (∀ᶠ h in 𝓝 0, g (x + h) ≠ 0) ∧
    (∀ h, g (x + h) ≠ 0 → 1 / h * (1 / g (x + h) - 1 / g x) = -((g (x + h) - g x) / h) * (1 / (g (x + h) * g x))) ∧
    Tendsto (fun h => 1 / h * (1 / g (x + h) - 1 / g x)) (𝓝[≠] 0) (𝓝 (-(g' / g x ^ 2))) := by
  have t : Tendsto (fun h : ℝ => x + h) (𝓝 0) (𝓝 x) := by
    simpa using (tendsto_const_nhds (x := x)).add (tendsto_id (x := 𝓝 (0 : ℝ)))
  refine ⟨t.eventually (hg.continuousAt.eventually_ne h0), fun h hh => ?_, ?_⟩
  · rw [show 1 / g (x + h) - 1 / g x = -(g (x + h) - g x) * (1 / (g (x + h) * g x)) by field_simp; ring]; ring
  · have k : HasDerivAt (fun y => 1 / g y) (-(g' / g x ^ 2)) x := by
      convert hg.inv h0 using 1
      · ext y; simp
      · ring
    exact ((definicija _ _ _).1 k).congr fun h => by ring

example := dokaz_reciprocne (Real.hasDerivAt_exp 0) (Real.exp_ne_zero 0)

/-- Kvocient kot produkt f·(1/g).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#izpeljava-kvocienta
besedilo: »nato $\left(f \cdot \frac{1}{g}\right)' = \frac{f'}{g} - \frac{f g'}{g^2} = \frac{f'g - fg'}{g^2}$« -/
theorem izpeljava_kvocienta {f g : ℝ → ℝ} {f' g' x : ℝ} (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x)
    (h : g x ≠ 0) : HasDerivAt (fun x => 1 / g x) (-(g' / g x ^ 2)) x ∧
    HasDerivAt (fun x => f x * (1 / g x)) (f' / g x - f x * g' / g x ^ 2) x ∧
    f' / g x - f x * g' / g x ^ 2 = (f' * g x - f x * g') / g x ^ 2 := by
  have a : HasDerivAt (fun x => 1 / g x) (-(g' / g x ^ 2)) x := by
    convert hg.inv h using 1
    · ext y; simp
    · ring
  refine ⟨a, ?_, by field_simp⟩
  convert hf.mul a using 1
  ring

example := izpeljava_kvocienta (Real.hasDerivAt_sin 0) (Real.hasDerivAt_exp 0) (Real.exp_ne_zero 0)

/-- (x·x)' = 2x = 1·x + x·1, produkt odvodov pa 1; za x ≠ 1/2 sta različna.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#produkt-ni-produkt-odvodov
besedilo: »$(x \cdot x)' = (x^2)' = 2x$, produkt odvodov pa je $1 \cdot 1 = 1$. Spreminjata se oba faktorja, zato ima odvod dva člena: $1 \cdot x + x \cdot 1 = 2x$.« -/
theorem produkt_ni : (∀ x : ℝ, HasDerivAt (fun x => x * x) (1 * x + x * 1) x ∧ 1 * x + x * 1 = 2 * x ∧
    HasDerivAt (fun x : ℝ => x) 1 x) ∧ (1 : ℝ) * 1 = 1 ∧ ∃ x : ℝ, 2 * x ≠ 1 :=
  ⟨fun x => ⟨(hasDerivAt_id' x).mul (hasDerivAt_id' x), by ring, hasDerivAt_id' x⟩, by norm_num, 0, by norm_num⟩

/-! ## Razlaga 6–7 -/

/-- Kompozitum je odvedljiv.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#verizno-izrek
besedilo: »Naj bo $g$ odvedljiva v točki $x$ in $f$ odvedljiva v točki $g(x)$. Potem je sestavljena funkcija $h = f \circ g$, $h(x) = f(g(x))$, odvedljiva v $x$« -/
theorem verizno_izrek {f g : ℝ → ℝ} {x : ℝ} (hg : DifferentiableAt ℝ g x) (hf : DifferentiableAt ℝ f (g x)) :
    DifferentiableAt ℝ (f ∘ g) x := hf.comp x hg

example := verizno_izrek (f := Real.exp) (g := Real.sin) (x := 0) Real.differentiable_sin.differentiableAt
  Real.differentiable_exp.differentiableAt

/-- h'(x) = f'(g(x))·g'(x).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#verizno-pravilo
besedilo: »$$h'(x) = f'(g(x)) \cdot g'(x).$$« -/
theorem verizno {f g : ℝ → ℝ} {f' g' x : ℝ} (hg : HasDerivAt g g' x) (hf : HasDerivAt f f' (g x)) :
    HasDerivAt (fun x => f (g x)) (f' * g') x := hf.comp x hg

example := verizno (Real.hasDerivAt_sin 0) (Real.hasDerivAt_exp (Real.sin 0))

/-- ((3x² + 1)⁴)' = 4(3x² + 1)³·6x = 24x(3x² + 1)³.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#verizno-primer-potenca
besedilo: »$\left((3x^2 + 1)^4\right)' = 4(3x^2 + 1)^3 \cdot 6x = 24x(3x^2 + 1)^3$,« -/
theorem verizno_potenca (x : ℝ) : HasDerivAt (fun x : ℝ => (3 * x ^ 2 + 1) ^ 4) (4 * (3 * x ^ 2 + 1) ^ 3 * (6 * x)) x ∧
    4 * (3 * x ^ 2 + 1) ^ 3 * (6 * x) = 24 * x * (3 * x ^ 2 + 1) ^ 3 := by
  refine ⟨?_, by ring⟩
  convert (((hasDerivAt_pow 2 x).const_mul 3).add_const 1).pow 4 using 1
  norm_num [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]; ring

/-- (e^(−x²))' = e^(−x²)·(−2x).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#verizno-primer-exp
besedilo: »$\left(e^{-x^2}\right)' = e^{-x^2} \cdot (-2x)$,« -/
theorem verizno_exp (x : ℝ) : HasDerivAt (fun x : ℝ => Real.exp (-x ^ 2)) (Real.exp (-x ^ 2) * (-2 * x)) x := by
  convert (hasDerivAt_pow 2 x).neg.exp using 1
  norm_num

/-- (sin ωt)' = ω cos ωt.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#verizno-primer-sin
besedilo: »$\left(\sin(\omega t)\right)' = \omega \cos(\omega t)$, kjer odvajamo po $t$.« -/
theorem verizno_sin (w t : ℝ) : HasDerivAt (fun t => Real.sin (w * t)) (w * Real.cos (w * t)) t := by
  convert ((hasDerivAt_id' t).const_mul w).sin using 1
  simp [mul_comm]

/-- (ln cos 2x)' = −2 tan 2x, kjer je cos 2x ≠ 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#veriga-ln-cos
besedilo: »$\left(\ln(\cos 2x)\right)' = \frac{1}{\cos 2x} \cdot (-\sin 2x) \cdot 2 = -2\tan 2x$.« -/
theorem veriga_ln_cos {x : ℝ} (h : Real.cos (2 * x) ≠ 0) : HasDerivAt (fun x => Real.log (Real.cos (2 * x)))
      (1 / Real.cos (2 * x) * -Real.sin (2 * x) * 2) x ∧
    1 / Real.cos (2 * x) * -Real.sin (2 * x) * 2 = -2 * Real.tan (2 * x) := by
  constructor
  · convert (((hasDerivAt_id' x).const_mul 2).cos).log h using 1
    simp; ring
  · rw [Real.tan_eq_sin_div_cos]; ring

example := veriga_ln_cos (x := 0) (by simp)

/-- Odvoda sin² x in sin(x²).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#sin-kvadrat
besedilo: »Pri $\sin^2 x = (\sin x)^2$ je zunanja kvadriranje: $2\sin x \cdot \cos x$. Pri $\sin(x^2)$ je zunanji sinus: $\cos(x^2) \cdot 2x$.« -/
theorem sin_kvadrat (x : ℝ) : HasDerivAt (fun x => Real.sin x ^ 2) (2 * Real.sin x * Real.cos x) x ∧
    HasDerivAt (fun x => Real.sin (x ^ 2)) (Real.cos (x ^ 2) * (2 * x)) x := by
  constructor
  · convert (Real.hasDerivAt_sin x).pow 2 using 1; norm_num
  · convert (hasDerivAt_pow 2 x).sin using 1; norm_num

/-- Inverz zvezne strogo naraščajoče funkcije na odprtem intervalu je zvezen.
pomozno -/
theorem inv_mono {f g : ℝ → ℝ} {I : Set ℝ} {x : ℝ} (hI : IsOpen I) (hf : ContinuousOn f I)
    (hm : StrictMonoOn f I) (hg : ∀ z ∈ I, g (f z) = z) (hx : x ∈ I) :
    ContinuousAt g (f x) ∧ ∀ᶠ y in 𝓝 (f x), f (g y) = y := by
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 hI x hx
  have key : ∀ ε > 0, ∀ᶠ y in 𝓝 (f x), ∃ z ∈ I, |z - x| < ε ∧ f z = y := fun ε hε => by
    obtain ⟨e, he, h1, h2⟩ : ∃ e > 0, e < ε ∧ e < r :=
      ⟨min (ε / 2) (r / 2), by positivity, lt_of_le_of_lt (min_le_left _ _) (by linarith),
        lt_of_le_of_lt (min_le_right _ _) (by linarith)⟩
    have hs : Icc (x - e) (x + e) ⊆ I := fun z hz => hb (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [hz.1, hz.2])
    have l1 := hm (hs ⟨le_rfl, by linarith⟩) hx (by linarith : x - e < x)
    have l2 := hm hx (hs ⟨by linarith, le_rfl⟩) (by linarith : x < x + e)
    filter_upwards [Ioo_mem_nhds l1 l2] with y hy
    obtain ⟨z, hz, rfl⟩ := intermediate_value_Icc (by linarith) (hf.mono hs) ⟨hy.1.le, hy.2.le⟩
    exact ⟨z, hs hz, abs_lt.2 ⟨by linarith [hz.1], by linarith [hz.2]⟩, rfl⟩
  constructor
  · rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [key ε hε] with y ⟨z, hz, h, e⟩
    rw [← e, hg z hz, hg x hx]; exact h
  · filter_upwards [key 1 one_pos] with y ⟨z, hz, _, e⟩
    rw [← e, hg z hz]

/-- Odvod inverzne funkcije: f zvezna in strogo monotona na odprtem intervalu I, f'(x) ≠ 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#inverzna
besedilo: »$$(f^{-1})'(y) = \frac{1}{f'(x)} = \frac{1}{f'(f^{-1}(y))}.$$« -/
theorem inverzna {f g : ℝ → ℝ} {I : Set ℝ} {x d : ℝ} (hI : IsOpen I) (_hc : I.OrdConnected)
    (hf : ContinuousOn f I) (hm : StrictMonoOn f I ∨ StrictAntiOn f I) (hg : ∀ z ∈ I, g (f z) = z) (hx : x ∈ I)
    (hd : HasDerivAt f d x) (h0 : d ≠ 0) : HasDerivAt g (1 / d) (f x) ∧ d = deriv f (g (f x)) := by
  have k : ContinuousAt g (f x) ∧ ∀ᶠ y in 𝓝 (f x), f (g y) = y := by
    rcases hm with hm | hm
    · exact inv_mono hI hf hm hg hx
    · have h := inv_mono (f := fun z => -f z) (g := fun y => g (-y)) hI hf.neg
        (fun a ha b hb hab => neg_lt_neg (hm ha hb hab)) (fun z hz => by simpa using hg z hz) hx
      have n : Tendsto (fun y : ℝ => -y) (𝓝 (f x)) (𝓝 (-f x)) := (continuous_neg.tendsto _)
      refine ⟨?_, ?_⟩
      · have := h.1.tendsto.comp n
        simpa [ContinuousAt, Function.comp_def] using this
      · filter_upwards [n.eventually h.2] with y hy
        simpa using hy
  have hgx := hg x hx
  refine ⟨?_, by rw [hgx, hd.deriv]⟩
  rw [one_div]
  exact HasDerivAt.of_local_left_inverse k.1 (by rwa [hgx]) h0 k.2

example := inverzna (f := Real.exp) (g := Real.log) (x := 0) isOpen_univ ordConnected_univ
  Real.continuous_exp.continuousOn (Or.inl (Real.exp_strictMono.strictMonoOn _)) (fun z _ => Real.log_exp z)
  (mem_univ 0) (Real.hasDerivAt_exp 0) (Real.exp_ne_zero 0)

/-- (ln y)' = 1/eˣ = 1/y in (arcsin y)' = 1/cos x = 1/√(1 − y²).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#inverzna-uporaba
besedilo: »Uporaba: iz $(e^x)' = e^x$ dobimo $(\ln y)' = \frac{1}{e^x} = \frac{1}{y}$. Za $y = \sin x$, $x \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$, je $\cos x > 0$, zato $(\arcsin y)' = \frac{1}{\cos x} = \frac{1}{\sqrt{1 - \sin^2 x}} = \frac{1}{\sqrt{1 - y^2}}$ za $|y| < 1$.« -/
theorem inverzna_uporaba : (∀ x y : ℝ, y = Real.exp x → HasDerivAt Real.log (1 / Real.exp x) y ∧
      1 / Real.exp x = 1 / y) ∧
    ∀ x y : ℝ, y = Real.sin x → -(Real.pi / 2) < x → x < Real.pi / 2 → 0 < Real.cos x ∧ |y| < 1 ∧
      HasDerivAt Real.arcsin (1 / Real.cos x) y ∧ 1 / Real.cos x = 1 / √(1 - Real.sin x ^ 2) ∧
      1 / √(1 - Real.sin x ^ 2) = 1 / √(1 - y ^ 2) := by
  refine ⟨?_, ?_⟩
  · rintro x y rfl
    refine ⟨?_, rfl⟩
    simpa using Real.hasDerivAt_log (Real.exp_ne_zero x)
  · rintro x y rfl h1 h2
    have c : 0 < Real.cos x := Real.cos_pos_of_mem_Ioo ⟨h1, h2⟩
    have e : Real.cos x = √(1 - Real.sin x ^ 2) := by
      rw [← Real.cos_sq', Real.sqrt_sq c.le]
    have a : |Real.sin x| < 1 := by
      rw [← sq_lt_one_iff_abs_lt_one]; nlinarith [Real.sin_sq_add_cos_sq x]
    refine ⟨c, a, ?_, by rw [← e], rfl⟩
    rw [e]
    rw [abs_lt] at a
    exact Real.hasDerivAt_arcsin a.1.ne' a.2.ne

example := inverzna_uporaba.1 0 1 (by simp)
example := inverzna_uporaba.2 0 0 (by simp) (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])

/-- Logaritemsko odvajanje: (xˣ)' = xˣ(ln x + 1) za x > 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#x-na-x
besedilo: »za $y = x^x$ je $\ln y = x \ln x$, odvajamo $\frac{y'}{y} = \ln x + 1$, torej $(x^x)' = x^x(\ln x + 1)$.« -/
theorem x_na_x {x : ℝ} (hx : 0 < x) : Real.log (x ^ x) = x * Real.log x ∧
    HasDerivAt (fun x => x * Real.log x) (Real.log x + 1) x ∧
    HasDerivAt (fun x : ℝ => x ^ x) (x ^ x * (Real.log x + 1)) x := by
  have h : HasDerivAt (fun x => x * Real.log x) (Real.log x + 1) x := by
    convert (hasDerivAt_id' x).mul (Real.hasDerivAt_log hx.ne') using 1
    simp [hx.ne']
  refine ⟨Real.log_rpow hx x, h, ?_⟩
  have k := h.exp
  rw [show Real.exp (x * Real.log x) = x ^ x by rw [Real.rpow_def_of_pos hx, mul_comm]] at k
  refine k.congr_of_eventuallyEq ?_
  filter_upwards [Ioi_mem_nhds hx] with y hy
  rw [Real.rpow_def_of_pos hy, mul_comm]

example := x_na_x (x := 1) one_pos

/-- Implicitno odvajanje krožnice x² + y² = 25; v (3, 4) je naklon −3/4.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#implicitno
besedilo: »krožnica $x^2 + y^2 = 25$. Obe strani odvajamo po $x$, pri čemer je $y$ funkcija $x$ in uporabimo verižno pravilo: $2x + 2y\, y' = 0$, torej $y' = -\frac{x}{y}$. V točki $(3, 4)$ je naklon tangente $-\frac{3}{4}$« -/
theorem implicitno {y : ℝ → ℝ} {x d : ℝ} (hy : HasDerivAt y d x) (h : ∀ᶠ t in 𝓝 x, t ^ 2 + y t ^ 2 = 25) :
    2 * x + 2 * y x * d = 0 ∧ (y x ≠ 0 → d = -(x / y x)) ∧ (x = 3 → y x = 4 → d = -(3 / 4)) := by
  have k : HasDerivAt (fun t => t ^ 2 + y t ^ 2) (2 * x + 2 * y x * d) x := by
    convert (hasDerivAt_pow 2 x).add (hy.pow 2) using 1; norm_num
  have k2 : HasDerivAt (fun t => t ^ 2 + y t ^ 2) 0 x := (hasDerivAt_const x (25 : ℝ)).congr_of_eventuallyEq h
  have e := k.unique k2
  refine ⟨e, fun h0 => ?_, fun h1 h2 => ?_⟩
  · rw [← neg_div, eq_div_iff h0]; linarith
  · subst h1; rw [h2] at e; linarith

example : -(3 / 4) = -(3 / 4 : ℝ) := by
  have hy : HasDerivAt (fun t : ℝ => √(25 - t ^ 2)) (-(3 / 4)) 3 := by
    have h := (((hasDerivAt_pow 2 (3 : ℝ)).const_sub 25).sqrt (by norm_num))
    refine h.congr_deriv ?_
    rw [show (25 : ℝ) - 3 ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num
  have h : ∀ᶠ t in 𝓝 (3 : ℝ), t ^ 2 + √(25 - t ^ 2) ^ 2 = 25 := by
    filter_upwards [Ioo_mem_nhds (show (2 : ℝ) < 3 by norm_num) (show (3 : ℝ) < 4 by norm_num)] with t ht
    rw [Real.sq_sqrt (by nlinarith [ht.1, ht.2])]; ring
  exact (implicitno hy h).2.2 rfl (by
    rw [show (25 : ℝ) - 3 ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])

/-- Višji odvodi x⁴, eˣ in sin x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#visji-odvodi
besedilo: »za $f(x) = x^4$ je $f'(x) = 4x^3$, $f''(x) = 12x^2$, $f'''(x) = 24x$, $f^{(4)}(x) = 24$, vsi nadaljnji odvodi pa so $0$. Pri $e^x$ so vsi odvodi enaki $e^x$, pri $\sin x$ pa se ponavljajo s periodo $4$: $\cos x$, $-\sin x$, $-\cos x$, $\sin x$.« -/
theorem visji (x : ℝ) : (HasDerivAt (fun x : ℝ => x ^ 4) (4 * x ^ 3) x ∧ HasDerivAt (fun x : ℝ => 4 * x ^ 3) (12 * x ^ 2) x ∧
      HasDerivAt (fun x : ℝ => 12 * x ^ 2) (24 * x) x ∧ HasDerivAt (fun x : ℝ => 24 * x) 24 x ∧
      ∀ n : ℕ, iteratedDeriv (n + 1) (fun _ : ℝ => (24 : ℝ)) x = 0) ∧
    (∀ n : ℕ, iteratedDeriv n Real.exp x = Real.exp x) ∧
    HasDerivAt Real.sin (Real.cos x) x ∧ HasDerivAt Real.cos (-Real.sin x) x ∧
    HasDerivAt (fun x => -Real.sin x) (-Real.cos x) x ∧ HasDerivAt (fun x => -Real.cos x) (Real.sin x) x := by
  refine ⟨⟨?_, ?_, ?_, ?_, fun n => by simp [iteratedDeriv_const]⟩, fun n => by rw [iteratedDeriv_eq_iterate, Real.iter_deriv_exp], Real.hasDerivAt_sin x,
    Real.hasDerivAt_cos x, (Real.hasDerivAt_sin x).neg, by have := (Real.hasDerivAt_cos x).neg; rw [neg_neg] at this; exact this⟩
  · simpa using hasDerivAt_pow 4 x
  · convert (hasDerivAt_pow 3 x).const_mul 4 using 1; norm_num; ring
  · convert (hasDerivAt_pow 2 x).const_mul 12 using 1; norm_num; ring
  · simpa using (hasDerivAt_id' x).const_mul 24

/-- f'' > 0 na intervalu I: naklon f' strogo narašča in f je (strogo) konveksna; f'' < 0: f je (strogo) konkavna.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#konveksna
besedilo: »Če je $f'' > 0$, naklon tangente narašča in graf je **konveksen** (zavija navzgor); če je $f'' < 0$, je **konkaven**.« -/
theorem konveksna {f : ℝ → ℝ} {I : Set ℝ} (hI : Convex ℝ I) (hf : DifferentiableOn ℝ f I) :
    ((∀ x ∈ I, 0 < deriv (deriv f) x) → StrictMonoOn (deriv f) I ∧ StrictConvexOn ℝ I f) ∧
    ((∀ x ∈ I, deriv (deriv f) x < 0) → StrictConcaveOn ℝ I f) := by
  refine ⟨fun h => ⟨strictMonoOn_of_deriv_pos hI (fun x hx =>
    (differentiableAt_of_deriv_ne_zero (h x hx).ne').continuousAt.continuousWithinAt) fun x hx => h x (interior_subset hx),
    strictConvexOn_of_deriv2_pos hI hf.continuousOn fun x hx => h x (interior_subset hx)⟩,
    fun h => strictConcaveOn_of_deriv2_neg hI hf.continuousOn fun x hx => h x (interior_subset hx)⟩

example := (konveksna (f := Real.exp) convex_univ Real.differentiable_exp.differentiableOn).1
  (fun x _ => by rw [Real.deriv_exp, Real.deriv_exp]; exact Real.exp_pos x)

/-! ## Razlaga 8–9 -/

/-- Tangenta je premica y = kx + n skozi (x₀, f(x₀)), katere koeficient je limita koeficientov sekant; to je natanko premica y = f(x₀) + f'(x₀)(x − x₀).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#tangenta
besedilo: »$$y = f(x_0) + f'(x_0)(x - x_0).$$« -/
theorem tangenta {f : ℝ → ℝ} {d x₀ : ℝ} (h : HasDerivAt f d x₀) (k n : ℝ) :
    (k * x₀ + n = f x₀ ∧ Tendsto (fun h => (f (x₀ + h) - f x₀) / h) (𝓝[≠] 0) (𝓝 k)) ↔
      ∀ x, k * x + n = f x₀ + d * (x - x₀) := by
  have hd : Tendsto (fun h => (f (x₀ + h) - f x₀) / h) (𝓝[≠] 0) (𝓝 d) := by
    simpa [div_eq_inv_mul] using hasDerivAt_iff_tendsto_slope_zero.mp h
  constructor
  · rintro ⟨h1, h2⟩ x
    obtain rfl := tendsto_nhds_unique h2 hd; linarith
  · intro e
    have a := e x₀
    have b := e (x₀ + 1)
    have : k = d := by linarith
    exact ⟨by linarith, this ▸ hd⟩

example := tangenta (Real.hasDerivAt_exp 0) 1 1

/-- Smerna vektorja (1, d) in (1, m) sta pravokotna natanko za m = −1/d.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#normala
besedilo: »**Normala** je pravokotna na tangento; za $f'(x_0) \neq 0$ ima smerni koeficient $-\frac{1}{f'(x_0)}$« -/
theorem normala {d : ℝ} (hd : d ≠ 0) (m : ℝ) : 1 * 1 + d * m = 0 ↔ m = -(1 / d) := by
  rw [← neg_div, eq_div_iff hd]; constructor <;> intro h <;> linarith

example := normala (d := 2) (by norm_num) 1

/-- Napaka približka f(x₀) + f'(x₀)h, deljena s h, gre proti 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#linearni-priblizek
besedilo: »$$f(x_0 + h) \approx f(x_0) + f'(x_0)\, h.$$« -/
theorem linearni {f : ℝ → ℝ} {d x₀ : ℝ} (h : HasDerivAt f d x₀) :
    Tendsto (fun h => (f (x₀ + h) - (f x₀ + d * h)) / h) (𝓝[≠] 0) (𝓝 0) := by
  have := ((definicija f d x₀).1 h).sub_const d
  rw [sub_self] at this
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht : t ≠ 0 := ht
  field_simp
  ring

example := linearni (Real.hasDerivAt_exp 0)

/-! ## Primer 1 -/

/-- Funkcija iz Primera 1: 2x² − x. -/
def p1 (x : ℝ) : ℝ := 2 * x ^ 2 - x

/-- Definicija odvoda (ponovitev).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer1-definicija
besedilo: »$f'(x_0) = \lim_{h \to 0} \dfrac{f(x_0 + h) - f(x_0)}{h}$« -/
theorem primer1_definicija (f : ℝ → ℝ) (d x : ℝ) :
    HasDerivAt f d x ↔ Tendsto (fun h => (f (x + h) - f x) / h) (𝓝[≠] 0) (𝓝 d) := definicija f d x

/-- f(1) = 1 in f(1 + h) = 1 + 3h + 2h².
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer1-korak2
besedilo: »$f(1 + h) = 2(1 + h)^2 - (1 + h) = 2 + 4h + 2h^2 - 1 - h = 1 + 3h + 2h^2$.« -/
theorem primer1_korak2 (h : ℝ) : p1 1 = 2 - 1 ∧ p1 (1 + h) = 2 * (1 + h) ^ 2 - (1 + h) ∧
    2 * (1 + h) ^ 2 - (1 + h) = 2 + 4 * h + 2 * h ^ 2 - 1 - h ∧
    2 + 4 * h + 2 * h ^ 2 - 1 - h = 1 + 3 * h + 2 * h ^ 2 := by
  refine ⟨by norm_num [p1], rfl, by ring, by ring⟩

/-- Diferenčni kvocient je 3 + 2h.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer1-kvocient
besedilo: »Diferenčni kvocient: $\dfrac{(1 + 3h + 2h^2) - 1}{h} = \dfrac{3h + 2h^2}{h} = 3 + 2h$ za $h \neq 0$.« -/
theorem primer1_kvocient {h : ℝ} (hh : h ≠ 0) : kv p1 1 h = ((1 + 3 * h + 2 * h ^ 2) - 1) / h ∧
    ((1 + 3 * h + 2 * h ^ 2) - 1) / h = (3 * h + 2 * h ^ 2) / h ∧ (3 * h + 2 * h ^ 2) / h = 3 + 2 * h := by
  refine ⟨by unfold kv p1; ring, by ring, by field_simp⟩

example := primer1_kvocient (h := 1) one_ne_zero

/-- 3 + 2h → 3.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer1-limita
besedilo: »Limita: $\lim_{h \to 0} (3 + 2h) = 3$.« -/
theorem primer1_limita : Tendsto (fun h : ℝ => 3 + 2 * h) (𝓝[≠] 0) (𝓝 3) := by
  have : ContinuousAt (fun h : ℝ => 3 + 2 * h) 0 := by fun_prop
  simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))

/-- Odvod funkcije 2x² − x.
pomozno -/
theorem p1_odvod (x : ℝ) : HasDerivAt p1 (4 * x - 1) x := by
  show HasDerivAt (fun x => 2 * x ^ 2 - x) (4 * x - 1) x
  convert ((hasDerivAt_pow 2 x).const_mul 2).sub (hasDerivAt_id' x) using 1
  norm_num; ring

/-- f'(x) = 4x − 1 in f'(1) = 3.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer1-preizkus
besedilo: »Preizkus s pravili: $f'(x) = 4x - 1$, $f'(1) = 3$.« -/
theorem primer1_preizkus : (∀ x, HasDerivAt p1 (4 * x - 1) x) ∧ (4 : ℝ) * 1 - 1 = 3 := ⟨p1_odvod, by norm_num⟩

/-- f'(1) = 3 v točki (1, 1).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer1-odgovor
besedilo: »Odgovor: $f'(1) = 3$; tangenta na graf v točki $(1, 1)$ ima smerni koeficient $3$.« -/
theorem primer1_odgovor : HasDerivAt p1 3 1 ∧ p1 1 = 1 := by
  refine ⟨?_, by norm_num [p1]⟩
  convert p1_odvod 1 using 1; norm_num

/-! ## Primer 2 -/

/-- Odvod x² sin 3x.
pomozno -/
theorem p2f (x : ℝ) : HasDerivAt (fun x => x ^ 2 * Real.sin (3 * x))
    (2 * x * Real.sin (3 * x) + 3 * x ^ 2 * Real.cos (3 * x)) x := by
  convert (hasDerivAt_pow 2 x).mul (verizno_sin 3 x) using 1
  norm_num; ring

/-- Odvod (ln x)/x.
pomozno -/
theorem p2g {x : ℝ} (hx : 0 < x) : HasDerivAt (fun x => Real.log x / x) ((1 - Real.log x) / x ^ 2) x := by
  convert (Real.hasDerivAt_log hx.ne').div (hasDerivAt_id' x) hx.ne' using 1
  simp [hx.ne']

/-- Pravili za produkt in kvocient ter (sin 3x)' = 3 cos 3x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer2-pravila
besedilo: »$(uv)' = u'v + uv'$, $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^2}$, verižno pravilo $(\sin(3x))' = 3\cos(3x)$.« -/
theorem primer2_pravila {u v : ℝ → ℝ} {u' v' x : ℝ} (hu : HasDerivAt u u' x) (hv : HasDerivAt v v' x) :
    HasDerivAt (fun x => u x * v x) (u' * v x + u x * v') x ∧
    (v x ≠ 0 → HasDerivAt (fun x => u x / v x) ((u' * v x - u x * v') / v x ^ 2) x) ∧
    HasDerivAt (fun x => Real.sin (3 * x)) (3 * Real.cos (3 * x)) x :=
  ⟨hu.mul hv, fun h => hu.div hv h, verizno_sin 3 x⟩

example := (primer2_pravila (Real.hasDerivAt_exp 0) (Real.hasDerivAt_exp 0)).2.1 (Real.exp_ne_zero 0)

/-- Odvoda faktorjev x² in sin 3x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer2-faktorja
besedilo: »Za $f$: $u = x^2$, $u' = 2x$; $v = \sin(3x)$, $v' = 3\cos(3x)$ (verižno pravilo).« -/
theorem primer2_faktorja (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x ∧
    HasDerivAt (fun x => Real.sin (3 * x)) (3 * Real.cos (3 * x)) x :=
  ⟨by simpa using hasDerivAt_pow 2 x, verizno_sin 3 x⟩

/-- f'(x) = 2x sin 3x + 3x² cos 3x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer2-f
besedilo: »$f'(x) = 2x\sin(3x) + 3x^2\cos(3x)$.« -/
theorem primer2_f (x : ℝ) : HasDerivAt (fun x => x ^ 2 * Real.sin (3 * x))
    (2 * x * Real.sin (3 * x) + 3 * x ^ 2 * Real.cos (3 * x)) x := p2f x

/-- Odvoda ln x in x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer2-g-deli
besedilo: »Za $g$: $u = \ln x$, $u' = \frac{1}{x}$; $v = x$, $v' = 1$.« -/
theorem primer2_g_deli {x : ℝ} (hx : 0 < x) : HasDerivAt Real.log (1 / x) x ∧ HasDerivAt (fun x : ℝ => x) 1 x :=
  ⟨by simpa using Real.hasDerivAt_log hx.ne', hasDerivAt_id' x⟩

example := primer2_g_deli (x := 1) one_pos

/-- g'(x) = (1 − ln x)/x².
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer2-g
besedilo: »$g'(x) = \dfrac{\frac{1}{x} \cdot x - \ln x \cdot 1}{x^2} = \dfrac{1 - \ln x}{x^2}$.« -/
theorem primer2_g {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun x => Real.log x / x) ((1 / x * x - Real.log x * 1) / x ^ 2) x ∧
    (1 / x * x - Real.log x * 1) / x ^ 2 = (1 - Real.log x) / x ^ 2 := by
  have e : (1 / x * x - Real.log x * 1) / x ^ 2 = (1 - Real.log x) / x ^ 2 := by
    rw [one_div_mul_cancel hx.ne', mul_one]
  exact ⟨e ▸ p2g hx, e⟩

example := primer2_g (x := 1) one_pos

/-- g'(1) = 1.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer2-g1
besedilo: »$g'(1) = \dfrac{1 - 0}{1} = 1$.« -/
theorem primer2_g1 : HasDerivAt (fun x => Real.log x / x) ((1 - 0) / 1) 1 ∧ ((1 : ℝ) - 0) / 1 = 1 := by
  refine ⟨?_, by norm_num⟩
  simpa using p2g one_pos

/-- Odgovor: oba odvoda in g'(1) = 1.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer2-odgovor
besedilo: »Odgovor: $f'(x) = 2x\sin 3x + 3x^2\cos 3x$, $g'(x) = \frac{1 - \ln x}{x^2}$ in $g'(1) = 1$.« -/
theorem primer2_odgovor : (∀ x, HasDerivAt (fun x => x ^ 2 * Real.sin (3 * x))
      (2 * x * Real.sin (3 * x) + 3 * x ^ 2 * Real.cos (3 * x)) x) ∧
    (∀ x : ℝ, 0 < x → HasDerivAt (fun x => Real.log x / x) ((1 - Real.log x) / x ^ 2) x) ∧
    HasDerivAt (fun x => Real.log x / x) 1 1 :=
  ⟨p2f, fun _ hx => p2g hx, by simpa using p2g one_pos⟩

example := primer2_odgovor.2.1 1 one_pos

/-! ## Primer 3 -/

/-- Funkcija iz Primera 3: √(x² + 9). -/
noncomputable def p3 (x : ℝ) : ℝ := √(x ^ 2 + 9)

/-- Odvod √(x² + 9).
pomozno -/
theorem p3_odvod (x : ℝ) : HasDerivAt p3 (2 * x / (2 * √(x ^ 2 + 9))) x := by
  show HasDerivAt (fun x => √(x ^ 2 + 9)) (2 * x / (2 * √(x ^ 2 + 9))) x
  convert ((hasDerivAt_pow 2 x).add_const 9).sqrt (by positivity) using 1
  norm_num

/-- √(4² + 9) = 5.
pomozno -/
theorem s25 : √((4 : ℝ) ^ 2 + 9) = 5 := by
  rw [show (4 : ℝ) ^ 2 + 9 = 5 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)

/-- Odvod v 4 je 4/5.
pomozno -/
theorem p3_4 : HasDerivAt p3 (4 / 5) 4 := by
  convert p3_odvod 4 using 1; rw [s25]; norm_num

/-- (√u)' = u'/(2√u), kjer je u > 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-koren
besedilo: »Verižno pravilo: $\left(\sqrt{u}\right)' = \dfrac{u'}{2\sqrt{u}}$.« -/
theorem primer3_koren {u : ℝ → ℝ} {u' x : ℝ} (hu : HasDerivAt u u' x) (h : 0 < u x) :
    HasDerivAt (fun x => √(u x)) (u' / (2 * √(u x))) x := hu.sqrt h.ne'

example := primer3_koren (Real.hasDerivAt_exp 0) (Real.exp_pos 0)

/-- f(4) = 5.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-tocka
besedilo: »$f(4) = \sqrt{16 + 9} = 5$; točka je $(4, 5)$.« -/
theorem primer3_tocka : p3 4 = √(16 + 9) ∧ √((16 : ℝ) + 9) = 5 := by
  have h := s25
  norm_num at h
  constructor
  · norm_num [p3]
  · norm_num [h]

/-- f'(x) = x/√(x² + 9), f'(4) = 4/5 = 0,8.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-odvod
besedilo: »Odvod po verižnem pravilu: $f'(x) = \dfrac{2x}{2\sqrt{x^2 + 9}} = \dfrac{x}{\sqrt{x^2 + 9}}$, torej $f'(4) = \frac{4}{5} = 0{,}8$.« -/
theorem primer3_odvod : (∀ x, HasDerivAt p3 (2 * x / (2 * √(x ^ 2 + 9))) x ∧
      2 * x / (2 * √(x ^ 2 + 9)) = x / √(x ^ 2 + 9)) ∧ HasDerivAt p3 (4 / 5) 4 ∧ (4 : ℝ) / 5 = 0.8 :=
  ⟨fun x => ⟨p3_odvod x, mul_div_mul_left _ _ two_ne_zero⟩, p3_4, by norm_num⟩

/-- Enačba tangente v x₀ = 4.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-tangenta
besedilo: »Tangenta: $y = 5 + 0{,}8(x - 4) = 0{,}8x + 1{,}8$.« -/
theorem primer3_tangenta (x : ℝ) : p3 4 + 0.8 * (x - 4) = 5 + 0.8 * (x - 4) ∧
    5 + 0.8 * (x - 4) = 0.8 * x + 1.8 := by
  constructor
  · rw [p3, s25]
  · ring

/-- Naklon normale −1/0,8 = −1,25 in njena enačba.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-normala
besedilo: »Normala: smerni koeficient $-\frac{1}{0{,}8} = -1{,}25$, torej $y = 5 - 1{,}25(x - 4) = -1{,}25x + 10$.« -/
theorem primer3_normala : -(1 / 0.8 : ℝ) = -1.25 ∧ ∀ x : ℝ, 5 - 1.25 * (x - 4) = -1.25 * x + 10 :=
  ⟨by norm_num, fun x => by ring⟩

/-- arctan 0,8 = π/4 − arctan(1/9) z mejama.
pomozno -/
theorem kot_meje : ∃ b : ℝ, 0.1091 < b ∧ b < 0.1108 ∧ Real.arctan 0.8 = Real.pi / 4 - b := by
  have hp := Real.pi_gt_three
  have t (y : ℝ) (h0 : 0 < y) (h1 : y < 1) : Real.arctan (Real.tan y) = y :=
    Real.arctan_tan (by linarith) (by linarith)
  have c (y : ℝ) (h0 : 0 < y) (h1 : y < 1) : 0 < Real.cos y :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  refine ⟨Real.arctan (1 / 9), ?_, ?_, ?_⟩
  · rw [← t 0.1091 (by norm_num) (by norm_num)]
    refine Real.arctan_strictMono ?_
    rw [Real.tan_eq_sin_div_cos, div_lt_iff₀ (c _ (by norm_num) (by norm_num))]
    have a := abs_le.1 (Real.sin_bound (x := 0.1091) (by norm_num [abs_le]))
    have b := abs_le.1 (Real.cos_bound (x := 0.1091) (by norm_num [abs_le]))
    norm_num [abs_of_pos] at a b ⊢; linarith [a.1, a.2, b.1, b.2]
  · rw [← t 0.1108 (by norm_num) (by norm_num)]
    refine Real.arctan_strictMono ?_
    rw [Real.tan_eq_sin_div_cos, lt_div_iff₀ (c _ (by norm_num) (by norm_num))]
    have a := abs_le.1 (Real.sin_bound (x := 0.1108) (by norm_num [abs_le]))
    have b := abs_le.1 (Real.cos_bound (x := 0.1108) (by norm_num [abs_le]))
    norm_num [abs_of_pos] at a b ⊢; linarith [a.1, a.2, b.1, b.2]
  · rw [eq_sub_iff_add_eq, Real.arctan_add (by norm_num), ← Real.arctan_one]
    norm_num

/-- arctan 0,8 v stopinjah je 38,7 na eno decimalko.
pomozno -/
theorem kot_st : |Real.arctan 0.8 * (180 / Real.pi) - 38.7| < 0.05 := by
  obtain ⟨b, h1, h2, h⟩ := kot_meje
  have hp := Real.pi_pos
  have p1 := Real.pi_gt_d4
  have p2 := Real.pi_lt_d4
  have e : Real.arctan 0.8 * (180 / Real.pi) = 45 - b * 180 / Real.pi := by rw [h]; field_simp; ring
  have l : 6.25 < b * 180 / Real.pi := by rw [lt_div_iff₀ hp]; linarith
  have u : b * 180 / Real.pi < 6.35 := by rw [div_lt_iff₀ hp]; linarith
  rw [e, abs_lt]; constructor <;> linarith

/-- Kot arctan 0,8 ≈ 38,7°.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-kot
besedilo: »Kot: $\alpha = \arctan 0{,}8 \approx 38{,}7^\circ$.« -/
theorem primer3_kot : |Real.arctan 0.8 * (180 / Real.pi) - 38.7| < 0.05 := kot_st

/-- Linearni približek 5,08 in natančna vrednost √25,81 ≈ 5,0804.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-priblizek
besedilo: »Približek: $f(4{,}1) \approx 5 + 0{,}8 \cdot 0{,}1 = 5{,}08$. Natančna vrednost je $\sqrt{25{,}81} \approx 5{,}0804$.« -/
theorem primer3_priblizek : (5 : ℝ) + 0.8 * 0.1 = 5.08 ∧ p3 4.1 = √25.81 ∧ |√25.81 - 5.0804| < 0.00005 ∧
    |p3 4.1 - 5.08| < 0.0005 := by
  have e : p3 4.1 = √25.81 := by norm_num [p3]
  have a : (5.08035 : ℝ) < √25.81 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √25.81 < (5.08040 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num, e, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith

/-- 3x − 5y = 0 je premica y = 0,6x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-vzporednica
besedilo: »premica $3x - 5y = 0$ je $y = 0{,}6x$« -/
theorem primer3_vzporednica (x y : ℝ) : 3 * x - 5 * y = 0 ↔ y = 0.6 * x := by
  constructor <;> intro h <;> linarith

/-- x/√(x² + 9) = 0,6 ⇔ x = 2,25; vmesni koraki; x = −2,25 ni rešitev.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-enacba
besedilo: »Iz $\dfrac{x}{\sqrt{x^2 + 9}} = 0{,}6$ sledi $x > 0$ in po kvadriranju $x^2 = 0{,}36(x^2 + 9)$, torej $0{,}64x^2 = 3{,}24$, $x^2 = 5{,}0625$ in $x = 2{,}25$ (rešitev $x = -2{,}25$ zavržemo, ker je za $x < 0$ leva stran negativna).« -/
theorem primer3_enacba : (∀ x : ℝ, x / √(x ^ 2 + 9) = 0.6 → 0 < x ∧ x ^ 2 = 0.36 * (x ^ 2 + 9) ∧
      0.64 * x ^ 2 = 3.24 ∧ x ^ 2 = 5.0625) ∧ (∀ x : ℝ, x / √(x ^ 2 + 9) = 0.6 ↔ x = 2.25) ∧
    ∀ x : ℝ, x < 0 → x / √(x ^ 2 + 9) < 0 := by
  have s : ∀ x : ℝ, 0 < √(x ^ 2 + 9) := fun x => by positivity
  have h : ∀ x : ℝ, x / √(x ^ 2 + 9) = 0.6 → 0 < x ∧ x ^ 2 = 0.36 * (x ^ 2 + 9) ∧
      0.64 * x ^ 2 = 3.24 ∧ x ^ 2 = 5.0625 := fun x hx => by
    rw [div_eq_iff (s x).ne'] at hx
    have q := Real.sq_sqrt (show 0 ≤ x ^ 2 + 9 by positivity)
    have e : x ^ 2 = 0.36 * (x ^ 2 + 9) := by
      have := congrArg (· ^ 2) hx
      simp only [mul_pow, q] at this
      linarith
    exact ⟨by rw [hx]; have := s x; positivity, e, by linarith, by linarith⟩
  refine ⟨h, fun x => ⟨fun hx => ?_, ?_⟩, fun x hx => div_neg_of_neg_of_pos hx (s x)⟩
  · obtain ⟨h0, _, _, h3⟩ := h x hx
    nlinarith
  · rintro rfl
    rw [show (2.25 : ℝ) ^ 2 + 9 = 3.75 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num

example := primer3_enacba.1 2.25 ((primer3_enacba.2.1 2.25).2 rfl)
example := primer3_enacba.2.2 (-2.25) (by norm_num)

/-- f(2,25) = 3,75.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-dotikalisce
besedilo: »$f(2{,}25) = \sqrt{5{,}0625 + 9} = \sqrt{14{,}0625} = 3{,}75$; točka je $(2{,}25;\ 3{,}75)$.« -/
theorem primer3_dotikalisce : p3 2.25 = √(5.0625 + 9) ∧ √((5.0625 : ℝ) + 9) = √14.0625 ∧ √(14.0625 : ℝ) = 3.75 := by
  refine ⟨by norm_num [p3], by norm_num, ?_⟩
  rw [show (14.0625 : ℝ) = 3.75 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)

/-- |f'(x)| < 1, zato f'(x) = 1 nima rešitve.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-ni-tangente
besedilo: »Tangenta, vzporedna z $y = x$, bi zahtevala $f'(x) = 1$. Ker je $\sqrt{x^2 + 9} > \sqrt{x^2} = |x|$, je $|f'(x)| = \frac{|x|}{\sqrt{x^2 + 9}} < 1$ za vsak $x$, zato take tangente ni.« -/
theorem primer3_ni (x : ℝ) : √(x ^ 2 + 9) > √(x ^ 2) ∧ √(x ^ 2) = |x| ∧
    |x / √(x ^ 2 + 9)| = |x| / √(x ^ 2 + 9) ∧ |x| / √(x ^ 2 + 9) < 1 ∧ ¬ HasDerivAt p3 1 x := by
  have a : √(x ^ 2 + 9) > √(x ^ 2) := Real.sqrt_lt_sqrt (sq_nonneg x) (by linarith)
  have p : 0 < √(x ^ 2 + 9) := by positivity
  have b : |x| / √(x ^ 2 + 9) < 1 := by rw [div_lt_one p, ← Real.sqrt_sq_eq_abs]; exact a
  have c : |x / √(x ^ 2 + 9)| = |x| / √(x ^ 2 + 9) := by rw [abs_div, abs_of_pos p]
  refine ⟨a, Real.sqrt_sq_eq_abs x, c, b, fun h => ?_⟩
  have := h.unique (p3_odvod x)
  rw [(primer3_odvod.1 x).2] at this
  rw [← c, ← this] at b; norm_num at b

/-- Odvod v 4 (naklon tangente 0,8), tangenta, normala, kot, približek, vzporedna tangenta v (2,25; 3,75) in neobstoj tangente z naklonom 1.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#primer3-odgovor
besedilo: »Odgovor: tangenta $y = 0{,}8x + 1{,}8$, normala $y = -1{,}25x + 10$, kot z osjo $x$ je približno $38{,}7^\circ$, $f(4{,}1) \approx 5{,}08$; tangenta je vzporedna s $3x - 5y = 0$ v točki $(2{,}25;\ 3{,}75)$, tangente, vzporedne z $y = x$, pa ni, ker je naklon vedno manjši od $1$.« -/
theorem primer3_odgovor : HasDerivAt p3 0.8 4 ∧ (∀ x : ℝ, p3 4 + 0.8 * (x - 4) = 0.8 * x + 1.8) ∧
    (∀ x : ℝ, p3 4 - 1 / 0.8 * (x - 4) = -1.25 * x + 10) ∧ |Real.arctan 0.8 * (180 / Real.pi) - 38.7| < 0.05 ∧
    |p3 4.1 - 5.08| < 0.0005 ∧ (∀ x, HasDerivAt p3 0.6 x ↔ x = 2.25) ∧ p3 2.25 = 3.75 ∧
    ∀ x, ¬ HasDerivAt p3 1 x := by
  refine ⟨primer3_odvod.2.2 ▸ p3_4, fun x => by rw [p3, s25]; ring, fun x => by rw [p3, s25]; ring, kot_st, primer3_priblizek.2.2.2, fun x => ?_,
    by rw [primer3_dotikalisce.1, primer3_dotikalisce.2.1, primer3_dotikalisce.2.2], fun x => (primer3_ni x).2.2.2.2⟩
  rw [← primer3_enacba.2.1 x, ← (primer3_odvod.1 x).2]
  exact ⟨fun h => (p3_odvod x).unique h, fun h => h ▸ p3_odvod x⟩

/-! ## Pogoste napake in povzetek -/

/-- (x² sin x)' = 2x sin x + x² cos x in ni 2x cos x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#napaka-produkt
besedilo: »$(x^2 \sin x)' \neq 2x \cos x$. Pravilo za produkt ima dva člena: $2x\sin x + x^2\cos x$.« -/
theorem napaka_produkt : (∀ x, HasDerivAt (fun x => x ^ 2 * Real.sin x) (2 * x * Real.sin x + x ^ 2 * Real.cos x) x) ∧
    ¬ ∀ x, HasDerivAt (fun x => x ^ 2 * Real.sin x) (2 * x * Real.cos x) x := by
  have h : ∀ x, HasDerivAt (fun x => x ^ 2 * Real.sin x) (2 * x * Real.sin x + x ^ 2 * Real.cos x) x := fun x => by
    convert (hasDerivAt_pow 2 x).mul (Real.hasDerivAt_sin x) using 1; norm_num
  refine ⟨h, fun k => ?_⟩
  have := (h Real.pi).unique (k Real.pi)
  simp at this
  nlinarith [mul_pos Real.pi_pos (sub_pos.2 (lt_trans (by norm_num : (2 : ℝ) < 3) Real.pi_gt_three))]

/-- (sin 3x)' = 3 cos 3x, ne cos 3x; (e⁻²ˣ)' = −2e⁻²ˣ.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#napaka-notranja
besedilo: »$(\sin 3x)' \neq \cos 3x$; pravilno je $3\cos 3x$. Prav tako $(e^{-2x})' = -2e^{-2x}$.« -/
theorem napaka_notranja : (¬ ∀ x, HasDerivAt (fun x => Real.sin (3 * x)) (Real.cos (3 * x)) x) ∧
    ∀ x, HasDerivAt (fun x => Real.sin (3 * x)) (3 * Real.cos (3 * x)) x ∧
      HasDerivAt (fun x => Real.exp (-2 * x)) (-2 * Real.exp (-2 * x)) x := by
  refine ⟨fun k => ?_, fun x => ⟨verizno_sin 3 x, ?_⟩⟩
  · have := (k 0).unique (verizno_sin 3 0)
    simp at this
  · convert ((hasDerivAt_id' x).const_mul (-2)).exp using 1
    simp [mul_comm]

/-- (aˣ)' = aˣ ln a za a > 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#napaka-eksponentna
besedilo: »Pri eksponentni funkciji je $(a^x)' = a^x \ln a$.« -/
theorem napaka_eksponentna {a : ℝ} (ha : 0 < a) (x : ℝ) : HasDerivAt (fun x => a ^ x) (a ^ x * Real.log a) x :=
  tabela_eksponentna ha x

example := napaka_eksponentna (a := 2) (by norm_num) 1

/-- Odvod konstant e² in π³ je 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#napaka-konstanta
besedilo: »Števili $e^2$ in $\pi^3$ sta konstanti, zato je njun odvod $0$« -/
theorem napaka_konstanta (x : ℝ) : HasDerivAt (fun _ : ℝ => Real.exp 1 ^ 2) 0 x ∧
    HasDerivAt (fun _ : ℝ => Real.pi ^ 3) 0 x := ⟨hasDerivAt_const x _, hasDerivAt_const x _⟩

/-- (c·e^(−kt))' = −k·c·e^(−kt).
pomozno -/
theorem razpad (c k t : ℝ) : HasDerivAt (fun t => c * Real.exp (-k * t)) (-(k * c * Real.exp (-k * t))) t := by
  convert (((hasDerivAt_id' t).const_mul (-k)).exp).const_mul c using 1
  simp; ring

/-- (e^(−kt))' = −k e^(−kt).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#napaka-spremenljivka
besedilo: »Pri $f(t) = e^{-kt}$ odvajamo po $t$, $k$ je konstanta: $f'(t) = -k e^{-kt}$.« -/
theorem napaka_spremenljivka (k t : ℝ) : HasDerivAt (fun t => Real.exp (-k * t)) (-k * Real.exp (-k * t)) t := by
  convert razpad 1 k t using 1
  · ext; simp
  · ring

/-- Odvod kot limita (povzetek).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#povzetek-definicija
besedilo: »$f'(x_0) = \lim_{h \to 0} \frac{f(x_0 + h) - f(x_0)}{h}$« -/
theorem povzetek_definicija {f : ℝ → ℝ} {x : ℝ} (h : DifferentiableAt ℝ f x) :
    Tendsto (fun h => (f (x + h) - f x) / h) (𝓝[≠] 0) (𝓝 (deriv f x)) := (definicija _ _ _).1 h.hasDerivAt

example := povzetek_definicija (f := Real.exp) (x := 0) Real.differentiable_exp.differentiableAt

/-- Najpomembnejši odvodi (x > 0 pri xʳ in ln x).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#povzetek-tabela
besedilo: »$(x^r)' = r x^{r-1}$, $(e^x)' = e^x$, $(\ln x)' = \frac{1}{x}$, $(\sin x)' = \cos x$, $(\cos x)' = -\sin x$, $(\arctan x)' = \frac{1}{1 + x^2}$.« -/
theorem povzetek_tabela : (∀ r x : ℝ, 0 < x → HasDerivAt (fun x => x ^ r) (r * x ^ (r - 1)) x) ∧
    (∀ x, HasDerivAt Real.exp (Real.exp x) x) ∧ (∀ x : ℝ, 0 < x → HasDerivAt Real.log (1 / x) x) ∧
    (∀ x, HasDerivAt Real.sin (Real.cos x) x) ∧ (∀ x, HasDerivAt Real.cos (-Real.sin x) x) ∧
    ∀ x, HasDerivAt Real.arctan (1 / (1 + x ^ 2)) x :=
  ⟨fun r _ hx => tabela_potenca r hx, Real.hasDerivAt_exp, fun _ hx => (primer2_g_deli hx).1, Real.hasDerivAt_sin,
    Real.hasDerivAt_cos, arctan_odvod⟩

example := povzetek_tabela.1 2 1 one_pos
example := povzetek_tabela.2.2.1 1 one_pos

/-- Produkt in kvocient (povzetek).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#povzetek-pravili
besedilo: »$(fg)' = f'g + fg'$, $\left(\frac{f}{g}\right)' = \frac{f'g - fg'}{g^2}$.« -/
theorem povzetek_pravili {f g : ℝ → ℝ} {f' g' x : ℝ} (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x)
    (h : g x ≠ 0) : HasDerivAt (fun x => f x * g x) (f' * g x + f x * g') x ∧
    HasDerivAt (fun x => f x / g x) ((f' * g x - f x * g') / g x ^ 2) x := ⟨hf.mul hg, hf.div hg h⟩

example := povzetek_pravili (Real.hasDerivAt_sin 0) (Real.hasDerivAt_exp 0) (Real.exp_ne_zero 0)

/-- Verižno pravilo (povzetek).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#povzetek-verizno
besedilo: »Verižno pravilo: $(f(g(x)))' = f'(g(x))\, g'(x)$.« -/
theorem povzetek_verizno {f g : ℝ → ℝ} {f' g' x : ℝ} (hg : HasDerivAt g g' x) (hf : HasDerivAt f f' (g x)) :
    HasDerivAt (fun x => f (g x)) (f' * g') x := hf.comp x hg

example := povzetek_verizno (Real.hasDerivAt_sin 0) (Real.hasDerivAt_exp (Real.sin 0))

/-- Tangenta in naklon normale (povzetek).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#povzetek-tangenta
besedilo: »Tangenta: $y = f(x_0) + f'(x_0)(x - x_0)$; normala ima smerni koeficient $-\frac{1}{f'(x_0)}$.« -/
theorem povzetek_tangenta {f : ℝ → ℝ} {d x₀ : ℝ} (h : HasDerivAt f d x₀) (hd : d ≠ 0) :
    (∀ k n : ℝ, (k * x₀ + n = f x₀ ∧ Tendsto (fun h => (f (x₀ + h) - f x₀) / h) (𝓝[≠] 0) (𝓝 k)) ↔
      ∀ x, k * x + n = f x₀ + d * (x - x₀)) ∧
    ∀ m : ℝ, 1 * 1 + d * m = 0 ↔ m = -(1 / d) := ⟨tangenta h, normala hd⟩

example := povzetek_tangenta (Real.hasDerivAt_exp 0) (Real.exp_ne_zero 0)

/-! ## Naloga 1 -/

/-- Funkcija iz Naloge 1. -/
noncomputable def nal1 (a b x : ℝ) : ℝ := if x ≤ 1 then a * x ^ 2 + b else Real.log x / x

/-- Odvod f levo in desno od 1.
pomozno -/
theorem nal1_kosa (a b : ℝ) {x : ℝ} : (x < 1 → HasDerivAt (nal1 a b) (2 * a * x) x) ∧
    (1 < x → HasDerivAt (nal1 a b) ((1 - Real.log x) / x ^ 2) x) := by
  constructor <;> intro hx
  · have l : HasDerivAt (fun x : ℝ => a * x ^ 2 + b) (2 * a * x) x := by
      convert ((hasDerivAt_pow 2 x).const_mul a).add_const b using 1; push_cast; ring
    refine l.congr_of_eventuallyEq ?_
    filter_upwards [Iio_mem_nhds hx] with y hy using ite_eq_left hy.le
  · refine (p2g (one_pos.trans hx)).congr_of_eventuallyEq ?_
    filter_upwards [Ioi_mem_nhds hx] with y hy using ite_eq_right (not_le.2 hy)

/-- Odvod (ln x)/x v 1 je 1.
pomozno -/
theorem p2g1 : HasDerivAt (fun x => Real.log x / x) 1 1 := by simpa using p2g one_pos

/-- Levi odvod f v 1.
pomozno -/
theorem nal1_levi (a b : ℝ) : HasDerivWithinAt (nal1 a b) (2 * a) (Iic 1) 1 := by
  have l : HasDerivAt (fun x : ℝ => a * x ^ 2 + b) (2 * a) 1 := by
    convert ((hasDerivAt_pow 2 1).const_mul a).add_const b using 1; push_cast; ring
  exact l.hasDerivWithinAt.congr (fun x hx => ite_eq_left hx) (ite_eq_left le_rfl)

/-- Desni odvod f v 1, če je a + b = 0.
pomozno -/
theorem nal1_desni {a b : ℝ} (e : a + b = 0) : HasDerivWithinAt (nal1 a b) 1 (Ici 1) 1 :=
  p2g1.hasDerivWithinAt.congr (fun x hx => by
    rcases (mem_Ici.1 hx).eq_or_lt with rfl | hx
    · simp [nal1, e]
    · exact ite_eq_right (not_le.2 hx)) (by simp [nal1, e])

/-- Pri a = 1/2, b = −1/2 je f'(1) = 1.
pomozno -/
theorem nal1_ena : HasDerivAt (nal1 (1 / 2) (-1 / 2)) 1 1 := by
  have L := nal1_levi (1 / 2) (-1 / 2)
  rw [show (2 : ℝ) * (1 / 2) = 1 by norm_num] at L
  have := L.union (nal1_desni (a := 1 / 2) (b := -1 / 2) (by norm_num))
  rwa [Iic_union_Ici, hasDerivWithinAt_univ] at this

/-- Zunaj 1 je f odvedljiva za vse a, b.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-zunaj-ena
besedilo: »Na $(-\infty, 1)$ in $(1, \infty)$ je $f$ odvedljiva kot polinom oziroma kvocient odvedljivih funkcij z neničelnim imenovalcem.« -/
theorem naloga1_zunaj (a b : ℝ) : ∀ x ∈ Iio (1 : ℝ) ∪ Ioi 1, DifferentiableAt ℝ (nal1 a b) x := fun _ hx =>
  hx.elim (fun h => ((nal1_kosa a b).1 h).differentiableAt) fun h => ((nal1_kosa a b).2 h).differentiableAt

example := naloga1_zunaj 1 1 2 (Or.inr (by norm_num [mem_Ioi]))

/-- Desna limita v 1 je 0, f(1) = a + b; če je f v 1 odvedljiva, je zvezna in 0 = a + b.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-zveznost
besedilo: »Odvedljiva funkcija je zvezna, zato mora veljati $\lim_{x \to 1^+} \frac{\ln x}{x} = f(1)$: $0 = a + b$.« -/
theorem naloga1_zveznost : Tendsto (fun x => Real.log x / x) (𝓝[>] 1) (𝓝 0) ∧ ∀ a b : ℝ, nal1 a b 1 = a + b ∧
    (DifferentiableAt ℝ (nal1 a b) 1 → ContinuousAt (nal1 a b) 1 ∧ 0 = nal1 a b 1 ∧ 0 = a + b) := by
  have t : Tendsto (fun x => Real.log x / x) (𝓝[>] 1) (𝓝 0) := by
    simpa using p2g1.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 1))
  refine ⟨t, fun a b => ?_⟩
  have v : nal1 a b 1 = a + b := by simp [nal1]
  refine ⟨v, fun h => ?_⟩
  have e : 0 = nal1 a b 1 := by
    refine tendsto_nhds_unique (t.congr' ?_) (h.continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
    filter_upwards [self_mem_nhdsWithin] with x hx using (ite_eq_right (not_le.2 hx)).symm
  exact ⟨h.continuousAt, e, e.trans v⟩

example := (naloga1_zveznost.2 (1 / 2) (-1 / 2)).2 nal1_ena.differentiableAt

/-- Levi odvod 2a; desni diferenčni kvocient pri a + b = 0 in njegova limita 1; pogoja določata a in b.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-enostranska
besedilo: »Levi odvod v $1$ je $2a \cdot 1 = 2a$. Desni odvod po definiciji, z $f(1) = a + b = 0$: $\frac{f(1 + h) - f(1)}{h} = \frac{\ln(1 + h)}{h} \cdot \frac{1}{1 + h} \to 1 \cdot 1 = 1$ za $h \to 0^+$ (znana limita $\lim_{h \to 0}\frac{\ln(1 + h)}{h} = 1$). Pogoj $2a = 1$ da $a = \frac{1}{2}$, $b = -\frac{1}{2}$.« -/
theorem naloga1_enostranska : (∀ a b : ℝ, HasDerivWithinAt (nal1 a b) (2 * a * 1) (Iic 1) 1 ∧ 2 * a * 1 = 2 * a) ∧
    (∀ a b h : ℝ, a + b = 0 → 0 < h → (nal1 a b (1 + h) - nal1 a b 1) / h = Real.log (1 + h) / h * (1 / (1 + h))) ∧
    Tendsto (fun h => Real.log (1 + h) / h * (1 / (1 + h))) (𝓝[>] 0) (𝓝 (1 * 1)) ∧
    Tendsto (fun h => Real.log (1 + h) / h) (𝓝[≠] 0) (𝓝 1) ∧
    ∀ a b : ℝ, a + b = 0 ∧ 2 * a = 1 ↔ a = 1 / 2 ∧ b = -1 / 2 := by
  have t : Tendsto (fun h => Real.log (1 + h) / h) (𝓝[≠] 0) (𝓝 1) := by
    simpa using (definicija _ _ _).1 (Real.hasDerivAt_log one_ne_zero)
  refine ⟨fun a b => ⟨by rw [mul_one]; exact nal1_levi a b, mul_one _⟩, fun a b h e hh => ?_, ?_, t, fun a b => ?_⟩
  · have h1 : nal1 a b (1 + h) = Real.log (1 + h) / (1 + h) := ite_eq_right (by linarith)
    have h2 : nal1 a b 1 = 0 := by simp [nal1, e]
    have : 1 + h ≠ 0 := by linarith
    rw [h1, h2]; field_simp; ring
  · refine (t.mono_left (nhdsWithin_mono 0 fun x hx => ne_of_gt hx)).mul ?_
    have : ContinuousAt (fun h : ℝ => 1 / (1 + h)) 0 := continuousAt_const.div (by fun_prop) (by norm_num)
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  · constructor
    · rintro ⟨h1, h2⟩; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num

example := naloga1_enostranska.2.1 1 (-1) 1 (by norm_num) one_pos

/-- f je odvedljiva na ℝ natanko za a = 1/2, b = −1/2.
pomozno -/
theorem naloga1_parametra (a b : ℝ) : Differentiable ℝ (nal1 a b) ↔ a = 1 / 2 ∧ b = -1 / 2 := by
  constructor
  · intro h
    have e := ((naloga1_zveznost.2 a b).2 (h 1)).2.2.symm
    have h1 := (uniqueDiffOn_Iic 1 1 self_mem_Iic).eq_deriv _ (nal1_levi a b) (h 1).hasDerivAt.hasDerivWithinAt
    have h2 := (uniqueDiffOn_Ici 1 1 self_mem_Ici).eq_deriv _ (nal1_desni e) (h 1).hasDerivAt.hasDerivWithinAt
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x
    rcases lt_trichotomy x 1 with hx | rfl | hx
    · exact naloga1_zunaj _ _ x (Or.inl hx)
    · exact nal1_ena.differentiableAt
    · exact naloga1_zunaj _ _ x (Or.inr hx)

/-- Odvod f na obeh straneh točke 1 (pri a = 1/2 je levo 2ax = x).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-odvod
besedilo: »Za $x > 1$ je $f'(x) = \left(\frac{\ln x}{x}\right)' = \frac{1 - \ln x}{x^2}$ (pravilo za kvocient), za $x < 1$ pa $f'(x) = 2ax = x$.« -/
theorem naloga1_odvod (b : ℝ) : (∀ x > 1, HasDerivAt (nal1 (1 / 2) b) ((1 - Real.log x) / x ^ 2) x) ∧
    ∀ x < 1, HasDerivAt (nal1 (1 / 2) b) (2 * (1 / 2) * x) x ∧ 2 * (1 / 2) * x = x :=
  ⟨fun _ hx => (nal1_kosa _ b).2 hx, fun _ hx => ⟨(nal1_kosa _ b).1 hx, by ring⟩⟩

example := (naloga1_odvod 0).1 2 (by norm_num)
example := (naloga1_odvod 0).2 0 (by norm_num)

/-- f'(x) = 0 natanko za x = 0 ali x = e; vrednosti f(0) = −1/2, f(e) = 1/e ≈ 0,368 in f'(1) = 1.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-vodoravne
besedilo: »Vodoravne tangente ($f' = 0$): za $x < 1$ pri $x = 0$, $f(0) = -\frac{1}{2}$. Za $x > 1$ pri $\ln x = 1$, torej $x = e$, $f(e) = \frac{1}{e} \approx 0{,}368$. V $x = 1$ je $f'(1) = 1 \neq 0$.« -/
theorem naloga1_vodoravne : (∀ x, HasDerivAt (nal1 (1 / 2) (-1 / 2)) 0 x ↔ x = 0 ∨ x = Real.exp 1) ∧
    (∀ x : ℝ, 0 < x → (Real.log x = 1 ↔ x = Real.exp 1)) ∧ 1 < Real.exp 1 ∧
    nal1 (1 / 2) (-1 / 2) 0 = -1 / 2 ∧ nal1 (1 / 2) (-1 / 2) (Real.exp 1) = 1 / Real.exp 1 ∧
    |1 / Real.exp 1 - 0.368| < 0.0005 ∧ HasDerivAt (nal1 (1 / 2) (-1 / 2)) 1 1 := by
  have g := Real.exp_one_gt_d9
  have g' := Real.exp_one_lt_d9
  have e1 : 1 < Real.exp 1 := by linarith
  have p := Real.exp_pos 1
  have l : ∀ x : ℝ, 0 < x → (Real.log x = 1 ↔ x = Real.exp 1) := fun x hx =>
    ⟨fun h => by rw [← h, Real.exp_log hx], fun h => by rw [h, Real.log_exp]⟩
  refine ⟨fun x => ?_, l, e1, by norm_num [nal1], ?_, ?_, nal1_ena⟩
  · rcases lt_trichotomy x 1 with hx | rfl | hx
    · have d := (naloga1_odvod (-1 / 2)).2 x hx
      rw [d.2] at d
      refine ⟨fun h => Or.inl (d.1.unique h), fun h => ?_⟩
      rcases h with rfl | rfl
      · exact d.1
      · linarith
    · refine ⟨fun h => absurd (nal1_ena.unique h) one_ne_zero, fun h => ?_⟩
      rcases h with h | h
      · norm_num at h
      · linarith
    · have d := (naloga1_odvod (-1 / 2)).1 x hx
      have hx0 : 0 < x := by linarith
      constructor
      · intro h
        have h := d.unique h
        rw [div_eq_zero_iff, or_iff_left (by positivity)] at h
        exact Or.inr ((l x hx0).1 (by linarith))
      · rintro (h | h)
        · linarith
        · rw [(l x hx0).2 h, sub_self, zero_div] at d; exact d
  · rw [nal1, ite_eq_right (not_le.2 e1), Real.log_exp]
  · have a : 1 / Real.exp 1 < 0.3685 := by rw [div_lt_iff₀ p]; linarith
    have b : 0.3675 < 1 / Real.exp 1 := by rw [lt_div_iff₀ p]; linarith
    rw [abs_lt]; constructor <;> linarith

example := naloga1_vodoravne.2.1 2 two_pos

/-- Tangenta v e²: vrednost, odvod in enačba.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-tangenta
besedilo: »$f(e^2) = \frac{2}{e^2}$, $f'(e^2) = \frac{1 - 2}{e^4} = -\frac{1}{e^4}$, zato $y = \frac{2}{e^2} - \frac{1}{e^4}(x - e^2)$.« -/
theorem naloga1_tangenta : nal1 (1 / 2) (-1 / 2) (Real.exp 1 ^ 2) = 2 / Real.exp 1 ^ 2 ∧
    HasDerivAt (nal1 (1 / 2) (-1 / 2)) ((1 - 2) / Real.exp 1 ^ 4) (Real.exp 1 ^ 2) ∧
    (1 - 2) / Real.exp 1 ^ 4 = -(1 / Real.exp 1 ^ 4) ∧
    ∀ x, nal1 (1 / 2) (-1 / 2) (Real.exp 1 ^ 2) + (1 - 2) / Real.exp 1 ^ 4 * (x - Real.exp 1 ^ 2) =
      2 / Real.exp 1 ^ 2 - 1 / Real.exp 1 ^ 4 * (x - Real.exp 1 ^ 2) := by
  have e1 : 1 < Real.exp 1 ^ 2 := one_lt_pow₀ naloga1_vodoravne.2.2.1 two_ne_zero
  have l : Real.log (Real.exp 1 ^ 2) = 2 := by rw [Real.log_pow, Real.log_exp]; norm_num
  have v : nal1 (1 / 2) (-1 / 2) (Real.exp 1 ^ 2) = 2 / Real.exp 1 ^ 2 := by rw [nal1, ite_eq_right (not_le.2 e1), l]
  have d := (naloga1_odvod (-1 / 2)).1 _ e1
  rw [l, ← pow_mul] at d
  exact ⟨v, d, by ring, fun x => by rw [v]; ring⟩

/-- Presečišče tangente z osjo x je x = 3e² ≈ 22,17.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-presecisce
besedilo: »iz $y = 0$ sledi $\frac{x - e^2}{e^4} = \frac{2}{e^2}$, torej $x - e^2 = 2e^2$ in $x = 3e^2 \approx 22{,}17$.« -/
theorem naloga1_presecisce : (∀ x : ℝ, (2 / Real.exp 1 ^ 2 - (x - Real.exp 1 ^ 2) / Real.exp 1 ^ 4 = 0 ↔
      (x - Real.exp 1 ^ 2) / Real.exp 1 ^ 4 = 2 / Real.exp 1 ^ 2) ∧
    ((x - Real.exp 1 ^ 2) / Real.exp 1 ^ 4 = 2 / Real.exp 1 ^ 2 ↔ x - Real.exp 1 ^ 2 = 2 * Real.exp 1 ^ 2) ∧
    (x - Real.exp 1 ^ 2 = 2 * Real.exp 1 ^ 2 ↔ x = 3 * Real.exp 1 ^ 2)) ∧ |3 * Real.exp 1 ^ 2 - 22.17| < 0.005 := by
  have p := Real.exp_pos 1
  refine ⟨fun x => ⟨?_, ?_, ?_⟩, ?_⟩
  · constructor <;> intro h <;> linarith
  · rw [div_eq_iff (by positivity), show 2 / Real.exp 1 ^ 2 * Real.exp 1 ^ 4 = 2 * Real.exp 1 ^ 2 by field_simp]
  · constructor <;> intro h <;> linarith
  · have g := Real.exp_one_gt_d9
    have g' := Real.exp_one_lt_d9
    rw [abs_lt]; constructor <;> nlinarith

/-- Odgovor Naloge 1: parametra, vodoravni tangenti, tangenta v e² in njeno presečišče z osjo x.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga1-odgovor
besedilo: »Odgovor: $a = \frac{1}{2}$, $b = -\frac{1}{2}$; vodoravni tangenti sta v točkah $\left(0, -\frac{1}{2}\right)$ in $\left(e, \frac{1}{e}\right)$; tangenta v $x_0 = e^2$ je $y = \frac{2}{e^2} - \frac{x - e^2}{e^4}$ in seka os $x$ v $x = 3e^2 \approx 22{,}17$.« -/
theorem naloga1_odgovor : (∀ a b : ℝ, Differentiable ℝ (nal1 a b) ↔ a = 1 / 2 ∧ b = -1 / 2) ∧
    (∀ x, HasDerivAt (nal1 (1 / 2) (-1 / 2)) 0 x ↔ x = 0 ∨ x = Real.exp 1) ∧
    nal1 (1 / 2) (-1 / 2) 0 = -1 / 2 ∧ nal1 (1 / 2) (-1 / 2) (Real.exp 1) = 1 / Real.exp 1 ∧
    HasDerivAt (nal1 (1 / 2) (-1 / 2)) (-(1 / Real.exp 1 ^ 4)) (Real.exp 1 ^ 2) ∧
    (∀ x, nal1 (1 / 2) (-1 / 2) (Real.exp 1 ^ 2) + -(1 / Real.exp 1 ^ 4) * (x - Real.exp 1 ^ 2) =
      2 / Real.exp 1 ^ 2 - (x - Real.exp 1 ^ 2) / Real.exp 1 ^ 4) ∧
    (∀ x, 2 / Real.exp 1 ^ 2 - (x - Real.exp 1 ^ 2) / Real.exp 1 ^ 4 = 0 ↔ x = 3 * Real.exp 1 ^ 2) ∧
    |3 * Real.exp 1 ^ 2 - 22.17| < 0.005 :=
  ⟨naloga1_parametra, naloga1_vodoravne.1, naloga1_vodoravne.2.2.2.1, naloga1_vodoravne.2.2.2.2.1,
    naloga1_tangenta.2.2.1 ▸ naloga1_tangenta.2.1, fun x => by rw [naloga1_tangenta.1]; ring,
    fun x => (naloga1_presecisce.1 x).1.trans ((naloga1_presecisce.1 x).2.1.trans (naloga1_presecisce.1 x).2.2),
    naloga1_presecisce.2⟩


/-! ## Naloga 2 in 3 -/

/-- Izrek o odvodu inverzne funkcije.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga2-izrek
besedilo: »naj bo $f$ zvezna in strogo monotona na odprtem intervalu $I$ ter odvedljiva v $x \in I$ z $f'(x) \neq 0$. Potem je $f^{-1}$ odvedljiva v $y = f(x)$ in $(f^{-1})'(y) = \frac{1}{f'(x)}$.« -/
theorem naloga2_izrek {f g : ℝ → ℝ} {I : Set ℝ} {x d : ℝ} (hI : IsOpen I) (hc : I.OrdConnected)
    (hf : ContinuousOn f I) (hm : StrictMonoOn f I ∨ StrictAntiOn f I) (hg : ∀ z ∈ I, g (f z) = z) (hx : x ∈ I)
    (hd : HasDerivAt f d x) (h0 : d ≠ 0) : HasDerivAt g (1 / d) (f x) := (inverzna hI hc hf hm hg hx hd h0).1

example := naloga2_izrek (f := Real.exp) (g := Real.log) (x := 0) isOpen_univ ordConnected_univ
  Real.continuous_exp.continuousOn (Or.inl (Real.exp_strictMono.strictMonoOn _)) (fun z _ => Real.log_exp z)
  (mem_univ 0) (Real.hasDerivAt_exp 0) (Real.exp_ne_zero 0)

/-- tan je na (−π/2, π/2) zvezna, strogo naraščajoča in ima odvod 1/cos² x > 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga2-tangens
besedilo: »Za $\arctan$: $f(x) = \tan x$ je na $I = \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ zvezna, strogo naraščajoča in $f'(x) = \frac{1}{\cos^2 x} > 0$, pogoji so torej izpolnjeni.« -/
theorem naloga2_tangens : ContinuousOn Real.tan (Ioo (-(Real.pi / 2)) (Real.pi / 2)) ∧
    StrictMonoOn Real.tan (Ioo (-(Real.pi / 2)) (Real.pi / 2)) ∧
    ∀ x ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2), HasDerivAt Real.tan (1 / Real.cos x ^ 2) x ∧ 0 < 1 / Real.cos x ^ 2 := by
  refine ⟨Real.continuousOn_tan_Ioo, Real.strictMonoOn_tan, fun x hx => ?_⟩
  have c : 0 < Real.cos x := Real.cos_pos_of_mem_Ioo hx
  exact ⟨Real.hasDerivAt_tan c.ne', by positivity⟩

example := naloga2_tangens.2.2 0 ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩

/-- (arctan y)' = cos² x = 1/(1 + tan² x) = 1/(1 + y²).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga2-arctan
besedilo: »Za $y = \tan x$ je $(\arctan y)' = \cos^2 x = \frac{1}{1 + \tan^2 x} = \frac{1}{1 + y^2}$, kjer smo uporabili $1 + \tan^2 x = \frac{1}{\cos^2 x}$. Z oznako $x$ namesto $y$: $(\arctan x)' = \frac{1}{1 + x^2}$.« -/
theorem naloga2_arctan : (∀ x y : ℝ, x ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) → y = Real.tan x →
      HasDerivAt Real.arctan (Real.cos x ^ 2) y ∧ Real.cos x ^ 2 = 1 / (1 + Real.tan x ^ 2) ∧
      1 / (1 + Real.tan x ^ 2) = 1 / (1 + y ^ 2) ∧ 1 + Real.tan x ^ 2 = 1 / Real.cos x ^ 2) ∧
    ∀ x, HasDerivAt Real.arctan (1 / (1 + x ^ 2)) x := by
  refine ⟨?_, arctan_odvod⟩
  rintro x y hx rfl
  have c : 0 < Real.cos x := Real.cos_pos_of_mem_Ioo hx
  have e : 1 + Real.tan x ^ 2 = 1 / Real.cos x ^ 2 := by
    rw [Real.tan_eq_sin_div_cos]; field_simp; linarith [Real.sin_sq_add_cos_sq x]
  have e2 : Real.cos x ^ 2 = 1 / (1 + Real.tan x ^ 2) := by rw [e, one_div_one_div]
  exact ⟨e2 ▸ arctan_odvod _, e2, rfl, e⟩

example := naloga2_arctan.1 0 0 ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩ (by simp)

/-- Izrek o odvodu produkta.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga3-izrek
besedilo: »če sta $f$ in $g$ odvedljivi v $x$, je $fg$ odvedljiva v $x$ in $(fg)'(x) = f'(x)g(x) + f(x)g'(x)$.« -/
theorem naloga3_izrek {f g : ℝ → ℝ} {f' g' x : ℝ} (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x) :
    HasDerivAt (fun x => f x * g x) (f' * g x + f x * g') x := hf.mul hg

example := naloga3_izrek (Real.hasDerivAt_exp 0) (Real.hasDerivAt_sin 0)

/-- Preoblikovanje kvocienta produkta.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga3-dokaz
besedilo: »Dokaz: $\frac{f(x+h)g(x+h) - f(x)g(x)}{h} = f(x + h)\frac{g(x + h) - g(x)}{h} + g(x)\frac{f(x + h) - f(x)}{h}$ (prišteli in odšteli smo $f(x + h)g(x)$).« -/
theorem naloga3_dokaz (f g : ℝ → ℝ) (x h : ℝ) : (f (x + h) * g (x + h) - f x * g x) / h =
    f (x + h) * ((g (x + h) - g x) / h) + g x * ((f (x + h) - f x) / h) := dokaz_produkta f g x h

/-- Limita v dokazu pravila za produkt.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga3-limita
besedilo: »Ko gre $h \to 0$, gresta kvocienta proti $g'(x)$ in $f'(x)$. Za $f(x + h) \to f(x)$ potrebujemo zveznost $f$ v $x$, ki sledi iz odvedljivosti. Limita je $f(x)g'(x) + g(x)f'(x)$.« -/
theorem naloga3_limita {f g : ℝ → ℝ} {f' g' x : ℝ} (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x) :
    ContinuousAt f x ∧ Tendsto (fun h => f (x + h)) (𝓝[≠] 0) (𝓝 (f x)) ∧
    Tendsto (fun h => (g (x + h) - g x) / h) (𝓝[≠] 0) (𝓝 g') ∧ Tendsto (fun h => (f (x + h) - f x) / h) (𝓝[≠] 0) (𝓝 f') ∧
    Tendsto (fun h => (f (x + h) * g (x + h) - f x * g x) / h) (𝓝[≠] 0) (𝓝 (f x * g' + g x * f')) := by
  rw [mul_comm (g x)]; exact dokaz_produkta_limita hf hg

example := naloga3_limita (Real.hasDerivAt_exp 0) (Real.hasDerivAt_sin 0)

/-- Odvod x|x| v 0 je 0.
pomozno -/
theorem xabs : Tendsto (fun h : ℝ => |h|) (𝓝[≠] 0) (𝓝 0) ∧ HasDerivAt (fun x : ℝ => x * |x|) 0 0 := by
  have a : Tendsto (fun h : ℝ => |h|) (𝓝[≠] 0) (𝓝 0) := by
    have := (continuous_abs : Continuous fun x : ℝ => |x|).tendsto 0
    simpa using this.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))
  refine ⟨a, (definicija _ _ _).2 (a.congr' ?_)⟩
  filter_upwards [self_mem_nhdsWithin] with h hh
  have hh : h ≠ 0 := hh
  simp [hh]

/-- |x| v 0 ni odvedljiva; kvocient za p je h|h|/h = |h| → 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga3-x-abs
besedilo: »ker $|x|$ v $0$ ni odvedljiva. Uporabimo definicijo: $\frac{p(h) - p(0)}{h} = \frac{h|h|}{h} = |h| \to 0$.« -/
theorem naloga3_xabs : ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 ∧
    (∀ h : ℝ, h ≠ 0 → kv (fun x => x * |x|) 0 h = h * |h| / h ∧ h * |h| / h = |h|) ∧
    Tendsto (fun h : ℝ => |h|) (𝓝[≠] 0) (𝓝 0) :=
  ⟨not_differentiableAt_abs_zero, fun h hh => ⟨by simp [kv], mul_div_cancel_left₀ _ hh⟩, xabs.1⟩

example := naloga3_xabs.2.1 1 one_ne_zero

/-- p(x) = x|x| je v 0 odvedljiva in p'(0) = 0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga3-odgovor
besedilo: »$p$ je odvedljiva v $0$ in $p'(0) = 0$« -/
theorem naloga3_odgovor : HasDerivAt (fun x : ℝ => x * |x|) 0 0 := xabs.2

/-! ## Drugače -/

/-- Naklona sekant parabole skozi (3, 9).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#slika-sekante
besedilo: »Skozi $T$ in točko $(4, 16)$ potegni sekanto; njen naklon je $\frac{16 - 9}{1} = 7$. Nato izberi točko bližje, $(3{,}5;\ 12{,}25)$: naklon sekante je $\frac{12{,}25 - 9}{0{,}5} = 6{,}5$« -/
theorem slika_sekante : ((3 : ℝ) ^ 2 = 9 ∧ (4 : ℝ) ^ 2 = 16 ∧ (3.5 : ℝ) ^ 2 = 12.25) ∧ ((16 : ℝ) - 9) / 1 = 7 ∧
    ((12.25 : ℝ) - 9) / 0.5 = 6.5 := by norm_num

/-- −dc/dt = k c₀ e^(−kt) = k c(t).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#kinetika
besedilo: »Pri reakciji prvega reda je $c(t) = c_0 e^{-kt}$. Hitrost porabe reaktanta je $-\frac{dc}{dt} = k c_0 e^{-kt} = k\, c(t)$; to je diferencialni zakon hitrosti« -/
theorem kinetika (c₀ k t : ℝ) : HasDerivAt (fun t => c₀ * Real.exp (-k * t)) (-(k * c₀ * Real.exp (-k * t))) t ∧
    k * c₀ * Real.exp (-k * t) = k * (c₀ * Real.exp (-k * t)) := ⟨razpad c₀ k t, by ring⟩

/-- μ = X'/X = r za X = X₀e^(rt).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#bioprocesi
besedilo: »Pri $X(t) = X_0 e^{rt}$ je $\mu = r$ konstantna« -/
theorem bioprocesi {X₀ : ℝ} (h : X₀ ≠ 0) (r t : ℝ) :
    1 / (X₀ * Real.exp (r * t)) * deriv (fun t => X₀ * Real.exp (r * t)) t = r := by
  have k : HasDerivAt (fun t => X₀ * Real.exp (r * t)) (X₀ * (Real.exp (r * t) * r)) t := by
    convert (((hasDerivAt_id' t).const_mul r).exp).const_mul X₀ using 1
    simp
  rw [k.deriv]
  have := Real.exp_ne_zero (r * t)
  field_simp

example := bioprocesi (X₀ := 1) one_ne_zero 1 1

/-- Hitrost in pospešek harmonskega nihanja.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#nihanje
besedilo: »$x(t) = A\sin(\omega t)$, po verižnem pravilu hitrost $v = A\omega\cos(\omega t)$ in pospešek $a = -A\omega^2\sin(\omega t) = -\omega^2 x$« -/
theorem nihanje (A w t : ℝ) : HasDerivAt (fun t => A * Real.sin (w * t)) (A * w * Real.cos (w * t)) t ∧
    HasDerivAt (fun t => A * w * Real.cos (w * t)) (-(A * w ^ 2 * Real.sin (w * t))) t ∧
    -(A * w ^ 2 * Real.sin (w * t)) = -(w ^ 2) * (A * Real.sin (w * t)) := by
  refine ⟨?_, ?_, by ring⟩
  · convert (verizno_sin w t).const_mul A using 1; ring
  · convert (((hasDerivAt_id' t).const_mul w).cos).const_mul (A * w) using 1
    simp; ring

/-- V' = 4πr²; 4π·4·0,02 ≈ 1,0.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#merska-napaka
besedilo: »Prostornina $V = \frac{4}{3}\pi r^3$ ima odvod $4\pi r^2$, zato je $\Delta V \approx 4\pi r^2 \Delta r = 4\pi \cdot 4 \cdot 0{,}02\,\mathrm{cm^3} \approx 1{,}0\,\mathrm{cm^3}$« -/
theorem merska_napaka : (∀ r : ℝ, HasDerivAt (fun r => 4 / 3 * Real.pi * r ^ 3) (4 * Real.pi * r ^ 2) r) ∧
    4 * Real.pi * 2 ^ 2 * 0.02 = 4 * Real.pi * 4 * 0.02 ∧ |4 * Real.pi * 4 * 0.02 - 1.0| < 0.05 := by
  refine ⟨fun r => ?_, by ring, ?_⟩
  · convert (hasDerivAt_pow 3 r).const_mul (4 / 3 * Real.pi) using 1; norm_num; ring
  · rw [abs_lt]; constructor <;> linarith [Real.pi_gt_d2, Real.pi_lt_d2]

/-- Kvocient pri h = 0,1.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-h01
besedilo: »$h = 0{,}1$: $\frac{3{,}1^2 - 9}{0{,}1} = \frac{9{,}61 - 9}{0{,}1} = 6{,}1$.« -/
theorem koraki_h01 : ((3.1 : ℝ) ^ 2 - 9) / 0.1 = (9.61 - 9) / 0.1 ∧ ((9.61 : ℝ) - 9) / 0.1 = 6.1 := by norm_num

/-- Kvocient pri h = 0,01.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-h001
besedilo: »$h = 0{,}01$: $\frac{3{,}01^2 - 9}{0{,}01} = \frac{9{,}0601 - 9}{0{,}01} = 6{,}01$.« -/
theorem koraki_h001 : ((3.01 : ℝ) ^ 2 - 9) / 0.01 = (9.0601 - 9) / 0.01 ∧ ((9.0601 : ℝ) - 9) / 0.01 = 6.01 := by
  norm_num

/-- Kvocient pri h = 0,001.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-h0001
besedilo: »$h = 0{,}001$: $\frac{3{,}001^2 - 9}{0{,}001} = \frac{9{,}006001 - 9}{0{,}001} = 6{,}001$.« -/
theorem koraki_h0001 : ((3.001 : ℝ) ^ 2 - 9) / 0.001 = (9.006001 - 9) / 0.001 ∧
    ((9.006001 : ℝ) - 9) / 0.001 = 6.001 := by norm_num

/-- Kvocient je 6 + h in gre proti 6.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-vzorec
besedilo: »**Vzorec.** Kvocient je $6 + h$. Splošno: $\frac{(3 + h)^2 - 9}{h} = \frac{6h + h^2}{h} = 6 + h \to 6$.« -/
theorem koraki_vzorec : (∀ h : ℝ, h ≠ 0 → ((3 + h) ^ 2 - 9) / h = (6 * h + h ^ 2) / h ∧
    (6 * h + h ^ 2) / h = 6 + h) ∧ Tendsto (fun h : ℝ => 6 + h) (𝓝[≠] 0) (𝓝 6) := by
  refine ⟨fun h hh => ⟨by ring, by field_simp⟩, ?_⟩
  have : ContinuousAt (fun h : ℝ => 6 + h) 0 := by fun_prop
  simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))

example := koraki_vzorec.1 1 one_ne_zero

/-- (x²)' = 2x, f'(3) = 6.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-pravilo
besedilo: »**S pravilom:** $f'(x) = 2x$, $f'(3) = 6$.« -/
theorem koraki_pravilo : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x) ∧ HasDerivAt (fun x : ℝ => x ^ 2) 6 3 := by
  have h : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := fun x => by simpa using hasDerivAt_pow 2 x
  refine ⟨h, ?_⟩
  convert h 3 using 1; norm_num

/-- Meji za √2.
pomozno -/
theorem s2 : 1.4142 < √(2 : ℝ) ∧ √(2 : ℝ) < 1.4143 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Notranja funkcija u = 1 + x².
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-notranja
besedilo: »Notranja funkcija $u = 1 + x^2$, $u' = 2x$; pri $x = 1$ je $u = 2$, $u' = 2$.« -/
theorem koraki_notranja : (∀ x : ℝ, HasDerivAt (fun x : ℝ => 1 + x ^ 2) (2 * x) x) ∧ (1 : ℝ) + 1 ^ 2 = 2 ∧
    (2 : ℝ) * 1 = 2 := ⟨fun x => (koraki_pravilo.1 x).const_add 1, by norm_num, by norm_num⟩

/-- (√u)' = 1/(2√u), pri u = 2 je ≈ 0,354.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-zunanja
besedilo: »Zunanja $\sqrt{u}$ ima odvod $\frac{1}{2\sqrt{u}}$; pri $u = 2$ je to $\frac{1}{2\sqrt{2}} \approx 0{,}354$.« -/
theorem koraki_zunanja : (∀ u : ℝ, 0 < u → HasDerivAt (fun u => √u) (1 / (2 * √u)) u) ∧
    |1 / (2 * √2) - 0.354| < 0.0005 := by
  refine ⟨tabela_koren.1, ?_⟩
  obtain ⟨h1, h2⟩ := s2
  have a : 0.3535 < 1 / (2 * √2) := by rw [lt_div_iff₀ (by positivity)]; linarith
  have b : 1 / (2 * √2) < 0.3536 := by rw [div_lt_iff₀ (by positivity)]; linarith
  rw [abs_lt]; constructor <;> linarith

example := koraki_zunanja.1 1 one_pos

/-- h'(1) = 1/√2 ≈ 0,707.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#koraki-produkt
besedilo: »Produkt: $h'(1) = \frac{1}{2\sqrt{2}} \cdot 2 = \frac{1}{\sqrt{2}} \approx 0{,}707$.« -/
theorem koraki_produkt : HasDerivAt (fun x : ℝ => √(1 + x ^ 2)) (1 / (2 * √2) * 2) 1 ∧ 1 / (2 * √2) * 2 = 1 / √2 ∧
    |1 / √2 - 0.707| < 0.0005 := by
  obtain ⟨h1, h2⟩ := s2
  have p : 0 < √(2 : ℝ) := by positivity
  have e : 1 / (2 * √2) * 2 = 1 / √2 := by field_simp
  refine ⟨?_, e, ?_⟩
  · convert (koraki_notranja.1 1).sqrt (by norm_num) using 1
    rw [koraki_notranja.2.1]; ring
  · have a : 0.70703 < 1 / √2 := by rw [lt_div_iff₀ p]; linarith
    have b : 1 / √2 < 0.7072 := by rw [div_lt_iff₀ p]; linarith
    rw [abs_lt]; constructor <;> linarith

/-- Odvedljivost ⇔ f(x₀ + h) = f(x₀) + Ah + o(h).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#diferenciabilnost
besedilo: »$f$ je odvedljiva v $x_0$, če obstaja število $A$, da je $f(x_0 + h) = f(x_0) + Ah + o(h)$, kjer $\frac{o(h)}{h} \to 0$« -/
theorem diferenciabilnost (f : ℝ → ℝ) (x₀ : ℝ) : DifferentiableAt ℝ f x₀ ↔ ∃ (A : ℝ) (o : ℝ → ℝ),
    (∀ h, f (x₀ + h) = f x₀ + A * h + o h) ∧ Tendsto (fun h => o h / h) (𝓝[≠] 0) (𝓝 0) := by
  constructor
  · intro h
    refine ⟨deriv f x₀, fun t => f (x₀ + t) - (f x₀ + deriv f x₀ * t), fun t => by ring, linearni h.hasDerivAt⟩
  · rintro ⟨A, o, h1, h2⟩
    have : HasDerivAt f A x₀ := by
      rw [definicija]
      have k := h2.const_add A
      rw [add_zero] at k
      refine k.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with t ht
      have ht : t ≠ 0 := ht
      rw [h1]; field_simp; ring
    exact this.differentiableAt

/-! ## Preveri se -/

/-- ((x³ + 2)⁴)' = 12x²(x³ + 2)³.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#kviz-verizno
besedilo: »$4(x^3 + 2)^3 \cdot 3x^2 = 12x^2(x^3 + 2)^3$. Prvi odgovor pozabi na odvod notranje funkcije.« -/
theorem kviz_verizno (x : ℝ) : HasDerivAt (fun x : ℝ => (x ^ 3 + 2) ^ 4) (4 * (x ^ 3 + 2) ^ 3 * (3 * x ^ 2)) x ∧
    4 * (x ^ 3 + 2) ^ 3 * (3 * x ^ 2) = 12 * x ^ 2 * (x ^ 3 + 2) ^ 3 := by
  refine ⟨?_, by ring⟩
  convert ((hasDerivAt_pow 3 x).add_const 2).pow 4 using 1

/-- (e²ˣ)' = 2e²ˣ, v 0 je 2.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#kviz-naklon
besedilo: »$f'(x) = 2e^{2x}$, zato je $f'(0) = 2 \cdot 1 = 2$.« -/
theorem kviz_naklon : (∀ x, HasDerivAt (fun x => Real.exp (2 * x)) (2 * Real.exp (2 * x)) x) ∧
    HasDerivAt (fun x => Real.exp (2 * x)) (2 * 1) 0 ∧ (2 : ℝ) * 1 = 2 := by
  have h : ∀ x, HasDerivAt (fun x => Real.exp (2 * x)) (2 * Real.exp (2 * x)) x := fun x => by
    convert ((hasDerivAt_id' x).const_mul 2).exp using 1
    simp [mul_comm]
  exact ⟨h, by simpa using h 0, by norm_num⟩

/-- |x| v 0 nima odvoda (limiti −1 in 1); x² in sin x sta odvedljivi povsod.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#kviz-abs
besedilo: »Pri $|x|$ sta leva in desna limita diferenčnega kvocienta $-1$ in $1$, zato odvod v $0$ ne obstaja. Drugi dve funkciji sta odvedljivi povsod.« -/
theorem kviz_abs : Tendsto (kv (fun x => |x|) 0) (𝓝[<] 0) (𝓝 (-1)) ∧ Tendsto (kv (fun x => |x|) 0) (𝓝[>] 0) (𝓝 1) ∧
    ¬ DifferentiableAt ℝ (fun x : ℝ => |x|) 0 ∧ Differentiable ℝ (fun x : ℝ => x ^ 2) ∧ Differentiable ℝ Real.sin :=
  ⟨abs_nic.1, abs_nic.2.1, abs_nic.2.2, by fun_prop, Real.differentiable_sin⟩

/-- (ln(x² + 1))' = 2x/(x² + 1), v 1 je 1.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#kviz-ln
besedilo: »$f'(x) = \frac{2x}{x^2 + 1}$, zato je $f'(1) = \frac{2}{2} = 1$« -/
theorem kviz_ln : (∀ x : ℝ, HasDerivAt (fun x => Real.log (x ^ 2 + 1)) (2 * x / (x ^ 2 + 1)) x) ∧
    (2 : ℝ) * 1 / (1 ^ 2 + 1) = 2 / 2 ∧ (2 : ℝ) / 2 = 1 := by
  refine ⟨fun x => ?_, by norm_num, by norm_num⟩
  exact ((koraki_pravilo.1 x).add_const 1).log (by positivity)

/-! ## Dopolnitve -/

/-- Realni kubični koren (definiran tudi za x < 0). -/
noncomputable def kub (x : ℝ) : ℝ := if 0 ≤ x then x ^ ((1 : ℝ) / 3) else -(-x) ^ ((1 : ℝ) / 3)

/-- kub je inverz funkcije x³.
pomozno -/
theorem kub_iff (x y : ℝ) : kub x = y ↔ y ^ 3 = x := by
  have p : ∀ z : ℝ, 0 ≤ z → (z ^ ((1 : ℝ) / 3)) ^ 3 = z := fun z hz => by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hz]; norm_num
  have k : kub x ^ 3 = x := by
    unfold kub
    split_ifs with h
    · exact p x h
    · rw [Odd.neg_pow (by decide), p _ (by linarith), neg_neg]
  exact ⟨fun h => h ▸ k, fun h => (Odd.strictMono_pow (R := ℝ) (n := 3) (by decide)).injective (k.trans h.symm)⟩

/-- Zveznost kub v 0, preoblikovan kvocient in njegova limita ∞.
pomozno -/
theorem kub_nic : ContinuousAt kub 0 ∧ kub 0 = 0 ∧ (∀ h : ℝ, h ≠ 0 → kub h / h = 1 / kub (h ^ 2)) ∧
    Tendsto (fun h => kub h / h) (𝓝[≠] 0) atTop := by
  have k : ∀ x, kub x ^ 3 = x := fun x => (kub_iff x _).1 rfl
  have z : kub 0 = 0 := (kub_iff 0 0).2 (by norm_num)
  have n : ∀ h : ℝ, h ≠ 0 → kub h ≠ 0 := fun h hh e => hh (by rw [← k h, e]; norm_num)
  have s : ∀ h, kub (h ^ 2) = kub h ^ 2 := fun h => (kub_iff _ _).2 (by rw [← pow_mul, mul_comm, pow_mul, k])
  have c : ContinuousAt kub 0 := by
    rw [Metric.continuousAt_iff]
    intro ε hε
    refine ⟨ε ^ 3, by positivity, fun x hx => ?_⟩
    rw [Real.dist_eq, sub_zero] at hx
    rw [Real.dist_eq, z, sub_zero]
    refine lt_of_pow_lt_pow_left₀ 3 hε.le ?_
    rwa [← abs_pow, k]
  have q : ∀ h : ℝ, h ≠ 0 → kub h / h = 1 / kub (h ^ 2) := fun h hh => by
    have := n h hh
    rw [s]
    nth_rewrite 2 [← k h]
    field_simp
  refine ⟨c, z, q, ?_⟩
  have t : Tendsto (fun h => kub h ^ 2) (𝓝[≠] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (c.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))).pow 2
      rwa [z, zero_pow two_ne_zero] at this
    · filter_upwards [self_mem_nhdsWithin] with h hh
      have := n h hh
      exact (by positivity : 0 < kub h ^ 2)
  refine (tendsto_inv_nhdsGT_zero.comp t).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with h hh
  rw [q h hh, s, one_div]; rfl

/-- Kvocient ∛h/h = 1/∛(h²) gre proti ∞, ko gre h → 0 (∛x je edini realni y z y³ = x).
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga2-koren
besedilo: »Odločimo z definicijo: $\frac{g(h) - g(0)}{h} = \frac{\sqrt[3]{h}}{h} = \frac{1}{\sqrt[3]{h^2}} \to \infty$, ko gre $h \to 0$.« -/
theorem naloga2_koren : (∀ x y : ℝ, kub x = y ↔ y ^ 3 = x) ∧
    (∀ h : ℝ, h ≠ 0 → (kub h - kub 0) / h = kub h / h ∧ kub h / h = 1 / kub (h ^ 2)) ∧
    Tendsto (fun h => (kub h - kub 0) / h) (𝓝[≠] 0) atTop :=
  ⟨kub_iff, fun h hh => ⟨by rw [kub_nic.2.1, sub_zero], kub_nic.2.2.1 h hh⟩, by
    simpa only [kub_nic.2.1, sub_zero] using kub_nic.2.2.2⟩

example := naloga2_koren.2.1 1 one_ne_zero

/-- (arctan x)' = 1/(1 + x²); ∛x je v 0 zvezna, a ni odvedljiva: diferenčni kvocient nima končne limite.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#naloga2-odgovor
besedilo: »$(\arctan x)' = \frac{1}{1 + x^2}$; $\sqrt[3]{x}$ v $0$ ni odvedljiva, ker limita diferenčnega kvocienta ni končna« -/
theorem naloga2_odgovor : (∀ x, HasDerivAt Real.arctan (1 / (1 + x ^ 2)) x) ∧ ¬ DifferentiableAt ℝ kub 0 ∧
    (¬ ∃ d, Tendsto (fun h => (kub h - kub 0) / h) (𝓝[≠] 0) (𝓝 d)) ∧ ContinuousAt kub 0 := by
  have n : ¬ ∃ d, Tendsto (fun h => (kub h - kub 0) / h) (𝓝[≠] 0) (𝓝 d) := fun ⟨d, hd⟩ =>
    not_tendsto_nhds_of_tendsto_atTop naloga2_koren.2.2 d hd
  refine ⟨arctan_odvod, fun h => n ⟨deriv kub 0, ?_⟩, n, kub_nic.1⟩
  simpa using (definicija _ _ _).1 h.hasDerivAt

/-- Funkcija x² sin(1/x) z vrednostjo 0 v 0. -/
noncomputable def xsin (x : ℝ) : ℝ := if x = 0 then 0 else x ^ 2 * Real.sin (1 / x)

/-- x² sin(1/x) (z 0 v 0) je odvedljiva povsod, odvod 2x sin(1/x) − cos(1/x) pa v 0 nima limite in zato ni zvezen.
trditev: UNI-ULFKKT-MAT/odvod-funkcije#nezvezen-odvod
besedilo: »Funkcija $f(x) = x^2\sin\frac{1}{x}$ za $x \neq 0$ in $f(0) = 0$ je odvedljiva povsod: v $0$ je $\left|\frac{f(h)}{h}\right| = \left|h\sin\frac{1}{h}\right| \le |h| \to 0$, torej $f'(0) = 0$. Za $x \neq 0$ pa je $f'(x) = 2x\sin\frac{1}{x} - \cos\frac{1}{x}$, ki za $x \to 0$ nima limite. Odvedljiva funkcija ima torej lahko nezvezen odvod.« -/
theorem nezvezen_odvod : Differentiable ℝ xsin ∧
    (∀ h : ℝ, h ≠ 0 → |xsin h / h| = |h * Real.sin (1 / h)| ∧ |h * Real.sin (1 / h)| ≤ |h|) ∧
    Tendsto (fun h : ℝ => |h|) (𝓝[≠] 0) (𝓝 0) ∧ HasDerivAt xsin 0 0 ∧
    (∀ x : ℝ, x ≠ 0 → HasDerivAt xsin (2 * x * Real.sin (1 / x) - Real.cos (1 / x)) x) ∧
    (¬ ∃ L, Tendsto (fun x : ℝ => 2 * x * Real.sin (1 / x) - Real.cos (1 / x)) (𝓝[≠] 0) (𝓝 L)) ∧
    ¬ Continuous (deriv xsin) := by
  have a : ∀ h : ℝ, h ≠ 0 → |xsin h / h| = |h * Real.sin (1 / h)| ∧ |h * Real.sin (1 / h)| ≤ |h| := fun h hh => by
    constructor
    · rw [xsin, ite_eq_right hh]; congr 1; field_simp
    · rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)
  have d0 : HasDerivAt xsin 0 0 := by
    rw [definicija]
    refine squeeze_zero_norm' ?_ xabs.1
    filter_upwards [self_mem_nhdsWithin] with h hh
    have := a h hh
    rw [Real.norm_eq_abs, zero_add, show xsin 0 = 0 from ite_eq_left rfl, sub_zero, this.1]
    exact this.2
  have d : ∀ x : ℝ, x ≠ 0 → HasDerivAt xsin (2 * x * Real.sin (1 / x) - Real.cos (1 / x)) x := fun x hx => by
    have h := (hasDerivAt_pow 2 x).fun_mul (tabela_koren.2 x hx).sin
    refine (h.congr_deriv ?_).congr_of_eventuallyEq ?_
    · push_cast; field_simp; ring
    · filter_upwards [isOpen_ne.mem_nhds hx] with y hy using ite_eq_right hy
  have p := Real.pi_pos
  have t (c : ℝ) (hc : 0 < c) : Tendsto (fun n : ℕ => 1 / (c + n * (2 * Real.pi))) atTop (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, Eventually.of_forall fun n => (by positivity : (0 : ℝ) < _).ne'⟩
    simp only [one_div]
    exact (tendsto_atTop_add_const_left _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity))).inv_tendsto_atTop
  have nl : ¬ ∃ L, Tendsto (fun x : ℝ => 2 * x * Real.sin (1 / x) - Real.cos (1 / x)) (𝓝[≠] 0) (𝓝 L) := fun ⟨L, hL⟩ => by
    have h1 := tendsto_nhds_unique (hL.comp (t Real.pi p)) (tendsto_const_nhds (x := (1 : ℝ)) |>.congr fun n => by
      simp only [Function.comp, one_div_one_div, Real.sin_add_nat_mul_two_pi, Real.cos_add_nat_mul_two_pi, Real.sin_pi,
        Real.cos_pi]; norm_num)
    have h2 := tendsto_nhds_unique (hL.comp (t (2 * Real.pi) (by positivity)))
      (tendsto_const_nhds (x := (-1 : ℝ)) |>.congr fun n => by
        simp only [Function.comp, one_div_one_div, Real.sin_add_nat_mul_two_pi, Real.cos_add_nat_mul_two_pi, Real.sin_two_pi,
          Real.cos_two_pi]; norm_num)
    linarith
  refine ⟨fun x => ?_, a, xabs.1, d0, d, nl, fun hc => nl ⟨deriv xsin 0, ?_⟩⟩
  · rcases eq_or_ne x 0 with rfl | hx
    · exact d0.differentiableAt
    · exact (d x hx).differentiableAt
  · refine ((hc.tendsto 0).mono_left nhdsWithin_le_nhds).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with x hx using (d x hx).deriv

example := nezvezen_odvod.2.1 1 one_ne_zero
example := nezvezen_odvod.2.2.2.2.1 1 one_ne_zero


end Evklid.Lekcije.UNI_ULFKKT_MAT.OdvodFunkcije
