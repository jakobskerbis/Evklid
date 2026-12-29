/-
vir: content/lessons/MAT-SS-3/vektorji-v-geometriji.md
sha256: 563b2f786cd218155d7981153df8138287f6d6cbd25e0257e47668d5d6359853
Model: točke in vektorji v ℝ² / ℝ³ (`EuclideanSpace`, `!₂[…]`) ali v poljubnem realnem vektorskem prostoru V
(točka = krajevni vektor); kolinearnost točk je Mathlibov `Collinear`; kolinearna/koplanarni vektorji =
linearno odvisni (enakovrednost z b⃗ = k a⃗ oziroma c⃗ = α a⃗ + β b⃗ je dokazana); »AD : DB = m : n« je
n·AD⃗ = m·DB⃗ (za m, n > 0 je to tudi razmerje dolžin, dokazano v normiranem prostoru). `Deli m n A B D` je: D je na
daljici AB (`segment`) in n·|AD| = m·|DB|; `NaTez A B C P`: P je na vseh treh težiščnicah; kolinearna oziroma koplanarni
vektorji z začetkom v isti točki so `Collinear {0, a, b}` oziroma `Coplanar {0, a, b, c}`. Uteži na gugalnici: ravnovesje je
vsota navorov n·DA⃗ + m·DB⃗ = 0⃗.
Ni v Leanu: uvodni zgodbi (kanal, taksist) in analogije (sok, dostavni dron, prijatelji, »težišče ni nujno najkrajša pot«;
kartonski trikotnik na konici svinčnika, dokazane so le tri enake uteži v ogliščih); risbe (dokazane so koordinate točk) in
simulacija (dokazani le prikazani vektorji); pojasnilo s svinčniki na mizi; pri Primeru 3 in Nalogi 3 je nekolinearnost
stranic (nedegeneriran paralelogram/trikotnik) predpostavka, ne izpeljava iz slike; Preveri se 2 (vrstni red korakov);
vprašanja, dani podatki, ponujeni odgovori, naslov vrstice »Delilno razmerje« v povzetku, seznam simbolov in točkovanje.
-/
module

public import Mathlib

public section

open scoped Affine

set_option linter.unusedSectionVars false

namespace Evklid.Lekcije.MAT_SS_3.VektorjiVGeometriji

/-- Ravnina ℝ² (vektor `!₂[x, y]`). -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)

/-- Prostor ℝ³ (vektor `!₂[x, y, z]`). -/
abbrev R3 := EuclideanSpace ℝ (Fin 3)

/-- Pomožno (Razlaga, AB⃗ = r⃗_B − r⃗_A in računi): vsota po komponentah v ravnini.
pomozno -/
theorem v2_add (a₁ a₂ b₁ b₂ : ℝ) : (!₂[a₁, a₂] : R2) + !₂[b₁, b₂] = !₂[a₁ + b₁, a₂ + b₂] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: razlika po komponentah v ravnini (AB⃗ = r⃗_B − r⃗_A).
pomozno -/
theorem v2_sub (a₁ a₂ b₁ b₂ : ℝ) : (!₂[a₁, a₂] : R2) - !₂[b₁, b₂] = !₂[a₁ - b₁, a₂ - b₂] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: večkratnik po komponentah v ravnini.
pomozno -/
theorem v2_smul (k a₁ a₂ : ℝ) : k • (!₂[a₁, a₂] : R2) = !₂[k * a₁, k * a₂] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: vektorja v ravnini sta enaka natanko tedaj, ko se ujemata po komponentah.
pomozno -/
theorem v2_eq {a₁ a₂ b₁ b₂ : ℝ} : (!₂[a₁, a₂] : R2) = !₂[b₁, b₂] ↔ a₁ = b₁ ∧ a₂ = b₂ := by
  constructor
  · intro h; exact ⟨by simpa using congrArg (fun v : R2 => v 0) h, by simpa using congrArg (fun v : R2 => v 1) h⟩
  · rintro ⟨rfl, rfl⟩; rfl

/-- Pomožno: vsota po komponentah v prostoru.
pomozno -/
theorem v3_add (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) : (!₂[a₁, a₂, a₃] : R3) + !₂[b₁, b₂, b₃] = !₂[a₁ + b₁, a₂ + b₂, a₃ + b₃] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: razlika po komponentah v prostoru.
pomozno -/
theorem v3_sub (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) : (!₂[a₁, a₂, a₃] : R3) - !₂[b₁, b₂, b₃] = !₂[a₁ - b₁, a₂ - b₂, a₃ - b₃] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: večkratnik po komponentah v prostoru.
pomozno -/
theorem v3_smul (k a₁ a₂ a₃ : ℝ) : k • (!₂[a₁, a₂, a₃] : R3) = !₂[k * a₁, k * a₂, k * a₃] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: vektorja v prostoru sta enaka natanko tedaj, ko se ujemata po komponentah.
pomozno -/
theorem v3_eq {a₁ a₂ a₃ b₁ b₂ b₃ : ℝ} : (!₂[a₁, a₂, a₃] : R3) = !₂[b₁, b₂, b₃] ↔ a₁ = b₁ ∧ a₂ = b₂ ∧ a₃ = b₃ := by
  constructor
  · intro h
    exact ⟨by simpa using congrArg (fun v : R3 => v 0) h, by simpa using congrArg (fun v : R3 => v 1) h,
      by simpa using congrArg (fun v : R3 => v 2) h⟩
  · rintro ⟨rfl, rfl, rfl⟩; rfl

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-! ## Splošna pravila (vektorski prostor V; točke so dane s krajevnimi vektorji) -/

/-- Vektorja v ravnini z neničelno determinanto a₁b₂ − a₂b₁ sta neodvisna.
pomozno -/
theorem v2_neodv {a₁ a₂ b₁ b₂ : ℝ} (h : a₁ * b₂ - a₂ * b₁ ≠ 0) : LinearIndependent ℝ ![(!₂[a₁, a₂] : R2), !₂[b₁, b₂]] := by
  rw [LinearIndependent.pair_iff]; intro s t e; rw [v2_smul, v2_smul, v2_add] at e
  have e' : (!₂[s * a₁ + t * b₁, s * a₂ + t * b₂] : R2) = !₂[0, 0] := by rw [e]; ext i; fin_cases i <;> rfl
  obtain ⟨e1, e2⟩ := v2_eq.1 e'
  exact ⟨(mul_eq_zero.1 (by linear_combination b₂ * e1 - b₁ * e2 : s * (a₁ * b₂ - a₂ * b₁) = 0)).resolve_right h,
    (mul_eq_zero.1 (by linear_combination a₁ * e2 - a₂ * e1 : t * (a₁ * b₂ - a₂ * b₁) = 0)).resolve_right h⟩

/-- Vektorja v prostoru z a₁b₂ − a₂b₁ ≠ 0 sta neodvisna.
pomozno -/
theorem v3_neodv {a₁ a₂ a₃ b₁ b₂ b₃ : ℝ} (h : a₁ * b₂ - a₂ * b₁ ≠ 0) : LinearIndependent ℝ ![(!₂[a₁, a₂, a₃] : R3), !₂[b₁, b₂, b₃]] := by
  rw [LinearIndependent.pair_iff]; intro s t e; rw [v3_smul, v3_smul, v3_add] at e
  have e' : (!₂[s * a₁ + t * b₁, s * a₂ + t * b₂, s * a₃ + t * b₃] : R3) = !₂[0, 0, 0] := by
    rw [e]; ext i; fin_cases i <;> rfl
  obtain ⟨e1, e2, -⟩ := v3_eq.1 e'
  exact ⟨(mul_eq_zero.1 (by linear_combination b₂ * e1 - b₁ * e2 : s * (a₁ * b₂ - a₂ * b₁) = 0)).resolve_right h,
    (mul_eq_zero.1 (by linear_combination a₁ * e2 - a₂ * e1 : t * (a₁ * b₂ - a₂ * b₁) = 0)).resolve_right h⟩

/-- Stranici AB⃗ in AC⃗ trikotnika v ravnini z neničelno determinanto sta neodvisni.
pomozno -/
theorem tri2 {a₁ a₂ b₁ b₂ c₁ c₂ : ℝ} (h : (b₁ - a₁) * (c₂ - a₂) - (b₂ - a₂) * (c₁ - a₁) ≠ 0) :
    LinearIndependent ℝ ![(!₂[b₁, b₂] : R2) - !₂[a₁, a₂], !₂[c₁, c₂] - !₂[a₁, a₂]] := by
  rw [v2_sub, v2_sub]; exact v2_neodv h

/-- Razlaga 1 in Povzetek: vektorji v, ki se dajo zapisati kot linearna kombinacija α a⃗ + β b⃗, so natanko vektorji
linearne ogrinjače {a⃗, b⃗} (najmanjšega podprostora, ki vsebuje a⃗ in b⃗).
trditev: MAT-SS-3/vektorji-v-geometriji#linearna-kombinacija
besedilo: »$$\vec v = \alpha\,\vec a + \beta\,\vec b$$« -/
theorem linearna_kombinacija (a b v : V) : (∃ α β : ℝ, v = α • a + β • b) ↔ v ∈ Submodule.span ℝ ({a, b} : Set V) := by
  rw [Submodule.mem_span_pair]; exact ⟨fun ⟨α, β, h⟩ => ⟨α, β, h.symm⟩, fun ⟨α, β, h⟩ => ⟨α, β, h.symm⟩⟩

/-- Razlaga 2: ničelni vektor je kolinearen z vsakim (0⃗ = 0·a⃗); AB⃗ = r⃗_B − r⃗_A je edini vektor, ki A premakne v B.
trditev: MAT-SS-3/vektorji-v-geometriji#nicelni-in-ab
besedilo: »Ničelni vektor $\vec 0$ je kolinearen z vsakim vektorjem. Za točke potrebujemo vektor med njima. **Krajevni vektor** $\vec r_A = \overrightarrow{OA}$ kaže iz izhodišča v točko $A$; njegove komponente so koordinate točke. Vektor od $A$ do $B$ je razlika: $$\overrightarrow{AB} = \vec r_B - \vec r_A$$« -/
theorem nicelni_in_AB (a A B v : V) : (0 : V) = (0:ℝ) • a ∧ (A + v = B ↔ v = B - A) :=
  ⟨(zero_smul ℝ a).symm, ⟨fun h => by rw [← h]; abel, fun h => by rw [h]; abel⟩⟩

/-- Razlaga 2: krajevni vektor OA⃗ (O je izhodišče) ima iste komponente kot točka A (v ravnini in prostoru), vektor, ki
A premakne v B, pa je natanko razlika B − A.
trditev: MAT-SS-3/vektorji-v-geometriji#krajevni-vektor
besedilo: »**Krajevni vektor** $\vec r_A = \overrightarrow{OA}$ kaže iz izhodišča v točko $A$; njegove komponente so koordinate točke. Vektor od $A$ do $B$ je razlika:« -/
theorem krajevni_vektor : (∀ x y : ℝ, (!₂[x, y] : R2) - !₂[0, 0] = !₂[x, y]) ∧ (∀ x y z : ℝ, (!₂[x, y, z] : R3) - !₂[0, 0, 0] = !₂[x, y, z]) ∧
    ∀ A B v : V, A + v = B ↔ v = B - A :=
  ⟨fun x y => by rw [v2_sub]; simp, fun x y z => by rw [v3_sub]; simp, fun A B v => (nicelni_in_AB v A B v).2⟩

/-- Razlaga 2: v afinem prostoru je pri vsakem izhodišču O vektor AB⃗ = OB⃗ − OA⃗ = r⃗_B − r⃗_A.
trditev: MAT-SS-3/vektorji-v-geometriji#ab-razlika
besedilo: »$$\overrightarrow{AB} = \vec r_B - \vec r_A$$« -/
theorem ab_razlika {P : Type*} [AddTorsor V P] (O A B : P) : B -ᵥ A = (B -ᵥ O) - (A -ᵥ O) :=
  (vsub_sub_vsub_cancel_right B A O).symm

/-- Razlaga 2 in Povzetek: za A ≠ B ležijo A, B, C na isti premici natanko tedaj, ko je AC⃗ = k·AB⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#tocke-na-premici
besedilo: »Točke $A$, $B$ in $C$ ležijo na isti premici natanko tedaj, ko sta $\overrightarrow{AB}$ in $\overrightarrow{AC}$ kolinearna.« -/
theorem tocke_na_premici (A B C : V) (hAB : A ≠ B) : Collinear ℝ ({A, B, C} : Set V) ↔ ∃ k : ℝ, C - A = k • (B - A) := by
  rw [collinear_iff_of_mem (Set.mem_insert A _)]
  constructor
  · rintro ⟨v, hv⟩; obtain ⟨rB, hB⟩ := hv B (by simp)
    obtain ⟨rC, hC⟩ := hv C (by simp)
    rw [vadd_eq_add] at hB hC; have hr : rB ≠ 0 := by rintro rfl; simp at hB; exact hAB hB.symm
    refine ⟨rC / rB, ?_⟩
    rw [hB, hC, add_sub_cancel_right, add_sub_cancel_right, smul_smul, div_mul_cancel₀ _ hr]
  · rintro ⟨k, hk⟩; refine ⟨B - A, fun p hp => ?_⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    rcases hp with rfl | rfl | rfl
    · exact ⟨0, by simp⟩
    · exact ⟨1, by simp⟩
    · exact ⟨k, by rw [vadd_eq_add, ← hk]; abel⟩
example :=
  have w : (!₂[1, 2] : R2) ≠ (!₂[4, 4]) := by rw [Ne, v2_eq]; norm_num
  tocke_na_premici (hAB := w)

/-- Razlaga 4 in Povzetek (višja raven): n vektorjev je linearno odvisnih natanko tedaj, ko njihova
ogrinjača ni n-razsežna (dva sta odvisna ⇔ ležita na eni premici skozi O, razsežnost ≤ 1, torej sta
kolinearna; trije ⇔ ležijo v eni ravnini, razsežnost ≤ 2, torej so koplanarni).
trditev: MAT-SS-3/vektorji-v-geometriji#odvisni-iff-razseznost
besedilo: »Dva vektorja sta odvisna natanko tedaj, ko sta kolinearna. Trije so odvisni natanko tedaj, ko so koplanarni:« -/
theorem odvisni_iff_razseznost (n : ℕ) (v : Fin n → V) : ¬ LinearIndependent ℝ v ↔ Set.finrank ℝ (Set.range v) < n := by
  rw [linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin]; have := finrank_range_le_card (R := ℝ) v; rw [Fintype.card_fin] at this
  omega

/-- Razlaga 2 in 4: dva vektorja sta linearno odvisna natanko tedaj, ko je eden večkratnik drugega
(b⃗ = k a⃗ ali a⃗ = k b⃗; za a⃗ ≠ 0⃗ je to b⃗ = k a⃗).
trditev: MAT-SS-3/vektorji-v-geometriji#dva-odvisna
besedilo: »Dva vektorja sta odvisna natanko tedaj, ko sta kolinearna.« -/
theorem dva_odvisna (a b : V) : ¬ LinearIndependent ℝ ![a, b] ↔ (∃ k : ℝ, b = k • a) ∨ (∃ k : ℝ, a = k • b) := by
  rw [LinearIndependent.pair_iff]
  push Not
  constructor
  · rintro ⟨s, t, h, hst⟩
    by_cases ht : t = 0
    · subst ht; have hs : s ≠ 0 := fun hs => hst hs rfl
      right; refine ⟨0, ?_⟩
      simp only [zero_smul, add_zero] at h; rw [zero_smul]; exact (smul_eq_zero.1 h).resolve_left hs
    · left; refine ⟨-s / t, ?_⟩
      have : t • b = -(s • a) := by rw [eq_neg_iff_add_eq_zero, add_comm]; exact h
      calc b = t⁻¹ • (t • b) := by rw [smul_smul, inv_mul_cancel₀ ht, one_smul]
        _ = (-s / t) • a := by rw [this, smul_neg, smul_smul, ← neg_smul]; congr 1; field_simp
  · rintro (⟨k, rfl⟩ | ⟨k, rfl⟩)
    · exact ⟨k, -1, by rw [smul_smul, neg_one_mul, neg_smul, add_neg_cancel], fun _ => by norm_num⟩
    · exact ⟨-1, k, by rw [smul_smul, neg_one_mul, neg_smul, neg_add_cancel], fun h => by norm_num at h⟩

/-- Točka C je na premici skozi A in B natanko tedaj, ko je AC⃗ = k·AB⃗.
pomozno -/
theorem premica_iff (A B C : V) : C ∈ line[ℝ, A, B] ↔ ∃ k : ℝ, C - A = k • (B - A) := by
  have := vadd_left_mem_affineSpan_pair (k := ℝ) (p₁ := A) (p₂ := B) (v := C - A); rw [vadd_eq_add, sub_add_cancel] at this
  rw [this]; simp only [eq_comm, vsub_eq_sub]

/-- Točke 0, a⃗, b⃗ so na eni premici natanko tedaj, ko sta a⃗ in b⃗ linearno odvisna.
pomozno -/
theorem kolinearna_iff (a b : V) : Collinear ℝ ({0, a, b} : Set V) ↔ ¬ LinearIndependent ℝ ![a, b] := by
  rw [dva_odvisna]
  by_cases ha : a = 0
  · subst ha; exact ⟨fun _ => Or.inr ⟨0, (zero_smul ℝ b).symm⟩, fun _ => by simpa using collinear_pair ℝ 0 b⟩
  · rw [tocke_na_premici 0 a b (Ne.symm ha), sub_zero, sub_zero]; refine ⟨Or.inl, ?_⟩
    rintro (h | ⟨k, hk⟩)
    · exact h
    · have hk0 : k ≠ 0 := by rintro rfl; exact ha (by rw [hk, zero_smul])
      exact ⟨k⁻¹, by rw [hk, smul_smul, inv_mul_cancel₀ hk0, one_smul]⟩

/-- Stranici AB⃗ in AC⃗ sta neodvisni natanko tedaj, ko A, B, C niso na eni premici.
pomozno -/
theorem trikotnik_iff (A B C : V) : LinearIndependent ℝ ![B - A, C - A] ↔ ¬ Collinear ℝ ({A, B, C} : Set V) := by
  rw [← not_iff_not, not_not, ← kolinearna_iff]
  by_cases h : A = B
  · subst h; simp [collinear_pair]
  · rw [tocke_na_premici A B C h, tocke_na_premici 0 _ _ (sub_ne_zero.2 (Ne.symm h)).symm, sub_zero, sub_zero]

/-- Razlaga 2: a⃗ in b⃗ (z začetkom v isti točki 0) ležita na isti premici natanko tedaj, ko je eden večkratnik drugega;
za a⃗ ≠ 0⃗ natanko tedaj, ko je b⃗ = k a⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#kolinearna-veckratnik
besedilo: »$$\vec b = k\,\vec a$$« -/
theorem kolinearna_veckratnik (a b : V) : (Collinear ℝ ({0, a, b} : Set V) ↔ (∃ k : ℝ, b = k • a) ∨ ∃ k : ℝ, a = k • b) ∧
    (a ≠ 0 → (Collinear ℝ ({0, a, b} : Set V) ↔ ∃ k : ℝ, b = k • a)) := by
  refine ⟨by rw [kolinearna_iff, dva_odvisna], fun ha => ?_⟩
  rw [tocke_na_premici 0 a b (Ne.symm ha), sub_zero, sub_zero]
example := (kolinearna_veckratnik (!₂[2, 1] : R2) (!₂[6, 3])).2 (fun h => by
  have := congrArg (fun v : R2 => v 1) h; simp at this)

/-- Razlaga 3 in Ustno vprašanje 1: če a⃗, b⃗ nista kolinearna (sta neodvisna), so a⃗, b⃗, c⃗ koplanarni (odvisni)
natanko tedaj, ko je c⃗ = α a⃗ + β b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#koplanarni
besedilo: »Dva nekolinearna vektorja $\vec a$ in $\vec b$ določata ravnino. Vektor $\vec c$ leži v njej natanko tedaj, ko je njuna linearna kombinacija: $$\vec c = \alpha\,\vec a + \beta\,\vec b$$« -/
theorem koplanarni (a b c : V) (hab : LinearIndependent ℝ ![a, b]) : ¬ LinearIndependent ℝ ![a, b, c] ↔ ∃ α β : ℝ, c = α • a + β • b := by
  rw [Fintype.not_linearIndependent_iff]
  constructor
  · rintro ⟨g, hg, i, hi⟩
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at hg
    have h2 : g 2 ≠ 0 := by
      intro h2; rw [h2, zero_smul, add_zero] at hg; have := LinearIndependent.pair_iff.1 hab (g 0) (g 1) hg
      fin_cases i <;> simp_all
    refine ⟨-g 0 / g 2, -g 1 / g 2, ?_⟩
    have : g 2 • c = -(g 0 • a + g 1 • b) := by
      rw [eq_neg_iff_add_eq_zero, add_comm]; exact hg
    calc c = (g 2)⁻¹ • (g 2 • c) := by rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
      _ = (-g 0 / g 2) • a + (-g 1 / g 2) • b := by
        rw [this, smul_neg, smul_add, smul_smul, smul_smul, neg_add, ← neg_smul, ← neg_smul]
        congr 2 <;> field_simp
  · rintro ⟨k, m, rfl⟩; refine ⟨![k, m, -1], ?_, 2, by simp⟩
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    rw [neg_one_smul]; abel
example :=
  have w : LinearIndependent ℝ ![(!₂[1, 0, 2] : R3), (!₂[2, 1, -1])] := v3_neodv (by norm_num)
  koplanarni (hab := w)

/-- Točke 0, a⃗, b⃗, c⃗ so v eni ravnini natanko tedaj, ko so a⃗, b⃗, c⃗ linearno odvisni.
pomozno -/
theorem koplanarna_iff (a b c : V) : Coplanar ℝ ({0, a, b, c} : Set V) ↔ ¬ LinearIndependent ℝ ![a, b, c] := by
  have := finiteDimensional_vectorSpan_of_finite ℝ (Set.toFinite ({0, a, b, c} : Set V))
  have e : vectorSpan ℝ ({0, a, b, c} : Set V) = Submodule.span ℝ (Set.range ![a, b, c]) := by
    rw [vectorSpan_eq_span_vsub_set_right ℝ (Set.mem_insert 0 _)]
    have : Set.range ![a, b, c] = {a, b, c} := by
      ext x; simp [eq_comm]; tauto
    rw [this]; simp [Submodule.span_insert_zero]
  rw [odvisni_iff_razseznost, coplanar_iff_finrank_le_two, e, Set.finrank]
  omega

/-- Razlaga 3: nekolinearna a⃗, b⃗ določata ravnino; c⃗ leži v njej (0, a⃗, b⃗, c⃗ so v eni ravnini) natanko tedaj, ko je c⃗ = α a⃗ + β b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#ravnina-kombinacija
besedilo: »$$\vec c = \alpha\,\vec a + \beta\,\vec b$$« -/
theorem ravnina_kombinacija (a b c : V) (h : ¬ Collinear ℝ ({0, a, b} : Set V)) :
    Coplanar ℝ ({0, a, b, c} : Set V) ↔ ∃ α β : ℝ, c = α • a + β • b := by
  rw [kolinearna_iff, not_not] at h; rw [koplanarna_iff, koplanarni a b c h]
example := ravnina_kombinacija (!₂[1, 2, 0] : R3) (!₂[0, 1, 3]) (!₂[2, 7, 9]) (by rw [kolinearna_iff, not_not]; exact v3_neodv (by norm_num))

/-- Razlaga 4: sklep »α a⃗ + β b⃗ = 0⃗ ⇒ α = β = 0« velja natanko tedaj, ko a⃗ in b⃗ nista kolinearna.
trditev: MAT-SS-3/vektorji-v-geometriji#neodvisna-pogoj
besedilo: »$$\alpha\,\vec a + \beta\,\vec b = \vec 0 \;\Rightarrow\; \alpha = \beta = 0$$« -/
theorem neodvisna_pogoj (a b : V) : (∀ α β : ℝ, α • a + β • b = 0 → α = 0 ∧ β = 0) ↔ ¬ Collinear ℝ ({0, a, b} : Set V) := by
  rw [kolinearna_iff, not_not, LinearIndependent.pair_iff]
example := ((neodvisna_pogoj (!₂[2, 1] : R2) (!₂[1, 2])).2
  (by rw [kolinearna_iff, not_not]; exact v2_neodv (by norm_num))) 0 0 (by simp)

/-- Razlaga 3 in 4: v ravnini so trije (in štirje) vektorji vedno odvisni (vsi so koplanarni), v prostoru so štirje vedno odvisni.
trditev: MAT-SS-3/vektorji-v-geometriji#vedno-odvisni
besedilo: »**Trije** so v ravnini vedno odvisni, v prostoru neodvisni, če niso koplanarni. - **Štirje** so v ravnini in v prostoru vedno odvisni.« -/
theorem vedno_odvisni (u : Fin 3 → R2) (w : Fin 4 → R2) (z : Fin 4 → R3) :
    ¬ LinearIndependent ℝ u ∧ ¬ LinearIndependent ℝ w ∧ ¬ LinearIndependent ℝ z := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;> have := h.fintype_card_le_finrank <;> simp at this

/-- Razlaga 4 in Ustno vprašanje 2 (primerjava koeficientov): če sta a⃗, b⃗ neodvisna in
α a⃗ + β b⃗ = γ a⃗ + δ b⃗, je (α − γ)a⃗ + (β − δ)b⃗ = 0⃗ in zato α = γ, β = δ.
trditev: MAT-SS-3/vektorji-v-geometriji#primerjava-koeficientov
besedilo: »Ključna posledica: če sta $\vec a$ in $\vec b$ neodvisna in je $\alpha\vec a + \beta\vec b = \gamma\vec a + \delta\vec b$, potem je $\alpha = \gamma$ in $\beta = \delta$. Odštejemo namreč desno stran in dobimo $(\alpha - \gamma)\vec a + (\beta - \delta)\vec b = \vec 0$, kar je pri neodvisnih vektorjih mogoče le z ničelnima koeficientoma.« -/
theorem primerjava_koeficientov (a b : V) (h : LinearIndependent ℝ ![a, b]) (α β γ δ : ℝ) (he : α • a + β • b = γ • a + δ • b) :
    (α - γ) • a + (β - δ) • b = 0 ∧ α = γ ∧ β = δ := by
  have h0 : (α - γ) • a + (β - δ) • b = 0 := by
    rw [sub_smul, sub_smul]; rw [← sub_eq_zero] at he; rw [← he]; abel
  have := LinearIndependent.pair_iff.1 h _ _ h0; exact ⟨h0, by linarith [this.1], by linarith [this.2]⟩

/-- Premisli 2: pri b⃗ = 2a⃗ je 3a⃗ + 1·b⃗ = 5a⃗ + 0·b⃗ = 5a⃗, koeficienta pa sta različna (3 ≠ 5): pri odvisnih
vektorjih primerjava koeficientov ni dovoljena.
trditev: MAT-SS-3/vektorji-v-geometriji#premisli-odvisna
besedilo: »Pri odvisnih vektorjih se isti vektor zapiše na več načinov. Pri $\vec b = 2\vec a$ sta $3\vec a + 1\vec b$ in $5\vec a + 0\vec b$ oba enaka $5\vec a$, koeficienti pa so različni. Primerjava bi dala nesmisel $3 = 5$.« -/
theorem premisli_odvisna (a : V) : (3:ℝ) • a + (1:ℝ) • ((2:ℝ) • a) = (5:ℝ) • a ∧ (5:ℝ) • a + (0:ℝ) • ((2:ℝ) • a) = (5:ℝ) • a ∧ (3:ℝ) ≠ 5 := by
  refine ⟨?_, by simp, by norm_num⟩
  rw [one_smul, ← add_smul]; norm_num

/-- Razlaga 5 (delilno razmerje, višja raven): za m + n ≠ 0 je n·AD⃗ = m·DB⃗ natanko tedaj, ko je
r⃗_D = r⃗_A + m/(m + n)·(r⃗_B − r⃗_A), in to je r⃗_D = (n r⃗_A + m r⃗_B)/(m + n).
trditev: MAT-SS-3/vektorji-v-geometriji#delilno-razmerje
besedilo: »Točka $D$ na daljici $AB$ jo deli v razmerju $m : n$, če je $AD : DB = m : n$. Od $A$ do $D$ je torej $\frac{m}{m + n}$ poti, $\overrightarrow{AD} = \frac{m}{m+n}\overrightarrow{AB}$. Prištejemo $\vec r_A$, dobimo $\vec r_D = \vec r_A + \frac{m}{m+n}(\vec r_B - \vec r_A)$, in uredimo: $$\vec r_D = \frac{n\,\vec r_A + m\,\vec r_B}{m + n}$$« -/
theorem delilno_razmerje (A B D : V) (m n : ℝ) (hmn : m + n ≠ 0) : (n • (D - A) = m • (B - D) ↔ D = A + (m / (m + n)) • (B - A)) ∧
    A + (m / (m + n)) • (B - A) = (m + n)⁻¹ • (n • A + m • B) := by
  have key : A + (m / (m + n)) • (B - A) = (m + n)⁻¹ • (n • A + m • B) :=
    calc A + (m / (m + n)) • (B - A) = (m + n)⁻¹ • ((m + n) • A + m • (B - A)) := by
          rw [smul_add, smul_smul, inv_mul_cancel₀ hmn, one_smul, smul_smul, div_eq_inv_mul]
      _ = (m + n)⁻¹ • (n • A + m • B) := by congr 1; module
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, key⟩
  · rw [key]
    have : (m + n) • D = n • A + m • B := by
      rw [add_smul]; rw [smul_sub, smul_sub] at h
      calc m • D + n • D = n • D - n • A + n • A + m • D := by abel
        _ = m • B - m • D + n • A + m • D := by rw [h]
        _ = n • A + m • B := by abel
    rw [← this, smul_smul, inv_mul_cancel₀ hmn, one_smul]
  · rw [key] at h; have : (m + n) • D = n • A + m • B := by rw [h, smul_smul, mul_inv_cancel₀ hmn, one_smul]
    rw [smul_sub, smul_sub]; rw [add_smul] at this
    calc n • D - n • A = (m • D + n • D) - m • D - n • A := by abel
      _ = (n • A + m • B) - m • D - n • A := by rw [this]
      _ = m • B - m • D := by abel
example :=
  delilno_razmerje (0 : R2) 0 0 1 2 (by norm_num)

variable {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- Točka D na daljici AB jo deli v razmerju AD : DB = m : n (n·|AD| = m·|DB|). -/
def Deli (m n : ℝ) (A B D : W) : Prop := D ∈ segment ℝ A B ∧ n * ‖D - A‖ = m * ‖B - D‖

/-- P leži na vseh treh težiščnicah trikotnika ABC (oglišče – razpolovišče nasprotne stranice). -/
def NaTez (A B C P : W) : Prop := P ∈ segment ℝ A ((2:ℝ)⁻¹ • (B + C)) ∧ P ∈ segment ℝ B ((2:ℝ)⁻¹ • (C + A)) ∧
  P ∈ segment ℝ C ((2:ℝ)⁻¹ • (A + B))

/-- Daljica AB kot množica točk A + θ(B − A), 0 ≤ θ ≤ 1.
pomozno -/
theorem seg_iff (A B P : W) : P ∈ segment ℝ A B ↔ ∃ θ : ℝ, 0 ≤ θ ∧ θ ≤ 1 ∧ P = A + θ • (B - A) := by
  rw [segment_eq_image']; exact ⟨fun ⟨θ, ⟨h0, h1⟩, h⟩ => ⟨θ, h0, h1, h.symm⟩, fun ⟨θ, h0, h1, h⟩ => ⟨θ, ⟨h0, h1⟩, h.symm⟩⟩

/-- Delilna točka: AD : DB = m : n natanko tedaj, ko je D = A + m/(m + n)·(B − A).
pomozno -/
theorem deli_iff' {A B D : W} {m n : ℝ} (hm : 0 < m) (hn : 0 < n) : Deli m n A B D ↔ D = A + (m / (m + n)) • (B - A) := by
  have hmn : 0 < m + n := by positivity
  have e1 : ∀ θ : ℝ, 0 ≤ θ → ‖A + θ • (B - A) - A‖ = θ * ‖B - A‖ := fun θ h => by
    rw [add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg h]
  have e2 : ∀ θ : ℝ, θ ≤ 1 → ‖B - (A + θ • (B - A))‖ = (1 - θ) * ‖B - A‖ := fun θ h => by
    rw [show B - (A + θ • (B - A)) = (1 - θ) • (B - A) by module, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith)]
  unfold Deli; rw [seg_iff]
  constructor
  · rintro ⟨⟨θ, h0, h1, rfl⟩, h⟩; rw [e1 θ h0, e2 θ h1] at h
    by_cases hz : ‖B - A‖ = 0
    · rw [norm_eq_zero.1 hz, smul_zero, smul_zero]
    · have : n * θ = m * (1 - θ) := mul_right_cancel₀ hz (by linarith)
      rw [show θ = m / (m + n) by rw [eq_div_iff hmn.ne']; linarith]
  · intro h; have h0 : 0 ≤ m / (m + n) := by positivity
    have h1 : m / (m + n) ≤ 1 := by rw [div_le_one hmn]; linarith
    refine ⟨⟨_, h0, h1, h⟩, ?_⟩
    rw [h, e1 _ h0, e2 _ h1]; field_simp; ring

/-- Delilna točka: AD : DB = m : n natanko tedaj, ko je D = (nA + mB)/(m + n).
pomozno -/
theorem deli_iff {A B D : W} {m n : ℝ} (hm : 0 < m) (hn : 0 < n) : Deli m n A B D ↔ D = (m + n)⁻¹ • (n • A + m • B) := by
  rw [deli_iff' hm hn, (delilno_razmerje A B D m n (by positivity)).2]

/-- Točka je na vseh treh težiščnicah pravega trikotnika natanko tedaj, ko je (A + B + C)/3.
pomozno -/
theorem natez_iff {A B C P : W} (h : LinearIndependent ℝ ![B - A, C - A]) : NaTez A B C P ↔ P = (3:ℝ)⁻¹ • (A + B + C) := by
  unfold NaTez; rw [seg_iff, seg_iff, seg_iff]
  constructor
  · rintro ⟨⟨s, -, -, hs⟩, ⟨t, -, -, ht⟩, -⟩
    have he : (s / 2) • (B - A) + (s / 2) • (C - A) = (1 - t) • (B - A) + (t / 2) • (C - A) := by
      rw [show (s / 2) • (B - A) + (s / 2) • (C - A) = (A + s • ((2:ℝ)⁻¹ • (B + C) - A)) - A by module,
        show (1 - t) • (B - A) + (t / 2) • (C - A) = (B + t • ((2:ℝ)⁻¹ • (C + A) - B)) - A by module, ← hs, ← ht]
    obtain ⟨-, h1, h2⟩ := primerjava_koeficientov _ _ h _ _ _ _ he; rw [hs, show s = 2 / 3 by linarith]; module
  · rintro rfl; refine ⟨⟨2 / 3, ?_, ?_, ?_⟩, ⟨2 / 3, ?_, ?_, ?_⟩, ⟨2 / 3, ?_, ?_, ?_⟩⟩ <;> first | norm_num; done | module

/-- Razlaga 5: D na daljici AB z AD : DB = m : n (m, n > 0) je natanko D z AD⃗ = m/(m + n)·AB⃗, torej r⃗_D = r⃗_A + m/(m + n)·(r⃗_B − r⃗_A).
trditev: MAT-SS-3/vektorji-v-geometriji#delilna-tocka
besedilo: »Točka $D$ na daljici $AB$ jo deli v razmerju $m : n$, če je $AD : DB = m : n$. Od $A$ do $D$ je torej $\frac{m}{m + n}$ poti, $\overrightarrow{AD} = \frac{m}{m+n}\overrightarrow{AB}$. Prištejemo $\vec r_A$, dobimo $\vec r_D = \vec r_A + \frac{m}{m+n}(\vec r_B - \vec r_A)$« -/
theorem delilna_tocka (A B D : W) (m n : ℝ) (hm : 0 < m) (hn : 0 < n) :
    (D ∈ segment ℝ A B ∧ n * ‖D - A‖ = m * ‖B - D‖ ↔ D - A = (m / (m + n)) • (B - A)) ∧
    (D ∈ segment ℝ A B ∧ n * ‖D - A‖ = m * ‖B - D‖ ↔ D = A + (m / (m + n)) • (B - A)) := by
  have := deli_iff' (A := A) (B := B) (D := D) hm hn; exact ⟨this.trans (by rw [sub_eq_iff_eq_add']), this⟩
example := delilna_tocka (!₂[1, 1] : R2) (!₂[7, 4]) (!₂[3, 2]) 1 2 (by norm_num) (by norm_num)

/-- Razlaga 5 in Povzetek: AD : DB = m : n (m, n > 0) natanko tedaj, ko je r⃗_D = (n r⃗_A + m r⃗_B)/(m + n).
trditev: MAT-SS-3/vektorji-v-geometriji#delilna-formula
besedilo: »$$\vec r_D = \frac{n\,\vec r_A + m\,\vec r_B}{m + n}$$« -/
theorem delilna_formula (A B D : W) (m n : ℝ) (hm : 0 < m) (hn : 0 < n) :
    (D ∈ segment ℝ A B ∧ n * ‖D - A‖ = m * ‖B - D‖) ↔ D = (m + n)⁻¹ • (n • A + m • B) := deli_iff hm hn
example := delilna_formula (!₂[1, 1] : R2) (!₂[7, 4]) (!₂[3, 2]) 1 2 (by norm_num) (by norm_num)

/-- Razlaga 5: točka D = (nA + mB)/(m + n) je bližje A natanko tedaj, ko ima A večjo utež (m < n); pri m = n je D razpolovišče daljice AB.
trditev: MAT-SS-3/vektorji-v-geometriji#vecja-utez
besedilo: »Pazi na vrstni red: če je $D$ bližje $A$, ima $\vec r_A$ večjo utež, torej večji koeficient v števcu. Razpolovišče $S$ dobiš pri $m = n$:« -/
theorem vecja_utez (A B : W) (m n : ℝ) (hm : 0 < m) (hn : 0 < n) (hAB : A ≠ B) :
    (‖(m + n)⁻¹ • (n • A + m • B) - A‖ < ‖B - (m + n)⁻¹ • (n • A + m • B)‖ ↔ m < n) ∧ (m + m)⁻¹ • (m • A + m • B) = midpoint ℝ A B := by
  have hd := (delilno_razmerje A B A m n (by positivity)).2
  have hBA : 0 < ‖B - A‖ := norm_pos_iff.2 (sub_ne_zero.2 hAB.symm)
  refine ⟨?_, ?_⟩
  · rw [← hd, add_sub_cancel_left, show B - (A + (m / (m + n)) • (B - A)) = (n / (m + n)) • (B - A) by
      rw [show n / (m + n) = 1 - m / (m + n) by field_simp; ring]; module, norm_smul, norm_smul, Real.norm_eq_abs,
      Real.norm_eq_abs, abs_of_pos (by positivity), abs_of_pos (by positivity), mul_lt_mul_iff_left₀ hBA,
      div_lt_div_iff_of_pos_right (by positivity)]
  · rw [midpoint_eq_smul_add, ← smul_add, smul_smul, invOf_eq_inv]; congr 1; field_simp; norm_num
example := vecja_utez (!₂[1, 1] : R2) (!₂[7, 4]) 1 2 (by norm_num) (by norm_num) (by rw [Ne, v2_eq]; norm_num)

/-- Razlaga 5: S je razpolovišče daljice AB (na daljici in enako oddaljena od A in B) natanko tedaj, ko je r⃗_S = (r⃗_A + r⃗_B)/2.
trditev: MAT-SS-3/vektorji-v-geometriji#razpolovisce-formula
besedilo: »$$\vec r_S = \frac{\vec r_A + \vec r_B}{2}$$« -/
theorem razpolovisce_formula (A B S : W) : (S ∈ segment ℝ A B ∧ ‖S - A‖ = ‖B - S‖) ↔ S = (2:ℝ)⁻¹ • (A + B) := by
  have := deli_iff (A := A) (B := B) (D := S) one_pos one_pos; unfold Deli at this
  rw [one_mul, one_mul, one_smul, one_smul, one_add_one_eq_two] at this; exact this

/-- Razlaga 6: v trikotniku ABC (A, B, C niso na eni premici) imajo težiščnice natanko eno skupno točko T; T deli vsako v
razmerju 2 : 1 (daljši del ob oglišču). S = (A + B)/2 da r⃗_T = (r⃗_C + 2r⃗_S)/3 in 2r⃗_S = r⃗_A + r⃗_B.
trditev: MAT-SS-3/vektorji-v-geometriji#tezisce-razmerje
besedilo: »Težiščnica povezuje oglišče z razpoloviščem nasprotne stranice. Vse tri se sekajo v težišču $T$. Težišče deli vsako težiščnico v razmerju $2 : 1$, daljši del je ob oglišču. Na težiščnici $CS$, kjer je $S$ razpolovišče $AB$, je $CT : TS = 2 : 1$. Delilno razmerje da $\vec r_T = \frac{\vec r_C + 2\vec r_S}{3}$; vstavimo $2\vec r_S = \vec r_A + \vec r_B$:« -/
theorem tezisce_razmerje (A B C : W) (h : ¬ Collinear ℝ ({A, B, C} : Set W)) :
    (∃! T, NaTez A B C T) ∧ ∀ T S : W, NaTez A B C T → S = (2:ℝ)⁻¹ • (A + B) →
    Deli 2 1 A ((2:ℝ)⁻¹ • (B + C)) T ∧ Deli 2 1 B ((2:ℝ)⁻¹ • (C + A)) T ∧ Deli 2 1 C S T ∧ T = (3:ℝ)⁻¹ • (C + (2:ℝ) • S) ∧ (2:ℝ) • S = A + B := by
  have hn := natez_iff (P := (3:ℝ)⁻¹ • (A + B + C)) ((trikotnik_iff A B C).2 h)
  refine ⟨⟨_, hn.2 rfl, fun T hT => (natez_iff ((trikotnik_iff A B C).2 h)).1 hT⟩, fun T S hT hS => ?_⟩
  obtain rfl := (natez_iff ((trikotnik_iff A B C).2 h)).1 hT; subst hS
  refine ⟨(deli_iff two_pos one_pos).2 ?_, (deli_iff two_pos one_pos).2 ?_, (deli_iff two_pos one_pos).2 ?_,
    by module, by module⟩ <;> norm_num <;> module
example :=
  have h : LinearIndependent ℝ ![(!₂[7, 4] : R2) - (!₂[1, 1]), (!₂[4, 7]) - (!₂[1, 1])] := tri2 (by norm_num)
  (tezisce_razmerje _ _ _ ((trikotnik_iff _ _ _).1 h)).2 _ _ ((natez_iff h).2 rfl) rfl

/-- Razlaga 6: točka T leži na vseh treh težiščnicah trikotnika ABC natanko tedaj, ko je r⃗_T = (r⃗_A + r⃗_B + r⃗_C)/3.
trditev: MAT-SS-3/vektorji-v-geometriji#tezisce-formula
besedilo: »$$\vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3}$$« -/
theorem tezisce_formula (A B C T : W) (h : ¬ Collinear ℝ ({A, B, C} : Set W)) :
    NaTez A B C T ↔ T = (3:ℝ)⁻¹ • (A + B + C) := natez_iff ((trikotnik_iff A B C).2 h)
example := tezisce_formula (!₂[1, 1] : R2) (!₂[7, 4]) (!₂[4, 7]) (!₂[4, 4]) ((trikotnik_iff _ _ _).1 (tri2 (by norm_num)))

/-- Razlaga 5: razpolovišče (m = n) ima r⃗_S = (r⃗_A + r⃗_B)/2; razdalji v normiranem prostoru sta
|AD| = m/(m + n)|AB| in |DB| = n/(m + n)|AB|, zato je D bližje A (|AD| < |DB|) natanko pri m < n (r⃗_A ima večjo utež n).
trditev: MAT-SS-3/vektorji-v-geometriji#razpolovisce-in-blizina
besedilo: »Pazi na vrstni red: če je $D$ bližje $A$, ima $\vec r_A$ večjo utež, torej večji koeficient v števcu. Razpolovišče $S$ dobiš pri $m = n$: $$\vec r_S = \frac{\vec r_A + \vec r_B}{2}$$« -/
theorem razpolovisce_in_blizina {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W] (A B : W) (m n : ℝ) (hm : 0 < m) (hn : 0 < n) (hAB : A ≠ B) :
    A + (1 / (1 + 1) : ℝ) • (B - A) = (2:ℝ)⁻¹ • (A + B) ∧ ‖(A + (m / (m + n)) • (B - A)) - A‖ = m / (m + n) * ‖B - A‖ ∧
    ‖B - (A + (m / (m + n)) • (B - A))‖ = n / (m + n) * ‖B - A‖ ∧
    (‖(A + (m / (m + n)) • (B - A)) - A‖ < ‖B - (A + (m / (m + n)) • (B - A))‖ ↔ m < n) := by
  have hBA : 0 < ‖B - A‖ := norm_pos_iff.2 (sub_ne_zero.2 hAB.symm)
  have h1 : ‖(A + (m / (m + n)) • (B - A)) - A‖ = m / (m + n) * ‖B - A‖ := by
    rw [add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have h2 : ‖B - (A + (m / (m + n)) • (B - A))‖ = n / (m + n) * ‖B - A‖ := by
    have : B - (A + (m / (m + n)) • (B - A)) = (n / (m + n)) • (B - A) := by
      have e : (n / (m + n)) = 1 - m / (m + n) := by field_simp; ring
      rw [e, sub_smul, one_smul]; abel
    rw [this, norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]
  refine ⟨?_, h1, h2, ?_⟩
  · norm_num; module
  · rw [h1, h2, mul_lt_mul_iff_left₀ hBA, div_lt_div_iff_of_pos_right (by positivity)]
example :=
  have w : (0:ℝ) < 1 ∧ (0:ℝ) < 2 ∧ (!₂[1, 1] : R2) ≠ (!₂[7, 4]) := by
    refine ⟨by norm_num, by norm_num, ?_⟩; rw [Ne, v2_eq]; norm_num
  razpolovisce_in_blizina (hm := w.1) (hn := w.2.1) (hAB := w.2.2)

/-- Razlaga 6 in Ustno vprašanje 3 (težišče, višja raven): s S = (A + B)/2 je T = (C + 2S)/3 = (A + B + C)/3;
T leži na vseh treh težiščnicah in vsako deli v razmerju 2 : 1 (1·(T − X) = 2·(S_X − T) za vsako oglišče X in razpolovišče S_X nasprotne stranice).
trditev: MAT-SS-3/vektorji-v-geometriji#tezisce
besedilo: »Težišče deli vsako težiščnico v razmerju $2 : 1$, daljši del je ob oglišču. Na težiščnici $CS$, kjer je $S$ razpolovišče $AB$, je $CT : TS = 2 : 1$. Delilno razmerje da $\vec r_T = \frac{\vec r_C + 2\vec r_S}{3}$; vstavimo $2\vec r_S = \vec r_A + \vec r_B$: $$\vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3}$$« -/
theorem tezisce (A B C : V) : (3:ℝ)⁻¹ • (C + (2:ℝ) • ((2:ℝ)⁻¹ • (A + B))) = (3:ℝ)⁻¹ • (A + B + C) ∧
    (1:ℝ) • ((3:ℝ)⁻¹ • (A + B + C) - C) = (2:ℝ) • ((2:ℝ)⁻¹ • (A + B) - (3:ℝ)⁻¹ • (A + B + C)) ∧
    (1:ℝ) • ((3:ℝ)⁻¹ • (A + B + C) - A) = (2:ℝ) • ((2:ℝ)⁻¹ • (B + C) - (3:ℝ)⁻¹ • (A + B + C)) ∧
    (1:ℝ) • ((3:ℝ)⁻¹ • (A + B + C) - B) = (2:ℝ) • ((2:ℝ)⁻¹ • (C + A) - (3:ℝ)⁻¹ • (A + B + C)) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · simp only [smul_add, smul_sub, smul_smul, one_smul]; norm_num; module

/-- Razlaga 7: v paralelogramu ABCD (A, B, D niso na eni premici, C = B + AD⃗) sta a⃗ = AB⃗ in b⃗ = AD⃗ neodvisna; presečišče
S diagonal dosežemo po dveh poteh: AS⃗ = s·AC⃗ in AS⃗ = AB⃗ + t·BD⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#paralelogram-poti
besedilo: »V paralelogramu $ABCD$ vzemimo $\vec a = \overrightarrow{AB}$ in $\vec b = \overrightarrow{AD}$. Nista kolinearna, torej sta neodvisna. Presečišče diagonal $S$ dosežemo po dveh poteh.« -/
theorem paralelogram_poti (A B C D : W) (h : ¬ Collinear ℝ ({A, B, D} : Set W)) (hC : C - B = D - A) :
    LinearIndependent ℝ ![B - A, D - A] ∧ ∀ S : W, S ∈ segment ℝ A C → S ∈ segment ℝ B D →
    (∃ s : ℝ, S - A = s • ((B - A) + (D - A))) ∧ ∃ t : ℝ, S - A = (B - A) + t • ((D - A) - (B - A)) := by
  refine ⟨(trikotnik_iff A B D).2 h, fun S h1 h2 => ?_⟩
  rw [seg_iff] at h1 h2; obtain ⟨s, -, -, hs⟩ := h1; obtain ⟨t, -, -, ht⟩ := h2; obtain rfl : C = B + (D - A) := by rw [← hC]; abel
  exact ⟨⟨s, by rw [hs]; module⟩, ⟨t, by rw [ht]; module⟩⟩
example := (paralelogram_poti (!₂[0, 0] : R2) (!₂[6, 0]) (!₂[9, 3]) (!₂[3, 3])
  ((trikotnik_iff _ _ _).1 (tri2 (by norm_num))) (by rw [v2_sub, v2_sub]; norm_num)).2 (!₂[4.5, 1.5])
  ((seg_iff _ _ _).2 ⟨1 / 2, by norm_num, by norm_num, by rw [v2_sub, v2_smul, v2_add]; norm_num⟩)
  ((seg_iff _ _ _).2 ⟨1 / 2, by norm_num, by norm_num, by rw [v2_sub, v2_smul, v2_add]; norm_num⟩)

/-- Razlaga 7 (diagonali paralelograma, višja raven): pri neodvisnih a⃗ = AB⃗, b⃗ = AD⃗ je
s(a⃗ + b⃗) = (1 − t)a⃗ + t b⃗ natanko pri s = t = 1/2 (diagonali se razpolavljata; a⃗ + t(b⃗ − a⃗) = (1 − t)a⃗ + t b⃗).
trditev: MAT-SS-3/vektorji-v-geometriji#diagonali-paralelograma
besedilo: »Po diagonali $AC$: $\overrightarrow{AS} = s(\vec a + \vec b)$. Prek $B$ in po diagonali $BD$: $\overrightarrow{AS} = \vec a + t(\vec b - \vec a) = (1 - t)\vec a + t\,\vec b$. Primerjamo koeficiente: $s = 1 - t$ in $s = t$, zato $s = t = \frac{1}{2}$. Diagonali se razpolavljata.« -/
theorem diagonali_paralelograma (a b : V) (h : LinearIndependent ℝ ![a, b]) (s t : ℝ) : a + t • (b - a) = (1 - t) • a + t • b ∧
    (s • (a + b) = (1 - t) • a + t • b ↔ s = 1 / 2 ∧ t = 1 / 2) := by
  refine ⟨by rw [smul_sub, sub_smul, one_smul]; abel, ⟨fun he => ?_, fun ⟨hs, ht⟩ => ?_⟩⟩
  · rw [smul_add] at he; obtain ⟨-, h1, h2⟩ := primerjava_koeficientov a b h s s (1 - t) t he
    constructor <;> linarith
  · subst hs ht; rw [smul_add]; norm_num
example :=
  have w : LinearIndependent ℝ ![(!₂[1, 0] : R2), (!₂[0, 1])] := v2_neodv (by norm_num)
  diagonali_paralelograma (h := w)

/-! ## Razlaga: primeri na mreži -/

/-- Razlaga 1: OP⃗ = 2·(2, 1) + 1·(1, 2) = (5, 4) (pot čez (2, 1) in (4, 2)).
trditev: MAT-SS-3/vektorji-v-geometriji#linearna-kombinacija-mreza
besedilo: »Na mreži narišemo vektorja $\vec a = (2, 1)$ in $\vec b = (1, 2)$ z začetkom v izhodišču $O$. Do točke $P(5, 4)$ prideš z dvema korakoma $\vec a$ in enim korakom $\vec b$: Zapišemo $\overrightarrow{OP} = 2\vec a + 1\vec b$.« -/
theorem linearna_kombinacija_mreza : (2:ℝ) • (!₂[2, 1] : R2) + (1:ℝ) • !₂[1, 2] = !₂[5, 4] ∧ (!₂[2, 1] : R2) + !₂[2, 1] = !₂[4, 2] ∧
    (!₂[4, 2] : R2) + !₂[1, 2] = !₂[5, 4] := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [v2_smul, v2_add] <;> norm_num

/-- Razlaga 1: iz O(0, 0) prideš v P(5, 4) z m koraki a⃗ = (2, 1) in n koraki b⃗ = (1, 2) natanko pri m = 2, n = 1.
trditev: MAT-SS-3/vektorji-v-geometriji#mreza-koraki
besedilo: »Na mreži narišemo vektorja $\vec a = (2, 1)$ in $\vec b = (1, 2)$ z začetkom v izhodišču $O$. Do točke $P(5, 4)$ prideš z dvema korakoma $\vec a$ in enim korakom $\vec b$« -/
theorem mreza_koraki (m n : ℝ) : (!₂[0, 0] : R2) + (m • !₂[2, 1] + n • !₂[1, 2]) = !₂[5, 4] ↔ m = 2 ∧ n = 1 := by
  simp only [v2_smul, v2_add, v2_eq]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Razlaga 1: OP⃗ = P − O = (5, 4) = 2a⃗ + 1b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#mreza-op
besedilo: »Zapišemo $\overrightarrow{OP} = 2\vec a + 1\vec b$« -/
theorem mreza_op : (!₂[5, 4] : R2) - !₂[0, 0] = (2:ℝ) • !₂[2, 1] + (1:ℝ) • !₂[1, 2] := by
  simp only [v2_smul, v2_add, v2_sub]; norm_num

/-- Razlaga 1, simulacija: pri a⃗ = (2, 0), b⃗ = (4, 0) ostaneta a⃗ ± b⃗ na osi x; pri (3, 1), (1, 3) vsota (4, 4) ni večkratnik (3, 1).
trditev: MAT-SS-3/vektorji-v-geometriji#simulacija
besedilo: »Opazi, da rezultat vedno ostane na osi $x$. Pri paru »a (3, 1), b (1, 3)« pa vsota skoči s premice, na kateri leži $\vec a$.« -/
theorem simulacija : (!₂[2, 0] : R2) + !₂[4, 0] = !₂[6, 0] ∧ (!₂[2, 0] : R2) - !₂[4, 0] = !₂[-2, 0] ∧ ¬ ∃ k : ℝ, (!₂[4, 4] : R2) = k • !₂[3, 1] := by
  refine ⟨by rw [v2_add]; norm_num, by rw [v2_sub]; norm_num, ?_⟩
  rintro ⟨k, hk⟩; rw [v2_smul, v2_eq] at hk; obtain ⟨h1, h2⟩ := hk; linarith

/-- Razlaga 2: (6, 3) = 3·(2, 1) (kolinearna, k = 3), (1, 2) ni večkratnik (2, 1); za a⃗ ≠ 0⃗ v ravnini je
b⃗ = k a⃗ natanko tedaj, ko sta razmerji komponent enaki (a_x b_y = a_y b_x).
trditev: MAT-SS-3/vektorji-v-geometriji#kolinearnost-ravnina
besedilo: »Po komponentah to pomeni, da sta razmerji istoležnih komponent enaki. Vektorja $(2, 1)$ in $(6, 3)$ sta kolinearna, saj je $k = 3$. Vektorja $(2, 1)$ in $(1, 2)$ nista. Ničelni vektor $\vec 0$ je kolinearen z vsakim vektorjem.« -/
theorem kolinearnost_ravnina : (!₂[6, 3] : R2) = (3:ℝ) • !₂[2, 1] ∧ (¬ ∃ k : ℝ, (!₂[1, 2] : R2) = k • !₂[2, 1]) ∧
    ∀ a₁ a₂ b₁ b₂ : ℝ, (a₁ ≠ 0 ∨ a₂ ≠ 0) → ((∃ k : ℝ, (!₂[b₁, b₂] : R2) = k • !₂[a₁, a₂]) ↔ a₁ * b₂ = a₂ * b₁) := by
  refine ⟨by rw [v2_smul]; norm_num, ?_, fun a₁ a₂ b₁ b₂ ha => ?_⟩
  · rintro ⟨k, hk⟩; rw [v2_smul, v2_eq] at hk; obtain ⟨h1, h2⟩ := hk; linarith
  · simp only [v2_smul, v2_eq]
    constructor
    · rintro ⟨k, rfl, rfl⟩; ring
    · intro h
      rcases ha with ha | ha
      · exact ⟨b₁ / a₁, by field_simp, by field_simp; linarith⟩
      · exact ⟨b₂ / a₂, by field_simp; linarith, by field_simp⟩

/-- Premisli 1 in Pogoste napake: AB⃗ in CD⃗ sta lahko kolinearna (pri pravokotniku A(0, 0), B(1, 0), C(0, 1),
D(1, 1) je CD⃗ = AB⃗), točke pa niso na isti premici (A, B, C niso kolinearne).
trditev: MAT-SS-3/vektorji-v-geometriji#vzporedni-ne-ista
besedilo: »Ne. Premici $AB$ in $CD$ sta lahko le vzporedni, kot nasprotni stranici pravokotnika.« -/
theorem vzporedni_ne_ista (A B C D : R2) (hA : A = !₂[0, 0]) (hB : B = !₂[1, 0]) (hC : C = !₂[0, 1])
    (hD : D = !₂[1, 1]) : D - C = (1:ℝ) • (B - A) ∧ ¬ Collinear ℝ ({A, B, C} : Set R2) := by
  subst hA hB hC hD; refine ⟨by rw [v2_sub, v2_sub, v2_smul]; norm_num, ?_⟩
  rw [tocke_na_premici _ _ _ (by rw [Ne, v2_eq]; norm_num)]
  rintro ⟨k, hk⟩; rw [v2_sub, v2_sub, v2_smul, v2_eq] at hk; norm_num at hk
example :=
  vzporedni_ne_ista _ _ _ _ rfl rfl rfl rfl

/-- Razlaga 4: 2·(2, 1) + 1·(−4, −2) = (0, 0), zato sta (2, 1) in (−4, −2) linearno odvisna.
trditev: MAT-SS-3/vektorji-v-geometriji#primer-odvisna
besedilo: »Primer: $2 \cdot (2, 1) + 1 \cdot (-4, -2) = (0, 0)$, zato sta $(2, 1)$ in $(-4, -2)$ odvisna.« -/
theorem primer_odvisna : (2:ℝ) • (!₂[2, 1] : R2) + (1:ℝ) • !₂[-4, -2] = 0 ∧ ¬ LinearIndependent ℝ ![(!₂[2, 1] : R2), !₂[-4, -2]] := by
  have h : (2:ℝ) • (!₂[2, 1] : R2) + (1:ℝ) • !₂[-4, -2] = 0 := by
    rw [v2_smul, v2_smul, v2_add]; ext i; fin_cases i <;> simp; norm_num
  refine ⟨h, fun hli => ?_⟩
  have := LinearIndependent.pair_iff.1 hli 2 1 h; norm_num at this

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: za A ≠ B so A, B, C na eni premici natanko tedaj, ko je AC⃗ = k·AB⃗, kjer je AB⃗ = r⃗_B − r⃗_A
(razlika krajevnih vektorjev glede na poljubno izhodišče O).
trditev: MAT-SS-3/vektorji-v-geometriji#primer1-obrazec
besedilo: »Točke $A$, $B$, $C$ so kolinearne, če je $\overrightarrow{AC} = k\,\overrightarrow{AB}$; pri tem je $\overrightarrow{AB} = \vec r_B - \vec r_A$.« -/
theorem primer1_obrazec (O A B C : V) (hAB : A ≠ B) : (Collinear ℝ ({A, B, C} : Set V) ↔ ∃ k : ℝ, C - A = k • (B - A)) ∧ B - A = (B - O) - (A - O) :=
  ⟨tocke_na_premici A B C hAB, by abel⟩
example := primer1_obrazec (0 : R2) (!₂[1, 2]) (!₂[4, 4]) (!₂[10, 8]) (by rw [Ne, v2_eq]; norm_num)

/-- Primer 1, korak 1: iz A(1, 2) in B(4, 4) je AB⃗ = (4 − 1, 4 − 2) = (3, 2).
trditev: MAT-SS-3/vektorji-v-geometriji#primer1-smer
besedilo: »Smer ceste: $\overrightarrow{AB} = (4 - 1, 4 - 2) = (3, 2)$.« -/
theorem primer1_smer : (!₂[4, 4] : R2) - !₂[1, 2] = !₂[4 - 1, 4 - 2] ∧ (!₂[4 - 1, 4 - 2] : R2) = !₂[3, 2] :=
  ⟨v2_sub _ _ _ _, by norm_num⟩

/-- Primer 1, korak 2: AC⃗ = (10 − 1, 8 − 2) = (9, 6) = 3·(3, 2); AC⃗ = k·AB⃗ velja natanko za k = 3.
trditev: MAT-SS-3/vektorji-v-geometriji#primer1-c
besedilo: »$\overrightarrow{AC} = (10 - 1, 8 - 2) = (9, 6)$. Obe komponenti sta trikrat večji, $(9, 6) = 3 \cdot (3, 2)$, torej $k = 3$.« -/
theorem primer1_c : (!₂[10, 8] : R2) - !₂[1, 2] = !₂[10 - 1, 8 - 2] ∧ (!₂[10 - 1, 8 - 2] : R2) = !₂[9, 6] ∧
    (!₂[9, 6] : R2) = (3:ℝ) • !₂[3, 2] ∧ ∀ k : ℝ, (!₂[9, 6] : R2) = k • !₂[3, 2] ↔ k = 3 := by
  refine ⟨v2_sub _ _ _ _, by norm_num, by rw [v2_smul]; norm_num, fun k => ?_⟩
  rw [v2_smul, v2_eq]; exact ⟨fun ⟨h, _⟩ => by linarith, fun h => by subst h; norm_num⟩

/-- Primer 1, korak 3: AD⃗ = (7 − 1, 7 − 2) = (6, 5); prva komponenta 6 = 3k da k = 6/3 = 2, druga 5 = 2k da k = 5/2 = 2,5; skupnega k ni.
trditev: MAT-SS-3/vektorji-v-geometriji#primer1-d
besedilo: »$\overrightarrow{AD} = (7 - 1, 7 - 2) = (6, 5)$. Prva komponenta da $k = \frac{6}{3} = 2$, druga $k = \frac{5}{2} = 2{,}5$. Enega samega $k$ ni, vektorja nista kolinearna.« -/
theorem primer1_d : (!₂[7, 7] : R2) - !₂[1, 2] = !₂[7 - 1, 7 - 2] ∧ (!₂[7 - 1, 7 - 2] : R2) = !₂[6, 5] ∧
    (∀ k : ℝ, (6 = k * 3 ↔ k = 6 / 3) ∧ (5 = k * 2 ↔ k = 5 / 2)) ∧ (6:ℝ) / 3 = 2 ∧ (5:ℝ) / 2 = 2.5 ∧
    (¬ ∃ k : ℝ, (!₂[6, 5] : R2) = k • !₂[3, 2]) ∧ ¬ Collinear ℝ ({0, !₂[3, 2], !₂[6, 5]} : Set R2) := by
  refine ⟨v2_sub _ _ _ _, by norm_num, fun k => ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩, by norm_num, by norm_num, ?_, ?_⟩
  · rintro ⟨k, hk⟩; rw [v2_smul, v2_eq] at hk; linarith [hk.1, hk.2]
  · rw [kolinearna_iff, not_not]; exact v2_neodv (by norm_num)

/-- Primer 1: AB⃗ = (4 − 1, 4 − 2) = (3, 2), AC⃗ = (9, 6) = 3·(3, 2), AD⃗ = (6, 5) ni večkratnik (3, 2)
(6/3 = 2 ≠ 5/2 = 2,5); cesta pelje skozi C, ne pa skozi D; C je 3-krat dlje od A kot B.
trditev: MAT-SS-3/vektorji-v-geometriji#primer1
besedilo: »Odgovor: cesta pelje skozi $C$ (trikrat dlje od $A$ kot $B$), skozi $D$ pa ne.« -/
theorem primer1 : (!₂[4, 4] : R2) - !₂[1, 2] = !₂[3, 2] ∧ (!₂[10, 8] : R2) - !₂[1, 2] = !₂[9, 6] ∧
    (!₂[9, 6] : R2) = (3:ℝ) • !₂[3, 2] ∧ (!₂[7, 7] : R2) - !₂[1, 2] = !₂[6, 5] ∧ (6:ℝ) / 3 = 2 ∧ (5:ℝ) / 2 = 2.5 ∧ (2:ℝ) ≠ 2.5 ∧
    Collinear ℝ ({!₂[1, 2], !₂[4, 4], !₂[10, 8]} : Set R2) ∧ ¬ Collinear ℝ ({!₂[1, 2], !₂[4, 4], !₂[7, 7]} : Set R2) ∧
    ‖(!₂[10, 8] : R2) - !₂[1, 2]‖ = 3 * ‖(!₂[4, 4] : R2) - !₂[1, 2]‖ := by
  have hAB : (!₂[1, 2] : R2) ≠ !₂[4, 4] := by rw [Ne, v2_eq]; norm_num
  refine ⟨by rw [v2_sub]; norm_num, by rw [v2_sub]; norm_num, by rw [v2_smul]; norm_num,
    by rw [v2_sub]; norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_, ?_⟩
  · rw [tocke_na_premici _ _ _ hAB]; exact ⟨3, by rw [v2_sub, v2_sub, v2_smul]; norm_num⟩
  · rw [tocke_na_premici _ _ _ hAB]; rintro ⟨k, hk⟩; rw [v2_sub, v2_sub, v2_smul, v2_eq] at hk; obtain ⟨h1, h2⟩ := hk; norm_num at h1 h2; linarith
  · rw [show (!₂[10, 8] : R2) - !₂[1, 2] = (3:ℝ) • (!₂[4, 4] - !₂[1, 2]) by
      rw [v2_sub, v2_sub, v2_smul]; norm_num, norm_smul]; norm_num

/-- Primer 2, obrazca: v trikotniku ABC je presečišče težiščnic r⃗_T = (r⃗_A + r⃗_B + r⃗_C)/3, točka D z AD : DB = m : n pa
r⃗_D = (n r⃗_A + m r⃗_B)/(m + n).
trditev: MAT-SS-3/vektorji-v-geometriji#primer2-obrazca
besedilo: »$\vec r_T = \dfrac{\vec r_A + \vec r_B + \vec r_C}{3}$ in $\vec r_D = \dfrac{n\,\vec r_A + m\,\vec r_B}{m + n}$« -/
theorem primer2_obrazca (A B C T D : W) (m n : ℝ) (h : ¬ Collinear ℝ ({A, B, C} : Set W)) (hm : 0 < m) (hn : 0 < n) :
    (NaTez A B C T ↔ T = (3:ℝ)⁻¹ • (A + B + C)) ∧ (Deli m n A B D ↔ D = (m + n)⁻¹ • (n • A + m • B)) :=
  ⟨tezisce_formula A B C T h, deli_iff hm hn⟩
example := primer2_obrazca (!₂[1, 1] : R2) (!₂[7, 4]) (!₂[4, 7]) (!₂[4, 4]) (!₂[3, 2]) 1 2
  ((trikotnik_iff _ _ _).1 (tri2 (by norm_num))) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: težišče trikotnika A(1, 1), B(7, 4), C(4, 7) je ((1 + 7 + 4)/3, (1 + 4 + 7)/3) = (4, 4).
trditev: MAT-SS-3/vektorji-v-geometriji#primer2-tezisce
besedilo: »Težišče: $x_T = \frac{1 + 7 + 4}{3} = 4$ in $y_T = \frac{1 + 4 + 7}{3} = 4$, torej $T(4, 4)$.« -/
theorem primer2_tezisce (T : R2) : (NaTez !₂[1, 1] !₂[7, 4] !₂[4, 7] T ↔ T = !₂[(1 + 7 + 4) / 3, (1 + 4 + 7) / 3]) ∧
    ((1:ℝ) + 7 + 4) / 3 = 4 ∧ ((1:ℝ) + 4 + 7) / 3 = 4 ∧ (NaTez !₂[1, 1] !₂[7, 4] !₂[4, 7] T ↔ T = !₂[4, 4]) := by
  rw [natez_iff (tri2 (by norm_num))]
  simp only [v2_add, v2_smul]; norm_num

/-- Primer 2, korak 2: AD : DB = 1 : 2 (m = 1, n = 2) da r⃗_D = (2r⃗_A + r⃗_B)/3 = ((2 + 7)/3, (2 + 4)/3) = (3, 2); D je bližje A.
trditev: MAT-SS-3/vektorji-v-geometriji#primer2-crpalisce
besedilo: »Črpališče: $m = 1$, $n = 2$, zato $\vec r_D = \frac{2\vec r_A + \vec r_B}{3}$. Točka $A$ dobi utež $2$, ker je $D$ bližje njej. $x_D = \frac{2 + 7}{3} = 3$ in $y_D = \frac{2 + 4}{3} = 2$, torej $D(3, 2)$.« -/
theorem primer2_crpalisce (D : R2) : (Deli 1 2 !₂[1, 1] !₂[7, 4] D ↔ D = (3:ℝ)⁻¹ • ((2:ℝ) • !₂[1, 1] + !₂[7, 4])) ∧
    (Deli 1 2 !₂[1, 1] !₂[7, 4] D ↔ D = !₂[(2 + 7) / 3, (2 + 4) / 3]) ∧ ((2:ℝ) + 7) / 3 = 3 ∧ ((2:ℝ) + 4) / 3 = 2 ∧
    (Deli 1 2 !₂[1, 1] !₂[7, 4] D ↔ D = !₂[3, 2]) ∧ ‖(!₂[3, 2] : R2) - !₂[1, 1]‖ < ‖(!₂[7, 4] : R2) - !₂[3, 2]‖ := by
  have h := (vecja_utez (!₂[1, 1] : R2) !₂[7, 4] 1 2 (by norm_num) (by norm_num) (by rw [Ne, v2_eq]; norm_num)).1.2
    (by norm_num)
  simp only [v2_add, v2_smul] at h; rw [deli_iff (by norm_num) (by norm_num)]
  simp only [v2_add, v2_smul]; norm_num at h ⊢; exact h

/-- Primer 2, korak 3: razpolovišče S daljice AB (S na AB, |SA| = |SB|) je ((1 + 7)/2, (1 + 4)/2) = (4; 2,5).
trditev: MAT-SS-3/vektorji-v-geometriji#primer2-razpolovisce
besedilo: »Razpolovišče: $x_S = \frac{1 + 7}{2} = 4$ in $y_S = \frac{1 + 4}{2} = 2{,}5$, torej $S(4; 2{,}5)$.« -/
theorem primer2_razpolovisce (S : R2) : ((S ∈ segment ℝ !₂[1, 1] !₂[7, 4] ∧ ‖S - !₂[1, 1]‖ = ‖!₂[7, 4] - S‖) ↔ S = !₂[(1 + 7) / 2, (1 + 4) / 2]) ∧
    ((1:ℝ) + 7) / 2 = 4 ∧ ((1:ℝ) + 4) / 2 = 2.5 ∧ (!₂[(1 + 7) / 2, (1 + 4) / 2] : R2) = !₂[4, 2.5] := by
  rw [razpolovisce_formula]; simp only [v2_add, v2_smul]; norm_num

/-- Primer 2, korak 4: s C(4, 7), T(4, 4), S(4; 2,5) je CT⃗ = (0, −3) = 2·TS⃗, TS⃗ = (0; −1,5), in CT : TS = 2 : 1.
trditev: MAT-SS-3/vektorji-v-geometriji#primer2-razmerje
besedilo: »$\overrightarrow{CT} = (0, -3)$ in $\overrightarrow{TS} = (0; -1{,}5)$. Velja $\overrightarrow{CT} = 2\,\overrightarrow{TS}$, torej $CT : TS = 2 : 1$.« -/
theorem primer2_razmerje : (!₂[4, 4] : R2) - !₂[4, 7] = !₂[0, -3] ∧ (!₂[4, 2.5] : R2) - !₂[4, 4] = !₂[0, -1.5] ∧
    (!₂[4, 4] : R2) - !₂[4, 7] = (2:ℝ) • (!₂[4, 2.5] - !₂[4, 4]) ∧ Deli 2 1 (!₂[4, 7] : R2) !₂[4, 2.5] !₂[4, 4] := by
  rw [deli_iff (by norm_num) (by norm_num)]
  simp only [v2_add, v2_smul, v2_sub]; norm_num

/-- Primer 2: T = ((1 + 7 + 4)/3, (1 + 4 + 7)/3) = (4, 4); pri AD : DB = 1 : 2 je r⃗_D = (2r⃗_A + r⃗_B)/3 =
((2 + 7)/3, (2 + 4)/3) = (3, 2); S = ((1 + 7)/2, (1 + 4)/2) = (4; 2,5); CT⃗ = (0, −3) = 2·TS⃗ = 2·(0; −1,5).
trditev: MAT-SS-3/vektorji-v-geometriji#primer2
besedilo: »Odgovor: gasilski dom bo v $T(4, 4)$, črpališče v $D(3, 2)$. Težišče res deli težiščnico v razmerju $2 : 1$.« -/
theorem primer2 : (3:ℝ)⁻¹ • ((!₂[1, 1] : R2) + !₂[7, 4] + !₂[4, 7]) = !₂[(1 + 7 + 4) / 3, (1 + 4 + 7) / 3] ∧
    (!₂[(1 + 7 + 4) / 3, (1 + 4 + 7) / 3] : R2) = !₂[4, 4] ∧
    ((1:ℝ) + 2)⁻¹ • ((2:ℝ) • (!₂[1, 1] : R2) + (1:ℝ) • !₂[7, 4]) = !₂[(2 + 7) / 3, (2 + 4) / 3] ∧ (!₂[(2 + 7) / 3, (2 + 4) / 3] : R2) = !₂[3, 2] ∧
    (2:ℝ)⁻¹ • ((!₂[1, 1] : R2) + !₂[7, 4]) = !₂[(1 + 7) / 2, (1 + 4) / 2] ∧ (!₂[(1 + 7) / 2, (1 + 4) / 2] : R2) = !₂[4, 2.5] ∧
    (!₂[4, 4] : R2) - !₂[4, 7] = !₂[0, -3] ∧ (!₂[4, 2.5] : R2) - !₂[4, 4] = !₂[0, -1.5] ∧ (!₂[0, -3] : R2) = (2:ℝ) • !₂[0, -1.5] := by
  refine ⟨?_, by norm_num, ?_, by norm_num, ?_, by norm_num, ?_, ?_, ?_⟩ <;>
    simp only [v2_add, v2_sub, v2_smul] <;> norm_num

/-- Pogoste napake (zamenjani uteži, težišče kot razpolovišče): (1·r⃗_A + 2·r⃗_B)/3 = (5, 3), kar je bližje B; (1 + 7 + 4)/2 = 6 ≠ 4.
trditev: MAT-SS-3/vektorji-v-geometriji#napake-utezi
besedilo: »Kdor pri $AD : DB = 1 : 2$ računa $\frac{1 \cdot \vec r_A + 2\,\vec r_B}{3}$, dobi v Primeru 2 točko $(5, 3)$, ki je bližje $B$. Pravilno: bližja točka ima večjo utež, $\frac{2\vec r_A + \vec r_B}{3}$. - (višja raven) **Težišče kot razpolovišče.** Vsoto koordinat treh oglišč deliš z $2$ namesto s $3$.« -/
theorem napake_utezi : (3:ℝ)⁻¹ • ((1:ℝ) • (!₂[1, 1] : R2) + (2:ℝ) • !₂[7, 4]) = !₂[5, 3] ∧ ((1:ℝ) + 7 + 4) / 2 = 6 ∧
    ((1:ℝ) + 7 + 4) / 2 ≠ 4 ∧ ‖(!₂[5, 3] : R2) - !₂[7, 4]‖ < ‖(!₂[5, 3] : R2) - !₂[1, 1]‖ := by
  refine ⟨by simp only [v2_add, v2_smul]; norm_num, by norm_num, by norm_num, ?_⟩
  rw [v2_sub, v2_sub, EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two]; exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- Primer 3, obrazec: če je pri neodvisnih a⃗ = AB⃗, b⃗ = AD⃗ in AE⃗ = x·a⃗ + y·b⃗ hkrati AP⃗ = s·AE⃗ in AP⃗ = AB⃗ + t·BD⃗, s
primerjavo koeficientov dobimo sx = 1 − t in sy = t.
trditev: MAT-SS-3/vektorji-v-geometriji#primer3-obrazec
besedilo: »$\overrightarrow{AP}$ zapišemo na dva načina, $\overrightarrow{AP} = s\,\overrightarrow{AE}$ in $\overrightarrow{AP} = \overrightarrow{AB} + t\,\overrightarrow{BD}$, nato primerjamo koeficiente pri neodvisnih $\vec a = \overrightarrow{AB}$ in $\vec b = \overrightarrow{AD}$.« -/
theorem primer3_obrazec (A B D E P : V) (h : LinearIndependent ℝ ![B - A, D - A]) (x y s t : ℝ)
    (hE : E - A = x • (B - A) + y • (D - A)) (h1 : P - A = s • (E - A)) (h2 : P - A = (B - A) + t • (D - B)) : s * x = 1 - t ∧ s * y = t := by
  refine (primerjava_koeficientov _ _ h (s * x) (s * y) (1 - t) t ?_).2
  calc _ = s • (x • (B - A) + y • (D - A)) := by module
    _ = (B - A) + t • (D - B) := by rw [← hE, ← h1, h2]
    _ = _ := by module
example := primer3_obrazec (!₂[0, 0] : R2) (!₂[6, 0]) (!₂[3, 3]) (!₂[7, 1]) (!₂[5.25, 0.75]) (tri2 (by norm_num)) 1 (1 / 3)
  (3 / 4) (1 / 4) (by simp only [v2_add, v2_smul, v2_sub]; norm_num)
  (by simp only [v2_smul, v2_sub]; norm_num) (by simp only [v2_add, v2_smul, v2_sub]; norm_num)

/-- Primer 3, korak 1: ker A, B, D niso na eni premici, a⃗ = AB⃗ in b⃗ = AD⃗ nista kolinearna in sta neodvisna.
trditev: MAT-SS-3/vektorji-v-geometriji#primer3-bazna
besedilo: »Bazna vektorja $\vec a = \overrightarrow{AB}$ in $\vec b = \overrightarrow{AD}$ nista kolinearna, torej sta neodvisna.« -/
theorem primer3_bazna (A B D : V) (h : ¬ Collinear ℝ ({A, B, D} : Set V)) :
    ¬ Collinear ℝ ({0, B - A, D - A} : Set V) ∧ LinearIndependent ℝ ![B - A, D - A] := by
  have := (trikotnik_iff A B D).2 h; exact ⟨by rw [kolinearna_iff, not_not]; exact this, this⟩
example := primer3_bazna (!₂[0, 0] : R2) (!₂[6, 0]) (!₂[3, 3]) ((trikotnik_iff _ _ _).1 (tri2 (by norm_num)))

/-- Primer 3, korak 2: v paralelogramu (DC⃗ = AB⃗) je BC⃗ = AD⃗ = b⃗; BE : EC = 1 : 2 da AE⃗ = AB⃗ + BC⃗/3 = a⃗ + b⃗/3.
trditev: MAT-SS-3/vektorji-v-geometriji#primer3-ae
besedilo: »Nasprotni stranici paralelograma sta enaka vektorja, $\overrightarrow{BC} = \vec b$. Zato je $\overrightarrow{AE} = \overrightarrow{AB} + \frac{1}{3}\overrightarrow{BC} = \vec a + \frac{1}{3}\vec b$.« -/
theorem primer3_ae (A B C D E : W) (hC : C - D = B - A) (hE : Deli 1 2 B C E) :
    C - B = D - A ∧ E - A = (B - A) + (1 / 3 : ℝ) • (C - B) ∧ E - A = (B - A) + (1 / 3 : ℝ) • (D - A) := by
  have h1 : C - B = D - A := by rw [sub_eq_sub_iff_add_eq_add] at hC ⊢; rw [hC]; abel
  have h2 : E - A = (B - A) + (1 / 3 : ℝ) • (C - B) := by
    rw [(deli_iff (by norm_num) (by norm_num)).1 hE]; module
  exact ⟨h1, h2, by rw [h2, h1]⟩
example := primer3_ae (!₂[0, 0] : R2) (!₂[6, 0]) (!₂[9, 3]) (!₂[3, 3]) _ (by rw [v2_sub, v2_sub]; norm_num)
  ((deli_iff (by norm_num) (by norm_num)).2 rfl)

/-- Primer 3, korak 3: za AE⃗ = a⃗ + b⃗/3 je P na daljici AE natanko tedaj, ko je za neki s ∈ [0, 1] AP⃗ = s·AE⃗ = s·a⃗ + (s/3)·b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#primer3-prva-pot
besedilo: »Prva pot, $P$ leži na $AE$: $\overrightarrow{AP} = s\,\overrightarrow{AE} = s\,\vec a + \frac{s}{3}\vec b$.« -/
theorem primer3_prva_pot (A B D E P : W) (hE : E - A = (B - A) + (1 / 3 : ℝ) • (D - A)) :
    (P ∈ segment ℝ A E ↔ ∃ s : ℝ, 0 ≤ s ∧ s ≤ 1 ∧ P - A = s • (E - A)) ∧ ∀ s : ℝ, s • (E - A) = s • (B - A) + (s / 3) • (D - A) := by
  refine ⟨?_, fun s => by rw [hE]; module⟩
  rw [seg_iff]; simp only [sub_eq_iff_eq_add']
example := primer3_prva_pot (!₂[0, 0] : R2) (!₂[6, 0]) (!₂[3, 3]) (!₂[7, 1]) 0
  (by simp only [v2_add, v2_smul, v2_sub]; norm_num)

/-- Primer 3, korak 4: BD⃗ = b⃗ − a⃗; P je na daljici BD natanko tedaj, ko je za neki t ∈ [0, 1] AP⃗ = a⃗ + t(b⃗ − a⃗) = (1 − t)a⃗ + t·b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#primer3-druga-pot
besedilo: »Druga pot, $P$ leži na $BD$: $\overrightarrow{BD} = \vec b - \vec a$, zato $\overrightarrow{AP} = \vec a + t(\vec b - \vec a) = (1 - t)\vec a + t\,\vec b$.« -/
theorem primer3_druga_pot (A B D P : W) : D - B = (D - A) - (B - A) ∧
    (P ∈ segment ℝ B D ↔ ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ P - A = (B - A) + t • ((D - A) - (B - A))) ∧
    ∀ t : ℝ, (B - A) + t • ((D - A) - (B - A)) = (1 - t) • (B - A) + t • (D - A) := by
  refine ⟨by abel, ?_, fun t => by module⟩
  rw [seg_iff]; simp only [show ∀ t : ℝ, (B - A) + t • ((D - A) - (B - A)) = (B + t • (D - B)) - A from fun t => by module, sub_left_inj]

/-- Primer 3: v paralelogramu ABCD (C = B + AD⃗) z neodvisnima a⃗ = AB⃗, b⃗ = AD⃗ in E = B + BC⃗/3
(AE⃗ = a⃗ + b⃗/3) je s(a⃗ + b⃗/3) = (1 − t)a⃗ + t b⃗ natanko pri s = 3/4, t = 1/4 (s = 1 − t, s/3 = t, 4s/3 = 1).
trditev: MAT-SS-3/vektorji-v-geometriji#primer3-koeficienta
besedilo: »Primerjamo koeficiente: $s = 1 - t$ in $\frac{s}{3} = t$. Vstavimo drugo v prvo: $s = 1 - \frac{s}{3}$, torej $\frac{4s}{3} = 1$ in $s = \frac{3}{4}$, $t = \frac{1}{4}$.« -/
theorem primer3_koeficienta (a b : V) (h : LinearIndependent ℝ ![a, b]) (s t : ℝ) : s • (a + (1 / 3 : ℝ) • b) = s • a + (s / 3) • b ∧
    (s • a + (s / 3) • b = (1 - t) • a + t • b ↔ s = 1 - t ∧ s / 3 = t) ∧ ((s = 1 - t ∧ s / 3 = t) ↔ (4 * s / 3 = 1 ∧ t = s / 3)) ∧
    ((4 * s / 3 = 1 ∧ t = s / 3) ↔ s = 3 / 4 ∧ t = 1 / 4) := by
  refine ⟨by rw [smul_add, smul_smul]; ring_nf, ⟨fun he => ?_, fun ⟨h1, h2⟩ => by subst h2; rw [← h1]⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, h2.symm⟩, fun ⟨h1, h2⟩ => ⟨by linarith, h2.symm⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => by subst h1 h2; norm_num⟩⟩
  obtain ⟨-, h1, h2⟩ := primerjava_koeficientov a b h _ _ _ _ he; exact ⟨h1, h2⟩
example :=
  have w : LinearIndependent ℝ ![(!₂[6, 0] : R2), (!₂[3, 3])] := v2_neodv (by norm_num)
  primer3_koeficienta (h := w)

/-- Primer 3, odgovor: P = A + (3/4)AE⃗ = B + (1/4)BD⃗ je edina skupna točka premic AE in BD; BP : PD = 1 : 3
(3·BP⃗ = 1·PD⃗) in AP : PE = 3 : 1 (1·AP⃗ = 3·PE⃗).
trditev: MAT-SS-3/vektorji-v-geometriji#primer3
besedilo: »$t = \frac{1}{4}$ pomeni, da je $BP$ četrtina diagonale $BD$: $BP : PD = 1 : 3$. Iz $s = \frac{3}{4}$ sledi $AP : PE = 3 : 1$.« -/
theorem primer3 (A B D : V) (h : LinearIndependent ℝ ![B - A, D - A]) (P : V) :
    ((∃ s : ℝ, P = A + s • ((B - A) + (1 / 3 : ℝ) • (D - A))) ∧ (∃ t : ℝ, P = B + t • (D - B)) ↔
    P = A + (3 / 4 : ℝ) • ((B - A) + (1 / 3 : ℝ) • (D - A))) ∧ A + (3 / 4 : ℝ) • ((B - A) + (1 / 3 : ℝ) • (D - A)) = B + (1 / 4 : ℝ) • (D - B) ∧
    (3:ℝ) • ((B + (1 / 4 : ℝ) • (D - B)) - B) = (1:ℝ) • (D - (B + (1 / 4 : ℝ) • (D - B))) ∧
    (1:ℝ) • ((A + (3 / 4 : ℝ) • ((B - A) + (1 / 3 : ℝ) • (D - A))) - A) =
    (3:ℝ) • ((A + ((B - A) + (1 / 3 : ℝ) • (D - A))) - (A + (3 / 4 : ℝ) • ((B - A) + (1 / 3 : ℝ) • (D - A)))) := by
  have hP : A + (3 / 4 : ℝ) • ((B - A) + (1 / 3 : ℝ) • (D - A)) = B + (1 / 4 : ℝ) • (D - B) := by module
  refine ⟨⟨fun ⟨⟨s, hs⟩, ⟨t, ht⟩⟩ => ?_, fun hp => ⟨⟨3 / 4, hp⟩, ⟨1 / 4, hp.trans hP⟩⟩⟩, hP, by module, by module⟩
  have he : s • (B - A) + (s / 3) • (D - A) = (1 - t) • (B - A) + t • (D - A) := by
    have : A + s • ((B - A) + (1 / 3 : ℝ) • (D - A)) = B + t • (D - B) := hs.symm.trans ht
    have e1 : s • (B - A) + (s / 3) • (D - A) = (A + s • ((B - A) + (1 / 3 : ℝ) • (D - A))) - A := by module
    have e2 : (1 - t) • (B - A) + t • (D - A) = (B + t • (D - B)) - A := by module
    rw [e1, e2, this]
  obtain ⟨-, h1, h2⟩ := primerjava_koeficientov _ _ h _ _ _ _ he; have hs' : s = 3 / 4 := by linarith
  rw [hs, hs']
example :=
  have w : LinearIndependent ℝ ![(!₂[6, 0] : R2) - (!₂[0, 0]), (!₂[3, 3]) - (!₂[0, 0])] := tri2 (by norm_num)
  primer3 (h := w)

/-- Primer 3, slika: A(0, 0), B(6, 0), D(3, 3) da E = (7, 1) in P = (5,25; 0,75).
pomozno -/
theorem primer3_slika : (!₂[6, 0] : R2) + (1 / 3 : ℝ) • ((!₂[9, 3] : R2) - !₂[6, 0]) = !₂[7, 1] ∧
    (!₂[0, 0] : R2) + (3 / 4 : ℝ) • ((!₂[7, 1] : R2) - !₂[0, 0]) = !₂[5.25, 0.75] ∧
    (!₂[6, 0] : R2) + (1 / 4 : ℝ) • ((!₂[3, 3] : R2) - !₂[6, 0]) = !₂[5.25, 0.75] := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [v2_add, v2_sub, v2_smul] <;> norm_num

/-- Primer 4: c⃗ = α a⃗ + β b⃗ ↔ (2 = α ∧ 7 = 2α + β ∧ 9 = 3β) ↔ α = 2 ∧ β = 3 (β = 7 − 2·2 = 3, 3·3 = 9);
c⃗ = 2a⃗ + 3b⃗, vektorji so koplanarni in odvisni: 2a⃗ + 3b⃗ − c⃗ = 0⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#primer4
besedilo: »Drži: $3\beta = 3 \cdot 3 = 9$. Torej je $\vec c = 2\vec a + 3\vec b$ in vsi trije premiki ležijo v isti ravnini (so koplanarni). Če tretja enačba ne bi držala, bi $\vec c$ štrlel iz ravnine $\vec a$, $\vec b$. (višja raven) Trije koplanarni vektorji so linearno odvisni: $2\vec a + 3\vec b - \vec c = \vec 0$.« -/
theorem primer4 (α β : ℝ) : ((!₂[2, 7, 9] : R3) = α • !₂[1, 2, 0] + β • !₂[0, 1, 3] ↔ (2 = 1 * α + 0 * β ∧ 7 = 2 * α + β ∧ 9 = 0 * α + 3 * β)) ∧
    ((2 = 1 * α + 0 * β ∧ 7 = 2 * α + β ∧ 9 = 0 * α + 3 * β) ↔ α = 2 ∧ β = 3) ∧ (7:ℝ) - 2 * 2 = 3 ∧ 3 * (3:ℝ) = 9 ∧
    (2:ℝ) • (!₂[1, 2, 0] : R3) + (3:ℝ) • !₂[0, 1, 3] - !₂[2, 7, 9] = 0 ∧ ¬ LinearIndependent ℝ ![(!₂[1, 2, 0] : R3), !₂[0, 1, 3], !₂[2, 7, 9]] := by
  refine ⟨?_, ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => by subst h1 h2; norm_num⟩, by norm_num, by norm_num, ?_, ?_⟩
  · rw [v3_smul, v3_smul, v3_add, v3_eq]
    constructor
    · rintro ⟨h1, h2, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩
    · rintro ⟨h1, h2, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rw [v3_smul, v3_smul, v3_add, v3_sub]; ext i; fin_cases i <;> simp <;> norm_num
  · intro hli; rw [Fintype.linearIndependent_iff] at hli
    have := hli ![2, 3, -1] (by
      simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      rw [v3_smul, v3_smul, v3_smul, v3_add, v3_add]; ext i; fin_cases i <;> simp <;> norm_num) 0
    norm_num at this

/-- Primer 4, obrazec: c⃗ = α a⃗ + β b⃗ v prostoru pomeni natanko tri enačbe po komponentah.
trditev: MAT-SS-3/vektorji-v-geometriji#primer4-obrazec
besedilo: »$\vec c = \alpha\,\vec a + \beta\,\vec b$, zapisano po komponentah« -/
theorem primer4_obrazec (a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃ α β : ℝ) : (!₂[c₁, c₂, c₃] : R3) = α • !₂[a₁, a₂, a₃] + β • !₂[b₁, b₂, b₃] ↔
    c₁ = α * a₁ + β * b₁ ∧ c₂ = α * a₂ + β * b₂ ∧ c₃ = α * a₃ + β * b₃ := by
  rw [v3_smul, v3_smul, v3_add, v3_eq]

/-- Primer 4, korak 1: (2, 7, 9) = α(1, 2, 0) + β(0, 1, 3) pomeni 2 = 1·α + 0·β, 7 = 2α + β in 9 = 0·α + 3β.
trditev: MAT-SS-3/vektorji-v-geometriji#primer4-sistem
besedilo: »Po komponentah: $2 = 1 \cdot \alpha + 0 \cdot \beta$, $7 = 2\alpha + \beta$ in $9 = 0 \cdot \alpha + 3\beta$.« -/
theorem primer4_sistem (α β : ℝ) : (!₂[2, 7, 9] : R3) = α • !₂[1, 2, 0] + β • !₂[0, 1, 3] ↔
    2 = 1 * α + 0 * β ∧ 7 = 2 * α + β ∧ 9 = 0 * α + 3 * β := (primer4 α β).1

/-- Primer 4, korak 2: prvi dve enačbi imata natanko rešitev α = 2, β = 7 − 2·2 = 3.
trditev: MAT-SS-3/vektorji-v-geometriji#primer4-resitev
besedilo: »Iz prve enačbe $\alpha = 2$, iz druge $\beta = 7 - 2 \cdot 2 = 3$.« -/
theorem primer4_resitev (α β : ℝ) : (2 = 1 * α + 0 * β ↔ α = 2) ∧
    (2 = 1 * α + 0 * β ∧ 7 = 2 * α + β ↔ α = 2 ∧ β = 7 - 2 * 2) ∧ (7:ℝ) - 2 * 2 = 3 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩,
    fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩, by norm_num⟩

/-- Primer 4, odločitev: 3·3 = 9, c⃗ = 2a⃗ + 3b⃗ in vsi trije so v eni ravnini; pri c⃗ = (2, 7, z) je to res natanko za
z = 9, sicer c⃗ štrli iz ravnine a⃗, b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#primer4-koplanarni
besedilo: »Drži: $3\beta = 3 \cdot 3 = 9$. Torej je $\vec c = 2\vec a + 3\vec b$ in vsi trije premiki ležijo v isti ravnini (so koplanarni). Če tretja enačba ne bi držala, bi $\vec c$ štrlel iz ravnine $\vec a$, $\vec b$.« -/
theorem primer4_koplanarni : (3:ℝ) * 3 = 9 ∧ (!₂[2, 7, 9] : R3) = (2:ℝ) • !₂[1, 2, 0] + (3:ℝ) • !₂[0, 1, 3] ∧
    Coplanar ℝ ({0, !₂[1, 2, 0], !₂[0, 1, 3], !₂[2, 7, 9]} : Set R3) ∧
    ∀ z : ℝ, Coplanar ℝ ({0, !₂[1, 2, 0], !₂[0, 1, 3], !₂[2, 7, z]} : Set R3) ↔ z = 9 := by
  have h : ∀ z : ℝ, Coplanar ℝ ({0, !₂[1, 2, 0], !₂[0, 1, 3], !₂[2, 7, z]} : Set R3) ↔ z = 9 := fun z => by
    rw [koplanarna_iff, koplanarni _ _ _ (v3_neodv (by norm_num))]
    simp only [primer4_obrazec]; exact ⟨fun ⟨α, β, h1, h2, h3⟩ => by linarith, fun h => ⟨2, 3, by norm_num, by norm_num, by rw [h]; norm_num⟩⟩
  exact ⟨by norm_num, by rw [v3_smul, v3_smul, v3_add]; norm_num, (h 9).2 rfl, h⟩

/-- Primer 4, višja raven: trije vektorji so koplanarni natanko tedaj, ko so linearno odvisni; tu je 2a⃗ + 3b⃗ − c⃗ = 0⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#primer4-odvisni
besedilo: »(višja raven) Trije koplanarni vektorji so linearno odvisni: $2\vec a + 3\vec b - \vec c = \vec 0$.« -/
theorem primer4_odvisni : (∀ a b c : R3, Coplanar ℝ ({0, a, b, c} : Set R3) ↔ ¬ LinearIndependent ℝ ![a, b, c]) ∧
    (2:ℝ) • (!₂[1, 2, 0] : R3) + (3:ℝ) • !₂[0, 1, 3] - !₂[2, 7, 9] = 0 := by
  refine ⟨koplanarna_iff, ?_⟩
  rw [sub_eq_zero]; exact primer4_koplanarni.2.1.symm

/-! ## Pogoste napake -/

/-- Pogoste napake: iz AB⃗ = k·CD⃗ sledi le, da sta premici AB in CD vzporedni (A ≠ B); točke niso nujno na isti premici;
s skupnim začetkom AC⃗ = k·AB⃗ pa točke A, B, C so na premici.
trditev: MAT-SS-3/vektorji-v-geometriji#napaka-stiri-tocke
besedilo: »**Kolinearna vektorja, torej točke na eni premici.** Iz $\overrightarrow{AB} = k\,\overrightarrow{CD}$ sklepaš, da so $A$, $B$, $C$, $D$ na isti premici. Premici sta lahko le vzporedni. Pri točkah vzemi vektorja s skupnim začetkom: $\overrightarrow{AB}$ in $\overrightarrow{AC}$.« -/
theorem napaka_stiri_tocke : (∀ (A B C D : V) (k : ℝ), A ≠ B → B - A = k • (D - C) → line[ℝ, A, B] ∥ line[ℝ, C, D]) ∧
    (∃ (A B C D : R2) (k : ℝ), A ≠ B ∧ B - A = k • (D - C) ∧ ¬ Collinear ℝ ({A, B, C, D} : Set R2)) ∧
    ∀ A B C : V, A ≠ B → (Collinear ℝ ({A, B, C} : Set V) ↔ ∃ k : ℝ, C - A = k • (B - A)) := by
  refine ⟨fun A B C D k hAB h => ?_, ⟨!₂[0, 0], !₂[1, 0], !₂[0, 1], !₂[1, 1], 1, by rw [Ne, v2_eq]; norm_num,
    by simp only [v2_sub, v2_smul]; norm_num, fun h => ?_⟩, tocke_na_premici⟩
  · have hk : k ≠ 0 := by rintro rfl; rw [zero_smul] at h; exact hAB (sub_eq_zero.1 h).symm
    rw [AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq, vectorSpan_eq_span_vsub_set_right ℝ
      (Set.mem_insert A _), vectorSpan_eq_span_vsub_set_right ℝ (Set.mem_insert C _)]
    simp only [Set.image_pair, vsub_eq_sub, sub_self, Submodule.span_insert_zero, h]; exact Submodule.span_singleton_smul_eq (IsUnit.mk0 k hk) _
  · exact (vzporedni_ne_ista _ _ _ _ rfl rfl rfl rfl).2 (h.subset (by intro x; simp; tauto))
example :=
  have h : (!₂[0, 0] : R2) ≠ (!₂[1, 0]) := by rw [Ne, v2_eq]; norm_num
  And.intro (napaka_stiri_tocke.1 (!₂[0, 0] : R2) (!₂[1, 0]) (!₂[0, 1]) (!₂[1, 1]) 1 h
    (by simp only [v2_sub, v2_smul]; norm_num)) (napaka_stiri_tocke.2.2 (!₂[0, 0] : R2) (!₂[1, 0]) (!₂[0, 1]) h)

/-- Pogoste napake: vektorja napenjata ravnino (ogrinjača razsežnosti 2) natanko tedaj, ko nista kolinearna; pri b⃗ = 2a⃗ so
vse kombinacije α a⃗ + β b⃗ = (α + 2β)a⃗ na eni premici.
trditev: MAT-SS-3/vektorji-v-geometriji#napaka-ravnina
besedilo: »**Dva vektorja vedno napenjata ravnino.** To velja le, če nista kolinearna. Pri $\vec b = 2\vec a$ so vse kombinacije $\alpha\vec a + \beta\vec b = (\alpha + 2\beta)\vec a$ na eni premici. Najprej preveri, ali je en vektor večkratnik drugega.« -/
theorem napaka_ravnina (a b : V) : (Set.finrank ℝ (Set.range ![a, b]) = 2 ↔ ¬ Collinear ℝ ({0, a, b} : Set V)) ∧
    (¬ Collinear ℝ ({0, a, b} : Set V) ↔ ¬ ((∃ k : ℝ, b = k • a) ∨ ∃ k : ℝ, a = k • b)) ∧ ∀ α β : ℝ, α • a + β • ((2:ℝ) • a) = (α + 2 * β) • a := by
  refine ⟨?_, not_congr (kolinearna_veckratnik a b).1, fun α β => by module⟩
  rw [kolinearna_iff, not_not, linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin, eq_comm]

/-- Pogoste napake: pri AD : DB = 1 : 2 da (1·r⃗_A + 2·r⃗_B)/3 točko (5, 3), ki je bližje B in ne deli AB v razmerju 1 : 2;
prava točka je (2r⃗_A + r⃗_B)/3 in v njej ima bližja točka A večjo utež.
trditev: MAT-SS-3/vektorji-v-geometriji#napaka-zamenjani-utezi
besedilo: »(višja raven) **Zamenjani uteži pri delilnem razmerju.** Kdor pri $AD : DB = 1 : 2$ računa $\frac{1 \cdot \vec r_A + 2\,\vec r_B}{3}$, dobi v Primeru 2 točko $(5, 3)$, ki je bližje $B$. Pravilno: bližja točka ima večjo utež, $\frac{2\vec r_A + \vec r_B}{3}$.« -/
theorem napaka_zamenjani_utezi : (3:ℝ)⁻¹ • ((1:ℝ) • (!₂[1, 1] : R2) + (2:ℝ) • !₂[7, 4]) = !₂[5, 3] ∧
    ‖(!₂[7, 4] : R2) - !₂[5, 3]‖ < ‖(!₂[5, 3] : R2) - !₂[1, 1]‖ ∧ ¬ Deli 1 2 (!₂[1, 1] : R2) !₂[7, 4] !₂[5, 3] ∧
    ∀ A B D : W, A ≠ B → Deli 1 2 A B D → D = (3:ℝ)⁻¹ • ((2:ℝ) • A + B) ∧ ‖D - A‖ < ‖B - D‖ := by
  refine ⟨napake_utezi.1, ?_, ?_, fun A B D hAB hD => ?_⟩
  · rw [norm_sub_rev]; exact napake_utezi.2.2.2
  · rw [deli_iff (by norm_num) (by norm_num)]
    simp only [v2_add, v2_smul, v2_eq]; norm_num
  · have h := (deli_iff (by norm_num) (by norm_num)).1 hD
    have h2 := (vecja_utez A B 1 2 (by norm_num) (by norm_num) hAB).1.2 (by norm_num)
    rw [← h] at h2; exact ⟨by rw [h]; norm_num, h2⟩
example := napaka_zamenjani_utezi.2.2.2 (!₂[1, 1] : R2) (!₂[7, 4]) (!₂[3, 2]) (by rw [Ne, v2_eq]; norm_num) ((primer2_crpalisce _).2.2.2.2.1.2 rfl)

/-- Pogoste napake: pri b⃗ = 2a⃗ je α a⃗ + β b⃗ = (α + 2β)a⃗ (vse kombinacije na eni premici); (1, 0) in (1, 1) sta
neodvisna, a nista pravokotna (skalarni produkt 1 ≠ 0).
trditev: MAT-SS-3/vektorji-v-geometriji#napake
besedilo: »Pri $\vec b = 2\vec a$ so vse kombinacije $\alpha\vec a + \beta\vec b = (\alpha + 2\beta)\vec a$ na eni premici. Najprej preveri, ali je en vektor večkratnik drugega. - (višja raven) **Neodvisna pomeni pravokotna.** Vektorja $(1, 0)$ in $(1, 1)$ oklepata $45^\circ$, pa sta neodvisna.« -/
theorem napake (a : V) (α β : ℝ) : α • a + β • ((2:ℝ) • a) = (α + 2 * β) • a ∧
    LinearIndependent ℝ ![(!₂[1, 0] : R2), !₂[1, 1]] ∧ inner ℝ (!₂[1, 0] : R2) !₂[1, 1] ≠ 0 := by
  refine ⟨by rw [smul_smul, ← add_smul]; ring_nf, ?_, ?_⟩
  · rw [LinearIndependent.pair_iff]; intro s t h; rw [v2_smul, v2_smul, v2_add] at h
    have h' : (!₂[s * 1 + t * 1, s * 0 + t * 1] : R2) = !₂[0, 0] := by rw [h]; ext i; fin_cases i <;> rfl
    rw [v2_eq] at h'; constructor <;> linarith [h'.1, h'.2]
  · simp [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_two]

/-! ## Za maturo -/

/-- Povzetek: krajevni vektor točke A glede na O je OA⃗ = A − O; pri vsakem O je AB⃗ = r⃗_B − r⃗_A, zato A z njim preide v B.
trditev: MAT-SS-3/vektorji-v-geometriji#povzetek-krajevni
besedilo: »**Krajevni vektor** $\vec r_A = \overrightarrow{OA}$; velja $\overrightarrow{AB} = \vec r_B - \vec r_A$.« -/
theorem povzetek_krajevni {P : Type*} [AddTorsor V P] (O A B : P) :
    (A -ᵥ O) +ᵥ O = A ∧ B -ᵥ A = (B -ᵥ O) - (A -ᵥ O) ∧ ((B -ᵥ O) - (A -ᵥ O)) +ᵥ A = B :=
  ⟨vsub_vadd A O, ab_razlika O A B, by rw [← ab_razlika O A B, vsub_vadd]⟩

/-- Povzetek: za vektorja z neničelnimi komponentami je b⃗ = k a⃗ natanko tedaj, ko so razmerja istoležnih komponent enaka (v ravnini in v prostoru).
trditev: MAT-SS-3/vektorji-v-geometriji#povzetek-kolinearna
besedilo: »**Kolinearna** vektorja: $\vec b = k\vec a$ (enaka razmerja komponent).« -/
theorem povzetek_kolinearna (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) (h1 : a₁ ≠ 0) (h2 : a₂ ≠ 0) (h3 : a₃ ≠ 0) :
    ((∃ k : ℝ, (!₂[b₁, b₂] : R2) = k • !₂[a₁, a₂]) ↔ b₁ / a₁ = b₂ / a₂) ∧
    ((∃ k : ℝ, (!₂[b₁, b₂, b₃] : R3) = k • !₂[a₁, a₂, a₃]) ↔ b₁ / a₁ = b₂ / a₂ ∧ b₂ / a₂ = b₃ / a₃) := by
  simp only [v2_smul, v3_smul, v2_eq, v3_eq]
  refine ⟨⟨fun ⟨k, e1, e2⟩ => ?_, fun h => ⟨b₁ / a₁, ?_, ?_⟩⟩, ⟨fun ⟨k, e1, e2, e3⟩ => ⟨?_, ?_⟩, fun ⟨h, h'⟩ => ⟨b₁ / a₁, ?_, ?_, ?_⟩⟩⟩
  · rw [e1, e2, mul_div_cancel_right₀ _ h1, mul_div_cancel_right₀ _ h2]
  · rw [div_mul_cancel₀ _ h1]
  · rw [h, div_mul_cancel₀ _ h2]
  · rw [e1, e2, mul_div_cancel_right₀ _ h1, mul_div_cancel_right₀ _ h2]
  · rw [e2, e3, mul_div_cancel_right₀ _ h2, mul_div_cancel_right₀ _ h3]
  · rw [div_mul_cancel₀ _ h1]
  · rw [h, div_mul_cancel₀ _ h2]
  · rw [h, h', div_mul_cancel₀ _ h3]
example := povzetek_kolinearna 2 1 1 6 3 3 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: brž ko je AC⃗ = k·AB⃗, so A, B, C na eni premici; za A ≠ B velja tudi obratno.
trditev: MAT-SS-3/vektorji-v-geometriji#povzetek-tocke
besedilo: »Točke $A$, $B$, $C$ so na premici, ko je $\overrightarrow{AC} = k\,\overrightarrow{AB}$.« -/
theorem povzetek_tocke (A B C : V) : ((∃ k : ℝ, C - A = k • (B - A)) → Collinear ℝ ({A, B, C} : Set V)) ∧
    (A ≠ B → Collinear ℝ ({A, B, C} : Set V) → ∃ k : ℝ, C - A = k • (B - A)) := by
  refine ⟨fun h => ?_, fun hAB => (tocke_na_premici A B C hAB).1⟩
  by_cases hAB : A = B
  · subst hAB; simp [collinear_pair]
  · exact (tocke_na_premici A B C hAB).2 h
example :=
  have h := (povzetek_tocke (!₂[1, 2] : R2) (!₂[4, 4]) (!₂[10, 8])).1 ⟨3, by simp only [v2_sub, v2_smul]; norm_num⟩
  (povzetek_tocke (!₂[1, 2] : R2) (!₂[4, 4]) (!₂[10, 8])).2 (by rw [Ne, v2_eq]; norm_num) h

/-- Povzetek: pri nekolinearnih a⃗, b⃗ je c⃗ = α a⃗ + β b⃗ natanko tedaj, ko so a⃗, b⃗, c⃗ koplanarni; v ravnini so koplanarni
vsi trije vektorji, v prostoru pa ne vedno.
trditev: MAT-SS-3/vektorji-v-geometriji#povzetek-koplanarni
besedilo: »**Koplanarni** vektorji: $\vec c = \alpha\vec a + \beta\vec b$; pomembno le v prostoru.« -/
theorem povzetek_koplanarni : (∀ a b c : V, ¬ Collinear ℝ ({0, a, b} : Set V) → (Coplanar ℝ ({0, a, b, c} : Set V) ↔ ∃ α β : ℝ, c = α • a + β • b)) ∧
    (∀ a b c : R2, Coplanar ℝ ({0, a, b, c} : Set R2)) ∧ ∃ a b c : R3, ¬ Coplanar ℝ ({0, a, b, c} : Set R3) := by
  refine ⟨ravnina_kombinacija, fun a b c => ?_, !₂[1, 2, 0], !₂[0, 1, 3], !₂[2, 7, 0], ?_⟩
  · rw [koplanarna_iff]; exact (vedno_odvisni ![a, b, c] 0 0).1
  · rw [primer4_koplanarni.2.2.2]; norm_num
example := povzetek_koplanarni.1 (!₂[1, 2, 0] : R3) (!₂[0, 1, 3]) (!₂[2, 7, 9]) (by rw [kolinearna_iff, not_not]; exact v3_neodv (by norm_num))

/-- Povzetek: a⃗, b⃗ sta neodvisna natanko tedaj, ko je α a⃗ + β b⃗ = 0⃗ samo pri α = β = 0 (za vsak α, β: ↔).
trditev: MAT-SS-3/vektorji-v-geometriji#povzetek-neodvisna
besedilo: »**Linearno neodvisni**: $\alpha\vec a + \beta\vec b = \vec 0$ le pri $\alpha = \beta = 0$.« -/
theorem povzetek_neodvisna (a b : V) : LinearIndependent ℝ ![a, b] ↔ ∀ α β : ℝ, α • a + β • b = 0 ↔ α = 0 ∧ β = 0 := by
  rw [LinearIndependent.pair_iff]; exact ⟨fun h α β => ⟨h α β, fun ⟨h1, h2⟩ => by rw [h1, h2]; simp⟩, fun h α β => (h α β).1⟩

/-- Ponovitev: AB⃗ = r⃗_B − r⃗_A po komponentah (v ravnini in prostoru) in po vektorju, ki A premakne v B.
trditev: MAT-SS-3/vektorji-v-geometriji#formula-ab
besedilo: »$\overrightarrow{AB} = \vec r_B - \vec r_A$ (na pamet)« -/
theorem formula_ab (A B : V) (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) : A + (B - A) = B ∧ (!₂[b₁, b₂] : R2) - !₂[a₁, a₂] = !₂[b₁ - a₁, b₂ - a₂] ∧
    (!₂[b₁, b₂, b₃] : R3) - !₂[a₁, a₂, a₃] = !₂[b₁ - a₁, b₂ - a₂, b₃ - a₃] :=
  ⟨add_sub_cancel A B, v2_sub _ _ _ _, v3_sub _ _ _ _ _ _⟩

/-- Ponovitev: za a⃗ ≠ 0⃗ sta a⃗, b⃗ kolinearna natanko pri b⃗ = k a⃗; za A ≠ B so A, B, C na premici natanko pri AC⃗ = k·AB⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#formula-kolinearna
besedilo: »kolinearna: $\vec b = k\vec a$; točke na premici: $\overrightarrow{AC} = k\,\overrightarrow{AB}$ (na pamet)« -/
theorem formula_kolinearna (a b A B C : V) (ha : a ≠ 0) (hAB : A ≠ B) : (Collinear ℝ ({0, a, b} : Set V) ↔ ∃ k : ℝ, b = k • a) ∧
    (Collinear ℝ ({A, B, C} : Set V) ↔ ∃ k : ℝ, C - A = k • (B - A)) :=
  ⟨(kolinearna_veckratnik a b).2 ha, tocke_na_premici A B C hAB⟩
example := formula_kolinearna (!₂[4, 4] - (!₂[1, 2]) : R2) 0 (!₂[1, 2]) (!₂[4, 4]) (!₂[10, 8])
  (sub_ne_zero.2 (by rw [Ne, v2_eq]; norm_num)) (by rw [Ne, v2_eq]; norm_num)

/-- Ponovitev: vsaka kombinacija c⃗ = α a⃗ + β b⃗ je koplanarna z a⃗, b⃗; za nekolinearna a⃗, b⃗ velja tudi obratno.
trditev: MAT-SS-3/vektorji-v-geometriji#formula-koplanarni
besedilo: »koplanarni: $\vec c = \alpha\vec a + \beta\vec b$ (na pamet)« -/
theorem formula_koplanarni (a b : V) : (∀ α β : ℝ, Coplanar ℝ ({0, a, b, α • a + β • b} : Set V)) ∧
    (¬ Collinear ℝ ({0, a, b} : Set V) → ∀ c, Coplanar ℝ ({0, a, b, c} : Set V) → ∃ α β : ℝ, c = α • a + β • b) := by
  refine ⟨fun α β => ?_, fun h c => (ravnina_kombinacija a b c h).1⟩
  rw [koplanarna_iff, Fintype.not_linearIndependent_iff]; refine ⟨![α, β, -1], ?_, 2, by simp⟩
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; module
example := (formula_koplanarni (!₂[1, 2, 0] : R3) (!₂[0, 1, 3])).2
  (by rw [kolinearna_iff, not_not]; exact v3_neodv (by norm_num)) _ ((formula_koplanarni _ _).1 2 3)

/-- Ponovitev: za A ≠ B in m, n > 0 je D na daljici AB z |AD|/|DB| = m/n (D ≠ B) natanko r⃗_D = (n r⃗_A + m r⃗_B)/(m + n).
trditev: MAT-SS-3/vektorji-v-geometriji#formula-delilno
besedilo: »(višja raven) $AD : DB = m : n$: $\vec r_D = \frac{n\vec r_A + m\vec r_B}{m + n}$ (na pamet)« -/
theorem formula_delilno (A B D : W) (m n : ℝ) (hm : 0 < m) (hn : 0 < n) (hAB : A ≠ B) :
    (D ∈ segment ℝ A B ∧ D ≠ B ∧ ‖D - A‖ / ‖B - D‖ = m / n) ↔ D = (m + n)⁻¹ • (n • A + m • B) := by
  rw [← deli_iff hm hn]; unfold Deli
  refine and_congr_right fun _ => ⟨fun ⟨h, e⟩ => ?_, fun e => ?_⟩
  · have : ‖B - D‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 (Ne.symm h)); rw [div_eq_div_iff this hn.ne'] at e; linarith
  · have h : D ≠ B := by
      rintro rfl; rw [sub_self, norm_zero, mul_zero] at e; exact hAB (sub_eq_zero.1 (norm_eq_zero.1 ((mul_eq_zero.1 e).resolve_left hn.ne'))).symm
    have : ‖B - D‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 (Ne.symm h)); exact ⟨h, by rw [div_eq_div_iff this hn.ne']; linarith⟩
example := formula_delilno (!₂[1, 1] : R2) (!₂[7, 4]) (!₂[3, 2]) 1 2 (by norm_num) (by norm_num) (by rw [Ne, v2_eq]; norm_num)

/-- Ponovitev: krajevni vektor težišča (skupne točke težiščnic) trikotnika v ravnini in njegovi koordinati.
trditev: MAT-SS-3/vektorji-v-geometriji#formula-tezisce
besedilo: »težišče: $\vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3}$ (na pamet)« -/
theorem formula_tezisce (a₁ a₂ b₁ b₂ c₁ c₂ : ℝ) (T : R2) (h : ¬ Collinear ℝ ({!₂[a₁, a₂], !₂[b₁, b₂], !₂[c₁, c₂]} : Set R2)) :
    (NaTez !₂[a₁, a₂] !₂[b₁, b₂] !₂[c₁, c₂] T ↔ T = (3:ℝ)⁻¹ • (!₂[a₁, a₂] + !₂[b₁, b₂] + !₂[c₁, c₂])) ∧
    (3:ℝ)⁻¹ • ((!₂[a₁, a₂] : R2) + !₂[b₁, b₂] + !₂[c₁, c₂]) = !₂[(a₁ + b₁ + c₁) / 3, (a₂ + b₂ + c₂) / 3] := by
  refine ⟨tezisce_formula _ _ _ T h, ?_⟩
  rw [v2_add, v2_add, v2_smul, v2_eq]; constructor <;> ring
example := formula_tezisce 1 1 7 4 4 7 (!₂[4, 4]) ((trikotnik_iff _ _ _).1 (tri2 (by norm_num)))

/-- Ponovitev: za A ≠ B je AB⃗ = k·CD⃗ natanko tedaj, ko sta premici AB in CD vzporedni (ali enaki); s skupnim
začetkom A pa AC⃗ = k·AB⃗ pomeni, da je C na premici AB.
trditev: MAT-SS-3/vektorji-v-geometriji#pazi-vzporedni
besedilo: »$\overrightarrow{AB} = k\,\overrightarrow{CD}$ pomeni le vzporedni premici; za točke vzemi skupni začetek.« -/
theorem pazi_vzporedni (A B C D : V) (hAB : A ≠ B) : ((∃ k : ℝ, B - A = k • (D - C)) ↔ line[ℝ, A, B] ∥ line[ℝ, C, D]) ∧
    ((∃ k : ℝ, C - A = k • (B - A)) ↔ C ∈ line[ℝ, A, B]) := by
  refine ⟨⟨fun ⟨k, h⟩ => napaka_stiri_tocke.1 A B C D k hAB h, fun h => ?_⟩, (premica_iff A B C).symm⟩
  have h1 : B - A ∈ vectorSpan ℝ ({C, D} : Set V) := by
    rw [← (AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq.1 h)]; exact vsub_mem_vectorSpan ℝ (by simp) (by simp)
  rw [vectorSpan_eq_span_vsub_set_right ℝ (Set.mem_insert C _)] at h1
  simp only [Set.image_pair, vsub_eq_sub, sub_self, Submodule.span_insert_zero, Submodule.mem_span_singleton] at h1; obtain ⟨k, hk⟩ := h1
  exact ⟨k, hk.symm⟩
example := pazi_vzporedni (!₂[0, 0] : R2) (!₂[1, 0]) (!₂[0, 1]) (!₂[1, 1]) (by rw [Ne, v2_eq]; norm_num)

/-- Ponovitev: pri AD : DB = 1 : 2 je r⃗_D = (2r⃗_A + r⃗_B)/3; D je bližje A, ki ima večjo utež 2.
trditev: MAT-SS-3/vektorji-v-geometriji#pazi-utez
besedilo: »(višja raven) Bližja točka ima večjo utež: pri $1 : 2$ je $\vec r_D = \frac{2\vec r_A + \vec r_B}{3}$.« -/
theorem pazi_utez (A B D : W) (hAB : A ≠ B) : (Deli 1 2 A B D ↔ D = (3:ℝ)⁻¹ • ((2:ℝ) • A + B)) ∧
    ‖(3:ℝ)⁻¹ • ((2:ℝ) • A + B) - A‖ < ‖B - (3:ℝ)⁻¹ • ((2:ℝ) • A + B)‖ := by
  have h : Deli 1 2 A B D ↔ D = (3:ℝ)⁻¹ • ((2:ℝ) • A + B) := by
    rw [deli_iff (by norm_num) (by norm_num)]; norm_num
  have h' : Deli 1 2 A B ((3:ℝ)⁻¹ • ((2:ℝ) • A + B)) := by
    rw [deli_iff (by norm_num) (by norm_num)]; norm_num
  exact ⟨h, (napaka_zamenjani_utezi.2.2.2 A B _ hAB h').2⟩
example := pazi_utez (!₂[1, 1] : R2) (!₂[7, 4]) (!₂[3, 2]) (by rw [Ne, v2_eq]; norm_num)

/-- Naloga 1: AB⃗ = (3 − 1, 1 + 2, 2 − 3) = (2, 3, −1), AC⃗ = (p − 1, 9, q − 3); A, B, C so na isti premici
natanko pri p = 7, q = 0 (9 = 3k da k = 3, p − 1 = 6, q − 3 = −3), C(7, 7, 0).
trditev: MAT-SS-3/vektorji-v-geometriji#naloga1
besedilo: »Odgovor: $p = 7$ in $q = 0$, točka je $C(7, 7, 0)$.« -/
theorem naloga1 (p q : ℝ) : (!₂[3, 1, 2] : R3) - !₂[1, -2, 3] = !₂[2, 3, -1] ∧ (!₂[p, 7, q] : R3) - !₂[1, -2, 3] = !₂[p - 1, 9, q - 3] ∧
    (Collinear ℝ ({!₂[1, -2, 3], !₂[3, 1, 2], !₂[p, 7, q]} : Set R3) ↔ p = 7 ∧ q = 0) ∧
    (∀ k : ℝ, 9 = 3 * k ↔ k = 3) ∧ (p - 1 = 3 * 2 ↔ p = 7) ∧ (q - 3 = 3 * (-1) ↔ q = 0) := by
  refine ⟨by rw [v3_sub]; norm_num, by rw [v3_sub]; norm_num, ?_, fun k => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩
  rw [tocke_na_premici _ _ _ (by rw [Ne, v3_eq]; norm_num)]
  simp only [v3_sub, v3_smul, v3_eq]
  constructor
  · rintro ⟨k, h1, h2, h3⟩; have hk : k = 3 := by linarith
    subst hk; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; exact ⟨3, by norm_num, by norm_num, by norm_num⟩

/-- Naloga 1, korak 1: AB⃗ = (3 − 1, 1 + 2, 2 − 3) = (2, 3, −1) in AC⃗ = (p − 1, 9, q − 3).
trditev: MAT-SS-3/vektorji-v-geometriji#naloga1-vektorja
besedilo: »$\overrightarrow{AB} = (3 - 1, 1 + 2, 2 - 3) = (2, 3, -1)$ in $\overrightarrow{AC} = (p - 1, 9, q - 3)$.« -/
theorem naloga1_vektorja (p q : ℝ) : (!₂[3, 1, 2] : R3) - !₂[1, -2, 3] = !₂[3 - 1, 1 + 2, 2 - 3] ∧ (!₂[3 - 1, 1 + 2, 2 - 3] : R3) = !₂[2, 3, -1] ∧
    (!₂[p, 7, q] : R3) - !₂[1, -2, 3] = !₂[p - 1, 9, q - 3] := by
  simp only [v3_sub]; norm_num

/-- Naloga 1, korak 2: A, B, C so kolinearne natanko tedaj, ko je AC⃗ = k·AB⃗; tak k je (iz 9 = 3k) nujno 3.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga1-k
besedilo: »Točke so kolinearne, če je $\overrightarrow{AC} = k\,\overrightarrow{AB}$. Iz druge komponente $9 = 3k$ dobimo $k = 3$.« -/
theorem naloga1_k (p q : ℝ) : (Collinear ℝ ({!₂[1, -2, 3], !₂[3, 1, 2], !₂[p, 7, q]} : Set R3) ↔
    ∃ k : ℝ, (!₂[p - 1, 9, q - 3] : R3) = k • !₂[2, 3, -1]) ∧
    ∀ k : ℝ, (9 = 3 * k ↔ k = 3) ∧ ((!₂[p - 1, 9, q - 3] : R3) = k • !₂[2, 3, -1] → k = 3) := by
  have h := naloga1_vektorja p q
  refine ⟨?_, fun k => ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, fun hk => ?_⟩⟩
  · rw [tocke_na_premici _ _ _ (by rw [Ne, v3_eq]; norm_num), h.2.2, h.1, h.2.1]
  · rw [v3_smul, v3_eq] at hk; linarith [hk.2.1]
example := ((naloga1_k 7 0).2 3).2 (by rw [v3_smul]; norm_num)

/-- Naloga 1, korak 3: pri k = 3 je p − 1 = 3·2 = 6 natanko pri p = 7 in q − 3 = 3·(−1) = −3 natanko pri q = 0.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga1-pq
besedilo: »Prva komponenta: $p - 1 = 3 \cdot 2 = 6$, torej $p = 7$. Tretja komponenta: $q - 3 = 3 \cdot (-1) = -3$, torej $q = 0$.« -/
theorem naloga1_pq (p q : ℝ) : ((!₂[p - 1, 9, q - 3] : R3) = (3:ℝ) • !₂[2, 3, -1] ↔ p - 1 = 3 * 2 ∧ q - 3 = 3 * (-1)) ∧ (3:ℝ) * 2 = 6 ∧
    3 * (-1:ℝ) = -3 ∧ (p - 1 = 3 * 2 ↔ p = 7) ∧ (q - 3 = 3 * (-1) ↔ q = 0) := by
  refine ⟨?_, by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩
  rw [v3_smul, v3_eq]; exact ⟨fun ⟨h1, _, h3⟩ => ⟨h1, h3⟩, fun ⟨h1, h3⟩ => ⟨h1, by norm_num, h3⟩⟩

/-- Naloga 2: α a⃗ + β b⃗ = (α + 2β, β, 2α − β); a) d⃗ = (4, 1, 3) = α a⃗ + β b⃗ ↔ α = 2 ∧ β = 1 (2·2 − 1 = 3);
b) a⃗, b⃗ nista kolinearna in a⃗, b⃗, c⃗ = (u, 3, 1) so koplanarni natanko pri u = 8 (β = 3, α = 2, u = 2 + 2·3);
c) e⃗ = (0, 1, 1) ni kombinacija (β = 1, α = −2, 2·(−2) − 1 = −5 ≠ 1), a⃗, b⃗, e⃗ niso koplanarni.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga2
besedilo: »Odgovor: a) $\vec d = 2\vec a + \vec b$; b) $u = 8$; c) vektorji $\vec a$, $\vec b$, $\vec e$ niso koplanarni.« -/
theorem naloga2 : (∀ α β : ℝ, α • (!₂[1, 0, 2] : R3) + β • !₂[2, 1, -1] = !₂[α + 2 * β, β, 2 * α - β]) ∧
    (∀ α β : ℝ, (!₂[4, 1, 3] : R3) = α • !₂[1, 0, 2] + β • !₂[2, 1, -1] ↔ α = 2 ∧ β = 1) ∧ LinearIndependent ℝ ![(!₂[1, 0, 2] : R3), !₂[2, 1, -1]] ∧
    (∀ u : ℝ, ¬ LinearIndependent ℝ ![(!₂[1, 0, 2] : R3), !₂[2, 1, -1], !₂[u, 3, 1]] ↔ u = 8) ∧ (2:ℝ) + 2 * 3 = 8 ∧ 2 * (-2:ℝ) - 1 = -5 ∧
    LinearIndependent ℝ ![(!₂[1, 0, 2] : R3), !₂[2, 1, -1], !₂[0, 1, 1]] := by
  have hc : ∀ α β : ℝ, α • (!₂[1, 0, 2] : R3) + β • !₂[2, 1, -1] = !₂[α + 2 * β, β, 2 * α - β] := by
    intro α β; rw [v3_smul, v3_smul, v3_add]; ext i; fin_cases i <;> simp <;> ring
  have hli : LinearIndependent ℝ ![(!₂[1, 0, 2] : R3), !₂[2, 1, -1]] := by
    rw [LinearIndependent.pair_iff]; intro s t h; rw [hc] at h
    have h' : (!₂[s + 2 * t, t, 2 * s - t] : R3) = !₂[0, 0, 0] := by rw [h]; ext i; fin_cases i <;> rfl
    rw [v3_eq] at h'; constructor <;> linarith [h'.1, h'.2.1, h'.2.2]
  refine ⟨hc, fun α β => ?_, hli, fun u => ?_, by norm_num, by norm_num, ?_⟩
  · rw [hc, v3_eq]
    constructor
    · rintro ⟨h1, h2, h3⟩; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num
  · rw [koplanarni _ _ _ hli]; simp only [hc, v3_eq]
    constructor
    · rintro ⟨α, β, h1, h2, h3⟩; linarith
    · rintro rfl; exact ⟨2, 3, by norm_num, by norm_num, by norm_num⟩
  · apply not_not.mp
    rw [koplanarni _ _ _ hli]; simp only [hc, v3_eq]; rintro ⟨α, β, h1, h2, h3⟩; linarith

/-- Naloga 2 a), korak 1: α a⃗ + β b⃗ = (α + 2β, β, 2α − β) je enako (4, 1, 3) natanko tedaj, ko veljajo tri enačbe.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga2a-sistem
besedilo: »a) Iščemo $\alpha$ in $\beta$, da je $\alpha\vec a + \beta\vec b = (\alpha + 2\beta, \beta, 2\alpha - \beta) = (4, 1, 3)$.« -/
theorem naloga2a_sistem (α β : ℝ) : α • (!₂[1, 0, 2] : R3) + β • !₂[2, 1, -1] = !₂[α + 2 * β, β, 2 * α - β] ∧
    ((!₂[α + 2 * β, β, 2 * α - β] : R3) = !₂[4, 1, 3] ↔ α + 2 * β = 4 ∧ β = 1 ∧ 2 * α - β = 3) :=
  ⟨naloga2.1 α β, v3_eq⟩

/-- Naloga 2 a), korak 2: prvi dve enačbi dasta β = 1 in α = 4 − 2 = 2, tretja drži (2·2 − 1 = 3): d⃗ = 2a⃗ + b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga2a-resitev
besedilo: »a) Iz druge komponente $\beta = 1$, iz prve $\alpha = 4 - 2 = 2$. Preizkus s tretjo: $2 \cdot 2 - 1 = 3$. Torej $\vec d = 2\vec a + \vec b$.« -/
theorem naloga2a_resitev : (∀ α β : ℝ, (α + 2 * β = 4 ∧ β = 1) ↔ (α = 4 - 2 ∧ β = 1)) ∧ (4:ℝ) - 2 = 2 ∧
    2 * (2:ℝ) - 1 = 3 ∧ (!₂[4, 1, 3] : R3) = (2:ℝ) • !₂[1, 0, 2] + !₂[2, 1, -1] := by
  refine ⟨fun α β => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, h2⟩, fun ⟨h1, h2⟩ => ⟨by linarith, h2⟩⟩, by norm_num,
    by norm_num, by rw [v3_smul, v3_add]; norm_num⟩

/-- Naloga 2 b), korak 3: a⃗ = (1, 0, 2) in b⃗ = (2, 1, −1) nista kolinearna (0 = k·1 in 1 = k·0 ne gre), zato je c⃗ v njuni
ravnini natanko tedaj, ko je c⃗ = α a⃗ + β b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga2b-ravnina
besedilo: »b) Vektorja $\vec a$ in $\vec b$ nista kolinearna (druga komponenta $\vec a$ je $0$, druga komponenta $\vec b$ pa ne), zato določata ravnino. Vektor $\vec c$ leži v njej natanko tedaj, ko je $\vec c = \alpha\vec a + \beta\vec b$.« -/
theorem naloga2b_ravnina : ¬ Collinear ℝ ({0, !₂[1, 0, 2], !₂[2, 1, -1]} : Set R3) ∧ (!₂[1, 0, 2] : R3) 1 = 0 ∧ (!₂[2, 1, -1] : R3) 1 ≠ 0 ∧
    ∀ c : R3, Coplanar ℝ ({0, !₂[1, 0, 2], !₂[2, 1, -1], c} : Set R3) ↔ ∃ α β : ℝ, c = α • !₂[1, 0, 2] + β • !₂[2, 1, -1] := by
  have h : ¬ Collinear ℝ ({0, !₂[1, 0, 2], !₂[2, 1, -1]} : Set R3) := by
    rw [kolinearna_iff, not_not]; exact v3_neodv (by norm_num)
  exact ⟨h, by simp, by simp, fun c => ravnina_kombinacija _ _ c h⟩

/-- Naloga 2 b), korak 4: (α + 2β, β, 2α − β) = (u, 3, 1) natanko pri β = 3, α = 2 (2α − 3 = 1) in u = 2 + 2·3 = 8.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga2b-u
besedilo: »b) $(\alpha + 2\beta, \beta, 2\alpha - \beta) = (u, 3, 1)$: iz druge komponente $\beta = 3$, iz tretje $2\alpha - 3 = 1$, torej $\alpha = 2$. Prva komponenta da $u = 2 + 2 \cdot 3 = 8$.« -/
theorem naloga2b_u (α β u : ℝ) : ((!₂[α + 2 * β, β, 2 * α - β] : R3) = !₂[u, 3, 1] ↔ β = 3 ∧ 2 * α - 3 = 1 ∧ u = α + 2 * 3) ∧
    (2 * α - 3 = 1 ↔ α = 2) ∧ (2:ℝ) + 2 * 3 = 8 ∧ ((!₂[α + 2 * β, β, 2 * α - β] : R3) = !₂[u, 3, 1] ↔ β = 3 ∧ α = 2 ∧ u = 8) := by
  rw [v3_eq]
  refine ⟨⟨?_, ?_⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, ⟨?_, ?_⟩⟩
  · rintro ⟨h1, rfl, h3⟩; exact ⟨rfl, h3, h1.symm⟩
  · rintro ⟨rfl, h2, h3⟩; exact ⟨h3.symm, rfl, h2⟩
  · rintro ⟨h1, rfl, h3⟩; exact ⟨rfl, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Naloga 2 c), korak 5: prvi dve komponenti (α + 2β, β, 2α − β) = (0, 1, 1) dasta natanko β = 1, α = −2.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga2c-sistem
besedilo: »c) Iz $(\alpha + 2\beta, \beta, 2\alpha - \beta) = (0, 1, 1)$ dobimo iz druge komponente $\beta = 1$ in iz prve $\alpha = -2$.« -/
theorem naloga2c_sistem (α β : ℝ) : ((!₂[α + 2 * β, β, 2 * α - β] : R3) = !₂[0, 1, 1] ↔ α + 2 * β = 0 ∧ β = 1 ∧ 2 * α - β = 1) ∧
    (α + 2 * β = 0 ∧ β = 1 ↔ α = -2 ∧ β = 1) := by
  refine ⟨v3_eq, ⟨fun ⟨h1, h2⟩ => ⟨by linarith, h2⟩, fun ⟨h1, h2⟩ => ⟨by linarith, h2⟩⟩⟩

/-- Naloga 2 c), korak 6: tretja komponenta je 2·(−2) − 1 = −5 ≠ 1, zato e⃗ = (0, 1, 1) ni kombinacija a⃗ in b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga2c-protislovje
besedilo: »c) Tretja komponenta bi morala biti $1$, a je $2 \cdot (-2) - 1 = -5$. Enačbe niso hkrati izpolnjene, zato $\vec e$ ni linearna kombinacija $\vec a$ in $\vec b$.« -/
theorem naloga2c_protislovje : 2 * (-2:ℝ) - 1 = -5 ∧ (-5:ℝ) ≠ 1 ∧ (¬ ∃ α β : ℝ, α + 2 * β = 0 ∧ β = 1 ∧ 2 * α - β = 1) ∧
    (¬ ∃ α β : ℝ, (!₂[0, 1, 1] : R3) = α • !₂[1, 0, 2] + β • !₂[2, 1, -1]) ∧ ¬ Coplanar ℝ ({0, !₂[1, 0, 2], !₂[2, 1, -1], !₂[0, 1, 1]} : Set R3) := by
  have h : ¬ ∃ α β : ℝ, α + 2 * β = 0 ∧ β = 1 ∧ 2 * α - β = 1 := fun ⟨α, β, h1, h2, h3⟩ => by linarith
  have h' : ¬ ∃ α β : ℝ, (!₂[0, 1, 1] : R3) = α • !₂[1, 0, 2] + β • !₂[2, 1, -1] := fun ⟨α, β, e⟩ => by
    rw [naloga2.1, eq_comm, v3_eq] at e; exact h ⟨α, β, e⟩
  exact ⟨by norm_num, by norm_num, h, h', by rw [naloga2b_ravnina.2.2.2]; exact h'⟩

/-- Naloga 3 a): AD : DB = 1 : 2 in razpolovišče M stranice AC dasta AD⃗ = a⃗/3, AM⃗ = b⃗/2,
CD⃗ = AD⃗ − AC⃗ = a⃗/3 − b⃗ in BM⃗ = AM⃗ − AB⃗ = b⃗/2 − a⃗ (a⃗ = AB⃗, b⃗ = AC⃗).
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3a
besedilo: »a) $\overrightarrow{AD} = \frac{1}{3}\vec a$ in $\overrightarrow{AM} = \frac{1}{2}\vec b$. Zato $\overrightarrow{CD} = \overrightarrow{AD} - \overrightarrow{AC} = \frac{1}{3}\vec a - \vec b$ in $\overrightarrow{BM} = \overrightarrow{AM} - \overrightarrow{AB} = \frac{1}{2}\vec b - \vec a$.« -/
theorem naloga3a (A B C D M : W) (hD : Deli 1 2 A B D) (hM : Deli 1 1 A C M) : D - A = (1 / 3 : ℝ) • (B - A) ∧ M - A = (1 / 2 : ℝ) • (C - A) ∧
    D - C = (D - A) - (C - A) ∧ D - C = (1 / 3 : ℝ) • (B - A) - (C - A) ∧ M - B = (M - A) - (B - A) ∧ M - B = (1 / 2 : ℝ) • (C - A) - (B - A) := by
  rw [deli_iff (by norm_num) (by norm_num)] at hD hM
  subst hD hM; refine ⟨?_, ?_, by abel, ?_, by abel, ?_⟩ <;> module
example := naloga3a (!₂[0, 0] : R2) (!₂[10, 5]) (!₂[5, 10]) _ _ ((deli_iff (by norm_num) (by norm_num)).2 rfl)
  ((deli_iff (by norm_num) (by norm_num)).2 rfl)

/-- Naloga 3 b), prva pot: za CD⃗ = a⃗/3 − b⃗ je Q na daljici CD natanko tedaj, ko je za neki λ ∈ [0, 1]
AQ⃗ = b⃗ + λ(a⃗/3 − b⃗) = (λ/3)a⃗ + (1 − λ)b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3b-prva
besedilo: »b) Prva pot, $Q$ leži na $CD$: $\overrightarrow{AQ} = \vec b + \lambda\left(\frac{1}{3}\vec a - \vec b\right) = \frac{\lambda}{3}\vec a + (1 - \lambda)\vec b$.« -/
theorem naloga3b_prva (A B C D Q : W) (hD : Deli 1 2 A B D) :
    (Q ∈ segment ℝ C D ↔ ∃ l : ℝ, 0 ≤ l ∧ l ≤ 1 ∧ Q - A = (C - A) + l • ((1 / 3 : ℝ) • (B - A) - (C - A))) ∧
    ∀ l : ℝ, (C - A) + l • ((1 / 3 : ℝ) • (B - A) - (C - A)) = (l / 3) • (B - A) + (1 - l) • (C - A) := by
  refine ⟨?_, fun l => by module⟩
  rw [deli_iff (by norm_num) (by norm_num)] at hD
  subst hD; rw [seg_iff]
  simp only [show ∀ l : ℝ, (C - A) + l • ((1 / 3 : ℝ) • (B - A) - (C - A)) =
    (C + l • (((1:ℝ) + 2)⁻¹ • ((2:ℝ) • A + (1:ℝ) • B) - C)) - A from fun l => by module, sub_left_inj]
example := naloga3b_prva (!₂[0, 0] : R2) (!₂[10, 5]) (!₂[5, 10]) _ (!₂[4, 5]) ((deli_iff (by norm_num) (by norm_num)).2 rfl)

/-- Naloga 3 b), druga pot: za razpolovišče M stranice AC je Q na daljici BM natanko tedaj, ko je za neki μ ∈ [0, 1]
AQ⃗ = a⃗ + μ(b⃗/2 − a⃗) = (1 − μ)a⃗ + (μ/2)b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3b-druga
besedilo: »b) Druga pot, $Q$ leži na $BM$: $\overrightarrow{AQ} = \vec a + \mu\left(\frac{1}{2}\vec b - \vec a\right) = (1 - \mu)\vec a + \frac{\mu}{2}\vec b$.« -/
theorem naloga3b_druga (A B C M Q : W) (hM : Deli 1 1 A C M) :
    (Q ∈ segment ℝ B M ↔ ∃ μ : ℝ, 0 ≤ μ ∧ μ ≤ 1 ∧ Q - A = (B - A) + μ • ((1 / 2 : ℝ) • (C - A) - (B - A))) ∧
    ∀ μ : ℝ, (B - A) + μ • ((1 / 2 : ℝ) • (C - A) - (B - A)) = (1 - μ) • (B - A) + (μ / 2) • (C - A) := by
  refine ⟨?_, fun μ => by module⟩
  rw [deli_iff (by norm_num) (by norm_num)] at hM
  subst hM; rw [seg_iff]
  simp only [show ∀ μ : ℝ, (B - A) + μ • ((1 / 2 : ℝ) • (C - A) - (B - A)) =
    (B + μ • (((1:ℝ) + 1)⁻¹ • ((1:ℝ) • A + (1:ℝ) • C) - B)) - A from fun μ => by module, sub_left_inj]
example := naloga3b_druga (!₂[0, 0] : R2) (!₂[10, 5]) (!₂[5, 10]) _ (!₂[4, 5]) ((deli_iff (by norm_num) (by norm_num)).2 rfl)

/-- Naloga 3 a), b): z a⃗ = AB⃗, b⃗ = AC⃗, AD⃗ = a⃗/3, AM⃗ = b⃗/2 je CD⃗ = a⃗/3 − b⃗, BM⃗ = b⃗/2 − a⃗; po poti čez CD
AQ⃗ = b⃗ + λ(a⃗/3 − b⃗) = (λ/3)a⃗ + (1 − λ)b⃗, po poti čez BM AQ⃗ = a⃗ + μ(b⃗/2 − a⃗) = (1 − μ)a⃗ + (μ/2)b⃗.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3ab
besedilo: »$\overrightarrow{AD} = \frac{1}{3}\vec a$ in $\overrightarrow{AM} = \frac{1}{2}\vec b$. Zato $\overrightarrow{CD} = \overrightarrow{AD} - \overrightarrow{AC} = \frac{1}{3}\vec a - \vec b$ in $\overrightarrow{BM} = \overrightarrow{AM} - \overrightarrow{AB} = \frac{1}{2}\vec b - \vec a$. 2. b) $\vec a$ in $\vec b$ ležita na stranicah trikotnika, ki nista na isti premici, zato nista kolinearna. Dva nekolinearna vektorja sta linearno neodvisna, zato smemo pri njiju primerjati koeficiente. 3. b) Prva pot, $Q$ leži na $CD$: $\overrightarrow{AQ} = \vec b + \lambda\left(\frac{1}{3}\vec a - \vec b\right) = \frac{\lambda}{3}\vec a + (1 - \lambda)\vec b$. 4. b) Druga pot, $Q$ leži na $BM$: $\overrightarrow{AQ} = \vec a + \mu\left(\frac{1}{2}\vec b - \vec a\right) = (1 - \mu)\vec a + \frac{\mu}{2}\vec b$.« -/
theorem naloga3ab (A B C : V) (l μ : ℝ) : (A + (1 / 3 : ℝ) • (B - A)) - C = (1 / 3 : ℝ) • (B - A) - (C - A) ∧
    (A + (1 / 2 : ℝ) • (C - A)) - B = (1 / 2 : ℝ) • (C - A) - (B - A) ∧
    (C - A) + l • ((1 / 3 : ℝ) • (B - A) - (C - A)) = (l / 3) • (B - A) + (1 - l) • (C - A) ∧
    (B - A) + μ • ((1 / 2 : ℝ) • (C - A) - (B - A)) = (1 - μ) • (B - A) + (μ / 2) • (C - A) := by
  refine ⟨by abel, by abel, by module, by module⟩

/-- Naloga 3 c): pri neodvisnih a⃗, b⃗ se poti ujemata natanko pri λ = 3/5, μ = 4/5 (λ/3 = 1 − μ,
1 − λ = μ/2, 5λ/6 = 1/2); CQ : QD = 3 : 2 (2·CQ⃗ = 3·QD⃗) in BQ : QM = 4 : 1 (1·BQ⃗ = 4·QM⃗); AQ⃗ = a⃗/5 + 2b⃗/5.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3c
besedilo: »Primerjamo koeficiente: $\frac{\lambda}{3} = 1 - \mu$ in $1 - \lambda = \frac{\mu}{2}$. Iz prve enačbe $\mu = 1 - \frac{\lambda}{3}$, vstavimo v drugo: $1 - \lambda = \frac{1}{2} - \frac{\lambda}{6}$, torej $\frac{5\lambda}{6} = \frac{1}{2}$ in $\lambda = \frac{3}{5}$, $\mu = \frac{4}{5}$. 6. c) $\lambda = \frac{3}{5}$ pomeni $CQ : QD = 3 : 2$, $\mu = \frac{4}{5}$ pa $BQ : QM = 4 : 1$.« -/
theorem naloga3c (A B C : V) (h : LinearIndependent ℝ ![B - A, C - A]) (l μ : ℝ) :
    ((l / 3) • (B - A) + (1 - l) • (C - A) = (1 - μ) • (B - A) + (μ / 2) • (C - A) ↔ l = 3 / 5 ∧ μ = 4 / 5) ∧
    (∀ l μ : ℝ, (l / 3 = 1 - μ ∧ 1 - l = μ / 2) ↔ (μ = 1 - l / 3 ∧ 5 * l / 6 = 1 / 2)) ∧
    (2:ℝ) • ((C + (3 / 5 : ℝ) • ((A + (1 / 3 : ℝ) • (B - A)) - C)) - C) =
    (3:ℝ) • ((A + (1 / 3 : ℝ) • (B - A)) - (C + (3 / 5 : ℝ) • ((A + (1 / 3 : ℝ) • (B - A)) - C))) ∧
    (1:ℝ) • ((B + (4 / 5 : ℝ) • ((A + (1 / 2 : ℝ) • (C - A)) - B)) - B) =
    (4:ℝ) • ((A + (1 / 2 : ℝ) • (C - A)) - (B + (4 / 5 : ℝ) • ((A + (1 / 2 : ℝ) • (C - A)) - B))) ∧
    (C + (3 / 5 : ℝ) • ((A + (1 / 3 : ℝ) • (B - A)) - C)) - A = (1 / 5 : ℝ) • (B - A) + (2 / 5 : ℝ) • (C - A) := by
  refine ⟨⟨fun he => ?_, fun ⟨h1, h2⟩ => by subst h1 h2; module⟩,
    fun l μ => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩,
    by module, by module, by module⟩
  obtain ⟨-, h1, h2⟩ := primerjava_koeficientov _ _ h _ _ _ _ he
  constructor <;> linarith
example :=
  have w : LinearIndependent ℝ ![(!₂[10, 5] : R2) - (!₂[0, 0]), (!₂[5, 10]) - (!₂[0, 0])] := tri2 (by norm_num)
  naloga3c (h := w)

/-- Naloga 3 c), korak 5: pri neodvisnih a⃗, b⃗ sta zapisa enaka natanko pri λ/3 = 1 − μ in 1 − λ = μ/2; to je
μ = 1 − λ/3 in 1 − λ = 1/2 − λ/6, torej 5λ/6 = 1/2, λ = 3/5, μ = 4/5.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3c-koeficienta
besedilo: »c) Primerjamo koeficiente: $\frac{\lambda}{3} = 1 - \mu$ in $1 - \lambda = \frac{\mu}{2}$. Iz prve enačbe $\mu = 1 - \frac{\lambda}{3}$, vstavimo v drugo: $1 - \lambda = \frac{1}{2} - \frac{\lambda}{6}$, torej $\frac{5\lambda}{6} = \frac{1}{2}$ in $\lambda = \frac{3}{5}$, $\mu = \frac{4}{5}$.« -/
theorem naloga3c_koeficienta (a b : V) (h : LinearIndependent ℝ ![a, b]) (l μ : ℝ) :
    ((l / 3) • a + (1 - l) • b = (1 - μ) • a + (μ / 2) • b ↔ l / 3 = 1 - μ ∧ 1 - l = μ / 2) ∧
    (l / 3 = 1 - μ ∧ 1 - l = μ / 2 ↔ μ = 1 - l / 3 ∧ 1 - l = 1 / 2 - l / 6) ∧
    (1 - l = 1 / 2 - l / 6 ↔ 5 * l / 6 = 1 / 2) ∧ (5 * l / 6 = 1 / 2 ↔ l = 3 / 5) ∧ (l / 3 = 1 - μ ∧ 1 - l = μ / 2 ↔ l = 3 / 5 ∧ μ = 4 / 5) := by
  refine ⟨⟨fun e => (primerjava_koeficientov a b h _ _ _ _ e).2, fun ⟨h1, h2⟩ => by rw [h1, h2]⟩, ?_, ?_, ?_, ?_⟩ <;>
    constructor <;> intro h <;> first | linarith | constructor <;> linarith [h.1, h.2]
example := naloga3c_koeficienta (!₂[10, 5] : R2) (!₂[5, 10]) (v2_neodv (by norm_num)) (3 / 5) (4 / 5)

/-- Presečišče Q daljic CD in BM v trikotniku ABC je A + a⃗/5 + 2b⃗/5.
pomozno -/
theorem naloga3_q (A B C D M Q : W) (h : LinearIndependent ℝ ![B - A, C - A]) (hD : Deli 1 2 A B D)
    (hM : Deli 1 1 A C M) : (Q ∈ segment ℝ C D ∧ Q ∈ segment ℝ B M) ↔ Q - A = (1 / 5 : ℝ) • (B - A) + (2 / 5 : ℝ) • (C - A) := by
  obtain ⟨p1, p2⟩ := naloga3b_prva A B C D Q hD; obtain ⟨d1, d2⟩ := naloga3b_druga A B C M Q hM; rw [p1, d1]
  constructor
  · rintro ⟨⟨l, -, -, hl⟩, ⟨μ, -, -, hμ⟩⟩; rw [p2] at hl; rw [d2] at hμ; have := naloga3c_koeficienta _ _ h l μ
    rw [hl, (this.2.2.2.2.1 (this.1.1 (hl.symm.trans hμ))).1]; module
  · intro e; exact ⟨⟨3 / 5, by norm_num, by norm_num, by rw [e]; module⟩, ⟨4 / 5, by norm_num, by norm_num, by rw [e]; module⟩⟩

/-- Naloga 3 c), korak 6: CQ⃗ = 3/5·CD⃗ pomeni CQ : QD = 3 : 2, BQ⃗ = 4/5·BM⃗ pa BQ : QM = 4 : 1.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3c-razmerji
besedilo: »c) $\lambda = \frac{3}{5}$ pomeni $CQ : QD = 3 : 2$, $\mu = \frac{4}{5}$ pa $BQ : QM = 4 : 1$.« -/
theorem naloga3c_razmerji (B C D M Q : W) : (Q - C = (3 / 5 : ℝ) • (D - C) ↔ Deli 3 2 C D Q) ∧ (Q - B = (4 / 5 : ℝ) • (M - B) ↔ Deli 4 1 B M Q) := by
  rw [deli_iff' (by norm_num) (by norm_num), deli_iff' (by norm_num) (by norm_num), sub_eq_iff_eq_add', sub_eq_iff_eq_add']
  norm_num

/-- Naloga 3 d), korak 7: v trikotniku A(0, 0), B(10, 5), C(5, 10) je presečišče Q daljic CD in BM natanko točka z
AQ⃗ = a⃗/5 + 2b⃗/5 = (2, 1) + (2, 4) = (4, 5), torej Q(4, 5).
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3d-q
besedilo: »d) Iz koraka 3 je $\overrightarrow{AQ} = \frac{1}{5}\vec a + \frac{2}{5}\vec b$, kjer je $\vec a = (10, 5)$ in $\vec b = (5, 10)$. Torej $\overrightarrow{AQ} = (2, 1) + (2, 4) = (4, 5)$ in ker je $A$ izhodišče, je $Q(4, 5)$.« -/
theorem naloga3d_q (D M Q : R2) (hD : Deli 1 2 !₂[0, 0] !₂[10, 5] D) (hM : Deli 1 1 !₂[0, 0] !₂[5, 10] M) :
    ((Q ∈ segment ℝ !₂[5, 10] D ∧ Q ∈ segment ℝ !₂[10, 5] M) ↔ Q - !₂[0, 0] = (1 / 5 : ℝ) • !₂[10, 5] + (2 / 5 : ℝ) • !₂[5, 10]) ∧
    (1 / 5 : ℝ) • (!₂[10, 5] : R2) + (2 / 5 : ℝ) • !₂[5, 10] = !₂[2, 1] + !₂[2, 4] ∧ (!₂[2, 1] : R2) + !₂[2, 4] = !₂[4, 5] ∧
    ((Q ∈ segment ℝ !₂[5, 10] D ∧ Q ∈ segment ℝ !₂[10, 5] M) ↔ Q = !₂[4, 5]) := by
  have e0 : (!₂[0, 0] : R2) = 0 := by ext i; fin_cases i <;> rfl
  have h := naloga3_q (!₂[0, 0] : R2) !₂[10, 5] !₂[5, 10] D M Q (tri2 (by norm_num)) hD hM
  rw [e0] at h ⊢; simp only [sub_zero] at h ⊢
  have e1 : (1 / 5 : ℝ) • (!₂[10, 5] : R2) + (2 / 5 : ℝ) • !₂[5, 10] = !₂[2, 1] + !₂[2, 4] := by
    simp only [v2_add, v2_smul]; norm_num
  have e2 : (!₂[2, 1] : R2) + !₂[2, 4] = !₂[4, 5] := by rw [v2_add]; norm_num
  exact ⟨h, e1, e2, by rw [h, e1, e2]⟩
example := naloga3d_q _ _ (!₂[4, 5]) ((deli_iff (by norm_num) (by norm_num)).2 rfl) ((deli_iff (by norm_num) (by norm_num)).2 rfl)

/-- Naloga 3 d), korak 8: težišče je T = ((0 + 10 + 5)/3, (0 + 5 + 10)/3) = (5, 5); Q(4, 5) ≠ T ni na vseh težiščnicah; D z
AD : DB = 1 : 2 ni razpolovišče AB.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3d-tezisce
besedilo: »d) Težišče: $x_T = \frac{0 + 10 + 5}{3} = 5$ in $y_T = \frac{0 + 5 + 10}{3} = 5$, torej $T(5, 5)$. Točki sta različni; $Q$ ni težišče, ker $D$ ni razpolovišče stranice $AB$, zato $CD$ ni težiščnica.« -/
theorem naloga3d_tezisce : (∀ T : R2, NaTez !₂[0, 0] !₂[10, 5] !₂[5, 10] T ↔ T = !₂[(0 + 10 + 5) / 3, (0 + 5 + 10) / 3]) ∧
    ((0:ℝ) + 10 + 5) / 3 = 5 ∧ ((0:ℝ) + 5 + 10) / 3 = 5 ∧ (!₂[4, 5] : R2) ≠ !₂[5, 5] ∧ ¬ NaTez (!₂[0, 0] : R2) !₂[10, 5] !₂[5, 10] !₂[4, 5] ∧
    ∀ D : R2, Deli 1 2 !₂[0, 0] !₂[10, 5] D → ¬ Deli 1 1 !₂[0, 0] !₂[10, 5] D := by
  have h : ∀ T : R2, NaTez !₂[0, 0] !₂[10, 5] !₂[5, 10] T ↔ T = !₂[(0 + 10 + 5) / 3, (0 + 5 + 10) / 3] := fun T => by
    rw [natez_iff (tri2 (by norm_num))]; simp only [v2_add, v2_smul]; norm_num
  refine ⟨h, by norm_num, by norm_num, by rw [Ne, v2_eq]; norm_num, ?_, fun D hD hD' => ?_⟩
  · rw [h, v2_eq]; norm_num
  · rw [deli_iff (by norm_num) (by norm_num)] at hD hD'
    rw [hD] at hD'; simp only [v2_add, v2_smul, v2_eq] at hD'; norm_num at hD'
example := naloga3d_tezisce.2.2.2.2.2 _ ((deli_iff (by norm_num) (by norm_num)).2 rfl)

/-- Naloga 3 d): AQ⃗ = (1/5)(10, 5) + (2/5)(5, 10) = (2, 1) + (2, 4) = (4, 5), torej Q(4, 5); T = ((0 + 10 + 5)/3,
(0 + 5 + 10)/3) = (5, 5) ≠ Q, Q ni težišče.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3d
besedilo: »Iz koraka 3 je $\overrightarrow{AQ} = \frac{1}{5}\vec a + \frac{2}{5}\vec b$, kjer je $\vec a = (10, 5)$ in $\vec b = (5, 10)$. Torej $\overrightarrow{AQ} = (2, 1) + (2, 4) = (4, 5)$ in ker je $A$ izhodišče, je $Q(4, 5)$. 8. d) Težišče: $x_T = \frac{0 + 10 + 5}{3} = 5$ in $y_T = \frac{0 + 5 + 10}{3} = 5$, torej $T(5, 5)$. Točki sta različni; $Q$ ni težišče, ker $D$ ni razpolovišče stranice $AB$, zato $CD$ ni težiščnica.« -/
theorem naloga3d : (1 / 5 : ℝ) • (!₂[10, 5] : R2) = !₂[2, 1] ∧ (2 / 5 : ℝ) • (!₂[5, 10] : R2) = !₂[2, 4] ∧ (!₂[2, 1] : R2) + !₂[2, 4] = !₂[4, 5] ∧
    (3:ℝ)⁻¹ • ((!₂[0, 0] : R2) + !₂[10, 5] + !₂[5, 10]) = !₂[(0 + 10 + 5) / 3, (0 + 5 + 10) / 3] ∧
    (!₂[(0 + 10 + 5) / 3, (0 + 5 + 10) / 3] : R2) = !₂[5, 5] ∧ (!₂[4, 5] : R2) ≠ !₂[5, 5] := by
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by rw [Ne, v2_eq]; norm_num⟩ <;>
    simp only [v2_add, v2_smul] <;> norm_num

/-- Naloga 3, odgovor: CD⃗ = a⃗/3 − b⃗, BM⃗ = b⃗/2 − a⃗; presečišče Q daljic deli CD v razmerju 3 : 2 in BM v razmerju 4 : 1;
v danem trikotniku je Q(4, 5), T(5, 5) in Q ni težišče.
trditev: MAT-SS-3/vektorji-v-geometriji#naloga3-odgovor
besedilo: »Odgovor: a) $\overrightarrow{CD} = \frac{1}{3}\vec a - \vec b$, $\overrightarrow{BM} = \frac{1}{2}\vec b - \vec a$; c) $CQ : QD = 3 : 2$ in $BQ : QM = 4 : 1$; d) $Q(4, 5)$, $T(5, 5)$, $Q$ ni težišče.« -/
theorem naloga3_odgovor (A B C D M Q : W) (h : ¬ Collinear ℝ ({A, B, C} : Set W)) (hD : Deli 1 2 A B D)
    (hM : Deli 1 1 A C M) (hQ : Q ∈ segment ℝ C D ∧ Q ∈ segment ℝ B M) :
    D - C = (1 / 3 : ℝ) • (B - A) - (C - A) ∧ M - B = (1 / 2 : ℝ) • (C - A) - (B - A) ∧ Deli 3 2 C D Q ∧ Deli 4 1 B M Q ∧
    (∀ D M Q T : R2, Deli 1 2 !₂[0, 0] !₂[10, 5] D → Deli 1 1 !₂[0, 0] !₂[5, 10] M →
    Q ∈ segment ℝ !₂[5, 10] D ∧ Q ∈ segment ℝ !₂[10, 5] M → NaTez !₂[0, 0] !₂[10, 5] !₂[5, 10] T → Q = !₂[4, 5] ∧ T = !₂[5, 5] ∧ Q ≠ T) := by
  obtain ⟨-, -, -, hCD, -, hBM⟩ := naloga3a A B C D M hD hM; have e := (naloga3_q A B C D M Q ((trikotnik_iff A B C).2 h) hD hM).1 hQ
  refine ⟨hCD, hBM, (naloga3c_razmerji B C D M Q).1.1 ?_, (naloga3c_razmerji B C D M Q).2.1 ?_, fun D M Q T hD hM hQ hT => ?_⟩
  · rw [hCD, show Q - C = (Q - A) - (C - A) by abel, e]; module
  · rw [hBM, show Q - B = (Q - A) - (B - A) by abel, e]; module
  · have hQ' := (naloga3d_q D M Q hD hM).2.2.2.1 hQ; have hT' := (naloga3d_tezisce.1 T).1 hT; have hT'' : T = !₂[5, 5] := by rw [hT']; norm_num
    exact ⟨hQ', hT'', by rw [hQ', hT'']; exact naloga3d_tezisce.2.2.2.1⟩
example :=
  have hD : Deli 1 2 (!₂[0, 0] : R2) (!₂[10, 5]) _ := (deli_iff (by norm_num) (by norm_num)).2 rfl
  have hM : Deli 1 1 (!₂[0, 0] : R2) (!₂[5, 10]) _ := (deli_iff (by norm_num) (by norm_num)).2 rfl
  have hQ := (naloga3d_q _ _ (!₂[4, 5]) hD hM).2.2.2.2 rfl
  (naloga3_odgovor _ _ _ _ _ _ ((trikotnik_iff _ _ _).1 (tri2 (by norm_num))) hD hM hQ).2.2.2.2 _ _ _ _ hD hM hQ
    ((naloga3d_tezisce.1 _).2 rfl)

/-- Ustno vprašanje 1: za neodvisna a⃗, b⃗ in c⃗ = a⃗ + b⃗ noben par ni kolinearen (a⃗, c⃗ in b⃗, c⃗ sta neodvisna),
vsi trije pa so koplanarni (odvisni).
trditev: MAT-SS-3/vektorji-v-geometriji#ustno1
besedilo: »Vzemimo nekolinearna vektorja $\vec a$ in $\vec b$ ter tretji vektor $\vec c = \vec a + \vec b$. Nobena dva nista kolinearna, saj bi iz $\vec c = k\vec a$ sledilo $\vec b = (k - 1)\vec a$, kar ni res, in enako za $\vec b$. Vektorji so koplanarni, ker je $\vec c$ linearna kombinacija $\vec a$ in $\vec b$ in zato leži v ravnini, ki jo napenjata.« -/
theorem ustno1 (a b : V) (h : LinearIndependent ℝ ![a, b]) :
    LinearIndependent ℝ ![a, a + b] ∧ LinearIndependent ℝ ![b, a + b] ∧ ¬ LinearIndependent ℝ ![a, b, a + b] := by
  refine ⟨?_, ?_, (koplanarni a b _ h).2 ⟨1, 1, by simp⟩⟩ <;> rw [LinearIndependent.pair_iff] <;>
    intro s t hst
  · have := LinearIndependent.pair_iff.1 h (s + t) t (by rw [← hst]; module)
    constructor <;> linarith [this.1, this.2]
  · have := LinearIndependent.pair_iff.1 h t (s + t) (by rw [← hst]; module)
    constructor <;> linarith [this.1, this.2]
example :=
  have w : LinearIndependent ℝ ![(!₂[1, 0, 0] : R3), (!₂[0, 1, 0])] := v3_neodv (by norm_num)
  ustno1 (h := w)

/-! ## Preveri se -/

/-- Ustno vprašanje 2: neodvisnost dveh vektorjev pomeni »α a⃗ + β b⃗ = 0⃗ ⇒ α = β = 0«; dva sta neodvisna ⇔ nista kolinearna,
trije ⇔ niso koplanarni; iz α a⃗ + β b⃗ = γ a⃗ + δ b⃗ sledi (α − γ)a⃗ + (β − δ)b⃗ = 0⃗ in α = γ, β = δ.
trditev: MAT-SS-3/vektorji-v-geometriji#ustno2
besedilo: »Vektorja $\vec a$ in $\vec b$ sta linearno neodvisna, če iz $\alpha\vec a + \beta\vec b = \vec 0$ sledi $\alpha = \beta = 0$. Dva vektorja sta neodvisna natanko tedaj, ko nista kolinearna, trije natanko tedaj, ko niso koplanarni. Če velja $\alpha\vec a + \beta\vec b = \gamma\vec a + \delta\vec b$, desno stran odštejemo in dobimo $(\alpha - \gamma)\vec a + (\beta - \delta)\vec b = \vec 0$. Zaradi neodvisnosti sta oba koeficienta enaka nič, torej $\alpha = \gamma$ in $\beta = \delta$.« -/
theorem ustno2 (a b c : V) : (LinearIndependent ℝ ![a, b] ↔ ∀ α β : ℝ, α • a + β • b = 0 → α = 0 ∧ β = 0) ∧
    (LinearIndependent ℝ ![a, b] ↔ ¬ Collinear ℝ ({0, a, b} : Set V)) ∧ (LinearIndependent ℝ ![a, b, c] ↔ ¬ Coplanar ℝ ({0, a, b, c} : Set V)) ∧
    (∀ α β γ δ : ℝ, α • a + β • b = γ • a + δ • b ↔ (α - γ) • a + (β - δ) • b = 0) ∧
    (LinearIndependent ℝ ![a, b] → ∀ α β γ δ : ℝ, α • a + β • b = γ • a + δ • b → α = γ ∧ β = δ) := by
  refine ⟨LinearIndependent.pair_iff, by rw [kolinearna_iff, not_not], by rw [koplanarna_iff, not_not],
    fun α β γ δ => ?_, fun h α β γ δ e => (primerjava_koeficientov a b h α β γ δ e).2⟩
  rw [← sub_eq_zero, show α • a + β • b - (γ • a + δ • b) = (α - γ) • a + (β - δ) • b by module]
example := (ustno2 (!₂[2, 1] : R2) (!₂[1, 2]) 0).2.2.2.2 (v2_neodv (by norm_num)) 2 1 2 1 rfl

/-- Ustno vprašanje 3: težišče T leži na težiščnici CS (S razpolovišče AB) in jo deli CT : TS = 2 : 1; r⃗_S = (r⃗_A + r⃗_B)/2,
r⃗_T = (r⃗_C + 2r⃗_S)/3 (S je bližje T), 2r⃗_S = r⃗_A + r⃗_B, zato r⃗_T = (r⃗_A + r⃗_B + r⃗_C)/3.
trditev: MAT-SS-3/vektorji-v-geometriji#ustno3
besedilo: »Težišče $T$ leži na težiščnici $CS$, kjer je $S$ razpolovišče stranice $AB$, in jo deli v razmerju $CT : TS = 2 : 1$. Krajevni vektor razpolovišča je $\vec r_S = \frac{\vec r_A + \vec r_B}{2}$. Po formuli za delilno razmerje je $\vec r_T = \frac{\vec r_C + 2\,\vec r_S}{3}$, ker ima bližje krajišče $S$ večjo utež. Ko vstavimo $2\vec r_S = \vec r_A + \vec r_B$, dobimo $\vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3}$.« -/
theorem ustno3 (A B C S T : W) (h : ¬ Collinear ℝ ({A, B, C} : Set W)) (hS : Deli 1 1 A B S) (hT : NaTez A B C T) :
    T ∈ segment ℝ C S ∧ Deli 2 1 C S T ∧ S = (2:ℝ)⁻¹ • (A + B) ∧
    (Deli 2 1 C S T ↔ T = (3:ℝ)⁻¹ • (C + (2:ℝ) • S)) ∧ ‖S - T‖ < ‖T - C‖ ∧ (2:ℝ) • S = A + B ∧ T = (3:ℝ)⁻¹ • (A + B + C) := by
  have hS' : S = (2:ℝ)⁻¹ • (A + B) := by
    rw [deli_iff (by norm_num) (by norm_num)] at hS; rw [hS]; norm_num
  obtain ⟨-, -, h3, h4, h5⟩ := (tezisce_razmerje A B C h).2 T S hT hS'
  refine ⟨h3.1, h3, hS', by rw [deli_iff two_pos one_pos]; norm_num, ?_, h5, (tezisce_formula A B C T h).1 hT⟩
  have hne : S ≠ T := by
    rintro rfl; have h6 := h3.2; rw [sub_self, norm_zero, mul_zero, one_mul, norm_eq_zero, sub_eq_zero] at h6; subst h6
    exact h ((povzetek_tocke A B _).1 ⟨1 / 2, by rw [hS']; module⟩)
  have h7 := h3.2; have : 0 < ‖S - T‖ := norm_pos_iff.2 (sub_ne_zero.2 hne); linarith
example :=
  have h : LinearIndependent ℝ ![(!₂[7, 4] : R2) - (!₂[1, 1]), (!₂[4, 7]) - (!₂[1, 1])] := tri2 (by norm_num)
  ustno3 _ _ _ _ _ ((trikotnik_iff _ _ _).1 h) ((deli_iff (by norm_num) (by norm_num)).2 rfl) ((natez_iff h).2 rfl)

/-- Drugače (gugalnica): opora D je v ravnovesju za utež n v A in m v B (vsota navorov n·DA⃗ + m·DB⃗ = 0⃗) natanko tedaj, ko
je AD : DB = m : n; dvakrat težji B je dvakrat bližje opori. Tri enake uteži v ogliščih so v ravnovesju natanko v težišču.
trditev: MAT-SS-3/vektorji-v-geometriji#gugalnica
besedilo: »Če na desni sedi dvakrat težji otrok, mora biti opora dvakrat bližje njemu. Točka $D$ z $AD : DB = m : n$ je opora, pri kateri sta v ravnovesju utež $n$ v $A$ in utež $m$ v $B$. Zato v formuli $\vec r_A$ dobi $n$. Težišče je opora za tri enake uteži v ogliščih« -/
theorem gugalnica (A B C D T : W) (m n : ℝ) (hm : 0 < m) (hn : 0 < n) : (n • (A - D) + m • (B - D) = 0 ↔ Deli m n A B D) ∧
    ((1:ℝ) • (A - D) + (2:ℝ) • (B - D) = 0 → ‖A - D‖ = 2 * ‖B - D‖) ∧ ((A - T) + (B - T) + (C - T) = 0 ↔ T = (3:ℝ)⁻¹ • (A + B + C)) := by
  have key : ∀ m n : ℝ, 0 < m → 0 < n → (n • (A - D) + m • (B - D) = 0 ↔ Deli m n A B D) := fun m n hm hn => by
    rw [deli_iff hm hn, ← (delilno_razmerje A B D m n (by positivity)).2,
      ← (delilno_razmerje A B D m n (by positivity)).1, ← sub_eq_zero (a := n • (D - A)), ← neg_eq_zero]
    rw [show -(n • (A - D) + m • (B - D)) = n • (D - A) - m • (B - D) by module]
  refine ⟨key m n hm hn, fun h => ?_, ⟨fun h => ?_, fun h => by rw [h]; module⟩⟩
  · have := ((key 2 1 two_pos one_pos).1 h).2; rw [one_mul, norm_sub_rev] at this; exact this
  · calc T = (3:ℝ)⁻¹ • (A + B + C) - (3:ℝ)⁻¹ • ((A - T) + (B - T) + (C - T)) := by module
      _ = _ := by rw [h, smul_zero, sub_zero]
example := (gugalnica (!₂[0, 0] : R2) (!₂[3, 0]) 0 (!₂[2, 0]) 0 2 1 (by norm_num) (by norm_num)).2.1
  (by simp only [v2_sub, v2_smul, v2_add]; ext i; fin_cases i <;> norm_num)

/-- Preveri se 1: vzhod (1, 0) in severovzhod (1, 1) sta neodvisna (le ničelna kombinacija da 0⃗), čeprav nista
pravokotna (glej `napake`); (1, 0) in (3, 0) sta kolinearna in zato odvisna.
trditev: MAT-SS-3/vektorji-v-geometriji#kviz1
besedilo: »Dolžina ne odloča: $(1, 0)$ in $(3, 0)$ imata različni dolžini, pa sta kolinearna in zato odvisna.« -/
theorem kviz1 : LinearIndependent ℝ ![(!₂[1, 0] : R2), !₂[1, 1]] ∧ ¬ LinearIndependent ℝ ![(!₂[1, 0] : R2), !₂[3, 0]] := by
  refine ⟨(napake (0 : R2) 0 0).2.1, ?_⟩
  rw [dva_odvisna]; left; exact ⟨3, by rw [v2_smul]; norm_num⟩

/-- Preveri se 3, napačna izbira: vse točke ravnine dobiš pri nekolinearnih a⃗, b⃗; tu pa je b⃗ = (5, 5) − (1, 3) = (4, 2) = 2a⃗ in
vsaka kombinacija je večkratnik a⃗ = (2, 1), zato npr. (1, 2) ne dobiš.
trditev: MAT-SS-3/vektorji-v-geometriji#kviz3-vse-tocke
besedilo: »To velja le za nekolinearna vektorja. Z mreže preberi $\vec b = (4, 2) = 2\vec a$: kombinacija je spet večkratnik $\vec a$.« -/
theorem kviz3_vse_tocke : (∀ a b : R2, ¬ Collinear ℝ ({0, a, b} : Set R2) → ∀ v : R2, ∃ α β : ℝ, v = α • a + β • b) ∧
    (!₂[5, 5] : R2) - !₂[1, 3] = !₂[4, 2] ∧ (!₂[4, 2] : R2) = (2:ℝ) • !₂[2, 1] ∧
    (∀ α β : ℝ, ∃ k : ℝ, α • (!₂[2, 1] : R2) + β • !₂[4, 2] = k • !₂[2, 1]) ∧ ¬ ∃ α β : ℝ, (!₂[1, 2] : R2) = α • !₂[2, 1] + β • !₂[4, 2] := by
  have hb : (!₂[4, 2] : R2) = (2:ℝ) • !₂[2, 1] := by rw [v2_smul]; norm_num
  refine ⟨fun a b h v => (ravnina_kombinacija a b v h).1 ?_, by rw [v2_sub]; norm_num, hb, fun α β => ⟨α + 2 * β, by rw [hb]; module⟩, ?_⟩
  · rw [koplanarna_iff]; exact (vedno_odvisni ![a, b, v] 0 0).1
  · rintro ⟨α, β, e⟩; rw [v2_smul, v2_smul, v2_add, v2_eq] at e; linarith [e.1, e.2]
example := kviz3_vse_tocke.1 (!₂[2, 1]) (!₂[1, 2]) (by rw [kolinearna_iff, not_not]; exact v2_neodv (by norm_num))

/-- Preveri se 3: b⃗ = (5, 5) − (1, 3) = (4, 2) = 2a⃗ za a⃗ = (2, 1), zato je α a⃗ + β b⃗ = (α + 2β)a⃗: vse kombinacije
ležijo na premici skozi O v smeri a⃗ (in vsaka točka te premice je kombinacija).
trditev: MAT-SS-3/vektorji-v-geometriji#kviz3
besedilo: »$\vec b = (4, 2) = 2\vec a$, zato je $\alpha\vec a + \beta\vec b = (\alpha + 2\beta)\vec a$. Vsi konci ležijo na eni premici.« -/
theorem kviz3 : (!₂[5, 5] : R2) - !₂[1, 3] = !₂[4, 2] ∧ (!₂[4, 2] : R2) = (2:ℝ) • !₂[2, 1] ∧
    ∀ v : R2, (∃ α β : ℝ, v = α • !₂[2, 1] + β • !₂[4, 2]) ↔ ∃ k : ℝ, v = k • !₂[2, 1] := by
  have hb : (!₂[4, 2] : R2) = (2:ℝ) • !₂[2, 1] := by rw [v2_smul]; norm_num
  refine ⟨by rw [v2_sub]; norm_num, hb, fun v => ⟨?_, fun ⟨k, hk⟩ => ⟨k, 0, by rw [hk]; simp⟩⟩⟩
  rintro ⟨α, β, rfl⟩; exact ⟨α + 2 * β, by rw [hb, smul_smul, ← add_smul]; ring_nf⟩

/-- Preveri se 4: težišče A(2, −1), B(5, 3), C(−1, 7) ima y_T = (−1 + 3 + 7)/3 = 3 in x_T = (2 + 5 − 1)/3 = 2 (napačna 4,5 = 9/2 in 9 = −1 + 3 + 7).
trditev: MAT-SS-3/vektorji-v-geometriji#kviz4
besedilo: »$y_T = \frac{-1 + 3 + 7}{3} = 3$. Prva koordinata je $x_T = \frac{2 + 5 - 1}{3} = 2$.« -/
theorem kviz4 : (3:ℝ)⁻¹ • ((!₂[2, -1] : R2) + !₂[5, 3] + !₂[-1, 7]) = !₂[(2 + 5 - 1) / 3, (-1 + 3 + 7) / 3] ∧
    ((-1:ℝ) + 3 + 7) / 3 = 3 ∧ ((2:ℝ) + 5 - 1) / 3 = 2 ∧ ((-1:ℝ) + 3 + 7) / 2 = 4.5 ∧ (-1:ℝ) + 3 + 7 = 9 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  simp only [v2_add, v2_smul]; norm_num

/-- Preveri se 5: (p, 6) je vzporeden z (2, −3) natanko pri p = −4 (6 = −3k, k = −2, p = 2·(−2)).
trditev: MAT-SS-3/vektorji-v-geometriji#kviz5
besedilo: »Vzporedna smer pomeni $\vec b = k\vec a$. Iz druge komponente $6 = -3k$ dobiš $k = -2$, zato $p = 2 \cdot (-2) = -4$.« -/
theorem kviz5 (p : ℝ) : ((∃ k : ℝ, (!₂[p, 6] : R2) = k • !₂[2, -3]) ↔ p = -4) ∧ (∀ k : ℝ, 6 = -3 * k ↔ k = -2) ∧ 2 * (-2:ℝ) = -4 := by
  refine ⟨?_, fun k => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  simp only [v2_smul, v2_eq]
  constructor
  · rintro ⟨k, h1, h2⟩; have : k = -2 := by linarith
    subst this; linarith
  · rintro rfl; exact ⟨-2, by norm_num, by norm_num⟩

/-- Preveri se 5, napačna pot 4: (4, 6) ni večkratnik (2, −3); 6 = −3k velja natanko pri k = −2, zato (−4, 6) = −2·(2, −3) kaže
v nasprotno smer (negativen večkratnik).
trditev: MAT-SS-3/vektorji-v-geometriji#kviz5-predznak
besedilo: »Spregledal si predznak. Iz $6 = -3k$ je $k = -2$, druga ladja pluje v nasprotno smer.« -/
theorem kviz5_predznak : (¬ ∃ k : ℝ, (!₂[4, 6] : R2) = k • !₂[2, -3]) ∧ (∀ k : ℝ, 6 = -3 * k ↔ k = -2) ∧
    (!₂[-4, 6] : R2) = (-2:ℝ) • !₂[2, -3] ∧ SameRay ℝ (!₂[-4, 6] : R2) (-!₂[2, -3]) := by
  have e : (!₂[-4, 6] : R2) = (-2:ℝ) • !₂[2, -3] := by rw [v2_smul]; norm_num
  refine ⟨?_, (kviz5 0).2.1, e, ?_⟩
  · rintro ⟨k, h⟩; rw [v2_smul, v2_eq] at h; linarith [h.1, h.2]
  · rw [e, show (-2:ℝ) • (!₂[2, -3] : R2) = (2:ℝ) • -!₂[2, -3] by module]
    exact SameRay.sameRay_nonneg_smul_left _ (by norm_num)

/-- Preveri se 5, napačna pot −1: iz obrnjenega razmerja p/2 = −3/6 sledi p = −1, a (−1, 6) ni vzporeden z (2, −3); pravilno
p/2 = 6/(−3) velja natanko pri vzporednem (p, 6), to je p = −4.
trditev: MAT-SS-3/vektorji-v-geometriji#kviz5-razmerje
besedilo: »Razmerje si pri eni komponenti obrnil: $\frac{p}{2} = \frac{-3}{6}$. Pravilno je $\frac{p}{2} = \frac{6}{-3}$.« -/
theorem kviz5_razmerje (p : ℝ) : (p / 2 = -3 / 6 ↔ p = -1) ∧ (¬ ∃ k : ℝ, (!₂[-1, 6] : R2) = k • !₂[2, -3]) ∧
    ((∃ k : ℝ, (!₂[p, 6] : R2) = k • !₂[2, -3]) ↔ p / 2 = 6 / (-3)) ∧ (p / 2 = 6 / (-3) ↔ p = -4) := by
  have h : p / 2 = 6 / (-3) ↔ p = -4 := ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ?_, by rw [(kviz5 p).1, h], h⟩
  rintro ⟨k, h⟩; rw [v2_smul, v2_eq] at h; linarith [h.1, h.2]

/-- Blok RACUN (vrstice `vrednost`, ki niso že v drugih trditvah).
pomozno -/
theorem racun : (9:ℝ) / 3 = 3 ∧ (6:ℝ) / 2 = 3 ∧ (6:ℝ) / 3 = 2 ∧ (5:ℝ) / 2 = 2.5 ∧ ((1:ℝ) + 7 + 4) / 3 = 4 ∧
    ((1:ℝ) + 4 + 7) / 3 = 4 ∧ (2 * (1:ℝ) + 7) / 3 = 3 ∧ (2 * (1:ℝ) + 4) / 3 = 2 ∧ ((1:ℝ) + 4) / 2 = 2.5 ∧
    (1 * (1:ℝ) + 2 * 7) / 3 = 5 ∧ 3 * (3:ℝ) = 9 ∧ 2 * (2:ℝ) - 1 = 3 ∧ (∀ x : ℝ, 2 * x - 3 = 1 ↔ x = 2) ∧
    (∀ x y : ℝ, (x + 2 * y = 4 ∧ y = 1) ↔ x = 2 ∧ y = 1) ∧ (∀ b : ℝ, 7 = 2 * 2 + b ↔ b = 3) ∧
    (1 / 5 : ℝ) * 10 + (2 / 5) * 5 = 4 ∧ (1 / 5 : ℝ) * 5 + (2 / 5) * 10 = 5 ∧ ((0:ℝ) + 10 + 5) / 3 = 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num,
    fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun x y => ⟨fun ⟨h1, h2⟩ => ⟨by linarith, h2⟩, fun ⟨h1, h2⟩ => by subst h1 h2; norm_num⟩,
    fun b => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
example :=
  have w : LinearIndependent ℝ ![(!₂[1, 0] : R2), (!₂[0, 1])] := v2_neodv (by norm_num)
  primerjava_koeficientov (h := w) (α := 1) (β := 0) (γ := 1) (δ := 0) (he := rfl)
example :=
  kolinearnost_ravnina.2.2 1 0 0 0 (Or.inl one_ne_zero)

end Evklid.Lekcije.MAT_SS_3.VektorjiVGeometriji
