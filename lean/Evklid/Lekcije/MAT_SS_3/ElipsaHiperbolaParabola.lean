/-
vir: content/lessons/MAT-SS-3/elipsa-hiperbola-parabola.md
sha256: 7fc4a443486c214a16458443972d88942d153ddd1111d86626cbfbb3bf7cd3f4
Model: krivulja je množica točk (x, y) ∈ ℝ², ki zadoščajo enačbi. Razdalja točk je √((x − u)² + (y − v)²) (`raz`; `raz_dist`: evklidska razdalja v ravnini), razdalja
  do premice x = c je |x − c| (`vodnica_razdalja`: najmanjša razdalja do točk premice). Gorišči sta (±e, 0). Asimptota: razlika ordinat gre proti 0. Smer odprtosti
  parabole: abscise oziroma ordinate, ki jih doseže. Enote (cm, km, 1000 km) so izpuščene ali množitelj 1000. Zaokrožitve (√2000 ≈ 44,7, 2√2000 ≈ 89,4, √91 ≈ 9,54,
  √27 ≈ 5,20) so dokazane z mejo pol enote zadnjega mesta.
Ni v Leanu: zgodbe in analogije (nakup ogledala, denar, trgovini, delilec, orbite, met žoge), risbi, simulacija, GeoGebra in Desmos (razdelek 7, Primer 5 korak 6);
  odbojna lastnost parabole (vzporedni žarki se odbijejo v gorišče: razdelek 3, ustno vprašanje 3, vprašanje 5 v »Preveri se«); presek stožca s steno (»od tod ime
  stožnice«); vrstica $$y^2 = 2px$$ sama (prekratka za citat, vsebina je v `parabola_definicija`); da splošna enačba z zasukanimi osmi (B ≠ 0) opisuje stožnico
  (dokazano je, od kod pride člen Bxy, in razvrstitev pri B = 0 s središčem ali temenom v izhodišču); navodila v »Postopek«, besedila nalog, vprašanja, ponujeni
  odgovori in točkovanje.
-/
module

public import Mathlib

public section


namespace Evklid.Lekcije.MAT_SS_3.ElipsaHiperbolaParabola

open Filter Topology

/-! ## Razdalja in pomožne trditve -/
/-- Razdalja točke (x, y) od točke (u, v). -/
noncomputable def raz (x y u v : ℝ) : ℝ := Real.sqrt ((x - u) ^ 2 + (y - v) ^ 2)
/-- Pomožna: `raz` je evklidska razdalja v ravnini.
pomozno -/
theorem raz_dist (x y u v : ℝ) : dist (!₂[x, y]) (!₂[u, v]) = raz x y u v := by rw [EuclideanSpace.dist_eq, raz]; simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]
/-- Pomožna: če je (x − u)² + (y − v)² = c² in c ≥ 0, je razdalja c.
pomozno -/
theorem raz_eq {x y u v c : ℝ} (h : (x - u) ^ 2 + (y - v) ^ 2 = c ^ 2) (hc : 0 ≤ c) : raz x y u v = c := by rw [raz, h, Real.sqrt_sq hc]
/-- Pomožna: |√a − c| < e, če je c − e ≥ 0 in (c − e)² < a < (c + e)² (zaokrožitev).
pomozno -/
theorem koren_priblizno {a c e : ℝ} (he : 0 < e) (h0 : 0 ≤ c - e) (h1 : (c - e) ^ 2 < a) (h2 : a < (c + e) ^ 2) : |Real.sqrt a - c| < e := by
  rw [abs_lt]; constructor
  · have : c - e < Real.sqrt a := by rw [Real.lt_sqrt h0]; exact h1
    linarith
  · have : Real.sqrt a < c + e := by rw [Real.sqrt_lt' (by linarith)]; exact h2
    linarith
example : raz 3 4 0 0 = 5 ∧ |Real.sqrt 4 - 2| < 1 / 2 :=
  ⟨raz_eq (by norm_num) (by norm_num), koren_priblizno (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
/-- Pomožna: √(c²) = c za c ≥ 0 (polosi so korena imenovalcev).
pomozno -/
theorem koren_kvadrata {c : ℝ} (hc : 0 ≤ c) : Real.sqrt (c ^ 2) = c := Real.sqrt_sq hc
example : Real.sqrt ((5 : ℝ) ^ 2) = 5 := koren_kvadrata (by norm_num)
/-- Koren iz a je c, če je c² = a in c ≥ 0.
pomozno -/
theorem koren_je {a c : ℝ} (h : c ^ 2 = a) (hc : 0 ≤ c) : √a = c := by rw [← h, Real.sqrt_sq hc]
/-- Zamenjava osi ne spremeni razdalje.
pomozno -/
theorem raz_zamenjaj (x y u v : ℝ) : raz x y u v = raz y x v u := by unfold raz; congr 1; ring
/-- Točke elipse (a, b > 0): enačba brez ulomkov in −a ≤ x ≤ a.
pomozno -/
theorem elipsa_meje {a b x y : ℝ} (ha : 0 < a) (hb : 0 < b) (h : x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) :
    x ^ 2 * b ^ 2 + y ^ 2 * a ^ 2 = a ^ 2 * b ^ 2 ∧ -a ≤ x ∧ x ≤ a := by
  have H1 : x ^ 2 * b ^ 2 + y ^ 2 * a ^ 2 = a ^ 2 * b ^ 2 := by have := h; field_simp at this; linarith
  have : x ^ 2 ≤ a ^ 2 := by
    have : 0 ≤ y ^ 2 * a ^ 2 := by positivity
    by_contra hc; push Not at hc; nlinarith [mul_lt_mul_of_pos_right hc (by positivity : 0 < b ^ 2)]
  exact ⟨H1, by nlinarith, by nlinarith⟩
/-- Kvadrat razdalje.
pomozno -/
theorem raz_sq (x y u v : ℝ) : raz x y u v ^ 2 = (x - u) ^ 2 + (y - v) ^ 2 := Real.sq_sqrt (by positivity)
/-- Pozitivno število s kvadratom c² je c.
pomozno -/
theorem polos_iff {a c A : ℝ} (hc : 0 < c) (hA : A = c ^ 2) : (0 < a ∧ a ^ 2 = A) ↔ a = c :=
  ⟨fun ⟨h1, h2⟩ => (sq_eq_sq₀ h1.le hc.le).1 (h2.trans hA), fun h => by rw [h, hA]; exact ⟨hc, rfl⟩⟩
/-- Razdalja točke (x, y) do navpične premice x = c je |x − c|: toliko je oddaljena točka (c, y), druge točke premice niso bližje; enako za vodoravno premico y = c.
pomozno -/
theorem vodnica_razdalja (x y c : ℝ) : (raz x y c y = |x - c| ∧ ∀ t, |x - c| ≤ raz x y c t) ∧ (raz x y x c = |y - c| ∧ ∀ t, |y - c| ≤ raz x y t c) := by
  simp only [raz, sub_self]
  refine ⟨⟨?_, fun t => ?_⟩, ?_, fun t => ?_⟩
  · rw [← Real.sqrt_sq_eq_abs]; ring_nf
  · exact Real.abs_le_sqrt (by nlinarith [sq_nonneg (y - t)])
  · rw [← Real.sqrt_sq_eq_abs]; ring_nf
  · exact Real.abs_le_sqrt (by nlinarith [sq_nonneg (x - t)])

/-! ## Razlaga 1: elipsa -/
/-- Razlaga 1 (izpeljava z dvakratnim kvadriranjem): na elipsi x²/a² + y²/b² = 1 (0 < b ≤ a, e = √(a² − b²)) sta razdalji do gorišč r₁ = a + ex/a in r₂ = a − ex/a.
pomozno -/
theorem elipsa_gorisci {a b x y : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (h : x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) :
    raz x y (-Real.sqrt (a ^ 2 - b ^ 2)) 0 = a + Real.sqrt (a ^ 2 - b ^ 2) * x / a ∧
    raz x y (Real.sqrt (a ^ 2 - b ^ 2)) 0 = a - Real.sqrt (a ^ 2 - b ^ 2) * x / a := by
  set e := Real.sqrt (a ^ 2 - b ^ 2) with he
  have he2 : e ^ 2 = a ^ 2 - b ^ 2 := Real.sq_sqrt (by nlinarith)
  have he0 : 0 ≤ e := Real.sqrt_nonneg _
  have hea : e ≤ a := by nlinarith
  obtain ⟨H1, hx1, hx2⟩ := elipsa_meje ha hb h
  have K : ∀ x : ℝ, x ^ 2 * b ^ 2 + y ^ 2 * a ^ 2 = a ^ 2 * b ^ 2 → -a ≤ x → x ≤ a → raz x y (-e) 0 = a + e * x / a := by
    intro x H1 hx1 hx2
    refine raz_eq ?_ ?_
    · field_simp; linear_combination H1 + (a ^ 2 - x ^ 2) * he2
    · rw [show a + e * x / a = (a * a + e * x) / a by field_simp]; exact div_nonneg (by nlinarith) ha.le
  refine ⟨K x H1 hx1 hx2, ?_⟩
  have := K (-x) (by rw [neg_sq]; exact H1) (by linarith) (by linarith)
  rw [show raz x y e 0 = raz (-x) y (-e) 0 by unfold raz; congr 1; ring, this]; ring
/-- Razlaga 1 in Povzetek: elipsa je množica točk z r₁ + r₂ = 2a: x²/a² + y²/b² = 1 natanko tedaj, ko je vsota razdalj do gorišč (±e, 0), e = √(a² − b²), enaka 2a (0
< b ≤ a).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#elipsa-definicija
besedilo: »elipsa, $r_1 + r_2 = 2a$: $\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$« -/
theorem elipsa_definicija {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (x y : ℝ) : x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔
      raz x y (-Real.sqrt (a ^ 2 - b ^ 2)) 0 + raz x y (Real.sqrt (a ^ 2 - b ^ 2)) 0 = 2 * a := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := elipsa_gorisci ha hb hab h
    rw [h1, h2]; ring
  · intro h
    set e := Real.sqrt (a ^ 2 - b ^ 2) with he
    have he2 : e ^ 2 = a ^ 2 - b ^ 2 := Real.sq_sqrt (by nlinarith)
    set r₁ := raz x y (-e) 0
    set r₂ := raz x y e 0
    have E1 : r₁ ^ 2 = (x + e) ^ 2 + y ^ 2 := by simp only [r₁, raz]; rw [Real.sq_sqrt (by positivity)]; ring
    have E2 : r₂ ^ 2 = (x - e) ^ 2 + y ^ 2 := by simp only [r₂, raz]; rw [Real.sq_sqrt (by positivity)]; ring
    have G : a * r₁ = a ^ 2 + e * x := by linear_combination (E1 - E2 - (r₁ - r₂ - 2 * a) * h) / 4
    have key : ((x + e) ^ 2 + y ^ 2) * a ^ 2 = (a * a + e * x) ^ 2 := by linear_combination (-a ^ 2) * E1 + (a * r₁ + a ^ 2 + e * x) * G
    have H1 : x ^ 2 * b ^ 2 + y ^ 2 * a ^ 2 = a ^ 2 * b ^ 2 := by linear_combination key - (a ^ 2 - x ^ 2) * he2
    have ha0 : a ≠ 0 := ha.ne'
    have hb0 : b ≠ 0 := hb.ne'
    field_simp; linear_combination H1
example : (raz 5 0 (-Real.sqrt (5 ^ 2 - 3 ^ 2)) 0 = 5 + Real.sqrt (5 ^ 2 - 3 ^ 2) * 5 / 5 ∧
      raz 5 0 (Real.sqrt (5 ^ 2 - 3 ^ 2)) 0 = 5 - Real.sqrt (5 ^ 2 - 3 ^ 2) * 5 / 5) ∧
    raz 5 0 (-Real.sqrt (5 ^ 2 - 3 ^ 2)) 0 + raz 5 0 (Real.sqrt (5 ^ 2 - 3 ^ 2)) 0 = 2 * 5 :=
  ⟨elipsa_gorisci (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    (elipsa_definicija (by norm_num) (by norm_num) (by norm_num) 5 0).1 (by norm_num)⟩
/-- Razlaga 1 in ustno vprašanje 2: b² + e² = a² za e = √(a² − b²); teme (0, b) je od gorišča (e, 0) oddaljeno a (pravokotni trikotnik s katetama b in e).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#pitagora-elipsa
besedilo: »To teme, središče in gorišče tvorijo pravokotni trikotnik s katetama $b$ in $e$ ter hipotenuzo $a$, zato po Pitagorovem izreku velja $a^2 = b^2 + e^2$.« -/
theorem pitagora_elipsa {a b : ℝ} (ha : 0 < a) (hab : b ≤ a) (hb : 0 ≤ b) :
    b ^ 2 + Real.sqrt (a ^ 2 - b ^ 2) ^ 2 = a ^ 2 ∧ raz 0 b (Real.sqrt (a ^ 2 - b ^ 2)) 0 = a := by
  have he2 : Real.sqrt (a ^ 2 - b ^ 2) ^ 2 = a ^ 2 - b ^ 2 := Real.sq_sqrt (by nlinarith)
  exact ⟨by linarith, raz_eq (by rw [zero_sub, neg_sq, he2]; ring) ha.le⟩
example : (3 : ℝ) ^ 2 + Real.sqrt (5 ^ 2 - 3 ^ 2) ^ 2 = 5 ^ 2 ∧ raz 0 3 (Real.sqrt (5 ^ 2 - 3 ^ 2)) 0 = 5 :=
  pitagora_elipsa (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 1 in Povzetek: numerična ekscentričnost ε = e/a elipse je med 0 in 1 (0 ≤ ε < 1). Trditev velja že za vse a, b > 0 brez pogoja b ≤ a: v Leanu je √
negativnega števila 0, zato je pri b > a vrednost ε = 0.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#eps-elipsa
besedilo: »Kako sploščena je elipsa, pove **numerična ekscentričnost** $\varepsilon = \frac{e}{a}$, ki je pri elipsi med $0$ in $1$.« -/
theorem eps_elipsa {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : 0 ≤ Real.sqrt (a ^ 2 - b ^ 2) / a ∧ Real.sqrt (a ^ 2 - b ^ 2) / a < 1 := by
  refine ⟨div_nonneg (Real.sqrt_nonneg _) ha.le, ?_⟩
  rw [div_lt_one ha, Real.sqrt_lt' ha]; nlinarith
example : 0 ≤ Real.sqrt (5 ^ 2 - 3 ^ 2) / 5 ∧ Real.sqrt ((5 : ℝ) ^ 2 - 3 ^ 2) / 5 < 1 := eps_elipsa (by norm_num) (by norm_num)
/-- Razlaga 1, premisli, Povzetek: pri b = a je e = 0 in elipsa je krožnica x² + y² = a².
trditev: MAT-SS-3/elipsa-hiperbola-parabola#elipsa-kroznica
besedilo: »Pri $a = b$ je elipsa krožnica.« -/
theorem elipsa_kroznica {a : ℝ} (ha : 0 < a) (x y : ℝ) : Real.sqrt (a ^ 2 - a ^ 2) = 0 ∧ (x ^ 2 / a ^ 2 + y ^ 2 / a ^ 2 = 1 ↔ x ^ 2 + y ^ 2 = a ^ 2) := by
  refine ⟨by simp, ?_⟩
  have : a ^ 2 ≠ 0 := by positivity
  rw [← add_div, div_eq_one_iff_eq this]
example : Real.sqrt ((1 : ℝ) ^ 2 - 1 ^ 2) = 0 ∧ ((0 : ℝ) ^ 2 / 1 ^ 2 + 1 ^ 2 / 1 ^ 2 = 1 ↔ (0 : ℝ) ^ 2 + 1 ^ 2 = 1 ^ 2) := elipsa_kroznica one_pos 0 1
/-- Preveri se, vprašanje 3 (in premisli 1): pri stalnem a se z večanjem b ∈ (0, a] ekscentričnost ε = √(a² − b²)/a manjša, v b = a je 0 in gre proti 0, ko gre b
proti a.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#eps-pada
besedilo: »Obris postaja vse bolj okrogel, $e$ in $\varepsilon$ se manjšata. Ko se žebljička združita, je $e = 0$ in $b = a$: nariše krožnico s polmerom $a$.« -/
theorem eps_pada {a : ℝ} (ha : 0 < a) : (∀ b₁ b₂, 0 < b₁ → b₁ < b₂ → b₂ ≤ a → Real.sqrt (a ^ 2 - b₂ ^ 2) / a < Real.sqrt (a ^ 2 - b₁ ^ 2) / a) ∧
    Real.sqrt (a ^ 2 - a ^ 2) / a = 0 ∧ Tendsto (fun b => Real.sqrt (a ^ 2 - b ^ 2) / a) (𝓝[<] a) (𝓝 0) := by
  refine ⟨fun b₁ b₂ h1 h2 h3 => ?_, by simp, ?_⟩
  · apply div_lt_div_of_pos_right _ ha
    exact Real.sqrt_lt_sqrt (by nlinarith) (by nlinarith)
  · have : Tendsto (fun b => Real.sqrt (a ^ 2 - b ^ 2) / a) (𝓝 a) (𝓝 (Real.sqrt (a ^ 2 - a ^ 2) / a)) :=
      ((by fun_prop : Continuous fun b : ℝ => Real.sqrt (a ^ 2 - b ^ 2) / a).tendsto a)
    simp only [sub_self, Real.sqrt_zero, zero_div] at this
    exact this.mono_left nhdsWithin_le_nhds
example : Real.sqrt ((1 : ℝ) ^ 2 - 1 ^ 2) / 1 = 0 := (eps_pada one_pos).2.1
/-- Razlaga 1, tabela: za gorišči (±4, 0) so razdalje točk (5, 0), (0, 3), (4; 1,8), (−5, 0) 9 + 1, 5 + 5, 8,2 + 1,8, 1 + 9, vsota vedno 10; teme (5, 0) preverimo:
25/25 + 0 = 1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#elipsa-tabela
besedilo: »| $(5, 0)$ | $9$ | $1$ | $10$ | | $(0, 3)$ | $5$ | $5$ | $10$ | | $(4;\; 1{,}8)$ | $8{,}2$ | $1{,}8$ | $10$ | | $(-5, 0)$ | $1$ | $9$ | $10$ |« -/
theorem elipsa_tabela : (raz 5 0 (-4) 0 = 9 ∧ raz 5 0 4 0 = 1) ∧ (raz 0 3 (-4) 0 = 5 ∧ raz 0 3 4 0 = 5) ∧
    (raz 4 (18 / 10) (-4) 0 = 82 / 10 ∧ raz 4 (18 / 10) 4 0 = 18 / 10) ∧ (raz (-5) 0 (-4) 0 = 1 ∧ raz (-5) 0 4 0 = 9) ∧
    (9 + 1 : ℝ) = 10 ∧ (5 + 5 : ℝ) = 10 ∧ (82 / 10 + 18 / 10 : ℝ) = 10 ∧ (1 + 9 : ℝ) = 10 ∧ (25 : ℝ) / 25 + 0 = 1 := by
  refine ⟨⟨raz_eq ?_ ?_, raz_eq ?_ ?_⟩, ⟨raz_eq ?_ ?_, raz_eq ?_ ?_⟩, ⟨raz_eq ?_ ?_, raz_eq ?_ ?_⟩, ⟨raz_eq ?_ ?_, raz_eq ?_ ?_⟩, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
/-- Elipsa iz definicije z danima goriščema (±e, 0) in vsoto s = 2a: imenovalca sta A = a² in B = a² − e².
pomozno -/
theorem elipsa_iz_e {a e A B s : ℝ} (ha : 0 < a) (he : 0 ≤ e) (hea : e < a) (hA : A = a ^ 2) (hB : B = a ^ 2 - e ^ 2) (hs : s = 2 * a) (x y : ℝ) :
    x ^ 2 / A + y ^ 2 / B = 1 ↔ raz x y (-e) 0 + raz x y e 0 = s := by
  have hB0 : 0 < B := by nlinarith
  have := elipsa_definicija ha (Real.sqrt_pos.2 hB0) (Real.sqrt_le_iff.2 ⟨ha.le, by nlinarith⟩) x y
  rw [Real.sq_sqrt hB0.le, show a ^ 2 - B = e ^ 2 by rw [hB]; ring, Real.sqrt_sq he] at this
  rw [hA, hs]; exact this
/-- Razlaga 1: na elipsi z goriščema (±4, 0) je vsota razdalj natanko 10; os x seka v (±5, 0), os y v (0, ±3); dolžina daljše osi je 10, njena polovica 5; dolžina
krajše osi je 6, njena polovica 3.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#osi-elipse
besedilo: »Vsota je vedno $10$. To je dolžina daljše osi elipse, ki jo imenujemo **velika os** (tudi glavna os). Njena polovica je **velika polos** $a$, tu $a = 5$. Krajša os je **mala os** (tudi stranska os), njena polovica je **mala polos** $b$, tu $b = 3$« -/
theorem osi_elipse : (∀ x y : ℝ, x ^ 2 / 25 + y ^ 2 / 9 = 1 ↔ raz x y (-4) 0 + raz x y 4 0 = 10) ∧
    (∀ x : ℝ, x ^ 2 / 25 + 0 ^ 2 / 9 = 1 ↔ x = 5 ∨ x = -5) ∧ (∀ y : ℝ, 0 ^ 2 / 25 + y ^ 2 / 9 = 1 ↔ y = 3 ∨ y = -3) ∧
    raz (-5) 0 5 0 = 10 ∧ (10 : ℝ) / 2 = 5 ∧ raz 0 (-3) 0 3 = 6 ∧ (6 : ℝ) / 2 = 3 := by
  refine ⟨elipsa_iz_e (a := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    fun x => ?_, fun y => ?_, raz_eq (by norm_num) (by norm_num), by norm_num, raz_eq (by norm_num) (by norm_num),
    by norm_num⟩ <;> rw [← sq_eq_sq_iff_eq_or_eq_neg] <;> constructor <;> intro h <;> linarith
/-- Razlaga 1: iz definicije (vsota razdalj temena (0, b) do gorišč (±e, 0) je 2a) sledi, da je vsaka od razdalj a, da v pravokotnem trikotniku s katetama b in e ter
hipotenuzo a velja b² + e² = a² in da je e = √(a² − b²).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#zveza-elipsa
besedilo: »Zdaj poglej točko $(0, 3)$ na vrhu elipse. Od nje do gorišča je $a$, ker sta obe razdalji enaki in skupaj dasta $2a$. Razdaljo $e$ od središča do gorišča imenujemo **linearna ekscentričnost**. Točka $(0, 3)$, središče in gorišče tvorijo pravokotni trikotnik s katetama $b$ in $e$ ter hipotenuzo $a$. Po Pitagorovem izreku je $b^2 + e^2 = a^2$, torej je $e = \sqrt{a^2 - b^2}$.« -/
theorem zveza_elipsa {a b e : ℝ} (hb : 0 ≤ b) (he : 0 ≤ e) (h : raz 0 b (-e) 0 + raz 0 b e 0 = 2 * a) :
    raz 0 b (-e) 0 = a ∧ raz 0 b e 0 = a ∧ raz 0 b 0 0 = b ∧ raz 0 0 e 0 = e ∧ b ^ 2 + e ^ 2 = a ^ 2 ∧ e = √(a ^ 2 - b ^ 2) := by
  have h1 : raz 0 b (-e) 0 = raz 0 b e 0 := by unfold raz; congr 1; ring
  have h2 : raz 0 b e 0 = a := by linarith
  have h3 := raz_sq 0 b e 0
  rw [h2] at h3
  exact ⟨h1.trans h2, h2, raz_eq (by ring) hb, raz_eq (by ring) he, by linarith,
    (koren_je (by linarith) he).symm⟩
example := zveza_elipsa (a := 5) (b := 3) (e := 4) (by norm_num) (by norm_num)
  (by rw [raz_eq (c := 5) (by norm_num) (by norm_num), raz_eq (c := 5) (by norm_num) (by norm_num)]; norm_num)
/-- Razlaga 1: r₁ + r₂ = 2a zapišemo s koordinatami; po prvem kvadriranju ostane a·r₂ = a² − ex, po drugem enačba elipse z b² = a² − e²; preizkus s temenom (5, 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#elipsa-izpeljava
besedilo: »Šele na koncu zapišemo pravilo s simboli. Elipsa je množica točk z $r_1 + r_2 = 2a$. Če ta pogoj zapišeš s koordinatami in dvakrat kvadriraš, dobiš enačbo elipse (preveri jo s temenom $(5, 0)$: $\frac{25}{25} + 0 = 1$):« -/
theorem elipsa_izpeljava {a b e : ℝ} (ha : 0 < a) (hb : 0 < b) (he : 0 ≤ e) (hab : b ^ 2 = a ^ 2 - e ^ 2) (x y : ℝ) :
    (raz x y (-e) 0 + raz x y e 0 = 2 * a ↔ a * raz x y e 0 = a ^ 2 - e * x) ∧ (a * raz x y e 0 = a ^ 2 - e * x ↔ x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) ∧
    (5 : ℝ) ^ 2 / 25 + 0 ^ 2 / 9 = 25 / 25 + 0 ∧ (25 : ℝ) / 25 + 0 = 1 := by
  have D := elipsa_iz_e ha he (by nlinarith) rfl hab rfl x y
  have K : a * raz x y e 0 = a ^ 2 - e * x ↔ x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 := by
    constructor
    · intro h
      have h2 : a ^ 2 * ((x - e) ^ 2 + (y - 0) ^ 2) = (a ^ 2 - e * x) ^ 2 := by rw [← raz_sq, ← h]; ring
      field_simp; linear_combination h2 + (x ^ 2 - a ^ 2) * hab
    · intro h
      have := (elipsa_gorisci ha hb (by nlinarith) h).2
      rw [show a ^ 2 - b ^ 2 = e ^ 2 by rw [hab]; ring, Real.sqrt_sq he] at this
      rw [this]; field_simp
  exact ⟨D.symm.trans K.symm, K, by norm_num, by norm_num⟩
example := elipsa_izpeljava (a := 5) (b := 3) (e := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num) 5 0
/-- Razlaga 1 in Povzetek: množica točk z vsoto razdalj 2a do gorišč (±e, 0), 0 ≤ e < a, je krivulja z enačbo x²/a² + y²/b² = 1, kjer je b = √(a² − e²).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#enacba-elipse
besedilo: »$$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$$« -/
theorem enacba_elipse {a b e : ℝ} (ha : 0 < a) (he : 0 ≤ e) (hea : e < a) (hb : b = √(a ^ 2 - e ^ 2)) :
    {T : ℝ × ℝ | raz T.1 T.2 (-e) 0 + raz T.1 T.2 e 0 = 2 * a} = {T | T.1 ^ 2 / a ^ 2 + T.2 ^ 2 / b ^ 2 = 1} :=
  Set.ext fun T => (elipsa_iz_e ha he hea rfl (by rw [hb, Real.sq_sqrt (by nlinarith)]) rfl T.1 T.2).symm
example := enacba_elipse (a := 5) (e := 4) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Razlaga 2: hiperbola -/
/-- Razlaga 2: na hiperboli x²/a² − y²/b² = 1 (a, b > 0, e = √(a² + b²)) je x² ≥ a², r₁ = |a + ex/a|, r₂ = |a − ex/a|; na desni veji (x ≥ a) je r₁ − r₂ = 2a, na levi
(x ≤ −a) r₁ − r₂ = −2a.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#hiperbola-gorisci
besedilo: »Točke, ki so bližje $F_2$, tvorijo desno vejo. Na levi je zrcalna veja točk, bližjih $F_1$.« -/
theorem hiperbola_gorisci {a b x y : ℝ} (ha : 0 < a) (hb : 0 < b) (h : x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1) : a ^ 2 ≤ x ^ 2 ∧
    raz x y (-Real.sqrt (a ^ 2 + b ^ 2)) 0 = |a + Real.sqrt (a ^ 2 + b ^ 2) * x / a| ∧
    raz x y (Real.sqrt (a ^ 2 + b ^ 2)) 0 = |a - Real.sqrt (a ^ 2 + b ^ 2) * x / a| ∧
    (a ≤ x → raz x y (-Real.sqrt (a ^ 2 + b ^ 2)) 0 - raz x y (Real.sqrt (a ^ 2 + b ^ 2)) 0 = 2 * a) ∧
    (x ≤ -a → raz x y (-Real.sqrt (a ^ 2 + b ^ 2)) 0 - raz x y (Real.sqrt (a ^ 2 + b ^ 2)) 0 = -2 * a) := by
  set e := Real.sqrt (a ^ 2 + b ^ 2) with he
  have he2 : e ^ 2 = a ^ 2 + b ^ 2 := Real.sq_sqrt (by positivity)
  have he0 : 0 ≤ e := Real.sqrt_nonneg _
  have hea : a < e := by nlinarith
  have H1 : x ^ 2 * b ^ 2 - y ^ 2 * a ^ 2 = a ^ 2 * b ^ 2 := by have := h; field_simp at this; linarith
  have hx : a ^ 2 ≤ x ^ 2 := by
    have : 0 ≤ y ^ 2 * a ^ 2 := by positivity
    by_contra hc; push Not at hc; nlinarith [mul_lt_mul_of_pos_right hc (by positivity : 0 < b ^ 2)]
  have K : ∀ x : ℝ, x ^ 2 * b ^ 2 - y ^ 2 * a ^ 2 = a ^ 2 * b ^ 2 → raz x y (-e) 0 = |a + e * x / a| := by
    intro x H1
    rw [raz, ← Real.sqrt_sq_eq_abs]; congr 1
    field_simp; linear_combination -H1 + (a ^ 2 - x ^ 2) * he2
  have r1 := K x H1
  have r2 : raz x y e 0 = |a - e * x / a| := by
    rw [show raz x y e 0 = raz (-x) y (-e) 0 by unfold raz; congr 1; ring, K (-x) (by rw [neg_sq]; exact H1)]; congr 1; ring
  refine ⟨hx, r1, r2, fun hxa => ?_, fun hxa => ?_⟩
  · have hq : a < e * x / a := by rw [lt_div_iff₀ ha]; nlinarith
    rw [r1, r2, abs_of_pos (by linarith), abs_of_neg (by linarith)]; ring
  · have hq : e * x / a < -a := by rw [div_lt_iff₀ ha]; nlinarith
    rw [r1, r2, abs_of_neg (by linarith), abs_of_pos (by linarith)]; ring
/-- Razlaga 2, Povzetek, ustno vprašanje 1: hiperbola je množica točk z |r₁ − r₂| = 2a: x²/a² − y²/b² = 1 natanko tedaj, ko je absolutna razlika razdalj do gorišč
(±e, 0), e = √(a² + b²), enaka 2a.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#hiperbola-definicija
besedilo: »hiperbola, $\lvert r_1 - r_2\rvert = 2a$: $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$« -/
theorem hiperbola_definicija {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (x y : ℝ) : x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔
      |raz x y (-Real.sqrt (a ^ 2 + b ^ 2)) 0 - raz x y (Real.sqrt (a ^ 2 + b ^ 2)) 0| = 2 * a := by
  constructor
  · intro h
    obtain ⟨hx, -, -, hd, hl⟩ := hiperbola_gorisci ha hb h
    rcases le_or_gt a x with hxa | hxa
    · rw [hd hxa, abs_of_pos (by linarith)]
    · have : x ≤ -a := by nlinarith
      rw [hl this, abs_of_neg (by linarith)]; ring
  · intro h
    set e := Real.sqrt (a ^ 2 + b ^ 2) with he
    have he2 : e ^ 2 = a ^ 2 + b ^ 2 := Real.sq_sqrt (by positivity)
    set r₁ := raz x y (-e) 0
    set r₂ := raz x y e 0
    have E1 : r₁ ^ 2 = (x + e) ^ 2 + y ^ 2 := by simp only [r₁, raz]; rw [Real.sq_sqrt (by positivity)]; ring
    have E2 : r₂ ^ 2 = (x - e) ^ 2 + y ^ 2 := by simp only [r₂, raz]; rw [Real.sq_sqrt (by positivity)]; ring
    have key : ((x + e) ^ 2 + y ^ 2) * a ^ 2 = (a * a + e * x) ^ 2 := by
      rcases abs_eq (by linarith : (0 : ℝ) ≤ 2 * a) |>.1 h with E3 | E3
      · have G : a * r₁ = a ^ 2 + e * x := by linear_combination (E1 - E2 - (r₁ + r₂ - 2 * a) * E3) / 4
        linear_combination (-a ^ 2) * E1 + (a * r₁ + a ^ 2 + e * x) * G
      · have G : a * r₁ = -(a ^ 2 + e * x) := by linear_combination -(E1 - E2 - (r₁ + r₂ + 2 * a) * E3) / 4
        linear_combination (-a ^ 2) * E1 + (a * r₁ - a ^ 2 - e * x) * G
    have H1 : x ^ 2 * b ^ 2 - y ^ 2 * a ^ 2 = a ^ 2 * b ^ 2 := by linear_combination -key + (a ^ 2 - x ^ 2) * he2
    have ha0 : a ≠ 0 := ha.ne'
    have hb0 : b ≠ 0 := hb.ne'
    field_simp; linear_combination H1
example := hiperbola_gorisci (a := 4) (b := 3) (x := 4) (y := 0) (by norm_num) (by norm_num) (by norm_num)
example : |raz 4 0 (-Real.sqrt (4 ^ 2 + 3 ^ 2)) 0 - raz 4 0 (Real.sqrt (4 ^ 2 + 3 ^ 2)) 0| = 2 * 4 :=
  (hiperbola_definicija (by norm_num) (by norm_num) 4 0).1 (by norm_num)
/-- Hiperbola iz definicije z danima goriščema (±e, 0) in razliko s = 2a: imenovalca sta A = a² in B = e² − a²; točke z r₁ − r₂ = s so desna veja (x ≥ a).
pomozno -/
theorem hiperbola_iz_e {a e A B s : ℝ} (ha : 0 < a) (hea : a < e) (hA : A = a ^ 2) (hB : B = e ^ 2 - a ^ 2)
    (hs : s = 2 * a) (x y : ℝ) : (x ^ 2 / A - y ^ 2 / B = 1 ↔ |raz x y (-e) 0 - raz x y e 0| = s) ∧
    (raz x y (-e) 0 - raz x y e 0 = s ↔ x ^ 2 / A - y ^ 2 / B = 1 ∧ a ≤ x) := by
  have hB0 : 0 < B := by nlinarith
  have q : √(a ^ 2 + √B ^ 2) = e := koren_je (by rw [Real.sq_sqrt hB0.le, hB]; ring) (by linarith)
  have d := hiperbola_definicija ha (Real.sqrt_pos.2 hB0) x y
  have g := fun h => hiperbola_gorisci (x := x) (y := y) ha (Real.sqrt_pos.2 hB0) h
  rw [q] at d g
  rw [Real.sq_sqrt hB0.le, ← hA, ← hs] at d
  rw [Real.sq_sqrt hB0.le, ← hA, ← hs] at g
  refine ⟨d, fun h => ?_, fun h => (g h.1).2.2.2.1 h.2⟩
  have hh := d.2 (by rw [h, abs_of_pos (by linarith)])
  refine ⟨hh, ?_⟩
  by_contra hc; push Not at hc
  have hx := (g hh).1
  have := (g hh).2.2.2.2 (by rw [hA] at hx; nlinarith)
  linarith
/-- Razlaga 2 in Povzetek: množica točk z absolutno razliko razdalj 2a do gorišč (±e, 0), 0 < a < e, je krivulja z enačbo x²/a² − y²/b² = 1, kjer je b = √(e² − a²).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#enacba-hiperbole
besedilo: »$$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$$« -/
theorem enacba_hiperbole {a b e : ℝ} (ha : 0 < a) (hea : a < e) (hb : b = √(e ^ 2 - a ^ 2)) :
    {T : ℝ × ℝ | |raz T.1 T.2 (-e) 0 - raz T.1 T.2 e 0| = 2 * a} = {T | T.1 ^ 2 / a ^ 2 - T.2 ^ 2 / b ^ 2 = 1} :=
  Set.ext fun T => (hiperbola_iz_e ha hea rfl (by rw [hb, Real.sq_sqrt (by nlinarith)]) rfl T.1 T.2).1.symm
example := enacba_hiperbole (a := 4) (e := 5) (by norm_num) (by norm_num) rfl
/-- Razlaga 2, premisli: za vsako točko T sta trikotniški neenakosti |F₁F₂| ≤ r₁ + r₂ in |r₁ − r₂| ≤ |F₁F₂| (gorišči (±e, 0), |F₁F₂| = 2e); pri elipsi z b > 0 je e <
a, pri hiperboli z b > 0 je e > a.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#premisli-trikotnik
besedilo: »V trikotniku $F_1 T F_2$ je vsaka stranica krajša od vsote drugih dveh in daljša od njune razlike.« -/
theorem premisli_trikotnik (x y e : ℝ) (he : 0 ≤ e) : 2 * e ≤ raz x y (-e) 0 + raz x y e 0 ∧ |raz x y (-e) 0 - raz x y e 0| ≤ 2 * e := by
  have d : dist (!₂[-e, (0 : ℝ)]) (!₂[e, 0]) = 2 * e := by rw [raz_dist]; exact raz_eq (by ring) (by linarith)
  constructor
  · have := dist_triangle (!₂[-e, (0 : ℝ)]) (!₂[x, y]) (!₂[e, 0])
    rw [d, dist_comm, raz_dist, raz_dist] at this; exact this
  · have := abs_dist_sub_le (!₂[-e, (0 : ℝ)]) (!₂[e, 0]) (!₂[x, y])
    rw [dist_comm (!₂[-e, (0 : ℝ)]) (!₂[x, y]), dist_comm (!₂[e, (0 : ℝ)]) (!₂[x, y]), raz_dist, raz_dist, d] at this
    exact this
example : 2 * 4 ≤ raz 0 3 (-4) 0 + raz 0 3 4 0 := (premisli_trikotnik 0 3 4 (by norm_num)).1
/-- Razlaga 2, premisli (strogo): pri elipsi (0 < b ≤ a) je e = √(a² − b²) < a, pri hiperboli (a, b > 0) je e = √(a² + b²) > a. Prvi del velja že za vse a, b > 0
brez pogoja b ≤ a (v Leanu je √ negativnega števila 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#premisli-e
besedilo: »Pri elipsi je zato $2a = r_1 + r_2 > 2e$. Pri hiperboli je $2a = |r_1 - r_2| < 2e$.« -/
theorem premisli_e (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : Real.sqrt (a ^ 2 - b ^ 2) < a ∧ a < Real.sqrt (a ^ 2 + b ^ 2) := by
  constructor
  · rw [Real.sqrt_lt' ha]; nlinarith
  · rw [Real.lt_sqrt ha.le]; nlinarith
example : Real.sqrt ((5 : ℝ) ^ 2 - 3 ^ 2) < 5 ∧ (5 : ℝ) < Real.sqrt (5 ^ 2 + 3 ^ 2) := premisli_e 5 3 (by norm_num) (by norm_num)
/-- Razlaga 2, tabela: za gorišči (±5, 0) imajo (4, 0), (5; 2,25), (8, √27) razdalje 9 in 1, 10,25 in 2,25, 14 in 6 (razlika 8); a = 4, b = √(25 − 16) = 3.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#hiperbola-tabela
besedilo: »| $(4, 0)$ | $9$ | $1$ | $8$ | | $(5; 2{,}25)$ | $10{,}25$ | $2{,}25$ | $8$ | | $(8, \sqrt{27})$ | $14$ | $6$ | $8$ |« -/
theorem hiperbola_tabela : (raz 4 0 (-5) 0 = 9 ∧ raz 4 0 5 0 = 1) ∧ (raz 5 (225 / 100) (-5) 0 = 1025 / 100 ∧ raz 5 (225 / 100) 5 0 = 225 / 100) ∧
    (raz 8 (Real.sqrt 27) (-5) 0 = 14 ∧ raz 8 (Real.sqrt 27) 5 0 = 6) ∧
    (9 - 1 : ℝ) = 8 ∧ (1025 / 100 - 225 / 100 : ℝ) = 8 ∧ (14 - 6 : ℝ) = 8 ∧ Real.sqrt (25 - 16) = 3 := by
  have s : Real.sqrt 27 ^ 2 = 27 := Real.sq_sqrt (by norm_num)
  refine ⟨⟨raz_eq ?_ ?_, raz_eq ?_ ?_⟩, ⟨raz_eq ?_ ?_, raz_eq ?_ ?_⟩, ⟨raz_eq ?_ ?_, raz_eq ?_ ?_⟩, ?_, ?_, ?_, koren_je ?_ ?_⟩ <;> norm_num [s]
/-- Razlaga 2: veja y = (b/a)√(x² − a²) (x ≥ a) leži na hiperboli in se bliža asimptoti y = (b/a)x: razlika (b/a)x − (b/a)√(x² − a²) gre proti 0 (a, b > 0); oglišče
(a, b) pravokotnika leži na asimptoti.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#asimptota
besedilo: »Veji se oddaljujeta in se vse bolj približujeta dvema premicama skozi središče, **asimptotama** $y = \pm \frac{b}{a} x$. Narišeš ju kot diagonali pravokotnika s stranicama $2a$ in $2b$ okoli središča.« -/
theorem asimptota {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : (∀ x, a ≤ x → x ^ 2 / a ^ 2 - (b / a * Real.sqrt (x ^ 2 - a ^ 2)) ^ 2 / b ^ 2 = 1) ∧
    Tendsto (fun x => b / a * x - b / a * Real.sqrt (x ^ 2 - a ^ 2)) atTop (𝓝 0) ∧ b = b / a * a := by
  refine ⟨fun x hx => ?_, ?_, by field_simp⟩
  · have hs : Real.sqrt (x ^ 2 - a ^ 2) ^ 2 = x ^ 2 - a ^ 2 := Real.sq_sqrt (by nlinarith)
    rw [mul_pow, hs]; field_simp; ring
  · have up : Tendsto (fun x : ℝ => b / a * (a ^ 2 / x)) atTop (𝓝 0) := by
      have := (tendsto_const_nhds (x := a ^ 2)).div_atTop tendsto_id
      simpa using this.const_mul (b / a)
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds up ?_ ?_
    · filter_upwards [eventually_ge_atTop a] with x hx
      have hs0 := Real.sqrt_nonneg (x ^ 2 - a ^ 2)
      have hs : Real.sqrt (x ^ 2 - a ^ 2) ^ 2 = x ^ 2 - a ^ 2 := Real.sq_sqrt (by nlinarith)
      have : Real.sqrt (x ^ 2 - a ^ 2) ≤ x := by nlinarith
      have : 0 ≤ b / a := by positivity
      nlinarith
    · filter_upwards [eventually_ge_atTop a] with x hx
      have hx0 : 0 < x := by linarith
      have hs0 := Real.sqrt_nonneg (x ^ 2 - a ^ 2)
      have hs : Real.sqrt (x ^ 2 - a ^ 2) ^ 2 = x ^ 2 - a ^ 2 := Real.sq_sqrt (by nlinarith)
      have hle : Real.sqrt (x ^ 2 - a ^ 2) ≤ x := by nlinarith
      have h1 : x - Real.sqrt (x ^ 2 - a ^ 2) ≤ a ^ 2 / x := by rw [le_div_iff₀ hx0]; nlinarith
      have : 0 ≤ b / a := by positivity
      calc b / a * x - b / a * Real.sqrt (x ^ 2 - a ^ 2) = b / a * (x - Real.sqrt (x ^ 2 - a ^ 2)) := by ring
        _ ≤ b / a * (a ^ 2 / x) := mul_le_mul_of_nonneg_left h1 this
example : Tendsto (fun x => 3 / 4 * x - 3 / 4 * Real.sqrt (x ^ 2 - 4 ^ 2)) atTop (𝓝 (0 : ℝ)) :=
  (asimptota (by norm_num : (0 : ℝ) < 4) (by norm_num : (0 : ℝ) < 3)).2.1
/-- Razlaga 2: tudi ostale tri veje se bližajo asimptotama: spodnja desna y = −(b/a)√(x² − a²) asimptoti y = −(b/a)x za x → ∞, leva zgornja y = (b/a)√(x² − a²)
asimptoti y = −(b/a)x in leva spodnja y = −(b/a)√(x² − a²) asimptoti y = (b/a)x za x → −∞ (a, b > 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#asimptota-veje
besedilo: »Asimptoti sta premici $y = \pm\frac{b}{a}x$, ki se jima veji hiperbole vse bolj približujeta.« -/
theorem asimptota_veje {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : Tendsto (fun x => b / a * x - b / a * Real.sqrt (x ^ 2 - a ^ 2)) atTop (𝓝 0) ∧
    Tendsto (fun x => -(b / a) * x - (-(b / a) * Real.sqrt (x ^ 2 - a ^ 2))) atTop (𝓝 0) ∧
    Tendsto (fun x => -(b / a) * x - b / a * Real.sqrt (x ^ 2 - a ^ 2)) atBot (𝓝 0) ∧
    Tendsto (fun x => b / a * x - (-(b / a) * Real.sqrt (x ^ 2 - a ^ 2))) atBot (𝓝 0) := by
  have h := (asimptota ha hb).2.1
  have hn : Tendsto (fun x => -(b / a * x - b / a * Real.sqrt (x ^ 2 - a ^ 2))) atTop (𝓝 0) := by simpa using h.neg
  have hl := h.comp tendsto_neg_atBot_atTop
  have hln := hn.comp tendsto_neg_atBot_atTop
  refine ⟨h, ?_, ?_, ?_⟩
  · refine hn.congr fun x => ?_; ring
  · refine hl.congr fun x => ?_; simp only [Function.comp, neg_sq]; ring
  · refine hln.congr fun x => ?_; simp only [Function.comp, neg_sq]; ring
example := asimptota_veje (by norm_num : (0 : ℝ) < 4) (by norm_num : (0 : ℝ) < 3)
/-- Razlaga 2 in 5, Povzetek: y = 12/x je xy = 12 (x ≠ 0), po zasuku za 45° (u = (x + y)/√2, v = (x − y)/√2) hiperbola u²/24 − v²/24 = 1; koordinatni osi sta
asimptoti (12/x → 0 v ±∞, 12/x → +∞ za x → 0⁺).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#hiperbola-12
besedilo: »Graf funkcije $y = \frac{12}{x}$ iz racionalnih funkcij je tudi hiperbola, le zasukana: asimptoti sta koordinatni osi.« -/
theorem hiperbola_12 : (∀ x y : ℝ, x ≠ 0 → (y = 12 / x ↔ x * y = 12)) ∧
    (∀ x y : ℝ, x * y = 12 ↔ ((x + y) / Real.sqrt 2) ^ 2 / 24 - ((x - y) / Real.sqrt 2) ^ 2 / 24 = 1) ∧
    Tendsto (fun x : ℝ => 12 / x) atTop (𝓝 0) ∧ Tendsto (fun x : ℝ => 12 / x) atBot (𝓝 0) ∧ Tendsto (fun x : ℝ => 12 / x) (𝓝[>] 0) atTop := by
  have s : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨fun x y hx => ⟨fun h => by rw [h]; field_simp, fun h => by field_simp; linarith⟩,
    fun x y => ?_, tendsto_const_nhds.div_atTop tendsto_id, tendsto_const_nhds.div_atBot tendsto_id, ?_⟩
  · rw [div_pow, div_pow, s]
    constructor
    · intro h; linear_combination h / 12
    · intro h; linear_combination 12 * h
  · simpa [div_eq_mul_inv] using tendsto_inv_nhdsGT_zero.const_mul_atTop (by norm_num : (0 : ℝ) < 12)
example := hiperbola_12.1 3 4 (by norm_num)

/-! ## Razlaga 3: parabola -/
/-- Pomožna: točka je enako oddaljena od (u, v) in od premice z »razdaljo« |d| natanko tedaj, ko velja (x − u)² + (y − v)² = d².
pomozno -/
theorem enako_oddaljena (x y u v d : ℝ) : raz x y u v = |d| ↔ (x - u) ^ 2 + (y - v) ^ 2 = d ^ 2 := by
  rw [raz, ← Real.sqrt_sq_eq_abs, Real.sqrt_inj (by positivity) (sq_nonneg _)]
/-- Razlaga 3 in Povzetek: y² = 2px natanko tedaj, ko je točka enako oddaljena od gorišča (p/2, 0) in od vodnice x = −p/2 (razdalja do vodnice je |x + p/2|).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-definicija
besedilo: »Gorišče je v točki $\left(\frac{p}{2}, 0\right)$, vodnica je premica $x = -\frac{p}{2}$. Enačba parabole z osjo na osi $x$ je $$y^2 = 2px$$« -/
theorem parabola_definicija (p x y : ℝ) : y ^ 2 = 2 * p * x ↔ raz x y (p / 2) 0 = |x + p / 2| := by
  rw [enako_oddaljena]; constructor <;> intro h <;> linear_combination h
/-- Razlaga 3, tabela smeri: y² = −2px ima gorišče (−p/2, 0) in vodnico x = p/2; x² = 2py gorišče (0, p/2) in vodnico y = −p/2; x² = −2py gorišče (0, −p/2) in
vodnico y = p/2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-smeri
besedilo: »| $y^2 = -2px$ | $\left(-\frac{p}{2}, 0\right)$ | $x = \frac{p}{2}$ | | $x^2 = 2py$ | $\left(0, \frac{p}{2}\right)$ | $y = -\frac{p}{2}$ | | $x^2 = -2py$ | $\left(0, -\frac{p}{2}\right)$ | $y = \frac{p}{2}$ |« -/
theorem parabola_smeri (p x y : ℝ) : (y ^ 2 = -2 * p * x ↔ raz x y (-p / 2) 0 = |x - p / 2|) ∧ (x ^ 2 = 2 * p * y ↔ raz x y 0 (p / 2) = |y + p / 2|) ∧
    (x ^ 2 = -2 * p * y ↔ raz x y 0 (-p / 2) = |y - p / 2|) := by refine ⟨?_, ?_, ?_⟩ <;> rw [enako_oddaljena] <;> constructor <;> intro h <;> linear_combination h
/-- Razlaga 3: točke, enako oddaljene od gorišča F(1, 0) in vodnice x = −1, so natanko točke parabole y² = 4x.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-1
besedilo: »Njene točke so od gorišča in od vodnice enako oddaljene. Za gorišče $F(1, 0)$ in vodnico $x = -1$« -/
theorem parabola_1 (x y : ℝ) : raz x y 1 0 = |x - -1| ↔ y ^ 2 = 4 * x := by rw [enako_oddaljena]; constructor <;> intro h <;> linear_combination h
/-- Enačba y² = c ima rešitev natanko pri c ≥ 0.
pomozno -/
theorem kvadrat_obstaja (c : ℝ) : (∃ y : ℝ, y ^ 2 = c) ↔ 0 ≤ c := ⟨fun ⟨y, h⟩ => h ▸ sq_nonneg y, fun h => ⟨√c, Real.sq_sqrt h⟩⟩
/-- Razlaga 3 (p > 0): y² = ±2px je simetrična glede na os x, x² = ±2py glede na os y; y² = 2px pokrije natanko x ≥ 0 (odprta v desno), y² = −2px x ≤ 0 (v levo), x²
= 2py y ≥ 0 (navzgor), x² = −2py y ≤ 0 (navzdol); razdalja med goriščem in vodnico je pri vseh p.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-odprtost
besedilo: »Parabola se lahko odpira v štiri smeri. Kvadrirana spremenljivka pove os: pri $y^2$ je os parabole os $x$, pri $x^2$ os $y$. Brez minusa pred $2p$ je parabola odprta v desno oziroma navzgor, minus obrne smer v levo oziroma navzdol. Število $p > 0$ je še vedno razdalja med goriščem in vodnico.« -/
theorem parabola_odprtost {p : ℝ} (hp : 0 < p) : (∀ x y : ℝ, (y ^ 2 = 2 * p * x ↔ (-y) ^ 2 = 2 * p * x) ∧ (y ^ 2 = -2 * p * x ↔ (-y) ^ 2 = -2 * p * x) ∧
      (x ^ 2 = 2 * p * y ↔ (-x) ^ 2 = 2 * p * y) ∧ (x ^ 2 = -2 * p * y ↔ (-x) ^ 2 = -2 * p * y)) ∧
    (∀ x : ℝ, (∃ y : ℝ, y ^ 2 = 2 * p * x) ↔ 0 ≤ x) ∧ (∀ x : ℝ, (∃ y : ℝ, y ^ 2 = -2 * p * x) ↔ x ≤ 0) ∧
    (∀ y : ℝ, (∃ x : ℝ, x ^ 2 = 2 * p * y) ↔ 0 ≤ y) ∧ (∀ y : ℝ, (∃ x : ℝ, x ^ 2 = -2 * p * y) ↔ y ≤ 0) ∧ |p / 2 - -p / 2| = p ∧ |-p / 2 - p / 2| = p := by
  have h1 : ∀ x : ℝ, (∃ y : ℝ, y ^ 2 = 2 * p * x) ↔ 0 ≤ x := fun x => by rw [kvadrat_obstaja]; exact mul_nonneg_iff_of_pos_left (by linarith)
  have h2 : ∀ x : ℝ, (∃ y : ℝ, y ^ 2 = -2 * p * x) ↔ x ≤ 0 := fun x => by rw [kvadrat_obstaja]; constructor <;> intro h <;> nlinarith
  refine ⟨fun x y => by simp only [neg_sq, and_self], h1, h2, h1, h2, ?_, ?_⟩
  · rw [show p / 2 - -p / 2 = p by ring, abs_of_pos hp]
  · rw [show -p / 2 - p / 2 = -p by ring, abs_neg, abs_of_pos hp]
example := parabola_odprtost (p := 2) (by norm_num)
/-- Razlaga 3, tabela: y² = 2px, gorišče (p/2, 0), vodnica x = −p/2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-desno
besedilo: »| $y^2 = 2px$ | $\left(\frac{p}{2}, 0\right)$ | $x = -\frac{p}{2}$ |« -/
theorem parabola_desno (p x y : ℝ) : y ^ 2 = 2 * p * x ↔ raz x y (p / 2) 0 = |x - -(p / 2)| := by rw [sub_neg_eq_add]; exact parabola_definicija p x y
/-- Razlaga 3, tabela: y² = −2px, gorišče (−p/2, 0), vodnica x = p/2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-levo
besedilo: »| $y^2 = -2px$ | $\left(-\frac{p}{2}, 0\right)$ | $x = \frac{p}{2}$ |« -/
theorem parabola_levo (p x y : ℝ) : y ^ 2 = -2 * p * x ↔ raz x y (-p / 2) 0 = |x - p / 2| := (parabola_smeri p x y).1
/-- Razlaga 3, tabela: x² = 2py, gorišče (0, p/2), vodnica y = −p/2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-gor
besedilo: »| $x^2 = 2py$ | $\left(0, \frac{p}{2}\right)$ | $y = -\frac{p}{2}$ |« -/
theorem parabola_gor (p x y : ℝ) : x ^ 2 = 2 * p * y ↔ raz x y 0 (p / 2) = |y - -(p / 2)| := by rw [sub_neg_eq_add]; exact (parabola_smeri p x y).2.1
/-- Razlaga 3, tabela: x² = −2py, gorišče (0, −p/2), vodnica y = p/2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-dol
besedilo: »| $x^2 = -2py$ | $\left(0, -\frac{p}{2}\right)$ | $y = \frac{p}{2}$ |« -/
theorem parabola_dol (p x y : ℝ) : x ^ 2 = -2 * p * y ↔ raz x y 0 (-p / 2) = |y - p / 2| := (parabola_smeri p x y).2.2
/-- Razlaga 3: teme (0, 0) je na sredi med goriščem (p/2, 0) in vodnico x = −p/2; razdalja gorišča od vodnice je p (p > 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-teme
besedilo: »Točka $(0, 0)$ je **teme**, točno na sredi med goriščem in vodnico. Razdaljo med goriščem in vodnico označimo s $p$.« -/
theorem parabola_teme (p : ℝ) (hp : 0 < p) : (p / 2 + -p / 2) / 2 = 0 ∧ |p / 2 - -p / 2| = p := by
  refine ⟨by ring, ?_⟩
  rw [show p / 2 - -p / 2 = p by ring, abs_of_pos hp]
example : ((2 : ℝ) / 2 + -2 / 2) / 2 = 0 ∧ |(2 : ℝ) / 2 - -2 / 2| = 2 := parabola_teme 2 (by norm_num)
/-- Razlaga 3, tabela (p = 2, y² = 4x): (0, 0), (1, 2), (4, 4), (9, 6) so od F(1, 0) in od vodnice x = −1 oddaljene 1, 2, 5, 10 in ležijo na y² = 4x.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-tabela
besedilo: »| $(0, 0)$ | $1$ | $1$ | | $(1, 2)$ | $2$ | $2$ | | $(4, 4)$ | $5$ | $5$ | | $(9, 6)$ | $10$ | $10$ |« -/
theorem parabola_tabela : (raz 0 0 1 0 = 1 ∧ |(0 : ℝ) - -1| = 1) ∧ (raz 1 2 1 0 = 2 ∧ |(1 : ℝ) - -1| = 2) ∧
    (raz 4 4 1 0 = 5 ∧ |(4 : ℝ) - -1| = 5) ∧ (raz 9 6 1 0 = 10 ∧ |(9 : ℝ) - -1| = 10) ∧
    (0 : ℝ) ^ 2 = 4 * 0 ∧ (2 : ℝ) ^ 2 = 4 * 1 ∧ (4 : ℝ) ^ 2 = 4 * 4 ∧ (6 : ℝ) ^ 2 = 4 * 9 ∧ (2 : ℝ) / 2 = 1 := by
  refine ⟨⟨raz_eq ?_ ?_, ?_⟩, ⟨raz_eq ?_ ?_, ?_⟩, ⟨raz_eq ?_ ?_, ?_⟩, ⟨raz_eq ?_ ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
/-- Razlaga 3: zasukana parabola x² = 2py je graf y = x²/(2p) (p > 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-graf
besedilo: »Če parabolo zasučeš, da je os navpična, dobiš $x^2 = 2py$, torej znani graf kvadratne funkcije $y = \frac{x^2}{2p}$.« -/
theorem parabola_graf (p x y : ℝ) (hp : 0 < p) : x ^ 2 = 2 * p * y ↔ y = x ^ 2 / (2 * p) := by rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
example : (2 : ℝ) ^ 2 = 2 * 2 * 1 ↔ (1 : ℝ) = 2 ^ 2 / (2 * 2) := parabola_graf 2 2 1 (by norm_num)
/-- Razlaga 3: y = −x²/8 je x² = −8y (2p = 8, p = 4), gorišče (0, −2), vodnica y = 2; preizkus (4, −2): do gorišča 4, do vodnice 2 − (−2) = 4 (RACUN vrednost).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-navzdol
besedilo: »Graf $y = -\frac{x^2}{8}$ zapišemo kot $x^2 = -8y$: parabola je odprta navzdol, $2p = 8$, torej $p = 4$. Gorišče je $(0, -2)$, vodnica $y = 2$. Preizkus s točko $(4, -2)$: do gorišča je $4$, do vodnice $2 - (-2) = 4$.« -/
theorem parabola_navzdol (x y : ℝ) : (y = -x ^ 2 / 8 ↔ x ^ 2 = -8 * y) ∧ (8 : ℝ) / 2 = 4 ∧ -(4 : ℝ) / 2 = -2 ∧
    (x ^ 2 = -2 * 4 * y ↔ raz x y 0 (-4 / 2) = |y - 4 / 2|) ∧ raz 4 (-2) 0 (-2) = 4 ∧ (2 : ℝ) - -2 = 4 ∧ Real.sqrt (4 ^ 2 + (-2 + 2) ^ 2) = 4 := by
  refine ⟨⟨fun h => by rw [h]; ring, fun h => by linarith⟩, by norm_num, by norm_num,
    (parabola_smeri 4 x y).2.2, raz_eq (by norm_num) (by norm_num), by norm_num, ?_⟩
  rw [show (4 : ℝ) ^ 2 + (-2 + 2) ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Razlaga 4: parabola kot množica točk, ki so do gorišča F(p/2, 0) enako oddaljene kot do vodnice x = −p/2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#parabola-mnozica
besedilo: »parabola, do $F$ = do vodnice: $y^2 = 2px$« -/
theorem parabola_mnozica (p : ℝ) : {T : ℝ × ℝ | raz T.1 T.2 (p / 2) 0 = |T.1 - -(p / 2)|} = {T | T.2 ^ 2 = 2 * p * T.1} :=
  Set.ext fun T => (parabola_desno p T.1 T.2).symm
/-- Razlaga 4: ko se točka T premika po elipsi (0 < b ≤ a), vsota razdalj do gorišč ostane enaka.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#vsota-ostane
besedilo: »Opazuj vsoto $r_1 + r_2$: ostane enaka.« -/
theorem vsota_ostane {a b x y x' y' : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (h : x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) (h' : x' ^ 2 / a ^ 2 + y' ^ 2 / b ^ 2 = 1) :
    raz x y (-√(a ^ 2 - b ^ 2)) 0 + raz x y (√(a ^ 2 - b ^ 2)) 0 = raz x' y' (-√(a ^ 2 - b ^ 2)) 0 + raz x' y' (√(a ^ 2 - b ^ 2)) 0 := by
  rw [(elipsa_definicija ha hb hab x y).1 h, (elipsa_definicija ha hb hab x' y').1 h']
example := vsota_ostane (a := 5) (b := 3) (x := 5) (y := 0) (x' := 0) (y' := 3) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Razlaga 5: krivulje drugega reda -/
/-- Leva stran splošne enačbe druge stopnje. -/
def Q (A B C D E F x y : ℝ) : ℝ := A * x ^ 2 + B * x * y + C * y ^ 2 + D * x + E * y + F
/-- Razlaga 5 in Povzetek: enačbe krožnice, elipse, hiperbole in parabole so oblike Ax² + Bxy + Cy² + Dx + Ey + F = 0 (pri vseh je A ≠ 0 ali C ≠ 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#splosna-enacba
besedilo: »$$Ax^2 + Bxy + Cy^2 + Dx + Ey + F = 0$$« -/
theorem splosna_enacba {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) (p r x y : ℝ) : (x ^ 2 + y ^ 2 = r ^ 2 ↔ Q 1 0 1 0 0 (-r ^ 2) x y = 0) ∧
    (x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ Q (b ^ 2) 0 (a ^ 2) 0 0 (-(a ^ 2 * b ^ 2)) x y = 0) ∧
    (x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔ Q (b ^ 2) 0 (-a ^ 2) 0 0 (-(a ^ 2 * b ^ 2)) x y = 0) ∧
    (y ^ 2 = 2 * p * x ↔ Q 0 0 1 (-(2 * p)) 0 0 x y = 0) ∧ b ^ 2 ≠ 0 ∧ (1 : ℝ) ≠ 0 := by
  refine ⟨?_, ?_, ?_, ?_, pow_ne_zero 2 hb, one_ne_zero⟩ <;> unfold Q <;> field_simp <;> constructor <;>
    intro h <;> linear_combination h
example := splosna_enacba (a := 5) (b := 3) (by norm_num) (by norm_num) 2 5 5 0
/-- Razlaga 5: krivulja αu² + βv² + δu + εv + φ = 0 v oseh u = cx + sy, v = −sx + cy ima koeficient B = 2cs(α − β), zato je B ≠ 0 le pri zasukanih oseh (c, s ≠ 0);
xy = 12 (A = C = 0, B = 1) je graf y = 12/x; pri A, C ≠ 0 in B = 0 je krivulja s členoma Dx in Ey krivulja s središčem v (−D/(2A), −E/(2C)).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#clen-bxy
besedilo: »Člen $Bxy$ nastopi le pri zasukanih oseh, na primer pri hiperboli $xy = 12$, ki je graf $y = \frac{12}{x}$. Pri elipsi in hiperboli člena $Dx$ in $Ey$ premakneta središče« -/
theorem clen_bxy (α β δ ε φ c s : ℝ) : (∀ x y, α * (c * x + s * y) ^ 2 + β * (-s * x + c * y) ^ 2 + δ * (c * x + s * y) + ε * (-s * x + c * y) + φ =
      Q (α * c ^ 2 + β * s ^ 2) (2 * c * s * (α - β)) (α * s ^ 2 + β * c ^ 2) (δ * c - ε * s) (δ * s + ε * c) φ x y) ∧
    (2 * c * s * (α - β) ≠ 0 → c ≠ 0 ∧ s ≠ 0) ∧ (∀ x y, x * y = 12 ↔ Q 0 1 0 0 0 (-12) x y = 0) ∧
    (∀ x y : ℝ, x * y = 12 ↔ x ≠ 0 ∧ y = 12 / x) ∧ ∀ A C D E F : ℝ, A ≠ 0 → C ≠ 0 → ∀ x y, Q A 0 C D E F x y =
      A * (x - -D / (2 * A)) ^ 2 + C * (y - -E / (2 * C)) ^ 2 + (F - D ^ 2 / (4 * A) - E ^ 2 / (4 * C)) := by
  refine ⟨fun x y => by unfold Q; ring, fun h => ⟨?_, ?_⟩, fun x y => ?_, fun x y => ⟨fun h => ?_, ?_⟩,
    fun A C D E F hA hC x y => by unfold Q; field_simp; ring⟩
  · rintro rfl; simp at h
  · rintro rfl; simp at h
  · unfold Q; constructor <;> intro h <;> linear_combination h
  · have hx : x ≠ 0 := by rintro rfl; norm_num at h
    exact ⟨hx, by rw [eq_div_iff hx, mul_comm]; exact h⟩
  · rintro ⟨hx, rfl⟩; field_simp
example := (clen_bxy 4 9 0 0 (-36) 0.6 0.8).2.1 (by norm_num)
example := (clen_bxy 4 9 0 0 (-36) 0.6 0.8).2.2.2.2 4 9 (-16) 54 61 (by norm_num) (by norm_num)
/-- Razlaga 5: Ax² + Cy² + F = 0 z enakima predznakoma A in C (in nasprotnim predznakom F, da točke so) je elipsa s polosema √(−F/A) in √(−F/C); pri A = C je
krožnica x² + y² = −F/A; zgled 4x² + 9y² − 36 = 0.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#enaka-predznaka
besedilo: »$x^2$ in $y^2$ z enakima predznakoma: elipsa (na primer $4x^2 + 9y^2 - 36 = 0$), pri $A = C$ krožnica;« -/
theorem enaka_predznaka {A C F : ℝ} (hAC : 0 < A * C) (hF : A * F < 0) (x y : ℝ) :
    (A * x ^ 2 + C * y ^ 2 + F = 0 ↔ x ^ 2 / √(-F / A) ^ 2 + y ^ 2 / √(-F / C) ^ 2 = 1) ∧ 0 < -F / A ∧ 0 < -F / C ∧
    (A = C → (A * x ^ 2 + C * y ^ 2 + F = 0 ↔ x ^ 2 + y ^ 2 = √(-F / A) ^ 2)) ∧ (4 * x ^ 2 + 9 * y ^ 2 - 36 = 0 ↔ x ^ 2 / 3 ^ 2 + y ^ 2 / 2 ^ 2 = 1) := by
  have hA : A ≠ 0 := by rintro rfl; simp at hAC
  have hC : C ≠ 0 := by rintro rfl; simp at hAC
  have hF0 : F ≠ 0 := by rintro rfl; simp at hF
  have h1 : 0 < -F / A := by rw [show -F / A = -(A * F) / A ^ 2 by field_simp]; exact div_pos (by linarith) (by positivity)
  have h2 : 0 < -F / C := by rw [show -F / C = -F / A * (A * C) / C ^ 2 by field_simp]; positivity
  rw [Real.sq_sqrt h1.le, Real.sq_sqrt h2.le]
  refine ⟨?_, h1, h2, ?_, ?_⟩
  · rw [show x ^ 2 / (-F / A) + y ^ 2 / (-F / C) = -(A * x ^ 2 + C * y ^ 2) / F by field_simp; ring, div_eq_one_iff_eq hF0]
    constructor <;> intro h <;> linarith
  · rintro rfl
    rw [eq_div_iff hA]; constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
example := enaka_predznaka (A := 4) (C := 9) (F := -36) (by norm_num) (by norm_num) 3 0
example := (enaka_predznaka (A := 1) (C := 1) (F := -25) (by norm_num) (by norm_num) 3 4).2.2.2.1 rfl
/-- Razlaga 5: Ax² + Cy² + F = 0 z nasprotnima predznakoma A in C ter F ≠ 0 je hiperbola: pri AF < 0 je x²/(−F/A) − y²/(F/C) = 1, pri AF > 0 pa y²/(−F/C) − x²/(F/A)
= 1 (imenovalci so pozitivni); zgled 9x² − 16y² − 144 = 0.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#nasprotna-predznaka
besedilo: »$x^2$ in $y^2$ z nasprotnima predznakoma: hiperbola (na primer $9x^2 - 16y^2 - 144 = 0$);« -/
theorem nasprotna_predznaka {A C F : ℝ} (hAC : A * C < 0) (hF : F ≠ 0) (x y : ℝ) :
    ((0 < -F / A ∧ 0 < F / C ∧ (A * x ^ 2 + C * y ^ 2 + F = 0 ↔ x ^ 2 / (-F / A) - y ^ 2 / (F / C) = 1)) ∨
      (0 < -F / C ∧ 0 < F / A ∧ (A * x ^ 2 + C * y ^ 2 + F = 0 ↔ y ^ 2 / (-F / C) - x ^ 2 / (F / A) = 1))) ∧
    (9 * x ^ 2 - 16 * y ^ 2 - 144 = 0 ↔ x ^ 2 / 4 ^ 2 - y ^ 2 / 3 ^ 2 = 1) := by
  have hA : A ≠ 0 := by rintro rfl; simp at hAC
  have hC : C ≠ 0 := by rintro rfl; simp at hAC
  have e1 : x ^ 2 / (-F / A) - y ^ 2 / (F / C) = -(A * x ^ 2 + C * y ^ 2) / F := by field_simp; ring
  have e2 : y ^ 2 / (-F / C) - x ^ 2 / (F / A) = -(A * x ^ 2 + C * y ^ 2) / F := by field_simp; ring
  have k : -(A * x ^ 2 + C * y ^ 2) / F = 1 ↔ A * x ^ 2 + C * y ^ 2 + F = 0 := by rw [div_eq_one_iff_eq hF]; constructor <;> intro h <;> linarith
  have q : F / A * (F / C) < 0 := by
    rw [show F / A * (F / C) = F ^ 2 * (A * C) / (A * C) ^ 2 by field_simp]
    exact div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by positivity) hAC) (by have := hAC.ne; positivity)
  rw [e1, e2, k, neg_div, neg_div]
  refine ⟨?_, by constructor <;> intro h <;> linarith⟩
  rcases mul_neg_iff.1 q with h | h
  · exact Or.inr ⟨by linarith, h.1, Iff.rfl⟩
  · exact Or.inl ⟨by linarith, h.2, Iff.rfl⟩
example := nasprotna_predznaka (A := 9) (C := -16) (F := -144) (by norm_num) (by norm_num) 4 0
/-- Razlaga 5: Cy² + Dx = 0 (C, D ≠ 0) je parabola: točke so enako oddaljene od (p/2, 0) in x = −p/2 za p = −D/(2C) ≠ 0; enako Cx² + Dy = 0; zgled y² − 4x = 0.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#en-kvadrat
besedilo: »en kvadrat in linearni člen druge spremenljivke: parabola (na primer $y^2 - 4x = 0$).« -/
theorem en_kvadrat {C D : ℝ} (hC : C ≠ 0) (hD : D ≠ 0) (x y : ℝ) : -D / (2 * C) ≠ 0 ∧
    (C * y ^ 2 + D * x = 0 ↔ raz x y (-D / (2 * C) / 2) 0 = |x + -D / (2 * C) / 2|) ∧
    (C * x ^ 2 + D * y = 0 ↔ raz x y 0 (-D / (2 * C) / 2) = |y + -D / (2 * C) / 2|) ∧ (y ^ 2 - 4 * x = 0 ↔ raz x y 1 0 = |x - -1|) := by
  have k : ∀ u v : ℝ, C * v ^ 2 + D * u = 0 ↔ v ^ 2 = 2 * (-D / (2 * C)) * u := fun u v => by field_simp; constructor <;> intro h <;> linarith
  refine ⟨div_ne_zero (neg_ne_zero.2 hD) (by positivity), ?_, ?_, ?_⟩
  · rw [← parabola_definicija]; exact k x y
  · rw [← (parabola_smeri _ x y).2.1]; exact k y x
  · rw [parabola_1, sub_eq_zero]
example := en_kvadrat (C := 1) (D := -4) (by norm_num) (by norm_num) 1 2
/-- Razlaga 5: primeri 4x² + 9y² − 36 = 0 (elipsa x²/9 + y²/4 = 1), 9x² − 16y² − 144 = 0 (hiperbola x²/16 − y²/9 = 1), y² − 4x = 0 (parabola y² = 2·2·x), x² + y² + 4
= 0 (nobena točka), x² + y² = 0 (le (0, 0)), x² − y² = 0 (premici y = ±x).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#drugi-red
besedilo: »elipsa (na primer $4x^2 + 9y^2 - 36 = 0$), pri $A = C$ krožnica; - $x^2$ in $y^2$ z nasprotnima predznakoma: hiperbola (na primer $9x^2 - 16y^2 - 144 = 0$); - en kvadrat in linearni člen druge spremenljivke: parabola (na primer $y^2 - 4x = 0$). Krivulje ne da vsaka taka enačba: $x^2 + y^2 + 4 = 0$ nima nobene točke, $x^2 + y^2 = 0$ je le točka $(0, 0)$, $x^2 - y^2 = 0$ sta premici $y = \pm x$.« -/
theorem drugi_red (x y : ℝ) : (4 * x ^ 2 + 9 * y ^ 2 - 36 = 0 ↔ x ^ 2 / 9 + y ^ 2 / 4 = 1) ∧ (9 * x ^ 2 - 16 * y ^ 2 - 144 = 0 ↔ x ^ 2 / 16 - y ^ 2 / 9 = 1) ∧
    (y ^ 2 - 4 * x = 0 ↔ y ^ 2 = 2 * 2 * x) ∧ x ^ 2 + y ^ 2 + 4 ≠ 0 ∧ (x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0) ∧ (x ^ 2 - y ^ 2 = 0 ↔ y = x ∨ y = -x) := by
  refine ⟨⟨fun h => by linear_combination h / 36, fun h => by linear_combination 36 * h⟩,
    ⟨fun h => by linear_combination h / 144, fun h => by linear_combination 144 * h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    fun h => by nlinarith [sq_nonneg x, sq_nonneg y], ⟨fun h => ⟨by nlinarith [sq_nonneg x, sq_nonneg y],
      by nlinarith [sq_nonneg x, sq_nonneg y]⟩, fun ⟨a, b⟩ => by rw [a, b]; norm_num⟩, ?_⟩
  rw [show x ^ 2 - y ^ 2 = (y - x) * (-(y + x)) by ring, mul_eq_zero, neg_eq_zero, sub_eq_zero,
    add_eq_zero_iff_eq_neg]
/-- Razlaga 5: x² + y² + 4 = 0 nima točk, x² + y² = 0 je točka (0, 0), x² − y² = 0 sta premici y = ±x.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#ni-krivulja
besedilo: »Krivulje ne da vsaka taka enačba: $x^2 + y^2 + 4 = 0$ nima nobene točke, $x^2 + y^2 = 0$ je le točka $(0, 0)$, $x^2 - y^2 = 0$ sta premici $y = \pm x$.« -/
theorem ni_krivulja (x y : ℝ) : x ^ 2 + y ^ 2 + 4 ≠ 0 ∧ (x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0) ∧ (x ^ 2 - y ^ 2 = 0 ↔ y = x ∨ y = -x) := (drugi_red x y).2.2.2

/-! ## Razlaga 6: konstrukcija s šestilom -/
/-- Razlaga 6 (elipsa): za a − e < r < a + e (0 < b < a, e = √(a² − b²)) se loka okoli F₁ s polmerom r in okoli F₂ s polmerom 2a − r sekata v dveh različnih točkah
elipse.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#konstrukcija-elipsa
besedilo: »Elipsa (gorišči $F_1$, $F_2$, vsota $2a$): izberi polmer $r$ med $a - e$ in $a + e$. Loka okoli $F_1$ s polmerom $r$ in okoli $F_2$ s polmerom $2a - r$ se sekata v dveh točkah elipse.« -/
theorem konstrukcija_elipsa {a b r : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b < a) (h1 : a - Real.sqrt (a ^ 2 - b ^ 2) < r) (h2 : r < a + Real.sqrt (a ^ 2 - b ^ 2)) :
    ∃ x y₁ y₂, y₁ ≠ y₂ ∧ ∀ y ∈ ({y₁, y₂} : Set ℝ), x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ∧
      raz x y (-Real.sqrt (a ^ 2 - b ^ 2)) 0 = r ∧ raz x y (Real.sqrt (a ^ 2 - b ^ 2)) 0 = 2 * a - r := by
  set e := Real.sqrt (a ^ 2 - b ^ 2) with he
  have he2 : e ^ 2 = a ^ 2 - b ^ 2 := Real.sq_sqrt (by nlinarith)
  have he0 : 0 < e := Real.sqrt_pos.2 (by nlinarith)
  have hq : 0 < 1 - (r - a) ^ 2 / e ^ 2 := by rw [sub_pos, div_lt_one (by positivity)]; nlinarith
  set x := a * (r - a) / e
  set y₀ := b * Real.sqrt (1 - (r - a) ^ 2 / e ^ 2)
  have hy0 : 0 < y₀ := mul_pos hb (Real.sqrt_pos.2 hq)
  refine ⟨x, y₀, -y₀, by linarith, fun y hy => ?_⟩
  have hy2 : y ^ 2 = b ^ 2 * (1 - (r - a) ^ 2 / e ^ 2) := by
    rcases hy with rfl | hy
    · rw [mul_pow, Real.sq_sqrt hq.le]
    · rw [Set.mem_singleton_iff] at hy; rw [hy, neg_sq, mul_pow, Real.sq_sqrt hq.le]
  have hel : x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 := by rw [hy2]; simp only [x]; field_simp; ring
  obtain ⟨g1, g2⟩ := elipsa_gorisci ha hb hab.le hel
  refine ⟨hel, ?_, ?_⟩
  · rw [g1]; simp only [x]; field_simp; ring
  · rw [g2]; simp only [x]; field_simp; ring
example := by
  have s : Real.sqrt ((5 : ℝ) ^ 2 - 3 ^ 2) = 4 := by rw [show (5 : ℝ) ^ 2 - 3 ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact konstrukcija_elipsa (a := 5) (b := 3) (r := 3) (by norm_num) (by norm_num) (by norm_num)
    (by rw [s]; norm_num) (by rw [s]; norm_num)
/-- Razlaga 6 (hiperbola): za r > e − a (a, b > 0, e = √(a² + b²)) loka okoli F₂ s polmerom r in okoli F₁ s polmerom r + 2a dasta dve različni točki desne veje.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#konstrukcija-hiperbola
besedilo: »Hiperbola (razlika $2a$): izberi $r > e - a$. Loka okoli $F_2$ s polmerom $r$ in okoli $F_1$ s polmerom $r + 2a$ dasta dve točki desne veje.« -/
theorem konstrukcija_hiperbola {a b r : ℝ} (ha : 0 < a) (hb : 0 < b) (hr : Real.sqrt (a ^ 2 + b ^ 2) - a < r) :
    ∃ x y₁ y₂, y₁ ≠ y₂ ∧ a < x ∧ ∀ y ∈ ({y₁, y₂} : Set ℝ), x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ∧
      raz x y (Real.sqrt (a ^ 2 + b ^ 2)) 0 = r ∧ raz x y (-Real.sqrt (a ^ 2 + b ^ 2)) 0 = r + 2 * a := by
  set e := Real.sqrt (a ^ 2 + b ^ 2) with he
  have he2 : e ^ 2 = a ^ 2 + b ^ 2 := Real.sq_sqrt (by positivity)
  have hea : a < e := by rw [he, Real.lt_sqrt ha.le]; nlinarith
  have he0 : 0 < e := by linarith
  set x := a * (r + a) / e
  have hxa : a < x := by simp only [x]; rw [lt_div_iff₀ he0]; nlinarith
  have hq : 0 < x ^ 2 / a ^ 2 - 1 := by rw [sub_pos, one_lt_div (by positivity)]; nlinarith
  set y₀ := b * Real.sqrt (x ^ 2 / a ^ 2 - 1)
  have hy0 : 0 < y₀ := mul_pos hb (Real.sqrt_pos.2 hq)
  refine ⟨x, y₀, -y₀, by linarith, hxa, fun y hy => ?_⟩
  have hy2 : y ^ 2 = b ^ 2 * (x ^ 2 / a ^ 2 - 1) := by
    rcases hy with rfl | hy
    · rw [mul_pow, Real.sq_sqrt hq.le]
    · rw [Set.mem_singleton_iff] at hy; rw [hy, neg_sq, mul_pow, Real.sq_sqrt hq.le]
  have hh : x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 := by rw [hy2]; field_simp; ring
  obtain ⟨-, g1, g2, -, -⟩ := hiperbola_gorisci ha hb hh
  have ex : e * x / a = r + a := by simp only [x]; field_simp
  refine ⟨hh, ?_, ?_⟩
  · rw [g2, ex, show a - (r + a) = -r by ring, abs_neg, abs_of_pos (by linarith)]
  · rw [g1, ex, abs_of_pos (by linarith)]; ring
example := konstrukcija_hiperbola (a := 4) (b := 3) (r := 6) (by norm_num) (by norm_num) (by
  rw [show (4 : ℝ) ^ 2 + 3 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num)
/-- Razlaga 6 (parabola): vzporednica vodnice x = −p/2 na razdalji r > p/2 (premica x = r − p/2) in lok okoli F s polmerom r se sekata v dveh različnih točkah
parabole y² = 2px (p > 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#konstrukcija-parabola
besedilo: »Parabola (gorišče $F$, vodnica): na strani gorišča nariši vzporednico vodnice na razdalji $r > \frac{p}{2}$. Lok okoli $F$ s polmerom $r$ jo seka v dveh točkah parabole.« -/
theorem konstrukcija_parabola {p r : ℝ} (hp : 0 < p) (hr : p / 2 < r) : ∃ y₁ y₂, y₁ ≠ y₂ ∧ ∀ y ∈ ({y₁, y₂} : Set ℝ), y ^ 2 = 2 * p * (r - p / 2) ∧
      raz (r - p / 2) y (p / 2) 0 = r ∧ |(r - p / 2) - -p / 2| = r := by
  have hq : 0 < 2 * p * (r - p / 2) := by nlinarith
  refine ⟨Real.sqrt (2 * p * (r - p / 2)), -Real.sqrt (2 * p * (r - p / 2)), by have := Real.sqrt_pos.2 hq; linarith, fun y hy => ?_⟩
  have hy2 : y ^ 2 = 2 * p * (r - p / 2) := by
    rcases hy with rfl | hy
    · rw [Real.sq_sqrt hq.le]
    · rw [Set.mem_singleton_iff] at hy; rw [hy, neg_sq, Real.sq_sqrt hq.le]
  have hd : |(r - p / 2) - -p / 2| = r := by rw [show r - p / 2 - -p / 2 = r by ring, abs_of_pos (by linarith)]
  refine ⟨hy2, ?_, hd⟩
  rw [(parabola_definicija p _ y).1 hy2, show r - p / 2 + p / 2 = r by ring, abs_of_pos (by linarith)]
example : ∃ y₁ y₂ : ℝ, y₁ ≠ y₂ ∧ ∀ y ∈ ({y₁, y₂} : Set ℝ), y ^ 2 = 2 * 2 * (2 - 2 / 2) ∧ raz (2 - 2 / 2) y (2 / 2) 0 = 2 ∧ |((2 : ℝ) - 2 / 2) - -2 / 2| = 2 :=
  konstrukcija_parabola (by norm_num) (by norm_num)
/-- Razlaga 7: elipsa s polosema a, b > 0 je krožnica okoli izhodišča natanko pri a = b.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#kroznica-ab
besedilo: »ali pri $a = b$ postane krožnica« -/
theorem kroznica_ab {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : (∃ r, ∀ x y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ raz x y 0 0 = r) ↔ a = b := by
  constructor
  · rintro ⟨r, h⟩
    rw [← raz_eq (x := a) (y := 0) (u := 0) (v := 0) (by ring) ha.le, (h a 0).1 (by field_simp; ring),
      ← (h 0 b).1 (by field_simp; ring), raz_eq (by ring) hb.le]
  · rintro rfl
    refine ⟨a, fun x y => ⟨fun h => raz_eq ?_ ha.le, fun h => ?_⟩⟩
    · field_simp at h; linarith
    · have := raz_sq x y 0 0
      rw [h] at this; field_simp; linarith
example := kroznica_ab (a := 2) (b := 2) (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/
/-- Primer 1, obrazec: x²/a² + y²/b² = 1 (0 < b ≤ a) je elipsa z vsoto razdalj 2a do točk (±e, 0) za en sam e ≥ 0, to je e = √(a² − b²); število ε = e/a zadošča b =
a√(1 − ε²).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#obrazec-elipsa
besedilo: »$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$, $e = \sqrt{a^2 - b^2}$, $\varepsilon = \frac{e}{a}$« -/
theorem obrazec_elipsa {a b e : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (he : 0 ≤ e) :
    ((∀ x y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ raz x y (-e) 0 + raz x y e 0 = 2 * a) ↔ e = √(a ^ 2 - b ^ 2)) ∧
    (e = √(a ^ 2 - b ^ 2) → b = a * √(1 - (e / a) ^ 2)) := by
  refine ⟨⟨fun h => (zveza_elipsa hb.le he ((h 0 b).1 (by field_simp; ring))).2.2.2.2.2, ?_⟩, fun h => ?_⟩
  · rintro rfl; exact elipsa_definicija ha hb hab
  · have : e ^ 2 = a ^ 2 - b ^ 2 := by rw [h, Real.sq_sqrt (by nlinarith)]
    rw [koren_je (c := b / a) (by field_simp; linarith) (by positivity)]; field_simp
example := (obrazec_elipsa (a := 5) (b := 3) (e := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  (koren_je (by norm_num) (by norm_num)).symm
/-- Primer 1, korak 1: pozitivno število s kvadratom 25 je 5, s kvadratom 9 pa 3.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer1-polosi
besedilo: »Pod $x^2$ je $a^2 = 25$, zato $a = 5$. Pod $y^2$ je $b^2 = 9$, zato $b = 3$.« -/
theorem primer1_polosi (a b : ℝ) : ((0 < a ∧ a ^ 2 = 25) ↔ a = 5) ∧ ((0 < b ∧ b ^ 2 = 9) ↔ b = 3) :=
  ⟨polos_iff (by norm_num) (by norm_num), polos_iff (by norm_num) (by norm_num)⟩
/-- Primer 1, korak 3: e = √(25 − 9) = 4; elipsa je množica točk z vsoto razdalj 2·5 do (−4, 0) in (4, 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer1-gorisci
besedilo: »Linearna ekscentričnost: $e = \sqrt{25 - 9} = 4$. Gorišči sta $F_1(-4, 0)$ in $F_2(4, 0)$.« -/
theorem primer1_gorisci : √((25 : ℝ) - 9) = 4 ∧ ∀ x y : ℝ, x ^ 2 / 25 + y ^ 2 / 9 = 1 ↔ raz x y (-4) 0 + raz x y 4 0 = 2 * 5 :=
  ⟨koren_je (by norm_num) (by norm_num), elipsa_iz_e (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl⟩
/-- Primer 1, korak 4: ε = e/a = √(25 − 9)/√25 = 4/5 = 0,8.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer1-eps
besedilo: »Numerična ekscentričnost: $\varepsilon = \frac{4}{5} = 0{,}8$.« -/
theorem primer1_eps : √((25 : ℝ) - 9) / √25 = 4 / 5 ∧ (4 : ℝ) / 5 = 0.8 := by rw [primer1_gorisci.1, koren_je (c := 5) (by norm_num) (by norm_num)]; norm_num
/-- Primer 1: a = √25 = 5, b = √9 = 3; temena (±5, 0), (0, ±3) ležijo na elipsi; e = √(25 − 9) = 4, gorišči (±4, 0), ε = 4/5 = 0,8; elipsa je množica točk z vsoto
razdalj do (±4, 0) enako 10.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer1
besedilo: »Odgovor: $a = 5$, $b = 3$, gorišči $(\pm 4, 0)$, $\varepsilon = 0{,}8$. To je elipsa iz tabele v razlagi.« -/
theorem primer1 : Real.sqrt 25 = 5 ∧ Real.sqrt 9 = 3 ∧ ((5 : ℝ) ^ 2 / 25 + 0 ^ 2 / 9 = 1 ∧ (-5 : ℝ) ^ 2 / 25 + 0 ^ 2 / 9 = 1 ∧
      (0 : ℝ) ^ 2 / 25 + 3 ^ 2 / 9 = 1 ∧ (0 : ℝ) ^ 2 / 25 + (-3) ^ 2 / 9 = 1) ∧ Real.sqrt (25 - 9) = 4 ∧ (4 : ℝ) / 5 = 8 / 10 ∧
    ∀ x y : ℝ, x ^ 2 / 25 + y ^ 2 / 9 = 1 ↔ raz x y (-4) 0 + raz x y 4 0 = 10 := ⟨koren_je (by norm_num) (by norm_num), koren_je (by norm_num) (by norm_num), by norm_num, koren_je (by norm_num) (by norm_num),
    by norm_num, elipsa_iz_e (a := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
/-- Primer 2, obrazec: x²/a² − y²/b² = 1 je hiperbola z goriščema (±e, 0), e = √(a² + b²), in razliko razdalj 2a; vse štiri veje y = ±(b/a)√(x² − a²) se bližajo
premicama y = ±(b/a)x.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#obrazec-hiperbola
besedilo: »$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$, $e = \sqrt{a^2 + b^2}$, asimptoti $y = \pm \frac{b}{a} x$« -/
theorem obrazec_hiperbola {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (∀ x y, x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔ |raz x y (-√(a ^ 2 + b ^ 2)) 0 - raz x y (√(a ^ 2 + b ^ 2)) 0| = 2 * a) ∧
    (∀ x y, x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔ a ^ 2 ≤ x ^ 2 ∧ (y = b / a * √(x ^ 2 - a ^ 2) ∨ y = -(b / a * √(x ^ 2 - a ^ 2)))) ∧
    Tendsto (fun x => b / a * x - b / a * √(x ^ 2 - a ^ 2)) atTop (𝓝 0) ∧ Tendsto (fun x => -(b / a) * x - (-(b / a) * √(x ^ 2 - a ^ 2))) atTop (𝓝 0) ∧
    Tendsto (fun x => -(b / a) * x - b / a * √(x ^ 2 - a ^ 2)) atBot (𝓝 0) ∧ Tendsto (fun x => b / a * x - (-(b / a) * √(x ^ 2 - a ^ 2))) atBot (𝓝 0) := by
  refine ⟨hiperbola_definicija ha hb, fun x y => ?_, asimptota_veje ha hb⟩
  have k : a ^ 2 ≤ x ^ 2 → (x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔ y ^ 2 = (b / a * √(x ^ 2 - a ^ 2)) ^ 2) := fun h => by
    rw [mul_pow, Real.sq_sqrt (by linarith)]; field_simp; constructor <;> intro h <;> linarith
  constructor
  · intro h
    have hx := (hiperbola_gorisci ha hb h).1
    exact ⟨hx, sq_eq_sq_iff_eq_or_eq_neg.1 ((k hx).1 h)⟩
  · rintro ⟨hx, h⟩; exact (k hx).2 (sq_eq_sq_iff_eq_or_eq_neg.2 h)
example := obrazec_hiperbola (a := 4) (b := 3) (by norm_num) (by norm_num)
/-- Primer 2, korak 1: pozitivno število s kvadratom 16 je 4, s kvadratom 9 pa 3.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer2-polosi
besedilo: »$a^2 = 16$ in $b^2 = 9$, torej $a = 4$, $b = 3$.« -/
theorem primer2_polosi (a b : ℝ) : ((0 < a ∧ a ^ 2 = 16) ↔ a = 4) ∧ ((0 < b ∧ b ^ 2 = 9) ↔ b = 3) :=
  ⟨polos_iff (by norm_num) (by norm_num), polos_iff (by norm_num) (by norm_num)⟩
/-- Primer 2, korak 3: e = √(16 + 9) = 5; hiperbola je množica točk z razliko razdalj 2·4 do (±5, 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer2-gorisci
besedilo: »Pri hiperboli seštevamo: $e = \sqrt{16 + 9} = 5$. Gorišči sta $(\pm 5, 0)$.« -/
theorem primer2_gorisci : √((16 : ℝ) + 9) = 5 ∧ ∀ x y : ℝ, x ^ 2 / 16 - y ^ 2 / 9 = 1 ↔ |raz x y (-5) 0 - raz x y 5 0| = 2 * 4 :=
  ⟨koren_je (by norm_num) (by norm_num), fun x y => (hiperbola_iz_e (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl x y).1⟩
/-- Primer 2, korak 4: naklona sta ±b/a = ±√9/√16 = ±3/4; veji y = ±(3/4)√(x² − 16) se bližata y = ±(3/4)x.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer2-naklon
besedilo: »Asimptoti imata naklon $\pm \frac{b}{a} = \pm \frac{3}{4}$.« -/
theorem primer2_naklon : √(9 : ℝ) / √16 = 3 / 4 ∧ -(√(9 : ℝ) / √16) = -(3 / 4) ∧ Tendsto (fun x : ℝ => 3 / 4 * x - 3 / 4 * √(x ^ 2 - 4 ^ 2)) atTop (𝓝 0) ∧
    Tendsto (fun x : ℝ => -(3 / 4) * x - (-(3 / 4) * √(x ^ 2 - 4 ^ 2))) atTop (𝓝 0) := by
  have h : √(9 : ℝ) / √16 = 3 / 4 := by rw [koren_je (a := 9) (c := 3) (by norm_num) (by norm_num), koren_je (c := 4) (by norm_num) (by norm_num)]
  have A := asimptota_veje (by norm_num : (0 : ℝ) < 4) (by norm_num : (0 : ℝ) < 3)
  exact ⟨h, by rw [h], A.1, A.2.1⟩
/-- Primer 2: a = 4, b = 3 (temeni (±4, 0)), e = √(16 + 9) = 5 (gorišči (±5, 0)), naklon asimptot ±3/4; hiperbola je množica točk z |r₁ − r₂| = 8.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer2
besedilo: »Odgovor: temeni $(\pm 4, 0)$, gorišči $(\pm 5, 0)$, asimptoti $y = \frac{3}{4} x$ in $y = -\frac{3}{4} x$.« -/
theorem primer2 : Real.sqrt 16 = 4 ∧ Real.sqrt 9 = 3 ∧ ((4 : ℝ) ^ 2 / 16 - 0 ^ 2 / 9 = 1 ∧ (-4 : ℝ) ^ 2 / 16 - 0 ^ 2 / 9 = 1) ∧ Real.sqrt (16 + 9) = 5 ∧
    Real.sqrt 9 / Real.sqrt 16 = 3 / 4 ∧ Tendsto (fun x => 3 / 4 * x - 3 / 4 * Real.sqrt (x ^ 2 - 4 ^ 2)) atTop (𝓝 0) ∧
    Tendsto (fun x => -(3 / 4) * x - (-(3 / 4) * Real.sqrt (x ^ 2 - 4 ^ 2))) atTop (𝓝 0) ∧
    (∀ x y : ℝ, x ^ 2 / 16 - y ^ 2 / 9 = 1 ↔ |raz x y (-5) 0 - raz x y 5 0| = 8) := by
  have q4 : Real.sqrt 16 = 4 := koren_je (by norm_num) (by norm_num)
  have q3 : Real.sqrt 9 = 3 := koren_je (by norm_num) (by norm_num)
  have A := asimptota_veje (by norm_num : (0 : ℝ) < 4) (by norm_num : (0 : ℝ) < 3)
  exact ⟨q4, q3, by norm_num, koren_je (by norm_num) (by norm_num), by rw [q3, q4], A.1, A.2.1, fun x y =>
    (hiperbola_iz_e (a := 4) (e := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) x y).1⟩
/-- Primer 3, obrazec: elipsa s polosema a in b se razteza natanko čez −a ≤ x ≤ a in −b ≤ y ≤ b (širina 2a, višina 2b); pri b ≤ a je e = √(a² − b²) in vsota razdalj
do gorišč 2a.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#sirina-visina
besedilo: »$a$ in $b$ sta polovici širine in višine; $e = \sqrt{a^2 - b^2}$; vsota razdalj do gorišč je $2a$.« -/
theorem sirina_visina {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (∀ x, (∃ y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) ↔ |x| ≤ a) ∧ (∀ y, (∃ x, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) ↔ |y| ≤ b) ∧
    (b ≤ a → ∀ x y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ raz x y (-√(a ^ 2 - b ^ 2)) 0 + raz x y (√(a ^ 2 - b ^ 2)) 0 = 2 * a) := by
  have k : ∀ {a b : ℝ}, 0 < a → 0 < b → ∀ x, (∃ y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) ↔ |x| ≤ a := by
    intro a b ha hb x
    rw [← sq_le_sq₀ (abs_nonneg x) ha.le, sq_abs, ← div_le_one (by positivity : 0 < a ^ 2)]
    refine ⟨fun ⟨y, h⟩ => by have : 0 ≤ y ^ 2 / b ^ 2 := by positivity
                             linarith, fun h => ⟨b * √(1 - x ^ 2 / a ^ 2), ?_⟩⟩
    rw [mul_pow, Real.sq_sqrt (by linarith), mul_div_cancel_left₀ _ (by positivity)]; ring
  refine ⟨k ha hb, fun y => ?_, fun hab => elipsa_definicija ha hb hab⟩
  rw [← k hb ha]; simp only [add_comm]
example := (sirina_visina (a := 60) (b := 40) (by norm_num) (by norm_num)).2.2 (by norm_num)
/-- Primer 3, korak 1: elipsa s širino 120 (|x| ≤ 120/2) in višino 80 (|y| ≤ 80/2) ima polosi 60 in 40.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer3-polosi
besedilo: »Polosi: $a = \frac{120}{2} = 60$ in $b = \frac{80}{2} = 40$, v centimetrih.« -/
theorem primer3_polosi : (120 : ℝ) / 2 = 60 ∧ (80 : ℝ) / 2 = 40 ∧ (∀ x : ℝ, (∃ y : ℝ, x ^ 2 / 60 ^ 2 + y ^ 2 / 40 ^ 2 = 1) ↔ |x| ≤ 120 / 2) ∧
    (∀ y : ℝ, (∃ x : ℝ, x ^ 2 / 60 ^ 2 + y ^ 2 / 40 ^ 2 = 1) ↔ |y| ≤ 80 / 2) := by
  have h := sirina_visina (a := 60) (b := 40) (by norm_num) (by norm_num)
  refine ⟨by norm_num, by norm_num, fun x => ?_, fun y => ?_⟩
  · rw [h.1]; norm_num
  · rw [h.2.1]; norm_num
/-- Primer 3, korak 2: x²/a² + y²/b² = 1 z a = 120/2, b = 80/2 je x²/3600 + y²/1600 = 1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer3-enacba
besedilo: »Enačba: $\frac{x^2}{3600} + \frac{y^2}{1600} = 1$, ker je $60^2 = 3600$ in $40^2 = 1600$.« -/
theorem primer3_enacba (x y : ℝ) : (x ^ 2 / (120 / 2) ^ 2 + y ^ 2 / (80 / 2) ^ 2 = 1 ↔ x ^ 2 / 3600 + y ^ 2 / 1600 = 1) ∧
    (60 : ℝ) ^ 2 = 3600 ∧ (40 : ℝ) ^ 2 = 1600 := by norm_num
/-- Primer 3, korak 3: e = √(60² − 40²) = √(3600 − 1600) = √2000 ≈ 44,7.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer3-e
besedilo: »Linearna ekscentričnost: $e = \sqrt{3600 - 1600} = \sqrt{2000} \approx 44{,}7$, v centimetrih.« -/
theorem primer3_e : √((60 : ℝ) ^ 2 - 40 ^ 2) = √(3600 - 1600) ∧ √((3600 : ℝ) - 1600) = √2000 ∧ |√(2000 : ℝ) - 44.7| < 0.05 := by
  refine ⟨by norm_num, by norm_num, koren_priblizno ?_ ?_ ?_ ?_⟩ <;> norm_num
/-- Primer 3: a = 120/2 = 60, b = 80/2 = 40, 60² = 3600, 40² = 1600, e = √(3600 − 1600) = √2000 ≈ 44,7, 2e ≈ 89,4; vsota razdalj od svinčnika do žebljičkov je 2a =
120.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer3
besedilo: »Odgovor: žebljička zabije $89{,}4\,\mathrm{cm}$ narazen, simetrično glede na sredino; vrvica od žebljička prek svinčnika do drugega žebljička je dolga $120\,\mathrm{cm}$, enako kot širina ogledala.« -/
theorem primer3 : (120 : ℝ) / 2 = 60 ∧ (80 : ℝ) / 2 = 40 ∧ (60 : ℝ) ^ 2 = 3600 ∧ (40 : ℝ) ^ 2 = 1600 ∧
    Real.sqrt (3600 - 1600) = Real.sqrt 2000 ∧ |Real.sqrt 2000 - 447 / 10| < 5 / 100 ∧ |2 * Real.sqrt 2000 - 894 / 10| < 5 / 100 ∧
    ∀ x y : ℝ, x ^ 2 / 3600 + y ^ 2 / 1600 = 1 → raz x y (-Real.sqrt 2000) 0 + raz x y (Real.sqrt 2000) 0 = 120 := by
  have b1 : (44721 / 1000 : ℝ) < Real.sqrt 2000 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have b2 : Real.sqrt 2000 < 44722 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_, fun x y h => ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · have := (elipsa_definicija (a := 60) (b := 40) (by norm_num) (by norm_num) (by norm_num) x y).1
      (by norm_num at h ⊢; exact h)
    norm_num at this; exact this
example := primer3.2.2.2.2.2.2.2 60 0 (by norm_num)
/-- Primer 3, korak 4: žebljička (±√2000, 0) sta vsak √2000 ≈ 44,7 od središča in 2√2000 ≈ 89,4 narazen.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer3-razmik
besedilo: »Žebljička sta na glavni osi, vsak $44{,}7\,\mathrm{cm}$ od središča. Razdalja med njima je $2e \approx 89{,}4\,\mathrm{cm}$.« -/
theorem primer3_razmik : raz (√2000) 0 0 0 = √2000 ∧ raz (-√2000) 0 0 0 = √2000 ∧ |√(2000 : ℝ) - 44.7| < 0.05 ∧
    raz (-√2000) 0 (√2000) 0 = 2 * √2000 ∧ |2 * √(2000 : ℝ) - 89.4| < 0.05 := by
  have h := primer3.2.2.2.2.2.2.1
  exact ⟨raz_eq (by ring) (by positivity), raz_eq (by ring) (by positivity), primer3_e.2.2,
    raz_eq (by ring) (by positivity), by norm_num at h ⊢; exact h⟩
/-- Primer 3, korak 5: obris so natanko točke z vsoto razdalj do žebljičkov 2a = 2·60 = 120.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer3-vsota
besedilo: »Vsota razdalj od svinčnika do obeh žebljičkov je $2a = 120\,\mathrm{cm}$.« -/
theorem primer3_vsota (x y : ℝ) : (x ^ 2 / 3600 + y ^ 2 / 1600 = 1 ↔ raz x y (-√2000) 0 + raz x y (√2000) 0 = 2 * 60) ∧ (2 : ℝ) * 60 = 120 :=
  ⟨elipsa_iz_e (by norm_num) (by positivity) (by rw [Real.sqrt_lt' (by norm_num)]; norm_num) (by norm_num)
    (by rw [Real.sq_sqrt (by norm_num)]; norm_num) rfl x y, by norm_num⟩
/-- Gorišče (f, 0) in vodnica x = d parabole y² = 2px (p > 0) sta enolično določena: f = p/2 in d = −p/2.
pomozno -/
theorem gorisce_vodnica {p f d : ℝ} (hp : 0 < p) : (∀ x y, y ^ 2 = 2 * p * x ↔ raz x y f 0 = |x - d|) ↔ f = p / 2 ∧ d = -(p / 2) := by
  constructor
  · intro h
    have h0 := (enako_oddaljena _ _ _ _ _).1 ((h 0 0).1 (by ring))
    have h1 := (enako_oddaljena _ _ _ _ _).1 ((h 1 (√(2 * p))).1 (by rw [Real.sq_sqrt (by linarith)]; ring))
    rw [sub_zero, Real.sq_sqrt (by linarith)] at h1
    have h2 : f - d = p := by linarith
    have h3 : p * (f + d) = 0 := by rw [← h2]; linarith
    have h4 := (mul_eq_zero.1 h3).resolve_left hp.ne'
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; exact parabola_desno p
/-- Primer 4, obrazec: pri y² = 2px (p > 0) je edino gorišče na osi x točka (p/2, 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#obrazec-parabola
besedilo: »$y^2 = 2px$, gorišče $F\left(\frac{p}{2}, 0\right)$« -/
theorem obrazec_parabola {p f : ℝ} (hp : 0 < p) :
    (∃ d, ∀ x y, y ^ 2 = 2 * p * x ↔ raz x y f 0 = |x - d|) ↔ f = p / 2 := by simp only [gorisce_vodnica hp, exists_and_left, exists_eq, and_true]
example := obrazec_parabola (p := 80) (f := 40) (by norm_num)
/-- Primer 4, korak 3: točka (10, 40) leži na y² = 2px natanko pri 1600 = 20p.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer4-vstavimo
besedilo: »Vstavimo v enačbo: $40^2 = 2p \cdot 10$, to je enačba $1600 = 20p$.« -/
theorem primer4_vstavimo (p : ℝ) : (40 : ℝ) ^ 2 = 2 * p * 10 ↔ 1600 = 20 * p := by constructor <;> intro h <;> linarith
/-- Primer 4 in premisli: rob (10, 40) leži na y² = 2px natanko pri 40² = 2p·10, tj. 1600 = 20p, p = 1600/20 = 80; sprejemnik je v gorišču p/2 = 40 cm od temena.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer4
besedilo: »$p = \frac{1600}{20} = 80$, gorišče je pri $\frac{p}{2} = 40$. Sprejemnik mora biti $40\,\mathrm{cm}$ pred temenom, na osi antene.« -/
theorem primer4 (p : ℝ) : ((40 : ℝ) ^ 2 = 2 * p * 10 ↔ 1600 = 20 * p) ∧ (1600 = 20 * p ↔ p = 80) ∧ (1600 : ℝ) / 20 = 80 ∧ (80 : ℝ) / 2 = 40 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    by norm_num, by norm_num⟩
/-- Primer 5, obrazec (a, b > 0, e = √(a² + b²)): na desni veji je r₁ = r₂ + 2a in r₂ > e − a (razen v temenu); lok okoli F₂(5, 0) s polmerom r₂ ≥ 0 so točke z (x −
5)² + y² = r₂².
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer5-obrazec
besedilo: »$r_2 = r$, $r_1 = r + 2a$, pogoj $r > e - a$; krožnica s središčem $F_2$: $(x - 5)^2 + y^2 = r_2^2$« -/
theorem primer5_obrazec {a b x y : ℝ} (ha : 0 < a) (hb : 0 < b) (h : x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1) (hx : a < x) :
    raz x y (-√(a ^ 2 + b ^ 2)) 0 = raz x y (√(a ^ 2 + b ^ 2)) 0 + 2 * a ∧ √(a ^ 2 + b ^ 2) - a < raz x y (√(a ^ 2 + b ^ 2)) 0 ∧
    ∀ u v r : ℝ, 0 ≤ r → (raz u v 5 0 = r ↔ (u - 5) ^ 2 + v ^ 2 = r ^ 2) := by
  obtain ⟨-, -, h2, h3, -⟩ := hiperbola_gorisci ha hb h
  have he : 0 < √(a ^ 2 + b ^ 2) := by positivity
  refine ⟨by linarith [h3 hx.le], ?_, fun u v r hr => ⟨fun h => ?_, fun h => raz_eq (by rw [sub_zero]; exact h) hr⟩⟩
  · rw [h2]
    refine lt_of_lt_of_le ?_ (neg_le_abs _)
    have : √(a ^ 2 + b ^ 2) < √(a ^ 2 + b ^ 2) * x / a := by rw [lt_div_iff₀ ha]; nlinarith
    linarith
  · rw [← h, raz_sq, sub_zero]
example := (primer5_obrazec (a := 4) (b := 3) (x := 5) (y := 9 / 4) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).2.2 5 6 6 (by norm_num)
/-- Primer 5, koraki 1–5 (RACUN): e − a = 5 − 4 = 1 < 6; polmera 6 in 6 + 8 = 14; krožnici (x − 5)² + y² = 36 in (x + 5)² + y² = 196 se sekata natanko v (8, ±√27)
((x + 5)² − (x − 5)² = 20x, 20x = 160, y² = 36 − 9 = 27); točki ležita na hiperboli: 64/16 − 27/9 = 4 − 3 = 1; √27 ≈ 5,20.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer5
besedilo: »Odgovor: loka s polmeroma $6$ (okoli $F_2$) in $14$ (okoli $F_1$) dasta točki $T_1(8;\; 5{,}20)$ in $T_2(8;\; -5{,}20)$.« -/
theorem primer5 (x y : ℝ) : (5 : ℝ) - 4 = 1 ∧ (1 : ℝ) < 6 ∧ (6 : ℝ) + 8 = 14 ∧ (14 : ℝ) - 6 = 8 ∧ (x + 5) ^ 2 - (x - 5) ^ 2 = 20 * x ∧
    (((x - 5) ^ 2 + y ^ 2 = 36 ∧ (x + 5) ^ 2 + y ^ 2 = 196) ↔ (x = 8 ∧ (y = Real.sqrt 27 ∨ y = -Real.sqrt 27))) ∧
    (36 : ℝ) - (8 - 5) ^ 2 = 27 ∧ (64 : ℝ) / 16 - 27 / 9 = 4 - 3 ∧ (4 - 3 : ℝ) = 1 ∧ |Real.sqrt 27 - 520 / 100| < 5 / 1000 ∧ Real.sqrt ((8 + 5) ^ 2 + 27) = 14 := by
  have s : Real.sqrt 27 ^ 2 = 27 := Real.sq_sqrt (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring, ⟨?_, ?_⟩, by norm_num, by norm_num,
    by norm_num, koren_priblizno (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  · rintro ⟨h1, h2⟩
    have k : 20 * x = 160 := by linear_combination h2 - h1
    have hx : x = 8 := by linarith
    refine ⟨hx, ?_⟩
    have hy : y ^ 2 = 27 := by rw [hx] at h1; linarith
    have : (y - Real.sqrt 27) * (y + Real.sqrt 27) = 0 := by linear_combination hy - s
    rcases mul_eq_zero.1 this with e | e
    · left; linarith
    · right; linarith
  · rintro ⟨rfl, h | h⟩ <;> (rw [h]; constructor) <;> (try rw [neg_sq]) <;> rw [s] <;> norm_num
  · rw [show ((8 : ℝ) + 5) ^ 2 + 27 = 14 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Primer 5, korak 1: e − a = √(4² + 3²) − 4 = 1 in 6 > 1; loka s polmeroma 6 in 14 se res sekata v dveh točkah.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer5-pogoj
besedilo: »Pogoj: $e - a = 5 - 4 = 1$ in $6 > 1$, zato se loka sekata.« -/
theorem primer5_pogoj : √((4 : ℝ) ^ 2 + 3 ^ 2) - 4 = 5 - 4 ∧ (5 : ℝ) - 4 = 1 ∧ (6 : ℝ) > 1 ∧
    ∃ x y₁ y₂, y₁ ≠ y₂ ∧ (raz x y₁ 5 0 = 6 ∧ raz x y₁ (-5) 0 = 14) ∧ raz x y₂ 5 0 = 6 ∧ raz x y₂ (-5) 0 = 14 := by
  have s : √((4 : ℝ) ^ 2 + 3 ^ 2) = 5 := koren_je (by norm_num) (by norm_num)
  obtain ⟨x, y₁, y₂, h, -, k⟩ := konstrukcija_hiperbola (a := 4) (b := 3) (r := 6) (by norm_num) (by norm_num)
    (by rw [s]; norm_num)
  rw [s] at k ⊢
  exact ⟨rfl, by norm_num, by norm_num, x, y₁, y₂, h, ⟨(k y₁ (by simp)).2.1, by rw [(k y₁ (by simp)).2.2]; norm_num⟩,
    (k y₂ (by simp)).2.1, by rw [(k y₂ (by simp)).2.2]; norm_num⟩
/-- Primer 5, korak 2: vsako presečišče lokov s polmeroma 6 in 6 + 8 = 14 ima razliko 14 − 6 = 8 in leži na desni veji.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer5-lok
besedilo: »Okoli $F_2$ zarišemo lok s polmerom $6$, okoli $F_1$ lok s polmerom $6 + 8 = 14$. Za presečišči je $r_1 - r_2 = 14 - 6 = 8$, zato ležita na desni veji.« -/
theorem primer5_lok (x y : ℝ) (h₂ : raz x y 5 0 = 6) (h₁ : raz x y (-5) 0 = 6 + 8) : (6 : ℝ) + 8 = 14 ∧
    raz x y (-5) 0 - raz x y 5 0 = 14 - 6 ∧ (14 : ℝ) - 6 = 8 ∧ x ^ 2 / 16 - y ^ 2 / 9 = 1 ∧ 4 ≤ x :=
  ⟨by norm_num, by rw [h₁, h₂]; norm_num, by norm_num, (hiperbola_iz_e (a := 4) (e := 5) (s := 8) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) x y).2.1 (by rw [h₁, h₂]; norm_num)⟩
example := primer5_lok 8 (√27) (raz_eq (by rw [sub_zero, Real.sq_sqrt (by norm_num)]; norm_num) (by norm_num))
  (raz_eq (by rw [sub_zero, Real.sq_sqrt (by norm_num)]; norm_num) (by norm_num))
/-- Primer 5, korak 3: razlika enačb krožnic je 20x = 160, zato x = 8.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer5-odstejemo
besedilo: »Račun: enačbi krožnic $(x - 5)^2 + y^2 = 36$ in $(x + 5)^2 + y^2 = 196$ odštejemo in dobimo $20x = 160$, torej $x = 8$.« -/
theorem primer5_odstejemo (x y : ℝ) : ((x + 5) ^ 2 + y ^ 2) - ((x - 5) ^ 2 + y ^ 2) = 20 * x ∧ (196 : ℝ) - 36 = 160 ∧ (20 * x = 160 ↔ x = 8) ∧
    (((x - 5) ^ 2 + y ^ 2 = 36 ∧ (x + 5) ^ 2 + y ^ 2 = 196) ↔ ((x - 5) ^ 2 + y ^ 2 = 36 ∧ x = 8)) := by
  refine ⟨by ring, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, and_congr_right fun h => ?_⟩
  constructor <;> intro h' <;> linarith
/-- Primer 5, korak 4: iz prve enačbe pri x = 8 je y² = 36 − 9 = 27, y = ±√27 ≈ ±5,20.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer5-y
besedilo: »Iz prve enačbe: $y^2 = 36 - 9 = 27$, zato $y = \pm\sqrt{27} \approx \pm 5{,}20$.« -/
theorem primer5_y (y : ℝ) : (((8 : ℝ) - 5) ^ 2 + y ^ 2 = 36 ↔ y ^ 2 = 36 - 9) ∧ (36 : ℝ) - 9 = 27 ∧
    (y ^ 2 = 27 ↔ y = √27 ∨ y = -√27) ∧ |√(27 : ℝ) - 5.20| < 0.005 := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, ?_, koren_priblizno ?_ ?_ ?_ ?_⟩ <;> try norm_num
  rw [← sq_eq_sq_iff_eq_or_eq_neg, Real.sq_sqrt (by norm_num)]
/-- Primer 5, korak 5: 8²/16 − (±√27)²/9 = 64/16 − 27/9 = 4 − 3 = 1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#primer5-preizkus
besedilo: »Preizkus: $\frac{64}{16} - \frac{27}{9} = 4 - 3 = 1$. Točki ležita na hiperboli.« -/
theorem primer5_preizkus : (8 : ℝ) ^ 2 / 16 - √27 ^ 2 / 9 = 64 / 16 - 27 / 9 ∧
    (8 : ℝ) ^ 2 / 16 - (-√27) ^ 2 / 9 = 64 / 16 - 27 / 9 ∧ (64 : ℝ) / 16 - 27 / 9 = 4 - 3 ∧ (4 : ℝ) - 3 = 1 := by rw [neg_sq, Real.sq_sqrt (by norm_num)]; norm_num

/-! ## Pogoste napake -/
/-- Pogoste napake: a² = 25 (a > 0) da a = 5; vrednost 25 ni prava, saj teme (5, 0) leži na elipsi, (25, 0) pa ne.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#napaka-imenovalec
besedilo: »**Imenovalec namesto polosi.** Pri $\frac{x^2}{25} + \frac{y^2}{9} = 1$ nekdo vzame $a = 25$. Pod $x^2$ je $a^2$, zato je $a = \sqrt{25} = 5$.« -/
theorem napaka_imenovalec (a : ℝ) : ((0 < a ∧ a ^ 2 = 25) ↔ a = 5) ∧ √(25 : ℝ) = 5 ∧ (25 : ℝ) ^ 2 ≠ 25 ∧
    (5 : ℝ) ^ 2 / 25 + 0 ^ 2 / 9 = 1 ∧ (25 : ℝ) ^ 2 / 25 + 0 ^ 2 / 9 ≠ 1 :=
  ⟨polos_iff (by norm_num) (by norm_num), koren_je (by norm_num) (by norm_num), by norm_num, by norm_num, by norm_num⟩
/-- Pogoste napake (0 < b < a): gorišče elipse (√(a² − b²), 0) je znotraj; pri hiperboli je √(a² + b²) > a; z zamenjano zvezo bi bila točka (√(a² + b²), 0) zunaj
elipse.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#napaka-zveza
besedilo: »**Zamenjana zveza za $e$.** Pri elipsi odštevaš ($e^2 = a^2 - b^2$, gorišči sta znotraj), pri hiperboli seštevaš ($e^2 = a^2 + b^2$, gorišči sta zunaj temen). Kdor zamenja, dobi gorišči elipse zunaj krivulje, kar ne more biti.« -/
theorem napaka_zveza {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b < a) : √(a ^ 2 - b ^ 2) ^ 2 = a ^ 2 - b ^ 2 ∧ √(a ^ 2 - b ^ 2) ^ 2 / a ^ 2 + 0 ^ 2 / b ^ 2 < 1 ∧
    √(a ^ 2 + b ^ 2) ^ 2 = a ^ 2 + b ^ 2 ∧ a < √(a ^ 2 + b ^ 2) ∧ 1 < √(a ^ 2 + b ^ 2) ^ 2 / a ^ 2 + 0 ^ 2 / b ^ 2 := by
  have h1 : √(a ^ 2 - b ^ 2) ^ 2 = a ^ 2 - b ^ 2 := Real.sq_sqrt (by nlinarith)
  have h2 : √(a ^ 2 + b ^ 2) ^ 2 = a ^ 2 + b ^ 2 := Real.sq_sqrt (by positivity)
  have hb2 : 0 < b ^ 2 := by positivity
  rw [h1, h2, zero_pow two_ne_zero, zero_div, add_zero, add_zero, div_lt_one (by positivity), one_lt_div (by positivity)]
  exact ⟨rfl, by linarith, rfl, (premisli_e a b ha hb).2, by linarith⟩
example := napaka_zveza (a := 5) (b := 3) (by norm_num) (by norm_num) (by norm_num)
/-- Pogoste napake: diagonali pravokotnika z oglišči (±a, ±b) sta premici y = ±(b/a)x; premica z naklonom a/b gre skozi oglišče (a, b) le pri a = b, zato je pri a ≠
b napačna.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#napaka-naklon
besedilo: »**Obrnjen naklon asimptot.** Pri $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$ sta asimptoti $y = \pm \frac{b}{a} x$. Kdor napiše $\frac{a}{b}$, dobi pri $a \ne b$ premici, ki se ne ujemata z diagonalama pravokotnika $2a \times 2b$.« -/
theorem napaka_naklon {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : b / a * a = b ∧ b / a * -a = -b ∧ -(b / a) * a = -b ∧ -(b / a) * -a = b ∧ (a / b * a = b ↔ a = b) ∧
    Tendsto (fun x => b / a * x - b / a * √(x ^ 2 - a ^ 2)) atTop (𝓝 0) := by
  refine ⟨by field_simp, by field_simp, by field_simp, by field_simp, ⟨fun h => ?_, fun h => ?_⟩, (asimptota ha hb).2.1⟩
  · field_simp at h; exact (sq_eq_sq₀ ha.le hb.le).1 h
  · rw [h]; field_simp
example := napaka_naklon (a := 4) (b := 3) (by norm_num) (by norm_num)
/-- Pogoste napake: pri y² = 2px (p > 0) je gorišče (p/2, 0), točka (p, 0) pa z nobeno navpično vodnico ne da te parabole; pri y² = 6x je p = 3 in gorišče (1,5; 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#napaka-p
besedilo: »**Gorišče parabole pri $p$.** Pri $y^2 = 2px$ je gorišče v $\left(\frac{p}{2}, 0\right)$, ne v $(p, 0)$. Pri $y^2 = 6x$ je $2p = 6$, $p = 3$, gorišče pri $1{,}5$.« -/
theorem napaka_p {p : ℝ} (hp : 0 < p) : (∀ x y, y ^ 2 = 2 * p * x ↔ raz x y (p / 2) 0 = |x - -(p / 2)|) ∧
    (¬ ∃ d, ∀ x y, y ^ 2 = 2 * p * x ↔ raz x y p 0 = |x - d|) ∧ (∀ q : ℝ, 2 * q = 6 ↔ q = 3) ∧ ∀ x y : ℝ, y ^ 2 = 6 * x ↔ raz x y 1.5 0 = |x - -1.5| := by
  refine ⟨parabola_desno p, ?_, fun q => by constructor <;> intro h <;> linarith, fun x y => ?_⟩
  · rw [obrazec_parabola hp]; intro h; linarith
  · rw [enako_oddaljena]; constructor <;> intro h <;> linear_combination h
example := napaka_p (p := 3) (by norm_num)
/-- Pogoste napake: a = √25 = 5 (ne 25); z zamenjano zvezo e = √(25 + 9) bi bilo gorišče (√34, 0) zunaj elipse x²/25 + y²/9 = 1; z naklonom a/b = 4/3 premica ne gre
skozi oglišče (4, 3); pri y² = 6x je p = 3, gorišče 1,5.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#napake
besedilo: »Pri $\frac{x^2}{25} + \frac{y^2}{9} = 1$ nekdo vzame $a = 25$. Pod $x^2$ je $a^2$, zato je $a = \sqrt{25} = 5$. - **Zamenjana zveza za $e$.** Pri elipsi odštevaš ($e^2 = a^2 - b^2$, gorišči sta znotraj), pri hiperboli seštevaš ($e^2 = a^2 + b^2$, gorišči sta zunaj temen). Kdor zamenja, dobi gorišči elipse zunaj krivulje, kar ne more biti. - **Obrnjen naklon asimptot.** Pri $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$ sta asimptoti $y = \pm \frac{b}{a} x$. Kdor napiše $\frac{a}{b}$, dobi pri $a \ne b$ premici, ki se ne ujemata z diagonalama pravokotnika $2a \times 2b$. - **Gorišče parabole pri $p$.** Pri $y^2 = 2px$ je gorišče v $\left(\frac{p}{2}, 0\right)$, ne v $(p, 0)$. Pri $y^2 = 6x$ je $2p = 6$, $p = 3$, gorišče pri $1{,}5$.« -/
theorem napake : Real.sqrt 25 = 5 ∧ 1 < Real.sqrt (25 + 9) ^ 2 / 25 + 0 ^ 2 / 9 ∧ (4 / 3 : ℝ) * 4 ≠ 3 ∧
    (3 / 4 : ℝ) * 4 = 3 ∧ (∀ p : ℝ, 2 * p = 6 ↔ p = 3) ∧ (3 : ℝ) / 2 = 15 / 10 := by
  refine ⟨koren_je (by norm_num) (by norm_num), ?_, by norm_num, by norm_num,
    fun p => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  rw [Real.sq_sqrt (by norm_num)]; norm_num
/-- Povzetek: večji imenovalec elipse pove, na kateri osi sta gorišči. Če je večji imenovalec a² pod y² (0 < b ≤ a), je x²/b² + y²/a² = 1 natanko množica točk z
vsoto razdalj 2a do gorišč (0, ±e) na osi y, e = √(a² − b²) (primer z večjim imenovalcem pod x² je `elipsa_definicija`).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#elipsa-os-y
besedilo: »Večji imenovalec elipse pove, na kateri osi sta gorišči.« -/
theorem elipsa_os_y {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (x y : ℝ) : x ^ 2 / b ^ 2 + y ^ 2 / a ^ 2 = 1 ↔
      raz x y 0 (-Real.sqrt (a ^ 2 - b ^ 2)) + raz x y 0 (Real.sqrt (a ^ 2 - b ^ 2)) = 2 * a := by
  rw [raz_zamenjaj, raz_zamenjaj x y 0 (Real.sqrt _), ← elipsa_definicija ha hb hab, add_comm]
example := elipsa_os_y (a := 5) (b := 3) (by norm_num) (by norm_num) (by norm_num) 0 5
/-- Pogoste napake: pri x²/9 + y²/25 = 1 je večji imenovalec pod y²: elipsa je množica točk z vsoto razdalj do gorišč (0, ±4) enako 10 (gorišči na osi y).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#napaka-os-y
besedilo: »Pri $\frac{x^2}{9} + \frac{y^2}{25} = 1$ je večji imenovalec pod $y^2$, zato sta gorišči na osi $y$.« -/
theorem napaka_os_y (x y : ℝ) : x ^ 2 / 9 + y ^ 2 / 25 = 1 ↔ raz x y 0 (-4) + raz x y 0 4 = 10 := by
  have := elipsa_iz_e (a := 5) (e := 4) (A := 25) (B := 9) (s := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) y x
  rw [raz_zamenjaj, raz_zamenjaj x y 0 4, ← this, add_comm]

/-! ## Povzetek in Ponovitev -/
/-- Povzetek: pri 0 < b ≤ a je e = √(a² − b²) razdalja gorišča od središča, vsota razdalj do (±e, 0) je 2a, ε = e/a pa je na intervalu [0, 1).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#povzetek-elipsa
besedilo: »$e = \sqrt{a^2 - b^2}$; **numerična ekscentričnost** $\varepsilon = \frac{e}{a}$ je med $0$ in $1$.« -/
theorem povzetek_elipsa {a b e ε : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (he : e = √(a ^ 2 - b ^ 2)) (hε : ε = e / a) :
    raz e 0 0 0 = e ∧ (∀ x y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ raz x y (-e) 0 + raz x y e 0 = 2 * a) ∧ 0 ≤ ε ∧ ε < 1 := by
  rw [hε, he]
  exact ⟨raz_eq (by ring) (by positivity), elipsa_definicija ha hb hab, eps_elipsa ha hb⟩
example := povzetek_elipsa (a := 5) (b := 3) (by norm_num) (by norm_num) (by norm_num) rfl rfl
/-- Povzetek: pri hiperboli je e = √(a² + b²) > a; desna zgornja veja je pod asimptoto y = (b/a)x in se ji bliža, desna spodnja je nad y = −(b/a)x in se ji bliža.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#povzetek-hiperbola
besedilo: »$e = \sqrt{a^2 + b^2}$, asimptoti $y = \pm \frac{b}{a} x$.« -/
theorem povzetek_hiperbola {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : a < √(a ^ 2 + b ^ 2) ∧
    (∀ x, a ≤ x → b / a * √(x ^ 2 - a ^ 2) < b / a * x ∧ -(b / a) * x < -(b / a) * √(x ^ 2 - a ^ 2)) ∧
    Tendsto (fun x => b / a * x - b / a * √(x ^ 2 - a ^ 2)) atTop (𝓝 0) ∧ Tendsto (fun x => -(b / a) * x - (-(b / a) * √(x ^ 2 - a ^ 2))) atTop (𝓝 0) := by
  refine ⟨(premisli_e a b ha hb).2, fun x hx => ?_, (asimptota_veje ha hb).1, (asimptota_veje ha hb).2.1⟩
  have h : √(x ^ 2 - a ^ 2) < x := by rw [Real.sqrt_lt' (by linarith)]; nlinarith
  have := mul_lt_mul_of_pos_left h (by positivity : 0 < b / a)
  exact ⟨this, by linarith⟩
example := (povzetek_hiperbola (a := 4) (b := 3) (by norm_num) (by norm_num)).2.1 5 (by norm_num)
/-- Povzetek: pri y² = 2px (p > 0) sta gorišče (f, 0) in vodnica x = d natanko f = p/2 in d = −p/2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#povzetek-parabola
besedilo: »Gorišče $\left(\frac{p}{2}, 0\right)$, vodnica $x = -\frac{p}{2}$.« -/
theorem povzetek_parabola {p f d : ℝ} (hp : 0 < p) : (∀ x y, y ^ 2 = 2 * p * x ↔ raz x y f 0 = |x - d|) ↔ f = p / 2 ∧ d = -(p / 2) := gorisce_vodnica hp
example := povzetek_parabola (p := 2) (f := 1) (d := -1) (by norm_num)
/-- Povzetek (p > 0): y² = −2px pokrije natanko x ≤ 0 (odprta v levo), x² = 2py y ≥ 0 (navzgor), x² = −2py y ≤ 0 (navzdol).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#povzetek-smeri
besedilo: »Odprta v levo: $y^2 = -2px$; navzgor ali navzdol: $x^2 = \pm 2py$.« -/
theorem povzetek_smeri {p : ℝ} (hp : 0 < p) : (∀ x : ℝ, (∃ y : ℝ, y ^ 2 = -2 * p * x) ↔ x ≤ 0) ∧
    (∀ y : ℝ, (∃ x : ℝ, x ^ 2 = 2 * p * y) ↔ 0 ≤ y) ∧ (∀ y : ℝ, (∃ x : ℝ, x ^ 2 = -2 * p * y) ↔ y ≤ 0) :=
  ⟨(parabola_odprtost hp).2.2.1, (parabola_odprtost hp).2.2.2.1, (parabola_odprtost hp).2.2.2.2.1⟩
example := povzetek_smeri (p := 2) (by norm_num)
/-- Povzetek: y = c/x (c ≠ 0) je v oseh u = (x + y)/√2, v = (x − y)/√2, zasukanih za 45°, hiperbola u² − v² = 2c; graf y = ax² + bx + q (a ≠ 0) je parabola: točke so
enako oddaljene od gorišča (m, n + 1/(4a)) in vodnice y = n − 1/(4a), kjer je (m, n) teme, m = −b/(2a), n = q − b²/(4a).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#povzetek-grafi
besedilo: »Graf $y = \frac{c}{x}$ je zasukana hiperbola, graf kvadratne funkcije je parabola.« -/
theorem povzetek_grafi {a c : ℝ} (hc : c ≠ 0) (ha : a ≠ 0) (b q x y : ℝ) : ((x ≠ 0 ∧ y = c / x) ↔ ((x + y) / √2) ^ 2 / (2 * c) - ((x - y) / √2) ^ 2 / (2 * c) = 1) ∧
    (y = a * x ^ 2 + b * x + q ↔ raz x y (-b / (2 * a)) (q - b ^ 2 / (4 * a) + 1 / (4 * a)) = |y - (q - b ^ 2 / (4 * a) - 1 / (4 * a))|) := by
  constructor
  · rw [div_pow, div_pow, Real.sq_sqrt (by norm_num), show (x + y) ^ 2 / 2 / (2 * c) - (x - y) ^ 2 / 2 / (2 * c) = x * y / c by
      field_simp; ring, div_eq_one_iff_eq hc]
    refine ⟨fun ⟨hx, h⟩ => by rw [h]; field_simp, fun h => ?_⟩
    have hx : x ≠ 0 := by rintro rfl; rw [zero_mul] at h; exact hc h.symm
    exact ⟨hx, by rw [eq_div_iff hx, ← h, mul_comm]⟩
  · have k : (x - -b / (2 * a)) ^ 2 + (y - (q - b ^ 2 / (4 * a) + 1 / (4 * a))) ^ 2 -
        (y - (q - b ^ 2 / (4 * a) - 1 / (4 * a))) ^ 2 = (a * x ^ 2 + b * x + q - y) / a := by field_simp; ring
    rw [enako_oddaljena]
    refine ⟨fun h => ?_, fun h => ?_⟩
    · rw [← h, sub_self, zero_div] at k; linarith
    · rw [h, sub_self, eq_comm, div_eq_zero_iff, or_iff_left ha] at k; linarith
example := povzetek_grafi (a := 2) (c := 12) (by norm_num) (by norm_num) 3 1 3 4
/-- Ponovitev: enačbi elipse z goriščema (±e, 0), e < a, in hiperbole z goriščema (±e', 0), e' > a, iz definicij.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#ponovitev-enacbi
besedilo: »$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$, $\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$ (na pamet)« -/
theorem ponovitev_enacbi {a b e e' : ℝ} (ha : 0 < a) (hb : 0 < b) (he : 0 ≤ e) (he' : 0 ≤ e') (h : e ^ 2 = a ^ 2 - b ^ 2) (h' : e' ^ 2 = a ^ 2 + b ^ 2) (x y : ℝ) :
    (x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ raz x y (-e) 0 + raz x y e 0 = 2 * a) ∧ (x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔ |raz x y (-e') 0 - raz x y e' 0| = 2 * a) :=
  ⟨elipsa_iz_e ha he (by nlinarith) rfl (by linarith) rfl x y, (hiperbola_iz_e ha (by nlinarith) rfl (by linarith) rfl x y).1⟩
example := ponovitev_enacbi (a := 4) (b := 3) (e := √7) (e' := 5) (by norm_num) (by norm_num) (by positivity) (by norm_num)
  (by rw [Real.sq_sqrt (by norm_num)]; norm_num) (by norm_num) 4 0
/-- Ponovitev, elipsa: iz definicije v temenu (0, b) sledi e² = a² − b²; ε = e/a zadošča ε² = 1 − (b/a)².
trditev: MAT-SS-3/elipsa-hiperbola-parabola#ponovitev-elipsa
besedilo: »Elipsa: $e^2 = a^2 - b^2$, $\varepsilon = \frac{e}{a}$ (priloga)« -/
theorem ponovitev_elipsa {a b e : ℝ} (ha : 0 < a) (hb : 0 ≤ b) (he : 0 ≤ e) (h : raz 0 b (-e) 0 + raz 0 b e 0 = 2 * a) :
    e ^ 2 = a ^ 2 - b ^ 2 ∧ (e / a) ^ 2 = 1 - (b / a) ^ 2 := by
  have := (zveza_elipsa hb he h).2.2.2.2.1
  exact ⟨by linarith, by field_simp; linarith⟩
example := ponovitev_elipsa (a := 5) (b := 3) (e := 4) (by norm_num) (by norm_num) (by norm_num)
  (by rw [raz_eq (c := 5) (by norm_num) (by norm_num), raz_eq (c := 5) (by norm_num) (by norm_num)]; norm_num)
/-- Ponovitev, hiperbola: če ima vsaka točka krivulje x²/a² − y²/b² = 1 absolutno razliko razdalj do (±e, 0) enako 2a (e > 0), je e² = a² + b²; ε = e/a je večji od
1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#ponovitev-hiperbola
besedilo: »Hiperbola: $e^2 = a^2 + b^2$, $\varepsilon = \frac{e}{a}$ (priloga)« -/
theorem ponovitev_hiperbola {a b e : ℝ} (ha : 0 < a) (hb : 0 < b) (he : 0 < e)
    (h : ∀ x y, x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 → |raz x y (-e) 0 - raz x y e 0| = 2 * a) : e ^ 2 = a ^ 2 + b ^ 2 ∧ 1 < e / a := by
  have s : √(2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h1 := h (a * √2) b (by rw [mul_pow, s]; field_simp; norm_num)
  have E1 := raz_sq (a * √2) b (-e) 0
  have E2 := raz_sq (a * √2) b e 0
  have h2 : (raz (a * √2) b (-e) 0 - raz (a * √2) b e 0) ^ 2 = (2 * a) ^ 2 := by rw [← h1, sq_abs]
  generalize raz (a * √2) b (-e) 0 = r at *
  generalize raz (a * √2) b e 0 = t at *
  have p1 : r ^ 2 + t ^ 2 = 2 * (2 * a ^ 2 + e ^ 2 + b ^ 2) := by linear_combination E1 + E2 + 2 * a ^ 2 * s
  have p2 : r * t = e ^ 2 + b ^ 2 := by linear_combination p1 / 2 - h2 / 2
  have p3 : (r ^ 2 - t ^ 2) ^ 2 = 32 * a ^ 2 * e ^ 2 / 1 := by rw [E1, E2]; linear_combination 16 * a ^ 2 * e ^ 2 * s
  have p4 : (r ^ 2 + t ^ 2) ^ 2 - 4 * (r * t) ^ 2 = 32 * a ^ 2 * e ^ 2 := by linear_combination p3
  rw [p1, p2] at p4
  have p5 : 16 * a ^ 2 * (a ^ 2 + b ^ 2 - e ^ 2) = 0 := by linear_combination p4
  have p6 := (mul_eq_zero.1 p5).resolve_left (by positivity)
  exact ⟨by linarith, by rw [one_lt_div ha]; nlinarith⟩
example := ponovitev_hiperbola (a := 4) (b := 3) (e := 5) (by norm_num) (by norm_num) (by norm_num)
  fun x y h => (hiperbola_iz_e (a := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl x y).1.1 h
/-- Ponovitev: premica y = kx + n se zgornji desni veji y = (b/a)√(x² − a²) poljubno približa natanko tedaj, ko je k = b/a in n = 0, spodnji y = −(b/a)√(x² − a²) pa
natanko pri k = −b/a, n = 0.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#ponovitev-asimptoti
besedilo: »Asimptoti hiperbole: $y = \pm \frac{b}{a} x$ (na pamet)« -/
theorem ponovitev_asimptoti {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (k n : ℝ) :
    (Tendsto (fun x => k * x + n - b / a * √(x ^ 2 - a ^ 2)) atTop (𝓝 0) ↔ k = b / a ∧ n = 0) ∧
    (Tendsto (fun x => k * x + n - -(b / a) * √(x ^ 2 - a ^ 2)) atTop (𝓝 0) ↔ k = -(b / a) ∧ n = 0) := by
  have lin : ∀ m n : ℝ, Tendsto (fun x => m * x + n) atTop (𝓝 0) → m = 0 ∧ n = 0 := fun m n h => by
    have h1 := (h.comp (tendsto_atTop_add_const_right atTop (1 : ℝ) tendsto_id)).sub h
    have hm : m = 0 := tendsto_nhds_unique (tendsto_const_nhds (x := m) (f := atTop (α := ℝ)))
      (by rw [sub_zero] at h1; exact h1.congr fun x => by simp only [Function.comp, id]; ring)
    subst hm
    exact ⟨rfl, tendsto_nhds_unique (tendsto_const_nhds (f := atTop (α := ℝ))) (h.congr fun x => by ring)⟩
  have V := asimptota_veje ha hb
  constructor
  · refine ⟨fun h => ?_, fun ⟨h1, h2⟩ => V.1.congr fun x => by rw [h1, h2]; ring⟩
    have := lin (k - b / a) n (by simpa using (h.sub V.1).congr fun x => by ring)
    exact ⟨by linarith [this.1], this.2⟩
  · refine ⟨fun h => ?_, fun ⟨h1, h2⟩ => V.2.1.congr fun x => by rw [h1, h2]; ring⟩
    have := lin (k - -(b / a)) n (by simpa using (h.sub V.2.1).congr fun x => by ring)
    exact ⟨by linarith [this.1], this.2⟩
example := ponovitev_asimptoti (a := 4) (b := 3) (by norm_num) (by norm_num) (3 / 4) 0
/-- Ponovitev: y² = 2px (p > 0) so točke, enako oddaljene od (p/2, 0) in premice x = −p/2; ti sta p narazen.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#ponovitev-parabola
besedilo: »$y^2 = 2px$: gorišče $\left(\frac{p}{2}, 0\right)$, vodnica $x = -\frac{p}{2}$ (priloga)« -/
theorem ponovitev_parabola {p : ℝ} (hp : 0 < p) : (∀ x y, y ^ 2 = 2 * p * x ↔ raz x y (p / 2) 0 = |x - -(p / 2)|) ∧ |p / 2 - -(p / 2)| = p :=
  ⟨parabola_desno p, by rw [show p / 2 - -(p / 2) = p by ring, abs_of_pos hp]⟩
example := ponovitev_parabola (p := 2) (by norm_num)
/-- Ponovitev, Pazi na: pri a² = 25 (a > 0) je a = 5, ne 25.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#pazi-25
besedilo: »Pod $x^2$ je $a^2$: pri $25$ je $a = 5$, ne $25$.« -/
theorem pazi_25 (a : ℝ) : ((0 < a ∧ a ^ 2 = 25) ↔ a = 5) ∧ ¬(0 < (25 : ℝ) ∧ (25 : ℝ) ^ 2 = 25) := ⟨polos_iff (by norm_num) (by norm_num), by norm_num⟩
/-- Ponovitev, Pazi na: x²/a² + y²/b² = 1 ima gorišči (±e, 0) z e² = a² − b² (b ≤ a), x²/a² − y²/b² = 1 pa z e² = a² + b².
trditev: MAT-SS-3/elipsa-hiperbola-parabola#pazi-e
besedilo: »Elipsa odšteva ($e^2 = a^2 - b^2$), hiperbola sešteva ($e^2 = a^2 + b^2$).« -/
theorem pazi_e {a b e : ℝ} (ha : 0 < a) (hb : 0 < b) (he : 0 ≤ e) :
    (e ^ 2 = a ^ 2 - b ^ 2 → ∀ x y, x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1 ↔ raz x y (-e) 0 + raz x y e 0 = 2 * a) ∧
    (e ^ 2 = a ^ 2 + b ^ 2 → ∀ x y, x ^ 2 / a ^ 2 - y ^ 2 / b ^ 2 = 1 ↔ |raz x y (-e) 0 - raz x y e 0| = 2 * a) :=
  ⟨fun h => elipsa_iz_e ha he (by nlinarith) rfl (by linarith) rfl,
    fun h x y => (hiperbola_iz_e ha (by nlinarith) rfl (by linarith) rfl x y).1⟩
example := (pazi_e (a := 5) (b := 3) (e := 4) (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
example := (pazi_e (a := 4) (b := 3) (e := 5) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)
/-- Ponovitev, Pazi na: gorišče parabole y² = 2px (p > 0) je pri f = p/2, pri f = p pa ne.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#pazi-gorisce
besedilo: »Gorišče parabole $y^2 = 2px$ je v $\left(\frac{p}{2}, 0\right)$, ne v $(p, 0)$.« -/
theorem pazi_gorisce {p : ℝ} (hp : 0 < p) : (∃ d, ∀ x y, y ^ 2 = 2 * p * x ↔ raz x y (p / 2) 0 = |x - d|) ∧
    ¬ ∃ d, ∀ x y, y ^ 2 = 2 * p * x ↔ raz x y p 0 = |x - d| := ⟨⟨_, (napaka_p hp).1⟩, (napaka_p hp).2.1⟩
example := pazi_gorisce (p := 3) (by norm_num)

/-! ## Za maturo -/
/-- Naloga 1, korak 1: A(2, −4) leži na y² = 2px natanko pri 16 = 4p, to je p = 4.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura1-p
besedilo: »Enačba ima obliko $y^2 = 2px$. Vstavimo točko $A$: $(-4)^2 = 2p \cdot 2$, torej $16 = 4p$ in $p = 4$.« -/
theorem matura1_p (p : ℝ) : ((-4 : ℝ) ^ 2 = 2 * p * 2 ↔ 16 = 4 * p) ∧ (16 = 4 * p ↔ p = 4) := by constructor <;> constructor <;> intro h <;> linarith
/-- Naloga 1, korak 2: parabola y² = 2px skozi A(2, −4) je y² = 8x.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura1-enacba
besedilo: »Enačba parabole je $y^2 = 8x$.« -/
theorem matura1_enacba (x y : ℝ) : (∃ p : ℝ, (-4 : ℝ) ^ 2 = 2 * p * 2 ∧ y ^ 2 = 2 * p * x) ↔ y ^ 2 = 8 * x := by
  refine ⟨fun ⟨p, h1, h2⟩ => ?_, fun h => ⟨4, by norm_num, by linarith⟩⟩
  rw [h2, show p = 4 by linarith]; ring
/-- Naloga 1, korak 3: parabola y² = 8x ima gorišče (p/2, 0) = (2, 0) in vodnico x = −p/2 = −2 (p = 4).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura1-gorisce
besedilo: »Gorišče je $F\left(\frac{p}{2}, 0\right) = F(2, 0)$, vodnica je premica $x = -\frac{p}{2} = -2$.« -/
theorem matura1_gorisce (x y : ℝ) : (y ^ 2 = 8 * x ↔ raz x y (4 / 2) 0 = |x - -(4 / 2)|) ∧ (4 : ℝ) / 2 = 2 ∧ -((4 : ℝ) / 2) = -2 := by
  rw [← parabola_desno]; norm_num
/-- Naloga 1, korak 4: A(2, −4) je od (2, 0) in od premice x = −2 oddaljena 4.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura1-preizkus
besedilo: »Preizkus: točka $A$ je od gorišča oddaljena $4$, od vodnice pa $2 - (-2) = 4$.« -/
theorem matura1_preizkus : raz 2 (-4) 2 0 = 4 ∧ |(2 : ℝ) - -2| = 4 ∧ (2 : ℝ) - -2 = 4 := ⟨raz_eq (by norm_num) (by norm_num), by norm_num, by norm_num⟩
/-- Naloga 1 (RACUN resi, vrednost): (−4)² = 2p·2 ↔ p = 4 (16 = 4p); parabola y² = 8x, gorišče (2, 0), vodnica x = −2; A je od gorišča in od vodnice oddaljena 4.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura1
besedilo: »Odgovor: parabola $y^2 = 8x$, gorišče $F(2, 0)$, vodnica $x = -2$.« -/
theorem matura1 (p x y : ℝ) : ((-4 : ℝ) ^ 2 = 2 * p * 2 ↔ p = 4) ∧ (y ^ 2 = 2 * 4 * x ↔ y ^ 2 = 8 * x) ∧
    (4 : ℝ) / 2 = 2 ∧ -(4 : ℝ) / 2 = -2 ∧ raz 2 (-4) 2 0 = 4 ∧ |(2 : ℝ) - -2| = 4 ∧
    Real.sqrt ((2 - 2) ^ 2 + (-4) ^ 2) = 4 ∧ (-4 : ℝ) ^ 2 + 8 * (-2) = 0 ∧ (-4 : ℝ) ^ 2 - 8 * 2 = 0 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ?_, ?_,
    raz_eq ?_ ?_, ?_, koren_je ?_ ?_, ?_, ?_⟩ <;> norm_num
/-- Naloga 2 a) (in razlaga za temena): na elipsi je razdalja do gorišča F₂ med a − e in a + e; najmanjša je v temenu (a, 0), največja v (−a, 0) (0 < b ≤ a).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#najblizje-najdlje
besedilo: »a) Najmanjša in največja oddaljenost od gorišča sta razdalji do temen na veliki osi: $a - e = 7$ in $a + e = 13$.« -/
theorem najblizje_najdlje {a b x y : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : b ≤ a) (h : x ^ 2 / a ^ 2 + y ^ 2 / b ^ 2 = 1) :
    a - Real.sqrt (a ^ 2 - b ^ 2) ≤ raz x y (Real.sqrt (a ^ 2 - b ^ 2)) 0 ∧ raz x y (Real.sqrt (a ^ 2 - b ^ 2)) 0 ≤ a + Real.sqrt (a ^ 2 - b ^ 2) ∧
    raz a 0 (Real.sqrt (a ^ 2 - b ^ 2)) 0 = a - Real.sqrt (a ^ 2 - b ^ 2) ∧ raz (-a) 0 (Real.sqrt (a ^ 2 - b ^ 2)) 0 = a + Real.sqrt (a ^ 2 - b ^ 2) := by
  obtain ⟨H1, hx1, hx2⟩ := elipsa_meje ha hb h
  have he0 := Real.sqrt_nonneg (a ^ 2 - b ^ 2)
  have hea := (premisli_e a b ha hb).1.le
  rw [(elipsa_gorisci ha hb hab h).2]
  have : Real.sqrt (a ^ 2 - b ^ 2) * x / a ≤ Real.sqrt (a ^ 2 - b ^ 2) := by rw [div_le_iff₀ ha]; nlinarith
  have : -Real.sqrt (a ^ 2 - b ^ 2) ≤ Real.sqrt (a ^ 2 - b ^ 2) * x / a := by rw [le_div_iff₀ ha]; nlinarith
  exact ⟨by linarith, by linarith, raz_eq (by ring) (by linarith), raz_eq (by ring) (by linarith)⟩
example := najblizje_najdlje (a := 10) (b := Real.sqrt 91) (x := 10) (y := 0) (by norm_num) (by positivity)
  (by rw [Real.sqrt_le_left (by norm_num)]; norm_num) (by norm_num)
/-- Naloga 2 a): iz a − e = 7 in a + e = 13 sledi 2a = 20, a = 10 (10 000 km) in e = 13 − 10 = 3 (3000 km).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura2-a
besedilo: »a) Seštejemo: $2a = 20$, torej $a = 10$ (to je $10\,000\,\mathrm{km}$), in $e = 13 - 10 = 3$ (to je $3000\,\mathrm{km}$).« -/
theorem matura2_a (a e : ℝ) : ((a - e = 7 ∧ a + e = 13) ↔ (2 * a = 20 ∧ e = 13 - a)) ∧ (2 * a = 20 ↔ a = 10) ∧
    (13 : ℝ) - 10 = 3 ∧ (10 : ℝ) * 1000 = 10000 ∧ (3 : ℝ) * 1000 = 3000 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩
/-- Naloga 2 a): pri a − e = 7 in a + e = 13 je ε = e/a = 3/10 = 0,3.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura2-eps
besedilo: »a) Numerična ekscentričnost: $\varepsilon = \frac{e}{a} = \frac{3}{10} = 0{,}3$.« -/
theorem matura2_eps {a e : ℝ} (h1 : a - e = 7) (h2 : a + e = 13) : e / a = 3 / 10 ∧ (3 : ℝ) / 10 = 0.3 := by
  rw [show a = 10 by linarith, show e = 3 by linarith]; norm_num
example := matura2_eps (a := 10) (e := 3) (by norm_num) (by norm_num)
/-- Naloga 2 b): iz e² = a² − b² (b ≥ 0) z a = 10, e = 3 sledi b = √(10² − 3²) = √(100 − 9) = √91 = 9,539… ≈ 9,54; v kilometrih približno 9540.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura2-b
besedilo: »b) Iz $e^2 = a^2 - b^2$ sledi $b = \sqrt{a^2 - e^2} = \sqrt{100 - 9} = \sqrt{91} = 9{,}539\ldots \approx 9{,}54$, torej približno $9540\,\mathrm{km}$.« -/
theorem matura2_b (b : ℝ) : ((0 ≤ b ∧ (3 : ℝ) ^ 2 = 10 ^ 2 - b ^ 2) ↔ b = √(10 ^ 2 - 3 ^ 2)) ∧
    √((10 : ℝ) ^ 2 - 3 ^ 2) = √(100 - 9) ∧ √((100 : ℝ) - 9) = √91 ∧ 9.539 < √(91 : ℝ) ∧ √(91 : ℝ) < 9.540 ∧
    |√(91 : ℝ) - 9.54| < 0.005 ∧ |1000 * √(91 : ℝ) - 9540| < 5 := by
  have b1 : 9.539 < √(91 : ℝ) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have b2 : √(91 : ℝ) < 9.540 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  norm_num at b1 b2
  refine ⟨⟨fun ⟨h0, h⟩ => (koren_je (by linarith) h0).symm, fun h => ?_⟩, by norm_num, by norm_num, by norm_num; linarith,
    by norm_num; linarith, ?_, ?_⟩
  · rw [h, Real.sq_sqrt (by norm_num)]; exact ⟨by positivity, by norm_num⟩
  · rw [abs_lt]; constructor <;> norm_num <;> linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Naloga 2 b): tir so točke z vsoto razdalj 2·10 do gorišč (±3, 0): x²/100 + y²/91 = 1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura2-tir
besedilo: »b) Enačba tira: $\frac{x^2}{100} + \frac{y^2}{91} = 1$.« -/
theorem matura2_tir (x y : ℝ) : raz x y (-3) 0 + raz x y 3 0 = 2 * 10 ↔ x ^ 2 / 100 + y ^ 2 / 91 = 1 :=
  (elipsa_iz_e (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl x y).symm
/-- Naloga 2 c): na tiru je pri x = 3 vrednost y² = 91·0,91 = 82,81 in |y| = 9,1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura2-y
besedilo: »c) Središče Zemlje je v $F_2(3, 0)$, zato ima satelit tedaj absciso $x = 3$. Vstavimo: $\frac{9}{100} + \frac{y^2}{91} = 1$, torej $y^2 = 91 \cdot 0{,}91 = 82{,}81$ in $|y| = 9{,}1$.« -/
theorem matura2_y (y : ℝ) : ((3 : ℝ) ^ 2 / 100 + y ^ 2 / 91 = 1 ↔ (9 : ℝ) / 100 + y ^ 2 / 91 = 1) ∧
    ((9 : ℝ) / 100 + y ^ 2 / 91 = 1 ↔ y ^ 2 = 91 * 0.91) ∧ (91 : ℝ) * 0.91 = 82.81 ∧ (y ^ 2 = 82.81 ↔ |y| = 9.1) := by
  refine ⟨by norm_num, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, ?_⟩
  rw [← sq_abs, show (82.81 : ℝ) = 9.1 ^ 2 by norm_num, sq_eq_sq₀ (abs_nonneg y) (by norm_num)]
/-- Naloga 2 c), preizkus: za točko (3, y) z y² = 82,81 je razdalja do F₁(−3, 0) √(6² + 82,81) = √118,81 = 10,9, do F₂(3, 0) pa 9,1; vsota je 20 = 2·10.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura2-preizkus
besedilo: »c) Preizkus z definicijo elipse: razdalja do $F_1(-3, 0)$ je $\sqrt{6^2 + 82{,}81} = \sqrt{118{,}81} = 10{,}9$, vsota razdalj je $10{,}9 + 9{,}1 = 20 = 2a$.« -/
theorem matura2_preizkus {y : ℝ} (h : y ^ 2 = 82.81) : raz 3 y (-3) 0 = √(6 ^ 2 + 82.81) ∧
    √((6 : ℝ) ^ 2 + 82.81) = √118.81 ∧ √(118.81 : ℝ) = 10.9 ∧ raz 3 y 3 0 = 9.1 ∧ (10.9 : ℝ) + 9.1 = 20 ∧ (20 : ℝ) = 2 * 10 := by
  refine ⟨?_, by norm_num, koren_je (by norm_num) (by norm_num), raz_eq ?_ (by norm_num), by norm_num, by norm_num⟩
  · rw [raz, sub_zero, h]; norm_num
  · rw [sub_zero, h]; norm_num
example := matura2_preizkus (y := 9.1) (by norm_num)
/-- Naloga 2 a), b), c) (RACUN vrednost): a − e = 7 in a + e = 13 ↔ a = 10, e = 3; ε = 3/10 = 0,3; b = √(100 − 9) = √91 ≈ 9,54; tir x²/100 + y²/91 = 1; pri x = 3 je
y² = 91·0,91 = 82,81 in |y| = 9,1 (9100 km); preizkus √(6² + 82,81) = 10,9 in 10,9 + 9,1 = 20 = 2a.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura2
besedilo: »Odgovor: a) $a = 10\,000\,\mathrm{km}$, $e = 3000\,\mathrm{km}$, $\varepsilon = 0{,}3$; b) $b \approx 9{,}54$ (približno $9540\,\mathrm{km}$), enačba $\frac{x^2}{100} + \frac{y^2}{91} = 1$; c) satelit je od središča Zemlje oddaljen $9100\,\mathrm{km}$.« -/
theorem matura2 (a e y : ℝ) : ((a - e = 7 ∧ a + e = 13) ↔ (a = 10 ∧ e = 3)) ∧ (7 + 13 : ℝ) / 2 = 10 ∧
    (13 - 10 : ℝ) = 3 ∧ (3 : ℝ) / 10 = 0.3 ∧ |Real.sqrt (100 - 9) - 954 / 100| < 5 / 1000 ∧
    ((3 : ℝ) ^ 2 / 100 + y ^ 2 / 91 = 1 ↔ y ^ 2 = 91 * (1 - 9 / 100)) ∧ (91 : ℝ) * (1 - 9 / 100) = 8281 / 100 ∧
    Real.sqrt (8281 / 100) = 91 / 10 ∧ Real.sqrt (6 ^ 2 + 8281 / 100) = 109 / 10 ∧ (109 / 10 + 91 / 10 : ℝ) = 20 ∧ (91 / 10 : ℝ) * 1000 = 9100 ∧
    (y ^ 2 = 8281 / 100 → |y| = 91 / 10) ∧ raz 3 (91 / 10) (-3) 0 = 109 / 10 ∧ raz 3 (91 / 10) 3 0 = 91 / 10 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩,
    by norm_num, by norm_num, by norm_num,
    koren_priblizno (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_, ?_, by norm_num, by norm_num, fun h => ?_,
    raz_eq (by norm_num) (by norm_num), raz_eq (by norm_num) (by norm_num)⟩
  · rw [show (8281 / 100 : ℝ) = (91 / 10) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (6 : ℝ) ^ 2 + 8281 / 100 = (109 / 10) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [← Real.sqrt_sq_eq_abs, h, show (8281 / 100 : ℝ) = (91 / 10) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
example := (matura2 10 3 9.1).2.2.2.2.2.2.2.2.2.2.2.1 (by norm_num)
/-- Naloga 3 a) (RACUN vrednost): 2a = 4, a = 2, e = 4, b² = 16 − 4 = 12; hiperbola x²/4 − y²/12 = 1 je množica točk z |r₁ − r₂| = 4 (gorišči A(−4, 0), B(4, 0));
ladja z r₁ − r₂ = 4 leži na desni veji (x ≥ 2).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3a
besedilo: »a) Iz $2a = 4$ sledi $a = 2$. Gorišči sta $4$ od središča, zato $e = 4$ in $b^2 = e^2 - a^2 = 16 - 4 = 12$. Enačba je $\frac{x^2}{4} - \frac{y^2}{12} = 1$. 3. a) Ladja je bližje svetilniku $B$, zato leži na desni veji ($x \ge 2$).« -/
theorem matura3a (x y : ℝ) : (4 : ℝ) ^ 2 - 2 ^ 2 = 12 ∧ (x ^ 2 / 4 - y ^ 2 / 12 = 1 ↔ |raz x y (-4) 0 - raz x y 4 0| = 4) ∧
    (raz x y (-4) 0 - raz x y 4 0 = 4 → x ^ 2 / 4 - y ^ 2 / 12 = 1 ∧ 2 ≤ x) := by
  have k := hiperbola_iz_e (a := 2) (e := 4) (A := 4) (B := 12) (s := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) x y
  exact ⟨by norm_num, k.1, k.2.1⟩
example := (matura3a 4 6).2.2 (by
  rw [raz_eq (c := 10) (by norm_num) (by norm_num), raz_eq (c := 6) (by norm_num) (by norm_num)]; norm_num)
/-- Naloga 3 a): lega ladje z r₁ − r₂ = 4 je na hiperboli |r₁ − r₂| = 4 z goriščema A(−4, 0) in B(4, 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-lega
besedilo: »velja $r_1 - r_2 = 4$, kjer je $r_1 = |TA|$ in $r_2 = |TB|$. Razlika razdalj do dveh stalnih točk je stalna, zato $T$ leži na hiperboli z goriščema $A$ in $B$.« -/
theorem matura3_lega {x y : ℝ} (h : raz x y (-4) 0 - raz x y 4 0 = 4) : |raz x y (-4) 0 - raz x y 4 0| = 4 ∧ x ^ 2 / 4 - y ^ 2 / 12 = 1 :=
  ⟨by rw [h]; norm_num, ((matura3a x y).2.2 h).1⟩
example := matura3_lega (x := 4) (y := 6) (by
  rw [raz_eq (c := 10) (by norm_num) (by norm_num), raz_eq (c := 6) (by norm_num) (by norm_num)]; norm_num)
/-- Naloga 3 a): 2a = 4 ↔ a = 2, e = 4 (razdalja gorišč od središča), b² = 4² − 2² = 16 − 4 = 12; enačba x²/4 − y²/12 = 1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-enacba
besedilo: »a) Iz $2a = 4$ sledi $a = 2$. Gorišči sta $4$ od središča, zato $e = 4$ in $b^2 = e^2 - a^2 = 16 - 4 = 12$. Enačba je $\frac{x^2}{4} - \frac{y^2}{12} = 1$.« -/
theorem matura3_enacba (a : ℝ) : (2 * a = 4 ↔ a = 2) ∧ raz (-4) 0 0 0 = 4 ∧ raz 4 0 0 0 = 4 ∧ (4 : ℝ) ^ 2 - 2 ^ 2 = 16 - 4 ∧ (16 : ℝ) - 4 = 12 ∧
    ∀ x y : ℝ, |raz x y (-4) 0 - raz x y 4 0| = 2 * 2 ↔ x ^ 2 / 4 - y ^ 2 / 12 = 1 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, raz_eq (by norm_num) (by norm_num), raz_eq (by norm_num) (by norm_num),
    by norm_num, by norm_num, fun x y =>
    (hiperbola_iz_e (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl x y).1.symm⟩
/-- Naloga 3 a): točka hiperbole je bližje B(4, 0) kot A(−4, 0) natanko tedaj, ko je na desni veji (x ≥ 2).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-veja
besedilo: »a) Ladja je bližje svetilniku $B$, zato leži na desni veji ($x \ge 2$).« -/
theorem matura3_veja {x y : ℝ} (h : x ^ 2 / 4 - y ^ 2 / 12 = 1) : raz x y 4 0 < raz x y (-4) 0 ↔ 2 ≤ x := by
  have k := hiperbola_iz_e (a := 2) (e := 4) (B := 12) (s := 4) (by norm_num) (by norm_num) (A := 4) (by norm_num) (by norm_num) (by norm_num) x y
  refine ⟨fun hr => (k.2.1 ?_).2, fun hx => by linarith [k.2.2 ⟨h, hx⟩]⟩
  have h1 := k.1.1 h
  rwa [abs_of_pos (by linarith)] at h1
example := matura3_veja (x := 4) (y := 6) (by norm_num)
/-- Naloga 3 b): y = x + 2 vstavimo v enačbo hiperbole, pomnoženo z 12.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-vstavimo
besedilo: »b) Enačbo hiperbole pomnožimo z $12$ in vstavimo $y = x + 2$: $3x^2 - (x + 2)^2 = 12$, torej $2x^2 - 4x - 16 = 0$ oziroma $x^2 - 2x - 8 = 0$.« -/
theorem matura3_vstavimo (x y : ℝ) : (x ^ 2 / 4 - y ^ 2 / 12 = 1 ↔ 3 * x ^ 2 - y ^ 2 = 12) ∧ (x ^ 2 / 4 - (x + 2) ^ 2 / 12 = 1 ↔ 3 * x ^ 2 - (x + 2) ^ 2 = 12) ∧
    (3 * x ^ 2 - (x + 2) ^ 2 = 12 ↔ 2 * x ^ 2 - 4 * x - 16 = 0) ∧ (2 * x ^ 2 - 4 * x - 16 = 0 ↔ x ^ 2 - 2 * x - 8 = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith
/-- Naloga 3 b): x² − 2x − 8 = (x − 4)(x + 2); sistem hiperbole in premice y = x + 2 ima natanko rešitvi (4, 6) in (−2, 0).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-sistem
besedilo: »b) Razstavimo: $(x - 4)(x + 2) = 0$. Rešitvi sistema sta $(4, 6)$ in $(-2, 0)$.« -/
theorem matura3_sistem (x y : ℝ) : (x ^ 2 - 2 * x - 8 = 0 ↔ (x - 4) * (x + 2) = 0) ∧
    ((x ^ 2 / 4 - y ^ 2 / 12 = 1 ∧ y = x + 2) ↔ ((x = 4 ∧ y = 6) ∨ (x = -2 ∧ y = 0))) := by
  have sys : (x - 4) * (x + 2) = x ^ 2 - 2 * x - 8 := by ring
  rw [sys]
  refine ⟨Iff.rfl, ⟨?_, ?_⟩⟩
  · rintro ⟨h, rfl⟩
    rcases mul_eq_zero.1 (show (x - 4) * (x + 2) = 0 by linear_combination 6 * h) with e | e
    · left; constructor <;> linarith
    · right; constructor <;> linarith
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Naloga 3 b) (RACUN enako, resi, vrednost): sistem s premico y = x + 2 ima rešitvi (4, 6) in (−2, 0) (3x² − (x + 2)² − 12 = 2(x² − 2x − 8), (x − 4)(x + 2) = 0);
(−2, 0) je bližje A (r₁ = 2, r₂ = 6), zato ladja je v (4, 6) (r₁ = 10, r₂ = 6, razlika 4; 16/4 − 36/12 = 1).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3b
besedilo: »b) Za točko $(4, 6)$: $r_1 = \sqrt{8^2 + 6^2} = 10$ in $r_2 = \sqrt{0^2 + 6^2} = 6$, razlika je $4$. Ladja je v točki $(4, 6)$.« -/
theorem matura3b (x y : ℝ) : 3 * x ^ 2 - (x + 2) ^ 2 - 12 = 2 * (x ^ 2 - 2 * x - 8) ∧
    ((x ^ 2 / 4 - y ^ 2 / 12 = 1 ∧ y = x + 2) ↔ ((x = 4 ∧ y = 6) ∨ (x = -2 ∧ y = 0))) ∧
    (raz (-2) 0 (-4) 0 = 2 ∧ raz (-2) 0 4 0 = 6) ∧ (raz 4 6 (-4) 0 = 10 ∧ raz 4 6 4 0 = 6) ∧ (4 : ℝ) ^ 2 / 4 - 6 ^ 2 / 12 = 1 ∧
    ((raz x y (-4) 0 - raz x y 4 0 = 4 ∧ y = x + 2) ↔ (x = 4 ∧ y = 6)) := by
  have r1 : raz (-2) 0 (-4) 0 = 2 := raz_eq (by norm_num) (by norm_num)
  have r2 : raz (-2) 0 4 0 = 6 := raz_eq (by norm_num) (by norm_num)
  have r3 : raz 4 6 (-4) 0 = 10 := raz_eq (by norm_num) (by norm_num)
  have r4 : raz 4 6 4 0 = 6 := raz_eq (by norm_num) (by norm_num)
  refine ⟨by ring, (matura3_sistem x y).2, ⟨r1, r2⟩, ⟨r3, r4⟩, by norm_num, ⟨fun ⟨h, hl⟩ => ?_, ?_⟩⟩
  · rcases (matura3_sistem x y).2.1 ⟨((matura3a x y).2.2 h).1, hl⟩ with e | ⟨rfl, rfl⟩
    · exact e
    · rw [r1, r2] at h; norm_num at h
  · rintro ⟨rfl, rfl⟩; rw [r3, r4]; norm_num
/-- Naloga 3 b): (−2, 0) je teme leve veje z r₁ = 2 < 6 = r₂; hiperbola je množica točk z |r₁ − r₂| = 4, pogoj r₁ − r₂ = 4 pa v tej točki ne velja.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-teme
besedilo: »b) Točka $(-2, 0)$ je teme leve veje: od $A$ je oddaljena $2$, od $B$ pa $6$, torej je bližje $A$. Enačba hiperbole opisuje obe veji ($|r_1 - r_2| = 4$), pogoju $r_1 - r_2 = 4$ pa ta točka ne ustreza.« -/
theorem matura3_teme : ((-2 : ℝ) ^ 2 / 4 - 0 ^ 2 / 12 = 1 ∧ raz (-2) 0 (-4) 0 = 2 ∧ raz (-2) 0 4 0 = 6 ∧
      raz (-2) 0 (-4) 0 < raz (-2) 0 4 0) ∧ raz (-2) 0 (-4) 0 - raz (-2) 0 4 0 ≠ 4 ∧ ∀ x y : ℝ, x ^ 2 / 4 - y ^ 2 / 12 = 1 ↔ |raz x y (-4) 0 - raz x y 4 0| = 4 := by
  have r1 : raz (-2) 0 (-4) 0 = 2 := raz_eq (by norm_num) (by norm_num)
  have r2 : raz (-2) 0 4 0 = 6 := raz_eq (by norm_num) (by norm_num)
  rw [r1, r2]
  exact ⟨⟨by norm_num, rfl, rfl, by norm_num⟩, by norm_num, fun x y => (matura3a x y).2.1⟩
/-- Naloga 3 c) (RACUN enako, vrednost): meja območja (enako oddaljene točke od B(4, 0) in obale x = −4) je parabola y² = 16x (p = 8, (x − 4)² + y² − (x + 4)² = y² −
16x); točke bližje B kot obali so y² < 16x; ladja: 6 < 8 oziroma 36 < 16·4 = 64.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3c
besedilo: »c) Ladja je od svetilnika $B$ oddaljena $6\,\mathrm{km}$, od obale pa $4 - (-4) = 8\,\mathrm{km}$. Ker je $6 < 8$, je v območju ribolova (enakovredno: $6^2 = 36 < 16 \cdot 4 = 64$).« -/
theorem matura3c (x y : ℝ) : (x - 4) ^ 2 + y ^ 2 - (x + 4) ^ 2 = y ^ 2 - 16 * x ∧
    (raz x y 4 0 = |x + 4| ↔ y ^ 2 = 16 * x) ∧ (raz x y 4 0 < |x + 4| ↔ y ^ 2 < 16 * x) ∧
    (4 : ℝ) - -4 = 8 ∧ (y ^ 2 = 2 * 8 * x ↔ y ^ 2 = 16 * x) ∧ raz 4 6 4 0 = 6 ∧ |(4 : ℝ) + 4| = 8 ∧ (6 : ℝ) < 8 ∧ (6 : ℝ) ^ 2 < 16 * 4 ∧ (16 : ℝ) * 4 = 64 := by
  refine ⟨by ring, ?_, ?_, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩,
    raz_eq (by norm_num) (by norm_num), by norm_num, by norm_num, by norm_num, by norm_num⟩
  · rw [enako_oddaljena]; constructor <;> intro h <;> linear_combination h
  · rw [raz, ← Real.sqrt_sq_eq_abs, Real.sqrt_lt_sqrt_iff (by positivity)]
    constructor <;> intro h <;> nlinarith
/-- Naloga 3 c): točke, enako oddaljene od B(4, 0) in premice x = −4, so parabola y² = 16x; p = 4 − (−4) = 8, teme (na sredini) je v izhodišču.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-meja
besedilo: »c) Meja območja so točke, ki so enako oddaljene od $B$ in od obale: to je parabola z goriščem $B(4, 0)$ in vodnico $x = -4$. Razdalja med goriščem in vodnico je $p = 8$, teme je na sredini, v izhodišču. Enačba meje je $y^2 = 16x$.« -/
theorem matura3_meja (x y : ℝ) : (raz x y 4 0 = |x - -4| ↔ y ^ 2 = 16 * x) ∧ |(4 : ℝ) - -4| = 8 ∧ ((4 : ℝ) + -4) / 2 = 0 ∧ (y ^ 2 = 2 * 8 * x ↔ y ^ 2 = 16 * x) := by
  rw [enako_oddaljena]
  exact ⟨by constructor <;> intro h <;> linear_combination h, by norm_num, by norm_num, by norm_num⟩
/-- Naloga 3, odgovor: ladja na premici y = x + 2 z r₁ − r₂ = 4 je v (4, 6), to je na desni veji hiperbole x²/4 − y²/12 = 1; meja območja je y² = 16x in ladja je v
območju (bližje B kot obali).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#matura3-odgovor
besedilo: »Odgovor: a) $\frac{x^2}{4} - \frac{y^2}{12} = 1$, desna veja; b) ladja je v točki $(4, 6)$; c) meja območja je parabola $y^2 = 16x$, ladja sme loviti ribe.« -/
theorem matura3_odgovor (x y : ℝ) : (raz x y (-4) 0 - raz x y 4 0 = 4 ↔ x ^ 2 / 4 - y ^ 2 / 12 = 1 ∧ 2 ≤ x) ∧
    ((raz x y (-4) 0 - raz x y 4 0 = 4 ∧ y = x + 2) ↔ (x = 4 ∧ y = 6)) ∧ (raz x y 4 0 = |x - -4| ↔ y ^ 2 = 16 * x) ∧ raz 4 6 4 0 < |(4 : ℝ) - -4| := by
  refine ⟨(hiperbola_iz_e (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) x y).2,
    (matura3b x y).2.2.2.2.2, (matura3_meja x y).1, ?_⟩
  rw [(matura3_meja 4 6).2.1, raz_eq (c := 6) (by norm_num) (by norm_num)]; norm_num

/-! ## Preveri se -/
/-- Preveri se, vprašanje 1: 4x² + 9y² = 36 ↔ x²/9 + y²/4 = 1, a = √9 = 3, b = √4 = 2.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri1
besedilo: »Delimo s $36$: $\frac{x^2}{9} + \frac{y^2}{4} = 1$, torej elipsa z $a = \sqrt{9} = 3$ in $b = \sqrt{4} = 2$.« -/
theorem preveri1 (x y : ℝ) : (4 * x ^ 2 + 9 * y ^ 2 = 36 ↔ x ^ 2 / 9 + y ^ 2 / 4 = 1) ∧
    Real.sqrt 9 = 3 ∧ Real.sqrt 4 = 2 := ⟨⟨fun h => by linear_combination h / 36, fun h => by linear_combination 36 * h⟩, koren_je (by norm_num) (by norm_num),
    koren_je (by norm_num) (by norm_num)⟩
/-- Preveri se, vprašanje 1: po deljenju s 36 je pod x² imenovalec 9; krivulja seka os x v (±3, 0) in os y v (0, ±2).
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri1-os
besedilo: »Po deljenju s $36$ je pod $x^2$ imenovalec $9$, ne $4$: $a = 3$ leži na osi $x$.« -/
theorem preveri1_os (x y : ℝ) : (4 * x ^ 2 + 9 * y ^ 2 = 36 ↔ x ^ 2 / 9 + y ^ 2 / 4 = 1) ∧
    (4 * x ^ 2 + 9 * 0 ^ 2 = 36 ↔ x = 3 ∨ x = -3) ∧ (4 * 0 ^ 2 + 9 * y ^ 2 = 36 ↔ y = 2 ∨ y = -2) := by
  refine ⟨(preveri1 x y).1, ?_, ?_⟩ <;> rw [← sq_eq_sq_iff_eq_or_eq_neg] <;> constructor <;> intro h <;> linarith
/-- Preveri se, vprašanje 2: e = √(169 − 25) = √144 = 12, gorišči (±12, 0); temena (±13, 0) niso gorišči.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri2
besedilo: »$e = \sqrt{169 - 25} = \sqrt{144} = 12$, gorišči sta $(\pm 12, 0)$.« -/
theorem preveri2 : Real.sqrt (169 - 25) = Real.sqrt 144 ∧ Real.sqrt 144 = 12 ∧ Real.sqrt 169 = 13 := ⟨by norm_num, koren_je (by norm_num) (by norm_num), koren_je (by norm_num) (by norm_num)⟩
/-- Preveri se, vprašanje 3: pri večjem b (0 < b₁ < b₂ ≤ a) je e = √(a² − b²) manjši, gorišči (±e, 0) sta bližje skupaj.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri3-e
besedilo: »$e = \sqrt{a^2 - b^2}$ se z večjim $b$ manjša, gorišči se približujeta.« -/
theorem preveri3_e {a b₁ b₂ : ℝ} (h1 : 0 < b₁) (h2 : b₁ < b₂) (h3 : b₂ ≤ a) : √(a ^ 2 - b₂ ^ 2) < √(a ^ 2 - b₁ ^ 2) ∧
    raz (-√(a ^ 2 - b₂ ^ 2)) 0 (√(a ^ 2 - b₂ ^ 2)) 0 < raz (-√(a ^ 2 - b₁ ^ 2)) 0 (√(a ^ 2 - b₁ ^ 2)) 0 := by
  have h : √(a ^ 2 - b₂ ^ 2) < √(a ^ 2 - b₁ ^ 2) := Real.sqrt_lt_sqrt (by nlinarith) (by nlinarith)
  have k : ∀ e : ℝ, 0 ≤ e → raz (-e) 0 e 0 = 2 * e := fun e he => raz_eq (by ring) (by linarith)
  rw [k _ (Real.sqrt_nonneg _), k _ (Real.sqrt_nonneg _)]; exact ⟨h, by linarith⟩
example := preveri3_e (a := 5) (b₁ := 3) (b₂ := 4) (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se, vprašanje 3: pri večjem b (0 < b₁ < b₂ ≤ a) sta e in ε = e/a manjša; pri b = a je ε = 0 in krivulja je krožnica x² + y² = a².
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri3-eps
besedilo: »Večji $b$ pomeni manjši $e$, zato je $\varepsilon = \frac{e}{a}$ manjši. Pri $b = a$ je $\varepsilon = 0$ in elipsa je krožnica.« -/
theorem preveri3_eps {a b₁ b₂ : ℝ} (h1 : 0 < b₁) (h2 : b₁ < b₂) (h3 : b₂ ≤ a) : √(a ^ 2 - b₂ ^ 2) < √(a ^ 2 - b₁ ^ 2) ∧
    √(a ^ 2 - b₂ ^ 2) / a < √(a ^ 2 - b₁ ^ 2) / a ∧ √(a ^ 2 - a ^ 2) / a = 0 ∧ ∀ x y, x ^ 2 / a ^ 2 + y ^ 2 / a ^ 2 = 1 ↔ x ^ 2 + y ^ 2 = a ^ 2 :=
  ⟨(preveri3_e h1 h2 h3).1, (eps_pada (by linarith)).1 b₁ b₂ h1 h2 h3, by simp, fun x y => (elipsa_kroznica (by linarith) x y).2⟩
example := preveri3_eps (a := 5) (b₁ := 3) (b₂ := 4) (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se, vprašanje 4, korak 1: a² = 9 in b² = 16 (a, b > 0) dasta 3 in 4.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri4-polosi
besedilo: »$a^2 = 9$ in $b^2 = 16$, polosi sta pravilno $3$ in $4$.« -/
theorem preveri4_polosi (a b : ℝ) : ((0 < a ∧ a ^ 2 = 9) ↔ a = 3) ∧ ((0 < b ∧ b ^ 2 = 16) ↔ b = 4) :=
  ⟨polos_iff (by norm_num) (by norm_num), polos_iff (by norm_num) (by norm_num)⟩
/-- Preveri se, vprašanje 4, korak 2: e = √(9 + 16) = √25 = 5; hiperbola x²/9 − y²/16 = 1 ima gorišči (±5, 0) in razliko 6.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri4-e
besedilo: »Pri hiperboli seštevamo, $\sqrt{25} = 5$ je pravilno.« -/
theorem preveri4_e : √((9 : ℝ) + 16) = √25 ∧ √(25 : ℝ) = 5 ∧ ∀ x y : ℝ, x ^ 2 / 9 - y ^ 2 / 16 = 1 ↔ |raz x y (-5) 0 - raz x y 5 0| = 6 :=
  ⟨by norm_num, koren_je (by norm_num) (by norm_num), fun x y =>
    (hiperbola_iz_e (a := 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) x y).1⟩
/-- Preveri se, vprašanje 4: pri x²/9 − y²/16 = 1 so koraki 1–3 pravilni (a = 3, b = 4, e = √(9 + 16) = 5), naklon asimptot pa je b/a = 4/3, ne 3/4.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri4
besedilo: »Naklon asimptot je $\frac{b}{a} = \frac{4}{3}$, ne $\frac{3}{4}$.« -/
theorem preveri4 : Real.sqrt 9 = 3 ∧ Real.sqrt 16 = 4 ∧ Real.sqrt (9 + 16) = 5 ∧ (4 : ℝ) / 3 ≠ 3 / 4 := by
  refine ⟨koren_je ?_ ?_, koren_je ?_ ?_, koren_je ?_ ?_, ?_⟩ <;> norm_num
/-- Preveri se, vprašanji 5 in 6 (RACUN vrednost): y² = 6x: p = 3, gorišče p/2 = 1,5 cm od temena; x² = −10y: 2p = 10, p = 5, gorišče (0, −p/2) = (0; −2,5), vodnica
y = 2,5.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri56
besedilo: »$2p = 10$, $p = 5$. Parabola je odprta navzdol, zato je gorišče $\left(0, -\frac{p}{2}\right) = (0;\; -2{,}5)$, vodnica pa $y = 2{,}5$.« -/
theorem preveri56 (x y : ℝ) : (y ^ 2 = 6 * x ↔ raz x y (3 / 2) 0 = |x + 3 / 2|) ∧ (3 : ℝ) / 2 = 15 / 10 ∧
    (x ^ 2 = -10 * y ↔ raz x y 0 (-5 / 2) = |y - 5 / 2|) ∧ -((10 : ℝ) / 2) / 2 = -25 / 10 := by
  rw [enako_oddaljena, enako_oddaljena]
  refine ⟨?_, by norm_num, ?_, by norm_num⟩ <;> constructor <;> intro h <;> linear_combination h
/-- Preveri se, vprašanje 5: 2p = 6 ↔ p = 3, p/2 = 1,5; parabola y² = 6x ima gorišče (1,5; 0), ki je 1,5 od temena.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri5
besedilo: »Iz $2p = 6$ je $p = 3$, gorišče je pri $\frac{p}{2} = 1{,}5$, torej $1{,}5\,\mathrm{cm}$ od temena.« -/
theorem preveri5 (p : ℝ) : (2 * p = 6 ↔ p = 3) ∧ (3 : ℝ) / 2 = 1.5 ∧ (∀ x y : ℝ, y ^ 2 = 6 * x ↔ raz x y 1.5 0 = |x - -1.5|) ∧ raz 1.5 0 0 0 = 1.5 :=
  ⟨(napaka_p (p := 3) (by norm_num)).2.2.1 p, by norm_num, (napaka_p (p := 3) (by norm_num)).2.2.2,
    raz_eq (by norm_num) (by norm_num)⟩
/-- Preveri se, vprašanje 7 (RACUN enako): x² + Cy² − 16 = 0 je hiperbola x²/16 − y²/4 = 1 (b = 2) natanko pri C = −4; 16(x²/16 − y²/4 − 1) = x² − 4y² − 16.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri7
besedilo: »Hiperbola: $\frac{x^2}{16} - \frac{y^2}{4} = 1$. Pomnožimo s $16$: $x^2 - 4y^2 - 16 = 0$, torej $C = -4$.« -/
theorem preveri7 (C : ℝ) : (∀ x y : ℝ, x ^ 2 + C * y ^ 2 - 16 = 0 ↔ x ^ 2 / 16 - y ^ 2 / 4 = 1) ↔ C = -4 := by
  constructor
  · intro h
    have := (h (Real.sqrt 32) 2).2 (by rw [Real.sq_sqrt (by norm_num)]; norm_num)
    rw [Real.sq_sqrt (by norm_num)] at this
    linarith
  · rintro rfl x y
    constructor
    · intro h; linear_combination h / 16
    · intro h; linear_combination 16 * h
/-- Preveri se, vprašanje 7: pri C = 4 je x² + 4y² − 16 = 0 elipsa x²/4² + y²/2² = 1, ne hiperbola.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri7-elipsa
besedilo: »Pri $C = 4$ imata kvadrata enaka predznaka: to je elipsa.« -/
theorem preveri7_elipsa (x y : ℝ) : (x ^ 2 + 4 * y ^ 2 - 16 = 0 ↔ x ^ 2 / 4 ^ 2 + y ^ 2 / 2 ^ 2 = 1) ∧
    (x ^ 2 + 4 * y ^ 2 - 16 = 0 ↔ raz x y (-√12) 0 + raz x y (√12) 0 = 2 * 4) := by
  have h : x ^ 2 + 4 * y ^ 2 - 16 = 0 ↔ x ^ 2 / 4 ^ 2 + y ^ 2 / 2 ^ 2 = 1 := by constructor <;> intro h <;> linarith
  refine ⟨h, h.trans (elipsa_iz_e (by norm_num) (by positivity) ?_ rfl ?_ rfl x y)⟩
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
  · rw [Real.sq_sqrt (by norm_num)]; norm_num
/-- Preveri se, vprašanje 7: x² + Cy² − 16 = 0 (C ≠ 0) deljeno s 16 je x²/16 − y²/(−16/C) = 1; −16/C = 4 velja le pri C = −4, pri C = −0,25 je imenovalec 64.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri7-ulomek
besedilo: »Po deljenju s $16$ je pod $y^2$ imenovalec $-\frac{16}{C}$, ki mora biti $b^2 = 4$.« -/
theorem preveri7_ulomek {C : ℝ} (hC : C ≠ 0) (x y : ℝ) : (x ^ 2 + C * y ^ 2 - 16 = 0 ↔ x ^ 2 / 16 - y ^ 2 / (-(16 / C)) = 1) ∧ (-(16 / C) = 4 ↔ C = -4) ∧
    -(16 / (-0.25 : ℝ)) = 64 ∧ (64 : ℝ) ≠ 4 := by refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> field_simp <;> constructor <;> intro h <;> linarith
example := preveri7_ulomek (C := -4) (by norm_num) 4 0
/-- Preveri se, vprašanje 7 (RACUN enako): 16(x²/16 − y²/4 − 1) = x² − 4y² − 16.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri7-racun
besedilo: »Hiperbola: $\frac{x^2}{16} - \frac{y^2}{4} = 1$. Pomnožimo s $16$: $x^2 - 4y^2 - 16 = 0$, torej $C = -4$.« -/
theorem preveri7_racun (x y : ℝ) : 16 * (x ^ 2 / 16 - y ^ 2 / 4 - 1) = x ^ 2 - 4 * y ^ 2 - 16 := by ring
/-- Preveri se, vprašanje 8 (RACUN vrednost): za točke desne veje je r₁ − r₂ = 2a, zato r₁ = 4 + 6 = 10.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri8
besedilo: »Za točke desne veje je $r_1 - r_2 = 2a$, zato $r_1 = 4 + 6 = 10$.« -/
theorem preveri8 (r₁ : ℝ) : (r₁ - 4 = 6 ↔ r₁ = 10) ∧ (4 + 6 : ℝ) = 10 := ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩
/-- Preveri se, vprašanje 8: napačni polmer 4 + 3 = 7 da razliko 7 − 4 = 3 = a in ne 2a = 6.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri8-napaka
besedilo: »Prištel si $a = 3$. Razlika razdalj je $2a = 6$.« -/
theorem preveri8_napaka : (4 : ℝ) + 3 = 7 ∧ (7 : ℝ) - 4 = 3 ∧ (7 : ℝ) - 4 ≠ 6 ∧ (2 : ℝ) * 3 = 6 := by norm_num
/-- Preveri se, vprašanje 9: asimptoti y = ±(b/3)x sta y = ±x natanko pri b/3 = 1, tj. b = 3.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri9
besedilo: »Naklon asimptot je $\frac{b}{a} = 1$, zato $b = a = 3$.« -/
theorem preveri9 (b : ℝ) : b / 3 = 1 ↔ b = 3 := by
  constructor <;> intro h
  · linarith [show b = b / 3 * 3 by ring]
  · rw [h]; norm_num
/-- Preveri se, vprašanje 9: b/a = 1 pomeni b = a (a ≠ 0); pri a = 3 in b = 1 je naklon 1/3, ne 1.
trditev: MAT-SS-3/elipsa-hiperbola-parabola#preveri9-naklon
besedilo: »Naklon $1$ pomeni $\frac{b}{a} = 1$, torej $b = a$, ne $b = 1$.« -/
theorem preveri9_naklon {a : ℝ} (ha : a ≠ 0) (b : ℝ) : (b / a = 1 ↔ b = a) ∧ (1 : ℝ) / 3 ≠ 1 := ⟨div_eq_one_iff_eq ha, by norm_num⟩
example := preveri9_naklon (a := 3) (by norm_num) 3

end Evklid.Lekcije.MAT_SS_3.ElipsaHiperbolaParabola
