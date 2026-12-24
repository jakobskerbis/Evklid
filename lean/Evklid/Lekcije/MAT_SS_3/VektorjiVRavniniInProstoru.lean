/-
vir: content/lessons/MAT-SS-3/vektorji-v-ravnini-in-prostoru.md
sha256: 36e6d8bfe8bf0867a15303e78da08493cdcd095179d575d803831104b0efa38a
Model: vektor ravnine/prostora je element `EuclideanSpace ℝ (Fin 2)` / `(Fin 3)` (`!₂[a_x, a_y, a_z]`),
dolžina je evklidska norma, točka je dana s krajevnim vektorjem; »enako usmerjena« = `SameRay`, kolinearna
oziroma koplanarni = linearno odvisni, nekolinearna oziroma nekoplanarni = `LinearIndependent`; komponenta aₓ vektorja a je
`a 0`, vzporedni premici sta `∥` na `line[ℝ, P, Q]`. Enote so izpuščene, na sliki vlačilcev je enota 10 kN. »≈« pomeni napako
manj kot pol zadnjega zapisanega mesta. Tok kajaka ne upočasni: čas, v katerem komponenta čez reko doseže 60 m, je pri vsaki
hitrosti toka enak.
Ni v Leanu: uvodna zgodba in fizikalna razlaga »del truda se izniči«;
definicija vektorja kot razreda puščic (le kot model: puščica od P do P + v⃗ je v⃗ za vsak P); opis
koordinatnega sistema; risba vlačilcev (dokazane so koordinate) in simulacija; geometrijska utemeljitev pri
saneh z rombom in enakostraničnima trikotnikoma (dokazan je rezultat z računom, s kotom 2π/3 in s kosinusnim
izrekom); pri Nalogi 2 c) »romb s pravim kotom je kvadrat« kot geometrijski sklep (dokazane so vse štiri
stranice 3, AB⃗·BC⃗ = 0 in z obratom Pitagorovega izreka ∠ABC = π/2, `naloga2c_pravi_kot`); Preveri se 1 (definicija istega vektorja, ni računska
trditev); vrstica »k = 0« v tabeli (prekratka za citat; 0·a⃗ = 0⃗ je v `nasprotni_vektor`); »Drugače« (analogija; ponavljanje
navodila je dokazano); vprašanja, dani podatki, navodila za simulacijo, seznam simbolov in točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.VektorjiVRavniniInProstoru

open InnerProductGeometry Real
open scoped Affine

/-! ## Model: vektorji ravnine in prostora po komponentah -/

/-- Ravnina ℝ² (vektor `!₂[a_x, a_y]`, dolžina je evklidska norma). -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)

/-- Prostor ℝ³ (vektor `!₂[a_x, a_y, a_z]`). -/
abbrev R3 := EuclideanSpace ℝ (Fin 3)

/-- Razlaga in Povzetek: a⃗ + b⃗ = (a_x + b_x, a_y + b_y) v ravnini.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#vsota2
besedilo: »$$\vec a + \vec b = (a_x + b_x,\ a_y + b_y,\ a_z + b_z)$$« -/
theorem vsota2 (a₁ a₂ b₁ b₂ : ℝ) : (!₂[a₁, a₂] : R2) + !₂[b₁, b₂] = !₂[a₁ + b₁, a₂ + b₂] := by
  ext i; fin_cases i <;> simp

/-- Razlaga in Povzetek: a⃗ + b⃗ = (a_x + b_x, a_y + b_y, a_z + b_z) v prostoru.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#vsota3
besedilo: »$$\vec a + \vec b = (a_x + b_x,\ a_y + b_y,\ a_z + b_z)$$« -/
theorem vsota3 (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    (!₂[a₁, a₂, a₃] : R3) + !₂[b₁, b₂, b₃] = !₂[a₁ + b₁, a₂ + b₂, a₃ + b₃] := by
  ext i; fin_cases i <;> simp

/-- Razlaga in Povzetek: razlika po komponentah v ravnini.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#razlika2
besedilo: »Seštej, odštej ali pomnoži s številom po komponentah.« -/
theorem razlika2 (a₁ a₂ b₁ b₂ : ℝ) : (!₂[a₁, a₂] : R2) - !₂[b₁, b₂] = !₂[a₁ - b₁, a₂ - b₂] := by
  ext i; fin_cases i <;> simp

/-- Razlaga in Povzetek: razlika po komponentah v prostoru.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#razlika3
besedilo: »Seštej, odštej ali pomnoži s številom po komponentah.« -/
theorem razlika3 (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    (!₂[a₁, a₂, a₃] : R3) - !₂[b₁, b₂, b₃] = !₂[a₁ - b₁, a₂ - b₂, a₃ - b₃] := by
  ext i; fin_cases i <;> simp

/-- Razlaga in Povzetek: k·a⃗ = (k a_x, k a_y) v ravnini.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#produkt2
besedilo: »$$k\vec a = (k a_x,\ k a_y,\ k a_z)$$« -/
theorem produkt2 (k a₁ a₂ : ℝ) : k • (!₂[a₁, a₂] : R2) = !₂[k * a₁, k * a₂] := by
  ext i; fin_cases i <;> simp

/-- Razlaga in Povzetek: k·a⃗ = (k a_x, k a_y, k a_z) v prostoru.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#produkt3
besedilo: »$$k\vec a = (k a_x,\ k a_y,\ k a_z)$$« -/
theorem produkt3 (k a₁ a₂ a₃ : ℝ) : k • (!₂[a₁, a₂, a₃] : R3) = !₂[k * a₁, k * a₂, k * a₃] := by
  ext i; fin_cases i <;> simp

/-- Razlaga in Povzetek: |a⃗| = √(a_x² + a_y²) v ravnini (Pitagorov izrek).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#dolzina2
besedilo: »(v ravnini brez $a_z$): $$|\vec a| = \sqrt{a_x^2 + a_y^2 + a_z^2}$$« -/
theorem dolzina2 (a₁ a₂ : ℝ) : ‖(!₂[a₁, a₂] : R2)‖ = √(a₁ ^ 2 + a₂ ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two]

/-- Razlaga in Povzetek: |a⃗| = √(a_x² + a_y² + a_z²) v prostoru.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#dolzina3
besedilo: »$$|\vec a| = \sqrt{a_x^2 + a_y^2 + a_z^2}$$« -/
theorem dolzina3 (a₁ a₂ a₃ : ℝ) : ‖(!₂[a₁, a₂, a₃] : R3)‖ = √(a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_three]

/-! ## Splošna pravila -/

/-- Vektorja v ravnini sta enaka natanko tedaj, ko se ujemata po komponentah.
pomozno -/
theorem e2_iff {a₁ a₂ b₁ b₂ : ℝ} : (!₂[a₁, a₂] : R2) = !₂[b₁, b₂] ↔ a₁ = b₁ ∧ a₂ = b₂ :=
  ⟨fun h => ⟨by simpa using congrArg (fun v : R2 => v 0) h, by simpa using congrArg (fun v : R2 => v 1) h⟩,
    fun ⟨h1, h2⟩ => by rw [h1, h2]⟩

/-- Vektorja v prostoru sta enaka natanko tedaj, ko se ujemata po komponentah.
pomozno -/
theorem e3_iff {a₁ a₂ a₃ b₁ b₂ b₃ : ℝ} : (!₂[a₁, a₂, a₃] : R3) = !₂[b₁, b₂, b₃] ↔ a₁ = b₁ ∧ a₂ = b₂ ∧ a₃ = b₃ :=
  ⟨fun h => ⟨by simpa using congrArg (fun v : R3 => v 0) h, by simpa using congrArg (fun v : R3 => v 1) h,
    by simpa using congrArg (fun v : R3 => v 2) h⟩, fun ⟨h1, h2, h3⟩ => by rw [h1, h2, h3]⟩

/-- Vektorja v ravnini z a₁b₂ − a₂b₁ ≠ 0 sta neodvisna (nekolinearna).
pomozno -/
theorem neodv2 {a₁ a₂ b₁ b₂ : ℝ} (h : a₁ * b₂ - a₂ * b₁ ≠ 0) :
    LinearIndependent ℝ ![(!₂[a₁, a₂] : R2), !₂[b₁, b₂]] := by
  rw [LinearIndependent.pair_iff]
  intro s t e
  rw [produkt2, produkt2, vsota2, show (0 : R2) = !₂[0, 0] by ext i; fin_cases i <;> rfl, e2_iff] at e
  obtain ⟨e1, e2⟩ := e
  exact ⟨(mul_eq_zero.1 (by linear_combination b₂ * e1 - b₁ * e2 : s * (a₁ * b₂ - a₂ * b₁) = 0)).resolve_right h,
    (mul_eq_zero.1 (by linear_combination a₁ * e2 - a₂ * e1 : t * (a₁ * b₂ - a₂ * b₁) = 0)).resolve_right h⟩

/-- Neničelni vektor prostora ima kako neničelno komponento (tu prva ali zadnja).
pomozno -/
theorem nenic3 {a₁ a₂ a₃ : ℝ} (h : a₁ ≠ 0 ∨ a₃ ≠ 0) : (!₂[a₁, a₂, a₃] : R3) ≠ 0 := by
  rw [show (0 : R3) = !₂[0, 0, 0] by ext i; fin_cases i <;> rfl, Ne, e3_iff]
  rintro ⟨h1, -, h3⟩; exact h.elim (· h1) (· h3)

/-- Dolžina vektorja v ravnini, ko je vsota kvadratov komponent kvadrat c².
pomozno -/
theorem dolz2 {a₁ a₂ c : ℝ} (hc : 0 ≤ c) (h : a₁ ^ 2 + a₂ ^ 2 = c ^ 2) : ‖(!₂[a₁, a₂] : R2)‖ = c := by
  rw [dolzina2, h, Real.sqrt_sq hc]

/-- Približek korena: iz (a − d)² < x < (a + d)² sledi |√x − a| < d.
pomozno -/
theorem priblizek {x a d : ℝ} (h0 : 0 ≤ a - d) (hd : 0 < d) (h1 : (a - d) ^ 2 < x) (h2 : x < (a + d) ^ 2) :
    |√x - a| < d := by
  rw [abs_lt]
  exact ⟨by linarith [(Real.lt_sqrt h0).2 h1], by linarith [(Real.sqrt_lt' (by linarith)).2 h2]⟩

/-- Razlaga (isti vektor, vzporedni premik): puščica od P do P + v⃗ predstavlja vektor v⃗ ne glede na
začetek P; vektor, ki premakne A v B, je natanko r⃗_B − r⃗_A (AB⃗ = r⃗_B − r⃗_A).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#vektor-med-tockama
besedilo: »Vektor med dvema točkama je razlika krajevnih vektorjev: $$\overrightarrow{AB} = \vec r_B - \vec r_A$$« -/
theorem vektor_med_tockama (A B P Q v : R3) :
    (P + v) - P = (Q + v) - Q ∧ (A + v = B ↔ v = B - A) := by
  refine ⟨by simp, ⟨fun h => by rw [← h]; simp, fun h => by rw [h]; simp⟩⟩

/-- Razlaga (pravilo trikotnika in paralelograma, Ustno vprašanje 2): AB⃗ + BC⃗ = AC⃗; v paralelogramu z
B = A + a⃗, D = A + b⃗ je C = B + b⃗ = D + a⃗, diagonala AC⃗ = a⃗ + b⃗ = b⃗ + a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#trikotnik-paralelogram
besedilo: »Vsota $\vec a + \vec b$ je puščica od začetka prve do konca druge. To je **pravilo trikotnika**. Lahko pa obe puščici narišeš iz iste točke in ju dopolniš v paralelogram. Vsota je diagonala iz skupnega začetka. To je **pravilo paralelograma**. Obe pravili dasta isti vektor, in iz paralelograma vidiš, da je $\vec a + \vec b = \vec b + \vec a$.« -/
theorem trikotnik_paralelogram (A B C : R3) (a b : R3) :
    (B - A) + (C - B) = C - A ∧ (A + a) + b = (A + b) + a ∧ ((A + a) + b) - A = a + b ∧ a + b = b + a := by
  refine ⟨by abel, by abel, by abel, add_comm a b⟩

/-- Razlaga (pravilo paralelograma): puščici a⃗, b⃗ iz iste točke P dopolnimo v paralelogram z ogliščem Q = (P + a⃗) + b⃗;
nasprotni stranici sta enaki, do Q vodita obe poti, diagonala PQ⃗ je a⃗ + b⃗ (kot po pravilu trikotnika) in a⃗ + b⃗ = b⃗ + a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#paralelogram-diagonala
besedilo: »Lahko pa obe puščici narišeš iz iste točke in ju dopolniš v paralelogram. Vsota je diagonala iz skupnega začetka. To je **pravilo paralelograma**. Obe pravili dasta isti vektor, in iz paralelograma vidiš, da je $\vec a + \vec b = \vec b + \vec a$.« -/
theorem paralelogram_diagonala (P a b : R3) :
    ((P + a) + b) - (P + b) = a ∧ ((P + a) + b) - (P + a) = b ∧ (P + a) + b = (P + b) + a ∧
    ((P + a) + b) - P = a + b ∧ ((P + b) + a) - P = b + a ∧ a + b = b + a := by
  refine ⟨by abel, by abel, by abel, by abel, by abel, add_comm a b⟩

/-- Razlaga (komponente): vektor ravnine je natanko par komponent, aₓ je premik vzdolž osi x (večkratnik (1, 0)), a_y vzdolž
osi y; v prostoru dodamo še višino a_z.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#komponente
besedilo: »**Seštevanje s številkami.** Vektor v ravnini zapišemo s **komponentama**: $\vec a = (a_x, a_y)$. Prva pove premik vzdolž osi $x$, druga vzdolž osi $y$. V prostoru dodamo še višino: $\vec a = (a_x, a_y, a_z)$« -/
theorem komponente (a : R2) (b : R3) :
    a = !₂[a 0, a 1] ∧ a = a 0 • !₂[1, 0] + a 1 • !₂[0, 1] ∧ b = !₂[b 0, b 1, b 2] ∧
    b = b 0 • !₂[1, 0, 0] + b 1 • !₂[0, 1, 0] + b 2 • !₂[0, 0, 1] := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> simp

/-- Bolj natančno, pravila računanja: komutativnost, asociativnost, ničelni in nasprotni vektor,
distributivnosti, k(m a⃗) = (km)a⃗ in 1·a⃗ = a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pravila-racunanja
besedilo: »$\vec a + \vec b = \vec b + \vec a$ in $(\vec a + \vec b) + \vec c = \vec a + (\vec b + \vec c)$, - $\vec a + \vec 0 = \vec a$ in $\vec a + (-\vec a) = \vec 0$, - $k(\vec a + \vec b) = k\vec a + k\vec b$ in $(k + m)\vec a = k\vec a + m\vec a$, - $k(m\vec a) = (km)\vec a$ in $1 \cdot \vec a = \vec a$.« -/
theorem pravila_racunanja (a b c : R3) (k m : ℝ) :
    a + b = b + a ∧ (a + b) + c = a + (b + c) ∧ a + 0 = a ∧ a + (-a) = 0 ∧
    k • (a + b) = k • a + k • b ∧ (k + m) • a = k • a + m • a ∧ k • (m • a) = (k * m) • a ∧
    (1:ℝ) • a = a :=
  ⟨add_comm a b, add_assoc a b c, add_zero a, add_neg_cancel a, smul_add k a b, add_smul k m a,
    smul_smul k m a, one_smul ℝ a⟩

/-- Razlaga: a⃗ + a⃗ = 2a⃗; (−1)a⃗ = −a⃗ je enako dolg kot a⃗; a⃗ − b⃗ = a⃗ + (−b⃗); 0·a⃗ = 0⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#nasprotni-vektor
besedilo: »Pri $k = 0$ dobimo ničelni vektor $\vec 0$. Vektor $(-1)\vec a = -\vec a$ je **nasprotni vektor**: enako dolg, kaže v obratno stran. Z njim odštevamo: $\vec a - \vec b = \vec a + (-\vec b)$.« -/
theorem nasprotni_vektor (a b : R3) :
    a + a = (2:ℝ) • a ∧ (-1:ℝ) • a = -a ∧ ‖-a‖ = ‖a‖ ∧ a - b = a + (-b) ∧ (0:ℝ) • a = 0 :=
  ⟨by rw [two_smul], by simp, norm_neg a, sub_eq_add_neg a b, zero_smul ℝ a⟩

/-- Razlaga: (−1)a⃗ = −a⃗ je enako dolg kot a⃗ in kaže v obratno stran (za a⃗ ≠ 0⃗ ni enako usmerjen, a⃗ + (−a⃗) = 0⃗);
a⃗ − b⃗ = a⃗ + (−b⃗).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#nasprotni-odstevanje
besedilo: »Vektor $(-1)\vec a = -\vec a$ je **nasprotni vektor**: enako dolg, kaže v obratno stran. Z njim odštevamo: $\vec a - \vec b = \vec a + (-\vec b)$.« -/
theorem nasprotni_odstevanje (a b : R3) :
    (-1:ℝ) • a = -a ∧ ‖(-1:ℝ) • a‖ = ‖a‖ ∧ a + (-1:ℝ) • a = 0 ∧ (a ≠ 0 → ¬ SameRay ℝ a (-a)) ∧ a - b = a + (-b) := by
  refine ⟨by simp, by simp, by simp, fun ha h => ha ?_, sub_eq_add_neg a b⟩
  have e := eq_neg_iff_add_eq_zero.1 (h.eq_of_norm_eq (norm_neg a).symm)
  rw [← two_smul ℝ] at e; exact (smul_eq_zero.1 e).resolve_left two_ne_zero
example := (nasprotni_odstevanje (!₂[1, 0, 0]) 0).2.2.2.1 (nenic3 (Or.inl (by norm_num)))

/-- Razlaga, tabela in Povzetek: |k a⃗| = |k|·|a⃗|; pri k > 0 ostane usmerjenost (k a⃗ kaže kot a⃗), pri k < 0
se obrne (k a⃗ kaže kot −a⃗).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#mnozenje-s-skalarjem
besedilo: »| $k > 0$ | $k$-krat | ostane | | $k = 0$ | $0$ | – | | $k < 0$ | $\lvert k\rvert$-krat | se obrne |« -/
theorem mnozenje_s_skalarjem (k : ℝ) (a : R3) :
    ‖k • a‖ = |k| * ‖a‖ ∧ (0 < k → SameRay ℝ a (k • a)) ∧ (k < 0 → SameRay ℝ (-a) (k • a)) := by
  refine ⟨by rw [norm_smul, Real.norm_eq_abs], fun hk => SameRay.sameRay_pos_smul_right a hk,
    fun hk => ?_⟩
  have : k • a = (-k) • (-a) := by rw [smul_neg, neg_smul, neg_neg]
  rw [this]; exact SameRay.sameRay_pos_smul_right (-a) (by linarith)

/-- Razlaga, tabela, vrstica k > 0: k·a⃗ je k-krat tako dolg kot a⃗ in ohrani usmerjenost.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#tabela-pozitiven
besedilo: »| $k > 0$ | $k$-krat | ostane |« -/
theorem tabela_pozitiven (k : ℝ) (hk : 0 < k) (a : R3) : ‖k • a‖ = k * ‖a‖ ∧ SameRay ℝ a (k • a) :=
  ⟨by rw [norm_smul, Real.norm_eq_abs, abs_of_pos hk], SameRay.sameRay_pos_smul_right a hk⟩
example := tabela_pozitiven 3 (by norm_num) (!₂[2, -3, 1])

/-- Razlaga, tabela, vrstica k < 0: k·a⃗ je |k|-krat tako dolg kot a⃗, usmerjenost se obrne (kaže kot −a⃗; za a⃗ ≠ 0⃗ ne
kaže kot a⃗).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#tabela-negativen
besedilo: »| $k < 0$ | $\lvert k\rvert$-krat | se obrne |« -/
theorem tabela_negativen (k : ℝ) (hk : k < 0) (a : R3) (ha : a ≠ 0) :
    ‖k • a‖ = |k| * ‖a‖ ∧ SameRay ℝ (-a) (k • a) ∧ ¬ SameRay ℝ a (k • a) := by
  have h := (mnozenje_s_skalarjem k a).2.2 hk
  refine ⟨(mnozenje_s_skalarjem k a).1, h, fun h' => (nasprotni_odstevanje a 0).2.2.2.1 ha ?_⟩
  exact h'.trans h.symm fun h0 => ((smul_eq_zero.1 h0).elim (fun h1 => absurd h1 hk.ne) (fun h1 => absurd h1 ha))
example := tabela_negativen (-2) (by norm_num) (!₂[1, 0, 0]) (nenic3 (Or.inl (by norm_num)))
example := And.intro ((mnozenje_s_skalarjem 2 (!₂[1, 0, 0])).2.1 (by norm_num))
  ((mnozenje_s_skalarjem (-2) (!₂[1, 0, 0])).2.2 (by norm_num))

/-- Razlaga, tabela: pri k > 1 se dolžina poveča, pri 0 < k < 1 zmanjša (za a⃗ ≠ 0⃗).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#dolzina-povecanje
besedilo: »Pri $k > 1$ se dolžina poveča, pri $0 < k < 1$ zmanjša.« -/
theorem dolzina_povecanje (k : ℝ) (a : R3) (ha : a ≠ 0) :
    (1 < k → ‖a‖ < ‖k • a‖) ∧ (0 < k → k < 1 → ‖k • a‖ < ‖a‖) := by
  have hn : 0 < ‖a‖ := norm_pos_iff.2 ha
  rw [norm_smul, Real.norm_eq_abs]
  refine ⟨fun hk => ?_, fun hk0 hk1 => ?_⟩
  · rw [abs_of_pos (by linarith)]; nlinarith
  · rw [abs_of_pos hk0]; nlinarith

example : (!₂[1, 0, 0] : R3) ≠ 0 := by
  intro h; have := congrArg (fun v : R3 => v 0) h; simp at this
example :=
  have w : (!₂[1, 0, 0] : R3) ≠ 0 := by
    intro h; have := congrArg (fun v : R3 => v 0) h; simp at this
  dolzina_povecanje (ha := w)

/-- Premisli 2, Pogoste napake, Preveri se 3: |−2a⃗| = 2|a⃗| (ne −2|a⃗|, ki je za a⃗ ≠ 0⃗ negativno);
−2a⃗ je obrnjen (kaže kot −a⃗).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#minus-dva
besedilo: »Dolžina ne more biti negativna. Pri $k = -2$ je puščica dvakrat daljša, le obrnjena, zato je njena dolžina $2|\vec a|$.« -/
theorem minus_dva (a : R3) (ha : a ≠ 0) :
    ‖(-2:ℝ) • a‖ = 2 * ‖a‖ ∧ ‖(-2:ℝ) • a‖ ≠ -2 * ‖a‖ ∧ SameRay ℝ (-a) ((-2:ℝ) • a) := by
  have hn : 0 < ‖a‖ := norm_pos_iff.2 ha
  have h1 : ‖(-2:ℝ) • a‖ = 2 * ‖a‖ := by rw [norm_smul]; norm_num
  refine ⟨h1, by rw [h1]; intro h; linarith, (mnozenje_s_skalarjem (-2) a).2.2 (by norm_num)⟩

example : (!₂[1, 0, 0] : R3) ≠ 0 := by
  intro h; have := congrArg (fun v : R3 => v 0) h; simp at this
example :=
  have w : (!₂[1, 0, 0] : R3) ≠ 0 := by
    intro h; have := congrArg (fun v : R3 => v 0) h; simp at this
  minus_dva (ha := w)

/-- Povzetek in Bolj natančno (trikotniška neenakost, Premisli 1): |a⃗ + b⃗| ≤ |a⃗| + |b⃗|, enakost natanko
tedaj, ko sta vektorja enako usmerjena (SameRay).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#trikotniska-neenakost
besedilo: »zato je $|\vec a + \vec b| \le |\vec a| + |\vec b|$. Enakost velja le, ko se trikotnik »splošči« v daljico, torej pri enako usmerjenih vektorjih.« -/
theorem trikotniska_neenakost (a b : R3) :
    ‖a + b‖ ≤ ‖a‖ + ‖b‖ ∧ (‖a + b‖ = ‖a‖ + ‖b‖ ↔ SameRay ℝ a b) :=
  ⟨norm_add_le a b, sameRay_iff_norm_add.symm⟩

/-- Razlaga (kolinearnost, Ustno vprašanje 1): za a⃗ ≠ 0⃗ sta a⃗ in b⃗ linearno odvisna (kolinearna) natanko
tedaj, ko je b⃗ = k a⃗ za neko število k.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kolinearna
besedilo: »Če je $\vec a \ne \vec 0$, sta $\vec a$ in $\vec b$ kolinearna natanko tedaj, ko je $\vec b = k\vec a$ za neko realno število $k$.« -/
theorem kolinearna (a b : R3) (ha : a ≠ 0) : ¬ LinearIndependent ℝ ![a, b] ↔ ∃ k : ℝ, b = k • a := by
  rw [LinearIndependent.pair_iff]
  push Not
  constructor
  · rintro ⟨s, t, h, hst⟩
    have ht : t ≠ 0 := by
      intro ht; subst ht
      have : s = 0 := by simpa [ha] using h
      exact hst this rfl
    refine ⟨-s / t, ?_⟩
    have : t • b = -(s • a) := by rw [eq_neg_iff_add_eq_zero, add_comm]; exact h
    calc b = t⁻¹ • (t • b) := by rw [smul_smul, inv_mul_cancel₀ ht, one_smul]
      _ = (-s / t) • a := by rw [this, smul_neg, smul_smul, ← neg_smul]; congr 1; field_simp
  · rintro ⟨k, rfl⟩
    exact ⟨k, -1, by rw [smul_smul, neg_one_mul, neg_smul, add_neg_cancel], fun _ => by norm_num⟩

example : (!₂[2, -2, -3] : R3) ≠ 0 := by
  intro h; have := congrArg (fun v : R3 => v 0) h; simp at this
example :=
  have w : (!₂[2, -2, -3] : R3) ≠ 0 := by
    intro h; have := congrArg (fun v : R3 => v 0) h; simp at this
  kolinearna (ha := w)

/-- Razlaga: neničelna vektorja a⃗, b⃗ ležita na vzporednih premicah (skozi P v smeri a⃗ in skozi Q v smeri b⃗) natanko tedaj, ko
je b⃗ = k·a⃗ za neko število k; pri b⃗ = 0⃗ je k = 0.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kolinearna-vzporedni
besedilo: »Vektorja, ki ležita na vzporednih premicah, imenujemo **kolinearna**; takrat je $\vec b = k\vec a$ za neko število $k$ (če $\vec a$ ni ničelni vektor).« -/
theorem kolinearna_vzporedni (a b P Q : R3) (hb : b ≠ 0) :
    (line[ℝ, P, P + a] ∥ line[ℝ, Q, Q + b] ↔ ∃ k : ℝ, b = k • a) ∧ (0 : R3) = (0:ℝ) • a := by
  refine ⟨?_, (zero_smul ℝ a).symm⟩
  rw [AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq, vectorSpan_eq_span_vsub_set_right ℝ
    (Set.mem_insert P _), vectorSpan_eq_span_vsub_set_right ℝ (Set.mem_insert Q _)]
  simp only [Set.image_pair, vsub_eq_sub, sub_self, Submodule.span_insert_zero, add_sub_cancel_left]
  constructor
  · intro h
    have h1 : b ∈ Submodule.span ℝ {a} := by rw [h]; exact Submodule.mem_span_singleton_self b
    obtain ⟨k, hk⟩ := Submodule.mem_span_singleton.1 h1
    exact ⟨k, hk.symm⟩
  · rintro ⟨k, rfl⟩
    have hk : k ≠ 0 := by rintro rfl; exact hb (zero_smul ℝ a)
    exact (Submodule.span_singleton_smul_eq (IsUnit.mk0 k hk) a).symm
example := kolinearna_vzporedni (!₂[2, -2, -3]) (!₂[-6, 6, 9]) 0 (!₂[1, 0, 0]) (nenic3 (Or.inl (by norm_num)))

/-- Razlaga: komponente krajevnega vektorja OT⃗ = T − O (O je izhodišče) so koordinate točke T, žoga ima na koncu krajevni
vektor (15, 9); vektor, ki A premakne v B, je natanko razlika krajevnih vektorjev.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#krajevni-vektor
besedilo: »**Krajevni vektor** točke $T$ je vektor $\vec r_T = \overrightarrow{OT}$ od izhodišča do točke. Njegove komponente so kar koordinate točke. Žoga iz uvodnega primera ima na koncu krajevni vektor $(15, 9)$. Vektor med dvema točkama je razlika krajevnih vektorjev:« -/
theorem krajevni_vektor : (∀ x y : ℝ, (!₂[x, y] : R2) - !₂[0, 0] = !₂[x, y]) ∧
    (∀ x y z : ℝ, (!₂[x, y, z] : R3) - !₂[0, 0, 0] = !₂[x, y, z]) ∧
    ((!₂[0, 0] : R2) + !₂[12, 5] + !₂[3, 4]) - !₂[0, 0] = !₂[15, 9] ∧
    ∀ A B v : R3, A + v = B ↔ v = (B - !₂[0, 0, 0]) - (A - !₂[0, 0, 0]) := by
  refine ⟨fun x y => by rw [razlika2]; simp, fun x y z => by rw [razlika3]; simp,
    by simp only [vsota2, razlika2]; norm_num, fun A B v => ?_⟩
  rw [sub_sub_sub_cancel_right]; exact (vektor_med_tockama A B 0 0 v).2

/-- Razlaga, Povzetek in Ponovitev: pri vsakem izhodišču O je AB⃗ = OB⃗ − OA⃗ = r⃗_B − r⃗_A in ta vektor premakne A v B.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#ab-razlika
besedilo: »$\overrightarrow{AB} = \vec r_B - \vec r_A$« -/
theorem ab_razlika (O A B : R3) : B - A = (B - O) - (A - O) ∧ A + ((B - O) - (A - O)) = B := by
  constructor <;> abel

/-- Ustno vprašanje 1: če a⃗, b⃗ nista kolinearna, so a⃗, b⃗, c⃗ koplanarni (linearno odvisni) natanko tedaj, ko je
c⃗ = k a⃗ + m b⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#koplanarni
besedilo: »Če $\vec a$ in $\vec b$ nista kolinearna, so $\vec a$, $\vec b$ in $\vec c$ koplanarni natanko tedaj, ko je $\vec c = k\vec a + m\vec b$ za neki realni števili $k$ in $m$.« -/
theorem koplanarni (a b c : R3) (hab : LinearIndependent ℝ ![a, b]) :
    ¬ LinearIndependent ℝ ![a, b, c] ↔ ∃ k m : ℝ, c = k • a + m • b := by
  rw [Fintype.not_linearIndependent_iff]
  constructor
  · rintro ⟨g, hg, i, hi⟩
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at hg
    have h2 : g 2 ≠ 0 := by
      intro h2
      rw [h2, zero_smul, add_zero] at hg
      have := LinearIndependent.pair_iff.1 hab (g 0) (g 1) hg
      fin_cases i <;> simp_all
    refine ⟨-g 0 / g 2, -g 1 / g 2, ?_⟩
    have : g 2 • c = -(g 0 • a + g 1 • b) := by
      rw [eq_neg_iff_add_eq_zero, add_comm]; exact hg
    calc c = (g 2)⁻¹ • (g 2 • c) := by rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
      _ = (-g 0 / g 2) • a + (-g 1 / g 2) • b := by
        rw [this, smul_neg, smul_add, smul_smul, smul_smul, neg_add, ← neg_smul, ← neg_smul]
        congr 2 <;> field_simp
  · rintro ⟨k, m, rfl⟩
    refine ⟨![k, m, -1], ?_, 2, by simp⟩
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    rw [neg_one_smul]; abel

example : LinearIndependent ℝ ![(!₂[2, 2, 1] : R3), !₂[-2, 1, 2]] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h0 := congrArg (fun v : R3 => v 0) h
  have h1 := congrArg (fun v : R3 => v 1) h
  simp at h0 h1
  constructor <;> linarith
example :=
  have w : LinearIndependent ℝ ![(!₂[2, 2, 1] : R3), (!₂[-2, 1, 2])] := by
    rw [LinearIndependent.pair_iff]
    intro s t h
    have h0 := congrArg (fun v : R3 => v 0) h
    have h1 := congrArg (fun v : R3 => v 1) h
    simp at h0 h1
    constructor <;> linarith
  koplanarni (hab := w)

/-- Razlaga (baza): n linearno neodvisnih vektorjev v ℝⁿ (za n = 2 nekolinearna v ravnini, za n = 3
nekoplanarni v prostoru) tvori bazo: vsak vektor je na en sam način linearna kombinacija ∑ gᵢ·wᵢ.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#razvoj-po-bazi
besedilo: »Vektorja $\vec a$ in $\vec b$ v ravnini, ki nista kolinearna, tvorita **bazo ravnine**. Vsak vektor ravnine lahko zapišemo kot linearno kombinacijo $k\vec a + m\vec b$, in to na en sam način. Števili $k$ in $m$ sta koeficienta vektorja v tej bazi. V prostoru bazo tvorijo trije vektorji, ki niso koplanarni: narisani iz iste točke ne ležijo v isti ravnini. Vsak vektor prostora je potem na en sam način enak $k\vec a + m\vec b + n\vec c$.« -/
theorem razvoj_po_bazi (n : ℕ) [NeZero n] (w : Fin n → EuclideanSpace ℝ (Fin n))
    (h : LinearIndependent ℝ w) (v : EuclideanSpace ℝ (Fin n)) :
    ∃! g : Fin n → ℝ, v = ∑ i, g i • w i := by
  let B := basisOfLinearIndependentOfCardEqFinrank h (by simp)
  have hB : ⇑B = w := coe_basisOfLinearIndependentOfCardEqFinrank h _
  refine ⟨B.repr v, ?_, fun g hg => ?_⟩
  · simp only
    conv_lhs => rw [← B.sum_repr v]
    rw [hB]
  · have := B.repr_sum_self g
    rw [hB, ← hg] at this
    exact this.symm

example : LinearIndependent ℝ ![(!₂[1, 1] : R2), !₂[1, -1]] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h0 := congrArg (fun v : R2 => v 0) h
  have h1 := congrArg (fun v : R2 => v 1) h
  simp at h0 h1
  constructor <;> linarith
example :=
  have w : LinearIndependent ℝ ![(!₂[1, 1] : R2), (!₂[1, -1])] := by
    rw [LinearIndependent.pair_iff]
    intro s t h
    have h0 := congrArg (fun v : R2 => v 0) h
    have h1 := congrArg (fun v : R2 => v 1) h
    simp at h0 h1
    constructor <;> linarith
  razvoj_po_bazi (h := w)

/-- Razvoj po bazi dveh nekolinearnih vektorjev ravnine s koeficientoma k, m.
pomozno -/
theorem razvoj2 (a b F : R2) (h : LinearIndependent ℝ ![a, b]) : ∃! p : ℝ × ℝ, F = p.1 • a + p.2 • b := by
  obtain ⟨g, hg, hu⟩ := razvoj_po_bazi 2 ![a, b] h F
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at hg hu
  refine ⟨(g 0, g 1), hg, fun p hp => ?_⟩
  have := hu ![p.1, p.2] (by simpa using hp)
  rw [← this]; simp

/-- Razlaga (razstavljanje sile): silo F⃗ lahko na nekolinearni smeri a⃗, b⃗ razstavimo na en sam način, F⃗ = F⃗₁ + F⃗₂, kjer F⃗₁ leži v
smeri a⃗ in F⃗₂ v smeri b⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#sila-komponenti
besedilo: »$$\vec F = \vec F_1 + \vec F_2$$« -/
theorem sila_komponenti (a b F : R2) (h : LinearIndependent ℝ ![a, b]) :
    ∃! p : R2 × R2, (∃ k : ℝ, p.1 = k • a) ∧ (∃ m : ℝ, p.2 = m • b) ∧ F = p.1 + p.2 := by
  obtain ⟨⟨k, m⟩, hk, hu⟩ := razvoj2 a b F h
  refine ⟨(k • a, m • b), ⟨⟨k, rfl⟩, ⟨m, rfl⟩, hk⟩, ?_⟩
  rintro ⟨p, q⟩ ⟨⟨k', h1⟩, ⟨m', h2⟩, h3⟩
  simp only at h1 h2 h3
  have := hu (k', m') (by simp only; rw [h3, h1, h2])
  rw [Prod.mk.injEq] at this
  rw [h1, h2, this.1, this.2]
example := sila_komponenti (!₂[3, 1]) (!₂[1, 2]) (!₂[50, 50]) (neodv2 (by norm_num))

/-- Razlaga (vlačilca): smeri (3, 1) in (1, 2) tvorita bazo ravnine, zato ima sila (50, 50) v njej en sam razvoj; pri enoti
10 kN jo na sliki predstavlja puščica (5, 5).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#vlacilca-baza
besedilo: »To je razvoj sile po bazi iz vektorjev v danih smereh. Dva vlačilca vlečeta ladjo v smereh $(3, 1)$ in $(1, 2)$, skupna sila mora biti $\vec F = (50, 50)\,\mathrm{kN}$. Na sliki je ena enota $10\,\mathrm{kN}$:« -/
theorem vlacilca_baza : LinearIndependent ℝ ![(!₂[3, 1] : R2), !₂[1, 2]] ∧
    (∃! p : ℝ × ℝ, (!₂[50, 50] : R2) = p.1 • !₂[3, 1] + p.2 • !₂[1, 2]) ∧ (!₂[50, 50] : R2) = (10:ℝ) • !₂[5, 5] :=
  ⟨neodv2 (by norm_num), razvoj2 _ _ _ (neodv2 (by norm_num)), by rw [produkt2]; norm_num⟩

/-- Bolj natančno (standardna baza): a⃗ = a_x i⃗ + a_y j⃗ + a_z k⃗ z i⃗ = (1, 0, 0), j⃗ = (0, 1, 0), k⃗ = (0, 0, 1).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#standardna-baza
besedilo: »Z $\vec i = (1, 0, 0)$, $\vec j = (0, 1, 0)$ in $\vec k = (0, 0, 1)$ označimo enotske vektorje v smereh osi. Vsak vektor je njihova linearna kombinacija: $\vec a = a_x\vec i + a_y\vec j + a_z\vec k$.« -/
theorem standardna_baza (a₁ a₂ a₃ : ℝ) :
    (!₂[a₁, a₂, a₃] : R3) = a₁ • !₂[1, 0, 0] + a₂ • !₂[0, 1, 0] + a₃ • !₂[0, 0, 1] := by
  ext i; fin_cases i <;> simp

/-- Razlaga (razstavljanje sile): kadar sta smeri a⃗, b⃗ pravokotni (⟨a⃗, b⃗⟩ = 0, a⃗ ≠ 0⃗) in F⃗ = k a⃗ + m b⃗, je
komponenta k a⃗ pravokotna projekcija sile na smer a⃗: k a⃗ = (⟨F⃗, a⃗⟩/|a⃗|²) a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pravokotni-smeri
besedilo: »Kadar sta smeri pravokotni, je vsaka komponenta pravokotna projekcija sile na svojo smer.« -/
theorem pravokotni_smeri (a b F : R2) (k m : ℝ) (ha : a ≠ 0) (hab : inner ℝ a b = 0)
    (hF : F = k • a + m • b) : k • a = (inner ℝ F a / ‖a‖ ^ 2) • a := by
  have hn : ‖a‖ ^ 2 ≠ 0 := by positivity
  have : inner ℝ F a = k * ‖a‖ ^ 2 := by
    rw [hF, inner_add_left, real_inner_smul_left, real_inner_smul_left, real_inner_comm a b, hab,
      real_inner_self_eq_norm_sq]
    ring
  rw [this, mul_div_cancel_right₀ _ hn]

example : (!₂[1, 0] : R2) ≠ 0 ∧ inner ℝ (!₂[1, 0] : R2) !₂[0, 1] = 0 := by
  refine ⟨fun h => ?_, ?_⟩
  · have := congrArg (fun v : R2 => v 0) h; simp at this
  · simp [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_two]

/-! ## Uganka s sanmi in sile pod kotom -/

/-- Pomožno za sani in Preveri se 2: |x⃗ + y⃗|² = |x⃗|² + |y⃗|² + 2|x⃗||y⃗| cos φ, φ kot med vektorjema.
pomozno – splošne formule za dolžino vsote razlaga kviza ne zapiše (navede le skupne sile) -/
theorem vsota_pod_kotom (x y : R2) :
    ‖x + y‖ = √(‖x‖ ^ 2 + ‖y‖ ^ 2 + 2 * ‖x‖ * ‖y‖ * Real.cos (angle x y)) := by
  rw [← Real.sqrt_sq (norm_nonneg (x + y)), norm_add_sq_real, ← cos_angle_mul_norm_mul_norm]
  congr 1; ring

/-- Uganka s sanmi: cos 120° = −1/2 (120° = π − π/3) in sosednji kot romba je 180° − 120° = 60°.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#cos-120
besedilo: »sosednji kot romba pa $180^\circ - 120^\circ = 60^\circ$.« -/
theorem cos_120 : Real.cos (2 * π / 3) = -1 / 2 ∧ π - 2 * π / 3 = π / 3 := by
  refine ⟨?_, by ring⟩
  rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num

/-- Uganka s sanmi: dve sili po 300 N pod kotom 120° dasta skupno silo 300 N.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#sani
besedilo: »Diagonala je zato dolga kot stranica: $300\,\mathrm{N}$.« -/
theorem sani (F₁ F₂ : R2) (h₁ : ‖F₁‖ = 300) (h₂ : ‖F₂‖ = 300) (hk : angle F₁ F₂ = 2 * π / 3) :
    ‖F₁ + F₂‖ = 300 := by
  rw [vsota_pod_kotom, h₁, h₂, hk, cos_120.1, show (300:ℝ) ^ 2 + 300 ^ 2 + 2 * 300 * 300 * (-1 / 2) = 300 ^ 2 by
    norm_num, Real.sqrt_sq (by norm_num)]

example : ‖(!₂[300, 0] : R2)‖ = 300 ∧ ‖(!₂[-150, 150 * √3] : R2)‖ = 300 ∧
    (!₂[300, 0] : R2) + !₂[-150, 150 * √3] = !₂[150, 150 * √3] ∧ ‖(!₂[150, 150 * √3] : R2)‖ = 300 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨?_, ?_, by rw [vsota2]; norm_num, ?_⟩ <;> rw [dolzina2]
  · rw [show (300:ℝ) ^ 2 + 0 ^ 2 = 300 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (-150:ℝ) ^ 2 + (150 * √3) ^ 2 = 300 ^ 2 by rw [mul_pow, h3]; norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (150:ℝ) ^ 2 + (150 * √3) ^ 2 = 300 ^ 2 by rw [mul_pow, h3]; norm_num, Real.sqrt_sq (by norm_num)]

/-- Predpostavke `sani` so izpolnjene tudi s kotom: med (300, 0) in (−150, 150√3) je kot 2π/3.
pomozno -/
theorem sani_kot_izpolnljivo : angle (!₂[300, 0] : R2) !₂[-150, 150 * √3] = 2 * π / 3 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have n1 : ‖(!₂[300, 0] : R2)‖ = 300 := by
    rw [dolzina2, show (300:ℝ) ^ 2 + 0 ^ 2 = 300 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have n2 : ‖(!₂[-150, 150 * √3] : R2)‖ = 300 := by
    rw [dolzina2, show (-150:ℝ) ^ 2 + (150 * √3) ^ 2 = 300 ^ 2 by rw [mul_pow, h3]; norm_num,
      Real.sqrt_sq (by norm_num)]
  unfold angle
  rw [n1, n2]
  have : inner ℝ (!₂[300, 0] : R2) !₂[-150, 150 * √3] = -45000 := by
    simp [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_two]; norm_num
  rw [this, show (-45000:ℝ) / (300 * 300) = -1 / 2 by norm_num, ← cos_120.1,
    Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])]

/-- Uganka s sanmi (kosinusni izrek): |F⃗|² = 300² + 300² − 2·300·300·cos 60° = 300².
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#sani-kosinusni
besedilo: »Zato je $|\vec F|^2 = 300^2 + 300^2 - 2 \cdot 300 \cdot 300 \cdot \cos 60^\circ$, torej $|\vec F|^2 = 300^2$.« -/
theorem sani_kosinusni : (300:ℝ) ^ 2 + 300 ^ 2 - 2 * 300 * 300 * Real.cos (π / 3) = 300 ^ 2 := by
  rw [Real.cos_pi_div_three]; norm_num

/-- Preveri se 2: dve sili po 5 N pod kotom 0°, 90°, 120°, 180° dasta 10 N, 5√2 ≈ 7,07 N, 5 N in 0 N; večji
kot pomeni manjšo vsoto.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz-sile
besedilo: »Skupne sile so $10\,\mathrm{N}$; približno $7{,}07\,\mathrm{N}$; $5\,\mathrm{N}$ in $0\,\mathrm{N}$. Večji kot pomeni manjšo vsoto.« -/
theorem kviz_sile (F₁ F₂ : R2) (h₁ : ‖F₁‖ = 5) (h₂ : ‖F₂‖ = 5) :
    (angle F₁ F₂ = 0 → ‖F₁ + F₂‖ = 10) ∧ (angle F₁ F₂ = π / 2 → ‖F₁ + F₂‖ = 5 * √2) ∧
    (angle F₁ F₂ = 2 * π / 3 → ‖F₁ + F₂‖ = 5) ∧ (angle F₁ F₂ = π → ‖F₁ + F₂‖ = 0) ∧
    |5 * √2 - 7.07| < 0.005 ∧ (0:ℝ) < 5 ∧ (5:ℝ) < 5 * √2 ∧ 5 * √2 < (10:ℝ) := by
  have h2 : (1.414:ℝ) < √2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h2' : √2 < (1.415:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨fun hk => ?_, fun hk => ?_, fun hk => ?_, fun hk => ?_, by rw [abs_lt]; constructor <;> linarith,
    by norm_num, by linarith, by linarith⟩ <;> rw [vsota_pod_kotom, h₁, h₂, hk]
  · rw [Real.cos_zero, show (5:ℝ) ^ 2 + 5 ^ 2 + 2 * 5 * 5 * 1 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [Real.cos_pi_div_two, show (5:ℝ) ^ 2 + 5 ^ 2 + 2 * 5 * 5 * 0 = 5 ^ 2 * 2 by norm_num,
      Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · rw [cos_120.1, show (5:ℝ) ^ 2 + 5 ^ 2 + 2 * 5 * 5 * (-1 / 2) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [Real.cos_pi]; norm_num

example : ‖(!₂[5, 0] : R2)‖ = 5 := by
  rw [dolzina2, show (5:ℝ) ^ 2 + 0 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
example :=
  have w : ‖(!₂[5, 0] : R2)‖ = 5 := by
    rw [dolzina2, show (5:ℝ) ^ 2 + 0 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  kviz_sile (h₁ := w) (h₂ := w)

/-! ## Razlaga: številski primeri -/

/-- Razlaga, prvi primer: iz O(0, 0) gre žoga za (12, 5) in (3, 4), po smereh 12 + 3 = 15 in 5 + 4 = 9, konča v (15, 9); ena sama
podaja v, ki pride v isto točko, je natanko (15, 9).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#podaji-vsota
besedilo: »Premike seštejemo po smereh: naprej $12 + 3 = 15$, v levo $5 + 4 = 9$. Žoga konča v točki $(15, 9)$. Isti cilj bi dosegla z eno samo podajo $15\,\mathrm{m}$ naprej in $9\,\mathrm{m}$ v levo.« -/
theorem podaji_vsota : ((!₂[0, 0] : R2) + !₂[12, 5]) + !₂[3, 4] = !₂[12 + 3, 5 + 4] ∧ (12:ℝ) + 3 = 15 ∧ (5:ℝ) + 4 = 9 ∧
    ∀ v : R2, (!₂[0, 0] : R2) + v = ((!₂[0, 0] : R2) + !₂[12, 5]) + !₂[3, 4] ↔ v = !₂[15, 9] := by
  refine ⟨by rw [vsota2, vsota2]; norm_num, by norm_num, by norm_num, fun v => ?_⟩
  rw [add_assoc, add_right_inj, vsota2]; norm_num

/-- Razlaga, prvi primer (podaji): (12, 5) + (3, 4) = (15, 9); dolžini √(12² + 5²) = 13 in √(3² + 4²) = 5,
skupaj 18; razdalja od izhodišča √(15² + 9²) = √306 ≈ 17,5 < 18 (dolžini se ne seštejeta).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#podaji
besedilo: »Premike seštejemo po smereh: naprej $12 + 3 = 15$, v levo $5 + 4 = 9$. Žoga konča v točki $(15, 9)$. Isti cilj bi dosegla z eno samo podajo $15\,\mathrm{m}$ naprej in $9\,\mathrm{m}$ v levo. Koliko pa so podaje dolge? Po Pitagorovem izreku je prva dolga $\sqrt{12^2 + 5^2} = 13\,\mathrm{m}$, druga $\sqrt{3^2 + 4^2} = 5\,\mathrm{m}$. Skupaj je žoga prepotovala $18\,\mathrm{m}$. Od izhodišča pa je oddaljena le $\sqrt{15^2 + 9^2} = \sqrt{306} \approx 17{,}5\,\mathrm{m}$.« -/
theorem podaji :
    (!₂[12, 5] : R2) + !₂[3, 4] = !₂[15, 9] ∧ ‖(!₂[12, 5] : R2)‖ = 13 ∧ ‖(!₂[3, 4] : R2)‖ = 5 ∧
    (13:ℝ) + 5 = 18 ∧ ‖(!₂[15, 9] : R2)‖ = √306 ∧ |√306 - 17.5| < 0.05 ∧ √306 < 18 := by
  have a : (17.45:ℝ) < √306 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √306 < (17.55:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [vsota2]; norm_num, ?_, ?_, by norm_num, by rw [dolzina2]; norm_num,
    by rw [abs_lt]; constructor <;> linarith, by linarith⟩ <;> rw [dolzina2]
  · rw [show (12:ℝ) ^ 2 + 5 ^ 2 = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (3:ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Razlaga, prvi primer: dolžini podaj sta √(12² + 5²) = 13 in √(3² + 4²) = 5, skupaj 18; oddaljenost od izhodišča je
√(15² + 9²) = √306 ≈ 17,5 in je manjša od vsote dolžin.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#podaji-dolzine
besedilo: »Koliko pa so podaje dolge? Po Pitagorovem izreku je prva dolga $\sqrt{12^2 + 5^2} = 13\,\mathrm{m}$, druga $\sqrt{3^2 + 4^2} = 5\,\mathrm{m}$. Skupaj je žoga prepotovala $18\,\mathrm{m}$. Od izhodišča pa je oddaljena le $\sqrt{15^2 + 9^2} = \sqrt{306} \approx 17{,}5\,\mathrm{m}$. Spet ista uganka kot pri saneh: dolžini se ne seštejeta.« -/
theorem podaji_dolzine : ‖(!₂[12, 5] : R2)‖ = √(12 ^ 2 + 5 ^ 2) ∧ √((12:ℝ) ^ 2 + 5 ^ 2) = 13 ∧
    ‖(!₂[3, 4] : R2)‖ = √(3 ^ 2 + 4 ^ 2) ∧ √((3:ℝ) ^ 2 + 4 ^ 2) = 5 ∧ ‖(!₂[12, 5] : R2)‖ + ‖(!₂[3, 4] : R2)‖ = 18 ∧
    ‖(!₂[12, 5] : R2) + !₂[3, 4]‖ = √(15 ^ 2 + 9 ^ 2) ∧ √((15:ℝ) ^ 2 + 9 ^ 2) = √306 ∧ |√306 - 17.5| < 0.05 ∧
    ‖(!₂[12, 5] : R2) + !₂[3, 4]‖ < ‖(!₂[12, 5] : R2)‖ + ‖(!₂[3, 4] : R2)‖ := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := podaji
  refine ⟨dolzina2 _ _, by rw [← dolzina2, h2], dolzina2 _ _, by rw [← dolzina2, h3], by rw [h2, h3, h4],
    by rw [h1, dolzina2], by norm_num, h6, by rw [h1, h2, h3, h4, h5]; exact h7⟩

/-- Razlaga (krajevni vektor, dron): AB⃗ = r⃗_B − r⃗_A = (4 − 1, 6 − 2, 12 − 0) = (3, 4, 12), dolžina
√(9 + 16 + 144) = 13; krajevni vektor žoge na koncu je (15, 9).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#dron
besedilo: »Njegov premik je $\overrightarrow{AB} = (4 - 1,\ 6 - 2,\ 12 - 0) = (3, 4, 12)$, dolg $\sqrt{9 + 16 + 144} = 13\,\mathrm{m}$.« -/
theorem dron :
    (!₂[4, 6, 12] : R3) - !₂[1, 2, 0] = !₂[4 - 1, 6 - 2, 12 - 0] ∧
    (!₂[4 - 1, 6 - 2, 12 - 0] : R3) = !₂[3, 4, 12] ∧ ‖(!₂[3, 4, 12] : R3)‖ = √(9 + 16 + 144) ∧
    √((9:ℝ) + 16 + 144) = 13 ∧ (!₂[15, 9] : R2) - 0 = !₂[15, 9] := by
  refine ⟨razlika3 _ _ _ _ _ _, by norm_num, by rw [dolzina3]; norm_num, ?_, sub_zero _⟩
  rw [show (9:ℝ) + 16 + 144 = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Razlaga (vlačilca na sliki): pri enoti 10 kN sta F⃗₁ = (3, 1) → (30, 10) kN in F⃗₂ = (2, 4) → (20, 40) kN,
(3, 1) + (2, 4) = (5, 5) ↔ (50, 50) kN, (2, 4) = 2·(1, 2).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#vlacilca-slika
besedilo: »S slike odčitamo $\vec F_1 = (30, 10)\,\mathrm{kN}$ in $\vec F_2 = (20, 40)\,\mathrm{kN}$; računsko to preveri Primer 5.« -/
theorem vlacilca_slika :
    (!₂[3, 1] : R2) + !₂[2, 4] = !₂[5, 5] ∧ (10:ℝ) • (!₂[3, 1] : R2) = !₂[30, 10] ∧
    (10:ℝ) • (!₂[2, 4] : R2) = !₂[20, 40] ∧ (10:ℝ) • (!₂[5, 5] : R2) = !₂[50, 50] ∧
    (!₂[2, 4] : R2) = (2:ℝ) • !₂[1, 2] := by
  refine ⟨by rw [vsota2]; norm_num, by rw [produkt2]; norm_num, by rw [produkt2]; norm_num,
    by rw [produkt2]; norm_num, by rw [produkt2]; norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: 2a⃗ + b⃗ = (2aₓ + bₓ, 2a_y + b_y) in dolžina √(sₓ² + s_y²).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer1-obrazec
besedilo: »$\vec s = 2\vec a + \vec b = (2a_x + b_x,\ 2a_y + b_y)$, $|\vec s| = \sqrt{s_x^2 + s_y^2}$« -/
theorem primer1_obrazec (a₁ a₂ b₁ b₂ : ℝ) :
    (2:ℝ) • (!₂[a₁, a₂] : R2) + !₂[b₁, b₂] = !₂[2 * a₁ + b₁, 2 * a₂ + b₂] ∧
    ∀ s : R2, ‖s‖ = √(s 0 ^ 2 + s 1 ^ 2) := by
  refine ⟨by rw [produkt2, vsota2], fun s => ?_⟩
  conv_lhs => rw [(komponente s 0).1]
  exact dolzina2 _ _

/-- Primer 1, korak 1: 2·(4, −1) = (2·4, 2·(−1)) = (8, −2).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer1-dvakrat
besedilo: »Najprej množenje s skalarjem: $2\vec a = (2 \cdot 4,\ 2 \cdot (-1)) = (8, -2)$.« -/
theorem primer1_dvakrat : (2:ℝ) • (!₂[4, -1] : R2) = !₂[2 * 4, 2 * (-1)] ∧ (!₂[2 * 4, 2 * (-1)] : R2) = !₂[8, -2] :=
  ⟨produkt2 _ _ _, by norm_num⟩

/-- Primer 1, korak 2: s⃗ = 2a⃗ + b⃗ = (8 + (−2), −2 + 3) = (6, 1).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer1-vsota
besedilo: »Nato seštevanje po komponentah: $\vec s = (8 + (-2),\ -2 + 3) = (6, 1)$.« -/
theorem primer1_vsota : (2:ℝ) • (!₂[4, -1] : R2) + !₂[-2, 3] = !₂[8 + (-2), -2 + 3] ∧
    (!₂[8 + (-2), -2 + 3] : R2) = !₂[6, 1] := by
  refine ⟨?_, by norm_num⟩
  rw [primer1_dvakrat.1, primer1_dvakrat.2, vsota2]

/-- Primer 1, korak 3: |s⃗| = √(6² + 1²) = √37 ≈ 6,08 za s⃗ = 2a⃗ + b⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer1-dolzina
besedilo: »Dolžina: $|\vec s| = \sqrt{6^2 + 1^2} = \sqrt{37} \approx 6{,}08$.« -/
theorem primer1_dolzina : ‖(2:ℝ) • (!₂[4, -1] : R2) + !₂[-2, 3]‖ = √(6 ^ 2 + 1 ^ 2) ∧ √((6:ℝ) ^ 2 + 1 ^ 2) = √37 ∧
    |√37 - 6.08| < 0.005 := by
  refine ⟨by rw [primer1_vsota.1, primer1_vsota.2, dolzina2], by norm_num, ?_⟩
  exact priblizek (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, odgovor: skupni premik je (6, 1), razdalja od začetne točke pa približno 6,1 m.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer1-odgovor
besedilo: »Odgovor: skupni premik je $\vec s = (6, 1)\,\mathrm{m}$; igralec je približno $6{,}1\,\mathrm{m}$ od začetne točke.« -/
theorem primer1_odgovor : (2:ℝ) • (!₂[4, -1] : R2) + !₂[-2, 3] = !₂[6, 1] ∧
    |‖(2:ℝ) • (!₂[4, -1] : R2) + !₂[-2, 3]‖ - 6.1| < 0.05 := by
  refine ⟨by rw [primer1_vsota.1, primer1_vsota.2], ?_⟩
  rw [primer1_dolzina.1, primer1_dolzina.2.1]
  exact priblizek (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1: 2a⃗ = (2·4, 2·(−1)) = (8, −2), s⃗ = (8 + (−2), −2 + 3) = (6, 1), |s⃗| = √(6² + 1²) = √37 ≈ 6,08
(≈ 6,1).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer1
besedilo: »Najprej množenje s skalarjem: $2\vec a = (2 \cdot 4,\ 2 \cdot (-1)) = (8, -2)$. 2. Nato seštevanje po komponentah: $\vec s = (8 + (-2),\ -2 + 3) = (6, 1)$. 3. Dolžina: $|\vec s| = \sqrt{6^2 + 1^2} = \sqrt{37} \approx 6{,}08$. 4. Odgovor: skupni premik je $\vec s = (6, 1)\,\mathrm{m}$; igralec je približno $6{,}1\,\mathrm{m}$ od začetne točke.« -/
theorem primer1 :
    (2:ℝ) • (!₂[4, -1] : R2) = !₂[2 * 4, 2 * (-1)] ∧ (!₂[2 * 4, 2 * (-1)] : R2) = !₂[8, -2] ∧
    (!₂[8, -2] : R2) + !₂[-2, 3] = !₂[8 + (-2), -2 + 3] ∧ (!₂[8 + (-2), -2 + 3] : R2) = !₂[6, 1] ∧
    ‖(!₂[6, 1] : R2)‖ = √(6 ^ 2 + 1 ^ 2) ∧ √((6:ℝ) ^ 2 + 1 ^ 2) = √37 ∧ |√37 - 6.08| < 0.005 ∧
    |√37 - 6.1| < 0.05 := by
  have a : (6.08:ℝ) < √37 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √37 < (6.085:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨produkt2 _ _ _, by norm_num, vsota2 _ _ _ _, by norm_num, dolzina2 _ _, by norm_num,
    by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 2, obrazec: a⃗ + 2b⃗ po komponentah in dolžina √(sₓ² + s_y² + s_z²).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer2-obrazec
besedilo: »$\vec s = \vec a + 2\vec b$, $|\vec s| = \sqrt{s_x^2 + s_y^2 + s_z^2}$« -/
theorem primer2_obrazec (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) :
    (!₂[a₁, a₂, a₃] : R3) + (2:ℝ) • !₂[b₁, b₂, b₃] = !₂[a₁ + 2 * b₁, a₂ + 2 * b₂, a₃ + 2 * b₃] ∧
    ∀ s : R3, ‖s‖ = √(s 0 ^ 2 + s 1 ^ 2 + s 2 ^ 2) := by
  refine ⟨by rw [produkt3, vsota3], fun s => ?_⟩
  conv_lhs => rw [(komponente 0 s).2.2.1]
  exact dolzina3 _ _ _

/-- Primer 2, korak 1: 2·(−2, 4, −1) = (2·(−2), 2·4, 2·(−1)) = (−4, 8, −2).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer2-dvakrat
besedilo: »$2\vec b = (-4, 8, -2)$, vsako komponento pomnožimo z $2$.« -/
theorem primer2_dvakrat : (2:ℝ) • (!₂[-2, 4, -1] : R3) = !₂[2 * (-2), 2 * 4, 2 * (-1)] ∧
    (2:ℝ) • (!₂[-2, 4, -1] : R3) = !₂[-4, 8, -2] := ⟨produkt3 _ _ _ _, by rw [produkt3]; norm_num⟩

/-- Primer 2, korak 2: s⃗ = a⃗ + 2b⃗ = (6 − 4, 2 + 8, 3 − 2) = (2, 10, 1).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer2-vsota
besedilo: »$\vec s = (6 - 4,\ 2 + 8,\ 3 - 2) = (2, 10, 1)$.« -/
theorem primer2_vsota : (!₂[6, 2, 3] : R3) + (2:ℝ) • !₂[-2, 4, -1] = !₂[6 - 4, 2 + 8, 3 - 2] ∧
    (!₂[6 - 4, 2 + 8, 3 - 2] : R3) = !₂[2, 10, 1] := by
  refine ⟨?_, by norm_num⟩
  rw [primer2_dvakrat.2, vsota3]; norm_num

/-- Primer 2, korak 3: |s⃗| = √(2² + 10² + 1²) = √105 ≈ 10,25 za s⃗ = a⃗ + 2b⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer2-dolzina
besedilo: »Dolžina: $|\vec s| = \sqrt{2^2 + 10^2 + 1^2} = \sqrt{105} \approx 10{,}25$.« -/
theorem primer2_dolzina : ‖(!₂[6, 2, 3] : R3) + (2:ℝ) • !₂[-2, 4, -1]‖ = √(2 ^ 2 + 10 ^ 2 + 1 ^ 2) ∧
    √((2:ℝ) ^ 2 + 10 ^ 2 + 1 ^ 2) = √105 ∧ |√105 - 10.25| < 0.005 := by
  refine ⟨by rw [primer2_vsota.1, primer2_vsota.2, dolzina3], by norm_num, ?_⟩
  exact priblizek (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2: 2b⃗ = (−4, 8, −2), s⃗ = (6 − 4, 2 + 8, 3 − 2) = (2, 10, 1), |s⃗| = √(2² + 10² + 1²) = √105 ≈ 10,25
(≈ 10,2); dron je 1 m višje.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer2
besedilo: »$2\vec b = (-4, 8, -2)$, vsako komponento pomnožimo z $2$. 2. $\vec s = (6 - 4,\ 2 + 8,\ 3 - 2) = (2, 10, 1)$. 3. Dolžina: $|\vec s| = \sqrt{2^2 + 10^2 + 1^2} = \sqrt{105} \approx 10{,}25$. 4. Odgovor: dron se je premaknil za $(2, 10, 1)\,\mathrm{m}$; od začetne lege je približno $10{,}2\,\mathrm{m}$.« -/
theorem primer2 :
    (2:ℝ) • (!₂[-2, 4, -1] : R3) = !₂[-4, 8, -2] ∧ (!₂[6, 2, 3] : R3) + !₂[-4, 8, -2] = !₂[6 - 4, 2 + 8, 3 - 2] ∧
    (!₂[6 - 4, 2 + 8, 3 - 2] : R3) = !₂[2, 10, 1] ∧ ‖(!₂[2, 10, 1] : R3)‖ = √(2 ^ 2 + 10 ^ 2 + 1 ^ 2) ∧
    √((2:ℝ) ^ 2 + 10 ^ 2 + 1 ^ 2) = √105 ∧ |√105 - 10.25| < 0.005 ∧ |√105 - 10.2| < 0.05 := by
  have a : (10.245:ℝ) < √105 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √105 < (10.25:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [produkt3]; norm_num, by rw [vsota3]; norm_num, by norm_num, dolzina3 _ _ _, by norm_num,
    by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 3, obrazca: v⃗ = v⃗_k + v⃗_r po komponentah in premik s⃗ = t·v⃗, ki je vsota premikov kajaka in reke.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer3-obrazec
besedilo: »$\vec v = \vec v_k + \vec v_r$, premik $\vec s = t \cdot \vec v$« -/
theorem primer3_obrazec (k₁ k₂ r₁ r₂ t : ℝ) : (!₂[k₁, k₂] : R2) + !₂[r₁, r₂] = !₂[k₁ + r₁, k₂ + r₂] ∧
    t • ((!₂[k₁, k₂] : R2) + !₂[r₁, r₂]) = !₂[t * (k₁ + r₁), t * (k₂ + r₂)] ∧
    t • ((!₂[k₁, k₂] : R2) + !₂[r₁, r₂]) = t • !₂[k₁, k₂] + t • !₂[r₁, r₂] :=
  ⟨vsota2 _ _ _ _, by rw [vsota2, produkt2], smul_add _ _ _⟩

/-- Primer 3, korak 1: v⃗ = (0; 3) + (1,2; 0) = (0 + 1,2; 3 + 0) = (1,2; 3).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer3-hitrost
besedilo: »Hitrosti seštejemo: $\vec v = (0 + 1{,}2;\ 3 + 0) = (1{,}2;\ 3)\,\mathrm{m/s}$.« -/
theorem primer3_hitrost : (!₂[0, 3] : R2) + !₂[1.2, 0] = !₂[0 + 1.2, 3 + 0] ∧
    (!₂[0 + 1.2, 3 + 0] : R2) = !₂[1.2, 3] := ⟨vsota2 _ _ _ _, by norm_num⟩

/-- Primer 3, korak 2: |v⃗| = √(1,2² + 3²) = √10,44 ≈ 3,23 za v⃗ = v⃗_k + v⃗_r.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer3-velikost
besedilo: »Velikost: $|\vec v| = \sqrt{1{,}2^2 + 3^2} = \sqrt{10{,}44} \approx 3{,}23\,\mathrm{m/s}$.« -/
theorem primer3_velikost : ‖(!₂[0, 3] : R2) + !₂[1.2, 0]‖ = √(1.2 ^ 2 + 3 ^ 2) ∧ √((1.2:ℝ) ^ 2 + 3 ^ 2) = √10.44 ∧
    |√10.44 - 3.23| < 0.005 := by
  refine ⟨by rw [primer3_hitrost.1, primer3_hitrost.2, dolzina2], by norm_num, ?_⟩
  exact priblizek (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 3: pri vsaki hitrosti toka r je premik čez reko (druga komponenta t·v⃗) enak 60 natanko pri t = 60/3 = 20.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer3-cas
besedilo: »Čas prečkanja določa le komponenta čez reko: $t = \dfrac{60\,\mathrm{m}}{3\,\mathrm{m/s}} = 20\,\mathrm{s}$. Tok kajaka ne upočasni, ker teče pravokotno na to smer.« -/
theorem primer3_cas (r t : ℝ) : ((t • ((!₂[0, 3] : R2) + !₂[r, 0]) : R2) 1 = 60 ↔ t = 60 / 3) ∧ (60:ℝ) / 3 = 20 := by
  refine ⟨?_, by norm_num⟩
  rw [vsota2, produkt2, eq_div_iff (by norm_num)]; simp

/-- Primer 3, korak 4: s⃗ = 20·(1,2; 3) = (24; 60).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer3-premik
besedilo: »Premik je vektor $\vec v$, pomnožen s skalarjem $t$: $\vec s = 20 \cdot (1{,}2;\ 3) = (24;\ 60)\,\mathrm{m}$.« -/
theorem primer3_premik : (20:ℝ) • ((!₂[0, 3] : R2) + !₂[1.2, 0]) = (20:ℝ) • !₂[1.2, 3] ∧
    (20:ℝ) • (!₂[1.2, 3] : R2) = !₂[24, 60] :=
  ⟨by rw [primer3_hitrost.1, primer3_hitrost.2], by rw [produkt2]; norm_num⟩

/-- Primer 3: v⃗ = (0 + 1,2; 3 + 0) = (1,2; 3), |v⃗| = √(1,2² + 3²) = √10,44 ≈ 3,23; t = 60/3 = 20 s;
s⃗ = 20·(1,2; 3) = (24; 60) (odnese ga 24 m).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer3
besedilo: »Hitrosti seštejemo: $\vec v = (0 + 1{,}2;\ 3 + 0) = (1{,}2;\ 3)\,\mathrm{m/s}$. 2. Velikost: $|\vec v| = \sqrt{1{,}2^2 + 3^2} = \sqrt{10{,}44} \approx 3{,}23\,\mathrm{m/s}$. 3. Čas prečkanja določa le komponenta čez reko: $t = \dfrac{60\,\mathrm{m}}{3\,\mathrm{m/s}} = 20\,\mathrm{s}$. Tok kajaka ne upočasni, ker teče pravokotno na to smer. 4. Premik je vektor $\vec v$, pomnožen s skalarjem $t$: $\vec s = 20 \cdot (1{,}2;\ 3) = (24;\ 60)\,\mathrm{m}$.« -/
theorem primer3 :
    (!₂[0, 3] : R2) + !₂[1.2, 0] = !₂[0 + 1.2, 3 + 0] ∧ (!₂[0 + 1.2, 3 + 0] : R2) = !₂[1.2, 3] ∧
    ‖(!₂[1.2, 3] : R2)‖ = √(1.2 ^ 2 + 3 ^ 2) ∧ √((1.2:ℝ) ^ 2 + 3 ^ 2) = √10.44 ∧ |√10.44 - 3.23| < 0.005 ∧
    (60:ℝ) / 3 = 20 ∧ (20:ℝ) • (!₂[1.2, 3] : R2) = !₂[24, 60] := by
  have a : (3.225:ℝ) < √10.44 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √10.44 < (3.235:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨vsota2 _ _ _ _, by norm_num, dolzina2 _ _, by norm_num, by rw [abs_lt]; constructor <;> linarith,
    by norm_num, by rw [produkt2]; norm_num⟩

/-- Primer 4, obrazec: k·a⃗ + m·b⃗ = c⃗ v ravnini pomeni natanko k·aₓ + m·bₓ = cₓ in k·a_y + m·b_y = c_y.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer4-obrazec
besedilo: »$k\vec a + m\vec b = \vec c$, po komponentah: $k a_x + m b_x = c_x$ in $k a_y + m b_y = c_y$« -/
theorem primer4_obrazec (a₁ a₂ b₁ b₂ c₁ c₂ k m : ℝ) :
    k • (!₂[a₁, a₂] : R2) + m • !₂[b₁, b₂] = !₂[c₁, c₂] ↔ k * a₁ + m * b₁ = c₁ ∧ k * a₂ + m * b₂ = c₂ := by
  rw [produkt2, produkt2, vsota2, e2_iff]

/-- Primer 4, korak 1: prva komponenta k(1, 2) + m(3, −1) je 9 natanko tedaj, ko je k + 3m = 9.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer4-x
besedilo: »Komponenta $x$: $k + 3m = 9$.« -/
theorem primer4_x (k m : ℝ) : (k • (!₂[1, 2] : R2) + m • !₂[3, -1] : R2) 0 = 9 ↔ k + 3 * m = 9 := by
  rw [produkt2, produkt2, vsota2]; simp [mul_comm]

/-- Primer 4, korak 2: druga komponenta k(1, 2) + m(3, −1) je 4 natanko tedaj, ko je 2k − m = 4, to je m = 2k − 4.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer4-y
besedilo: »Komponenta $y$: $2k - m = 4$, od tod $m = 2k - 4$.« -/
theorem primer4_y (k m : ℝ) : ((k • (!₂[1, 2] : R2) + m • !₂[3, -1] : R2) 1 = 4 ↔ 2 * k - m = 4) ∧
    (2 * k - m = 4 ↔ m = 2 * k - 4) := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [produkt2, produkt2, vsota2]
  exact ⟨fun h => by simp at h; linarith, fun h => by simp; linarith⟩

/-- Primer 4: k(1, 2) + m(3, −1) = (9, 4) ↔ (k + 3m = 9 ∧ 2k − m = 4) ↔ (m = 2k − 4 ∧ k + 3(2k − 4) = 9) ↔
(7k = 21 ∧ m = 2k − 4) ↔ k = 3 ∧ m = 2; preizkus 3·(1, 2) + 2·(3, −1) = (3 + 6, 6 − 2) = (9, 4).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer4
besedilo: »$k + 3(2k - 4) = 9$, torej $7k = 21$ in $k = 3$. Potem je $m = 2 \cdot 3 - 4 = 2$. Preizkus: $3 \cdot (1, 2) + 2 \cdot (3, -1) = (3 + 6,\ 6 - 2) = (9, 4)$. Lik naredi tri korake in dva skoka.« -/
theorem primer4 (k m : ℝ) :
    (k • (!₂[1, 2] : R2) + m • !₂[3, -1] = !₂[9, 4] ↔ k = 3 ∧ m = 2) ∧
    (3:ℝ) • (!₂[1, 2] : R2) + (2:ℝ) • !₂[3, -1] = !₂[3 + 6, 6 - 2] := by
  refine ⟨?_, by rw [produkt2, produkt2, vsota2]; norm_num⟩
  rw [produkt2, produkt2, vsota2]
  calc (!₂[k * 1 + m * 3, k * 2 + m * (-1)] : R2) = !₂[9, 4] ↔ k + 3 * m = 9 ∧ 2 * k - m = 4 := by
        constructor
        · intro h
          have h0 := congrArg (fun v : R2 => v 0) h
          have h1 := congrArg (fun v : R2 => v 1) h
          simp at h0 h1; constructor <;> linarith
        · rintro ⟨h0, h1⟩; ext i; fin_cases i <;> simp <;> linarith
    _ ↔ m = 2 * k - 4 ∧ k + 3 * (2 * k - 4) = 9 := by
        constructor
        · rintro ⟨h0, h1⟩; exact ⟨by linarith, by linarith⟩
        · rintro ⟨h0, h1⟩; exact ⟨by rw [h0]; linarith, by linarith⟩
    _ ↔ 7 * k = 21 ∧ m = 2 * k - 4 := by
        constructor
        · rintro ⟨h0, h1⟩; exact ⟨by linarith, h0⟩
        · rintro ⟨h0, h1⟩; exact ⟨h1, by linarith⟩
    _ ↔ k = 3 ∧ m = 2 := by
        constructor
        · rintro ⟨h0, h1⟩; constructor <;> linarith
        · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 5, obrazec: F⃗ = k·a⃗ + m·b⃗ pomeni natanko k·aₓ + m·bₓ = Fₓ in k·a_y + m·b_y = F_y.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5-obrazec
besedilo: »$\vec F = k\vec a + m\vec b$, po komponentah: $k a_x + m b_x = F_x$ in $k a_y + m b_y = F_y$« -/
theorem primer5_obrazec (a₁ a₂ b₁ b₂ F₁ F₂ k m : ℝ) : (!₂[F₁, F₂] : R2) = k • !₂[a₁, a₂] + m • !₂[b₁, b₂] ↔
    k * a₁ + m * b₁ = F₁ ∧ k * a₂ + m * b₂ = F₂ := by rw [eq_comm, primer4_obrazec]

/-- Primer 5, korak 1: prva komponenta k(3, 1) + m(1, 2) je 50 natanko pri 3k + m = 50, to je m = 50 − 3k.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5-x
besedilo: »Komponenta $x$: $3k + m = 50$, od tod $m = 50 - 3k$.« -/
theorem primer5_x (k m : ℝ) : ((k • (!₂[3, 1] : R2) + m • !₂[1, 2] : R2) 0 = 50 ↔ 3 * k + m = 50) ∧
    (3 * k + m = 50 ↔ m = 50 - 3 * k) := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [produkt2, produkt2, vsota2]
  exact ⟨fun h => by simp at h; linarith, fun h => by simp; linarith⟩

/-- Primer 5, korak 2: druga komponenta je 50 natanko pri k + 2m = 50; z m = 50 − 3k je to k + 100 − 6k = 50, 5k = 50, k = 10,
in m = 50 − 30 = 20.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5-y
besedilo: »Komponenta $y$: $k + 2m = 50$. Vstavimo: $k + 100 - 6k = 50$, torej $5k = 50$ in $k = 10$. Potem je $m = 50 - 30 = 20$.« -/
theorem primer5_y (k m : ℝ) : ((k • (!₂[3, 1] : R2) + m • !₂[1, 2] : R2) 1 = 50 ↔ k + 2 * m = 50) ∧
    (k + 2 * (50 - 3 * k) = 50 ↔ k + 100 - 6 * k = 50) ∧ (k + 100 - 6 * k = 50 ↔ 5 * k = 50) ∧ (5 * k = 50 ↔ k = 10) ∧
    50 - 3 * (10:ℝ) = 50 - 30 ∧ (50:ℝ) - 30 = 20 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩
  rw [produkt2, produkt2, vsota2]
  exact ⟨fun h => by simp at h; linarith, fun h => by simp; linarith⟩

/-- Primer 5: k(3, 1) + m(1, 2) = (50, 50) ↔ (3k + m = 50 ∧ k + 2m = 50) ↔ (m = 50 − 3k ∧ k + 100 − 6k = 50) ↔
k = 10 ∧ m = 20 (5k = 50, m = 50 − 30); F⃗₁ = (30, 10), F⃗₂ = (20, 40), vsota (50, 50).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5
besedilo: »Komponenta $x$: $3k + m = 50$, od tod $m = 50 - 3k$. 2. Komponenta $y$: $k + 2m = 50$. Vstavimo: $k + 100 - 6k = 50$, torej $5k = 50$ in $k = 10$. Potem je $m = 50 - 30 = 20$. 3. Komponenti: $\vec F_1 = 10 \cdot (3, 1) = (30, 10)\,\mathrm{kN}$ in $\vec F_2 = 20 \cdot (1, 2) = (20, 40)\,\mathrm{kN}$. Preizkus: $(30 + 20,\ 10 + 40) = (50, 50)$.« -/
theorem primer5 (k m : ℝ) :
    (k • (!₂[3, 1] : R2) + m • !₂[1, 2] = !₂[50, 50] ↔ k = 10 ∧ m = 20) ∧
    (∀ k m : ℝ, (3 * k + m = 50 ∧ k + 2 * m = 50) ↔ (m = 50 - 3 * k ∧ k + 100 - 6 * k = 50)) ∧
    (5:ℝ) * 10 = 50 ∧ (50:ℝ) - 30 = 20 ∧
    (10:ℝ) • (!₂[3, 1] : R2) = !₂[30, 10] ∧ (20:ℝ) • (!₂[1, 2] : R2) = !₂[20, 40] ∧
    (!₂[30, 10] : R2) + !₂[20, 40] = !₂[50, 50] := by
  refine ⟨?_, fun k m => ⟨fun ⟨h0, h1⟩ => ⟨by linarith, by linarith⟩, fun ⟨h0, h1⟩ => ⟨by linarith, by linarith⟩⟩,
    by norm_num, by norm_num, by rw [produkt2]; norm_num, by rw [produkt2]; norm_num, by rw [vsota2]; norm_num⟩
  rw [produkt2, produkt2, vsota2]
  constructor
  · intro h
    have h0 := congrArg (fun v : R2 => v 0) h
    have h1 := congrArg (fun v : R2 => v 1) h
    simp at h0 h1; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 5, korak 3: iz F⃗ = (50, 50) = k(3, 1) + m(1, 2) sta komponenti nujno F⃗₁ = 10·(3, 1) = (30, 10) in F⃗₂ = 20·(1, 2) = (20, 40);
preizkus (30 + 20, 10 + 40) = (50, 50).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5-komponenti
besedilo: »Komponenti: $\vec F_1 = 10 \cdot (3, 1) = (30, 10)\,\mathrm{kN}$ in $\vec F_2 = 20 \cdot (1, 2) = (20, 40)\,\mathrm{kN}$. Preizkus: $(30 + 20,\ 10 + 40) = (50, 50)$.« -/
theorem primer5_komponenti :
    (∀ k m : ℝ, k • (!₂[3, 1] : R2) + m • !₂[1, 2] = !₂[50, 50] →
      k • (!₂[3, 1] : R2) = !₂[30, 10] ∧ m • (!₂[1, 2] : R2) = !₂[20, 40]) ∧
    (10:ℝ) • (!₂[3, 1] : R2) = !₂[30, 10] ∧ (20:ℝ) • (!₂[1, 2] : R2) = !₂[20, 40] ∧
    (!₂[30, 10] : R2) + !₂[20, 40] = !₂[30 + 20, 10 + 40] ∧ (!₂[30 + 20, 10 + 40] : R2) = !₂[50, 50] := by
  obtain ⟨-, -, -, -, h1, h2, -⟩ := primer5 0 0
  refine ⟨fun k m h => ?_, h1, h2, vsota2 _ _ _ _, by norm_num⟩
  obtain ⟨rfl, rfl⟩ := (primer5 k m).1.1 h; exact ⟨h1, h2⟩
example := primer5_komponenti.1 10 20 ((primer5 10 20).1.2 ⟨rfl, rfl⟩)

/-- Primer 5, korak 4: |F⃗₁| = √(30² + 10²) = √1000 ≈ 31,6 in |F⃗₂| = √(20² + 40²) = √2000 ≈ 44,7.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5-korena
besedilo: »Velikosti: $|\vec F_1| = \sqrt{30^2 + 10^2} = \sqrt{1000} \approx 31{,}6\,\mathrm{kN}$ in $|\vec F_2| = \sqrt{20^2 + 40^2} = \sqrt{2000} \approx 44{,}7\,\mathrm{kN}$.« -/
theorem primer5_korena : ‖(10:ℝ) • (!₂[3, 1] : R2)‖ = √(30 ^ 2 + 10 ^ 2) ∧ √((30:ℝ) ^ 2 + 10 ^ 2) = √1000 ∧
    |√1000 - 31.6| < 0.05 ∧ ‖(20:ℝ) • (!₂[1, 2] : R2)‖ = √(20 ^ 2 + 40 ^ 2) ∧ √((20:ℝ) ^ 2 + 40 ^ 2) = √2000 ∧
    |√2000 - 44.7| < 0.05 := by
  refine ⟨by rw [primer5_komponenti.2.1, dolzina2], by norm_num, ?_, by rw [primer5_komponenti.2.2.1, dolzina2],
    by norm_num, ?_⟩ <;> exact priblizek (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 5, velikosti: |F⃗₁| = √(30² + 10²) = √1000 ≈ 31,6, |F⃗₂| = √(20² + 40²) = √2000 ≈ 44,7, skupaj ≈ 76,3;
|F⃗| = √(50² + 50²) = √5000 ≈ 70,7 < 76,3.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5-velikosti
besedilo: »Velikosti: $|\vec F_1| = \sqrt{30^2 + 10^2} = \sqrt{1000} \approx 31{,}6\,\mathrm{kN}$ in $|\vec F_2| = \sqrt{20^2 + 40^2} = \sqrt{2000} \approx 44{,}7\,\mathrm{kN}$. 5. Odgovor: prvi vlačilec vleče s silo približno $31{,}6\,\mathrm{kN}$, drugi s silo približno $44{,}7\,\mathrm{kN}$. Skupaj je to približno $76{,}3\,\mathrm{kN}$, ladja pa dobi le $|\vec F| = \sqrt{5000} \approx 70{,}7\,\mathrm{kN}$.« -/
theorem primer5_velikosti :
    ‖(!₂[30, 10] : R2)‖ = √1000 ∧ ‖(!₂[20, 40] : R2)‖ = √2000 ∧ ‖(!₂[50, 50] : R2)‖ = √5000 ∧
    |√1000 - 31.6| < 0.05 ∧ |√2000 - 44.7| < 0.05 ∧ |√1000 + √2000 - 76.3| < 0.05 ∧
    |√5000 - 70.7| < 0.05 ∧ √5000 < √1000 + √2000 := by
  have a1 : (31.622:ℝ) < √1000 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b1 : √1000 < (31.623:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have a2 : (44.721:ℝ) < √2000 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b2 : √2000 < (44.722:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have a3 : (70.71:ℝ) < √5000 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b3 : √5000 < (70.72:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [dolzina2]; norm_num, by rw [dolzina2]; norm_num, by rw [dolzina2]; norm_num, ?_, ?_, ?_, ?_,
    by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 5, odgovor: sili 10·(3, 1) in 20·(1, 2) sta dolgi približno 31,6 in 44,7, skupaj približno 76,3; njuna vsota ima dolžino
|F⃗| = √5000 ≈ 70,7, manj od vsote velikosti.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#primer5-odgovor
besedilo: »Odgovor: prvi vlačilec vleče s silo približno $31{,}6\,\mathrm{kN}$, drugi s silo približno $44{,}7\,\mathrm{kN}$. Skupaj je to približno $76{,}3\,\mathrm{kN}$, ladja pa dobi le $|\vec F| = \sqrt{5000} \approx 70{,}7\,\mathrm{kN}$« -/
theorem primer5_odgovor : |‖(10:ℝ) • (!₂[3, 1] : R2)‖ - 31.6| < 0.05 ∧ |‖(20:ℝ) • (!₂[1, 2] : R2)‖ - 44.7| < 0.05 ∧
    |‖(10:ℝ) • (!₂[3, 1] : R2)‖ + ‖(20:ℝ) • (!₂[1, 2] : R2)‖ - 76.3| < 0.05 ∧
    ‖(10:ℝ) • (!₂[3, 1] : R2) + (20:ℝ) • !₂[1, 2]‖ = √5000 ∧ |√5000 - 70.7| < 0.05 ∧
    ‖(10:ℝ) • (!₂[3, 1] : R2) + (20:ℝ) • !₂[1, 2]‖ < ‖(10:ℝ) • (!₂[3, 1] : R2)‖ + ‖(20:ℝ) • (!₂[1, 2] : R2)‖ := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := primer5_velikosti
  rw [primer5_komponenti.2.1, primer5_komponenti.2.2.1, primer5_komponenti.2.2.2.1, primer5_komponenti.2.2.2.2, h1, h2, h3]
  exact ⟨h4, h5, h6, rfl, h7, h8⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: 3·(2, −3, 1) = (6, −9, 3) ≠ (6, −3, 1); 6 − (−1) = 7 ≠ 5 = 6 − 1; dve sili po 300 N ne
dasta nujno 600 N (glej `sani`: 300 ≠ 300 + 300).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pogoste-napake
besedilo: »zato bi dve sili po $300\,\mathrm{N}$ dali $600\,\mathrm{N}$. To velja le za enako usmerjena vektorja. Seštej komponente in šele nato izračunaj dolžino. - **Skalar le pri prvi komponenti.** Pri $3 \cdot (2, -3, 1)$ nekdo zapiše $(6, -3, 1)$. Število $k$ raztegne celo puščico, zato pomnoži *vsako* komponento: $(6, -9, 3)$. - **Minus pred negativno komponento.** Pri $\vec a - \vec b$ z $a_x = 6$ in $b_x = -1$ izračunaš $6 - 1$ namesto $6 - (-1) = 7$.« -/
theorem pogoste_napake :
    (3:ℝ) • (!₂[2, -3, 1] : R3) = !₂[6, -9, 3] ∧ (!₂[6, -9, 3] : R3) ≠ !₂[6, -3, 1] ∧
    (6:ℝ) - (-1) = 7 ∧ (6:ℝ) - 1 ≠ 7 ∧ (300:ℝ) ≠ 300 + 300 := by
  refine ⟨by rw [produkt3]; norm_num, fun h => ?_, by norm_num, by norm_num, by norm_num⟩
  have := congrArg (fun v : R3 => v 1) h; norm_num at this

/-- Pogoste napake: vsota dveh sil po 300 N je 600 N natanko tedaj, ko sta sili enako usmerjeni; pravokotni sili (300, 0) in (0, 300)
dasta manj, zato |a⃗ + b⃗| = |a⃗| + |b⃗| v splošnem ne velja.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#napaka-dolzini
besedilo: »**Dolžini se kar seštejeta.** Napačno: $|\vec a + \vec b| = |\vec a| + |\vec b|$, zato bi dve sili po $300\,\mathrm{N}$ dali $600\,\mathrm{N}$. To velja le za enako usmerjena vektorja. Seštej komponente in šele nato izračunaj dolžino.« -/
theorem napaka_dolzini : (∀ F₁ F₂ : R2, ‖F₁‖ = 300 → ‖F₂‖ = 300 → (‖F₁ + F₂‖ = 600 ↔ SameRay ℝ F₁ F₂)) ∧
    (∀ a b : R2, ‖a + b‖ = ‖a‖ + ‖b‖ ↔ SameRay ℝ a b) ∧
    ‖(!₂[300, 0] : R2)‖ = 300 ∧ ‖(!₂[0, 300] : R2)‖ = 300 ∧ ‖(!₂[300, 0] : R2) + !₂[0, 300]‖ ≠ 600 := by
  refine ⟨fun F₁ F₂ h1 h2 => ?_, fun a b => sameRay_iff_norm_add.symm, dolz2 (by norm_num) (by norm_num),
    dolz2 (by norm_num) (by norm_num), fun h => ?_⟩
  · rw [sameRay_iff_norm_add, h1, h2]; norm_num
  · rw [vsota2, dolzina2, Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num)] at h; norm_num at h
example := napaka_dolzini.1 (!₂[300, 0]) (!₂[0, 300]) napaka_dolzini.2.2.1 napaka_dolzini.2.2.2.1

/-- Pogoste napake: za aₓ = 6 in bₓ = −1 je prva komponenta a⃗ − b⃗ enaka 6 − (−1) = 7, ne 6 − 1.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#napaka-minus
besedilo: »**Minus pred negativno komponento.** Pri $\vec a - \vec b$ z $a_x = 6$ in $b_x = -1$ izračunaš $6 - 1$ namesto $6 - (-1) = 7$. Negativne komponente piši v oklepaju.« -/
theorem napaka_minus (a b : R3) (ha : a 0 = 6) (hb : b 0 = -1) :
    (a - b) 0 = 6 - (-1) ∧ (6:ℝ) - (-1) = 7 ∧ (a - b) 0 ≠ 6 - 1 := by
  have : (a - b) 0 = 6 - (-1) := by rw [PiLp.sub_apply, ha, hb]
  exact ⟨this, by norm_num, by rw [this]; norm_num⟩
example := napaka_minus (!₂[6, -9, 3]) (!₂[-1, 4, 0]) rfl rfl

/-! ## Povzetek in ponovitev -/

/-- Povzetek: pri k < 0 kaže k·a⃗ v nasprotno smer kot a⃗, dolžina je |k|·|a⃗| za vsak k.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#povzetek-skalar
besedilo: »$k < 0$ obrne usmerjenost; $|k\vec a| = |k| \cdot |\vec a|$.« -/
theorem povzetek_skalar (a : R3) : (∀ k : ℝ, k < 0 → SameRay ℝ (-a) (k • a)) ∧ ∀ k : ℝ, ‖k • a‖ = |k| * ‖a‖ :=
  ⟨fun k hk => (mnozenje_s_skalarjem k a).2.2 hk, fun k => (mnozenje_s_skalarjem k a).1⟩
example := (povzetek_skalar (!₂[1, 0, 0])).1 (-2) (by norm_num)

/-- Povzetek: razlika a⃗ − b⃗ = a⃗ + (−b⃗) je natanko vektor, ki ga je treba prišteti b⃗, da dobimo a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#povzetek-razlika
besedilo: »**Razlika**: $\vec a - \vec b = \vec a + (-\vec b)$.« -/
theorem povzetek_razlika (a b x : R3) : a - b = a + (-b) ∧ (b + x = a ↔ x = a + (-b)) :=
  ⟨sub_eq_add_neg a b, by rw [← sub_eq_add_neg, eq_sub_iff_add_eq']⟩

/-- Povzetek (trikotniška neenakost): |a⃗ + b⃗| ≤ |a⃗| + |b⃗|; enakost velja natanko pri enako usmerjenih vektorjih, to je takrat, ko
konec prve puščice leži na daljici od začetka P do konca P + a⃗ + b⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#povzetek-trikotniska
besedilo: »$$|\vec a + \vec b| \le |\vec a| + |\vec b|$$« -/
theorem povzetek_trikotniska (a b P : R3) : ‖a + b‖ ≤ ‖a‖ + ‖b‖ ∧ (‖a + b‖ = ‖a‖ + ‖b‖ ↔ SameRay ℝ a b) ∧
    (‖a + b‖ = ‖a‖ + ‖b‖ ↔ P + a ∈ segment ℝ P (P + a + b)) := by
  refine ⟨norm_add_le a b, sameRay_iff_norm_add.symm, ?_⟩
  rw [mem_segment_iff_wbtw, ← dist_add_dist_eq_iff, dist_eq_norm, dist_eq_norm, dist_eq_norm, eq_comm,
    show P - (P + a) = -a by abel, show P + a - (P + a + b) = -b by abel, show P - (P + a + b) = -(a + b) by abel,
    norm_neg, norm_neg, norm_neg]

/-- Povzetek: krajevni vektor OT⃗ = T − O ima za komponente koordinate točke T.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#povzetek-krajevni
besedilo: »**Krajevni vektor** $\vec r_T = \overrightarrow{OT}$ ima za komponente koordinate točke $T$.« -/
theorem povzetek_krajevni (T : R3) : (T - !₂[0, 0, 0] : R3) 0 = T 0 ∧ (T - !₂[0, 0, 0] : R3) 1 = T 1 ∧ (T - !₂[0, 0, 0] : R3) 2 = T 2 ∧
    T - !₂[0, 0, 0] = !₂[T 0, T 1, T 2] := by
  refine ⟨by simp, by simp, by simp, ?_⟩
  ext i; fin_cases i <;> simp

/-- Ponovitev: vsaka komponenta vsote poljubnih vektorjev prostora je vsota istoležnih komponent.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#formula-vsota
besedilo: »$\vec a + \vec b = (a_x + b_x,\ a_y + b_y,\ a_z + b_z)$ (na pamet)« -/
theorem formula_vsota (a b : R3) : a + b = !₂[a 0 + b 0, a 1 + b 1, a 2 + b 2] := by
  ext i; fin_cases i <;> simp

/-- Ponovitev: produkt s številom k pomnoži vsako komponento poljubnega vektorja.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#formula-produkt
besedilo: »$k\vec a = (ka_x,\ ka_y,\ ka_z)$ (na pamet)« -/
theorem formula_produkt (k : ℝ) (a : R3) : k • a = !₂[k * a 0, k * a 1, k * a 2] := by
  ext i; fin_cases i <;> simp

/-- Ponovitev: dolžina poljubnega vektorja prostora; v ravnini (a_z = 0) ostane √(aₓ² + a_y²).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#formula-dolzina
besedilo: »$|\vec a| = \sqrt{a_x^2 + a_y^2 + a_z^2}$ (na pamet)« -/
theorem formula_dolzina (a : R3) (x y : ℝ) : ‖a‖ = √(a 0 ^ 2 + a 1 ^ 2 + a 2 ^ 2) ∧
    ‖(!₂[x, y, 0] : R3)‖ = ‖(!₂[x, y] : R2)‖ := by
  refine ⟨(primer2_obrazec 0 0 0 0 0 0).2 a, ?_⟩
  rw [dolzina3, dolzina2]; norm_num

/-- Ponovitev: dolžina k·a⃗ je |k|·|a⃗| (v ravnini in prostoru).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#formula-skalar
besedilo: »$|k\vec a| = |k| \cdot |\vec a|$ (na pamet)« -/
theorem formula_skalar (k : ℝ) (a : R3) (b : R2) : ‖k • a‖ = |k| * ‖a‖ ∧ ‖k • b‖ = |k| * ‖b‖ :=
  ⟨by rw [norm_smul, Real.norm_eq_abs], by rw [norm_smul, Real.norm_eq_abs]⟩

/-- Ponovitev: za a⃗ ≠ 0⃗ ležijo 0, a⃗, b⃗ na isti premici natanko tedaj, ko je b⃗ = k·a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#formula-kolinearna
besedilo: »kolinearna: $\vec b = k\vec a$ (na pamet)« -/
theorem formula_kolinearna (a b : R3) (ha : a ≠ 0) : Collinear ℝ ({0, a, b} : Set R3) ↔ ∃ k : ℝ, b = k • a := by
  rw [collinear_iff_of_mem (Set.mem_insert 0 _)]
  constructor
  · rintro ⟨v, hv⟩
    obtain ⟨r, hr⟩ := hv a (by simp)
    obtain ⟨s, hs⟩ := hv b (by simp)
    rw [vadd_eq_add, add_zero] at hr hs
    have h0 : r ≠ 0 := by rintro rfl; exact ha (by rw [hr, zero_smul])
    exact ⟨s / r, by rw [hr, hs, smul_smul, div_mul_cancel₀ _ h0]⟩
  · rintro ⟨k, rfl⟩
    refine ⟨a, fun p hp => ?_⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    rcases hp with rfl | rfl | rfl
    · exact ⟨0, by simp⟩
    · exact ⟨1, by simp⟩
    · exact ⟨k, by simp⟩
example := formula_kolinearna (!₂[2, -2, -3]) (!₂[-6, 6, 9]) (nenic3 (Or.inl (by norm_num)))

/-- Ponovitev: |a⃗ + b⃗| ≠ |a⃗| + |b⃗| velja natanko tedaj, ko vektorja nista enako usmerjena; npr. za (12, 5) in (3, 4).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pazi-dolzine
besedilo: »$|\vec a + \vec b| \ne |\vec a| + |\vec b|$: najprej seštej komponente, nato računaj dolžino.« -/
theorem pazi_dolzine : (∀ a b : R2, ‖a + b‖ ≠ ‖a‖ + ‖b‖ ↔ ¬ SameRay ℝ a b) ∧
    ‖(!₂[12, 5] : R2) + !₂[3, 4]‖ ≠ ‖(!₂[12, 5] : R2)‖ + ‖(!₂[3, 4] : R2)‖ :=
  ⟨fun _ _ => not_congr sameRay_iff_norm_add.symm, podaji_dolzine.2.2.2.2.2.2.2.2.ne⟩

/-- Ponovitev: prva komponenta 3·(2, −3, 1) − (−1, 4, 0) je 6 − (−1) = 7, ne 5.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pazi-oklepaj
besedilo: »Negativne komponente piši v oklepaju: $6 - (-1) = 7$, ne $5$.« -/
theorem pazi_oklepaj : ((3:ℝ) • (!₂[2, -3, 1] : R3) - !₂[-1, 4, 0] : R3) 0 = 6 - (-1) ∧ (6:ℝ) - (-1) = 7 ∧ (6:ℝ) - (-1) ≠ 5 := by
  refine ⟨by rw [produkt3, razlika3]; norm_num, by norm_num, by norm_num⟩

/-! ## Za maturo -/

/-- Naloga 1: a⃗ = (2, p, −3) in b⃗ = (q, 6, 9) sta kolinearna (b⃗ = k a⃗) natanko pri p = −2, q = −6; koraki:
q = 2k, 6 = kp, 9 = −3k, k = 9/(−3) = −3, q = 2·(−3) = −6, 6 = −3p ⇒ p = −2; b⃗ = (−6, 6, 9) = −3a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga1
besedilo: »Vektor $\vec a$ ni ničelen in vektorja sta kolinearna, zato je $\vec b = k\vec a$ za neko število $k$. Po komponentah: $q = 2k$, $6 = kp$ in $9 = -3k$. 2. Iz tretje komponente: $k = \frac{9}{-3} = -3$. 3. Potem je $q = 2 \cdot (-3) = -6$, iz $6 = -3p$ pa sledi $p = -2$. 4. Preizkus: $\vec a = (2, -2, -3)$ in $\vec b = (-6, 6, 9) = -3\vec a$.« -/
theorem naloga1 (p q : ℝ) :
    ((∃ k : ℝ, (!₂[q, 6, 9] : R3) = k • !₂[2, p, -3]) ↔ p = -2 ∧ q = -6) ∧
    (∀ k : ℝ, (9 = -3 * k ↔ k = -3)) ∧ (9:ℝ) / (-3) = -3 ∧ 2 * (-3:ℝ) = -6 ∧ (6 = -3 * p ↔ p = -2) ∧
    (!₂[-6, 6, 9] : R3) = (-3:ℝ) • !₂[2, -2, -3] := by
  refine ⟨?_, fun k => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num,
    ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by rw [produkt3]; norm_num⟩
  constructor
  · rintro ⟨k, h⟩
    rw [produkt3] at h
    have h0 := congrArg (fun v : R3 => v 0) h
    have h1 := congrArg (fun v : R3 => v 1) h
    have h2 := congrArg (fun v : R3 => v 2) h
    simp at h0 h1 h2
    have hk : k = -3 := by linarith
    subst hk
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; exact ⟨-3, by rw [produkt3]; norm_num⟩

/-- Naloga 1, korak 1: a⃗ = (2, p, −3) ni ničelen, zato sta a⃗ in b⃗ = (q, 6, 9) kolinearna natanko tedaj, ko je b⃗ = k·a⃗, to je
q = 2k, 6 = kp in 9 = −3k za neki k.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga1-sistem
besedilo: »Vektor $\vec a$ ni ničelen in vektorja sta kolinearna, zato je $\vec b = k\vec a$ za neko število $k$. Po komponentah: $q = 2k$, $6 = kp$ in $9 = -3k$.« -/
theorem naloga1_sistem (p q : ℝ) : (!₂[2, p, -3] : R3) ≠ 0 ∧
    (¬ LinearIndependent ℝ ![(!₂[2, p, -3] : R3), !₂[q, 6, 9]] ↔ ∃ k : ℝ, (!₂[q, 6, 9] : R3) = k • !₂[2, p, -3]) ∧
    ∀ k : ℝ, (!₂[q, 6, 9] : R3) = k • !₂[2, p, -3] ↔ q = 2 * k ∧ 6 = k * p ∧ 9 = -3 * k := by
  have h : (!₂[2, p, -3] : R3) ≠ 0 := nenic3 (Or.inl (by norm_num))
  refine ⟨h, kolinearna _ _ h, fun k => ?_⟩
  rw [produkt3, e3_iff, mul_comm k 2, mul_comm k (-3)]

/-- Naloga 1, korak 2: 9 = −3k velja natanko pri k = 9/(−3) = −3.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga1-k
besedilo: »Iz tretje komponente: $k = \frac{9}{-3} = -3$.« -/
theorem naloga1_k (k : ℝ) : (9 = -3 * k ↔ k = 9 / (-3)) ∧ (9:ℝ) / (-3) = -3 :=
  ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Naloga 1, korak 3: pri k = −3 je q = 2·(−3) = −6 in iz 6 = −3p sledi p = −2.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga1-pq
besedilo: »Potem je $q = 2 \cdot (-3) = -6$, iz $6 = -3p$ pa sledi $p = -2$.« -/
theorem naloga1_pq (p q : ℝ) : ((!₂[q, 6, 9] : R3) = (-3:ℝ) • !₂[2, p, -3] ↔ q = 2 * (-3) ∧ 6 = -3 * p) ∧
    2 * (-3:ℝ) = -6 ∧ (6 = -3 * p ↔ p = -2) := by
  refine ⟨?_, by norm_num, (naloga1 p q).2.2.2.2.1⟩
  rw [(naloga1_sistem p q).2.2]
  exact ⟨fun ⟨h1, h2, _⟩ => ⟨h1, h2⟩, fun ⟨h1, h2⟩ => ⟨h1, h2, by norm_num⟩⟩

/-- Naloga 1, korak 4: za p = −2, q = −6 je −3·a⃗ = (−3·2, −3·(−2), −3·(−3)) = (−6, 6, 9) = b⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga1-preizkus
besedilo: »Preizkus: $\vec a = (2, -2, -3)$ in $\vec b = (-6, 6, 9) = -3\vec a$.« -/
theorem naloga1_preizkus : (-3:ℝ) • (!₂[2, -2, -3] : R3) = !₂[-3 * 2, -3 * (-2), -3 * (-3)] ∧
    (!₂[-6, 6, 9] : R3) = (-3:ℝ) • !₂[2, -2, -3] := ⟨produkt3 _ _ _ _, (naloga1 0 0).2.2.2.2.2⟩

/-- Naloga 1, odgovor: vektorja (2, p, −3) in (q, 6, 9) sta kolinearna (linearno odvisna) natanko pri p = −2, q = −6.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga1-odgovor
besedilo: »Odgovor: $p = -2$, $q = -6$.« -/
theorem naloga1_odgovor (p q : ℝ) :
    ¬ LinearIndependent ℝ ![(!₂[2, p, -3] : R3), !₂[q, 6, 9]] ↔ p = -2 ∧ q = -6 := by
  rw [(naloga1_sistem p q).2.1, (naloga1 p q).1]

/-- Naloga 2 a), b): AB⃗ = (3 − 1, 2 − 0, 3 − 2) = (2, 2, 1), BC⃗ = (1 − 3, 3 − 2, 5 − 3) = (−2, 1, 2); ABCD je
paralelogram (AD⃗ = BC⃗) natanko za D = A + BC⃗ = (1 − 2, 0 + 1, 2 + 2) = (−1, 1, 4); preizkus DC⃗ = (2, 2, 1) = AB⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2ab
besedilo: »$\overrightarrow{AB} = (3 - 1,\ 2 - 0,\ 3 - 2) = (2, 2, 1)$ in $\overrightarrow{BC} = (1 - 3,\ 3 - 2,\ 5 - 3) = (-2, 1, 2)$. 2. b) V paralelogramu $ABCD$ je $\overrightarrow{AD} = \overrightarrow{BC}$. Krajevni vektor točke $D$ (vektor od izhodišča $O$ do $D$) je zato $\overrightarrow{OD} = \overrightarrow{OA} + \overrightarrow{BC} = (1 - 2,\ 0 + 1,\ 2 + 2) = (-1, 1, 4)$. 3. b) Preizkus: $\overrightarrow{DC} = (1 + 1,\ 3 - 1,\ 5 - 4) = (2, 2, 1)$, kar je enako $\overrightarrow{AB}$.« -/
theorem naloga2ab (D : R3) :
    (!₂[3, 2, 3] : R3) - !₂[1, 0, 2] = !₂[2, 2, 1] ∧ (!₂[1, 3, 5] : R3) - !₂[3, 2, 3] = !₂[-2, 1, 2] ∧
    (D - !₂[1, 0, 2] = (!₂[1, 3, 5] : R3) - !₂[3, 2, 3] ↔ D = !₂[1 - 2, 0 + 1, 2 + 2]) ∧
    (!₂[1 - 2, 0 + 1, 2 + 2] : R3) = !₂[-1, 1, 4] ∧ (!₂[1, 3, 5] : R3) - !₂[-1, 1, 4] = !₂[2, 2, 1] := by
  refine ⟨by rw [razlika3]; norm_num, by rw [razlika3]; norm_num, ?_, by norm_num, by rw [razlika3]; norm_num⟩
  rw [sub_eq_iff_eq_add, razlika3, vsota3]; norm_num

/-- Naloga 2 a): AB⃗ = (3 − 1, 2 − 0, 3 − 2) = (2, 2, 1) in BC⃗ = (1 − 3, 3 − 2, 5 − 3) = (−2, 1, 2).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2a
besedilo: »a) $\overrightarrow{AB} = (3 - 1,\ 2 - 0,\ 3 - 2) = (2, 2, 1)$ in $\overrightarrow{BC} = (1 - 3,\ 3 - 2,\ 5 - 3) = (-2, 1, 2)$.« -/
theorem naloga2a : (!₂[3, 2, 3] : R3) - !₂[1, 0, 2] = !₂[3 - 1, 2 - 0, 3 - 2] ∧
    (!₂[3 - 1, 2 - 0, 3 - 2] : R3) = !₂[2, 2, 1] ∧ (!₂[1, 3, 5] : R3) - !₂[3, 2, 3] = !₂[1 - 3, 3 - 2, 5 - 3] ∧
    (!₂[1 - 3, 3 - 2, 5 - 3] : R3) = !₂[-2, 1, 2] := ⟨razlika3 _ _ _ _ _ _, by norm_num, razlika3 _ _ _ _ _ _, by norm_num⟩

/-- Naloga 2 b): v paralelogramu ABCD (DC⃗ = AB⃗) je AD⃗ = BC⃗ in zato OD⃗ = OA⃗ + BC⃗ = (1 − 2, 0 + 1, 2 + 2) = (−1, 1, 4).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2b
besedilo: »b) V paralelogramu $ABCD$ je $\overrightarrow{AD} = \overrightarrow{BC}$. Krajevni vektor točke $D$ (vektor od izhodišča $O$ do $D$) je zato $\overrightarrow{OD} = \overrightarrow{OA} + \overrightarrow{BC} = (1 - 2,\ 0 + 1,\ 2 + 2) = (-1, 1, 4)$.« -/
theorem naloga2b : (∀ A B C D : R3, C - D = B - A ↔ D - A = C - B) ∧
    (∀ D : R3, D - !₂[1, 0, 2] = !₂[1, 3, 5] - !₂[3, 2, 3] ↔ D = !₂[1, 0, 2] + (!₂[1, 3, 5] - !₂[3, 2, 3])) ∧
    (!₂[1, 0, 2] : R3) + (!₂[1, 3, 5] - !₂[3, 2, 3]) = !₂[1 - 2, 0 + 1, 2 + 2] ∧
    (!₂[1 - 2, 0 + 1, 2 + 2] : R3) = !₂[-1, 1, 4] := by
  refine ⟨fun A B C D => ?_, fun D => sub_eq_iff_eq_add', by rw [razlika3, vsota3]; norm_num, by norm_num⟩
  rw [sub_eq_sub_iff_add_eq_add, sub_eq_sub_iff_add_eq_add]
  exact ⟨fun h => by rw [add_comm D B, ← h.symm, add_comm], fun h => by rw [add_comm B D, h]⟩

/-- Naloga 2 b), preizkus: za D(−1, 1, 4) je DC⃗ = (1 + 1, 3 − 1, 5 − 4) = (2, 2, 1) = AB⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2b-preizkus
besedilo: »b) Preizkus: $\overrightarrow{DC} = (1 + 1,\ 3 - 1,\ 5 - 4) = (2, 2, 1)$, kar je enako $\overrightarrow{AB}$.« -/
theorem naloga2b_preizkus : (!₂[1, 3, 5] : R3) - !₂[-1, 1, 4] = !₂[1 + 1, 3 - 1, 5 - 4] ∧
    (!₂[1 + 1, 3 - 1, 5 - 4] : R3) = !₂[2, 2, 1] ∧
    (!₂[1, 3, 5] : R3) - !₂[-1, 1, 4] = !₂[3, 2, 3] - !₂[1, 0, 2] := by
  refine ⟨by rw [razlika3]; norm_num, by norm_num, by rw [razlika3, razlika3]; norm_num⟩

/-- Naloga 2 c): |AB⃗| = √(2² + 2² + 1²) = √9 = 3, |BC⃗| = √((−2)² + 1² + 2²) = 3, AC⃗ = (0, 3, 3),
|AC⃗| = √18 = 3√2; 9 + 9 = 18 = |AC⃗|²; vse štiri stranice merijo 3 (|CD⃗| = |DA⃗| = 3) in
AB⃗·BC⃗ = −4 + 2 + 2 = 0 (pravi kot pri B), zato je ABCD kvadrat.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2c
besedilo: »$|\overrightarrow{AB}| = \sqrt{2^2 + 2^2 + 1^2} = \sqrt{9} = 3$ in $|\overrightarrow{BC}| = \sqrt{(-2)^2 + 1^2 + 2^2} = \sqrt{9} = 3$. 5. c) $\overrightarrow{AC} = (1 - 1,\ 3 - 0,\ 5 - 2) = (0, 3, 3)$, zato je $|\overrightarrow{AC}| = \sqrt{0 + 9 + 9} = \sqrt{18} = 3\sqrt{2}$. 6. c) Nasprotni stranici paralelograma sta enako dolgi, sosednji stranici $AB$ in $BC$ pa sta tudi enako dolgi, zato vse štiri stranice merijo $3$ in je $ABCD$ romb. Ker je $|\overrightarrow{AB}|^2 + |\overrightarrow{BC}|^2 = 9 + 9 = 18 = |\overrightarrow{AC}|^2$, je po obratu Pitagorovega izreka kot pri oglišču $B$ pravi. Romb s pravim kotom je kvadrat. (Pravi kot pri $B$ pokaže tudi skalarni produkt $\overrightarrow{AB} \cdot \overrightarrow{BC} = -4 + 2 + 2 = 0$.)« -/
theorem naloga2c :
    ‖(!₂[2, 2, 1] : R3)‖ = 3 ∧ ‖(!₂[-2, 1, 2] : R3)‖ = 3 ∧
    (!₂[1, 3, 5] : R3) - !₂[1, 0, 2] = !₂[0, 3, 3] ∧ ‖(!₂[0, 3, 3] : R3)‖ = 3 * √2 ∧
    (3:ℝ) ^ 2 + 3 ^ 2 = 18 ∧ (3 * √2) ^ 2 = 18 ∧
    ‖(!₂[-1, 1, 4] : R3) - !₂[1, 3, 5]‖ = 3 ∧ ‖(!₂[1, 0, 2] : R3) - !₂[-1, 1, 4]‖ = 3 ∧
    inner ℝ (!₂[2, 2, 1] : R3) !₂[-2, 1, 2] = 0 ∧ 2 * (-2:ℝ) + 2 * 1 + 1 * 2 = 0 := by
  have h3 : ∀ a b c : ℝ, a ^ 2 + b ^ 2 + c ^ 2 = 9 → ‖(!₂[a, b, c] : R3)‖ = 3 := fun a b c h => by
    rw [dolzina3, h, show (9:ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have s2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨h3 _ _ _ (by norm_num), h3 _ _ _ (by norm_num), by rw [razlika3]; norm_num, ?_, by norm_num,
    by rw [mul_pow, s2]; norm_num, by rw [razlika3]; exact h3 _ _ _ (by norm_num),
    by rw [razlika3]; exact h3 _ _ _ (by norm_num), ?_, by norm_num⟩
  · rw [dolzina3, show (0:ℝ) ^ 2 + 3 ^ 2 + 3 ^ 2 = 3 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num),
      Real.sqrt_sq (by norm_num)]
  · simp [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_three]; norm_num

/-- Naloga 2 c), diagonala: AC⃗ = (1 − 1, 3 − 0, 5 − 2) = (0, 3, 3), |AC⃗| = √(0 + 9 + 9) = √18 = 3√2.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2c-diagonala
besedilo: »c) $\overrightarrow{AC} = (1 - 1,\ 3 - 0,\ 5 - 2) = (0, 3, 3)$, zato je $|\overrightarrow{AC}| = \sqrt{0 + 9 + 9} = \sqrt{18} = 3\sqrt{2}$.« -/
theorem naloga2c_diagonala : (!₂[1, 3, 5] : R3) - !₂[1, 0, 2] = !₂[1 - 1, 3 - 0, 5 - 2] ∧
    (!₂[1 - 1, 3 - 0, 5 - 2] : R3) = !₂[0, 3, 3] ∧ ‖(!₂[1, 3, 5] : R3) - !₂[1, 0, 2]‖ = √(0 + 9 + 9) ∧
    √((0:ℝ) + 9 + 9) = √18 ∧ √18 = 3 * √2 := by
  obtain ⟨-, -, h1, h2, -⟩ := naloga2c
  refine ⟨razlika3 _ _ _ _ _ _, by norm_num, by rw [h1, dolzina3]; norm_num, by norm_num, ?_⟩
  rw [← h2, dolzina3]; norm_num

/-- Naloga 2 c): po obratu Pitagorovega izreka (|AB|² + |BC|² = 9 + 9 = 18 = |AC|²) je kot pri B pravi,
∠ABC = π/2.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2c-pravi-kot
besedilo: »Ker je $|\overrightarrow{AB}|^2 + |\overrightarrow{BC}|^2 = 9 + 9 = 18 = |\overrightarrow{AC}|^2$, je po obratu Pitagorovega izreka kot pri oglišču $B$ pravi.« -/
theorem naloga2c_pravi_kot :
    EuclideanGeometry.angle (!₂[1, 0, 2] : R3) !₂[3, 2, 3] !₂[1, 3, 5] = π / 2 := by
  rw [← EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two]
  simp only [dist_eq_norm, razlika3, dolzina3]
  have e : ∀ c : ℝ, 0 ≤ c → √c * √c = c := fun c hc => Real.mul_self_sqrt hc
  rw [e _ (by norm_num), e _ (by norm_num), e _ (by norm_num)]; norm_num

/-- Naloga 2 d): AE⃗ = (3 − 1, 5 − 0, 6 − 2) = (2, 5, 4); k AB⃗ + m BC⃗ = AE⃗ ↔ (2k − 2m = 2 ∧ 2k + m = 5 ∧
k + 2m = 4) ↔ k = 2 ∧ m = 1 (3m = 3; tretja enačba 2 + 2·1 = 4 drži); E = A + 2AB⃗ + 1·AD⃗ leži v ravnini
paralelograma.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2d
besedilo: »$\overrightarrow{AE} = (3 - 1,\ 5 - 0,\ 6 - 2) = (2, 5, 4)$. Iščemo števili $k$ in $m$, da je $k\overrightarrow{AB} + m\overrightarrow{BC} = \overrightarrow{AE}$. Po komponentah: $2k - 2m = 2$, $2k + m = 5$ in $k + 2m = 4$. 8. d) Prvo enačbo odštejemo od druge: $3m = 3$, torej $m = 1$ in $k = 2$. Tudi tretja enačba drži: $2 + 2 \cdot 1 = 4$. Zato je $\overrightarrow{AE} = 2\overrightarrow{AB} + \overrightarrow{BC}$. 9. d) Vektor $\overrightarrow{AE}$ je linearna kombinacija vektorjev $\overrightarrow{AB}$ in $\overrightarrow{AD} = \overrightarrow{BC}$, zato so ti trije vektorji koplanarni. Točka $E$ torej leži v ravnini skozi $A$, ki jo določata stranici $AB$ in $AD$, to je v ravnini paralelograma.« -/
theorem naloga2d (k m : ℝ) :
    (!₂[3, 5, 6] : R3) - !₂[1, 0, 2] = !₂[2, 5, 4] ∧
    (k • (!₂[2, 2, 1] : R3) + m • !₂[-2, 1, 2] = !₂[2, 5, 4] ↔
      (2 * k - 2 * m = 2 ∧ 2 * k + m = 5 ∧ k + 2 * m = 4)) ∧
    ((2 * k - 2 * m = 2 ∧ 2 * k + m = 5 ∧ k + 2 * m = 4) ↔ k = 2 ∧ m = 1) ∧
    (2:ℝ) + 2 * 1 = 4 ∧ 2 * (2:ℝ) - 2 * 1 = 2 ∧ 2 * (2:ℝ) + 1 = 5 ∧
    (!₂[3, 5, 6] : R3) = !₂[1, 0, 2] + (2:ℝ) • (!₂[3, 2, 3] - !₂[1, 0, 2]) + (1:ℝ) • (!₂[-1, 1, 4] - !₂[1, 0, 2]) := by
  refine ⟨by rw [razlika3]; norm_num, ?_, ⟨fun ⟨h0, h1, _⟩ => ⟨by linarith, by linarith⟩,
    fun ⟨h0, h1⟩ => by subst h0 h1; norm_num⟩, by norm_num, by norm_num, by norm_num, ?_⟩
  · rw [produkt3, produkt3, vsota3]
    constructor
    · intro h
      have h0 := congrArg (fun v : R3 => v 0) h
      have h1 := congrArg (fun v : R3 => v 1) h
      have h2 := congrArg (fun v : R3 => v 2) h
      simp at h0 h1 h2
      exact ⟨by linarith, by linarith, by linarith⟩
    · rintro ⟨h0, h1, h2⟩; ext i; fin_cases i <;> simp <;> linarith
  · rw [razlika3, razlika3, produkt3, produkt3, vsota3, vsota3]; norm_num

/-- Naloga 2 d), korak 7: AE⃗ = (3 − 1, 5 − 0, 6 − 2) = (2, 5, 4); k·AB⃗ + m·BC⃗ = AE⃗ pomeni natanko 2k − 2m = 2, 2k + m = 5 in
k + 2m = 4.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2d-sistem
besedilo: »d) $\overrightarrow{AE} = (3 - 1,\ 5 - 0,\ 6 - 2) = (2, 5, 4)$. Iščemo števili $k$ in $m$, da je $k\overrightarrow{AB} + m\overrightarrow{BC} = \overrightarrow{AE}$. Po komponentah: $2k - 2m = 2$, $2k + m = 5$ in $k + 2m = 4$.« -/
theorem naloga2d_sistem (k m : ℝ) : (!₂[3, 5, 6] : R3) - !₂[1, 0, 2] = !₂[3 - 1, 5 - 0, 6 - 2] ∧
    (!₂[3 - 1, 5 - 0, 6 - 2] : R3) = !₂[2, 5, 4] ∧
    (k • ((!₂[3, 2, 3] : R3) - !₂[1, 0, 2]) + m • (!₂[1, 3, 5] - !₂[3, 2, 3]) = !₂[3, 5, 6] - !₂[1, 0, 2] ↔
      2 * k - 2 * m = 2 ∧ 2 * k + m = 5 ∧ k + 2 * m = 4) := by
  refine ⟨razlika3 _ _ _ _ _ _, by norm_num, ?_⟩
  rw [naloga2a.1, naloga2a.2.1, naloga2a.2.2.1, naloga2a.2.2.2, (naloga2d k m).1]; exact (naloga2d k m).2.1

/-- Naloga 2 d), korak 8: razlika druge in prve enačbe je 3m = 3, zato m = 1 in k = 2; tretja drži, 2 + 2·1 = 4; AE⃗ = 2AB⃗ + BC⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2d-resitev
besedilo: »d) Prvo enačbo odštejemo od druge: $3m = 3$, torej $m = 1$ in $k = 2$. Tudi tretja enačba drži: $2 + 2 \cdot 1 = 4$. Zato je $\overrightarrow{AE} = 2\overrightarrow{AB} + \overrightarrow{BC}$.« -/
theorem naloga2d_resitev : (∀ k m : ℝ, (2 * k + m) - (2 * k - 2 * m) = 3 * m) ∧
    (∀ k m : ℝ, 2 * k - 2 * m = 2 ∧ 2 * k + m = 5 ↔ 3 * m = 5 - 2 ∧ 2 * k + m = 5) ∧
    (∀ k m : ℝ, 2 * k - 2 * m = 2 ∧ 2 * k + m = 5 ↔ m = 1 ∧ k = 2) ∧ (2:ℝ) + 2 * 1 = 4 ∧
    (!₂[3, 5, 6] : R3) - !₂[1, 0, 2] = (2:ℝ) • (!₂[3, 2, 3] - !₂[1, 0, 2]) + (!₂[1, 3, 5] - !₂[3, 2, 3]) := by
  refine ⟨fun k m => by ring, fun k m => ⟨fun ⟨h0, h1⟩ => ⟨by linarith, h1⟩, fun ⟨h0, h1⟩ => ⟨by linarith, h1⟩⟩,
    fun k m => ⟨fun ⟨h0, h1⟩ => ⟨by linarith, by linarith⟩, fun ⟨h0, h1⟩ => by subst h0 h1; norm_num⟩, by norm_num, ?_⟩
  have := ((naloga2d_sistem 2 1).2.2.2 (by norm_num)).symm
  rwa [one_smul] at this

/-- Naloga 2 d), korak 9: AE⃗ je kombinacija AB⃗ in AD⃗ = BC⃗, zato so AB⃗, AD⃗, AE⃗ koplanarni (linearno odvisni); točka E leži v
ravnini skozi A, B in D.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2d-ravnina
besedilo: »d) Vektor $\overrightarrow{AE}$ je linearna kombinacija vektorjev $\overrightarrow{AB}$ in $\overrightarrow{AD} = \overrightarrow{BC}$, zato so ti trije vektorji koplanarni. Točka $E$ torej leži v ravnini skozi $A$, ki jo določata stranici $AB$ in $AD$, to je v ravnini paralelograma.« -/
theorem naloga2d_ravnina : (!₂[-1, 1, 4] : R3) - !₂[1, 0, 2] = !₂[1, 3, 5] - !₂[3, 2, 3] ∧
    (∃ k m : ℝ, (!₂[3, 5, 6] : R3) - !₂[1, 0, 2] = k • (!₂[3, 2, 3] - !₂[1, 0, 2]) + m • (!₂[-1, 1, 4] - !₂[1, 0, 2])) ∧
    ¬ LinearIndependent ℝ ![(!₂[3, 2, 3] : R3) - !₂[1, 0, 2], !₂[-1, 1, 4] - !₂[1, 0, 2], !₂[3, 5, 6] - !₂[1, 0, 2]] ∧
    (!₂[3, 5, 6] : R3) ∈ affineSpan ℝ ({!₂[1, 0, 2], !₂[3, 2, 3], !₂[-1, 1, 4]} : Set R3) := by
  have hD : (!₂[-1, 1, 4] : R3) - !₂[1, 0, 2] = !₂[1, 3, 5] - !₂[3, 2, 3] := by
    rw [razlika3, razlika3]; norm_num
  have hE : (!₂[3, 5, 6] : R3) - !₂[1, 0, 2] =
      (2:ℝ) • (!₂[3, 2, 3] - !₂[1, 0, 2]) + (1:ℝ) • (!₂[-1, 1, 4] - !₂[1, 0, 2]) := by
    rw [hD, one_smul]; exact naloga2d_resitev.2.2.2.2
  refine ⟨hD, ⟨2, 1, hE⟩, ?_, ?_⟩
  · rw [Fintype.not_linearIndependent_iff]
    refine ⟨![2, 1, -1], ?_, 2, by simp⟩
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    rw [hE]; module
  · have m1 := AffineSubspace.smul_vsub_vadd_mem (affineSpan ℝ ({!₂[1, 0, 2], !₂[3, 2, 3], !₂[-1, 1, 4]} : Set R3)) (1:ℝ)
      (mem_affineSpan ℝ (show (!₂[-1, 1, 4] : R3) ∈ _ by simp)) (mem_affineSpan ℝ (show (!₂[1, 0, 2] : R3) ∈ _ by simp))
      (mem_affineSpan ℝ (show (!₂[1, 0, 2] : R3) ∈ _ by simp))
    have m2 := AffineSubspace.smul_vsub_vadd_mem _ (2:ℝ) (mem_affineSpan ℝ (show (!₂[3, 2, 3] : R3) ∈
      ({!₂[1, 0, 2], !₂[3, 2, 3], !₂[-1, 1, 4]} : Set R3) by simp)) (mem_affineSpan ℝ
      (show (!₂[1, 0, 2] : R3) ∈ _ by simp)) m1
    simp only [vsub_eq_sub, vadd_eq_add] at m2
    rwa [← add_assoc, ← hE, sub_add_cancel] at m2

/-- Naloga 2, odgovor: a) AB⃗ in BC⃗; b) D(−1, 1, 4); c) stranice merijo 3, |AC⃗| = 3√2, kot pri B je pravi (kvadrat); d)
AE⃗ = 2AB⃗ + BC⃗ in E leži v ravnini paralelograma.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#naloga2-odgovor
besedilo: »Odgovor: a) $\overrightarrow{AB} = (2, 2, 1)$, $\overrightarrow{BC} = (-2, 1, 2)$; b) $D(-1, 1, 4)$; c) $|\overrightarrow{AB}| = |\overrightarrow{BC}| = 3$, $|\overrightarrow{AC}| = 3\sqrt{2}$, $ABCD$ je kvadrat (vse stranice merijo $3$, kot pri $B$ je pravi); d) $\overrightarrow{AE} = 2\overrightarrow{AB} + \overrightarrow{BC}$, točka $E$ leži v ravnini paralelograma.« -/
theorem naloga2_odgovor : (!₂[3, 2, 3] : R3) - !₂[1, 0, 2] = !₂[2, 2, 1] ∧ (!₂[1, 3, 5] : R3) - !₂[3, 2, 3] = !₂[-2, 1, 2] ∧
    (∀ D : R3, !₂[1, 3, 5] - D = !₂[3, 2, 3] - !₂[1, 0, 2] ↔ D = !₂[-1, 1, 4]) ∧
    ‖(!₂[3, 2, 3] : R3) - !₂[1, 0, 2]‖ = 3 ∧ ‖(!₂[1, 3, 5] : R3) - !₂[3, 2, 3]‖ = 3 ∧
    ‖(!₂[-1, 1, 4] : R3) - !₂[1, 3, 5]‖ = 3 ∧ ‖(!₂[1, 0, 2] : R3) - !₂[-1, 1, 4]‖ = 3 ∧
    ‖(!₂[1, 3, 5] : R3) - !₂[1, 0, 2]‖ = 3 * √2 ∧
    EuclideanGeometry.angle (!₂[1, 0, 2] : R3) !₂[3, 2, 3] !₂[1, 3, 5] = π / 2 ∧
    (!₂[3, 5, 6] : R3) - !₂[1, 0, 2] = (2:ℝ) • (!₂[3, 2, 3] - !₂[1, 0, 2]) + (!₂[1, 3, 5] - !₂[3, 2, 3]) ∧
    (!₂[3, 5, 6] : R3) ∈ affineSpan ℝ ({!₂[1, 0, 2], !₂[3, 2, 3], !₂[-1, 1, 4]} : Set R3) := by
  obtain ⟨n1, n2, h1, h2, -, -, h7, h8, -⟩ := naloga2c
  have a := naloga2a.1.trans naloga2a.2.1
  have b := naloga2a.2.2.1.trans naloga2a.2.2.2
  refine ⟨a, b, fun D => ?_, by rw [a, n1], by rw [b, n2], h7, h8, by rw [h1, h2], naloga2c_pravi_kot,
    naloga2d_resitev.2.2.2.2, naloga2d_ravnina.2.2.2⟩
  rw [naloga2b.1, naloga2b.2.1, naloga2b.2.2.1, naloga2b.2.2.2]

/-- Ustno vprašanje 2: po pravilu trikotnika AB⃗ + BC⃗ = AC⃗; v paralelogramu z ogliščem P in stranicama a⃗, b⃗ sta nasprotni stranici
isti vektor, zato ena pot ob robu da a⃗ + b⃗, druga b⃗ + a⃗, obe pa se končata v istem oglišču.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#ustno2
besedilo: »Po pravilu trikotnika drugi vektor vzporedno premaknemo, da začne v končni točki prvega; vsota je vektor od začetka prvega do konca drugega. Po pravilu paralelograma oba vektorja narišemo iz iste točke in ju dopolnimo do paralelograma; vsota je diagonala iz skupnega začetka. Nasprotni stranici paralelograma predstavljata isti vektor, zato po eni poti ob robu dobimo $\vec a + \vec b$, po drugi pa $\vec b + \vec a$. Obe poti se končata v istem oglišču, zato je $\vec a + \vec b = \vec b + \vec a$.« -/
theorem ustno2 : (∀ A B C : R3, (B - A) + (C - B) = C - A) ∧ ∀ P a b : R3,
    ((P + a) + b) - (P + a) = (P + b) - P ∧ ((P + b) + a) - (P + b) = (P + a) - P ∧ ((P + a) + b) - P = a + b ∧
    ((P + b) + a) - P = b + a ∧ (P + a) + b = (P + b) + a ∧ a + b = b + a := by
  refine ⟨fun A B C => by abel, fun P a b => ⟨by abel, by abel, by abel, by abel, by abel, add_comm a b⟩⟩

/-- Ustno vprašanje 3: (1, 1) in (1, −1) nista kolinearna (tvorita bazo); k(1, 1) + m(1, −1) = (5, 1) ↔
(k + m = 5 ∧ k − m = 1) ↔ k = 3 ∧ m = 2; preizkus 3·(1, 1) + 2·(1, −1) = (5, 1).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#ustno3
besedilo: »Bazo ravnine tvorita poljubna nekolinearna vektorja, na primer $\vec a = (1, 1)$ in $\vec b = (1, -1)$, saj noben ni večkratnik drugega. Vsak vektor ravnine lahko na en sam način zapišemo kot linearno kombinacijo $k\vec a + m\vec b$ baznih vektorjev. Za vektor $\vec c = (5, 1)$ iz $k\vec a + m\vec b = \vec c$ po komponentah dobimo sistem $k + m = 5$ in $k - m = 1$. Od tod je $k = 3$ in $m = 2$, torej $\vec c = 3\vec a + 2\vec b$, kar potrdi preizkus $3 \cdot (1, 1) + 2 \cdot (1, -1) = (5, 1)$.« -/
theorem ustno3 (k m : ℝ) :
    LinearIndependent ℝ ![(!₂[1, 1] : R2), !₂[1, -1]] ∧
    (k • (!₂[1, 1] : R2) + m • !₂[1, -1] = !₂[5, 1] ↔ (k + m = 5 ∧ k - m = 1)) ∧
    ((k + m = 5 ∧ k - m = 1) ↔ k = 3 ∧ m = 2) := by
  refine ⟨?_, ?_, ⟨fun ⟨h0, h1⟩ => ⟨by linarith, by linarith⟩, fun ⟨h0, h1⟩ => by subst h0 h1; norm_num⟩⟩
  · rw [LinearIndependent.pair_iff]
    intro s t h
    have h0 := congrArg (fun v : R2 => v 0) h
    have h1 := congrArg (fun v : R2 => v 1) h
    simp at h0 h1
    constructor <;> linarith
  · rw [produkt2, produkt2, vsota2]
    constructor
    · intro h
      have h0 := congrArg (fun v : R2 => v 0) h
      have h1 := congrArg (fun v : R2 => v 1) h
      simp at h0 h1; constructor <;> linarith
    · rintro ⟨h0, h1⟩; ext i; fin_cases i <;> simp <;> linarith

/-- Drugače: 3a⃗ je trikrat ponovljeno navodilo a⃗ + a⃗ + a⃗; pri k = 1/2 je vsaka komponenta pol manjša in dve polovici dasta a⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#analogija-ponovitev
besedilo: »**Množenje s $k = 3$** pomeni, da navodilo ponoviš trikrat. Pri $k = \frac{1}{2}$ narediš le pol vsakega koraka.« -/
theorem analogija_ponovitev (a : R3) : (3:ℝ) • a = a + a + a ∧
    (1 / 2 : ℝ) • a = !₂[a 0 / 2, a 1 / 2, a 2 / 2] ∧ (1 / 2 : ℝ) • a + (1 / 2 : ℝ) • a = a := by
  refine ⟨by module, ?_, by module⟩
  ext i; fin_cases i <;> simp <;> ring

/-- Bolj natančno: seštevanje vektorjev je komutativno in asociativno (po komponentah iz pravil za realna števila).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pravilo-vsota
besedilo: »$\vec a + \vec b = \vec b + \vec a$ in $(\vec a + \vec b) + \vec c = \vec a + (\vec b + \vec c)$,« -/
theorem pravilo_vsota (a b c : R3) : a + b = b + a ∧ (a + b) + c = a + (b + c) :=
  ⟨by simp only [formula_vsota a b, formula_vsota b a, add_comm], add_assoc a b c⟩

/-- Bolj natančno: ničelni vektor ne spremeni vsote, −a⃗ je edini vektor, ki z a⃗ da 0⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pravilo-nicelni
besedilo: »$\vec a + \vec 0 = \vec a$ in $\vec a + (-\vec a) = \vec 0$,« -/
theorem pravilo_nicelni (a x : R3) : a + 0 = a ∧ a + (-a) = 0 ∧ (a + x = 0 ↔ x = -a) :=
  ⟨add_zero a, add_neg_cancel a, by rw [add_eq_zero_iff_neg_eq, eq_comm]⟩

/-- Bolj natančno: obe distributivnosti.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pravilo-distributivnost
besedilo: »$k(\vec a + \vec b) = k\vec a + k\vec b$ in $(k + m)\vec a = k\vec a + m\vec a$,« -/
theorem pravilo_distributivnost (a b : R3) (k m : ℝ) : k • (a + b) = k • a + k • b ∧ (k + m) • a = k • a + m • a :=
  ⟨smul_add k a b, add_smul k m a⟩

/-- Bolj natančno: zaporedno množenje s številoma in množenje z 1.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#pravilo-asociativnost
besedilo: »$k(m\vec a) = (km)\vec a$ in $1 \cdot \vec a = \vec a$.« -/
theorem pravilo_asociativnost (a : R3) (k m : ℝ) : k • (m • a) = (k * m) • a ∧ (1:ℝ) • a = a :=
  ⟨smul_smul k m a, one_smul ℝ a⟩

/-! ## Preveri se -/

/-- Preveri se 3, napačni odgovor: k·a⃗ (a⃗ ≠ 0⃗, k ≠ 0) je krajši od a⃗ natanko pri 0 < |k| < 1; pri |k| = 2, torej k = −2, je dvakrat
daljši.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz3-krajsi
besedilo: »Krajši postane pri $0 < |k| < 1$. Pri $|k| = 2$ je dvakrat daljši.« -/
theorem kviz3_krajsi (a : R3) (ha : a ≠ 0) (k : ℝ) (hk : k ≠ 0) :
    (‖k • a‖ < ‖a‖ ↔ 0 < |k| ∧ |k| < 1) ∧ (|k| = 2 → ‖k • a‖ = 2 * ‖a‖) ∧ |(-2:ℝ)| = 2 := by
  have hn : 0 < ‖a‖ := norm_pos_iff.2 ha
  rw [norm_smul, Real.norm_eq_abs]
  refine ⟨?_, fun h => by rw [h], by norm_num⟩
  rw [mul_lt_iff_lt_one_left hn]; exact ⟨fun h => ⟨abs_pos.2 hk, h⟩, fun h => h.2⟩
example := (kviz3_krajsi (!₂[1, 0, 0]) (nenic3 (Or.inl (by norm_num))) (-2) (by norm_num)).2.1 (by norm_num)

/-- Preveri se 3: |−2a⃗| = 2|a⃗|, minus pa obrne usmerjenost (−2a⃗ kaže kot −a⃗, za a⃗ ≠ 0⃗ ne kot a⃗).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz3-razlaga
besedilo: »$|-2\vec a| = 2|\vec a|$, predznak minus pa obrne usmerjenost.« -/
theorem kviz3_razlaga (a : R3) : ‖(-2:ℝ) • a‖ = 2 * ‖a‖ ∧ SameRay ℝ (-a) ((-2:ℝ) • a) ∧
    (a ≠ 0 → ¬ SameRay ℝ a ((-2:ℝ) • a)) := by
  refine ⟨by rw [norm_smul]; norm_num, (mnozenje_s_skalarjem (-2) a).2.2 (by norm_num), fun ha => ?_⟩
  exact (tabela_negativen (-2) (by norm_num) a ha).2.2
example := (kviz3_razlaga (!₂[1, 0, 0])).2.2 (nenic3 (Or.inl (by norm_num)))

/-- Preveri se 4: 3a⃗ = (6, −9, 3), 3a⃗ − b⃗ = (6 + 1, −9 − 4, 3 − 0) = (7, −13, 3); napačni (5, −5, 3) je 3a⃗ + b⃗.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz4
besedilo: »$3\vec a = (6, -9, 3)$, nato $3\vec a - \vec b = (6 + 1,\ -9 - 4,\ 3 - 0) = (7, -13, 3)$.« -/
theorem kviz4 :
    (3:ℝ) • (!₂[2, -3, 1] : R3) = !₂[6, -9, 3] ∧
    (3:ℝ) • (!₂[2, -3, 1] : R3) - !₂[-1, 4, 0] = !₂[6 + 1, -9 - 4, 3 - 0] ∧
    (!₂[6 + 1, -9 - 4, 3 - 0] : R3) = !₂[7, -13, 3] ∧
    (3:ℝ) • (!₂[2, -3, 1] : R3) + !₂[-1, 4, 0] = !₂[5, -5, 3] := by
  refine ⟨by rw [produkt3]; norm_num, by rw [produkt3, razlika3]; norm_num, by norm_num,
    by rw [produkt3, vsota3]; norm_num⟩

/-- Preveri se 4, napačni odgovor: prva komponenta 3a⃗ − b⃗ je 6 − (−1) = 7; 6 − 1 = 5 da napačni (5, −13, 3).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz4-prva
besedilo: »Pri prvi komponenti si izračunal $6 - 1$. Pravilno je $6 - (-1) = 7$.« -/
theorem kviz4_prva : ((3:ℝ) • (!₂[2, -3, 1] : R3) - !₂[-1, 4, 0] : R3) 0 = 6 - (-1) ∧ (6:ℝ) - (-1) = 7 ∧ (6:ℝ) - 1 = 5 ∧
    (3:ℝ) • (!₂[2, -3, 1] : R3) - !₂[-1, 4, 0] ≠ !₂[5, -13, 3] := by
  refine ⟨pazi_oklepaj.1, by norm_num, by norm_num, ?_⟩
  rw [kviz4.2.1, kviz4.2.2.1, Ne, e3_iff]; norm_num

/-- Preveri se 5: v⃗ = (2; 1,5), |v⃗| = √(2² + 1,5²) = √6,25 = 2,5 m/s (napačni 3,5 = 2 + 1,5, 0,5 = 2 − 1,5,
6,25 = |v⃗|²).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz5
besedilo: »$\vec v = (2;\ 1{,}5)\,\mathrm{m/s}$, zato je $|\vec v| = \sqrt{2^2 + 1{,}5^2} = \sqrt{6{,}25} = 2{,}5\,\mathrm{m/s}$.« -/
theorem kviz5 :
    ‖(!₂[2, 1.5] : R2)‖ = √6.25 ∧ √(6.25:ℝ) = 2.5 ∧ (2:ℝ) + 1.5 = 3.5 ∧ (2:ℝ) - 1.5 = 0.5 ∧
    (2.5:ℝ) ^ 2 = 6.25 := by
  refine ⟨by rw [dolzina2]; norm_num, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [show (6.25:ℝ) = 2.5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Preveri se 6: AB⃗ = (5, 3, 3) − (2, −1, 3) = (3, 4, 0), |AB⃗| = √(9 + 16 + 0) = 5; napačna 9,43 ≈ |r⃗_A + r⃗_B| =
√(7² + 2² + 6²) in 6,56 ≈ |r⃗_B| = √(5² + 3² + 3²).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz6
besedilo: »$\overrightarrow{AB} = \vec r_B - \vec r_A = (3, 4, 0)$, zato je $|\overrightarrow{AB}| = \sqrt{9 + 16 + 0} = 5$.« -/
theorem kviz6 :
    (!₂[5, 3, 3] : R3) - !₂[2, -1, 3] = !₂[3, 4, 0] ∧ ‖(!₂[3, 4, 0] : R3)‖ = 5 ∧
    (!₂[2, -1, 3] : R3) + !₂[5, 3, 3] = !₂[7, 2, 6] ∧ |‖(!₂[7, 2, 6] : R3)‖ - 9.43| < 0.005 ∧
    |‖(!₂[5, 3, 3] : R3)‖ - 6.56| < 0.005 := by
  refine ⟨by rw [razlika3]; norm_num, ?_, by rw [vsota3]; norm_num, ?_, ?_⟩ <;> rw [dolzina3]
  · rw [show (3:ℝ) ^ 2 + 4 ^ 2 + 0 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · have a : (9.425:ℝ) < √(7 ^ 2 + 2 ^ 2 + 6 ^ 2) := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
    have b : √((7:ℝ) ^ 2 + 2 ^ 2 + 6 ^ 2) < 9.435 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith
  · have a : (6.555:ℝ) < √(5 ^ 2 + 3 ^ 2 + 3 ^ 2) := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
    have b : √((5:ℝ) ^ 2 + 3 ^ 2 + 3 ^ 2) < 6.565 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith

/-- Preveri se 7: k(2, 1) + m(1, −1) = (8, 1) ↔ (2k + m = 8 ∧ k − m = 1) ↔ k = 3 ∧ m = 2 (3k = 9).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz7
besedilo: »Po komponentah: $2k + m = 8$ in $k - m = 1$. Seštejemo: $3k = 9$, torej $k = 3$ in $m = 2$. Preizkus: $3 \cdot (2, 1) + 2 \cdot (1, -1) = (8, 1)$.« -/
theorem kviz7 (k m : ℝ) :
    (k • (!₂[2, 1] : R2) + m • !₂[1, -1] = !₂[8, 1] ↔ (2 * k + m = 8 ∧ k - m = 1)) ∧
    ((2 * k + m = 8 ∧ k - m = 1) ↔ k = 3 ∧ m = 2) ∧ (3:ℝ) • (!₂[2, 1] : R2) + (2:ℝ) • !₂[1, -1] = !₂[8, 1] := by
  refine ⟨?_, ⟨fun ⟨h0, h1⟩ => ⟨by linarith, by linarith⟩, fun ⟨h0, h1⟩ => by subst h0 h1; norm_num⟩,
    by rw [produkt2, produkt2, vsota2]; norm_num⟩
  rw [produkt2, produkt2, vsota2]
  constructor
  · intro h
    have h0 := congrArg (fun v : R2 => v 0) h
    have h1 := congrArg (fun v : R2 => v 1) h
    simp at h0 h1; constructor <;> linarith
  · rintro ⟨h0, h1⟩; ext i; fin_cases i <;> simp <;> linarith

/-- Preveri se 7, napačna pot 2: iz 2k + m = 8 in k − m = 1 sledi 3k = 9, torej k = 3; 2 je m, koeficient pred b⃗, in ne k.
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#kviz7-zamenjava
besedilo: »To je $m$, koeficient pred $\vec b$. Iz $2k + m = 8$ in $k - m = 1$ sledi $3k = 9$.« -/
theorem kviz7_zamenjava (k m : ℝ) (h : (!₂[8, 1] : R2) = k • !₂[2, 1] + m • !₂[1, -1]) :
    (2 * k + m = 8 ∧ k - m = 1) ∧ 3 * k = 9 ∧ m = 2 ∧ k = 3 ∧ k ≠ 2 := by
  obtain ⟨h0, h1⟩ := (kviz7 k m).1.1 h.symm
  exact ⟨⟨h0, h1⟩, by linarith, by linarith, by linarith, fun h => by linarith⟩
example := kviz7_zamenjava 3 2 (kviz7 3 2).2.2.symm

/-- Blok RACUN: preostale vrstice `vrednost` in `resi` (√(2² + 2² + 1²) = 3, √((−2)² + 1² + 2²) = 3,
√(0² + 3² + 3²) = 3√2, 3·1 + 2·(−1) = 1, √(3² + 4² + 12²) = 13, √(50² + 50²) ≈ 70,7,
√(3² + 4² + 0²) = 5; sistema 2k − 2m = 2, 2k + m = 5 in k + m = 5, k − m = 1 sta v `naloga2d` in `ustno3`).
trditev: MAT-SS-3/vektorji-v-ravnini-in-prostoru#racun
besedilo: »$|\overrightarrow{AB}| = \sqrt{2^2 + 2^2 + 1^2} = \sqrt{9} = 3$ in $|\overrightarrow{BC}| = \sqrt{(-2)^2 + 1^2 + 2^2} = \sqrt{9} = 3$« -/
theorem racun :
    √((2:ℝ) ^ 2 + 2 ^ 2 + 1 ^ 2) = 3 ∧ √((-2:ℝ) ^ 2 + 1 ^ 2 + 2 ^ 2) = 3 ∧
    √((0:ℝ) ^ 2 + 3 ^ 2 + 3 ^ 2) = 3 * √2 ∧ 3 * (1:ℝ) + 2 * (-1) = 1 ∧ √((3:ℝ) ^ 2 + 4 ^ 2 + 12 ^ 2) = 13 ∧
    |√((50:ℝ) ^ 2 + 50 ^ 2) - 70.7| < 0.05 ∧ √((3:ℝ) ^ 2 + 4 ^ 2 + 0 ^ 2) = 5 ∧
    (∀ k m : ℝ, (2 * k - 2 * m = 2 ∧ 2 * k + m = 5) ↔ k = 2 ∧ m = 1) := by
  have a3 : (70.71:ℝ) < √(50 ^ 2 + 50 ^ 2) := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b3 : √((50:ℝ) ^ 2 + 50 ^ 2) < (70.72:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨?_, ?_, ?_, by norm_num, ?_, by rw [abs_lt]; constructor <;> linarith, ?_,
    fun k m => ⟨fun ⟨h0, h1⟩ => ⟨by linarith, by linarith⟩, fun ⟨h0, h1⟩ => by subst h0 h1; norm_num⟩⟩
  · rw [show (2:ℝ) ^ 2 + 2 ^ 2 + 1 ^ 2 = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (-2:ℝ) ^ 2 + 1 ^ 2 + 2 ^ 2 = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (0:ℝ) ^ 2 + 3 ^ 2 + 3 ^ 2 = 3 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num),
      Real.sqrt_sq (by norm_num)]
  · rw [show (3:ℝ) ^ 2 + 4 ^ 2 + 12 ^ 2 = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (3:ℝ) ^ 2 + 4 ^ 2 + 0 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
example :=
  have w : (!₂[1, 0] : R2) ≠ 0 ∧ inner ℝ (!₂[1, 0] : R2) (!₂[0, 1]) = 0 := by
    refine ⟨fun h => ?_, ?_⟩
    · have := congrArg (fun v : R2 => v 0) h; simp at this
    · simp [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_two]
  pravokotni_smeri (ha := w.1) (hab := w.2) (k := 1) (m := 0) (hF := rfl)
example :=
  have w : ‖(!₂[300, 0] : R2)‖ = 300 ∧ ‖(!₂[-150, 150 * √3] : R2)‖ = 300 ∧ (!₂[300, 0] : R2) + (!₂[-150, 150 * √3]) = (!₂[150, 150 * √3]) ∧ ‖(!₂[150, 150 * √3] : R2)‖ = 300 := by
    have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    refine ⟨?_, ?_, by rw [vsota2]; norm_num, ?_⟩ <;> rw [dolzina2]
    · rw [show (300:ℝ) ^ 2 + 0 ^ 2 = 300 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    · rw [show (-150:ℝ) ^ 2 + (150 * √3) ^ 2 = 300 ^ 2 by rw [mul_pow, h3]; norm_num, Real.sqrt_sq (by norm_num)]
    · rw [show (150:ℝ) ^ 2 + (150 * √3) ^ 2 = 300 ^ 2 by rw [mul_pow, h3]; norm_num, Real.sqrt_sq (by norm_num)]
  sani (h₁ := w.1) (h₂ := w.2.1) (hk := sani_kot_izpolnljivo)

end Evklid.Lekcije.MAT_SS_3.VektorjiVRavniniInProstoru
