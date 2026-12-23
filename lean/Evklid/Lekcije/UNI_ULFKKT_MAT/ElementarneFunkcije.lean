/-
vir: content/lessons/UNI-ULFKKT-MAT/elementarne-funkcije.md
sha256: 736abd9bc2bd5498cd13c7c386e90087f7f58d2e2a896db4a482deeda44f1ea3
Model: funkcija je preslikava `f : A → B` ali `f : ℝ → ℝ` z območjem `D : Set ℝ`; `graf f D` je množica točk (x, f x), x ∈ D. Inverz je funkcija g z
g(f x) = x in f(g y) = y. Logaritem log_a x je `Real.logb a x`, ln `Real.log`, arcsin, arccos, arctan, sh, ch so Mathlibove funkcije (sh in ch sta
preverjeni z eksponentno formulo). Potenca a^{p/q} je pozitivni q-ti koren iz a^p
(dokazano v `natancno_potenca`). Odstotki so ulomki, enote (min, mol/L, mV, K) so izpuščene, približki so dokazani z mejami.
Ni v Leanu: opisi risb in asimptot, racionalne funkcije s poli in luknjami (razen dokazanih primerov), obstoj a^x iz polnosti
realnih števil (dokazana je limita po racionalnih eksponentih), opisna definicija razreda elementarnih funkcij, nastavitve merilnikov (pH-meter, Nernstova enačba), izpitni cilji in napotki.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.ElementarneFunkcije

open Real

/-- Graf funkcije f na območju D. -/
def graf (f : ℝ → ℝ) (D : Set ℝ) : Set (ℝ × ℝ) := {p | p.1 ∈ D ∧ p.2 = f p.1}

/-- pomozno -/
theorem lg1 {b x : ℝ} {p q : ℕ} (hb : 1 < b) (hx : 0 < x) (hq : 0 < q) (h : b ^ p < x ^ q) : (p : ℝ) / q < logb b x := by
  rw [div_lt_iff₀ (by exact_mod_cast hq), mul_comm, ← logb_pow, lt_logb_iff_rpow_lt hb (by positivity), rpow_natCast]; exact h

/-- pomozno -/
theorem lg2 {b x : ℝ} {p q : ℕ} (hb : 1 < b) (hx : 0 < x) (hq : 0 < q) (h : x ^ q < b ^ p) : logb b x < (p : ℝ) / q := by
  rw [lt_div_iff₀ (by exact_mod_cast hq), mul_comm, ← logb_pow, logb_lt_iff_lt_rpow hb (by positivity), rpow_natCast]; exact h

/-- Meje za ln x iz potenc števila 2.
pomozno -/
theorem ln1 {x : ℝ} {p q : ℕ} (_hx : 0 < x) (h : 2 ^ p < x ^ q) : p * log 2 < q * log x := by
  rw [← log_pow, ← log_pow]; exact log_lt_log (by positivity) h

/-- pomozno -/
theorem ln2 {x : ℝ} {p q : ℕ} (hx : 0 < x) (h : x ^ q < 2 ^ p) : q * log x < p * log 2 := by
  rw [← log_pow, ← log_pow]; exact log_lt_log (by positivity) h

/-- pomozno -/
theorem l2 : 0.693147 < log 2 ∧ log 2 < 0.693148 := ⟨by linarith [log_two_gt_d9], by linarith [log_two_lt_d9]⟩

/-- Sedem sten: 2⁻ⁿ < 1/100 natanko za n ≥ 7; log₂ 100 ≈ 6,64.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#uvod-stene
besedilo: »S poskušanjem najdeš $2^{-6} \approx 1{,}6\,\%$ in $2^{-7} \approx 0{,}78\,\%$, torej sedem sten. Obratno vprašanje, koliko sten ustreza dani moči, pa reši šele inverz eksponentne funkcije, logaritem: $\log_2 100 \approx 6{,}64$« -/
theorem uvod_stene : |(2 : ℝ)⁻¹ ^ 6 - 0.016| < 0.0005 ∧ |(2 : ℝ)⁻¹ ^ 7 - 0.0078| < 0.00005 ∧ (∀ n : ℕ, (2 : ℝ)⁻¹ ^ n < 0.01 ↔ 7 ≤ n) ∧
    |logb 2 100 - 6.64| < 0.005 := by
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], fun n => ⟨fun h => ?_, fun h => ?_⟩, ?_⟩
  · by_contra hc
    have := pow_le_pow_of_le_one (show (0 : ℝ) ≤ 2⁻¹ by norm_num) (by norm_num) (show n ≤ 6 by omega)
    norm_num at this h; linarith
  · have := pow_le_pow_of_le_one (show (0 : ℝ) ≤ 2⁻¹ by norm_num) (by norm_num) h
    norm_num at this ⊢; linarith
  · have h1 := lg1 (b := 2) (x := 25) (p := 51) (q := 11) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have h2 := lg2 (b := 2) (x := 25) (p := 209) (q := 45) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have h3 : logb 2 100 = 2 + logb 2 25 := by
      rw [show (100 : ℝ) = 2 ^ 2 * 25 by norm_num, logb_mul (by norm_num) (by norm_num), logb_pow, logb_self_eq_one one_lt_two]; norm_num
    rw [h3]
    norm_num at h1 h2
    rw [abs_lt]; constructor <;> linarith

/-! ## Funkcija in njene lastnosti -/

/-- Funkcija vsakemu x priredi natanko eno vrednost; zaloga vrednosti je množica vseh vrednosti.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#funkcija
besedilo: »Funkcija $f\colon A \to B$ je predpis, ki vsakemu elementu $x \in A$ priredi natanko en element $f(x) \in B$. Množica $A$ je **definicijsko območje** $D_f$, množica vseh dejanskih vrednosti $f(A) = \{f(x) : x \in A\}$ pa **zaloga vrednosti** $Z_f$.« -/
theorem funkcija {A B : Type} (f : A → B) : (∀ x, ∃! y, y = f x) ∧ Set.range f = {y | ∃ x, f x = y} :=
  ⟨fun x => ⟨f x, rfl, fun _ h => h⟩, rfl⟩

/-- Navpična premica seka graf največ enkrat.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#graf-funkcije
besedilo: »**Graf** funkcije je množica točk $\{(x, f(x)) : x \in D_f\}$ v ravnini. Navpična premica seka graf funkcije največ enkrat.« -/
theorem graf_funkcije (f : ℝ → ℝ) (D : Set ℝ) : graf f D = {p | ∃ x ∈ D, p = (x, f x)} ∧
    ∀ a : ℝ, {p ∈ graf f D | p.1 = a}.Subsingleton := by
  refine ⟨?_, ?_⟩
  · ext ⟨x, y⟩
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨x, h1, Prod.ext rfl h2⟩
    · rintro ⟨z, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
      exact ⟨h1, rfl⟩
  · rintro a ⟨x, y⟩ ⟨⟨_, h1⟩, h2⟩ ⟨x', y'⟩ ⟨⟨_, h3⟩, h4⟩
    simp only at h1 h2 h3 h4
    rw [h1, h3, h2, h4]

/-- Injektivnost; vodoravna premica.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#injektivnost
besedilo: »**Injektivnost:** $f\colon A \to B$ je injektivna, če za vse $x_1, x_2 \in A$ iz $x_1 \neq x_2$ sledi $f(x_1) \neq f(x_2)$. Vsaka vodoravna premica seka graf največ enkrat.« -/
theorem injektivnost {A B : Type} (f : A → B) (g : ℝ → ℝ) (D : Set ℝ) :
    (Function.Injective f ↔ ∀ x₁ x₂, x₁ ≠ x₂ → f x₁ ≠ f x₂) ∧
    (Set.InjOn g D ↔ ∀ b : ℝ, {p ∈ graf g D | p.2 = b}.Subsingleton) := by
  refine ⟨⟨fun h x₁ x₂ hx e => hx (h e), fun h x₁ x₂ e => by by_contra hc; exact h x₁ x₂ hc e⟩, ⟨?_, fun h x hx y hy e => ?_⟩⟩
  · rintro h b ⟨x, y⟩ ⟨⟨h0, h1⟩, h2⟩ ⟨x', y'⟩ ⟨⟨h0', h3⟩, h4⟩
    simp only at h0 h0' h1 h2 h3 h4
    have := h h0 h0' (by rw [← h1, ← h3, h2, h4])
    rw [h2, h4, this]
  · have := h (g y) (show (x, g x) ∈ _ from ⟨⟨hx, rfl⟩, e⟩) (show (y, g y) ∈ _ from ⟨⟨hy, rfl⟩, rfl⟩)
    exact (Prod.mk.inj this).1

example := (injektivnost id id Set.univ).1.mp Function.injective_id 0 1 zero_ne_one

/-- Surjektivnost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#surjektivnost
besedilo: »**Surjektivnost:** $Z_f = B$, torej za vsak $y \in B$ obstaja $x \in A$ z $f(x) = y$.« -/
theorem surjektivnost {A B : Type} (f : A → B) : (Function.Surjective f ↔ Set.range f = Set.univ) ∧
    (Set.range f = Set.univ ↔ ∀ y, ∃ x, f x = y) := ⟨Set.range_eq_univ.symm, Set.range_eq_univ⟩

/-- Bijektivnost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#bijektivnost
besedilo: »**Bijektivnost:** funkcija je hkrati injektivna in surjektivna.« -/
theorem bijektivnost {A B : Type} (f : A → B) : Function.Bijective f ↔ Function.Injective f ∧ Function.Surjective f := Iff.rfl

/-- Monotonost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#monotonost
besedilo: »**Monotonost:** naj bo $I \subseteq D_f$ (običajno interval). $f$ je na $I$ **naraščajoča**, če za vse $x_1, x_2 \in I$ iz $x_1 < x_2$ sledi $f(x_1) \le f(x_2)$, in **strogo naraščajoča**, če sledi $f(x_1) < f(x_2)$. Podobno definiramo (strogo) padajočo funkcijo.« -/
theorem monotonost (f : ℝ → ℝ) (I : Set ℝ) : (MonotoneOn f I ↔ ∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → f x₁ ≤ f x₂) ∧
    (StrictMonoOn f I ↔ ∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → f x₁ < f x₂) ∧ (AntitoneOn f I ↔ ∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → f x₂ ≤ f x₁) ∧
    (StrictAntiOn f I ↔ ∀ x₁ ∈ I, ∀ x₂ ∈ I, x₁ < x₂ → f x₂ < f x₁) := by
  refine ⟨⟨fun h a ha b hb hab => h ha hb hab.le, fun h a ha b hb hab => ?_⟩, ⟨fun h a ha b hb hab => h ha hb hab, fun h a ha b hb hab => h a ha b hb hab⟩,
    ⟨fun h a ha b hb hab => h ha hb hab.le, fun h a ha b hb hab => ?_⟩, ⟨fun h a ha b hb hab => h ha hb hab, fun h a ha b hb hab => h a ha b hb hab⟩⟩
  · rcases hab.eq_or_lt with rfl | hl
    · exact le_rfl
    · exact h a ha b hb hl
  · rcases hab.eq_or_lt with rfl | hl
    · exact le_rfl
    · exact h a ha b hb hl

example := (monotonost id Set.univ).2.1.mp fun _ _ _ _ h => h

/-- Sodost in lihost s simetrijo grafa.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#sodost-lihost
besedilo: »**Sodost in lihost:** naj bo $D_f$ simetrično glede na $0$ (iz $x \in D_f$ sledi $-x \in D_f$). Tedaj je $f$ **soda**, če je $f(-x) = f(x)$ za vse $x \in D_f$ (graf je simetričen glede na os $y$), in **liha**, če je $f(-x) = -f(x)$ za vse $x \in D_f$ (graf je simetričen glede na izhodišče).« -/
theorem sodost_lihost (f : ℝ → ℝ) (D : Set ℝ) (hD : ∀ x ∈ D, -x ∈ D) :
    ((∀ x ∈ D, f (-x) = f x) ↔ ∀ x y, (x, y) ∈ graf f D → (-x, y) ∈ graf f D) ∧
    ((∀ x ∈ D, f (-x) = -f x) ↔ ∀ x y, (x, y) ∈ graf f D → (-x, -y) ∈ graf f D) := by
  refine ⟨⟨?_, fun h x hx => ?_⟩, ⟨?_, fun h x hx => ?_⟩⟩
  · rintro h x y ⟨h1, h2⟩; exact ⟨hD x h1, h2.trans (h x h1).symm⟩
  · exact (h x (f x) ⟨hx, rfl⟩).2.symm
  · rintro h x y ⟨h1, h2⟩; exact ⟨hD x h1, (congrArg Neg.neg h2).trans (h x h1).symm⟩
  · exact (h x (f x) ⟨hx, rfl⟩).2.symm

example := sodost_lihost id Set.univ fun _ _ => trivial

/-- Periodičnost na območju D: graf se s premikom za ω preslika vase, vrednosti se ponavljajo tudi za nω (na ℝ je to `Function.Periodic`).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#periodicnost
besedilo: »$f$ je periodična s periodo $\omega > 0$, če za vse $x \in D_f$ velja $x + \omega \in D_f$ in $f(x + \omega) = f(x)$.« -/
theorem periodicnost (f : ℝ → ℝ) (D : Set ℝ) (ω : ℝ) (_hω : ω > 0) :
    ((∀ x ∈ D, x + ω ∈ D ∧ f (x + ω) = f x) ↔ ∀ x y, (x, y) ∈ graf f D → (x + ω, y) ∈ graf f D) ∧
    ((∀ x ∈ D, x + ω ∈ D ∧ f (x + ω) = f x) → ∀ n : ℕ, ∀ x ∈ D, x + n * ω ∈ D ∧ f (x + n * ω) = f x) ∧
    ((∀ x ∈ (Set.univ : Set ℝ), x + ω ∈ (Set.univ : Set ℝ) ∧ f (x + ω) = f x) ↔ Function.Periodic f ω) := by
  refine ⟨⟨fun h x y ⟨a, b⟩ => ⟨(h x a).1, b.trans (h x a).2.symm⟩, fun h x hx => ?_⟩, fun h n x hx => ?_, fun h x => (h x trivial).2, fun h x _ => ⟨trivial, h x⟩⟩
  · obtain ⟨a, b⟩ := h x (f x) ⟨hx, rfl⟩
    exact ⟨a, b.symm⟩
  · induction n with
    | zero => simpa using hx
    | succ n ih =>
      have e : x + ((n + 1 : ℕ) : ℝ) * ω = x + n * ω + ω := by push_cast; ring
      rw [e]; exact ⟨(h _ ih.1).1, (h _ ih.1).2.trans ih.2⟩

example := (periodicnost sin Set.univ (2 * π) (by positivity)).2.2.mpr sin_periodic
example := (periodicnost tan {x | cos x ≠ 0} π pi_pos).2.1 fun x (hx : cos x ≠ 0) =>
  ⟨show cos (x + π) ≠ 0 by rw [cos_add_pi]; exact neg_ne_zero.2 hx, tan_periodic x⟩

/-- Omejenost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#omejenost
besedilo: »**Omejenost:** $f$ je omejena, če obstaja $M$, da je $|f(x)| \le M$ za vse $x \in D_f$.« -/
theorem omejenost (f : ℝ → ℝ) (D : Set ℝ) : (∃ M, ∀ x ∈ D, |f x| ≤ M) ↔ BddAbove (f '' D) ∧ BddBelow (f '' D) := by
  constructor
  · rintro ⟨M, h⟩
    exact ⟨⟨M, by rintro _ ⟨x, hx, rfl⟩; exact (abs_le.mp (h x hx)).2⟩, ⟨-M, by rintro _ ⟨x, hx, rfl⟩; exact (abs_le.mp (h x hx)).1⟩⟩
  · rintro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
    refine ⟨max a (-b), fun x hx => abs_le.mpr ⟨?_, (ha ⟨x, hx, rfl⟩).trans (le_max_left _ _)⟩⟩
    have := hb ⟨x, hx, rfl⟩
    linarith [le_max_right a (-b)]

/-- Premiki in raztegi: točka (x, y) grafa f se preslika v točko novega grafa; 2 sin(3x) + 1 ima periodo 2π/3 in vrednosti [−1, 3].
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#premiki-raztegi
besedilo: »Graf $y = f(x - a)$ je premaknjen za $a$ v desno, graf $y = f(x) + b$ za $b$ navzgor. Graf $y = c \cdot f(x)$ je navpično raztegnjen s faktorjem $c$, graf $y = f(kx)$ pa vodoravno stisnjen s faktorjem $k$ (za $k > 1$). Graf $y = -f(x)$ je zrcaljen čez os $x$, graf $y = f(-x)$ čez os $y$. Tako na primer graf $y = 2\sin(3x) + 1$ dobimo iz sinusoide, ki jo stisnemo na periodo $\frac{2\pi}{3}$, raztegnemo na amplitudo $2$ in dvignemo za $1$.« -/
theorem premiki_raztegi (f : ℝ → ℝ) (a b c k x y : ℝ) (hc : c ≠ 0) (hk : k ≠ 0) :
    ((x, y) ∈ graf f Set.univ ↔ (x + a, y) ∈ graf (fun t => f (t - a)) Set.univ) ∧
    ((x, y) ∈ graf f Set.univ ↔ (x, y + b) ∈ graf (fun t => f t + b) Set.univ) ∧
    ((x, y) ∈ graf f Set.univ ↔ (x, c * y) ∈ graf (fun t => c * f t) Set.univ) ∧
    ((x, y) ∈ graf f Set.univ ↔ (x / k, y) ∈ graf (fun t => f (k * t)) Set.univ) ∧
    ((x, y) ∈ graf f Set.univ ↔ (x, -y) ∈ graf (fun t => -f t) Set.univ) ∧
    ((x, y) ∈ graf f Set.univ ↔ (-x, y) ∈ graf (fun t => f (-t)) Set.univ) ∧
    Function.Periodic (fun t => 2 * sin (3 * t) + 1) (2 * π / 3) ∧ Set.range (fun t => 2 * sin (3 * t) + 1) = Set.Icc (-1) 3 := by
  have e : k * (x / k) = x := by field_simp
  refine ⟨by simp [graf], by simp [graf], by simp [graf, hc], by simp [graf, e], by simp [graf], by simp [graf], fun t => ?_, ?_⟩
  · simp only
    rw [show 3 * (t + 2 * π / 3) = 3 * t + 2 * π by ring, sin_add_two_pi]
  · ext y
    constructor
    · rintro ⟨t, rfl⟩
      simp only
      exact ⟨by linarith [neg_one_le_sin (3 * t)], by linarith [sin_le_one (3 * t)]⟩
    · rintro ⟨h1, h2⟩
      refine ⟨arcsin ((y - 1) / 2) / 3, ?_⟩
      simp only
      rw [mul_div_cancel₀ _ (by norm_num), sin_arcsin (by linarith) (by linarith)]; ring

example := premiki_raztegi id 1 1 1 1 0 0 one_ne_zero one_ne_zero

/-- Kompozitum ni komutativen.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#kompozitum
besedilo: »**3. Kompozitum in inverzna funkcija.** **Kompozitum** funkcij je $(g \circ f)(x) = g(f(x))$: najprej deluje $f$, nato $g$. Na primer za $f(x) = x^2 + 1$ in $g(x) = \ln x$ je $(g \circ f)(x) = \ln(x^2 + 1)$. Kompozitum ni komutativen: $(f \circ g)(x) = (\ln x)^2 + 1$ je druga funkcija.« -/
theorem kompozitum : (∀ (f g : ℝ → ℝ) (x : ℝ), (g ∘ f) x = g (f x)) ∧
    (∀ x : ℝ, (log ∘ fun x => x ^ 2 + 1) x = log (x ^ 2 + 1)) ∧ (∀ x : ℝ, ((fun x => x ^ 2 + 1) ∘ log) x = log x ^ 2 + 1) ∧
    (log ∘ fun x => x ^ 2 + 1) ≠ (fun x => x ^ 2 + 1) ∘ log := by
  refine ⟨fun _ _ _ => rfl, fun _ => rfl, fun _ => rfl, fun h => ?_⟩
  have := congrFun h 1
  norm_num at this
  linarith [l2.2]

/-- Inverz obstaja natanko za bijektivno funkcijo.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#inverz-bijektivnost
besedilo: »Funkcija $f\colon A \to B$ ima **inverzno funkcijo** $f^{-1}\colon B \to A$ natanko tedaj, ko je bijektivna.« -/
theorem inverz_bijektivnost {A B : Type} (f : A → B) : (∃ g : B → A, (∀ x, g (f x) = x) ∧ ∀ y, f (g y) = y) ↔ Function.Bijective f :=
  Function.bijective_iff_has_inverse.symm

/-- Lastnosti inverza bijektivne funkcije (inverz je en sam).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#inverz-lastnosti
besedilo: »$$f^{-1}(f(x)) = x \ \text{za } x \in D_f, \qquad f(f^{-1}(y)) = y \ \text{za } y \in Z_f.$$« -/
theorem inverz_lastnosti (f : ℝ → ℝ) (D : Set ℝ) (hf : Set.InjOn f D) : ∃ g : ℝ → ℝ, (∀ x ∈ D, g (f x) = x) ∧ (∀ y ∈ f '' D, f (g y) = y) ∧
    Set.MapsTo g (f '' D) D ∧ ∀ h : ℝ → ℝ, (∀ x ∈ D, h (f x) = x) → Set.EqOn h g (f '' D) := by
  refine ⟨Function.invFunOn f D, fun x hx => hf.leftInvOn_invFunOn hx, fun y hy => Function.invFunOn_eq hy, fun y hy => Function.invFunOn_mem hy, ?_⟩
  rintro h hh _ ⟨x, hx, rfl⟩
  rw [hh x hx, hf.leftInvOn_invFunOn hx]

example := inverz_lastnosti id Set.univ fun _ _ _ _ h => h

/-- Graf inverza je zrcalna slika (zamenjani koordinati); 1/f ni inverz (zgled eˣ).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#graf-inverza
besedilo: »Definicijsko območje in zaloga vrednosti zamenjata vlogi. Graf $f^{-1}$ je zrcalna slika grafa $f$ čez premico $y = x$. Inverzno funkcijo izračunamo tako, da v enačbi $y = f(x)$ izrazimo $x$ z $y$, nato spremenljivki preimenujemo. Pozor: $f^{-1}(x)$ ni isto kot $\frac{1}{f(x)}$.« -/
theorem graf_inverza (f g : ℝ → ℝ) (D : Set ℝ) (h1 : ∀ x ∈ D, g (f x) = x) (a b : ℝ) : ((a, b) ∈ graf f D ↔ (b, a) ∈ graf g (f '' D)) ∧
    g '' (f '' D) = D ∧ ∃ x : ℝ, 0 < x ∧ log x ≠ 1 / exp x := by
  refine ⟨⟨?_, ?_⟩, ?_, 1, one_pos, by rw [log_one]; positivity⟩
  · rintro ⟨ha, hb⟩
    simp only at ha hb
    exact ⟨⟨a, ha, hb.symm⟩, by simp only; rw [hb, h1 a ha]⟩
  · rintro ⟨⟨x, hx, e⟩, hb⟩
    simp only at e hb
    rw [← e, h1 x hx] at hb
    subst hb
    exact ⟨hx, e.symm⟩
  · ext x
    constructor
    · rintro ⟨_, ⟨z, hz, rfl⟩, rfl⟩; rw [h1 z hz]; exact hz
    · intro hx; exact ⟨f x, ⟨x, hx, rfl⟩, h1 x hx⟩

example := graf_inverza id id Set.univ (fun _ _ => rfl) 1 1

/-- pomozno -/
theorem kvx (x : ℝ) : x ^ 2 = 4 ↔ x = -2 ∨ x = 2 := by
  constructor
  · intro h
    have : (x + 2) * (x - 2) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- pomozno -/
theorem niinv : ¬ ∃ g : ℝ → ℝ, ∀ x : ℝ, g (x ^ 2) = x := by
  rintro ⟨g, h⟩
  have h1 := h 2
  have h2 := h (-2)
  norm_num at h1 h2
  linarith

/-- x² na ℝ nima inverza.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#premisli-kvadrat
besedilo: »Vodoravna premica $y = 4$ seka graf v točkah $x = -2$ in $x = 2$. Inverz bi moral številu $4$ prirediti dve vrednosti, funkcija pa vsakemu argumentu priredi natanko eno.« -/
theorem premisli_kvadrat : (∀ x : ℝ, x ^ 2 = 4 ↔ x = -2 ∨ x = 2) ∧ ¬ ∃ g : ℝ → ℝ, ∀ x : ℝ, g (x ^ 2) = x := ⟨kvx, niinv⟩

/-- pomozno -/
theorem strogo (f g : ℝ → ℝ) (D : Set ℝ) (h : StrictMonoOn f D) (hg : ∀ x ∈ D, g (f x) = x) : Set.InjOn f D ∧ StrictMonoOn g (f '' D) := by
  refine ⟨h.injOn, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab
  rw [hg a ha, hg b hb]; exact (h.lt_iff_lt ha hb).mp hab

/-- pomozno -/
theorem strogoa (f g : ℝ → ℝ) (D : Set ℝ) (h : StrictAntiOn f D) (hg : ∀ x ∈ D, g (f x) = x) : Set.InjOn f D ∧ StrictAntiOn g (f '' D) := by
  refine ⟨h.injOn, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab
  rw [hg a ha, hg b hb]; exact (h.lt_iff_gt ha hb).mp hab

/-- Strogo monotona funkcija je injektivna, inverz je enako strogo monoton.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#strogo-monotona
besedilo: »**Izrek.** Naj bo $f\colon D \to \mathbb{R}$ strogo naraščajoča. Tedaj je $f$ injektivna, njen inverz $f^{-1}\colon f(D) \to D$ pa je prav tako strogo naraščajoč. (Enako za strogo padajočo.)« -/
theorem strogo_monotona (f g : ℝ → ℝ) (D : Set ℝ) (hg : ∀ x ∈ D, g (f x) = x) :
    (StrictMonoOn f D → Set.InjOn f D ∧ StrictMonoOn g (f '' D)) ∧ (StrictAntiOn f D → Set.InjOn f D ∧ StrictAntiOn g (f '' D)) :=
  ⟨fun h => strogo f g D h hg, fun h => strogoa f g D h hg⟩

example := (strogo_monotona id id Set.univ fun _ _ => rfl).1 fun _ _ _ _ h => h
example := (strogo_monotona Neg.neg Neg.neg Set.univ fun x _ => neg_neg x).2 fun _ _ _ _ h => neg_lt_neg h

/-- Koraka dokaza.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#strogo-monotona-dokaz
besedilo: »*Dokaz.* Naj bo $x_1 \neq x_2$, recimo $x_1 < x_2$. Tedaj je $f(x_1) < f(x_2)$, torej $f(x_1) \neq f(x_2)$, zato je $f$ injektivna. Naj bosta $y_1 < y_2$ iz $f(D)$ in $x_i = f^{-1}(y_i)$. Če bi bilo $x_1 \ge x_2$, bi zaradi monotonosti veljalo $y_1 = f(x_1) \ge f(x_2) = y_2$, kar je protislovje. Torej $x_1 < x_2$. $\square$« -/
theorem strogo_monotona_dokaz (f : ℝ → ℝ) (D : Set ℝ) (h : StrictMonoOn f D) (x₁ x₂ : ℝ) (h1 : x₁ ∈ D) (h2 : x₂ ∈ D) :
    (x₁ < x₂ → f x₁ < f x₂ ∧ f x₁ ≠ f x₂) ∧ (x₁ ≠ x₂ → f x₁ ≠ f x₂) ∧ (x₁ ≥ x₂ → f x₁ ≥ f x₂) ∧ (f x₁ < f x₂ → x₁ < x₂) :=
  ⟨fun hx => ⟨h h1 h2 hx, (h h1 h2 hx).ne⟩, fun hx e => hx (h.injOn h1 h2 e), fun hx => h.monotoneOn h2 h1 hx, (h.lt_iff_lt h1 h2).mp⟩

example := strogo_monotona_dokaz id Set.univ (fun _ _ _ _ h => h) 0 1 trivial trivial
example := (strogo_monotona_dokaz id Set.univ (fun _ _ _ _ h => h) 0 1 trivial trivial).1 one_pos
example := (strogo_monotona_dokaz id Set.univ (fun _ _ _ _ h => h) 0 1 trivial trivial).2.1 zero_ne_one
example := (strogo_monotona_dokaz id Set.univ (fun _ _ _ _ h => h) 1 0 trivial trivial).2.2.1 zero_le_one
example := (strogo_monotona_dokaz id Set.univ (fun _ _ _ _ h => h) 0 1 trivial trivial).2.2.2 one_pos

/-- pomozno -/
theorem korkv : StrictMonoOn (fun x : ℝ => x ^ 2) (Set.Ici 0) ∧ (∀ x ∈ Set.Ici (0 : ℝ), √(x ^ 2) = x) ∧ ∀ y ∈ Set.Ici (0 : ℝ), √y ^ 2 = y :=
  ⟨fun _ ha _ _ hab => pow_lt_pow_left₀ hab ha two_ne_zero, fun _ hx => Real.sqrt_sq hx, fun _ hy => Real.sq_sqrt hy⟩

/-- √x je inverz funkcije x², zožene na [0, ∞).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#zozitev
besedilo: »Tako dobimo $\sqrt{x}$ kot inverz funkcije $x^2$, zožene na $[0, \infty)$.« -/
theorem zozitev : StrictMonoOn (fun x : ℝ => x ^ 2) (Set.Ici 0) ∧ (∀ x ∈ Set.Ici (0 : ℝ), √(x ^ 2) = x) ∧
    ∀ y ∈ Set.Ici (0 : ℝ), √y ^ 2 = y := korkv

example := zozitev.2.1 1 (Set.mem_Ici.mpr zero_le_one)
example := zozitev.2.2 1 (Set.mem_Ici.mpr zero_le_one)

/-! ## Potence, eksponentna in logaritemska funkcija -/

/-- Parnost potenc; polinom stopnje n ima največ n realnih ničel.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#potence-polinomi
besedilo: »Potenčna funkcija $x^n$ je za sodi $n$ soda, za lihi $n$ liha. **Polinom** stopnje $n$ je $p(x) = a_n x^n + \dots + a_1 x + a_0$ z $a_n \neq 0$; definiran je na vsem $\mathbb{R}$ in ima največ $n$ realnih ničel« -/
theorem potence_polinomi : (∀ n : ℕ, Even n → ∀ x : ℝ, (-x) ^ n = x ^ n) ∧ (∀ n : ℕ, Odd n → ∀ x : ℝ, (-x) ^ n = -x ^ n) ∧
    ∀ p : Polynomial ℝ, p ≠ 0 → {x : ℝ | p.eval x = 0}.Finite ∧ {x : ℝ | p.eval x = 0}.ncard ≤ p.natDegree := by
  refine ⟨fun n h x => h.neg_pow x, fun n h x => h.neg_pow x, fun p hp => ?_⟩
  have : {x : ℝ | p.eval x = 0} = (p.roots.toFinset : Set ℝ) := by
    ext x; simp [hp]
  rw [this, Set.ncard_coe_finset]
  exact ⟨Finset.finite_toSet _, (Multiset.toFinset_card_le _).trans (Polynomial.card_roots' p)⟩

example := potence_polinomi.1 2 (by decide)
example := potence_polinomi.2.1 3 (by decide)
example := potence_polinomi.2.2 1 one_ne_zero

/-- pomozno -/
theorem ezal {a : ℝ} (ha : 0 < a) (h1 : a ≠ 1) : Set.range (fun x : ℝ => a ^ x) = Set.Ioi 0 := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩; exact rpow_pos_of_pos ha x
  · intro hy; exact ⟨logb a y, rpow_logb ha h1 hy⟩

/-- Eksponentna funkcija: zaloga (0, ∞), monotonost, točka (0, 1), pravila, e ≈ 2,718, enaka svojemu odvodu natanko za a = e.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#eksponentna
besedilo: »**5. Eksponentna funkcija.** Za osnovo $a > 0$, $a \neq 1$, je $f(x) = a^x$ definirana na $\mathbb{R}$, njena zaloga vrednosti je $(0, \infty)$. Za $a > 1$ je strogo naraščajoča, za $0 < a < 1$ strogo padajoča. Vedno gre skozi točko $(0, 1)$. Pravila: $a^{x+y} = a^x a^y$, $(a^x)^y = a^{xy}$, $a^{-x} = \frac{1}{a^x}$. Posebno vlogo ima **naravna eksponentna funkcija** $e^x$ z osnovo $e \approx 2{,}718$, ki jo bomo srečali pri odvodih: je edina eksponentna funkcija, ki je sama sebi enaka po odvajanju.« -/
theorem eksponentna (a : ℝ) (ha : 0 < a) (h1 : a ≠ 1) : Set.range (fun x : ℝ => a ^ x) = Set.Ioi 0 ∧ (1 < a → StrictMono fun x : ℝ => a ^ x) ∧
    (a < 1 → StrictAnti fun x : ℝ => a ^ x) ∧ a ^ (0 : ℝ) = 1 ∧
    (∀ x y : ℝ, a ^ (x + y) = a ^ x * a ^ y ∧ (a ^ x) ^ y = a ^ (x * y) ∧ a ^ (-x) = 1 / a ^ x) ∧ |exp 1 - 2.718| < 0.0005 ∧
    ((∀ x : ℝ, HasDerivAt (fun x : ℝ => a ^ x) (a ^ x) x) ↔ a = exp 1) := by
  refine ⟨ezal ha h1, fun h => strictMono_rpow_of_base_gt_one h, fun h => strictAnti_rpow_of_base_lt_one ha h, rpow_zero a,
    fun x y => ⟨rpow_add ha x y, (rpow_mul ha.le x y).symm, by rw [rpow_neg ha.le, one_div]⟩,
    by rw [abs_lt]; constructor <;> linarith [exp_one_gt_d9, exp_one_lt_d9], fun h => ?_, ?_⟩
  · have h2 := (h 0).unique ((hasStrictDerivAt_const_rpow ha 0).hasDerivAt)
    rw [rpow_zero, one_mul] at h2
    rw [h2, exp_log ha]
  · rintro rfl x
    have := (hasStrictDerivAt_const_rpow ha x).hasDerivAt
    rwa [log_exp, mul_one] at this

example := eksponentna 2 two_pos (by norm_num)
example := (eksponentna 2 two_pos (by norm_num)).2.1 one_lt_two
example := (eksponentna (1 / 2) (by norm_num) (by norm_num)).2.2.1 (by norm_num)

/-- 2¹ = 2.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#tabela-1
besedilo: »| $1$ | $2$ |«
besedilo-kratko: kratka vrstica (tabela ali račun) v celoti -/
theorem tabela_1 : (2 : ℕ) ^ 1 = 2 := by norm_num

/-- 2² = 4.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#tabela-2
besedilo: »| $2$ | $4$ |«
besedilo-kratko: kratka vrstica (tabela ali račun) v celoti -/
theorem tabela_2 : (2 : ℕ) ^ 2 = 4 := by norm_num

/-- 2³ = 8.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#tabela-3
besedilo: »| $3$ | $8$ |«
besedilo-kratko: kratka vrstica (tabela ali račun) v celoti -/
theorem tabela_3 : (2 : ℕ) ^ 3 = 8 := by norm_num

/-- 2⁴ = 16.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#tabela-4
besedilo: »| $4$ | $16$ |«
besedilo-kratko: kratka vrstica (tabela ali račun) v celoti -/
theorem tabela_4 : (2 : ℕ) ^ 4 = 16 := by norm_num

/-- 2⁵ = 32.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#tabela-5
besedilo: »| $5$ | $32$ |«
besedilo-kratko: kratka vrstica (tabela ali račun) v celoti -/
theorem tabela_5 : (2 : ℕ) ^ 5 = 32 := by norm_num

/-- Množenje vrednosti ustreza seštevanju eksponentov.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#vzorec
besedilo: »$4 \cdot 8 = 32$, in poglej eksponenta: $2 + 3 = 5$. Množenje vrednosti ustreza seštevanju eksponentov. Funkcija, ki vrednosti $2^n$ vrne eksponent $n$, torej množenje spremeni v seštevanje.« -/
theorem vzorec : (4 : ℝ) * 8 = 32 ∧ (4 : ℝ) = 2 ^ 2 ∧ (8 : ℝ) = 2 ^ 3 ∧ (32 : ℝ) = 2 ^ 5 ∧ 2 + 3 = 5 ∧ (∀ m n : ℕ, (2 : ℝ) ^ m * 2 ^ n = 2 ^ (m + n)) ∧
    (∀ n : ℕ, logb 2 (2 ^ n) = n) ∧ ∀ m n : ℕ, logb 2 (2 ^ m * 2 ^ n) = logb 2 (2 ^ m) + logb 2 (2 ^ n) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun m n => (pow_add 2 m n).symm, fun n => by
    rw [logb_pow, logb_self_eq_one one_lt_two, mul_one], fun m n => logb_mul (by positivity) (by positivity)⟩

/-- log₂(8 · 16) = 7.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#premisli-logaritem
besedilo: »$3 + 4 = 7$, ker je $8 = 2^3$ in $16 = 2^4$. Res je $2^7 = 128 = 8 \cdot 16$.« -/
theorem premisli_logaritem : 3 + 4 = 7 ∧ (8 : ℝ) = 2 ^ 3 ∧ (16 : ℝ) = 2 ^ 4 ∧ (2 : ℝ) ^ 7 = 128 ∧ (128 : ℝ) = 8 * 16 ∧ logb 2 (8 * 16) = 7 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [show (8 : ℝ) * 16 = 2 ^ 7 by norm_num, logb_pow, logb_self_eq_one one_lt_two]; norm_num

/-- pomozno -/
theorem lgi {a : ℝ} (ha : 0 < a) (h1 : a ≠ 1) (x y : ℝ) (hx : 0 < x) : y = logb a x ↔ a ^ y = x :=
  ⟨fun h => by rw [h, rpow_logb ha h1 hx], fun h => by rw [← h, logb_rpow ha h1]⟩

/-- Logaritem je inverz eksponentne funkcije.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#logaritem-inverz
besedilo: »$\log_a x$ je inverz eksponentne funkcije $a^x$:« -/
theorem logaritem_inverz (a : ℝ) (ha : 0 < a) (h1 : a ≠ 1) : (∀ x : ℝ, logb a (a ^ x) = x) ∧ ∀ y : ℝ, 0 < y → a ^ logb a y = y :=
  ⟨fun _ => logb_rpow ha h1, fun _ hy => rpow_logb ha h1 hy⟩

example := logaritem_inverz 2 two_pos (by norm_num)
example := (logaritem_inverz 2 two_pos (by norm_num)).2 3 (by norm_num)

/-- Definicija logaritma.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#logaritem-definicija
besedilo: »$$y = \log_a x \iff a^y = x, \qquad x > 0.$$« -/
theorem logaritem_definicija (a : ℝ) (ha : 0 < a) (h1 : a ≠ 1) (x y : ℝ) (hx : 0 < x) : y = logb a x ↔ a ^ y = x := lgi ha h1 x y hx

example := logaritem_definicija 2 two_pos (by norm_num) 8 3 (by norm_num)

/-- pomozno -/
theorem lzal {a : ℝ} (ha : 0 < a) (h1 : a ≠ 1) : logb a '' Set.Ioi 0 = Set.univ :=
  Set.eq_univ_of_forall fun y => ⟨a ^ y, rpow_pos_of_pos ha y, logb_rpow ha h1⟩

/-- Območje, zaloga, točka (1, 0) in pravila za logaritme.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#logaritem-pravila
besedilo: »Zato je $D = (0, \infty)$ in $Z = \mathbb{R}$, graf gre skozi $(1, 0)$. Za $a > 0$, $a \neq 1$, $x, y > 0$ in $r \in \mathbb{R}$ veljajo pravila $\log_a(xy) = \log_a x + \log_a y$, $\log_a \frac{x}{y} = \log_a x - \log_a y$, $\log_a x^r = r \log_a x$ in prehod na drugo osnovo $\log_a x = \frac{\ln x}{\ln a}$.« -/
theorem logaritem_pravila (a x y r : ℝ) (ha : 0 < a) (h1 : a ≠ 1) (hx : 0 < x) (hy : 0 < y) : logb a '' Set.Ioi 0 = Set.univ ∧ logb a 1 = 0 ∧
    logb a (x * y) = logb a x + logb a y ∧ logb a (x / y) = logb a x - logb a y ∧ logb a (x ^ r) = r * logb a x ∧ logb a x = log x / log a :=
  ⟨lzal ha h1, logb_one, logb_mul hx.ne' hy.ne', logb_div hx.ne' hy.ne', logb_rpow_eq_mul_logb_of_pos hx, rfl⟩

example := logaritem_pravila 2 3 5 7 two_pos (by norm_num) (by norm_num) (by norm_num)

/-- Izpeljava pravil; e^{ln x} = x, ln eˣ = x.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#logaritem-izpeljava
besedilo: »*Izpeljava.* Naj bo $u = \log_a x$ in $v = \log_a y$, torej $a^u = x$ in $a^v = y$. Tedaj je $a^{u+v} = a^u a^v = xy$, zato $\log_a(xy) = u + v$. Iz $x^r = (a^u)^r = a^{ru}$ sledi $\log_a x^r = r\log_a x$, kvocient pa sledi iz $\frac{x}{y} = x \cdot y^{-1}$ in $\log_a y^{-1} = -\log_a y$. Za prehod na drugo osnovo enakost $x = a^{\log_a x}$ logaritmiramo z $\ln$: $\ln x = \log_a x \cdot \ln a$, delimo z $\ln a \neq 0$. $\square$ Naravni logaritem je $\ln x = \log_e x$, desetiški pa $\log x = \log_{10} x$. Velja $e^{\ln x} = x$ za $x > 0$ in $\ln e^x = x$ za vse $x$.« -/
theorem logaritem_izpeljava (a x y r u v : ℝ) (ha : 0 < a) (h1 : a ≠ 1) (hx : 0 < x) (hy : 0 < y) (hu : u = logb a x) (hv : v = logb a y) :
    (a ^ u = x ∧ a ^ v = y) ∧ (a ^ (u + v) = a ^ u * a ^ v ∧ a ^ u * a ^ v = x * y ∧ logb a (x * y) = u + v) ∧
    (x ^ r = (a ^ u) ^ r ∧ (a ^ u) ^ r = a ^ (r * u) ∧ logb a (x ^ r) = r * logb a x) ∧
    (x / y = x * y⁻¹ ∧ logb a y⁻¹ = -logb a y ∧ logb a (x / y) = logb a x - logb a y) ∧
    (x = a ^ logb a x ∧ log x = logb a x * log a ∧ log a ≠ 0 ∧ logb a x = log x / log a) ∧
    log x = logb (exp 1) x ∧ exp (log x) = x ∧ ∀ t : ℝ, log (exp t) = t := by
  have e1 : a ^ u = x := by rw [hu, rpow_logb ha h1 hx]
  have e2 : a ^ v = y := by rw [hv, rpow_logb ha h1 hy]
  have h0 : log a ≠ 0 := log_ne_zero_of_pos_of_ne_one ha h1
  refine ⟨⟨e1, e2⟩, ⟨rpow_add ha u v, by rw [e1, e2], by rw [hu, hv]; exact logb_mul hx.ne' hy.ne'⟩,
    ⟨by rw [e1], by rw [← rpow_mul ha.le, mul_comm], logb_rpow_eq_mul_logb_of_pos hx⟩,
    ⟨div_eq_mul_inv x y, logb_inv a y, logb_div hx.ne' hy.ne'⟩, ⟨(rpow_logb ha h1 hx).symm, ?_, h0, rfl⟩, ?_, exp_log hx, log_exp⟩
  · unfold logb; field_simp
  · unfold logb; rw [log_exp, div_one]

example := logaritem_izpeljava 2 3 5 7 _ _ two_pos (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-! ## Krožne, ciklometrične in hiperbolične funkcije -/

/-- Krožne funkcije.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#krozne-funkcije
besedilo: »**7. Krožne (kotne) funkcije.** Na enotski krožnici točka pri kotu $x$ (v radianih) ima koordinati $(\cos x, \sin x)$. Funkciji $\sin$ in $\cos$ sta definirani na $\mathbb{R}$, zaloga vrednosti je $[-1, 1]$, perioda je $2\pi$. Sinus je lih, kosinus sod. Velja $\sin^2 x + \cos^2 x = 1$. Tangens $\tan x = \frac{\sin x}{\cos x}$ ni definiran v točkah $x = \frac{\pi}{2} + k\pi$, $k \in \mathbb{Z}$, ima periodo $\pi$ in je lih; kotangens $\cot x = \frac{\cos x}{\sin x}$ ni definiran v $x = k\pi$. V analizi kote vedno merimo v radianih: $180^\circ = \pi\,\mathrm{rad}$.« -/
theorem krozne_funkcije : (∀ x : ℝ, cos x ^ 2 + sin x ^ 2 = 1 ∧ sin x ^ 2 + cos x ^ 2 = 1) ∧ (Set.range sin = Set.Icc (-1) 1 ∧ Set.range cos = Set.Icc (-1) 1) ∧
    (Function.Periodic sin (2 * π) ∧ Function.Periodic cos (2 * π)) ∧ (∀ x : ℝ, sin (-x) = -sin x ∧ cos (-x) = cos x) ∧
    (∀ x : ℝ, tan x = sin x / cos x ∧ cot x = cos x / sin x) ∧ (∀ x : ℝ, cos x = 0 ↔ ∃ k : ℤ, x = π / 2 + k * π) ∧ Function.Periodic tan π ∧
    (∀ x : ℝ, tan (-x) = -tan x) ∧ (∀ x : ℝ, sin x = 0 ↔ ∃ k : ℤ, x = k * π) ∧ 180 * (π / 180) = π := by
  refine ⟨fun x => ⟨by rw [add_comm]; exact sin_sq_add_cos_sq x, sin_sq_add_cos_sq x⟩, ⟨range_sin, range_cos⟩, ⟨sin_periodic, cos_periodic⟩,
    fun x => ⟨sin_neg x, cos_neg x⟩, fun x => ⟨tan_eq_sin_div_cos x, cot_eq_cos_div_sin x⟩, fun x => ?_, tan_periodic, tan_neg, fun x => ?_, by ring⟩
  · rw [cos_eq_zero_iff]
    refine exists_congr fun k => ?_
    constructor <;> intro h <;> rw [h] <;> ring
  · rw [sin_eq_zero_iff]
    exact exists_congr fun k => eq_comm

/-- arcsin je inverz sinusa na [−π/2, π/2].
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#arcsin
besedilo: »$\arcsin\colon [-1, 1] \to [-\frac{\pi}{2}, \frac{\pi}{2}]$ je inverz sinusa, zoženega na $[-\frac{\pi}{2}, \frac{\pi}{2}]$,« -/
theorem arcsin_inverz : Set.BijOn sin (Set.Icc (-(π / 2)) (π / 2)) (Set.Icc (-1) 1) ∧ Set.BijOn arcsin (Set.Icc (-1) 1) (Set.Icc (-(π / 2)) (π / 2)) ∧
    (∀ x ∈ Set.Icc (-(π / 2)) (π / 2), arcsin (sin x) = x) ∧ ∀ y ∈ Set.Icc (-1 : ℝ) 1, sin (arcsin y) = y := by
  have h1 : ∀ x ∈ Set.Icc (-(π / 2)) (π / 2), arcsin (sin x) = x := fun x hx => arcsin_sin' hx
  have h2 : ∀ y ∈ Set.Icc (-1 : ℝ) 1, sin (arcsin y) = y := fun y hy => sin_arcsin hy.1 hy.2
  exact ⟨bijOn_sin, ⟨fun y _ => arcsin_mem_Icc y, injOn_arcsin, fun x hx => ⟨sin x, sin_mem_Icc x, h1 x hx⟩⟩, h1, h2⟩

example := arcsin_inverz.2.2.1 0 (by constructor <;> linarith [pi_pos])
example := arcsin_inverz.2.2.2 0 (by norm_num)

/-- arccos je inverz kosinusa na [0, π].
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#arccos
besedilo: »$\arccos\colon [-1, 1] \to [0, \pi]$ je inverz kosinusa, zoženega na $[0, \pi]$,« -/
theorem arccos_inverz : Set.BijOn cos (Set.Icc 0 π) (Set.Icc (-1) 1) ∧ Set.BijOn arccos (Set.Icc (-1) 1) (Set.Icc 0 π) ∧
    (∀ x ∈ Set.Icc 0 π, arccos (cos x) = x) ∧ ∀ y ∈ Set.Icc (-1 : ℝ) 1, cos (arccos y) = y := by
  have h1 : ∀ x ∈ Set.Icc 0 π, arccos (cos x) = x := fun x hx => arccos_cos hx.1 hx.2
  have h2 : ∀ y ∈ Set.Icc (-1 : ℝ) 1, cos (arccos y) = y := fun y hy => cos_arccos hy.1 hy.2
  exact ⟨bijOn_cos, ⟨fun y _ => ⟨arccos_nonneg y, arccos_le_pi y⟩, arccos_injOn, fun x hx => ⟨cos x, cos_mem_Icc x, h1 x hx⟩⟩, h1, h2⟩

example := arccos_inverz.2.2.1 0 ⟨le_rfl, pi_pos.le⟩
example := arccos_inverz.2.2.2 0 (by norm_num)

/-- arctan je inverz tangensa na (−π/2, π/2).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#arctan
besedilo: »$\arctan\colon \mathbb{R} \to (-\frac{\pi}{2}, \frac{\pi}{2})$ je inverz tangensa, zoženega na $(-\frac{\pi}{2}, \frac{\pi}{2})$.« -/
theorem arctan_inverz : (∀ y : ℝ, arctan y ∈ Set.Ioo (-(π / 2)) (π / 2) ∧ tan (arctan y) = y) ∧
    (∀ x ∈ Set.Ioo (-(π / 2)) (π / 2), arctan (tan x) = x) ∧ Set.range arctan = Set.Ioo (-(π / 2)) (π / 2) :=
  ⟨fun y => ⟨arctan_mem_Ioo y, tan_arctan y⟩, fun _ hx => arctan_tan hx.1 hx.2, range_arctan⟩

example := arctan_inverz.2.1 0 (by constructor <;> linarith [pi_pos])

/-- arcsin(sin x) = x natanko za x ∈ [−π/2, π/2].
pomozno -/
theorem asinsin (x : ℝ) : arcsin (sin x) = x ↔ x ∈ Set.Icc (-(π / 2)) (π / 2) :=
  ⟨fun h => by rw [← h]; exact arcsin_mem_Icc _, fun h => arcsin_sin' h⟩

/-- Kdaj velja arcsin(sin x) = x in sin(arcsin x) = x.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#arcsin-sin
besedilo: »Zato je na primer $\arcsin(\sin x) = x$ samo za $x \in [-\frac{\pi}{2}, \frac{\pi}{2}]$, $\sin(\arcsin x) = x$ pa velja za vse $x \in [-1, 1]$.« -/
theorem arcsin_sin_natanko : (∀ x : ℝ, arcsin (sin x) = x ↔ x ∈ Set.Icc (-(π / 2)) (π / 2)) ∧ ∀ x ∈ Set.Icc (-1 : ℝ) 1, sin (arcsin x) = x :=
  ⟨asinsin, fun _ h => sin_arcsin h.1 h.2⟩

example := arcsin_sin_natanko.2 0 (by norm_num)

/-- pomozno -/
theorem vsac (x : ℝ) : arcsin x + arccos x = π / 2 := by unfold arccos; ring

/-- arcsin x + arccos x = π/2, cos(arcsin x) = √(1 − x²).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#arcsin-arccos
besedilo: »**Trditev.** Za vsak $x \in [-1, 1]$ velja $\arcsin x + \arccos x = \frac{\pi}{2}$ in $\cos(\arcsin x) = \sqrt{1 - x^2}$.« -/
theorem arcsin_arccos (x : ℝ) (_h : x ∈ Set.Icc (-1 : ℝ) 1) : arcsin x + arccos x = π / 2 ∧ cos (arcsin x) = √(1 - x ^ 2) :=
  ⟨vsac x, cos_arcsin x⟩

example := arcsin_arccos 0 (by norm_num)

/-- Koraki dokaza.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#arcsin-arccos-dokaz
besedilo: »*Dokaz.* Naj bo $\alpha = \arcsin x$, torej $\alpha \in [-\frac{\pi}{2}, \frac{\pi}{2}]$ in $\sin\alpha = x$. Kot $\frac{\pi}{2} - \alpha$ leži v $[0, \pi]$ in $\cos(\frac{\pi}{2} - \alpha) = \sin\alpha = x$; ker je $\arccos x$ edini kot iz $[0, \pi]$ s kosinusom $x$, je $\arccos x = \frac{\pi}{2} - \alpha$. Ker je $\alpha \in [-\frac{\pi}{2}, \frac{\pi}{2}]$, je $\cos\alpha \ge 0$; iz $\cos^2\alpha = 1 - \sin^2\alpha = 1 - x^2$ zato sledi $\cos(\arcsin x) = \sqrt{1 - x^2}$. $\square$« -/
theorem arcsin_arccos_dokaz (x α : ℝ) (h : x ∈ Set.Icc (-1 : ℝ) 1) (hα : α = arcsin x) : (α ∈ Set.Icc (-(π / 2)) (π / 2) ∧ sin α = x) ∧
    (π / 2 - α ∈ Set.Icc 0 π ∧ cos (π / 2 - α) = sin α) ∧ (∀ β ∈ Set.Icc 0 π, cos β = x → β = arccos x) ∧ arccos x = π / 2 - α ∧
    0 ≤ cos α ∧ cos α ^ 2 = 1 - sin α ^ 2 ∧ 1 - sin α ^ 2 = 1 - x ^ 2 ∧ cos (arcsin x) = √(1 - x ^ 2) := by
  have h1 : α ∈ Set.Icc (-(π / 2)) (π / 2) := by rw [hα]; exact arcsin_mem_Icc x
  have h2 : sin α = x := by rw [hα]; exact sin_arcsin h.1 h.2
  refine ⟨⟨h1, h2⟩, ⟨⟨by linarith [h1.2], by linarith [h1.1]⟩, cos_pi_div_two_sub α⟩, fun β hβ e => by rw [← e, arccos_cos hβ.1 hβ.2],
    by rw [hα]; rfl, cos_nonneg_of_mem_Icc h1, by linarith [sin_sq_add_cos_sq α], by rw [h2], cos_arcsin x⟩

example := arcsin_arccos_dokaz 0 _ (by norm_num) rfl
example := (arcsin_arccos_dokaz 0 _ (by norm_num) rfl).2.2.1 (π / 2) ⟨by linarith [pi_pos], by linarith [pi_pos]⟩ cos_pi_div_two

/-- Hiperbolični funkciji.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#hiperbolicne
besedilo: »srečamo še $\operatorname{sh} x = \frac{e^x - e^{-x}}{2}$ (liha) in $\operatorname{ch} x = \frac{e^x + e^{-x}}{2}$ (soda), za kateri za vse $x \in \mathbb{R}$ velja $\operatorname{ch}^2 x - \operatorname{sh}^2 x = 1$. Dokaz: $\operatorname{ch}^2 x - \operatorname{sh}^2 x = \frac{(e^{2x} + 2 + e^{-2x}) - (e^{2x} - 2 + e^{-2x})}{4} = \frac{4}{4} = 1$.« -/
theorem hiperbolicne (x : ℝ) : sinh x = (exp x - exp (-x)) / 2 ∧ cosh x = (exp x + exp (-x)) / 2 ∧ sinh (-x) = -sinh x ∧ cosh (-x) = cosh x ∧
    cosh x ^ 2 - sinh x ^ 2 = 1 ∧ cosh x ^ 2 - sinh x ^ 2 = ((exp (2 * x) + 2 + exp (-2 * x)) - (exp (2 * x) - 2 + exp (-2 * x))) / 4 ∧
    ((exp (2 * x) + 2 + exp (-2 * x)) - (exp (2 * x) - 2 + exp (-2 * x))) / 4 = 4 / 4 ∧ (4 : ℝ) / 4 = 1 := by
  refine ⟨sinh_eq x, cosh_eq x, sinh_neg x, cosh_neg x, cosh_sq_sub_sinh_sq x, ?_, by ring, by norm_num⟩
  rw [cosh_sq_sub_sinh_sq]; ring

/-! ## Primer 1 in 2 -/

/-- Naravno definicijsko območje.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer1-pogoja
besedilo: »Argument logaritma mora biti pozitiven: $4 - x^2 > 0$. Pod sodim korenom mora biti nenegativno število: $x + 1 \ge 0$. $D_f$ je presek obeh množic.« -/
theorem primer1_pogoja (x : ℝ) : (0 < 4 - x ^ 2 ∧ 0 ≤ x + 1) ↔ x ∈ {x : ℝ | 0 < 4 - x ^ 2} ∩ {x : ℝ | 0 ≤ x + 1} := Iff.rfl

/-- pomozno -/
theorem p1l (x : ℝ) : 4 - x ^ 2 > 0 ↔ -2 < x ∧ x < 2 := by
  constructor
  · intro h; constructor <;> nlinarith
  · rintro ⟨h1, h2⟩; nlinarith

/-- Pogoj za logaritem.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer1-logaritem
besedilo: »Logaritem: $4 - x^2 > 0 \iff x^2 < 4 \iff -2 < x < 2$, torej $x \in (-2, 2)$.« -/
theorem primer1_logaritem (x : ℝ) : (4 - x ^ 2 > 0 ↔ x ^ 2 < 4) ∧ (x ^ 2 < 4 ↔ -2 < x ∧ x < 2) ∧ (-2 < x ∧ x < 2 ↔ x ∈ Set.Ioo (-2 : ℝ) 2) := by
  have h : 4 - x ^ 2 > 0 ↔ x ^ 2 < 4 := by constructor <;> intro h <;> linarith
  exact ⟨h, by rw [← h, p1l], Iff.rfl⟩

/-- Pogoj za koren.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer1-koren
besedilo: »Koren: $x + 1 \ge 0 \iff x \ge -1$, torej $x \in [-1, \infty)$.« -/
theorem primer1_koren (x : ℝ) : (x + 1 ≥ 0 ↔ x ≥ -1) ∧ (x ≥ -1 ↔ x ∈ Set.Ici (-1 : ℝ)) :=
  ⟨by constructor <;> intro h <;> linarith, Iff.rfl⟩

/-- pomozno -/
theorem p1d : Set.Ioo (-2 : ℝ) 2 ∩ Set.Ici (-1) = Set.Ico (-1) 2 := by
  ext x; constructor
  · rintro ⟨h1, h2⟩; exact ⟨h2, h1.2⟩
  · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, h1⟩

/-- Presek.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer1-presek
besedilo: »Presek, ker morata oba pogoja veljati hkrati: $(-2, 2) \cap [-1, \infty) = [-1, 2)$.« -/
theorem primer1_presek : Set.Ioo (-2 : ℝ) 2 ∩ Set.Ici (-1) = Set.Ico (-1) 2 := p1d

/-- Preizkus robov.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer1-preizkus
besedilo: »Preizkus: $f(-1) = \ln 3 + 0$ obstaja, $x = 2$ pa da $\ln 0$, ki ne obstaja.« -/
theorem primer1_preizkus : log (4 - (-1) ^ 2) + √(-1 + 1) = log 3 + 0 ∧ (0 < 4 - (-1 : ℝ) ^ 2 ∧ (0 : ℝ) ≤ -1 + 1) ∧ (4 : ℝ) - 2 ^ 2 = 0 ∧ ¬ (0 < 4 - (2 : ℝ) ^ 2) := by
  norm_num

/-- Odgovor primera 1.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer1-odgovor
besedilo: »Odgovor: definicijsko območje je $D_f = [-1, 2)$.« -/
theorem primer1_odgovor : {x : ℝ | 4 - x ^ 2 > 0 ∧ x + 1 ≥ 0} = Set.Ico (-1) 2 := by
  ext x
  rw [Set.mem_ofPred_eq, p1l]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, h1.2⟩
  · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, by linarith⟩

/-- Zamenjava območja in zaloge pri inverzu.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer2-formula
besedilo: »Velja $D_{f^{-1}} = Z_f$ in $Z_{f^{-1}} = D_f$.« -/
theorem primer2_formula (f g : ℝ → ℝ) (D : Set ℝ) (h : ∀ x ∈ D, g (f x) = x) : g '' (f '' D) = D := (graf_inverza f g D h 0 0).2.1

example := primer2_formula id id Set.univ fun _ _ => rfl

/-- pomozno -/
theorem p2r {x y : ℝ} (hx : x ≠ 3) : y = (2 * x + 1) / (x - 3) ↔ y * (x - 3) = 2 * x + 1 := by
  rw [eq_div_iff (sub_ne_zero.mpr hx)]

/-- Množenje z x − 3.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer2-mnozenje
besedilo: »Zapišemo $y = \dfrac{2x + 1}{x - 3}$ in pomnožimo z $x - 3$: $y(x - 3) = 2x + 1$.« -/
theorem primer2_mnozenje (x y : ℝ) (hx : x ≠ 3) : y = (2 * x + 1) / (x - 3) ↔ y * (x - 3) = 2 * x + 1 := p2r hx

example := primer2_mnozenje 4 9 (by norm_num)

/-- Ureditev.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer2-ureditev
besedilo: »Uredimo: $yx - 3y = 2x + 1$, torej $x(y - 2) = 3y + 1$.« -/
theorem primer2_ureditev (x y : ℝ) : (y * (x - 3) = 2 * x + 1 ↔ y * x - 3 * y = 2 * x + 1) ∧ (y * x - 3 * y = 2 * x + 1 ↔ x * (y - 2) = 3 * y + 1) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- pomozno -/
theorem p2i {x y : ℝ} (hx : x ≠ 3) (hy : y ≠ 2) : y = (2 * x + 1) / (x - 3) ↔ x = (3 * y + 1) / (y - 2) := by
  rw [p2r hx, eq_div_iff (sub_ne_zero.mpr hy)]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem p2n {x : ℝ} (hx : x ≠ 3) : (2 * x + 1) / (x - 3) ≠ 2 := fun h => by
  have := (p2r hx).mp h.symm
  linarith

/-- pomozno -/
theorem p2m {y : ℝ} (hy : y ≠ 2) : (3 * y + 1) / (y - 2) ≠ 3 := fun h => by
  rw [div_eq_iff (sub_ne_zero.mpr hy)] at h
  linarith

/-- pomozno -/
theorem p2z : (fun x : ℝ => (2 * x + 1) / (x - 3)) '' {x | x ≠ 3} = {y | y ≠ 2} := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩; exact p2n hx
  · intro hy; exact ⟨(3 * y + 1) / (y - 2), p2m hy, ((p2i (p2m hy) hy).mpr rfl).symm⟩

/-- Rešitev za x, injektivnost, zaloga vrednosti ℝ ∖ {2}.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer2-resitev
besedilo: »Za $y \neq 2$ dobimo natanko eno rešitev $x = \dfrac{3y + 1}{y - 2}$. Ker ima vsaka vrednost $y$ največ en $x$, je $f$ injektivna. Vrednosti $y = 2$ funkcija ne zavzame (enačba $0 = 7$ nima rešitve), zato je $Z_f = \mathbb{R} \setminus \{2\}$.« -/
theorem primer2_resitev : (∀ y : ℝ, y ≠ 2 → ∀ x : ℝ, x * (y - 2) = 3 * y + 1 ↔ x = (3 * y + 1) / (y - 2)) ∧
    Set.InjOn (fun x : ℝ => (2 * x + 1) / (x - 3)) {x | x ≠ 3} ∧ (¬ ∃ x : ℝ, x * (2 - 2) = 3 * 2 + 1) ∧ (3 : ℝ) * 2 + 1 = 7 ∧
    (fun x : ℝ => (2 * x + 1) / (x - 3)) '' {x | x ≠ 3} = {y | y ≠ 2} := by
  refine ⟨fun y hy x => (eq_div_iff (sub_ne_zero.mpr hy)).symm, fun a ha b hb h => ?_, fun ⟨x, h⟩ => by norm_num at h, by norm_num, p2z⟩
  simp only at h
  rw [(p2i ha (p2n ha)).mp rfl, h]; exact ((p2i hb (p2n hb)).mp rfl).symm

example := primer2_resitev.1 9 (by norm_num)

/-- Inverzna funkcija.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer2-inverz
besedilo: »$f^{-1}(x) = \dfrac{3x + 1}{x - 2}$.« -/
theorem primer2_inverz (x y : ℝ) (hx : x ≠ 2) (hy : y ≠ 3) : x = (2 * y + 1) / (y - 3) ↔ y = (3 * x + 1) / (x - 2) := p2i hy hx

example := primer2_inverz 9 4 (by norm_num) (by norm_num)

/-- Preizkus.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer2-preizkus
besedilo: »Preizkus: $f(4) = \frac{9}{1} = 9$ in $f^{-1}(9) = \frac{28}{7} = 4$.« -/
theorem primer2_preizkus : ((2 : ℝ) * 4 + 1) / (4 - 3) = 9 / 1 ∧ (9 : ℝ) / 1 = 9 ∧ ((3 : ℝ) * 9 + 1) / (9 - 2) = 28 / 7 ∧ (28 : ℝ) / 7 = 4 := by norm_num

/-- Odgovor primera 2.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer2-odgovor
besedilo: »Odgovor: $f^{-1}(x) = \dfrac{3x + 1}{x - 2}$, $D_{f^{-1}} = \mathbb{R} \setminus \{2\}$ in $Z_{f^{-1}} = \mathbb{R} \setminus \{3\}$« -/
theorem primer2_odgovor : (∀ x : ℝ, x ≠ 3 → (3 * ((2 * x + 1) / (x - 3)) + 1) / ((2 * x + 1) / (x - 3) - 2) = x) ∧
    (∀ y : ℝ, y ≠ 2 → (2 * ((3 * y + 1) / (y - 2)) + 1) / ((3 * y + 1) / (y - 2) - 3) = y) ∧
    (fun x : ℝ => (2 * x + 1) / (x - 3)) '' {x | x ≠ 3} = {y | y ≠ 2} ∧ (fun x : ℝ => (3 * x + 1) / (x - 2)) '' {x | x ≠ 2} = {y | y ≠ 3} := by
  refine ⟨fun x hx => ((p2i hx (p2n hx)).mp rfl).symm, fun y hy => ((p2i (p2m hy) hy).mpr rfl).symm, p2z, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩; exact p2m hx
  · intro hy; exact ⟨(2 * y + 1) / (y - 3), p2n hy, ((p2i hy (p2n hy)).mp rfl).symm⟩

example := primer2_odgovor.1 4 (by norm_num)
example := primer2_odgovor.2.1 9 (by norm_num)

/-! ## Primer 3 -/

/-- pomozno -/
theorem p3i (c₀ k c t : ℝ) (h0 : 0 < c₀) (hk : 0 < k) (hc : 0 < c) : c = c₀ * exp (-k * t) ↔ t = 1 / k * log (c₀ / c) := by
  rw [log_div h0.ne' hc.ne']
  constructor
  · intro h
    rw [h, log_mul h0.ne' (exp_pos _).ne', log_exp]; field_simp; ring
  · intro h
    have : -k * t = log c - log c₀ := by rw [h]; field_simp; ring
    rw [this, exp_sub, exp_log hc, exp_log h0]; field_simp

/-- pomozno -/
theorem p3r (c₀ k t : ℝ) (h0 : 0 < c₀) (hk : 0 < k) : c₀ / 2 = c₀ * exp (-k * t) ↔ t = log 2 / k := by
  rw [p3i c₀ k _ t h0 hk (by positivity), show c₀ / (c₀ / 2) = 2 by field_simp]
  constructor <;> intro h <;> rw [h] <;> ring

/-- Formule primera 3.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-formule
besedilo: »Kvocient meritev: $\dfrac{c(t_1)}{c(t_2)} = e^{k(t_2 - t_1)}$. Logaritem je inverz eksponentne funkcije: $e^{u} = v \iff u = \ln v$. Torej iz $c = c_0 e^{-kt}$ sledi $t = \dfrac{1}{k} \ln \dfrac{c_0}{c}$ in $t_{1/2} = \dfrac{\ln 2}{k}$.« -/
theorem primer3_formule (c₀ k t₁ t₂ : ℝ) (h0 : 0 < c₀) (hk : 0 < k) : c₀ * exp (-k * t₁) / (c₀ * exp (-k * t₂)) = exp (k * (t₂ - t₁)) ∧
    (∀ u v : ℝ, 0 < v → (exp u = v ↔ u = log v)) ∧ (∀ c t : ℝ, 0 < c → c = c₀ * exp (-k * t) → t = 1 / k * log (c₀ / c)) ∧
    ∀ t : ℝ, c₀ / 2 = c₀ * exp (-k * t) ↔ t = log 2 / k := by
  refine ⟨?_, fun u v hv => ⟨fun h => by rw [← h, log_exp], fun h => by rw [h, exp_log hv]⟩, fun c t hc => (p3i c₀ k c t h0 hk hc).mp,
    fun t => p3r c₀ k t h0 hk⟩
  rw [mul_div_mul_left _ _ h0.ne', ← exp_sub]; congr 1; ring

example := primer3_formule 1 1 0 1 one_pos one_pos
example := (primer3_formule 1 1 0 1 one_pos one_pos).2.1 0 1 one_pos
example := (primer3_formule 1 1 0 1 one_pos one_pos).2.2.1 1 0 one_pos (by simp)

/-- pomozno -/
theorem p3e (c₀ k : ℝ) (_h0 : 0 < c₀) (h1 : c₀ * exp (-k * 5) = 0.64) (h2 : c₀ * exp (-k * 20) = 0.32) : exp (15 * k) = 2 := by
  have e : c₀ * exp (-k * 5) = c₀ * exp (-k * 20) * exp (15 * k) := by rw [mul_assoc, ← exp_add]; ring_nf
  rw [h1, h2] at e; linarith

/-- pomozno -/
theorem p3k (c₀ k : ℝ) (h0 : 0 < c₀) (h1 : c₀ * exp (-k * 5) = 0.64) (h2 : c₀ * exp (-k * 20) = 0.32) :
    k = log 2 / 15 ∧ c₀ = 0.64 * 2 ^ (1 / 3 : ℝ) := by
  have e := p3e c₀ k h0 h1 h2
  have hk : k = log 2 / 15 := by rw [← e, log_exp]; ring
  refine ⟨hk, ?_⟩
  have : (2 : ℝ) ^ (1 / 3 : ℝ) = exp (k * 5) := by rw [rpow_def_of_pos two_pos, hk]; congr 1; ring
  rw [this, ← h1, mul_assoc, ← exp_add]; ring_nf; simp

/-- Zgled: k = ln 2/15 in c₀ = 0,64 · 2^(1/3) res ustrezata meritvama.
pomozno -/
theorem p3z : 0.64 * (2 : ℝ) ^ (1 / 3 : ℝ) * exp (-(log 2 / 15) * 5) = 0.64 ∧ 0.64 * (2 : ℝ) ^ (1 / 3 : ℝ) * exp (-(log 2 / 15) * 20) = 0.32 := by
  rw [rpow_def_of_pos two_pos]
  constructor
  · rw [mul_assoc, ← exp_add, show log 2 * (1 / 3) + -(log 2 / 15) * 5 = 0 by ring, exp_zero, mul_one]
  · rw [mul_assoc, ← exp_add, show log 2 * (1 / 3) + -(log 2 / 15) * 20 = -log 2 by ring, exp_neg, exp_log two_pos]; norm_num

/-- Kvocient meritev.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-kvocient
besedilo: »Meritvi delimo, da se neznani $c_0$ okrajša: $\dfrac{c(t_1)}{c(t_2)} = \dfrac{c_0 e^{-kt_1}}{c_0 e^{-kt_2}} = e^{k(t_2 - t_1)}$, torej $e^{15k} = \dfrac{0{,}64}{0{,}32} = 2$ ($k$ v $\mathrm{min^{-1}}$).« -/
theorem primer3_kvocient (c₀ k : ℝ) (h0 : 0 < c₀) (h1 : c₀ * exp (-k * 5) = 0.64) (h2 : c₀ * exp (-k * 20) = 0.32) :
    (∀ t₁ t₂ : ℝ, c₀ * exp (-k * t₁) / (c₀ * exp (-k * t₂)) = exp (k * (t₂ - t₁))) ∧ exp (15 * k) = 0.64 / 0.32 ∧ (0.64 : ℝ) / 0.32 = 2 := by
  refine ⟨fun t₁ t₂ => ?_, by rw [p3e c₀ k h0 h1 h2]; norm_num, by norm_num⟩
  rw [mul_div_mul_left _ _ h0.ne', ← exp_sub]; congr 1; ring

example := primer3_kvocient _ _ (by positivity) p3z.1 p3z.2

/-- pomozno -/
theorem kpri : |log 2 / 15 - 0.0462| < 0.00005 := by rw [abs_lt]; constructor <;> linarith [l2.1, l2.2]

/-- Konstanta hitrosti.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-konstanta
besedilo: »Logaritmiramo, ker je $\ln$ inverz funkcije $e^x$: $15k = \ln 2$, zato $k = \dfrac{0{,}6931}{15\,\mathrm{min}} \approx 0{,}0462\,\mathrm{min^{-1}}$.« -/
theorem primer3_konstanta (c₀ k : ℝ) (h0 : 0 < c₀) (h1 : c₀ * exp (-k * 5) = 0.64) (h2 : c₀ * exp (-k * 20) = 0.32) :
    15 * k = log 2 ∧ |log 2 - 0.6931| < 0.00005 ∧ k = log 2 / 15 ∧ |k - 0.0462| < 0.00005 := by
  have h := (p3k c₀ k h0 h1 h2).1
  exact ⟨by rw [h]; ring, by rw [abs_lt]; constructor <;> linarith [l2.1, l2.2], h, by rw [h]; exact kpri⟩

example := primer3_konstanta _ _ (by positivity) p3z.1 p3z.2

/-- Razpolovni čas.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-razpolovni
besedilo: »Razpolovni čas: iz $\frac{c_0}{2} = c_0 e^{-kt_{1/2}}$ sledi $t_{1/2} = \dfrac{\ln 2}{k} = 15\,\mathrm{min}$. To kažeta že meritvi: v $15\,\mathrm{min}$ je koncentracija padla na polovico. Neodvisen je od $c_0$.« -/
theorem primer3_razpolovni : (∀ c₀ k t : ℝ, 0 < c₀ → 0 < k → (c₀ / 2 = c₀ * exp (-k * t) ↔ t = log 2 / k)) ∧ log 2 / (log 2 / 15) = 15 ∧
    (0.32 : ℝ) = 0.64 / 2 ∧ (20 : ℝ) - 5 = 15 := by
  have : log 2 ≠ 0 := by linarith [l2.1]
  exact ⟨p3r, by field_simp, by norm_num, by norm_num⟩

example := primer3_razpolovni.1 1 1 1 one_pos one_pos

/-- pomozno -/
theorem kub : 1.2599 < (2 : ℝ) ^ (1 / 3 : ℝ) ∧ (2 : ℝ) ^ (1 / 3 : ℝ) < 1.26 := by
  have h : ((2 : ℝ) ^ (1 / 3 : ℝ)) ^ 3 = 2 := by rw [← rpow_natCast, ← rpow_mul (by norm_num)]; norm_num
  have h0 : (0 : ℝ) < 2 ^ (1 / 3 : ℝ) := by positivity
  exact ⟨lt_of_pow_lt_pow_left₀ 3 h0.le (by rw [h]; norm_num), lt_of_pow_lt_pow_left₀ 3 (by norm_num) (by rw [h]; norm_num)⟩

/-- pomozno -/
theorem c0pri : |0.64 * (2 : ℝ) ^ (1 / 3 : ℝ) - 0.806| < 0.0005 := by rw [abs_lt]; constructor <;> linarith [kub.1, kub.2]

/-- Začetna koncentracija.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-zacetna
besedilo: »Začetna koncentracija iz prve meritve: $c_0 = c(t_1)\, e^{kt_1}$, kjer je $e^{5k} = 2^{5/15} = 2^{1/3} \approx 1{,}260$, torej $c_0 \approx 0{,}64 \cdot 1{,}260\,\mathrm{mol/L} \approx 0{,}806\,\mathrm{mol/L}$.« -/
theorem primer3_zacetna (c₀ k : ℝ) (h0 : 0 < c₀) (h1 : c₀ * exp (-k * 5) = 0.64) (h2 : c₀ * exp (-k * 20) = 0.32) :
    c₀ = 0.64 * exp (k * 5) ∧ exp (5 * k) = 2 ^ (5 / 15 : ℝ) ∧ (2 : ℝ) ^ (5 / 15 : ℝ) = 2 ^ (1 / 3 : ℝ) ∧ |(2 : ℝ) ^ (1 / 3 : ℝ) - 1.260| < 0.0005 ∧
    |c₀ - 0.806| < 0.0005 := by
  obtain ⟨hk, hc⟩ := p3k c₀ k h0 h1 h2
  refine ⟨by rw [← h1, mul_assoc, ← exp_add]; ring_nf; simp, by rw [rpow_def_of_pos two_pos, hk]; congr 1; ring, by norm_num,
    by rw [abs_lt]; constructor <;> linarith [kub.1, kub.2], by rw [hc]; exact c0pri⟩

example := primer3_zacetna _ _ (by positivity) p3z.1 p3z.2

/-- pomozno -/
theorem p3zal (c₀ k : ℝ) (h0 : 0 < c₀) (hk : 0 < k) : StrictAntiOn (fun t => c₀ * exp (-k * t)) (Set.Ici 0) ∧
    (fun t => c₀ * exp (-k * t)) '' Set.Ici 0 = Set.Ioc 0 c₀ := by
  refine ⟨fun a _ b _ hab => mul_lt_mul_of_pos_left (exp_lt_exp.mpr (by nlinarith)) h0, ?_⟩
  ext c
  constructor
  · rintro ⟨t, ht, rfl⟩
    have ht : 0 ≤ t := ht
    exact ⟨by positivity, mul_le_of_le_one_right h0.le (exp_le_one_iff.mpr (by nlinarith))⟩
  · rintro ⟨h1, h2⟩
    refine ⟨1 / k * log (c₀ / c), ?_, ((p3i c₀ k c _ h0 hk h1).mpr rfl).symm⟩
    have : 0 ≤ log (c₀ / c) := log_nonneg ((one_le_div h1).mpr h2)
    exact Set.mem_Ici.mpr (by positivity)

/-- Inverzna funkcija t(c).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-inverzna
besedilo: »Inverzna funkcija: iz $\frac{c}{c_0} = e^{-kt}$ z logaritmiranjem $t(c) = \dfrac{1}{k} \ln \dfrac{c_0}{c}$. Ker je $c(t)$ za $t \ge 0$ strogo padajoča z zalogo vrednosti $(0, c_0]$, je $t(c)$ definirana za $0 < c \le c_0$.« -/
theorem primer3_inverzna (c₀ k : ℝ) (h0 : 0 < c₀) (hk : 0 < k) : (∀ c t : ℝ, 0 < c → (c / c₀ = exp (-k * t) ↔ t = 1 / k * log (c₀ / c))) ∧
    StrictAntiOn (fun t => c₀ * exp (-k * t)) (Set.Ici 0) ∧ (fun t => c₀ * exp (-k * t)) '' Set.Ici 0 = Set.Ioc 0 c₀ := by
  refine ⟨fun c t hc => ?_, p3zal c₀ k h0 hk⟩
  rw [← p3i c₀ k c t h0 hk hc, div_eq_iff h0.ne', mul_comm]

example := primer3_inverzna 1 1 one_pos one_pos
example := (primer3_inverzna 1 1 one_pos one_pos).1 1 0 one_pos

/-- pomozno -/
theorem t50 : 1 / (log 2 / 15) * log (0.64 * 2 ^ (1 / 3 : ℝ) / 0.08) = 50 := by
  have h : log 2 ≠ 0 := by linarith [l2.1]
  rw [show 0.64 * (2 : ℝ) ^ (1 / 3 : ℝ) / 0.08 = 2 ^ 3 * 2 ^ (1 / 3 : ℝ) by ring, log_mul (by norm_num) (by positivity), log_pow, log_rpow two_pos]
  field_simp; norm_num

/-- Čas, ko je c = 0,08 (zaokroženi vmesni vrednosti; natančna vrednost je 50).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-cas
besedilo: »Za $c = 0{,}08\,\mathrm{mol/L}$: $\dfrac{1}{k} = \dfrac{15\,\mathrm{min}}{\ln 2} \approx 21{,}64\,\mathrm{min}$ in $\ln\dfrac{0{,}806}{0{,}08} \approx 2{,}310$, torej $t \approx 21{,}64 \cdot 2{,}310\,\mathrm{min} \approx 50{,}0\,\mathrm{min}$.« -/
theorem primer3_cas : 1 / (log 2 / 15) = 15 / log 2 ∧ |15 / log 2 - 21.64| < 0.005 ∧ |log (0.806 / 0.08) - 2.310| < 0.001 ∧
    |21.64 * 2.310 - (50.0 : ℝ)| < 0.05 ∧ 1 / (log 2 / 15) * log (0.64 * 2 ^ (1 / 3 : ℝ) / 0.08) = 50 := by
  have h := l2
  have h0 : 0 < log 2 := by linarith [h.1]
  refine ⟨by field_simp, ?_, ?_, by norm_num [abs_lt], t50⟩
  · have a1 : 21.635 < 15 / log 2 := by rw [lt_div_iff₀ h0]; linarith [h.2]
    have a2 : 15 / log 2 < 21.645 := by rw [div_lt_iff₀ h0]; linarith [h.1]
    rw [abs_lt]; constructor <;> linarith
  · have a1 := ln1 (x := 1.259375) (p := 52) (q := 157) (by norm_num) (by norm_num)
    have a2 := ln2 (x := 1.259375) (p := 1) (q := 3) (by norm_num) (by norm_num)
    have a3 : log (0.806 / 0.08) = 3 * log 2 + log 1.259375 := by
      rw [show (0.806 / 0.08 : ℝ) = 2 ^ 3 * 1.259375 by norm_num, log_mul (by norm_num) (by norm_num), log_pow]; norm_num
    rw [a3]
    norm_num at a1 a2 ⊢
    rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Preizkus z razpolovnimi časi.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-preizkus
besedilo: »Preizkus brez kalkulatorja: od $0{,}32$ do $0{,}08\,\mathrm{mol/L}$ koncentracija pade na četrtino, torej v dveh razpolovnih časih: $20\,\mathrm{min} + 2 \cdot 15\,\mathrm{min} = 50\,\mathrm{min}$ ✓.« -/
theorem primer3_preizkus : (0.08 : ℝ) = 0.32 / 4 ∧ (0.32 : ℝ) / 4 = 0.32 * (1 / 2) ^ 2 ∧ (20 : ℝ) + 2 * 15 = 50 := by norm_num

/-- Odgovor primera 3.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer3-odgovor
besedilo: »Odgovor: $k \approx 0{,}0462\,\mathrm{min^{-1}}$, razpolovni čas je $15\,\mathrm{min}$, začetna koncentracija približno $0{,}806\,\mathrm{mol/L}$, $t(c) = \frac{1}{k}\ln\frac{c_0}{c}$ za $0 < c \le c_0$, koncentracija $0{,}08\,\mathrm{mol/L}$ pa je dosežena po $50\,\mathrm{min}$.« -/
theorem primer3_odgovor (c₀ k : ℝ) (h0 : 0 < c₀) (h1 : c₀ * exp (-k * 5) = 0.64) (h2 : c₀ * exp (-k * 20) = 0.32) :
    |k - 0.0462| < 0.00005 ∧ log 2 / k = 15 ∧ |c₀ - 0.806| < 0.0005 ∧
    (∀ c t : ℝ, c ∈ Set.Ioc 0 c₀ → (c = c₀ * exp (-k * t) ↔ t = 1 / k * log (c₀ / c))) ∧ ∀ t : ℝ, 0.08 = c₀ * exp (-k * t) ↔ t = 50 := by
  obtain ⟨hk, hc⟩ := p3k c₀ k h0 h1 h2
  have hp : 0 < k := by rw [hk]; linarith [l2.1]
  refine ⟨by rw [hk]; exact kpri, by rw [hk]; exact primer3_razpolovni.2.1, by rw [hc]; exact c0pri, fun c t h => p3i c₀ k c t h0 hp h.1, fun t => ?_⟩
  rw [p3i c₀ k _ t h0 hp (by norm_num), hk, hc, t50]

example := primer3_odgovor _ _ (by positivity) p3z.1 p3z.2
example := (primer3_odgovor _ _ (by positivity) p3z.1 p3z.2).2.2.2.1 0.32 20 ⟨by norm_num, by linarith [kub.1]⟩

/-! ## Primer 4 -/

/-- eᵘ = v ⟺ u = ln v.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer4-formula
besedilo: »$e^{u} = v \iff u = \ln v$ za $v > 0$.« -/
theorem primer4_formula (u v : ℝ) (hv : 0 < v) : exp u = v ↔ u = log v := (primer3_formule 1 1 0 1 one_pos one_pos).2.1 u v hv

example := primer4_formula 0 1 one_pos

/-- Osamitev eksponentne funkcije (Q v odstotkih).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer4-osamitev
besedilo: »Delimo s $100\,\%$ in osamimo eksponentno funkcijo: $e^{-t/30} = 1 - \frac{Q}{100\,\%}$.« -/
theorem primer4_osamitev (Q t : ℝ) : Q = 100 * (1 - exp (-t / 30)) ↔ exp (-t / 30) = 1 - Q / 100 := by
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem p4i (Q t : ℝ) (hQ : Q < 100) : Q = 100 * (1 - exp (-t / 30)) ↔ t = -30 * log (1 - Q / 100) := by
  rw [primer4_osamitev, primer4_formula _ _ (by linarith)]
  constructor <;> intro h <;> linarith

/-- Logaritmiranje.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer4-logaritmiranje
besedilo: »Logaritmiramo, ker je $\ln$ inverz funkcije $e^x$: $-\frac{t}{30} = \ln\left(1 - \frac{Q}{100\,\%}\right)$, torej $t(Q) = -30\,\mathrm{min} \cdot \ln\left(1 - \frac{Q}{100\,\%}\right)$.« -/
theorem primer4_logaritmiranje (Q t : ℝ) (hQ : Q < 100) : (exp (-t / 30) = 1 - Q / 100 ↔ -(t / 30) = log (1 - Q / 100)) ∧
    (Q = 100 * (1 - exp (-t / 30)) ↔ t = -30 * log (1 - Q / 100)) :=
  ⟨by rw [primer4_formula _ _ (by linarith), neg_div], p4i Q t hQ⟩

example := primer4_logaritmiranje 80 1 (by norm_num)

/-- 80 % po približno 48,3 min; 100 % nikoli; območje 0 ≤ Q < 100.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#primer4-odgovor
besedilo: »$t = -30\,\mathrm{min} \cdot \ln 0{,}2 = 30\,\mathrm{min} \cdot \ln 5 \approx 48{,}3\,\mathrm{min}$. Funkcija $t(Q)$ je definirana le za $0 \le Q < 100\,\%$: pri $Q = 100\,\%$ bi dobili $\ln 0$, ki ne obstaja, zato baterija v tem modelu polna nikoli ne postane, le vse počasneje se ji približuje.« -/
theorem primer4_odgovor : -30 * log 0.2 = 30 * log 5 ∧ |30 * log 5 - 48.3| < 0.05 ∧ (∀ t : ℝ, 80 = 100 * (1 - exp (-t / 30)) ↔ t = -30 * log 0.2) ∧
    (fun t => 100 * (1 - exp (-t / 30))) '' Set.Ici 0 = Set.Ico 0 100 ∧ ¬ ∃ t : ℝ, 100 * (1 - exp (-t / 30)) = 100 := by
  refine ⟨?_, ?_, fun t => ?_, ?_, ?_⟩
  · rw [show (0.2 : ℝ) = 5⁻¹ by norm_num, log_inv]; ring
  · have a1 := ln1 (x := 5) (p := 65) (q := 28) (by norm_num) (by norm_num)
    have a2 := ln2 (x := 5) (p := 72) (q := 31) (by norm_num) (by norm_num)
    norm_num at a1 a2
    rw [abs_lt]; constructor <;> linarith [l2.1, l2.2]
  · rw [p4i 80 t (by norm_num)]; norm_num
  · ext Q
    constructor
    · rintro ⟨t, ht, rfl⟩
      have ht : 0 ≤ t := ht
      have h1 : exp (-t / 30) ≤ 1 := exp_le_one_iff.mpr (by linarith)
      have h2 := exp_pos (-t / 30)
      exact ⟨by linarith, by linarith⟩
    · rintro ⟨h1, h2⟩
      refine ⟨-30 * log (1 - Q / 100), ?_, ((p4i Q _ h2).mpr rfl).symm⟩
      have : log (1 - Q / 100) ≤ 0 := log_nonpos (by linarith) (by linarith)
      exact Set.mem_Ici.mpr (by linarith)
  · rintro ⟨t, h⟩; linarith [exp_pos (-t / 30)]

/-! ## Pogoste napake -/

/-- pomozno -/
theorem s56 : sin (5 * π / 6) = 1 / 2 := by
  rw [show 5 * π / 6 = π - π / 6 by ring, sin_pi_sub, sin_pi_div_six]

/-- pomozno -/
theorem as12 : arcsin (1 / 2) = π / 6 := by
  rw [← sin_pi_div_six, arcsin_sin (by linarith [pi_pos]) (by linarith [pi_pos])]

/-- Inverz eˣ je ln x, ne e⁻ˣ.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#napaka-inverz
besedilo: »**Zamenjava $f^{-1}(x)$ in $\frac{1}{f(x)}$.** Za $f(x) = e^x$ je $f^{-1}(x) = \ln x$, ne $e^{-x}$. Oznaka $^{-1}$ pri funkciji pomeni obrat, ne recipročne vrednosti.« -/
theorem napaka_inverz : (∀ x : ℝ, log (exp x) = x) ∧ (∀ y : ℝ, 0 < y → exp (log y) = y) ∧ (∀ x : ℝ, 1 / exp x = exp (-x)) ∧ ∃ x : ℝ, 0 < x ∧ log x ≠ exp (-x) :=
  ⟨log_exp, fun _ h => exp_log h, fun x => by rw [exp_neg, one_div], 1, one_pos, by rw [log_one]; exact (exp_pos _).ne⟩

example := napaka_inverz.2.1 1 one_pos

/-- √x ni inverz x² na vsem ℝ.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#napaka-zozitev
besedilo: »**Pozabljeno zoževanje.** Študent zapiše, da je $\sqrt{x}$ inverz $x^2$ na vsem $\mathbb{R}$. Funkcija $x^2$ na $\mathbb{R}$ ni injektivna, zato inverza nima; zožiti jo moramo na $[0, \infty)$.« -/
theorem napaka_zozitev : ¬ Function.Injective (fun x : ℝ => x ^ 2) ∧ (¬ ∃ g : ℝ → ℝ, ∀ x : ℝ, g (x ^ 2) = x) ∧ ∀ x ∈ Set.Ici (0 : ℝ), √(x ^ 2) = x := by
  refine ⟨fun h => ?_, niinv, korkv.2.1⟩
  have := h (show (fun x : ℝ => x ^ 2) 1 = (fun x : ℝ => x ^ 2) (-1) by norm_num)
  norm_num at this

example := napaka_zozitev.2.2 1 (Set.mem_Ici.mpr zero_le_one)

/-- Napačna pravila za logaritme (protiprimera) in število podvojitev.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#napaka-logaritmi
besedilo: »**Napačna pravila za logaritme.** $\ln(x + y) \neq \ln x + \ln y$ in $\ln(xy) \neq \ln x \cdot \ln y$. Pravilno: $\ln(xy) = \ln x + \ln y$; za vsoto ni preproste formule. Pazi tudi na osnovo: pri podvajanju je število korakov $\log_2 \frac{N}{N_0}$, ne $\ln \frac{N}{N_0}$.« -/
theorem napaka_logaritmi : log (1 + 1) ≠ log 1 + log 1 ∧ log (2 * 1) ≠ log 2 * log 1 ∧ (∀ x y : ℝ, 0 < x → 0 < y → log (x * y) = log x + log y) ∧
    (∀ N₀ N n : ℝ, 0 < N₀ → 0 < N → (N = N₀ * 2 ^ n ↔ n = logb 2 (N / N₀))) ∧ logb 2 2 ≠ log 2 := by
  have h := l2
  refine ⟨?_, ?_, fun x y hx hy => log_mul hx.ne' hy.ne', fun N₀ N n h0 hN => ?_, ?_⟩
  · rw [log_one, one_add_one_eq_two]; intro e; linarith [h.1]
  · rw [log_one, mul_one, mul_zero]; intro e; linarith [h.1]
  · rw [lgi two_pos (by norm_num) _ _ (by positivity), eq_div_iff h0.ne', mul_comm, eq_comm]
  · rw [logb_self_eq_one one_lt_two]; intro e; linarith [h.2]

example := napaka_logaritmi.2.2.1 1 1 one_pos one_pos
example := napaka_logaritmi.2.2.2.1 1 2 1 one_pos two_pos

/-- arcsin(sin x) = x le na [−π/2, π/2].
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#napaka-arcsin
besedilo: »**$\arcsin(\sin x) = x$ za vse $x$.** To velja le za $x \in [-\frac{\pi}{2}, \frac{\pi}{2}]$. Na primer $\arcsin(\sin \frac{5\pi}{6}) = \frac{\pi}{6}$.« -/
theorem napaka_arcsin : (∀ x : ℝ, arcsin (sin x) = x ↔ x ∈ Set.Icc (-(π / 2)) (π / 2)) ∧ arcsin (sin (5 * π / 6)) = π / 6 :=
  ⟨asinsin, by rw [s56, as12]⟩

/-- Pogoji pri območju.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#napaka-obmocje
besedilo: »**Pozabljeni pogoji pri $D_f$.** Pri $\ln(x - 1)$ mora biti $x > 1$, ne $x \ge 1$; pri $\frac{1}{\sqrt{x}}$ mora biti $x > 0$.« -/
theorem napaka_obmocje (x : ℝ) : (0 < x - 1 ↔ x > 1) ∧ ¬ (0 < (1 : ℝ) - 1) ∧ ((0 ≤ x ∧ √x ≠ 0) ↔ x > 0) := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, ?_⟩
  constructor
  · rintro ⟨h1, h2⟩
    exact lt_of_le_of_ne h1 fun e => h2 (by rw [← e, Real.sqrt_zero])
  · intro h; exact ⟨h.le, (Real.sqrt_pos.mpr h).ne'⟩

/-! ## Povzetek -/

/-- Funkcija in zaloga.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#povzetek-funkcija
besedilo: »Funkcija vsakemu $x \in D_f$ priredi natanko eno vrednost; $Z_f$ je množica vseh vrednosti.« -/
theorem povzetek_funkcija (f : ℝ → ℝ) (D : Set ℝ) : (∀ x ∈ D, ∃! y, (x, y) ∈ graf f D) ∧ f '' D = {y | ∃ x ∈ D, f x = y} :=
  ⟨fun x hx => ⟨f x, ⟨hx, rfl⟩, fun _ h => h.2⟩, rfl⟩

example := (povzetek_funkcija id Set.univ).1 0 trivial

/-- Povzetek o inverzu.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#povzetek-inverz
besedilo: »Bijektivna funkcija ima inverz $f^{-1}$; $D$ in $Z$ zamenjata vlogi, graf se zrcali čez $y = x$. Neinjektivno funkcijo prej zožimo.« -/
theorem povzetek_inverz : (∀ f : ℝ → ℝ, Function.Bijective f → ∃ g : ℝ → ℝ, (∀ x, g (f x) = x) ∧ (∀ y, f (g y) = y) ∧
      ∀ a b : ℝ, (a, b) ∈ graf f Set.univ ↔ (b, a) ∈ graf g Set.univ) ∧
    (∀ (f g : ℝ → ℝ) (D : Set ℝ), (∀ x ∈ D, g (f x) = x) → g '' (f '' D) = D) ∧ (¬ ∃ g : ℝ → ℝ, ∀ x : ℝ, g (x ^ 2) = x) ∧
    ∀ x ∈ Set.Ici (0 : ℝ), √(x ^ 2) = x := by
  refine ⟨fun f hf => ?_, primer2_formula, niinv, korkv.2.1⟩
  obtain ⟨g, h1, h2⟩ := Function.bijective_iff_has_inverse.mp hf
  refine ⟨g, h1, h2, fun a b => ⟨?_, ?_⟩⟩
  · rintro ⟨_, h⟩; exact ⟨trivial, by simp only at h ⊢; rw [h, h1]⟩
  · rintro ⟨_, h⟩; exact ⟨trivial, by simp only at h ⊢; rw [h, h2]⟩

example := povzetek_inverz.1 id Function.bijective_id
example := povzetek_inverz.2.1 id id Set.univ fun _ _ => rfl
example := povzetek_inverz.2.2.2 1 (Set.mem_Ici.mpr zero_le_one)

/-- Eksponentna in logaritemska funkcija.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#povzetek-eksponentna
besedilo: »$a^x$: $D = \mathbb{R}$, $Z = (0, \infty)$; $\log_a x$ je njen inverz z $D = (0, \infty)$, $Z = \mathbb{R}$.« -/
theorem povzetek_eksponentna (a : ℝ) (ha : 0 < a) (h1 : a ≠ 1) : Set.range (fun x : ℝ => a ^ x) = Set.Ioi 0 ∧ (∀ x : ℝ, logb a (a ^ x) = x) ∧
    (∀ y ∈ Set.Ioi (0 : ℝ), a ^ logb a y = y) ∧ logb a '' Set.Ioi 0 = Set.univ :=
  ⟨ezal ha h1, fun _ => logb_rpow ha h1, fun _ hy => rpow_logb ha h1 hy, lzal ha h1⟩

example := povzetek_eksponentna 2 two_pos (by norm_num)
example := (povzetek_eksponentna 2 two_pos (by norm_num)).2.2.1 1 (Set.mem_Ioi.mpr one_pos)

/-- pomozno -/
theorem tanper {c : ℝ} (h0 : 0 < c) (h : ∀ x, tan (x + c) = tan x) : π ≤ c := by
  by_contra hc
  have := h 0
  rw [zero_add, tan_zero, tan_eq_sin_div_cos, div_eq_zero_iff] at this
  have hs := sin_pos_of_pos_of_lt_pi h0 (not_le.mp hc)
  have hz : cos c = 0 := this.resolve_left hs.ne'
  have h1 := h (π / 4)
  rw [tan_pi_div_four, tan_eq_sin_div_cos, sin_add, cos_add, hz, cos_pi_div_four, sin_pi_div_four] at h1
  have h2 : (0 : ℝ) < √2 / 2 := by positivity
  rw [mul_zero, zero_add, zero_sub, div_neg, div_self (by positivity)] at h1
  norm_num at h1

/-- Periodi in zalogi krožnih funkcij (perioda je najmanjša).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#povzetek-krozne
besedilo: »$\sin$, $\cos$: perioda $2\pi$, zaloga $[-1, 1]$; $\tan$: perioda $\pi$. Kote merimo v radianih.« -/
theorem povzetek_krozne : (Function.Periodic sin (2 * π) ∧ Function.Periodic cos (2 * π)) ∧ (Set.range sin = Set.Icc (-1) 1 ∧ Set.range cos = Set.Icc (-1) 1) ∧
    Function.Periodic tan π ∧ (∀ c : ℝ, 0 < c → Function.Periodic tan c → π ≤ c) ∧ (∀ c : ℝ, 0 < c → Function.Periodic cos c → 2 * π ≤ c) ∧
    ∀ c : ℝ, 0 < c → Function.Periodic sin c → 2 * π ≤ c := by
  have hc : ∀ c : ℝ, 0 < c → cos c = 1 → 2 * π ≤ c := by
    intro c h0 h
    obtain ⟨n, hn⟩ := (cos_eq_one_iff c).mp h
    have h1 : (0 : ℝ) < n := by
      by_contra hneg
      have : (n : ℝ) * (2 * π) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp hneg) (by positivity)
      linarith
    have h2 : (1 : ℝ) ≤ n := by exact_mod_cast (show (1 : ℤ) ≤ n by exact_mod_cast h1)
    nlinarith [pi_pos]
  refine ⟨⟨sin_periodic, cos_periodic⟩, ⟨range_sin, range_cos⟩, tan_periodic, fun c h0 h => tanper h0 h, fun c h0 h => hc c h0 ?_, fun c h0 h => hc c h0 ?_⟩
  · have := h 0; rwa [zero_add, cos_zero] at this
  · have := h (π / 2); rwa [add_comm, sin_add_pi_div_two, sin_pi_div_two] at this

example := povzetek_krozne.2.2.2.1 π pi_pos tan_periodic
example := povzetek_krozne.2.2.2.2.1 (2 * π) two_pi_pos cos_periodic
example := povzetek_krozne.2.2.2.2.2 (2 * π) two_pi_pos sin_periodic

/-- Zaloge ciklometričnih funkcij.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#povzetek-ciklometricne
besedilo: »$\arcsin\colon [-1,1] \to [-\frac{\pi}{2}, \frac{\pi}{2}]$, $\arccos\colon [-1,1] \to [0, \pi]$, $\arctan\colon \mathbb{R} \to (-\frac{\pi}{2}, \frac{\pi}{2})$.« -/
theorem povzetek_ciklometricne : arcsin '' Set.Icc (-1) 1 = Set.Icc (-(π / 2)) (π / 2) ∧ arccos '' Set.Icc (-1) 1 = Set.Icc 0 π ∧
    Set.range arctan = Set.Ioo (-(π / 2)) (π / 2) := ⟨arcsin_inverz.2.1.image_eq, arccos_inverz.2.1.image_eq, range_arctan⟩

/-- Definicije in dokaz arcsin x + arccos x = π/2.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#izpit-ciklometricne
besedilo: »definicije $\arcsin$, $\arccos$, $\arctan$ z definicijskimi območji in zalogami vrednosti ter dokaz $\arcsin x + \arccos x = \frac{\pi}{2}$;« -/
theorem izpit_ciklometricne : Set.BijOn arcsin (Set.Icc (-1) 1) (Set.Icc (-(π / 2)) (π / 2)) ∧ Set.BijOn arccos (Set.Icc (-1) 1) (Set.Icc 0 π) ∧
    Set.range arctan = Set.Ioo (-(π / 2)) (π / 2) ∧ ∀ x : ℝ, arcsin x + arccos x = π / 2 :=
  ⟨arcsin_inverz.2.1, arccos_inverz.2.1, range_arctan, vsac⟩

/-- ch² − sh² = 1.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#izpit-hiperbolicne
besedilo: »definiciji $\operatorname{sh}$ in $\operatorname{ch}$ ter dokaz $\operatorname{ch}^2 x - \operatorname{sh}^2 x = 1$.« -/
theorem izpit_hiperbolicne (x : ℝ) : sinh x = (exp x - exp (-x)) / 2 ∧ cosh x = (exp x + exp (-x)) / 2 ∧ cosh x ^ 2 - sinh x ^ 2 = 1 :=
  ⟨sinh_eq x, cosh_eq x, cosh_sq_sub_sinh_sq x⟩

/-! ## Naloga 1 -/

/-- f(x) = 1 + 2 arcsin((x − 3)/2). -/
noncomputable def f1 (x : ℝ) : ℝ := 1 + 2 * arcsin ((x - 3) / 2)

/-- g(x) = 3 + 2 sin((x − 1)/2). -/
noncomputable def g1 (x : ℝ) : ℝ := 3 + 2 * sin ((x - 1) / 2)

/-- pomozno -/
theorem n1d (x : ℝ) : (-1 ≤ (x - 3) / 2 ∧ (x - 3) / 2 ≤ 1) ↔ 1 ≤ x ∧ x ≤ 5 := by
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- pomozno -/
theorem n1gf {x : ℝ} (h : x ∈ Set.Icc (1 : ℝ) 5) : g1 (f1 x) = x := by
  have := (n1d x).mpr h
  unfold g1 f1
  rw [show (1 + 2 * arcsin ((x - 3) / 2) - 1) / 2 = arcsin ((x - 3) / 2) by ring, sin_arcsin this.1 this.2]; ring

/-- pomozno -/
theorem n1fg {y : ℝ} (h : y ∈ Set.Icc (1 - π) (1 + π)) : f1 (g1 y) = y := by
  unfold g1 f1
  rw [show (3 + 2 * sin ((y - 1) / 2) - 3) / 2 = sin ((y - 1) / 2) by ring, arcsin_sin (by linarith [h.1]) (by linarith [h.2])]; ring

/-- pomozno -/
theorem n1m (x : ℝ) : f1 x ∈ Set.Icc (1 - π) (1 + π) := by
  have := arcsin_mem_Icc ((x - 3) / 2)
  unfold f1; exact ⟨by linarith [this.1], by linarith [this.2]⟩

/-- pomozno -/
theorem n1n (y : ℝ) : g1 y ∈ Set.Icc (1 : ℝ) 5 := by
  unfold g1; exact ⟨by linarith [neg_one_le_sin ((y - 1) / 2)], by linarith [sin_le_one ((y - 1) / 2)]⟩

/-- pomozno -/
theorem n1z : f1 '' Set.Icc 1 5 = Set.Icc (1 - π) (1 + π) := by
  ext y; constructor
  · rintro ⟨x, _, rfl⟩; exact n1m x
  · intro hy; exact ⟨g1 y, n1n y, n1fg hy⟩

/-- pomozno -/
theorem n1zg : g1 '' Set.Icc (1 - π) (1 + π) = Set.Icc 1 5 := by
  ext y; constructor
  · rintro ⟨x, _, rfl⟩; exact n1n x
  · intro hy; exact ⟨f1 y, n1m y, n1gf hy⟩

/-- Območje.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-obmocje
besedilo: »$\arcsin$ je definiran na $[-1, 1]$: $-1 \le \frac{x - 3}{2} \le 1 \iff 1 \le x \le 5$, torej $D_f = [1, 5]$.« -/
theorem naloga1_obmocje (x : ℝ) : ((-1 ≤ (x - 3) / 2 ∧ (x - 3) / 2 ≤ 1) ↔ 1 ≤ x ∧ x ≤ 5) ∧ {x : ℝ | (x - 3) / 2 ∈ Set.Icc (-1 : ℝ) 1} = Set.Icc 1 5 :=
  ⟨n1d x, Set.ext n1d⟩

/-- Zaloga vrednosti.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-zaloga
besedilo: »Ko $x$ preteče $[1, 5]$, preteče $u = \frac{x - 3}{2}$ ves interval $[-1, 1]$, zato $\arcsin u$ preteče $[-\frac{\pi}{2}, \frac{\pi}{2}]$ in $Z_f = [1 - \pi, 1 + \pi] \approx [-2{,}14;\ 4{,}14]$.« -/
theorem naloga1_zaloga : (fun x : ℝ => (x - 3) / 2) '' Set.Icc 1 5 = Set.Icc (-1) 1 ∧ arcsin '' Set.Icc (-1) 1 = Set.Icc (-(π / 2)) (π / 2) ∧
    f1 '' Set.Icc 1 5 = Set.Icc (1 - π) (1 + π) ∧ |1 - π - -2.14| < 0.005 ∧ |1 + π - 4.14| < 0.005 := by
  refine ⟨?_, arcsin_inverz.2.1.image_eq, n1z, by rw [abs_lt]; constructor <;> linarith [pi_gt_d4, pi_lt_d4], by
    rw [abs_lt]; constructor <;> linarith [pi_gt_d4, pi_lt_d4]⟩
  ext u; constructor
  · rintro ⟨x, hx, rfl⟩; exact (n1d x).mpr hx
  · rintro ⟨h1, h2⟩; exact ⟨2 * u + 3, ⟨by linarith, by linarith⟩, by simp only; ring⟩

/-- Injektivnost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-injektivnost
besedilo: »Funkciji $u = \frac{x - 3}{2}$ in $\arcsin$ sta strogo naraščajoči, zato je kompozitum strogo naraščajoč in po izreku iz razlage injektiven. Kot preslikava $D_f \to Z_f$ je torej bijektivna.« -/
theorem naloga1_injektivnost : StrictMono (fun x : ℝ => (x - 3) / 2) ∧ StrictMonoOn arcsin (Set.Icc (-1) 1) ∧ StrictMonoOn f1 (Set.Icc 1 5) ∧
    Set.InjOn f1 (Set.Icc 1 5) ∧ Set.BijOn f1 (Set.Icc 1 5) (Set.Icc (1 - π) (1 + π)) := by
  have h : StrictMonoOn f1 (Set.Icc 1 5) := fun a ha b hb hab => by
    have := strictMonoOn_arcsin ((n1d a).mpr ha) ((n1d b).mpr hb) (by linarith)
    unfold f1; linarith
  exact ⟨fun a b hab => by simp only; linarith, strictMonoOn_arcsin, h, h.injOn, fun x _ => n1m x, h.injOn, n1z.ge⟩

/-- Izpeljava inverza.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-izpeljava
besedilo: »Iz $y = 1 + 2\arcsin\frac{x - 3}{2}$ sledi $\arcsin\frac{x - 3}{2} = \frac{y - 1}{2}$; za $y \in Z_f$ leži desna stran v $[-\frac{\pi}{2}, \frac{\pi}{2}]$. Na obeh straneh uporabimo $\sin$ in $\sin(\arcsin u) = u$: $\frac{x - 3}{2} = \sin\frac{y - 1}{2}$ in $x = 3 + 2\sin\frac{y - 1}{2}$.« -/
theorem naloga1_izpeljava (x y : ℝ) (hx : x ∈ Set.Icc (1 : ℝ) 5) (hy : y ∈ Set.Icc (1 - π) (1 + π)) :
    (y = 1 + 2 * arcsin ((x - 3) / 2) ↔ arcsin ((x - 3) / 2) = (y - 1) / 2) ∧ (y - 1) / 2 ∈ Set.Icc (-(π / 2)) (π / 2) ∧
    (arcsin ((x - 3) / 2) = (y - 1) / 2 ↔ (x - 3) / 2 = sin ((y - 1) / 2)) ∧ (y = 1 + 2 * arcsin ((x - 3) / 2) ↔ x = 3 + 2 * sin ((y - 1) / 2)) := by
  have h1 := (n1d x).mpr hx
  have h2 : (y - 1) / 2 ∈ Set.Icc (-(π / 2)) (π / 2) := ⟨by linarith [hy.1], by linarith [hy.2]⟩
  refine ⟨by constructor <;> intro h <;> linarith, h2, ⟨fun h => by rw [← h, sin_arcsin h1.1 h1.2], fun h => by rw [h, arcsin_sin h2.1 h2.2]⟩,
    ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [h]; exact (n1gf hx).symm
  · rw [h]; exact (n1fg hy).symm

example := naloga1_izpeljava 3 1 (by norm_num) (by constructor <;> linarith [pi_pos])

/-- Inverzna funkcija z območjem in zalogo.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-inverz
besedilo: »Preimenujemo spremenljivki: $f^{-1}(x) = 3 + 2\sin\dfrac{x - 1}{2}$, $D_{f^{-1}} = [1 - \pi, 1 + \pi]$, $Z_{f^{-1}} = [1, 5]$.« -/
theorem naloga1_inverz : (∀ x ∈ Set.Icc (1 : ℝ) 5, 3 + 2 * sin ((f1 x - 1) / 2) = x) ∧ (∀ x ∈ Set.Icc (1 - π) (1 + π), f1 (3 + 2 * sin ((x - 1) / 2)) = x) ∧
    (fun x => 3 + 2 * sin ((x - 1) / 2)) '' Set.Icc (1 - π) (1 + π) = Set.Icc 1 5 := ⟨fun _ h => n1gf h, fun _ h => n1fg h, n1zg⟩

example := naloga1_inverz.1 3 (by norm_num)
example := naloga1_inverz.2.1 1 (by constructor <;> linarith [pi_pos])

/-- pomozno -/
theorem k2 : 1.4142 < √2 ∧ √2 < 1.4143 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- pomozno -/
theorem n1e : 3 + 2 * sin (((1 + π / 2) - 1) / 2) = 3 + √2 := by
  rw [show ((1 + π / 2) - 1) / 2 = π / 4 by ring, sin_pi_div_four]; ring

/-- pomozno -/
theorem n1r (x : ℝ) (hx : x ∈ Set.Icc (1 : ℝ) 5) : f1 x = 1 + π / 2 ↔ x = 3 + √2 := by
  have hy : 1 + π / 2 ∈ Set.Icc (1 - π) (1 + π) := by constructor <;> linarith [pi_pos]
  constructor
  · intro h; rw [← n1gf hx, h]; exact n1e
  · intro h; rw [h, ← n1e]; exact n1fg hy

/-- Enačba.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-enacba
besedilo: »Enačba: $x = f^{-1}\left(1 + \frac{\pi}{2}\right) = 3 + 2\sin\frac{\pi}{4} = 3 + \sqrt{2} \approx 4{,}414$, kar leži v $D_f$.« -/
theorem naloga1_enacba : g1 (1 + π / 2) = 3 + 2 * sin (π / 4) ∧ 3 + 2 * sin (π / 4) = 3 + √2 ∧ |3 + √2 - 4.414| < 0.0005 ∧ 3 + √2 ∈ Set.Icc (1 : ℝ) 5 ∧
    ∀ x ∈ Set.Icc (1 : ℝ) 5, f1 x = 1 + π / 2 ↔ x = 3 + √2 := by
  have h := k2
  refine ⟨?_, by rw [sin_pi_div_four]; ring, by rw [abs_lt]; constructor <;> linarith, ⟨by linarith, by linarith⟩, n1r⟩
  unfold g1; rw [show ((1 + π / 2) - 1) / 2 = π / 4 by ring]

example := naloga1_enacba.2.2.2.2 3 (by norm_num)

/-- Preizkus.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-preizkus
besedilo: »Preizkus: $f(4) = 1 + 2\arcsin\frac{1}{2} = 1 + \frac{\pi}{3}$ in $f^{-1}\left(1 + \frac{\pi}{3}\right) = 3 + 2\sin\frac{\pi}{6} = 4$ ✓.« -/
theorem naloga1_preizkus : f1 4 = 1 + 2 * arcsin (1 / 2) ∧ 1 + 2 * arcsin (1 / 2) = 1 + π / 3 ∧ g1 (1 + π / 3) = 3 + 2 * sin (π / 6) ∧
    3 + 2 * sin (π / 6) = 4 := by
  refine ⟨by unfold f1; norm_num, by rw [as12]; ring, ?_, by rw [sin_pi_div_six]; norm_num⟩
  unfold g1; rw [show ((1 + π / 3) - 1) / 2 = π / 6 by ring]

/-- Odgovor naloge 1.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga1-odgovor
besedilo: »Odgovor: $D_f = [1, 5]$, $Z_f = [1 - \pi, 1 + \pi]$, $f^{-1}(x) = 3 + 2\sin\frac{x - 1}{2}$ na $[1 - \pi, 1 + \pi]$ z zalogo $[1, 5]$, rešitev enačbe je $x = 3 + \sqrt{2}$.« -/
theorem naloga1_odgovor : {x : ℝ | (x - 3) / 2 ∈ Set.Icc (-1 : ℝ) 1} = Set.Icc 1 5 ∧ f1 '' Set.Icc 1 5 = Set.Icc (1 - π) (1 + π) ∧
    (∀ x ∈ Set.Icc (1 : ℝ) 5, g1 (f1 x) = x) ∧ g1 '' Set.Icc (1 - π) (1 + π) = Set.Icc 1 5 ∧ ∀ x ∈ Set.Icc (1 : ℝ) 5, f1 x = 1 + π / 2 ↔ x = 3 + √2 :=
  ⟨Set.ext n1d, n1z, fun _ h => n1gf h, n1zg, n1r⟩

example := naloga1_odgovor.2.2.1 3 (by norm_num)
example := naloga1_odgovor.2.2.2.2 3 (by norm_num)

/-! ## Naloga 2 -/

/-- Kdaj obstaja inverz.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga2-inverz
besedilo: »$f\colon A \to B$ ima inverz $f^{-1}\colon B \to A$ natanko tedaj, ko je bijektivna, torej injektivna in surjektivna.« -/
theorem naloga2_inverz {A B : Type} (f : A → B) : ((∃ g : B → A, (∀ x, g (f x) = x) ∧ ∀ y, f (g y) = y) ↔ Function.Bijective f) ∧
    (Function.Bijective f ↔ Function.Injective f ∧ Function.Surjective f) := ⟨inverz_bijektivnost f, Iff.rfl⟩

/-- Injektivnost sh.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga2-injektivnost
besedilo: »Injektivnost: $e^x$ strogo narašča, $e^{-x}$ strogo pada, zato $\operatorname{sh} x = \frac{e^x - e^{-x}}{2}$ strogo narašča in je po izreku iz razlage injektivna.« -/
theorem naloga2_injektivnost : StrictMono exp ∧ StrictAnti (fun x : ℝ => exp (-x)) ∧ (∀ x : ℝ, sinh x = (exp x - exp (-x)) / 2) ∧ StrictMono sinh ∧
    Function.Injective sinh :=
  ⟨exp_strictMono, fun _ _ h => exp_lt_exp.mpr (neg_lt_neg h), sinh_eq, sinh_strictMono, sinh_injective⟩

/-- pomozno -/
theorem shk (x y : ℝ) : (exp x - exp (-x)) / 2 = y ↔ exp x ^ 2 - 2 * y * exp x - 1 = 0 := by
  have h := exp_pos x
  rw [exp_neg]
  constructor
  · intro e; rw [← e]; field_simp; ring
  · intro e; field_simp; linarith

/-- Kvadratna enačba za t = eˣ.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga2-kvadratna
besedilo: »Surjektivnost: za dani $y \in \mathbb{R}$ rešimo $\frac{e^x - e^{-x}}{2} = y$. Pomnožimo z $2e^x \neq 0$: $e^{2x} - 2y\,e^x - 1 = 0$, kar je kvadratna enačba $t^2 - 2yt - 1 = 0$ za $t = e^x$.« -/
theorem naloga2_kvadratna (x y : ℝ) : 2 * exp x ≠ 0 ∧ exp (2 * x) = exp x ^ 2 ∧ ((exp x - exp (-x)) / 2 = y ↔ exp (2 * x) - 2 * y * exp x - 1 = 0) ∧
    ((exp x - exp (-x)) / 2 = y ↔ exp x ^ 2 - 2 * y * exp x - 1 = 0) := by
  have e : exp (2 * x) = exp x ^ 2 := by rw [← exp_nat_mul]; norm_num
  exact ⟨by positivity, e, by rw [e, shk], shk x y⟩

/-- pomozno -/
theorem kvr (y t : ℝ) : t ^ 2 - 2 * y * t - 1 = 0 ↔ t = y + √(y ^ 2 + 1) ∨ t = y - √(y ^ 2 + 1) := by
  have h := Real.sq_sqrt (show 0 ≤ y ^ 2 + 1 by positivity)
  have e : t ^ 2 - 2 * y * t - 1 = (t - (y + √(y ^ 2 + 1))) * (t - (y - √(y ^ 2 + 1))) := by linear_combination h
  rw [e, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- pomozno -/
theorem kab (y : ℝ) : |y| < √(y ^ 2 + 1) := by
  rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_lt_sqrt (by positivity) (by linarith)

/-- Surjektivnost in bijektivnost sh.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga2-surjektivnost
besedilo: »Rešitvi sta $t = y \pm \sqrt{y^2 + 1}$. Ker je $\sqrt{y^2 + 1} > |y|$, je $y - \sqrt{y^2 + 1} < 0$ in odpade (saj $e^x > 0$), $y + \sqrt{y^2 + 1} > 0$ pa je dopustna. Za vsak $y$ torej obstaja $x = \ln\left(y + \sqrt{y^2 + 1}\right)$ z $\operatorname{sh} x = y$, zato je $\operatorname{sh}$ surjektivna in s tem bijektivna.« -/
theorem naloga2_surjektivnost (y : ℝ) : (∀ t : ℝ, t ^ 2 - 2 * y * t - 1 = 0 ↔ t = y + √(y ^ 2 + 1) ∨ t = y - √(y ^ 2 + 1)) ∧ √(y ^ 2 + 1) > |y| ∧
    y - √(y ^ 2 + 1) < 0 ∧ y + √(y ^ 2 + 1) > 0 ∧ sinh (log (y + √(y ^ 2 + 1))) = y ∧ Function.Surjective sinh ∧ Function.Bijective sinh :=
  ⟨kvr y, kab y, by linarith [kab y, le_abs_self y], by linarith [kab y, neg_abs_le y], by
    rw [show y ^ 2 + 1 = 1 + y ^ 2 by ring]; exact sinh_arsinh y, sinh_surjective, sinh_bijective⟩

/-- Formula za arsh.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga2-arsh
besedilo: »Preimenujemo spremenljivki: $\operatorname{arsh} x = \ln\left(x + \sqrt{x^2 + 1}\right)$ za vse $x \in \mathbb{R}$.« -/
theorem naloga2_arsh (x y : ℝ) : sinh y = x ↔ y = log (x + √(x ^ 2 + 1)) := by
  rw [show x ^ 2 + 1 = 1 + x ^ 2 by ring]
  constructor
  · intro h; rw [← h]; exact (arsinh_sinh y).symm
  · intro h; rw [h]; exact sinh_arsinh x

/-- pomozno -/
theorem k25 : √(9 / 16 + 1 : ℝ) = 5 / 4 := by rw [show (9 / 16 + 1 : ℝ) = (5 / 4) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- arsh(3/4) = ln 2.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga2-vrednost
besedilo: »$\operatorname{arsh}\frac{3}{4} = \ln\left(\frac{3}{4} + \sqrt{\frac{9}{16} + 1}\right) = \ln\left(\frac{3}{4} + \frac{5}{4}\right) = \ln 2 \approx 0{,}693$.« -/
theorem naloga2_vrednost : arsinh (3 / 4) = log (3 / 4 + √(9 / 16 + 1)) ∧ log (3 / 4 + √(9 / 16 + 1)) = log (3 / 4 + 5 / 4) ∧ log (3 / 4 + 5 / 4) = log 2 ∧
    |log 2 - 0.693| < 0.0005 := by
  refine ⟨by unfold arsinh; norm_num, by rw [k25], by norm_num, by rw [abs_lt]; constructor <;> linarith [l2.1, l2.2]⟩

/-- Preizkus.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#naloga2-preizkus
besedilo: »Preizkus: $\operatorname{sh}(\ln 2) = \frac{2 - \frac{1}{2}}{2} = \frac{3}{4}$ ✓. Odgovor: $\operatorname{arsh} x = \ln\left(x + \sqrt{x^2 + 1}\right)$ in $\operatorname{arsh}\frac{3}{4} = \ln 2$.« -/
theorem naloga2_preizkus : sinh (log 2) = (2 - 1 / 2) / 2 ∧ ((2 : ℝ) - 1 / 2) / 2 = 3 / 4 ∧ (∀ x : ℝ, arsinh x = log (x + √(x ^ 2 + 1))) ∧ arsinh (3 / 4) = log 2 := by
  have h : sinh (log 2) = (2 - 1 / 2) / 2 := by rw [sinh_log two_pos, one_div]
  refine ⟨h, by norm_num, fun x => by unfold arsinh; rw [add_comm (x ^ 2)], ?_⟩
  rw [show (3 : ℝ) / 4 = sinh (log 2) by rw [h]; norm_num, arsinh_sinh]

/-! ## Na sliki -/

/-- Grafa eˣ in ln x: zrcalna slika, presečišči z osema, asimptoti.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-grafa
besedilo: »Graf $e^x$ leži nad osjo $x$, gre skozi točko $(0, 1)$ in se na levi približuje osi $x$ (vodoravna asimptota $y = 0$). Graf $\ln x$ je njegova zrcalna slika čez premico $y = x$: leži desno od osi $y$, gre skozi $(1, 0)$ in se pri $x \to 0^+$ spušča proti $-\infty$ (navpična asimptota $x = 0$).« -/
theorem slika_grafa : (∀ x : ℝ, 0 < exp x) ∧ exp 0 = 1 ∧ Filter.Tendsto exp Filter.atBot (nhds 0) ∧
    (∀ a b : ℝ, (a, b) ∈ graf exp Set.univ ↔ (b, a) ∈ graf log (Set.Ioi 0)) ∧ log 1 = 0 ∧
    Filter.Tendsto log (nhdsWithin 0 (Set.Ioi 0)) Filter.atBot := by
  refine ⟨exp_pos, exp_zero, tendsto_exp_atBot, fun a b => ⟨?_, ?_⟩, log_one, tendsto_log_nhdsGT_zero⟩
  · rintro ⟨_, h⟩
    simp only at h
    exact ⟨by rw [h]; exact exp_pos a, by simp only; rw [h, log_exp]⟩
  · rintro ⟨h1, h2⟩
    simp only at h2
    exact ⟨trivial, by simp only; rw [h2, exp_log h1]⟩

/-- Točka (a, b) in točka (b, a).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-tocki
besedilo: »Enako velja za vsak par funkcija in njen inverz. Točka $(a, b)$ na grafu $f$ ustreza točki $(b, a)$ na grafu $f^{-1}$:« -/
theorem slika_tocki (f g : ℝ → ℝ) (D : Set ℝ) (h : ∀ x ∈ D, g (f x) = x) (a b : ℝ) : (a, b) ∈ graf f D ↔ (b, a) ∈ graf g (f '' D) :=
  (graf_inverza f g D h a b).1

example := slika_tocki id id Set.univ (fun _ _ => rfl) 1 1

/-- pomozno -/
theorem e1 : |exp (-1) - 0.368| < 0.0005 := by
  have h1 := exp_one_gt_d9
  have h2 := exp_one_lt_d9
  have h3 : exp (-1) * exp 1 = 1 := by rw [← exp_add]; norm_num
  rw [abs_lt]; constructor <;> nlinarith

/-- pomozno -/
theorem e2 : |exp 2 - 7.389| < 0.0005 := by
  have h1 := exp_one_gt_d9
  have h2 := exp_one_lt_d9
  have h3 : exp 2 = exp 1 * exp 1 := by rw [← exp_add]; norm_num
  rw [h3, abs_lt]; constructor <;> nlinarith

/-- e⁻¹.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-tabela-1
besedilo: »| $-1$ | $0{,}368$ |« -/
theorem slika_tabela_1 : |exp (-1) - 0.368| < 0.0005 := e1

/-- e⁰.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-tabela-2
besedilo: »| $0$ | $1$ |«
besedilo-kratko: kratka vrstica (tabela ali račun) v celoti -/
theorem slika_tabela_2 : exp 0 = 1 := by rw [exp_zero]

/-- e¹.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-tabela-3
besedilo: »| $1$ | $2{,}718$ |« -/
theorem slika_tabela_3 : |exp 1 - 2.718| < 0.0005 := by rw [abs_lt]; constructor <;> linarith [exp_one_gt_d9, exp_one_lt_d9]

/-- e².
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-tabela-4
besedilo: »| $2$ | $7{,}389$ |« -/
theorem slika_tabela_4 : |exp 2 - 7.389| < 0.0005 := e2

/-- Točke za ln x.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-ln
besedilo: »Iz preglednice preberemo točke za $\ln x$: $(0{,}368;\ -1)$; $(1;\ 0)$; $(2{,}718;\ 1)$; $(7{,}389;\ 2)$.« -/
theorem slika_ln : log (exp (-1)) = -1 ∧ log 1 = 0 ∧ log (exp 1) = 1 ∧ log (exp 2) = 2 ∧ |exp (-1) - 0.368| < 0.0005 ∧ |exp 1 - 2.718| < 0.0005 ∧
    |exp 2 - 7.389| < 0.0005 := ⟨log_exp _, log_one, log_exp _, log_exp _, e1, slika_tabela_3, e2⟩

/-- Izrez sinusa za arcsin.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#slika-arcsin
besedilo: »Pri sinusu si predstavljaj valovito črto med $-1$ in $1$. Za $\arcsin$ izreži samo kos od $-\frac{\pi}{2}$ do $\frac{\pi}{2}$, kjer sinus strogo narašča, in ga prezrcali čez $y = x$. Dobiš kratko krivuljo od točke $(-1, -\frac{\pi}{2})$ do točke $(1, \frac{\pi}{2})$.« -/
theorem slika_arcsin : (∀ x : ℝ, -1 ≤ sin x ∧ sin x ≤ 1) ∧ StrictMonoOn sin (Set.Icc (-(π / 2)) (π / 2)) ∧
    (∀ a b : ℝ, (a, b) ∈ graf sin (Set.Icc (-(π / 2)) (π / 2)) ↔ (b, a) ∈ graf arcsin (Set.Icc (-1) 1)) ∧ arcsin (-1) = -(π / 2) ∧ arcsin 1 = π / 2 := by
  refine ⟨fun x => ⟨neg_one_le_sin x, sin_le_one x⟩, strictMonoOn_sin, fun a b => ⟨?_, ?_⟩, by rw [arcsin_neg_one], arcsin_one⟩
  · rintro ⟨h1, h2⟩
    simp only at h1 h2
    exact ⟨by rw [h2]; exact sin_mem_Icc a, by simp only; rw [h2, arcsin_sin' h1]⟩
  · rintro ⟨h1, h2⟩
    simp only at h1 h2
    exact ⟨by rw [h2]; exact arcsin_mem_Icc b, by simp only; rw [h2, sin_arcsin h1.1 h1.2]⟩

/-! ## Uporaba v stroki -/

/-- pH in koncentracija sta inverzni zvezi; desetkratna sprememba je enota pH.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#stroka-ph
besedilo: »$\mathrm{pH} = -\log [\mathrm{H_3O^+}]$ (koncentracija v $\mathrm{mol/L}$), inverz je $[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}$« -/
theorem stroka_ph (c p : ℝ) (hc : 0 < c) : (p = -logb 10 c ↔ c = 10 ^ (-p)) ∧ -logb 10 (10 * c) = -logb 10 c - 1 := by
  refine ⟨?_, ?_⟩
  · have := lgi (a := 10) (by norm_num) (by norm_num) c (-p) hc
    constructor
    · intro h; exact (this.mp (by linarith)).symm
    · intro h; linarith [this.mpr h.symm]
  · rw [logb_mul (by norm_num) hc.ne', logb_self_eq_one (by norm_num)]; ring

example := stroka_ph 1 0 one_pos

/-- Arrhenius: naklon premice ln k proti 1/T je −Eₐ/R.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#stroka-arrhenius
besedilo: »Konstanta hitrosti sledi Arrheniusovi enačbi $k = A\,e^{-E_a/(RT)}$. Logaritmiramo: $\ln k = \ln A - \frac{E_a}{R}\cdot\frac{1}{T}$. Meritve $k$ pri več temperaturah v grafu $\ln k$ proti $\frac{1}{T}$ ležijo na premici z naklonom $-\frac{E_a}{R}$; tako $E_a$ odčitamo iz linearne regresije.« -/
theorem stroka_arrhenius (A E R T₁ T₂ : ℝ) (hA : 0 < A) (h : 1 / T₁ ≠ 1 / T₂) : (∀ T : ℝ, log (A * exp (-E / (R * T))) = log A - E / R * (1 / T)) ∧
    (log (A * exp (-E / (R * T₂))) - log (A * exp (-E / (R * T₁)))) / (1 / T₂ - 1 / T₁) = -(E / R) := by
  have h1 : ∀ T : ℝ, log (A * exp (-E / (R * T))) = log A - E / R * (1 / T) := fun T => by
    rw [log_mul hA.ne' (exp_pos _).ne', log_exp, div_mul_div_comm, mul_one, neg_div]; ring
  refine ⟨h1, ?_⟩
  rw [h1, h1, div_eq_iff (sub_ne_zero.mpr h.symm)]; ring

example := stroka_arrhenius 1 1 1 1 2 one_pos (by norm_num)

/-- Absorbanca je linearna v c, prepustnost pada eksponentno.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#stroka-spektrofotometrija
besedilo: »Prepustnost raztopine $\frac{I}{I_0} = 10^{-\varepsilon l c}$ pada eksponentno s koncentracijo, absorbanca $\log\frac{I_0}{I} = \varepsilon l c$ pa je linearna (Beer-Lambertov zakon).« -/
theorem stroka_spektrofotometrija (I₀ I ε l c : ℝ) (_h0 : 0 < I₀) (hε : 0 < ε * l) (h : I / I₀ = 10 ^ (-(ε * l * c))) : logb 10 (I₀ / I) = ε * l * c ∧
    StrictAnti fun c : ℝ => (10 : ℝ) ^ (-(ε * l * c)) := by
  refine ⟨?_, fun a b hab => rpow_lt_rpow_of_exponent_lt (by norm_num) (neg_lt_neg (mul_lt_mul_of_pos_left hab hε))⟩
  have hI : 0 < I / I₀ := by rw [h]; positivity
  rw [← inv_div, h, ← rpow_neg (by norm_num), neg_neg, logb_rpow (by norm_num) (by norm_num)]

example := stroka_spektrofotometrija 1 1 1 1 0 one_pos (by norm_num) (by norm_num)

/-- pomozno -/
theorem l1000 : 9.95 < logb 2 1000 ∧ logb 2 1000 < 9.975 := by
  have h1 := lg1 (b := 2) (x := 1000) (p := 209) (q := 21) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 := lg2 (b := 2) (x := 125) (p := 209) (q := 30) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : logb 2 1000 = 3 + logb 2 125 := by
    rw [show (1000 : ℝ) = 2 ^ 3 * 125 by norm_num, logb_mul (by norm_num) (by norm_num), logb_pow, logb_self_eq_one one_lt_two]; norm_num
  norm_num at h1 h2
  constructor
  · linarith
  · rw [h3]; linarith

/-- Čas rasti kulture v bioreaktorju.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#stroka-bioreaktor
besedilo: »V eksponentni fazi je $N(t) = N_0 \cdot 2^{t/T}$ z generacijskim časom $T$. Čas do želene gostote celic da inverz $t = T \log_2 \frac{N}{N_0}$: od $10^6$ do $10^9$ celic pri $T = 20\,\mathrm{min}$ traja $20\,\mathrm{min} \cdot \log_2 1000 \approx 199\,\mathrm{min}$, dobre $3$ ure.« -/
theorem stroka_bioreaktor : (∀ N₀ N T t : ℝ, 0 < N₀ → 0 < N → 0 < T → (N = N₀ * 2 ^ (t / T) ↔ t = T * logb 2 (N / N₀))) ∧ (10 : ℝ) ^ 9 / 10 ^ 6 = 1000 ∧
    |20 * logb 2 1000 - 199| < 0.5 ∧ 3 * 60 < 20 * logb 2 1000 := by
  refine ⟨fun N₀ N T t h0 hN hT => ?_, by norm_num, ?_, by linarith [l1000.1]⟩
  · rw [napaka_logaritmi.2.2.2.1 N₀ N (t / T) h0 hN, div_eq_iff hT.ne', mul_comm]
  · rw [abs_lt]; constructor <;> linarith [l1000.1, l1000.2]

example := stroka_bioreaktor.1 1 2 1 1 one_pos two_pos one_pos

/-! ## Korak za korakom: arctan(2x) -/

/-- Območje: arctan(2x) ima vrednost za vsak x.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#koraki-obmocje
besedilo: »**Definicijsko območje.** $\arctan$ je definiran na vsem $\mathbb{R}$, $2x$ tudi, zato $D_f = \mathbb{R}$.« -/
theorem koraki_obmocje : (∀ x : ℝ, tan (arctan (2 * x)) = 2 * x) ∧ {x : ℝ | ∃ φ ∈ Set.Ioo (-(π / 2)) (π / 2), tan φ = 2 * x} = Set.univ :=
  ⟨fun _ => tan_arctan _, Set.eq_univ_of_forall fun x => ⟨arctan (2 * x), arctan_mem_Ioo _, tan_arctan _⟩⟩

/-- Zaloga in omejenost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#koraki-zaloga
besedilo: »**Zaloga vrednosti.** Ker $2x$ zavzame vsa realna števila, $f$ zavzame vse vrednosti $\arctan$: $Z_f = (-\frac{\pi}{2}, \frac{\pi}{2})$. Funkcija je omejena z $\frac{\pi}{2} \approx 1{,}571$.« -/
theorem koraki_zaloga : Set.range (fun x : ℝ => 2 * x) = Set.univ ∧ Set.range (fun x : ℝ => arctan (2 * x)) = Set.Ioo (-(π / 2)) (π / 2) ∧
    (∀ x : ℝ, |arctan (2 * x)| < π / 2) ∧ |π / 2 - 1.571| < 0.0005 := by
  refine ⟨Set.range_eq_univ.mpr fun y => ⟨y / 2, by ring⟩, ?_, fun x => abs_lt.mpr ⟨neg_pi_div_two_lt_arctan _, arctan_lt_pi_div_two _⟩,
    by rw [abs_lt]; constructor <;> linarith [pi_gt_d4, pi_lt_d4]⟩
  rw [← range_arctan]
  ext y; constructor
  · rintro ⟨x, rfl⟩; exact ⟨2 * x, rfl⟩
  · rintro ⟨x, rfl⟩; exact ⟨x / 2, by simp only; rw [mul_div_cancel₀ _ two_ne_zero]⟩

/-- Lihost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#koraki-lihost
besedilo: »**Lihost.** $f(-x) = \arctan(-2x) = -\arctan(2x) = -f(x)$, ker je $\arctan$ lih. Graf je simetričen glede na izhodišče.« -/
theorem koraki_lihost (x : ℝ) : arctan (2 * -x) = arctan (-2 * x) ∧ arctan (-2 * x) = -arctan (2 * x) ∧
    ∀ a b : ℝ, (a, b) ∈ graf (fun x => arctan (2 * x)) Set.univ → (-a, -b) ∈ graf (fun x => arctan (2 * x)) Set.univ := by
  have h : ∀ x : ℝ, arctan (-2 * x) = -arctan (2 * x) := fun x => by rw [neg_mul, arctan_neg]
  have h2 : ∀ x : ℝ, arctan (2 * -x) = arctan (-2 * x) := fun x => by congr 1; ring
  refine ⟨h2 x, h x, ?_⟩
  rintro a b ⟨_, e⟩
  exact ⟨trivial, by simp only at e ⊢; rw [h2, h, e]⟩

example := (koraki_lihost 1).2.2 0 0 ⟨trivial, by simp⟩

/-- Vrednosti.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#koraki-vrednosti
besedilo: »**Nekaj vrednosti.** $f(0) = 0$, $f(\frac{1}{2}) = \arctan 1 = \frac{\pi}{4} \approx 0{,}785$, $f(-\frac{1}{2}) = -\frac{\pi}{4}$.« -/
theorem koraki_vrednosti : arctan (2 * 0) = 0 ∧ arctan (2 * (1 / 2)) = arctan 1 ∧ arctan 1 = π / 4 ∧ |π / 4 - 0.785| < 0.0005 ∧ arctan (2 * (-1 / 2)) = -(π / 4) := by
  refine ⟨by rw [mul_zero, arctan_zero], by norm_num, arctan_one, by rw [abs_lt]; constructor <;> linarith [pi_gt_d4, pi_lt_d4], ?_⟩
  rw [show (2 : ℝ) * (-1 / 2) = -1 by norm_num, arctan_neg, arctan_one]

/-- Monotonost.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#koraki-monotonost
besedilo: »**Monotonost.** $2x$ in $\arctan$ sta strogo naraščajoči, zato je kompozitum strogo naraščajoč in injektiven.« -/
theorem koraki_monotonost : StrictMono (fun x : ℝ => 2 * x) ∧ StrictMono arctan ∧ StrictMono (fun x : ℝ => arctan (2 * x)) ∧
    Function.Injective fun x : ℝ => arctan (2 * x) := by
  have h : StrictMono fun x : ℝ => 2 * x := fun a b hab => by simp only; linarith
  exact ⟨h, arctan_strictMono, arctan_strictMono.comp h, (arctan_strictMono.comp h).injective⟩

/-- Inverz.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#koraki-inverz
besedilo: »**Inverz.** $y = \arctan(2x) \iff \tan y = 2x$ za $y \in (-\frac{\pi}{2}, \frac{\pi}{2})$, torej $f^{-1}(x) = \frac{1}{2} \tan x$ na intervalu $(-\frac{\pi}{2}, \frac{\pi}{2})$.« -/
theorem koraki_inverz (x y : ℝ) (hy : y ∈ Set.Ioo (-(π / 2)) (π / 2)) : (y = arctan (2 * x) ↔ tan y = 2 * x) ∧ (y = arctan (2 * x) ↔ x = 1 / 2 * tan y) := by
  have h : y = arctan (2 * x) ↔ tan y = 2 * x := ⟨fun h => by rw [h, tan_arctan], fun h => by rw [← h, arctan_tan hy.1 hy.2]⟩
  exact ⟨h, by rw [h]; constructor <;> intro h <;> linarith⟩

example := koraki_inverz 0 0 (by constructor <;> linarith [pi_pos])

/-- Preizkus.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#koraki-preizkus
besedilo: »**Preizkus.** $f^{-1}(\frac{\pi}{4}) = \frac{1}{2} \tan \frac{\pi}{4} = \frac{1}{2}$, kar ustreza koraku 4.« -/
theorem koraki_preizkus : 1 / 2 * tan (π / 4) = 1 / 2 ∧ arctan (2 * (1 / 2)) = π / 4 := by
  rw [tan_pi_div_four]; exact ⟨by norm_num, by rw [mul_one_div_cancel two_ne_zero, arctan_one]⟩

/-! ## Bolj natančno -/

/-- Potenca z racionalnim eksponentom in zveznost pri prehodu na limito.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#natancno-potenca
besedilo: »Za racionalni $r = \frac{p}{q}$ definiramo $a^r = \sqrt[q]{a^p}$. Za iracionalni $x$ definiramo $a^x$ kot limito $a^{r_n}$, kjer je $(r_n)$ zaporedje racionalnih števil z limito $x$. Ta definicija je dobra, ker je $r \mapsto a^r$ monotona funkcija na $\mathbb{Q}$« -/
theorem natancno_potenca (a : ℝ) (ha : 0 < a) :
    (∀ (p : ℤ) (q : ℕ), 0 < q → a ^ ((p : ℝ) / q) = (a ^ p) ^ (1 / (q : ℝ)) ∧ 0 < a ^ ((p : ℝ) / q) ∧ (a ^ ((p : ℝ) / q)) ^ q = a ^ p) ∧
    (∀ (r : ℕ → ℚ) (x : ℝ), Filter.Tendsto (fun n => (r n : ℝ)) Filter.atTop (nhds x) →
      Filter.Tendsto (fun n => a ^ (r n : ℝ)) Filter.atTop (nhds (a ^ x))) ∧
    (1 ≤ a → Monotone fun r : ℚ => a ^ (r : ℝ)) ∧ (a ≤ 1 → Antitone fun r : ℚ => a ^ (r : ℝ)) := by
  refine ⟨fun p q hq => ⟨?_, rpow_pos_of_pos ha _, ?_⟩, fun _ x h => ((continuousAt_const_rpow ha.ne').tendsto (x := x)).comp h,
    fun h _ _ hr => rpow_le_rpow_of_exponent_le h (by exact_mod_cast hr), fun h _ _ hr => rpow_le_rpow_of_exponent_ge ha h (by exact_mod_cast hr)⟩
  · rw [← rpow_intCast, ← rpow_mul ha.le, mul_one_div]
  · have : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
    rw [← rpow_natCast, ← rpow_mul ha.le, div_mul_cancel₀ _ this, rpow_intCast]

example := (natancno_potenca 2 two_pos).1 3 5 (by norm_num)
example := (natancno_potenca 2 two_pos).2.1 (fun n => 1 / (n + 1)) 0 (by push_cast; exact tendsto_one_div_add_atTop_nhds_zero_nat)
example := (natancno_potenca 2 two_pos).2.2.1 one_le_two
example := (natancno_potenca (1 / 2) one_half_pos).2.2.2 (by norm_num)

/-- Vrsta za eˣ in logaritem kot inverz.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#natancno-vrsta
besedilo: »(z vrsto $e^x = \sum_{n \ge 0} \frac{x^n}{n!}$) eksponentno funkcijo pogosto vpeljemo na začetku analize; logaritem je tedaj definiran kot njen inverz.« -/
theorem natancno_vrsta : (∀ x : ℝ, HasSum (fun n : ℕ => x ^ n / n.factorial) (exp x)) ∧ (∀ x : ℝ, log (exp x) = x) ∧ ∀ y : ℝ, 0 < y → exp (log y) = y :=
  ⟨fun x => by rw [Real.exp_eq_exp_ℝ]; exact NormedSpace.expSeries_div_hasSum_exp x, log_exp, fun _ => exp_log⟩

example := natancno_vrsta.2.2 2 two_pos

/-- pomozno -/
theorem raz (f : ℝ → ℝ) (x : ℝ) : f x = (f x + f (-x)) / 2 + (f x - f (-x)) / 2 ∧ (f (-x) + f (- -x)) / 2 = (f x + f (-x)) / 2 ∧
    (f (-x) - f (- -x)) / 2 = -((f x - f (-x)) / 2) := by
  rw [neg_neg]; refine ⟨by ring, by ring, by ring⟩

/-- Vsaka funkcija je vsota sode in lihe na območju D, simetričnem glede na 0.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#natancno-razcep-uvod
besedilo: »**Razcep na sodi in lihi del.** Vsako funkcijo na simetričnem območju lahko zapišemo kot vsoto sode in lihe:« -/
theorem natancno_razcep_uvod (f : ℝ → ℝ) (D : Set ℝ) (_hD : ∀ x ∈ D, -x ∈ D) :
    ∃ g h : ℝ → ℝ, (∀ x ∈ D, g (-x) = g x) ∧ (∀ x ∈ D, h (-x) = -h x) ∧ ∀ x ∈ D, f x = g x + h x :=
  ⟨fun x => (f x + f (-x)) / 2, fun x => (f x - f (-x)) / 2, fun x _ => (raz f x).2.1, fun x _ => (raz f x).2.2, fun x _ => (raz f x).1⟩

example := natancno_razcep_uvod exp (Set.Icc (-1) 1) fun _ h => ⟨neg_le_neg h.2, by linarith [h.1]⟩

/-- Formula razcepa.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#natancno-razcep
besedilo: »$$f(x) = \underbrace{\frac{f(x) + f(-x)}{2}}_{\text{soda}} + \underbrace{\frac{f(x) - f(-x)}{2}}_{\text{liha}}.$$« -/
theorem natancno_razcep (f : ℝ → ℝ) (x : ℝ) : f x = (f x + f (-x)) / 2 + (f x - f (-x)) / 2 ∧ (f (-x) + f (- -x)) / 2 = (f x + f (-x)) / 2 ∧
    (f (-x) - f (- -x)) / 2 = -((f x - f (-x)) / 2) := raz f x

/-- Razcep eˣ in enoličnost (na vsakem simetričnem območju D).
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#natancno-enolicnost
besedilo: »Za $f(x) = e^x$ sta to ravno $\operatorname{ch} x$ in $\operatorname{sh} x$. Razcep je enoličen: če je $f = g + h$ z $g$ sodo in $h$ liho, je $f(-x) = g(x) - h(x)$, od koder $g$ in $h$ izrazimo z zgornjima formulama.« -/
theorem natancno_enolicnost : (∀ x : ℝ, (exp x + exp (-x)) / 2 = cosh x ∧ (exp x - exp (-x)) / 2 = sinh x) ∧
    ∀ (D : Set ℝ), (∀ x ∈ D, -x ∈ D) → ∀ f g h : ℝ → ℝ, (∀ x ∈ D, f x = g x + h x) → (∀ x ∈ D, g (-x) = g x) → (∀ x ∈ D, h (-x) = -h x) →
      ∀ x ∈ D, f (-x) = g x - h x ∧ g x = (f x + f (-x)) / 2 ∧ h x = (f x - f (-x)) / 2 := by
  refine ⟨fun x => ⟨(cosh_eq x).symm, (sinh_eq x).symm⟩, fun D hD f g h h1 h2 h3 x hx => ?_⟩
  have e : f (-x) = g x - h x := by rw [h1 _ (hD x hx), h2 x hx, h3 x hx]; ring
  exact ⟨e, by rw [e, h1 x hx]; ring, by rw [e, h1 x hx]; ring⟩

example := natancno_enolicnost.2 (Set.Icc (-1) 1) (fun _ h => ⟨neg_le_neg h.2, by linarith [h.1]⟩) exp cosh sinh
  (fun x _ => (cosh_add_sinh x).symm) (fun x _ => cosh_neg x) fun x _ => sinh_neg x

/-! ## Preveri se -/

/-- pomozno -/
theorem l28 : logb 2 8 = 3 := by rw [show (8 : ℝ) = 2 ^ 3 by norm_num, logb_pow, logb_self_eq_one one_lt_two]; norm_num

/-- log₂ 8 = 3.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-1a
besedilo: »logaritem je eksponent $y$, pri katerem je $2^y = 8$, to pa je $3$.« -/
theorem preveri_1a (y : ℝ) : (2 : ℝ) ^ y = 8 ↔ y = 3 := by
  rw [← lgi two_pos (by norm_num) 8 y (by norm_num), l28]

/-- Seštevanje, ne množenje.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-1b
besedilo: »Delna rezultata $3$ in $3$ si zmnožil, naloga pa ju sešteva.« -/
theorem preveri_1b : logb 2 8 = 3 ∧ log (exp 1 ^ 3) = 3 ∧ (3 : ℕ) * 3 = 9 ∧ logb 2 8 + log (exp 1 ^ 3) ≠ 9 := by
  have h : log (exp 1 ^ 3) = 3 := by rw [log_pow, log_exp]; norm_num
  exact ⟨l28, h, by norm_num, by rw [l28, h]; norm_num⟩

/-- Vsota je 6.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-1
besedilo: »$\log_2 8 = 3$, ker je $2^3 = 8$, in $\ln e^3 = 3$. Vsota je $6$.« -/
theorem preveri_1 : logb 2 8 = 3 ∧ (2 : ℝ) ^ 3 = 8 ∧ log (exp 1 ^ 3) = 3 ∧ logb 2 8 + log (exp 1 ^ 3) = 6 := by
  have h := preveri_1b
  exact ⟨l28, by norm_num, h.2.1, by rw [l28, h.2.1]; norm_num⟩

/-- 5π/6 je zunaj intervala.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-2a
besedilo: »$\arcsin(\sin x) = x$ velja le za $x \in [-\frac{\pi}{2}, \frac{\pi}{2}]$, $\frac{5\pi}{6}$ pa je zunaj tega intervala.« -/
theorem preveri_2a : (∀ x : ℝ, arcsin (sin x) = x ↔ x ∈ Set.Icc (-(π / 2)) (π / 2)) ∧ 5 * π / 6 ∉ Set.Icc (-(π / 2)) (π / 2) :=
  ⟨asinsin, fun h => by linarith [h.2, pi_pos]⟩

/-- Predznak.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-2b
besedilo: »Sinus kota $\frac{5\pi}{6}$ je pozitiven, zato je pozitiven tudi njegov $\arcsin$.« -/
theorem preveri_2b : 0 < sin (5 * π / 6) ∧ 0 < arcsin (sin (5 * π / 6)) := by
  rw [s56, as12]; exact ⟨by norm_num, by positivity⟩

/-- arcsin(sin(5π/6)) = π/6.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-2
besedilo: »$\sin \frac{5\pi}{6} = \frac{1}{2}$, $\arcsin$ pa vrne kot iz $[-\frac{\pi}{2}, \frac{\pi}{2}]$, torej $\arcsin \frac{1}{2} = \frac{\pi}{6}$.« -/
theorem preveri_2 : sin (5 * π / 6) = 1 / 2 ∧ (∀ x : ℝ, arcsin x ∈ Set.Icc (-(π / 2)) (π / 2)) ∧ arcsin (1 / 2) = π / 6 := ⟨s56, arcsin_mem_Icc, as12⟩

/-- x² + cos x je soda.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-3a
besedilo: »Oba člena sta soda, zato je vsota soda: $f(-x) = f(x)$.« -/
theorem preveri_3a (x : ℝ) : (-x) ^ 2 = x ^ 2 ∧ cos (-x) = cos x ∧ (-x) ^ 2 + cos (-x) = x ^ 2 + cos x := by
  rw [cos_neg, neg_sq]; exact ⟨rfl, rfl, rfl⟩

/-- pomozno -/
theorem enn : (¬ ∀ x : ℝ, exp (-x) = exp x) ∧ ¬ ∀ x : ℝ, exp (-x) = -exp x := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have := exp_injective (h 1); norm_num at this
  · linarith [h 0, exp_pos 0, exp_pos (-0)]

/-- eˣ ni ne soda ne liha.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-3b
besedilo: »$e^{-x}$ ni enako $-e^x$, saj je $e^x$ vedno pozitiven; funkcija ni ne soda ne liha.« -/
theorem preveri_3b : (∀ x : ℝ, exp (-x) ≠ -exp x) ∧ (∀ x : ℝ, 0 < exp x) ∧ (¬ ∀ x : ℝ, exp (-x) = exp x) ∧ ¬ ∀ x : ℝ, exp (-x) = -exp x :=
  ⟨fun x h => by linarith [exp_pos x, exp_pos (-x)], exp_pos, enn⟩

/-- x³ − sin x je liha.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-3
besedilo: »$(-x)^3 - \sin(-x) = -x^3 + \sin x = -(x^3 - \sin x)$. Druga funkcija je soda, $e^x$ pa ni ne soda ne liha.« -/
theorem preveri_3 : (∀ x : ℝ, (-x) ^ 3 - sin (-x) = -x ^ 3 + sin x ∧ -x ^ 3 + sin x = -(x ^ 3 - sin x)) ∧
    (∀ x : ℝ, (-x) ^ 2 + cos (-x) = x ^ 2 + cos x) ∧ (¬ ∀ x : ℝ, exp (-x) = exp x) ∧ ¬ ∀ x : ℝ, exp (-x) = -exp x :=
  ⟨fun x => ⟨by rw [sin_neg]; ring, by ring⟩, fun x => (preveri_3a x).2.2, enn⟩

/-- Deljenje z 2 po logaritmiranju.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-4a
besedilo: »Faktor $2$ stoji v eksponentu, zato deliš z njim šele po logaritmiranju: iz $e^{2x} = y - 1$ sledi $2x = \ln(y - 1)$.« -/
theorem preveri_4a (x y : ℝ) (hy : 1 < y) : exp (2 * x) = y - 1 ↔ 2 * x = log (y - 1) := primer4_formula _ _ (by linarith)

example := preveri_4a 0 2 (by norm_num)

/-- Recipročna vrednost ni inverz.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-4b
besedilo: »To je recipročna vrednost $\frac{1}{f(x)}$; oznaka $^{-1}$ pri funkciji pomeni obrat.« -/
theorem preveri_4b : (∀ x : ℝ, 1 / (exp (2 * x) + 1) = (exp (2 * x) + 1)⁻¹) ∧ ¬ ∀ x : ℝ, 1 / (exp (2 * (exp (2 * x) + 1)) + 1) = x :=
  ⟨fun _ => one_div _, fun h => by
    have := h 0
    have h2 : 0 < 1 / (exp (2 * (exp (2 * 0) + 1)) + 1) := by positivity
    linarith⟩

/-- Inverz funkcije e^{2x} + 1.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-4
besedilo: »Iz $y = e^{2x} + 1$ sledi $e^{2x} = y - 1$ in $x = \frac{1}{2}\ln(y - 1)$. Recipročna vrednost $\frac{1}{f(x)}$ ni inverz.« -/
theorem preveri_4 : (∀ x y : ℝ, 1 < y → (y = exp (2 * x) + 1 ↔ exp (2 * x) = y - 1) ∧ (y = exp (2 * x) + 1 ↔ x = 1 / 2 * log (y - 1))) ∧
    ¬ ∀ x : ℝ, 1 / (exp (2 * (exp (2 * x) + 1)) + 1) = x := by
  refine ⟨fun x y hy => ?_, preveri_4b.2⟩
  have h : y = exp (2 * x) + 1 ↔ exp (2 * x) = y - 1 := by constructor <;> intro h <;> linarith
  exact ⟨h, by rw [h, preveri_4a x y hy]; constructor <;> intro h <;> linarith⟩

example := preveri_4.1 0 2 (by norm_num)

/-- pomozno -/
theorem l232 : logb 2 32 = 5 := by rw [show (32 : ℝ) = 2 ^ 5 by norm_num, logb_pow, logb_self_eq_one one_lt_two]; norm_num

/-- 32 je razmerje, t je eksponent.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-5a
besedilo: »$32$ je razmerje $\frac{N}{N_0}$; število tednov je eksponent, pri katerem je $2^t = 32$.« -/
theorem preveri_5a (t : ℝ) : (64000 : ℝ) / 2000 = 32 ∧ ((2 : ℝ) ^ t = 32 ↔ t = 5) := by
  refine ⟨by norm_num, ?_⟩
  rw [← lgi two_pos (by norm_num) 32 t (by norm_num), l232]

/-- ln 32 ≈ 3,47 ni log₂ 32.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-5b
besedilo: »To je $\ln 32$; pri podvajanju potrebuješ $\log_2 32 = \frac{\ln 32}{\ln 2}$.« -/
theorem preveri_5b : |log 32 - 3.47| < 0.005 ∧ logb 2 32 = log 32 / log 2 ∧ logb 2 32 = 5 := by
  refine ⟨?_, rfl, l232⟩
  rw [show (32 : ℝ) = 2 ^ 5 by norm_num, log_pow, abs_lt]; push_cast; constructor <;> linarith [l2.1, l2.2]

/-- Po 5 tednih.
trditev: UNI-ULFKKT-MAT/elementarne-funkcije#preveri-5
besedilo: »$2^t = \frac{64\,000}{2000} = 32$, zato je $t = \log_2 32 = 5$ tednov.« -/
theorem preveri_5 (t : ℝ) : (2000 * (2 : ℝ) ^ t = 64000 ↔ (2 : ℝ) ^ t = 64000 / 2000) ∧ (64000 : ℝ) / 2000 = 32 ∧ (2000 * (2 : ℝ) ^ t = 64000 ↔ t = 5) ∧ logb 2 32 = 5 := by
  have h : 2000 * (2 : ℝ) ^ t = 64000 ↔ (2 : ℝ) ^ t = 64000 / 2000 := by constructor <;> intro h <;> linarith
  exact ⟨h, by norm_num, by rw [h, (preveri_5a t).1, (preveri_5a t).2], l232⟩

end Evklid.Lekcije.UNI_ULFKKT_MAT.ElementarneFunkcije
