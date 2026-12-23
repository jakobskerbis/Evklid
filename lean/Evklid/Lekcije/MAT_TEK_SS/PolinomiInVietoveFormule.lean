/-
vir: content/lessons/MAT-TEK-SS/polinomi-in-vietove-formule.md
sha256: 8454e064318c6e8cfb2cddbf2e87d7bf6fa9b7b1f491a6428b7b18de48c97b02
Model: »x₁, x₂ sta ničli polinoma ax² + bx + c« je `nicli2 a b c x₁ x₂`: ax² + bx + c = a(x − x₁)(x − x₂) za vse x
(ničli, šteti z večkratnostjo); pri a ≠ 0 to pomeni natanko, da je {x₁, x₂} množica rešitev (`nicli2_iff_resitvi`).
Enako `nicle3` za kubični polinom; tri različne ničle ga dajo (`nicle3_iz_resitev`). Vietovi formuli za kvadratni polinom in simetrični
izrazi so dokazani v poljubnem polju F, formule za kubični polinom v ℂ (pomožni izrek v polju karakteristike 0);
naloge, pri katerih ničel ne računamo, so nad ℂ. Splošne trditve o deljenju so za `Polynomial ℝ` (`%ₘ` je ostanek),
osnovni izrek o simetričnih polinomih je za `MvPolynomial (Fin n) ℂ` (`IsSymmetric`, eₖ je `esymm`), Hornerjev
algoritem je funkcija `horner` na seznamu koeficientov poljubne dolžine. Enote (m, Hz) so izpuščene.
Ni v Leanu: grafi, simulacija, zgodbe (Jan, sintetizator, vrtičkar, predvajalnik) kot besedilo, nasveti, vprašanja in
ponujeni odgovori kvizov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.PolinomiInVietoveFormule

open Finset Polynomial

variable {F : Type*} [Field F]

/-- x₁, x₂ sta ničli (z večkratnostjo) polinoma ax² + bx + c. -/
def nicli2 (a b c x₁ x₂ : F) : Prop := ∀ x, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂)
/-- x₁, x₂, x₃ so ničle (z večkratnostjo) polinoma ax³ + bx² + cx + d. -/
def nicle3 (a b c d x₁ x₂ x₃ : F) : Prop :=
  ∀ x, a * x ^ 3 + b * x ^ 2 + c * x + d = a * (x - x₁) * (x - x₂) * (x - x₃)

/-- Koeficienti iz ničel, a ≠ 0 ni potreben.
pomozno -/
theorem koef2 {a b c x₁ x₂ : F} (h : nicli2 a b c x₁ x₂) : b = -(a * (x₁ + x₂)) ∧ c = a * (x₁ * x₂) := by
  have h0 := h 0
  have h1 := h 1
  constructor
  · linear_combination h1 - h0
  · linear_combination h0

/-- Vieta za kvadratni polinom.
pomozno -/
theorem vieta2 {a b c x₁ x₂ : F} (ha : a ≠ 0) (h : nicli2 a b c x₁ x₂) :
    x₁ + x₂ = -(b / a) ∧ x₁ * x₂ = c / a := by
  obtain ⟨hb, hc⟩ := koef2 h
  constructor
  · rw [hb]; field_simp
  · rw [hc]; field_simp

/-- Ničli v smislu `nicli2` sta natanko rešitvi enačbe.
pomozno -/
theorem nicli2_resitvi {a b c x₁ x₂ : F} (ha : a ≠ 0) (h : nicli2 a b c x₁ x₂) (x : F) :
    a * x ^ 2 + b * x + c = 0 ↔ x = x₁ ∨ x = x₂ := by
  rw [h x, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  simp [ha]

/-- Vieta za kubični polinom (v ℂ ali ℝ; polje karakteristike 0).
pomozno -/
theorem vieta3 [CharZero F] {a b c d x₁ x₂ x₃ : F} (ha : a ≠ 0) (h : nicle3 a b c d x₁ x₂ x₃) :
    x₁ + x₂ + x₃ = -(b / a) ∧ x₁ * x₂ + x₂ * x₃ + x₃ * x₁ = c / a ∧ x₁ * x₂ * x₃ = -(d / a) := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h (-1)
  have hb : b = -(a * (x₁ + x₂ + x₃)) := by
    have : (2 : F) * (b + a * (x₁ + x₂ + x₃)) = 0 := by linear_combination h1 + h2 - 2 * h0
    have := (mul_eq_zero.mp this).resolve_left two_ne_zero
    linear_combination this
  have hd : d = -(a * (x₁ * x₂ * x₃)) := by linear_combination h0
  have hc : c = a * (x₁ * x₂ + x₂ * x₃ + x₃ * x₁) := by linear_combination h1 - hb - hd
  refine ⟨?_, ?_, ?_⟩
  · rw [hb]; field_simp
  · rw [hc]; field_simp
  · rw [hd]; field_simp

/-- Ničli iz korena diskriminante.
pomozno -/
theorem nicli_iz_korena {b c d : ℂ} (h : d ^ 2 = b ^ 2 - 4 * c) :
    nicli2 1 b c ((-b + d) / 2) ((-b - d) / 2) := fun x => by linear_combination (1 / 4) * h

/-- Kvadrat kompleksno zapisanega realnega korena.
pomozno -/
theorem koren_sq {r : ℝ} (hr : 0 ≤ r) : ((√r : ℝ) : ℂ) ^ 2 = (r : ℂ) := by
  rw [← Complex.ofReal_pow, Real.sq_sqrt hr]

/-! ## Razlaga 1: ničle in koeficienti -/

/-- Razlaga 1: p(x) = (x − 1)(x − 2)(x − 3) ima natanko ničle 1, 2, 3.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#nicle-na-grafu
besedilo: »Spodaj je graf polinoma, ki smo ga sestavili iz treh ničel: $p(x) = (x - 1)(x - 2)(x - 3)$.« -/
theorem nicle_na_grafu (x : ℝ) : (x - 1) * (x - 2) * (x - 3) = 0 ↔ x = 1 ∨ x = 2 ∨ x = 3 := by
  rw [mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, sub_eq_zero, or_assoc]

/-- Razlaga 1: razpis produkta.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#razpis-kubicnega
besedilo: »Ko oklepaje zmnožiš, dobiš $p(x) = x^3 - 6x^2 + 11x - 6$.« -/
theorem razpis_kubicnega (x : ℝ) : (x - 1) * (x - 2) * (x - 3) = x ^ 3 - 6 * x ^ 2 + 11 * x - 6 := by ring

/-- Razlaga 1, tabela: vsota ničel, produkti po dveh in produkt ničel 1, 2, 3.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#tabela-iz-nicel
besedilo: »| iz ničel $1, 2, 3$ | $6$ | $2 + 3 + 6 = 11$ | $6$ |« -/
theorem tabela_iz_nicel : (1 : ℝ) + 2 + 3 = 6 ∧ (1 : ℝ) * 2 + 1 * 3 + 2 * 3 = 2 + 3 + 6 ∧
    (2 : ℝ) + 3 + 6 = 11 ∧ (1 : ℝ) * 2 * 3 = 6 := by norm_num

/-- Razlaga 1 (premisli): prosti člen ∏(x − xᵢ) je ∏(−xᵢ), pri sodem številu ničel enak ∏ xᵢ; za 1, 2, 3, 4 je 24.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#prosti-clen
besedilo: »Prosti člen je produkt vseh $(-x_i)$, torej $(-1)(-2)(-3)(-4) = 24$. Pri sodem številu ničel se minusi pokrajšajo.« -/
theorem prosti_clen (n : ℕ) (x : Fin n → ℝ) :
    (∏ i, (X - C (x i))).coeff 0 = ∏ i, (-x i) ∧ (Even n → ∏ i, (-x i) = ∏ i, x i) ∧
      (-1 : ℝ) * (-2) * (-3) * (-4) = 24 := by
  refine ⟨?_, fun h => ?_, by norm_num⟩
  · rw [coeff_zero_eq_eval_zero, eval_prod]; simp
  · rw [prod_neg]; simp [h.neg_one_pow]

example := (prosti_clen 4 (fun _ => 1)).2.1 (by decide)

/-! ## Razlaga 2: deljenje z x − x₀ -/

/-- Razlaga 2: vsak polinom ima natanko en količnik q in ostanek r pri deljenju z x − x₀.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#deljenje
besedilo: »$$p(x) = (x - x_0)\,q(x) + r$$« -/
theorem deljenje (p : ℝ[X]) (x₀ : ℝ) : ∃! qr : ℝ[X] × ℝ, p = (X - C x₀) * qr.1 + C qr.2 := by
  refine ⟨(p /ₘ (X - C x₀), p.eval x₀), ?_, ?_⟩
  · have := modByMonic_add_div p (X - C x₀)
    rw [modByMonic_X_sub_C_eq_C_eval] at this
    simp only
    rw [add_comm, this]
  · rintro ⟨q, r⟩ h
    simp only at h
    have hr : r = p.eval x₀ := by rw [h]; simp
    have h2 := modByMonic_add_div p (X - C x₀)
    rw [modByMonic_X_sub_C_eq_C_eval, ← hr] at h2
    have h3 : (X - C x₀) * q = (X - C x₀) * (p /ₘ (X - C x₀)) := by
      linear_combination -h - h2
    rw [mul_left_cancel₀ (X_sub_C_ne_zero x₀) h3, hr]

/-- Razlaga 2: izrek o ostanku (r = p(x₀)) in faktorski izrek.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#izrek-o-ostanku
besedilo: »Če vstaviš $x = x_0$, oklepaj izgine in ostane $r = p(x_0)$. To je **izrek o ostanku**. Iz njega sledi **faktorski izrek**: $x_0$ je ničla natanko tedaj, ko $x - x_0$ deli $p(x)$.« -/
theorem izrek_o_ostanku (p q : ℝ[X]) (x₀ r : ℝ) :
    (p = (X - C x₀) * q + C r → r = p.eval x₀) ∧ (p.eval x₀ = 0 ↔ X - C x₀ ∣ p) :=
  ⟨fun h => by rw [h]; simp, dvd_iff_isRoot.symm⟩

example := (izrek_o_ostanku (X - C 1) 1 1 0).1 (by simp)

/-- Hornerjev algoritem: `s` je tekoče število zadnje vrstice (na začetku vodilni koeficient), seznam so preostali
koeficienti; vsak korak pomnoži z x₀ in prišteje naslednji koeficient. Vrne koeficiente količnika in ostanek. -/
def horner (x₀ : ℝ) : ℝ → List ℝ → List ℝ × ℝ
  | s, [] => ([], s)
  | s, c :: l => (s :: (horner x₀ (s * x₀ + c) l).1, (horner x₀ (s * x₀ + c) l).2)
/-- Vrednost polinoma s seznamom koeficientov od vodilnega do prostega člena. -/
def vred (x : ℝ) : List ℝ → ℝ
  | [] => 0
  | c :: l => c * x ^ l.length + vred x l

/-- Razlaga 2: Hornerjev algoritem za polinom poljubne stopnje da količnik in ostanek; za x³ − 6x² + 11x − 6 in x₀ = 1 je zadnja vrstica 1, −5, 6, 0.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#hornerjev-algoritem
besedilo: »Vodilni koeficient spustiš v zadnjo vrstico, ga pomnožiš z $x_0$ in rezultat zapišeš pod naslednji koeficient. Stolpec sešteješ, vsoto zapišeš v zadnjo vrstico in ponoviš. Za $x^3 - 6x^2 + 11x - 6$ in $x_0 = 1$:« -/
theorem hornerjev_algoritem (x₀ : ℝ) (l : List ℝ) :
    (∀ s x : ℝ, vred x (s :: l) = (x - x₀) * vred x (horner x₀ s l).1 + (horner x₀ s l).2) ∧
      horner 1 1 [-6, 11, -6] = ([1, -5, 6], 0) ∧
      (∀ x : ℝ, vred x [1, -6, 11, -6] = x ^ 3 - 6 * x ^ 2 + 11 * x - 6) := by
  have hl : ∀ (l : List ℝ) (s : ℝ), (horner x₀ s l).1.length = l.length := by
    intro l
    induction l with
    | nil => intro s; rfl
    | cons c l ih => intro s; simp [horner, ih]
  refine ⟨?_, by norm_num [horner], fun x => by simp [vred]; ring⟩
  induction l with
  | nil => intro s x; simp [vred, horner]
  | cons c l ih =>
    intro s x
    have h := ih (s * x₀ + c) x
    simp only [vred, horner, hl, List.length_cons] at h ⊢
    linear_combination h

/-- Razlaga 2: če da p pri deljenju z x − 1 ostanek 3 in z x − 2 ostanek 5, je ostanek pri deljenju z (x − 1)(x − 2) enak 2x + 1.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#ostanek-kvadratni
besedilo: »Delitelj je kvadraten, zato je ostanek oblike $ux + v$. Ko vstaviš $x = 1$ in $x = 2$, delitelj izgine in po izreku o ostanku dobiš $u + v = 3$ in $2u + v = 5$. Torej je $u = 2$, $v = 1$, ostanek pa $2x + 1$.« -/
theorem ostanek_kvadratni {p : ℝ[X]} (h1 : p %ₘ (X - C 1) = C 3) (h2 : p %ₘ (X - C 2) = C 5) :
    (∃ u v : ℝ, p %ₘ ((X - C 1) * (X - C 2)) = C u * X + C v ∧ u + v = 3 ∧ 2 * u + v = 5 ∧ u = 2 ∧ v = 1) ∧
      p %ₘ ((X - C 1) * (X - C 2)) = C 2 * X + C 1 := by
  rw [modByMonic_X_sub_C_eq_C_eval] at h1 h2
  have e1 := C_injective h1
  have e2 := C_injective h2
  have hm : ((X - C 1) * (X - C 2) : ℝ[X]).Monic := (monic_X_sub_C 1).mul (monic_X_sub_C 2)
  have hd : (p %ₘ ((X - C 1) * (X - C 2))).natDegree ≤ 1 := by
    have hn : ((X - C 1) * (X - C 2) : ℝ[X]).natDegree = 2 := by
      rw [(monic_X_sub_C (1 : ℝ)).natDegree_mul (monic_X_sub_C 2), natDegree_X_sub_C, natDegree_X_sub_C]
    have := natDegree_modByMonic_lt p hm (by intro h; rw [h] at hn; simp at hn)
    omega
  obtain ⟨u, v, huv⟩ := exists_eq_X_add_C_of_natDegree_le_one hd
  have hp := modByMonic_add_div p ((X - C 1) * (X - C 2))
  rw [huv] at hp
  have q1 : u + v = 3 := by rw [← e1, ← hp]; simp
  have q2 : 2 * u + v = 5 := by rw [← e2, ← hp]; simp; ring
  have hu : u = 2 := by linarith
  have hv : v = 1 := by linarith
  exact ⟨⟨u, v, huv, q1, q2, hu, hv⟩, by rw [huv, hu, hv]⟩

example := ostanek_kvadratni (p := C 2 * X + C 1)
  (by rw [modByMonic_X_sub_C_eq_C_eval]; congr 1; simp; norm_num)
  (by rw [modByMonic_X_sub_C_eq_C_eval]; congr 1; simp; norm_num)

/-- Cela ničla celoštevilskega polinoma deli prosti člen.
pomozno -/
theorem cela_nicla {p : ℤ[X]} {x₀ : ℤ} (h : p.eval x₀ = 0) : x₀ ∣ p.coeff 0 := by
  have e : p.eval x₀ = p.divX.eval x₀ * x₀ + p.coeff 0 := by
    conv_lhs => rw [← divX_mul_X_add p]
    simp
  exact ⟨-p.divX.eval x₀, by linear_combination h - e⟩

/-- Razlaga 2 (premisli): x₀ krat celo število je nasprotno prostemu členu, zato x₀ deli prosti člen.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#cela-nicla-deli
besedilo: »Ko prosti člen preneseš na drugo stran, je na eni strani $x_0$ krat celo število, na drugi prosti člen z nasprotnim predznakom. Zato $x_0$ deli prosti člen.« -/
theorem cela_nicla_deli {p : ℤ[X]} {x₀ : ℤ} (h : p.eval x₀ = 0) :
    (∃ k : ℤ, x₀ * k = -p.coeff 0) ∧ x₀ ∣ p.coeff 0 := by
  obtain ⟨k, hk⟩ := cela_nicla h
  exact ⟨⟨-k, by rw [hk]; ring⟩, ⟨k, hk⟩⟩

example := cela_nicla_deli (p := X - C 2) (x₀ := 2) (by simp)

/-- Razlaga 2: cela ničla deli prosti člen; pri prostem členu ≠ 0 je kandidatov (deliteljev) končno mnogo, pri prostem členu 0 je 0 ničla in p = x · q, druge ničle p pa so ničle q.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kandidati
besedilo: »Če ima polinom cele koeficiente in celo ničlo $x_0$, potem $x_0$ deli prosti člen. Če prosti člen ni $0$, je kandidatov zato le končno mnogo. Če je prosti člen enak $0$, je ena od ničel $x = 0$; takrat najprej izpostavi $x$ in išči ničle preostalega faktorja.« -/
theorem kandidati (p : ℤ[X]) : (∀ x₀ : ℤ, p.eval x₀ = 0 → x₀ ∣ p.coeff 0) ∧
    (p.coeff 0 ≠ 0 → {x : ℤ | x ∣ p.coeff 0}.Finite) ∧
    (p.coeff 0 = 0 → p.eval 0 = 0 ∧ ∃ q : ℤ[X], p = X * q ∧ ∀ x ≠ 0, (p.eval x = 0 ↔ q.eval x = 0)) := by
  refine ⟨fun _ h => cela_nicla h, fun hc => ?_, fun h => ⟨by rw [← coeff_zero_eq_eval_zero, h], ?_⟩⟩
  case refine_2 =>
    obtain ⟨q, hq⟩ := X_dvd_iff.mpr h
    exact ⟨q, hq, fun x hx => by rw [hq]; simp [hx]⟩
  refine (Set.finite_Icc (-|p.coeff 0|) |p.coeff 0|).subset fun x hx => ?_
  exact abs_le.mp (Int.le_of_dvd (abs_pos.mpr hc) ((abs_dvd_abs x _).mpr hx))

example := (kandidati (X - C 2)).2.1 (by simp)
example := (kandidati (X ^ 2 - C 3 * X)).2.2 (by simp)

/-! ## Razlaga 3: Vietove formule -/

/-- Razlaga 3: razpis (x − x₁)(x − x₂).
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kvadratni-iz-nicel
besedilo: »Za kvadratni polinom z ničlama $x_1$ in $x_2$ je $(x - x_1)(x - x_2) = x^2 - (x_1 + x_2)x + x_1 x_2$.« -/
theorem kvadratni_iz_nicel (x x₁ x₂ : F) : (x - x₁) * (x - x₂) = x ^ 2 - (x₁ + x₂) * x + x₁ * x₂ := by ring

/-- Formula: vsota ničel kvadratnega polinoma (a ≠ 0).
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vieta-vsota
besedilo: »$$x_1 + x_2 = -\frac{b}{a}$$« -/
theorem vieta_vsota {a b c x₁ x₂ : F} (ha : a ≠ 0) (h : nicli2 a b c x₁ x₂) : x₁ + x₂ = -(b / a) :=
  (vieta2 ha h).1

example := vieta_vsota (F := ℝ) (a := 2) (b := -6) (c := 4) (x₁ := 1) (x₂ := 2) (by norm_num) (fun x => by ring)

/-- Formula: produkt ničel kvadratnega polinoma (a ≠ 0).
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vieta-produkt
besedilo: »$$x_1 x_2 = \frac{c}{a}$$« -/
theorem vieta_produkt {a b c x₁ x₂ : F} (ha : a ≠ 0) (h : nicli2 a b c x₁ x₂) : x₁ * x₂ = c / a :=
  (vieta2 ha h).2

example := vieta_produkt (F := ℝ) (a := 2) (b := -6) (c := 4) (x₁ := 1) (x₂ := 2) (by norm_num) (fun x => by ring)

/-- Razlaga 3: stranici z vsoto 1,5 in produktom 0,5 sta 1 in 0,5.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#janova-uganka
besedilo: »Vsota stranic je $1{,}5$, produkt $0{,}5$, zato sta stranici ničli polinoma $x^2 - 1{,}5x + 0{,}5 = (x - 1)(x - 0{,}5)$« -/
theorem janova_uganka (x y : ℝ) :
    (x + y = 1.5 ∧ x * y = 0.5 ↔ (x = 1 ∧ y = 0.5) ∨ (x = 0.5 ∧ y = 1)) ∧
      ∀ z : ℝ, z ^ 2 - 1.5 * z + 0.5 = (z - 1) * (z - 0.5) := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ?_, ?_⟩, fun z => by ring⟩
  · have hy : y = 1.5 - x := by linarith
    have : (x - 1) * (x - 0.5) = 0 := by rw [hy] at h2; linarith
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl ⟨by linarith, by rw [hy]; linarith⟩
    · exact Or.inr ⟨by linarith, by rw [hy]; linarith⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Formula: vsota ničel kubičnega polinoma.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vieta3-vsota
besedilo: »$$x_1 + x_2 + x_3 = -\frac{b}{a}$$« -/
theorem vieta3_vsota {a b c d x₁ x₂ x₃ : ℂ} (ha : a ≠ 0) (h : nicle3 a b c d x₁ x₂ x₃) :
    x₁ + x₂ + x₃ = -(b / a) := (vieta3 ha h).1

example := vieta3_vsota (a := 1) (b := -6) (c := 11) (d := -6) (x₁ := 1) (x₂ := 2) (x₃ := 3) one_ne_zero (fun x => by ring)

/-- Formula: vsota produktov po dveh ničel kubičnega polinoma.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vieta3-pari
besedilo: »$$x_1 x_2 + x_2 x_3 + x_3 x_1 = \frac{c}{a}$$« -/
theorem vieta3_pari {a b c d x₁ x₂ x₃ : ℂ} (ha : a ≠ 0) (h : nicle3 a b c d x₁ x₂ x₃) :
    x₁ * x₂ + x₂ * x₃ + x₃ * x₁ = c / a := (vieta3 ha h).2.1

example := vieta3_pari (a := 1) (b := -6) (c := 11) (d := -6) (x₁ := 1) (x₂ := 2) (x₃ := 3) one_ne_zero (fun x => by ring)

/-- Formula: produkt ničel kubičnega polinoma.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vieta3-produkt
besedilo: »$$x_1 x_2 x_3 = -\frac{d}{a}$$« -/
theorem vieta3_produkt {a b c d x₁ x₂ x₃ : ℂ} (ha : a ≠ 0) (h : nicle3 a b c d x₁ x₂ x₃) :
    x₁ * x₂ * x₃ = -(d / a) := (vieta3 ha h).2.2

example := vieta3_produkt (a := 1) (b := -6) (c := 11) (d := -6) (x₁ := 1) (x₂ := 2) (x₃ := 3) one_ne_zero (fun x => by ring)

/-- Razlaga 3: vsota, vsota produktov po dveh in produkt treh ničel se ne spremenijo pri nobeni permutaciji σ ničel.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#premesane-nicle
besedilo: »Izrazi na levi se ne spremenijo, če ničle premešaš.« -/
theorem premesane_nicle (x : Fin 3 → ℂ) (σ : Equiv.Perm (Fin 3)) :
    x (σ 0) + x (σ 1) + x (σ 2) = x 0 + x 1 + x 2 ∧
      x (σ 0) * x (σ 1) + x (σ 1) * x (σ 2) + x (σ 2) * x (σ 0) = x 0 * x 1 + x 1 * x 2 + x 2 * x 0 ∧
      x (σ 0) * x (σ 1) * x (σ 2) = x 0 * x 1 * x 2 := by
  have h1 := Equiv.sum_comp σ x
  have h2 := Equiv.sum_comp σ (fun i => x i ^ 2)
  have h3 := Equiv.prod_comp σ x
  simp only [Fin.sum_univ_three, Fin.prod_univ_three] at h1 h2 h3
  refine ⟨h1, ?_, h3⟩
  linear_combination (1 / 2) * (x (σ 0) + x (σ 1) + x (σ 2) + x 0 + x 1 + x 2) * h1 - (1 / 2) * h2

/-! ## Razlaga 4: simetrični izrazi -/

/-- Razlaga 4, osnovni izrek: simetričen polinom p v n ničlah je polinom q v e₁, …, eₙ; ker je eₖ = (−1)ᵏ · (koeficient pri xⁿ⁻ᵏ)/a za polinom a(x − x₁)⋯(x − xₙ), je vrednost p v ničlah izražena s koeficienti.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#osnovni-izrek
besedilo: »Osnovni izrek pravi: vsak simetričen polinom v ničlah lahko zapišemo z $e_1, e_2, \dots$, torej s koeficienti.« -/
theorem osnovni_izrek {n : ℕ} {p : MvPolynomial (Fin n) ℂ} (hp : p.IsSymmetric) :
    ∃ q : MvPolynomial (Fin n) ℂ,
      MvPolynomial.aeval (fun i : Fin n => MvPolynomial.esymm (Fin n) ℂ (i + 1)) q = p ∧
      ∀ (x : Fin n → ℂ) (a : ℂ), a ≠ 0 → MvPolynomial.eval x p =
        MvPolynomial.eval (fun i : Fin n =>
          (-1) ^ (i + 1 : ℕ) * ((C a * ∏ j, (X - C (x j))).coeff (n - (i + 1)) / a)) q := by
  obtain ⟨q, hq⟩ := MvPolynomial.esymmAlgHom_surjective (σ := Fin n) ℂ (n := n) (by simp) ⟨p, hp⟩
  have hq' : MvPolynomial.aeval (fun i : Fin n => MvPolynomial.esymm (Fin n) ℂ (i + 1)) q = p := by
    rw [← MvPolynomial.esymmAlgHom_apply, hq]
  refine ⟨q, hq', fun x a ha => ?_⟩
  have key : ∀ i : Fin n, MvPolynomial.eval x (MvPolynomial.esymm (Fin n) ℂ (i + 1)) =
      (-1) ^ (i + 1 : ℕ) * ((C a * ∏ j, (X - C (x j))).coeff (n - (i + 1)) / a) := by
    intro i
    have hi : (i : ℕ) + 1 ≤ n := i.2
    have e : (∏ j, (X - C (x j))).coeff (n - (i + 1)) =
        (-1) ^ (i + 1 : ℕ) * ((univ : Finset (Fin n)).val.map x).esymm (i + 1) := by
      have := Multiset.prod_X_sub_C_coeff ((univ : Finset (Fin n)).val.map x) (k := n - (i + 1)) (by simp)
      simpa [Multiset.map_map, Function.comp_def, Finset.prod, Nat.sub_sub_self hi] using this
    rw [coeff_C_mul, mul_div_cancel_left₀ _ ha, e, ← mul_assoc, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_mul,
      ← MvPolynomial.aeval_esymm_eq_multiset_esymm (Fin n) ℂ (i + 1) x]
    rfl
  conv_lhs => rw [← hq', MvPolynomial.aeval_def, MvPolynomial.eval_eval₂]
  rw [← MvPolynomial.eval₂_id]
  simp only [key]
  congr 1
  ext z
  simp

example := osnovni_izrek (n := 2) (p := MvPolynomial.esymm (Fin 2) ℂ 1) (MvPolynomial.esymm_isSymmetric _ _ _)

/-- Formula: vsota kvadratov dveh ničel.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vsota-kvadratov-dveh
besedilo: »$$x_1^2 + x_2^2 = (x_1 + x_2)^2 - 2x_1 x_2$$« -/
theorem vsota_kvadratov_dveh (x₁ x₂ : F) : x₁ ^ 2 + x₂ ^ 2 = (x₁ + x₂) ^ 2 - 2 * x₁ * x₂ := by ring

/-- Formula: vsota obratnih vrednosti (ničli nista 0).
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vsota-obratnih
besedilo: »$$\frac{1}{x_1} + \frac{1}{x_2} = \frac{x_1 + x_2}{x_1 x_2}$$« -/
theorem vsota_obratnih {x₁ x₂ : F} (h1 : x₁ ≠ 0) (h2 : x₂ ≠ 0) :
    1 / x₁ + 1 / x₂ = (x₁ + x₂) / (x₁ * x₂) := by field_simp; ring

example := vsota_obratnih (F := ℝ) (x₁ := 2) (x₂ := 3) (by norm_num) (by norm_num)

/-- Formula: vsota kvadratov treh ničel.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#vsota-kvadratov-treh
besedilo: »$$x_1^2 + x_2^2 + x_3^2 = (x_1 + x_2 + x_3)^2 - 2(x_1 x_2 + x_2 x_3 + x_3 x_1)$$« -/
theorem vsota_kvadratov_treh (x₁ x₂ x₃ : F) :
    x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 = (x₁ + x₂ + x₃) ^ 2 - 2 * (x₁ * x₂ + x₂ * x₃ + x₃ * x₁) := by ring

/-- Razlaga 4: xᵢ² = e₁xᵢ − e₂, rekurzija sₙ₊₂ = e₁sₙ₊₁ − e₂sₙ; za x² − x − 1 je zaporedje 2, 1, 3, 4, 7, 11.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#potencne-vsote
besedilo: »Ničla zadošča $x_i^2 = e_1 x_i - e_2$. Pomnoži to z $x_i^{n-2}$ in seštej za obe ničli: za $s_n = x_1^n + x_2^n$ velja $s_n = e_1 s_{n-1} - e_2 s_{n-2}$. Za $x^2 - x - 1$ je $e_1 = 1$, $e_2 = -1$ in $s_n = s_{n-1} + s_{n-2}$. Od $s_0 = 1 + 1 = 2$ in $s_1 = e_1 = 1$ dobiš $2, 1, 3, 4, 7, 11$, torej $x_1^5 + x_2^5 = 11$« -/
theorem potencne_vsote (x₁ x₂ : F) :
    (x₁ ^ 2 = (x₁ + x₂) * x₁ - x₁ * x₂ ∧ x₂ ^ 2 = (x₁ + x₂) * x₂ - x₁ * x₂) ∧
      (∀ n : ℕ, x₁ ^ (n + 2) + x₂ ^ (n + 2) =
        (x₁ + x₂) * (x₁ ^ (n + 1) + x₂ ^ (n + 1)) - x₁ * x₂ * (x₁ ^ n + x₂ ^ n)) ∧
      (nicli2 1 (-1) (-1) x₁ x₂ → x₁ + x₂ = 1 ∧ x₁ * x₂ = -1 ∧
        (∀ n : ℕ, x₁ ^ (n + 2) + x₂ ^ (n + 2) = (x₁ ^ (n + 1) + x₂ ^ (n + 1)) + (x₁ ^ n + x₂ ^ n)) ∧
        x₁ ^ 0 + x₂ ^ 0 = 2 ∧ x₁ ^ 1 + x₂ ^ 1 = 1 ∧ x₁ ^ 2 + x₂ ^ 2 = 3 ∧ x₁ ^ 3 + x₂ ^ 3 = 4 ∧
        x₁ ^ 4 + x₂ ^ 4 = 7 ∧ x₁ ^ 5 + x₂ ^ 5 = 11) := by
  have hr : ∀ n : ℕ, x₁ ^ (n + 2) + x₂ ^ (n + 2) =
      (x₁ + x₂) * (x₁ ^ (n + 1) + x₂ ^ (n + 1)) - x₁ * x₂ * (x₁ ^ n + x₂ ^ n) := fun n => by ring
  refine ⟨⟨by ring, by ring⟩, hr, fun h => ?_⟩
  obtain ⟨hs, hp⟩ := vieta2 one_ne_zero h
  have hs : x₁ + x₂ = 1 := by rw [hs]; ring
  have hp : x₁ * x₂ = -1 := by rw [hp]; ring
  have hr' : ∀ n : ℕ, x₁ ^ (n + 2) + x₂ ^ (n + 2) = (x₁ ^ (n + 1) + x₂ ^ (n + 1)) + (x₁ ^ n + x₂ ^ n) :=
    fun n => by rw [hr n, hs, hp]; ring
  have s0 : x₁ ^ 0 + x₂ ^ 0 = 2 := by ring
  have s1 : x₁ ^ 1 + x₂ ^ 1 = 1 := by linear_combination hs
  have s2 : x₁ ^ 2 + x₂ ^ 2 = 3 := by linear_combination hr' 0 + s1 + s0
  have s3 : x₁ ^ 3 + x₂ ^ 3 = 4 := by linear_combination hr' 1 + s2 + s1
  have s4 : x₁ ^ 4 + x₂ ^ 4 = 7 := by linear_combination hr' 2 + s3 + s2
  exact ⟨hs, hp, hr', s0, s1, s2, s3, s4, by linear_combination hr' 3 + s4 + s3⟩

/-- Ničli x² − x − 1 v ℂ.
pomozno -/
theorem zlati_nicli : nicli2 1 (-1) (-1) ((-(-1) + ((√5 : ℝ) : ℂ)) / 2) ((-(-1) - ((√5 : ℝ) : ℂ)) / 2) :=
  nicli_iz_korena (by rw [koren_sq (by norm_num)]; norm_num)

example := (potencne_vsote ((-(-1) + ((√5 : ℝ) : ℂ)) / 2) ((-(-1) - ((√5 : ℝ) : ℂ)) / 2)).2.2 zlati_nicli

/-! ## Primer 1 -/

/-- Primer 1 (formula): Vieta in vsota kvadratov.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer1-formula
besedilo: »$x_1 + x_2 = -\dfrac{b}{a}$, $x_1 x_2 = \dfrac{c}{a}$; $x_1^2 + x_2^2 = (x_1 + x_2)^2 - 2x_1 x_2$« -/
theorem primer1_formula {a b c x₁ x₂ : F} (ha : a ≠ 0) (h : nicli2 a b c x₁ x₂) :
    x₁ + x₂ = -(b / a) ∧ x₁ * x₂ = c / a ∧ x₁ ^ 2 + x₂ ^ 2 = (x₁ + x₂) ^ 2 - 2 * x₁ * x₂ :=
  ⟨(vieta2 ha h).1, (vieta2 ha h).2, vsota_kvadratov_dveh _ _⟩

example := primer1_formula (F := ℝ) (a := 2) (b := -6) (c := 4) (x₁ := 1) (x₂ := 2) (by norm_num) (fun x => by ring)

/-- Ničli x² − 7x + 3 v ℂ.
pomozno -/
theorem nicli37 : nicli2 1 (-7) 3 ((-(-7) + ((√37 : ℝ) : ℂ)) / 2) ((-(-7) - ((√37 : ℝ) : ℂ)) / 2) :=
  nicli_iz_korena (by rw [koren_sq (by norm_num)]; norm_num)

/-- Primer 1, korak 1: ničli x² − 7x + 3.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer1-vieta
besedilo: »Vieta: $x_1 + x_2 = 7$ in $x_1 x_2 = 3$.« -/
theorem primer1_vieta {x₁ x₂ : ℂ} (h : nicli2 1 (-7) 3 x₁ x₂) : x₁ + x₂ = 7 ∧ x₁ * x₂ = 3 := by
  obtain ⟨h1, h2⟩ := vieta2 one_ne_zero h
  exact ⟨by rw [h1]; norm_num, by rw [h2]; norm_num⟩

example := primer1_vieta (h := nicli37)

/-- Primer 1, korak 2.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer1-kvadrati
besedilo: »Vsota kvadratov: $7^2 - 2 \cdot 3 = 43$.« -/
theorem primer1_kvadrati {x₁ x₂ : ℂ} (h : nicli2 1 (-7) 3 x₁ x₂) :
    x₁ ^ 2 + x₂ ^ 2 = 7 ^ 2 - 2 * 3 ∧ (7 : ℂ) ^ 2 - 2 * 3 = 43 := by
  obtain ⟨h1, h2⟩ := primer1_vieta h
  exact ⟨by rw [← h1, ← h2]; ring, by norm_num⟩

example := primer1_kvadrati (h := nicli37)

/-- Primer 1, korak 3.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer1-obratne
besedilo: »Vsota obratnih vrednosti: $\frac{x_1 + x_2}{x_1 x_2} = \frac{7}{3}$, ker ulomka spravimo na skupni imenovalec.« -/
theorem primer1_obratne {x₁ x₂ : ℂ} (h : nicli2 1 (-7) 3 x₁ x₂) :
    1 / x₁ + 1 / x₂ = (x₁ + x₂) / (x₁ * x₂) ∧ (x₁ + x₂) / (x₁ * x₂) = 7 / 3 := by
  obtain ⟨h1, h2⟩ := primer1_vieta h
  have hn : x₁ * x₂ ≠ 0 := by rw [h2]; norm_num
  exact ⟨vsota_obratnih (left_ne_zero_of_mul hn) (right_ne_zero_of_mul hn), by rw [h1, h2]⟩

example := primer1_obratne (h := nicli37)

/-- Primer 1, odgovor.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer1-odgovor
besedilo: »Odgovor: $x_1^2 + x_2^2 = 43$ in $\frac{1}{x_1} + \frac{1}{x_2} = \frac{7}{3}$.« -/
theorem primer1_odgovor {x₁ x₂ : ℂ} (h : nicli2 1 (-7) 3 x₁ x₂) :
    x₁ ^ 2 + x₂ ^ 2 = 43 ∧ 1 / x₁ + 1 / x₂ = 7 / 3 :=
  ⟨(primer1_kvadrati h).1.trans (primer1_kvadrati h).2, (primer1_obratne h).1.trans (primer1_obratne h).2⟩

example := primer1_odgovor (h := nicli37)

/-! ## Primer 2 -/

/-- Primer 2 (formula): cela ničla deli prosti člen; p(x) = (x − x₀)q(x) + p(x₀) za neki q.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer2-formula
besedilo: »Cela ničla deli prosti člen;« -/
theorem primer2_formula (p : ℤ[X]) (x₀ : ℤ) :
    (p.eval x₀ = 0 → x₀ ∣ p.coeff 0) ∧ ∃ q : ℤ[X], ∀ x, p.eval x = (x - x₀) * q.eval x + p.eval x₀ := by
  refine ⟨cela_nicla, p /ₘ (X - C x₀), fun x => ?_⟩
  have := modByMonic_add_div p (X - C x₀)
  rw [modByMonic_X_sub_C_eq_C_eval] at this
  conv_lhs => rw [← this]
  simp; ring

example := (primer2_formula (X - C 2) 2).1 (by simp)

/-- Primer 2, korak 1: delitelji 6 so natanko ±1, ±2, ±3, ±6; vsaka cela ničla p je med njimi.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer2-kandidati
besedilo: »Kandidati so delitelji števila $6$: $\pm 1$, $\pm 2$, $\pm 3$, $\pm 6$.« -/
theorem primer2_kandidati (x : ℤ) : (x ∣ 6 ↔ x ∈ ({1, -1, 2, -2, 3, -3, 6, -6} : Finset ℤ)) ∧
    (x ^ 3 - 4 * x ^ 2 + x + 6 = 0 → x ∣ 6) := by
  refine ⟨⟨fun h => ?_, fun h => by fin_cases h <;> decide⟩,
    fun h => ⟨-(x ^ 2 - 4 * x + 1), by linear_combination h⟩⟩
  have h1 := Int.le_of_dvd (by norm_num) h
  have h2 := Int.le_of_dvd (by norm_num) ((neg_dvd).mpr h)
  have h3 : -6 ≤ x := by linarith
  interval_cases x <;> revert h <;> decide

example := (primer2_kandidati 2).2 (by norm_num)

/-- Primer 2, korak 2.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer2-nicla
besedilo: »Poskusimo $x_0 = 2$: $p(2) = 8 - 16 + 2 + 6 = 0$, torej je $2$ ničla.« -/
theorem primer2_nicla : (2 : ℝ) ^ 3 - 4 * 2 ^ 2 + 2 + 6 = 8 - 16 + 2 + 6 ∧ (8 : ℝ) - 16 + 2 + 6 = 0 := by norm_num

/-- Primer 2, korak 3: zadnja vrstica je 1, −2, −3, 0.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer2-horner
besedilo: »3. Horner z $x_0 = 2$:« -/
theorem primer2_horner : horner 2 1 [-4, 1, 6] = ([1, -2, -3], 0) := by norm_num [horner]

/-- Primer 2, korak 4: količnik x² − 2x − 3 in njegov razcep; števili z vsoto 2 in produktom −3.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer2-kolicnik
besedilo: »Količnik je $q(x) = x^2 - 2x - 3$. Iščemo števili z vsoto $2$ in produktom $-3$: to sta $3$ in $-1$, torej $q(x) = (x - 3)(x + 1)$.« -/
theorem primer2_kolicnik :
    (∀ x : ℝ, x ^ 3 - 4 * x ^ 2 + x + 6 = (x - 2) * (x ^ 2 - 2 * x - 3)) ∧
      (∀ u v : ℝ, u + v = 2 ∧ u * v = -3 ↔ (u = 3 ∧ v = -1) ∨ (u = -1 ∧ v = 3)) ∧
      ∀ x : ℝ, x ^ 2 - 2 * x - 3 = (x - 3) * (x + 1) := by
  refine ⟨fun x => by ring, fun u v => ⟨fun ⟨h1, h2⟩ => ?_, ?_⟩, fun x => by ring⟩
  · have hv : v = 2 - u := by linarith
    have : (u - 3) * (u + 1) = 0 := by rw [hv] at h2; linarith
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl ⟨by linarith, by linarith⟩
    · exact Or.inr ⟨by linarith, by linarith⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Primer 2, korak 5: vsota in produkt ničel se ujemata z −b/a in −d/a za x³ − 4x² + x + 6.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer2-preizkus
besedilo: »Preizkus z Vieto: vsota $-1 + 2 + 3 = 4$ se ujema z $-(-4)$, produkt $(-1) \cdot 2 \cdot 3 = -6$ z $-6$.« -/
theorem primer2_preizkus : nicle3 (1 : ℝ) (-4) 1 6 (-1) 2 3 ∧ (-1 : ℝ) + 2 + 3 = 4 ∧ (4 : ℝ) = -(-4) ∧
    (-1 : ℝ) * 2 * 3 = -6 ∧ (-6 : ℝ) = -(6 / 1) := by
  exact ⟨fun x => by ring, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 2, odgovor: vse ničle p.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer2-odgovor
besedilo: »Odgovor: ničle so $-1$, $2$ in $3$.« -/
theorem primer2_odgovor (x : ℝ) : x ^ 3 - 4 * x ^ 2 + x + 6 = 0 ↔ x = -1 ∨ x = 2 ∨ x = 3 := by
  rw [show x ^ 3 - 4 * x ^ 2 + x + 6 = (x + 1) * ((x - 2) * (x - 3)) by ring, mul_eq_zero, mul_eq_zero,
    add_eq_zero_iff_eq_neg, sub_eq_zero, sub_eq_zero]

/-! ## Primer 3 -/

/-- Primer 3 (formula): Vieta za kubični polinom.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer3-formula
besedilo: »$x_1 + x_2 + x_3 = -\dfrac{b}{a}$, $x_1 x_2 + x_2 x_3 + x_3 x_1 = \dfrac{c}{a}$, $x_1 x_2 x_3 = -\dfrac{d}{a}$« -/
theorem primer3_formula {a b c d x₁ x₂ x₃ : ℂ} (ha : a ≠ 0) (h : nicle3 a b c d x₁ x₂ x₃) :
    x₁ + x₂ + x₃ = -(b / a) ∧ x₁ * x₂ + x₂ * x₃ + x₃ * x₁ = c / a ∧ x₁ * x₂ * x₃ = -(d / a) := vieta3 ha h

example := primer3_formula (a := 1) (b := -6) (c := 11) (d := -6) (x₁ := 1) (x₂ := 2) (x₃ := 3) one_ne_zero (fun x => by ring)

/-- Primer 3, korak 2.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#trozvok-vsota
besedilo: »Vsota: $4t + 5t + 6t = 15t$, Vieta pa da $15$. Torej je $t = 1$, ničle so $4$, $5$, $6$.« -/
theorem trozvok_vsota {m n t : ℝ} (h : nicle3 1 (-15) m (-n) (4 * t) (5 * t) (6 * t)) :
    4 * t + 5 * t + 6 * t = 15 * t ∧ 4 * t + 5 * t + 6 * t = 15 ∧ t = 1 ∧ 4 * t = 4 ∧ 5 * t = 5 ∧ 6 * t = 6 := by
  have h1 := (vieta3 one_ne_zero h).1
  norm_num at h1
  refine ⟨by ring, h1, ?_, ?_, ?_, ?_⟩ <;> linarith

example := trozvok_vsota (m := 74) (n := 120) (t := 1) (fun x => by ring)

/-- Primer 3, korak 3.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#trozvok-m
besedilo: »Produkti po dveh: $m = 4 \cdot 5 + 5 \cdot 6 + 6 \cdot 4 = 74$.« -/
theorem trozvok_m {m n t : ℝ} (h : nicle3 1 (-15) m (-n) (4 * t) (5 * t) (6 * t)) :
    m = 4 * 5 + 5 * 6 + 6 * 4 ∧ (4 : ℝ) * 5 + 5 * 6 + 6 * 4 = 74 := by
  have h1 := (vieta3 one_ne_zero h).2.1
  obtain rfl := (trozvok_vsota h).2.2.1
  norm_num at h1 ⊢
  linarith

example := trozvok_m (m := 74) (n := 120) (t := 1) (fun x => by ring)

/-- Primer 3, korak 4.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#trozvok-n
besedilo: »Produkt ničel je $-\frac{d}{a} = n$, ker je $d = -n$. Torej $n = 4 \cdot 5 \cdot 6 = 120$.« -/
theorem trozvok_n {m n t : ℝ} (h : nicle3 1 (-15) m (-n) (4 * t) (5 * t) (6 * t)) :
    4 * t * (5 * t) * (6 * t) = -(-n / 1) ∧ -(-n / 1) = n ∧ n = 4 * 5 * 6 ∧ (4 : ℝ) * 5 * 6 = 120 := by
  have h1 := (vieta3 one_ne_zero h).2.2
  obtain rfl := (trozvok_vsota h).2.2.1
  have hn : n = 120 := by norm_num at h1; exact h1.symm
  exact ⟨h1, by ring, by rw [hn]; norm_num, by norm_num⟩

example := trozvok_n (m := 74) (n := 120) (t := 1) (fun x => by ring)

/-- Primer 3, korak 5: enota je 100 Hz.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#trozvok-frekvence
besedilo: »Frekvence: $4 \cdot 100\,\mathrm{Hz} = 400\,\mathrm{Hz}$, $500\,\mathrm{Hz}$ in $600\,\mathrm{Hz}$.« -/
theorem trozvok_frekvence : (4 : ℝ) * 100 = 400 ∧ (5 : ℝ) * 100 = 500 ∧ (6 : ℝ) * 100 = 600 := by norm_num

/-- Primer 3, odgovor: ničle 4t, 5t, 6t ima polinom natanko pri t = 1, m = 74, n = 120.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#trozvok-odgovor
besedilo: »Odgovor: $m = 74$, $n = 120$; toni imajo $400« -/
theorem trozvok_odgovor (m n t : ℝ) :
    (nicle3 1 (-15) m (-n) (4 * t) (5 * t) (6 * t) ↔ t = 1 ∧ m = 74 ∧ n = 120) ∧
      (t = 1 → 100 * (4 * t) = 400 ∧ 100 * (5 * t) = 500 ∧ 100 * (6 * t) = 600) := by
  refine ⟨⟨fun h => ⟨(trozvok_vsota h).2.2.1, (trozvok_m h).1.trans (trozvok_m h).2,
    (trozvok_n h).2.2.1.trans (trozvok_n h).2.2.2⟩, ?_⟩, ?_⟩
  · rintro ⟨rfl, rfl, rfl⟩ x; ring
  · rintro rfl; norm_num

example := (trozvok_odgovor 74 120 1).2 rfl

/-! ## Primer 4 -/

/-- Primer 4 (formula): simetrična izraza treh ničel z e₁, e₂, e₃.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer4-formula
besedilo: »$x_1^2 + x_2^2 + x_3^2 = e_1^2 - 2e_2$; $\dfrac{1}{x_1} + \dfrac{1}{x_2} + \dfrac{1}{x_3} = \dfrac{e_2}{e_3}$« -/
theorem primer4_formula {x₁ x₂ x₃ e₁ e₂ e₃ : F} (h1 : e₁ = x₁ + x₂ + x₃) (h2 : e₂ = x₁ * x₂ + x₂ * x₃ + x₃ * x₁)
    (h3 : e₃ = x₁ * x₂ * x₃) (h0 : e₃ ≠ 0) :
    x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 = e₁ ^ 2 - 2 * e₂ ∧ 1 / x₁ + 1 / x₂ + 1 / x₃ = e₂ / e₃ := by
  subst h1 h2 h3
  have n3 := right_ne_zero_of_mul h0
  have n12 := left_ne_zero_of_mul h0
  have n1 := left_ne_zero_of_mul n12
  have n2 := right_ne_zero_of_mul n12
  exact ⟨by ring, by field_simp; ring⟩

example := primer4_formula (F := ℝ) (x₁ := 1) (x₂ := 2) (x₃ := 3) (e₁ := 6) (e₂ := 11) (e₃ := 6)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vsak moničen kubični polinom ima v ℂ tri ničle.
pomozno -/
theorem obstajajo_nicle (b c d : ℂ) : ∃ x₁ x₂ x₃, nicle3 1 b c d x₁ x₂ x₃ := by
  have hdeg : (X ^ 3 + C b * X ^ 2 + C c * X + C d : ℂ[X]).degree = 3 := by compute_degree!
  obtain ⟨r, hr⟩ := IsAlgClosed.exists_root (X ^ 3 + C b * X ^ 2 + C c * X + C d : ℂ[X]) (by rw [hdeg]; decide)
  have hr' : r ^ 3 + b * r ^ 2 + c * r + d = 0 := by simpa [IsRoot] using hr
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq ((b + r) ^ 2 - 4 * (c + (b + r) * r)) (n := 2) (by norm_num)
  refine ⟨r, (-(b + r) + s) / 2, (-(b + r) - s) / 2, fun x => ?_⟩
  linear_combination hr' + (x - r) / 4 * hs

/-- Primer 4, korak 1: ničle x³ − 2x² − 3x + 1.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer4-vieta
besedilo: »Vieta: $e_1 = 2$, $e_2 = -3$, $e_3 = -1$.« -/
theorem primer4_vieta {x₁ x₂ x₃ : ℂ} (h : nicle3 1 (-2) (-3) 1 x₁ x₂ x₃) :
    x₁ + x₂ + x₃ = 2 ∧ x₁ * x₂ + x₂ * x₃ + x₃ * x₁ = -3 ∧ x₁ * x₂ * x₃ = -1 := by
  obtain ⟨h1, h2, h3⟩ := vieta3 one_ne_zero h
  exact ⟨by rw [h1]; norm_num, by rw [h2]; norm_num, by rw [h3]; norm_num⟩

example := primer4_vieta (obstajajo_nicle (-2) (-3) 1).choose_spec.choose_spec.choose_spec

/-- Primer 4, korak 2.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer4-kvadrati
besedilo: »Vsota kvadratov: $2^2 - 2 \cdot (-3) = 10$.« -/
theorem primer4_kvadrati {x₁ x₂ x₃ : ℂ} (h : nicle3 1 (-2) (-3) 1 x₁ x₂ x₃) :
    x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 = 2 ^ 2 - 2 * (-3) ∧ (2 : ℂ) ^ 2 - 2 * (-3) = 10 := by
  obtain ⟨h1, h2, -⟩ := primer4_vieta h
  exact ⟨by rw [vsota_kvadratov_treh, h1, h2], by norm_num⟩

example := primer4_kvadrati (obstajajo_nicle (-2) (-3) 1).choose_spec.choose_spec.choose_spec

/-- Primer 4, rešitev.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer4-obratne
besedilo: »Skupni imenovalec je $e_3$, števec je $x_2 x_3 + x_1 x_3 + x_1 x_2 = e_2$. Torej $\frac{e_2}{e_3} = \frac{-3}{-1} = 3$.« -/
theorem primer4_obratne {x₁ x₂ x₃ : ℂ} (h : nicle3 1 (-2) (-3) 1 x₁ x₂ x₃) :
    1 / x₁ + 1 / x₂ + 1 / x₃ = (x₂ * x₃ + x₁ * x₃ + x₁ * x₂) / (x₁ * x₂ * x₃) ∧
      x₂ * x₃ + x₁ * x₃ + x₁ * x₂ = -3 ∧ x₁ * x₂ * x₃ = -1 ∧ 1 / x₁ + 1 / x₂ + 1 / x₃ = -3 / -1 ∧
      (-3 : ℂ) / -1 = 3 := by
  obtain ⟨-, h2, h3⟩ := primer4_vieta h
  have h2' : x₂ * x₃ + x₁ * x₃ + x₁ * x₂ = -3 := by linear_combination h2
  have e := (primer4_formula rfl rfl rfl (by rw [h3]; norm_num : x₁ * x₂ * x₃ ≠ 0)).2
  exact ⟨by rw [e, h2, h2'], h2', h3, by rw [e, h2, h3], by norm_num⟩

example := primer4_obratne (obstajajo_nicle (-2) (-3) 1).choose_spec.choose_spec.choose_spec

/-- Primer 4: nobena od ničel polinoma x³ − 2x² − 3x + 1 ni celo število (cela ničla bi delila 1, ±1 pa nista ničli).
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#primer4-ni-celih
besedilo: »Ničle niso cela števila« -/
theorem primer4_ni_celih {x₁ x₂ x₃ : ℂ} (h : nicle3 1 (-2) (-3) 1 x₁ x₂ x₃) (k : ℤ) :
    x₁ ≠ k ∧ x₂ ≠ k ∧ x₃ ≠ k := by
  have hk : k ^ 3 - 2 * k ^ 2 - 3 * k + 1 ≠ 0 := by
    intro h
    have h1 : k ∣ 1 := ⟨-(k ^ 2 - 2 * k - 3), by linear_combination h⟩
    rcases Int.isUnit_iff.mp (isUnit_of_dvd_one h1) with rfl | rfl <;> norm_num at h
  have hk' : ((k : ℂ) - x₁) * (k - x₂) * (k - x₃) ≠ 0 := by
    have e : ((k : ℂ) - x₁) * (k - x₂) * (k - x₃) = ((k ^ 3 - 2 * k ^ 2 - 3 * k + 1 : ℤ) : ℂ) := by
      push_cast
      linear_combination -(h k)
    rw [e]
    exact_mod_cast hk
  refine ⟨?_, ?_, ?_⟩ <;> rintro rfl <;> simp at hk'

example := primer4_ni_celih (obstajajo_nicle (-2) (-3) 1).choose_spec.choose_spec.choose_spec

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: za x² − 7x + 3 je vsota 7; pri x v razpisu stoji minus vsota.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#napaka-predznak
besedilo: »Pravilno: $x_1 + x_2 = 7$. Pomagaj si z $(x - x_1)(x - x_2)$: pri $x$ stoji *minus* vsota.« -/
theorem napaka_predznak {x₁ x₂ : ℂ} (h : nicli2 1 (-7) 3 x₁ x₂) : x₁ + x₂ = 7 ∧ x₁ + x₂ ≠ -7 ∧
    ∀ x : ℂ, (x - x₁) * (x - x₂) = x ^ 2 + -(x₁ + x₂) * x + x₁ * x₂ := by
  have h1 := (primer1_vieta h).1
  exact ⟨h1, by rw [h1]; norm_num, fun x => by ring⟩

example := napaka_predznak (h := nicli37)

/-- Pogosta napaka: 2x² − 6x + 4 ima produkt ničel 2, ne 4.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#napaka-vodilni
besedilo: »Pri $2x^2 - 6x + 4$ je produkt ničel $\frac{4}{2} = 2$, ne $4$.« -/
theorem napaka_vodilni {x₁ x₂ : ℝ} (h : nicli2 2 (-6) 4 x₁ x₂) : x₁ * x₂ = 4 / 2 ∧ (4 : ℝ) / 2 = 2 ∧ x₁ * x₂ ≠ 4 := by
  have h1 := (vieta2 two_ne_zero h).2
  exact ⟨h1, by norm_num, by rw [h1]; norm_num⟩

example := napaka_vodilni (x₁ := 1) (x₂ := 2) (fun x => by ring)

/-- Pogosta napaka: razlika je dvojni produkt, enakost velja le, če je ena ničla 0.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#napaka-kvadrat-vsote
besedilo: »$x_1^2 + x_2^2$ ni $(x_1 + x_2)^2$. Manjka $-2x_1 x_2$; brez tega je rezultat napačen za dvojni produkt.« -/
theorem napaka_kvadrat_vsote (x₁ x₂ : ℂ) : (x₁ + x₂) ^ 2 + -2 * x₁ * x₂ = x₁ ^ 2 + x₂ ^ 2 ∧
    (x₁ ^ 2 + x₂ ^ 2 = (x₁ + x₂) ^ 2 ↔ x₁ = 0 ∨ x₂ = 0) := by
  refine ⟨by ring, ?_⟩
  rw [← mul_eq_zero]
  constructor <;> intro h
  · linear_combination (-1 / 2) * h
  · linear_combination (-2) * h

/-- Pogosta napaka: x + 1 = x − (−1), ostanek pri deljenju z x + 1 je p(−1); za p = x je p(1) napačen.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#napaka-ostanek
besedilo: »Pri deljenju z $x + 1$ je $x_0 = -1$, ker je $x + 1 = x - (-1)$. Vstaviti moraš $-1$, ne $1$.« -/
theorem napaka_ostanek : (X + C 1 : ℝ[X]) = X - C (-1) ∧
    (∀ p : ℝ[X], p %ₘ (X + C 1) = C (p.eval (-1))) ∧ (X : ℝ[X]) %ₘ (X + C 1) ≠ C ((X : ℝ[X]).eval 1) := by
  have h : (X + C 1 : ℝ[X]) = X - C (-1) := by simp
  have h2 : ∀ p : ℝ[X], p %ₘ (X + C 1) = C (p.eval (-1)) := fun p => by rw [h, modByMonic_X_sub_C_eq_C_eval]
  refine ⟨h, h2, fun e => ?_⟩
  rw [h2] at e
  have := C_injective e
  norm_num at this

/-- Pogosta napaka: realnih števil z vsoto 2 in produktom 5 ni; diskriminanta je −16.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#napaka-obstoj
besedilo: »Realni števili z vsoto $2$ in produktom $5$ ne obstajata: enačba $x^2 - 2x + 5 = 0$ ima diskriminanto $4 - 20 = -16 < 0$.« -/
theorem napaka_obstoj : (¬ ∃ x y : ℝ, x + y = 2 ∧ x * y = 5) ∧ (¬ ∃ x : ℝ, x ^ 2 - 2 * x + 5 = 0) ∧
    discrim (1 : ℝ) (-2) 5 = 4 - 20 ∧ (4 : ℝ) - 20 = -16 ∧ (-16 : ℝ) < 0 := by
  refine ⟨?_, ?_, by norm_num [discrim], by norm_num, by norm_num⟩
  · rintro ⟨x, y, h1, h2⟩
    have : y = 2 - x := by linarith
    rw [this] at h2
    nlinarith [sq_nonneg (x - 1)]
  · rintro ⟨x, h⟩
    nlinarith [sq_nonneg (x - 1)]

/-- Povzetek: faktorski izrek.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#povzetek-nicla
besedilo: »$x_0$ je ničla polinoma $p$, ko je $p(x_0) = 0$; to je natanko tedaj, ko $x - x_0$ deli $p(x)$.« -/
theorem povzetek_nicla (p : ℝ[X]) (x₀ : ℝ) : (p.IsRoot x₀ ↔ p.eval x₀ = 0) ∧ (p.eval x₀ = 0 ↔ X - C x₀ ∣ p) :=
  ⟨Iff.rfl, dvd_iff_isRoot.symm⟩

/-- Povzetek: izrek o ostanku.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#povzetek-ostanek
besedilo: »Izrek o ostanku: ostanek pri deljenju z $x - x_0$ je $p(x_0)$.« -/
theorem povzetek_ostanek (p : ℝ[X]) (x₀ : ℝ) : p %ₘ (X - C x₀) = C (p.eval x₀) := modByMonic_X_sub_C_eq_C_eval p x₀

/-- Povzetek: cela ničla.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#povzetek-cela-nicla
besedilo: »Cela ničla polinoma s celimi koeficienti deli prosti člen.« -/
theorem povzetek_cela_nicla {p : ℤ[X]} {x₀ : ℤ} (h : p.eval x₀ = 0) : x₀ ∣ p.coeff 0 := cela_nicla h

example := povzetek_cela_nicla (p := X - C 2) (x₀ := 2) (by simp)

/-- Povzetek: Vieta za kvadratni in kubični polinom.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#povzetek-vieta
besedilo: »Vieta za $ax^2 + bx + c$: $x_1 + x_2 = -\frac{b}{a}$, $x_1 x_2 = \frac{c}{a}$. Za kubični: $e_1 = -\frac{b}{a}$, $e_2 = \frac{c}{a}$, $e_3 = -\frac{d}{a}$.« -/
theorem povzetek_vieta {a : ℂ} (ha : a ≠ 0) (b c d x₁ x₂ x₃ : ℂ) :
    (nicli2 a b c x₁ x₂ → x₁ + x₂ = -(b / a) ∧ x₁ * x₂ = c / a) ∧
      (nicle3 a b c d x₁ x₂ x₃ →
        x₁ + x₂ + x₃ = -(b / a) ∧ x₁ * x₂ + x₂ * x₃ + x₃ * x₁ = c / a ∧ x₁ * x₂ * x₃ = -(d / a)) :=
  ⟨vieta2 ha, vieta3 ha⟩

example := (povzetek_vieta (a := 1) one_ne_zero (-6) 11 (-6) 1 2 3).2 (fun x => by ring)

/-- Povzetek: simetrična izraza dveh ničel z e₁ in e₂.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#povzetek-simetricni
besedilo: »Simetrične izraze zapiši z $e_1, e_2, e_3$: $x_1^2 + x_2^2 = e_1^2 - 2e_2$, $\frac{1}{x_1} + \frac{1}{x_2} = \frac{e_1}{e_2}$.« -/
theorem povzetek_simetricni {x₁ x₂ e₁ e₂ : F} (h1 : e₁ = x₁ + x₂) (h2 : e₂ = x₁ * x₂) (h0 : e₂ ≠ 0) :
    x₁ ^ 2 + x₂ ^ 2 = e₁ ^ 2 - 2 * e₂ ∧ 1 / x₁ + 1 / x₂ = e₁ / e₂ := by
  subst h1 h2
  exact ⟨by ring, vsota_obratnih (left_ne_zero_of_mul h0) (right_ne_zero_of_mul h0)⟩

example := povzetek_simetricni (F := ℝ) (x₁ := 2) (x₂ := 3) (e₁ := 5) (e₂ := 6) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: rekurzija za potenčne vsote (n ≥ 2).
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#povzetek-rekurzija
besedilo: »Potenčne vsote dobiš z rekurzijo $s_n = e_1 s_{n-1} - e_2 s_{n-2}$.« -/
theorem povzetek_rekurzija (x₁ x₂ : F) {n : ℕ} (hn : 2 ≤ n) :
    x₁ ^ n + x₂ ^ n =
      (x₁ + x₂) * (x₁ ^ (n - 1) + x₂ ^ (n - 1)) - x₁ * x₂ * (x₁ ^ (n - 2) + x₂ ^ (n - 2)) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact (potencne_vsote x₁ x₂).2.1 k

example := povzetek_rekurzija (F := ℝ) 2 3 (n := 2) (by norm_num)

/-- Vsakdanji primer: vsota 10 in produkt 21 (enačba x² − 10x + 21 = 0) data 3 in 7; x² − 5x + 6 = 0 ima rešitvi 2 in 3 z vsoto 5 in produktom 6.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#gredica
besedilo: »ko rešiš $x^2 - 5x + 6 = 0$ in dobiš $2$ in $3$, v sekundi preveriš, da je vsota $5$ in produkt $6$.« -/
theorem gredica (x : ℝ) : (x ^ 2 - 10 * x + 21 = 0 ↔ x = 3 ∨ x = 7) ∧ (3 : ℝ) + 7 = 10 ∧ (3 : ℝ) * 7 = 21 ∧
    (x ^ 2 - 5 * x + 6 = 0 ↔ x = 2 ∨ x = 3) ∧ (2 : ℝ) + 3 = 5 ∧ (2 : ℝ) * 3 = 6 := by
  refine ⟨?_, by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  · rw [show x ^ 2 - 10 * x + 21 = (x - 3) * (x - 7) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · rw [show x ^ 2 - 5 * x + 6 = (x - 2) * (x - 3) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-! ## Preveri se -/

/-- Ničli x² − 5x + 2 v ℂ.
pomozno -/
theorem nicli17 : nicli2 1 (-5) 2 ((-(-5) + ((√17 : ℝ) : ℂ)) / 2) ((-(-5) - ((√17 : ℝ) : ℂ)) / 2) :=
  nicli_iz_korena (by rw [koren_sq (by norm_num)]; norm_num)

/-- Preveri se: vsota kvadratov ničel x² − 5x + 2.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kviz-21
besedilo: »$x_1 + x_2 = 5$, $x_1 x_2 = 2$, zato $x_1^2 + x_2^2 = 25 - 4 = 21$.« -/
theorem kviz_21 {x₁ x₂ : ℂ} (h : nicli2 1 (-5) 2 x₁ x₂) :
    x₁ + x₂ = 5 ∧ x₁ * x₂ = 2 ∧ x₁ ^ 2 + x₂ ^ 2 = 25 - 4 ∧ (25 : ℂ) - 4 = 21 := by
  obtain ⟨h1, h2⟩ := vieta2 one_ne_zero h
  have h1 : x₁ + x₂ = 5 := by rw [h1]; norm_num
  have h2 : x₁ * x₂ = 2 := by rw [h2]; norm_num
  exact ⟨h1, h2, by linear_combination (x₁ + x₂ + 5) * h1 - 2 * h2, by norm_num⟩

example := kviz_21 (h := nicli17)

/-- Preveri se: 25 je kvadrat vsote, dvojni produkt je 4.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kviz-25
besedilo: »To je $(x_1 + x_2)^2$. Odšteti moraš še $2x_1 x_2 = 4$.« -/
theorem kviz_25 {x₁ x₂ : ℂ} (h : nicli2 1 (-5) 2 x₁ x₂) :
    (x₁ + x₂) ^ 2 = 25 ∧ 2 * x₁ * x₂ = 4 ∧ x₁ ^ 2 + x₂ ^ 2 = (x₁ + x₂) ^ 2 - 2 * x₁ * x₂ := by
  obtain ⟨h1, h2, -⟩ := kviz_21 h
  exact ⟨by rw [h1]; norm_num, by linear_combination 2 * h2, by ring⟩

example := kviz_25 (h := nicli17)

/-- Preveri se: 23 dobiš, če odšteješ le x₁x₂ = 2; dvojni produkt je 4.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kviz-23
besedilo: »Odštel si samo $x_1 x_2 = 2$, ne dvojnega produkta $4$.« -/
theorem kviz_23 {x₁ x₂ : ℂ} (h : nicli2 1 (-5) 2 x₁ x₂) :
    x₁ * x₂ = 2 ∧ (x₁ + x₂) ^ 2 - x₁ * x₂ = 23 ∧ 2 * x₁ * x₂ = 4 := by
  obtain ⟨h1, h2, -⟩ := kviz_21 h
  exact ⟨h2, by rw [h1, h2]; norm_num, by linear_combination 2 * h2⟩

example := kviz_23 (h := nicli17)

/-- Preveri se: zamenjava ničel spremeni predznak razlike (izraz se ohrani le pri x₁ = x₂), kvadrat razlike je e₁² − 4e₂.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kviz-simetricen
besedilo: »Zamenjava da $x_2 - x_1 = -(x_1 - x_2)$, torej se izraz spremeni. Simetričen je šele njegov kvadrat $(x_1 - x_2)^2 = e_1^2 - 4e_2$.« -/
theorem kviz_simetricen (x₁ x₂ : ℂ) : x₂ - x₁ = -(x₁ - x₂) ∧ (x₂ - x₁ = x₁ - x₂ ↔ x₁ = x₂) ∧
    (x₁ - x₂) ^ 2 = (x₂ - x₁) ^ 2 ∧ (x₁ - x₂) ^ 2 = (x₁ + x₂) ^ 2 - 4 * (x₁ * x₂) := by
  refine ⟨by ring, ⟨fun h => ?_, fun h => by rw [h]⟩, by ring, by ring⟩
  linear_combination (-1 / 2) * h

/-- Preveri se: pri x² + bx + c je vsota ničel −b; pri vsoti 4 je b = −4.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kviz-vsota-minus-b
besedilo: »Vsota ničel je $-b$, ne $b$. Pri vsoti $4$ je $b = -4$.« -/
theorem kviz_vsota_minus_b {b c x₁ x₂ : ℝ} (h : nicli2 1 b c x₁ x₂) :
    x₁ + x₂ = -b ∧ (x₁ + x₂ = 4 ↔ b = -4) := by
  have h1 : x₁ + x₂ = -b := by rw [(vieta2 one_ne_zero h).1, div_one]
  refine ⟨h1, ?_⟩
  rw [h1]
  constructor <;> intro h <;> linarith

example := kviz_vsota_minus_b (b := -4) (c := 0) (x₁ := 0) (x₂ := 4) (fun x => by ring)

/-- Preveri se: ničli −1 in 3 (x² − 2x − 3) po premiku za 1 postaneta 0 in 4; tedaj je b = −4, c = 0, polinom je x² − 4x.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kviz-premik
besedilo: »Ničli se premakneta z $-1$ in $3$ na $0$ in $4$. Nova vsota je $4 = -b$, nov produkt $0 = c$, polinom je $x^2 - 4x$.« -/
theorem kviz_premik (b c : ℝ) : nicli2 (1 : ℝ) (-2) (-3) (-1) 3 ∧ (-1 : ℝ) + 1 = 0 ∧ (3 : ℝ) + 1 = 4 ∧
    (nicli2 1 b c 0 4 ↔ 4 = -b ∧ 0 = c) ∧ (∀ x : ℝ, (x - 1) ^ 2 - 2 * (x - 1) - 3 = x ^ 2 - 4 * x) := by
  refine ⟨fun x => by ring, by norm_num, by norm_num, ⟨fun h => ?_, ?_⟩, fun x => by ring⟩
  · obtain ⟨h1, h2⟩ := koef2 h
    constructor <;> linarith
  · rintro ⟨h1, rfl⟩ x
    linear_combination x * h1

/-- Preveri se: ostanek x³ + 2x − 5 pri deljenju z x + 1.
trditev: MAT-TEK-SS/polinomi-in-vietove-formule#kviz-ostanek
besedilo: »$x + 1 = x - (-1)$, torej $x_0 = -1$. Pravilni ostanek je $p(-1) = -1 - 2 - 5 = -8$.« -/
theorem kviz_ostanek : (X + C 1 : ℝ[X]) = X - C (-1) ∧ (X ^ 3 + C 2 * X - C 5 : ℝ[X]) %ₘ (X + C 1) = C (-8) ∧
    (-1 : ℝ) ^ 3 + 2 * (-1) - 5 = -1 - 2 - 5 ∧ (-1 : ℝ) - 2 - 5 = -8 := by
  refine ⟨napaka_ostanek.1, ?_, by norm_num, by norm_num⟩
  rw [napaka_ostanek.2.1]
  congr 1
  simp
  norm_num

/-- Model: pri a ≠ 0 je `nicli2` natanko »množica rešitev enačbe je {x₁, x₂}« (dvojna ničla: x₁ = x₂), v poljubnem polju.
pomozno -/
theorem nicli2_iff_resitvi {a b c x₁ x₂ : F} (ha : a ≠ 0) :
    nicli2 a b c x₁ x₂ ↔ ∀ x, a * x ^ 2 + b * x + c = 0 ↔ x = x₁ ∨ x = x₂ := by
  refine ⟨nicli2_resitvi ha, fun h => ?_⟩
  have e1 := (h x₁).mpr (Or.inl rfl)
  have key : nicli2 a b c x₁ (-(b / a) - x₁) := fun x => by
    have hb : a * (b / a) = b := by field_simp
    linear_combination e1 + (x₁ - x) * hb
  rcases (h _).mp ((nicli2_resitvi ha key _).mpr (Or.inr rfl)) with h2 | h2
  · rw [h2] at key
    have := (nicli2_resitvi ha key x₂).mp ((h x₂).mpr (Or.inr rfl))
    rcases this with h3 | h3 <;> rw [h3] <;> exact key
  · rwa [h2] at key

example := (nicli2_iff_resitvi (F := ℝ) (a := 1) (b := -5) (c := 6) (x₁ := 2) (x₂ := 3) one_ne_zero).mp (fun x => by ring)

/-- Model: tri različne ničle kubičnega polinoma dajo `nicle3`.
pomozno -/
theorem nicle3_iz_resitev {a b c d x₁ x₂ x₃ : F} (h12 : x₁ ≠ x₂) (h13 : x₁ ≠ x₃) (h23 : x₂ ≠ x₃)
    (h1 : a * x₁ ^ 3 + b * x₁ ^ 2 + c * x₁ + d = 0) (h2 : a * x₂ ^ 3 + b * x₂ ^ 2 + c * x₂ + d = 0)
    (h3 : a * x₃ ^ 3 + b * x₃ ^ 2 + c * x₃ + d = 0) : nicle3 a b c d x₁ x₂ x₃ := by
  have e12 : a * (x₁ ^ 2 + x₁ * x₂ + x₂ ^ 2) + b * (x₁ + x₂) + c = 0 :=
    mul_left_cancel₀ (sub_ne_zero.mpr h12) (by linear_combination h1 - h2)
  have e13 : a * (x₁ ^ 2 + x₁ * x₃ + x₃ ^ 2) + b * (x₁ + x₃) + c = 0 :=
    mul_left_cancel₀ (sub_ne_zero.mpr h13) (by linear_combination h1 - h3)
  have hb : a * (x₁ + x₂ + x₃) + b = 0 :=
    mul_left_cancel₀ (sub_ne_zero.mpr h23) (by linear_combination e12 - e13)
  intro x
  linear_combination h1 + (x - x₁) * e12 + (x - x₁) * (x - x₂) * hb

example := nicle3_iz_resitev (F := ℝ) (a := 1) (b := -6) (c := 11) (d := -6) (x₁ := 1) (x₂ := 2) (x₃ := 3)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_TEK_SS.PolinomiInVietoveFormule
