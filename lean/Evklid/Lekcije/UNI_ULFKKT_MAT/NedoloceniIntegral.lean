/-
vir: content/lessons/UNI-ULFKKT-MAT/nedoloceni-integral.md
sha256: 84ba1f44ff0a739a2310a8e9b54cacd35547b3dfe7e8e0f38be65a16c53e4c6e
Model: `Prim I f F`: F je primitivna funkcija f na I, tj. za vsak x ∈ I ima F v x odvod f x glede na I (v krajiščih, ki
pripadajo I, enostransko). `NI I f F` je zapis ∫ f dx = F + C na I: G je primitivna funkcija f natanko tedaj, ko je
G = F + C na I za neki C ∈ ℝ (nedoločeni integral je množica vseh primitivnih funkcij). Interval je `Set.OrdConnected`
(poljuben interval, tudi zaprt ali neomejen). Zapis z diferenciali (dt = g'(x) dx) je dokazan kot pravilo za odvod
sestavljene funkcije oziroma kot enakost integrandov in enakost integralov. Enote so izpuščene.
Ni v Leanu: splošni izrek o razcepu na parcialne ulomke (obstoj in enoličnost; v Mathlib ni v tej obliki) in trditev, da ima
vsaka racionalna funkcija elementarno primitivno funkcijo; Liouvillov izrek (neelementarnost ∫ e^(−x²) dx, ∫ sin x/x dx,
∫ dx/ln x); rešitev logistične enačbe (dokazan je razcep integranda); nasveti za izbiro metode in faktorja u; zgodbe iz stroke (laboratorij, regresija), risba.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.NedoloceniIntegral

open Set Real

/-- F je primitivna funkcija funkcije f na I. -/
def Prim (I : Set ℝ) (f F : ℝ → ℝ) : Prop := ∀ x ∈ I, HasDerivWithinAt F (f x) I x

/-- ∫ f dx = F + C na I: primitivne funkcije f so natanko funkcije F + C. -/
def NI (I : Set ℝ) (f F : ℝ → ℝ) : Prop := ∀ G : ℝ → ℝ, Prim I f G ↔ ∃ C : ℝ, ∀ x ∈ I, G x = F x + C

/-- Lagrangeov izrek na podintervalu.
pomozno -/
theorem lagrange {I : Set ℝ} (hI : I.OrdConnected) {h H : ℝ → ℝ} (hH : Prim I h H) {a b : ℝ} (ha : a ∈ I) (hb : b ∈ I)
    (hab : a < b) : ∃ ξ ∈ Ioo a b, H b - H a = h ξ * (b - a) := by
  have hs : Icc a b ⊆ I := hI.out ha hb
  obtain ⟨ξ, hξ, he⟩ := exists_hasDerivAt_eq_slope H h hab
    (fun x hx => ((hH x (hs hx)).mono hs).continuousWithinAt)
    (fun x hx => (hH x (hs (Ioo_subset_Icc_self hx))).hasDerivAt
      (Filter.mem_of_superset (Icc_mem_nhds hx.1 hx.2) hs))
  refine ⟨ξ, hξ, ?_⟩
  rw [he, div_mul_cancel₀]
  linarith

/-- Funkcija z odvodom 0 na intervalu je konstantna.
pomozno -/
theorem konst {I : Set ℝ} (hI : I.OrdConnected) {H : ℝ → ℝ} (hH : Prim I (fun _ => 0) H) {a b : ℝ} (ha : a ∈ I)
    (hb : b ∈ I) : H a = H b := by
  rcases lt_trichotomy a b with h | h | h
  · obtain ⟨ξ, -, he⟩ := lagrange hI hH ha hb h
    linarith
  · rw [h]
  · obtain ⟨ξ, -, he⟩ := lagrange hI hH hb ha h
    linarith

/-- Iz ene primitivne funkcije dobimo vse.
pomozno -/
theorem ni {I : Set ℝ} (hI : I.OrdConnected) {f F : ℝ → ℝ} (hF : Prim I f F) : NI I f F := by
  intro G
  constructor
  · intro hG
    rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact ⟨0, by simp⟩
    · refine ⟨G a - F a, fun x hx => ?_⟩
      have h := konst hI (H := fun x => G x - F x)
        (fun y hy => ((hG y hy).fun_sub (hF y hy)).congr_deriv (sub_self _)) ha hx
      linarith
  · rintro ⟨C, hC⟩ x hx
    exact ((hF x hx).add_const C).congr hC (hC x hx)

/-- pomozno -/
theorem niA {I : Set ℝ} (hI : I.OrdConnected) {f F : ℝ → ℝ} (h : ∀ x ∈ I, HasDerivAt F (f x) x) : NI I f F :=
  ni hI fun x hx => (h x hx).hasDerivWithinAt

/-- pomozno -/
theorem niU {f F : ℝ → ℝ} (h : ∀ x, HasDerivAt F (f x) x) : NI univ f F :=
  niA ordConnected_univ fun x _ => h x

/-- Zvezna funkcija na intervalu ima primitivno funkcijo ∫ₐˣ f.
pomozno -/
theorem prim_integral {I : Set ℝ} (hI : I.OrdConnected) {f : ℝ → ℝ} (hf : ContinuousOn f I) {a : ℝ} (ha : a ∈ I) :
    Prim I f (fun x => ∫ t in a..x, f t) := by
  intro x hx
  have h1 : ∃ c ∈ I, c ≤ x ∧ Ici c ∈ nhdsWithin x I := by
    by_cases h : ∃ c ∈ I, c < x
    · obtain ⟨c, hc, hcx⟩ := h
      exact ⟨c, hc, hcx.le, mem_nhdsWithin_of_mem_nhds (Ici_mem_nhds hcx)⟩
    · push Not at h
      exact ⟨x, hx, le_rfl, Filter.mem_of_superset self_mem_nhdsWithin h⟩
  have h2 : ∃ d ∈ I, x ≤ d ∧ Iic d ∈ nhdsWithin x I := by
    by_cases h : ∃ d ∈ I, x < d
    · obtain ⟨d, hd, hdx⟩ := h
      exact ⟨d, hd, hdx.le, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds hdx)⟩
    · push Not at h
      exact ⟨x, hx, le_rfl, Filter.mem_of_superset self_mem_nhdsWithin h⟩
  obtain ⟨c, hc, hcx, hc'⟩ := h1
  obtain ⟨d, hd, hdx, hd'⟩ := h2
  have hs : Icc c d ⊆ I := hI.out hc hd
  have : Fact (x ∈ Icc c d) := ⟨⟨hcx, hdx⟩⟩
  have hint : IntervalIntegrable f MeasureTheory.volume a x :=
    (hf.mono (hI.uIcc_subset ha hx)).intervalIntegrable
  have hcd := hf.mono hs
  have h := intervalIntegral.integral_hasDerivWithinAt_right (s := Icc c d) (t := Icc c d) hint
    (hcd.stronglyMeasurableAtFilter_nhdsWithin measurableSet_Icc x) (hcd x ⟨hcx, hdx⟩)
  exact h.mono_of_mem_nhdsWithin (Filter.inter_mem hc' hd')

/-! ## Razlaga -/

/-- Razlaga 1: definicija in primeri: x³, x³ + 5, x³ − π so primitivne funkcije 3x².
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primitivna-funkcija
besedilo: »**1. Primitivna funkcija.** Funkcija $F$ je **primitivna funkcija** funkcije $f$ na intervalu $I$, če je $F'(x) = f(x)$ za vse $x \in I$. Primer: $F(x) = x^3$ je primitivna funkcija $f(x) = 3x^2$. Tudi $x^3 + 5$ in $x^3 - \pi$ sta, ker se konstanta pri odvajanju izgubi.« -/
theorem primitivna_funkcija (I : Set ℝ) (f F : ℝ → ℝ) :
    (Prim I f F ↔ ∀ x ∈ I, HasDerivWithinAt F (f x) I x) ∧
      Prim I (fun x => 3 * x ^ 2) (fun x => x ^ 3) ∧ Prim I (fun x => 3 * x ^ 2) (fun x => x ^ 3 + 5) ∧
      Prim I (fun x => 3 * x ^ 2) (fun x => x ^ 3 - π) := by
  have h : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3) (3 * x ^ 2) x := fun x => by simpa using hasDerivAt_pow 3 x
  exact ⟨Iff.rfl, fun x _ => (h x).hasDerivWithinAt, fun x _ => ((h x).add_const 5).hasDerivWithinAt,
    fun x _ => ((h x).sub_const π).hasDerivWithinAt⟩

example := (primitivna_funkcija univ cos sin).1.mp (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) 0 (mem_univ 0)

/-- Izrek o razliki primitivnih funkcij na intervalu.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#izrek-konstanta
besedilo: »**Izrek.** Naj bosta $F$ in $G$ primitivni funkciji iste funkcije $f$ na **intervalu** $I$. Potem obstaja konstanta $C$, da je $G(x) = F(x) + C$ za vse $x \in I$.« -/
theorem izrek_konstanta {I : Set ℝ} (hI : I.OrdConnected) {f F G : ℝ → ℝ} (hF : Prim I f F) (hG : Prim I f G) :
    ∃ C : ℝ, ∀ x ∈ I, G x = F x + C := (ni hI hF G).mp hG

example := izrek_konstanta (I := univ) (f := cos) (F := sin) (G := fun x => sin x + 2) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (fun x _ => ((hasDerivAt_sin x).add_const 2).hasDerivWithinAt)

/-- Dokaz: H = G − F ima odvod 0, po Lagrangeu je H(x₂) − H(x₁) = H'(ξ)(x₂ − x₁) = 0, H je konstantna.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#dokaz-konstanta
besedilo: »*Dokaz.* Za $H = G - F$ je $H' = f - f = 0$ na $I$. Za poljubna $x_1 < x_2$ iz $I$ po Lagrangeovem izreku obstaja $\xi \in (x_1, x_2)$ s $H(x_2) - H(x_1) = H'(\xi)(x_2 - x_1) = 0$, torej je $H$ konstantna. $\square$« -/
theorem dokaz_konstanta {I : Set ℝ} (hI : I.OrdConnected) {f F G : ℝ → ℝ} (hF : Prim I f F) (hG : Prim I f G) :
    Prim I (fun x => f x - f x) (fun x => G x - F x) ∧ (∀ x, f x - f x = 0) ∧
      (∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → ∃ ξ ∈ Ioo x₁ x₂,
        (G x₂ - F x₂) - (G x₁ - F x₁) = (f ξ - f ξ) * (x₂ - x₁) ∧ (f ξ - f ξ) * (x₂ - x₁) = 0) ∧
      ∃ C : ℝ, ∀ x ∈ I, G x - F x = C := by
  have hH : Prim I (fun x => f x - f x) (fun x => G x - F x) := fun y hy => (hG y hy).fun_sub (hF y hy)
  refine ⟨hH, fun x => sub_self _, fun a ha b hb hab => ?_, ?_⟩
  · obtain ⟨ξ, hξ, he⟩ := lagrange hI hH ha hb hab
    exact ⟨ξ, hξ, he, by ring⟩
  · obtain ⟨C, hC⟩ := izrek_konstanta hI hF hG
    exact ⟨C, fun x hx => by rw [hC x hx]; ring⟩

example := dokaz_konstanta (I := univ) (f := cos) (F := sin) (G := fun x => sin x + 2) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (fun x _ => ((hasDerivAt_sin x).add_const 2).hasDerivWithinAt)

/-- Nedoločeni integral: na intervalu so vse primitivne funkcije f natanko F + C, C ∈ ℝ.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#nedoloceni-integral
besedilo: »$$\int f(x)\, dx = F(x) + C, \qquad C \in \mathbb{R}.$$« -/
theorem nedoloceni_integral {I : Set ℝ} (hI : I.OrdConnected) {f F : ℝ → ℝ} (hF : Prim I f F) (G : ℝ → ℝ) :
    Prim I f G ↔ ∃ C : ℝ, ∀ x ∈ I, G x = F x + C := ni hI hF G

example := nedoloceni_integral (I := univ) (f := cos) (F := sin) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (fun x => sin x + 2)

/-- Tabela: ∫ xⁿ dx za realni eksponent n ≠ −1 (x > 0), celi n ≠ −1 (interval brez 0) in naravni n (vsak interval).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#tabela-potenca
besedilo: »| $x^n$, $n \neq -1$ | $\frac{x^{n+1}}{n + 1} + C$ |« -/
theorem tabela_potenca : (∀ n : ℝ, n ≠ -1 → NI (Ioi 0) (fun x => x ^ n) (fun x => x ^ (n + 1) / (n + 1))) ∧
    (∀ n : ℤ, n ≠ -1 → ∀ I : Set ℝ, I.OrdConnected → 0 ∉ I → NI I (fun x => x ^ n) (fun x => x ^ (n + 1) / (n + 1))) ∧
    (∀ (n : ℕ) (I : Set ℝ), I.OrdConnected → NI I (fun x => x ^ n) (fun x => x ^ (n + 1) / (n + 1))) := by
  refine ⟨fun n hn => niA ordConnected_Ioi fun x hx => ?_, fun n hn I hI h0 => niA hI fun x hx => ?_,
    fun n I hI => niA hI fun x _ => ?_⟩
  · have h1 : n + 1 ≠ 0 := fun h => hn (by linarith)
    refine ((Real.hasDerivAt_rpow_const (p := n + 1) (Or.inl (ne_of_gt hx))).div_const (n + 1)).congr_deriv ?_
    rw [add_sub_cancel_right]; field_simp
  · have h1 : (n : ℝ) + 1 ≠ 0 := by
      intro h; exact hn (by have : ((n + 1 : ℤ) : ℝ) = 0 := by push_cast; exact h
                            have := Int.cast_eq_zero.mp this; omega)
    refine ((hasDerivAt_zpow (n + 1) x (Or.inl fun h => h0 (h ▸ hx))).div_const ((n : ℝ) + 1)).congr_deriv ?_
    rw [add_sub_cancel_right]; push_cast; field_simp
  · refine ((hasDerivAt_pow (n + 1) x).div_const ((n : ℝ) + 1)).congr_deriv ?_
    have : (n : ℝ) + 1 ≠ 0 := by positivity
    simp only [Nat.add_sub_cancel]; push_cast; field_simp

example := tabela_potenca.1 2 (by norm_num)
example := tabela_potenca.2.1 (-2) (by norm_num) (Ioi 0) ordConnected_Ioi (by simp)
example := tabela_potenca.2.2 2 univ ordConnected_univ

/-- Tabela: ∫ dx/x = ln|x| + C na vsakem intervalu brez 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#tabela-obratna
besedilo: »| $\frac{1}{x}$ | $\ln|x| + C$ |« -/
theorem tabela_obratna {I : Set ℝ} (hI : I.OrdConnected) (h0 : 0 ∉ I) :
    NI I (fun x => 1 / x) (fun x => log |x|) := by
  simp only [log_abs]
  exact niA hI fun x hx => (hasDerivAt_log fun h => h0 (h ▸ hx)).congr_deriv (one_div x).symm

example := tabela_obratna (I := Iio 0) ordConnected_Iio (by simp)

/-- Tabela: ∫ aˣ dx = aˣ/ln a + C za a > 0, a ≠ 1.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#tabela-eksponentna
besedilo: »| $a^x$, $a > 0$, $a \neq 1$ | $\frac{a^x}{\ln a} + C$ |« -/
theorem tabela_eksponentna {a : ℝ} (ha : 0 < a) (h1 : a ≠ 1) : NI univ (fun x => a ^ x) (fun x => a ^ x / log a) := by
  have hl : log a ≠ 0 := log_ne_zero_of_pos_of_ne_one ha h1
  exact niU fun x => ((hasStrictDerivAt_const_rpow ha x).hasDerivAt.div_const (log a)).congr_deriv (by field_simp)

example := tabela_eksponentna (a := 2) (by norm_num) (by norm_num)

/-- Tabela: ∫ dx/cos² x = tan x + C na intervalu, kjer je cos x ≠ 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#tabela-tangens
besedilo: »| $\frac{1}{\cos^2 x}$ | $\tan x + C$ |« -/
theorem tabela_tangens {I : Set ℝ} (hI : I.OrdConnected) (h0 : ∀ x ∈ I, cos x ≠ 0) :
    NI I (fun x => 1 / cos x ^ 2) tan := niA hI fun x hx => hasDerivAt_tan (h0 x hx)

example := tabela_tangens (I := Ioo (-(π / 2)) (π / 2)) ordConnected_Ioo (fun _ hx => (cos_pos_of_mem_Ioo hx).ne')

/-- Tabela: ∫ dx/(1 + x²) = arctan x + C.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#tabela-arkus-tangens
besedilo: »| $\frac{1}{1 + x^2}$ | $\arctan x + C$ |« -/
theorem tabela_arkus_tangens : NI univ (fun x => 1 / (1 + x ^ 2)) arctan := niU hasDerivAt_arctan

/-- Tabela: ∫ dx/√(1 − x²) = arcsin x + C na (−1, 1).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#tabela-arkus-sinus
besedilo: »| $\frac{1}{\sqrt{1 - x^2}}$ | $\arcsin x + C$ |« -/
theorem tabela_arkus_sinus : NI (Ioo (-1) 1) (fun x => 1 / √(1 - x ^ 2)) arcsin :=
  niA ordConnected_Ioo fun _ hx => hasDerivAt_arcsin (ne_of_gt hx.1) (ne_of_lt hx.2)

/-- Tabela: ∫ eˣ = eˣ + C, ∫ sin x = −cos x + C, ∫ cos x = sin x + C.
pomozno -/
theorem tabela_osnovne : NI univ exp exp ∧ NI univ sin (fun x => -cos x) ∧ NI univ cos sin :=
  ⟨niU Real.hasDerivAt_exp, niU fun x => (hasDerivAt_cos x).neg.congr_deriv (neg_neg _), niU hasDerivAt_sin⟩

/-- Linearnost nedoločenega integrala.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#linearnost
besedilo: »**Linearnost:** $\int (\alpha f + \beta g)\, dx = \alpha \int f\, dx + \beta \int g\, dx$, ker je $(\alpha F + \beta G)' = \alpha f + \beta g$.« -/
theorem linearnost {I : Set ℝ} (hI : I.OrdConnected) {f g F G : ℝ → ℝ} (hF : Prim I f F) (hG : Prim I g G) (α β : ℝ) :
    Prim I (fun x => α * f x + β * g x) (fun x => α * F x + β * G x) ∧
      NI I (fun x => α * f x + β * g x) (fun x => α * F x + β * G x) := by
  have h : Prim I (fun x => α * f x + β * g x) (fun x => α * F x + β * G x) := fun x hx =>
    ((hF x hx).const_mul α).fun_add ((hG x hx).const_mul β)
  exact ⟨h, ni hI h⟩

example := linearnost (I := univ) (f := cos) (g := exp) (F := sin) (G := exp) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) 2 3

/-- Verižno pravilo za primitivne funkcije: (F ∘ g)' = f(g) g'.
pomozno -/
theorem veriga {I J : Set ℝ} {f F g g' : ℝ → ℝ} (hF : Prim J f F) (hg : Prim I g' g) (hgJ : MapsTo g I J) :
    Prim I (fun x => f (g x) * g' x) (fun x => F (g x)) := fun x hx =>
  HasDerivWithinAt.comp x (hF (g x) (hgJ hx)) (hg x hx) hgJ

/-- Linearni argument: ∫ f(ax + b) dx = F(ax + b)/a + C, a ≠ 0, in oba zgleda.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#linearni-argument
besedilo: »**Linearni argument.** Če je $\int f(x)\, dx = F(x) + C$, je $\int f(ax + b)\, dx = \frac{1}{a} F(ax + b) + C$ za $a \neq 0$. Na primer $\int e^{3x}\, dx = \frac{1}{3} e^{3x} + C$ in $\int \cos(2x + 1)\, dx = \frac{1}{2}\sin(2x + 1) + C$.« -/
theorem linearni_argument : (∀ (I J : Set ℝ) (f F : ℝ → ℝ) (a b : ℝ), I.OrdConnected → a ≠ 0 → Prim J f F →
      MapsTo (fun x => a * x + b) I J → NI I (fun x => f (a * x + b)) (fun x => 1 / a * F (a * x + b))) ∧
    NI univ (fun x => exp (3 * x)) (fun x => 1 / 3 * exp (3 * x)) ∧
    NI univ (fun x => cos (2 * x + 1)) (fun x => 1 / 2 * sin (2 * x + 1)) := by
  have key : ∀ (I J : Set ℝ) (f F : ℝ → ℝ) (a b : ℝ), I.OrdConnected → a ≠ 0 → Prim J f F →
      MapsTo (fun x => a * x + b) I J → NI I (fun x => f (a * x + b)) (fun x => 1 / a * F (a * x + b)) := by
    intro I J f F a b hI ha hF hm
    refine ni hI fun x hx => ?_
    have hg : Prim I (fun _ => a) (fun x => a * x + b) := fun y _ =>
      ((((hasDerivAt_id' y).const_mul a).add_const b).congr_deriv (mul_one a)).hasDerivWithinAt
    exact ((veriga hF hg hm x hx).const_mul (1 / a)).congr_deriv (by field_simp)
  refine ⟨key, ?_, ?_⟩
  · simpa using key univ univ exp exp 3 0 ordConnected_univ (by norm_num)
      (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (mapsTo_univ _ _)
  · exact key univ univ cos sin 2 1 ordConnected_univ (by norm_num)
      (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (mapsTo_univ _ _)

example := linearni_argument.1 univ univ cos sin 2 1 ordConnected_univ (by norm_num)
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (mapsTo_univ _ _)

/-- Izrek o substituciji: ∫ f(g(x)) g'(x) dx = F(g(x)) + C, kjer je F katerakoli primitivna funkcija f (na J ⊇ g(I)).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#substitucija
besedilo: »$$\int f(g(x))\, g'(x)\, dx = F(g(x)) + C, \quad \text{kratko} \quad \int f(g(x))\, g'(x)\, dx = \int f(t)\, dt, \qquad t = g(x),\ dt = g'(x)\, dx.$$« -/
theorem substitucija {I J : Set ℝ} (hI : I.OrdConnected) {f F g g' : ℝ → ℝ} (hF : Prim J f F)
    (hg : Prim I g' g) (hgJ : MapsTo g I J) : NI I (fun x => f (g x) * g' x) (fun x => F (g x)) :=
  ni hI (veriga hF hg hgJ)

example := substitucija (I := univ) (J := univ) (f := exp) (F := exp) (g := sin) (g' := cos) ordConnected_univ
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (mapsTo_univ _ _)

/-- Dokaz substitucije: verižno pravilo.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#substitucija-dokaz
besedilo: »*Dokaz:* po verižnem pravilu je $\big(F(g(x))\big)' = F'(g(x))\, g'(x) = f(g(x))\, g'(x)$.« -/
theorem substitucija_dokaz {I J : Set ℝ} {f F F' g g' : ℝ → ℝ} (hF : Prim J F' F) (hf : ∀ t ∈ J, F' t = f t)
    (hg : Prim I g' g) (hgJ : MapsTo g I J) :
    ∀ x ∈ I, HasDerivWithinAt (fun x => F (g x)) (F' (g x) * g' x) I x ∧ F' (g x) * g' x = f (g x) * g' x :=
  fun x hx => ⟨veriga hF hg hgJ x hx, by rw [hf _ (hgJ hx)]⟩

example := substitucija_dokaz (I := univ) (J := univ) (F' := exp) (f := exp) (F := exp) (g := sin) (g' := cos)
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (fun _ _ => rfl)
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (mapsTo_univ _ _)

/-- pomozno -/
theorem log_int {I : Set ℝ} (hI : I.OrdConnected) {g g' : ℝ → ℝ} (hg : Prim I g' g) (h0 : ∀ x ∈ I, g x ≠ 0) :
    NI I (fun x => g' x / g x) (fun x => log |g x|) := by
  simp only [log_abs]
  exact ni hI fun x hx => (hg x hx).log (h0 x hx)

/-- Logaritemski integral na intervalu, kjer je g ≠ 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#logaritemski-integral
besedilo: »$$\int \frac{g'(x)}{g(x)}\, dx = \ln|g(x)| + C,$$« -/
theorem logaritemski_integral {I : Set ℝ} (hI : I.OrdConnected) {g g' : ℝ → ℝ} (hg : Prim I g' g)
    (h0 : ∀ x ∈ I, g x ≠ 0) : NI I (fun x => g' x / g x) (fun x => log |g x|) := log_int hI hg h0

example := logaritemski_integral (I := univ) (g := exp) (g' := exp) ordConnected_univ
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (fun x _ => Real.exp_ne_zero x)

/-- Pogoj g ≠ 0 in integral ∫ dt/t = ln|t| + C po t = g(x).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#logaritemski-pogoj
besedilo: »ki velja na intervalu, kjer je $g(x) \neq 0$: s $t = g(x)$ dobimo $\int \frac{dt}{t} = \ln|t| + C$.« -/
theorem logaritemski_pogoj {J : Set ℝ} (hJ : J.OrdConnected) (h0 : 0 ∉ J) :
    NI J (fun t => 1 / t) (fun t => log |t|) ∧
      ∀ (I : Set ℝ) (g g' : ℝ → ℝ), I.OrdConnected → Prim I g' g → MapsTo g I J →
        NI I (fun x => 1 / g x * g' x) (fun x => log |g x|) := by
  refine ⟨tabela_obratna hJ h0, fun I g g' hI hg hm => ?_⟩
  exact substitucija hI (f := fun t => 1 / t) (F := fun t => log |t|)
    (((tabela_obratna hJ h0) _).mpr ⟨0, by simp⟩) hg hm

example := logaritemski_pogoj (J := Ioi 0) ordConnected_Ioi (by simp)
example := (logaritemski_pogoj (J := Ioi 0) ordConnected_Ioi (by simp)).2 univ exp exp ordConnected_univ
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (fun x _ => Real.exp_pos x)

/-- ∫ tan x dx = −ln|cos x| + C na intervalu, kjer je cos x ≠ 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#integral-tangensa
besedilo: »Na primer $\int \tan x\, dx = \int \frac{\sin x}{\cos x}\, dx = -\ln|\cos x| + C$, ker je števec $\sin x = -(\cos x)'$.« -/
theorem integral_tangensa {I : Set ℝ} (hI : I.OrdConnected) (h0 : ∀ x ∈ I, cos x ≠ 0) :
    (∀ x : ℝ, tan x = sin x / cos x) ∧ NI I tan (fun x => -log |cos x|) ∧ ∀ x : ℝ, sin x = -deriv cos x := by
  refine ⟨tan_eq_sin_div_cos, ?_, fun x => by simp⟩
  simp only [log_abs]
  exact niA hI fun x hx => ((hasDerivAt_cos x).log (h0 x hx)).neg.congr_deriv (by rw [tan_eq_sin_div_cos]; ring)

example := integral_tangensa (I := Ioo (-(π / 2)) (π / 2)) ordConnected_Ioo (fun _ hx => (cos_pos_of_mem_Ioo hx).ne')

/-- ∫ x e^(x²) dx = e^(x²)/2 + C (t = x², (x²)' = 2x, x = (x²)'/2).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#x-e-na-x-kvadrat
besedilo: »Pri drugem je $x\, dx = \frac12\, dt$, zato $\int x\, e^{x^2}\, dx = \frac12 e^{x^2} + C$.« -/
theorem x_e_na_x_kvadrat : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x ∧ x = 1 / 2 * (2 * x)) ∧
    NI univ (fun x => x * exp (x ^ 2)) (fun x => 1 / 2 * exp (x ^ 2)) := by
  have h : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := fun x => by simpa using hasDerivAt_pow 2 x
  exact ⟨fun x => ⟨h x, by ring⟩, niU fun x => ((h x).exp.const_mul (1 / 2)).congr_deriv (by ring)⟩

/-- Integracija po delih.
pomozno -/
theorem po_delih {I : Set ℝ} (hI : I.OrdConnected) {u v u' v' V : ℝ → ℝ} (hu : Prim I u' u) (hv : Prim I v' v)
    (hV : Prim I (fun x => u' x * v x) V) : NI I (fun x => u x * v' x) (fun x => u x * v x - V x) :=
  ni hI fun x hx => (((hu x hx).fun_mul (hv x hx)).fun_sub (hV x hx)).congr_deriv (by ring)

/-- Izrek o integraciji po delih: u, v zvezno odvedljivi na intervalu; ∫ u'v dx obstaja in ∫ uv' dx = uv − ∫ u'v dx.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#integracija-po-delih
besedilo: »$$\int u\, v'\, dx = uv - \int u'\, v\, dx, \qquad \text{kratko} \qquad \int u\, dv = uv - \int v\, du.$$« -/
theorem integracija_po_delih {I : Set ℝ} (hI : I.OrdConnected) {u v u' v' : ℝ → ℝ} (hu : Prim I u' u)
    (hv : Prim I v' v) (hu' : ContinuousOn u' I) (hv' : ContinuousOn v' I) :
    (∃ V, Prim I (fun x => u' x * v x) V) ∧ (∃ U, Prim I (fun x => u x * v' x) U) ∧
      ∀ V, Prim I (fun x => u' x * v x) V → NI I (fun x => u x * v' x) (fun x => u x * v x - V x) := by
  have cu : ContinuousOn u I := fun x hx => (hu x hx).continuousWithinAt
  have cv : ContinuousOn v I := fun x hx => (hv x hx).continuousWithinAt
  refine ⟨?_, ?_, fun V hV => po_delih hI hu hv hV⟩
  · rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact ⟨0, fun x hx => hx.elim⟩
    · exact ⟨_, prim_integral hI (hu'.mul cv) ha⟩
  · rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact ⟨0, fun x hx => hx.elim⟩
    · exact ⟨_, prim_integral hI (cu.mul hv') ha⟩

example := integracija_po_delih (I := univ) (u := sin) (u' := cos) (v := exp) (v' := exp) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
  continuous_cos.continuousOn Real.continuous_exp.continuousOn
example := (integracija_po_delih (I := univ) (u := fun x => x) (u' := fun _ => 1) (v := exp) (v' := exp) ordConnected_univ
  (fun x _ => (hasDerivAt_id' x).hasDerivWithinAt) (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
  continuous_const.continuousOn Real.continuous_exp.continuousOn).2.2 exp
  (fun x _ => ((Real.hasDerivAt_exp x).congr_deriv (by simp)).hasDerivWithinAt)

/-- Izpeljava: (uv)' = u'v + uv', zato ∫(u'v + uv') = uv + C in ∫uv' = uv − ∫u'v.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#po-delih-izpeljava
besedilo: »*Izpeljava:* $(uv)' = u'v + uv'$, torej je $uv$ primitivna funkcija $u'v + uv'$, $\int (u'v + uv')\, dx = uv + C$. Zaradi linearnosti je $\int uv'\, dx = uv - \int u'v\, dx$.« -/
theorem po_delih_izpeljava {I : Set ℝ} (hI : I.OrdConnected) {u v u' v' V : ℝ → ℝ} (hu : Prim I u' u)
    (hv : Prim I v' v) (hV : Prim I (fun x => u' x * v x) V) :
    Prim I (fun x => u' x * v x + u x * v' x) (fun x => u x * v x) ∧
      NI I (fun x => u' x * v x + u x * v' x) (fun x => u x * v x) ∧
      NI I (fun x => u x * v' x) (fun x => u x * v x - V x) := by
  have h : Prim I (fun x => u' x * v x + u x * v' x) (fun x => u x * v x) := fun x hx => (hu x hx).fun_mul (hv x hx)
  exact ⟨h, ni hI h, po_delih hI hu hv hV⟩

example := po_delih_izpeljava (I := univ) (u := fun x => x) (u' := fun _ => 1) (v := exp) (v' := exp) (V := exp)
  ordConnected_univ (fun x _ => (hasDerivAt_id' x).hasDerivWithinAt) (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
  (fun x _ => ((Real.hasDerivAt_exp x).congr_deriv (by simp)).hasDerivWithinAt)

/-- Krožni primer: za vsako primitivno funkcijo J od eˣ cos x je eˣ sin x − J primitivna funkcija eˣ sin x; za vsako I od eˣ sin x je eˣ cos x + I primitivna funkcija eˣ cos x; rezultat eˣ(sin x − cos x)/2 + C.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#krozni-primer
besedilo: »Prvič vzamemo $u = \sin x$, $dv = e^x\, dx$ in dobimo $I = e^x \sin x - \int e^x \cos x\, dx$. Drugič vzamemo $u = \cos x$, $dv = e^x\, dx$: $\int e^x \cos x\, dx = e^x \cos x + \int e^x \sin x\, dx = e^x\cos x + I$. Skupaj je $I = e^x \sin x - e^x \cos x - I$, od koder $I = \frac{e^x}{2}(\sin x - \cos x) + C$.« -/
theorem krozni_primer :
    (∀ J, Prim univ (fun x => exp x * cos x) J → NI univ (fun x => exp x * sin x) (fun x => exp x * sin x - J x)) ∧
    (∀ I, Prim univ (fun x => exp x * sin x) I → NI univ (fun x => exp x * cos x) (fun x => exp x * cos x + I x)) ∧
    (∀ I s c e : ℝ, I = e * s - e * c - I ↔ I = e / 2 * (s - c)) ∧
    NI univ (fun x => exp x * sin x) (fun x => exp x / 2 * (sin x - cos x)) := by
  refine ⟨fun J hJ => ni ordConnected_univ fun x hx => ?_, fun I hI => ni ordConnected_univ fun x hx => ?_,
    fun I s c e => ⟨fun h => by linarith, fun h => by linarith⟩, niU fun x => ?_⟩
  · exact ((((Real.hasDerivAt_exp x).fun_mul (hasDerivAt_sin x)).hasDerivWithinAt).fun_sub (hJ x hx)).congr_deriv
      (by ring)
  · exact ((((Real.hasDerivAt_exp x).fun_mul (hasDerivAt_cos x)).hasDerivWithinAt).fun_add (hI x hx)).congr_deriv
      (by ring)
  · exact (((Real.hasDerivAt_exp x).div_const 2).fun_mul ((hasDerivAt_sin x).fun_sub (hasDerivAt_cos x))).congr_deriv
      (by ring)

example := krozni_primer.1 _ (fun x _ => (((((Real.hasDerivAt_exp x).fun_mul ((hasDerivAt_sin x).fun_add
  (hasDerivAt_cos x))).div_const 2).congr_deriv (by ring)).hasDerivWithinAt : HasDerivWithinAt
    (fun x => exp x * (sin x + cos x) / 2) (exp x * cos x) univ x))
example := krozni_primer.2.1 (fun x => exp x / 2 * (sin x - cos x))
  ((krozni_primer.2.2.2 _).mpr ⟨0, by simp⟩)

/-- pomozno -/
theorem xlogx (x : ℝ) (hx : 0 < x) : HasDerivAt (fun x => x * log x - x) (log x) x :=
  (((hasDerivAt_id' x).fun_mul (hasDerivAt_log hx.ne')).fun_sub (hasDerivAt_id' x)).congr_deriv
    (by field_simp; ring)

/-- ∫ ln x dx = x ln x − ∫ x·(1/x) dx = x ln x − x + C (x > 0).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#integral-logaritma
besedilo: »Pri $\int \ln x\, dx$ je drugi faktor skrit: pišemo $\ln x \cdot 1$, vzamemo $u = \ln x$, $dv = dx$ in dobimo $x\ln x - \int x \cdot \frac{1}{x}\, dx = x\ln x - x + C$.« -/
theorem integral_logaritma : (∀ x : ℝ, log x = log x * 1) ∧
    (∀ V, Prim (Ioi 0) (fun x => x * (1 / x)) V → NI (Ioi 0) log (fun x => x * log x - V x)) ∧
    NI (Ioi 0) (fun x => x * (1 / x)) (fun x => x) ∧ NI (Ioi 0) log (fun x => x * log x - x) := by
  refine ⟨fun x => (mul_one _).symm, fun V hV => ni ordConnected_Ioi fun x hx => ?_,
    niA ordConnected_Ioi fun x hx => ?_, niA ordConnected_Ioi fun x hx => xlogx x hx⟩
  · have hx' : x ≠ 0 := ne_of_gt hx
    exact ((((hasDerivAt_id' x).fun_mul (hasDerivAt_log hx')).hasDerivWithinAt).fun_sub (hV x hx)).congr_deriv
      (by field_simp; ring)
  · have hx' : x ≠ 0 := ne_of_gt hx
    exact (hasDerivAt_id' x).congr_deriv (by field_simp)

example := integral_logaritma.2.1 (fun x => x) ((integral_logaritma.2.2.1 _).mpr ⟨0, by simp⟩)

open Polynomial in
/-- Deljenje: p/q = s + r/q, stopnja r < stopnja q (velja za vsak q ≠ 0).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#deljenje-polinomov
besedilo: »Če je stopnja $p$ večja ali enaka stopnji $q$, polinoma delimo: $\frac{p}{q} = s(x) + \frac{r(x)}{q(x)}$, kjer ima ostanek $r$ nižjo stopnjo od $q$.« -/
theorem deljenje_polinomov (p q : ℝ[X]) (hq : q ≠ 0) :
    ∃ s r : ℝ[X], r.degree < q.degree ∧ ∀ x : ℝ, q.eval x ≠ 0 → p.eval x / q.eval x = s.eval x + r.eval x / q.eval x := by
  refine ⟨p / q, p % q, EuclideanDomain.mod_lt p hq, fun x hx => ?_⟩
  have h := congrArg (Polynomial.eval x) (EuclideanDomain.div_add_mod p q)
  rw [eval_add, eval_mul] at h
  rw [← h]; field_simp

example := deljenje_polinomov (Polynomial.X ^ 2) Polynomial.X Polynomial.X_ne_zero
example := (deljenje_polinomov (Polynomial.X ^ 2) Polynomial.X Polynomial.X_ne_zero).choose_spec.choose_spec.2 1 (by simp)

/-- ∫ dx/(x − a) = ln|x − a| + C in ∫ dx/(x − a)ᵏ = −1/((k − 1)(x − a)ᵏ⁻¹) + C za k ≥ 2, na intervalu brez a.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#cleni-parcialnih
besedilo: »$$\int \frac{dx}{x - a} = \ln|x - a| + C, \qquad \int \frac{dx}{(x - a)^k} = \frac{-1}{(k - 1)(x - a)^{k-1}} + C \ (k \ge 2),$$« -/
theorem cleni_parcialnih {I : Set ℝ} (hI : I.OrdConnected) (a : ℝ) (h0 : a ∉ I) :
    NI I (fun x => 1 / (x - a)) (fun x => log |x - a|) ∧
      ∀ k : ℕ, 2 ≤ k → NI I (fun x => 1 / (x - a) ^ k) (fun x => -1 / ((k - 1) * (x - a) ^ (k - 1))) := by
  have hne : ∀ x ∈ I, x - a ≠ 0 := fun x hx h => h0 (by rw [← sub_eq_zero.mp h]; exact hx)
  have hd : ∀ x : ℝ, HasDerivAt (fun x => x - a) 1 x := fun x => (hasDerivAt_id' x).sub_const a
  refine ⟨log_int hI (fun x _ => (hd x).hasDerivWithinAt) hne, fun k hk => niA hI fun x hx => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 2 := ⟨k - 2, by omega⟩
  have hx' := hne x hx
  have hm : ((m + 2 : ℕ) : ℝ) - 1 ≠ 0 := by push_cast; have : (0 : ℝ) ≤ m := m.cast_nonneg; linarith
  have h := ((((hd x).fun_pow (m + 1)).const_mul (((m + 2 : ℕ) : ℝ) - 1)).fun_inv
    (mul_ne_zero hm (pow_ne_zero _ hx'))).const_mul (-1)
  refine (h.congr_deriv ?_)
  simp only [Nat.add_sub_cancel]
  have hm' : (m : ℝ) + 1 ≠ 0 := by positivity
  push_cast
  rw [show (m : ℝ) + 2 - 1 = m + 1 by ring]
  field_simp
  ring

example := cleni_parcialnih (I := Ioi 1) ordConnected_Ioi 1 (by simp)
example := (cleni_parcialnih (I := Ioi 1) ordConnected_Ioi 1 (by simp)).2 2 le_rfl

/-- pomozno -/
theorem arct {a : ℝ} (ha : a ≠ 0) (b x : ℝ) :
    HasDerivAt (fun x => 1 / a * arctan ((x + b) / a)) (1 / ((x + b) ^ 2 + a ^ 2)) x := by
  have h := ((((hasDerivAt_id' x).add_const b).div_const a).arctan).const_mul (1 / a)
  refine h.congr_deriv ?_
  have h1 : (x + b) ^ 2 + a ^ 2 ≠ 0 := by positivity
  have h2 : 1 + ((x + b) / a) ^ 2 ≠ 0 := by positivity
  field_simp
  ring

/-- ∫ dx/(x² + a²) = (1/a) arctan(x/a) + C za a > 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#integral-arctan-a
besedilo: »$$\int \frac{dx}{x^2 + a^2} = \frac{1}{a} \arctan\frac{x}{a} + C \quad (a > 0).$$« -/
theorem integral_arctan_a {a : ℝ} (ha : 0 < a) : NI univ (fun x => 1 / (x ^ 2 + a ^ 2)) (fun x => 1 / a * arctan (x / a)) :=
  niU fun x => by simpa using arct ha.ne' 0 x

example := integral_arctan_a (a := 2) (by norm_num)

/-- Izpeljava: s t = x/a je a/(a²(t² + 1)) integrand z integralom (1/a) arctan t + C.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#integral-arctan-a-izpeljava
besedilo: »*Izpeljava zadnjega:* z $x = at$, $dx = a\, dt$ je $\int \frac{a\, dt}{a^2(t^2 + 1)} = \frac1a \arctan t + C$.« -/
theorem integral_arctan_a_izpeljava {a : ℝ} (ha : 0 < a) :
    (∀ t : ℝ, HasDerivAt (fun t => a * t) a t ∧ 1 / ((a * t) ^ 2 + a ^ 2) * a = a / (a ^ 2 * (t ^ 2 + 1))) ∧
      NI univ (fun t => a / (a ^ 2 * (t ^ 2 + 1))) (fun t => 1 / a * arctan t) := by
  refine ⟨fun t => ⟨by simpa using (hasDerivAt_id' t).const_mul a, ?_⟩, niU fun t => ?_⟩
  · rw [show (a * t) ^ 2 + a ^ 2 = a ^ 2 * (t ^ 2 + 1) by ring]; ring
  · refine ((hasDerivAt_arctan t).const_mul (1 / a)).congr_deriv ?_
    have : 1 + t ^ 2 ≠ 0 := by positivity
    field_simp; ring

example := integral_arctan_a_izpeljava (a := 2) (by norm_num)

/-- Nastavek za (x + 5)/((x − 1)²(x² + 4)) ima štiri koeficiente; določeni so enolično (in obstajajo).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#nastavek-stirje
besedilo: »$\frac{A}{x - 1} + \frac{B}{(x - 1)^2} + \frac{Cx + D}{x^2 + 4}$, torej štiri, kolikor je stopnja imenovalca.« -/
theorem nastavek_stirje : ∃! k : Fin 4 → ℝ, ∀ x : ℝ, x ≠ 1 →
    (x + 5) / ((x - 1) ^ 2 * (x ^ 2 + 4)) = k 0 / (x - 1) + k 1 / (x - 1) ^ 2 + (k 2 * x + k 3) / (x ^ 2 + 4) := by
  have key : ∀ (k : Fin 4 → ℝ) (x : ℝ), x ≠ 1 →
      ((x + 5) / ((x - 1) ^ 2 * (x ^ 2 + 4)) = k 0 / (x - 1) + k 1 / (x - 1) ^ 2 + (k 2 * x + k 3) / (x ^ 2 + 4) ↔
        x + 5 = k 0 * (x - 1) * (x ^ 2 + 4) + k 1 * (x ^ 2 + 4) + (k 2 * x + k 3) * (x - 1) ^ 2) := by
    intro k x hx
    have h1 : x - 1 ≠ 0 := sub_ne_zero.mpr hx
    have h2 : x ^ 2 + 4 ≠ 0 := by positivity
    rw [div_add_div _ _ h1 (pow_ne_zero 2 h1), div_add_div _ _ (mul_ne_zero h1 (pow_ne_zero 2 h1)) h2,
      div_eq_div_iff (mul_ne_zero (pow_ne_zero 2 h1) h2) (mul_ne_zero (mul_ne_zero h1 (pow_ne_zero 2 h1)) h2)]
    constructor
    · intro h
      apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 3 h1) h2)
      linear_combination h
    · intro h
      linear_combination ((x - 1) ^ 3 * (x ^ 2 + 4)) * h
  refine ⟨![-7 / 25, 6 / 5, 7 / 25, -23 / 25], fun x hx => (key _ x hx).mpr ?_, fun k hk => ?_⟩
  · simp; ring
  · have e0 := (key k 0 (by norm_num)).mp (hk 0 (by norm_num))
    have e1 := (key k 2 (by norm_num)).mp (hk 2 (by norm_num))
    have e2 := (key k (-1) (by norm_num)).mp (hk (-1) (by norm_num))
    have e3 := (key k 3 (by norm_num)).mp (hk 3 (by norm_num))
    ext i
    fin_cases i <;> simp <;> linarith

/-- ∫ dx/(x² + 2x + 5): diskriminanta 4 − 20 < 0, dopolnitev do kvadrata, ½ arctan((x + 1)/2) + C.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kvadratni-imenovalec
besedilo: »Primer s kvadratnim imenovalcem: $\int \frac{dx}{x^2 + 2x + 5}$. Diskriminanta je $4 - 20 < 0$, zato imenovalca ne razstavimo. Dopolnimo do kvadrata: $x^2 + 2x + 5 = (x + 1)^2 + 4$. S substitucijo $t = x + 1$ dobimo $\int \frac{dt}{t^2 + 2^2} = \frac{1}{2}\arctan\frac{x + 1}{2} + C$.« -/
theorem kvadratni_imenovalec : (2 : ℝ) ^ 2 - 4 * 1 * 5 = 4 - 20 ∧ (4 : ℝ) - 20 < 0 ∧
    (¬ ∃ r s : ℝ, ∀ x : ℝ, x ^ 2 + 2 * x + 5 = (x - r) * (x - s)) ∧
    (∀ x : ℝ, x ^ 2 + 2 * x + 5 = (x + 1) ^ 2 + 4) ∧
    NI univ (fun t => 1 / (t ^ 2 + 2 ^ 2)) (fun t => 1 / 2 * arctan (t / 2)) ∧
    NI univ (fun x => 1 / (x ^ 2 + 2 * x + 5)) (fun x => 1 / 2 * arctan ((x + 1) / 2)) := by
  refine ⟨by norm_num, by norm_num, ?_, fun x => by ring, integral_arctan_a (by norm_num), niU fun x => ?_⟩
  · rintro ⟨r, s, h⟩
    have := h r
    nlinarith [sq_nonneg (r + 1)]
  · exact (arct (two_ne_zero) 1 x).congr_deriv (by congr 1; ring)

/-- ∫ sin² x dx = x/2 − sin 2x/4 + C (polovični kot); sin³ x = (1 − cos² x) sin x, s t = cos x dobimo cos³x/3 − cos x + C.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#potence-sinusa
besedilo: »**Krožne funkcije s potencami.** Pri $\int \sin^2 x\, dx$ uporabimo formulo za polovični kot $\sin^2 x = \frac{1 - \cos 2x}{2}$ in dobimo $\frac{x}{2} - \frac{\sin 2x}{4} + C$. Pri $\int \sin^3 x\, dx$ pa en faktor $\sin x$ prihranimo za diferencial: $\sin^3 x = (1 - \cos^2 x)\sin x$ in vpeljemo $t = \cos x$.« -/
theorem potence_sinusa : (∀ x : ℝ, sin x ^ 2 = (1 - cos (2 * x)) / 2) ∧
    NI univ (fun x => sin x ^ 2) (fun x => x / 2 - sin (2 * x) / 4) ∧
    (∀ x : ℝ, sin x ^ 3 = (1 - cos x ^ 2) * sin x) ∧
    NI univ (fun x => sin x ^ 3) (fun x => cos x ^ 3 / 3 - cos x) := by
  have h2 : ∀ x : ℝ, sin x ^ 2 = (1 - cos (2 * x)) / 2 := fun x => by rw [cos_two_mul, sin_sq]; ring
  have h3 : ∀ x : ℝ, sin x ^ 3 = (1 - cos x ^ 2) * sin x := fun x => by rw [← sin_sq]; ring
  refine ⟨h2, niU fun x => ?_, h3, niU fun x => ?_⟩
  · have h := ((hasDerivAt_id' x).div_const 2).fun_sub ((((hasDerivAt_id' x).const_mul 2).sin).div_const 4)
    exact h.congr_deriv (by rw [h2]; ring)
  · have h := (((hasDerivAt_cos x).fun_pow 3).div_const 3).fun_sub (hasDerivAt_cos x)
    exact h.congr_deriv (by rw [h3]; simp; ring)

/-! ## Rešeni primeri -/

/-- Substitucija in potenca (n ∈ ℕ).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#formula-substitucija
besedilo: »Substitucija: $t = g(x)$, $dt = g'(x)\, dx$, $\int f(g(x))\, g'(x)\, dx = \int f(t)\, dt$. Potenca: $\int t^n\, dt = \frac{t^{n+1}}{n+1} + C$.« -/
theorem formula_substitucija {I J : Set ℝ} (hI : I.OrdConnected) {f F g g' : ℝ → ℝ} (hF : Prim J f F)
    (hg : Prim I g' g) (hgJ : MapsTo g I J) : NI I (fun x => f (g x) * g' x) (fun x => F (g x)) ∧
      ∀ n : ℕ, NI univ (fun t => t ^ n) (fun t => t ^ (n + 1) / (n + 1)) :=
  ⟨substitucija hI hF hg hgJ, fun n => tabela_potenca.2.2 n univ ordConnected_univ⟩

example := formula_substitucija (I := univ) (J := univ) (f := exp) (F := exp) (g := sin) (g' := cos) ordConnected_univ
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (mapsTo_univ _ _)

/-- Primer 1, korak 1: odvod t = x² + 1 je 2x, integrand vsebuje x = 2x/2.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-1-notranja
besedilo: »Notranja funkcija je $t = x^2 + 1$; njen odvod $2x$ je do faktorja $2$ v integrandu.« -/
theorem primer1_notranja (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 2 + 1) (2 * x) x ∧
    x * (x ^ 2 + 1) ^ 5 = (x ^ 2 + 1) ^ 5 * (1 / 2 * (2 * x)) :=
  ⟨by simpa using (hasDerivAt_pow 2 x).add_const 1, by ring⟩

/-- Primer 1, korak 2: dt = 2x dx, zato x dx = ½ dt (faktor odvoda).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-1-diferencial
besedilo: »$dt = 2x\, dx$, zato je $x\, dx = \frac{1}{2}\, dt$.« -/
theorem primer1_diferencial (x : ℝ) : deriv (fun x : ℝ => x ^ 2 + 1) x = 2 * x ∧
    x = 1 / 2 * deriv (fun x : ℝ => x ^ 2 + 1) x := by
  rw [(primer1_notranja x).1.deriv]; exact ⟨rfl, by ring⟩

/-- pomozno -/
theorem p1 (x : ℝ) : HasDerivAt (fun x : ℝ => (x ^ 2 + 1) ^ 6 / 12) (6 * (x ^ 2 + 1) ^ 5 * (2 * x) / 12) x :=
  (((primer1_notranja x).1.fun_pow 6).div_const 12).congr_deriv (by norm_num)

/-- Primer 1, korak 3: ∫ t⁵·½ dt = ½·t⁶/6 + C = t⁶/12 + C, s t = x² + 1 je to integral x(x² + 1)⁵.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-1-integral
besedilo: »$\int x(x^2 + 1)^5\, dx = \int t^5 \cdot \frac{1}{2}\, dt = \frac{1}{2} \cdot \frac{t^6}{6} + C = \frac{t^6}{12} + C$.« -/
theorem primer1_integral : NI univ (fun t => t ^ 5 * (1 / 2)) (fun t => 1 / 2 * (t ^ 6 / 6)) ∧
    (∀ t : ℝ, 1 / 2 * (t ^ 6 / 6) = t ^ 6 / 12) ∧
    ∀ T, Prim univ (fun t => t ^ 5 * (1 / 2)) T → NI univ (fun x => x * (x ^ 2 + 1) ^ 5) (fun x => T (x ^ 2 + 1)) := by
  refine ⟨niU fun t => (((hasDerivAt_pow 6 t).div_const 6).const_mul (1 / 2)).congr_deriv (by norm_num; ring),
    fun t => by ring, fun T hT => ni ordConnected_univ fun x hx => ?_⟩
  exact (veriga hT (g' := fun x => 2 * x) (fun y _ => (primer1_notranja y).1.hasDerivWithinAt)
    (mapsTo_univ _ _) x hx).congr_deriv (by ring)

example := primer1_integral.2.2 _ ((primer1_integral.1 _).mpr ⟨0, fun _ _ => rfl⟩)

/-- Primer 1, preizkus z odvodom.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-1-preizkus
besedilo: »Preizkus: $\left(\frac{(x^2 + 1)^6}{12}\right)' = \frac{6(x^2 + 1)^5 \cdot 2x}{12} = x(x^2 + 1)^5$.« -/
theorem primer1_preizkus (x : ℝ) : deriv (fun x : ℝ => (x ^ 2 + 1) ^ 6 / 12) x = 6 * (x ^ 2 + 1) ^ 5 * (2 * x) / 12 ∧
    6 * (x ^ 2 + 1) ^ 5 * (2 * x) / 12 = x * (x ^ 2 + 1) ^ 5 := ⟨(p1 x).deriv, by ring⟩

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-1
besedilo: »Odgovor: $\int x(x^2 + 1)^5\, dx = \frac{(x^2 + 1)^6}{12} + C$.« -/
theorem primer1 : NI univ (fun x => x * (x ^ 2 + 1) ^ 5) (fun x => (x ^ 2 + 1) ^ 6 / 12) :=
  niU fun x => (p1 x).congr_deriv (by ring)

/-- Primer 2, korak 2: u' = 1/x (x > 0) in v = x²/2 ima odvod x.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-2-u-dv
besedilo: »Tedaj $du = \frac{1}{x}\, dx$ in $v = \frac{x^2}{2}$.« -/
theorem primer2_u_dv : (∀ x : ℝ, 0 < x → HasDerivAt log (1 / x) x) ∧ ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 / 2) x x :=
  ⟨fun x hx => (hasDerivAt_log hx.ne').congr_deriv (one_div x).symm,
    fun x => ((hasDerivAt_pow 2 x).div_const 2).congr_deriv (by norm_num)⟩

example := primer2_u_dv.1 1 one_pos

/-- Primer 2, korak 3: ∫ x ln x = x²/2·ln x − ∫ x²/2·1/x = x²/2·ln x − ½∫ x.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-2-po-delih
besedilo: »$\int x \ln x\, dx = \frac{x^2}{2}\ln x - \int \frac{x^2}{2} \cdot \frac{1}{x}\, dx = \frac{x^2}{2}\ln x - \frac{1}{2}\int x\, dx$.« -/
theorem primer2_po_delih : (∀ V, Prim (Ioi 0) (fun x => x ^ 2 / 2 * (1 / x)) V →
      NI (Ioi 0) (fun x => x * log x) (fun x => x ^ 2 / 2 * log x - V x)) ∧
    (∀ x : ℝ, 0 < x → x ^ 2 / 2 * (1 / x) = 1 / 2 * x) ∧
    ∀ W, Prim (Ioi 0) (fun x => x) W → NI (Ioi 0) (fun x => x * log x) (fun x => x ^ 2 / 2 * log x - 1 / 2 * W x) := by
  have e : ∀ x : ℝ, 0 < x → x ^ 2 / 2 * (1 / x) = 1 / 2 * x := fun x hx => by field_simp
  have key : ∀ V, Prim (Ioi 0) (fun x => x ^ 2 / 2 * (1 / x)) V →
      NI (Ioi 0) (fun x => x * log x) (fun x => x ^ 2 / 2 * log x - V x) := fun V hV =>
    ni ordConnected_Ioi fun x hx => ((((primer2_u_dv.2 x).fun_mul (primer2_u_dv.1 x hx)).hasDerivWithinAt).fun_sub
      (hV x hx)).congr_deriv (by ring)
  exact ⟨key, e, fun W hW => key _ fun x hx => ((hW x hx).const_mul (1 / 2)).congr_deriv (e x hx).symm⟩

example := primer2_po_delih.1 (fun x => x ^ 2 / 4) (fun x hx => (((hasDerivAt_pow 2 x).div_const 4).congr_deriv
  (by have : x ≠ 0 := ne_of_gt hx
      norm_num; field_simp; ring)).hasDerivWithinAt)
example := primer2_po_delih.2.1 1 one_pos
example := primer2_po_delih.2.2 (fun x => x ^ 2 / 2) (fun x _ => (primer2_u_dv.2 x).hasDerivWithinAt)

/-- pomozno -/
theorem p2 (x : ℝ) (hx : 0 < x) : HasDerivAt (fun x => x ^ 2 / 2 * log x - x ^ 2 / 4)
    (x * log x + x ^ 2 / 2 * (1 / x) - x / 2) x :=
  (((primer2_u_dv.2 x).fun_mul (primer2_u_dv.1 x hx)).fun_sub ((hasDerivAt_pow 2 x).div_const 4)).congr_deriv
    (by norm_num; ring)

/-- pomozno -/
theorem p2' (x : ℝ) (hx : 0 < x) : x * log x + x ^ 2 / 2 * (1 / x) - x / 2 = x * log x := by field_simp; ring

/-- Primer 2, korak 4: ½∫ x dx = x²/4 (+ C) in rezultat.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-2-rezultat
besedilo: »$\frac{1}{2}\int x\, dx = \frac{x^2}{4}$, torej je rezultat $\frac{x^2}{2}\ln x - \frac{x^2}{4} + C$.« -/
theorem primer2_rezultat : NI univ (fun x => 1 / 2 * x) (fun x => x ^ 2 / 4) ∧
    NI (Ioi 0) (fun x => x * log x) (fun x => x ^ 2 / 2 * log x - x ^ 2 / 4) :=
  ⟨niU fun x => ((hasDerivAt_pow 2 x).div_const 4).congr_deriv (by norm_num; ring),
    niA ordConnected_Ioi fun x hx => (p2 x hx).congr_deriv (p2' x hx)⟩

/-- Primer 2, preizkus (x > 0).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-2-preizkus
besedilo: »Preizkus: $\left(\frac{x^2}{2}\ln x - \frac{x^2}{4}\right)' = x \ln x + \frac{x^2}{2} \cdot \frac{1}{x} - \frac{x}{2} = x \ln x$.« -/
theorem primer2_preizkus (x : ℝ) (hx : 0 < x) : deriv (fun x => x ^ 2 / 2 * log x - x ^ 2 / 4) x =
    x * log x + x ^ 2 / 2 * (1 / x) - x / 2 ∧ x * log x + x ^ 2 / 2 * (1 / x) - x / 2 = x * log x :=
  ⟨(p2 x hx).deriv, p2' x hx⟩

example := primer2_preizkus 1 one_pos

/-- Primer 2, odgovor (x > 0).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-2
besedilo: »Odgovor: $\int x \ln x\, dx = \frac{x^2}{2}\ln x - \frac{x^2}{4} + C = \frac{x^2}{4}(2\ln x - 1) + C$.« -/
theorem primer2 : NI (Ioi 0) (fun x => x * log x) (fun x => x ^ 2 / 2 * log x - x ^ 2 / 4) ∧
    (∀ x : ℝ, x ^ 2 / 2 * log x - x ^ 2 / 4 = x ^ 2 / 4 * (2 * log x - 1)) ∧
    NI (Ioi 0) (fun x => x * log x) (fun x => x ^ 2 / 4 * (2 * log x - 1)) := by
  have e : ∀ x : ℝ, x ^ 2 / 2 * log x - x ^ 2 / 4 = x ^ 2 / 4 * (2 * log x - 1) := fun x => by ring
  exact ⟨primer2_rezultat.2, e, by simpa only [e] using primer2_rezultat.2⟩

/-- Primer 3, korak 1: stopnji 2 < 3, diskriminanta 4 − 20 = −16 < 0, faktor nima realne ničle.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3-nerazcepen
besedilo: »Stopnja števca ($2$) je manjša od stopnje imenovalca ($3$), deljenje ni potrebno. Faktor $x^2 + 2x + 5$ ima diskriminanto $4 - 20 = -16 < 0$, je nerazcepen.« -/
theorem primer3_nerazcepen : (2 * .X ^ 2 + 4 * .X + 2 : Polynomial ℝ).natDegree = 2 ∧
    ((.X - 1) * (.X ^ 2 + 2 * .X + 5) : Polynomial ℝ).natDegree = 3 ∧ 2 < 3 ∧
    (2 : ℝ) ^ 2 - 4 * 1 * 5 = 4 - 20 ∧ (4 : ℝ) - 20 = -16 ∧ (-16 : ℝ) < 0 ∧
    ∀ x : ℝ, x ^ 2 + 2 * x + 5 ≠ 0 := by
  refine ⟨by compute_degree!, ?_, by norm_num, by norm_num, by norm_num, by norm_num,
    fun x => by nlinarith [sq_nonneg (x + 1)]⟩
  rw [show ((.X - 1) * (.X ^ 2 + 2 * .X + 5) : Polynomial ℝ) = .X ^ 3 + .X ^ 2 + 3 * .X - 5 by ring]
  compute_degree!

/-- Nastavek velja za vse x natanko pri A = 1, B = 1, C = 3.
pomozno -/
theorem p3 (A B C : ℝ) : (∀ x : ℝ, 2 * x ^ 2 + 4 * x + 2 = A * (x ^ 2 + 2 * x + 5) + (B * x + C) * (x - 1)) ↔
    A = 1 ∧ B = 1 ∧ C = 3 := by
  constructor
  · intro h
    have h1 := h 1
    have h0 := h 0
    have h2 := h 2
    norm_num at h1 h0 h2
    refine ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩ x; ring

/-- Primer 3, korak 2: nastavek je enakovreden razcepu ulomka (x ≠ 1).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3-nastavek
besedilo: »Nastavek: $2x^2 + 4x + 2 = A(x^2 + 2x + 5) + (Bx + C)(x - 1)$.« -/
theorem primer3_nastavek (A B C : ℝ) :
    (∀ x : ℝ, x ≠ 1 → (2 * x ^ 2 + 4 * x + 2) / ((x - 1) * (x ^ 2 + 2 * x + 5)) =
      A / (x - 1) + (B * x + C) / (x ^ 2 + 2 * x + 5)) ↔
    ∀ x : ℝ, x ≠ 1 → 2 * x ^ 2 + 4 * x + 2 = A * (x ^ 2 + 2 * x + 5) + (B * x + C) * (x - 1) := by
  refine forall₂_congr fun x hx => ?_
  have h1 : x - 1 ≠ 0 := sub_ne_zero.mpr hx
  have h2 := primer3_nerazcepen.2.2.2.2.2.2 x
  rw [div_add_div _ _ h1 h2, div_left_inj₀ (mul_ne_zero h1 h2)]
  constructor <;> intro h <;> linarith

example := (primer3_nastavek 1 1 3).mpr (fun x _ => (p3 1 1 3).mpr ⟨rfl, rfl, rfl⟩ x) 0 (by norm_num)

/-- Primer 3, korak 3: vstavimo x = 1.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3-a
besedilo: »3. Za $x = 1$: $8 = 8A$, $A = 1$.« -/
theorem primer3_a (A B C : ℝ) : (2 * (1 : ℝ) ^ 2 + 4 * 1 + 2 = A * (1 ^ 2 + 2 * 1 + 5) + (B * 1 + C) * (1 - 1) ↔ 8 = 8 * A) ∧
    (8 = 8 * A ↔ A = 1) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Primer 3, korak 4: koeficienti A = B = 1, C = 3 so edini, preizkus pri x.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3-koeficienti
besedilo: »Primerjamo koeficiente: pri $x^2$: $A + B = 2$, torej $B = 1$; prosti člen: $5A - C = 2$, torej $C = 3$. Preizkus pri $x$: $2A - B + C = 2 - 1 + 3 = 4$.« -/
theorem primer3_koeficienti (A B C : ℝ) :
    ((∀ x : ℝ, 2 * x ^ 2 + 4 * x + 2 = A * (x ^ 2 + 2 * x + 5) + (B * x + C) * (x - 1)) ↔
      A + B = 2 ∧ 5 * A - C = 2 ∧ 2 * A - B + C = 4) ∧
    (A = 1 → (A + B = 2 ↔ B = 1) ∧ (5 * A - C = 2 ↔ C = 3)) ∧ (2 : ℝ) * 1 - 1 + 3 = 2 - 1 + 3 ∧ (2 : ℝ) - 1 + 3 = 4 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · rw [p3]
    constructor
    · rintro ⟨rfl, rfl, rfl⟩; norm_num
    · rintro ⟨h1, h2, h3⟩; refine ⟨by linarith, by linarith, by linarith⟩
  · rintro rfl
    constructor <;> constructor <;> intro h <;> linarith

example := (primer3_koeficienti 1 1 3).2.1 rfl

/-- Primer 3, korak 5 (interval brez 1).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3-prvi-clen
besedilo: »Prvi člen: $\int \frac{dx}{x - 1} = \ln|x - 1|$.« -/
theorem primer3_prvi_clen {I : Set ℝ} (hI : I.OrdConnected) (h1 : 1 ∉ I) :
    NI I (fun x => 1 / (x - 1)) (fun x => log |x - 1|) := (cleni_parcialnih hI 1 h1).1

example := primer3_prvi_clen (I := Ioi 1) ordConnected_Ioi (by simp)

/-- pomozno -/
theorem dlog (x : ℝ) : HasDerivAt (fun x => 1 / 2 * log (x ^ 2 + 2 * x + 5)) (1 / 2 * ((2 * x + 2) / (x ^ 2 + 2 * x + 5))) x := by
  have h := (((hasDerivAt_pow 2 x).fun_add ((hasDerivAt_id' x).const_mul 2)).add_const 5).log
    (primer3_nerazcepen.2.2.2.2.2.2 x)
  exact (h.const_mul (1 / 2)).congr_deriv (by norm_num)

/-- Primer 3, korak 6: razdelitev števca, logaritem in preostali integral 2∫ dx/((x + 1)² + 4).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3-drugi-clen
besedilo: »Drugi člen razdelimo na odvod imenovalca in konstanto: $x + 3 = \frac12(2x + 2) + 2$, zato $\int \frac{x + 3}{x^2 + 2x + 5}\, dx = \frac12\ln(x^2 + 2x + 5) + 2\int \frac{dx}{(x + 1)^2 + 4}$.« -/
theorem primer3_drugi_clen : (∀ x : ℝ, x + 3 = 1 / 2 * (2 * x + 2) + 2) ∧
    ∀ V, Prim univ (fun x => 1 / ((x + 1) ^ 2 + 4)) V →
      NI univ (fun x => (x + 3) / (x ^ 2 + 2 * x + 5)) (fun x => 1 / 2 * log (x ^ 2 + 2 * x + 5) + 2 * V x) := by
  refine ⟨fun x => by ring, fun V hV => ni ordConnected_univ fun x hx => ?_⟩
  refine ((dlog x).hasDerivWithinAt.fun_add ((hV x hx).const_mul 2)).congr_deriv ?_
  have e : (x + 1) ^ 2 + 4 = x ^ 2 + 2 * x + 5 := by ring
  simp only [e]
  have h0 := primer3_nerazcepen.2.2.2.2.2.2 x
  generalize x ^ 2 + 2 * x + 5 = q at h0 ⊢
  field_simp
  ring

/-- pomozno -/
theorem p3v (x : ℝ) : HasDerivAt (fun x => 1 / 2 * arctan ((x + 1) / 2)) (1 / ((x + 1) ^ 2 + 4)) x :=
  (arct two_ne_zero 1 x).congr_deriv (by norm_num)

example := primer3_drugi_clen.2 _ (fun x _ => (p3v x).hasDerivWithinAt)

/-- Primer 3, korak 7: 2∫ dt/(t² + 2²) = 2·½ arctan(t/2) = arctan((x + 1)/2), t = x + 1.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3-arctan
besedilo: »S $t = x + 1$: $2\int \frac{dt}{t^2 + 2^2} = 2 \cdot \frac12 \arctan\frac t2 = \arctan\frac{x + 1}{2}$.« -/
theorem primer3_arctan : NI univ (fun t => 2 * (1 / (t ^ 2 + 2 ^ 2))) (fun t => 2 * (1 / 2) * arctan (t / 2)) ∧
    ∀ x t : ℝ, t = x + 1 → 2 * (1 / 2) * arctan (t / 2) = arctan ((x + 1) / 2) := by
  refine ⟨niU fun t => ?_, fun x t h => by rw [h]; ring⟩
  have h := (arct two_ne_zero 0 t).const_mul 2
  simp only [add_zero] at h
  simpa only [mul_assoc] using h

example := primer3_arctan.2 0 1 (by norm_num)

/-- Primer 3, odgovor: na intervalu brez 1; x² + 2x + 5 > 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#primer-3
besedilo: »Odgovor: $\int \frac{2x^2 + 4x + 2}{(x - 1)(x^2 + 2x + 5)}\, dx = \ln|x - 1| + \frac12\ln(x^2 + 2x + 5) + \arctan\frac{x + 1}{2} + C$ (tu je $C$ spet integracijska konstanta, ne koeficient iz nastavka; absolutna vrednost pri drugem logaritmu ni potrebna, ker je $x^2 + 2x + 5 > 0$).« -/
theorem primer3 {I : Set ℝ} (hI : I.OrdConnected) (h1 : 1 ∉ I) :
    NI I (fun x => (2 * x ^ 2 + 4 * x + 2) / ((x - 1) * (x ^ 2 + 2 * x + 5)))
      (fun x => log |x - 1| + 1 / 2 * log (x ^ 2 + 2 * x + 5) + arctan ((x + 1) / 2)) ∧
    ∀ x : ℝ, 0 < x ^ 2 + 2 * x + 5 := by
  refine ⟨?_, fun x => by nlinarith [sq_nonneg (x + 1)]⟩
  simp only [log_abs]
  refine niA hI fun x hx => ?_
  have hx1 : x - 1 ≠ 0 := fun h => h1 (by rw [← sub_eq_zero.mp h]; exact hx)
  have h := ((((hasDerivAt_id' x).sub_const 1).log hx1).fun_add (dlog x)).fun_add ((p3v x).const_mul 2)
  have h' : HasDerivAt (fun x => log (x - 1) + 1 / 2 * log (x ^ 2 + 2 * x + 5) + arctan ((x + 1) / 2)) _ x :=
    h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => by simp only; ring)
  refine h'.congr_deriv ?_
  rw [show (x + 1) ^ 2 + 4 = x ^ 2 + 2 * x + 5 by ring]
  have h0 := primer3_nerazcepen.2.2.2.2.2.2 x
  obtain ⟨q, hq⟩ : ∃ q, q = x ^ 2 + 2 * x + 5 := ⟨_, rfl⟩
  rw [← hq] at h0 ⊢
  field_simp
  rw [hq]
  ring

example := primer3 (I := Ioi 1) ordConnected_Ioi (by simp)

/-! ## Pogoste napake in povzetek -/

/-- Pri n = −1 je imenovalec n + 1 = 0; pravilno ln|x| + C tudi na (−∞, 0).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#napaka-obratna
besedilo: »Pravilo za potence ne velja za $n = -1$. Pravilno: $\ln|x| + C$, z absolutno vrednostjo, ker je $\frac{1}{x}$ definirana tudi za $x < 0$.« -/
theorem napaka_obratna : (-1 : ℝ) + 1 = 0 ∧ NI (Ioi 0) (fun x => 1 / x) (fun x => log |x|) ∧
    NI (Iio 0) (fun x => 1 / x) (fun x => log |x|) :=
  ⟨by norm_num, tabela_obratna ordConnected_Ioi (by simp), tabela_obratna ordConnected_Iio (by simp)⟩

/-- Produkt integralov x²/2·eˣ ni primitivna funkcija x eˣ (na ℝ).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#napaka-produkt
besedilo: »$\int x e^x\, dx \neq \frac{x^2}{2} e^x$.« -/
theorem napaka_produkt : ¬ Prim univ (fun x => x * exp x) (fun x => x ^ 2 / 2 * exp x) := by
  intro h
  have h1 := (h 1 (mem_univ _)).hasDerivAt Filter.univ_mem
  have h2 := h1.unique ((primer2_u_dv.2 1).fun_mul (Real.hasDerivAt_exp 1))
  have := Real.exp_pos 1
  norm_num at h2

/-- Slaba izbira u = eˣ, v = x²/2: ∫ x eˣ = eˣ x²/2 − ∫ x²/2 eˣ.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#napaka-u
besedilo: »Pri $\int x e^x\, dx$ izbira $u = e^x$, $dv = x\, dx$ vodi do $\int \frac{x^2}{2} e^x\, dx$,« -/
theorem napaka_u : HasDerivAt (fun x : ℝ => x ^ 2 / 2) 3 3 ∧ ∀ V, Prim univ (fun x => x ^ 2 / 2 * exp x) V →
    NI univ (fun x => x * exp x) (fun x => exp x * (x ^ 2 / 2) - V x) := by
  refine ⟨primer2_u_dv.2 3, fun V hV => ni ordConnected_univ fun x hx => ?_⟩
  exact ((((Real.hasDerivAt_exp x).fun_mul (primer2_u_dv.2 x)).hasDerivWithinAt).fun_sub (hV x hx)).congr_deriv (by ring)

example := napaka_u.2 (fun x => (x ^ 2 / 2 - x + 1) * exp x) (fun x _ => ((((((primer2_u_dv.2 x).fun_sub
  (hasDerivAt_id' x)).add_const 1).fun_mul (Real.hasDerivAt_exp x))).congr_deriv (by ring)).hasDerivWithinAt)

/-- ln(x² + 1) ni primitivna funkcija 1/(x² + 1); njegov odvod je 2x/(x² + 1). Pravilno arctan x + C.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#napaka-arctan
besedilo: »**$\int \frac{1}{x^2 + 1}\, dx = \ln(x^2 + 1)$.** Logaritem dobimo le, če je števec odvod imenovalca, tu $2x$. Pravilno: $\arctan x + C$.« -/
theorem napaka_arctan : ¬ Prim univ (fun x => 1 / (x ^ 2 + 1)) (fun x => log (x ^ 2 + 1)) ∧
    NI univ (fun x => 2 * x / (x ^ 2 + 1)) (fun x => log (x ^ 2 + 1)) ∧
    NI univ (fun x => 1 / (x ^ 2 + 1)) arctan := by
  have hd : ∀ x : ℝ, HasDerivAt (fun x => log (x ^ 2 + 1)) (2 * x / (x ^ 2 + 1)) x := fun x =>
    (primer1_notranja x).1.log (by positivity)
  refine ⟨fun h => ?_, niU hd, niU fun x => (hasDerivAt_arctan x).congr_deriv (by rw [add_comm])⟩
  have h2 := ((h 0 (mem_univ _)).hasDerivAt Filter.univ_mem).unique (hd 0)
  norm_num at h2

/-- Povzetek: F' = f da ∫ f dx = F + C (na intervalu).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#povzetek-primitivna
besedilo: »- $F$ je primitivna funkcija $f$, če je $F' = f$; $\int f(x)\, dx = F(x) + C$.« -/
theorem povzetek_primitivna {I : Set ℝ} (hI : I.OrdConnected) {f F : ℝ → ℝ} (hF : Prim I f F) : NI I f F := ni hI hF

example := povzetek_primitivna (I := univ) (f := cos) (F := sin) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)

/-- Povzetek: substitucija in logaritemski integral.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#povzetek-substitucija
besedilo: »Substitucija: $t = g(x)$, $dt = g'(x)\, dx$; posebej $\int \frac{g'}{g}\, dx = \ln|g| + C$.« -/
theorem povzetek_substitucija {I : Set ℝ} (hI : I.OrdConnected) {g g' : ℝ → ℝ} (hg : Prim I g' g) :
    (∀ (J : Set ℝ) (f F : ℝ → ℝ), Prim J f F → MapsTo g I J → NI I (fun x => f (g x) * g' x) (fun x => F (g x))) ∧
      ((∀ x ∈ I, g x ≠ 0) → NI I (fun x => g' x / g x) (fun x => log |g x|)) :=
  ⟨fun _ _ _ hF hm => substitucija hI hF hg hm, log_int hI hg⟩

example := (povzetek_substitucija (I := univ) (g := exp) (g' := exp) ordConnected_univ
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)).2 (fun x _ => Real.exp_ne_zero x)
example := (povzetek_substitucija (I := univ) (g := exp) (g' := exp) ordConnected_univ
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)).1 univ cos sin
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt) (mapsTo_univ _ _)

/-- Povzetek: ∫ u dv = uv − ∫ v du.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#povzetek-po-delih
besedilo: »$\int u\, dv = uv - \int v\, du$« -/
theorem povzetek_po_delih {I : Set ℝ} (hI : I.OrdConnected) {u v u' v' V : ℝ → ℝ} (hu : Prim I u' u) (hv : Prim I v' v)
    (hV : Prim I (fun x => v x * u' x) V) : NI I (fun x => u x * v' x) (fun x => u x * v x - V x) :=
  po_delih hI hu hv fun x hx => (hV x hx).congr_deriv (mul_comm _ _)

example := povzetek_po_delih (I := univ) (u := fun x => x) (u' := fun _ => 1) (v := exp) (v' := exp) (V := exp)
  ordConnected_univ (fun x _ => (hasDerivAt_id' x).hasDerivWithinAt) (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
  (fun x _ => ((Real.hasDerivAt_exp x).congr_deriv (by simp)).hasDerivWithinAt)

/-! ## Za izpit -/

/-- Odvod vsote logaritmov, ulomka in arkus tangensa.
pomozno -/
theorem n1 (x : ℝ) (hx : 0 < x) : HasDerivAt (fun x => log x - 1 / x + 1 / 2 * log (x ^ 2 + 1) + arctan x)
    ((2 * x ^ 3 + 2 * x ^ 2 + x + 1) / (x ^ 2 * (x ^ 2 + 1))) x := by
  have h := ((((hasDerivAt_log hx.ne').fun_sub (hasDerivAt_inv hx.ne')).fun_add
    (((primer1_notranja x).1.log (by positivity)).const_mul (1 / 2)))).fun_add (hasDerivAt_arctan x)
  simp only [one_div (_ : ℝ)] at h ⊢
  refine h.congr_deriv ?_
  have : x ^ 2 + 1 ≠ 0 := by positivity
  have : 1 + x ^ 2 ≠ 0 := by positivity
  field_simp
  ring

/-- Naloga 1, korak 2: nastavek z ulomki je enakovreden enakosti števcev (x ≠ 0).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-1-nastavek
besedilo: »Nastavek: $\frac{2x^3 + 2x^2 + x + 1}{x^2(x^2 + 1)} = \frac Ax + \frac{B}{x^2} + \frac{Cx + D}{x^2 + 1}$, torej $2x^3 + 2x^2 + x + 1 = Ax(x^2 + 1) + B(x^2 + 1) + (Cx + D)x^2$.« -/
theorem naloga1_nastavek (A B C D x : ℝ) (hx : x ≠ 0) :
    (2 * x ^ 3 + 2 * x ^ 2 + x + 1) / (x ^ 2 * (x ^ 2 + 1)) = A / x + B / x ^ 2 + (C * x + D) / (x ^ 2 + 1) ↔
      2 * x ^ 3 + 2 * x ^ 2 + x + 1 = A * x * (x ^ 2 + 1) + B * (x ^ 2 + 1) + (C * x + D) * x ^ 2 := by
  have h2 : x ^ 2 + 1 ≠ 0 := by positivity
  rw [show A / x + B / x ^ 2 + (C * x + D) / (x ^ 2 + 1) =
    (A * x * (x ^ 2 + 1) + B * (x ^ 2 + 1) + (C * x + D) * x ^ 2) / (x ^ 2 * (x ^ 2 + 1)) by field_simp,
    div_left_inj₀ (by positivity)]

example := naloga1_nastavek 1 1 1 1 2 (by norm_num)

/-- Naloga 1, korak 3: sistem koeficientov in edina rešitev A = B = C = D = 1.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-1-koeficienti
besedilo: »Primerjamo koeficiente: $x^3$: $A + C = 2$; $x^2$: $B + D = 2$; $x$: $A = 1$; prosti člen: $B = 1$. Torej $A = B = C = D = 1$.« -/
theorem naloga1_koeficienti (A B C D : ℝ) :
    ((∀ x : ℝ, 2 * x ^ 3 + 2 * x ^ 2 + x + 1 = A * x * (x ^ 2 + 1) + B * (x ^ 2 + 1) + (C * x + D) * x ^ 2) ↔
      A + C = 2 ∧ B + D = 2 ∧ A = 1 ∧ B = 1) ∧
    (A + C = 2 ∧ B + D = 2 ∧ A = 1 ∧ B = 1 ↔ A = 1 ∧ B = 1 ∧ C = 1 ∧ D = 1) := by
  constructor
  · constructor
    · intro h
      have h0 := h 0
      have h1 := h 1
      have h2 := h (-1)
      have h3 := h 2
      norm_num at h0 h1 h2 h3
      refine ⟨by linarith, by linarith, by linarith, by linarith⟩
    · rintro ⟨h1, h2, rfl, rfl⟩ x
      obtain rfl : C = 1 := by linarith
      obtain rfl : D = 1 := by linarith
      ring
  · constructor
    · rintro ⟨h1, h2, h3, h4⟩; refine ⟨h3, h4, by linarith, by linarith⟩
    · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

/-- Naloga 1, korak 4: štirje integrali na (0, ∞).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-1-cleni
besedilo: »Integriramo člen za členom: $\int \frac{dx}{x} = \ln x$ (na $(0, \infty)$), $\int \frac{dx}{x^2} = -\frac1x$, $\int \frac{x\, dx}{x^2 + 1} = \frac12\ln(x^2 + 1)$, $\int \frac{dx}{x^2 + 1} = \arctan x$.« -/
theorem naloga1_cleni : NI (Ioi 0) (fun x => 1 / x) log ∧ NI (Ioi 0) (fun x => 1 / x ^ 2) (fun x => -(1 / x)) ∧
    NI (Ioi 0) (fun x => x / (x ^ 2 + 1)) (fun x => 1 / 2 * log (x ^ 2 + 1)) ∧
    NI (Ioi 0) (fun x => 1 / (x ^ 2 + 1)) arctan := by
  refine ⟨niA ordConnected_Ioi primer2_u_dv.1, niA ordConnected_Ioi fun x hx => ?_,
    niA ordConnected_Ioi fun x _ => ?_, niA ordConnected_Ioi fun x _ =>
      (hasDerivAt_arctan x).congr_deriv (by rw [add_comm])⟩
  · simp only [one_div]
    exact (hasDerivAt_inv (ne_of_gt hx)).neg.congr_deriv (neg_neg _)
  · exact (((primer1_notranja x).1.log (by positivity)).const_mul (1 / 2)).congr_deriv (by ring)

/-- Naloga 1, korak 5: vse primitivne funkcije na (0, ∞).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-1-druzina
besedilo: »5. $F(x) = \ln x - \frac1x + \frac12\ln(x^2 + 1) + \arctan x + K$« -/
theorem naloga1_druzina (F : ℝ → ℝ) :
    Prim (Ioi 0) (fun x => (2 * x ^ 3 + 2 * x ^ 2 + x + 1) / (x ^ 2 * (x ^ 2 + 1))) F ↔
      ∃ K : ℝ, ∀ x ∈ Ioi (0 : ℝ), F x = log x - 1 / x + 1 / 2 * log (x ^ 2 + 1) + arctan x + K :=
  niA ordConnected_Ioi n1 F

/-- Naloga 1, korak 6: pogoj F(1) = 0 določi K = 1 − ½ ln 2 − π/4 ≈ −0,132.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-1-pogoj
besedilo: »Pogoj: $F(1) = 0 - 1 + \frac12\ln 2 + \frac\pi4 + K = 0$, torej $K = 1 - \frac12\ln 2 - \frac\pi4 \approx -0{,}132$.« -/
theorem naloga1_pogoj (K : ℝ) :
    log 1 - 1 / 1 + 1 / 2 * log (1 ^ 2 + 1) + arctan 1 + K = 0 - 1 + 1 / 2 * log 2 + π / 4 + K ∧
    (0 - 1 + 1 / 2 * log 2 + π / 4 + K = 0 ↔ K = 1 - 1 / 2 * log 2 - π / 4) ∧
    |1 - 1 / 2 * log 2 - π / 4 - (-0.132)| < 0.0005 := by
  refine ⟨by rw [arctan_one]; norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  have h1 := Real.log_two_gt_d9
  have h2 := Real.log_two_lt_d9
  have h3 := Real.pi_gt_d4
  have h4 := Real.pi_lt_d4
  rw [abs_lt]; constructor <;> linarith

/-- Naloga 1, odgovor: edina primitivna funkcija na (0, ∞) z F(1) = 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-1
besedilo: »Odgovor: $F(x) = \ln x - \frac1x + \frac12\ln(x^2 + 1) + \arctan x + 1 - \frac12\ln 2 - \frac\pi4$. Ker je $(0, \infty)$ interval, je ta $F$ po izreku o konstanti ena sama.« -/
theorem naloga1 (F : ℝ → ℝ) :
    (Prim (Ioi 0) (fun x => (2 * x ^ 3 + 2 * x ^ 2 + x + 1) / (x ^ 2 * (x ^ 2 + 1))) F ∧ F 1 = 0) ↔
      ∀ x ∈ Ioi (0 : ℝ), F x = log x - 1 / x + 1 / 2 * log (x ^ 2 + 1) + arctan x + 1 - 1 / 2 * log 2 - π / 4 := by
  rw [naloga1_druzina]
  constructor
  · rintro ⟨⟨K, hK⟩, h1⟩ x hx
    have := hK 1 (by simp)
    rw [h1, (naloga1_pogoj K).1] at this
    rw [hK x hx, ((naloga1_pogoj K).2.1).mp this.symm]; ring
  · intro h
    refine ⟨⟨1 - 1 / 2 * log 2 - π / 4, fun x hx => by rw [h x hx]; ring⟩, ?_⟩
    rw [h 1 (by simp), arctan_one]; norm_num; ring

example := (naloga1 _).mpr (fun _ _ => rfl)

/-- Naloga 2: izrek o razliki primitivnih funkcij.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-2-izrek
besedilo: »Izrek: če sta $F$, $G$ primitivni funkciji $f$ na intervalu $I$, obstaja $C$, da je $G = F + C$ na $I$.« -/
theorem naloga2_izrek {I : Set ℝ} (hI : I.OrdConnected) {f F G : ℝ → ℝ} (hF : Prim I f F) (hG : Prim I f G) :
    ∃ C : ℝ, ∀ x ∈ I, G x = F x + C := izrek_konstanta hI hF hG

example := naloga2_izrek (I := univ) (f := cos) (F := sin) (G := fun x => sin x + 2) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (fun x _ => ((hasDerivAt_sin x).add_const 2).hasDerivWithinAt)

/-- Naloga 2, dokaz z Lagrangeovim izrekom.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-2-dokaz
besedilo: »Dokaz: $H = G - F$ ima $H' = 0$; po Lagrangeovem izreku je $H(x_2) - H(x_1) = H'(\xi)(x_2 - x_1) = 0$ za vse $x_1 < x_2$ iz $I$.« -/
theorem naloga2_dokaz {I : Set ℝ} (hI : I.OrdConnected) {f F G : ℝ → ℝ} (hF : Prim I f F) (hG : Prim I f G) :
    Prim I (fun _ => 0) (fun x => G x - F x) ∧ ∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → ∃ ξ ∈ Ioo x₁ x₂,
      (G x₂ - F x₂) - (G x₁ - F x₁) = derivWithin (fun x => G x - F x) I ξ * (x₂ - x₁) ∧
      (G x₂ - F x₂) - (G x₁ - F x₁) = 0 := by
  have hH : Prim I (fun _ => 0) (fun x => G x - F x) := fun y hy =>
    ((hG y hy).fun_sub (hF y hy)).congr_deriv (sub_self _)
  refine ⟨hH, fun a ha b hb hab => ?_⟩
  obtain ⟨ξ, hξ, he⟩ := lagrange hI hH ha hb hab
  have hs : Icc a b ⊆ I := hI.out ha hb
  have hn : I ∈ nhds ξ := Filter.mem_of_superset (Icc_mem_nhds hξ.1 hξ.2) hs
  have hd := (hH ξ (hs (Ioo_subset_Icc_self hξ))).derivWithin (uniqueDiffWithinAt_of_mem_nhds hn)
  exact ⟨ξ, hξ, by rw [hd]; exact he, by rw [he, zero_mul]⟩

example := naloga2_dokaz (I := univ) (f := cos) (F := sin) (G := fun x => sin x + 2) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (fun x _ => ((hasDerivAt_sin x).add_const 2).hasDerivWithinAt)

/-- pomozno -/
theorem n2G (x : ℝ) (hx : x ≠ 0) : HasDerivAt (fun x => -arctan (1 / x)) (-(1 / (1 + 1 / x ^ 2)) * -(1 / x ^ 2)) x := by
  simp only [one_div (_ : ℝ)]
  exact (hasDerivAt_inv hx).arctan.neg.congr_deriv (by simp)

/-- pomozno -/
theorem n2e (x : ℝ) (hx : x ≠ 0) : -(1 / (1 + 1 / x ^ 2)) * -(1 / x ^ 2) = 1 / (x ^ 2 + 1) := by
  have : x ^ 2 + 1 ≠ 0 := by positivity
  have : 1 + 1 / x ^ 2 ≠ 0 := by positivity
  field_simp

/-- Naloga 2, korak 3: odvoda F in G; obe sta primitivni funkciji 1/(1 + x²) na ℝ ∖ {0}.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-2-odvoda
besedilo: »$F'(x) = \frac{1}{1 + x^2}$. Po verižnem pravilu $G'(x) = -\frac{1}{1 + 1/x^2} \cdot \left(-\frac{1}{x^2}\right) = \frac{1}{x^2 + 1}$. Obe sta primitivni funkciji $\frac{1}{1 + x^2}$ na $\mathbb R \setminus \{0\}$.« -/
theorem naloga2_odvoda : (∀ x : ℝ, deriv arctan x = 1 / (1 + x ^ 2)) ∧
    (∀ x : ℝ, x ≠ 0 → deriv (fun x => -arctan (1 / x)) x = -(1 / (1 + 1 / x ^ 2)) * -(1 / x ^ 2) ∧
      -(1 / (1 + 1 / x ^ 2)) * -(1 / x ^ 2) = 1 / (x ^ 2 + 1)) ∧
    Prim {0}ᶜ (fun x => 1 / (1 + x ^ 2)) arctan ∧ Prim {0}ᶜ (fun x => 1 / (1 + x ^ 2)) (fun x => -arctan (1 / x)) :=
  ⟨fun x => (hasDerivAt_arctan x).deriv, fun x hx => ⟨(n2G x hx).deriv, n2e x hx⟩,
    fun x _ => (hasDerivAt_arctan x).hasDerivWithinAt,
    fun x hx => ((n2G x hx).congr_deriv (by rw [n2e x hx, add_comm])).hasDerivWithinAt⟩

example := naloga2_odvoda.2.1 1 one_ne_zero

/-- Naloga 2, korak 4: vrednosti G − F pri 1 in −1.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-2-vrednosti
besedilo: »Pri $x = 1$: $G - F = -\frac\pi4 - \frac\pi4 = -\frac\pi2$. Pri $x = -1$: $G - F = \frac\pi4 + \frac\pi4 = \frac\pi2$.« -/
theorem naloga2_vrednosti : -arctan (1 / 1) - arctan 1 = -(π / 4) - π / 4 ∧ -(π / 4) - π / 4 = -(π / 2) ∧
    -arctan (1 / (-1)) - arctan (-1) = π / 4 + π / 4 ∧ π / 4 + π / 4 = π / 2 := by
  have h : arctan (-1) = -(π / 4) := by rw [arctan_neg, arctan_one]
  refine ⟨by rw [div_one, arctan_one], by ring, ?_, by ring⟩
  rw [show (1 : ℝ) / (-1) = -1 by norm_num, h]; ring

/-- pomozno -/
theorem n2r : (∀ x : ℝ, 0 < x → -arctan (1 / x) - arctan x = -(π / 2)) ∧
    ∀ x : ℝ, x < 0 → -arctan (1 / x) - arctan x = π / 2 := by
  constructor
  · intro x hx; rw [one_div, arctan_inv_of_pos hx]; ring
  · intro x hx; rw [one_div, arctan_inv_of_neg hx]; ring

/-- Naloga 2, korak 5: ℝ ∖ {0} ni interval, G − F ni konstantna, na vsaki polpremici pa je.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-2-razlika
besedilo: »Razlika torej ni konstantna. To ni v nasprotju z izrekom, ker $\mathbb R \setminus \{0\}$ ni interval; na $(0, \infty)$ je $G - F = -\frac\pi2$, na $(-\infty, 0)$ pa $\frac\pi2$.« -/
theorem naloga2_razlika : (¬ ∃ C : ℝ, ∀ x ∈ ({0}ᶜ : Set ℝ), -arctan (1 / x) - arctan x = C) ∧
    ¬ ({0}ᶜ : Set ℝ).OrdConnected ∧ (∀ x : ℝ, 0 < x → -arctan (1 / x) - arctan x = -(π / 2)) ∧
    ∀ x : ℝ, x < 0 → -arctan (1 / x) - arctan x = π / 2 := by
  refine ⟨?_, fun h => ?_, n2r.1, n2r.2⟩
  · rintro ⟨C, hC⟩
    have h1 := hC 1 (by simp)
    have h2 := hC (-1) (by simp)
    rw [n2r.1 1 one_pos] at h1
    rw [n2r.2 (-1) (by norm_num)] at h2
    linarith [pi_pos]
  · exact h.out (x := -1) (by simp) (y := 1) (by simp) (⟨by norm_num, by norm_num⟩ : (0 : ℝ) ∈ Icc (-1) 1) rfl

example := naloga2_razlika.2.2.1 1 one_pos
example := naloga2_razlika.2.2.2 (-1) (by norm_num)

/-- Naloga 3, korak 1: po delih za zvezno odvedljivi u, v.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-3-izpeljava
besedilo: »Za zvezno odvedljivi $u$, $v$ na intervalu je $(uv)' = u'v + uv'$, zato $\int uv'\, dx = uv - \int u'v\, dx$.« -/
theorem naloga3_izpeljava {I : Set ℝ} (hI : I.OrdConnected) {u v u' v' V : ℝ → ℝ} (hu : Prim I u' u)
    (hv : Prim I v' v) (hV : Prim I (fun x => u' x * v x) V) :
    Prim I (fun x => u' x * v x + u x * v' x) (fun x => u x * v x) ∧
      NI I (fun x => u x * v' x) (fun x => u x * v x - V x) :=
  ⟨(po_delih_izpeljava hI hu hv hV).1, (po_delih_izpeljava hI hu hv hV).2.2⟩

example := naloga3_izpeljava (I := univ) (u := fun x => x) (u' := fun _ => 1) (v := exp) (v' := exp) (V := exp)
  ordConnected_univ (fun x _ => (hasDerivAt_id' x).hasDerivWithinAt) (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)
  (fun x _ => ((Real.hasDerivAt_exp x).congr_deriv (by simp)).hasDerivWithinAt)

/-- Naloga 3, korak 2: (xⁿ)' = n xⁿ⁻¹ in (eˣ)' = eˣ.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-3-u-v
besedilo: »Za $I_n$ vzamemo $u = x^n$, $v' = e^x$: $u' = nx^{n-1}$, $v = e^x$.« -/
theorem naloga3_u_v (n : ℕ) (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ n) (n * x ^ (n - 1)) x ∧ HasDerivAt exp (exp x) x :=
  ⟨hasDerivAt_pow n x, Real.hasDerivAt_exp x⟩

/-- Naloga 3, korak 3: rekurzija Iₙ = xⁿeˣ − n Iₙ₋₁ (n ≥ 1), I₀ = eˣ + C.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-3-rekurzija
besedilo: »Rekurzija: $I_n = x^ne^x - n I_{n-1}$, z začetkom $I_0 = e^x + C$.« -/
theorem naloga3_rekurzija : (∀ n : ℕ, 1 ≤ n → ∀ J, Prim univ (fun x => x ^ (n - 1) * exp x) J →
      NI univ (fun x => x ^ n * exp x) (fun x => x ^ n * exp x - n * J x)) ∧
    NI univ (fun x => x ^ 0 * exp x) exp := by
  refine ⟨fun n _ J hJ => ni ordConnected_univ fun x hx => ?_, niU fun x => by simpa using Real.hasDerivAt_exp x⟩
  exact ((((hasDerivAt_pow n x).fun_mul (Real.hasDerivAt_exp x)).hasDerivWithinAt).fun_sub
    ((hJ x hx).const_mul (n : ℝ))).congr_deriv (by ring)

example := naloga3_rekurzija.1 1 le_rfl exp (fun x _ => ((Real.hasDerivAt_exp x).congr_deriv (by simp)).hasDerivWithinAt)

/-- pomozno -/
theorem i1 : NI univ (fun x => x * exp x) (fun x => (x - 1) * exp x) :=
  niU fun x => ((((hasDerivAt_id' x).sub_const 1)).fun_mul (Real.hasDerivAt_exp x)).congr_deriv (by ring)

/-- Naloga 3, korak 4: I₁.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-3-i1
besedilo: »$I_1 = xe^x - e^x = (x - 1)e^x$.« -/
theorem naloga3_i1 : (∀ x : ℝ, x * exp x - exp x = (x - 1) * exp x) ∧
    NI univ (fun x => x ^ 1 * exp x) (fun x => (x - 1) * exp x) :=
  ⟨fun x => by ring, by simpa only [pow_one] using i1⟩

/-- Naloga 3, korak 5: I₂.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-3-i2
besedilo: »$I_2 = x^2e^x - 2(x - 1)e^x = (x^2 - 2x + 2)e^x$.« -/
theorem naloga3_i2 : (∀ x : ℝ, x ^ 2 * exp x - 2 * ((x - 1) * exp x) = (x ^ 2 - 2 * x + 2) * exp x) ∧
    NI univ (fun x => x ^ 2 * exp x) (fun x => (x ^ 2 - 2 * x + 2) * exp x) :=
  ⟨fun x => by ring, niU fun x => ((((hasDerivAt_pow 2 x).fun_sub ((hasDerivAt_id' x).const_mul 2)).add_const 2).fun_mul
    (Real.hasDerivAt_exp x)).congr_deriv (by norm_num; ring)⟩

/-- pomozno -/
theorem i3 (x : ℝ) : HasDerivAt (fun x => (x ^ 3 - 3 * x ^ 2 + 6 * x - 6) * exp x)
    ((3 * x ^ 2 - 6 * x + 6 + x ^ 3 - 3 * x ^ 2 + 6 * x - 6) * exp x) x :=
  (((((hasDerivAt_pow 3 x).fun_sub ((hasDerivAt_pow 2 x).const_mul 3)).fun_add ((hasDerivAt_id' x).const_mul 6)).sub_const
    6).fun_mul (Real.hasDerivAt_exp x)).congr_deriv (by norm_num; ring)

/-- Naloga 3, korak 6: I₃.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-3-i3
besedilo: »$I_3 = x^3e^x - 3(x^2 - 2x + 2)e^x = (x^3 - 3x^2 + 6x - 6)e^x + C$.« -/
theorem naloga3_i3 : (∀ x : ℝ, x ^ 3 * exp x - 3 * ((x ^ 2 - 2 * x + 2) * exp x) =
      (x ^ 3 - 3 * x ^ 2 + 6 * x - 6) * exp x) ∧
    NI univ (fun x => x ^ 3 * exp x) (fun x => (x ^ 3 - 3 * x ^ 2 + 6 * x - 6) * exp x) :=
  ⟨fun x => by ring, niU fun x => (i3 x).congr_deriv (by ring)⟩

/-- Naloga 3, preizkus.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#naloga-3-preizkus
besedilo: »Preizkus: $\big((x^3 - 3x^2 + 6x - 6)e^x\big)' = (3x^2 - 6x + 6 + x^3 - 3x^2 + 6x - 6)e^x = x^3e^x$.« -/
theorem naloga3_preizkus (x : ℝ) : deriv (fun x => (x ^ 3 - 3 * x ^ 2 + 6 * x - 6) * exp x) x =
      (3 * x ^ 2 - 6 * x + 6 + x ^ 3 - 3 * x ^ 2 + 6 * x - 6) * exp x ∧
    (3 * x ^ 2 - 6 * x + 6 + x ^ 3 - 3 * x ^ 2 + 6 * x - 6) * exp x = x ^ 3 * exp x := ⟨(i3 x).deriv, by ring⟩

/-! ## Drugače -/

/-- Vse funkcije x² + C imajo pri x naklon 2x; ∫ 2x dx je cela družina.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#druzina-parabol
besedilo: »Pri vsakem $x$ imajo vse **enak naklon tangente** $2x$. Nedoločeni integral $\int 2x\, dx$ je cela ta družina vzporednih krivulj.« -/
theorem druzina_parabol : (∀ C x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 + C) (2 * x) x) ∧
    NI univ (fun x => 2 * x) (fun x => x ^ 2) := by
  have h : ∀ C x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 + C) (2 * x) x := fun C x => by
    simpa using (hasDerivAt_pow 2 x).add_const C
  exact ⟨h, niU fun x => by simpa using h 0 x⟩

/-- Začetni pogoj: krivulja družine skozi (1, 3) je natanko x² + 2.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#zacetni-pogoj
besedilo: »Če je dan še **začetni pogoj**, na primer da krivulja gre skozi točko $(1, 3)$, izmed vseh parabol izberemo eno: $1 + C = 3$, $C = 2$, torej $F(x) = x^2 + 2$.« -/
theorem zacetni_pogoj (F : ℝ → ℝ) : (∀ C : ℝ, 1 ^ 2 + C = 3 ↔ C = 2) ∧
    (Prim univ (fun x => 2 * x) F ∧ F 1 = 3 ↔ ∀ x, F x = x ^ 2 + 2) := by
  refine ⟨fun C => ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [druzina_parabol.2 F]
  constructor
  · rintro ⟨⟨C, hC⟩, h1⟩ x
    have := hC 1 (mem_univ _)
    rw [hC x (mem_univ _)]; linarith
  · intro h
    exact ⟨⟨2, fun x _ => h x⟩, by rw [h]; norm_num⟩

/-- Razlika F(b) − F(a) je enaka za vse primitivne funkcije in je enaka določenemu integralu (f zvezna na [a, b]).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#ploscina-konstanta
besedilo: »Konstanta $C$ se pri tej razliki odšteje, zato je za ploščino vseeno, katero primitivno funkcijo izberemo.« -/
theorem ploscina_konstanta {a b : ℝ} (hab : a ≤ b) {f F G : ℝ → ℝ} (hf : ContinuousOn f (Icc a b))
    (hF : Prim (Icc a b) f F) (hG : Prim (Icc a b) f G) :
    F b - F a = G b - G a ∧ F b - F a = ∫ x in a..b, f x := by
  have ha : a ∈ Icc a b := ⟨le_rfl, hab⟩
  have hb : b ∈ Icc a b := ⟨hab, le_rfl⟩
  obtain ⟨C, hC⟩ := izrek_konstanta ordConnected_Icc hF hG
  obtain ⟨D, hD⟩ := izrek_konstanta ordConnected_Icc hF (prim_integral ordConnected_Icc hf ha)
  have h1 := hD a ha
  have h2 := hD b hb
  simp only [intervalIntegral.integral_same] at h1
  exact ⟨by rw [hC a ha, hC b hb]; ring, by rw [h2]; linarith⟩

example := ploscina_konstanta (a := 0) (b := 1) zero_le_one (f := cos) (F := sin) (G := fun x => sin x + 2)
  continuous_cos.continuousOn (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (fun x _ => ((hasDerivAt_sin x).add_const 2).hasDerivWithinAt)

/-- Rešitve y' = −k y so natanko y₀ e^(−kt).
pomozno -/
theorem eksp_razpad {k : ℝ} {c : ℝ → ℝ} (h : ∀ t, HasDerivAt c (-k * c t) t) (t : ℝ) : c t = c 0 * exp (-k * t) := by
  have h1 : ∀ t, HasDerivAt (fun t => c t * exp (k * t)) 0 t := fun t =>
    ((h t).fun_mul (((hasDerivAt_id' t).const_mul k).exp)).congr_deriv (by ring)
  have h2 := konst (I := univ) ordConnected_univ (H := fun t => c t * exp (k * t))
    (fun t _ => (h1 t).hasDerivWithinAt) (mem_univ t) (mem_univ 0)
  simp only [mul_zero, Real.exp_zero, mul_one] at h2
  rw [← h2, mul_assoc, ← Real.exp_add]; simp

/-- dc/dt = −kc (c > 0): ln c = −kt + C, c = c₀e^(−kt), razpolovni čas ln 2/k (k > 0).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kinetika-prvega-reda
besedilo: »$\frac{dc}{dt} = -kc$. Ločimo spremenljivki in integriramo: $\int \frac{dc}{c} = -\int k\, dt$, torej $\ln c = -kt + C$. Iz začetnega pogoja $c(0) = c_0$ dobimo $c(t) = c_0 e^{-kt}$ in razpolovni čas $t_{1/2} = \frac{\ln 2}{k}$.« -/
theorem kinetika_prvega_reda {k : ℝ} (hk : 0 < k) {c : ℝ → ℝ} (hc : ∀ t, 0 < c t) (h : ∀ t, HasDerivAt c (-k * c t) t) :
    (∃ C : ℝ, ∀ t, log (c t) = -k * t + C) ∧ (∀ t, c t = c 0 * exp (-k * t)) ∧ ∀ t, c t = c 0 / 2 ↔ t = log 2 / k := by
  refine ⟨⟨log (c 0), fun t => ?_⟩, eksp_razpad h, fun t => ?_⟩
  · rw [eksp_razpad h t, log_mul (hc 0).ne' (Real.exp_ne_zero _), log_exp]; ring
  · rw [eksp_razpad h t, div_eq_mul_inv, mul_right_inj' (hc 0).ne', ← Real.exp_log (show (0 : ℝ) < 2⁻¹ by norm_num),
      Real.exp_eq_exp, log_inv, eq_div_iff hk.ne']
    constructor <;> intro h <;> linarith

example := kinetika_prvega_reda (k := 1) one_pos (c := fun t => exp (-1 * t)) (fun t => Real.exp_pos _)
  (fun t => (((hasDerivAt_id' t).const_mul (-1)).exp).congr_deriv (by ring))

/-- Razcep 1/((a − x)(b − x)) za a ≠ b.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kinetika-razcep
besedilo: »S parcialnimi ulomki $\frac{1}{(a - x)(b - x)} = \frac{1}{b - a}\left(\frac{1}{a - x} - \frac{1}{b - x}\right)$« -/
theorem kinetika_razcep {a b x : ℝ} (hab : a ≠ b) (ha : x ≠ a) (hb : x ≠ b) :
    1 / ((a - x) * (b - x)) = 1 / (b - a) * (1 / (a - x) - 1 / (b - x)) := by
  have h1 : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
  have h2 : a - x ≠ 0 := sub_ne_zero.mpr ha.symm
  have h3 : b - x ≠ 0 := sub_ne_zero.mpr hb.symm
  field_simp
  ring

example := kinetika_razcep (a := 1) (b := 2) (x := 0) (by norm_num) (by norm_num) (by norm_num)

/-- dp/dT = (H/(R T²)) p za T > 0, p > 0 ⟹ ln p = −H/(RT) + C (H konstantna).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#clausius-clapeyron
besedilo: »$\int \frac{dp}{p} = \frac{\Delta H_{\mathrm{izp}}}{R}\int \frac{dT}{T^2}$, torej $\ln p = -\frac{\Delta H_{\mathrm{izp}}}{RT} + C$.« -/
theorem clausius_clapeyron {H R : ℝ} (hR : R ≠ 0) {p : ℝ → ℝ} (hp : ∀ T, 0 < T → 0 < p T)
    (h : ∀ T, 0 < T → HasDerivAt p (H * p T / (R * T ^ 2)) T) :
    NI (Ioi 0) (fun T => H / R * (1 / T ^ 2)) (fun T => -(H / (R * T))) ∧
      ∃ C : ℝ, ∀ T ∈ Ioi (0 : ℝ), log (p T) = -(H / (R * T)) + C := by
  have h1 : NI (Ioi 0) (fun T => H / R * (1 / T ^ 2)) (fun T => -(H / (R * T))) := by
    refine niA ordConnected_Ioi fun T hT => ?_
    have hT' : T ≠ 0 := ne_of_gt hT
    have h2 := (hasDerivAt_inv hT').const_mul (-(H / R))
    exact (h2.congr_deriv (by ring)).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun y => by simp only [div_eq_mul_inv, mul_inv]; ring)
  refine ⟨h1, (h1 _).mp fun T hT => ?_⟩
  have := (hp T hT).ne'
  have hT' : T ≠ 0 := ne_of_gt hT
  exact ((h T hT).log this).hasDerivWithinAt.congr_deriv (by field_simp)

example := clausius_clapeyron (H := 1) (R := 1) one_ne_zero (p := fun T => exp (-(1 / T))) (fun T _ => exp_pos _)
  (fun T hT => by
    have h := (((hasDerivAt_inv hT.ne').neg).exp)
    simp only [one_div]
    exact h.congr_deriv (by simp; ring))

/-- Razcep K/(N(K − N)) = 1/N + 1/(K − N).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#logisticna-razcep
besedilo: »integral $\int \frac{K\, dN}{N(K - N)}$ razcepimo na $\frac{1}{N} + \frac{1}{K - N}$.« -/
theorem logisticna_razcep {N K : ℝ} (hN : N ≠ 0) (hK : N ≠ K) : K / (N * (K - N)) = 1 / N + 1 / (K - N) := by
  have : K - N ≠ 0 := sub_ne_zero.mpr hK.symm
  field_simp
  ring

example := logisticna_razcep (N := 1) (K := 2) (by norm_num) (by norm_num)

/-- pomozno -/
theorem x21 {x : ℝ} (h1 : x ≠ 1) (h2 : x ≠ -1) : x - 1 ≠ 0 ∧ x + 1 ≠ 0 ∧ x ^ 2 - 1 ≠ 0 := by
  have a : x - 1 ≠ 0 := sub_ne_zero.mpr h1
  have b : x + 1 ≠ 0 := fun h => h2 (by linarith)
  exact ⟨a, b, by rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring]; exact mul_ne_zero a b⟩

/-- Korak za korakom 2: deljenje (x ≠ ±1).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#korak-deljenje
besedilo: »**Deljenje.** $x^3 + 2x = x(x^2 - 1) + 3x$, torej $\frac{x^3 + 2x}{x^2 - 1} = x + \frac{3x}{x^2 - 1}$.« -/
theorem korak_deljenje : (∀ x : ℝ, x ^ 3 + 2 * x = x * (x ^ 2 - 1) + 3 * x) ∧
    ∀ x : ℝ, x ≠ 1 → x ≠ -1 → (x ^ 3 + 2 * x) / (x ^ 2 - 1) = x + 3 * x / (x ^ 2 - 1) := by
  refine ⟨fun x => by ring, fun x h1 h2 => ?_⟩
  have := (x21 h1 h2).2.2
  field_simp
  ring

example := korak_deljenje.2 0 (by norm_num) (by norm_num)

/-- Korak za korakom 3: razcep imenovalca.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#korak-razcep
besedilo: »$x^2 - 1 = (x - 1)(x + 1)$.« -/
theorem korak_razcep (x : ℝ) : x ^ 2 - 1 = (x - 1) * (x + 1) := by ring

/-- Korak za korakom 4: A = B = 3/2 (edina rešitev).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#korak-parcialni
besedilo: »**Parcialni ulomki.** $3x = A(x + 1) + B(x - 1)$. Za $x = 1$: $3 = 2A$, $A = \frac{3}{2}$. Za $x = -1$: $-3 = -2B$, $B = \frac{3}{2}$.« -/
theorem korak_parcialni (A B : ℝ) :
    ((∀ x : ℝ, 3 * x = A * (x + 1) + B * (x - 1)) ↔ A = 3 / 2 ∧ B = 3 / 2) ∧
    (3 * (1 : ℝ) = A * (1 + 1) + B * (1 - 1) ↔ 3 = 2 * A) ∧ (3 = 2 * A ↔ A = 3 / 2) ∧
    (3 * (-1 : ℝ) = A * (-1 + 1) + B * (-1 - 1) ↔ -3 = -2 * B) ∧ (-3 = -2 * B ↔ B = 3 / 2) := by
  refine ⟨⟨fun h => ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · have h1 := h 1
    have h2 := h (-1)
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩ x; ring
  all_goals constructor <;> intro h <;> linarith

/-- pomozno -/
theorem k5 (x : ℝ) (h1 : x ≠ 1) (h2 : x ≠ -1) :
    HasDerivAt (fun x => x ^ 2 / 2 + 3 / 2 * log |x ^ 2 - 1|) (x + 3 / 2 * (2 * x / (x ^ 2 - 1))) x := by
  simp only [log_abs]
  have h := (((hasDerivAt_pow 2 x).sub_const 1).log (x21 h1 h2).2.2).const_mul (3 / 2)
  exact ((primer2_u_dv.2 x).fun_add h).congr_deriv (by norm_num)

/-- pomozno -/
theorem k6 (x : ℝ) (h1 : x ≠ 1) (h2 : x ≠ -1) :
    3 / 2 * (log |x - 1| + log |x + 1|) = 3 / 2 * log |x ^ 2 - 1| := by
  have := x21 h1 h2
  rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring, abs_mul,
    log_mul (abs_ne_zero.mpr this.1) (abs_ne_zero.mpr this.2.1)]

/-- Korak za korakom 5: na intervalu brez ±1 je to integral začetne funkcije.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#korak-integriranje
besedilo: »**Integriranje.** $\int x\, dx + \frac{3}{2}\int \frac{dx}{x - 1} + \frac{3}{2}\int \frac{dx}{x + 1} = \frac{x^2}{2} + \frac{3}{2}\ln|x - 1| + \frac{3}{2}\ln|x + 1| + C$.« -/
theorem korak_integriranje {I : Set ℝ} (hI : I.OrdConnected) (h1 : 1 ∉ I) (h2 : -1 ∉ I) :
    NI I (fun x => x + 3 / 2 * (1 / (x - 1)) + 3 / 2 * (1 / (x + 1)))
      (fun x => x ^ 2 / 2 + 3 / 2 * log |x - 1| + 3 / 2 * log |x + 1|) ∧
    NI I (fun x => (x ^ 3 + 2 * x) / (x ^ 2 - 1)) (fun x => x ^ 2 / 2 + 3 / 2 * log |x - 1| + 3 / 2 * log |x + 1|) := by
  have hn : ∀ x ∈ I, x ≠ 1 ∧ x ≠ -1 := fun x hx => ⟨fun h => h1 (h ▸ hx), fun h => h2 (h ▸ hx)⟩
  have a : NI I (fun x => x + 3 / 2 * (1 / (x - 1)) + 3 / 2 * (1 / (x + 1)))
      (fun x => x ^ 2 / 2 + 3 / 2 * log |x - 1| + 3 / 2 * log |x + 1|) := by
    simp only [log_abs]
    refine niA hI fun x hx => ?_
    have hx' := x21 (hn x hx).1 (hn x hx).2
    exact ((primer2_u_dv.2 x).fun_add (((hasDerivAt_id' x).sub_const 1).log hx'.1 |>.const_mul (3 / 2))).fun_add
      (((hasDerivAt_id' x).add_const 1).log hx'.2.1 |>.const_mul (3 / 2))
  refine ⟨a, ni hI fun x hx => (((a _).mpr ⟨0, by simp⟩) x hx).congr_deriv ?_⟩
  have hx' := x21 (hn x hx).1 (hn x hx).2
  have e1 := hx'.1
  have e2 := hx'.2.1
  rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring]
  field_simp
  ring

example := korak_integriranje (I := Ioi 1) ordConnected_Ioi (by simp) (by norm_num)

/-- Korak za korakom 6: krajši zapis (x ≠ ±1) in 3x = (3/2)(x² − 1)'.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#korak-krajsi-zapis
besedilo: »**Krajši zapis.** $\frac{3}{2}\left(\ln|x - 1| + \ln|x + 1|\right) = \frac{3}{2}\ln|x^2 - 1|$. Enak rezultat dobimo hitreje z logaritemskim integralom, saj je $3x = \frac{3}{2}(x^2 - 1)'$.« -/
theorem korak_krajsi_zapis : (∀ x : ℝ, x ≠ 1 → x ≠ -1 → 3 / 2 * (log |x - 1| + log |x + 1|) = 3 / 2 * log |x ^ 2 - 1|) ∧
    ∀ x : ℝ, 3 * x = 3 / 2 * deriv (fun x : ℝ => x ^ 2 - 1) x := by
  refine ⟨k6, fun x => ?_⟩
  rw [((hasDerivAt_pow 2 x).sub_const 1).deriv]; norm_num; ring

example := korak_krajsi_zapis.1 0 (by norm_num) (by norm_num)

/-- Korak za korakom 7: preizkus (x ≠ ±1).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#korak-preizkus
besedilo: »**Preizkus.** $\left(\frac{x^2}{2} + \frac{3}{2}\ln|x^2 - 1|\right)' = x + \frac{3}{2}\cdot\frac{2x}{x^2 - 1} = x + \frac{3x}{x^2 - 1}$, kar je integrand iz koraka 2.« -/
theorem korak_preizkus (x : ℝ) (h1 : x ≠ 1) (h2 : x ≠ -1) :
    deriv (fun x => x ^ 2 / 2 + 3 / 2 * log |x ^ 2 - 1|) x = x + 3 / 2 * (2 * x / (x ^ 2 - 1)) ∧
    x + 3 / 2 * (2 * x / (x ^ 2 - 1)) = x + 3 * x / (x ^ 2 - 1) ∧
    x + 3 * x / (x ^ 2 - 1) = (x ^ 3 + 2 * x) / (x ^ 2 - 1) :=
  ⟨(k5 x h1 h2).deriv, by ring, (korak_deljenje.2 x h1 h2).symm⟩

example := korak_preizkus 0 (by norm_num) (by norm_num)

/-- Trditev: F' = G' na intervalu ⟹ G − F konstantna.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#trditev-konstanta
besedilo: »**Trditev.** Če je $F' = G'$ na intervalu $I$, je $G - F$ konstantna na $I$.« -/
theorem trditev_konstanta {I : Set ℝ} (hI : I.OrdConnected) {F G F' G' : ℝ → ℝ} (hF : Prim I F' F) (hG : Prim I G' G)
    (h : ∀ x ∈ I, F' x = G' x) : ∃ C : ℝ, ∀ x ∈ I, G x - F x = C := by
  obtain ⟨C, hC⟩ := izrek_konstanta hI hF fun x hx => (hG x hx).congr_deriv (h x hx).symm
  exact ⟨C, fun x hx => by rw [hC x hx]; ring⟩

example := trditev_konstanta (I := univ) (F' := cos) (G' := cos) (F := sin) (G := fun x => sin x + 2) ordConnected_univ
  (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (fun x _ => ((hasDerivAt_sin x).add_const 2).hasDerivWithinAt) (fun _ _ => rfl)

/-- Dokaz: za x₁ < x₂ je H(x₂) − H(x₁) = H'(ξ)(x₂ − x₁) = 0, torej H(x₁) = H(x₂).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#trditev-konstanta-dokaz
besedilo: »*Dokaz.* Naj bo $H = G - F$, torej $H' = 0$ na $I$. Za poljubna $x_1 < x_2$ iz $I$ po Lagrangeovem izreku obstaja $\xi \in (x_1, x_2)$ s $H(x_2) - H(x_1) = H'(\xi)(x_2 - x_1) = 0$. Torej je $H(x_1) = H(x_2)$. $\square$« -/
theorem trditev_konstanta_dokaz {I : Set ℝ} (hI : I.OrdConnected) {F G H H' : ℝ → ℝ} (hH : ∀ x, H x = G x - F x)
    (hd : Prim I H' H) (h0 : ∀ x ∈ I, H' x = 0) : ∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ →
      (∃ ξ ∈ Ioo x₁ x₂, H x₂ - H x₁ = H' ξ * (x₂ - x₁) ∧ H' ξ * (x₂ - x₁) = 0) ∧ H x₁ = H x₂ ∧
        G x₁ - F x₁ = G x₂ - F x₂ := by
  intro a ha b hb hab
  obtain ⟨ξ, hξ, he⟩ := lagrange hI hd ha hb hab
  have h1 := h0 ξ (hI.out ha hb (Ioo_subset_Icc_self hξ))
  have h2 : H a = H b := by rw [h1, zero_mul] at he; linarith
  exact ⟨⟨ξ, hξ, he, by rw [h1, zero_mul]⟩, h2, by rw [← hH, ← hH, h2]⟩

example := trditev_konstanta_dokaz (I := univ) (F := sin) (G := fun x => sin x + 2) (H := fun x => sin x + 2 - sin x)
  (H' := fun x => cos x - cos x) ordConnected_univ (fun _ => rfl)
  (fun x _ => (((hasDerivAt_sin x).add_const 2).fun_sub (hasDerivAt_sin x)).hasDerivWithinAt) (fun _ _ => sub_self _)
  0 (mem_univ _) 1 (mem_univ _) one_pos

/-- ln|x| in ln|x| + sgn x imata na ℝ ∖ {0} odvod 1/x, razlika ni konstantna.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#protiprimer-predznak
besedilo: »Funkciji $\ln|x|$ in $\ln|x| + \operatorname{sgn}(x)$ imata obe odvod $\frac{1}{x}$ na $\mathbb{R} \setminus \{0\}$, a njuna razlika ni konstantna.« -/
theorem protiprimer_predznak : Prim {0}ᶜ (fun x => 1 / x) (fun x => log |x|) ∧
    Prim {0}ᶜ (fun x => 1 / x) (fun x => log |x| + Real.sign x) ∧
    ¬ ∃ C : ℝ, ∀ x ∈ ({0}ᶜ : Set ℝ), (log |x| + Real.sign x) - log |x| = C := by
  have h1 : ∀ x : ℝ, x ≠ 0 → HasDerivAt (fun x => log |x|) (1 / x) x := fun x hx => by
    simp only [log_abs]; exact (hasDerivAt_log hx).congr_deriv (one_div x).symm
  refine ⟨fun x hx => (h1 x hx).hasDerivWithinAt, fun x hx => HasDerivAt.hasDerivWithinAt ?_, ?_⟩
  · rcases lt_or_gt_of_ne (show x ≠ 0 from hx) with h | h
    · refine ((h1 x hx).add_const (-1)).congr_of_eventuallyEq ?_
      filter_upwards [Iio_mem_nhds h] with y hy
      rw [Real.sign_of_neg hy]
    · refine ((h1 x hx).add_const 1).congr_of_eventuallyEq ?_
      filter_upwards [Ioi_mem_nhds h] with y hy
      rw [Real.sign_of_pos hy]
  · rintro ⟨C, hC⟩
    have a := hC 1 (by simp)
    have b := hC (-1) (by simp)
    rw [Real.sign_of_pos one_pos] at a
    rw [Real.sign_of_neg (by norm_num)] at b
    linarith

/-- Substitucija: d/dx F(g(x)) = f(g(x)) g'(x).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#utemeljitev-substitucije
besedilo: »Naj bo $F' = f$. Po verižnem pravilu je $\frac{d}{dx} F(g(x)) = f(g(x))\, g'(x)$, torej je $F(g(x))$ primitivna funkcija integranda na levi.« -/
theorem utemeljitev_substitucije {I J : Set ℝ} {f F g g' : ℝ → ℝ} (hF : Prim J f F) (hg : Prim I g' g)
    (hgJ : MapsTo g I J) : (∀ x ∈ I, HasDerivWithinAt (fun x => F (g x)) (f (g x) * g' x) I x) ∧
      Prim I (fun x => f (g x) * g' x) (fun x => F (g x)) := ⟨veriga hF hg hgJ, veriga hF hg hgJ⟩

example := utemeljitev_substitucije (I := univ) (J := univ) (f := exp) (F := exp) (g := sin) (g' := cos)
  (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (fun x _ => (hasDerivAt_sin x).hasDerivWithinAt)
  (mapsTo_univ _ _)

/-- Vsaka zvezna funkcija na intervalu ima primitivno funkcijo ∫ₐˣ f(t) dt (a ∈ I).
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#obstoj-primitivne
besedilo: »Po osnovnem izreku analize ima vsaka zvezna funkcija na intervalu primitivno funkcijo, na primer $F(x) = \int_a^x f(t)\, dt$.« -/
theorem obstoj_primitivne {I : Set ℝ} (hI : I.OrdConnected) {f : ℝ → ℝ} (hf : ContinuousOn f I) :
    (∃ F, Prim I f F) ∧ ∀ a ∈ I, Prim I f (fun x => ∫ t in a..x, f t) := by
  refine ⟨?_, fun a ha => prim_integral hI hf ha⟩
  rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨0, fun x hx => hx.elim⟩
  · exact ⟨_, prim_integral hI hf ha⟩

example := (obstoj_primitivne (I := Icc 0 1) ordConnected_Icc (f := cos) continuous_cos.continuousOn).2 0 (by simp)

/-! ## Preveri se -/

/-- Preveri se 1: (⅓ sin 3x)' = cos 3x.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kviz-cos
besedilo: »Pri linearnem argumentu delimo s koeficientom: $\left(\frac{1}{3}\sin 3x\right)' = \cos 3x$.« -/
theorem kviz_cos (x : ℝ) : deriv (fun x => 1 / 3 * sin (3 * x)) x = cos (3 * x) :=
  ((((hasDerivAt_id' x).const_mul 3).sin.const_mul (1 / 3)).congr_deriv (by ring)).deriv

/-- Preveri se 2: ∫ 2x/(x² + 5) dx = ln|x² + 5| + C = ln(x² + 5) + C, x² + 5 > 0.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kviz-log
besedilo: »Števec je odvod imenovalca, zato je integral $\ln|x^2 + 5| + C$; absolutno vrednost lahko izpustimo, ker je $x^2 + 5 > 0$.« -/
theorem kviz_log : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 + 5) (2 * x) x) ∧
    NI univ (fun x => 2 * x / (x ^ 2 + 5)) (fun x => log |x ^ 2 + 5|) ∧
    (∀ x : ℝ, log |x ^ 2 + 5| = log (x ^ 2 + 5)) ∧ ∀ x : ℝ, 0 < x ^ 2 + 5 := by
  have h : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 + 5) (2 * x) x := fun x => by
    simpa using (hasDerivAt_pow 2 x).add_const 5
  exact ⟨h, log_int ordConnected_univ (fun x _ => (h x).hasDerivWithinAt) (fun x _ => by positivity),
    fun x => log_abs _, fun x => by positivity⟩

/-- Preveri se 2: odvod 1/(x² + 5) je −2x/(x² + 5)², kar ni integrand.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kviz-log-napacno
besedilo: »Odvod te funkcije je $-\frac{2x}{(x^2 + 5)^2}$, ne integrand.« -/
theorem kviz_log_napacno : (∀ x : ℝ, deriv (fun x : ℝ => 1 / (x ^ 2 + 5)) x = -(2 * x / (x ^ 2 + 5) ^ 2)) ∧
    ∃ x : ℝ, -(2 * x / (x ^ 2 + 5) ^ 2) ≠ 2 * x / (x ^ 2 + 5) := by
  refine ⟨fun x => ?_, 1, by norm_num⟩
  simp only [one_div]
  exact (((kviz_log.1 x).fun_inv (by positivity)).congr_deriv (by ring)).deriv

/-- Preveri se 3: ∫ x eˣ = x eˣ − ∫ eˣ = x eˣ − eˣ + C, preizkus.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kviz-x-e
besedilo: »Po delih z $u = x$, $dv = e^x\, dx$: $x e^x - \int e^x\, dx = x e^x - e^x + C$. Preizkus: $((x - 1)e^x)' = e^x + (x - 1)e^x = x e^x$.« -/
theorem kviz_x_e : (∀ V, Prim univ exp V → NI univ (fun x => x * exp x) (fun x => x * exp x - V x)) ∧
    NI univ (fun x => x * exp x) (fun x => x * exp x - exp x) ∧
    ∀ x : ℝ, deriv (fun x => (x - 1) * exp x) x = exp x + (x - 1) * exp x ∧ exp x + (x - 1) * exp x = x * exp x := by
  have key : ∀ V, Prim univ exp V → NI univ (fun x => x * exp x) (fun x => x * exp x - V x) := fun V hV =>
    ni ordConnected_univ fun x hx => ((((hasDerivAt_id' x).fun_mul (Real.hasDerivAt_exp x)).hasDerivWithinAt).fun_sub
      (hV x hx)).congr_deriv (by ring)
  refine ⟨key, key exp fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt, fun x => ⟨?_, by ring⟩⟩
  exact (((((hasDerivAt_id' x).sub_const 1)).fun_mul (Real.hasDerivAt_exp x)).congr_deriv (by ring)).deriv

example := kviz_x_e.1 exp (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt)

/-- Preveri se 4: 1/(x(x + 1)) = 1/x − 1/(x + 1) in ∫ = ln|x| − ln|x + 1| + C na intervalu brez 0 in −1.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kviz-parcialni
besedilo: »Parcialni ulomki: $\frac{1}{x(x + 1)} = \frac{1}{x} - \frac{1}{x + 1}$. Vsak člen da en logaritem.« -/
theorem kviz_parcialni : (∀ x : ℝ, x ≠ 0 → x ≠ -1 → 1 / (x * (x + 1)) = 1 / x - 1 / (x + 1)) ∧
    ∀ I : Set ℝ, I.OrdConnected → 0 ∉ I → -1 ∉ I →
      NI I (fun x => 1 / (x * (x + 1))) (fun x => log |x| - log |x + 1|) := by
  have e : ∀ x : ℝ, x ≠ 0 → x ≠ -1 → 1 / (x * (x + 1)) = 1 / x - 1 / (x + 1) := fun x h0 h1 => by
    have : x + 1 ≠ 0 := fun h => h1 (by linarith)
    field_simp
    ring
  refine ⟨e, fun I hI h0 h1 => ?_⟩
  simp only [log_abs]
  refine niA hI fun x hx => ?_
  have a : x ≠ 0 := fun h => h0 (h ▸ hx)
  have b : x ≠ -1 := fun h => h1 (h ▸ hx)
  exact ((hasDerivAt_log a).fun_sub (((hasDerivAt_id' x).add_const 1).log fun h => b (by linarith))).congr_deriv
    (by rw [e x a b, one_div x])

example := kviz_parcialni.1 1 (by norm_num) (by norm_num)
example := kviz_parcialni.2 (Ioi 0) ordConnected_Ioi (by simp) (by norm_num)

/-! ## Dopolnitve -/

/-- Rezultati tipičnih primerov integracije po delih: x eˣ, x sin x, ln x (x > 0) in arctan x.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#tipicni-primeri
besedilo: »Tipični primeri: $\int x e^x\, dx$ ($u = x$), $\int x \sin x\, dx$ ($u = x$), $\int \ln x\, dx$ ($u = \ln x$, $dv = dx$), $\int \arctan x\, dx$ ($u = \arctan x$).« -/
theorem tipicni_primeri : NI univ (fun x => x * exp x) (fun x => (x - 1) * exp x) ∧
    NI univ (fun x => x * sin x) (fun x => sin x - x * cos x) ∧ NI (Ioi 0) log (fun x => x * log x - x) ∧
    NI univ arctan (fun x => x * arctan x - 1 / 2 * log (1 + x ^ 2)) := by
  refine ⟨i1, niU fun x => ?_, niA ordConnected_Ioi fun x hx => xlogx x hx, niU fun x => ?_⟩
  · exact ((hasDerivAt_sin x).fun_sub ((hasDerivAt_id' x).fun_mul (hasDerivAt_cos x))).congr_deriv (by ring)
  · have h : (1 : ℝ) + x ^ 2 ≠ 0 := by positivity
    have h1 := (((hasDerivAt_pow 2 x).const_add 1).log h).const_mul (1 / 2)
    exact (((hasDerivAt_id' x).fun_mul (hasDerivAt_arctan x)).fun_sub h1).congr_deriv (by norm_num; field_simp; ring)

/-- Če je x' = k(a − x)(b − x) za t ≥ 0, x(0) = 0 in x < a, x < b (a, b > 0, a ≠ b), velja integrirani zakon.
trditev: UNI-ULFKKT-MAT/nedoloceni-integral#kinetika-integrirani-zakon
besedilo: »in pogojem $x(0) = 0$ dobimo integrirani zakon $kt = \frac{1}{b - a}\ln\frac{a(b - x)}{b(a - x)}$« -/
theorem kinetika_integrirani_zakon {a b k : ℝ} {x : ℝ → ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) (h0 : x 0 = 0)
    (hx : ∀ t ∈ Ici (0 : ℝ), x t < a ∧ x t < b)
    (h : ∀ t ∈ Ici (0 : ℝ), HasDerivWithinAt x (k * (a - x t) * (b - x t)) (Ici 0) t) :
    ∀ t ∈ Ici (0 : ℝ), k * t = 1 / (b - a) * log (a * (b - x t) / (b * (a - x t))) := by
  have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
  have hH : Prim (Ici 0) (fun _ => 0) (fun t => 1 / (b - a) * (log (b - x t) - log (a - x t)) - k * t) := fun t ht => by
    have h1 : a - x t ≠ 0 := (sub_pos.mpr (hx t ht).1).ne'
    have h2 : b - x t ≠ 0 := (sub_pos.mpr (hx t ht).2).ne'
    refine (((((h t ht).const_sub b).log h2).fun_sub (((h t ht).const_sub a).log h1)).const_mul (1 / (b - a))).fun_sub
      ((hasDerivAt_id' t).const_mul k).hasDerivWithinAt |>.congr_deriv ?_
    field_simp
    ring
  intro t ht
  have e := konst ordConnected_Ici hH ht (show (0 : ℝ) ∈ Ici 0 from le_rfl)
  simp only [h0, sub_zero, mul_zero] at e
  have h1 : a - x t ≠ 0 := (sub_pos.mpr (hx t ht).1).ne'
  have h2 : b - x t ≠ 0 := (sub_pos.mpr (hx t ht).2).ne'
  rw [log_div (mul_ne_zero ha.ne' h2) (mul_ne_zero hb.ne' h1), log_mul ha.ne' h2, log_mul hb.ne' h1]
  linear_combination -e

example := kinetika_integrirani_zakon (a := 1) (b := 2) (k := 1) (x := fun t => 2 * (exp t - 1) / (2 * exp t - 1)) one_pos two_pos
  (by norm_num) (by simp) (fun t ht => by
    have h1 : 1 ≤ exp t := one_le_exp ht
    have h2 : 0 < 2 * exp t - 1 := by linarith
    constructor <;> rw [div_lt_iff₀ h2] <;> linarith) (fun t ht => by
    have h1 : 1 ≤ exp t := one_le_exp ht
    have h2 : 2 * exp t - 1 ≠ 0 := by linarith
    refine ((((Real.hasDerivAt_exp t).sub_const 1).const_mul 2).fun_div (((Real.hasDerivAt_exp t).const_mul 2).sub_const 1)
      h2).hasDerivWithinAt.congr_deriv ?_
    field_simp
    ring)

end Evklid.Lekcije.UNI_ULFKKT_MAT.NedoloceniIntegral
