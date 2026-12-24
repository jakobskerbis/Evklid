/-
vir: content/lessons/UNI-UMFE-MEHTEH/kristalna-zgradba-kovin.md
sha256: 9e8a29b7f79e2876e5599e2c9280d7e278b81e981b7255788dcfc89dba93d5e2
Model: atomi so točke mreže s celimi koordinatami v enotah a/2 (`PK`, `KPC`, `KPloC`), osnovna celica je kocka [0,2]³. Atom prispeva celici delež 1/(število celic, ki ga vsebujejo).
Trde krogle s polmerom r se dotikajo (`Dotik`), ko je najmanjša razdalja med središči dveh atomov 2r; iz tega so izpeljane zveze med a in r, sosedje in faktor zapolnitve (prostornina krogle
je Lebesguova mera). Dolžine so v nm, kjer lekcija preračuna v cm, je 1 nm = 10⁻⁷ cm; mase so v g, molske mase v g/mol. »≈« so meje na pol enote zadnjega zapisanega mesta, za natančno vrednost
in za račun z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: mreža HGZ (6 atomov, 12 sosedov, 0,74), katere kovine imajo katero mrežo, alotropija in temperature premen, polmeri, molske mase in mrežni parametri (podatki), največje praznine v mreži,
kristalne napake, dislokacije, Burgersov vektor, utrjanje, izpeljava Hall-Petcheve zveze (tu je predpostavka), risba s krogi, sklep iz razmerja a/r na baker, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFE_MEHTEH.KristalnaZgradbaKovin

open Real MeasureTheory Set

/-! ## Orodje -/

/-- pomozno -/
theorem delj {a b x e : ℝ} (hb : 0 < b) (h1 : (x - e) * b < a) (h2 : a < (x + e) * b) : |a / b - x| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

/-- pomozno -/
theorem kor {x a e : ℝ} (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-- Točka s celimi koordinatami v enotah a/2. -/
abbrev T := ℤ × ℤ × ℤ

/-- Preprosta kubična mreža: vse koordinate so sode (samo oglišča). -/
def PK (p : T) : Prop := p.1 % 2 = 0 ∧ p.2.1 % 2 = 0 ∧ p.2.2 % 2 = 0
/-- Kubična prostorsko centrirana mreža: koordinate so vse sode (oglišča) ali vse lihe (središča). -/
def KPC (p : T) : Prop := p.1 % 2 = p.2.1 % 2 ∧ p.2.1 % 2 = p.2.2 % 2
/-- Kubična ploskovno centrirana mreža: vsota koordinat je soda (oglišča in središča ploskev). -/
def KPloC (p : T) : Prop := (p.1 + p.2.1 + p.2.2) % 2 = 0

instance : DecidablePred PK := fun _ => inferInstanceAs (Decidable (_ ∧ _))
instance : DecidablePred KPC := fun _ => inferInstanceAs (Decidable (_ ∧ _))
instance : DecidablePred KPloC := fun _ => inferInstanceAs (Decidable (_ = _))

/-- Kocka celih točk med m in n. -/
def kocka (m n : ℤ) : Finset T := Finset.Icc m n ×ˢ Finset.Icc m n ×ˢ Finset.Icc m n

/-- Število osnovnih celic (kock [2v, 2v + 2]³), ki vsebujejo točko p celice [0,2]³; take celice imajo v med −1 in 1. -/
def celic (p : T) : ℕ := ((kocka (-1) 1).filter fun v =>
  (2 * v.1 ≤ p.1 ∧ p.1 ≤ 2 * v.1 + 2) ∧ (2 * v.2.1 ≤ p.2.1 ∧ p.2.1 ≤ 2 * v.2.1 + 2) ∧ (2 * v.2.2 ≤ p.2.2 ∧ p.2.2 ≤ 2 * v.2.2 + 2)).card

/-- Število atomov na celico: vsota deležev atomov mreže R, ki ležijo v celici [0,2]³. -/
def atomov (R : T → Prop) [DecidablePred R] : ℚ := ∑ p ∈ kocka 0 2 with R p, (1 / celic p : ℚ)

/-- Oglišča celice. -/
def oglisca : Finset T := (kocka 0 2).filter PK
/-- Središča ploskev celice. -/
def ploskve : Finset T := {(1, 1, 0), (1, 1, 2), (1, 0, 1), (1, 2, 1), (0, 1, 1), (2, 1, 1)}

/-- KPC je kocka z atomi v 8 ogliščih in enim v središču, KPloC z atomi v ogliščih in na 6 ploskvah.
pomozno -/
theorem sestava : (kocka 0 2).filter KPC = oglisca ∪ {(1, 1, 1)} ∧ (kocka 0 2).filter KPloC = oglisca ∪ ploskve ∧ oglisca.card = 8 ∧ ploskve.card = 6 := by decide +kernel

/-- pomozno -/
theorem delezi : (∀ p ∈ oglisca, celic p = 8) ∧ (∀ p ∈ ploskve, celic p = 2) ∧ celic (1, 1, 1) = 1 := by decide +kernel

/-- pomozno -/
theorem stevila : atomov PK = 1 ∧ atomov KPC = 2 ∧ atomov KPloC = 4 := by decide +kernel

/-- Kvadrat razdalje v enotah (a/2)². -/
def N (p q : T) : ℤ := (p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2

/-- Lega točke p v prostoru pri mrežnem parametru a. -/
noncomputable def lega (a : ℝ) (p : T) : EuclideanSpace ℝ (Fin 3) := !₂[a / 2 * p.1, a / 2 * p.2.1, a / 2 * p.2.2]

/-- pomozno -/
theorem razdalja {a : ℝ} (ha : 0 ≤ a) (p q : T) : dist (lega a p) (lega a q) = a / 2 * √(N p q) := by
  have e : (a / 2 * p.1 - a / 2 * q.1) ^ 2 + (a / 2 * p.2.1 - a / 2 * q.2.1) ^ 2 + (a / 2 * p.2.2 - a / 2 * q.2.2) ^ 2 = (a / 2) ^ 2 * (N p q : ℝ) := by
    simp only [N]; push_cast; ring
  rw [EuclideanSpace.dist_eq]
  simp only [Fin.sum_univ_three, Real.dist_eq, sq_abs, lega]
  simp only [PiLp.toLp_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  rw [e, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (by linarith)]

/-- Trde krogle s polmerom r v vseh točkah mreže R se dotikajo: najmanjša razdalja med središči dveh različnih atomov je 2r. -/
def Dotik (R : T → Prop) (a r : ℝ) : Prop := IsLeast {d | ∃ p q, R p ∧ R q ∧ p ≠ q ∧ d = dist (lega a p) (lega a q)} (2 * r)

/-- pomozno -/
theorem dotik {R : T → Prop} {m : ℤ} (h : ∀ p q, R p → R q → p ≠ q → m ≤ N p q) (p₀ q₀ : T) (hp : R p₀) (hq : R q₀) (hn : p₀ ≠ q₀) (hm : N p₀ q₀ = m) {a r : ℝ} (ha : 0 < a) :
    Dotik R a r ↔ 2 * r = a / 2 * √m := by
  have k : IsLeast {d | ∃ p q, R p ∧ R q ∧ p ≠ q ∧ d = dist (lega a p) (lega a q)} (a / 2 * √m) := by
    refine ⟨⟨p₀, q₀, hp, hq, hn, by rw [razdalja ha.le, hm]⟩, ?_⟩
    rintro _ ⟨p, q, h1, h2, h3, rfl⟩
    rw [razdalja ha.le]
    have : (m : ℝ) ≤ N p q := by exact_mod_cast h p q h1 h2 h3
    gcongr
  exact ⟨fun h => IsLeast.unique h k, fun h => by rw [Dotik, h]; exact k⟩

/-- pomozno -/
theorem majhen {x y z c : ℤ} (h : x ^ 2 + y ^ 2 + z ^ 2 ≤ c) (hc : c ≤ 3) : (-1 ≤ x ∧ x ≤ 1) ∧ (-1 ≤ y ∧ y ≤ 1) ∧ (-1 ≤ z ∧ z ≤ 1) := by
  have hx := sq_nonneg x
  have hy := sq_nonneg y
  have hz := sq_nonneg z
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> nlinarith

/-- pomozno -/
theorem najblizji_pk (p q : T) (hp : PK p) (hq : PK q) (hn : p ≠ q) : 4 ≤ N p q := by
  obtain ⟨p1, p2, p3⟩ := p
  obtain ⟨q1, q2, q3⟩ := q
  simp only [PK, N, Ne, Prod.mk.injEq] at *
  by_contra h
  have m := majhen (x := p1 - q1) (y := p2 - q2) (z := p3 - q3) (c := 3) (by omega) le_rfl
  omega

/-- pomozno -/
theorem najblizji_kpc (p q : T) (hp : KPC p) (hq : KPC q) (hn : p ≠ q) : 3 ≤ N p q := by
  obtain ⟨p1, p2, p3⟩ := p
  obtain ⟨q1, q2, q3⟩ := q
  simp only [KPC, N, Ne, Prod.mk.injEq] at *
  by_contra h
  have m := majhen (x := p1 - q1) (y := p2 - q2) (z := p3 - q3) (c := 2) (by omega) (by norm_num)
  obtain ⟨x, hx⟩ : ∃ x, x = p1 - q1 := ⟨_, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y, y = p2 - q2 := ⟨_, rfl⟩
  obtain ⟨z, hz⟩ : ∃ z, z = p3 - q3 := ⟨_, rfl⟩
  rw [← hx, ← hy, ← hz] at h m
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩⟩ := m
  interval_cases x <;> interval_cases y <;> interval_cases z <;> omega

/-- pomozno -/
theorem najblizji_kploc (p q : T) (hp : KPloC p) (hq : KPloC q) (hn : p ≠ q) : 2 ≤ N p q := by
  obtain ⟨p1, p2, p3⟩ := p
  obtain ⟨q1, q2, q3⟩ := q
  simp only [KPloC, N, Ne, Prod.mk.injEq] at *
  by_contra h
  have m := majhen (x := p1 - q1) (y := p2 - q2) (z := p3 - q3) (c := 1) (by omega) (by norm_num)
  obtain ⟨x, hx⟩ : ∃ x, x = p1 - q1 := ⟨_, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y, y = p2 - q2 := ⟨_, rfl⟩
  obtain ⟨z, hz⟩ : ∃ z, z = p3 - q3 := ⟨_, rfl⟩
  rw [← hx, ← hy, ← hz] at h m
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩⟩ := m
  interval_cases x <;> interval_cases y <;> interval_cases z <;> omega

/-- pomozno -/
theorem dotik_pk {a r : ℝ} (ha : 0 < a) : Dotik PK a r ↔ a = 2 * r := by
  rw [dotik najblizji_pk (0, 0, 0) (2, 0, 0) (by decide) (by decide) (by decide) (by decide) ha, show ((4 : ℤ) : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem dotik_kpc4 {a r : ℝ} (ha : 0 < a) : Dotik KPC a r ↔ a * √3 = 4 * r := by
  rw [dotik najblizji_kpc (0, 0, 0) (1, 1, 1) (by decide) (by decide) (by decide) (by decide) ha, show ((3 : ℤ) : ℝ) = 3 by norm_num]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem dotik_kploc4 {a r : ℝ} (ha : 0 < a) : Dotik KPloC a r ↔ a * √2 = 4 * r := by
  rw [dotik najblizji_kploc (0, 0, 0) (1, 1, 0) (by decide) (by decide) (by decide) (by decide) ha, show ((2 : ℤ) : ℝ) = 2 by norm_num]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem k3 : 0 < √3 ∧ √3 * √3 = 3 := ⟨by positivity, Real.mul_self_sqrt (by norm_num)⟩
/-- pomozno -/
theorem k2 : 0 < √2 ∧ √2 * √2 = 2 := ⟨by positivity, Real.mul_self_sqrt (by norm_num)⟩
/-- pomozno -/
theorem m3 : 1.73205 < √3 ∧ √3 < 1.73206 := by
  have := abs_lt.1 (kor (x := 3) (a := 1.732055) (e := 0.000005) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> linarith [this.1, this.2]
/-- pomozno -/
theorem m2 : 1.41421 < √2 ∧ √2 < 1.41422 := by
  have := abs_lt.1 (kor (x := 2) (a := 1.414215) (e := 0.000005) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> linarith [this.1, this.2]

/-- pomozno -/
theorem dotik_kpc {a r : ℝ} (ha : 0 < a) : Dotik KPC a r ↔ a = 4 * r / √3 := by rw [dotik_kpc4 ha, eq_div_iff k3.1.ne']

/-- pomozno -/
theorem dotik_kploc {a r : ℝ} (ha : 0 < a) : Dotik KPloC a r ↔ a = 2 * √2 * r := by
  rw [dotik_kploc4 ha]
  constructor
  · intro h; linear_combination (√2 / 2) * h - a / 2 * k2.2
  · rintro rfl; linear_combination 2 * r * k2.2

/-- Najbližji sosedje atoma p v mreži R: atomi na razdalji 2r, kjer je kvadrat najmanjše razdalje m. -/
def sosedi (R : T → Prop) (m : ℤ) (p : T) : Set T := {q | R q ∧ N p q = m}

/-- pomozno -/
theorem stevilo_sosedov {R : T → Prop} [DecidablePred R] {m : ℤ} (hm : m ≤ 3) (h : ∀ p q : T, R p → (R q ↔ R (q - p))) (p : T) (hp : R p) :
    (sosedi R m p).ncard = ((kocka (-1) 1).filter fun v => R v ∧ N 0 v = m).card := by
  have e : sosedi R m p = (fun v => p + v) '' ((kocka (-1) 1).filter fun v => R v ∧ N 0 v = m : Finset T) := by
    ext q
    simp only [sosedi, Set.mem_ofPred_eq, Set.mem_image, Finset.coe_filter]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨q - p, ⟨?_, (h p q hp).1 h1, ?_⟩, by abel⟩
      · have := majhen (x := q.1 - p.1) (y := q.2.1 - p.2.1) (z := q.2.2 - p.2.2) (c := m) (by simp only [N] at h2; linarith) hm
        simp only [kocka, Finset.mem_product, Finset.mem_Icc, Prod.fst_sub, Prod.snd_sub]
        exact this
      · rw [← h2]; simp only [N, Prod.fst_sub, Prod.snd_sub, Prod.fst_zero, Prod.snd_zero]; ring
    · rintro ⟨v, ⟨-, h2, h3⟩, rfl⟩
      refine ⟨(h p _ hp).2 (by simpa using h2), ?_⟩
      rw [← h3]; simp only [N, Prod.fst_add, Prod.snd_add, Prod.fst_zero, Prod.snd_zero]; ring
  rw [e, Set.ncard_image_of_injective _ (add_right_injective p), Set.ncard_coe_finset]

/-- Vsak atom v KPC ima 8 najbližjih sosedov, v KPloC 12.
pomozno -/
theorem sosedje : (∀ p, KPC p → (sosedi KPC 3 p).ncard = 8) ∧ ∀ p, KPloC p → (sosedi KPloC 2 p).ncard = 12 := by
  refine ⟨fun p hp => ?_, fun p hp => ?_⟩
  · rw [stevilo_sosedov le_rfl (fun p q h => by simp only [KPC, Prod.fst_sub, Prod.snd_sub] at *; omega) p hp]; decide +kernel
  · rw [stevilo_sosedov (by norm_num) (fun p q h => by simp only [KPloC, Prod.fst_sub, Prod.snd_sub] at *; omega) p hp]; decide +kernel

/-- Faktor zapolnitve: prostornina n krogel s polmerom r, deljena s prostornino celice a³. -/
noncomputable def zapolnitev (n r a : ℝ) : ℝ := n * volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r) / a ^ 3

/-- pomozno -/
theorem krogla {r : ℝ} (hr : 0 ≤ r) : volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r) = 4 / 3 * π * r ^ 3 := by
  rw [Measure.real, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr,
    ENNReal.toReal_ofReal (by have := pi_pos; positivity)]
  ring

/-- Polmer je pozitiven, ko je a pozitiven.
pomozno -/
theorem polmer_poz {a r c : ℝ} (ha : 0 < a) (hc : 0 < c) (h : a * c = 4 * r) : 0 < r := by have := mul_pos ha hc; linarith

/-- pomozno -/
theorem f_kpc {a r : ℝ} (ha : 0 < a) (h : Dotik KPC a r) : zapolnitev 2 r a = π * √3 / 8 := by
  have hr := polmer_poz ha k3.1 ((dotik_kpc4 ha).1 h)
  have e := (dotik_kpc ha).1 h
  have k := k3
  have c : a ^ 3 = 64 * r ^ 3 / (3 * √3) := by
    rw [e, div_pow, show √3 ^ 3 = 3 * √3 by rw [pow_succ, sq, k.2]]; ring
  rw [zapolnitev, krogla hr.le, c]
  field_simp
  nlinarith [k.2]

/-- pomozno -/
theorem f_kploc {a r : ℝ} (ha : 0 < a) (h : Dotik KPloC a r) : zapolnitev 4 r a = π / (3 * √2) := by
  have hr := polmer_poz ha k2.1 ((dotik_kploc4 ha).1 h)
  have e := (dotik_kploc ha).1 h
  have k := k2
  have c : a ^ 3 = 16 * √2 * r ^ 3 := by rw [e]; linear_combination 8 * √2 * r ^ 3 * k.2
  rw [zapolnitev, krogla hr.le, c]
  field_simp
  norm_num

/-- pomozno -/
theorem f_meji : |π * √3 / 8 - 0.6802| < 0.0001 ∧ |π / (3 * √2) - 0.74048| < 0.00001 := by
  have p := pi_meji
  have a := m3
  have b := m2
  refine ⟨?_, delj (by linarith [k2.1]) (by linarith) (by linarith)⟩
  rw [abs_lt]; constructor <;> nlinarith [mul_pos (sub_pos.2 p.1) (sub_pos.2 a.1), mul_pos (sub_pos.2 p.2) (sub_pos.2 a.2)]

/-! ## Razlaga -/

/-- Celica z atomi samo v ogliščih: vsak od 8 atomov pripada 8 celicam.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#samo-oglisca
besedilo: »($8 \cdot \frac{1}{8} = 1$.)« -/
theorem samo_oglisca : (8 : ℚ) * (1 / 8) = 1 ∧ oglisca.card = 8 ∧ (∀ p ∈ oglisca, celic p = 8) ∧ atomov PK = 1 :=
  ⟨by norm_num, sestava.2.2.1, delezi.1, stevila.1⟩

example := samo_oglisca.2.2.1 (0, 0, 0) (by decide)

/-- Število atomov na celico in najbližjih sosedov v KPC: kvadrat najmanjše razdalje med različnima atomoma je 3 (v enotah (a/2)²) in na tej razdalji jih ima vsak atom 8.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#tabela-kpc
besedilo: »| KPC (kubična prostorsko centrirana) | 2 | 8 |« -/
theorem tabela_kpc : atomov KPC = 2 ∧ (∀ p, KPC p → (sosedi KPC 3 p).ncard = 8) ∧ ∀ p q, KPC p → KPC q → p ≠ q → 3 ≤ N p q := ⟨stevila.2.1, sosedje.1, najblizji_kpc⟩

example := tabela_kpc.2.1 (1, 1, 1) (by decide)
example := tabela_kpc.2.2 (1, 1, 1) (0, 0, 0) (by decide) (by decide) (by decide)

/-- Število atomov na celico in najbližjih sosedov v KPloC: kvadrat najmanjše razdalje med različnima atomoma je 2 (v enotah (a/2)²) in na tej razdalji jih ima vsak atom 12.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#tabela-kploc
besedilo: »| KPloC (kubična ploskovno centrirana) | 4 | 12 |« -/
theorem tabela_kploc : atomov KPloC = 4 ∧ (∀ p, KPloC p → (sosedi KPloC 2 p).ncard = 12) ∧ ∀ p q, KPloC p → KPloC q → p ≠ q → 2 ≤ N p q := ⟨stevila.2.2, sosedje.2, najblizji_kploc⟩

example := tabela_kploc.2.1 (1, 1, 0) (by decide)
example := tabela_kploc.2.2 (1, 1, 0) (0, 0, 0) (by decide) (by decide) (by decide)

/-- Dolžini diagonal kot razdalji med oglišči celice; na diagonali so ob dotiku štirje polmeri.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#kje-se-dotikajo
besedilo: »V KPC se dotikajo vzdolž telesne diagonale kocke, ki ima dolžino $a\sqrt{3}$, na njej pa so štirje polmeri. V KPloC se dotikajo vzdolž diagonale ploskve, $a\sqrt{2}$, ki prav tako meri štiri polmere« -/
theorem kje_se_dotikajo (a r : ℝ) (ha : 0 < a) : dist (lega a (0, 0, 0)) (lega a (2, 2, 2)) = a * √3 ∧ (Dotik KPC a r ↔ a * √3 = 4 * r) ∧
    dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = a * √2 ∧ (Dotik KPloC a r ↔ a * √2 = 4 * r) := by
  refine ⟨?_, dotik_kpc4 ha, ?_, dotik_kploc4 ha⟩
  · rw [razdalja ha.le, show ((N (0, 0, 0) (2, 2, 2) : ℤ) : ℝ) = 2 ^ 2 * 3 by norm_num [N], Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring
  · rw [razdalja ha.le, show ((N (0, 0, 0) (2, 2, 0) : ℤ) : ℝ) = 2 ^ 2 * 2 by norm_num [N], Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring

example := kje_se_dotikajo 0.2866 0.1241 (by norm_num)

/-- Mrežni parameter KPC: krogle se dotikajo natanko pri tem a.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#parameter-kpc
besedilo: »$$a_\mathrm{KPC} = \frac{4r}{\sqrt{3}}$$« -/
theorem parameter_kpc (a r : ℝ) (ha : 0 < a) : Dotik KPC a r ↔ a = 4 * r / √3 := dotik_kpc ha

example := parameter_kpc 0.2866 0.1241 (by norm_num)

/-- Mrežni parameter KPloC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#parameter-kploc
besedilo: »$$a_\mathrm{KPloC} = 2\sqrt{2}\,r$$« -/
theorem parameter_kploc (a r : ℝ) (ha : 0 < a) : Dotik KPloC a r ↔ a = 2 * √2 * r := dotik_kploc ha

example := parameter_kploc 0.407 0.144 (by norm_num)

/-- pomozno -/
theorem razmerja : |2 * √2 - 2.83| < 0.005 ∧ |4 / √3 - 2.31| < 0.005 := by
  have a := m3
  have b := m2
  refine ⟨by rw [abs_lt]; constructor <;> linarith, delj k3.1 (by linarith) (by linarith)⟩

/-- Pri enakem polmeru r ima KPloC daljši rob.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#daljsi-rob
besedilo: »($2\sqrt{2} \approx 2{,}83$ je več kot $\frac{4}{\sqrt{3}} \approx 2{,}31$, zato KPloC.)« -/
theorem daljsi_rob (a b r : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : Dotik KPC a r) (h2 : Dotik KPloC b r) :
    |2 * √2 - 2.83| < 0.005 ∧ |4 / √3 - 2.31| < 0.005 ∧ 4 / √3 < 2 * √2 ∧ a < b := by
  have hr := polmer_poz ha k3.1 ((dotik_kpc4 ha).1 h1)
  have p := abs_lt.1 razmerja.1
  have q := abs_lt.1 razmerja.2
  have l : 4 / √3 < 2 * √2 := by linarith [p.1, q.2]
  refine ⟨razmerja.1, razmerja.2, l, ?_⟩
  rw [(dotik_kpc ha).1 h1, (dotik_kploc hb).1 h2, mul_div_right_comm]
  exact mul_lt_mul_of_pos_right l hr

/-- Zgled dotika v obeh mrežah s polmerom 1.
pomozno -/
theorem zgled1 : Dotik KPC (4 * 1 / √3) 1 ∧ Dotik KPloC (2 * √2 * 1) 1 := by
  have := k3.1
  have := k2.1
  exact ⟨(dotik_kpc (by positivity)).2 rfl, (dotik_kploc (by positivity)).2 rfl⟩

example := daljsi_rob _ _ 1 (by have := k3.1; positivity) (by have := k2.1; positivity) zgled1.1 zgled1.2

/-- Kristal iz k³ celic: masa vseh atomov, deljena s prostornino kocke z robom ka, je za vsak k enaka.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#gostota
besedilo: »$$\rho = \frac{n \cdot M}{N_\mathrm{A} \cdot a^3}$$« -/
theorem gostota (n M NA a : ℝ) (k : ℕ) (hk : 0 < k) (hN : 0 < NA) (ha : 0 < a) : (k ^ 3 * n) * (M / NA) / (k * a) ^ 3 = n * M / (NA * a ^ 3) := by
  have : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  field_simp

example := gostota 4 26.98 6.022e23 0.4049e-7 5 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primeri -/

/-- Število atomov iz deležev 8 ogliščnih in 6 ploskovnih atomov ter mrežni parameter.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-1-obrazca
besedilo: »$n = 8 \cdot \frac{1}{8} + 6 \cdot \frac{1}{2}$ in $a = 2\sqrt{2}\,r$« -/
theorem primer_1_obrazca (a r : ℝ) (ha : 0 < a) : atomov KPloC = 8 * (1 / 8) + 6 * (1 / 2) ∧ (Dotik KPloC a r ↔ a = 2 * √2 * r) :=
  ⟨by rw [stevila.2.2]; norm_num, dotik_kploc ha⟩

example := primer_1_obrazca 0.407 0.144 (by norm_num)

/-- Delež vseh oglišč.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-1-oglisca
besedilo: »Ogliščni atomi: $8 \cdot \frac{1}{8} = 1$, ker si vsakega deli osem celic.« -/
theorem primer_1_oglisca : ∑ p ∈ oglisca, (1 / celic p : ℚ) = 8 * (1 / 8) ∧ (8 : ℚ) * (1 / 8) = 1 ∧ ∀ p ∈ oglisca, celic p = 8 :=
  ⟨by decide +kernel, by norm_num, delezi.1⟩

example := primer_1_oglisca.2.2 (0, 0, 0) (by decide)

/-- Delež vseh središč ploskev.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-1-ploskve
besedilo: »Ploskovni atomi: $6 \cdot \frac{1}{2} = 3$, ker si vsakega delita dve celici.« -/
theorem primer_1_ploskve : ∑ p ∈ ploskve, (1 / celic p : ℚ) = 6 * (1 / 2) ∧ (6 : ℚ) * (1 / 2) = 3 ∧ ∀ p ∈ ploskve, celic p = 2 :=
  ⟨by decide +kernel, by norm_num, delezi.2.1⟩

example := primer_1_ploskve.2.2 (1, 1, 0) (by decide)

/-- Skupno število atomov na celico KPloC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-1-skupaj
besedilo: »Skupaj: $n = 1 + 3 = 4$.« -/
theorem primer_1_skupaj : atomov KPloC = ∑ p ∈ oglisca, (1 / celic p : ℚ) + ∑ p ∈ ploskve, (1 / celic p : ℚ) ∧ atomov KPloC = 1 + 3 ∧ atomov KPloC = 4 := by
  rw [primer_1_oglisca.1, primer_1_ploskve.1, stevila.2.2]; norm_num

/-- Mrežni parameter zlata.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-1-rob
besedilo: »Atomi se dotikajo vzdolž diagonale ploskve: $a = 2\sqrt{2} \cdot 0{,}144\,\mathrm{nm} \approx 0{,}407\,\mathrm{nm}$.« -/
theorem primer_1_rob (a : ℝ) (ha : 0 < a) (h : Dotik KPloC a 0.144) : a = 2 * √2 * 0.144 ∧ |a - 0.407| < 0.0005 := by
  have e := (dotik_kploc ha).1 h
  have b := m2
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer_1_rob _ (by have := k2.1; positivity) ((dotik_kploc (by have := k2.1; positivity)).2 rfl)

/-- pomozno -/
theorem zelezo {a : ℝ} (ha : 0 < a) (h : Dotik KPC a 0.1241) : 0.28659 < a ∧ a < 0.286601 := by
  have b := m3
  rw [(dotik_kpc ha).1 h]
  constructor
  · rw [lt_div_iff₀ k3.1]; linarith
  · rw [div_lt_iff₀ k3.1]; linarith

/-- pomozno -/
theorem kub {a x y : ℝ} (hx : 0 ≤ x) (h1 : x < a) (h2 : a < y) : x ^ 3 < a ^ 3 ∧ a ^ 3 < y ^ 3 := by
  have : 0 < a := by linarith
  constructor <;> gcongr

/-- Mrežni parameter in gostota kristala (2 atoma na celico, a v cm) za železo.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-2-obrazca
besedilo: »$a = \dfrac{4r}{\sqrt{3}}$, nato $\rho = \dfrac{n \cdot M}{N_\mathrm{A} \cdot a^3}$« -/
theorem primer_2_obrazca (a : ℝ) (ha : 0 < a) (h : Dotik KPC a 0.1241) :
    a = 4 * 0.1241 / √3 ∧ (∀ k : ℕ, 0 < k → (k ^ 3 * 2) * (55.85 / 6.022e23) / (k * (a * 1e-7)) ^ 3 = 2 * 55.85 / (6.022e23 * (a * 1e-7) ^ 3)) ∧
      |2 * 55.85 / (6.022e23 * (a * 1e-7) ^ 3) - 7.88| < 0.005 := by
  have z := zelezo ha h
  have c := kub (by norm_num) z.1 z.2
  refine ⟨(dotik_kpc ha).1 h, fun k hk => gostota 2 55.85 6.022e23 (a * 1e-7) k hk (by norm_num) (by positivity), delj (by positivity) ?_ ?_⟩
  · rw [mul_pow]; norm_num at c ⊢; linarith [c.1, c.2]
  · rw [mul_pow]; norm_num at c ⊢; linarith [c.1, c.2]

/-- Zgled za železo.
pomozno -/
theorem zelezo_zgled : 0 < 4 * 0.1241 / √3 ∧ Dotik KPC (4 * 0.1241 / √3) 0.1241 := by
  have p : 0 < 4 * 0.1241 / √3 := by have := k3.1; positivity
  exact ⟨p, (dotik_kpc p).2 rfl⟩

example := primer_2_obrazca _ zelezo_zgled.1 zelezo_zgled.2

/-- Mrežni parameter železa.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-2-rob
besedilo: »Mrežni parameter: $a = \dfrac{4 \cdot 0{,}1241\,\mathrm{nm}}{\sqrt{3}} \approx 0{,}2866\,\mathrm{nm}$, ker se atomi dotikajo vzdolž telesne diagonale.« -/
theorem primer_2_rob (a : ℝ) (ha : 0 < a) (h : Dotik KPC a 0.1241) : a = 4 * 0.1241 / √3 ∧ |a - 0.2866| < 0.00005 := by
  have z := zelezo ha h
  exact ⟨(dotik_kpc ha).1 h, by rw [abs_lt]; constructor <;> linarith [z.1, z.2]⟩

example := primer_2_rob _ zelezo_zgled.1 zelezo_zgled.2

/-- Faktor nano in faktor centi: nm in cm v metrih. -/
def nm : ℝ := 1e-9
/-- Centimeter v metrih. -/
def cm : ℝ := 1e-2

/-- Pretvorba v centimetre.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-2-centimetri
besedilo: »$0{,}2866\,\mathrm{nm} = 0{,}2866 \cdot 10^{-7}\,\mathrm{cm}$« -/
theorem primer_2_centimetri : 0.2866 * nm = 0.2866e-7 * cm := by norm_num [nm, cm]

/-- Prostornina celice.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-2-prostornina
besedilo: »$a^3 \approx 2{,}354 \cdot 10^{-23}\,\mathrm{cm^3}$.« -/
theorem primer_2_prostornina (a : ℝ) (ha : 0 < a) (h : Dotik KPC a 0.1241) : |(a * 1e-7) ^ 3 - 2.354e-23| < 0.0005e-23 ∧ |(0.2866e-7 : ℝ) ^ 3 - 2.354e-23| < 0.0005e-23 := by
  have z := zelezo ha h
  have c := kub (by norm_num) z.1 z.2
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [mul_pow, abs_lt]; norm_num at c ⊢; constructor <;> linarith [c.1, c.2]

example := primer_2_prostornina _ zelezo_zgled.1 zelezo_zgled.2

/-- Masa mola celic: 2 atoma na celico.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-2-masa
besedilo: »Masa atomov v celici: $n \cdot M = 2 \cdot 55{,}85 = 111{,}7\,\mathrm{g/mol}$.« -/
theorem primer_2_masa : (atomov KPC : ℝ) * 55.85 = 111.7 ∧ (2 : ℝ) * 55.85 = 111.7 := by rw [stevila.2.1]; norm_num

/-- Imenovalec.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-2-imenovalec
besedilo: »$N_\mathrm{A} \cdot a^3 \approx 14{,}18\,\mathrm{cm^3/mol}$.« -/
theorem primer_2_imenovalec (a : ℝ) (ha : 0 < a) (h : Dotik KPC a 0.1241) : |6.022e23 * (a * 1e-7) ^ 3 - 14.18| < 0.005 ∧ |(6.022e23 : ℝ) * 2.354e-23 - 14.18| < 0.005 := by
  have z := zelezo ha h
  have c := kub (by norm_num) z.1 z.2
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [mul_pow, abs_lt]; norm_num at c ⊢; constructor <;> linarith [c.1, c.2]

example := primer_2_imenovalec _ zelezo_zgled.1 zelezo_zgled.2

/-- Gostota iz zaokroženih vrednosti (natančna je v izreku pri obrazcu primera 2).
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-2-gostota
besedilo: »$\rho = \dfrac{111{,}7}{14{,}18}\,\mathrm{g/cm^3} \approx 7{,}88\,\mathrm{g/cm^3}$.« -/
theorem primer_2_gostota : |(111.7 : ℝ) / 14.18 - 7.88| < 0.005 := by norm_num [abs_lt]

/-- Iz gostote izraženo število atomov na celico; masa m vsebuje (m/M)·N_A atomov in zato (m/M)·N_A/n celic: masa vsake je nM/N_A.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-3-obrazca
besedilo: »$n = \dfrac{\rho \cdot N_\mathrm{A} \cdot a^3}{M}$, nato $N_\mathrm{c} = \dfrac{m}{M} \cdot \dfrac{N_\mathrm{A}}{n}$« -/
theorem primer_3_obrazca (ρ n M NA a m c : ℝ) (hM : 0 < M) (hN : 0 < NA) (ha : 0 < a) (hn : 0 < n) :
    (ρ = n * M / (NA * a ^ 3) ↔ n = ρ * NA * a ^ 3 / M) ∧ (m = c * (n * (M / NA)) ↔ c = m / M * (NA / n)) := by
  constructor
  · rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  · constructor
    · rintro rfl; field_simp
    · rintro rfl; field_simp

example := primer_3_obrazca 2.70 4 26.98 6.022e23 0.4049e-7 27 1.5e23 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prostornina celice aluminija.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-3-prostornina
besedilo: »$a^3 = (0{,}4049 \cdot 10^{-7}\,\mathrm{cm})^3 \approx 6{,}638 \cdot 10^{-23}\,\mathrm{cm^3}$.« -/
theorem primer_3_prostornina : 0.4049 * nm = 0.4049e-7 * cm ∧ |(0.4049e-7 : ℝ) ^ 3 - 6.638e-23| < 0.0005e-23 := by norm_num [nm, cm, abs_lt]

/-- Števec.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-3-stevec
besedilo: »$\rho \cdot N_\mathrm{A} \cdot a^3 \approx 107{,}9\,\mathrm{g/mol}$.« -/
theorem primer_3_stevec : |(2.70 : ℝ) * 6.022e23 * 0.4049e-7 ^ 3 - 107.9| < 0.05 := by norm_num [abs_lt]

/-- Celo število atomov na celico, najbližje izračunanemu, je 4, kar je KPloC in ne KPC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-3-mreza
besedilo: »$n = \dfrac{107{,}9}{26{,}98} \approx 4{,}00$. Štirje atomi na celico pomenijo KPloC.« -/
theorem primer_3_mreza (n : ℝ) (h : 2.70 = n * 26.98 / (6.022e23 * 0.4049e-7 ^ 3)) :
    |n - 4.00| < 0.005 ∧ |(107.9 : ℝ) / 26.98 - 4.00| < 0.005 ∧ (∀ k : ℕ, |n - k| < 0.5 → k = 4) ∧ atomov KPloC = 4 ∧ atomov KPC ≠ 4 := by
  have e : n = 2.70 * 6.022e23 * 0.4049e-7 ^ 3 / 26.98 := (primer_3_obrazca 2.70 n 26.98 6.022e23 0.4049e-7 1 1 (by norm_num) (by norm_num) (by norm_num)
    (by by_contra hn
        have : n * 26.98 / (6.022e23 * 0.4049e-7 ^ 3) ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) (by norm_num)
        linarith)).1.1 h
  have a : |n - 4.00| < 0.005 := by rw [e]; norm_num [abs_lt]
  refine ⟨a, by norm_num [abs_lt], fun k hk => ?_, stevila.2.2, by rw [stevila.2.1]; norm_num⟩
  rw [abs_lt] at a hk
  have h1 : (3 : ℝ) < k := by linarith [a.1, hk.2]
  have h2 : (k : ℝ) < 5 := by linarith [a.2, hk.1]
  have : 3 < k := by exact_mod_cast h1
  have : k < 5 := by exact_mod_cast h2
  omega

example := primer_3_mreza (2.70 * (6.022e23 * 0.4049e-7 ^ 3) / 26.98) (by norm_num)

/-- Število atomov v 27 g.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-3-atomi
besedilo: »$\dfrac{27}{26{,}98} \cdot 6{,}022 \cdot 10^{23} \approx 6{,}03 \cdot 10^{23}$.« -/
theorem primer_3_atomi : |(27 : ℝ) / 26.98 * 6.022e23 - 6.03e23| < 0.005e23 := by norm_num [abs_lt]

/-- Število celic.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-3-celice
besedilo: »$\dfrac{6{,}03 \cdot 10^{23}}{4} \approx 1{,}5 \cdot 10^{23}$.« -/
theorem primer_3_celice : |(6.03e23 : ℝ) / 4 - 1.5e23| < 0.05e23 ∧ |(27 : ℝ) / 26.98 * (6.022e23 / 4) - 1.5e23| < 0.05e23 := by norm_num [abs_lt]

/-- Prostornina n krogel, deljena s prostornino celice.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-4-obrazec
besedilo: »$f = \dfrac{n \cdot \frac{4}{3}\pi r^3}{a^3}$« -/
theorem primer_4_obrazec (n r a : ℝ) (hr : 0 ≤ r) : n * volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r) / a ^ 3 = n * (4 / 3 * π * r ^ 3) / a ^ 3 := by rw [krogla hr]

example := primer_4_obrazec 2 0.1241 0.2866 (by norm_num)

/-- Prostornina dveh atomov (krogel).
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-4-atomi
besedilo: »Prostornina atomov v celici: $2 \cdot \frac{4}{3}\pi r^3 = \frac{8}{3}\pi r^3$.« -/
theorem primer_4_atomi (r : ℝ) (hr : 0 ≤ r) : atomov KPC = 2 ∧ 2 * volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r) = 2 * (4 / 3 * π * r ^ 3) ∧
    2 * (4 / 3 * π * r ^ 3) = 8 / 3 * π * r ^ 3 := ⟨stevila.2.1, by rw [krogla hr], by ring⟩

example := primer_4_atomi 0.1241 (by norm_num)

/-- Prostornina celice KPC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-4-celica
besedilo: »Prostornina celice: $a^3 = \dfrac{64\,r^3}{3\sqrt{3}}$, ker je $(\sqrt{3})^3 = 3\sqrt{3}$.« -/
theorem primer_4_celica (a r : ℝ) (ha : 0 < a) (h : Dotik KPC a r) : √3 ^ 3 = 3 * √3 ∧ a ^ 3 = 64 * r ^ 3 / (3 * √3) := by
  have k : √3 ^ 3 = 3 * √3 := by rw [pow_succ, sq, k3.2]
  exact ⟨k, by rw [(dotik_kpc ha).1 h, div_pow, k]; ring⟩

example := primer_4_celica _ _ zelezo_zgled.1 zelezo_zgled.2

/-- Faktor zapolnitve KPC za vsak polmer.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#primer-4-odgovor
besedilo: »$f = \dfrac{\frac{8}{3}\pi r^3 \cdot 3\sqrt{3}}{64\,r^3} = \dfrac{\pi\sqrt{3}}{8} \approx 0{,}68$. Atomi zapolnijo $68\,\%$ prostora, ne glede na to, kako veliki so.« -/
theorem primer_4_odgovor (a r : ℝ) (ha : 0 < a) (h : Dotik KPC a r) :
    zapolnitev 2 r a = 8 / 3 * π * r ^ 3 * (3 * √3) / (64 * r ^ 3) ∧ zapolnitev 2 r a = π * √3 / 8 ∧ |zapolnitev 2 r a - 0.68| < 0.005 := by
  have hr := polmer_poz ha k3.1 ((dotik_kpc4 ha).1 h)
  have f := f_kpc ha h
  have m := abs_lt.1 f_meji.1
  refine ⟨by rw [f]; field_simp; norm_num, f, ?_⟩
  rw [f, abs_lt]; constructor <;> linarith [m.1, m.2]

example := primer_4_odgovor _ _ zelezo_zgled.1 zelezo_zgled.2

/-! ## Pogoste napake in povzetek -/

/-- Narisanih krogel (točk mreže v zaprti celici) je v KPC 9 in v KPloC 14, celici pa pripadata 2 oziroma 4 atomi.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#vsak-cel
besedilo: »Kdor prešteje vse narisane krogle, dobi za KPC 9 in za KPloC 14 atomov. Narobe: atom v oglišču si deli 8 celic, atom na ploskvi 2. Pravilno: KPC ima 2, KPloC 4 atome na celico.« -/
theorem vsak_cel : ((kocka 0 2).filter KPC).card = 9 ∧ ((kocka 0 2).filter KPloC).card = 14 ∧ (∀ p ∈ oglisca, celic p = 8) ∧ (∀ p ∈ ploskve, celic p = 2) ∧
    atomov KPC = 2 ∧ atomov KPloC = 4 := ⟨by decide +kernel, by decide +kernel, delezi.1, delezi.2.1, stevila.2.1, stevila.2.2⟩

example := vsak_cel.2.2.1 (0, 0, 0) (by decide)

/-- V vsaki od treh mrež je a natanko določen z r; a = 2r je pogoj dotika v preprosti kubični mreži, v KPC in KPloC pa za r > 0 nikoli.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#rob-ni-2r
besedilo: »To velja le za preprosto kubično mrežo, kjer se atomi dotikajo vzdolž roba. V KPC se dotikajo vzdolž telesne diagonale ($a = \frac{4r}{\sqrt{3}}$), v KPloC vzdolž diagonale ploskve ($a = 2\sqrt{2}\,r$).« -/
theorem rob_ni_2r (a r : ℝ) (ha : 0 < a) : (Dotik PK a r ↔ a = 2 * r) ∧ (Dotik KPC a r ↔ a = 4 * r / √3) ∧ (Dotik KPloC a r ↔ a = 2 * √2 * r) ∧
    (Dotik KPC a r → a ≠ 2 * r) ∧ (Dotik KPloC a r → a ≠ 2 * r) := by
  have x := m3
  have y := m2
  refine ⟨dotik_pk ha, dotik_kpc ha, dotik_kploc ha, fun h e => ?_, fun h e => ?_⟩
  · have := (dotik_kpc4 ha).1 h; nlinarith
  · have := (dotik_kploc4 ha).1 h; nlinarith

example := (rob_ni_2r _ 0.1241 zelezo_zgled.1).2.2.2.1 zelezo_zgled.2

/-- Povzetek za KPC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#povzetek-kpc
besedilo: »KPC: 2 atoma na celico, 8 sosedov, $a = \frac{4r}{\sqrt{3}}$, $f = 0{,}68$« -/
theorem povzetek_kpc (a r : ℝ) (ha : 0 < a) (h : Dotik KPC a r) : atomov KPC = 2 ∧ (∀ p, KPC p → (sosedi KPC 3 p).ncard = 8) ∧ a = 4 * r / √3 ∧ |zapolnitev 2 r a - 0.68| < 0.005 :=
  ⟨stevila.2.1, sosedje.1, (dotik_kpc ha).1 h, (primer_4_odgovor a r ha h).2.2⟩

example := povzetek_kpc _ _ zelezo_zgled.1 zelezo_zgled.2

/-- Povzetek za KPloC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#povzetek-kploc
besedilo: »KPloC: 4 atomi, 12 sosedov, $a = 2\sqrt{2}\,r$, $f = 0{,}74$« -/
theorem povzetek_kploc (a r : ℝ) (ha : 0 < a) (h : Dotik KPloC a r) :
    atomov KPloC = 4 ∧ (∀ p, KPloC p → (sosedi KPloC 2 p).ncard = 12) ∧ a = 2 * √2 * r ∧ |zapolnitev 4 r a - 0.74| < 0.005 := by
  have m := abs_lt.1 f_meji.2
  refine ⟨stevila.2.2, sosedje.2, (dotik_kploc ha).1 h, ?_⟩
  rw [f_kploc ha h, abs_lt]; constructor <;> linarith [m.1, m.2]

example := povzetek_kploc _ _ (by have := k2.1; positivity) zgled1.2

/-- Gostota ene celice: masa n atomov M/N_A v prostornini a³.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#gostota-celice
besedilo: »$\rho = \frac{n M}{N_\mathrm{A} a^3}$.« -/
theorem gostota_celice (ρ n M NA a : ℝ) (hN : 0 < NA) (ha : 0 < a) : ρ * a ^ 3 = n * (M / NA) ↔ ρ = n * M / (NA * a ^ 3) := by
  rw [eq_div_iff (by positivity)]
  constructor
  · intro h
    calc ρ * (NA * a ^ 3) = (ρ * a ^ 3) * NA := by ring
      _ = n * M := by rw [h]; field_simp
  · intro h; rw [← mul_div_assoc, ← h]; field_simp

example := gostota_celice 2.7 4 26.98 6.022e23 0.4049e-7 (by norm_num) (by norm_num)

/-- Smer dotika: v KPC je najbližji par oglišče–središče celice (vzdolž telesne diagonale), v KPloC oglišče–središče ploskve (vzdolž diagonale ploskve).
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#zvezi-iz-smeri
besedilo: »$a = \frac{4r}{\sqrt{3}}$ (KPC) in $a = 2\sqrt{2}\,r$ (KPloC) iz smeri, v kateri se atomi dotikajo;« -/
theorem zvezi_iz_smeri (a r : ℝ) (ha : 0 < a) :
    (Dotik KPC a r ↔ dist (lega a (0, 0, 0)) (lega a (1, 1, 1)) = 2 * r) ∧ (Dotik KPC a r ↔ a = 4 * r / √3) ∧
      (Dotik KPloC a r ↔ dist (lega a (0, 0, 0)) (lega a (1, 1, 0)) = 2 * r) ∧ (Dotik KPloC a r ↔ a = 2 * √2 * r) := by
  refine ⟨?_, dotik_kpc ha, ?_, dotik_kploc ha⟩
  · rw [dotik_kpc4 ha, razdalja ha.le, show ((N (0, 0, 0) (1, 1, 1) : ℤ) : ℝ) = 3 by norm_num [N]]; constructor <;> intro h <;> linarith
  · rw [dotik_kploc4 ha, razdalja ha.le, show ((N (0, 0, 0) (1, 1, 0) : ℤ) : ℝ) = 2 by norm_num [N]]; constructor <;> intro h <;> linarith

example := zvezi_iz_smeri 0.2866 0.1241 (by norm_num)

/-- Gostota iz mase in prostornine kristala iz k³ celic ter faktorja zapolnitve obeh mrež iz dotika krogel.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#izpeljava-gostote-in-zapolnitve
besedilo: »izpeljavo enačbe $\rho = \frac{n M}{N_\mathrm{A} a^3}$ in izpeljavo faktorja zapolnitve za KPC in KPloC;« -/
theorem izpeljava_gostote (n M NA a r b s : ℝ) (k : ℕ) (hk : 0 < k) (hN : 0 < NA) (ha : 0 < a) (hb : 0 < b) (h1 : Dotik KPC a r) (h2 : Dotik KPloC b s) :
    (k ^ 3 * n) * (M / NA) / (k * a) ^ 3 = n * M / (NA * a ^ 3) ∧ zapolnitev 2 r a = π * √3 / 8 ∧ zapolnitev 4 s b = π / (3 * √2) :=
  ⟨gostota n M NA a k hk hN ha, f_kpc ha h1, f_kploc hb h2⟩

example := izpeljava_gostote 2 55.85 6.022e23 _ _ _ _ 3 (by norm_num) (by norm_num) (by have := k3.1; positivity) (by have := k2.1; positivity) zgled1.1 zgled1.2

/-! ## Naloga 1 -/

/-- Prostornina na atom v KPC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-kpc
besedilo: »$\dfrac{0{,}2903^3}{2}\,\mathrm{nm^3} \approx 0{,}012232\,\mathrm{nm^3}$.« -/
theorem naloga_1_kpc : |(0.2903 : ℝ) ^ 3 / 2 - 0.012232| < 0.0000005 := by norm_num [abs_lt]

/-- Prostornina na atom v KPloC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-kploc
besedilo: »$\dfrac{0{,}3647^3}{4}\,\mathrm{nm^3} \approx 0{,}012127\,\mathrm{nm^3}$.« -/
theorem naloga_1_kploc : |(0.3647 : ℝ) ^ 3 / 4 - 0.012127| < 0.0000005 := by norm_num [abs_lt]

/-- Razmerje prostornin istih atomov po premeni in pred njo.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-razmerje
besedilo: »Razmerje prostornin: $\dfrac{0{,}012127}{0{,}012232} \approx 0{,}9914$. Prostornina se zmanjša za približno $0{,}86\,\%$.« -/
theorem naloga_1_razmerje : |(0.012127 : ℝ) / 0.012232 - 0.9914| < 0.00005 ∧ |(0.3647 : ℝ) ^ 3 / 4 / (0.2903 ^ 3 / 2) - 0.9914| < 0.00005 ∧
    |(1 - (0.3647 : ℝ) ^ 3 / 4 / (0.2903 ^ 3 / 2)) * 100 - 0.86| < 0.005 := by norm_num [abs_lt]

/-- Faktor dolžin x je pozitiven tretji koren razmerja prostornin; y je tretji koren zaokrožene vrednosti. Skrček v odstotkih in v mm pri palici 500 mm.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-dolzina
besedilo: »Dolžina se spremeni s tretjim korenom tega razmerja: $\sqrt[3]{0{,}9914} \approx 0{,}9971$. Palica se skrči za približno $0{,}29\,\%$, to je za okoli $1{,}4\,\mathrm{mm}$.« -/
theorem naloga_1_dolzina (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (h : x ^ 3 = 0.3647 ^ 3 / 4 / (0.2903 ^ 3 / 2)) (g : y ^ 3 = 0.9914) :
    |y - 0.9971| < 0.00005 ∧ |(1 - x) * 100 - 0.29| < 0.005 ∧ |500 * (1 - x) - 1.4| < 0.05 := by
  have k : ∀ z b : ℝ, 0 < z → 0 < b → (z ^ 3 < b ^ 3 ↔ z < b) := fun z b hz hb => pow_lt_pow_iff_left₀ hz.le hb.le three_ne_zero
  have a1 : x < 0.99715 := (k _ _ hx (by norm_num)).1 (by rw [h]; norm_num)
  have a2 : 0.99711 < x := (k _ _ (by norm_num) hx).1 (by rw [h]; norm_num)
  have b1 : y < 0.99715 := (k _ _ hy (by norm_num)).1 (by rw [g]; norm_num)
  have b2 : 0.99706 < y := (k _ _ (by norm_num) hy).1 (by rw [g]; norm_num)
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- pomozno -/
theorem kubicni (c : ℝ) (hc : 0 < c) : 0 < c ^ ((1 : ℝ) / 3) ∧ (c ^ ((1 : ℝ) / 3)) ^ 3 = c :=
  ⟨by positivity, by rw [← Real.rpow_natCast, ← Real.rpow_mul hc.le]; norm_num⟩

example := naloga_1_dolzina _ _ ((kubicni _ (by norm_num)).1) ((kubicni _ (by norm_num)).1) ((kubicni _ (by norm_num)).2) ((kubicni _ (by norm_num)).2)

/-- Gostota tik pod premeno (2 atoma na celico).
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-gostota-kpc
besedilo: »Gostota KPC: $a^3 \approx 2{,}4465 \cdot 10^{-23}\,\mathrm{cm^3}$, $N_\mathrm{A} \cdot a^3 \approx 14{,}73\,\mathrm{cm^3/mol}$, zato $\rho = \dfrac{2 \cdot 55{,}85}{14{,}73}\,\mathrm{g/cm^3} \approx 7{,}58\,\mathrm{g/cm^3}$.« -/
theorem naloga_1_gostota_kpc : |(0.2903e-7 : ℝ) ^ 3 - 2.4465e-23| < 0.00005e-23 ∧ |(6.022e23 : ℝ) * 0.2903e-7 ^ 3 - 14.73| < 0.005 ∧
    |(2 : ℝ) * 55.85 / 14.73 - 7.58| < 0.005 ∧ |(2 : ℝ) * 55.85 / (6.022e23 * 0.2903e-7 ^ 3) - 7.58| < 0.005 := by norm_num [abs_lt]

/-- Gostota tik nad premeno (4 atomi na celico).
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-gostota-kploc
besedilo: »Gostota KPloC: $a^3 \approx 4{,}8507 \cdot 10^{-23}\,\mathrm{cm^3}$, $N_\mathrm{A} \cdot a^3 \approx 29{,}21\,\mathrm{cm^3/mol}$, zato $\rho = \dfrac{4 \cdot 55{,}85}{29{,}21}\,\mathrm{g/cm^3} \approx 7{,}65\,\mathrm{g/cm^3}$.« -/
theorem naloga_1_gostota_kploc : |(0.3647e-7 : ℝ) ^ 3 - 4.8507e-23| < 0.00005e-23 ∧ |(6.022e23 : ℝ) * 0.3647e-7 ^ 3 - 29.21| < 0.005 ∧
    |(4 : ℝ) * 55.85 / 29.21 - 7.65| < 0.005 ∧ |(4 : ℝ) * 55.85 / (6.022e23 * 0.3647e-7 ^ 3) - 7.65| < 0.005 := by norm_num [abs_lt]

/-- Polmera iz mrežnih parametrov.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-polmera
besedilo: »Polmer atoma: v KPC $r = \dfrac{a\sqrt{3}}{4} \approx 0{,}1257\,\mathrm{nm}$, v KPloC $r = \dfrac{a\sqrt{2}}{4} \approx 0{,}1289\,\mathrm{nm}$.« -/
theorem naloga_1_polmera (r s : ℝ) (h1 : Dotik KPC 0.2903 r) (h2 : Dotik KPloC 0.3647 s) :
    r = 0.2903 * √3 / 4 ∧ |r - 0.1257| < 0.00005 ∧ s = 0.3647 * √2 / 4 ∧ |s - 0.1289| < 0.00005 := by
  have a := (dotik_kpc4 (by norm_num)).1 h1
  have b := (dotik_kploc4 (by norm_num)).1 h2
  have x := m3
  have y := m2
  refine ⟨by linarith, ?_, by linarith, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := naloga_1_polmera (0.2903 * √3 / 4) (0.3647 * √2 / 4) ((dotik_kpc4 (by norm_num)).2 (by ring)) ((dotik_kploc4 (by norm_num)).2 (by ring))

/-- Pri enakem polmeru je razmerje prostornin na atom (KPloC proti KPC) enako obratnemu razmerju faktorjev zapolnitve.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-1-enak-polmer
besedilo: »Pri enakem $r$ bi bilo razmerje prostornin enako razmerju faktorjev zapolnitve, $\dfrac{0{,}680}{0{,}740} \approx 0{,}919$« -/
theorem naloga_1_enak_polmer (a b r : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : Dotik KPC a r) (h2 : Dotik KPloC b r) :
    b ^ 3 / 4 / (a ^ 3 / 2) = zapolnitev 2 r a / zapolnitev 4 r b ∧ |(0.680 : ℝ) / 0.740 - 0.919| < 0.0005 ∧ |b ^ 3 / 4 / (a ^ 3 / 2) - 0.919| < 0.0005 := by
  have hr := polmer_poz ha k3.1 ((dotik_kpc4 ha).1 h1)
  have e : b ^ 3 / 4 / (a ^ 3 / 2) = zapolnitev 2 r a / zapolnitev 4 r b := by
    rw [zapolnitev, zapolnitev, krogla hr.le]; have := pi_pos; field_simp
  have p := pi_pos
  have x := m3
  have y := m2
  have w : π * √3 / 8 / (π / (3 * √2)) = 3 * (√3 * √2) / 8 := by field_simp
  refine ⟨e, by norm_num [abs_lt], ?_⟩
  rw [e, f_kpc ha h1, f_kploc hb h2, w, abs_lt]
  constructor <;> nlinarith [mul_pos (sub_pos.2 x.1) (sub_pos.2 y.1), mul_pos (sub_pos.2 x.2) (sub_pos.2 y.2)]

example := naloga_1_enak_polmer _ _ 1 (by have := k3.1; positivity) (by have := k2.1; positivity) zgled1.1 zgled1.2

/-! ## Naloga 2 -/

/-- Diagonala ploskve je pravokotna na tretji rob, telesna diagonala je hipotenuza; iz a√3 = 4r sledi a.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-2-telesna-diagonala
besedilo: »Telesna diagonala kocke: diagonala ploskve je $a\sqrt{2}$, z robom $a$ tvori pravokotni trikotnik, zato je $\sqrt{2a^2 + a^2} = a\sqrt{3}$. Iz $a\sqrt{3} = 4r$ sledi $a = \dfrac{4r}{\sqrt{3}}$.« -/
theorem naloga_2_telesna_diagonala (a r : ℝ) (ha : 0 < a) :
    dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = a * √2 ∧ dist (lega a (2, 2, 0)) (lega a (2, 2, 2)) = a ∧
      dist (lega a (0, 0, 0)) (lega a (2, 2, 2)) ^ 2 = dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) ^ 2 + dist (lega a (2, 2, 0)) (lega a (2, 2, 2)) ^ 2 ∧
      dist (lega a (0, 0, 0)) (lega a (2, 2, 2)) = √(2 * a ^ 2 + a ^ 2) ∧ √(2 * a ^ 2 + a ^ 2) = a * √3 ∧ (a * √3 = 4 * r ↔ a = 4 * r / √3) := by
  have d := kje_se_dotikajo a r ha
  have c : dist (lega a (2, 2, 0)) (lega a (2, 2, 2)) = a := by
    rw [razdalja ha.le, show ((N (2, 2, 0) (2, 2, 2) : ℤ) : ℝ) = 2 ^ 2 by norm_num [N], Real.sqrt_sq (by norm_num)]; ring
  have s : √(2 * a ^ 2 + a ^ 2) = a * √3 := by rw [show 2 * a ^ 2 + a ^ 2 = a ^ 2 * 3 by ring, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq ha.le]
  refine ⟨d.2.2.1, c, ?_, by rw [d.1, s], s, by rw [eq_div_iff k3.1.ne']⟩
  rw [d.1, d.2.2.1, c, mul_pow, mul_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; ring

example := naloga_2_telesna_diagonala 0.2866 0.1241 (by norm_num)

/-- Središče ploskve (1, 1, 0) ima med oglišči svoje ploskve natanko štiri na najmanjši razdalji; iz dotika sledi a√2 = 4r in oba zapisa.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-2-kploc
besedilo: »KPloC: atom na sredini ploskve se dotika štirih ogliščnih atomov iste ploskve. Na diagonali ploskve so spet štirje polmeri: $a\sqrt{2} = 4r$, torej $a = \dfrac{4r}{\sqrt{2}} = 2\sqrt{2}\,r$.« -/
theorem naloga_2_kploc (a r : ℝ) (ha : 0 < a) : (oglisca.filter fun q => q.2.2 = 0 ∧ N (1, 1, 0) q = 2).card = 4 ∧ (Dotik KPloC a r ↔ a * √2 = 4 * r) ∧
    (a * √2 = 4 * r ↔ a = 4 * r / √2) ∧ 4 * r / √2 = 2 * √2 * r := by
  refine ⟨by decide +kernel, dotik_kploc4 ha, by rw [eq_div_iff k2.1.ne'], ?_⟩
  rw [div_eq_iff k2.1.ne']; linear_combination -2 * r * k2.2

example := naloga_2_kploc 0.407 0.144 (by norm_num)

/-- Število atomov in njihova prostornina.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-2-atomi
besedilo: »Atomov na celico KPloC: $8 \cdot \frac{1}{8} + 6 \cdot \frac{1}{2} = 4$. Njihova prostornina je $4 \cdot \frac{4}{3}\pi r^3 = \frac{16}{3}\pi r^3$.« -/
theorem naloga_2_atomi (r : ℝ) (hr : 0 ≤ r) : atomov KPloC = 8 * (1 / 8) + 6 * (1 / 2) ∧ atomov KPloC = 4 ∧
    4 * volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r) = 4 * (4 / 3 * π * r ^ 3) ∧ 4 * (4 / 3 * π * r ^ 3) = 16 / 3 * π * r ^ 3 :=
  ⟨by rw [stevila.2.2]; norm_num, stevila.2.2, by rw [krogla hr], by ring⟩

example := naloga_2_atomi 0.144 (by norm_num)

/-- Prostornina celice KPloC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-2-celica
besedilo: »Prostornina celice: $a^3 = (2\sqrt{2}\,r)^3 = 16\sqrt{2}\,r^3$.« -/
theorem naloga_2_celica (a r : ℝ) (ha : 0 < a) (h : Dotik KPloC a r) : a ^ 3 = (2 * √2 * r) ^ 3 ∧ (2 * √2 * r) ^ 3 = 16 * √2 * r ^ 3 :=
  ⟨by rw [(dotik_kploc ha).1 h], by linear_combination 8 * √2 * r ^ 3 * k2.2⟩

example := naloga_2_celica _ _ (by have := k2.1; positivity) zgled1.2

/-- Faktor zapolnitve KPloC.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-2-faktor
besedilo: »$f = \dfrac{\frac{16}{3}\pi r^3}{16\sqrt{2}\,r^3} = \dfrac{\pi}{3\sqrt{2}} \approx 0{,}740$.« -/
theorem naloga_2_faktor (a r : ℝ) (ha : 0 < a) (h : Dotik KPloC a r) :
    zapolnitev 4 r a = 16 / 3 * π * r ^ 3 / (16 * √2 * r ^ 3) ∧ zapolnitev 4 r a = π / (3 * √2) ∧ |zapolnitev 4 r a - 0.740| < 0.0005 := by
  have hr := polmer_poz ha k2.1 ((dotik_kploc4 ha).1 h)
  have m := abs_lt.1 f_meji.2
  have f := f_kploc ha h
  refine ⟨by rw [f]; have := k2.1; field_simp, f, ?_⟩
  rw [f, abs_lt]; constructor <;> linarith [m.1, m.2]

example := naloga_2_faktor _ _ (by have := k2.1; positivity) zgled1.2

/-- Kristala KPloC s poljubnima polmeroma: a/r je enak, faktor zapolnitve prav tako.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#naloga-2-utemeljitev
besedilo: »$a$ je sorazmeren z $r$, zato sta prostornina atomov in prostornina celice obe sorazmerni z $r^3$ in se $r$ pokrajša« -/
theorem naloga_2_utemeljitev (a r b s : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : Dotik KPloC a r) (h2 : Dotik KPloC b s) :
    a / r = 2 * √2 ∧ b / s = 2 * √2 ∧ 4 * volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) r) = 16 / 3 * π * r ^ 3 ∧ a ^ 3 = 16 * √2 * r ^ 3 ∧
      zapolnitev 4 r a = zapolnitev 4 s b := by
  have hr := polmer_poz ha k2.1 ((dotik_kploc4 ha).1 h1)
  have hs := polmer_poz hb k2.1 ((dotik_kploc4 hb).1 h2)
  have c := naloga_2_celica a r ha h1
  refine ⟨?_, ?_, by rw [krogla hr.le]; ring, c.1.trans c.2, by rw [f_kploc ha h1, f_kploc hb h2]⟩
  · rw [div_eq_iff hr.ne']; exact (dotik_kploc ha).1 h1
  · rw [div_eq_iff hs.ne']; exact (dotik_kploc hb).1 h2

example := naloga_2_utemeljitev _ _ _ _ (by have := k2.1; positivity) (by have := k2.1; positivity) zgled1.2 zgled1.2

/-! ## Bolj natančno -/

/-- Podatki za KPloC iz dotika krogel.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#bolj-natancno-podatki
besedilo: »$n = 4$, $a = 2\sqrt{2}\,r$, $a^3 = 16\sqrt{2}\,r^3$:« -/
theorem bolj_natancno_podatki (a r : ℝ) (ha : 0 < a) (h : Dotik KPloC a r) : atomov KPloC = 4 ∧ a = 2 * √2 * r ∧ a ^ 3 = 16 * √2 * r ^ 3 := by
  have c := naloga_2_celica a r ha h
  exact ⟨stevila.2.2, (dotik_kploc ha).1 h, c.1.trans c.2⟩

example := bolj_natancno_podatki _ _ (by have := k2.1; positivity) zgled1.2

/-- Faktor zapolnitve KPloC v zapisu z vstavljenimi vrednostmi; vrednost π/(3√2) se od 0,740 razlikuje za manj kot 0,0005.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#bolj-natancno-faktor
besedilo: »$$f_\mathrm{KPloC} = \frac{4 \cdot \frac{4}{3}\pi r^3}{16\sqrt{2}\,r^3} = \frac{\pi}{3\sqrt{2}} \approx 0{,}740$$« -/
theorem bolj_natancno_faktor (a r : ℝ) (ha : 0 < a) (h : Dotik KPloC a r) :
    zapolnitev 4 r a = 4 * (4 / 3 * π * r ^ 3) / (16 * √2 * r ^ 3) ∧ 4 * (4 / 3 * π * r ^ 3) / (16 * √2 * r ^ 3) = π / (3 * √2) ∧ |π / (3 * √2) - 0.740| < 0.0005 := by
  have f := naloga_2_faktor a r ha h
  have e : 4 * (4 / 3 * π * r ^ 3) / (16 * √2 * r ^ 3) = 16 / 3 * π * r ^ 3 / (16 * √2 * r ^ 3) := by ring
  have p := pi_meji
  have y := m2
  exact ⟨by rw [e]; exact f.1, by rw [e, ← f.1]; exact f.2.1, delj (by linarith) (by linarith) (by linarith)⟩

example := bolj_natancno_faktor _ _ (by have := k2.1; positivity) zgled1.2

/-- Hall-Petcheva zveza (predpostavka modela) je za k > 0 strogo padajoča v premeru zrna.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#hall-petch
besedilo: »Meja plastičnosti narašča z manjšanjem zrn po Hall-Petchevi zvezi $R_\mathrm{e} = \sigma_0 + k_\mathrm{y}/\sqrt{d}$« -/
theorem hall_petch (σ₀ k : ℝ) (hk : 0 < k) (Re : ℝ → ℝ) (h : ∀ d > 0, Re d = σ₀ + k / √d) : ∀ d e, 0 < d → d < e → Re e < Re d := by
  intro d e hd he
  rw [h d hd, h e (hd.trans he)]
  have := Real.sqrt_lt_sqrt hd.le he
  have := Real.sqrt_pos.2 hd
  gcongr

example := hall_petch 25 12.5 (by norm_num) (fun d => 25 + 12.5 / √d) (fun _ _ => rfl) 1 4 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Ogliščni atomi prispevajo skupaj 1, središčni 1.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#kviz-kpc-napaka
besedilo: »Ogliščni atom si deli 8 celic, zato celici prispeva le $\frac{1}{8}$; skupaj $1 + 1 = 2$.« -/
theorem kviz_kpc_napaka : (∀ p ∈ oglisca, celic p = 8 ∧ (1 / celic p : ℚ) = 1 / 8) ∧ ∑ p ∈ oglisca, (1 / celic p : ℚ) = 1 ∧ (1 / celic (1, 1, 1) : ℚ) = 1 ∧ atomov KPC = 1 + 1 ∧
    atomov KPC = 2 := by
  refine ⟨fun p hp => ⟨delezi.1 p hp, by rw [delezi.1 p hp]; norm_num⟩, by decide +kernel, by decide +kernel, by rw [stevila.2.1]; norm_num, stevila.2.1⟩

example := kviz_kpc_napaka.1 (0, 0, 0) (by decide)

/-- Število atomov; najbližji sosedje središčnega atoma so natanko oglišča celice.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#kviz-kpc
besedilo: »KPC: $8 \cdot \frac{1}{8} + 1 = 2$ atoma; središčni atom ima 8 najbližjih sosedov v ogliščih.« -/
theorem kviz_kpc : atomov KPC = 8 * (1 / 8) + 1 ∧ atomov KPC = 2 ∧ (sosedi KPC 3 (1, 1, 1)).ncard = 8 ∧ ∀ q ∈ oglisca, q ∈ sosedi KPC 3 (1, 1, 1) := by
  refine ⟨by rw [stevila.2.1]; norm_num, stevila.2.1, sosedje.1 _ (by decide), fun q hq => ?_⟩
  exact (show ∀ q ∈ oglisca, KPC q ∧ N (1, 1, 1) q = 3 by decide +kernel) q hq

example := kviz_kpc.2.2.2 (0, 0, 0) (by decide)

/-- Milimeter v nanometrih; z napačnim faktorjem 10³ dobiš okoli 3500 celic namesto okoli 3,5 milijona.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#kviz-milimeter
besedilo: »Pozabil si, da je $1\,\mathrm{mm} = 10^{6}\,\mathrm{nm}$, ne $10^{3}\,\mathrm{nm}$.« -/
theorem kviz_milimeter : (1e-3 : ℝ) = 1e6 * nm ∧ (1e-3 : ℝ) ≠ 1e3 * nm ∧ |(1e3 : ℝ) / 0.29 - 3500| < 100 ∧ |(1e6 : ℝ) / 0.29 - 3.5e6| < 0.1e6 := by norm_num [nm, abs_lt]

/-- Preprosta kubična mreža ne ustreza podatkom.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#kviz-preprosta
besedilo: »Pri $a = 2r$ bi bil rob $0{,}2556\,\mathrm{nm}$. Izmerjeni rob je precej daljši, zato se atomi ob robu ne dotikajo.« -/
theorem kviz_preprosta : (2 : ℝ) * 0.1278 = 0.2556 ∧ (0.2556 : ℝ) < 0.3615 ∧ ¬ Dotik PK 0.3615 0.1278 := by
  refine ⟨by norm_num, by norm_num, fun h => ?_⟩
  have := (dotik_pk (by norm_num)).1 h
  norm_num at this

/-- V KPC je razmerje a/r vedno 4/√3, izmerjeno je večje.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#kviz-ni-kpc
besedilo: »Za KPC bi veljalo $\frac{a}{r} = \frac{4}{\sqrt{3}} \approx 2{,}31$, tu pa je razmerje večje.« -/
theorem kviz_ni_kpc (a r : ℝ) (ha : 0 < a) (h : Dotik KPC a r) : a / r = 4 / √3 ∧ |4 / √3 - 2.31| < 0.005 ∧ 4 / √3 < 0.3615 / 0.1278 := by
  have hr := polmer_poz ha k3.1 ((dotik_kpc4 ha).1 h)
  have q := abs_lt.1 razmerja.2
  refine ⟨?_, razmerja.2, ?_⟩
  · rw [(dotik_kpc ha).1 h]; field_simp
  · have : (2.32 : ℝ) < 0.3615 / 0.1278 := by norm_num
    linarith [q.2]

example := kviz_ni_kpc _ _ zelezo_zgled.1 zelezo_zgled.2

/-- Izmerjeno razmerje se z 2√2, ki velja v KPloC, ujema na 0,001.
trditev: UNI-UMFE-MEHTEH/kristalna-zgradba-kovin#kviz-kploc
besedilo: »$\frac{a}{r} = \frac{0{,}3615}{0{,}1278} \approx 2{,}83 = 2\sqrt{2}$« -/
theorem kviz_kploc (a r : ℝ) (ha : 0 < a) (h : Dotik KPloC a r) : a / r = 2 * √2 ∧ |(0.3615 : ℝ) / 0.1278 - 2.83| < 0.005 ∧ |2 * √2 - 2.83| < 0.005 ∧ |0.3615 / 0.1278 - 2 * √2| < 0.001 := by
  have y := m2
  refine ⟨(naloga_2_utemeljitev a r a r ha ha h h).1, by norm_num [abs_lt], razmerja.1, ?_⟩
  rw [abs_lt]; constructor <;> norm_num <;> linarith

example := kviz_kploc _ _ (by have := k2.1; positivity) zgled1.2

end Evklid.Lekcije.UNI_UMFE_MEHTEH.KristalnaZgradbaKovin
