/-
vir: content/lessons/MAT-TEK-SS/funkcijske-enacbe.md
sha256: 2064fcaa3a4fcb820e9004a46ea67c11ae72c67dafee560c3577e8207bd540dc
Model: funkcija je `f : ℝ → ℝ` (oz. `ℚ → ℝ`), Cauchyjeva enačba je `Cauchy f` (velja za vse x, y). »Poišči vse funkcije«
je dokazano kot `↔` (enačba velja natanko za navedene funkcije). Pri ledvicah enačba in monotonost veljata le za
s, t ≥ 0, kot v lekciji. »Omejena na kakem intervalu« je |f| ≤ M na nekem (p, q), p < q. Enote (mg, mL, L, min, h)
so izpuščene, pretvorbi sta 1 L = 1000 mL in 1 h = 60 min.
Ni v Leanu: simulacija, graf, zgodbe (sirup, ledvice, sindrom, merjenje temperature) kot besedilo, seznami možnih
substitucij in nasveti, »graf je razpršen po vsej ravnini«, neskončna razsežnost ℝ nad ℚ, »obstoj sloni na aksiomu
izbire« in »ne moremo zapisati s formulo« (o odvisnosti od aksiomov; dokaz obstoja izbiro uporabi), vprašanja,
ponujeni odgovori in vrstni red korakov v kvizih.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.FunkcijskeEnacbe

/-- Cauchyjeva enačba f(x + y) = f(x) + f(y) za vse realne x, y. -/
def Cauchy (f : ℝ → ℝ) : Prop := ∀ x y, f (x + y) = f x + f y

/-- f(0) = 0.
pomozno -/
theorem nic {f : ℝ → ℝ} (h : Cauchy f) : f 0 = 0 := by
  have := h 0 0
  rw [add_zero] at this
  linarith

/-- f(−x) = −f(x).
pomozno -/
theorem nasprotna {f : ℝ → ℝ} (h : Cauchy f) (x : ℝ) : f (-x) = -f x := by
  have := h x (-x)
  rw [add_neg_cancel, nic h] at this
  linarith

/-- f(nx) = n f(x), dovolj je enačba za nenegativna števila.
pomozno -/
theorem veckratnik {f : ℝ → ℝ} (h : ∀ x y, 0 ≤ x → 0 ≤ y → f (x + y) = f x + f y) (n : ℕ) {x : ℝ} (hx : 0 ≤ x) :
    f (n * x) = n * f x := by
  induction n with
  | zero =>
    have := h 0 0 le_rfl le_rfl
    rw [add_zero] at this
    simp; linarith
  | succ n ih => push_cast; rw [add_mul, one_mul, h _ _ (by positivity) hx, ih]; ring

/-- f(nx) = n f(x) za vse realne x.
pomozno -/
theorem veckratnik' {f : ℝ → ℝ} (h : Cauchy f) (n : ℕ) (x : ℝ) : f (n * x) = n * f x := by
  induction n with
  | zero => simp [nic h]
  | succ n ih => push_cast; rw [add_mul, one_mul, h, ih]; ring

/-- Vrednosti pri ulomkih p/q.
pomozno -/
theorem ulomek {f : ℝ → ℝ} (h : Cauchy f) (p : ℤ) {q : ℕ} (hq : q ≠ 0) :
    f 1 = q * f (1 / q) ∧ f (1 / q) = f 1 / q ∧ f (p / q) = p * (f 1 / q) := by
  have hq' : (q : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hq
  have h1 : f 1 = q * f (1 / q) := by rw [← veckratnik' h]; congr 1; field_simp
  have h2 : f (1 / q) = f 1 / q := by rw [h1]; field_simp
  refine ⟨h1, h2, ?_⟩
  obtain ⟨n, rfl | rfl⟩ := p.eq_nat_or_neg
  · rw [← h2]; push_cast; rw [← veckratnik' h]; congr 1; ring
  · rw [← h2]; push_cast; rw [neg_mul, ← veckratnik' h, ← nasprotna h]; congr 1; ring

/-- Na racionalnih številih je f(r) = f(1)·r.
pomozno -/
theorem na_Q {f : ℝ → ℝ} (h : Cauchy f) (r : ℚ) : f r = f 1 * r := by
  have := (ulomek h r.num r.den_nz).2.2
  rw [show ((r : ℚ) : ℝ) = r.num / r.den by exact_mod_cast (Rat.num_div_den r).symm, this]; ring

/-- Če je n·|d| ≤ M za vse naravne n, je d = 0.
pomozno -/
theorem nic_iz_mej {d M : ℝ} (h : ∀ n : ℕ, n * |d| ≤ M) : d = 0 := by
  by_contra hd
  have hp : 0 < |d| := abs_pos.mpr hd
  obtain ⟨n, hn⟩ := exists_nat_gt (M / |d|)
  rw [div_lt_iff₀ hp] at hn
  linarith [h n]

/-- Cauchy z monotonostjo na nenegativnih številih.
pomozno -/
theorem monotona_pol {f : ℝ → ℝ} (h : ∀ x y, 0 ≤ x → 0 ≤ y → f (x + y) = f x + f y)
    (hm : ∀ x y, 0 ≤ x → x ≤ y → f x ≤ f y) {x : ℝ} (hx : 0 ≤ x) : f x = f 1 * x := by
  have h0 : f 0 = 0 := by simpa using veckratnik h 0 le_rfl
  have hc : 0 ≤ f 1 := h0 ▸ hm 0 1 le_rfl zero_le_one
  have key : ∀ y : ℝ, 0 ≤ y → |f y - f 1 * y| ≤ f 1 := by
    intro y hy
    have a1 := Nat.floor_le hy
    have a2 := (Nat.lt_floor_add_one y).le
    have b1 := hm _ _ (Nat.cast_nonneg _) a1
    have b2 := hm _ _ hy a2
    have e1 := veckratnik h ⌊y⌋₊ zero_le_one
    rw [mul_one] at e1
    rw [h _ _ (Nat.cast_nonneg _) zero_le_one, e1] at b2
    rw [e1] at b1
    rw [abs_le]
    constructor <;> nlinarith
  have := nic_iz_mej (d := f x - f 1 * x) (M := f 1) fun n => by
    have k := key (n * x) (by positivity)
    rw [veckratnik h n hx, show n * f x - f 1 * (n * x) = n * (f x - f 1 * x) by ring, abs_mul, Nat.abs_cast] at k
    exact k
  linarith

/-- Cauchy z monotonostjo na ℝ.
pomozno -/
theorem monotona {f : ℝ → ℝ} (h : Cauchy f) (hm : Monotone f) (x : ℝ) : f x = f 1 * x := by
  have hp : ∀ y : ℝ, 0 ≤ y → f y = f 1 * y := fun y hy =>
    monotona_pol (fun a b _ _ => h a b) (fun a b _ hab => hm hab) hy
  rcases le_total 0 x with hx | hx
  · exact hp x hx
  · have := hp (-x) (by linarith)
    rw [nasprotna h] at this
    linarith

/-- Cauchy z omejenostjo na intervalu.
pomozno -/
theorem omejena {f : ℝ → ℝ} (h : Cauchy f) {p q M : ℝ} (hpq : p < q) (hM : ∀ x, p < x → x < q → |f x| ≤ M) (x : ℝ) :
    f x = f 1 * x := by
  have key : ∀ y : ℝ, |f y - f 1 * y| ≤ M + |f 1| * (|p| + |q|) := by
    intro y
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show y - q < y - p by linarith)
    have e : f y - f 1 * y = f (y - r) - f 1 * (y - r) := by
      have := h (y - r) r
      rw [sub_add_cancel, na_Q h r] at this
      rw [this]; ring
    have hb : |y - r| ≤ |p| + |q| := by
      rw [abs_le]
      constructor <;> linarith [neg_abs_le p, le_abs_self q, abs_nonneg p, abs_nonneg q]
    rw [e]
    calc |f (y - r) - f 1 * (y - r)| ≤ |f (y - r)| + |f 1 * (y - r)| := abs_sub _ _
      _ ≤ M + |f 1| * (|p| + |q|) := by
        rw [abs_mul]
        exact add_le_add (hM _ (by linarith) (by linarith)) (mul_le_mul_of_nonneg_left hb (abs_nonneg _))
  have := nic_iz_mej (d := f x - f 1 * x) fun n => by
    have k := key (n * x)
    rw [veckratnik' h, show n * f x - f 1 * (n * x) = n * (f x - f 1 * x) by ring, abs_mul, Nat.abs_cast] at k
    exact k
  linarith

/-- Cauchy z zveznostjo.
pomozno -/
theorem zvezna {f : ℝ → ℝ} (h : Cauchy f) (hc : Continuous f) (x : ℝ) : f x = f 1 * x := by
  have : f (x • 1) = x • f 1 := map_real_smul (AddMonoidHom.mk' f h) hc x 1
  simpa [mul_comm] using this

/-- Obstaja aditivna funkcija, ki ni oblike cx.
pomozno -/
theorem nenavadna : ∃ f : ℝ → ℝ, Cauchy f ∧ ¬ ∃ c, ∀ x, f x = c * x := by
  have h1 : (1 : ℝ) ∉ Submodule.span ℚ {√2} := by
    intro h
    obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp h
    rw [Rat.smul_def] at ha
    have ha0 : a ≠ 0 := by rintro rfl; simp at ha
    refine irrational_sqrt_two ⟨a⁻¹, ?_⟩
    have : (a : ℝ) ≠ 0 := by exact_mod_cast ha0
    push_cast
    field_simp
    linarith
  obtain ⟨g, hg1, hg2⟩ := Submodule.exists_le_ker_of_notMem h1
  have hg3 : g √2 = 0 := hg2 (Submodule.mem_span_singleton_self _)
  refine ⟨fun x => (g x : ℝ), fun x y => by simp, ?_⟩
  rintro ⟨c, hc⟩
  have e1 := hc √2
  have e2 := hc 1
  simp only [hg3, Rat.cast_zero] at e1
  have hc0 : c = 0 := (mul_eq_zero.mp e1.symm).resolve_right (by positivity)
  rw [hc0, zero_mul] at e2
  have e3 : ((g 1 : ℚ) : ℝ) = 0 := e2
  exact hg1 (by exact_mod_cast e3)

/-- Sorazmerna funkcija reši Cauchyjevo enačbo.
pomozno -/
theorem sorazmerna (c : ℝ) : Cauchy (fun x => c * x) := fun x y => mul_add c x y

/-! ## Razlaga: en primer do konca -/

/-- Uvod: vsaka funkcija f(x) = cx izpolni to enačbo (npr. sirup s c = 24).
trditev: MAT-TEK-SS/funkcijske-enacbe#enacba-sirupa
besedilo: »$$f(x + y) = f(x) + f(y)$$« -/
theorem enacba_sirupa (c : ℝ) : ∀ x y : ℝ, (fun t => c * t) (x + y) = (fun t => c * t) x + (fun t => c * t) y :=
  sorazmerna c

/-- Korak 1.
trditev: MAT-TEK-SS/funkcijske-enacbe#korak1
besedilo: »Vstavimo $x = y = 0$. Dobimo $f(0) = f(0) + f(0)$, torej $f(0) = 0$.« -/
theorem korak1 {f : ℝ → ℝ} (h : Cauchy f) : f 0 = f 0 + f 0 ∧ f 0 = 0 :=
  ⟨by simpa using h 0 0, nic h⟩

example := korak1 (sorazmerna 24)

/-- Premisli: x + 1 ni rešitev, ker ima vrednost 1 pri 0.
trditev: MAT-TEK-SS/funkcijske-enacbe#x-plus-ena
besedilo: »Vsaka rešitev mora imeti $f(0) = 0$, ta funkcija pa ima $f(0) = 1$.« -/
theorem x_plus_ena : (∀ f : ℝ → ℝ, Cauchy f → f 0 = 0) ∧ (fun x : ℝ => x + 1) 0 = 1 ∧
    ¬ Cauchy (fun x => x + 1) :=
  ⟨fun _ h => nic h, by norm_num, fun h => by have := nic h; norm_num at this⟩

example := x_plus_ena.1 _ (sorazmerna 24)

/-- Korak 2.
trditev: MAT-TEK-SS/funkcijske-enacbe#korak2
besedilo: »Vstavimo $y = x$: $f(2x) = 2f(x)$. Nato $y = 2x$: $f(3x) = f(x) + f(2x) = 3f(x)$. Tako nadaljujemo in dobimo $f(nx) = n f(x)$ za vsako naravno število $n$. Pri $x = 1$ to da $f(n) = nc$.« -/
theorem korak2 {f : ℝ → ℝ} (h : Cauchy f) : (∀ x, f (2 * x) = 2 * f x) ∧
    (∀ x, f (3 * x) = f x + f (2 * x) ∧ f x + f (2 * x) = 3 * f x) ∧ (∀ (n : ℕ) x, f (n * x) = n * f x) ∧
      ∀ n : ℕ, f n = n * f 1 := by
  have h2 : ∀ x, f (2 * x) = 2 * f x := fun x => by rw [two_mul, h]; ring
  refine ⟨h2, fun x => ⟨by rw [← h]; congr 1; ring, by rw [h2]; ring⟩, veckratnik' h, fun n => ?_⟩
  simpa using veckratnik' h n 1

example := korak2 (sorazmerna 24)

/-- Korak 3.
trditev: MAT-TEK-SS/funkcijske-enacbe#korak3
besedilo: »Vstavimo $y = -x$: $f(0) = f(x) + f(-x)$. Ker je $f(0) = 0$, je $f(-x) = -f(x)$. Zato tudi $f(-n) = -nc$.« -/
theorem korak3 {f : ℝ → ℝ} (h : Cauchy f) : (∀ x, f 0 = f x + f (-x)) ∧ f 0 = 0 ∧ (∀ x, f (-x) = -f x) ∧
    ∀ n : ℕ, f (-n) = -(n * f 1) :=
  ⟨fun x => by rw [← h, add_neg_cancel], nic h, nasprotna h, fun n => by rw [nasprotna h, (korak2 h).2.2.2]⟩

example := korak3 (sorazmerna 24)

/-- Korak 4 (q ≠ 0, p celo število).
trditev: MAT-TEK-SS/funkcijske-enacbe#korak4
besedilo: »Iz koraka 2 pri $x = \frac{1}{q}$ in $n = q$ dobimo $f(1) = q \cdot f\!\left(\frac{1}{q}\right)$, torej $f\!\left(\frac{1}{q}\right) = \frac{c}{q}$. Še enkrat korak 2: $f\!\left(\frac{p}{q}\right) = p \cdot \frac{c}{q}$.« -/
theorem korak4 {f : ℝ → ℝ} (h : Cauchy f) (p : ℤ) {q : ℕ} (hq : q ≠ 0) :
    f 1 = q * f (1 / q) ∧ f (1 / q) = f 1 / q ∧ f (p / q) = p * (f 1 / q) := ulomek h p hq

example := korak4 (sorazmerna 24) 5 (q := 2) (by norm_num)

/-- Pregled korakov, prva vrstica.
trditev: MAT-TEK-SS/funkcijske-enacbe#pregled-nic
besedilo: »| $x = y = 0$ | $f(0) = 0$ |« -/
theorem pregled_nic {f : ℝ → ℝ} (h : Cauchy f) : f 0 = 0 := nic h

example := pregled_nic (sorazmerna 24)

/-- Pregled korakov, druga vrstica.
trditev: MAT-TEK-SS/funkcijske-enacbe#pregled-naravna
besedilo: »| $y = x$, … | $f(n) = nc$ |« -/
theorem pregled_naravna {f : ℝ → ℝ} (h : Cauchy f) (n : ℕ) : f n = n * f 1 := (korak2 h).2.2.2 n

example := pregled_naravna (sorazmerna 24) 5

/-- Pregled korakov, tretja vrstica.
trditev: MAT-TEK-SS/funkcijske-enacbe#pregled-nasprotna
besedilo: »| $y = -x$ | $f(-x) = -f(x)$ |« -/
theorem pregled_nasprotna {f : ℝ → ℝ} (h : Cauchy f) (x : ℝ) : f (-x) = -f x := nasprotna h x

example := pregled_nasprotna (sorazmerna 24) 5

/-- Pregled korakov, četrta vrstica.
trditev: MAT-TEK-SS/funkcijske-enacbe#pregled-ulomek
besedilo: »| ulomek $\frac{1}{q}$ | $f(\frac{p}{q}) = \frac{p}{q} c$ |« -/
theorem pregled_ulomek {f : ℝ → ℝ} (h : Cauchy f) (p : ℤ) {q : ℕ} (hq : q ≠ 0) : f (p / q) = p / q * f 1 := by
  rw [(ulomek h p hq).2.2]; ring

example := pregled_ulomek (sorazmerna 24) 5 (q := 2) (by norm_num)

/-- Razlaga: vrednosti za c = 24 sledijo že iz enačbe.
trditev: MAT-TEK-SS/funkcijske-enacbe#sirup
besedilo: »to da $f(5) = 120$ in $f(2{,}5) = 60$. Enačba velja tudi pri negativnih številih, kjer za sirup nimajo več pomena, zato je $f(-5) = -120$.« -/
theorem sirup {f : ℝ → ℝ} (h : Cauchy f) (h1 : f 1 = 24) : f 5 = 120 ∧ f 2.5 = 60 ∧ f (-5) = -120 := by
  have a := na_Q h 5
  have b := na_Q h (5 / 2)
  push_cast at a b
  rw [h1] at a b
  have a' : f 5 = 120 := by rw [a]; norm_num
  exact ⟨a', by rw [show (2.5 : ℝ) = 5 / 2 by norm_num, b]; norm_num, by rw [nasprotna h, a']⟩

example := sirup (sorazmerna 24) (by norm_num)

/-- Razlaga: na vseh racionalnih številih je f(x) = cx, c = f(1).
trditev: MAT-TEK-SS/funkcijske-enacbe#na-racionalnih
besedilo: »Na vseh racionalnih številih je torej $f(x) = cx$.« -/
theorem na_racionalnih {f : ℝ → ℝ} (h : Cauchy f) (r : ℚ) : f r = f 1 * r := na_Q h r

example := na_racionalnih (sorazmerna 24) (5 / 2)

/-! ## Razlaga: substitucije in injektivnost -/

/-- Razlaga: izbira x = f(y) izniči argument, ostane f(0).
trditev: MAT-TEK-SS/funkcijske-enacbe#argument-nic
besedilo: »izbira, ki argument izniči: če nastopa $f(x - f(y))$, vstavimo $x = f(y)$.« -/
theorem argument_nic (f : ℝ → ℝ) (x y : ℝ) (hx : x = f y) : x - f y = 0 ∧ f (x - f y) = f 0 := by
  rw [hx, sub_self]; exact ⟨rfl, rfl⟩

example := argument_nic (fun t => t) 1 1 rfl

/-- Razlaga: definicija, oblika »različni vhodi dajo različne izhode« in protiprimer x².
trditev: MAT-TEK-SS/funkcijske-enacbe#injektivnost
besedilo: »Funkcija $f$ je **injektivna**, če iz $f(a) = f(b)$ sledi $a = b$. Z drugimi besedami: različni vhodi dajo različne izhode. Funkcija $f(x) = x^2$ ni injektivna, saj je $f(-2) = f(2)$.« -/
theorem injektivnost (f : ℝ → ℝ) : (Function.Injective f ↔ ∀ a b, f a = f b → a = b) ∧
    (Function.Injective f ↔ ∀ a b, a ≠ b → f a ≠ f b) ∧ (-2 : ℝ) ^ 2 = 2 ^ 2 ∧
      ¬ Function.Injective (fun x : ℝ => x ^ 2) := by
  refine ⟨Iff.rfl, ⟨fun h a b hab => h.ne hab, fun h a b hab => by_contra fun hn => h a b hn hab⟩, by norm_num, ?_⟩
  intro h
  have := @h (-2) 2 (by norm_num)
  norm_num at this

example := (injektivnost (fun x => x)).1.mp Function.injective_id 1 1 rfl

/-- Razlaga: iz f(f(x)) = x + 5 sledi injektivnost.
trditev: MAT-TEK-SS/funkcijske-enacbe#injektivna-pet
besedilo: »Primer: velja $f(f(x)) = x + 5$ (enačba). Iz $f(a) = f(b)$ sledi $f(f(a)) = f(f(b))$, torej $a + 5 = b + 5$ in $a = b$.« -/
theorem injektivna_pet {f : ℝ → ℝ} (h : ∀ x, f (f x) = x + 5) {a b : ℝ} (hab : f a = f b) :
    f (f a) = f (f b) ∧ a + 5 = b + 5 ∧ a = b := by
  have h1 : f (f a) = f (f b) := by rw [hab]
  have h2 := h1
  rw [h, h] at h2
  exact ⟨h1, h2, by linarith⟩

example := injektivna_pet (f := fun x => x + 5 / 2) (fun x => by ring) (a := 1) (b := 1) rfl

/-- Razlaga: pri injektivni f smemo krajšati, pri neinjektivni za neka A ≠ B ne velja.
trditev: MAT-TEK-SS/funkcijske-enacbe#krajsanje
besedilo: »Uporabimo jo takrat, ko pridemo do $f(A) = f(B)$: smemo »pokrajšati« $f$ in dobimo $A = B$. Pri neinjektivni funkciji tak sklep ni dovoljen.« -/
theorem krajsanje (f : ℝ → ℝ) : (Function.Injective f → ∀ A B, f A = f B → A = B) ∧
    (¬ Function.Injective f → ∃ A B, f A = f B ∧ A ≠ B) := by
  refine ⟨fun h A B hAB => h hAB, fun h => ?_⟩
  simpa [Function.Injective] using h

example := (krajsanje (fun x => x)).1 Function.injective_id

/-- Kubični koren vseh realnih števil obstaja.
pomozno -/
theorem kubni_koren : ∃ f : ℝ → ℝ, ∀ x, f x ^ 3 = x := by
  have h : ∀ x : ℝ, ∃ y : ℝ, y ^ 3 = x := by
    have hp : ∀ x : ℝ, 0 ≤ x → ∃ y : ℝ, y ^ 3 = x := fun x hx =>
      ⟨x ^ (1 / (3 : ℝ)), by rw [← Real.rpow_natCast, ← Real.rpow_mul hx]; norm_num⟩
    intro x
    rcases le_total 0 x with hx | hx
    · exact hp x hx
    · obtain ⟨y, hy⟩ := hp (-x) (by linarith)
      exact ⟨-y, by linear_combination -hy⟩
  exact ⟨fun x => (h x).choose, fun x => (h x).choose_spec⟩

/-- Premisli: iz f(x)³ = x sledi injektivnost; splošno, če se x izrazi iz f(x).
trditev: MAT-TEK-SS/funkcijske-enacbe#injektivna-kub
besedilo: »Da. Iz $f(a) = f(b)$ sledi $f(a)^3 = f(b)^3$, to pa je $a = b$. Vedno, ko se da $x$ izraziti iz $f(x)$, je $f$ injektivna.« -/
theorem injektivna_kub {f : ℝ → ℝ} (h : ∀ x, f x ^ 3 = x) :
    (∀ a b, f a = f b → f a ^ 3 = f b ^ 3 ∧ a = b) ∧
      ∀ g : ℝ → ℝ, (∃ u : ℝ → ℝ, ∀ x, u (g x) = x) → Function.Injective g := by
  refine ⟨fun a b hab => ⟨by rw [hab], by rw [← h a, hab, h b]⟩, ?_⟩
  rintro g ⟨u, hu⟩ a b hab
  rw [← hu a, hab, hu b]

example := (injektivna_kub (f := kubni_koren.choose) kubni_koren.choose_spec).2 (fun x => x) ⟨fun x => x, fun _ => rfl⟩

/-! ## Razlaga: Cauchyjeva enačba -/

/-- Izrek, prvi del: aditivna f : ℚ → ℝ je f(x) = cx s c = f(1).
trditev: MAT-TEK-SS/funkcijske-enacbe#cauchy-na-q
besedilo: »Če $f$ slika iz $\mathbb{Q}$, je $f(x) = cx$ in $c = f(1)$.« -/
theorem cauchy_na_q {f : ℚ → ℝ} (h : ∀ x y, f (x + y) = f x + f y) (x : ℚ) : f x = f 1 * x := by
  have := map_rat_smul (AddMonoidHom.mk' f h) x 1
  simp only [smul_eq_mul, mul_one, AddMonoidHom.mk'_apply, Rat.smul_def] at this
  rw [this]; ring

example := cauchy_na_q (f := fun x => 24 * (x : ℝ)) (fun x y => by push_cast; ring) 5

/-- Izrek, drugi del: na ℝ zadošča zveznost, monotonost (naraščajoča ali padajoča) ali omejenost na intervalu.
trditev: MAT-TEK-SS/funkcijske-enacbe#cauchy-na-r
besedilo: »Na $\mathbb{R}$ to velja, če $f$ izpolni še en pogoj: je zvezna, ali monotona, ali omejena na kakem intervalu.« -/
theorem cauchy_na_r {f : ℝ → ℝ} (h : Cauchy f)
    (hp : Continuous f ∨ (Monotone f ∨ Antitone f) ∨ ∃ p q M : ℝ, p < q ∧ ∀ x, p < x → x < q → |f x| ≤ M) (x : ℝ) :
    f x = f 1 * x := by
  rcases hp with hc | (hm | hm) | ⟨p, q, M, hpq, hM⟩
  · exact zvezna h hc x
  · exact monotona h hm x
  · have : -f x = -f 1 * x := monotona (f := fun t => -f t) (fun a b => by simp only [h a b]; ring) (fun a b hab => neg_le_neg (hm hab)) x
    linarith
  · exact omejena h hpq hM x

example := cauchy_na_r (sorazmerna 24) (Or.inl (by fun_prop)) 5

/-- Razlaga: brez pogoja obstaja aditivna funkcija, ki ni oblike cx.
trditev: MAT-TEK-SS/funkcijske-enacbe#cauchy-brez-pogoja
besedilo: »Brez takega pogoja obstajajo tudi zelo nenavadne rešitve« -/
theorem cauchy_brez_pogoja : ∃ f : ℝ → ℝ, (∀ x y, f (x + y) = f x + f y) ∧ ¬ ∃ c, ∀ x, f x = c * x := nenavadna

/-- Simulacija: med 2x, x² in x + 1 je rešitev le 2x; protiprimer x + 1 je že pri 0, 0.
trditev: MAT-TEK-SS/funkcijske-enacbe#simulacija-kandidati
besedilo: »Opazi, da preizkus prestane le $2x$; pri $x + 1$ simulacija takoj najde protiprimer.« -/
theorem simulacija_kandidati : Cauchy (fun x => 2 * x) ∧ ¬ Cauchy (fun x => x ^ 2) ∧ ¬ Cauchy (fun x => x + 1) ∧
    ((0 : ℝ) + 0) + 1 ≠ (0 + 1) + (0 + 1) :=
  ⟨sorazmerna 2, fun h => by have := h 1 1; norm_num at this, x_plus_ena.2.2, by norm_num⟩

/-! ## Primer 1 -/

/-- Rešitev primera 1. -/
noncomputable def p1 (x : ℝ) : ℝ := (x ^ 2 - 4 * x + 2) / 3

/-- Funkcija p1 izpolni enačbo f(x) + 2f(1 − x) = x².
pomozno -/
theorem p1_enacba (x : ℝ) : p1 x + 2 * p1 (1 - x) = x ^ 2 := by unfold p1; ring

/-- Primer 1, korak 1.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer1-zamenjava
besedilo: »Vstavimo $1 - x$ namesto $x$. Ker je $1 - (1 - x) = x$, dobimo $f(1 - x) + 2f(x) = (1 - x)^2$.« -/
theorem primer1_zamenjava {f : ℝ → ℝ} (h : ∀ x, f x + 2 * f (1 - x) = x ^ 2) (x : ℝ) :
    1 - (1 - x) = x ∧ f (1 - x) + 2 * f x = (1 - x) ^ 2 := by
  have e : 1 - (1 - x) = x := by ring
  have := h (1 - x)
  rw [e] at this
  exact ⟨e, this⟩

example := primer1_zamenjava p1_enacba 3

/-- Primer 1, korak 2.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer1-sistem
besedilo: »Označimo $A = f(x)$ in $B = f(1 - x)$. Imamo sistem $A + 2B = x^2$ in $2A + B = (1 - x)^2$.« -/
theorem primer1_sistem {f : ℝ → ℝ} (h : ∀ x, f x + 2 * f (1 - x) = x ^ 2) {x A B : ℝ} (hA : A = f x)
    (hB : B = f (1 - x)) : A + 2 * B = x ^ 2 ∧ 2 * A + B = (1 - x) ^ 2 := by
  subst hA hB
  exact ⟨h x, by linarith [(primer1_zamenjava h x).2]⟩

example := primer1_sistem p1_enacba (x := 3) rfl rfl

/-- Primer 1, korak 3.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer1-resitev
besedilo: »Drugo enačbo pomnožimo z $2$ in odštejemo prvo: $3A = 2(1 - x)^2 - x^2$, torej $f(x) = \frac{x^2 - 4x + 2}{3}$.« -/
theorem primer1_resitev {f : ℝ → ℝ} (h : ∀ x, f x + 2 * f (1 - x) = x ^ 2) (x : ℝ) :
    3 * f x = 2 * (1 - x) ^ 2 - x ^ 2 ∧ f x = (x ^ 2 - 4 * x + 2) / 3 := by
  obtain ⟨h1, h2⟩ := primer1_sistem h (x := x) rfl rfl
  exact ⟨by linarith, by linarith⟩

example := primer1_resitev p1_enacba 3

/-- Primer 1, korak 4.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer1-preizkus
besedilo: »Preizkus: $f(1 - x) = \frac{x^2 + 2x - 1}{3}$, zato je $f(x) + 2f(1 - x) = \frac{3x^2}{3} = x^2$. Rešitev je prava.« -/
theorem primer1_preizkus (x : ℝ) : p1 (1 - x) = (x ^ 2 + 2 * x - 1) / 3 ∧
    p1 x + 2 * p1 (1 - x) = 3 * x ^ 2 / 3 ∧ 3 * x ^ 2 / 3 = x ^ 2 := by
  refine ⟨by unfold p1; ring, by unfold p1; ring, by ring⟩

/-- Primer 1, korak 5.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer1-vrednost
besedilo: »$f(3) = \frac{9 - 12 + 2}{3} = -\frac{1}{3}$.« -/
theorem primer1_vrednost : p1 3 = (9 - 12 + 2) / 3 ∧ ((9 : ℝ) - 12 + 2) / 3 = -(1 / 3) := by norm_num [p1]

/-- Primer 1, odgovor: enačbo reši natanko ta funkcija.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer1-odgovor
besedilo: »Odgovor: edina rešitev je $f(x) = \frac{x^2 - 4x + 2}{3}$, zato je $f(3) = -\frac{1}{3}$.« -/
theorem primer1_odgovor (f : ℝ → ℝ) :
    ((∀ x, f x + 2 * f (1 - x) = x ^ 2) ↔ f = fun x => (x ^ 2 - 4 * x + 2) / 3) ∧
      ((∀ x, f x + 2 * f (1 - x) = x ^ 2) → f 3 = -(1 / 3)) := by
  refine ⟨⟨fun h => funext fun x => (primer1_resitev h x).2, ?_⟩, fun h => ?_⟩
  · rintro rfl x; ring
  · rw [(primer1_resitev h 3).2]; norm_num

example := (primer1_odgovor p1).2 p1_enacba

/-! ## Primer 2 -/

/-- Funkcija 1/2 − x izpolni enačbo f(x − f(y)) = 1 − x − y (priča za predpostavke).
pomozno -/
theorem p2_enacba (x y : ℝ) : (fun t : ℝ => 1 / 2 - t) (x - (fun t : ℝ => 1 / 2 - t) y) = 1 - x - y := by
  ring

/-- Primer 2 (formula): pri x = f(y) je argument 0.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer2-substitucija
besedilo: »Substitucija $x = f(y)$, da je argument na levi enak $0$« -/
theorem primer2_substitucija (f : ℝ → ℝ) (x y : ℝ) : x - f y = 0 ↔ x = f y := sub_eq_zero

/-- Primer 2, korak 1.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer2-vstavimo
besedilo: »Vstavimo $x = f(y)$: leva stran je $f(0)$, desna $1 - f(y) - y$.« -/
theorem primer2_vstavimo {f : ℝ → ℝ} (h : ∀ x y, f (x - f y) = 1 - x - y) (y : ℝ) :
    f (f y - f y) = f 0 ∧ f 0 = 1 - f y - y := by
  have := h (f y) y
  rw [sub_self] at this ⊢
  exact ⟨rfl, this⟩

example := primer2_vstavimo p2_enacba 1

/-- Primer 2, korak 2.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer2-izrazimo
besedilo: »Izrazimo $f(y)$: $f(y) = 1 - f(0) - y$. Z $a = 1 - f(0)$ je torej $f(y) = a - y$; neznana je le še konstanta $a$.« -/
theorem primer2_izrazimo {f : ℝ → ℝ} (h : ∀ x y, f (x - f y) = 1 - x - y) {a : ℝ} (ha : a = 1 - f 0) (y : ℝ) :
    f y = 1 - f 0 - y ∧ f y = a - y := by
  have := (primer2_vstavimo h y).2
  exact ⟨by linarith, by linarith⟩

example := primer2_izrazimo p2_enacba rfl 1

/-- Primer 2, korak 3: leva stran za kandidata f(y) = a − y.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer2-leva
besedilo: »Leva stran je $f(x - a + y) = a - x + a - y = 2a - x - y$.« -/
theorem primer2_leva {f : ℝ → ℝ} {a : ℝ} (hf : ∀ y, f y = a - y) (x y : ℝ) :
    f (x - f y) = f (x - a + y) ∧ f (x - a + y) = a - x + a - y ∧ a - x + a - y = 2 * a - x - y := by
  simp only [hf]
  exact ⟨by ring, by ring, by ring⟩

example := primer2_leva (f := fun y => 1 / 2 - y) (a := 1 / 2) (fun _ => rfl) 1 1

/-- Primer 2, korak 4: strani se ujemata za vse x, y natanko pri a = 1/2.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer2-a
besedilo: »Primerjamo z $1 - x - y$: $2a = 1$, torej $a = \frac{1}{2}$.« -/
theorem primer2_a (a : ℝ) : ((∀ x y : ℝ, 2 * a - x - y = 1 - x - y) ↔ 2 * a = 1) ∧ (2 * a = 1 ↔ a = 1 / 2) := by
  refine ⟨⟨fun h => by linarith [h 0 0], fun h x y => by rw [h]⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Primer 2, odgovor: enačbo reši natanko f(x) = 1/2 − x.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer2-odgovor
besedilo: »Odgovor: edina rešitev je $f(x) = \frac{1}{2} - x$.« -/
theorem primer2_odgovor (f : ℝ → ℝ) : (∀ x y, f (x - f y) = 1 - x - y) ↔ f = fun x => 1 / 2 - x := by
  constructor
  · intro h
    have hf := fun y => (primer2_izrazimo h rfl y).2
    have ha := (primer2_a (1 - f 0)).2.mp ((primer2_a (1 - f 0)).1.mp fun x y => by
      rw [← (primer2_leva hf x y).2.2, ← (primer2_leva hf x y).2.1, ← (primer2_leva hf x y).1, h])
    exact funext fun y => by rw [hf y, ha]
  · rintro rfl; exact p2_enacba

/-! ## Primer 3 -/

/-- Funkcija x + 2/3 izpolni enačbo f(f(x) + f(y)) = x + y + 2 (priča za predpostavke).
pomozno -/
theorem p3_enacba (x y : ℝ) :
    (fun t : ℝ => t + 2 / 3) ((fun t : ℝ => t + 2 / 3) x + (fun t : ℝ => t + 2 / 3) y) = x + y + 2 := by ring

/-- Primer 3 (formula): krajšanje injektivne f in zvezna rešitev Cauchyjeve enačbe.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-orodji
besedilo: »Injektivnost: iz $f(A) = f(B)$ sledi $A = B$. Cauchy: zvezna rešitev enačbe $g(x + y) = g(x) + g(y)$ je $g(x) = kx$.« -/
theorem primer3_orodji : (∀ f : ℝ → ℝ, Function.Injective f → ∀ A B, f A = f B → A = B) ∧
    ∀ g : ℝ → ℝ, Continuous g → ((∀ x y, g (x + y) = g x + g y) ↔ ∃ k, ∀ x, g x = k * x) := by
  refine ⟨fun f h A B hAB => h hAB, fun g hg => ⟨fun h => ⟨g 1, zvezna h hg⟩, ?_⟩⟩
  rintro ⟨k, hk⟩ x y
  rw [hk, hk, hk]; ring

example := primer3_orodji.2 (fun x => 2 * x) (by fun_prop)

/-- Primer 3, korak 1.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-injektivnost
besedilo: »Naj bo $f(a) = f(b)$. Vstavimo $x = a$, nato $x = b$, pri istem $y$. Ker je $f(a) = f(b)$, je leva stran obakrat enaka, zato $a + y + 2 = b + y + 2$ in $a = b$.« -/
theorem primer3_injektivnost {f : ℝ → ℝ} (h : ∀ x y, f (f x + f y) = x + y + 2) {a b : ℝ} (hab : f a = f b) (y : ℝ) :
    f (f a + f y) = f (f b + f y) ∧ a + y + 2 = b + y + 2 ∧ a = b := by
  have h1 : f (f a + f y) = f (f b + f y) := by rw [hab]
  have h2 := h1
  rw [h, h] at h2
  exact ⟨h1, h2, by linarith⟩

example := primer3_injektivnost (f := fun t => t + 2 / 3) p3_enacba (a := 1) (b := 1) rfl 0

/-- Primer 3, korak 2.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-para
besedilo: »Desna stran je odvisna le od $x + y$. Par $(x, y)$ in par $(x + y, 0)$ imata enako vsoto, zato $f(f(x) + f(y)) = f(f(x + y) + f(0))$.« -/
theorem primer3_para {f : ℝ → ℝ} (h : ∀ x y, f (f x + f y) = x + y + 2) (x y : ℝ) :
    x + y = x + y + 0 ∧ f (f x + f y) = f (f (x + y) + f 0) := by
  exact ⟨by ring, by rw [h, h]; ring⟩

example := primer3_para (f := fun t => t + 2 / 3) p3_enacba 1 2

/-- Primer 3, korak 3.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-krajsamo
besedilo: »Zaradi injektivnosti pokrajšamo $f$: $f(x) + f(y) = f(x + y) + f(0)$.« -/
theorem primer3_krajsamo {f : ℝ → ℝ} (h : ∀ x y, f (f x + f y) = x + y + 2) (x y : ℝ) :
    f x + f y = f (x + y) + f 0 := (primer3_injektivnost h (primer3_para h x y).2 0).2.2

example := primer3_krajsamo (f := fun t => t + 2 / 3) p3_enacba 1 2

/-- Primer 3, korak 4: g = f − f(0) je zvezna in aditivna, zato je f(x) = kx + c.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-cauchy
besedilo: »Označimo $c = f(0)$ in $g(x) = f(x) - c$. Iz koraka 3 dobimo $g(x + y) = g(x) + g(y)$. Funkcija $g$ je zvezna, zato $g(x) = kx$ in $f(x) = kx + c$.« -/
theorem primer3_cauchy {f : ℝ → ℝ} (h : ∀ x y, f (f x + f y) = x + y + 2) (hc : Continuous f) {c : ℝ} (hc0 : c = f 0)
    {g : ℝ → ℝ} (hg : ∀ x, g x = f x - c) :
    (∀ x y, g (x + y) = g x + g y) ∧ Continuous g ∧ ∃ k, ∀ x, g x = k * x ∧ f x = k * x + c := by
  have h1 : ∀ x y, g (x + y) = g x + g y := fun x y => by
    rw [hg, hg, hg]; linarith [primer3_krajsamo h x y]
  have h2 : Continuous g := by rw [funext hg]; fun_prop
  exact ⟨h1, h2, g 1, fun x => ⟨zvezna h1 h2 x, by rw [← zvezna h1 h2 x, hg]; ring⟩⟩

example := primer3_cauchy (f := fun t => t + 2 / 3) p3_enacba (by fun_prop) rfl (fun _ => rfl)

/-- Primer 3, korak 5: kandidat kx + c reši enačbo natanko pri k² = 1 in 2kc + c = 2.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-k-in-c
besedilo: »Velja $f(x) + f(y) = k(x + y) + 2c$, zato je leva stran $k^2(x + y) + 2kc + c$. Biti mora $x + y + 2$, torej $k^2 = 1$ in $2kc + c = 2$.« -/
theorem primer3_k_in_c {f : ℝ → ℝ} {k c : ℝ} (hf : ∀ x, f x = k * x + c) :
    (∀ x y, f x + f y = k * (x + y) + 2 * c) ∧ (∀ x y, f (f x + f y) = k ^ 2 * (x + y) + 2 * k * c + c) ∧
      ((∀ x y, f (f x + f y) = x + y + 2) ↔ k ^ 2 = 1 ∧ 2 * k * c + c = 2) := by
  have h2 : ∀ x y, f (f x + f y) = k ^ 2 * (x + y) + 2 * k * c + c := fun x y => by simp only [hf]; ring
  refine ⟨fun x y => by simp only [hf]; ring, h2, ⟨fun h => ?_, fun ⟨h3, h4⟩ x y => ?_⟩⟩
  · have a := h 0 0
    have b := h 1 0
    rw [h2] at a b
    constructor <;> linarith
  · rw [h2, h3]; linarith

example := primer3_k_in_c (f := fun x => 1 * x + 2 / 3) (fun _ => rfl)

/-- Primer 3, korak 6: rešitvi sistema za k in c.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-dve-moznosti
besedilo: »Pri $k = 1$ je $3c = 2$, $c = \frac{2}{3}$. Pri $k = -1$ je $-c = 2$, $c = -2$.« -/
theorem primer3_dve_moznosti (k c : ℝ) :
    (2 * 1 * c + c = 2 ↔ 3 * c = 2) ∧ (3 * c = 2 ↔ c = 2 / 3) ∧ (2 * (-1) * c + c = 2 ↔ -c = 2) ∧ (-c = 2 ↔ c = -2) ∧
      ((k ^ 2 = 1 ∧ 2 * k * c + c = 2) ↔ (k = 1 ∧ c = 2 / 3) ∨ (k = -1 ∧ c = -2)) := by
  refine ⟨?_, ?_, ?_, ?_, ⟨?_, ?_⟩⟩
  any_goals (constructor <;> intro h <;> linarith)
  · rintro ⟨h1, h2⟩
    have h3 : (k - 1) * (k + 1) = 0 := by linarith
    rcases mul_eq_zero.mp h3 with h | h
    · obtain rfl : k = 1 := by linarith
      exact Or.inl ⟨rfl, by linarith⟩
    · obtain rfl : k = -1 := by linarith
      exact Or.inr ⟨rfl, by linarith⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Primer 3, odgovor: zvezne rešitve so natanko ti dve funkciji.
trditev: MAT-TEK-SS/funkcijske-enacbe#primer3-odgovor
besedilo: »Odgovor: rešitvi sta dve, $f(x) = x + \frac{2}{3}$ in $f(x) = -x - 2$.« -/
theorem primer3_odgovor (f : ℝ → ℝ) : (Continuous f ∧ ∀ x y, f (f x + f y) = x + y + 2) ↔
    f = (fun x => x + 2 / 3) ∨ f = fun x => -x - 2 := by
  constructor
  · rintro ⟨hc, h⟩
    obtain ⟨-, -, k, hk⟩ := primer3_cauchy h hc rfl (fun _ => rfl)
    have hf := fun x => (hk x).2
    rcases (primer3_dve_moznosti k (f 0)).2.2.2.2.mp ((primer3_k_in_c hf).2.2.mp h) with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl (funext fun x => by rw [hf x, h1, h2]; ring)
    · exact Or.inr (funext fun x => by rw [hf x, h1, h2]; ring)
  · rintro (rfl | rfl)
    · exact ⟨by fun_prop, p3_enacba⟩
    · exact ⟨by fun_prop, fun x y => by ring⟩

/-! ## Primer 4: ledvice -/

/-- Primer 4 (formula): aditivna in naraščajoča na t ≥ 0 je f(t) = kt, k = f(1); pri k ≠ 0 je kt = V natanko pri t = V/k.
trditev: MAT-TEK-SS/funkcijske-enacbe#ledvice-formula
besedilo: »Cauchy z monotonostjo: $f(t) = kt$, nato $t = \frac{V}{k}$.« -/
theorem ledvice_formula {f : ℝ → ℝ} (h : ∀ s t, 0 ≤ s → 0 ≤ t → f (s + t) = f s + f t)
    (hm : ∀ s t, 0 ≤ s → s ≤ t → f s ≤ f t) (hk : f 1 ≠ 0) {t : ℝ} (ht : 0 ≤ t) (V : ℝ) :
    f t = f 1 * t ∧ (f t = V ↔ t = V / f 1) := by
  have e := monotona_pol h hm ht
  exact ⟨e, by rw [e, eq_div_iff hk, mul_comm]⟩

example := ledvice_formula (f := fun t => 125 * t) (fun s t _ _ => by ring) (fun s t _ hst => by linarith)
  (by norm_num) (t := 4) (by norm_num) 500

/-- Primer 4, korak 1.
trditev: MAT-TEK-SS/funkcijske-enacbe#ledvice-sorazmerna
besedilo: »Enačba je Cauchyjeva, $f$ je monotona, zato $f(t) = kt$.« -/
theorem ledvice_sorazmerna {f : ℝ → ℝ} (h : ∀ s t, 0 ≤ s → 0 ≤ t → f (s + t) = f s + f t)
    (hm : ∀ s t, 0 ≤ s → s ≤ t → f s ≤ f t) : ∃ k, ∀ t, 0 ≤ t → f t = k * t :=
  ⟨f 1, fun _ ht => monotona_pol h hm ht⟩

example := ledvice_sorazmerna (f := fun t => 125 * t) (fun s t _ _ => by ring) (fun s t _ hst => by linarith)

/-- Primer 4, korak 2: 1 L = 1000 mL.
trditev: MAT-TEK-SS/funkcijske-enacbe#ledvice-pretvorba
besedilo: »Pretvorimo: $180\,\mathrm{L} = 180\,000\,\mathrm{mL}$.« -/
theorem ledvice_pretvorba : (180 : ℝ) * 1000 = 180000 := by norm_num

/-- Primer 4, rešitev: k = 500/4 = 125, 180 000 mL je natanko po 180 000/125 = 1440 min = 24 h.
trditev: MAT-TEK-SS/funkcijske-enacbe#ledvice-odgovor
besedilo: »$k = \frac{500\,\mathrm{mL}}{4\,\mathrm{min}} = 125\,\mathrm{mL/min}$. Nato $t = \frac{180\,000\,\mathrm{mL}}{125\,\mathrm{mL/min}} = 1440\,\mathrm{min} = 24\,\mathrm{h}$. Ledvice v enem dnevu prefiltrirajo približno $180\,\mathrm{L}$ plazme.« -/
theorem ledvice_odgovor {f : ℝ → ℝ} (h : ∀ s t, 0 ≤ s → 0 ≤ t → f (s + t) = f s + f t)
    (hm : ∀ s t, 0 ≤ s → s ≤ t → f s ≤ f t) (h4 : f 4 = 500) :
    f 1 = 500 / 4 ∧ (500 : ℝ) / 4 = 125 ∧ (∀ t, 0 ≤ t → (f t = 180 * 1000 ↔ t = 180000 / 125)) ∧
      (180000 : ℝ) / 125 = 1440 ∧ (1440 : ℝ) = 24 * 60 ∧ f (24 * 60) = 180 * 1000 := by
  have e4 := monotona_pol h hm (show (0 : ℝ) ≤ 4 by norm_num)
  have h1 : f 1 = 125 := by linarith
  refine ⟨by rw [h1]; norm_num, by norm_num, fun t ht => ?_, by norm_num, by norm_num, ?_⟩
  · rw [monotona_pol h hm ht, h1]
    constructor <;> intro h <;> linarith
  · rw [monotona_pol h hm (by norm_num), h1]; norm_num

example := ledvice_odgovor (f := fun t => 125 * t) (fun s t _ _ => by ring) (fun s t _ hst => by linarith) (by norm_num)

/-! ## Tipične napake -/

/-- Tipična napaka: enačba primera 3 ima natanko dve zvezni rešitvi.
trditev: MAT-TEK-SS/funkcijske-enacbe#napaka-ugibanje
besedilo: »Naloga sprašuje po *vseh* rešitvah. Primer 3 ima dve« -/
theorem napaka_ugibanje : {f : ℝ → ℝ | Continuous f ∧ ∀ x y, f (f x + f y) = x + y + 2}.ncard = 2 := by
  have e : {f : ℝ → ℝ | Continuous f ∧ ∀ x y, f (f x + f y) = x + y + 2} =
      {(fun x => x + 2 / 3), (fun x => -x - 2)} := Set.ext fun f => primer3_odgovor f
  rw [e, Set.ncard_pair]
  intro h
  have := congrFun h 0
  norm_num at this

/-- Tipična napaka: kandidat a − y reši enačbo natanko pri a = 1/2, kandidatov pa je neskončno.
trditev: MAT-TEK-SS/funkcijske-enacbe#napaka-brez-preizkusa
besedilo: »V primeru 2 šele preizkus določi $a = \frac{1}{2}$; brez njega bi navedel neskončno funkcij, od katerih je prava ena.« -/
theorem napaka_brez_preizkusa :
    (∀ a : ℝ, (∀ x y : ℝ, (fun t => a - t) (x - (fun t => a - t) y) = 1 - x - y) ↔ a = 1 / 2) ∧
      (Set.range fun a : ℝ => fun t : ℝ => a - t).Infinite := by
  constructor
  · intro a
    rw [← (primer2_a a).2, ← (primer2_a a).1]
    refine forall₂_congr fun x y => ?_
    rw [show (fun t => a - t) (x - (fun t => a - t) y) = 2 * a - x - y by ring]
  · refine Set.infinite_range_of_injective fun a b h => ?_
    simpa using congrFun h 0

/-- Tipična napaka: x² ni injektivna.
trditev: MAT-TEK-SS/funkcijske-enacbe#napaka-krajsanje
besedilo: »Pri $f(x) = x^2$ je $f(-3) = f(3)$, a $-3 \ne 3$.« -/
theorem napaka_krajsanje : (fun x : ℝ => x ^ 2) (-3) = (fun x : ℝ => x ^ 2) 3 ∧ (-3 : ℝ) ≠ 3 := by norm_num

/-- Celoten Cauchyjev izrek: ℚ, ℝ s pogojem in protiprimer brez pogoja.
pomozno -/
theorem cauchy_vse : (∀ f : ℚ → ℝ, (∀ x y, f (x + y) = f x + f y) → ∀ x, f x = f 1 * x) ∧
    (∀ f : ℝ → ℝ, Cauchy f →
      (Continuous f ∨ (Monotone f ∨ Antitone f) ∨ ∃ p q M : ℝ, p < q ∧ ∀ x, p < x → x < q → |f x| ≤ M) →
        ∀ x, f x = f 1 * x) ∧ ∃ f : ℝ → ℝ, Cauchy f ∧ ¬ ∃ c, ∀ x, f x = c * x :=
  ⟨fun _ h => cauchy_na_q h, fun _ h hp => cauchy_na_r h hp, nenavadna⟩

/-- Tipična napaka: na ℚ vedno f(x) = cx, na ℝ ob zveznosti, monotonosti ali omejenosti na intervalu, brez pogoja pa ne vedno.
trditev: MAT-TEK-SS/funkcijske-enacbe#napaka-cauchy
besedilo: »Na $\mathbb{Q}$ je to res, na $\mathbb{R}$ pa le ob dodatnem pogoju (zveznost, monotonost, omejenost na intervalu).« -/
theorem napaka_cauchy : (∀ f : ℚ → ℝ, (∀ x y, f (x + y) = f x + f y) → ∀ x, f x = f 1 * x) ∧
    (∀ f : ℝ → ℝ, Cauchy f →
      (Continuous f ∨ (Monotone f ∨ Antitone f) ∨ ∃ p q M : ℝ, p < q ∧ ∀ x, p < x → x < q → |f x| ≤ M) →
        ∀ x, f x = f 1 * x) ∧ ∃ f : ℝ → ℝ, Cauchy f ∧ ¬ ∃ c, ∀ x, f x = c * x := cauchy_vse

example := napaka_cauchy.2.1 _ (sorazmerna 24) (Or.inl (by fun_prop))

/-- Tipična napaka: 0 in −x nista med pozitivnimi števili.
trditev: MAT-TEK-SS/funkcijske-enacbe#napaka-obmocje
besedilo: »Če $f$ slika iz pozitivnih realnih števil, substitucija $x = 0$ ali $y = -x$ ni dovoljena.« -/
theorem napaka_obmocje : (0 : ℝ) ∉ Set.Ioi (0 : ℝ) ∧ ∀ x ∈ Set.Ioi (0 : ℝ), -x ∉ Set.Ioi (0 : ℝ) := by
  refine ⟨by simp, fun x hx h => ?_⟩
  simp only [Set.mem_Ioi] at hx h
  linarith

example := napaka_obmocje.2 1 (by simp)

/-! ## Povzetek in »Drugače« -/

/-- Povzetek: definicija injektivnosti.
trditev: MAT-TEK-SS/funkcijske-enacbe#povzetek-injektivna
besedilo: »$f$ je injektivna, če iz $f(a) = f(b)$ sledi $a = b$« -/
theorem povzetek_injektivna (f : ℝ → ℝ) : Function.Injective f ↔ ∀ a b, f a = f b → a = b := Iff.rfl

example := (povzetek_injektivna (fun x => x)).mp Function.injective_id 1 1 rfl

/-- Povzetek: Cauchyjev izrek na ℚ in na ℝ.
trditev: MAT-TEK-SS/funkcijske-enacbe#povzetek-cauchy
besedilo: »Cauchyjeva enačba $f(x + y) = f(x) + f(y)$: na $\mathbb{Q}$ je $f(x) = cx$, na $\mathbb{R}$ le ob zveznosti, monotonosti ali omejenosti na intervalu.« -/
theorem povzetek_cauchy : (∀ f : ℚ → ℝ, (∀ x y, f (x + y) = f x + f y) → ∀ x, f x = f 1 * x) ∧
    (∀ f : ℝ → ℝ, Cauchy f →
      (Continuous f ∨ (Monotone f ∨ Antitone f) ∨ ∃ p q M : ℝ, p < q ∧ ∀ x, p < x → x < q → |f x| ≤ M) →
        ∀ x, f x = f 1 * x) ∧ ∃ f : ℝ → ℝ, Cauchy f ∧ ¬ ∃ c, ∀ x, f x = c * x := cauchy_vse

example := povzetek_cauchy.2.1 _ (sorazmerna 24) (Or.inl (by fun_prop))

/-- Drugače: f(0) = 0 izloči x + 1.
trditev: MAT-TEK-SS/funkcijske-enacbe#preiskava
besedilo: »$f(0) = 0$, torej $x + 1$ odpade« -/
theorem preiskava : (∀ f : ℝ → ℝ, Cauchy f → f 0 = 0) ∧ ¬ Cauchy (fun x => x + 1) := ⟨x_plus_ena.1, x_plus_ena.2.2⟩

example := preiskava.1 _ (sorazmerna 24)

/-- Racionalni r < x < s lahko izberemo tako, da so r, s poljubno blizu x ter cr, cs poljubno blizu cx.
pomozno -/
theorem poljubno_blizu (c x : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ r s : ℚ, ((r : ℝ) < x ∧ x < s) ∧
    (|(r : ℝ) - x| < ε ∧ |(s : ℝ) - x| < ε) ∧ |c * r - c * x| < ε ∧ |c * s - c * x| < ε := by
  have hd : 0 < ε / (|c| + 1) := by positivity
  obtain ⟨r, h1, h2⟩ := exists_rat_btwn (show x - ε / (|c| + 1) < x by linarith)
  obtain ⟨s, h3, h4⟩ := exists_rat_btwn (show x < x + ε / (|c| + 1) by linarith)
  have k : ∀ y : ℝ, |y - x| < ε / (|c| + 1) → |y - x| < ε ∧ |c * y - c * x| < ε := fun y hy => by
    rw [lt_div_iff₀ (by positivity)] at hy
    rw [← mul_sub, abs_mul]
    constructor <;> nlinarith [abs_nonneg (y - x), mul_nonneg (abs_nonneg c) (abs_nonneg (y - x))]
  have kr := k r (by rw [abs_lt]; constructor <;> linarith)
  have ks := k s (by rw [abs_lt]; constructor <;> linarith)
  exact ⟨r, s, ⟨h2, h3⟩, ⟨kr.1, ks.1⟩, kr.2, ks.2⟩

example := poljubno_blizu 2 1 (ε := 1 / 10) (by norm_num)

/-- Bolj natančno: f naraščajoča in f(x) = cx na ℚ; stisk med racionalna r < x < s, ki ju izberemo poljubno blizu x (cr in cs sta tedaj poljubno blizu cx), da f(x) = cx povsod.
trditev: MAT-TEK-SS/funkcijske-enacbe#zakaj-monotonost
besedilo: »Naj bo $f$ naraščajoča in $f(x) = cx$ na vseh racionalnih številih. Tedaj je $c = f(1) \ge f(0) = 0$. Vzemimo realni $x$ in racionalni števili $r < x < s$. Iz monotonosti sledi $cr = f(r) \le f(x) \le f(s) = cs$. Ker lahko $r$ in $s$ izberemo poljubno blizu $x$, se $cr$ in $cs$ poljubno približata $cx$, zato $f(x) = cx$.« -/
theorem zakaj_monotonost {f : ℝ → ℝ} {c : ℝ} (hm : Monotone f) (hq : ∀ r : ℚ, f r = c * r) (x : ℝ) :
    (c = f 1 ∧ f 1 ≥ f 0 ∧ f 0 = 0) ∧
      (∀ r s : ℚ, (r : ℝ) < x → x < s → c * r = f r ∧ f r ≤ f x ∧ f x ≤ f s ∧ f s = c * s) ∧
      (∀ ε : ℝ, 0 < ε → ∃ r s : ℚ, ((r : ℝ) < x ∧ x < s) ∧
        (|(r : ℝ) - x| < ε ∧ |(s : ℝ) - x| < ε) ∧ |c * r - c * x| < ε ∧ |c * s - c * x| < ε) ∧
      f x = c * x := by
  have h1 : f 1 = c := by simpa using hq 1
  have h0 : f 0 = 0 := by simpa using hq 0
  have hc : 0 ≤ c := by rw [← h1, ← h0]; exact hm zero_le_one
  have hs : ∀ r s : ℚ, (r : ℝ) < x → x < s → c * r = f r ∧ f r ≤ f x ∧ f x ≤ f s ∧ f s = c * s :=
    fun r s hr hs => ⟨(hq r).symm, hm hr.le, hm hs.le, hq s⟩
  refine ⟨⟨h1.symm, hm zero_le_one, h0⟩, hs, fun _ h => poljubno_blizu c x h, ?_⟩
  rcases hc.eq_or_lt with hc0 | hc0
  · obtain ⟨r, hr⟩ := exists_rat_lt x
    obtain ⟨s, hs'⟩ := exists_rat_gt x
    obtain ⟨a1, a2, a3, a4⟩ := hs r s hr hs'
    rw [← hc0, zero_mul] at a1 a4 ⊢
    linarith
  · rcases lt_trichotomy (f x) (c * x) with h | h | h
    · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show f x / c < x by rw [div_lt_iff₀ hc0]; linarith)
      rw [div_lt_iff₀ hc0] at hr1
      have := hm hr2.le
      rw [hq] at this
      linarith
    · exact h
    · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show x < f x / c by rw [lt_div_iff₀ hc0]; linarith)
      rw [lt_div_iff₀ hc0] at hr2
      have := hm hr1.le
      rw [hq] at this
      linarith

example := zakaj_monotonost (f := fun x => 2 * x) (c := 2) (fun a b h => by simpa using h) (fun _ => rfl) 1

/-- Bolj natančno: obstaja aditivna funkcija (ℚ-linearna, f(√2) = 0, f(1) ≠ 0), ki ni oblike cx.
trditev: MAT-TEK-SS/funkcijske-enacbe#ni-oblike-cx
besedilo: »Taka $f$ je aditivna, a ni oblike $cx$.« -/
theorem ni_oblike_cx : ∃ f : ℝ → ℝ, Cauchy f ∧ ¬ ∃ c, ∀ x, f x = c * x := nenavadna

/-- Bolj natančno: vsak od štirih pogojev (zveznost, monotonost, omejenost na intervalu, f(x) ≥ 0 za x ≥ 0) da f(x) = f(1)·x; brez pogoja to ne velja.
trditev: MAT-TEK-SS/funkcijske-enacbe#stirje-pogoji
besedilo: »pogoj (zveznost, monotonost, omejenost na intervalu ali $f(x) \ge 0$ za $x \ge 0$) je ključ, ki ga moraš najti ali dokazati.« -/
theorem stirje_pogoji : (∀ f : ℝ → ℝ, Cauchy f →
      (Continuous f ∨ (Monotone f ∨ Antitone f) ∨ (∃ p q M : ℝ, p < q ∧ ∀ x, p < x → x < q → |f x| ≤ M) ∨
        ∀ x, 0 ≤ x → 0 ≤ f x) → ∀ x, f x = f 1 * x) ∧
    ∃ f : ℝ → ℝ, Cauchy f ∧ ¬ ∃ c, ∀ x, f x = c * x := by
  refine ⟨fun f h hp x => ?_, nenavadna⟩
  rcases hp with hc | hm | hM | hn
  · exact cauchy_na_r h (Or.inl hc) x
  · exact cauchy_na_r h (Or.inr (Or.inl hm)) x
  · exact cauchy_na_r h (Or.inr (Or.inr hM)) x
  · refine monotona h (fun a b hab => ?_) x
    have := h a (b - a)
    rw [add_sub_cancel] at this
    linarith [hn (b - a) (by linarith)]

example := stirje_pogoji.1 _ (sorazmerna 24) (Or.inr (Or.inr (Or.inr fun x hx => by positivity)))

/-! ## Preveri se -/

/-- Preveri se: f(2x) = 2f(x) sledi iz aditivnosti; x + 1 je injektivna, a ni sorazmerna.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-dvojni
besedilo: »To je lastnost $f(2x) = 2f(x)$, ki izhaja iz aditivnosti. Injektivna je lahko tudi funkcija, ki ni sorazmerna.« -/
theorem kviz_dvojni : (∀ f : ℝ → ℝ, Cauchy f → ∀ x, f (2 * x) = 2 * f x) ∧
    ∃ f : ℝ → ℝ, Function.Injective f ∧ ¬ ∃ c, ∀ x, f x = c * x := by
  refine ⟨fun f h => (korak2 h).1, fun x => x + 1, fun a b h => by simpa using h, ?_⟩
  rintro ⟨c, hc⟩
  have := hc 0
  norm_num at this

example := kviz_dvojni.1 _ (sorazmerna 24)

/-- Preveri se: f(0) = 0 ne pomeni injektivnosti (x²).
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-ena-vrednost
besedilo: »To je $f(0) = 0$, ena posebna vrednost. Injektivnost primerja vse pare vhodov.« -/
theorem kviz_ena_vrednost : (fun x : ℝ => x ^ 2) 0 = 0 ∧ ¬ Function.Injective (fun x : ℝ => x ^ 2) :=
  ⟨by norm_num, (injektivnost id).2.2.2⟩

/-- Preveri se: injektivnost pomeni, da ima vsak dosežen izhod natanko en vhod.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-injektivnost
besedilo: »Injektivnost: iz $f(a) = f(b)$ sledi $a = b$. Če poznaš izhod, je vhod določen enolično.« -/
theorem kviz_injektivnost (f : ℝ → ℝ) : (Function.Injective f ↔ ∀ a b, f a = f b → a = b) ∧
    (Function.Injective f ↔ ∀ y ∈ Set.range f, ∃! x, f x = y) := by
  refine ⟨Iff.rfl, fun h y ⟨x, hx⟩ => ⟨x, hx, fun z hz => h (hz.trans hx.symm)⟩, fun h a b hab => ?_⟩
  exact (h (f b) ⟨b, rfl⟩).unique hab rfl

example := (kviz_injektivnost (fun x => x)).2.mp Function.injective_id 1 ⟨1, rfl⟩

/-- Preveri se: brez pogoja obstaja nezvezna aditivna funkcija na ℝ.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-nezvezne
besedilo: »Na $\mathbb{Q}$ je to res, na $\mathbb{R}$ pa brez pogoja obstajajo tudi nezvezne aditivne funkcije.« -/
theorem kviz_nezvezne : (∀ f : ℚ → ℝ, (∀ x y, f (x + y) = f x + f y) → ∀ x, f x = f 1 * x) ∧
    ∃ f : ℝ → ℝ, Cauchy f ∧ ¬ Continuous f := by
  obtain ⟨f, h1, h2⟩ := nenavadna
  exact ⟨cauchy_vse.1, f, h1, fun hc => h2 ⟨f 1, zvezna h1 hc⟩⟩

example := kviz_nezvezne.1 (fun x => 24 * (x : ℝ)) (fun x y => by push_cast; ring)

/-- Preveri se: kx + n reši enačbo natanko pri n = 0.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-premik
besedilo: »Iz $x = y = 0$ vedno sledi $f(0) = 0$, zato $n = 0$. Premik grafa ni dovoljen.« -/
theorem kviz_premik (k n : ℝ) : (∀ f : ℝ → ℝ, Cauchy f → f 0 = 0) ∧ (Cauchy (fun x => k * x + n) ↔ n = 0) := by
  refine ⟨x_plus_ena.1, fun h => by simpa using nic h, ?_⟩
  rintro rfl x y
  ring

example := (kviz_premik 1 0).1 _ (sorazmerna 24)

/-- Preveri se: cx je rešitev za vsak c.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-cx-resitve
besedilo: »Funkcije $f(x) = cx$ so še vedno rešitve; pogoj samo izloči druge.« -/
theorem kviz_cx_resitve : (∀ c : ℝ, Cauchy (fun x => c * x)) ∧
    ∀ f : ℝ → ℝ, Continuous f → (Cauchy f ↔ ∃ c, ∀ x, f x = c * x) :=
  ⟨sorazmerna, primer3_orodji.2⟩

example := kviz_cx_resitve.2 (fun x => 2 * x) (by fun_prop)

/-- Preveri se: na racionalnih številih f(x) = cx brez zveznosti.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-na-q
besedilo: »Koraki z naravnimi števili in ulomki ne potrebujejo zveznosti, zato na $\mathbb{Q}$ še vedno $f(x) = cx$.« -/
theorem kviz_na_q {f : ℝ → ℝ} (h : Cauchy f) : ∀ r : ℚ, f r = f 1 * r := na_Q h

example := kviz_na_q (sorazmerna 24)

/-- Preveri se: x + 1 gre skozi (2; 3), a ni rešitev.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-11
besedilo: »Premica $y = x + 1$ gre skozi $(2; 3)$, a ni rešitev: vsaka rešitev ima $f(0) = 0$.« -/
theorem kviz_11 : (3 : ℝ) = 2 + 1 ∧ ¬ Cauchy (fun x => x + 1) ∧ ∀ f : ℝ → ℝ, Cauchy f → f 0 = 0 :=
  ⟨by norm_num, x_plus_ena.2.2, x_plus_ena.1⟩

example := kviz_11.2.2 _ (sorazmerna 24)

/-- Preveri se: iz f(2) = 3 sledi c = f(1) = 3/2.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-30
besedilo: »Vzel si $c = 3$, a $3$ je $f(2)$, ne $f(1)$. Iz $f(2) = 2c$ sledi $c = \frac{3}{2}$.« -/
theorem kviz_30 {f : ℝ → ℝ} (h : Cauchy f) (h2 : f 2 = 3) : f 2 = 2 * f 1 ∧ f 1 = 3 / 2 ∧ f 1 ≠ 3 := by
  have e : f 2 = 2 * f 1 := by simpa using (korak2 h).1 1
  have e1 : f 1 = 3 / 2 := by linarith
  exact ⟨e, e1, by rw [e1]; norm_num⟩

example := kviz_30 (sorazmerna (3 / 2)) (by norm_num)

/-- Preveri se: zvezna rešitev skozi (2; 3) ima f(10) = 15.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-15
besedilo: »Zvezna rešitev je $f(x) = cx$. Iz $f(2) = 3$ je $c = \frac{3}{2}$, zato $f(10) = 15$.« -/
theorem kviz_15 {f : ℝ → ℝ} (h : Cauchy f) (hc : Continuous f) (h2 : f 2 = 3) :
    (∀ x, f x = f 1 * x) ∧ f 1 = 3 / 2 ∧ f 10 = 15 := by
  have e := (kviz_30 h h2).2.1
  exact ⟨zvezna h hc, e, by rw [zvezna h hc, e]; norm_num⟩

example := kviz_15 (sorazmerna (3 / 2)) (by fun_prop) (by norm_num)

/-- Preveri se: sistem z x in −x da f(x) = −3x + 2, f(5) = −13.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-sistem
besedilo: »Z $x \to -x$ dobimo $f(-x) + 2f(x) = -3x + 6$. Sistem da $f(x) = -3x + 2$, zato $f(5) = -13$.« -/
theorem kviz_sistem {f : ℝ → ℝ} (h : ∀ x, f x + 2 * f (-x) = 3 * x + 6) :
    (∀ x, f (-x) + 2 * f x = -3 * x + 6) ∧ (∀ x, f x = -3 * x + 2) ∧ f 5 = -13 := by
  have h1 : ∀ x, f (-x) + 2 * f x = -3 * x + 6 := fun x => by
    have := h (-x)
    rw [neg_neg] at this
    linarith
  have h2 : ∀ x, f x = -3 * x + 2 := fun x => by linarith [h x, h1 x]
  exact ⟨h1, h2, by rw [h2]; norm_num⟩

example := kviz_sistem (f := fun x => -3 * x + 2) (fun x => by ring)

/-- Preveri se: f(−5) ≠ f(5); sistem dveh enačb da f(5) = −13.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-7
besedilo: »Privzel si $f(-5) = f(5)$. Pravilno je, da vstaviš še $-x$ in rešiš sistem dveh enačb.« -/
theorem kviz_7 {f : ℝ → ℝ} (h : ∀ x, f x + 2 * f (-x) = 3 * x + 6) : f (-5) ≠ f 5 ∧ f 5 = -13 ∧
    ∀ y : ℝ, y + 2 * y = 3 * 5 + 6 ↔ y = 7 := by
  obtain ⟨-, h2, h3⟩ := kviz_sistem h
  refine ⟨by rw [h2, h2]; norm_num, h3, fun y => ?_⟩
  constructor <;> intro h <;> linarith

example := kviz_7 (f := fun x => -3 * x + 2) (fun x => by ring)

/-- Preveri se: f(−5) = 17, ker je f(−x) = 3x + 2.
trditev: MAT-TEK-SS/funkcijske-enacbe#kviz-17
besedilo: »To je $f(-5)$: iz sistema si izrazil $f(-x) = 3x + 2$ namesto $f(x)$.« -/
theorem kviz_17 {f : ℝ → ℝ} (h : ∀ x, f x + 2 * f (-x) = 3 * x + 6) : f (-5) = 17 ∧ ∀ x, f (-x) = 3 * x + 2 := by
  obtain ⟨-, h2, -⟩ := kviz_sistem h
  exact ⟨by rw [h2]; norm_num, fun x => by rw [h2]; ring⟩

example := kviz_17 (f := fun x => -3 * x + 2) (fun x => by ring)

/-- Uvod: iz aditivnosti in f(5) = 120 sledi f(5) + f(10) = f(15) = 3 · 120 = 360.
trditev: MAT-TEK-SS/funkcijske-enacbe#sirup-360
besedilo: »Če je v $5\,\mathrm{mL}$ učinkovine $120\,\mathrm{mg}$, je v $15\,\mathrm{mL}$ trikrat toliko, $360\,\mathrm{mg}$.« -/
theorem sirup_360 {f : ℝ → ℝ} (h : Cauchy f) (h5 : f 5 = 120) :
    f 5 + f 10 = f 15 ∧ f 15 = 3 * f 5 ∧ f 15 = 360 := by
  have a : f 15 = 3 * f 5 := by
    have := veckratnik' h 3 5
    norm_num at this
    exact this
  exact ⟨by rw [← h]; norm_num, a, by rw [a, h5]; norm_num⟩

example := sirup_360 (sorazmerna 24) (by norm_num)

end Evklid.Lekcije.MAT_TEK_SS.FunkcijskeEnacbe
