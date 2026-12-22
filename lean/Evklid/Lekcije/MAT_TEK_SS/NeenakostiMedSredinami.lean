/-
vir: content/lessons/MAT-TEK-SS/neenakosti-med-sredinami.md
sha256: 9b16c80dc8c100a2048a083ca2491cb222f739010d116a6bb5a1ebbae358b997
Model: sredine so funkcije realnih števil `H`, `G`, `A`, `K`; n-ti koren je `^ (1/n)` (realna potenca), n števil je
`a : Fin n → ℝ`. Polkrog je v koordinatah: P = (0, 0), Q = (a + b, 0), O = ((a + b)/2, 0), C = (a, 0), D = (a, √(ab)),
T nad O, E nožišče pravokotnice iz C na OD; dolžina je `raz` (evklidska razdalja). Pravi kot je zapisan s skalarnim
produktom 0. Enote (cm, m, Hz, km/h) so izpuščene; ≈ je meja napake (pol enote zadnjega zapisanega mesta).
Lean: √ negativnega števila je 0; pri zgledu z negativnim številom je radikand pozitiven, kot v lekciji.
Ni v Leanu: risbe, simulacija, zgodbe (omarica, ojačevalnik, avtobus, vrt, kitara) kot besedilo, »uho sliši razmerja«,
vprašanja, ponujeni odgovori in korak »izrazi in poišči«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.NeenakostiMedSredinami

open Finset

/-- Harmonična sredina. -/
noncomputable def H (a b : ℝ) : ℝ := 2 * a * b / (a + b)
/-- Geometrijska sredina. -/
noncomputable def G (a b : ℝ) : ℝ := √(a * b)
/-- Aritmetična sredina. -/
noncomputable def A (a b : ℝ) : ℝ := (a + b) / 2
/-- Kvadratna sredina. -/
noncomputable def K (a b : ℝ) : ℝ := √((a ^ 2 + b ^ 2) / 2)

/-- G je pozitivna in G² = ab.
pomozno -/
theorem G_lastnosti {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : 0 < G a b ∧ G a b ^ 2 = a * b :=
  ⟨Real.sqrt_pos.mpr (mul_pos ha hb), Real.sq_sqrt (mul_pos ha hb).le⟩

/-- K je nenegativna in K² = (a² + b²)/2.
pomozno -/
theorem K_lastnosti (a b : ℝ) : 0 ≤ K a b ∧ K a b ^ 2 = (a ^ 2 + b ^ 2) / 2 :=
  ⟨Real.sqrt_nonneg _, Real.sq_sqrt (by positivity)⟩

/-- H = G²/A.
pomozno -/
theorem H_iz_G_A {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : H a b = G a b ^ 2 / A a b := by
  rw [(G_lastnosti ha hb).2, H, A]; field_simp

/-- Vrstni red sredin z enakostmi.
pomozno -/
theorem veriga {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (H a b ≤ G a b ∧ G a b ≤ A a b ∧ A a b ≤ K a b) ∧
      (H a b = G a b ↔ a = b) ∧ (G a b = A a b ↔ a = b) ∧ (A a b = K a b ↔ a = b) := by
  obtain ⟨g0, g2⟩ := G_lastnosti ha hb
  obtain ⟨k0, k2⟩ := K_lastnosti a b
  have a0 : 0 < A a b := by unfold A; positivity
  have ga : A a b ^ 2 - G a b ^ 2 = ((a - b) / 2) ^ 2 := by rw [g2, A]; ring
  have ka : K a b ^ 2 - A a b ^ 2 = ((a - b) / 2) ^ 2 := by rw [k2, A]; ring
  have hs := sq_nonneg ((a - b) / 2)
  have hGA : G a b ≤ A a b := (sq_le_sq₀ g0.le a0.le).mp (by linarith)
  have hAK : A a b ≤ K a b := (sq_le_sq₀ a0.le k0).mp (by linarith)
  have eab : ((a - b) / 2) ^ 2 = 0 → a = b := fun h => by
    have := pow_eq_zero_iff two_ne_zero |>.mp h
    linarith
  have eGA : G a b = A a b ↔ a = b := by
    constructor
    · intro h; apply eab; rw [← ga, h, sub_self]
    · rintro rfl
      have : A a a = a := by unfold A; ring
      rw [this, G, Real.sqrt_mul_self ha.le]
  have eAK : A a b = K a b ↔ a = b := by
    constructor
    · intro h; apply eab; rw [← ka, h, sub_self]
    · rintro rfl
      have h1 : A a a = a := by unfold A; ring
      rw [h1, K, show (a ^ 2 + a ^ 2) / 2 = a ^ 2 by ring, Real.sqrt_sq ha.le]
  refine ⟨⟨?_, hGA, hAK⟩, ?_, eGA, eAK⟩
  · rw [H_iz_G_A ha hb, div_le_iff₀ a0]; nlinarith
  · rw [H_iz_G_A ha hb, div_eq_iff a0.ne', ← eGA, sq]
    exact mul_right_inj' g0.ne'

/-! ## Uvod -/

/-- Uvod: razmerji 311 : 220 in 440 : 311 se razlikujeta za manj kot 0,0012; pri točni sredini √(220 · 440) sta enaki.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#razmerje-tonov
besedilo: »$311 : 220$ je skoraj natanko enako $440 : 311$« -/
theorem razmerje_tonov : |(311 : ℝ) / 220 - 440 / 311| < 0.0012 ∧ G 220 440 / 220 = 440 / G 220 440 := by
  obtain ⟨g0, g2⟩ := G_lastnosti (a := 220) (b := 440) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  rw [div_eq_div_iff (by norm_num) g0.ne']
  linarith

/-! ## Razlaga 1 in 2 -/

/-- Razlaga 1: geometrijska sredina 2 in 8 je 4; splošno je G natanko število z enakima faktorjema x/a = b/x.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#sredina-dveh-osem
besedilo: »od $2$ do nje pomnožiš z enakim faktorjem kot od nje do $8$. To je $4$, ker $2 \cdot 2 = 4$ in $4 \cdot 2 = 8$.« -/
theorem sredina_dveh_osem {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (hx : 0 < x) :
    (x / a = b / x ↔ x = G a b) ∧ G 2 8 = 4 ∧ (2 : ℝ) * 2 = 4 ∧ (4 : ℝ) * 2 = 8 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · rw [div_eq_div_iff ha.ne' hx.ne', G, eq_comm (a := x), Real.sqrt_eq_iff_mul_self_eq (by positivity) hx.le]
    constructor <;> intro h <;> linarith
  · rw [G, show (2 : ℝ) * 8 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

example := sredina_dveh_osem (a := 2) (b := 8) (x := 4) (by norm_num) (by norm_num) (by norm_num)

/-- Koreni celih števil, ki jih rabimo.
pomozno -/
theorem koreni : √(16 : ℝ) = 4 ∧ √(36 : ℝ) = 6 ∧ √(9 : ℝ) = 3 ∧ √(25 : ℝ) = 5 ∧ √(100 : ℝ) = 10 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [Real.sqrt_eq_iff_mul_self_eq] <;> norm_num

/-- Razlaga 1: kvadratna sredina 2 in 8 je natanko nenegativno število s kvadratom (4 + 64)/2, to je √34 ≈ 5,83 (napaka pod 0,005).
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kvadratna-dveh-osem
besedilo: »njen kvadrat je aritmetična sredina kvadratov $4$ in $64$. To je $\sqrt{34} \approx 5{,}83$.« -/
theorem kvadratna_dveh_osem : ((2 : ℝ) ^ 2 = 4 ∧ (8 : ℝ) ^ 2 = 64) ∧ K 2 8 ^ 2 = A 4 64 ∧ K 2 8 = √34 ∧
    |√(34 : ℝ) - 5.83| < 0.005 := by
  refine ⟨by norm_num, by rw [(K_lastnosti 2 8).2, A]; norm_num, by norm_num [K], ?_⟩
  have h2 : √(34 : ℝ) ^ 2 = 34 := Real.sq_sqrt (by norm_num)
  have h0 := Real.sqrt_nonneg (34 : ℝ)
  rw [abs_lt]
  constructor <;> nlinarith

/-- Razlaga 1: 2 < H < G < A < K < 8; splošno je a < H < G < A < K < b za vsaka 0 < a < b.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#stiri-med
besedilo: »Vse štiri ležijo med $2$ in $8$. Vrstni red od leve je $H$, $G$, $A$, $K$.« -/
theorem stiri_med : (2 < H 2 8 ∧ H 2 8 < G 2 8 ∧ G 2 8 < A 2 8 ∧ A 2 8 < K 2 8 ∧ K 2 8 < 8) ∧
    ∀ a b : ℝ, 0 < a → a < b →
      a < H a b ∧ H a b < G a b ∧ G a b < A a b ∧ A a b < K a b ∧ K a b < b := by
  have h : ∀ a b : ℝ, 0 < a → a < b →
      a < H a b ∧ H a b < G a b ∧ G a b < A a b ∧ A a b < K a b ∧ K a b < b := by
    intro a b ha hab
    have hb : 0 < b := ha.trans hab
    obtain ⟨⟨v1, v2, v3⟩, e1, e2, e3⟩ := veriga ha hb
    refine ⟨?_, lt_of_le_of_ne v1 (mt e1.mp hab.ne), lt_of_le_of_ne v2 (mt e2.mp hab.ne),
      lt_of_le_of_ne v3 (mt e3.mp hab.ne), ?_⟩
    · rw [H, lt_div_iff₀ (by positivity)]
      nlinarith
    · rw [K, Real.sqrt_lt' hb]
      nlinarith
  exact ⟨h 2 8 (by norm_num) (by norm_num), h⟩

example := stiri_med.2 2 8 (by norm_num) (by norm_num)

/-- Razlaga 2: vrednosti tabele in H ≤ G ≤ A v vsaki vrstici; pri enakih številih so vse sredine enake.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#tabela-sredin
besedilo: »V vsaki vrstici velja $H \le G \le A$.« -/
theorem tabela_sredin :
    (H 2 8 = 3.2 ∧ G 2 8 = 4 ∧ A 2 8 = 5) ∧ (H 3 12 = 4.8 ∧ G 3 12 = 6 ∧ A 3 12 = 7.5) ∧
      (H 1 9 = 1.8 ∧ G 1 9 = 3 ∧ A 1 9 = 5) ∧ (H 4 4 = 4 ∧ G 4 4 = 4 ∧ A 4 4 = 4) ∧
      (H 2 8 ≤ G 2 8 ∧ G 2 8 ≤ A 2 8) ∧ (H 3 12 ≤ G 3 12 ∧ G 3 12 ≤ A 3 12) ∧
      (H 1 9 ≤ G 1 9 ∧ G 1 9 ≤ A 1 9) ∧ (H 4 4 ≤ G 4 4 ∧ G 4 4 ≤ A 4 4) := by
  obtain ⟨s16, s36, s9, -, -⟩ := koreni
  norm_num [H, G, A, s16, s36, s9]

/-- Razlaga 2: pri enaki vsoti a + b = c + d je A − G pri paru (c, d) večja natanko tedaj, ko sta c in d bolj narazen kot a in b.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#narazen-stalna-vsota
besedilo: »Pri enaki vsoti je razlika $A - G$ tem večja, čim bolj sta števili narazen.« -/
theorem narazen_stalna_vsota {a b c d : ℝ} (hc : 0 < c) (hd : 0 < d) (h : a + b = c + d) :
    A a b - G a b < A c d - G c d ↔ |a - b| < |c - d| := by
  have e : A a b = A c d := by unfold A; rw [h]
  have e1 : (a - b) ^ 2 = (c + d) ^ 2 - 4 * (a * b) := by rw [← h]; ring
  have e2 : (c - d) ^ 2 = (c + d) ^ 2 - 4 * (c * d) := by ring
  rw [e, sub_lt_sub_iff_left, G, G, Real.sqrt_lt_sqrt_iff (by positivity), ← sq_lt_sq, e1, e2]
  constructor <;> intro h <;> linarith

example := (narazen_stalna_vsota (a := 2) (b := 8) (c := 1) (d := 9) (by norm_num) (by norm_num)
  (by norm_num)).mpr (by norm_num [abs_of_neg])

/-- Razlaga 2: pri a = b so vse štiri sredine enake a.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#enaki-stevili
besedilo: »Pri enakih številih se vse sredine zlijejo v eno.« -/
theorem enaki_stevili {a : ℝ} (ha : 0 < a) : H a a = a ∧ G a a = a ∧ A a a = a ∧ K a a = a := by
  have h := (veriga ha ha).2
  have h1 : A a a = a := by unfold A; ring
  have h2 := h.2.1.mpr rfl
  exact ⟨by rw [h.1.mpr rfl, h2, h1], by rw [h2, h1], h1, by rw [← h.2.2.mpr rfl, h1]⟩

example := enaki_stevili (a := 4) (by norm_num)

/-- Razlaga 2 (premisli): vrednosti pri vsoti 10; pri stalni vsoti s sta števili s/2 ± d, večji odmik da manjši produkt; G je pri stalni A največja natanko pri a = b.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#stalna-vsota
besedilo: »Par $5$ in $5$, kjer je $G = A = 5$. Pri $1$ in $9$ je $\sqrt{1 \cdot 9} = 3$, pri $2$ in $8$ že $4$. Pri enaki vsoti je produkt manjši, ko sta števili bolj narazen. Zato je $G$ pri stalni $A$ največja, ko sta števili enaki.« -/
theorem stalna_vsota :
    (G 5 5 = 5 ∧ A 5 5 = 5 ∧ √((1 : ℝ) * 9) = 3 ∧ G 2 8 = 4) ∧
      (∀ s d d' : ℝ, 0 ≤ d → d < d' → (s / 2 - d') * (s / 2 + d') < (s / 2 - d) * (s / 2 + d)) ∧
      (∀ a b : ℝ, 0 < a → 0 < b → G a b ≤ A a b ∧ (G a b = A a b ↔ a = b)) := by
  obtain ⟨s16, -, s9, s25, -⟩ := koreni
  refine ⟨by norm_num [G, A, s16, s9, s25], fun s d d' h0 h => by nlinarith, fun a b ha hb => ?_⟩
  exact ⟨(veriga ha hb).1.2.1, (veriga ha hb).2.2.1⟩

example := stalna_vsota.2.1 10 0 3 (by norm_num) (by norm_num)

/-! ## Razlaga 3: polkrog -/

/-- Razdalja točk v ravnini. -/
noncomputable def raz (p q : ℝ × ℝ) : ℝ := √((p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2)
/-- Skalarni produkt vektorjev PX in RY. -/
def skal (p x r y : ℝ × ℝ) : ℝ := (x.1 - p.1) * (y.1 - r.1) + (x.2 - p.2) * (y.2 - r.2)
/-- Središče polkroga nad PQ, P = (0, 0), Q = (a + b, 0). -/
noncomputable def tO (a b : ℝ) : ℝ × ℝ := (A a b, 0)
/-- Delilna točka premera. -/
def tC (a : ℝ) : ℝ × ℝ := (a, 0)
/-- Točka na loku nad C. -/
noncomputable def tD (a b : ℝ) : ℝ × ℝ := (a, G a b)
/-- Vrh polkroga nad O. -/
noncomputable def tT (a b : ℝ) : ℝ × ℝ := (A a b, A a b)
/-- Točka O + t (D − O) na premici OD. -/
noncomputable def naOD (a b t : ℝ) : ℝ × ℝ := (A a b + t * (a - A a b), t * G a b)

/-- Kvadrat razdalje.
pomozno -/
theorem raz_sq (p q : ℝ × ℝ) : raz p q ^ 2 = (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2 :=
  Real.sq_sqrt (by positivity)

/-- Razdalja iz kvadrata.
pomozno -/
theorem raz_eq {p q : ℝ × ℝ} {d : ℝ} (hd : 0 ≤ d) (h : (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2 = d ^ 2) :
    raz p q = d := by rw [raz, h, Real.sqrt_sq hd]

/-- Razlaga 3: polmer OD je polovica premera PQ = a + b, torej A; pri a = 8, b = 2 je 5.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#polmer-je-a
besedilo: »Polmer $OD$ je polovica premera, torej $\frac{a + b}{2} = 5$: to je $A$.« -/
theorem polmer_je_A {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    raz (tO a b) (tD a b) = raz (0, 0) (a + b, 0) / 2 ∧ raz (tO a b) (tD a b) = A a b ∧ A 8 2 = 5 := by
  have a0 : 0 < A a b := by unfold A; positivity
  have h : raz (tO a b) (tD a b) = A a b := raz_eq a0.le (by
    simp only [tO, tD]
    have := (G_lastnosti ha hb).2
    rw [zero_sub, neg_sq, this]; unfold A; ring)
  have h2 : raz (0, 0) (a + b, 0) = a + b := raz_eq (by positivity) (by ring)
  exact ⟨by rw [h, h2, A], h, by norm_num [A]⟩

example := polmer_je_A (a := 8) (b := 2) (by norm_num) (by norm_num)

/-- Razlaga 3: D = (a, h) nad C ima pri D pravi kot v trikotniku PDQ natanko pri h = √(ab), in prav takrat leži na loku (OD = A, polmer); CD = G, pri a = 8, b = 2 je 4.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#visina-je-g
besedilo: »Višina $CD$ je po višinskem izreku v pravokotnem trikotniku $PDQ$ (kot pri $D$ je pravi po Talesu) enaka $\sqrt{ab} = 4$: to je $G$.« -/
theorem visina_je_G {a b h : ℝ} (ha : 0 < a) (hb : 0 < b) (hh : 0 ≤ h) :
    (skal (0, 0) (a, h) (a + b, 0) (a, h) = 0 ↔ h = √(a * b)) ∧ raz (tC a) (tD a b) = G a b ∧
      √((8 : ℝ) * 2) = 4 ∧ (raz (tO a b) (a, h) = A a b ↔ h = √(a * b)) := by
  refine ⟨?_, raz_eq (G_lastnosti ha hb).1.le (by simp [tC, tD]), by norm_num [koreni.1], ?_⟩
  swap
  · have a0 : 0 < A a b := by unfold A; positivity
    rw [eq_comm (a := h), Real.sqrt_eq_iff_mul_self_eq (by positivity) hh,
      ← sq_eq_sq₀ (show 0 ≤ raz (tO a b) (a, h) from Real.sqrt_nonneg _) a0.le, raz_sq]
    simp only [tO]
    unfold A
    constructor <;> intro h <;> linarith
  rw [eq_comm (a := h), Real.sqrt_eq_iff_mul_self_eq (by positivity) hh]
  simp only [skal]
  constructor <;> intro h <;> linarith

example := visina_je_G (a := 8) (b := 2) (h := 4) (by norm_num) (by norm_num) (by norm_num)

/-- Parameter nožišča pravokotnice iz C na OD.
pomozno -/
theorem noziste {a b t : ℝ} (ha : 0 < a) (hb : 0 < b)
    (h : skal (tC a) (naOD a b t) (tO a b) (tD a b) = 0) : (1 - t) * A a b ^ 2 = G a b ^ 2 := by
  have g2 := (G_lastnosti ha hb).2
  simp only [skal, tC, naOD, tO, tD, sub_zero] at h
  have h' : (A a b + t * (a - A a b) - a) * (a - A a b) + t * G a b ^ 2 = 0 := by linarith
  have e : (a - A a b) ^ 2 = A a b ^ 2 - G a b ^ 2 := by rw [g2]; unfold A; ring
  linear_combination -h' + (t - 1) * e

/-- Razlaga 3: za nožišče E pravokotnice iz C na OD je DE = CD²/OD = H; pri a = 8, b = 2 je 16/5 = 3,2.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#odsek-je-h
besedilo: »Odsek $DE$ je po izreku o kateti v trikotniku $OCD$ enak $\frac{CD^2}{OD} = \frac{16}{5} = 3{,}2$: to je $H$.« -/
theorem odsek_je_H {a b t : ℝ} (ha : 0 < a) (hb : 0 < b)
    (h : skal (tC a) (naOD a b t) (tO a b) (tD a b) = 0) :
    raz (tD a b) (naOD a b t) = raz (tC a) (tD a b) ^ 2 / raz (tO a b) (tD a b) ∧
      raz (tD a b) (naOD a b t) = H a b ∧ (4 : ℝ) ^ 2 / 5 = 16 / 5 ∧ (16 : ℝ) / 5 = 3.2 ∧ H 8 2 = 3.2 := by
  have a0 : 0 < A a b := by unfold A; positivity
  obtain ⟨g0, g2⟩ := G_lastnosti ha hb
  have hn := noziste ha hb h
  have e : (a - A a b) ^ 2 = A a b ^ 2 - G a b ^ 2 := by rw [g2]; unfold A; ring
  have hD : raz (tD a b) (naOD a b t) = H a b := by
    rw [H_iz_G_A ha hb]
    refine raz_eq (by positivity) ?_
    simp only [tD, naOD]
    rw [← hn, show (1 - t) * A a b ^ 2 / A a b = (1 - t) * A a b by field_simp]
    linear_combination (1 - t) ^ 2 * e
  refine ⟨?_, hD, by norm_num, by norm_num, by norm_num [H]⟩
  rw [hD, (visina_je_G ha hb le_rfl).2.1, (polmer_je_A ha hb).2.1, H_iz_G_A ha hb]

example := odsek_je_H (a := 8) (b := 2) (t := 9 / 25) (by norm_num) (by norm_num) (by
  norm_num [skal, tC, naOD, tO, tD, A, G, koreni.1])

/-- Razlaga 3: CD je kateta, OD hipotenuza; DE kateta, CD hipotenuza; OT = A kateta, CT = K hipotenuza; enakost natanko pri a = b, ko je C = O.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#red-na-polkrogu
besedilo: »$CD$ je kateta, $OD$ hipotenuza trikotnika $OCD$, zato $G \le A$. $DE$ je kateta, $CD$ hipotenuza trikotnika $CED$, zato $H \le G$. $OT = A$ je kateta, $CT$ hipotenuza, zato $A \le K$. Enakost nastopi samo, ko $C$ pade v $O$, torej pri $a = b$.« -/
theorem red_na_polkrogu {a b t : ℝ} (ha : 0 < a) (hb : 0 < b)
    (h : skal (tC a) (naOD a b t) (tO a b) (tD a b) = 0) :
    (raz (tO a b) (tC a) ^ 2 + raz (tC a) (tD a b) ^ 2 = raz (tO a b) (tD a b) ^ 2 ∧ G a b ≤ A a b) ∧
      (raz (tC a) (naOD a b t) ^ 2 + raz (tD a b) (naOD a b t) ^ 2 = raz (tC a) (tD a b) ^ 2 ∧
        H a b ≤ G a b) ∧
      (raz (tO a b) (tT a b) = A a b ∧ raz (tC a) (tT a b) = K a b ∧
        raz (tO a b) (tC a) ^ 2 + raz (tO a b) (tT a b) ^ 2 = raz (tC a) (tT a b) ^ 2 ∧ A a b ≤ K a b) ∧
      ((G a b = A a b ↔ a = b) ∧ (H a b = G a b ↔ a = b) ∧ (A a b = K a b ↔ a = b) ∧
        (tC a = tO a b ↔ a = b)) := by
  have v := veriga ha hb
  have a0 : 0 < A a b := by unfold A; positivity
  have g2 := (G_lastnosti ha hb).2
  have e : (a - A a b) ^ 2 = A a b ^ 2 - G a b ^ 2 := by rw [g2]; unfold A; ring
  have k2 := (K_lastnosti a b).2
  have hOT : raz (tO a b) (tT a b) = A a b := raz_eq a0.le (by simp [tO, tT])
  have hCT : raz (tC a) (tT a b) = K a b := raz_eq (K_lastnosti a b).1 (by
    rw [k2]; simp only [tC, tT]; unfold A; ring)
  refine ⟨⟨?_, v.1.2.1⟩, ⟨?_, v.1.1⟩, ⟨hOT, hCT, ?_, v.1.2.2⟩, v.2.2.1, v.2.1, v.2.2.2, ?_⟩
  · simp only [raz_sq, tO, tC, tD]; ring
  · simp only [raz_sq]
    simp only [skal, tC, naOD, tO, tD, sub_zero] at h ⊢
    linear_combination (2 * t - 2) * h
  · rw [hCT, hOT, raz_sq, k2]; simp only [tO, tC]; unfold A; ring
  · simp only [tC, tO, Prod.mk.injEq, and_true]
    unfold A
    constructor <;> intro h <;> linarith

example := red_na_polkrogu (a := 8) (b := 2) (t := 9 / 25) (by norm_num) (by norm_num) (by
  norm_num [skal, tC, naOD, tO, tD, A, G, koreni.1])

/-- Razlaga 3 (simulacija): za vsaka pozitivna a, b ostane H ≤ G ≤ A ≤ K.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#vrstni-red-stalen
besedilo: »nikoli ne zamenjajo vrstnega reda.« -/
theorem vrstni_red_stalen : ∀ a b : ℝ, 0 < a → 0 < b → H a b ≤ G a b ∧ G a b ≤ A a b ∧ A a b ≤ K a b :=
  fun _ _ ha hb => (veriga ha hb).1

example := vrstni_red_stalen 2 8 (by norm_num) (by norm_num)

/-- Razlaga 3 (premisli): točka (x, y) na krožnici s polmerom r je od premera oddaljena |y| ≤ r, zato CD ≤ OD.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#tocka-loka
besedilo: »Nobena točka loka ni od premera oddaljena več kot polmer, zato $CD \le OD$.« -/
theorem tocka_loka {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (∀ x y r : ℝ, 0 ≤ r → x ^ 2 + y ^ 2 = r ^ 2 → |y| ≤ r) ∧
      raz (tC a) (tD a b) ≤ raz (tO a b) (tD a b) := by
  refine ⟨fun x y r hr h => abs_le_of_sq_le_sq (by nlinarith [sq_nonneg x]) hr, ?_⟩
  rw [(visina_je_G ha hb le_rfl).2.1, (polmer_je_A ha hb).2.1]
  exact (veriga ha hb).1.2.1

example := tocka_loka (a := 8) (b := 2) (by norm_num) (by norm_num)

/-! ## Pravila -/

/-- Formula: A je natanko število, ki je od a in b enako oddaljeno po razliki.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#formula-a
besedilo: »$$A = \frac{a + b}{2}$$« -/
theorem formula_A (a b x : ℝ) : A a b = (a + b) / 2 ∧ (x - a = b - x ↔ x = (a + b) / 2) := by
  refine ⟨rfl, ?_⟩
  constructor <;> intro h <;> linarith

/-- Formula: G je natanko pozitivno število x z x · x = a · b.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#formula-g
besedilo: »$$G = \sqrt{ab}$$« -/
theorem formula_G {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (hx : 0 < x) :
    G a b = √(a * b) ∧ (x * x = a * b ↔ x = √(a * b)) := by
  refine ⟨rfl, ?_⟩
  rw [eq_comm (a := x), Real.sqrt_eq_iff_mul_self_eq (by positivity) hx.le, eq_comm]

example := formula_G (a := 2) (b := 8) (x := 4) (by norm_num) (by norm_num) (by norm_num)

/-- Formula: obratna vrednost H je aritmetična sredina 1/a in 1/b.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#formula-h
besedilo: »$$H = \frac{2ab}{a + b}$$« -/
theorem formula_H {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (hx : 0 < x) :
    H a b = 2 * a * b / (a + b) ∧ (1 / x = (1 / a + 1 / b) / 2 ↔ x = 2 * a * b / (a + b)) := by
  refine ⟨rfl, ?_⟩
  rw [show (1 / a + 1 / b) / 2 = (a + b) / (2 * a * b) by field_simp; ring,
    div_eq_div_iff hx.ne' (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := formula_H (a := 2) (b := 8) (x := 3.2) (by norm_num) (by norm_num) (by norm_num)

/-- Formula: K je natanko nenegativno število, katerega kvadrat je sredina kvadratov.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#formula-k
besedilo: »$$K = \sqrt{\frac{a^2 + b^2}{2}}$$« -/
theorem formula_K (a b : ℝ) {x : ℝ} (hx : 0 ≤ x) :
    K a b = √((a ^ 2 + b ^ 2) / 2) ∧ (x ^ 2 = (a ^ 2 + b ^ 2) / 2 ↔ x = √((a ^ 2 + b ^ 2) / 2)) := by
  refine ⟨rfl, ?_⟩
  rw [eq_comm (a := x), Real.sqrt_eq_iff_mul_self_eq (by positivity) hx, sq x, eq_comm]

example := formula_K 1 1 (x := 1) (by norm_num)

/-- Formula: H ≤ G ≤ A ≤ K za pozitivna a, b.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#veriga-sredin
besedilo: »$$H \le G \le A \le K$$« -/
theorem veriga_sredin {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    H a b ≤ G a b ∧ G a b ≤ A a b ∧ A a b ≤ K a b := (veriga ha hb).1

example := veriga_sredin (a := 2) (b := 8) (by norm_num) (by norm_num)

/-- Formula: enakosti natanko pri a = b; dokaz AM-GM iz (√a − √b)² ≥ 0.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#enakost-in-amgm
besedilo: »Enakost v katerikoli neenakosti verige velja natanko tedaj, ko je $a = b$. Neenakost $A \ge G$ imenujemo **neenakost AM-GM** (po angl. *arithmetic mean*, *geometric mean*). Algebrski dokaz je ena vrstica: iz $(\sqrt a - \sqrt b)^2 \ge 0$ sledi $a + b \ge 2\sqrt{ab}$.« -/
theorem enakost_in_amgm {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ((H a b = G a b ↔ a = b) ∧ (G a b = A a b ↔ a = b) ∧ (A a b = K a b ↔ a = b)) ∧ A a b ≥ G a b ∧
      (√a - √b) ^ 2 = a + b - 2 * √(a * b) ∧ (√a - √b) ^ 2 ≥ 0 ∧ a + b ≥ 2 * √(a * b) := by
  have h1 : (√a - √b) ^ 2 = a + b - 2 * √(a * b) := by
    rw [Real.sqrt_mul ha.le, sub_sq, Real.sq_sqrt ha.le, Real.sq_sqrt hb.le]; ring
  exact ⟨(veriga ha hb).2, (veriga ha hb).1.2.1, h1, sq_nonneg _, by linarith [sq_nonneg (√a - √b)]⟩

example := enakost_in_amgm (a := 2) (b := 8) (by norm_num) (by norm_num)

/-- AM-GM za n nenegativnih števil z enakostjo.
pomozno -/
theorem amgm_splosno {n : ℕ} (hn : n ≠ 0) {a : Fin n → ℝ} (ha : ∀ i, 0 ≤ a i) :
    (∑ i, a i) / n ≥ (∏ i, a i) ^ (1 / (n : ℝ)) ∧
      ((∑ i, a i) / n = (∏ i, a i) ^ (1 / (n : ℝ)) ↔ ∀ i j, a i = a j) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hw : ∑ _i : Fin n, 1 / (n : ℝ) = 1 := by simp [hn'.ne']
  have e1 : ∏ i, a i ^ (1 / (n : ℝ)) = (∏ i, a i) ^ (1 / (n : ℝ)) :=
    Real.finsetProd_rpow _ _ (fun i _ => ha i) _
  have e2 : ∑ i, 1 / (n : ℝ) * a i = (∑ i, a i) / n := by rw [← mul_sum]; ring
  have h1 := Real.geom_mean_le_arith_mean_weighted univ (fun _ => 1 / (n : ℝ)) a
    (fun _ _ => by positivity) hw (fun i _ => ha i)
  have h2 := Real.geom_mean_eq_arith_mean_weighted_iff_of_pos univ (fun _ => 1 / (n : ℝ)) a
    (fun _ _ => by positivity) hw (fun i _ => ha i)
  rw [e1, e2] at h1 h2
  exact ⟨h1, by rw [eq_comm, h2]; simp⟩

/-- AM-GM v obliki produkt ≤ (sredina)ⁿ z enakostjo.
pomozno -/
theorem amgm_potenca {n : ℕ} (hn : n ≠ 0) {a : Fin n → ℝ} (ha : ∀ i, 0 ≤ a i) :
    ∏ i, a i ≤ ((∑ i, a i) / n) ^ n ∧ (∏ i, a i = ((∑ i, a i) / n) ^ n ↔ ∀ i j, a i = a j) := by
  obtain ⟨h1, h2⟩ := amgm_splosno hn ha
  have hp : 0 ≤ ∏ i, a i := prod_nonneg fun i _ => ha i
  have hr : 0 ≤ (∏ i, a i) ^ (1 / (n : ℝ)) := Real.rpow_nonneg hp _
  have e : ((∏ i, a i) ^ (1 / (n : ℝ))) ^ n = ∏ i, a i := by
    rw [one_div]; exact Real.rpow_inv_natCast_pow hp hn
  have hs : 0 ≤ (∑ i, a i) / n := div_nonneg (sum_nonneg fun i _ => ha i) (Nat.cast_nonneg _)
  refine ⟨?_, ?_⟩
  · conv_lhs => rw [← e]
    exact pow_le_pow_left₀ hr h1 n
  · rw [← h2]
    conv_lhs => rw [← e]
    rw [pow_left_inj₀ hr hs hn, eq_comm]

/-- Formula: neenakost AM-GM za n pozitivnih števil.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#amgm-n
besedilo: »$$\frac{a_1 + \dots + a_n}{n} \ge \sqrt[n]{a_1 \cdots a_n}$$« -/
theorem amgm_n {n : ℕ} (hn : n ≠ 0) {a : Fin n → ℝ} (ha : ∀ i, 0 < a i) :
    (∑ i, a i) / n ≥ (∏ i, a i) ^ (1 / (n : ℝ)) := (amgm_splosno hn fun i => (ha i).le).1

example := amgm_n (n := 3) (by norm_num) (a := fun _ => 1) (fun _ => one_pos)

/-- Formula: enakost natanko pri enakih členih; pri stalnem produktu p je vsota vsaj n·ⁿ√p, pri stalni vsoti s produkt največ (s/n)ⁿ, obakrat enakost natanko pri enakih členih.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#amgm-enakost
besedilo: »z enakostjo natanko pri $a_1 = a_2 = \dots = a_n$. Na tekmovanjih jo uporabiš na dva načina. Če je **produkt stalen**, je vsota najmanjša pri enakih členih. Če je **vsota stalna**, je produkt največji pri enakih členih.« -/
theorem amgm_enakost {n : ℕ} (hn : n ≠ 0) {a : Fin n → ℝ} (ha : ∀ i, 0 < a i) :
    ((∑ i, a i) / n = (∏ i, a i) ^ (1 / (n : ℝ)) ↔ ∀ i j, a i = a j) ∧
      (∀ p, ∏ i, a i = p → ∑ i, a i ≥ n * p ^ (1 / (n : ℝ)) ∧
        (∑ i, a i = n * p ^ (1 / (n : ℝ)) ↔ ∀ i j, a i = a j)) ∧
      (∀ s, ∑ i, a i = s → ∏ i, a i ≤ (s / n) ^ n ∧ (∏ i, a i = (s / n) ^ n ↔ ∀ i j, a i = a j)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  obtain ⟨h1, h2⟩ := amgm_splosno hn fun i => (ha i).le
  refine ⟨h2, ?_, ?_⟩
  · rintro p rfl
    refine ⟨?_, ?_⟩
    · have := (le_div_iff₀ hn').mp h1
      linarith
    · rw [← h2, div_eq_iff hn'.ne', mul_comm]
  · rintro s rfl
    exact amgm_potenca hn fun i => (ha i).le

example := (amgm_enakost (n := 3) (by norm_num) (a := fun _ => 1) (fun _ => one_pos)).2.1 1 (by simp)

/-! ## Primer 1 -/

/-- Primer 1 in 3 (formula): u + w ≥ 2√(uw), enakost natanko pri u = w.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#amgm-dva
besedilo: »$u + w \ge 2\sqrt{uw}$ za $u, w > 0$« -/
theorem amgm_dva {u w : ℝ} (hu : 0 < u) (hw : 0 < w) :
    u + w ≥ 2 * √(u * w) ∧ (u + w = 2 * √(u * w) ↔ u = w) := by
  have h := veriga hu hw
  have h1 := h.1.2.1
  have h2 := h.2.2.1
  unfold G A at h1 h2
  refine ⟨by linarith, ?_⟩
  rw [← h2]
  constructor <;> intro h <;> linarith

example := amgm_dva (u := 1) (w := 1) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: člena sta pozitivna, produkt je 9.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer1-produkt
besedilo: »Oba člena sta pozitivna in njun produkt $x \cdot \frac{9}{x} = 9$ je stalen.« -/
theorem primer1_produkt {x : ℝ} (hx : 0 < x) : 0 < x ∧ 0 < 9 / x ∧ x * (9 / x) = 9 :=
  ⟨hx, by positivity, by field_simp⟩

example := primer1_produkt (x := 3) (by norm_num)

/-- Primer 1, korak 2.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer1-meja
besedilo: »$x + \frac{9}{x} \ge 2\sqrt{9} = 6$.« -/
theorem primer1_meja {x : ℝ} (hx : 0 < x) : x + 9 / x ≥ 2 * √9 ∧ 2 * √(9 : ℝ) = 6 := by
  have h := (amgm_dva hx (primer1_produkt hx).2.1).1
  rw [(primer1_produkt hx).2.2] at h
  exact ⟨h, by rw [koreni.2.2.1]; norm_num⟩

example := primer1_meja (x := 3) (by norm_num)

/-- Primer 1, korak 3.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer1-enakost
besedilo: »Enakost: $x = \frac{9}{x}$, torej $x^2 = 9$ in $x = 3$, ker je $x$ pozitiven.« -/
theorem primer1_enakost {x : ℝ} (hx : 0 < x) : (x = 9 / x ↔ x ^ 2 = 9) ∧ (x ^ 2 = 9 ↔ x = 3) := by
  refine ⟨by rw [eq_div_iff hx.ne', sq], fun h => ?_, fun h => by rw [h]; norm_num⟩
  nlinarith

example := primer1_enakost (x := 3) (by norm_num)

/-- Primer 1, korak 4: meja 6 je dosežena pri x = 3.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer1-preizkus
besedilo: »Preverimo: $3 + \frac{9}{3} = 6$. Meja $6$ je res dosežena.« -/
theorem primer1_preizkus : (3 : ℝ) + 9 / 3 = 6 ∧ ∃ x : ℝ, 0 < x ∧ x + 9 / x = 6 :=
  ⟨by norm_num, 3, by norm_num, by norm_num⟩

/-- Primer 1, odgovor: najmanjša vrednost je 6, dosežena natanko pri x = 3.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer1-odgovor
besedilo: »Odgovor: najmanjša vrednost je $6$, pri $x = 3$.« -/
theorem primer1_odgovor : IsLeast ((fun x : ℝ => x + 9 / x) '' Set.Ioi 0) 6 ∧
    ∀ x : ℝ, 0 < x → (x + 9 / x = 6 ↔ x = 3) := by
  refine ⟨⟨⟨3, by norm_num, by norm_num⟩, ?_⟩, fun x hx => ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    have := primer1_meja hx
    show 6 ≤ x + 9 / x
    linarith [this.1, this.2]
  · have h := (amgm_dva hx (primer1_produkt hx).2.1).2
    rw [(primer1_produkt hx).2.2, (primer1_meja hx).2] at h
    rw [h, (primer1_enakost hx).1, (primer1_enakost hx).2]

example := primer1_odgovor.2 3 (by norm_num)

/-! ## Primer 2: omarica -/

/-- Primer 2 (formula): AM-GM za tri števila v obeh oblikah.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#amgm-tri
besedilo: »$\frac{a + b + c}{3} \ge \sqrt[3]{abc}$, torej $abc \le \left(\frac{a + b + c}{3}\right)^3$« -/
theorem amgm_tri {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a + b + c) / 3 ≥ (a * b * c) ^ (1 / (3 : ℝ)) ∧ a * b * c ≤ ((a + b + c) / 3) ^ 3 ∧
      (a * b * c = ((a + b + c) / 3) ^ 3 ↔ a = b ∧ b = c) := by
  have hp : ∀ i, 0 ≤ ![a, b, c] i := by intro i; fin_cases i <;> simp <;> positivity
  have h1 := (amgm_splosno (n := 3) (by norm_num) hp).1
  obtain ⟨h2, h3⟩ := amgm_potenca (n := 3) (by norm_num) hp
  simp only [Fin.sum_univ_three, Fin.prod_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val, Nat.cast_ofNat] at h1 h2 h3
  refine ⟨h1, h2, h3.trans ⟨fun h => ⟨h 0 1, h 1 2⟩, ?_⟩⟩
  rintro ⟨rfl, rfl⟩ i j
  fin_cases i <;> fin_cases j <;> rfl

example := amgm_tri (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-- Primer 2, korak 1: štirikrat vsak rob, skupaj 240.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#omarica-vsota
besedilo: »Dolžina, širina in višina skupaj: $a + b + c = 240 : 4 = 60« -/
theorem omarica_vsota (a b c : ℝ) :
    (4 * a + 4 * b + 4 * c = 240 ↔ a + b + c = 240 / 4) ∧ (240 : ℝ) / 4 = 60 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 2, korak 2.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#omarica-sredina
besedilo: »z AM-GM: $\frac{a + b + c}{3} = 20« -/
theorem omarica_sredina (a b c : ℝ) : a + b + c = 60 ↔ (a + b + c) / 3 = 20 := by
  constructor <;> intro h <;> linarith

/-- Primer 2, korak 3.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#omarica-prostornina
besedilo: »$V = abc \le 20^3 = 8000« -/
theorem omarica_prostornina {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a + b + c = 60) :
    a * b * c ≤ 20 ^ 3 ∧ (20 : ℝ) ^ 3 = 8000 := by
  have := (amgm_tri ha hb hc).2.1
  rw [(omarica_sredina a b c).mp h] at this
  exact ⟨this, by norm_num⟩

example := omarica_prostornina (a := 20) (b := 20) (c := 20) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 4: enakost natanko pri kocki z robom 20.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#omarica-kocka
besedilo: »Enakost pri $a = b = c = 20« -/
theorem omarica_kocka {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a + b + c = 60) :
    a * b * c = 8000 ↔ a = 20 ∧ b = 20 ∧ c = 20 := by
  have := (amgm_tri ha hb hc).2.2
  rw [(omarica_sredina a b c).mp h, show (20 : ℝ) ^ 3 = 8000 by norm_num] at this
  rw [this]
  constructor
  · rintro ⟨rfl, rfl⟩
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; exact ⟨rfl, rfl⟩

example := omarica_kocka (a := 20) (b := 20) (c := 20) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, korak 1.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#trije-oklepaji
besedilo: »AM-GM za vsak oklepaj posebej: $a + b \ge 2\sqrt{ab}$, $b + c \ge 2\sqrt{bc}$, $c + a \ge 2\sqrt{ca}$.« -/
theorem trije_oklepaji {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    a + b ≥ 2 * √(a * b) ∧ b + c ≥ 2 * √(b * c) ∧ c + a ≥ 2 * √(c * a) :=
  ⟨(amgm_dva ha hb).1, (amgm_dva hb hc).1, (amgm_dva hc ha).1⟩

example := trije_oklepaji (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-- Primer 3, korak 3: √(ab·bc·ca) = √(a²b²c²) = abc.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#koren-produkta
besedilo: »Pod korenom je $a^2b^2c^2$, zato je desna stran $8abc$.« -/
theorem koren_produkta {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    a * b * (b * c) * (c * a) = a ^ 2 * b ^ 2 * c ^ 2 ∧
      8 * √(a * b * (b * c) * (c * a)) = 8 * (a * b * c) := by
  have e : a * b * (b * c) * (c * a) = (a * b * c) ^ 2 := by ring
  exact ⟨by ring, by rw [e, Real.sqrt_sq (by positivity)]⟩

example := koren_produkta (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-- Identiteta (a + b)(b + c)(c + a) − 8abc kot vsota nenegativnih členov.
pomozno -/
theorem osem_abc_razlika (a b c : ℝ) : (a + b) * (b + c) * (c + a) - 8 * (a * b * c) =
    a * (b - c) ^ 2 + b * (c - a) ^ 2 + c * (a - b) ^ 2 := by ring

/-- Primer 3, korak 2: zmnožek treh neenakosti s pozitivnimi stranmi.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#zmnozimo
besedilo: »Vse strani so pozitivne, zato smemo neenakosti zmnožiti: $(a + b)(b + c)(c + a) \ge 8\sqrt{ab \cdot bc \cdot ca}$.« -/
theorem zmnozimo {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (0 < 2 * √(a * b) ∧ 0 < 2 * √(b * c) ∧ 0 < 2 * √(c * a)) ∧
      (a + b) * (b + c) * (c + a) ≥ 2 * √(a * b) * (2 * √(b * c)) * (2 * √(c * a)) ∧
      (a + b) * (b + c) * (c + a) ≥ 8 * √(a * b * (b * c) * (c * a)) := by
  obtain ⟨h1, h2, h3⟩ := trije_oklepaji ha hb hc
  have p1 : 0 < √(a * b) := Real.sqrt_pos.mpr (by positivity)
  have p2 : 0 < √(b * c) := Real.sqrt_pos.mpr (by positivity)
  have p3 : 0 < √(c * a) := Real.sqrt_pos.mpr (by positivity)
  have h : (a + b) * (b + c) * (c + a) ≥ 2 * √(a * b) * (2 * √(b * c)) * (2 * √(c * a)) := by
    have : 2 * √(a * b) * (2 * √(b * c)) ≤ (a + b) * (b + c) := mul_le_mul h1 h2 (by positivity) (by positivity)
    exact mul_le_mul this h3 (by positivity) (by positivity)
  refine ⟨⟨by positivity, by positivity, by positivity⟩, h, ?_⟩
  rw [Real.sqrt_mul (by positivity), Real.sqrt_mul (by positivity)]
  linarith

example := zmnozimo (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-- Primer 3, trditev naloge.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#osem-abc
besedilo: »za pozitivna števila $a$, $b$, $c$ velja $(a + b)(b + c)(c + a) \ge 8abc$.« -/
theorem osem_abc {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a + b) * (b + c) * (c + a) ≥ 8 * (a * b * c) := by
  rw [← (koren_produkta ha hb hc).2]
  exact (zmnozimo ha hb hc).2.2

example := osem_abc (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-- Primer 3, odgovor: neenakost za vse pozitivne, enakost natanko pri a = b = c.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#osem-abc-odgovor
besedilo: »Odgovor: neenakost velja za vse pozitivne $a$, $b$, $c$; enakost natanko pri $a = b = c$.« -/
theorem osem_abc_odgovor {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a + b) * (b + c) * (c + a) ≥ 8 * (a * b * c) ∧
      ((a + b) * (b + c) * (c + a) = 8 * (a * b * c) ↔ a = b ∧ b = c) := by
  refine ⟨osem_abc ha hb hc, fun h => ?_, ?_⟩
  · have hr := osem_abc_razlika a b c
    rw [h, sub_self] at hr
    have p1 : 0 ≤ a * (b - c) ^ 2 := by positivity
    have p2 : 0 ≤ b * (c - a) ^ 2 := by positivity
    have p3 : 0 ≤ c * (a - b) ^ 2 := by positivity
    have q1 : a * (b - c) ^ 2 = 0 := by linarith
    have q3 : c * (a - b) ^ 2 = 0 := by linarith
    have r1 := pow_eq_zero_iff two_ne_zero |>.mp ((mul_eq_zero.mp q1).resolve_left ha.ne')
    have r3 := pow_eq_zero_iff two_ne_zero |>.mp ((mul_eq_zero.mp q3).resolve_left hc.ne')
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; ring

example := osem_abc_odgovor (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-- Primer 3, korak 4: enakosti v vseh treh korakih hkrati pomenijo a = b = c; pri 1, 1, 1 je 8.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#osem-abc-enakost
besedilo: »Enakost bi morala veljati v vseh treh korakih hkrati: $a = b$, $b = c$ in $c = a$, torej $a = b = c$. Preizkus pri $a = b = c = 1$: $2 \cdot 2 \cdot 2 = 8$.« -/
theorem osem_abc_enakost {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    ((a + b = 2 * √(a * b) ∧ b + c = 2 * √(b * c) ∧ c + a = 2 * √(c * a)) ↔ (a = b ∧ b = c ∧ c = a)) ∧
      ((a = b ∧ b = c ∧ c = a) ↔ (a = b ∧ b = c)) ∧
      ((1 : ℝ) + 1) * (1 + 1) * (1 + 1) = 2 * 2 * 2 ∧ (2 : ℝ) * 2 * 2 = 8 := by
  refine ⟨by rw [(amgm_dva ha hb).2, (amgm_dva hb hc).2, (amgm_dva hc ha).2], ?_, by norm_num, by norm_num⟩
  constructor
  · rintro ⟨h1, h2, -⟩; exact ⟨h1, h2⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨rfl, rfl, rfl⟩

example := osem_abc_enakost (a := 1) (b := 1) (c := 1) one_pos one_pos one_pos

/-! ## Primer 4 -/

/-- Primer 4 (formula): H ≤ A.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer4-ha
besedilo: »$H \le A$: $\frac{2}{\frac1x + \frac1y} \le \frac{x + y}{2}$« -/
theorem primer4_HA {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    H x y = 2 / (1 / x + 1 / y) ∧ 2 / (1 / x + 1 / y) ≤ (x + y) / 2 := by
  have e : H x y = 2 / (1 / x + 1 / y) := by unfold H; field_simp; ring
  have v := (veriga hx hy).1
  exact ⟨e, by rw [← e]; exact v.1.trans v.2.1⟩

example := primer4_HA (x := 1 / 2) (y := 1 / 2) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: pri x + y = 1.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer4-desna
besedilo: »Desna stran je $\frac{x + y}{2} = \frac12$.« -/
theorem primer4_desna {x y : ℝ} (h : x + y = 1) : (x + y) / 2 = 1 / 2 := by rw [h]

example := primer4_desna (x := 1 / 2) (y := 1 / 2) (by norm_num)

/-- Primer 4, rešitev: 1/x + 1/y ≥ 4, enakost natanko pri x = y = 1/2; najmanjša vrednost je 4.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#primer4-odgovor
besedilo: »Obrnemo neenakost (obe strani sta pozitivni): $\frac1x + \frac1y \ge 4$. Enakost pri $x = y = \frac12$, ko je $\frac{1}{1/2} + \frac{1}{1/2} = 4$. Najmanjša vrednost je $4$.« -/
theorem primer4_odgovor :
    (∀ x y : ℝ, 0 < x → 0 < y → x + y = 1 →
      1 / x + 1 / y ≥ 4 ∧ (1 / x + 1 / y = 4 ↔ x = 1 / 2 ∧ y = 1 / 2)) ∧
      (1 : ℝ) / (1 / 2) + 1 / (1 / 2) = 4 ∧
      IsLeast {s : ℝ | ∃ x y : ℝ, 0 < x ∧ 0 < y ∧ x + y = 1 ∧ s = 1 / x + 1 / y} 4 := by
  have h1 : ∀ x y : ℝ, 0 < x → 0 < y → x + y = 1 →
      1 / x + 1 / y ≥ 4 ∧ (1 / x + 1 / y = 4 ↔ x = 1 / 2 ∧ y = 1 / 2) := by
    intro x y hx hy h
    have p : 0 < x * y := by positivity
    have e : 1 / x + 1 / y - 4 = (x - y) ^ 2 / (x * y) := by
      have h1 : (1 / x + 1 / y - 4) * (x * y) = y + x - 4 * x * y := by field_simp
      rw [eq_div_iff p.ne', h1, show y = 1 - x by linarith]; ring
    refine ⟨by linarith [div_nonneg (sq_nonneg (x - y)) p.le], fun he => ?_, ?_⟩
    · rw [he, sub_self, eq_comm, div_eq_zero_iff] at e
      have := pow_eq_zero_iff two_ne_zero |>.mp (e.resolve_right p.ne')
      constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num
  refine ⟨h1, by norm_num, ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by norm_num⟩, ?_⟩
  rintro s ⟨x, y, hx, hy, h, rfl⟩
  exact (h1 x y hx hy h).1

example := primer4_odgovor.1 (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-! ## Tipične napake -/

/-- Tipična napaka: AM-GM velja za nenegativna u, w, za negativni pa nikoli; pri x = −1 je vsota −2, koren 1.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#napaka-negativna
besedilo: »Za $x = -1$ je vsota $-2$. AM-GM velja le za nenegativna števila. Koren $\sqrt{x \cdot \frac1x} = 1$ tu sicer obstaja, neenakost pa ne velja.« -/
theorem napaka_negativna :
    (-1 : ℝ) + 1 / (-1) = -2 ∧ √((-1 : ℝ) * (1 / (-1))) = 1 ∧ ¬ ((-1 : ℝ) + 1 / (-1) ≥ 2) ∧
      (∀ u w : ℝ, 0 ≤ u → 0 ≤ w → u + w ≥ 2 * √(u * w)) ∧
      (∀ u w : ℝ, u < 0 → w < 0 → ¬ (u + w ≥ 2 * √(u * w))) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun u w hu hw => ?_, fun u w hu hw h => ?_⟩
  · rw [Real.sqrt_mul hu]
    nlinarith [sq_nonneg (√u - √w), Real.sq_sqrt hu, Real.sq_sqrt hw]
  · linarith [Real.sqrt_nonneg (u * w)]

example := napaka_negativna.2.2.2.1 1 1 (by norm_num) (by norm_num)

/-- Tipična napaka: x² · 1/x = x ni stalen (koren je √x); po razdelitvi je produkt treh členov 1/4.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#napaka-produkt
besedilo: »Popravek: člene razdeli tako, da je produkt stalen, npr. $x^2 + \frac{1}{2x} + \frac{1}{2x}$, kjer je produkt $\frac14$.« -/
theorem napaka_produkt {x : ℝ} (hx : 0 < x) :
    √(x ^ 2 * (1 / x)) = √x ∧ x ^ 2 + 1 / x = x ^ 2 + 1 / (2 * x) + 1 / (2 * x) ∧
      x ^ 2 * (1 / (2 * x)) * (1 / (2 * x)) = 1 / 4 := by
  refine ⟨congrArg _ (by field_simp), by field_simp; ring, by field_simp; norm_num⟩

example := napaka_produkt (x := 1) one_pos

/-- Tipična napaka: pri x ≥ 3 je x + 4/x > 4, enakost bi zahtevala x = 2; najmanjša vrednost je 13/3 pri x = 3.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#napaka-nedosegljiva
besedilo: »Enakost zahteva $x = 2$, ki ni dovoljen. Neenakost drži, a $4$ ni dosežena; pravi minimum je $3 + \frac43 = \frac{13}{3}$.« -/
theorem napaka_nedosegljiva :
    (∀ x : ℝ, 0 < x → (x + 4 / x = 4 ↔ x = 2)) ∧ ¬ ((2 : ℝ) ≥ 3) ∧
      (∀ x : ℝ, 3 ≤ x → x + 4 / x ≥ 4 ∧ x + 4 / x ≠ 4) ∧
      IsLeast ((fun x : ℝ => x + 4 / x) '' Set.Ici 3) (3 + 4 / 3) ∧ (3 : ℝ) + 4 / 3 = 13 / 3 := by
  have e : ∀ x : ℝ, 0 < x → x + 4 / x - 4 = (x - 2) ^ 2 / x := fun x hx => by field_simp; ring
  have h1 : ∀ x : ℝ, 0 < x → (x + 4 / x = 4 ↔ x = 2) := by
    intro x hx
    constructor
    · intro h
      have := e x hx
      rw [h, sub_self, eq_comm, div_eq_zero_iff] at this
      have := pow_eq_zero_iff two_ne_zero |>.mp (this.resolve_right hx.ne')
      linarith
    · rintro rfl; norm_num
  refine ⟨h1, by norm_num, fun x hx => ⟨?_, fun h => ?_⟩, ⟨⟨3, by simp, by norm_num⟩, ?_⟩, by norm_num⟩
  · have hx' : 0 < x := by linarith
    linarith [e x hx', div_nonneg (sq_nonneg (x - 2)) hx'.le]
  · have := (h1 x (by linarith)).mp h
    linarith
  · rintro _ ⟨x, hx, rfl⟩
    have hx3 : (3 : ℝ) ≤ x := hx
    have hx' : 0 < x := by linarith
    have : x + 4 / x - (3 + 4 / 3) = (x - 3) * (3 * x - 4) / (3 * x) := by field_simp; ring
    have h0 : 0 ≤ (x - 3) * (3 * x - 4) / (3 * x) :=
      div_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
    show 3 + 4 / 3 ≤ x + 4 / x
    linarith

example := napaka_nedosegljiva.2.2.1 3 (by norm_num)

/-- Tipična napaka: G med 220 in 440 je približno 311 (na pol enote), razmerji do obeh tonov sta enaki, 330 je aritmetična sredina.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#napaka-toni
besedilo: »zato je sredina po višini $G = \sqrt{220 \cdot 440} \approx 311« -/
theorem napaka_toni :
    |√((220 : ℝ) * 440) - 311| < 1 / 2 ∧ √((220 : ℝ) * 440) / 220 = 440 / √((220 : ℝ) * 440) ∧ A 220 440 = 330 := by
  have h2 : √((220 : ℝ) * 440) ^ 2 = 220 * 440 := Real.sq_sqrt (by norm_num)
  have h0 : 0 < √((220 : ℝ) * 440) := Real.sqrt_pos.mpr (by norm_num)
  refine ⟨?_, ?_, by norm_num [A]⟩
  · have l1 : (310.5 : ℝ) < √((220 : ℝ) * 440) := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
    have l2 : √((220 : ℝ) * 440) < (311.5 : ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
    rw [abs_lt]
    constructor <;> linarith
  · rw [div_eq_div_iff (by norm_num) h0.ne']; linarith

/-- Tipična napaka: vedno H ≤ G ≤ A ≤ K; pri stalni vsoti s in odmikih d < d' od polovice ima bližnji par večji produkt.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#napaka-vrstni-red
besedilo: »Vedno $H \le G \le A \le K$; pri stalni vsoti produkt raste, ko se števili približujeta.« -/
theorem napaka_vrstni_red :
    (∀ a b : ℝ, 0 < a → 0 < b → H a b ≤ G a b ∧ G a b ≤ A a b ∧ A a b ≤ K a b) ∧
      ∀ s d d' : ℝ, 0 ≤ d → d < d' → (s / 2 - d') * (s / 2 + d') < (s / 2 - d) * (s / 2 + d) :=
  ⟨vrstni_red_stalen, stalna_vsota.2.1⟩

example := napaka_vrstni_red.2 10 0 3 (by norm_num) (by norm_num)

/-! ## Povzetek in vsakdanji primeri -/

/-- Povzetek: formule sredin, vrstni red in enakost.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#povzetek-sredine
besedilo: »Sredine pozitivnih $a$, $b$: $H = \frac{2ab}{a+b}$, $G = \sqrt{ab}$, $A = \frac{a+b}{2}$, $K = \sqrt{\frac{a^2+b^2}{2}}$. Vedno $H \le G \le A \le K$, enakost natanko pri $a = b$.« -/
theorem povzetek_sredine {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (H a b = 2 * a * b / (a + b) ∧ G a b = √(a * b) ∧ A a b = (a + b) / 2 ∧
      K a b = √((a ^ 2 + b ^ 2) / 2)) ∧ (H a b ≤ G a b ∧ G a b ≤ A a b ∧ A a b ≤ K a b) ∧
      (H a b = G a b ↔ a = b) ∧ (G a b = A a b ↔ a = b) ∧ (A a b = K a b ↔ a = b) :=
  ⟨⟨rfl, rfl, rfl, rfl⟩, veriga ha hb⟩

example := povzetek_sredine (a := 2) (b := 8) (by norm_num) (by norm_num)

/-- Povzetek: AM-GM za n pozitivnih števil z enakostjo.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#povzetek-amgm
besedilo: »AM-GM za $n$ pozitivnih števil: $\frac{a_1 + \dots + a_n}{n} \ge \sqrt[n]{a_1 \cdots a_n}$, enakost pri enakih členih.« -/
theorem povzetek_amgm {n : ℕ} (hn : n ≠ 0) {a : Fin n → ℝ} (ha : ∀ i, 0 < a i) :
    (∑ i, a i) / n ≥ (∏ i, a i) ^ (1 / (n : ℝ)) ∧
      ((∑ i, a i) / n = (∏ i, a i) ^ (1 / (n : ℝ)) ↔ ∀ i j, a i = a j) := amgm_splosno hn fun i => (ha i).le

example := povzetek_amgm (n := 3) (by norm_num) (a := fun _ => 1) (fun _ => one_pos)

/-- Vsakdanji primer: enaki stopnji x · x = 2 · 8 = 16 dasta natanko x = 4; 5 · 5 = 25 ni 16.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#ojacevalnik
besedilo: »Ne $5$-krat, saj je $5 \cdot 5 = 25$. Pravi odgovor je $4$-krat, ker $4 \cdot 4 = 16$.« -/
theorem ojacevalnik {x : ℝ} (hx : 0 < x) :
    (x * x = 2 * 8 ↔ x = 4) ∧ (5 : ℝ) * 5 = 25 ∧ (25 : ℝ) ≠ 2 * 8 ∧ (4 : ℝ) * 4 = 16 ∧ (2 : ℝ) * 8 = 16 := by
  refine ⟨⟨fun h => by nlinarith, by rintro rfl; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num⟩

example := ojacevalnik (x := 4) (by norm_num)

/-- Vsakdanji primer: pot s gor s 40 in nazaj s 60; povprečna hitrost 2s/(s/40 + s/60) = 48 ≠ 50; počasnejši del traja dlje.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#avtobus
besedilo: »ampak harmonična sredina $\frac{2 \cdot 40 \cdot 60}{40 + 60} = 48« -/
theorem avtobus {s : ℝ} (hs : 0 < s) :
    2 * s / (s / 40 + s / 60) = 2 * 40 * 60 / (40 + 60) ∧ (2 : ℝ) * 40 * 60 / (40 + 60) = 48 ∧
      2 * s / (s / 40 + s / 60) ≠ 50 ∧ H 40 60 = 48 ∧ s / 60 < s / 40 := by
  have h : 2 * s / (s / 40 + s / 60) = 2 * 40 * 60 / (40 + 60) := by field_simp; norm_num
  exact ⟨h, by norm_num, by rw [h]; norm_num, by norm_num [H], by linarith⟩

example := avtobus (s := 120) (by norm_num)

/-- Vsakdanji primer: obseg 40 pomeni a + b = 20; ploščina je največ 100, natanko pri a = b = 10; vrt 5 × 15 ima 75.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#vrt
besedilo: »Ploščina $ab$ je največja pri $a = b = 10« -/
theorem vrt (a b : ℝ) :
    (2 * a + 2 * b = 40 ↔ a + b = 20) ∧
      (a + b = 20 → a * b ≤ 100 ∧ (a * b = 100 ↔ a = 10 ∧ b = 10)) ∧ (10 : ℝ) * 10 = 100 ∧
      (5 : ℝ) + 15 = 20 ∧ (5 : ℝ) * 15 = 75 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, fun h => ?_, by norm_num, by norm_num, by norm_num⟩
  obtain rfl : b = 20 - a := by linarith
  refine ⟨by nlinarith [sq_nonneg (a - 10)], fun h' => ?_, ?_⟩
  · have : (a - 10) ^ 2 = 0 := by linarith
    have := pow_eq_zero_iff two_ne_zero |>.mp this
    constructor <;> linarith
  · rintro ⟨h1, h2⟩; rw [h1]; norm_num

example := (vrt 10 10).2.1 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se: pravi kot pri D nad C (CD = h) da CD² = PC · CQ = ab in CD = √(ab).
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-visina
besedilo: »Po višinskem izreku v pravokotnem trikotniku $PDQ$ je $CD^2 = PC \cdot CQ = ab$, torej $CD = \sqrt{ab}$.« -/
theorem kviz_visina {a b h : ℝ} (ha : 0 < a) (hb : 0 < b) (hh : 0 ≤ h)
    (hD : skal (0, 0) (a, h) (a + b, 0) (a, h) = 0) :
    raz (a, 0) (a, h) ^ 2 = raz (0, 0) (a, 0) * raz (a, 0) (a + b, 0) ∧
      raz (0, 0) (a, 0) * raz (a, 0) (a + b, 0) = a * b ∧ raz (a, 0) (a, h) = √(a * b) := by
  have h1 := (visina_je_G ha hb hh).1.mp hD
  have e1 : raz (a, 0) (a, h) = h := raz_eq hh (by simp)
  have e2 : raz (0, 0) (a, 0) = a := raz_eq ha.le (by simp)
  have e3 : raz (a, 0) (a + b, 0) = b := raz_eq hb.le (by simp)
  rw [e1, e2, e3]
  exact ⟨by rw [h1, Real.sq_sqrt (by positivity)], rfl, h1⟩

example := kviz_visina (a := 8) (b := 2) (h := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num [skal])

/-- Preveri se: sredine 1 in 9 (√41 na dve decimalki), vrstni red za vsaka pozitivna števila.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-1-9
besedilo: »$H = 1{,}8$, $G = 3$, $A = 5$, $K = \sqrt{41} \approx 6{,}40$. Vrstni red $H \le G \le A \le K$ velja za vsaka pozitivna števila.« -/
theorem kviz_1_9 : H 1 9 = 1.8 ∧ G 1 9 = 3 ∧ A 1 9 = 5 ∧ K 1 9 = √41 ∧ |√(41 : ℝ) - 6.40| < 0.005 ∧
    ∀ a b : ℝ, 0 < a → 0 < b → H a b ≤ G a b ∧ G a b ≤ A a b ∧ A a b ≤ K a b := by
  have h2 : √(41 : ℝ) ^ 2 = 41 := Real.sq_sqrt (by norm_num)
  have h0 := Real.sqrt_nonneg (41 : ℝ)
  refine ⟨by norm_num [H], by norm_num [G, koreni.2.2.1], by norm_num [A], by norm_num [K], ?_, vrstni_red_stalen⟩
  rw [abs_lt]
  constructor <;> nlinarith

example := kviz_1_9.2.2.2.2.2 1 9 (by norm_num) (by norm_num)

/-- Preveri se: enaka vsota 10, različna produkta.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-ni-stalen
besedilo: »Stalna vsota ne pomeni stalnega produkta: $1 \cdot 9 = 9$, $3 \cdot 7 = 21$.« -/
theorem kviz_ni_stalen : (1 : ℝ) + 9 = 3 + 7 ∧ (1 : ℝ) * 9 = 9 ∧ (3 : ℝ) * 7 = 21 ∧ (1 : ℝ) * 9 ≠ 3 * 7 := by
  norm_num

/-- Preveri se: pri a + b = 10 je √(ab) ≤ 5, enakost natanko pri a = b, in ab ≤ 25.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-vsota-10
besedilo: »Pri stalni $A = 5$ je $G = \sqrt{ab} \le 5$, z enakostjo pri $a = b$. Zato je $ab \le 25$.« -/
theorem kviz_vsota_10 {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h : A a b = 5) :
    G a b ≤ 5 ∧ (G a b = 5 ↔ a = b) ∧ a * b ≤ 25 := by
  have v := veriga ha hb
  obtain ⟨g0, g2⟩ := G_lastnosti ha hb
  rw [h] at v
  exact ⟨v.1.2.1, v.2.2.1, by nlinarith [v.1.2.1]⟩

example := kviz_vsota_10 (a := 1) (b := 9) (by norm_num) (by norm_num) (by norm_num [A])

/-- Preveri se: √(4x · 25/x) = 10; AM-GM ima faktor 2.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-faktor
besedilo: »Izračunal si le $\sqrt{4x \cdot \frac{25}{x}} = 10$. AM-GM da $u + w \ge 2\sqrt{uw}$, manjka faktor $2$.« -/
theorem kviz_faktor {x : ℝ} (hx : 0 < x) : √(4 * x * (25 / x)) = 10 ∧
    ∀ u w : ℝ, 0 < u → 0 < w → u + w ≥ 2 * √(u * w) := by
  refine ⟨?_, fun u w hu hw => (amgm_dva hu hw).1⟩
  rw [show 4 * x * (25 / x) = 100 by field_simp; norm_num, koreni.2.2.2.2]

example := (kviz_faktor (x := 1) one_pos).2 1 1 one_pos one_pos

/-- Preveri se: pri x = 1 je vrednost 29; enakost 4x = 25/x velja (x > 0) natanko pri x = 2,5.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-29
besedilo: »Vstavil si $x = 1$. Najmanjšo vrednost da enakost $4x = \frac{25}{x}$, torej $x = 2{,}5$.« -/
theorem kviz_29 {x : ℝ} (hx : 0 < x) : (4 : ℝ) * 1 + 25 / 1 = 29 ∧ (4 * x = 25 / x ↔ x = 2.5) ∧
    (∀ y : ℝ, 0 < y → 4 * (2.5 : ℝ) + 25 / 2.5 ≤ 4 * y + 25 / y) := by
  refine ⟨by norm_num, ?_, fun y hy => ?_⟩
  · rw [eq_div_iff hx.ne']
    constructor
    · intro h; nlinarith
    · rintro rfl; norm_num
  · have h := (amgm_dva (u := 4 * y) (w := 25 / y) (by positivity) (by positivity)).1
    rw [(kviz_faktor hy).1] at h
    norm_num at h ⊢
    linarith

example := kviz_29 (x := 2.5) (by norm_num)

/-- Preveri se: produkt členov je 100, vsota vsaj 20, enakost natanko pri x = 2,5.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-20
besedilo: »Produkt členov je $100$, zato $4x + \frac{25}{x} \ge 2\sqrt{100} = 20$. Enakost pri $4x = \frac{25}{x}$, to je $x = 2{,}5$.« -/
theorem kviz_20 {x : ℝ} (hx : 0 < x) :
    4 * x * (25 / x) = 100 ∧ 4 * x + 25 / x ≥ 2 * √100 ∧ 2 * √(100 : ℝ) = 20 ∧
      (4 * x + 25 / x = 20 ↔ 4 * x = 25 / x) ∧ (4 * x = 25 / x ↔ x = 2.5) := by
  have hp : 4 * x * (25 / x) = 100 := by field_simp; norm_num
  have h := amgm_dva (u := 4 * x) (w := 25 / x) (by positivity) (by positivity)
  rw [hp] at h
  have e : 2 * √(100 : ℝ) = 20 := by rw [koreni.2.2.2.2]; norm_num
  exact ⟨hp, h.1, e, by rw [← e]; exact h.2, (kviz_29 hx).2.1⟩

example := kviz_20 (x := 2.5) (by norm_num)

/-- Preveri se: √(200 · 800) = 400, obakrat podvojitev.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-kitara
besedilo: »$\sqrt{200 \cdot 800} = 400« -/
theorem kviz_kitara : √((200 : ℝ) * 800) = 400 ∧ (400 : ℝ) = 2 * 200 ∧ (800 : ℝ) = 2 * 400 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [show (200 : ℝ) * 800 = 400 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Preveri se: harmonična sredina 200 in 800 je 320, aritmetična 500; 320 je bliže spodnjemu tonu tudi po razmerju.
trditev: MAT-TEK-SS/neenakosti-med-sredinami#kviz-320
besedilo: »To je harmonična sredina $\frac{2 \cdot 200 \cdot 800}{1000}$. Ta da ton, ki je bliže spodnjemu.« -/
theorem kviz_320 : H 200 800 = 2 * 200 * 800 / 1000 ∧ H 200 800 = 320 ∧ A 200 800 = 500 ∧
    (320 : ℝ) / 200 < 800 / 320 := by norm_num [H, A]

end Evklid.Lekcije.MAT_TEK_SS.NeenakostiMedSredinami
