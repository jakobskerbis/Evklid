/-
vir: content/lessons/MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi.md
sha256: 21436b1a4ca04692daf8afd5969585147fcd55de194a404c5c0cbe8eca358464
Model: splošne trditve so za točke v realnem prostoru s skalarnim produktom V (ravnina je poseben primer); računi v
koordinatah so v ℂ, `T x y` je točka (x; y), os x je premica (rob, zrcalo). Daljica XZ je `Wbtw ℝ X Y Z` (Y je na njej).
Zrcaljenje P čez premico v P′: premica je simetrala daljice PP′ (`perpBisector P P'`). Kot 30° z vrhom O = 0 ima kraka v smereh
0 in π/6, točka na smeri φ z razdaljo r od O je `pol r φ`. Pot po kvadru čez rob dolžine k je v razgrnitvi lomljenka, ki rob
prečka v oddaljenosti t od njegovega krajišča. Enote (km, m, milijoni km) so izpuščene, koti so v radianih.
Ni v Leanu: zgodbe (Heron, teleskopi, rover kot opis), risbe in simulacije; da pot po površju kvadra, ki prečka več
robov, ni krajša (dokazan je minimum za vsako od treh razgrnitev in primerjava); razgrnitev valja in stožca;
nasveti in ponujeni odgovori kvizov.
-/
module

public import Mathlib
public import Evklid.Generatorji.Obrazci3

public section

namespace Evklid.Lekcije.MAT_TEK_SS.GeometrijskeNeenakostiInEkstremi

open EuclideanGeometry
open scoped InnerProductSpace

/-! ## Pomožno -/

/-- Točka (x; y) v ravnini ℂ. -/
def T (x y : ℝ) : ℂ := ⟨x, y⟩

/-- Pomožno: razdalja v koordinatah.
pomozno -/
theorem dT (x y u v : ℝ) : dist (T x y) (T u v) = √((x - u) ^ 2 + (y - v) ^ 2) := Complex.dist_eq_re_im _ _

/-- Pomožno: približek korena.
pomozno -/
theorem pribl (n d e : ℝ) (h1 : (d - e) ^ 2 < n) (h2 : 0 < d + e) (h3 : n < (d + e) ^ 2) : |√n - d| < e := by
  have a1 : d - e < √n := Real.lt_sqrt_of_sq_lt h1
  have a2 : √n < d + e := (Real.sqrt_lt' h2).2 h3
  rw [abs_lt]; constructor <;> linarith

/-- Pomožno: zrcaljenje čez os x ohrani razdaljo do točk na osi.
pomozno -/
theorem zrcalo (p a x : ℝ) : dist (T p a) (T x 0) = dist (T p (-a)) (T x 0) := by
  rw [dT, dT]; congr 1; ring

/-- Pomožno: točka na premici skozi (a; b) in (c; d) v koordinatah.
pomozno -/
theorem lmT (a b c d r : ℝ) : AffineMap.lineMap (T a b) (T c d) r = T (a + r * (c - a)) (b + r * (d - b)) := by
  apply Complex.ext <;> simp [AffineMap.lineMap_apply, T] <;> ring

/-- Pomožno: najkrajša pot z zrcaljenjem: A(p; a) in B(q; b) nad osjo x, P(x; 0): |AP| + |PB| ≥ √((q−p)² + (a+b)²), enakost natanko pri
x = p + (q − p)·a/(a + b).
pomozno -/
theorem heron (p q a b x : ℝ) (ha : 0 < a) (hb : 0 < b) :
    √((q - p) ^ 2 + (a + b) ^ 2) ≤ dist (T p a) (T x 0) + dist (T x 0) (T q b) ∧
      (dist (T p a) (T x 0) + dist (T x 0) (T q b) = √((q - p) ^ 2 + (a + b) ^ 2) ↔ x = p + (q - p) * a / (a + b)) := by
  have hab : a + b ≠ 0 := by positivity
  have h : √((q - p) ^ 2 + (a + b) ^ 2) = dist (T p (-a)) (T q b) := by rw [dT]; congr 1; ring
  rw [zrcalo, h]
  refine ⟨dist_triangle _ _ _, ?_⟩
  rw [dist_add_dist_eq_iff]
  constructor
  · rintro ⟨r, -, hr⟩
    have h1 := congrArg Complex.re hr
    have h2 := congrArg Complex.im hr
    simp [AffineMap.lineMap_apply, T] at h1 h2
    have h3 : r = a / (a + b) := by rw [eq_div_iff hab]; linarith
    rw [← h1, h3]; ring
  · rintro rfl
    refine ⟨a / (a + b), ⟨by positivity, by rw [div_le_one (by positivity)]; linarith⟩, ?_⟩
    rw [lmT]
    refine congrArg₂ T ?_ ?_
    · ring
    · field_simp; ring

/-- Pomožno: daljica od A′(p; −a) do B(q; b) seka os x v natanko eni točki.
pomozno -/
theorem presecisce_obstaja (p q a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    ∃! x : ℝ, T x 0 ∈ segment ℝ (T p (-a)) (T q b) := by
  have k2 : ∀ x : ℝ, dist (T p a) (T x 0) + dist (T x 0) (T q b) = dist (T p (-a)) (T q b) ↔
      T x 0 ∈ segment ℝ (T p (-a)) (T q b) := fun x => by
    rw [zrcalo, mem_segment_iff_wbtw, dist_add_dist_eq_iff]
  have hd : dist (T p (-a)) (T q b) = √((q - p) ^ 2 + (a + b) ^ 2) := by
    rw [dT]; congr 1; ring
  refine ⟨p + (q - p) * a / (a + b), (k2 _).1 (by rw [hd]; exact (heron p q a b _ ha hb).2.2 rfl), fun y hy => ?_⟩
  have h := (k2 y).2 hy
  rw [hd] at h
  exact (heron p q a b y ha hb).2.1 h

/-! ## Zakaj se tega učimo -/

/-- Uvod: Sonce, Zemlja, Mars z razdaljama 150 in 228: razdalja Zemlja–Mars je med 78 in 378, zato ne 400 in ne 50.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#zemlja-mars
besedilo: »Razdalja Zemlja–Mars zato ne more biti večja od $150 + 228 = 378$ milijonov km in ne manjša od $228 - 150 = 78$ milijonov km. Nobena od obeh razdalj torej ni mogoča.« -/
theorem zemlja_mars {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (S Z M : V) (h1 : dist S Z = 150)
    (h2 : dist S M = 228) : dist Z M ≤ 150 + 228 ∧ (150 + 228 : ℝ) = 378 ∧ 228 - 150 ≤ dist Z M ∧
      (228 - 150 : ℝ) = 78 ∧ dist Z M ≠ 400 ∧ dist Z M ≠ 50 := by
  have a1 := dist_triangle Z S M
  have a2 := dist_triangle S Z M
  rw [dist_comm Z S] at a1
  exact ⟨by linarith, by norm_num, by linarith, by norm_num, fun h => by linarith, fun h => by linarith⟩

example := zemlja_mars (0 : ℝ) 150 228 (by norm_num) (by norm_num)

/-! ## Razlaga 1: poskus z roverjem -/

/-- Razlaga 1, tabela pri x = 2.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#tabela-dva
besedilo: »| $2$ | $3{,}61$ | $7{,}81$ | $11{,}42$ |« -/
theorem tabela_dva : |dist (T 0 3) (T 2 0) - 3.61| < 0.005 ∧ |dist (T 2 0) (T 8 5) - 7.81| < 0.005 ∧
    |dist (T 0 3) (T 2 0) + dist (T 2 0) (T 8 5) - 11.42| < 0.005 := by
  rw [dT, dT]; norm_num
  have h1 := abs_lt.1 (pribl 13 3.6055 0.0001 (by norm_num) (by norm_num) (by norm_num))
  have h2 := abs_lt.1 (pribl 61 7.8102 0.0001 (by norm_num) (by norm_num) (by norm_num))
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith

/-- Razlaga 1, tabela pri x = 3.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#tabela-tri
besedilo: »| $3$ | $4{,}24$ | $7{,}07$ | $11{,}31$ |« -/
theorem tabela_tri : |dist (T 0 3) (T 3 0) - 4.24| < 0.005 ∧ |dist (T 3 0) (T 8 5) - 7.07| < 0.005 ∧
    |dist (T 0 3) (T 3 0) + dist (T 3 0) (T 8 5) - 11.31| < 0.005 := by
  rw [dT, dT, show ((0 : ℝ) - 3) ^ 2 + (3 - 0) ^ 2 = 18 by norm_num, show ((3 : ℝ) - 8) ^ 2 + (0 - 5) ^ 2 = 50 by norm_num]
  have h1 := abs_lt.1 (pribl 18 4.2426 0.0001 (by norm_num) (by norm_num) (by norm_num))
  have h2 := abs_lt.1 (pribl 50 7.0711 0.0001 (by norm_num) (by norm_num) (by norm_num))
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith

/-- Razlaga 1, tabela pri x = 4.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#tabela-stiri
besedilo: »| $4$ | $5{,}00$ | $6{,}40$ | $11{,}40$ |« -/
theorem tabela_stiri : dist (T 0 3) (T 4 0) = 5 ∧ |dist (T 4 0) (T 8 5) - 6.40| < 0.005 ∧
    |dist (T 0 3) (T 4 0) + dist (T 4 0) (T 8 5) - 11.40| < 0.005 := by
  have h0 : dist (T 0 3) (T 4 0) = 5 := by
    rw [dT, show ((0 : ℝ) - 4) ^ 2 + (3 - 0) ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [h0, dT, show ((4 : ℝ) - 8) ^ 2 + (0 - 5) ^ 2 = 41 by norm_num]
  have h2 := abs_lt.1 (pribl 41 6.4031 0.0001 (by norm_num) (by norm_num) (by norm_num))
  refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith

/-- Razlaga 1, tabela pri x = 5.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#tabela-pet
besedilo: »| $5$ | $5{,}83$ | $5{,}83$ | $11{,}66$ |« -/
theorem tabela_pet : |dist (T 0 3) (T 5 0) - 5.83| < 0.005 ∧ |dist (T 5 0) (T 8 5) - 5.83| < 0.005 ∧
    |dist (T 0 3) (T 5 0) + dist (T 5 0) (T 8 5) - 11.66| < 0.005 := by
  rw [dT, dT, show ((0 : ℝ) - 5) ^ 2 + (3 - 0) ^ 2 = 34 by norm_num, show ((5 : ℝ) - 8) ^ 2 + (0 - 5) ^ 2 = 34 by norm_num]
  have h1 := abs_lt.1 (pribl 34 5.8310 0.0001 (by norm_num) (by norm_num) (by norm_num))
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith

/-- Pomožno: kot 45° med smerjo (d; ±d) in osjo x.
pomozno -/
theorem kot45 (x y s d e : ℝ) (hd : 0 < d) (hs : s ^ 2 = 1) (he : e ^ 2 = 1) :
    ∠ (T (x + e * d) (y + s * d)) (T x y) (T (x + e * d) y) = Real.pi / 4 := by
  have h1 : T (x + e * d) (y + s * d) -ᵥ T x y = T (e * d) (s * d) := by
    apply Complex.ext <;> simp [T]
  have h2 : T (x + e * d) y -ᵥ T x y = T (e * d) 0 := by
    apply Complex.ext <;> simp [T]
  have n1 : ‖T (e * d) (s * d)‖ = √2 * d := by
    have := dT (e * d) (s * d) 0 0
    rw [show T 0 0 = 0 from rfl, dist_zero_right] at this
    rw [this, show (e * d - 0) ^ 2 + (s * d - 0) ^ 2 = 2 * d ^ 2 by linear_combination d ^ 2 * hs + d ^ 2 * he,
      Real.sqrt_mul (by norm_num), Real.sqrt_sq hd.le]
  have n2 : ‖T (e * d) 0‖ = d := by
    have := dT (e * d) 0 0 0
    rw [show T 0 0 = 0 from rfl, dist_zero_right] at this
    rw [this, show (e * d - 0) ^ 2 + ((0 : ℝ) - 0) ^ 2 = d ^ 2 by linear_combination d ^ 2 * he, Real.sqrt_sq hd.le]
  have i : ⟪T (e * d) (s * d), T (e * d) 0⟫_ℝ = d ^ 2 := by
    simp [Complex.inner, T]; linear_combination d ^ 2 * he
  rw [EuclideanGeometry.angle, h1, h2, InnerProductGeometry.angle, n1, n2, i]
  have h3 : (0 : ℝ) < √2 := by positivity
  have h4 : √(2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  rw [show d ^ 2 / (√2 * d * d) = √2 / 2 by field_simp; linarith, ← Real.cos_pi_div_four]
  exact Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])

/-- Razlaga 1: pri x = 3 je pot krajša kot pri 2, 4 in 5 (in kot pri vsakem drugem x); oba odseka oklepata z robom 45°.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#najkrajsa-pri-tri
besedilo: »Med preizkušenimi je najkrajša pot pri $x = 3$. Opazi še nekaj: tam oba odseka oklepata z robom kot $45^\circ$.« -/
theorem najkrajsa_pri_tri :
    (∀ x : ℝ, x ≠ 3 → dist (T 0 3) (T 3 0) + dist (T 3 0) (T 8 5) < dist (T 0 3) (T x 0) + dist (T x 0) (T 8 5)) ∧
    ∠ (T 0 3) (T 3 0) (T 0 0) = Real.pi / 4 ∧ ∠ (T 8 5) (T 3 0) (T 8 0) = Real.pi / 4 := by
  have h3 := (heron 0 8 3 5 3 (by norm_num) (by norm_num)).2.2 (by norm_num)
  refine ⟨fun x hx => ?_, ?_, ?_⟩
  · have h := heron 0 8 3 5 x (by norm_num) (by norm_num)
    rw [h3]
    refine lt_of_le_of_ne h.1 fun he => hx ?_
    rw [h.2.1 he.symm]; norm_num
  · have := kot45 3 0 1 3 (-1) (by norm_num) (by norm_num) (by norm_num)
    norm_num at this; exact this
  · have := kot45 3 0 1 5 1 (by norm_num) (by norm_num) (by norm_num)
    norm_num at this; exact this

example := najkrajsa_pri_tri.1 2 (by norm_num)

/-- Razlaga 1, premisli: A(0; 5), B(8; 3): najkrajša pot je natanko pri x = 5, to je 3 od nožišča B; 5 : 3 je razmerje oddaljenosti.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#zrcalna-naloga
besedilo: »Pri $x = 5$. Naloga je zrcalna slika prvotne (zamenjamo vlogi $A$ in $B$), zato je $P$ tokrat $3$ km od nožišča točke $B$.« -/
theorem zrcalna_naloga : (∀ x : ℝ, dist (T 0 5) (T 5 0) + dist (T 5 0) (T 8 3) ≤ dist (T 0 5) (T x 0) + dist (T x 0) (T 8 3)) ∧
    (∀ x : ℝ, dist (T 0 5) (T x 0) + dist (T x 0) (T 8 3) = dist (T 0 5) (T 5 0) + dist (T 5 0) (T 8 3) ↔ x = 5) ∧
    (8 - 5 : ℝ) = 3 ∧ ∀ x : ℝ, dist (T 0 5) (T x 0) + dist (T x 0) (T 8 3) =
      dist (T 0 3) (T (8 - x) 0) + dist (T (8 - x) 0) (T 8 5) := by
  have h5 := (heron 0 8 5 3 5 (by norm_num) (by norm_num)).2.2 (by norm_num)
  refine ⟨fun x => ?_, fun x => ?_, by norm_num, fun x => ?_⟩
  · rw [h5]; exact (heron 0 8 5 3 x (by norm_num) (by norm_num)).1
  · rw [h5, (heron 0 8 5 3 x (by norm_num) (by norm_num)).2]; norm_num
  · rw [dT, dT, dT, dT, add_comm]; congr 2 <;> ring

/-! ## Razlaga 2: trikotniška neenakost -/

section Splosno

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Razlaga 2: |XZ| ≤ |XY| + |YZ| za poljubne točke.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#trikotniska
besedilo: »$$|XZ| \le |XY| + |YZ|$$« -/
theorem trikotniska {U : Type*} [PseudoMetricSpace U] (X Y Z : U) : dist X Z ≤ dist X Y + dist Y Z := dist_triangle X Y Z

/-- Razlaga 2: enakost natanko tedaj, ko je Y na daljici XZ.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#enakost
besedilo: »Enakost velja natanko tedaj, ko $Y$ leži na daljici $XZ$.« -/
theorem enakost (X Y Z : V) : dist X Z = dist X Y + dist Y Z ↔ Y ∈ segment ℝ X Z := by
  rw [mem_segment_iff_wbtw, ← dist_add_dist_eq_iff, eq_comm]

/-- Razlaga 2: lomljenka X₀X₁…Xₙ je vsaj tako dolga kot daljica X₀Xₙ.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#lomljenka
besedilo: »vsaka lomljena črta med dvema točkama vsaj tako dolga kot daljica med njima.« -/
theorem lomljenka {U : Type*} [PseudoMetricSpace U] (X : ℕ → U) (n : ℕ) : dist (X 0) (X n) ≤ ∑ i ∈ Finset.range n, dist (X i) (X (i + 1)) :=
  dist_le_range_sum_dist X n

/-- Razlaga 2: v trikotniku (oglišča niso na eni premici) je |b − c| < a < b + c.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#stranice
besedilo: »$$|b - c| < a < b + c$$« -/
theorem stranice (A B C : V) (a b c : ℝ) (h : ¬Collinear ℝ {A, B, C}) (ha : dist B C = a) (hb : dist C A = b)
    (hc : dist A B = c) : |b - c| < a ∧ a < b + c := by
  have := Evklid.Generatorji.Obrazci3.trikotniska B C A (by rwa [Set.pair_comm C A, Set.insert_comm] )
  rw [ha, hb, hc] at this
  exact this

/-- Pomožno: točke 0, 1, i niso kolinearne.
pomozno -/
theorem nekolinearne : ¬Collinear ℝ {(0 : ℂ), 1, Complex.I} := by
  rw [collinear_iff_of_mem (p₀ := (0 : ℂ)) (by simp)]
  rintro ⟨v, h⟩
  obtain ⟨r, hr⟩ := h 1 (by simp)
  obtain ⟨s, hs⟩ := h Complex.I (by simp)
  have a1 := congrArg Complex.re hr
  have a2 := congrArg Complex.im hr
  have b1 := congrArg Complex.re hs
  have b2 := congrArg Complex.im hs
  simp at a1 a2 b1 b2
  rcases a2 with h | h
  · rw [h] at a1; simp at a1
  · rw [h] at b2; simp at b2

example := stranice (0 : ℂ) 1 Complex.I _ _ _ nekolinearne rfl rfl rfl

/-- Razlaga 2: za tri pozitivna števila zadošča preveriti, da je največje (a) manjše od vsote drugih dveh.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#najvecje
besedilo: »Da so tri števila stranice trikotnika, zadošča preveriti, da je največje manjše od vsote drugih dveh.« -/
theorem najvecje (a b c : ℝ) (hb : 0 < b) (hc : 0 < c) (hba : b ≤ a) (hca : c ≤ a) :
    (∃ A B C : ℂ, ¬Collinear ℝ {A, B, C} ∧ dist A B = a ∧ dist B C = b ∧ dist C A = c) ↔ a < b + c :=
  Evklid.Generatorji.Obrazci3.trikotnik_najdaljsa b c a hb hc hba hca

example := najvecje 13 5 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 3: zrcaljenje čez premico -/

end Splosno

/-- Razlaga 3: A′(0; −3) je zrcalna slika A(0; 3); os x je simetrala daljice AA′, zato |AP| = |A′P| za vsak P na njej.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#zrcalna-slika
besedilo: »Zrcalimo $A$ čez rob in dobimo $A'(0; -3)$. Za vsako točko $P$ na robu je $|AP| = |A'P|$, saj je rob simetrala daljice $AA'$.« -/
theorem zrcalna_slika : (∀ P : ℂ, P ∈ AffineSubspace.perpBisector (T 0 3) (T 0 (-3)) ↔ P.im = 0) ∧
    ∀ x : ℝ, dist (T 0 3) (T x 0) = dist (T 0 (-3)) (T x 0) := by
  refine ⟨fun P => ?_, fun x => zrcalo 0 3 x⟩
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq, show P = T P.re P.im from rfl, dT, dT,
    Real.sqrt_inj (by positivity) (by positivity)]
  simp only [T]
  constructor <;> intro h
  · linarith
  · rw [h]; ring

section Splosno2

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Razlaga 3: če je premica s P simetrala daljice AA′, je |AP| + |PB| = |A′P| + |PB| ≥ |A′B|.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#heronova-ocena
besedilo: »$$|AP| + |PB| = |A'P| + |PB| \ge |A'B|$$« -/
theorem heronova_ocena (A A' B P : V) (h : P ∈ AffineSubspace.perpBisector A A') :
    dist A P + dist P B = dist A' P + dist P B ∧ dist A' B ≤ dist A' P + dist P B := by
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq] at h
  exact ⟨by rw [dist_comm A, h, dist_comm P A'], dist_triangle _ _ _⟩

example := heronova_ocena (T 0 3) (T 0 (-3)) (T 8 5) (T 1 0) ((zrcalna_slika.1 _).2 rfl)

end Splosno2

/-- Razlaga 3: |A′B| = √128 ≈ 11,31; enakost natanko, ko je P na daljici A′B; premica A′B je y = x − 3, rob seka pri x = 3.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#ravna-pot
besedilo: »Desna stran je ena sama daljica: $|A'B| = \sqrt{8^2 + 8^2} = \sqrt{128} \approx 11{,}31$ km. Enakost velja, ko $P$ leži na daljici $A'B$. Premica $A'B$ je $y = x - 3$, rob seka pri $x = 3$.« -/
theorem ravna_pot : dist (T 0 (-3)) (T 8 5) = √(8 ^ 2 + 8 ^ 2) ∧ √((8 : ℝ) ^ 2 + 8 ^ 2) = √128 ∧ |√(128 : ℝ) - 11.31| < 0.005 ∧
    (∀ P : ℂ, dist (T 0 (-3)) P + dist P (T 8 5) = dist (T 0 (-3)) (T 8 5) ↔ P ∈ segment ℝ (T 0 (-3)) (T 8 5)) ∧
    (∀ x y : ℝ, (∃ r : ℝ, T x y = AffineMap.lineMap (T 0 (-3)) (T 8 5) r) ↔ y = x - 3) ∧
    ∀ x y : ℝ, y = x - 3 ∧ y = 0 ↔ x = 3 ∧ y = 0 := by
  refine ⟨by rw [dT]; norm_num, by norm_num, pribl _ _ _ (by norm_num) (by norm_num) (by norm_num), fun P => ?_,
    fun x y => ⟨?_, ?_⟩, fun x y => ⟨?_, ?_⟩⟩
  · rw [mem_segment_iff_wbtw, dist_add_dist_eq_iff]
  · rintro ⟨r, hr⟩
    have h1 := congrArg Complex.re hr
    have h2 := congrArg Complex.im hr
    simp [AffineMap.lineMap_apply, T] at h1 h2
    linarith
  · rintro rfl
    refine ⟨x / 8, ?_⟩
    apply Complex.ext <;> simp [AffineMap.lineMap_apply, T]
    ring
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, h2⟩

/-- Razlaga 3, odbojni zakon splošno: A(p; a) in B(q; b) nad osjo x; če je pot čez P(x; 0) najkrajša, sta kota odsekov z osjo
enaka (PA z negativno smerjo osi, PB s pozitivno).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#odbojni-zakon
besedilo: »Ker zrcaljenje ohranja kote, sta kota z robom pri najkrajši poti enaka: to je **odbojni zakon**.« -/
theorem odbojni_zakon (p q a b x : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h : ∀ z : ℝ, dist (T p a) (T x 0) + dist (T x 0) (T q b) ≤ dist (T p a) (T z 0) + dist (T z 0) (T q b)) :
    ∠ (T p a) (T x 0) (T (x - 1) 0) = ∠ (T q b) (T x 0) (T (x + 1) 0) := by
  have hab : a + b ≠ 0 := by positivity
  have hx : x = p + (q - p) * a / (a + b) := by
    have h0 := (heron p q a b x ha hb)
    refine h0.2.1 (le_antisymm ?_ h0.1)
    rw [← (heron p q a b (p + (q - p) * a / (a + b)) ha hb).2.2 rfl]
    exact h _
  have e : (q - x) = (b / a) * (x - p) := by rw [hx]; field_simp; ring
  have h1 : T q b - T x 0 = (b / a) • (T (x - p) a) := by
    apply Complex.ext
    · simp [T]; linarith
    · simp [T]; field_simp
  have h2 : T p a - T x 0 = T (-(x - p)) a := by apply Complex.ext <;> simp [T]
  have h3 : T (x - 1) 0 - T x 0 = T (-1) 0 := by apply Complex.ext <;> simp [T]
  have h4 : T (x + 1) 0 - T x 0 = T 1 0 := by apply Complex.ext <;> simp [T]
  have n : ∀ u v : ℝ, ‖T u v‖ = √(u ^ 2 + v ^ 2) := by
    intro u v
    have := dT u v 0 0
    rw [show T 0 0 = 0 from rfl, dist_zero_right] at this
    rw [this]; congr 1; ring
  rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, h1, h2, h3, h4,
    InnerProductGeometry.angle_smul_left_of_pos _ _ (by positivity), InnerProductGeometry.angle, InnerProductGeometry.angle,
    n, n, n, n]
  congr 1
  simp [Complex.inner, T]
  rw [show (p - x) ^ 2 = (x - p) ^ 2 by ring]

example := odbojni_zakon 0 8 3 5 3 (by norm_num) (by norm_num) (fun z => by
  have h := fun x => heron 0 8 3 5 x (by norm_num) (by norm_num)
  rw [(h 3).2.2 (by norm_num)]; exact (h z).1)

section Splosno3

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Pomožno: če P leži na daljici AB, je pot |AB| in nobena druga točka Q ni boljša.
pomozno -/
theorem na_daljici (A B P : V) (h : P ∈ segment ℝ A B) :
    dist A P + dist P B = dist A B ∧ ∀ Q, dist A P + dist P B ≤ dist A Q + dist Q B := by
  have h1 : dist A P + dist P B = dist A B := dist_add_dist_eq_iff.2 (mem_segment_iff_wbtw.1 h)
  exact ⟨h1, fun Q => h1 ▸ dist_triangle A Q B⟩

example := na_daljici (0 : ℝ) 2 1 (by rw [segment_eq_Icc (by norm_num)]; constructor <;> norm_num)

/-- Razlaga 3, premisli: A(p; a) nad osjo x, B(q; b) pod njo: daljica AB seka os v natanko eni točki P, pot čez P meri |AB|, pot
čez nobeno drugo točko osi ni krajša, enako dolga pa je le čez P.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#nasprotni-strani
besedilo: »Daljica $AB$ že seka premico, zato je najboljša točka $P$ kar njuno presečišče in najkrajša pot je $|AB|$.« -/
theorem nasprotni_strani (p q a b : ℝ) (ha : 0 < a) (hb : b < 0) :
    ∃! x : ℝ, T x 0 ∈ segment ℝ (T p a) (T q b) ∧
      dist (T p a) (T x 0) + dist (T x 0) (T q b) = dist (T p a) (T q b) ∧
      ∀ z : ℝ, dist (T p a) (T q b) ≤ dist (T p a) (T z 0) + dist (T z 0) (T q b) ∧
        (dist (T p a) (T z 0) + dist (T z 0) (T q b) = dist (T p a) (T q b) → z = x) := by
  have h := presecisce_obstaja q p (-b) a (by linarith) ha
  rw [neg_neg, segment_symm] at h
  obtain ⟨x, hx, hu⟩ := h
  refine ⟨x, ⟨hx, (na_daljici _ _ _ hx).1, fun z => ⟨dist_triangle _ _ _, fun hz => hu z ?_⟩⟩, fun y hy => hu y hy.1⟩
  exact mem_segment_iff_wbtw.2 (dist_add_dist_eq_iff.1 hz)

example := nasprotni_strani 0 8 3 (-5) (by norm_num) (by norm_num)

/-! ## Razlaga 4: zrcaljenje čez točko -/

/-- Razlaga 4: D je zrcalna slika A čez razpolovišče M_a stranice BC. Diagonali se razpolavljata, ABDC je paralelogram
(D − B = C − A), |BD| = |AC|, |AD| = 2|AM_a|.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#paralelogram
besedilo: »Diagonali $AD$ in $BC$ štirikotnika $ABDC$ se razpolavljata v $M_a$, zato je $ABDC$ paralelogram in $|BD| = |AC| = b$ in $|AD| = 2t_a$.« -/
theorem paralelogram (A B C D : V) (h : midpoint ℝ A D = midpoint ℝ B C) :
    D - B = C - A ∧ dist B D = dist A C ∧ dist A D = 2 * dist A (midpoint ℝ B C) := by
  have hD : D = B + C - A := by
    rw [midpoint_eq_smul_add, midpoint_eq_smul_add] at h
    have := smul_right_injective V (invertibleInvOf.ne_zero (a := (⅟2 : ℝ))) h
    rw [eq_sub_iff_add_eq, add_comm]; exact this
  have h1 : D - B = C - A := by rw [hD]; abel
  refine ⟨h1, by rw [dist_comm, dist_eq_norm, h1, dist_comm, dist_eq_norm], ?_⟩
  rw [← h, dist_left_midpoint, Real.norm_ofNat]; ring

example := paralelogram (0 : ℂ) 1 Complex.I (1 + Complex.I) (by rw [midpoint_eq_smul_add, midpoint_eq_smul_add, zero_add])

/-- Pomožno: v neizrojenem trikotniku je dvojna težiščnica krajša od vsote stranic.
pomozno -/
theorem dvojna (A B C : V) (h : ¬Collinear ℝ {A, B, C}) : 2 * dist A (midpoint ℝ B C) < dist C A + dist A B := by
  have hm : midpoint ℝ A (B + C - A) = midpoint ℝ B C := by
    rw [midpoint_eq_smul_add, midpoint_eq_smul_add]; congr 1; abel
  obtain ⟨-, h2, h3⟩ := paralelogram A B C (B + C - A) hm
  rw [← h3, dist_comm C A, ← h2, add_comm (dist B _)]
  refine lt_of_le_of_ne (dist_triangle _ _ _) fun he => h ?_
  obtain ⟨r, -, hr⟩ := dist_add_dist_eq_iff.1 he.symm
  simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add] at hr
  have hr' : r • (C - A) = (1 - r) • (B - A) := by
    have : r • (B + C - A - A) + A - B = 0 := by rw [hr, sub_self]
    rw [← sub_eq_zero, ← this]; module
  by_cases h0 : r = 0
  · have : B = A := by rw [← hr, h0, zero_smul, zero_add]
    rw [this, Set.insert_eq_of_mem (Set.mem_insert _ _)]
    exact collinear_pair ℝ _ _
  · rw [collinear_iff_of_mem (p₀ := A) (by simp)]
    refine ⟨B - A, ?_⟩
    rintro p (rfl | rfl | rfl)
    · exact ⟨0, by simp⟩
    · exact ⟨1, by simp⟩
    · refine ⟨r⁻¹ * (1 - r), ?_⟩
      rw [mul_smul, ← hr', smul_smul, inv_mul_cancel₀ h0, one_smul]; simp

/-- Razlaga 4: 2t_a < b + c za trikotnik ABC.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#teziscnica
besedilo: »$$2\,t_a < b + c$$« -/
theorem teziscnica (A B C : V) (ta b c : ℝ) (h : ¬Collinear ℝ {A, B, C}) (ht : dist A (midpoint ℝ B C) = ta)
    (hb : dist C A = b) (hc : dist A B = c) : 2 * ta < b + c := by
  subst ht hb hc
  exact dvojna A B C h

example := teziscnica (0 : ℂ) 1 Complex.I _ _ _ nekolinearne rfl rfl rfl

/-- Razlaga 4: pri b = 5 in c = 7 je težiščnica krajša od 6.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#teziscnica-pet-sedem
besedilo: »Pri $b = 5$ in $c = 7$ je torej težiščnica krajša od $6$.« -/
theorem teziscnica_pet_sedem (A B C : V) (h : ¬Collinear ℝ {A, B, C}) (hb : dist C A = 5) (hc : dist A B = 7) :
    dist A (midpoint ℝ B C) < 6 := by
  have := dvojna A B C h
  rw [hb, hc] at this
  linarith

/-- Pomožno: trikotnik 0, 7, 5i.
pomozno -/
theorem nekolinearne_sedem_pet : ¬Collinear ℝ {T 0 0, T 7 0, T 0 5} := by
  rw [collinear_iff_of_mem (p₀ := T 0 0) (by simp)]
  rintro ⟨v, h⟩
  obtain ⟨r, hr⟩ := h (T 7 0) (by simp)
  obtain ⟨s, hs⟩ := h (T 0 5) (by simp)
  have a1 := congrArg Complex.re hr
  have a2 := congrArg Complex.im hr
  have b2 := congrArg Complex.im hs
  simp [T] at a1 a2 b2
  rcases a2 with h | h
  · rw [h] at a1; simp at a1
  · rw [h] at b2; simp at b2

example := teziscnica_pet_sedem (T 0 0) (T 7 0) (T 0 5) nekolinearne_sedem_pet (by rw [dT]; norm_num) (by rw [dT]; norm_num)

/-! ## Razlaga 6: ekstrem iz neenakosti -/

/-- Pomožno: h² + ((a − b)/2)² = ((a + b)/2)² natanko pri h = √(ab); √(ab) ≤ (a + b)/2.
pomozno -/
theorem sredini_racun (a b h : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : 0 ≤ h) :
    (h ^ 2 + ((a - b) / 2) ^ 2 = ((a + b) / 2) ^ 2 ↔ h = √(a * b)) ∧ √(a * b) ≤ (a + b) / 2 := by
  refine ⟨⟨fun e => ?_, ?_⟩, ?_⟩
  · rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by positivity) hh]; linarith
  · rintro rfl
    rw [Real.sq_sqrt (by positivity)]; ring
  · rw [Real.sqrt_le_left (by positivity)]; nlinarith [sq_nonneg (a - b)]

/-- Razlaga 6: premer polkroga od (0; 0) do (a + b; 0) je z delilno točko (a; 0) razdeljen na a in b, središče je ((a + b)/2; 0),
polmer (a + b)/2. Točka (a; h) na pravokotnici je na krožnici natanko pri h = √(ab); tetiva od (a; h) do (a; −h) meri 2h;
polmer je vsaj √(ab).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#sredini
besedilo: »kako iz polkroga sledi $\frac{a + b}{2} \ge \sqrt{ab}$. Premer polkroga razdelimo na dela $a$ in $b$; pravokotnica na premer v delilni točki meri do loka $\sqrt{ab}$ in je polovica tetive. Polmer $\frac{a + b}{2}$ je vedno vsaj tako dolg kot polovica tetive.« -/
theorem sredini (a b h : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : 0 ≤ h) :
    let k : Sphere ℂ := ⟨T ((a + b) / 2) 0, (a + b) / 2⟩
    k.IsDiameter (T 0 0) (T (a + b) 0) ∧ dist (T 0 0) (T a 0) = a ∧ dist (T a 0) (T (a + b) 0) = b ∧
    (T a h ∈ k ↔ h = √(a * b)) ∧ (T a (-h) ∈ k ↔ h = √(a * b)) ∧ dist (T a 0) (T a h) = h ∧
    dist (T a h) (T a (-h)) = 2 * h ∧ √(a * b) ≤ (a + b) / 2 := by
  intro k
  have hab : 0 ≤ (a + b) / 2 := by positivity
  have e : ∀ y : ℝ, y ^ 2 = h ^ 2 → (T a y ∈ k ↔ h = √(a * b)) := fun y hy => by
    rw [mem_sphere, dT, Real.sqrt_eq_iff_mul_self_eq (by positivity) hab, ← (sredini_racun a b h ha hb hh).1]
    constructor <;> intro k <;> linarith
  refine ⟨⟨?_, ?_⟩, ?_, ?_, e h rfl, e (-h) (by ring), ?_, ?_, (sredini_racun a b h ha hb hh).2⟩
  · rw [mem_sphere, dT, show (0 - (a + b) / 2) ^ 2 + ((0 : ℝ) - 0) ^ 2 = ((a + b) / 2) ^ 2 by ring, Real.sqrt_sq hab]
  · rw [midpoint_eq_smul_add]; apply Complex.ext <;> simp [T, k]; ring
  · rw [dT, show (0 - a) ^ 2 + ((0 : ℝ) - 0) ^ 2 = a ^ 2 by ring, Real.sqrt_sq ha]
  · rw [dT, show (a - (a + b)) ^ 2 + ((0 : ℝ) - 0) ^ 2 = b ^ 2 by ring, Real.sqrt_sq hb]
  · rw [dT, show (a - a) ^ 2 + (0 - h) ^ 2 = h ^ 2 by ring, Real.sqrt_sq hh]
  · rw [dT, show (a - a) ^ 2 + (h - -h) ^ 2 = (2 * h) ^ 2 by ring, Real.sqrt_sq (by positivity)]

example := sredini 1 4 2 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, formula: neenakosti za para nasprotnih oglišč in njuna vsota.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kabli-formula
besedilo: »Trikotniška neenakost za vsak par nasprotnih oglišč: $|PA| + |PC| \ge |AC|$ in $|PB| + |PD| \ge |BD|$« -/
theorem kabli_formula {U : Type*} [PseudoMetricSpace U] (A B C D P : U) : dist A C ≤ dist P A + dist P C ∧ dist B D ≤ dist P B + dist P D ∧
    dist A C + dist B D ≤ dist P A + dist P B + dist P C + dist P D := by
  have h1 := dist_triangle A P C
  have h2 := dist_triangle B P D
  rw [dist_comm A P] at h1
  rw [dist_comm B P] at h2
  exact ⟨h1, h2, by linarith⟩

/-- Primer 1, korak 1.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kabli-par
besedilo: »Za vsako točko $P$ je $|PA| + |PC| \ge |AC|$, ker je ovinek čez $P$ vsaj tako dolg kot daljica.« -/
theorem kabli_par {U : Type*} [PseudoMetricSpace U] (A C : U) : ∀ P, dist A C ≤ dist P A + dist P C := fun P => dist_triangle_left A C P

end Splosno3

/-- Primer 1, korak 2: diagonali v A(0; 0), B(7; 0), C(8; 6), D(1; 8).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#diagonali
besedilo: »Diagonali: $|AC| = \sqrt{8^2 + 6^2} = 10$ km in $|BD| = \sqrt{6^2 + 8^2} = 10$ km.« -/
theorem diagonali : dist (T 0 0) (T 8 6) = √(8 ^ 2 + 6 ^ 2) ∧ √((8 : ℝ) ^ 2 + 6 ^ 2) = 10 ∧
    dist (T 7 0) (T 1 8) = √(6 ^ 2 + 8 ^ 2) ∧ √((6 : ℝ) ^ 2 + 8 ^ 2) = 10 := by
  refine ⟨by rw [dT]; norm_num, ?_, by rw [dT]; norm_num, ?_⟩
  · rw [show (8 : ℝ) ^ 2 + 6 ^ 2 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (6 : ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 1, korak 3.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#vsaj-dvajset
besedilo: »Torej je vsota za vsak $P$ vsaj $10 + 10 = 20$ km.« -/
theorem vsaj_dvajset : (∀ P : ℂ, 10 + 10 ≤ dist P (T 0 0) + dist P (T 7 0) + dist P (T 8 6) + dist P (T 1 8)) ∧
    (10 + 10 : ℝ) = 20 := by
  refine ⟨fun P => ?_, by norm_num⟩
  have h := (kabli_formula (T 0 0) (T 7 0) (T 8 6) (T 1 8) P).2.2
  obtain ⟨h1, h2, h3, h4⟩ := diagonali
  rwa [h1, h2, h3, h4] at h

/-- Pomožno: vsota je 20 natanko pri P(4,48; 3,36).
pomozno -/
theorem kabli_enakost (P : ℂ) : dist P (T 0 0) + dist P (T 7 0) + dist P (T 8 6) + dist P (T 1 8) = 20 ↔ P = T 4.48 3.36 := by
  obtain ⟨h1, h2, h3, h4⟩ := diagonali
  have a1 := dist_triangle (T 0 0) P (T 8 6)
  have a2 := dist_triangle (T 7 0) P (T 1 8)
  rw [h1, h2] at a1
  rw [h3, h4] at a2
  have e1 := dist_comm (T 0 0) P
  have e2 := dist_comm (T 7 0) P
  constructor
  · intro h
    have w1 := dist_add_dist_eq_iff.1 (show dist (T 0 0) P + dist P (T 8 6) = dist (T 0 0) (T 8 6) by rw [h1, h2]; linarith)
    have w2 := dist_add_dist_eq_iff.1 (show dist (T 7 0) P + dist P (T 1 8) = dist (T 7 0) (T 1 8) by rw [h3, h4]; linarith)
    obtain ⟨r, -, hr⟩ := w1
    obtain ⟨s, -, hs⟩ := w2
    have b1 := congrArg Complex.re hr
    have b2 := congrArg Complex.im hr
    have c1 := congrArg Complex.re hs
    have c2 := congrArg Complex.im hs
    simp [AffineMap.lineMap_apply, T] at b1 b2 c1 c2
    apply Complex.ext <;> simp only [T] <;> norm_num <;> linarith
  · rintro rfl
    have w1 : Wbtw ℝ (T 0 0) (T 4.48 3.36) (T 8 6) := by
      refine ⟨0.56, by norm_num, ?_⟩
      apply Complex.ext <;> simp [AffineMap.lineMap_apply, T] <;> norm_num
    have w2 : Wbtw ℝ (T 7 0) (T 4.48 3.36) (T 1 8) := by
      refine ⟨0.42, by norm_num, ?_⟩
      apply Complex.ext <;> simp [AffineMap.lineMap_apply, T] <;> norm_num
    have k1 := w1.dist_add_dist
    have k2 := w2.dist_add_dist
    rw [h1, h2] at k1
    rw [h3, h4] at k2
    linarith

/-- Primer 1, korak 4: enakost natanko v presečišču diagonal; premici 3x − 4y = 0 in 4x + 3y = 28 se sekata v (4,48; 3,36).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#presecisce
besedilo: »Enakost velja v obeh neenakostih hkrati, ko $P$ leži na obeh diagonalah, torej v presečišču diagonal. Ker je štirikotnik konveksen, se diagonali sekata. Ležita na premicah $3x - 4y = 0$ in $4x + 3y = 28$, ki se sekata v $P(4{,}48; 3{,}36)$.« -/
theorem presecisce :
    (∀ P : ℂ, dist P (T 0 0) + dist P (T 7 0) + dist P (T 8 6) + dist P (T 1 8) = 20 ↔
      P ∈ segment ℝ (T 0 0) (T 8 6) ∧ P ∈ segment ℝ (T 7 0) (T 1 8)) ∧
    (T 4.48 3.36 ∈ segment ℝ (T 0 0) (T 8 6) ∧ T 4.48 3.36 ∈ segment ℝ (T 7 0) (T 1 8)) ∧
    ((3 * 0 - 4 * 0 : ℝ) = 0 ∧ (3 * 8 - 4 * 6 : ℝ) = 0 ∧ (4 * 7 + 3 * 0 : ℝ) = 28 ∧ (4 * 1 + 3 * 8 : ℝ) = 28) ∧
    ∀ x y : ℝ, 3 * x - 4 * y = 0 ∧ 4 * x + 3 * y = 28 ↔ x = 4.48 ∧ y = 3.36 := by
  obtain ⟨h1, h2, h3, h4⟩ := diagonali
  have key : ∀ P : ℂ, dist P (T 0 0) + dist P (T 7 0) + dist P (T 8 6) + dist P (T 1 8) = 20 ↔
      P ∈ segment ℝ (T 0 0) (T 8 6) ∧ P ∈ segment ℝ (T 7 0) (T 1 8) := by
    intro P
    have a1 := dist_triangle (T 0 0) P (T 8 6)
    have a2 := dist_triangle (T 7 0) P (T 1 8)
    rw [mem_segment_iff_wbtw, mem_segment_iff_wbtw, ← dist_add_dist_eq_iff, ← dist_add_dist_eq_iff]
    rw [h1, h2] at a1 ⊢
    rw [h3, h4] at a2 ⊢
    rw [dist_comm (T 0 0) P, dist_comm (T 7 0) P] at *
    constructor
    · intro h; constructor <;> linarith
    · rintro ⟨k1, k2⟩; linarith
  refine ⟨key, (key _).1 ((kabli_enakost _).2 rfl), by norm_num, fun x y => ⟨?_, ?_⟩⟩
  · rintro ⟨h1, h2⟩; norm_num; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 1, korak 5: center v A: 0 + 7 + 10 + √65 ≈ 25,06.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#center-v-a
besedilo: »Za primerjavo: center v $A$ bi zahteval $0 + 7 + 10 + \sqrt{65} \approx 25{,}06$ km kabla.« -/
theorem center_v_A : dist (T 0 0) (T 0 0) + dist (T 0 0) (T 7 0) + dist (T 0 0) (T 8 6) + dist (T 0 0) (T 1 8) =
    0 + 7 + 10 + √65 ∧ |0 + 7 + 10 + √(65 : ℝ) - 25.06| < 0.005 := by
  constructor
  · rw [diagonali.1, diagonali.2.1, dist_self, dT, dT, show ((0 : ℝ) - 7) ^ 2 + (0 - 0) ^ 2 = 7 ^ 2 by norm_num,
      Real.sqrt_sq (by norm_num)]
    norm_num
  · have h := abs_lt.1 (pribl 65 8.0622 0.0001 (by norm_num) (by norm_num) (by norm_num))
    rw [abs_lt]; norm_num at *; constructor <;> linarith

/-- Primer 1, odgovor: najmanjša vsota je 20, dosežena le v presečišču diagonal.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kabli-odgovor
besedilo: »Odgovor: center postavimo v presečišče diagonal, skupna dolžina kablov je $20$ km.« -/
theorem kabli_odgovor :
    IsLeast (Set.range fun P : ℂ => dist P (T 0 0) + dist P (T 7 0) + dist P (T 8 6) + dist P (T 1 8)) 20 ∧
    ∀ P : ℂ, dist P (T 0 0) + dist P (T 7 0) + dist P (T 8 6) + dist P (T 1 8) = 20 ↔ P = T 4.48 3.36 := by
  refine ⟨⟨⟨_, (kabli_enakost _).2 rfl⟩, ?_⟩, kabli_enakost⟩
  rintro _ ⟨P, rfl⟩
  have := vsaj_dvajset.1 P
  simp only; linarith

/-! ## Primer 2 -/

section Splosno4

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Primer 2, formula: P₁, P₂ sta zrcalni sliki P čez kraka (X, Y na krakih), zato je obseg vsaj |P₁P₂|.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#obseg-formula
besedilo: »Zrcaljenje čez oba kraka: $|PX| = |P_1X|$ in $|PY| = |P_2Y|$, zato obseg $\ge |P_1P_2|$« -/
theorem obseg_formula (P P1 P2 X Y : V) (hX : X ∈ AffineSubspace.perpBisector P P1)
    (hY : Y ∈ AffineSubspace.perpBisector P P2) :
    dist P X = dist P1 X ∧ dist P Y = dist P2 Y ∧ dist P1 P2 ≤ dist P X + dist X Y + dist Y P := by
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq, dist_comm X, dist_comm X] at hX
  rw [AffineSubspace.mem_perpBisector_iff_dist_eq, dist_comm Y, dist_comm Y] at hY
  refine ⟨hX, hY, ?_⟩
  rw [hX, dist_comm Y P, hY, dist_comm P2 Y]
  exact dist_triangle4 _ _ _ _

example := obseg_formula (T 1 1) (T 1 (-1)) (T (-1) 1) (T 1 0) (T 0 1)
  (by rw [AffineSubspace.mem_perpBisector_iff_dist_eq, dT, dT]; norm_num)
  (by rw [AffineSubspace.mem_perpBisector_iff_dist_eq, dT, dT]; norm_num)

end Splosno4

/-- Točka na smeri φ (od osi x) z oddaljenostjo r od vrha O = 0. -/
noncomputable def pol (r φ : ℝ) : ℂ := T (r * Real.cos φ) (r * Real.sin φ)

/-- Pomožno: kosinusni izrek za točki v polarnem zapisu.
pomozno -/
theorem dpol (r s φ ψ : ℝ) : dist (pol r φ) (pol s ψ) = √(r ^ 2 + s ^ 2 - 2 * r * s * Real.cos (φ - ψ)) := by
  rw [pol, pol, dT, Real.cos_sub]; congr 1
  linear_combination r ^ 2 * Real.sin_sq_add_cos_sq φ + s ^ 2 * Real.sin_sq_add_cos_sq ψ

/-- Pomožno: oddaljenost od vrha.
pomozno -/
theorem dpol0 (r φ : ℝ) (hr : 0 ≤ r) : dist 0 (pol r φ) = r := by
  have h : (0 : ℂ) = pol 0 0 := by simp only [pol, T, zero_mul]; rfl
  rw [h, dpol]
  simp [Real.sqrt_sq hr]

/-- Pomožno: kot z vrhom O med smerema.
pomozno -/
theorem kot_pol (r s φ ψ : ℝ) (hr : 0 < r) (hs : 0 < s) (h0 : 0 ≤ ψ - φ) (h1 : ψ - φ ≤ Real.pi) :
    ∠ (pol r φ) 0 (pol s ψ) = ψ - φ := by
  have n : ∀ r φ : ℝ, 0 < r → ‖pol r φ‖ = r := fun r φ hr => by
    rw [← dist_zero_left]; exact dpol0 r φ hr.le
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero, InnerProductGeometry.angle, n r φ hr, n s ψ hs]
  have i : ⟪pol r φ, pol s ψ⟫_ℝ = r * s * Real.cos (ψ - φ) := by
    rw [Real.cos_sub]; simp [Complex.inner, pol, T]; ring
  rw [i, mul_div_cancel_left₀ _ (by positivity), Real.arccos_cos h0 h1]

/-- Pomožno: zrcalna slika smeri φ čez smer θ je smer 2θ − φ.
pomozno -/
theorem zrcalna_smer (r x φ θ : ℝ) : dist (pol r φ) (pol x θ) = dist (pol r (2 * θ - φ)) (pol x θ) := by
  rw [dpol, dpol, show 2 * θ - φ - θ = -(φ - θ) by ring, Real.cos_neg]

/-- Primer 2, korak 1: P = `pol 10 φ`, prvi krak smer 0, drugi krak smer π/6; P₁ = `pol 10 (−φ)`, P₂ = `pol 10 (π/3 − φ)`.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#zrcalni-sliki
besedilo: »Zrcalimo $P$ čez prvi krak v $P_1$ in čez drugi krak v $P_2$. Za vsak $X$ na prvem kraku je $|PX| = |P_1X|$, za vsak $Y$ na drugem $|PY| = |P_2Y|$.« -/
theorem zrcalni_sliki (φ : ℝ) : (∀ x, dist (pol 10 φ) (pol x 0) = dist (pol 10 (-φ)) (pol x 0)) ∧
    ∀ y, dist (pol 10 φ) (pol y (Real.pi / 6)) = dist (pol 10 (Real.pi / 3 - φ)) (pol y (Real.pi / 6)) := by
  refine ⟨fun x => ?_, fun y => ?_⟩
  · rw [zrcalna_smer 10 x φ 0]; congr 2; ring
  · rw [zrcalna_smer 10 y φ (Real.pi / 6)]; congr 2; ring

/-- Primer 2, korak 2: obseg je dolžina lomljenke P₁XYP₂, vsaj |P₁P₂|.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#lomljenka-obseg
besedilo: »Obseg je zato dolžina lomljenke $P_1XYP_2$, ki je vsaj $|P_1P_2|$.« -/
theorem lomljenka_obseg (φ x y : ℝ) :
    dist (pol 10 φ) (pol x 0) + dist (pol x 0) (pol y (Real.pi / 6)) + dist (pol y (Real.pi / 6)) (pol 10 φ) =
      dist (pol 10 (-φ)) (pol x 0) + dist (pol x 0) (pol y (Real.pi / 6)) +
        dist (pol y (Real.pi / 6)) (pol 10 (Real.pi / 3 - φ)) ∧
    dist (pol 10 (-φ)) (pol 10 (Real.pi / 3 - φ)) ≤ dist (pol 10 (-φ)) (pol x 0) + dist (pol x 0) (pol y (Real.pi / 6)) +
        dist (pol y (Real.pi / 6)) (pol 10 (Real.pi / 3 - φ)) := by
  refine ⟨?_, dist_triangle4 _ _ _ _⟩
  rw [(zrcalni_sliki φ).1, dist_comm (pol y _) (pol 10 φ), (zrcalni_sliki φ).2, dist_comm (pol 10 _) (pol y _)]

/-- Primer 2, korak 3: |OP₁| = |OP₂| = 10, kot P₁OP₂ je 2 · 30° = 60°; za P v kotu (0 ≤ φ ≤ π/6) vsako zrcaljenje podvoji kot
med OP in krakom: ∠P₁OP = 2∠POX (X na prvem kraku) in ∠POP₂ = 2∠POY (Y na drugem).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kot-sestdeset
besedilo: »Zrcaljenje ohranja razdaljo od $O$: $|OP_1| = |OP_2| = 10$. Kot $\angle P_1OP_2$ je dvakratnik kota med krakoma, ker vsako zrcaljenje podvoji kot med $OP$ in krakom: $2 \cdot 30^\circ = 60^\circ$.« -/
theorem kot_sestdeset (φ : ℝ) : dist 0 (pol 10 φ) = 10 ∧ dist 0 (pol 10 (-φ)) = 10 ∧ dist 0 (pol 10 (Real.pi / 3 - φ)) = 10 ∧
    ∠ (pol 10 (-φ)) 0 (pol 10 (Real.pi / 3 - φ)) = 2 * (Real.pi / 6) ∧ 2 * (Real.pi / 6) = Real.pi / 3 ∧
    (0 ≤ φ → φ ≤ Real.pi / 6 → ∀ x y : ℝ, 0 < x → 0 < y →
      ∠ (pol 10 (-φ)) 0 (pol 10 φ) = 2 * ∠ (pol 10 φ) 0 (pol x 0) ∧
      ∠ (pol 10 φ) 0 (pol 10 (Real.pi / 3 - φ)) = 2 * ∠ (pol 10 φ) 0 (pol y (Real.pi / 6))) := by
  have hp := Real.pi_pos
  refine ⟨dpol0 _ _ (by norm_num), dpol0 _ _ (by norm_num), dpol0 _ _ (by norm_num), ?_, by ring, fun h0 h1 x y hx hy => ⟨?_, ?_⟩⟩
  · rw [kot_pol 10 10 _ _ (by norm_num) (by norm_num) (by linarith) (by linarith)]; ring
  · rw [EuclideanGeometry.angle_comm (pol 10 φ), kot_pol 10 10 _ _ (by norm_num) (by norm_num) (by linarith) (by linarith),
      kot_pol x 10 _ _ hx (by norm_num) (by linarith) (by linarith)]; ring
  · rw [kot_pol 10 10 _ _ (by norm_num) (by norm_num) (by linarith) (by linarith),
      kot_pol 10 y _ _ (by norm_num) hy (by linarith) (by linarith)]; ring

example := (kot_sestdeset (Real.pi / 12)).2.2.2.2.2 (by positivity) (by linarith [Real.pi_pos]) 1 1 one_pos one_pos

/-- Primer 2, korak 4: |P₁P₂| = 10, trikotnik OP₁P₂ je enakostraničen.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#enakostranicni
besedilo: »Trikotnik $OP_1P_2$ je enakokrak s kotom $60^\circ$ med krakoma, torej enakostraničen: $|P_1P_2| = 10$.« -/
theorem enakostranicni (φ : ℝ) : dist 0 (pol 10 (-φ)) = dist 0 (pol 10 (Real.pi / 3 - φ)) ∧
    dist (pol 10 (-φ)) (pol 10 (Real.pi / 3 - φ)) = 10 ∧ dist 0 (pol 10 (-φ)) = 10 := by
  refine ⟨by rw [dpol0 _ _ (by norm_num), dpol0 _ _ (by norm_num)], ?_, dpol0 _ _ (by norm_num)⟩
  rw [dpol, show -φ - (Real.pi / 3 - φ) = -(Real.pi / 3) by ring, Real.cos_neg, Real.cos_pi_div_three,
    show (10 : ℝ) ^ 2 + 10 ^ 2 - 2 * 10 * 10 * (1 / 2) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 2, korak 5: za P v notranjosti kota (0 < φ < π/6) daljica P₁P₂ seka oba kraka v X, Y ≠ O; tam je obseg |P₁P₂|.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#dosezemo-enakost
besedilo: »Daljica $P_1P_2$ seka oba kraka, ker je $60^\circ < 180^\circ$; tam izberemo $X$ in $Y$ in dosežemo enakost.« -/
theorem dosezemo_enakost (φ : ℝ) (h0 : 0 < φ) (h1 : φ < Real.pi / 6) : Real.pi / 3 < Real.pi ∧ ∃ x y : ℝ, 0 < x ∧ 0 < y ∧
    pol x 0 ∈ segment ℝ (pol 10 (-φ)) (pol 10 (Real.pi / 3 - φ)) ∧
    pol y (Real.pi / 6) ∈ segment ℝ (pol 10 (-φ)) (pol 10 (Real.pi / 3 - φ)) ∧
    dist (pol 10 φ) (pol x 0) + dist (pol x 0) (pol y (Real.pi / 6)) + dist (pol y (Real.pi / 6)) (pol 10 φ) =
      dist (pol 10 (-φ)) (pol 10 (Real.pi / 3 - φ)) := by
  have hp := Real.pi_pos
  refine ⟨by linarith, ?_⟩
  set s := Real.sin φ with hs
  set c := Real.cos φ with hc
  set w := √(3 : ℝ) with hw
  have s0 : 0 < s := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have c0 : 0 < c := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have w0 : 0 < w := by positivity
  have w2 : w ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have sc : s ^ 2 + c ^ 2 = 1 := Real.sin_sq_add_cos_sq φ
  have hsc : w * s < c := by
    have := Real.sin_pos_of_pos_of_lt_pi (show 0 < Real.pi / 6 - φ by linarith) (by linarith)
    rw [Real.sin_sub, Real.sin_pi_div_six, Real.cos_pi_div_six] at this
    linarith
  have k0 : 0 < w * c + s := by positivity
  set r1 := 2 * s / (w * c + s) with hr1
  set r2 := (w * s + c) / (2 * c) with hr2
  have r10 : 0 ≤ r1 := by positivity
  have r12 : r1 ≤ r2 := by
    rw [hr1, hr2, div_le_div_iff₀ k0 (by positivity)]
    nlinarith [mul_pos s0 c0, mul_pos w0 s0]
  have r21 : r2 ≤ 1 := by rw [hr2, div_le_one (by positivity)]; linarith
  have P1 : pol 10 (-φ) = T (10 * c) (10 * -s) := by rw [pol, Real.cos_neg, Real.sin_neg]
  have P2 : pol 10 (Real.pi / 3 - φ) = T (10 * (1 / 2 * c + w / 2 * s)) (10 * (w / 2 * c - 1 / 2 * s)) := by
    rw [pol, Real.cos_sub, Real.sin_sub, Real.cos_pi_div_three, Real.sin_pi_div_three]
  have eX : AffineMap.lineMap (pol 10 (-φ)) (pol 10 (Real.pi / 3 - φ)) r1 = pol (10 * w / (w * c + s)) 0 := by
    rw [P1, P2]
    rw [lmT, pol, Real.cos_zero, Real.sin_zero, hr1]
    refine congrArg₂ T ?_ ?_
    · field_simp
      linear_combination w * sc
    · field_simp
      ring
  have eY : AffineMap.lineMap (pol 10 (-φ)) (pol 10 (Real.pi / 3 - φ)) r2 = pol (5 * w / c) (Real.pi / 6) := by
    rw [P1, P2]
    rw [lmT, pol, Real.cos_pi_div_six, Real.sin_pi_div_six, hr2, ← hw]
    refine congrArg₂ T ?_ ?_
    · field_simp
      linear_combination 10 * (s ^ 2 - 1) * w2 + 30 * sc
    · field_simp
      linear_combination 10 * c * s * w2 + 10 * w * sc
  refine ⟨10 * w / (w * c + s), 5 * w / c, by positivity, by positivity, ?_, ?_, ?_⟩
  · rw [← eX, mem_segment_iff_wbtw]; exact ⟨r1, ⟨r10, r12.trans r21⟩, rfl⟩
  · rw [← eY, mem_segment_iff_wbtw]; exact ⟨r2, ⟨r10.trans r12, r21⟩, rfl⟩
  · rw [(lomljenka_obseg φ _ _).1, ← eX, ← eY, dist_left_lineMap, dist_lineMap_lineMap, dist_lineMap_right,
      Real.norm_of_nonneg r10, Real.norm_of_nonneg (by linarith), Real.dist_eq, abs_of_nonpos (by linarith)]
    ring

example := dosezemo_enakost (Real.pi / 12) (by positivity) (by linarith [Real.pi_pos])

/-- Primer 2, odgovor: za vsako lego P v kotu 30° (|OP| = 10) je najmanjši obseg 10.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#najmanjsi-obseg
besedilo: »Odgovor: najmanjši obseg je $10$, ne glede na to, kje v kotu leži $P$, dokler je $|OP| = 10$.« -/
theorem najmanjsi_obseg (φ : ℝ) (h0 : 0 < φ) (h1 : φ < Real.pi / 6) :
    IsLeast {o : ℝ | ∃ x y : ℝ, 0 < x ∧ 0 < y ∧ o = dist (pol 10 φ) (pol x 0) + dist (pol x 0) (pol y (Real.pi / 6)) +
      dist (pol y (Real.pi / 6)) (pol 10 φ)} 10 := by
  constructor
  · obtain ⟨-, x, y, hx, hy, -, -, h⟩ := dosezemo_enakost φ h0 h1
    exact ⟨x, y, hx, hy, by rw [h, (enakostranicni φ).2.1]⟩
  · rintro o ⟨x, y, -, -, rfl⟩
    have h := lomljenka_obseg φ x y
    rw [h.1]
    exact (enakostranicni φ).2.1.symm.trans_le h.2

example := najmanjsi_obseg (Real.pi / 12) (by positivity) (by linarith [Real.pi_pos])

/-- Povzetek: v kotu θ (do pravega kota) je kot med zrcalnima slikama 2θ.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#dve-premici
besedilo: »Dve premici: zrcali dvakrat; v kotu $\theta$ je kot med zrcalnima slikama $2\theta$.« -/
theorem dve_premici (r φ θ : ℝ) (hr : 0 < r) (h0 : 0 ≤ θ) (h1 : 2 * θ ≤ Real.pi) :
    (∀ x, dist (pol r φ) (pol x 0) = dist (pol r (-φ)) (pol x 0)) ∧
    (∀ x, dist (pol r φ) (pol x θ) = dist (pol r (2 * θ - φ)) (pol x θ)) ∧
    ∠ (pol r (-φ)) 0 (pol r (2 * θ - φ)) = 2 * θ := by
  refine ⟨fun x => ?_, fun x => zrcalna_smer r x φ θ, ?_⟩
  · rw [zrcalna_smer r x φ 0]; congr 2; ring
  · rw [kot_pol r r _ _ hr hr (by linarith) (by linarith)]; ring

example := dve_premici 1 0 1 (by norm_num) (by norm_num) (by linarith [Real.pi_gt_three])

/-! ## Primer 3 -/

/-- Pomožno: najkrajša pot čez rob dolžine k v razgrnitvi k × (m + n): rob prečka v oddaljenosti t od krajišča.
pomozno -/
theorem razgrnitev_pom (k m n : ℝ) (hk : 0 < k) (hm : 0 < m) (hn : 0 < n) :
    IsLeast {d : ℝ | ∃ t : ℝ, 0 ≤ t ∧ t ≤ k ∧ d = √(t ^ 2 + m ^ 2) + √((k - t) ^ 2 + n ^ 2)} √(k ^ 2 + (m + n) ^ 2) := by
  have key : ∀ t : ℝ, √(t ^ 2 + m ^ 2) + √((k - t) ^ 2 + n ^ 2) = dist (T 0 m) (T t 0) + dist (T t 0) (T k n) := by
    intro t; rw [dT, dT]; congr 2 <;> ring
  have hh := fun t => heron 0 k m n t hm hn
  simp only [sub_zero, zero_add] at hh
  constructor
  · refine ⟨k * m / (m + n), by positivity, ?_, ?_⟩
    · rw [div_le_iff₀ (by positivity)]; nlinarith
    · rw [key]; exact ((hh _).2.2 rfl).symm
  · rintro d ⟨t, -, -, rfl⟩
    rw [key]; exact (hh t).1

/-- Primer 3, formula: d = √(k² + (m + n)²) je diagonala pravokotnika k × (m + n) in najkrajša pot, ki prečka rob k.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#razgrnitev
besedilo: »Pot prečka en rob dolžine $k$; razgrnjeni ploskvi tvorita pravokotnik $k \times (m + n)$, zato $d = \sqrt{k^2 + (m + n)^2}$.« -/
theorem razgrnitev (k m n : ℝ) (hk : 0 < k) (hm : 0 < m) (hn : 0 < n) :
    dist (T 0 0) (T k (m + n)) = √(k ^ 2 + (m + n) ^ 2) ∧
    IsLeast {d : ℝ | ∃ t : ℝ, 0 ≤ t ∧ t ≤ k ∧ d = √(t ^ 2 + m ^ 2) + √((k - t) ^ 2 + n ^ 2)} √(k ^ 2 + (m + n) ^ 2) := by
  refine ⟨?_, razgrnitev_pom k m n hk hm hn⟩
  rw [dT]; congr 1; ring

example := razgrnitev 6 4 2 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 2.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#d-ena
besedilo: »Pot prečka rob $6\,\mathrm{m}$: $d_1 = \sqrt{6^2 + (4 + 2)^2} = \sqrt{72} \approx 8{,}49\,\mathrm{m}$.« -/
theorem d_ena : IsLeast {d : ℝ | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 6 ∧ d = √(t ^ 2 + 4 ^ 2) + √((6 - t) ^ 2 + 2 ^ 2)} √(6 ^ 2 + (4 + 2) ^ 2) ∧
    √((6 : ℝ) ^ 2 + (4 + 2) ^ 2) = √72 ∧ |√(72 : ℝ) - 8.49| < 0.005 :=
  ⟨razgrnitev_pom 6 4 2 (by norm_num) (by norm_num) (by norm_num), by norm_num,
    pribl _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 3, korak 3.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#d-dva
besedilo: »Pot prečka rob $4\,\mathrm{m}$: $d_2 = \sqrt{4^2 + (6 + 2)^2} = \sqrt{80} \approx 8{,}94\,\mathrm{m}$.« -/
theorem d_dva : IsLeast {d : ℝ | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 4 ∧ d = √(t ^ 2 + 6 ^ 2) + √((4 - t) ^ 2 + 2 ^ 2)} √(4 ^ 2 + (6 + 2) ^ 2) ∧
    √((4 : ℝ) ^ 2 + (6 + 2) ^ 2) = √80 ∧ |√(80 : ℝ) - 8.94| < 0.005 :=
  ⟨razgrnitev_pom 4 6 2 (by norm_num) (by norm_num) (by norm_num), by norm_num,
    pribl _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 3, rezultat: d₃ in primerjava treh razgrnitev; splošno je pri k ≥ m, k ≥ n pot čez najdaljši rob k najkrajša.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#d-tri
besedilo: »$d_3 = \sqrt{2^2 + (6 + 4)^2} = \sqrt{104} \approx 10{,}20\,\mathrm{m}$. Najkrajša je $d_1 \approx 8{,}49\,\mathrm{m}$: pot naj prečka najdaljši rob.« -/
theorem d_tri : √((2 : ℝ) ^ 2 + (6 + 4) ^ 2) = √104 ∧ |√(104 : ℝ) - 10.20| < 0.005 ∧ √(72 : ℝ) < √80 ∧ √(80 : ℝ) < √104 ∧
    |√(72 : ℝ) - 8.49| < 0.005 ∧ ∀ k m n : ℝ, 0 < m → 0 < n → m ≤ k → n ≤ k →
      √(k ^ 2 + (m + n) ^ 2) ≤ √(m ^ 2 + (k + n) ^ 2) ∧ √(k ^ 2 + (m + n) ^ 2) ≤ √(n ^ 2 + (k + m) ^ 2) := by
  refine ⟨by norm_num, pribl _ _ _ (by norm_num) (by norm_num) (by norm_num), Real.sqrt_lt_sqrt (by norm_num) (by norm_num),
    Real.sqrt_lt_sqrt (by norm_num) (by norm_num), pribl _ _ _ (by norm_num) (by norm_num) (by norm_num),
    fun k m n hm hn h1 h2 => ⟨Real.sqrt_le_sqrt ?_, Real.sqrt_le_sqrt ?_⟩⟩
  · nlinarith [mul_le_mul_of_nonneg_right h1 hn.le]
  · nlinarith [mul_le_mul_of_nonneg_right h2 hm.le]

example := d_tri.2.2.2.2.2 6 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: točka na sredini med nožiščema (0 in m ≠ 0) je najboljša natanko pri enakih oddaljenostih a = b.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#sredina
besedilo: »Točka na pol poti je pravilna le, če sta $A$ in $B$ enako daleč od premice.« -/
theorem sredina (m a b : ℝ) (hm : m ≠ 0) (ha : 0 < a) (hb : 0 < b) :
    (∀ x : ℝ, dist (T 0 a) (T (m / 2) 0) + dist (T (m / 2) 0) (T m b) ≤ dist (T 0 a) (T x 0) + dist (T x 0) (T m b)) ↔
      a = b := by
  have hab : a + b ≠ 0 := by positivity
  have e : (m / 2 = 0 + (m - 0) * a / (a + b)) ↔ a = b := by
    rw [zero_add, sub_zero, div_eq_div_iff two_ne_zero hab]
    constructor
    · intro h; have := mul_left_cancel₀ hm (show m * (a + b) = m * (a * 2) by linarith); linarith
    · rintro rfl; ring
  rw [← e, ← (heron 0 m a b (m / 2) ha hb).2]
  constructor
  · intro h
    refine le_antisymm ?_ (heron 0 m a b _ ha hb).1
    rw [← (heron 0 m a b (0 + (m - 0) * a / (a + b)) ha hb).2.2 rfl]
    exact h _
  · intro h x
    rw [h]; exact (heron 0 m a b x ha hb).1

example := sredina 8 3 5 (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: iz trikotniške neenakosti sledi c ≤ a + b in c ≥ |a − b|; trikotnika s stranicami 4, 9, 13 ni (4 = 13 − 9).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#spodnja-meja
besedilo: »Iz trikotniške neenakosti ne sledi le $c \le a + b$, ampak tudi $c \ge |a - b|$. Trojica $4$, $9$, $13$ ni trikotnik, ker je $4 = 13 - 9$: pri enakosti so točke na premici.« -/
theorem spodnja_meja : (∀ A B C : ℂ, dist A B ≤ dist B C + dist C A ∧ |dist B C - dist C A| ≤ dist A B) ∧
    (4 : ℝ) = 13 - 9 ∧ (∀ A B C : ℂ, dist A B = 4 ∧ dist B C = 9 ∧ dist C A = 13 → Collinear ℝ {A, B, C}) := by
  refine ⟨fun A B C => ⟨?_, ?_⟩, by norm_num, ?_⟩
  · have := dist_triangle A C B; rw [dist_comm A C, dist_comm C B] at this; linarith
  · rw [abs_le]
    have h1 := dist_triangle C B A
    have h2 := dist_triangle B A C
    rw [dist_comm C B, dist_comm B A] at h1
    rw [dist_comm B A, dist_comm A C] at h2
    constructor <;> linarith
  · rintro A B C ⟨h1, h2, h3⟩
    by_contra h
    have := Evklid.Generatorji.Obrazci3.trikotniska A B C h
    rw [h1, h2, h3] at this
    norm_num at this

example := spodnja_meja.2.2 (T 0 0) (T 4 0) (T 13 0) (by rw [dT, dT, dT]; norm_num)

section Splosno5

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Povzetek: trikotniška neenakost, pogoj za enakost in neenakosti za stranice.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#trikotniska-povzetek
besedilo: »Trikotniška neenakost: $|XZ| \le |XY| + |YZ|$, enakost natanko takrat, ko je $Y$ na daljici $XZ$; za stranice $|b - c| < a < b + c$.« -/
theorem trikotniska_povzetek : (∀ X Y Z : V, dist X Z ≤ dist X Y + dist Y Z ∧
      (dist X Z = dist X Y + dist Y Z ↔ Y ∈ segment ℝ X Z)) ∧
    ∀ A B C : V, ¬Collinear ℝ {A, B, C} → |dist C A - dist A B| < dist B C ∧ dist B C < dist C A + dist A B :=
  ⟨fun X Y Z => ⟨dist_triangle X Y Z, enakost X Y Z⟩, fun A B C h => stranice A B C _ _ _ h rfl rfl rfl⟩

example := (trikotniska_povzetek (V := ℂ)).2 0 1 Complex.I nekolinearne

/-- Povzetek: podvojitev težiščnice.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#podvojitev
besedilo: »Zrcaljenje čez točko (podvojitev težiščnice) da $2t_a < b + c$« -/
theorem podvojitev (A B C : V) (h : ¬Collinear ℝ {A, B, C}) :
    dist A (B + C - A) = 2 * dist A (midpoint ℝ B C) ∧ 2 * dist A (midpoint ℝ B C) < dist C A + dist A B := by
  refine ⟨(paralelogram A B C (B + C - A) ?_).2.2, dvojna A B C h⟩
  rw [midpoint_eq_smul_add, midpoint_eq_smul_add]; congr 1; abel

example := podvojitev (0 : ℂ) 1 Complex.I nekolinearne

end Splosno5

/-- Povzetek: v Heronovi nalogi z A(p; a), B(q; b) nad osjo x je pot najkrajša natanko v presečišču daljice A′B z osjo x;
za a, b > 0 to presečišče obstaja, je eno samo in v njem sta kota z osjo enaka.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#heron-povzetek
besedilo: »Heronova naloga: točko zrcali čez premico; najkrajša pot gre skozi presečišče $A'B$ s premico, kota z njo sta enaka.« -/
theorem heron_povzetek (p q a b x : ℝ) :
    (∀ z : ℝ, dist (T p (-a)) (T q b) ≤ dist (T p a) (T z 0) + dist (T z 0) (T q b)) ∧
      (dist (T p a) (T x 0) + dist (T x 0) (T q b) = dist (T p (-a)) (T q b) ↔ T x 0 ∈ segment ℝ (T p (-a)) (T q b)) ∧
      (0 < a → 0 < b → (∃! u : ℝ, T u 0 ∈ segment ℝ (T p (-a)) (T q b)) ∧
        (T x 0 ∈ segment ℝ (T p (-a)) (T q b) → ∠ (T p a) (T x 0) (T (x - 1) 0) = ∠ (T q b) (T x 0) (T (x + 1) 0))) := by
  have h1 : ∀ z : ℝ, dist (T p (-a)) (T q b) ≤ dist (T p a) (T z 0) + dist (T z 0) (T q b) :=
    fun z => by rw [zrcalo]; exact dist_triangle _ _ _
  have h2 : dist (T p a) (T x 0) + dist (T x 0) (T q b) = dist (T p (-a)) (T q b) ↔ T x 0 ∈ segment ℝ (T p (-a)) (T q b) := by
    rw [zrcalo, mem_segment_iff_wbtw, dist_add_dist_eq_iff]
  exact ⟨h1, h2, fun ha hb => ⟨presecisce_obstaja p q a b ha hb, fun hx =>
    odbojni_zakon p q a b x ha hb fun z => by rw [h2.2 hx]; exact h1 z⟩⟩

example := ((heron_povzetek 0 8 3 5 3).2.2 (by norm_num) (by norm_num)).2
  ((heron_povzetek 0 8 3 5 3).2.1.1 (by
    rw [(heron 0 8 3 5 3 (by norm_num) (by norm_num)).2.2 (by norm_num), dT]; norm_num))

/-! ## Korak za korakom s številkami -/

/-- Korak 1: A′(2; −4), točki sta nad osjo x.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#korak-ena
besedilo: »Točki sta na isti strani osi, zato zrcalimo: $A'(2; -4)$.« -/
theorem korak_ena : 0 < (T 2 4).im ∧ 0 < (T 10 2).im ∧ (starRingEnd ℂ) (T 2 4) = T 2 (-4) ∧
    ∀ x : ℝ, dist (T 2 4) (T x 0) = dist (T 2 (-4)) (T x 0) :=
  ⟨by norm_num [T], by norm_num [T], rfl, fun x => zrcalo 2 4 x⟩

/-- Korak 2.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#korak-dva
besedilo: »Dolžina: $|A'B| = \sqrt{8^2 + 6^2} = 10$.« -/
theorem korak_dva : dist (T 2 (-4)) (T 10 2) = √(8 ^ 2 + 6 ^ 2) ∧ √((8 : ℝ) ^ 2 + 6 ^ 2) = 10 :=
  ⟨by rw [dT]; norm_num, diagonali.2.1⟩

/-- Korak 3: do osi x je 4/6 = 2/3 poti; P je pri 2 + 2/3 · 8 = 22/3 ≈ 7,33.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#korak-tri
besedilo: »Od $A'$ do $B$ se $y$ poveča za $6$, do osi $x$ pa za $4$, torej za $\frac{4}{6} = \frac{2}{3}$ poti. Prva koordinata $P$: $2 + \frac{2}{3} \cdot 8 = \frac{22}{3} \approx 7{,}33$.« -/
theorem korak_tri : (2 - (-4) : ℝ) = 6 ∧ (0 - (-4) : ℝ) = 4 ∧ (4 / 6 : ℝ) = 2 / 3 ∧ (2 + 2 / 3 * 8 : ℝ) = 22 / 3 ∧
    |(22 / 3 : ℝ) - 7.33| < 0.005 ∧ AffineMap.lineMap (T 2 (-4)) (T 10 2) (2 / 3 : ℝ) = T (22 / 3) 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [abs_lt], ?_⟩
  apply Complex.ext <;> simp [AffineMap.lineMap_apply, T] <;> norm_num

/-- Korak 4.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#korak-stiri
besedilo: »Preizkus: $|AP| = \sqrt{\left(\frac{16}{3}\right)^2 + 4^2} = \frac{20}{3}$ in $|PB| = \sqrt{\left(\frac{8}{3}\right)^2 + 2^2} = \frac{10}{3}$, vsota je $10$.« -/
theorem korak_stiri : dist (T 2 4) (T (22 / 3) 0) = √((16 / 3) ^ 2 + 4 ^ 2) ∧ √((16 / 3 : ℝ) ^ 2 + 4 ^ 2) = 20 / 3 ∧
    dist (T (22 / 3) 0) (T 10 2) = √((8 / 3) ^ 2 + 2 ^ 2) ∧ √((8 / 3 : ℝ) ^ 2 + 2 ^ 2) = 10 / 3 ∧ (20 / 3 + 10 / 3 : ℝ) = 10 := by
  refine ⟨by rw [dT]; congr 1; norm_num, ?_, by rw [dT]; congr 1; norm_num, ?_, by norm_num⟩
  · rw [show (16 / 3 : ℝ) ^ 2 + 4 ^ 2 = (20 / 3) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (8 / 3 : ℝ) ^ 2 + 2 ^ 2 = (10 / 3) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Korak 5, odgovor: najkrajša pot meri 10, dosežena natanko pri P(22/3; 0).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#korak-pet
besedilo: »Odgovor: $P\left(\frac{22}{3}; 0\right)$, najkrajša pot meri $10$.« -/
theorem korak_pet (x : ℝ) : 10 ≤ dist (T 2 4) (T x 0) + dist (T x 0) (T 10 2) ∧
    (dist (T 2 4) (T x 0) + dist (T x 0) (T 10 2) = 10 ↔ x = 22 / 3) := by
  have h := heron 2 10 4 2 x (by norm_num) (by norm_num)
  rw [show ((10 : ℝ) - 2) ^ 2 + (4 + 2) ^ 2 = 8 ^ 2 + 6 ^ 2 by norm_num, diagonali.2.1,
    show (2 : ℝ) + (10 - 2) * 4 / (4 + 2) = 22 / 3 by norm_num] at h
  exact h

/-! ## Preveri se -/

/-- Preveri se 1: 4, 9, 13 niso stranice trikotnika.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-stiri-devet
besedilo: »Tu je $4 + 9 = 13$: točke ležijo na premici, trikotnik je sploščen. Neenakost mora biti stroga.« -/
theorem kviz_stiri_devet : (4 + 9 : ℝ) = 13 ∧
    ¬ ∃ A B C : ℂ, ¬Collinear ℝ {A, B, C} ∧ dist A B = 13 ∧ dist B C = 4 ∧ dist C A = 9 := by
  refine ⟨by norm_num, ?_⟩
  rw [najvecje 13 4 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Preveri se 1: 3, 4, 8 niso stranice trikotnika.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-tri-stiri
besedilo: »Najdaljša stranica je daljša od vsote drugih dveh: $3 + 4 = 7 < 8$.« -/
theorem kviz_tri_stiri : (3 + 4 : ℝ) = 7 ∧ (7 : ℝ) < 8 ∧
    ¬ ∃ A B C : ℂ, ¬Collinear ℝ {A, B, C} ∧ dist A B = 8 ∧ dist B C = 3 ∧ dist C A = 4 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [najvecje 8 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Preveri se 1: 2, 2, 5 niso stranice trikotnika.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-dva-dva
besedilo: »Preveriti je treba najdaljšo stranico: $2 + 2 = 4 < 5$.« -/
theorem kviz_dva_dva : (2 + 2 : ℝ) = 4 ∧ (4 : ℝ) < 5 ∧
    ¬ ∃ A B C : ℂ, ¬Collinear ℝ {A, B, C} ∧ dist A B = 5 ∧ dist B C = 2 ∧ dist C A = 2 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [najvecje 5 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Preveri se 1, razlaga: trikotnik s stranicami 5, 9, 13 obstaja.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-pet-devet
besedilo: »Največja stranica $13$ je manjša od $5 + 9 = 14$, zato trikotnik obstaja.« -/
theorem kviz_pet_devet : (13 : ℝ) < 5 + 9 ∧ (5 + 9 : ℝ) = 14 ∧
    ∃ A B C : ℂ, ¬Collinear ℝ {A, B, C} ∧ dist A B = 13 ∧ dist B C = 5 ∧ dist C A = 9 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [najvecje 13 5 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Preveri se 3, razlaga: A(1; 3), B(7; 1): najkrajša pot natanko pri x = 1 + 3/4 · 6 = 5,5.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-zarek
besedilo: »$A'(1; -3)$; od $A'$ do $B$ se $y$ poveča za $4$, do zrcala za $3$, torej $x = 1 + \frac{3}{4} \cdot 6 = 5{,}5$.« -/
theorem kviz_zarek : (∀ x : ℝ, dist (T 1 3) (T x 0) = dist (T 1 (-3)) (T x 0)) ∧ (1 - (-3) : ℝ) = 4 ∧ (0 - (-3) : ℝ) = 3 ∧
    (1 + 3 / 4 * 6 : ℝ) = 5.5 ∧ (∀ x : ℝ, dist (T 1 (-3)) (T 7 1) ≤ dist (T 1 3) (T x 0) + dist (T x 0) (T 7 1)) ∧
    ∀ x : ℝ, dist (T 1 3) (T x 0) + dist (T x 0) (T 7 1) = dist (T 1 (-3)) (T 7 1) ↔ x = 5.5 := by
  have e : dist (T 1 (-3)) (T 7 1) = √((7 - 1) ^ 2 + (3 + 1) ^ 2) := by rw [dT]; congr 1; norm_num
  refine ⟨fun x => zrcalo 1 3 x, by norm_num, by norm_num, by norm_num, fun x => ?_, fun x => ?_⟩
  · rw [e]; exact (heron 1 7 3 1 x (by norm_num) (by norm_num)).1
  · rw [e, (heron 1 7 3 1 x (by norm_num) (by norm_num)).2]; norm_num

/-- Preveri se 4, razlaga: Sonce S, Zemlja Z, Luna L: |SL| ≥ 149,616 ≈ 149,6, enakost natanko, ko je L na daljici SZ.
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-luna
besedilo: »Po trikotniški neenakosti je razdalja vsaj $150 - 0{,}384 = 149{,}616 \approx 149{,}6$ milijona km; enakost velja, ko so telesa na premici« -/
theorem kviz_luna {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (S Z L : V) (h1 : dist S Z = 150)
    (h2 : dist L Z = 0.384) : 150 - 0.384 ≤ dist S L ∧ (150 - 0.384 : ℝ) = 149.616 ∧ |(149.616 : ℝ) - 149.6| < 0.05 ∧
      (dist S L = 150 - 0.384 ↔ L ∈ segment ℝ S Z) := by
  have h := dist_triangle S L Z
  rw [h1, h2] at h
  refine ⟨by linarith, by norm_num, by norm_num [abs_lt], ?_⟩
  rw [← enakost, h1, h2]
  constructor <;> intro k <;> linarith

example := kviz_luna (0 : ℝ) 150 149.616 (by norm_num) (by norm_num [Real.dist_eq, abs_of_neg])

/-- Preveri se 5: odštevanje oddaljenosti (3 − 2 = 1) da √(13² − 1²) ≈ 12,96; pri zrcaljenju je 2 + 3 = 5 (|A′B|² = d² + 5²).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-odstel
besedilo: »Oddaljenosti si odštel ($3 - 2 = 1$), kot da bi $13$ km merila daljica $AB$. Pri zrcaljenju se oddaljenosti seštejeta: $2 + 3 = 5$.« -/
theorem kviz_odstel : (3 - 2 : ℝ) = 1 ∧ (2 + 3 : ℝ) = 5 ∧ |√((13 : ℝ) ^ 2 - 1 ^ 2) - 12.96| < 0.005 ∧
    ∀ d : ℝ, dist (T 0 2) (T d 3) ^ 2 = d ^ 2 + 1 ^ 2 ∧ dist (T 0 (-2)) (T d 3) ^ 2 = d ^ 2 + 5 ^ 2 := by
  refine ⟨by norm_num, by norm_num, pribl _ _ _ (by norm_num) (by norm_num) (by norm_num), fun d => ⟨?_, ?_⟩⟩
  · rw [dT, Real.sq_sqrt (by positivity)]; ring
  · rw [dT, Real.sq_sqrt (by positivity)]; ring

/-- Preveri se 5, razlaga: najkrajša pot od A(0; 2) prek osi x do B(d; 3) meri 13 natanko pri d = √(13² − 5²) = 12 (d ≥ 0).
trditev: MAT-TEK-SS/geometrijske-neenakosti-in-ekstremi#kviz-nozisci
besedilo: »Po zrcaljenju je najkrajša pot $|A'B|$ hipotenuza trikotnika s katetama $2 + 3 = 5$ km in iskano razdaljo nožišč, ta je $\sqrt{13^2 - 5^2} = 12$ km.« -/
theorem kviz_nozisci (d : ℝ) (hd : 0 ≤ d) :
    IsLeast (Set.range fun x : ℝ => dist (T 0 2) (T x 0) + dist (T x 0) (T d 3)) √(d ^ 2 + (2 + 3) ^ 2) ∧
    (2 + 3 : ℝ) = 5 ∧ (√(d ^ 2 + (2 + 3) ^ 2) = 13 ↔ d = √(13 ^ 2 - 5 ^ 2)) ∧ √((13 : ℝ) ^ 2 - 5 ^ 2) = 12 := by
  have h12 : √((13 : ℝ) ^ 2 - 5 ^ 2) = 12 := by
    rw [show (13 : ℝ) ^ 2 - 5 ^ 2 = 12 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hh := fun x => heron 0 d 2 3 x (by norm_num) (by norm_num)
  simp only [sub_zero] at hh
  refine ⟨⟨⟨_, (hh _).2.2 rfl⟩, ?_⟩, by norm_num, ?_, h12⟩
  · rintro _ ⟨x, rfl⟩; exact (hh x).1
  · rw [h12, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]
    constructor
    · intro h; nlinarith
    · rintro rfl; norm_num

example := kviz_nozisci 12 (by norm_num)

end Evklid.Lekcije.MAT_TEK_SS.GeometrijskeNeenakostiInEkstremi
