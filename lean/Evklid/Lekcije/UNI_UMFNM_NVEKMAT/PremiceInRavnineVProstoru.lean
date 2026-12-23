/-
vir: content/lessons/UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru.md
sha256: 174aec0d1f09542e792f18464fe021b500cb361abfdfcdda2f63fc81b0b481da
Model: točke in vektorji so trojice V = ℝ × ℝ × ℝ s skalarnim produktom `dot`, vektorskim `kri` in dolžino `dol`. Premica A e = {A + t e | t ∈ ℝ},
Ravnina n d = {r | n · r = d}, vzporednost `Vzp u v` pomeni u × v = 0 (za u ≠ 0 je to »v je večkratnik u«, izrek `vzp`). `Razd S T δ`: δ je najmanjša
razdalja med točko iz S in točko iz T in je dosežena. Kot med premicama ali ravninama je arccos količnika iz lekcije, kot med premico in ravnino je
π/2 minus kot med smerjo in normalo. Zaokrožena števila in koti v stopinjah so dokazani kot meje; enote so izpuščene.
Ni v Leanu: zgodba, slika kota učilnice in recepti; geometrijska razlaga formul s ploščino paralelograma in prostornino paralelepipeda (formule so
dokazane kot minimum razdalj) in klasifikacija lege treh ravnin (šop, prizma).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UMFNM_NVEKMAT.PremiceInRavnineVProstoru

open Real Set

/-- Prostor: točke in vektorji (x, y, z). -/
abbrev V := ℝ × ℝ × ℝ

/-- Skalarni produkt. -/
def dot (u v : V) : ℝ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Vektorski produkt. -/
def kri (u v : V) : V := (u.2.1 * v.2.2 - u.2.2 * v.2.1, u.2.2 * v.1 - u.1 * v.2.2, u.1 * v.2.1 - u.2.1 * v.1)

/-- Dolžina vektorja. -/
noncomputable def dol (u : V) : ℝ := √(u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2)

/-- Premica skozi A s smernim vektorjem e. -/
def Premica (A e : V) : Set V := {r | ∃ t : ℝ, r = A + t • e}

/-- Ravnina n · r = d. -/
def Ravnina (n : V) (d : ℝ) : Set V := {r | dot n r = d}

/-- Vzporedna vektorja. -/
def Vzp (u v : V) : Prop := kri u v = 0

/-- δ je razdalja (najmanjša in dosežena) med množicama S in T. -/
def Razd (S T : Set V) (δ : ℝ) : Prop := IsLeast {x | ∃ P ∈ S, ∃ Q ∈ T, x = dol (Q - P)} δ

/-- Kot med premicama s smerema u, v (ali ravninama z normalama u, v). -/
noncomputable def kot (u v : V) : ℝ := arccos (|dot u v| / (dol u * dol v))

/-- Kot med premico s smerjo e in ravnino z normalo n: dopolnjuje kot med e in n do π/2. -/
noncomputable def kotr (e n : V) : ℝ := π / 2 - kot e n

/-! ## Orodja -/

/-- pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- pomozno -/
theorem dol2 (u : V) : dol u ^ 2 = dot u u ∧ 0 ≤ dol u :=
  ⟨by rw [dol, sq_sqrt (by positivity), dot]; ring, sqrt_nonneg _⟩

/-- pomozno -/
theorem dol_eq {u : V} {d : ℝ} (hd : 0 ≤ d) (h : u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 = d ^ 2) : dol u = d := by rw [dol, h, sqrt_sq hd]

/-- Lagrangeeva identiteta.
pomozno -/
theorem lag (u v : V) : dot (kri u v) (kri u v) = dot u u * dot v v - dot u v ^ 2 := by simp only [dot, kri]; ring

/-- Neenakost Cauchyja in Schwarza ter njena različica za vektorski produkt.
pomozno -/
theorem cs (u v : V) : |dot u v| ≤ dol u * dol v ∧ dol (kri u v) ≤ dol u * dol v := by
  have p := mul_nonneg (dol2 u).2 (dol2 v).2
  have l := lag u v
  have k := (dol2 (kri u v)).1
  constructor
  · refine abs_le_of_sq_le_sq ?_ p
    rw [mul_pow, (dol2 u).1, (dol2 v).1]; nlinarith [sq_nonneg (dol (kri u v))]
  · refine (pow_le_pow_iff_left₀ (dol2 _).2 p two_ne_zero).1 ?_
    rw [mul_pow, (dol2 u).1, (dol2 v).1, k, l]; nlinarith [sq_nonneg (dot u v)]

/-- pomozno -/
theorem dd {u : V} (h : u ≠ 0) : 0 < dot u u ∧ 0 < dol u := by
  have a : 0 < dot u u := by
    refine lt_of_le_of_ne (by simp only [dot]; nlinarith [sq_nonneg u.1, sq_nonneg u.2.1, sq_nonneg u.2.2]) fun e => h ?_
    simp only [dot] at e
    exact Prod.ext (by nlinarith [sq_nonneg u.1, sq_nonneg u.2.1, sq_nonneg u.2.2] : u.1 = 0)
      (Prod.ext (by nlinarith [sq_nonneg u.1, sq_nonneg u.2.1, sq_nonneg u.2.2] : u.2.1 = 0) (by nlinarith [sq_nonneg u.1, sq_nonneg u.2.1, sq_nonneg u.2.2] : u.2.2 = 0))
  exact ⟨a, lt_of_le_of_ne (dol2 u).2 fun e => by have := (dol2 u).1; rw [← e] at this; linarith⟩

/-- Linearnost skalarnega produkta.
pomozno -/
theorem dl (n u v : V) (t : ℝ) : dot n (u + t • v) = dot n u + t * dot n v ∧ dot n (u - v) = dot n u - dot n v ∧ dot n (t • v) = t * dot n v := by
  simp only [dot, Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  refine ⟨by ring, by ring, by ring⟩

/-- pomozno -/
theorem dc (u v : V) : dot u v = dot v u := by simp only [dot]; ring

/-- Vektorski produkt je pravokoten na faktorja.
pomozno -/
theorem prav (u v : V) : dot u (kri u v) = 0 ∧ dot v (kri u v) = 0 := by simp only [dot, kri]; constructor <;> ring

/-- Vzporednost: večkratnik.
pomozno -/
theorem vzp {u v : V} (hu : u ≠ 0) : Vzp u v ↔ ∃ k : ℝ, v = k • u := by
  constructor
  · intro h
    have p := (dd hu).1.ne'
    have a : u.2.1 * v.2.2 - u.2.2 * v.2.1 = 0 := congrArg (fun w : V => w.1) h
    have b : u.2.2 * v.1 - u.1 * v.2.2 = 0 := congrArg (fun w : V => w.2.1) h
    have c : u.1 * v.2.1 - u.2.1 * v.1 = 0 := congrArg (fun w : V => w.2.2) h
    refine ⟨dot u v / dot u u, Prod.ext ?_ (Prod.ext ?_ ?_)⟩ <;> simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> rw [div_mul_eq_mul_div, eq_div_iff p] <;> simp only [dot]
    · linear_combination u.2.2 * b - u.2.1 * c
    · linear_combination u.1 * c - u.2.2 * a
    · linear_combination u.2.1 * a - u.1 * b
  · rintro ⟨k, rfl⟩
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_zero, Prod.snd_zero] <;> ring

/-- Vektorji e₁, e₂, e₁ × e₂ so baza prostora.
pomozno -/
theorem baza {e₁ e₂ : V} (h : kri e₁ e₂ ≠ 0) (w : V) : ∃ t s : ℝ, w = t • e₁ + s • e₂ + (dot w (kri e₁ e₂) / dot (kri e₁ e₂) (kri e₁ e₂)) • kri e₁ e₂ := by
  have p := (dd h).1.ne'
  refine ⟨dot (kri w e₂) (kri e₁ e₂) / dot (kri e₁ e₂) (kri e₁ e₂), dot (kri e₁ w) (kri e₁ e₂) / dot (kri e₁ e₂) (kri e₁ e₂), Prod.ext ?_ (Prod.ext ?_ ?_)⟩ <;>
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, eq_div_iff p] <;>
    simp only [dot, kri] <;> ring

/-- Nevzporedna vektorja sta linearno neodvisna.
pomozno -/
theorem neod {e₁ e₂ : V} (h : kri e₁ e₂ ≠ 0) {t s : ℝ} (e : t • e₁ + s • e₂ = 0) : t = 0 ∧ s = 0 := by
  have a : t • kri e₁ e₂ = 0 := by
    have : t • kri e₁ e₂ = kri (t • e₁ + s • e₂) e₂ := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
    rw [this, e]; simp [kri]
  have b : s • kri e₁ e₂ = 0 := by
    have : s • kri e₁ e₂ = kri e₁ (t • e₁ + s • e₂) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
    rw [this, e]; simp [kri]
  exact ⟨(smul_eq_zero.1 a).resolve_right h, (smul_eq_zero.1 b).resolve_right h⟩

/-- Dolžina projekcije w na m.
pomozno -/
theorem proj {m : V} (h : m ≠ 0) (a : ℝ) : dol ((a / dot m m) • m) = |a| / dol m ∧ ∀ w, dot w m = a → |a| / dol m ≤ dol w := by
  obtain ⟨p, q⟩ := dd h
  constructor
  · refine dol_eq (by positivity) ?_
    have e := (dol2 m).1
    rw [div_pow, sq_abs, e]
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    have : (a / dot m m * m.1) ^ 2 + (a / dot m m * m.2.1) ^ 2 + (a / dot m m * m.2.2) ^ 2 = (a / dot m m) ^ 2 * dot m m := by simp only [dot]; ring
    rw [this]; field_simp
  · rintro w rfl
    rw [div_le_iff₀ q]; exact (cs w m).1

/-- Ekvivalenca ničelnega mešanega produkta in skupne točke.
pomozno -/
theorem seka {A B e₁ e₂ : V} (h : kri e₁ e₂ ≠ 0) : (∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) ↔ dot (B - A) (kri e₁ e₂) = 0 := by
  constructor
  · rintro ⟨X, ⟨t, h1⟩, s, h2⟩
    have e : B - A = (0 + t • e₁) - s • e₂ := by rw [zero_add, sub_eq_sub_iff_add_eq_add, ← h2, h1, add_comm]
    rw [dc _ (kri e₁ e₂), e, (dl _ _ _ 0).2.1, (dl _ _ _ t).1, (dl _ 0 _ s).2.2, dc _ e₁, dc _ e₂, (prav _ _).1, (prav _ _).2]
    simp [dot]
  · intro k
    obtain ⟨t, s, e⟩ := baza h (B - A)
    rw [k, zero_div, zero_smul, add_zero] at e
    exact ⟨A + t • e₁, ⟨t, rfl⟩, -s, by rw [show B = A + (B - A) by abel, e, neg_smul]; abel⟩

/-- Razdalja premic z nevzporednima smerema.
pomozno -/
theorem rpp {e₁ e₂ : V} (h : kri e₁ e₂ ≠ 0) (A B : V) : Razd (Premica A e₁) (Premica B e₂) (|dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂)) := by
  constructor
  · obtain ⟨t, s, e⟩ := baza h (B - A)
    refine ⟨A + t • e₁, ⟨t, rfl⟩, B + (-s) • e₂, ⟨-s, rfl⟩, ?_⟩
    rw [← (proj h _).1]; congr 1
    rw [neg_smul, show B + -(s • e₂) - (A + t • e₁) = (B - A) - (t • e₁ + s • e₂) by abel]
    nth_rw 2 [e]; abel
  · rintro x ⟨P, ⟨t, rfl⟩, Q, ⟨s, rfl⟩, rfl⟩
    refine (proj h _).2 _ ?_
    rw [dc _ (kri e₁ e₂), (dl _ _ _ 0).2.1, (dl _ _ _ s).1, (dl _ _ _ t).1, dc _ e₁, dc _ e₂, (prav _ _).1, (prav _ _).2, dc _ (kri e₁ e₂), (dl _ _ _ 0).2.1]
    ring

/-- Razdalja točke od ravnine.
pomozno -/
theorem rtr {n : V} (h : n ≠ 0) (T : V) (d : ℝ) : Razd (Ravnina n d) {T} (|dot n T - d| / dol n) := by
  have p := (dd h).1.ne'
  constructor
  · refine ⟨T - ((dot n T - d) / dot n n) • n, ?_, T, rfl, ?_⟩
    · change dot n _ = d
      rw [(dl _ _ _ 0).2.1, (dl _ 0 _ _).2.2, div_mul_cancel₀ _ p]; ring
    · rw [sub_sub_cancel, (proj h _).1]
  · rintro x ⟨P, hP, Q, rfl, rfl⟩
    have hP : dot n P = d := hP
    exact (proj h _).2 _ (by rw [dc _ n, (dl _ _ _ 0).2.1, hP])

/-- Razdalja točke od premice.
pomozno -/
theorem rtp {e : V} (h : e ≠ 0) (A T : V) : Razd (Premica A e) {T} (dol (kri (T - A) e) / dol e) := by
  obtain ⟨p, q⟩ := dd h
  have k : ∀ t : ℝ, kri (T - (A + t • e)) e = kri (T - A) e := fun t => by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
  constructor
  · refine ⟨A + (dot e (T - A) / dot e e) • e, ⟨_, rfl⟩, T, rfl, ?_⟩
    rw [div_eq_iff q.ne', ← k (dot e (T - A) / dot e e)]
    have z : dot (T - (A + (dot e (T - A) / dot e e) • e)) e = 0 := by
      rw [dc _ e, (dl _ _ _ 0).2.1, (dl _ _ _ _).1, div_mul_cancel₀ _ p.ne', (dl _ _ _ 0).2.1]; ring
    refine (pow_left_inj₀ (dol2 _).2 (mul_nonneg (dol2 _).2 (dol2 _).2) two_ne_zero).1 ?_
    rw [mul_pow, (dol2 _).1, (dol2 _).1, (dol2 e).1, lag, z]; ring
  · rintro x ⟨P, ⟨t, rfl⟩, Q, rfl, rfl⟩
    rw [div_le_iff₀ q, ← k t]; exact (cs _ _).2

/-- Razdalja vzporednih ravnin.
pomozno -/
theorem rrr {n : V} (h : n ≠ 0) (d₁ d₂ : ℝ) : Razd (Ravnina n d₁) (Ravnina n d₂) (|d₂ - d₁| / dol n) := by
  have p := (dd h).1.ne'
  constructor
  · refine ⟨(d₁ / dot n n) • n, ?_, (d₂ / dot n n) • n, ?_, ?_⟩
    · change dot n _ = d₁; rw [(dl _ 0 _ _).2.2, div_mul_cancel₀ _ p]
    · change dot n _ = d₂; rw [(dl _ 0 _ _).2.2, div_mul_cancel₀ _ p]
    · rw [← sub_smul, ← sub_div, (proj h _).1]
  · rintro x ⟨P, hP, Q, hQ, rfl⟩
    have hP : dot n P = d₁ := hP
    have hQ : dot n Q = d₂ := hQ
    exact (proj h _).2 _ (by rw [dc _ n, (dl _ _ _ 0).2.1, hP, hQ])

/-- Premica skozi drugo svojo točko, večkratnik smeri.
pomozno -/
theorem pr {A e X : V} (h : X ∈ Premica A e) {k : ℝ} (hk : k ≠ 0) : Premica A e = Premica X (k • e) := by
  obtain ⟨t, rfl⟩ := h
  ext r
  constructor
  · rintro ⟨s, rfl⟩
    exact ⟨(s - t) / k, by rw [smul_smul, div_mul_cancel₀ _ hk, sub_smul]; abel⟩
  · rintro ⟨s, rfl⟩
    exact ⟨t + s * k, by rw [smul_smul, add_smul]; abel⟩

/-- Premica s smerjo, pravokotno na normalo, leži v ravnini.
pomozno -/
theorem lezi {n A e : V} {d : ℝ} (h : dot n e = 0) (hA : A ∈ Ravnina n d) : Premica A e ⊆ Ravnina n d := by
  rintro r ⟨t, rfl⟩
  have hA : dot n A = d := hA
  change dot n _ = d
  rw [(dl _ _ _ _).1, h, hA]; ring

/-- pomozno -/
theorem mm : kri (1, 1, 0) (0, 1, 1) ≠ 0 := fun h => by
  have := congrArg (fun v : V => v.1) h
  norm_num [kri] at this

/-- pomozno -/
theorem e0 : ((1, 0, 0) : V) ≠ 0 := fun h => one_ne_zero (congrArg (fun v : V => v.1) h)

/-- Kosinus in sinus kotov iz lekcije.
pomozno -/
theorem kk (u v : V) : cos (kot u v) = |dot u v| / (dol u * dol v) ∧ 0 ≤ kot u v ∧ kot u v ≤ π / 2 := by
  have p := mul_nonneg (dol2 u).2 (dol2 v).2
  have q : 0 ≤ |dot u v| / (dol u * dol v) := by positivity
  exact ⟨cos_arccos (by linarith) (div_le_one_of_le₀ (cs u v).1 p), arccos_nonneg _, arccos_le_pi_div_two.2 q⟩

/-- Podvojitev kota za meje kosinusa.
pomozno -/
theorem dvL {y l k : ℝ} (h : l ≤ cos y) (hl : 0 ≤ l) (e : k ≤ 2 * l ^ 2 - 1) : k ≤ cos (2 * y) := by rw [cos_two_mul]; nlinarith

/-- pomozno -/
theorem dvU {y l k : ℝ} (h : cos y ≤ l) (h0 : 0 ≤ y) (h1 : y ≤ 1) (e : 2 * l ^ 2 - 1 ≤ k) : cos (2 * y) ≤ k := by
  have := cos_pos_of_le_one (x := y) (by rw [abs_of_nonneg h0]; exact h1)
  rw [cos_two_mul]; nlinarith

/-- pomozno -/
theorem c1L : 0.88900906874 ≤ cos (47561 / 100000) := by
  have h := abs_le.1 (cos_bound (x := 47561 / 100000 / 32) (by rw [abs_of_nonneg (by norm_num)]; norm_num))
  rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 47561 / 100000 / 32)] at h
  have a0 : 0.99988954586 ≤ cos (47561 / 100000 / 32) := by linarith [h.1, (by norm_num : (0.99988954586 : ℝ) ≤ 1 - (47561 / 100000 / 32) ^ 2 / 2 - (47561 / 100000 / 32) ^ 4 * (5 / 96))]
  have a1 : 0.99955820784 ≤ cos (47561 / 100000 / 16) := by
    rw [show (47561 / 100000 / 16 : ℝ) = 2 * (47561 / 100000 / 32) by norm_num]
    exact dvL a0 (by norm_num) (by norm_num)
  have a2 : 0.99823322172 ≤ cos (47561 / 100000 / 8) := by
    rw [show (47561 / 100000 / 8 : ℝ) = 2 * (47561 / 100000 / 16) by norm_num]
    exact dvL a1 (by norm_num) (by norm_num)
  have a3 : 0.99293912989 ≤ cos (47561 / 100000 / 4) := by
    rw [show (47561 / 100000 / 4 : ℝ) = 2 * (47561 / 100000 / 8) by norm_num]
    exact dvL a2 (by norm_num) (by norm_num)
  have a4 : 0.97185623133 ≤ cos (47561 / 100000 / 2) := by
    rw [show (47561 / 100000 / 2 : ℝ) = 2 * (47561 / 100000 / 4) by norm_num]
    exact dvL a3 (by norm_num) (by norm_num)
  have a5 : 0.88900906874 ≤ cos (47561 / 100000) := by
    rw [show (47561 / 100000 : ℝ) = 2 * (47561 / 100000 / 2) by norm_num]
    exact dvL a4 (by norm_num) (by norm_num)
  exact a5

/-- pomozno -/
theorem c1U : cos (47734 / 100000) ≤ 0.88822062713 := by
  have h := abs_le.1 (cos_bound (x := 47734 / 100000 / 32) (by rw [abs_of_nonneg (by norm_num)]; norm_num))
  rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 47734 / 100000 / 32)] at h
  have a0 : cos (47734 / 100000 / 32) ≤ 0.99988874600 := by linarith [h.2, (by norm_num : (1 : ℝ) - (47734 / 100000 / 32) ^ 2 / 2 + (47734 / 100000 / 32) ^ 4 * (5 / 96) ≤ 0.99988874600)]
  have a1 : cos (47734 / 100000 / 16) ≤ 0.99955500876 := by
    rw [show (47734 / 100000 / 16 : ℝ) = 2 * (47734 / 100000 / 32) by norm_num]
    exact dvU a0 (by norm_num) (by norm_num) (by norm_num)
  have a2 : cos (47734 / 100000 / 8) ≤ 0.99822043108 := by
    rw [show (47734 / 100000 / 8 : ℝ) = 2 * (47734 / 100000 / 16) by norm_num]
    exact dvU a1 (by norm_num) (by norm_num) (by norm_num)
  have a3 : cos (47734 / 100000 / 4) ≤ 0.99288805806 := by
    rw [show (47734 / 100000 / 4 : ℝ) = 2 * (47734 / 100000 / 8) by norm_num]
    exact dvU a2 (by norm_num) (by norm_num) (by norm_num)
  have a4 : cos (47734 / 100000 / 2) ≤ 0.97165339168 := by
    rw [show (47734 / 100000 / 2 : ℝ) = 2 * (47734 / 100000 / 4) by norm_num]
    exact dvU a3 (by norm_num) (by norm_num) (by norm_num)
  have a5 : cos (47734 / 100000) ≤ 0.88822062713 := by
    rw [show (47734 / 100000 : ℝ) = 2 * (47734 / 100000 / 2) by norm_num]
    exact dvU a4 (by norm_num) (by norm_num) (by norm_num)
  exact a5

/-- pomozno -/
theorem c2L : 0.47167653687 ≤ cos (107949 / 100000) := by
  have h := abs_le.1 (cos_bound (x := 107949 / 100000 / 32) (by rw [abs_of_nonneg (by norm_num)]; norm_num))
  rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 107949 / 100000 / 32)] at h
  have a0 : 0.99943093906 ≤ cos (107949 / 100000 / 32) := by linarith [h.1, (by norm_num : (0.99943093906 : ℝ) ≤ 1 - (107949 / 100000 / 32) ^ 2 / 2 - (107949 / 100000 / 32) ^ 4 * (5 / 96))]
  have a1 : 0.99772440390 ≤ cos (107949 / 100000 / 16) := by
    rw [show (107949 / 100000 / 16 : ℝ) = 2 * (107949 / 100000 / 32) by norm_num]
    exact dvL a0 (by norm_num) (by norm_num)
  have a2 : 0.99090797227 ≤ cos (107949 / 100000 / 8) := by
    rw [show (107949 / 100000 / 8 : ℝ) = 2 * (107949 / 100000 / 16) by norm_num]
    exact dvL a1 (by norm_num) (by norm_num)
  have a3 : 0.96379721901 ≤ cos (107949 / 100000 / 4) := by
    rw [show (107949 / 100000 / 4 : ℝ) = 2 * (107949 / 100000 / 8) by norm_num]
    exact dvL a2 (by norm_num) (by norm_num)
  have a4 : 0.85781015874 ≤ cos (107949 / 100000 / 2) := by
    rw [show (107949 / 100000 / 2 : ℝ) = 2 * (107949 / 100000 / 4) by norm_num]
    exact dvL a3 (by norm_num) (by norm_num)
  have a5 : 0.47167653687 ≤ cos (107949 / 100000) := by
    rw [show (107949 / 100000 : ℝ) = 2 * (107949 / 100000 / 2) by norm_num]
    exact dvL a4 (by norm_num) (by norm_num)
  exact a5

/-- pomozno -/
theorem c2U : cos (108123 / 100000) ≤ 0.47025456078 := by
  have h := abs_le.1 (cos_bound (x := 108123 / 100000 / 32) (by rw [abs_of_nonneg (by norm_num)]; norm_num))
  rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 108123 / 100000 / 32)] at h
  have a0 : cos (108123 / 100000 / 32) ≤ 0.99942923864 := by linarith [h.2, (by norm_num : (1 : ℝ) - (108123 / 100000 / 32) ^ 2 / 2 + (108123 / 100000 / 32) ^ 4 * (5 / 96) ≤ 0.99942923864)]
  have a1 : cos (108123 / 100000 / 16) ≤ 0.99771760610 := by
    rw [show (108123 / 100000 / 16 : ℝ) = 2 * (108123 / 100000 / 32) by norm_num]
    exact dvU a0 (by norm_num) (by norm_num) (by norm_num)
  have a2 : cos (108123 / 100000 / 8) ≤ 0.99088084305 := by
    rw [show (108123 / 100000 / 8 : ℝ) = 2 * (108123 / 100000 / 16) by norm_num]
    exact dvU a1 (by norm_num) (by norm_num) (by norm_num)
  have a3 : cos (108123 / 100000 / 4) ≤ 0.96368969025 := by
    rw [show (108123 / 100000 / 4 : ℝ) = 2 * (108123 / 100000 / 8) by norm_num]
    exact dvU a2 (by norm_num) (by norm_num) (by norm_num)
  have a4 : cos (108123 / 100000 / 2) ≤ 0.85739563819 := by
    rw [show (108123 / 100000 / 2 : ℝ) = 2 * (108123 / 100000 / 4) by norm_num]
    exact dvU a3 (by norm_num) (by norm_num) (by norm_num)
  have a5 : cos (108123 / 100000) ≤ 0.47025456078 := by
    rw [show (108123 / 100000 : ℝ) = 2 * (108123 / 100000 / 2) by norm_num]
    exact dvU a4 (by norm_num) (by norm_num) (by norm_num)
  exact a5

/-- Kot iz mej kosinusa v stopinjah.
pomozno -/
theorem stop {c q₁ q₂ a b : ℝ} (h1 : c < cos q₁) (h2 : cos q₂ < c) (p1 : 0 ≤ q₁) (p2 : 0 ≤ q₂) (p3 : q₂ ≤ 3) (p4 : q₁ ≤ 3) (ha : a * 3.141593 ≤ q₁ * 180) (hb : q₂ * 180 ≤ b * 3.141592) : a < arccos c * (180 / π) ∧ arccos c * (180 / π) < b := by
  have l := pi_gt_d6
  have u := pi_lt_d6
  have p := pi_pos
  have x : q₁ < arccos c := by
    rw [← arccos_cos p1 (by linarith)]
    exact arccos_lt_arccos (by linarith [neg_one_le_cos q₂]) h1 (cos_le_one _)
  have y : arccos c < q₂ := by
    rw [← arccos_cos p2 (by linarith)]
    exact arccos_lt_arccos (neg_one_le_cos _) h2 (by linarith [cos_le_one q₁])
  rw [mul_div_assoc', lt_div_iff₀ p, div_lt_iff₀ p]
  constructor <;> nlinarith

/-! ## Razlaga -/

/-- Točke premice: krajevni vektorji r_A + t e; za e ≠ 0 so to natanko točke, za katere je r − r_A vzporeden z e.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#premica
besedilo: »$$\vec r = \vec r_A + t\,\vec e, \qquad t \in \mathbb{R}.$$« -/
theorem premica {A e : V} (he : e ≠ 0) (r : V) : (r ∈ Premica A e ↔ ∃ t : ℝ, r = A + t • e) ∧ (r ∈ Premica A e ↔ Vzp e (r - A)) := by
  refine ⟨Iff.rfl, ?_⟩
  rw [vzp he]
  exact exists_congr fun t => by rw [sub_eq_iff_eq_add']

example := premica (A := 0) e0 0

/-- Po komponentah.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#premica-komponente
besedilo: »$$x = x_0 + t e_1,\quad y = y_0 + t e_2,\quad z = z_0 + t e_3.$$« -/
theorem premica_komponente (x₀ y₀ z₀ e₁ e₂ e₃ x y z : ℝ) : ((x, y, z) : V) ∈ Premica (x₀, y₀, z₀) (e₁, e₂, e₃) ↔ ∃ t : ℝ, x = x₀ + t * e₁ ∧ y = y₀ + t * e₂ ∧ z = z₀ + t * e₃ :=
  exists_congr fun t => by simp

/-- Kanonična enačba (vse komponente smeri različne od 0) in primer.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#kanonicna
besedilo: »Če iz vseh treh izrazimo $t$, dobimo **kanonično enačbo** $\dfrac{x - x_0}{e_1} = \dfrac{y - y_0}{e_2} = \dfrac{z - z_0}{e_3}$. Če je kakšna komponenta $e_i = 0$, ustrezna koordinata ostane stalna. Primer: premica skozi $A(1, 2, 3)$ s smerjo $(2, -1, 4)$ ima kanonično enačbo $\frac{x - 1}{2} = \frac{y - 2}{-1} = \frac{z - 3}{4}$.« -/
theorem kanonicna {e₁ e₂ e₃ : ℝ} (h1 : e₁ ≠ 0) (h2 : e₂ ≠ 0) (h3 : e₃ ≠ 0) (x₀ y₀ z₀ x y z : ℝ) :
    (((x, y, z) : V) ∈ Premica (x₀, y₀, z₀) (e₁, e₂, e₃) ↔ (x - x₀) / e₁ = (y - y₀) / e₂ ∧ (y - y₀) / e₂ = (z - z₀) / e₃) ∧
    (((x, y, z) : V) ∈ Premica (1, 2, 3) (2, -1, 4) ↔ (x - 1) / 2 = (y - 2) / -1 ∧ (y - 2) / -1 = (z - 3) / 4) ∧
    ∀ e₁ e₂ e₃ x y z : ℝ, ((x, y, z) : V) ∈ Premica (x₀, y₀, z₀) (e₁, e₂, e₃) → (e₁ = 0 → x = x₀) ∧ (e₂ = 0 → y = y₀) ∧ (e₃ = 0 → z = z₀) := by
  have k : ∀ {e₁ e₂ e₃ : ℝ}, e₁ ≠ 0 → e₂ ≠ 0 → e₃ ≠ 0 → ∀ x₀ y₀ z₀ x y z : ℝ,
      (((x, y, z) : V) ∈ Premica (x₀, y₀, z₀) (e₁, e₂, e₃) ↔ (x - x₀) / e₁ = (y - y₀) / e₂ ∧ (y - y₀) / e₂ = (z - z₀) / e₃) := by
    intro e₁ e₂ e₃ h1 h2 h3 x₀ y₀ z₀ x y z
    rw [premica_komponente]
    constructor
    · rintro ⟨t, rfl, rfl, rfl⟩
      constructor <;> field_simp <;> ring
    · rintro ⟨a, b⟩
      refine ⟨(x - x₀) / e₁, ?_, ?_, ?_⟩
      · field_simp; ring
      · rw [a]; field_simp; ring
      · rw [a, b]; field_simp; ring
  refine ⟨k h1 h2 h3 _ _ _ _ _ _, k two_ne_zero (by norm_num) four_ne_zero _ _ _ _ _ _, fun e₁ e₂ e₃ x y z h => ?_⟩
  obtain ⟨t, a, b, c⟩ := (premica_komponente _ _ _ _ _ _ _ _ _).1 h
  exact ⟨fun k => by rw [a, k]; ring, fun k => by rw [b, k]; ring, fun k => by rw [c, k]; ring⟩

example := (kanonicna (e₁ := 2) (e₂ := -1) (e₃ := 4) (by norm_num) (by norm_num) (by norm_num) 1 2 3 1 2 3).2.2 0 1 1 1 2 3 ⟨0, by simp⟩

/-- Točka v ravnini skozi A z normalo n.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#ravnina-normala
besedilo: »Točka $T$ leži v ravnini natanko tedaj, ko je $\overrightarrow{AT}$ pravokoten na $\vec n$, torej $\vec n \cdot (\vec r - \vec r_A) = 0$.« -/
theorem ravnina_normala (n A T : V) : T ∈ Ravnina n (dot n A) ↔ dot n (T - A) = 0 := by rw [(dl _ _ _ 0).2.1, sub_eq_zero]; rfl

/-- Splošna enačba.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#ravnina
besedilo: »$$ax + by + cz = d, \qquad d = \vec n \cdot \vec r_A.$$« -/
theorem ravnina (a b c x y z : ℝ) (A : V) : (dot (a, b, c) ((x, y, z) - A) = 0 ↔ a * x + b * y + c * z = dot (a, b, c) A) ∧
    ∀ d : ℝ, ((x, y, z) : V) ∈ Ravnina (a, b, c) d ↔ a * x + b * y + c * z = d :=
  ⟨by rw [(dl _ _ _ 0).2.1, sub_eq_zero]; rfl, fun _ => Iff.rfl⟩

/-- Parametrični zapis ravnine.
pomozno -/
theorem par {u v : V} (h : kri u v ≠ 0) (A r : V) : r ∈ Ravnina (kri u v) (dot (kri u v) A) ↔ ∃ s t : ℝ, r = A + s • u + t • v := by
  rw [ravnina_normala, dc]
  constructor
  · intro k
    obtain ⟨s, t, e⟩ := baza h (r - A)
    rw [k, zero_div, zero_smul, add_zero] at e
    exact ⟨s, t, by rw [add_assoc, ← e]; abel⟩
  · rintro ⟨s, t, rfl⟩
    rw [show A + s • u + t • v - A = 0 + s • u + t • v by abel, dc, (dl _ _ _ _).1, (dl _ _ _ _).1, dc _ u, dc _ v, (prav _ _).1, (prav _ _).2]
    simp [dot]

/-- Ravnina skozi tri nekolinearne točke; vsebuje jih in je edina taka; parametrični zapis.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#tri-tocke
besedilo: »Ravnino skozi tri nekolinearne točke $A$, $B$, $C$ dobiš z normalo $\vec n = \overrightarrow{AB} \times \overrightarrow{AC}$, ker je vektorski produkt pravokoten na oba vektorja v ravnini. Ravnino lahko zapišeš tudi parametrično, $\vec r = \vec r_A + s\,\vec u + t\,\vec v$, kjer sta $\vec u$, $\vec v$ linearno neodvisna vektorja v ravnini.« -/
theorem tri_tocke {A B C : V} (h : kri (B - A) (C - A) ≠ 0) : dot (B - A) (kri (B - A) (C - A)) = 0 ∧ dot (C - A) (kri (B - A) (C - A)) = 0 ∧
    (∀ X ∈ ({A, B, C} : Set V), X ∈ Ravnina (kri (B - A) (C - A)) (dot (kri (B - A) (C - A)) A)) ∧
    (∀ (n : V) (d : ℝ), n ≠ 0 → A ∈ Ravnina n d → B ∈ Ravnina n d → C ∈ Ravnina n d → Ravnina n d = Ravnina (kri (B - A) (C - A)) (dot (kri (B - A) (C - A)) A)) ∧
    ∀ r, r ∈ Ravnina (kri (B - A) (C - A)) (dot (kri (B - A) (C - A)) A) ↔ ∃ s t : ℝ, r = A + s • (B - A) + t • (C - A) := by
  obtain ⟨p, q⟩ := prav (B - A) (C - A)
  refine ⟨p, q, ?_, fun n d hn hA hB hC => ?_, par h A⟩
  · rintro X (rfl | rfl | rfl)
    · rfl
    · rw [ravnina_normala, dc, p]
    · rw [ravnina_normala, dc, q]
  · have hA : dot n A = d := hA
    have hB : dot n B = d := hB
    have hC : dot n C = d := hC
    have b : dot n (B - A) = 0 := by rw [(dl _ _ _ 0).2.1, hA, hB, sub_self]
    have c : dot n (C - A) = 0 := by rw [(dl _ _ _ 0).2.1, hA, hC, sub_self]
    obtain ⟨t, s, e⟩ := baza h n
    set m := kri (B - A) (C - A) with hm
    set l := dot n m / dot m m with hl
    have z : t • (B - A) + s • (C - A) = 0 := by
      by_contra k
      have a1 := (dd k).1
      have a2 : dot (t • (B - A) + s • (C - A)) (t • (B - A) + s • (C - A)) = dot (t • (B - A) + s • (C - A)) n := by
        rw [e, (dl _ _ m l).1, dc _ m, (dl m _ (C - A) s).1, (dl m 0 (B - A) t).2.2, dc m, dc m, p, q]; ring
      rw [a2, dc _ n, (dl n _ (C - A) s).1, (dl n 0 (B - A) t).2.2, b, c] at a1
      simp at a1
    rw [z, zero_add] at e
    have l0 : l ≠ 0 := fun k => hn (by rw [e, k, zero_smul])
    have f : ∀ X, dot n X = l * dot m X := fun X => by rw [e, dc, (dl _ 0 _ _).2.2, dc X]
    ext X
    change dot n X = d ↔ dot m X = dot m A
    rw [← hA, f, f, mul_right_inj' l0]

example := tri_tocke (A := 0) (B := (1, 1, 0)) (C := (0, 1, 1)) (by rw [sub_zero, sub_zero]; exact mm)

/-- Projekcija na m je tako dolga kot w natanko tedaj, ko je w vzporeden z m.
pomozno -/
theorem enakost {m : V} (hm : m ≠ 0) (w : V) : dol w = |dot w m| / dol m ↔ Vzp w m := by
  obtain ⟨p, q⟩ := dd hm
  have a := dol2 w
  have b := dol2 m
  rw [eq_div_iff q.ne', ← sq_eq_sq₀ (mul_nonneg a.2 b.2) (abs_nonneg _), sq_abs, mul_pow, a.1, b.1, ← sub_eq_zero, ← lag]
  constructor
  · intro h; by_contra k; exact (dd k).1.ne' h
  · intro h; rw [show kri w m = 0 from h]; simp [dot]

/-- Vzporednost z e₁ × e₂ je pravokotnost na oba.
pomozno -/
theorem vzp_prav {e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) (w : V) : Vzp w (kri e₁ e₂) ↔ dot w e₁ = 0 ∧ dot w e₂ = 0 := by
  constructor
  · intro k
    have k' : Vzp (kri e₁ e₂) w := by
      have e : kri (kri e₁ e₂) w = -kri w (kri e₁ e₂) := by refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, Prod.fst_neg, Prod.snd_neg] <;> ring
      rw [Vzp, e, show kri w (kri e₁ e₂) = 0 from k, neg_zero]
    obtain ⟨l, rfl⟩ := (vzp h).1 k'
    constructor <;> simp only [dot, kri, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
  · rintro ⟨a, b⟩
    have e : kri w (kri e₁ e₂) = dot w e₂ • e₁ - dot w e₁ • e₂ := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, dot, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
    rw [Vzp, e, a, b, zero_smul, zero_smul, sub_zero]

/-- Vsaka ravnina n · r = d ima parametrični zapis z dvema parametroma.
pomozno -/
theorem dva_parametra {n : V} (hn : n ≠ 0) (d : ℝ) : ∃ A u v : V, ¬ Vzp u v ∧ ∀ r, r ∈ Ravnina n d ↔ ∃ s t : ℝ, r = A + s • u + t • v := by
  obtain ⟨p, -⟩ := dd hn
  obtain ⟨e, he⟩ : ∃ e, kri n e ≠ 0 := by
    by_contra! k
    have a := k (1, 0, 0); have b := k (0, 1, 0)
    simp [kri] at a b
    exact hn (Prod.ext b.2 (Prod.ext a.2 a.1))
  have k : kri (kri n e) (kri n (kri n e)) = dot (kri n e) (kri n e) • n := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, dot, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
  have q := (dd he).1
  have h : kri (kri n e) (kri n (kri n e)) ≠ 0 := by rw [k]; exact smul_ne_zero q.ne' hn
  refine ⟨(d / dot n n) • n, kri n e, kri n (kri n e), h, fun r => ?_⟩
  rw [← par h, k]
  have l : ∀ w, dot (dot (kri n e) (kri n e) • n) w = dot (kri n e) (kri n e) * dot n w := fun w => by rw [dc, (dl w 0 n _).2.2, dc w n]
  simp only [Ravnina, Set.mem_ofPred_eq, l, (dl n 0 n _).2.2, div_mul_cancel₀ _ p.ne', mul_right_inj' q.ne']

/-- Ravnina, ki vsebuje premico s smerjo e₁ in je vzporedna z e₂, je ena sama.
pomozno -/
theorem edina {A e₁ e₂ n : V} {d : ℝ} (h : ¬ Vzp e₁ e₂) (hn : n ≠ 0) (h1 : Premica A e₁ ⊆ Ravnina n d) (h2 : dot n e₂ = 0) :
    Ravnina n d = Ravnina (kri e₁ e₂) (dot (kri e₁ e₂) A) := by
  have a : dot n A = d := h1 ⟨0, by simp⟩
  have b : A + e₁ ∈ Ravnina n d := h1 ⟨1, by simp⟩
  have c : A + e₂ ∈ Ravnina n d := by
    have := (dl n A e₂ 1).1
    rw [one_smul, h2, a, mul_zero, add_zero] at this; exact this
  have k := (tri_tocke (A := A) (B := A + e₁) (C := A + e₂) (by rw [add_sub_cancel_left, add_sub_cancel_left]; exact h)).2.2.2.1 n d hn a b c
  simpa using k

/-- Tla z = 0 in ravnina x = 2; vsaka linearna enačba n · r = d (n ≠ 0) ima za rešitve ravnino z natanko dvema prostima parametroma.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#tla
besedilo: »$z = 0$ so tla (ravnina $xy$), normala $(0, 0, 1)$ kaže navpično. $x = 2$ je ravnina z normalo $(1, 0, 0)$, vzporedna s steno $x = 0$ in od nje oddaljena $2$. V prostoru ena linearna enačba vzame le eno prostostno stopnjo od treh, zato ostaneta dve: ravnina.« -/
theorem tla : (∀ x y z : ℝ, ((x, y, z) : V) ∈ Ravnina (0, 0, 1) 0 ↔ z = 0) ∧ (∀ x y z : ℝ, ((x, y, z) : V) ∈ Ravnina (1, 0, 0) 2 ↔ x = 2) ∧
    Ravnina (1, 0, 0) 0 ∩ Ravnina (1, 0, 0) 2 = ∅ ∧ Razd (Ravnina (1, 0, 0) 0) (Ravnina (1, 0, 0) 2) 2 ∧
    ∀ (n : V) (d : ℝ), n ≠ 0 → ∃ A u v : V, ¬ Vzp u v ∧ ∀ r, r ∈ Ravnina n d ↔ ∃ s t : ℝ, r = A + s • u + t • v := by
  refine ⟨fun x y z => ?_, fun x y z => ?_, ?_, ?_, fun n d hn => dva_parametra hn d⟩
  · rw [(ravnina 0 0 1 x y z 0).2]; simp
  · rw [(ravnina 1 0 0 x y z 0).2]; simp
  · refine eq_empty_iff_forall_notMem.2 fun X ⟨a, b⟩ => ?_
    have a : dot (1, 0, 0) X = 0 := a
    have b : dot (1, 0, 0) X = 2 := b
    linarith
  · have := rrr e0 0 2
    rwa [show dol (1, 0, 0) = 1 from dol_eq zero_le_one (by norm_num), show |(2 : ℝ) - 0| / 1 = 2 by norm_num] at this

example := tla.2.2.2.2 (1, 2, 2) 15 (by simp)

/-! ## Medsebojna lega -/

/-- Vzporedni smeri in skupna točka: premici sovpadata.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#sovpadata
besedilo: »| da | da | sovpadata |« -/
theorem sovpadata {A B e₁ e₂ X : V} (h1 : e₁ ≠ 0) (h2 : e₂ ≠ 0) (h : Vzp e₁ e₂) (hA : X ∈ Premica A e₁) (hB : X ∈ Premica B e₂) : Premica A e₁ = Premica B e₂ := by
  obtain ⟨k, rfl⟩ := (vzp h1).1 h
  have k0 : k ≠ 0 := fun e => h2 (by rw [e, zero_smul])
  rw [pr hA k0, pr hB one_ne_zero, one_smul]

example := sovpadata (A := 0) (B := 0) (X := 0) e0 e0 ((vzp e0).2 ⟨1, (one_smul _ _).symm⟩) ⟨0, by simp⟩ ⟨0, by simp⟩

/-- Vzporedni smeri brez skupne točke: premici sta disjunktni in ležita v isti ravnini.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#vzporedni
besedilo: »| da | ne | vzporedni |« -/
theorem vzporedni {A B e₁ e₂ : V} (h1 : e₁ ≠ 0) (h : Vzp e₁ e₂) (hn : ¬ ∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) :
    Premica A e₁ ∩ Premica B e₂ = ∅ ∧ ∃ n d, n ≠ 0 ∧ Premica A e₁ ⊆ Ravnina n d ∧ Premica B e₂ ⊆ Ravnina n d := by
  refine ⟨eq_empty_iff_forall_notMem.2 fun X hX => hn ⟨X, hX⟩, kri e₁ (B - A), dot (kri e₁ (B - A)) A, fun e => hn ?_, ?_, ?_⟩
  · exact ⟨B, (premica h1 B).2.2 e, 0, by rw [zero_smul, add_zero]⟩
  · exact lezi (by rw [dc, (prav _ _).1]) rfl
  · obtain ⟨k, rfl⟩ := (vzp h1).1 h
    refine lezi (by rw [(dl _ 0 _ _).2.2, dc, (prav _ _).1, mul_zero]) ?_
    rw [ravnina_normala, dc, (prav _ _).2]

example := vzporedni (A := 0) (B := (0, 1, 0)) e0 ((vzp e0).2 ⟨1, (one_smul _ _).symm⟩) (by
  rintro ⟨X, ⟨t, rfl⟩, s, h⟩
  have := congrArg (fun v : V => v.2.1) h
  simp at this)

/-- Nevzporedni smeri in skupna točka: natanko ena skupna točka.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#sekata
besedilo: »| ne | da | sekata se |« -/
theorem sekata {A B e₁ e₂ X : V} (h : ¬ Vzp e₁ e₂) (hA : X ∈ Premica A e₁) (hB : X ∈ Premica B e₂) : Premica A e₁ ∩ Premica B e₂ = {X} := by
  refine Subset.antisymm (fun Y hY => ?_) (singleton_subset_iff.2 ⟨hA, hB⟩)
  obtain ⟨hY1, hY2⟩ := hY
  rw [pr hA one_ne_zero, one_smul] at hY1
  rw [pr hB one_ne_zero, one_smul] at hY2
  obtain ⟨t, a⟩ := hY1
  obtain ⟨s, b⟩ := hY2
  have := (neod h (t := t) (s := -s) (by rw [neg_smul, ← sub_eq_add_neg, sub_eq_zero]; exact add_left_cancel (a.symm.trans b))).1
  rw [a, this, zero_smul, add_zero]; rfl

example := sekata (A := 0) (B := 0) (X := 0) mm ⟨0, by simp⟩ ⟨0, by simp⟩

/-- Nevzporedni smeri brez skupne točke: nobena ravnina ne vsebuje obeh premic.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#mimobezni
besedilo: »| ne | ne | mimobežni |« -/
theorem mimobezni {A B e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) (hn : ¬ ∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) :
    Premica A e₁ ∩ Premica B e₂ = ∅ ∧ ¬ ∃ n d, n ≠ 0 ∧ Premica A e₁ ⊆ Ravnina n d ∧ Premica B e₂ ⊆ Ravnina n d := by
  refine ⟨eq_empty_iff_forall_notMem.2 fun X hX => hn ⟨X, hX⟩, ?_⟩
  rintro ⟨n, d, n0, ha, hb⟩
  have a0 : dot n A = d := ha ⟨0, by simp⟩
  have a1 : dot n (A + (1 : ℝ) • e₁) = d := ha ⟨1, rfl⟩
  have b0 : dot n B = d := hb ⟨0, by simp⟩
  have b1 : dot n (B + (1 : ℝ) • e₂) = d := hb ⟨1, rfl⟩
  rw [(dl _ _ _ _).1] at a1 b1
  have n1 : dot n e₁ = 0 := by linarith
  have n2 : dot n e₂ = 0 := by linarith
  refine hn ((seka h).2 ?_)
  have k : ∀ w, dot n w = dot w (kri e₁ e₂) / dot (kri e₁ e₂) (kri e₁ e₂) * dot n (kri e₁ e₂) := fun w => by
    obtain ⟨t, s, e⟩ := baza h w
    nth_rw 1 [e]
    rw [(dl _ _ _ _).1, (dl _ _ _ _).1, (dl _ 0 _ _).2.2, n1, n2]; ring
  have q : dot n (kri e₁ e₂) ≠ 0 := fun z => (dd n0).1.ne' (by rw [k n, z, mul_zero])
  have := k (B - A)
  rw [(dl _ _ _ 0).2.1, a0, b0, sub_self, eq_comm, mul_eq_zero, div_eq_zero_iff] at this
  exact (this.resolve_right q).resolve_right (dd h).1.ne'

/-- Premici skozi (0, 0, 0) in (1, 0, 2) nimata skupne točke.
pomozno -/
theorem kabla : ¬ ∃ X, X ∈ Premica (0, 0, 0) (1, 1, 0) ∧ X ∈ Premica (1, 0, 2) (0, 1, 1) := fun h => by
  have := (seka mm).1 h
  norm_num [dot, kri] at this

example := mimobezni mm kabla

/-- Test sekanja.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#test
besedilo: »nevzporedni premici se sekata natanko tedaj, ko je $(\vec r_B - \vec r_A) \cdot (\vec e_1 \times \vec e_2) = 0$« -/
theorem test {A B e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) : (∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) ↔ dot (B - A) (kri e₁ e₂) = 0 := seka h

example := test (A := 0) (B := 0) mm

/-- Premica in ravnina.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#premica-ravnina
besedilo: »*Premica in ravnina* $ax + by + cz = d$: če je $\vec e \cdot \vec n \ne 0$, premica seka ravnino v eni točki. Vstavi $x, y, z$ iz parametrične enačbe v enačbo ravnine in reši na $t$. Če je $\vec e \cdot \vec n = 0$, je premica vzporedna z ravnino. Če $A$ leži v ravnini, leži v njej vsa premica.« -/
theorem premica_ravnina (n A e : V) (d : ℝ) : (dot e n ≠ 0 → Premica A e ∩ Ravnina n d = {A + ((d - dot n A) / dot e n) • e}) ∧
    (dot e n = 0 → A ∈ Ravnina n d → Premica A e ⊆ Ravnina n d) ∧ (dot e n = 0 → A ∉ Ravnina n d → Premica A e ∩ Ravnina n d = ∅) := by
  rw [dc e n]
  refine ⟨fun h => ?_, fun h hA => lezi h hA, fun h hA => eq_empty_iff_forall_notMem.2 ?_⟩
  · ext X
    constructor
    · rintro ⟨⟨t, rfl⟩, k⟩
      have k : dot n (A + t • e) = d := k
      rw [(dl _ _ _ _).1] at k
      rw [show (d - dot n A) / dot n e = t by rw [div_eq_iff h]; linarith]; rfl
    · rintro rfl
      refine ⟨⟨_, rfl⟩, ?_⟩
      change dot n _ = d
      rw [(dl _ _ _ _).1, div_mul_cancel₀ _ h]; ring
  · rintro X ⟨⟨t, rfl⟩, k⟩
    have k : dot n (A + t • e) = d := k
    rw [(dl _ _ _ _).1, h, mul_zero, add_zero] at k
    exact hA k

example := (premica_ravnina (1, 0, 0) 0 (1, 0, 0) 1).1 (by norm_num [dot])
example := (premica_ravnina (1, 0, 0) 0 (0, 1, 0) 0).2.1 (by norm_num [dot]) (by simp [Ravnina, dot])
example := (premica_ravnina (1, 0, 0) 0 (0, 1, 0) 1).2.2 (by norm_num [dot]) (by simp [Ravnina, dot])

/-- Skupna točka nevzporednih ravnin in presečnica skozi njo.
pomozno -/
theorem pres {n₁ n₂ T : V} {d₁ d₂ : ℝ} (h : kri n₁ n₂ ≠ 0) (h1 : T ∈ Ravnina n₁ d₁) (h2 : T ∈ Ravnina n₂ d₂) :
    Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ = Premica T (kri n₁ n₂) := by
  refine Subset.antisymm ?_ (subset_inter (lezi (prav _ _).1 h1) (lezi (prav _ _).2 h2))
  rintro X ⟨k1, k2⟩
  have h1 : dot n₁ T = d₁ := h1
  have h2 : dot n₂ T = d₂ := h2
  have k1 : dot n₁ X = d₁ := k1
  have k2 : dot n₂ X = d₂ := k2
  refine (premica h X).2.2 ?_
  have a : dot n₁ (X - T) = 0 := by rw [(dl _ _ _ 0).2.1, h1, k1, sub_self]
  have b : dot n₂ (X - T) = 0 := by rw [(dl _ _ _ 0).2.1, h2, k2, sub_self]
  generalize X - T = w at a b
  simp only [dot] at a b
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [kri, Prod.fst_zero, Prod.snd_zero]
  · linear_combination n₂.1 * a - n₁.1 * b
  · linear_combination n₂.2.1 * a - n₁.2.1 * b
  · linear_combination n₂.2.2 * a - n₁.2.2 * b

/-- Obstoj skupne točke nevzporednih ravnin.
pomozno -/
theorem prest {n₁ n₂ : V} (h : kri n₁ n₂ ≠ 0) (d₁ d₂ : ℝ) : ∃ T, T ∈ Ravnina n₁ d₁ ∧ T ∈ Ravnina n₂ d₂ := by
  have p := (dd h).1.ne'
  rw [lag] at p
  refine ⟨((d₁ * dot n₂ n₂ - d₂ * dot n₁ n₂) / (dot n₁ n₁ * dot n₂ n₂ - dot n₁ n₂ ^ 2)) • n₁ + ((d₂ * dot n₁ n₁ - d₁ * dot n₁ n₂) / (dot n₁ n₁ * dot n₂ n₂ - dot n₁ n₂ ^ 2)) • n₂, ?_, ?_⟩
  · change dot n₁ _ = d₁
    rw [(dl _ _ _ _).1, (dl _ 0 _ _).2.2, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff p]; ring
  · change dot n₂ _ = d₂
    rw [(dl _ _ _ _).1, (dl _ 0 _ _).2.2, dc n₂ n₁, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff p]; ring

/-- Dve ravnini.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#dve-ravnini
besedilo: »*Dve ravnini* z normalama $\vec n_1$, $\vec n_2$: če $\vec n_1 \parallel \vec n_2$, sta ravnini vzporedni ali sovpadata. Sicer se sekata v premici s smernim vektorjem $\vec n_1 \times \vec n_2$.« -/
theorem dve_ravnini {n₁ n₂ : V} (h1 : n₁ ≠ 0) (h2 : n₂ ≠ 0) (d₁ d₂ : ℝ) : (Vzp n₁ n₂ → Ravnina n₁ d₁ = Ravnina n₂ d₂ ∨ Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ = ∅) ∧
    (¬ Vzp n₁ n₂ → ∃ T, Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ = Premica T (kri n₁ n₂)) := by
  constructor
  · intro h
    obtain ⟨k, rfl⟩ := (vzp h1).1 h
    have k0 : k ≠ 0 := fun e => h2 (by rw [e, zero_smul])
    have f : ∀ X, dot (k • n₁) X = k * dot n₁ X := fun X => by rw [dc, (dl _ 0 _ _).2.2, dc]
    by_cases e : d₂ = k * d₁
    · left; ext X
      change dot n₁ X = d₁ ↔ dot (k • n₁) X = d₂
      rw [f, e, mul_right_inj' k0]
    · right
      refine eq_empty_iff_forall_notMem.2 fun X ⟨a, b⟩ => e ?_
      have a : dot n₁ X = d₁ := a
      have b : dot (k • n₁) X = d₂ := b
      rw [← b, f, a]
  · intro h
    obtain ⟨T, a, b⟩ := prest h d₁ d₂
    exact ⟨T, pres h a b⟩

/-- pomozno -/
theorem m0 : ((1, 1, 0) : V) ≠ 0 ∧ ((0, 1, 1) : V) ≠ 0 := ⟨fun h => one_ne_zero (congrArg (fun v : V => v.1) h), fun h => one_ne_zero (congrArg (fun v : V => v.2.1) h)⟩

example := (dve_ravnini m0.1 m0.2 1 2).2 mm
example := (dve_ravnini e0 e0 1 2).1 ((vzp e0).2 ⟨1, (one_smul _ _).symm⟩)

/-- Ravnini se ne sekata v eni sami točki.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#ne-v-tocki
besedilo: »Ne. Če imata skupno točko $T$ in nista vzporedni, je vektor $\vec n_1 \times \vec n_2$ pravokoten na obe normali, torej leži v obeh ravninah. Cela premica skozi $T$ v tej smeri je skupna. Ravnini se zato sekata v premici ali pa sploh ne (ali sovpadata).« -/
theorem ne_v_tocki {n₁ n₂ : V} (h1 : n₁ ≠ 0) (h2 : n₂ ≠ 0) (d₁ d₂ : ℝ) : (∀ T, Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ ≠ {T}) ∧ dot n₁ (kri n₁ n₂) = 0 ∧ dot n₂ (kri n₁ n₂) = 0 ∧
    ∀ T ∈ Ravnina n₁ d₁ ∩ Ravnina n₂ d₂, Premica T (kri n₁ n₂) ⊆ Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ := by
  refine ⟨fun T e => ?_, (prav _ _).1, (prav _ _).2, fun T hT => subset_inter (lezi (prav _ _).1 hT.1) (lezi (prav _ _).2 hT.2)⟩
  have hT : T ∈ Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ := by rw [e]; rfl
  by_cases h : kri n₁ n₂ = 0
  · obtain ⟨k, rfl⟩ := (vzp h1).1 h
    have k0 : k ≠ 0 := fun e => h2 (by rw [e, zero_smul])
    have g : ∃ w : V, w ≠ 0 ∧ dot n₁ w = 0 := by
      by_cases z : n₁.1 = 0
      · exact ⟨(1, 0, 0), e0, by simp [dot, z]⟩
      · exact ⟨(-n₁.2.1, n₁.1, 0), fun q => z (congrArg (fun v : V => v.2.1) q), by simp only [dot]; ring⟩
    obtain ⟨w, w0, hw⟩ := g
    have : T + (1 : ℝ) • w ∈ Ravnina n₁ d₁ ∩ Ravnina (k • n₁) d₂ :=
      ⟨lezi hw hT.1 ⟨1, rfl⟩, lezi (by rw [dc, (dl _ 0 _ _).2.2, dc, hw, mul_zero]) hT.2 ⟨1, rfl⟩⟩
    rw [e] at this
    exact w0 (by simpa using this)
  · have : T + (1 : ℝ) • kri n₁ n₂ ∈ Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ := by rw [pres h hT.1 hT.2]; exact ⟨1, rfl⟩
    rw [e] at this
    exact h (by simpa using this)

example := (ne_v_tocki e0 e0 0 0).2.2.2 0 ⟨by simp [Ravnina, dot], by simp [Ravnina, dot]⟩

/-! ## Razdalje in koti -/

/-- Točka in ravnina.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#razdalja-ravnina
besedilo: »$$\delta = \frac{|a x_1 + b y_1 + c z_1 - d|}{\sqrt{a^2 + b^2 + c^2}}.$$« -/
theorem razdalja_ravnina {a b c : ℝ} (h : ((a, b, c) : V) ≠ 0) (d x₁ y₁ z₁ : ℝ) :
    Razd (Ravnina (a, b, c) d) {(x₁, y₁, z₁)} (|a * x₁ + b * y₁ + c * z₁ - d| / √(a ^ 2 + b ^ 2 + c ^ 2)) := rtr h _ _

example := razdalja_ravnina e0 0 1 0 0

/-- Točka in premica.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#razdalja-premica
besedilo: »$$\delta = \frac{|\overrightarrow{AT} \times \vec e|}{|\vec e|}.$$« -/
theorem razdalja_premica {e : V} (h : e ≠ 0) (A T : V) : Razd (Premica A e) {T} (dol (kri (T - A) e) / dol e) := rtp h A T

example := razdalja_premica e0 0 0

/-- Mimobežni premici (formula velja za vse nevzporedne).
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#razdalja-mimobezni
besedilo: »$$\delta = \frac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}.$$« -/
theorem razdalja_mimobezni {e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) (A B : V) : Razd (Premica A e₁) (Premica B e₂) (|dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂)) := rpp h A B

example := razdalja_mimobezni mm 0 0

/-- Vzporedni ravnini in premica, vzporedna z ravnino: zadošča razdalja ene točke.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#razdalja-vzporedni
besedilo: »*Vzporedni ravnini ali premica, vzporedna z ravnino:* vzemi eno točko in izračunaj njeno razdaljo od drugega objekta.« -/
theorem razdalja_vzporedni {n : V} (h : n ≠ 0) (d₁ d₂ : ℝ) : (∀ T ∈ Ravnina n d₁, ∀ δ, Razd (Ravnina n d₂) {T} δ → Razd (Ravnina n d₂) (Ravnina n d₁) δ) ∧
    ∀ A e : V, dot e n = 0 → ∀ δ, Razd (Ravnina n d₂) {A} δ → Razd (Ravnina n d₂) (Premica A e) δ := by
  constructor
  · intro T hT δ hd
    have hT : dot n T = d₁ := hT
    have := rtr h T d₂
    rw [hT] at this
    rw [hd.unique this]; exact rrr h d₂ d₁
  · intro A e he δ hd
    have a := rtr h A d₂
    rw [hd.unique a]
    obtain ⟨P, hP, Q, hQ, k⟩ := a.1
    refine ⟨⟨P, hP, Q, ⟨0, by rw [zero_smul, add_zero]; exact hQ⟩, k⟩, ?_⟩
    rintro x ⟨P, hP, Q, ⟨t, rfl⟩, rfl⟩
    have hP : dot n P = d₂ := hP
    exact (proj h _).2 _ (by rw [dc _ n, (dl _ _ _ 0).2.1, (dl _ _ _ _).1, dc n e, he, hP]; ring)

example := (razdalja_vzporedni e0 1 2).1 (1, 0, 0) (by simp [Ravnina, dot]) _ (rtr e0 _ _)
example := (razdalja_vzporedni e0 1 2).2 0 (0, 1, 0) (by simp [dot]) _ (rtr e0 _ _)

/-- Kot med premicama.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#kot-premici
besedilo: »Med premicama: $\cos\varphi = \dfrac{|\vec e_1 \cdot \vec e_2|}{|\vec e_1|\,|\vec e_2|}$.« -/
theorem kot_premici (e₁ e₂ : V) : cos (kot e₁ e₂) = |dot e₁ e₂| / (dol e₁ * dol e₂) ∧ 0 ≤ kot e₁ e₂ ∧ kot e₁ e₂ ≤ π / 2 := kk e₁ e₂

/-- Kot med ravninama.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#kot-ravnini
besedilo: »Med ravninama: enako, z normalama $\vec n_1$, $\vec n_2$.« -/
theorem kot_ravnini (n₁ n₂ : V) : cos (kot n₁ n₂) = |dot n₁ n₂| / (dol n₁ * dol n₂) ∧ 0 ≤ kot n₁ n₂ ∧ kot n₁ n₂ ≤ π / 2 := kk n₁ n₂

/-- Kot med premico in ravnino.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#kot-premica-ravnina
besedilo: »Med premico in ravnino: normala je pravokotna na ravnino, zato kot med $\vec e$ in $\vec n$ dopolnjuje iskani kot do $90^\circ$. Zato $\sin\varphi = \dfrac{|\vec e \cdot \vec n|}{|\vec e|\,|\vec n|}$.« -/
theorem kot_premica_ravnina (e n : V) : kotr e n + kot e n = π / 2 ∧ sin (kotr e n) = |dot e n| / (dol e * dol n) ∧ 0 ≤ kotr e n ∧ kotr e n ≤ π / 2 := by
  obtain ⟨a, b, c⟩ := kk e n
  exact ⟨by rw [kotr]; ring, by rw [kotr, sin_pi_div_two_sub, a], by rw [kotr]; linarith, by rw [kotr]; linarith⟩

/-! ## Primer 1 -/

/-- Postopek.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p1-0
besedilo: »$\vec n = \overrightarrow{AB} \times \overrightarrow{AC}$, nato $d = \vec n \cdot \vec r_A$« -/
theorem p1_0 {A B C : V} (h : kri (B - A) (C - A) ≠ 0) : ∀ X ∈ ({A, B, C} : Set V), X ∈ Ravnina (kri (B - A) (C - A)) (dot (kri (B - A) (C - A)) A) := (tri_tocke h).2.2.1

example := p1_0 (A := 0) (B := (1, 1, 0)) (C := (0, 1, 1)) (by rw [sub_zero, sub_zero]; exact mm)

/-- Vektorja.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p1-1
besedilo: »Vektorja v ravnini: $\overrightarrow{AB} = (-1, 2, 0)$, $\overrightarrow{AC} = (-1, 0, 3)$.« -/
theorem p1_1 : ((0, 2, 0) : V) - (1, 0, 0) = (-1, 2, 0) ∧ ((0, 0, 3) : V) - (1, 0, 0) = (-1, 0, 3) := by norm_num

/-- Normala.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p1-2
besedilo: »Normala: $\vec n = \big(2 \cdot 3 - 0 \cdot 0,\ 0 \cdot (-1) - (-1) \cdot 3,\ (-1) \cdot 0 - 2 \cdot (-1)\big) = (6, 3, 2)$.« -/
theorem p1_2 : kri (-1, 2, 0) (-1, 0, 3) = (2 * 3 - 0 * 0, 0 * (-1) - (-1) * 3, (-1) * 0 - 2 * (-1)) ∧ kri (-1, 2, 0) (-1, 0, 3) = (6, 3, 2) := by norm_num [kri]

/-- Prosti člen.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p1-3
besedilo: »$d = \vec n \cdot \vec r_A = 6 \cdot 1 + 3 \cdot 0 + 2 \cdot 0 = 6$.« -/
theorem p1_3 : dot (6, 3, 2) (1, 0, 0) = 6 * 1 + 3 * 0 + 2 * 0 ∧ (6 : ℝ) * 1 + 3 * 0 + 2 * 0 = 6 := by norm_num [dot]

/-- Preizkus.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p1-4
besedilo: »Preverimo z $B$ in $C$: $3 \cdot 2 = 6$ in $2 \cdot 3 = 6$, obe točki ustrezata.« -/
theorem p1_4 : ((0, 2, 0) : V) ∈ Ravnina (6, 3, 2) 6 ∧ ((0, 0, 3) : V) ∈ Ravnina (6, 3, 2) 6 ∧ (3 : ℝ) * 2 = 6 ∧ (2 : ℝ) * 3 = 6 := by norm_num [Ravnina, dot]

/-- Odgovor: to je edina ravnina skozi A, B, C.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p1-5
besedilo: »Odgovor: ravnina ima enačbo $6x + 3y + 2z = 6$.« -/
theorem p1_5 : (∀ X ∈ ({(1, 0, 0), (0, 2, 0), (0, 0, 3)} : Set V), X ∈ Ravnina (6, 3, 2) 6) ∧ (∀ x y z : ℝ, ((x, y, z) : V) ∈ Ravnina (6, 3, 2) 6 ↔ 6 * x + 3 * y + 2 * z = 6) ∧
    ∀ n d, n ≠ 0 → ((1, 0, 0) : V) ∈ Ravnina n d → ((0, 2, 0) : V) ∈ Ravnina n d → ((0, 0, 3) : V) ∈ Ravnina n d → Ravnina n d = Ravnina (6, 3, 2) 6 := by
  have h : kri ((0, 2, 0) - (1, 0, 0)) ((0, 0, 3) - (1, 0, 0)) = (6, 3, 2) := by rw [p1_1.1, p1_1.2, p1_2.2]
  have k := tri_tocke (A := (1, 0, 0)) (B := (0, 2, 0)) (C := (0, 0, 3)) (by rw [h]; exact fun e => (by norm_num : (6 : ℝ) ≠ 0) (congrArg (fun v : V => v.1) e))
  rw [h, p1_3.1, p1_3.2] at k
  exact ⟨k.2.2.1, fun _ _ _ => Iff.rfl, k.2.2.2.1⟩

example := p1_5.2.2 (6, 3, 2) 6 (fun e => (by norm_num : (6 : ℝ) ≠ 0) (congrArg (fun v : V => v.1) e)) (by norm_num [Ravnina, dot]) p1_4.1 p1_4.2.1

/-! ## Primer 2 -/

/-- Nastavek.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p2-0
besedilo: »Premica: $x = 1 + 2t$, $y = t$, $z = -1 + 2t$; vstavi v $\Sigma$. Kot: $\sin\varphi = \dfrac{|\vec e \cdot \vec n|}{|\vec e|\,|\vec n|}$.« -/
theorem p2_0 (e n : V) : (∀ x y z : ℝ, ((x, y, z) : V) ∈ Premica (1, 0, -1) (2, 1, 2) ↔ ∃ t : ℝ, x = 1 + 2 * t ∧ y = t ∧ z = -1 + 2 * t) ∧
    sin (kotr e n) = |dot e n| / (dol e * dol n) := by
  refine ⟨fun x y z => ?_, (kot_premica_ravnina e n).2.1⟩
  rw [premica_komponente]
  exact exists_congr fun t => by rw [zero_add, mul_one, mul_comm t 2]

/-- Žarek seka steno.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p2-1
besedilo: »Najprej $\vec e \cdot \vec n = 2 + 2 + 4 = 8 \ne 0$, zato žarek steno res seka.« -/
theorem p2_1 : dot (2, 1, 2) (1, 2, 2) = 2 + 2 + 4 ∧ (2 : ℝ) + 2 + 4 = 8 ∧ (8 : ℝ) ≠ 0 ∧ ∃ X, Premica (1, 0, -1) (2, 1, 2) ∩ Ravnina (1, 2, 2) 15 = {X} := by
  refine ⟨by norm_num [dot], by norm_num, by norm_num, _, (premica_ravnina _ _ _ _).1 (by norm_num [dot])⟩

/-- Parameter.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p2-2
besedilo: »Vstavimo: $(1 + 2t) + 2t + 2(-1 + 2t) = 15$, torej $-1 + 8t = 15$ in $t = 2$.« -/
theorem p2_2 (t : ℝ) : ((1 + 2 * t) + 2 * t + 2 * (-1 + 2 * t) = 15 ↔ -1 + 8 * t = 15) ∧ (-1 + 8 * t = 15 ↔ t = 2) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Presečišče.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p2-3
besedilo: »Presečišče: $Q = (1 + 4,\ 0 + 2,\ -1 + 4) = (5, 2, 3)$. Preverimo: $5 + 4 + 6 = 15$.« -/
theorem p2_3 : Premica (1, 0, -1) (2, 1, 2) ∩ Ravnina (1, 2, 2) 15 = {(1 + 4, 0 + 2, -1 + 4)} ∧ ((1 + 4, 0 + 2, -1 + 4) : V) = (5, 2, 3) ∧ (5 : ℝ) + 4 + 6 = 15 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [(premica_ravnina _ _ _ _).1 (by norm_num [dot])]
  norm_num [dot]

/-- Dolžini.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p2-4
besedilo: »Dolžini: $|\vec e| = \sqrt{4 + 1 + 4} = 3$, $|\vec n| = \sqrt{1 + 4 + 4} = 3$.« -/
theorem p2_4 : dol (2, 1, 2) = √(4 + 1 + 4) ∧ dol (2, 1, 2) = 3 ∧ dol (1, 2, 2) = √(1 + 4 + 4) ∧ dol (1, 2, 2) = 3 :=
  ⟨by rw [dol]; norm_num, dol_eq (by norm_num) (by norm_num), by rw [dol]; norm_num, dol_eq (by norm_num) (by norm_num)⟩

/-- Kot.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p2-5
besedilo: »$\sin\varphi = \dfrac{8}{3 \cdot 3} = \dfrac{8}{9}$, zato $\varphi \approx 62{,}7^\circ$. Sinus, ker $\vec n$ stoji pravokotno na steno.« -/
theorem p2_5 : sin (kotr (2, 1, 2) (1, 2, 2)) = 8 / (3 * 3) ∧ (8 : ℝ) / (3 * 3) = 8 / 9 ∧ |kotr (2, 1, 2) (1, 2, 2) * (180 / π) - 62.7| < 0.05 := by
  have q : |dot (2, 1, 2) (1, 2, 2)| / (dol (2, 1, 2) * dol (1, 2, 2)) = 8 / (3 * 3) := by rw [p2_4.2.1, p2_4.2.2.2, p2_1.1]; norm_num
  refine ⟨by rw [(kot_premica_ravnina _ _).2.1, q], by norm_num, ?_⟩
  have s := stop (c := 8 / (3 * 3)) (a := 27.25) (b := 27.35) (lt_of_lt_of_le (by norm_num) c1L) (c1U.trans_lt (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
  have p : π / 2 * (180 / π) = 90 := by have := pi_pos.ne'; field_simp; norm_num
  rw [kotr, kot, q, sub_mul, p]
  exact meja (by linarith [s.2]) (by linarith [s.1])

/-- Odgovor.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p2-6
besedilo: »Odgovor: žarek zadene steno v točki $Q(5, 2, 3)$ pod kotom približno $62{,}7^\circ$.« -/
theorem p2_6 : Premica (1, 0, -1) (2, 1, 2) ∩ Ravnina (1, 2, 2) 15 = {(5, 2, 3)} ∧ |kotr (2, 1, 2) (1, 2, 2) * (180 / π) - 62.7| < 0.05 := ⟨by rw [p2_3.1, p2_3.2.1], p2_5.2.2⟩

/-! ## Primer 3 -/

/-- Formula razdalje.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p3-0
besedilo: »$$\delta = \frac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}$$« -/
theorem p3_0 {A B e₁ e₂ : V} {δ : ℝ} (h : ¬ Vzp e₁ e₂) : Razd (Premica A e₁) (Premica B e₂) δ ↔ δ = |dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂) :=
  ⟨fun k => k.unique (rpp h A B), fun k => k ▸ rpp h A B⟩

example := p3_0 (A := 0) (B := 0) (δ := 0) mm

/-- Nevzporednost.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p3-1
besedilo: »Smerna vektorja nista vzporedna: vsak večkratnik $(1, 1, 0)$ ima tretjo komponento $0$, $(0, 1, 1)$ pa ne.« -/
theorem p3_1 : ¬ Vzp (1, 1, 0) (0, 1, 1) ∧ (∀ k : ℝ, (k • ((1, 1, 0) : V)).2.2 = 0) ∧ ((0, 1, 1) : V).2.2 ≠ 0 := ⟨mm, fun k => by simp, one_ne_zero⟩

/-- Vektorski produkt.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p3-2
besedilo: »Vektorski produkt: $\vec e_1 \times \vec e_2 = (1 \cdot 1 - 0 \cdot 1,\ 0 \cdot 0 - 1 \cdot 1,\ 1 \cdot 1 - 1 \cdot 0) = (1, -1, 1)$.« -/
theorem p3_2 : kri (1, 1, 0) (0, 1, 1) = (1 * 1 - 0 * 1, 0 * 0 - 1 * 1, 1 * 1 - 1 * 0) ∧ kri (1, 1, 0) (0, 1, 1) = (1, -1, 1) := by norm_num [kri]

/-- Mimobežnost.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p3-3
besedilo: »$\overrightarrow{AB} = (1, 0, 2)$ in $\overrightarrow{AB} \cdot (1, -1, 1) = 1 - 0 + 2 = 3 \ne 0$. Premici nista v isti ravnini, torej sta mimobežni.« -/
theorem p3_3 : ((1, 0, 2) : V) - (0, 0, 0) = (1, 0, 2) ∧ dot (1, 0, 2) (1, -1, 1) = 1 - 0 + 2 ∧ (1 : ℝ) - 0 + 2 = 3 ∧ Premica (0, 0, 0) (1, 1, 0) ∩ Premica (1, 0, 2) (0, 1, 1) = ∅ ∧
    ¬ ∃ n d, n ≠ 0 ∧ Premica (0, 0, 0) (1, 1, 0) ⊆ Ravnina n d ∧ Premica (1, 0, 2) (0, 1, 1) ⊆ Ravnina n d :=
  ⟨by norm_num, by norm_num [dot], by norm_num, mimobezni mm kabla⟩

/-- Dolžina.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p3-4
besedilo: »$|\vec e_1 \times \vec e_2| = \sqrt{1 + 1 + 1} = \sqrt{3}$.« -/
theorem p3_4 : dol (kri (1, 1, 0) (0, 1, 1)) = √(1 + 1 + 1) ∧ √(1 + 1 + 1 : ℝ) = √3 := ⟨by rw [p3_2.2, dol]; norm_num, by norm_num⟩

/-- Količnik a/√3 = b√3.
pomozno -/
theorem k3 {a b : ℝ} (h : a = b * 3) : a / √3 = b * √3 := by
  have s : √(3 : ℝ) ^ 2 = 3 := sq_sqrt (by norm_num)
  have : √(3 : ℝ) ≠ 0 := (sqrt_pos.2 (by norm_num)).ne'
  rw [h, div_eq_iff this]; linear_combination -b * s

/-- pomozno -/
theorem w3 : |√3 - 1.73| < 0.005 ∧ |3 * √3 - 5.20| < 0.005 := by
  have a : 1.732 < √(3 : ℝ) := lt_sqrt_of_sq_lt (by norm_num)
  have b : √(3 : ℝ) < 1.7321 := (sqrt_lt' (by norm_num)).2 (by norm_num)
  exact ⟨meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩

/-- Razdalja.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p3-5
besedilo: »$\delta = \dfrac{3}{\sqrt{3}} = \sqrt{3} \approx 1{,}73$.« -/
theorem p3_5 : |dot ((1, 0, 2) - (0, 0, 0)) (kri (1, 1, 0) (0, 1, 1))| / dol (kri (1, 1, 0) (0, 1, 1)) = 3 / √3 ∧ 3 / √3 = √3 ∧ |√3 - 1.73| < 0.005 := by
  refine ⟨?_, (k3 (b := 1) (by norm_num)).trans (one_mul _), w3.1⟩
  rw [p3_4.1, p3_4.2, p3_2.2, p3_3.1, p3_3.2.1, p3_3.2.2.1]; norm_num

/-- Odgovor.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p3-6
besedilo: »Odgovor: kabla se ne dotikata (mimobežna sta), najmanjša razdalja med njima je $\sqrt{3}\,\mathrm{m} \approx 1{,}73\,\mathrm{m}$.« -/
theorem p3_6 : (¬ ∃ X, X ∈ Premica (0, 0, 0) (1, 1, 0) ∧ X ∈ Premica (1, 0, 2) (0, 1, 1)) ∧ Razd (Premica (0, 0, 0) (1, 1, 0)) (Premica (1, 0, 2) (0, 1, 1)) √3 ∧ |√3 - 1.73| < 0.005 :=
  ⟨kabla, (p3_0 mm).2 (p3_5.1.trans p3_5.2.1).symm, w3.1⟩

/-! ## Primer 4 -/

/-- pomozno -/
theorem n4 : ((2, -1, 2) : V) ≠ 0 ∧ dol (2, -1, 2) = 3 := ⟨fun h => two_ne_zero (congrArg (fun v : V => v.1) h), dol_eq (by norm_num) (by norm_num)⟩

/-- Nastavek.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p4-0
besedilo: »Vzemi točko $T \in \Sigma_1$ in izračunaj $\delta = \dfrac{|2x_1 - y_1 + 2z_1 - 12|}{\sqrt{2^2 + 1^2 + 2^2}}$.« -/
theorem p4_0 {x₁ y₁ z₁ : ℝ} (h : ((x₁, y₁, z₁) : V) ∈ Ravnina (2, -1, 2) 3) :
    Razd (Ravnina (2, -1, 2) 12) (Ravnina (2, -1, 2) 3) (|2 * x₁ - y₁ + 2 * z₁ - 12| / √(2 ^ 2 + 1 ^ 2 + 2 ^ 2)) := by
  refine (razdalja_vzporedni n4.1 3 12).1 _ h _ ?_
  convert razdalja_ravnina n4.1 12 x₁ y₁ z₁ using 2
  · congr 1; ring
  · norm_num

/-- Vzporedni ravnini.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p4-1
besedilo: »Normali sta enaki, $\vec n = (2, -1, 2)$, desni strani različni: ravnini sta vzporedni.« -/
theorem p4_1 : Ravnina (2, -1, 2) 3 ∩ Ravnina (2, -1, 2) 12 = ∅ ∧ (3 : ℝ) ≠ 12 := by
  refine ⟨eq_empty_iff_forall_notMem.2 fun X ⟨a, b⟩ => ?_, by norm_num⟩
  have a : dot (2, -1, 2) X = 3 := a
  have b : dot (2, -1, 2) X = 12 := b
  linarith

/-- Točka.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p4-2
besedilo: »Točka na $\Sigma_1$: postavi $x = z = 0$, dobiš $-y = 3$, torej $T(0, -3, 0)$.« -/
theorem p4_2 (y : ℝ) : (((0, y, 0) : V) ∈ Ravnina (2, -1, 2) 3 ↔ -y = 3) ∧ ((0, -3, 0) : V) ∈ Ravnina (2, -1, 2) 3 := by
  constructor
  · change dot _ _ = _ ↔ _
    rw [show dot (2, -1, 2) (0, y, 0) = -y by simp only [dot]; ring]
  · norm_num [Ravnina, dot]

example := p4_0 (p4_2 0).2

/-- Dolžina normale.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p4-3
besedilo: »Dolžina normale: $|\vec n| = \sqrt{4 + 1 + 4} = 3$.« -/
theorem p4_3 : dol (2, -1, 2) = √(4 + 1 + 4) ∧ dol (2, -1, 2) = 3 := ⟨by rw [dol]; norm_num, n4.2⟩

/-- Debelina.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#p4-4
besedilo: »$\delta = \dfrac{|0 + 3 + 0 - 12|}{3} = \dfrac{9}{3} = 3$. Plošča je debela $3$ enote. Hitreje: pri enakih normalah je $\delta = \frac{|d_2 - d_1|}{|\vec n|}$.« -/
theorem p4_4 : |(0 : ℝ) + 3 + 0 - 12| / 3 = 9 / 3 ∧ (9 : ℝ) / 3 = 3 ∧ Razd (Ravnina (2, -1, 2) 3) (Ravnina (2, -1, 2) 12) 3 ∧
    ∀ (n : V) (d₁ d₂ : ℝ), n ≠ 0 → Razd (Ravnina n d₁) (Ravnina n d₂) (|d₂ - d₁| / dol n) := by
  refine ⟨by norm_num, by norm_num, ?_, fun n d₁ d₂ h => rrr h d₁ d₂⟩
  have := rrr n4.1 3 12
  rwa [n4.2, show |(12 : ℝ) - 3| / 3 = 3 by norm_num] at this

example := p4_4.2.2.2 (1, 0, 0) 0 1 e0

/-! ## Pogoste napake -/

/-- Ena enačba je ravnina, dve premica.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#napaka-premica
besedilo: »V prostoru ena enačba določi ravnino. Popravek: premico zapiši parametrično ali kot presek dveh ravnin (dve enačbi).« -/
theorem napaka_premica {n₁ n₂ : V} (h : ¬ Vzp n₁ n₂) (d₁ d₂ : ℝ) : (∃ T, Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ = Premica T (kri n₁ n₂)) ∧ ∀ A e, Ravnina n₁ d₁ ≠ Premica A e := by
  obtain ⟨T, a, b⟩ := prest h d₁ d₂
  refine ⟨⟨T, pres h a b⟩, fun A e k => ?_⟩
  have n0 : n₁ ≠ 0 := fun z => h (by rw [z]; simp [Vzp, kri])
  have q : ∀ w, dot n₁ w = 0 → ∃ t : ℝ, w = t • e := fun w hw => by
    have x : T + (1 : ℝ) • w ∈ Ravnina n₁ d₁ := lezi hw a ⟨1, rfl⟩
    have y := a
    rw [k] at x y
    obtain ⟨s, y⟩ := y
    obtain ⟨t, x⟩ := x
    refine ⟨t - s, ?_⟩
    rw [one_smul, y] at x
    rw [sub_smul]
    exact eq_sub_of_add_eq (by rw [add_comm]; exact add_left_cancel (by rw [← add_assoc]; exact x))
  obtain ⟨t, x⟩ := q _ (prav n₁ n₂).1
  obtain ⟨s, y⟩ := q (kri n₁ (kri n₁ n₂)) (prav _ _).1
  have t0 : t ≠ 0 := fun z => h (show kri n₁ n₂ = 0 by rw [x, z, zero_smul])
  have z : kri n₁ (kri n₁ n₂) = (s / t) • kri n₁ n₂ := by rw [y, x, smul_smul, div_mul_cancel₀ _ t0]
  have c := (prav n₁ (kri n₁ n₂)).2
  rw [z, (dl _ 0 _ _).2.2, mul_eq_zero] at c
  have s0 := c.resolve_right (dd h).1.ne'
  rw [s0, zero_smul] at z
  have l := lag n₁ (kri n₁ n₂)
  rw [z, (prav _ _).1] at l
  have := mul_pos (dd n0).1 (dd h).1
  simp [dot] at l this
  rcases l with l | l <;> simp [l] at this

example := napaka_premica mm 0 0

/-- Nevzporedni premici se v prostoru ne sekata nujno; protiprimer in pogoj.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#napaka-sekanje
besedilo: »V prostoru sta lahko mimobežni. Popravek: preveri še $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$.« -/
theorem napaka_sekanje : (¬ Vzp (1, 1, 0) (0, 1, 1) ∧ ¬ ∃ X, X ∈ Premica (0, 0, 0) (1, 1, 0) ∧ X ∈ Premica (1, 0, 2) (0, 1, 1)) ∧
    ∀ A B e₁ e₂ : V, ¬ Vzp e₁ e₂ → ((∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) ↔ dot (B - A) (kri e₁ e₂) = 0) := ⟨⟨mm, kabla⟩, fun _ _ _ _ h => seka h⟩

example := napaka_sekanje.2 0 0 (1, 1, 0) (0, 1, 1) mm

/-- Kosinus da kot z normalo.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#napaka-kosinus
besedilo: »Kosinus med $\vec e$ in $\vec n$ da kot med premico in **normalo**, torej $90^\circ - \varphi$. Popravek: uporabi $\sin\varphi$.« -/
theorem napaka_kosinus (e n : V) : arccos (|dot e n| / (dol e * dol n)) = π / 2 - kotr e n ∧ sin (kotr e n) = |dot e n| / (dol e * dol n) :=
  ⟨by rw [kotr, sub_sub_cancel, kot], (kot_premica_ravnina e n).2.1⟩

/-- Deljenje z dolžino normale: |vrednost| je razdalja za vse točke natanko pri |n| = 1; že ena točka zunaj ravnine, za katero to velja, da |n| = 1.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#napaka-deljenje
besedilo: »Vrednost $ax_1 + by_1 + cz_1 - d$ je (do predznaka) razdalja za vsako točko le, če je $|\vec n| = 1$. Popravek: absolutna vrednost in deljenje z $\sqrt{a^2 + b^2 + c^2}$.« -/
theorem napaka_deljenje {a b c : ℝ} (h : ((a, b, c) : V) ≠ 0) (d : ℝ) :
    ((∀ x y z : ℝ, Razd (Ravnina (a, b, c) d) {(x, y, z)} |a * x + b * y + c * z - d|) ↔ dol (a, b, c) = 1) ∧
    (∀ x y z : ℝ, a * x + b * y + c * z - d ≠ 0 → Razd (Ravnina (a, b, c) d) {(x, y, z)} |a * x + b * y + c * z - d| → dol (a, b, c) = 1) ∧
    ∀ x y z : ℝ, Razd (Ravnina (a, b, c) d) {(x, y, z)} (|a * x + b * y + c * z - d| / √(a ^ 2 + b ^ 2 + c ^ 2)) := by
  obtain ⟨p, q⟩ := dd h
  have k : ∀ x y z : ℝ, a * x + b * y + c * z - d ≠ 0 → Razd (Ravnina (a, b, c) d) {(x, y, z)} |a * x + b * y + c * z - d| → dol (a, b, c) = 1 := fun x y z h0 k => by
    have e := k.unique (razdalja_ravnina h d x y z)
    change _ = _ / dol (a, b, c) at e
    rw [eq_div_iff q.ne'] at e
    exact mul_left_cancel₀ (abs_ne_zero.2 h0) (e.trans (mul_one _).symm)
  refine ⟨⟨fun g => ?_, fun e x y z => ?_⟩, k, fun x y z => razdalja_ravnina h d x y z⟩
  · have p' : a * a + b * b + c * c ≠ 0 := p.ne'
    refine k ((d + 1) / (a * a + b * b + c * c) * a) ((d + 1) / (a * a + b * b + c * c) * b) ((d + 1) / (a * a + b * b + c * c) * c) ?_ (g _ _ _)
    rw [show a * ((d + 1) / (a * a + b * b + c * c) * a) + b * ((d + 1) / (a * a + b * b + c * c) * b) + c * ((d + 1) / (a * a + b * b + c * c) * c) - d =
      (d + 1) / (a * a + b * b + c * c) * (a * a + b * b + c * c) - d by ring, div_mul_cancel₀ _ p']
    norm_num
  · have r := razdalja_ravnina h d x y z
    change Razd _ _ (_ / dol (a, b, c)) at r
    rwa [e, div_one] at r

example := (napaka_deljenje e0 0).1.2 (dol_eq zero_le_one (by norm_num)) 3 4 5
example := (napaka_deljenje e0 0).2.1 3 4 5 (by norm_num) ((napaka_deljenje e0 0).1.2 (dol_eq zero_le_one (by norm_num)) 3 4 5)

/-- Različna parametra: premici skozi (0, 0, 0) in (1, −2, 0) s smerema (1, 0, 0) in (0, 1, 0) se sekata pri t = 1, s = 2, pri istem parametru pa nikoli.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#napaka-parameter
besedilo: »To zahteva, da obe »prideta« v točko ob istem $t$, kar ni potrebno. Popravek: vzemi različna parametra $t$ in $s$.« -/
theorem napaka_parameter : (∃ t s : ℝ, (0 : V) + t • (1, 0, 0) = (1, -2, 0) + s • (0, 1, 0)) ∧ ¬ ∃ t : ℝ, (0 : V) + t • (1, 0, 0) = (1, -2, 0) + t • (0, 1, 0) := by
  refine ⟨⟨1, 2, by norm_num⟩, fun ⟨t, h⟩ => ?_⟩
  have a := congrArg (fun v : V => v.1) h
  have b := congrArg (fun v : V => v.2.1) h
  simp at a b
  linarith

/-! ## Povzetek -/

/-- Premica.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#povzetek-premica
besedilo: »Premica: $\vec r = \vec r_A + t\,\vec e$ (parametrična), kanonična $\frac{x - x_0}{e_1} = \frac{y - y_0}{e_2} = \frac{z - z_0}{e_3}$.« -/
theorem povzetek_premica {e₁ e₂ e₃ : ℝ} (h1 : e₁ ≠ 0) (h2 : e₂ ≠ 0) (h3 : e₃ ≠ 0) (x₀ y₀ z₀ x y z : ℝ) :
    (((x, y, z) : V) ∈ Premica (x₀, y₀, z₀) (e₁, e₂, e₃) ↔ ∃ t : ℝ, ((x, y, z) : V) = (x₀, y₀, z₀) + t • (e₁, e₂, e₃)) ∧
    (((x, y, z) : V) ∈ Premica (x₀, y₀, z₀) (e₁, e₂, e₃) ↔ (x - x₀) / e₁ = (y - y₀) / e₂ ∧ (y - y₀) / e₂ = (z - z₀) / e₃) := ⟨Iff.rfl, (kanonicna h1 h2 h3 _ _ _ _ _ _).1⟩

example := povzetek_premica (e₁ := 1) (e₂ := 1) (e₃ := 1) one_ne_zero one_ne_zero one_ne_zero 0 0 0 0 0 0

/-- Ravnina.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#povzetek-ravnina
besedilo: »Ravnina: $ax + by + cz = d$ z normalo $\vec n = (a, b, c)$; skozi tri točke $\vec n = \overrightarrow{AB} \times \overrightarrow{AC}$.« -/
theorem povzetek_ravnina {A B C : V} (h : kri (B - A) (C - A) ≠ 0) : (∀ a b c d x y z : ℝ, ((x, y, z) : V) ∈ Ravnina (a, b, c) d ↔ a * x + b * y + c * z = d) ∧
    ∀ X ∈ ({A, B, C} : Set V), X ∈ Ravnina (kri (B - A) (C - A)) (dot (kri (B - A) (C - A)) A) := ⟨fun _ _ _ _ _ _ _ => Iff.rfl, (tri_tocke h).2.2.1⟩

example := povzetek_ravnina (A := 0) (B := (1, 1, 0)) (C := (0, 1, 1)) (by rw [sub_zero, sub_zero]; exact mm)

/-- Lege premic.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#povzetek-premici
besedilo: »Premici: sovpadata, vzporedni, sekata se ali mimobežni; nevzporedni se sekata $\iff \overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$.« -/
theorem povzetek_premici {A B e₁ e₂ : V} (h1 : e₁ ≠ 0) (h2 : e₂ ≠ 0) : (Vzp e₁ e₂ → Premica A e₁ = Premica B e₂ ∨ Premica A e₁ ∩ Premica B e₂ = ∅) ∧
    (¬ Vzp e₁ e₂ → ((∃ X, Premica A e₁ ∩ Premica B e₂ = {X}) ↔ dot (B - A) (kri e₁ e₂) = 0)) := by
  constructor
  · intro h
    by_cases k : ∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂
    · obtain ⟨X, a, b⟩ := k
      exact Or.inl (sovpadata h1 h2 h a b)
    · exact Or.inr (vzporedni h1 h k).1
  · intro h
    rw [← seka h]
    refine ⟨fun ⟨X, k⟩ => ⟨X, ?_⟩, fun ⟨X, a, b⟩ => ⟨X, sekata h a b⟩⟩
    have : X ∈ Premica A e₁ ∩ Premica B e₂ := by rw [k]; rfl
    exact this

example := (povzetek_premici (A := 0) (B := 0) m0.1 m0.2).2 mm
example := (povzetek_premici (A := 0) (B := 0) e0 e0).1 ((vzp e0).2 ⟨1, (one_smul _ _).symm⟩)

/-- Premica in ravnina, dve ravnini.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#povzetek-ravnini
besedilo: »Premica in ravnina: $\vec e \cdot \vec n \ne 0$ seka (vstavi in reši na $t$), sicer vzporedna ali leži v njej. Dve ravnini: vzporedni ali presečnica s smerjo $\vec n_1 \times \vec n_2$.« -/
theorem povzetek_ravnini {n₁ n₂ : V} (h1 : n₁ ≠ 0) (h2 : n₂ ≠ 0) (A e : V) (d₁ d₂ : ℝ) : (dot e n₁ ≠ 0 → ∃ X, Premica A e ∩ Ravnina n₁ d₁ = {X}) ∧
    (dot e n₁ = 0 → Premica A e ⊆ Ravnina n₁ d₁ ∨ Premica A e ∩ Ravnina n₁ d₁ = ∅) ∧
    (Vzp n₁ n₂ → Ravnina n₁ d₁ = Ravnina n₂ d₂ ∨ Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ = ∅) ∧ (¬ Vzp n₁ n₂ → ∃ T, Ravnina n₁ d₁ ∩ Ravnina n₂ d₂ = Premica T (kri n₁ n₂)) := by
  obtain ⟨a, b, c⟩ := premica_ravnina n₁ A e d₁
  exact ⟨fun h => ⟨_, a h⟩, fun h => (em (A ∈ Ravnina n₁ d₁)).imp (b h) (c h), dve_ravnini h1 h2 d₁ d₂⟩

example := (povzetek_ravnini m0.1 m0.2 0 (1, 0, 0) 1 2).1 (by norm_num [dot])
example := (povzetek_ravnini m0.1 m0.2 0 (0, 0, 1) 1 2).2.1 (by norm_num [dot])
example := (povzetek_ravnini m0.1 m0.2 0 0 1 2).2.2.2 mm
example := (povzetek_ravnini e0 e0 0 0 1 2).2.2.1 ((vzp e0).2 ⟨1, (one_smul _ _).symm⟩)

/-- Razdalje.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#povzetek-razdalje
besedilo: »Razdalje: točka–ravnina $\frac{|ax_1 + by_1 + cz_1 - d|}{|\vec n|}$, točka–premica $\frac{|\overrightarrow{AT} \times \vec e|}{|\vec e|}$, mimobežnici $\frac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}$.« -/
theorem povzetek_razdalje {n e₁ e₂ : V} (hn : n ≠ 0) (h1 : e₁ ≠ 0) (h : ¬ Vzp e₁ e₂) (A B T : V) (d : ℝ) : Razd (Ravnina n d) {T} (|dot n T - d| / dol n) ∧
    Razd (Premica A e₁) {T} (dol (kri (T - A) e₁) / dol e₁) ∧ Razd (Premica A e₁) (Premica B e₂) (|dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂)) := ⟨rtr hn T d, rtp h1 A T, rpp h A B⟩

example := povzetek_razdalje e0 m0.1 mm 0 0 0 0

/-- Koti.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#povzetek-koti
besedilo: »Koti v $[0^\circ, 90^\circ]$: med premicama in med ravninama $\cos$, med premico in ravnino $\sin$.« -/
theorem povzetek_koti (u v : V) : (0 ≤ kot u v ∧ kot u v ≤ π / 2 ∧ cos (kot u v) = |dot u v| / (dol u * dol v)) ∧
    0 ≤ kotr u v ∧ kotr u v ≤ π / 2 ∧ sin (kotr u v) = |dot u v| / (dol u * dol v) :=
  ⟨⟨(kk u v).2.1, (kk u v).2.2, (kk u v).1⟩, (kot_premica_ravnina u v).2.2.1, (kot_premica_ravnina u v).2.2.2, (kot_premica_ravnina u v).2.1⟩

/-- Kriterij sekanja.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#izpit-kriterij
besedilo: »kriterij: nevzporedni premici se sekata natanko tedaj, ko je $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$, z utemeljitvijo;« -/
theorem izpit_kriterij {A B e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) : (∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) ↔ dot (B - A) (kri e₁ e₂) = 0 := seka h

example := izpit_kriterij (A := 0) (B := 0) mm

/-! ## Naloga 1 -/

/-- Vektorski produkt.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-2
besedilo: »Vektorski produkt: $\vec e_1 \times \vec e_2 = (2 \cdot 2 - 3 \cdot 3,\ 3 \cdot (-1) - 1 \cdot 2,\ 1 \cdot 3 - 2 \cdot (-1)) = (-5, -5, 5)$.« -/
theorem n1_2 : kri (1, 2, 3) (-1, 3, 2) = (2 * 2 - 3 * 3, 3 * (-1) - 1 * 2, 1 * 3 - 2 * (-1)) ∧ kri (1, 2, 3) (-1, 3, 2) = (-5, -5, 5) := by norm_num [kri]

/-- pomozno -/
theorem n1m : kri (1, 2, 3) (-1, 3, 2) ≠ 0 := by
  rw [n1_2.2]; exact fun h => (by norm_num : (5 : ℝ) ≠ 0) (congrArg (fun v : V => v.2.2) h)

/-- Nevzporednost.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-1
besedilo: »Smerna vektorja nista vzporedna: iz prve komponente bi moral biti $\vec e_2 = -\vec e_1 = (-1, -2, -3)$, kar ne drži.« -/
theorem n1_1 : ¬ Vzp (1, 2, 3) (-1, 3, 2) ∧ (∀ k : ℝ, (k • ((1, 2, 3) : V)).1 = -1 → k = -1) ∧ (-1 : ℝ) • ((1, 2, 3) : V) = (-1, -2, -3) ∧ ((-1, -2, -3) : V) ≠ (-1, 3, 2) :=
  ⟨n1m, fun k h => by simpa using h, by norm_num, by norm_num⟩

example := n1_1.2.1 (-1) (by simp)

/-- Mimobežnost: premici nimata skupne točke in smeri nista vzporedni.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-3
besedilo: »$\overrightarrow{AB} = (5, 2, -2)$ in $\overrightarrow{AB} \cdot (-5, -5, 5) = -25 - 10 - 10 = -45 \ne 0$. Premici sta mimobežni.« -/
theorem n1_3 : ((6, 3, -2) : V) - (1, 1, 0) = (5, 2, -2) ∧ dot (5, 2, -2) (-5, -5, 5) = -25 - 10 - 10 ∧ (-25 : ℝ) - 10 - 10 = -45 ∧ (-45 : ℝ) ≠ 0 ∧
    Premica (1, 1, 0) (1, 2, 3) ∩ Premica (6, 3, -2) (-1, 3, 2) = ∅ ∧ ¬ Vzp (1, 2, 3) (-1, 3, 2) := by
  have a : ((6, 3, -2) : V) - (1, 1, 0) = (5, 2, -2) := by norm_num
  have b : dot (5, 2, -2) (-5, -5, 5) = -25 - 10 - 10 := by norm_num [dot]
  refine ⟨a, b, by norm_num, by norm_num, (mimobezni n1m fun h => ?_).1, n1m⟩
  have := (seka n1m).1 h
  rw [a, n1_2.2, b] at this; norm_num at this

/-- Razdalja.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-4
besedilo: »$|\vec e_1 \times \vec e_2| = \sqrt{25 + 25 + 25} = 5\sqrt{3}$, zato $\delta = \dfrac{45}{5\sqrt{3}} = 3\sqrt{3} \approx 5{,}20$.« -/
theorem n1_4 : dol (kri (1, 2, 3) (-1, 3, 2)) = √(25 + 25 + 25) ∧ √(25 + 25 + 25 : ℝ) = 5 * √3 ∧ Razd (Premica (1, 1, 0) (1, 2, 3)) (Premica (6, 3, -2) (-1, 3, 2)) (45 / (5 * √3)) ∧
    45 / (5 * √3) = 3 * √3 ∧ |3 * √3 - 5.20| < 0.005 := by
  have a : dol (kri (1, 2, 3) (-1, 3, 2)) = √(25 + 25 + 25) := by rw [n1_2.2, dol]; norm_num
  have b : √(25 + 25 + 25 : ℝ) = 5 * √3 := by rw [show (25 + 25 + 25 : ℝ) = 5 ^ 2 * 3 by norm_num, sqrt_mul (by norm_num), sqrt_sq (by norm_num)]
  refine ⟨a, b, ?_, ?_, w3.2⟩
  · have := rpp n1m (1, 1, 0) (6, 3, -2)
    rwa [a, b, n1_2.2, n1_3.1, n1_3.2.1, n1_3.2.2.1, show |(-45 : ℝ)| = 45 by norm_num] at this
  · rw [← div_div]; exact k3 (by norm_num)

/-- Točki na premicah in njun vektor; |PQ| je razdalja med premicama natanko tedaj, ko je PQ pravokoten na obe smeri.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-5
besedilo: »Točki: $P = (1 + t,\ 1 + 2t,\ 3t)$, $Q = (6 - s,\ 3 + 3s,\ -2 + 2s)$. Vektor $\overrightarrow{PQ} = (5 - s - t,\ 2 + 3s - 2t,\ -2 + 2s - 3t)$ mora biti pravokoten na $\vec e_1$ in na $\vec e_2$.« -/
theorem n1_5 (t s : ℝ) : ((1, 1, 0) : V) + t • (1, 2, 3) = (1 + t, 1 + 2 * t, 3 * t) ∧ ((6, 3, -2) : V) + s • (-1, 3, 2) = (6 - s, 3 + 3 * s, -2 + 2 * s) ∧
    ((6 - s, 3 + 3 * s, -2 + 2 * s) : V) - (1 + t, 1 + 2 * t, 3 * t) = (5 - s - t, 2 + 3 * s - 2 * t, -2 + 2 * s - 3 * t) ∧
    (Razd (Premica (1, 1, 0) (1, 2, 3)) (Premica (6, 3, -2) (-1, 3, 2)) (dol (5 - s - t, 2 + 3 * s - 2 * t, -2 + 2 * s - 3 * t)) ↔
      dot (5 - s - t, 2 + 3 * s - 2 * t, -2 + 2 * s - 3 * t) (1, 2, 3) = 0 ∧ dot (5 - s - t, 2 + 3 * s - 2 * t, -2 + 2 * s - 3 * t) (-1, 3, 2) = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  pick_goal 4
  · have r := rpp n1m (1, 1, 0) (6, 3, -2)
    have e : dot (((6, 3, -2) : V) - (1, 1, 0)) (kri (1, 2, 3) (-1, 3, 2)) = dot (5 - s - t, 2 + 3 * s - 2 * t, -2 + 2 * s - 3 * t) (kri (1, 2, 3) (-1, 3, 2)) := by
      rw [n1_2.2, n1_3.1]; simp only [dot]; ring
    rw [e] at r
    rw [← vzp_prav n1m, ← enakost n1m]
    exact ⟨fun k => k.unique r, fun k => k ▸ r⟩
  all_goals refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp <;> ring

/-- Pogoja pravokotnosti.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-6
besedilo: »$\overrightarrow{PQ} \cdot \vec e_1 = 0$ da $3 + 11s - 14t = 0$, $\overrightarrow{PQ} \cdot \vec e_2 = 0$ da $-3 + 14s - 11t = 0$.« -/
theorem n1_6 (t s : ℝ) : (dot (5 - s - t, 2 + 3 * s - 2 * t, -2 + 2 * s - 3 * t) (1, 2, 3) = 0 ↔ 3 + 11 * s - 14 * t = 0) ∧
    (dot (5 - s - t, 2 + 3 * s - 2 * t, -2 + 2 * s - 3 * t) (-1, 3, 2) = 0 ↔ -3 + 14 * s - 11 * t = 0) := by
  constructor <;> simp only [dot] <;> constructor <;> intro h <;> linarith

/-- Edina rešitev sistema.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-7
besedilo: »Vsota enačb je $25s - 25t = 0$, torej $s = t$. Iz prve enačbe $3 - 3t = 0$, zato $t = 1$ in $s = 1$.« -/
theorem n1_7 (t s : ℝ) : (3 + 11 * s - 14 * t = 0 → -3 + 14 * s - 11 * t = 0 → 25 * s - 25 * t = 0 ∧ s = t ∧ 3 - 3 * t = 0) ∧
    (3 + 11 * s - 14 * t = 0 ∧ -3 + 14 * s - 11 * t = 0 ↔ t = 1 ∧ s = 1) := by
  refine ⟨fun a b => ⟨by linarith, by linarith, by linarith⟩, ?_⟩
  constructor
  · rintro ⟨a, b⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

example := (n1_7 1 1).1 (by norm_num) (by norm_num)

/-- Točki, v katerih je razdalja dosežena.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-8
besedilo: »$P = (2, 3, 3)$, $Q = (5, 6, 0)$. Preverimo: $\overrightarrow{PQ} = (3, 3, -3)$ in $|\overrightarrow{PQ}| = \sqrt{9 + 9 + 9} = 3\sqrt{3}$, enako kot v koraku 4.« -/
theorem n1_8 : ((2, 3, 3) : V) ∈ Premica (1, 1, 0) (1, 2, 3) ∧ ((5, 6, 0) : V) ∈ Premica (6, 3, -2) (-1, 3, 2) ∧ ((5, 6, 0) : V) - (2, 3, 3) = (3, 3, -3) ∧
    dol ((5, 6, 0) - (2, 3, 3)) = √(9 + 9 + 9) ∧ √(9 + 9 + 9 : ℝ) = 3 * √3 := by
  have a : ((5, 6, 0) : V) - (2, 3, 3) = (3, 3, -3) := by norm_num
  exact ⟨⟨1, by norm_num⟩, ⟨1, by norm_num⟩, a, by rw [a, dol]; norm_num,
    by rw [show (9 + 9 + 9 : ℝ) = 3 ^ 2 * 3 by norm_num, sqrt_mul (by norm_num), sqrt_sq (by norm_num)]⟩

/-- Ravnina, ki vsebuje p in je vzporedna s q; je ena sama.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-9
besedilo: »Iskana ravnina vsebuje smeri $\vec e_1$ in $\vec e_2$, zato je njena normala $\vec e_1 \times \vec e_2 = (-5, -5, 5)$ ali krajše $\vec n = (1, 1, -1)$. Skozi $A$: $d = 1 + 1 - 0 = 2$.« -/
theorem n1_9 : kri (1, 2, 3) (-1, 3, 2) = (-5, -5, 5) ∧ ((-5, -5, 5) : V) = (-5 : ℝ) • (1, 1, -1) ∧ dot (1, 1, -1) (1, 1, 0) = 1 + 1 - 0 ∧ (1 : ℝ) + 1 - 0 = 2 ∧
    Premica (1, 1, 0) (1, 2, 3) ⊆ Ravnina (1, 1, -1) 2 ∧ dot (-1, 3, 2) (1, 1, -1) = 0 ∧
    ∀ (n : V) (d : ℝ), n ≠ 0 → Premica (1, 1, 0) (1, 2, 3) ⊆ Ravnina n d → dot n (-1, 3, 2) = 0 → Ravnina n d = Ravnina (1, 1, -1) 2 := by
  refine ⟨n1_2.2, by norm_num, by norm_num [dot], by norm_num, lezi (by norm_num [dot]) (by norm_num [Ravnina, dot]), by norm_num [dot], fun n d hn h1 h2 => ?_⟩
  rw [edina n1m hn h1 h2, n1_2.2]
  ext ⟨x, y, z⟩
  simp only [Ravnina, dot, Set.mem_ofPred_eq]
  constructor <;> intro k <;> linarith

example := n1_9.2.2.2.2.2.2 (2, 2, -2) 4 (by simp) (lezi (by norm_num [dot]) (by norm_num [Ravnina, dot])) (by norm_num [dot])

/-- Odgovor: mimobežnost (nevzporedni, brez skupne točke), razdalja in edina ravnina skozi p, vzporedna s q.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n1-10
besedilo: »Odgovor: premici sta mimobežni, $\delta = 3\sqrt{3}$, doseže se med $P(2, 3, 3)$ in $Q(5, 6, 0)$; ravnina je $x + y - z = 2$. Kontrola: razdalja točke $B$ od te ravnine je $\dfrac{|6 + 3 + 2 - 2|}{\sqrt{3}} = \dfrac{9}{\sqrt{3}} = 3\sqrt{3}$.« -/
theorem n1_10 : ¬ Vzp (1, 2, 3) (-1, 3, 2) ∧ Premica (1, 1, 0) (1, 2, 3) ∩ Premica (6, 3, -2) (-1, 3, 2) = ∅ ∧ Razd (Premica (1, 1, 0) (1, 2, 3)) (Premica (6, 3, -2) (-1, 3, 2)) (3 * √3) ∧
    dol ((5, 6, 0) - (2, 3, 3)) = 3 * √3 ∧ Premica (1, 1, 0) (1, 2, 3) ⊆ Ravnina (1, 1, -1) 2 ∧ Premica (6, 3, -2) (-1, 3, 2) ∩ Ravnina (1, 1, -1) 2 = ∅ ∧
    (∀ x y z : ℝ, ((x, y, z) : V) ∈ Ravnina (1, 1, -1) 2 ↔ x + y - z = 2) ∧ Razd (Ravnina (1, 1, -1) 2) {(6, 3, -2)} (|6 + 3 + 2 - 2| / √3) ∧ |(6 : ℝ) + 3 + 2 - 2| / √3 = 9 / √3 ∧ 9 / √3 = 3 * √3 ∧
    ∀ (n : V) (d : ℝ), n ≠ 0 → Premica (1, 1, 0) (1, 2, 3) ⊆ Ravnina n d → dot n (-1, 3, 2) = 0 → Ravnina n d = Ravnina (1, 1, -1) 2 := by
  refine ⟨n1m, n1_3.2.2.2.2.1, n1_4.2.2.2.1 ▸ n1_4.2.2.1, n1_8.2.2.2.1.trans n1_8.2.2.2.2, n1_9.2.2.2.2.1, (premica_ravnina _ _ _ _).2.2 n1_9.2.2.2.2.2.1 (by norm_num [Ravnina, dot]), fun x y z => ?_, ?_, by norm_num, k3 (by norm_num), n1_9.2.2.2.2.2.2⟩
  · rw [(ravnina 1 1 (-1) x y z 0).2, one_mul, one_mul, neg_one_mul, sub_eq_add_neg]
  · convert rtr (n := (1, 1, -1)) (fun h => one_ne_zero (congrArg (fun v : V => v.1) h)) (6, 3, -2) 2 using 2
    · norm_num [dot]
    · rw [dol]; norm_num

example := n1_10.2.2.2.2.2.2.2.2.2.2 (2, 2, -2) 4 (by simp) (lezi (by norm_num [dot]) (by norm_num [Ravnina, dot])) (by norm_num [dot])

/-! ## Naloga 2 -/

/-- Smer presečnice.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-2
besedilo: »Smer presečnice: $\vec e = \vec n_1 \times \vec n_2 = (1 \cdot 2 - 1 \cdot (-1),\ 1 \cdot 1 - 1 \cdot 2,\ 1 \cdot (-1) - 1 \cdot 1) = (3, -1, -2)$.« -/
theorem n2_2 : kri (1, 1, 1) (1, -1, 2) = (1 * 2 - 1 * (-1), 1 * 1 - 1 * 2, 1 * (-1) - 1 * 1) ∧ kri (1, 1, 1) (1, -1, 2) = (3, -1, -2) := by norm_num [kri]

/-- pomozno -/
theorem n2m : kri (1, 1, 1) (1, -1, 2) ≠ 0 := by
  rw [n2_2.2]; exact fun h => (by norm_num : (3 : ℝ) ≠ 0) (congrArg (fun v : V => v.1) h)

/-- Ravnini se sekata.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-1
besedilo: »Normali $\vec n_1 = (1, 1, 1)$ in $\vec n_2 = (1, -1, 2)$ nista vzporedni, zato se ravnini sekata v premici.« -/
theorem n2_1 : ¬ Vzp (1, 1, 1) (1, -1, 2) ∧ ∃ T, Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 = Premica T (kri (1, 1, 1) (1, -1, 2)) := ⟨n2m, (napaka_premica n2m 6 4).1⟩

/-- Točka na presečnici.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-3
besedilo: »Točka na presečnici: pri $z = 0$ je $x + y = 6$ in $x - y = 4$, torej $x = 5$, $y = 1$. Točka $A(5, 1, 0)$.« -/
theorem n2_3 : (∀ x y : ℝ, (((x, y, 0) : V) ∈ Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 ↔ x + y = 6 ∧ x - y = 4) ∧ (x + y = 6 ∧ x - y = 4 ↔ x = 5 ∧ y = 1)) ∧
    ((5, 1, 0) : V) ∈ Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 := by
  refine ⟨fun x y => ⟨?_, ?_⟩, by norm_num [Ravnina, dot], by norm_num [Ravnina, dot]⟩
  · change (dot (1, 1, 1) (x, y, 0) = 6 ∧ dot (1, -1, 2) (x, y, 0) = 4) ↔ _
    rw [show dot (1, 1, 1) (x, y, 0) = x + y by simp only [dot]; ring, show dot (1, -1, 2) (x, y, 0) = x - y by simp only [dot]; ring]
  · constructor
    · rintro ⟨a, b⟩; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num

/-- Presečnica.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-4
besedilo: »Presečnica: $x = 5 + 3t$, $y = 1 - t$, $z = -2t$.« -/
theorem n2_4 (x y z : ℝ) : ((x, y, z) : V) ∈ Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 ↔ ∃ t : ℝ, x = 5 + 3 * t ∧ y = 1 - t ∧ z = -2 * t := by
  rw [pres n2m n2_3.2.1 n2_3.2.2, n2_2.2, premica_komponente]
  exact exists_congr fun t => by rw [mul_comm t 3, mul_neg_one, ← sub_eq_add_neg, zero_add, mul_comm t (-2)]

/-- Kot.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-5
besedilo: »Kot: $\vec n_1 \cdot \vec n_2 = 1 - 1 + 2 = 2$, $|\vec n_1| = \sqrt{3}$, $|\vec n_2| = \sqrt{6}$. $\cos\varphi = \dfrac{2}{\sqrt{3}\,\sqrt{6}} = \dfrac{\sqrt{2}}{3}$, zato $\varphi \approx 61{,}9^\circ$.« -/
theorem n2_5 : dot (1, 1, 1) (1, -1, 2) = 1 - 1 + 2 ∧ dol (1, 1, 1) = √3 ∧ dol (1, -1, 2) = √6 ∧ cos (kot (1, 1, 1) (1, -1, 2)) = 2 / (√3 * √6) ∧ 2 / (√3 * √6) = √2 / 3 ∧
    |kot (1, 1, 1) (1, -1, 2) * (180 / π) - 61.9| < 0.05 := by
  have a : dot (1, 1, 1) (1, -1, 2) = 1 - 1 + 2 := by norm_num [dot]
  have b : dol (1, 1, 1) = √3 := by rw [dol]; norm_num
  have c : dol (1, -1, 2) = √6 := by rw [dol]; norm_num
  have q : |dot (1, 1, 1) (1, -1, 2)| / (dol (1, 1, 1) * dol (1, -1, 2)) = 2 / (√3 * √6) := by rw [a, b, c]; norm_num
  have s2 : √(2 : ℝ) ^ 2 = 2 := sq_sqrt (by norm_num)
  have p2 : 0 < √(2 : ℝ) := sqrt_pos.2 (by norm_num)
  have e : 2 / (√3 * √6) = √2 / 3 := by
    rw [← sqrt_mul (by norm_num), show (3 * 6 : ℝ) = 3 ^ 2 * 2 by norm_num, sqrt_mul (by norm_num), sqrt_sq (by norm_num), div_eq_div_iff (by positivity) (by norm_num)]
    linear_combination -3 * s2
  refine ⟨a, b, c, by rw [(kk _ _).1, q], e, ?_⟩
  have l : 1.41421 < √(2 : ℝ) := lt_sqrt_of_sq_lt (by norm_num)
  have u : √(2 : ℝ) < 1.41422 := (sqrt_lt' (by norm_num)).2 (by norm_num)
  have s := stop (c := √2 / 3) (a := 61.85) (b := 61.95) (lt_of_lt_of_le (by linarith) c2L) (c2U.trans_lt (by linarith)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [kot, q, e]
  exact meja (by linarith [s.1]) (by linarith [s.2])

/-- Vektorski produkt.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-6
besedilo: »$\overrightarrow{AT} = (-4, 0, 1)$ in $\overrightarrow{AT} \times \vec e = (0 \cdot (-2) - 1 \cdot (-1),\ 1 \cdot 3 - (-4) \cdot (-2),\ (-4) \cdot (-1) - 0 \cdot 3) = (1, -5, 4)$.« -/
theorem n2_6 : ((1, 1, 1) : V) - (5, 1, 0) = (-4, 0, 1) ∧ kri (-4, 0, 1) (3, -1, -2) = (0 * (-2) - 1 * (-1), 1 * 3 - (-4) * (-2), (-4) * (-1) - 0 * 3) ∧
    kri (-4, 0, 1) (3, -1, -2) = (1, -5, 4) := by norm_num [kri]

/-- Razdalja točke od presečnice.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-7
besedilo: »$|\overrightarrow{AT} \times \vec e| = \sqrt{1 + 25 + 16} = \sqrt{42}$, $|\vec e| = \sqrt{9 + 1 + 4} = \sqrt{14}$, zato $\delta = \dfrac{\sqrt{42}}{\sqrt{14}} = \sqrt{3} \approx 1{,}73$.« -/
theorem n2_7 : dol (kri (-4, 0, 1) (3, -1, -2)) = √(1 + 25 + 16) ∧ √(1 + 25 + 16 : ℝ) = √42 ∧ dol (3, -1, -2) = √(9 + 1 + 4) ∧ √(9 + 1 + 4 : ℝ) = √14 ∧
    Razd (Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4) {(1, 1, 1)} (√42 / √14) ∧ √42 / √14 = √3 ∧ |√3 - 1.73| < 0.005 := by
  have a : dol (kri (-4, 0, 1) (3, -1, -2)) = √(1 + 25 + 16) := by rw [n2_6.2.2, dol]; norm_num
  have a' : √(1 + 25 + 16 : ℝ) = √42 := by norm_num
  have b : dol (3, -1, -2) = √(9 + 1 + 4) := by rw [dol]; norm_num
  have b' : √(9 + 1 + 4 : ℝ) = √14 := by norm_num
  refine ⟨a, a', b, b', ?_, by rw [← sqrt_div (by norm_num)]; norm_num, w3.1⟩
  rw [pres n2m n2_3.2.1 n2_3.2.2, n2_2.2]
  have := rtp (e := (3, -1, -2)) (by rw [← n2_2.2]; exact n2m) (5, 1, 0) (1, 1, 1)
  rwa [n2_6.1, a, a', b, b'] at this

/-- Ravnina skozi presečnico in T; je ena sama.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-8
besedilo: »Ravnina skozi presečnico in $T$ vsebuje vektorja $\overrightarrow{AT}$ in $\vec e$, zato je njena normala $(1, -5, 4)$. Skozi $A$: $d = 5 - 5 + 0 = 0$.« -/
theorem n2_8 : dot (1, -5, 4) (-4, 0, 1) = 0 ∧ dot (1, -5, 4) (3, -1, -2) = 0 ∧ dot (1, -5, 4) (5, 1, 0) = 5 - 5 + 0 ∧ (5 : ℝ) - 5 + 0 = 0 ∧
    Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 ⊆ Ravnina (1, -5, 4) 0 ∧
    ∀ (n : V) (d : ℝ), n ≠ 0 → Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 ⊆ Ravnina n d → (1, 1, 1) ∈ Ravnina n d → Ravnina n d = Ravnina (1, -5, 4) 0 := by
  refine ⟨by norm_num [dot], by norm_num [dot], by norm_num [dot], by norm_num, ?_, ?_⟩ <;> rw [pres n2m n2_3.2.1 n2_3.2.2, n2_2.2]
  · exact lezi (by norm_num [dot]) (by norm_num [Ravnina, dot])
  · intro n d hn h1 h2
    have k : kri (3, -1, -2) (-4, 0, 1) = (-1, 5, -4) := by norm_num [kri]
    have a : dot n (5, 1, 0) = d := h1 ⟨0, by simp⟩
    have b : dot n (1, 1, 1) = d := h2
    rw [edina (e₂ := (-4, 0, 1)) (fun q => by rw [Vzp, k] at q; simp at q) hn h1 (by simp only [dot] at a b ⊢; linarith), k]
    ext ⟨x, y, z⟩
    simp only [Ravnina, dot, Set.mem_ofPred_eq]
    constructor <;> intro k <;> linarith

example := n2_8.2.2.2.2.2 (2, -10, 8) 0 (by simp) (fun r h => by have := n2_8.2.2.2.2.1 h; simp only [Ravnina, dot, Set.mem_ofPred_eq] at this ⊢; linarith)
  (by norm_num [Ravnina, dot])

/-- Preizkus.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-9
besedilo: »Preverimo s $T$: $1 - 5 + 4 = 0$. Točka ustreza.« -/
theorem n2_9 : ((1, 1, 1) : V) ∈ Ravnina (1, -5, 4) 0 ∧ (1 : ℝ) - 5 + 4 = 0 := by norm_num [Ravnina, dot]

/-- Odgovor; iskana ravnina je ena sama.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n2-10
besedilo: »Odgovor: presečnica je $\vec r = (5, 1, 0) + t\,(3, -1, -2)$, kot med ravninama približno $61{,}9^\circ$, razdalja $T$ od presečnice $\sqrt{3}$, iskana ravnina $x - 5y + 4z = 0$.« -/
theorem n2_10 : Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 = Premica (5, 1, 0) (3, -1, -2) ∧ |kot (1, 1, 1) (1, -1, 2) * (180 / π) - 61.9| < 0.05 ∧
    Razd (Premica (5, 1, 0) (3, -1, -2)) {(1, 1, 1)} √3 ∧ Premica (5, 1, 0) (3, -1, -2) ⊆ Ravnina (1, -5, 4) 0 ∧ ((1, 1, 1) : V) ∈ Ravnina (1, -5, 4) 0 ∧
    (∀ x y z : ℝ, ((x, y, z) : V) ∈ Ravnina (1, -5, 4) 0 ↔ x - 5 * y + 4 * z = 0) ∧
    ∀ (n : V) (d : ℝ), n ≠ 0 → Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 ⊆ Ravnina n d → (1, 1, 1) ∈ Ravnina n d → Ravnina n d = Ravnina (1, -5, 4) 0 := by
  have e : Ravnina (1, 1, 1) 6 ∩ Ravnina (1, -1, 2) 4 = Premica (5, 1, 0) (3, -1, -2) := by rw [pres n2m n2_3.2.1 n2_3.2.2, n2_2.2]
  refine ⟨e, n2_5.2.2.2.2.2, ?_, e ▸ n2_8.2.2.2.2.1, n2_9.1, fun x y z => ?_, n2_8.2.2.2.2.2⟩
  · have := n2_7.2.2.2.2.1
    rwa [e, n2_7.2.2.2.2.2.1] at this
  · rw [(ravnina 1 (-5) 4 x y z 0).2, one_mul, neg_mul, sub_eq_add_neg]

example := n2_10.2.2.2.2.2.2 (2, -10, 8) 0 (by simp) (fun r h => by have := n2_8.2.2.2.2.1 h; simp only [Ravnina, dot, Set.mem_ofPred_eq] at this ⊢; linarith)
  (by norm_num [Ravnina, dot])

/-! ## Naloga 3 -/

/-- Trditev.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-1
besedilo: »Trditev: premici se sekata natanko tedaj, ko je $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$. Označimo $\vec m = \vec e_1 \times \vec e_2$. Ker $\vec e_1$ in $\vec e_2$ nista vzporedna, je $\vec m \ne \vec 0$.« -/
theorem n3_1 {A B e₁ e₂ m : V} (h : ¬ Vzp e₁ e₂) (hm : m = kri e₁ e₂) : ((∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) ↔ dot (B - A) (kri e₁ e₂) = 0) ∧ m ≠ 0 := ⟨seka h, hm ▸ h⟩

example := n3_1 (A := 0) (B := 0) mm rfl

/-- Skupna točka.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-2
besedilo: »Smer ($\Rightarrow$): če imata premici skupno točko, je $\vec r_A + t\,\vec e_1 = \vec r_B + s\,\vec e_2$ za neka $t$, $s$. Potem je $\overrightarrow{AB} = \vec r_B - \vec r_A = t\,\vec e_1 - s\,\vec e_2$.« -/
theorem n3_2 {A B e₁ e₂ : V} (h : ∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) : ∃ t s : ℝ, A + t • e₁ = B + s • e₂ ∧ B - A = t • e₁ - s • e₂ := by
  obtain ⟨X, ⟨t, a⟩, s, b⟩ := h
  exact ⟨t, s, a.symm.trans b, by rw [sub_eq_sub_iff_add_eq_add, ← b, a, add_comm]⟩

example := n3_2 (A := (1, 0, 0)) (B := (0, 0, 1)) (e₁ := (0, 1, 0)) (e₂ := (1, 1, -1))
  ⟨(1, 1, 0), ⟨1, by norm_num⟩, 1, by norm_num⟩

/-- Pravokotnost na m.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-3
besedilo: »Vektor $\vec m$ je pravokoten na $\vec e_1$ in na $\vec e_2$, zato je $\overrightarrow{AB} \cdot \vec m = t\,(\vec e_1 \cdot \vec m) - s\,(\vec e_2 \cdot \vec m) = 0$.« -/
theorem n3_3 (e₁ e₂ : V) (t s : ℝ) : dot e₁ (kri e₁ e₂) = 0 ∧ dot e₂ (kri e₁ e₂) = 0 ∧
    dot (t • e₁ - s • e₂) (kri e₁ e₂) = t * dot e₁ (kri e₁ e₂) - s * dot e₂ (kri e₁ e₂) ∧ t * dot e₁ (kri e₁ e₂) - s * dot e₂ (kri e₁ e₂) = 0 := by
  obtain ⟨a, b⟩ := prav e₁ e₂
  exact ⟨a, b, by rw [dc, (dl _ _ _ 0).2.1, (dl _ 0 _ _).2.2, (dl _ 0 _ _).2.2, dc _ e₁, dc _ e₂], by rw [a, b]; ring⟩

/-- e₁, e₂ sta baza ravnine, pravokotne na m.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-4
besedilo: »Smer ($\Leftarrow$): naj bo $\overrightarrow{AB} \cdot \vec m = 0$. Vektorji, pravokotni na $\vec m$, tvorijo dvodimenzionalni podprostor. Vektorja $\vec e_1$, $\vec e_2$ ležita v njem in sta linearno neodvisna, torej sta njegova baza.« -/
theorem n3_4 {e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) : (∀ w, dot w (kri e₁ e₂) = 0 ↔ ∃ t s : ℝ, w = t • e₁ + s • e₂) ∧ ∀ t s : ℝ, t • e₁ + s • e₂ = 0 → t = 0 ∧ s = 0 := by
  refine ⟨fun w => ⟨fun k => ?_, ?_⟩, fun t s => neod h⟩
  · obtain ⟨t, s, e⟩ := baza h w
    rw [k, zero_div, zero_smul, add_zero] at e
    exact ⟨t, s, e⟩
  · rintro ⟨t, s, rfl⟩
    rw [dc, (dl _ _ _ _).1, (dl _ 0 _ _).2.2, dc _ e₁, dc _ e₂, (prav _ _).1, (prav _ _).2]; ring

example := (n3_4 mm).2 0 0 (by simp)

/-- Skupna točka iz razvoja po bazi.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-5
besedilo: »Zato obstajata $t$, $s$ z $\overrightarrow{AB} = t\,\vec e_1 - s\,\vec e_2$, kar pomeni $\vec r_A + t\,\vec e_1 = \vec r_B + s\,\vec e_2$. To je skupna točka premic.« -/
theorem n3_5 {A B e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) (k : dot (B - A) (kri e₁ e₂) = 0) : ∃ t s : ℝ, B - A = t • e₁ - s • e₂ ∧ A + t • e₁ = B + s • e₂ := by
  obtain ⟨t, s, a, b⟩ := n3_2 ((seka h).2 k)
  exact ⟨t, s, b, a⟩

example := n3_5 (A := 0) (B := 0) mm (by simp [dot])

/-- Ravnini skozi premici z isto normalo.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-6
besedilo: »Razdalja: ravnina skozi $A$ z normalo $\vec m$ vsebuje prvo premico, ravnina skozi $B$ z isto normalo vsebuje drugo. Ravnini sta vzporedni.« -/
theorem n3_6 (A B e₁ e₂ : V) : Premica A e₁ ⊆ Ravnina (kri e₁ e₂) (dot (kri e₁ e₂) A) ∧ Premica B e₂ ⊆ Ravnina (kri e₁ e₂) (dot (kri e₁ e₂) B) ∧ Vzp (kri e₁ e₂) (kri e₁ e₂) :=
  ⟨lezi (by rw [dc, (prav _ _).1]) rfl, lezi (by rw [dc, (prav _ _).2]) rfl, by simp only [Vzp, kri]; refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.fst_zero, Prod.snd_zero] <;> ring⟩

/-- Projekcija povezave na m.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-7
besedilo: »Za poljubni točki $P$ na prvi in $Q$ na drugi premici je $\overrightarrow{PQ} = \overrightarrow{AB} + s\,\vec e_2 - t\,\vec e_1$, zato $\overrightarrow{PQ} \cdot \vec m = \overrightarrow{AB} \cdot \vec m$. Projekcija $\overrightarrow{PQ}$ na $\vec m$ ima torej vedno dolžino $\dfrac{|\overrightarrow{AB} \cdot \vec m|}{|\vec m|}$ in $|\overrightarrow{PQ}|$ ni nikoli manjša od nje.« -/
theorem n3_7 {e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) (A B : V) (t s : ℝ) : (B + s • e₂) - (A + t • e₁) = (B - A) + s • e₂ - t • e₁ ∧
    dot ((B + s • e₂) - (A + t • e₁)) (kri e₁ e₂) = dot (B - A) (kri e₁ e₂) ∧ |dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂) ≤ dol ((B + s • e₂) - (A + t • e₁)) := by
  have k : dot ((B + s • e₂) - (A + t • e₁)) (kri e₁ e₂) = dot (B - A) (kri e₁ e₂) := by
    rw [dc _ (kri e₁ e₂), dc _ (kri e₁ e₂), (dl _ _ _ 0).2.1, (dl _ _ _ 0).2.1, (dl _ _ _ _).1, (dl _ _ _ _).1, dc _ e₁, dc _ e₂, (prav _ _).1, (prav _ _).2]; ring
  exact ⟨by abel, k, (proj h _).2 _ k⟩

example := n3_7 mm 0 0 0 0

/-- Enakost velja natanko tedaj, ko je PQ vzporeden z m; taka P, Q obstajata.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-8
besedilo: »Enakost velja, ko je $\overrightarrow{PQ}$ vzporeden z $\vec m$. Taka $P$, $Q$ obstajata: $\vec e_1$, $\vec e_2$, $\vec m$ so baza prostora, zato lahko zapišemo $\overrightarrow{AB} = t\,\vec e_1 - s\,\vec e_2 + \lambda\,\vec m$ in pri teh $t$, $s$ je $\overrightarrow{PQ} = \lambda\,\vec m$.« -/
theorem n3_8 {e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) (A B : V) :
    (∀ t s : ℝ, dol ((B + s • e₂) - (A + t • e₁)) = |dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂) ↔ Vzp ((B + s • e₂) - (A + t • e₁)) (kri e₁ e₂)) ∧
    ∃ t s l : ℝ, B - A = t • e₁ - s • e₂ + l • kri e₁ e₂ ∧ (B + s • e₂) - (A + t • e₁) = l • kri e₁ e₂ ∧
    dol ((B + s • e₂) - (A + t • e₁)) = |dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂) := by
  refine ⟨fun t s => by rw [← (n3_7 h A B t s).2.1]; exact enakost h _, ?_⟩
  obtain ⟨t, s, e⟩ := baza h (B - A)
  have k : (B + (-s) • e₂) - (A + t • e₁) = (dot (B - A) (kri e₁ e₂) / dot (kri e₁ e₂) (kri e₁ e₂)) • kri e₁ e₂ := by
    rw [neg_smul, show B + -(s • e₂) - (A + t • e₁) = (B - A) - (t • e₁ + s • e₂) by abel]
    nth_rw 1 [e]; abel
  exact ⟨t, -s, _, by rw [neg_smul, sub_neg_eq_add]; exact e, k, by rw [k, (proj h _).1]⟩

example := n3_8 mm 0 (0, 0, 1)

/-- Odgovor.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#n3-9
besedilo: »Odgovor: $\delta = \dfrac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}$« -/
theorem n3_9 {e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) (A B : V) : Razd (Premica A e₁) (Premica B e₂) (|dot (B - A) (kri e₁ e₂)| / dol (kri e₁ e₂)) := rpp h A B

example := n3_9 mm 0 0

/-! ## Drugače -/

/-- Rob med stenama je os z.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#rob
besedilo: »Rob med stenama je presek ravnin $x = 0$ in $y = 0$: os $z$, smer $(1, 0, 0) \times (0, 1, 0) = (0, 0, 1)$.« -/
theorem rob : Ravnina (1, 0, 0) 0 ∩ Ravnina (0, 1, 0) 0 = Premica 0 (0, 0, 1) ∧ kri (1, 0, 0) (0, 1, 0) = (0, 0, 1) := by
  have k : kri (1, 0, 0) (0, 1, 0) = (0, 0, 1) := by norm_num [kri]
  refine ⟨?_, k⟩
  rw [pres (T := 0) (by rw [k]; exact fun h => one_ne_zero (congrArg (fun v : V => v.2.2) h)) (by simp [Ravnina, dot]) (by simp [Ravnina, dot]), k]

/-- Os y in navpični rob skozi (a, b, 0), a ≠ 0.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#rob-mimobezna
besedilo: »Rob tal ob steni $x = 0$ (os $y$) in navpični rob v nasprotnem kotu sobe sta mimobežna: nista vzporedna in se nikoli ne srečata.« -/
theorem rob_mimobezna {a : ℝ} (ha : a ≠ 0) (b : ℝ) : ¬ Vzp (0, 1, 0) (0, 0, 1) ∧ Premica 0 (0, 1, 0) ∩ Premica (a, b, 0) (0, 0, 1) = ∅ := by
  have k : kri (0, 1, 0) (0, 0, 1) = (1, 0, 0) := by norm_num [kri]
  have n : kri (0, 1, 0) (0, 0, 1) ≠ 0 := by rw [k]; exact e0
  refine ⟨n, (mimobezni n fun h => ha ?_).1⟩
  have := (seka n).1 h
  rw [k] at this
  simpa [dot] using this

example := rob_mimobezna one_ne_zero 1

/-- Luč.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#luc
besedilo: »Luč na stropu na višini $3$ je od tal oddaljena $3$: vstaviš v $z = 0$ in deliš z $|\vec n| = 1$.« -/
theorem luc (x y : ℝ) : Razd (Ravnina (0, 0, 1) 0) {(x, y, 3)} 3 ∧ dol (0, 0, 1) = 1 := by
  have k : dol (0, 0, 1) = 1 := dol_eq zero_le_one (by norm_num)
  have := rtr (n := (0, 0, 1)) (fun h => one_ne_zero (congrArg (fun v : V => v.2.2) h)) (x, y, 3) 0
  rw [k, show |dot (0, 0, 1) (x, y, 3) - 0| / 1 = 3 by simp [dot]] at this
  exact ⟨this, k⟩

/-- Kot 60°.
pomozno -/
theorem k60 : dot (1, 1, 0) (0, 1, 1) = 1 ∧ dol (1, 1, 0) = √2 ∧ dol (0, 1, 1) = √2 ∧ cos (kot (1, 1, 0) (0, 1, 1)) = 1 / (√2 * √2) ∧ 1 / (√2 * √2) = (1 : ℝ) / 2 ∧
    kot (1, 1, 0) (0, 1, 1) = π / 3 := by
  have a : dot (1, 1, 0) (0, 1, 1) = 1 := by norm_num [dot]
  have b : dol (1, 1, 0) = √2 := by rw [dol]; norm_num
  have c : dol (0, 1, 1) = √2 := by rw [dol]; norm_num
  have q : |dot (1, 1, 0) (0, 1, 1)| / (dol (1, 1, 0) * dol (0, 1, 1)) = 1 / (√2 * √2) := by rw [a, b, c]; norm_num
  have e : 1 / (√2 * √2) = (1 : ℝ) / 2 := by rw [mul_self_sqrt (by norm_num)]
  refine ⟨a, b, c, by rw [(kk _ _).1, q], e, ?_⟩
  rw [kot, q, e, ← cos_pi_div_three, arccos_cos (by positivity) (by linarith [pi_pos])]

/-- Kot med ravninama x + y = 1 in y + z = 2.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#kot-60
besedilo: »Primer: kot med ravninama $x + y = 1$ in $y + z = 2$. Normali $(1, 1, 0)$ in $(0, 1, 1)$, skalarni produkt $1$, dolžini $\sqrt{2}$. $\cos\varphi = \frac{1}{2}$, zato $\varphi = 60^\circ$.« -/
theorem kot_60 : dot (1, 1, 0) (0, 1, 1) = 1 ∧ dol (1, 1, 0) = √2 ∧ dol (0, 1, 1) = √2 ∧ cos (kot (1, 1, 0) (0, 1, 1)) = 1 / 2 ∧ kot (1, 1, 0) (0, 1, 1) = 60 * (π / 180) :=
  ⟨k60.1, k60.2.1, k60.2.2.1, k60.2.2.2.1.trans k60.2.2.2.2.1, by rw [k60.2.2.2.2.2]; ring⟩

/-- Premica in ravnina kot premaknjena podprostora (brez razsežnosti).
pomozno -/
theorem podprostor_z (A e : V) : Premica A e = (fun v => A + v) '' (Submodule.span ℝ {e} : Set V) ∧ (∀ X ∈ Premica A e, ∀ l : ℝ, l ≠ 0 → Premica A e = Premica X (l • e)) ∧
    ∀ u v : V, ¬ Vzp u v → Ravnina (kri u v) (dot (kri u v) A) = (fun w => A + w) '' (Submodule.span ℝ {u, v} : Set V) := by
  refine ⟨?_, fun X hX l hl => pr hX hl, fun u v h => ?_⟩
  · ext r
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨t • e, Submodule.mem_span_singleton.2 ⟨t, rfl⟩, rfl⟩
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hw
      exact ⟨t, rfl⟩
  · ext r
    rw [par h]
    constructor
    · rintro ⟨s, t, rfl⟩
      exact ⟨s • u + t • v, Submodule.mem_span_pair.2 ⟨s, t, rfl⟩, (add_assoc _ _ _).symm⟩
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨s, t, rfl⟩ := Submodule.mem_span_pair.1 hw
      exact ⟨s, t, (add_assoc _ _ _).symm⟩

/-- Premica in ravnina kot premaknjena podprostora; neenoličnost zapisa.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#podprostor
besedilo: »Premica je množica $\{\vec r_A + t\,\vec e ;\ t \in \mathbb{R}\}$, torej premaknjen enodimenzionalni podprostor $\mathrm{Lin}\{\vec e\}$. Ravnina je premaknjen dvodimenzionalni podprostor $\mathrm{Lin}\{\vec u, \vec v\}$. Zapis ni enoličen: točko lahko izberemo poljubno, smerni vektor pa lahko pomnožimo s poljubnim $\lambda \ne 0$.« -/
theorem podprostor (A e : V) : (Premica A e = (fun v => A + v) '' (Submodule.span ℝ {e} : Set V) ∧
      (e ≠ 0 → Module.finrank ℝ (Submodule.span ℝ {e}) = 1)) ∧
    (∀ X ∈ Premica A e, ∀ l : ℝ, l ≠ 0 → Premica A e = Premica X (l • e)) ∧
    ∀ u v : V, ¬ Vzp u v → Ravnina (kri u v) (dot (kri u v) A) = (fun w => A + w) '' (Submodule.span ℝ {u, v} : Set V) ∧
      Module.finrank ℝ (Submodule.span ℝ {u, v}) = 2 := by
  refine ⟨⟨(podprostor_z A e).1, fun h => finrank_span_singleton h⟩, (podprostor_z A e).2.1, fun u v h => ⟨(podprostor_z A e).2.2 u v h, ?_⟩⟩
  have li : LinearIndependent ℝ ![u, v] := LinearIndependent.pair_iff.2 fun s t e => neod h e
  have r : Set.range ![u, v] = {u, v} := by simp [Matrix.range_cons, Set.pair_comm]
  have k := finrank_span_eq_card li
  rw [r] at k
  simpa using k

example := (podprostor 0 (1, 0, 0)).1.2 (by simp)
example := (podprostor 0 (1, 0, 0)).2.1 0 ⟨0, by simp⟩ 2 two_ne_zero
example := (podprostor 0 0).2.2 _ _ mm

/-- Razdalja prek projekcije na normalo.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#izpeljava
besedilo: »**Izpeljava razdalje točka–ravnina.** Naj bo $A$ v ravnini. Razdalja je dolžina pravokotne projekcije $\overrightarrow{AT}$ na normalo: $\delta = \frac{|\overrightarrow{AT} \cdot \vec n|}{|\vec n|}$. Ker je $\vec n \cdot \vec r_A = d$, je $\overrightarrow{AT} \cdot \vec n = ax_1 + by_1 + cz_1 - d$.« -/
theorem izpeljava {a b c : ℝ} (h : ((a, b, c) : V) ≠ 0) {A : V} {d : ℝ} (hA : A ∈ Ravnina (a, b, c) d) (x₁ y₁ z₁ : ℝ) :
    Razd (Ravnina (a, b, c) d) {(x₁, y₁, z₁)} (|dot ((x₁, y₁, z₁) - A) (a, b, c)| / dol (a, b, c)) ∧ dot (a, b, c) A = d ∧ dot ((x₁, y₁, z₁) - A) (a, b, c) = a * x₁ + b * y₁ + c * z₁ - d := by
  have hA : dot (a, b, c) A = d := hA
  have k : dot ((x₁, y₁, z₁) - A) (a, b, c) = a * x₁ + b * y₁ + c * z₁ - d := by rw [dc, (dl _ _ _ 0).2.1, hA]; rfl
  exact ⟨by rw [k]; exact rtr h (x₁, y₁, z₁) d, hA, k⟩

example := izpeljava e0 (A := 0) (d := 0) (by simp [Ravnina, dot]) 1 2 3

/-- Hessova normalna oblika; točki sta na isti strani, kadar imata vrednosti isti predznak: tedaj daljica med njima ne seka ravnine.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#hesse
besedilo: »**Hessova normalna oblika.** Če enačbo delimo z $|\vec n|$, dobimo $\vec n_0 \cdot \vec r = p$ z enotsko normalo $\vec n_0$. Pri $p \ge 0$ je $p$ razdalja ravnine od izhodišča, vrednost $\vec n_0 \cdot \vec r_T - p$ pa predznačena razdalja: predznak pove, na kateri strani ravnine leži $T$.« -/
theorem hesse {n : V} (h : n ≠ 0) (d : ℝ) : dol ((1 / dol n) • n) = 1 ∧ Ravnina n d = Ravnina ((1 / dol n) • n) (d / dol n) ∧ (0 ≤ d / dol n → Razd (Ravnina n d) {0} (d / dol n)) ∧
    (∀ T, Razd (Ravnina n d) {T} |dot ((1 / dol n) • n) T - d / dol n|) ∧
    ∀ S T : V, 0 < (dot ((1 / dol n) • n) S - d / dol n) * (dot ((1 / dol n) • n) T - d / dol n) ↔ S ∉ Ravnina n d ∧ T ∉ Ravnina n d ∧ ∀ t : ℝ, 0 ≤ t → t ≤ 1 → S + t • (T - S) ∉ Ravnina n d := by
  have q := (dd h).2
  have f : ∀ T, dot ((1 / dol n) • n) T = dot n T / dol n := fun T => by rw [dc, (dl _ 0 _ _).2.2, dc, one_div_mul_eq_div]
  have g : ∀ T, |dot ((1 / dol n) • n) T - d / dol n| = |dot n T - d| / dol n := fun T => by rw [f, ← sub_div, abs_div, abs_of_pos q]
  refine ⟨?_, ?_, fun p => ?_, fun T => by rw [g]; exact rtr h T d, fun S T => ?_⟩
  · refine dol_eq zero_le_one ?_
    have e := (dol2 n).1
    simp only [dot] at e
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    field_simp
    linarith
  · ext T
    change dot n T = d ↔ dot _ T = _
    rw [f, div_left_inj₀ q.ne']
  · have := rtr h 0 d
    rwa [show |dot n 0 - d| / dol n = d / dol n by rw [show dot n 0 = 0 by simp [dot], zero_sub, abs_neg, ← abs_of_pos q, ← abs_div, abs_of_pos q, abs_of_nonneg p]] at this
  · rw [f, f, ← sub_div, ← sub_div, div_mul_div_comm, div_pos_iff_of_pos_right (mul_pos q q)]
    have r : ∀ X, X ∈ Ravnina n d ↔ dot n X = d := fun _ => Iff.rfl
    simp only [r, (dl n _ _ _).1, (dl n T S 0).2.1]
    constructor
    · intro k
      refine ⟨fun e => by rw [e] at k; simp at k, fun e => by rw [e] at k; simp at k, fun t t0 t1 e => ?_⟩
      nlinarith [mul_nonneg t0 (sub_nonneg.2 t1), sq_nonneg (dot n S - d), sq_nonneg (dot n T - d), mul_nonneg t0 k.le, mul_nonneg (sub_nonneg.2 t1) k.le,
        mul_nonneg t0 (sq_nonneg (dot n T - d)), mul_nonneg (sub_nonneg.2 t1) (sq_nonneg (dot n S - d)), congrArg (fun x => x * (dot n S - d)) e, congrArg (fun x => x * (dot n T - d)) e]
    · rintro ⟨a, b, c⟩
      by_contra k
      push Not at k
      have a' := sub_ne_zero.2 a
      have b' := sub_ne_zero.2 b
      have z : (dot n S - d) - (dot n T - d) ≠ 0 := fun e => by
        have : dot n S - d = dot n T - d := by linarith
        rw [this] at k; exact absurd (mul_self_pos.2 b') (not_lt.2 k)
      refine c ((dot n S - d) / ((dot n S - d) - (dot n T - d))) ?_ ?_ (by field_simp; ring)
      · rcases lt_or_gt_of_ne a' with x | x
        · exact div_nonneg_of_nonpos x.le (by nlinarith)
        · exact div_nonneg x.le (by nlinarith)
      · rcases lt_or_gt_of_ne z with x | x
        · rw [div_le_one_of_neg x]; nlinarith
        · rw [div_le_one x]; nlinarith

example := (hesse e0 1).2.2.1 (by rw [show dol (1, 0, 0) = 1 from dol_eq zero_le_one (by norm_num)]; norm_num)

/-- Mešani produkt je determinanta.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#determinanta
besedilo: »Pogoj $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$ je mešani produkt, ki je enak determinanti matrike iz treh vektorjev.« -/
theorem determinanta (w e₁ e₂ : V) : dot w (kri e₁ e₂) = !![w.1, w.2.1, w.2.2; e₁.1, e₁.2.1, e₁.2.2; e₂.1, e₂.2.1, e₂.2.2].det := by
  rw [Matrix.det_fin_three]; simp [dot, kri]; ring

/-! ## Preveri se -/

/-- Normala je pravokotna na vse smeri v ravnini.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k1a
besedilo: »Vektor $(a, b, c)$ ne leži v ravnini, ampak je nanjo pravokoten. Smerna vektorja ravnine sta pravokotna nanj.« -/
theorem k1a {n A B : V} {d : ℝ} (hA : A ∈ Ravnina n d) (hB : B ∈ Ravnina n d) : dot n (B - A) = 0 := by
  have hA : dot n A = d := hA
  have hB : dot n B = d := hB
  rw [(dl _ _ _ 0).2.1, hA, hB, sub_self]

example := k1a (n := (1, 0, 0)) (A := 0) (B := (0, 1, 0)) (d := 0) (by simp [Ravnina, dot]) (by simp [Ravnina, dot])

/-- Točka (a, b, c) ustreza enačbi natanko, ko je a² + b² + c² = d; zgled, ko ne.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k1b
besedilo: »Točka $(a, b, c)$ v splošnem ne ustreza enačbi.« -/
theorem k1b (a b c d : ℝ) : (((a, b, c) : V) ∈ Ravnina (a, b, c) d ↔ a ^ 2 + b ^ 2 + c ^ 2 = d) ∧ ((1, 0, 0) : V) ∉ Ravnina (1, 0, 0) 5 := by
  constructor
  · change dot _ _ = _ ↔ _
    rw [show dot (a, b, c) (a, b, c) = a ^ 2 + b ^ 2 + c ^ 2 by simp only [dot]; ring]
  · norm_num [Ravnina, dot]

/-- Koeficienti so komponente normale.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k1
besedilo: »Iz $\vec n \cdot (\vec r - \vec r_A) = 0$ sledi, da so koeficienti pri $x$, $y$, $z$ komponente normale.« -/
theorem k1 (a b c x y z : ℝ) (A : V) : dot (a, b, c) ((x, y, z) - A) = 0 ↔ a * x + b * y + c * z = dot (a, b, c) A := (ravnina a b c x y z A).1

/-- V ravnini nevzporednost zadošča, v prostoru ne.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k2a
besedilo: »To velja v ravnini. V prostoru sta lahko mimobežni, zato preveriš še skupno točko.« -/
theorem k2a : (∀ a b c d p q r s : ℝ, a * d - b * c ≠ 0 → ∃ t u : ℝ, p + t * a = r + u * c ∧ q + t * b = s + u * d) ∧
    ¬ Vzp (1, 1, 0) (0, 1, 1) ∧ ¬ ∃ X, X ∈ Premica (0, 0, 0) (1, 1, 0) ∧ X ∈ Premica (1, 0, 2) (0, 1, 1) := by
  refine ⟨fun a b c d p q r s h => ⟨((r - p) * d - (s - q) * c) / (a * d - b * c), ((r - p) * b - (s - q) * a) / (a * d - b * c), ?_, ?_⟩, mm, kabla⟩ <;>
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← sub_eq_zero, add_div' _ _ _ h, add_div' _ _ _ h, ← sub_div, div_eq_zero_iff] <;> left <;> ring

example := k2a.1 1 0 0 1 0 0 0 0 (by norm_num)

/-- Nevzporedni ne pomeni pravokotni.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k2b
besedilo: »Nevzporedni ne pomeni pravokotni. Pravokotnost zahteva $\vec e_1 \cdot \vec e_2 = 0$.« -/
theorem k2b : (¬ Vzp (1, 1, 0) (0, 1, 1) ∧ dot (1, 1, 0) (0, 1, 1) ≠ 0) ∧ ∀ u v : V, u ≠ 0 → v ≠ 0 → (kot u v = π / 2 ↔ dot u v = 0) := by
  refine ⟨⟨mm, by rw [k60.1]; exact one_ne_zero⟩, fun u v hu hv => ?_⟩
  rw [kot, arccos_eq_pi_div_two, div_eq_zero_iff, abs_eq_zero, or_iff_left (mul_pos (dd hu).2 (dd hv).2).ne']

example := k2b.2 _ _ m0.1 m0.2

/-- Sekata se ali sta mimobežni.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k2
besedilo: »Nevzporedni premici se sekata natanko tedaj, ko je $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$; sicer sta mimobežni.« -/
theorem k2 {A B e₁ e₂ : V} (h : ¬ Vzp e₁ e₂) : ((∃ X, X ∈ Premica A e₁ ∧ X ∈ Premica B e₂) ↔ dot (B - A) (kri e₁ e₂) = 0) ∧
    (dot (B - A) (kri e₁ e₂) ≠ 0 → Premica A e₁ ∩ Premica B e₂ = ∅ ∧ ¬ ∃ n d, n ≠ 0 ∧ Premica A e₁ ⊆ Ravnina n d ∧ Premica B e₂ ⊆ Ravnina n d) :=
  ⟨seka h, fun k => mimobezni h fun x => k ((seka h).1 x)⟩

example := (k2 (A := (0, 0, 0)) (B := (1, 0, 2)) mm).2 (by norm_num [dot, kri])

/-- Pravokotnost na normalo.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k3a
besedilo: »$\vec e \perp \vec n$ pomeni, da je premica pravokotna na normalo, torej poteka vzdolž ravnine. Pravokotna na ravnino bi bila, če $\vec e \parallel \vec n$.« -/
theorem k3a {n e : V} (hn : n ≠ 0) (he : e ≠ 0) (A : V) : (dot e n = 0 → Premica A e ⊆ Ravnina n (dot n A)) ∧ (kotr e n = π / 2 ↔ Vzp e n) := by
  refine ⟨fun h => lezi (by rw [dc, h]) rfl, ?_⟩
  obtain ⟨p, q⟩ := dd hn
  obtain ⟨p', q'⟩ := dd he
  have z : kri e n = 0 ↔ dot (kri e n) (kri e n) = 0 := ⟨fun h => by rw [h]; simp [dot], fun h => by_contra fun k => (dd k).1.ne' h⟩
  rw [kotr, sub_eq_self, kot, arccos_eq_zero, one_le_div (mul_pos q' q), Vzp, z, lag, ← (dol2 e).1, ← (dol2 n).1, ← mul_pow, sub_eq_zero, sq_eq_sq_iff_abs_eq_abs, abs_of_pos (mul_pos q' q)]
  exact ⟨fun h => le_antisymm h (cs e n).1, fun h => h.le⟩

example := (k3a e0 m0.2 0).1 (by norm_num [dot])

/-- Koeficient pri t izgine.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k3b
besedilo: »Pri vstavljanju v enačbo ravnine koeficient pri $t$ izgine, zato enolične rešitve za $t$ ni.« -/
theorem k3b {A e n : V} (h : dot e n = 0) (d : ℝ) : (∀ t : ℝ, dot n (A + t • e) = dot n A) ∧ ¬ ∃! t : ℝ, dot n (A + t • e) = d := by
  have k : ∀ t : ℝ, dot n (A + t • e) = dot n A := fun t => by rw [(dl _ _ _ _).1, dc n e, h]; ring
  refine ⟨k, fun ⟨t, a, b⟩ => ?_⟩
  have := b (t + 1) (by change dot n _ = d; rw [k, ← k t]; exact a)
  linarith

example := k3b (A := 0) (e := (0, 1, 0)) (n := (1, 0, 0)) (by simp [dot]) 0

/-- Premica teče vzdolž ravnine.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k3
besedilo: »Ker je $\vec e$ pravokoten na normalo, premica teče vzdolž ravnine. Leži v njej, če točka $A$ ustreza enačbi ravnine.« -/
theorem k3' {A e n : V} (h : dot e n = 0) (d : ℝ) : (A ∈ Ravnina n d → Premica A e ⊆ Ravnina n d) ∧ (A ∉ Ravnina n d → Premica A e ∩ Ravnina n d = ∅) :=
  ⟨(premica_ravnina n A e d).2.1 h, (premica_ravnina n A e d).2.2 h⟩

example := (k3' (A := 0) (e := (0, 1, 0)) (n := (1, 0, 0)) (by simp [dot]) 0).1 (by simp [Ravnina, dot])
example := (k3' (A := 0) (e := (0, 1, 0)) (n := (1, 0, 0)) (by simp [dot]) 1).2 (by simp [Ravnina, dot])

/-- pomozno -/
theorem n5 : ((2, 1, -2) : V) ≠ 0 ∧ dol (2, 1, -2) = 3 := ⟨fun h => two_ne_zero (congrArg (fun v : V => v.1) h), dol_eq (by norm_num) (by norm_num)⟩

/-- Vrednost brez absolutne vrednosti.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k4a
besedilo: »To je vrednost $2 + 2 - 6 - 1$. Razdalja ni negativna in ni deljena z dolžino normale.« -/
theorem k4a : dot (2, 1, -2) (1, 2, 3) - 1 = 2 + 2 - 6 - 1 ∧ (2 : ℝ) + 2 - 6 - 1 < 0 ∧ ∀ (S T : Set V) (δ : ℝ), Razd S T δ → 0 ≤ δ := by
  refine ⟨by norm_num [dot], by norm_num, fun S T δ h => ?_⟩
  obtain ⟨P, -, Q, -, r⟩ := h.1
  rw [r]; exact (dol2 _).2

example := k4a.2.2 _ _ _ (rtr e0 0 0)

/-- Deljenje s 3.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k4b
besedilo: »Absolutno vrednost si upošteval, deljenje z $|\vec n| = 3$ pa ne.« -/
theorem k4b : |dot (2, 1, -2) (1, 2, 3) - 1| = 3 ∧ dol (2, 1, -2) = 3 ∧ |dot (2, 1, -2) (1, 2, 3) - 1| / dol (2, 1, -2) ≠ 3 := by
  have a : |dot (2, 1, -2) (1, 2, 3) - 1| = 3 := by rw [k4a.1]; norm_num
  exact ⟨a, n5.2, by rw [a, n5.2]; norm_num⟩

/-- Dolžina, ne njen kvadrat.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k4c
besedilo: »Deliti moraš z $|\vec n| = \sqrt{4 + 1 + 4} = 3$, ne z njenim kvadratom $|\vec n|^2 = 9$.« -/
theorem k4c : dol (2, 1, -2) = √(4 + 1 + 4) ∧ dol (2, 1, -2) = 3 ∧ dol (2, 1, -2) ^ 2 = 9 := ⟨by rw [dol]; norm_num, n5.2, by rw [n5.2]; norm_num⟩

/-- Razdalja.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k4
besedilo: »$\delta = \dfrac{|2 + 2 - 6 - 1|}{\sqrt{4 + 1 + 4}} = \dfrac{3}{3} = 1$.« -/
theorem k4 : Razd (Ravnina (2, 1, -2) 1) {(1, 2, 3)} (|2 + 2 - 6 - 1| / √(4 + 1 + 4)) ∧ |(2 : ℝ) + 2 - 6 - 1| / √(4 + 1 + 4) = 3 / 3 ∧ (3 : ℝ) / 3 = 1 := by
  have := rtr n5.1 (1, 2, 3) 1
  rw [k4a.1, k4c.1] at this
  refine ⟨this, ?_, by norm_num⟩
  rw [← k4c.1, n5.2]; norm_num

/-- Deljenje s produktom dolžin.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k5a
besedilo: »Skalarni produkt normal je $1$, a ga moraš deliti s produktom dolžin $\sqrt{2} \cdot \sqrt{2} = 2$. Tako dobiš $\cos\varphi = \frac{1}{2}$, ne $1$.« -/
theorem k5a : dot (1, 1, 0) (0, 1, 1) = 1 ∧ √2 * √2 = (2 : ℝ) ∧ cos (kot (1, 1, 0) (0, 1, 1)) = 1 / 2 ∧ (1 : ℝ) / 2 ≠ 1 :=
  ⟨k60.1, mul_self_sqrt (by norm_num), k60.2.2.2.1.trans k60.2.2.2.2.1, by norm_num⟩

/-- Kot 60°.
trditev: UNI-UMFNM-NVEKMAT/premice-in-ravnine-v-prostoru#k5
besedilo: »Normali $(1, 1, 0)$ in $(0, 1, 1)$: $\cos\varphi = \dfrac{1}{\sqrt{2}\,\sqrt{2}} = \dfrac{1}{2}$, torej $\varphi = 60^\circ$.« -/
theorem k5 : cos (kot (1, 1, 0) (0, 1, 1)) = 1 / (√2 * √2) ∧ 1 / (√2 * √2) = (1 : ℝ) / 2 ∧ kot (1, 1, 0) (0, 1, 1) = 60 * (π / 180) := ⟨k60.2.2.2.1, k60.2.2.2.2.1, kot_60.2.2.2.2⟩

end Evklid.Lekcije.UNI_UMFNM_NVEKMAT.PremiceInRavnineVProstoru
