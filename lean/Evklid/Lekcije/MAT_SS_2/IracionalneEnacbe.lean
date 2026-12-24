/-
vir: content/lessons/MAT-SS-2/iracionalne-enacbe.md
sha256: 583fcafdb8ca8ea44804908e2113113c7e140cd80e64d3322d72185d62a02885
Model: enote (cm, kg, m²) so izpuščene; »je približno« pomeni zaokrožitev na eno decimalko (napaka < 0,05). »Koren obstaja«
pomeni, da obstaja y ≥ 0 z y² = A. Presečišče dveh krivulj je točka (x, y), ki leži na obeh grafih (`Presecisca`).
Ni v Leanu: besedila nalog, vprašanja in ponujeni odgovori, seznama simbolov in podatkov, zapisa »enačbo zapišemo v obliki
√A = B« in »zapiši pogoja« (navodili); risbe grafov in simulacija (zrcaljenje čez y = x); Mostellerjeva formula kot
medicinski model (dokazan je le račun z njo); raba izpitov po ravneh;
analogija s presejalnim testom; razvrščanje korakov postopka (Preveri se, 2) in vrstni red korakov postopka v
razdelku 5 (navodilo, ne trditev; dokazana je ekvivalenca, na kateri temelji: √A = B ⇔ A = B² in B ≥ 0);
Preveri se, 1 (katera enačba je »iracionalna« je poimenovanje, ne računska trditev); trditev, da kandidat
»nima smisla« pri negativni površini (razlaga modela; dokazano je, da −1,8 da isto maso, a √(…) ≠ −1,8);
napačno »kvadriranje po členih« (dokazano je pravilno razvitje z dvojnim zmnožkom); točkovanje.
Lean: √x je za x < 0 enak 0 in x^(1/2) za x < 0 ni realni koren. Zato je pri vsaki enačbi definicijsko območje
(»koren obstaja«) zapisano na levi strani ↔ (npr. 0 ≤ x + 6 ∧ √(x + 6) = x ↔ x = 3). Kubični koren je `koren 3`
(za a < 0 je −(−a)^(1/3)); `koren_lih` pokaže, da je to edino realno število b z b³ = a.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.IracionalneEnacbe

open Real

/-! ## Pomožne trditve -/

/-- Realni n-ti koren: za a ≥ 0 je a^(1/n), za a < 0 je −(−a)^(1/n). -/
noncomputable def koren (n : ℕ) (a : ℝ) : ℝ :=
  if 0 ≤ a then a ^ ((n : ℝ)⁻¹) else -((-a) ^ ((n : ℝ)⁻¹))

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_nenegativen {n : ℕ} {a : ℝ} (ha : 0 ≤ a) : 0 ≤ koren n a := by
  simp only [koren, ha, ↓reduceIte]; exact Real.rpow_nonneg ha _

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_pot {n : ℕ} (hn : n ≠ 0) {a : ℝ} (ha : 0 ≤ a) : koren n a ^ n = a := by
  simp only [koren, ha, ↓reduceIte]; exact Real.rpow_inv_natCast_pow ha hn

example : (2:ℕ) ≠ 0 ∧ (0:ℝ) ≤ 4 := by norm_num

/-- Če je b ≥ 0 in bⁿ = a, je ⁿ√a = b.
pomozno -/
theorem koren_eq {n : ℕ} (hn : n ≠ 0) {a b : ℝ} (hb : 0 ≤ b) (h : b ^ n = a) : koren n a = b := by
  subst h; simp only [koren, pow_nonneg hb n, ↓reduceIte]; exact Real.pow_rpow_inv_natCast hb hn
/-- Predpostavke trditve `koren_eq` se dajo izpolniti. -/
example : (2:ℕ) ≠ 0 ∧ (0:ℝ) ≤ 2 ∧ (2:ℝ) ^ 2 = 4 := by norm_num
/-- Predpostavke trditve `koren_eq` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2:ℕ) ≠ 0 ∧ (0:ℝ) ≤ 2 ∧ (2:ℝ) ^ 2 = 4 := by norm_num
  koren_eq (hn := w.1) (hb := w.2.1) (h := w.2.2)

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_lih_pot {n : ℕ} (hn : Odd n) (a : ℝ) : koren n a ^ n = a := by
  have hn0 : n ≠ 0 := by rintro rfl; exact Nat.not_odd_zero hn
  by_cases ha : 0 ≤ a
  · exact koren_pot hn0 ha
  · have ha' : 0 ≤ -a := le_of_lt (neg_pos.mpr (not_le.mp ha))
    simp only [koren, ha, ↓reduceIte]; rw [hn.neg_pow, Real.rpow_inv_natCast_pow ha' hn0, neg_neg]

example : Odd 3 := ⟨1, rfl⟩

/-- Razlaga 7 (lihi n): ⁿ√a je edino realno število b z bⁿ = a, tudi za negativen a.
trditev: MAT-SS-2/iracionalne-enacbe#koren-lih
besedilo: »Pri lihem $n$ ima enačba eno rešitev, $x = \sqrt[n]{a}$, tudi za negativen $a$« -/
theorem koren_lih {n : ℕ} (hn : Odd n) (a b : ℝ) : b ^ n = a ↔ b = koren n a := by
  constructor
  · intro h; exact hn.pow_inj.mp (by rw [h, koren_lih_pot hn])
  · rintro rfl; exact koren_lih_pot hn a
/-- Predpostavka trditve `koren_lih` se da izpolniti (n = 3). -/
example : Odd 3 := ⟨1, rfl⟩
/-- Predpostavke trditve `koren_lih` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Odd 3 := ⟨1, rfl⟩
  koren_lih (hn := w)

/-- Razlaga 7, Povzetek (tabela) in Ustno vprašanje 3: pri sodem n in a > 0 ima xⁿ = a natanko rešitvi ±ⁿ√a.
trditev: MAT-SS-2/iracionalne-enacbe#enacba-sod-poz
besedilo: »Pri sodem $n$ in $a > 0$ sta rešitvi dve, $x = \pm\sqrt[n]{a}$« -/
theorem enacba_sod_poz {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) {a : ℝ} (ha : 0 < a) (x : ℝ) :
    x ^ n = a ↔ x = koren n a ∨ x = -koren n a := by
  constructor
  · intro h
    have h' : |x| ^ n = a := by rw [hn.pow_abs, h]
    have := koren_eq hn0 (abs_nonneg x) h'
    rcases abs_choice x with hx | hx
    · left; rw [← hx, this]
    · right; rw [this, hx, neg_neg]
  · rintro (rfl | rfl)
    · exact koren_pot hn0 ha.le
    · rw [hn.neg_pow]; exact koren_pot hn0 ha.le
/-- Predpostavke trditve `enacba_sod_poz` se dajo izpolniti. -/
example : Even 4 ∧ (4:ℕ) ≠ 0 ∧ (0:ℝ) < 16 := ⟨⟨2, rfl⟩, by norm_num, by norm_num⟩
/-- Predpostavke trditve `enacba_sod_poz` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Even 4 ∧ (4:ℕ) ≠ 0 ∧ (0:ℝ) < 16 := ⟨⟨2, rfl⟩, by norm_num, by norm_num⟩
  enacba_sod_poz (hn := w.1) (hn0 := w.2.1) (ha := w.2.2)

/-- Razlaga 7, Povzetek (tabela): pri sodem n in a < 0 realne rešitve ni.
trditev: MAT-SS-2/iracionalne-enacbe#enacba-sod-neg
besedilo: »Pri sodem $n$ in $a < 0$ realne rešitve ni.« -/
theorem enacba_sod_neg {n : ℕ} (hn : Even n) {a : ℝ} (ha : a < 0) : ¬ ∃ x : ℝ, x ^ n = a :=
  fun ⟨x, hx⟩ => by have := hn.pow_nonneg x; linarith
/-- Predpostavke trditve `enacba_sod_neg` se dajo izpolniti. -/
example : Even 2 ∧ (-4:ℝ) < 0 := ⟨even_two, by norm_num⟩
/-- Predpostavke trditve `enacba_sod_neg` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Even 2 ∧ (-4:ℝ) < 0 := ⟨even_two, by norm_num⟩
  enacba_sod_neg (hn := w.1) (ha := w.2)

/-- Ustno vprašanje 3: pri a = 0 ima xⁿ = 0 le rešitev x = 0.
trditev: MAT-SS-2/iracionalne-enacbe#enacba-nic
besedilo: »pri $a = 0$ le rešitev $x = 0$,« -/
theorem enacba_nic {n : ℕ} (hn0 : n ≠ 0) (x : ℝ) : x ^ n = 0 ↔ x = 0 := pow_eq_zero_iff hn0
/-- Predpostavke trditve `enacba_nic` se dajo izpolniti. -/
example : (4:ℕ) ≠ 0 := by norm_num
/-- Predpostavke trditve `enacba_nic` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (4:ℕ) ≠ 0 := by norm_num
  enacba_nic (hn0 := w)

/-- Razlaga 1 in 5, Bolj natančno: za A ≥ 0 je √A = B natanko tedaj, ko A = B² in B ≥ 0.
trditev: MAT-SS-2/iracionalne-enacbe#kor-eq
besedilo: »Enačba $\sqrt{A} = B$ je **ekvivalentna** sistemu »$A = B^2$ in $B \ge 0$«.« -/
theorem kor_eq {A B : ℝ} (hA : 0 ≤ A) : √A = B ↔ A = B ^ 2 ∧ 0 ≤ B := by
  constructor
  · rintro rfl; exact ⟨(Real.sq_sqrt hA).symm, Real.sqrt_nonneg _⟩
  · rintro ⟨h, hB⟩; rw [h]; exact Real.sqrt_sq hB
/-- Predpostavke trditve `kor_eq` se dajo izpolniti. -/
example : (0:ℝ) ≤ 9 := by norm_num
/-- Predpostavke trditve `kor_eq` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≤ 9 := by norm_num
  kor_eq (B := 0) (hA := w)

/-- Bolj natančno: enačba √A = B (s pogojem, da koren obstaja) je ekvivalentna sistemu »A = B² in B ≥ 0«;
pogoj A ≥ 0 je tedaj že izpolnjen.
trditev: MAT-SS-2/iracionalne-enacbe#bolj-natancno
besedilo: »Enačba $\sqrt{A} = B$ je **ekvivalentna** sistemu »$A = B^2$ in $B \ge 0$«. Pogoj $A \ge 0$ je tedaj že izpolnjen, ker je $A = B^2 \ge 0$.« -/
theorem bolj_natancno (A B : ℝ) : (0 ≤ A ∧ √A = B) ↔ (A = B ^ 2 ∧ 0 ≤ B) := by
  constructor
  · rintro ⟨hA, h⟩; exact (kor_eq hA).mp h
  · rintro ⟨h, hB⟩; exact ⟨h ▸ sq_nonneg B, (kor_eq (h ▸ sq_nonneg B)).mpr ⟨h, hB⟩⟩

/-- Pomožno: (x − a)(x − b) = 0 natanko tedaj, ko x = a ali x = b.
pomozno -/
theorem produkt_nic (a b x : ℝ) : (x - a) * (x - b) = 0 ↔ x = a ∨ x = b := by
  rw [mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem sqrt_kv {k : ℝ} (hk : 0 ≤ k) : √(k ^ 2) = k := Real.sqrt_sq hk

example : (0:ℝ) ≤ 3 := by norm_num

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem sqrt9 : √(9:ℝ) = 3 := by rw [show (9:ℝ) = 3 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem sqrt4 : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem sqrt16 : √(16:ℝ) = 4 := by rw [show (16:ℝ) = 4 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)
/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem sqrt1 : √(1:ℝ) = 1 := Real.sqrt_one

/-! ## Zakaj se tega učimo, razlaga 1–4 -/

/-- Presečišča grafov y = f(x) in y = g(x) nad množico D.
pomozno -/
def Presecisca (D : Set ℝ) (f g : ℝ → ℝ) : Set (ℝ × ℝ) := {P | P.1 ∈ D ∧ P.2 = f P.1 ∧ P.2 = g P.1}

/-- Zakaj se tega učimo in razlaga 4: −3 = 3 ni res, po kvadriranju pa (−3)² = 3², torej 9 = 9.
trditev: MAT-SS-2/iracionalne-enacbe#uvod
besedilo: »Vzemi napačno trditev $-3 = 3$ in kvadriraj obe strani. Dobiš $(-3)^2 = 3^2$, torej $9 = 9$, kar je res.« -/
theorem uvod : (-3:ℝ) ≠ 3 ∧ (-3:ℝ) ^ 2 = 3 ^ 2 ∧ (3:ℝ) ^ 2 = 9 := by norm_num

/-- Razlaga 1: kvadrat korena je korenjenec, (√a)² = a za a ≥ 0; zato √(x + 6) = x po kvadriranju da x + 6 = x².
trditev: MAT-SS-2/iracionalne-enacbe#kvadrat-korena
besedilo: »Obe strani kvadriramo, ker velja $\left(\sqrt{a}\right)^2 = a$ za $a \ge 0$.« -/
theorem kvadrat_korena {a : ℝ} (ha : 0 ≤ a) : √a ^ 2 = a ∧ ∀ x : ℝ, a = x + 6 → √(x + 6) = x → x + 6 = x ^ 2 := by
  refine ⟨Real.sq_sqrt ha, fun x h1 h => ?_⟩
  subst h1; exact ((kor_eq ha).mp h).1
/-- Predpostavke trditve `kvadrat_korena` se dajo izpolniti (a = 9, x = 3). -/
example := ((kvadrat_korena (a := 9) (by norm_num)).2) 3 (by norm_num) (by norm_num)

/-- Razlaga 1: x + 6 = x² uredimo v x² − x − 6 = 0, ki je (x − 3)(x + 2) = 0 (Vieta: (−3) · 2 = −6,
−3 + 2 = −1), rešitvi x = 3 ali x = −2.
trditev: MAT-SS-2/iracionalne-enacbe#razlaga1-kvadratna
besedilo: »Dobimo enačbo brez korena: $x + 6 = x^2$, urejeno $x^2 - x - 6 = 0$. Tričlen razstavimo po Vietovem pravilu: števili z zmnožkom $-6$ in vsoto $-1$ sta $-3$ in $2$. Enačba se glasi $(x - 3)(x + 2) = 0$. Produkt je nič, ko je nič kateri od faktorjev: $x = 3$ ali $x = -2$.« -/
theorem razlaga1_kvadratna (x : ℝ) : (x + 6 = x ^ 2 ↔ x ^ 2 - x - 6 = 0) ∧ x ^ 2 - x - 6 = (x - 3) * (x + 2) ∧
    (x ^ 2 - x - 6 = 0 ↔ x = 3 ∨ x = -2) ∧ (-3:ℝ) * 2 = -6 ∧ (-3:ℝ) + 2 = -1 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by ring, ?_, by norm_num, by norm_num⟩
  rw [show x ^ 2 - x - 6 = (x - 3) * (x - (-2)) by ring, produkt_nic]

/-- Razlaga 1–2: √(x + 6) = x ima eno samo rešitev x = 3 (−2 je navidezna).
trditev: MAT-SS-2/iracionalne-enacbe#razlaga1
besedilo: »Enačba $\sqrt{x + 6} = x$ ima eno samo rešitev, $x = 3$.« -/
theorem razlaga1 (x : ℝ) : (0 ≤ x + 6 ∧ √(x + 6) = x) ↔ x = 3 := by
  constructor
  · rintro ⟨hA, h⟩
    obtain ⟨h1, h2⟩ := (kor_eq hA).mp h
    have : (x - 3) * (x - (-2)) = 0 := by linear_combination -h1
    rcases (produkt_nic _ _ _).mp this with h3 | h3
    · exact h3
    · linarith
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Razlaga 2, tabela: pri x = 3 je leva stran √(3 + 6) = √9 = 3, desna 3, torej enačba velja.
trditev: MAT-SS-2/iracionalne-enacbe#preizkus-3
besedilo: »| $3$ | $\sqrt{9} = 3$ | $3$ | da |« -/
theorem preizkus_3 : √((3:ℝ) + 6) = √9 ∧ √(9:ℝ) = 3 ∧ √((3:ℝ) + 6) = 3 := by
  refine ⟨by norm_num, sqrt9, by norm_num⟩

/-- Razlaga 2, tabela: pri x = −2 je leva stran √(−2 + 6) = √4 = 2, desna −2, torej enačba ne velja.
trditev: MAT-SS-2/iracionalne-enacbe#preizkus-minus2
besedilo: »| $-2$ | $\sqrt{4} = 2$ | $-2$ | ne |« -/
theorem preizkus_minus2 : √((-2:ℝ) + 6) = √4 ∧ √(4:ℝ) = 2 ∧ √((-2:ℝ) + 6) ≠ -2 := by
  refine ⟨by norm_num, sqrt4, by norm_num⟩

/-- Premisli (razlaga 2): x = −2 izpolni pogoj x + 6 ≥ 0, zato koren obstaja (je 2).
trditev: MAT-SS-2/iracionalne-enacbe#premisli-korenjenec
besedilo: »Število $x = -2$ izpolni pogoj $x + 6 \ge 0$, koren torej obstaja.« -/
theorem premisli_korenjenec : (0:ℝ) ≤ -2 + 6 ∧ ∃ y : ℝ, 0 ≤ y ∧ y ^ 2 = -2 + 6 := ⟨by norm_num, 2, by norm_num, by norm_num⟩

/-- Premisli (razlaga 2): kvadratni koren je vedno nenegativen (√4 = 2), zato je pri vsaki rešitvi √(x + 6) = x tudi x ≥ 0;
nenegativno število ni enako negativnemu, zato −2 odpade.
trditev: MAT-SS-2/iracionalne-enacbe#premisli-desna-stran
besedilo: »Pogoj $x \ge 0$ za desno stran. Kvadratni koren je vedno nenegativen: $\sqrt{4} = 2$. Desna stran pa je pri $x = -2$ negativna. Nenegativno število ne more biti enako negativnemu, zato mora biti nenegativna tudi desna stran.« -/
theorem premisli_desna_stran : (∀ a : ℝ, 0 ≤ √a) ∧ √(4:ℝ) = 2 ∧ (∀ x : ℝ, √(x + 6) = x → 0 ≤ x) ∧ (-2:ℝ) < 0 ∧
    (∀ a b : ℝ, 0 ≤ a → b < 0 → a ≠ b) ∧ √((-2:ℝ) + 6) ≠ -2 :=
  ⟨Real.sqrt_nonneg, sqrt4, fun x h => h ▸ Real.sqrt_nonneg _, by norm_num, fun _ _ h1 h2 => (h2.trans_le h1).ne',
    preizkus_minus2.2.2⟩
/-- Predpostavka trditve `premisli_desna_stran` se da izpolniti (x = 3). -/
example := (premisli_desna_stran.2.2.1) 3 (by norm_num)
/-- Predpostavki trditve `premisli_desna_stran` se dasta izpolniti (a = 2, b = −2). -/
example := (premisli_desna_stran.2.2.2.2.1) 2 (-2) (by norm_num) (by norm_num)

/-- Razlaga 2, preizkus: x = 3: √9 = 3 (velja); x = −2: √4 = 2 ≠ −2 (ne velja), čeprav je −2 + 6 ≥ 0
(Premisli: izloči ga pogoj x ≥ 0).
trditev: MAT-SS-2/iracionalne-enacbe#razlaga2-preizkus
besedilo: »| $3$ | $\sqrt{9} = 3$ | $3$ | da | | $-2$ | $\sqrt{4} = 2$ | $-2$ | ne |« -/
theorem razlaga2_preizkus : √((3:ℝ) + 6) = √9 ∧ √(9:ℝ) = 3 ∧ √((-2:ℝ) + 6) = √4 ∧ √(4:ℝ) = 2 ∧
    √((-2:ℝ) + 6) ≠ -2 ∧ (0:ℝ) ≤ -2 + 6 ∧ ¬ (0:ℝ) ≤ -2 := by
  refine ⟨by norm_num, sqrt9, by norm_num, sqrt4, ?_, by norm_num, by norm_num⟩
  rw [show (-2:ℝ) + 6 = 4 by norm_num, sqrt4]; norm_num

/-- Razlaga 3: x reši √(x + 6) = x natanko tedaj, ko je abscisa kakega presečišča krivulje y = √(x + 6) in premice y = x;
edino presečišče je (3, 3).
trditev: MAT-SS-2/iracionalne-enacbe#abscise-presecisc
besedilo: »Levo stran enačbe preberemo kot funkcijo $y = \sqrt{x + 6}$, desno kot premico $y = x$. Rešitve enačbe so abscise presečišč.« -/
theorem abscise_presecisc : (∀ x : ℝ, (0 ≤ x + 6 ∧ √(x + 6) = x) ↔
      ∃ P ∈ Presecisca {t | 0 ≤ t + 6} (fun t => √(t + 6)) (fun t => t), P.1 = x) ∧
    Presecisca {t | 0 ≤ t + 6} (fun t => √(t + 6)) (fun t => t) = {((3:ℝ), (3:ℝ))} := by
  constructor
  · intro x
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨(x, x), ⟨h1, h2.symm, rfl⟩, rfl⟩
    · rintro ⟨P, ⟨h1, h2, h3⟩, rfl⟩; exact ⟨h1, h2.symm.trans h3⟩
  · ext ⟨x, y⟩
    simp only [Presecisca, Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, h2, h3⟩
      have := (razlaga1 x).mp ⟨h1, h2.symm.trans h3⟩
      exact ⟨this, h3.trans this⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨by norm_num, preizkus_3.2.2.symm, rfl⟩

/-- Razlaga 3: x + 6 = x² ne loči √(x + 6) in −√(x + 6): za A ≥ 0 je A = B² ⇔ √A = B ali −√A = B.
trditev: MAT-SS-2/iracionalne-enacbe#kvadriranje-obe-krivulji
besedilo: »Enačba $x + 6 = x^2$ ne loči med $\sqrt{x + 6}$ in $-\sqrt{x + 6}$, saj imata isti kvadrat.« -/
theorem kvadriranje_obe_krivulji {A B : ℝ} (hA : 0 ≤ A) : A = B ^ 2 ↔ √A = B ∨ -√A = B := by
  constructor
  · intro h
    have : √A ^ 2 = B ^ 2 := by rw [Real.sq_sqrt hA, h]
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp this with h1 | h1
    · left; exact h1
    · right; rw [h1, neg_neg]
  · rintro (h | h) <;> rw [← h] <;> simp [Real.sq_sqrt hA]
/-- Predpostavke trditve `kvadriranje_obe_krivulji` se dajo izpolniti. -/
example : (0:ℝ) ≤ 4 := by norm_num
/-- Predpostavke trditve `kvadriranje_obe_krivulji` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≤ 4 := by norm_num
  kvadriranje_obe_krivulji (B := 0) (hA := w)

/-- Razlaga 3: črtkana krivulja y = −√(x + 6) seka premico y = x v (−2, −2): −√(x + 6) = x ⇔ x = −2.
trditev: MAT-SS-2/iracionalne-enacbe#navidezna-krivulja
besedilo: »Črtkana jo seka v $(-2, -2)$: to je navidezna rešitev.« -/
theorem navidezna_krivulja (x : ℝ) : (0 ≤ x + 6 ∧ -√(x + 6) = x) ↔ x = -2 := by
  constructor
  · rintro ⟨hA, h⟩
    have hs := Real.sqrt_nonneg (x + 6)
    have h1 : x + 6 = x ^ 2 := by
      calc x + 6 = √(x + 6) ^ 2 := (Real.sq_sqrt hA).symm
        _ = (-√(x + 6)) ^ 2 := by ring
        _ = x ^ 2 := by rw [h]
    have : (x - 3) * (x - (-2)) = 0 := by linear_combination -h1
    rcases (produkt_nic _ _ _).mp this with h3 | h3
    · rw [h3] at h; rw [h3] at hs; linarith
    · exact h3
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Razlaga 4: iz a = b sledi a² = b²; iz a² = b² le a = b ali a = −b.
trditev: MAT-SS-2/iracionalne-enacbe#kvadriranje
besedilo: »Iz $a = b$ vedno sledi $a^2 = b^2$. Obratno ne velja: iz $a^2 = b^2$ sledi le, da je $a = b$ *ali* $a = -b$.« -/
theorem kvadriranje (a b : ℝ) : (a = b → a ^ 2 = b ^ 2) ∧ (a ^ 2 = b ^ 2 ↔ a = b ∨ a = -b) :=
  ⟨fun h => by rw [h], sq_eq_sq_iff_eq_or_eq_neg⟩
/-- Predpostavka trditve `kvadriranje` se da izpolniti (a = b = 2). -/
example := ((kvadriranje 2 2).1) rfl

/-- Razlaga 4: kvadriranje ni ekvivalentno preoblikovanje (obstajata a ≠ b z a² = b²).
trditev: MAT-SS-2/iracionalne-enacbe#kvadriranje-ni-ekvivalentno
besedilo: »Pravimo, da kvadriranje ni **ekvivalentno preoblikovanje**: ne ohrani množice rešitev.« -/
theorem kvadriranje_ni_ekvivalentno : ∃ a b : ℝ, a ^ 2 = b ^ 2 ∧ a ≠ b := ⟨-3, 3, by norm_num, by norm_num⟩

/-- Razlaga 5, korak 2: koren iz A obstaja (y ≥ 0 z y² = A) natanko pri A ≥ 0, ker pa je koren nenegativen, je pri √A = B
tudi B ≥ 0.
trditev: MAT-SS-2/iracionalne-enacbe#pogoja
besedilo: »Zapišemo **pogoja**: $A \ge 0$ (koren obstaja) in $B \ge 0$ (koren je nenegativen).« -/
theorem pogoja (A B : ℝ) : ((∃ y : ℝ, 0 ≤ y ∧ y ^ 2 = A) ↔ 0 ≤ A) ∧ (√A = B → 0 ≤ B) :=
  ⟨⟨fun ⟨y, _, h⟩ => h ▸ sq_nonneg y, fun h => ⟨√A, Real.sqrt_nonneg A, Real.sq_sqrt h⟩⟩,
    fun h => h ▸ Real.sqrt_nonneg A⟩
/-- Predpostavka trditve `pogoja` se da izpolniti (A = 9, B = 3). -/
example := ((pogoja 9 3).2) sqrt9

/-- Razlaga 5, korak 3: iz √A = B (A ≥ 0) po kvadriranju dobimo A = B².
trditev: MAT-SS-2/iracionalne-enacbe#korak-kvadriranje
besedilo: »Obe strani kvadriramo: dobimo enačbo $A = B^2$.« -/
theorem korak_kvadriranje {A B : ℝ} (hA : 0 ≤ A) (h : √A = B) : √A ^ 2 = B ^ 2 ∧ A = B ^ 2 :=
  ⟨by rw [h], ((kor_eq hA).mp h).1⟩
/-- Predpostavki trditve `korak_kvadriranje` se dasta izpolniti (A = 9, B = 3). -/
example := korak_kvadriranje (A := 9) (B := 3) (by norm_num) sqrt9

/-- Razlaga 6 in formula Primera 2: (p + q)² = p² + 2pq + q².
trditev: MAT-SS-2/iracionalne-enacbe#kvadrat-vsote
besedilo: »$(p + q)^2 = p^2 + 2pq + q^2$« -/
theorem kvadrat_vsote (p q : ℝ) : (p + q) ^ 2 = p ^ 2 + 2 * p * q + q ^ 2 := by ring

/-- Premisli: (√x + 1)² = x + 2√x + 1 (koren ne izgine); po osamitvi √x = 2 pa x = 4.
trditev: MAT-SS-2/iracionalne-enacbe#premisli-osamitev
besedilo: »Ne izgine. Leva stran je vsota: $(\sqrt{x} + 1)^2 = x + 2\sqrt{x} + 1$. Dvojni zmnožek $2\sqrt{x}$ še vedno vsebuje koren. Če pa najprej osamiš $\sqrt{x} = 2$, po kvadriranju takoj dobiš $x = 4$.« -/
theorem premisli_osamitev (x : ℝ) (hx : 0 ≤ x) : (√x + 1) ^ 2 = x + 2 * √x + 1 ∧ (√x + 1 = 3 ↔ x = 4) := by
  refine ⟨by linear_combination Real.sq_sqrt hx, ⟨fun h => ?_, fun h => ?_⟩⟩
  · have h2 : √x = 2 := by linarith
    have := (kor_eq hx).mp h2; linarith [this.1]
  · rw [h, sqrt4]; norm_num
/-- Predpostavke trditve `premisli_osamitev` se dajo izpolniti. -/
example : (0:ℝ) ≤ 4 := by norm_num
/-- Predpostavke trditve `premisli_osamitev` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≤ 4 := by norm_num
  premisli_osamitev (hx := w)

/-! ## Razlaga 7: enačbe xⁿ = a -/

/-- Razlaga 7: x³ = 8 da x = ∛8 = 2; x³ = −27 da x = −3.
trditev: MAT-SS-2/iracionalne-enacbe#razlaga7-lih
besedilo: »enačba $x^3 = 8$ da $x = \sqrt[3]{8} = 2$, enačba $x^3 = -27$ da $x = -3$« -/
theorem razlaga7_lih (x : ℝ) : (x ^ 3 = 8 ↔ x = 2) ∧ (x ^ 3 = -27 ↔ x = -3) := by
  have h3 : Odd 3 := ⟨1, rfl⟩
  have k8 : koren 3 8 = 2 := koren_eq (by norm_num) (by norm_num) (by norm_num)
  have k27 : koren 3 (-27) = -3 := ((koren_lih h3 (-27) (-3)).mp (by norm_num)).symm
  exact ⟨by rw [koren_lih h3, k8], by rw [koren_lih h3, k27]⟩

/-- Razlaga 7: x⁴ = 16 da x = 2 ali x = −2 (∜16 = 2).
trditev: MAT-SS-2/iracionalne-enacbe#razlaga7-sod
besedilo: »enačba $x^4 = 16$ da $x = 2$ ali $x = -2$.« -/
theorem razlaga7_sod (x : ℝ) : x ^ 4 = 16 ↔ x = 2 ∨ x = -2 := by
  have k : koren 4 16 = 2 := koren_eq (by norm_num) (by norm_num) (by norm_num)
  rw [enacba_sod_poz ⟨2, rfl⟩ (by norm_num) (by norm_num), k]

/-- Razlaga 7: x² = −4 nima realne rešitve.
trditev: MAT-SS-2/iracionalne-enacbe#razlaga7-neg
besedilo: »enačba $x^2 = -4$ pa ne.« -/
theorem razlaga7_neg : ¬ ∃ x : ℝ, x ^ 2 = -4 := enacba_sod_neg even_two (by norm_num)

/-- Razlaga 7: razlika kubov a³ − b³ = (a − b)(a² + ab + b²).
trditev: MAT-SS-2/iracionalne-enacbe#razlika-kubov
besedilo: »Za razliko kubov velja $a^3 - b^3 = (a - b)(a^2 + ab + b^2)$ (preveriš z množenjem).« -/
theorem razlika_kubov (a b : ℝ) : a ^ 3 - b ^ 3 = (a - b) * (a ^ 2 + a * b + b ^ 2) := by ring

/-- Razlaga 7: x³ − 8 = (x − 2)(x² + 2x + 4), x² + 2x + 4 = (x + 1)² + 3 ≥ 3, zato je x = 2 edina rešitev.
trditev: MAT-SS-2/iracionalne-enacbe#razstavljanje-kub
besedilo: »Enačba $x^3 - 8 = 0$ postane $(x - 2)(x^2 + 2x + 4) = 0$. Drugi faktor dopolnimo do popolnega kvadrata: $x^2 + 2x + 4 = (x + 1)^2 + 3 \ge 3$, torej ni nikoli nič in je $x = 2$ edina rešitev.« -/
theorem razstavljanje_kub (x : ℝ) : x ^ 3 - 8 = (x - 2) * (x ^ 2 + 2 * x + 4) ∧ x ^ 2 + 2 * x + 4 = (x + 1) ^ 2 + 3 ∧
    3 ≤ x ^ 2 + 2 * x + 4 ∧ (x ^ 3 - 8 = 0 ↔ x = 2) := by
  have h3 : 3 ≤ x ^ 2 + 2 * x + 4 := by nlinarith [sq_nonneg (x + 1)]
  refine ⟨by ring, by ring, h3, ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩
  have : (x - 2) * (x ^ 2 + 2 * x + 4) = 0 := by linear_combination h
  rcases mul_eq_zero.mp this with h1 | h1
  · linarith
  · linarith

/-- Razlaga 7: x⁴ − 16 = (x² − 4)(x² + 4) = (x − 2)(x + 2)(x² + 4), rešitvi 2 in −2.
trditev: MAT-SS-2/iracionalne-enacbe#razstavljanje-cetrta
besedilo: »Enačba $x^4 - 16 = 0$ postane $(x^2 - 4)(x^2 + 4) = 0$, po še eni razliki kvadratov $(x - 2)(x + 2)(x^2 + 4) = 0$, kar da $x = 2$ in $x = -2$.« -/
theorem razstavljanje_cetrta (x : ℝ) : x ^ 4 - 16 = (x ^ 2 - 4) * (x ^ 2 + 4) ∧
    (x ^ 2 - 4) * (x ^ 2 + 4) = (x - 2) * (x + 2) * (x ^ 2 + 4) ∧ (x ^ 4 - 16 = 0 ↔ x = 2 ∨ x = -2) := by
  refine ⟨by ring, by ring, ?_⟩
  rw [sub_eq_zero, razlaga7_sod]

/-! ## Rešeni primeri -/

/-- Formula primerov 1 in 4: enačba √A = B (koren obstaja) velja natanko tedaj, ko je A ≥ 0, B ≥ 0 in A = B².
trditev: MAT-SS-2/iracionalne-enacbe#formula-koren
besedilo: »Enačba $\sqrt{A} = B$: pogoja $A \ge 0$ in $B \ge 0$, nato kvadriramo v $A = B^2$.« -/
theorem formula_koren (A B : ℝ) : (0 ≤ A ∧ √A = B) ↔ ((0 ≤ A ∧ 0 ≤ B) ∧ A = B ^ 2) :=
  ⟨fun ⟨h1, h2⟩ => ⟨⟨h1, ((kor_eq h1).mp h2).2⟩, ((kor_eq h1).mp h2).1⟩, fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, (kor_eq h1).mpr ⟨h3, h2⟩⟩⟩

/-- Primer 1, korak 1: x − √(x + 1) = 5 je enakovredna osamljeni obliki √(x + 1) = x − 5; ta po kvadriranju nima več korena.
trditev: MAT-SS-2/iracionalne-enacbe#primer1-osamitev
besedilo: »Koren osamimo, da ga kvadriranje odstrani: enačba se glasi $\sqrt{x + 1} = x - 5$.« -/
theorem primer1_osamitev (x : ℝ) : (x - √(x + 1) = 5 ↔ √(x + 1) = x - 5) ∧ (0 ≤ x + 1 → √(x + 1) ^ 2 = x + 1) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, Real.sq_sqrt⟩
/-- Predpostavka trditve `primer1_osamitev` se da izpolniti (x = 8). -/
example := ((primer1_osamitev 8).2) (by norm_num)

/-- Primer 1: x − √(x + 1) = 5. Koraki: √(x + 1) = x − 5; pogoja x + 1 ≥ 0, x − 5 ≥ 0 (skupaj x ≥ 5);
x + 1 = x² − 10x + 25; x² − 11x + 24 = (x − 3)(x − 8) = 0; 3 odpade, preizkus 8 − √9 = 5. Edina rešitev x = 8.
trditev: MAT-SS-2/iracionalne-enacbe#primer1
besedilo: »Odgovor: enačba ima eno rešitev, $x = 8$.« -/
theorem primer1 (x : ℝ) : (0 ≤ x + 1 ∧ x - √(x + 1) = 5) ↔ x = 8 := by
  constructor
  · rintro ⟨hA, h⟩
    have h1 : √(x + 1) = x - 5 := by linarith
    obtain ⟨h2, h3⟩ := (kor_eq hA).mp h1
    have h4 : x + 1 = x ^ 2 - 10 * x + 25 := by rw [h2]; ring
    have h5 : (x - 3) * (x - 8) = 0 := by linear_combination -h4
    rcases (produkt_nic _ _ _).mp h5 with h6 | h6
    · linarith
    · exact h6
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Primer 1, korak 2: pogoja x + 1 ≥ 0 in x − 5 ≥ 0 skupaj dasta x ≥ 5.
trditev: MAT-SS-2/iracionalne-enacbe#primer1-pogoja
besedilo: »Pogoja: $x + 1 \ge 0$ in $x - 5 \ge 0$. Skupaj velja $x \ge 5$.« -/
theorem primer1_pogoja (x : ℝ) : (0 ≤ x + 1 ∧ 0 ≤ x - 5) ↔ 5 ≤ x :=
  ⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩

/-- Primer 1, korak 3: ob pogoju x ≥ 5 je √(x + 1) = x − 5 enakovredna x + 1 = (x − 5)² = x² − 10x + 25.
trditev: MAT-SS-2/iracionalne-enacbe#primer1-kvadriranje
besedilo: »Kvadriramo, desno po obrazcu za kvadrat razlike: enačba $x + 1 = x^2 - 10x + 25$.« -/
theorem primer1_kvadriranje (x : ℝ) (hx : 5 ≤ x) : (√(x + 1) = x - 5 ↔ x + 1 = x ^ 2 - 10 * x + 25) ∧
    (x - 5) ^ 2 = x ^ 2 - 10 * x + 25 := by
  have e : (x - 5) ^ 2 = x ^ 2 - 10 * x + 25 := by ring
  refine ⟨?_, e⟩
  rw [kor_eq (by linarith), e]; exact ⟨fun h => h.1, fun h => ⟨h, by linarith⟩⟩
/-- Predpostavka trditve `primer1_kvadriranje` se da izpolniti (x = 8). -/
example := primer1_kvadriranje 8 (by norm_num)

/-- Primer 1, korak 4: ureditev v x² − 11x + 24 = 0, razcep (x − 3)(x − 8) = 0 in kandidata 3, 8.
trditev: MAT-SS-2/iracionalne-enacbe#primer1-razcep
besedilo: »Uredimo v enačbo $x^2 - 11x + 24 = 0$ in razstavimo: $(x - 3)(x - 8) = 0$, torej $x = 3$ ali $x = 8$.« -/
theorem primer1_razcep (x : ℝ) : (x + 1 = x ^ 2 - 10 * x + 25 ↔ x ^ 2 - 11 * x + 24 = 0) ∧
    x ^ 2 - 11 * x + 24 = (x - 3) * (x - 8) ∧ (x ^ 2 - 11 * x + 24 = 0 ↔ x = 3 ∨ x = 8) := by
  have e : x ^ 2 - 11 * x + 24 = (x - 3) * (x - 8) := by ring
  exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, e, by rw [e, produkt_nic]⟩

/-- Primer 1, korak 5: 3 ne izpolni pogoja x ≥ 5 in enačbe res ne reši; 8 jo reši, 8 − √9 = 5.
trditev: MAT-SS-2/iracionalne-enacbe#primer1-preizkus
besedilo: »Število $3$ ne izpolni pogoja $x \ge 5$, zato odpade. Preizkus za $8$: $8 - \sqrt{9} = 5$, ustreza.« -/
theorem primer1_preizkus : ¬ (5:ℝ) ≤ 3 ∧ (3:ℝ) - √(3 + 1) ≠ 5 ∧ (5:ℝ) ≤ 8 ∧ √((8:ℝ) + 1) = √9 ∧ (8:ℝ) - √9 = 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by rw [sqrt9]; norm_num⟩

/-- Primer 2: √(3x + 1) − √(x + 4) = 1. Koraki: pogoj x ≥ −1/3; √(3x + 1) = 1 + √(x + 4);
3x + 1 = 1 + 2√(x + 4) + x + 4; 2x − 4 = 2√(x + 4), x − 2 = √(x + 4), x ≥ 2; x² − 4x + 4 = x + 4, x² − 5x = 0,
x(x − 5) = 0; 0 odpade (√1 − √4 = −1), preizkus za 5: √16 − √9 = 1. Rešitev x = 5.
trditev: MAT-SS-2/iracionalne-enacbe#primer2
besedilo: »Odgovor: rešitev je $x = 5$.« -/
theorem primer2 (x : ℝ) : (0 ≤ 3 * x + 1 ∧ 0 ≤ x + 4 ∧ √(3 * x + 1) - √(x + 4) = 1) ↔ x = 5 := by
  constructor
  · rintro ⟨hA, hB, h⟩
    have hs := Real.sq_sqrt hB
    have hs0 := Real.sqrt_nonneg (x + 4)
    have h1 : √(3 * x + 1) = 1 + √(x + 4) := by linarith
    obtain ⟨h2, _⟩ := (kor_eq hA).mp h1
    have h3 : 3 * x + 1 = 1 + 2 * √(x + 4) + (x + 4) := by rw [h2]; linear_combination hs
    have h4 : x - 2 = √(x + 4) := by linarith
    have h5 : 0 ≤ x - 2 := by linarith
    have h6 : x ^ 2 - 4 * x + 4 = x + 4 := by
      have : (x - 2) ^ 2 = x + 4 := by rw [h4, hs]
      linear_combination this
    have h7 : (x - 0) * (x - 5) = 0 := by linear_combination h6
    rcases (produkt_nic _ _ _).mp h7 with h8 | h8
    · linarith
    · exact h8
  · rintro rfl; refine ⟨by norm_num, by norm_num, ?_⟩; norm_num

/-- Primer 2, korak 1: pogoja 3x + 1 ≥ 0 in x + 4 ≥ 0 dasta x ≥ −1/3; korak 6: kandidat 0 ne ustreza:
√1 − √4 = −1 ≠ 1.
trditev: MAT-SS-2/iracionalne-enacbe#primer2-pogoj-in-preizkus
besedilo: »Oba korena morata obstajati: $3x + 1 \ge 0$ in $x + 4 \ge 0$, torej $x \ge -\dfrac{1}{3}$.« -/
theorem primer2_pogoj_in_preizkus (x : ℝ) : ((0 ≤ 3 * x + 1 ∧ 0 ≤ x + 4) ↔ -1 / 3 ≤ x) ∧
    √(3 * 0 + 1 : ℝ) - √(0 + 4) = -1 := by
  refine ⟨⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩, ?_⟩
  norm_num

/-- Primer 2, korak 2: osamitev prvega korena je enakovredna, desna stran 1 + √(x + 4) je vedno pozitivna.
trditev: MAT-SS-2/iracionalne-enacbe#primer2-osamitev
besedilo: »Osamimo prvi koren, da bo na levi sam: enačba $\sqrt{3x + 1} = 1 + \sqrt{x + 4}$. Desna stran je pozitivna, nov pogoj ne nastane.« -/
theorem primer2_osamitev (x : ℝ) : (√(3 * x + 1) - √(x + 4) = 1 ↔ √(3 * x + 1) = 1 + √(x + 4)) ∧ 0 < 1 + √(x + 4) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by positivity⟩

/-- Primer 2, korak 3: ker sta strani nenegativni, je enačba enakovredna kvadrirani 3x + 1 = 1 + 2√(x + 4) + x + 4.
trditev: MAT-SS-2/iracionalne-enacbe#primer2-prvo-kvadriranje
besedilo: »Kvadriramo; desno je vsota, zato dobimo dvojni zmnožek: enačba $3x + 1 = 1 + 2\sqrt{x + 4} + x + 4$.« -/
theorem primer2_prvo_kvadriranje (x : ℝ) (hx : -1 / 3 ≤ x) :
    (√(3 * x + 1) = 1 + √(x + 4) ↔ 3 * x + 1 = 1 + 2 * √(x + 4) + x + 4) ∧
    (1 + √(x + 4)) ^ 2 = 1 + 2 * √(x + 4) + x + 4 := by
  have e : (1 + √(x + 4)) ^ 2 = 1 + 2 * √(x + 4) + x + 4 := by
    linear_combination Real.sq_sqrt (show 0 ≤ x + 4 by linarith)
  refine ⟨?_, e⟩
  rw [kor_eq (by linarith), e]; exact ⟨fun h => h.1, fun h => ⟨h, by positivity⟩⟩
/-- Predpostavka trditve `primer2_prvo_kvadriranje` se da izpolniti (x = 5). -/
example := primer2_prvo_kvadriranje 5 (by norm_num)

/-- Primer 2, korak 4: ureditev v 2x − 4 = 2√(x + 4), deljenje z 2 in nov pogoj x ≥ 2.
trditev: MAT-SS-2/iracionalne-enacbe#primer2-ureditev
besedilo: »Uredimo v $2x - 4 = 2\sqrt{x + 4}$ in delimo z $2$, da drugi koren ostane sam: enačba $x - 2 = \sqrt{x + 4}$. Nov pogoj: $x - 2 \ge 0$, torej $x \ge 2$.« -/
theorem primer2_ureditev (x : ℝ) : (3 * x + 1 = 1 + 2 * √(x + 4) + x + 4 ↔ 2 * x - 4 = 2 * √(x + 4)) ∧
    (2 * x - 4 = 2 * √(x + 4) ↔ x - 2 = √(x + 4)) ∧ (x - 2 = √(x + 4) → 0 ≤ x - 2) ∧ (0 ≤ x - 2 ↔ 2 ≤ x) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    fun h => h ▸ Real.sqrt_nonneg _, sub_nonneg⟩
/-- Predpostavka trditve `primer2_ureditev` se da izpolniti (x = 5). -/
example := ((primer2_ureditev 5).2.2.1) (by norm_num)

/-- Primer 2, korak 5: drugo kvadriranje (enakovredno pri x ≥ 2), ureditev, razcep x(x − 5) = 0, kandidata 0 in 5.
trditev: MAT-SS-2/iracionalne-enacbe#primer2-drugo-kvadriranje
besedilo: »Kvadriramo še enkrat: enačba $x^2 - 4x + 4 = x + 4$, urejeno $x^2 - 5x = 0$, razstavljeno $x(x - 5) = 0$. Kandidata sta $x = 0$ in $x = 5$.« -/
theorem primer2_drugo_kvadriranje (x : ℝ) : (2 ≤ x → (x - 2 = √(x + 4) ↔ x ^ 2 - 4 * x + 4 = x + 4)) ∧
    (x ^ 2 - 4 * x + 4 = x + 4 ↔ x ^ 2 - 5 * x = 0) ∧ x ^ 2 - 5 * x = x * (x - 5) ∧
    (x ^ 2 - 5 * x = 0 ↔ x = 0 ∨ x = 5) := by
  have e : x ^ 2 - 5 * x = x * (x - 5) := by ring
  refine ⟨fun hx => ?_, ⟨fun h => by linarith, fun h => by linarith⟩, e, by rw [e, mul_eq_zero, sub_eq_zero]⟩
  rw [eq_comm, kor_eq (by linarith)]
  exact ⟨fun h => by linear_combination -h.1, fun h => ⟨by linear_combination -h, by linarith⟩⟩
/-- Predpostavka trditve `primer2_drugo_kvadriranje` se da izpolniti (x = 5). -/
example := ((primer2_drugo_kvadriranje 5).1) (by norm_num)

/-- Primer 2, korak 6: 0 ne izpolni pogoja x ≥ 2 in ne reši enačbe (√1 − √4 = −1 ≠ 1), 5 pa jo reši (√16 − √9 = 1).
trditev: MAT-SS-2/iracionalne-enacbe#primer2-preizkus
besedilo: »Število $0$ ne izpolni pogoja $x \ge 2$. Preizkus za $0$ to potrdi: $\sqrt{1} - \sqrt{4} = -1$, ne $1$. Preizkus za $5$: $\sqrt{16} - \sqrt{9} = 1$, ustreza.« -/
theorem primer2_preizkus : ¬ (2:ℝ) ≤ 0 ∧ √(3 * 0 + 1 : ℝ) - √(0 + 4) = √1 - √4 ∧ √(1:ℝ) - √4 = -1 ∧ (-1:ℝ) ≠ 1 ∧
    √(3 * 5 + 1 : ℝ) - √(5 + 4) = √16 - √9 ∧ √(16:ℝ) - √9 = 1 := by
  refine ⟨by norm_num, by norm_num, by rw [sqrt1, sqrt4]; norm_num, by norm_num, by norm_num, by rw [sqrt16, sqrt9]; norm_num⟩

/-- Primer 3 (splošno): pri h > 0, S > 0 je √(h · m/3600) = S ⇔ m = 3600 S²/h.
trditev: MAT-SS-2/iracionalne-enacbe#mosteller
besedilo: »$S = \sqrt{\dfrac{h \cdot m}{3600}}$, po kvadriranju $m = \dfrac{3600 S^2}{h}$« -/
theorem mosteller {h S : ℝ} (hh : 0 < h) (hS : 0 < S) (m : ℝ) :
    √(h * m / 3600) = S ↔ m = 3600 * S ^ 2 / h := by
  constructor
  · intro e
    have hA : 0 ≤ h * m / 3600 := by
      by_contra hc
      rw [Real.sqrt_eq_zero_of_nonpos (le_of_lt (not_le.mp hc))] at e
      linarith
    obtain ⟨e1, _⟩ := (kor_eq hA).mp e
    field_simp; linarith
  · intro e; rw [e]; field_simp; exact Real.sqrt_sq hS.le
/-- Predpostavke trditve `mosteller` se dajo izpolniti. -/
example : (0:ℝ) < 180 ∧ (0:ℝ) < 1.8 := by norm_num
/-- Predpostavke trditve `mosteller` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 180 ∧ (0:ℝ) < 1.8 := by norm_num
  mosteller (hh := w.1) (hS := w.2)

/-- Primer 3, korak 1: desna stran 1,8 je pozitivna, korenjenec 180·m/3600 je pozitiven za vsak m > 0.
trditev: MAT-SS-2/iracionalne-enacbe#primer3-pogoja
besedilo: »Pogoja: desna stran $1{,}8$ je pozitivna, korenjenec je pozitiven za vsako maso $m > 0$.« -/
theorem primer3_pogoja : (0:ℝ) < 1.8 ∧ ∀ m : ℝ, 0 < m → 0 < 180 * m / 3600 := ⟨by norm_num, fun m hm => by positivity⟩
/-- Predpostavka trditve `primer3_pogoja` se da izpolniti (m = 64,8). -/
example := (primer3_pogoja.2) 64.8 (by norm_num)

/-- Primer 3, korak 2: √(180 m/3600) = 1,8 je enakovredna 180 m/3600 = 1,8² in ta m/20 = 3,24.
trditev: MAT-SS-2/iracionalne-enacbe#primer3-kvadriranje
besedilo: »Kvadriramo, da se znebimo korena: $\dfrac{180 \cdot m_1}{3600} = 1{,}8^2$, torej $\dfrac{m_1}{20} = 3{,}24$.« -/
theorem primer3_kvadriranje (m : ℝ) : (√(180 * m / 3600) = 1.8 ↔ 180 * m / 3600 = 1.8 ^ 2) ∧
    (180 * m / 3600 = 1.8 ^ 2 ↔ m / 20 = 3.24) := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [mosteller (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 3: m/20 = 3,24 da m = 20 · 3,24 = 64,8; preizkus 180 · 64,8/3600 = 3,24 in √3,24 = 1,8.
trditev: MAT-SS-2/iracionalne-enacbe#primer3-masa
besedilo: »Zato je $m_1 = 20 \cdot 3{,}24 = 64{,}8\,\mathrm{kg}$. Preizkus: $\dfrac{180 \cdot 64{,}8}{3600} = 3{,}24$ in $\sqrt{3{,}24} = 1{,}8$, ustreza.« -/
theorem primer3_masa : (∀ m : ℝ, m / 20 = 3.24 ↔ m = 20 * 3.24) ∧ (20:ℝ) * 3.24 = 64.8 ∧
    (180:ℝ) * 64.8 / 3600 = 3.24 ∧ √(3.24:ℝ) = 1.8 := by
  refine ⟨fun m => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, ?_⟩
  rw [show (3.24:ℝ) = 1.8 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)

/-- Primer 3 a): √(180 m/3600) = 1,8 ⇔ m = 64,8; koraki 180 m/3600 = 1,8², m/20 = 3,24, m = 20 · 3,24 = 64,8;
preizkus 180 · 64,8/3600 = 3,24 in √3,24 = 1,8.
trditev: MAT-SS-2/iracionalne-enacbe#primer3a
besedilo: »Kvadriramo, da se znebimo korena: $\dfrac{180 \cdot m_1}{3600} = 1{,}8^2$, torej $\dfrac{m_1}{20} = 3{,}24$. 3. Zato je $m_1 = 20 \cdot 3{,}24 = 64{,}8\,\mathrm{kg}$. Preizkus: $\dfrac{180 \cdot 64{,}8}{3600} = 3{,}24$ in $\sqrt{3{,}24} = 1{,}8$, ustreza.« -/
theorem primer3a (m : ℝ) : (√(180 * m / 3600) = 1.8 ↔ m = 64.8) ∧ (180 * m / 3600 = 1.8 ^ 2 ↔ m / 20 = 3.24) ∧
    (20:ℝ) * 3.24 = 64.8 ∧ (180:ℝ) * 64.8 / 3600 = 3.24 ∧ √(3.24:ℝ) = 1.8 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, ?_⟩
  · rw [mosteller (by norm_num) (by norm_num)]; constructor <;> intro h <;> rw [h] <;> norm_num
  · rw [show (3.24:ℝ) = 1.8 ^ 2 by norm_num]; exact sqrt_kv (by norm_num)

/-- Primer 3 b): S₂ = 1,1 · 1,8 = 1,98; m₂ = 20 · 1,98² = 78,408 ≈ 78,4; m₂/m₁ = (S₂/S₁)² = 1,1² = 1,21, torej
masa je večja za 21 %; kvadrat −1,8 da isto maso, √(…) pa ni −1,8.
trditev: MAT-SS-2/iracionalne-enacbe#primer3b
besedilo: »Druga površina: $S_2 = 1{,}1 \cdot 1{,}8 = 1{,}98\,\mathrm{m^2}$. Enako kot prej je $m_2 = 20 \cdot 1{,}98^2 = 78{,}408\,\mathrm{kg}$, kar je približno $78{,}4\,\mathrm{kg}$.« -/
theorem primer3b (m : ℝ) : (1.1:ℝ) * 1.8 = 1.98 ∧ (√(180 * m / 3600) = 1.98 ↔ m = 78.408) ∧
    (20:ℝ) * 1.98 ^ 2 = 78.408 ∧ (78.408:ℝ) / 64.8 = (1.98 / 1.8) ^ 2 ∧ ((1.98:ℝ) / 1.8) ^ 2 = 1.1 ^ 2 ∧
    (1.1:ℝ) ^ 2 = 1.21 ∧ (20:ℝ) * (-1.8) ^ 2 = 64.8 ∧ √(180 * 64.8 / 3600 : ℝ) ≠ -1.8 ∧ |(78.408:ℝ) - 78.4| < 0.05 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, by rw [abs_lt]; norm_num⟩
  · rw [mosteller (by norm_num) (by norm_num)]; constructor <;> intro h <;> rw [h] <;> norm_num
  · have := Real.sqrt_nonneg (180 * 64.8 / 3600 : ℝ); intro h; linarith

/-- Primer 3, korak 5: pri isti višini 180 je m = 20 S², zato je pri S₂ = 1,1 · S₁ razmerje mas (S₂/S₁)² = 1,1² = 1,21:
masa je večja za 21 %, površina za 10 %.
trditev: MAT-SS-2/iracionalne-enacbe#primer3-razmerje
besedilo: »Razmerje mas: ker je $m = 20\,S^2$, je $\dfrac{m_2}{m_1} = \left(\dfrac{S_2}{S_1}\right)^2 = 1{,}1^2 = 1{,}21$. Masa je večja za $21\,\%$, površina le za $10\,\%$.« -/
theorem primer3_razmerje {S₁ S₂ m₁ m₂ : ℝ} (h : 0 < S₁) (hS : S₂ = 1.1 * S₁) (h1 : √(180 * m₁ / 3600) = S₁)
    (h2 : √(180 * m₂ / 3600) = S₂) : m₁ = 20 * S₁ ^ 2 ∧ m₂ = 20 * S₂ ^ 2 ∧ m₂ / m₁ = (S₂ / S₁) ^ 2 ∧
    (S₂ / S₁) ^ 2 = 1.1 ^ 2 ∧ (1.1:ℝ) ^ 2 = 1.21 ∧ m₂ = m₁ + 21 / 100 * m₁ ∧ S₂ = S₁ + 10 / 100 * S₁ := by
  have p : 0 < S₂ := by rw [hS]; positivity
  have e1 : m₁ = 20 * S₁ ^ 2 := by rw [(mosteller (by norm_num) h m₁).mp h1]; ring
  have e2 : m₂ = 20 * S₂ ^ 2 := by rw [(mosteller (by norm_num) p m₂).mp h2]; ring
  refine ⟨e1, e2, by rw [e1, e2]; field_simp, by rw [hS]; field_simp, by norm_num, ?_, by rw [hS]; ring⟩
  rw [e2, e1, hS]; ring
/-- Predpostavke trditve `primer3_razmerje` se dajo izpolniti (podatki naloge). -/
example := primer3_razmerje (S₁ := 1.8) (S₂ := 1.98) (m₁ := 64.8) (m₂ := 78.408) (by norm_num) (by norm_num)
  ((primer3a 64.8).1.mpr rfl) ((primer3b 78.408).2.1.mpr rfl)

/-- Primer 3, korak 6: če se površina poveča s faktorjem k, se masa poveča s faktorjem k² (vsaka višina h > 0); (−1,8)² da isto
maso kot 1,8², a √(…) ni nikoli negativen, zato pogoj S ≥ 0 vrednost −1,8 izključi.
trditev: MAT-SS-2/iracionalne-enacbe#primer3-razlaga
besedilo: »Razlaga rezultata: masa je pod korenom, zato se ob povečanju površine poveča s kvadratom faktorja. Kvadrat negativne površine $-1{,}8$ bi dal isto maso, a negativne površine ni. Pogoj $S \ge 0$ tak »odgovor« izključi.« -/
theorem primer3_razlaga {h S k m m' : ℝ} (hh : 0 < h) (hS : 0 < S) (hk : 0 < k) (e : √(h * m / 3600) = S)
    (e' : √(h * m' / 3600) = k * S) : m' = k ^ 2 * m ∧ 3600 * (-1.8 : ℝ) ^ 2 / 180 = 3600 * 1.8 ^ 2 / 180 ∧
    ¬ ∃ n : ℝ, √(180 * n / 3600) = -1.8 := by
  refine ⟨?_, by norm_num, fun ⟨n, hn⟩ => by linarith [Real.sqrt_nonneg (180 * n / 3600)]⟩
  rw [(mosteller hh hS m).mp e, (mosteller hh (mul_pos hk hS) m').mp e']; ring
/-- Predpostavke trditve `primer3_razlaga` se dajo izpolniti (h = 180, S = 1,8, k = 1,1). -/
example := primer3_razlaga (h := 180) (S := 1.8) (k := 1.1) (m := 64.8) (m' := 78.408) (by norm_num) (by norm_num)
  (by norm_num) ((primer3a 64.8).1.mpr rfl) (by rw [(primer3b 78.408).2.1.mpr rfl]; norm_num)

/-- Primer 3, odgovor: površini 1,8 pripada masa 64,8, površini 1,98 masa m₂ ≈ 78,4, kar je 21 % več.
trditev: MAT-SS-2/iracionalne-enacbe#primer3-odgovor
besedilo: »Odgovor: bolnik bi imel maso $64{,}8\,\mathrm{kg}$; pri površini $1{,}98\,\mathrm{m^2}$ je masa okoli $78{,}4\,\mathrm{kg}$, kar je $21\,\%$ več.« -/
theorem primer3_odgovor {m₁ m₂ : ℝ} (h1 : √(180 * m₁ / 3600) = 1.8) (h2 : √(180 * m₂ / 3600) = 1.98) :
    m₁ = 64.8 ∧ |m₂ - 78.4| < 0.05 ∧ m₂ = 1.21 * m₁ := by
  rw [(primer3a m₁).1.mp h1, (primer3b m₂).2.1.mp h2, abs_lt]; norm_num
/-- Predpostavki trditve `primer3_odgovor` se dasta izpolniti. -/
example := primer3_odgovor ((primer3a 64.8).1.mpr rfl) ((primer3b 78.408).2.1.mpr rfl)

/-- Primer 4: √(5 − x) = x + 1; pogoja −1 ≤ x ≤ 5; 5 − x = x² + 2x + 1, x² + 3x − 4 = (x + 4)(x − 1) = 0;
ostane x = 1 (√4 = 2 = 1 + 1), −4 je navidezna (√9 = 3, desno −3).
trditev: MAT-SS-2/iracionalne-enacbe#primer4
besedilo: »Ostane $x = 1$. Preizkus: $\sqrt{4} = 2$ in $1 + 1 = 2$. Kandidat $x = -4$ ne izpolni pogoja $x \ge -1$: leva stran bi bila $\sqrt{9} = 3$, desna $-3$. To je navidezna rešitev.« -/
theorem primer4 (x : ℝ) : ((0 ≤ 5 - x ∧ √(5 - x) = x + 1) ↔ x = 1) ∧ (√(5 - 1 : ℝ) = √4 ∧ √(4:ℝ) = 2 ∧ (1:ℝ) + 1 = 2) ∧
    ¬ (-1:ℝ) ≤ -4 ∧ √(5 - (-4) : ℝ) = √9 ∧ √(9:ℝ) = 3 ∧ (-4:ℝ) + 1 = -3 := by
  refine ⟨?_, ⟨by norm_num, sqrt4, by norm_num⟩, by norm_num, by norm_num, sqrt9, by norm_num⟩
  constructor
  · rintro ⟨hA, h⟩
    obtain ⟨h1, h2⟩ := (kor_eq hA).mp h
    have : (x - (-4)) * (x - 1) = 0 := by linear_combination -h1
    rcases (produkt_nic _ _ _).mp this with h3 | h3
    · linarith
    · exact h3
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Primer 4, koraki 1–3: pogoja dasta −1 ≤ x ≤ 5, razcep (x + 4)(x − 1) = 0, √9 = 3 ≠ −3.
trditev: MAT-SS-2/iracionalne-enacbe#primer4-koraki
besedilo: »Koren je že osamljen. Pogoja: $5 - x \ge 0$ in $x + 1 \ge 0$, torej $-1 \le x \le 5$.« -/
theorem primer4_koraki (x : ℝ) : ((0 ≤ 5 - x ∧ 0 ≤ x + 1) ↔ (-1 ≤ x ∧ x ≤ 5)) ∧
    x ^ 2 + 3 * x - 4 = (x + 4) * (x - 1) ∧ √(5 - (-4) : ℝ) = 3 ∧ √(5 - (-4) : ℝ) ≠ -4 + 1 := by
  have h9 : √(5 - (-4) : ℝ) = 3 := by norm_num
  refine ⟨⟨fun h => ⟨by linarith [h.2], by linarith [h.1]⟩, fun h => ⟨by linarith [h.2], by linarith [h.1]⟩⟩,
    by ring, h9, by rw [h9]; norm_num⟩

/-- Primer 4, korak 2: pri −1 ≤ x ≤ 5 je enačba enakovredna 5 − x = x² + 2x + 1, urejeno x² + 3x − 4 = 0.
trditev: MAT-SS-2/iracionalne-enacbe#primer4-kvadriranje
besedilo: »Kvadriramo: enačba $5 - x = x^2 + 2x + 1$, urejeno $x^2 + 3x - 4 = 0$.« -/
theorem primer4_kvadriranje (x : ℝ) (h1 : -1 ≤ x) (h2 : x ≤ 5) : (√(5 - x) = x + 1 ↔ 5 - x = x ^ 2 + 2 * x + 1) ∧
    (5 - x = x ^ 2 + 2 * x + 1 ↔ x ^ 2 + 3 * x - 4 = 0) := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [kor_eq (by linarith)]
  exact ⟨fun h => by linear_combination h.1, fun h => ⟨by linear_combination h, by linarith⟩⟩
/-- Predpostavki trditve `primer4_kvadriranje` se dasta izpolniti (x = 1). -/
example := primer4_kvadriranje 1 (by norm_num) (by norm_num)

/-- Primer 4, korak 3: x² + 3x − 4 = (x + 4)(x − 1), kandidata −4 in 1.
trditev: MAT-SS-2/iracionalne-enacbe#primer4-razcep
besedilo: »Razstavimo: $(x + 4)(x - 1) = 0$. Kandidata sta $x = -4$ in $x = 1$.« -/
theorem primer4_razcep (x : ℝ) : x ^ 2 + 3 * x - 4 = (x + 4) * (x - 1) ∧ ((x + 4) * (x - 1) = 0 ↔ x = -4 ∨ x = 1) := by
  refine ⟨by ring, ?_⟩
  rw [← produkt_nic, sub_neg_eq_add]

/-! ## Pogoste napake -/

/-- Pogoste napake: (√(x + 1) + 2)² = x + 1 + 4√(x + 1) + 4 (ne x + 1 + 4) in
(1 + √(x + 4))² = 1 + 2√(x + 4) + x + 4.
trditev: MAT-SS-2/iracionalne-enacbe#dvojni-zmnozek
besedilo: »Vsote ne kvadriraš člen za členom, ker manjka dvojni zmnožek. Najprej osami koren, $\sqrt{x + 1} = x - 2$, šele nato kvadriraj. Enako pri drugem kvadriranju: $\left(1 + \sqrt{x + 4}\right)^2$ ima člen $2\sqrt{x + 4}$.« -/
theorem dvojni_zmnozek (x : ℝ) (h1 : 0 ≤ x + 1) (h4 : 0 ≤ x + 4) :
    (√(x + 1) + 2) ^ 2 = x + 1 + 4 * √(x + 1) + 4 ∧ (1 + √(x + 4)) ^ 2 = 1 + 2 * √(x + 4) + (x + 4) :=
  ⟨by linear_combination Real.sq_sqrt h1, by linear_combination Real.sq_sqrt h4⟩
/-- Predpostavke trditve `dvojni_zmnozek` se dajo izpolniti. -/
example : (0:ℝ) ≤ 0 + 1 ∧ (0:ℝ) ≤ 0 + 4 := by norm_num
/-- Predpostavke trditve `dvojni_zmnozek` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≤ 0 + 1 ∧ (0:ℝ) ≤ 0 + 4 := by norm_num
  dvojni_zmnozek (h1 := w.1) (h4 := w.2)

/-- Pogoste napake: pri √(x + 1) + 2 = x je pravilni prvi korak osamitev √(x + 1) = x − 2.
trditev: MAT-SS-2/iracionalne-enacbe#osamitev
besedilo: »Najprej osami koren, $\sqrt{x + 1} = x - 2$, šele nato kvadriraj.« -/
theorem osamitev (x : ℝ) : √(x + 1) + 2 = x ↔ √(x + 1) = x - 2 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Pogoste napake: po kvadriranju √(x + 6) = x dobimo kandidata 3 in −2, enačbo pa reši le 3.
trditev: MAT-SS-2/iracionalne-enacbe#brez-preizkusa
besedilo: »Kvadriranje doda kandidate, zato za $\sqrt{x + 6} = x$ ostane le $3$.« -/
theorem brez_preizkusa (x : ℝ) : (x + 6 = x ^ 2 ↔ x = 3 ∨ x = -2) ∧ ((0 ≤ x + 6 ∧ √(x + 6) = x) ↔ x = 3) :=
  ⟨(razlaga1_kvadratna x).1.trans (razlaga1_kvadratna x).2.2.1, razlaga1 x⟩

/-- Pogoste napake: −2 izpolni pogoj x + 6 = 4 ≥ 0 in kvadrirano enačbo, ni pa rešitev; pri vsaki enačbi √A = B mora biti B ≥ 0.
trditev: MAT-SS-2/iracionalne-enacbe#korenjenec-ni-dovolj
besedilo: »Pogoj $A \ge 0$ ni dovolj: pri $x = -2$ je $x + 6 = 4 \ge 0$, pa $-2$ vseeno ni rešitev. Koren je nenegativen, zato mora biti nenegativna tudi druga stran, $B \ge 0$.« -/
theorem korenjenec_ni_dovolj : (-2:ℝ) + 6 = 4 ∧ (0:ℝ) ≤ 4 ∧ (-2:ℝ) + 6 = (-2) ^ 2 ∧ √((-2:ℝ) + 6) ≠ -2 ∧
    (∀ A : ℝ, 0 ≤ √A) ∧ ∀ A B : ℝ, √A = B → 0 ≤ B :=
  ⟨by norm_num, by norm_num, by norm_num, preizkus_minus2.2.2, Real.sqrt_nonneg, fun A B => (pogoja A B).2⟩
/-- Predpostavka trditve `korenjenec_ni_dovolj` se da izpolniti (A = 9, B = 3). -/
example := (korenjenec_ni_dovolj.2.2.2.2.2) 9 3 sqrt9

/-- Pogoste napake: x⁴ = 16 ima rešitvi 2 in −2, x³ = −27 rešitev −3; lihi koren negativnega števila obstaja (in je en sam).
trditev: MAT-SS-2/iracionalne-enacbe#plus-minus
besedilo: »Enačba $x^4 = 16$ nima samo rešitve $2$, ampak tudi $-2$. Obratno ima $x^3 = -27$ rešitev $-3$: lihi koren negativnega števila obstaja.« -/
theorem plus_minus : (∀ x : ℝ, x ^ 4 = 16 ↔ x = 2 ∨ x = -2) ∧ (∀ x : ℝ, x ^ 3 = -27 ↔ x = -3) ∧
    ∀ (n : ℕ) (a : ℝ), Odd n → a < 0 → ∃! b : ℝ, b ^ n = a :=
  ⟨razlaga7_sod, fun x => (razlaga7_lih x).2, fun _ a hn _ => ⟨koren _ a, koren_lih_pot hn a, fun b => (koren_lih hn a b).mp⟩⟩
/-- Predpostavki trditve `plus_minus` se dasta izpolniti (n = 3, a = −27). -/
example := (plus_minus.2.2) 3 (-27) ⟨1, rfl⟩ (by norm_num)

/-! ## Povzetek in ponovitev -/

/-- Povzetek: če √A obstaja in je enak B, je A ≥ 0 in B ≥ 0.
trditev: MAT-SS-2/iracionalne-enacbe#povzetek-pogoja
besedilo: »**Pogoja** za $\sqrt{A} = B$: $A \ge 0$ in $B \ge 0$, saj je koren nenegativen.« -/
theorem povzetek_pogoja {A B y : ℝ} (hy : 0 ≤ y) (hA : y ^ 2 = A) (hB : y = B) : 0 ≤ A ∧ 0 ≤ B ∧ √A = B :=
  ⟨hA ▸ sq_nonneg y, hB ▸ hy, by rw [← hA, ← hB]; exact Real.sqrt_sq hy⟩
/-- Predpostavke trditve `povzetek_pogoja` se dajo izpolniti (A = 9, B = 3). -/
example := povzetek_pogoja (A := 9) (B := 3) (y := 3) (by norm_num) (by norm_num) rfl

/-- Povzetek: a² = b² velja natanko pri a = b ali a = −b, zato kvadriranje ni ekvivalentno preoblikovanje.
trditev: MAT-SS-2/iracionalne-enacbe#povzetek-kvadriranje
besedilo: »**Kvadriranje** ni ekvivalentno preoblikovanje: iz $a^2 = b^2$ sledi $a = b$ ali $a = -b$.« -/
theorem povzetek_kvadriranje : (¬ ∀ a b : ℝ, a = b ↔ a ^ 2 = b ^ 2) ∧ ∀ a b : ℝ, a ^ 2 = b ^ 2 ↔ a = b ∨ a = -b :=
  ⟨fun h => absurd ((h (-3) 3).mpr (by norm_num)) (by norm_num), fun _ _ => sq_eq_sq_iff_eq_or_eq_neg⟩

/-- Povzetek: x je navidezna rešitev enačbe √A(x) = B(x) (reši kvadrirano enačbo, prvotne pa ne) natanko tedaj, ko je abscisa
presečišča krivulje y = B(x) z zrcalno krivuljo y = −√A(x), ki ne leži na y = √A(x).
trditev: MAT-SS-2/iracionalne-enacbe#povzetek-zrcalna
besedilo: »Na grafu je navidezna rešitev presečišče z zrcalno krivuljo $y = -\sqrt{A}$.« -/
theorem povzetek_zrcalna (A B : ℝ → ℝ) (x : ℝ) (hA : 0 ≤ A x) : (A x = B x ^ 2 ∧ √(A x) ≠ B x) ↔
    ((x, B x) ∈ Presecisca {t | 0 ≤ A t} B (fun t => -√(A t)) ∧ √(A x) ≠ B x) := by
  simp only [Presecisca, Set.mem_ofPred_eq, true_and, hA]
  rw [kvadriranje_obe_krivulji hA]
  exact ⟨fun ⟨h, n⟩ => ⟨(h.resolve_left n).symm, n⟩, fun ⟨h, n⟩ => ⟨Or.inr h.symm, n⟩⟩
/-- Predpostavka trditve `povzetek_zrcalna` se da izpolniti (√(x + 6) = x, x = −2). -/
example := povzetek_zrcalna (fun x => x + 6) (fun x => x) (-2) (by norm_num)

/-- Povzetek, tabela, 1. vrstica: pri lihem n in vsakem a je x = ⁿ√a edina rešitev enačbe xⁿ = a.
trditev: MAT-SS-2/iracionalne-enacbe#tabela-lih
besedilo: »| lih | vsak | $x = \sqrt[n]{a}$ |« -/
theorem tabela_lih {n : ℕ} (hn : Odd n) (a : ℝ) : {x : ℝ | x ^ n = a} = {koren n a} := by
  ext x; exact koren_lih hn a x
/-- Predpostavka trditve `tabela_lih` se da izpolniti (n = 3, a = −27). -/
example := tabela_lih (n := 3) ⟨1, rfl⟩ (-27)

/-- Povzetek, tabela, 2. vrstica: pri sodem n in a > 0 sta rešitvi natanko ±ⁿ√a in sta različni.
trditev: MAT-SS-2/iracionalne-enacbe#tabela-sod-poz
besedilo: »| sod | $a > 0$ | $x = \pm\sqrt[n]{a}$ |« -/
theorem tabela_sod_poz {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) {a : ℝ} (ha : 0 < a) :
    {x : ℝ | x ^ n = a} = {koren n a, -koren n a} ∧ koren n a ≠ -koren n a := by
  refine ⟨by ext x; exact enacba_sod_poz hn hn0 ha x, fun h => ?_⟩
  have h0 : koren n a = 0 := by linarith
  have := koren_pot hn0 ha.le
  rw [h0, zero_pow hn0] at this; linarith
/-- Predpostavke trditve `tabela_sod_poz` se dajo izpolniti (n = 4, a = 16). -/
example := tabela_sod_poz (n := 4) (a := 16) ⟨2, rfl⟩ (by norm_num) (by norm_num)

/-- Povzetek, tabela, 3. vrstica: pri sodem n in a < 0 je množica realnih rešitev prazna.
trditev: MAT-SS-2/iracionalne-enacbe#tabela-sod-neg
besedilo: »| sod | $a < 0$ | ni realne rešitve |« -/
theorem tabela_sod_neg {n : ℕ} (hn : Even n) {a : ℝ} (ha : a < 0) : {x : ℝ | x ^ n = a} = ∅ :=
  Set.eq_empty_of_forall_notMem fun x hx => enacba_sod_neg hn ha ⟨x, hx⟩
/-- Predpostavki trditve `tabela_sod_neg` se dasta izpolniti (n = 2, a = −4). -/
example := tabela_sod_neg (n := 2) (a := -4) even_two (by norm_num)

/-- Ponovitev: pogoja za √A = B; brez A ≥ 0 korena ni, pri A ≥ 0 in B < 0 pa enačba ne velja.
trditev: MAT-SS-2/iracionalne-enacbe#ponovitev-pogoja
besedilo: »$\sqrt{A} = B$: pogoja $A \ge 0$ in $B \ge 0$ (na pamet)« -/
theorem ponovitev_pogoja (A B : ℝ) : (A < 0 → ¬ ∃ y : ℝ, y ^ 2 = A) ∧ (B < 0 → √A ≠ B) :=
  ⟨fun h ⟨y, hy⟩ => by linarith [sq_nonneg y], fun h e => by linarith [Real.sqrt_nonneg A]⟩
/-- Predpostavki trditve `ponovitev_pogoja` se dasta izpolniti (A = −4 oziroma B = −2). -/
example := And.intro (((ponovitev_pogoja (-4) (-2)).1) (by norm_num)) (((ponovitev_pogoja (-4) (-2)).2) (by norm_num))

/-- Ponovitev: iz √A = B (A ≥ 0) sledi A = B²; obrat ne velja (A = 4, B = −2), zato je potreben preizkus.
trditev: MAT-SS-2/iracionalne-enacbe#ponovitev-kvadriranje
besedilo: »$\sqrt{A} = B \;\Rightarrow\; A = B^2$, nato preizkus (na pamet)« -/
theorem ponovitev_kvadriranje : (∀ A B : ℝ, 0 ≤ A → √A = B → A = B ^ 2) ∧ ∃ A B : ℝ, 0 ≤ A ∧ A = B ^ 2 ∧ √A ≠ B :=
  ⟨fun _ _ h1 h2 => ((kor_eq h1).mp h2).1, 4, -2, by norm_num, by norm_num, by rw [sqrt4]; norm_num⟩
/-- Predpostavki trditve `ponovitev_kvadriranje` se dasta izpolniti (A = 9, B = 3). -/
example := (ponovitev_kvadriranje.1) 9 3 (by norm_num) sqrt9

/-- Ponovitev: pri lihem n ima xⁿ = a natanko rešitev x = ⁿ√a.
trditev: MAT-SS-2/iracionalne-enacbe#ponovitev-lih
besedilo: »$x^n = a$, lihi $n$: $x = \sqrt[n]{a}$ (na pamet)« -/
theorem ponovitev_lih {n : ℕ} (hn : Odd n) (a x : ℝ) : x ^ n = a ↔ x = koren n a := koren_lih hn a x
/-- Predpostavka trditve `ponovitev_lih` se da izpolniti (n = 3, a = 8). -/
example := ponovitev_lih (n := 3) ⟨1, rfl⟩ 8 2

/-- Ponovitev: pri sodem n in a > 0 ima xⁿ = a natanko rešitvi x = ±ⁿ√a.
trditev: MAT-SS-2/iracionalne-enacbe#ponovitev-sod
besedilo: »$x^n = a$, sodi $n$, $a > 0$: $x = \pm\sqrt[n]{a}$ (na pamet)« -/
theorem ponovitev_sod {n : ℕ} (hn : Even n) (hn0 : n ≠ 0) {a : ℝ} (ha : 0 < a) (x : ℝ) :
    x ^ n = a ↔ x = koren n a ∨ x = -koren n a := enacba_sod_poz hn hn0 ha x
/-- Predpostavke trditve `ponovitev_sod` se dajo izpolniti (n = 4, a = 16). -/
example := ponovitev_sod (n := 4) (a := 16) ⟨2, rfl⟩ (by norm_num) (by norm_num) 2

/-- Pazi na: A ≥ 0 in A = B² ne zadoščata (A = 4, B = −2); skupaj z B ≥ 0 pa dasta √A = B, in ta pogoj je nujen.
trditev: MAT-SS-2/iracionalne-enacbe#pazi-pogoj
besedilo: »Pogoj $A \ge 0$ ni dovolj: tudi druga stran mora biti $B \ge 0$.« -/
theorem pazi_pogoj : (¬ ∀ A B : ℝ, 0 ≤ A → A = B ^ 2 → √A = B) ∧ ∀ A B : ℝ, 0 ≤ A → A = B ^ 2 → (√A = B ↔ 0 ≤ B) := by
  refine ⟨fun h => ?_, fun A B h1 h2 => ⟨(pogoja A B).2, fun h3 => (kor_eq h1).mpr ⟨h2, h3⟩⟩⟩
  have := h 4 (-2) (by norm_num) (by norm_num)
  rw [sqrt4] at this; norm_num at this
/-- Predpostavki trditve `pazi_pogoj` se dasta izpolniti (A = 9, B = 3). -/
example := (pazi_pogoj.2) 9 3 (by norm_num) (by norm_num)

/-! ## Za maturo -/

/-- Naloga 1: (x − 1)⁴ = 625 ⇔ x − 1 = ±∜625 = ±5 ⇔ x = 6 ali x = −4.
trditev: MAT-SS-2/iracionalne-enacbe#matura1
besedilo: »zato je $x - 1 = \sqrt[4]{625} = 5$ ali $x - 1 = -\sqrt[4]{625} = -5$. 2. Od tod je $x = 6$ ali $x = -4$.« -/
theorem matura1 (x : ℝ) : koren 4 625 = 5 ∧ ((x - 1) ^ 4 = 625 ↔ x - 1 = 5 ∨ x - 1 = -5) ∧
    ((x - 1) ^ 4 = 625 ↔ x = 6 ∨ x = -4) := by
  have k : koren 4 625 = 5 := koren_eq (by norm_num) (by norm_num) (by norm_num)
  have e : (x - 1) ^ 4 = 625 ↔ x - 1 = 5 ∨ x - 1 = -5 := by
    rw [enacba_sod_poz ⟨2, rfl⟩ (by norm_num) (by norm_num), k]
  refine ⟨k, e, ?_⟩
  rw [e]; constructor <;> rintro (h | h)
  · left; linarith
  · right; linarith
  · left; linarith
  · right; linarith

/-- Naloga 1, korak 1: 4 je sod in 625 > 0, zato je (x − 1)⁴ = 625 natanko pri x − 1 = ∜625 = 5 ali x − 1 = −∜625 = −5.
trditev: MAT-SS-2/iracionalne-enacbe#matura1-koren
besedilo: »Eksponent $4$ je sod in $625 > 0$, zato je $x - 1 = \sqrt[4]{625} = 5$ ali $x - 1 = -\sqrt[4]{625} = -5$.« -/
theorem matura1_koren (x : ℝ) : Even 4 ∧ (0:ℝ) < 625 ∧ koren 4 625 = 5 ∧ -koren 4 625 = -5 ∧
    ((x - 1) ^ 4 = 625 ↔ x - 1 = koren 4 625 ∨ x - 1 = -koren 4 625) :=
  ⟨⟨2, rfl⟩, by norm_num, (matura1 x).1, by rw [(matura1 x).1], enacba_sod_poz ⟨2, rfl⟩ (by norm_num) (by norm_num) _⟩

/-- Naloga 1, korak 2: x − 1 = 5 da x = 6, x − 1 = −5 da x = −4.
trditev: MAT-SS-2/iracionalne-enacbe#matura1-x
besedilo: »Od tod je $x = 6$ ali $x = -4$.« -/
theorem matura1_x (x : ℝ) : (x - 1 = 5 ↔ x = 6) ∧ (x - 1 = -5 ↔ x = -4) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Naloga 1, razstavljanje: u² − 625 = (u − 25)(u + 25), (x − 1)² − 25 = (x − 6)(x + 4),
(x − 1)⁴ − 625 = (x − 6)(x + 4)((x − 1)² + 25), (x − 1)² + 25 ≥ 25 ni nikoli nič.
trditev: MAT-SS-2/iracionalne-enacbe#matura1-razstavljanje
besedilo: »Z oznako $u = (x - 1)^2$ je $u^2 - 625 = (u - 25)(u + 25)$, prvi faktor pa je spet razlika kvadratov: $(x - 1)^2 - 25 = (x - 6)(x + 4)$. Zato je $(x - 1)^4 - 625 = (x - 6)(x + 4)\left((x - 1)^2 + 25\right)$. Faktor $(x - 1)^2 + 25 \ge 25$ ni nikoli nič« -/
theorem matura1_razstavljanje (x u : ℝ) : u ^ 2 - 625 = (u - 25) * (u + 25) ∧ (x - 1) ^ 2 - 25 = (x - 6) * (x + 4) ∧
    (x - 1) ^ 4 - 625 = (x - 6) * (x + 4) * ((x - 1) ^ 2 + 25) ∧ 25 ≤ (x - 1) ^ 2 + 25 ∧
    ((x - 1) ^ 2 - 25) * ((x - 1) ^ 2 + 25) = (x - 1) ^ 4 - 625 :=
  ⟨by ring, by ring, by ring, by nlinarith [sq_nonneg (x - 1)], by ring⟩

/-- Naloga 1, odgovor: množica realnih rešitev enačbe (x − 1)⁴ = 625 je {6, −4}.
trditev: MAT-SS-2/iracionalne-enacbe#matura1-odgovor
besedilo: »Odgovor: $x = 6$ ali $x = -4$.« -/
theorem matura1_odgovor : {x : ℝ | (x - 1) ^ 4 = 625} = {6, -4} := by
  ext x; exact (matura1 x).2.2

/-- Naloga 2 a): kubiranje je ekvivalentno (a³ = b³ ⇔ a = b); ∛(x² − 9) = −2 ⇔ x² − 9 = (−2)³ = −8 ⇔ x² = 1 ⇔
x = ±1; preizkus ∛(−8) = −2.
trditev: MAT-SS-2/iracionalne-enacbe#matura2a
besedilo: »Kubični koren obstaja za vsako realno število, kubiranje pa je ekvivalentno preoblikovanje, ker iz $a^3 = b^3$ sledi $a = b$. Kubiramo: $x^2 - 9 = (-2)^3 = -8$. 2. a) Od tod je $x^2 = 1$, torej $x = 1$ ali $x = -1$. 3. a) Preizkus: pri obeh je $x^2 - 9 = -8$ in $\sqrt[3]{-8} = -2$. Obe števili sta rešitvi.« -/
theorem matura2a (x : ℝ) : (∀ a b : ℝ, a ^ 3 = b ^ 3 ↔ a = b) ∧
    (koren 3 (x ^ 2 - 9) = -2 ↔ x ^ 2 - 9 = (-2) ^ 3) ∧ ((-2:ℝ) ^ 3 = -8) ∧
    (koren 3 (x ^ 2 - 9) = -2 ↔ x = 1 ∨ x = -1) ∧ koren 3 (-8) = -2 := by
  have h3 : Odd 3 := ⟨1, rfl⟩
  have e : koren 3 (x ^ 2 - 9) = -2 ↔ x ^ 2 - 9 = (-2) ^ 3 := by
    rw [eq_comm, ← koren_lih h3, eq_comm]
  refine ⟨fun a b => h3.pow_inj, e, by norm_num, ?_, ((koren_lih h3 _ _).mp (by norm_num)).symm⟩
  rw [e]
  constructor
  · intro h
    have : (x - 1) * (x - (-1)) = 0 := by linear_combination h
    exact (produkt_nic _ _ _).mp this
  · rintro (rfl | rfl) <;> norm_num

/-- Naloga 2 a), korak 1: vsako realno število ima natanko en kubični koren; a³ = b³ ⇔ a = b; kubiranje enačbe
∛(x² − 9) = −2 je zato enakovredno in da x² − 9 = (−2)³ = −8.
trditev: MAT-SS-2/iracionalne-enacbe#matura2a-kubiranje
besedilo: »a) Kubični koren obstaja za vsako realno število, kubiranje pa je ekvivalentno preoblikovanje, ker iz $a^3 = b^3$ sledi $a = b$. Kubiramo: $x^2 - 9 = (-2)^3 = -8$.« -/
theorem matura2a_kubiranje (x : ℝ) : (∀ a : ℝ, ∃! b : ℝ, b ^ 3 = a) ∧ (∀ a b : ℝ, a ^ 3 = b ^ 3 ↔ a = b) ∧
    (koren 3 (x ^ 2 - 9) = -2 ↔ x ^ 2 - 9 = (-2) ^ 3) ∧ (-2:ℝ) ^ 3 = -8 :=
  have h3 : Odd 3 := ⟨1, rfl⟩
  ⟨fun a => ⟨koren 3 a, koren_lih_pot h3 a, fun b => (koren_lih h3 a b).mp⟩, (matura2a x).1, (matura2a x).2.1, by norm_num⟩

/-- Naloga 2 a), korak 2: x² − 9 = −8 ⇔ x² = 1 ⇔ x = 1 ali x = −1.
trditev: MAT-SS-2/iracionalne-enacbe#matura2a-x
besedilo: »a) Od tod je $x^2 = 1$, torej $x = 1$ ali $x = -1$.« -/
theorem matura2a_x (x : ℝ) : (x ^ 2 - 9 = -8 ↔ x ^ 2 = 1) ∧ (x ^ 2 = 1 ↔ x = 1 ∨ x = -1) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => (produkt_nic 1 (-1) x).mp (by linear_combination h),
    by rintro (rfl | rfl) <;> norm_num⟩⟩

/-- Naloga 2 a), korak 3: pri x = 1 in x = −1 je x² − 9 = −8 in ∛(−8) = −2, torej sta obe rešitvi.
trditev: MAT-SS-2/iracionalne-enacbe#matura2a-preizkus
besedilo: »a) Preizkus: pri obeh je $x^2 - 9 = -8$ in $\sqrt[3]{-8} = -2$. Obe števili sta rešitvi.« -/
theorem matura2a_preizkus : (1:ℝ) ^ 2 - 9 = -8 ∧ (-1:ℝ) ^ 2 - 9 = -8 ∧ koren 3 (-8) = -2 ∧
    koren 3 (1 ^ 2 - 9) = -2 ∧ koren 3 ((-1) ^ 2 - 9) = -2 :=
  ⟨by norm_num, by norm_num, (matura2a 1).2.2.2.2, (matura2a 1).2.2.2.1.mpr (Or.inl rfl), (matura2a (-1)).2.2.2.1.mpr (Or.inr rfl)⟩

/-- Naloga 2 b): √(x² − 9) = −2 nima rešitve (koren je nenegativen); kvadriranje bi dalo x² − 9 = 4,
x = ±√13, ki ju preizkus izloči (√(13 − 9) = 2 ≠ −2).
trditev: MAT-SS-2/iracionalne-enacbe#matura2b
besedilo: »b) Kvadratni koren je vedno nenegativen, zato ne more biti enak $-2$. Enačba nima rešitve. (Kvadriranje bi dalo kandidata $x = \pm\sqrt{13}$, ki ju preizkus izloči.)« -/
theorem matura2b (x : ℝ) : ¬ (√(x ^ 2 - 9) = -2) ∧ (x ^ 2 - 9 = 4 ↔ x = √13 ∨ x = -√13) ∧
    √(√13 ^ 2 - 9 : ℝ) = 2 := by
  have h13 : √(13:ℝ) ^ 2 = 13 := Real.sq_sqrt (by norm_num)
  refine ⟨fun h => by linarith [Real.sqrt_nonneg (x ^ 2 - 9)], ?_, ?_⟩
  · rw [← sq_eq_sq_iff_eq_or_eq_neg, h13]; constructor <;> intro h <;> linarith
  · rw [h13]; norm_num

/-- Naloga 2 c): pogoja x² − 9 ≥ 0 in x − 1 ≥ 0 dasta x ≥ 3; √(x² − 9) = x − 1 ⇔ x = 5
(x² − 9 = x² − 2x + 1, 2x = 10; preizkus √16 = 4 = 5 − 1).
trditev: MAT-SS-2/iracionalne-enacbe#matura2c
besedilo: »Pogoja: $x^2 - 9 \ge 0$ in $x - 1 \ge 0$; skupaj velja $x \ge 3$.« -/
theorem matura2c (x : ℝ) : ((0 ≤ x ^ 2 - 9 ∧ 0 ≤ x - 1) ↔ 3 ≤ x) ∧
    ((0 ≤ x ^ 2 - 9 ∧ √(x ^ 2 - 9) = x - 1) ↔ x = 5) := by
  refine ⟨⟨fun ⟨h1, h2⟩ => by nlinarith, fun h => ⟨by nlinarith, by linarith⟩⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨hA, h⟩
    obtain ⟨h1, _⟩ := (kor_eq hA).mp h
    have : 2 * x = 10 := by linear_combination h1
    linarith
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Naloga 2 c), korak 6: pri x ≥ 3 je enačba enakovredna x² − 9 = x² − 2x + 1, ta 2x = 10 in x = 5; 5 izpolni pogoj, √16 = 4 = 5 − 1.
trditev: MAT-SS-2/iracionalne-enacbe#matura2c-kvadriranje
besedilo: »c) Kvadriramo: $x^2 - 9 = x^2 - 2x + 1$, torej $2x = 10$ in $x = 5$. Število $5$ izpolni pogoj; preizkus: $\sqrt{25 - 9} = \sqrt{16} = 4 = 5 - 1$.« -/
theorem matura2c_kvadriranje (x : ℝ) : (3 ≤ x → (√(x ^ 2 - 9) = x - 1 ↔ x ^ 2 - 9 = x ^ 2 - 2 * x + 1)) ∧
    (x ^ 2 - 9 = x ^ 2 - 2 * x + 1 ↔ 2 * x = 10) ∧ (2 * x = 10 ↔ x = 5) ∧ (3:ℝ) ≤ 5 ∧ (5:ℝ) ^ 2 = 25 ∧
    √(25 - 9 : ℝ) = √16 ∧ √(16:ℝ) = 4 ∧ (4:ℝ) = 5 - 1 := by
  refine ⟨fun hx => ?_, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num, by norm_num, by norm_num, sqrt16, by norm_num⟩
  rw [kor_eq (by nlinarith)]
  exact ⟨fun h => by linear_combination h.1, fun h => ⟨by linear_combination h, by linarith⟩⟩
/-- Predpostavka trditve `matura2c_kvadriranje` se da izpolniti (x = 5). -/
example := ((matura2c_kvadriranje 5).1) (by norm_num)

/-- Naloga 2, odgovor: množice realnih rešitev so {1, −1}, ∅ in {5}.
trditev: MAT-SS-2/iracionalne-enacbe#matura2-odgovor
besedilo: »Odgovor: a) $x = 1$ ali $x = -1$; b) enačba nima realne rešitve; c) $x = 5$.« -/
theorem matura2_odgovor : {x : ℝ | koren 3 (x ^ 2 - 9) = -2} = {1, -1} ∧ {x : ℝ | √(x ^ 2 - 9) = -2} = ∅ ∧
    {x : ℝ | 0 ≤ x ^ 2 - 9 ∧ √(x ^ 2 - 9) = x - 1} = {5} := by
  refine ⟨?_, Set.eq_empty_of_forall_notMem fun x => (matura2b x).1, ?_⟩
  · ext x; exact (matura2a x).2.2.2.1
  · ext x; exact (matura2c x).2

/-- Naloga 3 a), korak 1: koren iz x + 5 obstaja natanko na [−5, ∞), koren iz x − 2 natanko na [2, ∞).
trditev: MAT-SS-2/iracionalne-enacbe#matura3a-obmocji
besedilo: »a) Korenjenca morata biti nenegativna: $x + 5 \ge 0$ da $D_f = [-5, \infty)$, $x - 2 \ge 0$ da $D_g = [2, \infty)$.« -/
theorem matura3a_obmocji : {x : ℝ | ∃ y : ℝ, 0 ≤ y ∧ y ^ 2 = x + 5} = Set.Ici (-5) ∧
    {x : ℝ | ∃ y : ℝ, 0 ≤ y ∧ y ^ 2 = x - 2} = Set.Ici 2 := by
  constructor
  · ext x; rw [Set.mem_ofPred_eq, (pogoja (x + 5) 0).1, Set.mem_Ici]; constructor <;> intro h <;> linarith
  · ext x; rw [Set.mem_ofPred_eq, (pogoja (x - 2) 0).1, Set.mem_Ici]; constructor <;> intro h <;> linarith

/-- Naloga 3 a): D_f = [−5, ∞), D_g = [2, ∞), presek [2, ∞).
trditev: MAT-SS-2/iracionalne-enacbe#matura3a
besedilo: »Korenjenca morata biti nenegativna: $x + 5 \ge 0$ da $D_f = [-5, \infty)$, $x - 2 \ge 0$ da $D_g = [2, \infty)$. 2. a) Obe funkciji sta definirani na preseku $[2, \infty)$.« -/
theorem matura3a : {x : ℝ | 0 ≤ x + 5} = Set.Ici (-5) ∧ {x : ℝ | 0 ≤ x - 2} = Set.Ici 2 ∧
    Set.Ici (-5 : ℝ) ∩ Set.Ici 2 = Set.Ici 2 := by
  refine ⟨?_, ?_, ?_⟩
  · ext x; simp only [Set.mem_ofPred_eq, Set.mem_Ici]; constructor <;> intro h <;> linarith
  · ext x; simp only [Set.mem_ofPred_eq, Set.mem_Ici]; constructor <;> intro h <;> linarith
  · exact Set.inter_eq_right.mpr (Set.Ici_subset_Ici.mpr (by norm_num))

/-- Naloga 3 a), korak 2: preseka območij [−5, ∞) in [2, ∞) je [2, ∞).
trditev: MAT-SS-2/iracionalne-enacbe#matura3a-presek
besedilo: »a) Obe funkciji sta definirani na preseku $[2, \infty)$.« -/
theorem matura3a_presek : {x : ℝ | 0 ≤ x + 5} ∩ {x : ℝ | 0 ≤ x - 2} = Set.Ici 2 := by
  rw [matura3a.1, matura3a.2.1, matura3a.2.2]

/-- Naloga 3 b), korak 3: pri x ≥ 2 je desna stran pozitivna, zato je kvadriranje enakovredno in nov pogoj ne nastane.
trditev: MAT-SS-2/iracionalne-enacbe#matura3b-pogoj
besedilo: »b) Rešujemo $\sqrt{x + 5} = 1 + \sqrt{x - 2}$ za $x \ge 2$. Prvi koren je osamljen, desna stran je pozitivna, zato nov pogoj ne nastane.« -/
theorem matura3b_pogoj (x : ℝ) (hx : 2 ≤ x) : 0 < 1 + √(x - 2) ∧
    (√(x + 5) = 1 + √(x - 2) ↔ x + 5 = (1 + √(x - 2)) ^ 2) := by
  have h : 0 < 1 + √(x - 2) := by positivity
  refine ⟨h, ?_⟩
  rw [kor_eq (by linarith)]; exact ⟨fun h => h.1, fun e => ⟨e, h.le⟩⟩
/-- Predpostavka trditve `matura3b_pogoj` se da izpolniti (x = 11). -/
example := matura3b_pogoj 11 (by norm_num)

/-- Naloga 3 b), korak 4: kvadriranje da x + 5 = 1 + 2√(x − 2) + x − 2, urejeno 6 = 2√(x − 2) oziroma √(x − 2) = 3.
trditev: MAT-SS-2/iracionalne-enacbe#matura3b-prvo
besedilo: »b) Kvadriramo, desno po obrazcu za kvadrat vsote: $x + 5 = 1 + 2\sqrt{x - 2} + x - 2$, urejeno $6 = 2\sqrt{x - 2}$ oziroma $\sqrt{x - 2} = 3$.« -/
theorem matura3b_prvo (x : ℝ) (hx : 2 ≤ x) : (√(x + 5) = 1 + √(x - 2) ↔ x + 5 = 1 + 2 * √(x - 2) + x - 2) ∧
    (x + 5 = 1 + 2 * √(x - 2) + x - 2 ↔ 6 = 2 * √(x - 2)) ∧ (6 = 2 * √(x - 2) ↔ √(x - 2) = 3) := by
  have e : (1 + √(x - 2)) ^ 2 = 1 + 2 * √(x - 2) + x - 2 := by
    linear_combination Real.sq_sqrt (show 0 ≤ x - 2 by linarith)
  refine ⟨by rw [(matura3b_pogoj x hx).2, e], ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩⟩
/-- Predpostavka trditve `matura3b_prvo` se da izpolniti (x = 11). -/
example := matura3b_prvo 11 (by norm_num)

/-- Naloga 3 b), korak 5: √(x − 2) = 3 je pri x ≥ 2 enakovredna x − 2 = 9, torej x = 11.
trditev: MAT-SS-2/iracionalne-enacbe#matura3b-drugo
besedilo: »b) Kvadriramo še enkrat: $x - 2 = 9$, torej $x = 11$.« -/
theorem matura3b_drugo (x : ℝ) (hx : 2 ≤ x) : (√(x - 2) = 3 ↔ x - 2 = 9) ∧ (x - 2 = 9 ↔ x = 11) := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [kor_eq (by linarith)]; norm_num
/-- Predpostavka trditve `matura3b_drugo` se da izpolniti (x = 11). -/
example := matura3b_drugo 11 (by norm_num)

/-- Naloga 3 b): za x ≥ 2 je √(x + 5) = 1 + √(x − 2) ⇔ x = 11 (x + 5 = 1 + 2√(x − 2) + x − 2, 6 = 2√(x − 2),
√(x − 2) = 3, x − 2 = 9); f(11) = √16 = 4, g(11) = 1 + √9 = 4, presečišče P(11, 4).
trditev: MAT-SS-2/iracionalne-enacbe#matura3b
besedilo: »b) $f(11) = \sqrt{16} = 4$ in $g(11) = 1 + \sqrt{9} = 4$; preizkus se ujema. Presečišče je $P(11, 4)$.« -/
theorem matura3b (x : ℝ) : ((2 ≤ x ∧ √(x + 5) = 1 + √(x - 2)) ↔ x = 11) ∧ √((11:ℝ) + 5) = 4 ∧
    1 + √((11:ℝ) - 2) = 4 := by
  refine ⟨⟨?_, ?_⟩, by norm_num, by norm_num⟩
  · rintro ⟨hx, h⟩
    have hB : 0 ≤ x - 2 := by linarith
    have hs := Real.sq_sqrt hB
    obtain ⟨h1, _⟩ := (kor_eq (show 0 ≤ x + 5 by linarith)).mp h
    have h2 : x + 5 = 1 + 2 * √(x - 2) + (x - 2) := by rw [h1]; linear_combination hs
    have h3 : √(x - 2) = 3 := by linarith
    have h4 := ((kor_eq hB).mp h3).1
    linarith
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Naloga 3 c), korak 7: pogoja x + 5 ≥ 0 in x − 1 ≥ 0 sta skupaj x ≥ 1, in vsaka rešitev enačbe √(x + 5) = x − 1 ju izpolni.
trditev: MAT-SS-2/iracionalne-enacbe#matura3c-pogoja
besedilo: »c) Rešujemo $\sqrt{x + 5} = x - 1$. Pogoja: $x + 5 \ge 0$ in $x - 1 \ge 0$, skupaj $x \ge 1$.« -/
theorem matura3c_pogoja (x : ℝ) : ((0 ≤ x + 5 ∧ 0 ≤ x - 1) ↔ 1 ≤ x) ∧ (√(x + 5) = x - 1 → 1 ≤ x) :=
  ⟨⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩, fun h => by linarith [Real.sqrt_nonneg (x + 5)]⟩
/-- Predpostavka trditve `matura3c_pogoja` se da izpolniti (x = 4). -/
example := ((matura3c_pogoja 4).2) (by norm_num)

/-- Naloga 3 c), korak 8: pri x ≥ 1 je enačba enakovredna x + 5 = x² − 2x + 1, urejeno x² − 3x − 4 = (x − 4)(x + 1) = 0;
kandidata 4 in −1.
trditev: MAT-SS-2/iracionalne-enacbe#matura3c-kvadriranje
besedilo: »c) Kvadriramo: $x + 5 = x^2 - 2x + 1$, urejeno $x^2 - 3x - 4 = 0$, razstavljeno $(x - 4)(x + 1) = 0$. Kandidata sta $x = 4$ in $x = -1$.« -/
theorem matura3c_kvadriranje (x : ℝ) : (1 ≤ x → (√(x + 5) = x - 1 ↔ x + 5 = x ^ 2 - 2 * x + 1)) ∧
    (x + 5 = x ^ 2 - 2 * x + 1 ↔ x ^ 2 - 3 * x - 4 = 0) ∧ x ^ 2 - 3 * x - 4 = (x - 4) * (x + 1) ∧
    ((x - 4) * (x + 1) = 0 ↔ x = 4 ∨ x = -1) := by
  refine ⟨fun hx => ?_, ⟨fun h => by linarith, fun h => by linarith⟩, by ring, by rw [← produkt_nic, sub_neg_eq_add]⟩
  rw [kor_eq (by linarith)]
  exact ⟨fun h => by linear_combination h.1, fun h => ⟨by linear_combination h, by linarith⟩⟩
/-- Predpostavka trditve `matura3c_kvadriranje` se da izpolniti (x = 4). -/
example := ((matura3c_kvadriranje 4).1) (by norm_num)

/-- Naloga 3 c): pogoj x ≥ 1; x + 5 = x² − 2x + 1, x² − 3x − 4 = (x − 4)(x + 1) = 0; √(x + 5) = x − 1 ⇔ x = 4
(√9 = 3 = 4 − 1, presečišče (4, 3)); kandidat −1 je presečišče premice s krivuljo y = −√(x + 5) (−√4 = −2).
trditev: MAT-SS-2/iracionalne-enacbe#matura3c
besedilo: »c) Kandidat $-1$ ne izpolni pogoja $x \ge 1$: pri njem je $\sqrt{4} = 2$, desna stran pa $-2$. To je presečišče premice s krivuljo $y = -\sqrt{x + 5}$, zato je navidezna rešitev. Za $x = 4$ je $\sqrt{9} = 3 = 4 - 1$.« -/
theorem matura3c (x : ℝ) : ((0 ≤ x + 5 ∧ √(x + 5) = x - 1) ↔ x = 4) ∧ x ^ 2 - 3 * x - 4 = (x - 4) * (x + 1) ∧
    -√((-1:ℝ) + 5) = -1 - 1 ∧ √((4:ℝ) + 5) = 4 - 1 ∧ ¬ (1:ℝ) ≤ -1 ∧ √((-1:ℝ) + 5) = √4 ∧ √(4:ℝ) = 2 ∧ (-1:ℝ) - 1 = -2 := by
  refine ⟨⟨?_, ?_⟩, by ring, by norm_num, by norm_num, by norm_num, by norm_num, sqrt4, by norm_num⟩
  · rintro ⟨hA, h⟩
    obtain ⟨h1, h2⟩ := (kor_eq hA).mp h
    have : (x - 4) * (x - (-1)) = 0 := by linear_combination -h1
    rcases (produkt_nic _ _ _).mp this with h3 | h3
    · exact h3
    · linarith
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Naloga 3, odgovor: D_f = [−5, ∞), D_g = [2, ∞), presek [2, ∞); edino presečišče grafov f in g je (11, 4), edino presečišče
grafa f s premico y = x − 1 je (4, 3); −1 reši kvadrirano enačbo, prvotne pa ne.
trditev: MAT-SS-2/iracionalne-enacbe#matura3-odgovor
besedilo: »Odgovor: $D_f = [-5, \infty)$, $D_g = [2, \infty)$, obe sta definirani na $[2, \infty)$; grafa $f$ in $g$ se sekata v $P(11, 4)$; graf $f$ seka premico $y = x - 1$ v točki $(4, 3)$, kandidat $x = -1$ je navidezen.« -/
theorem matura3_odgovor : {x : ℝ | 0 ≤ x + 5} = Set.Ici (-5) ∧ {x : ℝ | 0 ≤ x - 2} = Set.Ici 2 ∧
    {x : ℝ | 0 ≤ x + 5} ∩ {x : ℝ | 0 ≤ x - 2} = Set.Ici 2 ∧
    Presecisca (Set.Ici 2) (fun x => √(x + 5)) (fun x => 1 + √(x - 2)) = {((11:ℝ), (4:ℝ))} ∧
    Presecisca (Set.Ici (-5)) (fun x => √(x + 5)) (fun x => x - 1) = {((4:ℝ), (3:ℝ))} ∧
    ((-1:ℝ) + 5 = (-1 - 1) ^ 2 ∧ √((-1:ℝ) + 5) ≠ -1 - 1) := by
  refine ⟨matura3a.1, matura3a.2.1, matura3a_presek, ?_, ?_, by norm_num, by norm_num⟩
  · ext ⟨x, y⟩
    simp only [Presecisca, Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq, Set.mem_Ici]
    constructor
    · rintro ⟨h1, h2, h3⟩
      have hx := (matura3b x).1.mp ⟨h1, h2.symm.trans h3⟩
      subst hx; exact ⟨rfl, h2.trans (matura3b 11).2.1⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨by norm_num, (matura3b 11).2.1.symm, (matura3b 11).2.2.symm⟩
  · ext ⟨x, y⟩
    simp only [Presecisca, Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq, Set.mem_Ici]
    constructor
    · rintro ⟨h1, h2, h3⟩
      have hx := (matura3c x).1.mp ⟨by linarith, h2.symm.trans h3⟩
      subst hx; exact ⟨rfl, by rw [h3]; norm_num⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨by norm_num, by rw [(matura3c 4).2.2.2.1]; norm_num, by norm_num⟩

/-- Ustno vprašanje 1: enačba A = B², dobljena iz √A = B, reši tudi −√A = B (glej `kvadriranje_obe_krivulji`);
navidezne rešitve izloči pogoj B ≥ 0 (glej `kor_eq`).
trditev: MAT-SS-2/iracionalne-enacbe#ustno1
besedilo: »Enačbi $A = B^2$, ki jo dobimo iz $\sqrt{A} = B$, zadoščajo tudi rešitve enačbe $-\sqrt{A} = B$, zato so rešitve enačbe $A = B^2$ le kandidati. Navidezne rešitve izločimo s pogojem $B \ge 0$ ali s preizkusom v prvotni enačbi.« -/
theorem ustno1 {A B : ℝ} (hA : 0 ≤ A) : (√A = B → A = B ^ 2) ∧ (-√A = B → A = B ^ 2) ∧ (√A = B ↔ A = B ^ 2 ∧ 0 ≤ B) := by
  refine ⟨fun h => ((kor_eq hA).mp h).1, fun h => ?_, kor_eq hA⟩
  rw [← h, neg_sq, Real.sq_sqrt hA]
/-- Predpostavke trditve `ustno1` se dajo izpolniti. -/
example : (0:ℝ) ≤ 1 := by norm_num
/-- Predpostavke trditve `ustno1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ≤ 1 := by norm_num
  ustno1 (B := 0) (hA := w)

/-- Ustno vprašanje 2: √(2x + 1) = −x − 1 nima rešitve; kvadriranje da 2x + 1 = x² + 2x + 1, x² = 0, kandidat 0,
ki ga preizkus izloči (√1 = 1 ≠ −1); pogoj korena 2x + 1 ≥ 0 je x ≥ −1/2, pogoj desne strani −x − 1 ≥ 0 je
x ≤ −1, in pogoja se izključujeta.
trditev: MAT-SS-2/iracionalne-enacbe#ustno2
besedilo: »Primer je enačba $\sqrt{2x + 1} = -x - 1$. Po kvadriranju dobimo $2x + 1 = x^2 + 2x + 1$, torej $x^2 = 0$ in kandidata $x = 0$. Preizkus da na levi strani $\sqrt{1} = 1$, na desni pa $-1$, zato $0$ ni rešitev. Že pogoja $2x + 1 \ge 0$ in $-x - 1 \ge 0$ zahtevata $x \ge -\frac{1}{2}$ in $x \le -1$, kar se izključuje, zato enačba nima rešitve.« -/
theorem ustno2 : (¬ ∃ x : ℝ, 0 ≤ 2 * x + 1 ∧ √(2 * x + 1) = -x - 1) ∧
    (∀ x : ℝ, 2 * x + 1 = (-x - 1) ^ 2 ↔ x = 0) ∧ √(2 * 0 + 1 : ℝ) ≠ -0 - 1 ∧
    (∀ x : ℝ, 0 ≤ 2 * x + 1 ↔ -1 / 2 ≤ x) ∧ (∀ x : ℝ, 0 ≤ -x - 1 ↔ x ≤ -1) ∧
    ¬ ∃ x : ℝ, 0 ≤ 2 * x + 1 ∧ 0 ≤ -x - 1 := by
  refine ⟨?_, fun x => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by norm_num,
    fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun x => ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  · rintro ⟨x, hA, h⟩
    have := ((kor_eq hA).mp h).2; linarith
  · have : x ^ 2 = 0 := by linear_combination -h
    exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp this
  · rintro ⟨x, h1, h2⟩; linarith

/-- Ustno vprašanje 3: x⁴ − 81 = (x² − 9)(x² + 9) = (x − 3)(x + 3)(x² + 9), x² + 9 ni nikoli nič; x⁴ = 81 ⇔
x = ±∜81 = ±3.
trditev: MAT-SS-2/iracionalne-enacbe#ustno3
besedilo: »$x^4 - 81 = (x^2 - 9)(x^2 + 9) = (x - 3)(x + 3)(x^2 + 9)$. Faktor $x^2 + 9$ ni nikoli nič, zato sta rešitvi $3$ in $-3$, enako kot s korenjenjem $x = \pm\sqrt[4]{81}$.« -/
theorem ustno3 (x : ℝ) : x ^ 4 - 81 = (x ^ 2 - 9) * (x ^ 2 + 9) ∧ (x ^ 2 - 9) * (x ^ 2 + 9) = (x - 3) * (x + 3) * (x ^ 2 + 9) ∧
    x ^ 2 + 9 ≠ 0 ∧ koren 4 81 = 3 ∧ (x ^ 4 = 81 ↔ x = 3 ∨ x = -3) := by
  have k : koren 4 81 = 3 := koren_eq (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by ring, by ring, by positivity, k, ?_⟩
  rw [enacba_sod_poz ⟨2, rfl⟩ (by norm_num) (by norm_num), k]

/-! ## Drugače: Bolj natančno -/

/-- Analogija: kvadriranje rešitev nikoli ne izgubi: vsaka rešitev enačbe F(x) = G(x) reši tudi F(x)² = G(x)².
trditev: MAT-SS-2/iracionalne-enacbe#kvadriranje-ne-izgubi
besedilo: »Kvadriranje prave rešitve ne izgubi nikoli, saj iz $a = b$ vedno sledi $a^2 = b^2$.« -/
theorem kvadriranje_ne_izgubi (F G : ℝ → ℝ) : {x | F x = G x} ⊆ {x | F x ^ 2 = G x ^ 2} ∧ ∀ a b : ℝ, a = b → a ^ 2 = b ^ 2 :=
  ⟨fun x (h : F x = G x) => show F x ^ 2 = G x ^ 2 by rw [h], fun a b h => by rw [h]⟩
/-- Predpostavka trditve `kvadriranje_ne_izgubi` se da izpolniti (a = b = 2). -/
example := ((kvadriranje_ne_izgubi (fun x => √(x + 6)) (fun x => x)).2) 2 2 rfl

/-- Bolj natančno: x³ je naraščajoča, zato iz a³ = b³ sledi a = b; ∛(x − 1) = −2 ⇔ x − 1 = −8 ⇔ x = −7;
preizkus ∛(−8) = −2.
trditev: MAT-SS-2/iracionalne-enacbe#bolj-natancno-kub
besedilo: »Funkcija $x \mapsto x^3$ je naraščajoča, zato iz $a^3 = b^3$ sledi $a = b$. Kubiranje *je* ekvivalentno preoblikovanje in navideznih rešitev ne prinese. Primer: enačba $\sqrt[3]{x - 1} = -2$ po kubiranju da $x - 1 = -8$, torej $x = -7$. Preizkus: $\sqrt[3]{-8} = -2$.« -/
theorem bolj_natancno_kub (x : ℝ) : StrictMono (fun a : ℝ => a ^ 3) ∧ (koren 3 (x - 1) = -2 ↔ x = -7) ∧
    koren 3 (-8) = -2 := by
  have h3 : Odd 3 := ⟨1, rfl⟩
  refine ⟨h3.strictMono_pow, ?_, ((koren_lih h3 _ _).mp (by norm_num)).symm⟩
  rw [eq_comm, ← koren_lih h3]; constructor <;> intro h <;> linarith

/-- Bolj natančno: (x + 6)^(1/2) = x ima (za x + 6 ≥ 0) isto rešitev x = 3.
trditev: MAT-SS-2/iracionalne-enacbe#bolj-natancno-potenca
besedilo: »enačba $(x + 6)^{\frac{1}{2}} = x$ je enaka enačbi iz razlage in ima isto rešitev $x = 3$.« -/
theorem bolj_natancno_potenca (x : ℝ) : (0 ≤ x + 6 ∧ (x + 6) ^ ((1:ℝ) / 2) = x) ↔ x = 3 := by
  rw [← Real.sqrt_eq_rpow]; exact razlaga1 x

/-! ## Preveri se -/

/-- Preveri se, 3: √(x + 2) = x; kvadriranje da x + 2 = x² s kandidatoma 2 in −1; −1 je presečišče s črtkano
krivuljo (−√1 = −1) in ni rešitev (√1 = 1 ≠ −1); kvadriranje ne izgubi rešitve 2 (2 = 2 ⇒ 4 = 4).
trditev: MAT-SS-2/iracionalne-enacbe#preveri3
besedilo: »Po kvadriranju dobiš enačbo $x + 2 = x^2$ s kandidatoma $2$ in $-1$. Na sliki je $-1$ presečišče s črtkano krivuljo, zato ga preizkus izloči.« -/
theorem preveri3 (x : ℝ) : (x + 2 = x ^ 2 ↔ x = 2 ∨ x = -1) ∧ ((0 ≤ x + 2 ∧ √(x + 2) = x) ↔ x = 2) ∧
    -√((-1:ℝ) + 2) = -1 ∧ √((-1:ℝ) + 2) ≠ -1 := by
  refine ⟨?_, ⟨?_, ?_⟩, by norm_num, by norm_num⟩
  · rw [← produkt_nic]; constructor <;> intro h <;> linear_combination -h
  · rintro ⟨hA, h⟩
    obtain ⟨h1, h2⟩ := (kor_eq hA).mp h
    have : (x - 2) * (x - (-1)) = 0 := by linear_combination -h1
    rcases (produkt_nic _ _ _).mp this with h3 | h3
    · exact h3
    · linarith
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Preveri se, 3 (povratna informacija): (√(x + 2))² = (−√(x + 2))², zato x + 2 = x² poleg presečišča s polno krivuljo (x = 2)
da tudi presečišče premice s črtkano (x = −1).
trditev: MAT-SS-2/iracionalne-enacbe#preveri3-crtkana
besedilo: »Kvadriranje ne loči $\sqrt{x + 2}$ od $-\sqrt{x + 2}$, zato dobiš tudi presečišče premice s črtkano krivuljo.« -/
theorem preveri3_crtkana (x : ℝ) : (-√(x + 2)) ^ 2 = √(x + 2) ^ 2 ∧
    (0 ≤ x + 2 → (x + 2 = x ^ 2 ↔ √(x + 2) = x ∨ -√(x + 2) = x)) ∧ ((0 ≤ x + 2 ∧ -√(x + 2) = x) ↔ x = -1) := by
  refine ⟨by ring, fun h => kvadriranje_obe_krivulji h, ⟨?_, ?_⟩⟩
  · rintro ⟨h, e⟩
    rcases (preveri3 x).1.mp ((kvadriranje_obe_krivulji h).mpr (Or.inr e)) with h2 | h2
    · linarith [Real.sqrt_nonneg (x + 2)]
    · exact h2
  · rintro rfl; norm_num
/-- Predpostavka trditve `preveri3_crtkana` se da izpolniti (x = 2). -/
example := ((preveri3_crtkana 2).2.1) (by norm_num)

/-- Preveri se, 3 (povratna informacija): korenjenec −1 + 2 je nenegativen, desna stran −1 pa negativna: √1 = 1 ≠ −1.
trditev: MAT-SS-2/iracionalne-enacbe#preveri3-desna
besedilo: »Korenjenec je res nenegativen, a pri $x = -1$ je desna stran negativna: $\sqrt{1} = 1$, ne $-1$.« -/
theorem preveri3_desna : (0:ℝ) ≤ -1 + 2 ∧ (-1:ℝ) < 0 ∧ √((-1:ℝ) + 2) = √1 ∧ √(1:ℝ) = 1 ∧ (1:ℝ) ≠ -1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, sqrt1, by norm_num⟩

/-- Preveri se, 3 (povratna informacija): vsaka rešitev √(x + 2) = x reši tudi x + 2 = x²; doda se −1; 2 = 2 ⇒ 2² = 2² = 4.
trditev: MAT-SS-2/iracionalne-enacbe#preveri3-ne-izgubi
besedilo: »Kvadriranje rešitev ne izgubi, lahko jih le doda. Iz $2 = 2$ sledi $4 = 4$.« -/
theorem preveri3_ne_izgubi : {x : ℝ | 0 ≤ x + 2 ∧ √(x + 2) = x} ⊂ {x : ℝ | x + 2 = x ^ 2} ∧ √((2:ℝ) + 2) = 2 ∧
    (2:ℝ) + 2 = 4 ∧ (2:ℝ) ^ 2 = 4 := by
  have hs : {x : ℝ | 0 ≤ x + 2 ∧ √(x + 2) = x} ⊆ {x : ℝ | x + 2 = x ^ 2} :=
    fun x (hx : 0 ≤ x + 2 ∧ √(x + 2) = x) => ((kor_eq hx.1).mp hx.2).1
  refine ⟨(Set.ssubset_iff_of_subset hs).mpr ⟨-1, ?_, ?_⟩, by norm_num, by norm_num, by norm_num⟩
  · change (-1:ℝ) + 2 = (-1) ^ 2; norm_num
  · rintro ⟨_, h⟩; exact (preveri3 0).2.2.2 h

/-- Preveri se, 4: √(2x + 7) = x + 2 ⇔ x = 1 (x² + 2x − 3 = (x + 3)(x − 1); −3 je navidezna: desno −1,
√1 = 1; preizkus √9 = 3 = 1 + 2).
trditev: MAT-SS-2/iracionalne-enacbe#preveri4
besedilo: »Kvadriranje da enačbo $x^2 + 2x - 3 = 0$, razstavljeno $(x + 3)(x - 1) = 0$. Pogoj $x \ge -2$ izloči $-3$. Preizkus za $1$: $\sqrt{9} = 3 = 1 + 2$.« -/
theorem preveri4 (x : ℝ) : ((0 ≤ 2 * x + 7 ∧ √(2 * x + 7) = x + 2) ↔ x = 1) ∧
    x ^ 2 + 2 * x - 3 = (x + 3) * (x - 1) ∧ √(2 * (-3) + 7 : ℝ) ≠ -3 + 2 ∧ (2 * x + 7 = (x + 2) ^ 2 ↔ x ^ 2 + 2 * x - 3 = 0) ∧
    ¬ (-2:ℝ) ≤ -3 ∧ √(2 * 1 + 7 : ℝ) = √9 ∧ √(9:ℝ) = 3 ∧ (3:ℝ) = 1 + 2 := by
  refine ⟨⟨?_, ?_⟩, by ring, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, sqrt9, by norm_num⟩
  · rintro ⟨hA, h⟩
    obtain ⟨h1, h2⟩ := (kor_eq hA).mp h
    have : (x - (-3)) * (x - 1) = 0 := by linear_combination -h1
    rcases (produkt_nic _ _ _).mp this with h3 | h3
    · linarith
    · exact h3
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num

/-- Preveri se, 4 (napačna pot −3): −3 reši kvadrirano enačbo, desna stran je −1, koren √1 = 1, pogoj x + 2 ≥ 0 ni izpolnjen.
trditev: MAT-SS-2/iracionalne-enacbe#preveri4-navidezna
besedilo: »Število $-3$ je navidezna rešitev: desna stran je $-1$, koren pa $\sqrt{1} = 1$. Naredi preizkus ali preveri pogoj $x + 2 \ge 0$.« -/
theorem preveri4_navidezna : 2 * (-3:ℝ) + 7 = (-3 + 2) ^ 2 ∧ (-3:ℝ) + 2 = -1 ∧ √(2 * (-3) + 7 : ℝ) = √1 ∧ √(1:ℝ) = 1 ∧
    √(2 * (-3) + 7 : ℝ) ≠ -3 + 2 ∧ ¬ (0:ℝ) ≤ -3 + 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, sqrt1, by norm_num, by norm_num⟩

/-- Preveri se, 5: √(160 m/3600) = 1,6 ⇔ m = 3600 · 2,56/160 = 57,6 kg; napačno: 3600 · 1,6/160 = 36 in
3600 · √1,6/160 ≈ 28,5.
trditev: MAT-SS-2/iracionalne-enacbe#preveri5
besedilo: »Kvadriramo: $\dfrac{160 \cdot m}{3600} = 2{,}56$, zato je $m = \dfrac{3600 \cdot 2{,}56}{160} = 57{,}6\,\mathrm{kg}$.« -/
theorem preveri5 (m : ℝ) : (√(160 * m / 3600) = 1.6 ↔ m = 57.6) ∧ (1.6:ℝ) ^ 2 = 2.56 ∧
    (3600:ℝ) * 2.56 / 160 = 57.6 ∧ (3600:ℝ) * 1.6 / 160 = 36 ∧
    28.45 < 3600 * √(1.6:ℝ) / 160 ∧ 3600 * √(1.6:ℝ) / 160 < 28.55 := by
  obtain ⟨a, b⟩ : (1.2649 : ℝ) < √1.6 ∧ √(1.6:ℝ) < 1.265 :=
    ⟨(Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by linarith, by linarith⟩
  rw [mosteller (by norm_num) (by norm_num)]; constructor <;> intro h <;> rw [h] <;> norm_num

/-- Preveri se, 5 (napačna pot 36): brez kvadriranja površine dobimo 160 m/3600 = 1,6 in m = 36, kar ni rešitev;
pravilno je 160 m/3600 = 1,6² = 2,56.
trditev: MAT-SS-2/iracionalne-enacbe#preveri5-brez-kvadrata
besedilo: »Pozabil si kvadrirati površino: kvadriraš obe strani, zato je na desni $1{,}6^2 = 2{,}56$, ne $1{,}6$.« -/
theorem preveri5_brez_kvadrata : (∀ m : ℝ, 160 * m / 3600 = 1.6 ↔ m = 36) ∧ √(160 * 36 / 3600 : ℝ) ≠ 1.6 ∧
    (∀ m : ℝ, √(160 * m / 3600) = 1.6 ↔ 160 * m / 3600 = 1.6 ^ 2) ∧ (1.6:ℝ) ^ 2 = 2.56 ∧ (2.56:ℝ) ≠ 1.6 := by
  refine ⟨fun m => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, fun h => ?_, fun m => ?_, by norm_num, by norm_num⟩
  · have := (preveri5 36).1.mp h; norm_num at this
  · rw [(preveri5 m).1]; constructor <;> intro h <;> linarith

/-- Preveri se, 5 (napačna pot 28,5): s korenom namesto kvadrata površine dobimo m = 3600·√1,6/160 ≈ 28,5, kar ni rešitev;
koren odstrani kvadriranje, (√A)² = A.
trditev: MAT-SS-2/iracionalne-enacbe#preveri5-koren
besedilo: »Površino si korenil namesto kvadriral. Koren odstraniš s kvadriranjem.« -/
theorem preveri5_koren : |3600 * √(1.6:ℝ) / 160 - 28.5| < 0.05 ∧ √(160 * (3600 * √(1.6:ℝ) / 160) / 3600) ≠ 1.6 ∧
    ∀ A : ℝ, 0 ≤ A → √A ^ 2 = A := by
  obtain ⟨-, -, -, -, h1, h2⟩ := preveri5 0
  refine ⟨by rw [abs_lt]; constructor <;> linarith, fun h => ?_, fun _ => Real.sq_sqrt⟩
  have := (preveri5 _).1.mp h; linarith
/-- Predpostavka trditve `preveri5_koren` se da izpolniti (A = 2,56). -/
example := (preveri5_koren.2.2) 2.56 (by norm_num)

/-! ## RACUN -/

/-- RACUN: x² − x − 6 = 0 ⇔ x ∈ {−2, 3}; x − 2 = √(x + 4) ⇔ x = 5; 1,1² = 1,21; (x − 2)(x² + 2x + 4) = x³ − 8;
x − 1 = (−2)³ ⇔ x = −7; x² − 9 = (−2)³ ⇔ x = ±1; x² − 3x − 4 = 0 ⇔ x ∈ {−1, 4};
(x − 3)(x + 3)(x² + 9) = x⁴ − 81. Ostale vrstice RACUN: x⁴ = 81 ⇔ x = ±3 je v `ustno3`,
((x − 1)² − 25)((x − 1)² + 25) = (x − 1)⁴ − 625 in (x − 6)(x + 4) = (x − 1)² − 25 sta v `matura1_razstavljanje`.
pomozno -/
theorem racun (x : ℝ) : (x ^ 2 - x - 6 = 0 ↔ x = -2 ∨ x = 3) ∧ ((0 ≤ x + 4 ∧ x - 2 = √(x + 4)) ↔ x = 5) ∧
    (1.1:ℝ) ^ 2 = 1.21 ∧ (x - 2) * (x ^ 2 + 2 * x + 4) = x ^ 3 - 8 ∧ (x - 1 = (-2) ^ 3 ↔ x = -7) ∧
    (x ^ 2 - 9 = (-2) ^ 3 ↔ x = -1 ∨ x = 1) ∧ (x ^ 2 - 3 * x - 4 = 0 ↔ x = -1 ∨ x = 4) ∧
    (x - 3) * (x + 3) * (x ^ 2 + 9) = x ^ 4 - 81 := by
  refine ⟨?_, ⟨?_, ?_⟩, by norm_num, by ring, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ?_, ?_, by ring⟩
  · rw [← produkt_nic]; constructor <;> intro h <;> linear_combination h
  · rintro ⟨hA, h⟩
    obtain ⟨h1, h2⟩ := (kor_eq hA).mp h.symm
    have : (x - 0) * (x - 5) = 0 := by linear_combination -h1
    rcases (produkt_nic _ _ _).mp this with h3 | h3
    · linarith
    · exact h3
  · rintro rfl; refine ⟨by norm_num, ?_⟩; norm_num
  · rw [← produkt_nic]; constructor <;> intro h <;> linear_combination h
  · rw [← produkt_nic]; constructor <;> intro h <;> linear_combination h

end Evklid.Lekcije.MAT_SS_2.IracionalneEnacbe
