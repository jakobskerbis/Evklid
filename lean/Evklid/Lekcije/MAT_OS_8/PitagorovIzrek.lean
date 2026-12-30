/-
vir: content/lessons/MAT-OS-8/pitagorov-izrek.md
sha256: f6342dbbdbdd2ed10b980bd3e9507ae50dc9a5e651a925232b70ef08f769a6e7
Model: trikotnik ABC v evklidskem afinem prostoru (ravnina je poseben primer), pravi kot je pri C (∠ A C B = π/2),
kateti sta a = |BC| in b = |AC|, hipotenuza c = |AB|. Pitagorov izrek in njegov obrat sta ena trditev ↔ (Mathlib
`dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two`). Rešeni primeri so dokazani za vsak pravokotni trikotnik
z danima stranicama; da tak trikotnik obstaja, pokaže `obstaja_pravokotni` (točke v ℝ²). Decimalna števila so
točni ulomki (2,5 = 5/2); enote (cm, m) so le v docstringih; koren je `Real.sqrt`.
Lean: kot ob izrojenem oglišču (A = C ali B = C) je v Mathlibu π/2; izrek takrat še vedno velja (ena kateta je 0),
trditvi »hipotenuza je najdaljša« in »kateta je krajša od hipotenuze« pa imata zato pogoja A ≠ C, B ≠ C.
Ploščina kvadrata nad stranico je Lebesgueova mera kvadrata `Kvadrat a` s to stranico (lega ob trikotniku ni
modelirana). Pravokotnik, letev in streha so v koordinatah v ℝ².
Ni v Leanu: vrv z vozli, karirast papir in risbe; »trikotnik 2, 5, 5 je ozek in koničast« (opis oblike; dokazano je
le, da ni pravokoten); simulacija »Pitagorov izrek s kvadrati« in štetje kvadratkov ter preložitev ploščic (dokazano
je, da sta ploščini kvadratov nad katetama skupaj enaki ploščini kvadrata nad hipotenuzo); geometrijska sestava
dokaza v Bolj natančno (polaganje štirih
trikotnikov v kvadrat; dokazan je le algebrski del, da iz (a + b)² = c² + 4 · ab/2 sledi a² + b² = c²); »hipotenuza
je ravna bližnjica« kot pojasnilo (dokazano je a + b ≠ c pri 3, 4, 5 in c < a + b za vsak nerazrojen pravokotni
trikotnik); zaokroževanje »na milimeter ali centimeter, kolikor meri meter« in nasvet »nariši skico« (navodila);
merjenje hipotenuz v tabeli z ravnilom (dokazano je, da so hipotenuze 5, 10 in 13); vprašanja (»Ali velja a + b = c?«,
»ali je √34 bližje 5 ali 6«) in ponujeni odgovori kviza (dokazane so njihove razlage); »če zidar izmeri 5,83 m, se
diagonala na centimeter natančno ujema z izračunom, zato so vogali pravi« (praktična, približna trditev; dokazano je
5,825 < √34 < 5,835).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.PitagorovIzrek

open EuclideanGeometry Real

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
  [NormedAddTorsor V P]

/-! ## Izrek in obrat -/

/-- Razlaga 3 in 7, Povzetek (Pitagorov izrek in obrat): v trikotniku ABC velja a² + b² = c² (a = |BC|, b = |AC|,
c = |AB|) natanko tedaj, ko je kot pri C pravi. Smer ⇐ je izrek, smer ⇒ obrat (zidarski trik); »če enakost ne
velja, kot ni pravi« je ista ekvivalenca.
trditev: MAT-OS-8/pitagorov-izrek#pitagora
besedilo: »**7. Izrek velja tudi obratno.** Če za tri dolžine velja $a^2 + b^2 = c^2$ (in je $c$ najdaljša), je trikotnik pravokoten.« -/
theorem pitagora (A B C : P) :
    dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 ↔ ∠ A C B = π / 2 := by
  rw [← dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A C B, dist_comm B C]
  constructor <;> intro h <;> nlinarith [h]

/-- Pomožna trditev za `example`-e: za vsaka a, b ≥ 0 obstaja pravokotni trikotnik v ℝ² s pravim kotom pri C in
katetama |BC| = a, |AC| = b (C = (0, 0), B = (a, 0), A = (0, b)).
pomozno – orodje za primere izpolnljivosti (obstoj pravokotnega trikotnika z danima katetama) -/
theorem obstaja_pravokotni (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C = a ∧ dist A C = b := by
  refine ⟨!₂[0, b], !₂[a, 0], !₂[0, 0], ?_, ?_, ?_⟩
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [EuclideanSpace.inner_eq_star_dotProduct]
  · rw [EuclideanSpace.dist_eq]; simp [Real.sqrt_sq ha]
  · rw [EuclideanSpace.dist_eq]; simp [Real.sqrt_sq hb]

/-- Predpostavki `obstaja_pravokotni` se dajo izpolniti (a = 3, b = 4). -/
example : (0 : ℝ) ≤ 3 ∧ (0 : ℝ) ≤ 4 := by norm_num

/-- Pomožno: razdalja v ℝ² iz koordinat.
pomozno – orodje za račun razdalje iz koordinat -/
theorem dist_r2 (x y z w : ℝ) :
    dist (!₂[x, y] : EuclideanSpace ℝ (Fin 2)) !₂[z, w] = √((x - z) ^ 2 + (y - w) ^ 2) := by
  rw [EuclideanSpace.dist_eq]; simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]

/-- Pomožno: kot v ℝ² je pravi natanko tedaj, ko je skalarni produkt krakov 0.
pomozno – orodje za prave kote iz koordinat -/
theorem pravi_r2 (x y u v z w : ℝ) :
    ∠ (!₂[x, y] : EuclideanSpace ℝ (Fin 2)) !₂[u, v] !₂[z, w] = π / 2 ↔
      (x - u) * (z - u) + (y - v) * (w - v) = 0 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [PiLp.inner_apply, Fin.sum_univ_two, mul_comm]

/-- Pomožno: iz a, b, c > 0 z a² + b² = c² dobimo pravokotni trikotnik s temi stranicami.
pomozno – orodje za izpolnljivost predpostavk -/
theorem trikotnik_c (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a ^ 2 + b ^ 2 = c ^ 2) :
    ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C = a ∧ dist A C = b ∧ dist A B = c ∧
      A ≠ C ∧ B ≠ C := by
  obtain ⟨A, B, C, hk, h1, h2⟩ := obstaja_pravokotni a b ha.le hb.le
  refine ⟨A, B, C, hk, h1, h2, ?_, dist_pos.1 (h2 ▸ hb), dist_pos.1 (h1 ▸ ha)⟩
  have := (pitagora A B C).2 hk
  rw [h1, h2, h] at this
  exact ((pow_left_inj₀ hc.le dist_nonneg two_ne_zero).1 this).symm

/-- Pomožno: če je vsaka od dolžin a, b, c > 0 krajša od vsote drugih dveh, obstaja trikotnik s temi stranicami.
pomozno – orodje za izpolnljivost predpostavk in za obstoj trikotnika -/
theorem trikotnik (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h1 : c < a + b) (h2 : a < b + c)
    (h3 : b < a + c) : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist B C = a ∧ dist A C = b ∧ dist A B = c := by
  have hx : ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * a)) ^ 2 ≤ b ^ 2 := by
    refine sq_le_sq' ?_ ?_
    · rw [le_div_iff₀ (by positivity)]; nlinarith
    · rw [div_le_iff₀ (by positivity)]; nlinarith
  refine ⟨!₂[(a ^ 2 + b ^ 2 - c ^ 2) / (2 * a), √(b ^ 2 - ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * a)) ^ 2)], !₂[a, 0], !₂[0, 0],
    ?_, ?_, ?_⟩ <;> rw [dist_r2]
  · rw [show (a - 0) ^ 2 + (0 - 0 : ℝ) ^ 2 = a ^ 2 by ring, Real.sqrt_sq ha.le]
  · rw [sub_zero, sub_zero, Real.sq_sqrt (by linarith), add_sub_cancel, Real.sqrt_sq hb.le]
  · rw [sub_zero, Real.sq_sqrt (by linarith)]
    rw [show ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * a) - a) ^ 2 + (b ^ 2 - ((a ^ 2 + b ^ 2 - c ^ 2) / (2 * a)) ^ 2) = c ^ 2 by
      field_simp; ring, Real.sqrt_sq hc.le]

/-- Pomožno: √x = a, če je a ≥ 0 in x = a².
pomozno – orodje za korenjenje v korakih -/
theorem koren (x a : ℝ) (ha : 0 ≤ a) (h : x = a ^ 2) : √x = a := by rw [h, Real.sqrt_sq ha]

/-- Kvadrat s stranico a v ravnini ℝ × ℝ. -/
def Kvadrat (a : ℝ) : Set (ℝ × ℝ) := Set.Icc 0 a ×ˢ Set.Icc 0 a

/-- Ploščina lika: Lebesgueova mera. -/
noncomputable def ploscina (S : Set (ℝ × ℝ)) : ℝ := (MeasureTheory.volume S).toReal

/-- Pomožno: kvadrat s stranico a ≥ 0 ima ploščino a².
pomozno – ploščina kvadrata kot mera -/
theorem ploscina_kvadrata (a : ℝ) (ha : 0 ≤ a) : ploscina (Kvadrat a) = a ^ 2 := by
  rw [ploscina, Kvadrat, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc,
    ENNReal.toReal_mul, sub_zero, ENNReal.toReal_ofReal ha, sq]

/-- Razlaga 1, Povzetek in Preveri se 1: hipotenuza je najdaljša stranica: v pravokotnem trikotniku (pravi kot pri C,
A ≠ C, B ≠ C) je vsaka kateta krajša od hipotenuze.
trditev: MAT-OS-8/pitagorov-izrek#hipotenuza-najdaljsa
besedilo: »Hipotenuza je vedno najdaljša stranica trikotnika.« -/
theorem hipotenuza_najdaljsa (A B C : P) (h : ∠ A C B = π / 2) (hA : A ≠ C) (hB : B ≠ C) :
    dist B C < dist A B ∧ dist A C < dist A B := by
  have hp := (pitagora A B C).mpr h
  have ha : 0 < dist B C := dist_pos.mpr hB
  have hb : 0 < dist A C := dist_pos.mpr hA
  have hc : 0 ≤ dist A B := dist_nonneg
  constructor <;> nlinarith

/-- Predpostavke `hipotenuza_najdaljsa` se dajo izpolniti (trikotnik s katetama 3 in 4). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C < dist A B ∧ dist A C < dist A B := by
  obtain ⟨A, B, C, h, -, -, -, hA, hB⟩ := trikotnik_c 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, hipotenuza_najdaljsa A B C h hA hB⟩

/-- Razlaga 2: kvadrati nad stranicami trikotnika 3, 4, 5 imajo ploščine 9, 16 in 25 (mera lika), prvi dve skupaj dasta
tretjo; trikotnik s temi stranicami ima pravi kot.
trditev: MAT-OS-8/pitagorov-izrek#kvadrati-345
besedilo: »Kvadrat nad stranico $3$ ima ploščino $3^2 = 9$, kvadrat nad stranico $4$ ploščino $4^2 = 16$, kvadrat nad stranico $5$ pa $5^2 = 25$. Opazi: $9 + 16 = 25$.« -/
theorem kvadrati_345 (A B C : P) (ha : dist B C = 3) (hb : dist A C = 4) (hc : dist A B = 5) :
    ploscina (Kvadrat (dist B C)) = 9 ∧ ploscina (Kvadrat (dist A C)) = 16 ∧ ploscina (Kvadrat (dist A B)) = 25 ∧
      ploscina (Kvadrat (dist B C)) + ploscina (Kvadrat (dist A C)) = ploscina (Kvadrat (dist A B)) ∧
      (3 : ℝ) ^ 2 = 9 ∧ (4 : ℝ) ^ 2 = 16 ∧ (5 : ℝ) ^ 2 = 25 ∧ (9 : ℝ) + 16 = 25 ∧ ∠ A C B = π / 2 := by
  rw [← pitagora, ha, hb, hc, ploscina_kvadrata _ (by norm_num), ploscina_kvadrata _ (by norm_num),
    ploscina_kvadrata _ (by norm_num)]
  norm_num

/-- Predpostavke `kvadrati_345` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2),
    ploscina (Kvadrat (dist B C)) + ploscina (Kvadrat (dist A C)) = ploscina (Kvadrat (dist A B)) := by
  obtain ⟨A, B, C, -, ha, hb, hc, -⟩ := trikotnik_c 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, (kvadrati_345 A B C ha hb hc).2.2.2.1⟩

/-- Razlaga 2, tabela, 1. vrstica: pravokotni trikotnik s katetama 3 in 4 ima a² + b² = 9 + 16 = 25 in hipotenuzo 5.
trditev: MAT-OS-8/pitagorov-izrek#tabela-3-4
besedilo: »| $3$ | $4$ | $9 + 16 = 25$ | $5$ |« -/
theorem tabela_3_4 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 3) (hb : dist A C = 4) :
    dist B C ^ 2 + dist A C ^ 2 = 9 + 16 ∧ (9 : ℝ) + 16 = 25 ∧ dist A B = 5 := by
  refine ⟨by rw [ha, hb]; norm_num, by norm_num, ?_⟩
  have e := (pitagora A B C).2 h; rw [ha, hb] at e; nlinarith [dist_nonneg (x := A) (y := B)]

/-- Predpostavke `tabela_3_4` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = 5 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 3 4 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (tabela_3_4 A B C h ha hb).2.2⟩

/-- Razlaga 2, tabela, 2. vrstica: kateti 6 in 8, a² + b² = 36 + 64 = 100, hipotenuza 10.
trditev: MAT-OS-8/pitagorov-izrek#tabela-6-8
besedilo: »| $6$ | $8$ | $36 + 64 = 100$ | $10$ |« -/
theorem tabela_6_8 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 6) (hb : dist A C = 8) :
    dist B C ^ 2 + dist A C ^ 2 = 36 + 64 ∧ (36 : ℝ) + 64 = 100 ∧ dist A B = 10 := by
  refine ⟨by rw [ha, hb]; norm_num, by norm_num, ?_⟩
  have e := (pitagora A B C).2 h; rw [ha, hb] at e; nlinarith [dist_nonneg (x := A) (y := B)]

/-- Predpostavke `tabela_6_8` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = 10 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 6 8 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (tabela_6_8 A B C h ha hb).2.2⟩

/-- Razlaga 2, tabela, 3. vrstica: kateti 5 in 12, a² + b² = 25 + 144 = 169, hipotenuza 13.
trditev: MAT-OS-8/pitagorov-izrek#tabela-5-12
besedilo: »| $5$ | $12$ | $25 + 144 = 169$ | $13$ |« -/
theorem tabela_5_12 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 5) (hb : dist A C = 12) :
    dist B C ^ 2 + dist A C ^ 2 = 25 + 144 ∧ (25 : ℝ) + 144 = 169 ∧ dist A B = 13 := by
  refine ⟨by rw [ha, hb]; norm_num, by norm_num, ?_⟩
  have e := (pitagora A B C).2 h; rw [ha, hb] at e; nlinarith [dist_nonneg (x := A) (y := B)]

/-- Predpostavke `tabela_5_12` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = 13 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 5 12 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (tabela_5_12 A B C h ha hb).2.2⟩

/-- Razlaga 2, sklep iz tabele: v vseh treh vrsticah (kateti 3, 4; 6, 8; 5, 12) je vsota kvadratov katet kvadrat
hipotenuze: 25 = 5², 100 = 10², 169 = 13².
trditev: MAT-OS-8/pitagorov-izrek#tabela-sklep
besedilo: »V vsaki vrstici je vsota v tretjem stolpcu natanko kvadrat izmerjene hipotenuze: $25 = 5^2$, $100 = 10^2$, $169 = 13^2$.« -/
theorem tabela_sklep (A B C : P) (h : ∠ A C B = π / 2) (a b : ℝ) (ha : dist B C = a) (hb : dist A C = b)
    (hv : (a, b) = (3, 4) ∨ (a, b) = (6, 8) ∨ (a, b) = (5, 12)) :
    a ^ 2 + b ^ 2 = dist A B ^ 2 ∧ ((a, b) = (3, 4) → a ^ 2 + b ^ 2 = 25 ∧ dist A B = 5) ∧
      ((a, b) = (6, 8) → a ^ 2 + b ^ 2 = 100 ∧ dist A B = 10) ∧
      ((a, b) = (5, 12) → a ^ 2 + b ^ 2 = 169 ∧ dist A B = 13) ∧
      (25 : ℝ) = 5 ^ 2 ∧ (100 : ℝ) = 10 ^ 2 ∧ (169 : ℝ) = 13 ^ 2 := by
  refine ⟨by rw [← ha, ← hb]; exact (pitagora A B C).2 h, fun e => ?_, fun e => ?_, fun e => ?_, by norm_num, by norm_num,
    by norm_num⟩ <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
  · exact ⟨by norm_num, (tabela_3_4 A B C h ha hb).2.2⟩
  · exact ⟨by norm_num, (tabela_6_8 A B C h ha hb).2.2⟩
  · exact ⟨by norm_num, (tabela_5_12 A B C h ha hb).2.2⟩

/-- Predpostavke `tabela_sklep` se dajo izpolniti (kateti 6 in 8). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = 10 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 6 8 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, ((tabela_sklep A B C h 6 8 ha hb (by simp)).2.2.1 rfl).2⟩

/-- Razlaga 3 (izrek): v pravokotnem trikotniku s katetama a, b in hipotenuzo c je a² + b² = c².
trditev: MAT-OS-8/pitagorov-izrek#izrek
besedilo: »$$a^2 + b^2 = c^2$$« -/
theorem izrek (A B C : P) (a b c : ℝ) (ha : dist B C = a) (hb : dist A C = b) (hc : dist A B = c)
    (h : ∠ A C B = π / 2) : a ^ 2 + b ^ 2 = c ^ 2 := by
  rw [← ha, ← hb, ← hc]; exact (pitagora A B C).2 h

/-- Predpostavke `izrek` se dajo izpolniti (8, 15, 17). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 17 ∧ dist B C = 8 ∧ (8 : ℝ) ^ 2 + 15 ^ 2 = 17 ^ 2 := by
  obtain ⟨A, B, C, h, ha, hb, hc, -⟩ := trikotnik_c 8 15 17 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, ha, izrek A B C 8 15 17 ha hb hc h⟩

/-- Razlaga 3, Premisli (»hipotenuza je bližnjica«): v nerazrojenem pravokotnem trikotniku je c < a + b, torej
a + b ≠ c.
trditev: MAT-OS-8/pitagorov-izrek#bliznjica
besedilo: »hipotenuza pa je ravna bližnjica med istima ogliščema, zato je krajša« -/
theorem bliznjica (A B C : P) (h : ∠ A C B = π / 2) (hA : A ≠ C) (hB : B ≠ C) :
    dist A B < dist B C + dist A C := by
  have hp := (pitagora A B C).mpr h
  have ha : 0 < dist B C := dist_pos.mpr hB
  have hb : 0 < dist A C := dist_pos.mpr hA
  have hc : 0 ≤ dist A B := dist_nonneg
  nlinarith

/-- Predpostavke `bliznjica` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B < dist B C + dist A C := by
  obtain ⟨A, B, C, h, -, -, -, hA, hB⟩ := trikotnik_c 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, bliznjica A B C h hA hB⟩

/-- Razlaga 4 (obrazec): v trikotniku s stranicami a = BC, b = AC, c = AB je kot pri C pravi natanko tedaj, ko je
c = √(a² + b²).
trditev: MAT-OS-8/pitagorov-izrek#obrazec-hipotenuza
besedilo: »$$c = \sqrt{a^2 + b^2}$$« -/
theorem obrazec_hipotenuza (A B C : P) :
    ∠ A C B = π / 2 ↔ dist A B = √(dist B C ^ 2 + dist A C ^ 2) := by
  rw [← pitagora, eq_comm (a := dist A B), Real.sqrt_eq_iff_eq_sq (by positivity) dist_nonneg]

/-- Razlaga 5 (obrazec): v trikotniku, kjer b ni daljša od c, je kot pri C pravi natanko tedaj, ko je a = √(c² − b²).
trditev: MAT-OS-8/pitagorov-izrek#obrazec-kateta
besedilo: »$$a = \sqrt{c^2 - b^2}$$« -/
theorem obrazec_kateta (A B C : P) (hbc : dist A C ≤ dist A B) :
    ∠ A C B = π / 2 ↔ dist B C = √(dist A B ^ 2 - dist A C ^ 2) := by
  have h0 : 0 ≤ dist A B ^ 2 - dist A C ^ 2 := by nlinarith [dist_nonneg (x := A) (y := C)]
  rw [← pitagora, eq_comm (a := dist B C), Real.sqrt_eq_iff_eq_sq h0 dist_nonneg]
  constructor <;> intro h <;> linarith

/-- Predpostavka `obrazec_kateta` se da izpolniti (kateta 6, hipotenuza 10). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist B C = 8 ∧ dist B C = √(dist A B ^ 2 - dist A C ^ 2) := by
  obtain ⟨A, B, C, h, ha, hb, hc, -⟩ := trikotnik_c 8 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, ha, (obrazec_kateta A B C (by rw [hb, hc]; norm_num)).1 h⟩

/-- Razlaga 4 in Povzetek (hipotenuza): v pravokotnem trikotniku je c = √(a² + b²).
trditev: MAT-OS-8/pitagorov-izrek#hipotenuza
besedilo: »Hipotenuza: $c = \sqrt{a^2 + b^2}$.« -/
theorem hipotenuza (A B C : P) (h : ∠ A C B = π / 2) :
    dist A B = Real.sqrt (dist B C ^ 2 + dist A C ^ 2) := by
  rw [(pitagora A B C).mpr h, Real.sqrt_sq dist_nonneg]

/-- Predpostavka `hipotenuza` se da izpolniti (katete 6 in 8). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist B C = 6 ∧ dist A C = 8 ∧ dist A B = √(dist B C ^ 2 + dist A C ^ 2) := by
  obtain ⟨A, B, C, h, ha, hb, -⟩ := trikotnik_c 6 8 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, ha, hb, hipotenuza A B C h⟩

/-- Razlaga 5 in Povzetek (kateta): v pravokotnem trikotniku je a = √(c² − b²).
trditev: MAT-OS-8/pitagorov-izrek#kateta
besedilo: »Kateta: $a = \sqrt{c^2 - b^2}$.« -/
theorem kateta (A B C : P) (h : ∠ A C B = π / 2) :
    dist B C = Real.sqrt (dist A B ^ 2 - dist A C ^ 2) := by
  rw [← (pitagora A B C).mpr h, add_sub_cancel_right, Real.sqrt_sq dist_nonneg]

/-- Predpostavka `kateta` se da izpolniti (kateti 8 in 6, hipotenuza 10). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 10 ∧ dist A C = 6 ∧ dist B C = √(dist A B ^ 2 - dist A C ^ 2) := by
  obtain ⟨A, B, C, h, -, hb, hc, -⟩ := trikotnik_c 8 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, hb, kateta A B C h⟩

/-- Pogoste napake in Preveri se 1 (izrek brez pravega kota): v enakostraničnem trikotniku s stranico s > 0
a² + b² ≠ c² (s² + s² ≠ s²); to je le algebra, da noben kot ni pravi, pove `enakostranicni_60` (vsi koti π/3).
pomozno – lekcija enakosti s² + s² ≠ s² ne zapiše; splošno »drugače $a^2 + b^2$ ni enako $c^2$« dokaže pitagora, ne ta algebrski primer -/
theorem enakostranicni (s : ℝ) (hs : 0 < s) : s ^ 2 + s ^ 2 ≠ s ^ 2 := by
  intro h; nlinarith

/-- Predpostavka `enakostranicni` se da izpolniti (s = 4). -/
example := enakostranicni 4 (by norm_num)

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo (uganka z vrvjo): edina delitev 12 enot na tri cele stranice a ≤ b ≤ c, za katero je
a² + b² = c² (trikotnik s pravim kotom, glej `pitagora`), je 3, 4, 5.
trditev: MAT-OS-8/pitagorov-izrek#uganka
besedilo: »Pravi kot dobiš pri delitvi $3$, $4$, $5$« -/
theorem uganka (a b c : ℕ) (ha : 0 < a) (hab : a ≤ b) (hbc : b ≤ c) (hs : a + b + c = 12) :
    a ^ 2 + b ^ 2 = c ^ 2 ↔ a = 3 ∧ b = 4 ∧ c = 5 := by
  constructor
  · intro h
    have hc : c = 12 - a - b := by omega
    subst hc
    have : a ≤ 4 := by omega
    have : b ≤ 6 := by omega
    interval_cases a <;> interval_cases b <;> simp_all
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Predpostavke `uganka` se dajo izpolniti (3, 4, 5). -/
example := uganka 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zakaj se tega učimo: trikotnika 4, 4, 4 in 2, 5, 5 nista pravokotna (16 + 16 ≠ 16, 4 + 25 ≠ 25).
pomozno – lekcija računa 16 + 16 ≠ 16, 4 + 25 ≠ 25 ne zapiše; trikotnika le opiše (enakostraničen, ozek in koničast) -/
theorem nista_pravokotna : (4 : ℝ) ^ 2 + 4 ^ 2 ≠ 4 ^ 2 ∧ (2 : ℝ) ^ 2 + 5 ^ 2 ≠ 5 ^ 2 := by norm_num

/-- Pomožno za `enakostranicni_60`: če so vse tri stranice 4, je kot pri srednjem oglišču π/3 (kosinusni izrek).
pomozno – orodje za enakostranicni_60 (kosinusni izrek) -/
theorem kot_60 (A B C : P) (h1 : dist A B = 4) (h2 : dist B C = 4) (h3 : dist A C = 4) :
    ∠ A B C = π / 3 := by
  have h := dist_sq_eq_dist_sq_add_dist_sq_sub_two_mul_dist_mul_dist_mul_cos_angle A B C
  rw [h1, h3, dist_comm C B, h2] at h
  have hc : Real.cos (∠ A B C) = Real.cos (π / 3) := by rw [Real.cos_pi_div_three]; linarith
  exact Real.injOn_cos ⟨angle_nonneg _ _ _, angle_le_pi _ _ _⟩
    ⟨by positivity, by linarith [Real.pi_pos]⟩ hc

/-- Zakaj se tega učimo: v enakostraničnem trikotniku 4, 4, 4 merijo vsi trije koti 60° (π/3), po kosinusnem
izreku; noben ni pravi.
trditev: MAT-OS-8/pitagorov-izrek#enakostranicni-60
besedilo: »Trikotnik $4$, $4$, $4$ je enakostraničen, vsi njegovi koti merijo $60^\circ$.« -/
theorem enakostranicni_60 (A B C : P) (h1 : dist A B = 4) (h2 : dist B C = 4) (h3 : dist A C = 4) :
    ∠ B A C = π / 3 ∧ ∠ A B C = π / 3 ∧ ∠ A C B = π / 3 := by
  refine ⟨kot_60 B A C (by rw [dist_comm]; exact h1) h3 h2, kot_60 A B C h1 h2 h3,
    kot_60 A C B h3 (by rw [dist_comm]; exact h2) h1⟩

/-- Predpostavke `kot_60` in `enakostranicni_60` se dajo izpolniti: (0, 0), (4, 0), (2, 2√3) v ℝ². -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ B A C = π / 3 ∧ ∠ A B C = π / 3 ∧ ∠ A C B = π / 3 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 4 4 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, enakostranicni_60 A B C hc ha hb⟩

/-- Zakaj se tega učimo, Razlaga 7 in Preveri se 5 (zidarji, okvir): 60² + 80² = 3600 + 6400 = 10 000 = 100²
in √10 000 = 100 (ne 60 + 80 = 140).
trditev: MAT-OS-8/pitagorov-izrek#zidarji
besedilo: »$60^2 + 80^2 = 3600 + 6400 = 10\,000 = 100^2$« -/
theorem zidarji :
    (60 : ℝ) ^ 2 + 80 ^ 2 = 3600 + 6400 ∧ (3600 : ℝ) + 6400 = 10000 ∧ (10000 : ℝ) = 100 ^ 2 ∧
      Real.sqrt 10000 = 100 ∧ (60 : ℝ) + 80 = 140 :=
  ⟨by norm_num, by norm_num, by norm_num,
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num), by norm_num⟩

/-- Zakaj se tega učimo in Razlaga 7: vogal z odmerjenima 60 cm in 80 cm ter razdaljo 100 cm med oznakama je
pravi (obrat izreka).
trditev: MAT-OS-8/pitagorov-izrek#zidarski-vogal
besedilo: »Na eni steni odmerijo $60\,\text{cm}$, na drugi $80\,\text{cm}$. Če je razdalja med oznakama natanko $100\,\text{cm}$, je vogal pravi.« -/
theorem zidarski_vogal (A B C : P) (ha : dist B C = 60) (hb : dist A C = 80) (hc : dist A B = 100) :
    ∠ A C B = π / 2 := by
  rw [← pitagora, ha, hb, hc]; norm_num

/-- Predpostavke `zidarski_vogal` se dajo izpolniti (pravokotni trikotnik s katetama 60 in 80; hipotenuza je
po `hipotenuza` √10 000 = 100). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 100 ∧ ∠ A C B = π / 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 60 80 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, zidarski_vogal A B C ha hb hc⟩

/-! ## Razlaga: številke -/

/-- Razlaga 2 (kvadrati nad 3, 4, 5 in tabela): 3² + 4² = 9 + 16 = 25 = 5², 36 + 64 = 100 = 10²,
25 + 144 = 169 = 13².
trditev: MAT-OS-8/pitagorov-izrek#tabela
besedilo: »| $3$ | $4$ | $9 + 16 = 25$ | $5$ | | $6$ | $8$ | $36 + 64 = 100$ | $10$ | | $5$ | $12$ | $25 + 144 = 169$ | $13$ | V vsaki vrstici je vsota v tretjem stolpcu natanko kvadrat izmerjene hipotenuze: $25 = 5^2$, $100 = 10^2$, $169 = 13^2$.« -/
theorem tabela :
    (3 : ℝ) ^ 2 + 4 ^ 2 = 9 + 16 ∧ (9 : ℝ) + 16 = 25 ∧ (25 : ℝ) = 5 ^ 2 ∧
    (6 : ℝ) ^ 2 + 8 ^ 2 = 36 + 64 ∧ (36 : ℝ) + 64 = 100 ∧ (100 : ℝ) = 10 ^ 2 ∧
    (5 : ℝ) ^ 2 + 12 ^ 2 = 25 + 144 ∧ (25 : ℝ) + 144 = 169 ∧ (169 : ℝ) = 13 ^ 2 := by norm_num

/-- Razlaga 3, Premisli in Preveri se 1: pri 3, 4, 5 je 3 + 4 = 7 ≠ 5.
trditev: MAT-OS-8/pitagorov-izrek#vsota-dolzin
besedilo: »Ne velja: $3 + 4 = 7$, hipotenuza pa meri le $5$.« -/
theorem vsota_dolzin : (3 : ℝ) + 4 = 7 ∧ (3 : ℝ) + 4 ≠ 5 := by norm_num

/-- Razlaga 4, Preveri: kateti 6 in 8 dasta c² = 100 in c = √100 = 10 (za vsak tak pravokotni trikotnik).
trditev: MAT-OS-8/pitagorov-izrek#razlaga4
besedilo: »$c^2 = 100$, $c = \sqrt{100} = 10$« -/
theorem razlaga4 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 6) (hb : dist A C = 8) :
    dist A B ^ 2 = 100 ∧ dist A B = 10 := by
  have hp := (pitagora A B C).mpr h
  rw [ha, hb] at hp
  refine ⟨by linarith, ?_⟩
  rw [hipotenuza A B C h, ha, hb]
  exact (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)

/-- Predpostavke `razlaga4` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B ^ 2 = 100 ∧ dist A B = 10 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 6 8 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, razlaga4 A B C h ha hb⟩

/-- Razlaga 5, Premisli: s hipotenuzo 10 in kateto 6 je druga kateta 8 (10² − 6² = 64), torej ne 12.
trditev: MAT-OS-8/pitagorov-izrek#razlaga5-premisli
besedilo: »Račun to potrdi: $10^2 - 6^2 = 64$, druga kateta meri $8\,\text{cm}$.« -/
theorem razlaga5_premisli (A B C : P) (h : ∠ A C B = π / 2) (hc : dist A B = 10) (hb : dist A C = 6) :
    dist B C = 8 := by
  rw [kateta A B C h, hc, hb]
  calc Real.sqrt ((10 : ℝ) ^ 2 - 6 ^ 2) = Real.sqrt 64 := by norm_num
    _ = 8 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)

/-- Predpostavke `razlaga5_premisli` se dajo izpolniti (kateti 8 in 6). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C = 8 := by
  obtain ⟨A, B, C, h, -, hb, hc, -⟩ := trikotnik_c 8 6 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, razlaga5_premisli A B C h hc hb⟩

/-- Razlaga 5, Preveri: hipotenuza 13, kateta 12, druga kateta √(169 − 144) = √25 = 5.
trditev: MAT-OS-8/pitagorov-izrek#razlaga5-preveri
besedilo: »$\sqrt{169 - 144} = \sqrt{25} = 5$« -/
theorem razlaga5_preveri (A B C : P) (h : ∠ A C B = π / 2) (hc : dist A B = 13) (hb : dist A C = 12) :
    dist B C = 5 := by
  rw [kateta A B C h, hc, hb]
  calc Real.sqrt ((13 : ℝ) ^ 2 - 12 ^ 2) = Real.sqrt (169 - 144) := by norm_num
    _ = Real.sqrt 25 := by norm_num
    _ = 5 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)

/-- Predpostavke `razlaga5_preveri` se dajo izpolniti (kateti 5 in 12). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C = 5 := by
  obtain ⟨A, B, C, h, -, hb, hc, -⟩ := trikotnik_c 5 12 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, razlaga5_preveri A B C h hc hb⟩

/-- Razlaga 6 in Povzetek: kateti 1 in 1 dasta c = √2, ki je iracionalen; c ≈ 1,41 (1,41 < √2 < 1,415).
trditev: MAT-OS-8/pitagorov-izrek#koren2
besedilo: »Pri katetah $1$ in $1$ dobimo $c^2 = 2$ in $c = \sqrt{2}$. To je iracionalno število, zato ga zapišemo približno: $c \approx 1{,}41$.« -/
theorem koren2 :
    Real.sqrt ((1 : ℝ) ^ 2 + 1 ^ 2) = Real.sqrt 2 ∧ Irrational (Real.sqrt 2) ∧
      (141 : ℝ) / 100 < Real.sqrt 2 ∧ Real.sqrt 2 < 1415 / 1000 :=
  ⟨by norm_num, irrational_sqrt_two, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Razlaga 6, Preveri: kateti 1 in 2 dasta c = √5, in ker je 4 < 5 < 9, je 2 < √5 < 3.
trditev: MAT-OS-8/pitagorov-izrek#koren5
besedilo: »$c = \sqrt{5}$; ker je $4 < 5 < 9$, je $c$ med $2$ in $3$.« -/
theorem koren5 : Real.sqrt ((1 : ℝ) ^ 2 + 2 ^ 2) = Real.sqrt 5 ∧ (2 : ℝ) < Real.sqrt 5 ∧ Real.sqrt 5 < 3 :=
  ⟨by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Razlaga 7, Preveri in Preveri se 1: trikotnik 4, 5, 6 nima pravega kota (16 + 25 = 41 ≠ 36 = 6²); za vsak
trikotnik s temi stranicami (c = 6 nasproti C) noben kot ni pravi (pri A: 5² + 6² ≠ 4², pri B: 4² + 6² ≠ 5²).
trditev: MAT-OS-8/pitagorov-izrek#trikotnik456
besedilo: »ne, ker je $16 + 25 = 41$, $6^2$ pa je $36$.« -/
theorem trikotnik456 (A B C : P) (ha : dist B C = 4) (hb : dist A C = 5) (hc : dist A B = 6) :
    (16 : ℝ) + 25 = 41 ∧ (6 : ℝ) ^ 2 = 36 ∧ ∠ A C B ≠ π / 2 ∧ ∠ B A C ≠ π / 2 ∧ ∠ A B C ≠ π / 2 := by
  refine ⟨by norm_num, by norm_num, ?_, ?_, ?_⟩
  · rw [ne_eq, ← pitagora, ha, hb, hc]; norm_num
  · rw [ne_eq, ← pitagora B C A, dist_comm C A, dist_comm B A, ha, hb, hc]; norm_num
  · rw [ne_eq, ← pitagora A C B, dist_comm C B, ha, hb, hc]; norm_num

/-- Predpostavke `trikotnik456` se dajo izpolniti: trikotnik s stranicami 4, 5, 6 v ℝ²
(C = (0, 0), B = (4, 0), A = (5/8, 15√7/8)). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 6 ∧ ∠ A C B ≠ π / 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 4 5 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, (trikotnik456 A B C ha hb hc).2.2.1⟩

/-! ## Rešeni primeri -/

/-- Primer 1 (obrazec): v pravokotniku širine a in višine b (vogali (0, 0), (a, 0), (a, b), (0, b)) leži letev od vogala
(0, 0) do nasprotnega vogala (a, b) nasproti pravega kota in meri c = √(a² + b²).
trditev: MAT-OS-8/pitagorov-izrek#letev
besedilo: »Letev je hipotenuza: $c = \sqrt{a^2 + b^2}$« -/
theorem letev (a b : ℝ) :
    ∠ (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, 0] !₂[a, b] = π / 2 ∧
      dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, b] = √(a ^ 2 + b ^ 2) :=
  ⟨by rw [pravi_r2]; ring, by rw [dist_r2]; congr 1; ring⟩

/-- Primer 1, korak 2: kvadrata katet sta 80² = 6400 in 150² = 22 500.
trditev: MAT-OS-8/pitagorov-izrek#primer1-kvadrata
besedilo: »Kvadrata katet: $80^2 = 6400$ in $150^2 = 22\,500$.« -/
theorem primer1_kvadrata (A B C : P) (ha : dist B C = 80) (hb : dist A C = 150) :
    dist B C ^ 2 = 80 ^ 2 ∧ (80 : ℝ) ^ 2 = 6400 ∧ dist A C ^ 2 = 150 ^ 2 ∧ (150 : ℝ) ^ 2 = 22500 := by
  rw [ha, hb]; norm_num

/-- Predpostavke `primer1_kvadrata` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C ^ 2 = 80 ^ 2 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 80 150 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer1_kvadrata A B C ha hb).1⟩

/-- Primer 1, korak 3: c² = 6400 + 22 500 = 28 900.
trditev: MAT-OS-8/pitagorov-izrek#primer1-vsota
besedilo: »Seštejemo, ker iščemo hipotenuzo: $c^2 = 6400 + 22\,500 = 28\,900$.« -/
theorem primer1_vsota (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 80) (hb : dist A C = 150) :
    dist A B ^ 2 = 6400 + 22500 ∧ (6400 : ℝ) + 22500 = 28900 := by
  rw [← (pitagora A B C).2 h, ha, hb]; norm_num

/-- Predpostavke `primer1_vsota` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B ^ 2 = 6400 + 22500 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 80 150 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer1_vsota A B C h ha hb).1⟩

/-- Primer 1, korak 4: iz c² = 28 900 in c ≥ 0 sledi natanko c = √28 900 = 170.
trditev: MAT-OS-8/pitagorov-izrek#primer1-koren
besedilo: »Korenimo, ker iščemo $c$ in ne $c^2$: $c = \sqrt{28\,900} = 170\,\text{cm}$.« -/
theorem primer1_koren (c : ℝ) (hc : 0 ≤ c) :
    (c ^ 2 = 28900 ↔ c = √28900) ∧ √(28900 : ℝ) = 170 := by
  refine ⟨?_, koren _ _ (by norm_num) (by norm_num)⟩
  rw [eq_comm (a := c), Real.sqrt_eq_iff_eq_sq (by norm_num) hc, eq_comm]

/-- Predpostavka `primer1_koren` se da izpolniti. -/
example := primer1_koren 170 (by norm_num)

/-- Primer 1 (poševna letev): kateti 80 in 150; 80² = 6400, 150² = 22 500, c² = 28 900, c = √28 900 = 170, kar je
več od vsake katete.
trditev: MAT-OS-8/pitagorov-izrek#primer1
besedilo: »$c = \sqrt{28\,900} = 170\,\text{cm}$. 5. Preverimo smiselnost: $170\,\text{cm}$ je več kot vsaka kateta, kot mora biti.« -/
theorem primer1 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 80) (hb : dist A C = 150) :
    dist A B = 170 ∧ (80 : ℝ) < 170 ∧ (150 : ℝ) < 170 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc dist A B = Real.sqrt (80 ^ 2 + 150 ^ 2) := by rw [hipotenuza A B C h, ha, hb]
    _ = Real.sqrt (6400 + 22500) := by norm_num
    _ = Real.sqrt 28900 := by norm_num
    _ = 170 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)

/-- Predpostavke `primer1` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = 170 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 80 150 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer1 A B C h ha hb).1⟩

/-- Primer 2 (obrazec): v pravokotnem trikotniku s hipotenuzo c in kateto a je druga kateta b = √(c² − a²).
trditev: MAT-OS-8/pitagorov-izrek#lestev
besedilo: »Iščemo kateto: $b = \sqrt{c^2 - a^2}$« -/
theorem lestev (A B C : P) (a b c : ℝ) (h : ∠ A C B = π / 2) (ha : dist A C = a) (hb : dist B C = b)
    (hc : dist A B = c) : b = √(c ^ 2 - a ^ 2) := by rw [← ha, ← hb, ← hc]; exact kateta A B C h

/-- Predpostavke `lestev` se dajo izpolniti (a = 0,7, b = 2,4, c = 2,5). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 5 / 2 ∧ dist B C = 24 / 10 ∧ (24 / 10 : ℝ) = √((5 / 2) ^ 2 - (7 / 10) ^ 2) := by
  obtain ⟨A, B, C, h, hb, ha, hc, -⟩ := trikotnik_c (24 / 10) (7 / 10) (5 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, hb, lestev A B C _ _ _ h ha hb hc⟩

/-- Primer 2, korak 3: kvadrata hipotenuze in znane katete sta 2,5² = 6,25 in 0,7² = 0,49.
trditev: MAT-OS-8/pitagorov-izrek#primer2-kvadrata
besedilo: »Kvadrata: $2{,}5^2 = 6{,}25$ in $0{,}7^2 = 0{,}49$.« -/
theorem primer2_kvadrata (A B C : P) (hc : dist A B = 2.5) (ha : dist A C = 0.7) :
    dist A B ^ 2 = 2.5 ^ 2 ∧ (2.5 : ℝ) ^ 2 = 6.25 ∧ dist A C ^ 2 = 0.7 ^ 2 ∧ (0.7 : ℝ) ^ 2 = 0.49 := by
  rw [hc, ha]; norm_num

/-- Predpostavke `primer2_kvadrata` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B ^ 2 = 2.5 ^ 2 := by
  obtain ⟨A, B, C, h, hb, ha, hc, -⟩ := trikotnik_c 2.4 0.7 2.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer2_kvadrata A B C hc ha).1⟩

/-- Primer 2, korak 4: b² = 6,25 − 0,49 = 5,76.
trditev: MAT-OS-8/pitagorov-izrek#primer2-razlika
besedilo: »Odštejemo, ker iščemo kateto: $b^2 = 6{,}25 - 0{,}49 = 5{,}76$.« -/
theorem primer2_razlika (A B C : P) (h : ∠ A C B = π / 2) (hc : dist A B = 2.5) (ha : dist A C = 0.7) :
    dist B C ^ 2 = 6.25 - 0.49 ∧ (6.25 : ℝ) - 0.49 = 5.76 := by
  have e := (pitagora A B C).2 h
  rw [hc, ha] at e
  exact ⟨by norm_num at e ⊢; linarith, by norm_num⟩

/-- Predpostavke `primer2_razlika` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C ^ 2 = 6.25 - 0.49 := by
  obtain ⟨A, B, C, h, hb, ha, hc, -⟩ := trikotnik_c 2.4 0.7 2.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer2_razlika A B C h hc ha).1⟩

/-- Primer 2, korak 5: iz b² = 5,76 in b ≥ 0 sledi natanko b = √5,76 = 2,4.
trditev: MAT-OS-8/pitagorov-izrek#primer2-koren
besedilo: »Korenimo: $b = \sqrt{5{,}76} = 2{,}4\,\text{m}$.« -/
theorem primer2_koren (b : ℝ) (hb : 0 ≤ b) : (b ^ 2 = 5.76 ↔ b = √5.76) ∧ √(5.76 : ℝ) = 2.4 := by
  refine ⟨?_, koren _ _ (by norm_num) (by norm_num)⟩
  rw [eq_comm (a := b), Real.sqrt_eq_iff_eq_sq (by norm_num) hb, eq_comm]

/-- Predpostavka `primer2_koren` se da izpolniti. -/
example := primer2_koren 2.4 (by norm_num)

/-- Primer 2 (lestev): hipotenuza 2,5, kateta 0,7; 2,5² = 6,25, 0,7² = 0,49, b² = 6,25 − 0,49 = 5,76,
b = √5,76 = 2,4.
trditev: MAT-OS-8/pitagorov-izrek#primer2
besedilo: »Odgovor: lestev sega $2{,}4\,\text{m}$ visoko.« -/
theorem primer2 (A B C : P) (h : ∠ A C B = π / 2) (hc : dist A B = 5 / 2) (ha : dist A C = 7 / 10) :
    dist B C = 24 / 10 := by
  calc dist B C = Real.sqrt ((5 / 2) ^ 2 - (7 / 10) ^ 2) := by rw [kateta A B C h, hc, ha]
    _ = Real.sqrt (625 / 100 - 49 / 100) := by norm_num
    _ = Real.sqrt (576 / 100) := by norm_num
    _ = 24 / 10 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)

/-- Predpostavke `primer2` se dajo izpolniti (kateti 2,4 in 0,7). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C = 24 / 10 := by
  obtain ⟨A, B, C, h, -, hb, hc, -⟩ := trikotnik_c (24 / 10) (7 / 10) (5 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, primer2 A B C h hc hb⟩

/-- Primer 3 (obrazec): hiša širine s ima vrh levega zidu v (0, 0), desnega v (s, 0) in sleme v (s/2, b); del trama od
slemena do roba zida meri √(a² + b²), kjer je a = s/2 polovica širine, ves tram s previsom p pa √(a² + b²) + p: točka
trama, ki je za p oddaljena čez rob, je od slemena oddaljena toliko.
trditev: MAT-OS-8/pitagorov-izrek#tram
besedilo: »Del trama do roba zida: $c = \sqrt{a^2 + b^2}$, kjer je $a$ polovica širine hiše. Nato prištejemo previs.« -/
theorem tram (s b p : ℝ) (T : EuclideanSpace ℝ (Fin 2)) (hT : Wbtw ℝ !₂[s / 2, b] !₂[0, 0] T)
    (hd : dist !₂[0, 0] T = p) :
    dist (!₂[s / 2, b] : EuclideanSpace ℝ (Fin 2)) !₂[0, 0] = √((s / 2) ^ 2 + b ^ 2) ∧
      dist (!₂[s / 2, b] : EuclideanSpace ℝ (Fin 2)) T = √((s / 2) ^ 2 + b ^ 2) + p := by
  have e : dist (!₂[s / 2, b] : EuclideanSpace ℝ (Fin 2)) !₂[0, 0] = √((s / 2) ^ 2 + b ^ 2) := by
    rw [dist_r2, sub_zero, sub_zero]
  exact ⟨e, by rw [← hT.dist_add_dist, e, hd]⟩

/-- Pomožno: točka (−0,576; −0,168) leži na premici tramu, 0,6 čez rob zida (0, 0).
pomozno – orodje za izpolnljivost predpostavk o koncu tramu -/
theorem konec_tramu : Wbtw ℝ (!₂[9.6 / 2, 1.4] : EuclideanSpace ℝ (Fin 2)) !₂[0, 0] !₂[-0.576, -0.168] ∧
    dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[-0.576, -0.168] = 0.6 := by
  constructor
  · refine ⟨25 / 28, by norm_num, ?_⟩
    ext i; fin_cases i <;> simp [AffineMap.lineMap_apply] <;> norm_num
  · rw [dist_r2]; exact koren _ _ (by norm_num) (by norm_num)

/-- Predpostavke `tram` se dajo izpolniti (hiša 9,6, sleme 1,4, previs 0,6). -/
example := tram 9.6 1.4 0.6 (!₂[-0.576, -0.168]) konec_tramu.1 konec_tramu.2

/-- Primer 3, korak 1: če je M razpolovišče širine LD = 9,6, je vodoravna kateta LM = 9,6 : 2 = 4,8.
trditev: MAT-OS-8/pitagorov-izrek#primer3-polovica
besedilo: »Sleme je na sredini, zato je vodoravna kateta polovica širine: $a = 9{,}6 : 2 = 4{,}8\,\text{m}$.« -/
theorem primer3_polovica (L D : P) (h : dist L D = 9.6) :
    dist L (midpoint ℝ L D) = 9.6 / 2 ∧ (9.6 : ℝ) / 2 = 4.8 := by
  rw [dist_left_midpoint, h]; norm_num

/-- Predpostavka `primer3_polovica` se da izpolniti. -/
example := primer3_polovica (0 : ℝ) 9.6 (by simp [Real.dist_eq]; norm_num)

/-- Primer 3, korak 2: rob zida (0, 0), sleme (4,8; 1,4), točka pod slemenom (4,8; 0): navpična kateta je višina slemena
1,4, pravi kot je v točki pod slemenom.
trditev: MAT-OS-8/pitagorov-izrek#primer3-kateta
besedilo: »Navpična kateta je višina slemena, $b = 1{,}4\,\text{m}$. Pravi kot je pod slemenom, kjer se navpičnica sreča z vodoravnico.« -/
theorem primer3_kateta :
    dist (!₂[4.8, 1.4] : EuclideanSpace ℝ (Fin 2)) !₂[4.8, 0] = 1.4 ∧
      ∠ (!₂[4.8, 1.4] : EuclideanSpace ℝ (Fin 2)) !₂[4.8, 0] !₂[0, 0] = π / 2 :=
  ⟨by rw [dist_r2]; exact koren _ _ (by norm_num) (by norm_num), by rw [pravi_r2]; norm_num⟩

/-- Primer 3, korak 3: kvadrata katet sta 4,8² = 23,04 in 1,4² = 1,96.
trditev: MAT-OS-8/pitagorov-izrek#primer3-kvadrata
besedilo: »Kvadrata: $4{,}8^2 = 23{,}04$ in $1{,}4^2 = 1{,}96$.« -/
theorem primer3_kvadrata (A B C : P) (ha : dist B C = 4.8) (hb : dist A C = 1.4) :
    dist B C ^ 2 = 4.8 ^ 2 ∧ (4.8 : ℝ) ^ 2 = 23.04 ∧ dist A C ^ 2 = 1.4 ^ 2 ∧ (1.4 : ℝ) ^ 2 = 1.96 := by
  rw [ha, hb]; norm_num

/-- Predpostavke `primer3_kvadrata` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C ^ 2 = 4.8 ^ 2 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 4.8 1.4 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer3_kvadrata A B C ha hb).1⟩

/-- Primer 3, korak 4: c² = 23,04 + 1,96 = 25, zato c = √25 = 5.
trditev: MAT-OS-8/pitagorov-izrek#primer3-hipotenuza
besedilo: »$c^2 = 23{,}04 + 1{,}96 = 25$, zato $c = \sqrt{25} = 5\,\text{m}$.« -/
theorem primer3_hipotenuza (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 4.8) (hb : dist A C = 1.4) :
    dist A B ^ 2 = 23.04 + 1.96 ∧ (23.04 : ℝ) + 1.96 = 25 ∧ dist A B = √25 ∧ √(25 : ℝ) = 5 := by
  have h5 : √(25 : ℝ) = 5 := koren _ _ (by norm_num) (by norm_num)
  have e : dist A B ^ 2 = 25 := by rw [← (pitagora A B C).2 h, ha, hb]; norm_num
  exact ⟨by rw [e]; norm_num, by norm_num, by rw [← e, Real.sqrt_sq dist_nonneg], h5⟩

/-- Predpostavke `primer3_hipotenuza` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = √25 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 4.8 1.4 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer3_hipotenuza A B C h ha hb).2.2.1⟩

/-- Primer 3, korak 5: ves tram od slemena (4,8; 1,4) do konca T, ki je v smeri tramu 0,6 čez rob zida (0, 0), meri
5 + 0,6 = 5,6.
trditev: MAT-OS-8/pitagorov-izrek#primer3-previs
besedilo: »Prištejemo previs, ki ni del trikotnika: $5 + 0{,}6 = 5{,}6\,\text{m}$.« -/
theorem primer3_previs (T : EuclideanSpace ℝ (Fin 2)) (hT : Wbtw ℝ !₂[9.6 / 2, 1.4] !₂[0, 0] T)
    (hd : dist !₂[0, 0] T = 0.6) :
    dist (!₂[9.6 / 2, 1.4] : EuclideanSpace ℝ (Fin 2)) T = 5 + 0.6 ∧ (5 : ℝ) + 0.6 = 5.6 := by
  rw [(tram 9.6 1.4 0.6 T hT hd).2, koren ((9.6 / 2) ^ 2 + 1.4 ^ 2) 5 (by norm_num) (by norm_num)]
  norm_num

/-- Predpostavke `primer3_previs` se dajo izpolniti. -/
example := primer3_previs (!₂[-0.576, -0.168]) konec_tramu.1 konec_tramu.2

/-- Primer 3 (strešni tram): a = 9,6 : 2 = 4,8, b = 1,4; 4,8² = 23,04, 1,4² = 1,96, c² = 25, c = 5; tram
5 + 0,6 = 5,6.
trditev: MAT-OS-8/pitagorov-izrek#primer3
besedilo: »$c^2 = 23{,}04 + 1{,}96 = 25$, zato $c = \sqrt{25} = 5\,\text{m}$. 5. Prištejemo previs, ki ni del trikotnika: $5 + 0{,}6 = 5{,}6\,\text{m}$.« -/
theorem primer3 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 96 / 10 / 2) (hb : dist A C = 14 / 10) :
    (96 : ℝ) / 10 / 2 = 48 / 10 ∧ dist A B = 5 ∧ dist A B + 6 / 10 = 56 / 10 := by
  have hc : dist A B = 5 := by
    calc dist A B = Real.sqrt ((48 / 10) ^ 2 + (14 / 10) ^ 2) := by
          rw [hipotenuza A B C h, ha, hb]; norm_num
      _ = Real.sqrt (2304 / 100 + 196 / 100) := by norm_num
      _ = Real.sqrt 25 := by norm_num
      _ = 5 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  exact ⟨by norm_num, hc, by rw [hc]; norm_num⟩

/-- Predpostavke `primer3` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B + 6 / 10 = 56 / 10 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni (96 / 10 / 2) (14 / 10) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer3 A B C h ha hb).2.2⟩

/-- Primer 4 (obrazec): diagonala od (0, 0) do (a, b) razdeli pravokotnik z oglišči (0, 0), (a, 0), (a, b), (0, b) na
trikotnika s pravima kotoma v (a, 0) in (0, b) in stranicama a, b; zato meri c = √(a² + b²).
trditev: MAT-OS-8/pitagorov-izrek#diagonala
besedilo: »Diagonala razdeli pravokotnik na dva pravokotna trikotnika, zato je $c = \sqrt{a^2 + b^2}$.« -/
theorem diagonala (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ∠ (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, 0] !₂[a, b] = π / 2 ∧
      ∠ (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[0, b] !₂[a, b] = π / 2 ∧
      dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, 0] = a ∧ dist (!₂[a, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, b] = b ∧
      dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[0, b] = b ∧ dist (!₂[0, b] : EuclideanSpace ℝ (Fin 2)) !₂[a, b] = a ∧
      dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, b] = √(a ^ 2 + b ^ 2) := by
  refine ⟨by rw [pravi_r2]; ring, by rw [pravi_r2]; ring, ?_, ?_, ?_, ?_, (letev a b).2⟩ <;> rw [dist_r2]
  · exact koren _ _ ha (by ring)
  · exact koren _ _ hb (by ring)
  · exact koren _ _ hb (by ring)
  · exact koren _ _ ha (by ring)

/-- Predpostavki `diagonala` se dasta izpolniti (uta 3 × 5). -/
example := diagonala 3 5 (by norm_num) (by norm_num)

/-- Primer 4, korak 2: c² = 3² + 5² = 9 + 25 = 34.
trditev: MAT-OS-8/pitagorov-izrek#primer4-vsota
besedilo: »$c^2 = 3^2 + 5^2 = 9 + 25 = 34$.« -/
theorem primer4_vsota (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 3) (hb : dist A C = 5) :
    dist A B ^ 2 = 3 ^ 2 + 5 ^ 2 ∧ (3 : ℝ) ^ 2 + 5 ^ 2 = 9 + 25 ∧ (9 : ℝ) + 25 = 34 := by
  rw [← (pitagora A B C).2 h, ha, hb]; norm_num

/-- Predpostavke `primer4_vsota` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B ^ 2 = 3 ^ 2 + 5 ^ 2 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 3 5 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer4_vsota A B C h ha hb).1⟩

/-- Primer 4 (uta 3 m × 5 m): c² = 3² + 5² = 9 + 25 = 34; 25 < 34 < 36, zato 5 < √34 < 6, bližje 6
(√34 > 5,5); c ≈ 5,83 (5,825 < √34 < 5,835) in 5,83² = 33,9889.
trditev: MAT-OS-8/pitagorov-izrek#primer4
besedilo: »$c \approx 5{,}83\,\text{m}$. Ker je $25 < 34 < 36$, leži koren med $5$ in $6$, bližje $6$. Preizkus: $5{,}83^2 = 33{,}9889$« -/
theorem primer4 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 3) (hb : dist A C = 5) :
    dist A B = Real.sqrt 34 ∧ (5 : ℝ) < Real.sqrt 34 ∧ Real.sqrt 34 < 6 ∧ (55 : ℝ) / 10 < Real.sqrt 34 ∧
      (5825 : ℝ) / 1000 < Real.sqrt 34 ∧ Real.sqrt 34 < 5835 / 1000 ∧ ((583 : ℝ) / 100) ^ 2 = 339889 / 10000 := by
  refine ⟨?_, (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num),
    (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num), by norm_num⟩
  calc dist A B = Real.sqrt (3 ^ 2 + 5 ^ 2) := by rw [hipotenuza A B C h, ha, hb]
    _ = Real.sqrt (9 + 25) := by norm_num
    _ = Real.sqrt 34 := by norm_num

/-- Predpostavke `primer4` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = √34 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 3 5 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (primer4 A B C h ha hb).1⟩

/-! ## Pogoste napake -/

/-- Pogoste napake (hipotenuza na napačnem mestu): obstaja pravokotni trikotnik s stranicama 5 in 13, v katerem 13 ni
kateta, ampak hipotenuza (tretja stranica je 12); hipotenuza je vedno stranica nasproti pravega kota, pri katerem koli
oglišču je ta: njen kvadrat je vsota kvadratov drugih dveh.
trditev: MAT-OS-8/pitagorov-izrek#nasproti-pravega-kota
besedilo: »Napaka je v tem, da $13$ ni nujno kateta. Najprej poišči pravi kot; stranica nasproti njega je $c$, ne glede na to, kako je narisana ali katera je podana zadnja.« -/
theorem nasproti_pravega_kota :
    (∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A C = 5 ∧ dist A B = 13 ∧ dist B C = 12) ∧
      ∀ A B C : P, (∠ A C B = π / 2 → dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2) ∧
        (∠ B A C = π / 2 → dist B C ^ 2 = dist A B ^ 2 + dist A C ^ 2) ∧
        (∠ A B C = π / 2 → dist A C ^ 2 = dist A B ^ 2 + dist B C ^ 2) := by
  constructor
  · obtain ⟨A, B, C, h, ha, hb, hc, -⟩ := trikotnik_c 12 5 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    exact ⟨A, B, C, h, hb, hc, ha⟩
  · intro A B C
    refine ⟨fun h => ((pitagora A B C).2 h).symm, fun h => ?_, fun h => ?_⟩
    · have := (pitagora B C A).2 h; rw [dist_comm C A, dist_comm B A] at this; linarith
    · have := (pitagora A C B).2 h; rw [dist_comm C B] at this; linarith

/-- Predpostavke v sklepu `nasproti_pravega_kota` se dajo izpolniti (3, 4, 5). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 := by
  obtain ⟨A, B, C, h, -⟩ := obstaja_pravokotni 3 4 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (nasproti_pravega_kota.2 A B C).1 h⟩

/-- Pogoste napake (hipotenuza na napačnem mestu, seštevanje pri kateti): če je 13 hipotenuza in 5 kateta, je
druga kateta 12, napačni √(5² + 13²) = √194 pa je večji od 13 (13² + 5² = 194).
trditev: MAT-OS-8/pitagorov-izrek#napacna-hipotenuza
besedilo: »Učenec po navadi sešteje: $13^2 + 5^2 = 194$. Tako dobi kateto, daljšo od hipotenuze, kar je nemogoče.« -/
theorem napacna_hipotenuza (A B C : P) (h : ∠ A C B = π / 2) (hc : dist A B = 13) (hb : dist A C = 5) :
    dist B C = 12 ∧ (13 : ℝ) ^ 2 + 5 ^ 2 = 194 ∧ (13 : ℝ) < Real.sqrt (5 ^ 2 + 13 ^ 2) := by
  refine ⟨?_, by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num)⟩
  calc dist B C = Real.sqrt (13 ^ 2 - 5 ^ 2) := by rw [kateta A B C h, hc, hb]
    _ = Real.sqrt (169 - 25) := by norm_num
    _ = Real.sqrt 144 := by norm_num
    _ = 12 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)

/-- Predpostavke `napacna_hipotenuza` se dajo izpolniti (kateti 12 in 5). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C = 12 := by
  obtain ⟨A, B, C, h, -, hb, hc, -⟩ := trikotnik_c 12 5 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (napacna_hipotenuza A B C h hc hb).1⟩

/-- Pogoste napake (pozabljen koren): iz c² = 100 sledi c = 10 (c ≥ 0), ne c = 100.
trditev: MAT-OS-8/pitagorov-izrek#pozabljen-koren
besedilo: »To je ploščina kvadrata nad hipotenuzo, ne dolžina. Na koncu vedno korenimo: $c = 10$.« -/
theorem pozabljen_koren (c : ℝ) (hc0 : 0 ≤ c) (h : c ^ 2 = 100) : c = 10 ∧ c ≠ 100 := by
  have : c = 10 := by nlinarith
  exact ⟨this, by rw [this]; norm_num⟩

/-- Predpostavki `pozabljen_koren` se dajo izpolniti (c = 10). -/
example := pozabljen_koren 10 (by norm_num) (by norm_num)

/-- Pogoste napake in Preveri se 3: √(5² + 12²) = √(25 + 144) = √169 = 13, ne 5 + 12 = 17 (17² = 289 ≠ 169).
trditev: MAT-OS-8/pitagorov-izrek#koren-vsote
besedilo: »Koren vsote ni vsota korenov: $\sqrt{25 + 144} = \sqrt{169} = 13$.« -/
theorem koren_vsote :
    Real.sqrt (5 ^ 2 + 12 ^ 2) = 13 ∧ Real.sqrt (5 ^ 2 + 12 ^ 2) ≠ 5 + 12 ∧ (17 : ℝ) ^ 2 = 289 := by
  have h : Real.sqrt (5 ^ 2 + 12 ^ 2) = 13 := by
    calc Real.sqrt (5 ^ 2 + 12 ^ 2) = Real.sqrt (25 + 144) := by norm_num
      _ = Real.sqrt 169 := by norm_num
      _ = 13 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  exact ⟨h, by rw [h]; norm_num, by norm_num⟩

/-! ## Povzetek -/

/-- Povzetek: a² + b² = c² je trditev o ploščinah: kvadrata nad katetama imata skupaj enako ploščino (mero) kot kvadrat
nad hipotenuzo.
trditev: MAT-OS-8/pitagorov-izrek#povzetek-ploscine
besedilo: »Pitagorov izrek: $a^2 + b^2 = c^2$. Govori o ploščinah kvadratov nad stranicami.« -/
theorem povzetek_ploscine (A B C : P) (h : ∠ A C B = π / 2) :
    dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 ∧
      ploscina (Kvadrat (dist B C)) + ploscina (Kvadrat (dist A C)) = ploscina (Kvadrat (dist A B)) := by
  rw [ploscina_kvadrata _ dist_nonneg, ploscina_kvadrata _ dist_nonneg, ploscina_kvadrata _ dist_nonneg, and_self]
  exact (pitagora A B C).2 h

/-- Predpostavka `povzetek_ploscine` se da izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 := by
  obtain ⟨A, B, C, h, -⟩ := obstaja_pravokotni 3 4 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (povzetek_ploscine A B C h).1⟩

/-- Povzetek (obrat): če za stranice a, b, c trikotnika velja a² + b² = c², je kot nasproti c pravi; to velja za
trikotnik 3, 4, 5.
trditev: MAT-OS-8/pitagorov-izrek#povzetek-obrat
besedilo: »Obrat: če za tri dolžine velja $a^2 + b^2 = c^2$, je trikotnik pravokoten (zidarsko pravilo $3$, $4$, $5$).« -/
theorem povzetek_obrat (A B C : P) (a b c : ℝ) (ha : dist B C = a) (hb : dist A C = b) (hc : dist A B = c) :
    (a ^ 2 + b ^ 2 = c ^ 2 → ∠ A C B = π / 2) ∧ (a = 3 ∧ b = 4 ∧ c = 5 → ∠ A C B = π / 2) := by
  have e : a ^ 2 + b ^ 2 = c ^ 2 → ∠ A C B = π / 2 := by rw [← ha, ← hb, ← hc]; exact (pitagora A B C).1
  exact ⟨e, fun ⟨h1, h2, h3⟩ => e (by rw [h1, h2, h3]; norm_num)⟩

/-- Predpostavke `povzetek_obrat` se dajo izpolniti (3, 4, 5). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 5 ∧ ∠ A C B = π / 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, (povzetek_obrat A B C 3 4 5 ha hb hc).2 ⟨rfl, rfl, rfl⟩⟩

/-! ## Drugače -/

/-- Na sliki: 3 · 3 = 9 in 4 · 4 = 16 ploščic, skupaj 25 = 5 · 5; pri katetah 1 in 1 sta 2 kvadratka, hipotenuza
√2 pa ni celo število (ni naravnega n z n² = 2).
trditev: MAT-OS-8/pitagorov-izrek#ploscice
besedilo: »Nad kateto $3$ je kvadrat iz $3 \cdot 3 = 9$ ploščic, nad kateto $4$ kvadrat iz $16$ ploščic.« -/
theorem ploscice : (3 : ℕ) * 3 = 9 ∧ (4 : ℕ) * 4 = 16 ∧ 9 + 16 = 5 * 5 ∧ ¬ ∃ n : ℕ, n ^ 2 = 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rintro ⟨n, hn⟩
  have : n ≤ 1 := by nlinarith
  interval_cases n <;> omega

/-- Bolj natančno (algebrski del dokaza): veliki kvadrat ima ploščino (a + b)² = a² + b² + 4 · (ab/2); če je
pokrit s štirimi trikotniki in kvadratom c², je (a + b)² = c² + 4 · (ab/2), zato a² + b² = c².
trditev: MAT-OS-8/pitagorov-izrek#dokaz-ploscine
besedilo: »Zato je tudi nepokrita ploščina enaka: $a^2 + b^2 = c^2$.« -/
theorem dokaz_ploscine (a b c : ℝ) (h : (a + b) ^ 2 = c ^ 2 + 4 * (a * b / 2)) : a ^ 2 + b ^ 2 = c ^ 2 := by
  have e : (a + b) ^ 2 = a ^ 2 + b ^ 2 + 4 * (a * b / 2) := by ring
  linarith

/-- Predpostavka `dokaz_ploscine` se da izpolniti (a = 3, b = 4, c = 5). -/
example := dokaz_ploscine 3 4 5 (by norm_num)

/-- Bolj natančno (pitagorejske trojice): 3, 4, 5; 5, 12, 13; 8, 15, 17; 7, 24, 25; 6, 8, 10; 60, 80, 100.
trditev: MAT-OS-8/pitagorov-izrek#trojice
besedilo: »Celoštevilske trojice, za katere izrek velja, so na primer $3, 4, 5$; $5, 12, 13$; $8, 15, 17$; $7, 24, 25$.« -/
theorem trojice :
    3 ^ 2 + 4 ^ 2 = 5 ^ 2 ∧ 5 ^ 2 + 12 ^ 2 = 13 ^ 2 ∧ 8 ^ 2 + 15 ^ 2 = 17 ^ 2 ∧ 7 ^ 2 + 24 ^ 2 = 25 ^ 2 ∧
      6 ^ 2 + 8 ^ 2 = 10 ^ 2 ∧ 60 ^ 2 + 80 ^ 2 = 100 ^ 2 := by norm_num

/-- Bolj natančno: večkratnik pitagorejske trojice je spet pitagorejska trojica.
trditev: MAT-OS-8/pitagorov-izrek#veckratnik
besedilo: »Velja tudi za njihove večkratnike« -/
theorem veckratnik (a b c k : ℕ) (h : a ^ 2 + b ^ 2 = c ^ 2) : (k * a) ^ 2 + (k * b) ^ 2 = (k * c) ^ 2 := by
  calc (k * a) ^ 2 + (k * b) ^ 2 = k ^ 2 * (a ^ 2 + b ^ 2) := by ring
    _ = (k * c) ^ 2 := by rw [h]; ring

/-- Predpostavka `veckratnik` se da izpolniti (3, 4, 5). -/
example := veckratnik 3 4 5 20 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: za trikotnik brez pravega kota pri C enakost ne velja; pri 4, 5, 6 je a² + b² = 16 + 25 ≠ 36 = c².
trditev: MAT-OS-8/pitagorov-izrek#kviz1-pravi-kot
besedilo: »Izrek velja samo za trikotnike s pravim kotom. Npr. pri $4$, $5$, $6$ je $16 + 25 \ne 36$.« -/
theorem kviz1_pravi_kot (A B C : P) :
    (∠ A C B ≠ π / 2 → dist B C ^ 2 + dist A C ^ 2 ≠ dist A B ^ 2) ∧
      (dist B C = 4 ∧ dist A C = 5 ∧ dist A B = 6 → dist B C ^ 2 + dist A C ^ 2 = 16 + 25 ∧ dist A B ^ 2 = 36 ∧
        (16 : ℝ) + 25 ≠ 36 ∧ ∠ A C B ≠ π / 2) := by
  refine ⟨fun h e => h ((pitagora A B C).1 e), fun ⟨ha, hb, hc⟩ => ?_⟩
  exact ⟨by rw [ha, hb]; norm_num, by rw [hc]; norm_num, by norm_num, (trikotnik456 A B C ha hb hc).2.2.1⟩

/-- Predpostavke v `kviz1_pravi_kot` se dajo izpolniti (4, 5, 6). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 6 ∧ dist B C ^ 2 + dist A C ^ 2 ≠ dist A B ^ 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 4 5 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, (kviz1_pravi_kot A B C).1 ((kviz1_pravi_kot A B C).2 ⟨ha, hb, hc⟩).2.2.2⟩

/-- Preveri se 1: v pravokotnem trikotniku velja enakost za kvadrate, za dolžine pa ne: pri katetah 3 in 4 je
3 + 4 = 7, hipotenuza pa meri 5.
trditev: MAT-OS-8/pitagorov-izrek#kviz1-dolzine
besedilo: »Enakost velja za kvadrate: $a^2 + b^2 = c^2$. Pri $3$, $4$, $5$ je $3 + 4 = 7$, ne $5$.« -/
theorem kviz1_dolzine (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 3) (hb : dist A C = 4) :
    dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 ∧ dist B C + dist A C = 7 ∧ dist A B = 5 ∧ (7 : ℝ) ≠ 5 :=
  ⟨(pitagora A B C).2 h, by rw [ha, hb]; norm_num, (tabela_3_4 A B C h ha hb).2.2, by norm_num⟩

/-- Predpostavke `kviz1_dolzine` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C + dist A C = 7 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 3 4 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (kviz1_dolzine A B C h ha hb).2.1⟩

/-- Preveri se 1: v pravokotnem trikotniku (od nič različni kateti) je c² = a² + b² večje od a² in od b², zato je c
najdaljša stranica.
trditev: MAT-OS-8/pitagorov-izrek#kviz1-najdaljsa
besedilo: »Ker je $c^2 = a^2 + b^2$ večje od $a^2$ in od $b^2$, je $c$ najdaljša stranica.« -/
theorem kviz1_najdaljsa (A B C : P) (h : ∠ A C B = π / 2) (hA : A ≠ C) (hB : B ≠ C) :
    dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 ∧ dist B C ^ 2 < dist A B ^ 2 ∧ dist A C ^ 2 < dist A B ^ 2 ∧
      dist B C < dist A B ∧ dist A C < dist A B := by
  have e := (pitagora A B C).2 h
  have ha : 0 < dist B C := dist_pos.2 hB
  have hb : 0 < dist A C := dist_pos.2 hA
  exact ⟨e.symm, by nlinarith, by nlinarith, hipotenuza_najdaljsa A B C h hA hB⟩

/-- Predpostavke `kviz1_najdaljsa` se dajo izpolniti (3, 4, 5). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 5 ∧ dist B C ^ 2 < dist A B ^ 2 := by
  obtain ⟨A, B, C, h, -, -, hc, hA, hB⟩ := trikotnik_c 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, (kviz1_najdaljsa A B C h hA hB).2.1⟩

/-- Preveri se 2: hipotenuza 13, kateta 5: b² = 169 − 25 = 144, b = 12; napačni odgovori: 13 − 5 = 8,
√(13² + 5²) = √194 ≈ 13,9 (13,9 < √194 < 13,95), 144 je b².
trditev: MAT-OS-8/pitagorov-izrek#kviz2
besedilo: »$b^2 = 13^2 - 5^2 = 169 - 25 = 144$, $b = \sqrt{144} = 12\,\text{cm}$.« -/
theorem kviz2 (A B C : P) (h : ∠ A C B = π / 2) (hc : dist A B = 13) (hb : dist A C = 5) :
    dist B C = 12 ∧ dist B C ^ 2 = 144 ∧ (13 : ℝ) - 5 = 8 ∧ (139 : ℝ) / 10 < Real.sqrt (13 ^ 2 + 5 ^ 2) ∧
      Real.sqrt (13 ^ 2 + 5 ^ 2) < 1395 / 100 := by
  have h12 := (napacna_hipotenuza A B C h hc hb).1
  refine ⟨h12, by rw [h12]; norm_num, by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Predpostavke `kviz2` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist B C ^ 2 = 144 := by
  obtain ⟨A, B, C, h, -, hb, hc, -⟩ := trikotnik_c 12 5 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (kviz2 A B C h hc hb).2.1⟩

/-- Preveri se 3 (Jurejeva napaka): za pravokotni trikotnik s katetama 5 in 12 je c² = 5² + 12² = 169, 17² = 289;
števili nista enaki, zato c ni 17.
trditev: MAT-OS-8/pitagorov-izrek#kviz3-preizkus
besedilo: »Preveri: $5^2 + 12^2 = 169$, $17^2 = 289$. Števili nista enaki, zato $17$ ne more biti prav.« -/
theorem kviz3_preizkus (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 5) (hb : dist A C = 12) :
    dist A B ^ 2 = 5 ^ 2 + 12 ^ 2 ∧ (5 : ℝ) ^ 2 + 12 ^ 2 = 169 ∧ (17 : ℝ) ^ 2 = 289 ∧ (169 : ℝ) ≠ 289 ∧ dist A B ≠ 17 := by
  refine ⟨by rw [← (pitagora A B C).2 h, ha, hb], by norm_num, by norm_num, by norm_num, ?_⟩
  rw [(tabela_5_12 A B C h ha hb).2.2]; norm_num

/-- Predpostavke `kviz3_preizkus` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B ≠ 17 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 5 12 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (kviz3_preizkus A B C h ha hb).2.2.2.2⟩

/-- Preveri se 3: √(5² + 12²) = √(25 + 144) = √169 = 13; za pozitivni a, b je √(a² + b²) ≠ a + b.
trditev: MAT-OS-8/pitagorov-izrek#kviz3-razlaga
besedilo: »$\sqrt{5^2 + 12^2} = \sqrt{25 + 144} = \sqrt{169} = 13$. Velja $\sqrt{a^2 + b^2} \ne a + b$.« -/
theorem kviz3_razlaga (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    √((5 : ℝ) ^ 2 + 12 ^ 2) = √(25 + 144) ∧ √((25 : ℝ) + 144) = √169 ∧ √(169 : ℝ) = 13 ∧ √(a ^ 2 + b ^ 2) ≠ a + b := by
  refine ⟨by norm_num, by norm_num, koren _ _ (by norm_num) (by norm_num), ne_of_lt ?_⟩
  rw [Real.sqrt_lt' (by linarith)]; nlinarith

/-- Predpostavki `kviz3_razlaga` se dasta izpolniti. -/
example := kviz3_razlaga 5 12 (by norm_num) (by norm_num)

/-- Preveri se 4: v vsakem trikotniku je ena od stranic najdaljša (nobena druga je ne preseže), pravi kot nasproti c pa
odloči enakost a² + b² = c².
trditev: MAT-OS-8/pitagorov-izrek#kviz4-najdaljsa
besedilo: »Najdaljša stranica obstaja v vsakem trikotniku. Odloča enakost $a^2 + b^2 = c^2$.« -/
theorem kviz4_najdaljsa (A B C : P) :
    ((dist B C ≤ dist A B ∧ dist A C ≤ dist A B) ∨ (dist A B ≤ dist B C ∧ dist A C ≤ dist B C) ∨
      (dist A B ≤ dist A C ∧ dist B C ≤ dist A C)) ∧
      (dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 ↔ ∠ A C B = π / 2) := by
  refine ⟨?_, pitagora A B C⟩
  rcases le_total (dist B C) (dist A B) with h1 | h1 <;> rcases le_total (dist A C) (dist A B) with h2 | h2 <;>
    rcases le_total (dist A C) (dist B C) with h3 | h3 <;>
    first
    | exact Or.inl ⟨by linarith, by linarith⟩
    | exact Or.inr (Or.inl ⟨by linarith, by linarith⟩)
    | exact Or.inr (Or.inr ⟨by linarith, by linarith⟩)

/-- Preveri se 4: A (6, 8, 10) je pravokoten (36 + 64 = 100 = 10²), B (5, 6, 8) ni (25 + 36 = 61 ≠ 64);
5 + 6 > 8.
trditev: MAT-OS-8/pitagorov-izrek#kviz4
besedilo: »A: $6^2 + 8^2 = 100 = 10^2$« -/
theorem kviz4 :
    (6 : ℝ) ^ 2 + 8 ^ 2 = 10 ^ 2 ∧ (5 : ℝ) ^ 2 + 6 ^ 2 = 61 ∧ (8 : ℝ) ^ 2 = 64 ∧ (61 : ℝ) ≠ 64 ∧
      (5 : ℝ) + 6 > 8 := by norm_num

/-- Preveri se 4: za vsak trikotnik 5, 6, 8 (8 nasproti C) noben kot ni pravi (pri C: 25 + 36 ≠ 64, pri A:
6² + 8² ≠ 5², pri B: 5² + 8² ≠ 6²).
trditev: MAT-OS-8/pitagorov-izrek#kviz4-b
besedilo: »B: $5^2 + 6^2 = 61$, $8^2 = 64$, ni pravokoten.« -/
theorem kviz4_B (A B C : P) (ha : dist B C = 5) (hb : dist A C = 6) (hc : dist A B = 8) :
    ∠ A C B ≠ π / 2 ∧ ∠ B A C ≠ π / 2 ∧ ∠ A B C ≠ π / 2 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [ne_eq, ← pitagora, ha, hb, hc]; norm_num
  · rw [ne_eq, ← pitagora B C A, dist_comm C A, dist_comm B A, ha, hb, hc]; norm_num
  · rw [ne_eq, ← pitagora A C B, dist_comm C B, ha, hb, hc]; norm_num

/-- Predpostavke `kviz4_B` se dajo izpolniti: trikotnik s stranicami 5, 6, 8 v ℝ²
(C = (0, 0), B = (5, 0), A = (−3/10, √3591/10)). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 8 ∧ ∠ A C B ≠ π / 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 5 6 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, (kviz4_B A B C ha hb hc).1⟩

/-- Preveri se 4: ker je 5 + 6 > 8 (in 5 < 6 + 8, 6 < 5 + 8), trikotnik s stranicami 5, 6, 8 obstaja, a noben tak (v ravnini)
nima pravega kota nasproti 8, ker enakost kvadratov ne velja (61 ≠ 64).
trditev: MAT-OS-8/pitagorov-izrek#kviz4-obstaja
besedilo: »$5 + 6 > 8$ pove le, da trikotnik obstaja. Za pravi kot potrebujemo enakost kvadratov.« -/
theorem kviz4_obstaja :
    (5 : ℝ) + 6 > 8 ∧ (∃ A B C : EuclideanSpace ℝ (Fin 2), dist B C = 5 ∧ dist A C = 6 ∧ dist A B = 8 ∧
      ∠ A C B ≠ π / 2) ∧ (5 : ℝ) ^ 2 + 6 ^ 2 ≠ 8 ^ 2 ∧
      ∀ A B C : EuclideanSpace ℝ (Fin 2), dist B C = 5 → dist A C = 6 → dist A B = 8 → ∠ A C B ≠ π / 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 5 6 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by norm_num, ⟨A, B, C, ha, hb, hc, (kviz4_B A B C ha hb hc).1⟩, by norm_num,
    fun A B C ha hb hc => (kviz4_B A B C ha hb hc).1⟩
/-- Predpostavke zadnjega dela trditve `kviz4_obstaja` se dajo izpolniti (trikotnik 5, 6, 8). -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 8 ∧ ∠ A C B ≠ π / 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 5 6 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, kviz4_obstaja.2.2.2 A B C ha hb hc⟩

/-- Preveri se 4: trikotnik A s stranicami 6, 8, 10: 36 + 64 = 100 = 10², zato je kot nasproti stranice 10 pravi.
trditev: MAT-OS-8/pitagorov-izrek#kviz4-a
besedilo: »Pri A je $36 + 64 = 100 = 10^2$, zato ima A pravi kot.« -/
theorem kviz4_a (A B C : P) (ha : dist B C = 6) (hb : dist A C = 8) (hc : dist A B = 10) :
    dist B C ^ 2 + dist A C ^ 2 = 36 + 64 ∧ (36 : ℝ) + 64 = 100 ∧ (100 : ℝ) = 10 ^ 2 ∧ ∠ A C B = π / 2 := by
  rw [← pitagora, ha, hb, hc]; norm_num

/-- Predpostavke `kviz4_a` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), dist A B = 10 ∧ ∠ A C B = π / 2 := by
  obtain ⟨A, B, C, ha, hb, hc⟩ := trikotnik 6 8 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, hc, (kviz4_a A B C ha hb hc).2.2.2⟩

/-- Preveri se 5 (okvir 60 × 80): diagonala je 100; napačni odgovori: 60 + 80 = 140, c² = 10 000,
√(80² − 60²) = √2800 ≈ 52,9 (52,9 < √2800 < 52,95).
trditev: MAT-OS-8/pitagorov-izrek#kviz5
besedilo: »$c^2 = 60^2 + 80^2 = 3600 + 6400 = 10\,000$, $c = 100\,\text{cm}$.« -/
theorem kviz5 (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 60) (hb : dist A C = 80) :
    dist A B = 100 ∧ dist A B ^ 2 = 10000 ∧ Real.sqrt (80 ^ 2 - 60 ^ 2) = Real.sqrt 2800 ∧
      (529 : ℝ) / 10 < Real.sqrt 2800 ∧ Real.sqrt 2800 < 5295 / 100 := by
  have hc : dist A B = 100 := by
    rw [hipotenuza A B C h, ha, hb]
    exact (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  exact ⟨hc, by rw [hc]; norm_num, by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Predpostavke `kviz5` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = 100 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 60 80 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (kviz5 A B C h ha hb).1⟩

/-- Preveri se 5: 10 000 je c², ploščina kvadrata nad diagonalo okvira 60 × 80; diagonala je √10 000 = 100, ne 10 000.
trditev: MAT-OS-8/pitagorov-izrek#kviz5-ploscina
besedilo: »To je $c^2$, ploščina kvadrata nad diagonalo. Na koncu korenimo: $\sqrt{10\,000} = 100$.« -/
theorem kviz5_ploscina (A B C : P) (h : ∠ A C B = π / 2) (ha : dist B C = 60) (hb : dist A C = 80) :
    ploscina (Kvadrat (dist A B)) = 10000 ∧ dist A B ^ 2 = 10000 ∧ dist A B = √10000 ∧ √(10000 : ℝ) = 100 ∧
      dist A B ≠ 10000 := by
  have e := kviz5 A B C h ha hb
  have k : √(10000 : ℝ) = 100 := koren _ _ (by norm_num) (by norm_num)
  exact ⟨by rw [ploscina_kvadrata _ dist_nonneg, e.2.1], e.2.1, by rw [e.1, k], k, by rw [e.1]; norm_num⟩

/-- Predpostavke `kviz5_ploscina` se dajo izpolniti. -/
example : ∃ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = π / 2 ∧ dist A B = √10000 := by
  obtain ⟨A, B, C, h, ha, hb⟩ := obstaja_pravokotni 60 80 (by norm_num) (by norm_num)
  exact ⟨A, B, C, h, (kviz5_ploscina A B C h ha hb).2.2.1⟩

end Evklid.Lekcije.MAT_OS_8.PitagorovIzrek
