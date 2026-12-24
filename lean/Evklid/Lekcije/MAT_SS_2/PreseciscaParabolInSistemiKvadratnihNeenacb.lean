/-
vir: content/lessons/MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb.md
sha256: 31159afed13794e0efc6b9544a006ac4378dbf72fe42c9d83d375bcdcd1748ff
Model: graf funkcije je množica točk (x, y) z y = f(x), presečišča so presek grafov (`graf f ∩ graf g`); sekanta, tangenta in
mimobežnica pomenijo, da ima presek natanko dve, natanko eno oziroma nobene točke (`Sekanta`, `Tangenta`, `Mimobeznica`; za
parabolo in premico y = kx + n je to pravi pomen). Sistem neenačb je presek množic rešitev. »Odprta navzgor/navzdol« in teme sta
dokazana s temensko obliko in najmanjšo oziroma največjo vrednostjo. Pot žogice je `zoga`, pobočje `pobocje` (metri, brez enot).
Decimalna števila so točna racionalna števila v ℝ.
Ni v Leanu: risbe, številske premice, drsnik in simulacija (opisi; dokazane so pripadajoče rešitve); fizikalni model leta žogice
(parabola, pobočje, jeklenica so podatki); besedila nalog, vprašanja in ponujeni odgovori kviza; vrstni red korakov (Ponovitev,
Preveri se 5: »Diskriminanto lahko izračunaš šele, ko …«); ustno vprašanje 3 (opis postopka); risanje grafov v Nalogah 2 b) in
3 b) (dokazane so ničle, temena in smer odprtosti) in »pojasni z grafom« v Nalogi 3 d) (dokazana je množica rešitev);
točkovanje; imena koeficientov (`a ≠ 0`, `x₁ < x₂` sta predpostavki izrekov).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.PreseciscaParabolInSistemiKvadratnihNeenacb

/-! ## Pomožne trditve -/

/-- Pomožno: enačba L = R je enakovredna P = 0, če je L − R = P.
pomozno -/
theorem enacba_iff {L D P : ℝ} (h : L - D = P) : L = D ↔ P = 0 := by
  rw [← h, sub_eq_zero]

/-- Predpostavka `enacba_iff` se da izpolniti (L = 3, D = 1, P = 2). -/
example : (3 : ℝ) = 1 ↔ (2 : ℝ) = 0 := enacba_iff (by norm_num)

/-- Pomožno: (x − r)(x − s) = 0 ↔ x = r ∨ x = s.
pomozno -/
theorem dva_faktorja (x r s : ℝ) : (x - r) * (x - s) = 0 ↔ x = r ∨ x = s := by
  simp only [mul_eq_zero, sub_eq_zero]

/-- Primer 4 (formula): za a > 0 in ničli x₁ < x₂ je a(x − x₁)(x − x₂) < 0 ⇔ x₁ < x < x₂,
≤ 0 ⇔ x₁ ≤ x ≤ x₂, > 0 ⇔ x < x₁ ali x > x₂, ≥ 0 ⇔ x ≤ x₁ ali x ≥ x₂.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#predznak
besedilo: »Za $a > 0$ in ničli $x_1 < x_2$ je $ax^2 + bx + c < 0$ za $x \in (x_1, x_2)$, pozitiven pa je levo od $x_1$ in desno od $x_2$.« -/
theorem predznak (a x₁ x₂ x : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) :
    (a * (x - x₁) * (x - x₂) < 0 ↔ x₁ < x ∧ x < x₂) ∧
      (a * (x - x₁) * (x - x₂) ≤ 0 ↔ x₁ ≤ x ∧ x ≤ x₂) ∧
      (0 < a * (x - x₁) * (x - x₂) ↔ x < x₁ ∨ x₂ < x) ∧
      (0 ≤ a * (x - x₁) * (x - x₂) ↔ x ≤ x₁ ∨ x₂ ≤ x) := by
  refine ⟨⟨fun h => ⟨?_, ?_⟩, fun h => ?_⟩, ⟨fun h => ⟨?_, ?_⟩, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩,
    ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra hc; push Not at hc
    nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 hc) (sub_nonneg.2 (hc.trans h12.le)))]
  · by_contra hc; push Not at hc
    nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 (h12.le.trans hc)) (sub_nonneg.2 hc))]
  · nlinarith [mul_pos ha (mul_pos (sub_pos.2 h.1) (sub_pos.2 h.2))]
  · by_contra hc; push Not at hc
    nlinarith [mul_pos ha (mul_pos (sub_pos.2 hc) (sub_pos.2 (hc.trans h12)))]
  · by_contra hc; push Not at hc
    nlinarith [mul_pos ha (mul_pos (sub_pos.2 (h12.trans hc)) (sub_pos.2 hc))]
  · nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 h.1) (sub_nonneg.2 h.2))]
  · by_contra hc; push Not at hc
    nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 hc.1) (sub_nonneg.2 hc.2))]
  · rcases h with h | h
    · nlinarith [mul_pos ha (mul_pos (sub_pos.2 h) (sub_pos.2 (h.trans h12)))]
    · nlinarith [mul_pos ha (mul_pos (sub_pos.2 (h12.trans h)) (sub_pos.2 h))]
  · by_contra hc; push Not at hc
    nlinarith [mul_pos ha (mul_pos (sub_pos.2 hc.1) (sub_pos.2 hc.2))]
  · rcases h with h | h
    · nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 h) (sub_nonneg.2 (h.trans h12.le)))]
    · nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 (h12.le.trans h)) (sub_nonneg.2 h))]

/-- Predpostavke `predznak` se dajo izpolniti (a = 1, ničli 0 in 1). -/
example : (1 : ℝ) * (0.5 - 0) * (0.5 - 1) < 0 := (predznak 1 0 1 0.5 one_pos one_pos).1.2 (by norm_num)

/-! ## Splošna pravila -/

/-- Razlaga 3, Povzetek, Ponovitev, Ustno vprašanje 1: presečišča parabole y = ax² + bx + c in premice
y = kx + n: ax² + bx + c = kx + n ⇔ ax² + (b − k)x + (c − n) = 0; za D = (b − k)² − 4a(c − n) in a ≠ 0:
D > 0 ⇒ natanko dve različni presečišči (sekanta: vsaka rešitev je x₁ ali x₂), D = 0 ⇒ natanko eno
(tangenta), D < 0 ⇒ nobenega (mimobežnica).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#parabola-premica
besedilo: »Parabolo $y = ax^2 + bx + c$ in premico $y = kx + n$ presekamo enako. Izenačimo desni strani in vse prenesemo na levo: $$ax^2 + (b - k)x + (c - n) = 0$$ To je kvadratna enačba. Število njenih rešitev pove njena diskriminanta $$D = (b - k)^2 - 4a(c - n)$$ - $D > 0$: dve presečišči, premica je sekanta; - $D = 0$: eno presečišče (dotikališče), premica je tangenta; - $D < 0$: nobenega presečišča, premica je mimobežnica.« -/
theorem parabola_premica (a b c k n : ℝ) (ha : a ≠ 0) :
    (∀ x, a * x ^ 2 + b * x + c = k * x + n ↔ a * x ^ 2 + (b - k) * x + (c - n) = 0) ∧
      (0 < (b - k) ^ 2 - 4 * a * (c - n) → ∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧
        ∀ x, a * x ^ 2 + b * x + c = k * x + n ↔ x = x₁ ∨ x = x₂) ∧
      ((b - k) ^ 2 - 4 * a * (c - n) = 0 → ∃! x : ℝ, a * x ^ 2 + b * x + c = k * x + n) ∧
      ((b - k) ^ 2 - 4 * a * (c - n) < 0 → ∀ x : ℝ, a * x ^ 2 + b * x + c ≠ k * x + n) := by
  have e : ∀ x, a * x ^ 2 + b * x + c = k * x + n ↔ a * (x * x) + (b - k) * x + (c - n) = 0 :=
    fun x => by constructor <;> intro h <;> linarith
  refine ⟨fun x => by constructor <;> intro h <;> linarith, fun hD => ?_, fun hD => ?_, fun hD x h => ?_⟩
  · have hs : discrim a (b - k) (c - n) = Real.sqrt ((b - k) ^ 2 - 4 * a * (c - n)) *
        Real.sqrt ((b - k) ^ 2 - 4 * a * (c - n)) := by
      rw [discrim, Real.mul_self_sqrt hD.le]
    have hpos : 0 < Real.sqrt ((b - k) ^ 2 - 4 * a * (c - n)) := Real.sqrt_pos.2 hD
    refine ⟨(-(b - k) + Real.sqrt ((b - k) ^ 2 - 4 * a * (c - n))) / (2 * a),
      (-(b - k) - Real.sqrt ((b - k) ^ 2 - 4 * a * (c - n))) / (2 * a), ?_, fun x => ?_⟩
    · intro h
      rw [div_left_inj₀ (mul_ne_zero two_ne_zero ha)] at h
      linarith
    · rw [e]; exact quadratic_eq_zero_iff ha hs x
  · simp only [e]
    exact (discrim_eq_zero_iff ha).1 (by rw [discrim]; exact hD)
  · rw [e] at h
    exact quadratic_ne_zero_of_discrim_ne_sq (fun s hs => by
      rw [discrim] at hs; nlinarith [sq_nonneg s]) x h

/-- Predpostavka `parabola_premica` se da izpolniti (a = 1). -/
example : ∃! x : ℝ, 1 * x ^ 2 + 0 * x + 0 = 0 * x + 0 :=
  (parabola_premica 1 0 0 0 0 one_ne_zero).2.2.1 (by norm_num)

/-- Razlaga 4, premisli, Pogoste napake 4, Povzetek: paraboli z enakim vodilnim koeficientom a: če se
linearna koeficienta razlikujeta, se sekata v natanko eni točki; če sta enaka in prosta člena različna,
se ne sekata; če sta enaka tudi prosta člena, sta paraboli enaki (vse točke so skupne, neskončno
mnogo presečišč) — ta primer je pri »največ eno presečišče« izvzet.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#enak-vodilni
besedilo: »Pri izenačevanju se člen $x^2$ odšteje in ostane linearna enačba $2x = 4$. Paraboli se sekata v natanko eni točki, $(2, 5)$. Brez presečišča bi bili le, če bi se odštel tudi člen z $x$, prosta člena pa bi ostala različna. Če bi bila enaka tudi prosta člena, bi bili paraboli enaki.« -/
theorem enak_vodilni (a b₁ c₁ b₂ c₂ : ℝ) :
    (b₁ ≠ b₂ → ∃! x : ℝ, a * x ^ 2 + b₁ * x + c₁ = a * x ^ 2 + b₂ * x + c₂) ∧
      (b₁ = b₂ → c₁ ≠ c₂ → ∀ x : ℝ, a * x ^ 2 + b₁ * x + c₁ ≠ a * x ^ 2 + b₂ * x + c₂) ∧
      (b₁ = b₂ → c₁ = c₂ → ∀ x : ℝ, a * x ^ 2 + b₁ * x + c₁ = a * x ^ 2 + b₂ * x + c₂) := by
  refine ⟨fun hb => ⟨(c₂ - c₁) / (b₁ - b₂), ?_, fun y hy => ?_⟩, fun hb hc x h => ?_,
    fun hb hc x => by rw [hb, hc]⟩
  · have : b₁ - b₂ ≠ 0 := sub_ne_zero.mpr hb
    have hx : (b₁ - b₂) * ((c₂ - c₁) / (b₁ - b₂)) = c₂ - c₁ := by field_simp
    linear_combination hx
  · have : b₁ - b₂ ≠ 0 := sub_ne_zero.mpr hb
    rw [eq_div_iff this]; linarith
  · subst hb; exact hc (by linarith)

/-- Predpostavka `enak_vodilni` se da izpolniti (b₁ = 0, b₂ = −2). -/
example : ∃! x : ℝ, 1 * x ^ 2 + 0 * x + 1 = 1 * x ^ 2 + (-2) * x + 5 :=
  (enak_vodilni 1 0 1 (-2) 5).1 (by norm_num)

/-- Razlaga 4: paraboli a₁x² + b₁x + c₁ in a₂x² + b₂x + c₂ z a₁ ≠ a₂: o številu skupnih točk odloča
diskriminanta D = (b₁ − b₂)² − 4(a₁ − a₂)(c₁ − c₂) enačbe f(x) − g(x) = 0: D > 0 ⇒ dve, D < 0 ⇒ nobene
(D = 0 ⇒ natanko ena: `dve_paraboli_ena`); pri D > 0 sta skupni točki natanko dve.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#dve-paraboli
besedilo: »Dve paraboli imata lahko dve, eno ali nobene skupne točke; odloča spet diskriminanta enačbe $f(x) - g(x) = 0$.« -/
theorem dve_paraboli (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (ha : a₁ ≠ a₂) :
    (0 < (b₁ - b₂) ^ 2 - 4 * (a₁ - a₂) * (c₁ - c₂) → ∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧
      ∀ x, a₁ * x ^ 2 + b₁ * x + c₁ = a₂ * x ^ 2 + b₂ * x + c₂ ↔ x = x₁ ∨ x = x₂) ∧
    ((b₁ - b₂) ^ 2 - 4 * (a₁ - a₂) * (c₁ - c₂) < 0 →
      ∀ x : ℝ, a₁ * x ^ 2 + b₁ * x + c₁ ≠ a₂ * x ^ 2 + b₂ * x + c₂) := by
  have h := parabola_premica (a₁ - a₂) (b₁ - b₂) (c₁ - c₂) 0 0 (sub_ne_zero.mpr ha)
  have e : ∀ x : ℝ, a₁ * x ^ 2 + b₁ * x + c₁ = a₂ * x ^ 2 + b₂ * x + c₂ ↔
      (a₁ - a₂) * x ^ 2 + (b₁ - b₂) * x + (c₁ - c₂) = 0 * x + 0 := fun x => by
    constructor <;> intro h <;> linarith
  refine ⟨fun hD => ?_, fun hD x hx => ?_⟩
  · obtain ⟨x₁, x₂, hne, h12⟩ := h.2.1 (by rw [sub_zero, sub_zero]; exact hD)
    exact ⟨x₁, x₂, hne, fun x => (e x).trans (h12 x)⟩
  · exact h.2.2.2 (by rw [sub_zero, sub_zero]; exact hD) x ((e x).1 hx)

/-- Predpostavka `dve_paraboli` se da izpolniti (Razlaga 4: f(x) = x² − 2x − 3, g(x) = −x² + 4x + 5,
D = 36 + 64 = 100 > 0). -/
example : ∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧
    ∀ x, 1 * x ^ 2 + (-2) * x + (-3) = (-1) * x ^ 2 + 4 * x + 5 ↔ x = x₁ ∨ x = x₂ :=
  (dve_paraboli 1 (-2) (-3) (-1) 4 5 (by norm_num)).1 (by norm_num)

/-! ## Presečišča kot množica točk: presek grafov -/

/-- Graf funkcije f: vse točke (x, y) z y = f(x). -/
@[expose] def graf (f : ℝ → ℝ) : Set (ℝ × ℝ) := {p | p.2 = f p.1}

/-- Krivulja f in premica (krivulja) g se sekata: presek grafov ima natanko dve točki. -/
@[expose] def Sekanta (f g : ℝ → ℝ) : Prop := (graf f ∩ graf g).ncard = 2

/-- Krivulja f in premica (krivulja) g se dotikata: presek grafov ima natanko eno točko (za parabolo in premico
y = kx + n je to tangenta). -/
@[expose] def Tangenta (f g : ℝ → ℝ) : Prop := (graf f ∩ graf g).ncard = 1

/-- Grafa nimata skupne točke. -/
@[expose] def Mimobeznica (f g : ℝ → ℝ) : Prop := graf f ∩ graf g = ∅

/-- Povzetek: točka (x, y) leži na obeh grafih natanko tedaj, ko je f(x) = g(x) in y = g(x).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#povzetek-abscise
besedilo: »Abscise dobiš iz enačbe $f(x) = g(x)$, ordinato iz preprostejše funkcije.« -/
theorem tocka_preseka (f g : ℝ → ℝ) (x y : ℝ) : (x, y) ∈ graf f ∩ graf g ↔ f x = g x ∧ y = g x := by
  change (y = f x ∧ y = g x) ↔ _
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by rw [← h1, h2], h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨by rw [h1, h2], h2⟩

/-- Pomožno: L = D ⇔ x = r ali x = s, če je L − D = A(x − r)(x − s) in A ≠ 0.
pomozno -/
theorem res2 {L D A x r s : ℝ} (hA : A ≠ 0) (h : L - D = A * ((x - r) * (x - s))) : L = D ↔ x = r ∨ x = s := by
  rw [← sub_eq_zero, h, mul_eq_zero, dva_faktorja, or_iff_right hA]

/-- Pomožno: presek grafov, če je f(x) − g(x) = A(x − r)(x − s) in A ≠ 0: točki pri r in s.
pomozno -/
theorem presek2 {f g : ℝ → ℝ} {A r s u v : ℝ} (hA : A ≠ 0) (h : ∀ x, f x - g x = A * ((x - r) * (x - s)))
    (hu : g r = u) (hv : g s = v) : graf f ∩ graf g = {(r, u), (s, v)} := by
  ext ⟨x, y⟩
  rw [tocka_preseka, res2 hA (h x), Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq, Prod.mk.injEq]
  constructor
  · rintro ⟨rfl | rfl, rfl⟩
    · exact Or.inl ⟨rfl, hu⟩
    · exact Or.inr ⟨rfl, hv⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact ⟨Or.inl rfl, hu.symm⟩
    · exact ⟨Or.inr rfl, hv.symm⟩

/-- Pomožno: število skupnih točk grafov je število rešitev enačbe f(x) = g(x).
pomozno -/
theorem stevilo_preseka (f g : ℝ → ℝ) : (graf f ∩ graf g).ncard = {x | f x = g x}.ncard := by
  have e : graf f ∩ graf g = (fun x => (x, g x)) '' {x | f x = g x} := by
    ext ⟨x, y⟩
    rw [tocka_preseka]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨x, h1, by rw [h2]⟩
    · rintro ⟨z, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
      exact ⟨h1, rfl⟩
  rw [e, Set.ncard_image_of_injective _ fun a b h => (Prod.mk.inj h).1]

/-- Pomožno: lega po diskriminanti razlike f(x) − g(x) = Ax² + Bx + C, A ≠ 0 (parabola in premica ali dve paraboli).
pomozno -/
theorem lega_raz {f g : ℝ → ℝ} {A B C : ℝ} (hA : A ≠ 0) (h : ∀ x, f x - g x = A * x ^ 2 + B * x + C) :
    (Sekanta f g ↔ 0 < B ^ 2 - 4 * A * C) ∧ (Tangenta f g ↔ B ^ 2 - 4 * A * C = 0) ∧
      (Mimobeznica f g ↔ B ^ 2 - 4 * A * C < 0) := by
  have p := (parabola_premica A B C 0 0 hA).2
  simp only [sub_zero, zero_mul, add_zero] at p
  have e : {x | f x = g x} = {x | A * x ^ 2 + B * x + C = 0} := by
    ext x; change f x = g x ↔ _ = _; rw [← h x, sub_eq_zero]
  have n2 : 0 < B ^ 2 - 4 * A * C → (graf f ∩ graf g).ncard = 2 := fun hD => by
    obtain ⟨u, v, huv, hs⟩ := p.1 hD
    rw [stevilo_preseka, e, show {x | A * x ^ 2 + B * x + C = 0} = {u, v} from Set.ext hs, Set.ncard_pair huv]
  have n1 : B ^ 2 - 4 * A * C = 0 → (graf f ∩ graf g).ncard = 1 := fun hD => by
    obtain ⟨u, hu, hs⟩ := p.2.1 hD
    rw [stevilo_preseka, e, show {x | A * x ^ 2 + B * x + C = 0} = {u} from
      Set.ext fun x => ⟨hs x, fun k => by rw [Set.mem_singleton_iff.1 k]; exact hu⟩, Set.ncard_singleton]
  have n0 : B ^ 2 - 4 * A * C < 0 → graf f ∩ graf g = ∅ := fun hD => by
    refine Set.eq_empty_of_forall_notMem ?_
    rintro ⟨x, y⟩ k
    have k1 : f x = g x := ((tocka_preseka f g x y).1 k).1
    exact p.2.2 hD x (by rw [← h x, k1, sub_self])
  unfold Sekanta Tangenta Mimobeznica
  rcases lt_trichotomy (B ^ 2 - 4 * A * C) 0 with hD | hD | hD
  · have q := n0 hD
    rw [q, Set.ncard_empty]
    exact ⟨⟨fun k => by omega, fun k => by linarith⟩, ⟨fun k => by omega, fun k => by linarith⟩, ⟨fun _ => hD, fun _ => rfl⟩⟩
  · have q := n1 hD
    have q0 : graf f ∩ graf g ≠ ∅ := fun k => by rw [k, Set.ncard_empty] at q; omega
    rw [q]
    exact ⟨⟨fun k => by omega, fun k => by linarith⟩, ⟨fun _ => hD, fun _ => rfl⟩, ⟨fun k => absurd k q0, fun k => by linarith⟩⟩
  · have q := n2 hD
    have q0 : graf f ∩ graf g ≠ ∅ := fun k => by rw [k, Set.ncard_empty] at q; omega
    rw [q]
    exact ⟨⟨fun _ => hD, fun _ => rfl⟩, ⟨fun k => by omega, fun k => by linarith⟩, ⟨fun k => absurd k q0, fun k => by linarith⟩⟩

/-- Ponovitev: presečišča parabole in premice po diskriminanti D = (b − k)² − 4a(c − n), v obe smeri: sekanta ⇔ D > 0,
tangenta ⇔ D = 0, mimobežnica ⇔ D < 0 (a ≠ 0).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#ponovitev-lega
besedilo: »$D > 0$ sekanta, $D = 0$ tangenta, $D < 0$ mimobežnica (na pamet)« -/
theorem lega (a b c k n : ℝ) (ha : a ≠ 0) :
    (Sekanta (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n) ↔ 0 < (b - k) ^ 2 - 4 * a * (c - n)) ∧
    (Tangenta (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n) ↔ (b - k) ^ 2 - 4 * a * (c - n) = 0) ∧
    (Mimobeznica (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n) ↔ (b - k) ^ 2 - 4 * a * (c - n) < 0) :=
  lega_raz ha fun x => by ring
/-- Predpostavka trditve `lega` se da izpolniti (y = x² in y = 2x − 1). -/
example := lega 1 0 0 2 (-1) one_ne_zero

/-- Razlaga 3: točka (x, y) leži na paraboli y = ax² + bx + c in premici y = kx + n natanko tedaj, ko x reši enačbo
ax² + (b − k)x + (c − n) = 0 in je y = kx + n.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#izenacimo
besedilo: »**3. Parabola in poljubna premica.** Parabolo $y = ax^2 + bx + c$ in premico $y = kx + n$ presekamo enako. Izenačimo desni strani in vse prenesemo na levo:« -/
theorem izenacimo (a b c k n x y : ℝ) :
    (x, y) ∈ graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n) ↔
      a * x ^ 2 + (b - k) * x + (c - n) = 0 ∧ y = k * x + n := by
  rw [tocka_preseka]
  refine and_congr_left fun _ => ?_
  constructor <;> intro h <;> linarith

/-- Razlaga 3, Povzetek, Ponovitev: abscise presečišč so natanko rešitve enačbe ax² + (b − k)x + (c − n) = 0 (za a ≠ 0 je
kvadratna).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#enacba-preseka
besedilo: »ax^2 + (b - k)x + (c - n) = 0« -/
theorem enacba_preseka (a b c k n x : ℝ) :
    (∃ y, (x, y) ∈ graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n)) ↔
      a * x ^ 2 + (b - k) * x + (c - n) = 0 := by
  simp only [izenacimo, exists_and_left, exists_eq, and_true]

/-- Razlaga 3, Povzetek, Ponovitev: diskriminanta te enačbe (B² − 4AC za A = a, B = b − k, C = c − n) je
D = (b − k)² − 4a(c − n); pove število skupnih točk: 2 pri D > 0, 1 pri D = 0, 0 pri D < 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#diskriminanta-preseka
besedilo: »D = (b - k)^2 - 4a(c - n)« -/
theorem diskriminanta_preseka (a b c k n : ℝ) (ha : a ≠ 0) :
    discrim a (b - k) (c - n) = (b - k) ^ 2 - 4 * a * (c - n) ∧
    (graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n)).ncard =
      if 0 < discrim a (b - k) (c - n) then 2 else if discrim a (b - k) (c - n) = 0 then 1 else 0 := by
  obtain ⟨h2, h1, h0⟩ := lega a b c k n ha
  refine ⟨rfl, ?_⟩
  rw [show discrim a (b - k) (c - n) = (b - k) ^ 2 - 4 * a * (c - n) from rfl]
  split_ifs with p q
  · exact h2.2 p
  · exact h1.2 q
  · rw [h0.2 (lt_of_le_of_ne (not_lt.1 p) q), Set.ncard_empty]
/-- Predpostavka trditve `diskriminanta_preseka` se da izpolniti. -/
example := diskriminanta_preseka 1 (-4) 5 1 1 one_ne_zero

/-- Razlaga 3: D > 0 ⇔ natanko dve presečišči (sekanta).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#d-sekanta
besedilo: »$D > 0$: dve presečišči, premica je sekanta;« -/
theorem D_sekanta (a b c k n : ℝ) (ha : a ≠ 0) : 0 < (b - k) ^ 2 - 4 * a * (c - n) ↔
    (graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n)).ncard = 2 := (lega a b c k n ha).1.symm
/-- Predpostavka trditve `D_sekanta` se da izpolniti. -/
example := D_sekanta 1 (-4) 5 1 1 one_ne_zero

/-- Razlaga 3: D = 0 ⇔ natanko eno presečišče (tangenta).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#d-tangenta
besedilo: »$D = 0$: eno presečišče (dotikališče), premica je tangenta;« -/
theorem D_tangenta (a b c k n : ℝ) (ha : a ≠ 0) : (b - k) ^ 2 - 4 * a * (c - n) = 0 ↔
    (graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n)).ncard = 1 := (lega a b c k n ha).2.1.symm
/-- Predpostavka trditve `D_tangenta` se da izpolniti. -/
example := D_tangenta 1 0 0 2 (-1) one_ne_zero

/-- Razlaga 3: D < 0 ⇔ presek je prazen (mimobežnica).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#d-mimobeznica
besedilo: »$D < 0$: nobenega presečišča, premica je mimobežnica.« -/
theorem D_mimobeznica (a b c k n : ℝ) (ha : a ≠ 0) : (b - k) ^ 2 - 4 * a * (c - n) < 0 ↔
    graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n) = ∅ := (lega a b c k n ha).2.2.symm
/-- Predpostavka trditve `D_mimobeznica` se da izpolniti. -/
example := D_mimobeznica 1 0 1 0 0 one_ne_zero

/-! ## Razlaga -/

/-- Razlaga 1: −0,1x² + 2x = 0 ⇔ x(−0,1x + 2) = 0 ⇔ x = 0 ali x = 20; pri x = 20 je pobočje visoko
0,5·20 = 10, zato (20, 0) ni na pobočju (leži pod njim).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#razlaga1
besedilo: »Reši enačbo $-0{,}1x^2 + 2x = 0$, razstavi jo v $x(-0{,}1x + 2) = 0$ in dobi $x = 0$ ali $x = 20$. Sklep: žogica pristane $20\,\mathrm{m}$ daleč. Sklep je napačen. Ničle parabole povedo, kje graf seka os $x$. To bi bila tla le na ravnem igrišču. Tu so tla pobočje: pri $x = 20$ je pobočje visoko že $0{,}5 \cdot 20 = 10\,\mathrm{m}$. Točka $(20, 0)$ leži globoko v hribu.« -/
theorem razlaga1 (x : ℝ) : (-0.1 * x ^ 2 + 2 * x = 0 ↔ x * (-0.1 * x + 2) = 0) ∧
    (-0.1 * x ^ 2 + 2 * x = 0 ↔ x = 0 ∨ x = 20) ∧ (0.5 : ℝ) * 20 = 10 ∧ (0 : ℝ) < 0.5 * 20 := by
  refine ⟨by constructor <;> intro h <;> linarith, ?_, by norm_num, by norm_num⟩
  rw [enacba_iff (P := -0.1 * ((x - 0) * (x - 20))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Razlaga 1: −0,1x² + 2x = 0 ⇔ x(−0,1x + 2) = 0 ⇔ x = 0 ali x = 20 (ničli parabole, ne pristanek).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#bliznjica
besedilo: »Reši enačbo $-0{,}1x^2 + 2x = 0$, razstavi jo v $x(-0{,}1x + 2) = 0$ in dobi $x = 0$ ali $x = 20$« -/
theorem bliznjica (x : ℝ) : (-0.1 * x ^ 2 + 2 * x = 0 ↔ x * (-0.1 * x + 2) = 0) ∧
    (x * (-0.1 * x + 2) = 0 ↔ x = 0 ∨ x = 20) :=
  ⟨by constructor <;> intro h <;> linarith, res2 (A := -0.1) (by norm_num) (by ring)⟩

/-- Pot žogice (višina nad mestom udarca pri vodoravni razdalji x). -/
@[expose] noncomputable def zoga (x : ℝ) : ℝ := -0.1 * x ^ 2 + 2 * x

/-- Pobočje. -/
@[expose] noncomputable def pobocje (x : ℝ) : ℝ := 0.5 * x

/-- Razlaga 1: ničli parabole sta presečišči z osjo x (premico y = 0); pri x = 20 je pobočje visoko 0,5·20 = 10, točka
(20, 0) je na paraboli, a 10 m pod pobočjem.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#nicla-v-hribu
besedilo: »Ničle parabole povedo, kje graf seka os $x$« -/
theorem nicla_v_hribu : graf zoga ∩ graf (fun _ => 0) = {(0, 0), (20, 0)} ∧ pobocje 20 = 10 :=
  ⟨presek2 (A := -0.1) (by norm_num) (fun x => by unfold zoga; ring) rfl rfl, by norm_num [pobocje]⟩

/-- Razlaga 1: pobočje je pri x = 20 visoko 0,5·20 = 10, zato točka (20, 0) leži 10 m pod površjem.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#pobocje-20
besedilo: »pri $x = 20$ je pobočje visoko že $0{,}5 \cdot 20 = 10\,\mathrm{m}$. Točka $(20, 0)$ leži globoko v hribu.« -/
theorem pobocje_20 : pobocje 20 = 0.5 * 20 ∧ (0.5 : ℝ) * 20 = 10 ∧ pobocje 20 - 0 = 10 ∧ (20, 0) ∉ graf pobocje := by
  refine ⟨rfl, by norm_num, by norm_num [pobocje], fun h => ?_⟩
  have h' : (0 : ℝ) = 0.5 * 20 := h
  norm_num at h'

/-- Razlaga 2: enaki višini: −0,1x² + 2x = 0,5x ⇔ −0,1x² + 1,5x = 0 ⇔ x(−0,1x + 1,5) = 0 ⇔ x = 0 ali x = 15.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#enaki-visini
besedilo: »izenačimo desni strani: enačba $-0{,}1x^2 + 2x = 0{,}5x$. Vse prenesemo na levo, dobimo $-0{,}1x^2 + 1{,}5x = 0$ oziroma $x(-0{,}1x + 1{,}5) = 0$. Rešitvi sta $x = 0$ (mesto udarca) in $x = 15$.« -/
theorem enaki_visini (x : ℝ) : (zoga x = pobocje x ↔ -0.1 * x ^ 2 + 2 * x = 0.5 * x) ∧
    (-0.1 * x ^ 2 + 2 * x = 0.5 * x ↔ -0.1 * x ^ 2 + 1.5 * x = 0) ∧
    (-0.1 * x ^ 2 + 1.5 * x = 0 ↔ x * (-0.1 * x + 1.5) = 0) ∧ (x * (-0.1 * x + 1.5) = 0 ↔ x = 0 ∨ x = 15) :=
  ⟨Iff.rfl, by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith,
    res2 (A := -0.1) (by norm_num) (by ring)⟩

/-- Razlaga 2: 0,5·15 = 7,5; parabola in pobočje se sekata v (0, 0) (mesto udarca) in (15; 7,5) (pristanek).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#pristanek
besedilo: »Ordinato izračunamo iz enačbe premice, ker je preprostejša: $0{,}5 \cdot 15 = 7{,}5$. Žogica pristane v točki $(15; 7{,}5)$, torej $15\,\mathrm{m}$ vodoravno in $7{,}5\,\mathrm{m}$ višje od mesta udarca.« -/
theorem pristanek : (0.5 : ℝ) * 15 = 7.5 ∧ graf zoga ∩ graf pobocje = {(0, 0), (15, 7.5)} :=
  ⟨by norm_num, presek2 (A := -0.1) (by norm_num) (fun x => by unfold zoga pobocje; ring) (by norm_num [pobocje])
    (by norm_num [pobocje])⟩

/-- Razlaga 2: −0,1x² + 2x = 0,5x ⇔ −0,1x² + 1,5x = 0 ⇔ x(−0,1x + 1,5) = 0 ⇔ x = 0 ali x = 15;
ordinata 0,5·15 = 7,5, presečišče (15; 7,5).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#razlaga2
besedilo: »izenačimo desni strani: enačba $-0{,}1x^2 + 2x = 0{,}5x$. Vse prenesemo na levo, dobimo $-0{,}1x^2 + 1{,}5x = 0$ oziroma $x(-0{,}1x + 1{,}5) = 0$. Rešitvi sta $x = 0$ (mesto udarca) in $x = 15$. Ordinato izračunamo iz enačbe premice, ker je preprostejša: $0{,}5 \cdot 15 = 7{,}5$. Žogica pristane v točki $(15; 7{,}5)$« -/
theorem razlaga2 (x : ℝ) : (-0.1 * x ^ 2 + 2 * x = 0.5 * x ↔ -0.1 * x ^ 2 + 1.5 * x = 0) ∧
    (-0.1 * x ^ 2 + 1.5 * x = 0 ↔ x * (-0.1 * x + 1.5) = 0) ∧
    (-0.1 * x ^ 2 + 2 * x = 0.5 * x ↔ x = 0 ∨ x = 15) ∧ (0.5 : ℝ) * 15 = 7.5 ∧
    -0.1 * (15 : ℝ) ^ 2 + 2 * 15 = 7.5 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, ?_, by norm_num,
    by norm_num⟩
  rw [enacba_iff (P := -0.1 * ((x - 0) * (x - 15))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Razlaga 3 (Lara): a = −0,1, b − k = 2 − 0,5 = 1,5, c − n = 0, D = 1,5² − 4·(−0,1)·0 = 2,25 > 0 (sekanta);
Pogoste napake 2: diskriminanta same parabole 2² − 4·(−0,1)·0 = 4 je drugačna.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#razlaga3-lara
besedilo: »Pri Lari je $a = -0{,}1$, $b - k = 1{,}5$ in $c - n = 0$, zato je $D = 1{,}5^2 - 0 = 2{,}25 > 0$ in pobočje je sekanta parabole.« -/
theorem razlaga3_lara : (2 : ℝ) - 0.5 = 1.5 ∧ (1.5 : ℝ) ^ 2 - 4 * (-0.1) * 0 = 2.25 ∧ (0 : ℝ) < 2.25 ∧
    (2 : ℝ) ^ 2 - 4 * (-0.1) * 0 = 4 ∧ Sekanta zoga pobocje :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num,
    (lega_raz (A := -0.1) (B := 1.5) (C := 0) (by norm_num) fun x => by unfold zoga pobocje; ring).1.2 (by norm_num)⟩

/-- Razlaga 3, premisli: za premico y = 0,5x + n je D = 1,5² − 4·(−0,1)·(0 − n) = 2,25 − 0,4n; D pada,
ko n raste, D = 0 ⇔ n = 5,625.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#premisli-n
besedilo: »Diskriminanta se manjša: pri Lari je $a = -0{,}1$ in $c = 0$, zato je $D = 2{,}25 - 0{,}4n$. Pri $D = 0$ se presečišči zlijeta v dotikališče (tangenta).« -/
theorem premisli_n (n n' : ℝ) : (1.5 : ℝ) ^ 2 - 4 * (-0.1) * (0 - n) = 2.25 - 0.4 * n ∧
    (n < n' → 2.25 - 0.4 * n' < 2.25 - 0.4 * n) ∧ (2.25 - 0.4 * n = 0 ↔ n = 5.625) := by
  refine ⟨by ring, fun h => by linarith, by constructor <;> intro h <;> linarith⟩
/-- Predpostavka trditve `premisli_n` se da izpolniti (n = 0, n' = 5). -/
example := ((premisli_n 0 5).2.1) (by norm_num)

/-- Razlaga 3, premisli (presečišči se bližata): za a ≠ 0 in D ≥ 0 sta rešitvi (−B ± √D)/(2a) za
√D/|a| narazen.
pomozno -/
theorem razdalja_presecisc (a B D : ℝ) (ha : a ≠ 0) (_hD : 0 ≤ D) :
    |(-B + Real.sqrt D) / (2 * a) - (-B - Real.sqrt D) / (2 * a)| = Real.sqrt D / |a| := by
  rw [show (-B + Real.sqrt D) / (2 * a) - (-B - Real.sqrt D) / (2 * a) = Real.sqrt D / a by
    field_simp; ring, abs_div, abs_of_nonneg (Real.sqrt_nonneg _)]

/-- Predpostavki `razdalja_presecisc` se dasta izpolniti (a = 1, D = 4). -/
example : |(-0 + Real.sqrt 4) / (2 * 1) - (-0 - Real.sqrt 4) / (2 * 1)| = Real.sqrt 4 / |(1 : ℝ)| :=
  razdalja_presecisc 1 0 4 one_ne_zero (by norm_num)

/-- Razlaga 3, premisli (Lara, premica y = 0,5x + n): a = −0,1, D = 2,25 − 0,4n; razdalja med
abscisama presečišč √D/|a| = √(2,25 − 0,4n)/0,1 se z večanjem n (do n = 5,625, ko je D = 0) manjša:
presečišči se bližata.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#premisli-blizata
besedilo: »Presečišči se bližata drugo drugemu.« -/
theorem premisli_blizata (n n' : ℝ) (h : n < n') (h' : n' ≤ 5.625) :
    |(-0.1 : ℝ)| = 0.1 ∧
      Real.sqrt (2.25 - 0.4 * n') / |(-0.1 : ℝ)| < Real.sqrt (2.25 - 0.4 * n) / |(-0.1 : ℝ)| := by
  have h01 : |(-0.1 : ℝ)| = 0.1 := by norm_num [abs_of_neg]
  refine ⟨h01, ?_⟩
  rw [h01]
  have := Real.sqrt_lt_sqrt (by linarith : (0 : ℝ) ≤ 2.25 - 0.4 * n') (by linarith : 2.25 - 0.4 * n' < 2.25 - 0.4 * n)
  exact div_lt_div_of_pos_right this (by norm_num)

/-- Predpostavki `premisli_blizata` se dasta izpolniti (n = 0, n' = 5). -/
example : Real.sqrt (2.25 - 0.4 * 5) / |(-0.1 : ℝ)| < Real.sqrt (2.25 - 0.4 * 0) / |(-0.1 : ℝ)| :=
  (premisli_blizata 0 5 (by norm_num) (by norm_num)).2

/-- Razlaga 4: f(x) = x² − 2x − 3, g(x) = −x² + 4x + 5: f = g ⇔ 2x² − 6x − 8 = 0 ⇔ x² − 3x − 4 = 0
⇔ (x − 4)(x + 1) = 0 ⇔ x = 4 ali x = −1; f(4) = 5, f(−1) = 0 (in g(4) = 5, g(−1) = 0).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#razlaga4
besedilo: »Za paraboli $f(x) = x^2 - 2x - 3$ in $g(x) = -x^2 + 4x + 5$ izenačimo $f(x) = g(x)$ in vse prenesemo na levo: enačba $2x^2 - 6x - 8 = 0$, deljeno z $2$ enačba $x^2 - 3x - 4 = 0$. Razcep $(x - 4)(x + 1) = 0$ da $x = 4$ ali $x = -1$. Ordinati: $f(4) = 5$ in $f(-1) = 0$. Paraboli se sekata v točkah $(-1, 0)$ in $(4, 5)$.« -/
theorem razlaga4 (x : ℝ) : (x ^ 2 - 2 * x - 3 = -x ^ 2 + 4 * x + 5 ↔ 2 * x ^ 2 - 6 * x - 8 = 0) ∧
    (2 * x ^ 2 - 6 * x - 8 = 0 ↔ x ^ 2 - 3 * x - 4 = 0) ∧ x ^ 2 - 3 * x - 4 = (x - 4) * (x + 1) ∧
    (x ^ 2 - 2 * x - 3 = -x ^ 2 + 4 * x + 5 ↔ x = 4 ∨ x = -1) ∧
    (4 : ℝ) ^ 2 - 2 * 4 - 3 = 5 ∧ (-1 : ℝ) ^ 2 - 2 * (-1) - 3 = 0 ∧ -(4 : ℝ) ^ 2 + 4 * 4 + 5 = 5 ∧
    -(-1 : ℝ) ^ 2 + 4 * (-1) + 5 = 0 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by ring, ?_,
    by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [enacba_iff (P := 2 * ((x - 4) * (x - -1))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Razlaga 4, premisli: x² + 1 = x² − 2x + 5 ⇔ 2x = 4 ⇔ x = 2; edina skupna točka je (2, 5).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#premisli-enak-a
besedilo: »Pri izenačevanju se člen $x^2$ odšteje in ostane linearna enačba $2x = 4$. Paraboli se sekata v natanko eni točki, $(2, 5)$.« -/
theorem premisli_enak_a (x : ℝ) : (x ^ 2 + 1 = x ^ 2 - 2 * x + 5 ↔ 2 * x = 4) ∧ (2 * x = 4 ↔ x = 2) ∧
    (2 : ℝ) ^ 2 + 1 = 5 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Razlaga 5: f(x) ≤ 0 ⇔ x ∈ [−1, 3], g(x) > 0 ⇔ x ∈ (−1, 5); sistem f ≤ 0 in g > 0 ⇔ x ∈ (−1, 3]
(presek); −1 izpade, ker je g(−1) = 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#razlaga5
besedilo: »graf $f$ (modri) je pod osjo $x$ ali na njej med ničlama: $x \in [-1, 3]$; - graf $g$ (oranžni) je nad osjo $x$ med ničlama, ki ju ne vključimo: $x \in (-1, 5)$. | $x$ | $f \le 0$ | $g > 0$ | oba | |---|---|---|---| | $< -1$ | ne | ne | ne | | $-1$ | da | ne | ne | | $(-1, 3]$ | da | da | da | | $(3, 5)$ | ne | da | ne | | $\ge 5$ | ne | ne | ne | Rešitev sistema je presek $(-1, 3]$. Število $-1$ izpade, ker je $g(-1) = 0$, druga neenačba pa je stroga.« -/
theorem razlaga5 (x : ℝ) : (x ^ 2 - 2 * x - 3 ≤ 0 ↔ -1 ≤ x ∧ x ≤ 3) ∧ (-x ^ 2 + 4 * x + 5 > 0 ↔ -1 < x ∧ x < 5) ∧
    ((x ^ 2 - 2 * x - 3 ≤ 0 ∧ -x ^ 2 + 4 * x + 5 > 0) ↔ -1 < x ∧ x ≤ 3) ∧
    -(-1 : ℝ) ^ 2 + 4 * (-1) + 5 = 0 := by
  have h1 : x ^ 2 - 2 * x - 3 ≤ 0 ↔ -1 ≤ x ∧ x ≤ 3 := by
    rw [show x ^ 2 - 2 * x - 3 = 1 * (x - -1) * (x - 3) by ring]
    exact (predznak 1 (-1) 3 x one_pos (by norm_num)).2.1
  have h2 : -x ^ 2 + 4 * x + 5 > 0 ↔ -1 < x ∧ x < 5 := by
    rw [gt_iff_lt, show -x ^ 2 + 4 * x + 5 = -(1 * (x - -1) * (x - 5)) by ring, neg_pos]
    exact (predznak 1 (-1) 5 x one_pos (by norm_num)).1
  refine ⟨h1, h2, ?_, by norm_num⟩
  rw [h1, h2]
  constructor
  · rintro ⟨⟨_, a⟩, b, _⟩; exact ⟨b, a⟩
  · rintro ⟨a, b⟩; exact ⟨⟨a.le, b⟩, a, by linarith⟩

/-- Razlaga 5, tabela: x < −1: ne velja nobena.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#tab-levo
besedilo: »| $< -1$ | ne | ne | ne |« -/
theorem tab_levo (x : ℝ) (h : x < -1) : ¬ x ^ 2 - 2 * x - 3 ≤ 0 ∧ ¬ -x ^ 2 + 4 * x + 5 > 0 ∧
    ¬ (x ^ 2 - 2 * x - 3 ≤ 0 ∧ -x ^ 2 + 4 * x + 5 > 0) := by
  rw [(razlaga5 x).1, (razlaga5 x).2.1]
  exact ⟨fun k => by linarith [k.1], fun k => by linarith [k.1], fun k => by linarith [k.1.1]⟩
/-- Predpostavka trditve `tab_levo` se da izpolniti. -/
example := tab_levo (-2) (by norm_num)

/-- Razlaga 5, tabela: x = −1: f ≤ 0 velja, g > 0 ne, oba ne.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#tab-minus1
besedilo: »| $-1$ | da | ne | ne |« -/
theorem tab_minus1 : (-1 : ℝ) ^ 2 - 2 * (-1) - 3 ≤ 0 ∧ ¬ -(-1 : ℝ) ^ 2 + 4 * (-1) + 5 > 0 ∧
    ¬ ((-1 : ℝ) ^ 2 - 2 * (-1) - 3 ≤ 0 ∧ -(-1 : ℝ) ^ 2 + 4 * (-1) + 5 > 0) := by norm_num

/-- Razlaga 5, tabela: na (−1, 3] veljata obe.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#tab-oba
besedilo: »| $(-1, 3]$ | da | da | da |« -/
theorem tab_oba (x : ℝ) (h : x ∈ Set.Ioc (-1) 3) : x ^ 2 - 2 * x - 3 ≤ 0 ∧ -x ^ 2 + 4 * x + 5 > 0 :=
  (razlaga5 x).2.2.1.2 h
/-- Predpostavka trditve `tab_oba` se da izpolniti. -/
example := tab_oba 3 ⟨by norm_num, by norm_num⟩

/-- Razlaga 5, tabela: na (3, 5) velja le druga.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#tab-samo-g
besedilo: »| $(3, 5)$ | ne | da | ne |« -/
theorem tab_samo_g (x : ℝ) (h : x ∈ Set.Ioo 3 5) : ¬ x ^ 2 - 2 * x - 3 ≤ 0 ∧ -x ^ 2 + 4 * x + 5 > 0 ∧
    ¬ (x ^ 2 - 2 * x - 3 ≤ 0 ∧ -x ^ 2 + 4 * x + 5 > 0) := by
  rw [(razlaga5 x).1, (razlaga5 x).2.1]
  exact ⟨fun k => by linarith [k.2, h.1], ⟨by linarith [h.1], h.2⟩, fun k => by linarith [k.1.2, h.1]⟩
/-- Predpostavka trditve `tab_samo_g` se da izpolniti. -/
example := tab_samo_g 4 ⟨by norm_num, by norm_num⟩

/-- Razlaga 5, tabela: za x ≥ 5 ne velja nobena.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#tab-desno
besedilo: »| $\ge 5$ | ne | ne | ne |« -/
theorem tab_desno (x : ℝ) (h : 5 ≤ x) : ¬ x ^ 2 - 2 * x - 3 ≤ 0 ∧ ¬ -x ^ 2 + 4 * x + 5 > 0 ∧
    ¬ (x ^ 2 - 2 * x - 3 ≤ 0 ∧ -x ^ 2 + 4 * x + 5 > 0) := by
  rw [(razlaga5 x).1, (razlaga5 x).2.1]
  exact ⟨fun k => by linarith [k.2], fun k => by linarith [k.2], fun k => by linarith [k.1.2]⟩
/-- Predpostavka trditve `tab_desno` se da izpolniti. -/
example := tab_desno 5 le_rfl

/-- Razlaga 5: množica rešitev sistema je presek (−1, 3]; −1 izpade, ker je g(−1) = 0 (f(−1) ≤ 0 velja, g(−1) > 0 ne).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#sistem-presek
besedilo: »Rešitev sistema je presek $(-1, 3]$. Število $-1$ izpade, ker je $g(-1) = 0$, druga neenačba pa je stroga.« -/
theorem sistem_presek : {x : ℝ | x ^ 2 - 2 * x - 3 ≤ 0} ∩ {x : ℝ | -x ^ 2 + 4 * x + 5 > 0} = Set.Ioc (-1) 3 ∧
    -(-1 : ℝ) ^ 2 + 4 * (-1) + 5 = 0 ∧ (-1 : ℝ) ∉ Set.Ioc (-1 : ℝ) 3 :=
  ⟨Set.ext fun x => (razlaga5 x).2.2.1, by norm_num, fun h => lt_irrefl _ h.1⟩

/-! ## Rešeni primeri -/

/-- Formula pri primeru 1 je `diskriminanta_preseka`; tu za konkretne podatke: x je abscisa skupne točke natanko tedaj, ko je
x² − 4x + 5 = x + 1.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer1-izenacimo
besedilo: »Izenačimo desni strani, ker imata grafa v presečišču enak $y$: enačba $x^2 - 4x + 5 = x + 1$.« -/
theorem primer1_izenacimo (x : ℝ) : (∃ y, (x, y) ∈ graf (fun x => x ^ 2 - 4 * x + 5) ∩ graf (fun x => x + 1)) ↔
    x ^ 2 - 4 * x + 5 = x + 1 := by
  simp only [tocka_preseka, exists_and_left, exists_eq, and_true]

/-- Primer 1, korak 2.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer1-levo
besedilo: »Prenesemo na levo: enačba $x^2 - 5x + 4 = 0$.« -/
theorem primer1_levo (x : ℝ) : x ^ 2 - 4 * x + 5 = x + 1 ↔ x ^ 2 - 5 * x + 4 = 0 := by
  constructor <;> intro h <;> linarith

/-- Primer 1, korak 3: diskriminanta enačbe x² − 5x + 4 = 0 je 25 − 16 = 9 > 0, presečišči sta natanko dve.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer1-diskriminanta
besedilo: »Diskriminanta: $D = 25 - 16 = 9 > 0$, zato sta presečišči dve.« -/
theorem primer1_diskriminanta : discrim (1 : ℝ) (-5) 4 = 25 - 16 ∧ (25 : ℝ) - 16 = 9 ∧ (0 : ℝ) < 9 ∧
    (graf (fun x => x ^ 2 - 4 * x + 5) ∩ graf (fun x => x + 1)).ncard = 2 :=
  ⟨by norm_num [discrim], by norm_num, by norm_num,
    (lega_raz (A := 1) (B := -5) (C := 4) one_ne_zero fun x => by ring).1.2 (by norm_num)⟩

/-- Primer 1, korak 4: razcep in rešitvi.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer1-razcep
besedilo: »Razcep $(x - 1)(x - 4) = 0$ da $x = 1$ in $x = 4$.« -/
theorem primer1_razcep (x : ℝ) : x ^ 2 - 5 * x + 4 = (x - 1) * (x - 4) ∧ ((x - 1) * (x - 4) = 0 ↔ x = 1 ∨ x = 4) :=
  ⟨by ring, dva_faktorja x 1 4⟩

/-- Primer 1, koraka 5 in 6: ordinati, preverba na paraboli in presek grafov {(1, 2), (4, 5)}.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer1-ordinati
besedilo: »Ordinati iz premice: $1 + 1 = 2$ in $4 + 1 = 5$. Preverba na paraboli: $1 - 4 + 5 = 2$ in $16 - 16 + 5 = 5$.« -/
theorem primer1_ordinati : ((1 : ℝ) + 1 = 2 ∧ (4 : ℝ) + 1 = 5) ∧
    ((1 : ℝ) ^ 2 - 4 * 1 + 5 = 1 - 4 + 5 ∧ (1 : ℝ) - 4 + 5 = 2 ∧ (4 : ℝ) ^ 2 - 4 * 4 + 5 = 16 - 16 + 5 ∧
      (16 : ℝ) - 16 + 5 = 5) ∧ graf (fun x => x ^ 2 - 4 * x + 5) ∩ graf (fun x => x + 1) = {(1, 2), (4, 5)} :=
  ⟨by norm_num, by norm_num, presek2 one_ne_zero (fun x => by ring) (by norm_num) (by norm_num)⟩

/-- Primer 1: x² − 4x + 5 = x + 1 ⇔ x² − 5x + 4 = 0; D = 25 − 16 = 9 > 0; (x − 1)(x − 4) = 0 ⇔ x ∈ {1, 4};
ordinati 1 + 1 = 2 in 4 + 1 = 5, preverba 1 − 4 + 5 = 2 in 16 − 16 + 5 = 5.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer1
besedilo: »Izenačimo desni strani, ker imata grafa v presečišču enak $y$: enačba $x^2 - 4x + 5 = x + 1$. 2. Prenesemo na levo: enačba $x^2 - 5x + 4 = 0$. 3. Diskriminanta: $D = 25 - 16 = 9 > 0$, zato sta presečišči dve. 4. Razcep $(x - 1)(x - 4) = 0$ da $x = 1$ in $x = 4$. 5. Ordinati iz premice: $1 + 1 = 2$ in $4 + 1 = 5$. Preverba na paraboli: $1 - 4 + 5 = 2$ in $16 - 16 + 5 = 5$.« -/
theorem primer1 (x : ℝ) : (x ^ 2 - 4 * x + 5 = x + 1 ↔ x ^ 2 - 5 * x + 4 = 0) ∧
    ((-5 : ℝ) ^ 2 - 4 * 1 * 4 = 25 - 16 ∧ (25 : ℝ) - 16 = 9) ∧ x ^ 2 - 5 * x + 4 = (x - 1) * (x - 4) ∧
    (x ^ 2 - 4 * x + 5 = x + 1 ↔ x = 1 ∨ x = 4) ∧ ((1 : ℝ) + 1 = 2 ∧ (4 : ℝ) + 1 = 5) ∧
    ((1 : ℝ) ^ 2 - 4 * 1 + 5 = 2 ∧ (4 : ℝ) ^ 2 - 4 * 4 + 5 = 5) := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, by ring, ?_, by norm_num, by norm_num⟩
  rw [enacba_iff (P := (x - 1) * (x - 4)) (by ring), dva_faktorja]

/-- Primer 2, formula: za paraboli (funkciji) je f(x) = g(x) ⇔ (a₁ − a₂)x² + (b₁ − b₂)x + (c₁ − c₂) = 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer2-formula
besedilo: »$f(x) = g(x)$, nato vse na eno stran in rešimo kvadratno enačbo.« -/
theorem primer2_formula (a₁ b₁ c₁ a₂ b₂ c₂ x : ℝ) : a₁ * x ^ 2 + b₁ * x + c₁ = a₂ * x ^ 2 + b₂ * x + c₂ ↔
    (a₁ - a₂) * x ^ 2 + (b₁ - b₂) * x + (c₁ - c₂) = 0 := by constructor <;> intro h <;> linarith

/-- Primer 2, korak 1: abscise skupnih točk rešijo to enačbo.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer2-izenacimo
besedilo: »Izenačimo: enačba $x^2 + 2x - 1 = -x^2 + 3$.« -/
theorem primer2_izenacimo (x : ℝ) : (∃ y, (x, y) ∈ graf (fun x => x ^ 2 + 2 * x - 1) ∩ graf (fun x => -x ^ 2 + 3)) ↔
    x ^ 2 + 2 * x - 1 = -x ^ 2 + 3 := by
  simp only [tocka_preseka, exists_and_left, exists_eq, and_true]

/-- Primer 2, korak 2.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer2-levo
besedilo: »Prenesemo na levo: enačba $2x^2 + 2x - 4 = 0$. Delimo z $2$, da so koeficienti manjši: enačba $x^2 + x - 2 = 0$.« -/
theorem primer2_levo (x : ℝ) : (x ^ 2 + 2 * x - 1 = -x ^ 2 + 3 ↔ 2 * x ^ 2 + 2 * x - 4 = 0) ∧
    (2 * x ^ 2 + 2 * x - 4) / 2 = x ^ 2 + x - 2 ∧ (2 * x ^ 2 + 2 * x - 4 = 0 ↔ x ^ 2 + x - 2 = 0) :=
  ⟨by constructor <;> intro h <;> linarith, by ring, by constructor <;> intro h <;> linarith⟩

/-- Primer 2, korak 3.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer2-razcep
besedilo: »Razcep $(x + 2)(x - 1) = 0$ da $x = -2$ in $x = 1$.« -/
theorem primer2_razcep (x : ℝ) : x ^ 2 + x - 2 = (x + 2) * (x - 1) ∧ ((x + 2) * (x - 1) = 0 ↔ x = -2 ∨ x = 1) :=
  ⟨by ring, res2 one_ne_zero (by ring)⟩

/-- Primer 2, koraka 4 in 5: ordinati iz g, preverba s f, presek {(−2, −1), (1, 2)}.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer2-ordinati
besedilo: »Ordinati iz preprostejše funkcije $g$: $g(-2) = -4 + 3 = -1$ in $g(1) = -1 + 3 = 2$. Preverba: $f(-2) = 4 - 4 - 1 = -1$ in $f(1) = 1 + 2 - 1 = 2$.« -/
theorem primer2_ordinati : (-(-2 : ℝ) ^ 2 + 3 = -4 + 3 ∧ (-4 : ℝ) + 3 = -1 ∧ -(1 : ℝ) ^ 2 + 3 = -1 + 3 ∧
      (-1 : ℝ) + 3 = 2) ∧ ((-2 : ℝ) ^ 2 + 2 * (-2) - 1 = 4 - 4 - 1 ∧ (4 : ℝ) - 4 - 1 = -1 ∧
      (1 : ℝ) ^ 2 + 2 * 1 - 1 = 1 + 2 - 1 ∧ (1 : ℝ) + 2 - 1 = 2) ∧
    graf (fun x => x ^ 2 + 2 * x - 1) ∩ graf (fun x => -x ^ 2 + 3) = {(-2, -1), (1, 2)} :=
  ⟨by norm_num, by norm_num, presek2 two_ne_zero (fun x => by ring) (by norm_num) (by norm_num)⟩

/-- Primer 2: x² + 2x − 1 = −x² + 3 ⇔ 2x² + 2x − 4 = 0 ⇔ x² + x − 2 = 0 ⇔ (x + 2)(x − 1) = 0 ⇔ x ∈ {−2, 1};
g(−2) = −4 + 3 = −1, g(1) = −1 + 3 = 2, f(−2) = 4 − 4 − 1 = −1, f(1) = 1 + 2 − 1 = 2.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer2
besedilo: »Izenačimo: enačba $x^2 + 2x - 1 = -x^2 + 3$. 2. Prenesemo na levo: enačba $2x^2 + 2x - 4 = 0$. Delimo z $2$, da so koeficienti manjši: enačba $x^2 + x - 2 = 0$. 3. Razcep $(x + 2)(x - 1) = 0$ da $x = -2$ in $x = 1$. 4. Ordinati iz preprostejše funkcije $g$: $g(-2) = -4 + 3 = -1$ in $g(1) = -1 + 3 = 2$. Preverba: $f(-2) = 4 - 4 - 1 = -1$ in $f(1) = 1 + 2 - 1 = 2$.« -/
theorem primer2 (x : ℝ) : (x ^ 2 + 2 * x - 1 = -x ^ 2 + 3 ↔ 2 * x ^ 2 + 2 * x - 4 = 0) ∧
    (2 * x ^ 2 + 2 * x - 4 = 0 ↔ x ^ 2 + x - 2 = 0) ∧ x ^ 2 + x - 2 = (x + 2) * (x - 1) ∧
    (x ^ 2 + 2 * x - 1 = -x ^ 2 + 3 ↔ x = -2 ∨ x = 1) ∧
    (-(-2 : ℝ) ^ 2 + 3 = -4 + 3 ∧ (-4 : ℝ) + 3 = -1 ∧ -(1 : ℝ) ^ 2 + 3 = -1 + 3 ∧ (-1 : ℝ) + 3 = 2) ∧
    ((-2 : ℝ) ^ 2 + 2 * (-2) - 1 = 4 - 4 - 1 ∧ (4 : ℝ) - 4 - 1 = -1 ∧ (1 : ℝ) ^ 2 + 2 * 1 - 1 = 1 + 2 - 1 ∧
      (1 : ℝ) + 2 - 1 = 2) := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by ring, ?_,
    by norm_num, by norm_num⟩
  rw [enacba_iff (P := 2 * ((x - -2) * (x - 1))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Primer 3, formula: D < 0 ⇒ parabola in premica nimata skupne točke, D = 0 ⇒ natanko eno.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-formula
besedilo: »$D < 0$: premica je mimobežnica; $D = 0$: premica je tangenta.« -/
theorem primer3_formula (a b c k n : ℝ) (ha : a ≠ 0) :
    ((b - k) ^ 2 - 4 * a * (c - n) < 0 → Mimobeznica (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n)) ∧
    ((b - k) ^ 2 - 4 * a * (c - n) = 0 → Tangenta (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n)) :=
  ⟨(lega a b c k n ha).2.2.2, (lega a b c k n ha).2.1.2⟩
/-- Predpostavki trditve `primer3_formula` se dasta izpolniti. -/
example := ((primer3_formula 1 0 1 0 0 one_ne_zero).1) (by norm_num)
/-- Predpostavki trditve `primer3_formula` se dasta izpolniti (drugi del). -/
example := ((primer3_formula 1 0 0 2 (-1) one_ne_zero).2) (by norm_num)

/-- Pot žogice in jeklenica y = 0,5x + n: razlika je −0,1x² + 1,5x − n, lega je odvisna od 2,25 − 0,4n.
pomozno -/
theorem jeklenica_lega (n : ℝ) : (Sekanta zoga (fun x => 0.5 * x + n) ↔ n < 5.625) ∧
    (Tangenta zoga (fun x => 0.5 * x + n) ↔ n = 5.625) ∧ (Mimobeznica zoga (fun x => 0.5 * x + n) ↔ 5.625 < n) := by
  obtain ⟨h2, h1, h0⟩ := lega_raz (f := zoga) (g := fun x => 0.5 * x + n) (A := -0.1) (B := 1.5) (C := -n) (by norm_num)
    fun x => by unfold zoga; ring
  rw [h2, h1, h0]
  exact ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith,
    by constructor <;> intro h <;> linarith⟩

/-- Primer 3, korak 1: enačba, množenje z −10.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-enacba
besedilo: »Izenačimo: enačba $-0{,}1x^2 + 2x = 0{,}5x + 6$. Prenesemo na levo in pomnožimo z $-10$, da se znebimo decimalk: enačba $x^2 - 15x + 60 = 0$.« -/
theorem primer3_enacba (x : ℝ) : (zoga x = 0.5 * x + 6 ↔ -0.1 * x ^ 2 + 2 * x = 0.5 * x + 6) ∧
    -10 * (-0.1 * x ^ 2 + 2 * x - (0.5 * x + 6)) = x ^ 2 - 15 * x + 60 ∧
    (-0.1 * x ^ 2 + 2 * x = 0.5 * x + 6 ↔ x ^ 2 - 15 * x + 60 = 0) :=
  ⟨Iff.rfl, by ring, by constructor <;> intro h <;> linarith⟩

/-- Primer 3, korak 2: D = 225 − 240 = −15 < 0, jeklenica in pot žogice nimata skupne točke.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-mimobeznica
besedilo: »Diskriminanta: $D = 225 - 240 = -15 < 0$. Jeklenica je mimobežnica, žogica je ne zadene.« -/
theorem primer3_mimobeznica : discrim (1 : ℝ) (-15) 60 = 225 - 240 ∧ (225 : ℝ) - 240 = -15 ∧ (-15 : ℝ) < 0 ∧
    Mimobeznica zoga (fun x => 0.5 * x + 6) :=
  ⟨by norm_num [discrim], by norm_num, by norm_num, (jeklenica_lega 6).2.2.2 (by norm_num)⟩

/-- Primer 3, korak 3: za premico y = 0,5x + n.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-n
besedilo: »Za premico $y = 0{,}5x + n$ enako dobimo enačbo $x^2 - 15x + 10n = 0$ z diskriminanto $D = 225 - 40n$.« -/
theorem primer3_n (n : ℝ) : (∀ x, zoga x = 0.5 * x + n ↔ x ^ 2 - 15 * x + 10 * n = 0) ∧
    discrim 1 (-15) (10 * n) = 225 - 40 * n :=
  ⟨fun x => by unfold zoga; constructor <;> intro h <;> linarith, by unfold discrim; ring⟩

/-- Primer 3, korak 4: dotik ⇔ D = 0 ⇔ n = 5,625, s preverbo.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-dotik
besedilo: »Dotik pomeni $D = 0$: iz $225 - 40n = 0$ sledi $n = 5{,}625$. Preverba: $225 - 40 \cdot 5{,}625 = 0$.« -/
theorem primer3_dotik (n : ℝ) : (Tangenta zoga (fun x => 0.5 * x + n) ↔ 225 - 40 * n = 0) ∧
    (225 - 40 * n = 0 ↔ n = 5.625) ∧ (225 : ℝ) - 40 * 5.625 = 0 := by
  have e : 225 - 40 * n = 0 ↔ n = 5.625 := by constructor <;> intro h <;> linarith
  exact ⟨(jeklenica_lega n).2.1.trans e.symm, e, by norm_num⟩

/-- Primer 3, korak 5: dvojna rešitev 15/2 = 7,5 (= −b/(2a) za a = 1, b = −15), ordinata na premici in na paraboli 9,375.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-dotikalisce
besedilo: »Pri $D = 0$ je dvojna rešitev $x = -\dfrac{b}{2a} = \dfrac{15}{2} = 7{,}5$. Ordinata: $0{,}5 \cdot 7{,}5 + 5{,}625 = 9{,}375$. Na paraboli: $-0{,}1 \cdot 7{,}5^2 + 2 \cdot 7{,}5 = 9{,}375$, ustreza.« -/
theorem primer3_dotikalisce : (∀ x : ℝ, x ^ 2 - 15 * x + 10 * 5.625 = 0 ↔ x = -(-15) / (2 * 1)) ∧
    (-(-15) / (2 * 1) : ℝ) = 15 / 2 ∧ (15 / 2 : ℝ) = 7.5 ∧ (0.5 : ℝ) * 7.5 + 5.625 = 9.375 ∧
    zoga 7.5 = -0.1 * 7.5 ^ 2 + 2 * 7.5 ∧ (-0.1 : ℝ) * 7.5 ^ 2 + 2 * 7.5 = 9.375 := by
  refine ⟨fun x => ?_, by norm_num, by norm_num, by norm_num, rfl, by norm_num⟩
  rw [res2 (A := 1) (r := 7.5) (s := 7.5) one_ne_zero (by ring), or_self]
  norm_num

/-- Primer 3, korak 6: prava jeklenica je pri vsakem x višje od tangente za 6 − 5,625 = 0,375.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-razlika
besedilo: »Razlaga: prava jeklenica je višje za $6 - 5{,}625 = 0{,}375\,\mathrm{m}$.« -/
theorem primer3_razlika (x : ℝ) : (0.5 * x + 6) - (0.5 * x + 5.625) = 6 - 5.625 ∧ (6 : ℝ) - 5.625 = 0.375 :=
  ⟨by ring, by norm_num⟩

/-- Primer 3, korak 7: brez skupne točke pri n = 6; pri n = 5,625 je edina skupna točka (7,5; 9,375); pot žogice je povsod
vsaj 0,375 m (37,5 cm) pod jeklenico in pri x = 7,5 natanko toliko.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3-odgovor
besedilo: »Odgovor: žogica jeklenice ne zadene. Ravno bi se je dotaknila, če bi bila jeklenica $y = 0{,}5x + 5{,}625$, v točki $(7{,}5; 9{,}375)$. Žogica gre torej pod jeklenico z navpično rezervo $37{,}5\,\mathrm{cm}$.« -/
theorem primer3_odgovor : graf zoga ∩ graf (fun x => 0.5 * x + 6) = ∅ ∧
    graf zoga ∩ graf (fun x => 0.5 * x + 5.625) = {(7.5, 9.375)} ∧ (∀ x, 0.375 ≤ (0.5 * x + 6) - zoga x) ∧
    (0.5 * 7.5 + 6) - zoga 7.5 = 0.375 ∧ (0.375 : ℝ) * 100 = 37.5 := by
  refine ⟨(jeklenica_lega 6).2.2.2 (by norm_num), ?_, fun x => ?_, by norm_num [zoga], by norm_num⟩
  · rw [presek2 (A := -0.1) (r := 7.5) (s := 7.5) (u := 9.375) (v := 9.375) (by norm_num)
      (fun x => by unfold zoga; ring) (by norm_num) (by norm_num), Set.pair_eq_singleton]
  · unfold zoga; nlinarith [sq_nonneg (x - 7.5)]

/-- Primer 3 a): −0,1x² + 2x = 0,5x + 6 ⇔ x² − 15x + 60 = 0 (·(−10)); D = 225 − 240 = −15 < 0, žogica
jeklenice ne zadene.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3a
besedilo: »Izenačimo: enačba $-0{,}1x^2 + 2x = 0{,}5x + 6$. Prenesemo na levo in pomnožimo z $-10$, da se znebimo decimalk: enačba $x^2 - 15x + 60 = 0$. 2. Diskriminanta: $D = 225 - 240 = -15 < 0$. Jeklenica je mimobežnica, žogica je ne zadene.« -/
theorem primer3a : (∀ x : ℝ, -0.1 * x ^ 2 + 2 * x = 0.5 * x + 6 ↔ x ^ 2 - 15 * x + 60 = 0) ∧
    ((-15 : ℝ) ^ 2 - 4 * 1 * 60 = 225 - 240 ∧ (225 : ℝ) - 240 = -15 ∧ (-15 : ℝ) < 0) ∧
    ∀ x : ℝ, -0.1 * x ^ 2 + 2 * x ≠ 0.5 * x + 6 := by
  refine ⟨fun x => by constructor <;> intro h <;> linarith, by norm_num, fun x h => ?_⟩
  nlinarith [sq_nonneg (x - 7.5)]

/-- Primer 3 b): −0,1x² + 2x = 0,5x + n ⇔ x² − 15x + 10n = 0; D = 225 − 40n; D = 0 ⇔ n = 5,625
(preverba 225 − 40·5,625 = 0).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3b-n
besedilo: »Za premico $y = 0{,}5x + n$ enako dobimo enačbo $x^2 - 15x + 10n = 0$ z diskriminanto $D = 225 - 40n$. 4. Dotik pomeni $D = 0$: iz $225 - 40n = 0$ sledi $n = 5{,}625$. Preverba: $225 - 40 \cdot 5{,}625 = 0$.« -/
theorem primer3b_n (n : ℝ) : (∀ x : ℝ, -0.1 * x ^ 2 + 2 * x = 0.5 * x + n ↔ x ^ 2 - 15 * x + 10 * n = 0) ∧
    (-15 : ℝ) ^ 2 - 4 * 1 * (10 * n) = 225 - 40 * n ∧ (225 - 40 * n = 0 ↔ n = 5.625) ∧
    (225 : ℝ) - 40 * 5.625 = 0 := by
  refine ⟨fun x => by constructor <;> intro h <;> linarith, by ring, by constructor <;> intro h <;> linarith,
    by norm_num⟩

/-- Primer 3 b), korak 5: pri n = 5,625 je edina skupna točka x = 15/2 = 7,5 (dvojna rešitev), ordinata
0,5·7,5 + 5,625 = 9,375, na paraboli −0,1·7,5² + 2·7,5 = 9,375; korak 6–7: 6 − 5,625 = 0,375, jeklenica
y = 0,5x + 6 je povsod vsaj 0,375 m (37,5 cm) nad žogico.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer3b
besedilo: »Pri $D = 0$ je dvojna rešitev $x = -\dfrac{b}{2a} = \dfrac{15}{2} = 7{,}5$. Ordinata: $0{,}5 \cdot 7{,}5 + 5{,}625 = 9{,}375$. Na paraboli: $-0{,}1 \cdot 7{,}5^2 + 2 \cdot 7{,}5 = 9{,}375$, ustreza. 6. Razlaga: prava jeklenica je višje za $6 - 5{,}625 = 0{,}375\,\mathrm{m}$. 7. Odgovor: žogica jeklenice ne zadene. Ravno bi se je dotaknila, če bi bila jeklenica $y = 0{,}5x + 5{,}625$, v točki $(7{,}5; 9{,}375)$. Žogica gre torej pod jeklenico z navpično rezervo $37{,}5\,\mathrm{cm}$.« -/
theorem primer3b (x : ℝ) : (-0.1 * x ^ 2 + 2 * x = 0.5 * x + 5.625 ↔ x = 7.5) ∧ (15 : ℝ) / 2 = 7.5 ∧
    (0.5 : ℝ) * 7.5 + 5.625 = 9.375 ∧ -0.1 * (7.5 : ℝ) ^ 2 + 2 * 7.5 = 9.375 ∧ (6 : ℝ) - 5.625 = 0.375 ∧
    0.375 ≤ (0.5 * x + 6) - (-0.1 * x ^ 2 + 2 * x) ∧ (0.375 : ℝ) * 100 = 37.5 := by
  refine ⟨⟨fun h => ?_, fun h => by subst h; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by nlinarith [sq_nonneg (x - 7.5)], by norm_num⟩
  have h0 : (x - 7.5) ^ 2 = 0 := by nlinarith
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h0
  linarith

/-- Primer 4, korak 1: razcep in množica rešitev (−2, 3).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer4-prva
besedilo: »Prva neenačba: razcep $(x - 3)(x + 2) < 0$. Parabola je odprta navzgor, pod osjo je med ničlama: $x \in (-2, 3)$.« -/
theorem primer4_prva : (∀ x : ℝ, x ^ 2 - x - 6 = (x - 3) * (x + 2)) ∧ {x : ℝ | (x - 3) * (x + 2) < 0} = Set.Ioo (-2) 3 :=
  ⟨fun x => by ring, Set.ext fun x => by
    change (x - 3) * (x + 2) < 0 ↔ _
    rw [show (x - 3) * (x + 2) = 1 * (x - -2) * (x - 3) by ring]
    exact (predznak 1 (-2) 3 x one_pos (by norm_num)).1⟩

/-- Primer 4, korak 2: razcep in množica rešitev (−∞, 0] ∪ [4, ∞).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer4-druga
besedilo: »Druga neenačba: razcep $x(x - 4) \ge 0$. Parabola je nad osjo ali na njej zunaj ničel: $x \in (-\infty, 0] \cup [4, \infty)$.« -/
theorem primer4_druga : (∀ x : ℝ, x ^ 2 - 4 * x = x * (x - 4)) ∧ {x : ℝ | x * (x - 4) ≥ 0} = Set.Iic 0 ∪ Set.Ici 4 :=
  ⟨fun x => by ring, Set.ext fun x => by
    change x * (x - 4) ≥ 0 ↔ _
    rw [ge_iff_le, show x * (x - 4) = 1 * (x - 0) * (x - 4) by ring]
    exact (predznak 1 0 4 x one_pos (by norm_num)).2.2.2⟩

/-- Primer 4 (sistem): x² − x − 6 = (x − 3)(x + 2) < 0 ⇔ −2 < x < 3; x² − 4x = x(x − 4) ≥ 0 ⇔ x ≤ 0 ali
x ≥ 4; sistem ⇔ −2 < x ≤ 0. Preizkus: pri 0 velja 0 − 0 − 6 < 0 in 0 ≥ 0, pri −2 je prva stran 0, pri
−1: 1 + 1 − 6 = −4 < 0 in 1 + 4 = 5 ≥ 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#primer4
besedilo: »$x \in (-2, 0]$. Del $[4, \infty)$ ne seka intervala $(-2, 3)$. Število $0$ je vključeno, ker velja $0 - 0 - 6 < 0$ in $0 \ge 0$. Število $-2$ ni, ker je tam prva stran enaka $0$, prva neenačba pa je stroga. Preizkus pri $x = -1$: $1 + 1 - 6 = -4 < 0$ in $1 + 4 = 5 \ge 0$.« -/
theorem primer4 (x : ℝ) : (x ^ 2 - x - 6 < 0 ↔ -2 < x ∧ x < 3) ∧ (x ^ 2 - 4 * x ≥ 0 ↔ x ≤ 0 ∨ 4 ≤ x) ∧
    ((x ^ 2 - x - 6 < 0 ∧ x ^ 2 - 4 * x ≥ 0) ↔ -2 < x ∧ x ≤ 0) ∧
    ((0 : ℝ) ^ 2 - 0 - 6 < 0 ∧ (0 : ℝ) ^ 2 - 4 * 0 ≥ 0) ∧ (-2 : ℝ) ^ 2 - (-2) - 6 = 0 ∧
    ((-1 : ℝ) ^ 2 - (-1) - 6 = -4 ∧ (-1 : ℝ) ^ 2 - 4 * (-1) = 5) := by
  have h1 : x ^ 2 - x - 6 < 0 ↔ -2 < x ∧ x < 3 := by
    rw [show x ^ 2 - x - 6 = 1 * (x - -2) * (x - 3) by ring]
    exact (predznak 1 (-2) 3 x one_pos (by norm_num)).1
  have h2 : x ^ 2 - 4 * x ≥ 0 ↔ x ≤ 0 ∨ 4 ≤ x := by
    rw [ge_iff_le, show x ^ 2 - 4 * x = 1 * (x - 0) * (x - 4) by ring]
    exact (predznak 1 0 4 x one_pos (by norm_num)).2.2.2
  refine ⟨h1, h2, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [h1, h2]
  constructor
  · rintro ⟨⟨a, b⟩, c | c⟩
    · exact ⟨a, c⟩
    · exfalso; linarith
  · rintro ⟨a, b⟩; exact ⟨⟨a, by linarith⟩, Or.inl b⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: rešitvi f(x) = 0 dasta presečišči z osjo x (premico y = 0), pri Lari tudi (20, 0), ki je pod pobočjem;
za drugo krivuljo g so abscise rešitve f(x) = g(x).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#napaka-nicle
besedilo: »Kot Lara rešiš $f(x) = 0$ in dobiš točko $(20, 0)$ v hribu. Ničle so presečišča z osjo $x$, torej s premico $y = 0$. Za drugo premico ali parabolo izenači $f(x) = g(x)$.« -/
theorem napaka_nicle : (∀ (f g : ℝ → ℝ) (x : ℝ), ((x, 0) ∈ graf f ∩ graf (fun _ => 0) ↔ f x = 0) ∧
      ((∃ y, (x, y) ∈ graf f ∩ graf g) ↔ f x = g x)) ∧ zoga 20 = 0 ∧ 0 < pobocje 20 := by
  refine ⟨fun f g x => ⟨?_, ?_⟩, by norm_num [zoga], by norm_num [pobocje]⟩
  · rw [tocka_preseka]; simp
  · simp only [tocka_preseka, exists_and_left, exists_eq, and_true]

/-- Pogoste napake 2: b² − 4ac pove le število presečišč z osjo x (k = n = 0), za premico y = kx + n odloča
(b − k)² − 4a(c − n); zgled: y = x² + 1 ima b² − 4ac = −4 < 0, premico y = 2 pa seka v dveh točkah.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#napaka-diskriminanta
besedilo: »Ta diskriminanta govori samo o osi $x$. Najprej vse prenesi na eno stran, nato izračunaj $D = (b - k)^2 - 4a(c - n)$.« -/
theorem napaka_diskriminanta (a b c k n : ℝ) (ha : a ≠ 0) :
    ((Sekanta (fun x => a * x ^ 2 + b * x + c) (fun _ => 0) ↔ 0 < b ^ 2 - 4 * a * c) ∧
      (Tangenta (fun x => a * x ^ 2 + b * x + c) (fun _ => 0) ↔ b ^ 2 - 4 * a * c = 0) ∧
      (Mimobeznica (fun x => a * x ^ 2 + b * x + c) (fun _ => 0) ↔ b ^ 2 - 4 * a * c < 0)) ∧
    (Sekanta (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n) ↔ 0 < (b - k) ^ 2 - 4 * a * (c - n)) ∧
    (0 : ℝ) ^ 2 - 4 * 1 * 1 < 0 ∧ Sekanta (fun x => 1 * x ^ 2 + 0 * x + 1) (fun _ => 2) :=
  ⟨lega_raz ha fun x => by ring, (lega a b c k n ha).1, by norm_num,
    (lega_raz (A := 1) (B := 0) (C := -1) one_ne_zero fun x => by ring).1.2 (by norm_num)⟩
/-- Predpostavka trditve `napaka_diskriminanta` se da izpolniti. -/
example := napaka_diskriminanta 1 (-4) 5 1 1 one_ne_zero

/-- Pogoste napake 3: presečišče je točka: pri x = 4 (primer 1: y = x² − 4x + 5 in y = x + 1) je na obeh grafih le točka
(4, 5); točka (4, y) z drugačnim y ni presečišče.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#napaka-abscisa
besedilo: »»Presečišče je $x = 4$.« Presečišče je točka. Izračunaj še ordinato, najlaže iz enačbe premice, in jo preveri na paraboli.« -/
theorem napaka_abscisa (y : ℝ) : ((4, y) ∈ graf (fun x => x ^ 2 - 4 * x + 5) ∩ graf (fun x => x + 1) ↔ y = 5) ∧
    (4 : ℝ) + 1 = 5 ∧ (4 : ℝ) ^ 2 - 4 * 4 + 5 = 5 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [tocka_preseka]; norm_num

/-- Pogoste napake 5: rešitev x(x − 4) ≥ 0 je (−∞, 0] ∪ [4, ∞), ne [0, 4] (npr. 2·(2 − 4) = −4 < 0).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#napaka-unija
besedilo: »neenačba $x(x - 4) \ge 0$ ima rešitev $(-\infty, 0] \cup [4, \infty)$, ne $[0, 4]$« -/
theorem napaka_unija : (∀ x : ℝ, x * (x - 4) ≥ 0 ↔ x ≤ 0 ∨ 4 ≤ x) ∧ (2 : ℝ) * (2 - 4) < 0 := by
  refine ⟨fun x => ?_, by norm_num⟩
  rw [ge_iff_le, show x * (x - 4) = 1 * (x - 0) * (x - 4) by ring]
  exact (predznak 1 0 4 x one_pos (by norm_num)).2.2.2

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: pri D > 0 sta presečišči natanko dve, z različnima abscisama x₁ < x₂ in ordinatama iz premice.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#povzetek-sekanta
besedilo: »$D > 0$: **sekanta**, dve presečišči.« -/
theorem povzetek_sekanta (a b c k n : ℝ) (ha : a ≠ 0) (hD : 0 < (b - k) ^ 2 - 4 * a * (c - n)) :
    ∃ x₁ x₂ : ℝ, x₁ < x₂ ∧
      graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n) = {(x₁, k * x₁ + n), (x₂, k * x₂ + n)} := by
  obtain ⟨u, v, huv, h⟩ := (parabola_premica a b c k n ha).2.1 hD
  have e : graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n) = {(u, k * u + n), (v, k * v + n)} := by
    ext ⟨x, y⟩
    rw [tocka_preseka, h x, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq, Prod.mk.injEq]
    constructor
    · rintro ⟨rfl | rfl, rfl⟩
      · exact Or.inl ⟨rfl, rfl⟩
      · exact Or.inr ⟨rfl, rfl⟩
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · exact ⟨Or.inl rfl, rfl⟩
      · exact ⟨Or.inr rfl, rfl⟩
  rcases lt_or_gt_of_ne huv with k1 | k1
  · exact ⟨u, v, k1, e⟩
  · exact ⟨v, u, k1, by rw [e, Set.pair_comm]⟩
/-- Predpostavki trditve `povzetek_sekanta` se dasta izpolniti. -/
example := povzetek_sekanta 1 (-4) 5 1 1 one_ne_zero (by norm_num)

/-- Povzetek: pri D = 0 je edina skupna točka dotikališče z absciso −(b − k)/(2a).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#povzetek-tangenta
besedilo: »$D = 0$: **tangenta**, dotikališče.« -/
theorem povzetek_tangenta (a b c k n : ℝ) (ha : a ≠ 0) (hD : (b - k) ^ 2 - 4 * a * (c - n) = 0) :
    graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n) =
      {(-(b - k) / (2 * a), k * (-(b - k) / (2 * a)) + n)} := by
  rw [presek2 (A := a) (r := -(b - k) / (2 * a)) (s := -(b - k) / (2 * a)) ha (fun x => ?_) rfl rfl,
    Set.pair_eq_singleton]
  have hc : c - n = (b - k) ^ 2 / (4 * a) := by field_simp; linarith
  rw [show a * x ^ 2 + b * x + c - (k * x + n) = a * x ^ 2 + (b - k) * x + (c - n) by ring, hc]
  field_simp; ring
/-- Predpostavki trditve `povzetek_tangenta` se dasta izpolniti. -/
example := povzetek_tangenta 1 0 0 2 (-1) one_ne_zero (by norm_num)

/-- Povzetek: pri D < 0 ni nobenega presečišča.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#povzetek-mimobeznica
besedilo: »$D < 0$: **mimobežnica**, ni presečišč.« -/
theorem povzetek_mimobeznica (a b c k n : ℝ) (ha : a ≠ 0) (hD : (b - k) ^ 2 - 4 * a * (c - n) < 0) (p : ℝ × ℝ) :
    ¬ (p ∈ graf (fun x => a * x ^ 2 + b * x + c) ∧ p ∈ graf (fun x => k * x + n)) := fun h => by
  have e := (lega a b c k n ha).2.2.2 hD
  have h' : p ∈ graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n) := h
  rw [Mimobeznica] at e
  rw [e] at h'; exact h'
/-- Predpostavki trditve `povzetek_mimobeznica` se dasta izpolniti. -/
example := povzetek_mimobeznica 1 0 1 0 0 one_ne_zero (by norm_num) (0, 0)

/-- Ponovitev: abscise skupnih točk grafov f in g so natanko rešitve enačbe f(x) = g(x).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#ponovitev-presecisca
besedilo: »Presečišča: $f(x) = g(x)$ (na pamet)« -/
theorem ponovitev_presecisca (f g : ℝ → ℝ) : Prod.fst '' (graf f ∩ graf g) = {x | f x = g x} := by
  ext x
  constructor
  · rintro ⟨⟨u, v⟩, h, rfl⟩; exact ((tocka_preseka f g u v).1 h).1
  · intro h; exact ⟨(x, g x), (tocka_preseka f g x _).2 ⟨h, rfl⟩, rfl⟩

/-- Ponovitev, postopek 1: f(x) = g(x) ⇔ f(x) − g(x) = 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#ponovitev-prenesi
besedilo: »Izenači $f(x) = g(x)$ in vse prenesi na eno stran.« -/
theorem ponovitev_prenesi (f g : ℝ → ℝ) (x : ℝ) : f x = g x ↔ f x - g x = 0 := sub_eq_zero.symm

/-- Ponovitev, Pazi na: ničle so presečišča z osjo x; za graf g, ki pri ničli nima vrednosti 0, ničla ni presečišče.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#pazi-nicle
besedilo: »Ničle so le presečišča z osjo $x$; za drug graf izenači $f(x) = g(x)$.« -/
theorem pazi_nicle (f g : ℝ → ℝ) (x : ℝ) : (f x = 0 ↔ (x, 0) ∈ graf f ∩ graf (fun _ => 0)) ∧
    ((∃ y, (x, y) ∈ graf f ∩ graf g) ↔ f x = g x) ∧ (f x = 0 ∧ g x ≠ 0 → ¬ ∃ y, (x, y) ∈ graf f ∩ graf g) := by
  have e : (∃ y, (x, y) ∈ graf f ∩ graf g) ↔ f x = g x := by
    simp only [tocka_preseka, exists_and_left, exists_eq, and_true]
  refine ⟨by rw [tocka_preseka]; simp, e, fun h => ?_⟩
  rw [e, h.1]; exact fun k => h.2 k.symm
/-- Predpostavka trditve `pazi_nicle` se da izpolniti (pot žogice in pobočje pri x = 20). -/
example := ((pazi_nicle zoga pobocje 20).2.2) ⟨by norm_num [zoga], by norm_num [pobocje]⟩

/-! ## Za maturo -/

/-- Za maturo 1, korak 1.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura1-enacba
besedilo: »Izenačimo desni strani: $2x^2 + x - 3 = 3x + 1$, torej $2x^2 - 2x - 4 = 0$ in po deljenju z $2$ enačba $x^2 - x - 2 = 0$.« -/
theorem matura1_enacba (x : ℝ) : (2 * x ^ 2 + x - 3 = 3 * x + 1 ↔ 2 * x ^ 2 - 2 * x - 4 = 0) ∧
    (2 * x ^ 2 - 2 * x - 4) / 2 = x ^ 2 - x - 2 ∧ (2 * x ^ 2 - 2 * x - 4 = 0 ↔ x ^ 2 - x - 2 = 0) :=
  ⟨by constructor <;> intro h <;> linarith, by ring, by constructor <;> intro h <;> linarith⟩

/-- Za maturo 1, korak 2.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura1-razcep
besedilo: »Razcep $(x - 2)(x + 1) = 0$ da $x_1 = -1$ in $x_2 = 2$.« -/
theorem matura1_razcep (x : ℝ) : x ^ 2 - x - 2 = (x - 2) * (x + 1) ∧ ((x - 2) * (x + 1) = 0 ↔ x = -1 ∨ x = 2) :=
  ⟨by ring, res2 one_ne_zero (by ring)⟩

/-- Za maturo 1, koraka 3 in 4: ordinati, preverba, presek {(−1, −2), (2, 7)}.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura1-ordinati
besedilo: »Ordinati iz enačbe premice: $3 \cdot (-1) + 1 = -2$ in $3 \cdot 2 + 1 = 7$. Preverba na paraboli: $2 - 1 - 3 = -2$ in $8 + 2 - 3 = 7$.« -/
theorem matura1_ordinati : ((3 : ℝ) * (-1) + 1 = -2 ∧ (3 : ℝ) * 2 + 1 = 7) ∧
    (2 * (-1 : ℝ) ^ 2 + -1 - 3 = 2 - 1 - 3 ∧ (2 : ℝ) - 1 - 3 = -2 ∧ 2 * (2 : ℝ) ^ 2 + 2 - 3 = 8 + 2 - 3 ∧
      (8 : ℝ) + 2 - 3 = 7) ∧ graf (fun x => 2 * x ^ 2 + x - 3) ∩ graf (fun x => 3 * x + 1) = {(-1, -2), (2, 7)} :=
  ⟨by norm_num, by norm_num, presek2 two_ne_zero (fun x => by ring) (by norm_num) (by norm_num)⟩

/-- Za maturo, naloga 1: 2x² + x − 3 = 3x + 1 ⇔ 2x² − 2x − 4 = 0 ⇔ x² − x − 2 = 0 ⇔ (x − 2)(x + 1) = 0
⇔ x ∈ {−1, 2}; ordinati 3·(−1) + 1 = −2, 3·2 + 1 = 7; preverba 2 − 1 − 3 = −2, 8 + 2 − 3 = 7.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura1
besedilo: »Izenačimo desni strani: $2x^2 + x - 3 = 3x + 1$, torej $2x^2 - 2x - 4 = 0$ in po deljenju z $2$ enačba $x^2 - x - 2 = 0$. 2. Razcep $(x - 2)(x + 1) = 0$ da $x_1 = -1$ in $x_2 = 2$. 3. Ordinati iz enačbe premice: $3 \cdot (-1) + 1 = -2$ in $3 \cdot 2 + 1 = 7$. Preverba na paraboli: $2 - 1 - 3 = -2$ in $8 + 2 - 3 = 7$.« -/
theorem matura1 (x : ℝ) : (2 * x ^ 2 + x - 3 = 3 * x + 1 ↔ 2 * x ^ 2 - 2 * x - 4 = 0) ∧
    (2 * x ^ 2 - 2 * x - 4 = 0 ↔ x ^ 2 - x - 2 = 0) ∧ x ^ 2 - x - 2 = (x - 2) * (x + 1) ∧
    (2 * x ^ 2 + x - 3 = 3 * x + 1 ↔ x = -1 ∨ x = 2) ∧ (3 * (-1 : ℝ) + 1 = -2 ∧ 3 * (2 : ℝ) + 1 = 7) ∧
    (2 * (-1 : ℝ) ^ 2 + (-1) - 3 = 2 - 1 - 3 ∧ (2 : ℝ) - 1 - 3 = -2 ∧ 2 * (2 : ℝ) ^ 2 + 2 - 3 = 8 + 2 - 3 ∧
      (8 : ℝ) + 2 - 3 = 7) := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by ring, ?_,
    by norm_num, by norm_num⟩
  rw [enacba_iff (P := 2 * ((x - -1) * (x - 2))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Za maturo 2 a), korak 1.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2-enacba
besedilo: »a) $x^2 - 4x + 3 = -x^2 + 2x + 3$ da $2x^2 - 6x = 0$, torej $2x(x - 3) = 0$ in $x = 0$ ali $x = 3$.« -/
theorem matura2_enacba (x : ℝ) : (x ^ 2 - 4 * x + 3 = -x ^ 2 + 2 * x + 3 ↔ 2 * x ^ 2 - 6 * x = 0) ∧
    (2 * x ^ 2 - 6 * x = 0 ↔ 2 * x * (x - 3) = 0) ∧ (2 * x * (x - 3) = 0 ↔ x = 0 ∨ x = 3) :=
  ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, res2 two_ne_zero (by ring)⟩

/-- Za maturo 2 a), korak 2: f(0) = 3, f(3) = 0, presek grafov {(0, 3), (3, 0)}.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2-tocki
besedilo: »a) $f(0) = 3$ in $f(3) = 9 - 12 + 3 = 0$, zato sta presečišči $(0, 3)$ in $(3, 0)$.« -/
theorem matura2_tocki : (0 : ℝ) ^ 2 - 4 * 0 + 3 = 3 ∧ ((3 : ℝ) ^ 2 - 4 * 3 + 3 = 9 - 12 + 3 ∧ (9 : ℝ) - 12 + 3 = 0) ∧
    graf (fun x => x ^ 2 - 4 * x + 3) ∩ graf (fun x => -x ^ 2 + 2 * x + 3) = {(0, 3), (3, 0)} :=
  ⟨by norm_num, by norm_num, presek2 two_ne_zero (fun x => by ring) (by norm_num) (by norm_num)⟩

/-- Za maturo 2 b), graf f: ničli 1 in 3; f(x) = (x − 2)² − 1, zato je teme (2, −1) najnižja točka (odprta navzgor),
f(2) = 4 − 8 + 3 = −1.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2-graf-f
besedilo: »b) Graf $f$: ničli $1$ in $3$, teme $(2, -1)$, ker je $f(2) = 4 - 8 + 3 = -1$; parabola je odprta navzgor.« -/
theorem matura2_graf_f (x : ℝ) : (x ^ 2 - 4 * x + 3 = 0 ↔ x = 1 ∨ x = 3) ∧ x ^ 2 - 4 * x + 3 = 1 * (x - 2) ^ 2 + -1 ∧
    -1 ≤ x ^ 2 - 4 * x + 3 ∧ ((2 : ℝ) ^ 2 - 4 * 2 + 3 = 4 - 8 + 3 ∧ (4 : ℝ) - 8 + 3 = -1) :=
  ⟨res2 one_ne_zero (by ring), by ring, by nlinarith [sq_nonneg (x - 2)], by norm_num⟩

/-- Za maturo 2 b), graf g: −x² + 2x + 3 = 0 ⇔ x² − 2x − 3 = 0 ⇔ x ∈ {−1, 3}; g(x) = −(x − 1)² + 4, zato je teme (1, 4)
najvišja točka (odprta navzdol), g(1) = −1 + 2 + 3 = 4.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2-graf-g
besedilo: »b) Graf $g$: iz $x^2 - 2x - 3 = 0$ ničli $-1$ in $3$, teme $(1, 4)$, ker je $g(1) = -1 + 2 + 3 = 4$; parabola je odprta navzdol.« -/
theorem matura2_graf_g (x : ℝ) : (-x ^ 2 + 2 * x + 3 = 0 ↔ x ^ 2 - 2 * x - 3 = 0) ∧
    (x ^ 2 - 2 * x - 3 = 0 ↔ x = -1 ∨ x = 3) ∧ -x ^ 2 + 2 * x + 3 = -1 * (x - 1) ^ 2 + 4 ∧ -x ^ 2 + 2 * x + 3 ≤ 4 ∧
    (-(1 : ℝ) ^ 2 + 2 * 1 + 3 = -1 + 2 + 3 ∧ (-1 : ℝ) + 2 + 3 = 4) :=
  ⟨by constructor <;> intro h <;> linarith, res2 one_ne_zero (by ring), by ring, by nlinarith [sq_nonneg (x - 1)],
    by norm_num⟩

/-- Za maturo, naloga 2 a): f(x) = x² − 4x + 3, g(x) = −x² + 2x + 3: f = g ⇔ 2x² − 6x = 0 ⇔ 2x(x − 3) = 0
⇔ x ∈ {0, 3}; f(0) = 3, f(3) = 9 − 12 + 3 = 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2a
besedilo: »$x^2 - 4x + 3 = -x^2 + 2x + 3$ da $2x^2 - 6x = 0$, torej $2x(x - 3) = 0$ in $x = 0$ ali $x = 3$. 2. a) $f(0) = 3$ in $f(3) = 9 - 12 + 3 = 0$« -/
theorem matura2a (x : ℝ) : (x ^ 2 - 4 * x + 3 = -x ^ 2 + 2 * x + 3 ↔ 2 * x ^ 2 - 6 * x = 0) ∧
    2 * x ^ 2 - 6 * x = 2 * x * (x - 3) ∧ (x ^ 2 - 4 * x + 3 = -x ^ 2 + 2 * x + 3 ↔ x = 0 ∨ x = 3) ∧
    (0 : ℝ) ^ 2 - 4 * 0 + 3 = 3 ∧ ((3 : ℝ) ^ 2 - 4 * 3 + 3 = 9 - 12 + 3 ∧ (9 : ℝ) - 12 + 3 = 0) := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, ?_, by norm_num, by norm_num⟩
  rw [enacba_iff (P := 2 * ((x - 0) * (x - 3))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Za maturo, naloga 2 b): f ima ničli 1 in 3 ter teme (2, −1) (f(2) = 4 − 8 + 3 = −1, najmanjša vrednost,
odprta navzgor); g ima ničli −1 in 3 (x² − 2x − 3 = 0) ter teme (1, 4) (g(1) = −1 + 2 + 3 = 4, največja
vrednost, odprta navzdol).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2b
besedilo: »Graf $f$: ničli $1$ in $3$, teme $(2, -1)$, ker je $f(2) = 4 - 8 + 3 = -1$; parabola je odprta navzgor. 4. b) Graf $g$: iz $x^2 - 2x - 3 = 0$ ničli $-1$ in $3$, teme $(1, 4)$, ker je $g(1) = -1 + 2 + 3 = 4$; parabola je odprta navzdol.« -/
theorem matura2b (x : ℝ) : (x ^ 2 - 4 * x + 3 = 0 ↔ x = 1 ∨ x = 3) ∧
    ((2 : ℝ) ^ 2 - 4 * 2 + 3 = 4 - 8 + 3 ∧ (4 : ℝ) - 8 + 3 = -1) ∧ -1 ≤ x ^ 2 - 4 * x + 3 ∧
    (-x ^ 2 + 2 * x + 3 = 0 ↔ x ^ 2 - 2 * x - 3 = 0) ∧ (x ^ 2 - 2 * x - 3 = 0 ↔ x = -1 ∨ x = 3) ∧
    (-(1 : ℝ) ^ 2 + 2 * 1 + 3 = -1 + 2 + 3 ∧ (-1 : ℝ) + 2 + 3 = 4) ∧ -x ^ 2 + 2 * x + 3 ≤ 4 := by
  refine ⟨?_, by norm_num, by nlinarith [sq_nonneg (x - 2)], by constructor <;> intro h <;> linarith, ?_,
    by norm_num, by nlinarith [sq_nonneg (x - 1)]⟩
  · rw [enacba_iff (P := (x - 1) * (x - 3)) (by ring), dva_faktorja]
  · rw [enacba_iff (P := (x - -1) * (x - 3)) (by ring), dva_faktorja]

/-- Za maturo, naloga 2 c) (`RACUN`): f(x) < g(x) ⇔ 0 < x < 3 (med presečiščema).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2c
besedilo: »c) Med presečiščema je parabola $f$ pod parabolo $g$: $x \in (0, 3)$.« -/
theorem matura2c (x : ℝ) : x ^ 2 - 4 * x + 3 < -x ^ 2 + 2 * x + 3 ↔ 0 < x ∧ x < 3 := by
  rw [← sub_neg (a := x ^ 2 - 4 * x + 3),
    show x ^ 2 - 4 * x + 3 - (-x ^ 2 + 2 * x + 3) = 2 * (x - 0) * (x - 3) by ring]
  exact (predznak 2 0 3 x (by norm_num) (by norm_num)).1

/-- Za maturo 2 d), korak 6: enačba za presek s premico y = 4x + n in diskriminanta 52 + 4n.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2-premica
besedilo: »d) $x^2 - 4x + 3 = 4x + n$ da $x^2 - 8x + 3 - n = 0$ z diskriminanto $D = 64 - 4(3 - n) = 52 + 4n$.« -/
theorem matura2_premica (n : ℝ) : (∀ x : ℝ, x ^ 2 - 4 * x + 3 = 4 * x + n ↔ x ^ 2 - 8 * x + 3 - n = 0) ∧
    discrim 1 (-8) (3 - n) = 64 - 4 * (3 - n) ∧ 64 - 4 * (3 - n) = 52 + 4 * n :=
  ⟨fun x => by constructor <;> intro h <;> linarith, by unfold discrim; ring, by ring⟩

/-- Za maturo 2 d), korak 7: tangenta ⇔ 52 + 4n = 0 ⇔ n = −13; dvojna rešitev 8/2 = 4, ordinata 3, preverba f(4) = 3.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2-tangenta
besedilo: »d) Tangenta pomeni $D = 0$, torej $n = -13$. Dvojna rešitev je $x = \dfrac{8}{2} = 4$, ordinata $4 \cdot 4 - 13 = 3$; preverba: $f(4) = 16 - 16 + 3 = 3$.« -/
theorem matura2_tangenta (n : ℝ) : (Tangenta (fun x => x ^ 2 - 4 * x + 3) (fun x => 4 * x + n) ↔ 52 + 4 * n = 0) ∧
    (52 + 4 * n = 0 ↔ n = -13) ∧ (∀ x : ℝ, x ^ 2 - 8 * x + 3 - -13 = 0 ↔ x = 8 / 2) ∧ (8 / 2 : ℝ) = 4 ∧
    (4 : ℝ) * 4 - 13 = 3 ∧ ((4 : ℝ) ^ 2 - 4 * 4 + 3 = 16 - 16 + 3 ∧ (16 : ℝ) - 16 + 3 = 3) := by
  refine ⟨?_, by constructor <;> intro h <;> linarith, fun x => ?_, by norm_num, by norm_num, by norm_num⟩
  · rw [(lega_raz (A := 1) (B := -8) (C := 3 - n) one_ne_zero fun x => by ring).2.1]
    constructor <;> intro h <;> linarith
  · rw [res2 (A := 1) (r := 4) (s := 4) one_ne_zero (by ring), or_self]; norm_num

/-- Za maturo 2, odgovor: presek grafov, množica f < g in edina tangenta y = 4x − 13 z dotikališčem (4, 3).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2-odgovor
besedilo: »Odgovor: a) $(0, 3)$ in $(3, 0)$; c) $x \in (0, 3)$; d) $n = -13$, dotikališče $(4, 3)$.« -/
theorem matura2_odgovor :
    graf (fun x => x ^ 2 - 4 * x + 3) ∩ graf (fun x => -x ^ 2 + 2 * x + 3) = {(0, 3), (3, 0)} ∧
    {x : ℝ | x ^ 2 - 4 * x + 3 < -x ^ 2 + 2 * x + 3} = Set.Ioo 0 3 ∧
    (∀ n, Tangenta (fun x => x ^ 2 - 4 * x + 3) (fun x => 4 * x + n) ↔ n = -13) ∧
    graf (fun x => x ^ 2 - 4 * x + 3) ∩ graf (fun x => 4 * x + -13) = {(4, 3)} := by
  refine ⟨matura2_tocki.2.2, Set.ext fun x => ?_, fun n => (matura2_tangenta n).1.trans (matura2_tangenta n).2.1, ?_⟩
  · change _ < _ ↔ _
    rw [← sub_neg, show x ^ 2 - 4 * x + 3 - (-x ^ 2 + 2 * x + 3) = 2 * (x - 0) * (x - 3) by ring]
    exact (predznak 2 0 3 x two_pos (by norm_num)).1
  · rw [presek2 (A := 1) (r := 4) (s := 4) (u := 3) (v := 3) one_ne_zero (fun x => by ring) (by norm_num) (by norm_num),
      Set.pair_eq_singleton]

/-- Za maturo, naloga 2 d): x² − 4x + 3 = 4x + n ⇔ x² − 8x + 3 − n = 0; D = 64 − 4(3 − n) = 52 + 4n;
D = 0 ⇔ n = −13; tedaj je edina skupna točka x = 8/2 = 4, ordinata 4·4 − 13 = 3 = f(4) = 16 − 16 + 3.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura2d
besedilo: »$x^2 - 4x + 3 = 4x + n$ da $x^2 - 8x + 3 - n = 0$ z diskriminanto $D = 64 - 4(3 - n) = 52 + 4n$. 7. d) Tangenta pomeni $D = 0$, torej $n = -13$. Dvojna rešitev je $x = \dfrac{8}{2} = 4$, ordinata $4 \cdot 4 - 13 = 3$; preverba: $f(4) = 16 - 16 + 3 = 3$.« -/
theorem matura2d (n x : ℝ) : (x ^ 2 - 4 * x + 3 = 4 * x + n ↔ x ^ 2 - 8 * x + 3 - n = 0) ∧
    ((-8 : ℝ) ^ 2 - 4 * 1 * (3 - n) = 64 - 4 * (3 - n) ∧ 64 - 4 * (3 - n) = 52 + 4 * n) ∧
    (52 + 4 * n = 0 ↔ n = -13) ∧ (x ^ 2 - 4 * x + 3 = 4 * x + -13 ↔ x = 4) ∧ (8 : ℝ) / 2 = 4 ∧
    (4 : ℝ) * 4 - 13 = 3 ∧ ((4 : ℝ) ^ 2 - 4 * 4 + 3 = 16 - 16 + 3 ∧ (16 : ℝ) - 16 + 3 = 3) := by
  refine ⟨by constructor <;> intro h <;> linarith, ⟨by ring, by ring⟩, by constructor <;> intro h <;> linarith,
    ?_, by norm_num, by norm_num, by norm_num⟩
  rw [enacba_iff (P := (x - 4) * (x - 4)) (by ring), dva_faktorja, or_self]

/-- Za maturo 3 a), korak 1.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3-enacba
besedilo: »a) $x^2 - 4 = -x^2 + 2x + 8$ da $2x^2 - 2x - 12 = 0$, torej $x^2 - x - 6 = 0$ in $(x - 3)(x + 2) = 0$: $x = -2$ ali $x = 3$.« -/
theorem matura3_enacba (x : ℝ) : (x ^ 2 - 4 = -x ^ 2 + 2 * x + 8 ↔ 2 * x ^ 2 - 2 * x - 12 = 0) ∧
    (2 * x ^ 2 - 2 * x - 12 = 0 ↔ x ^ 2 - x - 6 = 0) ∧ (x ^ 2 - x - 6 = 0 ↔ (x - 3) * (x + 2) = 0) ∧
    ((x - 3) * (x + 2) = 0 ↔ x = -2 ∨ x = 3) :=
  ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith,
    by constructor <;> intro h <;> linarith, res2 one_ne_zero (by ring)⟩

/-- Za maturo 3 a), korak 2: f(−2) = 0, f(3) = 5, presek {(−2, 0), (3, 5)}.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3-tocki
besedilo: »a) $f(-2) = 0$ in $f(3) = 5$, zato sta presečišči $(-2, 0)$ in $(3, 5)$.« -/
theorem matura3_tocki : (-2 : ℝ) ^ 2 - 4 = 0 ∧ (3 : ℝ) ^ 2 - 4 = 5 ∧
    graf (fun x => x ^ 2 - 4) ∩ graf (fun x => -x ^ 2 + 2 * x + 8) = {(-2, 0), (3, 5)} :=
  ⟨by norm_num, by norm_num, presek2 two_ne_zero (fun x => by ring) (by norm_num) (by norm_num)⟩

/-- Za maturo, naloga 3 a): f(x) = x² − 4, g(x) = −x² + 2x + 8: f = g ⇔ 2x² − 2x − 12 = 0 ⇔ x² − x − 6 = 0
⇔ (x − 3)(x + 2) = 0 ⇔ x ∈ {−2, 3}; f(−2) = 0, f(3) = 5.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3a
besedilo: »$x^2 - 4 = -x^2 + 2x + 8$ da $2x^2 - 2x - 12 = 0$, torej $x^2 - x - 6 = 0$ in $(x - 3)(x + 2) = 0$: $x = -2$ ali $x = 3$. 2. a) $f(-2) = 0$ in $f(3) = 5$« -/
theorem matura3a (x : ℝ) : (x ^ 2 - 4 = -x ^ 2 + 2 * x + 8 ↔ 2 * x ^ 2 - 2 * x - 12 = 0) ∧
    (2 * x ^ 2 - 2 * x - 12 = 0 ↔ x ^ 2 - x - 6 = 0) ∧ x ^ 2 - x - 6 = (x - 3) * (x + 2) ∧
    (x ^ 2 - 4 = -x ^ 2 + 2 * x + 8 ↔ x = -2 ∨ x = 3) ∧ (-2 : ℝ) ^ 2 - 4 = 0 ∧ (3 : ℝ) ^ 2 - 4 = 5 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by ring, ?_,
    by norm_num, by norm_num⟩
  rw [enacba_iff (P := 2 * ((x - -2) * (x - 3))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Za maturo, naloga 3 b): f ima ničli ±2 in teme (0, −4) (minimum); g: x² − 2x − 8 = (x + 2)(x − 4), ničli
−2 in 4, teme (1, 9) (g(1) = −1 + 2 + 8 = 9, maksimum).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3b
besedilo: »b) Graf $f$: ničli $-2$ in $2$, teme $(0, -4)$, odprt navzgor. Graf $g$: iz $x^2 - 2x - 8 = (x + 2)(x - 4) = 0$ ničli $-2$ in $4$, teme $(1, 9)$, odprt navzdol. Grafa se sekata v $(-2, 0)$ in $(3, 5)$.« -/
theorem matura3b (x : ℝ) : (x ^ 2 - 4 = 0 ↔ x = 2 ∨ x = -2) ∧ -4 ≤ x ^ 2 - 4 ∧
    x ^ 2 - 2 * x - 8 = (x + 2) * (x - 4) ∧ (-x ^ 2 + 2 * x + 8 = 0 ↔ x = -2 ∨ x = 4) ∧
    -(1 : ℝ) ^ 2 + 2 * 1 + 8 = 9 ∧ -x ^ 2 + 2 * x + 8 ≤ 9 := by
  refine ⟨?_, by nlinarith [sq_nonneg x], by ring, ?_, by norm_num, by nlinarith [sq_nonneg (x - 1)]⟩
  · rw [enacba_iff (P := (x - 2) * (x - -2)) (by ring), dva_faktorja]
  · rw [enacba_iff (P := -1 * ((x - -2) * (x - 4))) (by ring), mul_eq_zero, dva_faktorja,
      or_iff_right (by norm_num)]

/-- Za maturo, naloga 3 c): f(x) < 0 ⇔ −2 < x < 2; g(x) ≥ 5 ⇔ −x² + 2x + 3 ≥ 0 ⇔ x² − 2x − 3 ≤ 0
⇔ (x + 1)(x − 3) ≤ 0 ⇔ −1 ≤ x ≤ 3; sistem ⇔ −1 ≤ x < 2; f(−1) = −3 < 0, g(−1) = 5, f(2) = 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3c
besedilo: »$f(x) < 0$: parabola $f$ je pod osjo med ničlama, $x \in (-2, 2)$. 5. c) $g(x) \ge 5$: $-x^2 + 2x + 3 \ge 0$, torej $x^2 - 2x - 3 \le 0$ in $(x + 1)(x - 3) \le 0$, $x \in [-1, 3]$. 6. c) Presek: $x \in [-1, 2)$. Število $-1$ je vključeno, ker velja $f(-1) = -3 < 0$ in $g(-1) = 5$; število $2$ ni, ker je $f(2) = 0$.« -/
theorem matura3c (x : ℝ) : (x ^ 2 - 4 < 0 ↔ -2 < x ∧ x < 2) ∧
    (-x ^ 2 + 2 * x + 8 ≥ 5 ↔ -x ^ 2 + 2 * x + 3 ≥ 0) ∧ (-x ^ 2 + 2 * x + 3 ≥ 0 ↔ x ^ 2 - 2 * x - 3 ≤ 0) ∧
    x ^ 2 - 2 * x - 3 = (x + 1) * (x - 3) ∧ (x ^ 2 - 2 * x - 3 ≤ 0 ↔ -1 ≤ x ∧ x ≤ 3) ∧
    ((x ^ 2 - 4 < 0 ∧ -x ^ 2 + 2 * x + 8 ≥ 5) ↔ -1 ≤ x ∧ x < 2) ∧
    (-1 : ℝ) ^ 2 - 4 = -3 ∧ -(-1 : ℝ) ^ 2 + 2 * (-1) + 8 = 5 ∧ (2 : ℝ) ^ 2 - 4 = 0 := by
  have h1 : x ^ 2 - 4 < 0 ↔ -2 < x ∧ x < 2 := by
    rw [show x ^ 2 - 4 = 1 * (x - -2) * (x - 2) by ring]
    exact (predznak 1 (-2) 2 x one_pos (by norm_num)).1
  have h2 : x ^ 2 - 2 * x - 3 ≤ 0 ↔ -1 ≤ x ∧ x ≤ 3 := by
    rw [show x ^ 2 - 2 * x - 3 = 1 * (x - -1) * (x - 3) by ring]
    exact (predznak 1 (-1) 3 x one_pos (by norm_num)).2.1
  have h3 : -x ^ 2 + 2 * x + 8 ≥ 5 ↔ x ^ 2 - 2 * x - 3 ≤ 0 := by
    constructor <;> intro h <;> linarith
  refine ⟨h1, by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by ring, h2,
    ?_, by norm_num, by norm_num, by norm_num⟩
  rw [h1, h3, h2]
  constructor
  · rintro ⟨⟨_, b⟩, c, _⟩; exact ⟨c, b⟩
  · rintro ⟨a, b⟩; exact ⟨⟨by linarith, b⟩, a, by linarith⟩

/-- Za maturo 3 c), korak 4: f(x) < 0 natanko na (−2, 2).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3-f-neg
besedilo: »c) $f(x) < 0$: parabola $f$ je pod osjo med ničlama, $x \in (-2, 2)$.« -/
theorem matura3_f_neg : {x : ℝ | x ^ 2 - 4 < 0} = Set.Ioo (-2) 2 := Set.ext fun x => (matura3c x).1

/-- Za maturo 3 c), korak 5: g(x) ≥ 5 v korakih do [−1, 3].
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3-g-5
besedilo: »c) $g(x) \ge 5$: $-x^2 + 2x + 3 \ge 0$, torej $x^2 - 2x - 3 \le 0$ in $(x + 1)(x - 3) \le 0$, $x \in [-1, 3]$.« -/
theorem matura3_g_5 (x : ℝ) : (-x ^ 2 + 2 * x + 8 ≥ 5 ↔ -x ^ 2 + 2 * x + 3 ≥ 0) ∧
    (-x ^ 2 + 2 * x + 3 ≥ 0 ↔ x ^ 2 - 2 * x - 3 ≤ 0) ∧ (x ^ 2 - 2 * x - 3 ≤ 0 ↔ (x + 1) * (x - 3) ≤ 0) ∧
    ((x + 1) * (x - 3) ≤ 0 ↔ x ∈ Set.Icc (-1) 3) := by
  have h := matura3c x
  exact ⟨h.2.1, h.2.2.1, by rw [h.2.2.2.1], by rw [← h.2.2.2.1]; exact h.2.2.2.2.1⟩

/-- Za maturo 3 c), korak 6: presek [−1, 2); −1 je vključen (f(−1) = −3 < 0, g(−1) = 5), 2 ni (f(2) = 0).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3-presek
besedilo: »c) Presek: $x \in [-1, 2)$. Število $-1$ je vključeno, ker velja $f(-1) = -3 < 0$ in $g(-1) = 5$; število $2$ ni, ker je $f(2) = 0$.« -/
theorem matura3_presek : {x : ℝ | x ^ 2 - 4 < 0} ∩ {x : ℝ | -x ^ 2 + 2 * x + 8 ≥ 5} = Set.Ico (-1) 2 ∧
    ((-1 : ℝ) ^ 2 - 4 = -3 ∧ (-3 : ℝ) < 0 ∧ -(-1 : ℝ) ^ 2 + 2 * (-1) + 8 = 5) ∧ (2 : ℝ) ^ 2 - 4 = 0 ∧
    (-1 : ℝ) ∈ Set.Ico (-1 : ℝ) 2 ∧ (2 : ℝ) ∉ Set.Ico (-1 : ℝ) 2 :=
  ⟨Set.ext fun x => (matura3c x).2.2.2.2.2.1, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Za maturo, naloga 3 d): f(x) ≥ 0 ⇔ x ≤ −2 ali x ≥ 2; f(x) ≤ g(x) ⇔ x² − x − 6 ≤ 0 ⇔ −2 ≤ x ≤ 3;
0 ≤ f(x) ≤ g(x) ⇔ x ∈ {−2} ∪ [2, 3].
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3d
besedilo: »$f(x) \ge 0$: zunaj ničel z njima, $x \in (-\infty, -2] \cup [2, \infty)$. 8. d) $f(x) \le g(x)$: $x^2 - x - 6 \le 0$, $x \in [-2, 3]$ (med presečiščema grafov). 9. d) Presek je $\{-2\} \cup [2, 3]$.« -/
theorem matura3d (x : ℝ) : (x ^ 2 - 4 ≥ 0 ↔ x ≤ -2 ∨ 2 ≤ x) ∧
    (x ^ 2 - 4 ≤ -x ^ 2 + 2 * x + 8 ↔ x ^ 2 - x - 6 ≤ 0) ∧ (x ^ 2 - x - 6 ≤ 0 ↔ -2 ≤ x ∧ x ≤ 3) ∧
    ((0 ≤ x ^ 2 - 4 ∧ x ^ 2 - 4 ≤ -x ^ 2 + 2 * x + 8) ↔ x = -2 ∨ (2 ≤ x ∧ x ≤ 3)) := by
  have h1 : x ^ 2 - 4 ≥ 0 ↔ x ≤ -2 ∨ 2 ≤ x := by
    rw [ge_iff_le, show x ^ 2 - 4 = 1 * (x - -2) * (x - 2) by ring]
    exact (predznak 1 (-2) 2 x one_pos (by norm_num)).2.2.2
  have h2 : x ^ 2 - x - 6 ≤ 0 ↔ -2 ≤ x ∧ x ≤ 3 := by
    rw [show x ^ 2 - x - 6 = 1 * (x - -2) * (x - 3) by ring]
    exact (predznak 1 (-2) 3 x one_pos (by norm_num)).2.1
  have h3 : x ^ 2 - 4 ≤ -x ^ 2 + 2 * x + 8 ↔ x ^ 2 - x - 6 ≤ 0 := by
    constructor <;> intro h <;> linarith
  refine ⟨h1, h3, h2, ?_⟩
  have h1' : 0 ≤ x ^ 2 - 4 ↔ x ≤ -2 ∨ 2 ≤ x := h1
  rw [h1', h3, h2]
  constructor
  · rintro ⟨a | a, b, c⟩
    · left; linarith
    · right; exact ⟨a, c⟩
  · rintro (h | ⟨a, b⟩)
    · subst h; norm_num
    · exact ⟨Or.inr a, by linarith, b⟩

/-- Za maturo 3 d), korak 7: f(x) ≥ 0 natanko na (−∞, −2] ∪ [2, ∞).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3-f-poz
besedilo: »d) $f(x) \ge 0$: zunaj ničel z njima, $x \in (-\infty, -2] \cup [2, \infty)$.« -/
theorem matura3_f_poz : {x : ℝ | x ^ 2 - 4 ≥ 0} = Set.Iic (-2) ∪ Set.Ici 2 := Set.ext fun x => (matura3d x).1

/-- Za maturo 3 d), korak 8: f(x) ≤ g(x) ⇔ x² − x − 6 ≤ 0 ⇔ x ∈ [−2, 3].
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#matura3-f-pod-g
besedilo: »d) $f(x) \le g(x)$: $x^2 - x - 6 \le 0$, $x \in [-2, 3]$ (med presečiščema grafov).« -/
theorem matura3_f_pod_g (x : ℝ) : (x ^ 2 - 4 ≤ -x ^ 2 + 2 * x + 8 ↔ x ^ 2 - x - 6 ≤ 0) ∧
    (x ^ 2 - x - 6 ≤ 0 ↔ x ∈ Set.Icc (-2) 3) := ⟨(matura3d x).2.1, (matura3d x).2.2.1⟩

/-! ## Ustna vprašanja, Drugače, Preveri se -/

/-- Ustno vprašanje 1: točka je na obeh grafih ⇔ abscisa reši ax² + (b − k)x + (c − n) = 0, ordinata pa je kx + n; D > 0
sekanta, D = 0 tangenta, D < 0 mimobežnica.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#ustno1
besedilo: »Presečišče leži na obeh grafih, zato izenačimo desni strani in dobimo kvadratno enačbo $ax^2 + (b - k)x + (c - n) = 0$. Njene rešitve so abscise presečišč, ordinate pa dobimo z vstavljanjem v enačbo premice. Pri $D > 0$ sta presečišči dve in premica je sekanta. Pri $D = 0$ je skupna točka ena in premica je tangenta. Pri $D < 0$ skupnih točk ni in premica je mimobežnica.« -/
theorem ustno1 (a b c k n : ℝ) (ha : a ≠ 0) :
    (graf (fun x => a * x ^ 2 + b * x + c) ∩ graf (fun x => k * x + n) =
      {p | a * p.1 ^ 2 + (b - k) * p.1 + (c - n) = 0 ∧ p.2 = k * p.1 + n}) ∧
    (0 < (b - k) ^ 2 - 4 * a * (c - n) → Sekanta (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n)) ∧
    ((b - k) ^ 2 - 4 * a * (c - n) = 0 → Tangenta (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n)) ∧
    ((b - k) ^ 2 - 4 * a * (c - n) < 0 → Mimobeznica (fun x => a * x ^ 2 + b * x + c) (fun x => k * x + n)) :=
  ⟨Set.ext fun p => izenacimo a b c k n p.1 p.2, (lega a b c k n ha).1.2, (lega a b c k n ha).2.1.2,
    (lega a b c k n ha).2.2.2⟩
/-- Predpostavke trditve `ustno1` se dajo izpolniti. -/
example := ((ustno1 1 (-4) 5 1 1 one_ne_zero).2.1) (by norm_num)
/-- Predpostavke trditve `ustno1` se dajo izpolniti (tangenta). -/
example := ((ustno1 1 0 0 2 (-1) one_ne_zero).2.2.1) (by norm_num)
/-- Predpostavke trditve `ustno1` se dajo izpolniti (mimobežnica). -/
example := ((ustno1 1 0 1 0 0 one_ne_zero).2.2.2) (by norm_num)

/-- Ustno vprašanje 2: x² = x² + 2x − 4 ⇔ 2x − 4 = 0 ⇔ x = 2; edina skupna točka (2, 4). Paraboli z
različnima vodilnima koeficientoma imata natanko eno skupno točko natanko tedaj, ko je diskriminanta
razlike predpisov 0 (glej `dve_paraboli_ena`).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#ustno2
besedilo: »Ko izenačimo desni strani, se člen $x^2$ odšteje in ostane linearna enačba $2x - 4 = 0$ z edino rešitvijo $x = 2$. Skupna točka je $(2, 4)$.« -/
theorem ustno2 (x : ℝ) : (x ^ 2 = x ^ 2 + 2 * x - 4 ↔ 2 * x - 4 = 0) ∧ (2 * x - 4 = 0 ↔ x = 2) ∧
    (2 : ℝ) ^ 2 = 4 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Ustno vprašanje 2 (splošno): paraboli a₁x² + b₁x + c₁ in a₂x² + b₂x + c₂ z a₁ ≠ a₂ imata natanko eno
skupno točko natanko tedaj, ko je (b₁ − b₂)² − 4(a₁ − a₂)(c₁ − c₂) = 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#dve-paraboli-ena
besedilo: »Paraboli z različnima vodilnima koeficientoma imata natanko eno skupno točko takrat, ko ima kvadratna enačba, ki jo dobimo z izenačenjem predpisov, diskriminanto $0$.« -/
theorem dve_paraboli_ena (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (ha : a₁ ≠ a₂) :
    (∃! x : ℝ, a₁ * x ^ 2 + b₁ * x + c₁ = a₂ * x ^ 2 + b₂ * x + c₂) ↔
      (b₁ - b₂) ^ 2 - 4 * (a₁ - a₂) * (c₁ - c₂) = 0 := by
  have ha' : a₁ - a₂ ≠ 0 := sub_ne_zero.mpr ha
  have e : ∀ x : ℝ, a₁ * x ^ 2 + b₁ * x + c₁ = a₂ * x ^ 2 + b₂ * x + c₂ ↔
      (a₁ - a₂) * (x * x) + (b₁ - b₂) * x + (c₁ - c₂) = 0 := fun x => by
    constructor <;> intro h <;> linarith
  simp only [e]
  exact (discrim_eq_zero_iff ha').symm.trans (by rw [discrim])

/-- Predpostavka `dve_paraboli_ena` se da izpolniti (a₁ = 1, a₂ = 0: y = x² in tangenta y = 2x − 1). -/
example : (∃! x : ℝ, 1 * x ^ 2 + 0 * x + 0 = 0 * x ^ 2 + 2 * x + (-1)) :=
  (dve_paraboli_ena 1 0 0 0 2 (-1) one_ne_zero).2 (by norm_num)

/-- Predpostavka `dve_paraboli_ena` se da izpolniti tudi z dvema pravima parabolama (a₂ ≠ 0):
y = x² in y = −x² + 4x − 2 se dotikata (D = 16 − 16 = 0). -/
example : (∃! x : ℝ, 1 * x ^ 2 + 0 * x + 0 = (-1) * x ^ 2 + 4 * x + (-2)) :=
  (dve_paraboli_ena 1 0 0 (-1) 4 (-2) (by norm_num)).2 (by norm_num)

/-- Drugače: kot zgodba: pri n = 6 je D = −15 (ni skupnih točk); pri n = 5: −0,1x² + 2x = 0,5x + 5 ⇔
x² − 15x + 50 = 0, D = 25, x ∈ {5, 10}, točki (5; 7,5) in (10, 10).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#zgodba
besedilo: »Pri $n = 6$ žogica leti pod jeklenico in je ne zadene: enačba $x^2 - 15x + 60 = 0$ nima realne rešitve, $D = -15$. Ko spustita jeklenico na $n = 5{,}625$, se je žogica ravno dotakne v točki $(7{,}5; 9{,}375)$: $D = 0$. Pri $n = 5$ pa jo žogica sreča dvakrat: enačba $x^2 - 15x + 50 = 0$ ima $D = 25$ in rešitvi $x = 5$ ter $x = 10$. Žogica jo prvič doseže v točki $(5; 7{,}5)$ in drugič v točki $(10, 10)$.« -/
theorem zgodba (x : ℝ) : (225 : ℝ) - 40 * 6 = -15 ∧ (-0.1 * x ^ 2 + 2 * x = 0.5 * x + 5 ↔ x ^ 2 - 15 * x + 50 = 0) ∧
    ((-15 : ℝ) ^ 2 - 4 * 1 * 50 = 25) ∧ (x ^ 2 - 15 * x + 50 = 0 ↔ x = 5 ∨ x = 10) ∧
    (0.5 : ℝ) * 5 + 5 = 7.5 ∧ (0.5 : ℝ) * 10 + 5 = 10 := by
  refine ⟨by norm_num, by constructor <;> intro h <;> linarith, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [enacba_iff (P := (x - 5) * (x - 10)) (by ring), dva_faktorja]

/-- Drugače, zgodba: jeklenica y = 0,5x + n je mimobežnica za n > 5,625 (tudi pri n = 6), tangenta pri n = 5,625, sekanta za
n < 5,625.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#zgodba-konci
besedilo: »Zgodba ima tri konce, kot jih ima diskriminanta: mimobežnica, tangenta, sekanta. Vzdrževalec je zadovoljen, da jeklenica ostane na $n = 6$.« -/
theorem zgodba_konci (n : ℝ) : (Mimobeznica zoga (fun x => 0.5 * x + n) ↔ 5.625 < n) ∧
    (Tangenta zoga (fun x => 0.5 * x + n) ↔ n = 5.625) ∧ (Sekanta zoga (fun x => 0.5 * x + n) ↔ n < 5.625) ∧
    Mimobeznica zoga (fun x => 0.5 * x + 6) :=
  ⟨(jeklenica_lega n).2.2, (jeklenica_lega n).2.1, (jeklenica_lega n).1, (jeklenica_lega 6).2.2.2 (by norm_num)⟩

/-- Korak za korakom 1: abscise skupnih točk rešijo to enačbo.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#korak-1
besedilo: »Izenačimo: enačba $x^2 - 2x + 3 = 2x$.« -/
theorem korak_1 (x : ℝ) : (∃ y, (x, y) ∈ graf (fun x => x ^ 2 - 2 * x + 3) ∩ graf (fun x => 2 * x)) ↔
    x ^ 2 - 2 * x + 3 = 2 * x := by
  simp only [tocka_preseka, exists_and_left, exists_eq, and_true]

/-- Korak za korakom 2.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#korak-2
besedilo: »Vse na levo: enačba $x^2 - 4x + 3 = 0$.« -/
theorem korak_2 (x : ℝ) : x ^ 2 - 2 * x + 3 = 2 * x ↔ x ^ 2 - 4 * x + 3 = 0 := by
  constructor <;> intro h <;> linarith

/-- Korak za korakom 3: D = 16 − 12 = 4 > 0, dve skupni točki.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#korak-3
besedilo: »Diskriminanta: $D = 16 - 12 = 4 > 0$, dve presečišči.« -/
theorem korak_3 : discrim (1 : ℝ) (-4) 3 = 16 - 12 ∧ (16 : ℝ) - 12 = 4 ∧ (0 : ℝ) < 4 ∧
    (graf (fun x => x ^ 2 - 2 * x + 3) ∩ graf (fun x => 2 * x)).ncard = 2 :=
  ⟨by norm_num [discrim], by norm_num, by norm_num,
    (lega_raz (A := 1) (B := -4) (C := 3) one_ne_zero fun x => by ring).1.2 (by norm_num)⟩

/-- Korak za korakom 4.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#korak-4
besedilo: »Razcep $(x - 1)(x - 3) = 0$: $x = 1$ ali $x = 3$.« -/
theorem korak_4 (x : ℝ) : x ^ 2 - 4 * x + 3 = (x - 1) * (x - 3) ∧ ((x - 1) * (x - 3) = 0 ↔ x = 1 ∨ x = 3) :=
  ⟨by ring, dva_faktorja x 1 3⟩

/-- Korak za korakom 5: ordinati in presek {(1, 2), (3, 6)}.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#korak-5
besedilo: »Ordinati iz premice: $2 \cdot 1 = 2$ in $2 \cdot 3 = 6$. Točki sta $(1, 2)$ in $(3, 6)$.« -/
theorem korak_5 : (2 : ℝ) * 1 = 2 ∧ (2 : ℝ) * 3 = 6 ∧
    graf (fun x => x ^ 2 - 2 * x + 3) ∩ graf (fun x => 2 * x) = {(1, 2), (3, 6)} :=
  ⟨by norm_num, by norm_num, presek2 one_ne_zero (fun x => by ring) (by norm_num) (by norm_num)⟩

/-- Drugače: korak za korakom: x² − 2x + 3 = 2x ⇔ x² − 4x + 3 = 0; D = 16 − 12 = 4 > 0; (x − 1)(x − 3) = 0
⇔ x ∈ {1, 3}; ordinati 2·1 = 2 in 2·3 = 6.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#korak-presecisca
besedilo: »Izenačimo: enačba $x^2 - 2x + 3 = 2x$. 2. Vse na levo: enačba $x^2 - 4x + 3 = 0$. 3. Diskriminanta: $D = 16 - 12 = 4 > 0$, dve presečišči. 4. Razcep $(x - 1)(x - 3) = 0$: $x = 1$ ali $x = 3$. 5. Ordinati iz premice: $2 \cdot 1 = 2$ in $2 \cdot 3 = 6$.« -/
theorem korak_presecisca (x : ℝ) : (x ^ 2 - 2 * x + 3 = 2 * x ↔ x ^ 2 - 4 * x + 3 = 0) ∧
    ((-4 : ℝ) ^ 2 - 4 * 1 * 3 = 16 - 12 ∧ (16 : ℝ) - 12 = 4) ∧ (x ^ 2 - 2 * x + 3 = 2 * x ↔ x = 1 ∨ x = 3) ∧
    (2 * (1 : ℝ) = 2 ∧ 2 * (3 : ℝ) = 6) := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, ?_, by norm_num⟩
  rw [enacba_iff (P := (x - 1) * (x - 3)) (by ring), dva_faktorja]

/-- Drugače: sistem po korakih: x² − 9 ≤ 0 ⇔ −3 ≤ x ≤ 3; x² + x − 2 > 0 ⇔ x < −2 ali x > 1;
sistem ⇔ x ∈ [−3, −2) ∪ (1, 3].
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#korak-sistem
besedilo: »Rešitev: $x \in [-3, -2) \cup (1, 3]$.« -/
theorem korak_sistem (x : ℝ) : (x ^ 2 - 9 ≤ 0 ↔ -3 ≤ x ∧ x ≤ 3) ∧ (x ^ 2 + x - 2 > 0 ↔ x < -2 ∨ 1 < x) ∧
    ((x ^ 2 - 9 ≤ 0 ∧ x ^ 2 + x - 2 > 0) ↔ (-3 ≤ x ∧ x < -2) ∨ (1 < x ∧ x ≤ 3)) := by
  have h1 : x ^ 2 - 9 ≤ 0 ↔ -3 ≤ x ∧ x ≤ 3 := by
    rw [show x ^ 2 - 9 = 1 * (x - -3) * (x - 3) by ring]
    exact (predznak 1 (-3) 3 x one_pos (by norm_num)).2.1
  have h2 : x ^ 2 + x - 2 > 0 ↔ x < -2 ∨ 1 < x := by
    rw [gt_iff_lt, show x ^ 2 + x - 2 = 1 * (x - -2) * (x - 1) by ring]
    exact (predznak 1 (-2) 1 x one_pos (by norm_num)).2.2.1
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2]
  constructor
  · rintro ⟨⟨a, b⟩, c | c⟩
    · left; exact ⟨a, c⟩
    · right; exact ⟨c, b⟩
  · rintro (⟨a, b⟩ | ⟨a, b⟩)
    · exact ⟨⟨a, by linarith⟩, Or.inl b⟩
    · exact ⟨⟨by linarith, b⟩, Or.inr a⟩

/-- Drugače, sistem, korak 1: x² − 9 = (x − 3)(x + 3) ≤ 0 natanko na [−3, 3].
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#sistem-prva
besedilo: »Prva: $(x - 3)(x + 3) \le 0$, rešitev med ničlama z vključenima krajiščema: $[-3, 3]$.« -/
theorem sistem_prva : (∀ x : ℝ, x ^ 2 - 9 = (x - 3) * (x + 3)) ∧ {x : ℝ | (x - 3) * (x + 3) ≤ 0} = Set.Icc (-3) 3 :=
  ⟨fun x => by ring, Set.ext fun x => by
    change (x - 3) * (x + 3) ≤ 0 ↔ _
    rw [show (x - 3) * (x + 3) = x ^ 2 - 9 by ring]; exact (korak_sistem x).1⟩

/-- Drugače, sistem, korak 2: x² + x − 2 = (x + 2)(x − 1) > 0 natanko na (−∞, −2) ∪ (1, ∞).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#sistem-druga
besedilo: »Druga: $(x + 2)(x - 1) > 0$, rešitev zunaj ničel brez krajišč: $(-\infty, -2) \cup (1, \infty)$.« -/
theorem sistem_druga : (∀ x : ℝ, x ^ 2 + x - 2 = (x + 2) * (x - 1)) ∧
    {x : ℝ | (x + 2) * (x - 1) > 0} = Set.Iio (-2) ∪ Set.Ioi 1 :=
  ⟨fun x => by ring, Set.ext fun x => by
    change (x + 2) * (x - 1) > 0 ↔ _
    rw [show (x + 2) * (x - 1) = x ^ 2 + x - 2 by ring]; exact (korak_sistem x).2.1⟩

/-- Preveri se 1, y = 2x − 1: tangenta parabole y = x² (D enačbe x² − 2x + 1 = 0 je 0); tangenti sta tudi y = −4x − 4 in
y = 6x − 9.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri1-a
besedilo: »Enačba $x^2 - 2x + 1 = 0$ ima $D = 0$: premica je tangenta, tako kot še dve drugi.« -/
theorem preveri1_a : (∀ x : ℝ, x ^ 2 = 2 * x - 1 ↔ x ^ 2 - 2 * x + 1 = 0) ∧ discrim (1 : ℝ) (-2) 1 = 0 ∧
    Tangenta (fun x => x ^ 2) (fun x => 2 * x - 1) ∧ Tangenta (fun x => x ^ 2) (fun x => -4 * x - 4) ∧
    Tangenta (fun x => x ^ 2) (fun x => 6 * x - 9) :=
  ⟨fun x => by constructor <;> intro h <;> linarith, by norm_num [discrim],
    (lega_raz (A := 1) (B := -2) (C := 1) one_ne_zero fun x => by ring).2.1.2 (by norm_num),
    (lega_raz (A := 1) (B := 4) (C := 4) one_ne_zero fun x => by ring).2.1.2 (by norm_num),
    (lega_raz (A := 1) (B := -6) (C := 9) one_ne_zero fun x => by ring).2.1.2 (by norm_num)⟩

/-- Preveri se 1, y = −4x − 4: smerni koeficient je negativen, premica pa vseeno tangenta.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri1-b
besedilo: »Negativen smerni koeficient ni pomemben. Enačba $x^2 + 4x + 4 = 0$ ima $D = 0$, zato je tudi ta premica tangenta.« -/
theorem preveri1_b : (-4 : ℝ) < 0 ∧ (∀ x : ℝ, x ^ 2 = -4 * x - 4 ↔ x ^ 2 + 4 * x + 4 = 0) ∧ discrim (1 : ℝ) 4 4 = 0 ∧
    Tangenta (fun x => x ^ 2) (fun x => -4 * x - 4) :=
  ⟨by norm_num, fun x => by constructor <;> intro h <;> linarith, by norm_num [discrim], preveri1_a.2.2.2.1⟩

/-- Preveri se 1, y = 6x − 9: D = 0, tangenta.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri1-c
besedilo: »Strmina ne odloča. Enačba $x^2 - 6x + 9 = 0$ ima $D = 0$, premica je tangenta.« -/
theorem preveri1_c : (∀ x : ℝ, x ^ 2 = 6 * x - 9 ↔ x ^ 2 - 6 * x + 9 = 0) ∧ discrim (1 : ℝ) (-6) 9 = 0 ∧
    Tangenta (fun x => x ^ 2) (fun x => 6 * x - 9) :=
  ⟨fun x => by constructor <;> intro h <;> linarith, by norm_num [discrim], preveri1_a.2.2.2.2⟩

/-- Skupni točki parabole y = x² − 3x + 1 in premice y = 2x − 3 sta (1, −1) in (4, 5).
pomozno -/
theorem skupni_tocki : graf (fun x => x ^ 2 - 3 * x + 1) ∩ graf (fun x => 2 * x - 3) = {(1, -1), (4, 5)} :=
  presek2 one_ne_zero (fun x => by ring) (by norm_num) (by norm_num)

/-- Preveri se 2, vpis 4: 4 je abscisa; ordinata presečišča pri x = 4 je 2·4 − 3 = 5 ≠ 4.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri2-abscisa
besedilo: »To je abscisa $x = 4$. Presečišče je točka: ordinato dobiš z vstavljanjem v enačbo premice, $2 \cdot 4 - 3 = 5$.« -/
theorem preveri2_abscisa : (∀ y, (4, y) ∈ graf (fun x => x ^ 2 - 3 * x + 1) ∩ graf (fun x => 2 * x - 3) ↔ y = 5) ∧
    (2 : ℝ) * 4 - 3 = 5 ∧ (4 : ℝ) ≠ 5 := by
  refine ⟨fun y => ?_, by norm_num, by norm_num⟩
  rw [skupni_tocki]; simp

/-- Preveri se 2, vpis −1: −1 je ordinata pri manjši abscisi x = 1 (1 < 4), iskana ordinata je 5 ≠ −1.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri2-manjsa
besedilo: »To je ordinata presečišča z manjšo absciso, $x = 1$.« -/
theorem preveri2_manjsa : (∀ y, (1, y) ∈ graf (fun x => x ^ 2 - 3 * x + 1) ∩ graf (fun x => 2 * x - 3) ↔ y = -1) ∧
    (1 : ℝ) < 4 ∧ (5 : ℝ) ≠ -1 := by
  refine ⟨fun y => ?_, by norm_num, by norm_num⟩
  rw [skupni_tocki]; simp

/-- Preveri se 3, vpis 1: enačba je x² − 2x − n = 0, D = 4 + 4n (z napačnim predznakom 4 − 4n bi dobil n = 1); pri n = 1 je
D = 8 ≠ 0 in premica ni tangenta.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri3-predznak
besedilo: »Pri prenašanju si zamenjal predznak. Enačba je $x^2 - 2x - n = 0$, zato je $D = 4 + 4n$.« -/
theorem preveri3_predznak (n : ℝ) : (∀ x : ℝ, x ^ 2 = 2 * x + n ↔ x ^ 2 - 2 * x - n = 0) ∧
    discrim 1 (-2) (-n) = 4 + 4 * n ∧ (discrim 1 (-2) n = 0 ↔ n = 1) ∧
    ¬ Tangenta (fun x => x ^ 2) (fun x => 2 * x + 1) := by
  refine ⟨fun x => by constructor <;> intro h <;> linarith, by unfold discrim; ring, ?_, fun h => ?_⟩
  · unfold discrim; constructor <;> intro h <;> linarith
  · have k := (lega_raz (A := 1) (B := -2) (C := -1) one_ne_zero fun x => by ring).2.1.1 h
    norm_num at k

/-- Preveri se 3, vpis 0: pri n = 0 sta skupni točki dve, (0, 0) in (2, 4).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri3-nic
besedilo: »Pri $n = 0$ ima premica s parabolo še dve skupni točki, $(0, 0)$ in $(2, 4)$.« -/
theorem preveri3_nic : graf (fun x => x ^ 2) ∩ graf (fun x => 2 * x + 0) = {(0, 0), (2, 4)} ∧
    ¬ Tangenta (fun x => x ^ 2) (fun x => 2 * x + 0) := by
  refine ⟨presek2 one_ne_zero (fun x => by ring) (by norm_num) (by norm_num), fun h => ?_⟩
  have k := (lega_raz (A := 1) (B := -2) (C := 0) one_ne_zero fun x => by ring).2.1.1 h
  norm_num at k

/-- Preveri se 1: s parabolo y = x² so y = 2x − 1, y = −4x − 4 in y = 6x − 9 tangente (D = 0), y = x + 2 pa
sekanta (x² − x − 2 = 0, D = 9, presečišči (−1, 1) in (2, 4)).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri1
besedilo: »Enačba $x^2 - x - 2 = 0$ ima $D = 9 > 0$, zato je $y = x + 2$ sekanta (presečišči $(-1, 1)$ in $(2, 4)$). Ostale tri so tangente.« -/
theorem preveri1 (x : ℝ) : ((-2 : ℝ) ^ 2 - 4 * 1 * 1 = 0 ∧ (4 : ℝ) ^ 2 - 4 * 1 * 4 = 0 ∧
    (-6 : ℝ) ^ 2 - 4 * 1 * 9 = 0 ∧ (-1 : ℝ) ^ 2 - 4 * 1 * (-2) = 9) ∧
    (x ^ 2 = 2 * x - 1 ↔ x = 1) ∧ (x ^ 2 = -4 * x - 4 ↔ x = -2) ∧ (x ^ 2 = 6 * x - 9 ↔ x = 3) ∧
    (x ^ 2 = x + 2 ↔ x = -1 ∨ x = 2) ∧ (-1 : ℝ) + 2 = 1 ∧ (2 : ℝ) + 2 = 4 := by
  refine ⟨by norm_num, ?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · rw [enacba_iff (P := (x - 1) * (x - 1)) (by ring), dva_faktorja, or_self]
  · rw [enacba_iff (P := (x - -2) * (x - -2)) (by ring), dva_faktorja, or_self]
  · rw [enacba_iff (P := (x - 3) * (x - 3)) (by ring), dva_faktorja, or_self]
  · rw [enacba_iff (P := (x - -1) * (x - 2)) (by ring), dva_faktorja]

/-- Preveri se 2: x² − 3x + 1 = 2x − 3 ⇔ x² − 5x + 4 = 0 ⇔ x ∈ {1, 4}; pri večji abscisi 4 je ordinata
2·4 − 3 = 5 (preverba 16 − 12 + 1 = 5), pri 1 je −1.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri2
besedilo: »Enačba $x^2 - 5x + 4 = 0$ ima rešitvi $1$ in $4$. Pri $x = 4$ je $y = 2 \cdot 4 - 3 = 5$; preverba na paraboli: $16 - 12 + 1 = 5$.« -/
theorem preveri2 (x : ℝ) : (x ^ 2 - 3 * x + 1 = 2 * x - 3 ↔ x = 1 ∨ x = 4) ∧ 2 * (4 : ℝ) - 3 = 5 ∧
    (4 : ℝ) ^ 2 - 3 * 4 + 1 = 5 ∧ 2 * (1 : ℝ) - 3 = -1 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [enacba_iff (P := (x - 1) * (x - 4)) (by ring), dva_faktorja]

/-- Preveri se 3: x² = 2x + n ⇔ x² − 2x − n = 0, D = 4 + 4n; presečišči se zlijeta pri D = 0 ⇔ n = −1,
dotikališče (1, 1) (1² = 1); pri n = 0 sta skupni točki (0, 0) in (2, 4) (0² = 0, 2² = 4).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri3
besedilo: »Enačba $x^2 = 2x + n$ oziroma $x^2 - 2x - n = 0$ ima $D = 4 + 4n$. Presečišči se zlijeta pri $D = 0$, torej $n = -1$; tedaj je premica tangenta z dotikališčem $(1, 1)$.« -/
theorem preveri3 (n x : ℝ) : (x ^ 2 = 2 * x + n ↔ x ^ 2 - 2 * x - n = 0) ∧
    (-2 : ℝ) ^ 2 - 4 * 1 * (-n) = 4 + 4 * n ∧ (4 + 4 * n = 0 ↔ n = -1) ∧ (x ^ 2 = 2 * x + -1 ↔ x = 1) ∧
    (x ^ 2 = 2 * x + 0 ↔ x = 0 ∨ x = 2) ∧ (1 : ℝ) ^ 2 = 1 ∧ (0 : ℝ) ^ 2 = 0 ∧ (2 : ℝ) ^ 2 = 4 := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, by constructor <;> intro h <;> linarith, ?_, ?_,
    by norm_num, by norm_num, by norm_num⟩
  · rw [enacba_iff (P := (x - 1) * (x - 1)) (by ring), dva_faktorja, or_self]
  · rw [enacba_iff (P := (x - 0) * (x - 2)) (by ring), dva_faktorja]

/-- Preveri se 4, korak 1: x² − 4 < 0 natanko na (−2, 2); krajišči izpadeta, ker je tam vrednost 0.
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri4-korak1
besedilo: »Korak 1 je pravilen: parabola $y = x^2 - 4$ je pod osjo med ničlama $-2$ in $2$, krajišči pa izpadeta, ker je neenačba stroga.« -/
theorem preveri4_korak1 : {x : ℝ | x ^ 2 - 4 < 0} = Set.Ioo (-2) 2 ∧ ((-2 : ℝ) ^ 2 - 4 = 0 ∧ (2 : ℝ) ^ 2 - 4 = 0) ∧
    (-2 : ℝ) ∉ Set.Ioo (-2 : ℝ) 2 ∧ (2 : ℝ) ∉ Set.Ioo (-2 : ℝ) 2 :=
  ⟨matura3_f_neg, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 4, korak 3: (−2, 2) ∩ [0, 3] je res [0, 2), a to ni množica rešitev sistema (1 je noter, sistema pa ne reši).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri4-korak3
besedilo: »Presek množic iz korakov 1 in 2 je res $[0, 2)$. Napaka je prej, zato je tudi ta rezultat napačen.« -/
theorem preveri4_korak3 : Set.Ioo (-2 : ℝ) 2 ∩ Set.Icc 0 3 = Set.Ico 0 2 ∧
    {x : ℝ | x ^ 2 - 4 < 0 ∧ x ^ 2 - 3 * x ≥ 0} ≠ Set.Ico 0 2 := by
  constructor
  · ext x; constructor
    · rintro ⟨⟨_, b⟩, c, _⟩; exact ⟨c, b⟩
    · rintro ⟨a, b⟩; exact ⟨⟨by linarith, b⟩, a, by linarith⟩
  · intro h
    have k : (1 : ℝ) ∈ {x : ℝ | x ^ 2 - 4 < 0 ∧ x ^ 2 - 3 * x ≥ 0} := h ▸ ⟨by norm_num, by norm_num⟩
    have k2 : (1 : ℝ) ^ 2 - 3 * 1 ≥ 0 := k.2
    norm_num at k2

/-- Preveri se 4, preizkus: 1 − 3 = −2 ni ≥ 0, zato 1 ni rešitev sistema, čeprav je v [0, 2).
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri4-preizkus
besedilo: »Preizkus z $x = 1$: $1 - 3 = -2$, kar ni $\ge 0$. Število $1$ torej ni rešitev, čeprav je v $[0, 2)$.« -/
theorem preveri4_preizkus : (1 : ℝ) ^ 2 - 3 * 1 = 1 - 3 ∧ (1 : ℝ) - 3 = -2 ∧ ¬ (-2 : ℝ) ≥ 0 ∧
    ¬ ((1 : ℝ) ^ 2 - 4 < 0 ∧ (1 : ℝ) ^ 2 - 3 * 1 ≥ 0) ∧ (1 : ℝ) ∈ Set.Ico (0 : ℝ) 2 := by norm_num

/-- Preveri se 4: korak 2 je napačen: x² − 3x ≥ 0 ⇔ x ≤ 0 ali x ≥ 3 (x = 1: 1 − 3 = −2 < 0); prvi korak je
pravilen, pravilni presek z (−2, 2) je (−2, 0].
trditev: MAT-SS-2/presecisca-parabol-in-sistemi-kvadratnih-neenacb#preveri4
besedilo: »Parabola $y = x^2 - 3x$ je odprta navzgor, zato je $x(x - 3) \ge 0$ zunaj ničel: $(-\infty, 0] \cup [3, \infty)$. Pravilni presek z $(-2, 2)$ je $(-2, 0]$.« -/
theorem preveri4 (x : ℝ) : (x ^ 2 - 4 < 0 ↔ -2 < x ∧ x < 2) ∧ (x ^ 2 - 3 * x ≥ 0 ↔ x ≤ 0 ∨ 3 ≤ x) ∧
    (1 : ℝ) ^ 2 - 3 * 1 = -2 ∧ ((x ^ 2 - 4 < 0 ∧ x ^ 2 - 3 * x ≥ 0) ↔ -2 < x ∧ x ≤ 0) := by
  have h1 : x ^ 2 - 4 < 0 ↔ -2 < x ∧ x < 2 := by
    rw [show x ^ 2 - 4 = 1 * (x - -2) * (x - 2) by ring]
    exact (predznak 1 (-2) 2 x one_pos (by norm_num)).1
  have h2 : x ^ 2 - 3 * x ≥ 0 ↔ x ≤ 0 ∨ 3 ≤ x := by
    rw [ge_iff_le, show x ^ 2 - 3 * x = 1 * (x - 0) * (x - 3) by ring]
    exact (predznak 1 0 3 x one_pos (by norm_num)).2.2.2
  refine ⟨h1, h2, by norm_num, ?_⟩
  rw [h1, h2]
  constructor
  · rintro ⟨⟨a, b⟩, c | c⟩
    · exact ⟨a, c⟩
    · exfalso; linarith
  · rintro ⟨a, b⟩; exact ⟨⟨a, by linarith⟩, Or.inl b⟩

end Evklid.Lekcije.MAT_SS_2.PreseciscaParabolInSistemiKvadratnihNeenacb
