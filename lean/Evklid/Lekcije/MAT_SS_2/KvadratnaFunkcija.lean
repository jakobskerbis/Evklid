/-
vir: content/lessons/MAT-SS-2/kvadratna-funkcija.md
sha256: 6ed3d7aad0cdc940d1b554f2695f8cadb7d714a817564524218d8e6e7971c111
Model: graf f je množica točk (x, f(x)); teme (`JeTeme`) je točka s strogo najmanjšo ali strogo največjo vrednostjo. »Odprta navzgor
  (navzdol)«: teme je najnižja (najvišja) točka, vrednosti pa so ves [q, ∞) oziroma (−∞, q]. »Ožja (širša) od y = x²«: |ax²| > x²
  (< x²) za x ≠ 0. Simetrijska os x = p: f(p + d) = f(p − d). Pašnik: 3x + w = 120, w je stranica ob zidu. Enote so izpuščene,
  decimalna števila so točna racionalna števila v ℝ.
Ni v Leanu: definicije in poimenovanja (kvadratna, soda funkcija, »graf je parabola«); risbe, drsniki, simulacija in odčitavanje z grafa
  (dokazana je računska vsebina); navodila (Ponovitev, »obliko izberi po podatkih«, risanje skozi pet točk); meritve, pravila FIBA,
  mere iz uvoda Primera 2 in trditev o resnični temperaturi (»najvišja navadno med 14. in 16. uro, ni parabola«); prispodoba s folijo
  kot opis; vprašanja, besedila nalog, ponujeni odgovori, seznam simbolov in točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.KvadratnaFunkcija

open Set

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

/-- Pomožno (korenjenje z ±): (x − p)² = d² ⇔ x = p + d ali x = p − d.
pomozno -/
theorem kvadrat_iff (x p d : ℝ) : (x - p) ^ 2 = d ^ 2 ↔ x = p + d ∨ x = p - d := by
  rw [sq_eq_sq_iff_eq_or_eq_neg]
  constructor <;> rintro (h | h)
  · left; linarith
  · right; linarith
  · left; linarith
  · right; linarith

/-! ## Razlaga: splošne lastnosti -/

/-- T(p, q) je teme grafa funkcije f: f(p) = q, vse druge vrednosti pa so strogo večje od q (najnižja točka) ali vse
strogo manjše od q (najvišja točka). -/
def JeTeme (f : ℝ → ℝ) (p q : ℝ) : Prop := f p = q ∧ ((∀ x, x ≠ p → q < f x) ∨ ∀ x, x ≠ p → f x < q)

/-- Orodje: funkcija, ki se za a ≠ 0 zapiše kot a(x − p)² + q, ima teme (p, q).
pomozno -/
theorem teme_iz (f : ℝ → ℝ) (a p q : ℝ) (ha : a ≠ 0) (h : ∀ x, f x = a * (x - p) ^ 2 + q) : JeTeme f p q := by
  have s : ∀ x, x ≠ p → 0 < (x - p) ^ 2 := fun x hx => by have := sub_ne_zero.2 hx; positivity
  refine ⟨by rw [h]; ring, ?_⟩
  rcases lt_or_gt_of_ne ha with g | g
  · exact Or.inr fun x hx => by rw [h]; nlinarith [mul_pos (neg_pos.2 g) (s x hx)]
  · exact Or.inl fun x hx => by rw [h]; nlinarith [mul_pos g (s x hx)]

/-- Orodje: ax² + bx + c = a(x − p)² + f(p) s p = −b/(2a).
pomozno -/
theorem temenska_iz (a b c x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + b * x + c =
    a * (x - -b / (2 * a)) ^ 2 + (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) := by field_simp; ring

/-- Orodje: enačba L = D z L − D = a(x − r)(x − s), a ≠ 0, ima natanko rešitvi r in s.
pomozno -/
theorem resitvi_iz {L D a r s x : ℝ} (ha : a ≠ 0) (h : L - D = a * ((x - r) * (x - s))) : L = D ↔ x = r ∨ x = s := by
  rw [enacba_iff h, mul_eq_zero, or_iff_right ha, dva_faktorja]

/-- Razlaga 1: pri a = 0 je ax² + bx + c = bx + c linearna funkcija.
trditev: MAT-SS-2/kvadratna-funkcija#a-nic
besedilo: »pri $a = 0$ dobimo linearno funkcijo.« -/
theorem a_nic (b c x : ℝ) : 0 * x ^ 2 + b * x + c = b * x + c := by ring

/-- Razlaga 1, Preveri: (x − 1)² − x² = −2x + 1, torej ni kvadratna funkcija.
trditev: MAT-SS-2/kvadratna-funkcija#preveri-ni-kvadratna
besedilo: »člen $x^2$ se odšteje, ostane $f(x) = -2x + 1$.« -/
theorem preveri_ni_kvadratna (x : ℝ) : (x - 1) ^ 2 - x ^ 2 = -2 * x + 1 := by ring

/-- Razlaga 2 (tabela in sodost): (±3)² = 9, (±2)² = 4, (±1)² = 1, 0² = 0; (−x)² = x²; teme (0, 0) je najnižja točka: x² ≥ 0 = 0².
trditev: MAT-SS-2/kvadratna-funkcija#osnovna-parabola
besedilo: »Vrednosti pri $x$ in $-x$ so enake, zato je graf simetričen glede na os $y$ (taki funkciji pravimo soda). Teme je izhodišče $(0, 0)$, najnižja točka grafa.« -/
theorem osnovna_parabola : ((-3 : ℝ) ^ 2 = 9 ∧ (-2 : ℝ) ^ 2 = 4 ∧ (-1 : ℝ) ^ 2 = 1 ∧ (0 : ℝ) ^ 2 = 0 ∧
    (1 : ℝ) ^ 2 = 1 ∧ (2 : ℝ) ^ 2 = 4 ∧ (3 : ℝ) ^ 2 = 9) ∧ (∀ x : ℝ, (-x) ^ 2 = x ^ 2) ∧ ∀ x : ℝ, (0 : ℝ) ^ 2 ≤ x ^ 2 := by
  refine ⟨by norm_num, fun x => by ring, fun x => by simp [sq_nonneg]⟩

/-- Razlaga 3: pri a = 2 so namesto 1, 4, 9 vrednosti 2, 8, 18 (razteg v smeri osi y).
trditev: MAT-SS-2/kvadratna-funkcija#razteg-a2
besedilo: »Množenje z $a$ pomnoži vsako vrednost funkcije: namesto $1$, $4$, $9$ iz tabele dobimo pri $a = 2$ vrednosti $2$, $8$, $18$.« -/
theorem razteg_a2 : (2 : ℝ) * 1 = 2 ∧ (2 : ℝ) * 4 = 8 ∧ (2 : ℝ) * 9 = 18 := by norm_num

/-- Razlaga 3 (ožja/širša): pri |a| > 1 je |a·x²| > x², pri |a| < 1 je |a·x²| < x² (x ≠ 0).
trditev: MAT-SS-2/kvadratna-funkcija#ozja-sirsa
besedilo: »$|a| > 1$: parabola je ožja od $y = x^2$; $|a| < 1$: parabola je širša.« -/
theorem ozja_sirsa (a x : ℝ) (hx : x ≠ 0) : (1 < |a| → x ^ 2 < |a * x ^ 2|) ∧ (|a| < 1 → |a * x ^ 2| < x ^ 2) := by
  have hx2 : 0 < x ^ 2 := by positivity
  rw [abs_mul, abs_of_pos hx2]
  exact ⟨fun h => by nlinarith, fun h => by nlinarith⟩
/-- Predpostavka `ozja_sirsa` se da izpolniti (x = 1). -/
example := And.intro ((ozja_sirsa 2 1 one_ne_zero).1 (by norm_num)) ((ozja_sirsa (1 / 2) 1 one_ne_zero).2 (by norm_num [abs_lt]))

/-- Razlaga 3, Preveri: y = −0,5x² je širša (|−0,5| < 1) in odprta navzdol (a < 0).
trditev: MAT-SS-2/kvadratna-funkcija#preveri-sirsa
besedilo: »Širša, ker je $|a| = 0{,}5 < 1$; odprta je navzdol.« -/
theorem preveri_sirsa : |(-0.5 : ℝ)| = 0.5 ∧ (0.5 : ℝ) < 1 ∧ ∀ x : ℝ, x ≠ 0 → |-0.5 * x ^ 2| < x ^ 2 ∧ -0.5 * x ^ 2 < 0 := by
  refine ⟨by rw [abs_of_neg] <;> norm_num, by norm_num, fun x hx => ⟨(ozja_sirsa _ x hx).2 (by norm_num [abs_lt]), ?_⟩⟩
  have : 0 < x ^ 2 := by positivity
  linarith
/-- Predpostavka `preveri_sirsa` se da izpolniti (x = 1). -/
example := preveri_sirsa.2.2 1 one_ne_zero

/-- Razlaga 3, Bolj natančno (ekstrem): za a > 0 je a(x − p)² + q ≥ q, enakost samo pri x = p (minimum);
za a < 0 je a(x − p)² + q ≤ q (maksimum).
trditev: MAT-SS-2/kvadratna-funkcija#ekstrem
besedilo: »Ekstrem.** Ker je $(x - p)^2 \ge 0$ in je enak nič samo pri $x = p$, za $a > 0$ velja $f(x) \ge q$ z enakostjo samo v temenu, zato je $q$ najmanjša vrednost. Za $a < 0$ je $f(x) \le q$, $q$ je največja vrednost.« -/
theorem ekstrem (a p q : ℝ) : (0 < a → ∀ x, q ≤ a * (x - p) ^ 2 + q ∧ (a * (x - p) ^ 2 + q = q ↔ x = p)) ∧
      (a < 0 → ∀ x, a * (x - p) ^ 2 + q ≤ q ∧ (a * (x - p) ^ 2 + q = q ↔ x = p)) := by
  have key : ∀ x, a ≠ 0 → (a * (x - p) ^ 2 + q = q ↔ x = p) := fun x ha => by
    simp [ha, sub_eq_zero]
  refine ⟨fun ha x => ⟨by nlinarith [sq_nonneg (x - p)], key x ha.ne'⟩,
    fun ha x => ⟨by nlinarith [sq_nonneg (x - p)], key x ha.ne⟩⟩
/-- Predpostavki trditve `ekstrem` se dasta izpolniti (a = 1 in a = −1). -/
example := And.intro ((ekstrem 1 0 0).1 one_pos 2) ((ekstrem (-1) 0 0).2 (by norm_num) 2)

/-- Razlaga 4: graf splošne oblike seka os y (x = 0) natanko v točki (0, c).
trditev: MAT-SS-2/kvadratna-funkcija#splosna-presecisce
besedilo: »takoj preberemo presečišče z osjo $y$, točko $(0, c)$;« -/
theorem splosna_presecisce (a b c : ℝ) : {P : ℝ × ℝ | P.2 = a * P.1 ^ 2 + b * P.1 + c ∧ P.1 = 0} = {(0, c)} := by
  ext ⟨x, y⟩
  simp only [mem_ofPred_eq, mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h, rfl⟩; exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨by ring, rfl⟩

/-- Razlaga 4: temenska oblika a(x − p)² + q (a ≠ 0) ima teme T(p, q).
trditev: MAT-SS-2/kvadratna-funkcija#temenska-teme
besedilo: »$f(x) = a(x - p)^2 + q$: takoj preberemo teme $T(p, q)$;« -/
theorem temenska_teme (a p q : ℝ) (ha : a ≠ 0) : JeTeme (fun x => a * (x - p) ^ 2 + q) p q :=
  teme_iz _ a p q ha fun _ => rfl
/-- Predpostavka trditve `temenska_teme` se da izpolniti. -/
example := temenska_teme 2 1 (-8) two_ne_zero

/-- Razlaga 4, Povzetek: ničli ničelne oblike a(x − x₁)(x − x₂) (a ≠ 0) sta natanko x₁ in x₂; funkcija z različnima ničlama x₁, x₂
ima ničelno obliko.
trditev: MAT-SS-2/kvadratna-funkcija#nicelna-nicli
besedilo: »f(x) = a(x - x_1)(x - x_2)« -/
theorem nicelna_nicli (a b c x₁ x₂ : ℝ) (ha : a ≠ 0) : (∀ x, a * (x - x₁) * (x - x₂) = 0 ↔ x = x₁ ∨ x = x₂) ∧
    (x₁ ≠ x₂ → a * x₁ ^ 2 + b * x₁ + c = 0 → a * x₂ ^ 2 + b * x₂ + c = 0 → ∀ x, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂)) := by
  refine ⟨fun x => resitvi_iz ha (by ring), fun hne h1 h2 x => ?_⟩
  have hs : a * (x₁ + x₂) + b = 0 := by
    have h0 : (x₁ - x₂) * (a * (x₁ + x₂) + b) = 0 := by linear_combination h1 - h2
    exact (mul_eq_zero.1 h0).resolve_left (sub_ne_zero.2 hne)
  linear_combination h1 + (x - x₁) * hs
/-- Predpostavke trditve `nicelna_nicli` se dajo izpolniti (x² − 2x − 3). -/
example := (nicelna_nicli 1 (-2) (-3) (-1) 3 one_ne_zero).2 (by norm_num) (by norm_num) (by norm_num) 5

/-- Razlaga 4 (splošna oblika): presečišče z osjo y je (0, c); (temenska) vrednost v p je q;
(ničelna) a(x₁ − x₁)(x₁ − x₂) = 0 in a(x₂ − x₁)(x₂ − x₂) = 0.
trditev: MAT-SS-2/kvadratna-funkcija#tri-oblike
besedilo: »**splošna** $f(x) = ax^2 + bx + c$: takoj preberemo presečišče z osjo $y$, točko $(0, c)$; - **temenska** $f(x) = a(x - p)^2 + q$: takoj preberemo teme $T(p, q)$; - **ničelna** $f(x) = a(x - x_1)(x - x_2)$: takoj preberemo ničli $x_1$ in $x_2$.« -/
theorem tri_oblike (a b c p q x₁ x₂ : ℝ) : a * 0 ^ 2 + b * 0 + c = c ∧ a * (p - p) ^ 2 + q = q ∧
    a * (x₁ - x₁) * (x₁ - x₂) = 0 ∧ a * (x₂ - x₁) * (x₂ - x₂) = 0 := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Razlaga 4: x² − 2x − 3 = (x − 1)² − 4 = (x + 1)(x − 3); f(0) = −3, f(1) = −4, ničli −1 in 3.
trditev: MAT-SS-2/kvadratna-funkcija#tri-zapisi
besedilo: »Ista funkcija ima lahko vse tri zapise, na primer $x^2 - 2x - 3 = (x - 1)^2 - 4 = (x + 1)(x - 3)$. Na sliki vsaka oblika pokaže svoje točke: splošna presečišče $(0, -3)$, temenska teme $T(1, -4)$, ničelna ničli $-1$ in $3$.« -/
theorem tri_zapisi (x : ℝ) : (x ^ 2 - 2 * x - 3 = (x - 1) ^ 2 - 4 ∧ (x - 1) ^ 2 - 4 = (x + 1) * (x - 3)) ∧
    ((0 : ℝ) ^ 2 - 2 * 0 - 3 = -3 ∧ (1 : ℝ) ^ 2 - 2 * 1 - 3 = -4) ∧ (x ^ 2 - 2 * x - 3 = 0 ↔ x = -1 ∨ x = 3) := by
  refine ⟨⟨by ring, by ring⟩, by norm_num, ?_⟩
  rw [enacba_iff (P := (x - -1) * (x - 3)) (by ring), dva_faktorja]

/-- Razlaga 4, Preveri: ničli f(x) = 3(x + 1)(x − 4) sta −1 in 4.
trditev: MAT-SS-2/kvadratna-funkcija#preveri-nicelna
besedilo: »$f(x) = 3(x + 1)(x - 4)$? (Ničli $-1$ in $4$.)« -/
theorem preveri_nicelna (x : ℝ) : 3 * (x + 1) * (x - 4) = 0 ↔ x = -1 ∨ x = 4 := by
  rw [enacba_iff (P := 3 * ((x - -1) * (x - 4))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Razlaga 5: graf y = a(x − p)² + q je parabola y = ax², premaknjena za p v smeri x in za q v smeri y
(množica točk grafa je slika grafa y = ax² pri premiku (u, v) ↦ (u + p, v + q)).
trditev: MAT-SS-2/kvadratna-funkcija#premik
besedilo: »Teme.** Graf funkcije $f(x) = a(x - p)^2 + q$ dobimo tako, da parabolo $y = ax^2$ premaknemo za $p$ v smeri osi $x$ in za $q$ v smeri osi $y$.« -/
theorem premik (a p q : ℝ) : {P : ℝ × ℝ | P.2 = a * (P.1 - p) ^ 2 + q} =
    (fun P : ℝ × ℝ => (P.1 + p, P.2 + q)) '' {P : ℝ × ℝ | P.2 = a * P.1 ^ 2} := by
  ext ⟨x, y⟩
  simp only [mem_ofPred_eq, mem_image, Prod.exists, Prod.mk.injEq]
  constructor
  · intro h
    exact ⟨x - p, y - q, by rw [h]; ring, by ring, by ring⟩
  · rintro ⟨u, v, hv, rfl, rfl⟩
    rw [hv]; ring

/-- Razlaga 4: vodilni koeficient a je v vseh treh oblikah isti: če je ax² + bx + c = a'(x − p)² + q
za vse x, je a' = a, in če je ax² + bx + c = a''(x − x₁)(x − x₂) za vse x, je a'' = a.
trditev: MAT-SS-2/kvadratna-funkcija#isti-vodilni
besedilo: »V vseh treh oblikah je $a$ isto število.« -/
theorem isti_vodilni (a b c a' p q a'' x₁ x₂ : ℝ) : ((∀ x, a * x ^ 2 + b * x + c = a' * (x - p) ^ 2 + q) → a' = a) ∧
      ((∀ x, a * x ^ 2 + b * x + c = a'' * (x - x₁) * (x - x₂)) → a'' = a) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · linear_combination (-(h 1) - h (-1) + 2 * h 0) / 2
  · linear_combination (-(h 1) - h (-1) + 2 * h 0) / 2
/-- Predpostavke `isti_vodilni` se dajo izpolniti (x² − 2x − 3 = (x − 1)² − 4 = (x + 1)(x − 3)). -/
example : (1 : ℝ) = 1 ∧ (1 : ℝ) = 1 :=
  ⟨(isti_vodilni 1 (-2) (-3) 1 1 (-4) 1 (-1) 3).1 (fun x => by ring),
    (isti_vodilni 1 (-2) (-3) 1 1 (-4) 1 (-1) 3).2 (fun x => by ring)⟩

/-- Razlaga 4: ničelna oblika a(x − x₁)(x − x₂) z realnima x₁, x₂ obstaja natanko tedaj, ko ima funkcija
realne ničle, tj. ko je D = b² − 4ac ≥ 0 (a ≠ 0).
trditev: MAT-SS-2/kvadratna-funkcija#nicelna-obstaja
besedilo: »Ničelna oblika obstaja v realnih številih samo, če ima funkcija realne ničle.« -/
theorem nicelna_obstaja (a b c : ℝ) (ha : a ≠ 0) :
    (∃ x₁ x₂ : ℝ, ∀ x, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂)) ↔ 0 ≤ b ^ 2 - 4 * a * c := by
  constructor
  · rintro ⟨x₁, x₂, h⟩
    have hc : c = a * x₁ * x₂ := by linear_combination h 0
    have hb : b = -a * (x₁ + x₂) := by linear_combination (h 1 - h (-1)) / 2
    rw [show b ^ 2 - 4 * a * c = (a * (x₁ - x₂)) ^ 2 by rw [hb, hc]; ring]
    positivity
  · intro hD
    have hs : Real.sqrt (b ^ 2 - 4 * a * c) ^ 2 = b ^ 2 - 4 * a * c := Real.sq_sqrt hD
    refine ⟨(-b + Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a),
      (-b - Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a), fun x => ?_⟩
    have key : a * (x - (-b + Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a)) *
        (x - (-b - Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a)) =
        a * x ^ 2 + b * x + (b ^ 2 - Real.sqrt (b ^ 2 - 4 * a * c) ^ 2) / (4 * a) := by
      field_simp; ring
    rw [key, hs]; field_simp; ring
/-- Predpostavka `nicelna_obstaja` se da izpolniti (a = 1). -/
example : ∃ x₁ x₂ : ℝ, ∀ x, 1 * x ^ 2 + (-2) * x + (-3) = 1 * (x - x₁) * (x - x₂) :=
  (nicelna_obstaja 1 (-2) (-3) one_ne_zero).2 (by norm_num)

/-- Pomožno: za a ≠ 0 je a(x − p)² + q = q natanko pri x = p (ekstrem je dosežen le v temenu).
pomozno -/
theorem le_v_temenu (a p q x : ℝ) (ha : a ≠ 0) : a * (x - p) ^ 2 + q = q ↔ x = p := by
  constructor
  · intro h
    have h2 : a * (x - p) ^ 2 = 0 := by linarith
    have := (mul_eq_zero.mp h2).resolve_left ha
    linarith [pow_eq_zero_iff (n := 2) (two_ne_zero) |>.mp this]
  · rintro rfl; ring
/-- Predpostavka `le_v_temenu` se da izpolniti (a = 1). -/
example := le_v_temenu 1 0 0 0 one_ne_zero

/-- Razlaga 5, Bolj natančno (simetrija): f(p + d) = ad² + q = f(p − d); premica x = p je simetrijska os.
trditev: MAT-SS-2/kvadratna-funkcija#simetrija
besedilo: »Simetrija.** Za poljuben $d$ velja $f(p + d) = ad^2 + q = f(p - d)$. Točki, ki sta enako oddaljeni od $p$, imata torej enako vrednost; premica $x = p$ je simetrijska os.« -/
theorem simetrija (a p q d : ℝ) : a * (p + d - p) ^ 2 + q = a * d ^ 2 + q ∧ a * d ^ 2 + q = a * (p - d - p) ^ 2 + q :=
  ⟨by ring, by ring⟩

/-- Razlaga 5, Primer 3 (formula), Povzetek: če je a ≠ 0 in f(t₁) = f(t₂) za t₁ ≠ t₂, leži simetrijska os
na sredini: p = (t₁ + t₂)/2 (tudi za ničli: p = (x₁ + x₂)/2).
trditev: MAT-SS-2/kvadratna-funkcija#os-na-sredini
besedilo: »$f(t) = a(t - p)^2 + q$; enaki vrednosti $f(t_1) = f(t_2)$ ležita simetrično glede na os: $p = \dfrac{t_1 + t_2}{2}$« -/
theorem os_na_sredini (a p q t₁ t₂ : ℝ) (ha : a ≠ 0) (hne : t₁ ≠ t₂)
    (h : a * (t₁ - p) ^ 2 + q = a * (t₂ - p) ^ 2 + q) : p = (t₁ + t₂) / 2 := by
  have h0 : a * ((t₁ - t₂) * (t₁ + t₂ - 2 * p)) = 0 := by linear_combination h
  rcases mul_eq_zero.mp h0 with h1 | h1
  · exact absurd h1 ha
  · rcases mul_eq_zero.mp h1 with h2 | h2
    · exact absurd (sub_eq_zero.mp h2) hne
    · linarith
/-- Predpostavke `os_na_sredini` se dajo izpolniti (a = 1, p = 0, t = ±1). -/
example := os_na_sredini 1 0 0 1 (-1) one_ne_zero (by norm_num) (by norm_num)

/-- Razlaga 5: x² − 6x + 5: f(0) = 5 = f(6) (x² − 6x = x(x − 6)), sredina (0 + 6)/2 = 3, f(3) = −4;
x² − 6x + 5 = (x² − 6x + 9) − 9 + 5 = (x − 3)² − 4.
trditev: MAT-SS-2/kvadratna-funkcija#teme-x2-6x-5
besedilo: »Pri $x = 0$ je $f(0) = 5$. Enako vrednost dobimo še tam, kjer je $x^2 - 6x = x(x - 6)$ spet enako $0$, torej pri $x = 6$. Točki $(0, 5)$ in $(6, 5)$ sta enako visoko, zato leži simetrijska os na sredini med njima, pri $x = 3$. Teme je $T(3, f(3)) = T(3, -4)$. Sklep drži, ker je graf res premaknjena parabola $y = x^2$: $x^2 - 6x + 5 = (x^2 - 6x + 9) - 9 + 5 = (x - 3)^2 - 4$.« -/
theorem teme_x2_6x_5 (x : ℝ) : ((0 : ℝ) ^ 2 - 6 * 0 + 5 = 5 ∧ (6 : ℝ) ^ 2 - 6 * 6 + 5 = 5) ∧
    x ^ 2 - 6 * x = x * (x - 6) ∧ ((0 : ℝ) + 6) / 2 = 3 ∧ (3 : ℝ) ^ 2 - 6 * 3 + 5 = -4 ∧
    (x ^ 2 - 6 * x + 5 = (x ^ 2 - 6 * x + 9) - 9 + 5 ∧ (x ^ 2 - 6 * x + 9) - 9 + 5 = (x - 3) ^ 2 - 4) := by
  refine ⟨by norm_num, by ring, by norm_num, by norm_num, by ring, by ring⟩

/-- Razlaga 5: pri f(x) = x² − 6x + 5 je f(0) = 5, f(x) = 5 natanko pri x = 0 in x = 6, os je na sredini (0 + 6)/2 = 3, teme je T(3, −4).
trditev: MAT-SS-2/kvadratna-funkcija#teme-racun
besedilo: »Pri $x = 0$ je $f(0) = 5$. Enako vrednost dobimo še tam, kjer je $x^2 - 6x = x(x - 6)$ spet enako $0$, torej pri $x = 6$. Točki $(0, 5)$ in $(6, 5)$ sta enako visoko, zato leži simetrijska os na sredini med njima, pri $x = 3$. Teme je $T(3, f(3)) = T(3, -4)$.« -/
theorem teme_racun : (0 : ℝ) ^ 2 - 6 * 0 + 5 = 5 ∧ (∀ x : ℝ, x ^ 2 - 6 * x = x * (x - 6)) ∧
    (∀ x : ℝ, x ^ 2 - 6 * x + 5 = 5 ↔ x = 0 ∨ x = 6) ∧ ((0 : ℝ) + 6) / 2 = 3 ∧ (3 : ℝ) ^ 2 - 6 * 3 + 5 = -4 ∧
    (∀ d : ℝ, (3 + d) ^ 2 - 6 * (3 + d) + 5 = (3 - d) ^ 2 - 6 * (3 - d) + 5) ∧ JeTeme (fun x => x ^ 2 - 6 * x + 5) 3 (-4) :=
  ⟨by norm_num, fun x => by ring, fun x => resitvi_iz one_ne_zero (by ring), by norm_num, by norm_num, fun d => by ring,
    teme_iz _ 1 3 (-4) one_ne_zero fun x => by ring⟩

/-- Razlaga 5: graf x² − 6x + 5 = (x − 3)² − 4 je parabola y = x², premaknjena za (3, −4).
trditev: MAT-SS-2/kvadratna-funkcija#premaknjena
besedilo: »ker je graf res premaknjena parabola $y = x^2$: $x^2 - 6x + 5 = (x^2 - 6x + 9) - 9 + 5 = (x - 3)^2 - 4$« -/
theorem premaknjena : (∀ x : ℝ, x ^ 2 - 6 * x + 5 = (x ^ 2 - 6 * x + 9) - 9 + 5 ∧ (x ^ 2 - 6 * x + 9) - 9 + 5 = (x - 3) ^ 2 - 4) ∧
    {P : ℝ × ℝ | P.2 = P.1 ^ 2 - 6 * P.1 + 5} = (fun P : ℝ × ℝ => (P.1 + 3, P.2 + -4)) '' {P : ℝ × ℝ | P.2 = P.1 ^ 2} := by
  refine ⟨fun x => ⟨by ring, by ring⟩, ?_⟩
  have h := premik 1 3 (-4)
  simp only [one_mul] at h
  rw [← h]; ext P
  simp only [mem_ofPred_eq, show P.1 ^ 2 - 6 * P.1 + 5 = (P.1 - 3) ^ 2 + -4 by ring]

/-- Razlaga 5 (splošno, 1. korak): ax² + bx = x(ax + b) je 0 natanko pri x = 0 in x = −b/a; tam je vrednost funkcije c.
trditev: MAT-SS-2/kvadratna-funkcija#teme-korak1
besedilo: »Izraz $ax^2 + bx = x(ax + b)$ je enak $0$ pri $x = 0$ in pri $x = -\dfrac{b}{a}$; tam je vrednost funkcije obakrat $c$.« -/
theorem teme_korak1 (a b c : ℝ) (ha : a ≠ 0) : (∀ x, a * x ^ 2 + b * x = x * (a * x + b)) ∧
    (∀ x, a * x ^ 2 + b * x = 0 ↔ x = 0 ∨ x = -b / a) ∧ a * 0 ^ 2 + b * 0 + c = c ∧ a * (-b / a) ^ 2 + b * (-b / a) + c = c :=
  ⟨fun x => by ring, fun x => resitvi_iz ha (by field_simp; ring), by ring, by field_simp; ring⟩
/-- Predpostavka trditve `teme_korak1` se da izpolniti (x² − 6x + 5). -/
example := teme_korak1 1 (-6) 5 one_ne_zero

/-- Razlaga 5 (2. korak): sredina med 0 in −b/a je −b/(2a); pri b = 0 obe sovpadeta v 0, kjer je teme (0, c); pri metu
iz Primera 2 sta 0 in 4,8 (višina obakrat 2,25), sredina 2,4.
trditev: MAT-SS-2/kvadratna-funkcija#teme-korak2
besedilo: »Os je na sredini med tema številoma (pri $b = 0$ sovpadeta v $x = 0$, kjer je teme). Pri metu iz Primera 2 sta to $0$ in $4{,}8$, sredina je $2{,}4$.« -/
theorem teme_korak2 (a b c : ℝ) (ha : a ≠ 0) : (0 + -b / a) / 2 = -b / (2 * a) ∧ (b = 0 → -b / a = 0) ∧
    JeTeme (fun x => a * x ^ 2 + 0 * x + c) 0 c ∧ -(1.2 : ℝ) / (-0.25) = 4.8 ∧ ((0 : ℝ) + 4.8) / 2 = 2.4 ∧
    ∀ x : ℝ, -0.25 * x ^ 2 + 1.2 * x + 2.25 = 2.25 ↔ x = 0 ∨ x = 4.8 := by
  refine ⟨by ring, fun h => by simp [h], teme_iz _ a 0 c ha fun x => by ring, by norm_num, by norm_num, fun x => ?_⟩
  exact resitvi_iz (a := -0.25) (by norm_num) (by ring)
/-- Predpostavki trditve `teme_korak2` se dasta izpolniti (x² + 1). -/
example := (teme_korak2 1 0 1 one_ne_zero).2.1 rfl

/-- Razlaga 5: točka (p, q) je teme grafa ax² + bx + c (a ≠ 0) natanko tedaj, ko je p = −b/(2a) in q = f(p).
trditev: MAT-SS-2/kvadratna-funkcija#teme-iff
besedilo: »$$p = -\frac{b}{2a}, \qquad q = f(p).$$« -/
theorem teme_iff (a b c p q : ℝ) (ha : a ≠ 0) : JeTeme (fun x => a * x ^ 2 + b * x + c) p q ↔
    p = -b / (2 * a) ∧ q = a * p ^ 2 + b * p + c := by
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨?_, h.symm⟩
    by_contra hp
    have hne : -b / a - p ≠ p := fun e => hp (by field_simp at e ⊢; linarith)
    have e : a * (-b / a - p) ^ 2 + b * (-b / a - p) + c = q := by rw [← h]; field_simp; ring
    rcases h' with h' | h'
    · exact absurd (h' _ hne) (by simp only [e, lt_irrefl, not_false_eq_true])
    · exact absurd (h' _ hne) (by simp only [e, lt_irrefl, not_false_eq_true])
  · rintro ⟨rfl, rfl⟩; exact teme_iz _ a _ _ ha fun x => temenska_iz a b c x ha
/-- Predpostavka trditve `teme_iff` se da izpolniti (x² − 4x + 1, T(2, −3)). -/
example := (teme_iff 1 (-4) 1 2 (-3) one_ne_zero).2 ⟨by norm_num, by norm_num⟩

/-- Razlaga 5 (splošno): ax² + bx = x(ax + b) je 0 pri x = 0 in x = −b/a (a ≠ 0), tam je vrednost
funkcije c; sredina (0 + (−b/a))/2 = −b/(2a) = p.
trditev: MAT-SS-2/kvadratna-funkcija#teme-splosno
besedilo: »Izraz $ax^2 + bx = x(ax + b)$ je enak $0$ pri $x = 0$ in pri $x = -\dfrac{b}{a}$; tam je vrednost funkcije obakrat $c$. - Os je na sredini med tema številoma (pri $b = 0$ sovpadeta v $x = 0$, kjer je teme).« -/
theorem teme_splosno (a b c : ℝ) (ha : a ≠ 0) : (∀ x, a * x ^ 2 + b * x = x * (a * x + b)) ∧ a * 0 ^ 2 + b * 0 + c = c ∧
      a * (-b / a) ^ 2 + b * (-b / a) + c = c ∧ (0 + -b / a) / 2 = -b / (2 * a) := by
  refine ⟨fun x => by ring, by ring, by field_simp; ring, by ring⟩
/-- Predpostavka `teme_splosno` se da izpolniti (a = 1). -/
example : (0 + -(2 : ℝ) / 1) / 2 = -2 / (2 * 1) := (teme_splosno 1 2 0 one_ne_zero).2.2.2

/-- Razlaga 5, Bolj natančno, Ustno vprašanje 2 (dopolnjevanje do popolnega kvadrata): za a ≠ 0 je
ax² + bx + c = a[(x + b/(2a))² − b²/(4a²)] + c = a(x + b/(2a))² − b²/(4a) + c; teme p = −b/(2a), q = c − b²/(4a) = f(p).
trditev: MAT-SS-2/kvadratna-funkcija#dopolnjevanje
besedilo: »$$ax^2 + bx + c = a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{b^2}{4a^2}\right] + c$$ $$ax^2 + bx + c = a\left(x + \frac{b}{2a}\right)^2 - \frac{b^2}{4a} + c$$ Od tod je $p = -\dfrac{b}{2a}$ in $q = c - \dfrac{b^2}{4a}$, kar se ujema s $q = f(p)$.« -/
theorem dopolnjevanje (a b c x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + b * x + c = a * ((x + b / (2 * a)) ^ 2 - b ^ 2 / (4 * a ^ 2)) + c ∧
      a * ((x + b / (2 * a)) ^ 2 - b ^ 2 / (4 * a ^ 2)) + c = a * (x + b / (2 * a)) ^ 2 - b ^ 2 / (4 * a) + c ∧
      a * (x + b / (2 * a)) ^ 2 - b ^ 2 / (4 * a) + c = a * (x - -b / (2 * a)) ^ 2 + (c - b ^ 2 / (4 * a)) ∧
      c - b ^ 2 / (4 * a) = a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c := by
  refine ⟨by field_simp; ring, by field_simp, by ring, by field_simp; ring⟩
/-- Predpostavka `dopolnjevanje` se da izpolniti (a = 1, b = −6, c = 5). -/
example : (1 : ℝ) * 3 ^ 2 + -6 * 3 + 5 = 1 * ((3 + -6 / (2 * 1)) ^ 2 - (-6) ^ 2 / (4 * 1 ^ 2)) + 5 :=
  (dopolnjevanje 1 (-6) 5 3 one_ne_zero).1

/-- Bolj natančno, 1. korak: izpostavimo a; kvadrat polovice koeficienta pri x je (b/(2a))² = b²/(4a²).
trditev: MAT-SS-2/kvadratna-funkcija#dopolnjevanje-1
besedilo: »Za $a \ne 0$ izpostavimo $a$, torej $ax^2 + bx = a\left(x^2 + \dfrac{b}{a}x\right)$, ter v oklepaju prištejemo in odštejemo kvadrat polovice koeficienta pri $x$:« -/
theorem dopolnjevanje_1 (a b x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + b * x = a * (x ^ 2 + b / a * x) ∧
    (b / a / 2) ^ 2 = b ^ 2 / (4 * a ^ 2) ∧ x ^ 2 + b / a * x = (x ^ 2 + b / a * x + (b / a / 2) ^ 2) - (b / a / 2) ^ 2 ∧
    x ^ 2 + b / a * x + (b / a / 2) ^ 2 = (x + b / (2 * a)) ^ 2 :=
  ⟨by field_simp, by field_simp; norm_num, by ring, by field_simp; ring⟩
/-- Predpostavka trditve `dopolnjevanje_1` se da izpolniti. -/
example := dopolnjevanje_1 1 (-6) 2 one_ne_zero

/-- Bolj natančno, 2. korak.
trditev: MAT-SS-2/kvadratna-funkcija#dopolnjevanje-2
besedilo: »$$ax^2 + bx + c = a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{b^2}{4a^2}\right] + c$$« -/
theorem dopolnjevanje_2 (a b c x : ℝ) (ha : a ≠ 0) :
    a * x ^ 2 + b * x + c = a * ((x + b / (2 * a)) ^ 2 - b ^ 2 / (4 * a ^ 2)) + c := (dopolnjevanje a b c x ha).1
/-- Predpostavka trditve `dopolnjevanje_2` se da izpolniti. -/
example := dopolnjevanje_2 1 (-6) 5 2 one_ne_zero

/-- Bolj natančno, 3. korak.
trditev: MAT-SS-2/kvadratna-funkcija#dopolnjevanje-3
besedilo: »$$ax^2 + bx + c = a\left(x + \frac{b}{2a}\right)^2 - \frac{b^2}{4a} + c$$« -/
theorem dopolnjevanje_3 (a b c x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + b * x + c = a * (x + b / (2 * a)) ^ 2 - b ^ 2 / (4 * a) + c :=
  (dopolnjevanje a b c x ha).1.trans (dopolnjevanje a b c x ha).2.1
/-- Predpostavka trditve `dopolnjevanje_3` se da izpolniti. -/
example := dopolnjevanje_3 1 (-6) 5 2 one_ne_zero

/-- Bolj natančno, sklep: teme ima koordinati p = −b/(2a) in q = c − b²/(4a) = f(p).
trditev: MAT-SS-2/kvadratna-funkcija#dopolnjevanje-4
besedilo: »Od tod je $p = -\dfrac{b}{2a}$ in $q = c - \dfrac{b^2}{4a}$, kar se ujema s $q = f(p)$.« -/
theorem dopolnjevanje_4 (a b c : ℝ) (ha : a ≠ 0) : JeTeme (fun x => a * x ^ 2 + b * x + c) (-b / (2 * a)) (c - b ^ 2 / (4 * a)) ∧
    c - b ^ 2 / (4 * a) = a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c :=
  have e := (dopolnjevanje a b c 0 ha).2.2.2
  ⟨(teme_iff a b c _ _ ha).2 ⟨rfl, e⟩, e⟩
/-- Predpostavka trditve `dopolnjevanje_4` se da izpolniti. -/
example := dopolnjevanje_4 1 (-6) 5 one_ne_zero

/-- Ustno vprašanje 2: izpostavimo a, prištejemo in odštejemo b²/(4a²) = (polovica b/a)², preberemo teme.
trditev: MAT-SS-2/kvadratna-funkcija#ustno2
besedilo: »Izpostavimo $a$ in zapišemo $ax^2 + bx + c = a\left(x^2 + \frac{b}{a}x\right) + c$. V oklepaju prištejemo in odštejemo kvadrat polovice koeficienta pri $x$, torej $\frac{b^2}{4a^2}$. Tako dobimo temensko obliko $a\left(x + \frac{b}{2a}\right)^2 + c - \frac{b^2}{4a}$. Od tod preberemo teme $T(p, q)$ s $p = -\frac{b}{2a}$ in $q = c - \frac{b^2}{4a}$, kar je enako $f(p)$.« -/
theorem ustno2 (a b c : ℝ) (ha : a ≠ 0) : (∀ x, a * x ^ 2 + b * x + c = a * (x ^ 2 + b / a * x) + c) ∧
    (b / a / 2) ^ 2 = b ^ 2 / (4 * a ^ 2) ∧
    (∀ x, a * (x ^ 2 + b / a * x) + c = a * (x ^ 2 + b / a * x + b ^ 2 / (4 * a ^ 2) - b ^ 2 / (4 * a ^ 2)) + c) ∧
    (∀ x, a * x ^ 2 + b * x + c = a * (x + b / (2 * a)) ^ 2 + c - b ^ 2 / (4 * a)) ∧
    JeTeme (fun x => a * x ^ 2 + b * x + c) (-b / (2 * a)) (c - b ^ 2 / (4 * a)) ∧
    c - b ^ 2 / (4 * a) = a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c :=
  ⟨fun x => by rw [(dopolnjevanje_1 a b x ha).1], (dopolnjevanje_1 a b 0 ha).2.1, fun x => by ring,
    fun x => by rw [dopolnjevanje_3 a b c x ha]; ring, dopolnjevanje_4 a b c ha⟩
/-- Predpostavka trditve `ustno2` se da izpolniti. -/
example := ustno2 1 (-6) 5 one_ne_zero

/-- Razlaga 5, premisli: parabola y = 2x² s temenom T(−1, 4), tj. 2(x + 1)² + 4, ne seka osi x (vse vrednosti so ≥ 4 > 0).
trditev: MAT-SS-2/kvadratna-funkcija#premisli-2x2
besedilo: »Ne seka. Ker je $a = 2 > 0$, je parabola odprta navzgor in teme je njena najnižja točka. Ta leži pri $y = 4$, nad osjo $x$, zato je ves graf nad osjo.« -/
theorem premisli_2x2 (x : ℝ) : 4 ≤ 2 * (x - -1) ^ 2 + 4 ∧ 2 * (x - -1) ^ 2 + 4 ≠ 0 := by
  constructor <;> nlinarith [sq_nonneg (x + 1)]

/-- Razlaga 5, Preveri: teme x² − 4x + 1 je T(2, −3): p = −(−4)/(2·1) = 2, q = 4 − 8 + 1 = −3.
trditev: MAT-SS-2/kvadratna-funkcija#preveri-teme
besedilo: »$f(x) = x^2 - 4x + 1$? ($p = 2$, $q = f(2) = 4 - 8 + 1 = -3$, torej $T(2, -3)$.)« -/
theorem preveri_teme (x : ℝ) : -(-4 : ℝ) / (2 * 1) = 2 ∧ ((2 : ℝ) ^ 2 - 4 * 2 + 1 = 4 - 8 + 1 ∧
    (4 : ℝ) - 8 + 1 = -3) ∧ x ^ 2 - 4 * x + 1 = (x - 2) ^ 2 + -3 := by
  refine ⟨by norm_num, by norm_num, by ring⟩

/-! ## Ničle -/

/-- Razlaga 6: v točki (x, 0) ima graf skupno točko z osjo x natanko tedaj, ko je f(x) = 0.
trditev: MAT-SS-2/kvadratna-funkcija#nicla-graf
besedilo: »Ničla je vrednost $x$, pri kateri je $f(x) = 0$; tam graf seka ali se dotika osi $x$« -/
theorem nicla_graf (a b c x : ℝ) : ((x, 0) : ℝ × ℝ) ∈ {P : ℝ × ℝ | P.2 = a * P.1 ^ 2 + b * P.1 + c} ↔ a * x ^ 2 + b * x + c = 0 := by
  simp only [mem_ofPred_eq]; exact eq_comm

/-- Razlaga 6: a(x − p)² + q = 0 ⇔ (x − p)² = −q/a (a ≠ 0).
trditev: MAT-SS-2/kvadratna-funkcija#nicle-iz-temenske
besedilo: »iz temenske oblike**: rešimo $a(x - p)^2 + q = 0$, torej $(x - p)^2 = -\dfrac{q}{a}$, in korenimo (ne pozabi na $\pm$);« -/
theorem nicle_iz_temenske (a p q x : ℝ) (ha : a ≠ 0) : a * (x - p) ^ 2 + q = 0 ↔ (x - p) ^ 2 = -q / a := by
  rw [eq_div_iff ha]
  constructor <;> intro h <;> linarith
/-- Predpostavka `nicle_iz_temenske` se da izpolniti (a = 1). -/
example := nicle_iz_temenske 1 1 (-4) 3 one_ne_zero

/-- Razlaga 6 (razstavljanje): x² − 5x + 6 = (x − 2)(x − 3), ničli 2 in 3; 2x² − 10x + 12 = 2(x² − 5x + 6).
trditev: MAT-SS-2/kvadratna-funkcija#razstavljanje
besedilo: »z razstavljanjem**, kot znaš iz 1. letnika: $x^2 - 5x + 6 = (x - 2)(x - 3)$, ničli sta $2$ in $3$. Pri $a \ne 1$ najprej izpostavi $a$: $2x^2 - 10x + 12 = 2(x^2 - 5x + 6)$.« -/
theorem razstavljanje (x : ℝ) : x ^ 2 - 5 * x + 6 = (x - 2) * (x - 3) ∧
    (x ^ 2 - 5 * x + 6 = 0 ↔ x = 2 ∨ x = 3) ∧ 2 * x ^ 2 - 10 * x + 12 = 2 * (x ^ 2 - 5 * x + 6) := by
  refine ⟨by ring, ?_, by ring⟩
  rw [enacba_iff (P := (x - 2) * (x - 3)) (by ring), dva_faktorja]

/-- Bolj natančno: za a ≠ 0 je −q/a > 0 natanko tedaj, ko sta a in q različno predznačena (a·q < 0).
trditev: MAT-SS-2/kvadratna-funkcija#desna-pozitivna
besedilo: »Iz $(x - p)^2 = -\dfrac{q}{a}$ sledi: desna stran je pozitivna natanko tedaj, ko sta $a$ in $q$ različno predznačena« -/
theorem desna_pozitivna (a q : ℝ) (ha : a ≠ 0) : 0 < -q / a ↔ a * q < 0 := by
  have e : -q / a = -(a * q) / a ^ 2 := by field_simp
  rw [e, div_pos_iff_of_pos_right (by positivity)]
  constructor <;> intro h <;> linarith
/-- Predpostavka `desna_pozitivna` se da izpolniti (a = 1). -/
example := desna_pozitivna 1 (-4) one_ne_zero

/-- Razlaga 6, Povzetek, Bolj natančno, Ustno vprašanje 3 (število ničel): a, q različnih predznakov ⇒
ničli p ± √(−q/a) (simetrični glede na p, razdalja 2√(−q/a) ni odvisna od p); q = 0 ⇒ ena (dvojna) ničla
p in f(x) = a(x − p)²; a, q enakih predznakov ⇒ realnih ničel ni.
trditev: MAT-SS-2/kvadratna-funkcija#stevilo-nicel
besedilo: »Če sta $a$ in $q$ različno predznačena, je desna stran pozitivna in funkcija ima dve realni ničli $p \pm \sqrt{-\frac{q}{a}}$. Pri $q = 0$ ima eno dvojno ničlo $p$, saj teme leži na osi $x$. Če sta $a$ in $q$ enako predznačena, realnih ničel ni.« -/
theorem stevilo_nicel (a p q : ℝ) (ha : a ≠ 0) :
    (a * q < 0 → (∀ x, a * (x - p) ^ 2 + q = 0 ↔ x = p - Real.sqrt (-q / a) ∨ x = p + Real.sqrt (-q / a)) ∧
        (p - Real.sqrt (-q / a) + (p + Real.sqrt (-q / a))) / 2 = p ∧
        (p + Real.sqrt (-q / a)) - (p - Real.sqrt (-q / a)) = 2 * Real.sqrt (-q / a)) ∧
      (q = 0 → ∀ x, (a * (x - p) ^ 2 + q = 0 ↔ x = p) ∧ a * (x - p) ^ 2 + q = a * (x - p) ^ 2) ∧
      (0 < a * q → ∀ x, a * (x - p) ^ 2 + q ≠ 0) := by
  refine ⟨fun hq => ⟨fun x => ?_, by ring, by ring⟩, fun hq x => ?_, fun hq x h => ?_⟩
  · have hpos : 0 < -q / a := (desna_pozitivna a q ha).2 hq
    have hs : Real.sqrt (-q / a) ^ 2 = -q / a := Real.sq_sqrt hpos.le
    have hq' : a * Real.sqrt (-q / a) ^ 2 = -q := by rw [hs]; field_simp
    have e : a * (x - p) ^ 2 + q =
        a * ((x - (p - Real.sqrt (-q / a))) * (x - (p + Real.sqrt (-q / a)))) := by
      linear_combination hq'
    rw [e, mul_eq_zero, or_iff_right ha, dva_faktorja]
  · subst hq
    refine ⟨?_, by ring⟩
    simp [ha, sub_eq_zero]
  · have h2 : a * (a * (x - p) ^ 2 + q) = 0 := by rw [h, mul_zero]
    nlinarith [sq_nonneg (a * (x - p))]
/-- Predpostavka `stevilo_nicel` se da izpolniti (a = 1). -/
example : (1 : ℝ) * (1 - 1) ^ 2 + 0 = 0 ↔ (1 : ℝ) = 1 := ((stevilo_nicel 1 1 0 one_ne_zero).2.1 rfl 1).1

/-- Razlaga 6: število realnih ničel je 2 pri različno predznačenih a in q, 1 pri q = 0 (dvojna: f(x) = a(x − p)²), 0 pri enako predznačenih.
trditev: MAT-SS-2/kvadratna-funkcija#stevilo-nicel-moc
besedilo: »Iz lege temena in smeri odprtosti vidiš, koliko realnih ničel je: če sta $a$ in $q$ različno predznačena, sta dve; če je $q = 0$, je ena (dvojna, teme leži na osi $x$); če sta $a$ in $q$ enako predznačena, realnih ničel ni. Pri dvojni ničli je ničelna oblika $f(x) = a(x - x_1)^2$.« -/
theorem stevilo_nicel_moc (a p q : ℝ) (ha : a ≠ 0) : (a * q < 0 → {x : ℝ | a * (x - p) ^ 2 + q = 0}.ncard = 2) ∧
    (q = 0 → {x : ℝ | a * (x - p) ^ 2 + q = 0} = {p} ∧ ∀ x, a * (x - p) ^ 2 + q = a * (x - p) ^ 2) ∧
    (0 < a * q → {x : ℝ | a * (x - p) ^ 2 + q = 0} = ∅) := by
  refine ⟨fun h => ?_, fun h => ⟨Set.ext fun x => (((stevilo_nicel a p q ha).2.1 h) x).1, fun x => by rw [h, add_zero]⟩,
    fun h => eq_empty_iff_forall_notMem.2 ((stevilo_nicel a p q ha).2.2 h)⟩
  have hs : 0 < √(-q / a) := Real.sqrt_pos.2 ((desna_pozitivna a q ha).2 h)
  rw [show {x : ℝ | a * (x - p) ^ 2 + q = 0} = {_, _} from Set.ext ((stevilo_nicel a p q ha).1 h).1]
  exact Set.ncard_pair (by linarith)
/-- Predpostavke trditve `stevilo_nicel_moc` se dajo izpolniti (q = −4, 0, 4 pri a = p = 1). -/
example := And.intro ((stevilo_nicel_moc 1 1 (-4) one_ne_zero).1 (by norm_num))
  (And.intro ((stevilo_nicel_moc 1 1 0 one_ne_zero).2.1 rfl) ((stevilo_nicel_moc 1 1 4 one_ne_zero).2.2 (by norm_num)))

/-- Razlaga 6 (slika): a = 1, p = 1, q = −4: ničli 1 ∓ √4, tj. −1 in 3.
trditev: MAT-SS-2/kvadratna-funkcija#slika-nicle
besedilo: »Na sliki je $a = 1$, $p = 1$ in $q = -4$, ista parabola kot v 4. točki: teme $T(1, -4)$ leži pod osjo $x$, ničli $x_1 = -1$ in $x_2 = 3$ (točki na osi $x$) sta enako daleč od črtkane osi.« -/
theorem slika_nicle (x : ℝ) : (x - 1) ^ 2 + -4 = 0 ↔ x = -1 ∨ x = 3 := by
  rw [enacba_iff (P := (x - -1) * (x - 3)) (by ring), dva_faktorja]

/-- Razlaga 6, poskus 1 (a = p = 1): pri q < 0 je razdalja med ničlama 2√(−q) in se z dvigovanjem q manjša, pri q = 0 je
ničla le teme x = 1, pri q > 0 ničel ni.
trditev: MAT-SS-2/kvadratna-funkcija#dvigovanje-q
besedilo: »Dviguj $q$ proti $0$: ničli se bližata druga drugi, pri $q = 0$ se zlijeta v temenu (na sliki ostane le točka T), pri $q > 0$ izgineta.« -/
theorem dvigovanje_q : (∀ q : ℝ, q < 0 → ∀ x : ℝ, (x - 1) ^ 2 + q = 0 ↔ x = 1 - √(-q) ∨ x = 1 + √(-q)) ∧
    (∀ q q' : ℝ, q < q' → q' < 0 → (1 + √(-q')) - (1 - √(-q')) < (1 + √(-q)) - (1 - √(-q))) ∧
    (∀ x : ℝ, (x - 1) ^ 2 + 0 = 0 ↔ x = 1) ∧ ∀ q : ℝ, 0 < q → ∀ x : ℝ, (x - 1) ^ 2 + q ≠ 0 := by
  refine ⟨fun q hq x => ?_, fun q q' h h' => ?_, fun x => ?_, fun q hq x => by positivity⟩
  · have hs := Real.sq_sqrt (neg_pos.2 hq).le
    exact resitvi_iz one_ne_zero (by linear_combination hs)
  · linarith [Real.sqrt_lt_sqrt (neg_pos.2 h').le (neg_lt_neg h)]
  · simpa only [one_mul] using le_v_temenu 1 1 0 x one_ne_zero
/-- Predpostavke trditve `dvigovanje_q` se dajo izpolniti (q = −4, −1, 1). -/
example := And.intro (dvigovanje_q.1 (-4) (by norm_num) 3)
  (And.intro (dvigovanje_q.2.1 (-4) (-1) (by norm_num) (by norm_num)) (dvigovanje_q.2.2.2 1 one_pos 0))

/-- Razlaga 6, premisli: f(x) = −2(x − 1)² + 8 seka os x pri x = −1 in x = 3; g(x) = 2(x − 1)² + 8 je povsod ≥ 8 > 0 in osi ne seka.
trditev: MAT-SS-2/kvadratna-funkcija#premisli-f-g
besedilo: »Obe imata teme $T(1, 8)$ nad osjo $x$. Parabola $f$ je odprta navzdol, njena kraka se spuščata in os $x$ presečeta dvakrat, pri $x = -1$ in $x = 3$. Parabola $g$ je odprta navzgor, teme je njena najnižja točka, zato je ves graf nad osjo.« -/
theorem premisli_f_g (x : ℝ) : (-2 * (x - 1) ^ 2 + 8 = 0 ↔ x = -1 ∨ x = 3) ∧ 8 ≤ 2 * (x - 1) ^ 2 + 8 ∧ 2 * (x - 1) ^ 2 + 8 ≠ 0 := by
  refine ⟨?_, by nlinarith [sq_nonneg (x - 1)], by nlinarith [sq_nonneg (x - 1)]⟩
  rw [enacba_iff (P := -2 * ((x - -1) * (x - 3))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Razlaga 6, Preveri: ničli (x − 1)² − 3 sta 1 − √3 in 1 + √3.
trditev: MAT-SS-2/kvadratna-funkcija#preveri-koren3
besedilo: »Iz $x - 1 = \pm\sqrt{3}$ sledi $x_1 = 1 - \sqrt{3}$ in $x_2 = 1 + \sqrt{3}$« -/
theorem preveri_koren3 (x : ℝ) : (x - 1) ^ 2 - 3 = 0 ↔ x = 1 - Real.sqrt 3 ∨ x = 1 + Real.sqrt 3 := by
  have hs : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  rw [enacba_iff (P := (x - (1 - Real.sqrt 3)) * (x - (1 + Real.sqrt 3))) (by linear_combination hs),
    dva_faktorja]

/-! ## Lastnosti -/

/-- Razlaga 7, Povzetek: za a > 0 funkcija a(x − p)² + q pada na (−∞, p], narašča na [p, ∞).
trditev: MAT-SS-2/kvadratna-funkcija#monotonost-poz
besedilo: »Lastnosti.** Za $a > 0$ funkcija pada na intervalu $(-\infty, p]$ in narašča na $[p, \infty)$,« -/
theorem monotonost_poz (a p q : ℝ) (ha : 0 < a) : StrictAntiOn (fun x => a * (x - p) ^ 2 + q) (Iic p) ∧
      StrictMonoOn (fun x => a * (x - p) ^ 2 + q) (Ici p) := by
  refine ⟨fun x hx y hy hxy => ?_, fun x hx y hy hxy => ?_⟩
  · simp only [mem_Iic] at hx hy
    show a * (y - p) ^ 2 + q < a * (x - p) ^ 2 + q
    nlinarith [mul_pos ha (mul_pos (sub_pos.2 hxy) (by linarith : (0 : ℝ) < 2 * p - x - y))]
  · simp only [mem_Ici] at hx hy
    show a * (x - p) ^ 2 + q < a * (y - p) ^ 2 + q
    nlinarith [mul_pos ha (mul_pos (sub_pos.2 hxy) (by linarith : (0 : ℝ) < x + y - 2 * p))]
/-- Predpostavka `monotonost_poz` se da izpolniti (a = 1). -/
example : StrictMonoOn (fun x : ℝ => 1 * (x - 0) ^ 2 + 0) (Ici 0) := (monotonost_poz 1 0 0 one_pos).2

/-- Razlaga 7, Povzetek: za a < 0 funkcija a(x − p)² + q narašča na (−∞, p], pada na [p, ∞).
trditev: MAT-SS-2/kvadratna-funkcija#monotonost-neg
besedilo: »Za $a < 0$ je obratno: narašča na $(-\infty, p]$, pada na $[p, \infty)$« -/
theorem monotonost_neg (a p q : ℝ) (ha : a < 0) : StrictMonoOn (fun x => a * (x - p) ^ 2 + q) (Iic p) ∧
      StrictAntiOn (fun x => a * (x - p) ^ 2 + q) (Ici p) := by
  refine ⟨fun x hx y hy hxy => ?_, fun x hx y hy hxy => ?_⟩
  · simp only [mem_Iic] at hx hy
    show a * (x - p) ^ 2 + q < a * (y - p) ^ 2 + q
    nlinarith [mul_pos (neg_pos.2 ha) (mul_pos (sub_pos.2 hxy) (by linarith : (0 : ℝ) < 2 * p - x - y))]
  · simp only [mem_Ici] at hx hy
    show a * (y - p) ^ 2 + q < a * (x - p) ^ 2 + q
    nlinarith [mul_pos (neg_pos.2 ha) (mul_pos (sub_pos.2 hxy) (by linarith : (0 : ℝ) < x + y - 2 * p))]
/-- Predpostavka `monotonost_neg` se da izpolniti (a = −1). -/
example : StrictMonoOn (fun x : ℝ => -1 * (x - 0) ^ 2 + 0) (Iic 0) :=
  (monotonost_neg (-1) 0 0 (by norm_num)).1

/-- Razlaga 7, Povzetek: zaloga vrednosti a(x − p)² + q je [q, ∞) za a > 0 in (−∞, q] za a < 0.
trditev: MAT-SS-2/kvadratna-funkcija#zaloga
besedilo: »$a > 0$: $Z_f = [q, \infty)$; $a < 0$: $Z_f = (-\infty, q]$« -/
theorem zaloga (a p q : ℝ) : (0 < a → range (fun x => a * (x - p) ^ 2 + q) = Ici q) ∧
      (a < 0 → range (fun x => a * (x - p) ^ 2 + q) = Iic q) := by
  refine ⟨fun ha => ?_, fun ha => ?_⟩
  · ext y
    simp only [mem_range, mem_Ici]
    constructor
    · rintro ⟨x, rfl⟩; nlinarith [sq_nonneg (x - p)]
    · intro hy
      have hd : 0 ≤ (y - q) / a := div_nonneg (by linarith) ha.le
      refine ⟨p + Real.sqrt ((y - q) / a), ?_⟩
      rw [show p + Real.sqrt ((y - q) / a) - p = Real.sqrt ((y - q) / a) by ring, Real.sq_sqrt hd]
      field_simp; ring
  · ext y
    simp only [mem_range, mem_Iic]
    constructor
    · rintro ⟨x, rfl⟩; nlinarith [sq_nonneg (x - p)]
    · intro hy
      have hd : 0 ≤ (y - q) / a := div_nonneg_of_nonpos (by linarith) ha.le
      have ha0 : a ≠ 0 := ha.ne
      refine ⟨p + Real.sqrt ((y - q) / a), ?_⟩
      rw [show p + Real.sqrt ((y - q) / a) - p = Real.sqrt ((y - q) / a) by ring, Real.sq_sqrt hd]
      field_simp; ring

/-- Razlaga 3: pri a > 0 je teme (p, q) najnižja točka, vrednosti pa zavzamejo ves [q, ∞) (odprta navzgor).
trditev: MAT-SS-2/kvadratna-funkcija#odprta-navzgor
besedilo: »$a > 0$: parabola je odprta **navzgor**, teme je najnižja točka (minimum).« -/
theorem odprta_navzgor (a p q : ℝ) (ha : 0 < a) : (∀ x, x ≠ p → a * (p - p) ^ 2 + q < a * (x - p) ^ 2 + q) ∧
    range (fun x => a * (x - p) ^ 2 + q) = Ici q := by
  refine ⟨fun x hx => ?_, (zaloga a p q).1 ha⟩
  have := sub_ne_zero.2 hx
  have : 0 < a * (x - p) ^ 2 := by positivity
  linarith [show a * (p - p) ^ 2 = 0 by ring]
/-- Predpostavki trditve `odprta_navzgor` se dasta izpolniti (2(x − 1)² − 8, x = 3). -/
example := (odprta_navzgor 2 1 (-8) two_pos).1 3 (by norm_num)

/-- Razlaga 3: pri a < 0 je teme (p, q) najvišja točka, vrednosti pa zavzamejo ves (−∞, q] (odprta navzdol).
trditev: MAT-SS-2/kvadratna-funkcija#odprta-navzdol
besedilo: »$a < 0$: parabola je odprta **navzdol**, teme je najvišja točka (maksimum).« -/
theorem odprta_navzdol (a p q : ℝ) (ha : a < 0) : (∀ x, x ≠ p → a * (x - p) ^ 2 + q < a * (p - p) ^ 2 + q) ∧
    range (fun x => a * (x - p) ^ 2 + q) = Iic q := by
  refine ⟨fun x hx => ?_, (zaloga a p q).2 ha⟩
  have := sub_ne_zero.2 hx
  have : 0 < -a * (x - p) ^ 2 := mul_pos (neg_pos.2 ha) (by positivity)
  linarith [show a * (p - p) ^ 2 = 0 by ring]
/-- Predpostavki trditve `odprta_navzdol` se dasta izpolniti (−x² + 4, x = 1). -/
example := (odprta_navzdol (-1) 0 4 (by norm_num)).1 1 one_ne_zero

/-- Razlaga 6, poskus 2 (p = 1, q > 0 iz poskusa 1): pri a = −1 funkcija od temena navzdol pada pod vsako mejo in ima spet ničli 1 ± √q.
trditev: MAT-SS-2/kvadratna-funkcija#a-negativen
besedilo: »Nastavi $a = -1$: ničli se vrneta, ker se kraka zdaj spuščata proti osi.« -/
theorem a_negativen (q : ℝ) (hq : 0 < q) : (∀ x : ℝ, -1 * (x - 1) ^ 2 + q = 0 ↔ x = 1 - √q ∨ x = 1 + √q) ∧ 1 - √q ≠ 1 + √q ∧
    range (fun x : ℝ => -1 * (x - 1) ^ 2 + q) = Iic q := by
  have hs := Real.sq_sqrt hq.le
  have := Real.sqrt_pos.2 hq
  exact ⟨fun x => resitvi_iz (a := -1) (by norm_num) (by linear_combination -hs), by linarith, (zaloga (-1) 1 q).2 (by norm_num)⟩
/-- Predpostavka trditve `a_negativen` se da izpolniti (q = 1). -/
example := a_negativen 1 one_pos
/-- Predpostavki trditve `zaloga` se dasta izpolniti (a = 1 in a = −1). -/
example := And.intro ((zaloga 1 0 0).1 one_pos) ((zaloga (-1) 0 0).2 (by norm_num))

/-- Razlaga 7, Preveri: zaloga vrednosti −(x − 2)² + 9 je (−∞, 9].
trditev: MAT-SS-2/kvadratna-funkcija#preveri-zaloga
besedilo: »$f(x) = -(x - 2)^2 + 9$? ($(-\infty, 9]$, ker je $a < 0$.)« -/
theorem preveri_zaloga : range (fun x : ℝ => -(x - 2) ^ 2 + 9) = Iic 9 := by
  have e : (fun x : ℝ => -(x - 2) ^ 2 + 9) = fun x => -1 * (x - 2) ^ 2 + 9 := by funext x; ring
  rw [e]; exact (zaloga (-1) 2 9).2 (by norm_num)

/-- Razlaga 8: parabola skozi (0, 3), (1, 2), (2, 5): c = 3, a + b = −1, 2a + b = 1, a = 2, b = −3 (enolično), f(x) = 2x² − 3x + 3.
trditev: MAT-SS-2/kvadratna-funkcija#predpis-iz-tock
besedilo: »Pri $(0, 3)$, $(1, 2)$ in $(2, 5)$ je $c = f(0) = 3$. Iz $f(1) = a + b + 3 = 2$ sledi $a + b = -1$, iz $f(2) = 4a + 2b + 3 = 5$ pa $2a + b = 1$. Odštejemo: $a = 2$, torej $b = -3$ in $f(x) = 2x^2 - 3x + 3$.« -/
theorem predpis_iz_tock (a b c : ℝ) : (a * 0 ^ 2 + b * 0 + c = 3 ∧ a * 1 ^ 2 + b * 1 + c = 2 ∧ a * 2 ^ 2 + b * 2 + c = 5) ↔
      (a = 2 ∧ b = -3 ∧ c = 3) := by
  constructor
  · rintro ⟨h0, h1, h2⟩
    have hc : c = 3 := by linarith
    have e1 : a + b = -1 := by linarith
    have e2 : 2 * a + b = 1 := by linarith
    have ha : a = 2 := by linarith
    exact ⟨ha, by linarith, hc⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-! ## Rešeni primeri -/

/-- Primer 1: f(x) = 2(x − 1)² − 8: teme T(1, −8) je minimum (a = 2 > 0, |2| > 1), f(0) = 2(0 − 1)² − 8 =
2 − 8 = −6, zrcalna točka f(2) = −6.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-teme
besedilo: »Teme: $T(1, -8)$. Ker je $a = 2 > 0$, je parabola odprta navzgor in ožja od $y = x^2$. 2. Presečišče z osjo $y$: $f(0) = 2(0 - 1)^2 - 8 = 2 - 8 = -6$, torej točka $(0, -6)$.« -/
theorem primer1_teme : (∀ x : ℝ, -8 ≤ 2 * (x - 1) ^ 2 - 8) ∧ 2 * ((1 : ℝ) - 1) ^ 2 - 8 = -8 ∧
    (0 : ℝ) < 2 ∧ 1 < |(2 : ℝ)| ∧ (2 * ((0 : ℝ) - 1) ^ 2 - 8 = 2 - 8 ∧ (2 : ℝ) - 8 = -6) ∧ 2 * ((2 : ℝ) - 1) ^ 2 - 8 = -6 := by
  refine ⟨fun x => by nlinarith [sq_nonneg (x - 1)], by norm_num, by norm_num, ?_, by norm_num,
    by norm_num⟩
  rw [abs_of_pos (by norm_num)]; norm_num

/-- Primer 1 in Ponovitev: teme temenske oblike; ničle so rešitve enačbe a(x − p)² + q = 0, tj. (x − p)² = −q/a.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-obrazec
besedilo: »$f(x) = a(x - p)^2 + q$, teme $T(p, q)$« -/
theorem primer1_obrazec (a p q : ℝ) (ha : a ≠ 0) : JeTeme (fun x => a * (x - p) ^ 2 + q) p q ∧
    ∀ x, a * (x - p) ^ 2 + q = 0 ↔ (x - p) ^ 2 = -q / a :=
  ⟨temenska_teme a p q ha, fun x => nicle_iz_temenske a p q x ha⟩
/-- Predpostavka trditve `primer1_obrazec` se da izpolniti. -/
example := primer1_obrazec 2 1 (-8) two_ne_zero

/-- Primer 1, korak 1: teme T(1, −8), a = 2 > 0 (vrednosti segajo v [−8, ∞)), pri a = 2 je parabola ožja: 2x² > x² za x ≠ 0.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-k1
besedilo: »Teme: $T(1, -8)$. Ker je $a = 2 > 0$, je parabola odprta navzgor in ožja od $y = x^2$.« -/
theorem primer1_k1 : JeTeme (fun x => 2 * (x - 1) ^ 2 - 8) 1 (-8) ∧ (0 : ℝ) < 2 ∧
    (∀ x : ℝ, -8 ≤ 2 * (x - 1) ^ 2 - 8) ∧ ∀ x : ℝ, x ≠ 0 → x ^ 2 < 2 * x ^ 2 := by
  refine ⟨teme_iz _ 2 1 (-8) two_ne_zero fun x => by ring, two_pos, fun x => by nlinarith [sq_nonneg (x - 1)], fun x hx => ?_⟩
  have : 0 < x ^ 2 := by positivity
  linarith
/-- Predpostavka trditve `primer1_k1` se da izpolniti (x = 1). -/
example := primer1_k1.2.2.2 1 one_ne_zero

/-- Primer 1, korak 2: presečišče z osjo y (edina točka grafa z x = 0) je (0, −6).
trditev: MAT-SS-2/kvadratna-funkcija#primer1-k2
besedilo: »Presečišče z osjo $y$: $f(0) = 2(0 - 1)^2 - 8 = 2 - 8 = -6$, torej točka $(0, -6)$.« -/
theorem primer1_k2 : 2 * ((0 : ℝ) - 1) ^ 2 - 8 = 2 - 8 ∧ (2 : ℝ) - 8 = -6 ∧
    ∀ y : ℝ, ((0, y) : ℝ × ℝ) ∈ {P : ℝ × ℝ | P.2 = 2 * (P.1 - 1) ^ 2 - 8} ↔ y = -6 := by
  refine ⟨by norm_num, by norm_num, fun y => ?_⟩
  show y = 2 * ((0 : ℝ) - 1) ^ 2 - 8 ↔ y = -6
  norm_num

/-- Primer 1, korak 3: 2(x − 1)² − 8 = 0 ⇔ (x − 1)² = 4 ⇔ x − 1 = ±2 ⇔ x = −1 ali x = 3.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-nicle
besedilo: »Ničle: $2(x - 1)^2 - 8 = 0$, $(x - 1)^2 = 4$, $x - 1 = \pm 2$. Dobimo $x_1 = -1$ in $x_2 = 3$.« -/
theorem primer1_nicle (x : ℝ) : 2 * (x - 1) ^ 2 - 8 = 0 ↔ x = -1 ∨ x = 3 := by
  calc 2 * (x - 1) ^ 2 - 8 = 0 ↔ (x - 1) ^ 2 = 4 := by constructor <;> intro h <;> linarith
    _ ↔ (x - 1) ^ 2 = 2 ^ 2 := by norm_num
    _ ↔ x = 1 + 2 ∨ x = 1 - 2 := kvadrat_iff x 1 2
    _ ↔ x = -1 ∨ x = 3 := by norm_num [or_comm]

/-- Primer 1, korak 4: f(3) = 2·4 − 8 = 0, f(−1) = 2·4 − 8 = 0; ničli sta simetrični glede na x = 1.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-preverjanje
besedilo: »Preverjanje: $f(3) = 2 \cdot 4 - 8 = 0$ in $f(-1) = 2 \cdot 4 - 8 = 0$. Ničli sta simetrični glede na os $x = 1$.« -/
theorem primer1_preverjanje : 2 * ((3 : ℝ) - 1) ^ 2 - 8 = 2 * 4 - 8 ∧ (2 : ℝ) * 4 - 8 = 0 ∧
    2 * ((-1 : ℝ) - 1) ^ 2 - 8 = 2 * 4 - 8 ∧ ((-1 : ℝ) + 3) / 2 = 1 := by norm_num

/-- Primer 1, korak 5 in Razlaga 7: Z_f = [−8, ∞); graf pada do x = 1, nato narašča.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-zaloga
besedilo: »Na risbi Primera 1 to vidiš: graf pada do $x = 1$, nato narašča, najmanjša vrednost je $-8$.« -/
theorem primer1_zaloga : range (fun x : ℝ => 2 * (x - 1) ^ 2 - 8) = Ici (-8) ∧ StrictAntiOn (fun x : ℝ => 2 * (x - 1) ^ 2 - 8) (Iic 1) ∧
    StrictMonoOn (fun x : ℝ => 2 * (x - 1) ^ 2 - 8) (Ici 1) := by
  have e : (fun x : ℝ => 2 * (x - 1) ^ 2 - 8) = fun x => 2 * (x - 1) ^ 2 + -8 := by funext x; ring
  rw [e]
  exact ⟨(zaloga 2 1 (-8)).1 (by norm_num), monotonost_poz 2 1 (-8) (by norm_num)⟩

/-- Primer 1, korak 5: q = −8 je najmanjša vrednost, zaloga vrednosti je [−8, ∞).
trditev: MAT-SS-2/kvadratna-funkcija#primer1-k5
besedilo: »Zaloga vrednosti: najmanjša vrednost je $q = -8$, zato $Z_f = [-8, \infty)$.« -/
theorem primer1_k5 : IsLeast (range fun x : ℝ => 2 * (x - 1) ^ 2 - 8) (-8) ∧ range (fun x : ℝ => 2 * (x - 1) ^ 2 - 8) = Ici (-8) := by
  rw [primer1_zaloga.1]; exact ⟨isLeast_Ici, rfl⟩

/-- Primer 1, korak 6: (2, −6) je zrcalna točka točke (0, −6) glede na os x = 1; vseh pet točk leži na grafu.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-k6
besedilo: »Za graf dodamo še zrcalno točko presečišča glede na os $x = 1$, točko $(2, -6)$, in skozi vseh pet točk narišemo parabolo.« -/
theorem primer1_k6 : ((0 : ℝ) + 2) / 2 = 1 ∧
    ({(1, -8), (0, -6), (2, -6), (-1, 0), (3, 0)} : Set (ℝ × ℝ)) ⊆ {P : ℝ × ℝ | P.2 = 2 * (P.1 - 1) ^ 2 - 8} := by
  refine ⟨by norm_num, ?_⟩
  rintro P (rfl | rfl | rfl | rfl | rfl) <;> show _ = _ <;> norm_num

/-- Primer 1, odgovor.
trditev: MAT-SS-2/kvadratna-funkcija#primer1-odgovor
besedilo: »Odgovor: teme $T(1, -8)$, odprta navzgor, presečišče $(0, -6)$, ničli $-1$ in $3$, $Z_f = [-8, \infty)$.« -/
theorem primer1_odgovor : JeTeme (fun x => 2 * (x - 1) ^ 2 - 8) 1 (-8) ∧ (0 : ℝ) < 2 ∧ 2 * ((0 : ℝ) - 1) ^ 2 - 8 = -6 ∧
    (∀ x : ℝ, 2 * (x - 1) ^ 2 - 8 = 0 ↔ x = -1 ∨ x = 3) ∧ range (fun x : ℝ => 2 * (x - 1) ^ 2 - 8) = Ici (-8) :=
  ⟨primer1_k1.1, two_pos, by norm_num, primer1_nicle, primer1_zaloga.1⟩

/-- Primer 2, obrazec: h(x) = ax² + bx + c je pri p = −b/(2a) in q = h(p) enako a(x − p)² + q.
trditev: MAT-SS-2/kvadratna-funkcija#primer2-obrazec
besedilo: »$p = -\dfrac{b}{2a}$, $q = h(p)$, $h(x) = a(x - p)^2 + q$« -/
theorem primer2_obrazec (a b c p q : ℝ) (ha : a ≠ 0) (hp : p = -b / (2 * a)) (hq : q = a * p ^ 2 + b * p + c) (x : ℝ) :
    a * x ^ 2 + b * x + c = a * (x - p) ^ 2 + q := by rw [hq, hp]; exact temenska_iz a b c x ha
/-- Predpostavke trditve `primer2_obrazec` se dajo izpolniti (met na koš). -/
example := primer2_obrazec (-0.25) 1.2 2.25 2.4 3.69 (by norm_num) (by norm_num) (by norm_num) 1

/-- Primer 2, korak 1: prva koordinata temena (za vsako teme (p, q) grafa h).
trditev: MAT-SS-2/kvadratna-funkcija#primer2-k1
besedilo: »Prva koordinata temena: $p = -\dfrac{1{,}2}{2 \cdot (-0{,}25)} = 2{,}4$.« -/
theorem primer2_k1 (p q : ℝ) (h : JeTeme (fun x => -0.25 * x ^ 2 + 1.2 * x + 2.25) p q) :
    p = -1.2 / (2 * (-0.25)) ∧ -(1.2 : ℝ) / (2 * (-0.25)) = 2.4 :=
  ⟨((teme_iff (-0.25) 1.2 2.25 p q (by norm_num)).1 h).1, by norm_num⟩
/-- Predpostavka trditve `primer2_k1` se da izpolniti (T(2,4; 3,69)). -/
example := primer2_k1 2.4 3.69 ((teme_iff (-0.25) 1.2 2.25 2.4 3.69 (by norm_num)).2 ⟨by norm_num, by norm_num⟩)

/-- Primer 2, koraka 1–2: p = −1,2/(2·(−0,25)) = 2,4; q = h(2,4) = −0,25·2,4² + 1,2·2,4 + 2,25 = 3,69;
ker je a < 0, je to največja vrednost, dosežena le pri x = 2,4.
trditev: MAT-SS-2/kvadratna-funkcija#primer2-teme
besedilo: »Prva koordinata temena: $p = -\dfrac{1{,}2}{2 \cdot (-0{,}25)} = 2{,}4$. 2. Druga koordinata: $q = h(2{,}4) = -0{,}25 \cdot 2{,}4^2 + 1{,}2 \cdot 2{,}4 + 2{,}25 = 3{,}69$. Ker je $a < 0$, je teme najvišja točka.« -/
theorem primer2_teme : -(1.2 : ℝ) / (2 * (-0.25)) = 2.4 ∧ -0.25 * (2.4 : ℝ) ^ 2 + 1.2 * 2.4 + 2.25 = 3.69 ∧
    (∀ x : ℝ, -0.25 * x ^ 2 + 1.2 * x + 2.25 ≤ 3.69) ∧ ∀ x : ℝ, -0.25 * x ^ 2 + 1.2 * x + 2.25 = 3.69 ↔ x = 2.4 := by
  refine ⟨by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x - 2.4)], fun x => ?_⟩
  rw [show -0.25 * x ^ 2 + 1.2 * x + 2.25 = -0.25 * (x - 2.4) ^ 2 + 3.69 by ring]
  exact le_v_temenu _ _ _ _ (by norm_num)

/-- Primer 2, korak 2: q = h(2,4) = 3,69 in, ker je a < 0, h(x) < 3,69 za vsak x ≠ 2,4.
trditev: MAT-SS-2/kvadratna-funkcija#primer2-k2
besedilo: »Druga koordinata: $q = h(2{,}4) = -0{,}25 \cdot 2{,}4^2 + 1{,}2 \cdot 2{,}4 + 2{,}25 = 3{,}69$. Ker je $a < 0$, je teme najvišja točka.« -/
theorem primer2_k2 : -0.25 * (2.4 : ℝ) ^ 2 + 1.2 * 2.4 + 2.25 = 3.69 ∧ (-0.25 : ℝ) < 0 ∧
    ∀ x : ℝ, x ≠ 2.4 → -0.25 * x ^ 2 + 1.2 * x + 2.25 < 3.69 := by
  exact ⟨by norm_num, by norm_num, fun x hx => lt_of_le_of_ne (primer2_teme.2.2.1 x) (mt (primer2_teme.2.2.2 x).1 hx)⟩
/-- Predpostavka trditve `primer2_k2` se da izpolniti (x = 0). -/
example := primer2_k2.2.2 0 (by norm_num)

/-- Primer 2, korak 3: h(x) = −0,25(x − 2,4)² + 3,69; h(0) = −0,25·5,76 + 3,69 = 2,25.
trditev: MAT-SS-2/kvadratna-funkcija#primer2-temenska
besedilo: »Temenska oblika: $h(x) = -0{,}25(x - 2{,}4)^2 + 3{,}69$. Kontrola s prostim členom: $h(0) = -0{,}25 \cdot 5{,}76 + 3{,}69 = 2{,}25$, višina izmeta.« -/
theorem primer2_temenska (x : ℝ) : -0.25 * x ^ 2 + 1.2 * x + 2.25 = -0.25 * (x - 2.4) ^ 2 + 3.69 ∧
    -0.25 * ((0 : ℝ) - 2.4) ^ 2 + 3.69 = -0.25 * 5.76 + 3.69 ∧ -0.25 * (5.76 : ℝ) + 3.69 = 2.25 := by
  refine ⟨by ring, by norm_num, by norm_num⟩

/-- Primer 2, korak 4: −0,25(x − 2,4)² + 3,69 = 3,05 ⇔ (x − 2,4)² = 2,56 ⇔ x − 2,4 = ±1,6 ⇔ x = 0,8
ali x = 4; obe sta simetrični glede na x = 2,4.
trditev: MAT-SS-2/kvadratna-funkcija#primer2-obroc
besedilo: »Višina obroča: enačba $-0{,}25(x - 2{,}4)^2 + 3{,}69 = 3{,}05$ da $(x - 2{,}4)^2 = 2{,}56$, torej $x - 2{,}4 = \pm 1{,}6$. Rešitvi sta $x = 0{,}8$ in $x = 4$, simetrični glede na os $x = 2{,}4$.« -/
theorem primer2_obroc (x : ℝ) : (-0.25 * (x - 2.4) ^ 2 + 3.69 = 3.05 ↔ x = 0.8 ∨ x = 4) ∧ ((0.8 : ℝ) + 4) / 2 = 2.4 := by
  refine ⟨?_, by norm_num⟩
  calc -0.25 * (x - 2.4) ^ 2 + 3.69 = 3.05 ↔ (x - 2.4) ^ 2 = 2.56 := by
        constructor <;> intro h <;> linarith
    _ ↔ (x - 2.4) ^ 2 = 1.6 ^ 2 := by norm_num
    _ ↔ x = 2.4 + 1.6 ∨ x = 2.4 - 1.6 := kvadrat_iff x 2.4 1.6
    _ ↔ x = 0.8 ∨ x = 4 := by norm_num [or_comm]

/-- Primer 2, korak 5: h narašča na [0; 2,4] in pada na [2,4; ∞); od temena do obroča se žoga spusti za
3,69 − 3,05 = 0,64 m. Razlaga 5: ax² + bx je 0 pri 0 in −b/a = 4,8, sredina 2,4.
trditev: MAT-SS-2/kvadratna-funkcija#primer2-narascanje
besedilo: »Pri $x = 0{,}8$ se žoga še dviga (funkcija narašča na $[0; 2{,}4]$), pri $x = 4$ pa pada: od temena se spusti za $3{,}69 - 3{,}05 = 0{,}64\,\text{m}$ in pade v koš od zgoraj.« -/
theorem primer2_narascanje : StrictMonoOn (fun x : ℝ => -0.25 * x ^ 2 + 1.2 * x + 2.25) (Icc 0 2.4) ∧
      StrictAntiOn (fun x : ℝ => -0.25 * x ^ 2 + 1.2 * x + 2.25) (Ici 2.4) ∧
      (3.69 : ℝ) - 3.05 = 0.64 ∧ -(1.2 : ℝ) / (-0.25) = 4.8 ∧ ((0 : ℝ) + 4.8) / 2 = 2.4 := by
  have e : (fun x : ℝ => -0.25 * x ^ 2 + 1.2 * x + 2.25) = fun x => -0.25 * (x - 2.4) ^ 2 + 3.69 := by
    funext x; ring
  obtain ⟨h1, h2⟩ := monotonost_neg (-0.25) 2.4 3.69 (by norm_num)
  rw [e]
  exact ⟨h1.mono (fun x hx => hx.2), h2, by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, korak 1: iz f(12) = f(16) sledi p = (12 + 16)/2 = 14.
trditev: MAT-SS-2/kvadratna-funkcija#primer3-k1
besedilo: »Ker je $f(12) = f(16)$, je simetrijska os na sredini: $p = \dfrac{12 + 16}{2} = 14$.« -/
theorem primer3_k1 (a p q : ℝ) (ha : a ≠ 0) (h : a * (12 - p) ^ 2 + q = a * (16 - p) ^ 2 + q) :
    p = (12 + 16) / 2 ∧ ((12 : ℝ) + 16) / 2 = 14 :=
  ⟨os_na_sredini a p q 12 16 ha (by norm_num) h, by norm_num⟩
/-- Predpostavki trditve `primer3_k1` se dasta izpolniti (a = −0,25, p = 14, q = 20). -/
example := primer3_k1 (-0.25) 14 20 (by norm_num) (by norm_num)

/-- Primer 3, korak 2: pri p = 14 pogoja f(12) = 19 in f(8) = 11 pomenita 4a + q = 19 in 36a + q = 11.
trditev: MAT-SS-2/kvadratna-funkcija#primer3-k2
besedilo: »Torej $f(t) = a(t - 14)^2 + q$. Točka $(12, 19)$ da enačbo $4a + q = 19$, točka $(8, 11)$ pa enačbo $36a + q = 11$.« -/
theorem primer3_k2 (a q : ℝ) : (a * (12 - 14) ^ 2 + q = 19 ↔ 4 * a + q = 19) ∧ (a * (8 - 14) ^ 2 + q = 11 ↔ 36 * a + q = 11) := by
  constructor <;> ring_nf

/-- Primer 3, korak 3: sistem 4a + q = 19, 36a + q = 11 ima edino rešitev a = −0,25, q = 20; razlika enačb je −32a = 8.
trditev: MAT-SS-2/kvadratna-funkcija#primer3-k3
besedilo: »Drugo enačbo odštejemo od prve: $-32a = 8$, zato $a = -0{,}25$. Nato $q = 19 - 4 \cdot (-0{,}25) = 20$.« -/
theorem primer3_k3 (a q : ℝ) : (4 * a + q = 19 ∧ 36 * a + q = 11 → -32 * a = 8) ∧
    (4 * a + q = 19 ∧ 36 * a + q = 11 ↔ a = -0.25 ∧ q = 19 - 4 * (-0.25)) ∧ (19 : ℝ) - 4 * (-0.25) = 20 := by
  refine ⟨fun h => by linarith [h.1, h.2], ⟨fun h => ⟨by linarith [h.1, h.2], by linarith [h.1, h.2]⟩, ?_⟩, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num
/-- Predpostavka trditve `primer3_k3` se da izpolniti (a = −0,25, q = 20). -/
example := (primer3_k3 (-0.25) 20).1 ⟨by norm_num, by norm_num⟩

/-- Primer 3, korak 1 in formula: če model a(t − p)² + q (a ≠ 0) da f(12) = f(16) = 19 in f(8) = 11, je
p = (12 + 16)/2 = 14, a = −0,25 in q = 20 (model je enolično določen).
trditev: MAT-SS-2/kvadratna-funkcija#primer3-enolicnost
besedilo: »Model je $f(t) = -0{,}25(t - 14)^2 + 20$. Kontrola s četrto meritvijo: $f(20) = -0{,}25 \cdot 36 + 20 = 11$.« -/
theorem primer3_enolicnost (a p q : ℝ) (ha : a ≠ 0) (h12 : a * (12 - p) ^ 2 + q = 19)
    (h16 : a * (16 - p) ^ 2 + q = 19) (h8 : a * (8 - p) ^ 2 + q = 11) : p = 14 ∧ a = -0.25 ∧ q = 20 := by
  have hp : p = (12 + 16) / 2 := os_na_sredini a p q 12 16 ha (by norm_num) (h12.trans h16.symm)
  have hp' : p = 14 := by rw [hp]; norm_num
  subst hp'
  have e1 : 4 * a + q = 19 := by linarith
  have e2 : 36 * a + q = 11 := by linarith
  have e3 : -32 * a = 8 := by linarith
  have ha' : a = -0.25 := by linarith
  refine ⟨rfl, ha', ?_⟩
  calc q = 19 - 4 * a := by linarith
    _ = 19 - 4 * (-0.25) := by rw [ha']
    _ = 20 := by norm_num
/-- Predpostavke `primer3_enolicnost` se dajo izpolniti (a = −0,25, p = 14, q = 20). -/
example := primer3_enolicnost (-0.25) 14 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, koraki 2–4: 4a + q = 19 in 36a + q = 11 ⇒ −32a = 8, a = −0,25, q = 19 − 4·(−0,25) = 20; f(20) = −0,25·36 + 20 = 11.
trditev: MAT-SS-2/kvadratna-funkcija#primer3-racun
besedilo: »Točka $(12, 19)$ da enačbo $4a + q = 19$, točka $(8, 11)$ pa enačbo $36a + q = 11$. 3. Drugo enačbo odštejemo od prve: $-32a = 8$, zato $a = -0{,}25$. Nato $q = 19 - 4 \cdot (-0{,}25) = 20$. 4. Model je $f(t) = -0{,}25(t - 14)^2 + 20$. Kontrola s četrto meritvijo: $f(20) = -0{,}25 \cdot 36 + 20 = 11$.« -/
theorem primer3_racun : (-0.25 : ℝ) * (12 - 14) ^ 2 = 4 * -0.25 ∧ (-0.25 : ℝ) * (8 - 14) ^ 2 = 36 * -0.25 ∧
    (4 : ℝ) * -0.25 - 36 * -0.25 = 8 ∧ -(32 : ℝ) * -0.25 = 8 ∧ (19 : ℝ) - 4 * (-0.25) = 20 ∧
    (-0.25 * ((20 : ℝ) - 14) ^ 2 + 20 = -0.25 * 36 + 20 ∧ -0.25 * (36 : ℝ) + 20 = 11) := by norm_num

/-- Primer 3, korak 5: −0,25(t − 14)² + 20 = 16 ⇔ (t − 14)² = 16 ⇔ t − 14 = ±4 ⇔ t = 10 ali t = 18.
trditev: MAT-SS-2/kvadratna-funkcija#primer3-16
besedilo: »Temperatura $16\,^\circ\text{C}$: $-0{,}25(t - 14)^2 + 20 = 16$, torej $(t - 14)^2 = 16$ in $t - 14 = \pm 4$. Dobimo $t = 10$ in $t = 18$.« -/
theorem primer3_16 (t : ℝ) : -0.25 * (t - 14) ^ 2 + 20 = 16 ↔ t = 10 ∨ t = 18 := by
  calc -0.25 * (t - 14) ^ 2 + 20 = 16 ↔ (t - 14) ^ 2 = 16 := by constructor <;> intro h <;> linarith
    _ ↔ (t - 14) ^ 2 = 4 ^ 2 := by norm_num
    _ ↔ t = 14 + 4 ∨ t = 14 - 4 := kvadrat_iff t 14 4
    _ ↔ t = 10 ∨ t = 18 := by norm_num [or_comm]

/-- Primer 3, koraka 6–7: največja temperatura po modelu je 20 °C ob 14.00 (višja od 19 °C, Jaka nima
prav); 20 °C je dosežena le ob 14.00; f(0) = −0,25·196 + 20 = −29. Razlaga 5: os je ob 14.00, (12 + 16)/2 = 14.
trditev: MAT-SS-2/kvadratna-funkcija#primer3-vrh
besedilo: »Odgovor: po modelu je bilo najtopleje ob 14.00, $20\,^\circ\text{C}$, zato Jaka nima prav; $16\,^\circ\text{C}$ je bilo ob 10.00 in ob 18.00. 7. Meja modela: velja le med 8.00 in 20.00. Za polnoč bi dal $f(0) = -0{,}25 \cdot 196 + 20 = -29$, torej nesmiselnih $-29\,^\circ\text{C}$.« -/
theorem primer3_vrh : (∀ t : ℝ, -0.25 * (t - 14) ^ 2 + 20 ≤ 20) ∧ -0.25 * ((14 : ℝ) - 14) ^ 2 + 20 = 20 ∧
    (∀ t : ℝ, -0.25 * (t - 14) ^ 2 + 20 = 20 ↔ t = 14) ∧
    (19 : ℝ) < 20 ∧ (-0.25 * ((0 : ℝ) - 14) ^ 2 + 20 = -0.25 * 196 + 20 ∧ -0.25 * (196 : ℝ) + 20 = -29) ∧ ((12 : ℝ) + 16) / 2 = 14 := by
  refine ⟨fun t => by nlinarith [sq_nonneg (t - 14)], by norm_num,
    fun t => le_v_temenu _ _ _ _ (by norm_num), by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, meja modela: za polnoč (t = 0) bi model dal −29.
trditev: MAT-SS-2/kvadratna-funkcija#primer3-polnoc
besedilo: »Za polnoč bi dal $f(0) = -0{,}25 \cdot 196 + 20 = -29$, torej nesmiselnih $-29\,^\circ\text{C}$« -/
theorem primer3_polnoc : -0.25 * ((0 : ℝ) - 14) ^ 2 + 20 = -0.25 * 196 + 20 ∧ -0.25 * (196 : ℝ) + 20 = -29 := by norm_num

/-- Primer 4, korak 1: a(x − 3)² − 2 ima za vsak a ≠ 0 teme T(3, −2).
trditev: MAT-SS-2/kvadratna-funkcija#primer4-k1
besedilo: »Vstavimo teme: $f(x) = a(x - 3)^2 - 2$.« -/
theorem primer4_k1 (a : ℝ) (ha : a ≠ 0) : JeTeme (fun x => a * (x - 3) ^ 2 - 2) 3 (-2) :=
  teme_iz _ a 3 (-2) ha fun x => by ring
/-- Predpostavka trditve `primer4_k1` se da izpolniti (a = 2). -/
example := primer4_k1 2 two_ne_zero

/-- Primer 4, koraka 1–2: f(x) = a(x − 3)² − 2 in f(1) = 6: 6 = a(1 − 3)² − 2 = 4a − 2 ⇔ a = 2 (enolično).
trditev: MAT-SS-2/kvadratna-funkcija#primer4-a
besedilo: »Vstavimo točko $A$: $6 = a(1 - 3)^2 - 2 = 4a - 2$, zato $4a = 8$ in $a = 2$.« -/
theorem primer4_a (a : ℝ) : (a * (1 - 3) ^ 2 - 2 = 4 * a - 2) ∧ (6 = a * (1 - 3) ^ 2 - 2 ↔ a = 2) := by
  refine ⟨by ring, by constructor <;> intro h <;> linarith⟩

/-- Primer 4, korak 3: f(x) = 2(x − 3)² − 2 ima teme T(3, −2) in gre skozi A(1, 6).
trditev: MAT-SS-2/kvadratna-funkcija#primer4-k3
besedilo: »Temenska oblika: $f(x) = 2(x - 3)^2 - 2$.« -/
theorem primer4_k3 : JeTeme (fun x => 2 * (x - 3) ^ 2 - 2) 3 (-2) ∧ 2 * ((1 : ℝ) - 3) ^ 2 - 2 = 6 :=
  ⟨primer4_k1 2 two_ne_zero, by norm_num⟩

/-- Primer 4, koraka 3–4: 2(x − 3)² − 2 = 2(x² − 6x + 9) − 2 = 2x² − 12x + 18 − 2 = 2x² − 12x + 16.
trditev: MAT-SS-2/kvadratna-funkcija#primer4-splosna
besedilo: »$2(x^2 - 6x + 9) - 2 = 2x^2 - 12x + 18 - 2 = 2x^2 - 12x + 16$« -/
theorem primer4_splosna (x : ℝ) : 2 * (x - 3) ^ 2 - 2 = 2 * (x ^ 2 - 6 * x + 9) - 2 ∧
    2 * (x ^ 2 - 6 * x + 9) - 2 = 2 * x ^ 2 - 12 * x + 18 - 2 ∧
    2 * x ^ 2 - 12 * x + 18 - 2 = 2 * x ^ 2 - 12 * x + 16 := ⟨by ring, by ring, by ring⟩

/-- Primer 4, premisli: 2(x − 3)² − 2 = 0 ⇔ (x − 3)² = 1 ⇔ x = 2 ali x = 4; ničelna oblika 2(x − 2)(x − 4), kontrola f(1) = 2·(−1)·(−3) = 6.
trditev: MAT-SS-2/kvadratna-funkcija#primer4-nicle
besedilo: »Iz $2(x - 3)^2 = 2$ sledi $(x - 3)^2 = 1$ in $x - 3 = \pm 1$, torej $x_1 = 2$ in $x_2 = 4$. Ničelna oblika je $f(x) = 2(x - 2)(x - 4)$. Kontrola: $f(1) = 2 \cdot (-1) \cdot (-3) = 6$.« -/
theorem primer4_nicle (x : ℝ) : (2 * (x - 3) ^ 2 - 2 = 0 ↔ x = 2 ∨ x = 4) ∧
    2 * (x - 3) ^ 2 - 2 = 2 * (x - 2) * (x - 4) ∧ 2 * ((1 : ℝ) - 2) * (1 - 4) = 2 * (-1) * (-3) ∧ (2 : ℝ) * (-1) * (-3) = 6 := by
  refine ⟨?_, by ring, by norm_num, by norm_num⟩
  calc 2 * (x - 3) ^ 2 - 2 = 0 ↔ (x - 3) ^ 2 = 1 ^ 2 := by constructor <;> intro h <;> linarith
    _ ↔ x = 3 + 1 ∨ x = 3 - 1 := kvadrat_iff x 3 1
    _ ↔ x = 2 ∨ x = 4 := by norm_num [or_comm]

/-! ## Pogoste napake -/

/-- Pogoste napake 1: (x + 3)² − 1 ima teme T(−3, −1) (x + 3 = x − (−3)), ne (3, −1).
trditev: MAT-SS-2/kvadratna-funkcija#napaka-teme
besedilo: »Napačen predznak v temenu.** Pri $f(x) = (x + 3)^2 - 1$ teme ni $(3, -1)$. Razlog: v temenski obliki je $x - p$, zato $x + 3 = x - (-3)$ in $p = -3$. Pravilno: $T(-3, -1)$. Kontrola: pri $x = p$ je oklepaj enak $0$.« -/
theorem napaka_teme : (∀ x : ℝ, (x + 3) ^ 2 - 1 = (x - -3) ^ 2 + -1) ∧ (∀ x : ℝ, -1 ≤ (x + 3) ^ 2 - 1) ∧
    ((-3 : ℝ) + 3) ^ 2 - 1 = -1 ∧ ((3 : ℝ) + 3) ^ 2 - 1 ≠ -1 := by
  refine ⟨fun x => by ring, fun x => by nlinarith [sq_nonneg (x + 3)], by norm_num, by norm_num⟩

/-- Pogoste napake 2: pri metu c = h(0) = 2,25, q = 3,69; pri b = 0 je c = q (teme pri p = 0).
trditev: MAT-SS-2/kvadratna-funkcija#napaka-c-q
besedilo: »Pri metu na koš iz Primera 2 je $c = 2{,}25$ višina, s katere žoga odleti, najvišja točka pa je $q = 3{,}69$. Razlog za zmedo: pri $b = 0$ sta enaka.« -/
theorem napaka_c_q (a c : ℝ) : -0.25 * (0 : ℝ) ^ 2 + 1.2 * 0 + 2.25 = 2.25 ∧ (2.25 : ℝ) ≠ 3.69 ∧
    -(0 : ℝ) / (2 * a) = 0 ∧ a * 0 ^ 2 + 0 * 0 + c = c := by
  refine ⟨by norm_num, by norm_num, by simp, by ring⟩

/-- Pogoste napake 3: (x − 1)² = 4 ⇔ x − 1 = ±2 ⇔ x = 3 ali x = −1.
trditev: MAT-SS-2/kvadratna-funkcija#napaka-pm
besedilo: »Pozabljen $\pm$ pri korenjenju.** Iz $(x - 1)^2 = 4$ nekateri dobijo le $x = 3$. Razlog: enačba $(x - 1)^2 = 4$ ima dve rešitvi za oklepaj: $2$ in $-2$. Pravilno: $x - 1 = \pm 2$, torej $x = 3$ ali $x = -1$.« -/
theorem napaka_pm (x : ℝ) : (x - 1) ^ 2 = 4 ↔ x = 3 ∨ x = -1 := by
  calc (x - 1) ^ 2 = 4 ↔ (x - 1) ^ 2 = 2 ^ 2 := by norm_num
    _ ↔ x = 1 + 2 ∨ x = 1 - 2 := kvadrat_iff x 1 2
    _ ↔ x = 3 ∨ x = -1 := by norm_num

/-- Pogoste napake 4: pri 2x² − 12x + 16 je p = −(−12)/4 = 3, ne −3.
trditev: MAT-SS-2/kvadratna-funkcija#napaka-p
besedilo: »Napaka pri $p = -\dfrac{b}{2a}$.** Pri $f(x) = 2x^2 - 12x + 16$ je $b = -12$, zato $p = -\dfrac{-12}{4} = 3$, ne $-3$.« -/
theorem napaka_p : -(-12 : ℝ) / (2 * 2) = 3 ∧ -(-12 : ℝ) / (2 * 2) ≠ -3 := by norm_num

/-- Pogoste napake 5: pri −x² + 4x + 5 je f(−1) = −(−1)² − 4 + 5 = −1 − 4 + 5 = 0, ne 1 − 4 + 5 = 2.
trditev: MAT-SS-2/kvadratna-funkcija#napaka-minus
besedilo: »$-x^2$ in $(-x)^2$.** Pri $f(x) = -x^2 + 4x + 5$ je $f(-1) = -(-1)^2 - 4 + 5 = -1 - 4 + 5 = 0$, ne $1 - 4 + 5 = 2$.« -/
theorem napaka_minus : -(-1 : ℝ) ^ 2 + 4 * (-1) + 5 = -1 - 4 + 5 ∧ (-1 : ℝ) - 4 + 5 = 0 ∧
    (1 : ℝ) - 4 + 5 = 2 ∧ -(-1 : ℝ) ^ 2 + 4 * (-1) + 5 ≠ 2 := by norm_num

/-! ## Povzetek in ponovitev -/

/-- Povzetek: os grafa a(x − p)² + q je x = p (enaki vrednosti v p + d in p − d), teme je T(p, q).
trditev: MAT-SS-2/kvadratna-funkcija#povzetek-os
besedilo: »**Temenska oblika** (teme $T(p, q)$, simetrijska os $x = p$):« -/
theorem povzetek_os (a p q : ℝ) (ha : a ≠ 0) : JeTeme (fun x => a * (x - p) ^ 2 + q) p q ∧
    ∀ d, a * (p + d - p) ^ 2 + q = a * (p - d - p) ^ 2 + q := ⟨temenska_teme a p q ha, fun d => by ring⟩
/-- Predpostavka trditve `povzetek_os` se da izpolniti. -/
example := povzetek_os 2 1 (-8) two_ne_zero

/-- Povzetek: vsaka kvadratna funkcija ima natanko eno temensko obliko (z istim a).
trditev: MAT-SS-2/kvadratna-funkcija#povzetek-temenska
besedilo: »$$f(x) = a(x - p)^2 + q$$« -/
theorem povzetek_temenska (a b c : ℝ) (ha : a ≠ 0) : ∃! T : ℝ × ℝ, ∀ x, a * x ^ 2 + b * x + c = a * (x - T.1) ^ 2 + T.2 := by
  refine ⟨(-b / (2 * a), _), fun x => temenska_iz a b c x ha, fun T h => ?_⟩
  have h' := (teme_iff a b c T.1 T.2 ha).1 (teme_iz _ a T.1 T.2 ha h)
  exact Prod.ext h'.1 (by rw [h'.2, h'.1])
/-- Predpostavka trditve `povzetek_temenska` se da izpolniti. -/
example := povzetek_temenska 1 (-6) 5 one_ne_zero

/-- Povzetek, tabela: levo od temena (x < p) funkcija pri a > 0 pada, pri a < 0 narašča.
trditev: MAT-SS-2/kvadratna-funkcija#tabela-levo
besedilo: »| $x < p$ | pada | narašča |« -/
theorem tabela_levo (a p q : ℝ) : (0 < a → StrictAntiOn (fun x => a * (x - p) ^ 2 + q) (Iio p)) ∧
    (a < 0 → StrictMonoOn (fun x => a * (x - p) ^ 2 + q) (Iio p)) :=
  ⟨fun h => (monotonost_poz a p q h).1.mono Iio_subset_Iic_self, fun h => (monotonost_neg a p q h).1.mono Iio_subset_Iic_self⟩
/-- Predpostavki trditve `tabela_levo` se dasta izpolniti. -/
example := And.intro ((tabela_levo 2 1 (-8)).1 two_pos) ((tabela_levo (-1) 0 4).2 (by norm_num))

/-- Povzetek, tabela: desno od temena (x > p) funkcija pri a > 0 narašča, pri a < 0 pada.
trditev: MAT-SS-2/kvadratna-funkcija#tabela-desno
besedilo: »| $x > p$ | narašča | pada |« -/
theorem tabela_desno (a p q : ℝ) : (0 < a → StrictMonoOn (fun x => a * (x - p) ^ 2 + q) (Ioi p)) ∧
    (a < 0 → StrictAntiOn (fun x => a * (x - p) ^ 2 + q) (Ioi p)) :=
  ⟨fun h => (monotonost_poz a p q h).2.mono Ioi_subset_Ici_self, fun h => (monotonost_neg a p q h).2.mono Ioi_subset_Ici_self⟩
/-- Predpostavki trditve `tabela_desno` se dasta izpolniti. -/
example := And.intro ((tabela_desno 2 1 (-8)).1 two_pos) ((tabela_desno (-1) 0 4).2 (by norm_num))

/-- Povzetek: teme funkcije v splošni obliki.
trditev: MAT-SS-2/kvadratna-funkcija#povzetek-teme
besedilo: »$$p = -\frac{b}{2a}, \quad q = f(p)$$« -/
theorem povzetek_teme (a b c : ℝ) (ha : a ≠ 0) :
    JeTeme (fun x => a * x ^ 2 + b * x + c) (-b / (2 * a)) (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) :=
  (teme_iff a b c _ _ ha).2 ⟨rfl, rfl⟩
/-- Predpostavka trditve `povzetek_teme` se da izpolniti. -/
example := povzetek_teme 1 (-6) 5 one_ne_zero

/-- Povzetek: q = 0 natanko tedaj, ko je ničla ena sama (a ≠ 0).
trditev: MAT-SS-2/kvadratna-funkcija#povzetek-ena-nicla
besedilo: »$q = 0$: **ena** ničla.« -/
theorem povzetek_ena_nicla (a p q : ℝ) (ha : a ≠ 0) : q = 0 ↔ {x : ℝ | a * (x - p) ^ 2 + q = 0}.ncard = 1 := by
  refine ⟨fun h => by rw [((stevilo_nicel_moc a p q ha).2.1 h).1, ncard_singleton], fun h => ?_⟩
  by_contra hq
  rcases lt_or_gt_of_ne (mul_ne_zero ha hq) with g | g
  · rw [(stevilo_nicel_moc a p q ha).1 g] at h; omega
  · rw [(stevilo_nicel_moc a p q ha).2.2 g, ncard_empty] at h; omega
/-- Predpostavka trditve `povzetek_ena_nicla` se da izpolniti. -/
example := povzetek_ena_nicla 1 1 0 one_ne_zero

/-- Povzetek: teme funkcije z ničlama x₁, x₂ (tudi x₁ = x₂) ima prvo koordinato p = (x₁ + x₂)/2.
trditev: MAT-SS-2/kvadratna-funkcija#povzetek-sredina
besedilo: »$$p = \frac{x_1 + x_2}{2}$$« -/
theorem povzetek_sredina (a x₁ x₂ p q : ℝ) (ha : a ≠ 0) (h : JeTeme (fun x => a * (x - x₁) * (x - x₂)) p q) : p = (x₁ + x₂) / 2 := by
  have h' : JeTeme (fun x => a * x ^ 2 + (-a * (x₁ + x₂)) * x + a * x₁ * x₂) p q := by convert h using 2; ring
  rw [((teme_iff _ _ _ p q ha).1 h').1]; field_simp
/-- Predpostavki trditve `povzetek_sredina` se dasta izpolniti (x² − 2x − 3). -/
example := povzetek_sredina 1 (-1) 3 1 (-4) one_ne_zero (teme_iz _ 1 1 (-4) one_ne_zero (fun x => by ring))

/-- Ponovitev: temenska oblika splošne funkcije s p = −b/(2a) in q = f(p).
trditev: MAT-SS-2/kvadratna-funkcija#ponovitev-teme
besedilo: »$p = -\dfrac{b}{2a}$, $\;q = f(p)$« -/
theorem ponovitev_teme (a b c : ℝ) (ha : a ≠ 0) (x : ℝ) : a * x ^ 2 + b * x + c =
    a * (x - -b / (2 * a)) ^ 2 + (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) := temenska_iz a b c x ha
/-- Predpostavka trditve `ponovitev_teme` se da izpolniti. -/
example := ponovitev_teme 1 (-6) 5 one_ne_zero 2

/-- Ponovitev, Bolj natančno: poljubni različni enako visoki točki (tudi ničli) sta simetrični glede na os: p = (x₁ + x₂)/2.
trditev: MAT-SS-2/kvadratna-funkcija#ponovitev-sredina
besedilo: »$p = \dfrac{x_1 + x_2}{2}$« -/
theorem ponovitev_sredina (a b c x₁ x₂ : ℝ) (ha : a ≠ 0) (hne : x₁ ≠ x₂)
    (h : a * x₁ ^ 2 + b * x₁ + c = a * x₂ ^ 2 + b * x₂ + c) : -b / (2 * a) = (x₁ + x₂) / 2 :=
  os_na_sredini a _ _ x₁ x₂ ha hne (by rw [← temenska_iz a b c x₁ ha, ← temenska_iz a b c x₂ ha, h])
/-- Predpostavke trditve `ponovitev_sredina` se dajo izpolniti (x² − 6x + 5 v 0 in 6). -/
example := ponovitev_sredina 1 (-6) 5 0 6 one_ne_zero (by norm_num) (by norm_num)

/-- Ponovitev, pazi: (x + 3)² je oblike (x − p)² natanko pri p = −3.
trditev: MAT-SS-2/kvadratna-funkcija#pazi-p
besedilo: »V $(x + 3)^2$ je $p = -3$: v temenski obliki stoji $x - p$.« -/
theorem pazi_p (p : ℝ) : (∀ x : ℝ, (x + 3) ^ 2 = (x - p) ^ 2) ↔ p = -3 := by
  refine ⟨fun h => ?_, by rintro rfl x; ring⟩
  have h1 := h p
  rw [sub_self, zero_pow two_ne_zero, pow_eq_zero_iff two_ne_zero] at h1
  linarith

/-- Ponovitev, pazi: f(0) = c, vrednost v temenu f(p) pa je enaka c le pri b = 0.
trditev: MAT-SS-2/kvadratna-funkcija#pazi-c
besedilo: »$c$ je vrednost pri $x = 0$, ne v temenu: $q = f(p)$.« -/
theorem pazi_c (a b c : ℝ) (ha : a ≠ 0) : a * 0 ^ 2 + b * 0 + c = c ∧ (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c = c ↔ b = 0) := by
  refine ⟨by ring, ?_⟩
  rw [← (dopolnjevanje a b c 0 ha).2.2.2, sub_eq_self, div_eq_zero_iff]; simp [ha]
/-- Predpostavka trditve `pazi_c` se da izpolniti. -/
example := pazi_c 1 (-6) 5 one_ne_zero

/-! ## Za maturo -/

/-- Za maturo, naloga 1, korak 1: kvadratna funkcija z ničlama −1 in 5 je a(x + 1)(x − 5).
trditev: MAT-SS-2/kvadratna-funkcija#matura1-k1
besedilo: »Ničli sta $-1$ in $5$, zato je ničelna oblika $f(x) = a(x + 1)(x - 5)$.« -/
theorem matura1_k1 (a b c : ℝ) (h1 : a * (-1) ^ 2 + b * (-1) + c = 0) (h2 : a * 5 ^ 2 + b * 5 + c = 0) (x : ℝ) :
    a * x ^ 2 + b * x + c = a * (x + 1) * (x - 5) := by
  linear_combination (1 - (x + 1) / 6) * h1 + (x + 1) / 6 * h2
/-- Predpostavki trditve `matura1_k1` se dasta izpolniti (−2x² + 8x + 10). -/
example := matura1_k1 (-2) 8 10 (by norm_num) (by norm_num) 1

/-- Za maturo, naloga 1, korak 2.
trditev: MAT-SS-2/kvadratna-funkcija#matura1-k2
besedilo: »Iz $f(0) = 10$ sledi $a \cdot 1 \cdot (-5) = 10$, torej $-5a = 10$ in $a = -2$.« -/
theorem matura1_k2 (a : ℝ) : (a * (0 + 1) * (0 - 5) = 10 ↔ a * 1 * (-5) = 10) ∧ (a * 1 * (-5) = 10 ↔ -5 * a = 10) ∧
    (-5 * a = 10 ↔ a = -2) := by
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Za maturo, naloga 1, korak 3; funkcija ima res ničli −1 in 5 ter f(0) = 10.
trditev: MAT-SS-2/kvadratna-funkcija#matura1-k3
besedilo: »$f(x) = -2(x + 1)(x - 5) = -2(x^2 - 4x - 5) = -2x^2 + 8x + 10$.« -/
theorem matura1_k3 (x : ℝ) : -2 * (x + 1) * (x - 5) = -2 * (x ^ 2 - 4 * x - 5) ∧
    -2 * (x ^ 2 - 4 * x - 5) = -2 * x ^ 2 + 8 * x + 10 ∧ (-2 * x ^ 2 + 8 * x + 10 = 0 ↔ x = -1 ∨ x = 5) ∧
    -2 * (0 : ℝ) ^ 2 + 8 * 0 + 10 = 10 :=
  ⟨by ring, by ring, resitvi_iz (a := -2) (by norm_num) (by ring), by norm_num⟩

/-- Za maturo, naloga 1: ničli −1 in 5 ⇒ f(x) = a(x + 1)(x − 5); a·1·(−5) = 10 ⇔ a = −2;
−2(x + 1)(x − 5) = −2(x² − 4x − 5) = −2x² + 8x + 10.
trditev: MAT-SS-2/kvadratna-funkcija#matura1
besedilo: »Iz $f(0) = 10$ sledi $a \cdot 1 \cdot (-5) = 10$, torej $-5a = 10$ in $a = -2$. 3. $f(x) = -2(x + 1)(x - 5) = -2(x^2 - 4x - 5) = -2x^2 + 8x + 10$.« -/
theorem matura1 (a x : ℝ) : (a * (0 + 1) * (0 - 5) = 10 ↔ a = -2) ∧
    -2 * (x + 1) * (x - 5) = -2 * (x ^ 2 - 4 * x - 5) ∧ -2 * (x ^ 2 - 4 * x - 5) = -2 * x ^ 2 + 8 * x + 10 := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, by ring⟩

/-- Za maturo, naloga 1 (enoličnost): edina kvadratna funkcija z f(−1) = 0, f(5) = 0, f(0) = 10 je −2x² + 8x + 10.
trditev: MAT-SS-2/kvadratna-funkcija#matura1-enolicnost
besedilo: »Odgovor: $f(x) = -2x^2 + 8x + 10$.« -/
theorem matura1_enolicnost (a b c : ℝ) : (a * (-1) ^ 2 + b * (-1) + c = 0 ∧ a * 5 ^ 2 + b * 5 + c = 0 ∧ a * 0 ^ 2 + b * 0 + c = 10) ↔
      (a = -2 ∧ b = 8 ∧ c = 10) := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Za maturo, naloga 2 a), korak 1: teme f(x) = −x² − 2x + 3.
trditev: MAT-SS-2/kvadratna-funkcija#matura2-k1
besedilo: »a) $a = -1$, $b = -2$, zato $p = -\dfrac{-2}{2 \cdot (-1)} = -1$ in $q = f(-1) = -1 + 2 + 3 = 4$. Teme je $T(-1, 4)$.« -/
theorem matura2_k1 : -(-2 : ℝ) / (2 * (-1)) = -1 ∧ -(-1 : ℝ) ^ 2 - 2 * (-1) + 3 = -1 + 2 + 3 ∧ (-1 : ℝ) + 2 + 3 = 4 ∧
    JeTeme (fun x => -x ^ 2 - 2 * x + 3) (-1) 4 :=
  ⟨by norm_num, by norm_num, by norm_num, teme_iz _ (-1) (-1) 4 (by norm_num) fun x => by ring⟩

/-- Za maturo, naloga 2 a), korak 2: temenska oblika.
trditev: MAT-SS-2/kvadratna-funkcija#matura2-k2
besedilo: »a) Temenska oblika: $f(x) = -(x + 1)^2 + 4$.« -/
theorem matura2_k2 (x : ℝ) : -x ^ 2 - 2 * x + 3 = -(x + 1) ^ 2 + 4 := by ring

/-- Za maturo, naloga 2 b), korak 3: ničli.
trditev: MAT-SS-2/kvadratna-funkcija#matura2-k3
besedilo: »b) Iz $-(x + 1)^2 + 4 = 0$ sledi $(x + 1)^2 = 4$ in $x + 1 = \pm 2$, torej $x_1 = -3$ in $x_2 = 1$.« -/
theorem matura2_k3 (x : ℝ) : (-(x + 1) ^ 2 + 4 = 0 ↔ (x + 1) ^ 2 = 4) ∧ ((x + 1) ^ 2 = 4 ↔ x + 1 = 2 ∨ x + 1 = -2) ∧
    (-(x + 1) ^ 2 + 4 = 0 ↔ x = -3 ∨ x = 1) := by
  refine ⟨by constructor <;> intro h <;> linarith, ?_, resitvi_iz (a := -1) (by norm_num) (by ring)⟩
  rw [show (4 : ℝ) = 2 ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]

/-- Za maturo, naloga 2 b), korak 4: f(0) = 3; zrcaljenje čez x = −1 preslika 0 v −2 in f(−2) = 3.
trditev: MAT-SS-2/kvadratna-funkcija#matura2-k4
besedilo: »b) $f(0) = 3$, presečišče z osjo $y$ je $(0, 3)$; zrcalna točka glede na os $x = -1$ je $(-2, 3)$.« -/
theorem matura2_k4 : -(0 : ℝ) ^ 2 - 2 * 0 + 3 = 3 ∧ 2 * (-1 : ℝ) - 0 = -2 ∧ -(-2 : ℝ) ^ 2 - 2 * (-2) + 3 = 3 := by norm_num

/-- Za maturo, naloga 2 b), korak 5: točke ležijo na grafu, a < 0 (teme je najvišja točka), graf je simetričen glede na x = −1.
trditev: MAT-SS-2/kvadratna-funkcija#matura2-k5
besedilo: »b) Graf: parabola, odprta navzdol ($a < 0$), skozi točke $(-3, 0)$, $(-2, 3)$, $T(-1, 4)$, $(0, 3)$ in $(1, 0)$, simetrična glede na premico $x = -1$.« -/
theorem matura2_k5 : ({(-3, 0), (-2, 3), (-1, 4), (0, 3), (1, 0)} : Set (ℝ × ℝ)) ⊆
      {P : ℝ × ℝ | P.2 = -P.1 ^ 2 - 2 * P.1 + 3} ∧ (∀ x : ℝ, x ≠ -1 → -x ^ 2 - 2 * x + 3 < 4) ∧
    ∀ d : ℝ, -(-1 + d) ^ 2 - 2 * (-1 + d) + 3 = -(-1 - d) ^ 2 - 2 * (-1 - d) + 3 := by
  refine ⟨?_, fun x hx => ?_, fun d => by ring⟩
  · rintro P (rfl | rfl | rfl | rfl | rfl) <;> show _ = _ <;> norm_num
  · have : x + 1 ≠ 0 := fun h => hx (by linarith)
    have : 0 < (x + 1) ^ 2 := by positivity
    linarith
/-- Predpostavka trditve `matura2_k5` se da izpolniti (x = 0). -/
example := matura2_k5.2.1 0 (by norm_num)

/-- Za maturo, naloga 2 a): f(x) = −x² − 2x + 3: p = −(−2)/(2·(−1)) = −1, q = f(−1) = −1 + 2 + 3 = 4, f(x) = −(x + 1)² + 4.
trditev: MAT-SS-2/kvadratna-funkcija#matura2a
besedilo: »zato $p = -\dfrac{-2}{2 \cdot (-1)} = -1$ in $q = f(-1) = -1 + 2 + 3 = 4$. Teme je $T(-1, 4)$. 2. a) Temenska oblika: $f(x) = -(x + 1)^2 + 4$.« -/
theorem matura2a (x : ℝ) : -(-2 : ℝ) / (2 * (-1)) = -1 ∧ (-(-1 : ℝ) ^ 2 - 2 * (-1) + 3 = -1 + 2 + 3 ∧
    (-1 : ℝ) + 2 + 3 = 4) ∧ -x ^ 2 - 2 * x + 3 = -(x + 1) ^ 2 + 4 := by
  refine ⟨by norm_num, by norm_num, by ring⟩

/-- Za maturo, naloga 2 b): −(x + 1)² + 4 = 0 ⇔ (x + 1)² = 4 ⇔ x + 1 = ±2 ⇔ x = −3 ali x = 1; f(0) = 3, zrcalna točka f(−2) = 3.
trditev: MAT-SS-2/kvadratna-funkcija#matura2b
besedilo: »Iz $-(x + 1)^2 + 4 = 0$ sledi $(x + 1)^2 = 4$ in $x + 1 = \pm 2$, torej $x_1 = -3$ in $x_2 = 1$. 4. b) $f(0) = 3$, presečišče z osjo $y$ je $(0, 3)$; zrcalna točka glede na os $x = -1$ je $(-2, 3)$.« -/
theorem matura2b (x : ℝ) : (-(x + 1) ^ 2 + 4 = 0 ↔ x = -3 ∨ x = 1) ∧
    -(0 : ℝ) ^ 2 - 2 * 0 + 3 = 3 ∧ -(-2 : ℝ) ^ 2 - 2 * (-2) + 3 = 3 ∧ ((-2 : ℝ) + 0) / 2 = -1 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  calc -(x + 1) ^ 2 + 4 = 0 ↔ (x - -1) ^ 2 = 2 ^ 2 := by
        constructor <;> intro h <;> nlinarith
    _ ↔ x = -1 + 2 ∨ x = -1 - 2 := kvadrat_iff x (-1) 2
    _ ↔ x = -3 ∨ x = 1 := by norm_num [or_comm]

/-- Za maturo, naloga 2 c): Z_f = (−∞, 4], f narašča na (−∞, −1].
trditev: MAT-SS-2/kvadratna-funkcija#matura2c
besedilo: »Ker je $a < 0$, je $q = 4$ največja vrednost: $Z_f = (-\infty, 4]$. 7. c) Funkcija narašča levo od temena, na intervalu $(-\infty, -1]$.« -/
theorem matura2c : range (fun x : ℝ => -x ^ 2 - 2 * x + 3) = Iic 4 ∧ StrictMonoOn (fun x : ℝ => -x ^ 2 - 2 * x + 3) (Iic (-1)) := by
  have e : (fun x : ℝ => -x ^ 2 - 2 * x + 3) = fun x => -1 * (x - -1) ^ 2 + 4 := by funext x; ring
  rw [e]
  exact ⟨(zaloga (-1) (-1) 4).2 (by norm_num), (monotonost_neg (-1) (-1) 4 (by norm_num)).1⟩

/-- Za maturo, naloga 2 c), korak 6: 4 je največja vrednost in Z_f = (−∞, 4].
trditev: MAT-SS-2/kvadratna-funkcija#matura2-k6
besedilo: »c) Ker je $a < 0$, je $q = 4$ največja vrednost: $Z_f = (-\infty, 4]$.« -/
theorem matura2_k6 : IsGreatest (range fun x : ℝ => -x ^ 2 - 2 * x + 3) 4 ∧ range (fun x : ℝ => -x ^ 2 - 2 * x + 3) = Iic 4 := by
  rw [matura2c.1]; exact ⟨isGreatest_Iic, rfl⟩

/-- Za maturo, naloga 2, odgovor.
trditev: MAT-SS-2/kvadratna-funkcija#matura2-odgovor
besedilo: »Odgovor: $T(-1, 4)$, $f(x) = -(x + 1)^2 + 4$; ničli $-3$ in $1$, presečišče $(0, 3)$; $Z_f = (-\infty, 4]$, narašča na $(-\infty, -1]$.« -/
theorem matura2_odgovor : JeTeme (fun x => -x ^ 2 - 2 * x + 3) (-1) 4 ∧ (∀ x : ℝ, -x ^ 2 - 2 * x + 3 = -(x + 1) ^ 2 + 4) ∧
    (∀ x : ℝ, -x ^ 2 - 2 * x + 3 = 0 ↔ x = -3 ∨ x = 1) ∧ -(0 : ℝ) ^ 2 - 2 * 0 + 3 = 3 ∧
    range (fun x : ℝ => -x ^ 2 - 2 * x + 3) = Iic 4 ∧ StrictMonoOn (fun x : ℝ => -x ^ 2 - 2 * x + 3) (Iic (-1)) :=
  ⟨matura2_k1.2.2.2, matura2_k2, fun x => resitvi_iz (a := -1) (by norm_num) (by ring), by norm_num, matura2c⟩

/-- Za maturo, naloga 3 a), korak 2: če je w stranica ob zidu in je ograje 3x + w = 120, je ploščina xw = x(120 − 3x) = −3x² + 120x.
trditev: MAT-SS-2/kvadratna-funkcija#matura3-k2
besedilo: »a) Ploščina: $P(x) = x(120 - 3x) = -3x^2 + 120x$.« -/
theorem matura3_k2 (x w : ℝ) (h : 3 * x + w = 120) : x * w = x * (120 - 3 * x) ∧ x * (120 - 3 * x) = -3 * x ^ 2 + 120 * x := by
  have : w = 120 - 3 * x := by linarith
  exact ⟨by rw [this], by ring⟩
/-- Predpostavka trditve `matura3_k2` se da izpolniti (x = 20, w = 60). -/
example := matura3_k2 20 60 (by norm_num)

/-- Za maturo, naloga 3 a), korak 3: območje modela.
trditev: MAT-SS-2/kvadratna-funkcija#matura3-k3
besedilo: »a) Dolžini morata biti pozitivni: $x > 0$ in $120 - 3x > 0$, torej $0 < x < 40$.« -/
theorem matura3_k3 (x : ℝ) : (0 < x ∧ 0 < 120 - 3 * x) ↔ (0 < x ∧ x < 40) := by
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩

/-- Za maturo, naloga 3 a): ograja 3x, stranica ob zidu 120 − 3x, P(x) = x(120 − 3x) = −3x² + 120x; model
je smiseln za x > 0 in 120 − 3x > 0, tj. 0 < x < 40.
trditev: MAT-SS-2/kvadratna-funkcija#matura3a
besedilo: »Ploščina: $P(x) = x(120 - 3x) = -3x^2 + 120x$. 3. a) Dolžini morata biti pozitivni: $x > 0$ in $120 - 3x > 0$, torej $0 < x < 40$.« -/
theorem matura3a (x : ℝ) : x * (120 - 3 * x) = -3 * x ^ 2 + 120 * x ∧ ((0 < x ∧ 0 < 120 - 3 * x) ↔ (0 < x ∧ x < 40)) := by
  refine ⟨by ring, by constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩⟩

/-- Za maturo, naloga 3 b): P(x) = −3x(x − 40), ničli 0 in 40, p = (0 + 40)/2 = 20 = −120/(2·(−3));
največja ploščina P(20) = 20·60 = 1200 m² (dosežena le pri x = 20), 120 − 60 = 60 m.
trditev: MAT-SS-2/kvadratna-funkcija#matura3b
besedilo: »Ničelna oblika $P(x) = -3x(x - 40)$ ima ničli $0$ in $40$, zato je teme pri $p = \dfrac{0 + 40}{2} = 20$. Ker je $a = -3 < 0$, je tam največja vrednost. 5. b) Mere: $x = 20\,\text{m}$ in $120 - 60 = 60\,\text{m}$; ploščina $P(20) = 20 \cdot 60 = 1200\,\text{m}^2$.« -/
theorem matura3b (x : ℝ) : -3 * x ^ 2 + 120 * x = -3 * x * (x - 40) ∧ ((0 : ℝ) + 40) / 2 = 20 ∧
    -(120 : ℝ) / (2 * (-3)) = 20 ∧ (120 : ℝ) - 3 * 20 = 60 ∧ (-3 * (20 : ℝ) ^ 2 + 120 * 20 = 20 * 60 ∧ (20 : ℝ) * 60 = 1200) ∧
    -3 * x ^ 2 + 120 * x ≤ 1200 ∧ (-3 * x ^ 2 + 120 * x = 1200 ↔ x = 20) := by
  refine ⟨by ring, by norm_num, by norm_num, by norm_num, by norm_num, by nlinarith [sq_nonneg (x - 20)],
    ?_⟩
  rw [show -3 * x ^ 2 + 120 * x = -3 * (x - 20) ^ 2 + 1200 by ring]
  exact le_v_temenu _ _ _ _ (by norm_num)

/-- Za maturo, naloga 3 b), korak 4: ničelna oblika in teme; vrednost v p = 20 je največja.
trditev: MAT-SS-2/kvadratna-funkcija#matura3-k4
besedilo: »b) Ničelna oblika $P(x) = -3x(x - 40)$ ima ničli $0$ in $40$, zato je teme pri $p = \dfrac{0 + 40}{2} = 20$. Ker je $a = -3 < 0$, je tam največja vrednost.« -/
theorem matura3_k4 : (∀ x : ℝ, -3 * x ^ 2 + 120 * x = -3 * x * (x - 40)) ∧ (∀ x : ℝ, -3 * x * (x - 40) = 0 ↔ x = 0 ∨ x = 40) ∧
    ((0 : ℝ) + 40) / 2 = 20 ∧ (-3 : ℝ) < 0 ∧ JeTeme (fun x => -3 * x ^ 2 + 120 * x) 20 1200 ∧
    ∀ x : ℝ, -3 * x ^ 2 + 120 * x ≤ -3 * (20 : ℝ) ^ 2 + 120 * 20 :=
  ⟨fun x => by ring, fun x => resitvi_iz (a := -3) (by norm_num) (by ring), by norm_num, by norm_num,
    teme_iz _ (-3) 20 1200 (by norm_num) fun x => by ring, fun x => by nlinarith [sq_nonneg (x - 20)]⟩

/-- Za maturo, naloga 3 b), korak 5: pri x = 20 je stranica ob zidu 60 m, ploščina 1200 m².
trditev: MAT-SS-2/kvadratna-funkcija#matura3-k5
besedilo: »b) Mere: $x = 20\,\text{m}$ in $120 - 60 = 60\,\text{m}$; ploščina $P(20) = 20 \cdot 60 = 1200\,\text{m}^2$.« -/
theorem matura3_k5 (w : ℝ) (h : 3 * 20 + w = 120) : w = 120 - 60 ∧ (120 : ℝ) - 60 = 60 ∧
    -3 * (20 : ℝ) ^ 2 + 120 * 20 = 20 * 60 ∧ (20 : ℝ) * 60 = 1200 := ⟨by linarith, by norm_num, by norm_num, by norm_num⟩
/-- Predpostavka trditve `matura3_k5` se da izpolniti (w = 60). -/
example := matura3_k5 60 (by norm_num)

/-- Za maturo, naloga 3 c), korak 6: ploščina je 900 m² natanko pri x = 10 in x = 30.
trditev: MAT-SS-2/kvadratna-funkcija#matura3-k6
besedilo: »c) Iz $-3x^2 + 120x = 900$ sledi $x^2 - 40x + 300 = 0$, torej $(x - 10)(x - 30) = 0$ in $x = 10$ ali $x = 30$.« -/
theorem matura3_k6 (x : ℝ) : (-3 * x ^ 2 + 120 * x = 900 ↔ x ^ 2 - 40 * x + 300 = 0) ∧
    (x ^ 2 - 40 * x + 300 = 0 ↔ (x - 10) * (x - 30) = 0) ∧ ((x - 10) * (x - 30) = 0 ↔ x = 10 ∨ x = 30) :=
  ⟨by constructor <;> intro h <;> linarith, by ring_nf, dva_faktorja x 10 30⟩

/-- Za maturo, naloga 3 c), korak 7: iz 3x + w = 120 je pri x = 10 stranica w = 90, pri x = 30 pa w = 30; ploščini sta 900 m².
trditev: MAT-SS-2/kvadratna-funkcija#matura3-k7
besedilo: »c) Pri $x = 10$ je pašnik $10\,\text{m} \times 90\,\text{m}$, pri $x = 30$ pa $30\,\text{m} \times 30\,\text{m}$.« -/
theorem matura3_k7 (w : ℝ) : (3 * 10 + w = 120 ↔ w = 90) ∧ (3 * 30 + w = 120 ↔ w = 30) ∧ (10 : ℝ) * 90 = 900 ∧ (30 : ℝ) * 30 = 900 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Za maturo, naloga 3 c): −3x² + 120x = 900 ⇔ x² − 40x + 300 = 0 ⇔ (x − 10)(x − 30) = 0 ⇔ x = 10 ali
x = 30; mere 10 m × 90 m in 30 m × 30 m.
trditev: MAT-SS-2/kvadratna-funkcija#matura3c
besedilo: »Iz $-3x^2 + 120x = 900$ sledi $x^2 - 40x + 300 = 0$, torej $(x - 10)(x - 30) = 0$ in $x = 10$ ali $x = 30$. 7. c) Pri $x = 10$ je pašnik $10\,\text{m} \times 90\,\text{m}$, pri $x = 30$ pa $30\,\text{m} \times 30\,\text{m}$.« -/
theorem matura3c (x : ℝ) : (-3 * x ^ 2 + 120 * x = 900 ↔ x ^ 2 - 40 * x + 300 = 0) ∧
    x ^ 2 - 40 * x + 300 = (x - 10) * (x - 30) ∧ (-3 * x ^ 2 + 120 * x = 900 ↔ x = 10 ∨ x = 30) ∧
    (120 : ℝ) - 3 * 10 = 90 ∧ (120 : ℝ) - 3 * 30 = 30 := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, ?_, by norm_num, by norm_num⟩
  rw [enacba_iff (P := -3 * ((x - 10) * (x - 30))) (by ring), mul_eq_zero, dva_faktorja,
    or_iff_right (by norm_num)]

/-- Za maturo, naloga 3 d): ploščina je vsaj 900 m² natanko za x ∈ [10, 30] (`RACUN`), kar je v smiselnem območju (0, 40).
trditev: MAT-SS-2/kvadratna-funkcija#matura3d
besedilo: »zato je ploščina vsaj $900\,\text{m}^2$ za $x \in [10, 30]$.« -/
theorem matura3d (x : ℝ) : (900 ≤ -3 * x ^ 2 + 120 * x ↔ 10 ≤ x ∧ x ≤ 30) ∧ Icc (10 : ℝ) 30 ⊆ Ioo 0 40 := by
  refine ⟨⟨fun h => ?_, fun ⟨h1, h2⟩ => by nlinarith⟩,
    fun y ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩
  have h0 : (x - 10) * (x - 30) ≤ 0 := by nlinarith
  constructor <;> nlinarith

/-- Za maturo, naloga 3 d), korak 8: lok na (0, 40) z robnima vrednostma 0, temenom (20, 1200) in presečiščema s premico P = 900.
trditev: MAT-SS-2/kvadratna-funkcija#matura3-k8
besedilo: »d) Graf je lok parabole, odprte navzdol, od $(0, 0)$ do $(40, 0)$ (krajišči nista vključeni) s temenom $(20, 1200)$. Vodoravna premica $P = 900$ ga seka pri $x = 10$ in $x = 30$.« -/
theorem matura3_k8 : (-3 * (0 : ℝ) ^ 2 + 120 * 0 = 0 ∧ -3 * (40 : ℝ) ^ 2 + 120 * 40 = 0) ∧
    JeTeme (fun x => -3 * x ^ 2 + 120 * x) 20 1200 ∧ (∀ x : ℝ, x ∈ Ioo 0 40 → 0 < -3 * x ^ 2 + 120 * x) ∧
    ∀ x : ℝ, -3 * x ^ 2 + 120 * x = 900 ↔ x = 10 ∨ x = 30 :=
  ⟨by norm_num, matura3_k4.2.2.2.2.1, fun x hx => by nlinarith [mul_pos hx.1 (sub_pos.2 hx.2)], fun x => (matura3c x).2.2.1⟩
/-- Predpostavka trditve `matura3_k8` se da izpolniti (x = 5). -/
example := matura3_k8.2.2.1 5 (by norm_num)

/-- Za maturo, naloga 3, odgovor.
trditev: MAT-SS-2/kvadratna-funkcija#matura3-odgovor
besedilo: »Odgovor: največja ploščina je $1200\,\text{m}^2$ pri merah $20\,\text{m} \times 60\,\text{m}$ (stranica ob zidu je $60\,\text{m}$); ploščina $900\,\text{m}^2$ pri $x = 10$ ali $x = 30$; vsaj $900\,\text{m}^2$ za $10 \le x \le 30$.« -/
theorem matura3_odgovor : IsGreatest (range fun x : ℝ => -3 * x ^ 2 + 120 * x) 1200 ∧
    (∀ x : ℝ, -3 * x ^ 2 + 120 * x = 1200 ↔ x = 20) ∧ (120 : ℝ) - 3 * 20 = 60 ∧
    (∀ x : ℝ, -3 * x ^ 2 + 120 * x = 900 ↔ x = 10 ∨ x = 30) ∧ ∀ x : ℝ, 900 ≤ -3 * x ^ 2 + 120 * x ↔ 10 ≤ x ∧ x ≤ 30 := by
  refine ⟨⟨⟨20, by norm_num⟩, ?_⟩, fun x => (matura3b x).2.2.2.2.2.2, by norm_num, fun x => (matura3c x).2.2.1, fun x => (matura3d x).1⟩
  rintro _ ⟨x, rfl⟩; exact (matura3b x).2.2.2.2.2.1

/-- Ustno vprašanje 1: vpliv vodilnega koeficienta na najmanjšo oz. največjo vrednost v temenu in na širino parabole.
trditev: MAT-SS-2/kvadratna-funkcija#ustno1
besedilo: »Pri $a > 0$ je parabola odprta navzgor in ima v temenu najmanjšo vrednost. Pri $a < 0$ je odprta navzdol in ima v temenu največjo vrednost. Pri $|a| > 1$ je parabola ožja od $y = x^2$, pri $|a| < 1$ pa širša.« -/
theorem ustno1 (a p q : ℝ) : (0 < a → IsLeast (range fun x => a * (x - p) ^ 2 + q) q) ∧
    (a < 0 → IsGreatest (range fun x => a * (x - p) ^ 2 + q) q) ∧
    ∀ x : ℝ, x ≠ 0 → (1 < |a| → x ^ 2 < |a * x ^ 2|) ∧ (|a| < 1 → |a * x ^ 2| < x ^ 2) := by
  refine ⟨fun h => ?_, fun h => ?_, fun x hx => ozja_sirsa a x hx⟩
  · rw [(zaloga a p q).1 h]; exact isLeast_Ici
  · rw [(zaloga a p q).2 h]; exact isGreatest_Iic
/-- Predpostavke trditve `ustno1` se dajo izpolniti (a = 2, −1 in 1/2). -/
example := And.intro ((ustno1 2 0 0).1 two_pos) (And.intro ((ustno1 (-1) 0 0).2.1 (by norm_num))
  (And.intro (((ustno1 2 0 0).2.2 1 one_ne_zero).1 (by norm_num)) (((ustno1 (1 / 2) 0 0).2.2 1 one_ne_zero).2 (by norm_num [abs_lt]))))

/-- Ustno vprašanje 1 (definicija): pri a > 0 ima a(x − p)² + q v temenu najmanjšo vrednost, pri a < 0
največjo (glej `ekstrem`); |a| > 1 ožja, |a| < 1 širša (glej `ozja_sirsa`). Ustno vprašanje 3, primer:
(x − 2)² − 9 = 0 ⇔ x = −1 ali x = 5 (a > 0, q < 0).
trditev: MAT-SS-2/kvadratna-funkcija#ustno3
besedilo: »Funkcija $f(x) = (x - 2)^2 - 9$ ima na primer ničli $-1$ in $5$, ker je $a > 0$ in $q < 0$.« -/
theorem ustno3 (x : ℝ) : ((x - 2) ^ 2 - 9 = 0 ↔ x = -1 ∨ x = 5) ∧ (1 : ℝ) * (-9) < 0 := by
  refine ⟨?_, by norm_num⟩
  rw [enacba_iff (P := (x - -1) * (x - 5)) (by ring), dva_faktorja]

/-- Analogija, a: pri a = 2 je točka grafa dvakrat dlje od osi x, pri a < 0 je graf zrcalna slika grafa |a|x² čez os x.
trditev: MAT-SS-2/kvadratna-funkcija#analogija-a
besedilo: »Pri $a = 2$ je vsaka točka dvakrat dlje od osi $x$, zato je parabola videti ožja. Pri negativnem $a$ se U **prezrcali** čez os $x$.« -/
theorem analogija_a : (∀ x : ℝ, |2 * x ^ 2| = 2 * |x ^ 2|) ∧ ∀ a : ℝ, a < 0 → ∀ x : ℝ, a * x ^ 2 = -(|a| * x ^ 2) :=
  ⟨fun x => by rw [abs_mul, abs_two], fun a ha x => by rw [abs_of_neg ha]; ring⟩
/-- Predpostavka trditve `analogija_a` se da izpolniti (a = −1). -/
example := analogija_a.2 (-1) (by norm_num) 3

/-- Analogija, p: oklepaj (x − 2)² je nič natanko pri x = 2, dno je tam (za vsak a ≠ 0).
trditev: MAT-SS-2/kvadratna-funkcija#analogija-p
besedilo: »Pri $(x - 2)^2$ gre dno v desno na $x = 2$, saj je oklepaj enak nič ravno pri $x = 2$.« -/
theorem analogija_p (a : ℝ) (ha : a ≠ 0) : (∀ x : ℝ, (x - 2) ^ 2 = 0 ↔ x = 2) ∧ JeTeme (fun x => a * (x - 2) ^ 2) 2 0 :=
  ⟨fun x => by rw [pow_eq_zero_iff two_ne_zero, sub_eq_zero], teme_iz _ a 2 0 ha fun x => by ring⟩
/-- Predpostavka trditve `analogija_p` se da izpolniti. -/
example := analogija_p 1 one_ne_zero

/-- Analogija, q: pri q = 3 je dno na višini 3.
trditev: MAT-SS-2/kvadratna-funkcija#analogija-q
besedilo: »Pri $q = 3$ se dno dvigne na višino $3$.« -/
theorem analogija_q (a p : ℝ) (ha : a ≠ 0) : JeTeme (fun x => a * (x - p) ^ 2 + 3) p 3 := temenska_teme a p 3 ha
/-- Predpostavka trditve `analogija_q` se da izpolniti. -/
example := analogija_q 1 2 one_ne_zero

/-- Drugače: z analogijo (vrstni red): če parabolo najprej dvignemo za q in nato raztegnemo z a, je dno na višini a·q.
trditev: MAT-SS-2/kvadratna-funkcija#analogija-vrstni-red
besedilo: »Vrstni red je pomemben: če bi folijo najprej dvignil za $q$ in jo šele nato raztegnil, bi dno pristalo na višini $a \cdot q$.« -/
theorem analogija_vrstni_red (a p q : ℝ) : a * ((p - p) ^ 2 + q) = a * q := by ring

/-! ## Preveri se -/

/-- Preveri se 1: teme T(−1, 2) in točka (0, 1): a(0 + 1)² + 2 = 1 ⇔ a = −1, torej f(x) = −(x + 1)² + 2;
(x + 1)² + 2 da pri 0 vrednost 3, −(x − 1)² + 2 ima pri −1 vrednost −2 ≠ 2, −(x + 1)² + 1 ima vrh 1 ≠ 2.
trditev: MAT-SS-2/kvadratna-funkcija#preveri1
besedilo: »Z mreže odčitaš teme $T(-1, 2)$ in točko $(0, 1)$. Teme da $f(x) = a(x + 1)^2 + 2$. Iz $f(0) = a + 2 = 1$ sledi $a = -1$.« -/
theorem preveri1 (a : ℝ) : (a * (0 + 1) ^ 2 + 2 = 1 ↔ a = -1) ∧ ((0 : ℝ) + 1) ^ 2 + 2 = 3 ∧
    -((-1 : ℝ) - 1) ^ 2 + 2 ≠ 2 ∧ -((-1 : ℝ) + 1) ^ 2 + 1 ≠ 2 := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 1, predznak: x − (−1) = x + 1; −(x + 1)² + 2 ima teme pri −1, −(x − 1)² + 2 pa pri 1.
trditev: MAT-SS-2/kvadratna-funkcija#preveri1-predznak
besedilo: »Predznak v oklepaju si prebral naravnost. Teme je pri $x = -1$, zato je v oklepaju $x - (-1) = x + 1$.« -/
theorem preveri1_predznak : (∀ x : ℝ, x - (-1) = x + 1) ∧ JeTeme (fun x => -(x + 1) ^ 2 + 2) (-1) 2 ∧
    JeTeme (fun x => -(x - 1) ^ 2 + 2) 1 2 ∧ (1 : ℝ) ≠ -1 :=
  ⟨fun x => by ring, teme_iz _ (-1) (-1) 2 (by norm_num) fun x => by ring, teme_iz _ (-1) 1 2 (by norm_num) fun x => by ring, by norm_num⟩

/-- Preveri se 1, smer: (x + 1)² + 2 ima pri −1 najmanjšo vrednost (odprta navzgor) in pri 0 vrednost 3, ne 1.
trditev: MAT-SS-2/kvadratna-funkcija#preveri1-smer
besedilo: »Parabola je odprta navzdol, zato je $a < 0$. Tvoj predpis da pri $x = 0$ vrednost $3$, ne $1$.« -/
theorem preveri1_smer : (∀ x : ℝ, 2 ≤ (x + 1) ^ 2 + 2) ∧ ((0 : ℝ) + 1) ^ 2 + 2 = 3 ∧ (3 : ℝ) ≠ 1 ∧
    ∀ a : ℝ, a * (0 + 1) ^ 2 + 2 = 1 → a < 0 :=
  ⟨fun x => by nlinarith [sq_nonneg (x + 1)], by norm_num, by norm_num, fun a h => by linarith⟩
/-- Predpostavka trditve `preveri1_smer` se da izpolniti (a = −1). -/
example := preveri1_smer.2.2.2 (-1) (by norm_num)

/-- Preveri se 1, višina: −(x + 1)² + 2 ima pri 0 vrednost 1 (prosti člen), v temenu pa 2; −(x + 1)² + 1 ima v temenu 1.
trditev: MAT-SS-2/kvadratna-funkcija#preveri1-visina
besedilo: »$1$ je vrednost pri $x = 0$ (prosti člen $c$), ne višina temena. V temenu je $q = 2$.« -/
theorem preveri1_visina : -((0 : ℝ) + 1) ^ 2 + 2 = 1 ∧ (∀ x : ℝ, -(x + 1) ^ 2 + 2 = -x ^ 2 - 2 * x + 1) ∧
    JeTeme (fun x => -(x + 1) ^ 2 + 2) (-1) 2 ∧ -((-1 : ℝ) + 1) ^ 2 + 1 ≠ 2 :=
  ⟨by norm_num, fun x => by ring, preveri1_predznak.2.1, by norm_num⟩

/-- Preveri se 2: največje vrednosti: g(x) = −(x − 1)² + 7 ima 7, k(x) = −2x² + 8 ima 8,
f(x) = −x² + 4x + 5 ima pri p = 2 vrednost f(2) = −4 + 8 + 5 = 9; vrstni red g, k, f.
trditev: MAT-SS-2/kvadratna-funkcija#preveri2
besedilo: »Največja vrednost je $q$. Pri $g$ je $q = 7$, pri $k$ je $q = 8$, pri $f$ je $p = 2$ in $q = f(2) = -4 + 8 + 5 = 9$. Prosti člen $5$ pri $f$ je le vrednost pri $x = 0$, vodilni koeficient $-2$ pri $k$ pa parabolo zoži, ne zniža.« -/
theorem preveri2 : ((∀ x : ℝ, -(x - 1) ^ 2 + 7 ≤ 7) ∧ -((1 : ℝ) - 1) ^ 2 + 7 = 7) ∧
    ((∀ x : ℝ, -2 * x ^ 2 + 8 ≤ 8) ∧ -2 * (0 : ℝ) ^ 2 + 8 = 8) ∧ ((∀ x : ℝ, -x ^ 2 + 4 * x + 5 ≤ 9) ∧ -(4 : ℝ) / (2 * (-1)) = 2 ∧
      (-(2 : ℝ) ^ 2 + 4 * 2 + 5 = -4 + 8 + 5 ∧ (-4 : ℝ) + 8 + 5 = 9)) ∧ (7 : ℝ) < 8 ∧ (8 : ℝ) < 9 := by
  refine ⟨⟨fun x => by nlinarith [sq_nonneg (x - 1)], by norm_num⟩,
    ⟨fun x => by nlinarith [sq_nonneg x], by norm_num⟩,
    ⟨fun x => by nlinarith [sq_nonneg (x - 2)], by norm_num, by norm_num⟩, by norm_num, by norm_num⟩

/-- Preveri se 3: pri x = 3 je teme (3, −18), ne ničla.
trditev: MAT-SS-2/kvadratna-funkcija#preveri3-teme
besedilo: »Pri $x = 3$ je $f(3) = -18$: to je teme, ne ničla.« -/
theorem preveri3_teme : 2 * ((3 : ℝ) - 3) ^ 2 - 18 = -18 ∧ JeTeme (fun x => 2 * (x - 3) ^ 2 - 18) 3 (-18) ∧
    2 * ((3 : ℝ) - 3) ^ 2 - 18 ≠ 0 :=
  ⟨by norm_num, teme_iz _ 2 3 (-18) two_ne_zero fun x => by ring, by norm_num⟩

/-- Preveri se 3: 2(x − 3)² − 18 = 0 ⇔ x = 0 ali x = 6; f(3) = −18 (teme), f(0) = 2·9 − 18 = 0.
trditev: MAT-SS-2/kvadratna-funkcija#preveri3
besedilo: »Iz $(x - 3)^2 = 9$ sledi $x - 3 = \pm 3$, torej $x_1 = 0$ in $x_2 = 6$. Kontrola: $f(0) = 2 \cdot 9 - 18 = 0$.« -/
theorem preveri3 (x : ℝ) : (2 * (x - 3) ^ 2 - 18 = 0 ↔ x = 0 ∨ x = 6) ∧ 2 * ((3 : ℝ) - 3) ^ 2 - 18 = -18 ∧
    2 * ((0 : ℝ) - 3) ^ 2 - 18 = 2 * 9 - 18 ∧ (2 : ℝ) * 9 - 18 = 0 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  calc 2 * (x - 3) ^ 2 - 18 = 0 ↔ (x - 3) ^ 2 = 3 ^ 2 := by constructor <;> intro h <;> linarith
    _ ↔ x = 3 + 3 ∨ x = 3 - 3 := kvadrat_iff x 3 3
    _ ↔ x = 0 ∨ x = 6 := by norm_num [or_comm]

/-- Preveri se 4: 3 je polovica razdalje med ničlama −2 in 4, sredina pa je 1.
trditev: MAT-SS-2/kvadratna-funkcija#preveri4-razdalja
besedilo: »To je polovica razdalje med ničlama. Teme je na sredini med njima: $p = \dfrac{-2 + 4}{2}$.« -/
theorem preveri4_razdalja : |(4 : ℝ) - -2| / 2 = 3 ∧ ((-2 : ℝ) + 4) / 2 = 1 ∧ (3 : ℝ) ≠ 1 ∧ |(1 : ℝ) - -2| = |(4 : ℝ) - 1| := by
  norm_num [abs_of_pos]

/-- Preveri se 4: parabola z ničlama −2 in 4: a(x + 2)(x − 4) = a(x − 1)² − 9a, p = (−2 + 4)/2 = 1.
trditev: MAT-SS-2/kvadratna-funkcija#preveri4
besedilo: »Ničli ležita simetrično glede na os, zato je $p = \dfrac{x_1 + x_2}{2} = \dfrac{-2 + 4}{2} = 1$.« -/
theorem preveri4 (a x : ℝ) : a * (x + 2) * (x - 4) = a * (x - 1) ^ 2 + -9 * a ∧ ((-2 : ℝ) + 4) / 2 = 1 :=
  ⟨by ring, by norm_num⟩

/-- Preveri se 5: z b = 6 dobimo p = −6/(2·(−1)) = 3 in f(3) = −20; pravilno je p = −3.
trditev: MAT-SS-2/kvadratna-funkcija#preveri5-b
besedilo: »dobil $p = 3$. Pravilno je $p = -\dfrac{-6}{2 \cdot (-1)} = -3$.« -/
theorem preveri5_b : -(6 : ℝ) / (2 * (-1)) = 3 ∧ -(3 : ℝ) ^ 2 - 6 * 3 + 7 = -20 ∧ -(-6 : ℝ) / (2 * (-1)) = -3 ∧ (-20 : ℝ) ≠ 16 := by
  norm_num

/-- Preveri se 5: brez minusa pred kvadratom dobimo 9 + 18 + 7 = 34, pravilno pa je −(−3)² = −9.
trditev: MAT-SS-2/kvadratna-funkcija#preveri5-minus
besedilo: »Računal si $(-3)^2 = 9$ in pozabil minus pred členom: $-x^2$ je pri $x = -3$ enako $-9$.« -/
theorem preveri5_minus : (-3 : ℝ) ^ 2 = 9 ∧ (-3 : ℝ) ^ 2 - 6 * (-3) + 7 = 34 ∧ -(-3 : ℝ) ^ 2 = -9 ∧
    -(-3 : ℝ) ^ 2 - 6 * (-3) + 7 ≠ 34 := by norm_num

/-- Preveri se 5: 7 = f(0) je prosti člen, v temenu (−3, 16) pa ni ta vrednost.
trditev: MAT-SS-2/kvadratna-funkcija#preveri5-c
besedilo: »$7$ je prosti člen $c$, vrednost pri $x = 0$, ne v temenu.« -/
theorem preveri5_c : -(0 : ℝ) ^ 2 - 6 * 0 + 7 = 7 ∧ JeTeme (fun x => -x ^ 2 - 6 * x + 7) (-3) 16 ∧ (7 : ℝ) ≠ 16 :=
  ⟨by norm_num, teme_iz _ (-1) (-3) 16 (by norm_num) fun x => by ring, by norm_num⟩

/-- Preveri se 5: −x² − 6x + 7: p = −(−6)/(2·(−1)) = −3, q = f(−3) = −9 + 18 + 7 = 16 (največja vrednost).
trditev: MAT-SS-2/kvadratna-funkcija#preveri5
besedilo: »$p = -\dfrac{-6}{2 \cdot (-1)} = -3$ in $q = f(-3) = -9 + 18 + 7 = 16$.« -/
theorem preveri5 : -(-6 : ℝ) / (2 * (-1)) = -3 ∧ (-(-3 : ℝ) ^ 2 - 6 * (-3) + 7 = -9 + 18 + 7 ∧
    (-9 : ℝ) + 18 + 7 = 16) ∧ ∀ x : ℝ, -x ^ 2 - 6 * x + 7 ≤ 16 := by
  refine ⟨by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x + 3)]⟩

/-- Preveri se 6: −10 = f(0) je prosti člen; najmanjša vrednost −18 je v temenu (2, −18), ne pri 0.
trditev: MAT-SS-2/kvadratna-funkcija#preveri6-c
besedilo: »To je $f(0)$, prosti člen $c$. Najmanjša vrednost je v temenu, ne pri $x = 0$.« -/
theorem preveri6_c : 2 * ((0 : ℝ) + 1) * (0 - 5) = -10 ∧ (∀ x : ℝ, 2 * (x + 1) * (x - 5) = 2 * x ^ 2 - 8 * x + -10) ∧
    JeTeme (fun x => 2 * (x + 1) * (x - 5)) 2 (-18) ∧ (-10 : ℝ) ≠ -18 :=
  ⟨by norm_num, fun x => by ring, teme_iz _ 2 2 (-18) two_ne_zero fun x => by ring, by norm_num⟩

/-- Preveri se 6: brez faktorja a = 2 dobimo (2 + 1)(2 − 5) = −9, z njim −18.
trditev: MAT-SS-2/kvadratna-funkcija#preveri6-a
besedilo: »Pozabil si vodilni koeficient $a = 2$ pred oklepajema.« -/
theorem preveri6_a : ((2 : ℝ) + 1) * (2 - 5) = -9 ∧ 2 * (((2 : ℝ) + 1) * (2 - 5)) = -18 ∧ (-9 : ℝ) ≠ -18 := by norm_num

/-- Preveri se 6: 2 je p (sredina med −1 in 5), iskana vrednost pa q = f(2) = −18.
trditev: MAT-SS-2/kvadratna-funkcija#preveri6-p
besedilo: »To je $p$, sredina med ničlama. Vprašanje išče $q = f(p)$.« -/
theorem preveri6_p : ((-1 : ℝ) + 5) / 2 = 2 ∧ 2 * ((2 : ℝ) + 1) * (2 - 5) = -18 ∧ (2 : ℝ) ≠ -18 := by norm_num

/-- Preveri se 6: f(2) = 2·3·(−3) = −18 je negativno, ne 18.
trditev: MAT-SS-2/kvadratna-funkcija#preveri6-predznak
besedilo: »Predznak: $f(2) = 2 \cdot 3 \cdot (-3)$ je negativno.« -/
theorem preveri6_predznak : 2 * ((2 : ℝ) + 1) * (2 - 5) = 2 * 3 * (-3) ∧ (2 : ℝ) * 3 * (-3) < 0 ∧ (2 : ℝ) * 3 * (-3) ≠ 18 := by norm_num

/-- Preveri se 6: 2(x + 1)(x − 5): p = (−1 + 5)/2 = 2, najmanjša vrednost f(2) = 2·3·(−3) = −18.
trditev: MAT-SS-2/kvadratna-funkcija#preveri6
besedilo: »Ničli sta $-1$ in $5$, zato je $p = \dfrac{-1 + 5}{2} = 2$. Ker je $a = 2 > 0$, je najmanjša vrednost $q = f(2) = 2 \cdot 3 \cdot (-3) = -18$.« -/
theorem preveri6 : ((-1 : ℝ) + 5) / 2 = 2 ∧ (2 * ((2 : ℝ) + 1) * (2 - 5) = 2 * 3 * (-3) ∧
    (2 : ℝ) * 3 * (-3) = -18) ∧ ∀ x : ℝ, -18 ≤ 2 * (x + 1) * (x - 5) := by
  refine ⟨by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x - 2)]⟩

/-- Preveri se 7: −f(x) = −(x − 1)² + 4 ima teme (1, 4) in ničli −1, 3; g(x) = −(x − 1)² − 4 ima q = −4.
trditev: MAT-SS-2/kvadratna-funkcija#preveri7-zrcalna
besedilo: »To velja za $-f(x) = -(x - 1)^2 + 4$, kjer se spremeni tudi predznak $q$. Tu ostane $q = -4$.« -/
theorem preveri7_zrcalna : (∀ x : ℝ, -((x - 1) ^ 2 - 4) = -(x - 1) ^ 2 + 4) ∧ JeTeme (fun x => -(x - 1) ^ 2 + 4) 1 4 ∧
    (∀ x : ℝ, -(x - 1) ^ 2 + 4 = 0 ↔ x = -1 ∨ x = 3) ∧ JeTeme (fun x => -(x - 1) ^ 2 - 4) 1 (-4) :=
  ⟨fun x => by ring, teme_iz _ (-1) 1 4 (by norm_num) fun x => by ring, fun x => resitvi_iz (a := -1) (by norm_num) (by ring),
    teme_iz _ (-1) 1 (-4) (by norm_num) fun x => by ring⟩

/-- Preveri se 7: g(x) = −(x − 1)² − 4 ima teme (1, −4), g(x) ≤ −4 < 0, zato nima realnih ničel.
trditev: MAT-SS-2/kvadratna-funkcija#preveri7
besedilo: »Zdaj sta $a$ in $q$ oba negativna: teme je najvišja točka in leži pod osjo $x$, zato realnih ničel ni.« -/
theorem preveri7 : (∀ x : ℝ, -(x - 1) ^ 2 - 4 ≤ -4) ∧ -((1 : ℝ) - 1) ^ 2 - 4 = -4 ∧ ∀ x : ℝ, -(x - 1) ^ 2 - 4 ≠ 0 := by
  refine ⟨fun x => by nlinarith [sq_nonneg (x - 1)], by norm_num,
    fun x => by nlinarith [sq_nonneg (x - 1)]⟩

/-- Preveri se 8: 1 je vrednost f(0) = c, ne a (iz f(1) = 2 in f(−1) = 6 sledi a = 3).
trditev: MAT-SS-2/kvadratna-funkcija#preveri8-c
besedilo: »To je prosti člen $c = f(0)$.« -/
theorem preveri8_c (a b c : ℝ) (h : a * 0 ^ 2 + b * 0 + c = 1) : c = 1 ∧ c = a * 0 ^ 2 + b * 0 + c ∧
    (a * 1 ^ 2 + b * 1 + c = 2 → a * (-1) ^ 2 + b * (-1) + c = 6 → a = 3) := ⟨by linarith, by ring, fun _ _ => by linarith⟩
/-- Predpostavka trditve `preveri8_c` se da izpolniti (3x² − 2x + 1). -/
example := (preveri8_c 3 (-2) 1 (by norm_num)).2.2 (by norm_num) (by norm_num)

/-- Preveri se 8: parabola skozi (0, 1), (1, 2), (−1, 6): c = 1, a + b = 1, a − b = 5, 2a = 6, a = 3, b = −2 (enolično).
trditev: MAT-SS-2/kvadratna-funkcija#preveri8
besedilo: »$c = 1$, $a + b = 1$ in $a - b = 5$; seštejemo: $2a = 6$, $a = 3$, $b = -2$.« -/
theorem preveri8 (a b c : ℝ) : (a * 0 ^ 2 + b * 0 + c = 1 ∧ a * 1 ^ 2 + b * 1 + c = 2 ∧ a * (-1) ^ 2 + b * (-1) + c = 6) ↔
      (a = 3 ∧ b = -2 ∧ c = 1) := by
  constructor
  · rintro ⟨h0, h1, h2⟩
    have e1 : a + b = 1 := by linarith
    have e2 : a - b = 5 := by linarith
    have e3 : 2 * a = 6 := by linarith
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

end Evklid.Lekcije.MAT_SS_2.KvadratnaFunkcija
