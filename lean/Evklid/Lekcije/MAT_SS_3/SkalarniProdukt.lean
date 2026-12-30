/-
vir: content/lessons/MAT-SS-3/skalarni-produkt.md
sha256: cddba5ff233a3b8f4752981ddb47d874c7a72281b3f04c8d4a47d4a01ed5bc3c
Model: vektorji v ℝ² / ℝ³ (`EuclideanSpace`, `!₂[…]`) ali v poljubnem realnem prostoru s skalarnim produktom;
a⃗·b⃗ = `inner ℝ a b`, kot φ = `InnerProductGeometry.angle` (arccos(a⃗·b⃗/(|a⃗||b⃗|)) ∈ [0, π]), stopinje = φ·180/π.
Leanov dogovor: `angle` z ničelnim vektorjem je π/2, zato `predznak` velja brez pogoja »neničelna« (za
neničelne vektorje je to trditev iz lekcije). Kot trikotnika ABC pri C je `EuclideanGeometry.angle A C B`, stranica je `dist`.
Projekcija b⃗ na a⃗ je pravokotna projekcija na premico z nosilko a⃗ (`Submodule.starProjection`); delo sile F⃗ na poti s⃗ je
F⃗·s⃗ (definicija). Enote so izpuščene; »≈« pomeni napako manj kot pol zadnjega zapisanega mesta.
Ni v Leanu: uvodni zgodbi (dokazana sta le računa 5·cos 60° in 20·cos 60°), podoba sence ob soncu; risba
(dokazane so koordinate); »premici sta pravokotni, ko sta pravokotna smerna vektorja, tudi mimobežni«
(dogovor/definicija; dokazan je račun v Preveri se 7); projekcija daljice na ravnino in palica (dokazan je le račun
2·cos 60° = 1 in |b⃗_a| = |b⃗|cos φ za oster kot); fizikalne razlage (del sile vzdolž poti telo premika, krmar, »Drugače: Z
analogijo«); da je α = arccos 0,314270 že pri zaokroženem kosinusu 71,6833° (dokazano je za točni cos α = 4/(9√2));
da je pol zmnožka stranice in višine ploščina kot mera; besedila nalog, vprašanja, dani podatki, simboli in točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.SkalarniProdukt

open InnerProductGeometry Real

/-- Ravnina ℝ² (vektor `!₂[a_x, a_y]`, skalarni produkt `inner ℝ`, kot `angle`). -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)

/-- Prostor ℝ³ (vektor `!₂[a_x, a_y, a_z]`). -/
abbrev R3 := EuclideanSpace ℝ (Fin 3)

/-- Razlaga in Povzetek (po komponentah): a⃗·b⃗ = a_x b_x + a_y b_y v ravnini.
trditev: MAT-SS-3/skalarni-produkt#skalarni2
besedilo: »$\quad \vec a \cdot \vec b = a_x b_x + a_y b_y$« -/
theorem skalarni2 (a₁ a₂ b₁ b₂ : ℝ) : inner ℝ (!₂[a₁, a₂] : R2) !₂[b₁, b₂] = a₁ * b₁ + a₂ * b₂ := by
  simp [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_two]; ring

/-- Razlaga in Povzetek (po komponentah): a⃗·b⃗ = a_x b_x + a_y b_y + a_z b_z v prostoru.
trditev: MAT-SS-3/skalarni-produkt#skalarni3
besedilo: »$$\vec a \cdot \vec b = a_x b_x + a_y b_y + a_z b_z$$« -/
theorem skalarni3 (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) : inner ℝ (!₂[a₁, a₂, a₃] : R3) !₂[b₁, b₂, b₃] = a₁ * b₁ + a₂ * b₂ + a₃ * b₃ := by
  simp [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_three]; ring

/-- Razlaga: dolžina v ravnini |a⃗| = √(a_x² + a_y²).
trditev: MAT-SS-3/skalarni-produkt#dolzina2
besedilo: »Od tod dobiš dolžino iz komponent: $|\vec a| = \sqrt{a_x^2 + a_y^2}$.« -/
theorem dolzina2 (a₁ a₂ : ℝ) : ‖(!₂[a₁, a₂] : R2)‖ = √(a₁ ^ 2 + a₂ ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two]

/-- Dolžina v prostoru |a⃗| = √(a_x² + a_y² + a_z²).
pomozno -/
theorem dolzina3 (a₁ a₂ a₃ : ℝ) : ‖(!₂[a₁, a₂, a₃] : R3)‖ = √(a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_three]

/-- Pomožno: razlika po komponentah v ravnini.
pomozno -/
theorem razlika2 (a₁ a₂ b₁ b₂ : ℝ) : (!₂[a₁, a₂] : R2) - !₂[b₁, b₂] = !₂[a₁ - b₁, a₂ - b₂] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: razlika po komponentah v prostoru.
pomozno -/
theorem razlika3 (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) : (!₂[a₁, a₂, a₃] : R3) - !₂[b₁, b₂, b₃] = !₂[a₁ - b₁, a₂ - b₂, a₃ - b₃] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: večkratnik po komponentah v ravnini.
pomozno -/
theorem produkt2 (k a₁ a₂ : ℝ) : k • (!₂[a₁, a₂] : R2) = !₂[k * a₁, k * a₂] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: večkratnik po komponentah v prostoru.
pomozno -/
theorem produkt3 (k a₁ a₂ a₃ : ℝ) : k • (!₂[a₁, a₂, a₃] : R3) = !₂[k * a₁, k * a₂, k * a₃] := by
  ext i; fin_cases i <;> simp

/-- Pomožno: vektor ravnine z neničelno komponento ni ničelni vektor.
pomozno -/
theorem nen2 {a₁ a₂ : ℝ} (h : a₁ ≠ 0 ∨ a₂ ≠ 0) : (!₂[a₁, a₂] : R2) ≠ 0 := fun e =>
  h.elim (· (by simpa using congrArg (fun v : R2 => v 0) e)) (· (by simpa using congrArg (fun v : R2 => v 1) e))

/-- Pomožno: vektor prostora z neničelno drugo ali tretjo komponento ni ničelni vektor.
pomozno -/
theorem nen3 {a₁ a₂ a₃ : ℝ} (h : a₂ ≠ 0 ∨ a₃ ≠ 0) : (!₂[a₁, a₂, a₃] : R3) ≠ 0 := fun e =>
  h.elim (· (by simpa using congrArg (fun v : R3 => v 1) e)) (· (by simpa using congrArg (fun v : R3 => v 2) e))

/-- Pomožno, približek korena: iz (a − d)² < x < (a + d)² sledi |√x − a| < d.
pomozno -/
theorem priblizek {x a d : ℝ} (h0 : 0 ≤ a - d) (hd : 0 < d) (h1 : (a - d) ^ 2 < x) (h2 : x < (a + d) ^ 2) : |√x - a| < d := by
  rw [abs_lt]; exact ⟨by linarith [(Real.lt_sqrt h0).2 h1], by linarith [(Real.sqrt_lt' (by linarith)).2 h2]⟩

/-- Pomožno: √(x²) = x za x ≥ 0 v obliki, ki jo potrebujejo računi dolžin.
pomozno -/
theorem koren_kvadrata {s x : ℝ} (hx : 0 ≤ x) (h : s = x ^ 2) : √s = x := by
  rw [h, Real.sqrt_sq hx]

example : (0:ℝ) ≤ 5 ∧ (25:ℝ) = 5 ^ 2 := by norm_num

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-! ## Splošna pravila (realni prostor s skalarnim produktom) -/

/-- Pomožno: vektorja (L, 0) in (M cos φ, M sin φ) imata dolžini L, M in oklepata kot φ ∈ [0, π].
pomozno -/
theorem polarno {L M φ : ℝ} (hL : 0 < L) (hM : 0 < M) (h0 : 0 ≤ φ) (h1 : φ ≤ π) :
    ‖(!₂[L, 0] : R2)‖ = L ∧ ‖(!₂[M * Real.cos φ, M * Real.sin φ] : R2)‖ = M ∧ angle (!₂[L, 0] : R2) !₂[M * Real.cos φ, M * Real.sin φ] = φ := by
  have n1 : ‖(!₂[L, 0] : R2)‖ = L := by rw [dolzina2]; exact koren_kvadrata hL.le (by ring)
  have n2 : ‖(!₂[M * Real.cos φ, M * Real.sin φ] : R2)‖ = M := by
    rw [dolzina2]; exact koren_kvadrata hM.le (by linear_combination M ^ 2 * Real.sin_sq_add_cos_sq φ)
  refine ⟨n1, n2, ?_⟩
  unfold angle
  rw [skalarni2, n1, n2, show (L * (M * Real.cos φ) + 0 * (M * Real.sin φ)) / (L * M) = Real.cos φ by
    field_simp; ring]
  exact Real.arccos_cos h0 h1

/-- Razlaga in Povzetek (definicija): a⃗·b⃗ = |a⃗||b⃗|cos φ, kjer je φ kot med vektorjema, 0 ≤ φ ≤ π; velja cos φ = a⃗·b⃗/(|a⃗||b⃗|) in a⃗·a⃗ = |a⃗|².
trditev: MAT-SS-3/skalarni-produkt#definicija
besedilo: »Skalarni produkt vektorjev $\vec a$ in $\vec b$ je število $\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$, kjer je $\varphi$ kot med vektorjema s skupnim začetkom in $0^\circ \le \varphi \le 180^\circ$.« -/
theorem definicija (a b : V) : inner ℝ a b = ‖a‖ * ‖b‖ * Real.cos (angle a b) ∧ 0 ≤ angle a b ∧ angle a b ≤ π ∧
    Real.cos (angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) ∧ inner ℝ a a = ‖a‖ ^ 2 := by
  refine ⟨by rw [← cos_angle_mul_norm_mul_norm]; ring, angle_nonneg a b, angle_le_pi a b, cos_angle a b, real_inner_self_eq_norm_sq a⟩

/-- Razlaga (pravokotnost in predznak): a⃗·b⃗ = 0 ↔ φ = π/2; a⃗·b⃗ > 0 ↔ φ < π/2 (oster kot); a⃗·b⃗ < 0 ↔ φ > π/2 (top kot).
trditev: MAT-SS-3/skalarni-produkt#predznak
besedilo: »Iz predznaka skalarnega produkta torej takoj razbereš vrsto kota: pozitiven pomeni oster kot, nič pravi kot, negativen top kot.« -/
theorem predznak (a b : V) : (inner ℝ a b = 0 ↔ angle a b = π / 2) ∧ (0 < inner ℝ a b ↔ angle a b < π / 2) ∧
    (inner ℝ a b < 0 ↔ π / 2 < angle a b) := by
  refine ⟨inner_eq_zero_iff_angle_eq_pi_div_two a b, ?_, inner_neg_iff_pi_div_two_lt_angle⟩
  rw [← not_le, ← not_le, inner_nonpos_iff_pi_div_two_le_angle]

/-- Razlaga (pravila računanja): a⃗·b⃗ = b⃗·a⃗, a⃗·(b⃗ + c⃗) = a⃗·b⃗ + a⃗·c⃗, (k a⃗)·b⃗ = k(a⃗·b⃗).
trditev: MAT-SS-3/skalarni-produkt#pravila
besedilo: »Za računanje velja še: $\vec a \cdot \vec b = \vec b \cdot \vec a$, $\vec a \cdot (\vec b + \vec c) = \vec a \cdot \vec b + \vec a \cdot \vec c$ in $(k\vec a) \cdot \vec b = k(\vec a \cdot \vec b)$.« -/
theorem pravila (a b c : V) (k : ℝ) : inner ℝ a b = inner ℝ b a ∧ inner ℝ a (b + c) = inner ℝ a b + inner ℝ a c ∧
    inner ℝ (k • a) b = k * inner ℝ a b :=
  ⟨real_inner_comm b a, inner_add_right a b c, real_inner_smul_left a b k⟩

/-- Pomožno: kot ABC (vrh B) je kot med vektorjema A − B in C − B.
pomozno -/
theorem kot_tock (A B C : V) : EuclideanGeometry.angle A B C = angle (A - B) (C - B) := rfl
example := polarno (L := 4) (M := 5) (φ := π / 3) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos])

/-- Formula iz Razlage, Primera 1, Povzetka in Ponovitve: a⃗·b⃗ = |a⃗||b⃗|cos φ; pri neničelnih vektorjih je kot φ med 0 in π s to
enačbo natanko določen.
trditev: MAT-SS-3/skalarni-produkt#definicija-kota
besedilo: »$\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$« -/
theorem definicija_kota (a b : V) : inner ℝ a b = ‖a‖ * ‖b‖ * Real.cos (angle a b) ∧
    (a ≠ 0 → b ≠ 0 → ∀ φ, 0 ≤ φ → φ ≤ π → (inner ℝ a b = ‖a‖ * ‖b‖ * Real.cos φ ↔ φ = angle a b)) := by
  refine ⟨(definicija a b).1, fun ha hb φ h0 h1 => ?_⟩
  rw [(definicija a b).1, mul_right_inj' (mul_ne_zero (norm_ne_zero_iff.2 ha) (norm_ne_zero_iff.2 hb))]
  exact ⟨fun h => Real.injOn_cos ⟨h0, h1⟩ ⟨angle_nonneg a b, angle_le_pi a b⟩ h.symm, fun h => by rw [h]⟩
example := (definicija_kota (!₂[4, 2] : R2) (!₂[1, 3])).2 (nen2 (Or.inl (by norm_num))) (nen2 (Or.inl (by norm_num))) (π / 4)
  (by positivity) (by linarith [Real.pi_pos])

/-- Razlaga: kot med vektorjema s skupnim začetkom O (do točk P in Q) je kot POQ, od lege začetka ni odvisen in v stopinjah meri med 0° in 180°.
trditev: MAT-SS-3/skalarni-produkt#skupen-zacetek
besedilo: »$\varphi$ kot med vektorjema, ko imata **skupen začetek**, $0^\circ \le \varphi \le 180^\circ$« -/
theorem skupen_zacetek (O P Q v : V) : EuclideanGeometry.angle P O Q = angle (P - O) (Q - O) ∧
    angle ((P + v) - (O + v)) ((Q + v) - (O + v)) = angle (P - O) (Q - O) ∧
    0 ≤ angle (P - O) (Q - O) * 180 / π ∧ angle (P - O) (Q - O) * 180 / π ≤ 180 := by
  refine ⟨rfl, by simp only [add_sub_add_right_eq_sub], ?_, ?_⟩
  · have := angle_nonneg (P - O) (Q - O); positivity
  · rw [div_le_iff₀ Real.pi_pos]; linarith [angle_le_pi (P - O) (Q - O)]

/-- Povzetek: kot vektorjev s skupnim začetkom je vedno med 0 in π, vsaka vrednost s tega intervala pa nastopi že pri neničelnih vektorjih v ravnini.
trditev: MAT-SS-3/skalarni-produkt#kot-obseg
besedilo: »$\varphi$ je kot med vektorjema s skupnim začetkom, $0^\circ \le \varphi \le 180^\circ$.« -/
theorem kot_obseg (O P Q : V) : EuclideanGeometry.angle P O Q = angle (P - O) (Q - O) ∧
    0 ≤ EuclideanGeometry.angle P O Q ∧ EuclideanGeometry.angle P O Q ≤ π ∧ ∀ φ, 0 ≤ φ → φ ≤ π → ∃ a b : R2, a ≠ 0 ∧ b ≠ 0 ∧ angle a b = φ := by
  refine ⟨rfl, angle_nonneg _ _, angle_le_pi _ _, fun φ h0 h1 => ?_⟩
  obtain ⟨n1, n2, h⟩ := polarno one_pos one_pos h0 h1
  exact ⟨_, _, norm_ne_zero_iff.1 (by rw [n1]; exact one_ne_zero), norm_ne_zero_iff.1 (by rw [n2]; exact one_ne_zero), h⟩
example := (kot_obseg (0 : R2) (!₂[1, 0]) (!₂[0, 1])).2.2.2 (π / 2) (by positivity) (by linarith [Real.pi_pos])

/-- Formula iz Razlage in Ponovitve: a⃗ ⊥ b⃗ natanko tedaj, ko je a⃗·b⃗ = 0; pravokotnost povesta kot π/2 in pravokotnost
nosilk (premic skozi izhodišče v smereh a⃗ in b⃗).
trditev: MAT-SS-3/skalarni-produkt#pravokotnost
besedilo: »$\vec a \perp \vec b \iff \vec a \cdot \vec b = 0$« -/
theorem pravokotnost (a b : V) : (angle a b = π / 2 ↔ inner ℝ a b = 0) ∧
    (Submodule.IsOrtho (Submodule.span ℝ {a}) (Submodule.span ℝ {b}) ↔ inner ℝ a b = 0) :=
  ⟨(predznak a b).1.symm, by simp [Submodule.isOrtho_span]⟩

/-- Povzetek: pri neničelnih a⃗, b⃗ je a⃗·b⃗ = 0 natanko tedaj, ko je |a⃗||b⃗|cos φ = 0, to natanko tedaj, ko je cos φ = 0, in to natanko pri φ = π/2.
trditev: MAT-SS-3/skalarni-produkt#pravokotna-nenicelna
besedilo: »Neničelna vektorja sta **pravokotna** natanko tedaj, ko je $\vec a \cdot \vec b = 0$.« -/
theorem pravokotna_nenicelna (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) : (inner ℝ a b = 0 ↔ ‖a‖ * ‖b‖ * Real.cos (angle a b) = 0) ∧
    (‖a‖ * ‖b‖ * Real.cos (angle a b) = 0 ↔ Real.cos (angle a b) = 0) ∧
    (Real.cos (angle a b) = 0 ↔ angle a b = π / 2) ∧ (inner ℝ a b = 0 ↔ angle a b = π / 2) := by
  have h1 : inner ℝ a b = 0 ↔ ‖a‖ * ‖b‖ * Real.cos (angle a b) = 0 := by rw [(definicija a b).1]
  have h2 : ‖a‖ * ‖b‖ * Real.cos (angle a b) = 0 ↔ Real.cos (angle a b) = 0 := by simp [ha, hb]
  exact ⟨h1, h2, (h1.trans h2).symm.trans (predznak a b).1, (predznak a b).1⟩
example := pravokotna_nenicelna (!₂[4, 2] : R2) (!₂[-1, 2]) (nen2 (Or.inl (by norm_num))) (nen2 (Or.inl (by norm_num)))

/-- Razlaga in Povzetek (kot): cos φ = a⃗·b⃗/(|a⃗||b⃗|), kot med 0 in π pa je s to vrednostjo kosinusa natanko določen.
trditev: MAT-SS-3/skalarni-produkt#kosinus-kota
besedilo: »$$\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$$« -/
theorem kosinus_kota (a b : V) : Real.cos (angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) ∧
    ∀ φ, 0 ≤ φ → φ ≤ π → (Real.cos φ = inner ℝ a b / (‖a‖ * ‖b‖) ↔ φ = angle a b) := by
  refine ⟨cos_angle a b, fun φ h0 h1 => ?_⟩
  rw [← cos_angle a b]; exact ⟨fun h => Real.injOn_cos ⟨h0, h1⟩ ⟨angle_nonneg a b, angle_le_pi a b⟩ h, fun h => by rw [h]⟩
example := (kosinus_kota (!₂[4, 2] : R2) (!₂[1, 3])).2 (π / 4) (by positivity) (by linarith [Real.pi_pos])

/-- Ponovitev: cos φ = a⃗·b⃗/(|a⃗||b⃗|); ulomek je vedno med −1 in 1, zato arkus kosinus obstaja in da kot φ.
trditev: MAT-SS-3/skalarni-produkt#kosinus-na-pamet
besedilo: »$\cos\varphi = \dfrac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$ (na pamet)« -/
theorem kosinus_na_pamet (a b : V) : Real.cos (angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) ∧
    -1 ≤ inner ℝ a b / (‖a‖ * ‖b‖) ∧ inner ℝ a b / (‖a‖ * ‖b‖) ≤ 1 ∧ angle a b = Real.arccos (inner ℝ a b / (‖a‖ * ‖b‖)) := by
  refine ⟨cos_angle a b, ?_, ?_, rfl⟩ <;> rw [← cos_angle a b]
  exacts [Real.neg_one_le_cos _, Real.cos_le_one _]

/-- Ponovitev, Postopek 5: kot je arkus kosinus količnika, izračunanega iz komponent; pravi kot je natanko pri a⃗·b⃗ = 0.
trditev: MAT-SS-3/skalarni-produkt#postopek-arccos
besedilo: »Kot izračunaj z $\arccos$; pri pravokotnosti preveri $\vec a \cdot \vec b = 0$.« -/
theorem postopek_arccos (a₁ a₂ a₃ b₁ b₂ b₃ : ℝ) : angle (!₂[a₁, a₂, a₃] : R3) !₂[b₁, b₂, b₃] = Real.arccos ((a₁ * b₁ + a₂ * b₂ + a₃ * b₃) /
    (√(a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) * √(b₁ ^ 2 + b₂ ^ 2 + b₃ ^ 2))) ∧
    (angle (!₂[a₁, a₂, a₃] : R3) !₂[b₁, b₂, b₃] = π / 2 ↔ inner ℝ (!₂[a₁, a₂, a₃] : R3) !₂[b₁, b₂, b₃] = 0) :=
  ⟨by unfold angle; rw [skalarni3, dolzina3, dolzina3], (predznak _ _).1.symm⟩

/-- Formula iz Razlage, Povzetka in Ponovitve: a⃗·a⃗ = |a⃗|², ker neničelni vektor sam s seboj oklepa kot 0; od tod |a⃗| = √(a⃗·a⃗).
trditev: MAT-SS-3/skalarni-produkt#sam-s-seboj
besedilo: »$\vec a \cdot \vec a = |\vec a|^2$« -/
theorem sam_s_seboj (a : V) : inner ℝ a a = ‖a‖ ^ 2 ∧ ‖a‖ = √(inner ℝ a a) ∧ (a ≠ 0 → angle a a = 0) :=
  ⟨real_inner_self_eq_norm_sq a, norm_eq_sqrt_real_inner a, angle_self⟩
example := (sam_s_seboj (!₂[3, 4] : R2)).2.2 (nen2 (Or.inl (by norm_num)))

/-- Ponovitev: za poljubna vektorja prostora je a⃗·b⃗ vsota zmnožkov istoležnih komponent.
trditev: MAT-SS-3/skalarni-produkt#komponente-na-pamet
besedilo: »$\vec a \cdot \vec b = a_x b_x + a_y b_y + a_z b_z$ (na pamet)« -/
theorem komponente_na_pamet (a b : R3) : inner ℝ a b = a 0 * b 0 + a 1 * b 1 + a 2 * b 2 := by
  simp [PiLp.inner_apply, Fin.sum_univ_three]; ring

/-- Razlaga (premica pravokotna na ravnino): če je n⃗ pravokoten na u⃗ in v⃗, je pravokoten na vsak vektor ravnine α u⃗ + β v⃗.
trditev: MAT-SS-3/skalarni-produkt#pravokotno-na-ravnino
besedilo: »Premica je pravokotna na ravnino, ko je vektor v njeni smeri pravokoten na dva nekolinearna vektorja te ravnine.« -/
theorem pravokotno_na_ravnino (n u v : V) (hu : inner ℝ n u = 0) (hv : inner ℝ n v = 0) (α β : ℝ) : inner ℝ n (α • u + β • v) = 0 := by
  rw [inner_add_right, real_inner_smul_right, real_inner_smul_right, hu, hv]; ring

example : inner ℝ (!₂[0, 0, 1] : R3) !₂[1, 0, 0] = 0 ∧ inner ℝ (!₂[0, 0, 1] : R3) !₂[0, 1, 0] = 0 := by
  rw [skalarni3, skalarni3]; norm_num
example :=
  have w : inner ℝ (!₂[0, 0, 1] : R3) (!₂[1, 0, 0]) = 0 ∧ inner ℝ (!₂[0, 0, 1] : R3) (!₂[0, 1, 0]) = 0 := by
    rw [skalarni3, skalarni3]; norm_num
  pravokotno_na_ravnino (hu := w.1) (hv := w.2)

/-- Razlaga (kosinusni izrek, Ustno vprašanje 2): |a⃗ − b⃗|² = a⃗·a⃗ − 2a⃗·b⃗ + b⃗·b⃗ = |a⃗|² + |b⃗|² − 2|a⃗||b⃗|cos γ;
pri γ = π/2 ostane Pitagorov izrek.
trditev: MAT-SS-3/skalarni-produkt#kosinusni-izrek
besedilo: »Kvadrat dolžine vektorja je skalarni produkt vektorja s samim seboj, zato je $c^2 = (\vec a - \vec b) \cdot (\vec a - \vec b) = \vec a \cdot \vec a - 2\,\vec a \cdot \vec b + \vec b \cdot \vec b$. Ko vstavimo $\vec a \cdot \vec a = a^2$, $\vec b \cdot \vec b = b^2$ in $\vec a \cdot \vec b = ab\cos\gamma$, dobimo $c^2 = a^2 + b^2 - 2ab\cos\gamma$. Pri $\gamma = 90^\circ$ je $\cos\gamma = 0$ in izrek preide v Pitagorov izrek.« -/
theorem kosinusni_izrek (a b : V) : ‖a - b‖ ^ 2 = inner ℝ (a - b) (a - b) ∧ inner ℝ (a - b) (a - b) = inner ℝ a a - 2 * inner ℝ a b + inner ℝ b b ∧
    ‖a - b‖ ^ 2 = ‖a‖ ^ 2 + ‖b‖ ^ 2 - 2 * ‖a‖ * ‖b‖ * Real.cos (angle a b) ∧ (angle a b = π / 2 → ‖a - b‖ ^ 2 = ‖a‖ ^ 2 + ‖b‖ ^ 2) := by
  have h3 : ‖a - b‖ ^ 2 = ‖a‖ ^ 2 + ‖b‖ ^ 2 - 2 * ‖a‖ * ‖b‖ * Real.cos (angle a b) := by
    rw [norm_sub_sq_real, ← cos_angle_mul_norm_mul_norm]; ring
  refine ⟨(real_inner_self_eq_norm_sq _).symm, ?_, h3, fun h => by rw [h3, h, Real.cos_pi_div_two]; ring⟩
  rw [inner_sub_left, inner_sub_right, inner_sub_right, real_inner_comm a b]; ring
example := (kosinusni_izrek (!₂[3, 0] : R2) (!₂[0, 4])).2.2.2 ((predznak _ _).1.1 (by rw [skalarni2]; norm_num))

/-- Razlaga (trikotnik ABC): vektorja CB⃗ in CA⃗ imata dolžini stranic a in b ter oklepata kot γ pri C; razlika CB⃗ − CA⃗ je AB⃗ z
dolžino c, c² pa je AB⃗·AB⃗.
trditev: MAT-SS-3/skalarni-produkt#vektorja-iz-oglisca
besedilo: »V trikotniku $ABC$ vzemi vektorja iz oglišča $C$: $\vec a = \overrightarrow{CB}$ in $\vec b = \overrightarrow{CA}$. Njuni dolžini sta stranici $a$ in $b$, oklepata pa kot $\gamma$. Tretja stranica je $\vec a - \vec b = \overrightarrow{AB}$ z dolžino $c$. Kvadrat dolžine je skalarni produkt vektorja s samim seboj:« -/
theorem vektorja_iz_oglisca (A B C : V) : ‖B - C‖ = dist B C ∧ ‖A - C‖ = dist A C ∧
    angle (B - C) (A - C) = EuclideanGeometry.angle B C A ∧ (B - C) - (A - C) = B - A ∧
    ‖(B - C) - (A - C)‖ = dist A B ∧ dist A B ^ 2 = inner ℝ (B - A) (B - A) := by
  refine ⟨(dist_eq_norm _ _).symm, (dist_eq_norm _ _).symm, rfl, by abel, ?_, ?_⟩
  · rw [dist_comm, dist_eq_norm]; congr 1; abel
  · rw [dist_comm, dist_eq_norm, real_inner_self_eq_norm_sq]

/-- Razlaga: |a⃗ − b⃗|² = (a⃗ − b⃗)·(a⃗ − b⃗).
trditev: MAT-SS-3/skalarni-produkt#kvadrat-dolzine-razlike
besedilo: »$$|\vec a - \vec b|^2 = (\vec a - \vec b) \cdot (\vec a - \vec b)$$« -/
theorem kvadrat_dolzine_razlike (a b : V) : ‖a - b‖ ^ 2 = inner ℝ (a - b) (a - b) :=
  (real_inner_self_eq_norm_sq _).symm

/-- Razlaga: (a⃗ − b⃗)·(a⃗ − b⃗) = a⃗·a⃗ − a⃗·b⃗ − b⃗·a⃗ + b⃗·b⃗ = a⃗·a⃗ − 2a⃗·b⃗ + b⃗·b⃗.
trditev: MAT-SS-3/skalarni-produkt#mnozenje-razlike
besedilo: »$$(\vec a - \vec b) \cdot (\vec a - \vec b) = \vec a \cdot \vec a - 2\,\vec a \cdot \vec b + \vec b \cdot \vec b$$« -/
theorem mnozenje_razlike (a b : V) : inner ℝ (a - b) (a - b) = inner ℝ a a - inner ℝ a b - inner ℝ b a + inner ℝ b b ∧
    inner ℝ (a - b) (a - b) = inner ℝ a a - 2 * inner ℝ a b + inner ℝ b b := by
  refine ⟨?_, (kosinusni_izrek a b).2.1⟩
  rw [inner_sub_left, inner_sub_right, inner_sub_right]; ring

/-- Formula iz Primera 5 in Povzetka: |a⃗ − b⃗|² = |a⃗|² − 2a⃗·b⃗ + |b⃗|².
trditev: MAT-SS-3/skalarni-produkt#dolzina-razlike
besedilo: »$|\vec a - \vec b|^2 = |\vec a|^2 - 2\,\vec a \cdot \vec b + |\vec b|^2$« -/
theorem dolzina_razlike (a b : V) : ‖a - b‖ ^ 2 = ‖a‖ ^ 2 - 2 * inner ℝ a b + ‖b‖ ^ 2 := norm_sub_sq_real a b

/-- Razlaga (trikotnik ABC, a = |BC|, b = |AC|, c = |AB|): CB⃗·CB⃗ = a², CA⃗·CA⃗ = b², CB⃗·CA⃗ = ab·cos γ; vstavljeno v razvoj
kvadrata razlike da kosinusni izrek.
trditev: MAT-SS-3/skalarni-produkt#vstavimo-stranice
besedilo: »Vstavimo $\vec a \cdot \vec a = a^2$, $\vec b \cdot \vec b = b^2$ in $\vec a \cdot \vec b = ab\cos\gamma$ ter dobimo kosinusni izrek:« -/
theorem vstavimo_stranice (A B C : V) : inner ℝ (B - C) (B - C) = dist B C ^ 2 ∧ inner ℝ (A - C) (A - C) = dist A C ^ 2 ∧
    inner ℝ (B - C) (A - C) = dist B C * dist A C * Real.cos (EuclideanGeometry.angle B C A) ∧
    dist A B ^ 2 = inner ℝ (B - C) (B - C) - 2 * inner ℝ (B - C) (A - C) + inner ℝ (A - C) (A - C) ∧
    dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 - 2 * dist B C * dist A C * Real.cos (EuclideanGeometry.angle B C A) := by
  obtain ⟨h1, h2, h3, -, h5, -⟩ := vektorja_iz_oglisca A B C
  have e1 : inner ℝ (B - C) (B - C) = dist B C ^ 2 := by rw [real_inner_self_eq_norm_sq, h1]
  have e2 : inner ℝ (A - C) (A - C) = dist A C ^ 2 := by rw [real_inner_self_eq_norm_sq, h2]
  have e3 : inner ℝ (B - C) (A - C) = dist B C * dist A C * Real.cos (EuclideanGeometry.angle B C A) := by
    rw [(definicija _ _).1, h1, h2, h3]
  have e4 : dist A B ^ 2 = inner ℝ (B - C) (B - C) - 2 * inner ℝ (B - C) (A - C) + inner ℝ (A - C) (A - C) := by
    rw [← h5, (kosinusni_izrek _ _).1, (kosinusni_izrek _ _).2.1]
  exact ⟨e1, e2, e3, e4, by rw [e4, e1, e2, e3]; ring⟩

/-- Razlaga in Povzetek, kosinusni izrek za trikotnik ABC: c² = a² + b² − 2ab·cos γ; pri a, b ≠ 0 je s stranicami določen tudi kosinus kota γ.
trditev: MAT-SS-3/skalarni-produkt#kosinusni-izrek-trikotnik
besedilo: »$$c^2 = a^2 + b^2 - 2ab\cos\gamma$$« -/
theorem kosinusni_izrek_trikotnik (A B C : V) :
    dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 - 2 * dist B C * dist A C * Real.cos (EuclideanGeometry.angle B C A) ∧
    (B ≠ C → A ≠ C → Real.cos (EuclideanGeometry.angle B C A) = (dist B C ^ 2 + dist A C ^ 2 - dist A B ^ 2) / (2 * dist B C * dist A C)) := by
  have h := (vstavimo_stranice A B C).2.2.2.2; refine ⟨h, fun h1 h2 => ?_⟩
  have := dist_pos.2 h1; have := dist_pos.2 h2; rw [h]; field_simp; ring
example := (kosinusni_izrek_trikotnik (!₂[3, 0] : R2) (!₂[1, 4]) 0).2 (nen2 (Or.inl (by norm_num))) (nen2 (Or.inl (by norm_num)))

/-- Razlaga: pri γ = 90° je skalarni produkt 0 in ostane Pitagorov izrek; člen −2ab·cos γ je pri vsakem γ enak −2(CB⃗·CA⃗).
trditev: MAT-SS-3/skalarni-produkt#pitagora
besedilo: »Pri $\gamma = 90^\circ$ je skalarni produkt $0$ in ostane Pitagorov izrek. Člen $-2ab\cos\gamma$ je torej dvakratni skalarni produkt z minusom.« -/
theorem pitagora (A B C : V) : (EuclideanGeometry.angle B C A = π / 2 → inner ℝ (B - C) (A - C) = 0 ∧ dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2) ∧
    -2 * dist B C * dist A C * Real.cos (EuclideanGeometry.angle B C A) = -(2 * inner ℝ (B - C) (A - C)) := by
  have e := (vstavimo_stranice A B C).2.2.1; refine ⟨fun h => ⟨by rw [e, h, Real.cos_pi_div_two, mul_zero], ?_⟩, by rw [e]; ring⟩
  rw [(vstavimo_stranice A B C).2.2.2.2, h, Real.cos_pi_div_two]; ring
example := (pitagora (!₂[3, 0] : R2) (!₂[0, 4]) (!₂[0, 0])).1 (by
  rw [kot_tock]; exact (predznak _ _).1.1 (by rw [razlika2, razlika2, skalarni2]; norm_num))

/-- Razlaga (pravokotna projekcija): b⃗_a = (a⃗·b⃗/|a⃗|²) a⃗; ostanek b⃗ − b⃗_a je pravokoten na a⃗; predznačena dolžina
je |b⃗|cos φ = a⃗·b⃗/|a⃗|, b⃗_a = (|b⃗|cos φ)·(a⃗/|a⃗|), dolžina |b⃗_a| = |a⃗·b⃗|/|a⃗| (za a⃗ ≠ 0⃗).
trditev: MAT-SS-3/skalarni-produkt#projekcija
besedilo: »Njegova predznačena dolžina je senca $|\vec b|\cos\varphi = \dfrac{\vec a \cdot \vec b}{|\vec a|}$, smer pa mu da enotski vektor $\dfrac{\vec a}{|\vec a|}$. Zmnožimo: $$\vec b_a = \frac{\vec a \cdot \vec b}{|\vec a|^2}\,\vec a$$« -/
theorem projekcija (a b : V) (ha : a ≠ 0) : inner ℝ a (b - (inner ℝ a b / ‖a‖ ^ 2) • a) = 0 ∧ ‖b‖ * Real.cos (angle a b) = inner ℝ a b / ‖a‖ ∧
    (inner ℝ a b / ‖a‖ ^ 2) • a = (‖b‖ * Real.cos (angle a b)) • ((1 / ‖a‖) • a) ∧ ‖(inner ℝ a b / ‖a‖ ^ 2) • a‖ = |inner ℝ a b| / ‖a‖ := by
  have hn : 0 < ‖a‖ := norm_pos_iff.2 ha
  have hs : ‖b‖ * Real.cos (angle a b) = inner ℝ a b / ‖a‖ := by
    rw [← cos_angle_mul_norm_mul_norm]; field_simp
  refine ⟨?_, hs, ?_, ?_⟩
  · rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq]; field_simp; ring
  · rw [hs, smul_smul]; congr 1; field_simp
  · rw [norm_smul, Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0:ℝ) < ‖a‖ ^ 2)]
    field_simp

/-- Razlaga: pri negativnem produktu kaže b⃗_a nasprotno od a⃗ (koeficient a⃗·b⃗/|a⃗|² je negativen, b⃗_a je pozitiven večkratnik −a⃗).
trditev: MAT-SS-3/skalarni-produkt#projekcija-nazaj
besedilo: »Pri negativnem produktu kaže $\vec b_a$ nasprotno od $\vec a$.« -/
theorem projekcija_nazaj (a b : V) (ha : a ≠ 0) (h : inner ℝ a b < 0) : inner ℝ a b / ‖a‖ ^ 2 < 0 ∧ SameRay ℝ (-a) ((inner ℝ a b / ‖a‖ ^ 2) • a) := by
  have hn : 0 < ‖a‖ ^ 2 := by have := norm_pos_iff.2 ha; positivity
  have hk : inner ℝ a b / ‖a‖ ^ 2 < 0 := div_neg_of_neg_of_pos h hn; refine ⟨hk, ?_⟩
  rw [show (inner ℝ a b / ‖a‖ ^ 2) • a = (-(inner ℝ a b / ‖a‖ ^ 2)) • (-a) by rw [smul_neg, neg_smul, neg_neg]]
  exact SameRay.sameRay_pos_smul_right (-a) (by linarith)

example : (!₂[2, 2] : R2) ≠ 0 ∧ inner ℝ (!₂[2, 2] : R2) !₂[-3, 0] < 0 := by
  refine ⟨fun h => ?_, by rw [skalarni2]; norm_num⟩
  have := congrArg (fun v : R2 => v 0) h; simp at this
example :=
  have w : (!₂[2, 2] : R2) ≠ 0 ∧ inner ℝ (!₂[2, 2] : R2) (!₂[-3, 0]) < 0 := by
    refine ⟨fun h => ?_, by rw [skalarni2]; norm_num⟩
    have := congrArg (fun v : R2 => v 0) h; simp at this
  projekcija_nazaj (ha := w.1) (h := w.2)

example : (!₂[4, 2] : R2) ≠ 0 := by
  intro h; have := congrArg (fun v : R2 => v 0) h; simp at this
example :=
  have w : (!₂[4, 2] : R2) ≠ 0 := by
    intro h; have := congrArg (fun v : R2 => v 0) h; simp at this
  projekcija (ha := w)

/-- Razlaga (projekcija daljice): pri ostrem kotu φ (φ ≤ π/2) je dolžina projekcije |b⃗|cos φ.
trditev: MAT-SS-3/skalarni-produkt#projekcija-daljice
besedilo: »Če daljica s premico oklepa oster kot $\varphi$, je $|A'B'| = |AB|\cos\varphi$.« -/
theorem projekcija_daljice (a b : V) (ha : a ≠ 0) (hφ : angle a b ≤ π / 2) : ‖(inner ℝ a b / ‖a‖ ^ 2) • a‖ = ‖b‖ * Real.cos (angle a b) := by
  have hi : 0 ≤ inner ℝ a b := by
    by_contra h; push Not at h; exact absurd ((predznak a b).2.2.1 h) (not_lt.2 hφ)
  rw [(projekcija a b ha).2.2.2, abs_of_nonneg hi, (projekcija a b ha).2.1]

example : (!₂[4, 2] : R2) ≠ 0 ∧ angle (!₂[4, 2] : R2) !₂[1, 3] ≤ π / 2 := by
  refine ⟨fun h => ?_, ?_⟩
  · have := congrArg (fun v : R2 => v 0) h; simp at this
  · exact ((predznak _ _).2.1.1 (by rw [skalarni2]; norm_num)).le
example :=
  have w : (!₂[4, 2] : R2) ≠ 0 ∧ angle (!₂[4, 2] : R2) (!₂[1, 3]) ≤ π / 2 := by
    refine ⟨fun h => ?_, ?_⟩
    · have := congrArg (fun v : R2 => v 0) h; simp at this
    · exact ((predznak _ _).2.1.1 (by rw [skalarni2]; norm_num)).le
  projekcija_daljice (ha := w.1) (hφ := w.2)

/-- Premisli 3 in Preveri se 3: pri k > 0 je a⃗·(k b⃗) = k(a⃗·b⃗) (trikrat daljši b⃗ potroji produkt), kot pa ostane enak.
trditev: MAT-SS-3/skalarni-produkt#raztezanje
besedilo: »Skalarni produkt se potroji, ker se potroji senca. Kot ostane enak: v formuli za $\cos\varphi$ se trojka pojavi v števcu in imenovalcu ter se pokrajša.« -/
theorem raztezanje (a b : V) (k : ℝ) (hk : 0 < k) : inner ℝ a (k • b) = k * inner ℝ a b ∧ angle a (k • b) = angle a b :=
  ⟨real_inner_smul_right a b k, angle_smul_right_of_pos a b hk⟩

example : (0:ℝ) < 3 ∧ (0:ℝ) < 2 := by norm_num
example :=
  raztezanje (0 : EuclideanSpace ℝ (Fin 2)) 0 3 (by norm_num)

/-- Pogoste napake (kot iz napačnih vektorjev): angle(AB⃗, BC⃗) = π − angle(BA⃗, BC⃗) = 180° − β.
trditev: MAT-SS-3/skalarni-produkt#napacen-kot
besedilo: »Ta vektorja nimata skupnega začetka, zato dobiš $180^\circ - \beta$.« -/
theorem napacen_kot (A B C : V) : angle (B - A) (C - B) = π - angle (A - B) (C - B) := by
  rw [show B - A = -(A - B) by abel, angle_neg_left]

/-- Razlaga (pravokotnost): senca (projekcija b⃗ na neničelni a⃗) se skrči v točko natanko pri φ = 90°, takrat je tudi njena
predznačena dolžina |b⃗|cos φ enaka 0, saj je cos 90° = 0.
trditev: MAT-SS-3/skalarni-produkt#senca-v-tocko
besedilo: »**Pravokotnost.** Pri $\varphi = 90^\circ$ se senca skrči v točko in $\cos 90^\circ = 0$« -/
theorem senca_v_tocko (a b : V) (ha : a ≠ 0) : (angle a b = π / 2 ↔ (inner ℝ a b / ‖a‖ ^ 2) • a = 0) ∧
    (angle a b = π / 2 ↔ ‖b‖ * Real.cos (angle a b) = 0) ∧ Real.cos (π / 2) = 0 := by
  refine ⟨?_, ?_, Real.cos_pi_div_two⟩
  · rw [← (predznak a b).1]; simp [ha]
  · rw [(projekcija a b ha).2.1, ← (predznak a b).1]; simp [ha]
example := senca_v_tocko (!₂[4, 2] : R2) (!₂[-1, 2]) (nen2 (Or.inl (by norm_num)))

/-- Razlaga: projekcija b⃗_a na premico z nosilko a⃗ ima predznačeno dolžino |b⃗|cos φ = a⃗·b⃗/|a⃗|, smer ji da vektor a⃗/|a⃗|, ki
ima dolžino 1 in kaže kot a⃗; b⃗_a je njun zmnožek.
trditev: MAT-SS-3/skalarni-produkt#senca-krat-enotski
besedilo: »Njegova predznačena dolžina je senca $|\vec b|\cos\varphi = \dfrac{\vec a \cdot \vec b}{|\vec a|}$, smer pa mu da enotski vektor $\dfrac{\vec a}{|\vec a|}$. Zmnožimo:« -/
theorem senca_krat_enotski (a b : V) (ha : a ≠ 0) : ‖b‖ * Real.cos (angle a b) = inner ℝ a b / ‖a‖ ∧
    ‖(1 / ‖a‖) • a‖ = 1 ∧ SameRay ℝ a ((1 / ‖a‖) • a) ∧ (Submodule.span ℝ {a}).starProjection b = (inner ℝ a b / ‖a‖) • ((1 / ‖a‖) • a) := by
  have hn : 0 < ‖a‖ := norm_pos_iff.2 ha
  refine ⟨(projekcija a b ha).2.1, ?_, SameRay.sameRay_nonneg_smul_right a (by positivity), ?_⟩
  · rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]; field_simp
  · rw [Submodule.starProjection_singleton, smul_smul]; congr 1; simp; field_simp
example := senca_krat_enotski (!₂[4, 2] : R2) (!₂[1, 3]) (nen2 (Or.inl (by norm_num)))

/-- Razlaga in Povzetek: pravokotna projekcija b⃗ na premico z nosilko a⃗ je (a⃗·b⃗/|a⃗|²)·a⃗.
trditev: MAT-SS-3/skalarni-produkt#projekcija-obrazec
besedilo: »$$\vec b_a = \frac{\vec a \cdot \vec b}{|\vec a|^2}\,\vec a$$« -/
theorem projekcija_obrazec (a b : V) : (Submodule.span ℝ {a}).starProjection b = (inner ℝ a b / ‖a‖ ^ 2) • a := by
  rw [Submodule.starProjection_singleton]; simp

/-- Ponovitev: vektor v je projekcija b⃗ na a⃗ (večkratnik a⃗, pri katerem je ostanek b⃗ − v pravokoten na a⃗) natanko tedaj, ko je
v = (a⃗·b⃗/|a⃗|²)·a⃗.
trditev: MAT-SS-3/skalarni-produkt#projekcija-na-pamet
besedilo: »projekcija $\vec b$ na $\vec a$: $\vec b_a = \dfrac{\vec a \cdot \vec b}{|\vec a|^2}\,\vec a$ (na pamet)« -/
theorem projekcija_na_pamet (a b v : V) (ha : a ≠ 0) : ((∃ k : ℝ, v = k • a) ∧ inner ℝ a (b - v) = 0) ↔ v = (inner ℝ a b / ‖a‖ ^ 2) • a := by
  constructor
  · rintro ⟨⟨k, rfl⟩, h⟩; have hn : ‖a‖ ≠ 0 := norm_ne_zero_iff.2 ha; rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq] at h
    congr 1; field_simp; linarith
  · rintro rfl; exact ⟨⟨_, rfl⟩, (projekcija a b ha).1⟩
example := projekcija_na_pamet (!₂[4, 2] : R2) (!₂[1, 3]) (!₂[2, 1]) (nen2 (Or.inl (by norm_num)))

/-- Drugače (delo sile F⃗ na poti s⃗): F⃗·s⃗ = |F⃗||s⃗|cos φ; pravokotno na pot je delo 0, pri sili, ki kaže nazaj (top kot, tudi
naravnost nazaj), je negativno.
trditev: MAT-SS-3/skalarni-produkt#delo
besedilo: »Fiziki temu rečejo **delo** sile: $\vec F \cdot \vec s = |\vec F|\,|\vec s|\cos\varphi$. Če bi vlekel pravokotno navzgor, bi bilo delo za premik naprej enako $0$. Če bi kovček zadrževal, ko se kotali po klancu navzdol, bi bilo delo negativno: tvoja sila kaže nazaj glede na premik.« -/
theorem delo (F s : V) : inner ℝ F s = ‖F‖ * ‖s‖ * Real.cos (angle F s) ∧ (angle F s = π / 2 → inner ℝ F s = 0) ∧
    (π / 2 < angle F s → inner ℝ F s < 0) ∧ (∀ k : ℝ, 0 < k → s ≠ 0 → inner ℝ (-k • s) s < 0) := by
  refine ⟨(definicija F s).1, (predznak F s).1.2, (predznak F s).2.2.2, fun k hk hs => ?_⟩
  rw [real_inner_smul_left, real_inner_self_eq_norm_sq]; have := norm_pos_iff.2 hs
  nlinarith [mul_pos hk (pow_pos this 2)]
example := And.intro ((delo (!₂[0, 5] : R2) (!₂[2, 0])).2.1 ((predznak _ _).1.1 (by rw [skalarni2]; norm_num)))
  (And.intro ((delo (!₂[-5, 5] : R2) (!₂[2, 0])).2.2.1 ((predznak _ _).2.2.1 (by rw [skalarni2]; norm_num)))
    ((delo (!₂[0, 5] : R2) (!₂[2, 0])).2.2.2 3 (by norm_num) (nen2 (Or.inl (by norm_num)))))

/-- Preveri se 3: a⃗·(2b⃗) = 2(a⃗·b⃗), ker ima 2b⃗ dvakrat daljšo senco.
trditev: MAT-SS-3/skalarni-produkt#podvojitev
besedilo: »$(2\vec b)$ ima dvakrat daljšo senco, zato $\vec a \cdot (2\vec b) = 2(\vec a \cdot \vec b)$.« -/
theorem podvojitev (a b : V) : inner ℝ a ((2:ℝ) • b) = 2 * inner ℝ a b ∧
    ‖(2:ℝ) • b‖ * Real.cos (angle a ((2:ℝ) • b)) = 2 * (‖b‖ * Real.cos (angle a b)) := by
  refine ⟨real_inner_smul_right a b 2, ?_⟩
  rw [angle_smul_right_of_pos a b two_pos, norm_smul, Real.norm_eq_abs, abs_of_pos two_pos]; ring

/-! ## Razlaga: številski primeri -/

/-- Razlaga, tabela sence za |b⃗| = 10: 10·cos 0 = 10, 10·cos 60° = 5, 10·cos 90° = 0, 10·cos 120° = −5, 10·cos 180° = −10.
trditev: MAT-SS-3/skalarni-produkt#tabela-sence
besedilo: »| $0^\circ$ | $1$ | $10$ | naprej | | $60^\circ$ | $0{,}5$ | $5$ | naprej | | $90^\circ$ | $0$ | $0$ | v točko | | $120^\circ$ | $-0{,}5$ | $-5$ | nazaj | | $180^\circ$ | $-1$ | $-10$ | nazaj |« -/
theorem tabela_sence : 10 * Real.cos 0 = 10 ∧ 10 * Real.cos (π / 3) = 5 ∧ 10 * Real.cos (π / 2) = 0 ∧
    10 * Real.cos (2 * π / 3) = -5 ∧ 10 * Real.cos π = -10 := by
  have h120 : Real.cos (2 * π / 3) = -1 / 2 := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num
  refine ⟨by simp, by rw [Real.cos_pi_div_three]; norm_num, by simp, by rw [h120]; norm_num, by simp⟩

/-- Zakaj se tega učimo: 5·cos 60° = 2,5 km in 20·cos 60° = 10 km/h.
trditev: MAT-SS-3/skalarni-produkt#uvod
besedilo: »Ne $5\,\mathrm{km}$, ampak samo $2{,}5\,\mathrm{km}$.« -/
theorem uvod : 5 * Real.cos (π / 3) = 2.5 ∧ 20 * Real.cos (π / 3) = 10 := by
  rw [Real.cos_pi_div_three]; norm_num

/-- Premisli 1: pri kotu 150° je cos φ < 0, zato je produkt neničelnih vektorjev negativen.
trditev: MAT-SS-3/skalarni-produkt#premisli-150
besedilo: »Negativen. Kosinus topega kota je negativen, zato senca pade nazaj, dolžini pa sta pozitivni.« -/
theorem premisli_150 (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (h : angle a b = 5 * π / 6) : Real.cos (5 * π / 6) < 0 ∧ inner ℝ a b < 0 := by
  have hc : Real.cos (5 * π / 6) < 0 := by
    rw [show 5 * π / 6 = π - π / 6 by ring, Real.cos_pi_sub, Real.cos_pi_div_six]
    have : 0 < √3 := by positivity
    linarith
  refine ⟨hc, ?_⟩
  rw [← cos_angle_mul_norm_mul_norm, h]; exact mul_neg_of_neg_of_pos hc (mul_pos (norm_pos_iff.2 ha) (norm_pos_iff.2 hb))

example : (!₂[1, 0] : R2) ≠ 0 ∧ (!₂[-Real.sqrt 3, 1] : R2) ≠ 0 ∧
    angle (!₂[1, 0] : R2) !₂[-Real.sqrt 3, 1] = 5 * π / 6 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have n1 : ‖(!₂[1, 0] : R2)‖ = 1 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have n2 : ‖(!₂[-Real.sqrt 3, 1] : R2)‖ = 2 := by
    rw [dolzina2]; exact koren_kvadrata (by norm_num) (by rw [neg_sq, h3]; norm_num)
  refine ⟨fun h => ?_, fun h => ?_, ?_⟩
  · have := congrArg (fun v : R2 => v 0) h; simp at this
  · have := congrArg (fun v : R2 => v 1) h; simp at this
  · unfold angle
    rw [skalarni2, n1, n2, show (1 * -Real.sqrt 3 + 0 * 1) / (1 * 2) = Real.cos (5 * π / 6) by
      rw [show 5 * π / 6 = π - π / 6 by ring, Real.cos_pi_sub, Real.cos_pi_div_six]; ring]
    exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])
example :=
  have w : (!₂[1, 0] : R2) ≠ 0 ∧ (!₂[-Real.sqrt 3, 1] : R2) ≠ 0 ∧ angle (!₂[1, 0] : R2) (!₂[-Real.sqrt 3, 1]) = 5 * π / 6 := by
    have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have n1 : ‖(!₂[1, 0] : R2)‖ = 1 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
    have n2 : ‖(!₂[-Real.sqrt 3, 1] : R2)‖ = 2 := by
      rw [dolzina2]; exact koren_kvadrata (by norm_num) (by rw [neg_sq, h3]; norm_num)
    refine ⟨fun h => ?_, fun h => ?_, ?_⟩
    · have := congrArg (fun v : R2 => v 0) h; simp at this
    · have := congrArg (fun v : R2 => v 1) h; simp at this
    · unfold angle
      rw [skalarni2, n1, n2, show (1 * -Real.sqrt 3 + 0 * 1) / (1 * 2) = Real.cos (5 * π / 6) by
        rw [show 5 * π / 6 = π - π / 6 by ring, Real.cos_pi_sub, Real.cos_pi_div_six]; ring]
      exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])
  premisli_150 (ha := w.1) (hb := w.2.1) (h := w.2.2)

/-- Razlaga (zakaj po komponentah): enotska vektorja i⃗ = (1, 0), j⃗ = (0, 1): i⃗·i⃗ = j⃗·j⃗ = 1, i⃗·j⃗ = 0.
trditev: MAT-SS-3/skalarni-produkt#enotska
besedilo: »Vektorja dolžine $1$ v smereh osi $x$ in $y$ sta pravokotna. Produkt vsakega s samim seboj je $1$, njun medsebojni produkt pa $0$.« -/
theorem enotska : inner ℝ (!₂[1, 0] : R2) !₂[1, 0] = 1 ∧ inner ℝ (!₂[0, 1] : R2) !₂[0, 1] = 1 ∧ inner ℝ (!₂[1, 0] : R2) !₂[0, 1] = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [skalarni2] <;> norm_num

/-- Razlaga (preizkus): a⃗ = (3, 0), b⃗ = (2, 2), |a⃗| = 3, |b⃗| = 2√2, kot π/4: 3·2√2·(√2/2) = 6 = 3·2 + 0·2.
trditev: MAT-SS-3/skalarni-produkt#preizkus-45
besedilo: »Preizkus: $\vec a = (3, 0)$ in $\vec b = (2, 2)$ oklepata $45^\circ$, $|\vec a| = 3$, $|\vec b| = 2\sqrt 2$. Po definiciji $3 \cdot 2\sqrt2 \cdot \frac{\sqrt2}{2} = 6$, po komponentah $3 \cdot 2 + 0 \cdot 2 = 6$.« -/
theorem preizkus_45 : ‖(!₂[3, 0] : R2)‖ = 3 ∧ ‖(!₂[2, 2] : R2)‖ = 2 * √2 ∧ angle (!₂[3, 0] : R2) !₂[2, 2] = π / 4 ∧
    3 * (2 * √2) * (√2 / 2) = 6 ∧ inner ℝ (!₂[3, 0] : R2) !₂[2, 2] = 3 * 2 + 0 * 2 ∧ (3:ℝ) * 2 + 0 * 2 = 6 := by
  have s2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have n1 : ‖(!₂[3, 0] : R2)‖ = 3 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have n2 : ‖(!₂[2, 2] : R2)‖ = 2 * √2 := by
    rw [dolzina2]; exact koren_kvadrata (by positivity) (by rw [mul_pow, s2]; norm_num)
  refine ⟨n1, n2, ?_, by nlinarith [s2], skalarni2 _ _ _ _, by norm_num⟩
  unfold angle
  rw [n1, n2, skalarni2, show ((3:ℝ) * 2 + 0 * 2) / (3 * (2 * √2)) = Real.cos (π / 4) by
    rw [Real.cos_pi_div_four]; field_simp; nlinarith [s2]]
  exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])

/-- Razlaga (projekcija, slika): a⃗ = (4, 2), b⃗ = (1, 3): a⃗·b⃗ = 4 + 6 = 10, |a⃗|² = 20, b⃗_a = (10/20)(4, 2) = (2, 1),
ostanek (−1, 2) z 4·(−1) + 2·2 = 0; palica: 2·cos 60° = 1.
trditev: MAT-SS-3/skalarni-produkt#projekcija-primer
besedilo: »Za $\vec a = (4, 2)$ in $\vec b = (1, 3)$ je $\vec a \cdot \vec b = 4 + 6 = 10$ in $|\vec a|^2 = 20$, zato je $\vec b_a = \frac{10}{20}(4, 2) = (2, 1)$: Ostanek $\vec b - \vec b_a = (-1, 2)$ je pravokoten na $\vec a$, saj je $4 \cdot (-1) + 2 \cdot 2 = 0$.« -/
theorem projekcija_primer : inner ℝ (!₂[4, 2] : R2) !₂[1, 3] = 10 ∧ ‖(!₂[4, 2] : R2)‖ ^ 2 = 20 ∧
    (10 / 20 : ℝ) • (!₂[4, 2] : R2) = !₂[2, 1] ∧ (!₂[1, 3] : R2) - !₂[2, 1] = !₂[-1, 2] ∧
    inner ℝ (!₂[4, 2] : R2) !₂[-1, 2] = 0 ∧ 2 * Real.cos (π / 3) = 1 := by
  refine ⟨by rw [skalarni2]; norm_num, by rw [dolzina2, Real.sq_sqrt (by positivity)]; norm_num,
    by rw [produkt2]; norm_num, by rw [razlika2]; norm_num, by rw [skalarni2]; norm_num,
    by rw [Real.cos_pi_div_three]; norm_num⟩

/-- Razlaga (ostanek): b⃗ − b⃗_a = (1, 3) − (2, 1) = (−1, 2), 4·(−1) + 2·2 = 0; b⃗ = b⃗_a + ostanek, kjer je b⃗_a = (1/2)·a⃗ vzdolž
a⃗, ostanek pa pravokoten nanj.
trditev: MAT-SS-3/skalarni-produkt#ostanek
besedilo: »Ostanek $\vec b - \vec b_a = (-1, 2)$ je pravokoten na $\vec a$, saj je $4 \cdot (-1) + 2 \cdot 2 = 0$. Vektor $\vec b$ smo tako razstavili na del vzdolž $\vec a$ in del pravokotno nanj.« -/
theorem ostanek : (!₂[1, 3] : R2) - !₂[2, 1] = !₂[-1, 2] ∧ inner ℝ (!₂[4, 2] : R2) !₂[-1, 2] = 4 * (-1) + 2 * 2 ∧
    (4:ℝ) * (-1) + 2 * 2 = 0 ∧ angle (!₂[4, 2] : R2) !₂[-1, 2] = π / 2 ∧
    (!₂[1, 3] : R2) = !₂[2, 1] + !₂[-1, 2] ∧ (!₂[2, 1] : R2) = (1 / 2 : ℝ) • !₂[4, 2] ∧
    (Submodule.span ℝ {(!₂[4, 2] : R2)}).starProjection !₂[1, 3] = !₂[2, 1] := by
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := projekcija_primer
  exact ⟨h4, skalarni2 _ _ _ _, by norm_num, (predznak _ _).1.1 h5, (sub_eq_iff_eq_add'.1 h4), by rw [produkt2]; norm_num,
    by rw [projekcija_obrazec, h1, h2, h3]⟩

/-- Razlaga (simulacija z a⃗ = (3, 1)): skalarni produkt z b⃗ = (x, y) je 0 natanko tedaj, ko projekcija izgine, in natanko tedaj,
ko b⃗ stoji pravokotno na a⃗; take so natanko konice (−t, 3t).
trditev: MAT-SS-3/skalarni-produkt#simulacija
besedilo: »postavi $\vec a = (3, 1)$ in vleci konico $\vec b$, dokler skalarni produkt ni $0$. Opazi, da projekcija takrat izgine in da $\vec b$ stoji pravokotno na $\vec a$.« -/
theorem simulacija (x y : ℝ) : (inner ℝ (!₂[3, 1] : R2) !₂[x, y] = 0 ↔
    (inner ℝ (!₂[3, 1] : R2) !₂[x, y] / ‖(!₂[3, 1] : R2)‖ ^ 2) • (!₂[3, 1] : R2) = 0) ∧
    (inner ℝ (!₂[3, 1] : R2) !₂[x, y] = 0 ↔ angle (!₂[3, 1] : R2) !₂[x, y] = π / 2) ∧
    (inner ℝ (!₂[3, 1] : R2) !₂[x, y] = 0 ↔ ∃ t : ℝ, x = -t ∧ y = 3 * t) := by
  have h := senca_v_tocko (!₂[3, 1] : R2) !₂[x, y] (nen2 (Or.inl (by norm_num)))
  refine ⟨(predznak _ _).1.trans h.1, (predznak _ _).1, ?_⟩
  rw [skalarni2]; exact ⟨fun e => ⟨-x, by ring, by linarith⟩, fun ⟨t, h1, h2⟩ => by rw [h1, h2]; ring⟩

/-! ## Rešeni primeri -/

/-- Primer 1: pri |a⃗| = 4, |b⃗| = 5 in kotu 60° je cos 60° = 0,5 in a⃗·b⃗ = 4·5·0,5 = 10 > 0.
trditev: MAT-SS-3/skalarni-produkt#primer1
besedilo: »Kosinus kota: $\cos 60^\circ = 0{,}5$. 2. Vstavimo, ker poznamo obe dolžini in kot: $\vec a \cdot \vec b = 4 \cdot 5 \cdot 0{,}5 = 10$. 3. Odgovor: skalarni produkt je $10$; pozitiven je, ker je kot oster.« -/
theorem primer1 (a b : V) (ha : ‖a‖ = 4) (hb : ‖b‖ = 5) (h : angle a b = π / 3) :
    Real.cos (π / 3) = 0.5 ∧ inner ℝ a b = 4 * 5 * 0.5 ∧ (4:ℝ) * 5 * 0.5 = 10 ∧ 0 < inner ℝ a b := by
  have hc : Real.cos (π / 3) = 0.5 := by rw [Real.cos_pi_div_three]; norm_num
  have hi : inner ℝ a b = 4 * 5 * 0.5 := by rw [← cos_angle_mul_norm_mul_norm, h, hc, ha, hb]; ring
  exact ⟨hc, hi, by norm_num, by rw [hi]; norm_num⟩

example : ‖(!₂[4, 0] : R2)‖ = 4 ∧ ‖(!₂[5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 ∧
    angle (!₂[4, 0] : R2) !₂[5 / 2, 5 * Real.sqrt 3 / 2] = π / 3 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have n1 : ‖(!₂[4, 0] : R2)‖ = 4 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have n2 : ‖(!₂[5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 := by
    rw [dolzina2]; exact koren_kvadrata (by norm_num) (by linear_combination (25 / 4) * h3)
  refine ⟨n1, n2, ?_⟩
  unfold angle
  rw [skalarni2, n1, n2, show (4 * (5 / 2) + 0 * (5 * Real.sqrt 3 / 2)) / (4 * 5) = Real.cos (π / 3) by
    rw [Real.cos_pi_div_three]; norm_num]
  exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])
example :=
  have w : ‖(!₂[4, 0] : R2)‖ = 4 ∧ ‖(!₂[5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 ∧ angle (!₂[4, 0] : R2) (!₂[5 / 2, 5 * Real.sqrt 3 / 2]) = π / 3 := by
    have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have n1 : ‖(!₂[4, 0] : R2)‖ = 4 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
    have n2 : ‖(!₂[5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 := by
      rw [dolzina2]; exact koren_kvadrata (by norm_num) (by linear_combination (25 / 4) * h3)
    refine ⟨n1, n2, ?_⟩
    unfold angle
    rw [skalarni2, n1, n2, show (4 * (5 / 2) + 0 * (5 * Real.sqrt 3 / 2)) / (4 * 5) = Real.cos (π / 3) by
      rw [Real.cos_pi_div_three]; norm_num]
    exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])
  primer1 (ha := w.1) (hb := w.2.1) (h := w.2.2)

/-- Primer 1, korak 1: cos 60° = 0,5 (60° = 60·π/180).
trditev: MAT-SS-3/skalarni-produkt#primer1-kosinus
besedilo: »Kosinus kota: $\cos 60^\circ = 0{,}5$.« -/
theorem primer1_kosinus : Real.cos (60 * π / 180) = 0.5 := by
  rw [show 60 * π / 180 = π / 3 by ring, Real.cos_pi_div_three]; norm_num

/-- Primer 1, korak 2: pri |a⃗| = 4, |b⃗| = 5 in kotu 60° je a⃗·b⃗ = 4·5·0,5 = 10.
trditev: MAT-SS-3/skalarni-produkt#primer1-produkt
besedilo: »Vstavimo, ker poznamo obe dolžini in kot: $\vec a \cdot \vec b = 4 \cdot 5 \cdot 0{,}5 = 10$.« -/
theorem primer1_produkt (a b : V) (ha : ‖a‖ = 4) (hb : ‖b‖ = 5) (h : angle a b = 60 * π / 180) : inner ℝ a b = 4 * 5 * 0.5 ∧ inner ℝ a b = 10 := by
  have e : inner ℝ a b = 4 * 5 * 0.5 := by rw [(definicija a b).1, ha, hb, h, primer1_kosinus]
  exact ⟨e, by rw [e]; norm_num⟩
example :=
  have w := polarno (L := 4) (M := 5) (φ := 60 * π / 180) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos])
  primer1_produkt _ _ w.1 w.2.1 w.2.2

/-- Primer 2, korak 1: (3, 4)·(5, −12) = 3·5 + 4·(−12) = 15 − 48 = −33; ker je negativen, je kot top.
trditev: MAT-SS-3/skalarni-produkt#primer2-produkt
besedilo: »Skalarni produkt po komponentah: $3 \cdot 5 + 4 \cdot (-12) = 15 - 48 = -33$. Že predznak pove, da bo kot top.« -/
theorem primer2_produkt : inner ℝ (!₂[3, 4] : R2) !₂[5, -12] = 3 * 5 + 4 * (-12) ∧ (3:ℝ) * 5 + 4 * (-12) = 15 - 48 ∧
    inner ℝ (!₂[3, 4] : R2) !₂[5, -12] = -33 ∧ π / 2 < angle (!₂[3, 4] : R2) !₂[5, -12] := by
  have h : inner ℝ (!₂[3, 4] : R2) !₂[5, -12] = -33 := by rw [skalarni2]; norm_num
  exact ⟨skalarni2 _ _ _ _, by norm_num, h, (predznak _ _).2.2.1 (by rw [h]; norm_num)⟩

/-- Primer 2, korak 2: |a⃗| = √(9 + 16) = 5 in |b⃗| = √(25 + 144) = 13.
trditev: MAT-SS-3/skalarni-produkt#primer2-dolzini
besedilo: »Dolžini: $|\vec a| = \sqrt{9 + 16} = 5$, $|\vec b| = \sqrt{25 + 144} = 13$.« -/
theorem primer2_dolzini : ‖(!₂[3, 4] : R2)‖ = √(9 + 16) ∧ ‖(!₂[3, 4] : R2)‖ = 5 ∧ ‖(!₂[5, -12] : R2)‖ = √(25 + 144) ∧ ‖(!₂[5, -12] : R2)‖ = 13 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [dolzina2]
  exacts [by norm_num, koren_kvadrata (by norm_num) (by norm_num), by norm_num, koren_kvadrata (by norm_num) (by norm_num)]

/-- Primer 2: (3, 4)·(5, −12) = 15 − 48 = −33 < 0 (top kot); |a⃗| = √(9 + 16) = 5, |b⃗| = √(25 + 144) = 13; cos φ = −33/65 ≈ −0,508.
trditev: MAT-SS-3/skalarni-produkt#primer2
besedilo: »Skalarni produkt po komponentah: $3 \cdot 5 + 4 \cdot (-12) = 15 - 48 = -33$. Že predznak pove, da bo kot top. 2. Dolžini: $|\vec a| = \sqrt{9 + 16} = 5$, $|\vec b| = \sqrt{25 + 144} = 13$. 3. Kosinus: $\cos\varphi = \dfrac{-33}{5 \cdot 13} = \dfrac{-33}{65} \approx -0{,}508$.« -/
theorem primer2 : inner ℝ (!₂[3, 4] : R2) !₂[5, -12] = 3 * 5 + 4 * (-12) ∧ (3:ℝ) * 5 + 4 * (-12) = 15 - 48 ∧
    (15:ℝ) - 48 = -33 ∧ ‖(!₂[3, 4] : R2)‖ = √(9 + 16) ∧ √((9:ℝ) + 16) = 5 ∧ ‖(!₂[5, -12] : R2)‖ = √(25 + 144) ∧ √((25:ℝ) + 144) = 13 ∧
    Real.cos (angle (!₂[3, 4] : R2) !₂[5, -12]) = -33 / (5 * 13) ∧ |(-33:ℝ) / 65 - (-0.508)| < 0.0005 ∧ π / 2 < angle (!₂[3, 4] : R2) !₂[5, -12] := by
  have n1 : ‖(!₂[3, 4] : R2)‖ = 5 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have n2 : ‖(!₂[5, -12] : R2)‖ = 13 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  refine ⟨skalarni2 _ _ _ _, by norm_num, by norm_num, by rw [dolzina2]; norm_num,
    koren_kvadrata (by norm_num) (by norm_num), by rw [dolzina2]; norm_num,
    koren_kvadrata (by norm_num) (by norm_num), ?_, by rw [abs_lt]; norm_num,
    (predznak _ _).2.2.1 (by rw [skalarni2]; norm_num)⟩
  rw [cos_angle, n1, n2, skalarni2]; norm_num

/-- Primer 2, korak 3: cos φ = −33/(5·13) = −33/65 ≈ −0,508.
trditev: MAT-SS-3/skalarni-produkt#primer2-kosinus
besedilo: »Kosinus: $\cos\varphi = \dfrac{-33}{5 \cdot 13} = \dfrac{-33}{65} \approx -0{,}508$.« -/
theorem primer2_kosinus : Real.cos (angle (!₂[3, 4] : R2) !₂[5, -12]) = -33 / (5 * 13) ∧ Real.cos (angle (!₂[3, 4] : R2) !₂[5, -12]) = -33 / 65 ∧
    |Real.cos (angle (!₂[3, 4] : R2) !₂[5, -12]) - (-0.508)| < 0.0005 := by
  have h : Real.cos (angle (!₂[3, 4] : R2) !₂[5, -12]) = -33 / (5 * 13) := by
    rw [cos_angle, primer2_dolzini.2.1, primer2_dolzini.2.2.2, primer2_produkt.2.2.1]
  refine ⟨h, by rw [h]; norm_num, by rw [h, abs_lt]; norm_num⟩

/-- Formula v Primeru 3: kot ABC z vrhom B oklepata vektorja BA⃗ = A − B in BC⃗ = C − B; pri A je cos α = AB⃗·AC⃗/(|AB⃗||AC⃗|).
trditev: MAT-SS-3/skalarni-produkt#primer3-formula
besedilo: »Vektorja kota z vrhom $B$ imata začetek v $B$: $\overrightarrow{BA} = A - B$, $\overrightarrow{BC} = C - B$. Kot: $\cos\alpha = \dfrac{\overrightarrow{AB} \cdot \overrightarrow{AC}}{|\overrightarrow{AB}|\,|\overrightarrow{AC}|}$« -/
theorem primer3_formula (A B C : V) : EuclideanGeometry.angle A B C = angle (A - B) (C - B) ∧ B + (A - B) = A ∧ B + (C - B) = C ∧
    Real.cos (EuclideanGeometry.angle B A C) = inner ℝ (B - A) (C - A) / (‖B - A‖ * ‖C - A‖) :=
  ⟨rfl, by abel, by abel, cos_angle _ _⟩

/-- Primer 3: BA⃗ = (1 − 5, 2 − 4) = (−4, −2), BC⃗ = (3 − 5, 8 − 4) = (−2, 4), BA⃗·BC⃗ = 8 − 8 = 0, kot pri B je π/2;
AB⃗ = (4, 2), AC⃗ = (2, 6), AB⃗·AC⃗ = 8 + 12 = 20, |AB⃗| = √20, |AC⃗| = √40, cos α = 20/√800 = √2/2 ≈ 0,707, α = π/4;
|BA⃗| = |BC⃗| = √20 (enakokrak pravokoten trikotnik).
trditev: MAT-SS-3/skalarni-produkt#primer3
besedilo: »Vektorja iz $B$: $\overrightarrow{BA} = (1 - 5,\ 2 - 4) = (-4, -2)$, $\overrightarrow{BC} = (3 - 5,\ 8 - 4) = (-2, 4)$. 2. Produkt: $(-4) \cdot (-2) + (-2) \cdot 4 = 8 - 8 = 0$. Cesti sta pravokotni, kot pri $B$ je $90^\circ$. 3. Za kot pri $A$ vzamemo vektorja z začetkom v $A$: $\overrightarrow{AB} = (4, 2)$, $\overrightarrow{AC} = (2, 6)$. 4. Produkt: $4 \cdot 2 + 2 \cdot 6 = 8 + 12 = 20$. Dolžini: $|\overrightarrow{AB}| = \sqrt{20}$, $|\overrightarrow{AC}| = \sqrt{40}$. 5. Kosinus: $\cos\alpha = \dfrac{20}{\sqrt{20}\,\sqrt{40}} = \dfrac{20}{\sqrt{800}} \approx 0{,}707$, zato $\alpha = 45^\circ$. 6. Odgovor: cesti v $B$ se srečata pod pravim kotom, kot pri $A$ meri $45^\circ$. Trikotnik je enakokrak pravokoten, saj $|\overrightarrow{BA}| = |\overrightarrow{BC}| = \sqrt{20}$.« -/
theorem primer3 : (!₂[1, 2] : R2) - !₂[5, 4] = !₂[-4, -2] ∧ (!₂[3, 8] : R2) - !₂[5, 4] = !₂[-2, 4] ∧
    inner ℝ (!₂[-4, -2] : R2) !₂[-2, 4] = 8 - 8 ∧ angle (!₂[-4, -2] : R2) !₂[-2, 4] = π / 2 ∧
    (!₂[5, 4] : R2) - !₂[1, 2] = !₂[4, 2] ∧ (!₂[3, 8] : R2) - !₂[1, 2] = !₂[2, 6] ∧
    inner ℝ (!₂[4, 2] : R2) !₂[2, 6] = 8 + 12 ∧ ‖(!₂[4, 2] : R2)‖ = √20 ∧ ‖(!₂[2, 6] : R2)‖ = √40 ∧
    (20:ℝ) / (√20 * √40) = 20 / √800 ∧ (20:ℝ) / √800 = √2 / 2 ∧ |√2 / 2 - 0.707| < 0.0005 ∧
    angle (!₂[4, 2] : R2) !₂[2, 6] = π / 4 ∧ ‖(!₂[-4, -2] : R2)‖ = √20 ∧ ‖(!₂[-2, 4] : R2)‖ = √20 := by
  have s2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h800 : √(800:ℝ) = 20 * √2 := by
    rw [show (800:ℝ) = 20 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have hc : (20:ℝ) / √800 = √2 / 2 := by rw [h800]; field_simp; nlinarith [s2]
  have h2a : (1.4141:ℝ) < √2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h2b : √2 < (1.4143:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have n1 : ‖(!₂[4, 2] : R2)‖ = √20 := by rw [dolzina2]; norm_num
  have n2 : ‖(!₂[2, 6] : R2)‖ = √40 := by rw [dolzina2]; norm_num
  have hm : √(20:ℝ) * √40 = √800 := by rw [← Real.sqrt_mul (by norm_num)]; norm_num
  refine ⟨by rw [razlika2]; norm_num, by rw [razlika2]; norm_num, by rw [skalarni2]; norm_num,
    (predznak _ _).1.1 (by rw [skalarni2]; norm_num), by rw [razlika2]; norm_num, by rw [razlika2]; norm_num,
    by rw [skalarni2]; norm_num, n1, n2, by rw [hm], hc, by rw [abs_lt]; constructor <;> linarith, ?_,
    by rw [dolzina2]; norm_num, by rw [dolzina2]; norm_num⟩
  unfold angle; rw [n1, n2, skalarni2, hm, show ((4:ℝ) * 2 + 2 * 6) = 20 by norm_num, hc, ← Real.cos_pi_div_four]
  exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])

/-- Primer 3, korak 1: BA⃗ = A − B = (1 − 5, 2 − 4) = (−4, −2), BC⃗ = C − B = (3 − 5, 8 − 4) = (−2, 4).
trditev: MAT-SS-3/skalarni-produkt#primer3-vektorja-b
besedilo: »Vektorja iz $B$: $\overrightarrow{BA} = (1 - 5,\ 2 - 4) = (-4, -2)$, $\overrightarrow{BC} = (3 - 5,\ 8 - 4) = (-2, 4)$.« -/
theorem primer3_vektorja_b : (!₂[1, 2] : R2) - !₂[5, 4] = !₂[1 - 5, 2 - 4] ∧ (!₂[1, 2] : R2) - !₂[5, 4] = !₂[-4, -2] ∧
    (!₂[3, 8] : R2) - !₂[5, 4] = !₂[3 - 5, 8 - 4] ∧ (!₂[3, 8] : R2) - !₂[5, 4] = !₂[-2, 4] :=
  ⟨razlika2 _ _ _ _, primer3.1, razlika2 _ _ _ _, primer3.2.1⟩

/-- Primer 3, korak 2: BA⃗·BC⃗ = (−4)·(−2) + (−2)·4 = 8 − 8 = 0, zato je kot trikotnika pri B enak π/2 (90°).
trditev: MAT-SS-3/skalarni-produkt#primer3-kot-b
besedilo: »Produkt: $(-4) \cdot (-2) + (-2) \cdot 4 = 8 - 8 = 0$. Cesti sta pravokotni, kot pri $B$ je $90^\circ$.« -/
theorem primer3_kot_b : inner ℝ (!₂[-4, -2] : R2) !₂[-2, 4] = (-4) * (-2) + (-2) * 4 ∧
    (-4:ℝ) * (-2) + (-2) * 4 = 8 - 8 ∧ inner ℝ (!₂[-4, -2] : R2) !₂[-2, 4] = 0 ∧
    EuclideanGeometry.angle (!₂[1, 2] : R2) !₂[5, 4] !₂[3, 8] = π / 2 := by
  refine ⟨skalarni2 _ _ _ _, by norm_num, by rw [skalarni2]; norm_num, ?_⟩
  rw [kot_tock, primer3.1, primer3.2.1]; exact primer3.2.2.2.1

/-- Primer 3, korak 3: vektorja z začetkom v A sta AB⃗ = B − A = (4, 2) in AC⃗ = C − A = (2, 6), kot pri A je kot med njima.
trditev: MAT-SS-3/skalarni-produkt#primer3-vektorja-a
besedilo: »Za kot pri $A$ vzamemo vektorja z začetkom v $A$: $\overrightarrow{AB} = (4, 2)$, $\overrightarrow{AC} = (2, 6)$.« -/
theorem primer3_vektorja_a : (!₂[5, 4] : R2) - !₂[1, 2] = !₂[4, 2] ∧ (!₂[3, 8] : R2) - !₂[1, 2] = !₂[2, 6] ∧
    EuclideanGeometry.angle (!₂[5, 4] : R2) !₂[1, 2] !₂[3, 8] = angle (!₂[4, 2] : R2) !₂[2, 6] := by
  have h1 := primer3.2.2.2.2.1; have h2 := primer3.2.2.2.2.2.1; refine ⟨h1, h2, ?_⟩
  rw [kot_tock, h1, h2]

/-- Primer 3, korak 4: AB⃗·AC⃗ = 4·2 + 2·6 = 8 + 12 = 20, |AB⃗| = √20, |AC⃗| = √40.
trditev: MAT-SS-3/skalarni-produkt#primer3-produkt-a
besedilo: »Produkt: $4 \cdot 2 + 2 \cdot 6 = 8 + 12 = 20$. Dolžini: $|\overrightarrow{AB}| = \sqrt{20}$, $|\overrightarrow{AC}| = \sqrt{40}$.« -/
theorem primer3_produkt_a : inner ℝ (!₂[4, 2] : R2) !₂[2, 6] = 4 * 2 + 2 * 6 ∧ (4:ℝ) * 2 + 2 * 6 = 8 + 12 ∧
    inner ℝ (!₂[4, 2] : R2) !₂[2, 6] = 20 ∧ ‖(!₂[4, 2] : R2)‖ = √20 ∧ ‖(!₂[2, 6] : R2)‖ = √40 :=
  ⟨skalarni2 _ _ _ _, by norm_num, by rw [skalarni2]; norm_num, primer3.2.2.2.2.2.2.2.1, primer3.2.2.2.2.2.2.2.2.1⟩

/-- Primer 3, korak 5: cos α = 20/(√20·√40) = 20/√800 ≈ 0,707, kot trikotnika pri A pa je natanko π/4 (45°).
trditev: MAT-SS-3/skalarni-produkt#primer3-kot-a
besedilo: »Kosinus: $\cos\alpha = \dfrac{20}{\sqrt{20}\,\sqrt{40}} = \dfrac{20}{\sqrt{800}} \approx 0{,}707$, zato $\alpha = 45^\circ$.« -/
theorem primer3_kot_a : Real.cos (EuclideanGeometry.angle (!₂[5, 4] : R2) !₂[1, 2] !₂[3, 8]) = 20 / (√20 * √40) ∧
    (20:ℝ) / (√20 * √40) = 20 / √800 ∧ |20 / √800 - 0.707| < 0.0005 ∧ EuclideanGeometry.angle (!₂[5, 4] : R2) !₂[1, 2] !₂[3, 8] = π / 4 := by
  obtain ⟨-, -, h1, h2, h3⟩ := primer3_produkt_a; obtain ⟨-, -, -, -, -, -, -, -, -, k1, k2, k3, k4, -⟩ := primer3; rw [primer3_vektorja_a.2.2]
  exact ⟨by rw [cos_angle, h1, h2, h3], k1, by rw [k2]; exact k3, k4⟩

/-- Primer 3, korak 6: v trikotniku ABC je kot pri B enak π/2, kot pri A π/4, |BA⃗| = |BC⃗| = √20: trikotnik je enakokrak in pravokoten.
trditev: MAT-SS-3/skalarni-produkt#primer3-odgovor
besedilo: »Odgovor: cesti v $B$ se srečata pod pravim kotom, kot pri $A$ meri $45^\circ$. Trikotnik je enakokrak pravokoten, saj $|\overrightarrow{BA}| = |\overrightarrow{BC}| = \sqrt{20}$.« -/
theorem primer3_odgovor : EuclideanGeometry.angle (!₂[1, 2] : R2) !₂[5, 4] !₂[3, 8] = π / 2 ∧
    EuclideanGeometry.angle (!₂[5, 4] : R2) !₂[1, 2] !₂[3, 8] = π / 4 ∧ ‖(!₂[1, 2] : R2) - !₂[5, 4]‖ = √20 ∧ ‖(!₂[3, 8] : R2) - !₂[5, 4]‖ = √20 := by
  obtain ⟨h1, h2, -, -, -, -, -, -, -, -, -, -, -, h3, h4⟩ := primer3
  exact ⟨primer3_kot_b.2.2.2, primer3_kot_a.2.2.2, by rw [h1, h3], by rw [h2, h4]⟩

/-- Primer 4: (4, 3)·(6, t) = 0 ↔ 24 + 3t = 0 ↔ 3t = −24 ↔ t = −8; preizkus 4·6 + 3·(−8) = 24 − 24 = 0.
trditev: MAT-SS-3/skalarni-produkt#primer4
besedilo: »$3t = -24$, zato $t = -8$. Preizkus: $4 \cdot 6 + 3 \cdot (-8) = 24 - 24 = 0$. Pešpot ima smer $(6, -8)$.« -/
theorem primer4 (t : ℝ) : (inner ℝ (!₂[4, 3] : R2) !₂[6, t] = 0 ↔ 4 * 6 + 3 * t = 0) ∧ (4 * 6 + 3 * t = 0 ↔ 24 + 3 * t = 0) ∧
    (24 + 3 * t = 0 ↔ 3 * t = -24) ∧ (3 * t = -24 ↔ t = -8) ∧ (4:ℝ) * 6 + 3 * (-8) = 24 - 24 ∧ (24:ℝ) - 24 = 0 := by
  refine ⟨by rw [skalarni2], by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num⟩

/-- Formula v Primeru 4: pešpot p⃗ = (6, t) je pravokotna na cesto c⃗ = (4, 3) (vektorja nista ničelna, kot je π/2) natanko tedaj, ko je c⃗·p⃗ = 0.
trditev: MAT-SS-3/skalarni-produkt#primer4-formula
besedilo: »$\vec c \perp \vec p \iff \vec c \cdot \vec p = 0$« -/
theorem primer4_formula (t : ℝ) : (!₂[4, 3] : R2) ≠ 0 ∧ (!₂[6, t] : R2) ≠ 0 ∧
    (angle (!₂[4, 3] : R2) !₂[6, t] = π / 2 ↔ inner ℝ (!₂[4, 3] : R2) !₂[6, t] = 0) :=
  ⟨nen2 (Or.inl (by norm_num)), nen2 (Or.inl (by norm_num)), (predznak _ _).1.symm⟩

/-- Primer 4, korak 1: enačba c⃗·p⃗ = 0 določa pravokotnost: smeri sta pravokotni natanko za njene rešitve t (to je t = −8).
trditev: MAT-SS-3/skalarni-produkt#primer4-enacba
besedilo: »Pravokotnost prevedemo v enačbo: $\vec c \cdot \vec p = 0$.« -/
theorem primer4_enacba : {t : ℝ | angle (!₂[4, 3] : R2) !₂[6, t] = π / 2} = {t : ℝ | inner ℝ (!₂[4, 3] : R2) !₂[6, t] = 0} ∧
    {t : ℝ | inner ℝ (!₂[4, 3] : R2) !₂[6, t] = 0} = {-8} := by
  refine ⟨Set.ext fun t => (primer4_formula t).2.2, Set.ext fun t => ?_⟩
  obtain ⟨h1, h2, h3, h4, -⟩ := primer4 t; exact h1.trans (h2.trans (h3.trans h4))

/-- Primer 4, korak 2: c⃗·p⃗ = 4·6 + 3t = 24 + 3t, zato je c⃗·p⃗ = 0 natanko tedaj, ko je 24 + 3t = 0.
trditev: MAT-SS-3/skalarni-produkt#primer4-komponente
besedilo: »Po komponentah: $4 \cdot 6 + 3t = 0$, torej $24 + 3t = 0$.« -/
theorem primer4_komponente (t : ℝ) : inner ℝ (!₂[4, 3] : R2) !₂[6, t] = 4 * 6 + 3 * t ∧
    (inner ℝ (!₂[4, 3] : R2) !₂[6, t] = 0 ↔ 4 * 6 + 3 * t = 0) ∧ (4 * 6 + 3 * t = 0 ↔ 24 + 3 * t = 0) :=
  ⟨skalarni2 _ _ _ _, (primer4 t).1, (primer4 t).2.1⟩

/-- Primer 5: pri |a⃗| = 3, |b⃗| = 5 in kotu 120° (cos 120° = −0,5) je a⃗·b⃗ = 3·5·(−0,5) = −7,5,
|a⃗ − b⃗|² = 9 − 2·(−7,5) + 25 = 49 in |a⃗ − b⃗| = √49 = 7.
trditev: MAT-SS-3/skalarni-produkt#primer5
besedilo: »Skalarni produkt: $\vec a \cdot \vec b = 3 \cdot 5 \cdot (-0{,}5) = -7{,}5$. Kot je top: $\cos 120^\circ = -0{,}5$. 2. Kvadrat dolžine: $|\vec a - \vec b|^2 = 9 - 2 \cdot (-7{,}5) + 25 = 49$. Minus krat minus da plus, zato je stranica daljša kot pri pravem kotu. 3. Odgovor: $|\vec a - \vec b| = \sqrt{49} = 7$.« -/
theorem primer5 (a b : V) (ha : ‖a‖ = 3) (hb : ‖b‖ = 5) (h : angle a b = 2 * π / 3) :
    Real.cos (2 * π / 3) = -0.5 ∧ inner ℝ a b = 3 * 5 * (-0.5) ∧ (3:ℝ) * 5 * (-0.5) = -7.5 ∧
    ‖a - b‖ ^ 2 = 9 - 2 * (-7.5) + 25 ∧ (9:ℝ) - 2 * (-7.5) + 25 = 49 ∧ ‖a - b‖ = √49 ∧ √(49:ℝ) = 7 := by
  have hc : Real.cos (2 * π / 3) = -0.5 := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num
  have hi : inner ℝ a b = 3 * 5 * (-0.5) := by rw [← cos_angle_mul_norm_mul_norm, h, hc, ha, hb]; ring
  have hs : ‖a - b‖ ^ 2 = 9 - 2 * (-7.5) + 25 := by rw [norm_sub_sq_real, hi, ha, hb]; norm_num
  refine ⟨hc, hi, by norm_num, hs, by norm_num, ?_, koren_kvadrata (by norm_num) (by norm_num)⟩
  rw [← Real.sqrt_sq (norm_nonneg (a - b)), hs]; norm_num

example : ‖(!₂[3, 0] : R2)‖ = 3 ∧ ‖(!₂[-5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 ∧
    angle (!₂[3, 0] : R2) !₂[-5 / 2, 5 * Real.sqrt 3 / 2] = 2 * π / 3 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have n1 : ‖(!₂[3, 0] : R2)‖ = 3 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have n2 : ‖(!₂[-5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 := by
    rw [dolzina2]; exact koren_kvadrata (by norm_num) (by linear_combination (25 / 4) * h3)
  refine ⟨n1, n2, ?_⟩
  unfold angle
  rw [skalarni2, n1, n2, show (3 * (-5 / 2) + 0 * (5 * Real.sqrt 3 / 2)) / (3 * 5) = Real.cos (2 * π / 3) by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num]
  exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])
example :=
  have w : ‖(!₂[3, 0] : R2)‖ = 3 ∧ ‖(!₂[-5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 ∧ angle (!₂[3, 0] : R2) (!₂[-5 / 2, 5 * Real.sqrt 3 / 2]) = 2 * π / 3 := by
    have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have n1 : ‖(!₂[3, 0] : R2)‖ = 3 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
    have n2 : ‖(!₂[-5 / 2, 5 * Real.sqrt 3 / 2] : R2)‖ = 5 := by
      rw [dolzina2]; exact koren_kvadrata (by norm_num) (by linear_combination (25 / 4) * h3)
    refine ⟨n1, n2, ?_⟩
    unfold angle
    rw [skalarni2, n1, n2, show (3 * (-5 / 2) + 0 * (5 * Real.sqrt 3 / 2)) / (3 * 5) = Real.cos (2 * π / 3) by
      rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num]
    exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])
  primer5 (ha := w.1) (hb := w.2.1) (h := w.2.2)

/-- Primer 5, korak 1: pri |a⃗| = 3, |b⃗| = 5 in topem kotu 120° (cos 120° = −0,5) je a⃗·b⃗ = 3·5·(−0,5) = −7,5.
trditev: MAT-SS-3/skalarni-produkt#primer5-produkt
besedilo: »Skalarni produkt: $\vec a \cdot \vec b = 3 \cdot 5 \cdot (-0{,}5) = -7{,}5$. Kot je top: $\cos 120^\circ = -0{,}5$.« -/
theorem primer5_produkt (a b : V) (ha : ‖a‖ = 3) (hb : ‖b‖ = 5) (h : angle a b = 2 * π / 3) :
    inner ℝ a b = 3 * 5 * (-0.5) ∧ inner ℝ a b = -7.5 ∧ π / 2 < angle a b ∧ Real.cos (2 * π / 3) = -0.5 := by
  obtain ⟨h1, h2, h3, -⟩ := primer5 a b ha hb h; exact ⟨h2, h2.trans h3, by rw [h]; linarith [Real.pi_pos], h1⟩

/-- Primer 5, korak 2: |a⃗ − b⃗|² = 9 − 2·(−7,5) + 25 = 49; pri pravem kotu bi bil kvadrat 9 + 25 = 34, zato je stranica pri 120° daljša.
trditev: MAT-SS-3/skalarni-produkt#primer5-kvadrat
besedilo: »Kvadrat dolžine: $|\vec a - \vec b|^2 = 9 - 2 \cdot (-7{,}5) + 25 = 49$. Minus krat minus da plus, zato je stranica daljša kot pri pravem kotu.« -/
theorem primer5_kvadrat (a b : V) (ha : ‖a‖ = 3) (hb : ‖b‖ = 5) (h : angle a b = 2 * π / 3) : ‖a - b‖ ^ 2 = 9 - 2 * (-7.5) + 25 ∧ ‖a - b‖ ^ 2 = 49 ∧
    ∀ a' b' : V, ‖a'‖ = 3 → ‖b'‖ = 5 → angle a' b' = π / 2 → ‖a' - b'‖ < ‖a - b‖ := by
  obtain ⟨-, -, -, h4, h5, -⟩ := primer5 a b ha hb h; refine ⟨h4, h4.trans h5, fun a' b' ha' hb' h' => lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _) ?_⟩
  rw [(kosinusni_izrek a' b').2.2.2 h', ha', hb', h4]; norm_num

/-- Primer 5, korak 3: |a⃗ − b⃗| = √49 = 7; enako da kosinusni izrek √(3² + 5² − 2·3·5·cos 120°) = 7.
trditev: MAT-SS-3/skalarni-produkt#primer5-odgovor
besedilo: »Odgovor: $|\vec a - \vec b| = \sqrt{49} = 7$. Enako da kosinusni izrek pri $\gamma = 120^\circ$.« -/
theorem primer5_odgovor (a b : V) (ha : ‖a‖ = 3) (hb : ‖b‖ = 5) (h : angle a b = 2 * π / 3) :
    ‖a - b‖ = √49 ∧ ‖a - b‖ = 7 ∧ √((3:ℝ) ^ 2 + 5 ^ 2 - 2 * 3 * 5 * Real.cos (2 * π / 3)) = 7 := by
  obtain ⟨h1, -, -, -, -, h6, h7⟩ := primer5 a b ha hb h; exact ⟨h6, h6.trans h7, by rw [h1]; exact koren_kvadrata (by norm_num) (by norm_num)⟩
example :=
  have w := polarno (L := 3) (M := 5) (φ := 2 * π / 3) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos])
  have p := polarno (L := 3) (M := 5) (φ := π / 2) (by norm_num) (by norm_num) (by positivity) (by linarith [Real.pi_pos])
  And.intro (primer5_produkt _ _ w.1 w.2.1 w.2.2) (And.intro ((primer5_kvadrat _ _ w.1 w.2.1 w.2.2).2.2 _ _ p.1 p.2.1 p.2.2)
    (primer5_odgovor _ _ w.1 w.2.1 w.2.2))

/-- Primer 6: a⃗·F⃗ = 4·20 + 3·90 = 350 > 0, |a⃗|² = 25, |a⃗| = 5; F⃗_a = (350/25)(4, 3) = 14·(4, 3) = (56, 42), dolžina
350/5 = 70 = √(56² + 42²); F⃗_⊥ = (20 − 56, 90 − 42) = (−36, 48), dolžina 60; 4·(−36) + 3·48 = 0; 70² + 60² = 8500 = 20² + 90².
trditev: MAT-SS-3/skalarni-produkt#primer6
besedilo: »Skalarni produkt: $\vec a \cdot \vec F = 4 \cdot 20 + 3 \cdot 90 = 350$. Pozitiven je, zato vrv vleče naprej vzdolž kanala. 2. Dolžina smeri: $|\vec a|^2 = 4^2 + 3^2 = 25$, torej $|\vec a| = 5$. 3. Projekcija: $\vec F_a = \frac{350}{25}\,(4, 3) = 14 \cdot (4, 3) = (56, 42)\,\mathrm{N}$. Njena dolžina je $\frac{350}{5} = 70\,\mathrm{N}$. 4. Pravokotni del: $\vec F_\perp = (20 - 56,\ 90 - 42) = (-36, 48)\,\mathrm{N}$, njegova dolžina je $\sqrt{36^2 + 48^2} = 60\,\mathrm{N}$. 5. Preizkus: $4 \cdot (-36) + 3 \cdot 48 = 0$, del je res pravokoten na kanal. Tudi $70^2 + 60^2 = 8500 = 20^2 + 90^2$.« -/
theorem primer6 : inner ℝ (!₂[4, 3] : R2) !₂[20, 90] = 4 * 20 + 3 * 90 ∧ (4:ℝ) * 20 + 3 * 90 = 350 ∧
    ‖(!₂[4, 3] : R2)‖ ^ 2 = 4 ^ 2 + 3 ^ 2 ∧ (4:ℝ) ^ 2 + 3 ^ 2 = 25 ∧ ‖(!₂[4, 3] : R2)‖ = 5 ∧
    (350 / 25 : ℝ) • (!₂[4, 3] : R2) = (14:ℝ) • !₂[4, 3] ∧ (14:ℝ) • (!₂[4, 3] : R2) = !₂[56, 42] ∧ ‖(!₂[56, 42] : R2)‖ = 70 ∧ (350:ℝ) / 5 = 70 ∧
    (!₂[20, 90] : R2) - !₂[56, 42] = !₂[20 - 56, 90 - 42] ∧ (!₂[20 - 56, 90 - 42] : R2) = !₂[-36, 48] ∧
    ‖(!₂[-36, 48] : R2)‖ = 60 ∧ inner ℝ (!₂[4, 3] : R2) !₂[-36, 48] = 0 ∧ (70:ℝ) ^ 2 + 60 ^ 2 = 8500 ∧ (20:ℝ) ^ 2 + 90 ^ 2 = 8500 := by
  have n : ‖(!₂[4, 3] : R2)‖ = 5 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  refine ⟨skalarni2 _ _ _ _, by norm_num, by rw [dolzina2, Real.sq_sqrt (by positivity)], by norm_num, n, by norm_num, by rw [produkt2]; norm_num,
    by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num), by norm_num, razlika2 _ _ _ _,
    by norm_num, by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num),
    by rw [skalarni2]; norm_num, by norm_num, by norm_num⟩

/-- Formule v Primeru 6: sila F⃗ ima vzdolž neničelne smeri a⃗ projekcijo F⃗_a = (a⃗·F⃗/|a⃗|²)·a⃗; kadar je a⃗·F⃗ ≥ 0 (kot v primeru), je
|F⃗_a| = a⃗·F⃗/|a⃗|; pravokotni del je F⃗ − F⃗_a.
trditev: MAT-SS-3/skalarni-produkt#primer6-formule
besedilo: »$\vec F_a = \dfrac{\vec a \cdot \vec F}{|\vec a|^2}\,\vec a$, $\quad |\vec F_a| = \dfrac{\vec a \cdot \vec F}{|\vec a|}$, $\quad \vec F_\perp = \vec F - \vec F_a$« -/
theorem primer6_formule (a F : V) (ha : a ≠ 0) (h : 0 ≤ inner ℝ a F) : (Submodule.span ℝ {a}).starProjection F = (inner ℝ a F / ‖a‖ ^ 2) • a ∧
    ‖(inner ℝ a F / ‖a‖ ^ 2) • a‖ = inner ℝ a F / ‖a‖ ∧ inner ℝ a (F - (inner ℝ a F / ‖a‖ ^ 2) • a) = 0 :=
  ⟨projekcija_obrazec a F, by rw [(projekcija a F ha).2.2.2, abs_of_nonneg h], (projekcija a F ha).1⟩
example := primer6_formule (!₂[4, 3] : R2) (!₂[20, 90]) (nen2 (Or.inl (by norm_num))) (by rw [skalarni2]; norm_num)

/-- Primer 6, korak 1: a⃗·F⃗ = 4·20 + 3·90 = 350 > 0, zato projekcija sile kaže v smer kanala a⃗ (naprej).
trditev: MAT-SS-3/skalarni-produkt#primer6-produkt
besedilo: »Skalarni produkt: $\vec a \cdot \vec F = 4 \cdot 20 + 3 \cdot 90 = 350$. Pozitiven je, zato vrv vleče naprej vzdolž kanala.« -/
theorem primer6_produkt : inner ℝ (!₂[4, 3] : R2) !₂[20, 90] = 4 * 20 + 3 * 90 ∧
    inner ℝ (!₂[4, 3] : R2) !₂[20, 90] = 350 ∧ 0 < inner ℝ (!₂[4, 3] : R2) !₂[20, 90] ∧
    SameRay ℝ (!₂[4, 3] : R2) ((Submodule.span ℝ {(!₂[4, 3] : R2)}).starProjection !₂[20, 90]) := by
  have h : inner ℝ (!₂[4, 3] : R2) !₂[20, 90] = 350 := by rw [skalarni2]; norm_num
  refine ⟨skalarni2 _ _ _ _, h, by rw [h]; norm_num, ?_⟩
  rw [projekcija_obrazec, h]; exact SameRay.sameRay_nonneg_smul_right _ (by positivity)

/-- Primer 6, korak 2: |a⃗|² = 4² + 3² = 25, torej |a⃗| = 5.
trditev: MAT-SS-3/skalarni-produkt#primer6-dolzina
besedilo: »Dolžina smeri: $|\vec a|^2 = 4^2 + 3^2 = 25$, torej $|\vec a| = 5$.« -/
theorem primer6_dolzina : ‖(!₂[4, 3] : R2)‖ ^ 2 = 4 ^ 2 + 3 ^ 2 ∧ ‖(!₂[4, 3] : R2)‖ ^ 2 = 25 ∧ ‖(!₂[4, 3] : R2)‖ = 5 := by
  obtain ⟨-, -, h1, h2, h3, -⟩ := primer6; exact ⟨h1, h1.trans h2, h3⟩

/-- Primer 6, korak 4: F⃗_⊥ = F⃗ − F⃗_a = (20 − 56, 90 − 42) = (−36, 48) z dolžino √(36² + 48²) = 60 (F⃗_a je projekcija sile).
trditev: MAT-SS-3/skalarni-produkt#primer6-pravokotni
besedilo: »Pravokotni del: $\vec F_\perp = (20 - 56,\ 90 - 42) = (-36, 48)\,\mathrm{N}$, njegova dolžina je $\sqrt{36^2 + 48^2} = 60\,\mathrm{N}$.« -/
theorem primer6_pravokotni : (!₂[20, 90] : R2) - (Submodule.span ℝ {(!₂[4, 3] : R2)}).starProjection !₂[20, 90] = !₂[20 - 56, 90 - 42] ∧
    (!₂[20 - 56, 90 - 42] : R2) = !₂[-36, 48] ∧ ‖(!₂[-36, 48] : R2)‖ = √(36 ^ 2 + 48 ^ 2) ∧ ‖(!₂[-36, 48] : R2)‖ = 60 := by
  refine ⟨?_, by norm_num, by rw [dolzina2]; norm_num, by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)⟩
  rw [projekcija_obrazec, primer6_produkt.2.1, primer6_dolzina.2.1, produkt2, razlika2]; norm_num

/-- Primer 6, korak 5: a⃗·F⃗_⊥ = 4·(−36) + 3·48 = 0, del (−36, 48) je pravokoten na kanal; 70² + 60² = 8500 = 20² + 90² = |F⃗|².
trditev: MAT-SS-3/skalarni-produkt#primer6-preizkus
besedilo: »Preizkus: $4 \cdot (-36) + 3 \cdot 48 = 0$, del je res pravokoten na kanal. Tudi $70^2 + 60^2 = 8500 = 20^2 + 90^2$.« -/
theorem primer6_preizkus : inner ℝ (!₂[4, 3] : R2) !₂[-36, 48] = 4 * (-36) + 3 * 48 ∧ (4:ℝ) * (-36) + 3 * 48 = 0 ∧
    angle (!₂[4, 3] : R2) !₂[-36, 48] = π / 2 ∧ (70:ℝ) ^ 2 + 60 ^ 2 = 8500 ∧ (8500:ℝ) = 20 ^ 2 + 90 ^ 2 ∧
    ‖(!₂[56, 42] : R2)‖ ^ 2 + ‖(!₂[-36, 48] : R2)‖ ^ 2 = ‖(!₂[20, 90] : R2)‖ ^ 2 := by
  refine ⟨skalarni2 _ _ _ _, by norm_num, (predznak _ _).1.1 (by rw [skalarni2]; norm_num), by norm_num, by norm_num, ?_⟩
  simp only [dolzina2]; rw [Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake: (3, 4)·(5, −12) je število 15 + (−48) = −33 (ne vektor (15, −48)); brez deljenja z dolžinama
bi bil »cos φ« = −33 < −1, kar ni kosinus nobenega kota; pri dolžini projekcije b⃗ = (7, 1) na a⃗ = (3, 4) je
25/25 = 1 le koeficient, dolžina je 25/5 = 5; neničelna (1, 0) in (0, 1) imata produkt 0.
trditev: MAT-SS-3/skalarni-produkt#napake
besedilo: »Kdor računa $(3, 4) \cdot (5, -12) = (15, -48)$, je komponente zmnožil, ni pa jih seštel. Skalarni produkt je eno samo število: $15 + (-48) = -33$.« -/
theorem napake : inner ℝ (!₂[3, 4] : R2) !₂[5, -12] = 15 + (-48) ∧ (15:ℝ) + (-48) = -33 ∧
    (∀ φ : ℝ, Real.cos φ ≠ -33) ∧ (25:ℝ) / 25 = 1 ∧ (25:ℝ) / 5 = 5 ∧
    (!₂[1, 0] : R2) ≠ 0 ∧ (!₂[0, 1] : R2) ≠ 0 ∧ inner ℝ (!₂[1, 0] : R2) !₂[0, 1] = 0 := by
  refine ⟨by rw [skalarni2]; norm_num, by norm_num, fun φ h => by linarith [Real.neg_one_le_cos φ], by norm_num,
    by norm_num, fun h => ?_, fun h => ?_, by rw [skalarni2]; norm_num⟩
  · have := congrArg (fun v : R2 => v 0) h; simp at this
  · have := congrArg (fun v : R2 => v 1) h; simp at this

/-- Pogoste napake: brez deljenja z dolžinama je »cos φ« = a⃗·b⃗ pogosto večji od 1 (pri (3, 0) in (2, 2) je 6) in noben kot nima
takega kosinusa; a⃗·b⃗ vsebuje obe dolžini, zato je pri |a⃗||b⃗| ≠ 1 enak cos φ le v primeru a⃗·b⃗ = 0. Pravilno je cos φ = a⃗·b⃗/(|a⃗||b⃗|).
trditev: MAT-SS-3/skalarni-produkt#napaka-brez-deljenja
besedilo: »**Pozabljeno deljenje z dolžinama.** Če zapišeš $\cos\varphi = \vec a \cdot \vec b$, pogosto dobiš število, večje od $1$, in $\arccos$ ne obstaja. Skalarni produkt vsebuje tudi obe dolžini, zato ju moraš izločiti z deljenjem.« -/
theorem napaka_brez_deljenja : inner ℝ (!₂[3, 0] : R2) !₂[2, 2] = 6 ∧ (∀ x φ : ℝ, 1 < x → Real.cos φ ≠ x) ∧
    (∀ a b : V, ‖a‖ * ‖b‖ ≠ 1 → (Real.cos (angle a b) = inner ℝ a b ↔ inner ℝ a b = 0)) ∧
    ∀ a b : V, Real.cos (angle a b) = inner ℝ a b / (‖a‖ * ‖b‖) := by
  refine ⟨by rw [skalarni2]; norm_num, fun x φ hx h => by linarith [Real.cos_le_one φ], fun a b h => ?_, cos_angle⟩
  constructor
  · intro e; have e1 := (definicija a b).1; rw [← e] at e1 ⊢
    exact (mul_eq_zero.1 (by linear_combination e1 : (1 - ‖a‖ * ‖b‖) * Real.cos (angle a b) = 0)).resolve_left
      (sub_ne_zero.2 h.symm)
  · intro e; rw [e, (predznak a b).1.1 e, Real.cos_pi_div_two]
example := And.intro ((napaka_brez_deljenja (V := R2)).2.1 6 (π / 4) (by norm_num))
  ((napaka_brez_deljenja (V := R2)).2.2.1 (!₂[3, 0]) (!₂[3, 0]) (by
    rw [dolzina2, koren_kvadrata (x := 3) (by norm_num) (by norm_num)]; norm_num))

/-- Pogoste napake: neničelna vektorja s produktom 0 obstajajo ((1, 0) in (0, 1)); pri neničelnih a⃗·b⃗ = 0 pomeni kot π/2, ne da je
kateri od njiju nič.
trditev: MAT-SS-3/skalarni-produkt#napaka-nicelni
besedilo: »**Produkt nič pomeni ničelni vektor.** Za vektorja, ki nista ničelna, $\vec a \cdot \vec b = 0$ pomeni pravokotnost, ne da je kateri od njiju »nič«.« -/
theorem napaka_nicelni : (∀ a b : V, a ≠ 0 → b ≠ 0 → (inner ℝ a b = 0 ↔ angle a b = π / 2)) ∧ ∃ a b : R2, a ≠ 0 ∧ b ≠ 0 ∧ inner ℝ a b = 0 :=
  ⟨fun a b ha hb => (pravokotna_nenicelna a b ha hb).2.2.2, !₂[1, 0], !₂[0, 1], napake.2.2.2.2.2⟩
example := (napaka_nicelni (V := R2)).1 (!₂[1, 0]) (!₂[0, 1]) (nen2 (Or.inl (by norm_num))) (nen2 (Or.inr (by norm_num)))

/-! ## Za maturo -/

/-- Naloga 1: a⃗ = (n, 2, −1) in b⃗ = (n, n, 8) nista ničelna; a⃗·b⃗ = n² + 2n − 8 = (n + 4)(n − 2), zato sta
pravokotna natanko pri n = −4 ali n = 2 (preizkus 4 + 4 − 8 = 0 in 16 − 8 − 8 = 0).
trditev: MAT-SS-3/skalarni-produkt#naloga1
besedilo: »Vektorja nista ničelna (druga komponenta $\vec a$ je $2$, tretja komponenta $\vec b$ je $8$), zato sta pravokotna natanko tedaj, ko je $\vec a \cdot \vec b = 0$. 2. Po komponentah: $n \cdot n + 2 \cdot n + (-1) \cdot 8 = 0$, torej $n^2 + 2n - 8 = 0$. 3. Razcep: $(n + 4)(n - 2) = 0$, zato je $n = -4$ ali $n = 2$. 4. Preizkus: pri $n = 2$ je $\vec a \cdot \vec b = 4 + 4 - 8 = 0$, pri $n = -4$ je $16 - 8 - 8 = 0$.« -/
theorem naloga1 (n : ℝ) : (!₂[n, 2, -1] : R3) ≠ 0 ∧ (!₂[n, n, 8] : R3) ≠ 0 ∧
    inner ℝ (!₂[n, 2, -1] : R3) !₂[n, n, 8] = n ^ 2 + 2 * n - 8 ∧ n ^ 2 + 2 * n - 8 = (n + 4) * (n - 2) ∧
    (angle (!₂[n, 2, -1] : R3) !₂[n, n, 8] = π / 2 ↔ n = -4 ∨ n = 2) ∧ (4:ℝ) + 4 - 8 = 0 ∧ (16:ℝ) - 8 - 8 = 0 := by
  have hi : inner ℝ (!₂[n, 2, -1] : R3) !₂[n, n, 8] = n ^ 2 + 2 * n - 8 := by rw [skalarni3]; ring
  refine ⟨fun h => ?_, fun h => ?_, hi, by ring, ?_, by norm_num, by norm_num⟩
  · have := congrArg (fun v : R3 => v 1) h; simp at this
  · have := congrArg (fun v : R3 => v 2) h; simp at this
  · rw [← (predznak _ _).1, hi, show n ^ 2 + 2 * n - 8 = (n + 4) * (n - 2) by ring, mul_eq_zero]
    constructor
    · rintro (h | h)
      · left; linarith
      · right; linarith
    · rintro (h | h)
      · left; linarith
      · right; linarith

/-- Naloga 1, korak 1: a⃗ = (n, 2, −1) in b⃗ = (n, n, 8) pri nobenem n nista ničelna, zato sta pravokotna (kot π/2) natanko tedaj, ko je a⃗·b⃗ = 0.
trditev: MAT-SS-3/skalarni-produkt#naloga1-pogoj
besedilo: »Vektorja nista ničelna (druga komponenta $\vec a$ je $2$, tretja komponenta $\vec b$ je $8$), zato sta pravokotna natanko tedaj, ko je $\vec a \cdot \vec b = 0$.« -/
theorem naloga1_pogoj (n : ℝ) : (!₂[n, 2, -1] : R3) ≠ 0 ∧ (!₂[n, n, 8] : R3) ≠ 0 ∧
    (angle (!₂[n, 2, -1] : R3) !₂[n, n, 8] = π / 2 ↔ inner ℝ (!₂[n, 2, -1] : R3) !₂[n, n, 8] = 0) :=
  ⟨(naloga1 n).1, (naloga1 n).2.1, (predznak _ _).1.symm⟩

/-- Naloga 1, korak 2: a⃗·b⃗ = n·n + 2·n + (−1)·8, zato je a⃗·b⃗ = 0 natanko tedaj, ko je n² + 2n − 8 = 0.
trditev: MAT-SS-3/skalarni-produkt#naloga1-enacba
besedilo: »Po komponentah: $n \cdot n + 2 \cdot n + (-1) \cdot 8 = 0$, torej $n^2 + 2n - 8 = 0$.« -/
theorem naloga1_enacba (n : ℝ) : inner ℝ (!₂[n, 2, -1] : R3) !₂[n, n, 8] = n * n + 2 * n + (-1) * 8 ∧
    (n * n + 2 * n + (-1) * 8 = 0 ↔ n ^ 2 + 2 * n - 8 = 0) :=
  ⟨skalarni3 _ _ _ _ _ _, by rw [show n * n + 2 * n + (-1) * 8 = n ^ 2 + 2 * n - 8 by ring]⟩

/-- Naloga 1, korak 3: n² + 2n − 8 = (n + 4)(n − 2), rešitvi enačbe sta natanko n = −4 in n = 2.
trditev: MAT-SS-3/skalarni-produkt#naloga1-razcep
besedilo: »Razcep: $(n + 4)(n - 2) = 0$, zato je $n = -4$ ali $n = 2$.« -/
theorem naloga1_razcep (n : ℝ) : n ^ 2 + 2 * n - 8 = (n + 4) * (n - 2) ∧ (n ^ 2 + 2 * n - 8 = 0 ↔ n = -4 ∨ n = 2) := by
  have h : n ^ 2 + 2 * n - 8 = (n + 4) * (n - 2) := by ring
  refine ⟨h, ?_⟩
  rw [h, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Naloga 1, korak 4 (preizkus): pri n = 2 je a⃗·b⃗ = (2, 2, −1)·(2, 2, 8) = 4 + 4 − 8 = 0, pri n = −4 je (−4, 2, −1)·(−4, −4, 8) = 16 − 8 − 8 = 0.
trditev: MAT-SS-3/skalarni-produkt#naloga1-preizkus
besedilo: »Preizkus: pri $n = 2$ je $\vec a \cdot \vec b = 4 + 4 - 8 = 0$, pri $n = -4$ je $16 - 8 - 8 = 0$.« -/
theorem naloga1_preizkus : inner ℝ (!₂[2, 2, -1] : R3) !₂[2, 2, 8] = 4 + 4 - 8 ∧ (4:ℝ) + 4 - 8 = 0 ∧
    inner ℝ (!₂[-4, 2, -1] : R3) !₂[-4, -4, 8] = 16 - 8 - 8 ∧ (16:ℝ) - 8 - 8 = 0 := by
  refine ⟨?_, by norm_num, ?_, by norm_num⟩ <;> rw [skalarni3] <;> norm_num

/-- Naloga 1, odgovor: množica vseh n, pri katerih sta vektorja pravokotna, je {2, −4}.
trditev: MAT-SS-3/skalarni-produkt#naloga1-odgovor
besedilo: »Odgovor: vektorja sta pravokotna za $n = 2$ in za $n = -4$.« -/
theorem naloga1_odgovor : {n : ℝ | angle (!₂[n, 2, -1] : R3) !₂[n, n, 8] = π / 2} = {2, -4} :=
  Set.ext fun n => (naloga1 n).2.2.2.2.1.trans or_comm

/-- Naloga 2 a): AB⃗ = (3 − 1, 0 + 1, 4 − 2) = (2, 1, 2), AC⃗ = (2 − 1, 3 + 1, 1 − 2) = (1, 4, −1),
AB⃗·AC⃗ = 2 + 4 − 2 = 4, |AB⃗| = √9 = 3, |AC⃗| = √18 = 3√2, cos α = 4/(3·3√2) = 4/(9√2) ≈ 0,314270.
trditev: MAT-SS-3/skalarni-produkt#naloga2a
besedilo: »Oba vektorja izhajata iz vrha kota $A$: $\overrightarrow{AB} = (3 - 1,\ 0 + 1,\ 4 - 2) = (2, 1, 2)$ in $\overrightarrow{AC} = (2 - 1,\ 3 + 1,\ 1 - 2) = (1, 4, -1)$. 2. a) Skalarni produkt: $\overrightarrow{AB} \cdot \overrightarrow{AC} = 2 \cdot 1 + 1 \cdot 4 + 2 \cdot (-1) = 4$. Dolžini: $|\overrightarrow{AB}| = \sqrt{4 + 1 + 4} = 3$ in $|\overrightarrow{AC}| = \sqrt{1 + 16 + 1} = \sqrt{18} = 3\sqrt{2}$. 3. a) $\cos\alpha = \dfrac{4}{3 \cdot 3\sqrt{2}} = \dfrac{4}{9\sqrt{2}} \approx 0{,}314270$« -/
theorem naloga2a : (!₂[3, 0, 4] : R3) - !₂[1, -1, 2] = !₂[2, 1, 2] ∧ (!₂[2, 3, 1] : R3) - !₂[1, -1, 2] = !₂[1, 4, -1] ∧
    inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] = 4 ∧ ‖(!₂[2, 1, 2] : R3)‖ = 3 ∧ ‖(!₂[1, 4, -1] : R3)‖ = √18 ∧ √(18:ℝ) = 3 * √2 ∧
    Real.cos (angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1]) = 4 / (3 * (3 * √2)) ∧ (4:ℝ) / (3 * (3 * √2)) = 4 / (9 * √2) ∧
    |4 / (9 * √2) - 0.314270| < 0.0000005 := by
  have h18 : √(18:ℝ) = 3 * √2 := by
    rw [show (18:ℝ) = 3 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have n1 : ‖(!₂[2, 1, 2] : R3)‖ = 3 := by rw [dolzina3]; exact koren_kvadrata (by norm_num) (by norm_num)
  have n2 : ‖(!₂[1, 4, -1] : R3)‖ = √18 := by rw [dolzina3]; norm_num
  have a : (1.41421356:ℝ) < √2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √2 < (1.41421357:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by rw [razlika3]; norm_num, by rw [razlika3]; norm_num, by rw [skalarni3]; norm_num, n1, n2, h18,
    by rw [cos_angle, n1, n2, h18, skalarni3]; norm_num, by ring_nf, ?_⟩
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by positivity)]; nlinarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by positivity)]; nlinarith

/-- Naloga 2 b): dolžina projekcije AC⃗ na AB⃗ je |AC⃗|cos α = AB⃗·AC⃗/|AB⃗| = 4/3; projekcija je
(4/3)·(1/3)(2, 1, 2) = (4/9)(2, 1, 2) = (8/9, 4/9, 8/9) (= (AB⃗·AC⃗/|AB⃗|²)·AB⃗).
trditev: MAT-SS-3/skalarni-produkt#naloga2b
besedilo: »Dolžina projekcije je $|\overrightarrow{AC}|\cos\alpha = \dfrac{\overrightarrow{AB} \cdot \overrightarrow{AC}}{|\overrightarrow{AB}|} = \dfrac{4}{3}$. 5. b) Skalarni produkt je pozitiven, zato projekcija kaže v smer $\overrightarrow{AB}$. Enotski vektor v tej smeri je $\frac{1}{3}(2, 1, 2)$, projekcija pa $\frac{4}{3} \cdot \frac{1}{3}(2, 1, 2) = \frac{4}{9}(2, 1, 2) = \left(\frac{8}{9}, \frac{4}{9}, \frac{8}{9}\right)$.« -/
theorem naloga2b : ‖(!₂[1, 4, -1] : R3)‖ * Real.cos (angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1]) = 4 / 3 ∧
    (4 / 3 * (1 / 3) : ℝ) • (!₂[2, 1, 2] : R3) = (4 / 9 : ℝ) • !₂[2, 1, 2] ∧ (4 / 9 : ℝ) • (!₂[2, 1, 2] : R3) = !₂[8 / 9, 4 / 9, 8 / 9] ∧
    (inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] / ‖(!₂[2, 1, 2] : R3)‖ ^ 2) • (!₂[2, 1, 2] : R3) =
    !₂[8 / 9, 4 / 9, 8 / 9] ∧ 4 / 3 * (1 / 3) * (2:ℝ) = 8 / 9 := by
  have n1 : ‖(!₂[2, 1, 2] : R3)‖ = 3 := by rw [dolzina3]; exact koren_kvadrata (by norm_num) (by norm_num)
  have hi : inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] = 4 := by rw [skalarni3]; norm_num
  have hne : (!₂[2, 1, 2] : R3) ≠ 0 := fun h => by
    have := congrArg (fun v : R3 => v 0) h; simp at this
  refine ⟨by rw [(projekcija _ _ hne).2.1, hi, n1], by norm_num, by rw [produkt3]; norm_num, by rw [hi, n1, produkt3]; norm_num, by norm_num⟩

/-- Naloga 2 c): v_c² = 18 − 16/9 = 146/9 (višina je razdalja C do premice AB: |AC⃗ − projekcija|² = 146/9),
v_c = √146/3 ≈ 4,03; S = |AB⃗|·v_c/2 = √146/2 ≈ 6,04 = (1/2)|AB⃗||AC⃗| sin α.
trditev: MAT-SS-3/skalarni-produkt#naloga2c
besedilo: »Zato je $v_c^2 = 18 - \frac{16}{9} = \frac{146}{9}$ in $v_c = \frac{\sqrt{146}}{3} \approx 4{,}0277$, torej $v_c \approx 4{,}03$. 7. c) Ploščina: $S = \dfrac{|\overrightarrow{AB}| \cdot v_c}{2} = \dfrac{\sqrt{146}}{2} \approx 6{,}0415$, torej $S \approx 6{,}04$. Enako dobimo iz $S = \frac{1}{2}\,|\overrightarrow{AB}|\,|\overrightarrow{AC}| \sin\alpha$.« -/
theorem naloga2c : (18:ℝ) - 16 / 9 = 146 / 9 ∧ ‖(!₂[1, 4, -1] : R3) - !₂[8 / 9, 4 / 9, 8 / 9]‖ ^ 2 = 146 / 9 ∧ √((146:ℝ) / 9) = √146 / 3 ∧
    |√146 / 3 - 4.03| < 0.005 ∧ 3 * (√146 / 3) / 2 = √146 / 2 ∧ |√146 / 2 - 6.04| < 0.005 ∧
    1 / 2 * 3 * √18 * Real.sin (angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1]) = √146 / 2 := by
  have a : (12.083:ℝ) < √146 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √146 < (12.0831:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h9 : √(146 / 9 : ℝ) = √146 / 3 := by
    rw [Real.sqrt_div' _ (by norm_num), show (9:ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by norm_num, ?_, h9, by rw [abs_lt]; constructor <;> linarith, by ring, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  · rw [razlika3, dolzina3, Real.sq_sqrt (by positivity)]; norm_num
  · have n1 : ‖(!₂[2, 1, 2] : R3)‖ = 3 := by rw [dolzina3]; exact koren_kvadrata (by norm_num) (by norm_num)
    have n2 : ‖(!₂[1, 4, -1] : R3)‖ = √18 := by rw [dolzina3]; norm_num
    have h18 : √(18:ℝ) ^ 2 = 18 := Real.sq_sqrt (by norm_num)
    have hs : 0 < √(18:ℝ) := by positivity
    unfold angle; rw [Real.sin_arccos, n1, n2, skalarni3]
    have : (1:ℝ) - ((2 * 1 + 1 * 4 + 2 * -1) / (3 * √18)) ^ 2 = 146 / 162 := by
      rw [div_pow, mul_pow, h18]; norm_num
    rw [this, show (146:ℝ) / 162 = 146 / 18 ^ 2 * 2 by norm_num]
    rw [Real.sqrt_mul (by norm_num), Real.sqrt_div' _ (by norm_num), Real.sqrt_sq (by norm_num)]
    have h182 : √(18:ℝ) = 3 * √2 := by
      rw [show (18:ℝ) = 3 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
    rw [h182]; have s2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    field_simp
    nlinarith [s2]

/-- Ustno vprašanje 3 in Preveri se 1: (1, 2, 2)·(2, 1, −2) = 2 + 2 − 4 = 0, vektorja sta neničelna in kot je
π/2; enako za neničelno smer letenja in vetra s produktom 0.
trditev: MAT-SS-3/skalarni-produkt#ustno3
besedilo: »Njun skalarni produkt po komponentah je $1 \cdot 2 + 2 \cdot 1 + 2 \cdot (-2) = 0$. Ker sta vektorja neničelna, iz $|\vec a|\,|\vec b|\cos\varphi = 0$ sledi $\cos\varphi = 0$ in zato $\varphi = 90^\circ$.« -/
theorem ustno3 : inner ℝ (!₂[1, 2, 2] : R3) !₂[2, 1, -2] = 1 * 2 + 2 * 1 + 2 * (-2) ∧ (1:ℝ) * 2 + 2 * 1 + 2 * (-2) = 0 ∧
    (!₂[1, 2, 2] : R3) ≠ 0 ∧ (!₂[2, 1, -2] : R3) ≠ 0 ∧ angle (!₂[1, 2, 2] : R3) !₂[2, 1, -2] = π / 2 := by
  refine ⟨skalarni3 _ _ _ _ _ _, by norm_num, fun h => ?_, fun h => ?_, (predznak _ _).1.1 (by rw [skalarni3]; norm_num)⟩
  · have := congrArg (fun v : R3 => v 0) h; simp at this
  · have := congrArg (fun v : R3 => v 0) h; simp at this

/-- Naloga 2 a), korak 1: AB⃗ = B − A = (3 − 1, 0 + 1, 4 − 2) = (2, 1, 2), AC⃗ = C − A = (2 − 1, 3 + 1, 1 − 2) = (1, 4, −1); kot
trikotnika pri A je kot med njima.
trditev: MAT-SS-3/skalarni-produkt#naloga2a-vektorja
besedilo: »a) Oba vektorja izhajata iz vrha kota $A$: $\overrightarrow{AB} = (3 - 1,\ 0 + 1,\ 4 - 2) = (2, 1, 2)$ in $\overrightarrow{AC} = (2 - 1,\ 3 + 1,\ 1 - 2) = (1, 4, -1)$.« -/
theorem naloga2a_vektorja : (!₂[3, 0, 4] : R3) - !₂[1, -1, 2] = !₂[3 - 1, 0 + 1, 4 - 2] ∧
    (!₂[3, 0, 4] : R3) - !₂[1, -1, 2] = !₂[2, 1, 2] ∧ (!₂[2, 3, 1] : R3) - !₂[1, -1, 2] = !₂[2 - 1, 3 + 1, 1 - 2] ∧
    (!₂[2, 3, 1] : R3) - !₂[1, -1, 2] = !₂[1, 4, -1] ∧
    EuclideanGeometry.angle (!₂[3, 0, 4] : R3) !₂[1, -1, 2] !₂[2, 3, 1] = angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1] := by
  refine ⟨by rw [razlika3]; norm_num, naloga2a.1, by rw [razlika3]; norm_num, naloga2a.2.1, ?_⟩
  rw [kot_tock, naloga2a.1, naloga2a.2.1]

/-- Naloga 2 a), korak 2: AB⃗·AC⃗ = 2·1 + 1·4 + 2·(−1) = 4, |AB⃗| = √(4 + 1 + 4) = 3, |AC⃗| = √(1 + 16 + 1) = √18 = 3√2.
trditev: MAT-SS-3/skalarni-produkt#naloga2a-produkt
besedilo: »a) Skalarni produkt: $\overrightarrow{AB} \cdot \overrightarrow{AC} = 2 \cdot 1 + 1 \cdot 4 + 2 \cdot (-1) = 4$. Dolžini: $|\overrightarrow{AB}| = \sqrt{4 + 1 + 4} = 3$ in $|\overrightarrow{AC}| = \sqrt{1 + 16 + 1} = \sqrt{18} = 3\sqrt{2}$.« -/
theorem naloga2a_produkt : inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] = 2 * 1 + 1 * 4 + 2 * (-1) ∧
    inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] = 4 ∧ ‖(!₂[2, 1, 2] : R3)‖ = √(4 + 1 + 4) ∧ ‖(!₂[2, 1, 2] : R3)‖ = 3 ∧
    ‖(!₂[1, 4, -1] : R3)‖ = √(1 + 16 + 1) ∧ ‖(!₂[1, 4, -1] : R3)‖ = √18 ∧ ‖(!₂[1, 4, -1] : R3)‖ = 3 * √2 := by
  obtain ⟨-, -, h1, h2, h3, h4, -⟩ := naloga2a
  exact ⟨skalarni3 _ _ _ _ _ _, h1, by rw [dolzina3]; norm_num, h2, by rw [dolzina3]; norm_num, h3, h3.trans h4⟩

/-- Naloga 2 b), dolžina: |AC⃗|cos α = AB⃗·AC⃗/|AB⃗| = 4/3 in to je dolžina projekcije AC⃗ na AB⃗.
trditev: MAT-SS-3/skalarni-produkt#naloga2b-dolzina
besedilo: »b) Dolžina projekcije je $|\overrightarrow{AC}|\cos\alpha = \dfrac{\overrightarrow{AB} \cdot \overrightarrow{AC}}{|\overrightarrow{AB}|} = \dfrac{4}{3}$.« -/
theorem naloga2b_dolzina : ‖(!₂[1, 4, -1] : R3)‖ * Real.cos (angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1]) =
    inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] / ‖(!₂[2, 1, 2] : R3)‖ ∧ inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] / ‖(!₂[2, 1, 2] : R3)‖ = 4 / 3 ∧
    ‖(Submodule.span ℝ {(!₂[2, 1, 2] : R3)}).starProjection !₂[1, 4, -1]‖ = 4 / 3 := by
  have h := projekcija (!₂[2, 1, 2] : R3) !₂[1, 4, -1] (nen3 (Or.inl (by norm_num)))
  obtain ⟨-, k, -, l, -⟩ := naloga2a_produkt; refine ⟨h.2.1, by rw [k, l], by rw [projekcija_obrazec, h.2.2.2, k, l]; norm_num⟩

/-- Naloga 2 b), vektor: AB⃗·AC⃗ > 0, zato projekcija kaže v smer AB⃗; enotski vektor te smeri je (1/3)(2, 1, 2), projekcija pa
(4/3)·(1/3)(2, 1, 2) = (4/9)(2, 1, 2) = (8/9, 4/9, 8/9).
trditev: MAT-SS-3/skalarni-produkt#naloga2b-vektor
besedilo: »b) Skalarni produkt je pozitiven, zato projekcija kaže v smer $\overrightarrow{AB}$. Enotski vektor v tej smeri je $\frac{1}{3}(2, 1, 2)$, projekcija pa $\frac{4}{3} \cdot \frac{1}{3}(2, 1, 2) = \frac{4}{9}(2, 1, 2) = \left(\frac{8}{9}, \frac{4}{9}, \frac{8}{9}\right)$.« -/
theorem naloga2b_vektor : 0 < inner ℝ (!₂[2, 1, 2] : R3) !₂[1, 4, -1] ∧
    SameRay ℝ (!₂[2, 1, 2] : R3) ((Submodule.span ℝ {(!₂[2, 1, 2] : R3)}).starProjection !₂[1, 4, -1]) ∧ ‖(1 / 3 : ℝ) • (!₂[2, 1, 2] : R3)‖ = 1 ∧
    (Submodule.span ℝ {(!₂[2, 1, 2] : R3)}).starProjection !₂[1, 4, -1] = (4 / 3 : ℝ) • ((1 / 3 : ℝ) • !₂[2, 1, 2]) ∧
    (4 / 3 : ℝ) • ((1 / 3 : ℝ) • (!₂[2, 1, 2] : R3)) = (4 / 9 : ℝ) • !₂[2, 1, 2] ∧ (4 / 9 : ℝ) • (!₂[2, 1, 2] : R3) = !₂[8 / 9, 4 / 9, 8 / 9] := by
  obtain ⟨-, k, -, l, -⟩ := naloga2a_produkt
  have p : (Submodule.span ℝ {(!₂[2, 1, 2] : R3)}).starProjection !₂[1, 4, -1] = (4 / 9 : ℝ) • !₂[2, 1, 2] := by
    rw [projekcija_obrazec, k, l]; norm_num
  refine ⟨by rw [k]; norm_num, by rw [p]; exact SameRay.sameRay_nonneg_smul_right _ (by norm_num),
    by rw [norm_smul, l]; norm_num, by rw [p, smul_smul]; norm_num, by rw [smul_smul]; norm_num, naloga2b.2.2.1⟩

/-- Naloga 2 c), višina: projekcija P⃗ = (8/9, 4/9, 8/9) dolžine 4/3 in višina AC⃗ − P⃗ sta pravokotni kateti, AC⃗ je hipotenuza √18;
v_c² = 18 − 16/9 = 146/9, v_c = √146/3 ≈ 4,0277 ≈ 4,03. Do nobene točke premice AB ni bliže kot v_c.
trditev: MAT-SS-3/skalarni-produkt#naloga2c-visina
besedilo: »c) Višina $v_c$ na stranico $AB$, projekcija dolžine $\frac{4}{3}$ in stranica $AC$ tvorijo pravokotni trikotnik s hipotenuzo $|\overrightarrow{AC}| = \sqrt{18}$. Zato je $v_c^2 = 18 - \frac{16}{9} = \frac{146}{9}$ in $v_c = \frac{\sqrt{146}}{3} \approx 4{,}0277$, torej $v_c \approx 4{,}03$.« -/
theorem naloga2c_visina : inner ℝ (!₂[8 / 9, 4 / 9, 8 / 9] : R3) (!₂[1, 4, -1] - !₂[8 / 9, 4 / 9, 8 / 9]) = 0 ∧
    ‖(!₂[8 / 9, 4 / 9, 8 / 9] : R3)‖ = 4 / 3 ∧ ‖(!₂[1, 4, -1] : R3)‖ = √18 ∧
    ‖(!₂[1, 4, -1] : R3) - !₂[8 / 9, 4 / 9, 8 / 9]‖ ^ 2 = 18 - 16 / 9 ∧ (18:ℝ) - 16 / 9 = 146 / 9 ∧
    ‖(!₂[1, 4, -1] : R3) - !₂[8 / 9, 4 / 9, 8 / 9]‖ = √146 / 3 ∧ |√146 / 3 - 4.0277| < 0.00005 ∧ |√146 / 3 - 4.03| < 0.005 ∧
    ∀ t : ℝ, √146 / 3 ≤ ‖(!₂[1, 4, -1] : R3) - t • !₂[2, 1, 2]‖ := by
  obtain ⟨h1, h2, h3, h4, -⟩ := naloga2c
  have hv : ‖(!₂[1, 4, -1] : R3) - !₂[8 / 9, 4 / 9, 8 / 9]‖ = √146 / 3 := by
    rw [← h3, ← h2, Real.sqrt_sq (norm_nonneg _)]
  have a := (Real.lt_sqrt (x := 12.08304) (y := 146) (by norm_num)).2 (by norm_num)
  have b := (Real.sqrt_lt' (x := 146) (y := 12.08305) (by norm_num)).2 (by norm_num)
  refine ⟨by rw [razlika3, skalarni3]; norm_num, by rw [dolzina3]; exact koren_kvadrata (by norm_num) (by norm_num),
    naloga2a_produkt.2.2.2.2.2.1, by rw [h2, h1], h1, hv, by rw [abs_lt]; constructor <;> linarith, h4, fun t => ?_⟩
  rw [← h3, produkt3, razlika3, dolzina3]; exact Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (9 * t - 4)])

/-- Naloga 2 c), ploščina (pol zmnožka stranice in višine): S = |AB⃗|·v_c/2 = √146/2 ≈ 6,0415 ≈ 6,04; enako da S = (1/2)|AB⃗||AC⃗| sin α.
trditev: MAT-SS-3/skalarni-produkt#naloga2c-ploscina
besedilo: »c) Ploščina: $S = \dfrac{|\overrightarrow{AB}| \cdot v_c}{2} = \dfrac{\sqrt{146}}{2} \approx 6{,}0415$, torej $S \approx 6{,}04$. Enako dobimo iz $S = \frac{1}{2}\,|\overrightarrow{AB}|\,|\overrightarrow{AC}| \sin\alpha$.« -/
theorem naloga2c_ploscina : ‖(!₂[2, 1, 2] : R3)‖ * ‖(!₂[1, 4, -1] : R3) - !₂[8 / 9, 4 / 9, 8 / 9]‖ / 2 = √146 / 2 ∧
    |√146 / 2 - 6.0415| < 0.00005 ∧ |√146 / 2 - 6.04| < 0.005 ∧
    1 / 2 * ‖(!₂[2, 1, 2] : R3)‖ * ‖(!₂[1, 4, -1] : R3)‖ * Real.sin (angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1]) = √146 / 2 := by
  obtain ⟨-, -, -, h4, -, h6, -⟩ := naloga2a_produkt; obtain ⟨-, -, -, -, -, k6, k7⟩ := naloga2c
  have a := (Real.lt_sqrt (x := 12.08304) (y := 146) (by norm_num)).2 (by norm_num)
  have b := (Real.sqrt_lt' (x := 146) (y := 12.08305) (by norm_num)).2 (by norm_num)
  exact ⟨by rw [h4, naloga2c_visina.2.2.2.2.2.1]; ring, by rw [abs_lt]; constructor <;> linarith, k6, by rw [h4, h6]; exact k7⟩

/-! ## Preveri se -/

/-- Preveri se 1: smer letenja s⃗ in veter v⃗ (|v⃗| = 40) nista ničelna; produkt 0 pomeni cos φ = 0, torej φ = 90°.
trditev: MAT-SS-3/skalarni-produkt#kviz1
besedilo: »Oba vektorja nista ničelna, zato produkt $0$ pomeni $\cos\varphi = 0$, torej $\varphi = 90^\circ$.« -/
theorem kviz1 (s v : V) (hs : s ≠ 0) (hv : ‖v‖ = 40) :
    v ≠ 0 ∧ (inner ℝ s v = 0 ↔ Real.cos (angle s v) = 0) ∧ (inner ℝ s v = 0 ↔ angle s v * 180 / π = 90) := by
  have h0 : v ≠ 0 := norm_pos_iff.1 (by rw [hv]; norm_num)
  obtain ⟨h1, h2, -, h4⟩ := pravokotna_nenicelna s v hs h0; refine ⟨h0, h1.trans h2, h4.trans ?_⟩
  have := Real.pi_pos; rw [div_eq_iff this.ne']; constructor <;> intro h <;> linarith
example := kviz1 (!₂[1, 0] : R2) (!₂[0, 40]) (nen2 (Or.inl (by norm_num))) (by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num))

/-- Preveri se 2: pri enakih dolžinah L > 0 je L²cos 20° > L²cos 90° = 0 > L²cos 135°; cos 20° ≈ 0,94, cos 135° = −√2/2 ≈ −0,71.
trditev: MAT-SS-3/skalarni-produkt#kviz2
besedilo: »Pri enakih dolžinah odloča $\cos\varphi$: $\cos 20^\circ \approx 0{,}94$, $\cos 90^\circ = 0$, $\cos 135^\circ \approx -0{,}71$.« -/
theorem kviz2 (L : ℝ) (hL : 0 < L) : L * L * Real.cos (π / 2) < L * L * Real.cos (π / 9) ∧ L * L * Real.cos (3 * π / 4) < L * L * Real.cos (π / 2) ∧
    |Real.cos (π / 9) - 0.94| < 0.005 ∧ Real.cos (3 * π / 4) = -(√2 / 2) ∧ |-(√2 / 2) - (-0.71)| < 0.005 := by
  have h135 : Real.cos (3 * π / 4) = -(√2 / 2) := by
    rw [show 3 * π / 4 = π - π / 4 by ring, Real.cos_pi_sub, Real.cos_pi_div_four]
  have h2a : (1.414:ℝ) < √2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h2b : √2 < (1.415:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have hp1 := Real.pi_gt_d6; have hp2 := Real.pi_lt_d6; have hx : |π / 9| ≤ 1 := by rw [abs_of_pos (by positivity)]; linarith
  have hb := Real.cos_bound hx; have hc20 : 0 < Real.cos (π / 9) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hLL : 0 < L * L := mul_pos hL hL
  refine ⟨?_, ?_, ?_, h135, by rw [abs_lt]; constructor <;> linarith⟩
  · rw [Real.cos_pi_div_two, mul_zero]; positivity
  · rw [Real.cos_pi_div_two, mul_zero, h135]; nlinarith
  · rw [abs_le] at hb; rw [abs_of_pos (by positivity : (0:ℝ) < π / 9)] at hb
    obtain ⟨hb1, hb2⟩ := hb; have e1 : (π / 9) ^ 2 / 2 < 0.0610 := by nlinarith
    have e2 : 0.0608 < (π / 9) ^ 2 / 2 := by nlinarith
    have e3 : (π / 9) ^ 4 * (5 / 96) < 0.001 := by nlinarith
    rw [abs_lt]; constructor <;> nlinarith

example : (0:ℝ) < 1 := one_pos
example :=
  have w : (0:ℝ) < 1 := one_pos
  kviz2 (hL := w)

/-- Preveri se 4: (2, −1, 3)·(1, 4, 2) = 2 − 4 + 6 = 4 (napačno 12 = 2 + 4 + 6, če izpustimo predznak).
trditev: MAT-SS-3/skalarni-produkt#kviz4
besedilo: »$2 \cdot 1 + (-1) \cdot 4 + 3 \cdot 2 = 2 - 4 + 6 = 4$« -/
theorem kviz4 : inner ℝ (!₂[2, -1, 3] : R3) !₂[1, 4, 2] = 2 * 1 + (-1) * 4 + 3 * 2 ∧ (2:ℝ) * 1 + (-1) * 4 + 3 * 2 = 2 - 4 + 6 ∧
    (2:ℝ) - 4 + 6 = 4 ∧ (2:ℝ) + 4 + 6 = 12 := by
  refine ⟨skalarni3 _ _ _ _ _ _, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 5: (2, 2)·(−3, 0) = −6, |a⃗| = 2√2, |b⃗| = 3, cos φ = −6/(6√2) = −√2/2 ≈ −0,707, φ = 3π/4 = 135°.
trditev: MAT-SS-3/skalarni-produkt#kviz5
besedilo: »$\vec a \cdot \vec b = -6$, $|\vec a| = 2\sqrt2$, $|\vec b| = 3$, $\cos\varphi = \dfrac{-6}{6\sqrt2} \approx -0{,}707$, zato $\varphi = 135^\circ$.« -/
theorem kviz5 : inner ℝ (!₂[2, 2] : R2) !₂[-3, 0] = -6 ∧ ‖(!₂[2, 2] : R2)‖ = 2 * √2 ∧ ‖(!₂[-3, 0] : R2)‖ = 3 ∧
    (-6:ℝ) / (2 * √2 * 3) = -(√2 / 2) ∧ |-(√2 / 2) - (-0.707)| < 0.0005 ∧ angle (!₂[2, 2] : R2) !₂[-3, 0] = 3 * π / 4 := by
  have s2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h2a : (1.4141:ℝ) < √2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h2b : √2 < (1.4143:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have n1 : ‖(!₂[2, 2] : R2)‖ = 2 * √2 := by
    rw [dolzina2]; exact koren_kvadrata (by positivity) (by rw [mul_pow, s2]; norm_num)
  have n2 : ‖(!₂[-3, 0] : R2)‖ = 3 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have hc : (-6:ℝ) / (2 * √2 * 3) = -(√2 / 2) := by field_simp; nlinarith [s2]
  refine ⟨by rw [skalarni2]; norm_num, n1, n2, hc, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  unfold angle; rw [n1, n2, skalarni2, show (2:ℝ) * -3 + 2 * 0 = -6 by norm_num, hc]
  rw [show -(√2 / 2) = Real.cos (3 * π / 4) by
    rw [show 3 * π / 4 = π - π / 4 by ring, Real.cos_pi_sub, Real.cos_pi_div_four]]
  exact Real.arccos_cos (by positivity) (by nlinarith [Real.pi_pos])

/-- Preveri se 5, napačen odgovor 45°: brez minusa je 6/(2√2·3) = cos 45°; pravi produkt je −6 < 0, kot je top in ni 45°.
trditev: MAT-SS-3/skalarni-produkt#kviz5-brez-minusa
besedilo: »Tako dobiš, če izpustiš minus v $\vec a \cdot \vec b = -6$. Negativen produkt pomeni top kot.« -/
theorem kviz5_brez_minusa : inner ℝ (!₂[2, 2] : R2) !₂[-3, 0] = -6 ∧ Real.arccos (6 / (‖(!₂[2, 2] : R2)‖ * ‖(!₂[-3, 0] : R2)‖)) = π / 4 ∧
    π / 2 < angle (!₂[2, 2] : R2) !₂[-3, 0] ∧ angle (!₂[2, 2] : R2) !₂[-3, 0] ≠ π / 4 := by
  obtain ⟨h1, h2, h3, h4, -, h6⟩ := kviz5; have hp := Real.pi_pos; refine ⟨h1, ?_, by rw [h6]; linarith, by rw [h6]; intro h; linarith⟩
  rw [h2, h3, show (6:ℝ) / (2 * √2 * 3) = Real.cos (π / 4) by
    rw [Real.cos_pi_div_four, ← neg_neg (√2 / 2), ← h4]; ring]
  exact Real.arccos_cos (by positivity) (by linarith)

/-- Preveri se 6: b⃗ = (7, 1) na a⃗ = (3, 4): a⃗·b⃗ = 21 + 4 = 25, |a⃗| = 5, dolžina projekcije 25/5 = 5, projekcija
(25/25)a⃗ = (3, 4); napačni 25 (produkt), 1 (koeficient), |b⃗| = √50 ≈ 7,07.
trditev: MAT-SS-3/skalarni-produkt#kviz6
besedilo: »$\vec a \cdot \vec b = 21 + 4 = 25$ in $|\vec a| = 5$, zato je dolžina projekcije $\frac{25}{5} = 5$. Projekcija je $\frac{25}{25}\vec a = (3, 4)$.« -/
theorem kviz6 : inner ℝ (!₂[3, 4] : R2) !₂[7, 1] = 25 ∧ ‖(!₂[3, 4] : R2)‖ = 5 ∧
    ‖(inner ℝ (!₂[3, 4] : R2) !₂[7, 1] / ‖(!₂[3, 4] : R2)‖ ^ 2) • (!₂[3, 4] : R2)‖ = 5 ∧
    (25 / 25 : ℝ) • (!₂[3, 4] : R2) = !₂[3, 4] ∧ |‖(!₂[7, 1] : R2)‖ - 7.07| < 0.005 := by
  have hi : inner ℝ (!₂[3, 4] : R2) !₂[7, 1] = 25 := by rw [skalarni2]; norm_num
  have n : ‖(!₂[3, 4] : R2)‖ = 5 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have hne : (!₂[3, 4] : R2) ≠ 0 := fun h => by have := congrArg (fun v : R2 => v 0) h; simp at this
  refine ⟨hi, n, by rw [(projekcija _ _ hne).2.2.2, hi, n]; norm_num, by norm_num, ?_⟩
  rw [dolzina2]; have a : (7.07:ℝ) < √(7 ^ 2 + 1 ^ 2) := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √((7:ℝ) ^ 2 + 1 ^ 2) < 7.075 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Preveri se 6, napačen odgovor 25: to je a⃗·b⃗; dolžina projekcije je a⃗·b⃗/|a⃗| = 25/5 = 5, ne 25.
trditev: MAT-SS-3/skalarni-produkt#kviz6-produkt
besedilo: »To je skalarni produkt $\vec a \cdot \vec b$. Dolžino projekcije dobiš, ko ga deliš z $|\vec a| = 5$.« -/
theorem kviz6_produkt : inner ℝ (!₂[3, 4] : R2) !₂[7, 1] = 25 ∧ ‖(!₂[3, 4] : R2)‖ = 5 ∧
    ‖(Submodule.span ℝ {(!₂[3, 4] : R2)}).starProjection !₂[7, 1]‖ = inner ℝ (!₂[3, 4] : R2) !₂[7, 1] / ‖(!₂[3, 4] : R2)‖ ∧
    ‖(Submodule.span ℝ {(!₂[3, 4] : R2)}).starProjection !₂[7, 1]‖ = 5 ∧ (5:ℝ) ≠ 25 := by
  obtain ⟨h1, h2, h3, -⟩ := kviz6; rw [projekcija_obrazec]; exact ⟨h1, h2, by rw [h3, h1, h2]; norm_num, h3, by norm_num⟩

/-- Preveri se 6, napačen odgovor 1: a⃗·b⃗/|a⃗|² = 25/25 = 1 je koeficient pred a⃗ v projekciji, njena dolžina pa je 5, ne 1.
trditev: MAT-SS-3/skalarni-produkt#kviz6-koeficient
besedilo: »Delil si z $|\vec a|^2 = 25$. Tako dobiš koeficient pred $\vec a$ v vektorju projekcije, ne dolžine.« -/
theorem kviz6_koeficient : ‖(!₂[3, 4] : R2)‖ ^ 2 = 25 ∧ inner ℝ (!₂[3, 4] : R2) !₂[7, 1] / ‖(!₂[3, 4] : R2)‖ ^ 2 = 1 ∧
    (Submodule.span ℝ {(!₂[3, 4] : R2)}).starProjection !₂[7, 1] = (1:ℝ) • !₂[3, 4] ∧
    ‖(Submodule.span ℝ {(!₂[3, 4] : R2)}).starProjection !₂[7, 1]‖ ≠ 1 := by
  obtain ⟨h1, h2, -⟩ := kviz6; have h : inner ℝ (!₂[3, 4] : R2) !₂[7, 1] / ‖(!₂[3, 4] : R2)‖ ^ 2 = 1 := by rw [h1, h2]; norm_num
  exact ⟨by rw [h2]; norm_num, h, by rw [projekcija_obrazec, h], by rw [kviz6_produkt.2.2.2.1]; norm_num⟩

/-- Preveri se 7: AG⃗ = (4, 4, 4), BD⃗ = D − B = (−4, 4, 0), AG⃗·BD⃗ = −16 + 16 + 0 = 0 (pravokotni mimobežnici:
premici AG in BD nimata skupne točke, smerna vektorja sta pravokotna in zato premici nista vzporedni);
napačno 32 = (4, 4, 4)·(4, 4, 0) (B + D namesto D − B).
trditev: MAT-SS-3/skalarni-produkt#kviz7
besedilo: »$\overrightarrow{AG} = (4, 4, 4)$ in $\overrightarrow{BD} = (-4, 4, 0)$, produkt je $-16 + 16 + 0 = 0$. Diagonali sta pravokotni mimobežnici.« -/
theorem kviz7 : (!₂[4, 4, 4] : R3) - !₂[0, 0, 0] = !₂[4, 4, 4] ∧ (!₂[0, 4, 0] : R3) - !₂[4, 0, 0] = !₂[-4, 4, 0] ∧
    inner ℝ (!₂[4, 4, 4] : R3) !₂[-4, 4, 0] = 0 ∧ inner ℝ (!₂[4, 4, 4] : R3) !₂[4, 4, 0] = 32 ∧
    (∀ s t : ℝ, s • (!₂[4, 4, 4] : R3) ≠ !₂[4, 0, 0] + t • !₂[-4, 4, 0]) := by
  refine ⟨by rw [razlika3]; norm_num, by rw [razlika3]; norm_num, by rw [skalarni3]; norm_num, by rw [skalarni3]; norm_num,
    fun s t h => ?_⟩
  have h0 := congrArg (fun v : R3 => v 0) h; have h1 := congrArg (fun v : R3 => v 1) h; have h2 := congrArg (fun v : R3 => v 2) h
  simp at h0 h1 h2; linarith

/-- Preveri se 7, napačen odgovor 32: B + D = (4, 4, 0) da (4, 4, 4)·(4, 4, 0) = 32; vektor od B do D je D − B = (−4, 4, 0), produkt pa 0, ne 32.
trditev: MAT-SS-3/skalarni-produkt#kviz7-vsota
besedilo: »Za $\overrightarrow{BD}$ si seštel koordinate točk. Vektor od $B$ do $D$ je $D - B = (-4, 4, 0)$.« -/
theorem kviz7_vsota : (!₂[4, 0, 0] : R3) + !₂[0, 4, 0] = !₂[4, 4, 0] ∧ inner ℝ (!₂[4, 4, 4] : R3) !₂[4, 4, 0] = 32 ∧
    (!₂[0, 4, 0] : R3) - !₂[4, 0, 0] = !₂[-4, 4, 0] ∧ inner ℝ (!₂[4, 4, 4] : R3) !₂[-4, 4, 0] = 0 ∧ (0:ℝ) ≠ 32 :=
  ⟨by ext i; fin_cases i <;> simp, kviz7.2.2.2.1, kviz7.2.1, kviz7.2.2.1, by norm_num⟩

/-- Blok RACUN: √(3² + 5² − 2·3·5·cos 120°) = 7, n² + 2n − 8 = 0 ↔ n ∈ {−4, 2}, 4·(1 − 2) + 2·(3 − 1) = 0,
(3·7 + 4·1)/√(3² + 4²) = 5, 10/20·4 = 2, 10/20·2 = 1, 350/25 = 14, 14·4 = 56, 14·3 = 42, √((20 − 56)² + (90 − 42)²) = 60.
trditev: MAT-SS-3/skalarni-produkt#racun
besedilo: »Projekcija: $\vec F_a = \frac{350}{25}\,(4, 3) = 14 \cdot (4, 3) = (56, 42)\,\mathrm{N}$. Njena dolžina je $\frac{350}{5} = 70\,\mathrm{N}$.« -/
theorem racun : √((3:ℝ) ^ 2 + 5 ^ 2 - 2 * 3 * 5 * Real.cos (2 * π / 3)) = 7 ∧
    (∀ n : ℝ, n ^ 2 + 2 * n - 8 = 0 ↔ n = -4 ∨ n = 2) ∧ 4 * ((1:ℝ) - 2) + 2 * (3 - 1) = 0 ∧
    (3 * 7 + 4 * 1) / √((3:ℝ) ^ 2 + 4 ^ 2) = 5 ∧ (10:ℝ) / 20 * 4 = 2 ∧ (10:ℝ) / 20 * 2 = 1 ∧
    (350:ℝ) / 25 = 14 ∧ (14:ℝ) * 4 = 56 ∧ (14:ℝ) * 3 = 42 ∧ √(((20:ℝ) - 56) ^ 2 + (90 - 42) ^ 2) = 60 := by
  have h120 : Real.cos (2 * π / 3) = -1 / 2 := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num
  refine ⟨by rw [h120]; exact koren_kvadrata (by norm_num) (by norm_num), fun n => ?_, by norm_num,
    by rw [koren_kvadrata (x := 5) (by norm_num) (by norm_num)]; norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, koren_kvadrata (by norm_num) (by norm_num)⟩
  rw [show n ^ 2 + 2 * n - 8 = (n + 4) * (n - 2) by ring, mul_eq_zero]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; linarith
    · right; linarith

/-! ## Koti v stopinjah (ocene) -/

/-- Pomožno: če je cos θ₂ < c < cos θ₁ za 0 ≤ θ₁ ≤ θ₂ ≤ π, je θ₁ < arccos c < θ₂ (kosinus na [0, π] pada).
pomozno -/
theorem kot_med {c θ₁ θ₂ : ℝ} (h1 : 0 ≤ θ₁) (h12 : θ₁ ≤ θ₂) (h2 : θ₂ ≤ π) (hc1 : c < Real.cos θ₁)
    (hc2 : Real.cos θ₂ < c) : θ₁ < Real.arccos c ∧ Real.arccos c < θ₂ := by
  have hm : -1 ≤ Real.cos θ₂ := Real.neg_one_le_cos θ₂
  constructor
  · have := Real.arccos_lt_arccos (by linarith) hc1 (Real.cos_le_one θ₁)
    rwa [Real.arccos_cos h1 (by linarith)] at this
  · have := Real.arccos_lt_arccos hm hc2 (by linarith [Real.cos_le_one θ₁])
    rwa [Real.arccos_cos (by linarith) h2] at this

example : (0:ℝ) ≤ π / 3 ∧ π / 3 ≤ 2 * π / 3 ∧ 2 * π / 3 ≤ π ∧ (0:ℝ) < Real.cos (π / 3) ∧
    Real.cos (2 * π / 3) < 0 := by
  have hp := Real.pi_pos; refine ⟨by positivity, by linarith, by linarith, by rw [Real.cos_pi_div_three]; norm_num, ?_⟩
  rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num

/-- Primer 2, korak 4: φ = arccos(−33/65) ≈ 120,5° (natančneje 120,45° < φ < 120,55°).
trditev: MAT-SS-3/skalarni-produkt#primer2-kot
besedilo: »$\varphi = \arccos(-0{,}508) \approx 120{,}5^\circ$« -/
theorem primer2_kot : |angle (!₂[3, 4] : R2) !₂[5, -12] * 180 / π - 120.5| < 0.05 := by
  have n1 : ‖(!₂[3, 4] : R2)‖ = 5 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have n2 : ‖(!₂[5, -12] : R2)‖ = 13 := by rw [dolzina2]; exact koren_kvadrata (by norm_num) (by norm_num)
  have ha : angle (!₂[3, 4] : R2) !₂[5, -12] = Real.arccos (-33 / 65) := by
    unfold angle; rw [n1, n2, skalarni2]; norm_num
  rw [ha]; have hp1 := Real.pi_gt_d6; have hp2 := Real.pi_lt_d6; have h3a : (1.732:ℝ) < √3 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h3b : √3 < (1.7321:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have hs : Real.sin (2 * π / 3) = √3 / 2 := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.sin_pi_sub, Real.sin_pi_div_three]
  have hc : Real.cos (2 * π / 3) = -1 / 2 := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num
  set d₁ := π / 400 with hd₁
  set d₂ := 11 * π / 3600 with hd₂
  have c1 : -33 / 65 < Real.cos (2 * π / 3 + d₁) := by
    rw [Real.cos_add, hc, hs]; have := Real.sin_le (show 0 ≤ d₁ by positivity)
    have := Real.cos_le_one d₁; have : d₁ < 0.00786 := by rw [hd₁]; linarith
    nlinarith [Real.sin_nonneg_of_nonneg_of_le_pi (show 0 ≤ d₁ by positivity) (by linarith)]
  have c2 : Real.cos (2 * π / 3 + d₂) < -33 / 65 := by
    rw [Real.cos_add, hc, hs]; have := Real.sin_gt_sub_cube (show 0 < d₂ by positivity)
    have := Real.one_sub_sq_div_two_le_cos (x := d₂); have : 0.0095 < d₂ := by rw [hd₂]; linarith
    have : d₂ < 0.0097 := by rw [hd₂]; linarith
    have hsd : 0.009499 < Real.sin d₂ := by nlinarith
    have hcd : 0.99995 < Real.cos d₂ := by nlinarith
    have : 1.732 * 0.009499 < √3 * Real.sin d₂ := mul_lt_mul'' h3a hsd (by norm_num) (by norm_num)
    linarith
  obtain ⟨k1, k2⟩ := kot_med (by positivity) (by linarith) (by linarith) c1 c2
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by positivity)]; nlinarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by positivity)]; nlinarith

/-- Pomožno: oceni 0,30901697 < cos 72° < 0,3090170 in 0,9510565 < sin 72° < 0,9510566 (cos 72° = (√5 − 1)/4).
pomozno -/
theorem ocena72 : 0.30901697 < Real.cos (2 * π / 5) ∧ Real.cos (2 * π / 5) < 0.3090170 ∧
    0.9510565 < Real.sin (2 * π / 5) ∧ Real.sin (2 * π / 5) < 0.9510566 := by
  have h5a : (2.2360679:ℝ) < √5 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h5b : √5 < (2.236068:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have s5 : √5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have hc : Real.cos (2 * π / 5) = (√5 - 1) / 4 := by
    rw [show 2 * π / 5 = 2 * (π / 5) by ring, Real.cos_two_mul, Real.cos_pi_div_five]
    linear_combination (1 / 8) * s5
  have hp : 0 < Real.sin (2 * π / 5) := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
  have hs : Real.sin (2 * π / 5) ^ 2 = (10 + 2 * √5) / 16 := by
    have := Real.sin_sq_add_cos_sq (2 * π / 5); rw [hc] at this; linear_combination this - (1 / 16) * s5
  exact ⟨by rw [hc]; linarith, by rw [hc]; linarith, by nlinarith, by nlinarith⟩

/-- Pomožno: 4/(9√2) < cos(72° − d₁) za d₁ = 0,31675° (1267π/720000).
pomozno -/
theorem ocena_zgoraj : 4 / (9 * √2) < Real.cos (2 * π / 5 - 1267 * π / 720000) := by
  obtain ⟨hca, -, hsa, -⟩ := ocena72; have h2a : (1.41421356:ℝ) < √2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have hqb : 4 / (9 * √2) < 0.31426969 := by rw [div_lt_iff₀ (by positivity)]; linarith
  have g1 : 0.0055283 < 1267 * π / 720000 := by linarith [Real.pi_gt_d6]
  have g2 : 1267 * π / 720000 < 0.0055284 := by linarith [Real.pi_lt_d6]
  rw [Real.cos_sub]
  generalize 1267 * π / 720000 = d at g1 g2 ⊢
  have q1 := Real.sin_gt_sub_cube (show 0 < d by linarith)
  have q2 := Real.one_sub_sq_div_two_le_cos (x := d); have e3 : d ^ 3 ≤ 0.0055284 ^ 3 := pow_le_pow_left₀ (by linarith) g2.le 3
  have e2 : d ^ 2 ≤ 0.0055284 ^ 2 := pow_le_pow_left₀ (by linarith) g2.le 2
  norm_num at e2 e3; have hsd : 0.0055282 < Real.sin d := by linarith
  have hcd : 0.9999847 < Real.cos d := by linarith
  linarith [mul_lt_mul'' hca hcd (by norm_num) (by norm_num), mul_lt_mul'' hsa hsd (by norm_num) (by norm_num)]

/-- Pomožno: cos(72° − d₂) < 4/(9√2) za d₂ = 0,31665° (2111π/1200000).
pomozno -/
theorem ocena_spodaj : Real.cos (2 * π / 5 - 2111 * π / 1200000) < 4 / (9 * √2) := by
  obtain ⟨hca, hcb, hsa, hsb⟩ := ocena72; have h2b : √2 < (1.41421357:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have hqa : 0.3142696 < 4 / (9 * √2) := by rw [lt_div_iff₀ (by positivity)]; linarith
  have g1 : 0.0055265 < 2111 * π / 1200000 := by linarith [Real.pi_gt_d6]
  have g2 : 2111 * π / 1200000 < 0.0055266 := by linarith [Real.pi_lt_d6]
  rw [Real.cos_sub]
  generalize 2111 * π / 1200000 = d at g1 g2 ⊢
  have h0 : 0 ≤ d := by linarith
  have hb := (abs_le.1 (Real.cos_bound (x := d) (by rw [abs_of_nonneg h0]; linarith))).2
  rw [abs_of_nonneg h0] at hb; have e2 : 0.0055265 ^ 2 ≤ d ^ 2 := pow_le_pow_left₀ (by norm_num) g1.le 2
  have e4 : d ^ 4 ≤ 0.0055266 ^ 4 := pow_le_pow_left₀ h0 g2.le 4; norm_num at e2 e4; have hcd : Real.cos d ≤ 0.999985 := by linarith
  have hsd : Real.sin d ≤ 0.0055266 := (Real.sin_le h0).trans g2.le
  linarith [mul_le_mul_of_nonneg_left hcd (by linarith : 0 ≤ Real.cos (2 * π / 5)),
    mul_le_mul_of_nonneg_left hsd (by linarith : 0 ≤ Real.sin (2 * π / 5))]

/-- Pomožno: 71,68325° < arccos(4/(9√2)) < 71,68335°.
pomozno -/
theorem arccos_ocena : |Real.arccos (4 / (9 * √2)) * 180 / π - 71.6833| < 0.00005 := by
  have hp := Real.pi_pos; obtain ⟨k1, k2⟩ := kot_med (by linarith) (by linarith) (by linarith) ocena_zgoraj ocena_spodaj
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; linarith

/-- Naloga 2 a): cos α = 4/(3·3√2) = 4/(9√2) ≈ 0,314270, α ≈ 71,6833° (71,68325° < α < 71,68335°) ≈ 71,68°; ocena s
cos 72° = (√5 − 1)/4 in kotom 72° − α.
trditev: MAT-SS-3/skalarni-produkt#naloga2a-kot
besedilo: »a) $\cos\alpha = \dfrac{4}{3 \cdot 3\sqrt{2}} = \dfrac{4}{9\sqrt{2}} \approx 0{,}314270$, zato je $\alpha = \arccos 0{,}314270 \approx 71{,}6833^\circ \approx 71{,}68^\circ$.« -/
theorem naloga2a_kot : Real.cos (angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1]) = 4 / (9 * √2) ∧
    |4 / (9 * √2) - 0.314270| < 0.0000005 ∧ |angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1] * 180 / π - 71.6833| < 0.00005 ∧
    |angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1] * 180 / π - 71.68| < 0.005 := by
  obtain ⟨-, -, -, -, -, -, q1, q2, q3⟩ := naloga2a; have q := q1.trans q2
  have ha : angle (!₂[2, 1, 2] : R3) !₂[1, 4, -1] = Real.arccos (4 / (9 * √2)) := by
    rw [← q, Real.arccos_cos (angle_nonneg _ _) (angle_le_pi _ _)]
  have h := arccos_ocena; refine ⟨q, q3, by rw [ha]; exact h, ?_⟩
  rw [ha]; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-- Naloga 2 c), vmesni vrednosti: v_c = √146/3 ≈ 4,0277 in S = √146/2 ≈ 6,0415.
trditev: MAT-SS-3/skalarni-produkt#naloga2c-stiri-decimalke
besedilo: »$v_c = \frac{\sqrt{146}}{3} \approx 4{,}0277$, torej $v_c \approx 4{,}03$. 7. c) Ploščina: $S = \dfrac{|\overrightarrow{AB}| \cdot v_c}{2} = \dfrac{\sqrt{146}}{2} \approx 6{,}0415$« -/
theorem naloga2c_stiri_decimalke : |√146 / 3 - 4.0277| < 0.00005 ∧ |√146 / 2 - 6.0415| < 0.00005 := by
  have a : (12.08304:ℝ) < √146 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have b : √146 < (12.08305:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

end Evklid.Lekcije.MAT_SS_3.SkalarniProdukt
