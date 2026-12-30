/-
vir: content/lessons/FIZ-OS-8/sila-in-merjenje-sile.md
sha256: e25f09500703ed4f2afbcbd3a316fdded13778cc523ca9f93ce9b8e3191701e4
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (m = N = kg = 1, cm = m/100, gram = kg/1000,
kN = 1000 N), g₀ = 9,81 N/kg za »približno« pri težah. Pravilo o vzmeti je privzeto kot merjen zakon: raztezek pri sili F je
c·F (`raztezek`, c je raztezek na 1 N), velja do meje vzmeti; iz tabele z utežmi je za enake uteži izpeljano. Hookov
zakon je F = k·x. Lestvica silomera: razmik je razlika oznak, deljena s številom enakih razmikov. Vlek vetra je privzeto
sorazmeren s kvadratom hitrosti (podatek lekcije »približno devetkrat«).
Ni v Leanu: učinki sile, smer in prijemališče, trajna deformacija prek meje, navodila za merjenje, opis silomera, simulacija,
zgodovina (Hooke, Newton), da sila ni masa (enoti), zgodbe in risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_8.SilaInMerjenjeSile

/-- newton -/
noncomputable def N : ℝ := 1
/-- kilonewton -/
noncomputable def kN : ℝ := 1000 * N
/-- meter -/
noncomputable def m : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := m / 100
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- gram -/
noncomputable def gram : ℝ := kg / 1000
/-- težni pospešek 9,81 N/kg -/
noncomputable def g₀ : ℝ := 9.81 * (N / kg)

/-- Raztezek vzmeti pri sili F, kjer je c raztezek na enoto sile. -/
noncomputable def raztezek (c F : ℝ) : ℝ := c * F

/-- Odčitek silomera: oznaka o, za njo n črtic, med oznakama o₁ in o₂ je r enakih razmikov. -/
noncomputable def odcitek (o₁ o₂ r o n : ℝ) : ℝ := o + n * ((o₂ - o₁) / r)

/-! ## Razlaga -/

/-- Uvod: 60 km/h je trikrat 20 km/h; vlek, sorazmeren s kvadratom hitrosti, je devetkrat večji.
trditev: FIZ-OS-8/sila-in-merjenje-sile#veter
besedilo: »Meritve pokažejo, da trikrat hitrejši veter vleče dežnik kar približno devetkrat močneje.« -/
theorem veter (k v : ℝ) : (60 : ℝ) = 3 * 20 ∧ k * (3 * v) ^ 2 = 9 * (k * v ^ 2) := ⟨by norm_num, by ring⟩

/-- Razlaga 1: raztezek je razlika dolžin; pri neobremenjeni dolžini d₀ ≠ 0 ni enak celi dolžini d.
trditev: FIZ-OS-8/sila-in-merjenje-sile#raztezek
besedilo: »To podaljšanje imenujemo **raztezek**: dolžina obremenjene vzmeti minus dolžina neobremenjene. Raztezek ni cela dolžina vzmeti.« -/
theorem raztezek_dolzina (d d₀ x : ℝ) (h₀ : d₀ ≠ 0) (h : d = d₀ + x) : x = d - d₀ ∧ x ≠ d :=
  ⟨by linarith, fun e => h₀ (by linarith)⟩

example := raztezek_dolzina 14 10 4 (by norm_num) (by norm_num)

/-- Razlaga 1, tabela: n uteži raztegne vzmet za 3n cm.
trditev: FIZ-OS-8/sila-in-merjenje-sile#tabela-utezi
besedilo: »| $0$ | $0\,\mathrm{cm}$ | | $1$ | $3\,\mathrm{cm}$ | | $2$ | $6\,\mathrm{cm}$ | | $3$ | $9\,\mathrm{cm}$ |« -/
theorem tabela_utezi (x : ℕ → ℝ) (h₀ : x 0 = 0 * cm) (h : ∀ n, x (n + 1) = x n + 3 * cm) :
    x 0 = 0 * cm ∧ x 1 = 3 * cm ∧ x 2 = 6 * cm ∧ x 3 = 9 * cm := by
  have h1 := h 0
  have h2 := h 1
  have h3 := h 2
  norm_num at h1 h2 h3 h₀
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

example := tabela_utezi (fun n => 3 * n * cm) (by norm_num) (fun n => by push_cast; ring)

/-- Razlaga 1: iz enakih prirastkov 3 cm sledi raztezek n·3 cm in podvojitev pri dvakrat več utežeh.
trditev: FIZ-OS-8/sila-in-merjenje-sile#enak-prirastek
besedilo: »Vsaka dodana utež podaljša vzmet za enakih $3\,\mathrm{cm}$. Dvakrat več uteži, dvakrat večji raztezek.« -/
theorem enak_prirastek (x : ℕ → ℝ) (h₀ : x 0 = 0) (h : ∀ n, x (n + 1) = x n + 3 * cm) (n : ℕ) :
    x n = n * (3 * cm) ∧ x (2 * n) = 2 * x n := by
  have e : ∀ n, x n = n * (3 * cm) := by
    intro n
    induction n with
    | zero => simp [h₀]
    | succ k ih => rw [h, ih]; push_cast; ring
  refine ⟨e n, ?_⟩
  rw [e, e]; push_cast; ring

example := enak_prirastek (fun n => 3 * n * cm) (by norm_num) (fun n => by push_cast; ring) 2

/-- Premisli: pet uteži.
trditev: FIZ-OS-8/sila-in-merjenje-sile#pet-utezi
besedilo: »$15\,\mathrm{cm}$. Vsaka utež doda $3\,\mathrm{cm}$, pet uteži pa $5 \cdot 3\,\mathrm{cm} = 15\,\mathrm{cm}$« -/
theorem pet_utezi (x : ℕ → ℝ) (h₀ : x 0 = 0) (h : ∀ n, x (n + 1) = x n + 3 * cm) :
    x 5 = 5 * (3 * cm) ∧ 5 * (3 * cm) = 15 * cm := by
  refine ⟨by simpa using (enak_prirastek x h₀ h 5).1, by ring⟩

example := pet_utezi (fun n => 3 * n * cm) (by norm_num) (fun n => by push_cast; ring)

/-- Razlaga 4: puščica velikosti F v smeri u (|u| = 1), narisana v merilu k > 0, ima dolžino k·F in smer u.
trditev: FIZ-OS-8/sila-in-merjenje-sile#puscica
besedilo: »Dolžina puščice ponazarja velikost sile, usmerjenost puščice pa njeno smer. Puščica se začne v točki, kjer sila deluje na telo. Tej točki rečemo **prijemališče**.« -/
theorem puscica (k F : ℝ) (hk : 0 < k) (hF : 0 < F) (u : EuclideanSpace ℝ (Fin 2)) (hu : ‖u‖ = 1) :
    ‖k • (F • u)‖ = k * F ∧ ∃ t : ℝ, 0 < t ∧ k • (F • u) = t • u := by
  refine ⟨?_, k * F, by positivity, smul_smul _ _ _⟩
  rw [norm_smul, norm_smul, hu, mul_one, Real.norm_of_nonneg hk.le, Real.norm_of_nonneg hF.le]

example := puscica 0.5 3 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp)

/-- Razlaga 5: n enakih uteži vleče s silo n·f; raztezek na utež je stalen (d), zato je raztezek c·F s c = d/f (f ≠ 0).
Dvakratna sila da dvakraten raztezek, trikratna trikratnega.
trditev: FIZ-OS-8/sila-in-merjenje-sile#sorazmerje
besedilo: »Vsaka enaka utež vleče vzmet z enako silo, zato dve uteži vlečeta z dvakrat večjo silo kot ena. Iz tabele zato preberemo pravilo: **raztezek vzmeti je sorazmeren s silo**. Dvakrat večja sila da dvakrat večji raztezek, trikrat večja trikrat večjega.« -/
theorem sorazmerje (x : ℕ → ℝ) (d f : ℝ) (hf : f ≠ 0) (h : ∀ n : ℕ, x n = n * d) (n : ℕ) (c F : ℝ) :
    2 * f = f + f ∧ x n = raztezek (d / f) (n * f) ∧ raztezek c (2 * F) = 2 * raztezek c F ∧
    raztezek c (3 * F) = 3 * raztezek c F := by
  unfold raztezek
  refine ⟨by ring, ?_, by ring, by ring⟩
  rw [h]; field_simp

example := sorazmerje (fun n => n * 3) 3 1 (by norm_num) (fun _ => rfl) 2 3 1

/-- Razlaga 6: jabolko 0,981 N, vrečka 9,81 N.
trditev: FIZ-OS-8/sila-in-merjenje-sile#jabolko
besedilo: »jabolko z maso okoli $100\,\mathrm{g}$ vleče dlan navzdol s silo približno $1\,\mathrm{N}$, vrečka z maso $1\,\mathrm{kg}$ pa s silo približno $10\,\mathrm{N}$. Za velike sile uporabljamo kilonewton: $1\,\mathrm{kN} = 1000\,\mathrm{N}$.« -/
theorem jabolko : |100 * gram * g₀ - 1 * N| < 0.05 * N ∧ |1 * kg * g₀ - 10 * N| < 0.2 * N ∧ 1 * kN = 1000 * N := by
  norm_num [N, kN, m, cm, kg, gram, g₀, abs_lt]

/-- Razlaga 7: razdalja med oznakama n in n + 1 newtonov je pri vsakem n enaka c.
trditev: FIZ-OS-8/sila-in-merjenje-sile#lestvica
besedilo: »Ker je raztezek sorazmeren s silo, so oznake $1\,\mathrm{N}$, $2\,\mathrm{N}$, $3\,\mathrm{N}$ … enako narazen. Lestvica je enakomerna.« -/
theorem lestvica (c n : ℝ) : raztezek c (n + 1) - raztezek c n = c ∧ raztezek c 2 - raztezek c 1 = raztezek c 3 - raztezek c 2 := by
  unfold raztezek; constructor <;> ring

/-- Premisli: storž; kazalec pri sili F kaže F + 0,2 N.
trditev: FIZ-OS-8/sila-in-merjenje-sile#storz
besedilo: »Ne, s silo $1{,}6\,\mathrm{N}$. Kazalec je začel pri $0{,}2\,\mathrm{N}$ namesto pri $0$, zato je vsak odčitek za $0{,}2\,\mathrm{N}$ prevelik: $1{,}8\,\mathrm{N} - 0{,}2\,\mathrm{N} = 1{,}6\,\mathrm{N}$.« -/
theorem storz (F : ℝ) (h : F + 0.2 * N = 1.8 * N) : F = 1.8 * N - 0.2 * N ∧ 1.8 * N - 0.2 * N = 1.6 * N ∧ F ≠ 1.8 * N := by
  have e : F = 1.6 := by
    norm_num [N, kN, m, cm, kg, gram, g₀] at *
    linarith
  rw [e]; norm_num [N, kN, m, cm, kg, gram, g₀]

example := storz 1.6 (by norm_num [N, kN, m, cm, kg, gram, g₀])

/-! ## Primer 1: riba -/

/-- Primer 1, obrazec: r ≠ 0 enakih razmikov širine d med oznakama; n-ta črtica za oznako o.
trditev: FIZ-OS-8/sila-in-merjenje-sile#riba-obrazec
besedilo: »Vrednost enega razmika: $\dfrac{\text{razlika sosednjih oznak}}{\text{število razmikov}}$, nato $F = \text{oznaka} + \text{število črtic} \cdot \text{vrednost razmika}$« -/
theorem riba_obrazec (o₁ o₂ r d o n F : ℝ) (hr : r ≠ 0) (razmiki : r * d = o₂ - o₁) (kazalec : F = o + n * d) :
    d = (o₂ - o₁) / r ∧ F = o + n * ((o₂ - o₁) / r) := by
  have e : d = (o₂ - o₁) / r := by rw [← razmiki]; field_simp
  exact ⟨e, by rw [← e]; exact kazalec⟩

example := riba_obrazec 0 1 5 0.2 1 3 1.6 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, 1. korak.
trditev: FIZ-OS-8/sila-in-merjenje-sile#riba-1
besedilo: »**Vrednost ene črtice.** Med $0$ in $1\,\mathrm{N}$ je pet razmikov, zato je en razmik $1\,\mathrm{N} : 5 = 0{,}2\,\mathrm{N}$.« -/
theorem riba_1 (d : ℝ) (h : 5 * d = 1 * N - 0 * N) : d = 1 * N / 5 ∧ 1 * N / 5 = 0.2 * N := by
  norm_num [N, kN, m, cm, kg, gram, g₀] at *
  linarith

example := riba_1 0.2 (by norm_num [N, kN, m, cm, kg, gram, g₀])

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/sila-in-merjenje-sile#riba-2
besedilo: »$3 \cdot 0{,}2\,\mathrm{N} = 0{,}6\,\mathrm{N}$.« -/
theorem riba_2 : 3 * (0.2 * N) = 0.6 * N := by norm_num [N, kN, m, cm, kg, gram, g₀]

/-- Primer 1, 3. korak.
trditev: FIZ-OS-8/sila-in-merjenje-sile#riba-3
besedilo: »$F = 1\,\mathrm{N} + 0{,}6\,\mathrm{N} = 1{,}6\,\mathrm{N}$.« -/
theorem riba_3 : odcitek (0 * N) (1 * N) 5 (1 * N) 3 = 1 * N + 0.6 * N ∧ 1 * N + 0.6 * N = 1.6 * N := by
  norm_num [N, kN, m, cm, kg, gram, g₀, odcitek]

/-- Primer 1, odgovor iz podatkov naloge.
trditev: FIZ-OS-8/sila-in-merjenje-sile#riba-4
besedilo: »**Odgovor.** Riba vleče silomer s silo $1{,}6\,\mathrm{N}$.« -/
theorem riba_4 (d F : ℝ) (razmiki : 5 * d = 1 * N - 0 * N) (kazalec : F = 1 * N + 3 * d) : F = 1.6 * N := by
  norm_num [N, kN, m, cm, kg, gram, g₀] at *
  linarith

example := riba_4 0.2 1.6 (by norm_num [N, kN, m, cm, kg, gram, g₀]) (by norm_num [N, kN, m, cm, kg, gram, g₀])

/-! ## Primer 2: zmaj -/

/-- Primer 2, obrazec: ista vzmet (isti c) pri silah F₁ ≠ 0 in F₂.
trditev: FIZ-OS-8/sila-in-merjenje-sile#zmaj-obrazec
besedilo: »Raztezek je sorazmeren s silo: $x_2 = \dfrac{x_1}{F_1} \cdot F_2$ (raztezek na $1\,\mathrm{N}$ krat sila)« -/
theorem zmaj_obrazec (c x₁ x₂ F₁ F₂ : ℝ) (hF : F₁ ≠ 0) (h₁ : x₁ = raztezek c F₁) (h₂ : x₂ = raztezek c F₂) :
    x₂ = x₁ / F₁ * F₂ ∧ x₁ / F₁ = raztezek c 1 := by
  unfold raztezek at *
  rw [h₁, h₂]
  constructor <;> field_simp

example := zmaj_obrazec 2 4 10 2 5 (by norm_num) (by norm_num [raztezek]) (by norm_num [raztezek])

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/sila-in-merjenje-sile#zmaj-1
besedilo: »**Raztezek pri $1\,\mathrm{N}$.** Ker je raztezek sorazmeren s silo, raztezek delimo s številom newtonov: $4\,\mathrm{cm} : 2 = 2\,\mathrm{cm}$ na vsak $1\,\mathrm{N}$.« -/
theorem zmaj_1 (c : ℝ) (h : raztezek c (2 * N) = 4 * cm) : raztezek c (1 * N) = 4 * cm / 2 ∧ 4 * cm / 2 = 2 * cm := by
  norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
  linarith

example := zmaj_1 0.02 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/sila-in-merjenje-sile#zmaj-2
besedilo: »**Raztezek pri $5\,\mathrm{N}$.** Pri petih newtonih je raztezek petkrat tolikšen: $5 \cdot 2\,\mathrm{cm} = 10\,\mathrm{cm}$.« -/
theorem zmaj_2 (c : ℝ) (h : raztezek c (1 * N) = 2 * cm) : raztezek c (5 * N) = 5 * (2 * cm) ∧ 5 * (2 * cm) = 10 * cm := by
  norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
  linarith

example := zmaj_2 0.02 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Primer 2, 3. korak: razmerje raztezkov je pri isti vzmeti (c ≠ 0) razmerje sil.
trditev: FIZ-OS-8/sila-in-merjenje-sile#zmaj-3
besedilo: »**Preverimo.** Razmerje sil je $5 : 2 = 2{,}5$, razmerje raztezkov $10 : 4 = 2{,}5$. Razmerji sta enaki, kot mora biti pri sorazmerju. ✓« -/
theorem zmaj_3 (c F₁ F₂ : ℝ) (hc : c ≠ 0) : 5 * N / (2 * N) = 2.5 ∧ 10 * cm / (4 * cm) = 2.5 ∧
    raztezek c F₂ / raztezek c F₁ = F₂ / F₁ := by
  refine ⟨by norm_num [N, kN, m, cm, kg, gram, g₀], by norm_num [N, kN, m, cm, kg, gram, g₀], ?_⟩
  unfold raztezek; exact mul_div_mul_left _ _ hc

example := zmaj_3 2 2 5 (by norm_num)

/-- Primer 2, odgovor iz podatkov naloge.
trditev: FIZ-OS-8/sila-in-merjenje-sile#zmaj-4
besedilo: »**Odgovor.** Ob sunku vetra se vzmet raztegne za $10\,\mathrm{cm}$.« -/
theorem zmaj_4 (c : ℝ) (h : raztezek c (2 * N) = 4 * cm) : raztezek c (5 * N) = 10 * cm := by
  norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
  linarith

example := zmaj_4 0.02 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-! ## Primer 3: krmilnica -/

/-- Primer 3, obrazec: F₁ je sila pri raztezku x₁ ≠ 0, ista vzmet.
trditev: FIZ-OS-8/sila-in-merjenje-sile#krmilnica-obrazec
besedilo: »Sila je sorazmerna z raztezkom: $F = \dfrac{x}{x_1} \cdot F_1$ (kolikokrat večji raztezek, tolikokrat večja sila)« -/
theorem krmilnica_obrazec (c x x₁ F F₁ : ℝ) (hx : x₁ ≠ 0) (h₁ : x₁ = raztezek c F₁) (h : x = raztezek c F) :
    F = x / x₁ * F₁ := by
  unfold raztezek at *
  have hc : c ≠ 0 := by rintro rfl; exact hx (by rw [h₁, zero_mul])
  have hF : F₁ ≠ 0 := by rintro rfl; exact hx (by rw [h₁, mul_zero])
  rw [h₁, h]; field_simp

example := krmilnica_obrazec 2.5 7.5 2.5 3 1 (by norm_num) (by norm_num [raztezek]) (by norm_num [raztezek])

/-- Primer 3, 1. korak: umeritev določi vzmet, sila je raztezek, deljen z 2,5 cm/N.
trditev: FIZ-OS-8/sila-in-merjenje-sile#krmilnica-1
besedilo: »**Umeritev.** Vsak $1\,\mathrm{N}$ raztegne vzmet za $2{,}5\,\mathrm{cm}$. Sila je torej raztezek, deljen z $2{,}5\,\mathrm{cm}$ na newton.« -/
theorem krmilnica_1 (c F : ℝ) (umeritev : raztezek c (1 * N) = 2.5 * cm) :
    c = 2.5 * (cm / N) ∧ F = raztezek c F / (2.5 * (cm / N)) := by
  have e : c = 2.5 * (cm / N) := by
    norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
    linarith
  refine ⟨e, ?_⟩
  rw [e]; norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]

example := krmilnica_1 0.025 3 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Primer 3, 2. korak.
trditev: FIZ-OS-8/sila-in-merjenje-sile#krmilnica-2
besedilo: »**Polna krmilnica.** $F_2 = 7{,}5\,\mathrm{cm} : 2{,}5\,\mathrm{cm/N} = 3\,\mathrm{N}$. Raztezek je trikrat večji kot pri umerjanju, zato je tudi sila trikrat večja.« -/
theorem krmilnica_2 (c F₂ : ℝ) (umeritev : raztezek c (1 * N) = 2.5 * cm) (polna : raztezek c F₂ = 7.5 * cm) :
    F₂ = 7.5 * cm / (2.5 * (cm / N)) ∧ 7.5 * cm / (2.5 * (cm / N)) = 3 * N ∧ 7.5 * cm = 3 * (2.5 * cm) ∧
    F₂ = 3 * (1 * N) := by
  have h := (krmilnica_1 c F₂ umeritev).2
  rw [polna] at h
  have e : 7.5 * cm / (2.5 * (cm / N)) = 3 * N := by norm_num [N, kN, m, cm, kg, gram, g₀]
  exact ⟨h, e, by norm_num [N, kN, m, cm, kg, gram, g₀], by rw [h, e]; ring⟩

example := krmilnica_2 0.025 3 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]) (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Primer 3, izid čez teden dni in razlika sil.
trditev: FIZ-OS-8/sila-in-merjenje-sile#krmilnica-3
besedilo: »$F_3 = 5\,\mathrm{cm} : 2{,}5\,\mathrm{cm/N} = 2\,\mathrm{N}$. Krmilnica vleče vzmet za $1\,\mathrm{N}$ manj kot polna« -/
theorem krmilnica_3 (c F₂ F₃ : ℝ) (umeritev : raztezek c (1 * N) = 2.5 * cm) (polna : raztezek c F₂ = 7.5 * cm)
    (teden : raztezek c F₃ = 5 * cm) :
    F₃ = 5 * cm / (2.5 * (cm / N)) ∧ 5 * cm / (2.5 * (cm / N)) = 2 * N ∧ F₂ - F₃ = 1 * N := by
  have h := (krmilnica_1 c F₃ umeritev).2
  rw [teden] at h
  have e : 5 * cm / (2.5 * (cm / N)) = 2 * N := by norm_num [N, kN, m, cm, kg, gram, g₀]
  refine ⟨h, e, ?_⟩
  rw [(krmilnica_2 c F₂ umeritev polna).2.2.2, h, e]; ring

example := krmilnica_3 0.025 3 2 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]) (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])
  (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-! ## Pogoste napake -/

/-- Napaka 1: tri črtice za 20 N so 23 N le, če je razmik 1 N, torej razlika oznak enaka številu razmikov r ≠ 0; vrednost
razmika je razlika oznak, deljena s številom razmikov.
trditev: FIZ-OS-8/sila-in-merjenje-sile#napaka-crtica
besedilo: »najprej preštej razmike med dvema oznakama s številkama in razliko oznak deli s številom razmikov.« -/
theorem napaka_crtica (o₁ o₂ r d : ℝ) (hr : r ≠ 0) (razmiki : r * d = o₂ - o₁) :
    d = (o₂ - o₁) / r ∧ (20 + 3 * d = 23 ↔ o₂ - o₁ = r) := by
  refine ⟨by rw [← razmiki]; field_simp, ?_⟩
  rw [← razmiki]
  constructor
  · intro h
    have : d = 1 := by linarith
    rw [this, mul_one]
  · intro h
    have : d = 1 := mul_left_cancel₀ hr (by rw [h, mul_one])
    rw [this]; norm_num

example := napaka_crtica 20 30 5 2 (by norm_num) (by norm_num)

/-- Napaka 2: 4 + 3 = 7 ni pravi raztezek pri 5 N; pravi je 10 cm.
trditev: FIZ-OS-8/sila-in-merjenje-sile#napaka-pristevanje
besedilo: »Narobe, ker sorazmerje pomeni enako razmerje, ne enako razliko. Popravek: izračunaj raztezek na $1\,\mathrm{N}$ ($2\,\mathrm{cm}$) in ga pomnoži s silo: $10\,\mathrm{cm}$.« -/
theorem napaka_pristevanje (c : ℝ) (h : raztezek c (2 * N) = 4 * cm) : raztezek c (1 * N) = 2 * cm ∧
    raztezek c (5 * N) = 5 * raztezek c (1 * N) ∧ raztezek c (5 * N) = 10 * cm ∧ raztezek c (5 * N) ≠ 7 * cm := by
  have e : c = 0.02 := by
    norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
    linarith
  rw [e]; norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]

example := napaka_pristevanje 0.02 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Napaka 3: dolžina je 10 cm + raztezek; pri 4 N je 18 cm in ne 28 cm.
trditev: FIZ-OS-8/sila-in-merjenje-sile#napaka-dolzina
besedilo: »Narobe, ker je s silo sorazmeren raztezek ($4\,\mathrm{cm}$), ne dolžina. Popravek: pri $4\,\mathrm{N}$ je raztezek $8\,\mathrm{cm}$, dolžina pa $10\,\mathrm{cm} + 8\,\mathrm{cm} = 18\,\mathrm{cm}$.« -/
theorem napaka_dolzina (c : ℝ) (h : 10 * cm + raztezek c (2 * N) = 14 * cm) : raztezek c (2 * N) = 4 * cm ∧
    raztezek c (4 * N) = 8 * cm ∧ 10 * cm + raztezek c (4 * N) = 10 * cm + 8 * cm ∧ 10 * cm + 8 * cm = 18 * cm ∧
    10 * cm + raztezek c (4 * N) ≠ 28 * cm := by
  have e : c = 0.02 := by
    norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
    linarith
  rw [e]; norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]

example := napaka_dolzina 0.02 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Napaka 4: pri vsaki sili F je odčitek F + 0,2 N za 0,2 N prevelik; sila je odčitek minus začetna vrednost.
trditev: FIZ-OS-8/sila-in-merjenje-sile#napaka-nicla
besedilo: »Če kazalec brez obremenitve kaže $0{,}2\,\mathrm{N}$, je vsak odčitek za $0{,}2\,\mathrm{N}$ prevelik.« -/
theorem napaka_nicla (kaze : ℝ → ℝ) (h₀ : kaze 0 = 0.2 * N) (h : ∀ F, kaze F = kaze 0 + F) (F : ℝ) :
    kaze F - F = 0.2 * N ∧ F = kaze F - kaze 0 := by
  rw [h F, h₀]; constructor <;> ring

example := napaka_nicla (fun F => 0.2 * N + F) (by norm_num) (fun F => by norm_num) 1.6

/-! ## Povzetek -/

/-- Povzetek: pretvorba x kN in teža jabolka.
trditev: FIZ-OS-8/sila-in-merjenje-sile#povzetek-enota
besedilo: »$1\,\mathrm{kN} = 1000\,\mathrm{N}$. Jabolko s $100\,\mathrm{g}$ vleče s silo približno $1\,\mathrm{N}$.« -/
theorem povzetek_enota (x : ℝ) : 1 * kN = 1000 * N ∧ x * kN = x * 1000 * N ∧ |100 * gram * g₀ - 1 * N| < 0.05 * N := by
  refine ⟨by norm_num [N, kN, m, cm, kg, gram, g₀], by unfold kN; ring, jabolko.1⟩

/-- Povzetek: raztezek x je razlika dolžin d(F) − d₀; pri zakonu d(F) = d₀ + c·F je sorazmeren s silo, dolžina pa ne
(d₀ ≠ 0).
trditev: FIZ-OS-8/sila-in-merjenje-sile#povzetek-raztezek
besedilo: »Raztezek je podaljšek vzmeti (ne cela dolžina). Do neke meje je sorazmeren s silo.« -/
theorem povzetek_raztezek (d₀ c F k : ℝ) (h₀ : d₀ ≠ 0) (hk : k ≠ 1) :
    (d₀ + raztezek c (k * F)) - d₀ = k * ((d₀ + raztezek c F) - d₀) ∧ d₀ + raztezek c (k * F) ≠ k * (d₀ + raztezek c F) := by
  unfold raztezek
  refine ⟨by ring, fun h => ?_⟩
  have : d₀ * (1 - k) = 0 := by linear_combination h
  rcases mul_eq_zero.mp this with h' | h'
  · exact h₀ h'
  · exact hk (by linarith)

example := povzetek_raztezek 10 2 2 2 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Tabela silomera z 2 cm na 1 N.
trditev: FIZ-OS-8/sila-in-merjenje-sile#korak-tabela
besedilo: »| $0\,\mathrm{N}$ | $0\,\mathrm{cm}$ | | $1\,\mathrm{N}$ | $2\,\mathrm{cm}$ | | $2\,\mathrm{N}$ | $4\,\mathrm{cm}$ | | $3\,\mathrm{N}$ | $6\,\mathrm{cm}$ | | $4\,\mathrm{N}$ | $8\,\mathrm{cm}$ |« -/
theorem korak_tabela : ∀ p ∈ ([(0, 0), (1, 2), (2, 4), (3, 6), (4, 8)] : List (ℝ × ℝ)),
    raztezek (2 * (cm / N)) (p.1 * N) = p.2 * cm := by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl <;> norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]

example := korak_tabela (3, 6) (by simp)

/-- Količnik raztezka in sile F ≠ 0 je stalen; prirastek na 1 N je 2 cm.
trditev: FIZ-OS-8/sila-in-merjenje-sile#korak-kolicnik
besedilo: »ko sila naraste za $1\,\mathrm{N}$, raztezek naraste za $2\,\mathrm{cm}$. Količnik raztezka in sile je vedno enak: $2\,\mathrm{cm}/\mathrm{N}$. To je znak sorazmerja.« -/
theorem korak_kolicnik (F : ℝ) (hF : F ≠ 0) :
    raztezek (2 * (cm / N)) (F + 1 * N) - raztezek (2 * (cm / N)) F = 2 * cm ∧
    raztezek (2 * (cm / N)) F / F = 2 * (cm / N) := by
  unfold raztezek
  exact ⟨by norm_num [N, kN, m, cm, kg, gram, g₀]; ring, by field_simp⟩

example := korak_kolicnik 3 (by norm_num)

/-- Raztezek na 1 N.
trditev: FIZ-OS-8/sila-in-merjenje-sile#korak-1
besedilo: »Raztezek na $1\,\mathrm{N}$ je $2\,\mathrm{cm}$.« -/
theorem korak_1 : raztezek (2 * (cm / N)) (1 * N) = 2 * cm := by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]

/-- Sila pri raztezku 5 cm.
trditev: FIZ-OS-8/sila-in-merjenje-sile#korak-2
besedilo: »Sila = $5\,\mathrm{cm} : 2\,\mathrm{cm/N} = 2{,}5\,\mathrm{N}$.« -/
theorem korak_2 (F : ℝ) (h : raztezek (2 * (cm / N)) F = 5 * cm) :
    F = 5 * cm / (2 * (cm / N)) ∧ 5 * cm / (2 * (cm / N)) = 2.5 * N := by
  norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
  linarith

example := korak_2 2.5 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Preizkus.
trditev: FIZ-OS-8/sila-in-merjenje-sile#korak-3
besedilo: »$2{,}5 \cdot 2\,\mathrm{cm} = 5\,\mathrm{cm}$« -/
theorem korak_3 : 2.5 * (2 * cm) = 5 * cm ∧ raztezek (2 * (cm / N)) (2.5 * N) = 5 * cm := by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]

/-- Hookov zakon: iz x = c·F s c ≠ 0 sledi F = k·x s konstanto k = 1/c.
besedilo-kratko: obrazec v svoji vrstici je krajši od 15 znakov
trditev: FIZ-OS-8/sila-in-merjenje-sile#hooke
besedilo: »$$F = k \cdot x$$« -/
theorem hooke (c : ℝ) (hc : c ≠ 0) : ∃ k : ℝ, k = 1 / c ∧ ∀ F x : ℝ, x = raztezek c F ↔ F = k * x := by
  refine ⟨1 / c, rfl, fun F x => ?_⟩
  unfold raztezek
  constructor
  · rintro rfl; field_simp
  · rintro rfl; field_simp

example := hooke 0.02 (by norm_num)

/-- Trša vzmet: za isti raztezek x > 0 je potrebna večja sila natanko pri večjem k.
trditev: FIZ-OS-8/sila-in-merjenje-sile#trsa-vzmet
besedilo: »Trša ko je vzmet, večji je $k$.« -/
theorem trsa_vzmet (k₁ k₂ x : ℝ) (hx : 0 < x) : k₁ * x < k₂ * x ↔ k₁ < k₂ := mul_lt_mul_iff_left₀ hx

example := trsa_vzmet 20 40 0.05 (by norm_num)

/-- Zgled: konstanta vzmeti.
trditev: FIZ-OS-8/sila-in-merjenje-sile#koeficient
besedilo: »če se vzmet pri $F = 2\,\mathrm{N}$ raztegne za $x = 0{,}04\,\mathrm{m}$, je $k = 2\,\mathrm{N} : 0{,}04\,\mathrm{m} = 50\,\mathrm{N/m}$.« -/
theorem koeficient (k : ℝ) (h : 2 * N = k * (0.04 * m)) : k = 2 * N / (0.04 * m) ∧ 2 * N / (0.04 * m) = 50 * (N / m) := by
  norm_num [N, kN, m, cm, kg, gram, g₀] at *
  linarith

example := koeficient 50 (by norm_num [N, kN, m, cm, kg, gram, g₀])

/-- Pri isti sili F je raztezek pri k = 40 N/m polovica raztezka pri k = 20 N/m; splošno pri dvakratnem k ≠ 0.
trditev: FIZ-OS-8/sila-in-merjenje-sile#dvakrat-trsa
besedilo: »pri isti uteži se dvakrat trša vzmet raztegne le za polovico.« -/
theorem dvakrat_trsa (F x₁ x₂ k : ℝ) (hk : k ≠ 0) (h₁ : F = k * x₁) (h₂ : F = 2 * k * x₂) :
    (40 : ℝ) = 2 * 20 ∧ x₂ = x₁ / 2 := by
  refine ⟨by norm_num, ?_⟩
  have : k * (2 * x₂ - x₁) = 0 := by linear_combination h₁ - h₂
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h hk
  · linarith

example := dvakrat_trsa 2 0.1 0.05 20 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: eno jabolko približno 1 N, deset jabolk desetkrat toliko.
trditev: FIZ-OS-8/sila-in-merjenje-sile#jabolka-1
besedilo: »Toliko vleče eno jabolko s $100\,\mathrm{g}$. Deset jabolk vleče desetkrat močneje.« -/
theorem jabolka_1 : |100 * gram * g₀ - 1 * N| < 0.05 * N ∧ 10 * (100 * gram) * g₀ = 10 * (100 * gram * g₀) :=
  ⟨jabolko.1, by ring⟩

/-- Kviz 1: 10 kg ima približno 100 N (na 2 N), deset jabolk ima 1 kg.
trditev: FIZ-OS-8/sila-in-merjenje-sile#jabolka-2
besedilo: »Toliko bi vlekla vreča z maso okoli $10\,\mathrm{kg}$. Deset jabolk po $100\,\mathrm{g}$ ima skupaj le $1\,\mathrm{kg}$.« -/
theorem jabolka_2 : |10 * kg * g₀ - 100 * N| < 2 * N ∧ 10 * (100 * gram) = 1 * kg := by norm_num [N, kN, m, cm, kg, gram, g₀, abs_lt]

/-- Kviz 1: 1000 N = 1 kN, približno teža 100 kg (na 20 N); 10·100 = 1000 je število gramov.
trditev: FIZ-OS-8/sila-in-merjenje-sile#jabolka-3
besedilo: »To je $1\,\mathrm{kN}$, toliko vleče telo z maso okoli $100\,\mathrm{kg}$. Grami so tu najbrž postali kar newtoni.« -/
theorem jabolka_3 : 1000 * N = 1 * kN ∧ |100 * kg * g₀ - 1 * kN| < 20 * N ∧ 10 * (100 * gram) = 1000 * gram := by
  norm_num [N, kN, m, cm, kg, gram, g₀, abs_lt]

/-- Kviz 1, izid.
trditev: FIZ-OS-8/sila-in-merjenje-sile#jabolka-4
besedilo: »Eno jabolko s $100\,\mathrm{g}$ vleče s silo približno $1\,\mathrm{N}$. Deset jabolk ima skupaj $1\,\mathrm{kg}$ in vleče s silo približno $10\,\mathrm{N}$.« -/
theorem jabolka_4 : |100 * gram * g₀ - 1 * N| < 0.05 * N ∧ 10 * (100 * gram) = 1 * kg ∧
    |10 * (100 * gram) * g₀ - 10 * N| < 0.2 * N := by norm_num [N, kN, m, cm, kg, gram, g₀, abs_lt]

/-- Kviz 2: 2, 3, 5 cm pri 1, 2, 4 N: prirastki raztezka so enaki prirastkom sile, a sorazmerja (pri nobenem c) ni.
trditev: FIZ-OS-8/sila-in-merjenje-sile#vrsta-1
besedilo: »Tu se raztezek vsakič poveča za toliko, kolikor se poveča sila, prišteva se. Pri sorazmerju pa dvakrat večja sila da dvakrat večji raztezek.« -/
theorem vrsta_1 : (3 : ℝ) - 2 = 2 - 1 ∧ (5 : ℝ) - 3 = 4 - 2 ∧
    ¬ ∃ c : ℝ, raztezek c 1 = 2 ∧ raztezek c 2 = 3 ∧ raztezek c 4 = 5 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rintro ⟨c, h₁, h₂, -⟩
  unfold raztezek at *
  linarith

/-- Kviz 2: 2, 4, 16 cm pri 1, 2, 4 N: sila se podvoji, raztezek početveri; sorazmerja ni.
trditev: FIZ-OS-8/sila-in-merjenje-sile#vrsta-2
besedilo: »Od $2\,\mathrm{N}$ do $4\,\mathrm{N}$ se sila le podvoji, raztezek pa bi se početveril. Raztezek raste enako hitro kot sila, ne hitreje.« -/
theorem vrsta_2 : (4 : ℝ) = 2 * 2 ∧ (16 : ℝ) = 4 * 4 ∧
    ¬ ∃ c : ℝ, raztezek c 1 = 2 ∧ raztezek c 2 = 4 ∧ raztezek c 4 = 16 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rintro ⟨c, h₁, -, h₂⟩
  unfold raztezek at *
  linarith

/-- Kviz 2, izid: 2, 4, 8 cm pri 1, 2, 4 N je sorazmerje s c = 2 cm na newton.
trditev: FIZ-OS-8/sila-in-merjenje-sile#vrsta-3
besedilo: »Raztezek je sorazmeren s silo. Količnik raztezka in sile je pri vseh treh meritvah enak, $2\,\mathrm{cm}$ na newton.« -/
theorem vrsta_3 (c : ℝ) : (raztezek c (1 * N) = 2 * cm ∧ raztezek c (2 * N) = 4 * cm ∧ raztezek c (4 * N) = 8 * cm) ↔
    c = 2 * (cm / N) := by
  norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]
  rintro rfl; norm_num

/-- Kviz 3: vrednost razmika je razlika oznak, deljena s številom razmikov, npr. 1 N na 5 ali 10 N na 5.
trditev: FIZ-OS-8/sila-in-merjenje-sile#crtica
besedilo: »Vrednost črtice je odvisna od silomera, lahko je $0{,}2\,\mathrm{N}$ ali $2\,\mathrm{N}$« -/
theorem crtica : (1 * N - 0 * N) / 5 = 0.2 * N ∧ (30 * N - 20 * N) / 5 = 2 * N := by norm_num [N, kN, m, cm, kg, gram, g₀]

/-- Kviz 3: prirastek raztezka na dodatni newton ni odvisen od sile F.
trditev: FIZ-OS-8/sila-in-merjenje-sile#prirastek
besedilo: »Pri silomeru se vzmet za vsak dodani newton podaljša za enako dolžino, ne vedno manj.« -/
theorem prirastek (c F₁ F₂ : ℝ) : raztezek c (F₁ + 1) - raztezek c F₁ = raztezek c (F₂ + 1) - raztezek c F₂ := by
  unfold raztezek; ring

/-- Kviz 3, izid: enak dodatek sile d da pri vsaki sili enak dodatek raztezka c·d; oznake so enako narazen.
trditev: FIZ-OS-8/sila-in-merjenje-sile#enak-dodatek
besedilo: »Ker je raztezek sorazmeren s silo, vsak enak dodatek sile da enak dodatek raztezka. Zato so oznake $1\,\mathrm{N}$, $2\,\mathrm{N}$, $3\,\mathrm{N}$ … enako narazen.« -/
theorem enak_dodatek (c F d : ℝ) : raztezek c (F + d) - raztezek c F = raztezek c d ∧
    raztezek c 2 - raztezek c 1 = raztezek c 1 ∧ raztezek c 3 - raztezek c 2 = raztezek c 1 := by
  unfold raztezek; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Kviz 4: 3 + 4 = 7 N ni prava sila pri raztezku 10 cm.
trditev: FIZ-OS-8/sila-in-merjenje-sile#vzmet-1
besedilo: »Raztezek se je povečal za $4\,\mathrm{cm}$, a to ne pomeni, da se je sila povečala za $4\,\mathrm{N}$. Sorazmerje ne prišteva enakih razlik.« -/
theorem vzmet_1 (c F : ℝ) (h₁ : raztezek c (3 * N) = 6 * cm) (h : raztezek c F = 10 * cm) : 10 * cm - 6 * cm = 4 * cm ∧
    F - 3 * N ≠ 4 * N := by
  have e : c = 0.02 := by
    norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
    linarith
  rw [e] at h
  norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at h ⊢
  intro h'; linarith

example := vzmet_1 0.02 5 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]) (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Kviz 4: 10 · 2 = 20 ni sila, prav je 10 : 2.
trditev: FIZ-OS-8/sila-in-merjenje-sile#vzmet-2
besedilo: »To dobiš, če raztezek pomnožiš z $2\,\mathrm{cm}$ na newton. Raztezek moraš z raztezkom na newton deliti, ne množiti.« -/
theorem vzmet_2 (c F : ℝ) (h₁ : raztezek c (3 * N) = 6 * cm) (h : raztezek c F = 10 * cm) : (10 : ℝ) * 2 = 20 ∧
    F = 10 / 2 ∧ F ≠ 20 * N := by
  have e : c = 0.02 := by
    norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at *
    linarith
  rw [e] at h
  have e' : F = 5 := by
    norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at h
    linarith
  rw [e']; norm_num [N, kN, m, cm, kg, gram, g₀]

example := vzmet_2 0.02 5 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]) (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Kviz 4, izid.
trditev: FIZ-OS-8/sila-in-merjenje-sile#vzmet-3
besedilo: »En newton raztegne vzmet za $6\,\mathrm{cm} : 3 = 2\,\mathrm{cm}$. Raztezek $10\,\mathrm{cm}$ ustreza sili $10\,\mathrm{cm} : 2\,\mathrm{cm/N} = 5\,\mathrm{N}$.« -/
theorem vzmet_3 (c F : ℝ) (h₁ : raztezek c (3 * N) = 6 * cm) (h : raztezek c F = 10 * cm) :
    raztezek c (1 * N) = 6 * cm / 3 ∧ 6 * cm / 3 = 2 * cm ∧ F = 10 * cm / (2 * (cm / N)) ∧
    10 * cm / (2 * (cm / N)) = 5 * N := by
  have e' := (vzmet_2 c F h₁ h).2.1
  have e : c = 0.02 := by
    norm_num [N, kN, m, cm, kg, gram, g₀, raztezek] at h₁ ⊢
    linarith
  rw [e, e']; norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]

example := vzmet_3 0.02 5 (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek]) (by norm_num [N, kN, m, cm, kg, gram, g₀, raztezek])

/-- Kviz 5: 23 N šteje črtico kot 1 N; med oznakama je 10 N na pet razmikov.
trditev: FIZ-OS-8/sila-in-merjenje-sile#scuka-1
besedilo: »Tu je vsaka črtica šteta kot $1\,\mathrm{N}$. Med $20\,\mathrm{N}$ in $30\,\mathrm{N}$ je $10\,\mathrm{N}$ razdeljenih na pet razmikov.« -/
theorem scuka_1 : 20 * N + 3 * (1 * N) = 23 * N ∧ 30 * N - 20 * N = 10 * N ∧
    odcitek (20 * N) (30 * N) 5 (20 * N) 3 ≠ 23 * N := by norm_num [N, kN, m, cm, kg, gram, g₀, odcitek]

/-- Kviz 5: 20,6 N vzame razmik 0,2 N lestvice od 0 do 1 N.
trditev: FIZ-OS-8/sila-in-merjenje-sile#scuka-2
besedilo: »Črtica tu ni vredna $0{,}2\,\mathrm{N}$ kot pri lestvici z razmiki med $0$ in $1\,\mathrm{N}$. Vrednost črtice je treba izračunati za vsak silomer posebej.« -/
theorem scuka_2 : 20 * N + 3 * (0.2 * N) = 20.6 * N ∧ (1 * N - 0 * N) / 5 = 0.2 * N ∧ (30 * N - 20 * N) / 5 ≠ 0.2 * N ∧
    odcitek (20 * N) (30 * N) 5 (20 * N) 3 ≠ 20.6 * N := by norm_num [N, kN, m, cm, kg, gram, g₀, odcitek]

/-- Kviz 5: 35 N šteje razmik kot 5 N; prav je 10 N : 5.
trditev: FIZ-OS-8/sila-in-merjenje-sile#scuka-3
besedilo: »Tu je vsak razmik štet kot $5\,\mathrm{N}$, ker je razmikov pet. Število razmikov ni vrednost razmika: $10\,\mathrm{N}$ deliš s $5$.« -/
theorem scuka_3 : 20 * N + 3 * (5 * N) = 35 * N ∧ 10 * N / 5 ≠ 5 * N ∧ (30 * N - 20 * N) / 5 = 10 * N / 5 ∧
    odcitek (20 * N) (30 * N) 5 (20 * N) 3 ≠ 35 * N := by norm_num [N, kN, m, cm, kg, gram, g₀, odcitek]

/-- Kviz 5, izid iz podatkov naloge.
trditev: FIZ-OS-8/sila-in-merjenje-sile#scuka-4
besedilo: »En razmik je $10\,\mathrm{N} : 5 = 2\,\mathrm{N}$. Trije razmiki so $6\,\mathrm{N}$, zato je sila $20\,\mathrm{N} + 6\,\mathrm{N} = 26\,\mathrm{N}$.« -/
theorem scuka_4 (d F : ℝ) (razmiki : 5 * d = 30 * N - 20 * N) (kazalec : F = 20 * N + 3 * d) :
    d = 10 * N / 5 ∧ 10 * N / 5 = 2 * N ∧ 3 * d = 6 * N ∧ F = 20 * N + 6 * N ∧ 20 * N + 6 * N = 26 * N := by
  have e : d = 2 := by
    norm_num [N, kN, m, cm, kg, gram, g₀] at *
    linarith
  rw [kazalec, e]; norm_num [N, kN, m, cm, kg, gram, g₀]

example := scuka_4 2 26 (by norm_num [N, kN, m, cm, kg, gram, g₀]) (by norm_num [N, kN, m, cm, kg, gram, g₀])

end Evklid.Lekcije.FIZ_OS_8.SilaInMerjenjeSile
