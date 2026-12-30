/-
vir: content/lessons/FIZ-SS-4/meritve-grafi-in-porocilo.md
sha256: 8725d81c7cc2f168d4cbc2ea51e8561ca3bce3b55cadce6cec5ffca2d0293f21
Model: količine so realna števila v enotah, ki jih navaja vrstica. Absolutna napaka vsote in razlike je največje odstopanje rezultata, ko se merjeni količini neodvisno odmakneta
za največ Δa in Δb (`AbsNap`). Relativna napaka produkta, količnika in potence je, kot v lekciji (kvadratek v kotu je zanemarljiv), vzeta v prvem redu: `RelNap F a b δa δb d`
pomeni, da je d največji odvod (pri t = 0) razmerja F/F(a, b), ko se a in b odmakneta za deleža s·δa·t in r·δb·t, |s|, |r| ≤ 1. Nihalo: T = 2π√(l/g) je privzeto. Veljavnost
podatkov (Nikine meritve, točki A in B na premici) je privzeta. Odstotki so stotine. Zaokrožene vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: pravila za osi, merilo in risanje premice, izbira premice najboljšega prileganja, zgradba poročila, reakcijski čas in viri napak, obnašanje plina v brizgi (privzeto
pV = stalno), ocena, zakaj je graf natančnejši, zgodbe, rastna krivulja, odmerjanje zdravil v praksi, simulacija.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_4.MeritveGrafiInPorocilo

/-! ## Osnove -/

/-- d je največje možno odstopanje rezultata F, ko se a odmakne za največ da in b za največ db. -/
def AbsNap (F : ℝ → ℝ → ℝ) (a b da db d : ℝ) : Prop :=
  IsGreatest {D | ∃ x y, |x - a| ≤ da ∧ |y - b| ≤ db ∧ D = |F x y - F a b|} d
/-- d je največja relativna napaka rezultata F v prvem redu pri relativnih napakah p in q količin a in b. -/
def RelNap (F : ℝ → ℝ → ℝ) (a b p q d : ℝ) : Prop :=
  IsGreatest {D | ∃ s r : ℝ, |s| ≤ 1 ∧ |r| ≤ 1 ∧ HasDerivAt (fun t => F (a * (1 + s * p * t)) (b * (1 + r * q * t)) / F a b) D 0} d
/-- Težni pospešek iz dolžine in nihajnega časa. -/
noncomputable def gn (l T : ℝ) : ℝ := 4 * Real.pi ^ 2 * l / T ^ 2
/-- Odstotki. -/
noncomputable def pr (x : ℝ) : ℝ := x / 100

/-- Pravilo za vsoto.
pomozno -/
theorem abs_vsota (a b da db : ℝ) (ha : 0 ≤ da) (hb : 0 ≤ db) : AbsNap (fun x y => x + y) a b da db (da + db) := by
  refine ⟨⟨a + da, b + db, by simp [abs_of_nonneg ha], by simp [abs_of_nonneg hb], ?_⟩, ?_⟩
  · rw [show a + da + (b + db) - (a + b) = da + db by ring, abs_of_nonneg (by linarith)]
  · rintro D ⟨x, y, hx, hy, rfl⟩
    rw [abs_le] at *; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

/-- Pravilo za razliko.
pomozno -/
theorem abs_razlika (a b da db : ℝ) (ha : 0 ≤ da) (hb : 0 ≤ db) : AbsNap (fun x y => x - y) a b da db (da + db) := by
  refine ⟨⟨a + da, b - db, by simp [abs_of_nonneg ha], by simp [abs_of_nonneg hb], ?_⟩, ?_⟩
  · rw [show a + da - (b - db) - (a - b) = da + db by ring, abs_of_nonneg (by linarith)]
  · rintro D ⟨x, y, hx, hy, rfl⟩
    rw [abs_le] at *; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

/-- pomozno -/
theorem odvod_potenc (u v : ℝ) (m k : ℤ) : HasDerivAt (fun t : ℝ => (1 + u * t) ^ m * (1 + v * t) ^ k) (m * u + k * v) 0 := by
  have h : ∀ (w : ℝ) (n : ℤ), HasDerivAt (fun t : ℝ => (1 + w * t) ^ n) (n * w) 0 := fun w n => by
    have h1 : HasDerivAt (fun t : ℝ => 1 + w * t) (w * 1) 0 := ((hasDerivAt_id (0 : ℝ)).const_mul w).const_add 1
    have h2 := (hasDerivAt_zpow n (1 + w * 0) (Or.inl (by norm_num))).comp 0 h1
    have e : (n : ℝ) * w = n * (1 + w * 0) ^ (n - 1) * (w * 1) := by simp
    rw [e]; exact h2
  have := (h u m).mul (h v k)
  convert this using 1; simp

/-- pomozno -/
theorem predznak (m : ℝ) : ∃ s : ℝ, |s| ≤ 1 ∧ m * s = |m| := by
  rcases le_total 0 m with h | h
  · exact ⟨1, by norm_num, by rw [abs_of_nonneg h, mul_one]⟩
  · exact ⟨-1, by norm_num, by rw [abs_of_nonpos h]; ring⟩

/-- Relativna napaka količine C·aᵐ·bᵏ je |m| δa + |k| δb.
pomozno -/
theorem rel_potence (F : ℝ → ℝ → ℝ) (C : ℝ) (m k : ℤ) (hF : ∀ x y, F x y = C * x ^ m * y ^ k) (a b p q d : ℝ) (hC : C ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0)
    (hp : 0 ≤ p) (hq : 0 ≤ q) (hd : d = |(m : ℝ)| * p + |(k : ℝ)| * q) : RelNap F a b p q d := by
  have key : ∀ s r : ℝ, HasDerivAt (fun t => F (a * (1 + s * p * t)) (b * (1 + r * q * t)) / F a b) (m * (s * p) + k * (r * q)) 0 := fun s r => by
    have e : (fun t => F (a * (1 + s * p * t)) (b * (1 + r * q * t)) / F a b) = fun t => (1 + s * p * t) ^ m * (1 + r * q * t) ^ k := by
      funext t
      rw [hF, hF, mul_zpow, mul_zpow]
      have h1 := zpow_ne_zero m ha
      have h2 := zpow_ne_zero k hb
      generalize a ^ m = A at *
      generalize b ^ k = B at *
      generalize (1 + s * p * t) ^ m = X
      generalize (1 + r * q * t) ^ k = Y
      field_simp
    rw [e]; exact odvod_potenc _ _ m k
  have le : ∀ (n s p : ℝ), 0 ≤ p → |s| ≤ 1 → n * (s * p) ≤ |n| * p := fun n s p hp hs => by
    have h1 : n * s ≤ |n| := by
      calc n * s ≤ |n * s| := le_abs_self _
        _ = |n| * |s| := abs_mul _ _
        _ ≤ |n| * 1 := by gcongr
        _ = |n| := mul_one _
    calc n * (s * p) = n * s * p := by ring
      _ ≤ |n| * p := by gcongr
  subst hd
  constructor
  · obtain ⟨s, hs, es⟩ := predznak m
    obtain ⟨r, hr, er⟩ := predznak k
    refine ⟨s, r, hs, hr, ?_⟩
    have := key s r
    rwa [← mul_assoc, ← mul_assoc, es, er] at this
  · rintro D ⟨s, r, hs, hr, h⟩
    rw [h.unique (key s r)]
    exact add_le_add (le _ _ _ hp hs) (le _ _ _ hq hr)

/-- Produkt.
pomozno -/
theorem rel_produkt (a b p q : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) : RelNap (fun x y => x * y) a b p q (p + q) :=
  rel_potence _ 1 1 1 (fun x y => by simp) a b p q _ one_ne_zero ha hb hp hq (by norm_num)

/-- Količnik.
pomozno -/
theorem rel_kolicnik (a b p q : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) : RelNap (fun x y => x / y) a b p q (p + q) :=
  rel_potence _ 1 1 (-1) (fun x y => by simp [div_eq_mul_inv]) a b p q _ one_ne_zero ha hb hp hq (by norm_num)

/-- Potenca.
pomozno -/
theorem rel_potenca (n : ℕ) (a p : ℝ) (ha : a ≠ 0) (hp : 0 ≤ p) : RelNap (fun x _ => x ^ n) a 1 p 0 (n * p) :=
  rel_potence _ 1 n 0 (fun x y => by simp) a 1 p 0 _ one_ne_zero ha one_ne_zero hp le_rfl (by simp)

/-- Težni pospešek iz nihala.
pomozno -/
theorem rel_g (l T p q : ℝ) (hl : l ≠ 0) (hT : T ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) : RelNap gn l T p q (p + 2 * q) :=
  rel_potence _ (4 * Real.pi ^ 2) 1 (-2) (fun x y => by rw [gn, zpow_neg, div_eq_mul_inv, zpow_one]; norm_cast) l T p q _
    (by have := Real.pi_pos; positivity) hl hT hp hq (by norm_num)

/-- Količnik m/h².
pomozno -/
theorem rel_itm (m h p q : ℝ) (hm : m ≠ 0) (hh : h ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) : RelNap (fun m h => m / h ^ 2) m h p q (p + 2 * q) :=
  rel_potence _ 1 1 (-2) (fun x y => by rw [zpow_neg, div_eq_mul_inv, zpow_one, one_mul]; norm_cast) m h p q _ one_ne_zero hm hh hp hq (by norm_num)

/-- pomozno -/
theorem pi_meje : 39.4784 < 4 * Real.pi ^ 2 ∧ 4 * Real.pi ^ 2 < 39.4785 := by
  have a := Real.pi_gt_d6
  have b := Real.pi_lt_d6
  constructor <;> nlinarith

/-- Iz T = 2π√(l/g) sledi T² = (4π²/g) l in obratno.
pomozno -/
theorem nihalo (l g T : ℝ) (hl : 0 ≤ l) (hg : 0 < g) (hT : 0 ≤ T) : T = 2 * Real.pi * √(l / g) ↔ T ^ 2 = 4 * Real.pi ^ 2 / g * l := by
  have p := Real.pi_pos
  have s : 0 ≤ l / g := by positivity
  have e : (2 * Real.pi * √(l / g)) ^ 2 = 4 * Real.pi ^ 2 / g * l := by rw [mul_pow, Real.sq_sqrt s]; ring
  constructor
  · rintro rfl; exact e
  · intro h
    rw [← e] at h
    exact (pow_left_inj₀ hT (by positivity) two_ne_zero).1 h

/-! ## Razlaga: tabela in napake -/

/-- Tabela, prva vrstica: T = t₁₀/10 in T² (na stotinko).
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#tabela-1
besedilo: »| 0,20 | 9,0 | 0,90 | 0,81 |« -/
theorem tabela_1 : (9.0 / 10 : ℝ) = 0.90 ∧ (0.90 : ℝ) ^ 2 = 0.81 := by norm_num

/-- Tabela, druga vrstica: T = t₁₀/10 in T² (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#tabela-2
besedilo: »| 0,40 | 12,7 | 1,27 | 1,61 |« -/
theorem tabela_2 : (12.7 / 10 : ℝ) = 1.27 ∧ |(1.27 : ℝ) ^ 2 - 1.61| < 0.005 := by rw [abs_lt]; norm_num

/-- Tabela, tretja vrstica: T = t₁₀/10 in T² (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#tabela-3
besedilo: »| 0,60 | 15,5 | 1,55 | 2,40 |« -/
theorem tabela_3 : (15.5 / 10 : ℝ) = 1.55 ∧ |(1.55 : ℝ) ^ 2 - 2.40| < 0.005 := by rw [abs_lt]; norm_num

/-- Tabela, četrta vrstica: T = t₁₀/10 in T² (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#tabela-4
besedilo: »| 0,80 | 17,9 | 1,79 | 3,20 |« -/
theorem tabela_4 : (17.9 / 10 : ℝ) = 1.79 ∧ |(1.79 : ℝ) ^ 2 - 3.20| < 0.005 := by rw [abs_lt]; norm_num

/-- Tabela, peta vrstica: T = t₁₀/10 in T² (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#tabela-5
besedilo: »| 1,00 | 20,1 | 2,01 | 4,04 |« -/
theorem tabela_5 : (20.1 / 10 : ℝ) = 2.01 ∧ |(2.01 : ℝ) ^ 2 - 4.04| < 0.005 := by rw [abs_lt]; norm_num

/-- Razlaga: če je izmerjeni t₁₀ napačen za največ 0,2 s, je T = t₁₀/10 napačen za največ 0,02 s.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#napaka-casa
besedilo: »Ker se ta napaka razdeli na deset nihajev, je napaka nihajnega časa le $0{,}02\,\mathrm{s}$.« -/
theorem napaka_casa (t t0 : ℝ) (h : |t - t0| ≤ 0.2) : |t / 10 - t0 / 10| ≤ 0.02 := by
  rw [abs_le] at *; constructor <;> linarith [h.1, h.2]

example := napaka_casa 9 9 (by norm_num)

/-- Razlaga: skrajni vrednosti razlike.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#najslabsi-primer
besedilo: »Če je kavelj v resnici najvišje ($182{,}2$) in kroglica najnižje ($101{,}8$), je $l = 80{,}4\,\mathrm{cm}$. V obratnem primeru je $l = 79{,}6\,\mathrm{cm}$« -/
theorem najslabsi_primer : (182.0 + 0.2 : ℝ) = 182.2 ∧ (102.0 - 0.2 : ℝ) = 101.8 ∧ (182.2 - 101.8 : ℝ) = 80.4 ∧ (182.0 - 0.2 - (102.0 + 0.2) : ℝ) = 79.6 := by
  norm_num

/-- Razlaga: pri vsoti in pri razliki je največje odstopanje vsota absolutnih napak; za kavelj in kroglico 0,4 cm.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#sestevanje-napak
besedilo: »To velja za vsoto in razliko: **absolutna napaka** rezultata (napaka v enotah količine, tu $0{,}4\,\mathrm{cm}$) je vsota absolutnih napak.« -/
theorem sestevanje_napak (a b da db : ℝ) (ha : 0 ≤ da) (hb : 0 ≤ db) : AbsNap (fun x y => x + y) a b da db (da + db) ∧
    AbsNap (fun x y => x - y) a b da db (da + db) ∧ AbsNap (fun x y => x - y) 182.0 102.0 0.2 0.2 0.4 := by
  refine ⟨abs_vsota a b da db ha hb, abs_razlika a b da db ha hb, ?_⟩
  have := abs_razlika 182.0 102.0 0.2 0.2 (by norm_num) (by norm_num)
  rwa [show (0.2 + 0.2 : ℝ) = 0.4 by norm_num] at this

example := sestevanje_napak 1 1 1 1 (by norm_num) (by norm_num)

/-- Razlaga: napaka vsote ali razlike je natanko Δa + Δb (največje možno odstopanje je eno samo število).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#absolutna-napaka
besedilo: »$$\Delta x = \Delta a + \Delta b$$« -/
theorem absolutna_napaka (a b da db dx : ℝ) (ha : 0 ≤ da) (hb : 0 ≤ db) :
    (AbsNap (fun x y => x + y) a b da db dx ↔ dx = da + db) ∧ (AbsNap (fun x y => x - y) a b da db dx ↔ dx = da + db) := by
  constructor <;> constructor
  · exact fun h => h.unique (abs_vsota a b da db ha hb)
  · rintro rfl; exact abs_vsota a b da db ha hb
  · exact fun h => h.unique (abs_razlika a b da db ha hb)
  · rintro rfl; exact abs_razlika a b da db ha hb

example := absolutna_napaka 1 1 1 1 2 (by norm_num) (by norm_num)

/-- Razlaga: pasova Δa·b in a·Δb dasta delež Δa/a + Δb/b, kvadratek pa le δa·δb; pri produktu in količniku se (v prvem redu) relativni napaki seštejeta.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#pasova
besedilo: »Oba pasova deliš s ploščino $a \cdot b$ in dobiš delež, za katerega se ploščina poveča: $\Delta a / a + \Delta b / b$. Pri produktu in količniku se torej seštejejo **relativne** napake $\delta = \Delta x / x$.« -/
theorem pasova (a b da db : ℝ) (ha : 0 < a) (hb : 0 < b) (hda : 0 ≤ da) (hdb : 0 ≤ db) : (da * b + a * db) / (a * b) = da / a + db / b ∧
    ((a + da) * (b + db) - a * b) / (a * b) = da / a + db / b + da / a * (db / b) ∧
    RelNap (fun x y => x * y) a b (da / a) (db / b) (da / a + db / b) ∧ RelNap (fun x y => x / y) a b (da / a) (db / b) (da / a + db / b) :=
  ⟨by field_simp, by field_simp; ring, rel_produkt _ _ _ _ ha.ne' hb.ne' (by positivity) (by positivity),
    rel_kolicnik _ _ _ _ ha.ne' hb.ne' (by positivity) (by positivity)⟩

example := pasova 1 1 1 1 one_pos one_pos (by norm_num) (by norm_num)

/-- Razlaga: relativna napaka produkta in količnika je natanko δa + δb (v prvem redu).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#relativna-napaka
besedilo: »$$\delta_x = \delta_a + \delta_b$$« -/
theorem relativna_napaka (a b p q d : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    (RelNap (fun x y => x * y) a b p q d ↔ d = p + q) ∧ (RelNap (fun x y => x / y) a b p q d ↔ d = p + q) := by
  constructor <;> constructor
  · exact fun h => h.unique (rel_produkt a b p q ha hb hp hq)
  · rintro rfl; exact rel_produkt a b p q ha hb hp hq
  · exact fun h => h.unique (rel_kolicnik a b p q ha hb hp hq)
  · rintro rfl; exact rel_kolicnik a b p q ha hb hp hq

example := relativna_napaka 1 1 1 1 2 one_ne_zero one_ne_zero zero_le_one zero_le_one

/-- Razlaga: T² = T·T; relativna napaka kvadrata je dvakratna, kuba trikratna.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kvadrat-kub
besedilo: »Kvadrat je produkt dveh enakih faktorjev: $T^2 = T \cdot T$. Relativna napaka kvadrata je zato dvakratna, kuba trikratna.« -/
theorem kvadrat_kub (T p : ℝ) (hT : T ≠ 0) (hp : 0 ≤ p) : T ^ 2 = T * T ∧ RelNap (fun x _ => x ^ 2) T 1 p 0 (2 * p) ∧
    RelNap (fun x _ => x ^ 3) T 1 p 0 (3 * p) := by
  have a := rel_potenca 2 T p hT hp
  have b := rel_potenca 3 T p hT hp
  norm_num at a b
  exact ⟨sq T, a, b⟩

example := kvadrat_kub 1 1 one_ne_zero zero_le_one

/-- Razlaga: relativna napaka potence aⁿ je natanko n·δa (v prvem redu).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#napaka-potence
besedilo: »$$\delta_x = n\,\delta_a$$« -/
theorem napaka_potence (n : ℕ) (a p d : ℝ) (ha : a ≠ 0) (hp : 0 ≤ p) : RelNap (fun x _ => x ^ n) a 1 p 0 d ↔ d = n * p := by
  constructor
  · exact fun h => h.unique (rel_potenca n a p ha hp)
  · rintro rfl; exact rel_potenca n a p ha hp

example := napaka_potence 2 1 1 2 one_ne_zero zero_le_one

/-- Razlaga: za g = 4π²l/T² je δg = δl + 2δT.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#napaka-g
besedilo: »Težni pospešek iz nihala je $g = 4\pi^2 l / T^2$, zato je $\delta_g = \delta_l + 2\,\delta_T$« -/
theorem napaka_g (l g T p q : ℝ) (hl : 0 < l) (hg : 0 < g) (hT : 0 < T) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : T = 2 * Real.pi * √(l / g)) :
    g = 4 * Real.pi ^ 2 * l / T ^ 2 ∧ RelNap gn l T p q (p + 2 * q) := by
  refine ⟨?_, rel_g l T p q hl.ne' hT.ne' hp hq⟩
  rw [(nihalo l g T hl.le hg hT.le).1 h]
  have := Real.pi_pos
  field_simp

example := napaka_g 1 1 (2 * Real.pi) 1 1 one_pos one_pos (by have := Real.pi_pos; positivity) zero_le_one zero_le_one (by simp)

/-- Razlaga (premisli): čas prispeva 2,2 %, dolžina 0,5 %; z dvajsetimi nihaji se napaka časa (0,2 s deljeno s številom nihajev) prepolovi in δg pade z 2,7 % na 1,6 %; boljši meter
prihrani največ 0,5 odstotne točke.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#boljsi-cas
besedilo: »Čas. Nihajni čas je v formuli na kvadrat, zato prispeva $2 \cdot 1{,}1\,\% = 2{,}2\,\%$, dolžina le $0{,}5\,\%$. Z dvajsetimi nihaji se $\delta_T$ prepolovi in $\delta_g$ pade z $2{,}7\,\%$ na okoli $1{,}6\,\%$. Boljši meter bi prihranil največ pol odstotne točke.« -/
theorem boljsi_cas (T : ℝ) (hT : 0 < T) : (2 * 1.1 : ℝ) = 2.2 ∧ 0.2 / 20 / T = 0.2 / 10 / T / 2 ∧ (0.5 + 2 * 1.1 : ℝ) = 2.7 ∧ (0.5 + 2 * (1.1 / 2) : ℝ) = 1.6 ∧
    (∀ p : ℝ, 0 ≤ p → 2.7 - (p + 2 * 1.1) ≤ (0.5 : ℝ)) ∧ RelNap gn 0.8 T (pr 0.5) (pr 1.1) (pr 2.7) := by
  have h := rel_g 0.8 T (pr 0.5) (pr 1.1) (by norm_num) hT.ne' (by norm_num [pr]) (by norm_num [pr])
  rw [show pr 0.5 + 2 * pr 1.1 = pr 2.7 by norm_num [pr]] at h
  refine ⟨by norm_num, by field_simp; norm_num, by norm_num, by norm_num, fun p hp => ?_, h⟩
  norm_num; linarith

example := (boljsi_cas 1 one_pos).2.2.2.2.1 0 le_rfl

/-! ## Razlaga: graf -/

/-- Razlaga: Δ(T²) = 2T·ΔT (v prvem redu) je pri Nikinih časih med 0,036 in 0,081 s², na stotinko 0,04 do 0,08.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#daljice
besedilo: »Pri Niki so kratke, okoli $\pm 0{,}04$ do $\pm 0{,}08\,\mathrm{s^2}$.« -/
theorem daljice : |2 * 0.90 * 0.02 - (0.04 : ℝ)| < 0.005 ∧ |2 * 2.01 * 0.02 - (0.08 : ℝ)| < 0.005 ∧
    ∀ T : ℝ, 0.90 ≤ T → T ≤ 2.01 → 2 * 0.90 * 0.02 ≤ 2 * T * 0.02 ∧ 2 * T * 0.02 ≤ 2 * 2.01 * 0.02 := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, fun T a b => ⟨by gcongr, by gcongr⟩⟩

example := daljice.2.2 1 (by norm_num) (by norm_num)

/-- Razlaga: poljubni dve različni točki na premici y = kx + n dasta isti naklon Δy/Δx = k.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#naklon
besedilo: »in izračunaš $k = \Delta y / \Delta x$« -/
theorem naklon (k n x1 y1 x2 y2 : ℝ) (hx : x1 ≠ x2) (h1 : y1 = k * x1 + n) (h2 : y2 = k * x2 + n) : (y2 - y1) / (x2 - x1) = k := by
  rw [div_eq_iff (sub_ne_zero.2 hx.symm), h1, h2]; ring

example := naklon 1 0 0 0 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: T = 2π√(l/g) ni linearna funkcija dolžine (nobena premica ne gre skozi vse točke).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#krivulja
besedilo: »Točke $T$ proti $l$ ležijo na krivulji, ker je $T = 2\pi\sqrt{l/g}$« -/
theorem krivulja (g : ℝ) (hg : 0 < g) : ¬ ∃ k n : ℝ, ∀ l : ℝ, 0 ≤ l → 2 * Real.pi * √(l / g) = k * l + n := by
  rintro ⟨k, n, h⟩
  have a := h 0 le_rfl
  have b := h g hg.le
  have c := h (4 * g) (by positivity)
  rw [zero_div, Real.sqrt_zero] at a
  rw [div_self hg.ne', Real.sqrt_one] at b
  rw [mul_div_assoc, div_self hg.ne', mul_one, show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)] at c
  linarith [Real.pi_pos]

example := krivulja 9.81 (by norm_num)

/-- Razlaga: s kvadriranjem dobimo enakovredno enačbo (za T ≥ 0).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#enacba-nihala
besedilo: »$$T^2 = \frac{4\pi^2}{g}\,l$$« -/
theorem enacba_nihala (l g T : ℝ) (hl : 0 ≤ l) (hg : 0 < g) (hT : 0 ≤ T) : T = 2 * Real.pi * √(l / g) ↔ T ^ 2 = 4 * Real.pi ^ 2 / g * l :=
  nihalo l g T hl hg hT

example := enacba_nihala 1 1 1 (by norm_num) one_pos (by norm_num)

/-- Razlaga: T² je premosorazmeren z l; graf je premica skozi izhodišče z naklonom 4π²/g.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#linearizacija
besedilo: »Zveza je premosorazmerna in graf je premica s smernim koeficientom $k = 4\pi^2/g$« -/
theorem linearizacija (T : ℝ → ℝ) (g : ℝ) (hg : 0 < g) (h : ∀ l, 0 ≤ l → T l = 2 * Real.pi * √(l / g)) : (T 0) ^ 2 = 0 ∧
    (∀ l, 0 ≤ l → (T l) ^ 2 = 4 * Real.pi ^ 2 / g * l) ∧ ∀ x y, 0 ≤ x → x < y → ((T y) ^ 2 - (T x) ^ 2) / (y - x) = 4 * Real.pi ^ 2 / g := by
  have e : ∀ l, 0 ≤ l → (T l) ^ 2 = 4 * Real.pi ^ 2 / g * l := fun l hl =>
    (nihalo l g (T l) hl hg (by rw [h l hl]; have := Real.pi_pos; positivity)).1 (h l hl)
  refine ⟨by rw [e 0 le_rfl, mul_zero], e, fun x y hx hxy => ?_⟩
  exact naklon _ 0 x _ y _ hxy.ne (by rw [e x hx, add_zero]) (by rw [e y (hx.trans hxy.le), add_zero])

example := (linearizacija (fun l => 2 * Real.pi * √(l / 1)) 1 one_pos (fun _ _ => rfl)).2.2 0 1 le_rfl one_pos

/-- Razlaga: iz naklona k = 4π²/g dobimo g.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#g-iz-naklona
besedilo: »$$g = \frac{4\pi^2}{k}$$« -/
theorem g_iz_naklona (k g : ℝ) (hk : 0 < k) (hg : 0 < g) : k = 4 * Real.pi ^ 2 / g ↔ g = 4 * Real.pi ^ 2 / k := by
  rw [eq_div_iff hg.ne', eq_div_iff hk.ne', mul_comm]

example := g_iz_naklona 1 1 one_pos one_pos

/-- Razlaga: pri stalnem pV je p premosorazmeren z 1/V, kot funkcija V pa ni linearen.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#brizga
besedilo: »tlak zraka obratno sorazmeren s prostornino, $p \cdot V$ je stalen. Graf $p$ proti $V$ je krivulja, graf $p$ proti $1/V$ pa premica skozi izhodišče.« -/
theorem brizga (p : ℝ → ℝ) (C : ℝ) (hC : 0 < C) (h : ∀ V, 0 < V → p V * V = C) : (∀ V, 0 < V → p V = C * (1 / V)) ∧
    ¬ ∃ k n : ℝ, ∀ V, 0 < V → p V = k * V + n := by
  have e : ∀ V, 0 < V → p V = C * (1 / V) := fun V hV => by rw [← h V hV]; field_simp
  refine ⟨e, ?_⟩
  rintro ⟨k, n, l⟩
  have a := l 1 one_pos
  have b := l 2 (by norm_num)
  have c := l 3 (by norm_num)
  rw [e _ (by norm_num)] at a b c
  linarith

example := (brizga (fun V => 1 / V) 1 one_pos (fun V hV => by field_simp)).1 1 one_pos

/-- Razlaga (premisli): T² = k(l + r) je premica z istim naklonom k, ki seka navpično os pri k·r > 0; g = 4π²/k ostane isti.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#premik
besedilo: »Prava zveza je $T^2 = k(l + r)$, zato premica seka navpično os nad izhodiščem, pri $k \cdot r$. Naklon in s tem $g$ ostaneta pravilna« -/
theorem premik (k r : ℝ) (hk : 0 < k) (hr : 0 < r) (g : ℝ) (hg : 0 < g) (hkg : k = 4 * Real.pi ^ 2 / g) : k * (0 + r) = k * r ∧ 0 < k * r ∧
    (∀ x y : ℝ, x ≠ y → (k * (y + r) - k * (x + r)) / (y - x) = k) ∧ g = 4 * Real.pi ^ 2 / k :=
  ⟨by rw [zero_add], by positivity, fun x y n => naklon k (k * r) x _ y _ n (by ring) (by ring), (g_iz_naklona k g hk hg).1 hkg⟩

example := (premik (4 * Real.pi ^ 2 / 1) 1 (by have := Real.pi_pos; positivity) one_pos 1 one_pos rfl).2.2.1 0 1 (by norm_num)

/-- Razlaga: T = 1,5 s da T² = 2,25 s²; na premici z naklonom 4,02 je tam l = 2,25/4,02, 0,56 m (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#odcitek
besedilo: »Izračunaš $T^2 = 2{,}25\,\mathrm{s^2}$, na navpični osi greš do premice in navzdol na vodoravno os: $l \approx 0{,}56\,\mathrm{m}$« -/
theorem odcitek (l : ℝ) (h : (1.5 : ℝ) ^ 2 = 4.02 * l) : (1.5 : ℝ) ^ 2 = 2.25 ∧ |l - 0.56| < 0.005 := by
  norm_num at h
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := odcitek (2.25 / 4.02) (by norm_num)

/-! ## Primer 1: rast -/

/-- Primer 1: rast je razlika, njena napaka je vsota napak obeh višin; δ = Δr/r natanko, ko je Δr = δ·r.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer1-obrazec
besedilo: »$r = h_2 - h_1$; $\Delta r = \Delta h_1 + \Delta h_2$; $\delta_r = \dfrac{\Delta r}{r}$« -/
theorem primer1_obrazec (h1 h2 d1 d2 r dr p : ℝ) (hd1 : 0 ≤ d1) (hd2 : 0 ≤ d2) (hr : r = h2 - h1) (hr0 : 0 < r) (hdr : AbsNap (fun x y => x - y) h2 h1 d2 d1 dr)
    (hp : dr = p * r) : r = h2 - h1 ∧ dr = d1 + d2 ∧ p = dr / r := by
  refine ⟨hr, ?_, by rw [hp]; field_simp⟩
  rw [hdr.unique (abs_razlika h2 h1 d2 d1 hd2 hd1), add_comm]

example := primer1_obrazec 1 2 1 1 1 _ 2 zero_le_one zero_le_one (by norm_num) one_pos (abs_razlika 2 1 1 1 zero_le_one zero_le_one) (by norm_num)

/-- Primer 1, korak 1.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer1-rast
besedilo: »$r = 153{,}0 - 148{,}5 = 4{,}5$ (v cm).« -/
theorem primer1_rast (h1 h2 : ℝ) (e1 : h1 = 148.5) (e2 : h2 = 153.0) : h2 - h1 = 4.5 := by rw [e1, e2]; norm_num

example := primer1_rast _ _ rfl rfl

/-- Primer 1, korak 2: največje odstopanje razlike je 0,4 cm.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer1-napaka
besedilo: »Pri razliki se absolutni napaki seštejeta: $\Delta r = 0{,}2 + 0{,}2 = 0{,}4$ (v cm).« -/
theorem primer1_napaka : (0.2 + 0.2 : ℝ) = 0.4 ∧ AbsNap (fun x y => x - y) 153.0 148.5 0.2 0.2 0.4 := by
  have := abs_razlika 153.0 148.5 0.2 0.2 (by norm_num) (by norm_num)
  have e : (0.2 + 0.2 : ℝ) = 0.4 := by norm_num
  rw [e] at this; exact ⟨e, this⟩

/-- Primer 1, korak 3: 0,089 (na tisočinko), okoli 9 % (na celo).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer1-relativna
besedilo: »$$\delta_r = \frac{0{,}4}{4{,}5} \approx 0{,}089$$« -/
theorem primer1_relativna : |(0.4 / 4.5 : ℝ) - 0.089| < 0.0005 ∧ |0.4 / 4.5 - pr 9| < pr 0.5 := by
  simp only [abs_lt, pr]; norm_num

/-- Primer 1, odgovor: rast (4,5 ± 0,4) cm; višini imata relativno napako 0,13 % (na stotinko odstotka), rast 9 % (na celo).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer1-odgovor
besedilo: »deček je zrasel $(4{,}5 \pm 0{,}4)\,\mathrm{cm}$. Vsaka višina ima relativno napako le $0{,}13\,\%$, rast pa $9\,\%$« -/
theorem primer1_odgovor : (153.0 - 148.5 : ℝ) = 4.5 ∧ AbsNap (fun x y => x - y) 153.0 148.5 0.2 0.2 0.4 ∧ |0.2 / 148.5 - pr 0.13| < pr 0.005 ∧
    |0.2 / 153.0 - pr 0.13| < pr 0.005 ∧ |0.4 / 4.5 - pr 9| < pr 0.5 := by
  refine ⟨by norm_num, primer1_napaka.2, ?_⟩
  simp only [abs_lt, pr]; norm_num

/-! ## Primer 2: ITM -/

/-- Primer 2: relativna napaka m/h² je δm + 2δh; absolutna napaka je Δ = δ·ITM natanko, ko je δ = Δ/ITM.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-obrazec
besedilo: »$\delta_\mathrm{ITM} = \delta_m + 2\,\delta_h$; $\Delta\mathrm{ITM} = \delta_\mathrm{ITM} \cdot \mathrm{ITM}$« -/
theorem primer2_obrazec (m h p q d D : ℝ) (hm : 0 < m) (hh : 0 < h) (hp : 0 ≤ p) (hq : 0 ≤ q) (hd : RelNap (fun m h => m / h ^ 2) m h p q d)
    (hD : d = D / (m / h ^ 2)) : d = p + 2 * q ∧ D = d * (m / h ^ 2) := by
  refine ⟨hd.unique (rel_itm m h p q hm.ne' hh.ne' hp hq), ?_⟩
  rw [hD]; field_simp

example := primer2_obrazec 1 1 1 1 _ 3 one_pos one_pos zero_le_one zero_le_one (rel_itm 1 1 1 1 one_ne_zero one_ne_zero zero_le_one zero_le_one) (by norm_num)

/-- Primer 2, korak 1: 21,63 (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-vrednost
besedilo: »$$\mathrm{ITM} = \frac{64{,}0}{1{,}72^2} \approx 21{,}63$$« -/
theorem primer2_vrednost : |(64.0 / 1.72 ^ 2 : ℝ) - 21.63| < 0.005 := by rw [abs_lt]; norm_num

/-- Primer 2, korak 2: relativna napaka mase (na štiri decimalke).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-masa
besedilo: »$$\delta_m = \frac{0{,}5}{64{,}0} \approx 0{,}0078$$« -/
theorem primer2_masa : |(0.5 / 64.0 : ℝ) - 0.0078| < 0.00005 := by rw [abs_lt]; norm_num

/-- Primer 2, korak 2: relativna napaka višine (na štiri decimalke).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-visina
besedilo: »$$\delta_h = \frac{0{,}01}{1{,}72} \approx 0{,}0058$$« -/
theorem primer2_visina : |(0.01 / 1.72 : ℝ) - 0.0058| < 0.00005 := by rw [abs_lt]; norm_num

/-- Primer 2, korak 3: višina šteje dvakrat.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-vstavi
besedilo: »$$\delta_\mathrm{ITM} = 0{,}78\,\% + 2 \cdot 0{,}58\,\%$$« -/
theorem primer2_vstavi (d : ℝ) (hd : RelNap (fun m h => m / h ^ 2) 64.0 1.72 (pr 0.78) (pr 0.58) d) : d = pr 0.78 + 2 * pr 0.58 :=
  hd.unique (rel_itm 64.0 1.72 _ _ (by norm_num) (by norm_num) (by norm_num [pr]) (by norm_num [pr]))

example := primer2_vstavi _ (rel_itm 64.0 1.72 (pr 0.78) (pr 0.58) (by norm_num) (by norm_num) (by norm_num [pr]) (by norm_num [pr]))

/-- Primer 2, korak 3: 0,78 + 2·0,58 je natanko 1,94; brez zaokroževanja je na stotinko odstotka enako.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-relativna
besedilo: »$$\delta_\mathrm{ITM} = 1{,}94\,\%$$« -/
theorem primer2_relativna : pr 0.78 + 2 * pr 0.58 = pr 1.94 ∧ |0.5 / 64.0 + 2 * (0.01 / 1.72) - pr 1.94| < pr 0.005 := by
  simp only [abs_lt, pr]; norm_num

/-- Primer 2, korak 4: iz δ = Δ/ITM sledi Δ = δ·ITM z vrednostma 1,94 % in 21,63.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-absolutna-vstavi
besedilo: »$$\Delta\mathrm{ITM} = 0{,}0194 \cdot 21{,}63$$« -/
theorem primer2_absolutna_vstavi (D : ℝ) (h : D / 21.63 = pr 1.94) : D = 0.0194 * 21.63 := by
  rw [div_eq_iff (by norm_num)] at h; rw [h, pr]; norm_num

example := primer2_absolutna_vstavi (pr 1.94 * 21.63) (by norm_num [pr])

/-- Primer 2, korak 4: 0,42 (na stotinko), na eno mesto 0,4.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-absolutna
besedilo: »$$\Delta\mathrm{ITM} \approx 0{,}42$$« -/
theorem primer2_absolutna : |(0.0194 * 21.63 : ℝ) - 0.42| < 0.005 ∧ |(0.0194 * 21.63 : ℝ) - 0.4| < 0.05 := by simp only [abs_lt]; norm_num

/-- Primer 2, odgovor: 21,6 ± 0,4 (na desetinko, brez vmesnega zaokroževanja); prispevek višine 2δh je večji od δm.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer2-odgovor
besedilo: »\mathrm{ITM} = (21{,}6 \pm 0{,}4)\,\mathrm{kg/m^2}$. Napaka višine prispeva več kot napaka mase, ker je višina v kvadratu.« -/
theorem primer2_odgovor : |(64.0 / 1.72 ^ 2 : ℝ) - 21.6| < 0.05 ∧ |(0.5 / 64.0 + 2 * (0.01 / 1.72)) * (64.0 / 1.72 ^ 2) - (0.4 : ℝ)| < 0.05 ∧
    (0.5 / 64.0 : ℝ) < 2 * (0.01 / 1.72) := by simp only [abs_lt]; norm_num

/-! ## Primer 3: težni pospešek z grafa -/

/-- Primer 3: za nihalo z zvezo T² = (4π²/g) l je naklon med dvema točkama k, iz njega g, za vsako dolžino pa T² = k l.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer3-obrazec
besedilo: »$k = (T_B^2 - T_A^2)/(l_B - l_A)$; $g = 4\pi^2/k$; $T^2 = k \cdot l$« -/
theorem primer3_obrazec (g k lA lB TA TB l T : ℝ) (hg : 0 < g) (hl : lA ≠ lB) (hA : TA ^ 2 = 4 * Real.pi ^ 2 / g * lA) (hB : TB ^ 2 = 4 * Real.pi ^ 2 / g * lB)
    (hT : T ^ 2 = 4 * Real.pi ^ 2 / g * l) (hk : k = (TB ^ 2 - TA ^ 2) / (lB - lA)) : g = 4 * Real.pi ^ 2 / k ∧ T ^ 2 = k * l := by
  have e : k = 4 * Real.pi ^ 2 / g := by rw [hk]; exact naklon _ 0 _ _ _ _ hl (by rw [hA, add_zero]) (by rw [hB, add_zero])
  have kp : 0 < k := by rw [e]; have := Real.pi_pos; positivity
  exact ⟨(g_iz_naklona k g kp hg).1 e, by rw [hT, e]⟩

example := primer3_obrazec (4 * Real.pi ^ 2) 1 0 1 0 1 1 1 (by have := Real.pi_pos; positivity) (by norm_num) (by norm_num)
  (by have := Real.pi_pos; field_simp) (by have := Real.pi_pos; field_simp) (by norm_num)

/-- Primer 3, korak 1: naklon med A in B (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer3-naklon
besedilo: »$$k = \frac{3{,}82 - 0{,}40}{0{,}95 - 0{,}10} \approx 4{,}02$$« -/
theorem primer3_naklon : |((3.82 - 0.40) / (0.95 - 0.10) : ℝ) - 4.02| < 0.005 := by rw [abs_lt]; norm_num

/-- Primer 3, korak 2: 4π²/4,02 je 9,82 (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer3-g
besedilo: »$$g = \frac{4\pi^2}{4{,}02} \approx 9{,}82$$« -/
theorem primer3_g : |4 * Real.pi ^ 2 / 4.02 - 9.82| < 0.005 := by
  obtain ⟨a, b⟩ := pi_meje
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; norm_num; linarith

/-- Primer 3, korak 3: natanko 2,01.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer3-kvadrat
besedilo: »Pri $l = 0{,}50\,\mathrm{m}$ z grafa ali iz premice: $T^2 = 4{,}02 \cdot 0{,}50 = 2{,}01$ (v $\mathrm{s^2}$).« -/
theorem primer3_kvadrat (T : ℝ) (h : T ^ 2 = 4.02 * 0.50) : T ^ 2 = 2.01 := by rw [h]; norm_num

example := primer3_kvadrat (√(4.02 * 0.50)) (Real.sq_sqrt (by norm_num))

/-- Primer 3, korak 4: pozitivna rešitev T² = 2,01 je √2,01, 1,42 (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer3-cas
besedilo: »$T = \sqrt{2{,}01} \approx 1{,}42$ (v s).« -/
theorem primer3_cas (T : ℝ) (hT : 0 ≤ T) : (T ^ 2 = 2.01 ↔ T = √2.01) ∧ |√2.01 - 1.42| < 0.005 := by
  refine ⟨?_, ?_⟩
  · constructor
    · intro h; rw [← h, Real.sqrt_sq hT]
    · rintro rfl; exact Real.sq_sqrt (by norm_num)
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt]; exact Real.lt_sqrt_of_sq_lt (by norm_num)
    · rw [sub_lt_iff_lt_add, Real.sqrt_lt' (by norm_num)]; norm_num

example := primer3_cas 1 (by norm_num)

/-- Primer 3, odgovor: g se od 9,81 razlikuje za manj kot 0,02 m/s²; nihajni čas na stotinko.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer3-odgovor
besedilo: »$g \approx 9{,}82\,\mathrm{m/s^2}$, kar se dobro ujema s pričakovano vrednostjo; nihalo dolžine $0{,}50\,\mathrm{m}$ ima nihajni čas $1{,}42\,\mathrm{s}$.« -/
theorem primer3_odgovor : |4 * Real.pi ^ 2 / 4.02 - 9.82| < 0.005 ∧ |4 * Real.pi ^ 2 / 4.02 - 9.81| < 0.02 ∧ |√(4.02 * 0.50) - 1.42| < 0.005 := by
  have a := primer3_g
  refine ⟨a, ?_, by rw [show (4.02 * 0.50 : ℝ) = 2.01 by norm_num]; exact (primer3_cas 1 (by norm_num)).2⟩
  rw [abs_lt] at *; constructor <;> linarith [a.1, a.2]

/-! ## Primer 4 -/

/-- Primer 4: g iz enačbe nihala, δg = δl + 2δT in Δg = δg·g.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-obrazec
besedilo: »$g = 4\pi^2 l/T^2$; $\delta_g = \delta_l + 2\,\delta_T$; $\Delta g = \delta_g \cdot g$« -/
theorem primer4_obrazec (l T g p q d D : ℝ) (hl : 0 < l) (hT : 0 < T) (hg : 0 < g) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : T = 2 * Real.pi * √(l / g))
    (hd : RelNap gn l T p q d) (hD : d = D / g) : g = 4 * Real.pi ^ 2 * l / T ^ 2 ∧ d = p + 2 * q ∧ D = d * g :=
  ⟨(napaka_g l g T p q hl hg hT hp hq h).1, hd.unique (rel_g l T p q hl.ne' hT.ne' hp hq), by rw [hD]; field_simp⟩

example := primer4_obrazec 1 (2 * Real.pi) 1 1 1 _ 3 one_pos (by have := Real.pi_pos; positivity) one_pos zero_le_one zero_le_one (by simp)
  (rel_g 1 (2 * Real.pi) 1 1 one_ne_zero (by have := Real.pi_pos; positivity) zero_le_one zero_le_one) (by norm_num)

/-- Primer 4, korak 1: 9,857 (na tisočinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-g
besedilo: »$$g = \frac{4\pi^2 \cdot 0{,}800}{1{,}79^2} \approx 9{,}857$$« -/
theorem primer4_g : |4 * Real.pi ^ 2 * 0.800 / 1.79 ^ 2 - 9.857| < 0.0005 := by
  obtain ⟨a, b⟩ := pi_meje
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; norm_num; linarith

/-- Primer 4, korak 2: natanko 0,005, to je 0,5 %.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-dolzina
besedilo: »$$\delta_l = \frac{0{,}004}{0{,}800} = 0{,}005$$« -/
theorem primer4_dolzina : (0.004 / 0.800 : ℝ) = 0.005 ∧ (0.005 : ℝ) = pr 0.5 := by norm_num [pr]

/-- Primer 4, korak 2: 0,0112 (na štiri decimalke), to je 1,12 %.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-cas
besedilo: »$$\delta_T = \frac{0{,}02}{1{,}79} \approx 0{,}0112$$« -/
theorem primer4_cas : |(0.02 / 1.79 : ℝ) - 0.0112| < 0.00005 ∧ (0.0112 : ℝ) = pr 1.12 := by rw [abs_lt]; norm_num [pr]

/-- Primer 4 (premisli): vstavljeni relativni napaki.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-vstavi
besedilo: »$$\delta_g = 0{,}5\,\% + 2 \cdot 1{,}12\,\%$$« -/
theorem primer4_vstavi (d : ℝ) (hd : RelNap gn 0.800 1.79 (pr 0.5) (pr 1.12) d) : d = pr 0.5 + 2 * pr 1.12 :=
  hd.unique (rel_g 0.800 1.79 _ _ (by norm_num) (by norm_num) (by norm_num [pr]) (by norm_num [pr]))

example := primer4_vstavi _ (rel_g 0.800 1.79 (pr 0.5) (pr 1.12) (by norm_num) (by norm_num) (by norm_num [pr]) (by norm_num [pr]))

/-- Primer 4 (premisli): natanko 2,74 % iz zaokroženih vrednosti; brez zaokroževanja 2,73 % (na stotinko odstotka).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-relativna
besedilo: »$$\delta_g = 2{,}74\,\%$$« -/
theorem primer4_relativna : pr 0.5 + 2 * pr 1.12 = pr 2.74 ∧ |0.004 / 0.800 + 2 * (0.02 / 1.79) - pr 2.73| < pr 0.005 := by
  simp only [abs_lt, pr]; norm_num

/-- Primer 4 (premisli): 0,27 (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-absolutna
besedilo: »$$\Delta g = 0{,}0274 \cdot 9{,}857 \approx 0{,}27$$« -/
theorem primer4_absolutna : |(0.0274 * 9.857 : ℝ) - 0.27| < 0.005 := by rw [abs_lt]; norm_num

/-- Primer 4 (premisli): Δg na eno mesto 0,3 in g na desetinko 9,9; vrednost z grafa (9,82) je bližja 9,81 kot 9,857.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#primer4-rezultat
besedilo: »Zaokroženo je $\Delta g = 0{,}3\,\mathrm{m/s^2}$. Rezultat: $g = (9{,}9 \pm 0{,}3)\,\mathrm{m/s^2}$. Graf v primeru 3 je dal vrednost, bližjo pričakovani« -/
theorem primer4_rezultat : |(0.27 : ℝ) - 0.3| < 0.05 ∧ |(9.857 : ℝ) - 9.9| < 0.05 ∧ |4 * Real.pi ^ 2 / 4.02 - 9.81| < |4 * Real.pi ^ 2 * 0.800 / 1.79 ^ 2 - 9.81| := by
  have a := abs_lt.1 primer3_g
  have b := abs_lt.1 primer4_g
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  have c : 4 * Real.pi ^ 2 * 0.800 / 1.79 ^ 2 - 9.81 > 0.04 := by linarith [b.1]
  rw [abs_of_pos (show 0 < 4 * Real.pi ^ 2 / 4.02 - 9.81 by linarith [a.1]), abs_of_pos (by linarith)]; linarith [a.2]

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: odšteti napaki dasta 0, največje odstopanje razlike pa je 0,4 cm in ne 0; pri vsoti in razliki se napaki vedno seštejeta.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#napaka-odstevanje
besedilo: »»$0{,}2 - 0{,}2 = 0$, rast je točno $4{,}5\,\mathrm{cm}$.« Napake ne vedo, v katero smer odstopajo; v najslabšem primeru se seštejejo. Pri vsoti in razliki se absolutni napaki vedno seštejeta.« -/
theorem napaka_odstevanje : (0.2 - 0.2 : ℝ) = 0 ∧ ¬ AbsNap (fun x y => x - y) 153.0 148.5 0.2 0.2 0 ∧
    ∀ a b da db : ℝ, 0 ≤ da → 0 ≤ db → AbsNap (fun x y => x + y) a b da db (da + db) ∧ AbsNap (fun x y => x - y) a b da db (da + db) := by
  refine ⟨by norm_num, fun h => ?_, fun a b da db ha hb => ⟨abs_vsota a b da db ha hb, abs_razlika a b da db ha hb⟩⟩
  have := h.unique primer1_napaka.2; norm_num at this

example := napaka_odstevanje.2.2 1 1 1 1 (by norm_num) (by norm_num)

/-- Pogosta napaka: pri δT > 0 je δl + δT manj od prave relativne napake δl + 2δT; pri potenci se pomnoži z eksponentom.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#napaka-eksponent
besedilo: »$\delta_g = \delta_l + \delta_T$ je premalo, ker je $T$ v kvadratu. Pri potenci relativno napako pomnožiš z eksponentom.« -/
theorem napaka_eksponent (l T p q : ℝ) (hl : l ≠ 0) (hT : T ≠ 0) (hp : 0 ≤ p) (hq : 0 < q) (n : ℕ) : p + q < p + 2 * q ∧ RelNap gn l T p q (p + 2 * q) ∧
    ¬ RelNap gn l T p q (p + q) ∧ RelNap (fun x _ => x ^ n) T 1 q 0 (n * q) := by
  have a := rel_g l T p q hl hT hp hq.le
  exact ⟨by linarith, a, fun h => by linarith [h.unique a], rel_potenca n T q hT hq.le⟩

example := napaka_eksponent 1 1 0 1 one_ne_zero one_ne_zero le_rfl one_pos 2

/-- Zaokroževanje na desetinko: y je večkratnik 0,1, oddaljen za manj kot 0,05. -/
def Zaokr (x y : ℝ) : Prop := (∃ k : ℤ, y = k * 0.1) ∧ |x - y| < 0.05

/-- Pogosta napaka: nezaokrožena napaka (0,5 % + 2·0,02/1,79)·9,857 je 0,2696 (na štiri mesta); 0,2696 (prva veljavna števka je na desetinkah) se zaokroži na 0,3 in 9,857 na isto decimalno mesto na 9,9; drugih možnosti ni.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#napaka-mesta
besedilo: »Napako zaokroži na eno veljavno mesto, rezultat na isto decimalno mesto: $(9{,}9 \pm 0{,}3)\,\mathrm{m/s^2}$.« -/
theorem napaka_mesta : |(0.005 + 2 * (0.02 / 1.79)) * 9.857 - (0.2696 : ℝ)| < 0.00005 ∧ (0.1 : ℝ) ≤ 0.2696 ∧ (0.2696 : ℝ) < 1 ∧
    (∀ y, Zaokr 0.2696 y ↔ y = 0.3) ∧ ∀ y, Zaokr 9.857 y ↔ y = 9.9 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, by norm_num, fun y => ⟨?_, ?_⟩, fun y => ⟨?_, ?_⟩⟩
  · rintro ⟨⟨k, rfl⟩, h⟩
    rw [abs_lt] at h
    have h1 : (2 : ℝ) < k := by linarith [h.2]
    have h2 : (k : ℝ) < 4 := by linarith [h.1]
    have h3 : (2 : ℤ) < k := by exact_mod_cast h1
    have h4 : k < (4 : ℤ) := by exact_mod_cast h2
    rw [show k = 3 by omega]; norm_num
  · rintro rfl; exact ⟨⟨3, by norm_num⟩, by rw [abs_lt]; norm_num⟩
  · rintro ⟨⟨k, rfl⟩, h⟩
    rw [abs_lt] at h
    have h1 : (98 : ℝ) < k := by linarith [h.2]
    have h2 : (k : ℝ) < 100 := by linarith [h.1]
    have h3 : (98 : ℤ) < k := by exact_mod_cast h1
    have h4 : k < (100 : ℤ) := by exact_mod_cast h2
    rw [show k = 99 by omega]; norm_num
  · rintro rfl; exact ⟨⟨99, by norm_num⟩, by rw [abs_lt]; norm_num⟩

/-- Povzetek: absolutni napaki vsote in razlike.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#povzetek-vsota
besedilo: »**Vsota ali razlika**: absolutni napaki se seštejeta, $\Delta x = \Delta a + \Delta b$.« -/
theorem povzetek_vsota (a b da db : ℝ) (ha : 0 ≤ da) (hb : 0 ≤ db) : AbsNap (fun x y => x + y) a b da db (da + db) ∧ AbsNap (fun x y => x - y) a b da db (da + db) :=
  ⟨abs_vsota a b da db ha hb, abs_razlika a b da db ha hb⟩

example := povzetek_vsota 1 1 1 1 (by norm_num) (by norm_num)

/-- Povzetek: relativni napaki produkta in količnika (v prvem redu).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#povzetek-produkt
besedilo: »**Produkt ali količnik** (majhne napake): relativni napaki se seštejeta, $\delta_x = \delta_a + \delta_b$.« -/
theorem povzetek_produkt (a b p q : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    RelNap (fun x y => x * y) a b p q (p + q) ∧ RelNap (fun x y => x / y) a b p q (p + q) := ⟨rel_produkt a b p q ha hb hp hq, rel_kolicnik a b p q ha hb hp hq⟩

example := povzetek_produkt 1 1 1 1 one_ne_zero one_ne_zero zero_le_one zero_le_one

/-- Povzetek: potenca in nihalo (v prvem redu).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#povzetek-potenca
besedilo: »**Potenca** $a^n$ (majhne napake): relativna napaka je $n\,\delta_a$; za nihalo $\delta_g = \delta_l + 2\,\delta_T$.« -/
theorem povzetek_potenca (n : ℕ) (a l T p q : ℝ) (ha : a ≠ 0) (hl : l ≠ 0) (hT : T ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    RelNap (fun x _ => x ^ n) a 1 p 0 (n * p) ∧ RelNap gn l T p q (p + 2 * q) := ⟨rel_potenca n a p ha hp, rel_g l T p q hl hT hp hq⟩

example := povzetek_potenca 2 1 1 1 1 1 one_ne_zero one_ne_zero one_ne_zero zero_le_one zero_le_one

/-- Povzetek: naklon grafa T² proti l med poljubnima dolžinama je 4π²/g.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#povzetek-naklon
besedilo: »**Naklon** iz dveh oddaljenih točk na premici, z enotami; nihalo: $k = 4\pi^2/g$.« -/
theorem povzetek_naklon (T : ℝ → ℝ) (g : ℝ) (hg : 0 < g) (h : ∀ l, 0 ≤ l → T l = 2 * Real.pi * √(l / g)) (x y : ℝ) (hx : 0 ≤ x) (hxy : x < y) :
    ((T y) ^ 2 - (T x) ^ 2) / (y - x) = 4 * Real.pi ^ 2 / g := (linearizacija T g hg h).2.2 x y hx hxy

example := povzetek_naklon (fun l => 2 * Real.pi * √(l / 1)) 1 one_pos (fun _ _ => rfl) 0 1 le_rfl one_pos

/-- Povzetek: T² je premosorazmeren z l, p pa z 1/V.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#povzetek-linearizacija
besedilo: »rišeš $T^2$ proti $l$ ali $p$ proti $1/V$, da dobiš premico.« -/
theorem povzetek_linearizacija (T p : ℝ → ℝ) (g C : ℝ) (hg : 0 < g) (hC : 0 < C) (h : ∀ l, 0 ≤ l → T l = 2 * Real.pi * √(l / g)) (h' : ∀ V, 0 < V → p V * V = C) :
    (∃ k, ∀ l, 0 ≤ l → (T l) ^ 2 = k * l) ∧ ∃ k, ∀ V, 0 < V → p V = k * (1 / V) :=
  ⟨⟨_, (linearizacija T g hg h).2.1⟩, ⟨C, (brizga p C hC h').1⟩⟩

example := povzetek_linearizacija (fun l => 2 * Real.pi * √(l / 1)) (fun V => 1 / V) 1 1 one_pos one_pos (fun _ _ => rfl) (fun V hV => by field_simp)

/-! ## Drugače: z analogijo -/

/-- Analogija: pri dveh omarah z napako ±1 cm sta vsota višin in razmik (razlika) negotova za ±2 cm.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#omari
besedilo: »Če zložiš dve omari drugo vrh druge in je vsaka visoka $\pm 1\,\mathrm{cm}$, je skupna višina negotova za $\pm 2\,\mathrm{cm}$. Če eno omaro postaviš na tla in drugo obesiš nad njo, je tudi razmik med njima negotov za $\pm 2\,\mathrm{cm}$:« -/
theorem omari (a b : ℝ) : AbsNap (fun x y => x + y) a b 1 1 2 ∧ AbsNap (fun x y => x - y) a b 1 1 2 := by
  have h := abs_vsota a b 1 1 (by norm_num) (by norm_num)
  have h' := abs_razlika a b 1 1 (by norm_num) (by norm_num)
  norm_num at h h'
  exact ⟨h, h'⟩

/-- Analogija: 5 % več blaga po 3 % višji ceni stane 8,15 % več, okoli 8 % (na celo), ne glede na količino in ceno.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#cene
besedilo: »Če kupiš $5\,\%$ več blaga, ki je $3\,\%$ dražje, plačaš okoli $8\,\%$ več« -/
theorem cene (m c : ℝ) (hm : 0 < m) (hc : 0 < c) : (m * (1 + pr 5) * (c * (1 + pr 3)) - m * c) / (m * c) = pr 8.15 ∧ |(8.15 : ℝ) - 8| < 0.5 := by
  refine ⟨?_, by rw [abs_lt]; norm_num⟩
  unfold pr; field_simp; norm_num

example := cene 1 1 one_pos one_pos

/-- Vsakdanje življenje: odmerek je produkt (mg na kg krat masa), zato je njegova relativna napaka vsaj tolikšna kot relativna napaka tehtanja.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#odmerek
besedilo: »odmerek je produkt, zato ima vsaj tako veliko relativno napako kot tehtanje.« -/
theorem odmerek (m p q d : ℝ) (hm : 0 < m) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : RelNap (fun x y => x * y) 10 m p q d) : q ≤ d := by
  rw [h.unique (rel_produkt 10 m p q (by norm_num) hm.ne' hp hq)]; linarith

example := odmerek 1 1 1 _ one_pos zero_le_one zero_le_one (rel_produkt 10 1 1 1 (by norm_num) one_ne_zero zero_le_one zero_le_one)

/-! ## Preveri se -/

/-- Kviz 2: pri vsoti se najslabša primera združita: največje odstopanje je vsota.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-vsota
besedilo: »To pravilo drži: najslabša primera obeh meritev se pri seštevanju združita.« -/
theorem kviz_vsota (a b da db : ℝ) (ha : 0 ≤ da) (hb : 0 ≤ db) : (a + da) + (b + db) - (a + b) = da + db ∧ AbsNap (fun x y => x + y) a b da db (da + db) :=
  ⟨by ring, abs_vsota a b da db ha hb⟩

example := kviz_vsota 1 1 1 1 (by norm_num) (by norm_num)

/-- Kviz 2: pri količniku in produktu isto pravilo (v prvem redu).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-kolicnik
besedilo: »To pravilo drži: tudi pri količniku se relativni napaki seštejeta, kot pri produktu.« -/
theorem kviz_kolicnik (a b p q : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    RelNap (fun x y => x / y) a b p q (p + q) ∧ RelNap (fun x y => x * y) a b p q (p + q) := ⟨rel_kolicnik a b p q ha hb hp hq, rel_produkt a b p q ha hb hp hq⟩

example := kviz_kolicnik 1 1 1 1 one_ne_zero one_ne_zero zero_le_one zero_le_one

/-- Kviz 2: kvadrat je produkt enakih faktorjev, relativna napaka je δ + δ (v prvem redu).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-kvadrat
besedilo: »To drži: kvadrat je produkt dveh enakih faktorjev, zato se ista relativna napaka sešteje dvakrat.« -/
theorem kviz_kvadrat (a p : ℝ) (ha : a ≠ 0) (hp : 0 ≤ p) : a ^ 2 = a * a ∧ RelNap (fun x _ => x ^ 2) a 1 p 0 (p + p) := by
  refine ⟨sq a, ?_⟩
  have := (kvadrat_kub a p ha hp).2.1
  rwa [two_mul] at this

example := kviz_kvadrat 1 1 one_ne_zero zero_le_one

/-- Kviz 2: napaka rasti iz višin z napako 0,2 cm je 0,4 cm in ne 0.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-razlika
besedilo: »Pri razliki se absolutni napaki prav tako seštejeta. Rast $(4{,}5 \pm 0{,}4)\,\mathrm{cm}$ iz primera 1 ni natančna na $0$.« -/
theorem kviz_razlika (a b da db : ℝ) (ha : 0 ≤ da) (hb : 0 ≤ db) : AbsNap (fun x y => x - y) a b da db (da + db) ∧
    AbsNap (fun x y => x - y) 153.0 148.5 0.2 0.2 0.4 ∧ ¬ AbsNap (fun x y => x - y) 153.0 148.5 0.2 0.2 0 :=
  ⟨abs_razlika a b da db ha hb, primer1_napaka.2, napaka_odstevanje.2.1⟩

example := kviz_razlika 1 1 1 1 (by norm_num) (by norm_num)

/-- Kviz 3: iz časa desetih nihajev 10·T dobimo z deljenjem nihajni čas enega.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-deljenje
besedilo: »Ker čas deli z $10$, dobi nihajni čas enega nihaja« -/
theorem kviz_deljenje (T t : ℝ) (h : t = 10 * T) : t / 10 = T := by rw [h]; ring

example := kviz_deljenje 1 10 (by norm_num)

/-- Kviz 3: 0,2/10 = 0,02; relativna napaka 0,2/(10T) je desetina relativne napake 0,2/T pri enem nihaju.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-deset-nihajev
besedilo: »$\Delta T = \Delta t_{10}/10 = 0{,}02\,\mathrm{s}$; relativna napaka časa je desetkrat manjša.« -/
theorem kviz_deset_nihajev (T : ℝ) (hT : 0 < T) : (0.2 / 10 : ℝ) = 0.02 ∧ 0.2 / (10 * T) = 0.2 / T / 10 := ⟨by norm_num, by field_simp⟩

example := kviz_deset_nihajev 1 one_pos

/-- Kviz 4: 4 je naklon premice skozi (0; 0) in (0,8; 3,2); g je 4π²/k, kar ni 4.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-naklon
besedilo: »To je naklon $k$ v $\mathrm{s^2/m}$. Težni pospešek je $g = \dfrac{4\pi^2}{k}$.« -/
theorem kviz_naklon (g : ℝ) (hg : 0 < g) (h : (3.2 - 0) / (0.8 - 0) = 4 * Real.pi ^ 2 / g) : ((3.2 - 0) / (0.8 - 0) : ℝ) = 4 ∧ g = 4 * Real.pi ^ 2 / 4 ∧ g ≠ 4 := by
  have e : ((3.2 - 0) / (0.8 - 0) : ℝ) = 4 := by norm_num
  rw [e] at h
  have a := (g_iz_naklona 4 g (by norm_num) hg).1 h
  exact ⟨e, a, by rw [a]; intro n; linarith [pi_meje.1]⟩

example := kviz_naklon (Real.pi ^ 2) (by have := Real.pi_pos; positivity) (by norm_num)

/-- Kviz 4: 4π²·4 je 158 (na celo); iz k = 4π²/g sledi g = 4π²/k.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-mnozenje
besedilo: »Pomnožil si $4\pi^2 \cdot k$. Naklon je $\dfrac{4\pi^2}{g}$, zato $g = \dfrac{4\pi^2}{k}$.« -/
theorem kviz_mnozenje (k g : ℝ) (hk : 0 < k) (hg : 0 < g) : |4 * Real.pi ^ 2 * 4 - 158| < 0.5 ∧ (k = 4 * Real.pi ^ 2 / g ↔ g = 4 * Real.pi ^ 2 / k) := by
  refine ⟨?_, g_iz_naklona k g hk hg⟩
  rw [abs_lt]; constructor <;> linarith [pi_meje.1, pi_meje.2]

example := kviz_mnozenje 1 1 one_pos one_pos

/-- Kviz 4: 1/4 = 0,25; pravilni g je 4π²-krat toliko.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-obratna
besedilo: »To je $\dfrac{1}{k}$; manjka faktor $4\pi^2$.« -/
theorem kviz_obratna : (1 / 4 : ℝ) = 0.25 ∧ 4 * Real.pi ^ 2 / 4 = 4 * Real.pi ^ 2 * (1 / 4) := ⟨by norm_num, by ring⟩

/-- Kviz 4: naklon natanko 4,0, težni pospešek 9,87 (na stotinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-graf
besedilo: »$k = \dfrac{3{,}2\,\mathrm{s^2}}{0{,}8\,\mathrm{m}} = 4{,}0\,\mathrm{s^2/m}$, $g = \dfrac{4\pi^2}{4{,}0} \approx 9{,}87\,\mathrm{m/s^2}$.« -/
theorem kviz_graf : (3.2 / 0.8 : ℝ) = 4.0 ∧ |4 * Real.pi ^ 2 / 4.0 - 9.87| < 0.005 := by
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith [pi_meje.1, pi_meje.2]

/-- Kviz 5: korak 1: 0,002/0,500 je natanko 0,4 %.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-ana-dolzina
besedilo: »Relativna napaka dolžine je pravilna: absolutna napaka, deljena z izmerjeno vrednostjo.« -/
theorem kviz_ana_dolzina : 0.002 / 0.500 = pr 0.4 := by norm_num [pr]

/-- Kviz 5: korak 4 pravilno pomnoži δ z g (0,018·9,79 je na desetinko 0,2), a z napačnim δ: s pravim 3,2 % je Δg na desetinko 0,3.
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-ana-korak4
besedilo: »Korak 4 pravilno pretvori relativno napako v absolutno; napačen je le zato, ker je napačen $\delta_g$.« -/
theorem kviz_ana_korak4 (D g d : ℝ) (hg : 0 < g) (h : d = D / g) : D = d * g ∧ |(0.018 * 9.79 : ℝ) - 0.2| < 0.05 ∧ |(0.032 * 9.79 : ℝ) - 0.3| < 0.05 := by
  refine ⟨by rw [h]; field_simp, ?_⟩
  simp only [abs_lt]; norm_num

example := kviz_ana_korak4 1 1 1 one_pos (by norm_num)

/-- Kviz 5: pravilno δg = 0,4 % + 2·1,4 % = 3,2 %, Δg ≈ 0,3 m/s² (na desetinko).
trditev: FIZ-SS-4/meritve-grafi-in-porocilo#kviz-ana
besedilo: »$T$ je v formuli na kvadrat, zato $\delta_g = 0{,}4\,\% + 2 \cdot 1{,}4\,\% = 3{,}2\,\%$ in $\Delta g \approx 0{,}3\,\mathrm{m/s^2}$.« -/
theorem kviz_ana (d : ℝ) (hd : RelNap gn 0.500 1.42 (pr 0.4) (pr 1.4) d) : d = pr 0.4 + 2 * pr 1.4 ∧ d = pr 3.2 ∧ |d * 9.79 - 0.3| < 0.05 := by
  have e := hd.unique (rel_g 0.500 1.42 _ _ (by norm_num) (by norm_num) (by norm_num [pr]) (by norm_num [pr]))
  refine ⟨e, by rw [e]; norm_num [pr], ?_⟩
  rw [e, abs_lt]; norm_num [pr]

example := kviz_ana _ (rel_g 0.500 1.42 (pr 0.4) (pr 1.4) (by norm_num) (by norm_num) (by norm_num [pr]) (by norm_num [pr]))

end Evklid.Lekcije.FIZ_SS_4.MeritveGrafiInPorocilo
