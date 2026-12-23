/-
Obrazci generatorjev nalog, deseti sveženj (server/practice/generators/*.js, polje `formula`, ki ga učenec vidi pod
»Pokaži formulo«); nadaljevanje Obrazci9.lean. Tu: regresija in korelacija, aritmetična sredina po metodi korakov,
Bernoullijevo zaporedje, poti po mreži in hipergeometrična verjetnost, naklonski kot premice in tangente, kot med
premicama, tangenta na krožnico, dve zrcaljenji, premice in ravnine v prostoru (smerni kosinusi, koti, vzporednost,
pravokotnost, Hessejeva oblika, lega premice in ravnine), ploščine z določenim integralom, odvedljivost odsekoma
podane funkcije. Dogovori zapisa so v Obrazci.lean (koti v radianih: 180° = π, 360° = 2π).

Zapis v docstringu (bere ga scripts/lean-popis.mjs): `obrazec: »<dobesedni niz iz polja formula>«`.
Modeli:
* Statistika: n podatkov (xᵢ, yᵢ), i ∈ Fin n; x̄ = (Σ xᵢ)/n; S_xy = Σ (xᵢ − x̄)(yᵢ − ȳ), S_xx = S x x;
  b_yx = S_xy/S_xx, b_xy = S_yx/S_yy; r = S_xy/√(S_xx S_yy).
* Bernoullijevo zaporedje: P_n(k) = C(n, k) pᵏ qⁿ⁻ᵏ, q = 1 − p; P(X ≥ m) = Σ_{k=m}^{n} P_n(k).
* Pot po mreži iz (0, 0) s koraki desno in gor je zaporedje korakov; določa jo množica mest korakov gor. Izbira k oseb
  iz a deklet in b fantov je k-elementna podmnožica Fin a ⊕ Fin b; »toLeft« so izbrana dekleta.
* Ravnina je ℂ (x = Re, y = Im); premica s smernim koeficientom k ima smerni vektor 1 + ki; naklonski kot je arg.
  Zrcaljenje čez premico skozi izhodišče je `reflection` na njej (`ℝ ∙ e^{ia}`).
* Prostor je `EuclideanSpace ℝ (Fin 3)`, vektor (a, b, c) je `vek a b c`. Kot med vektorjema je `angle` ∈ [0, π];
  kot med premicama (in med ravninama, prek normal) je ostri kot min(∠(u, v), π − ∠(u, v)) (`kotPremic`); kot med
  premico in ravnino je kot med smerjo b in njeno pravokotno projekcijo p na ravnino. Premica in ravnina sta afina
  podprostora (`AffineSubspace`, `line[ℝ, A, B]`), vzporednost je `Parallel` (∥, enaki smeri).
* Ploščina lika je Lebesguova mera (`volume`) v ℝ × ℝ; lik med grafoma f ≤ g nad [a, b] je `regionBetween f g`
  (odprt v smeri y, kar ploščine ne spremeni).
* Odsekoma podana funkcija: f(x) = f₁(x) za x ≤ a, f(x) = f₂(x) za x > a, f₁ in f₂ odvedljivi v a.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.Obrazci10

open Real

/-! ## Regresija, korelacija, sredina -/

section Statistika

open Finset

variable {n : ℕ}

/-- Aritmetična sredina z̄ = (Σ zᵢ)/n. -/

noncomputable def sr (z : Fin n → ℝ) : ℝ := (∑ i, z i) / n
/-- S_xy = Σ (xᵢ − x̄)(yᵢ − ȳ) (vsota produktov odklonov). -/
noncomputable def S (x y : Fin n → ℝ) : ℝ := ∑ i, (x i - sr x) * (y i - sr y)

private lemma vsota_sr (hn : 0 < n) (z : Fin n → ℝ) : ∑ i, z i = n * sr z := by
  have : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  unfold sr; field_simp

/-- Računski obliki vsot odklonov (n podatkov).
obrazec: »S_{xy} = \sum xy - \frac{\sum x \sum y}{n},\ S_{xx} = \sum x^2 - \frac{(\sum x)^2}{n}« -/
theorem S_racun (hn : 0 < n) (x y : Fin n → ℝ) :
    S x y = ∑ i, x i * y i - (∑ i, x i) * (∑ i, y i) / n ∧
    S x x = ∑ i, x i ^ 2 - (∑ i, x i) ^ 2 / n := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have key : ∀ y : Fin n → ℝ, S x y = ∑ i, x i * y i - (∑ i, x i) * (∑ i, y i) / n := by
    intro y
    unfold S
    have e : ∀ i, (x i - sr x) * (y i - sr y) = x i * y i - sr y * x i - sr x * y i + sr x * sr y :=
      fun i => by ring
    simp_rw [e, sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const, card_univ, Fintype.card_fin,
      nsmul_eq_mul, vsota_sr hn x, vsota_sr hn y]
    field_simp; ring
  refine ⟨key y, ?_⟩
  rw [key x]; simp_rw [sq]

/-- Ostanki premice a + b x z b = S_xy/S_xx, a = ȳ − b x̄ imajo vsoto 0 in so pravokotni na x. -/
private lemma ostanki (hn : 0 < n) (x y : Fin n → ℝ) (hS : S x x ≠ 0) :
    let b := S x y / S x x
    let a := sr y - b * sr x
    ∑ i, (y i - a - b * x i) = 0 ∧ ∑ i, (y i - a - b * x i) * x i = 0 := by
  intro b a
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have h0 : ∑ i, (y i - a - b * x i) = 0 := by
    simp only [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, ← mul_sum,
      vsota_sr hn x, vsota_sr hn y, a]
    ring
  refine ⟨h0, ?_⟩
  have h1 : ∑ i, (y i - a - b * x i) * x i = ∑ i, (y i - a - b * x i) * (x i - sr x) := by
    have : ∑ i, (y i - a - b * x i) * (x i - sr x) =
        ∑ i, (y i - a - b * x i) * x i - sr x * ∑ i, (y i - a - b * x i) := by
      rw [mul_sum, ← sum_sub_distrib]; apply sum_congr rfl; intro i _; ring
    rw [this, h0]; ring
  rw [h1]
  have h2 : ∀ i, (y i - a - b * x i) * (x i - sr x) =
      (x i - sr x) * (y i - sr y) - b * ((x i - sr x) * (x i - sr x)) := by
    intro i; simp only [a]; ring
  simp_rw [h2, sum_sub_distrib, ← mul_sum]
  change S x y - b * S x x = 0
  simp only [b]; field_simp; ring

/-- Regresijska premica y na x po metodi najmanjših kvadratov: premica y = a + bx z b = S_xy/S_xx in a = ȳ − b x̄
ima najmanjšo vsoto kvadratov odstopanj Σ(yᵢ − a − bxᵢ)² med vsemi premicami y = a' + b'x (S_xx ≠ 0).
obrazec: »b = \frac{S_{xy}}{S_{xx}}«
obrazec: »b = \frac{S_{xy}}{S_{xx}},\ a = \bar{y} - b\bar{x}« -/
theorem regresija (hn : 0 < n) (x y : Fin n → ℝ) (hS : S x x ≠ 0) (a' b' : ℝ) :
    ∑ i, (y i - (sr y - S x y / S x x * sr x) - S x y / S x x * x i) ^ 2 ≤ ∑ i, (y i - a' - b' * x i) ^ 2 := by
  obtain ⟨h0, h1⟩ := ostanki hn x y hS
  set b := S x y / S x x
  set a := sr y - b * sr x
  have e : ∀ i, (y i - a' - b' * x i) ^ 2 = (y i - a - b * x i) ^ 2
      - 2 * (a' - a) * (y i - a - b * x i) - 2 * (b' - b) * ((y i - a - b * x i) * x i)
      + ((a' - a) + (b' - b) * x i) ^ 2 := fun i => by ring
  simp_rw [e, sum_add_distrib, sum_sub_distrib, ← mul_sum, h0, h1]
  have : 0 ≤ ∑ i, ((a' - a) + (b' - b) * x i) ^ 2 := sum_nonneg fun i _ => sq_nonneg _
  linarith

/-- Napoved z regresijsko premico: premica a + b·x z a = ȳ − b x̄, b = S_xy/S_xx (po izreku `regresija` je to premica
najmanjših kvadratov, S_xx ≠ 0) ima v točki x vrednost ŷ = ȳ + S_xy/S_xx · (x − x̄).
obrazec: »\hat{y} = \bar{y} + \frac{S_{xy}}{S_{xx}}(x - \bar{x})« -/
theorem napoved (x y : Fin n → ℝ) (t : ℝ) :
    (sr y - S x y / S x x * sr x) + S x y / S x x * t = sr y + S x y / S x x * (t - sr x) := by ring

/-- Regresijski premici y na x (y = ȳ + b_yx(x − x̄)) in x na y (x = x̄ + b_xy(y − ȳ)) gresta skozi (x̄, ȳ); ko
b_yx·b_xy ≠ 1 (premici nista isti), je to njuno edino presečišče.
obrazec: »(\bar{x}, \bar{y}) = \text{intersection of the two lines}« -/
theorem presecisce (x y : Fin n → ℝ) (u v : ℝ) :
    let byx := S x y / S x x
    let bxy := S y x / S y y
    (sr y = (sr y - byx * sr x) + byx * sr x ∧ sr x = (sr x - bxy * sr y) + bxy * sr y) ∧
    (byx * bxy ≠ 1 → v = (sr y - byx * sr x) + byx * u → u = (sr x - bxy * sr y) + bxy * v →
      u = sr x ∧ v = sr y) := by
  intro byx bxy
  refine ⟨⟨by ring, by ring⟩, fun hne h1 h2 => ?_⟩
  have hu : (u - sr x) * (1 - byx * bxy) = 0 := by
    have ha : u - sr x = bxy * (v - sr y) := by linarith
    have hb : v - sr y = byx * (u - sr x) := by linarith
    linear_combination ha + bxy * hb
  have hu' : u = sr x := by
    rcases mul_eq_zero.1 hu with h | h
    · linarith
    · exact absurd (by linarith) hne
  refine ⟨hu', ?_⟩
  rw [h1, hu']; ring

/-- Korelacijski koeficient r = S_xy/√(S_xx S_yy) (S_xx, S_yy > 0): r² = b_yx b_xy, |r| = √(b_yx b_xy), r je pozitiven
natanko tedaj, ko sta pozitivna regresijska koeficienta b_yx in b_xy (zato r = ±√(b_yx b_xy) s predznakom
koeficientov), in −1 ≤ r ≤ 1.
obrazec: »r = \pm\sqrt{b_{yx} b_{xy}}«
obrazec: »-1 \le r \le 1« -/
theorem korelacija (x y : Fin n → ℝ) (hx : 0 < S x x) (hy : 0 < S y y) :
    let r := S x y / √(S x x * S y y)
    r ^ 2 = (S x y / S x x) * (S y x / S y y) ∧ |r| = √((S x y / S x x) * (S y x / S y y)) ∧
    -1 ≤ r ∧ r ≤ 1 ∧ (0 < r ↔ 0 < S x y / S x x) ∧ (0 < r ↔ 0 < S y x / S y y) := by
  intro r
  have hyx : S y x = S x y := by unfold S; apply sum_congr rfl; intro i _; ring
  have hp : 0 < S x x * S y y := mul_pos hx hy
  have h1 : r ^ 2 = (S x y / S x x) * (S y x / S y y) := by
    simp only [r]; rw [div_pow, Real.sq_sqrt hp.le, hyx]; field_simp
  have h2 : |r| = √((S x y / S x x) * (S y x / S y y)) := by
    rw [← h1, Real.sqrt_sq_eq_abs]
  have cs : S x y ^ 2 ≤ S x x * S y y := by
    unfold S
    have hs := Finset.sum_mul_sq_le_sq_mul_sq univ (fun i => x i - sr x) (fun i => y i - sr y)
    simpa [sq] using hs
  have h3 : r ^ 2 ≤ 1 := by
    simp only [r]; rw [div_pow, Real.sq_sqrt hp.le, div_le_one hp]; exact cs
  have hsq : 0 < √(S x x * S y y) := Real.sqrt_pos.2 hp
  exact ⟨h1, h2, (abs_le.1 (sq_le_one_iff_abs_le_one r |>.1 h3)).1, (abs_le.1 (sq_le_one_iff_abs_le_one r |>.1 h3)).2,
    by simp only [r]; rw [div_pos_iff_of_pos_right hsq, div_pos_iff_of_pos_right hx],
    by simp only [r]; rw [div_pos_iff_of_pos_right hsq, hyx, div_pos_iff_of_pos_right hy]⟩

/-- Aritmetična sredina frekvenčne porazdelitve po metodi korakov: u_i = (x_i − a)/h (h ≠ 0, Σ fᵢ ≠ 0),
x̄ = (Σ fᵢxᵢ)/Σ fᵢ = a + h·Σ fᵢuᵢ/Σ fᵢ.
obrazec: »\bar{x} = a + h \cdot \dfrac{\Sigma f_i u_i}{\Sigma f_i},\quad u_i = \dfrac{x_i - a}{h}« -/
theorem sredina_odmiki (m : ℕ) (f x : Fin m → ℝ) (a h : ℝ) (hh : h ≠ 0) (hf : ∑ i, f i ≠ 0) :
    (∑ i, f i * x i) / ∑ i, f i = a + h * ((∑ i, f i * ((x i - a) / h)) / ∑ i, f i) := by
  have e : ∑ i, f i * ((x i - a) / h) = ((∑ i, f i * x i) - a * ∑ i, f i) / h := by
    rw [eq_div_iff hh, sum_mul, mul_sum, ← sum_sub_distrib]; apply sum_congr rfl; intro i _
    field_simp
  rw [e]; field_simp; ring

end Statistika

/-! ## Bernoullijevo zaporedje, poti po mreži, hipergeometrična verjetnost -/

section Verjetnost

open Finset

/-- Binomska porazdelitev: P_n(k) = C(n,k) p^k q^(n−k), q = 1 − p. -/
noncomputable def Pn (n : ℕ) (p : ℝ) (k : ℕ) : ℝ := (n.choose k) * p ^ k * (1 - p) ^ (n - k)

private lemma vsota_ena (n : ℕ) (p : ℝ) : ∑ k ∈ range (n + 1), Pn n p k = 1 := by
  have := (add_pow p (1 - p) n).symm
  rw [show p + (1 - p) = 1 by ring, one_pow] at this
  rw [← this]; apply sum_congr rfl; intro k _; unfold Pn; ring

/-- Bernoullijevo zaporedje n poskusov z verjetnostjo uspeha p, q = 1 − p: P(X ≥ 1) = 1 − qⁿ in
P(X ≥ 2) = 1 − P_n(0) − P_n(1).
obrazec: »P(X \ge 1) = 1 - q^n«
obrazec: »P(X \ge 2) = 1 - P_n(0) - P_n(1)« -/
theorem bernoulli (n : ℕ) (p : ℝ) :
    ∑ k ∈ Icc 1 n, Pn n p k = 1 - (1 - p) ^ n ∧
    ∑ k ∈ Icc 2 n, Pn n p k = 1 - Pn n p 0 - Pn n p 1 := by
  have h := vsota_ena n p
  have r0 : range (n + 1) = insert 0 (Icc 1 n) := by
    ext k; simp; omega
  constructor
  · rw [r0, sum_insert (by simp)] at h
    have : Pn n p 0 = (1 - p) ^ n := by simp [Pn]
    linarith
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [Pn]
    have r1 : range (n + 1) = insert 0 (insert 1 (Icc 2 n)) := by
      ext k; simp; omega
    rw [r1, sum_insert (by simp), sum_insert (by simp)] at h
    linarith

/-- k-elementne podmnožice množice a + b elementov z natanko j elementi iz prvega dela: C(a, j)·C(b, k − j). -/
theorem izbor (a b j k : ℕ) (hj : j ≤ k) :
    #((univ : Finset (Finset (Fin a ⊕ Fin b))).filter (fun s => #s = k ∧ #s.toLeft = j)) =
      a.choose j * b.choose (k - j) := by
  have ha : a.choose j = #(powersetCard j (univ : Finset (Fin a))) := by simp
  have hb : b.choose (k - j) = #(powersetCard (k - j) (univ : Finset (Fin b))) := by simp
  rw [ha, hb, ← card_product]
  refine card_nbij' (fun s => (s.toLeft, s.toRight)) (fun p => p.1.disjSum p.2) ?_ ?_ ?_ ?_
  · intro s hs
    simp only [Finset.mem_coe, mem_filter, mem_univ, true_and, mem_product, mem_powersetCard,
      subset_univ] at hs ⊢
    refine ⟨hs.2, ?_⟩
    have := card_toLeft_add_card_toRight (u := s)
    omega
  · intro p hp
    simp only [Finset.mem_coe, mem_filter, mem_univ, true_and, mem_product, mem_powersetCard,
      subset_univ] at hp ⊢
    rw [card_disjSum, toLeft_disjSum, hp.1, hp.2]
    exact ⟨by omega, rfl⟩
  · intro s _; exact toLeft_disjSum_toRight
  · intro p _; simp

/-- Hipergeometrična verjetnost: iz a deklet (Fin a) in b fantov (Fin b) izberemo k oseb, vse izbire enako verjetne;
P(natanko j deklet) = C(a, j)·C(b, k − j)/C(n, k), n = a + b.
obrazec: »P(A) = \dfrac{\dbinom{a}{j}\dbinom{b}{k - j}}{\dbinom{n}{k}}« -/
theorem hipergeometricna (a b j k : ℕ) (hj : j ≤ k) :
    (#((univ : Finset (Finset (Fin a ⊕ Fin b))).filter (fun s => #s = k ∧ #s.toLeft = j)) : ℝ) /
      #((univ : Finset (Finset (Fin a ⊕ Fin b))).filter (fun s => #s = k)) =
      (a.choose j * b.choose (k - j) : ℕ) / ((a + b).choose k : ℕ) := by
  rw [izbor a b j k hj, ← Finset.powerset_univ, ← powersetCard_eq_filter, card_powersetCard, card_univ,
    Fintype.card_sum, Fintype.card_fin, Fintype.card_fin]

/-- Pot po mreži z N koraki: w i = true je korak gor, false korak desno. Po prvih m korakih je na
(število korakov desno, število korakov gor) med koraki z indeksom < m. -/
def polozaj {N : ℕ} (w : Fin N → Bool) (m : ℕ) : ℕ × ℕ :=
  (#{i | i.val < m ∧ w i = false}, #{i | i.val < m ∧ w i = true})

private lemma vsota {N : ℕ} (w : Fin N → Bool) {m : ℕ} (hm : m ≤ N) :
    (polozaj w m).1 + (polozaj w m).2 = m := by
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin N)).filter (fun i => i.val < m))
    (fun i => w i = false)
  rw [Fin.card_filter_val_lt, min_eq_right hm] at h
  simp only [filter_filter, Bool.not_eq_false] at h
  simpa [polozaj] using h

private lemma vse {N : ℕ} (w : Fin N → Bool) : polozaj w N = (#{i | w i = false}, #{i | w i = true}) := by
  simp [polozaj]

private lemma stevilo (N : ℕ) (P : Finset (Fin N) → Prop) [DecidablePred P] :
    #((univ : Finset (Fin N → Bool)).filter (fun w => P (univ.filter (fun i => w i = true)))) =
      #((univ : Finset (Finset (Fin N))).filter P) := by
  refine card_nbij' (fun w => univ.filter (fun i => w i = true)) (fun s i => decide (i ∈ s)) ?_ ?_ ?_ ?_
  · intro w hw; simpa using hw
  · intro s hs
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hs ⊢
    convert hs using 2; ext i; simp
  · intro w _; funext i; simp
  · intro s _; ext i; simp

/-- Vsaka pot iz (0, 0) v (x, y) ima x + y korakov. -/
theorem poti {N : ℕ} (w : Fin N → Bool) (x y : ℕ) (h : polozaj w N = (x, y)) : N = x + y := by
  have := vsota w (le_refl N); rw [h] at this; omega

/-- Poti iz (0, 0) v (x, y) s koraki desno in gor je C(x + y, y) (to so poti z x + y koraki, ki končajo v (x, y)).
obrazec: »N = \dbinom{a + b}{b}«
obrazec: »\text{poti do } (x, y) = \binom{x + y}{y}« -/
theorem stevilo_poti (x y : ℕ) :
    #((univ : Finset (Fin (x + y) → Bool)).filter (fun w => polozaj w (x + y) = (x, y))) = (x + y).choose y := by
  have e : ∀ w : Fin (x + y) → Bool, polozaj w (x + y) = (x, y) ↔ #(univ.filter (fun i => w i = true)) = y := by
    intro w
    have := vsota w (le_refl (x + y))
    constructor
    · intro h; rw [vse] at h; exact (Prod.mk.inj h).2
    · intro h; rw [vse] at this ⊢; simp only at this; ext <;> simp <;> omega
  simp_rw [e]
  rw [stevilo (x + y) (fun s => #s = y), ← powerset_univ, ← powersetCard_eq_filter, card_powersetCard,
    card_univ, Fintype.card_fin]

private lemma levo {m n : ℕ} (t : Finset (Fin m ⊕ Fin n)) :
    #t.toLeft = #((t.map finSumFinEquiv.toEmbedding).filter (fun j => j.val < m)) := by
  refine card_bij (fun i _ => Fin.castAdd n i) ?_ ?_ ?_
  · intro i hi
    simp only [mem_filter, mem_map_equiv, Fin.val_castAdd, Fin.is_lt, and_true]
    simpa using mem_toLeft.1 hi
  · intro i _ j _ h; exact Fin.castAdd_injective _ _ h
  · intro j hj
    simp only [mem_filter, mem_map_equiv] at hj
    refine ⟨⟨j.val, hj.2⟩, ?_, by ext; simp⟩
    rw [mem_toLeft]
    have : finSumFinEquiv.symm j = Sum.inl ⟨j.val, hj.2⟩ := by
      rw [Equiv.symm_apply_eq]; ext; simp
    rw [← this]; exact hj.1

/-- Poti iz A(0, 0) v B(c₁ + d₁, c₂ + d₂), ki gredo skozi C(c₁, c₂) (po nekem številu korakov so v C):
(A → C)·(C → B) = C(c₁ + c₂, c₂)·C(d₁ + d₂, d₂).
obrazec: »\text{skozi } C = (A \to C) \cdot (C \to B)« -/
theorem skozi_tocko (c₁ c₂ d₁ d₂ : ℕ) :
    #((univ : Finset (Fin ((c₁ + c₂) + (d₁ + d₂)) → Bool)).filter (fun w =>
        polozaj w ((c₁ + c₂) + (d₁ + d₂)) = (c₁ + d₁, c₂ + d₂) ∧
        ∃ k ≤ (c₁ + c₂) + (d₁ + d₂), polozaj w k = (c₁, c₂))) =
      (c₁ + c₂).choose c₂ * (d₁ + d₂).choose d₂ := by
  set m := c₁ + c₂
  set n := d₁ + d₂
  have e : ∀ w : Fin (m + n) → Bool, (polozaj w (m + n) = (c₁ + d₁, c₂ + d₂) ∧
      ∃ k ≤ m + n, polozaj w k = (c₁, c₂)) ↔
      (#(univ.filter (fun i => w i = true)) = c₂ + d₂ ∧
        #((univ.filter (fun i => w i = true)).filter (fun i => i.val < m)) = c₂) := by
    intro w
    have hN := vsota w (le_refl (m + n))
    have hm := vsota w (Nat.le_add_right m n)
    have h2 : #((univ.filter (fun i => w i = true)).filter (fun i : Fin (m + n) => i.val < m)) =
        (polozaj w m).2 := by
      simp only [polozaj, filter_filter]; congr 1; ext i; simp [and_comm]
    rw [h2]
    constructor
    · rintro ⟨h1, k, hk, h3⟩
      have hk' := vsota w hk
      rw [h3] at hk'
      simp only at hk'
      rw [vse] at h1
      refine ⟨(Prod.mk.inj h1).2, ?_⟩
      have : k = m := by simp only [m]; omega
      subst this; rw [h3]
    · rintro ⟨h1, h3⟩
      refine ⟨?_, m, Nat.le_add_right m n, ?_⟩
      · rw [vse] at hN ⊢; simp only at hN; ext <;> simp <;> omega
      · ext
        · simp only; omega
        · exact h3
  simp_rw [e]
  rw [stevilo (m + n) (fun s => #s = c₂ + d₂ ∧ #(s.filter (fun i => i.val < m)) = c₂)]
  have hi := izbor m n c₂ (c₂ + d₂) (Nat.le_add_right _ _)
  rw [Nat.add_sub_cancel_left] at hi
  rw [← hi]
  refine card_nbij' (fun s => s.map finSumFinEquiv.symm.toEmbedding) (fun t => t.map finSumFinEquiv.toEmbedding)
    ?_ ?_ ?_ ?_
  · intro s hs
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hs ⊢
    rw [card_map, levo, map_map]
    simpa using hs
  · intro t ht
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at ht ⊢
    rw [card_map, ← levo]; exact ht
  · intro s _; simp [map_map]
  · intro t _; simp [map_map]

end Verjetnost

/-! ## Premice v ravnini -/

section Ravnina

open Complex

/-- Naklonski kot α ∈ [0, π) premice y = kx + n: smer premice e^{iα} je vzporedna smernemu vektorju 1 + ki natanko
tedaj, ko je α ≠ π/2 in tan α = k (pri k < 0 je α top kot).
obrazec: »\tan\alpha = k« -/
theorem naklon (k α : ℝ) (h0 : 0 ≤ α) (hπ : α < π) :
    (∃ c : ℝ, c ≠ 0 ∧ Complex.exp (α * I) = c * (1 + k * I)) ↔ α ≠ π / 2 ∧ Real.tan α = k := by
  have hexp : Complex.exp (α * I) = ⟨Real.cos α, Real.sin α⟩ := by
    apply Complex.ext <;> simp [Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  rw [hexp]
  constructor
  · rintro ⟨c, hc, h⟩
    have h1 := congrArg Complex.re h
    have h2 := congrArg Complex.im h
    simp at h1 h2
    have hcos : Real.cos α ≠ 0 := by rw [h1]; exact hc
    refine ⟨fun h => hcos (by rw [h, Real.cos_pi_div_two]), ?_⟩
    rw [Real.tan_eq_sin_div_cos, h1, h2]; field_simp
  · rintro ⟨hne, ht⟩
    have hcos : Real.cos α ≠ 0 := by
      intro h
      obtain ⟨n, hn⟩ := Real.cos_eq_zero_iff.1 h
      have : n = 0 := by
        have a1 : (0 : ℝ) ≤ (2 * n + 1) * π / 2 := hn ▸ h0
        have a2 : (2 * n + 1) * π / 2 < π := hn ▸ hπ
        have b1 : (-1 : ℝ) < n := by nlinarith [Real.pi_pos]
        have b2 : (n : ℝ) < 1 / 2 := by nlinarith [Real.pi_pos]
        have : (-1 : ℤ) < n := by exact_mod_cast b1
        have : n < 1 := by
          have : (n : ℝ) < 1 := by linarith
          exact_mod_cast this
        omega
      subst this; apply hne; rw [hn]; ring
    refine ⟨Real.cos α, hcos, ?_⟩
    rw [← ht, Real.tan_eq_sin_div_cos]
    generalize Real.cos α = c at hcos ⊢
    generalize Real.sin α = s
    apply Complex.ext <;> simp; field_simp

/-- Tangenta na graf f v x₀ ima smerni koeficient f'(x₀); njen naklonski kot φ ∈ [0, π) (smer e^{iφ} vzporedna
1 + f'(x₀)i) ima tan φ = f'(x₀).
obrazec: »\tan\varphi = f'(x_0)« -/
theorem naklon_tangente (f : ℝ → ℝ) (x₀ d φ : ℝ) (hf : HasDerivAt f d x₀) (h0 : 0 ≤ φ) (hπ : φ < π) :
    (∃ c : ℝ, c ≠ 0 ∧ Complex.exp (φ * I) = c * (1 + deriv f x₀ * I)) ↔ φ ≠ π / 2 ∧ Real.tan φ = d := by
  rw [hf.deriv]; exact naklon d φ h0 hπ

/-- Zrcaljenje čez premico skozi izhodišče s smerjo e^{ia} je z ↦ e^{2ia}·z̄; zrcaljenje čez p (kot a) in nato čez q
(kot b) je vrtež za 2(b − a) = 2θ, θ = b − a je kot med premicama. Presečišče S je brez škode za splošnost
izhodišče (premik z ↦ z − S zrcaljenji in vrteže okoli S prenese v zrcaljenja in vrteže okoli 0).
obrazec: »\text{dve zrcaljenji čez sekajoči se premici} = \text{vrtež za } 2\theta« -/
theorem dve_zrcaljenji (a b : ℝ) (z : ℂ) :
    (ℝ ∙ Complex.exp (b * I)).reflection ((ℝ ∙ Complex.exp (a * I)).reflection z) =
      Complex.exp ((2 * (b - a) : ℝ) * I) * z := by
  have hr : ∀ t : ℝ, ∀ w : ℂ,
      (ℝ ∙ Complex.exp (t * I)).reflection w = Complex.exp ((2 * t : ℝ) * I) * starRingEnd ℂ w := by
    intro t w
    set u := Complex.exp (t * I)
    have hu : starRingEnd ℂ u * u = 1 := by
      rw [← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq, Complex.norm_exp_ofReal_mul_I]; simp
    have h2 : Complex.exp ((2 * t : ℝ) * I) = u ^ 2 := by
      rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring
    rw [Submodule.reflection_singleton_apply, Complex.norm_exp_ofReal_mul_I, h2]
    simp only [Complex.inner, Complex.real_smul, Complex.ofReal_div]
    have hre : ((w * starRingEnd ℂ u).re : ℂ) = (starRingEnd ℂ u * w + u * starRingEnd ℂ w) / 2 := by
      rw [Complex.re_eq_add_conj]; simp [mul_comm]
    rw [hre, two_smul]
    push_cast
    linear_combination (w) * hu
  rw [hr, hr, map_mul, Complex.conj_conj, ← mul_assoc, ← Complex.exp_conj, ← Complex.exp_add]
  congr 2
  simp [Complex.conj_ofReal, map_ofNat]
  ring

/-- Tangenta na krožnico s središčem S v točki T: premica skozi T s smernim vektorjem (1, k) je tangenta natanko
tedaj, ko je k = −1/k_ST (k_ST = smerni koeficient premice ST, ST ni vodoravna; če je ST navpična, je izrek
resničen le po dogovoru deljenja z 0, generator takih nalog nima).
obrazec: »k = -\dfrac{1}{k_{ST}}« -/
theorem tangenta_krozne (s : EuclideanGeometry.Sphere ℂ) (T : ℂ) (k : ℝ) (hT : T ∈ s)
    (hy : (T - s.center).im ≠ 0) :
    s.IsTangentAt T line[ℝ, T, T + ⟨1, k⟩] ↔ k = -1 / ((T - s.center).im / (T - s.center).re) := by
  have key : EuclideanGeometry.angle (T + ⟨1, k⟩) T s.center = π / 2 ↔
      k = -1 / ((T - s.center).im / (T - s.center).re) := by
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, vsub_eq_sub,
      vsub_eq_sub, Complex.inner]
    simp only [add_sub_cancel_left]
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.sub_re, Complex.sub_im] at hy ⊢
    rw [neg_div, one_div_div]
    constructor
    · intro h
      rw [eq_neg_iff_add_eq_zero]
      field_simp
      linarith
    · intro h
      rw [h]; field_simp; ring
  constructor
  · intro h
    exact key.1 (h.angle_eq_pi_div_two (right_mem_affineSpan_pair ℝ T _))
  · intro h
    exact EuclideanGeometry.Sphere.IsTangentAt_of_angle_eq_pi_div_two (key.2 h) hT

end Ravnina

/-! ## Premice in ravnine v prostoru -/

section Prostor

open InnerProductGeometry
open scoped RealInnerProductSpace Affine

/-- Vektor (a, b, c) v ℝ³. -/
noncomputable def vek (a b c : ℝ) : EuclideanSpace ℝ (Fin 3) := !₂[a, b, c]

/-- Skalarni produkt v koordinatah. -/
theorem skalarni (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) :
    ⟪vek a₁ b₁ c₁, vek a₂ b₂ c₂⟫ = a₁ * a₂ + b₁ * b₂ + c₁ * c₂ := by
  simp [vek, PiLp.inner_apply, Fin.sum_univ_three]; ring

/-- Dolžina vektorja v koordinatah. -/
theorem dolzina (a b c : ℝ) : ‖vek a b c‖ = √(a ^ 2 + b ^ 2 + c ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [vek, Fin.sum_univ_three]

private theorem vek_ne_nic {a b c : ℝ} (h : (a, b, c) ≠ (0, 0, 0)) : vek a b c ≠ 0 := by
  intro h0; apply h
  have h1 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) => (v 0, v 1, v 2)) h0
  simpa [vek] using h1

/-- Smerni kosinusi: koti α, β, γ med smernim vektorjem (a, b, c) in osmi x, y, z (smer (1, 0, 0) …):
cos α = l, cos β = m, cos γ = n.
obrazec: »l = \dfrac{a}{\sqrt{a^2 + b^2 + c^2}},\ m = \dfrac{b}{\sqrt{a^2 + b^2 + c^2}},\ n = \dfrac{c}{\sqrt{a^2 + b^2 + c^2}}« -/
theorem smerni_kosinusi (a b c : ℝ) :
    cos (angle (vek a b c) (vek 1 0 0)) = a / √(a ^ 2 + b ^ 2 + c ^ 2) ∧
    cos (angle (vek a b c) (vek 0 1 0)) = b / √(a ^ 2 + b ^ 2 + c ^ 2) ∧
    cos (angle (vek a b c) (vek 0 0 1)) = c / √(a ^ 2 + b ^ 2 + c ^ 2) := by
  simp only [cos_angle, skalarni, dolzina]
  norm_num

/-- cos²α + cos²β + cos²γ = 1 za smerni vektor (a, b, c) ≠ 0.
obrazec: »\cos^2\alpha + \cos^2\beta + \cos^2\gamma = 1« -/
theorem vsota_kvadratov (a b c : ℝ) (h : (a, b, c) ≠ (0, 0, 0)) :
    cos (angle (vek a b c) (vek 1 0 0)) ^ 2 + cos (angle (vek a b c) (vek 0 1 0)) ^ 2 +
      cos (angle (vek a b c) (vek 0 0 1)) ^ 2 = 1 := by
  obtain ⟨h1, h2, h3⟩ := smerni_kosinusi a b c
  have hp : 0 < a ^ 2 + b ^ 2 + c ^ 2 := by
    have := vek_ne_nic h
    have hn : 0 < ‖vek a b c‖ := norm_pos_iff.2 this
    rw [dolzina] at hn; exact Real.sqrt_pos.1 hn
  rw [h1, h2, h3, div_pow, div_pow, div_pow, Real.sq_sqrt hp.le]
  field_simp

section splosno
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Kot med premicama s smernima vektorjema u, v: manjši od kotov ∠(u, v) in π − ∠(u, v). -/
noncomputable def kotPremic (u v : V) : ℝ := min (angle u v) (π - angle u v)

theorem cos_kotPremic (u v : V) : cos (kotPremic u v) = |⟪u, v⟫| / (‖u‖ * ‖v‖) := by
  have h0 := angle_nonneg u v
  have hπ := angle_le_pi u v
  have e : |⟪u, v⟫| / (‖u‖ * ‖v‖) = |cos (angle u v)| := by
    rw [cos_angle, abs_div, abs_of_nonneg (by positivity : (0:ℝ) ≤ ‖u‖ * ‖v‖)]
  rw [e]
  unfold kotPremic
  rcases le_total (angle u v) (π / 2) with h | h
  · rw [min_eq_left (by linarith), abs_of_nonneg (Real.cos_nonneg_of_mem_Icc ⟨by linarith, h⟩)]
  · rw [min_eq_right (by linarith), Real.cos_pi_sub,
      abs_of_nonpos (Real.cos_nonpos_of_pi_div_two_le_of_le h (by linarith))]

/-- Premici sta pravokotni (kot π/2) natanko tedaj, ko je skalarni produkt smernih vektorjev 0. -/
theorem kotPremic_pravi (u v : V) : kotPremic u v = π / 2 ↔ ⟪u, v⟫ = 0 := by
  rw [inner_eq_zero_iff_angle_eq_pi_div_two]; unfold kotPremic
  constructor
  · intro h; rcases min_choice (angle u v) (π - angle u v) with h' | h' <;> rw [h'] at h <;> linarith
  · intro h; rw [h, show π - π / 2 = π / 2 by ring, min_self]

theorem sin_kotPremic (u v : V) : sin (kotPremic u v) = sin (angle u v) := by
  unfold kotPremic
  rcases le_total (angle u v) (π - angle u v) with h | h
  · rw [min_eq_left h]
  · rw [min_eq_right h, Real.sin_pi_sub]

/-- Kot med premico (smer b) in ravnino (normala n): kot med b in pravokotno projekcijo p vektorja b na ravnino
(p ⟂ n, b − p ∥ n); sin φ = |b·n| / (|b| |n|).
obrazec: »\sin\varphi = \dfrac{|\vec{b}\cdot\vec{n}|}{|\vec{b}|\,|\vec{n}|}« -/
theorem kot_premica_ravnina (b n p : V) (t : ℝ) (hb : b ≠ 0) (hn : n ≠ 0) (hp : ⟪p, n⟫ = 0)
    (ht : b - p = t • n) : sin (angle b p) = |⟪b, n⟫| / (‖b‖ * ‖n‖) := by
  have hbp : b = p + t • n := by rw [← ht]; abel
  have hp' : ⟪n, p⟫ = 0 := by rw [real_inner_comm]; exact hp
  have hbn : ⟪b, n⟫ = t * ‖n‖ ^ 2 := by
    rw [hbp, inner_add_left, hp, inner_smul_left, real_inner_self_eq_norm_sq]; simp
  have hbb : ⟪b, b⟫ = ‖p‖ ^ 2 + t ^ 2 * ‖n‖ ^ 2 := by
    rw [hbp, inner_add_left, inner_add_right, inner_add_right, inner_smul_left, inner_smul_right,
      inner_smul_left, inner_smul_right, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, hp, hp']
    simp; ring
  have hbp2 : ⟪b, p⟫ = ‖p‖ ^ 2 := by
    rw [hbp, inner_add_left, inner_smul_left, hp', real_inner_self_eq_norm_sq]; simp
  have hnb : 0 < ‖b‖ := norm_pos_iff.2 hb
  have hnn : 0 < ‖n‖ := norm_pos_iff.2 hn
  have hb2 : ‖b‖ ^ 2 = ‖p‖ ^ 2 + t ^ 2 * ‖n‖ ^ 2 := by rw [← real_inner_self_eq_norm_sq]; exact hbb
  rcases eq_or_ne p 0 with rfl | hp0
  · have ht0 : t ≠ 0 := by rintro rfl; apply hb; simpa using hbp
    rw [angle_zero_right, Real.sin_pi_div_two, hbn, abs_mul, abs_of_nonneg (sq_nonneg ‖n‖)]
    have : ‖b‖ = |t| * ‖n‖ := by
      have h2 : ‖b‖ ^ 2 = (|t| * ‖n‖) ^ 2 := by rw [hb2, mul_pow, sq_abs]; simp
      exact (pow_left_inj₀ hnb.le (by positivity) two_ne_zero).1 h2
    rw [this]; field_simp
  · have hnp : 0 < ‖p‖ := norm_pos_iff.2 hp0
    have key := sin_angle_mul_norm_mul_norm b p
    rw [hbb, hbp2, real_inner_self_eq_norm_sq] at key
    have hr : (‖p‖ ^ 2 + t ^ 2 * ‖n‖ ^ 2) * ‖p‖ ^ 2 - ‖p‖ ^ 2 * ‖p‖ ^ 2 = (‖p‖ * (|t| * ‖n‖)) ^ 2 := by
      rw [mul_pow, mul_pow, sq_abs]; ring
    rw [hr, Real.sqrt_sq (by positivity)] at key
    rw [hbn, abs_mul, abs_of_nonneg (by positivity : (0:ℝ) ≤ ‖n‖ ^ 2)]
    field_simp at key ⊢
    nlinarith [key]

/-- Hessejeva normalna oblika: ravnina ⟪n, x⟫ = q (n ≠ 0, q ≠ 0) ima enakovredno enačbo ⟪e, x⟫ = p z enotsko normalo
e = (q/|q|)·n/|n|, ki kaže od izhodišča proti ravnini, in p = |q|/|n| > 0, razdaljo ravnine od izhodišča (najmanjša |x|,
dosežena v točki p·e ravnine). V koordinatah (izrek `hesse_3d`) je pri q > 0 l = a/√(a² + b² + c²), …; pri q < 0
enačbo najprej pomnožimo z −1 (predznaki l, m, n se obrnejo); obrazec z l = a/√… velja le pri p > 0.
obrazec: »lx + my + nz = p,\quad l = \dfrac{a}{\sqrt{a^2 + b^2 + c^2}}«
pogoj: »p > 0« -/
theorem hesse (n : V) (q : ℝ) (hn : n ≠ 0) (hq : q ≠ 0) :
    (∀ x : V, ⟪n, x⟫ = q ↔ ⟪(q / (|q| * ‖n‖)) • n, x⟫ = |q| / ‖n‖) ∧ ‖(q / (|q| * ‖n‖)) • n‖ = 1 ∧
      0 < |q| / ‖n‖ ∧ IsLeast ((‖·‖) '' {x : V | ⟪n, x⟫ = q}) (|q| / ‖n‖) ∧
      ⟪n, (|q| / ‖n‖) • ((q / (|q| * ‖n‖)) • n)⟫ = q := by
  have hnn : 0 < ‖n‖ := norm_pos_iff.2 hn
  have hqa : 0 < |q| := abs_pos.2 hq
  have hsq : |q| * |q| = q * q := by rw [← sq, ← sq, sq_abs]
  have hin : ⟪n, (|q| / ‖n‖) • ((q / (|q| * ‖n‖)) • n)⟫ = q := by
    rw [inner_smul_right, inner_smul_right, real_inner_self_eq_norm_sq]; field_simp
  refine ⟨fun x => ?_, ?_, by positivity, ⟨⟨_, hin, ?_⟩, ?_⟩, hin⟩
  · rw [inner_smul_left]; simp only [conj_trivial]
    constructor
    · intro h; rw [h]; field_simp; linarith
    · intro h
      field_simp at h
      have : q * (inner ℝ n x - q) = 0 := by linarith
      rcases mul_eq_zero.1 this with h1 | h1
      · exact absurd h1 hq
      · linarith
  · rw [norm_smul, Real.norm_eq_abs, abs_div, abs_mul, abs_abs, abs_norm]; field_simp
  · show ‖(|q| / ‖n‖) • ((q / (|q| * ‖n‖)) • n)‖ = |q| / ‖n‖
    rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_div, abs_div, abs_mul, abs_abs, abs_norm]
    field_simp
  · rintro _ ⟨x, hx, rfl⟩
    have := abs_real_inner_le_norm n x
    rw [Set.mem_ofPred_eq] at hx
    rw [hx] at this
    rw [div_le_iff₀ hnn]; linarith

end splosno

/-- Enotska normala iz izreka `hesse` za n = (a, b, c) v koordinatah: (s·a/r, s·b/r, s·c/r), r = √(a² + b² + c²),
s = q/|q| = ±1. -/
theorem hesse_3d (a b c q : ℝ) :
    (q / (|q| * ‖vek a b c‖)) • vek a b c =
      vek (q / |q| * a / √(a ^ 2 + b ^ 2 + c ^ 2)) (q / |q| * b / √(a ^ 2 + b ^ 2 + c ^ 2))
        (q / |q| * c / √(a ^ 2 + b ^ 2 + c ^ 2)) := by
  rw [dolzina]; ext i; fin_cases i <;> simp [vek] <;> ring

/-- Pri desni strani q > 0 (p = q/|n| > 0) je enotska normala iz izreka `hesse` (l, m, n) = (a, b, c)/√(a² + b² + c²). -/
theorem hesse_3d_pozitivno (a b c q : ℝ) (hq : 0 < q) :
    (q / (|q| * ‖vek a b c‖)) • vek a b c =
      vek (a / √(a ^ 2 + b ^ 2 + c ^ 2)) (b / √(a ^ 2 + b ^ 2 + c ^ 2)) (c / √(a ^ 2 + b ^ 2 + c ^ 2)) := by
  rw [hesse_3d, abs_of_pos hq, div_self hq.ne', one_mul, one_mul, one_mul]

/-- Kot med premicama v prostoru (ostri kot θ med smernima vektorjema (a₁, b₁, c₁), (a₂, b₂, c₂)) in kot med ravninama
(ostri kot med normalama n₁, n₂).
obrazec: »\cos\theta = \dfrac{|a_1a_2 + b_1b_2 + c_1c_2|}{\sqrt{a_1^2 + b_1^2 + c_1^2}\,\sqrt{a_2^2 + b_2^2 + c_2^2}}«
obrazec: »\cos\theta = \dfrac{|\vec{n}_1\cdot\vec{n}_2|}{|\vec{n}_1|\,|\vec{n}_2|}« -/
theorem kot_premic_3d (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) :
    cos (kotPremic (vek a₁ b₁ c₁) (vek a₂ b₂ c₂)) =
      |a₁ * a₂ + b₁ * b₂ + c₁ * c₂| / (√(a₁ ^ 2 + b₁ ^ 2 + c₁ ^ 2) * √(a₂ ^ 2 + b₂ ^ 2 + c₂ ^ 2)) := by
  rw [cos_kotPremic, skalarni, dolzina, dolzina]

/-- Pravokotni premici: kot med smernima vektorjema je π/2 natanko tedaj, ko je a₁a₂ + b₁b₂ + c₁c₂ = 0.
obrazec: »a_1a_2 + b_1b_2 + c_1c_2 = 0« -/
theorem pravokotni_3d (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) :
    angle (vek a₁ b₁ c₁) (vek a₂ b₂ c₂) = π / 2 ↔ a₁ * a₂ + b₁ * b₂ + c₁ * c₂ = 0 := by
  rw [← inner_eq_zero_iff_angle_eq_pi_div_two, skalarni]

/-- Vzporedni premici: premici skozi P in Q s smernima vektorjema (a₁, b₁, c₁), (a₂, b₂, c₂) (vse komponente
prvega ≠ 0, drugi ≠ 0) sta vzporedni (`Parallel`, tudi sovpadajoči) natanko tedaj, ko je a₂/a₁ = b₂/b₁ = c₂/c₁.
obrazec: »\dfrac{a_2}{a_1} = \dfrac{b_2}{b_1} = \dfrac{c_2}{c_1}« -/
theorem vzporedni_3d (P Q : EuclideanSpace ℝ (Fin 3)) (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (ha : a₁ ≠ 0) (hb : b₁ ≠ 0)
    (hc : c₁ ≠ 0) (h2 : (a₂, b₂, c₂) ≠ (0, 0, 0)) :
    line[ℝ, P, P + vek a₁ b₁ c₁] ∥ line[ℝ, Q, Q + vek a₂ b₂ c₂] ↔
      a₂ / a₁ = b₂ / b₁ ∧ b₂ / b₁ = c₂ / c₁ := by
  rw [AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq, vectorSpan_pair, vectorSpan_pair,
    vsub_eq_sub, vsub_eq_sub, sub_add_cancel_left, sub_add_cancel_left, ← Set.neg_singleton,
    Submodule.span_neg, ← Set.neg_singleton, Submodule.span_neg, Submodule.span_singleton_eq_span_singleton]
  have hv := vek_ne_nic h2
  constructor
  · rintro ⟨z, hz⟩
    have h0 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) => v 0) hz
    have h1 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) => v 1) hz
    have h3 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) => v 2) hz
    simp [vek, Units.smul_def] at h0 h1 h3
    rw [← h0, ← h1, ← h3]
    field_simp; exact ⟨trivial, trivial⟩
  · rintro ⟨h1, h3⟩
    have hz : a₂ / a₁ ≠ 0 := by
      intro h0
      apply h2
      have e1 : a₂ = 0 := by field_simp at h0; simpa using h0
      have e2 : b₂ = 0 := by rw [h0] at h1; field_simp at h1; linarith
      have e3 : c₂ = 0 := by rw [h0] at h1; rw [← h1] at h3; field_simp at h3; linarith
      simp [e1, e2, e3]
    refine ⟨Units.mk0 _ hz, ?_⟩
    ext i; fin_cases i <;> simp [vek, Units.smul_def]
    · field_simp
    · rw [h1]; field_simp
    · rw [h1, h3]; field_simp

/-- Premica skozi dve točki ravnine leži v ravnini (velja za vsak afini podprostor).
obrazec: »\text{dve točki v ravnini} \Rightarrow \text{premica leži v ravnini}« -/
theorem premica_v_ravnini {P : AffineSubspace ℝ (EuclideanSpace ℝ (Fin 3))} {A B : EuclideanSpace ℝ (Fin 3)}
    (hA : A ∈ P) (hB : B ∈ P) : line[ℝ, A, B] ≤ P :=
  affineSpan_pair_le_of_mem_of_mem hA hB

/-- Premica ℓ, vzporedna s premico m v ravnini R, je vzporedna z ravnino: njena smer je v smeri ravnine, in ℓ
leži v R ali je z njo disjunktna; če ima ℓ točko zunaj R, ℓ in R nimata skupne točke.
obrazec: »\text{vzporedna s premico v ravnini} \Rightarrow \text{vzporedna z ravnino}«
pogoj: »\text{premica ni v ravnini}« -/
theorem vzporedna_z_ravnino {ℓ m R : AffineSubspace ℝ (EuclideanSpace ℝ (Fin 3))} (h : ℓ ∥ m) (hm : m ≤ R) :
    ℓ.direction ≤ R.direction ∧ (ℓ ≤ R ∨ Disjoint (ℓ : Set (EuclideanSpace ℝ (Fin 3))) R) ∧
      ((∃ x ∈ ℓ, x ∉ R) → Disjoint (ℓ : Set (EuclideanSpace ℝ (Fin 3))) R) := by
  have hd : ℓ.direction ≤ R.direction := h.direction_eq ▸ AffineSubspace.direction_le hm
  suffices hdis : ℓ ≤ R ∨ Disjoint (ℓ : Set (EuclideanSpace ℝ (Fin 3))) R from
    ⟨hd, hdis, fun ⟨x, hx, hxR⟩ => hdis.resolve_left (fun hle => hxR (hle hx))⟩
  by_cases hx : ∃ x, x ∈ ℓ ∧ x ∈ R
  · obtain ⟨x, hxℓ, hxR⟩ := hx
    left; intro y hy
    have : y -ᵥ x ∈ R.direction := hd (AffineSubspace.vsub_mem_direction hy hxℓ)
    simpa using AffineSubspace.vadd_mem_of_mem_direction this hxR
  · right; rw [Set.disjoint_left]; intro x h1 h2; exact hx ⟨x, h1, h2⟩

/-- Kot med premicama y = k₁x + n₁ in y = k₂x + n₂ v ravnini (smerna vektorja 1 + k₁i, 1 + k₂i):
tan φ = |(k₂ − k₁)/(1 + k₁k₂)| (φ je ostri kot; pri 1 + k₁k₂ = 0 sta pravokotni, φ = π/2, obe strani po dogovoru
deljenja z 0 enaki 0, zato je pravi kot posebej: φ = π/2 natanko tedaj, ko je 1 + k₁k₂ = 0).
obrazec: »\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|« -/
theorem kot_premic_ravnina (k₁ k₂ : ℝ) :
    tan (kotPremic ((1 : ℂ) + k₁ * Complex.I) (1 + k₂ * Complex.I)) = |(k₂ - k₁) / (1 + k₁ * k₂)| ∧
      (kotPremic ((1 : ℂ) + k₁ * Complex.I) (1 + k₂ * Complex.I) = π / 2 ↔ 1 + k₁ * k₂ = 0) := by
  set u : ℂ := 1 + k₁ * Complex.I
  set v : ℂ := 1 + k₂ * Complex.I
  have huv : ⟪u, v⟫ = 1 + k₁ * k₂ := by simp [u, v, Complex.inner]; ring
  refine ⟨?_, by rw [kotPremic_pravi, huv]⟩
  have huu : ⟪u, u⟫ = 1 + k₁ ^ 2 := by
    rw [real_inner_self_eq_norm_sq, ← Complex.normSq_eq_norm_sq]; simp [u, Complex.normSq_apply]; ring
  have hvv : ⟪v, v⟫ = 1 + k₂ ^ 2 := by
    rw [real_inner_self_eq_norm_sq, ← Complex.normSq_eq_norm_sq]; simp [v, Complex.normSq_apply]; ring
  have hu : 0 < ‖u‖ := norm_pos_iff.2 (fun h => by simpa [u] using congrArg Complex.re h)
  have hv : 0 < ‖v‖ := norm_pos_iff.2 (fun h => by simpa [v] using congrArg Complex.re h)
  have hs := sin_angle_mul_norm_mul_norm u v
  rw [huu, hvv, huv] at hs
  have hr : (1 + k₁ ^ 2) * (1 + k₂ ^ 2) - (1 + k₁ * k₂) * (1 + k₁ * k₂) = (k₂ - k₁) ^ 2 := by ring
  rw [hr, Real.sqrt_sq_eq_abs] at hs
  rw [Real.tan_eq_sin_div_cos, sin_kotPremic, cos_kotPremic, huv, abs_div]
  rw [← hs]
  rcases eq_or_ne (1 + k₁ * k₂) 0 with h | h
  · simp [h]
  · field_simp

end Prostor

/-! ## Ploščine z določenim integralom, odvedljivost odsekoma podane funkcije -/

section Integral

open MeasureTheory Set

/-- Ploščina lika med grafoma na [a, b] zveznih f ≤ g (Lebesguova mera množice med grafoma) je ∫ₐᵇ (g − f).
obrazec: »S = \int_{x_1}^{x_2} \big(g(x) - f(x)\big)\,dx«
pogoj: »g(x) \ge f(x) \text{ in } f, g \text{ zvezni na } [x_1, x_2]« -/
theorem ploscina_med (f g : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hg : ContinuousOn g (Icc a b))
    (hfg : ∀ x ∈ Icc a b, f x ≤ g x) :
    volume (regionBetween f g (Icc a b)) = ENNReal.ofReal (∫ x in a..b, (g x - f x)) := by
  rw [Measure.volume_eq_prod, volume_regionBetween_eq_integral hf.integrableOn_Icc hg.integrableOn_Icc
    measurableSet_Icc hfg, intervalIntegral.integral_of_le hab, integral_Icc_eq_integral_Ioc]
  rfl

/-- Isto z zamenjanima imenoma: zgornji graf je f, spodnji g (g ≤ f na [a, b]); ploščina je ∫ₐᵇ (f − g).
obrazec: »S = \int_{x_1}^{x_2} \big(f(x) - g(x)\big)\,dx«
obrazec: »A = \int_a^b (f(x) - g(x))\,dx«
pogoj: »f(x) \ge g(x) \text{ in } f, g \text{ zvezni na intervalu}« -/
theorem ploscina_med' (f g : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hg : ContinuousOn g (Icc a b))
    (hgf : ∀ x ∈ Icc a b, g x ≤ f x) :
    volume (regionBetween g f (Icc a b)) = ENNReal.ofReal (∫ x in a..b, (f x - g x)) :=
  ploscina_med g f a b hab hg hf hgf

/-- Ploščina lika pod grafom na [a, b] zvezne f ≥ 0 (med grafom in osjo x) je ∫ₐᵇ f.
obrazec: »S = \int_a^b f(x)\,dx«
obrazec: »S = \int_{x_1}^{x_2} f(x)\,dx«
obrazec: »A = \int_a^b f(x)\,dx«
pogoj: »f(x) \ge 0 \text{ in } f \text{ zvezna na intervalu}« -/
theorem ploscina_pod (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) (h0 : ∀ x ∈ Icc a b, 0 ≤ f x) :
    volume (regionBetween 0 f (Icc a b)) = ENNReal.ofReal (∫ x in a..b, f x) := by
  simpa using ploscina_med 0 f a b hab continuousOn_const hf h0

/-- Lik med grafom na [a, b] zvezne f in osjo x (med min(f, 0) in max(f, 0)) ima ploščino ∫ₐᵇ |f|; če f na [a, b]
ne menja predznaka, je to |∫ₐᵇ f|.
obrazec: »S = \left|\int_{x_1}^{x_2} f(x)\,dx\right|«
pogoj: »f \text{ na } [x_1, x_2] \text{ zvezna in ne menja predznaka}« -/
theorem ploscina_abs (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    volume (regionBetween (fun x => min (f x) 0) (fun x => max (f x) 0) (Icc a b)) =
        ENNReal.ofReal (∫ x in a..b, |f x|) ∧
      ((∀ x ∈ Icc a b, 0 ≤ f x) ∨ (∀ x ∈ Icc a b, f x ≤ 0) →
        ∫ x in a..b, |f x| = |∫ x in a..b, f x|) := by
  refine ⟨?_, ?_⟩
  · rw [ploscina_med _ _ a b hab (ContinuousOn.inf hf continuousOn_const) (ContinuousOn.sup hf continuousOn_const)
      (fun x _ => min_le_max)]
    simp_rw [max_sub_min_eq_abs, zero_sub, abs_neg]
  · rintro (h | h)
    · have e : EqOn (fun x => |f x|) f (uIcc a b) := fun x hx => by
        rw [uIcc_of_le hab] at hx; exact abs_of_nonneg (h x hx)
      rw [intervalIntegral.integral_congr e, abs_of_nonneg (intervalIntegral.integral_nonneg hab h)]
    · have e : EqOn (fun x => |f x|) (fun x => -f x) (uIcc a b) := fun x hx => by
        rw [uIcc_of_le hab] at hx; exact abs_of_nonpos (h x hx)
      have hn : 0 ≤ ∫ x in a..b, -f x := intervalIntegral.integral_nonneg hab (fun x hx => by linarith [h x hx])
      rw [intervalIntegral.integral_congr e, intervalIntegral.integral_neg] at *
      rw [abs_of_nonpos (by linarith)]

/-- Odsekoma podana f (f₁ za x ≤ a, f₂ za x > a; f₁, f₂ odvedljivi v a) je odvedljiva v a natanko tedaj, ko je
zvezna v a (f₁(a) = f₂(a)) in f₁'(a) = f₂'(a).
obrazec: »\text{zvezna},\ f_1'(a) = f_2'(a) \Rightarrow \text{odvedljiva}« -/
theorem odsekoma (f₁ f₂ : ℝ → ℝ) (a d₁ d₂ : ℝ) (h₁ : HasDerivAt f₁ d₁ a) (h₂ : HasDerivAt f₂ d₂ a) :
    DifferentiableAt ℝ (fun x => if x ≤ a then f₁ x else f₂ x) a ↔ f₁ a = f₂ a ∧ d₁ = d₂ := by
  set f := fun x => if x ≤ a then f₁ x else f₂ x
  have hL : EqOn f f₁ (Iic a) := fun x hx => by simp [f, mem_Iic.1 hx]
  have hR : EqOn f f₂ (Ioi a) := fun x hx => by simp [f, not_le.2 (mem_Ioi.1 hx)]
  constructor
  · intro hd
    have hc : f a = f₂ a := by
      have t1 : Filter.Tendsto f (nhdsWithin a (Ioi a)) (nhds (f a)) :=
        hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
      have t2 : Filter.Tendsto f (nhdsWithin a (Ioi a)) (nhds (f₂ a)) :=
        (h₂.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr'
          (eventually_nhdsWithin_of_forall (fun x hx => (hR hx).symm))
      exact tendsto_nhds_unique t1 t2
    have hfa : f a = f₁ a := hL (mem_Iic.2 le_rfl)
    refine ⟨hfa.symm.trans hc, ?_⟩
    have dL : HasDerivWithinAt f₁ (deriv f a) (Iic a) a :=
      (hd.hasDerivAt.hasDerivWithinAt).congr (fun x hx => (hL hx).symm) hfa.symm
    have dR : HasDerivWithinAt f₂ (deriv f a) (Ioi a) a :=
      (hd.hasDerivAt.hasDerivWithinAt).congr (fun x hx => (hR hx).symm) hc.symm
    have u1 := (uniqueDiffWithinAt_Iic a).eq_deriv _ h₁.hasDerivWithinAt dL
    have u2 := (uniqueDiffWithinAt_Ioi a).eq_deriv _ h₂.hasDerivWithinAt dR
    rw [u1, u2]
  · rintro ⟨hc, rfl⟩
    have hR' : EqOn f f₂ (Ici a) := fun x hx => by
      rcases eq_or_lt_of_le (mem_Ici.1 hx) with rfl | h
      · simp [f, hc]
      · exact hR h
    have dL : HasDerivWithinAt f d₁ (Iic a) a := h₁.hasDerivWithinAt.congr hL (hL (mem_Iic.2 le_rfl))
    have dR : HasDerivWithinAt f d₁ (Ici a) a := h₂.hasDerivWithinAt.congr hR' (hR' (mem_Ici.2 le_rfl))
    have := dL.union dR
    rw [Iic_union_Ici, hasDerivWithinAt_univ] at this
    exact this.differentiableAt

end Integral

/-! ## Primeri izpolnljivosti (predpostavke vsakega izreka hkrati izpolnijo konkretne vrednosti) -/

section Primeri

open Finset MeasureTheory Set InnerProductGeometry
open scoped RealInnerProductSpace Affine

private lemma Sxx : S (fun i : Fin 3 => ((i : ℕ) : ℝ)) (fun i : Fin 3 => ((i : ℕ) : ℝ)) = 2 := by
  simp [S, sr, Fin.sum_univ_three]; norm_num

private lemma Syy : S (fun i : Fin 3 => ((i : ℕ) : ℝ) ^ 2) (fun i : Fin 3 => ((i : ℕ) : ℝ) ^ 2) = 26 / 3 := by
  simp [S, sr, Fin.sum_univ_three]; norm_num

example := S_racun (n := 3) (by norm_num) (fun i => ((i : ℕ) : ℝ)) (fun i => ((i : ℕ) : ℝ) ^ 2)
example := regresija (n := 3) (by norm_num) (fun i => ((i : ℕ) : ℝ)) (fun i => ((i : ℕ) : ℝ) ^ 2)
  (by rw [Sxx]; norm_num) 1 2
example := korelacija (n := 3) (fun i => ((i : ℕ) : ℝ)) (fun i => ((i : ℕ) : ℝ) ^ 2)
  (by rw [Sxx]; norm_num) (by rw [Syy]; norm_num)
example := sredina_odmiki 2 (fun _ => 1) (fun i => 10 + 5 * ((i : ℕ) : ℝ)) 10 5 (by norm_num)
  (by simp)

example := presecisce (n := 3) (fun i => ((i : ℕ) : ℝ)) (fun i => ((i : ℕ) : ℝ) ^ 2) 1 1
example := (presecisce (n := 3) (fun i => ((i : ℕ) : ℝ)) (fun i => ((i : ℕ) : ℝ) ^ 2) 1 (5 / 3)).2
  (by simp only [show S (fun i : Fin 3 => ((i : ℕ) : ℝ) ^ 2) (fun i : Fin 3 => ((i : ℕ) : ℝ)) = 4 by
        simp [S, sr, Fin.sum_univ_three]; norm_num,
      show S (fun i : Fin 3 => ((i : ℕ) : ℝ)) (fun i : Fin 3 => ((i : ℕ) : ℝ) ^ 2) = 4 by
        simp [S, sr, Fin.sum_univ_three]; norm_num, Sxx, Syy]; norm_num)

example := izbor 5 6 1 3 (by norm_num)
example := poti (N := 3) (fun i => decide ((i : ℕ) = 1)) 2 1 (by decide)
example := hipergeometricna 5 6 1 3 (by norm_num)

example := naklon (-1) (3 * π / 4) (by positivity) (by linarith [pi_pos])
example := naklon_tangente (fun x => x ^ 2 + 3 * x - 2) 2 7 (arctan 7)
  (by convert ((hasDerivAt_pow 2 (2 : ℝ)).add ((hasDerivAt_id (2 : ℝ)).const_mul 3)).sub_const 2 using 1
      simp; norm_num) (arctan_nonneg.2 (by norm_num)) (by linarith [arctan_lt_pi_div_two 7, pi_pos])
example := tangenta_krozne ⟨⟨1, 2⟩, 5⟩ ⟨-3, 5⟩ (4 / 3)
  (by rw [EuclideanGeometry.mem_sphere, Complex.dist_eq]
      have : (⟨-3, 5⟩ - ⟨1, 2⟩ : ℂ) = ⟨-4, 3⟩ := by apply Complex.ext <;> simp <;> norm_num
      rw [this, Complex.norm_eq_sqrt_sq_add_sq]
      rw [show ((-4 : ℝ) ^ 2 + 3 ^ 2) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])
  (by simp; norm_num)

example := vsota_kvadratov 3 (-4) (-12) (by simp)
example := kot_premica_ravnina (1 + Complex.I) Complex.I 1 1 (by simp [Complex.ext_iff]) Complex.I_ne_zero
  (by simp [Complex.inner]) (by simp)
example := hesse (vek (-7) (-4) 4) (-12) (by
    intro h; have := congrArg (fun v : EuclideanSpace ℝ (Fin 3) => v 0) h; simp [vek] at this) (by norm_num)
example := hesse_3d_pozitivno 7 4 (-4) 12 (by norm_num)
example := vzporedni_3d 0 (vek 1 0 0) (-11) 10 (-2) (-22) 20 (-4) (by norm_num) (by norm_num) (by norm_num) (by simp)
example := premica_v_ravnini (P := affineSpan ℝ {vek 0 0 0, vek 1 0 0, vek 0 1 0}) (A := vek 1 0 0)
  (B := vek 0 1 0) (subset_affineSpan ℝ _ (by simp)) (subset_affineSpan ℝ _ (by simp))
example := vzporedna_z_ravnino (ℓ := line[ℝ, vek 0 0 1, vek 1 0 1]) (m := line[ℝ, vek 0 0 0, vek 1 0 0])
  (R := affineSpan ℝ {vek 0 0 0, vek 1 0 0, vek 0 1 0})
  (by rw [AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq, vectorSpan_pair, vectorSpan_pair,
        vsub_eq_sub, vsub_eq_sub]
      congr 2
      ext i; fin_cases i <;> simp [vek])
  (affineSpan_pair_le_of_mem_of_mem (subset_affineSpan ℝ _ (show vek 0 0 0 ∈ _ by simp))
    (subset_affineSpan ℝ _ (show vek 1 0 0 ∈ _ by simp)))

example := ploscina_med (fun x => x ^ 2) (fun x => 4 * x) 0 4 (by norm_num) (by fun_prop) (by fun_prop)
  (fun x hx => by nlinarith [hx.1, hx.2])
example := ploscina_med' (fun x => 3 * √x) (fun x => 3 * x) 0 1 (by norm_num) (by fun_prop) (by fun_prop)
  (fun x hx => by
    have h1 : x ≤ √x := by
      rw [Real.le_sqrt hx.1 hx.1]; nlinarith [hx.1, hx.2]
    linarith)
example := ploscina_pod (fun x => 4 - x ^ 2) (-2) 2 (by norm_num) (by fun_prop)
  (fun x hx => by nlinarith [hx.1, hx.2])
example := ploscina_abs (fun x => -2 * x ^ 2 - 8 * x) (-4) 0 (by norm_num) (by fun_prop)
example := (ploscina_abs (fun x => -2 * x ^ 2 - 8 * x) (-4) 0 (by norm_num) (by fun_prop)).2
  (Or.inl (fun x hx => by nlinarith [hx.1, hx.2]))
example := ploscina_pod (fun x => 3 / x) 1 4 (by norm_num)
  (ContinuousOn.div continuousOn_const continuousOn_id (fun x hx => by simp; linarith [hx.1]))
  (fun x hx => div_nonneg (by norm_num) (by linarith [hx.1]))
example := odsekoma (fun x => -x ^ 2 + 1) (fun x => 6 * x + 9) (-2) 4 6
  (by convert (hasDerivAt_pow 2 (-2 : ℝ)).neg.add_const 1 using 1; norm_num)
  (by simpa using ((hasDerivAt_id (-2 : ℝ)).const_mul 6).add_const 9)

end Primeri

end Evklid.Generatorji.Obrazci10
