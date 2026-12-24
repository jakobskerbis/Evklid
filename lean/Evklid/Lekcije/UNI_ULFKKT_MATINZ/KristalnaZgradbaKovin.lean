/-
vir: content/lessons/UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin.md
sha256: 63904e9a39ca01304945bef8e3fcf6fa4e733ffe284c21954bbaeb877f35ea27
Model: atomi so točke mreže s celimi koordinatami v enotah a/2 (`PK` preprosta kubična, `KPC` = BCC, `KPloC` = FCC), osnovna celica je kocka [0,2]³. Atom prispeva celici delež
1/(število celic, ki ga vsebujejo). Trde krogle s polmerom R se dotikajo (`Dotik`), ko je najmanjša razdalja med središči dveh atomov 2R; iz tega so izpeljane zveze med a in R, sosedje in
delež zapolnjenosti (prostornina krogle je Lebesguova mera). Idealni HCP: krogle z razdaljo 2R v plasti, krogla naslednje plasti se dotika treh; da ima šeststrana prizma 6 atomov, je podatek
lekcije. Dolžine so v nm, v računih gostote v cm (1 nm = 10⁻⁷ cm), mase v g, molske mase v g/mol, energije v eV, temperature v K. »≈« so meje na pol enote zadnjega zapisanega mesta, za
natančno vrednost in za račun z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: katere kovine imajo katero mrežo, alotropija, magnetnost, 12 sosedov v HCP, zaporedji ABAB in ABCABC, največja gostota sklada (Hales), polmeri, molske mase in mrežni parametri
(podatki), obrazec za ravnotežni delež vrzeli z enačajem (za N vseh mest je v modelu zgolj približek za majhne deleže, glej izrek o prosti energiji), vrednost e^(−9,04), dislokacije,
Burgersova zanka, zdrsni sistemi, utrjanje, kristalne meje, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_MATINZ.KristalnaZgradbaKovin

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

/-- Polmer iz a pri BCC in FCC.
pomozno -/
theorem polmera {a r : ℝ} (ha : 0 < a) : (Dotik KPC a r ↔ r = a * √3 / 4) ∧ (Dotik KPloC a r ↔ r = a * √2 / 4) := by
  rw [dotik_kpc4 ha, dotik_kploc4 ha]
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- pomozno -/
theorem f_pk {a r : ℝ} (ha : 0 < a) (h : Dotik PK a r) : zapolnitev 1 r a = π / 6 := by
  have e := (dotik_pk ha).1 h
  have hr : 0 < r := by linarith
  rw [zapolnitev, krogla hr.le, e]
  field_simp
  norm_num

/-- pomozno -/
theorem f_kpc2 {a r : ℝ} (ha : 0 < a) (h : Dotik KPC a r) : |zapolnitev 2 r a - 0.680| < 0.0005 ∧ |zapolnitev 2 r a - 0.68| < 0.005 := by
  have m := abs_lt.1 f_meji.1
  rw [f_kpc ha h, abs_lt, abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [m.1, m.2]

/-- pomozno -/
theorem f_kploc2 {a r : ℝ} (ha : 0 < a) (h : Dotik KPloC a r) : |zapolnitev 4 r a - 0.740| < 0.0005 ∧ |zapolnitev 4 r a - 0.74| < 0.005 := by
  have m := abs_lt.1 f_meji.2
  rw [f_kploc ha h, abs_lt, abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [m.1, m.2]

/-- Razdalje med oglišči in središči, ki jih rabi lekcija.
pomozno -/
theorem raz {a : ℝ} (ha : 0 < a) : dist (lega a (0, 0, 0)) (lega a (2, 0, 0)) = a ∧ dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = a * √2 ∧
    dist (lega a (0, 0, 0)) (lega a (2, 2, 2)) = a * √3 ∧ dist (lega a (0, 0, 0)) (lega a (1, 1, 0)) = a * √2 / 2 ∧ dist (lega a (1, 1, 0)) (lega a (2, 2, 0)) = a * √2 / 2 ∧
    dist (lega a (0, 0, 0)) (lega a (1, 1, 1)) = a * √3 / 2 ∧ dist (lega a (1, 1, 1)) (lega a (2, 2, 2)) = a * √3 / 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [razdalja ha.le]
  · rw [show ((N (0, 0, 0) (2, 0, 0) : ℤ) : ℝ) = 2 ^ 2 by norm_num [N], Real.sqrt_sq (by norm_num)]; ring
  · rw [show ((N (0, 0, 0) (2, 2, 0) : ℤ) : ℝ) = 2 ^ 2 * 2 by norm_num [N], Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring
  · rw [show ((N (0, 0, 0) (2, 2, 2) : ℤ) : ℝ) = 2 ^ 2 * 3 by norm_num [N], Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring
  · rw [show ((N (0, 0, 0) (1, 1, 0) : ℤ) : ℝ) = 2 by norm_num [N]]; ring
  · rw [show ((N (1, 1, 0) (2, 2, 0) : ℤ) : ℝ) = 2 by norm_num [N]]; ring
  · rw [show ((N (0, 0, 0) (1, 1, 1) : ℤ) : ℝ) = 3 by norm_num [N]]; ring
  · rw [show ((N (1, 1, 1) (2, 2, 2) : ℤ) : ℝ) = 3 by norm_num [N]]; ring

/-- Zgledi dotika za vsak a.
pomozno -/
theorem zgl {a : ℝ} (ha : 0 < a) : Dotik KPC a (a * √3 / 4) ∧ Dotik KPloC a (a * √2 / 4) ∧ Dotik PK a (a / 2) :=
  ⟨(polmera ha).1.2 rfl, (polmera ha).2.2 rfl, (dotik_pk ha).2 (by ring)⟩

/-- pomozno -/
theorem poz (r : ℝ) (hr : 0 < r) : 0 < 4 * r / √3 ∧ Dotik KPC (4 * r / √3) r ∧ 0 < 2 * √2 * r ∧ Dotik KPloC (2 * √2 * r) r := by
  have a : 0 < 4 * r / √3 := by have := k3.1; positivity
  have b : 0 < 2 * √2 * r := by have := k2.1; positivity
  exact ⟨a, (dotik_kpc a).2 rfl, b, (dotik_kploc b).2 rfl⟩

/-! ## Razlaga -/

/-- Kocka z atomi mreže BCC vsebuje 2, z atomi mreže FCC pa 4 atome (vsota deležev).
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#tocke-v-kocki
besedilo: »Pri mrežah BCC in FCC (točki 3 in 4) je to kocka, ki vsebuje več mrežnih točk ($2$ oziroma $4$)« -/
theorem tocke_v_kocki : atomov KPC = 2 ∧ atomov KPloC = 4 := ⟨stevila.2.1, stevila.2.2⟩

/-- Nano in mikro kot faktorja. -/
def nano : ℝ := 1e-9
/-- Mikro. -/
def mikro : ℝ := 1e-6

/-- Količnik debeline folije in roba celice (na tisoč natančno); več kot deset tisoč.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#folija
besedilo: »Po debelini folije se zato zvrsti $\dfrac{11\,\mu\mathrm{m}}{0{,}405\,\mathrm{nm}} \approx 27\,000$ celic« -/
theorem folija : |11 * mikro / (0.405 * nano) - 27000| < 500 ∧ 10000 < 11 * mikro / (0.405 * nano) := by norm_num [mikro, nano, abs_lt]

/-- Celica z atomi samo v ogliščih: vsak od 8 atomov pripada 8 celicam.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#samo-oglisca
besedilo: »(Eden: $8 \cdot \tfrac18 = 1$.)« -/
theorem samo_oglisca : atomov PK = 1 ∧ oglisca.card = 8 ∧ (∀ p ∈ oglisca, celic p = 8) ∧ (8 : ℚ) * (1 / 8) = 1 :=
  ⟨stevila.1, sestava.2.2.1, delezi.1, by norm_num⟩

example := samo_oglisca.2.2.1 (0, 0, 0) (by decide)

/-- BCC: število atomov, obe diagonali kot razdalji med oglišči, dotik krogel na prostorski diagonali (oglišče, središče, oglišče: R + 2R + R) in število najbližjih sosedov.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#bcc
besedilo: »Celica ima $8 \cdot \tfrac18 + 1 = 2$ atoma. Atomi so trde krogle s polmerom $R$, ki se dotikajo vzdolž prostorske diagonale. Ta meri $a\sqrt3$: ploskovna diagonala je po Pitagori $\sqrt{a^2 + a^2} = a\sqrt2$, prostorska pa $\sqrt{(a\sqrt2)^2 + a^2} = a\sqrt3$. Na njej ležijo polovica ogliščnega atoma, cel središčni in polovica nasprotnega ogliščnega, torej $a\sqrt3 = 4R$. Vsak atom ima $8$ najbližjih sosedov.« -/
theorem bcc (a R : ℝ) (ha : 0 < a) : atomov KPC = 8 * (1 / 8) + 1 ∧ atomov KPC = 2 ∧ dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = √(a ^ 2 + a ^ 2) ∧ √(a ^ 2 + a ^ 2) = a * √2 ∧
    dist (lega a (0, 0, 0)) (lega a (2, 2, 2)) = √((a * √2) ^ 2 + a ^ 2) ∧ √((a * √2) ^ 2 + a ^ 2) = a * √3 ∧
    (Dotik KPC a R ↔ dist (lega a (0, 0, 0)) (lega a (1, 1, 1)) = R + R ∧ dist (lega a (1, 1, 1)) (lega a (2, 2, 2)) = R + R) ∧
    (Dotik KPC a R ↔ a * √3 = 4 * R) ∧ ∀ p, KPC p → (sosedi KPC 3 p).ncard = 8 := by
  have d := raz ha
  have s2 : √(a ^ 2 + a ^ 2) = a * √2 := by rw [show a ^ 2 + a ^ 2 = a ^ 2 * 2 by ring, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq ha.le]
  have s3 : √((a * √2) ^ 2 + a ^ 2) = a * √3 := by
    rw [mul_pow, Real.sq_sqrt (by norm_num), show a ^ 2 * 2 + a ^ 2 = a ^ 2 * 3 by ring, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq ha.le]
  refine ⟨by rw [stevila.2.1]; norm_num, stevila.2.1, by rw [d.2.1, s2], s2, by rw [d.2.2.1, s3], s3, ?_, dotik_kpc4 ha, sosedje.1⟩
  rw [dotik_kpc4 ha, d.2.2.2.2.2.1, d.2.2.2.2.2.2]
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.1]

example := (bcc 0.2866 0.1241 (by norm_num)).2.2.2.2.2.2.2.2 (1, 1, 1) (by decide)

/-- FCC: število atomov, dotik na ploskovni diagonali, število sosedov.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#fcc
besedilo: »Celica ima $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$ atome. Dotikajo se vzdolž ploskovne diagonale: $a\sqrt2 = 4R$. KŠ je $12$.« -/
theorem fcc (a R : ℝ) (ha : 0 < a) : atomov KPloC = 8 * (1 / 8) + 6 * (1 / 2) ∧ atomov KPloC = 4 ∧
    (Dotik KPloC a R ↔ dist (lega a (0, 0, 0)) (lega a (1, 1, 0)) = R + R ∧ dist (lega a (1, 1, 0)) (lega a (2, 2, 0)) = R + R) ∧
    (Dotik KPloC a R ↔ a * √2 = 4 * R) ∧ ∀ p, KPloC p → (sosedi KPloC 2 p).ncard = 12 := by
  have d := raz ha
  refine ⟨by rw [stevila.2.2]; norm_num, stevila.2.2, ?_, dotik_kploc4 ha, sosedje.2⟩
  rw [dotik_kploc4 ha, d.2.2.2.1, d.2.2.2.2.1]
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.1]

example := (fcc 0.407 0.144 (by norm_num)).2.2.2.2 (1, 1, 0) (by decide)

/-- pomozno -/
theorem v_kpc {a R : ℝ} (ha : 0 < a) (h : Dotik KPC a R) : a ^ 3 = 64 * R ^ 3 / (3 * √3) := by
  rw [(dotik_kpc ha).1 h, div_pow, show √3 ^ 3 = 3 * √3 by rw [pow_succ, sq, k3.2]]; ring

/-- pomozno -/
theorem v_kploc {a R : ℝ} (ha : 0 < a) (h : Dotik KPloC a R) : a ^ 3 = 16 * √2 * R ^ 3 := by
  rw [(dotik_kploc ha).1 h]; linear_combination 8 * √2 * R ^ 3 * k2.2

/-- Delež zapolnjenosti obeh mrež iz dotika krogel; vrednost je za vsak R (vsako kovino z isto mrežo) ista.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#zapolnjenost
besedilo: »$n = 4$, $a = 2\sqrt2 R$, $V_\mathrm{c} = a^3 = 16\sqrt2 R^3$, torej $\mathrm{FZ} = \dfrac{\tfrac{16}{3}\pi R^3}{16\sqrt2 R^3} = \dfrac{\pi}{3\sqrt2} \approx 0{,}740$. *Za BCC:* $n = 2$, $a = \dfrac{4R}{\sqrt3}$, $a^3 = \dfrac{64R^3}{3\sqrt3}$, torej $\mathrm{FZ} = \dfrac{\tfrac83\pi R^3 \cdot 3\sqrt3}{64R^3} = \dfrac{\pi\sqrt3}{8} \approx 0{,}680$. Rezultat ni odvisen od $R$, torej velja za vse kovine z isto mrežo« -/
theorem zapolnjenost (a b R S : ℝ) (ha : 0 < a) (hb : 0 < b) (h : Dotik KPloC a R) (g : Dotik KPC b S) :
    (atomov KPloC = 4 ∧ a = 2 * √2 * R ∧ a ^ 3 = 16 * √2 * R ^ 3 ∧ zapolnitev 4 R a = 16 / 3 * π * R ^ 3 / (16 * √2 * R ^ 3) ∧ zapolnitev 4 R a = π / (3 * √2) ∧
      |zapolnitev 4 R a - 0.740| < 0.0005) ∧
    (atomov KPC = 2 ∧ b = 4 * S / √3 ∧ b ^ 3 = 64 * S ^ 3 / (3 * √3) ∧ zapolnitev 2 S b = 8 / 3 * π * S ^ 3 * (3 * √3) / (64 * S ^ 3) ∧ zapolnitev 2 S b = π * √3 / 8 ∧
      |zapolnitev 2 S b - 0.680| < 0.0005) := by
  have hR := polmer_poz ha k2.1 ((dotik_kploc4 ha).1 h)
  have hS := polmer_poz hb k3.1 ((dotik_kpc4 hb).1 g)
  have e := f_kploc ha h
  have f := f_kpc hb g
  have := k2.1
  refine ⟨⟨stevila.2.2, (dotik_kploc ha).1 h, v_kploc ha h, by rw [e]; field_simp, e, (f_kploc2 ha h).1⟩,
    stevila.2.1, (dotik_kpc hb).1 g, v_kpc hb g, by rw [f]; field_simp; norm_num, f, (f_kpc2 hb g).1⟩

example := zapolnjenost _ _ 0.128 0.1241 ((poz _ (by norm_num)).2.2.1) ((poz _ (by norm_num)).1) ((poz _ (by norm_num)).2.2.2) ((poz _ (by norm_num)).2.1)

/-- Kristal iz k³ celic z n atomi (masa atoma M/N_A): masa, deljena s prostornino kocke z robom ka, je za vsak k enaka.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#gostota
besedilo: »$$\rho = \frac{n\,M}{a^3\,N_\mathrm{A}}$$« -/
theorem gostota (n M NA a : ℝ) (k : ℕ) (hk : 0 < k) (hN : 0 < NA) (ha : 0 < a) : (k ^ 3 * n) * (M / NA) / (k * a) ^ 3 = n * M / (a ^ 3 * NA) := by
  have : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  field_simp

example := gostota 4 63.55 6.022e23 0.362e-7 5 (by norm_num) (by norm_num) (by norm_num)

/-- Izraz e^(−Q/(kT)) je pri Q > 0 strogo naraščajoč v T > 0. Naraščanje je strmo: pri Q = 0,68 eV je pri 600 °C več kot milijonkrat večji kot pri 20 °C.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#vrzeli-narascajo
besedilo: »Delež s temperaturo strmo narašča« -/
theorem vrzeli_narascajo (Q k T U : ℝ) (hQ : 0 < Q) (hk : 0 < k) (hT : 0 < T) (h : T < U) : exp (-Q / (k * T)) < exp (-Q / (k * U)) ∧
    10 ^ 6 * exp (-0.68 / (8.617e-5 * 293.15)) < exp (-0.68 / (8.617e-5 * 873.15)) := by
  constructor
  · rw [Real.exp_lt_exp, neg_div, neg_div, neg_lt_neg_iff]
    gcongr
  have h1 : (10 : ℝ) ^ 6 ≤ exp 14 := by
    have := Real.exp_one_gt_d9
    calc (10 : ℝ) ^ 6 ≤ 2.7182818283 ^ 14 := by norm_num
      _ ≤ exp 1 ^ 14 := by gcongr
      _ = exp 14 := by rw [← Real.exp_nat_mul]; norm_num
  calc _ ≤ exp 14 * exp (-0.68 / (8.617e-5 * 293.15)) := by gcongr
    _ = exp (14 + -0.68 / (8.617e-5 * 293.15)) := (Real.exp_add _ _).symm
    _ < _ := by apply Real.exp_lt_exp.2; norm_num

example := vrzeli_narascajo 0.68 8.617e-5 293 873 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primeri -/

/-- Mrežni parameter iz dotika po ploskovni diagonali.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-1-obrazec
besedilo: »V FCC se atomi dotikajo po ploskovni diagonali: $a\sqrt2 = 4R$, torej $a = 2\sqrt2\,R$« -/
theorem primer_1_obrazec (a R : ℝ) (ha : 0 < a) : dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = a * √2 ∧ (Dotik KPloC a R ↔ a * √2 = 4 * R) ∧ (a * √2 = 4 * R ↔ a = 2 * √2 * R) :=
  ⟨(raz ha).2.1, dotik_kploc4 ha, by rw [← dotik_kploc4 ha, dotik_kploc ha]⟩

example := primer_1_obrazec 0.362 0.128 (by norm_num)

/-- Mrežni parameter bakra.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-1-parameter
besedilo: »$a = \dfrac{4R}{\sqrt2} = 2\sqrt2 \cdot 0{,}128\,\mathrm{nm} \approx 0{,}362\,\mathrm{nm}$.« -/
theorem primer_1_parameter (a : ℝ) (ha : 0 < a) (h : Dotik KPloC a 0.128) : a = 4 * 0.128 / √2 ∧ a = 2 * √2 * 0.128 ∧ |a - 0.362| < 0.0005 := by
  have e := (dotik_kploc ha).1 h
  have b := m2
  refine ⟨by rw [eq_div_iff k2.1.ne']; exact (dotik_kploc4 ha).1 h, e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer_1_parameter _ ((poz _ (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Gostota ene celice: masa n atomov M/N_A v prostornini a³.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#gostota-celice
besedilo: »$\rho = \dfrac{n\,M}{a^3\,N_\mathrm{A}}$« -/
theorem gostota_celice (ρ n M NA a : ℝ) (hN : 0 < NA) (ha : 0 < a) : ρ * a ^ 3 = n * (M / NA) ↔ ρ = n * M / (a ^ 3 * NA) := by
  rw [eq_div_iff (by positivity)]
  constructor
  · intro h
    calc ρ * (a ^ 3 * NA) = (ρ * a ^ 3) * NA := by ring
      _ = n * M := by rw [h]; field_simp
  · intro h; rw [← mul_div_assoc, ← h]; field_simp

example := gostota_celice 8.9 4 63.55 6.022e23 0.362e-7 (by norm_num) (by norm_num)

/-- Centimeter v metrih. -/
def cm : ℝ := 1e-2

/-- Pretvorba v centimetre.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-2-centimetri
besedilo: »$1\,\mathrm{nm} = 10^{-7}\,\mathrm{cm}$, torej $a = 3{,}62\cdot10^{-8}\,\mathrm{cm}$.« -/
theorem primer_2_centimetri : 1 * nano = 1e-7 * cm ∧ 0.362 * nano = 3.62e-8 * cm := by norm_num [nano, cm]

/-- Masa mola celic: 4 atomi na celico.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-2-stevec
besedilo: »Števec: $n M = 4 \cdot 63{,}55 = 254{,}2$, v $\mathrm{g/mol}$.« -/
theorem primer_2_stevec : (atomov KPloC : ℝ) * 63.55 = 4 * 63.55 ∧ (4 : ℝ) * 63.55 = 254.2 := by rw [stevila.2.2]; norm_num

/-- Gostota: iz podatkov (rob 3,62·10⁻⁸ cm) in iz zaokroženih vmesnih vrednosti.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-2-gostota
besedilo: »$\rho = \dfrac{254{,}2}{28{,}57}\,\mathrm{g/cm^3} \approx 8{,}90\,\mathrm{g/cm^3}$.« -/
theorem primer_2_gostota (ρ : ℝ) (h : ρ * (3.62e-8) ^ 3 = 4 * (63.55 / 6.022e23)) : |ρ - 8.90| < 0.005 ∧ |(254.2 : ℝ) / 28.57 - 8.90| < 0.005 ∧ |(3.62e-8 : ℝ) ^ 3 * 6.022e23 - 28.57| < 0.005 := by
  rw [(gostota_celice _ _ _ _ _ (by norm_num) (by norm_num)).1 h]
  norm_num [abs_lt]

example := primer_2_gostota (4 * 63.55 / (3.62e-8 ^ 3 * 6.022e23)) (by norm_num)

/-- Obrat enačbe za gostoto, polmer iz dotika v FCC in število atomov na prostornino (k³ celic s po n atomi).
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-3-obrazci
besedilo: »Iz $\rho = \dfrac{n\,M}{a^3 N_\mathrm{A}}$ izrazimo $n = \dfrac{\rho\, a^3 N_\mathrm{A}}{M}$; v FCC $R = \dfrac{a\sqrt2}{4}$; atomov na prostornino $= \dfrac{n}{a^3}$« -/
theorem primer_3_obrazci (ρ n M NA a R : ℝ) (k : ℕ) (hk : 0 < k) (hM : 0 < M) (hN : 0 < NA) (ha : 0 < a) :
    (ρ = n * M / (a ^ 3 * NA) ↔ n = ρ * a ^ 3 * NA / M) ∧ (Dotik KPloC a R ↔ R = a * √2 / 4) ∧ k ^ 3 * n / (k * a) ^ 3 = n / a ^ 3 := by
  have : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  refine ⟨?_, (polmera ha).2, by field_simp⟩
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := primer_3_obrazci 2.70 4 26.98 6.022e23 0.405e-7 0.143e-7 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Rob in prostornina celice aluminija.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-3-prostornina
besedilo: »$a = 4{,}05\cdot10^{-8}\,\mathrm{cm}$, $a^3 \approx 6{,}643\cdot10^{-23}\,\mathrm{cm^3}$.« -/
theorem primer_3_prostornina : 0.405 * nano = 4.05e-8 * cm ∧ |(4.05e-8 : ℝ) ^ 3 - 6.643e-23| < 0.0005e-23 := by norm_num [nano, cm, abs_lt]

/-- pomozno -/
theorem n_al {n : ℝ} (h : 2.70 = n * 26.98 / ((4.05e-8) ^ 3 * 6.022e23)) : n = 2.70 * (4.05e-8) ^ 3 * 6.022e23 / 26.98 := by
  rw [eq_div_iff (by norm_num)] at h ⊢
  linarith

/-- Število atomov v celici iz gostote, natančno in z zaokroženim a³·N_A.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-3-stevilo
besedilo: »$n = \dfrac{2{,}70 \cdot 40{,}0}{26{,}98} \approx 4{,}00$.« -/
theorem primer_3_stevilo (n : ℝ) (h : 2.70 = n * 26.98 / ((4.05e-8) ^ 3 * 6.022e23)) :
    |n - 4.00| < 0.005 ∧ |(4.05e-8 : ℝ) ^ 3 * 6.022e23 - 40.0| < 0.05 ∧ |(2.70 : ℝ) * 40.0 / 26.98 - 4.00| < 0.005 := by
  rw [n_al h]; norm_num [abs_lt]

example := primer_3_stevilo (2.70 * ((4.05e-8) ^ 3 * 6.022e23) / 26.98) (by norm_num)

/-- Celo število, najbližje izračunanemu n, je 4: to da FCC in ne BCC. Gostota pri n = 2 je natanko polovica gostote pri n = 4 in okoli 1,35.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-3-mreza
besedilo: »Štiri atome v celici ima FCC; BCC bi dal $n = 2$ in s tem polovično gostoto, okoli $1{,}35\,\mathrm{g/cm^3}$.« -/
theorem primer_3_mreza (n : ℝ) (h : 2.70 = n * 26.98 / ((4.05e-8) ^ 3 * 6.022e23)) : (∀ k : ℕ, |n - k| < 0.5 → k = 4) ∧ atomov KPloC = 4 ∧ atomov KPC = 2 ∧
    (2 : ℝ) * 26.98 / ((4.05e-8) ^ 3 * 6.022e23) = 4 * 26.98 / ((4.05e-8) ^ 3 * 6.022e23) / 2 ∧ |(2 : ℝ) * 26.98 / ((4.05e-8) ^ 3 * 6.022e23) - 1.35| < 0.005 := by
  have a := (primer_3_stevilo n h).1
  refine ⟨fun k hk => ?_, stevila.2.2, stevila.2.1, by ring, by norm_num [abs_lt]⟩
  rw [abs_lt] at a hk
  have h1 : (3 : ℝ) < k := by linarith [a.1, hk.2]
  have h2 : (k : ℝ) < 5 := by linarith [a.2, hk.1]
  have : 3 < k := by exact_mod_cast h1
  have : k < 5 := by exact_mod_cast h2
  omega

example := primer_3_mreza (2.70 * ((4.05e-8) ^ 3 * 6.022e23) / 26.98) (by norm_num)

/-- Polmer atoma aluminija iz dotika po ploskovni diagonali.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-3-polmer
besedilo: »Mrežo zdaj poznamo, zato vemo, da se atomi dotikajo po ploskovni diagonali: $R = \dfrac{0{,}405\,\mathrm{nm} \cdot \sqrt2}{4} \approx 0{,}143\,\mathrm{nm}$.« -/
theorem primer_3_polmer (R : ℝ) (h : Dotik KPloC 0.405 R) :
    dist (lega 0.405 (0, 0, 0)) (lega 0.405 (1, 1, 0)) = 2 * R ∧ R = 0.405 * √2 / 4 ∧ |R - 0.143| < 0.0005 := by
  have e := (polmera (by norm_num)).2.1 h
  have b := m2
  refine ⟨by rw [(raz (by norm_num)).2.2.2.1, e]; ring, e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer_3_polmer _ ((zgl (by norm_num)).2.1)

/-- Najmanjša razdalja med središči dveh različnih atomov.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-3-razdalja
besedilo: »Sosednja atoma se dotikata, zato je najmanjša razdalja med središči $2R = \dfrac{a\sqrt2}{2} \approx 0{,}286\,\mathrm{nm}$.« -/
theorem primer_3_razdalja (R : ℝ) (h : Dotik KPloC 0.405 R) :
    IsLeast {d | ∃ p q, KPloC p ∧ KPloC q ∧ p ≠ q ∧ d = dist (lega 0.405 p) (lega 0.405 q)} (2 * R) ∧ 2 * R = 0.405 * √2 / 2 ∧ |2 * R - 0.286| < 0.0005 := by
  have e := (polmera (by norm_num)).2.1 h
  have b := m2
  refine ⟨h, by rw [e]; ring, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer_3_razdalja _ ((zgl (by norm_num)).2.1)

/-- Število atomov na cm³ iz celice (natančno in z zaokroženo prostornino) in preverba iz gostote.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-3-na-prostornino
besedilo: »V vsaki celici s prostornino $a^3$ so $4$ atomi: $\dfrac{4}{6{,}643\cdot10^{-23}\,\mathrm{cm^3}} \approx 6{,}02\cdot10^{22}\,\mathrm{cm^{-3}}$. Preverba: $\dfrac{\rho N_\mathrm{A}}{M} = \dfrac{2{,}70 \cdot 6{,}022\cdot10^{23}}{26{,}98} \approx 6{,}03\cdot10^{22}\,\mathrm{cm^{-3}}$.« -/
theorem primer_3_na_prostornino : atomov KPloC = 4 ∧ |(4 : ℝ) / 6.643e-23 - 6.02e22| < 0.005e22 ∧ |(4 : ℝ) / (4.05e-8) ^ 3 - 6.02e22| < 0.005e22 ∧
    |(2.70 : ℝ) * 6.022e23 / 26.98 - 6.03e22| < 0.005e22 := ⟨stevila.2.2, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt]⟩

/-- Temperatura v kelvinih.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-4-temperatura
besedilo: »Temperatura v kelvinih: $T = 600 + 273{,}15 = 873{,}15\,\mathrm{K}$.« -/
theorem primer_4_temperatura (T : ℝ) (h : T - 273.15 = 600) : T = 600 + 273.15 ∧ T = 873.15 := by constructor <;> linarith

example := primer_4_temperatura 873.15 (by norm_num)

/-- Eksponent, natančno in z zaokroženim kT.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#primer-4-eksponent
besedilo: »Eksponent: $\dfrac{Q_\mathrm{v}}{kT} = \dfrac{0{,}68}{0{,}0752} \approx 9{,}04$.« -/
theorem primer_4_eksponent : |(8.617e-5 : ℝ) * 873.15 - 0.0752| < 0.00005 ∧ |(0.68 : ℝ) / (8.617e-5 * 873.15) - 9.04| < 0.005 ∧ |(0.68 : ℝ) / 0.0752 - 9.04| < 0.005 := by norm_num [abs_lt]

/-! ## Pogoste napake in povzetek -/

/-- Narisanih krogel (točk mreže v zaprti celici) je 14, celici pripadajo 4 atomi; vseh 14 leži tudi v sosednjih celicah.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#vse-krogle
besedilo: »Na sliki FCC celice je $14$ krogel, zato nekateri vzamejo $n = 14$. Večina krogel pa pripada tudi sosednjim celicam. Prav je $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$.« -/
theorem vse_krogle : ((kocka 0 2).filter KPloC).card = 14 ∧ (∀ p ∈ (kocka 0 2).filter KPloC, 1 < celic p) ∧ atomov KPloC = 8 * (1 / 8) + 6 * (1 / 2) ∧ (8 : ℚ) * (1 / 8) + 6 * (1 / 2) = 4 ∧
    atomov KPloC ≠ 14 := ⟨by decide +kernel, by decide +kernel, by rw [stevila.2.2]; norm_num, by norm_num, by rw [stevila.2.2]; norm_num⟩

example := vse_krogle.2.1 (1, 1, 0) (by decide)

/-- V vsaki od treh mrež je a natanko določen z R; a = 2R je pogoj dotika v preprosti kubični mreži, v BCC in FCC pa nikoli.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#rob-ni-2r
besedilo: »Zapis $a = 2R$ velja le za preprosto kubično mrežo. V BCC se atomi dotikajo po prostorski diagonali ($a = \tfrac{4R}{\sqrt3}$), v FCC po ploskovni ($a = \tfrac{4R}{\sqrt2}$).« -/
theorem rob_ni_2r (a r : ℝ) (ha : 0 < a) : (Dotik PK a r ↔ a = 2 * r) ∧ (Dotik KPC a r ↔ a = 4 * r / √3) ∧ (Dotik KPloC a r ↔ a = 4 * r / √2) ∧
    (Dotik KPC a r → a ≠ 2 * r) ∧ (Dotik KPloC a r → a ≠ 2 * r) := by
  have x := m3
  have y := m2
  refine ⟨dotik_pk ha, dotik_kpc ha, by rw [dotik_kploc4 ha, eq_div_iff k2.1.ne'], fun h e => ?_, fun h e => ?_⟩
  · have := (dotik_kpc4 ha).1 h; nlinarith
  · have := (dotik_kploc4 ha).1 h; nlinarith

example := (rob_ni_2r _ 0.1241 ((poz _ (by norm_num)).1)).2.2.2.1 ((poz _ (by norm_num)).2.1)

/-- Rob, vpisan v nm namesto v cm: gostota se zmanjša natanko za faktor 10²¹.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#pozabljena-pretvorba
besedilo: »Če vstaviš $a = 0{,}362$ kar v cm, je gostota napačna za faktor $10^{21}$. Vedno pretvori: $1\,\mathrm{nm} = 10^{-7}\,\mathrm{cm}$.« -/
theorem pozabljena_pretvorba (n M NA : ℝ) (hN : 0 < NA) : n * M / ((0.362 * 1e-7) ^ 3 * NA) = 1e21 * (n * M / (0.362 ^ 3 * NA)) ∧ 1 * nano = 1e-7 * cm := by
  refine ⟨?_, by norm_num [nano, cm]⟩
  field_simp
  norm_num
  ring

example := pozabljena_pretvorba 4 63.55 6.022e23 (by norm_num)

/-- Povzetek za BCC.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#povzetek-bcc
besedilo: »BCC: $2$ atoma, KŠ $8$, zapolnjenost $0{,}68$, $a\sqrt3 = 4R$« -/
theorem povzetek_bcc (a R : ℝ) (ha : 0 < a) (h : Dotik KPC a R) : atomov KPC = 2 ∧ (∀ p, KPC p → (sosedi KPC 3 p).ncard = 8) ∧ |zapolnitev 2 R a - 0.68| < 0.005 ∧ a * √3 = 4 * R :=
  ⟨stevila.2.1, sosedje.1, (f_kpc2 ha h).2, (dotik_kpc4 ha).1 h⟩

example := povzetek_bcc _ _ ((poz 0.1241 (by norm_num)).1) ((poz _ (by norm_num)).2.1)

/-- Povzetek za FCC.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#povzetek-fcc
besedilo: »FCC: $4$ atomi; KŠ $12$; zapolnjenost $0{,}74$; $a\sqrt2 = 4R$« -/
theorem povzetek_fcc (a R : ℝ) (ha : 0 < a) (h : Dotik KPloC a R) : atomov KPloC = 4 ∧ (∀ p, KPloC p → (sosedi KPloC 2 p).ncard = 12) ∧ |zapolnitev 4 R a - 0.74| < 0.005 ∧ a * √2 = 4 * R :=
  ⟨stevila.2.2, sosedje.2, (f_kploc2 ha h).2, (dotik_kploc4 ha).1 h⟩

example := povzetek_fcc _ _ ((poz 0.128 (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Teoretična gostota kristalov BCC (2 atoma) in FCC (4 atomi) iz k³ celic.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#povzetek-gostota
besedilo: »Teoretična gostota: $\rho = \dfrac{nM}{a^3 N_\mathrm{A}}$.« -/
theorem povzetek_gostota (M NA a : ℝ) (k : ℕ) (hk : 0 < k) (hN : 0 < NA) (ha : 0 < a) :
    (k ^ 3 * (atomov KPC : ℝ)) * (M / NA) / (k * a) ^ 3 = 2 * M / (a ^ 3 * NA) ∧ (k ^ 3 * (atomov KPloC : ℝ)) * (M / NA) / (k * a) ^ 3 = 4 * M / (a ^ 3 * NA) := by
  rw [stevila.2.1, stevila.2.2]
  exact ⟨by exact_mod_cast gostota 2 M NA a k hk hN ha, by exact_mod_cast gostota 4 M NA a k hk hN ha⟩

example := povzetek_gostota 55.85 6.022e23 0.2866e-7 4 (by norm_num) (by norm_num) (by norm_num)

/-- Število atomov v obeh celicah in zvezi iz najmanjše razdalje med središči.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#zvezi
besedilo: »Štetje atomov v celici ter izpeljavo zvez $a\sqrt3 = 4R$ (BCC) in $a\sqrt2 = 4R$ (FCC).« -/
theorem zvezi (a R : ℝ) (ha : 0 < a) : atomov KPC = 2 ∧ atomov KPloC = 4 ∧
    (IsLeast {d | ∃ p q, KPC p ∧ KPC q ∧ p ≠ q ∧ d = dist (lega a p) (lega a q)} (2 * R) ↔ a * √3 = 4 * R) ∧
    (IsLeast {d | ∃ p q, KPloC p ∧ KPloC q ∧ p ≠ q ∧ d = dist (lega a p) (lega a q)} (2 * R) ↔ a * √2 = 4 * R) :=
  ⟨stevila.2.1, stevila.2.2, dotik_kpc4 ha, dotik_kploc4 ha⟩

example := zvezi 0.2866 0.1241 (by norm_num)

/-- Gostota popolnega kristala iz k³ celic in njen obrat; n celo število loči BCC (2) in FCC (4).
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#gostota-in-obrat
besedilo: »Izpeljavo $\rho = \dfrac{nM}{a^3N_\mathrm{A}}$ s pogoji (popoln kristal) in njeno obratno uporabo za določitev mreže.« -/
theorem gostota_in_obrat (ρ n M NA a : ℝ) (k : ℕ) (hk : 0 < k) (hM : 0 < M) (hN : 0 < NA) (ha : 0 < a) (h : ρ = (k ^ 3 * n) * (M / NA) / (k * a) ^ 3) :
    ρ = n * M / (a ^ 3 * NA) ∧ n = ρ * a ^ 3 * NA / M ∧ atomov KPC = 2 ∧ atomov KPloC = 4 := by
  rw [gostota n M NA a k hk hN ha] at h
  exact ⟨h, (primer_3_obrazci ρ n M NA a 1 1 one_pos hM hN ha).1.1 h, stevila.2.1, stevila.2.2⟩

example := gostota_in_obrat _ 4 63.55 6.022e23 0.362e-7 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Naloga 1 -/

/-- pomozno -/
theorem kub {a x y : ℝ} (hx : 0 ≤ x) (h1 : x < a) (h2 : a < y) : x ^ 3 < a ^ 3 ∧ a ^ 3 < y ^ 3 := by
  have : 0 < a := by linarith
  constructor <;> gcongr

/-- pomozno -/
theorem fe_b {a : ℝ} (ha : 0 < a) (h : Dotik KPC a 0.1258) : 0.29052265 < a ∧ a < 0.29052266 := by
  have b := abs_lt.1 (kor (x := 3) (a := 1.732050805) (e := 0.000000005) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  rw [(dotik_kpc ha).1 h]
  constructor
  · rw [lt_div_iff₀ k3.1]; linarith [b.1, b.2]
  · rw [div_lt_iff₀ k3.1]; linarith [b.1, b.2]

/-- pomozno -/
theorem fe_f {a : ℝ} (ha : 0 < a) (h : Dotik KPloC a 0.1289) : 0.36458425 < a ∧ a < 0.36458426 := by
  have b := abs_lt.1 (kor (x := 2) (a := 1.414213565) (e := 0.000000005) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  rw [(dotik_kploc ha).1 h]
  constructor <;> linarith [b.1, b.2]

/-- Mrežni parameter BCC pri 912 °C.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-1-bcc
besedilo: »BCC: $a_\mathrm{B} = \dfrac{4R}{\sqrt3} = \dfrac{4 \cdot 0{,}1258}{\sqrt3}\,\mathrm{nm} \approx 0{,}2905\,\mathrm{nm}$.« -/
theorem naloga_1_bcc (a : ℝ) (ha : 0 < a) (h : Dotik KPC a 0.1258) : a = 4 * 0.1258 / √3 ∧ |a - 0.2905| < 0.00005 := by
  have b := fe_b ha h
  refine ⟨(dotik_kpc ha).1 h, ?_⟩
  rw [abs_lt]; constructor <;> linarith [b.1, b.2]

example := naloga_1_bcc _ ((poz _ (by norm_num)).1) ((poz _ (by norm_num)).2.1)

/-- Mrežni parameter FCC pri 912 °C.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-1-fcc
besedilo: »FCC: $a_\mathrm{F} = 2\sqrt2\,R = 2\sqrt2 \cdot 0{,}1289\,\mathrm{nm} \approx 0{,}3646\,\mathrm{nm}$.« -/
theorem naloga_1_fcc (a : ℝ) (ha : 0 < a) (h : Dotik KPloC a 0.1289) : a = 2 * √2 * 0.1289 ∧ |a - 0.3646| < 0.00005 := by
  have b := fe_f ha h
  refine ⟨(dotik_kploc ha).1 h, ?_⟩
  rw [abs_lt]; constructor <;> linarith [b.1, b.2]

example := naloga_1_fcc _ ((poz _ (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Prostornina na atom v BCC: a³ na zapisana mesta 0,024521, polovica tega je natanko 0,0122605; nezaokrožena vrednost se od nje razlikuje za manj kot 10⁻⁷.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-1-atom-bcc
besedilo: »BCC: $\dfrac{a_\mathrm{B}^3}{2} = \dfrac{0{,}024521}{2}\,\mathrm{nm^3} \approx 0{,}0122605\,\mathrm{nm^3}$.« -/
theorem naloga_1_atom_bcc (a : ℝ) (ha : 0 < a) (h : Dotik KPC a 0.1258) : |a ^ 3 - 0.024521| < 0.0000005 ∧ (0.024521 : ℝ) / 2 = 0.0122605 ∧ |a ^ 3 / 2 - 0.0122605| < 0.0000001 := by
  have b := fe_b ha h
  have c := kub (by norm_num) b.1 b.2
  norm_num at c
  refine ⟨?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [c.1, c.2]

example := naloga_1_atom_bcc _ ((poz _ (by norm_num)).1) ((poz _ (by norm_num)).2.1)

/-- Prostornina na atom v FCC (četrtina zaokrožene vrednosti je točno na polovici zadnjega mesta).
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-1-atom-fcc
besedilo: »$\dfrac{a_\mathrm{F}^3}{4} = \dfrac{0{,}048461}{4}\,\mathrm{nm^3} \approx 0{,}0121153\,\mathrm{nm^3}$.« -/
theorem naloga_1_atom_fcc (a : ℝ) (ha : 0 < a) (h : Dotik KPloC a 0.1289) : |a ^ 3 - 0.048461| < 0.0000005 ∧ |(0.048461 : ℝ) / 4 - 0.0121153| ≤ 0.00000005 ∧ |a ^ 3 / 4 - 0.0121153| < 0.00000005 := by
  have b := fe_f ha h
  have c := kub (by norm_num) b.1 b.2
  norm_num at c
  refine ⟨?_, by norm_num [abs_le], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [c.1, c.2]

example := naloga_1_atom_fcc _ ((poz _ (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Relativna sprememba prostornine istega števila atomov, natančno in z zaokroženimi vrednostmi.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-1-sprememba
besedilo: »Relativna sprememba: $\dfrac{0{,}0121153 - 0{,}0122605}{0{,}0122605} \approx -0{,}0118 = -1{,}18\,\%$.« -/
theorem naloga_1_sprememba (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h : Dotik KPC a 0.1258) (g : Dotik KPloC b 0.1289) :
    |(b ^ 3 / 4 - a ^ 3 / 2) / (a ^ 3 / 2) - -0.0118| < 0.00005 ∧ |((0.0121153 : ℝ) - 0.0122605) / 0.0122605 - -0.0118| < 0.00005 ∧ (-0.0118 : ℝ) = -1.18 / 100 := by
  have x := kub (by norm_num) (fe_b ha h).1 (fe_b ha h).2
  have y := kub (by norm_num) (fe_f hb g).1 (fe_f hb g).2
  norm_num at x y
  refine ⟨delj (by positivity) ?_ ?_, by norm_num [abs_lt], by norm_num⟩ <;> linarith [x.1, x.2, y.1, y.2]

example := naloga_1_sprememba _ _ ((poz _ (by norm_num)).1) ((poz _ (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.1) ((poz _ (by norm_num)).2.2.2)

/-- Gostota BCC: masa atoma, deljena s prostornino na atom (a v nm, 1 nm³ = 10⁻²¹ cm³).
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-1-gostota-bcc
besedilo: »Gostota je masa atoma, deljena s prostornino na atom: $\rho_\mathrm{B} = \dfrac{55{,}85}{6{,}022\cdot10^{23} \cdot 1{,}2261\cdot10^{-23}}\,\mathrm{g/cm^3} \approx 7{,}56\,\mathrm{g/cm^3}$ ($1\,\mathrm{nm^3} = 10^{-21}\,\mathrm{cm^3}$).« -/
theorem naloga_1_gostota_bcc (a : ℝ) (ha : 0 < a) (h : Dotik KPC a 0.1258) : 55.85 / 6.022e23 / (a ^ 3 / 2 * 1e-21) = 2 * 55.85 / ((a * 1e-7) ^ 3 * 6.022e23) ∧
    |55.85 / 6.022e23 / (a ^ 3 / 2 * 1e-21) - 7.56| < 0.005 ∧ |(55.85 : ℝ) / (6.022e23 * 1.2261e-23) - 7.56| < 0.005 ∧ nano ^ 3 = 1e-21 * cm ^ 3 := by
  have x := kub (by norm_num) (fe_b ha h).1 (fe_b ha h).2
  norm_num at x
  refine ⟨by field_simp; norm_num, delj (by positivity) ?_ ?_, by norm_num [abs_lt], by norm_num [nano, cm]⟩ <;> linarith [x.1, x.2]

example := naloga_1_gostota_bcc _ ((poz _ (by norm_num)).1) ((poz _ (by norm_num)).2.1)

/-- Gostota FCC.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-1-gostota-fcc
besedilo: »$\rho_\mathrm{F} = \dfrac{55{,}85}{6{,}022\cdot10^{23} \cdot 1{,}2115\cdot10^{-23}}\,\mathrm{g/cm^3} \approx 7{,}66\,\mathrm{g/cm^3}$.« -/
theorem naloga_1_gostota_fcc (a : ℝ) (ha : 0 < a) (h : Dotik KPloC a 0.1289) :
    |55.85 / 6.022e23 / (a ^ 3 / 4 * 1e-21) - 7.66| < 0.005 ∧ |(55.85 : ℝ) / (6.022e23 * 1.2115e-23) - 7.66| < 0.005 := by
  have x := kub (by norm_num) (fe_f ha h).1 (fe_f ha h).2
  norm_num at x
  refine ⟨delj (by positivity) ?_ ?_, by norm_num [abs_lt]⟩ <;> linarith [x.1, x.2]

example := naloga_1_gostota_fcc _ ((poz _ (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-! ## Naloga 2 -/

/-- Skupna prostornina n krogel s polmerom R (Lebesguova mera), deljena s prostornino celice V.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-2-definicija
besedilo: »$\mathrm{FZ} = \dfrac{n \cdot \tfrac43\pi R^3}{V_\mathrm{c}}$« -/
theorem naloga_2_definicija (n : ℕ) (R V : ℝ) (hR : 0 ≤ R) : (∑ _ : Fin n, volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) R)) / V = n * (4 / 3 * π * R ^ 3) / V := by
  simp [krogla hR]

example := naloga_2_definicija 4 0.128 0.0474 (by norm_num)

/-- Preprosta kubična mreža: atomi, dotik po robu, prostornina celice.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-2-preprosta
besedilo: »Preprosta kubična: $n = 8 \cdot \tfrac18 = 1$, atoma se dotikata po robu, $a = 2R$, $V_\mathrm{c} = 8R^3$.« -/
theorem naloga_2_preprosta (a R : ℝ) (ha : 0 < a) (h : Dotik PK a R) :
    atomov PK = 8 * (1 / 8) ∧ atomov PK = 1 ∧ dist (lega a (0, 0, 0)) (lega a (2, 0, 0)) = 2 * R ∧ a = 2 * R ∧ a ^ 3 = 8 * R ^ 3 := by
  have e := (dotik_pk ha).1 h
  exact ⟨by rw [stevila.1]; norm_num, stevila.1, by rw [(raz ha).1, e], e, by rw [e]; ring⟩

example := naloga_2_preprosta 2 1 (by norm_num) ((dotik_pk (by norm_num)).2 (by norm_num))

/-- Zapolnjenost preproste kubične mreže.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-2-zapolnjenost-preproste
besedilo: »$\mathrm{FZ} = \dfrac{\tfrac43\pi R^3}{8R^3} = \dfrac{\pi}{6} \approx 0{,}524$.« -/
theorem naloga_2_zapolnjenost_preproste (a R : ℝ) (ha : 0 < a) (h : Dotik PK a R) :
    zapolnitev 1 R a = 4 / 3 * π * R ^ 3 / (8 * R ^ 3) ∧ zapolnitev 1 R a = π / 6 ∧ |zapolnitev 1 R a - 0.524| < 0.0005 := by
  have e := (dotik_pk ha).1 h
  have hR : 0 < R := by linarith
  have p := pi_meji
  refine ⟨by rw [f_pk ha h]; field_simp; norm_num, f_pk ha h, ?_⟩
  rw [f_pk ha h, abs_lt]; constructor <;> linarith

example := naloga_2_zapolnjenost_preproste 2 1 (by norm_num) ((dotik_pk (by norm_num)).2 (by norm_num))

/-- FCC: atomi, dotik, prostornina celice.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-2-fcc
besedilo: »FCC: $n = 4$, dotik po ploskovni diagonali, $a = 2\sqrt2R$, $V_\mathrm{c} = 16\sqrt2R^3$.« -/
theorem naloga_2_fcc (a R : ℝ) (ha : 0 < a) (h : Dotik KPloC a R) :
    atomov KPloC = 4 ∧ dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = 4 * R ∧ a = 2 * √2 * R ∧ a ^ 3 = 16 * √2 * R ^ 3 :=
  ⟨stevila.2.2, by rw [(raz ha).2.1]; exact (dotik_kploc4 ha).1 h, (dotik_kploc ha).1 h, v_kploc ha h⟩

example := naloga_2_fcc _ _ ((poz 0.128 (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Zapolnjenost FCC.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-2-zapolnjenost-fcc
besedilo: »$\mathrm{FZ} = \dfrac{4 \cdot \tfrac43\pi R^3}{16\sqrt2R^3} = \dfrac{\pi}{3\sqrt2} \approx 0{,}740$.« -/
theorem naloga_2_zapolnjenost_fcc (a R : ℝ) (ha : 0 < a) (h : Dotik KPloC a R) :
    zapolnitev 4 R a = 4 * (4 / 3 * π * R ^ 3) / (16 * √2 * R ^ 3) ∧ zapolnitev 4 R a = π / (3 * √2) ∧ |zapolnitev 4 R a - 0.740| < 0.0005 := by
  have hR := polmer_poz ha k2.1 ((dotik_kploc4 ha).1 h)
  exact ⟨by rw [zapolnitev, krogla hR.le, v_kploc ha h], f_kploc ha h, (f_kploc2 ha h).1⟩

example := naloga_2_zapolnjenost_fcc _ _ ((poz 0.128 (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Aluminij (FCC, 0,405 nm, 26,98 g/mol) ima večjo zapolnjenost kot železo (BCC, 0,2866 nm, 55,85 g/mol), a manjšo gostoto. Teoretični gostoti se od navedenih 2,70 in 7,87
razlikujeta za manj kot 0,005 oziroma 0,01.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#naloga-2-gostota
besedilo: »večja zapolnjenost ne pomeni večje gostote: aluminij (FCC) ima $2{,}70\,\mathrm{g/cm^3}$, železo (BCC) $7{,}87\,\mathrm{g/cm^3}$.« -/
theorem naloga_2_gostota (R S : ℝ) (h : Dotik KPloC 0.405 R) (g : Dotik KPC 0.2866 S) : zapolnitev 2 S 0.2866 < zapolnitev 4 R 0.405 ∧
    (4 : ℝ) * 26.98 / ((0.405e-7) ^ 3 * 6.022e23) < 2 * 55.85 / ((0.2866e-7) ^ 3 * 6.022e23) ∧ |(4 : ℝ) * 26.98 / ((0.405e-7) ^ 3 * 6.022e23) - 2.70| < 0.005 ∧
    |(2 : ℝ) * 55.85 / ((0.2866e-7) ^ 3 * 6.022e23) - 7.87| < 0.01 ∧ (2.70 : ℝ) < 7.87 := by
  have x := abs_lt.1 (f_kploc2 (by norm_num) h).2
  have y := abs_lt.1 (f_kpc2 (by norm_num) g).2
  exact ⟨by linarith [x.1, y.2], by norm_num, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num⟩

example := naloga_2_gostota _ _ ((zgl (by norm_num)).2.1) ((zgl (by norm_num)).1)

/-! ## Na sliki in bolj natančno -/

/-- Prerez skozi ploskev: središče ploskve je na diagonali med ogliščema, krogle se zvrstijo R + 2R + R; med ogliščnima kroglama ob robu je reža a − 2R > 0.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#prerez-fcc
besedilo: »Po diagonali se vrstijo: polovica ogliščnega atoma ($R$), cel atom na ploskvi ($2R$) in polovica drugega ogliščnega atoma ($R$). Skupaj $4R = a\sqrt2$. Po robu kocke se atoma ne dotikata, med njima je reža.« -/
theorem prerez_fcc (a R : ℝ) (ha : 0 < a) (h : Dotik KPloC a R) :
    dist (lega a (0, 0, 0)) (lega a (1, 1, 0)) = R + R ∧ dist (lega a (1, 1, 0)) (lega a (2, 2, 0)) = R + R ∧ dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = R + 2 * R + R ∧
      R + 2 * R + R = 4 * R ∧ 4 * R = a * √2 ∧ dist (lega a (0, 0, 0)) (lega a (2, 0, 0)) = a ∧ 0 < a - 2 * R := by
  have d := raz ha
  have e := (dotik_kploc4 ha).1 h
  have y := m2
  refine ⟨by rw [d.2.2.2.1]; linarith, by rw [d.2.2.2.2.1]; linarith, by rw [d.2.1]; linarith, by ring, e.symm, d.1, ?_⟩
  nlinarith

example := prerez_fcc _ _ ((poz 0.128 (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Prerez BCC skozi robova x = y = 0 in x = y = a: pravokotnik s stranicama a in a√2 (Pitagora za diagonalo), središčni atom je razpolovišče diagonale.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#prerez-bcc
besedilo: »Dobiš pravokotnik s stranicama $a$ in $a\sqrt2$ in atomom v sredini. Po diagonali tega pravokotnika, ki je prostorska diagonala kocke, se zvrstijo $R + 2R + R = 4R = a\sqrt3$.« -/
theorem prerez_bcc (a R : ℝ) (ha : 0 < a) (h : Dotik KPC a R) :
    dist (lega a (0, 0, 0)) (lega a (0, 0, 2)) = a ∧ dist (lega a (0, 0, 0)) (lega a (2, 2, 0)) = a * √2 ∧
      dist (lega a (0, 0, 2)) (lega a (2, 2, 0)) ^ 2 = a ^ 2 + (a * √2) ^ 2 ∧ midpoint ℝ (lega a (0, 0, 0)) (lega a (2, 2, 2)) = lega a (1, 1, 1) ∧
      dist (lega a (0, 0, 0)) (lega a (2, 2, 2)) = R + 2 * R + R ∧ R + 2 * R + R = 4 * R ∧ 4 * R = a * √3 := by
  have d := raz ha
  have e := (dotik_kpc4 ha).1 h
  refine ⟨?_, d.2.1, ?_, ?_, by rw [d.2.2.1]; linarith, by ring, e.symm⟩
  · rw [razdalja ha.le, show ((N (0, 0, 0) (0, 0, 2) : ℤ) : ℝ) = 2 ^ 2 by norm_num [N], Real.sqrt_sq (by norm_num)]; ring
  · rw [razdalja ha.le, mul_pow, Real.sq_sqrt (by norm_num [N]), mul_pow, Real.sq_sqrt (by norm_num)]; norm_num [N]; ring
  · ext i
    fin_cases i <;> simp [midpoint_eq_smul_add, lega] <;> ring

example := prerez_bcc _ _ ((poz 0.1241 (by norm_num)).1) ((poz _ (by norm_num)).2.1)

/-- Idealni HCP: krogle s polmerom R = a/2 v plasti tvorijo enakostranični trikotnik s stranico a, krogla naslednje plasti na višini c/2 (x, y, c/2) se dotika vseh treh.
Prizma ima osnovno ploskev iz šestih takih trikotnikov, višino c in 6 atomov (podatek).
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#hcp
besedilo: »Za idealni HCP je razmerje višine in osnovnice celice $c/a = \sqrt{8/3} \approx 1{,}633$, zapolnjenost pa enaka kot pri FCC« -/
theorem hcp (a c x y : ℝ) (ha : 0 < a) (hc : 0 < c) (h1 : x ^ 2 + y ^ 2 + (c / 2) ^ 2 = a ^ 2) (h2 : (x - a) ^ 2 + y ^ 2 + (c / 2) ^ 2 = a ^ 2)
    (h3 : (x - a / 2) ^ 2 + (y - a * √3 / 2) ^ 2 + (c / 2) ^ 2 = a ^ 2) :
    c / a = √(8 / 3) ∧ |√(8 / 3) - 1.633| < 0.0005 ∧ 6 * volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) (a / 2)) / (6 * (a * (a * √3 / 2) / 2) * c) = π / (3 * √2) := by
  have k := k3
  have hx : x = a / 2 := by
    have : a * (2 * x - a) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h <;> linarith
  subst hx
  have hy : y = a * √3 / 6 := by
    have : a * √3 * (y - a * √3 / 6) = 0 := by linear_combination h1 - h3 + a ^ 2 / 12 * k.2
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h (mul_pos ha k.1).ne'
    · linarith
  have hc2 : c ^ 2 = 8 / 3 * a ^ 2 := by
    rw [hy] at h1
    linear_combination 4 * h1 - a ^ 2 / 9 * k.2
  have e : c / a = √(8 / 3) := by
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by positivity)]
    field_simp; linarith
  refine ⟨e, kor (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  have hc3 : √3 * c = 2 * √2 * a := by
    have : (√3 * c) ^ 2 = (2 * √2 * a) ^ 2 := by
      rw [mul_pow, Real.sq_sqrt (by norm_num), hc2, mul_pow, mul_pow, Real.sq_sqrt (by norm_num)]; ring
    exact (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).1 this
  rw [krogla (by linarith), show 6 * (a * (a * √3 / 2) / 2) * c = 3 / 2 * a ^ 2 * (√3 * c) by ring, hc3]
  have := k2.1
  field_simp
  norm_num

/-- pomozno -/
theorem hcp_zgled : (0 : ℝ) < √(8 / 3) ∧ ((1 : ℝ) / 2) ^ 2 + (√3 / 6) ^ 2 + (√(8 / 3) / 2) ^ 2 = 1 ^ 2 ∧ ((1 : ℝ) / 2 - 1) ^ 2 + (√3 / 6) ^ 2 + (√(8 / 3) / 2) ^ 2 = 1 ^ 2 ∧
    ((1 : ℝ) / 2 - 1 / 2) ^ 2 + (√3 / 6 - 1 * √3 / 2) ^ 2 + (√(8 / 3) / 2) ^ 2 = 1 ^ 2 := by
  have a : √(8 / 3 : ℝ) ^ 2 = 8 / 3 := Real.sq_sqrt (by norm_num)
  have b : √(3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨by positivity, ?_, ?_, ?_⟩
  · linear_combination a / 4 + b / 36
  · linear_combination a / 4 + b / 36
  · linear_combination a / 4 + b / 9

example := hcp 1 (√(8 / 3)) (1 / 2) (√3 / 6) one_pos hcp_zgled.1 hcp_zgled.2.1 hcp_zgled.2.2.1 hcp_zgled.2.2.2

/-- Najkrajši neničelni mrežni vektor FCC (premik od atoma do atoma) meri a√2/2; vsak tako dolg vektor ima smer ploskovne diagonale (ena koordinata 0, drugi ±a/2). To je razdalja med sosednjima atomoma 2R.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#burgers
besedilo: »V FCC je najkrajši Burgersov vektor vzdolž ploskovne diagonale, $|\vec b| = \tfrac{a\sqrt2}{2}$, kar je ravno razdalja med sosednjima atomoma.« -/
theorem burgers (a R : ℝ) (ha : 0 < a) (h : Dotik KPloC a R) :
    IsLeast {d | ∃ b, KPloC b ∧ b ≠ (0, 0, 0) ∧ d = dist (lega a (0, 0, 0)) (lega a b)} (a * √2 / 2) ∧
      (∀ x y z : ℤ, dist (lega a (0, 0, 0)) (lega a (x, y, z)) = a * √2 / 2 → (x = 0 ∧ |y| = 1 ∧ |z| = 1) ∨ (y = 0 ∧ |x| = 1 ∧ |z| = 1) ∨ (z = 0 ∧ |x| = 1 ∧ |y| = 1)) ∧
      a * √2 / 2 = 2 * R := by
  have e := (dotik_kploc4 ha).1 h
  have d := raz ha
  refine ⟨⟨⟨(1, 1, 0), by decide, by decide, d.2.2.2.1.symm⟩, ?_⟩, fun x y z g => ?_, by linarith⟩
  · rintro _ ⟨b, h1, h2, rfl⟩
    rw [show a * √2 / 2 = 2 * R by linarith]
    exact h.2 ⟨(0, 0, 0), b, by decide, h1, h2.symm, rfl⟩
  · rw [razdalja ha.le, show a * √2 / 2 = a / 2 * √2 by ring] at g
    have g1 := mul_left_cancel₀ (by positivity) g
    have g2 : N (0, 0, 0) (x, y, z) = 2 := by
      have : ((N (0, 0, 0) (x, y, z) : ℤ) : ℝ) = 2 := by
        have p : (0 : ℝ) ≤ (N (0, 0, 0) (x, y, z) : ℤ) := by simp only [N]; push_cast; positivity
        exact (Real.sqrt_inj p (by norm_num)).1 g1
      exact_mod_cast this
    have g3 : x ^ 2 + y ^ 2 + z ^ 2 = 2 := by rw [← g2]; simp only [N]; ring
    obtain ⟨⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩⟩ := majhen g3.le (by norm_num)
    interval_cases x <;> interval_cases y <;> interval_cases z <;> simp_all

example := burgers _ _ ((poz 0.128 (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Prosta energija na mrežno mesto pri deležu vrzeli x: energija xQ minus T-krat entropija mešanja (Boltzmann, Stirlingov približek). -/
noncomputable def prosta (Q kT x : ℝ) : ℝ := x * Q + kT * (x * log x + (1 - x) * log (1 - x))

/-- Pri T > 0 obstaja delež vrzeli x med 0 in 1 z manjšo prosto energijo kot pri kristalu brez vrzeli (x = 0).
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#brez-vrzeli
besedilo: »Kristal brez vrzeli zato pri $T > 0$ ni stabilen.« -/
theorem brez_vrzeli (Q k T : ℝ) (hQ : 0 < Q) (hk : 0 < k) (hT : 0 < T) : ∃ x ∈ Ioo (0 : ℝ) 1, prosta Q (k * T) x < prosta Q (k * T) 0 := by
  have hkT := mul_pos hk hT
  obtain ⟨u, hu⟩ : ∃ u, u = exp (-(Q / (k * T))) := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact exp_pos _
  have u1 : u < 1 := by rw [hu, exp_lt_one_iff, neg_lt_zero]; positivity
  have lu : log u = -(Q / (k * T)) := by rw [hu, log_exp]
  refine ⟨u, ⟨u0, u1⟩, ?_⟩
  have l1 : log (1 - u) < 0 := Real.log_neg (by linarith) (by linarith)
  have q : k * T * (Q / (k * T)) = Q := by field_simp
  simp only [prosta, lu, log_zero, sub_zero, log_one, zero_mul, mul_zero, add_zero]
  have : 0 < k * T * ((1 - u) * -log (1 - u)) := mul_pos hkT (mul_pos (by linarith) (by linarith))
  nlinarith

example := brez_vrzeli 0.68 8.617e-5 873.15 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Atomi, sosedi in zapolnjenost FCC.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#kviz-fcc
besedilo: »$8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$ atomi, vsak ima $12$ najbližjih sosedov, atomi zapolnijo $74\,\%$ prostora.« -/
theorem kviz_fcc (a R : ℝ) (ha : 0 < a) (h : Dotik KPloC a R) : atomov KPloC = 8 * (1 / 8) + 6 * (1 / 2) ∧ atomov KPloC = 4 ∧ (∀ p, KPloC p → (sosedi KPloC 2 p).ncard = 12) ∧
    |zapolnitev 4 R a * 100 - 74| < 0.5 := by
  have x := abs_lt.1 (f_kploc2 ha h).2
  exact ⟨by rw [stevila.2.2]; norm_num, stevila.2.2, sosedje.2, by rw [abs_lt]; constructor <;> linarith [x.1, x.2]⟩

example := kviz_fcc _ _ ((poz 0.128 (by norm_num)).2.2.1) ((poz _ (by norm_num)).2.2.2)

/-- Polmer atoma železa; vrednosti a/2 in a√2/4 iz napačnih odgovorov nista enaki.
trditev: UNI-ULFKKT-MATINZ/kristalna-zgradba-kovin#kviz-zelezo
besedilo: »V BCC velja $a\sqrt3 = 4R$, torej $R = \dfrac{a\sqrt3}{4} = \dfrac{0{,}2866\,\mathrm{nm}\cdot\sqrt3}{4} \approx 0{,}124\,\mathrm{nm}$.« -/
theorem kviz_zelezo (R : ℝ) (h : Dotik KPC 0.2866 R) :
    0.2866 * √3 = 4 * R ∧ R = 0.2866 * √3 / 4 ∧ |R - 0.124| < 0.0005 ∧ R ≠ 0.2866 / 2 ∧ R ≠ 0.2866 * √2 / 4 := by
  have e := (polmera (by norm_num)).1.1 h
  have b := m3
  have c := m2
  refine ⟨by linarith, e, ?_, ?_, ?_⟩
  · rw [e, abs_lt]; constructor <;> linarith
  · intro g; linarith
  · intro g; linarith

example := kviz_zelezo _ ((zgl (by norm_num)).1)

end Evklid.Lekcije.UNI_ULFKKT_MATINZ.KristalnaZgradbaKovin
