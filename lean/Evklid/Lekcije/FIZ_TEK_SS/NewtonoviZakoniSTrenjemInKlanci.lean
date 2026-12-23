/-
vir: content/lessons/FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci.md
sha256: 121ecc1298a695250c77f5115d185082761a27163faade0bb9cff82b4160f866
Model: gibanje v navpični ravnini, vektorji so pari realnih števil (vodoravno, navpično), količine v osnovnih enotah SI, `st x` je kot x° v
radianih. Klanec z naklonom α pada v desno: `dol α` je enotski vektor po klancu navzdol, `ven α` pravokotno iz klanca. `Klanec m g α N F a`
je 2. Newtonov zakon za telo na klancu: teža + N·ven + F·dol = m·a·dol; F je sila podlage vzdolž klanca (pozitivna navzdol), a pospešek po
klancu navzdol. Pri drsenju navzdol je F = −k·N, pri drsenju navzgor F = k·N. `Obmiruje` pove, da obstaja lepenje |F| ≤ k·N, pri katerem je a = 0.
`Zicnica` je zaboj na klancu, ki ga idealna vrv čez idealni škripec vleče navzgor, z utežjo na drugem koncu. Zaokroženo vrednost pomeni meja na
zapisana mesta; kjer je račun točno na polovici zadnjega mesta (4,905 → 4,91), je meja z ≤.
Ni v Leanu: goli zakoni F_l ≤ k_l·F_N in F_tr = k_tr·F_N (uporabljeni so kot predpostavki), smer trenja kot izkustveno dejstvo, vrednosti
koeficientov, da ima idealna vrv povsod isto silo, simulacija, postopek reševanja, risbe, zgodba, vrstni red v kvizu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_SS.NewtonoviZakoniSTrenjemInKlanci

open Real Matrix

/-- Kot `x` stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- Enotski vektor vzdolž klanca navzdol. -/
noncomputable def dol (α : ℝ) : Fin 2 → ℝ := ![cos α, -sin α]

/-- Enotski vektor pravokotno iz klanca. -/
noncomputable def ven (α : ℝ) : Fin 2 → ℝ := ![sin α, cos α]

/-- Teža telesa. -/
def teza (m g : ℝ) : Fin 2 → ℝ := ![0, -(m * g)]

/-- 2. Newtonov zakon za telo na klancu: teža, normalna sila `N` in sila podlage `F` vzdolž klanca dajo pospešek `a` po klancu navzdol. -/
def Klanec (m g α N F a : ℝ) : Prop := teza m g + N • ven α + F • dol α = (m * a) • dol α

/-- Lepenje s koeficientom `k` lahko zadrži telo na klancu. -/
def Obmiruje (m g α k : ℝ) : Prop := ∃ N F, |F| ≤ k * N ∧ Klanec m g α N F 0

/-- Zaboj `m₁` drsi po klancu navzgor s pospeškom `a`, vrv ga vleče s silo `T`; utež `m₂` na drugem koncu vrvi pospešuje navzdol z `a`. -/
def Zicnica (m₁ m₂ g α k T a : ℝ) : Prop :=
  (∃ N, teza m₁ g + N • ven α + (k * N) • dol α - T • dol α = -(m₁ * a) • dol α) ∧ m₂ * g - T = m₂ * a

/-- Razstavljanje ravnovesja sil na pravokotno in vzporedno komponento: za poljubno silo f vzdolž klanca.
pomozno -/
theorem razstavi (m g α N f : ℝ) (s : ℝ) :
    teza m g + N • ven α + f • dol α = s • dol α ↔ N = m * g * cos α ∧ m * g * sin α + f = s := by
  have h := sin_sq_add_cos_sq α
  constructor
  · intro e
    have e0 := congrFun e 0
    have e1 := congrFun e 1
    simp [teza, ven, dol] at e0 e1
    constructor
    · linear_combination sin α * e0 + cos α * e1 - N * h
    · linear_combination cos α * e0 - sin α * e1 + (s - f) * h
  · rintro ⟨rfl, rfl⟩
    ext i
    fin_cases i
    · simp [teza, ven, dol]; ring
    · simp [teza, ven, dol]; linear_combination m * g * h

/-- Komponenti 2. Newtonovega zakona na klancu.
pomozno -/
theorem klanec_iff (m g α N F a : ℝ) : Klanec m g α N F a ↔ N = m * g * cos α ∧ m * g * sin α + F = m * a :=
  razstavi m g α N F (m * a)

/-- Pospešek pri sili podlage F = −k·N.
pomozno -/
theorem drsenje {m g α k N a : ℝ} (hm : 0 < m) (h : Klanec m g α N (-(k * N)) a) : a = g * (sin α - k * cos α) := by
  obtain ⟨h1, h2⟩ := (klanec_iff _ _ _ _ _ _).mp h
  rw [h1] at h2
  exact mul_left_cancel₀ hm.ne' (by linarith)

/-- Drsenje navzdol s podanim pospeškom ustreza zakonu.
pomozno -/
theorem drsenje_obstaja (m g α k : ℝ) :
    Klanec m g α (m * g * cos α) (-(k * (m * g * cos α))) (g * (sin α - k * cos α)) :=
  (klanec_iff _ _ _ _ _ _).mpr ⟨rfl, by ring⟩

/-- Pogoj, da lepenje zadrži telo.
pomozno -/
theorem obmiruje_iff {m g α k : ℝ} (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) : Obmiruje m g α k ↔ tan α ≤ k := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], h1⟩
  have hs : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith)
  have hmg : 0 < m * g := by positivity
  rw [tan_eq_sin_div_cos, div_le_iff₀ hc]
  constructor
  · rintro ⟨N, F, hF, h⟩
    obtain ⟨rfl, h2⟩ := (klanec_iff _ _ _ _ _ _).mp h
    have e : F = -(m * g * sin α) := by linarith
    rw [e, abs_neg, abs_of_nonneg (by positivity)] at hF
    exact le_of_mul_le_mul_left (by linarith) hmg
  · intro h
    refine ⟨m * g * cos α, -(m * g * sin α), ?_, (klanec_iff _ _ _ _ _ _).mpr ⟨rfl, by ring⟩⟩
    rw [abs_neg, abs_of_nonneg (by positivity)]
    have := mul_le_mul_of_nonneg_left h hmg.le
    linarith

/-! ### Vrednosti kotnih funkcij -/

/-- 3s − 4s³ na [0, 1/2] narašča.
pomozno -/
theorem trojni_sin {a s : ℝ} (ha : 0 ≤ a) (ha' : a ≤ 1 / 2) (hs : 0 ≤ s) (hs' : s ≤ 1 / 2)
    (h : 3 * a - 4 * a ^ 3 < 3 * s - 4 * s ^ 3) : a < s := by
  by_contra hc
  have h1 : 0 ≤ (a - s) * (3 - 4 * (a ^ 2 + a * s + s ^ 2)) :=
    mul_nonneg (by linarith) (by nlinarith [mul_le_mul ha' hs' hs (by norm_num)])
  linarith [show (a - s) * (3 - 4 * (a ^ 2 + a * s + s ^ 2)) = 3 * a - 4 * a ^ 3 - (3 * s - 4 * s ^ 3) by ring]

/-- 4c³ − 3c na [1/2, ∞) narašča.
pomozno -/
theorem trojni_cos {a c : ℝ} (ha : 1 / 2 ≤ a) (hc : 1 / 2 ≤ c) (h : 4 * a ^ 3 - 3 * a < 4 * c ^ 3 - 3 * c) : a < c := by
  by_contra hn
  have h1 : 0 ≤ (a - c) * (4 * (a ^ 2 + a * c + c ^ 2) - 3) :=
    mul_nonneg (by linarith) (by nlinarith [mul_le_mul ha hc (by norm_num) (by linarith)])
  linarith [show (a - c) * (4 * (a ^ 2 + a * c + c ^ 2) - 3) = 4 * a ^ 3 - 3 * a - (4 * c ^ 3 - 3 * c) by ring]

/-- Meji za √2 in √3.
pomozno -/
theorem koreni : (1.41421 : ℝ) < √2 ∧ √2 < 1.41422 ∧ (1.73205 : ℝ) < √3 ∧ √3 < 1.73206 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num),
    Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- 30° in 45° v radianih.
pomozno -/
theorem st30 : st 30 = π / 6 ∧ st 45 = π / 4 := by unfold st; constructor <;> ring

/-- Kot med 0° in 30° ima sinus med 0 in 1/2 in kosinus vsaj 1/2.
pomozno -/
theorem kot_meje {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 30) : 0 ≤ sin (st x) ∧ sin (st x) ≤ 1 / 2 ∧ 1 / 2 ≤ cos (st x) := by
  have hp := Real.pi_pos
  have a : 0 ≤ st x := by unfold st; positivity
  have b : st x ≤ π / 6 := by unfold st; nlinarith
  refine ⟨sin_nonneg_of_nonneg_of_le_pi a (by linarith), ?_, ?_⟩
  · rw [← sin_pi_div_six]; exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) b
  · rw [← cos_pi_div_three]; exact cos_le_cos_of_nonneg_of_le_pi a (by linarith) (by linarith)

/-- Meje za 20°.
pomozno -/
theorem kot20 : 0.3420 < sin (st 20) ∧ sin (st 20) < 0.3421 ∧ 0.9396 < cos (st 20) ∧ cos (st 20) < 0.9398 := by
  obtain ⟨a, b, c⟩ := kot_meje (x := 20) (by norm_num) (by norm_num)
  have e1 := sin_three_mul (st 20)
  have e2 := cos_three_mul (st 20)
  have e : 3 * st 20 = π / 3 := by unfold st; ring
  rw [e, sin_pi_div_three] at e1
  rw [e, cos_pi_div_three] at e2
  obtain ⟨-, -, k1, k2⟩ := koreni
  refine ⟨trojni_sin (by norm_num) (by norm_num) a b ?_, trojni_sin a b (by norm_num) (by norm_num) ?_,
    trojni_cos (by norm_num) c ?_, trojni_cos c (by norm_num) ?_⟩
  · rw [← e1]; norm_num; linarith
  · rw [← e1]; norm_num; linarith
  · rw [← e2]; norm_num
  · rw [← e2]; norm_num

/-- Meje za 25°.
pomozno -/
theorem kot25 : 0.42255 < sin (st 25) ∧ sin (st 25) < 0.42265 ∧ 0.90625 < cos (st 25) ∧ cos (st 25) < 0.90635 := by
  obtain ⟨a, b, c⟩ := kot_meje (x := 25) (by norm_num) (by norm_num)
  have e1 := sin_three_mul (st 25)
  have e2 := cos_three_mul (st 25)
  have e : 3 * st 25 = π / 4 + π / 6 := by unfold st; ring
  rw [e, sin_add, sin_pi_div_four, cos_pi_div_four, sin_pi_div_six, cos_pi_div_six] at e1
  rw [e, cos_add, sin_pi_div_four, cos_pi_div_four, sin_pi_div_six, cos_pi_div_six] at e2
  obtain ⟨j1, j2, k1, k2⟩ := koreni
  have p1 : 1.41421 * 1.73205 < √2 * √3 := mul_lt_mul j1 k1.le (by norm_num) (by positivity)
  have p2 : √2 * √3 < 1.41422 * 1.73206 := mul_lt_mul j2 k2.le (by positivity) (by norm_num)
  norm_num at p1 p2 j1 j2
  refine ⟨trojni_sin (by norm_num) (by norm_num) a b ?_, trojni_sin a b (by norm_num) (by norm_num) ?_,
    trojni_cos (by norm_num) c ?_, trojni_cos c (by norm_num) ?_⟩
  · rw [← e1]; norm_num; linarith
  · rw [← e1]; norm_num; linarith
  · rw [← e2]; norm_num; linarith
  · rw [← e2]; norm_num; linarith

/-- Meje za sinus in kosinus iz Taylorjeve ocene.
pomozno -/
theorem taylor {x a b : ℝ} (ha : 0 ≤ a) (h1 : a < x) (h2 : x < b) (hb : b ≤ 1) :
    a - b ^ 3 / 6 - b ^ 4 * (5 / 96) < sin x ∧ sin x < b - a ^ 3 / 6 + b ^ 4 * (5 / 96) ∧
      1 - b ^ 2 / 2 - b ^ 4 * (5 / 96) < cos x ∧ cos x < 1 - a ^ 2 / 2 + b ^ 4 * (5 / 96) := by
  have hx : 0 ≤ x := by linarith
  have hx1 : |x| ≤ 1 := by rw [abs_of_nonneg hx]; linarith
  have s := abs_le.mp (Real.sin_bound hx1)
  have c := abs_le.mp (Real.cos_bound hx1)
  rw [abs_of_nonneg hx] at s c
  have q4 : x ^ 4 < b ^ 4 := pow_lt_pow_left₀ h2 hx (by norm_num)
  have q3 : x ^ 3 < b ^ 3 := pow_lt_pow_left₀ h2 hx (by norm_num)
  have q2 : x ^ 2 < b ^ 2 := pow_lt_pow_left₀ h2 hx (by norm_num)
  have p3 : a ^ 3 ≤ x ^ 3 := pow_le_pow_left₀ ha h1.le 3
  have p2 : a ^ 2 ≤ x ^ 2 := pow_le_pow_left₀ ha h1.le 2
  have q5 : x ^ 5 ≤ x ^ 4 := pow_le_pow_of_le_one hx (by linarith) (by norm_num)
  have q0 : 0 ≤ x ^ 4 := by positivity
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [s.1, s.2, c.1, c.2]

/-- Meji za tangens med 0° in 57°.
pomozno -/
theorem tan_meje {x : ℝ} (a b l u : ℝ) (ha : 0 ≤ a) (h1 : a < x) (h2 : x < b) (hb : b ≤ 1) (hl : 0 ≤ l) (hu : 0 ≤ u)
    (e1 : l * (1 - a ^ 2 / 2 + b ^ 4 * (5 / 96)) ≤ a - b ^ 3 / 6 - b ^ 4 * (5 / 96))
    (e2 : b - a ^ 3 / 6 + b ^ 4 * (5 / 96) ≤ u * (1 - b ^ 2 / 2 - b ^ 4 * (5 / 96))) : l < tan x ∧ tan x < u := by
  obtain ⟨s1, s2, c1, c2⟩ := taylor ha h1 h2 hb
  have hc : 0 < cos x := cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_gt_three]⟩
  rw [tan_eq_sin_div_cos, lt_div_iff₀ hc, div_lt_iff₀ hc]
  exact ⟨by nlinarith [mul_le_mul_of_nonneg_left c2.le hl], by nlinarith [mul_le_mul_of_nonneg_left c1.le hu]⟩

/-- Manjši tangens pomeni manjši kot (oba med 0° in 90°).
pomozno -/
theorem kot_iz_tan {x y : ℝ} (hy : 0 ≤ y) (hx : x < π / 2) (h : tan x < tan y) : x < y := by
  by_contra hc
  rcases (not_lt.mp hc).eq_or_lt with e | e
  · rw [e] at h; exact lt_irrefl _ h
  · exact lt_asymm h (Real.tan_lt_tan_of_nonneg_of_lt_pi_div_two hy hx e)

/-! ## Razlaga -/

/-- Kovček 15 kg na rampi 20°: pri mirovanju (a = 0) je sila lepenja mg·sin 20° ≈ 50 N navzgor; če bi bila 74 N navzgor, bi bil pospešek po rampi navzdol negativen, torej navzgor.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#miruje-kovcek
besedilo: »Kovček miruje, zato je vsota sil nič. Lepenje mora uravnovesiti le del teže vzdolž rampe: $15 \cdot 9{,}81 \cdot \sin 20^\circ \approx 50\,\mathrm{N}$. Če bi bilo lepenje $74\,\mathrm{N}$, bi kovček pospeševal navzgor po rampi.« -/
theorem miruje_kovcek (N F : ℝ) (h : Klanec 15 9.81 (st 20) N F 0) :
    F = -(15 * 9.81 * sin (st 20)) ∧ |15 * 9.81 * sin (st 20) - 50| < 0.5 ∧
      ∀ N' a : ℝ, Klanec 15 9.81 (st 20) N' (-74) a → a < 0 := by
  obtain ⟨s1, s2, -⟩ := kot20
  refine ⟨by linarith [((klanec_iff _ _ _ _ _ _).mp h).2], by rw [abs_lt]; constructor <;> linarith, fun N' a h' => ?_⟩
  linarith [((klanec_iff _ _ _ _ _ _).mp h').2]

example := miruje_kovcek _ _ ((klanec_iff 15 9.81 (st 20) _ (-(15 * 9.81 * sin (st 20))) 0).mpr ⟨rfl, by ring⟩)

/-- Teža je vsota komponente mg·sin α po klancu navzdol in mg·cos α pravokotno v klanec; smeri sta enotski in pravokotni.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#komponenti-teze
besedilo: »Zato je komponenta vzdolž klanca $mg\sin\alpha$, pravokotna pa $mg\cos\alpha$« -/
theorem komponenti_teze (m g α : ℝ) : teza m g = (m * g * sin α) • dol α + (m * g * cos α) • -ven α ∧
    dol α ⬝ᵥ ven α = 0 ∧ dol α ⬝ᵥ dol α = 1 ∧ ven α ⬝ᵥ ven α = 1 := by
  have h := sin_sq_add_cos_sq α
  refine ⟨?_, ?_, ?_, ?_⟩
  · have := (razstavi m g α (m * g * cos α) 0 (m * g * sin α)).mpr ⟨rfl, by ring⟩
    rw [zero_smul, add_zero] at this
    rw [smul_neg, ← this]; abel
  · simp [dol, ven, dotProduct, Fin.sum_univ_two]; ring
  · simp [dol, dotProduct, Fin.sum_univ_two]; linarith
  · simp [ven, dotProduct, Fin.sum_univ_two]; linarith

/-- Pospešek je vzdolž klanca (pravokotno se kvader ne giblje), zato je pravokotna vsota sil nič.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#normalna-sila
besedilo: »$$F_\mathrm{N} = mg\cos\alpha$$« -/
theorem normalna_sila (m g α N F a : ℝ) (h : Klanec m g α N F a) : N = m * g * cos α := ((klanec_iff _ _ _ _ _ _).mp h).1

example := normalna_sila 1 1 1 _ _ _ (drsenje_obstaja 1 1 1 1)

/-- Dodatna sila P s komponentama p po klancu in q pravokotno iz klanca: normalna sila iz pravokotnega ravnovesja je mg·cos α − q, enaka mg·cos α le pri q = 0.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#dodatna-sila
besedilo: »To velja le, če pravokotno na klanec ne deluje nobena druga sila. Če kvader še pritiskaš ob klanec ali ga vleče poševna vrv, normalno silo izračunaš iz ravnovesja vseh pravokotnih sil.« -/
theorem dodatna_sila (m g α N F a p q : ℝ)
    (h : teza m g + N • ven α + F • dol α + (p • dol α + q • ven α) = (m * a) • dol α) :
    N = m * g * cos α - q ∧ (N = m * g * cos α ↔ q = 0) := by
  have h' : teza m g + (N + q) • ven α + (F + p) • dol α = (m * a) • dol α := by
    rw [← h, add_smul, add_smul]; abel
  have := ((razstavi _ _ _ _ _ _).mp h').1
  exact ⟨by linarith, by constructor <;> intro _ <;> linarith⟩

example := dodatna_sila 1 1 0 0 0 0 0 1 (by ext i; fin_cases i <;> simp [teza, ven, dol])

/-- Pogoj za sile je enakovreden pogoju za naklon; masa se pokrajša.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#pogoj-lepenja
besedilo: »Lepenje zmore uravnovesiti $mg\sin\alpha$, če je $mg\sin\alpha \le k_\mathrm{l}\,mg\cos\alpha$. Masa se pokrajša, ostane pogoj« -/
theorem pogoj_lepenja (m g α k : ℝ) (hm : 0 < m) (hg : 0 < g) (hc : 0 < cos α) :
    m * g * sin α ≤ k * (m * g * cos α) ↔ tan α ≤ k := by
  rw [tan_eq_sin_div_cos, div_le_iff₀ hc, show k * (m * g * cos α) = m * g * (k * cos α) by ring]
  exact mul_le_mul_iff_right₀ (by positivity)

example := pogoj_lepenja 1 1 0 1 one_pos one_pos (by simp)

/-- Lepenje, omejeno s k·N, lahko uravnovesi telo na klancu natanko pri tem pogoju.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#pogoj-mirovanja
besedilo: »$$\tan\alpha \le k_\mathrm{l}$$« -/
theorem pogoj_mirovanja (m g α k : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    Obmiruje m g α k ↔ tan α ≤ k := obmiruje_iff hm hg h0 h1

example := pogoj_mirovanja 1 1 0 1 one_pos one_pos le_rfl (by positivity)

/-- Dvig 14 m na 100 m vodoravno pomeni tan α = 0,14, kot je 8,0° na eno decimalko.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#naklon-14
besedilo: »na $100\,\mathrm{m}$ vodoravno se cesta dvigne za $14\,\mathrm{m}$, torej $\alpha \approx 8{,}0^\circ$« -/
theorem naklon_14 (α : ℝ) (h0 : 0 < α) (h1 : α < π / 2) (h : 100 * tan α = 14) : tan α = 0.14 ∧ |α * 180 / π - 8.0| < 0.05 := by
  have ht : tan α = 0.14 := by linarith
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  have a1 : tan (st 7.95) < 0.14 :=
    (tan_meje 0.13875 0.13876 0 0.14 (by norm_num) (by unfold st; linarith) (by unfold st; linarith) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)).2
  have a2 : 0.14 < tan (st 8.05) := by
    refine lt_trans ?_ (Real.lt_tan (x := st 8.05) (by unfold st; positivity) (by unfold st; linarith))
    unfold st; linarith
  rw [← ht] at a1 a2
  have b1 := kot_iz_tan h0.le (by unfold st; linarith) a1
  have b2 := kot_iz_tan (by unfold st; positivity) h1 a2
  unfold st at b1 b2
  refine ⟨ht, ?_⟩
  have e : α * 180 / π - 8.0 = (α * 180 - 8.0 * π) / π := by field_simp
  rw [e, abs_lt, lt_div_iff₀ Real.pi_pos, div_lt_iff₀ Real.pi_pos]
  constructor <;> linarith

example := naklon_14 (arctan 0.14) (Real.arctan_pos.mpr (by norm_num)) (Real.arctan_lt_pi_div_two _) (by rw [Real.tan_arctan]; norm_num)

/-- Naklon 0,14 in koeficient lepenja 0,1: avto poljubne mase ne more obmirovati.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#led
besedilo: »Na ledu je $0{,}14 > 0{,}1$, zato avto z blokiranimi kolesi zdrsne, pa naj bo lahek ali težak.« -/
theorem led (m g α : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) (h : tan α = 0.14) :
    (0.14 : ℝ) > 0.1 ∧ ¬Obmiruje m g α 0.1 := by
  rw [obmiruje_iff hm hg h0 h1, h]; norm_num

example := led 1000 9.81 (arctan 0.14) (by norm_num) (by norm_num) (Real.arctan_nonneg.mpr (by norm_num)) (Real.arctan_lt_pi_div_two _)
  (Real.tan_arctan _)

/-- Drsenje navzdol: trenje k·N kaže po klancu navzgor.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#pospesek-navzdol
besedilo: »$$a = g\,(\sin\alpha - k_\mathrm{tr}\cos\alpha)$$« -/
theorem pospesek_navzdol (m g α k N a : ℝ) (hm : 0 < m) (h : Klanec m g α N (-(k * N)) a) :
    a = g * (sin α - k * cos α) := drsenje hm h

example := pospesek_navzdol 1 1 1 1 _ _ one_pos (drsenje_obstaja 1 1 1 1)

/-- Drsenje navzgor: trenje k·N kaže navzdol, pospešek kaže po klancu navzdol (nasproti gibanju); pri k, g > 0 in naklonu pod 90° je drugačen kot pri drsenju navzdol.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#pojemek-navzgor
besedilo: »Če telo drsi *navzgor* (na primer ga sunemo), trenje kaže navzdol in pojemek je $g\,(\sin\alpha + k_\mathrm{tr}\cos\alpha)$. Isti klanec ima torej dve različni velikosti pospeška, odvisno od smeri drsenja.« -/
theorem pojemek_navzgor (m g α k N a : ℝ) (hm : 0 < m) (hg : 0 < g) (hk : 0 < k) (hc : 0 < cos α) (h : Klanec m g α N (k * N) a) :
    a = g * (sin α + k * cos α) ∧ ∀ N' a' : ℝ, Klanec m g α N' (-(k * N')) a' → a' < a := by
  obtain ⟨h1, h2⟩ := (klanec_iff _ _ _ _ _ _).mp h
  rw [h1] at h2
  have e : a = g * (sin α + k * cos α) := mul_left_cancel₀ hm.ne' (by linarith)
  refine ⟨e, fun N' a' h' => ?_⟩
  rw [drsenje hm h', e]
  exact mul_lt_mul_of_pos_left (by linarith [mul_pos hk hc]) hg

example := (pojemek_navzgor 1 1 0 1 1 1 one_pos one_pos one_pos (by simp) ((klanec_iff _ _ _ _ _ _).mpr (by simp))).2 _ _ (drsenje_obstaja 1 1 0 1)

/-- Koeficient lepenja 0,5: pri 26° telo lahko obmiruje, pri 27° ne, za vsako maso; tan 26,6° je 0,5 (odstopanje pod 0,01).
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#mejni-kot
besedilo: »Pri $26^\circ$ kvader še miruje, pri $27^\circ$ zdrsne, ker je $\tan 26{,}6^\circ \approx 0{,}5$. Nato spremeni maso: mejni kot ostane enak.« -/
theorem mejni_kot (m g : ℝ) (hm : 0 < m) (hg : 0 < g) :
    Obmiruje m g (st 26) 0.5 ∧ ¬Obmiruje m g (st 27) 0.5 ∧ |tan (st 26.6) - 0.5| < 0.01 := by
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  have a1 := (tan_meje (x := st 26) 0.4537 0.4538 0 0.5 (by norm_num) (by unfold st; linarith) (by unfold st; linarith) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  have a2 := (tan_meje (x := st 27) 0.4712 0.4713 0.5 1 (by norm_num) (by unfold st; linarith) (by unfold st; linarith) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
  have a3 := tan_meje (x := st 26.6) 0.4642 0.4643 0.491 0.509 (by norm_num) (by unfold st; linarith) (by unfold st; linarith)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [obmiruje_iff hm hg (by unfold st; positivity) (by unfold st; linarith),
    obmiruje_iff hm hg (by unfold st; positivity) (by unfold st; linarith)]
  refine ⟨a1.le, not_le.mpr a2, ?_⟩
  rw [abs_lt]; constructor <;> linarith [a3.1, a3.2]

example := mejni_kot 1 9.81 (by norm_num) (by norm_num)

/-- Utež na vrvi, pospešek a navzdol: mg − F_v = ma; sila vrvi je manjša od teže natanko pri a > 0 in enaka teži natanko pri a = 0.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#utez-pada
besedilo: »Utež pospešuje navzdol, zato mora biti rezultanta nanjo usmerjena navzdol: $m g - F_\mathrm{v} = m a > 0$. Sila vrvi bi bila enaka teži le, če bi utež mirovala ali se gibala enakomerno.« -/
theorem utez_pada (m g T a : ℝ) (hm : 0 < m) (h : m * g - T = m * a) :
    (0 < a → 0 < m * g - T ∧ T < m * g) ∧ (T = m * g ↔ a = 0) := by
  refine ⟨fun ha => ?_, fun hT => ?_, fun ha => ?_⟩
  · have := mul_pos hm ha
    constructor <;> linarith
  · rw [hT, sub_self] at h
    exact (mul_eq_zero.mp h.symm).resolve_left hm.ne'
  · rw [ha, mul_zero] at h; linarith

example := utez_pada 1 10 8 2 one_pos (by norm_num)

/-- Vrv se ne razteza in škripec visi v zanki dveh delov, zato je premik prostega konca s dvakrat premik škripca y. Iz tega sledita polovični premik in polovični pospešek ter 2. Newtonov zakon za breme.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#gibljivi-skripec
besedilo: »Ko prosti konec vrvi potegneš za $x$, se škripec dvigne le za $x/2$. Zato je tudi njegov pospešek polovica pospeška prostega konca. Za breme z maso $m$, ki se dviga na gibljivem škripcu, torej velja $2F_\mathrm{v} - mg = m \cdot \tfrac{a}{2}$« -/
theorem gibljivi_skripec (y s vy vs ay as : ℝ → ℝ) (m g T : ℝ) (hv : ∀ t, s t - s 0 = 2 * (y t - y 0))
    (h1 : ∀ t, HasDerivAt y (vy t) t) (h2 : ∀ t, HasDerivAt vy (ay t) t) (h3 : ∀ t, HasDerivAt s (vs t) t)
    (h4 : ∀ t, HasDerivAt vs (as t) t) (t : ℝ) (hN : 2 * T - m * g = m * ay t) :
    y t - y 0 = (s t - s 0) / 2 ∧ ay t = as t / 2 ∧ 2 * T - m * g = m * (as t / 2) := by
  have e : s = fun t => 2 * (y t - y 0) + s 0 := funext fun t => by linarith [hv t]
  have e1 : vs = fun t => 2 * vy t := funext fun t => by
    have := h3 t
    rw [e] at this
    exact this.unique ((((h1 t).sub_const (y 0)).const_mul 2).add_const (s 0))
  have e2 : as t = 2 * ay t := by
    have := h4 t
    rw [e1] at this
    exact this.unique ((h2 t).const_mul 2)
  have e3 : ay t = as t / 2 := by linarith
  exact ⟨by linarith [hv t], e3, by rw [← e3]; exact hN⟩

example := gibljivi_skripec (fun t => t ^ 2) (fun t => 2 * t ^ 2) (fun t => 2 * t) (fun t => 4 * t) (fun _ => 2) (fun _ => 4) 1 10 6
  (fun t => by ring) (fun t => (hasDerivAt_pow 2 t).congr_deriv (by norm_num)) (fun t => ((hasDerivAt_id' t).const_mul 2).congr_deriv (by norm_num))
  (fun t => ((hasDerivAt_pow 2 t).const_mul 2).congr_deriv (by norm_num; ring)) (fun t => ((hasDerivAt_id' t).const_mul 4).congr_deriv (by norm_num)) 1 (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1: pogoj mirovanja in pospešek pri drsenju navzdol.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer1-obrazec
besedilo: »Pogoj mirovanja $\tan\alpha \le k_\mathrm{l}$; pri drsenju $a = g\,(\sin\alpha - k_\mathrm{tr}\cos\alpha)$« -/
theorem primer1_obrazec (m g α kl kt : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    (Obmiruje m g α kl ↔ tan α ≤ kl) ∧ ∀ N a : ℝ, Klanec m g α N (-(kt * N)) a → a = g * (sin α - kt * cos α) :=
  ⟨obmiruje_iff hm hg h0 h1, fun _ _ h => drsenje hm h⟩

example := (primer1_obrazec 1 1 0 1 1 one_pos one_pos le_rfl (by positivity)).2 _ _ (drsenje_obstaja 1 1 0 1)

/-- Primer 1: tan 25° na tri decimalke; lepenje s koeficientom 0,40 kovčka (18 kg) ne zadrži.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer1-zdrsne
besedilo: »$\tan 25^\circ \approx 0{,}466$, kar je več od $k_\mathrm{l} = 0{,}40$. Lepenje kovčka ne zadrži, zato zdrsne.« -/
theorem primer1_zdrsne : |tan (st 25) - 0.466| < 0.0005 ∧ tan (st 25) > 0.40 ∧ ¬Obmiruje 18 9.81 (st 25) 0.40 := by
  obtain ⟨s1, s2, c1, c2⟩ := kot25
  have h1 : 0.4657 < tan (st 25) := by rw [tan_eq_sin_div_cos, lt_div_iff₀ (by linarith)]; linarith
  have h2 : tan (st 25) < 0.4664 := by rw [tan_eq_sin_div_cos, div_lt_iff₀ (by linarith)]; linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, ?_⟩
  rw [obmiruje_iff (by norm_num) (by norm_num) (by unfold st; positivity) (by unfold st; linarith [Real.pi_pos])]
  linarith

/-- Primer 1: vrednosti na štiri decimalke.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer1-komponenti
besedilo: »Komponenti: $\sin 25^\circ \approx 0{,}4226$ in $\cos 25^\circ \approx 0{,}9063$.« -/
theorem primer1_komponenti : |sin (st 25) - 0.4226| < 0.0001 / 2 ∧ |cos (st 25) - 0.9063| < 0.0001 / 2 := by
  obtain ⟨s1, s2, c1, c2⟩ := kot25
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 1: pospešek z zaokroženimi vrednostmi in natančno, na dve decimalki; pri vsaki masi je isti.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer1-pospesek
besedilo: »Pospešek: $a = 9{,}81 \cdot (0{,}4226 - 0{,}30 \cdot 0{,}9063) \approx 1{,}48\,\mathrm{m/s^2}$. Masa se ne pojavi, ker sta obe sili sorazmerni z njo.« -/
theorem primer1_pospesek (m N a : ℝ) (hm : 0 < m) (h : Klanec m 9.81 (st 25) N (-(0.30 * N)) a) :
    |(9.81 * (0.4226 - 0.30 * 0.9063) : ℝ) - 1.48| < 0.005 ∧ |a - 1.48| < 0.005 ∧
      ∀ m' N' a' : ℝ, 0 < m' → Klanec m' 9.81 (st 25) N' (-(0.30 * N')) a' → a' = a := by
  obtain ⟨s1, s2, c1, c2⟩ := kot25
  refine ⟨by norm_num [abs_lt], ?_, fun m' N' a' hm' h' => by rw [drsenje hm h, drsenje hm' h']⟩
  rw [drsenje hm h, abs_lt]; constructor <;> linarith

example := primer1_pospesek 18 _ _ (by norm_num) (drsenje_obstaja 18 9.81 (st 25) 0.30)

/-- Primer 1: kovček ne more obmirovati, pospešek na eno decimalko.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer1-odgovor
besedilo: »kovček zdrsne s pospeškom približno $1{,}5\,\mathrm{m/s^2}$.« -/
theorem primer1_odgovor (N a : ℝ) (h : Klanec 18 9.81 (st 25) N (-(0.30 * N)) a) :
    ¬Obmiruje 18 9.81 (st 25) 0.40 ∧ |a - 1.5| < 0.05 := by
  obtain ⟨-, h2, -⟩ := primer1_pospesek 18 N a (by norm_num) h
  have := abs_lt.mp h2
  exact ⟨primer1_zdrsne.2.2, by rw [abs_lt]; constructor <;> linarith⟩

example := primer1_odgovor _ _ (drsenje_obstaja 18 9.81 (st 25) 0.30)

/-! ## Primer 2 -/

/-- Enačbi za žičnico.
pomozno -/
theorem zicnica_iff (m₁ m₂ g α k T a : ℝ) :
    Zicnica m₁ m₂ g α k T a ↔ T - m₁ * g * sin α - k * m₁ * g * cos α = m₁ * a ∧ m₂ * g - T = m₂ * a := by
  unfold Zicnica
  refine and_congr_left fun _ => ?_
  have e : ∀ N, teza m₁ g + N • ven α + (k * N) • dol α - T • dol α = -(m₁ * a) • dol α ↔
      N = m₁ * g * cos α ∧ m₁ * g * sin α + (k * N - T) = -(m₁ * a) := fun N => by
    rw [← razstavi, sub_smul, add_sub_assoc]
  simp only [e, exists_eq_left]
  constructor <;> intro h <;> linarith

/-- Pospešek žičnice.
pomozno -/
theorem zicnica_a {m₁ m₂ g α k T a : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (h : Zicnica m₁ m₂ g α k T a) :
    a = (m₂ * g - m₁ * g * sin α - k * m₁ * g * cos α) / (m₁ + m₂) ∧ T = m₂ * (g - a) := by
  obtain ⟨e1, e2⟩ := (zicnica_iff _ _ _ _ _ _ _).mp h
  exact ⟨by rw [eq_div_iff (by positivity)]; linarith, by linarith⟩

/-- Žičnica z danimi podatki obstaja.
pomozno -/
theorem zicnica_obstaja {m₁ m₂ : ℝ} (g α k : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) : Zicnica m₁ m₂ g α k
    (m₂ * (g - (m₂ * g - m₁ * g * sin α - k * m₁ * g * cos α) / (m₁ + m₂)))
    ((m₂ * g - m₁ * g * sin α - k * m₁ * g * cos α) / (m₁ + m₂)) := by
  rw [zicnica_iff]
  constructor
  · field_simp; ring
  · ring

/-- Primer 2: 2. Newtonov zakon za utež in za zaboj, ki drsi navzgor (normalna sila iz pravokotnega ravnovesja, trenje kaže navzdol).
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-obrazec
besedilo: »$m_2 g - F_\mathrm{v} = m_2 a$ in $F_\mathrm{v} - m_1 g\sin\alpha - k_\mathrm{tr} m_1 g\cos\alpha = m_1 a$« -/
theorem primer2_obrazec (m₁ m₂ g α k T a : ℝ) (h : Zicnica m₁ m₂ g α k T a) :
    m₂ * g - T = m₂ * a ∧ T - m₁ * g * sin α - k * m₁ * g * cos α = m₁ * a := ((zicnica_iff _ _ _ _ _ _ _).mp h).symm

example := primer2_obrazec 1 1 _ _ _ _ _ (zicnica_obstaja 1 1 1 one_pos one_pos)

/-- Primer 2: sile v N na dve decimalki; teža uteži je večja od vsote sil, ki nasprotujeta.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-smer
besedilo: »Smer: utež vleče s silo $m_2 g = 29{,}43\,\mathrm{N}$. Zaboju vzdolž pobočja nasprotujeta $m_1 g\sin\alpha = 19{,}62\,\mathrm{N}$ in trenje $k_\mathrm{tr} m_1 g\cos\alpha \approx 6{,}80\,\mathrm{N}$, skupaj $26{,}42\,\mathrm{N}$. Utež je močnejša, zato gre zaboj navzgor in trenje nanj kaže navzdol.« -/
theorem primer2_smer : 3.0 * 9.81 = (29.43 : ℝ) ∧ 4.0 * 9.81 * sin (st 30) = 19.62 ∧
    |0.20 * 4.0 * 9.81 * cos (st 30) - 6.80| < 0.005 ∧
    |4.0 * 9.81 * sin (st 30) + 0.20 * 4.0 * 9.81 * cos (st 30) - 26.42| < 0.005 ∧
    4.0 * 9.81 * sin (st 30) + 0.20 * 4.0 * 9.81 * cos (st 30) < 3.0 * 9.81 := by
  obtain ⟨-, -, k1, k2⟩ := koreni
  rw [st30.1, sin_pi_div_six, cos_pi_div_six]
  refine ⟨by norm_num, by norm_num, ?_, ?_, by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 2: vsota enačb nima sile vrvi; vrednost v N na dve decimalki.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-sestevek
besedilo: »Enačbi seštejemo, sila vrvi se odšteje: $(m_1 + m_2)\,a = 29{,}43\,\mathrm{N} - 26{,}42\,\mathrm{N} = 3{,}01\,\mathrm{N}$.« -/
theorem primer2_sestevek (T a : ℝ) (h : Zicnica 4.0 3.0 9.81 (st 30) 0.20 T a) :
    (4.0 + 3.0) * a = 3.0 * 9.81 - (4.0 * 9.81 * sin (st 30) + 0.20 * 4.0 * 9.81 * cos (st 30)) ∧
      (29.43 - 26.42 : ℝ) = 3.01 ∧ |(4.0 + 3.0) * a - 3.01| < 0.005 := by
  obtain ⟨e1, e2⟩ := (zicnica_iff _ _ _ _ _ _ _).mp h
  have e : (4.0 + 3.0) * a = 3.0 * 9.81 - (4.0 * 9.81 * sin (st 30) + 0.20 * 4.0 * 9.81 * cos (st 30)) := by linarith
  refine ⟨e, by norm_num, ?_⟩
  obtain ⟨-, -, k1, k2⟩ := koreni
  rw [e, st30.1, sin_pi_div_six, cos_pi_div_six, abs_lt]; constructor <;> linarith

example := primer2_sestevek _ _ (zicnica_obstaja 9.81 (st 30) 0.20 (by norm_num) (by norm_num))

/-- Primer 2: pospešek iz zaokrožene vsote in natančno, na dve decimalki.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-pospesek
besedilo: »$a = \dfrac{3{,}01\,\mathrm{N}}{7{,}0\,\mathrm{kg}} = 0{,}43\,\mathrm{m/s^2}$.« -/
theorem primer2_pospesek (T a : ℝ) (h : Zicnica 4.0 3.0 9.81 (st 30) 0.20 T a) :
    |(3.01 / 7.0 : ℝ) - 0.43| < 0.005 ∧ |a - 0.43| < 0.005 := by
  have := abs_lt.mp (primer2_sestevek T a h).2.2
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := primer2_pospesek _ _ (zicnica_obstaja 9.81 (st 30) 0.20 (by norm_num) (by norm_num))

/-- Primer 2: sila vrvi iz enačbe za utež; z zaokroženim pospeškom točno 28,14 N, natančno na dve decimalki.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-vrv
besedilo: »Sila vrvi iz enačbe za utež: $F_\mathrm{v} = m_2\,(g - a) = 3{,}0 \cdot (9{,}81 - 0{,}43) = 28{,}14\,\mathrm{N}$.« -/
theorem primer2_vrv (T a : ℝ) (h : Zicnica 4.0 3.0 9.81 (st 30) 0.20 T a) :
    T = 3.0 * (9.81 - a) ∧ (3.0 * (9.81 - 0.43) : ℝ) = 28.14 ∧ |T - 28.14| < 0.005 := by
  have e := (zicnica_a (by norm_num) (by norm_num) h).2
  have := abs_lt.mp (primer2_sestevek T a h).2.2
  refine ⟨e, by norm_num, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer2_vrv _ _ (zicnica_obstaja 9.81 (st 30) 0.20 (by norm_num) (by norm_num))

/-- Primer 2: utež s pospeškom navzdol (a > 0) ima silo vrvi, manjšo od teže.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-kontrola
besedilo: »sila vrvi je manjša od teže uteži, kot mora biti pri uteži, ki pospešeno pada.« -/
theorem primer2_kontrola (m₁ m₂ g α k T a : ℝ) (h2 : 0 < m₂) (ha : 0 < a) (h : Zicnica m₁ m₂ g α k T a) : T < m₂ * g :=
  ((utez_pada m₂ g T a h2 h.2).1 ha).2

example := primer2_kontrola 1 1 2 0 0 1 1 one_pos one_pos ((zicnica_iff _ _ _ _ _ _ _).mpr (by norm_num))

/-- Primer 2: pospešek na dve decimalki, sila vrvi na cel newton.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-odgovor
besedilo: »sistem pospešuje z $0{,}43\,\mathrm{m/s^2}$, sila vrvi je približno $28\,\mathrm{N}$.« -/
theorem primer2_odgovor (T a : ℝ) (h : Zicnica 4.0 3.0 9.81 (st 30) 0.20 T a) : |a - 0.43| < 0.005 ∧ |T - 28| < 0.5 := by
  have := abs_lt.mp (primer2_vrv T a h).2.2
  exact ⟨(primer2_pospesek T a h).2, by rw [abs_lt]; constructor <;> linarith⟩

example := primer2_odgovor _ _ (zicnica_obstaja 9.81 (st 30) 0.20 (by norm_num) (by norm_num))

/-- Zaboj miruje, vrv ga vleče s težo uteži m₂g; lepenje F (|F| ≤ k·N) lahko kaže navzgor ali navzdol. Mirovanje je mogoče natanko med mejama; pri 4,0 kg, 30° in 0,25 sta meji 1,13 kg in 2,87 kg (na dve decimalki), 3,0 kg je nad zgornjo.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer2-razsiritev
besedilo: »Lepenje lahko kaže po pobočju navzgor (lahka utež, zaboj bi zdrsnil navzdol) ali navzdol (težka utež, zaboj bi speljal navzgor), zato dobiš dve meji: $m_1(\sin\alpha - k_\mathrm{l}\cos\alpha) \le m_2 \le m_1(\sin\alpha + k_\mathrm{l}\cos\alpha)$, torej od $1{,}13\,\mathrm{kg}$ do $2{,}87\,\mathrm{kg}$. Utež s $3{,}0\,\mathrm{kg}$ je nad zgornjo mejo, zato zaboj res spelje navzgor.« -/
theorem primer2_razsiritev :
    (∀ m₁ m₂ g α k : ℝ, 0 < g → ((∃ N F, |F| ≤ k * N ∧ teza m₁ g + N • ven α + (F - m₂ * g) • dol α = (0 : ℝ) • dol α) ↔
        m₁ * (sin α - k * cos α) ≤ m₂ ∧ m₂ ≤ m₁ * (sin α + k * cos α))) ∧
      |4.0 * (sin (st 30) - 0.25 * cos (st 30)) - 1.13| < 0.005 ∧
      |4.0 * (sin (st 30) + 0.25 * cos (st 30)) - 2.87| < 0.005 ∧ 4.0 * (sin (st 30) + 0.25 * cos (st 30)) < 3.0 := by
  refine ⟨fun m₁ m₂ g α k hg => ?_, ?_⟩
  · have e : (∃ N F, |F| ≤ k * N ∧ teza m₁ g + N • ven α + (F - m₂ * g) • dol α = (0 : ℝ) • dol α) ↔
        |m₂ * g - m₁ * g * sin α| ≤ k * (m₁ * g * cos α) := by
      constructor
      · rintro ⟨N, F, hF, h⟩
        obtain ⟨rfl, h2⟩ := (razstavi _ _ _ _ _ _).mp h
        rwa [show m₂ * g - m₁ * g * sin α = F by linarith]
      · intro h
        exact ⟨_, _, h, (razstavi _ _ _ _ _ _).mpr ⟨rfl, by ring⟩⟩
    rw [e, abs_le]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨le_of_mul_le_mul_right (by linarith) hg, le_of_mul_le_mul_right (by linarith) hg⟩
    · rintro ⟨h1, h2⟩
      have h1' := mul_le_mul_of_nonneg_right h1 hg.le
      have h2' := mul_le_mul_of_nonneg_right h2 hg.le
      constructor <;> linarith
  · obtain ⟨-, -, k1, k2⟩ := koreni
    rw [st30.1, sin_pi_div_six, cos_pi_div_six]
    refine ⟨?_, ?_, by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := primer2_razsiritev.1 4 2 9.81 0 0.25 (by norm_num)

/-! ## Primer 3 -/

/-- Enakomerno pojemajoče gibanje do mirovanja.
pomozno -/
theorem ustavljanje {v a s t : ℝ} (h1 : v - a * t = 0) (h2 : s = v * t - a * t ^ 2 / 2) : v ^ 2 = 2 * a * s := by
  have e : v = a * t := by linarith
  rw [h2, e]; ring

/-- Primer 3: avto drsi navzdol, pojemek je nasprotna vrednost pospeška po klancu; ustavi se v času t (v₀ − at = 0) na poti s = v₀t − at²/2.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer3-obrazec
besedilo: »Pojemek $a = g\,(k_\mathrm{tr}\cos\alpha - \sin\alpha)$, nato $v_0^2 = 2as$« -/
theorem primer3_obrazec (m g α k N a v s t : ℝ) (hm : 0 < m) (h : Klanec m g α N (-(k * N)) (-a)) (h1 : v - a * t = 0)
    (h2 : s = v * t - a * t ^ 2 / 2) : a = g * (k * cos α - sin α) ∧ v ^ 2 = 2 * a * s :=
  ⟨by linarith [drsenje hm h], ustavljanje h1 h2⟩

example := primer3_obrazec 1 1 0 1 1 1 1 0.5 1 one_pos ((klanec_iff _ _ _ _ _ _).mpr (by simp)) (by norm_num) (by norm_num)

/-- Sinus in kosinus kota s tangensom 0,12.
pomozno -/
theorem kot12 : 0.11914 < sin (arctan 0.12) ∧ sin (arctan 0.12) < 0.11915 ∧ 0.99287 < cos (arctan 0.12) ∧
    cos (arctan 0.12) < 0.99288 := by
  have h1 : (1.007172 : ℝ) < √(1 + 0.12 ^ 2) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(1 + 0.12 ^ 2) < (1.007175 : ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have h0 : 0 < √(1 + 0.12 ^ 2 : ℝ) := by linarith
  rw [Real.sin_arctan, Real.cos_arctan, lt_div_iff₀ h0, div_lt_iff₀ h0, lt_div_iff₀ h0, div_lt_iff₀ h0]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- Primer 3: kot v stopinjah na dve decimalki, sinus in kosinus na štiri.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer3-kot
besedilo: »Kot iz naklona: $\alpha = \arctan 0{,}12 \approx 6{,}84^\circ$, zato $\sin\alpha \approx 0{,}1191$ in $\cos\alpha \approx 0{,}9929$.« -/
theorem primer3_kot : |arctan 0.12 * 180 / π - 6.84| < 0.005 ∧ |sin (arctan 0.12) - 0.1191| < 0.0001 / 2 ∧
    |cos (arctan 0.12) - 0.9929| < 0.0001 / 2 := by
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  obtain ⟨s1, s2, c1, c2⟩ := kot12
  have h0 : 0 ≤ arctan 0.12 := Real.arctan_nonneg.mpr (by norm_num)
  have ht : tan (arctan 0.12) = 0.12 := Real.tan_arctan _
  have a1 : tan (st 6.835) < tan (arctan 0.12) := by
    rw [ht]
    exact (tan_meje 0.119293 0.119294 0 0.12 (by norm_num) (by unfold st; linarith) (by unfold st; linarith) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)).2
  have a2 : tan (arctan 0.12) < tan (st 6.845) := by
    rw [ht]
    exact (tan_meje 0.119467 0.119468 0.12 1 (by norm_num) (by unfold st; linarith) (by unfold st; linarith) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)).1
  have b1 := kot_iz_tan h0 (by unfold st; linarith) a1
  have b2 := kot_iz_tan (by unfold st; positivity) (Real.arctan_lt_pi_div_two _) a2
  unfold st at b1 b2
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
  have e : arctan 0.12 * 180 / π - 6.84 = (arctan 0.12 * 180 - 6.84 * π) / π := by field_simp
  rw [e, abs_lt, lt_div_iff₀ Real.pi_pos, div_lt_iff₀ Real.pi_pos]
  constructor <;> linarith

/-- Primer 3: pojemek z zaokroženimi vrednostmi in natančno, na dve decimalki, ne glede na maso avta.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer3-pojemek
besedilo: »Pojemek je razlika: $a = 9{,}81 \cdot (0{,}70 \cdot 0{,}9929 - 0{,}1191) \approx 5{,}65\,\mathrm{m/s^2}$.« -/
theorem primer3_pojemek (m N a : ℝ) (hm : 0 < m) (h : Klanec m 9.81 (arctan 0.12) N (-(0.70 * N)) (-a)) :
    |(9.81 * (0.70 * 0.9929 - 0.1191) : ℝ) - 5.65| < 0.005 ∧ |a - 5.65| < 0.005 := by
  obtain ⟨s1, s2, c1, c2⟩ := kot12
  have e := drsenje hm h
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := primer3_pojemek 1000 _ (-(9.81 * (sin (arctan 0.12) - 0.70 * cos (arctan 0.12)))) (by norm_num)
  (by rw [neg_neg]; exact drsenje_obstaja 1000 9.81 (arctan 0.12) 0.70)

/-- Primer 3: v(t) = v₀ − at je v času ustavitve 0, pot je s = v₀t − at²/2.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer3-pot
besedilo: »velja $v_0^2 = 2as$.« -/
theorem primer3_pot (v a s t : ℝ) (h1 : v - a * t = 0) (h2 : s = v * t - a * t ^ 2 / 2) : v ^ 2 = 2 * a * s := ustavljanje h1 h2

example := primer3_pot 2 1 2 2 (by norm_num) (by norm_num)

/-- Primer 3: začetna hitrost v m/s na eno decimalko in v km/h (faktor 3,6) na celo število; ista sled na ravni cesti (α = 0) pomeni večjo hitrost in večji pojemek.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#primer3-hitrost
besedilo: »$v_0 = \sqrt{2 \cdot 5{,}65\,\mathrm{m/s^2} \cdot 40\,\mathrm{m}} \approx 21{,}3\,\mathrm{m/s} \approx 77\,\mathrm{km/h}$. Na ravni cesti bi enaka sled pomenila $\sqrt{2 \cdot 0{,}70 \cdot 9{,}81 \cdot 40} \approx 23{,}4\,\mathrm{m/s}$: navzdol se avto ustavlja počasneje.« -/
theorem primer3_hitrost (m N a : ℝ) (hm : 0 < m) (h : Klanec m 9.81 0 N (-(0.70 * N)) (-a)) :
    |√(2 * 5.65 * 40) - 21.3| < 0.05 ∧ |3.6 * √(2 * 5.65 * 40) - 77| < 0.5 ∧ √(2 * a * 40) = √(2 * 0.70 * 9.81 * 40) ∧
      |√(2 * 0.70 * 9.81 * 40) - 23.4| < 0.05 ∧ √(2 * 5.65 * 40) < √(2 * 0.70 * 9.81 * 40) ∧ 5.65 < a := by
  have e := drsenje hm h
  rw [sin_zero, cos_zero] at e
  have e' : a = 0.70 * 9.81 := by linarith
  have h1 : (21.26 : ℝ) < √(2 * 5.65 * 40) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(2 * 5.65 * 40) < (21.27 : ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have h3 : (23.43 : ℝ) < √(2 * 0.70 * 9.81 * 40) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h4 : √(2 * 0.70 * 9.81 * 40) < (23.44 : ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨?_, ?_, by rw [e', ← mul_assoc], ?_, by linarith, by rw [e']; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := primer3_hitrost 1 _ (-(9.81 * (sin 0 - 0.70 * cos 0))) one_pos (by rw [neg_neg]; exact drsenje_obstaja 1 9.81 0 0.70)

/-! ## Pogoste napake in povzetek -/

/-- Pri naklonu med 0° in 90° je normalna sila manjša od teže.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#napaka-normalna
besedilo: »Na klancu je $F_\mathrm{N} = mg\cos\alpha$, ne $mg$.« -/
theorem napaka_normalna (m g α N F a : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 < α) (h1 : α < π / 2) (h : Klanec m g α N F a) :
    N = m * g * cos α ∧ N < m * g := by
  have e := normalna_sila _ _ _ _ _ _ h
  have hc : cos α < 1 := by
    rw [← cos_zero]; exact cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl h1.le h0
  exact ⟨e, by rw [e]; exact mul_lt_of_lt_one_right (by positivity) hc⟩

example := napaka_normalna 1 1 1 _ _ _ one_pos one_pos one_pos (by linarith [Real.pi_gt_three]) (drsenje_obstaja 1 1 1 1)

/-- Mirujoče telo (a = 0): vsota sil je nič natanko pri eni sili lepenja, ki je pri tan α < k strogo pod največjo možno k·N.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#napaka-lepenje
besedilo: »To je le največja možna vrednost. Mirujoče telo dobi natanko toliko lepenja, da je vsota sil nič.« -/
theorem napaka_lepenje (m g α k N F : ℝ) (hm : 0 < m) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) (h : Klanec m g α N F 0) :
    teza m g + N • ven α + F • dol α = 0 ∧ F = -(m * g * sin α) ∧ (|F| ≤ k * N ↔ tan α ≤ k) ∧ (tan α < k → |F| < k * N) := by
  obtain ⟨h2, h3⟩ := (klanec_iff _ _ _ _ _ _).mp h
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], h1⟩
  have hs : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith)
  have e : F = -(m * g * sin α) := by linarith
  have e2 : |F| = m * g * sin α := by rw [e, abs_neg, abs_of_nonneg (by positivity)]
  refine ⟨by unfold Klanec at h; rw [h]; simp, e, by rw [e2, h2]; exact pogoj_lepenja m g α k hm hg hc, fun hk => ?_⟩
  rw [tan_eq_sin_div_cos, div_lt_iff₀ hc] at hk
  have := mul_lt_mul_of_pos_left hk (show 0 < m * g by positivity)
  rw [e2, h2]; linarith

example := (napaka_lepenje 1 1 (Real.pi / 6) 1 _ (-(1 * 1 * sin (Real.pi / 6))) one_pos one_pos (by positivity) (by linarith [Real.pi_pos])
  ((klanec_iff _ _ _ _ _ _).mpr ⟨rfl, by ring⟩)).2.2.2 (by
    rw [Real.tan_pi_div_six, div_lt_one (by positivity)]; exact Real.lt_sqrt_of_sq_lt (by norm_num))

/-- Utež na vrvi s pospeškom a navzdol.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#napaka-vrv
besedilo: »Velja samo v ravnovesju. Ko utež pospešuje navzdol, je $F_\mathrm{v} = m(g - a)$, torej manj.« -/
theorem napaka_vrv (m g T a : ℝ) (hm : 0 < m) (h : m * g - T = m * a) :
    (T = m * g ↔ a = 0) ∧ T = m * (g - a) ∧ (0 < a → T < m * g) :=
  ⟨(utez_pada m g T a hm h).2, by linarith, fun ha => ((utez_pada m g T a hm h).1 ha).2⟩

example := napaka_vrv 1 10 8 2 one_pos (by norm_num)

/-- Dve telesi z različnima masama in istim koeficientom: obmirujeta pri istih naklonih, pri drsenju imata enak pospešek.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#napaka-masa
besedilo: »Pri klancu se masa pokrajša: mejni kot in pospešek sta za vsa telesa z istim koeficientom enaka.« -/
theorem napaka_masa (m m' g k : ℝ) (hm : 0 < m) (hm' : 0 < m') (hg : 0 < g) :
    (∀ α, 0 ≤ α → α < π / 2 → (Obmiruje m g α k ↔ Obmiruje m' g α k)) ∧
      ∀ α N N' a a' : ℝ, Klanec m g α N (-(k * N)) a → Klanec m' g α N' (-(k * N')) a' → a = a' :=
  ⟨fun α h0 h1 => by rw [obmiruje_iff hm hg h0 h1, obmiruje_iff hm' hg h0 h1],
    fun α N N' a a' h h' => by rw [drsenje hm h, drsenje hm' h']⟩

example := (napaka_masa 1 2 1 1 one_pos two_pos one_pos).2 1 _ _ _ _ (drsenje_obstaja 1 1 1 1) (drsenje_obstaja 2 1 1 1)

/-- Brez drugih pravokotnih sil: normalna sila in razstavljena teža.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#povzetek-klanec
besedilo: »Na klancu: $F_\mathrm{N} = mg\cos\alpha$, komponenta teže vzdolž klanca $mg\sin\alpha$ (če ni drugih pravokotnih sil).« -/
theorem povzetek_klanec (m g α N F a : ℝ) (h : Klanec m g α N F a) : N = m * g * cos α ∧
    teza m g ⬝ᵥ dol α = m * g * sin α := by
  refine ⟨normalna_sila _ _ _ _ _ _ h, ?_⟩
  simp [teza, dol, dotProduct, Fin.sum_univ_two]

example := povzetek_klanec 1 1 1 _ _ _ (drsenje_obstaja 1 1 1 1)

/-- Pogoj mirovanja je isti za vse mase.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#povzetek-mirovanje
besedilo: »Telo na klancu miruje, če je $\tan\alpha \le k_\mathrm{l}$; masa ni pomembna.« -/
theorem povzetek_mirovanje (g α k : ℝ) (hg : 0 < g) (h0 : 0 ≤ α) (h1 : α < π / 2) :
    ∀ m : ℝ, 0 < m → (Obmiruje m g α k ↔ tan α ≤ k) := fun _ hm => obmiruje_iff hm hg h0 h1

example := povzetek_mirovanje 1 0 1 one_pos le_rfl (by positivity) 1 one_pos

/-- Pospešek pri drsenju navzdol (trenje navzgor) in pojemek pri drsenju navzgor (trenje navzdol).
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#povzetek-drsenje
besedilo: »Drsenje navzdol: $a = g\,(\sin\alpha - k_\mathrm{tr}\cos\alpha)$; navzgor je pojemek $g\,(\sin\alpha + k_\mathrm{tr}\cos\alpha)$.« -/
theorem povzetek_drsenje (m g α k N : ℝ) (hm : 0 < m) :
    (∀ a, Klanec m g α N (-(k * N)) a → a = g * (sin α - k * cos α)) ∧
      ∀ a, Klanec m g α N (k * N) a → a = g * (sin α + k * cos α) := by
  refine ⟨fun a h => drsenje hm h, fun a h => ?_⟩
  obtain ⟨h1, h2⟩ := (klanec_iff _ _ _ _ _ _).mp h
  rw [h1] at h2
  exact mul_left_cancel₀ hm.ne' (by linarith)

example := (povzetek_drsenje 1 1 1 1 _ one_pos).1 _ (drsenje_obstaja 1 1 1 1)

/-! ## Drugače -/

/-- Težja knjiga (M > m) ima večjo komponento teže in večjo mejo lepenja, obe v razmerju mas; zdrsne se natanko tedaj, ko tan α preseže k.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#knjiga-zvezek
besedilo: »Zakaj? Težja knjiga bolj vleče navzdol, a tudi močneje pritiska na ploščo, zato jo lepenje močneje drži. Oboje raste z maso enako hitro. Odloča le razmerje: kdaj $\tan\alpha$ preseže $k_\mathrm{l}$.« -/
theorem knjiga_zvezek (M m g α k : ℝ) (hm : 0 < m) (hM : m < M) (hg : 0 < g) (hk : 0 < k) (h0 : 0 < α) (h1 : α < π / 2) :
    m * g * sin α < M * g * sin α ∧ k * (m * g * cos α) < k * (M * g * cos α) ∧
      M * g * sin α = M / m * (m * g * sin α) ∧ k * (M * g * cos α) = M / m * (k * (m * g * cos α)) ∧
      (¬Obmiruje M g α k ↔ k < tan α) ∧ (¬Obmiruje m g α k ↔ k < tan α) := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], h1⟩
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  refine ⟨?_, ?_, by field_simp, by field_simp, ?_, ?_⟩
  · exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right hM hg) hs
  · exact mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right hM hg) hc) hk
  · rw [obmiruje_iff (hm.trans hM) hg h0.le h1, not_le]
  · rw [obmiruje_iff hm hg h0.le h1, not_le]

example := knjiga_zvezek 2 1 1 1 1 one_pos one_lt_two one_pos one_pos one_pos (by linarith [Real.pi_gt_three])

/-- Nahrbtnik pospešuje navzgor (a > 0): sila vrvi preseže težo za ma.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#nahrbtnik
besedilo: »sila vrvi je takrat večja od teže nahrbtnika, ker ga mora tudi pospešiti.« -/
theorem nahrbtnik (m g T a : ℝ) (hm : 0 < m) (ha : 0 < a) (h : T - m * g = m * a) : m * g < T ∧ T = m * g + m * a :=
  ⟨by linarith [mul_pos hm ha], by linarith⟩

example := nahrbtnik 1 10 12 2 one_pos two_pos (by norm_num)

/-- Kvader 2,0 kg: velikost teže v N.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kvader-teza
besedilo: »Teža: $F_\mathrm{g} = 2{,}0 \cdot 9{,}81 = 19{,}62\,\mathrm{N}$.« -/
theorem kvader_teza : 2.0 * 9.81 = (19.62 : ℝ) := by norm_num

/-- Kvader: komponenta teže vzdolž klanca 30°.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kvader-vzdolz
besedilo: »Vzdolž klanca: $19{,}62 \cdot \sin 30^\circ = 19{,}62 \cdot 0{,}5 = 9{,}81\,\mathrm{N}$.« -/
theorem kvader_vzdolz : 19.62 * sin (st 30) = 19.62 * 0.5 ∧ 19.62 * sin (st 30) = 9.81 := by
  rw [st30.1, sin_pi_div_six]; norm_num

/-- Kvader: normalna sila v N na dve decimalki; cos 30° na tri decimalke.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kvader-pravokotno
besedilo: »Pravokotno: $F_\mathrm{N} = 19{,}62 \cdot \cos 30^\circ \approx 19{,}62 \cdot 0{,}866 \approx 16{,}99\,\mathrm{N}$.« -/
theorem kvader_pravokotno (N F a : ℝ) (h : Klanec 2.0 9.81 (st 30) N F a) :
    N = 19.62 * cos (st 30) ∧ |cos (st 30) - 0.866| < 0.0005 ∧ |(19.62 * 0.866 : ℝ) - 16.99| < 0.005 ∧ |N - 16.99| < 0.005 := by
  have e : N = 19.62 * cos (st 30) := by rw [normalna_sila _ _ _ _ _ _ h]; norm_num
  obtain ⟨-, -, k1, k2⟩ := koreni
  rw [e, st30.1, cos_pi_div_six]
  refine ⟨rfl, ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := kvader_pravokotno _ _ _ (drsenje_obstaja 2.0 9.81 (st 30) 0.4)

/-- Kvader: največje lepenje v N na dve decimalki je manjše od 9,81 N, zato telo ne more obmirovati.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kvader-lepenje
besedilo: »Največje lepenje: $0{,}5 \cdot 16{,}99 \approx 8{,}50\,\mathrm{N}$. To je manj kot $9{,}81\,\mathrm{N}$, zato kvader zdrsne.« -/
theorem kvader_lepenje (N F a : ℝ) (h : Klanec 2.0 9.81 (st 30) N F a) :
    |(0.5 * 16.99 : ℝ) - 8.50| ≤ 0.005 ∧ |0.5 * N - 8.50| < 0.005 ∧ 0.5 * N < 9.81 ∧ ¬Obmiruje 2.0 9.81 (st 30) 0.5 := by
  obtain ⟨-, -, k1, k2⟩ := koreni
  have e := (kvader_pravokotno N F a h).1
  rw [st30.1, cos_pi_div_six] at e
  refine ⟨by norm_num [abs_le], by rw [abs_lt]; constructor <;> linarith, by linarith, ?_⟩
  rintro ⟨N', F', hF, h'⟩
  obtain ⟨n1, n2⟩ := (klanec_iff _ _ _ _ _ _).mp h'
  rw [st30.1, cos_pi_div_six] at n1
  rw [st30.1, sin_pi_div_six] at n2
  have := (abs_le.mp hF).1
  linarith

example := kvader_lepenje _ _ _ (drsenje_obstaja 2.0 9.81 (st 30) 0.4)

/-- Kvader: trenje v N na dve decimalki.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kvader-trenje
besedilo: »Trenje med drsenjem: $0{,}4 \cdot 16{,}99 \approx 6{,}80\,\mathrm{N}$.« -/
theorem kvader_trenje (N F a : ℝ) (h : Klanec 2.0 9.81 (st 30) N F a) :
    |(0.4 * 16.99 : ℝ) - 6.80| < 0.005 ∧ |0.4 * N - 6.80| < 0.005 := by
  have := abs_lt.mp (kvader_pravokotno N F a h).2.2.2
  obtain ⟨-, -, k1, k2⟩ := koreni
  have e := (kvader_pravokotno N F a h).1
  rw [st30.1, cos_pi_div_six] at e
  exact ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith⟩

example := kvader_trenje _ _ _ (drsenje_obstaja 2.0 9.81 (st 30) 0.4)

/-- Kvader: rezultanta v N in pospešek, na dve decimalki.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kvader-rezultanta
besedilo: »Rezultanta: $9{,}81 - 6{,}80 = 3{,}01\,\mathrm{N}$, pospešek $3{,}01 / 2{,}0 \approx 1{,}51\,\mathrm{m/s^2}$.« -/
theorem kvader_rezultanta (N a : ℝ) (h : Klanec 2.0 9.81 (st 30) N (-(0.4 * N)) a) :
    (9.81 - 6.80 : ℝ) = 3.01 ∧ |2.0 * a - 3.01| < 0.005 ∧ |(3.01 / 2.0 : ℝ) - 1.51| ≤ 0.005 ∧ |a - 1.51| < 0.005 := by
  obtain ⟨-, -, k1, k2⟩ := koreni
  have e := drsenje (by norm_num) h
  rw [st30.1, sin_pi_div_six, cos_pi_div_six] at e
  refine ⟨by norm_num, ?_, by norm_num [abs_le], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := kvader_rezultanta _ _ (drsenje_obstaja 2.0 9.81 (st 30) 0.4)

/-- Kvader: obrazec za pospešek z zaokroženim kosinusom, na dve decimalki.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kvader-kontrola
besedilo: »$9{,}81 \cdot (0{,}5 - 0{,}4 \cdot 0{,}866) \approx 1{,}51\,\mathrm{m/s^2}$.« -/
theorem kvader_kontrola : |(9.81 * (0.5 - 0.4 * 0.866) : ℝ) - 1.51| < 0.005 := by norm_num [abs_lt]

/-! ## Preveri se -/

/-- k·mg·cos α je največja možna sila lepenja (N = mg·cos α); mirujoče telo potrebuje silo mg·sin α navzgor.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-najvecja
besedilo: »To je največja možna sila lepenja. Mirujoč kovček potrebuje le toliko, da uravnovesi komponento teže vzdolž rampe.« -/
theorem kviz_najvecja (m g α k N F : ℝ) (hF : |F| ≤ k * N) (h : Klanec m g α N F 0) :
    |F| ≤ k * (m * g * cos α) ∧ -F = m * g * sin α := by
  obtain ⟨h1, h2⟩ := (klanec_iff _ _ _ _ _ _).mp h
  exact ⟨by rw [← h1]; exact hF, by linarith⟩

example := kviz_najvecja 1 1 (Real.pi / 4) 1 _ (-(1 * 1 * sin (Real.pi / 4)))
  (by rw [Real.sin_pi_div_four, Real.cos_pi_div_four, abs_neg, abs_of_nonneg (by positivity)]; linarith)
  ((klanec_iff _ _ _ _ _ _).mpr ⟨rfl, by ring⟩)

/-- Mirovanje: vsota sil vzdolž rampe je nič, sila lepenja je −mg·sin α v smeri navzdol, torej navzgor po rampi.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-lepenje
besedilo: »Kovček miruje, zato je vsota sil vzdolž rampe nič: lepenje je enako $mg\sin\alpha$ in kaže navzgor po rampi.« -/
theorem kviz_lepenje (m g α N F : ℝ) (h : Klanec m g α N F 0) :
    m * g * sin α + F = 0 ∧ F • dol α = (m * g * sin α) • -dol α := by
  have h2 := ((klanec_iff _ _ _ _ _ _).mp h).2
  rw [mul_zero] at h2
  refine ⟨h2, ?_⟩
  rw [show F = -(m * g * sin α) by linarith, neg_smul, smul_neg]

example := kviz_lepenje 1 1 1 _ (-(1 * 1 * sin 1)) ((klanec_iff _ _ _ _ _ _).mpr ⟨rfl, by ring⟩)

/-- Pospeški štirih teles (30° brez trenja; 45° in 0,5; 30° in 0,2; 20° in 0,1) na dve decimalki, padajoče; drugi (strm, veliko trenje) je hitrejši od četrtega (položen, malo trenja).
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-pospeski
besedilo: »Po $a = g\,(\sin\alpha - k_\mathrm{tr}\cos\alpha)$ dobiš $4{,}91$; $3{,}47$; $3{,}21$ in $2{,}43\,\mathrm{m/s^2}$. Strm klanec z velikim trenjem je lahko hitrejši od položnega z majhnim.« -/
theorem kviz_pospeski (m N₁ N₂ N₃ N₄ a₁ a₂ a₃ a₄ : ℝ) (hm : 0 < m) (h1 : Klanec m 9.81 (st 30) N₁ (-(0 * N₁)) a₁)
    (h2 : Klanec m 9.81 (st 45) N₂ (-(0.5 * N₂)) a₂) (h3 : Klanec m 9.81 (st 30) N₃ (-(0.2 * N₃)) a₃)
    (h4 : Klanec m 9.81 (st 20) N₄ (-(0.1 * N₄)) a₄) :
    |a₁ - 4.91| ≤ 0.005 ∧ |a₂ - 3.47| < 0.005 ∧ |a₃ - 3.21| < 0.005 ∧ |a₄ - 2.43| < 0.005 ∧ a₁ > a₂ ∧ a₂ > a₃ ∧ a₃ > a₄ := by
  have e1 := drsenje hm h1
  have e2 := drsenje hm h2
  have e3 := drsenje hm h3
  have e4 := drsenje hm h4
  rw [st30.1, sin_pi_div_six, cos_pi_div_six] at e1 e3
  rw [st30.2, sin_pi_div_four, cos_pi_div_four] at e2
  obtain ⟨s1, s2, c1, c2⟩ := kot20
  obtain ⟨j1, j2, k1, k2⟩ := koreni
  refine ⟨by rw [abs_le]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith,
    by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by linarith, by linarith, by linarith⟩

example := kviz_pospeski 1 _ _ _ _ _ _ _ _ one_pos (drsenje_obstaja 1 9.81 (st 30) 0) (drsenje_obstaja 1 9.81 (st 45) 0.5)
  (drsenje_obstaja 1 9.81 (st 30) 0.2) (drsenje_obstaja 1 9.81 (st 20) 0.1)

/-- Zaboj na klancu z utežjo: rezultanta sil je pri c-kratnih masah c-krat večja, pospešek F/(m₁ + m₂) pa enak (c = 2 za podvojitev).
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-dvojni-masi
besedilo: »Vse sile (teži, normalna sila, trenje) so sorazmerne z masami, zato se v $a = \dfrac{F}{m_1 + m_2}$ faktor 2 pokrajša.« -/
theorem kviz_dvojni_masi (m₁ m₂ g α k T T' a a' : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : Zicnica m₁ m₂ g α k T a)
    (h' : Zicnica (2 * m₁) (2 * m₂) g α k T' a') :
    (∀ c : ℝ, c * m₂ * g - c * m₁ * g * sin α - k * (c * m₁) * g * cos α = c * (m₂ * g - m₁ * g * sin α - k * m₁ * g * cos α)) ∧
      a = (m₂ * g - m₁ * g * sin α - k * m₁ * g * cos α) / (m₁ + m₂) ∧ a' = a := by
  refine ⟨fun c => by ring, (zicnica_a h1 h2 h).1, ?_⟩
  rw [(zicnica_a h1 h2 h).1, (zicnica_a (by positivity) (by positivity) h').1]
  field_simp

example := kviz_dvojni_masi 1 1 1 1 1 _ _ _ _ one_pos one_pos (zicnica_obstaja 1 1 1 one_pos one_pos)
  (zicnica_obstaja 1 1 1 (by norm_num) (by norm_num))

/-- Miza je klanec z α = 0, m₁ = 2,0 kg, m₂ = 1,0 kg: brez trenja bi bil pospešek 9,81/3 = 3,27, kar ni pravi; trenje je 4,905 N ≈ 4,91 N.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-brez-trenja
besedilo: »Pozabil si na trenje: $9{,}81 / 3$. Trenje na kvadru je $0{,}25 \cdot 2{,}0 \cdot 9{,}81 \approx 4{,}91\,\mathrm{N}$.« -/
theorem kviz_brez_trenja (T a : ℝ) (h : Zicnica 2.0 1.0 9.81 0 0.25 T a) (T' a' : ℝ) (h' : Zicnica 2.0 1.0 9.81 0 0 T' a') :
    a' = 9.81 / 3 ∧ (9.81 / 3 : ℝ) = 3.27 ∧ a ≠ a' ∧ |(0.25 * 2.0 * 9.81 : ℝ) - 4.91| ≤ 0.005 := by
  have e := (zicnica_a (by norm_num) (by norm_num) h).1
  have e' := (zicnica_a (by norm_num) (by norm_num) h').1
  rw [sin_zero, cos_zero] at e e'
  norm_num at e e'
  subst e e'
  norm_num [abs_le]

example := kviz_brez_trenja _ _ (zicnica_obstaja 9.81 0 0.25 (by norm_num) (by norm_num)) _ _ (zicnica_obstaja 9.81 0 0 (by norm_num) (by norm_num))

/-- Rezultanta 4,905 N, deljena le z 1,0 kg, da napačnih 4,91; pospešujeta obe telesi, skupaj 3,0 kg.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-samo-utez
besedilo: »Rezultanto si delil le z maso uteži. Pospešiti je treba obe telesi, skupaj $3{,}0\,\mathrm{kg}$.« -/
theorem kviz_samo_utez (T a : ℝ) (h : Zicnica 2.0 1.0 9.81 0 0.25 T a) :
    |((1.0 * 9.81 - 0.25 * 2.0 * 9.81) / 1.0 : ℝ) - 4.91| ≤ 0.005 ∧ (2.0 + 1.0 : ℝ) = 3.0 ∧
      3.0 * a = 1.0 * 9.81 - 0.25 * 2.0 * 9.81 ∧ a ≠ (1.0 * 9.81 - 0.25 * 2.0 * 9.81) / 1.0 := by
  have e := (zicnica_a (by norm_num) (by norm_num) h).1
  rw [sin_zero, cos_zero] at e
  norm_num at e
  subst e
  norm_num [abs_le]

example := kviz_samo_utez _ _ (zicnica_obstaja 9.81 0 0.25 (by norm_num) (by norm_num))

/-- Kvader na vodoravni mizi (α = 0) z utežjo čez škripec: obrazec in vrednost 1,635 ≈ 1,64.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-miza
besedilo: »$a = \dfrac{m_2 g - k_\mathrm{tr} m_1 g}{m_1 + m_2} = \dfrac{9{,}81 - 4{,}905}{3{,}0} \approx 1{,}64\,\mathrm{m/s^2}$.« -/
theorem kviz_miza (T a : ℝ) (h : Zicnica 2.0 1.0 9.81 0 0.25 T a) :
    (∀ m₁ m₂ g k T a : ℝ, 0 < m₁ → 0 < m₂ → Zicnica m₁ m₂ g 0 k T a → a = (m₂ * g - k * m₁ * g) / (m₁ + m₂)) ∧
      a = (9.81 - 4.905) / 3.0 ∧ |a - 1.64| ≤ 0.005 := by
  have e : ∀ m₁ m₂ g k T a : ℝ, 0 < m₁ → 0 < m₂ → Zicnica m₁ m₂ g 0 k T a → a = (m₂ * g - k * m₁ * g) / (m₁ + m₂) := by
    intro m₁ m₂ g k T a h1 h2 h
    rw [(zicnica_a h1 h2 h).1, sin_zero, cos_zero, mul_zero, mul_one, sub_zero]
  have e' := e _ _ _ _ _ _ (by norm_num) (by norm_num) h
  refine ⟨e, by rw [e']; norm_num, by rw [e']; norm_num [abs_le]⟩

example := kviz_miza _ _ (zicnica_obstaja 9.81 0 0.25 (by norm_num) (by norm_num))

/-- Klanec z višino 3 m in vodoravno dolžino 4 m.
pomozno – skupni račun za štiri izreke o klancu 3–4–5 -/
theorem klanec345 {α : ℝ} (h0 : 0 < α) (h1 : α < π / 2) (h : 4 * tan α = 3) : sin α = 0.6 ∧ cos α = 0.8 := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], h1⟩
  have hs : sin α = 3 / 4 * cos α := by
    rw [tan_eq_sin_div_cos] at h; field_simp at h; linarith
  have hsc := sin_sq_add_cos_sq α
  rw [hs] at hsc ⊢
  have : (cos α - 4 / 5) * (cos α + 4 / 5) = 0 := by linear_combination 16 / 25 * hsc
  have := (mul_eq_zero.mp this).resolve_right (by positivity)
  constructor <;> norm_num <;> linarith

/-- Priča za klanec 3–4–5.
pomozno – kot za primere izpolnljivosti -/
theorem kot345 : 0 < arctan (3 / 4) ∧ arctan (3 / 4) < π / 2 ∧ 4 * tan (arctan (3 / 4)) = 3 :=
  ⟨Real.arctan_pos.mpr (by norm_num), Real.arctan_lt_pi_div_two _, by rw [Real.tan_arctan]; norm_num⟩

/-- Klanec 3 m : 4 m: brez trenja bi dobili 5,89; trenje pospešek zmanjša za 0,25·g·cos α.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-klanec-brez
besedilo: »To je $g\sin\alpha$ brez trenja. Trenje zmanjša pospešek za $k_\mathrm{tr}\,g\cos\alpha$.« -/
theorem kviz_klanec_brez (α : ℝ) (h0 : 0 < α) (h1 : α < π / 2) (h : 4 * tan α = 3) :
    |9.81 * sin α - 5.89| < 0.005 ∧ ∀ m N a : ℝ, 0 < m → Klanec m 9.81 α N (-(0.25 * N)) a →
      a = 9.81 * sin α - 0.25 * 9.81 * cos α ∧ a < 9.81 * sin α := by
  obtain ⟨hs, hc⟩ := klanec345 h0 h1 h
  refine ⟨by rw [hs]; norm_num [abs_lt], fun m N a hm hK => ?_⟩
  have e := drsenje hm hK
  exact ⟨by linarith, by rw [e, hs, hc]; norm_num⟩

example := (kviz_klanec_brez _ kot345.1 kot345.2.1 kot345.2.2).2 1 _ _ one_pos (drsenje_obstaja 1 9.81 (arctan (3 / 4)) 0.25)

/-- S prištetim trenjem dobimo 7,85; pri drsenju navzdol je pospešek manjši kot brez trenja.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-klanec-pristeto
besedilo: »Trenje si prištel. Pri drsenju navzdol kaže navzgor in pospešek zmanjša.« -/
theorem kviz_klanec_pristeto (α m N a : ℝ) (h0 : 0 < α) (h1 : α < π / 2) (h : 4 * tan α = 3) (hm : 0 < m)
    (hK : Klanec m 9.81 α N (-(0.25 * N)) a) :
    |9.81 * (sin α + 0.25 * cos α) - 7.85| < 0.005 ∧ a < 9.81 * sin α ∧ a ≠ 9.81 * (sin α + 0.25 * cos α) := by
  obtain ⟨hs, hc⟩ := klanec345 h0 h1 h
  rw [drsenje hm hK, hs, hc]; norm_num [abs_lt]

example := kviz_klanec_pristeto _ 1 _ _ kot345.1 kot345.2.1 kot345.2.2 one_pos (drsenje_obstaja 1 9.81 (arctan (3 / 4)) 0.25)

/-- Z zamenjanima sinusom in kosinusom dobimo 6,38; sin α = 3/5 (višina skozi poševnico).
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-klanec-zamenjava
besedilo: »Zamenjal si sinus in kosinus. Nasprotna kateta naklonskega kota je višina $3\,\mathrm{m}$.« -/
theorem kviz_klanec_zamenjava (α m N a : ℝ) (h0 : 0 < α) (h1 : α < π / 2) (h : 4 * tan α = 3) (hm : 0 < m)
    (hK : Klanec m 9.81 α N (-(0.25 * N)) a) :
    |9.81 * (cos α - 0.25 * sin α) - 6.38| < 0.005 ∧ sin α = 3 / √(3 ^ 2 + 4 ^ 2) ∧ a ≠ 9.81 * (cos α - 0.25 * sin α) := by
  obtain ⟨hs, hc⟩ := klanec345 h0 h1 h
  have h5 : √(3 ^ 2 + 4 ^ 2 : ℝ) = 5 := by
    rw [show (3 ^ 2 + 4 ^ 2 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [drsenje hm hK, hs, hc, h5]; norm_num [abs_lt]

example := kviz_klanec_zamenjava _ 1 _ _ kot345.1 kot345.2.1 kot345.2.2 one_pos (drsenje_obstaja 1 9.81 (arctan (3 / 4)) 0.25)

/-- Višina 3 m, vodoravna dolžina 4 m (tan α = 3/4): poševnica, sinus, kosinus in pospešek na dve decimalki.
trditev: FIZ-TEK-SS/newtonovi-zakoni-s-trenjem-in-klanci#kviz-klanec
besedilo: »Poševnica je $5\,\mathrm{m}$, zato $\sin\alpha = 0{,}6$ in $\cos\alpha = 0{,}8$. $a = 9{,}81 \cdot (0{,}6 - 0{,}25 \cdot 0{,}8) \approx 3{,}92\,\mathrm{m/s^2}$.« -/
theorem kviz_klanec (α m N a : ℝ) (h0 : 0 < α) (h1 : α < π / 2) (h : 4 * tan α = 3) (hm : 0 < m)
    (hK : Klanec m 9.81 α N (-(0.25 * N)) a) :
    √(3 ^ 2 + 4 ^ 2) = 5 ∧ sin α = 0.6 ∧ cos α = 0.8 ∧ a = 9.81 * (0.6 - 0.25 * 0.8) ∧ |a - 3.92| < 0.005 := by
  obtain ⟨hs, hc⟩ := klanec345 h0 h1 h
  have h5 : √(3 ^ 2 + 4 ^ 2 : ℝ) = 5 := by
    rw [show (3 ^ 2 + 4 ^ 2 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨h5, hs, hc, by rw [drsenje hm hK, hs, hc], by rw [drsenje hm hK, hs, hc]; norm_num [abs_lt]⟩

example := kviz_klanec _ 1 _ _ kot345.1 kot345.2.1 kot345.2.2 one_pos (drsenje_obstaja 1 9.81 (arctan (3 / 4)) 0.25)

end Evklid.Lekcije.FIZ_TEK_SS.NewtonoviZakoniSTrenjemInKlanci
