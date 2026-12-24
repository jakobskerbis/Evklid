/-
vir: content/lessons/MAT-SS-2/kvadratna-neenacba.md
sha256: a4bc6769e3d345b709bda09e633f206624ed41a9321dda17e4adeb32e8689355
Model: f(x) = ax² + bx + c je realna funkcija realne spremenljivke, D je izpisan kot b² − 4ac ali `discrim a b c`,
rešitev neenačbe je množica vseh x, za katere velja (zapisana kot množica, unija intervalov ali kot ↔). Graf je množica
točk (x, y) z y = f(x); »nad osjo« pomeni y > 0, »pod osjo« y < 0; »odprta navzgor« pomeni, da gre f(x) → ∞ za x → ±∞.
Približki so dokazani kot ocene napake zaokrožitve iz dokazanih mej korenov, decimalna števila so točna racionalna
števila v ℝ. »Sorazmerna« je v nalogi 3 zapisana kot k·v oziroma m·v², koeficienta sta izračunana iz podatkov.
Ni v Leanu: definicija kvadratne neenačbe in njene rešitve (Razlaga 2, Povzetek) ter D = b² − 4ac kot oznaka; besedila
nalog, vprašanja (premisli, ustna, Preveri se), ponujeni odgovori in točkovanje; ali modeli višine ceste, porabe goriva in
zaustavitvene poti opisujejo resničnost; simulacija kot prikaz (dokazano je, kako se rešitev spreminja s c) in prispodoba z
gladino vode (dokazana je trditev o dvigu parabole); nasveti o postopku (nariši skico, preveri z enim številom); glave tabel
in seznam simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.KvadratnaNeenacba

open Set

/-! ## Splošna pravila -/

/-- Razlaga 5, Povzetek, Ponovitev, Bolj natančno (tabela predznakov): za a > 0 in ničli x₁ < x₂ je
a(x − x₁)(x − x₂) > 0 ⇔ x < x₁ ali x > x₂; ≥ 0 ⇔ x ≤ x₁ ali x ≥ x₂; < 0 ⇔ x₁ < x < x₂; ≤ 0 ⇔ x₁ ≤ x ≤ x₂.
trditev: MAT-SS-2/kvadratna-neenacba#med-nicla
besedilo: »| $f(x) > 0$ | $(-\infty, x_1) \cup (x_2, \infty)$ | | $f(x) \ge 0$ | $(-\infty, x_1] \cup [x_2, \infty)$ | | $f(x) < 0$ | $(x_1, x_2)$ | | $f(x) \le 0$ | $[x_1, x_2]$ |« -/
theorem med_nicla (a x₁ x₂ x : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) : (0 < a * (x - x₁) * (x - x₂) ↔ x < x₁ ∨ x₂ < x) ∧
      (0 ≤ a * (x - x₁) * (x - x₂) ↔ x ≤ x₁ ∨ x₂ ≤ x) ∧ (a * (x - x₁) * (x - x₂) < 0 ↔ x₁ < x ∧ x < x₂) ∧
      (a * (x - x₁) * (x - x₂) ≤ 0 ↔ x₁ ≤ x ∧ x ≤ x₂) := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩,
    ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra hc
    push Not at hc
    nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 hc.1) (sub_nonneg.2 hc.2))]
  · rcases h with h | h
    · nlinarith [mul_pos ha (mul_pos (sub_pos.2 h) (sub_pos.2 (h.trans h12)))]
    · nlinarith [mul_pos ha (mul_pos (sub_pos.2 (h12.trans h)) (sub_pos.2 h))]
  · by_contra hc
    push Not at hc
    nlinarith [mul_pos ha (mul_pos (sub_pos.2 hc.1) (sub_pos.2 hc.2))]
  · rcases h with h | h
    · nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 h) (sub_nonneg.2 (h.trans h12.le)))]
    · nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 (h12.le.trans h)) (sub_nonneg.2 h))]
  · constructor
    · by_contra hc
      push Not at hc
      nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 hc) (sub_nonneg.2 (hc.trans h12.le)))]
    · by_contra hc
      push Not at hc
      nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 (h12.le.trans hc)) (sub_nonneg.2 hc))]
  · nlinarith [mul_pos ha (mul_pos (sub_pos.2 h.1) (sub_pos.2 h.2))]
  · constructor
    · by_contra hc
      push Not at hc
      nlinarith [mul_pos ha (mul_pos (sub_pos.2 hc) (sub_pos.2 (hc.trans h12)))]
    · by_contra hc
      push Not at hc
      nlinarith [mul_pos ha (mul_pos (sub_pos.2 (h12.trans hc)) (sub_pos.2 hc))]
  · nlinarith [mul_nonneg ha.le (mul_nonneg (sub_nonneg.2 h.1) (sub_nonneg.2 h.2))]
/-- Predpostavke `med_nicla` se dajo izpolniti (a = 1, ničli 0 in 1). -/
example : (1 : ℝ) * (2 - 0) * (2 - 1) > 0 :=
  (med_nicla 1 0 1 2 one_pos one_pos).1.2 (Or.inr one_lt_two)

/-- Razlaga 8: za a < 0 in x₁ < x₂ je a(x − x₁)(x − x₂) > 0 ⇔ x₁ < x < x₂ (med ničlama nad osjo),
≥ 0 ⇔ x₁ ≤ x ≤ x₂, < 0 ⇔ x < x₁ ali x > x₂, ≤ 0 ⇔ x ≤ x₁ ali x ≥ x₂.
trditev: MAT-SS-2/kvadratna-neenacba#med-nicla-neg
besedilo: »Parabola je odprta navzdol, zato je **med** ničlama nad osjo, zunaj njiju pod osjo.« -/
theorem med_nicla_neg (a x₁ x₂ x : ℝ) (ha : a < 0) (h12 : x₁ < x₂) : (0 < a * (x - x₁) * (x - x₂) ↔ x₁ < x ∧ x < x₂) ∧
      (0 ≤ a * (x - x₁) * (x - x₂) ↔ x₁ ≤ x ∧ x ≤ x₂) ∧ (a * (x - x₁) * (x - x₂) < 0 ↔ x < x₁ ∨ x₂ < x) ∧
      (a * (x - x₁) * (x - x₂) ≤ 0 ↔ x ≤ x₁ ∨ x₂ ≤ x) := by
  have h := med_nicla (-a) x₁ x₂ x (by linarith) h12
  have e : a * (x - x₁) * (x - x₂) = -(-a * (x - x₁) * (x - x₂)) := by ring
  rw [e, neg_pos, neg_nonneg, neg_lt_zero, neg_nonpos]
  exact ⟨h.2.2.1, h.2.2.2, h.1, h.2.1⟩
/-- Predpostavke `med_nicla_neg` se dajo izpolniti (a = −1). -/
example : 0 < (-1 : ℝ) * (0.5 - 0) * (0.5 - 1) :=
  (med_nicla_neg (-1) 0 1 0.5 (by norm_num) one_pos).1.2 (by norm_num)

/-- Orodje: `med_nicla` za izraz L, ki je enak a(x − x₁)(x − x₂), a > 0.
pomozno -/
theorem med_iz {L a x₁ x₂ x : ℝ} (ha : 0 < a) (h12 : x₁ < x₂) (h : L = a * (x - x₁) * (x - x₂)) :
    (0 < L ↔ x < x₁ ∨ x₂ < x) ∧ (0 ≤ L ↔ x ≤ x₁ ∨ x₂ ≤ x) ∧ (L < 0 ↔ x₁ < x ∧ x < x₂) ∧ (L ≤ 0 ↔ x₁ ≤ x ∧ x ≤ x₂) := by
  rw [h]; exact med_nicla a x₁ x₂ x ha h12

/-- Orodje: `med_nicla_neg` za izraz L, ki je enak a(x − x₁)(x − x₂), a < 0.
pomozno -/
theorem med_iz_neg {L a x₁ x₂ x : ℝ} (ha : a < 0) (h12 : x₁ < x₂) (h : L = a * (x - x₁) * (x - x₂)) :
    (0 < L ↔ x₁ < x ∧ x < x₂) ∧ (0 ≤ L ↔ x₁ ≤ x ∧ x ≤ x₂) ∧ (L < 0 ↔ x < x₁ ∨ x₂ < x) ∧ (L ≤ 0 ↔ x ≤ x₁ ∨ x₂ ≤ x) := by
  rw [h]; exact med_nicla_neg a x₁ x₂ x ha h12

/-- Orodje: enačba L = 0 z L = a(x − x₁)(x − x₂), a ≠ 0, ima natanko rešitvi x₁ in x₂.
pomozno -/
theorem nicli_iz {L a x₁ x₂ x : ℝ} (ha : a ≠ 0) (h : L = a * (x - x₁) * (x - x₂)) : L = 0 ↔ x = x₁ ∨ x = x₂ := by
  rw [h, mul_eq_zero, mul_eq_zero, or_iff_right ha, sub_eq_zero, sub_eq_zero]

/-- Orodje: razcep s korenom diskriminante s (s² = b² − 4ac).
pomozno -/
theorem razcep_s (a b c s x : ℝ) (ha : a ≠ 0) (hs : s ^ 2 = b ^ 2 - 4 * a * c) :
    a * x ^ 2 + b * x + c = a * (x - (-b - s) / (2 * a)) * (x - (-b + s) / (2 * a)) := by
  have hc : c = (b ^ 2 - s ^ 2) / (4 * a) := by field_simp; linarith
  rw [hc]; field_simp; ring

/-- Orodje: za a > 0 in s > 0 je (−b − s)/(2a) < (−b + s)/(2a).
pomozno -/
theorem vrstni_red (a b s : ℝ) (ha : 0 < a) (hs : 0 < s) : (-b - s) / (2 * a) < (-b + s) / (2 * a) :=
  div_lt_div_of_pos_right (by linarith) (by linarith)

/-- Bolj natančno: če sta x₁ < x₂ ničli funkcije ax² + bx + c, je ax² + bx + c = a(x − x₁)(x − x₂) za vse x.
trditev: MAT-SS-2/kvadratna-neenacba#razcep
besedilo: »ax^2 + bx + c = a(x - x_1)(x - x_2)« -/
theorem razcep (a b c x₁ x₂ : ℝ) (h12 : x₁ < x₂) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0) (h2 : a * x₂ ^ 2 + b * x₂ + c = 0)
    (x : ℝ) : a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂) := by
  have h : (x₂ - x₁) * (a * (x₁ + x₂) + b) = 0 := by linear_combination h2 - h1
  have hb := (mul_eq_zero.1 h).resolve_left (sub_ne_zero.2 h12.ne')
  linear_combination (x - x₁) * hb + h1
/-- Predpostavke trditve `razcep` se dajo izpolniti (x² − x − 6). -/
example := razcep 1 (-1) (-6) (-2) 3 (by norm_num) (by norm_num) (by norm_num) 0

/-- Razlaga 8, Pogoste napake 1, Povzetek: pri množenju z negativnim številom se neenačaj obrne:
za k < 0 je k·A > 0 ⇔ A < 0 (in k·A ≥ 0 ⇔ A ≤ 0); pri pozitivnem ostane.
trditev: MAT-SS-2/kvadratna-neenacba#mnozenje-z-negativnim
besedilo: »Pri množenju ali deljenju z negativnim številom obrni neenačaj.« -/
theorem mnozenje_z_negativnim (k A : ℝ) (hk : k < 0) : (0 < k * A ↔ A < 0) ∧ (0 ≤ k * A ↔ A ≤ 0) :=
  ⟨⟨fun h => by nlinarith, fun h => by nlinarith⟩, ⟨fun h => by nlinarith, fun h => by nlinarith⟩⟩
/-- Predpostavka `mnozenje_z_negativnim` se da izpolniti (k = −1). -/
example : (0 < (-1 : ℝ) * (-2) ↔ (-2 : ℝ) < 0) := (mnozenje_z_negativnim (-1) (-2) (by norm_num)).1

/-- Razlaga 3 in 6 (D = 0): za a > 0 je a(x − p)² > 0 ⇔ x ≠ p, ≥ 0 za vse x, < 0 nikoli, ≤ 0 ⇔ x = p.
trditev: MAT-SS-2/kvadratna-neenacba#dvojna-nicla
besedilo: »Parabola se osi $x$ le dotakne v eni točki (teme leži na osi). Za $a > 0$ je graf povsod drugje nad osjo.« -/
theorem dvojna_nicla (a p x : ℝ) (ha : 0 < a) : (0 < a * (x - p) ^ 2 ↔ x ≠ p) ∧ 0 ≤ a * (x - p) ^ 2 ∧ ¬ a * (x - p) ^ 2 < 0 ∧
      (a * (x - p) ^ 2 ≤ 0 ↔ x = p) := by
  have h0 : 0 ≤ a * (x - p) ^ 2 := by positivity
  have hz : a * (x - p) ^ 2 = 0 ↔ x = p := by simp [ha.ne', sub_eq_zero]
  refine ⟨⟨fun h hx => by rw [hz.2 hx] at h; exact lt_irrefl 0 h,
    fun hx => lt_of_le_of_ne h0 (fun e => hx (hz.1 e.symm))⟩, h0, not_lt.2 h0,
    ⟨fun h => hz.1 (le_antisymm h h0), fun hx => (hz.2 hx).le⟩⟩
/-- Predpostavka `dvojna_nicla` se da izpolniti (a = 1). -/
example : 0 ≤ (1 : ℝ) * (3 - 2) ^ 2 := (dvojna_nicla 1 2 3 one_pos).2.1

/-- Razlaga 6, Ustno vprašanje 3: za f(x) = (x − 2)² je f > 0 na ℝ ∖ {2}, f ≥ 0 povsod, f < 0 nikoli, množica rešitev f ≤ 0 je {2}.
trditev: MAT-SS-2/kvadratna-neenacba#primer-x-2
besedilo: »Za $f(x) = (x - 2)^2$ dobimo: $f(x) > 0$ za $x \in \mathbb{R} \setminus \{2\}$, $f(x) \ge 0$ za vse $x \in \mathbb{R}$, $f(x) < 0$ nima rešitve ($\emptyset$), $f(x) \le 0$ pa velja le za $x = 2$, torej je rešitev $\{2\}$.« -/
theorem primer_x_2 : {x : ℝ | 0 < (x - 2) ^ 2} = univ \ {2} ∧ {x : ℝ | 0 ≤ (x - 2) ^ 2} = univ ∧
    {x : ℝ | (x - 2) ^ 2 < 0} = ∅ ∧ {x : ℝ | (x - 2) ^ 2 ≤ 0} = {2} := by
  have h := fun x : ℝ => dvojna_nicla 1 2 x one_pos
  simp only [one_mul] at h
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext x
  · simp [(h x).1]
  · simp [(h x).2.1]
  · simp [(h x).2.2.1]
  · simp [sub_eq_zero]

/-- Razlaga 7, Povzetek, Ponovitev, Ustno vprašanje 2 (D < 0): izraz ax² + bx + c ima za vse x predznak koeficienta a.
trditev: MAT-SS-2/kvadratna-neenacba#d-neg-predznak
besedilo: »Pri $D < 0$ ima $ax^2 + bx + c$ za vse $x$ predznak koeficienta $a$.« -/
theorem D_neg_predznak (a b c : ℝ) (hD : b ^ 2 - 4 * a * c < 0) :
    (0 < a → ∀ x, 0 < a * x ^ 2 + b * x + c) ∧ (a < 0 → ∀ x, a * x ^ 2 + b * x + c < 0) := by
  have key : ∀ x, 4 * a * (a * x ^ 2 + b * x + c) = (2 * a * x + b) ^ 2 - (b ^ 2 - 4 * a * c) :=
    fun x => by ring
  have hp : ∀ x, 0 < 4 * a * (a * x ^ 2 + b * x + c) := fun x => by
    rw [key]; nlinarith [sq_nonneg (2 * a * x + b)]
  refine ⟨fun ha x => ?_, fun ha x => ?_⟩
  · by_contra h
    push Not at h
    nlinarith [hp x, mul_nonpos_of_nonneg_of_nonpos (by linarith : (0 : ℝ) ≤ 4 * a) h]
  · by_contra h
    push Not at h
    nlinarith [hp x, mul_nonpos_of_nonpos_of_nonneg (by linarith : 4 * a ≤ 0) h]
/-- Predpostavka `D_neg_predznak` se da izpolniti (x² + 1). -/
example : ∀ x : ℝ, 0 < 1 * x ^ 2 + 0 * x + 1 := (D_neg_predznak 1 0 1 (by norm_num)).1 one_pos

/-- Ustno vprašanje 2, Bolj natančno: ax² + bx + c = a[(x + b/(2a))² − D/(4a²)] (a ≠ 0), in pri D < 0 je
oglati oklepaj pozitiven (kvadrat ≥ 0, −D/(4a²) > 0).
trditev: MAT-SS-2/kvadratna-neenacba#temenska-d
besedilo: »Z dopolnjevanjem do popolnega kvadrata zapišemo $ax^2 + bx + c = a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{D}{4a^2}\right]$. Prvi člen v oglatem oklepaju je kvadrat in zato ni negativen. Pri $D < 0$ je drugi člen $-\frac{D}{4a^2}$ pozitiven, zato je ves oglati oklepaj pozitiven za vsak $x$.« -/
theorem temenska_D (a b c x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + b * x + c = a * ((x + b / (2 * a)) ^ 2 - (b ^ 2 - 4 * a * c) / (4 * a ^ 2)) ∧
      (b ^ 2 - 4 * a * c < 0 → 0 < -(b ^ 2 - 4 * a * c) / (4 * a ^ 2) ∧ 0 < (x + b / (2 * a)) ^ 2 - (b ^ 2 - 4 * a * c) / (4 * a ^ 2)) := by
  refine ⟨by field_simp; ring, fun hD => ?_⟩
  have h1 : 0 < -(b ^ 2 - 4 * a * c) / (4 * a ^ 2) := div_pos (by linarith) (by positivity)
  refine ⟨h1, ?_⟩
  have h2 : 0 ≤ (x + b / (2 * a)) ^ 2 := sq_nonneg _
  rw [neg_div] at h1
  linarith
/-- Predpostavka `temenska_D` se da izpolniti (a = 1). -/
example : (1 : ℝ) * 0 ^ 2 + 0 * 0 + 1 = 1 * ((0 + 0 / (2 * 1)) ^ 2 - (0 ^ 2 - 4 * 1 * 1) / (4 * 1 ^ 2)) :=
  (temenska_D 1 0 1 0 one_ne_zero).1

/-- Razlaga 8, premisli: pri a > 0 in x₁ < x₂ rešitev f(x) > 0 ni en sam neomejen interval (ni enaka nobenemu (t, ∞) ali (−∞, t)).
trditev: MAT-SS-2/kvadratna-neenacba#ni-en-interval
besedilo: »Njena kraka se na obeh straneh dvigata v neskončnost, zato je nad osjo levo od $x_1$ in desno od $x_2$, torej na dveh ločenih kosih.« -/
theorem ni_en_interval (a x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) (t : ℝ) :
    {x | 0 < a * (x - x₁) * (x - x₂)} ≠ Ioi t ∧ {x | 0 < a * (x - x₁) * (x - x₂)} ≠ Iio t := by
  constructor
  · intro h
    have m1 : x₁ - 1 ∈ {x | 0 < a * (x - x₁) * (x - x₂)} :=
      (med_nicla a x₁ x₂ (x₁ - 1) ha h12).1.2 (Or.inl (by linarith))
    rw [h] at m1
    have m2 : x₁ ∈ Ioi t := mem_Ioi.2 (lt_trans (mem_Ioi.1 m1) (by linarith))
    rw [← h] at m2
    simp at m2
  · intro h
    have m1 : x₂ + 1 ∈ {x | 0 < a * (x - x₁) * (x - x₂)} :=
      (med_nicla a x₁ x₂ (x₂ + 1) ha h12).1.2 (Or.inr (by linarith))
    rw [h] at m1
    have m2 : x₂ ∈ Iio t := mem_Iio.2 (lt_trans (by linarith) (mem_Iio.1 m1))
    rw [← h] at m2
    simp at m2
/-- Predpostavke `ni_en_interval` se dajo izpolniti (a = 1, ničli 0 in 1). -/
example : {x : ℝ | 0 < 1 * (x - 0) * (x - 1)} ≠ Ioi 0 := (ni_en_interval 1 0 1 one_pos one_pos 0).1

/-- Bolj natančno: x₁ < x₂ sta ničli funkcije ax² + bx + c natanko tedaj, ko se razcepi v a(x − x₁)(x − x₂).
trditev: MAT-SS-2/kvadratna-neenacba#razcep-pogoj
besedilo: »Če ima $f(x) = ax^2 + bx + c$ realni ničli $x_1 < x_2$, ga lahko razcepimo:« -/
theorem razcep_pogoj (a b c x₁ x₂ : ℝ) (h12 : x₁ < x₂) : (a * x₁ ^ 2 + b * x₁ + c = 0 ∧ a * x₂ ^ 2 + b * x₂ + c = 0) ↔
    ∀ x, a * x ^ 2 + b * x + c = a * (x - x₁) * (x - x₂) :=
  ⟨fun h => razcep a b c x₁ x₂ h12 h.1 h.2, fun h => ⟨by rw [h]; ring, by rw [h]; ring⟩⟩
/-- Predpostavka trditve `razcep_pogoj` se da izpolniti. -/
example := razcep_pogoj 1 (-1) (-6) (-2) 3 (by norm_num)

/-- Bolj natančno, tabela predznakov: predznaka faktorjev, produkta (x − x₁)(x − x₂) in izraza a(x − x₁)(x − x₂)
na vseh treh delih osi za a > 0 (+, −, +) in a < 0 (−, +, −).
trditev: MAT-SS-2/kvadratna-neenacba#tabela-predznakov
besedilo: »Faktor $x - x_1$ je negativen za $x < x_1$ in pozitiven za $x > x_1$, podobno $x - x_2$. Za $x < x_1$ sta oba faktorja negativna, njun produkt je pozitiven; za $x_1 < x < x_2$ je produkt negativen; za $x > x_2$ je spet pozitiven. Pomnožimo z $a$: pri $a > 0$ dobimo predznake $+, -, +$, pri $a < 0$ pa $-, +, -$.« -/
theorem tabela_predznakov (a x₁ x₂ x : ℝ) (h12 : x₁ < x₂) : ((x - x₁ < 0 ↔ x < x₁) ∧ (0 < x - x₁ ↔ x₁ < x)) ∧
    ((x - x₂ < 0 ↔ x < x₂) ∧ (0 < x - x₂ ↔ x₂ < x)) ∧ (x < x₁ → x - x₁ < 0 ∧ x - x₂ < 0 ∧ 0 < (x - x₁) * (x - x₂)) ∧
    (x₁ < x ∧ x < x₂ → (x - x₁) * (x - x₂) < 0) ∧ (x₂ < x → 0 < (x - x₁) * (x - x₂)) ∧
    (0 < a → (x < x₁ → 0 < a * (x - x₁) * (x - x₂)) ∧ (x₁ < x ∧ x < x₂ → a * (x - x₁) * (x - x₂) < 0) ∧
      (x₂ < x → 0 < a * (x - x₁) * (x - x₂))) ∧
    (a < 0 → (x < x₁ → a * (x - x₁) * (x - x₂) < 0) ∧ (x₁ < x ∧ x < x₂ → 0 < a * (x - x₁) * (x - x₂)) ∧
      (x₂ < x → a * (x - x₁) * (x - x₂) < 0)) := by
  have h := med_iz (L := (x - x₁) * (x - x₂)) (x := x) one_pos h12 (by ring)
  refine ⟨⟨sub_neg, sub_pos⟩, ⟨sub_neg, sub_pos⟩, fun g => ⟨by linarith, by linarith, h.1.2 (Or.inl g)⟩, h.2.2.1.2,
    fun g => h.1.2 (Or.inr g), fun ha => ?_, fun ha => ?_⟩
  · have k := med_nicla a x₁ x₂ x ha h12
    exact ⟨fun g => k.1.2 (Or.inl g), k.2.2.1.2, fun g => k.1.2 (Or.inr g)⟩
  · have k := med_nicla_neg a x₁ x₂ x ha h12
    exact ⟨fun g => k.2.2.1.2 (Or.inl g), k.1.2, fun g => k.2.2.1.2 (Or.inr g)⟩
/-- Predpostavke trditve `tabela_predznakov` se dajo izpolniti (a = 1 in a = −1, x v vseh treh delih). -/
example := And.intro ((tabela_predznakov 1 0 1 (-1) one_pos).2.2.1 (by norm_num)) (And.intro
  ((tabela_predznakov (-1) 0 1 0.5 one_pos).2.2.2.2.2.2 (by norm_num)) ((tabela_predznakov 1 0 1 2 one_pos).2.2.2.2.1 (by norm_num)))

/-- Razlaga 3: rešitev neenačbe z ≥ (≤) je rešitev stroge neenačbe, ki ji dodamo ničle.
trditev: MAT-SS-2/kvadratna-neenacba#dodamo-nicle
besedilo: »Pri neenačbah z $\ge$ in $\le$ dodamo še točke, kjer graf os $x$ seka ali se je dotakne, torej ničle.« -/
theorem dodamo_nicle (a b c : ℝ) : {x | 0 ≤ a * x ^ 2 + b * x + c} = {x | 0 < a * x ^ 2 + b * x + c} ∪ {x | a * x ^ 2 + b * x + c = 0} ∧
    {x | a * x ^ 2 + b * x + c ≤ 0} = {x | a * x ^ 2 + b * x + c < 0} ∪ {x | a * x ^ 2 + b * x + c = 0} := by
  refine ⟨?_, ?_⟩ <;> ext x
  · exact (le_iff_lt_or_eq (a := (0 : ℝ))).trans (or_congr Iff.rfl eq_comm)
  · exact le_iff_lt_or_eq (a := a * x ^ 2 + b * x + c)

/-- Razlaga 4, korak 2 (tudi obrazec v primerih in Ponovitvi): za a ≠ 0 in D = b² − 4ac ≥ 0 so ničle natanko (−b ± √D)/(2a).
trditev: MAT-SS-2/kvadratna-neenacba#obrazec
besedilo: »x_{1,2} = \dfrac{-b \pm \sqrt{D}}{2a}« -/
theorem obrazec (a b c x : ℝ) (ha : a ≠ 0) (hD : 0 ≤ b ^ 2 - 4 * a * c) : a * x ^ 2 + b * x + c = 0 ↔
    x = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) ∨ x = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) :=
  nicli_iz ha (razcep_s a b c _ x ha (Real.sq_sqrt hD))
/-- Predpostavki trditve `obrazec` se dasta izpolniti (x² − x − 6). -/
example := obrazec 1 (-1) (-6) 3 one_ne_zero (by norm_num)

/-- Povzetek: množica ničel je {(−b − √D)/(2a), (−b + √D)/(2a)}, če je D ≥ 0, sicer je prazna.
trditev: MAT-SS-2/kvadratna-neenacba#obrazec-povzetek
besedilo: »x_{1,2} = \frac{-b \pm \sqrt{D}}{2a}« -/
theorem obrazec_povzetek (a b c : ℝ) (ha : a ≠ 0) : (0 ≤ b ^ 2 - 4 * a * c → {x | a * x ^ 2 + b * x + c = 0} =
      {(-b - √(b ^ 2 - 4 * a * c)) / (2 * a), (-b + √(b ^ 2 - 4 * a * c)) / (2 * a)}) ∧
    (b ^ 2 - 4 * a * c < 0 → {x | a * x ^ 2 + b * x + c = 0} = ∅) := by
  refine ⟨fun hD => Set.ext fun x => obrazec a b c x ha hD, fun hD => eq_empty_iff_forall_notMem.2 fun x hx => ?_⟩
  have hx' : a * x ^ 2 + b * x + c = 0 := hx
  have h : (2 * a * x + b) ^ 2 = b ^ 2 - 4 * a * c := by linear_combination 4 * a * hx'
  linarith [sq_nonneg (2 * a * x + b)]
/-- Predpostavke trditve `obrazec_povzetek` se dajo izpolniti (x² − x − 6 in x² + 1). -/
example := And.intro ((obrazec_povzetek 1 (-1) (-6) one_ne_zero).1 (by norm_num)) ((obrazec_povzetek 1 0 1 one_ne_zero).2 (by norm_num))

/-- Razlaga 4, korak 3: pri a > 0 gresta oba kraka parabole v ∞ (odprta navzgor), pri a < 0 v −∞ (odprta navzdol).
trditev: MAT-SS-2/kvadratna-neenacba#odprtost
besedilo: »po predznaku $a$ ugotovi, ali je parabola odprta navzgor ($a > 0$) ali navzdol ($a < 0$)« -/
theorem odprtost (a b c : ℝ) : (0 < a → Filter.Tendsto (fun x => a * x ^ 2 + b * x + c) Filter.atTop Filter.atTop ∧
      Filter.Tendsto (fun x => a * x ^ 2 + b * x + c) Filter.atBot Filter.atTop) ∧
    (a < 0 → Filter.Tendsto (fun x => a * x ^ 2 + b * x + c) Filter.atTop Filter.atBot ∧
      Filter.Tendsto (fun x => a * x ^ 2 + b * x + c) Filter.atBot Filter.atBot) := by
  have key : ∀ a b c : ℝ, 0 < a → Filter.Tendsto (fun x => a * x ^ 2 + b * x + c) Filter.atTop Filter.atTop ∧
      Filter.Tendsto (fun x => a * x ^ 2 + b * x + c) Filter.atBot Filter.atTop := fun a b c ha => by
    have e : (fun x => a * x ^ 2 + b * x + c) = fun x : ℝ => x * (a * x + b) + c := by ext x; ring
    rw [e]
    exact ⟨Filter.tendsto_atTop_add_const_right _ c (Filter.tendsto_id.atTop_mul_atTop₀
        (Filter.tendsto_atTop_add_const_right _ b (Filter.tendsto_id.const_mul_atTop ha))),
      Filter.tendsto_atTop_add_const_right _ c (Filter.tendsto_id.atBot_mul_atBot₀
        (Filter.tendsto_atBot_add_const_right _ b (Filter.tendsto_id.const_mul_atBot ha)))⟩
  refine ⟨key a b c, fun ha => ?_⟩
  have e : (fun x => a * x ^ 2 + b * x + c) = fun x : ℝ => -(-a * x ^ 2 + -b * x + -c) := by ext x; ring
  rw [e]
  have k := key (-a) (-b) (-c) (by linarith)
  exact ⟨Filter.tendsto_neg_atTop_atBot.comp k.1, Filter.tendsto_neg_atTop_atBot.comp k.2⟩
/-- Predpostavki trditve `odprtost` se dasta izpolniti (a = 1 in a = −25). -/
example := And.intro ((odprtost 1 (-1) (-6)).1 one_pos) ((odprtost (-25) 0 400).2 (by norm_num))

/-- Razlaga 4, korak 5: ničla r ne reši nobene stroge neenačbe, reši pa obe nestrogi.
trditev: MAT-SS-2/kvadratna-neenacba#oklepaji
besedilo: »Pri strogem neenačaju ($>$, $<$) ničle **niso** del rešitve (okrogli oklepaj), pri nestrogem ($\ge$, $\le$) **so** (oglati oklepaj).« -/
theorem oklepaji (a b c r : ℝ) (h : a * r ^ 2 + b * r + c = 0) :
    (r ∉ {x | 0 < a * x ^ 2 + b * x + c} ∧ r ∉ {x | a * x ^ 2 + b * x + c < 0}) ∧
    r ∈ {x | 0 ≤ a * x ^ 2 + b * x + c} ∧ r ∈ {x | a * x ^ 2 + b * x + c ≤ 0} :=
  ⟨⟨h.not_gt, h.not_lt⟩, h.ge, h.le⟩
/-- Predpostavka trditve `oklepaji` se da izpolniti (3 je ničla x² − x − 6). -/
example := oklepaji 1 (-1) (-6) 3 (by norm_num)

/-- Razlaga 5: za a > 0 in D > 0 sta x₁ = (−b − √D)/(2a) < x₂ = (−b + √D)/(2a) ničli, med njima je graf pod osjo, zunaj njiju pa nad osjo.
trditev: MAT-SS-2/kvadratna-neenacba#razlaga5
besedilo: »seka os $x$ v ničlah $x_1 < x_2$. Med ničlama je pod osjo, zunaj njiju pa nad osjo« -/
theorem razlaga5 (a b c : ℝ) (ha : 0 < a) (hD : 0 < b ^ 2 - 4 * a * c) : ∃ x₁ x₂, x₁ = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) ∧
    x₂ = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ∧ x₁ < x₂ ∧ (∀ x, a * x ^ 2 + b * x + c = 0 ↔ x = x₁ ∨ x = x₂) ∧
    (∀ x, a * x ^ 2 + b * x + c < 0 ↔ x₁ < x ∧ x < x₂) ∧ ∀ x, 0 < a * x ^ 2 + b * x + c ↔ x < x₁ ∨ x₂ < x := by
  have h := vrstni_red a b _ ha (Real.sqrt_pos.2 hD)
  have e := fun x => razcep_s a b c _ x ha.ne' (Real.sq_sqrt hD.le)
  exact ⟨_, _, rfl, rfl, h, fun x => nicli_iz ha.ne' (e x), fun x => (med_iz ha h (e x)).2.2.1, fun x => (med_iz ha h (e x)).1⟩
/-- Predpostavki trditve `razlaga5` se dasta izpolniti (x² − x − 6). -/
example := razlaga5 1 (-1) (-6) one_pos (by norm_num)

/-- Razlaga 5, Povzetek (tabela): za a > 0 in ničli x₁ < x₂ je rešitev f(x) > 0 množica (−∞, x₁) ∪ (x₂, ∞).
trditev: MAT-SS-2/kvadratna-neenacba#tabela-vecje
besedilo: »| $f(x) > 0$ | $(-\infty, x_1) \cup (x_2, \infty)$ |« -/
theorem tabela_vecje (a b c x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) : {x | 0 < a * x ^ 2 + b * x + c} = Iio x₁ ∪ Ioi x₂ :=
  Set.ext fun x => (med_iz ha h12 (razcep a b c x₁ x₂ h12 h1 h2 x)).1
/-- Predpostavke trditve `tabela_vecje` se dajo izpolniti. -/
example := tabela_vecje 1 (-1) (-6) (-2) 3 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5 (tabela): za a > 0 in ničli x₁ < x₂ je rešitev f(x) ≥ 0 množica (−∞, x₁] ∪ [x₂, ∞).
trditev: MAT-SS-2/kvadratna-neenacba#tabela-vecje-enako
besedilo: »| $f(x) \ge 0$ | $(-\infty, x_1] \cup [x_2, \infty)$ |« -/
theorem tabela_vecje_enako (a b c x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) : {x | 0 ≤ a * x ^ 2 + b * x + c} = Iic x₁ ∪ Ici x₂ :=
  Set.ext fun x => (med_iz ha h12 (razcep a b c x₁ x₂ h12 h1 h2 x)).2.1
/-- Predpostavke trditve `tabela_vecje_enako` se dajo izpolniti. -/
example := tabela_vecje_enako 1 (-1) (-6) (-2) 3 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5, Povzetek (tabela): za a > 0 in ničli x₁ < x₂ je rešitev f(x) < 0 interval (x₁, x₂).
trditev: MAT-SS-2/kvadratna-neenacba#tabela-manjse
besedilo: »| $f(x) < 0$ | $(x_1, x_2)$ |« -/
theorem tabela_manjse (a b c x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) : {x | a * x ^ 2 + b * x + c < 0} = Ioo x₁ x₂ :=
  Set.ext fun x => (med_iz ha h12 (razcep a b c x₁ x₂ h12 h1 h2 x)).2.2.1
/-- Predpostavke trditve `tabela_manjse` se dajo izpolniti. -/
example := tabela_manjse 1 (-1) (-6) (-2) 3 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5 (tabela): za a > 0 in ničli x₁ < x₂ je rešitev f(x) ≤ 0 interval [x₁, x₂].
trditev: MAT-SS-2/kvadratna-neenacba#tabela-manjse-enako
besedilo: »| $f(x) \le 0$ | $[x_1, x_2]$ |« -/
theorem tabela_manjse_enako (a b c x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0)
    (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) : {x | a * x ^ 2 + b * x + c ≤ 0} = Icc x₁ x₂ :=
  Set.ext fun x => (med_iz ha h12 (razcep a b c x₁ x₂ h12 h1 h2 x)).2.2.2
/-- Predpostavke trditve `tabela_manjse_enako` se dajo izpolniti. -/
example := tabela_manjse_enako 1 (-1) (-6) (-2) 3 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 7 (D < 0): za a > 0 rešijo f(x) > 0 in f(x) ≥ 0 vsa realna števila, f(x) < 0 in f(x) ≤ 0 pa nobeno; za
a < 0 je obratno. Ničel ni.
trditev: MAT-SS-2/kvadratna-neenacba#d-neg-mnozice
besedilo: »Parabola nima realnih ničel in osi $x$ ne doseže. Pri $a > 0$ je ves graf nad osjo, zato je $f(x) > 0$ (in $f(x) \ge 0$) izpolnjena za vse $x \in \mathbb{R}$, neenačbi $f(x) < 0$ in $f(x) \le 0$ pa nimata rešitve. Pri $a < 0$ je ravno obratno.« -/
theorem D_neg_mnozice (a b c : ℝ) (hD : b ^ 2 - 4 * a * c < 0) : {x | a * x ^ 2 + b * x + c = 0} = ∅ ∧
    (0 < a → {x | 0 < a * x ^ 2 + b * x + c} = univ ∧ {x | 0 ≤ a * x ^ 2 + b * x + c} = univ ∧
      {x | a * x ^ 2 + b * x + c < 0} = ∅ ∧ {x | a * x ^ 2 + b * x + c ≤ 0} = ∅) ∧
    (a < 0 → {x | 0 < a * x ^ 2 + b * x + c} = ∅ ∧ {x | 0 ≤ a * x ^ 2 + b * x + c} = ∅ ∧
      {x | a * x ^ 2 + b * x + c < 0} = univ ∧ {x | a * x ^ 2 + b * x + c ≤ 0} = univ) := by
  have k := D_neg_predznak a b c hD
  refine ⟨eq_empty_iff_forall_notMem.2 fun x (hx : a * x ^ 2 + b * x + c = 0) => ?_, fun ha => ?_, fun ha => ?_⟩
  · have h : (2 * a * x + b) ^ 2 = b ^ 2 - 4 * a * c := by linear_combination 4 * a * hx
    linarith [sq_nonneg (2 * a * x + b)]
  · have p := k.1 ha
    exact ⟨eq_univ_of_forall p, eq_univ_of_forall fun x => (p x).le, eq_empty_iff_forall_notMem.2 fun x => (p x).not_gt,
      eq_empty_iff_forall_notMem.2 fun x => (p x).not_ge⟩
  · have p := k.2 ha
    exact ⟨eq_empty_iff_forall_notMem.2 fun x => (p x).not_gt, eq_empty_iff_forall_notMem.2 fun x => (p x).not_ge,
      eq_univ_of_forall p, eq_univ_of_forall fun x => (p x).le⟩
/-- Predpostavke trditve `D_neg_mnozice` se dajo izpolniti (x² + 1 in −x² − 1). -/
example := And.intro ((D_neg_mnozice 1 0 1 (by norm_num)).2.1 one_pos) ((D_neg_mnozice (-1) 0 (-1) (by norm_num)).2.2 (by norm_num))

/-- Povzetek: točka (x, y) grafa funkcije f leži nad osjo x (y > 0) natanko tedaj, ko je f(x) > 0, in pod osjo x
(y < 0) natanko tedaj, ko je f(x) < 0.
trditev: MAT-SS-2/kvadratna-neenacba#nad-pod-osjo
besedilo: »$f(x) > 0$: graf nad osjo $x$; $f(x) < 0$: graf pod osjo $x$.« -/
theorem nad_pod_osjo (a b c x y : ℝ) (h : (x, y) ∈ {P : ℝ × ℝ | P.2 = a * P.1 ^ 2 + b * P.1 + c}) :
    (0 < y ↔ 0 < a * x ^ 2 + b * x + c) ∧ (y < 0 ↔ a * x ^ 2 + b * x + c < 0) := by
  have h' : y = a * x ^ 2 + b * x + c := h
  rw [h']; exact ⟨Iff.rfl, Iff.rfl⟩
/-- Predpostavka trditve `nad_pod_osjo` se da izpolniti (točka (4, 6) na grafu x² − x − 6). -/
example := nad_pod_osjo 1 (-1) (-6) 4 6 (show (6 : ℝ) = _ by norm_num)

/-- Povzetek: pri strogem neenačaju (a > 0, ničli x₁ < x₂) sta rešitvi (x₁, x₂) in (−∞, x₁) ∪ (x₂, ∞), ničli nista v nobeni od njiju.
trditev: MAT-SS-2/kvadratna-neenacba#strog
besedilo: »**Strog** neenačaj ($<$, $>$): ničle izključiš, oklepaj $(\;)$.« -/
theorem strog (a b c x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0) (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) :
    ({x | a * x ^ 2 + b * x + c < 0} = Ioo x₁ x₂ ∧ x₁ ∉ Ioo x₁ x₂ ∧ x₂ ∉ Ioo x₁ x₂) ∧
    {x | 0 < a * x ^ 2 + b * x + c} = Iio x₁ ∪ Ioi x₂ ∧ x₁ ∉ Iio x₁ ∪ Ioi x₂ ∧ x₂ ∉ Iio x₁ ∪ Ioi x₂ :=
  ⟨⟨tabela_manjse a b c x₁ x₂ ha h12 h1 h2, by simp, by simp⟩, tabela_vecje a b c x₁ x₂ ha h12 h1 h2, by simp [h12.le], by simp [h12.le]⟩
/-- Predpostavke trditve `strog` se dajo izpolniti. -/
example := strog 1 (-1) (-6) (-2) 3 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pri nestrogem neenačaju (a > 0, ničli x₁ < x₂) sta rešitvi [x₁, x₂] in (−∞, x₁] ∪ [x₂, ∞), ničli sta v obeh.
trditev: MAT-SS-2/kvadratna-neenacba#nestrog
besedilo: »**Nestrog** neenačaj ($\le$, $\ge$): ničle vključiš, oklepaj $[\;]$.« -/
theorem nestrog (a b c x₁ x₂ : ℝ) (ha : 0 < a) (h12 : x₁ < x₂) (h1 : a * x₁ ^ 2 + b * x₁ + c = 0) (h2 : a * x₂ ^ 2 + b * x₂ + c = 0) :
    ({x | a * x ^ 2 + b * x + c ≤ 0} = Icc x₁ x₂ ∧ x₁ ∈ Icc x₁ x₂ ∧ x₂ ∈ Icc x₁ x₂) ∧
    {x | 0 ≤ a * x ^ 2 + b * x + c} = Iic x₁ ∪ Ici x₂ ∧ x₁ ∈ Iic x₁ ∪ Ici x₂ ∧ x₂ ∈ Iic x₁ ∪ Ici x₂ :=
  ⟨⟨tabela_manjse_enako a b c x₁ x₂ ha h12 h1 h2, by simp [h12.le], by simp [h12.le]⟩,
    tabela_vecje_enako a b c x₁ x₂ ha h12 h1 h2, by simp, by simp⟩
/-- Predpostavke trditve `nestrog` se dajo izpolniti. -/
example := nestrog 1 (-1) (-6) (-2) 3 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Ponovitev: za a > 0 in D > 0 je f(x) < 0 natanko za x ∈ (x₁, x₂), x₁,₂ = (−b ∓ √D)/(2a).
trditev: MAT-SS-2/kvadratna-neenacba#ponovitev-manjse
besedilo: »$a > 0$, $D > 0$: $f(x) < 0$ za $x \in (x_1, x_2)$« -/
theorem ponovitev_manjse (a b c : ℝ) (ha : 0 < a) (hD : 0 < b ^ 2 - 4 * a * c) : {x | a * x ^ 2 + b * x + c < 0} =
    Ioo ((-b - √(b ^ 2 - 4 * a * c)) / (2 * a)) ((-b + √(b ^ 2 - 4 * a * c)) / (2 * a)) := by
  obtain ⟨_, _, rfl, rfl, _, _, h, _⟩ := razlaga5 a b c ha hD
  exact Set.ext h
/-- Predpostavki trditve `ponovitev_manjse` se dasta izpolniti. -/
example := ponovitev_manjse 1 (-1) (-6) one_pos (by norm_num)

/-- Ponovitev: za a > 0 in D > 0 je f(x) > 0 natanko zunaj [x₁, x₂], x₁,₂ = (−b ∓ √D)/(2a).
trditev: MAT-SS-2/kvadratna-neenacba#ponovitev-vecje
besedilo: »$a > 0$, $D > 0$: $f(x) > 0$ zunaj $[x_1, x_2]$« -/
theorem ponovitev_vecje (a b c : ℝ) (ha : 0 < a) (hD : 0 < b ^ 2 - 4 * a * c) : {x | 0 < a * x ^ 2 + b * x + c} =
    (Icc ((-b - √(b ^ 2 - 4 * a * c)) / (2 * a)) ((-b + √(b ^ 2 - 4 * a * c)) / (2 * a)))ᶜ := by
  obtain ⟨_, _, rfl, rfl, _, _, _, h⟩ := razlaga5 a b c ha hD
  refine Set.ext fun x => (h x).trans ?_
  rw [mem_compl_iff, mem_Icc, not_and_or, not_le, not_le]
/-- Predpostavki trditve `ponovitev_vecje` se dasta izpolniti. -/
example := ponovitev_vecje 1 (-1) (-6) one_pos (by norm_num)

/-- Ponovitev: pri D < 0 je predznak f(x) za vse x enak predznaku a.
trditev: MAT-SS-2/kvadratna-neenacba#ponovitev-predznak
besedilo: »$D < 0$: $f(x)$ ima za vse $x$ predznak $a$« -/
theorem ponovitev_predznak (a b c : ℝ) (hD : b ^ 2 - 4 * a * c < 0) (x : ℝ) : SignType.sign (a * x ^ 2 + b * x + c) = SignType.sign a := by
  have k := D_neg_predznak a b c hD
  rcases lt_trichotomy a 0 with ha | rfl | ha
  · rw [sign_neg ha, sign_neg (k.2 ha x)]
  · nlinarith [sq_nonneg b]
  · rw [sign_pos ha, sign_pos (k.1 ha x)]
/-- Predpostavka trditve `ponovitev_predznak` se da izpolniti. -/
example := ponovitev_predznak (-1) 0 (-1) (by norm_num) 5

/-- Bolj natančno: temenska oblika z diskriminanto za vsak a ≠ 0 in vse x; pri D < 0 je a krat pozitivno število.
trditev: MAT-SS-2/kvadratna-neenacba#temenska-oblika-d
besedilo: »a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{D}{4a^2}\right]« -/
theorem temenska_oblika_D (a b c : ℝ) (ha : a ≠ 0) : ∀ x, a * x ^ 2 + b * x + c =
    a * ((x + b / (2 * a)) ^ 2 - (b ^ 2 - 4 * a * c) / (4 * a ^ 2)) := fun x => (temenska_D a b c x ha).1
/-- Predpostavka trditve `temenska_oblika_D` se da izpolniti. -/
example := temenska_oblika_D 2 1 (-6) two_ne_zero

/-- Z analogijo: za a > 0 je pod gladino (f < 0) le odsek med ničlama. Dvig za k spremeni D v D − 4ak: ko je D = 0, ni
pod gladino nič, na gladini pa le ena točka (teme −b/(2a)); ko je D < 0, je vse nad gladino.
trditev: MAT-SS-2/kvadratna-neenacba#analogija-dolina
besedilo: »Pod vodo je torej le odsek med ničlama, vse levo in desno je suho. Če dolino dvigneš tako, da se dno ravno dotakne gladine ($D = 0$), ni pod vodo nič; na gladini je le ena točka, dno. Če jo dvigneš še više ($D < 0$), je vsa pokrajina nad vodo.« -/
theorem analogija_dolina (a b c k : ℝ) (ha : 0 < a) : (∀ x₁ x₂, x₁ < x₂ → a * x₁ ^ 2 + b * x₁ + c = 0 →
      a * x₂ ^ 2 + b * x₂ + c = 0 → {x | a * x ^ 2 + b * x + c < 0} = Ioo x₁ x₂) ∧
    (4 * a * k = b ^ 2 - 4 * a * c → {x | a * x ^ 2 + b * x + (c + k) < 0} = ∅ ∧ {x | a * x ^ 2 + b * x + (c + k) = 0} = {-b / (2 * a)}) ∧
    (b ^ 2 - 4 * a * c < 4 * a * k → {x | 0 < a * x ^ 2 + b * x + (c + k)} = univ) := by
  refine ⟨fun x₁ x₂ => tabela_manjse a b c x₁ x₂ ha, fun hk => ?_, fun hk => ((D_neg_mnozice a b (c + k) (by linarith)).2.1 ha).1⟩
  have e : ∀ x, a * x ^ 2 + b * x + (c + k) = a * (x - -b / (2 * a)) ^ 2 := fun x => by
    have : k = (b ^ 2 - 4 * a * c) / (4 * a) := by field_simp; linarith
    rw [this]; field_simp; ring
  refine ⟨eq_empty_iff_forall_notMem.2 fun x (hx : _ < _) => ?_, Set.ext fun x => ?_⟩
  · rw [e] at hx; exact (dvojna_nicla a _ x ha).2.2.1 hx
  · show a * x ^ 2 + b * x + (c + k) = 0 ↔ x = -b / (2 * a)
    rw [e]; simp [ha.ne', sub_eq_zero]
/-- Predpostavke trditve `analogija_dolina` se dajo izpolniti (x² − 4x + 3, dvig za 1 in za 2). -/
example := And.intro ((analogija_dolina 1 (-4) 3 0 one_pos).1 1 3 (by norm_num) (by norm_num) (by norm_num)) (And.intro
  ((analogija_dolina 1 (-4) 3 1 one_pos).2.1 (by norm_num)) ((analogija_dolina 1 (-4) 3 2 one_pos).2.2 (by norm_num)))

/-! ## Prelaz iz uvoda in Razlaga 1 -/

/-- Zakaj se tega učimo, Razlaga 1: 1600 − 25x² > 1200 ⇔ 400 − 25x² > 0 ⇔ x² < 16 ⇔ |x| < 4 ⇔ −4 < x < 4
(√(x²) = |x|); odsek je dolg 4 − (−4) = 8 km.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz
besedilo: »Rešitev je $x \in (-4, 4)$: nad snežno mejo je $8\,\text{km}$ ceste, po štiri na vsaki strani vrha. Sošolec je pozabil, da je $\sqrt{x^2} = |x|$. Iz $x^2 < 16$ sledi $|x| < 4$, torej $-4 < x < 4$, ne le $x < 4$.« -/
theorem prelaz (x : ℝ) : (1600 - 25 * x ^ 2 > 1200 ↔ 400 - 25 * x ^ 2 > 0) ∧
    (400 - 25 * x ^ 2 > 0 ↔ x ^ 2 < 16) ∧ Real.sqrt (x ^ 2) = |x| ∧ (x ^ 2 < 16 ↔ |x| < 4) ∧
    (|x| < 4 ↔ -4 < x ∧ x < 4) ∧ (4 : ℝ) - (-4) = 8 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith,
    Real.sqrt_sq_eq_abs x, ?_, abs_lt, by norm_num⟩
  rw [show (16 : ℝ) = 4 ^ 2 by norm_num, sq_lt_sq, abs_of_pos (by norm_num : (0 : ℝ) < 4)]

/-- Zakaj se tega učimo: sošolčev »x < 4« je napačen: x = −6 zadošča x < 4, a h(−6) = 700 < 1200.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-napaka
besedilo: »Po tem rezultatu pa bi bila nad snežno mejo tudi točka $x = -6$, šest kilometrov zahodno od prelaza. Tam je cesta na višini $h(-6) = 700\,\text{m}$, globoko pod mejo.« -/
theorem prelaz_napaka : (-6 : ℝ) < 4 ∧ 1600 - 25 * (-6 : ℝ) ^ 2 = 700 ∧ (700 : ℝ) < 1200 := by norm_num

/-- Razlaga 1 (tabela): f(−5) = −225 < 0, f(0) = 400 > 0, f(5) = −225 < 0 za f(x) = 400 − 25x²; ničli ±4.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-tabela
besedilo: »| $x < -4$ | $f(-5) = -225 < 0$ | | $-4 < x < 4$ | $f(0) = 400 > 0$ | | $x > 4$ | $f(5) = -225 < 0$ |« -/
theorem prelaz_tabela : 400 - 25 * (-5 : ℝ) ^ 2 = -225 ∧ 400 - 25 * (0 : ℝ) ^ 2 = 400 ∧
    400 - 25 * (5 : ℝ) ^ 2 = -225 ∧ ∀ x : ℝ, 400 - 25 * x ^ 2 = 0 ↔ x = -4 ∨ x = 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x => ?_⟩
  have e : 400 - 25 * x ^ 2 = -25 * ((x - -4) * (x - 4)) := by ring
  rw [e, mul_eq_zero, or_iff_right (by norm_num), mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Razlaga 1, premisli: 1600 − 25x² > 1700 ⇔ −25x² − 100 > 0, kar nima rešitve (najvišja točka je 1600).
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-1700
besedilo: »Rešitve ni. Najvišja točka ceste je vrh prelaza na $1600\,\text{m}$. Neenačba $1600 - 25x^2 > 1700$ da $-25x^2 - 100 > 0$; parabola $-25x^2 - 100$ je odprta navzdol z vrhom pri $-100$, zato je ves graf pod osjo.« -/
theorem prelaz_1700 : (∀ x : ℝ, 1600 - 25 * x ^ 2 > 1700 ↔ -25 * x ^ 2 - 100 > 0) ∧
    {x : ℝ | 1600 - 25 * x ^ 2 > 1700} = ∅ ∧ ∀ x : ℝ, 1600 - 25 * x ^ 2 ≤ 1600 := by
  refine ⟨fun x => by constructor <;> intro h <;> linarith, ?_, fun x => by nlinarith [sq_nonneg x]⟩
  refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hx' : 1600 - 25 * x ^ 2 > 1700 := hx
  nlinarith [sq_nonneg x]

/-- Razlaga 7 (simulacija, a = 1, b = −4): pri c = 3 je rešitev x² − 4x + 3 < 0 interval (1, 3); pri
c = 4 (D = 0) je x² − 4x + 4 < 0 brez rešitve, x² − 4x + 4 ≤ 0 pa velja le za x = 2.
trditev: MAT-SS-2/kvadratna-neenacba#simulacija
besedilo: »pri $c = 4$ (ko je $D = 0$) izgine. Pri znaku »$\le 0$« ostane pri $c = 4$ ena sama točka.« -/
theorem simulacija (x : ℝ) : (x ^ 2 - 4 * x + 3 < 0 ↔ 1 < x ∧ x < 3) ∧ (-4 : ℝ) ^ 2 - 4 * 1 * 4 = 0 ∧
    ¬ x ^ 2 - 4 * x + 4 < 0 ∧ (x ^ 2 - 4 * x + 4 ≤ 0 ↔ x = 2) := by
  have e3 : x ^ 2 - 4 * x + 3 = 1 * (x - 1) * (x - 3) := by ring
  have e4 : x ^ 2 - 4 * x + 4 = 1 * (x - 2) ^ 2 := by ring
  refine ⟨by rw [e3]; exact (med_nicla 1 1 3 x one_pos (by norm_num)).2.2.1, by norm_num, ?_, ?_⟩
  · rw [e4]; exact (dvojna_nicla 1 2 x one_pos).2.2.1
  · rw [e4]; exact (dvojna_nicla 1 2 x one_pos).2.2.2

/-- Razlaga 7 (simulacija, splošno): za c < 4 je x² − 4x + c < 0 ⇔ 2 − √(4 − c) < x < 2 + √(4 − c);
dolžina intervala 2√(4 − c) z večjim c pada (interval se krči), pri c ≥ 4 rešitve ni.
trditev: MAT-SS-2/kvadratna-neenacba#simulacija-splosno
besedilo: »z večjim $c$ se krči, pri $c = 4$ (ko je $D = 0$) izgine« -/
theorem simulacija_splosno : (∀ c x : ℝ, c < 4 → (x ^ 2 - 4 * x + c < 0 ↔ 2 - Real.sqrt (4 - c) < x ∧ x < 2 + Real.sqrt (4 - c))) ∧
    (∀ c c' : ℝ, c < c' → c' ≤ 4 → 2 * Real.sqrt (4 - c') < 2 * Real.sqrt (4 - c)) ∧ (∀ c x : ℝ, 4 ≤ c → ¬ x ^ 2 - 4 * x + c < 0) := by
  refine ⟨fun c x hc => ?_, fun c c' h h' => ?_, fun c x hc h => by nlinarith [sq_nonneg (x - 2)]⟩
  · have hs : Real.sqrt (4 - c) ^ 2 = 4 - c := Real.sq_sqrt (by linarith)
    have hpos : 0 < Real.sqrt (4 - c) := Real.sqrt_pos.2 (by linarith)
    have e : x ^ 2 - 4 * x + c = 1 * (x - (2 - Real.sqrt (4 - c))) * (x - (2 + Real.sqrt (4 - c))) := by
      linear_combination hs
    rw [e]
    exact (med_nicla 1 _ _ x one_pos (by linarith)).2.2.1
  · have := Real.sqrt_lt_sqrt (by linarith : (0 : ℝ) ≤ 4 - c') (by linarith : 4 - c' < 4 - c)
    linarith

/-- Razlaga 8: −x² + 4 > 0 ⇔ x² − 4 < 0 (množenje z −1 obrne neenačaj).
trditev: MAT-SS-2/kvadratna-neenacba#razlaga8
besedilo: »Pri tem **obrni neenačaj**: iz $-x^2 + 4 > 0$ dobiš $x^2 - 4 < 0$.« -/
theorem razlaga8 (x : ℝ) : -x ^ 2 + 4 > 0 ↔ x ^ 2 - 4 < 0 := by
  constructor <;> intro h <;> linarith

/-- Uvod: h(x) = 1600 − 25x² ima pri x = 0 najvišjo točko, vrh prelaza na 1600 m; povsod drugje je cesta nižja.
trditev: MAT-SS-2/kvadratna-neenacba#izhodisce-vrh
besedilo: »Izhodišče postavimo na vrh prelaza.« -/
theorem izhodisce_vrh : 1600 - 25 * (0 : ℝ) ^ 2 = 1600 ∧ ∀ x : ℝ, x ≠ 0 → 1600 - 25 * x ^ 2 < 1600 := by
  refine ⟨by norm_num, fun x hx => ?_⟩
  have : 0 < x ^ 2 := by positivity
  linarith
/-- Predpostavka trditve `izhodisce_vrh` se da izpolniti. -/
example := izhodisce_vrh.2 (-6) (by norm_num)

/-- Razlaga 1: 1600 − 25x² > 1200 ⇔ 1600 − 25x² − 1200 > 0 ⇔ 400 − 25x² > 0.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-prenos
besedilo: »Vse člene prenesemo na levo: $1600 - 25x^2 - 1200 > 0$, torej $400 - 25x^2 > 0$« -/
theorem prelaz_prenos (x : ℝ) : (1600 - 25 * x ^ 2 > 1200 ↔ 1600 - 25 * x ^ 2 - 1200 > 0) ∧
    1600 - 25 * x ^ 2 - 1200 = 400 - 25 * x ^ 2 := ⟨by constructor <;> intro h <;> linarith, by ring⟩

/-- Razlaga 1: 400 − 25x² = 0 ⇔ x² = 16 ⇔ x = −4 ali x = 4; −25 < 0; f > 0 natanko med ničlama, f < 0 natanko levo in desno od njiju.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-nicli
besedilo: »Ničli dobimo iz enačbe $400 - 25x^2 = 0$: $x^2 = 16$, torej $x_1 = -4$ in $x_2 = 4$. Vodilni koeficient je $-25 < 0$, zato je parabola odprta navzdol. Med ničlama je nad osjo, levo in desno od njiju pa pod njo.« -/
theorem prelaz_nicli (x : ℝ) : (400 - 25 * x ^ 2 = 0 ↔ x ^ 2 = 16) ∧ (x ^ 2 = 16 ↔ x = -4 ∨ x = 4) ∧ (-25 : ℝ) < 0 ∧
    (0 < 400 - 25 * x ^ 2 ↔ -4 < x ∧ x < 4) ∧ (400 - 25 * x ^ 2 < 0 ↔ x < -4 ∨ 4 < x) := by
  have e : 400 - 25 * x ^ 2 = -25 * (x - -4) * (x - 4) := by ring
  have k := med_iz_neg (by norm_num) (by norm_num) e
  have h : 400 - 25 * x ^ 2 = 0 ↔ x ^ 2 = 16 := by constructor <;> intro h <;> linarith
  exact ⟨h, h.symm.trans (nicli_iz (by norm_num) e), by norm_num, k.1, k.2.2.1⟩

/-- Razlaga 1 (tabela): na delu x < −4 je f(x) = 400 − 25x² povsod negativna, npr. f(−5) = −225.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-levo
besedilo: »| $x < -4$ | $f(-5) = -225 < 0$ |« -/
theorem prelaz_levo : 400 - 25 * (-5 : ℝ) ^ 2 = -225 ∧ (-225 : ℝ) < 0 ∧ ∀ x : ℝ, x < -4 → 400 - 25 * x ^ 2 < 0 :=
  ⟨by norm_num, by norm_num, fun x hx => (prelaz_nicli x).2.2.2.2.2 (Or.inl hx)⟩
/-- Predpostavka trditve `prelaz_levo` se da izpolniti. -/
example := prelaz_levo.2.2 (-5) (by norm_num)

/-- Razlaga 1 (tabela): na delu −4 < x < 4 je f(x) = 400 − 25x² povsod pozitivna, npr. f(0) = 400.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-sredina
besedilo: »| $-4 < x < 4$ | $f(0) = 400 > 0$ |« -/
theorem prelaz_sredina : 400 - 25 * (0 : ℝ) ^ 2 = 400 ∧ (400 : ℝ) > 0 ∧ ∀ x : ℝ, -4 < x ∧ x < 4 → 400 - 25 * x ^ 2 > 0 :=
  ⟨by norm_num, by norm_num, fun x hx => (prelaz_nicli x).2.2.2.1.2 hx⟩
/-- Predpostavka trditve `prelaz_sredina` se da izpolniti. -/
example := prelaz_sredina.2.2 0 (by norm_num)

/-- Razlaga 1 (tabela): na delu x > 4 je f(x) = 400 − 25x² povsod negativna, npr. f(5) = −225.
trditev: MAT-SS-2/kvadratna-neenacba#prelaz-desno
besedilo: »| $x > 4$ | $f(5) = -225 < 0$ |« -/
theorem prelaz_desno : 400 - 25 * (5 : ℝ) ^ 2 = -225 ∧ (-225 : ℝ) < 0 ∧ ∀ x : ℝ, x > 4 → 400 - 25 * x ^ 2 < 0 :=
  ⟨by norm_num, by norm_num, fun x hx => (prelaz_nicli x).2.2.2.2.2 (Or.inr hx)⟩
/-- Predpostavka trditve `prelaz_desno` se da izpolniti. -/
example := prelaz_desno.2.2 5 (by norm_num)
/-- Predpostavke trditve `simulacija_splosno` se dajo izpolniti (c = 3 in c = 4). -/
example := And.intro (simulacija_splosno.1 3 2 (by norm_num)) (And.intro (simulacija_splosno.2.1 3 4 (by norm_num) le_rfl)
  (simulacija_splosno.2.2 4 2 le_rfl))

/-! ## Rešeni primeri -/

/-- Primer 1: D = (−1)² − 4·1·(−6) = 1 + 24 = 25, x = (1 ± 5)/2: −2 in 3; x² − x − 6 < 0 ⇔ −2 < x < 3.
trditev: MAT-SS-2/kvadratna-neenacba#primer1
besedilo: »Odgovor: rešitev neenačbe je interval $(-2, 3)$.« -/
theorem primer1 (x : ℝ) : ((-1 : ℝ) ^ 2 - 4 * 1 * (-6) = 1 + 24 ∧ (1 : ℝ) + 24 = 25) ∧
    ((1 - 5) / 2 = (-2 : ℝ) ∧ (1 + 5) / 2 = (3 : ℝ)) ∧ (x ^ 2 - x - 6 < 0 ↔ -2 < x ∧ x < 3) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [show x ^ 2 - x - 6 = 1 * (x - -2) * (x - 3) by ring]
  exact (med_nicla 1 (-2) 3 x one_pos (by norm_num)).2.2.1

/-- Primer 1, korak 5 (preizkus): 0 − 0 − 6 = −6 < 0; za x = 4 je 16 − 4 − 6 = 6, kar ni < 0.
trditev: MAT-SS-2/kvadratna-neenacba#primer1-preizkus
besedilo: »Preizkus s številom iz intervala, na primer $x = 0$: $0 - 0 - 6 = -6 < 0$. Velja. Za $x = 4$: $16 - 4 - 6 = 6$, kar ni manjše od $0$, in $4$ res ni v rešitvi.« -/
theorem primer1_preizkus : (0 : ℝ) ^ 2 - 0 - 6 = -6 ∧ (-6 : ℝ) < 0 ∧ (4 : ℝ) ^ 2 - 4 - 6 = 6 ∧ ¬ (6 : ℝ) < 0 := by norm_num

/-- Primer 2: D = 5² − 4·(−2)·3 = 25 + 24 = 49, x = (−5 ± 7)/(−4): 2/(−4) = −1/2 in −12/(−4) = 3; −2x² + 5x + 3 ≥ 0 ⇔ −1/2 ≤ x ≤ 3.
trditev: MAT-SS-2/kvadratna-neenacba#primer2
besedilo: »Diskriminanta: $D = 5^2 - 4 \cdot (-2) \cdot 3 = 25 + 24 = 49$. 2. Ničli: $x_{1,2} = \dfrac{-5 \pm 7}{2 \cdot (-2)} = \dfrac{-5 \pm 7}{-4}$. Torej $x_1 = \dfrac{2}{-4} = -\dfrac{1}{2}$ in $x_2 = \dfrac{-12}{-4} = 3$. 3. Ker je $a = -2 < 0$, je parabola odprta navzdol. Nad osjo $x$ je med ničlama. 4. Neenačaj je nestrog, zato ničli spadata v rešitev: $x \in \left[-\dfrac{1}{2}, 3\right]$.« -/
theorem primer2 (x : ℝ) : ((5 : ℝ) ^ 2 - 4 * (-2) * 3 = 25 + 24 ∧ (25 : ℝ) + 24 = 49) ∧
    ((-5 + 7) / (2 * (-2)) = (2 : ℝ) / (-4) ∧ (2 : ℝ) / (-4) = -1 / 2 ∧ (-5 - 7) / (2 * (-2)) = (-12 : ℝ) / (-4) ∧ (-12 : ℝ) / (-4) = 3) ∧
    (-2 * x ^ 2 + 5 * x + 3 ≥ 0 ↔ -1 / 2 ≤ x ∧ x ≤ 3) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [ge_iff_le, show -2 * x ^ 2 + 5 * x + 3 = -2 * (x - -1 / 2) * (x - 3) by ring]
  exact (med_nicla_neg (-2) (-1 / 2) 3 x (by norm_num) (by norm_num)).2.1

/-- Primer 2, koraka 5–7: cele rešitve so natanko 0, 1, 2, 3 (štiri); preizkus f(3) = −18 + 15 + 3 = 0, f(−1) = −2 − 5 + 3 = −4 < 0.
trditev: MAT-SS-2/kvadratna-neenacba#primer2-cela
besedilo: »Cela števila v tem intervalu so $0$, $1$, $2$ in $3$ (število $-1$ je manjše od $-\dfrac{1}{2}$). 6. Preizkus: za $x = 3$ je $-18 + 15 + 3 = 0 \ge 0$, za $x = -1$ pa $-2 - 5 + 3 = -4 < 0$, zato $-1$ res ni rešitev.« -/
theorem primer2_cela : {n : ℤ | 0 ≤ -2 * n ^ 2 + 5 * n + 3} = Icc 0 3 ∧ (Finset.Icc (0 : ℤ) 3).card = 4 ∧
    (-2 * (3 : ℝ) ^ 2 + 5 * 3 + 3 = -18 + 15 + 3 ∧ (-18 : ℝ) + 15 + 3 = 0) ∧
    (-2 * (-1 : ℝ) ^ 2 + 5 * (-1) + 3 = -2 - 5 + 3 ∧ (-2 : ℝ) - 5 + 3 = -4) := by
  refine ⟨?_, by simp, by norm_num, by norm_num⟩
  ext n
  show 0 ≤ -2 * n ^ 2 + 5 * n + 3 ↔ 0 ≤ n ∧ n ≤ 3
  constructor
  · intro h
    constructor
    · by_contra hn
      push Not at hn
      nlinarith [mul_pos (by linarith : (0 : ℤ) < -(2 * n + 1)) (by linarith : (0 : ℤ) < 3 - n)]
    · by_contra hn
      push Not at hn
      nlinarith [mul_pos (by linarith : (0 : ℤ) < 2 * n + 1) (by linarith : (0 : ℤ) < n - 3)]
  · rintro ⟨h1, h2⟩
    nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ 2 * n + 1) (by linarith : (0 : ℤ) ≤ 3 - n)]

/-- Primer 3, koraki 1–4: 0,001v² − 0,16v + 11 < 5,5 ⇔ 0,001v² − 0,16v + 5,5 < 0 ⇔ v² − 160v + 5500 < 0
(množenje s 1000 > 0); D = 160² − 4·5500 = 25600 − 22000 = 3600, v = (160 ± 60)/2: 50 in 110;
rešitev (50, 110) leži v območju modela [30, 130].
trditev: MAT-SS-2/kvadratna-neenacba#primer3
besedilo: »Prva neenačba: $0{,}001v^2 - 0{,}16v + 11 < 5{,}5$. Vse prenesemo na levo: $0{,}001v^2 - 0{,}16v + 5{,}5 < 0$. 2. Pomnožimo s $1000$, da se znebimo decimalk; število je pozitivno, zato neenačaj ostane: $v^2 - 160v + 5500 < 0$. 3. Diskriminanta: $D = 160^2 - 4 \cdot 5500 = 25600 - 22000 = 3600$, ničli $v_{1,2} = \dfrac{160 \pm 60}{2}$, torej $v_1 = 50$ in $v_2 = 110$. 4. Parabola $v^2 - 160v + 5500$ je odprta navzgor, pod osjo je med ničlama: $v \in (50, 110)$. Interval leži v območju modela.« -/
theorem primer3 (v : ℝ) : (0.001 * v ^ 2 - 0.16 * v + 11 < 5.5 ↔ 0.001 * v ^ 2 - 0.16 * v + 5.5 < 0) ∧
    (0.001 * v ^ 2 - 0.16 * v + 5.5 < 0 ↔ v ^ 2 - 160 * v + 5500 < 0) ∧
    ((160 : ℝ) ^ 2 - 4 * 5500 = 25600 - 22000 ∧ (25600 : ℝ) - 22000 = 3600) ∧ ((160 - 60) / 2 = (50 : ℝ) ∧ (160 + 60) / 2 = (110 : ℝ)) ∧
    (v ^ 2 - 160 * v + 5500 < 0 ↔ 50 < v ∧ v < 110) ∧ Icc (50 : ℝ) 110 ⊆ Icc 30 130 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith,
    by norm_num, by norm_num, ?_, Icc_subset_Icc (by norm_num) (by norm_num)⟩
  rw [show v ^ 2 - 160 * v + 5500 = 1 * (v - 50) * (v - 110) by ring]
  exact (med_nicla 1 50 110 v one_pos (by norm_num)).2.2.1

/-- Primer 3, korak 5: p(80) = 6,4 − 12,8 + 11 = 4,6 < 5,5.
trditev: MAT-SS-2/kvadratna-neenacba#primer3-preizkus
besedilo: »$p(80) = 6{,}4 - 12{,}8 + 11 = 4{,}6 < 5{,}5$« -/
theorem primer3_preizkus : 0.001 * (80 : ℝ) ^ 2 - 0.16 * 80 + 11 = 6.4 - 12.8 + 11 ∧
    (6.4 : ℝ) - 12.8 + 11 = 4.6 ∧ (4.6 : ℝ) < 5.5 := by norm_num

/-- Primer 3, korak 6 in premisli: p(v) < 4,5 ⇔ v² − 160v + 6500 < 0; D = 25600 − 26000 = −400 < 0, rešitve
ni; najmanjša poraba je 4,6 pri 80 km/h.
trditev: MAT-SS-2/kvadratna-neenacba#primer3-45
besedilo: »Nima. $D = 25600 - 26000 = -400 < 0$, parabola je odprta navzgor in je vsa nad osjo. Odgovor: avto porabi manj kot $5{,}5\,\text{L}/100\,\text{km}$ pri hitrostih med $50$ in $110\,\text{km/h}$, pod $4{,}5\,\text{L}$ pa ne pride nikoli. Najmanjša poraba je $4{,}6\,\text{L}/100\,\text{km}$ pri $80\,\text{km/h}$ (teme parabole).« -/
theorem primer3_45 : (∀ v : ℝ, 0.001 * v ^ 2 - 0.16 * v + 11 < 4.5 ↔ v ^ 2 - 160 * v + 6500 < 0) ∧
    ((160 : ℝ) ^ 2 - 4 * 6500 = 25600 - 26000 ∧ (25600 : ℝ) - 26000 = -400) ∧
    (∀ v : ℝ, ¬ v ^ 2 - 160 * v + 6500 < 0) ∧ ∀ v : ℝ, 4.6 ≤ 0.001 * v ^ 2 - 0.16 * v + 11 := by
  refine ⟨fun v => by constructor <;> intro h <;> linarith, by norm_num, fun v h => ?_,
    fun v => by nlinarith [sq_nonneg (v - 80)]⟩
  have := (D_neg_predznak 1 (-160) 6500 (by norm_num)).1 one_pos v
  linarith

/-- Obrazec pri prvem zgledu: za a > 0 in D > 0 je f(x) < 0 natanko med ničlama (−b ± √D)/(2a).
trditev: MAT-SS-2/kvadratna-neenacba#obrazec-primer1
besedilo: »x_{1,2} = \dfrac{-b \pm \sqrt{D}}{2a}$; pri $a > 0$ je $f(x) < 0$ med ničlama.« -/
theorem obrazec_primer1 (a b c x : ℝ) (ha : 0 < a) (hD : 0 < b ^ 2 - 4 * a * c) :
    (a * x ^ 2 + b * x + c = 0 ↔ x = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) ∨ x = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a)) ∧
    (a * x ^ 2 + b * x + c < 0 ↔ (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) < x ∧ x < (-b + √(b ^ 2 - 4 * a * c)) / (2 * a)) := by
  obtain ⟨_, _, rfl, rfl, _, h0, h, _⟩ := razlaga5 a b c ha hD
  exact ⟨h0 x, h x⟩
/-- Predpostavki trditve `obrazec_primer1` se dasta izpolniti. -/
example := obrazec_primer1 1 (-1) (-6) 0 one_pos (by norm_num)

/-- Primer 1, korak 1: D = (−1)² − 4·1·(−6) = 1 + 24 = 25 za x² − x − 6.
trditev: MAT-SS-2/kvadratna-neenacba#primer1-d
besedilo: »Diskriminanta: $D = (-1)^2 - 4 \cdot 1 \cdot (-6) = 1 + 24 = 25$.« -/
theorem primer1_D : discrim (1 : ℝ) (-1) (-6) = (-1) ^ 2 - 4 * 1 * (-6) ∧ (-1 : ℝ) ^ 2 - 4 * 1 * (-6) = 1 + 24 ∧
    (1 : ℝ) + 24 = 25 := by norm_num [discrim]

/-- Primer 1, korak 2: ničli x² − x − 6 sta natanko (1 − 5)/2 = −2 in (1 + 5)/2 = 3.
trditev: MAT-SS-2/kvadratna-neenacba#primer1-nicli
besedilo: »Ničli: $x_{1,2} = \dfrac{1 \pm 5}{2}$, torej $x_1 = -2$ in $x_2 = 3$.« -/
theorem primer1_nicli (x : ℝ) : (x ^ 2 - x - 6 = 0 ↔ x = (1 - 5) / 2 ∨ x = (1 + 5) / 2) ∧
    ((1 - 5) / 2 = (-2 : ℝ) ∧ (1 + 5) / 2 = (3 : ℝ)) := ⟨nicli_iz one_ne_zero (by ring), by norm_num⟩

/-- Primer 1, korak 3: a = 1 > 0; graf x² − x − 6 je pod osjo natanko med ničlama −2 in 3, nad osjo pa zunaj njiju.
trditev: MAT-SS-2/kvadratna-neenacba#primer1-med
besedilo: »Ker je $a = 1 > 0$, je parabola odprta navzgor. Pod osjo $x$ je med ničlama.« -/
theorem primer1_med : (1 : ℝ) > 0 ∧ {x : ℝ | x ^ 2 - x - 6 < 0} = Ioo (-2) 3 ∧ {x : ℝ | 0 < x ^ 2 - x - 6} = Iio (-2) ∪ Ioi 3 := by
  have k := fun x : ℝ => med_iz (L := x ^ 2 - x - 6) (x := x) (x₁ := -2) (x₂ := 3) one_pos (by norm_num) (by ring)
  exact ⟨one_pos, Set.ext fun x => (k x).2.2.1, Set.ext fun x => (k x).1⟩

/-- Obrazec pri drugem zgledu: za a < 0 in D > 0 je f(x) ≥ 0 natanko med ničlama (−b ± √D)/(2a), vključno z njima.
trditev: MAT-SS-2/kvadratna-neenacba#obrazec-primer2
besedilo: »x_{1,2} = \dfrac{-b \pm \sqrt{D}}{2a}$; pri $a < 0$ je $f(x) \ge 0$ med ničlama, vključno z ničlama.« -/
theorem obrazec_primer2 (a b c x : ℝ) (ha : a < 0) (hD : 0 < b ^ 2 - 4 * a * c) :
    (a * x ^ 2 + b * x + c = 0 ↔ x = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ∨ x = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a)) ∧
    (0 ≤ a * x ^ 2 + b * x + c ↔ (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ≤ x ∧ x ≤ (-b - √(b ^ 2 - 4 * a * c)) / (2 * a)) := by
  have hs := Real.sqrt_pos.2 hD
  refine ⟨(obrazec a b c x ha.ne hD.le).trans or_comm, (med_iz_neg ha ((div_lt_div_right_of_neg (by linarith)).2 (by linarith))
    ((razcep_s a b c _ x ha.ne (Real.sq_sqrt hD.le)).trans (by ring))).2.1⟩
/-- Predpostavki trditve `obrazec_primer2` se dasta izpolniti. -/
example := obrazec_primer2 (-2) 5 3 0 (by norm_num) (by norm_num)

/-- Primer 2, korak 1: D = 5² − 4·(−2)·3 = 25 + 24 = 49 za −2x² + 5x + 3.
trditev: MAT-SS-2/kvadratna-neenacba#primer2-d
besedilo: »Diskriminanta: $D = 5^2 - 4 \cdot (-2) \cdot 3 = 25 + 24 = 49$.« -/
theorem primer2_D : discrim (-2 : ℝ) 5 3 = 5 ^ 2 - 4 * (-2) * 3 ∧ (5 : ℝ) ^ 2 - 4 * (-2) * 3 = 25 + 24 ∧
    (25 : ℝ) + 24 = 49 := by norm_num [discrim]

/-- Primer 2, korak 2: ničli −2x² + 5x + 3 sta natanko (−5 + 7)/(−4) = 2/(−4) = −1/2 in (−5 − 7)/(−4) = −12/(−4) = 3.
trditev: MAT-SS-2/kvadratna-neenacba#primer2-nicli
besedilo: »Ničli: $x_{1,2} = \dfrac{-5 \pm 7}{2 \cdot (-2)} = \dfrac{-5 \pm 7}{-4}$. Torej $x_1 = \dfrac{2}{-4} = -\dfrac{1}{2}$ in $x_2 = \dfrac{-12}{-4} = 3$.« -/
theorem primer2_nicli (x : ℝ) : (-2 * x ^ 2 + 5 * x + 3 = 0 ↔ x = (-5 + 7) / (2 * (-2)) ∨ x = (-5 - 7) / (2 * (-2))) ∧
    ((-5 + 7) / (2 * (-2)) = (-5 + 7) / (-4 : ℝ) ∧ (-5 + 7) / (-4) = (2 : ℝ) / (-4) ∧ (2 : ℝ) / (-4) = -(1 / 2)) ∧
    ((-5 - 7) / (2 * (-2)) = (-5 - 7) / (-4 : ℝ) ∧ (-5 - 7) / (-4) = (-12 : ℝ) / (-4) ∧ (-12 : ℝ) / (-4) = 3) :=
  ⟨nicli_iz (a := -2) (by norm_num) (by ring), by norm_num, by norm_num⟩

/-- Primer 2, korak 3: a = −2 < 0; graf −2x² + 5x + 3 je nad osjo natanko med ničlama −1/2 in 3, pod osjo pa zunaj njiju.
trditev: MAT-SS-2/kvadratna-neenacba#primer2-med
besedilo: »Ker je $a = -2 < 0$, je parabola odprta navzdol. Nad osjo $x$ je med ničlama.« -/
theorem primer2_med : (-2 : ℝ) < 0 ∧ {x : ℝ | 0 < -2 * x ^ 2 + 5 * x + 3} = Ioo (-1 / 2) 3 ∧
    {x : ℝ | -2 * x ^ 2 + 5 * x + 3 < 0} = Iio (-1 / 2) ∪ Ioi 3 := by
  have k := fun x : ℝ => med_iz_neg (L := -2 * x ^ 2 + 5 * x + 3) (x := x) (a := -2) (x₁ := -1 / 2) (x₂ := 3) (by norm_num)
    (by norm_num) (by ring)
  exact ⟨by norm_num, Set.ext fun x => (k x).1, Set.ext fun x => (k x).2.2.1⟩

/-- Primer 2, korak 6: x = 3 je rešitev (−18 + 15 + 3 = 0 ≥ 0), x = −1 ni (−2 − 5 + 3 = −4 < 0).
trditev: MAT-SS-2/kvadratna-neenacba#primer2-preizkus
besedilo: »Preizkus: za $x = 3$ je $-18 + 15 + 3 = 0 \ge 0$, za $x = -1$ pa $-2 - 5 + 3 = -4 < 0$, zato $-1$ res ni rešitev.« -/
theorem primer2_preizkus : (-2 * (3 : ℝ) ^ 2 + 5 * 3 + 3 = -18 + 15 + 3 ∧ (-18 : ℝ) + 15 + 3 = 0 ∧
      (3 : ℝ) ∈ {x : ℝ | -2 * x ^ 2 + 5 * x + 3 ≥ 0}) ∧
    (-2 * (-1 : ℝ) ^ 2 + 5 * (-1) + 3 = -2 - 5 + 3 ∧ (-2 : ℝ) - 5 + 3 = -4 ∧ (-4 : ℝ) < 0 ∧
      (-1 : ℝ) ∉ {x : ℝ | -2 * x ^ 2 + 5 * x + 3 ≥ 0}) := by
  refine ⟨⟨by norm_num, by norm_num, show (0 : ℝ) ≤ _ by norm_num⟩, by norm_num, by norm_num, by norm_num, fun h => ?_⟩
  have h' : (0 : ℝ) ≤ -2 * (-1) ^ 2 + 5 * (-1) + 3 := h
  norm_num at h'

/-- Obrazec pri tretjem zgledu: množenje s pozitivnim k neenačaja ne obrne: A < B ⇔ kA < kB.
trditev: MAT-SS-2/kvadratna-neenacba#mnozenje-pozitivno
besedilo: »množenje s pozitivnim številom neenačaja ne obrne.« -/
theorem mnozenje_pozitivno (k A B : ℝ) (hk : 0 < k) : A < B ↔ k * A < k * B := (mul_lt_mul_iff_right₀ hk).symm
/-- Predpostavka trditve `mnozenje_pozitivno` se da izpolniti. -/
example := mnozenje_pozitivno 1000 (-0.9) 0 (by norm_num)

/-- Primer 3, korak 1: 0,001v² − 0,16v + 11 < 5,5 ⇔ 0,001v² − 0,16v + 5,5 < 0.
trditev: MAT-SS-2/kvadratna-neenacba#primer3-prenos
besedilo: »Prva neenačba: $0{,}001v^2 - 0{,}16v + 11 < 5{,}5$. Vse prenesemo na levo: $0{,}001v^2 - 0{,}16v + 5{,}5 < 0$.« -/
theorem primer3_prenos (v : ℝ) : 0.001 * v ^ 2 - 0.16 * v + 11 < 5.5 ↔ 0.001 * v ^ 2 - 0.16 * v + 5.5 < 0 := (primer3 v).1

/-- Primer 3, korak 2: 1000(0,001v² − 0,16v + 5,5) = v² − 160v + 5500 in 1000 > 0, zato neenačaj ostane.
trditev: MAT-SS-2/kvadratna-neenacba#primer3-tisoc
besedilo: »Pomnožimo s $1000$, da se znebimo decimalk; število je pozitivno, zato neenačaj ostane: $v^2 - 160v + 5500 < 0$.« -/
theorem primer3_tisoc (v : ℝ) : 1000 * (0.001 * v ^ 2 - 0.16 * v + 5.5) = v ^ 2 - 160 * v + 5500 ∧ (1000 : ℝ) > 0 ∧
    (0.001 * v ^ 2 - 0.16 * v + 5.5 < 0 ↔ v ^ 2 - 160 * v + 5500 < 0) := ⟨by ring, by norm_num, (primer3 v).2.1⟩

/-- Primer 3, korak 3: D = 160² − 4·5500 = 25600 − 22000 = 3600; ničli sta natanko (160 − 60)/2 = 50 in (160 + 60)/2 = 110.
trditev: MAT-SS-2/kvadratna-neenacba#primer3-nicli
besedilo: »Diskriminanta: $D = 160^2 - 4 \cdot 5500 = 25600 - 22000 = 3600$, ničli $v_{1,2} = \dfrac{160 \pm 60}{2}$, torej $v_1 = 50$ in $v_2 = 110$.« -/
theorem primer3_nicli (v : ℝ) : (discrim (1 : ℝ) (-160) 5500 = 160 ^ 2 - 4 * 5500 ∧ (160 : ℝ) ^ 2 - 4 * 5500 = 25600 - 22000 ∧
      (25600 : ℝ) - 22000 = 3600) ∧ (v ^ 2 - 160 * v + 5500 = 0 ↔ v = (160 - 60) / 2 ∨ v = (160 + 60) / 2) ∧
    (160 - 60) / 2 = (50 : ℝ) ∧ (160 + 60) / 2 = (110 : ℝ) :=
  ⟨by norm_num [discrim], nicli_iz one_ne_zero (by ring), by norm_num, by norm_num⟩

/-- Primer 3, korak 6: 0,001v² − 0,16v + 11 < 4,5 ⇔ v² − 160v + 6500 < 0.
trditev: MAT-SS-2/kvadratna-neenacba#primer3-druga
besedilo: »Druga neenačba: $0{,}001v^2 - 0{,}16v + 11 < 4{,}5$ da po enakih korakih $v^2 - 160v + 6500 < 0$« -/
theorem primer3_druga (v : ℝ) : (0.001 * v ^ 2 - 0.16 * v + 11 < 4.5 ↔ 0.001 * v ^ 2 - 0.16 * v + 6.5 < 0) ∧
    1000 * (0.001 * v ^ 2 - 0.16 * v + 6.5) = v ^ 2 - 160 * v + 6500 ∧ (0.001 * v ^ 2 - 0.16 * v + 11 < 4.5 ↔ v ^ 2 - 160 * v + 6500 < 0) :=
  ⟨by constructor <;> intro h <;> linarith, by ring, primer3_45.1 v⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1 in 4: −x² + 9 > 0 ⇔ x² − 9 < 0 ⇔ −3 < x < 3 (ne x² − 9 > 0).
trditev: MAT-SS-2/kvadratna-neenacba#napaka-obrat
besedilo: »Iz $-x^2 + 9 > 0$ ne dobiš $x^2 - 9 > 0$. Pri množenju ali deljenju z negativnim številom se neenačaj obrne: $x^2 - 9 < 0$, rešitev je $(-3, 3)$.« -/
theorem napaka_obrat (x : ℝ) : (-x ^ 2 + 9 > 0 ↔ x ^ 2 - 9 < 0) ∧ (x ^ 2 - 9 < 0 ↔ -3 < x ∧ x < 3) := by
  refine ⟨by constructor <;> intro h <;> linarith, ?_⟩
  rw [show x ^ 2 - 9 = 1 * (x - -3) * (x - 3) by ring]
  exact (med_nicla 1 (-3) 3 x one_pos (by norm_num)).2.2.1

/-- Pogoste napake 2, Ponovitev: x² > 9 ⇔ x < −3 ali x > 3 (ne le x > 3: (−4)² = 16 > 9).
trditev: MAT-SS-2/kvadratna-neenacba#napaka-korenjenje
besedilo: »Pozabil si na negativna števila: tudi $(-4)^2 = 16 > 9$. Pravilno: $x^2 - 9 > 0$, ničli $-3$ in $3$, rešitev $(-\infty, -3) \cup (3, \infty)$.« -/
theorem napaka_korenjenje (x : ℝ) : (x ^ 2 > 9 ↔ x < -3 ∨ 3 < x) ∧ (-4 : ℝ) ^ 2 = 16 ∧ (16 : ℝ) > 9 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [gt_iff_lt, ← sub_pos (a := x ^ 2) (b := 9), show x ^ 2 - 9 = 1 * (x - -3) * (x - 3) by ring]
  exact (med_nicla 1 (-3) 3 x one_pos (by norm_num)).1

/-- Pogoste napake 3: x² > 2x ⇔ x² − 2x > 0 ⇔ x < 0 ali x > 2; x = −1 je rešitev (1 > −2).
trditev: MAT-SS-2/kvadratna-neenacba#napaka-deljenje
besedilo: »Pravilno: $x^2 - 2x > 0$, ničli $0$ in $2$, rešitev $(-\infty, 0) \cup (2, \infty)$. Na primer $x = -1$: $1 > -2$ velja.« -/
theorem napaka_deljenje (x : ℝ) : (x ^ 2 > 2 * x ↔ x < 0 ∨ 2 < x) ∧ (-1 : ℝ) ^ 2 > 2 * (-1) := by
  refine ⟨?_, by norm_num⟩
  rw [gt_iff_lt, ← sub_pos (a := x ^ 2) (b := 2 * x), show x ^ 2 - 2 * x = 1 * (x - 0) * (x - 2) by ring]
  exact (med_nicla 1 0 2 x one_pos (by norm_num)).1

/-- Pogoste napake 5: x² + x + 1 > 0 ima D = −3, a velja za vse realne x.
trditev: MAT-SS-2/kvadratna-neenacba#napaka-d-neg
besedilo: »Neenačba $x^2 + x + 1 > 0$ ima $D = -3$, a velja za **vse** realne $x$, ker je parabola ves čas nad osjo.« -/
theorem napaka_D_neg : (1 : ℝ) ^ 2 - 4 * 1 * 1 = -3 ∧ ∀ x : ℝ, x ^ 2 + x + 1 > 0 := by
  refine ⟨by norm_num, fun x => ?_⟩
  have := (D_neg_predznak 1 1 1 (by norm_num)).1 one_pos x
  linarith

/-- Ponovitev: vsak x < −3 reši x² > 9, čeprav ni x > 3; x² > 9 torej ni enakovredno x > 3.
trditev: MAT-SS-2/kvadratna-neenacba#ne-koreni
besedilo: »Neenačbe ne koreni: $x^2 > 9$ velja tudi za $x < -3$.« -/
theorem ne_koreni : (∀ x : ℝ, x < -3 → x ^ 2 > 9 ∧ ¬ x > 3) ∧ ¬ ∀ x : ℝ, x ^ 2 > 9 ↔ x > 3 := by
  have h : ∀ x : ℝ, x < -3 → x ^ 2 > 9 ∧ ¬ x > 3 := fun x hx => ⟨(napaka_korenjenje x).1.2 (Or.inl hx), by linarith⟩
  exact ⟨h, fun g => (h (-4) (by norm_num)).2 ((g (-4)).1 (h (-4) (by norm_num)).1)⟩
/-- Predpostavka trditve `ne_koreni` se da izpolniti (x = −4). -/
example := ne_koreni.1 (-4) (by norm_num)

/-! ## Za maturo -/

/-- Za maturo, naloga 1: 2x² ≥ x + 6 ⇔ 2x² − x − 6 ≥ 0; D = (−1)² − 4·2·(−6) = 49, x = (1 ± 7)/4: −3/2 in 2; rešitev (−∞, −3/2] ∪ [2, ∞).
trditev: MAT-SS-2/kvadratna-neenacba#matura1
besedilo: »Vse prenesemo na levo: $2x^2 - x - 6 \ge 0$. 2. $D = (-1)^2 - 4 \cdot 2 \cdot (-6) = 49$, $x_{1,2} = \dfrac{1 \pm 7}{4}$, torej $x_1 = -\dfrac{3}{2}$ in $x_2 = 2$. 3. Ker je $a = 2 > 0$, je parabola odprta navzgor in je nad osjo $x$ zunaj ničel. 4. Neenačaj je nestrog, zato ničli spadata v rešitev. 5. Odgovor: $x \in \left(-\infty, -\dfrac{3}{2}\right] \cup [2, \infty)$.« -/
theorem matura1 (x : ℝ) : (2 * x ^ 2 ≥ x + 6 ↔ 2 * x ^ 2 - x - 6 ≥ 0) ∧ (-1 : ℝ) ^ 2 - 4 * 2 * (-6) = 49 ∧
    ((1 - 7) / 4 = (-3 / 2 : ℝ) ∧ (1 + 7) / 4 = (2 : ℝ)) ∧ (2 * x ^ 2 ≥ x + 6 ↔ x ≤ -3 / 2 ∨ 2 ≤ x) := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, ?_⟩
  rw [ge_iff_le, ← sub_nonneg (a := 2 * x ^ 2) (b := x + 6), show 2 * x ^ 2 - (x + 6) = 2 * (x - -3 / 2) * (x - 2) by ring]
  exact (med_nicla 2 (-3 / 2) 2 x (by norm_num) (by norm_num)).2.1

/-- Za maturo, naloga 2 a): x² − 2x − 3 = (x + 1)(x − 3) > 0 ⇔ x < −1 ali x > 3.
trditev: MAT-SS-2/kvadratna-neenacba#matura2a
besedilo: »a) $x^2 - 2x - 3 = (x + 1)(x - 3)$, ničli sta $-1$ in $3$. 2. a) Parabola je odprta navzgor, nad osjo je zunaj ničel; neenačaj je strog: $x \in (-\infty, -1) \cup (3, \infty)$.« -/
theorem matura2a (x : ℝ) : x ^ 2 - 2 * x - 3 = (x + 1) * (x - 3) ∧ (0 < x ^ 2 - 2 * x - 3 ↔ x < -1 ∨ 3 < x) := by
  refine ⟨by ring, ?_⟩
  rw [show x ^ 2 - 2 * x - 3 = 1 * (x - -1) * (x - 3) by ring]
  exact (med_nicla 1 (-1) 3 x one_pos (by norm_num)).1

/-- Za maturo, naloga 2 b): x² − 2x + c > 0 za vse x ⇔ D = 4 − 4c < 0 ⇔ c > 1; pri c = 1 je
f(x) = (x − 1)², f(1) = 0, rešitev x² − 2x + 1 > 0 je (−∞, 1) ∪ (1, ∞).
trditev: MAT-SS-2/kvadratna-neenacba#matura2b
besedilo: »b) Parabola je odprta navzgor, zato je ves graf nad osjo $x$ natanko tedaj, ko nima realnih ničel, torej pri $D < 0$. 4. b) $D = 4 - 4c < 0$ da $c > 1$. (Pri $c = 1$ je $f(x) = (x - 1)^2$ in $f(1) = 0$, zato $c = 1$ ne ustreza.)« -/
theorem matura2b (c : ℝ) : ((∀ x : ℝ, 0 < x ^ 2 - 2 * x + c) ↔ 1 < c) ∧ ((-2 : ℝ) ^ 2 - 4 * 1 * c = 4 - 4 * c) ∧
    (4 - 4 * c < 0 ↔ 1 < c) ∧ (1 : ℝ) ^ 2 - 2 * 1 + 1 = 0 ∧ ∀ x : ℝ, 0 < x ^ 2 - 2 * x + 1 ↔ x < 1 ∨ 1 < x := by
  refine ⟨⟨fun h => ?_, fun h x => by nlinarith [sq_nonneg (x - 1)]⟩, by ring,
    by constructor <;> intro h <;> linarith, by norm_num, fun x => ?_⟩
  · have := h 1; linarith
  · rw [show x ^ 2 - 2 * x + 1 = 1 * (x - 1) ^ 2 by ring, (dvojna_nicla 1 1 x one_pos).1]
    constructor
    · exact fun h => lt_or_gt_of_ne h
    · rintro (h | h)
      · exact h.ne
      · exact h.ne'

/-- Orodje za `matura2c`: za c ≤ 1 je rešitev x² − 2x + c ≤ 0 interval [1 − √(1 − c), 1 + √(1 − c)]
s središčem v osi x = 1; za c > 1 je prazna.
pomozno -/
theorem resitev_le (c : ℝ) : (c ≤ 1 → {x : ℝ | x ^ 2 - 2 * x + c ≤ 0} = Icc (1 - Real.sqrt (1 - c)) (1 + Real.sqrt (1 - c))) ∧
      (1 < c → {x : ℝ | x ^ 2 - 2 * x + c ≤ 0} = ∅) := by
  refine ⟨fun hc => ?_, fun hc => ?_⟩
  · have hs : Real.sqrt (1 - c) ^ 2 = 1 - c := Real.sq_sqrt (by linarith)
    have h0 : 0 ≤ Real.sqrt (1 - c) := Real.sqrt_nonneg _
    ext x
    show x ^ 2 - 2 * x + c ≤ 0 ↔ 1 - Real.sqrt (1 - c) ≤ x ∧ x ≤ 1 + Real.sqrt (1 - c)
    constructor
    · intro h
      constructor
      · by_contra hx
        push Not at hx
        nlinarith [mul_pos (by linarith : 0 < 1 - Real.sqrt (1 - c) - x)
          (by linarith : 0 < 1 + Real.sqrt (1 - c) - x)]
      · by_contra hx
        push Not at hx
        nlinarith [mul_pos (by linarith : 0 < x - (1 - Real.sqrt (1 - c)))
          (by linarith : 0 < x - (1 + Real.sqrt (1 - c)))]
    · rintro ⟨h1, h2⟩
      nlinarith [mul_nonneg (by linarith : 0 ≤ x - (1 - Real.sqrt (1 - c)))
        (by linarith : 0 ≤ 1 + Real.sqrt (1 - c) - x)]
  · refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hx' : x ^ 2 - 2 * x + c ≤ 0 := hx
    nlinarith [sq_nonneg (x - 1)]

/-- Za maturo, naloga 2 c): rešitev x² − 2x + c ≤ 0 je zaprt interval [u, u + 6] dolžine 6 natanko pri
c = −8 in u = −2, torej interval [−2, 4]; os x = −(−2)/2 = 1, ničli −2 in 4 = 1 ∓ 3, Vieta c = (−2)·4 = −8, x² − 2x − 8 = (x + 2)(x − 4).
trditev: MAT-SS-2/kvadratna-neenacba#matura2c
besedilo: »c) Rešitev $f(x) \le 0$ je interval med ničlama. Ničli sta simetrični glede na os parabole $x = -\dfrac{-2}{2} = 1$. 6. c) Interval dolžine $6$ s središčem $1$ je $[-2, 4]$, zato sta ničli $-2$ in $4$. 7. c) Po Vietu je $c = x_1 x_2 = (-2) \cdot 4 = -8$. Preverjanje: $x^2 - 2x - 8 = (x + 2)(x - 4)$.« -/
theorem matura2c (c u : ℝ) : ({x : ℝ | x ^ 2 - 2 * x + c ≤ 0} = Icc u (u + 6) ↔ c = -8 ∧ u = -2) ∧
    -(-2 : ℝ) / 2 = 1 ∧ ((1 : ℝ) - 3 = -2 ∧ (1 : ℝ) + 3 = 4) ∧ (-2 : ℝ) * 4 = -8 ∧
    (∀ x : ℝ, x ^ 2 - 2 * x - 8 = (x + 2) * (x - 4)) ∧ ((-2 : ℝ) ^ 2 - 2 * (-2) + c = 0 ↔ c = -8) := by
  refine ⟨⟨fun h => ?_, ?_⟩, by norm_num, by norm_num, by norm_num, fun x => by ring,
    by constructor <;> intro h <;> linarith⟩
  · by_cases hc : c ≤ 1
    · rw [(resitev_le c).1 hc] at h
      have h0 : 0 ≤ Real.sqrt (1 - c) := Real.sqrt_nonneg _
      obtain ⟨e1, e2⟩ := (Icc_eq_Icc_iff (by linarith)).1 h
      have h3 : Real.sqrt (1 - c) = 3 := by linarith
      have hs : Real.sqrt (1 - c) ^ 2 = 1 - c := Real.sq_sqrt (by linarith)
      rw [h3] at hs
      exact ⟨by linarith, by linarith⟩
    · push Not at hc
      have hu : u ∈ Icc u (u + 6) := ⟨le_rfl, by linarith⟩
      rw [← h, (resitev_le c).2 hc] at hu
      exact absurd hu (notMem_empty u)
  · rintro ⟨rfl, rfl⟩
    rw [(resitev_le (-8)).1 (by norm_num), show (1 : ℝ) - -8 = 3 ^ 2 by norm_num,
      Real.sqrt_sq (by norm_num)]
    norm_num

/-- Za maturo, naloga 3 a): reakcijski del 15/50 = 0,3 na km/h, zavorni 20/50² = 20/2500 = 0,008; iz
d_r(v) = k·v, d_r(50) = 15 sledi k = 0,3, iz d_z(v) = m·v², d_z(50) = 20 sledi m = 0,008.
trditev: MAT-SS-2/kvadratna-neenacba#matura3a
besedilo: »a) Pot v reakcijskem času je sorazmerna z $v$: na vsak $\text{km/h}$ je $\dfrac{15}{50} = 0{,}3\,\text{m}$, torej $0{,}3v$. 2. a) Zavorna pot je sorazmerna z $v^2$: koeficient je $\dfrac{20}{50^2} = \dfrac{20}{2500} = 0{,}008$, torej $0{,}008v^2$. Skupaj $d(v) = 0{,}3v + 0{,}008v^2$.« -/
theorem matura3a (k m : ℝ) : ((15 : ℝ) / 50 = 0.3 ∧ (20 : ℝ) / 50 ^ 2 = 20 / 2500 ∧ (20 : ℝ) / 2500 = 0.008) ∧
    (k * 50 = 15 ↔ k = 0.3) ∧ (m * 50 ^ 2 = 20 ↔ m = 0.008) := by
  refine ⟨by norm_num, by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith⟩

/-- Za maturo, naloga 3 b): 0,008v² + 0,3v < 60 ⇔ v² + 37,5v − 7500 < 0 (·125); D = 37,5² + 4·7500 =
31406,25 = (25√201/2)²; ničli (−37,5 ± √31406,25)/2 ≈ −107,359 in 69,859; za v ≥ 0 se avto ustavi pred
oviro natanko pri 0 ≤ v < 69,859… (približno do 69,9 km/h). Za vse realne v (Razlaga 5): 0,008v² + 0,3v < 60 ⇔ v₁ < v < v₂.
trditev: MAT-SS-2/kvadratna-neenacba#matura3b
besedilo: »b) Iščemo $v \ge 0$, za katere je $0{,}008v^2 + 0{,}3v < 60$. Pomnožimo s $125$ (pozitivno število): $v^2 + 37{,}5v - 7500 < 0$. 4. b) $D = 37{,}5^2 + 4 \cdot 7500 = 31406{,}25$, $v_{1,2} = \dfrac{-37{,}5 \pm \sqrt{31406{,}25}}{2}$, torej $v_1 \approx -107{,}359$ in $v_2 \approx 69{,}859$. 5. b) Parabola je odprta navzgor, pod osjo je med ničlama: $v_1 < v < v_2$. 6. b) Hitrost ni negativna, zato se avtomobil ustavi pred oviro pri $0 \le v < 69{,}859\,\text{km/h}$, torej pri hitrostih do približno $69{,}9\,\text{km/h}$.« -/
theorem matura3b : (∀ v : ℝ, 0.008 * v ^ 2 + 0.3 * v < 60 ↔ v ^ 2 + 37.5 * v - 7500 < 0) ∧ (∀ v : ℝ, 0.008 * v ^ 2 + 0.3 * v < 60 ↔
      (-37.5 - Real.sqrt 31406.25) / 2 < v ∧ v < (-37.5 + Real.sqrt 31406.25) / 2) ∧
    (37.5 : ℝ) ^ 2 + 4 * 7500 = 31406.25 ∧ Real.sqrt 31406.25 = 25 * Real.sqrt 201 / 2 ∧
    (∀ v : ℝ, 0 ≤ v → (0.008 * v ^ 2 + 0.3 * v < 60 ↔ v < (-37.5 + Real.sqrt 31406.25) / 2)) ∧
    |(-37.5 + Real.sqrt 31406.25) / 2 - 69.859| < 0.0005 ∧ |(-37.5 - Real.sqrt 31406.25) / 2 - (-107.359)| < 0.0005 ∧
    |(-37.5 + Real.sqrt 31406.25) / 2 - 69.9| < 0.05 := by
  have hs : Real.sqrt 31406.25 ^ 2 = 31406.25 := Real.sq_sqrt (by norm_num)
  have h1 : (177.218 : ℝ) < Real.sqrt 31406.25 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : Real.sqrt 31406.25 < 177.2182 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have full : ∀ v : ℝ, 0.008 * v ^ 2 + 0.3 * v < 60 ↔
      (-37.5 - Real.sqrt 31406.25) / 2 < v ∧ v < (-37.5 + Real.sqrt 31406.25) / 2 := fun v => by
    have e : 0.008 * v ^ 2 + 0.3 * v - 60 = 0.008 * (v - (-37.5 - Real.sqrt 31406.25) / 2) *
        (v - (-37.5 + Real.sqrt 31406.25) / 2) := by linear_combination (0.002) * hs
    have key := (med_nicla 0.008 ((-37.5 - Real.sqrt 31406.25) / 2) ((-37.5 + Real.sqrt 31406.25) / 2) v
      (by norm_num) (by linarith)).2.2.1
    rw [← e, sub_neg] at key
    exact key
  refine ⟨fun v => by constructor <;> intro h <;> linarith, full, by norm_num, ?_, fun v hv => ?_, ?_, ?_,
    ?_⟩
  · calc Real.sqrt 31406.25 = Real.sqrt ((25 / 2) ^ 2 * 201) := by norm_num
      _ = 25 * Real.sqrt 201 / 2 := by
        rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring
  · rw [full v]
    constructor
    · exact fun h => h.2
    · exact fun h => ⟨by linarith, h⟩
  all_goals (rw [abs_lt]; constructor <;> linarith)

/-- Za maturo, naloga 3 c): mokra cesta: 1,5·0,008 = 0,012, d_m(v) = 0,3v + 0,012v²; 0,012v² + 0,3v < 60
⇔ v² + 25v − 5000 < 0 (·250/3); D = 625 + 20000 = 20625 = (25√33)²; za v ≥ 0 se avto ustavi natanko pri
v < (−25 + √20625)/2 ≈ 59,307 ≈ 59,3 km/h. Za vse realne v: 0,012v² + 0,3v < 60 ⇔ (−25 − √20625)/2 < v < (−25 + √20625)/2.
trditev: MAT-SS-2/kvadratna-neenacba#matura3c
besedilo: »c) Zavorna pot je $1{,}5 \cdot 0{,}008v^2 = 0{,}012v^2$, zato $d_m(v) = 0{,}3v + 0{,}012v^2$. 8. c) Neenačba $0{,}012v^2 + 0{,}3v < 60$ po množenju z $\dfrac{250}{3}$ da $v^2 + 25v - 5000 < 0$; $D = 625 + 20000 = 20625$. 9. c) Pozitivna ničla je $v = \dfrac{-25 + \sqrt{20625}}{2} \approx 59{,}307$, zato se avtomobil ustavi pri $0 \le v < 59{,}3\,\text{km/h}$.« -/
theorem matura3c : (1.5 : ℝ) * 0.008 = 0.012 ∧ (∀ v : ℝ, 0.012 * v ^ 2 + 0.3 * v < 60 ↔ v ^ 2 + 25 * v - 5000 < 0) ∧
    (∀ v : ℝ, 0.012 * v ^ 2 + 0.3 * v < 60 ↔ (-25 - Real.sqrt 20625) / 2 < v ∧ v < (-25 + Real.sqrt 20625) / 2) ∧
    ((25 : ℝ) ^ 2 + 4 * 5000 = 625 + 20000 ∧ (625 : ℝ) + 20000 = 20625) ∧ Real.sqrt 20625 = 25 * Real.sqrt 33 ∧
    (∀ v : ℝ, 0 ≤ v → (0.012 * v ^ 2 + 0.3 * v < 60 ↔ v < (-25 + Real.sqrt 20625) / 2)) ∧
    |(-25 + Real.sqrt 20625) / 2 - 59.307| < 0.0005 ∧ |(-25 + Real.sqrt 20625) / 2 - 59.3| < 0.05 := by
  have hs : Real.sqrt 20625 ^ 2 = 20625 := Real.sq_sqrt (by norm_num)
  have h1 : (143.614 : ℝ) < Real.sqrt 20625 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : Real.sqrt 20625 < 143.6141 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have full : ∀ v : ℝ, 0.012 * v ^ 2 + 0.3 * v < 60 ↔
      (-25 - Real.sqrt 20625) / 2 < v ∧ v < (-25 + Real.sqrt 20625) / 2 := fun v => by
    have e : 0.012 * v ^ 2 + 0.3 * v - 60 = 0.012 * (v - (-25 - Real.sqrt 20625) / 2) *
        (v - (-25 + Real.sqrt 20625) / 2) := by linear_combination (0.003) * hs
    have key := (med_nicla 0.012 ((-25 - Real.sqrt 20625) / 2) ((-25 + Real.sqrt 20625) / 2) v
      (by norm_num) (by linarith)).2.2.1
    rw [← e, sub_neg] at key
    exact key
  refine ⟨by norm_num, fun v => by constructor <;> intro h <;> linarith, full, by norm_num, ?_,
    fun v hv => ?_, ?_, ?_⟩
  · calc Real.sqrt 20625 = Real.sqrt (25 ^ 2 * 33) := by norm_num
      _ = 25 * Real.sqrt 33 := by rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · rw [full v]
    constructor
    · exact fun h => h.2
    · exact fun h => ⟨by linarith, h⟩
  all_goals (rw [abs_lt]; constructor <;> linarith)

/-- Za maturo, naloga 3 d): razlika mejnih hitrosti ≈ 10,552 km/h, relativno zmanjšanje
1 − v_m/v_s ≈ 0,151 = 15,1 %; z zaokroženima mejama (69,9 − 59,3)/69,9 ≈ 0,152 (15,2 %).
trditev: MAT-SS-2/kvadratna-neenacba#matura3d
besedilo: »d) Razlika mejnih hitrosti je $69{,}859 - 59{,}307 = 10{,}552\,\text{km/h}$. 11. d) $\dfrac{10{,}552}{69{,}859} \approx 0{,}151$, torej je mejna hitrost manjša za približno $15{,}1\,\%$.« -/
theorem matura3d : |(-37.5 + Real.sqrt 31406.25) / 2 - (-25 + Real.sqrt 20625) / 2 - 10.552| < 0.0005 ∧
    |1 - ((-25 + Real.sqrt 20625) / 2) / ((-37.5 + Real.sqrt 31406.25) / 2) - 0.151| < 0.0005 ∧
    |((69.9 : ℝ) - 59.3) / 69.9 - 0.152| < 0.0005 := by
  have h1 : (177.218 : ℝ) < Real.sqrt 31406.25 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : Real.sqrt 31406.25 < 177.2182 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h3 : (143.614 : ℝ) < Real.sqrt 20625 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h4 : Real.sqrt 20625 < 143.6141 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have hB : 0 < (-37.5 + Real.sqrt 31406.25) / 2 := by linarith
  have q1 : ((-25 + Real.sqrt 20625) / 2) / ((-37.5 + Real.sqrt 31406.25) / 2) < 0.8495 := by
    rw [div_lt_iff₀ hB]; linarith
  have q2 : 0.8485 < ((-25 + Real.sqrt 20625) / 2) / ((-37.5 + Real.sqrt 31406.25) / 2) := by
    rw [lt_div_iff₀ hB]; linarith
  refine ⟨?_, ?_, by rw [abs_lt]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Predpostavka trditve `matura3b` se da izpolniti (v = 50). -/
example := matura3b.2.2.2.2.1 50 (by norm_num)
/-- Predpostavka trditve `matura3c` se da izpolniti (v = 50). -/
example := matura3c.2.2.2.2.2.1 50 (by norm_num)

/-- Za maturo, naloga 1, korak 1: 2x² ≥ x + 6 ⇔ 2x² − x − 6 ≥ 0.
trditev: MAT-SS-2/kvadratna-neenacba#matura1-prenos
besedilo: »Vse prenesemo na levo: $2x^2 - x - 6 \ge 0$.« -/
theorem matura1_prenos (x : ℝ) : 2 * x ^ 2 ≥ x + 6 ↔ 2 * x ^ 2 - x - 6 ≥ 0 := (matura1 x).1

/-- Za maturo, naloga 1, korak 2: D = (−1)² − 4·2·(−6) = 49; ničli sta natanko (1 − 7)/4 = −3/2 in (1 + 7)/4 = 2.
trditev: MAT-SS-2/kvadratna-neenacba#matura1-nicli
besedilo: »$D = (-1)^2 - 4 \cdot 2 \cdot (-6) = 49$, $x_{1,2} = \dfrac{1 \pm 7}{4}$, torej $x_1 = -\dfrac{3}{2}$ in $x_2 = 2$.« -/
theorem matura1_nicli (x : ℝ) : (discrim (2 : ℝ) (-1) (-6) = (-1) ^ 2 - 4 * 2 * (-6) ∧ (-1 : ℝ) ^ 2 - 4 * 2 * (-6) = 49) ∧
    (2 * x ^ 2 - x - 6 = 0 ↔ x = (1 - 7) / 4 ∨ x = (1 + 7) / 4) ∧ (1 - 7) / 4 = (-(3 / 2) : ℝ) ∧ (1 + 7) / 4 = (2 : ℝ) :=
  ⟨by norm_num [discrim], nicli_iz two_ne_zero (by ring), by norm_num, by norm_num⟩

/-- Za maturo, naloga 1, korak 3: a = 2 > 0; graf 2x² − x − 6 je nad osjo natanko zunaj ničel −3/2 in 2.
trditev: MAT-SS-2/kvadratna-neenacba#matura1-zunaj
besedilo: »Ker je $a = 2 > 0$, je parabola odprta navzgor in je nad osjo $x$ zunaj ničel.« -/
theorem matura1_zunaj : (2 : ℝ) > 0 ∧ {x : ℝ | 0 < 2 * x ^ 2 - x - 6} = Iio (-3 / 2) ∪ Ioi 2 :=
  ⟨two_pos, Set.ext fun x => (med_iz (L := 2 * x ^ 2 - x - 6) (x := x) (x₁ := -3 / 2) (x₂ := 2) two_pos (by norm_num) (by ring)).1⟩

/-- Za maturo, naloga 2 a), korak 1: x² − 2x − 3 = (x + 1)(x − 3), ničli sta natanko −1 in 3.
trditev: MAT-SS-2/kvadratna-neenacba#matura2a-nicli
besedilo: »a) $x^2 - 2x - 3 = (x + 1)(x - 3)$, ničli sta $-1$ in $3$.« -/
theorem matura2a_nicli (x : ℝ) : x ^ 2 - 2 * x - 3 = (x + 1) * (x - 3) ∧ (x ^ 2 - 2 * x - 3 = 0 ↔ x = -1 ∨ x = 3) :=
  ⟨by ring, nicli_iz one_ne_zero (by ring)⟩

/-- Za maturo, naloga 2 b), korak 3: graf x² − 2x + c je ves nad osjo natanko tedaj, ko nima realnih ničel, to je natanko pri D < 0.
trditev: MAT-SS-2/kvadratna-neenacba#matura2b-pogoj
besedilo: »ves graf nad osjo $x$ natanko tedaj, ko nima realnih ničel, torej pri $D < 0$.« -/
theorem matura2b_pogoj (c : ℝ) : ((∀ x : ℝ, 0 < x ^ 2 - 2 * x + c) ↔ ¬ ∃ x : ℝ, x ^ 2 - 2 * x + c = 0) ∧
    ((¬ ∃ x : ℝ, x ^ 2 - 2 * x + c = 0) ↔ discrim (1 : ℝ) (-2) c < 0) := by
  have h1 : (∀ x : ℝ, 0 < x ^ 2 - 2 * x + c) → ¬ ∃ x : ℝ, x ^ 2 - 2 * x + c = 0 := fun h ⟨x, hx⟩ => (h x).ne' hx
  have h2 : (¬ ∃ x : ℝ, x ^ 2 - 2 * x + c = 0) → discrim (1 : ℝ) (-2) c < 0 := fun h => by
    by_contra hD
    have hc : 0 ≤ 1 - c := by unfold discrim at hD; linarith
    exact h ⟨1 + √(1 - c), by linear_combination Real.sq_sqrt hc⟩
  have h3 : discrim (1 : ℝ) (-2) c < 0 → ∀ x : ℝ, 0 < x ^ 2 - 2 * x + c := fun h =>
    (matura2b c).1.2 (by unfold discrim at h; linarith)
  exact ⟨⟨h1, fun h => h3 (h2 h)⟩, ⟨h2, fun h => h1 (h3 h)⟩⟩

/-- Za maturo, naloga 2 b), korak 4: D = 4 − 4c < 0 ⇔ c > 1; pri c = 1 je f(x) = (x − 1)² in f(1) = 0, zato ne velja f(x) > 0 za vse x.
trditev: MAT-SS-2/kvadratna-neenacba#matura2b-c
besedilo: »b) $D = 4 - 4c < 0$ da $c > 1$. (Pri $c = 1$ je $f(x) = (x - 1)^2$ in $f(1) = 0$, zato $c = 1$ ne ustreza.)« -/
theorem matura2b_c (c : ℝ) : discrim (1 : ℝ) (-2) c = 4 - 4 * c ∧ (4 - 4 * c < 0 ↔ c > 1) ∧
    (∀ x : ℝ, x ^ 2 - 2 * x + 1 = (x - 1) ^ 2) ∧ (1 : ℝ) ^ 2 - 2 * 1 + 1 = 0 ∧ ¬ ∀ x : ℝ, 0 < x ^ 2 - 2 * x + 1 :=
  ⟨by unfold discrim; ring, (matura2b c).2.2.1, fun x => by ring, by norm_num, fun h => by have := h 1; norm_num at this⟩

/-- Za maturo, naloga 2 c), korak 5: če sta u < w ničli x² − 2x + c, je rešitev f(x) ≤ 0 interval [u, w], ničli pa sta
simetrični glede na os x = −(−2)/2 = 1.
trditev: MAT-SS-2/kvadratna-neenacba#matura2c-os
besedilo: »c) Rešitev $f(x) \le 0$ je interval med ničlama. Ničli sta simetrični glede na os parabole $x = -\dfrac{-2}{2} = 1$.« -/
theorem matura2c_os (c u w : ℝ) (huw : u < w) (hu : u ^ 2 - 2 * u + c = 0) (hw : w ^ 2 - 2 * w + c = 0) :
    {x : ℝ | x ^ 2 - 2 * x + c ≤ 0} = Icc u w ∧ (u + w) / 2 = 1 ∧ 1 - u = w - 1 ∧ -(-2 : ℝ) / 2 = 1 := by
  have e := razcep 1 (-2) c u w huw (by linarith) (by linarith)
  have h0 := e 0
  have h1 := e 1
  refine ⟨Set.ext fun x => (med_iz one_pos huw (by linarith [e x])).2.2.2, by linarith, by linarith, by norm_num⟩
/-- Predpostavke trditve `matura2c_os` se dajo izpolniti (c = −8). -/
example := matura2c_os (-8) (-2) 4 (by norm_num) (by norm_num) (by norm_num)

/-- Za maturo, naloga 2 c), korak 7: če sta −2 in 4 ničli x² − 2x + c, je c = (−2)·4 = −8 in obratno; x² − 2x − 8 = (x + 2)(x − 4).
trditev: MAT-SS-2/kvadratna-neenacba#matura2c-vieta
besedilo: »c) Po Vietu je $c = x_1 x_2 = (-2) \cdot 4 = -8$. Preverjanje: $x^2 - 2x - 8 = (x + 2)(x - 4)$.« -/
theorem matura2c_vieta (c : ℝ) : (((-2 : ℝ) ^ 2 - 2 * (-2) + c = 0 ∧ (4 : ℝ) ^ 2 - 2 * 4 + c = 0) ↔ c = (-2) * 4) ∧
    (-2 : ℝ) * 4 = -8 ∧ ∀ x : ℝ, x ^ 2 - 2 * x - 8 = (x + 2) * (x - 4) :=
  ⟨⟨fun h => by linarith [h.1], fun h => by constructor <;> linarith⟩, by norm_num, fun x => by ring⟩

/-- Za maturo, naloga 2, odgovor: a) (−∞, −1) ∪ (3, ∞); b) f(x) > 0 za vse x ⇔ c > 1; c) rešitev f(x) ≤ 0 je zaprt
interval dolžine 6 natanko pri c = −8, in to je [−2, 4].
trditev: MAT-SS-2/kvadratna-neenacba#matura2-odgovor
besedilo: »Odgovor: a) $(-\infty, -1) \cup (3, \infty)$; b) $c > 1$; c) $c = -8$, interval $[-2, 4]$.« -/
theorem matura2_odgovor : {x : ℝ | 0 < x ^ 2 - 2 * x + -3} = Iio (-1) ∪ Ioi 3 ∧ (∀ c : ℝ, (∀ x : ℝ, 0 < x ^ 2 - 2 * x + c) ↔ c > 1) ∧
    (∀ c : ℝ, (∃ u, {x : ℝ | x ^ 2 - 2 * x + c ≤ 0} = Icc u (u + 6)) ↔ c = -8) ∧ {x : ℝ | x ^ 2 - 2 * x + -8 ≤ 0} = Icc (-2) 4 := by
  have h8 := (matura2c (-8) (-2)).1.2 ⟨rfl, rfl⟩
  refine ⟨Set.ext fun x => (matura2a x).2, fun c => (matura2b c).1, fun c => ⟨?_, ?_⟩, by rw [h8]; norm_num⟩
  · rintro ⟨u, hu⟩; exact ((matura2c c u).1.1 hu).1
  · rintro rfl; exact ⟨-2, h8⟩

/-- Za maturo, naloga 3 a), korak 1: reakcijska pot k·v, ki pri 50 km/h meri 15 m, je 15/50·v = 0,3v.
trditev: MAT-SS-2/kvadratna-neenacba#matura3a-reakcija
besedilo: »a) Pot v reakcijskem času je sorazmerna z $v$: na vsak $\text{km/h}$ je $\dfrac{15}{50} = 0{,}3\,\text{m}$, torej $0{,}3v$.« -/
theorem matura3a_reakcija (k : ℝ) (hk : k * 50 = 15) (v : ℝ) : k = 15 / 50 ∧ (15 : ℝ) / 50 = 0.3 ∧ k * v = 0.3 * v := by
  have : k = 0.3 := by linarith
  subst this; norm_num
/-- Predpostavka trditve `matura3a_reakcija` se da izpolniti. -/
example := matura3a_reakcija 0.3 (by norm_num) 80

/-- Za maturo, naloga 3 a), korak 2: zavorna pot m·v², ki pri 50 km/h meri 20 m, je 20/50²·v² = 0,008v².
trditev: MAT-SS-2/kvadratna-neenacba#matura3a-zavorna
besedilo: »Zavorna pot je sorazmerna z $v^2$: koeficient je $\dfrac{20}{50^2} = \dfrac{20}{2500} = 0{,}008$, torej $0{,}008v^2$.« -/
theorem matura3a_zavorna (m : ℝ) (hm : m * 50 ^ 2 = 20) (v : ℝ) : m = 20 / 50 ^ 2 ∧ (20 : ℝ) / 50 ^ 2 = 20 / 2500 ∧
    (20 : ℝ) / 2500 = 0.008 ∧ m * v ^ 2 = 0.008 * v ^ 2 := by
  have : m = 0.008 := by linarith
  subst this; norm_num
/-- Predpostavka trditve `matura3a_zavorna` se da izpolniti. -/
example := matura3a_zavorna 0.008 (by norm_num) 80

/-- Za maturo, naloga 3 a): vsota poti k·v (15 m pri 50 km/h) in m·v² (20 m pri 50 km/h) je d(v) = 0,3v + 0,008v²; pri 50 km/h je d = 35 m.
trditev: MAT-SS-2/kvadratna-neenacba#matura3a-skupaj
besedilo: »zaustavitvena pot na suhi cesti pri hitrosti $v$ (v $\text{km/h}$) enaka $d(v) = 0{,}3v + 0{,}008v^2$ metrov.« -/
theorem matura3a_skupaj (k m : ℝ) (hk : k * 50 = 15) (hm : m * 50 ^ 2 = 20) : (∀ v : ℝ, k * v + m * v ^ 2 = 0.3 * v + 0.008 * v ^ 2) ∧
    0.3 * (50 : ℝ) + 0.008 * 50 ^ 2 = 15 + 20 :=
  ⟨fun v => by rw [(matura3a_reakcija k hk v).2.2, (matura3a_zavorna m hm v).2.2.2], by norm_num⟩
/-- Predpostavki trditve `matura3a_skupaj` se dasta izpolniti. -/
example := matura3a_skupaj 0.3 0.008 (by norm_num) (by norm_num)

/-- Za maturo, naloga 3 b), korak 3: 125(0,008v² + 0,3v − 60) = v² + 37,5v − 7500 in 125 > 0, zato
0,008v² + 0,3v < 60 ⇔ v² + 37,5v − 7500 < 0.
trditev: MAT-SS-2/kvadratna-neenacba#matura3b-prenos
besedilo: »Iščemo $v \ge 0$, za katere je $0{,}008v^2 + 0{,}3v < 60$. Pomnožimo s $125$ (pozitivno število): $v^2 + 37{,}5v - 7500 < 0$.« -/
theorem matura3b_prenos (v : ℝ) : 125 * (0.008 * v ^ 2 + 0.3 * v - 60) = v ^ 2 + 37.5 * v - 7500 ∧ (125 : ℝ) > 0 ∧
    (0.008 * v ^ 2 + 0.3 * v < 60 ↔ v ^ 2 + 37.5 * v - 7500 < 0) := ⟨by ring, by norm_num, matura3b.1 v⟩

/-- Za maturo, naloga 3 b), korak 4: D = 37,5² + 4·7500 = 31406,25; ničli v² + 37,5v − 7500 sta natanko
(−37,5 ± √31406,25)/2, na tri decimalke −107,359 in 69,859.
trditev: MAT-SS-2/kvadratna-neenacba#matura3b-nicli
besedilo: »b) $D = 37{,}5^2 + 4 \cdot 7500 = 31406{,}25$, $v_{1,2} = \dfrac{-37{,}5 \pm \sqrt{31406{,}25}}{2}$, torej $v_1 \approx -107{,}359$ in $v_2 \approx 69{,}859$.« -/
theorem matura3b_nicli (v : ℝ) : (discrim (1 : ℝ) 37.5 (-7500) = 37.5 ^ 2 + 4 * 7500 ∧ (37.5 : ℝ) ^ 2 + 4 * 7500 = 31406.25) ∧
    (v ^ 2 + 37.5 * v - 7500 = 0 ↔ v = (-37.5 - √31406.25) / 2 ∨ v = (-37.5 + √31406.25) / 2) ∧
    |(-37.5 - √31406.25) / 2 - (-107.359)| < 0.0005 ∧ |(-37.5 + √31406.25) / 2 - 69.859| < 0.0005 :=
  ⟨by norm_num [discrim], nicli_iz one_ne_zero (by linear_combination (1 / 4) * Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 31406.25)),
    matura3b.2.2.2.2.2.2.1, matura3b.2.2.2.2.2.1⟩

/-- Za maturo, naloga 3 b), korak 5: v² + 37,5v − 7500 < 0 ⇔ v₁ < v < v₂ za ničli v₁,₂ = (−37,5 ∓ √31406,25)/2.
trditev: MAT-SS-2/kvadratna-neenacba#matura3b-med
besedilo: »pod osjo je med ničlama: $v_1 < v < v_2$.« -/
theorem matura3b_med (v : ℝ) : v ^ 2 + 37.5 * v - 7500 < 0 ↔ (-37.5 - √31406.25) / 2 < v ∧ v < (-37.5 + √31406.25) / 2 :=
  (matura3b.1 v).symm.trans (matura3b.2.1 v)

/-- Za maturo, naloga 3 b), korak 6: med hitrostmi v ≥ 0 rešijo d(v) < 60 natanko 0 ≤ v < v₂, v₂ ≈ 69,859 ≈ 69,9.
trditev: MAT-SS-2/kvadratna-neenacba#matura3b-hitrost
besedilo: »b) Hitrost ni negativna, zato se avtomobil ustavi pred oviro pri $0 \le v < 69{,}859\,\text{km/h}$, torej pri hitrostih do približno $69{,}9\,\text{km/h}$.« -/
theorem matura3b_hitrost : {v : ℝ | 0 ≤ v ∧ 0.3 * v + 0.008 * v ^ 2 < 60} = Ico 0 ((-37.5 + √31406.25) / 2) ∧
    |(-37.5 + √31406.25) / 2 - 69.859| < 0.0005 ∧ |(-37.5 + √31406.25) / 2 - 69.9| < 0.05 := by
  refine ⟨Set.ext fun v => and_congr_right fun hv => ?_, matura3b.2.2.2.2.2.1, matura3b.2.2.2.2.2.2.2⟩
  rw [add_comm]; exact matura3b.2.2.2.2.1 v hv

/-- Za maturo, naloga 3 c), korak 7: 1,5-krat daljša zavorna pot je 0,012v², zato je d_m(v) = 0,3v + 0,012v².
trditev: MAT-SS-2/kvadratna-neenacba#matura3c-model
besedilo: »c) Zavorna pot je $1{,}5 \cdot 0{,}008v^2 = 0{,}012v^2$, zato $d_m(v) = 0{,}3v + 0{,}012v^2$.« -/
theorem matura3c_model (v : ℝ) : 1.5 * (0.008 * v ^ 2) = 0.012 * v ^ 2 ∧
    0.3 * v + 1.5 * (0.008 * v ^ 2) = 0.3 * v + 0.012 * v ^ 2 := by constructor <;> ring

/-- Za maturo, naloga 3 c), korak 8: 250/3·(0,012v² + 0,3v − 60) = v² + 25v − 5000, neenačbi sta enakovredni; D = 625 + 20000 = 20625.
trditev: MAT-SS-2/kvadratna-neenacba#matura3c-prenos
besedilo: »c) Neenačba $0{,}012v^2 + 0{,}3v < 60$ po množenju z $\dfrac{250}{3}$ da $v^2 + 25v - 5000 < 0$; $D = 625 + 20000 = 20625$.« -/
theorem matura3c_prenos (v : ℝ) : 250 / 3 * (0.012 * v ^ 2 + 0.3 * v - 60) = v ^ 2 + 25 * v - 5000 ∧
    (0.012 * v ^ 2 + 0.3 * v < 60 ↔ v ^ 2 + 25 * v - 5000 < 0) ∧ discrim (1 : ℝ) 25 (-5000) = 625 + 20000 ∧ (625 : ℝ) + 20000 = 20625 :=
  ⟨by ring, matura3c.2.1 v, by norm_num [discrim], by norm_num⟩

/-- Za maturo, naloga 3 c), korak 9: edina pozitivna ničla v² + 25v − 5000 je (−25 + √20625)/2 ≈ 59,307; med hitrostmi
v ≥ 0 rešijo d_m(v) < 60 natanko 0 ≤ v < (−25 + √20625)/2 ≈ 59,3.
trditev: MAT-SS-2/kvadratna-neenacba#matura3c-hitrost
besedilo: »c) Pozitivna ničla je $v = \dfrac{-25 + \sqrt{20625}}{2} \approx 59{,}307$, zato se avtomobil ustavi pri $0 \le v < 59{,}3\,\text{km/h}$.« -/
theorem matura3c_hitrost : (∀ v : ℝ, 0 < v ∧ v ^ 2 + 25 * v - 5000 = 0 ↔ v = (-25 + √20625) / 2) ∧
    {v : ℝ | 0 ≤ v ∧ 0.3 * v + 0.012 * v ^ 2 < 60} = Ico 0 ((-25 + √20625) / 2) ∧
    |(-25 + √20625) / 2 - 59.307| < 0.0005 ∧ |(-25 + √20625) / 2 - 59.3| < 0.05 := by
  have hs : √20625 ^ 2 = 20625 := Real.sq_sqrt (by norm_num)
  have h1 : (143 : ℝ) < √20625 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have e := fun v : ℝ => nicli_iz (L := v ^ 2 + 25 * v - 5000) (x := v) (x₁ := (-25 - √20625) / 2) (x₂ := (-25 + √20625) / 2)
    one_ne_zero (by linear_combination (1 / 4) * hs)
  refine ⟨fun v => ⟨fun h => ((e v).1 h.2).resolve_left (by rintro rfl; linarith [h.1]), fun h => ⟨by linarith, (e v).2 (Or.inr h)⟩⟩,
    Set.ext fun v => and_congr_right fun hv => ?_, matura3c.2.2.2.2.2.2.1, matura3c.2.2.2.2.2.2.2⟩
  rw [add_comm]; exact matura3c.2.2.2.2.2.1 v hv

/-- Za maturo, naloga 3 d), korak 10: 69,859 − 59,307 = 10,552; tudi razlika točnih mej je na tri decimalke 10,552.
trditev: MAT-SS-2/kvadratna-neenacba#matura3d-razlika
besedilo: »d) Razlika mejnih hitrosti je $69{,}859 - 59{,}307 = 10{,}552\,\text{km/h}$.« -/
theorem matura3d_razlika : (69.859 : ℝ) - 59.307 = 10.552 ∧
    |(-37.5 + √31406.25) / 2 - (-25 + √20625) / 2 - 10.552| < 0.0005 := ⟨by norm_num, matura3d.1⟩

/-- Za maturo, naloga 3, odgovor: meji hitrosti v_s ≈ 69,859 (69,9) in v_m ≈ 59,3 kot natančni meji rešitev za v ≥ 0 ter
zmanjšanje 100(1 − v_m/v_s) % ≈ 15,1 % (na desetinko).
trditev: MAT-SS-2/kvadratna-neenacba#matura3-odgovor
besedilo: »Odgovor: b) $0 \le v < 69{,}859\,\text{km/h}$ (približno do $69{,}9\,\text{km/h}$); c) $d_m(v) = 0{,}3v + 0{,}012v^2$ in $v < 59{,}3\,\text{km/h}$; d) za približno $15{,}1\,\%$.« -/
theorem matura3_odgovor : ∃ s m : ℝ, {v : ℝ | 0 ≤ v ∧ 0.3 * v + 0.008 * v ^ 2 < 60} = Ico 0 s ∧
    {v : ℝ | 0 ≤ v ∧ 0.3 * v + 1.5 * (0.008 * v ^ 2) < 60} = Ico 0 m ∧ (∀ v : ℝ, 1.5 * (0.008 * v ^ 2) = 0.012 * v ^ 2) ∧
    |s - 69.859| < 0.0005 ∧ |s - 69.9| < 0.05 ∧ |m - 59.3| < 0.05 ∧ |100 * (1 - m / s) - 15.1| < 0.05 := by
  have k := fun v => (matura3c_model v).1
  refine ⟨_, _, matura3b_hitrost.1, ?_, k, matura3b_hitrost.2.1, matura3b_hitrost.2.2, matura3c_hitrost.2.2.2, ?_⟩
  · simp only [k]; exact matura3c_hitrost.2.1
  · have h := abs_lt.1 matura3d.2.1
    rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Ustno vprašanje 1: s stroge neenačbe na nestrogo preidemo z dodajanjem ničel; stroga rešitev je nestroga brez ničel.
trditev: MAT-SS-2/kvadratna-neenacba#ustno1
besedilo: »S skice preberemo, kje je graf nad osjo $x$ (za $> 0$) oziroma pod njo (za $< 0$). Pri strogem neenačaju ničel ne vključimo, pri nestrogem jih vključimo.« -/
theorem ustno1 (a b c : ℝ) : {x | 0 < a * x ^ 2 + b * x + c} = {x | 0 ≤ a * x ^ 2 + b * x + c} \ {x | a * x ^ 2 + b * x + c = 0} ∧
    {x | a * x ^ 2 + b * x + c < 0} = {x | a * x ^ 2 + b * x + c ≤ 0} \ {x | a * x ^ 2 + b * x + c = 0} ∧
    {x | a * x ^ 2 + b * x + c = 0} ⊆ {x | 0 ≤ a * x ^ 2 + b * x + c} ∩ {x | a * x ^ 2 + b * x + c ≤ 0} := by
  refine ⟨Set.ext fun x => ?_, Set.ext fun x => lt_iff_le_and_ne (a := a * x ^ 2 + b * x + c), fun x hx => ⟨hx.ge, hx.le⟩⟩
  exact (lt_iff_le_and_ne (a := (0 : ℝ))).trans (and_congr_right fun _ => ne_comm)

/-- Ustno vprašanje 3: (x − 2)² ≥ 0, zato (x − 2)² ≤ 0 ⇔ (x − 2)² = 0 ⇔ x = 2; povsod drugje je parabola nad osjo.
trditev: MAT-SS-2/kvadratna-neenacba#ustno3
besedilo: »Primer je neenačba $(x - 2)^2 \le 0$. Kvadrat realnega števila ni nikoli negativen, zato je neenačba izpolnjena le, kadar je $(x - 2)^2 = 0$. To velja samo za $x = 2$, zato je rešitev množica $\{2\}$. Na grafu se parabola $y = (x - 2)^2$ osi $x$ le dotakne v temenu, povsod drugje pa je nad osjo.« -/
theorem ustno3 : (∀ x : ℝ, 0 ≤ (x - 2) ^ 2) ∧ (∀ x : ℝ, (x - 2) ^ 2 ≤ 0 ↔ (x - 2) ^ 2 = 0) ∧ (∀ x : ℝ, (x - 2) ^ 2 = 0 ↔ x = 2) ∧
    {x : ℝ | (x - 2) ^ 2 ≤ 0} = {2} ∧ ∀ x : ℝ, x ≠ 2 ↔ 0 < (x - 2) ^ 2 := by
  refine ⟨fun x => sq_nonneg _, fun x => ⟨fun h => le_antisymm h (sq_nonneg _), le_of_eq⟩, fun x => by simp [sub_eq_zero],
    primer_x_2.2.2.2, fun x => ?_⟩
  have := (dvojna_nicla 1 2 x one_pos).1
  rw [one_mul] at this; exact this.symm

/-! ## Korak za korakom in Preveri se -/

/-- Drugače: korak za korakom: x² + 2x > 8 ⇔ x² + 2x − 8 > 0; D = 2² − 4·1·(−8) = 4 + 32 = 36;
x = (−2 ± 6)/2: −4 in 2; rešitev (−∞, −4) ∪ (2, ∞); preizkus: (−5)² + 2·(−5) = 25 − 10 = 15 > 8, 0 ni > 8, 3² + 2·3 = 9 + 6 = 15 > 8.
trditev: MAT-SS-2/kvadratna-neenacba#korak-za-korakom
besedilo: »**Na desni naj bo nič:** $x^2 + 2x - 8 > 0$. 2. **Koeficienti:** $a = 1$, $b = 2$, $c = -8$. 3. **Diskriminanta:** $D = 2^2 - 4 \cdot 1 \cdot (-8) = 4 + 32 = 36$. 4. **Ničli:** $x_{1,2} = \dfrac{-2 \pm 6}{2}$, torej $x_1 = -4$ in $x_2 = 2$. 5. **Skica:** $a > 0$, parabola odprta navzgor, nad osjo je levo od $-4$ in desno od $2$. 6. **Oklepaji:** neenačaj je strog, ničli izključimo. 7. **Rešitev:** $(-\infty, -4) \cup (2, \infty)$.« -/
theorem korak_za_korakom (x : ℝ) : (x ^ 2 + 2 * x > 8 ↔ x ^ 2 + 2 * x - 8 > 0) ∧ ((2 : ℝ) ^ 2 - 4 * 1 * (-8) = 4 + 32 ∧ (4 : ℝ) + 32 = 36) ∧
    ((-2 - 6) / 2 = (-4 : ℝ) ∧ (-2 + 6) / 2 = (2 : ℝ)) ∧ (x ^ 2 + 2 * x > 8 ↔ x < -4 ∨ 2 < x) ∧
    ((-5 : ℝ) ^ 2 + 2 * (-5) = 25 - 10 ∧ (25 : ℝ) - 10 = 15 ∧ (15 : ℝ) > 8) ∧
    ¬ ((0 : ℝ) ^ 2 + 2 * 0 > 8) ∧ ((3 : ℝ) ^ 2 + 2 * 3 = 9 + 6 ∧ (9 : ℝ) + 6 = 15) := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, ?_, by norm_num, by norm_num,
    by norm_num⟩
  rw [gt_iff_lt, ← sub_pos (a := x ^ 2 + 2 * x) (b := 8), show x ^ 2 + 2 * x - 8 = 1 * (x - -4) * (x - 2) by ring]
  exact (med_nicla 1 (-4) 2 x one_pos (by norm_num)).1

/-- Preveri se 2: 3x² > 2x + 1 ⇔ 3x² − 2x − 1 > 0 ⇔ x < −1/3 ali x > 1; x = −1 je rešitev (izgubi se pri deljenju z x).
trditev: MAT-SS-2/kvadratna-neenacba#preveri2
besedilo: »Najprej $3x^2 - 2x - 1 > 0$, ničli $-\dfrac{1}{3}$ in $1$, parabola je odprta navzgor, rešitev $\left(-\infty, -\dfrac{1}{3}\right) \cup (1, \infty)$.« -/
theorem preveri2 (x : ℝ) : (3 * x ^ 2 > 2 * x + 1 ↔ x < -1 / 3 ∨ 1 < x) ∧ 3 * (-1 : ℝ) ^ 2 > 2 * (-1) + 1 := by
  refine ⟨?_, by norm_num⟩
  rw [gt_iff_lt, ← sub_pos (a := 3 * x ^ 2) (b := 2 * x + 1), show 3 * x ^ 2 - (2 * x + 1) = 3 * (x - -1 / 3) * (x - 1) by ring]
  exact (med_nicla 3 (-1 / 3) 1 x (by norm_num) (by norm_num)).1

/-- Preveri se 3: x² − 4x + 3 < 0 ⇔ 1 < x < 3 (teme (2, −1)); po premiku za 2 navzgor je teme (2, 1),
D = 16 − 20 = −4 < 0, x² − 4x + 5 < 0 nima rešitve (x² − 4x + 5 > 0 velja povsod).
trditev: MAT-SS-2/kvadratna-neenacba#preveri3
besedilo: »Teme je bilo v $(2, -1)$, po premiku je v $(2, 1)$. $D = 16 - 20 = -4 < 0$, parabola je vsa nad osjo, zato $x^2 - 4x + 5 < 0$ nima rešitve.« -/
theorem preveri3 : (∀ x : ℝ, x ^ 2 - 4 * x + 3 < 0 ↔ 1 < x ∧ x < 3) ∧ (2 : ℝ) ^ 2 - 4 * 2 + 3 = -1 ∧
    (2 : ℝ) ^ 2 - 4 * 2 + 5 = 1 ∧ ((-4 : ℝ) ^ 2 - 4 * 1 * 5 = 16 - 20 ∧ (16 : ℝ) - 20 = -4) ∧
    {x : ℝ | x ^ 2 - 4 * x + 5 < 0} = ∅ ∧ ∀ x : ℝ, 0 < x ^ 2 - 4 * x + 5 := by
  have hpos : ∀ x : ℝ, 0 < x ^ 2 - 4 * x + 5 := fun x => by
    have := (D_neg_predznak 1 (-4) 5 (by norm_num)).1 one_pos x; linarith
  refine ⟨fun x => (simulacija x).1, by norm_num, by norm_num, by norm_num, ?_, hpos⟩
  refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hx' : x ^ 2 - 4 * x + 5 < 0 := hx
  linarith [hpos x]

/-- Preveri se 4: x² − 9 < 0 ⇔ −3 < x < 3; (−5)² = 25 ni < 9, 4² − 9 = 7 > 0.
trditev: MAT-SS-2/kvadratna-neenacba#preveri4
besedilo: »Ničli sta $-3$ in $3$. Parabola je odprta navzgor, pod osjo je med ničlama, torej $(-3, 3)$.« -/
theorem preveri4 (x : ℝ) : (x ^ 2 - 9 < 0 ↔ -3 < x ∧ x < 3) ∧ ¬ ((-5 : ℝ) ^ 2 < 9) ∧ (4 : ℝ) ^ 2 - 9 = 7 :=
  ⟨(napaka_obrat x).2, by norm_num, by norm_num⟩

/-- Preveri se 5: −x² + 6x − 8 ≥ 0 ⇔ 2 ≤ x ≤ 4 (ničli 2, 4, f(2) = 0).
trditev: MAT-SS-2/kvadratna-neenacba#preveri5
besedilo: »Ničli sta $2$ in $4$. Parabola je odprta navzdol, nad osjo je med ničlama; neenačaj je nestrog, zato ničli vključimo.« -/
theorem preveri5 (x : ℝ) : (-x ^ 2 + 6 * x - 8 ≥ 0 ↔ 2 ≤ x ∧ x ≤ 4) ∧ -(2 : ℝ) ^ 2 + 6 * 2 - 8 = 0 := by
  refine ⟨?_, by norm_num⟩
  rw [ge_iff_le, show -x ^ 2 + 6 * x - 8 = -1 * (x - 2) * (x - 4) by ring]
  exact (med_nicla_neg (-1) 2 4 x (by norm_num) (by norm_num)).2.1

/-- Preveri se 6: x² − 2x − 8 = (x + 2)(x − 4) < 0 ⇔ −2 < x < 4; cele rešitve so −1, 0, 1, 2, 3 (pet);
f(−2) = 0 ni < 0, dolžina intervala 4 − (−2) = 6.
trditev: MAT-SS-2/kvadratna-neenacba#preveri6
besedilo: »Ničli sta $-2$ in $4$ (razcep $(x + 2)(x - 4)$). Parabola je odprta navzgor, pod osjo je med ničlama: $x \in (-2, 4)$. Cela števila v njem so $-1$, $0$, $1$, $2$ in $3$, torej $5$.« -/
theorem preveri6 : (∀ x : ℝ, x ^ 2 - 2 * x - 8 < 0 ↔ -2 < x ∧ x < 4) ∧
    {n : ℤ | n ^ 2 - 2 * n - 8 < 0} = Icc (-1) 3 ∧ (Finset.Icc (-1 : ℤ) 3).card = 5 ∧
    ¬ ((-2 : ℝ) ^ 2 - 2 * (-2) - 8 < 0) ∧ (4 : ℝ) - (-2) = 6 := by
  refine ⟨fun x => ?_, ?_, by simp, by norm_num, by norm_num⟩
  · rw [show x ^ 2 - 2 * x - 8 = 1 * (x - -2) * (x - 4) by ring]
    exact (med_nicla 1 (-2) 4 x one_pos (by norm_num)).2.2.1
  · ext n
    show n ^ 2 - 2 * n - 8 < 0 ↔ -1 ≤ n ∧ n ≤ 3
    constructor
    · intro h
      constructor
      · by_contra hn
        push Not at hn
        nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ -(n + 2)) (by linarith : (0 : ℤ) ≤ 4 - n)]
      · by_contra hn
        push Not at hn
        nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ n + 2) (by linarith : (0 : ℤ) ≤ n - 4)]
    · rintro ⟨h1, h2⟩
      nlinarith [mul_pos (by linarith : (0 : ℤ) < n + 2) (by linarith : (0 : ℤ) < 4 - n)]

/-- Preveri se 7: 1500 − 20x² > 1320 ⇔ 180 − 20x² > 0 ⇔ x² < 9 ⇔ −3 < x < 3; odsek je dolg 3 − (−3) = 6 km.
trditev: MAT-SS-2/kvadratna-neenacba#preveri7
besedilo: »$1500 - 20x^2 > 1320$ da $180 - 20x^2 > 0$, torej $x^2 < 9$ in $x \in (-3, 3)$. Odsek je dolg $3 - (-3) = 6\,\text{km}$.« -/
theorem preveri7 (x : ℝ) : (1500 - 20 * x ^ 2 > 1320 ↔ 180 - 20 * x ^ 2 > 0) ∧
    (180 - 20 * x ^ 2 > 0 ↔ x ^ 2 < 9) ∧ (x ^ 2 < 9 ↔ -3 < x ∧ x < 3) ∧ (3 : ℝ) - (-3) = 6 := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, ?_, by norm_num⟩
  rw [← sub_neg (a := x ^ 2) (b := 9), show x ^ 2 - 9 = 1 * (x - -3) * (x - 3) by ring]
  exact (med_nicla 1 (-3) 3 x one_pos (by norm_num)).2.2.1

/-- Korak za korakom 1: x² + 2x > 8 ⇔ x² + 2x − 8 > 0.
trditev: MAT-SS-2/kvadratna-neenacba#korak-nic
besedilo: »**Na desni naj bo nič:** $x^2 + 2x - 8 > 0$.« -/
theorem korak_nic (x : ℝ) : x ^ 2 + 2 * x > 8 ↔ x ^ 2 + 2 * x - 8 > 0 := (korak_za_korakom x).1

/-- Korak za korakom 2: x² + 2x − 8 = ax² + bx + c za vse x natanko pri a = 1, b = 2, c = −8.
trditev: MAT-SS-2/kvadratna-neenacba#korak-koeficienti
besedilo: »$a = 1$, $b = 2$, $c = -8$.« -/
theorem korak_koeficienti (a b c : ℝ) : (∀ x : ℝ, x ^ 2 + 2 * x - 8 = a * x ^ 2 + b * x + c) ↔ a = 1 ∧ b = 2 ∧ c = -8 := by
  constructor
  · intro h
    have h0 := h 0
    have h1 := h 1
    have h2 := h (-1)
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩ x; ring

/-- Korak za korakom 3: D = 2² − 4·1·(−8) = 4 + 32 = 36.
trditev: MAT-SS-2/kvadratna-neenacba#korak-d
besedilo: »$D = 2^2 - 4 \cdot 1 \cdot (-8) = 4 + 32 = 36$.« -/
theorem korak_D : discrim (1 : ℝ) 2 (-8) = 2 ^ 2 - 4 * 1 * (-8) ∧ (2 : ℝ) ^ 2 - 4 * 1 * (-8) = 4 + 32 ∧ (4 : ℝ) + 32 = 36 := by
  norm_num [discrim]

/-- Korak za korakom 4: ničli x² + 2x − 8 sta natanko (−2 − 6)/2 = −4 in (−2 + 6)/2 = 2.
trditev: MAT-SS-2/kvadratna-neenacba#korak-nicli
besedilo: »$x_{1,2} = \dfrac{-2 \pm 6}{2}$, torej $x_1 = -4$ in $x_2 = 2$.« -/
theorem korak_nicli (x : ℝ) : (x ^ 2 + 2 * x - 8 = 0 ↔ x = (-2 - 6) / 2 ∨ x = (-2 + 6) / 2) ∧ (-2 - 6) / 2 = (-4 : ℝ) ∧
    (-2 + 6) / 2 = (2 : ℝ) := ⟨nicli_iz one_ne_zero (by ring), by norm_num, by norm_num⟩

/-- Korak za korakom 5: a = 1 > 0; graf x² + 2x − 8 je nad osjo natanko levo od −4 in desno od 2.
trditev: MAT-SS-2/kvadratna-neenacba#korak-skica
besedilo: »$a > 0$, parabola odprta navzgor, nad osjo je levo od $-4$ in desno od $2$.« -/
theorem korak_skica (x : ℝ) : (1 : ℝ) > 0 ∧ (0 < x ^ 2 + 2 * x - 8 ↔ x < -4 ∨ 2 < x) :=
  ⟨one_pos, (med_iz one_pos (by norm_num) (by ring)).1⟩

/-- Korak za korakom, tabela: za x = −5 je x² + 2x = 25 − 10 = 15 > 8, zato je −5 rešitev; levo od −4 so vsi x rešitve.
trditev: MAT-SS-2/kvadratna-neenacba#korak-preizkus-levo
besedilo: »| $-5$ | $25 - 10 = 15$ | da |« -/
theorem korak_preizkus_levo : (-5 : ℝ) ^ 2 + 2 * (-5) = 25 - 10 ∧ (25 : ℝ) - 10 = 15 ∧ (15 : ℝ) > 8 ∧ ∀ x : ℝ, x < -4 → x ^ 2 + 2 * x > 8 :=
  ⟨by norm_num, by norm_num, by norm_num, fun x hx => (korak_za_korakom x).2.2.2.1.2 (Or.inl hx)⟩
/-- Predpostavka trditve `korak_preizkus_levo` se da izpolniti. -/
example := korak_preizkus_levo.2.2.2 (-5) (by norm_num)

/-- Korak za korakom, tabela: za x = 3 je x² + 2x = 9 + 6 = 15 > 8, zato je 3 rešitev; desno od 2 so vsi x rešitve.
trditev: MAT-SS-2/kvadratna-neenacba#korak-preizkus-desno
besedilo: »| $3$ | $9 + 6 = 15$ | da |« -/
theorem korak_preizkus_desno : (3 : ℝ) ^ 2 + 2 * 3 = 9 + 6 ∧ (9 : ℝ) + 6 = 15 ∧ (15 : ℝ) > 8 ∧ ∀ x : ℝ, 2 < x → x ^ 2 + 2 * x > 8 :=
  ⟨by norm_num, by norm_num, by norm_num, fun x hx => (korak_za_korakom x).2.2.2.1.2 (Or.inr hx)⟩
/-- Predpostavka trditve `korak_preizkus_desno` se da izpolniti. -/
example := korak_preizkus_desno.2.2.2 3 (by norm_num)

/-- Preveri se 1, napačna pot »ničli«: za f(x) = (1600 − 25x²) − 1200 je f(x) = 0 natanko na višini 1200, to je pri
x = ±4; ti točki ne rešita f(x) > 0, rešitev je cel interval (−4, 4).
trditev: MAT-SS-2/kvadratna-neenacba#preveri1-nicli
besedilo: »Ničli sta rešitvi enačbe $f(x) = 0$: tam je cesta natanko na snežni meji. Neenačba sprašuje po vseh točkah nad njo.« -/
theorem preveri1_nicli : (∀ x : ℝ, 1600 - 25 * x ^ 2 - 1200 = 0 ↔ 1600 - 25 * x ^ 2 = 1200) ∧
    {x : ℝ | 1600 - 25 * x ^ 2 - 1200 = 0} = {-4, 4} ∧ {x : ℝ | 0 < 1600 - 25 * x ^ 2 - 1200} = Ioo (-4) 4 ∧
    Disjoint ({-4, 4} : Set ℝ) (Ioo (-4) 4) := by
  refine ⟨fun x => sub_eq_zero, Set.ext fun x => nicli_iz (a := -25) (by norm_num) (by ring),
    Set.ext fun x => (med_iz_neg (a := -25) (by norm_num) (by norm_num) (by ring)).1, ?_⟩
  rw [Set.disjoint_left]; rintro x (rfl | rfl) h
  · exact lt_irrefl _ h.1
  · exact lt_irrefl _ h.2

/-- Preveri se 1: rešitev f(x) > 0 je množica abscis tistih točk grafa y = f(x), ki ležijo nad osjo x.
trditev: MAT-SS-2/kvadratna-neenacba#preveri1-graf
besedilo: »Neenačba $f(x) > 0$ sprašuje, za katere $x$ je graf nad osjo $x$; rešitev je množica takih $x$, zapisana z intervali.« -/
theorem preveri1_graf (f : ℝ → ℝ) : Prod.fst '' ({P : ℝ × ℝ | P.2 = f P.1} ∩ {P : ℝ × ℝ | 0 < P.2}) = {x | 0 < f x} := by
  ext x
  constructor
  · rintro ⟨⟨u, w⟩, ⟨h1, h2⟩, rfl⟩
    have h1' : w = f u := h1
    have h2' : 0 < w := h2
    rw [h1'] at h2'; exact h2'
  · exact fun h => ⟨(x, f x), ⟨rfl, h⟩, rfl⟩

/-- Preveri se 2, napačna pot »deliš z x«: x = −1 reši 3x² > 2x + 1, ne reši pa deljene neenačbe 3x > 2 + 1/x; neenačbi
torej nista enakovredni.
trditev: MAT-SS-2/kvadratna-neenacba#preveri2-deljenje
besedilo: »Z $x$ ne smeš deliti: ne veš, ali je pozitiven, in izgubiš rešitve (na primer $x = -1$).« -/
theorem preveri2_deljenje : (3 * (-1 : ℝ) ^ 2 > 2 * (-1) + 1 ∧ ¬ 3 * (-1 : ℝ) > 2 + 1 / (-1)) ∧
    ¬ ∀ x : ℝ, x ≠ 0 → (3 * x ^ 2 > 2 * x + 1 ↔ 3 * x > 2 + 1 / x) := by
  have h : 3 * (-1 : ℝ) ^ 2 > 2 * (-1) + 1 ∧ ¬ 3 * (-1 : ℝ) > 2 + 1 / (-1) := by norm_num
  exact ⟨h, fun g => h.2 ((g (-1) (by norm_num)).1 h.1)⟩

/-- Preveri se 3, napačna pot »vsa realna števila«: D = −4 < 0 in a = 1 > 0, zato x² − 4x + 5 > 0 reši vsak x, x² − 4x + 5 < 0 pa nobeden.
trditev: MAT-SS-2/kvadratna-neenacba#preveri3-vsa
besedilo: »Pri $D < 0$ ima izraz povsod predznak $a$, torej je povsod pozitiven. Vsa realna števila rešijo $x^2 - 4x + 5 > 0$, ne $< 0$.« -/
theorem preveri3_vsa : discrim (1 : ℝ) (-4) 5 < 0 ∧ {x : ℝ | x ^ 2 - 4 * x + 5 > 0} = univ ∧
    {x : ℝ | x ^ 2 - 4 * x + 5 < 0} = ∅ ∧ (∅ : Set ℝ) ≠ univ :=
  ⟨by norm_num [discrim], eq_univ_of_forall preveri3.2.2.2.2.2, preveri3.2.2.2.2.1, empty_ne_univ⟩

/-- Preveri se 4, napačna pot (−∞, 3): −5 < 3, a (−5)² = 25 ni manjše od 9, zato (−∞, 3) ni rešitev x² − 9 < 0.
trditev: MAT-SS-2/kvadratna-neenacba#preveri4-korenjenje
besedilo: »To dobiš s »korenjenjem« v $x < 3$. Pozabil si na negativna števila: $(-5)^2 = 25$ ni manjše od $9$.« -/
theorem preveri4_korenjenje : (-5 : ℝ) ∈ Iio 3 ∧ (-5 : ℝ) ^ 2 = 25 ∧ ¬ (25 : ℝ) < 9 ∧ {x : ℝ | x ^ 2 - 9 < 0} ≠ Iio 3 := by
  refine ⟨show (-5 : ℝ) < 3 by norm_num, by norm_num, by norm_num, fun h => ?_⟩
  have m : (-5 : ℝ) ∈ {x : ℝ | x ^ 2 - 9 < 0} := by rw [h]; exact show (-5 : ℝ) < 3 by norm_num
  have m' : (-5 : ℝ) ^ 2 - 9 < 0 := m
  norm_num at m'

/-- Preveri se 4, napačna pot (−∞, −3) ∪ (3, ∞): to je rešitev x² − 9 > 0; x² − 9 < 0 velja med ničlama, na (−3, 3), množici sta tuji.
trditev: MAT-SS-2/kvadratna-neenacba#preveri4-zunaj
besedilo: »To je rešitev $x^2 - 9 > 0$. Pri $a > 0$ je graf pod osjo med ničlama, ne zunaj njiju.« -/
theorem preveri4_zunaj : {x : ℝ | x ^ 2 - 9 > 0} = Iio (-3) ∪ Ioi 3 ∧ {x : ℝ | x ^ 2 - 9 < 0} = Ioo (-3) 3 ∧
    Disjoint {x : ℝ | x ^ 2 - 9 > 0} {x : ℝ | x ^ 2 - 9 < 0} :=
  ⟨Set.ext fun x => sub_pos.trans (napaka_korenjenje x).1, Set.ext fun x => (napaka_obrat x).2,
    Set.disjoint_left.2 fun _ (h : _ > _) (g : _ < _) => lt_asymm h g⟩

/-- Preveri se 4, napačna pot (3, ∞): tam je x² − 9 > 0, npr. 4² − 9 = 7 > 0, zato noben tak x ne reši x² − 9 < 0.
trditev: MAT-SS-2/kvadratna-neenacba#preveri4-desno
besedilo: »Tu je graf nad osjo, na primer $4^2 - 9 = 7 > 0$.« -/
theorem preveri4_desno : ((4 : ℝ) ^ 2 - 9 = 7 ∧ (7 : ℝ) > 0) ∧ ∀ x ∈ Ioi (3 : ℝ), x ^ 2 - 9 > 0 ∧ ¬ x ^ 2 - 9 < 0 := by
  refine ⟨by norm_num, fun x (hx : 3 < x) => ?_⟩
  have h : x ^ 2 - 9 > 0 := sub_pos.2 ((napaka_korenjenje x).1.2 (Or.inr hx))
  exact ⟨h, h.not_gt⟩
/-- Predpostavka trditve `preveri4_desno` se da izpolniti. -/
example := preveri4_desno.2 4 (show (3 : ℝ) < 4 by norm_num)

/-- Preveri se 5, napačna pot (−∞, 2] ∪ [4, ∞): to je rešitev x² − 6x + 8 ≥ 0 (množenje z −1 brez obrata); pri a = −1 < 0 je
−x² + 6x − 8 ≥ 0 med ničlama, enakovredno x² − 6x + 8 ≤ 0, rešitvi sta različni.
trditev: MAT-SS-2/kvadratna-neenacba#preveri5-obrat
besedilo: »Tako bi bilo pri $a > 0$. Tu je $a = -1 < 0$, parabola je odprta navzdol in nad osjo med ničlama. Enako napako narediš, če pomnožiš z $-1$ in ne obrneš neenačaja.« -/
theorem preveri5_obrat : {x : ℝ | x ^ 2 - 6 * x + 8 ≥ 0} = Iic 2 ∪ Ici 4 ∧ (-1 : ℝ) < 0 ∧
    {x : ℝ | -x ^ 2 + 6 * x - 8 ≥ 0} = Icc 2 4 ∧ (∀ x : ℝ, -x ^ 2 + 6 * x - 8 ≥ 0 ↔ x ^ 2 - 6 * x + 8 ≤ 0) ∧
    (Iic 2 ∪ Ici 4 : Set ℝ) ≠ Icc 2 4 := by
  refine ⟨Set.ext fun x => (med_iz one_pos (by norm_num) (by ring)).2.1, by norm_num, Set.ext fun x => (preveri5 x).1,
    fun x => by constructor <;> intro h <;> linarith, fun h => ?_⟩
  have m : (3 : ℝ) ∈ (Iic 2 ∪ Ici 4 : Set ℝ) := by rw [h]; constructor <;> norm_num
  rcases m with (m : (3 : ℝ) ≤ 2) | (m : (4 : ℝ) ≤ 3) <;> norm_num at m

/-- Preveri se 5, napačna pot (2, 4): f(2) = 0 ≥ 0, zato je 2 rešitev, v (2, 4) pa ni; (2, 4) torej ni rešitev.
trditev: MAT-SS-2/kvadratna-neenacba#preveri5-nestrog
besedilo: »Neenačaj $\ge$ je nestrog, zato ničli spadata v rešitev: $f(2) = 0 \ge 0$.« -/
theorem preveri5_nestrog : (-(2 : ℝ) ^ 2 + 6 * 2 - 8 = 0 ∧ -(4 : ℝ) ^ 2 + 6 * 4 - 8 = 0) ∧
    2 ∈ {x : ℝ | -x ^ 2 + 6 * x - 8 ≥ 0} ∧ 4 ∈ {x : ℝ | -x ^ 2 + 6 * x - 8 ≥ 0} ∧ {x : ℝ | -x ^ 2 + 6 * x - 8 ≥ 0} ≠ Ioo 2 4 := by
  have h2 : (2 : ℝ) ∈ {x : ℝ | -x ^ 2 + 6 * x - 8 ≥ 0} := (preveri5 2).1.2 (by norm_num)
  refine ⟨by norm_num, h2, (preveri5 4).1.2 (by norm_num), fun h => ?_⟩
  rw [h] at h2; exact lt_irrefl _ h2.1

/-- Preveri se 6, napačna pot 7: v [−2, 4] je 7 celih števil, a f(−2) = 0 in f(4) = 0 nista < 0; rešitev je 5.
trditev: MAT-SS-2/kvadratna-neenacba#preveri6-sedem
besedilo: »Šteješ tudi ničli $-2$ in $4$. Neenačaj $<$ je strog: $f(-2) = 0$ ni manjše od $0$.« -/
theorem preveri6_sedem : (Finset.Icc (-2 : ℤ) 4).card = 7 ∧ ((-2 : ℤ) ^ 2 - 2 * (-2) - 8 = 0 ∧ (4 : ℤ) ^ 2 - 2 * 4 - 8 = 0) ∧
    ¬ (0 : ℤ) < 0 ∧ {n : ℤ | n ^ 2 - 2 * n - 8 < 0}.ncard = 5 ∧ 7 ≠ 5 := by
  refine ⟨by simp, by norm_num, lt_irrefl 0, ?_, by norm_num⟩
  rw [preveri6.2.1, ← Finset.coe_Icc, Set.ncard_coe_finset, preveri6.2.2.1]

/-- Preveri se 6, napačna pot 6: dolžina intervala (−2, 4) je 4 − (−2) = 6, celih števil v njem pa je 5.
trditev: MAT-SS-2/kvadratna-neenacba#preveri6-dolzina
besedilo: »To je dolžina intervala, $4 - (-2) = 6$, ne število celih števil v njem.« -/
theorem preveri6_dolzina : (4 : ℝ) - (-2) = 6 ∧ {x : ℝ | x ^ 2 - 2 * x - 8 < 0} = Ioo (-2) 4 ∧
    {n : ℤ | n ^ 2 - 2 * n - 8 < 0}.ncard = 5 ∧ 6 ≠ 5 :=
  ⟨by norm_num, Set.ext fun x => preveri6.1 x, preveri6_sedem.2.2.2.1, by norm_num⟩

/-- Preveri se 7, napačna pot 3: x² < 9 ⇔ −3 < x < 3; odsek sega 3 km na vsako stran vrha, skupaj 6, zato je 3 le pol.
trditev: MAT-SS-2/kvadratna-neenacba#preveri7-pol
besedilo: »To je le pol odseka, vzhodno od vrha. Iz $x^2 < 9$ sledi $-3 < x < 3$, odsek sega $3\,\text{km}$ na vsako stran.« -/
theorem preveri7_pol : (∀ x : ℝ, x ^ 2 < 9 ↔ -3 < x ∧ x < 3) ∧ (3 : ℝ) - 0 = 3 ∧ (0 : ℝ) - (-3) = 3 ∧
    (3 : ℝ) = (3 - (-3)) / 2 ∧ (3 : ℝ) ≠ 6 :=
  ⟨fun x => (preveri7 x).2.2.1, by norm_num, by norm_num, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_SS_2.KvadratnaNeenacba
