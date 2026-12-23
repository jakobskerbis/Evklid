/-
vir: content/lessons/UNI-ULFS-PDEKOMPL/linearno-programiranje.md
sha256: f7294e128d462f1701a3cfef77df66cf3bd2671b67fb3d88cf0e209b48c4f8f5
Model: množine so realna števila (dovoljeni so deli pladnjev in serij), enote so izpuščene. `S m p` je dopustno območje stojnice z m kg moke in p urami pečice,
`Max z A p` pove, da je p dopustna točka območja A in ima med dopustnimi največji z (`Min` najmanjši). Senčna cena je prirastek največjega dobička na enoto vira.
Splošna dualnost je zapisana za matriko A z m vrsticami in n stolpci. »Slovar« so enačbe med spremenljivkami, ki veljajo, ko veljajo definicije dopolnilnih.
Oglišče je ekstremna točka dopustnega območja. Modela in duala nalog 1 in 3 sta zapisana z matriko podatkov iz besedila (`naloga_1_1`, `naloga_1_9`, `naloga_3_1`,
`naloga_3_2`); prevod zgodbe v podatke je del modela in ni dokazan.
Ni v Leanu: krepka dualnost v splošnem (enakost vrednosti je dokazana pri stojnici, delavnici in livarni; komplementarnost je zato dokazana za par dopustnih točk z enako
vrednostjo), simpleksna metoda kot postopek, končnost in Blandovo pravilo, bazna dopustna rešitev kot oglišče, dvofazna metoda in veliki M, gradient in slika,
optimum vzdolž celega roba v splošnem (dokazan je zgled s pito po 5 €), primerjava z Lagrangeevimi multiplikatorji, zgodba, uporaba v restavraciji.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFS_PDEKOMPL.LinearnoProgramiranje

open Matrix

/-- Dopustno območje stojnice z m kg moke in p urami pečice. -/
def S (m p : ℝ) : Set (ℝ × ℝ) := {q | q.1 + q.2 ≤ m ∧ 2 * q.1 + q.2 ≤ p ∧ 0 ≤ q.1 ∧ 0 ≤ q.2}

/-- Dopustno območje duala stojnice. -/
def Du : Set (ℝ × ℝ) := {q | 5 ≤ q.1 + 2 * q.2 ∧ 3 ≤ q.1 + q.2 ∧ 0 ≤ q.1 ∧ 0 ≤ q.2}

/-- Dopustno območje malice. -/
def Ma : Set (ℝ × ℝ) := {q | 36 ≤ 4 * q.1 + 12 * q.2 ∧ 800 ≤ 200 * q.1 + 100 * q.2 ∧ 0 ≤ q.1 ∧ 0 ≤ q.2}

/-- Dopustno območje delavnice z a, b, c urami stružnice, rezkalnega in brusilnega stroja. -/
def De (a b c : ℝ) : Set (ℝ × ℝ × ℝ) := {q | 3 * q.1 + 3 * q.2.1 + q.2.2 ≤ a ∧ q.1 + 3 * q.2.1 + q.2.2 ≤ b ∧ q.1 + 4 * q.2.1 + q.2.2 ≤ c ∧ 0 ≤ q.1 ∧ 0 ≤ q.2.1 ∧ 0 ≤ q.2.2}

/-- Dopustno območje duala delavnice. -/
def Dd : Set (ℝ × ℝ × ℝ) := {q | 4 ≤ 3 * q.1 + q.2.1 + q.2.2 ∧ 5 ≤ 3 * q.1 + 3 * q.2.1 + 4 * q.2.2 ∧ 2 ≤ q.1 + q.2.1 + q.2.2 ∧ 0 ≤ q.1 ∧ 0 ≤ q.2.1 ∧ 0 ≤ q.2.2}

/-- Dopustno območje livarne (n kg mangana, k kg silicija). -/
def Li (n k : ℝ) : Set (ℝ × ℝ × ℝ) := {q | n ≤ 2 * q.1 + 2 * q.2.1 + q.2.2 ∧ k ≤ 2 * q.1 + 3 * q.2.1 + 3 * q.2.2 ∧ 0 ≤ q.1 ∧ 0 ≤ q.2.1 ∧ 0 ≤ q.2.2}

/-- Dopustno območje duala livarne. -/
def Ld : Set (ℝ × ℝ) := {q | 2 * q.1 + 2 * q.2 ≤ 10 ∧ 2 * q.1 + 3 * q.2 ≤ 11 ∧ q.1 + 3 * q.2 ≤ 10 ∧ 0 ≤ q.1 ∧ 0 ≤ q.2}

/-- p je dopustna točka z največjo vrednostjo z. -/
def Max {α : Type*} (z : α → ℝ) (A : Set α) (p : α) : Prop := p ∈ A ∧ ∀ q ∈ A, z q ≤ z p

/-- p je dopustna točka z najmanjšo vrednostjo z. -/
def Min {α : Type*} (z : α → ℝ) (A : Set α) (p : α) : Prop := p ∈ A ∧ ∀ q ∈ A, z p ≤ z q

/-- pomozno -/
theorem mS {m p x y : ℝ} : (x, y) ∈ S m p ↔ x + y ≤ m ∧ 2 * x + y ≤ p ∧ 0 ≤ x ∧ 0 ≤ y := Iff.rfl

/-- pomozno -/
theorem mDu {x y : ℝ} : (x, y) ∈ Du ↔ 5 ≤ x + 2 * y ∧ 3 ≤ x + y ∧ 0 ≤ x ∧ 0 ≤ y := Iff.rfl

/-- pomozno -/
theorem mMa {x y : ℝ} : (x, y) ∈ Ma ↔ 36 ≤ 4 * x + 12 * y ∧ 800 ≤ 200 * x + 100 * y ∧ 0 ≤ x ∧ 0 ≤ y := Iff.rfl

/-- pomozno -/
theorem mDe {a b c x y z : ℝ} : (x, y, z) ∈ De a b c ↔ 3 * x + 3 * y + z ≤ a ∧ x + 3 * y + z ≤ b ∧ x + 4 * y + z ≤ c ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z := Iff.rfl

/-- pomozno -/
theorem mDd {x y z : ℝ} : (x, y, z) ∈ Dd ↔ 4 ≤ 3 * x + y + z ∧ 5 ≤ 3 * x + 3 * y + 4 * z ∧ 2 ≤ x + y + z ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z := Iff.rfl

/-- pomozno -/
theorem mLi {n k x y z : ℝ} : (x, y, z) ∈ Li n k ↔ n ≤ 2 * x + 2 * y + z ∧ k ≤ 2 * x + 3 * y + 3 * z ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z := Iff.rfl

/-- pomozno -/
theorem mLd {x y : ℝ} : (x, y) ∈ Ld ↔ 2 * x + 2 * y ≤ 10 ∧ 2 * x + 3 * y ≤ 11 ∧ x + 3 * y ≤ 10 ∧ 0 ≤ x ∧ 0 ≤ y := Iff.rfl

/-- Optimum stojnice za bližnje količine virov.
pomozno -/
theorem opt {m p : ℝ} (h1 : m ≤ p) (h2 : p ≤ 2 * m) : Max (fun q => 5 * q.1 + 3 * q.2) (S m p) (p - m, 2 * m - p) ∧ 5 * (p - m) + 3 * (2 * m - p) = m + 2 * p := by
  refine ⟨⟨mS.mpr ⟨by linarith, by linarith, by linarith, by linarith⟩, ?_⟩, by ring⟩
  rintro ⟨x, y⟩ h
  obtain ⟨a, b, c, d⟩ := mS.mp h
  show 5 * x + 3 * y ≤ 5 * (p - m) + 3 * (2 * m - p)
  linarith

/-- pomozno -/
theorem o26 : Max (fun q => 5 * q.1 + 3 * q.2) (S 6 10) (4, 2) := by
  have := (opt (m := 6) (p := 10) (by norm_num) (by norm_num)).1
  norm_num at this; exact this

/-- pomozno -/
theorem d26 : Min (fun q => 6 * q.1 + 10 * q.2) Du (1, 2) := by
  refine ⟨mDu.mpr (by norm_num), ?_⟩
  rintro ⟨x, y⟩ h
  obtain ⟨a, b, c, d⟩ := mDu.mp h
  show (6 * 1 + 10 * 2 : ℝ) ≤ 6 * x + 10 * y
  linarith

/-! ## Uvod in razlaga -/

/-- Uvod: same pice, same pite in mešanica, ki je najboljša.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#uvod
besedilo: »Pečica dopusti $5$ pladnjev, to je $25$ €. Same pite: moke je za $6$ pladnjev, to je $18$ €. Mešanica $4$ pic in $2$ pit pa porabi vso moko in ves čas pečice ter prinese $26$ €. Zmaga mešanica« -/
theorem uvod : (∀ x : ℝ, (x, 0) ∈ S 6 10 ↔ 0 ≤ x ∧ x ≤ 5) ∧ (5 * 5 : ℝ) = 25 ∧ (∀ y : ℝ, (0, y) ∈ S 6 10 ↔ 0 ≤ y ∧ y ≤ 6) ∧ (3 * 6 : ℝ) = 18 ∧
    (4 + 2 : ℝ) = 6 ∧ (2 * 4 + 2 : ℝ) = 10 ∧ (5 * 4 + 3 * 2 : ℝ) = 26 ∧ Max (fun q => 5 * q.1 + 3 * q.2) (S 6 10) (4, 2) := by
  refine ⟨fun x => ?_, by norm_num, fun y => ?_, by norm_num, by norm_num, by norm_num, by norm_num, o26⟩ <;> rw [mS] <;> constructor
  · rintro ⟨a, b, c, d⟩; constructor <;> linarith
  · rintro ⟨a, b⟩; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨a, b, c, d⟩; constructor <;> linarith
  · rintro ⟨a, b⟩; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- Omejitve modela.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#omejitve
besedilo: »$$x + y \le 6 \ \ \text{(moka)}, \qquad 2x + y \le 10 \ \ \text{(pečica)}, \qquad x, y \ge 0.$$« -/
theorem omejitve (x y : ℝ) : (x, y) ∈ S 6 10 ↔ x + y ≤ 6 ∧ 2 * x + y ≤ 10 ∧ 0 ≤ x ∧ 0 ≤ y := mS

/-- Oglišče (5, 0).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#oglisce-pecica
besedilo: »| $(5, 0)$ | pečica in $y = 0$ | $25$ |« -/
theorem oglisce_pecica (x y : ℝ) : (2 * x + y = 10 ∧ y = 0 ↔ x = 5 ∧ y = 0) ∧ (5 * 5 + 3 * 0 : ℝ) = 25 := by
  refine ⟨⟨fun ⟨a, b⟩ => ⟨by linarith, b⟩, fun ⟨a, b⟩ => ⟨by linarith, b⟩⟩, by norm_num⟩

/-- Oglišče (4, 2).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#oglisce-obe
besedilo: »| $(4, 2)$ | moka in pečica | $26$ |« -/
theorem oglisce_obe (x y : ℝ) : (x + y = 6 ∧ 2 * x + y = 10 ↔ x = 4 ∧ y = 2) ∧ (5 * 4 + 3 * 2 : ℝ) = 26 := by
  refine ⟨⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩, by norm_num⟩

/-- Oglišče (0, 6).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#oglisce-moka
besedilo: »| $(0, 6)$ | moka in $x = 0$ | $18$ |« -/
theorem oglisce_moka (x y : ℝ) : (x + y = 6 ∧ x = 0 ↔ x = 0 ∧ y = 6) ∧ (5 * 0 + 3 * 6 : ℝ) = 18 := by
  refine ⟨⟨fun ⟨a, b⟩ => ⟨b, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, a⟩⟩, by norm_num⟩

/-- Točka (5, 1) ni dopustna.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#nedopustna
besedilo: »*Hiter preizkus:* je točka $(5, 1)$ dopustna? (Ne: $2 \cdot 5 + 1 = 11$, pečica ima le $10$ ur.)« -/
theorem nedopustna : (2 * 5 + 1 : ℝ) = 11 ∧ ((5 : ℝ), (1 : ℝ)) ∉ S 6 10 := ⟨by norm_num, fun h => by have := (mS.mp h).2.1; norm_num at this⟩

/-- Pita po 5 €: optimalen je natanko rob moke.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#premisli-rob
besedilo: »Nivojnice $5x + 5y = c$ so vzporedne z robom moke $x + y = 6$. Optimalen je cel rob od $(4, 2)$ do $(0, 6)$, povsod $z = 30$. Optimum ni več en sam, oglišči pa sta še vedno med optimalnimi.« -/
theorem premisli_rob : (∀ x y : ℝ, Max (fun q => 5 * q.1 + 5 * q.2) (S 6 10) (x, y) ↔ x + y = 6 ∧ 0 ≤ x ∧ x ≤ 4) ∧ (∀ x y : ℝ, x + y = 6 → 5 * x + 5 * y = 30) ∧
    Max (fun q => 5 * q.1 + 5 * q.2) (S 6 10) (4, 2) ∧ Max (fun q => 5 * q.1 + 5 * q.2) (S 6 10) (0, 6) := by
  have k : ∀ x y : ℝ, Max (fun q => 5 * q.1 + 5 * q.2) (S 6 10) (x, y) ↔ x + y = 6 ∧ 0 ≤ x ∧ x ≤ 4 := fun x y => by
    constructor
    · rintro ⟨h, h2⟩
      obtain ⟨a, b, c, d⟩ := mS.mp h
      have := h2 (4, 2) (mS.mpr (by norm_num))
      norm_num at this
      refine ⟨by linarith, c, by linarith⟩
    · rintro ⟨a, b, c⟩
      refine ⟨mS.mpr ⟨a.le, by linarith, b, by linarith⟩, ?_⟩
      rintro ⟨u, v⟩ h
      have := (mS.mp h).1
      show 5 * u + 5 * v ≤ 5 * x + 5 * y
      linarith
  exact ⟨k, fun x y h => by linarith, (k 4 2).mpr (by norm_num), (k 0 6).mpr (by norm_num)⟩

example := premisli_rob.2.1 4 2 (by norm_num)

/-- Dopolnilni spremenljivki.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#dopolnilni
besedilo: »$$s_1 = 6 - x - y, \qquad s_2 = 10 - 2x - y, \qquad s_1, s_2 \ge 0.$$« -/
theorem dopolnilni (x y s t : ℝ) (h1 : s = 6 - x - y) (h2 : t = 10 - 2 * x - y) : ((x, y) ∈ S 6 10 ↔ 0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ x ∧ 0 ≤ y) := by
  rw [mS, h1, h2]
  constructor <;> rintro ⟨a, b, c, d⟩ <;> refine ⟨?_, ?_, c, d⟩ <;> linarith

example := dopolnilni 0 0 6 10 (by norm_num) (by norm_num)

/-- Če je na dopustnem območju z = z₀ + Σ cⱼ Nⱼ z nenegativnimi nebaznimi Nⱼ in vsemi cⱼ ≤ 0, je točka, v kateri so vse nebazne enake 0, optimum.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#pogoj-optimuma
besedilo: »Ko imajo vse nebazne spremenljivke v vrstici $z$ koeficient $\le 0$, smo v optimumu.« -/
theorem pogoj_optimuma {α : Type*} {n : ℕ} (z : α → ℝ) (A : Set α) (p : α) (z₀ : ℝ) (c : Fin n → ℝ) (N : α → Fin n → ℝ) (hz : ∀ q ∈ A, z q = z₀ + ∑ j, c j * N q j)
    (hN : ∀ q ∈ A, ∀ j, 0 ≤ N q j) (hc : ∀ j, c j ≤ 0) (hp : p ∈ A) (h0 : ∀ j, N p j = 0) : Max z A p := by
  refine ⟨hp, fun q hq => ?_⟩
  rw [hz q hq, hz p hp]
  have a : ∑ j, c j * N p j = 0 := Finset.sum_eq_zero fun j _ => by rw [h0, mul_zero]
  have b : ∑ j, c j * N q j ≤ 0 := Finset.sum_nonpos fun j _ => mul_nonpos_of_nonpos_of_nonneg (hc j) (hN q hq j)
  linarith

example := pogoj_optimuma (fun q : ℝ × ℝ => 5 * q.1 + 3 * q.2) (S 6 10) (4, 2) 26 (![-1, -2]) (fun q => ![6 - q.1 - q.2, 10 - 2 * q.1 - q.2])
  (fun q _ => by simp [Fin.sum_univ_two]; ring) (fun q h j => by fin_cases j <;> simp <;> linarith [h.1, h.2.1]) (fun j => by fin_cases j <;> norm_num) o26.1
  (fun j => by fin_cases j <;> norm_num)

/-- Dualni omejitvi.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#dual-omejitve
besedilo: »$$u + 2v \ge 5 \ \ \text{(pica)}, \qquad u + v \ge 3 \ \ \text{(pita)}, \qquad u, v \ge 0.$$« -/
theorem dual_omejitve (u v : ℝ) : (u, v) ∈ Du ↔ u + 2 * v ≥ 5 ∧ u + v ≥ 3 ∧ 0 ≤ u ∧ 0 ≤ v := mDu

/-- Šibka dualnost.
pomozno -/
theorem sib {m n : ℕ} {A : Matrix (Fin m) (Fin n) ℝ} {b : Fin m → ℝ} {c x : Fin n → ℝ} {y : Fin m → ℝ} (h1 : A *ᵥ x ≤ b) (h2 : 0 ≤ x) (h3 : c ≤ Aᵀ *ᵥ y) (h4 : 0 ≤ y) :
    c ⬝ᵥ x ≤ (Aᵀ *ᵥ y) ⬝ᵥ x ∧ (Aᵀ *ᵥ y) ⬝ᵥ x = y ⬝ᵥ (A *ᵥ x) ∧ y ⬝ᵥ (A *ᵥ x) ≤ y ⬝ᵥ b := by
  refine ⟨Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (h3 i) (h2 i), ?_, Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (h1 i) (h4 i)⟩
  rw [mulVec_transpose, dotProduct_mulVec]

/-- pomozno -/
theorem sibz {m n : ℕ} {A : Matrix (Fin m) (Fin n) ℝ} {b : Fin m → ℝ} {c x : Fin n → ℝ} {y : Fin m → ℝ} (h1 : A *ᵥ x ≤ b) (h2 : 0 ≤ x) (h3 : c ≤ Aᵀ *ᵥ y) (h4 : 0 ≤ y) : c ⬝ᵥ x ≤ b ⬝ᵥ y := by
  obtain ⟨a, e, d⟩ := sib h1 h2 h3 h4
  rw [dotProduct_comm b y]; exact a.trans (e.le.trans d)

/-- Senčni ceni stojnice: ena enota vira več poveča največji dobiček za 1 € oziroma 2 €; dual ima isto optimalno vrednost.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#sencni-ceni
besedilo: »Optimalna $u$ in $v$ sta **senčni ceni**: za koliko zraste največji dobiček, če dobiš enoto surovine več« -/
theorem sencni_ceni : Min (fun q => 6 * q.1 + 10 * q.2) Du (1, 2) ∧ (6 * 1 + 10 * 2 : ℝ) = 26 ∧
    ∀ m p : ℝ, m ≤ p → p ≤ 2 * m → Max (fun q => 5 * q.1 + 3 * q.2) (S m p) (p - m, 2 * m - p) ∧ 5 * (p - m) + 3 * (2 * m - p) = 26 + 1 * (m - 6) + 2 * (p - 10) :=
  ⟨d26, by norm_num, fun m p h1 h2 => ⟨(opt h1 h2).1, by ring⟩⟩

example := sencni_ceni.2.2 7 10 (by norm_num) (by norm_num)

/-- pomozno -/
theorem pite {m : ℝ} (h : 10 ≤ m) : Max (fun q => 5 * q.1 + 3 * q.2) (S m 10) (0, 10) := by
  refine ⟨mS.mpr ⟨by linarith, by norm_num, le_rfl, by norm_num⟩, ?_⟩
  rintro ⟨x, y⟩ k
  obtain ⟨a, b, c, d⟩ := mS.mp k
  show 5 * x + 3 * y ≤ 5 * 0 + 3 * 10
  linarith

/-- Pri 100 kg moke dodatna moka ne prinese nič.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#premisli-moka
besedilo: »Pečica bi dopustila največ $5$ pic oziroma $10$ pit, moke pa bi porabil največ $10\,\mathrm{kg}$. Ostala bi neporabljena, zato dodatni kilogram ne prinese nič: $u = 0$« -/
theorem premisli_moka : (∀ x : ℝ, (x, 0) ∈ S 100 10 ↔ 0 ≤ x ∧ x ≤ 5) ∧ (∀ y : ℝ, (0, y) ∈ S 100 10 ↔ 0 ≤ y ∧ y ≤ 10) ∧ (∀ x y : ℝ, (x, y) ∈ S 100 10 → x + y ≤ 10) ∧
    ∀ m : ℝ, 10 ≤ m → Max (fun q => 5 * q.1 + 3 * q.2) (S m 10) (0, 10) := by
  refine ⟨fun x => ?_, fun y => ?_, fun x y h => ?_, fun m => pite⟩
  · rw [mS]
    constructor
    · rintro ⟨a, b, c, d⟩; constructor <;> linarith
    · rintro ⟨a, b⟩; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rw [mS]
    constructor
    · rintro ⟨a, b, c, d⟩; constructor <;> linarith
    · rintro ⟨a, b⟩; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · obtain ⟨a, b, c, d⟩ := mS.mp h; linarith

example := premisli_moka.2.2.2 100 (by norm_num)

/-! ## Primer 1 -/

/-- pomozno -/
theorem mal : Min (fun q => 0.5 * q.1 + q.2) Ma (3, 2) := by
  refine ⟨mMa.mpr (by norm_num), ?_⟩
  rintro ⟨x, y⟩ h
  obtain ⟨a, b, c, d⟩ := mMa.mp h
  show (0.5 * 3 + 2 : ℝ) ≤ 0.5 * x + y
  linarith

/-- Formula primera 1.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#formula-1
besedilo: »$c = 0{,}5x + y \to \min$ pri $4x + 12y \ge 36$, $200x + 100y \ge 800$, $x, y \ge 0$; optimum v oglišču« -/
theorem formula_1 : (∀ x y : ℝ, (x, y) ∈ Ma ↔ 4 * x + 12 * y ≥ 36 ∧ 200 * x + 100 * y ≥ 800 ∧ 0 ≤ x ∧ 0 ≤ y) ∧ Min (fun q => 0.5 * q.1 + q.2) Ma (3, 2) ∧
    4 * 3 + 12 * 2 = (36 : ℝ) ∧ 200 * 3 + 100 * 2 = (800 : ℝ) := ⟨fun _ _ => mMa, mal, by norm_num, by norm_num⟩

/-- Primer 1, poenostavitev.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-1-1
besedilo: »Omejitvi poenostavimo (delimo s $4$ in $100$): $x + 3y \ge 9$ in $2x + y \ge 8$.« -/
theorem primer_1_1 (x y : ℝ) : (4 * x + 12 * y ≥ 36 ↔ x + 3 * y ≥ 9) ∧ (200 * x + 100 * y ≥ 800 ↔ 2 * x + y ≥ 8) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Primer 1, minimum obstaja.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-1-2
besedilo: »Območje je neomejeno, a cena je pri $x, y \ge 0$ navzdol omejena z $0$, zato minimum obstaja« -/
theorem primer_1_2 : (∀ K : ℝ, ∃ q ∈ Ma, K < q.1) ∧ (∀ q ∈ Ma, 0 ≤ 0.5 * q.1 + q.2) ∧ ∃ p, Min (fun q => 0.5 * q.1 + q.2) Ma p := by
  refine ⟨fun K => ⟨(|K| + 9, 0), mMa.mpr ⟨?_, ?_, ?_, le_rfl⟩, ?_⟩, ?_, _, mal⟩
  · linarith [abs_nonneg K]
  · linarith [abs_nonneg K]
  · linarith [abs_nonneg K]
  · show K < |K| + 9
    linarith [le_abs_self K]
  · rintro ⟨x, y⟩ h
    obtain ⟨a, b, c, d⟩ := mMa.mp h
    show 0 ≤ 0.5 * x + y
    linarith

example := primer_1_2.2.1 (3, 2) mal.1

/-- Primer 1, presečišče.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-1-4
besedilo: »Presečišče: iz $x = 9 - 3y$ sledi $18 - 6y + y = 8$, torej $y = 2$ in $x = 3$.« -/
theorem primer_1_4 (x y : ℝ) : (x = 9 - 3 * y → 2 * x + y = 18 - 6 * y + y) ∧ (x + 3 * y = 9 ∧ 2 * x + y = 8 ↔ y = 2 ∧ x = 3) := by
  refine ⟨fun h => by rw [h]; ring, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩

example := (primer_1_4 9 0).1 (by norm_num)

/-- Primer 1, cene v ogliščih.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-1-5
besedilo: »Cene v ogliščih: $(0, 8)$ da $8$ €, $(9, 0)$ da $0{,}5 \cdot 9 = 4{,}5$ €, $(3, 2)$ da $0{,}5 \cdot 3 + 2 = 3{,}5$ €.« -/
theorem primer_1_5 : (0.5 * 0 + 8 : ℝ) = 8 ∧ (0.5 * 9 + 0 : ℝ) = 4.5 ∧ (0.5 * 3 + 2 : ℝ) = 3.5 := by norm_num

/-- Primer 1, kontrola.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-1-6
besedilo: »Kontrola: $4 \cdot 3 + 12 \cdot 2 = 36$ in $200 \cdot 3 + 100 \cdot 2 = 800$, obe potrebi točno pokriti.« -/
theorem primer_1_6 : (4 * 3 + 12 * 2 : ℝ) = 36 ∧ (200 * 3 + 100 * 2 : ℝ) = 800 := by norm_num

/-- Primer 1, odgovor.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-1-7
besedilo: »Odgovor: kupiš $3$ porcije kosmičev in $2$ jogurta za $3{,}50$ €.« -/
theorem primer_1_7 : Min (fun q => 0.5 * q.1 + q.2) Ma (3, 2) ∧ (0.5 * 3 + 2 : ℝ) = 3.5 := ⟨mal, by norm_num⟩

/-! ## Primera 2 in 3 -/

/-- Primer 2, prvi količnik.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-1
besedilo: »Vstopi $x$ (koeficient $5$). Meji: $s_1 \ge 0$ da $x \le 6$, $s_2 \ge 0$ da $x \le 5$. Manjša je $5$, zato izstopi $s_2$.« -/
theorem primer_2_1 (x : ℝ) : (0 ≤ 6 - x - 0 ↔ x ≤ 6) ∧ (0 ≤ 10 - 2 * x - 0 ↔ x ≤ 5) ∧ min (6 : ℝ) 5 = 5 ∧ (10 - 2 * 5 - 0 : ℝ) = 0 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2, izrazimo x.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-2
besedilo: »Iz enačbe za $s_2$: $x = 5 - \tfrac12 y - \tfrac12 s_2$.« -/
theorem primer_2_2 (x y t : ℝ) : t = 10 - 2 * x - y ↔ x = 5 - 1 / 2 * y - 1 / 2 * t := by constructor <;> intro h <;> linarith

/-- Primer 2, drugi slovar.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-3
besedilo: »Vstavimo: $s_1 = 1 - \tfrac12 y + \tfrac12 s_2$ in $z = 25 + \tfrac12 y - \tfrac52 s_2$. Smo v oglišču $(5, 0)$ z $z = 25$.« -/
theorem primer_2_3 (y t : ℝ) : 6 - (5 - 1 / 2 * y - 1 / 2 * t) - y = 1 - 1 / 2 * y + 1 / 2 * t ∧ 5 * (5 - 1 / 2 * y - 1 / 2 * t) + 3 * y = 25 + 1 / 2 * y - 5 / 2 * t ∧
    (5 - 1 / 2 * 0 - 1 / 2 * 0 : ℝ) = 5 ∧ (25 + 1 / 2 * 0 - 5 / 2 * 0 : ℝ) = 25 := by refine ⟨by ring, by ring, by norm_num, by norm_num⟩

/-- Primer 2, drugi količnik.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-4
besedilo: »Koeficient pri $y$ je še pozitiven, zato vstopi $y$. Meji: $s_1$ da $y \le 2$, $x$ da $y \le 10$. Izstopi $s_1$.« -/
theorem primer_2_4 (y : ℝ) : (0 : ℝ) < 1 / 2 ∧ (0 ≤ 1 - 1 / 2 * y + 1 / 2 * 0 ↔ y ≤ 2) ∧ (0 ≤ 5 - 1 / 2 * y - 1 / 2 * 0 ↔ y ≤ 10) ∧ (1 - 1 / 2 * 2 + 1 / 2 * 0 : ℝ) = 0 := by
  refine ⟨by norm_num, ?_, ?_, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2, izrazimo y in x.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-5
besedilo: »Iz $s_1$: $y = 2 - 2s_1 + s_2$; nato $x = 4 + s_1 - s_2$.« -/
theorem primer_2_5 (y s t : ℝ) : (s = 1 - 1 / 2 * y + 1 / 2 * t ↔ y = 2 - 2 * s + t) ∧ 5 - 1 / 2 * (2 - 2 * s + t) - 1 / 2 * t = 4 + s - t := by
  refine ⟨?_, by ring⟩
  constructor <;> intro h <;> linarith

/-- Primer 2, vrstica z.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-6
besedilo: »Vrstica $z$: $z = 25 + \tfrac12(2 - 2s_1 + s_2) - \tfrac52 s_2 = 26 - s_1 - 2s_2$.« -/
theorem primer_2_6 (s t : ℝ) : 25 + 1 / 2 * (2 - 2 * s + t) - 5 / 2 * t = 26 - s - 2 * t := by ring

/-- Primer 2, optimum.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-7
besedilo: »Oba koeficienta sta negativna: optimum. Nebazni $s_1 = s_2 = 0$ dasta $x = 4$, $y = 2$.« -/
theorem primer_2_7 : (∀ s t : ℝ, 0 ≤ s → 0 ≤ t → 26 - s - 2 * t ≤ 26 - 0 - 2 * 0) ∧ (4 + 0 - 0 : ℝ) = 4 ∧ (2 - 2 * 0 + 0 : ℝ) = 2 := by
  refine ⟨fun s t h1 h2 => by linarith, by norm_num, by norm_num⟩

example := primer_2_7.1 0 0 le_rfl le_rfl

/-- Primer 2, odgovor.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-2-8
besedilo: »spečeš $4$ pladnje pice in $2$ pladnja pite za $26$ € dobička« -/
theorem primer_2_8 : Max (fun q => 5 * q.1 + 3 * q.2) (S 6 10) (4, 2) ∧ (5 * 4 + 3 * 2 : ℝ) = 26 := ⟨o26, by norm_num⟩

/-- Primer 3, dualni enačbi.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-3-2
besedilo: »Odštejemo: $v = 2$, nato $u = 1$« -/
theorem primer_3_2 (u v : ℝ) : u + 2 * v = 5 ∧ u + v = 3 ↔ v = 2 ∧ u = 1 := ⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩

/-- Primer 3, krepka dualnost v tem primeru.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-3-3
besedilo: »Kontrola krepke dualnosti: $6 \cdot 1 + 10 \cdot 2 = 26$, enako kot $z$.« -/
theorem primer_3_3 : (6 * 1 + 10 * 2 : ℝ) = 26 ∧ (5 * 4 + 3 * 2 : ℝ) = 26 ∧ Min (fun q => 6 * q.1 + 10 * q.2) Du (1, 2) ∧ Max (fun q => 5 * q.1 + 3 * q.2) (S 6 10) (4, 2) :=
  ⟨by norm_num, by norm_num, d26, o26⟩

/-- Primer 3, kilogram moke.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-3-4
besedilo: »Moka: dodatni kilogram prinese $1$ €, stane $1{,}50$ €. Ne splača se.« -/
theorem primer_3_4 : Max (fun q => 5 * q.1 + 3 * q.2) (S 7 10) (3, 4) ∧ (5 * 3 + 3 * 4 : ℝ) = 26 + 1 ∧ (1 : ℝ) < 1.5 := by
  have := (opt (m := 7) (p := 10) (by norm_num) (by norm_num)).1
  norm_num at this
  exact ⟨this, by norm_num, by norm_num⟩

/-- Primer 3, ura pečice.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#primer-3-5
besedilo: »Ura prinese $v = 2$ € in stane $1{,}50$ €, torej se splača, čisti dobiček je $0{,}50$ €. Kontrola: pri $2x + y \le 11$ in $x + y \le 6$ je novo oglišče $(5, 1)$ in $z = 25 + 3 = 28 = 26 + 2$.« -/
theorem primer_3_5 : (1.5 : ℝ) < 2 ∧ (2 - 1.5 : ℝ) = 0.5 ∧ Max (fun q => 5 * q.1 + 3 * q.2) (S 6 11) (5, 1) ∧ (5 * 5 + 3 * 1 : ℝ) = 25 + 3 ∧ (25 + 3 : ℝ) = 28 ∧ (28 : ℝ) = 26 + 2 := by
  have := (opt (m := 6) (p := 11) (by norm_num) (by norm_num)).1
  norm_num at this
  exact ⟨by norm_num, by norm_num, this, by norm_num, by norm_num, by norm_num⟩

/-- Napačen izstop.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#napaka-izstop
besedilo: »Kdor pri vstopu $x$ izbere večji količnik ($x = 6$), dobi $s_2 = 10 - 12 = -2$, torej neizvedljiv načrt« -/
theorem napaka_izstop : (10 - 2 * 6 - 0 : ℝ) = 10 - 12 ∧ (10 - 12 : ℝ) = -2 ∧ ((6 : ℝ), (0 : ℝ)) ∉ S 6 10 := ⟨by norm_num, by norm_num, fun h => by have := (mS.mp h).2.1; norm_num at this⟩

/-- Senčna cena ne velja neomejeno.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#napaka-neomejeno
besedilo: »Dodatnih $100\,\mathrm{kg}$ moke ne prinese $100$ €. Senčna cena $1$ € velja le, dokler se ne zamenja aktivna omejitev; tu do $10\,\mathrm{kg}$ moke, ko pite zasedejo vso pečico« -/
theorem napaka_neomejeno : (∀ m : ℝ, 5 ≤ m → m ≤ 10 → Max (fun q => 5 * q.1 + 3 * q.2) (S m 10) (10 - m, 2 * m - 10) ∧ 5 * (10 - m) + 3 * (2 * m - 10) = 26 + 1 * (m - 6)) ∧
    (∀ m : ℝ, 10 ≤ m → Max (fun q => 5 * q.1 + 3 * q.2) (S m 10) (0, 10)) ∧ (5 * 0 + 3 * 10 : ℝ) - 26 ≠ 100 ∧ (2 * 0 + 10 : ℝ) = 10 :=
  ⟨fun m h1 h2 => ⟨(opt h2 (by linarith)).1, by ring⟩, fun m => pite, by norm_num, by norm_num⟩

example := napaka_neomejeno.1 6 (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Linearna funkcija x ↦ c · x kot zvezna linearna preslikava. -/
noncomputable def lin {n : ℕ} (c : Fin n → ℝ) : (Fin n → ℝ) →L[ℝ] ℝ := ∑ i, c i • (ContinuousLinearMap.proj i : (Fin n → ℝ) →L[ℝ] ℝ)

/-- pomozno -/
theorem lin_e {n : ℕ} (c x : Fin n → ℝ) : lin c x = c ⬝ᵥ x := by simp [lin, dotProduct]

/-- Če ima linearni program max c · x, Ax ≤ b, x ≥ 0 optimum, je med optimalnimi točkami tudi oglišče (ekstremna točka) dopustnega območja.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#povzetek-oglisce
besedilo: »Če optimum obstaja, je dosežen v oglišču« -/
theorem povzetek_oglisce {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ) (h : ∃ p, Max (fun x => c ⬝ᵥ x) {x | A *ᵥ x ≤ b ∧ 0 ≤ x} p) :
    ∃ v ∈ Set.extremePoints ℝ {x | A *ᵥ x ≤ b ∧ 0 ≤ x}, Max (fun x => c ⬝ᵥ x) {x | A *ᵥ x ≤ b ∧ 0 ≤ x} v := by
  obtain ⟨p, hp, hm⟩ := h
  set P : Set (Fin n → ℝ) := {x | A *ᵥ x ≤ b ∧ 0 ≤ x} with hP
  have cP : IsClosed P := (isClosed_le (Continuous.matrix_mulVec continuous_const continuous_id) continuous_const).inter (isClosed_le continuous_const continuous_id)
  set F : Set (Fin n → ℝ) := (lin c).toExposed P with hF
  have eF : IsExposed ℝ P F := ContinuousLinearMap.toExposed.isExposed
  have pF : p ∈ F := ⟨hp, fun y hy => by rw [lin_e, lin_e]; exact hm y hy⟩
  have cF : IsClosed F := eF.isClosed cP
  set K : Set (Fin n → ℝ) := (lin (-1)).toExposed F with hK
  have eK : IsExposed ℝ F K := ContinuousLinearMap.toExposed.isExposed
  have s : ∀ x : Fin n → ℝ, lin (-1) x = -∑ i, x i := fun x => by simp [lin_e, dotProduct]
  have omej : ∀ x : Fin n → ℝ, x ∈ F → ∑ i, x i ≤ ∑ i, p i → x ∈ Set.Icc (0 : Fin n → ℝ) fun _ => ∑ i, p i := fun x hx h =>
    ⟨hx.1.2, fun i => (Finset.single_le_sum (fun j _ => hx.1.2 j) (Finset.mem_univ i)).trans h⟩
  have kG : IsCompact (F ∩ {x | ∑ i, x i ≤ ∑ i, p i}) :=
    isCompact_Icc.of_isClosed_subset (cF.inter (isClosed_le (by fun_prop) continuous_const)) fun x hx => omej x hx.1 hx.2
  obtain ⟨q, hq, hqm⟩ := kG.exists_isMinOn ⟨p, pF, by simp⟩ (by fun_prop : Continuous fun x : Fin n → ℝ => ∑ i, x i).continuousOn
  have qK : q ∈ K := ⟨hq.1, fun y hy => by
    rw [s, s, neg_le_neg_iff]
    by_cases k : ∑ i, y i ≤ ∑ i, p i
    · exact hqm ⟨hy, k⟩
    · exact hq.2.trans (not_le.1 k).le⟩
  have kK : IsCompact K := kG.of_isClosed_subset (eK.isClosed cF) fun x hx => ⟨hx.1, by
    have := hx.2 p pF
    rw [s, s, neg_le_neg_iff] at this; exact this⟩
  obtain ⟨v, hv⟩ := kK.extremePoints_nonempty ⟨q, qK⟩
  have vP := (eF.isExtreme.trans eK.isExtreme).extremePoints_subset_extremePoints hv
  exact ⟨v, vP, vP.1, fun y hy => by have := hv.1.1.2 y hy; rwa [lin_e, lin_e] at this⟩

example := povzetek_oglisce (!![1, 1; 2, 1]) (![6, 10]) (![5, 3]) ⟨![4, 2], ⟨by intro i; fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two],
  by intro i; fin_cases i <;> norm_num⟩, fun x h => by
    have a := h.1 0
    have b := h.1 1
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] at a b ⊢
    linarith⟩

/-! ## Naloga 1 -/

/-- pomozno -/
theorem del {a b c : ℝ} (h1 : b ≤ a) (h2 : a ≤ 3 * b) (h3 : b ≤ c) : Max (fun q => 4 * q.1 + 5 * q.2.1 + 2 * q.2.2) (De a b c) ((a - b) / 2, 0, (3 * b - a) / 2) ∧
    4 * ((a - b) / 2) + 5 * 0 + 2 * ((3 * b - a) / 2) = a + b := by
  refine ⟨⟨mDe.mpr ⟨by linarith, by linarith, by linarith, by linarith, le_rfl, by linarith⟩, ?_⟩, by ring⟩
  rintro ⟨x, y, z⟩ h
  obtain ⟨p, q, r, u, v, w⟩ := mDe.mp h
  show 4 * x + 5 * y + 2 * z ≤ 4 * ((a - b) / 2) + 5 * 0 + 2 * ((3 * b - a) / 2)
  linarith

/-- Naloga 1, model: dopustne so natanko točke z nenegativnimi x in s; omejitve so matrične Ax ≤ b s stolpci porabe po izdelkih.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-1
besedilo: »Začetni slovar: $s_1 = 14 - 3x_1 - 3x_2 - x_3$, $s_2 = 8 - x_1 - 3x_2 - x_3$, $s_3 = 16 - x_1 - 4x_2 - x_3$.« -/
theorem naloga_1_1 (x₁ x₂ x₃ s₁ s₂ s₃ : ℝ) (h1 : s₁ = 14 - 3 * x₁ - 3 * x₂ - x₃) (h2 : s₂ = 8 - x₁ - 3 * x₂ - x₃) (h3 : s₃ = 16 - x₁ - 4 * x₂ - x₃) :
    ((x₁, x₂, x₃) ∈ De 14 8 16 ↔ 0 ≤ s₁ ∧ 0 ≤ s₂ ∧ 0 ≤ s₃ ∧ 0 ≤ x₁ ∧ 0 ≤ x₂ ∧ 0 ≤ x₃) ∧
    ((x₁, x₂, x₃) ∈ De 14 8 16 ↔ !![3, 3, 1; 1, 3, 1; 1, 4, 1] *ᵥ ![x₁, x₂, x₃] ≤ ![14, 8, 16] ∧ 0 ≤ ![x₁, x₂, x₃]) := by
  subst h1 h2 h3
  rw [mDe]
  constructor
  · constructor <;> rintro ⟨a, b, c, d, e, f⟩ <;> refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · simp [Pi.le_def, Fin.forall_fin_succ, add_assoc, and_assoc, mul_comm]

example := naloga_1_1 0 0 0 14 8 16 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1, prvi količnik in izražen x₂.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-2
besedilo: »Vstopi $x_2$ (koeficient $5$). Količniki: $\tfrac{14}{3}$ pri $s_1$, $\tfrac{8}{3}$ pri $s_2$, $\tfrac{16}{4} = 4$ pri $s_3$. Najmanjši je $\tfrac83$, izstopi $s_2$: $x_2 = \tfrac83 - \tfrac13 x_1 - \tfrac13 x_3 - \tfrac13 s_2$.« -/
theorem naloga_1_2 (x₁ x₂ x₃ s₂ : ℝ) : (16 / 4 : ℝ) = 4 ∧ (8 / 3 : ℝ) < 14 / 3 ∧ (8 / 3 : ℝ) < 4 ∧ (s₂ = 8 - x₁ - 3 * x₂ - x₃ ↔ x₂ = 8 / 3 - 1 / 3 * x₁ - 1 / 3 * x₃ - 1 / 3 * s₂) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- Naloga 1, drugi slovar.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-3
besedilo: »Vstavimo: $s_1 = 6 - 2x_1 + s_2$, $s_3 = \tfrac{16}{3} + \tfrac13 x_1 + \tfrac13 x_3 + \tfrac43 s_2$, $z = \tfrac{40}{3} + \tfrac73 x_1 + \tfrac13 x_3 - \tfrac53 s_2$.« -/
theorem naloga_1_3 (x₁ x₂ x₃ s₂ : ℝ) (h : x₂ = 8 / 3 - 1 / 3 * x₁ - 1 / 3 * x₃ - 1 / 3 * s₂) : 14 - 3 * x₁ - 3 * x₂ - x₃ = 6 - 2 * x₁ + s₂ ∧
    16 - x₁ - 4 * x₂ - x₃ = 16 / 3 + 1 / 3 * x₁ + 1 / 3 * x₃ + 4 / 3 * s₂ ∧ 4 * x₁ + 5 * x₂ + 2 * x₃ = 40 / 3 + 7 / 3 * x₁ + 1 / 3 * x₃ - 5 / 3 * s₂ := by
  subst h; refine ⟨by ring, by ring, by ring⟩

example := naloga_1_3 0 (8 / 3) 0 0 (by norm_num)

/-- Naloga 1, drugi količnik in izražen x₁.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-4
besedilo: »Vstopi $x_1$ (koeficient $\tfrac73$). Zmanjšuje le $s_1$ in $x_2$: količnika sta $\tfrac62 = 3$ in $\tfrac{8/3}{1/3} = 8$. Izstopi $s_1$: $x_1 = 3 - \tfrac12 s_1 + \tfrac12 s_2$.« -/
theorem naloga_1_4 (x₁ s₁ s₂ : ℝ) : (6 / 2 : ℝ) = 3 ∧ (8 / 3 / (1 / 3) : ℝ) = 8 ∧ (3 : ℝ) < 8 ∧ (s₁ = 6 - 2 * x₁ + s₂ ↔ x₁ = 3 - 1 / 2 * s₁ + 1 / 2 * s₂) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- Naloga 1, tretji slovar.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-5
besedilo: »Vstavimo: $x_2 = \tfrac53 - \tfrac13 x_3 + \tfrac16 s_1 - \tfrac12 s_2$, $s_3 = \tfrac{19}{3} + \tfrac13 x_3 - \tfrac16 s_1 + \tfrac32 s_2$, $z = \tfrac{61}{3} + \tfrac13 x_3 - \tfrac76 s_1 - \tfrac12 s_2$.« -/
theorem naloga_1_5 (x₁ x₃ s₁ s₂ : ℝ) (h : x₁ = 3 - 1 / 2 * s₁ + 1 / 2 * s₂) : 8 / 3 - 1 / 3 * x₁ - 1 / 3 * x₃ - 1 / 3 * s₂ = 5 / 3 - 1 / 3 * x₃ + 1 / 6 * s₁ - 1 / 2 * s₂ ∧
    16 / 3 + 1 / 3 * x₁ + 1 / 3 * x₃ + 4 / 3 * s₂ = 19 / 3 + 1 / 3 * x₃ - 1 / 6 * s₁ + 3 / 2 * s₂ ∧
    40 / 3 + 7 / 3 * x₁ + 1 / 3 * x₃ - 5 / 3 * s₂ = 61 / 3 + 1 / 3 * x₃ - 7 / 6 * s₁ - 1 / 2 * s₂ := by
  subst h; refine ⟨by ring, by ring, by ring⟩

example := naloga_1_5 3 0 0 0 (by norm_num)

/-- Naloga 1, tretji količnik in izražen x₃.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-6
besedilo: »Koeficient pri $x_3$ je še pozitiven, zato vstopi $x_3$. Zmanjšuje le $x_2$, količnik je $\tfrac{5/3}{1/3} = 5$. Izstopi $x_2$: $x_3 = 5 - 3x_2 + \tfrac12 s_1 - \tfrac32 s_2$.« -/
theorem naloga_1_6 (x₂ x₃ s₁ s₂ : ℝ) : (0 : ℝ) < 1 / 3 ∧ (5 / 3 / (1 / 3) : ℝ) = 5 ∧ (x₂ = 5 / 3 - 1 / 3 * x₃ + 1 / 6 * s₁ - 1 / 2 * s₂ ↔ x₃ = 5 - 3 * x₂ + 1 / 2 * s₁ - 3 / 2 * s₂) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- Naloga 1, končni slovar.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-7
besedilo: »Končni slovar: $x_1 = 3 - \tfrac12 s_1 + \tfrac12 s_2$, $x_3 = 5 - 3x_2 + \tfrac12 s_1 - \tfrac32 s_2$, $s_3 = 8 - x_2 + s_2$, $z = 22 - x_2 - s_1 - s_2$. Vsi koeficienti v vrstici $z$ so negativni: optimum.« -/
theorem naloga_1_7 (x₁ x₂ x₃ s₁ s₂ s₃ : ℝ) (h1 : s₁ = 14 - 3 * x₁ - 3 * x₂ - x₃) (h2 : s₂ = 8 - x₁ - 3 * x₂ - x₃) (h3 : s₃ = 16 - x₁ - 4 * x₂ - x₃) :
    x₁ = 3 - 1 / 2 * s₁ + 1 / 2 * s₂ ∧ x₃ = 5 - 3 * x₂ + 1 / 2 * s₁ - 3 / 2 * s₂ ∧ s₃ = 8 - x₂ + s₂ ∧ 4 * x₁ + 5 * x₂ + 2 * x₃ = 22 - x₂ - s₁ - s₂ ∧
    (0 ≤ x₂ → 0 ≤ s₁ → 0 ≤ s₂ → 4 * x₁ + 5 * x₂ + 2 * x₃ ≤ 22) := by
  subst h1 h2 h3; refine ⟨by ring, by ring, by ring, by ring, fun a b c => by linarith⟩

example := (naloga_1_7 3 0 5 0 0 8 (by norm_num) (by norm_num) (by norm_num)).2.2.2.2 le_rfl le_rfl le_rfl

/-- pomozno -/
theorem d14 : Max (fun q => 4 * q.1 + 5 * q.2.1 + 2 * q.2.2) (De 14 8 16) (3, 0, 5) := by
  have := (del (a := 14) (b := 8) (c := 16) (by norm_num) (by norm_num) (by norm_num)).1
  norm_num at this; exact this

/-- Naloga 1, odgovor (a).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-8
besedilo: »$x_1 = 3$, $x_2 = 0$, $x_3 = 5$, $z = 22$, torej $2200$ € na teden. Kontrola: stružnica $3 \cdot 3 + 5 = 14$, rezkalni stroj $3 + 5 = 8$, brusilni stroj $3 + 5 = 8 \le 16$ (ostane $s_3 = 8$ ur)« -/
theorem naloga_1_8 : Max (fun q => 4 * q.1 + 5 * q.2.1 + 2 * q.2.2) (De 14 8 16) (3, 0, 5) ∧ (4 * 3 + 5 * 0 + 2 * 5 : ℝ) = 22 ∧ (22 * 100 : ℝ) = 2200 ∧ (3 * 3 + 5 : ℝ) = 14 ∧ (3 + 5 : ℝ) = 8 ∧
    (8 : ℝ) ≤ 16 ∧ (16 - 8 : ℝ) = 8 := ⟨d14, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- pomozno -/
theorem dd : Min (fun q => 14 * q.1 + 8 * q.2.1 + 16 * q.2.2) Dd (1, 1, 0) := by
  refine ⟨mDd.mpr (by norm_num), ?_⟩
  rintro ⟨x, y, z⟩ h
  obtain ⟨p, q, r, u, v, w⟩ := mDd.mp h
  show (14 * 1 + 8 * 1 + 16 * 0 : ℝ) ≤ 14 * x + 8 * y + 16 * z
  linarith

/-- Naloga 1, dual: b · y in Aᵀy ≥ c, y ≥ 0 za matriko A, desne strani b in dobičke c iz modela.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-9
besedilo: »Dual: $w = 14y_1 + 8y_2 + 16y_3 \to \min$ pri $3y_1 + y_2 + y_3 \ge 4$, $3y_1 + 3y_2 + 4y_3 \ge 5$, $y_1 + y_2 + y_3 \ge 2$, $y_1, y_2, y_3 \ge 0$.« -/
theorem naloga_1_9 (y₁ y₂ y₃ : ℝ) : ![14, 8, 16] ⬝ᵥ ![y₁, y₂, y₃] = 14 * y₁ + 8 * y₂ + 16 * y₃ ∧
    (![4, 5, 2] ≤ !![3, 3, 1; 1, 3, 1; 1, 4, 1]ᵀ *ᵥ ![y₁, y₂, y₃] ∧ 0 ≤ ![y₁, y₂, y₃] ↔
      3 * y₁ + y₂ + y₃ ≥ 4 ∧ 3 * y₁ + 3 * y₂ + 4 * y₃ ≥ 5 ∧ y₁ + y₂ + y₃ ≥ 2 ∧ 0 ≤ y₁ ∧ 0 ≤ y₂ ∧ 0 ≤ y₃) ∧
    ((y₁, y₂, y₃) ∈ Dd ↔ 3 * y₁ + y₂ + y₃ ≥ 4 ∧ 3 * y₁ + 3 * y₂ + 4 * y₃ ≥ 5 ∧ y₁ + y₂ + y₃ ≥ 2 ∧ 0 ≤ y₁ ∧ 0 ≤ y₂ ∧ 0 ≤ y₃) := by
  refine ⟨?_, ?_, mDd⟩
  · simp [dotProduct, Fin.sum_univ_succ]; ring
  · simp [Pi.le_def, Fin.forall_fin_succ, add_assoc, and_assoc, mul_comm]

/-- Naloga 1, dualne omejitve pri senčnih cenah.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-10
besedilo: »Dualne omejitve: $3 + 1 + 0 = 4$, $3 + 3 + 0 = 6 \ge 5$, $1 + 1 + 0 = 2$« -/
theorem naloga_1_10 : (3 * 1 + 1 + 0 : ℝ) = 3 + 1 + 0 ∧ (3 + 1 + 0 : ℝ) = 4 ∧ (3 + 3 + 0 : ℝ) = 6 ∧ (6 : ℝ) ≥ 5 ∧ (1 + 1 + 0 : ℝ) = 2 ∧ ((1 : ℝ), (1 : ℝ), (0 : ℝ)) ∈ Dd :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, dd.1⟩

/-- Naloga 1, odgovor (b).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-11
besedilo: »Odgovor (b): $w = 14 \cdot 1 + 8 \cdot 1 + 16 \cdot 0 = 22 = z$, krepka dualnost velja. Tudi komplementarnost se izide: enakost je pri prirobnicah in pušah ($x_1, x_3 > 0$), pri gredeh je presežek $1$ in $x_2 = 0$.« -/
theorem naloga_1_11 : (14 * 1 + 8 * 1 + 16 * 0 : ℝ) = 22 ∧ Min (fun q => 14 * q.1 + 8 * q.2.1 + 16 * q.2.2) Dd (1, 1, 0) ∧ Max (fun q => 4 * q.1 + 5 * q.2.1 + 2 * q.2.2) (De 14 8 16) (3, 0, 5) ∧
    (3 * 1 + 1 + 0 : ℝ) = 4 ∧ (1 + 1 + 0 : ℝ) = 2 ∧ (0 : ℝ) < 3 ∧ (0 : ℝ) < 5 ∧ (3 * 1 + 3 * 1 + 4 * 0 - 5 : ℝ) = 1 := by
  refine ⟨by norm_num, dd, d14, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Naloga 1, ura stružnice.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-12
besedilo: »Ura stružnice prinese $y_1 = 1$, torej $100$ €, in stane $80$ €: splača se, čisti dobiček je $20$ €. Kontrola s $15$ urami: v slovarju postavimo $s_1 = -1$ in dobimo $x_1 = 3{,}5$, $x_3 = 4{,}5$, $z = 4 \cdot 3{,}5 + 2 \cdot 4{,}5 = 23$.« -/
theorem naloga_1_12 : (100 - 80 : ℝ) = 20 ∧ (3 - 1 / 2 * -1 + 1 / 2 * 0 : ℝ) = 3.5 ∧ (5 - 3 * 0 + 1 / 2 * -1 - 3 / 2 * 0 : ℝ) = 4.5 ∧ (4 * 3.5 + 2 * 4.5 : ℝ) = 23 ∧ (23 - 22 : ℝ) * 100 = 100 ∧
    Max (fun q => 4 * q.1 + 5 * q.2.1 + 2 * q.2.2) (De 15 8 16) (3.5, 0, 4.5) := by
  have := (del (a := 15) (b := 8) (c := 16) (by norm_num) (by norm_num) (by norm_num)).1
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  norm_num at this ⊢; exact this

/-- Naloga 1, ura brusilnega stroja ne prinese nič.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-13
besedilo: »Ura brusilnega stroja prinese $y_3 = 0$ €, saj $8$ ur že zdaj ostaja neporabljenih. Ne splača se pri nobeni ceni.« -/
theorem naloga_1_13 : (16 - (3 + 4 * 0 + 5) : ℝ) = 8 ∧ ∀ c : ℝ, 8 ≤ c → Max (fun q => 4 * q.1 + 5 * q.2.1 + 2 * q.2.2) (De 14 8 c) (3, 0, 5) := by
  refine ⟨by norm_num, fun c h => ?_⟩
  have := (del (a := 14) (b := 8) (c := c) (by norm_num) (by norm_num) h).1
  norm_num at this; exact this

example := naloga_1_13.2 17 (by norm_num)

/-- Naloga 1, odgovor (c): načrt brez gredi ostane optimalen natanko do dobička 6 (stotih evrov).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-1-14
besedilo: »Serija gredi porabi vire, vredne $3y_1 + 3y_2 + 4y_3 = 6$, torej $600$ €. Pri manjšem dobičku gredi ostanejo zunaj načrta; pri natanko $600$ € je koeficient pri $x_2$ v vrstici $z$ enak $0$ in se optimum z gredmi ne spremeni, šele nad $600$ € ga gredi povečajo.« -/
theorem naloga_1_14 : (3 * 1 + 3 * 1 + 4 * 0 : ℝ) = 6 ∧ (6 * 100 : ℝ) = 600 ∧ (∀ g : ℝ, Max (fun q => 4 * q.1 + g * q.2.1 + 2 * q.2.2) (De 14 8 16) (3, 0, 5) ↔ g ≤ 6) ∧
    (∀ g < 6, ∀ q, Max (fun q => 4 * q.1 + g * q.2.1 + 2 * q.2.2) (De 14 8 16) q → q.2.1 = 0) ∧
    ∀ g x₁ x₂ x₃ : ℝ, 4 * x₁ + g * x₂ + 2 * x₃ = 22 + (g - 6) * x₂ - (14 - 3 * x₁ - 3 * x₂ - x₃) - (8 - x₁ - 3 * x₂ - x₃) := by
  refine ⟨by norm_num, by norm_num, fun g => ⟨fun h => ?_, fun h => ⟨d14.1, ?_⟩⟩, ?_, fun g x₁ x₂ x₃ => by ring⟩
  · have := h.2 (3, 1, 2) (mDe.mpr (by norm_num))
    norm_num at this; linarith
  · rintro ⟨x, y, z⟩ k
    obtain ⟨p, q, r, u, v, w⟩ := mDe.mp k
    show 4 * x + g * y + 2 * z ≤ 4 * 3 + g * 0 + 2 * 5
    nlinarith [mul_nonneg (sub_nonneg.mpr h) v]
  · rintro g hg ⟨x, y, z⟩ ⟨k, k2⟩
    obtain ⟨p, q, r, u, v, w⟩ := mDe.mp k
    have := k2 (3, 0, 5) d14.1
    norm_num at this
    show y = 0
    refine le_antisymm ?_ v
    by_contra hy
    push Not at hy
    nlinarith [mul_pos (sub_pos.mpr hg) hy]

example := naloga_1_14.2.2.2.1 5 (by norm_num) (3, 0, 5) d14

/-! ## Naloga 2 -/

/-- Izrek o šibki dualnosti.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-2-1
besedilo: »Izrek: če je $x$ dopusten za primal ($Ax \le b$, $x \ge 0$) in $y$ dopusten za dual ($A^\top y \ge c$, $y \ge 0$), potem je $c^\top x \le b^\top y$.« -/
theorem naloga_2_1 (m n : ℕ) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c x : Fin n → ℝ) (y : Fin m → ℝ) (h1 : A *ᵥ x ≤ b) (h2 : 0 ≤ x) (h3 : c ≤ Aᵀ *ᵥ y) (h4 : 0 ≤ y) :
    c ⬝ᵥ x ≤ b ⬝ᵥ y := sibz h1 h2 h3 h4

/-- pomozno -/
theorem st1 : (!![1, 1; 2, 1] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ ![4, 2] ≤ ![6, 10] := by
  intro i; fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
/-- pomozno -/
theorem st2 : (![5, 3] : Fin 2 → ℝ) ≤ (!![1, 1; 2, 1] : Matrix (Fin 2) (Fin 2) ℝ)ᵀ *ᵥ ![1, 2] := by
  intro i; fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
/-- pomozno -/
theorem st3 : (0 : Fin 2 → ℝ) ≤ ![4, 2] ∧ (0 : Fin 2 → ℝ) ≤ ![1, 2] := by
  constructor <;> intro i <;> fin_cases i <;> norm_num

example := naloga_2_1 2 2 _ _ _ _ _ st1 st3.1 st2 st3.2

/-- Dokaz, prvi del.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-2-2
besedilo: »ker je $c \le A^\top y$ po komponentah in $x \ge 0$, je $c^\top x \le (A^\top y)^\top x = y^\top A x$« -/
theorem naloga_2_2 (m n : ℕ) (A : Matrix (Fin m) (Fin n) ℝ) (c x : Fin n → ℝ) (y : Fin m → ℝ) (h2 : 0 ≤ x) (h3 : c ≤ Aᵀ *ᵥ y) : c ⬝ᵥ x ≤ (Aᵀ *ᵥ y) ⬝ᵥ x ∧ (Aᵀ *ᵥ y) ⬝ᵥ x = y ⬝ᵥ (A *ᵥ x) :=
  ⟨Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (h3 i) (h2 i), by rw [mulVec_transpose, dotProduct_mulVec]⟩

example := naloga_2_2 2 2 _ _ _ _ st3.1 st2

/-- Dokaz, drugi del.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-2-3
besedilo: »Dokaz, drugi del: ker je $Ax \le b$ po komponentah in $y \ge 0$, je $y^\top A x \le y^\top b = b^\top y$. Skupaj $c^\top x \le b^\top y$.« -/
theorem naloga_2_3 (m n : ℕ) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c x : Fin n → ℝ) (y : Fin m → ℝ) (h1 : A *ᵥ x ≤ b) (h2 : 0 ≤ x) (h3 : c ≤ Aᵀ *ᵥ y) (h4 : 0 ≤ y) :
    y ⬝ᵥ (A *ᵥ x) ≤ y ⬝ᵥ b ∧ y ⬝ᵥ b = b ⬝ᵥ y ∧ c ⬝ᵥ x ≤ b ⬝ᵥ y := ⟨(sib h1 h2 h3 h4).2.2, dotProduct_comm _ _, sibz h1 h2 h3 h4⟩

example := naloga_2_3 2 2 _ _ _ _ _ st1 st3.1 st2 st3.2

/-- Posledica: enaki vrednosti sta potrdilo optimalnosti.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-2-4
besedilo: »Posledica: naj bo $x$ poljuben dopusten vektor primala. Po izreku je $c^\top x \le b^\top y^* = c^\top x^*$, zato nobena dopustna točka ni boljša od $x^*$. Enako je za vsak dopusten $y$: $b^\top y \ge c^\top x^* = b^\top y^*$, zato je $y^*$ optimalen za dual.« -/
theorem naloga_2_4 (m n : ℕ) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c x' : Fin n → ℝ) (y' : Fin m → ℝ) (h1 : A *ᵥ x' ≤ b) (h2 : 0 ≤ x') (h3 : c ≤ Aᵀ *ᵥ y') (h4 : 0 ≤ y')
    (h : c ⬝ᵥ x' = b ⬝ᵥ y') : (∀ x, A *ᵥ x ≤ b → 0 ≤ x → c ⬝ᵥ x ≤ c ⬝ᵥ x') ∧ ∀ y, c ≤ Aᵀ *ᵥ y → 0 ≤ y → b ⬝ᵥ y' ≤ b ⬝ᵥ y :=
  ⟨fun _ k1 k2 => h ▸ sibz k1 k2 h3 h4, fun _ k1 k2 => h ▸ sibz h1 h2 k1 k2⟩

example := (naloga_2_4 2 2 _ _ _ _ _ st1 st3.1 st2 st3.2 (by norm_num [dotProduct, Fin.sum_univ_two])).1 0
  (by intro i; fin_cases i <;> norm_num) le_rfl

/-- Stojnica, dopustna točka primala.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-2-5
besedilo: »Stojnica: $(4, 2)$ je dopustna, ker je $4 + 2 = 6 \le 6$ in $2 \cdot 4 + 2 = 10 \le 10$; $z = 5 \cdot 4 + 3 \cdot 2 = 26$.« -/
theorem naloga_2_5 : ((4 : ℝ), (2 : ℝ)) ∈ S 6 10 ∧ (4 + 2 : ℝ) = 6 ∧ (2 * 4 + 2 : ℝ) = 10 ∧ (5 * 4 + 3 * 2 : ℝ) = 26 := ⟨o26.1, by norm_num, by norm_num, by norm_num⟩

/-- Stojnica, dopustna točka duala.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-2-6
besedilo: »Dual je $w = 6u + 10v \to \min$ pri $u + 2v \ge 5$, $u + v \ge 3$, $u, v \ge 0$. Par $u = 1$, $v = 2$ je dopusten: $1 + 2 \cdot 2 = 5$ in $1 + 2 = 3$; $w = 6 \cdot 1 + 10 \cdot 2 = 26$.« -/
theorem naloga_2_6 : ((1 : ℝ), (2 : ℝ)) ∈ Du ∧ (1 + 2 * 2 : ℝ) = 5 ∧ (1 + 2 : ℝ) = 3 ∧ (6 * 1 + 10 * 2 : ℝ) = 26 := ⟨d26.1, by norm_num, by norm_num, by norm_num⟩

/-- Stojnica, odgovor.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-2-7
besedilo: »ker je $z = w = 26$ pri dopustnih točkah, je po posledici $(4, 2)$ optimum primala in $(1, 2)$ optimum duala« -/
theorem naloga_2_7 : (5 * 4 + 3 * 2 : ℝ) = 26 ∧ (6 * 1 + 10 * 2 : ℝ) = 26 ∧ Max (fun q => 5 * q.1 + 3 * q.2) (S 6 10) (4, 2) ∧ Min (fun q => 6 * q.1 + 10 * q.2) Du (1, 2) :=
  ⟨by norm_num, by norm_num, o26, d26⟩

/-! ## Naloga 3 -/

/-- pomozno -/
theorem liv {n k : ℝ} (h1 : n ≤ k) (h2 : 2 * k ≤ 3 * n) : Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li n k) ((3 * n - 2 * k) / 2, k - n, 0) ∧
    10 * ((3 * n - 2 * k) / 2) + 11 * (k - n) + 10 * 0 = 4 * n + 1 * k := by
  refine ⟨⟨mLi.mpr ⟨by linarith, by linarith, by linarith, by linarith, le_rfl⟩, ?_⟩, by ring⟩
  rintro ⟨x, y, z⟩ h
  obtain ⟨p, q, u, v, w⟩ := mLi.mp h
  show 10 * ((3 * n - 2 * k) / 2) + 11 * (k - n) + 10 * 0 ≤ 10 * x + 11 * y + 10 * z
  linarith

/-- pomozno -/
theorem l82 : Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li 16 18) (6, 2, 0) := by
  have := (liv (n := 16) (k := 18) (by norm_num) (by norm_num)).1
  norm_num at this; exact this

/-- pomozno -/
theorem ld : Max (fun q => 16 * q.1 + 18 * q.2) Ld (4, 1) := by
  refine ⟨mLd.mpr (by norm_num), ?_⟩
  rintro ⟨x, y⟩ h
  obtain ⟨p, q, r, u, v⟩ := mLd.mp h
  show 16 * x + 18 * y ≤ (16 * 4 + 18 * 1 : ℝ)
  linarith

/-- Naloga 3, primal: cena c · x in omejitve Bx ≥ d, x ≥ 0 (stolpci matrike so vreče A, B, C, vrstici mangan in silicij).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-1
besedilo: »Primal: $c = 10x_1 + 11x_2 + 10x_3 \to \min$ pri $2x_1 + 2x_2 + x_3 \ge 16$ (mangan), $2x_1 + 3x_2 + 3x_3 \ge 18$ (silicij), $x_1, x_2, x_3 \ge 0$.« -/
theorem naloga_3_1 (x₁ x₂ x₃ : ℝ) : ![10, 11, 10] ⬝ᵥ ![x₁, x₂, x₃] = 10 * x₁ + 11 * x₂ + 10 * x₃ ∧
    (![16, 18] ≤ !![2, 2, 1; 2, 3, 3] *ᵥ ![x₁, x₂, x₃] ∧ 0 ≤ ![x₁, x₂, x₃] ↔ 2 * x₁ + 2 * x₂ + x₃ ≥ 16 ∧ 2 * x₁ + 3 * x₂ + 3 * x₃ ≥ 18 ∧ 0 ≤ x₁ ∧ 0 ≤ x₂ ∧ 0 ≤ x₃) ∧
    ((x₁, x₂, x₃) ∈ Li 16 18 ↔ 2 * x₁ + 2 * x₂ + x₃ ≥ 16 ∧ 2 * x₁ + 3 * x₂ + 3 * x₃ ≥ 18 ∧ 0 ≤ x₁ ∧ 0 ≤ x₂ ∧ 0 ≤ x₃) := by
  refine ⟨?_, ?_, mLi⟩
  · simp [dotProduct, Fin.sum_univ_succ]; ring
  · simp [Pi.le_def, Fin.forall_fin_succ, add_assoc, and_assoc, mul_comm]

/-- Naloga 3, dual: d · (u, v) in Bᵀ(u, v) ≤ c, u, v ≥ 0 za isto matriko.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-2
besedilo: »$w = 16u + 18v \to \max$ pri $2u + 2v \le 10$ (A), $2u + 3v \le 11$ (B), $u + 3v \le 10$ (C), $u, v \ge 0$.« -/
theorem naloga_3_2 (u v : ℝ) : ![16, 18] ⬝ᵥ ![u, v] = 16 * u + 18 * v ∧
    (!![2, 2, 1; 2, 3, 3]ᵀ *ᵥ ![u, v] ≤ ![10, 11, 10] ∧ 0 ≤ ![u, v] ↔ 2 * u + 2 * v ≤ 10 ∧ 2 * u + 3 * v ≤ 11 ∧ u + 3 * v ≤ 10 ∧ 0 ≤ u ∧ 0 ≤ v) ∧
    ((u, v) ∈ Ld ↔ 2 * u + 2 * v ≤ 10 ∧ 2 * u + 3 * v ≤ 11 ∧ u + 3 * v ≤ 10 ∧ 0 ≤ u ∧ 0 ≤ v) := by
  refine ⟨?_, ?_, mLd⟩
  · simp [dotProduct, Fin.sum_univ_succ]
  · simp [Pi.le_def, Fin.forall_fin_succ, and_assoc, mul_comm]

/-- Naloga 3, presečišči A in B ter B in C.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-3
besedilo: »Presečišče A in B: odštejemo in dobimo $v = 1$, nato $u = 4$. Presečišče B in C: odštejemo in dobimo $u = 1$, nato $v = 3$« -/
theorem naloga_3_3 (u v : ℝ) : (2 * u + 2 * v = 10 ∧ 2 * u + 3 * v = 11 ↔ v = 1 ∧ u = 4) ∧ (2 * u + 3 * v = 11 ∧ u + 3 * v = 10 ↔ u = 1 ∧ v = 3) :=
  ⟨⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩, ⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩⟩

/-- Naloga 3, vrednosti duala.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-4
besedilo: »Vrednosti $w$: $0$; $16 \cdot 5 = 80$; $16 \cdot 4 + 18 \cdot 1 = 82$; $16 \cdot 1 + 18 \cdot 3 = 70$; $18 \cdot \tfrac{10}{3} = 60$. Največja je $82$ v točki $u = 4$, $v = 1$.« -/
theorem naloga_3_4 : (16 * 0 + 18 * 0 : ℝ) = 0 ∧ (16 * 5 : ℝ) = 80 ∧ (16 * 4 + 18 * 1 : ℝ) = 82 ∧ (16 * 1 + 18 * 3 : ℝ) = 70 ∧ (18 * (10 / 3) : ℝ) = 60 ∧ Max (fun q => 16 * q.1 + 18 * q.2) Ld (4, 1) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ld⟩

/-- Naloga 3, dualne omejitve; v vsaki optimalni mešanici je x₃ = 0.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-5
besedilo: »Komplementarnost, dualne omejitve: A in B sta enakosti, pri C pa je $4 + 3 \cdot 1 = 7 < 10$. Vreča C stane več, kot sta vredna njen mangan in silicij, zato je $x_3 = 0$.« -/
theorem naloga_3_5 : (2 * 4 + 2 * 1 : ℝ) = 10 ∧ (2 * 4 + 3 * 1 : ℝ) = 11 ∧ (4 + 3 * 1 : ℝ) = 7 ∧ (7 : ℝ) < 10 ∧
    ∀ q, Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li 16 18) q → q.2.2 = 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rintro ⟨x, y, z⟩ ⟨h, h2⟩
  obtain ⟨p, q, u, v, w⟩ := mLi.mp h
  have := h2 (6, 2, 0) l82.1
  norm_num at this
  show z = 0
  linarith

example := naloga_3_5.2.2.2.2 (6, 2, 0) l82

/-- Naloga 3, primalne omejitve so v vsaki optimalni mešanici enakosti.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-6
besedilo: »Komplementarnost, primalne omejitve: $u > 0$ in $v > 0$, zato sta obe primalni omejitvi enakosti: $2x_1 + 2x_2 = 16$ in $2x_1 + 3x_2 = 18$.« -/
theorem naloga_3_6 : (0 : ℝ) < 4 ∧ (0 : ℝ) < 1 ∧ ∀ x y z : ℝ, Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li 16 18) (x, y, z) → 2 * x + 2 * y = 16 ∧ 2 * x + 3 * y = 18 := by
  refine ⟨by norm_num, by norm_num, fun x y z h => ?_⟩
  obtain ⟨p, q, u, v, w⟩ := mLi.mp h.1
  have := h.2 (6, 2, 0) l82.1
  norm_num at this
  constructor <;> linarith

example := naloga_3_6.2.2 6 2 0 l82

/-- Naloga 3, rešitev sistema.
besedilo-kratko: vrstica vsebuje samo rezultat
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-7
besedilo: »Odštejemo: $x_2 = 2$, nato $x_1 = 6$.« -/
theorem naloga_3_7 (x y : ℝ) : 2 * x + 2 * y = 16 ∧ 2 * x + 3 * y = 18 ↔ y = 2 ∧ x = 6 := ⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩

/-- Naloga 3, kontrola.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-8
besedilo: »Kontrola: cena $10 \cdot 6 + 11 \cdot 2 = 82$, enako kot $w$, zato je po krepki dualnosti rešitev optimalna.« -/
theorem naloga_3_8 : (10 * 6 + 11 * 2 : ℝ) = 82 ∧ (16 * 4 + 18 * 1 : ℝ) = 82 ∧ Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li 16 18) (6, 2, 0) := ⟨by norm_num, by norm_num, l82⟩

/-- Naloga 3, odgovor.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#naloga-3-9
besedilo: »Odgovor: livarna doda $6$ vreč dodatka A in $2$ vreči dodatka B za $82$ €, dodatka C ne kupi. Kilogram več zahtevanega mangana bi mešanico podražil za $4$ €, kilogram več silicija za $1$ €.« -/
theorem naloga_3_9 : Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li 16 18) (6, 2, 0) ∧ (10 * 6 + 11 * 2 + 10 * 0 : ℝ) = 82 ∧
    (Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li 17 18) (7.5, 1, 0) ∧ (10 * 7.5 + 11 * 1 + 10 * 0 : ℝ) = 82 + 4) ∧
    (Min (fun q => 10 * q.1 + 11 * q.2.1 + 10 * q.2.2) (Li 16 19) (5, 3, 0) ∧ (10 * 5 + 11 * 3 + 10 * 0 : ℝ) = 82 + 1) := by
  have a := (liv (n := 17) (k := 18) (by norm_num) (by norm_num)).1
  have b := (liv (n := 16) (k := 19) (by norm_num) (by norm_num)).1
  refine ⟨l82, by norm_num, ⟨?_, by norm_num⟩, ?_, by norm_num⟩
  · norm_num at a ⊢; exact a
  · norm_num at b; exact b

/-! ## Bolj natančno in preverjanje -/

/-- Veriga šibke dualnosti.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#sibka-dualnost
besedilo: »$$c^\top x \le (A^\top y)^\top x = y^\top (A x) \le y^\top b.$$« -/
theorem sibka_dualnost (m n : ℕ) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c x : Fin n → ℝ) (y : Fin m → ℝ) (h1 : A *ᵥ x ≤ b) (h2 : 0 ≤ x) (h3 : c ≤ Aᵀ *ᵥ y) (h4 : 0 ≤ y) :
    c ⬝ᵥ x ≤ (Aᵀ *ᵥ y) ⬝ᵥ x ∧ (Aᵀ *ᵥ y) ⬝ᵥ x = y ⬝ᵥ (A *ᵥ x) ∧ y ⬝ᵥ (A *ᵥ x) ≤ y ⬝ᵥ b := sib h1 h2 h3 h4

example := sibka_dualnost 2 2 _ _ _ _ _ st1 st3.1 st2 st3.2

/-- Komplementarnost za dopustni točki x in y z enako vrednostjo c · x = b · y (taki točki sta po šibki dualnosti optimalni; da enakost velja za vsak
par optimumov, je krepka dualnost, ki ni dokazana).
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#komplementarnost
besedilo: »$x_j > 0 \Rightarrow$ $j$-ta dualna omejitev je enakost, in $y_i > 0 \Rightarrow$ $i$-ta primalna omejitev je enakost.« -/
theorem komplementarnost {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c x : Fin n → ℝ) (y : Fin m → ℝ)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (h1 : A *ᵥ x ≤ b) (h2 : c ≤ Aᵀ *ᵥ y) (e : c ⬝ᵥ x = b ⬝ᵥ y) :
    (∀ j, 0 < x j → (Aᵀ *ᵥ y) j = c j) ∧ ∀ i, 0 < y i → (A *ᵥ x) i = b i := by
  have k : (Aᵀ *ᵥ y) ⬝ᵥ x = (A *ᵥ x) ⬝ᵥ y := by rw [mulVec_transpose, ← dotProduct_mulVec, dotProduct_comm]
  have p : ∀ j ∈ Finset.univ, 0 ≤ ((Aᵀ *ᵥ y) j - c j) * x j := fun j _ => mul_nonneg (sub_nonneg.2 (h2 j)) (hx j)
  have q : ∀ i ∈ Finset.univ, 0 ≤ (b i - (A *ᵥ x) i) * y i := fun i _ => mul_nonneg (sub_nonneg.2 (h1 i)) (hy i)
  have s : ∑ j, ((Aᵀ *ᵥ y) j - c j) * x j + ∑ i, (b i - (A *ᵥ x) i) * y i = 0 := by
    simp only [sub_mul, Finset.sum_sub_distrib]
    simp only [dotProduct] at k e
    linarith
  have s1 := Finset.sum_nonneg p
  have s2 := Finset.sum_nonneg q
  refine ⟨fun j hj => ?_, fun i hi => ?_⟩
  · have := (Finset.sum_eq_zero_iff_of_nonneg p).1 (by linarith) j (Finset.mem_univ j)
    linarith [(mul_eq_zero.1 this).resolve_right hj.ne']
  · have := (Finset.sum_eq_zero_iff_of_nonneg q).1 (by linarith) i (Finset.mem_univ i)
    linarith [(mul_eq_zero.1 this).resolve_right hi.ne']

example := (komplementarnost (!![1, 1; 2, 1]) (![6, 10]) (![5, 3]) (![4, 2]) (![1, 2]) (by intro i; fin_cases i <;> norm_num) (by intro i; fin_cases i <;> norm_num)
  (by intro i; fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]) (by intro i; fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two])
  (by norm_num [dotProduct, Fin.sum_univ_two])).1 0 (by norm_num)

/-- Kviz 1, razlaga: pri koeficientih ≤ 0 povečanje nebaznih spremenljivk s t na t' (ene ali več hkrati) z ne poveča.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#kviz-1
besedilo: »Vsi koeficienti nebaznih so $\le 0$, zato vrednosti $z$ s povečanjem nobene nebazne spremenljivke ne moremo povečati.« -/
theorem kviz_1 {n : ℕ} (z₀ : ℝ) (c t t' : Fin n → ℝ) (hc : c ≤ 0) (h : t ≤ t') : z₀ + ∑ j, c j * t' j ≤ z₀ + ∑ j, c j * t j :=
  add_le_add_right (Finset.sum_le_sum fun j _ => mul_le_mul_of_nonpos_left (h j) (hc j)) z₀

example := kviz_1 26 (![-1, -2]) (![0, 0]) (![1, 0]) (by intro i; fin_cases i <;> norm_num) (by intro i; fin_cases i <;> norm_num)

/-- Kviz 4, razlaga.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#kviz-4
besedilo: »$26 + 0{,}5 \cdot 1 = 26{,}5$ €. Novi optimum je $x = 3{,}5$, $y = 3$: $17{,}5 + 9 = 26{,}5$ €.« -/
theorem kviz_4 : (26 + 0.5 * 1 : ℝ) = 26.5 ∧ Max (fun q => 5 * q.1 + 3 * q.2) (S 6.5 10) (3.5, 3) ∧ (5 * 3.5 : ℝ) = 17.5 ∧ (3 * 3 : ℝ) = 9 ∧ (17.5 + 9 : ℝ) = 26.5 := by
  have := (opt (m := 6.5) (p := 10) (by norm_num) (by norm_num)).1
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩
  norm_num at this ⊢; exact this

/-- Kviz 5, povratna informacija.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#kviz-5-a
besedilo: »Pri $5$ € same pice dajo $25$ €, mešanica $(4, 2)$ pa $26$ €.« -/
theorem kviz_5_a : (5 * 5 + 3 * 0 : ℝ) = 25 ∧ (5 * 4 + 3 * 2 : ℝ) = 26 := by norm_num

/-- Kviz 5, razlaga.
trditev: UNI-ULFS-PDEKOMPL/linearno-programiranje#kviz-5
besedilo: »Pri dobičku $p$ je $(5, 0)$ optimalno, ko je nivojnica vsaj tako strma kot rob pečice: $\frac{p}{3} \ge 2$, torej $p \ge 6$. Pri $p = 6$: $(5, 0)$ in $(4, 2)$ dasta oba $30$ €.« -/
theorem kviz_5 : (∀ p : ℝ, Max (fun q => p * q.1 + 3 * q.2) (S 6 10) (5, 0) ↔ p / 3 ≥ 2) ∧ (∀ p : ℝ, p / 3 ≥ 2 ↔ p ≥ 6) ∧ (6 * 5 + 3 * 0 : ℝ) = 30 ∧ (6 * 4 + 3 * 2 : ℝ) = 30 := by
  refine ⟨fun p => ⟨fun h => ?_, fun h => ⟨mS.mpr (by norm_num), ?_⟩⟩, fun p => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩
  · have := h.2 (4, 2) o26.1
    norm_num at this; linarith
  · rintro ⟨x, y⟩ k
    obtain ⟨a, b, c, d⟩ := mS.mp k
    show p * x + 3 * y ≤ p * 5 + 3 * 0
    have h6 : 0 ≤ p - 6 := by linarith
    nlinarith [mul_nonneg h6 (show 0 ≤ 5 - x by linarith)]

end Evklid.Lekcije.UNI_ULFS_PDEKOMPL.LinearnoProgramiranje
