/-
vir: content/lessons/MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente.md
sha256: abaaa4b0f84ec236564802e9e04ddcc6c8a9ceea0a7d95a01ad3d73e28956e72
Model: točka je par realnih koordinat; `Elipsa`, `Hiperbola` in `Parabola` so enačbe v premaknjeni legi, `raz` je razdalja točk. »Tangenta« pomeni `Dotik`: vstavitev
  premice y = kx + n v enačbo krivulje da c(x − x₁)² s c ≠ 0, torej dvojno rešitev; pri splošnem pravilu za elipso in parabolo je smer dokazana tudi z odvodom
  (`tangenta_elipse_odvod`, `tangenta_parabole_odvod`). Raztezek in premik sta sliki množic. Metri so izpuščeni; √5 ≈ 2,24 in √34 − 3 ≈ 2,83 sta dokazana z mejo pol enote
  zadnjega mesta. V Leanu je x/0 = 0: `asimptoti` zato ne potrebuje a ≠ 0, `tangenta_hiperbole` ne a, b ≠ 0; gorišča elipse zahtevajo b ≤ a.
Ni v Leanu: zgodovina (Apolonij, Descartes) in zgodba arhitektke; risbe (dokazane so koordinate točk na njih) in simulacija (dokazani sta vsota razdalj in e = 0 pri a = b);
  tabela za prepoznavo stožnice po koeficientih x² in y² (pravilo, dokazani so primeri); »faktor, manjši od 1, krožnico stisne«; grafično odčitavanje, skice; besedila nalog,
  vprašanja in ponujeni odgovori; navodila v »Postopek« in vrstni red korakov (Preveri se 6); točkovanje razen drugega postopka pri Nalogi 3 (`naloga3_simetrija`);
  »Drugače« razen tangente z ravnilom (`ravnilo`) in odboja v gorišče (`antena`); tabela simbolov.
-/
module

public import Mathlib

public section


namespace Evklid.Lekcije.MAT_SS_3.StozniceVPremaknjeniLegiInTangente

/-! ## Pojmi in pomožne trditve -/
/-- Točka (x, y) je na elipsi s središčem (x₀, y₀) ter polosema a (vodoravno) in b (navpično). -/
abbrev Elipsa (x₀ y₀ a b x y : ℝ) : Prop := (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1
/-- Točka (x, y) je na hiperboli s središčem (x₀, y₀), realno polosjo a (vodoravno) in imaginarno b. -/
abbrev Hiperbola (x₀ y₀ a b x y : ℝ) : Prop := (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 = 1
/-- Točka (x, y) je na paraboli s temenom (x₀, y₀), osjo vzporedno z osjo x in parametrom p. -/
abbrev Parabola (x₀ y₀ p x y : ℝ) : Prop := (y - y₀) ^ 2 = 2 * p * (x - x₀)
/-- Razdalja točk (x, y) in (u, v). -/
noncomputable abbrev raz (x y u v : ℝ) : ℝ := √((x - u) ^ 2 + (y - v) ^ 2)
/-- Premica y = kx + n se krivulje F(x, y) = 0 dotika v (x₁, y₁): vstavitev da c(x − x₁)² s c ≠ 0, torej dvojno rešitev x₁. -/
def Dotik (F : ℝ → ℝ → ℝ) (k n x₁ y₁ : ℝ) : Prop := y₁ = k * x₁ + n ∧ ∃ c : ℝ, c ≠ 0 ∧ ∀ x, F x (k * x + n) = c * (x - x₁) ^ 2
/-- Dotikališče je edina skupna točka premice in krivulje.
pomozno -/
theorem dotik_edina {F : ℝ → ℝ → ℝ} {k n x₁ y₁ : ℝ} (h : Dotik F k n x₁ y₁) (x y : ℝ) : (F x y = 0 ∧ y = k * x + n) ↔ (x = x₁ ∧ y = y₁) := by
  obtain ⟨rfl, c, hc, h⟩ := h
  constructor
  · rintro ⟨h0, rfl⟩
    have hx : x = x₁ := by simpa [h, hc, sub_eq_zero] using h0
    exact ⟨hx, by rw [hx]⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨by rw [h]; ring, rfl⟩
example := dotik_edina (F := fun x y => y - x ^ 2) (k := 2) (n := -1) (x₁ := 1) (y₁ := 1)
  ⟨by norm_num, -1, by norm_num, fun x => by ring⟩ 1 1
/-- Kvadratna enačba ima natanko eno rešitev natanko tedaj, ko je D = 0.
pomozno -/
theorem edina_iff {A B C : ℝ} (hA : A ≠ 0) : (∃! x : ℝ, A * x ^ 2 + B * x + C = 0) ↔ B ^ 2 - 4 * A * C = 0 := by
  simp only [pow_two _]; rw [← discrim_eq_zero_iff hA, discrim, pow_two]
example := edina_iff (A := 1) (B := -10) (C := 25) one_ne_zero
/-- Koren iz a je c, če je c² = a in c ≥ 0.
pomozno -/
theorem koren_je {a c : ℝ} (h : c ^ 2 = a) (hc : 0 ≤ c) : √a = c := by rw [← h, Real.sqrt_sq hc]
example := koren_je (a := 9) (c := 3) (by norm_num) (by norm_num)
/-- Slika krivulje K(x, y) pri premiku za (x₀, y₀) je krivulja K(x − x₀, y − y₀).
pomozno -/
theorem slika_premika (K : ℝ → ℝ → Prop) (x₀ y₀ : ℝ) : (fun p : ℝ × ℝ => (p.1 + x₀, p.2 + y₀)) '' {p | K p.1 p.2} = {p | K (p.1 - x₀) (p.2 - y₀)} := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨⟨u, v⟩, h, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    simpa using h
  · intro h; exact ⟨(x - x₀, y - y₀), h, by simp⟩
/-- Uvod: vodnjaka s središčem (12, 8) in polosema 6 in 4 ne opiše nobena enačba x²/a² + y²/b² = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#uvod-enacba
besedilo: »Enačba $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$ tu ne pomaga, ker središče ni v izhodišču.« -/
theorem uvod_enacba : ¬ ∃ a b : ℝ, ∀ x y : ℝ, Elipsa 12 8 6 4 x y ↔ x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 := by
  rintro ⟨a, b, h⟩
  have h2 := (h (-18) (-8)).2 (by have h1 := (h 18 8).1 (by norm_num [Elipsa]); linear_combination h1)
  norm_num [Elipsa] at h2

/-! ## Splošna pravila -/
/-- Razlaga 1 (in Ustno vprašanje 1): točka (x, y) leži na elipsi (x − x₀)²/a² + (y − y₀)²/b² = 1 natanko tedaj, ko je premik točke (u, v) elipse u²/a² + v²/b² = 1
za vektor (x₀, y₀).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#premik-elipse
besedilo: »Točka $(x, y)$ leži na premaknjeni elipsi natanko tedaj, ko točka $(x - x_0, y - y_0)$ leži na prvotni elipsi.« -/
theorem premik_elipse (x₀ y₀ a b x y : ℝ) : (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 ↔
      ∃ u v : ℝ, u ^ 2 / a ^ 2 + v ^ 2 / b ^ 2 = 1 ∧ x = u + x₀ ∧ y = v + y₀ := by
  constructor
  · intro h; exact ⟨x - x₀, y - y₀, h, by ring, by ring⟩
  · rintro ⟨u, v, h, rfl, rfl⟩; simpa using h
/-- Razlaga 3: premik deluje enako pri hiperboli (x − x₀)²/a² − (y − y₀)²/b² = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#premik-hiperbole
besedilo: »Premik deluje enako: $$\frac{(x - x_0)^2}{a^2} - \frac{(y - y_0)^2}{b^2} = 1$$« -/
theorem premik_hiperbole (x₀ y₀ a b x y : ℝ) : (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 = 1 ↔
      ∃ u v : ℝ, u ^ 2 / a ^ 2 - v ^ 2 / b ^ 2 = 1 ∧ x = u + x₀ ∧ y = v + y₀ := by
  constructor
  · intro h; exact ⟨x - x₀, y - y₀, h, by ring, by ring⟩
  · rintro ⟨u, v, h, rfl, rfl⟩; simpa using h
/-- Razlaga 4: parabola (y − y₀)² = 2p(x − x₀) je parabola v² = 2pu, premaknjena za vektor (x₀, y₀).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#premik-parabole
besedilo: »Parabola s temenom $T(x_0, y_0)$ in osjo, vzporedno z osjo $x$, ima enačbo $$(y - y_0)^2 = 2p(x - x_0)$$« -/
theorem premik_parabole (x₀ y₀ p x y : ℝ) : (y - y₀) ^ 2 = 2 * p * (x - x₀) ↔ ∃ u v : ℝ, v ^ 2 = 2 * p * u ∧ x = u + x₀ ∧ y = v + y₀ := by
  constructor
  · intro h; exact ⟨x - x₀, y - y₀, h, by ring, by ring⟩
  · rintro ⟨u, v, h, rfl, rfl⟩; simpa using h
/-- Razlaga 1: slika elipse x²/a² + y²/b² = 1 pri premiku za (x₀, y₀) je množica točk s to enačbo.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#enacba-premaknjene-elipse
besedilo: »$$\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$$« -/
theorem enacba_premaknjene_elipse (x₀ y₀ a b : ℝ) : (fun p : ℝ × ℝ => (p.1 + x₀, p.2 + y₀)) '' {p | p.1 ^ 2 / a ^ 2 + p.2 ^ 2 / b ^ 2 = 1} =
      {p | (p.1 - x₀) ^ 2 / a ^ 2 + (p.2 - y₀) ^ 2 / b ^ 2 = 1} := slika_premika (fun x y => x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) x₀ y₀
/-- Razlaga 3: slika hiperbole x²/a² − y²/b² = 1 pri premiku za (x₀, y₀) je množica točk s to enačbo.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#enacba-premaknjene-hiperbole
besedilo: »$$\frac{(x - x_0)^2}{a^2} - \frac{(y - y_0)^2}{b^2} = 1$$« -/
theorem enacba_premaknjene_hiperbole (x₀ y₀ a b : ℝ) : (fun p : ℝ × ℝ => (p.1 + x₀, p.2 + y₀)) '' {p | p.1 ^ 2 / a ^ 2 - p.2 ^ 2 / b ^ 2 = 1} =
      {p | (p.1 - x₀) ^ 2 / a ^ 2 - (p.2 - y₀) ^ 2 / b ^ 2 = 1} := slika_premika (fun x y => x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1) x₀ y₀
/-- Razlaga 4: slika parabole y² = 2px pri premiku za (x₀, y₀) je množica točk s to enačbo.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#enacba-premaknjene-parabole
besedilo: »$$(y - y_0)^2 = 2p(x - x_0)$$« -/
theorem enacba_premaknjene_parabole (x₀ y₀ p : ℝ) :
    (fun q : ℝ × ℝ => (q.1 + x₀, q.2 + y₀)) '' {q | q.2 ^ 2 = 2 * p * q.1} = {q | (q.2 - y₀) ^ 2 = 2 * p * (q.1 - x₀)} :=
  slika_premika (fun x y => y ^ 2 = 2 * p * x) x₀ y₀
/-- Razlaga 1 in Povzetek: krožnica je poseben primer elipse z a = b = r (r ≠ 0).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kroznica-poseben-primer
besedilo: »Krožnica je poseben primer z $a = b = r$.« -/
theorem kroznica_poseben_primer (x₀ y₀ r x y : ℝ) (hr : r ≠ 0) : (x - x₀) ^ 2 / r ^ 2 + (y - y₀) ^ 2 / r ^ 2 = 1 ↔ (x - x₀) ^ 2 + (y - y₀) ^ 2 = r ^ 2 := by
  rw [← add_div, div_eq_one_iff_eq (pow_ne_zero 2 hr)]
example := kroznica_poseben_primer 2 (-3) 5 5 1 (by norm_num)
/-- Razlaga 1 (gorišči) v središčni legi: za 0 < b ≤ a in e = √(a² − b²) leži točka (u, v) na elipsi u²/a² + v²/b² = 1 natanko tedaj, ko je vsota razdalj do (−e, 0)
in (e, 0) enaka 2a.
pomozno -/
theorem gorisci_elipse_sredisce (a b u v : ℝ) (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) : u ^ 2 / a ^ 2 + v ^ 2 / b ^ 2 = 1 ↔
      √((u + √(a ^ 2 - b ^ 2)) ^ 2 + v ^ 2) + √((u - √(a ^ 2 - b ^ 2)) ^ 2 + v ^ 2) = 2 * a := by
  set e := √(a ^ 2 - b ^ 2)
  have he0 : 0 ≤ e := Real.sqrt_nonneg _
  have he2 : e ^ 2 = a ^ 2 - b ^ 2 := Real.sq_sqrt (by nlinarith)
  have hea : e ≤ a := by nlinarith
  obtain ⟨t, rfl⟩ : ∃ t, u = a * t := ⟨u / a, by field_simp⟩
  have E : (a * t) ^ 2 / a ^ 2 + v ^ 2 / b ^ 2 = 1 ↔ v ^ 2 = b ^ 2 * (1 - t ^ 2) := by
    rw [mul_pow, mul_div_cancel_left₀ _ (by positivity), ← eq_sub_iff_add_eq', div_eq_iff (by positivity), mul_comm]
  rw [E]; constructor <;> intro h
  · have ht : |t| ≤ 1 := by rw [← sq_le_one_iff_abs_le_one]; nlinarith [sq_nonneg v, pow_pos hb 2]
    have het := abs_le.1 (show |e * t| ≤ a by rw [abs_mul, abs_of_nonneg he0]; nlinarith [abs_nonneg t])
    rw [show (a * t + e) ^ 2 + v ^ 2 = (a + e * t) ^ 2 by rw [h]; linear_combination (1 - t ^ 2) * he2,
      show (a * t - e) ^ 2 + v ^ 2 = (a - e * t) ^ 2 by rw [h]; linear_combination (1 - t ^ 2) * he2,
      Real.sqrt_sq (by linarith), Real.sqrt_sq (by linarith)]; ring
  · have h1 := Real.sq_sqrt (show 0 ≤ (a * t + e) ^ 2 + v ^ 2 by positivity)
    have h2 := Real.sq_sqrt (show 0 ≤ (a * t - e) ^ 2 + v ^ 2 by positivity)
    rw [← eq_sub_iff_add_eq'] at h; rw [h] at h2
    have hd : √((a * t + e) ^ 2 + v ^ 2) = a + e * t := mul_left_cancel₀ ha.ne' (by linear_combination (h1 - h2) / 4)
    rw [hd] at h1; linear_combination -h1 - (1 - t ^ 2) * he2
/-- Razlaga 1 in Povzetek: elipsa (x − x₀)²/a² + (y − y₀)²/b² = 1 z 0 < b ≤ a ima gorišči F₁,₂(x₀ ∓ e, y₀), e = √(a² − b²): točka leži na elipsi natanko tedaj, ko je
vsota razdalj do gorišč 2a.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#gorisci-elipse
besedilo: »Oblika, polosi in ekscentričnost $e = \sqrt{a^2 - b^2}$ ostanejo enake; premakneta se le središče in gorišči. Za $a > b$ sta gorišči $F_{1,2}(x_0 \pm e, y_0)$.« -/
theorem gorisci_elipse (x₀ y₀ a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) : (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 ↔
      √((x - (x₀ - √(a ^ 2 - b ^ 2))) ^ 2 + (y - y₀) ^ 2) + √((x - (x₀ + √(a ^ 2 - b ^ 2))) ^ 2 + (y - y₀) ^ 2) = 2 * a := by
  rw [gorisci_elipse_sredisce a b (x - x₀) (y - y₀) ha hb hab]
  ring_nf
/-- Premisli 1 in Za maturo, Naloga 2 b): pri elipsi z daljšo navpično osjo (0 < a ≤ b) ležita gorišči na premici x = x₀, (x₀, y₀ ∓ e) z e = √(b² − a²).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#gorisci-elipse-navpicno
besedilo: »b) Daljša polos je navpična, zato gorišči ležita na premici $x = 1$, od središča oddaljeni $e = \sqrt{b^2 - a^2} = \sqrt{25 - 9} = 4$.« -/
theorem gorisci_elipse_navpicno (x₀ y₀ a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) (hab : a ≤ b) : (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 ↔
      √((x - x₀) ^ 2 + (y - (y₀ - √(b ^ 2 - a ^ 2))) ^ 2) + √((x - x₀) ^ 2 + (y - (y₀ + √(b ^ 2 - a ^ 2))) ^ 2) = 2 * b := by
  rw [add_comm ((x - x₀) ^ 2 / a ^ 2), gorisci_elipse_sredisce b a (y - y₀) (x - x₀) hb ha hab]
  ring_nf
example := gorisci_elipse_navpicno 1 (-2) 3 5 4 (-2) (by norm_num) (by norm_num) (by norm_num)
example := gorisci_elipse 2 (-3) 3 2 5 (-3) (by norm_num) (by norm_num) (by norm_num)
example := gorisci_elipse_sredisce 3 2 3 0 (by norm_num) (by norm_num) (by norm_num)
/-- Hiperbola v središčni legi: za a, b > 0 in e = √(a² + b²) je (u, v) na u²/a² − v²/b² = 1 natanko tedaj, ko je absolutna razlika razdalj do (−e, 0) in (e, 0)
enaka 2a.
pomozno -/
theorem gorisci_hiperbole_sredisce (a b u v : ℝ) (ha : 0 < a) (hb : 0 < b) : u ^ 2 / a ^ 2 - v ^ 2 / b ^ 2 = 1 ↔
    |√((u + √(a ^ 2 + b ^ 2)) ^ 2 + v ^ 2) - √((u - √(a ^ 2 + b ^ 2)) ^ 2 + v ^ 2)| = 2 * a := by
  set e := √(a ^ 2 + b ^ 2)
  have he : e ^ 2 = a ^ 2 + b ^ 2 := Real.sq_sqrt (by positivity)
  set r := √((u + e) ^ 2 + v ^ 2)
  set s := √((u - e) ^ 2 + v ^ 2)
  have hr : r ^ 2 = (u + e) ^ 2 + v ^ 2 := Real.sq_sqrt (by positivity)
  have hs : s ^ 2 = (u - e) ^ 2 + v ^ 2 := Real.sq_sqrt (by positivity)
  have K : (r * s) ^ 2 = (u ^ 2 + v ^ 2 + e ^ 2 - 2 * a ^ 2) ^ 2 - 4 * (b ^ 2 * u ^ 2 - a ^ 2 * v ^ 2 - a ^ 2 * b ^ 2) := by
    rw [mul_pow, hr, hs]; linear_combination (4 * a ^ 2 - 4 * u ^ 2) * he
  rw [div_sub_div _ _ (by positivity) (by positivity), div_eq_one_iff_eq (by positivity), ← abs_of_pos (show 0 < 2 * a by positivity), ← sq_eq_sq_iff_abs_eq_abs]
  constructor <;> intro h
  · have hu : a ^ 2 ≤ u ^ 2 := by nlinarith [sq_nonneg (a * v), pow_pos hb 2]
    have : r * s = u ^ 2 + v ^ 2 + e ^ 2 - 2 * a ^ 2 := (sq_eq_sq₀ (by positivity) (by nlinarith [sq_nonneg v])).1 (by linear_combination K - 4 * h)
    linear_combination hr + hs - 2 * this
  · have : r * s = u ^ 2 + v ^ 2 + e ^ 2 - 2 * a ^ 2 := by linear_combination (hr + hs - h) / 2
    rw [this] at K; linear_combination K / 4
/-- Razlaga 3 in Povzetek: hiperbola (x − x₀)²/a² − (y − y₀)²/b² = 1 (a, b > 0) ima gorišči (x₀ ∓ e, y₀), e = √(a² + b²): absolutna razlika razdalj vsake njene točke
do gorišč je 2a.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#gorisci-hiperbole
besedilo: »Gorišči sta $(x_0 \pm e, y_0)$ z $e = \sqrt{a^2 + b^2}$.« -/
theorem gorisci_hiperbole (x₀ y₀ a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) (h : (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 = 1) :
    |√((x - (x₀ - √(a ^ 2 + b ^ 2))) ^ 2 + (y - y₀) ^ 2) - √((x - (x₀ + √(a ^ 2 + b ^ 2))) ^ 2 + (y - y₀) ^ 2)| = 2 * a := by
  rw [show x - (x₀ - √(a ^ 2 + b ^ 2)) = x - x₀ + √(a ^ 2 + b ^ 2) by ring, show x - (x₀ + √(a ^ 2 + b ^ 2)) = x - x₀ - √(a ^ 2 + b ^ 2) by ring]
  exact (gorisci_hiperbole_sredisce a b _ _ ha hb).1 h
example := gorisci_hiperbole 2 (-1) 4 3 6 (-1) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 3 in Povzetek (obrat `gorisci_hiperbole`): točka z absolutno razliko razdalj 2a do gorišč (x₀ ∓ e, y₀), e = √(a² + b²), leži na hiperboli (x − x₀)²/a² −
(y − y₀)²/b² = 1 (a, b > 0); skupaj z `gorisci_hiperbole` je hiperbola natanko množica takih točk.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#gorisci-hiperbole-iff
besedilo: »Gorišči sta $(x_0 \pm e, y_0)$ z $e = \sqrt{a^2 + b^2}$.« -/
theorem gorisci_hiperbole_iff (x₀ y₀ a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) : (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 = 1 ↔
    |√((x - (x₀ - √(a ^ 2 + b ^ 2))) ^ 2 + (y - y₀) ^ 2) - √((x - (x₀ + √(a ^ 2 + b ^ 2))) ^ 2 + (y - y₀) ^ 2)| = 2 * a := by
  rw [show x - (x₀ - √(a ^ 2 + b ^ 2)) = x - x₀ + √(a ^ 2 + b ^ 2) by ring, show x - (x₀ + √(a ^ 2 + b ^ 2)) = x - x₀ - √(a ^ 2 + b ^ 2) by ring]
  exact gorisci_hiperbole_sredisce a b _ _ ha hb
example := (gorisci_hiperbole_iff 2 (-1) 4 3 6 (-1) (by norm_num) (by norm_num)).1 (by norm_num)
/-- Gorišči elipse z danim e ≥ 0, e² = a² − b².
pomozno -/
theorem el_raz {x₀ y₀ a b e x y : ℝ} (ha : 0 < a) (hb : 0 < b) (he : 0 ≤ e) (h : e ^ 2 = a ^ 2 - b ^ 2) :
    Elipsa x₀ y₀ a b x y ↔ raz x y (x₀ - e) y₀ + raz x y (x₀ + e) y₀ = 2 * a := by
  have := gorisci_elipse x₀ y₀ a b x y ha hb (by nlinarith [sq_nonneg e])
  rwa [koren_je h he] at this
example := el_raz (x₀ := 2) (y₀ := -3) (a := 5) (b := 3) (e := 4) (x := 7) (y := -3) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Gorišči hiperbole z danim e ≥ 0, e² = a² + b².
pomozno -/
theorem hi_raz {x₀ y₀ a b e x y : ℝ} (ha : 0 < a) (hb : 0 < b) (he : 0 ≤ e) (h : e ^ 2 = a ^ 2 + b ^ 2) :
    Hiperbola x₀ y₀ a b x y ↔ |raz x y (x₀ - e) y₀ - raz x y (x₀ + e) y₀| = 2 * a := by
  have := gorisci_hiperbole_iff x₀ y₀ a b x y ha hb
  rwa [koren_je h he] at this
example := hi_raz (x₀ := 2) (y₀ := -1) (a := 4) (b := 3) (e := 5) (x := 6) (y := -1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 4 in Povzetek: za točko parabole (y − y₀)² = 2p(x − x₀) je razdalja do gorišča F(x₀ + p/2, y₀) enaka razdalji do vodnice x = x₀ − p/2.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#gorisce-vodnica-parabole
besedilo: »Gorišče je $F\left(x_0 + \frac{p}{2}, y_0\right)$, vodnica $x = x_0 - \frac{p}{2}$.« -/
theorem gorisce_vodnica_parabole (x₀ y₀ p x y : ℝ) (h : (y - y₀) ^ 2 = 2 * p * (x - x₀)) : √((x - (x₀ + p / 2)) ^ 2 + (y - y₀) ^ 2) = |x - (x₀ - p / 2)| := by
  rw [h, ← Real.sqrt_sq_eq_abs]; congr 1; ring
example := gorisce_vodnica_parabole 3 2 4 5 6 (by norm_num)
/-- Razlaga 3 in Povzetek: asimptoti y − y₀ = ±(b/a)(x − x₀) gresta skozi središče in hiperbole ne sekata.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#asimptoti
besedilo: »Asimptoti gresta skozi središče: $y - y_0 = \pm\frac{b}{a}(x - x_0)$.« -/
theorem asimptoti (x₀ y₀ a b : ℝ) (hb : b ≠ 0) : (y₀ - y₀ = b / a * (x₀ - x₀) ∧ y₀ - y₀ = -(b / a) * (x₀ - x₀)) ∧
    ∀ x y, (y - y₀ = b / a * (x - x₀) ∨ y - y₀ = -(b / a) * (x - x₀)) → (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 ≠ 1 := by
  refine ⟨by simp, fun x y hl => ?_⟩
  rcases hl with hl | hl <;> rw [hl] <;> field_simp <;> ring_nf <;> norm_num
example := asimptoti 2 (-1) 4 3 (by norm_num)
/-- Razlaga 3: desna zgornja veja hiperbole x²/a² − y²/b² = 1 (y = (b/a)√(x² − a²), x ≥ a) leži pod asimptoto y = (b/a)x in se ji približuje: razlika je pozitivna in
največ ab/x.
pomozno -/
theorem priblizevanje_asimptoti (a b x : ℝ) (ha : 0 < a) (hb : 0 < b) (hx : a ≤ x) :
    0 < b / a * x - b / a * √(x ^ 2 - a ^ 2) ∧ b / a * x - b / a * √(x ^ 2 - a ^ 2) ≤ a * b / x := by
  have hx0 : 0 < x := by linarith
  set s := √(x ^ 2 - a ^ 2)
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs2 : s ^ 2 = x ^ 2 - a ^ 2 := Real.sq_sqrt (by nlinarith)
  have hsx : s < x := by nlinarith
  have hba : 0 < b / a := by positivity
  have hprod : (x - s) * (x + s) = a ^ 2 := by linear_combination -hs2
  refine ⟨by rw [← mul_sub]; exact mul_pos hba (by linarith), ?_⟩
  rw [← mul_sub, div_mul_eq_mul_div, div_le_div_iff₀ ha hx0]
  have : (x - s) * x ≤ a ^ 2 := by nlinarith
  nlinarith
example := priblizevanje_asimptoti 4 3 6 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 3: asimptota kot limita: razlika med asimptoto y = (b/a)x in desno zgornjo vejo gre proti 0 za x → ∞ (iz ocene `priblizevanje_asimptoti` ≤ ab/x); po
simetriji enako za spodnjo desno vejo in asimptoto y = −(b/a)x ter za obe levi veji pri x → −∞ (a, b > 0).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#asimptota-limita
besedilo: »Asimptoti gresta skozi središče: $y - y_0 = \pm\frac{b}{a}(x - x_0)$.« -/
theorem asimptota_limita (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : Filter.Tendsto (fun x => b / a * x - b / a * √(x ^ 2 - a ^ 2)) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (fun x => -(b / a) * x - (-(b / a) * √(x ^ 2 - a ^ 2))) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (fun x => -(b / a) * x - b / a * √(x ^ 2 - a ^ 2)) Filter.atBot (nhds 0) ∧
    Filter.Tendsto (fun x => b / a * x - (-(b / a) * √(x ^ 2 - a ^ 2))) Filter.atBot (nhds 0) := by
  have h : Filter.Tendsto (fun x => b / a * x - b / a * √(x ^ 2 - a ^ 2)) Filter.atTop (nhds 0) :=
    squeeze_zero' ((Filter.eventually_ge_atTop a).mono fun x hx => (priblizevanje_asimptoti a b x ha hb hx).1.le)
      ((Filter.eventually_ge_atTop a).mono fun x hx => (priblizevanje_asimptoti a b x ha hb hx).2) (tendsto_const_nhds.div_atTop Filter.tendsto_id)
  have hn : Filter.Tendsto (fun x => -(b / a * x - b / a * √(x ^ 2 - a ^ 2))) Filter.atTop (nhds 0) := by simpa using h.neg
  refine ⟨h, hn.congr fun x => by ring, (h.comp Filter.tendsto_neg_atBot_atTop).congr fun x => ?_, (hn.comp Filter.tendsto_neg_atBot_atTop).congr fun x => ?_⟩ <;>
    simp only [Function.comp, neg_sq] <;> ring
example := asimptota_limita 4 3 (by norm_num) (by norm_num)
/-- Razlaga 2 (in Ustno vprašanje 2): elipsa x²/a² + y²/b² = 1 (a, b > 0) je krožnica x² + y² = a², raztegnjena vzdolž osi y s faktorjem b/a: (x, y) je na elipsi
natanko tedaj, ko je (x, (a/b)y) na krožnici, oziroma ko je y = (b/a)·Y za točko (x, Y) krožnice.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#raztezek-kroznice
besedilo: »Splošno: krožnica $x^2 + y^2 = a^2$, raztegnjena vzdolž osi $y$ s faktorjem $\frac{b}{a}$, je elipsa s polosema $a$ in $b$.« -/
theorem raztezek_kroznice (a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) : (x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ x ^ 2 + (a / b * y) ^ 2 = a ^ 2) ∧
    (x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ ∃ Y, x ^ 2 + Y ^ 2 = a ^ 2 ∧ y = b / a * Y) := by
  have key : x ^ 2 + (a / b * y) ^ 2 - a ^ 2 = a ^ 2 * (x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 - 1) := by field_simp
  have h1 : x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ x ^ 2 + (a / b * y) ^ 2 = a ^ 2 := by
    rw [← sub_eq_zero, ← sub_eq_zero (a := x ^ 2 + _), key, mul_eq_zero]
    simp [ha.ne']
  refine ⟨h1, ?_⟩
  rw [h1]
  constructor
  · intro h; exact ⟨a / b * y, h, by field_simp⟩
  · rintro ⟨Y, hY, rfl⟩; convert hY using 2; field_simp
/-- Razlaga 2: pri krožnici s središčem S(x₀, y₀) raztegujemo glede na premico y = y₀ in dobimo premaknjeno elipso: (x, y) je na elipsi natanko tedaj, ko je y − y₀ =
(b/a)(Y − y₀) za točko (x, Y) krožnice (x − x₀)² + (y − y₀)² = a².
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#raztezek-premaknjene
besedilo: »Pri krožnici s središčem $S(x_0, y_0)$ raztegujemo glede na premico $y = y_0$ in dobimo premaknjeno elipso.« -/
theorem raztezek_premaknjene (x₀ y₀ a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) : (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 ↔
      ∃ Y, (x - x₀) ^ 2 + (Y - y₀) ^ 2 = a ^ 2 ∧ y - y₀ = b / a * (Y - y₀) := by
  rw [(raztezek_kroznice a b (x - x₀) (y - y₀) ha hb).2]
  constructor
  · rintro ⟨Y, hY, h⟩; exact ⟨Y + y₀, by simpa using hY, by simpa using h⟩
  · rintro ⟨Y, hY, h⟩; exact ⟨Y - y₀, hY, h⟩
/-- Slika krožnice x² + y² = a² pri raztegu (x, y) ↦ (x, (b/a)y) je elipsa s polosema a in b.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-raztezek
besedilo: »Elipsa nastane iz krožnice $x^2 + y^2 = a^2$ z raztegom vzdolž osi $y$ s faktorjem $\frac{b}{a}$.« -/
theorem povzetek_raztezek (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (fun p : ℝ × ℝ => (p.1, b / a * p.2)) '' {p | p.1 ^ 2 + p.2 ^ 2 = a ^ 2} = {p | p.1 ^ 2 / a ^ 2 + p.2 ^ 2 / b ^ 2 = 1} := by
  ext ⟨x, y⟩
  refine ((raztezek_kroznice a b x y ha hb).2.trans ⟨fun ⟨Y, h, e⟩ => ⟨(x, Y), h, by rw [e]⟩, ?_⟩).symm
  rintro ⟨⟨u, v⟩, h, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; exact ⟨v, h, rfl⟩
example := povzetek_raztezek 5 3 (by norm_num) (by norm_num)
/-- Razlaga 2: razteg krožnice x² + y² = 25 s faktorjem 3/5 vzdolž osi y da elipso s polosema 5 in 3.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#raztezek-slika
besedilo: »Na sliki je črtkana krožnica $x^2 + y^2 = 25$. Vsako njeno točko približamo osi $x$: koordinato $y$ pomnožimo s $\frac35$, koordinata $x$ ostane. Nastane polna elipsa.« -/
theorem raztezek_slika : (fun p : ℝ × ℝ => (p.1, 3 / 5 * p.2)) '' {p | p.1 ^ 2 + p.2 ^ 2 = 25} = {p | Elipsa 0 0 5 3 p.1 p.2} := by
  rw [show (25:ℝ) = 5 ^ 2 by norm_num, povzetek_raztezek 5 3 (by norm_num) (by norm_num)]; simp [Elipsa]
/-- Ustno vprašanje 2: (x, y) je na elipsi natanko tedaj, ko je (x, (a/b)y) na krožnici, to je x² + (a²/b²)y² = a²; po deljenju z a² je to enačba elipse.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#ustno2
besedilo: »Pri raztegu vzdolž osi $y$ s faktorjem $\frac{b}{a}$ vsaki točki krožnice abscisa ostane enaka, ordinata pa se pomnoži z $\frac{b}{a}$. Točka $(x, y)$ elipse je zato nastala iz točke $\left(x, \frac{a}{b}y\right)$ na krožnici. Ta točka zadošča enačbi krožnice, torej velja $x^2 + \frac{a^2}{b^2}y^2 = a^2$. Po deljenju z $a^2$ dobimo $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$, kar je elipsa s polosema $a$ in $b$.« -/
theorem ustno2 (a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) : ((∃ Y, x ^ 2 + Y ^ 2 = a ^ 2 ∧ y = b / a * Y) ↔ x ^ 2 + (a / b * y) ^ 2 = a ^ 2) ∧
    (x ^ 2 + (a / b * y) ^ 2 = a ^ 2 ↔ x ^ 2 + a ^ 2 / b ^ 2 * y ^ 2 = a ^ 2) ∧ (x ^ 2 + a ^ 2 / b ^ 2 * y ^ 2 = a ^ 2 ↔ x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) := by
  have h := raztezek_kroznice a b x y ha hb
  have e : x ^ 2 + (a / b * y) ^ 2 = a ^ 2 ↔ x ^ 2 + a ^ 2 / b ^ 2 * y ^ 2 = a ^ 2 := by rw [mul_pow, div_pow]
  exact ⟨h.2.symm.trans h.1, e, e.symm.trans h.1.symm⟩
example := ustno2 5 3 3 2.4 (by norm_num) (by norm_num)
example := raztezek_premaknjene 1 2 5 3 4 5 (by norm_num) (by norm_num)
example := raztezek_kroznice 5 3 3 2.4 (by norm_num) (by norm_num)

/-! ## Tangenta v točki stožnice (Razlaga 6) -/
/-- Razlaga 6: za točko T₁(x₁, y₁) elipse je premica (x₁ − x₀)(x − x₀)/a² + (y₁ − y₀)(y − y₀)/b² = 1 tangenta: T₁ leži na njej, vzdolž nje (x = x₁ − t(y₁ − y₀)/b², y
= y₁ + t(x₁ − x₀)/a²) je leva stran enačbe elipse minus 1 enaka c·t² (dvojna ničla pri t = 0), in T₁ je njena edina skupna točka z elipso.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-elipse
besedilo: »Za točko $T_1(x_1, y_1)$, ki **leži** na stožnici, je pravilo kratko: v vsakem kvadratu en faktor zamenjaj s koordinato točke. Pri elipsi je enačba tangente $$\frac{(x_1 - x_0)(x - x_0)}{a^2} + \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$$« -/
theorem tangenta_elipse (x₀ y₀ a b x₁ y₁ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (h₁ : (x₁ - x₀) ^ 2 / a ^ 2 + (y₁ - y₀) ^ 2 / b ^ 2 = 1) :
    (x₁ - x₀) * (x₁ - x₀) / a ^ 2 + (y₁ - y₀) * (y₁ - y₀) / b ^ 2 = 1 ∧ (∀ t : ℝ, (x₁ - x₀) * (x₁ - t * (y₁ - y₀) / b ^ 2 - x₀) / a ^ 2 +
        (y₁ - y₀) * (y₁ + t * (x₁ - x₀) / a ^ 2 - y₀) / b ^ 2 = 1 ∧
      (x₁ - t * (y₁ - y₀) / b ^ 2 - x₀) ^ 2 / a ^ 2 + (y₁ + t * (x₁ - x₀) / a ^ 2 - y₀) ^ 2 / b ^ 2 - 1 =
        t ^ 2 * (((y₁ - y₀) / b ^ 2) ^ 2 / a ^ 2 + ((x₁ - x₀) / a ^ 2) ^ 2 / b ^ 2)) ∧ (∀ x y : ℝ, (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 →
      (x₁ - x₀) * (x - x₀) / a ^ 2 + (y₁ - y₀) * (y - y₀) / b ^ 2 = 1 → x = x₁ ∧ y = y₁) := by
  refine ⟨by linear_combination h₁, fun t => ⟨by linear_combination h₁, by linear_combination h₁⟩, fun x y h hl => ?_⟩
  have hs : (x - x₁) ^ 2 / a ^ 2 + (y - y₁) ^ 2 / b ^ 2 = 0 := by linear_combination h + h₁ - 2 * hl
  obtain ⟨e1, e2⟩ := (add_eq_zero_iff_of_nonneg (by positivity) (by positivity)).1 hs
  simp [ha, hb, sub_eq_zero] at e1 e2
  exact ⟨e1, e2⟩
example := tangenta_elipse 2 (-3) 3 2 3.8 (-1.4) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 6: pri hiperboli je med ulomkoma minus: T₁ leži na premici (x₁ − x₀)(x − x₀)/a² − (y₁ − y₀)(y − y₀)/b² = 1 in vzdolž nje (x = x₁ + t(y₁ − y₀)/b², y = y₁
+ t(x₁ − x₀)/a²) je leva stran enačbe hiperbole minus 1 enaka c·t² (dvojna ničla pri t = 0).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-hiperbole
besedilo: »$$\frac{(x_1 - x_0)(x - x_0)}{a^2} + \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$$ pri hiperboli je med ulomkoma minus.« -/
theorem tangenta_hiperbole (x₀ y₀ a b x₁ y₁ : ℝ) (h₁ : (x₁ - x₀) ^ 2 / a ^ 2 - (y₁ - y₀) ^ 2 / b ^ 2 = 1) :
    (x₁ - x₀) * (x₁ - x₀) / a ^ 2 - (y₁ - y₀) * (y₁ - y₀) / b ^ 2 = 1 ∧ ∀ t : ℝ, (x₁ - x₀) * (x₁ + t * (y₁ - y₀) / b ^ 2 - x₀) / a ^ 2 -
        (y₁ - y₀) * (y₁ + t * (x₁ - x₀) / a ^ 2 - y₀) / b ^ 2 = 1 ∧
      (x₁ + t * (y₁ - y₀) / b ^ 2 - x₀) ^ 2 / a ^ 2 - (y₁ + t * (x₁ - x₀) / a ^ 2 - y₀) ^ 2 / b ^ 2 - 1 =
        t ^ 2 * (((y₁ - y₀) / b ^ 2) ^ 2 / a ^ 2 - ((x₁ - x₀) / a ^ 2) ^ 2 / b ^ 2) :=
  ⟨by linear_combination h₁, fun t => ⟨by linear_combination h₁, by linear_combination h₁⟩⟩
/-- Razlaga 6: za a, b ≠ 0 je T₁ edina skupna točka hiperbole in njene tangente v T₁.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-hiperbole-edina
besedilo: »$$\frac{(x_1 - x_0)(x - x_0)}{a^2} + \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$$ pri hiperboli je med ulomkoma minus.« -/
theorem tangenta_hiperbole_edina (x₀ y₀ a b x₁ y₁ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (h₁ : (x₁ - x₀) ^ 2 / a ^ 2 - (y₁ - y₀) ^ 2 / b ^ 2 = 1) (x y : ℝ)
    (h : (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 = 1) (hl : (x₁ - x₀) * (x - x₀) / a ^ 2 - (y₁ - y₀) * (y - y₀) / b ^ 2 = 1) : x = x₁ ∧ y = y₁ := by
  have E1 : ((x - x₁) / a) ^ 2 - ((y - y₁) / b) ^ 2 = 0 := by linear_combination h + h₁ - 2 * hl
  have E2 : (x₁ - x₀) / a * ((x - x₁) / a) - (y₁ - y₀) / b * ((y - y₁) / b) = 0 := by linear_combination hl - h₁
  have hX : ((x - x₁) / a) ^ 2 = 0 := by
    linear_combination ((x₁ - x₀) / a * ((x - x₁) / a) + (y₁ - y₀) / b * ((y - y₁) / b)) * E2 - ((y₁ - y₀) / b) ^ 2 * E1 - ((x - x₁) / a) ^ 2 * h₁
  have hY : ((y - y₁) / b) ^ 2 = 0 := by linear_combination hX - E1
  simp [ha, hb, sub_eq_zero] at hX hY; exact ⟨hX, hY⟩
example := tangenta_hiperbole 2 (-1) 4 3 7 (5 / 4) (by norm_num)
/-- Razlaga 6: pri paraboli (y − y₀)² = 2p(x − x₀) je tangenta v T₁ premica (y₁ − y₀)(y − y₀) = p((x − x₀) + (x₁ − x₀)): T₁ leži na njej, vzdolž nje (x = x₁ + t(y₁ −
y₀), y = y₁ + tp) je (y − y₀)² − 2p(x − x₀) = p²t² (dvojna ničla), in za p ≠ 0 je T₁ edina skupna točka.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-parabole
besedilo: »Pri paraboli $(y - y_0)^2 = 2p(x - x_0)$ člen $2p(x - x_0)$ razdelimo na polovici, $p(x - x_0) + p(x_1 - x_0)$, zato je enačba tangente $$(y_1 - y_0)(y - y_0) = p\big((x - x_0) + (x_1 - x_0)\big)$$« -/
theorem tangenta_parabole (x₀ y₀ p x₁ y₁ : ℝ) (h₁ : (y₁ - y₀) ^ 2 = 2 * p * (x₁ - x₀)) : (y₁ - y₀) * (y₁ - y₀) = p * ((x₁ - x₀) + (x₁ - x₀)) ∧
    (∀ t : ℝ, (y₁ - y₀) * (y₁ + t * p - y₀) = p * ((x₁ + t * (y₁ - y₀) - x₀) + (x₁ - x₀)) ∧
      (y₁ + t * p - y₀) ^ 2 - 2 * p * (x₁ + t * (y₁ - y₀) - x₀) = p ^ 2 * t ^ 2) ∧ (p ≠ 0 → ∀ x y : ℝ, (y - y₀) ^ 2 = 2 * p * (x - x₀) →
      (y₁ - y₀) * (y - y₀) = p * ((x - x₀) + (x₁ - x₀)) → x = x₁ ∧ y = y₁) := by
  refine ⟨by linear_combination h₁, fun t => ⟨by linear_combination h₁, by linear_combination h₁⟩, fun hp x y h hl => ?_⟩
  have hy : (y - y₁) ^ 2 = 0 := by linear_combination h + h₁ - 2 * hl
  have hy' : y = y₁ := by simpa [sub_eq_zero] using hy
  subst hy'
  refine ⟨?_, rfl⟩
  have : 2 * p * (x - x₁) = 0 := by linear_combination h₁ - h
  simpa [hp, sub_eq_zero] using this
example := tangenta_parabole 3 2 4 5 6 (by norm_num)
/-- Razlaga 6: stožnice s središčem oziroma temenom v izhodišču: tangenta elipse x₁x/a² + y₁y/b² = 1, hiperbole x₁x/a² − y₁y/b² = 1 in parabole y² = 2px premica y₁y
= p(x + x₁) gredo skozi T₁, in T₁ je njihova edina skupna točka s stožnico (pri paraboli za p ≠ 0).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangente-v-izhodiscu
besedilo: »Pri stožnici s središčem oziroma temenom v izhodišču se pravilo skrči: tangenta elipse je $\frac{x_1 x}{a^2} + \frac{y_1 y}{b^2} = 1$, hiperbole $\frac{x_1 x}{a^2} - \frac{y_1 y}{b^2} = 1$, parabole $y^2 = 2px$ pa $y_1 y = p(x + x_1)$.« -/
theorem tangente_v_izhodiscu (a b p x₁ y₁ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) : (x₁ ^ 2 / a ^ 2 + y₁ ^ 2 / b ^ 2 = 1 → x₁ * x₁ / a ^ 2 + y₁ * y₁ / b ^ 2 = 1 ∧
      ∀ x y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 → x₁ * x / a ^ 2 + y₁ * y / b ^ 2 = 1 → x = x₁ ∧ y = y₁) ∧
    (x₁ ^ 2 / a ^ 2 - y₁ ^ 2 / b ^ 2 = 1 → x₁ * x₁ / a ^ 2 - y₁ * y₁ / b ^ 2 = 1 ∧
      ∀ x y, x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 → x₁ * x / a ^ 2 - y₁ * y / b ^ 2 = 1 → x = x₁ ∧ y = y₁) ∧ (y₁ ^ 2 = 2 * p * x₁ → y₁ * y₁ = p * (x₁ + x₁) ∧
      (p ≠ 0 → ∀ x y, y ^ 2 = 2 * p * x → y₁ * y = p * (x + x₁) → x = x₁ ∧ y = y₁)) := by
  refine ⟨fun h => ?_, fun h => ⟨by linear_combination h, fun x y hh hl => ?_⟩,
    fun h => ⟨by linear_combination h, fun hp x y hh hl => ?_⟩⟩
  · have := tangenta_elipse 0 0 a b x₁ y₁ ha hb (by simpa using h)
    simp only [sub_zero] at this
    exact ⟨this.1, this.2.2⟩
  · exact tangenta_hiperbole_edina 0 0 a b x₁ y₁ ha hb (by simpa using h) x y (by simpa using hh)
      (by simpa using hl)
  · have := (tangenta_parabole 0 0 p x₁ y₁ (by simpa using h)).2.2 hp x y (by simpa using hh)
      (by simp only [sub_zero]; linear_combination hl)
    exact this
/-- Tangenta z odvodom: krivulja A(x − x₀)² + B(y − y₀)² − 2P(x − x₀) = C je blizu x₁ graf funkcije f z odvodom m v x₁; tedaj je razpolovljena enačba premica skozi
(x₁, f(x₁)) s smernim koeficientom m.
pomozno -/
theorem tangenta_odvod {A B P C x₀ y₀ x₁ m : ℝ} {f : ℝ → ℝ} (hf : HasDerivAt f m x₁)
    (h : ∀ᶠ x in nhds x₁, A * (x - x₀) ^ 2 + B * (f x - y₀) ^ 2 - 2 * P * (x - x₀) = C) (hN : A * (x₁ - x₀) = P → C ≠ -P * (x₁ - x₀)) (x y : ℝ) :
    A * ((x₁ - x₀) * (x - x₀)) + B * ((f x₁ - y₀) * (y - y₀)) - P * ((x - x₀) + (x₁ - x₀)) = C ↔ y = f x₁ + m * (x - x₁) := by
  have h₁ := h.self_of_nhds
  have d : HasDerivAt (fun x => A * (x - x₀) ^ 2 + B * (f x - y₀) ^ 2 - 2 * P * (x - x₀))
      (A * (2 * (x₁ - x₀)) + B * (2 * (f x₁ - y₀) * m) - 2 * P) x₁ := by
    have hx := (hasDerivAt_id x₁).sub_const x₀
    have := (((hx.pow 2).const_mul A).add (((hf.sub_const y₀).pow 2).const_mul B)).sub (hx.const_mul (2 * P))
    convert this using 1
    · ext x; simp
    · simp
  have K := d.unique ((hasDerivAt_const x₁ C).congr_of_eventuallyEq h)
  have hy : B * (f x₁ - y₀) ≠ 0 := fun h0 => hN (by linear_combination K / 2 - m * h0)
    (by linear_combination -h₁ + (f x₁ - y₀) * h0 + (x₁ - x₀) * (K / 2 - m * h0))
  constructor
  · intro hl
    have : B * (f x₁ - y₀) * (y - (f x₁ + m * (x - x₁))) = 0 := by linear_combination hl - h₁ - (x - x₁) * K / 2
    linarith [(mul_eq_zero.1 this).resolve_left hy]
  · rintro rfl; linear_combination h₁ + (x - x₁) * K / 2
example := tangenta_odvod (A := 0) (B := 1) (P := 1 / 2) (C := 0) (x₀ := 0) (y₀ := 0) (x₁ := 4) (f := Real.sqrt)
  (Real.hasDerivAt_sqrt (by norm_num)) (by filter_upwards [lt_mem_nhds (by norm_num : (0:ℝ) < 4)] with x hx; norm_num [Real.sq_sqrt hx.le])
  (by norm_num)
/-- Razlaga 6: če je elipsa blizu T₁(x₁, f(x₁)) graf odvedljive funkcije f, je premica s to enačbo tangenta na graf (smerni koeficient f′(x₁) = m).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-elipse-odvod
besedilo: »$$\frac{(x_1 - x_0)(x - x_0)}{a^2} + \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$$« -/
theorem tangenta_elipse_odvod (x₀ y₀ a b x₁ m : ℝ) (f : ℝ → ℝ) (hf : HasDerivAt f m x₁) (h : ∀ᶠ x in nhds x₁, Elipsa x₀ y₀ a b x (f x)) (x y : ℝ) :
    (x₁ - x₀) * (x - x₀) / a ^ 2 + (f x₁ - y₀) * (y - y₀) / b ^ 2 = 1 ↔ y = f x₁ + m * (x - x₁) := by
  rw [← tangenta_odvod (A := 1 / a ^ 2) (B := 1 / b ^ 2) (P := 0) (C := 1) (x₀ := x₀) (y₀ := y₀) hf (h.mono fun x hx => by linear_combination hx) (by norm_num) x y]
  constructor <;> intro h <;> linear_combination h
example := tangenta_elipse_odvod 0 0 1 1 (3 / 5) _ (fun x => √(1 - x ^ 2)) ((((hasDerivAt_id (3 / 5 : ℝ)).pow 2).const_sub 1).sqrt (by norm_num))
  (by filter_upwards [lt_mem_nhds (by norm_num : (0:ℝ) < 3 / 5), gt_mem_nhds (by norm_num : (3 / 5 : ℝ) < 1)] with x h1 h2
      norm_num [Elipsa, Real.sq_sqrt (show 0 ≤ 1 - x ^ 2 by nlinarith)])
/-- Razlaga 6: pri paraboli člen 2p(x − x₀) razpolovimo; dobljena premica je tangenta na graf f, ki blizu x₁ opisuje parabolo (p ≠ 0, smerni koeficient f′(x₁) = m).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-parabole-odvod
besedilo: »Pri paraboli $(y - y_0)^2 = 2p(x - x_0)$ člen $2p(x - x_0)$ razdelimo na polovici, $p(x - x_0) + p(x_1 - x_0)$, zato je enačba tangente« -/
theorem tangenta_parabole_odvod (x₀ y₀ p x₁ m : ℝ) (f : ℝ → ℝ) (hp : p ≠ 0) (hf : HasDerivAt f m x₁) (h : ∀ᶠ x in nhds x₁, Parabola x₀ y₀ p x (f x)) (x y : ℝ) :
    2 * p * (x₁ - x₀) = p * (x₁ - x₀) + p * (x₁ - x₀) ∧ ((f x₁ - y₀) * (y - y₀) = p * (x - x₀) + p * (x₁ - x₀) ↔ y = f x₁ + m * (x - x₁)) := by
  refine ⟨by ring, ?_⟩
  rw [← tangenta_odvod (A := 0) (B := 1) (P := p) (C := 0) (x₀ := x₀) (y₀ := y₀) hf (h.mono fun x hx => by linear_combination hx) (fun h => absurd (by linarith) hp) x y]
  constructor <;> intro h <;> linear_combination h
example := tangenta_parabole_odvod 0 0 (1 / 2) 4 _ Real.sqrt (by norm_num) (Real.hasDerivAt_sqrt (by norm_num))
  (by filter_upwards [lt_mem_nhds (by norm_num : (0:ℝ) < 4)] with x hx; norm_num [Parabola, Real.sq_sqrt hx.le])
/-- Razlaga 6: za točko T₁ parabole (p ≠ 0, y₁ ≠ y₀) je to premica y = kx + n, ki se parabole v T₁ dotika (vstavitev da dvojno rešitev x₁).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-parabole-dvojna
besedilo: »$$(y_1 - y_0)(y - y_0) = p\big((x - x_0) + (x_1 - x_0)\big)$$« -/
theorem tangenta_parabole_dvojna (x₀ y₀ p x₁ y₁ : ℝ) (hp : p ≠ 0) (hy : y₁ ≠ y₀) (h₁ : Parabola x₀ y₀ p x₁ y₁) :
    ∃ k n : ℝ, (∀ x y, (y₁ - y₀) * (y - y₀) = p * ((x - x₀) + (x₁ - x₀)) ↔ y = k * x + n) ∧ Dotik (fun x y => (y - y₀) ^ 2 - 2 * p * (x - x₀)) k n x₁ y₁ := by
  have ht : y₁ - y₀ ≠ 0 := sub_ne_zero.2 hy
  obtain ⟨k, hk⟩ : ∃ k, k * (y₁ - y₀) = p := ⟨p / (y₁ - y₀), by field_simp⟩
  have hk0 : k ≠ 0 := fun h => hp (by rw [← hk, h, zero_mul])
  refine ⟨k, y₁ - k * x₁, fun x y => ⟨fun h => ?_, fun h => ?_⟩, by ring, k ^ 2, pow_ne_zero 2 hk0, fun x => ?_⟩
  · refine mul_left_cancel₀ ht ?_; linear_combination h - h₁ - (x - x₁) * hk
  · rw [h]; linear_combination h₁ + (x - x₁) * hk
  · simp only []; linear_combination h₁ + 2 * (x - x₁) * hk
example := tangenta_parabole_dvojna 3 2 4 5 6 (by norm_num) (by norm_num) (by norm_num [Parabola])
/-- Primer 4, formula: za točko T₁ elipse z y₁ ≠ y₀ je to premica y = kx + n, ki se elipse v T₁ dotika (vstavitev da dvojno rešitev x₁).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#tangenta-elipse-dvojna
besedilo: »$\frac{(x_1 - x_0)(x - x_0)}{a^2} + \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$« -/
theorem tangenta_elipse_dvojna (x₀ y₀ a b x₁ y₁ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hy : y₁ ≠ y₀) (h₁ : Elipsa x₀ y₀ a b x₁ y₁) :
    ∃ k n : ℝ, (∀ x y, (x₁ - x₀) * (x - x₀) / a ^ 2 + (y₁ - y₀) * (y - y₀) / b ^ 2 = 1 ↔ y = k * x + n) ∧
      Dotik (fun x y => (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 - 1) k n x₁ y₁ := by
  have ht : (y₁ - y₀) / b ^ 2 ≠ 0 := div_ne_zero (sub_ne_zero.2 hy) (pow_ne_zero 2 hb)
  obtain ⟨k, hk⟩ : ∃ k, (x₁ - x₀) / a ^ 2 + (y₁ - y₀) / b ^ 2 * k = 0 :=
    ⟨-((x₁ - x₀) / a ^ 2) / ((y₁ - y₀) / b ^ 2), by rw [mul_div_cancel₀ _ ht]; ring⟩
  refine ⟨k, y₁ - k * x₁, fun x y => ⟨fun h => ?_, fun h => ?_⟩, by ring, 1 / a ^ 2 + k ^ 2 / b ^ 2, by positivity, fun x => ?_⟩
  · refine mul_left_cancel₀ ht ?_; linear_combination h - h₁ - (x - x₁) * hk
  · rw [h]; linear_combination h₁ + (x - x₁) * hk
  · simp only []; linear_combination h₁ + 2 * (x - x₁) * hk
example := tangenta_elipse_dvojna 2 (-3) 3 2 3.8 (-1.4) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Elipsa])
/-- Primer 2, formule: gorišče in vodnica parabole ter tangenta v točki T₁ (p ≠ 0, y₁ ≠ y₀) z dvojno rešitvijo x₁.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer2-formule
besedilo: »$(y - y_0)^2 = 2p(x - x_0)$, $F\left(x_0 + \frac{p}{2}, y_0\right)$, vodnica $x = x_0 - \frac{p}{2}$; tangenta $(y_1 - y_0)(y - y_0) = p\big((x - x_0) + (x_1 - x_0)\big)$« -/
theorem primer2_formule (x₀ y₀ p x₁ y₁ : ℝ) (hp : p ≠ 0) (hy : y₁ ≠ y₀) (h₁ : Parabola x₀ y₀ p x₁ y₁) :
    (∀ x y, (y - y₀) ^ 2 = 2 * p * (x - x₀) ↔ raz x y (x₀ + p / 2) y₀ = |x - (x₀ - p / 2)|) ∧
    ∃ k n : ℝ, (∀ x y, (y₁ - y₀) * (y - y₀) = p * ((x - x₀) + (x₁ - x₀)) ↔ y = k * x + n) ∧ Dotik (fun x y => (y - y₀) ^ 2 - 2 * p * (x - x₀)) k n x₁ y₁ := by
  refine ⟨fun x y => ?_, tangenta_parabole_dvojna x₀ y₀ p x₁ y₁ hp hy h₁⟩
  rw [raz, ← Real.sqrt_sq_eq_abs, Real.sqrt_inj (by positivity) (by positivity)]
  constructor <;> intro h <;> linear_combination h
example := primer2_formule 3 2 4 5 6 (by norm_num) (by norm_num) (by norm_num [Parabola])
example := And.intro ((tangente_v_izhodiscu 5 3 1 5 0 (by norm_num) (by norm_num)).1 (by norm_num)) ((tangente_v_izhodiscu 5 3 2 1 2 (by norm_num) (by norm_num)).2.2 (by norm_num))

/-! ## Lega premice in diskriminanta (Razlaga 5 in 7) -/
/-- Razlaga 7: kvadratna enačba Ax² + Bx + C = 0 (A ≠ 0) z D = B² − 4AC: pri D < 0 nima rešitve (mimobežnica), pri D = 0 ima eno samo (dvojno) rešitev −B/(2A)
(tangenta), pri D > 0 dve različni (sekanta).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#lega-po-diskriminanti
besedilo: »Diskriminanta pove lego: $D > 0$ sekanta, $D = 0$ tangenta, $D < 0$ mimobežnica.« -/
theorem lega_po_diskriminanti (A B C : ℝ) (hA : A ≠ 0) : (B ^ 2 - 4 * A * C < 0 → ∀ x, A * (x * x) + B * x + C ≠ 0) ∧
    (B ^ 2 - 4 * A * C = 0 → ∀ x, A * (x * x) + B * x + C = 0 ↔ x = -B / (2 * A)) ∧
    (0 < B ^ 2 - 4 * A * C → ∃ x₁ x₂, x₁ ≠ x₂ ∧ ∀ x, A * (x * x) + B * x + C = 0 ↔ x = x₁ ∨ x = x₂) := by
  refine ⟨fun hD x => quadratic_ne_zero_of_discrim_ne_sq (fun s hs => ?_) x, fun hD x => quadratic_eq_zero_iff_of_discrim_eq_zero hA hD x, fun hD => ?_⟩
  · unfold discrim at hs; nlinarith [sq_nonneg s]
  · set s := √(B ^ 2 - 4 * A * C)
    have hs : discrim A B C = s * s := by rw [discrim, Real.mul_self_sqrt hD.le]
    have hs0 : 0 < s := Real.sqrt_pos.2 hD
    refine ⟨(-B + s) / (2 * A), (-B - s) / (2 * A), fun h => ?_, quadratic_eq_zero_iff hA hs⟩
    field_simp at h; linarith
example := lega_po_diskriminanti 1 2 (-48) (by norm_num)
/-- Razlaga 7: premica y = kx + n ima z elipso x²/a² + y²/b² = 1 natanko eno skupno točko (kvadratna enačba za x ima dvojno rešitev, D = 0) natanko tedaj, ko je a²k²
+ b² = n².
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#pogoj-tangentnosti-elipse
besedilo: »Za stožnice s središčem oziroma temenom v izhodišču ta račun da pogoj tangentnosti: pri elipsi $a^2k^2 + b^2 = n^2$« -/
theorem pogoj_tangentnosti_elipse (a b k n : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (∃! x : ℝ, x ^ 2 / a ^ 2 + (k * x + n) ^ 2 / b ^ 2 = 1) ↔ a ^ 2 * k ^ 2 + b ^ 2 = n ^ 2 := by
  have key : ∀ x : ℝ, x ^ 2 / a ^ 2 + (k * x + n) ^ 2 / b ^ 2 = 1 ↔ (b ^ 2 + a ^ 2 * k ^ 2) * x ^ 2 + (2 * a ^ 2 * k * n) * x + (a ^ 2 * n ^ 2 - a ^ 2 * b ^ 2) = 0 := fun x => by
    rw [div_add_div _ _ (by positivity) (by positivity), div_eq_one_iff_eq (by positivity)]; constructor <;> intro h <;> linear_combination h
  rw [existsUnique_congr key, edina_iff (by positivity), show (2 * a ^ 2 * k * n) ^ 2 - 4 * (b ^ 2 + a ^ 2 * k ^ 2) * (a ^ 2 * n ^ 2 - a ^ 2 * b ^ 2) =
    4 * a ^ 2 * b ^ 2 * (a ^ 2 * k ^ 2 + b ^ 2 - n ^ 2) by ring, mul_eq_zero, or_iff_right (by positivity), sub_eq_zero]
/-- Razlaga 7: pri hiperboli x²/a² − y²/b² = 1 in premici y = kx + n, ki ni vzporedna asimptoti (a²k² ≠ b², da je enačba kvadratna), ima kvadratna enačba dvojno
rešitev natanko tedaj, ko je a²k² − b² = n².
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#pogoj-tangentnosti-hiperbole
besedilo: »pri hiperboli $a^2k^2 - b^2 = n^2$ (za premice, ki niso vzporedne asimptoti, torej $a^2k^2 \ne b^2$; sicer pogoj da $n = 0$, to je asimptoto, ki ni tangenta)« -/
theorem pogoj_tangentnosti_hiperbole (a b k n : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hk : a ^ 2 * k ^ 2 ≠ b ^ 2) :
    (∃! x : ℝ, x ^ 2 / a ^ 2 - (k * x + n) ^ 2 / b ^ 2 = 1) ↔ a ^ 2 * k ^ 2 - b ^ 2 = n ^ 2 := by
  have key : ∀ x : ℝ, x ^ 2 / a ^ 2 - (k * x + n) ^ 2 / b ^ 2 = 1 ↔ (b ^ 2 - a ^ 2 * k ^ 2) * x ^ 2 + (-2 * a ^ 2 * k * n) * x + (-a ^ 2 * n ^ 2 - a ^ 2 * b ^ 2) = 0 := fun x => by
    rw [div_sub_div _ _ (by positivity) (by positivity), div_eq_one_iff_eq (by positivity)]; constructor <;> intro h <;> linear_combination h
  rw [existsUnique_congr key, edina_iff (sub_ne_zero.2 hk.symm), show (-2 * a ^ 2 * k * n) ^ 2 - 4 * (b ^ 2 - a ^ 2 * k ^ 2) * (-a ^ 2 * n ^ 2 - a ^ 2 * b ^ 2) =
    4 * a ^ 2 * b ^ 2 * (n ^ 2 - (a ^ 2 * k ^ 2 - b ^ 2)) by ring, mul_eq_zero, or_iff_right (by positivity), sub_eq_zero, eq_comm]
example := pogoj_tangentnosti_hiperbole 4 3 1 2 (by norm_num) (by norm_num) (by norm_num)
example := pogoj_tangentnosti_elipse 6 4 (1 / 2) (-5) (by norm_num) (by norm_num)
/-- Razlaga 7: pri paraboli y² = 2px (p ≠ 0) in premici y = kx + n, ki ni vzporedna osi (k ≠ 0), ima kvadratna enačba dvojno rešitev natanko tedaj, ko je p = 2kn.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#pogoj-tangentnosti-parabole
besedilo: »pri paraboli $y^2 = 2px$ pogoj $p = 2kn$.« -/
theorem pogoj_tangentnosti_parabole (p k n : ℝ) (hp : p ≠ 0) (hk : k ≠ 0) : (∃! x : ℝ, (k * x + n) ^ 2 = 2 * p * x) ↔ p = 2 * k * n := by
  have key : ∀ x : ℝ, (k * x + n) ^ 2 = 2 * p * x ↔ k ^ 2 * x ^ 2 + (2 * k * n - 2 * p) * x + n ^ 2 = 0 := fun x => by
    constructor <;> intro h <;> linear_combination h
  rw [existsUnique_congr key, edina_iff (by positivity), show (2 * k * n - 2 * p) ^ 2 - 4 * k ^ 2 * n ^ 2 = 4 * p * (p - 2 * k * n) by ring,
    mul_eq_zero, or_iff_right (by positivity), sub_eq_zero]
example := pogoj_tangentnosti_parabole 4 1 2 (by norm_num) (by norm_num)
/-- Razlaga 5 in 7, Premisli 2, Ustno vprašanje 3: premica y = (b/a)x + n (n ≠ 0), vzporedna asimptoti hiperbole x²/a² − y²/b² = 1, da linearno enačbo (člena z x² se
odštejeta) in ima s hiperbolo natanko eno skupno točko; leva stran enačbe hiperbole minus 1 vzdolž nje spremeni predznak (premica seka, ne dotika).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#vzporednica-asimptoti
besedilo: »Ko jo vstaviš, se člena z $x^2$ odštejeta in ostane linearna enačba. Diskriminante sploh ni, ena rešitev pomeni presečišče, ne dotika: premica gre z ene strani veje na drugo.« -/
theorem vzporednica_asimptoti (a b n : ℝ) (ha : 0 < a) (hb : 0 < b) (hn : n ≠ 0) :
    (∀ x : ℝ, x ^ 2 / a ^ 2 - (b / a * x + n) ^ 2 / b ^ 2 = -2 * n * x / (a * b) - n ^ 2 / b ^ 2) ∧ (∃! x : ℝ, x ^ 2 / a ^ 2 - (b / a * x + n) ^ 2 / b ^ 2 = 1) ∧
    (∃ x₁ x₂ : ℝ, x₁ ^ 2 / a ^ 2 - (b / a * x₁ + n) ^ 2 / b ^ 2 - 1 < 0 ∧ 0 < x₂ ^ 2 / a ^ 2 - (b / a * x₂ + n) ^ 2 / b ^ 2 - 1) := by
  have hl : ∀ x : ℝ, x ^ 2 / a ^ 2 - (b / a * x + n) ^ 2 / b ^ 2 = -2 * n * x / (a * b) - n ^ 2 / b ^ 2 := by intro x; field_simp; ring
  refine ⟨hl, ?_, ?_⟩
  · refine ⟨-(a * b) * (1 + n ^ 2 / b ^ 2) / (2 * n), ?_, fun x hx => ?_⟩
    · simp only; rw [hl]; field_simp; ring
    · beta_reduce at hx; rw [hl] at hx; field_simp at hx ⊢; linear_combination -hx
  · -- vrednosti v x = ∓(ab)(1 + n²/b²)/(2n) ± ab/n: razlika od 1 je ±2
    refine ⟨-(a * b) * (1 + n ^ 2 / b ^ 2) / (2 * n) + a * b / n, -(a * b) * (1 + n ^ 2 / b ^ 2) / (2 * n) - a * b / n, ?_, ?_⟩
    · rw [hl]; field_simp; ring_nf; norm_num; positivity
    · rw [hl]; field_simp; ring_nf; norm_num; positivity
/-- Ustno vprašanje 3 (RACUN): za y = (b/a)x + 1 je x²/a² − y²/b² = −2x/(ab) − 1/b²; asimptota (n = 0) hiperbole ne seka.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#vzporednica-primer
besedilo: »Primer je premica $y = \frac{b}{a}x + 1$, ki je vzporedna asimptoti hiperbole $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$. Ko jo vstavimo v enačbo hiperbole, se člena z $x^2$ odštejeta in ostane linearna enačba z eno samo rešitvijo.« -/
theorem vzporednica_primer (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (∀ x : ℝ, x ^ 2 / a ^ 2 - (b / a * x + 1) ^ 2 / b ^ 2 = -2 * x / (a * b) - 1 / b ^ 2) ∧
    ∀ x : ℝ, x ^ 2 / a ^ 2 - (b / a * x) ^ 2 / b ^ 2 ≠ 1 := by
  refine ⟨fun x => by simpa using (vzporednica_asimptoti a b 1 ha hb one_ne_zero).1 x, fun x => ?_⟩
  field_simp; ring_nf; norm_num
example := vzporednica_primer 4 3 (by norm_num) (by norm_num)
example := vzporednica_asimptoti 4 3 1 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5: premica y = c, vzporedna osi parabole (y − y₀)² = 2p(x − x₀) (p ≠ 0), da linearno enačbo in eno samo presečišče.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#vzporednica-osi
besedilo: »Le pri premici, vzporedni z asimptoto hiperbole (a ne asimptoti sami, ki hiperbole sploh ne seka) ali z osjo parabole, je enačba linearna in da eno samo presečišče.« -/
theorem vzporednica_osi (x₀ y₀ p c : ℝ) (hp : p ≠ 0) : ∃! x : ℝ, (c - y₀) ^ 2 = 2 * p * (x - x₀) :=
  ⟨x₀ + (c - y₀) ^ 2 / (2 * p), by field_simp; ring, fun x hx => by field_simp; linear_combination -hx⟩
example := vzporednica_osi 3 2 4 6 (by norm_num)
/-- Pomožna trditev: x² + Bx + C = 0 z B = −(r + s), C = rs ima natanko rešitvi r in s.
pomozno -/
private theorem kvadratna (x r s B C : ℝ) (hB : B = -(r + s)) (hC : C = r * s) :
    x ^ 2 + B * x + C = 0 ↔ x = r ∨ x = s := by
  rw [hB, hC, show x ^ 2 + -(r + s) * x + r * s = (x - r) * (x - s) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
example := kvadratna 6 6 (-8) 2 (-48) (by norm_num) (by norm_num)

/-! ## Razlaga 1 in 2: številski podatki -/
/-- Drugače (analogija): premica y = kx + n seka elipso (ali krožnico) s polosema a, b > 0 v dveh točkah pri n² < a²k² + b², se je dotika v eni pri enakosti (D = 0)
in je ne doseže pri n² > a²k² + b².
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#ravnilo
besedilo: »Če ga potisneš malo naprej, seka rob dvakrat; malo nazaj, ga sploh ne doseže. Vmes je ena sama lega, ko se roba dotakne. Pri enačbah sta to dve rešitvi, nobena in vmes dvojna rešitev z $D = 0$.« -/
theorem ravnilo (a b k n : ℝ) (ha : 0 < a) (hb : 0 < b) : (n ^ 2 < a ^ 2 * k ^ 2 + b ^ 2 → ∃ x₁ x₂, x₁ ≠ x₂ ∧ ∀ x, Elipsa 0 0 a b x (k * x + n) ↔ x = x₁ ∨ x = x₂) ∧
    (n ^ 2 = a ^ 2 * k ^ 2 + b ^ 2 → ∃ x₁, ∀ x, Elipsa 0 0 a b x (k * x + n) ↔ x = x₁) ∧ (a ^ 2 * k ^ 2 + b ^ 2 < n ^ 2 → ∀ x, ¬ Elipsa 0 0 a b x (k * x + n)) := by
  have key : ∀ x : ℝ, Elipsa 0 0 a b x (k * x + n) ↔
      (b ^ 2 + a ^ 2 * k ^ 2) * (x * x) + (2 * a ^ 2 * k * n) * x + (a ^ 2 * n ^ 2 - a ^ 2 * b ^ 2) = 0 := fun x => by
    rw [Elipsa, div_add_div _ _ (by positivity) (by positivity), div_eq_one_iff_eq (by positivity)]
    constructor <;> intro h <;> linear_combination h
  have hc : 0 < 4 * a ^ 2 * b ^ 2 := by positivity
  obtain ⟨L1, L2, L3⟩ := lega_po_diskriminanti (b ^ 2 + a ^ 2 * k ^ 2) (2 * a ^ 2 * k * n) (a ^ 2 * n ^ 2 - a ^ 2 * b ^ 2) (by positivity)
  rw [show (2 * a ^ 2 * k * n) ^ 2 - 4 * (b ^ 2 + a ^ 2 * k ^ 2) * (a ^ 2 * n ^ 2 - a ^ 2 * b ^ 2) = 4 * a ^ 2 * b ^ 2 * (a ^ 2 * k ^ 2 + b ^ 2 - n ^ 2) by ring] at L1 L2 L3
  simp only [key]
  exact ⟨fun h => L3 (mul_pos hc (by linarith)), fun h => ⟨_, L2 (by rw [h]; ring)⟩, fun h => L1 (mul_neg_of_pos_of_neg hc (by linarith))⟩
example := (ravnilo 6 4 (1 / 2) (-5) (by norm_num) (by norm_num)).2.1 (by norm_num)
/-- Drugače (satelitska antena): žarek, vzporeden z osjo (smer (−1, 0)), se v točki (x₁, y₁) parabole odbije ob normali (p, −(y₁ − y₀)) natanko proti gorišču F(x₀ +
p/2, y₀): vektor od točke do F je pozitivni večkratnik (faktor (p² + (y₁ − y₀)²)/(2p)) odbite smeri d − 2(d·n)/(n·n)·n.
Normala je res pravokotna na tangento: premica skozi (x₁, y₁) s smerjo (y₁ − y₀, p) se parabole dotika (presek je dvojna rešitev t = 0).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#antena
besedilo: »teme je na nosilcu, ne v izhodišču načrta, sprejemnik pa mora biti v gorišču $\left(x_0 + \frac{p}{2}, y_0\right)$.« -/
theorem antena (x₀ y₀ p x₁ y₁ : ℝ) (hp : 0 < p) (h : Parabola x₀ y₀ p x₁ y₁) : let c := 2 * (-1 * p + 0 * -(y₁ - y₀)) / (p ^ 2 + (y₁ - y₀) ^ 2)
    let s := (p ^ 2 + (y₁ - y₀) ^ 2) / (2 * p)
    Parabola x₀ y₀ p x₀ y₀ ∧ 0 < s ∧ x₀ + p / 2 - x₁ = s * (-1 - c * p) ∧ y₀ - y₁ = s * (0 - c * -(y₁ - y₀)) ∧
    p * (y₁ - y₀) + -(y₁ - y₀) * p = 0 ∧
    ∀ t : ℝ, (y₁ + t * p - y₀) ^ 2 - 2 * p * (x₁ + t * (y₁ - y₀) - x₀) = p ^ 2 * t ^ 2 := by
  have hx : x₁ = x₀ + (y₁ - y₀) ^ 2 / (2 * p) := by rw [h]; field_simp; ring
  have hN : p ^ 2 + (y₁ - y₀) ^ 2 ≠ 0 := by positivity
  refine ⟨by simp [Parabola], by positivity, ?_, ?_, by ring, fun t => ?_⟩
  · rw [hx]; field_simp; ring
  · field_simp; ring
  · have h2 : (y₁ - y₀) ^ 2 = 2 * p * (x₁ - x₀) := h
    linear_combination h2
example := antena 3 2 4 5 6 (by norm_num) (by norm_num [Parabola])
/-- Razlaga 1, tabela: premik za vektor (2, −3) preslika temena (3, 0), (−3, 0), (0, 2), (0, −2) in središče (0, 0) v (5, −3), (−1, −3), (2, −1), (2, −5) in (2, −3);
vsa štiri nova temena ležijo na polni elipsi (x − 2)²/9 + (y + 3)²/4 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#premik-tabela
besedilo: »| $(3, 0)$ | $(5, -3)$ | | $(-3, 0)$ | $(-1, -3)$ | | $(0, 2)$ | $(2, -1)$ | | $(0, -2)$ | $(2, -5)$ | | središče $(0, 0)$ | središče $(2, -3)$ |« -/
theorem premik_tabela : ((3:ℝ) + 2, (0:ℝ) - 3) = (5, -3) ∧ ((-3:ℝ) + 2, (0:ℝ) - 3) = (-1, -3) ∧
    ((0:ℝ) + 2, (2:ℝ) - 3) = (2, -1) ∧ ((0:ℝ) + 2, (-2:ℝ) - 3) = (2, -5) ∧ ((0:ℝ) + 2, (0:ℝ) - 3) = (2, -3) ∧
    ((5:ℝ) - 2) ^ 2 / 9 + ((-3:ℝ) + 3) ^ 2 / 4 = 1 ∧ ((-1:ℝ) - 2) ^ 2 / 9 + ((-3:ℝ) + 3) ^ 2 / 4 = 1 ∧
    ((2:ℝ) - 2) ^ 2 / 9 + ((-1:ℝ) + 3) ^ 2 / 4 = 1 ∧ ((2:ℝ) - 2) ^ 2 / 9 + ((-5:ℝ) + 3) ^ 2 / 4 = 1 := by norm_num
/-- Razlaga 1: (x, y) leži na polni elipsi (x − 2)²/9 + (y + 3)²/4 = 1 natanko tedaj, ko točka (x − 2, y + 3) leži na črtkani elipsi x²/9 + y²/4 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#polna-elipsa
besedilo: »točka $(x, y)$ leži na polni elipsi, če točka $(x - 2, y + 3)$, torej $2$ v levo in $3$ navzgor, leži na črtkani. Zato v enačbo črtkane namesto $x$ vstavimo $x - 2$ in namesto $y$ vstavimo $y + 3$: dobimo $\frac{(x - 2)^2}{9} + \frac{(y + 3)^2}{4} = 1$.« -/
theorem polna_elipsa (x y : ℝ) : (x - 2) ^ 2 / 9 + (y + 3) ^ 2 / 4 = 1 ↔ ∃ u v : ℝ, u ^ 2 / 9 + v ^ 2 / 4 = 1 ∧ x = u + 2 ∧ y = v - 3 := by
  constructor
  · intro h; exact ⟨x - 2, y + 3, h, by ring, by ring⟩
  · rintro ⟨u, v, h, rfl, rfl⟩; ring_nf; ring_nf at h; exact h
/-- Razlaga 1, simulacija: pri a = 3, b = 2 je vsota razdalj do gorišč (∓√5, 0) enaka 2a = 6; pri b = 3 je e = √(9 − 9) = 0, gorišči se združita v središču
(krožnica).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#simulacija
besedilo: »Opazuj, da vsota razdalj do gorišč ostane $2a = 6$. Nato nastavi b = 3: gorišči se združita v središču in dobiš krožnico.« -/
theorem simulacija (x y : ℝ) : (x ^ 2 / 9 + y ^ 2 / 4 = 1 ↔ √((x + √5) ^ 2 + y ^ 2) + √((x - √5) ^ 2 + y ^ 2) = 6) ∧ √((3:ℝ) ^ 2 - 3 ^ 2) = 0 := by
  refine ⟨?_, by norm_num⟩
  have h := gorisci_elipse_sredisce 3 2 x y (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢; exact h
/-- Premisli 1: elipsa (x + 1)²/4 + (y − 5)²/25 = 1 ima središče S(−1, 5) (x + 1 = x − (−1)), daljšo os navpično, gorišči (−1, 5 ∓ √21) na premici x = −1, √(25 − 4)
= √21.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#premisli-navpicna
besedilo: »Središče je $S(-1, 5)$, ker $x + 1 = x - (-1)$. Večji imenovalec $25$ stoji pod $y$, zato je daljša os navpična. Gorišči ležita na premici $x = -1$, oddaljeni $\sqrt{25 - 4} = \sqrt{21}$ od središča.« -/
theorem premisli_navpicna (x y : ℝ) : x + 1 = x - (-1) ∧ √((25:ℝ) - 4) = √21 ∧ ((x + 1) ^ 2 / 4 + (y - 5) ^ 2 / 25 = 1 ↔
      √((x - (-1)) ^ 2 + (y - (5 - √21)) ^ 2) + √((x - (-1)) ^ 2 + (y - (5 + √21)) ^ 2) = 2 * 5) := by
  refine ⟨by ring, by norm_num, ?_⟩
  have h := gorisci_elipse_navpicno (-1) 5 2 5 x y (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢; exact h
/-- Razlaga 2, tabela: raztezek s faktorjem 3/5 vzdolž osi y preslika (0, 5), (3, 4), (−4, 3), (5, 0) v (0, 3), (3; 2,4), (−4; 1,8), (5, 0); vse točke krožnice x² +
y² = 25 gredo na elipso x²/25 + y²/9 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#raztezek-tabela
besedilo: »| $(0, 5)$ | $(0, 3)$ | | $(3, 4)$ | $(3; 2{,}4)$ | | $(-4, 3)$ | $(-4; 1{,}8)$ | | $(5, 0)$ | $(5, 0)$ |« -/
theorem raztezek_tabela : (3 / 5 * (5:ℝ) = 3 ∧ 3 / 5 * (4:ℝ) = 2.4 ∧ 3 / 5 * (3:ℝ) = 1.8 ∧ 3 / 5 * (0:ℝ) = 0) ∧
    ((0:ℝ) ^ 2 + 5 ^ 2 = 25 ∧ (3:ℝ) ^ 2 + 4 ^ 2 = 25 ∧ (-4:ℝ) ^ 2 + 3 ^ 2 = 25 ∧ (5:ℝ) ^ 2 + 0 ^ 2 = 25) ∧
    ((0:ℝ) ^ 2 / 25 + 3 ^ 2 / 9 = 1 ∧ (3:ℝ) ^ 2 / 25 + 2.4 ^ 2 / 9 = 1 ∧ (-4:ℝ) ^ 2 / 25 + 1.8 ^ 2 / 9 = 1 ∧ (5:ℝ) ^ 2 / 25 + 0 ^ 2 / 9 = 1) := by norm_num
/-- Razlaga 2: točka (x, y) elipse je nastala iz točke (x, (5/3)y) krožnice: x² + ((5/3)y)² = 25, po deljenju s 25 je to x²/25 + y²/9 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#raztezek-primer
besedilo: »Ta zadošča enačbi krožnice: $x^2 + \left(\frac53 y\right)^2 = 25$. Delimo s $25$ in dobimo $\frac{x^2}{25} + \frac{y^2}{9} = 1$.« -/
theorem raztezek_primer (x y : ℝ) : x ^ 2 + (5 / 3 * y) ^ 2 = 25 ↔ x ^ 2 / 25 + y ^ 2 / 9 = 1 :=
  ⟨fun h => by linear_combination h / 25, fun h => by linear_combination 25 * h⟩

/-! ## Razlaga 3 in 4: hiperbola in parabola -/
/-- Razlaga 3, primer: 9x² − 16y² − 36x − 32y − 124 = 0 po korakih dopolnjevanja do popolnih kvadratov postane (x − 2)²/16 − (y + 1)²/9 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#hiperbola-primer
besedilo: »Iz $9(x^2 - 4x) - 16(y^2 + 2y) = 124$ dobimo $9(x - 2)^2 - 36 - 16(y + 1)^2 + 16 = 124$ oziroma $9(x - 2)^2 - 16(y + 1)^2 = 144$. Po deljenju s $144$ je to $\frac{(x - 2)^2}{16} - \frac{(y + 1)^2}{9} = 1$« -/
theorem hiperbola_primer (x y : ℝ) : 9 * x ^ 2 - 16 * y ^ 2 - 36 * x - 32 * y - 124 = 0 ↔ (x - 2) ^ 2 / 16 - (y + 1) ^ 2 / 9 = 1 := calc
  _ ↔ 9 * (x ^ 2 - 4 * x) - 16 * (y ^ 2 + 2 * y) = 124 := by constructor <;> intro h <;> linear_combination h
  _ ↔ 9 * (x - 2) ^ 2 - 36 - 16 * (y + 1) ^ 2 + 16 = 124 := by constructor <;> intro h <;> linear_combination h
  _ ↔ 9 * (x - 2) ^ 2 - 16 * (y + 1) ^ 2 = 144 := by constructor <;> intro h <;> linear_combination h
  _ ↔ _ := ⟨fun h => by linear_combination h / 144, fun h => by linear_combination 144 * h⟩
/-- Razlaga 3, primer in slika: S(2, −1), a = 4, b = 3, e = √(16 + 9) = 5; temeni (−2, −1), (6, −1) ležita na hiperboli, gorišči sta (2 ∓ 5, −1) = (−3, −1), (7, −1);
asimptoti y + 1 = ±(3/4)(x − 2) (smerna koeficienta ±3/4) hiperbole ne sekata.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#hiperbola-primer-podatki
besedilo: »Po deljenju s $144$ je to $\frac{(x - 2)^2}{16} - \frac{(y + 1)^2}{9} = 1$: središče $S(2, -1)$, $a = 4$, $b = 3$, $e = 5$.« -/
theorem hiperbola_primer_podatki : √((4:ℝ) ^ 2 + 3 ^ 2) = 5 ∧ ((-2:ℝ) - 2) ^ 2 / 16 - ((-1:ℝ) + 1) ^ 2 / 9 = 1 ∧
    ((6:ℝ) - 2) ^ 2 / 16 - ((-1:ℝ) + 1) ^ 2 / 9 = 1 ∧ (2:ℝ) - 5 = -3 ∧ (2:ℝ) + 5 = 7 ∧ ∀ x y : ℝ, (y - (-1) = 3 / 4 * (x - 2) ∨ y - (-1) = -(3 / 4) * (x - 2)) →
      (x - 2) ^ 2 / 4 ^ 2 - (y - (-1)) ^ 2 / 3 ^ 2 ≠ 1 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, (asimptoti 2 (-1) 4 3 (by norm_num)).2⟩
  rw [show (4:ℝ) ^ 2 + 3 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Razlaga 4: graf kvadratne funkcije y = x² − 4x + 7 je parabola (x − 2)² = y − 3 s temenom (2, 3).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kvadratna-funkcija
besedilo: »To je graf kvadratne funkcije: iz $y = x^2 - 4x + 7$ dobiš $(x - 2)^2 = y - 3$, teme $(2, 3)$.« -/
theorem kvadratna_funkcija (x y : ℝ) : y = x ^ 2 - 4 * x + 7 ↔ (x - 2) ^ 2 = y - 3 := ⟨fun h => by linear_combination -h, fun h => by linear_combination -h⟩

/-! ## Razlaga 5: presečišča elipse in premice -/
/-- Razlaga 5, primer: množenje s 100, vstavitev y = x/2 + 1 in ureditev do x² + 2x − 48 = 0.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#presecisci-koraki
besedilo: »Enačbo elipse pomnožimo s $100$: $x^2 + 4y^2 = 100$. Vstavimo $y$: $x^2 + 4\left(\frac14 x^2 + x + 1\right) = 100$, torej $2x^2 + 4x - 96 = 0$ oziroma $x^2 + 2x - 48 = 0$.« -/
theorem presecisci_koraki (x y : ℝ) : (x ^ 2 / 100 + y ^ 2 / 25 = 1 ↔ x ^ 2 + 4 * y ^ 2 = 100) ∧
    (x ^ 2 + 4 * (1 / 2 * x + 1) ^ 2 = 100 ↔ x ^ 2 + 4 * (1 / 4 * x ^ 2 + x + 1) = 100) ∧
    (x ^ 2 + 4 * (1 / 4 * x ^ 2 + x + 1) = 100 ↔ 2 * x ^ 2 + 4 * x - 96 = 0) ∧ (2 * x ^ 2 + 4 * x - 96 = 0 ↔ x ^ 2 + 2 * x - 48 = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> constructor <;> intro h
  exacts [by linear_combination 100 * h, by linear_combination h / 100, by linear_combination h, by linear_combination h, by linear_combination h,
    by linear_combination h, by linear_combination h / 2, by linear_combination 2 * h]
/-- Razlaga 5, primer: elipsa x²/100 + y²/25 = 1 in premica y = x/2 + 1 se sekata natanko v P₁(6, 4) in P₂(−8, −3); vmesni koraki: x² + 4y² = 100, x² + 4(x²/4 + x +
1) = 100, 2x² + 4x − 96 = 0, x² + 2x − 48 = 0, D = 4 + 192 = 196 = 14², x = (−2 ± 14)/2.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#presecisci-primer
besedilo: »Presečišči sta $P_1(6, 4)$ in $P_2(-8, -3)$.« -/
theorem presecisci_primer (x y : ℝ) : (x ^ 2 / 100 + y ^ 2 / 25 = 1 ∧ y = 1 / 2 * x + 1) ↔ (x = 6 ∧ y = 4) ∨ (x = -8 ∧ y = -3) := by
  constructor
  · rintro ⟨h, rfl⟩; rcases (kvadratna x 6 (-8) 2 (-48) (by norm_num) (by norm_num)).1 (by linear_combination 50 * h) with rfl | rfl <;> norm_num
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Razlaga 5: diskriminanta 2² + 4·48 = 196 = 14²; preizkus 36/100 + 16/25 = 0,36 + 0,64 = 1 in (−8)²/100 + (−3)²/25 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#presecisci-preizkus
besedilo: »Diskriminanta je $4 + 192 = 196 = 14^2$, zato $x = \frac{-2 \pm 14}{2}$: $x = 6$ ali $x = -8$. Ordinati dobimo iz enačbe premice, $y = 4$ in $y = -3$. Presečišči sta $P_1(6, 4)$ in $P_2(-8, -3)$. Preizkus za $P_1$: $\frac{36}{100} + \frac{16}{25} = 0{,}36 + 0{,}64 = 1$.« -/
theorem presecisci_preizkus : (2:ℝ) ^ 2 + 4 * 48 = 196 ∧ (196:ℝ) = 14 ^ 2 ∧
    (36:ℝ) / 100 + 16 / 25 = 0.36 + 0.64 ∧ (0.36:ℝ) + 0.64 = 1 ∧ (-8:ℝ) ^ 2 / 100 + (-3) ^ 2 / 25 = 1 := by norm_num

/-! ## Rešeni primeri -/
/-- Primer 1, koraki 1–4: 4x² + 9y² − 16x + 54y + 61 = 0 ↔ 4(x² − 4x) + 9(y² + 6y) = −61 ↔ 4(x − 2)² − 16 + 9(y + 3)² − 81 = −61 ↔ 4(x − 2)² + 9(y + 3)² = 36 ↔ (x −
2)²/9 + (y + 3)²/4 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer1
besedilo: »Člene z isto spremenljivko združimo in izpostavimo koeficienta: $4(x^2 - 4x) + 9(y^2 + 6y) = -61$. 2. Dopolnimo do popolnih kvadratov. Dodano odštejemo, pomnoženo s koeficientom pred oklepajem: $4(x - 2)^2 - 16 + 9(y + 3)^2 - 81 = -61$. 3. Konstante prenesemo na desno: $-61 + 16 + 81 = 36$, torej $4(x - 2)^2 + 9(y + 3)^2 = 36$. 4. Delimo s $36$, da je na desni $1$: $\frac{(x - 2)^2}{9} + \frac{(y + 3)^2}{4} = 1$.« -/
theorem primer1 (x y : ℝ) :
    4 * x ^ 2 + 9 * y ^ 2 - 16 * x + 54 * y + 61 = 0 ↔ (x - 2) ^ 2 / 9 + (y + 3) ^ 2 / 4 = 1 := ⟨fun h => by linear_combination h / 36, fun h => by linear_combination 36 * h⟩
/-- Primer 1, korak 1: združeni členi z izpostavljenima koeficientoma.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer1-korak1
besedilo: »Člene z isto spremenljivko združimo in izpostavimo koeficienta: $4(x^2 - 4x) + 9(y^2 + 6y) = -61$.« -/
theorem primer1_korak1 (x y : ℝ) : 4 * x ^ 2 + 9 * y ^ 2 - 16 * x + 54 * y + 61 = 0 ↔ 4 * (x ^ 2 - 4 * x) + 9 * (y ^ 2 + 6 * y) = -61 := by
  constructor <;> intro h <;> linear_combination h
/-- Primer 1, korak 2: dopolnitev do kvadratov; dodano (4 in 9) odštejemo, pomnoženo s koeficientom.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer1-korak2
besedilo: »Dopolnimo do popolnih kvadratov. Dodano odštejemo, pomnoženo s koeficientom pred oklepajem: $4(x - 2)^2 - 16 + 9(y + 3)^2 - 81 = -61$.« -/
theorem primer1_korak2 (x y : ℝ) : 4 * (x ^ 2 - 4 * x) = 4 * (x - 2) ^ 2 - 4 * 4 ∧ 9 * (y ^ 2 + 6 * y) = 9 * (y + 3) ^ 2 - 9 * 9 ∧
    (4 * (x ^ 2 - 4 * x) + 9 * (y ^ 2 + 6 * y) = -61 ↔ 4 * (x - 2) ^ 2 - 16 + 9 * (y + 3) ^ 2 - 81 = -61) := by
  refine ⟨by ring, by ring, ?_⟩; constructor <;> intro h <;> linear_combination h
/-- Primer 1, korak 4: deljenje s 36.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer1-korak4
besedilo: »Delimo s $36$, da je na desni $1$: $\frac{(x - 2)^2}{9} + \frac{(y + 3)^2}{4} = 1$.« -/
theorem primer1_korak4 (x y : ℝ) : 4 * (x - 2) ^ 2 + 9 * (y + 3) ^ 2 = 36 ↔ (x - 2) ^ 2 / 9 + (y + 3) ^ 2 / 4 = 1 :=
  ⟨fun h => by linear_combination h / 36, fun h => by linear_combination 36 * h⟩
/-- Primer 1, korak 5: krivulja je elipsa s S(2, −3), a = 3, b = 2; e = √5 ≈ 2,24 je oddaljenost gorišč (2 ∓ √5, −3) od S (vsota razdalj do njiju je 2a).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer1-korak5
besedilo: »Središče je $S(2, -3)$, $a = 3$, $b = 2$. Ekscentričnost $e = \sqrt{9 - 4} = \sqrt5 \approx 2{,}24$.« -/
theorem primer1_korak5 : (∀ x y : ℝ, 4 * x ^ 2 + 9 * y ^ 2 - 16 * x + 54 * y + 61 = 0 ↔ Elipsa 2 (-3) 3 2 x y) ∧
    (∀ x y : ℝ, Elipsa 2 (-3) 3 2 x y ↔ raz x y (2 - √5) (-3) + raz x y (2 + √5) (-3) = 2 * 3) ∧ √((9:ℝ) - 4) = √5 ∧ |√(5:ℝ) - 2.24| < 0.005 := by
  refine ⟨fun x y => ?_, fun x y => el_raz (by norm_num) (by norm_num) (by positivity) (by norm_num), by norm_num, ?_⟩
  · exact ⟨fun h => by unfold Elipsa; linear_combination h / 36, fun h => by unfold Elipsa at h; linear_combination 36 * h⟩
  · rw [abs_lt]; constructor
    · linarith [(Real.lt_sqrt (by norm_num)).2 (by norm_num : (2.2355:ℝ) ^ 2 < 5)]
    · linarith [(Real.sqrt_lt' (by norm_num)).2 (by norm_num : (5:ℝ) < 2.2445 ^ 2)]
/-- Primer 1, formula: x² − 4x = (x − 2)² − 4.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer1-formula
besedilo: »$x^2 - 4x = (x - 2)^2 - 4$« -/
theorem primer1_formula (x : ℝ) : x ^ 2 - 4 * x = (x - 2) ^ 2 - 4 := by ring
/-- Primer 1, koraka 5–6: S(2, −3), a = 3, b = 2, e = √(9 − 4) = √5 ≈ 2,24 (2,235 < √5 < 2,245); gorišči sta F₁,₂(2 ∓ √5, −3): točka leži na elipsi natanko tedaj, ko
je vsota razdalj do njiju 2·3 = 6.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer1-gorisci
besedilo: »Središče je $S(2, -3)$, $a = 3$, $b = 2$. Ekscentričnost $e = \sqrt{9 - 4} = \sqrt5 \approx 2{,}24$. 6. Odgovor: to je polna elipsa s prve slike. Središče $S(2, -3)$, polosi $3$ in $2$, gorišči $F_{1,2}(2 \pm \sqrt5, -3)$.« -/
theorem primer1_gorisci (x y : ℝ) : √((9:ℝ) - 4) = √5 ∧ (2.235 : ℝ) < √5 ∧ √5 < (2.245 : ℝ) ∧ ((x - 2) ^ 2 / 9 + (y + 3) ^ 2 / 4 = 1 ↔
      √((x - (2 - √5)) ^ 2 + (y + 3) ^ 2) + √((x - (2 + √5)) ^ 2 + (y + 3) ^ 2) = 6) := by
  refine ⟨by norm_num, (Real.lt_sqrt (by norm_num)).2 (by norm_num),
    (Real.sqrt_lt' (by norm_num)).2 (by norm_num), ?_⟩
  have h := gorisci_elipse 2 (-3) 3 2 x y (by norm_num) (by norm_num) (by norm_num)
  norm_num at h ⊢; exact h
/-- Primer 2, korak 1: y² − 4y − 8x + 28 = 0 ↔ (y − 2)² = 8x − 24 ↔ (y − 2)² = 8(x − 3) (y² − 4y = (y − 2)² − 4).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer2-enacba
besedilo: »Dopolnimo: $y^2 - 4y = (y - 2)^2 - 4$, torej $(y - 2)^2 = 8x - 24 = 8(x - 3)$.« -/
theorem primer2_enacba (x y : ℝ) : y ^ 2 - 4 * y - 8 * x + 28 = 0 ↔ (y - 2) ^ 2 = 8 * (x - 3) := by constructor <;> intro h <;> linear_combination h
/-- Primer 2, korak 2: 2p = 8 da p = 4; teme T(3, 2), gorišče F(3 + 4/2, 2) = (5, 2), vodnica x = 3 − 4/2 = 1; vsaka točka krivulje je od F enako oddaljena kot od
vodnice.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer2-gorisce
besedilo: »Teme je $T(3, 2)$, $2p = 8$, zato $p = 4$. Gorišče $F(5, 2)$, vodnica $x = 1$.« -/
theorem primer2_gorisce (x y : ℝ) (h : (y - 2) ^ 2 = 8 * (x - 3)) : (∀ p : ℝ, 2 * p = 8 ↔ p = 4) ∧ (3:ℝ) + 4 / 2 = 5 ∧ (3:ℝ) - 4 / 2 = 1 ∧
    √((x - 5) ^ 2 + (y - 2) ^ 2) = |x - 1| := by
  refine ⟨fun p => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, ?_⟩
  have := gorisce_vodnica_parabole 3 2 4 x y (by linear_combination h)
  norm_num at this; exact this
example := primer2_gorisce 5 6 (by norm_num)
/-- Primer 2, korak 3: iz (6 − 2)² = 8(x₁ − 3) oziroma 16 = 8(x₁ − 3) sledi x₁ = 5 (edina rešitev).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer2-t1
besedilo: »iz $(6 - 2)^2 = 8(x_1 - 3)$ sledi $16 = 8(x_1 - 3)$ in $x_1 = 5$.« -/
theorem primer2_T1 (x₁ : ℝ) : (6 - 2) ^ 2 = 8 * (x₁ - 3) ↔ x₁ = 5 :=
  calc (6 - 2) ^ 2 = 8 * (x₁ - 3) ↔ 16 = 8 * (x₁ - 3) := by norm_num
    _ ↔ x₁ = 5 := ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩
/-- Primer 2, korak 4: tangenta (6 − 2)(y − 2) = 4((x − 3) + (5 − 3)) ↔ 4(y − 2) = 4(x − 1) ↔ y = x + 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer2-tangenta
besedilo: »Tangenta: $(6 - 2)(y - 2) = 4\big((x - 3) + (5 - 3)\big)$, torej $4(y - 2) = 4(x - 1)$ in $y = x + 1$.« -/
theorem primer2_tangenta (x y : ℝ) : (6 - 2) * (y - 2) = 4 * ((x - 3) + (5 - 3)) ↔ y = x + 1 :=
  calc (6 - 2) * (y - 2) = 4 * ((x - 3) + (5 - 3)) ↔ 4 * (y - 2) = 4 * (x - 1) :=
        ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
    _ ↔ y = x + 1 := ⟨fun h => by linear_combination h / 4, fun h => by linear_combination 4 * h⟩
/-- Primer 2, korak 5 (preizkus): z y = x + 1 dobimo (x − 1)² = 8(x − 3), torej x² − 10x + 25 = 0 z D = 100 − 100 = 0 in dvojno rešitvijo x = 5; premica se krivulje
dotakne le v T₁(5, 6).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer2-preizkus
besedilo: »Preizkus z diskriminanto: vstavimo $y = x + 1$ in dobimo $(x - 1)^2 = 8(x - 3)$ oziroma $x^2 - 10x + 25 = 0$. Diskriminanta je $100 - 100 = 0$, dvojna rešitev $x = 5$.« -/
theorem primer2_preizkus : (∀ x : ℝ, (x + 1 - 2) ^ 2 - 8 * (x - 3) = (x - 5) ^ 2) ∧
    (∀ x : ℝ, (x - 1) ^ 2 = 8 * (x - 3) ↔ x ^ 2 - 10 * x + 25 = 0) ∧ (-10:ℝ) ^ 2 - 4 * 25 = 0 ∧ (∀ x : ℝ, x ^ 2 - 10 * x + 25 = 0 ↔ x = 5) ∧
    ∀ x y : ℝ, (y ^ 2 - 4 * y - 8 * x + 28 = 0 ∧ y = x + 1) ↔ (x = 5 ∧ y = 6) := by
  refine ⟨fun x => by ring, fun x => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, by norm_num, fun x => ?_, fun x y => ⟨?_, ?_⟩⟩
  · have := kvadratna x 5 5 (-10) 25 (by norm_num) (by norm_num); rwa [or_self, neg_mul, ← sub_eq_add_neg] at this
  · rintro ⟨h, rfl⟩; (obtain rfl : x = 5 := by nlinarith [sq_nonneg (x - 5)]); norm_num
  · rintro ⟨rfl, rfl⟩; norm_num
/-- Primer 2, odgovor: krivulja je parabola s temenom (3, 2) in p = 4, množica točk, enako oddaljenih od F(5, 2) in premice x = 1; premica y = x + 1 se je dotika v
(5, 6).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer2-odgovor
besedilo: »Odgovor: teme $T(3, 2)$, gorišče $F(5, 2)$, vodnica $x = 1$, tangenta v $T_1(5, 6)$ je $y = x + 1$.« -/
theorem primer2_odgovor : (∀ x y : ℝ, y ^ 2 - 4 * y - 8 * x + 28 = 0 ↔ Parabola 3 2 4 x y) ∧ (∀ x y : ℝ, y ^ 2 - 4 * y - 8 * x + 28 = 0 ↔ raz x y 5 2 = |x - 1|) ∧
    Dotik (fun x y => y ^ 2 - 4 * y - 8 * x + 28) 1 1 5 6 := by
  refine ⟨fun x y => ?_, fun x y => ?_, by norm_num, 1, one_ne_zero, fun x => by ring⟩
  · unfold Parabola; constructor <;> intro h <;> linear_combination h
  · rw [raz, ← Real.sqrt_sq_eq_abs, Real.sqrt_inj (by positivity) (by positivity)]
    constructor <;> intro h <;> linear_combination h
/-- Primer 3: elipsa iz uvoda (središče (12, 8), polosi 6 in 4) ima to enačbo.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-vodnjak
besedilo: »Vodnjak iz uvoda ima enačbo $\frac{(x - 12)^2}{36} + \frac{(y - 8)^2}{16} = 1$ (enota je meter).« -/
theorem primer3_vodnjak (x y : ℝ) : Elipsa 12 8 6 4 x y ↔ (x - 12) ^ 2 / 36 + (y - 8) ^ 2 / 16 = 1 := by norm_num [Elipsa]
/-- Primer 3, formula: vstavitev y = x/2 + n da kvadratno enačbo za x; ena sama rešitev je natanko pri D = 0, to je pri n = −3 ali n = 7.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-pogoj
besedilo: »$\frac{(x - 12)^2}{36} + \frac{(y - 8)^2}{16} = 1$, $y = \frac12 x + n$; tangenta, ko je $D = 0$« -/
theorem primer3_pogoj (n : ℝ) : (∀ x : ℝ, (x - 12) ^ 2 / 36 + (1 / 2 * x + n - 8) ^ 2 / 16 = 1 ↔ 25 * x ^ 2 + (36 * n - 672) * x + (36 * (n - 8) ^ 2 + 1728) = 0) ∧
    ((∃! x : ℝ, (x - 12) ^ 2 / 36 + (1 / 2 * x + n - 8) ^ 2 / 16 = 1) ↔ (36 * n - 672) ^ 2 - 4 * 25 * (36 * (n - 8) ^ 2 + 1728) = 0) ∧
    ((36 * n - 672) ^ 2 - 4 * 25 * (36 * (n - 8) ^ 2 + 1728) = 0 ↔ n = -3 ∨ n = 7) := by
  have key : ∀ x : ℝ, (x - 12) ^ 2 / 36 + (1 / 2 * x + n - 8) ^ 2 / 16 = 1 ↔ 25 * x ^ 2 + (36 * n - 672) * x + (36 * (n - 8) ^ 2 + 1728) = 0 :=
    fun x => ⟨fun h => by linear_combination 576 * h, fun h => by linear_combination h / 576⟩
  refine ⟨key, by rw [existsUnique_congr key, edina_iff (by norm_num)], ?_⟩
  rw [← kvadratna n (-3) 7 (-4) (-21) (by norm_num) (by norm_num)]
  exact ⟨fun h => by linear_combination h / (-2304), fun h => by linear_combination (-2304) * h⟩
/-- Primer 3, korak 1: s premikom u = x − 12, v = y − 8 postane premica y = x/2 + n premica v = u/2 + m z m = n − 2, saj je y − 8 = (u + 12)/2 + n − 8.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-premik
besedilo: »Premica postane $v = \frac12 u + m$ z $m = n - 2$, saj je $y - 8 = \frac12(u + 12) + n - 8$.« -/
theorem primer3_premik (x y n : ℝ) : y = 1 / 2 * x + n ↔ y - 8 = 1 / 2 * (x - 12) + (n - 2) := ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
/-- Primer 3, korak 2: u²/36 + (u/2 + m)²/16 = 1 ↔ 4u² + 9(u/2 + m)² = 144 ↔ 25u² + 36mu + 36m² − 576 = 0.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-vstavitev
besedilo: »Vstavimo $v$ v elipso in pomnožimo s $144$: $4u^2 + 9\left(\frac12 u + m\right)^2 = 144$. Po množenju s $4$ in urejanju: $25u^2 + 36mu + 36m^2 - 576 = 0$.« -/
theorem primer3_vstavitev (u m : ℝ) : u ^ 2 / 36 + (1 / 2 * u + m) ^ 2 / 16 = 1 ↔ 25 * u ^ 2 + 36 * m * u + 36 * m ^ 2 - 576 = 0 :=
  calc u ^ 2 / 36 + (1 / 2 * u + m) ^ 2 / 16 = 1 ↔ 4 * u ^ 2 + 9 * (1 / 2 * u + m) ^ 2 = 144 :=
        ⟨fun h => by linear_combination 144 * h, fun h => by linear_combination h / 144⟩
    _ ↔ 25 * u ^ 2 + 36 * m * u + 36 * m ^ 2 - 576 = 0 :=
        ⟨fun h => by linear_combination 4 * h, fun h => by linear_combination h / 4⟩
/-- Primer 3, korak 3: D = (36m)² − 4·25·(36m² − 576) = 57600 − 2304m² in D = 0 ↔ m² = 25 ↔ m = 5 ∨ m = −5; to sta natanko vrednosti m, pri katerih ima premica z
elipso eno samo skupno točko.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-diskriminanta
besedilo: »Diskriminanta: $D = (36m)^2 - 4 \cdot 25 \cdot (36m^2 - 576) = 57600 - 2304m^2$. Iz $D = 0$ sledi $m^2 = 25$, torej $m = 5$ ali $m = -5$.« -/
theorem primer3_diskriminanta : (∀ m : ℝ, (36 * m) ^ 2 - 4 * 25 * (36 * m ^ 2 - 576) = 57600 - 2304 * m ^ 2) ∧ (∀ m : ℝ, 57600 - 2304 * m ^ 2 = 0 ↔ m = 5 ∨ m = -5) ∧
    ∀ m : ℝ, (∃! u : ℝ, u ^ 2 / 6 ^ 2 + (1 / 2 * u + m) ^ 2 / 4 ^ 2 = 1) ↔ m = 5 ∨ m = -5 := by
  have hm : ∀ m : ℝ, m ^ 2 = 25 ↔ m = 5 ∨ m = -5 := fun m => by rw [show (25:ℝ) = 5 ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]
  refine ⟨fun m => by ring, fun m => ?_, fun m => ?_⟩
  · rw [← hm]
    exact ⟨fun h => by linear_combination (-1 / 2304) * h, fun h => by linear_combination (-2304) * h⟩
  · rw [pogoj_tangentnosti_elipse 6 4 (1 / 2) m (by norm_num) (by norm_num), ← hm]
    constructor <;> intro h <;> linear_combination -h
/-- Primer 3, koraka 4–5: pri m = −5 je n = m + 2 = −3 (pri m = 5 bi bil n = 7); dvojna rešitev u = −36m/(2·25) = 180/50 = 3,6, v = 3,6/2 − 5 = −3,2, nazaj x = 15,6,
y = 4,8; preizkus 3,6²/36 + 3,2²/16 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-dotikalisce
besedilo: »Pot pod vodnjakom ima manjši odsek: $m = -5$, zato je $n = m + 2 = -3$. (Pri $m = 5$ bi bila pot nad vodnjakom.) 5. Dvojna rešitev: $u = \frac{-36m}{2 \cdot 25} = \frac{180}{50} = 3{,}6$ in $v = \frac12 \cdot 3{,}6 - 5 = -3{,}2$. Nazaj: $x = 15{,}6$, $y = 4{,}8$.« -/
theorem primer3_dotikalisce : (-5:ℝ) + 2 = -3 ∧ (5:ℝ) + 2 = 7 ∧ -36 * (-5:ℝ) / (2 * 25) = 180 / 50 ∧ (180:ℝ) / 50 = 3.6 ∧
    1 / 2 * (3.6:ℝ) - 5 = -3.2 ∧ (3.6:ℝ) + 12 = 15.6 ∧ (-3.2:ℝ) + 8 = 4.8 ∧ (3.6:ℝ) ^ 2 / 36 + 3.2 ^ 2 / 16 = 1 := by norm_num
/-- Primer 3, odgovor: pot y = x/2 − 3 ima z vodnjakom (x − 12)²/36 + (y − 8)²/16 = 1 edino skupno točko (15,6; 4,8), ki leži južno od središča (4,8 < 8); druga
tangenta y = x/2 + 7 se dotakne v (8,4; 11,2) severno od središča.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-odgovor
besedilo: »Odgovor: pot ima enačbo $y = \frac12 x - 3$ in se vodnjaka dotakne v točki $(15{,}6; 4{,}8)$.« -/
theorem primer3_odgovor : (∀ x y : ℝ, ((x - 12) ^ 2 / 36 + (y - 8) ^ 2 / 16 = 1 ∧ y = 1 / 2 * x - 3) ↔ (x = 15.6 ∧ y = 4.8)) ∧
    (∀ x y : ℝ, ((x - 12) ^ 2 / 36 + (y - 8) ^ 2 / 16 = 1 ∧ y = 1 / 2 * x + 7) ↔ (x = 8.4 ∧ y = 11.2)) ∧ (4.8:ℝ) < 8 ∧ (8:ℝ) < 11.2 := by
  refine ⟨fun x y => ⟨?_, by rintro ⟨rfl, rfl⟩; norm_num⟩, fun x y => ⟨?_, by rintro ⟨rfl, rfl⟩; norm_num⟩, by norm_num, by norm_num⟩ <;> rintro ⟨h, rfl⟩
  · (obtain rfl : x = 15.6 := by nlinarith [sq_nonneg (x - 15.6)]); norm_num
  · (obtain rfl : x = 8.4 := by nlinarith [sq_nonneg (x - 8.4)]); norm_num
/-- Primer 3, korak 4: vsaka točka vodnjaka je na ali nad premico z m = −5 (n = −3) in na ali pod premico z m = 5 (n = 7).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-lega
besedilo: »Pot pod vodnjakom ima manjši odsek: $m = -5$, zato je $n = m + 2 = -3$. (Pri $m = 5$ bi bila pot nad vodnjakom.)« -/
theorem primer3_lega (x y : ℝ) (h : Elipsa 12 8 6 4 x y) : (-5:ℝ) + 2 = -3 ∧ (5:ℝ) + 2 = 7 ∧ 1 / 2 * x - 3 ≤ y ∧ y ≤ 1 / 2 * x + 7 := by
  have hs : (y - 8 - 1 / 2 * (x - 12)) ^ 2 ≤ 5 ^ 2 := by
    have : (5:ℝ) ^ 2 - (y - 8 - 1 / 2 * (x - 12)) ^ 2 = (8 * (x - 12) + 9 * (y - 8)) ^ 2 / 144 := by linear_combination (-25) * h
    nlinarith [sq_nonneg (8 * (x - 12) + 9 * (y - 8))]
  obtain ⟨h1, h2⟩ := abs_le.1 (abs_le_of_sq_le_sq hs (by norm_num))
  exact ⟨by norm_num, by norm_num, by linarith, by linarith⟩
example := primer3_lega 18 8 (by norm_num [Elipsa])
/-- Primer 3, korak 5: pri m = −5 je enačba 25(u − 3,6)² = 0; z u = 3,6 dobimo v = −3,2, x = 15,6 in y = 4,8, kjer se pot dotika vodnjaka.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer3-dvojna
besedilo: »Dvojna rešitev: $u = \frac{-36m}{2 \cdot 25} = \frac{180}{50} = 3{,}6$ in $v = \frac12 \cdot 3{,}6 - 5 = -3{,}2$. Nazaj: $x = 15{,}6$, $y = 4{,}8$.« -/
theorem primer3_dvojna : (∀ u : ℝ, 25 * u ^ 2 + 36 * (-5) * u + 36 * (-5) ^ 2 - 576 = 0 ↔ u = 3.6) ∧ -36 * (-5:ℝ) / (2 * 25) = 180 / 50 ∧
    (180:ℝ) / 50 = 3.6 ∧ 1 / 2 * (3.6:ℝ) - 5 = -3.2 ∧ (12:ℝ) + 3.6 = 15.6 ∧ (8:ℝ) + -3.2 = 4.8 ∧
    Dotik (fun x y => (x - 12) ^ 2 / 36 + (y - 8) ^ 2 / 16 - 1) (1 / 2) (-3) 15.6 4.8 := by
  refine ⟨fun u => ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, 25 / 576, by norm_num, fun x => by ring⟩
  rw [show 25 * u ^ 2 + 36 * (-5) * u + 36 * (-5) ^ 2 - 576 = 25 * (u - 3.6) ^ 2 by ring]; simp [sub_eq_zero]
/-- Primer 4: T₁(3,8; −1,4) zadošča enačbi elipse in splošni obliki iz Primera 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer4-lega
besedilo: »Točka $T_1(3{,}8; -1{,}4)$ leži na elipsi iz Primera 1, $\frac{(x - 2)^2}{9} + \frac{(y + 3)^2}{4} = 1$.« -/
theorem primer4_lega : ((3.8:ℝ) - 2) ^ 2 / 9 + ((-1.4:ℝ) + 3) ^ 2 / 4 = 1 ∧ 4 * (3.8:ℝ) ^ 2 + 9 * (-1.4) ^ 2 - 16 * 3.8 + 54 * (-1.4) + 61 = 0 := by norm_num
/-- Primer 4, korak 1: T₁(3,8; −1,4) leži na elipsi: x₁ − x₀ = 1,8, y₁ − y₀ = 1,6 in 1,8²/9 + 1,6²/4 = 0,36 + 0,64 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer4-t1
besedilo: »Preizkus, da $T_1$ leži na elipsi: $\frac{1{,}8^2}{9} + \frac{1{,}6^2}{4} = 0{,}36 + 0{,}64 = 1$.« -/
theorem primer4_T1 : (3.8:ℝ) - 2 = 1.8 ∧ (-1.4:ℝ) - (-3) = 1.6 ∧ (1.8:ℝ) ^ 2 / 9 + 1.6 ^ 2 / 4 = 0.36 + 0.64 ∧ (0.36:ℝ) + 0.64 = 1 := by norm_num
/-- Primer 4, koraka 2–3 in Premisli: 1,8(x − 2)/9 + 1,6(y + 3)/4 = 1 ↔ 0,2(x − 2) + 0,4(y + 3) = 1 ↔ 0,2x − 0,4 + 0,4y + 1,2 = 1 ↔ 0,2x + 0,4y = 0,2 ↔ x + 2y = 1;
preizkus 3,8 + 2·(−1,4) = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer4-tangenta
besedilo: »$0{,}2x - 0{,}4 + 0{,}4y + 1{,}2 = 1$, torej $0{,}2x + 0{,}4y = 0{,}2$ in po množenju s $5$: $x + 2y = 1$. Preizkus: $3{,}8 + 2 \cdot (-1{,}4) = 1$, točka $T_1$ leži na tangenti.« -/
theorem primer4_tangenta (x y : ℝ) : (1.8 * (x - 2) / 9 + 1.6 * (y + 3) / 4 = 1 ↔ x + 2 * y = 1) ∧ (3.8:ℝ) + 2 * (-1.4) = 1 := by
  refine ⟨?_, by norm_num⟩
  calc 1.8 * (x - 2) / 9 + 1.6 * (y + 3) / 4 = 1 ↔ 0.2 * (x - 2) + 0.4 * (y + 3) = 1 := by
        constructor <;> intro h <;> linear_combination h
    _ ↔ 0.2 * x - 0.4 + 0.4 * y + 1.2 = 1 := by constructor <;> intro h <;> linear_combination h
    _ ↔ 0.2 * x + 0.4 * y = 0.2 := by constructor <;> intro h <;> linear_combination h
    _ ↔ x + 2 * y = 1 := ⟨fun h => by linear_combination 5 * h, fun h => by linear_combination h / 5⟩
/-- Primer 4: premica x + 2y = 1 ima z elipso (x − 2)²/9 + (y + 3)²/4 = 1 edino skupno točko T₁(3,8; −1,4) (je tangenta po pravilu iz Razlage 6).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#primer4-edina
besedilo: »Preizkus: $3{,}8 + 2 \cdot (-1{,}4) = 1$, točka $T_1$ leži na tangenti.« -/
theorem primer4_edina (x y : ℝ) : ((x - 2) ^ 2 / 9 + (y + 3) ^ 2 / 4 = 1 ∧ x + 2 * y = 1) ↔ (x = 3.8 ∧ y = -1.4) := by
  constructor
  · rintro ⟨h, hl⟩
    exact (tangenta_elipse 2 (-3) 3 2 3.8 (-1.4) (by norm_num) (by norm_num) (by norm_num)).2.2 x y
      (by linear_combination h) (by linear_combination hl / 5)
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Pogoste napake -/
/-- Pogoste napake: elipsa z (x + 2)² ima x₀ = −2; z x₀ = 2 dobimo drugo krivuljo (točka (−2 − a, y₀) je le na prvi).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#napaka-predznak
besedilo: »Kdor v $(x + 2)^2$ prebere $x_0 = 2$, nariše elipso na napačni strani. Zapiši $x + 2 = x - (-2)$: središče ima $x_0 = -2$.« -/
theorem napaka_predznak (y₀ a b : ℝ) (ha : 0 < a) : (∀ x : ℝ, x + 2 = x - (-2)) ∧ (∀ x y, (x + 2) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 ↔ Elipsa (-2) y₀ a b x y) ∧
    (-2 - a + 2) ^ 2 / a ^ 2 + (y₀ - y₀) ^ 2 / b ^ 2 = 1 ∧ ¬ Elipsa 2 y₀ a b (-2 - a) y₀ := by
  refine ⟨fun x => by ring, fun x y => by simp [Elipsa], by field_simp; ring, fun h => ?_⟩
  rw [Elipsa, sub_self, zero_pow two_ne_zero, zero_div, add_zero, div_eq_one_iff_eq (by positivity)] at h
  nlinarith
example := napaka_predznak (-3) 3 2 (by norm_num)
/-- Pogoste napake: 4(y² + 2y) se od 4(y + 1)² − 1 razlikuje pri vsakem y, ker 4(y + 1)² doda 4; pravilno je 4(y + 1)² − 4.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#napaka-koeficient
besedilo: »Zapis $4(y^2 + 2y) = 4(y + 1)^2 - 1$ je napačen, ker $4(y + 1)^2$ doda $4 \cdot 1 = 4$. Odšteti moraš $4$.« -/
theorem napaka_koeficient (y : ℝ) : 4 * (y ^ 2 + 2 * y) ≠ 4 * (y + 1) ^ 2 - 1 ∧ 4 * (y + 1) ^ 2 = 4 * (y ^ 2 + 2 * y) + 4 * 1 ∧
    4 * (y ^ 2 + 2 * y) = 4 * (y + 1) ^ 2 - 4 := ⟨fun h => by nlinarith, by ring, by ring⟩
/-- Pogoste napake: x + 2 = x − (−2) (središče ima x₀ = −2); zapis 4(y² + 2y) = 4(y + 1)² − 1 ni pravilen (npr. pri y = 0), pravilno je 4(y² + 2y) = 4(y + 1)² − 4.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#napake-predznak-koeficient
besedilo: »Zapiši $x + 2 = x - (-2)$: središče ima $x_0 = -2$. - **Pozabljen koeficient pri dopolnjevanju.** Zapis $4(y^2 + 2y) = 4(y + 1)^2 - 1$ je napačen, ker $4(y + 1)^2$ doda $4 \cdot 1 = 4$. Odšteti moraš $4$.« -/
theorem napake_predznak_koeficient : (∀ x : ℝ, x + 2 = x - (-2)) ∧ ¬ (∀ y : ℝ, 4 * (y ^ 2 + 2 * y) = 4 * (y + 1) ^ 2 - 1) ∧
    ∀ y : ℝ, 4 * (y ^ 2 + 2 * y) = 4 * (y + 1) ^ 2 - 4 := by refine ⟨fun x => by ring, fun h => by have := h 0; norm_num at this, fun y => by ring⟩
/-- Pogoste napake (polosi pred deljenjem): enačba 4(x − 2)² + 9(y + 3)² = 36 ni elipsa s polosema 2 in 3: točka (5, −3) ji zadošča, (x − 2)²/2² + (y + 3)²/3² = 1 pa
ne; pač pa zadošča (x − 2)²/9 + (y + 3)²/4 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#napake-polosi
besedilo: »Iz $4(x - 2)^2 + 9(y + 3)^2 = 36$ ne moreš prebrati $a = 2$ in $b = 3$. Najprej deli, da je na desni $1$; šele imenovalca $9$ in $4$ dasta $a = 3$, $b = 2$.« -/
theorem napake_polosi : 4 * ((5:ℝ) - 2) ^ 2 + 9 * ((-3:ℝ) + 3) ^ 2 = 36 ∧ ((5:ℝ) - 2) ^ 2 / 2 ^ 2 + ((-3:ℝ) + 3) ^ 2 / 3 ^ 2 ≠ 1 ∧
    ((5:ℝ) - 2) ^ 2 / 9 + ((-3:ℝ) + 3) ^ 2 / 4 = 1 := by norm_num
/-- Pogoste napake (gorišča brez premika), elipsa iz Primera 1 s središčem (2, −3): točki (∓√5, 0) nista njeni gorišči, saj je za njeno teme (5, −3) vsota razdalj do
njiju večja od 6; gorišči sta (2 ∓ √5, −3): na elipsi so natanko točke z vsoto razdalj do njiju 6 (splošno za x₀, y₀ je `gorisci_elipse`).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#napake-gorisca
besedilo: »Gorišči premaknjene elipse nista $(\pm e, 0)$, ampak $(x_0 \pm e, y_0)$.« -/
theorem napake_gorisca : 6 < √((5 - (-√5)) ^ 2 + ((-3:ℝ) - 0) ^ 2) + √((5 - √5) ^ 2 + ((-3:ℝ) - 0) ^ 2) ∧
    ∀ x y : ℝ, Elipsa 2 (-3) 3 2 x y ↔ raz x y (2 - √5) (-3) + raz x y (2 + √5) (-3) = 6 := by
  refine ⟨?_, fun x y => by rw [primer1_korak5.2.1 x y]; norm_num⟩
  have h5 : (2:ℝ) < √5 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h1 : 6 < √((5 - (-√5)) ^ 2 + ((-3:ℝ) - 0) ^ 2) :=
    (Real.lt_sqrt (by norm_num)).2 (by nlinarith)
  linarith [Real.sqrt_nonneg ((5 - √5) ^ 2 + ((-3:ℝ) - 0) ^ 2)]
/-- Pogoste napake (pravilo za točko zunaj): točka (2, 1) leži zunaj elipse x²/4 + y² = 1 (4/4 + 1 > 1), »tangenta« 2x/4 + 1·y/1 = 1 pa elipso seka v dveh točkah (2,
0) in (0, 1), zato ni tangenta.
pomozno – številski zgled; pravilo iz lekcije dokaže `napake_zunaj_splosno` -/
theorem napake_zunanja_tocka : (1:ℝ) < 2 ^ 2 / 4 + 1 ^ 2 ∧ ∀ x y : ℝ, (x ^ 2 / 4 + y ^ 2 = 1 ∧ 2 * x / 4 + 1 * y / 1 = 1) ↔ (x = 2 ∧ y = 0) ∨ (x = 0 ∧ y = 1) := by
  refine ⟨by norm_num, fun x y => ⟨?_, by rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num⟩⟩
  rintro ⟨h, hl⟩; obtain rfl : y = 1 - x / 2 := by linear_combination hl
  rcases (kvadratna x 2 0 (-2) 0 (by norm_num) (by norm_num)).1 (by linear_combination 2 * h) with rfl | rfl <;> norm_num
/-- Pogoste napake: premica x₁x/a² + y₁y/b² = 1 je tangenta elipse v kaki njeni točki (x₂, y₂) natanko tedaj, ko (x₁, y₁) leži na elipsi; za točko zunaj ni tangenta.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#napake-zunaj-splosno
besedilo: »Enačba tangente $\frac{x_1 x}{a^2} + \frac{y_1 y}{b^2} = 1$ velja le za točko na stožnici. Za točko zunaj daje premico, ki ni tangenta.« -/
theorem napake_zunaj_splosno (a b x₁ y₁ : ℝ) : (∃ x₂ y₂ : ℝ, x₂ ^ 2 / a ^ 2 + y₂ ^ 2 / b ^ 2 = 1 ∧
      ∀ x y : ℝ, x₁ * x / a ^ 2 + y₁ * y / b ^ 2 = 1 ↔ x₂ * x / a ^ 2 + y₂ * y / b ^ 2 = 1) ↔ x₁ ^ 2 / a ^ 2 + y₁ ^ 2 / b ^ 2 = 1 := by
  refine ⟨fun ⟨x₂, y₂, h, H⟩ => ?_, fun h => ⟨x₁, y₁, h, fun _ _ => Iff.rfl⟩⟩
  have h1 := (H x₂ y₂).2 (by linear_combination h)
  have h2 := (H (x₂ - y₂ / b ^ 2) (y₂ + x₂ / a ^ 2)).2 (by linear_combination h)
  have hx : x₁ / a ^ 2 = x₂ / a ^ 2 := by linear_combination x₂ / a ^ 2 * h1 - x₁ / a ^ 2 * h - y₂ * (h2 - h1)
  have hy : y₁ / b ^ 2 = y₂ / b ^ 2 := by linear_combination y₂ / b ^ 2 * h1 - y₁ / b ^ 2 * h + x₂ * (h2 - h1)
  linear_combination h1 + x₁ * hx + y₁ * hy

/-! ## Povzetek in Ponovitev -/
/-- Povzetek: krivulja s to enačbo (a, b ≠ 0) je simetrična glede na S(x₀, y₀), temena so (x₀ ± a, y₀) in (x₀, y₀ ± b).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-elipsa
besedilo: »$$\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$$« -/
theorem povzetek_elipsa (x₀ y₀ a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) : (∀ x y, Elipsa x₀ y₀ a b x y ↔ Elipsa x₀ y₀ a b (2 * x₀ - x) (2 * y₀ - y)) ∧
    Elipsa x₀ y₀ a b (x₀ + a) y₀ ∧ Elipsa x₀ y₀ a b (x₀ - a) y₀ ∧ Elipsa x₀ y₀ a b x₀ (y₀ + b) ∧ Elipsa x₀ y₀ a b x₀ (y₀ - b) := by
  refine ⟨fun x y => ?_, by simp [Elipsa, ha], by simp [Elipsa, ha], by simp [Elipsa, hb], by simp [Elipsa, hb]⟩
  unfold Elipsa; constructor <;> intro h <;> linear_combination h
example := povzetek_elipsa 2 (-3) 3 2 (by norm_num) (by norm_num)
/-- Povzetek: gorišči (x₀ ± e, y₀), e = √(a² − b²): od središča sta oddaljeni e, elipsa pa je množica točk z vsoto razdalj do njiju 2a.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-gorisci
besedilo: »Gorišči $(x_0 \pm e, y_0)$, $e = \sqrt{a^2 - b^2}$.« -/
theorem povzetek_gorisci (x₀ y₀ a b : ℝ) (hb : 0 < b) (hab : b ≤ a) :
    raz x₀ y₀ (x₀ - √(a ^ 2 - b ^ 2)) y₀ = √(a ^ 2 - b ^ 2) ∧ raz x₀ y₀ (x₀ + √(a ^ 2 - b ^ 2)) y₀ = √(a ^ 2 - b ^ 2) ∧
    ∀ x y, Elipsa x₀ y₀ a b x y ↔ raz x y (x₀ - √(a ^ 2 - b ^ 2)) y₀ + raz x y (x₀ + √(a ^ 2 - b ^ 2)) y₀ = 2 * a :=
  ⟨koren_je (by ring) (by positivity), koren_je (by ring) (by positivity),
    fun x y => el_raz (by linarith) hb (by positivity) (Real.sq_sqrt (by nlinarith))⟩
example := povzetek_gorisci 2 (-3) 3 2 (by norm_num) (by norm_num)
/-- Povzetek: elipsa z a = b = r > 0 je krožnica s središčem (x₀, y₀) in polmerom r.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-kroznica
besedilo: »**Krožnica** je primer $a = b = r$.« -/
theorem povzetek_kroznica (x₀ y₀ r x y : ℝ) (hr : 0 < r) : Elipsa x₀ y₀ r r x y ↔ raz x y x₀ y₀ = r := by
  rw [Elipsa, kroznica_poseben_primer x₀ y₀ r x y hr.ne', raz, Real.sqrt_eq_iff_eq_sq (by positivity) hr.le]
example := povzetek_kroznica 2 (-3) 5 5 1 (by norm_num)
/-- Povzetek: krivulja s to enačbo (a ≠ 0) je simetrična glede na (x₀, y₀), temeni sta (x₀ ± a, y₀), med x₀ − |a| in x₀ + |a| točk ni.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-hiperbola
besedilo: »$$\frac{(x - x_0)^2}{a^2} - \frac{(y - y_0)^2}{b^2} = 1$$« -/
theorem povzetek_hiperbola (x₀ y₀ a b : ℝ) (ha : a ≠ 0) : (∀ x y, Hiperbola x₀ y₀ a b x y ↔ Hiperbola x₀ y₀ a b (2 * x₀ - x) (2 * y₀ - y)) ∧
    Hiperbola x₀ y₀ a b (x₀ + a) y₀ ∧ Hiperbola x₀ y₀ a b (x₀ - a) y₀ ∧ ¬ ∃ x y, Hiperbola x₀ y₀ a b x y ∧ |x - x₀| < |a| := by
  refine ⟨fun x y => ?_, by simp [Hiperbola, ha], by simp [Hiperbola, ha], ?_⟩
  · unfold Hiperbola; constructor <;> intro h <;> linear_combination h
  · rintro ⟨x, y, h, hx⟩
    have h1 : (x - x₀) ^ 2 / a ^ 2 < 1 := (div_lt_one (by positivity)).2 (sq_lt_sq.2 hx)
    have h2 := div_nonneg (sq_nonneg (y - y₀)) (sq_nonneg b)
    unfold Hiperbola at h; linarith
example := povzetek_hiperbola 2 (-1) 4 3 (by norm_num)
/-- Povzetek: asimptoti y − y₀ = ±(b/a)(x − x₀) hiperbole (a, b > 0) ne sekata, veji y₀ ± (b/a)√((x − x₀)² − a²) pa se jima pri x → ±∞ poljubno približata; z e =
√(a² + b²) je hiperbola množica točk z absolutno razliko razdalj 2a do (x₀ ± e, y₀).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-asimptoti
besedilo: »Asimptoti $y - y_0 = \pm\frac{b}{a}(x - x_0)$, $e = \sqrt{a^2 + b^2}$.« -/
theorem povzetek_asimptoti (x₀ y₀ a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (¬ ∃ x y, Hiperbola x₀ y₀ a b x y ∧ (y - y₀ = b / a * (x - x₀) ∨ y - y₀ = -(b / a) * (x - x₀))) ∧
    Filter.Tendsto (fun x => (y₀ + b / a * (x - x₀)) - (y₀ + b / a * √((x - x₀) ^ 2 - a ^ 2))) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (fun x => (y₀ + -(b / a) * (x - x₀)) - (y₀ - b / a * √((x - x₀) ^ 2 - a ^ 2))) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (fun x => (y₀ + -(b / a) * (x - x₀)) - (y₀ + b / a * √((x - x₀) ^ 2 - a ^ 2))) Filter.atBot (nhds 0) ∧
    Filter.Tendsto (fun x => (y₀ + b / a * (x - x₀)) - (y₀ - b / a * √((x - x₀) ^ 2 - a ^ 2))) Filter.atBot (nhds 0) ∧
    ∀ x y, Hiperbola x₀ y₀ a b x y ↔ |raz x y (x₀ - √(a ^ 2 + b ^ 2)) y₀ - raz x y (x₀ + √(a ^ 2 + b ^ 2)) y₀| = 2 * a := by
  obtain ⟨h1, h2, h3, h4⟩ := asimptota_limita a b ha hb
  have T : Filter.Tendsto (fun x : ℝ => x - x₀) Filter.atTop Filter.atTop := Filter.tendsto_atTop_add_const_right _ (-x₀) Filter.tendsto_id
  have B : Filter.Tendsto (fun x : ℝ => x - x₀) Filter.atBot Filter.atBot := Filter.tendsto_atBot_add_const_right _ (-x₀) Filter.tendsto_id
  refine ⟨fun ⟨x, y, h, hl⟩ => (asimptoti x₀ y₀ a b hb.ne').2 x y hl h, (h1.comp T).congr fun x => ?_, (h2.comp T).congr fun x => ?_,
    (h3.comp B).congr fun x => ?_, (h4.comp B).congr fun x => ?_, fun x y => gorisci_hiperbole_iff x₀ y₀ a b x y ha hb⟩ <;>
    simp only [Function.comp] <;> ring
example := povzetek_asimptoti 2 (-1) 4 3 (by norm_num) (by norm_num)
/-- Povzetek: parabola s to enačbo (p > 0) gre skozi teme (x₀, y₀), ki je njena edina točka z najmanjšo absciso, in je simetrična glede na os y = y₀.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-parabola
besedilo: »$$(y - y_0)^2 = 2p(x - x_0)$$« -/
theorem povzetek_parabola (x₀ y₀ p : ℝ) (hp : 0 < p) : (∀ y, Parabola x₀ y₀ p x₀ y ↔ y = y₀) ∧ (¬ ∃ x y, Parabola x₀ y₀ p x y ∧ x < x₀) ∧
    ∀ x y, Parabola x₀ y₀ p x y ↔ Parabola x₀ y₀ p x (2 * y₀ - y) := by
  refine ⟨fun y => by simp [Parabola, sub_eq_zero], ?_, fun x y => ?_⟩
  · rintro ⟨x, y, h, hx⟩; unfold Parabola at h; nlinarith [sq_nonneg (y - y₀), mul_pos hp (sub_pos.2 hx)]
  · unfold Parabola; constructor <;> intro h <;> linear_combination h
example := povzetek_parabola 3 2 4 (by norm_num)
/-- Povzetek: parabola je množica točk, enako oddaljenih od gorišča in vodnice.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-gorisce-parabole
besedilo: »Gorišče $\left(x_0 + \frac{p}{2}, y_0\right)$, vodnica $x = x_0 - \frac{p}{2}$.« -/
theorem povzetek_gorisce_parabole (x₀ y₀ p x y : ℝ) : Parabola x₀ y₀ p x y ↔ raz x y (x₀ + p / 2) y₀ = |x - (x₀ - p / 2)| := by
  rw [raz, ← Real.sqrt_sq_eq_abs, Real.sqrt_inj (by positivity) (by positivity)]
  unfold Parabola; constructor <;> intro h <;> linear_combination h
/-- Povzetek: premica y = kx + n ima z elipso (a, b > 0) eno samo skupno točko natanko tedaj, ko je diskriminanta dobljene kvadratne enačbe 0; premica skozi (x₁, y₁)
ima n = y₁ − kx₁.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#povzetek-tangenta-smer
besedilo: »**Tangenta z dano smerjo** ali skozi zunanjo točko: vstaviš $y = kx + n$ in zahtevaš $D = 0$.« -/
theorem povzetek_tangenta_smer (x₀ y₀ a b k : ℝ) (ha : 0 < a) (hb : 0 < b) : (∀ n x : ℝ, Elipsa x₀ y₀ a b x (k * x + n) ↔
      (b ^ 2 + a ^ 2 * k ^ 2) * x ^ 2 + (2 * a ^ 2 * k * (n - y₀) - 2 * b ^ 2 * x₀) * x + (b ^ 2 * x₀ ^ 2 + a ^ 2 * (n - y₀) ^ 2 - a ^ 2 * b ^ 2) = 0) ∧
    (∀ n : ℝ, (∃! x : ℝ, Elipsa x₀ y₀ a b x (k * x + n)) ↔ (2 * a ^ 2 * k * (n - y₀) - 2 * b ^ 2 * x₀) ^ 2 -
      4 * (b ^ 2 + a ^ 2 * k ^ 2) * (b ^ 2 * x₀ ^ 2 + a ^ 2 * (n - y₀) ^ 2 - a ^ 2 * b ^ 2) = 0) ∧ ∀ n x₁ y₁ : ℝ, y₁ = k * x₁ + n ↔ n = y₁ - k * x₁ := by
  have key : ∀ n x : ℝ, Elipsa x₀ y₀ a b x (k * x + n) ↔
      (b ^ 2 + a ^ 2 * k ^ 2) * x ^ 2 + (2 * a ^ 2 * k * (n - y₀) - 2 * b ^ 2 * x₀) * x + (b ^ 2 * x₀ ^ 2 + a ^ 2 * (n - y₀) ^ 2 - a ^ 2 * b ^ 2) = 0 := by
    intro n x
    rw [Elipsa, div_add_div _ _ (by positivity) (by positivity), div_eq_one_iff_eq (by positivity)]
    constructor <;> intro h <;> linear_combination h
  exact ⟨key, fun n => by rw [existsUnique_congr (key n), edina_iff (by positivity)],
    fun n x₁ y₁ => ⟨fun h => by linarith, fun h => by linarith⟩⟩
example := povzetek_tangenta_smer 12 8 6 4 (1 / 2) (by norm_num) (by norm_num)
/-- Ponovitev: točke elipse (a, b ≠ 0) so natanko x = x₀ + as, y = y₀ + bt za točke (s, t) enotske krožnice.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#ponovitev-elipsa
besedilo: »elipsa: $\frac{(x - x_0)^2}{a^2} + \frac{(y - y_0)^2}{b^2} = 1$ (na pamet)« -/
theorem ponovitev_elipsa (x₀ y₀ a b x y : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1 ↔ ∃ s t : ℝ, s ^ 2 + t ^ 2 = 1 ∧ x = x₀ + a * s ∧ y = y₀ + b * t := by
  constructor
  · intro h; exact ⟨(x - x₀) / a, (y - y₀) / b, by rw [div_pow, div_pow, h], by field_simp; ring, by field_simp; ring⟩
  · rintro ⟨s, t, h, rfl, rfl⟩; rw [← h]; field_simp; ring
example := ponovitev_elipsa 2 (-3) 3 2 5 (-3) (by norm_num) (by norm_num)
/-- Ponovitev: gorišče (e, 0) je od temena (0, b) oddaljeno a (polovica vsote 2a) natanko tedaj, ko je e² = a² − b² (a > 0).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#ponovitev-e-elipse
besedilo: »elipsa: $e^2 = a^2 - b^2$ (priloga)« -/
theorem ponovitev_e_elipse (a b e : ℝ) (ha : 0 < a) : raz 0 b e 0 = a ↔ e ^ 2 = a ^ 2 - b ^ 2 := by
  rw [raz, Real.sqrt_eq_iff_eq_sq (by positivity) ha.le]; constructor <;> intro h <;> linear_combination h
example := ponovitev_e_elipse 5 3 4 (by norm_num)
/-- Ponovitev: pri a > b > 0 sta (x₀ ± e, y₀) z e > 0, e² = a² − b² različni gorišči elipse.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#ponovitev-gorisci
besedilo: »gorišči pri $a > b$: $(x_0 \pm e, y_0)$ (na pamet)« -/
theorem ponovitev_gorisci (x₀ y₀ a b e : ℝ) (hb : 0 < b) (hab : b < a) (he : 0 < e) (h : e ^ 2 = a ^ 2 - b ^ 2) :
    x₀ - e < x₀ + e ∧ ∀ x y, Elipsa x₀ y₀ a b x y ↔ raz x y (x₀ - e) y₀ + raz x y (x₀ + e) y₀ = 2 * a := ⟨by linarith, fun _ _ => el_raz (hb.trans hab) hb he.le h⟩
example := ponovitev_gorisci (-3) 2 5 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: točke z absolutno razliko razdalj 2a do (∓e, 0) so hiperbola x²/a² − y²/b² = 1, kjer je e² = a² + b².
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#ponovitev-e-hiperbole
besedilo: »hiperbola: $e^2 = a^2 + b^2$ (priloga)« -/
theorem ponovitev_e_hiperbole (a b e x y : ℝ) (ha : 0 < a) (hb : 0 < b) (he : 0 ≤ e) (h : e ^ 2 = a ^ 2 + b ^ 2) :
    |raz x y (-e) 0 - raz x y e 0| = 2 * a ↔ x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 := by
  have := hi_raz (x₀ := 0) (y₀ := 0) (x := x) (y := y) ha hb he h
  simpa [Hiperbola] using this.symm
example := ponovitev_e_hiperbole 4 3 5 4 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: premica skozi (x₁, y₁) s koeficientom k ima n = y₁ − kx₁ in je tangenta elipse, hiperbole (a²k² ≠ b²) oziroma parabole (k ≠ 0) v izhodiščni legi
natanko pri pogoju, ki ga da D = 0.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#ponovitev-tangenta
besedilo: »tangenta skozi zunanjo točko ali z dano smerjo: $y = kx + n$, $D = 0$ (na pamet)« -/
theorem ponovitev_tangenta (a b p k n x₁ y₁ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hp : p ≠ 0) (hk : k ≠ 0) (hh : a ^ 2 * k ^ 2 ≠ b ^ 2) (hT : y₁ = k * x₁ + n) :
    ((∃! x : ℝ, x ^ 2 / a ^ 2 + (k * x + n) ^ 2 / b ^ 2 = 1) ↔ a ^ 2 * k ^ 2 + b ^ 2 = (y₁ - k * x₁) ^ 2) ∧
    ((∃! x : ℝ, x ^ 2 / a ^ 2 - (k * x + n) ^ 2 / b ^ 2 = 1) ↔ a ^ 2 * k ^ 2 - b ^ 2 = (y₁ - k * x₁) ^ 2) ∧
    ((∃! x : ℝ, (k * x + n) ^ 2 = 2 * p * x) ↔ p = 2 * k * (y₁ - k * x₁)) := by
  rw [show y₁ - k * x₁ = n by linarith]
  exact ⟨pogoj_tangentnosti_elipse a b k n ha hb, pogoj_tangentnosti_hiperbole a b k n ha hb hh, pogoj_tangentnosti_parabole p k n hp hk⟩
example := ponovitev_tangenta 5 3 2 1 4 1 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Pazi na: (x + 2)² je (x − x₀)² za vse x le pri x₀ = −2, ne pri 2.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#pazi-predznak
besedilo: »Iz $(x + 2)^2$ preberi $x_0 = -2$, ne $2$.« -/
theorem pazi_predznak (x₀ : ℝ) : (∀ x : ℝ, (x + 2) ^ 2 = (x - x₀) ^ 2) ↔ x₀ = -2 :=
  ⟨fun h => by have := h (-2); norm_num at this; nlinarith, fun h x => by rw [h]; ring⟩
/-- Pazi na: 4(y² + 2y) = 4(y + 1)² − c velja za vse y le pri c = 4 · 1 = 4, ne pri 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#pazi-koeficient
besedilo: »Pri $4(y^2 + 2y)$ odštej $4 \cdot 1 = 4$, ne $1$.« -/
theorem pazi_koeficient (c : ℝ) : (∀ y : ℝ, 4 * (y ^ 2 + 2 * y) = 4 * (y + 1) ^ 2 - c) ↔ c = 4 * 1 :=
  ⟨fun h => by have := h 0; norm_num at this; linarith, fun h y => by rw [h]; ring⟩

/-! ## Za maturo -/
/-- Naloga 1: gorišči F₁(−4, 2), F₂(2, 2): središče S((−4 + 2)/2, 2) = (−1, 2), e = 2 − (−1) = 3; teme (4, 2) da a = 4 − (−1) = 5 in b = √(25 − 9) = 4.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga1-podatki
besedilo: »Središče je razpolovišče daljice $F_1F_2$: $S(-1, 2)$. Gorišči sta od središča oddaljeni $e = 3$. 2. Teme $(4, 2)$ leži na isti vodoravni premici kot gorišči, torej na veliki osi: $a = 4 - (-1) = 5$. Mala polos je $b = \sqrt{a^2 - e^2} = \sqrt{25 - 9} = 4$.« -/
theorem naloga1_podatki : ((-4:ℝ) + 2) / 2 = -1 ∧ (2:ℝ) - (-1) = 3 ∧ (4:ℝ) - (-1) = 5 ∧ √((5:ℝ) ^ 2 - 3 ^ 2) = 4 ∧
    √((25:ℝ) - 9) = 4 := ⟨by norm_num, by norm_num, by norm_num, koren_je (by norm_num) (by norm_num), koren_je (by norm_num) (by norm_num)⟩
/-- Naloga 1, korak 1: razpolovišče gorišč je S(−1, 2), obe gorišči sta od njega oddaljeni 3.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga1-sredisce
besedilo: »Središče je razpolovišče daljice $F_1F_2$: $S(-1, 2)$. Gorišči sta od središča oddaljeni $e = 3$.« -/
theorem naloga1_sredisce : midpoint ℝ ((-4, 2) : ℝ × ℝ) (2, 2) = (-1, 2) ∧ raz (-4) 2 (-1) 2 = 3 ∧ raz 2 2 (-1) 2 = 3 :=
  ⟨by norm_num [midpoint_eq_smul_add], koren_je (by norm_num) (by norm_num), koren_je (by norm_num) (by norm_num)⟩
/-- Naloga 1, korak 2: elipsa s središčem (−1, 2), e = √(a² − b²) = 3 (0 < b < a) in temenom (4, 2) ima natanko a = 5 in b = √(25 − 9) = 4.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga1-polosi
besedilo: »Teme $(4, 2)$ leži na isti vodoravni premici kot gorišči, torej na veliki osi: $a = 4 - (-1) = 5$. Mala polos je $b = \sqrt{a^2 - e^2} = \sqrt{25 - 9} = 4$.« -/
theorem naloga1_polosi (a b : ℝ) (hb : 0 < b) (hab : b < a) :
    ((Elipsa (-1) 2 a b 4 2 ∧ √(a ^ 2 - b ^ 2) = 3) ↔ (a = 4 - (-1) ∧ b = √(a ^ 2 - 3 ^ 2))) ∧ (4:ℝ) - (-1) = 5 ∧ √((5:ℝ) ^ 2 - 3 ^ 2) = 4 ∧ √((25:ℝ) - 9) = 4 := by
  have ha : 0 < a := hb.trans hab
  refine ⟨?_, by norm_num, koren_je (by norm_num) (by norm_num), koren_je (by norm_num) (by norm_num)⟩
  have h1 : Elipsa (-1) 2 a b 4 2 ↔ a = 5 := by
    rw [Elipsa, sub_self, zero_pow two_ne_zero, zero_div, add_zero, div_eq_one_iff_eq (by positivity), sq_eq_sq₀ (by norm_num) ha.le]
    constructor <;> intro h <;> linarith
  rw [h1, show (4:ℝ) - (-1) = 5 by norm_num]
  refine and_congr_right fun h => ?_
  subst h
  rw [Real.sqrt_eq_iff_eq_sq (by nlinarith) (by norm_num), eq_comm (a := b), Real.sqrt_eq_iff_eq_sq (by norm_num) hb.le]
  constructor <;> intro h <;> linarith
example := naloga1_polosi 5 4 (by norm_num) (by norm_num)
/-- Naloga 1, odgovor: elipsa (x + 1)²/25 + (y − 2)²/16 = 1 je natanko množica točk z vsoto razdalj do F₁(−4, 2) in F₂(2, 2) enako 10, kolikor je ta vsota za teme
(4, 2) (8 + 2 = 10); zato je to iskana elipsa.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga1
besedilo: »Odgovor: $\frac{(x + 1)^2}{25} + \frac{(y - 2)^2}{16} = 1$.« -/
theorem naloga1 (x y : ℝ) : ((x + 1) ^ 2 / 25 + (y - 2) ^ 2 / 16 = 1 ↔ √((x - (-4)) ^ 2 + (y - 2) ^ 2) + √((x - 2) ^ 2 + (y - 2) ^ 2) = 10) ∧
    √(((4:ℝ) - (-4)) ^ 2 + (2 - 2) ^ 2) + √(((4:ℝ) - 2) ^ 2 + (2 - 2) ^ 2) = 10 := by
  have h := el_raz (x₀ := -1) (y₀ := 2) (a := 5) (b := 4) (e := 3) (x := x) (y := y) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [Elipsa, raz] at h ⊢; exact h, ?_⟩
  rw [koren_je (c := 8) (by norm_num) (by norm_num), koren_je (c := 2) (by norm_num) (by norm_num)]; norm_num
/-- Naloga 2 a): 25x² + 9y² − 50x + 36y − 164 = 0 ↔ 25(x² − 2x) + 9(y² + 4y) = 164 ↔ 25(x − 1)² − 25 + 9(y + 2)² − 36 = 164 ↔ 25(x − 1)² + 9(y + 2)² = 225 ↔ (x −
1)²/9 + (y + 2)²/25 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga2a
besedilo: »Delimo z $225$: $\frac{(x - 1)^2}{9} + \frac{(y + 2)^2}{25} = 1$.« -/
theorem naloga2a (x y : ℝ) :
    25 * x ^ 2 + 9 * y ^ 2 - 50 * x + 36 * y - 164 = 0 ↔ (x - 1) ^ 2 / 9 + (y + 2) ^ 2 / 25 = 1 := ⟨fun h => by linear_combination h / 225, fun h => by linear_combination 225 * h⟩
/-- Naloga 2 a), korak 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga2-korak1
besedilo: »a) Združimo člene z isto spremenljivko in izpostavimo koeficienta: $25(x^2 - 2x) + 9(y^2 + 4y) = 164$.« -/
theorem naloga2_korak1 (x y : ℝ) : 25 * x ^ 2 + 9 * y ^ 2 - 50 * x + 36 * y - 164 = 0 ↔ 25 * (x ^ 2 - 2 * x) + 9 * (y ^ 2 + 4 * y) = 164 := by
  constructor <;> intro h <;> linear_combination h
/-- Naloga 2 a), korak 2: dopolnitev do kvadratov (odštejemo 25 · 1 in 9 · 4).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga2-korak2
besedilo: »a) Dopolnimo do popolnih kvadratov in dodano odštejemo, pomnoženo s koeficientom: $25(x - 1)^2 - 25 + 9(y + 2)^2 - 36 = 164$, torej $25(x - 1)^2 + 9(y + 2)^2 = 225$.« -/
theorem naloga2_korak2 (x y : ℝ) : (25 * (x ^ 2 - 2 * x) + 9 * (y ^ 2 + 4 * y) = 164 ↔ 25 * (x - 1) ^ 2 - 25 + 9 * (y + 2) ^ 2 - 36 = 164) ∧
    (25 * (x - 1) ^ 2 - 25 + 9 * (y + 2) ^ 2 - 36 = 164 ↔ 25 * (x - 1) ^ 2 + 9 * (y + 2) ^ 2 = 225) ∧ (25:ℝ) = 25 * 1 ∧ (36:ℝ) = 9 * 4 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> constructor <;> intro h <;> linear_combination h
/-- Naloga 2 b): e = √(25 − 9) = 4, gorišči (1, −2 ∓ 4) = (1, −6) in (1, 2) (vsota razdalj 2·5 = 10 natanko za točke elipse); temena (−2, −2), (4, −2), (1, 3), (1,
−7) ležijo na elipsi.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga2b
besedilo: »Daljša polos je navpična, zato gorišči ležita na premici $x = 1$, od središča oddaljeni $e = \sqrt{b^2 - a^2} = \sqrt{25 - 9} = 4$. Gorišči sta $F_1(1, 2)$ in $F_2(1, -6)$. 5. b) Temena so $(-2, -2)$, $(4, -2)$, $(1, 3)$ in $(1, -7)$.« -/
theorem naloga2b (x y : ℝ) : √((25:ℝ) - 9) = 4 ∧ ((x - 1) ^ 2 / 9 + (y + 2) ^ 2 / 25 = 1 ↔ √((x - 1) ^ 2 + (y - (-6)) ^ 2) + √((x - 1) ^ 2 + (y - 2) ^ 2) = 10) ∧
    ((-2:ℝ) - 1) ^ 2 / 9 + ((-2:ℝ) + 2) ^ 2 / 25 = 1 ∧ ((4:ℝ) - 1) ^ 2 / 9 + ((-2:ℝ) + 2) ^ 2 / 25 = 1 ∧
    ((1:ℝ) - 1) ^ 2 / 9 + ((3:ℝ) + 2) ^ 2 / 25 = 1 ∧ ((1:ℝ) - 1) ^ 2 / 9 + ((-7:ℝ) + 2) ^ 2 / 25 = 1 := by
  have h4 : √((25:ℝ) - 9) = 4 := by rw [show (25:ℝ) - 9 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨h4, ?_, by norm_num⟩
  have h := gorisci_elipse_navpicno 1 (-2) 3 5 x y (by norm_num) (by norm_num) (by norm_num)
  rw [show (5:ℝ) ^ 2 - 3 ^ 2 = 25 - 9 by norm_num, h4] at h
  norm_num at h ⊢; exact h
/-- Naloga 2 c): premica y = 2 skozi F₁(1, 2): (x − 1)²/9 + (2 + 2)²/25 = 1 ↔ (x − 1)² = 81/25 ↔ x = 14/5 ∨ x = −4/5; dolžina tetive 14/5 + 4/5 = 18/5.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga2c
besedilo: »Premica skozi $F_1(1, 2)$, vzporedna osi $x$, je $y = 2$. Vstavimo: $\frac{(x - 1)^2}{9} + \frac{16}{25} = 1$, torej $(x - 1)^2 = \frac{81}{25}$ in $x - 1 = \pm\frac95$. 7. c) Krajišči tetive sta $\left(\frac{14}{5}, 2\right)$ in $\left(-\frac45, 2\right)$, dolžina tetive je $\frac{14}{5} + \frac45 = \frac{18}{5}$.« -/
theorem naloga2c (x : ℝ) : ((x - 1) ^ 2 / 9 + (2 + 2) ^ 2 / 25 = 1 ↔ x = 14 / 5 ∨ x = -4 / 5) ∧ (14:ℝ) / 5 + 4 / 5 = 18 / 5 ∧ (14:ℝ) / 5 - (-4 / 5) = 18 / 5 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [← kvadratna x (14 / 5) (-4 / 5) (-2) (-56 / 25) (by norm_num) (by norm_num)]
  exact ⟨fun h => by linear_combination 9 * h, fun h => by linear_combination h / 9⟩
/-- Naloga 2 c), korak 6: premica y = 2 gre skozi F₁(1, 2); vstavitev v enačbo elipse da (x − 1)² = 81/25, torej x − 1 = ±9/5.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga2-premica
besedilo: »c) Premica skozi $F_1(1, 2)$, vzporedna osi $x$, je $y = 2$. Vstavimo: $\frac{(x - 1)^2}{9} + \frac{16}{25} = 1$, torej $(x - 1)^2 = \frac{81}{25}$ in $x - 1 = \pm\frac95$.« -/
theorem naloga2_premica (x y : ℝ) :
    ((Elipsa 1 (-2) 3 5 x y ∧ y = 2) ↔ ((x - 1) ^ 2 / 9 + 16 / 25 = 1 ∧ y = 2)) ∧ ((x - 1) ^ 2 / 9 + 16 / 25 = 1 ↔ (x - 1) ^ 2 = 81 / 25) ∧
    ((x - 1) ^ 2 = 81 / 25 ↔ x - 1 = 9 / 5 ∨ x - 1 = -(9 / 5)) := by
  refine ⟨and_congr_left fun h => by subst h; norm_num [Elipsa], ⟨fun h => by linear_combination 9 * h, fun h => by linear_combination h / 9⟩, ?_⟩
  rw [show (81:ℝ) / 25 = (9 / 5) ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]
/-- Naloga 2 c), korak 7: skupni točki elipse in premice y = 2 sta krajišči tetive, njuna razdalja je 18/5.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga2-tetiva
besedilo: »c) Krajišči tetive sta $\left(\frac{14}{5}, 2\right)$ in $\left(-\frac45, 2\right)$, dolžina tetive je $\frac{14}{5} + \frac45 = \frac{18}{5}$.« -/
theorem naloga2_tetiva : (∀ x y : ℝ, (Elipsa 1 (-2) 3 5 x y ∧ y = 2) ↔ (x = 14 / 5 ∧ y = 2) ∨ (x = -(4 / 5) ∧ y = 2)) ∧
    raz (14 / 5) 2 (-(4 / 5)) 2 = 14 / 5 + 4 / 5 ∧ (14:ℝ) / 5 + 4 / 5 = 18 / 5 := by
  refine ⟨fun x y => ?_, koren_je (by ring) (by norm_num), by norm_num⟩
  have h := naloga2_premica x y
  rw [h.1, h.2.1, h.2.2, ← or_and_right]
  refine and_congr_left fun _ => or_congr ?_ ?_ <;> constructor <;> intro h <;> linarith
/-- Naloga 3 a): 8x² − y² + 32x + 2y + 23 = 0 ↔ 8(x² + 4x) − (y² − 2y) = −23 ↔ 8(x + 2)² − 32 − (y − 1)² + 1 = −23 ↔ 8(x + 2)² − (y − 1)² = 8 ↔ (x + 2)² − (y − 1)²/8
= 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3a
besedilo: »Združimo in dopolnimo: $8(x^2 + 4x) - (y^2 - 2y) = -23$, torej $8(x + 2)^2 - 32 - (y - 1)^2 + 1 = -23$ in $8(x + 2)^2 - (y - 1)^2 = 8$. 2. a) Delimo z $8$: $(x + 2)^2 - \frac{(y - 1)^2}{8} = 1$.« -/
theorem naloga3a (x y : ℝ) :
    8 * x ^ 2 - y ^ 2 + 32 * x + 2 * y + 23 = 0 ↔ (x + 2) ^ 2 - (y - 1) ^ 2 / 8 = 1 := ⟨fun h => by linear_combination h / 8, fun h => by linear_combination 8 * h⟩
/-- Naloga 3 a), korak 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-korak1
besedilo: »a) Združimo in dopolnimo: $8(x^2 + 4x) - (y^2 - 2y) = -23$, torej $8(x + 2)^2 - 32 - (y - 1)^2 + 1 = -23$ in $8(x + 2)^2 - (y - 1)^2 = 8$.« -/
theorem naloga3_korak1 (x y : ℝ) : (8 * x ^ 2 - y ^ 2 + 32 * x + 2 * y + 23 = 0 ↔ 8 * (x ^ 2 + 4 * x) - (y ^ 2 - 2 * y) = -23) ∧
    (8 * (x ^ 2 + 4 * x) - (y ^ 2 - 2 * y) = -23 ↔ 8 * (x + 2) ^ 2 - 32 - (y - 1) ^ 2 + 1 = -23) ∧
    (8 * (x + 2) ^ 2 - 32 - (y - 1) ^ 2 + 1 = -23 ↔ 8 * (x + 2) ^ 2 - (y - 1) ^ 2 = 8) := by refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linear_combination h
/-- Koren iz 8 je 2√2.
pomozno -/
theorem koren8 : √(8:ℝ) = 2 * √2 := koren_je (by rw [mul_pow, Real.sq_sqrt (by norm_num)]; norm_num) (by positivity)
/-- Naloga 3 a), korak 2: deljenje z 8 da hiperbolo s središčem (−2, 1), a = 1, b = √8 = 2√2.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-korak2
besedilo: »a) Delimo z $8$: $(x + 2)^2 - \frac{(y - 1)^2}{8} = 1$. Kvadrata imata nasprotna predznaka, zato je to hiperbola s središčem $S(-2, 1)$, $a = 1$ in $b = \sqrt8 = 2\sqrt2$.« -/
theorem naloga3_korak2 (x y : ℝ) : (8 * (x + 2) ^ 2 - (y - 1) ^ 2 = 8 ↔ (x + 2) ^ 2 - (y - 1) ^ 2 / 8 = 1) ∧
    ((x + 2) ^ 2 - (y - 1) ^ 2 / 8 = 1 ↔ Hiperbola (-2) 1 1 √8 x y) ∧ √(8:ℝ) = 2 * √2 :=
  ⟨⟨fun h => by linear_combination h / 8, fun h => by linear_combination 8 * h⟩, by simp [Hiperbola], koren8⟩
/-- Naloga 3 a), korak 3: e = 3; temeni (−3, 1) in (−1, 1) sta skupni točki hiperbole in osi y = 1; gorišči (−5, 1), (1, 1): hiperbola je množica točk z absolutno
razliko razdalj 2.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-korak3
besedilo: »a) $e = \sqrt{a^2 + b^2} = \sqrt{1 + 8} = 3$. Temeni sta $(-3, 1)$ in $(-1, 1)$, gorišči $F_1(-5, 1)$ in $F_2(1, 1)$.« -/
theorem naloga3_korak3 (x y : ℝ) : √((1:ℝ) ^ 2 + √8 ^ 2) = √(1 + 8) ∧ √((1:ℝ) + 8) = 3 ∧ (Hiperbola (-2) 1 1 √8 x 1 ↔ x = -3 ∨ x = -1) ∧
    (Hiperbola (-2) 1 1 √8 x y ↔ |raz x y (-5) 1 - raz x y 1 1| = 2 * 1) := by
  refine ⟨by norm_num, koren_je (by norm_num) (by norm_num), ?_, ?_⟩
  · rw [← kvadratna x (-3) (-1) 4 3 (by norm_num) (by norm_num)]
    rw [Hiperbola, sub_self, zero_pow two_ne_zero, zero_div]; constructor <;> intro h <;> linear_combination h
  · have := hi_raz (x₀ := -2) (y₀ := 1) (a := 1) (b := √8) (e := 3) (x := x) (y := y) (by norm_num) (by positivity) (by norm_num) (by norm_num)
    norm_num at this ⊢; exact this
/-- Naloga 3 b): premici hiperbole ne sekata in skupaj sestavljata krivuljo (x + 2)² − (y − 1)²/8 = 0; približevanje asimptotama je splošno v `povzetek_asimptoti`
(b/a = 2√2).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-asimptoti
besedilo: »b) Asimptoti: $y - 1 = 2\sqrt2\,(x + 2)$ in $y - 1 = -2\sqrt2\,(x + 2)$.« -/
theorem naloga3_asimptoti : √(8:ℝ) / 1 = 2 * √2 ∧ (∀ x y : ℝ, (x + 2) ^ 2 - (y - 1) ^ 2 / 8 = 0 ↔ y - 1 = 2 * √2 * (x + 2) ∨ y - 1 = -(2 * √2) * (x + 2)) ∧
    ¬ ∃ x y : ℝ, (x + 2) ^ 2 - (y - 1) ^ 2 / 8 = 1 ∧ (y - 1 = 2 * √2 * (x + 2) ∨ y - 1 = -(2 * √2) * (x + 2)) := by
  have h2 : √(2:ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have K : ∀ x y : ℝ, (x + 2) ^ 2 - (y - 1) ^ 2 / 8 = 0 ↔ y - 1 = 2 * √2 * (x + 2) ∨ y - 1 = -(2 * √2) * (x + 2) := fun x y => by
    rw [neg_mul, ← sq_eq_sq_iff_eq_or_eq_neg]
    exact ⟨fun h => by linear_combination -8 * h - 4 * (x + 2) ^ 2 * h2, fun h => by linear_combination -h / 8 - (x + 2) ^ 2 / 2 * h2⟩
  exact ⟨by rw [div_one, koren8], K, fun ⟨x, y, h, hl⟩ => by linarith [(K x y).2 hl]⟩
/-- Naloga 3 a), b): a = 1, b = √8 = 2√2, e = √(1 + 8) = 3; temeni (−3, 1), (−1, 1) ležita na hiperboli; gorišči (−2 ∓ 3, 1) = (−5, 1), (1, 1): absolutna razlika
razdalj točke hiperbole do njiju je 2; smerna koeficienta asimptot sta ±b/a = ±2√2: asimptoti y − 1 = ±2√2(x + 2) hiperbole ne sekata.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3ab
besedilo: »Kvadrata imata nasprotna predznaka, zato je to hiperbola s središčem $S(-2, 1)$, $a = 1$ in $b = \sqrt8 = 2\sqrt2$. 3. a) $e = \sqrt{a^2 + b^2} = \sqrt{1 + 8} = 3$. Temeni sta $(-3, 1)$ in $(-1, 1)$, gorišči $F_1(-5, 1)$ in $F_2(1, 1)$. 4. b) Asimptoti: $y - 1 = 2\sqrt2\,(x + 2)$ in $y - 1 = -2\sqrt2\,(x + 2)$.« -/
theorem naloga3ab (x y : ℝ) (h : (x + 2) ^ 2 - (y - 1) ^ 2 / 8 = 1) : √(8:ℝ) = 2 * √2 ∧ √((1:ℝ) + 8) = 3 ∧
    ((-3:ℝ) + 2) ^ 2 - ((1:ℝ) - 1) ^ 2 / 8 = 1 ∧ ((-1:ℝ) + 2) ^ 2 - ((1:ℝ) - 1) ^ 2 / 8 = 1 ∧ |√((x - (-5)) ^ 2 + (y - 1) ^ 2) - √((x - 1) ^ 2 + (y - 1) ^ 2)| = 2 ∧
    ∀ u v : ℝ, (v - 1 = 2 * √2 * (u + 2) ∨ v - 1 = -(2 * √2) * (u + 2)) → (u + 2) ^ 2 - (v - 1) ^ 2 / 8 ≠ 1 := by
  have h8 := koren8
  have h3 : √((1:ℝ) + 8) = 3 := koren_je (by norm_num) (by norm_num)
  have hb : √(8:ℝ) ^ 2 = 8 := Real.sq_sqrt (by norm_num)
  refine ⟨h8, h3, by norm_num, by norm_num, ?_, fun u v hl => ?_⟩
  swap
  · have A := (asimptoti (-2) 1 1 (√8) (by positivity)).2 u v
      (by rw [div_one, h8, sub_neg_eq_add]; exact hl)
    rw [hb, sub_neg_eq_add, one_pow, div_one] at A; exact A
  have g := gorisci_hiperbole (-2) 1 1 (√8) x y (by norm_num) (by positivity)
    (by rw [hb]; linear_combination h)
  rw [hb, show (1:ℝ) ^ 2 + 8 = 1 + 8 by norm_num, h3] at g
  norm_num at g ⊢; exact g
example := naloga3ab 1 9 (by norm_num)
/-- Naloga 3 c): 8·(1 + 2)² − (y₁ − 1)² = 8 ↔ (y₁ − 1)² = 64 ↔ y₁ = −7 ∨ y₁ = 9; z y₁ > 1 ostane y₁ = 9, T₁(1, 9). Tangenta 3(x + 2) − 8(y − 1)/8 = 1 ↔ 3x + 6 − y +
1 = 1 ↔ y = 3x + 6.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3c
besedilo: »Pri $x_1 = 1$: $8 \cdot 3^2 - (y_1 - 1)^2 = 8$, torej $(y_1 - 1)^2 = 64$ in $y_1 - 1 = \pm 8$. Ker je $y_1 > 1$, je $y_1 = 9$ in $T_1(1, 9)$. 6. c) Tangenta v točki hiperbole: $\frac{(x_1 - x_0)(x - x_0)}{a^2} - \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$, torej $3(x + 2) - \frac{8(y - 1)}{8} = 1$. 7. c) Uredimo: $3x + 6 - y + 1 = 1$, tangenta je $y = 3x + 6$.« -/
theorem naloga3c (x y : ℝ) : (8 * (1 + 2) ^ 2 - (y - 1) ^ 2 = 8 ↔ y = -7 ∨ y = 9) ∧ ((8 * (1 + 2) ^ 2 - (y - 1) ^ 2 = 8 ∧ 1 < y) ↔ y = 9) ∧
    ((1 - (-2)) * (x - (-2)) / 1 ^ 2 - (9 - 1) * (y - 1) / 8 = 1 ↔ 3 * (x + 2) - 8 * (y - 1) / 8 = 1) ∧ (3 * (x + 2) - 8 * (y - 1) / 8 = 1 ↔ y = 3 * x + 6) := by
  have hy : 8 * (1 + 2) ^ 2 - (y - 1) ^ 2 = 8 ↔ y = -7 ∨ y = 9 := by
    rw [← kvadratna y (-7) 9 (-2) (-63) (by norm_num) (by norm_num)]; constructor <;> intro h <;> linear_combination -h
  refine ⟨hy, ⟨fun ⟨h, h1⟩ => (hy.1 h).resolve_left fun e => by linarith, fun h => ⟨hy.2 (.inr h), by rw [h]; norm_num⟩⟩, ?_, ?_⟩ <;> constructor <;> intro h <;>
    first | linear_combination h | linear_combination -h
/-- Naloga 3 c), korak 5: pri x₁ = 1 je y₁ − 1 = ±8, pogoj y₁ > 1 da y₁ = 9.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-tocka
besedilo: »c) Pri $x_1 = 1$: $8 \cdot 3^2 - (y_1 - 1)^2 = 8$, torej $(y_1 - 1)^2 = 64$ in $y_1 - 1 = \pm 8$. Ker je $y_1 > 1$, je $y_1 = 9$ in $T_1(1, 9)$.« -/
theorem naloga3_tocka (y : ℝ) : (8 * (1 + 2) ^ 2 - (y - 1) ^ 2 = 8 ↔ 8 * 3 ^ 2 - (y - 1) ^ 2 = 8) ∧ (8 * 3 ^ 2 - (y - 1) ^ 2 = 8 ↔ (y - 1) ^ 2 = 64) ∧
    ((y - 1) ^ 2 = 64 ↔ y - 1 = 8 ∨ y - 1 = -8) ∧ ((8 * 3 ^ 2 - (y - 1) ^ 2 = 8 ∧ 1 < y) ↔ y = 9) := by
  refine ⟨by norm_num, ⟨fun h => by linear_combination -h, fun h => by linear_combination -h⟩, ?_, ⟨fun ⟨h, h1⟩ => by nlinarith, fun h => by subst h; norm_num⟩⟩
  rw [show (64:ℝ) = 8 ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]
/-- Naloga 3 c), korak 6: pravilo za tangento hiperbole v T₁(1, 9) (x₀ = −2, y₀ = 1, a² = 1, b² = 8) da 3(x + 2) − 8(y − 1)/8 = 1; T₁ je edina skupna točka s
hiperbolo.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-tangenta
besedilo: »c) Tangenta v točki hiperbole: $\frac{(x_1 - x_0)(x - x_0)}{a^2} - \frac{(y_1 - y_0)(y - y_0)}{b^2} = 1$, torej $3(x + 2) - \frac{8(y - 1)}{8} = 1$.« -/
theorem naloga3_tangenta (x y : ℝ) : ((1 - (-2)) * (x - (-2)) / 1 ^ 2 - (9 - 1) * (y - 1) / √8 ^ 2 = 1 ↔ 3 * (x + 2) - 8 * (y - 1) / 8 = 1) ∧
    ((8 * (x + 2) ^ 2 - (y - 1) ^ 2 = 8 ∧ 3 * (x + 2) - 8 * (y - 1) / 8 = 1) ↔ (x = 1 ∧ y = 9)) := by
  constructor
  · rw [Real.sq_sqrt (by norm_num)]; constructor <;> intro h <;> linear_combination h
  · constructor
    · rintro ⟨h, hl⟩; obtain rfl : y = 3 * x + 6 := by linear_combination -hl
      (obtain rfl : x = 1 := by nlinarith [sq_nonneg (x - 1)]); norm_num
    · rintro ⟨rfl, rfl⟩; norm_num
/-- Naloga 3 c), korak 7: urejena enačba je y = 3x + 6; ta premica se hiperbole dotika v (1, 9).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-urejena
besedilo: »c) Uredimo: $3x + 6 - y + 1 = 1$, tangenta je $y = 3x + 6$.« -/
theorem naloga3_urejena : (∀ x y : ℝ, 3 * (x + 2) - 8 * (y - 1) / 8 = 1 ↔ 3 * x + 6 - y + 1 = 1) ∧
    (∀ x y : ℝ, 3 * x + 6 - y + 1 = 1 ↔ y = 3 * x + 6) ∧ Dotik (fun x y => 8 * (x + 2) ^ 2 - (y - 1) ^ 2 - 8) 3 6 1 9 := by
  refine ⟨fun x y => ?_, fun x y => ?_, by norm_num, -1, by norm_num, fun x => by ring⟩
  · constructor <;> intro h <;> linear_combination h
  · constructor <;> intro h <;> linear_combination -h
/-- Naloga 3 d), korak 8: vzporednica premice y = 3x + 6 je y = 3x + n; vstavitev v enačbo hiperbole.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-vstavitev
besedilo: »d) Vzporedna premica ima enačbo $y = 3x + n$, zato je $y - 1 = 3x + n - 1$. Vstavimo v $8(x + 2)^2 - (y - 1)^2 = 8$: $8x^2 + 32x + 32 - 9x^2 - 6(n - 1)x - (n - 1)^2 = 8$.« -/
theorem naloga3_vstavitev (x y n : ℝ) : (y = 3 * x + n ↔ y - 1 = 3 * x + n - 1) ∧
    (8 * (x + 2) ^ 2 - (3 * x + n - 1) ^ 2 = 8 ↔ 8 * x ^ 2 + 32 * x + 32 - 9 * x ^ 2 - 6 * (n - 1) * x - (n - 1) ^ 2 = 8) := by
  constructor <;> constructor <;> intro h <;> linear_combination h
/-- Naloga 3 d), korak 9: urejena enačba, pomnožena z −1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-urejena-n
besedilo: »d) Uredimo in pomnožimo z $-1$: $x^2 - (38 - 6n)x + (n - 1)^2 - 24 = 0$.« -/
theorem naloga3_urejena_n (x n : ℝ) : 8 * x ^ 2 + 32 * x + 32 - 9 * x ^ 2 - 6 * (n - 1) * x - (n - 1) ^ 2 = 8 ↔ x ^ 2 - (38 - 6 * n) * x + (n - 1) ^ 2 - 24 = 0 := by
  constructor <;> intro h <;> linear_combination -h
/-- Naloga 3 d), korak 10: diskriminanta in njeni ničli; to sta natanko vrednosti n, pri katerih ima enačba eno samo (dvojno) rešitev.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-diskriminanta
besedilo: »d) Diskriminanta: $D = (38 - 6n)^2 - 4\big((n - 1)^2 - 24\big) = 32n^2 - 448n + 1536 = 32(n - 6)(n - 8)$. Iz $D = 0$ sledi $n = 6$ (tangenta iz c) ali $n = 8$.« -/
theorem naloga3_diskriminanta (n : ℝ) : (38 - 6 * n) ^ 2 - 4 * ((n - 1) ^ 2 - 24) = 32 * n ^ 2 - 448 * n + 1536 ∧
    32 * n ^ 2 - 448 * n + 1536 = 32 * (n - 6) * (n - 8) ∧ ((38 - 6 * n) ^ 2 - 4 * ((n - 1) ^ 2 - 24) = 0 ↔ n = 6 ∨ n = 8) ∧
    ((∃! x : ℝ, x ^ 2 - (38 - 6 * n) * x + (n - 1) ^ 2 - 24 = 0) ↔ n = 6 ∨ n = 8) := by
  have hD : (38 - 6 * n) ^ 2 - 4 * ((n - 1) ^ 2 - 24) = 0 ↔ n = 6 ∨ n = 8 := by
    rw [show (38 - 6 * n) ^ 2 - 4 * ((n - 1) ^ 2 - 24) = 32 * ((n - 6) * (n - 8)) by ring]; simp [sub_eq_zero]
  refine ⟨by ring, by ring, hD, ?_⟩
  rw [← hD, existsUnique_congr (q := fun x => 1 * x ^ 2 + -(38 - 6 * n) * x + ((n - 1) ^ 2 - 24) = 0) fun x => by
    constructor <;> intro h <;> linear_combination h, edina_iff one_ne_zero]
  constructor <;> intro h <;> linear_combination h
/-- Naloga 3 d): z y = 3x + n je 8(x + 2)² − (3x + n − 1)² − 8 = −(x² − (38 − 6n)x + (n − 1)² − 24); D = (38 − 6n)² − 4((n − 1)² − 24) = 32n² − 448n + 1536 = 32(n −
6)(n − 8), D = 0 ↔ n = 6 ∨ n = 8; pri n = 8 je x² + 10x + 25 = 0 z dvojno rešitvijo x = −5, y = 3·(−5) + 8 = −7.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3d
besedilo: »Vzporedna premica ima enačbo $y = 3x + n$, zato je $y - 1 = 3x + n - 1$. Vstavimo v $8(x + 2)^2 - (y - 1)^2 = 8$: $8x^2 + 32x + 32 - 9x^2 - 6(n - 1)x - (n - 1)^2 = 8$. 9. d) Uredimo in pomnožimo z $-1$: $x^2 - (38 - 6n)x + (n - 1)^2 - 24 = 0$. 10. d) Diskriminanta: $D = (38 - 6n)^2 - 4\big((n - 1)^2 - 24\big) = 32n^2 - 448n + 1536 = 32(n - 6)(n - 8)$. Iz $D = 0$ sledi $n = 6$ (tangenta iz c) ali $n = 8$. 11. d) Pri $n = 8$ je enačba $x^2 + 10x + 25 = 0$, dvojna rešitev $x = -5$, $y = 3 \cdot (-5) + 8 = -7$.« -/
theorem naloga3d : (∀ x n : ℝ, 8 * (x + 2) ^ 2 - (3 * x + n - 1) ^ 2 - 8 = -(x ^ 2 - (38 - 6 * n) * x + (n - 1) ^ 2 - 24)) ∧
    (∀ n : ℝ, (38 - 6 * n) ^ 2 - 4 * ((n - 1) ^ 2 - 24) = 32 * n ^ 2 - 448 * n + 1536) ∧ (∀ n : ℝ, 32 * n ^ 2 - 448 * n + 1536 = 32 * (n - 6) * (n - 8)) ∧
    (∀ n : ℝ, 32 * (n - 6) * (n - 8) = 0 ↔ n = 6 ∨ n = 8) ∧ (∀ x : ℝ, x ^ 2 - (38 - 6 * 8) * x + (8 - 1) ^ 2 - 24 = x ^ 2 + 10 * x + 25) ∧
    (∀ x : ℝ, x ^ 2 + 10 * x + 25 = 0 ↔ x = -5) ∧ 3 * (-5:ℝ) + 8 = -7 ∧ 8 * ((-5:ℝ) + 2) ^ 2 - (-7 - 1) ^ 2 = 8 := by
  refine ⟨fun x n => by ring, fun n => by ring, fun n => by ring, fun n => ?_, fun x => by ring,
    fun x => ?_, by norm_num, by norm_num⟩
  · rw [mul_assoc, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]; norm_num
  · rw [kvadratna x (-5) (-5) _ _ (by norm_num) (by norm_num), or_self]
/-- Naloga 3 d), korak 11: pri n = 8 je dvojna rešitev x = −5, y = −7; premica y = 3x + 8 se hiperbole dotika v (−5, −7).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-dotikalisce
besedilo: »d) Pri $n = 8$ je enačba $x^2 + 10x + 25 = 0$, dvojna rešitev $x = -5$, $y = 3 \cdot (-5) + 8 = -7$.« -/
theorem naloga3_dotikalisce : (∀ x : ℝ, x ^ 2 - (38 - 6 * 8) * x + (8 - 1) ^ 2 - 24 = x ^ 2 + 10 * x + 25) ∧ (∀ x : ℝ, x ^ 2 + 10 * x + 25 = 0 ↔ x = -5) ∧
    3 * (-5:ℝ) + 8 = -7 ∧ Dotik (fun x y => 8 * (x + 2) ^ 2 - (y - 1) ^ 2 - 8) 3 8 (-5) (-7) :=
  ⟨naloga3d.2.2.2.2.1, naloga3d.2.2.2.2.2.1, by norm_num, by norm_num, -1, by norm_num, fun x => by ring⟩
/-- Naloga 3, točkovanje (drugi postopek): hiperbola je simetrična glede na S(−2, 1), zrcalna slika T₁(1, 9) je (−5, −7), tangenta v njej ima smerni koeficient 3.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-simetrija
besedilo: »dotikališče je zrcalna slika točke $T_1$ čez središče $S$, tangenta skozi to točko ima smerni koeficient $3$.« -/
theorem naloga3_simetrija : (∀ x y : ℝ, 8 * (x + 2) ^ 2 - (y - 1) ^ 2 = 8 ↔ 8 * (2 * (-2) - x + 2) ^ 2 - (2 * 1 - y - 1) ^ 2 = 8) ∧
    midpoint ℝ ((1, 9) : ℝ × ℝ) (-5, -7) = (-2, 1) ∧ ∃ n, Dotik (fun x y => 8 * (x + 2) ^ 2 - (y - 1) ^ 2 - 8) 3 n (-5) (-7) :=
  ⟨fun x y => by constructor <;> intro h <;> linear_combination h, by norm_num [midpoint_eq_smul_add], 8, naloga3_dotikalisce.2.2.2⟩
/-- Naloga 3, odgovor c) in d): tangenta y = 3x + 6 ima s hiperbolo edino skupno točko T₁(1, 9), vzporedna tangenta y = 3x + 8 pa (−5, −7), ki je zrcalna slika T₁
čez središče S(−2, 1) (2·(−2) − 1 = −5, 2·1 − 9 = −7).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#naloga3-odgovor
besedilo: »c) $T_1(1, 9)$, tangenta $y = 3x + 6$; d) tangenta $y = 3x + 8$ z dotikališčem $(-5, -7)$.« -/
theorem naloga3_odgovor : (∀ x y : ℝ, (8 * (x + 2) ^ 2 - (y - 1) ^ 2 = 8 ∧ y = 3 * x + 6) ↔ (x = 1 ∧ y = 9)) ∧
    (∀ x y : ℝ, (8 * (x + 2) ^ 2 - (y - 1) ^ 2 = 8 ∧ y = 3 * x + 8) ↔ (x = -5 ∧ y = -7)) ∧ 2 * (-2:ℝ) - 1 = -5 ∧ 2 * (1:ℝ) - 9 = -7 := by
  refine ⟨fun x y => ⟨?_, by rintro ⟨rfl, rfl⟩; norm_num⟩, fun x y => ⟨?_, by rintro ⟨rfl, rfl⟩; norm_num⟩, by norm_num, by norm_num⟩ <;> rintro ⟨h, rfl⟩
  · (obtain rfl : x = 1 := by nlinarith [sq_nonneg (x - 1)]); norm_num
  · (obtain rfl : x = -5 := by nlinarith [sq_nonneg (x + 5)]); norm_num

/-! ## Preveri se -/
/-- Preveri se, vprašanje 1: (x − 1)²/4 + (y + 2)²/9 = 1 je elipsa s središčem (1, −2); x² + 4y² − 2x = 3 ↔ (x − 1)² + 4y² = 4; x² + y² + 6y = 0 ↔ x² + (y + 3)² = 9
(krožnica); 4x² − y² + 8x = 0 ↔ 4(x + 1)² − y² = 4 ↔ (x + 1)² − y²/4 = 1 (hiperbola).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz1-oblike
besedilo: »Iz $4x^2 - y^2 + 8x = 0$ dobiš $4(x + 1)^2 - y^2 = 4$ oziroma $(x + 1)^2 - \frac{y^2}{4} = 1$.« -/
theorem kviz1_oblike (x y : ℝ) : (x ^ 2 + 4 * y ^ 2 - 2 * x = 3 ↔ (x - 1) ^ 2 + 4 * y ^ 2 = 4) ∧ (x ^ 2 + y ^ 2 + 6 * y = 0 ↔ x ^ 2 + (y + 3) ^ 2 = 9) ∧
    (4 * x ^ 2 - y ^ 2 + 8 * x = 0 ↔ 4 * (x + 1) ^ 2 - y ^ 2 = 4) ∧ (4 * (x + 1) ^ 2 - y ^ 2 = 4 ↔ (x + 1) ^ 2 - y ^ 2 / 4 = 1) := by
  refine ⟨⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h / 4, fun h => by linear_combination 4 * h⟩⟩
/-- Preveri se 1, drugi odgovor ni izjema: x² + 4y² − 2x = 3 je elipsa s središčem (1, 0) in polosema 2 in 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz1-elipsa
besedilo: »Po dopolnjevanju je $(x - 1)^2 + 4y^2 = 4$: kvadrata z enakim predznakom, torej elipsa.« -/
theorem kviz1_elipsa (x y : ℝ) : (x ^ 2 + 4 * y ^ 2 - 2 * x = 3 ↔ (x - 1) ^ 2 + 4 * y ^ 2 = 4) ∧ ((x - 1) ^ 2 + 4 * y ^ 2 = 4 ↔ Elipsa 1 0 2 1 x y) := by
  refine ⟨(kviz1_oblike x y).1, ?_⟩
  exact ⟨fun h => by unfold Elipsa; linear_combination h / 4, fun h => by unfold Elipsa at h; linear_combination 4 * h⟩
/-- Preveri se 1: x² + y² + 6y = 0 je krožnica s središčem (0, −3) in polmerom 3, torej elipsa z a = b = 3.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz1-kroznica
besedilo: »To je $x^2 + (y + 3)^2 = 9$: krožnica, poseben primer elipse.« -/
theorem kviz1_kroznica (x y : ℝ) : (x ^ 2 + y ^ 2 + 6 * y = 0 ↔ x ^ 2 + (y + 3) ^ 2 = 9) ∧ (x ^ 2 + (y + 3) ^ 2 = 9 ↔ raz x y 0 (-3) = 3) ∧
    (x ^ 2 + (y + 3) ^ 2 = 9 ↔ Elipsa 0 (-3) 3 3 x y) := by
  have h : x ^ 2 + (y + 3) ^ 2 = 9 ↔ Elipsa 0 (-3) 3 3 x y := by
    exact ⟨fun h => by unfold Elipsa; linear_combination h / 9, fun h => by unfold Elipsa at h; linear_combination 9 * h⟩
  exact ⟨(kviz1_oblike x y).2.1, h.trans (povzetek_kroznica 0 (-3) 3 x y (by norm_num)), h⟩
/-- Preveri se, vprašanje 1 (pravilni odgovor): krivulja 4x² − y² + 8x = 0 ni nobena elipsa (in zato tudi ne krožnica): ima točke s poljubno veliko absciso, elipsa
pa je omejena.
pomozno – razlaga kviza trdi »hiperbola«, ta izrek dokaže le, da krivulja ni elipsa; preoblikovanje iz razlage je
kviz1_preoblikovanje -/
theorem kviz1_ni_elipsa : ¬ ∃ x₀ y₀ a b : ℝ, a ≠ 0 ∧ ∀ x y : ℝ, (4 * x ^ 2 - y ^ 2 + 8 * x = 0 ↔ (x - x₀) ^ 2 / a ^ 2 + (y - y₀) ^ 2 / b ^ 2 = 1) := by
  rintro ⟨x₀, y₀, a, b, ha, h⟩
  set X := |x₀| + |a| + 1 with hX
  have hX0 : 0 ≤ X := by positivity
  have hY : √(4 * X ^ 2 + 8 * X) ^ 2 = 4 * X ^ 2 + 8 * X := Real.sq_sqrt (by positivity)
  have he := (h X (√(4 * X ^ 2 + 8 * X))).1 (by rw [hY]; ring)
  have h1 : (X - x₀) ^ 2 / a ^ 2 ≤ 1 := by have := div_nonneg (sq_nonneg (√(4 * X ^ 2 + 8 * X) - y₀)) (sq_nonneg b); linarith
  rw [div_le_one (by positivity)] at h1
  have h2 : |a| + 1 ≤ X - x₀ := by rw [hX]; linarith [le_abs_self x₀]
  nlinarith [abs_nonneg a, sq_abs a]
/-- Preveri se, vprašanje 1, razlaga: 4x² − y² + 8x = 0 ⟺ 4(x + 1)² − y² = 4 ⟺ (x + 1)² − y²/4 = 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz1-preoblikovanje
besedilo: »Iz $4x^2 - y^2 + 8x = 0$ dobiš $4(x + 1)^2 - y^2 = 4$ oziroma $(x + 1)^2 - \frac{y^2}{4} = 1$.« -/
theorem kviz1_preoblikovanje (x y : ℝ) : (4 * x ^ 2 - y ^ 2 + 8 * x = 0 ↔ 4 * (x + 1) ^ 2 - y ^ 2 = 4) ∧
    (4 * (x + 1) ^ 2 - y ^ 2 = 4 ↔ (x + 1) ^ 2 - y ^ 2 / 4 = 1) :=
  ⟨⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h / 4, fun h => by linear_combination 4 * h⟩⟩
/-- Preveri se, vprašanje 2: z grafa a = 5, b = 3 ((5, 0) in (0, 3) ležita na x²/25 + y²/9 = 1), e = √(25 − 9) = 4; po premiku za 3 v levo in 2 navzgor je desno
gorišče (−3 + 4, 2) = (1, 2), abscisa 1 (napačni 4, 7 in √34 − 3 niso 1).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz2
besedilo: »Z grafa: $a = 5$, $b = 3$, $e = \sqrt{25 - 9} = 4$. Desno gorišče je bilo $(4, 0)$, po premiku je $(-3 + 4, 2) = (1, 2)$.« -/
theorem kviz2 : (5:ℝ) ^ 2 / 25 + 0 ^ 2 / 9 = 1 ∧ (0:ℝ) ^ 2 / 25 + 3 ^ 2 / 9 = 1 ∧ √((5:ℝ) ^ 2 - 3 ^ 2) = 4 ∧ -3 + √((25:ℝ) - 9) = 1 ∧ (0:ℝ) + 4 - 3 = 1 := by
  have h4 : √((25:ℝ) - 9) = 4 := koren_je (by norm_num) (by norm_num)
  exact ⟨by norm_num, by norm_num, koren_je (by norm_num) (by norm_num), by rw [h4]; norm_num, by norm_num⟩
/-- Preveri se 2, odgovor 4: (4, 0) je desno gorišče elipse pred premikom (e = 4); premik za 3 v levo da absciso 4 − 3 = 1, ne 4.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz2-pred-premikom
besedilo: »To je abscisa gorišča pred premikom, $e = \sqrt{25 - 9} = 4$. Premik v levo jo zmanjša za $3$.« -/
theorem kviz2_pred_premikom : √((25:ℝ) - 9) = 4 ∧ (∀ x y, Elipsa 0 0 5 3 x y ↔ raz x y (0 - 4) 0 + raz x y (0 + 4) 0 = 2 * 5) ∧ (4:ℝ) - 3 = 1 ∧ (4:ℝ) ≠ 1 :=
  ⟨koren_je (by norm_num) (by norm_num), fun _ _ => el_raz (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num⟩
/-- Preveri se 2, odgovor 7: premik za 3 v levo in 2 navzgor da x₀ = −3 z gorišči (−7, 2) in (1, 2); 7 = 3 + 4 je abscisa pri premiku v desno, ne 1.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz2-desno
besedilo: »Premaknil si v desno. Premik v levo pomeni $x_0 = -3$.« -/
theorem kviz2_desno : (∀ x y, Elipsa 0 0 5 3 (x + 3) (y - 2) ↔ Elipsa (-3) 2 5 3 x y) ∧
    (∀ x y, Elipsa (-3) 2 5 3 x y ↔ raz x y (-3 - 4) 2 + raz x y (-3 + 4) 2 = 2 * 5) ∧ (3:ℝ) + 4 = 7 ∧ (-3:ℝ) + 4 = 1 ∧ (7:ℝ) ≠ 1 :=
  ⟨fun x y => by simp [Elipsa], fun _ _ => el_raz (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num, by norm_num⟩
/-- Preveri se, vprašanje 3: (x² − 6x) + 4(y² + 2y) = −9 ↔ (x − 3)² − 9 + 4(y + 1)² − 4 = −9 ↔ (x − 3)² + 4(y + 1)² = 4 ↔ (x − 3)²/4 + (y + 1)² = 1; c = −9 + 9 + 4 =
4 je edina vrednost, pri kateri oblika (x − 3)² + 4(y + 1)² = c velja za vse točke.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz3
besedilo: »$(x^2 - 6x) + 4(y^2 + 2y) = -9$, nato $(x - 3)^2 - 9 + 4(y + 1)^2 - 4 = -9$, torej $c = -9 + 9 + 4 = 4$. Po deljenju s $4$: $\frac{(x - 3)^2}{4} + (y + 1)^2 = 1$, elipsa s središčem $(3, -1)$.« -/
theorem kviz3 : (∀ x y : ℝ, x ^ 2 + 4 * y ^ 2 - 6 * x + 8 * y + 9 = 0 ↔ (x ^ 2 - 6 * x) + 4 * (y ^ 2 + 2 * y) = -9) ∧
    (∀ x y : ℝ, (x ^ 2 - 6 * x) + 4 * (y ^ 2 + 2 * y) = -9 ↔ (x - 3) ^ 2 - 9 + 4 * (y + 1) ^ 2 - 4 = -9) ∧
    (∀ x y : ℝ, (x - 3) ^ 2 - 9 + 4 * (y + 1) ^ 2 - 4 = -9 ↔ (x - 3) ^ 2 + 4 * (y + 1) ^ 2 = 4) ∧
    (∀ x y : ℝ, (x - 3) ^ 2 + 4 * (y + 1) ^ 2 = 4 ↔ (x - 3) ^ 2 / 4 + (y + 1) ^ 2 = 1) ∧ (-9:ℝ) + 9 + 4 = 4 ∧
    ∀ c : ℝ, (∀ x y : ℝ, x ^ 2 + 4 * y ^ 2 - 6 * x + 8 * y + 9 = 0 ↔ (x - 3) ^ 2 + 4 * (y + 1) ^ 2 = c) ↔ c = 4 := by
  refine ⟨fun x y => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    fun x y => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    fun x y => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    fun x y => ⟨fun h => by linear_combination h / 4, fun h => by linear_combination 4 * h⟩,
    by norm_num, fun c => ⟨fun h => ?_, fun hc x y => ?_⟩⟩
  · have := (h 5 (-1)).1 (by norm_num); norm_num at this; linarith
  · subst hc; exact ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
/-- Preveri se 3, odgovor 1: 4(y + 1)² = 4y² + 8y + 4; z odštetim 1 namesto 4 bi bilo −9 + 9 + 1 = 1, oblika s c = 1 pa ne opiše iste krivulje (točka (5, −1)).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz3-odgovor1
besedilo: »Pri $4(y^2 + 2y)$ si odštel le $1$. Ker $4(y + 1)^2 = 4y^2 + 8y + 4$, moraš odšteti $4$.« -/
theorem kviz3_odgovor1 : (∀ y : ℝ, 4 * (y + 1) ^ 2 = 4 * y ^ 2 + 8 * y + 4) ∧ (∀ y : ℝ, 4 * (y ^ 2 + 2 * y) = 4 * (y + 1) ^ 2 - 4) ∧ (-9:ℝ) + 9 + 1 = 1 ∧
    ¬ ∀ x y : ℝ, x ^ 2 + 4 * y ^ 2 - 6 * x + 8 * y + 9 = 0 ↔ (x - 3) ^ 2 + 4 * (y + 1) ^ 2 = 1 :=
  ⟨fun y => by ring, fun y => by ring, by norm_num, fun h => by have := (h 5 (-1)).1 (by norm_num); norm_num at this⟩
/-- Preveri se 3, odgovor −22: −9 in −4 z leve postaneta +9 in +4 na desni; z obdržanima predznakoma bi bilo −9 − 9 − 4 = −22, taka krivulja nima točk.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz3-odgovor2
besedilo: »Pri prenosu na desno si obdržal predznaka: $-9$ in $-4$ na levi postaneta $+9$ in $+4$ na desni.« -/
theorem kviz3_odgovor2 : (∀ x y : ℝ, (x - 3) ^ 2 - 9 + 4 * (y + 1) ^ 2 - 4 = -9 ↔ (x - 3) ^ 2 + 4 * (y + 1) ^ 2 = -9 + 9 + 4) ∧ (-9:ℝ) - 9 - 4 = -22 ∧
    ¬ ∃ x y : ℝ, (x - 3) ^ 2 + 4 * (y + 1) ^ 2 = -22 := by
  refine ⟨fun x y => ?_, by norm_num, fun ⟨x, y, h⟩ => by nlinarith [sq_nonneg (x - 3), sq_nonneg (y + 1)]⟩
  constructor <;> intro h <;> linear_combination h
/-- Preveri se, vprašanje 4: x − 2y = 6 in x² + 4y² = 20 ↔ (x, y) = (4, −1) ali (2, −2) (prek (2y + 6)² + 4y² − 20 = 8(y² + 3y + 2) in y = −1 ali y = −2); bližje osi
y je (2, −2), abscisa 2.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz4
besedilo: »Iz premice $x = 2y + 6$. Vstavimo: $(2y + 6)^2 + 4y^2 = 20$, torej $8y^2 + 24y + 16 = 0$ oziroma $y^2 + 3y + 2 = 0$. Rešitvi $y = -1$ in $y = -2$ dasta $x = 4$ in $x = 2$. Presečišči sta $(4, -1)$ in $(2, -2)$; bližje osi $y$ je $(2, -2)$.« -/
theorem kviz4 : (∀ y : ℝ, (2 * y + 6) ^ 2 + 4 * y ^ 2 - 20 = 8 * (y ^ 2 + 3 * y + 2)) ∧ (∀ y : ℝ, y ^ 2 + 3 * y + 2 = 0 ↔ y = -1 ∨ y = -2) ∧
    2 * (-1:ℝ) + 6 = 4 ∧ 2 * (-2:ℝ) + 6 = 2 ∧ (4:ℝ) ^ 2 + 4 * (-1) ^ 2 = 20 ∧ (2:ℝ) ^ 2 + 4 * (-2) ^ 2 = 20 ∧
    (∀ x y : ℝ, (x - 2 * y = 6 ∧ x ^ 2 + 4 * y ^ 2 = 20) ↔ (x = 4 ∧ y = -1) ∨ (x = 2 ∧ y = -2)) ∧ |(2:ℝ)| < |(4:ℝ)| := by
  have hq : ∀ y : ℝ, y ^ 2 + 3 * y + 2 = 0 ↔ y = -1 ∨ y = -2 := fun y => kvadratna y (-1) (-2) 3 2 (by norm_num) (by norm_num)
  refine ⟨fun y => by ring, hq, by norm_num, by norm_num, by norm_num, by norm_num, fun x y => ⟨?_, by rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num⟩, by norm_num⟩
  rintro ⟨hl, h⟩; obtain rfl : x = 2 * y + 6 := by linarith
  rcases (hq y).1 (by linear_combination h / 8) with rfl | rfl <;> norm_num
/-- Preveri se, vprašanje 5: z y = x + n v (y − 1)² = 4(x + 2) dobimo x² + (2n − 6)x + (n − 1)² − 8 = 0, D = (2n − 6)² − 4((n − 1)² − 8) = −16n + 64; premica je
tangenta (dvojna rešitev) natanko pri n = 4, dotikališče (−1, 3). Premica y = x + 3 skozi teme (−2, 1) parabolo seka še v (2, 5).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz5
besedilo: »Vstaviš $y = x + n$: $x^2 + (2n - 6)x + (n - 1)^2 - 8 = 0$. $D = (2n - 6)^2 - 4\big((n - 1)^2 - 8\big) = -16n + 64 = 0$, torej $n = 4$. Dotikališče je $(-1, 3)$.« -/
theorem kviz5 : (∀ x n : ℝ, (x + n - 1) ^ 2 - 4 * (x + 2) = x ^ 2 + (2 * n - 6) * x + ((n - 1) ^ 2 - 8)) ∧
    (∀ n : ℝ, (2 * n - 6) ^ 2 - 4 * ((n - 1) ^ 2 - 8) = -16 * n + 64) ∧ (∀ n : ℝ, (∃! x : ℝ, (x + n - 1) ^ 2 = 4 * (x + 2)) ↔ n = 4) ∧
    (∀ x y : ℝ, ((y - 1) ^ 2 = 4 * (x + 2) ∧ y = x + 4) ↔ (x = -1 ∧ y = 3)) ∧
    (∀ x y : ℝ, ((y - 1) ^ 2 = 4 * (x + 2) ∧ y = x + 3) ↔ (x = -2 ∧ y = 1) ∨ (x = 2 ∧ y = 5)) := by
  refine ⟨fun x n => by ring, fun n => by ring, fun n => ?_, fun x y => ⟨?_, by rintro ⟨rfl, rfl⟩; norm_num⟩,
    fun x y => ⟨?_, by rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num⟩⟩
  · rw [existsUnique_congr (q := fun x => 1 * x ^ 2 + (2 * n - 6) * x + ((n - 1) ^ 2 - 8) = 0) fun x => by
      constructor <;> intro h <;> linear_combination h, edina_iff one_ne_zero]
    constructor <;> intro h <;> linarith
  · rintro ⟨h, rfl⟩; (obtain rfl : x = -1 := by nlinarith [sq_nonneg (x + 1)]); norm_num
  · rintro ⟨h, rfl⟩; rcases (kvadratna x (-2) 2 0 (-4) (by norm_num) (by norm_num)).1 (by linear_combination h) with rfl | rfl <;> norm_num
/-- Preveri se 5, odgovor −4: −16n + 64 = 0 ima edino rešitev n = 4; pri n = −4 je D = 128 > 0 in premica y = x − 4 ni tangenta.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz5-predznak
besedilo: »Pri diskriminanti si zamenjal predznak. Iz $-16n + 64 = 0$ sledi $n = 4$.« -/
theorem kviz5_predznak : (∀ n : ℝ, -16 * n + 64 = 0 ↔ n = 4) ∧ -16 * (-4:ℝ) + 64 = 128 ∧ ¬ ∃! x : ℝ, (x + -4 - 1) ^ 2 = 4 * (x + 2) :=
  ⟨fun n => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, fun h => by have := (kviz5.2.2.1 (-4)).1 h; norm_num at this⟩
/-- Preveri se 6: kvadratna enačba, ki jo da vstavitev premice, ima eno samo rešitev natanko pri D = 0; tedaj je abscisa dotikališča −B/(2A).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz6
besedilo: »Tangenta ima s stožnico eno samo skupno točko, zato mora imeti kvadratna enačba dvojno rešitev, torej $D = 0$. Šele ko poznaš $n$, izračunaš dotikališče.« -/
theorem kviz6 (A B C : ℝ) (hA : A ≠ 0) : ((∃! x : ℝ, A * x ^ 2 + B * x + C = 0) ↔ B ^ 2 - 4 * A * C = 0) ∧
    (B ^ 2 - 4 * A * C = 0 ↔ ∀ x : ℝ, A * x ^ 2 + B * x + C = 0 ↔ x = -B / (2 * A)) := by
  refine ⟨edina_iff hA, fun h x => by rw [pow_two]; exact (lega_po_diskriminanti A B C hA).2.1 h x, fun h => (edina_iff hA).1 ⟨_, (h _).2 rfl, fun x hx => (h x).1 hx⟩⟩
example := kviz6 1 (-10) 25 one_ne_zero
/-- Razlaga 4: pri hiperboli z desno stranjo 0 dobimo dve premici skozi središče.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#hiperbola-desna-nic
besedilo: »Pri hiperboli mora biti desna stran različna od $0$, sicer dobimo dve premici.« -/
theorem hiperbola_desna_nic {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (x₀ y₀ x y : ℝ) :
    (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 = 0 ↔
      y - y₀ = b / a * (x - x₀) ∨ y - y₀ = -(b / a) * (x - x₀) := by
  have e : (x - x₀) ^ 2 / a ^ 2 - (y - y₀) ^ 2 / b ^ 2 =
      -((y - y₀ - b / a * (x - x₀)) * (y - y₀ + b / a * (x - x₀))) / b ^ 2 := by field_simp; ring
  rw [e, div_eq_zero_iff, neg_eq_zero, mul_eq_zero, or_iff_left (by positivity)]
  constructor <;> rintro (h | h)
  · exact .inl (by linarith)
  · exact .inr (by linarith)
  · exact .inl (by linarith)
  · exact .inr (by linarith)
example : ((4 : ℝ) - 1) ^ 2 / 3 ^ 2 - (4 - 2) ^ 2 / 2 ^ 2 = 0 :=
  (hiperbola_desna_nic (by norm_num : (0 : ℝ) < 3) (by norm_num : (0 : ℝ) < 2) 1 2 4 4).2 (.inl (by norm_num))
/-- Razlaga 4: po dopolnjevanju mora biti pri elipsi desna stran pozitivna: A(x − x₀)² + B(y − y₀)² = c z A, B > 0 in c < 0 nima nobene točke (c = 0 da le središče).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#desna-stran-elipse
besedilo: »Po dopolnjevanju mora biti pri elipsi desna stran pozitivna, sicer krivulje ni, tako kot pri krožnici.« -/
theorem desna_stran_elipse (x₀ y₀ A B c : ℝ) (hA : 0 < A) (hB : 0 < B) : (c < 0 → ∀ x y : ℝ, A * (x - x₀) ^ 2 + B * (y - y₀) ^ 2 ≠ c) ∧
    (∀ x y : ℝ, A * (x - x₀) ^ 2 + B * (y - y₀) ^ 2 = 0 ↔ x = x₀ ∧ y = y₀) := by
  refine ⟨fun hc x y h => by nlinarith [sq_nonneg (x - x₀), sq_nonneg (y - y₀)], fun x y => ⟨fun h => ?_, ?_⟩⟩
  · obtain ⟨h1, h2⟩ := (add_eq_zero_iff_of_nonneg (by positivity) (by positivity)).1 h
    simp [hA.ne', hB.ne', sub_eq_zero] at h1 h2
    exact ⟨h1, h2⟩
  · rintro ⟨rfl, rfl⟩; simp
example := desna_stran_elipse 2 (-3) 4 9 (-1) (by norm_num) (by norm_num)
/-- Preveri se, vprašanje 2 (napačni odgovor 2,83): √(25 + 9) − 3 = √34 − 3 ≈ 2,83. Elipsa s središčem (−3, 2) ter a = 5, b = 3 ima gorišči
(−3 ∓ √(5² − 3²), 2) (vsota razdalj 2·5), √(5² + 3²) pa je drugo število.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#kviz2-napacni
besedilo: »To je $\sqrt{34} - 3$. Pri elipsi je $e = \sqrt{a^2 - b^2}$, ne $\sqrt{a^2 + b^2}$.« -/
theorem kviz2_napacni : |√((25:ℝ) + 9) - 3 - 2.83| < 0.005 ∧
    (∀ x y : ℝ, Elipsa (-3) 2 5 3 x y ↔ raz x y (-3 - √(5 ^ 2 - 3 ^ 2)) 2 + raz x y (-3 + √(5 ^ 2 - 3 ^ 2)) 2 = 2 * 5) ∧
    √((25:ℝ) + 9) ≠ √(5 ^ 2 - 3 ^ 2) := by
  have h1 : (5.826:ℝ) < √(25 + 9) := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h2 : √((25:ℝ) + 9) < 5.834 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith, fun x y => ?_, fun h => ?_⟩
  · exact el_raz (by norm_num) (by norm_num) (Real.sqrt_nonneg _) (Real.sq_sqrt (by norm_num))
  · rw [Real.sqrt_inj (by norm_num) (by norm_num)] at h; norm_num at h

/-! ## Blok RACUN -/
/-- Blok RACUN, vrstice `enako` (polinomske identitete).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#racun-enako
besedilo: »torej $\frac{1{,}8(x - 2)}{9} + \frac{1{,}6(y + 3)}{4} = 1$ oziroma $0{,}2(x - 2) + 0{,}4(y + 3) = 1$.« -/
theorem racun_enako (x y u m n : ℝ) : 4 * (x - 2) ^ 2 + 9 * (y + 3) ^ 2 - 36 = 4 * x ^ 2 + 9 * y ^ 2 - 16 * x + 54 * y + 61 ∧
    9 * (x - 2) ^ 2 - 16 * (y + 1) ^ 2 - 144 = 9 * x ^ 2 - 16 * y ^ 2 - 36 * x - 32 * y - 124 ∧ (y - 2) ^ 2 - 8 * (x - 3) = y ^ 2 - 4 * y - 8 * x + 28 ∧
    (x + 1 - 2) ^ 2 - 8 * (x - 3) = (x - 5) ^ 2 ∧ 4 * (4 * u ^ 2 + 9 * (u / 2 + m) ^ 2 - 144) = 25 * u ^ 2 + 36 * m * u + 36 * m ^ 2 - 576 ∧
    (36 * m) ^ 2 - 4 * 25 * (36 * m ^ 2 - 576) = 57600 - 2304 * m ^ 2 ∧ 5 * ((0.2:ℝ) * (x - 2) + 0.4 * (y + 3) - 1) = x + 2 * y - 1 ∧
    4 * (x + 1) ^ 2 - 4 - y ^ 2 = 4 * x ^ 2 - y ^ 2 + 8 * x ∧ (x - 3) ^ 2 + 4 * (y + 1) ^ 2 - 4 = x ^ 2 + 4 * y ^ 2 - 6 * x + 8 * y + 9 ∧
    16 * (x + 1) ^ 2 + 25 * (y - 2) ^ 2 - 400 = 16 * x ^ 2 + 25 * y ^ 2 + 32 * x - 100 * y - 284 ∧
    25 * (x - 1) ^ 2 + 9 * (y + 2) ^ 2 - 225 = 25 * x ^ 2 + 9 * y ^ 2 - 50 * x + 36 * y - 164 ∧
    8 * (x + 2) ^ 2 - (y - 1) ^ 2 - 8 = 8 * x ^ 2 - y ^ 2 + 32 * x + 2 * y + 23 ∧ 3 * (x + 2) - (y - 1) - 1 = 3 * x - y + 6 ∧
    8 * (x + 2) ^ 2 - (3 * x + n - 1) ^ 2 - 8 = -(x ^ 2 - (38 - 6 * n) * x + (n - 1) ^ 2 - 24) ∧ (38 - 6 * n) ^ 2 - 4 * ((n - 1) ^ 2 - 24) = 32 * (n - 6) * (n - 8) ∧
    x ^ 2 + 4 * (x / 2 + 1) ^ 2 - 100 = 2 * (x ^ 2 + 2 * x - 48) ∧ (2 * y + 6) ^ 2 + 4 * y ^ 2 - 20 = 8 * (y ^ 2 + 3 * y + 2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring
/-- Blok RACUN, vrstice `vrednost` (vrstica s korenom √(9 − 4) = √5 je v `primer1_gorisci`, √(25 − 9) = 4 v `naloga2b`, −3 + √(25 − 9) = 1 in √(5² − 3²) = 4 v
`kviz2`, √(1 + 8) = 3 v `naloga3ab`).
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#racun-vrednost
besedilo: »Konstante prenesemo na desno: $-61 + 16 + 81 = 36$« -/
theorem racun_vrednost : (-61:ℝ) + 16 + 81 = 36 ∧ √((16:ℝ) + 9) = 5 ∧ (3.6:ℝ) ^ 2 / 36 + 3.2 ^ 2 / 16 = 1 ∧
    (1.8:ℝ) ^ 2 / 9 + 1.6 ^ 2 / 4 = 1 ∧ (14:ℝ) / 5 + 4 / 5 = 18 / 5 ∧ 8 * ((-5:ℝ) + 2) ^ 2 - (-7 - 1) ^ 2 = 8 ∧
    (2:ℝ) ^ 2 + 4 * 48 = 196 ∧ (6:ℝ) / 2 + 1 = 4 ∧ (-8:ℝ) / 2 + 1 = -3 ∧ (36:ℝ) / 100 + 16 / 25 = 1 ∧
    (-8:ℝ) ^ 2 / 100 + (-3) ^ 2 / 25 = 1 ∧ 2 * (-2:ℝ) + 6 = 2 ∧ 2 * (-1:ℝ) + 6 = 4 ∧
    (2:ℝ) ^ 2 + 4 * (-2) ^ 2 = 20 ∧ (4:ℝ) ^ 2 + 4 * (-1) ^ 2 = 20 := ⟨by norm_num, koren_je (by norm_num) (by norm_num), by norm_num⟩
/-- Blok RACUN, vrstice `resi`, ki niso že v drugih trditvah: 57600 − 2304m² = 0 ↔ m ∈ {−5, 5}, (2n − 6)² − 4((n − 1)² − 8) = 0 ↔ n = 4, x² + 2x − 48 = 0 ↔ x ∈ {−8,
6}.
trditev: MAT-SS-3/stoznice-v-premaknjeni-legi-in-tangente#racun-resi
besedilo: »Vstaviš $y = x + n$: $x^2 + (2n - 6)x + (n - 1)^2 - 8 = 0$. $D = (2n - 6)^2 - 4\big((n - 1)^2 - 8\big) = -16n + 64 = 0$, torej $n = 4$. Dotikališče je $(-1, 3)$.« -/
theorem racun_resi : (∀ m : ℝ, 57600 - 2304 * m ^ 2 = 0 ↔ m = -5 ∨ m = 5) ∧ (∀ n : ℝ, (2 * n - 6) ^ 2 - 4 * ((n - 1) ^ 2 - 8) = 0 ↔ n = 4) ∧
    (∀ x : ℝ, x ^ 2 + 2 * x - 48 = 0 ↔ x = -8 ∨ x = 6) := by
  refine ⟨fun m => ?_, fun n => ⟨fun h => by linear_combination h / (-16), fun h => by linear_combination (-16) * h⟩, fun x => ?_⟩
  · rw [(primer3_diskriminanta.2.1 m), or_comm]
  · rw [show x ^ 2 + 2 * x - 48 = x ^ 2 + 2 * x + (-48) by ring]
    exact kvadratna x _ _ _ _ (by norm_num) (by norm_num)

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
example := tangenta_hiperbole_edina 2 (-1) 4 3 7 (5 / 4) (by norm_num) (by norm_num) (by norm_num) 7 (5 / 4) (by norm_num) (by norm_num)
example := hiperbola_primer_podatki.2.2.2.2.2 2 (-1) (Or.inl (by norm_num))

end Evklid.Lekcije.MAT_SS_3.StozniceVPremaknjeniLegiInTangente
