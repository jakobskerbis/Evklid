/-
vir: content/lessons/MAT-SS-3/premice-in-ravnine-v-prostoru.md
sha256: 42e902af8371ebd88ccf1abccf356a5375b9a3abfdcb73834274d570f91619c4
Model: prostor je `EuclideanSpace ℝ (Fin 3)`, točka `T x y z`; kvader/kocka ima oglišča A(0,0,0), B(a,0,0), C(a,b,0),
D(0,b,0), E(0,0,c), F(a,0,c), G(a,b,c), H(0,b,c) (kocka: a = b = c). Premica PQ je {P + t(Q − P)}, ravnina
{X | ⟪n, X⟫ = k} z n ≠ 0. »Mimobežni«: ni skupne točke in nobena ravnina ne vsebuje obeh; »vzporedni« (različni): ni
skupne točke, a obe ležita v neki ravnini; »sekajoči«: natanko ena skupna točka. Premica je pravokotna na ravnino, če je
njen smerni vektor pravokoten na razliko poljubnih dveh točk ravnine. Pravokotna projekcija točke je nožišče: točka
ravnine, katere zveznica s točko je pravokotna na vsak vektor ravnine. Razdalja od ravnine in premice je
`Metric.infDist`. Kot med premico in ravnino je kot med premico in njeno projekcijo: ∠ (nožišče, presečišče, krajišče)
oziroma kot med vektorjema daljice in projekcije. Zaokrožene vrednosti so |x − vrednost| < pol enote zadnjega mesta
(kot v stopinjah: · 180/π). Enote (cm, mm, dm) so izpuščene. Vrh pravilne piramide (naloga 1) je po definiciji nad
središčem osnovne ploskve.
Ni v Leanu: risbe in simulacija; uvodni prizori in analogije (igla, stojalo, soba) razen v = l sin φ in tega, da je kot s
projekcijo najmanjši; splošna razvrstitev leg premice in ravnine ter dveh ravnin (dokazani so primeri na kocki);
projekcija premice kot premica skozi projekciji dveh točk; krogla pri obsevanju (sfera je definicija, valjasta ploskev
je dokazana okoli AE); vprašanja, podatki, navodila (»izrazi c«, vrstni red korakov v kvizu 3) in točkovanje.
Lean: kot z ničelnim vektorjem je π/2, kar se ujema z dogovorom, da premica, pravokotna na ravnino, z njo oklepa 90° (projekcija je točka).
√ negativnega je 0 in x/0 = 0; trditve s √ in deljenjem imajo zato pozitivne podatke.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.PremiceInRavnineVProstoru

open Real EuclideanGeometry InnerProductGeometry

/-! ## Numerično orodje: meje za sin in cos na [0, 1] -/
open Complex Finset in
/-- Taylorjev polinom za cos in sin do x⁸ z ostankom (iz `Complex.exp_bound`, n = 9).
pomozno -/
theorem sc_bound (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)| ≤ |x|^9 * (10 / (362880 * 9)) ∧
    |Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)| ≤ |x|^9 * (10 / (362880 * 9)) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * I) (n := 9) (by simpa using hx) (by norm_num)
  have hI3 : I ^ 3 = -I := by rw [pow_succ, I_sq]; ring
  have hfac : ((Nat.succ 9 : ℕ) : ℝ) * ((Nat.factorial 9 : ℕ) * (9:ℕ) : ℝ)⁻¹ = 10 / (362880 * 9) := by
    norm_num [Nat.factorial]
  have hz : cexp ((x:ℂ) * I) - ∑ m ∈ range 9, ((x:ℂ) * I) ^ m / (m.factorial : ℂ) =
      (((Real.cos x - (1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320)) : ℝ) : ℂ) +
      (((Real.sin x - (x - x^3/6 + x^5/120 - x^7/5040)) : ℝ) : ℂ) * I := by
    rw [exp_mul_I]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, mul_pow]
    push_cast; ring_nf; simp only [I_sq, hI3]; ring_nf
  rw [show ‖(x:ℂ) * I‖ = |x| by simp, hfac, hz] at hb
  have h1 := (Complex.abs_re_le_norm _).trans hb; have h2 := (Complex.abs_im_le_norm _).trans hb
  simp only [add_re, add_im, ofReal_re, mul_re, mul_im, I_re, I_im, ofReal_im, mul_zero, mul_one, sub_zero, zero_add,
    add_zero] at h1 h2
  exact ⟨h1, h2⟩

/-- Spodnja meja za sin. -/
@[expose] noncomputable def sSp (x : ℝ) : ℝ := x - x^3/6 + x^5/120 - x^7/5040 - x^9/326592
/-- Zgornja meja za sin. -/
@[expose] noncomputable def sZg (x : ℝ) : ℝ := x - x^3/6 + x^5/120 - x^7/5040 + x^9/326592
/-- Spodnja meja za cos. -/
@[expose] noncomputable def cSp (x : ℝ) : ℝ := 1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320 - x^9/326592
/-- Zgornja meja za cos. -/
@[expose] noncomputable def cZg (x : ℝ) : ℝ := 1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320 + x^9/326592
/-- Meje sSp ≤ sin ≤ sZg, cSp ≤ cos ≤ cZg na [0, 1].
pomozno -/
theorem meje (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    sSp x ≤ sin x ∧ sin x ≤ sZg x ∧ cSp x ≤ cos x ∧ cos x ≤ cZg x := by
  have hx : |x| = x := abs_of_nonneg h0; obtain ⟨hc, hs⟩ := sc_bound x (by rw [hx]; exact h1)
  rw [hx, abs_le] at hc hs; unfold sSp sZg cSp cZg; refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [hc.1, hc.2, hs.1, hs.2]
/-- Kot v stopinjah iz arcsin: če je y₁ ≤ y ≤ y₂ in sZg a ≤ y₁, y₂ < sSp b za točki a, b tik ob
(D ∓ e)·π/180, je |arcsin y · 180/π − D| < e.
pomozno -/
theorem arcsin_stopinje {y D e y₁ y₂ : ℝ} (a b : ℝ) (hDe : 0 < D - e)
    (ha : (D - e) * 3.141593 / 180 ≤ a) (hb : b ≤ (D + e) * 3.141592 / 180) (ha1 : a ≤ 1)
    (hb0 : 0 ≤ b) (hb1 : b ≤ 1) (hy₁ : y₁ ≤ y) (hy₂ : y ≤ y₂) (hy1 : y ≤ 1)
    (hna : sZg a ≤ y₁) (hnb : y₂ < sSp b) : |arcsin y * 180 / π - D| < e := by
  have hpi1 := pi_gt_d6; have hpi2 := pi_lt_d6; have ha0 : 0 ≤ a := by nlinarith
  have hma := meje a ha0 ha1; have hmb := meje b hb0 hb1; have hya : sin a ≤ y := by linarith [hma.2.1]
  have hyb : y < sin b := by linarith [hmb.1]
  have hym : -1 ≤ y := le_trans (neg_one_le_sin a) hya
  have h1 : a ≤ arcsin y := (le_arcsin_iff_sin_le ⟨by linarith, by linarith⟩ ⟨hym, hy1⟩).2 hya
  have h2 : arcsin y < b := (arcsin_lt_iff_lt_sin ⟨hym, hy1⟩ ⟨by linarith, by linarith⟩).2 hyb
  have hpi : 0 < π := pi_pos; rw [abs_sub_lt_iff]; constructor
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hpi]; nlinarith
  · rw [sub_lt_comm, lt_div_iff₀ hpi]; nlinarith
/-- Kot v stopinjah iz arctan: q₁ ≤ q ≤ q₂ in numerične meje za sin, cos v točkah a, b.
pomozno -/
theorem arctan_stopinje {q D e q₁ q₂ : ℝ} (a b : ℝ) (hDe : 0 < D - e)
    (ha : (D - e) * 3.141593 / 180 ≤ a) (hb : b ≤ (D + e) * 3.141592 / 180) (ha1 : a ≤ 1)
    (hb0 : 0 ≤ b) (hb1 : b ≤ 1) (hq₁ : q₁ ≤ q) (hq₂ : q ≤ q₂) (hq0 : 0 ≤ q₁)
    (hca0 : 0 ≤ cSp a) (hcb0 : 0 ≤ cZg b)
    (hna : sZg a ≤ q₁ * cSp a) (hnb : q₂ * cZg b < sSp b) : |arctan q * 180 / π - D| < e := by
  have hpi1 := pi_gt_d6; have hpi2 := pi_lt_d6; have ha0 : 0 ≤ a := by nlinarith
  have hma := meje a ha0 ha1; have hmb := meje b hb0 hb1
  have hca : 0 < cos a := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hcb : 0 < cos b := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hqa : sin a ≤ q * cos a := by nlinarith [hma.2.1, hma.2.2.1]
  have hqb : q * cos b < sin b := by nlinarith [hmb.1, hmb.2.2.2]
  have h1 : a ≤ arctan q := (arctan_tan (by linarith) (by linarith)).symm.trans_le
    (arctan_strictMono.monotone (by rw [tan_eq_sin_div_cos, div_le_iff₀ hca]; exact hqa))
  have h2 : arctan q < b := (arctan_strictMono (by rw [tan_eq_sin_div_cos, lt_div_iff₀ hcb]; exact hqb)).trans_eq
    (arctan_tan (by linarith) (by linarith))
  have hpi : 0 < π := pi_pos; rw [abs_sub_lt_iff]; constructor
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hpi]; nlinarith
  · rw [sub_lt_comm, lt_div_iff₀ hpi]; nlinarith

/-- Predpostavke orodij `sc_bound` in `meje` se dajo izpolniti (x = 1/2). -/
example := meje (1 / 2) (by norm_num) (by norm_num)
/-- Meje za √2.
pomozno -/
theorem sqrt2_meje : (1.41421356 : ℝ) < √2 ∧ √2 < 1.41421357 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Meje za √3.
pomozno -/
theorem sqrt3_meje : (1.73205080 : ℝ) < √3 ∧ √3 < 1.73205081 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num⟩
/-- Koren popolnega kvadrata krat b.
pomozno -/
theorem koren (a b : ℝ) {x : ℝ} (ha : 0 ≤ a) (h : x = a ^ 2 * b) : √x = a * √b := by
  rw [h, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq ha]

/-! ## Model prostora -/
/-- Prostor ℝ³. -/
abbrev R3 := EuclideanSpace ℝ (Fin 3)

/-- Točka s koordinatami (x, y, z). -/
@[expose] noncomputable def T (x y z : ℝ) : R3 := !₂[x, y, z]
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
@[simp] theorem T_0 (x y z : ℝ) : T x y z 0 = x := rfl
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
@[simp] theorem T_1 (x y z : ℝ) : T x y z 1 = y := rfl
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
@[simp] theorem T_2 (x y z : ℝ) : T x y z 2 = z := rfl
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem ext3 {X Y : R3} (h0 : X 0 = Y 0) (h1 : X 1 = Y 1) (h2 : X 2 = Y 2) : X = Y := by
  ext i; fin_cases i <;> assumption
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem T_sub (a b c d e f : ℝ) : T a b c - T d e f = T (a - d) (b - e) (c - f) := ext3 (by simp) (by simp) (by simp)
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem T_ext {X : R3} {x y z : ℝ} : X = T x y z ↔ X 0 = x ∧ X 1 = y ∧ X 2 = z :=
  ⟨by rintro rfl; simp, fun ⟨h0, h1, h2⟩ => ext3 (by simpa) (by simpa) (by simpa)⟩
/-- Točki, ki se razlikujeta v kaki koordinati, sta različni.
pomozno -/
theorem T_ne {x y z x' y' z' : ℝ} (h : x ≠ x' ∨ y ≠ y' ∨ z ≠ z') : T x y z ≠ T x' y' z' := by
  intro e; obtain ⟨h0, h1, h2⟩ := T_ext.1 e; simp only [T_0, T_1, T_2] at h0 h1 h2; tauto
/-- Vektor z neničelno koordinato ni ničelni vektor.
pomozno -/
theorem T_ne0 {x y z : ℝ} (h : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) : T x y z ≠ 0 := by
  rw [show (0 : R3) = T 0 0 0 from ext3 (by simp) (by simp) (by simp)]; exact T_ne h
/-- Pravi kot iz skalarnega produkta 0.
pomozno -/
theorem pravi_kot (N K X : R3) (h : inner ℝ (K - N) (X - N) = 0) : ∠ K N X = π / 2 := by
  rw [EuclideanGeometry.angle, ← inner_eq_zero_iff_angle_eq_pi_div_two]; exact h
/-- Skalarni produkt po koordinatah.
pomozno -/
theorem inner_k (X Y : R3) : inner ℝ X Y = X 0 * Y 0 + X 1 * Y 1 + X 2 * Y 2 := by
  simp [EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_three, dotProduct]; ring
/-- Razdalja po koordinatah.
pomozno -/
theorem dist_k (X Y : R3) : dist X Y = √((X 0 - Y 0)^2 + (X 1 - Y 1)^2 + (X 2 - Y 2)^2) := by
  rw [EuclideanSpace.dist_eq]; simp [Fin.sum_univ_three, Real.dist_eq, sq_abs]
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem dist_T (a b c d e f : ℝ) : dist (T a b c) (T d e f) = √((a-d)^2 + (b-e)^2 + (c-f)^2) := by rw [dist_k]; simp

/-- Premica skozi P in Q. -/
@[expose] def premica (P Q : R3) : Set R3 := {X | ∃ t : ℝ, X = P + t • (Q - P)}
/-- Ravnina ⟪n, X⟫ = k. -/
@[expose] def ravnina (n : R3) (k : ℝ) : Set R3 := {X | inner ℝ n X = k}
/-- Množica leži v neki ravnini skupaj z drugo. -/
@[expose] def vIstiRavnini (p q : Set R3) : Prop := ∃ n k, n ≠ 0 ∧ p ⊆ ravnina n k ∧ q ⊆ ravnina n k
/-- Mimobežni premici: brez skupne točke in ne ležita v nobeni skupni ravnini. -/
@[expose] def mimobezni (p q : Set R3) : Prop := Disjoint p q ∧ ¬ vIstiRavnini p q
/-- (Različni) vzporedni premici: brez skupne točke, a v isti ravnini. -/
@[expose] def vzporedni (p q : Set R3) : Prop := Disjoint p q ∧ vIstiRavnini p q
/-- Sekajoči premici: natanko ena skupna točka. -/
@[expose] def sekajoci (p q : Set R3) : Prop := ∃! X, X ∈ p ∧ X ∈ q
/-- Determinanta vektorjev u, w, d (mešani produkt). -/
@[expose] def det3 (u w d : R3) : ℝ :=
  u 0 * (w 1 * d 2 - w 2 * d 1) - u 1 * (w 0 * d 2 - w 2 * d 0) + u 2 * (w 0 * d 1 - w 1 * d 0)
/-- Krajišči ležita na premici.
pomozno -/
theorem na_premici (P Q : R3) : P ∈ premica P Q ∧ Q ∈ premica P Q := ⟨⟨0, by simp⟩, ⟨1, by simp⟩⟩
/-- Normala je pravokotna na razliko dveh točk ravnine.
pomozno -/
theorem razlika {n U W : R3} {k : ℝ} (hU : U ∈ ravnina n k) (hW : W ∈ ravnina n k) : inner ℝ n (U - W) = 0 := by
  rw [inner_sub_right, show inner ℝ n U = k from hU, show inner ℝ n W = k from hW, sub_self]
/-- Vektorski produkt u × w. -/
@[expose] noncomputable def kriz (u w : R3) : R3 :=
  T (u 1 * w 2 - u 2 * w 1) (u 2 * w 0 - u 0 * w 2) (u 0 * w 1 - u 1 * w 0)
/-- Trije vektorji, pravokotni na isti n ≠ 0, imajo mešani produkt 0.
pomozno -/
theorem det3_nic {n u w d : R3} (hn : n ≠ 0) (hu : inner ℝ n u = 0) (hw : inner ℝ n w = 0) (hd : inner ℝ n d = 0) :
    det3 u w d = 0 := by
  rw [inner_k] at hu hw hd; by_contra h
  refine hn (ext3 ((mul_eq_zero.1 ?_).resolve_left h) ((mul_eq_zero.1 ?_).resolve_left h)
    ((mul_eq_zero.1 ?_).resolve_left h)) <;> unfold det3
  · linear_combination (w 1 * d 2 - w 2 * d 1) * hu - (u 1 * d 2 - u 2 * d 1) * hw + (u 1 * w 2 - u 2 * w 1) * hd
  · linear_combination (w 2 * d 0 - w 0 * d 2) * hu + (u 0 * d 2 - u 2 * d 0) * hw + (u 2 * w 0 - u 0 * w 2) * hd
  · linear_combination (w 0 * d 1 - w 1 * d 0) * hu + (u 1 * d 0 - u 0 * d 1) * hw + (u 0 * w 1 - u 1 * w 0) * hd
/-- Za u × w ≠ 0 je vsak vektor d, komplanaren z u in w, oblike s·u + t·w.
pomozno -/
theorem razcep {u w d : R3} (h : det3 u w d = 0) (hk : kriz u w ≠ 0) : ∃ s t : ℝ, d = s • u + t • w := by
  have hN : inner ℝ (kriz u w) (kriz u w) ≠ 0 := inner_self_ne_zero.2 hk
  refine ⟨inner ℝ (kriz d w) (kriz u w) / inner ℝ (kriz u w) (kriz u w),
    inner ℝ (kriz u d) (kriz u w) / inner ℝ (kriz u w) (kriz u w), ?_⟩
  have key : ∀ i, d i * inner ℝ (kriz u w) (kriz u w) =
      inner ℝ (kriz d w) (kriz u w) * u i + inner ℝ (kriz u d) (kriz u w) * w i := by
    unfold det3 at h; intro i; fin_cases i <;> simp only [inner_k, kriz, T_0, T_1, T_2, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]
    · linear_combination (u 1 * w 2 - u 2 * w 1) * h
    · linear_combination (u 2 * w 0 - u 0 * w 2) * h
    · linear_combination (u 0 * w 1 - u 1 * w 0) * h
  ext i; rw [PiLp.add_apply, PiLp.smul_apply, PiLp.smul_apply, smul_eq_mul, smul_eq_mul]
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← key i, mul_div_cancel_right₀ _ hN]
/-- Za u × w = 0 in u ≠ 0 je w večkratnik vektorja u (ista smer).
pomozno -/
theorem ista_smer {u w : R3} (hk : kriz u w = 0) (hu : u ≠ 0) : ∃ c : ℝ, w = c • u := by
  have hN : inner ℝ u u ≠ 0 := inner_self_ne_zero.2 hu
  have k0 := congrArg (fun X : R3 => X 0) hk; have k1 := congrArg (fun X : R3 => X 1) hk
  have k2 := congrArg (fun X : R3 => X 2) hk
  simp only [kriz, T_0, T_1, T_2, PiLp.zero_apply] at k0 k1 k2
  have key : ∀ i, w i * inner ℝ u u = inner ℝ u w * u i := by
    intro i; fin_cases i <;> simp only [inner_k, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]
    · linear_combination u 2 * k1 - u 1 * k2
    · linear_combination u 0 * k2 - u 2 * k0
    · linear_combination u 1 * k0 - u 0 * k1
  refine ⟨inner ℝ u w / inner ℝ u u, ?_⟩
  ext i; rw [PiLp.smul_apply, smul_eq_mul, div_mul_eq_mul_div, ← key i, mul_div_cancel_right₀ _ hN]
/-- Premica leži v ravnini z normalo n skozi svojo točko X, če je n pravokoten na njeno smer.
pomozno -/
theorem v_ravnini {n P Q X : R3} (h : inner ℝ n (Q - P) = 0) (hX : X ∈ premica P Q) :
    premica P Q ⊆ ravnina n (inner ℝ n X) := by
  obtain ⟨t, rfl⟩ := hX; rintro Y ⟨s, rfl⟩
  simp only [ravnina, Set.mem_ofPred_eq, inner_add_right, inner_smul_right, h, mul_zero]
/-- Vektorski produkt je pravokoten na oba vektorja.
pomozno -/
theorem kriz_prav (u w : R3) : inner ℝ (kriz u w) u = 0 ∧ inner ℝ (kriz u w) w = 0 := by
  constructor <;> simp only [inner_k, kriz, T_0, T_1, T_2] <;> ring
/-- Premici s skupno točko in nevzporednima smerema se sekata v natanko eni točki.
pomozno -/
theorem sekajoci_smer {P Q R S X : R3} (h1 : X ∈ premica P Q) (h2 : X ∈ premica R S)
    (hk : kriz (Q - P) (S - R) ≠ 0) : sekajoci (premica P Q) (premica R S) := by
  refine ⟨X, ⟨h1, h2⟩, fun Y ⟨⟨t, ht⟩, s, hs⟩ => ?_⟩
  obtain ⟨a, ha⟩ := h1; obtain ⟨b, hb⟩ := h2; have e1 : Y - X = (t - a) • (Q - P) := by rw [ht, ha]; module
  have e2 : Y - X = (s - b) • (S - R) := by rw [hs, hb]; module
  by_contra hY; have ht0 : t - a ≠ 0 := by rintro h; rw [h, zero_smul, sub_eq_zero] at e1; exact hY e1
  have e : Q - P = ((t - a)⁻¹ * (s - b)) • (S - R) := by rw [mul_smul, ← e2, e1, smul_smul, inv_mul_cancel₀ ht0, one_smul]
  refine hk ?_; rw [e]; apply ext3 <;> simp [kriz] <;> ring
/-- Premici z isto smerjo, od katerih druga ne poteka skozi P, sta vzporedni.
pomozno -/
theorem vzporedni_smer {P Q R S : R3} (c : ℝ) (hc : S - R = c • (Q - P)) (hn : kriz (Q - P) (R - P) ≠ 0) :
    vzporedni (premica P Q) (premica R S) := by
  have hk := kriz_prav (Q - P) (R - P)
  refine ⟨Set.disjoint_left.2 ?_, _, _, hn, v_ravnini hk.1 (na_premici P Q).1, ?_⟩
  · rintro X ⟨t, rfl⟩ ⟨s, hs⟩; refine hn ?_
    have e : R - P = (t - s * c) • (Q - P) := by
      rw [sub_smul, mul_smul, ← hc, eq_sub_iff_add_eq, sub_add_eq_add_sub, ← hs, add_sub_cancel_left]
    rw [e]; apply ext3 <;> simp [kriz] <;> ring
  · rw [show inner ℝ (kriz (Q - P) (R - P)) P = inner ℝ (kriz (Q - P) (R - P)) R by
      have := hk.2; rw [inner_sub_right] at this; linarith]
    exact v_ravnini (by rw [hc, inner_smul_right, hk.1, mul_zero]) (na_premici R S).1
/-- Smeri premic z natanko eno skupno točko nista vzporedni.
pomozno -/
theorem sekajoci_kriz {P Q R S : R3} (hP : P ≠ Q) (hR : R ≠ S) (h : sekajoci (premica P Q) (premica R S)) :
    kriz (Q - P) (S - R) ≠ 0 := by
  intro hk; have hu : Q - P ≠ 0 := sub_ne_zero.2 hP.symm; obtain ⟨c, hc⟩ := ista_smer hk hu
  have hc0 : c ≠ 0 := by rintro rfl; rw [zero_smul, sub_eq_zero] at hc; exact hR hc.symm
  obtain ⟨X, ⟨⟨t, ht⟩, s, hs⟩, hX⟩ := h
  have h2 := hX (X + (Q - P)) ⟨⟨t + 1, by rw [add_smul, one_smul, ← add_assoc, ← ht]⟩,
    s + c⁻¹, by rw [add_smul, ← add_assoc, ← hs, hc, smul_smul, inv_mul_cancel₀ hc0, one_smul]⟩
  exact hu (by simpa using h2)
/-- Orodje: premici PQ in RS sta mimobežni, če smeri Q − P, S − R in zveznica R − P niso
komplanarne (mešani produkt ≠ 0).
pomozno -/
theorem mimobezni_of_det (P Q R S : R3) (h : det3 (Q - P) (S - R) (R - P) ≠ 0) :
    mimobezni (premica P Q) (premica R S) := by
  refine ⟨Set.disjoint_left.2 ?_, fun ⟨n, k, hn, hp, hq⟩ => h ?_⟩
  · rintro X ⟨t, rfl⟩ ⟨s, hs⟩
    have e : R - P = t • (Q - P) - s • (S - R) := by
      rw [eq_sub_iff_add_eq, sub_add_eq_add_sub, ← hs, add_sub_cancel_left]
    exact h (by rw [e]; simp only [det3, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring)
  · have ⟨hP, hQ⟩ := na_premici P Q; have ⟨hR, hS⟩ := na_premici R S
    exact det3_nic hn (razlika (hp hQ) (hp hP)) (razlika (hq hS) (hq hR)) (razlika (hq hR) (hp hP))
/-- Predpostavka trditve `mimobezni_of_det` se da izpolniti (AB in CG enotske kocke, mešani produkt 1). -/
example : det3 (T 1 0 0 - T 0 0 0) (T 1 1 1 - T 1 1 0) (T 1 1 0 - T 0 0 0) ≠ 0 := by simp [det3, T_sub]

/-! ## Kvader in kocka -/
/-- Oglišča kvadra z robovi a = AB, b = BC, c = AE (kocka: a = b = c). -/
@[expose] noncomputable def A (_a _b _c : ℝ) : R3 := T 0 0 0
@[expose] noncomputable def B (a _b _c : ℝ) : R3 := T a 0 0
@[expose] noncomputable def C (a b _c : ℝ) : R3 := T a b 0
@[expose] noncomputable def D (_a b _c : ℝ) : R3 := T 0 b 0
@[expose] noncomputable def E (_a _b c : ℝ) : R3 := T 0 0 c
@[expose] noncomputable def F (a _b c : ℝ) : R3 := T a 0 c
@[expose] noncomputable def G (a b c : ℝ) : R3 := T a b c
@[expose] noncomputable def H (_a b c : ℝ) : R3 := T 0 b c

/-- Ravnina osnovne ploskve ABCD: z = 0. -/
@[expose] noncomputable def osnovna : Set R3 := ravnina (T 0 0 1) 0
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem mem_osnovna (X : R3) : X ∈ osnovna ↔ X 2 = 0 := by simp [osnovna, ravnina, inner_k]

/-- Pravokotna projekcija (nožišče) N točke X na ravnino ⟪n, ·⟫ = k: N leži v ravnini in X − N je
pravokoten na vsak vektor ravnine (vsako razliko dveh njenih točk). -/
@[expose] def nozisce (X N : R3) (n : R3) (k : ℝ) : Prop :=
  N ∈ ravnina n k ∧ ∀ U ∈ ravnina n k, ∀ W ∈ ravnina n k, inner ℝ (X - N) (U - W) = 0
/-- N je nožišče X na ravnino, če leži v njej in je X − N večkratnik normale.
pomozno -/
theorem nozisce_od {X N n : R3} {k : ℝ} (c : ℝ) (hN : N ∈ ravnina n k) (h : X - N = c • n) : nozisce X N n k :=
  ⟨hN, fun U hU W hW => by rw [h, inner_smul_left, razlika hU hW, mul_zero]⟩

/-! ## Razlaga 2: lega dveh premic -/
/-- Razlaga 2 (tabela, primer na kocki): AB in BC se sekata (natanko ena skupna točka, B) in ležita
v isti ravnini (z = 0).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#ab-bc-sekata
besedilo: »Na kocki se $AB$ in $BC$ sekata« -/
theorem AB_BC_sekata (a : ℝ) (ha : 0 < a) :
    sekajoci (premica (A a a a) (B a a a)) (premica (B a a a) (C a a a)) ∧
    vIstiRavnini (premica (A a a a) (B a a a)) (premica (B a a a) (C a a a)) := by
  refine ⟨sekajoci_smer (na_premici _ _).2 (na_premici _ _).1 (T_ne0 (by simp [A, B, C, ha.ne'])),
    T 0 0 1, 0, T_ne0 (by simp), ?_, ?_⟩ <;> rintro X ⟨t, rfl⟩ <;> simp [ravnina, inner_k, A, B, C]

/-- Razlaga 2: AB in HG sta vzporedni: nimata skupne točke, ležita v isti ravnini (y = z) in imata isto
smer (G − H = B − A).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#ab-hg-vzporedni
besedilo: »$AB$ in $HG$ sta vzporedni« -/
theorem AB_HG_vzporedni (a : ℝ) (ha : 0 < a) :
    vzporedni (premica (A a a a) (B a a a)) (premica (H a a a) (G a a a)) ∧
    G a a a - H a a a = B a a a - A a a a := by
  have h : G a a a - H a a a = B a a a - A a a a := by simp [G, H, B, A, T_sub]
  exact ⟨vzporedni_smer 1 (by rw [h, one_smul]) (T_ne0 (by simp [A, B, H, ha.ne'])), h⟩

/-- Razlaga 2 in Preveri se (1): AB in CG sta mimobežni in pravokotni (⟪B − A, G − C⟫ = 0);
CG je vzporedna z BF (G − C = F − B), BF pa pravokotna na AB.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#ab-cg-pravokotni-mimobezni
besedilo: »Premica $CG$ je vzporedna z $BF$, ta pa je pravokotna na $AB$. Zato sta $AB$ in $CG$ **pravokotni mimobežnici**.« -/
theorem AB_CG_pravokotni_mimobezni (a : ℝ) (ha : 0 < a) :
    mimobezni (premica (A a a a) (B a a a)) (premica (C a a a) (G a a a)) ∧
    inner ℝ (B a a a - A a a a) (G a a a - C a a a) = 0 ∧
    G a a a - C a a a = F a a a - B a a a ∧ inner ℝ (B a a a - A a a a) (F a a a - B a a a) = 0 := by
  refine ⟨mimobezni_of_det _ _ _ _ ?_, ?_, ?_, ?_⟩
  · simp [det3, A, B, C, G, ha.ne']
  · simp [inner_k, A, B, C, G]
  · simp [G, C, F, B, T_sub]
  · simp [inner_k, A, B, F]

/-- Ustno vprašanje 1, Povzetek: vsaki različni premici se sekata, sta vzporedni ali mimobežni (vedno velja natanko
ena možnost). Ena skupna točka že pomeni natanko eno; vzporedni ⇔ ni skupne točke in imata isto smer; mimobežni ⇔ ni
skupne točke in smeri sta različni; sekajoči ležita v skupni ravnini.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#lega-premic
besedilo: »Dve različni premici v prostoru se sekata, sta vzporedni ali sta mimobežni. Sekajoči premici imata eno skupno točko, vzporedni nimata skupne točke in ležita v isti ravnini. Mimobežni premici nimata skupne točke in ne ležita v nobeni skupni ravnini.« -/
theorem lega_premic {P Q R S : R3} (hP : P ≠ Q) (hR : R ≠ S) (hpq : premica P Q ≠ premica R S) :
    ((∃ X, X ∈ premica P Q ∧ X ∈ premica R S) ↔ sekajoci (premica P Q) (premica R S)) ∧
    (vzporedni (premica P Q) (premica R S) ↔ Disjoint (premica P Q) (premica R S) ∧ ∃ c : ℝ, S - R = c • (Q - P)) ∧
    (mimobezni (premica P Q) (premica R S) ↔ Disjoint (premica P Q) (premica R S) ∧ ¬ ∃ c : ℝ, S - R = c • (Q - P)) ∧
    (sekajoci (premica P Q) (premica R S) → vIstiRavnini (premica P Q) (premica R S)) ∧
    (sekajoci (premica P Q) (premica R S) ∨ vzporedni (premica P Q) (premica R S) ∨
      mimobezni (premica P Q) (premica R S)) := by
  have hu : Q - P ≠ 0 := sub_ne_zero.2 hP.symm
  -- premici z dvema skupnima točkama sovpadata
  have dve : ∀ {P Q X Y : R3}, X ≠ Y → X ∈ premica P Q → Y ∈ premica P Q → premica P Q = premica X Y := by
    rintro P Q X Y hXY ⟨a, rfl⟩ ⟨b, rfl⟩; have hab : b - a ≠ 0 := fun h => hXY (by rw [sub_eq_zero.1 h])
    have e : P + b • (Q - P) - (P + a • (Q - P)) = (b - a) • (Q - P) := by rw [sub_smul]; abel
    ext Z; simp only [premica, Set.mem_ofPred_eq, e, smul_smul, add_assoc, ← add_smul]
    refine ⟨fun ⟨s, hs⟩ => ⟨(s - a) / (b - a), ?_⟩, fun ⟨s, hs⟩ => ⟨_, hs⟩⟩
    rw [hs, div_mul_cancel₀ _ hab, add_sub_cancel]
  have h1 : (∃ X, X ∈ premica P Q ∧ X ∈ premica R S) ↔ sekajoci (premica P Q) (premica R S) := by
    refine ⟨fun ⟨X, hX⟩ => ⟨X, hX, fun Y hY => ?_⟩, fun ⟨X, hX, _⟩ => ⟨X, hX⟩⟩
    by_contra hYX; exact hpq ((dve hYX hY.1 hX.1).trans (dve hYX hY.2 hX.2).symm)
  -- brez skupne točke: skupna ravnina ⇔ ista smer
  have h2 : Disjoint (premica P Q) (premica R S) →
      (vIstiRavnini (premica P Q) (premica R S) ↔ ∃ c : ℝ, S - R = c • (Q - P)) := by
    intro hd; have hR0 : R ∉ premica P Q := fun h => Set.disjoint_left.1 hd h (na_premici R S).1
    refine ⟨fun ⟨n, k, hn, hp, hq⟩ => ?_, fun ⟨c, hc⟩ => (vzporedni_smer c hc fun h0 => ?_).2⟩
    · by_cases hk : kriz (Q - P) (S - R) = 0
      · exact ista_smer hk hu
      have ⟨hP, hQ⟩ := na_premici P Q; have ⟨hR', hS⟩ := na_premici R S
      obtain ⟨s, t, h⟩ := razcep (det3_nic hn (razlika (hp hQ) (hp hP)) (razlika (hq hS) (hq hR'))
        (razlika (hq hR') (hp hP))) hk
      refine absurd ⟨-t, ?_⟩ (Set.disjoint_left.1 hd ⟨s, rfl⟩)
      rw [neg_smul, eq_add_neg_iff_add_eq, add_assoc, ← h, add_sub_cancel]
    · obtain ⟨t, ht⟩ := ista_smer h0 hu; exact hR0 ⟨t, by rw [← ht, add_sub_cancel]⟩
  refine ⟨h1, and_congr_right h2, and_congr_right fun hd => not_congr (h2 hd), fun hs => ?_, ?_⟩
  · have hk := sekajoci_kriz hP hR hs; obtain ⟨X, ⟨hX, hX'⟩, -⟩ := hs
    exact ⟨_, _, hk, v_ravnini (kriz_prav _ _).1 hX, v_ravnini (kriz_prav _ _).2 hX'⟩
  · by_cases hd : Disjoint (premica P Q) (premica R S)
    · by_cases hv : vIstiRavnini (premica P Q) (premica R S)
      exacts [.inr (.inl ⟨hd, hv⟩), .inr (.inr ⟨hd, hv⟩)]
    · exact .inl (h1.1 (Set.not_disjoint_iff.1 hd))

/-- Primer 1, pravilo za različni premici: skupna točka ⇒ sekajoči (natanko ena skupna točka); ni skupne točke in ležita
v isti ravnini ⇒ vzporedni (ista smer); ni skupne točke in ne ležita v isti ravnini ⇒ mimobežni (različni smeri).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#pravilo-lege
besedilo: »Različni premici: skupna točka $\Rightarrow$ sekajoči; ni skupne točke in sta v isti ravnini $\Rightarrow$ vzporedni; sicer mimobežni.« -/
theorem pravilo_lege {P Q R S : R3} (hP : P ≠ Q) (hR : R ≠ S) (hpq : premica P Q ≠ premica R S) :
    ((∃ X, X ∈ premica P Q ∧ X ∈ premica R S) → sekajoci (premica P Q) (premica R S)) ∧
    (Disjoint (premica P Q) (premica R S) → vIstiRavnini (premica P Q) (premica R S) →
      vzporedni (premica P Q) (premica R S) ∧ ∃ c : ℝ, S - R = c • (Q - P)) ∧
    (Disjoint (premica P Q) (premica R S) → ¬ vIstiRavnini (premica P Q) (premica R S) →
      mimobezni (premica P Q) (premica R S) ∧ ¬ ∃ c : ℝ, S - R = c • (Q - P)) := by
  obtain ⟨h1, h2, h3, -⟩ := lega_premic hP hR hpq
  exact ⟨h1.1, fun hd hv => ⟨⟨hd, hv⟩, (h2.1 ⟨hd, hv⟩).2⟩, fun hd hv => ⟨⟨hd, hv⟩, (h3.1 ⟨hd, hv⟩).2⟩⟩
/-- Premici AB in CG enotske kocke sta različni.
pomozno -/
theorem AB_ne_CG : premica (T 0 0 0) (T 1 0 0) ≠ premica (T 1 1 0) (T 1 1 1) := by
  intro h; obtain ⟨t, ht⟩ := h ▸ (show T 0 0 0 ∈ premica (T 0 0 0) (T 1 0 0) from ⟨0, by simp⟩)
  simpa using congrArg (fun X : R3 => X 0) ht

/-- Predpostavke trditev `lega_premic` in `pravilo_lege` se dajo izpolniti (AB in CG sta mimobežni). -/
example := lega_premic (T_ne (.inl zero_ne_one)) (T_ne (.inr (.inr zero_ne_one))) AB_ne_CG
example := (pravilo_lege (T_ne (.inl zero_ne_one)) (T_ne (.inr (.inr zero_ne_one))) AB_ne_CG).2.2
  (mimobezni_of_det _ _ _ _ (by simp [det3, T_sub])).1 (mimobezni_of_det _ _ _ _ (by simp [det3, T_sub])).2

/-! ## Razlaga 3: premica in ravnina, dve ravnini -/
/-- Razlaga 3: AB leži v ABCD; AE seka ABCD samo v A; EF z ABCD nima skupne točke (vzporedna);
ABCD in EFGH (z = a) nimata skupne točke; ABCD in BCGF (x = a) se sekata v premici BC.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#razlaga3
besedilo: »Premica lahko leži v ravnini (rob $AB$ v ploskvi $ABCD$), jo seka v eni točki (rob $AE$ seka $ABCD$ v $A$) ali je z njo vzporedna (rob $EF$ in ploskev $ABCD$). Dve ravnini sta vzporedni ($ABCD$ in $EFGH$) ali pa se sekata v premici ($ABCD$ in $BCGF$ v premici $BC$).« -/
theorem razlaga3 (a : ℝ) (ha : 0 < a) :
    premica (A a a a) (B a a a) ⊆ osnovna ∧
    premica (A a a a) (E a a a) ∩ osnovna = {A a a a} ∧
    Disjoint (premica (E a a a) (F a a a)) osnovna ∧
    Disjoint osnovna (ravnina (T 0 0 1) a) ∧
    osnovna ∩ ravnina (T 1 0 0) a = premica (B a a a) (C a a a) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rintro X ⟨t, rfl⟩; simp [mem_osnovna, A, B]
  · ext X; simp only [Set.mem_inter_iff, Set.mem_singleton_iff, mem_osnovna]
    constructor
    · rintro ⟨⟨t, rfl⟩, h⟩; simp [A, E] at h; rcases h with h | h
      · subst h; simp
      · exact absurd h ha.ne'
    · rintro rfl; exact ⟨⟨0, by simp⟩, by simp [A]⟩
  · rw [Set.disjoint_left]; rintro X ⟨t, rfl⟩ h; rw [mem_osnovna] at h; simp [E, F] at h; exact ha.ne' h
  · rw [Set.disjoint_left]; intro X h1 h2; rw [mem_osnovna] at h1; simp [ravnina, inner_k] at h2
    rw [h1] at h2; exact ha.ne h2
  · ext X; simp only [Set.mem_inter_iff, mem_osnovna, ravnina, Set.mem_ofPred_eq, inner_k, T_0, T_1, T_2]
    constructor
    · rintro ⟨h2, h0⟩; refine ⟨X 1 / a, ext3 ?_ ?_ ?_⟩ <;> simp [B, C] <;> first | linarith | field_simp
    · rintro ⟨t, rfl⟩; simp [B, C]

/-! ## Razlaga 4: pravokotnost premice na ravnino -/
/-- Razlaga 4 (kriterij): če je n pravokoten na dve (sekajoči se) smeri u, v ravnine, je pravokoten
na vsako linearno kombinacijo su + tv.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kriterij
besedilo: »Vseh premic ne moremo preveriti, zato velja kriterij: dovolj je, da je pravokotna na **dve sekajoči se** premici ravnine.« -/
theorem kriterij {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (n u v : V)
    (hu : inner ℝ n u = 0) (hv : inner ℝ n v = 0) (s t : ℝ) : inner ℝ n (s • u + t • v) = 0 := by
  rw [inner_add_right, inner_smul_right, inner_smul_right, hu, hv]; ring

/-- Razlaga 4 (obratna smer kriterija): če je n pravokoten na vse su + tv, je pravokoten na u in v.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kriterij-obratno
besedilo: »Premica je **pravokotna na ravnino**, če je pravokotna na vsako premico te ravnine.« -/
theorem kriterij_obratno {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (n u v : V)
    (h : ∀ s t : ℝ, inner ℝ n (s • u + t • v) = 0) : inner ℝ n u = 0 ∧ inner ℝ n v = 0 :=
  ⟨by simpa using h 1 0, by simpa using h 0 1⟩
/-- Predpostavke trditve `kriterij_obratno` se dajo izpolniti. -/
example := kriterij_obratno (T 0 0 1) (T 1 0 0) (T 0 1 0) (by intro s t; simp [inner_k])

/-- Ponovitev, Povzetek (cel kriterij): naj se različni smeri A₁A₂ in B₁B₂ ravnine ⟪m, X⟫ = k (m ≠ 0) sekata. Premica PQ
je pravokotna na ravnino (na vsak vektor U − W ravnine) natanko tedaj, ko je pravokotna na ti dve premici.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kriterij-ravnina
besedilo: »premica $\perp$ ravnina $\iff$ premica $\perp$ dve sekajoči se premici ravnine (na pamet)« -/
theorem kriterij_ravnina {m A₁ A₂ B₁ B₂ : R3} {k : ℝ} (hm : m ≠ 0) (hA : A₁ ≠ A₂) (hB : B₁ ≠ B₂)
    (ha : premica A₁ A₂ ⊆ ravnina m k) (hb : premica B₁ B₂ ⊆ ravnina m k)
    (hs : sekajoci (premica A₁ A₂) (premica B₁ B₂)) (P Q : R3) :
    (∀ U ∈ ravnina m k, ∀ W ∈ ravnina m k, inner ℝ (Q - P) (U - W) = 0) ↔
      inner ℝ (Q - P) (A₂ - A₁) = 0 ∧ inner ℝ (Q - P) (B₂ - B₁) = 0 := by
  have a1 := ha (na_premici _ _).1; have a2 := ha (na_premici _ _).2
  have b1 := hb (na_premici _ _).1; have b2 := hb (na_premici _ _).2
  refine ⟨fun h => ⟨h _ a2 _ a1, h _ b2 _ b1⟩, fun ⟨h1, h2⟩ U hU W hW => ?_⟩
  obtain ⟨s, t, h⟩ := razcep (det3_nic hm (razlika a2 a1) (razlika b2 b1) (razlika hU hW)) (sekajoci_kriz hA hB hs)
  rw [h]; exact kriterij _ _ _ h1 h2 s t
/-- Predpostavke trditve `kriterij_ravnina` se dajo izpolniti (AB in BC enotske kocke, ravnina z = 0, premica AE). -/
example := (kriterij_ravnina (k := 0) (T_ne0 (x := 0) (y := 0) (.inr (.inr one_ne_zero))) (T_ne (.inl zero_ne_one))
  (T_ne (.inr (.inl zero_ne_one))) (by rintro X ⟨t, rfl⟩; simp [ravnina, inner_k])
  (by rintro X ⟨t, rfl⟩; simp [ravnina, inner_k]) (AB_BC_sekata 1 one_pos).1 (T 0 0 0) (T 0 0 1)).2
  ⟨by simp [inner_k], by simp [inner_k]⟩

/-- Razlaga 4: AE ⊥ AB in AE ⊥ AD, zato je AE pravokoten na vsak vektor ploskve ABCD (vsak vektor z
z = 0), tudi na diagonalo BD.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#ae-pravokoten
besedilo: »Rob $AE$ je pravokoten na $AB$ in na $AD$, zato je pravokoten na celo ploskev $ABCD$. Tako je pravokoten tudi na diagonalo $BD$« -/
theorem AE_pravokoten (a : ℝ) :
    inner ℝ (E a a a - A a a a) (B a a a - A a a a) = 0 ∧
    inner ℝ (E a a a - A a a a) (D a a a - A a a a) = 0 ∧
    (∀ U ∈ osnovna, ∀ W ∈ osnovna, inner ℝ (E a a a - A a a a) (U - W) = 0) ∧
    inner ℝ (E a a a - A a a a) (D a a a - B a a a) = 0 := by
  refine ⟨by simp [inner_k, A, B, E], by simp [inner_k, A, D, E], ?_, by simp [inner_k, A, B, D, E]⟩
  intro U hU W hW; rw [mem_osnovna] at hU hW; simp [inner_k, A, E, hU, hW]

/-- Razlaga 4: AE diagonale BD ne seka (premici sta mimobežni), pa je nanjo vseeno pravokoten.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#ae-bd-mimobezni
besedilo: »Tako je pravokoten tudi na diagonalo $BD$, čeprav je ne seka.« -/
theorem AE_BD_mimobezni (a : ℝ) (ha : 0 < a) :
    mimobezni (premica (A a a a) (E a a a)) (premica (B a a a) (D a a a)) ∧
    inner ℝ (E a a a - A a a a) (D a a a - B a a a) = 0 :=
  ⟨mimobezni_of_det _ _ _ _ (by simp [det3, A, B, D, E, ha.ne']), by simp [inner_k, A, B, D, E]⟩

/-- Razlaga 4: ravnina ABFE (y = 0) vsebuje AE, ki je pravokoten na ABCD, zato je ABFE ⊥ ABCD.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#abfe-pravokotna
besedilo: »Ploskev $ABFE$ vsebuje $AE$, zato je $ABFE \perp ABCD$.« -/
theorem ABFE_pravokotna (a : ℝ) :
    premica (A a a a) (E a a a) ⊆ ravnina (T 0 1 0) 0 ∧
    ∀ U ∈ osnovna, ∀ W ∈ osnovna, inner ℝ (E a a a - A a a a) (U - W) = 0 := by
  constructor
  · rintro X ⟨t, rfl⟩; simp [ravnina, inner_k, A, E]
  · intro U hU W hW; rw [mem_osnovna] at hU hW; simp [inner_k, A, E, hU, hW]

/-- Razlaga 4, premisli; Pogoste napake (2); Ustno vprašanje 2: AF ne leži v ABCD, je pravokotna na
AD (AD ⊥ AB in AD ⊥ AE, zato AD ⊥ AF), na ABCD pa ni pravokotna (⟪AF, AB⟫ ≠ 0).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#af-ena-ni-dovolj
besedilo: »Rob $AD$ je pravokoten na $AB$ in na $AE$, torej na ploskev $ABFE$, zato je pravokoten na vsako premico v njej, tudi na $AF$. Toda $AF$ je proti tlom nagnjena za $45^\circ$.« -/
theorem AF_ena_ni_dovolj (a : ℝ) (ha : 0 < a) :
    F a a a ∉ osnovna ∧
    inner ℝ (D a a a - A a a a) (B a a a - A a a a) = 0 ∧
    inner ℝ (D a a a - A a a a) (E a a a - A a a a) = 0 ∧
    inner ℝ (F a a a - A a a a) (D a a a - A a a a) = 0 ∧
    inner ℝ (F a a a - A a a a) (B a a a - A a a a) ≠ 0 := by
  refine ⟨?_, by simp [inner_k, A, B, D], by simp [inner_k, A, D, E], by simp [inner_k, A, D, F], ?_⟩
  · rw [mem_osnovna]; simp [F]; exact ha.ne'
  · simp [inner_k, A, B, F]; exact ha.ne'

/-- Razlaga 4, premisli; Ustno vprašanje 2: AF je proti tlom nagnjena za 45°: v trikotniku ABF je pravi
kot pri B (B je projekcija F), ∠ F A B = π/4.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#af-45
besedilo: »Toda $AF$ je proti tlom nagnjena za $45^\circ$.« -/
theorem AF_45 (a : ℝ) (ha : 0 < a) :
    nozisce (F a a a) (B a a a) (T 0 0 1) 0 ∧ ∠ (F a a a) (A a a a) (B a a a) = π / 4 := by
  have hB : ∠ (F a a a) (B a a a) (A a a a) = π / 2 := by
    rw [EuclideanGeometry.angle, ← inner_eq_zero_iff_angle_eq_pi_div_two]; simp [inner_k, A, B, F]
  refine ⟨nozisce_od a (by simp [ravnina, inner_k, B]) (by simp only [F, B, T_sub]; apply ext3 <;> simp), ?_⟩
  · rw [EuclideanGeometry.angle_comm, angle_eq_arctan_of_angle_eq_pi_div_two hB ?_]
    · simp only [A, B, F, dist_T]; norm_num [Real.sqrt_sq ha.le, div_self ha.ne', arctan_one]
    · intro h; have := congrFun (congrArg (⇑) h) 0; simp [A, B] at this; exact ha.ne this

/-! ## Razlaga 5: pravokotna projekcija in kot med premico in ravnino -/
/-- Kvadrat razdalje po koordinatah.
pomozno -/
theorem dist_sq_k (X Y : R3) : dist X Y ^ 2 = (X 0 - Y 0)^2 + (X 1 - Y 1)^2 + (X 2 - Y 2)^2 := by
  rw [dist_k, sq_sqrt (by positivity)]

/-- Razlaga 5: pravokotna projekcija je enolična (dve nožišči iste točke na isto ravnino sovpadata).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#nozisce-enolicno
besedilo: »Iz točke $T$ spustimo pravokotnico na ravnino; nožišče $T'$ je **pravokotna projekcija** točke $T$.« -/
theorem nozisce_enolicno {X N N' n : R3} {k : ℝ} (h : nozisce X N n k) (h' : nozisce X N' n k) :
    N = N' := by
  have e : inner ℝ (N - N') (N - N') = 0 := by
    rw [show N - N' = (X - N') - (X - N) by abel, inner_sub_left, sub_sub_sub_cancel_left, h.2 N h.1 N' h'.1,
      h'.2 N h.1 N' h'.1, sub_zero]
  exact sub_eq_zero.1 (inner_self_eq_zero.1 e)
/-- Projekcija na ravnino z = 0 (ABCD): nožišče točke (x, y, z) je (x, y, 0).
pomozno -/
theorem nozisce_z (x y z : ℝ) : nozisce (T x y z) (T x y 0) (T 0 0 1) 0 :=
  nozisce_od z (by simp [ravnina, inner_k]) (by rw [T_sub]; apply ext3 <;> simp)
/-- Predpostavke trditve `nozisce_enolicno` se dajo izpolniti. -/
example := nozisce_enolicno (nozisce_z 1 2 3) (nozisce_z 1 2 3)
/-- Projekcija na ravnino y = 0 (ABFE): nožišče točke (x, y, z) je (x, 0, z).
pomozno -/
theorem nozisce_y (x y z : ℝ) : nozisce (T x y z) (T x 0 z) (T 0 1 0) 0 :=
  nozisce_od y (by simp [ravnina, inner_k]) (by rw [T_sub]; apply ext3 <;> simp)
/-- Projekcija na ravnino x = y (ACGE): nožišče točke (x, y, z) je ((x+y)/2, (x+y)/2, z).
pomozno -/
theorem nozisce_xy (x y z : ℝ) :
    nozisce (T x y z) (T ((x + y) / 2) ((x + y) / 2) z) (T 1 (-1) 0) 0 :=
  nozisce_od ((x - y) / 2) (by simp [ravnina, inner_k]) (by rw [T_sub]; apply ext3 <;> simp <;> ring)
/-- Zveznica točke z njenim nožiščem je večkratnik normale n.
pomozno -/
theorem nozisce_smer {X N n : R3} {k : ℝ} (hn : n ≠ 0) (h : nozisce X N n k) : ∃ c : ℝ, X - N = c • n := by
  have hN : inner ℝ n n ≠ 0 := inner_self_ne_zero.2 hn
  refine ⟨inner ℝ n (X - N) / inner ℝ n n, sub_eq_zero.1 (inner_self_eq_zero (𝕜 := ℝ).1 ?_)⟩
  set c := inner ℝ n (X - N) / inner ℝ n n with hc
  have h0 : inner ℝ n (X - N - c • n) = 0 := by rw [inner_sub_right, inner_smul_right, hc, div_mul_cancel₀ _ hN, sub_self]
  have h1 := h.2 (N + (X - N - c • n)) (by rw [ravnina, Set.mem_ofPred_eq, inner_add_right, h0, add_zero]; exact h.1) N h.1
  rw [add_sub_cancel_left] at h1; rw [inner_sub_left, h1, inner_smul_left, h0]; simp
/-- Razdalja točke od ravnine je razdalja do nožišča (najkrajša od razdalj do točk ravnine).
pomozno -/
theorem nozisce_razdalja {X N n : R3} {k : ℝ} (h : nozisce X N n k) :
    Metric.infDist X (ravnina n k) = dist X N := by
  refine le_antisymm (Metric.infDist_le_dist_of_mem h.1) ((Metric.le_infDist ⟨N, h.1⟩).2 fun {U} hU => ?_)
  have := norm_add_sq_real (X - N) (N - U); rw [h.2 N h.1 U hU, sub_add_sub_cancel] at this
  rw [dist_eq_norm, dist_eq_norm]; nlinarith [norm_nonneg (X - N), norm_nonneg (X - U), sq_nonneg ‖N - U‖]
/-- Trikotnik krajišče K – nožišče N – krajišče X v ravnini ima pravi kot ob nožišču.
pomozno -/
theorem nozisce_kot {K N X n : R3} {k : ℝ} (h : nozisce K N n k) (hX : X ∈ ravnina n k) : ∠ K N X = π / 2 :=
  pravi_kot _ _ _ (h.2 X hX N h.1)

/-- Razlaga 5: projekcija oglišča G na ABCD je C (projekcija AG je AC, A leži v ravnini); premica AE,
pravokotna na ABCD, se vsa projicira v eno točko A.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#projekcije
besedilo: »Projekcija oglišča $G$ na ploskev $ABCD$ je $C$, zato je projekcija telesne diagonale $AG$ ploskovna diagonala $AC$. Če je premica pravokotna na ravnino, je njena projekcija ena sama točka.« -/
theorem projekcije (a : ℝ) :
    nozisce (G a a a) (C a a a) (T 0 0 1) 0 ∧ nozisce (A a a a) (A a a a) (T 0 0 1) 0 ∧
    ∀ X ∈ premica (A a a a) (E a a a), nozisce X (A a a a) (T 0 0 1) 0 := by
  refine ⟨by simpa [G, C] using nozisce_z a a a, by simpa [A] using nozisce_z 0 0 0, ?_⟩
  rintro X ⟨t, rfl⟩
  have : A a a a + t • (E a a a - A a a a) = T 0 0 (t * a) := by apply ext3 <;> simp [A, E]
  rw [this]; simpa [A] using nozisce_z 0 0 (t * a)
section Splosno
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
  [NormedAddTorsor V P]
/-- Razlaga 5 (in Povzetek, Ponovitev): daljica XK (X v ravnini), nožišče N, pravi kot pri N.
Za φ = ∠ N X K, l = XK, p = XN, v = KN velja sin φ = v/l, cos φ = p/l, tan φ = v/p, p = l cos φ,
v = l sin φ (»Iz vsakdanjega življenja«), p ≤ l in 0 ≤ φ ≤ 90°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#pravokotni-trikotnik
besedilo: »Naj eno krajišče daljice leži v ravnini. Daljica dolžine $l$, njena projekcija $p$ in razdalja $v$ drugega krajišča od ravnine tvorijo pravokotni trikotnik s pravim kotom ob nožišču: $$\sin\varphi = \frac{v}{l}$$ $$\cos\varphi = \frac{p}{l}$$ $$\tan\varphi = \frac{v}{p}$$ Iz $p = l \cos\varphi$ vidiš, da projekcija ni nikoli daljša od daljice.« -/
theorem pravokotni_trikotnik {X N K : P} (h : ∠ K N X = π / 2) (hK : K ≠ N) (_hX : X ≠ N) :
    sin (∠ N X K) = dist K N / dist K X ∧ cos (∠ N X K) = dist X N / dist K X ∧
    tan (∠ N X K) = dist K N / dist X N ∧ dist X N = dist K X * cos (∠ N X K) ∧
    dist K N = dist K X * sin (∠ N X K) ∧ dist X N ≤ dist K X ∧
    0 ≤ ∠ N X K ∧ ∠ N X K ≤ π / 2 := by
  refine ⟨sin_angle_of_angle_eq_pi_div_two h (Or.inl hK), cos_angle_of_angle_eq_pi_div_two h,
    tan_angle_of_angle_eq_pi_div_two h, ?_, ?_, ?_, angle_nonneg _ _ _,
    angle_le_pi_div_two_of_angle_eq_pi_div_two h⟩
  · rw [mul_comm]; exact (cos_angle_mul_dist_of_angle_eq_pi_div_two h).symm
  · rw [mul_comm]; exact (sin_angle_mul_dist_of_angle_eq_pi_div_two h).symm
  · have := cos_angle_mul_dist_of_angle_eq_pi_div_two h; rw [← this]
    exact mul_le_of_le_one_left dist_nonneg (cos_le_one _)

/-- Drugače (analogija s senco): kot med premico in njeno projekcijo je najmanjši od kotov s premicami
ravnine. Če je w = p + q, q pravokoten na p in na vektor u ravnine, je ∠(w, p) ≤ ∠(w, u);
čim črta u ne kaže v smer projekcije, je kot z njo večji.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kot-s-projekcijo-najmanjsi
besedilo: »je kot med palico in njeno senco, ne kot med palico in katerokoli črto na tleh. Če bi pri nagnjeni palici meril proti drugi črti, bi dobil večji kot.« -/
theorem kot_s_projekcijo_najmanjsi (p q u : V) (hqp : inner ℝ q p = 0) (hqu : inner ℝ q u = 0)
    (hp : p ≠ 0) (hu : u ≠ 0) :
    InnerProductGeometry.angle (p + q) p ≤ InnerProductGeometry.angle (p + q) u ∧
    (¬ SameRay ℝ p u → InnerProductGeometry.angle (p + q) p < InnerProductGeometry.angle (p + q) u) := by
  have h1 : inner ℝ (p + q) u = inner ℝ p u := by rw [inner_add_left, hqu, add_zero]
  have h2 : inner ℝ (p + q) p = ‖p‖ ^ 2 := by rw [inner_add_left, hqp, add_zero, real_inner_self_eq_norm_sq]
  have hpn : 0 < ‖p‖ := norm_pos_iff.mpr hp; have hun : 0 < ‖u‖ := norm_pos_iff.mpr hu
  have hw : p + q ≠ 0 := fun h => by rw [h, inner_zero_left] at h2; exact (pow_pos hpn 2).ne h2
  have hwn : 0 < ‖p + q‖ := norm_pos_iff.mpr hw
  have e : ‖p‖ ^ 2 * (‖p + q‖ * ‖u‖) = (‖p‖ * ‖u‖) * (‖p + q‖ * ‖p‖) := by ring
  unfold InnerProductGeometry.angle; constructor
  · apply arccos_le_arccos
    rw [h1, h2, div_le_div_iff₀ (by positivity) (by positivity), e]
    exact mul_le_mul_of_nonneg_right (real_inner_le_norm p u) (by positivity)
  · intro hs
    have hlt : inner ℝ p u < ‖p‖ * ‖u‖ := inner_lt_norm_mul_iff_real.2 fun k => hs (sameRay_iff_norm_smul_eq.2 k.symm)
    refine arccos_lt_arccos (abs_le.1 (abs_real_inner_div_norm_mul_norm_le_one _ _)).1 ?_
      (abs_le.1 (abs_real_inner_div_norm_mul_norm_le_one _ _)).2
    rw [h1, h2, div_lt_div_iff₀ (by positivity) (by positivity), e]
    exact mul_lt_mul_of_pos_right hlt (by positivity)
/-- Razlaga 5: kot med premico s smerjo w in njeno projekcijo p = w − (⟪n, w⟫/⟪n, n⟫)·n na ravnino z normalo n je med 0° in 90°;
0° je natanko tedaj, ko je w pravokoten na n (premica je vzporedna z ravnino ali leži v njej), 90° natanko tedaj, ko je w večkratnik n
(premica je pravokotna na ravnino, p = 0).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kot-meje
besedilo: »Leži med $0^\circ$ (premica je vzporedna z ravnino ali leži v njej) in $90^\circ$ (premica je pravokotna na ravnino).« -/
theorem kot_meje (n w p : V) (hn : n ≠ 0) (hw : w ≠ 0) (hp : p = w - (inner ℝ n w / inner ℝ n n) • n) :
    0 ≤ InnerProductGeometry.angle w p ∧ InnerProductGeometry.angle w p ≤ π / 2 ∧
    (InnerProductGeometry.angle w p = 0 ↔ inner ℝ n w = 0) ∧
    (InnerProductGeometry.angle w p = π / 2 ↔ ∃ c : ℝ, w = c • n) := by
  have hN : inner ℝ n n ≠ 0 := inner_self_ne_zero.2 hn
  have np : inner ℝ n p = 0 := by rw [hp, inner_sub_right, inner_smul_right, div_mul_cancel₀ _ hN, sub_self]
  have wp : inner ℝ w p = ‖p‖ ^ 2 := by
    rw [show w = p + (inner ℝ n w / inner ℝ n n) • n by rw [hp]; abel, inner_add_left, inner_smul_left, np, mul_zero, add_zero,
      real_inner_self_eq_norm_sq]
  refine ⟨InnerProductGeometry.angle_nonneg _ _, ?_, ⟨fun h => ?_, fun h => ?_⟩, ?_⟩
  · exact arccos_le_pi_div_two.2 (div_nonneg (by rw [wp]; positivity) (by positivity))
  · obtain ⟨-, r, hr, e⟩ := InnerProductGeometry.angle_eq_zero_iff.1 h
    rw [e, inner_smul_right] at np; exact (mul_eq_zero.1 np).resolve_left hr.ne'
  · rw [hp, h, zero_div, zero_smul, sub_zero]; exact InnerProductGeometry.angle_self hw
  · rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]; constructor
    · intro h; rw [wp, sq_eq_zero_iff, norm_eq_zero] at h
      exact ⟨inner ℝ n w / inner ℝ n n, sub_eq_zero.1 (hp ▸ h)⟩
    · rintro ⟨c, e⟩; rw [e, inner_smul_left, np, mul_zero]
end Splosno
/-- Predpostavke trditve `pravokotni_trikotnik` se dajo izpolniti (trikotnik s katetama 4 in 3). -/
example := pravokotni_trikotnik (X := T 0 0 0) (pravi_kot (T 4 0 0) (T 4 0 3) (T 0 0 0) (by simp [T_sub, inner_k]))
  (T_ne (.inr (.inr (by norm_num)))) (T_ne (.inl (by norm_num)))

/-- Predpostavke trditev `kot_s_projekcijo_najmanjsi` in `kriterij` se dajo izpolniti. -/
example := kot_s_projekcijo_najmanjsi (T 1 0 0) (T 0 0 1) (T 0 1 0) (by simp [inner_k]) (by simp [inner_k])
  (T_ne0 (.inl one_ne_zero)) (T_ne0 (.inr (.inl one_ne_zero)))
example := (kot_s_projekcijo_najmanjsi (T 1 0 0) (T 0 0 1) (T 0 1 0) (by simp [inner_k]) (by simp [inner_k])
  (T_ne0 (.inl one_ne_zero)) (T_ne0 (.inr (.inl one_ne_zero)))).2 (fun h => by
    have k := congrArg (fun v : R3 => v 0) (sameRay_iff_norm_smul_eq.1 h)
    simp at k; exact T_ne0 (.inr (.inl one_ne_zero)) (norm_eq_zero.1 k.symm))
/-- Predpostavke trditve `kot_meje` se dajo izpolniti: premica s smerjo (1, 0, 1) in ravnina z = 0. -/
example := kot_meje (T 0 0 1) (T 1 0 1) _ (T_ne0 (.inr (.inr one_ne_zero))) (T_ne0 (.inl one_ne_zero)) rfl
example := kriterij (T 0 0 1) (T 1 0 0) (T 0 1 0) (by simp [inner_k]) (by simp [inner_k])
section Kot
/-! V tem razdelku je X krajišče daljice XK v ravnini, K zunaj ravnine, N nožišče točke K, l = KX, p = XN,
v = razdalja točke K od ravnine (`Metric.infDist`) in φ = ∠ N X K. -/
variable {K N X n : R3} {k : ℝ}
/-- Razlaga 5: p = l cos φ in p ≤ l.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#projekcija-ni-daljsa
besedilo: »Iz $p = l \cos\varphi$ vidiš, da projekcija ni nikoli daljša od daljice.« -/
theorem projekcija_ni_daljsa (hN : nozisce K N n k) (hX : X ∈ ravnina n k) :
    dist X N = dist K X * cos (∠ N X K) ∧ dist X N ≤ dist K X := by
  have h := cos_angle_mul_dist_of_angle_eq_pi_div_two (nozisce_kot hN hX)
  exact ⟨by rw [mul_comm]; exact h.symm, h ▸ mul_le_of_le_one_left dist_nonneg (cos_le_one _)⟩
/-- Preveri se (2), napačni odgovor »daljša se«: cos φ ≤ 1, zato p = l cos φ ≤ l.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#projekcija-cos-1
besedilo: »Projekcija ni nikoli daljša od daljice, ker je $\cos\varphi \le 1$.« -/
theorem projekcija_cos_1 (hN : nozisce K N n k) (hX : X ∈ ravnina n k) :
    cos (∠ N X K) ≤ 1 ∧ dist X N = dist K X * cos (∠ N X K) ∧ dist X N ≤ dist K X :=
  ⟨cos_le_one _, projekcija_ni_daljsa hN hX⟩
/-- Ponovitev: projekcija meri p = l cos φ.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#projekcija-p
besedilo: »projekcija: $p = l\cos\varphi$ (na pamet)« -/
theorem projekcija_p (hN : nozisce K N n k) (hX : X ∈ ravnina n k) :
    dist X N = dist K X * cos (∠ N X K) := (projekcija_ni_daljsa hN hX).1
/-- Razlaga 5: cos φ = p/l.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#cos-formula
besedilo: »$$\cos\varphi = \frac{p}{l}$$« -/
theorem cos_formula (hN : nozisce K N n k) (hX : X ∈ ravnina n k) :
    cos (∠ N X K) = dist X N / dist K X := cos_angle_of_angle_eq_pi_div_two (nozisce_kot hN hX)
/-- Razlaga 5: sin φ = v/l.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#sin-formula
besedilo: »$$\sin\varphi = \frac{v}{l}$$« -/
theorem sin_formula (hN : nozisce K N n k) (hX : X ∈ ravnina n k) (hK : K ∉ ravnina n k) :
    sin (∠ N X K) = Metric.infDist K (ravnina n k) / dist K X := by
  rw [nozisce_razdalja hN]; exact sin_angle_of_angle_eq_pi_div_two (nozisce_kot hN hX) (.inl fun h => hK (h ▸ hN.1))
/-- Povzetek: sin φ = v/l in cos φ = p/l.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#sin-cos-formula
besedilo: »$$\sin\varphi = \frac{v}{l},\quad \cos\varphi = \frac{p}{l}$$« -/
theorem sin_cos_formula (hN : nozisce K N n k) (hX : X ∈ ravnina n k) (hK : K ∉ ravnina n k) :
    sin (∠ N X K) = Metric.infDist K (ravnina n k) / dist K X ∧
    cos (∠ N X K) = dist X N / dist K X := ⟨sin_formula hN hX hK, cos_formula hN hX⟩
/-- Primer 3, formula: sin φ = v/l (φ je ostri ali pravi kot, torej φ = arcsin(v/l)), nato p = l cos φ.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#sin-nato-p
besedilo: »$\sin\varphi = \dfrac{v}{l}$, nato $p = l\cos\varphi$« -/
theorem sin_nato_p (hN : nozisce K N n k) (hX : X ∈ ravnina n k) (hK : K ∉ ravnina n k) :
    sin (∠ N X K) = Metric.infDist K (ravnina n k) / dist K X ∧
    ∠ N X K = arcsin (Metric.infDist K (ravnina n k) / dist K X) ∧ dist X N = dist K X * cos (∠ N X K) := by
  refine ⟨sin_formula hN hX hK, ?_, projekcija_p hN hX⟩
  rw [← sin_formula hN hX hK, arcsin_sin (by linarith [angle_nonneg N X K, pi_pos])]
  exact angle_le_pi_div_two_of_angle_eq_pi_div_two (nozisce_kot hN hX)
/-- Iz vsakdanjega življenja: globina konice (razdalja od kože) je v = l sin φ.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#globina-konice
besedilo: »Globino konice izračunaš kot $v = l\sin\varphi$.« -/
theorem globina_konice (hN : nozisce K N n k) (hX : X ∈ ravnina n k) (hK : K ∉ ravnina n k) :
    Metric.infDist K (ravnina n k) = dist K X * sin (∠ N X K) := by
  have hl : dist K X ≠ 0 := dist_ne_zero.2 fun h => hK (h ▸ hX)
  rw [sin_formula hN hX hK, mul_div_cancel₀ _ hl]
/-- Razlaga 5 in Povzetek: tan φ = v/p, če je p ≠ 0 (premica ni pravokotna na ravnino, φ ≠ 90°).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#tan-formula
besedilo: »$$\tan\varphi = \frac{v}{p}$$« -/
theorem tan_formula (hN : nozisce K N n k) (hX : X ∈ ravnina n k) (_hp : X ≠ N) :
    tan (∠ N X K) = Metric.infDist K (ravnina n k) / dist X N := by
  rw [nozisce_razdalja hN]; exact tan_angle_of_angle_eq_pi_div_two (nozisce_kot hN hX)
/-- Ponovitev: vse tri formule (tangens za p ≠ 0).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#tri-formule
besedilo: »daljica $l$, projekcija $p$, razdalja $v$ krajišča od ravnine: $\sin\varphi = \frac{v}{l}$, $\cos\varphi = \frac{p}{l}$, $\tan\varphi = \frac{v}{p}$ (na pamet)« -/
theorem tri_formule (hN : nozisce K N n k) (hX : X ∈ ravnina n k) (hK : K ∉ ravnina n k) (hp : X ≠ N) :
    sin (∠ N X K) = Metric.infDist K (ravnina n k) / dist K X ∧
    cos (∠ N X K) = dist X N / dist K X ∧ tan (∠ N X K) = Metric.infDist K (ravnina n k) / dist X N :=
  ⟨sin_formula hN hX hK, cos_formula hN hX, tan_formula hN hX hp⟩
end Kot
/-- Točke za izpolnljivost formul: X = (0,0,0) v ravnini z = 0, K = (4,0,3) ne, N = (4,0,0).
pomozno -/
theorem podatki_kot : T 0 0 0 ∈ ravnina (T 0 0 1) 0 ∧ T 4 0 3 ∉ ravnina (T 0 0 1) 0 ∧ T 0 0 0 ≠ T 4 0 0 :=
  ⟨by simp [ravnina, inner_k], by simp [ravnina, inner_k], T_ne (.inl (by norm_num))⟩

/-- Predpostavke formul iz razdelka `Kot` se dajo izpolniti. -/
example := And.intro (projekcija_ni_daljsa (nozisce_z 4 0 3) podatki_kot.1) (projekcija_cos_1 (nozisce_z 4 0 3) podatki_kot.1)
example := And.intro (projekcija_p (nozisce_z 4 0 3) podatki_kot.1) (cos_formula (nozisce_z 4 0 3) podatki_kot.1)
example := And.intro (sin_formula (nozisce_z 4 0 3) podatki_kot.1 podatki_kot.2.1)
  (sin_cos_formula (nozisce_z 4 0 3) podatki_kot.1 podatki_kot.2.1)
example := And.intro (sin_nato_p (nozisce_z 4 0 3) podatki_kot.1 podatki_kot.2.1)
  (globina_konice (nozisce_z 4 0 3) podatki_kot.1 podatki_kot.2.1)
example := And.intro (tan_formula (nozisce_z 4 0 3) podatki_kot.1 podatki_kot.2.2)
  (tri_formule (nozisce_z 4 0 3) podatki_kot.1 podatki_kot.2.1 podatki_kot.2.2)

/-- Pogoste napake (4): daljica KL s projekcijama krajišč K', L' na ravnino ⟪n, X⟫ = k (n ≠ 0). Vedno je p = l cos φ
(φ = kot med KL in K'L'); p = l natanko tedaj, ko je daljica vzporedna z ravnino (⟪n, K − L⟫ = 0), sicer je p < l;
projekcija je točka natanko tedaj, ko je φ = 90° oziroma je KL vzporedna z normalo.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#projekcija-enako-dolga
besedilo: »Velja le za daljico, vzporedno z ravnino. Sicer je $p = l\cos\varphi$ krajša, pri $90^\circ$ je le točka.« -/
theorem projekcija_enako_dolga {K L K' L' n : R3} {k : ℝ} (hn : n ≠ 0) (hKL : K ≠ L) (hK : nozisce K K' n k)
    (hL : nozisce L L' n k) :
    dist K' L' = dist K L * cos (InnerProductGeometry.angle (K - L) (K' - L')) ∧
    (dist K' L' = dist K L ↔ inner ℝ n (K - L) = 0) ∧ (inner ℝ n (K - L) ≠ 0 → dist K' L' < dist K L) ∧
    (K' = L' ↔ InnerProductGeometry.angle (K - L) (K' - L') = π / 2) ∧ (K' = L' ↔ ∃ c : ℝ, K - L = c • n) := by
  obtain ⟨a, ha⟩ := nozisce_smer hn hK; obtain ⟨b, hb⟩ := nozisce_smer hn hL
  have hv : K - L = (K' - L') + (a - b) • n := by rw [sub_smul, ← ha, ← hb]; abel
  have hp : inner ℝ n (K' - L') = 0 := razlika hK.1 hL.1
  have hp' : inner ℝ (K' - L') n = 0 := by rw [real_inner_comm]; exact hp
  have hn0 : 0 < ‖n‖ := norm_pos_iff.2 hn; have hl : 0 < ‖K - L‖ := norm_pos_iff.2 (sub_ne_zero.2 hKL)
  have i1 : inner ℝ n (K - L) = (a - b) * ‖n‖ ^ 2 := by
    rw [hv, inner_add_right, hp, inner_smul_right, real_inner_self_eq_norm_sq, zero_add]
  have i2 : inner ℝ (K - L) (K' - L') = ‖K' - L'‖ ^ 2 := by
    rw [hv, inner_add_left, inner_smul_left, hp, real_inner_self_eq_norm_sq]; simp
  have i3 : ‖K - L‖ ^ 2 = ‖K' - L'‖ ^ 2 + ((a - b) * ‖n‖) ^ 2 := by
    rw [hv, norm_add_sq_real, inner_smul_right, hp', norm_smul, Real.norm_eq_abs, mul_pow, sq_abs, mul_pow]; ring
  have h0 : inner ℝ n (K - L) = 0 ↔ (a - b) * ‖n‖ = 0 := by rw [i1, sq, ← mul_assoc, mul_eq_zero_iff_right hn0.ne']
  have hlt : inner ℝ n (K - L) ≠ 0 → ‖K' - L'‖ < ‖K - L‖ := fun h =>
    lt_of_pow_lt_pow_left₀ 2 hl.le (by rw [i3]; have := pow_pos (abs_pos.2 (mt h0.2 h)) 2; rw [sq_abs] at this; linarith)
  simp only [dist_eq_norm]
  refine ⟨?_, ⟨fun h => ?_, fun h => ?_⟩, hlt, ?_, ⟨fun h => ⟨a - b, by rw [hv, h, sub_self, zero_add]⟩, ?_⟩⟩
  · rw [InnerProductGeometry.cos_angle, i2]; rcases eq_or_ne ‖K' - L'‖ 0 with h | h
    · simp [h]
    · field_simp
  · by_contra hc; exact (hlt hc).ne h
  · rw [h0.1 h] at i3; exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 (by linarith)
  · rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, i2]; simp [sub_eq_zero]
  · rintro ⟨c, hc⟩; have : inner ℝ (K - L) (K' - L') = 0 := by rw [hc, inner_smul_left, hp, mul_zero]
    rw [i2] at this; exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this))
/-- Predpostavke trditve `projekcija_enako_dolga` se dajo izpolniti (K = (4,0,3), L = (0,0,0)). -/
example := (projekcija_enako_dolga (T_ne0 (.inr (.inr one_ne_zero))) (T_ne (.inl four_ne_zero)) (nozisce_z 4 0 3)
  (nozisce_z 0 0 0)).2.2.1 (by simp [inner_k])

/-- Preveri se (2): projekcija p(φ) = l cos φ se pri dviganju (φ od 0° do 90°) strogo krajša, pri 0°
je enaka l, v navpični legi je 0 (točka); nikoli ni daljša od l.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#projekcija-se-krajsa
besedilo: »$p = l\cos\varphi$: ko kot narašča od $0^\circ$ do $90^\circ$, kosinus pade z $1$ na $0$. Navpična noga je pravokotna na ležišče, zato je njena projekcija ena točka.« -/
theorem projekcija_se_krajsa (l : ℝ) (hl : 0 < l) :
    StrictAntiOn (fun φ => l * cos φ) (Set.Icc 0 (π / 2)) ∧ l * cos 0 = l ∧ l * cos (π / 2) = 0 ∧
    ∀ φ, l * cos φ ≤ l := by
  refine ⟨?_, by simp, by simp, fun φ => mul_le_of_le_one_right hl.le (cos_le_one φ)⟩
  intro x hx y hy hxy
  have := strictAntiOn_cos ⟨hx.1, by linarith [hx.2, pi_pos]⟩ ⟨hy.1, by linarith [hy.2, pi_pos]⟩ hxy
  simpa using mul_lt_mul_of_pos_left this hl

/-! ## Kot med telesno diagonalo kvadra in osnovno ploskvijo -/
/-- Preveri se (2), napačni odgovor »ostane enako dolga«: za nogo dolžine l > 0 je l cos φ = l samo pri φ = 0 (noga
vzporedna z ležiščem), za 0 < φ ≤ 90° je projekcija krajša.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#projekcija-dviganje
besedilo: »Enako dolga je projekcija le, dokler noga leži vzporedno z ležiščem. Ko se dviga, je $p = l\cos\varphi$ krajša.« -/
theorem projekcija_dviganje {l φ : ℝ} (hl : 0 < l) (h0 : 0 ≤ φ) (h1 : φ ≤ π / 2) :
    (l * cos φ = l ↔ φ = 0) ∧ (0 < φ → l * cos φ < l) := by
  have h : 0 < φ → l * cos φ < l := fun h => by
    simpa using (projekcija_se_krajsa l hl).1 ⟨le_rfl, by positivity⟩ ⟨h0, h1⟩ h
  exact ⟨⟨fun e => (h0.eq_or_lt.resolve_right fun hφ => (h hφ).ne e).symm, fun e => by simp [e]⟩, h⟩
/-- Predpostavke trditve `projekcija_dviganje` se dajo izpolniti (φ = 1 radian). -/
example := (projekcija_dviganje one_pos zero_le_one (by linarith [pi_gt_three])).2 one_pos

/-- Telesna diagonala kvadra a × b × c: pravi kot pri C, AC = √(a² + b²), AG = √(a² + b² + c²) in
φ = ∠ C A G = arctan(c / √(a² + b²)).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kot-kvader
besedilo: »$d = \sqrt{a^2 + b^2}$, $\tan\varphi = \dfrac{c}{d}$« -/
theorem kot_kvader (a b c : ℝ) (ha : 0 < a) (hc : 0 < c) :
    ∠ (G a b c) (C a b c) (A a b c) = π / 2 ∧ dist (A a b c) (C a b c) = √(a^2 + b^2) ∧
    dist (A a b c) (G a b c) = √(a^2 + b^2 + c^2) ∧ dist (G a b c) (C a b c) = c ∧
    ∠ (C a b c) (A a b c) (G a b c) = arctan (c / √(a^2 + b^2)) := by
  have hr : ∠ (G a b c) (C a b c) (A a b c) = π / 2 := pravi_kot _ _ _ (by simp [G, C, A, T_sub, inner_k])
  have dAC : dist (A a b c) (C a b c) = √(a^2 + b^2) := by simp [A, C, dist_T]
  have dGC : dist (G a b c) (C a b c) = c := by simp [G, C, dist_T, Real.sqrt_sq hc.le]
  refine ⟨hr, dAC, by simp [A, G, dist_T], dGC, ?_⟩
  rw [angle_eq_arctan_of_angle_eq_pi_div_two hr ?_, dGC, dAC]
  intro h; have := congrFun (congrArg (⇑) h) 0; simp [A, C] at this; exact ha.ne this

/-- Razlaga 5 (premisli), Povzetek, Ustno vprašanje 3, Primer 2 (korak 6): pri kocki z robom a je
projekcija AG diagonala AC = a√2 in tan φ = a/(a√2) = 1/√2; kot je za vsak rob enak arctan(1/√2).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kocka-kot
besedilo: »Zgornje krajišče telesne diagonale se pravokotno projicira v oglišče pod njim, zato je projekcija telesne diagonale ploskovna diagonala dolžine $a\sqrt{2}$. Telesna diagonala, njena projekcija in navpični rob dolžine $a$ tvorijo pravokotni trikotnik s pravim kotom ob nožišču. Kot med diagonalo in ravnino je kot med diagonalo in projekcijo, zato je $\tan\varphi = \frac{a}{a\sqrt{2}} = \frac{1}{\sqrt{2}}$. Rob $a$ se pokrajša, zato je kot pri vsaki kocki enak« -/
theorem kocka_kot (a : ℝ) (ha : 0 < a) :
    dist (A a a a) (C a a a) = a * √2 ∧ ∠ (C a a a) (A a a a) (G a a a) = arctan (1 / √2) := by
  have hs : √(a^2 + a^2) = a * √2 := koren a 2 ha.le (by ring)
  obtain ⟨-, h1, -, -, h2⟩ := kot_kvader a a a ha ha; refine ⟨h1.trans hs, ?_⟩; rw [h2, hs]; congr 1; field_simp

/-- Primer 2, formula: C je projekcija oglišča G na ABCD, AC = d = a√2 in tan φ = a/d.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#kocka-tan
besedilo: »Projekcija telesne diagonale je ploskovna diagonala $d = a\sqrt{2}$; $\tan\varphi = \dfrac{a}{d}$« -/
theorem kocka_tan (a : ℝ) (ha : 0 < a) : nozisce (G a a a) (C a a a) (T 0 0 1) 0 ∧ dist (A a a a) (C a a a) = a * √2 ∧
    dist (G a a a) (C a a a) = a ∧ tan (∠ (C a a a) (A a a a) (G a a a)) = a / dist (A a a a) (C a a a) := by
  obtain ⟨-, h1, -, h3, h2⟩ := kot_kvader a a a ha ha
  exact ⟨nozisce_z a a a, (kocka_kot a ha).1, h3, by rw [h2, tan_arctan, h1]⟩
/-- Predpostavke trditve `kocka_tan` se dajo izpolniti. -/
example := kocka_tan 6 (by norm_num)

/-- Razlaga 5, premisli: AF je bolj strma od AG (tan 45° = 1 > 1/√2, torej ∠ B A F > ∠ C A G).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#af-bolj-strma
besedilo: »Pri $AF$ je $\tan\varphi = 1$, torej $45^\circ$; pri $AG$ je kot manjši, okoli $35^\circ$ (Primer 2).« -/
theorem AF_bolj_strma (a : ℝ) (ha : 0 < a) :
    ∠ (C a a a) (A a a a) (G a a a) < ∠ (F a a a) (A a a a) (B a a a) := by
  rw [(kocka_kot a ha).2, (AF_45 a ha).2, ← arctan_one]; apply arctan_strictMono; rw [div_lt_one (by positivity)]
  exact (sqrt2_meje).1.trans' (by norm_num)

/-- Primer 2 (a = 6): C je projekcija G, pravi kot pri C, d = 6√2 ≈ 8,49,
tan φ = 6/(6√2) = 1/√2 ≈ 0,707, φ ≈ 35,26°; D = √(72 + 36) = 6√3 ≈ 10,39, sin φ = 6/(6√3) ≈ 0,577.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer2
besedilo: »Pravokotna projekcija točke $G$ na $ABCD$ je $C$, ker je $CG \perp ABCD$. Projekcija diagonale $AG$ je $AC$. 2. Trikotnik $ACG$ ima pravi kot pri $C$. Narišemo ga v pravi velikosti: 3. Ploskovna diagonala: $d = 6\sqrt{2} \approx 8{,}49\,\mathrm{cm}$. 4. $\tan\varphi = \dfrac{6}{6\sqrt{2}} = \dfrac{1}{\sqrt{2}} \approx 0{,}707$, zato $\varphi \approx 35{,}26^\circ$. 5. Za preizkus: telesna diagonala $AG$ meri $D = \sqrt{d^2 + a^2} = \sqrt{72 + 36} = 6\sqrt{3} \approx 10{,}39\,\mathrm{cm}$ in $\sin\varphi = \dfrac{6}{6\sqrt{3}} \approx 0{,}577$« -/
theorem primer2 :
    nozisce (G 6 6 6) (C 6 6 6) (T 0 0 1) 0 ∧ ∠ (G 6 6 6) (C 6 6 6) (A 6 6 6) = π / 2 ∧
    dist (A 6 6 6) (C 6 6 6) = 6 * √2 ∧ |6 * √2 - 8.49| < 0.005 ∧
    tan (∠ (C 6 6 6) (A 6 6 6) (G 6 6 6)) = 6 / (6 * √2) ∧ (6 : ℝ) / (6 * √2) = 1 / √2 ∧
    |1 / √2 - 0.707| < 0.0005 ∧
    dist (A 6 6 6) (G 6 6 6) = √(72 + 36) ∧ √(72 + 36) = 6 * √3 ∧ |6 * √3 - 10.39| < 0.005 ∧
    sin (∠ (C 6 6 6) (A 6 6 6) (G 6 6 6)) = 6 / (6 * √3) ∧ |6 / (6 * √3) - 0.577| < 0.0005 := by
  obtain ⟨s1, s2⟩ := sqrt2_meje; obtain ⟨t1, t2⟩ := sqrt3_meje
  obtain ⟨hr, dAC, dAG, dGC, hk⟩ := kot_kvader 6 6 6 (by norm_num) (by norm_num)
  have dAC' : dist (A 6 6 6) (C 6 6 6) = 6 * √2 := by rw [dAC, koren 6 2 (by norm_num) (by norm_num)]
  have h108 : √(72 + 36 : ℝ) = 6 * √3 := koren 6 3 (by norm_num) (by norm_num)
  have dAG' : dist (A 6 6 6) (G 6 6 6) = √(72 + 36) := by rw [dAG]; norm_num
  refine ⟨by simpa [G, C] using nozisce_z 6 6 6, hr, dAC', ?_, ?_, ?_, ?_, dAG', h108, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> nlinarith
  · rw [tan_angle_of_angle_eq_pi_div_two hr, dGC, dAC']
  · field_simp
  · rw [show 1 / √2 = √2 / 2 by rw [div_eq_div_iff (by positivity) two_ne_zero]; norm_num, abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> nlinarith
  · rw [sin_angle_of_angle_eq_pi_div_two hr (Or.inl ?_), dGC, dist_comm (G 6 6 6), dAG', h108]
    intro h; have := congrFun (congrArg (⇑) h) 2; simp [G, C] at this
  · rw [show 6 / (6 * √3) = √3 / 3 by rw [div_eq_div_iff (by positivity) three_ne_zero, mul_left_comm √3]; norm_num,
      abs_lt]; constructor <;> linarith

/-- Primer 2 (korak 3): ploskovna diagonala kocke z robom 6 je d = 6√2 ≈ 8,49 cm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer2-d
besedilo: »Ploskovna diagonala: $d = 6\sqrt{2} \approx 8{,}49\,\mathrm{cm}$.« -/
theorem primer2_d : dist (A 6 6 6) (C 6 6 6) = 6 * √2 ∧ |6 * √2 - 8.49| < 0.005 := ⟨primer2.2.2.1, primer2.2.2.2.1⟩
/-- Natančnejša meja: arctan(1/√2) · 180/π ≈ 35,2644 (na 0,0005).
pomozno -/
theorem arctan_35_2644 : |arctan (1 / √2) * 180 / π - 35.2644| < 0.0005 := by
  obtain ⟨hs, hs2⟩ := sqrt2_meje
  exact arctan_stopinje (q₁ := 1/1.41421357) (q₂ := 1/1.41421356) ((35.2644 - 0.0005) * 3.141593 / 180)
    ((35.2644 + 0.0005) * 3.141592 / 180) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num)
    (by norm_num) (one_div_le_one_div_of_le (by positivity) hs2.le)
    (one_div_le_one_div_of_le (by norm_num) hs.le)
    (by norm_num) (by norm_num [cSp]) (by norm_num [cZg]) (by norm_num [sZg, cSp]) (by norm_num [sSp, cZg])

/-- Primer 2 (korak 4), Povzetek, RAČUN: arctan(1/√2) · 180/π ≈ 35,26 (φ ≈ 35,26°).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#arctan-35-26
besedilo: »$\tan\varphi = \dfrac{6}{6\sqrt{2}} = \dfrac{1}{\sqrt{2}} \approx 0{,}707$, zato $\varphi \approx 35{,}26^\circ$.« -/
theorem arctan_35_26 : |arctan (1 / √2) * 180 / π - 35.26| < 0.005 := by
  have h := arctan_35_2644; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]
/-- Natančnejša meja: arcsin(1/√3) · 180/π ≈ 35,2644 (na 0,0005).
pomozno -/
theorem arcsin_35_2644 : |arcsin (1 / √3) * 180 / π - 35.2644| < 0.0005 := by
  obtain ⟨t1, t2⟩ := sqrt3_meje
  exact arcsin_stopinje (y₁ := 1/1.73205081) (y₂ := 1/1.73205080) ((35.2644 - 0.0005) * 3.141593 / 180)
    ((35.2644 + 0.0005) * 3.141592 / 180) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num)
    (by norm_num) (one_div_le_one_div_of_le (by positivity) t2.le)
    (one_div_le_one_div_of_le (by norm_num) t1.le)
    (by rw [div_le_one (by positivity)]; linarith) (by norm_num [sZg]) (by norm_num [sSp])

/-- Primer 2 (korak 5), RAČUN: φ = arcsin(1/√3) ≈ 35,26°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#arcsin-35-26
besedilo: »$\sin\varphi = \dfrac{6}{6\sqrt{3}} \approx 0{,}577$, kar spet da $35{,}26^\circ$.« -/
theorem arcsin_35_26 : |arcsin (1 / √3) * 180 / π - 35.26| < 0.005 := by
  have h := arcsin_35_2644; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-- Primer 2: kot je pri a = 6 enak ∠ C A G = arctan(1/√2) ≈ 35,26° in ≈ 35°16′ (|φ − 35 16/60| < 1/120).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer2-kot
besedilo: »telesna diagonala oklepa z osnovno ploskvijo kot približno $35{,}26^\circ$ ($35^\circ 16'$).« -/
theorem primer2_kot :
    |∠ (C 6 6 6) (A 6 6 6) (G 6 6 6) * 180 / π - 35.26| < 0.005 ∧
    |∠ (C 6 6 6) (A 6 6 6) (G 6 6 6) * 180 / π - (35 + 16 / 60)| < 1 / 120 := by
  rw [(kocka_kot 6 (by norm_num)).2]
  have h := arctan_35_2644; simp only [abs_lt] at h ⊢
  exact ⟨⟨by linarith [h.1], by linarith [h.2]⟩, ⟨by linarith [h.1], by linarith [h.2]⟩⟩
/-- Pravokotni trikotnik X = (0,0,0), N = (8√3, 0, 0), K = (8√3, 0, −8) s hipotenuzo 16 in kateto 8.
pomozno -/
theorem igla_podatki : ∠ (T (8 * √3) 0 (-8)) (T (8 * √3) 0 0) (T 0 0 0) = π / 2 ∧
    dist (T (8 * √3) 0 (-8)) (T 0 0 0) = 16 ∧ dist (T (8 * √3) 0 (-8)) (T (8 * √3) 0 0) = 8 := by
  refine ⟨pravi_kot _ _ _ (by simp [T_sub, inner_k]), ?_, by rw [dist_T]; norm_num⟩
  rw [dist_T, show (8 * √3 - 0) ^ 2 + (0 - 0) ^ 2 + (-8 - 0) ^ 2 = (16:ℝ) ^ 2 by
    ring_nf; rw [Real.sq_sqrt (by norm_num)]; norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 3: igla l = 16 mm, globina v = 8 mm (pravi kot pri nožišču N). Tedaj sin φ = 8/16 = 0,5,
φ = 30° in projekcija p = 16 cos 30° = 8√3 ≈ 13,86 ≈ 13,9 mm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer3
besedilo: »$\sin\varphi = \dfrac{8}{16} = 0{,}5$, torej $\varphi = 30^\circ$. 3. Projekcija igle: $p = 16 \cos 30^\circ \approx 13{,}86\,\mathrm{mm}$. 4. Odgovor: iglo mora zabosti pod kotom $30^\circ$; točka nad konico je približno $13{,}9\,\mathrm{mm}$ od vbodne točke.« -/
theorem primer3 {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {X N K : P} (h : ∠ K N X = π / 2) (hl : dist K X = 16)
    (hv : dist K N = 8) :
    sin (∠ N X K) = 8 / 16 ∧ (8 / 16 : ℝ) = 0.5 ∧ ∠ N X K = π / 6 ∧
    dist X N = 16 * cos (30 * π / 180) ∧ 16 * cos (30 * π / 180) = 8 * √3 ∧
    |8 * √3 - 13.86| < 0.005 ∧ |8 * √3 - 13.9| < 0.05 := by
  have hK : K ≠ N := by intro e; rw [e, dist_self] at hv; norm_num at hv
  have hX : X ≠ N := by intro e; rw [e, hv] at hl; norm_num at hl
  obtain ⟨hs, -, -, hp, -, -, h0, h1⟩ := pravokotni_trikotnik h hK hX; rw [hv, hl] at hs
  have hφ : ∠ N X K = π / 6 := by
    rw [← arcsin_sin (x := ∠ N X K) (by linarith [pi_pos]) h1, hs, show (8:ℝ) / 16 = 1 / 2 by norm_num, ← sin_pi_div_six,
      arcsin_sin (by linarith [pi_pos]) (by linarith [pi_pos])]
  have h30 : (30 : ℝ) * π / 180 = π / 6 := by ring
  obtain ⟨t1, t2⟩ := sqrt3_meje; refine ⟨hs, by norm_num, hφ, ?_, ?_, ?_, ?_⟩
  · rw [hp, hl, hφ, h30]
  · rw [h30, cos_pi_div_six]; ring
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Predpostavke trditve `primer3` se dajo izpolniti: X = (0,0,0), N = (8√3, 0, 0), K = (8√3, 0, −8). -/
example := primer3 (X := T 0 0 0) igla_podatki.1 igla_podatki.2.1 igla_podatki.2.2

/-- Primer 3 (korak 2) v prostoru: konica K je 8 mm od kože (ravnina), igla KX meri 16 mm, X je na koži, N je projekcija
konice. Tedaj je sin φ = 8/16 = 0,5 in φ = 30°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer3-kot
besedilo: »$\sin\varphi = \dfrac{8}{16} = 0{,}5$, torej $\varphi = 30^\circ$.« -/
theorem primer3_kot {K N X n : R3} {k : ℝ} (hN : nozisce K N n k) (hX : X ∈ ravnina n k) (hl : dist K X = 16)
    (hv : Metric.infDist K (ravnina n k) = 8) :
    sin (∠ N X K) = 8 / 16 ∧ (8 / 16 : ℝ) = 0.5 ∧ ∠ N X K = 30 * π / 180 := by
  obtain ⟨h1, h2, h3, -⟩ := primer3 (nozisce_kot hN hX) hl ((nozisce_razdalja hN).symm.trans hv)
  exact ⟨h1, h2, h3.trans (by ring)⟩
/-- Predpostavke trditve `primer3_kot` se dajo izpolniti. -/
example := primer3_kot (nozisce_z (8 * √3) 0 (-8)) podatki_kot.1 igla_podatki.2.1
  ((nozisce_razdalja (nozisce_z _ _ _)).trans igla_podatki.2.2)

/-- Primer 4: kvader 3 × 4 × c (c > 0): d = √(9 + 16) = 5 in kot 60° med telesno diagonalo in osnovno
ploskvijo velja natanko tedaj, ko je c = d·tan 60° = 5√3 ≈ 8,66 cm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer4
besedilo: »$c = d\tan 60^\circ = 5\sqrt{3} \approx 8{,}66\,\mathrm{cm}$« -/
theorem primer4 (c : ℝ) (hc : 0 < c) :
    dist (A 3 4 c) (C 3 4 c) = √(9 + 16) ∧ √(9 + 16 : ℝ) = 5 ∧
    (∠ (C 3 4 c) (A 3 4 c) (G 3 4 c) = 60 * π / 180 ↔ c = 5 * √3) ∧ |5 * √3 - 8.66| < 0.005 := by
  obtain ⟨-, dAC, -, -, hk⟩ := kot_kvader 3 4 c (by norm_num) hc
  have h5 : √(9 + 16 : ℝ) = 5 := by rw [show (9 + 16 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h5' : √((3:ℝ) ^ 2 + 4 ^ 2) = 5 := by norm_num [← h5]
  obtain ⟨t1, t2⟩ := sqrt3_meje; refine ⟨by rw [dAC]; norm_num, h5, ?_, by rw [abs_lt]; constructor <;> linarith⟩
  rw [hk, h5', show (60 : ℝ) * π / 180 = π / 3 by ring]; constructor
  · intro h; have := congrArg tan h; rw [tan_arctan, tan_pi_div_three] at this; linarith [this]
  · intro h; rw [h, show 5 * √3 / 5 = √3 by ring, arctan_sqrt_three]

/-- Primer 4 (koraka 1 in 2): projekcija telesne diagonale AG kvadra 3 × 4 × c je AC, d = AC = √(9 + 16) = 5 cm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer4-d
besedilo: »$d = \sqrt{9 + 16} = 5\,\mathrm{cm}$.« -/
theorem primer4_d (c : ℝ) : nozisce (G 3 4 c) (C 3 4 c) (T 0 0 1) 0 ∧
    dist (A 3 4 c) (C 3 4 c) = √(9 + 16) ∧ √(9 + 16 : ℝ) = 5 :=
  ⟨nozisce_z 3 4 c, by simp only [A, C, dist_T]; norm_num, by
    rw [show (9 + 16 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩

/-- RAČUN: 5·tan 60° ≈ 8,66 (premisli v primeru 4).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#racun-5tan60
besedilo: »$c = d\tan 60^\circ = 5\sqrt{3} \approx 8{,}66\,\mathrm{cm}$.« -/
theorem racun_5tan60 : |5 * tan (60 * π / 180) - 8.66| < 0.005 := by
  rw [show (60 : ℝ) * π / 180 = π / 3 by ring, tan_pi_div_three]
  obtain ⟨t1, t2⟩ := sqrt3_meje; rw [abs_lt]; constructor <;> linarith

/-! ## Primer 1: lege na kocki -/
/-- Primer 1 (a): EH ∥ AD in AD ∥ BC (iste smeri), EH in BC sta vzporedni in ležita v ravnini BCHE
(x + z = a).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer1a
besedilo: »(a) $EH \parallel AD$ in $AD \parallel BC$, torej $EH \parallel BC$: premici sta vzporedni. Obe ležita v ravnini $BCHE$.« -/
theorem primer1a (a : ℝ) (ha : 0 < a) :
    H a a a - E a a a = D a a a - A a a a ∧ D a a a - A a a a = C a a a - B a a a ∧
    vzporedni (premica (E a a a) (H a a a)) (premica (B a a a) (C a a a)) ∧
    premica (E a a a) (H a a a) ⊆ ravnina (T 1 0 1) a ∧ premica (B a a a) (C a a a) ⊆ ravnina (T 1 0 1) a := by
  have r1 : premica (E a a a) (H a a a) ⊆ ravnina (T 1 0 1) a := by rintro X ⟨t, rfl⟩; simp [ravnina, inner_k, E, H]
  have r2 : premica (B a a a) (C a a a) ⊆ ravnina (T 1 0 1) a := by rintro X ⟨t, rfl⟩; simp [ravnina, inner_k, B, C]
  refine ⟨by simp [H, E, D, A, T_sub], by simp [D, A, C, B, T_sub],
    vzporedni_smer 1 (by simp [E, H, B, C, T_sub]) (T_ne0 (by simp [E, H, B, ha.ne'])), r1, r2⟩

/-- Primer 1 (b): EH in CG sta pravokotni mimobežnici (CG ∥ DH, DH ⊥ EH).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer1b
besedilo: »Skupne točke ni, smeri sta različni: mimobežni. Ker $CG \parallel DH$ in $DH \perp EH$, sta pravokotni mimobežnici.« -/
theorem primer1b (a : ℝ) (ha : 0 < a) :
    mimobezni (premica (E a a a) (H a a a)) (premica (C a a a) (G a a a)) ∧
    G a a a - C a a a = H a a a - D a a a ∧ inner ℝ (H a a a - D a a a) (H a a a - E a a a) = 0 ∧
    inner ℝ (H a a a - E a a a) (G a a a - C a a a) = 0 := by
  refine ⟨mimobezni_of_det _ _ _ _ ?_, by simp [G, C, H, D, T_sub], by simp [inner_k, H, D, E],
    by simp [inner_k, H, E, G, C]⟩
  simp [det3, E, H, C, G, ha.ne']

/-- Primer 1 (c): vse točke EG so za a nad ABCD, EG ravnine ne doseže (vzporedna z ravnino).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer1c
besedilo: »(c) Vse točke $EG$ so za rob $a$ nad ploskvijo $ABCD$, zato $EG$ ravnine $ABCD$ ne doseže: premica je vzporedna z ravnino.« -/
theorem primer1c (a : ℝ) (ha : 0 < a) :
    (∀ X ∈ premica (E a a a) (G a a a), X 2 = a) ∧ Disjoint (premica (E a a a) (G a a a)) osnovna := by
  have h : ∀ X ∈ premica (E a a a) (G a a a), X 2 = a := by rintro X ⟨t, rfl⟩; simp [E, G]
  refine ⟨h, Set.disjoint_left.2 fun X hX hO => ?_⟩
  rw [mem_osnovna, h X hX] at hO; exact ha.ne' hO

/-- Primer 1 (d): ploskvi ABFE (y = 0) in DCGH (y = a) sta vzporedni ravnini (brez skupne točke).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#primer1d
besedilo: »(d) Ploskvi sta nasprotni ploskvi kocke: ravnini sta vzporedni.« -/
theorem primer1d (a : ℝ) (ha : 0 < a) :
    A a a a ∈ ravnina (T 0 1 0) 0 ∧ B a a a ∈ ravnina (T 0 1 0) 0 ∧ F a a a ∈ ravnina (T 0 1 0) 0 ∧
    E a a a ∈ ravnina (T 0 1 0) 0 ∧ D a a a ∈ ravnina (T 0 1 0) a ∧ C a a a ∈ ravnina (T 0 1 0) a ∧
    G a a a ∈ ravnina (T 0 1 0) a ∧ H a a a ∈ ravnina (T 0 1 0) a ∧
    Disjoint (ravnina (T 0 1 0) 0) (ravnina (T 0 1 0) a) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp [ravnina, inner_k, A, B, C, D, E, F, G, H]
  rw [Set.disjoint_left]; intro X h1 h2; simp only [Set.mem_ofPred_eq] at h1 h2; rw [h1] at h2; exact ha.ne h2

/-! ## Pogoste napake -/
/-- Pogoste napake (3), Pazi na: kdor vzame za projekcijo rob AB, dobi tan φ = 1, torej 45°, kar ni pravi
kot arctan(1/√2).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#napacna-projekcija
besedilo: »Pri kotu med $AG$ in $ABCD$ marsikdo vzame rob $AB$ namesto diagonale $AC$ in dobi $\tan\varphi = 1$, torej $45^\circ$.« -/
theorem napacna_projekcija : arctan 1 = π / 4 ∧ arctan 1 ≠ arctan (1 / √2) := by
  refine ⟨arctan_one, fun h => ?_⟩
  have := arctan_injective h; obtain ⟨s1, -⟩ := sqrt2_meje; rw [eq_div_iff (by positivity)] at this
  linarith

/-! ## Preveri se -/
/-- Preveri se (4): omarica 6 × 8 × 10 dm: diagonala osnovne ploskve √(36 + 64) = 10 dm, tan φ = 10/10 = 1,
φ = 45°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#omarica
besedilo: »Diagonala osnovne ploskve je $\sqrt{6^2 + 8^2} = 10\,\mathrm{dm}$, enako kot višina. Zato je $\tan\varphi = \frac{10}{10} = 1$ in $\varphi = 45^\circ$.« -/
theorem omarica :
    dist (A 6 8 10) (C 6 8 10) = √(36 + 64) ∧ √(36 + 64 : ℝ) = 10 ∧
    ∠ (C 6 8 10) (A 6 8 10) (G 6 8 10) = arctan (10 / 10) ∧
    ∠ (C 6 8 10) (A 6 8 10) (G 6 8 10) * 180 / π = 45 := by
  obtain ⟨-, dAC, -, -, hk⟩ := kot_kvader 6 8 10 (by norm_num) (by norm_num)
  have h10 : √(36 + 64 : ℝ) = 10 := by rw [show (36 + 64 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h10' : √((6:ℝ) ^ 2 + 8 ^ 2) = 10 := by norm_num [← h10]
  refine ⟨by rw [dAC]; norm_num, h10, by rw [hk, h10'], ?_⟩
  rw [hk, h10', div_self (by norm_num), arctan_one]
  field_simp; ring

/-- Preveri se (4), napačna odgovora: arctan(10/8) ≈ 51,3° in arctan(10/6) ≈ 59,0°; prava projekcija meri 10, kot 45°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#omarica-napacni
besedilo: »Za projekcijo si vzel rob $8\,\mathrm{dm}$. Projekcija diagonale je diagonala osnovne ploskve, $\sqrt{36 + 64} = 10\,\mathrm{dm}$.« -/
theorem omarica_napacni :
    |arctan (10 / 8) * 180 / π - 51.3| < 0.05 ∧ |arctan (10 / 6) * 180 / π - 59.0| < 0.05 ∧
    √(36 + 64 : ℝ) = 10 ∧ ∠ (C 6 8 10) (A 6 8 10) (G 6 8 10) * 180 / π = 45 := by
  refine ⟨?_, ?_, omarica.2.1, omarica.2.2.2⟩
  · exact arctan_stopinje (q₁ := 10/8) (q₂ := 10/8) ((51.3 - 0.05) * 3.141593 / 180)
      ((51.3 + 0.05) * 3.141592 / 180) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num)
      (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num [cSp]) (by norm_num [cZg])
      (by norm_num [sZg, cSp]) (by norm_num [sSp, cZg])
  · have e : arctan (10 / 6) = π / 2 - arctan (6 / 10) := by rw [← arctan_inv_of_pos (by norm_num)]; norm_num
    have h := arctan_stopinje (q := 6/10) (D := 31.0) (e := 0.05) (q₁ := 6/10) (q₂ := 6/10)
      ((31.0 - 0.05) * 3.141593 / 180)
      ((31.0 + 0.05) * 3.141592 / 180) (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num)
      (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num [cSp]) (by norm_num [cZg])
      (by norm_num [sZg, cSp]) (by norm_num [sSp, cZg])
    rw [e]
    have hpi : (π / 2 - arctan (6 / 10)) * 180 / π = 90 - arctan (6 / 10) * 180 / π := by field_simp; ring
    rw [hpi]; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-- Preveri se (5): simetralna ravnina daljice AC (kocka a) vsebuje natanko oglišča B, D, F, H (4 oglišča):
ta so enako oddaljena od A in C, ostala (A, C, E, G) niso.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#simetralna-ac
besedilo: »Simetralna ravnina daljice $AC$ gre skozi razpolovišče in je pravokotna na $AC$. To je ravnina $BDHF$: oglišča $B$, $D$, $F$, $H$ so enako oddaljena od $A$ in $C$.« -/
theorem simetralna_AC (a : ℝ) (ha : 0 < a) :
    dist (B a a a) (A a a a) = dist (B a a a) (C a a a) ∧ dist (D a a a) (A a a a) = dist (D a a a) (C a a a) ∧
    dist (F a a a) (A a a a) = dist (F a a a) (C a a a) ∧ dist (H a a a) (A a a a) = dist (H a a a) (C a a a) ∧
    dist (A a a a) (A a a a) ≠ dist (A a a a) (C a a a) ∧ dist (C a a a) (A a a a) ≠ dist (C a a a) (C a a a) ∧
    dist (E a a a) (A a a a) ≠ dist (E a a a) (C a a a) ∧ dist (G a a a) (A a a a) ≠ dist (G a a a) (C a a a) := by
  have hq : ∀ X Y Z : R3, dist X Y = dist X Z ↔ dist X Y ^ 2 = dist X Z ^ 2 :=
    fun X Y Z => (sq_eq_sq₀ dist_nonneg dist_nonneg).symm
  have ha2 : 0 < a ^ 2 := by positivity
  simp only [hq, dist_sq_k, ne_eq, A, B, C, D, E, F, G, H, T_0, T_1, T_2]
  refine ⟨by ring, by ring, by ring, by ring, ?_, ?_, ?_, ?_⟩ <;> intro h <;> nlinarith

/-! ## Razlaga 6: množice točk v prostoru (višja raven) -/
/-- Razlaga 6 (višja raven), Pogoste napake (5): točke, enako oddaljene od P in Q, so natanko točke
simetralne ravnine: X − razpolovišče je pravokoten na PQ (Mathlib `AffineSubspace.perpBisector`).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#simetralna-ravnina
besedilo: »Simetralna ravnina gre skozi razpolovišče daljice in je nanjo pravokotna.« -/
theorem simetralna_ravnina {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] (X Q₁ Q₂ : P) :
    dist X Q₁ = dist X Q₂ ↔ inner ℝ (X -ᵥ midpoint ℝ Q₁ Q₂) (Q₂ -ᵥ Q₁) = 0 := by
  rw [← AffineSubspace.mem_perpBisector_iff_dist_eq, AffineSubspace.mem_perpBisector_iff_inner_eq_zero]

/-! ## Ustna vprašanja -/
/-- Ustno vprašanje 1: na kocki sta AB in DH mimobežni.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#ab-dh-mimobezni
besedilo: »Na kocki $ABCDEFGH$ z osnovno ploskvijo $ABCD$, kjer je $H$ nad $D$, sta mimobežni na primer premici $AB$ in $DH$.« -/
theorem AB_DH_mimobezni (a : ℝ) (ha : 0 < a) :
    mimobezni (premica (A a a a) (B a a a)) (premica (D a a a) (H a a a)) :=
  mimobezni_of_det _ _ _ _ (by simp [det3, A, B, D, H, ha.ne'])

/-! ## Za maturo, naloga 1: pravilna štiristrana piramida (osnovni rob 6, stranski rob 6) -/
/-- Razdalja točke (3, 3, 3√2) od izhodišča je 6.
pomozno -/
theorem naloga1_visina : dist (T 3 3 (3 * √2)) (T 0 0 0) = 6 := by
  rw [dist_T, show ((3:ℝ) - 0) ^ 2 + (3 - 0) ^ 2 + (3 * √2 - 0) ^ 2 = 6 ^ 2 by
    ring_nf; rw [Real.sq_sqrt (by norm_num)]; norm_num, Real.sqrt_sq (by norm_num)]

/-- Naloga 1: osnova (0,0,0), (6,0,0), (6,6,0), (0,6,0), središče S = (3,3,0), vrh V = (3,3,h) nad S,
stranski rob VA = 6. Projekcija V je S, projekcija stranskega roba je polovica diagonale:
p = 6√2/2 = 3√2, cos φ = 3√2/6 = √2/2, φ = 45°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga1
besedilo: »Vrh pravilne piramide se pravokotno projicira v središče kvadrata, to je v presečišče diagonal. Pravokotna projekcija stranskega roba je zato polovica diagonale osnovne ploskve. 2. Diagonala kvadrata meri $6\sqrt{2}\,\mathrm{cm}$, projekcija stranskega roba torej $p = 3\sqrt{2}\,\mathrm{cm}$. 3. Stranski rob $l = 6\,\mathrm{cm}$, projekcija in višina piramide tvorijo pravokotni trikotnik: $\cos\varphi = \dfrac{p}{l} = \dfrac{3\sqrt{2}}{6} = \dfrac{\sqrt{2}}{2}$, zato $\varphi = 45^\circ$.« -/
theorem naloga1 (h : ℝ) (hl : dist (T 3 3 h) (T 0 0 0) = 6) :
    nozisce (T 3 3 h) (T 3 3 0) (T 0 0 1) 0 ∧ dist (T 0 0 0) (T 6 6 0) = 6 * √2 ∧
    dist (T 0 0 0) (T 3 3 0) = 6 * √2 / 2 ∧ 6 * √2 / 2 = 3 * √2 ∧
    cos (∠ (T 3 3 0) (T 0 0 0) (T 3 3 h)) = 3 * √2 / 6 ∧ 3 * √2 / 6 = √2 / 2 ∧
    ∠ (T 3 3 0) (T 0 0 0) (T 3 3 h) = π / 4 := by
  have hr : ∠ (T 3 3 h) (T 3 3 0) (T 0 0 0) = π / 2 := pravi_kot _ _ _ (by simp [T_sub, inner_k])
  have d1 : dist (T 0 0 0) (T 6 6 0) = 6 * √2 := by rw [dist_T, koren 6 2 (by norm_num) (by norm_num)]
  have d2 : dist (T 0 0 0) (T 3 3 0) = 3 * √2 := by rw [dist_T, koren 3 2 (by norm_num) (by norm_num)]
  have hc := cos_angle_of_angle_eq_pi_div_two hr; rw [d2, hl] at hc; have h45 : 3 * √2 / 6 = √2 / 2 := by ring
  refine ⟨nozisce_z 3 3 h, d1, by rw [d2]; ring, by ring, hc, h45, ?_⟩
  rw [← arccos_cos (angle_nonneg _ _ _) (angle_le_pi _ _ _), hc, h45, ← cos_pi_div_four,
    arccos_cos (by linarith [pi_pos]) (by linarith [pi_pos])]
/-- Predpostavke trditve `naloga1` se dajo izpolniti (h = 3√2). -/
example := naloga1 (3 * √2) naloga1_visina

/-- Naloga 1 (korak 2): kvadrat (0,0,0), (6,0,0), (6,6,0), (0,6,0), vrh V = (3, 3, h). Diagonala meri 6√2; projekcija
stranskega roba je daljica od oglišča do nožišča vrha (središča kvadrata), p = 3√2.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga1-p
besedilo: »Diagonala kvadrata meri $6\sqrt{2}\,\mathrm{cm}$, projekcija stranskega roba torej $p = 3\sqrt{2}\,\mathrm{cm}$.« -/
theorem naloga1_p (h : ℝ) : dist (T 0 0 0) (T 6 6 0) = 6 * √2 ∧ nozisce (T 3 3 h) (T 3 3 0) (T 0 0 1) 0 ∧
    T 3 3 0 = midpoint ℝ (T 0 0 0) (T 6 6 0) ∧ dist (T 0 0 0) (T 3 3 0) = 3 * √2 := by
  obtain ⟨-, h1, h2, h3, -⟩ := naloga1 _ naloga1_visina; refine ⟨h1, nozisce_z 3 3 h, ?_, h2.trans h3⟩
  rw [midpoint_eq_smul_add]; apply ext3 <;> simp <;> norm_num

/-- RAČUN (naloga 1): 6√2/2 = 3√2 in arccos(3√2/6) · 180/π = 45.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#racun-naloga1
besedilo: »$\cos\varphi = \dfrac{p}{l} = \dfrac{3\sqrt{2}}{6} = \dfrac{\sqrt{2}}{2}$, zato $\varphi = 45^\circ$.« -/
theorem racun_naloga1 : 6 * √2 / 2 = 3 * √2 ∧ arccos (3 * √2 / 6) * 180 / π = 45 := by
  refine ⟨by ring, ?_⟩
  rw [show 3 * √2 / 6 = √2 / 2 by ring, ← cos_pi_div_four,
    arccos_cos (by linarith [pi_pos]) (by linarith [pi_pos])]
  field_simp; ring

/-! ## Za maturo, naloga 2: kvader 12 × 4 × 3 -/
/-- Naloga 2 a): z AE mimobežni so BC, CD, FG in GH; AB, AD (v A) ter EF, EH (v E) jo sekajo
(natanko ena skupna točka), BF, CG, DH so z njo vzporedni (brez skupne točke, v isti ravnini, enaka smer).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2a
besedilo: »Rob $AE$ sekajo robovi $AB$, $AD$, $EF$ in $EH$, vzporedni z njim so $BF$, $CG$ in $DH$. Ostali robovi nimajo skupne točke z $AE$ in z njim niso vzporedni: $BC$, $CD$, $FG$ in $GH$.« -/
theorem naloga2a :
    mimobezni (premica (A 12 4 3) (E 12 4 3)) (premica (B 12 4 3) (C 12 4 3)) ∧
    mimobezni (premica (A 12 4 3) (E 12 4 3)) (premica (C 12 4 3) (D 12 4 3)) ∧
    mimobezni (premica (A 12 4 3) (E 12 4 3)) (premica (F 12 4 3) (G 12 4 3)) ∧
    mimobezni (premica (A 12 4 3) (E 12 4 3)) (premica (G 12 4 3) (H 12 4 3)) ∧
    sekajoci (premica (A 12 4 3) (E 12 4 3)) (premica (A 12 4 3) (B 12 4 3)) ∧
    sekajoci (premica (A 12 4 3) (E 12 4 3)) (premica (A 12 4 3) (D 12 4 3)) ∧
    sekajoci (premica (A 12 4 3) (E 12 4 3)) (premica (E 12 4 3) (F 12 4 3)) ∧
    sekajoci (premica (A 12 4 3) (E 12 4 3)) (premica (E 12 4 3) (H 12 4 3)) ∧
    vzporedni (premica (A 12 4 3) (E 12 4 3)) (premica (B 12 4 3) (F 12 4 3)) ∧
    vzporedni (premica (A 12 4 3) (E 12 4 3)) (premica (C 12 4 3) (G 12 4 3)) ∧
    vzporedni (premica (A 12 4 3) (E 12 4 3)) (premica (D 12 4 3) (H 12 4 3)) ∧
    F 12 4 3 - B 12 4 3 = E 12 4 3 - A 12 4 3 ∧ G 12 4 3 - C 12 4 3 = E 12 4 3 - A 12 4 3 ∧
    H 12 4 3 - D 12 4 3 = E 12 4 3 - A 12 4 3 := by
  have s : ∀ {X R S : R3}, X ∈ premica (A 12 4 3) (E 12 4 3) → X ∈ premica R S → (S - R) 0 ≠ 0 ∨ (S - R) 1 ≠ 0 →
      sekajoci (premica (A 12 4 3) (E 12 4 3)) (premica R S) := fun h1 h2 h => by
    refine sekajoci_smer h1 h2 (T_ne0 ?_); simp [A, E] at h ⊢; tauto
  have v : ∀ {R S : R3}, S - R = E 12 4 3 - A 12 4 3 → R 0 ≠ 0 ∨ R 1 ≠ 0 →
      vzporedni (premica (A 12 4 3) (E 12 4 3)) (premica R S) := fun h1 h => by
    refine vzporedni_smer 1 (by rw [h1, one_smul]) (T_ne0 ?_); simp [A, E]; tauto
  have h1 : F 12 4 3 - B 12 4 3 = E 12 4 3 - A 12 4 3 := by simp [A, B, E, F, T_sub]
  have h2 : G 12 4 3 - C 12 4 3 = E 12 4 3 - A 12 4 3 := by simp [A, C, E, G, T_sub]
  have h3 : H 12 4 3 - D 12 4 3 = E 12 4 3 - A 12 4 3 := by simp [A, D, E, H, T_sub]
  have ⟨mA, mE⟩ := na_premici (A 12 4 3) (E 12 4 3)
  refine ⟨?_, ?_, ?_, ?_, s mA (na_premici _ _).1 (by simp [A, B]), s mA (na_premici _ _).1 (by simp [A, D]),
    s mE (na_premici _ _).1 (by simp [E, F]), s mE (na_premici _ _).1 (by simp [E, H]), v h1 (by simp [B]),
    v h2 (by simp [C]), v h3 (by simp [D]), h1, h2, h3⟩
  all_goals exact mimobezni_of_det _ _ _ _ (by norm_num [det3, A, B, C, D, E, F, G, H, T_sub])

/-- Naloga 2 b): projekcija AG na ABCD je AC = √(12² + 4²) = √160 ≈ 12,649 cm,
tan φ₁ = 3/√160 ≈ 0,2372.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2b
besedilo: »Projekcija oglišča $G$ na ravnino $ABCD$ je $C$, zato je projekcija diagonale $AG$ diagonala $AC = \sqrt{12^2 + 4^2} = \sqrt{160} \approx 12{,}649\,\mathrm{cm}$. 3. b) V pravokotnem trikotniku $ACG$ je $\tan\varphi_1 = \dfrac{3}{\sqrt{160}} \approx 0{,}2372$« -/
theorem naloga2b :
    nozisce (G 12 4 3) (C 12 4 3) (T 0 0 1) 0 ∧ dist (A 12 4 3) (C 12 4 3) = √(12 ^ 2 + 4 ^ 2) ∧
    √(12 ^ 2 + 4 ^ 2 : ℝ) = √160 ∧ |√160 - 12.649| < 0.0005 ∧
    tan (∠ (C 12 4 3) (A 12 4 3) (G 12 4 3)) = 3 / √160 ∧ |3 / √160 - 0.2372| < 0.00005 ∧
    ∠ (C 12 4 3) (A 12 4 3) (G 12 4 3) = arctan (3 / √160) := by
  obtain ⟨hr, dAC, -, dGC, hk⟩ := kot_kvader 12 4 3 (by norm_num) (by norm_num)
  have s1 : (12.6491106 : ℝ) < √160 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √160 < (12.6491107 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have e : √(12 ^ 2 + 4 ^ 2 : ℝ) = √160 := by norm_num
  refine ⟨by simpa [G, C] using nozisce_z 12 4 3, dAC, e, by rw [abs_lt]; constructor <;> linarith,
    ?_, ?_, by rw [hk, e]⟩
  · rw [tan_angle_of_angle_eq_pi_div_two hr, dGC, dAC, e]
  · rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by positivity)]; nlinarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by positivity)]; nlinarith

/-- Naloga 2 b), korak 2: projekcija G na ABCD je C, projekcija AG je AC = √(12² + 4²) = √160 ≈ 12,649 cm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2b-ac
besedilo: »b) Projekcija oglišča $G$ na ravnino $ABCD$ je $C$, zato je projekcija diagonale $AG$ diagonala $AC = \sqrt{12^2 + 4^2} = \sqrt{160} \approx 12{,}649\,\mathrm{cm}$.« -/
theorem naloga2b_AC : nozisce (A 12 4 3) (A 12 4 3) (T 0 0 1) 0 ∧ nozisce (G 12 4 3) (C 12 4 3) (T 0 0 1) 0 ∧
    dist (A 12 4 3) (C 12 4 3) = √(12 ^ 2 + 4 ^ 2) ∧ √(12 ^ 2 + 4 ^ 2 : ℝ) = √160 ∧ |√160 - 12.649| < 0.0005 :=
  ⟨nozisce_z 0 0 0, naloga2b.1, naloga2b.2.1, naloga2b.2.2.1, naloga2b.2.2.2.1⟩

/-- Naloga 2 b), RAČUN: φ₁ = arctan(3/√160) ≈ 13,342° ≈ 13,34°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2b-kot
besedilo: »b) V pravokotnem trikotniku $ACG$ je $\tan\varphi_1 = \dfrac{3}{\sqrt{160}} \approx 0{,}2372$, zato $\varphi_1 \approx 13{,}342^\circ \approx 13{,}34^\circ$.« -/
theorem naloga2b_kot :
    |arctan (3 / √160) * 180 / π - 13.342| < 0.0005 ∧ |arctan (3 / √160) * 180 / π - 13.34| < 0.005 := by
  have s1 : (12.6491106 : ℝ) < √160 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √160 < (12.6491107 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h := arctan_stopinje (q := 3 / √160) (D := 13.342) (e := 0.0005) (q₁ := 3/12.6491107)
    (q₂ := 3/12.6491106) ((13.342 - 0.0005) * 3.141593 / 180) ((13.342 + 0.0005) * 3.141592 / 180)
    (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num)
    (div_le_div_of_nonneg_left (by norm_num) (by positivity) s2.le)
    (div_le_div_of_nonneg_left (by norm_num) (by norm_num) s1.le)
    (by norm_num) (by norm_num [cSp]) (by norm_num [cZg]) (by norm_num [sZg, cSp]) (by norm_num [sSp, cZg])
  refine ⟨h, ?_⟩; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-- Naloga 2 c): GF ⊥ FB in GF ⊥ FE (sekajoči se premici ravnine ABFE), zato je F projekcija G na ABFE
(y = 0); GF = BC = 4, AG = √(12² + 4² + 3²) = √169 = 13, sin φ₂ = 4/13 ≈ 0,3077,
φ₂ = ∠ F A G = arcsin(4/13).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2c
besedilo: »Rob $GF$ je pravokoten na $FB$ in na $FE$, ki se sekata in ležita v ravnini $ABFE$, zato je $GF$ pravokoten na to ravnino. Projekcija oglišča $G$ je $F$, projekcija diagonale $AG$ je $AF$, razdalja $G$ od ravnine pa $GF = BC = 4\,\mathrm{cm}$. 5. c) Telesna diagonala: $AG = \sqrt{12^2 + 4^2 + 3^2} = \sqrt{169} = 13\,\mathrm{cm}$. 6. c) $\sin\varphi_2 = \dfrac{4}{13} \approx 0{,}3077$« -/
theorem naloga2c :
    inner ℝ (G 12 4 3 - F 12 4 3) (B 12 4 3 - F 12 4 3) = 0 ∧
    inner ℝ (G 12 4 3 - F 12 4 3) (E 12 4 3 - F 12 4 3) = 0 ∧
    nozisce (G 12 4 3) (F 12 4 3) (T 0 1 0) 0 ∧ dist (G 12 4 3) (F 12 4 3) = 4 ∧
    dist (G 12 4 3) (F 12 4 3) = dist (B 12 4 3) (C 12 4 3) ∧
    dist (A 12 4 3) (G 12 4 3) = √(12 ^ 2 + 4 ^ 2 + 3 ^ 2) ∧ √(12 ^ 2 + 4 ^ 2 + 3 ^ 2 : ℝ) = √169 ∧
    √169 = (13 : ℝ) ∧ sin (∠ (F 12 4 3) (A 12 4 3) (G 12 4 3)) = 4 / 13 ∧ |(4 : ℝ) / 13 - 0.3077| < 0.00005 ∧
    ∠ (F 12 4 3) (A 12 4 3) (G 12 4 3) = arcsin (4 / 13) := by
  have hr : ∠ (G 12 4 3) (F 12 4 3) (A 12 4 3) = π / 2 := pravi_kot _ _ _ (by simp [G, F, A, T_sub, inner_k])
  have d169 : √169 = (13 : ℝ) := by rw [show (169 : ℝ) = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have dGF : dist (G 12 4 3) (F 12 4 3) = 4 := by simp [G, F, dist_T]
  have dAG : dist (A 12 4 3) (G 12 4 3) = √(12 ^ 2 + 4 ^ 2 + 3 ^ 2) := by simp [A, G, dist_T]
  have hne : G 12 4 3 ≠ F 12 4 3 := by intro h; have := congrFun (congrArg (⇑) h) 1; simp [G, F] at this
  have hs := sin_angle_of_angle_eq_pi_div_two hr (Or.inl hne)
  rw [dGF, dist_comm, dAG, show (12 ^ 2 + 4 ^ 2 + 3 ^ 2 : ℝ) = 169 by norm_num, d169] at hs
  refine ⟨by simp [inner_k, G, F, B], by simp [inner_k, G, F, E], by simpa [G, F] using nozisce_y 12 4 3,
    dGF, by rw [dGF]; simp [B, C, dist_T],
    dAG, by norm_num, d169, hs, by rw [abs_lt]; norm_num, ?_⟩
  rw [← hs, arcsin_sin (by linarith [angle_nonneg (F 12 4 3) (A 12 4 3) (G 12 4 3), pi_pos])]
  exact angle_le_pi_div_two_of_angle_eq_pi_div_two hr

/-- Naloga 2 c), korak 4: GF ⊥ FB in GF ⊥ FE; FB in FE se sekata in ležita v ravnini ABFE (y = 0), zato je GF pravokoten
na vsak vektor te ravnine. F je projekcija G, A svoja projekcija (projekcija AG je AF), razdalja G od ravnine je
GF = BC = 4 cm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2c-projekcija
besedilo: »c) Rob $GF$ je pravokoten na $FB$ in na $FE$, ki se sekata in ležita v ravnini $ABFE$, zato je $GF$ pravokoten na to ravnino. Projekcija oglišča $G$ je $F$, projekcija diagonale $AG$ je $AF$, razdalja $G$ od ravnine pa $GF = BC = 4\,\mathrm{cm}$.« -/
theorem naloga2c_projekcija :
    inner ℝ (G 12 4 3 - F 12 4 3) (B 12 4 3 - F 12 4 3) = 0 ∧ inner ℝ (G 12 4 3 - F 12 4 3) (E 12 4 3 - F 12 4 3) = 0 ∧
    premica (F 12 4 3) (B 12 4 3) ⊆ ravnina (T 0 1 0) 0 ∧ premica (F 12 4 3) (E 12 4 3) ⊆ ravnina (T 0 1 0) 0 ∧
    A 12 4 3 ∈ ravnina (T 0 1 0) 0 ∧ sekajoci (premica (F 12 4 3) (B 12 4 3)) (premica (F 12 4 3) (E 12 4 3)) ∧
    (∀ U ∈ ravnina (T 0 1 0) 0, ∀ W ∈ ravnina (T 0 1 0) 0, inner ℝ (G 12 4 3 - F 12 4 3) (U - W) = 0) ∧
    nozisce (G 12 4 3) (F 12 4 3) (T 0 1 0) 0 ∧ nozisce (A 12 4 3) (A 12 4 3) (T 0 1 0) 0 ∧
    Metric.infDist (G 12 4 3) (ravnina (T 0 1 0) 0) = dist (G 12 4 3) (F 12 4 3) ∧
    dist (G 12 4 3) (F 12 4 3) = dist (B 12 4 3) (C 12 4 3) ∧ dist (B 12 4 3) (C 12 4 3) = 4 := by
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := naloga2c
  refine ⟨h1, h2, by rintro X ⟨t, rfl⟩; simp [ravnina, inner_k, F, B], by rintro X ⟨t, rfl⟩; simp [ravnina, inner_k, F, E],
    by simp [ravnina, inner_k, A], sekajoci_smer (na_premici _ _).1 (na_premici _ _).1 (T_ne0 (by norm_num [F, B, E])),
    h3.2, h3, nozisce_y 0 0 0, nozisce_razdalja h3, h5, h5 ▸ h4⟩

/-- Naloga 2 c), korak 5: telesna diagonala AG = √(12² + 4² + 3²) = √169 = 13 cm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2c-ag
besedilo: »c) Telesna diagonala: $AG = \sqrt{12^2 + 4^2 + 3^2} = \sqrt{169} = 13\,\mathrm{cm}$.« -/
theorem naloga2c_AG : dist (A 12 4 3) (G 12 4 3) = √(12 ^ 2 + 4 ^ 2 + 3 ^ 2) ∧
    √(12 ^ 2 + 4 ^ 2 + 3 ^ 2 : ℝ) = √169 ∧ √169 = (13 : ℝ) :=
  ⟨naloga2c.2.2.2.2.2.1, naloga2c.2.2.2.2.2.2.1, naloga2c.2.2.2.2.2.2.2.1⟩

/-- Naloga 2 c), RAČUN: φ₂ = arcsin(4/13) ≈ 17,920° ≈ 17,92°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga2c-kot
besedilo: »c) $\sin\varphi_2 = \dfrac{4}{13} \approx 0{,}3077$, zato $\varphi_2 \approx 17{,}920^\circ \approx 17{,}92^\circ$.« -/
theorem naloga2c_kot :
    |arcsin (4 / 13) * 180 / π - 17.920| < 0.0005 ∧ |arcsin (4 / 13) * 180 / π - 17.92| < 0.005 := by
  have h := arcsin_stopinje (y := 4 / 13) (D := 17.920) (e := 0.0005) (y₁ := 4 / 13) (y₂ := 4 / 13)
    ((17.920 - 0.0005) * 3.141593 / 180) ((17.920 + 0.0005) * 3.141592 / 180)
    (by norm_num) le_rfl le_rfl (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl (by norm_num)
    (by norm_num [sZg]) (by norm_num [sSp])
  refine ⟨h, ?_⟩; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-! ## Za maturo, naloga 3 (višja raven): kocka z robom 4 -/
/-- Naloga 3 a): BD ⊥ AC (diagonali kvadrata), BD ⊥ AE, zato je BD pravokotna na vsak vektor ravnine
ACGE (x = y), torej na celo ravnino; A, C, G, E ležijo v tej ravnini.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga3a
besedilo: »a) Premica $BD$ je pravokotna na dve sekajoči se premici $AC$ in $AE$ ravnine $ACGE$, zato je pravokotna na celo ravnino.« -/
theorem naloga3a :
    inner ℝ (D 4 4 4 - B 4 4 4) (C 4 4 4 - A 4 4 4) = 0 ∧
    inner ℝ (D 4 4 4 - B 4 4 4) (E 4 4 4 - A 4 4 4) = 0 ∧
    A 4 4 4 ∈ ravnina (T 1 (-1) 0) 0 ∧ C 4 4 4 ∈ ravnina (T 1 (-1) 0) 0 ∧
    G 4 4 4 ∈ ravnina (T 1 (-1) 0) 0 ∧ E 4 4 4 ∈ ravnina (T 1 (-1) 0) 0 ∧
    ∀ U ∈ ravnina (T 1 (-1) 0) 0, ∀ W ∈ ravnina (T 1 (-1) 0) 0,
      inner ℝ (D 4 4 4 - B 4 4 4) (U - W) = 0 := by
  refine ⟨by simp [inner_k, D, B, C, A], by simp [inner_k, D, B, E, A], by simp [ravnina, inner_k, A],
    by simp [ravnina, inner_k, C], by simp [ravnina, inner_k, G], by simp [ravnina, inner_k, E], ?_⟩
  intro U hU W hW; simp only [ravnina, Set.mem_ofPred_eq, inner_k, T_0, T_1, T_2] at hU hW
  simp only [inner_k, D, B, T_sub, PiLp.sub_apply, T_0, T_1, T_2]; linarith

/-- Naloga 3 b): točke, enako oddaljene od B in D, so ravnina ACGE (x = y); od A in C ravnina BDHF
(x + y = 4); od vseh štirih oglišč A, B, C, D natanko premica x = y = 2 skozi S = (2,2,0) in središče
zgornje ploskve (2,2,4), pravokotna na ABCD. Za X na njej je XA² = XS² + SA².
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga3b
besedilo: »Točke, enako oddaljene od $B$ in $D$, tvorijo simetralno ravnino daljice $BD$: ravnino skozi razpolovišče $S$, pravokotno na $BD$. Ravnina $ACGE$ gre skozi $S$ in je po a) pravokotna na $BD$, zato je to ravnina $ACGE$. Enako so točke, enako oddaljene od $A$ in $C$, v simetralni ravnini $BDHF$ daljice $AC$. 5. b) Iskane točke ležijo v obeh ravninah, torej na njuni presečnici: na premici skozi $S$ in središče zgornje ploskve, ki je pravokotna na ravnino $ABCD$. Vsaka točka $X$ te premice res ustreza, ker je $XA^2 = XS^2 + SA^2$ in so razdalje $SA$, $SB$, $SC$, $SD$ enake.« -/
theorem naloga3b :
    (∀ X : R3, dist X (B 4 4 4) = dist X (D 4 4 4) ↔ X ∈ ravnina (T 1 (-1) 0) 0) ∧
    (∀ X : R3, dist X (A 4 4 4) = dist X (C 4 4 4) ↔ X ∈ ravnina (T 1 1 0) 4) ∧
    {X : R3 | dist X (A 4 4 4) = dist X (B 4 4 4) ∧ dist X (A 4 4 4) = dist X (C 4 4 4) ∧
      dist X (A 4 4 4) = dist X (D 4 4 4)} = {X | X 0 = 2 ∧ X 1 = 2} ∧
    (∀ X : R3, X 0 = 2 → X 1 = 2 →
      dist X (A 4 4 4) ^ 2 = dist X (T 2 2 0) ^ 2 + dist (T 2 2 0) (A 4 4 4) ^ 2) := by
  have hq : ∀ X Y Z : R3, dist X Y = dist X Z ↔ dist X Y ^ 2 = dist X Z ^ 2 :=
    fun X Y Z => (sq_eq_sq₀ dist_nonneg dist_nonneg).symm
  refine ⟨fun X => ?_, fun X => ?_, ?_, fun X h0 h1 => ?_⟩
  · rw [hq, dist_sq_k, dist_sq_k]; simp only [ravnina, Set.mem_ofPred_eq, inner_k, B, D, T_0, T_1, T_2]
    constructor <;> intro h <;> nlinarith
  · rw [hq, dist_sq_k, dist_sq_k]; simp only [ravnina, Set.mem_ofPred_eq, inner_k, A, C, T_0, T_1, T_2]
    constructor <;> intro h <;> nlinarith
  · ext X; simp only [Set.mem_ofPred_eq, hq, dist_sq_k, A, B, C, D, T_0, T_1, T_2]
    constructor
    · rintro ⟨h1, h2, h3⟩; constructor <;> nlinarith
    · rintro ⟨h1, h2⟩; rw [h1, h2]; refine ⟨by ring, by ring, by ring⟩
  · rw [dist_sq_k, dist_sq_k, dist_sq_k]; simp [A, h0, h1]; ring

/-- Naloga 3 b), korak 5: iskane točke so presečnica ravnin ACGE (x = y) in BDHF (x + y = 4), to je premica skozi
S = (2,2,0) in središče zgornje ploskve (2,2,4), pravokotna na vsak vektor ravnine ABCD. Za vsako točko X te premice je
XA² = XS² + SA² in SA = SB = SC = SD.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga3b-premica
besedilo: »b) Iskane točke ležijo v obeh ravninah, torej na njuni presečnici: na premici skozi $S$ in središče zgornje ploskve, ki je pravokotna na ravnino $ABCD$. Vsaka točka $X$ te premice res ustreza, ker je $XA^2 = XS^2 + SA^2$ in so razdalje $SA$, $SB$, $SC$, $SD$ enake.« -/
theorem naloga3b_premica :
    {X : R3 | dist X (A 4 4 4) = dist X (B 4 4 4) ∧ dist X (A 4 4 4) = dist X (C 4 4 4) ∧
      dist X (A 4 4 4) = dist X (D 4 4 4)} = ravnina (T 1 (-1) 0) 0 ∩ ravnina (T 1 1 0) 4 ∧
    ravnina (T 1 (-1) 0) 0 ∩ ravnina (T 1 1 0) 4 = premica (T 2 2 0) (T 2 2 4) ∧
    T 2 2 0 = midpoint ℝ (A 4 4 4) (C 4 4 4) ∧ T 2 2 4 = midpoint ℝ (E 4 4 4) (G 4 4 4) ∧
    (∀ U ∈ osnovna, ∀ W ∈ osnovna, inner ℝ (T 2 2 4 - T 2 2 0) (U - W) = 0) ∧
    (∀ X ∈ premica (T 2 2 0) (T 2 2 4),
      dist X (A 4 4 4) ^ 2 = dist X (T 2 2 0) ^ 2 + dist (T 2 2 0) (A 4 4 4) ^ 2) ∧
    dist (T 2 2 0) (A 4 4 4) = dist (T 2 2 0) (B 4 4 4) ∧ dist (T 2 2 0) (A 4 4 4) = dist (T 2 2 0) (C 4 4 4) ∧
    dist (T 2 2 0) (A 4 4 4) = dist (T 2 2 0) (D 4 4 4) := by
  have e : ravnina (T 1 (-1) 0) 0 ∩ ravnina (T 1 1 0) 4 = {X | X 0 = 2 ∧ X 1 = 2} := by
    ext X; simp only [ravnina, Set.mem_inter_iff, Set.mem_ofPred_eq, inner_k, T_0, T_1, T_2]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  refine ⟨by rw [e]; exact naloga3b.2.2.1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [e]; ext X; constructor
    · rintro ⟨h0, h1⟩; exact ⟨X 2 / 4, ext3 (by simp [h0]) (by simp [h1]) (by simp)⟩
    · rintro ⟨t, rfl⟩; simp
  · rw [midpoint_eq_smul_add]; apply ext3 <;> simp [A, C] <;> norm_num
  · rw [midpoint_eq_smul_add]; apply ext3 <;> simp [E, G] <;> norm_num
  · intro U hU W hW; rw [mem_osnovna] at hU hW; simp [inner_k, hU, hW]
  · rintro X ⟨t, rfl⟩; exact naloga3b.2.2.2 _ (by simp) (by simp)
  all_goals simp only [A, B, C, D, dist_T]; norm_num

/-- Naloga 3 c): razdalja točke X od premice AE je √(x² + y²) (Mathlib `Metric.infDist`); množica točk na
razdalji 4 je valjasta ploskev x² + y² = 16 z osjo AE.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#razdalja-od-ae
besedilo: »c) Točke na razdalji $4\,\mathrm{cm}$ od premice $AE$ tvorijo valjasto ploskev z osjo $AE$ in polmerom $4\,\mathrm{cm}$.« -/
theorem razdalja_od_AE (X : R3) :
    Metric.infDist X (premica (A 4 4 4) (E 4 4 4)) = √(X 0 ^ 2 + X 1 ^ 2) := by
  apply le_antisymm
  · have hm : T 0 0 (X 2) ∈ premica (A 4 4 4) (E 4 4 4) :=
      ⟨X 2 / 4, ext3 (by simp [A, E]) (by simp [A, E]) (by simp [A, E])⟩
    refine (Metric.infDist_le_dist_of_mem hm).trans (le_of_eq ?_); rw [dist_k]; simp
  · rw [Metric.le_infDist (show (premica (A 4 4 4) (E 4 4 4)).Nonempty from ⟨A 4 4 4, 0, by simp⟩)]
    rintro Y ⟨t, rfl⟩; rw [dist_k]; apply Real.sqrt_le_sqrt; simp [A, E]; nlinarith [sq_nonneg (X 2 - t * 4)]

/-- Naloga 3 c): valjasta ploskev: razdalja 4 od AE ⇔ x² + y² = 16; oglišča B, D, F, H so od AE
oddaljena 4 cm, C in G 4√2 cm, A in E ležita na osi (razdalja 0).
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga3c
besedilo: »Točke na razdalji $4\,\mathrm{cm}$ od premice $AE$ tvorijo valjasto ploskev z osjo $AE$ in polmerom $4\,\mathrm{cm}$. 7. c) Robovi $AB$, $AD$, $EF$ in $EH$ so pravokotni na $AE$, zato so $B$, $D$, $F$ in $H$ od premice $AE$ oddaljeni $4\,\mathrm{cm}$. Oglišči $C$ in $G$ sta oddaljeni $4\sqrt{2}\,\mathrm{cm}$, $A$ in $E$ pa ležita na osi. V množici so oglišča $B$, $D$, $F$, $H$.« -/
theorem naloga3c :
    (∀ X : R3, Metric.infDist X (premica (A 4 4 4) (E 4 4 4)) = 4 ↔ X 0 ^ 2 + X 1 ^ 2 = 16) ∧
    Metric.infDist (B 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 4 ∧
    Metric.infDist (D 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 4 ∧
    Metric.infDist (F 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 4 ∧
    Metric.infDist (H 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 4 ∧
    Metric.infDist (C 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 4 * √2 ∧
    Metric.infDist (G 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 4 * √2 ∧
    Metric.infDist (A 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 0 ∧
    Metric.infDist (E 4 4 4) (premica (A 4 4 4) (E 4 4 4)) = 0 := by
  have h4 : √(16 : ℝ) = 4 := by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h42 : √(32 : ℝ) = 4 * √2 := koren 4 2 (by norm_num) (by norm_num)
  refine ⟨fun X => ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [razdalja_od_AE]
  · exact (Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num)).trans (by norm_num)
  all_goals norm_num [A, B, C, D, E, F, G, H, h4, h42]

/-- Naloga 3 d): po a) je S = (2,2,0) projekcija B na ACGE, G leži v ACGE, zato je projekcija BG daljica SG;
BS = ½·4√2 = 2√2, BG = 4√2, sin φ = 2√2/(4√2) = 1/2, φ = ∠ S G B = 30°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga3d
besedilo: »Po a) je $BS \perp ACGE$, zato je projekcija oglišča $B$ na to ravnino točka $S$. Oglišče $G$ leži v ravnini, zato je projekcija daljice $BG$ daljica $SG$. 9. d) Razdalja $B$ od ravnine je $BS = \frac{1}{2} \cdot 4\sqrt{2} = 2\sqrt{2}\,\mathrm{cm}$, diagonala ploskve pa $BG = 4\sqrt{2}\,\mathrm{cm}$. 10. d) $\sin\varphi = \dfrac{BS}{BG} = \dfrac{2\sqrt{2}}{4\sqrt{2}} = \dfrac{1}{2}$, zato $\varphi = 30^\circ$.« -/
theorem naloga3d :
    nozisce (B 4 4 4) (T 2 2 0) (T 1 (-1) 0) 0 ∧ G 4 4 4 ∈ ravnina (T 1 (-1) 0) 0 ∧
    dist (B 4 4 4) (T 2 2 0) = 1 / 2 * (4 * √2) ∧ 1 / 2 * (4 * √2) = 2 * √2 ∧
    dist (B 4 4 4) (G 4 4 4) = 4 * √2 ∧
    sin (∠ (T 2 2 0) (G 4 4 4) (B 4 4 4)) = 2 * √2 / (4 * √2) ∧ 2 * √2 / (4 * √2) = 1 / 2 ∧
    ∠ (T 2 2 0) (G 4 4 4) (B 4 4 4) = π / 6 := by
  have hr : ∠ (B 4 4 4) (T 2 2 0) (G 4 4 4) = π / 2 := pravi_kot _ _ _ (by simp [B, G, T_sub, inner_k]; norm_num)
  have dBS : dist (B 4 4 4) (T 2 2 0) = 2 * √2 := by rw [B, dist_T, koren 2 2 (by norm_num) (by norm_num)]
  have dBG : dist (B 4 4 4) (G 4 4 4) = 4 * √2 := by rw [B, G, dist_T, koren 4 2 (by norm_num) (by norm_num)]
  have hne : B 4 4 4 ≠ T 2 2 0 := by intro h; have := congrFun (congrArg (⇑) h) 0; norm_num [B] at this
  have hs := sin_angle_of_angle_eq_pi_div_two hr (Or.inl hne); rw [dBS, dBG] at hs
  have h12 : 2 * √2 / (4 * √2) = 1 / 2 := by field_simp; ring
  have hx := (nozisce_xy 4 0 0); norm_num at hx
  refine ⟨by simpa [B] using hx, by simp [ravnina, inner_k, G], by rw [dBS]; ring, by ring, dBG, hs, h12, ?_⟩
  have h1 := angle_le_pi_div_two_of_angle_eq_pi_div_two hr; have h0 := angle_nonneg (T 2 2 0) (G 4 4 4) (B 4 4 4)
  rw [← arcsin_sin (x := ∠ (T 2 2 0) (G 4 4 4) (B 4 4 4)) (by linarith [pi_pos]) h1, hs, h12,
    ← sin_pi_div_six, arcsin_sin (by linarith [pi_pos]) (by linarith [pi_pos])]

/-- RAČUN (naloga 3 d): 4√2/2 = 2√2 in arcsin(2√2/(4√2)) · 180/π = 30; (primer 3) arcsin(8/16) · 180/π = 30.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#racun-30
besedilo: »d) $\sin\varphi = \dfrac{BS}{BG} = \dfrac{2\sqrt{2}}{4\sqrt{2}} = \dfrac{1}{2}$, zato $\varphi = 30^\circ$.« -/
theorem racun_30 : 4 * √2 / 2 = 2 * √2 ∧ arcsin (2 * √2 / (4 * √2)) * 180 / π = 30 ∧
    arcsin (8 / 16) * 180 / π = 30 := by
  have h12 : 2 * √2 / (4 * √2) = 1 / 2 := by field_simp; ring
  have hp : arcsin (1 / 2) = π / 6 := by
    rw [← sin_pi_div_six, arcsin_sin (by linarith [pi_pos]) (by linarith [pi_pos])]
  refine ⟨by ring, ?_, ?_⟩
  · rw [h12, hp]; field_simp; ring
  · rw [show (8 : ℝ) / 16 = 1 / 2 by norm_num, hp]; field_simp; ring

/-- RAČUN: 16 cos 30° ≈ 13,86, arctan(10/10) · 180/π = 45, √(3² + 4²) = 5, √(6² + 8²) = 10,
√(12² + 4² + 3²) = 13, 4/13 ≈ 0,3077, 6√2 ≈ 8,49, 6√3 ≈ 10,39.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#racun-ostalo
besedilo: »$p = 16 \cos 30^\circ \approx 13{,}86\,\mathrm{mm}$« -/
theorem racun_ostalo :
    |16 * cos (30 * π / 180) - 13.86| < 0.005 ∧ arctan (10 / 10) * 180 / π = 45 ∧
    √(3 ^ 2 + 4 ^ 2 : ℝ) = 5 ∧ √(6 ^ 2 + 8 ^ 2 : ℝ) = 10 ∧ √(12 ^ 2 + 4 ^ 2 + 3 ^ 2 : ℝ) = 13 ∧
    |(4 : ℝ) / 13 - 0.3077| < 0.00005 ∧ |6 * √2 - 8.49| < 0.005 ∧ |6 * √3 - 10.39| < 0.005 := by
  obtain ⟨s1, s2⟩ := sqrt2_meje; obtain ⟨t1, t2⟩ := sqrt3_meje
  refine ⟨?_, ?_, by norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith,
    by rw [abs_lt]; constructor <;> linarith⟩
  · rw [show (30 : ℝ) * π / 180 = π / 6 by ring, cos_pi_div_six, abs_lt]; constructor <;> linarith
  · rw [div_self (by norm_num), arctan_one]; field_simp; ring

/-- Naloga 3 d), korak 9: razdalja oglišča B od ravnine ACGE je BS = ½ · 4√2 = 2√2 cm, BG = 4√2 cm.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga3d-razdalji
besedilo: »d) Razdalja $B$ od ravnine je $BS = \frac{1}{2} \cdot 4\sqrt{2} = 2\sqrt{2}\,\mathrm{cm}$, diagonala ploskve pa $BG = 4\sqrt{2}\,\mathrm{cm}$.« -/
theorem naloga3d_razdalji : Metric.infDist (B 4 4 4) (ravnina (T 1 (-1) 0) 0) = dist (B 4 4 4) (T 2 2 0) ∧
    dist (B 4 4 4) (T 2 2 0) = 1 / 2 * (4 * √2) ∧ 1 / 2 * (4 * √2) = 2 * √2 ∧ dist (B 4 4 4) (G 4 4 4) = 4 * √2 :=
  ⟨nozisce_razdalja naloga3d.1, naloga3d.2.2.1, naloga3d.2.2.2.1, naloga3d.2.2.2.2.1⟩

/-- Naloga 3, odgovor: b) iskana množica je premica skozi S = (2,2,0) in središče zgornje ploskve (2,2,4), pravokotna na
ABCD; c) točke na razdalji 4 od premice AE so valjasta ploskev x² + y² = 16, od oglišč so na njej natanko B, D, F, H;
d) S je projekcija B na ravnino ACGE, G leži v njej, φ = ∠ S G B = 30°.
trditev: MAT-SS-3/premice-in-ravnine-v-prostoru#naloga3-odgovor
besedilo: »Odgovor: b) premica skozi $S$, pravokotna na ravnino $ABCD$ (skozi središči osnovne in zgornje ploskve); c) valjasta ploskev z osjo $AE$ in polmerom $4\,\mathrm{cm}$, na njej so $B$, $D$, $F$, $H$; d) $\varphi = 30^\circ$.« -/
theorem naloga3_odgovor :
    ({X : R3 | dist X (A 4 4 4) = dist X (B 4 4 4) ∧ dist X (A 4 4 4) = dist X (C 4 4 4) ∧
      dist X (A 4 4 4) = dist X (D 4 4 4)} = premica (T 2 2 0) (T 2 2 4) ∧
      ∀ U ∈ osnovna, ∀ W ∈ osnovna, inner ℝ (T 2 2 4 - T 2 2 0) (U - W) = 0) ∧
    ({X : R3 | Metric.infDist X (premica (A 4 4 4) (E 4 4 4)) = 4} = {X | X 0 ^ 2 + X 1 ^ 2 = 16} ∧
      ({A 4 4 4, B 4 4 4, C 4 4 4, D 4 4 4, E 4 4 4, F 4 4 4, G 4 4 4, H 4 4 4} : Set R3) ∩
        {X | Metric.infDist X (premica (A 4 4 4) (E 4 4 4)) = 4} = {B 4 4 4, D 4 4 4, F 4 4 4, H 4 4 4}) ∧
    (nozisce (B 4 4 4) (T 2 2 0) (T 1 (-1) 0) 0 ∧ G 4 4 4 ∈ ravnina (T 1 (-1) 0) 0 ∧
      ∠ (T 2 2 0) (G 4 4 4) (B 4 4 4) = 30 * π / 180) := by
  have e : {X : R3 | Metric.infDist X (premica (A 4 4 4) (E 4 4 4)) = 4} = {X | X 0 ^ 2 + X 1 ^ 2 = 16} :=
    Set.ext naloga3c.1
  refine ⟨⟨naloga3b_premica.1.trans naloga3b_premica.2.1, naloga3b_premica.2.2.2.2.1⟩, ⟨e, ?_⟩,
    naloga3d.1, naloga3d.2.1, naloga3d.2.2.2.2.2.2.2.trans (by ring)⟩
  rw [e]; ext X; simp only [Set.mem_inter_iff, Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl, h⟩ <;> first | (norm_num [A, C, E, G] at h; done) | simp
  · rintro (rfl | rfl | rfl | rfl) <;> exact ⟨by simp, by norm_num [B, D, F, H]⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke »→« v sklepih trditev `AE_pravokoten`, `ABFE_pravokotna`, `projekcije`, `naloga3a`, `naloga3b`,
`naloga2c_projekcija`, `naloga3b_premica`, `naloga3_odgovor` in pogoja a > 0, l > 0 v drugih trditvah se dajo izpolniti. -/
example := And.intro (AB_BC_sekata 6 (by norm_num)) (And.intro (AB_CG_pravokotni_mimobezni 6 (by norm_num))
  (AB_HG_vzporedni 6 (by norm_num)))
example := And.intro (razlaga3 6 (by norm_num)) (And.intro (AE_BD_mimobezni 6 (by norm_num))
  (AF_ena_ni_dovolj 6 (by norm_num)))
example := And.intro (AF_45 6 (by norm_num)) (And.intro (projekcija_se_krajsa 6 (by norm_num))
  (kot_kvader 3 4 12 (by norm_num) (by norm_num)))
example := And.intro (kocka_kot 6 (by norm_num)) (And.intro (AF_bolj_strma 6 (by norm_num))
  (primer4 (5 * √3) (by positivity)))
example := And.intro (primer1a 6 (by norm_num)) (And.intro (primer1b 6 (by norm_num))
  (primer1c 6 (by norm_num)))
example := And.intro (primer1d 6 (by norm_num)) (And.intro (simetralna_AC 6 (by norm_num))
  (AB_DH_mimobezni 6 (by norm_num)))
example := (AE_pravokoten 6).2.2.1 (T 1 2 0) ((mem_osnovna _).2 rfl) (T 0 0 0) ((mem_osnovna _).2 rfl)
example := (ABFE_pravokotna 6).2 (T 1 2 0) ((mem_osnovna _).2 rfl) (T 0 0 0) ((mem_osnovna _).2 rfl)
example := (projekcije 6).2.2 (E 6 6 6) (na_premici _ _).2
example := naloga3a.2.2.2.2.2.2 (T 1 1 5) (by simp [ravnina, inner_k]) (T 0 0 0) (by simp [ravnina, inner_k])
example := naloga3b.2.2.2 (T 2 2 5) rfl rfl
example := naloga2c_projekcija.2.2.2.2.2.2.1 (T 1 0 5) (by simp [ravnina, inner_k]) (T 0 0 0) (by simp [ravnina, inner_k])
example := naloga3b_premica.2.2.2.2.2.1 (T 2 2 4) (na_premici _ _).2
example := naloga3_odgovor.1.2 (T 1 2 0) ((mem_osnovna _).2 rfl) (T 0 0 0) ((mem_osnovna _).2 rfl)

end Evklid.Lekcije.MAT_SS_3.PremiceInRavnineVProstoru
