/-
vir: content/lessons/MAT-SS-1/ulomljeni-izrazi.md
sha256: f094537cbd5c1317aa1b2ae1a0fe1646e9fc6ad513163f29d561a17467b7abe1
Model: »izraz A/B je definiran« je `Kol A B`: obstaja natanko eno število y z y · B = A (v Leanu je x/0 = 0, zato samega
zapisa x/0 za to ne uporabljamo); dokazano je `Kol A B ↔ B ≠ 0`, vsaka vrednost ulomka pa nosi pogoje lekcije kot
predpostavke (brez njih bi bila marsikje napačna, npr. (3x + 6)/(x² − 4) = 3/(x − 2) pri x = −2). Trajanje n udarcev
v tempu t (udarcev na minuto) je `cas n t` = n · 60/t sekund, enote so izpuščene. »Ni mogoče krajšati« pomeni, da sta
števec in imenovalec tuja polinoma. Decimalna števila so zapisana kot ulomki (0,75 = 3/4, 0,97 = 97/100).
Ni v Leanu: definicije in poimenovanja (ulomljeni izraz, pogoji, skupni imenovalec kot najmanjši skupni večkratnik),
postopki in nasveti (vrstni red korakov, »okrajšaj navzkriž«, »najmanjši skupni večkratnik je krajši«, »pogoje piši pred
krajšanjem«); besedila nalog, vprašanja in ponujeni odgovori; točkovanje maturitetnih nalog; glasbene in programske
analogije (mreža, zidaki) kot opis (dokazani so njihovi računi); trditev, da se (x − 3)/x ne da več krajšati.
Pravila za ulomke nosijo pogoje lekcije (imenovalci ≠ 0, pri deljenju še C ≠ 0), čeprav jih Lean pri nekaterih
ne potrebuje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.UlomljeniIzrazi

/-! ## Pomožne trditve -/

/-- Pomožno (Razlaga 2): k(x − a)(x − b) ≠ 0 natanko tedaj, ko x ≠ a in x ≠ b (k ≠ 0).
pomozno – orodje za pogoje (produkt faktorjev ni 0) -/
theorem dva_faktorja (x a b k : ℝ) (hk : k ≠ 0) : k * ((x - a) * (x - b)) ≠ 0 ↔ x ≠ a ∧ x ≠ b := by
  simp [hk, sub_eq_zero]

/-- Predpostavka `dva_faktorja` se da izpolniti (k = 1). -/
example : (1 : ℝ) * ((0 - 2) * (0 - -2)) ≠ 0 ↔ (0 : ℝ) ≠ 2 ∧ (0 : ℝ) ≠ -2 :=
  dva_faktorja 0 2 (-2) 1 one_ne_zero

/-- Količnik a : b ima vrednost (izraz a/b je definiran): obstaja natanko eno število y, za katero je y · b = a. -/
def Kol (a b : ℝ) : Prop := ∃! y : ℝ, y * b = a

/-- Trajanje n udarcev v tempu t udarcev na minuto, v sekundah: en udarec traja 60/t sekund. -/
noncomputable def cas (n t : ℝ) : ℝ := n * (60 / t)

/-- Razlaga 2: količnik a : b ima vrednost natanko tedaj, ko b ≠ 0, in takrat je ta vrednost a/b.
trditev: MAT-SS-1/ulomljeni-izrazi#ni-definiran
besedilo: »Ulomek ni definiran, kadar je imenovalec enak $0$« -/
theorem kol_iff (a b : ℝ) : (Kol a b ↔ b ≠ 0) ∧ ∀ y : ℝ, b ≠ 0 → (y * b = a ↔ y = a / b) := by
  refine ⟨⟨?_, fun hb => ⟨a / b, div_mul_cancel₀ a hb, fun y hy => by rw [eq_div_iff hb]; exact hy⟩⟩,
    fun y hb => (eq_div_iff hb).symm⟩
  rintro ⟨y, hy, hu⟩ rfl
  have := hu (y + 1) (by simpa using hy)
  linarith

/-- Predpostavka `kol_iff` se da izpolniti (30 : 60 = 1/2). -/
example := (kol_iff 30 60).2 (1 / 2) (by norm_num)

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: takt 4 · 1/4 = 1 zapolnijo polovinka in dve četrtinki.
trditev: MAT-SS-1/ulomljeni-izrazi#takt-stevila
besedilo: »Takt štiri četrtine ravno zapolnijo polovinka in dve četrtinki: $\dfrac{1}{2} + \dfrac{1}{4} + \dfrac{1}{4} = 1$« -/
theorem takt_stevila : (4 * (1 / 4) : ℝ) = 1 / 2 + 1 / 4 + 1 / 4 ∧ (1 / 2 + 1 / 4 + 1 / 4 : ℝ) = 1 := by norm_num

/-- Zakaj se tega učimo: 1/2 + 1/4 + 1/4 = 1; za t ≠ 0 je 60/t + 30/t = 90/t, pri t = 120 je to 0,75 s.
trditev: MAT-SS-1/ulomljeni-izrazi#takt
besedilo: »Skupaj $\dfrac{60}{t} + \dfrac{30}{t} = \dfrac{90}{t}$ sekund, pri tempu $120$ torej $0{,}75\,\text{s}$.« -/
theorem takt (t : ℝ) (_ht : t ≠ 0) : (1 / 2 + 1 / 4 + 1 / 4 : ℝ) = 1 ∧ 60 / t + 30 / t = 90 / t ∧
    (90 : ℝ) / 120 = 3 / 4 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [← add_div]; norm_num

/-- Predpostavka `takt` se da izpolniti (t = 120). -/
example : (60 : ℝ) / 120 + 30 / 120 = 90 / 120 := (takt 120 (by norm_num)).2.1

/-! ## Razlaga 1 in 2 -/

/-- Zakaj se tega učimo: izraz 60/t ima vrednost natanko pri t ≠ 0; pri t = 0 je ni, ker ni števila y z y · 0 = 60.
trditev: MAT-SS-1/ulomljeni-izrazi#brez-vrednosti
besedilo: »pri $t = 0$ izraz $\dfrac{60}{t}$ nima vrednosti, ker z $0$ ne delimo.« -/
theorem brez_vrednosti (t : ℝ) : (Kol 60 t ↔ t ≠ 0) ∧ ¬ ∃ y : ℝ, y * 0 = 60 :=
  ⟨(kol_iff 60 t).1, by simp⟩

/-- Razlaga 1: za t ≠ 0 je 60/t + 60/(2t) = 120/(2t) + 60/(2t) = 180/(2t) = 90/t.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga1
besedilo: »$$\frac{60}{t} + \frac{60}{2t} = \frac{120}{2t} + \frac{60}{2t} = \frac{180}{2t} = \frac{90}{t}$$« -/
theorem razlaga1 (t : ℝ) (ht : t ≠ 0) : 60 / t + 60 / (2 * t) = 90 / t := by
  calc 60 / t + 60 / (2 * t) = 120 / (2 * t) + 60 / (2 * t) := by field_simp; ring
    _ = 180 / (2 * t) := by rw [← add_div]; norm_num
    _ = 90 / t := by field_simp; ring

/-- Predpostavka `razlaga1` se da izpolniti (t = 60). -/
example : (60 : ℝ) / 60 + 60 / (2 * 60) = 90 / 60 := razlaga1 60 (by norm_num)

/-- Razlaga 1, preizkus pri t = 60: 60/60 = 1, 60/120 = 0,5, skupaj 1,5 = 90/60.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga1-preizkus
besedilo: »Preizkus pri $t = 60$: udarca trajata $1\,\text{s}$ in $0{,}5\,\text{s}$, skupaj $1{,}5\,\text{s}$, in res je $\dfrac{90}{60} = 1{,}5$.« -/
theorem razlaga1_preizkus : (60 : ℝ) / 60 = 1 ∧ (60 : ℝ) / (2 * 60) = 1 / 2 ∧ (1 + 1 / 2 : ℝ) = 3 / 2 ∧
    (90 : ℝ) / 60 = 3 / 2 := by norm_num

/-- Razlaga 2, tabela: x − 5 ≠ 0 ⇔ x ≠ 5; x² − 4 = (x − 2)(x + 2) ≠ 0 ⇔ x ≠ ±2; x² + x = x(x + 1) ≠ 0 ⇔
x ≠ 0, x ≠ −1; x² + 1 ≥ 1, zato ni nikoli 0.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga2-pogoji
besedilo: »| $\dfrac{3}{x-5}$ | $x \neq 5$ | | $\dfrac{x}{x^2-4}$ | $x \neq 2$, $x \neq -2$ | | $\dfrac{1}{x^2+x}$ | $x \neq 0$, $x \neq -1$ | | $\dfrac{2}{x^2+1}$ | ni pogojev |« -/
theorem razlaga2_pogoji (x : ℝ) : (x - 5 ≠ 0 ↔ x ≠ 5) ∧ x ^ 2 - 4 = (x - 2) * (x + 2) ∧
    (x ^ 2 - 4 ≠ 0 ↔ x ≠ 2 ∧ x ≠ -2) ∧ x ^ 2 + x = x * (x + 1) ∧ (x ^ 2 + x ≠ 0 ↔ x ≠ 0 ∧ x ≠ -1) ∧
    1 ≤ x ^ 2 + 1 ∧ x ^ 2 + 1 ≠ 0 := by
  refine ⟨sub_ne_zero, by ring, ?_, by ring, ?_, by nlinarith [sq_nonneg x], by positivity⟩
  · rw [show x ^ 2 - 4 = 1 * ((x - 2) * (x - -2)) by ring, dva_faktorja _ _ _ _ one_ne_zero]
  · rw [show x ^ 2 + x = 1 * ((x - 0) * (x - -1)) by ring, dva_faktorja _ _ _ _ one_ne_zero]

/-- Razlaga 2: x² − 4 = (x − 2)(x + 2) in x² + x = x(x + 1).
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga2-razcep
besedilo: »$x^2 - 4 = (x-2)(x+2)$ in $x^2 + x = x(x+1)$« -/
theorem razlaga2_razcep (x : ℝ) : x ^ 2 - 4 = (x - 2) * (x + 2) ∧ x ^ 2 + x = x * (x + 1) := by
  constructor <;> ring

/-- Razlaga 2, tabela: 3/(x − 5) je definiran natanko pri x ≠ 5.
trditev: MAT-SS-1/ulomljeni-izrazi#tabela-1
besedilo: »| $\dfrac{3}{x-5}$ | $x \neq 5$ |« -/
theorem tabela_1 (x : ℝ) : Kol 3 (x - 5) ↔ x ≠ 5 := by rw [(kol_iff _ _).1, (razlaga2_pogoji x).1]

/-- Razlaga 2, tabela: x/(x² − 4) je definiran natanko pri x ≠ 2 in x ≠ −2.
trditev: MAT-SS-1/ulomljeni-izrazi#tabela-2
besedilo: »| $\dfrac{x}{x^2-4}$ | $x \neq 2$, $x \neq -2$ |« -/
theorem tabela_2 (x : ℝ) : Kol x (x ^ 2 - 4) ↔ x ≠ 2 ∧ x ≠ -2 := by
  rw [(kol_iff _ _).1, (razlaga2_pogoji x).2.2.1]

/-- Razlaga 2, tabela: 1/(x² + x) je definiran natanko pri x ≠ 0 in x ≠ −1.
trditev: MAT-SS-1/ulomljeni-izrazi#tabela-3
besedilo: »| $\dfrac{1}{x^2+x}$ | $x \neq 0$, $x \neq -1$ |« -/
theorem tabela_3 (x : ℝ) : Kol 1 (x ^ 2 + x) ↔ x ≠ 0 ∧ x ≠ -1 := by
  rw [(kol_iff _ _).1, (razlaga2_pogoji x).2.2.2.2.1]

/-- Razlaga 2, tabela: 2/(x² + 1) je definiran za vsak realni x.
trditev: MAT-SS-1/ulomljeni-izrazi#tabela-4
besedilo: »| $\dfrac{2}{x^2+1}$ | ni pogojev |« -/
theorem tabela_4 (x : ℝ) : Kol 2 (x ^ 2 + 1) := (kol_iff _ _).1.mpr (razlaga2_pogoji x).2.2.2.2.2.2

/-- Razlaga 2: x² + 1 ≥ 1, zato x² + 1 ni nikoli 0.
trditev: MAT-SS-1/ulomljeni-izrazi#vsaj-ena
besedilo: »$x^2 + 1 \ge 1$, zato imenovalec ni nikoli $0$.« -/
theorem vsaj_ena (x : ℝ) : 1 ≤ x ^ 2 + 1 ∧ x ^ 2 + 1 ≠ 0 := (razlaga2_pogoji x).2.2.2.2.2

/-- Razlaga 2, simulacija: za x ≠ a je (x² − a²)/(x − a) = x + a, pri x = a izraz ni definiran; pri a = 2 je graf
(točke z definiranim izrazom) natanko premica y = x + 2 brez točke (2, 4).
trditev: MAT-SS-1/ulomljeni-izrazi#simulacija
besedilo: »graf je povsod drugje premica $y = x + 2$, v točki $(2, 4)$ pa ima luknjo.« -/
theorem simulacija (a : ℝ) : (∀ x, x ≠ a → (x ^ 2 - a ^ 2) / (x - a) = x + a) ∧
    ¬ Kol (a ^ 2 - a ^ 2) (a - a) ∧
    {p : ℝ × ℝ | Kol (p.1 ^ 2 - 2 ^ 2) (p.1 - 2) ∧ p.2 = (p.1 ^ 2 - 2 ^ 2) / (p.1 - 2)} =
      {p : ℝ × ℝ | p.2 = p.1 + 2} \ {(2, 4)} := by
  have h : ∀ b x : ℝ, x ≠ b → (x ^ 2 - b ^ 2) / (x - b) = x + b := fun b x hx => by
    rw [div_eq_iff (sub_ne_zero.mpr hx)]; ring
  refine ⟨h a, by simp [(kol_iff _ _).1], ?_⟩
  ext ⟨x, y⟩
  simp only [Set.mem_ofPred_eq, Set.mem_sdiff, Set.mem_singleton_iff, Prod.mk.injEq, (kol_iff _ _).1, sub_ne_zero]
  constructor
  · rintro ⟨hx, hy⟩
    exact ⟨by rw [hy, h 2 x hx], fun e => hx e.1⟩
  · rintro ⟨hy, hn⟩
    have hx : x ≠ 2 := fun e => hn ⟨e, by rw [hy, e]; norm_num⟩
    exact ⟨hx, by rw [h 2 x hx, hy]⟩

/-- Predpostavka `simulacija` se da izpolniti (a = 2, x = 3). -/
example := (simulacija 2).1 3 (by norm_num)

/-! ## Razlaga 3: krajšanje -/

/-- Razlaga 3, Ponovitev, Ustno vprašanje 2, Bolj natančno: za B ≠ 0, C ≠ 0 je C/C = 1 in
AC/(BC) = A/B · C/C = A/B.
trditev: MAT-SS-1/ulomljeni-izrazi#krajsanje
besedilo: »Za $C \neq 0$ je $\dfrac{C}{C} = 1$, zato je $\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B} \cdot \dfrac{C}{C} = \dfrac{A}{B}$.« -/
theorem krajsanje (A B C : ℝ) (_hB : B ≠ 0) (hC : C ≠ 0) :
    C / C = 1 ∧ A * C / (B * C) = A / B * (C / C) ∧ A * C / (B * C) = A / B := by
  refine ⟨div_self hC, ?_, mul_div_mul_right A B hC⟩
  rw [div_mul_div_comm]

/-- Predpostavki `krajsanje` se dajo izpolniti (B = 2, C = 3). -/
example : (3 : ℝ) / 3 = 1 ∧ (1 : ℝ) * 3 / (2 * 3) = 1 / 2 * (3 / 3) ∧ (1 : ℝ) * 3 / (2 * 3) = 1 / 2 :=
  krajsanje 1 2 3 (by norm_num) (by norm_num)

/-- Razlaga 3: števec in imenovalec smemo deliti z istim C ≠ 0: A/B = (A : C)/(B : C) (B ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#deliti-z-istim
besedilo: »Števec in imenovalec smemo deliti z istim izrazom $C \neq 0$« -/
theorem deliti_z_istim (A B C : ℝ) (_hB : B ≠ 0) (hC : C ≠ 0) : A / B = (A / C) / (B / C) :=
  (div_div_div_cancel_right₀ hC A B).symm

/-- Predpostavki `deliti_z_istim` se dajo izpolniti (6/9 = 2/3). -/
example := deliti_z_istim 6 9 3 (by norm_num) (by norm_num)

/-- Razlaga 3: AC/(BC) = A/B za B, C ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#krajsanje-obrazec
besedilo: »$$\frac{A \cdot C}{B \cdot C} = \frac{A}{B}.$$« -/
theorem krajsanje_obrazec (A B C : ℝ) (hB : B ≠ 0) (hC : C ≠ 0) : A * C / (B * C) = A / B :=
  (krajsanje A B C hB hC).2.2

/-- Predpostavki `krajsanje_obrazec` se dajo izpolniti (6/9 = 2/3). -/
example := krajsanje_obrazec 2 3 3 (by norm_num) (by norm_num)

/-- Razlaga 3, Pogoste napake (zidaki): (x² − 9)/(x² + 3x) = (x − 3)(x + 3)/(x(x + 3)) = (x − 3)/x za x ≠ 0,
x ≠ −3.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga3-primer
besedilo: »$\dfrac{x^2-9}{x^2+3x} = \dfrac{(x-3)(x+3)}{x(x+3)} = \dfrac{x-3}{x}$, pogoja sta $x \neq 0$ in $x \neq -3$« -/
theorem razlaga3_primer (x : ℝ) (_h0 : x ≠ 0) (h3 : x ≠ -3) :
    (x ^ 2 - 9) / (x ^ 2 + 3 * x) = (x - 3) / x := by
  have h3' : x + 3 ≠ 0 := by intro h; apply h3; linarith
  calc (x ^ 2 - 9) / (x ^ 2 + 3 * x) = ((x - 3) * (x + 3)) / (x * (x + 3)) := by ring
    _ = (x - 3) / x := mul_div_mul_right _ _ h3'

/-- Predpostavki `razlaga3_primer` se dajo izpolniti (x = 100, Preveri se 6). -/
example : ((100 : ℝ) ^ 2 - 9) / (100 ^ 2 + 3 * 100) = (100 - 3) / 100 :=
  razlaga3_primer 100 (by norm_num) (by norm_num)

/-- Razlaga 3 in Preveri se 2: pogoja izhajata iz prvotnega imenovalca: x² + 3x ≠ 0 ⇔ x ≠ 0 in x ≠ −3.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga3-pogoji
besedilo: »pogoja sta $x \neq 0$ in $x \neq -3$« -/
theorem razlaga3_pogoji (x : ℝ) : x ^ 2 + 3 * x ≠ 0 ↔ x ≠ 0 ∧ x ≠ -3 := by
  rw [show x ^ 2 + 3 * x = 1 * ((x - 0) * (x - -3)) by ring, dva_faktorja _ _ _ _ one_ne_zero]

/-- Razlaga 3: a⁵/a² = a³ za a ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#potenci
besedilo: »$\dfrac{a^5}{a^2} = a^3$ za $a \neq 0$« -/
theorem potenci (a : ℝ) (ha : a ≠ 0) : a ^ 5 / a ^ 2 = a ^ 3 := by
  rw [div_eq_iff (pow_ne_zero 2 ha)]; ring

/-- Predpostavka `potenci` se da izpolniti (a = 2). -/
example : (2 : ℝ) ^ 5 / 2 ^ 2 = 2 ^ 3 := potenci 2 two_ne_zero

/-- Razlaga 3, Povzetek: b − a = −(a − b) in (a − b)/(b − a) = −1 za a ≠ b.
trditev: MAT-SS-1/ulomljeni-izrazi#nasprotna
besedilo: »Faktorja $a - b$ in $b - a$ sta nasprotna, saj je $b - a = -(a - b)$. Zato je $\dfrac{a-b}{b-a} = -1$ za $a \neq b$.« -/
theorem nasprotna (a b : ℝ) (h : a ≠ b) : b - a = -(a - b) ∧ (a - b) / (b - a) = -1 := by
  have h' : a - b ≠ 0 := sub_ne_zero.mpr h
  refine ⟨by ring, ?_⟩
  rw [show b - a = -(a - b) by ring, div_neg, div_self h']

/-- Predpostavka `nasprotna` se da izpolniti (a = 1, b = 0). -/
example : (0 : ℝ) - 1 = -(1 - 0) ∧ ((1 : ℝ) - 0) / (0 - 1) = -1 := nasprotna 1 0 one_ne_zero

/-- Razlaga 3, Premisli: okrajšani izraz (x − 3)/x je pri x = −3 definiran in ima vrednost 2, prvotni pa tam ni
definiran.
trditev: MAT-SS-1/ulomljeni-izrazi#premisli-vrednost
besedilo: »Okrajšani izraz $\dfrac{x-3}{x}$ ima pri $x = -3$ vrednost $2$« -/
theorem premisli_vrednost : Kol (-3 - 3) (-3) ∧ ((-3 : ℝ) - 3) / (-3) = 2 ∧
    ¬ Kol ((-3) ^ 2 - 9) ((-3) ^ 2 + 3 * (-3)) := by
  refine ⟨(kol_iff _ _).1.mpr (by norm_num), by norm_num, ?_⟩
  rw [(kol_iff _ _).1]; norm_num

/-- Razlaga 3, Premisli: (x − 3)/x pri x = −3 je 2, prvotni izraz pa ima tam števec in imenovalec 0.
trditev: MAT-SS-1/ulomljeni-izrazi#premisli-krajsanje
besedilo: »Prvotni izraz pri $x = -3$ da $\dfrac{0}{0}$, kar ni definirano.« -/
theorem premisli_krajsanje : ((-3 : ℝ) - 3) / (-3) = 2 ∧ (-3 : ℝ) ^ 2 - 9 = 0 ∧ (-3 : ℝ) ^ 2 + 3 * (-3) = 0 := by
  norm_num

/-! ## Razlaga 4: množenje in deljenje -/

/-- Razlaga 4, Povzetek: A/B · C/D = AC/(BD) (B, D ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#mnozenje
besedilo: »$$\frac{A}{B} \cdot \frac{C}{D} = \frac{A \cdot C}{B \cdot D}.$$« -/
theorem mnozenje (A B C D : ℝ) (_hB : B ≠ 0) (_hD : D ≠ 0) : A / B * (C / D) = A * C / (B * D) :=
  div_mul_div_comm A B C D

/-- Predpostavki `mnozenje` se dajo izpolniti (B = 2, D = 3). -/
example : (1 : ℝ) / 2 * (1 / 3) = 1 * 1 / (2 * 3) := mnozenje 1 2 1 3 (by norm_num) (by norm_num)

/-- Razlaga 4, Povzetek, Bolj natančno: A/B : C/D = A/B · D/C (B, D ≠ 0 in C ≠ 0), ker je C/D · D/C = 1.
trditev: MAT-SS-1/ulomljeni-izrazi#deljenje
besedilo: »Deljenje je množenje z obratnim ulomkom: $\dfrac{A}{B} : \dfrac{C}{D} = \dfrac{A}{B} \cdot \dfrac{D}{C}$, pri čemer mora biti tudi $C \neq 0$.« -/
theorem deljenje (A B C D : ℝ) (_hB : B ≠ 0) (hC : C ≠ 0) (hD : D ≠ 0) :
    C / D * (D / C) = 1 ∧ A / B / (C / D) = A / B * (D / C) := by
  refine ⟨by field_simp, ?_⟩
  rw [div_div_eq_mul_div, mul_div_assoc]

/-- Predpostavke `deljenje` se dajo izpolniti (B = 2, C = 3, D = 4). -/
example : (3 : ℝ) / 4 * (4 / 3) = 1 ∧ (1 : ℝ) / 2 / (3 / 4) = 1 / 2 * (4 / 3) :=
  deljenje 1 2 3 4 (by norm_num) (by norm_num) (by norm_num)

/-- Ustno vprašanje 1 in Bolj natančno: pri D ≠ 0 je C/D ≠ 0 natanko tedaj, ko C ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#delitelj-ni-nic
besedilo: »Deliti ne smemo z ničlo, zato mora biti $\dfrac{C}{D} \neq 0$, torej $C \neq 0$.« -/
theorem delitelj_ni_nic (C D : ℝ) (hD : D ≠ 0) : C / D ≠ 0 ↔ C ≠ 0 := by
  simp [hD]

/-- Predpostavka `delitelj_ni_nic` se da izpolniti (D = 1). -/
example : (2 : ℝ) / 1 ≠ 0 ↔ (2 : ℝ) ≠ 0 := delitelj_ni_nic 2 1 one_ne_zero

/-- Razlaga 4: 4x² = 2x·2x in 2x/(x − 1) · (x² − 1)/(4x²) = 2x/(x − 1) · (x − 1)(x + 1)/(4x²) = (x + 1)/(2x)
za x ≠ 1, x ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga4-mnozenje
besedilo: »$$\frac{2x}{x-1} \cdot \frac{x^2-1}{4x^2} = \frac{2x}{x-1} \cdot \frac{(x-1)(x+1)}{4x^2} = \frac{x+1}{2x}.$$ Okrajšali smo $x-1$ in $2x$, saj je $4x^2 = 2x \cdot 2x$. Pogoja sta $x \neq 1$ in $x \neq 0$.« -/
theorem razlaga4_mnozenje (x : ℝ) (h1 : x ≠ 1) (h0 : x ≠ 0) :
    4 * x ^ 2 = 2 * x * (2 * x) ∧
    2 * x / (x - 1) * ((x ^ 2 - 1) / (4 * x ^ 2)) = (x + 1) / (2 * x) := by
  have h1' : x - 1 ≠ 0 := sub_ne_zero.mpr h1
  refine ⟨by ring, ?_⟩
  calc 2 * x / (x - 1) * ((x ^ 2 - 1) / (4 * x ^ 2))
      = 2 * x / (x - 1) * ((x - 1) * (x + 1) / (4 * x ^ 2)) := by ring
    _ = (x + 1) / (2 * x) := by field_simp; ring

/-- Predpostavki `razlaga4_mnozenje` se dajo izpolniti (x = 2). -/
example : 4 * (2 : ℝ) ^ 2 = 2 * 2 * (2 * 2) ∧
    2 * 2 / ((2 : ℝ) - 1) * ((2 ^ 2 - 1) / (4 * 2 ^ 2)) = (2 + 1) / (2 * 2) :=
  razlaga4_mnozenje 2 (by norm_num) (by norm_num)

/-- Razlaga 4: 2x/(x − 1) · (x² − 1)/(4x²) = 2x/(x − 1) · (x − 1)(x + 1)/(4x²) = (x + 1)/(2x) za x ≠ 1, x ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga4-veriga
besedilo: »$$\frac{2x}{x-1} \cdot \frac{x^2-1}{4x^2} = \frac{2x}{x-1} \cdot \frac{(x-1)(x+1)}{4x^2} = \frac{x+1}{2x}.$$« -/
theorem razlaga4_veriga (x : ℝ) (h1 : x ≠ 1) (h0 : x ≠ 0) :
    2 * x / (x - 1) * ((x ^ 2 - 1) / (4 * x ^ 2)) = 2 * x / (x - 1) * ((x - 1) * (x + 1) / (4 * x ^ 2)) ∧
    2 * x / (x - 1) * ((x - 1) * (x + 1) / (4 * x ^ 2)) = (x + 1) / (2 * x) := by
  have e : 2 * x / (x - 1) * ((x ^ 2 - 1) / (4 * x ^ 2)) = 2 * x / (x - 1) * ((x - 1) * (x + 1) / (4 * x ^ 2)) := by
    ring
  exact ⟨e, by rw [← e, (razlaga4_mnozenje x h1 h0).2]⟩

/-- Predpostavki `razlaga4_veriga` se dajo izpolniti (x = 2). -/
example := razlaga4_veriga 2 (by norm_num) (by norm_num)

/-- Razlaga 4: 4x² = 2x · 2x; oba ulomka sta definirana natanko pri x ≠ 1 in x ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga4-pogoja
besedilo: »saj je $4x^2 = 2x \cdot 2x$. Pogoja sta $x \neq 1$ in $x \neq 0$.« -/
theorem razlaga4_pogoja (x : ℝ) : 4 * x ^ 2 = 2 * x * (2 * x) ∧
    (Kol (2 * x) (x - 1) ∧ Kol (x ^ 2 - 1) (4 * x ^ 2) ↔ x ≠ 1 ∧ x ≠ 0) := by
  refine ⟨by ring, ?_⟩
  rw [(kol_iff _ _).1, (kol_iff _ _).1, sub_ne_zero]; simp

/-- Razlaga 4: (x² − 1)/x : (x + 1)/x² = (x − 1)(x + 1)/x · x²/(x + 1) = x(x − 1) za x ≠ 0, x ≠ −1.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga4-deljenje
besedilo: »Primer deljenja: $\dfrac{x^2-1}{x} : \dfrac{x+1}{x^2} = \dfrac{(x-1)(x+1)}{x} \cdot \dfrac{x^2}{x+1} = x(x-1)$.« -/
theorem razlaga4_deljenje (x : ℝ) (h0 : x ≠ 0) (h1 : x ≠ -1) :
    (x ^ 2 - 1) / x / ((x + 1) / x ^ 2) = x * (x - 1) := by
  have h1' : x + 1 ≠ 0 := by intro h; apply h1; linarith
  calc (x ^ 2 - 1) / x / ((x + 1) / x ^ 2) = (x - 1) * (x + 1) / x * (x ^ 2 / (x + 1)) := by
        rw [div_div_eq_mul_div]; ring
    _ = x * (x - 1) := by field_simp

/-- Predpostavki `razlaga4_deljenje` se dajo izpolniti (x = 2). -/
example : ((2 : ℝ) ^ 2 - 1) / 2 / ((2 + 1) / 2 ^ 2) = 2 * (2 - 1) :=
  razlaga4_deljenje 2 (by norm_num) (by norm_num)

/-! ## Razlaga 5: seštevanje -/

/-- Razlaga 5, Povzetek: A/C ± B/C = (A ± B)/C (C ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#enak-imenovalec
besedilo: »$$\frac{A}{C} \pm \frac{B}{C} = \frac{A \pm B}{C}.$$« -/
theorem enak_imenovalec (A B C : ℝ) (_hC : C ≠ 0) : A / C + B / C = (A + B) / C ∧
    A / C - B / C = (A - B) / C :=
  ⟨(add_div A B C).symm, (sub_div A B C).symm⟩

/-- Predpostavka `enak_imenovalec` se da izpolniti (C = 2). -/
example : (1 : ℝ) / 2 + 1 / 2 = (1 + 1) / 2 ∧ (1 : ℝ) / 2 - 1 / 2 = (1 - 1) / 2 :=
  enak_imenovalec 1 1 2 two_ne_zero

/-- Ustno vprašanje 3, Bolj natančno, RACUN: A/B + C/D = AD/(BD) + CB/(BD) = (AD + BC)/(BD) (B, D ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#razlicna-imenovalca
besedilo: »$\dfrac{A}{B} + \dfrac{C}{D} = \dfrac{AD}{BD} + \dfrac{CB}{BD} = \dfrac{AD + BC}{BD}$« -/
theorem razlicna_imenovalca (A B C D : ℝ) (hB : B ≠ 0) (hD : D ≠ 0) :
    A / B + C / D = A * D / (B * D) + C * B / (B * D) ∧ A / B + C / D = (A * D + B * C) / (B * D) := by
  constructor
  · field_simp
  · rw [div_add_div _ _ hB hD]

/-- Predpostavki `razlicna_imenovalca` se dajo izpolniti (B = 3, D = 4). -/
example : (1 : ℝ) / 3 + 1 / 4 = 1 * 4 / (3 * 4) + 1 * 3 / (3 * 4) ∧
    (1 : ℝ) / 3 + 1 / 4 = (1 * 4 + 3 * 1) / (3 * 4) :=
  razlicna_imenovalca 1 3 1 4 (by norm_num) (by norm_num)

/-- Razlaga 5: 1/x + 1/(x + 2) = ((x + 2) + x)/(x(x + 2)) = (2x + 2)/(x(x + 2)) = 2(x + 1)/(x(x + 2)) za x ≠ 0,
x ≠ −2.
trditev: MAT-SS-1/ulomljeni-izrazi#razlaga5-primer
besedilo: »$\dfrac{1}{x} + \dfrac{1}{x+2} = \dfrac{(x+2) + x}{x(x+2)} = \dfrac{2x+2}{x(x+2)} = \dfrac{2(x+1)}{x(x+2)}$« -/
theorem razlaga5_primer (x : ℝ) (h0 : x ≠ 0) (h2 : x ≠ -2) :
    1 / x + 1 / (x + 2) = 2 * (x + 1) / (x * (x + 2)) := by
  have h2' : x + 2 ≠ 0 := by intro h; apply h2; linarith
  calc 1 / x + 1 / (x + 2) = ((x + 2) + x) / (x * (x + 2)) := by field_simp
    _ = (2 * x + 2) / (x * (x + 2)) := by ring
    _ = 2 * (x + 1) / (x * (x + 2)) := by ring

/-- Predpostavki `razlaga5_primer` se dajo izpolniti (x = 1). -/
example : (1 : ℝ) / 1 + 1 / (1 + 2) = 2 * (1 + 1) / (1 * (1 + 2)) :=
  razlaga5_primer 1 one_ne_zero (by norm_num)

/-- Razlaga 5, Premisli: x · x² = x³ in s tem skupnim imenovalcem je 1/x + 1/x² = (x² + x)/x³ (x ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#premisli-zmnozek
besedilo: »za skupni imenovalec kar zmnožek $x \cdot x^2 = x^3$« -/
theorem premisli_zmnozek (x : ℝ) (h0 : x ≠ 0) : x * x ^ 2 = x ^ 3 ∧
    1 / x + 1 / x ^ 2 = (x ^ 2 + x) / (x * x ^ 2) := ⟨by ring, by field_simp⟩

/-- Predpostavka `premisli_zmnozek` se da izpolniti (x = 2). -/
example := premisli_zmnozek 2 two_ne_zero

/-- Razlaga 5, Premisli: za x ≠ 0 je 1/x + 1/x² = (x + 1)/x², s skupnim imenovalcem x³ pa
(x² + x)/x³ = (x + 1)/x².
trditev: MAT-SS-1/ulomljeni-izrazi#premisli-skupni
besedilo: »Z njim takoj dobiš $\dfrac{x+1}{x^2}$. Z $x^3$ dobiš $\dfrac{x^2+x}{x^3}$, ki ga moraš še okrajšati z $x$, da prideš do istega rezultata.« -/
theorem premisli_skupni (x : ℝ) (h0 : x ≠ 0) : 1 / x + 1 / x ^ 2 = (x + 1) / x ^ 2 ∧
    1 / x + 1 / x ^ 2 = (x ^ 2 + x) / x ^ 3 ∧ (x ^ 2 + x) / x ^ 3 = (x + 1) / x ^ 2 := by
  refine ⟨by field_simp, by field_simp, by field_simp⟩

/-- Predpostavka `premisli_skupni` se da izpolniti (x = 1). -/
example : (1 : ℝ) / 1 + 1 / 1 ^ 2 = (1 + 1) / 1 ^ 2 ∧ (1 : ℝ) / 1 + 1 / 1 ^ 2 = (1 ^ 2 + 1) / 1 ^ 3 ∧
    ((1 : ℝ) ^ 2 + 1) / 1 ^ 3 = (1 + 1) / 1 ^ 2 := premisli_skupni 1 one_ne_zero

/-! ## Rešeni primeri -/

/-- Primer 1, obrazci: AC/(BC) = A/B (B, C ≠ 0); ab + ac = a(b + c); a² − b² = (a − b)(a + b).
trditev: MAT-SS-1/ulomljeni-izrazi#primer1-obrazci
besedilo: »$\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B}$ za $C \neq 0$; $\quad ab + ac = a(b+c)$; $\quad a^2 - b^2 = (a-b)(a+b)$« -/
theorem primer1_obrazci (A B C a b c : ℝ) (hB : B ≠ 0) (hC : C ≠ 0) : A * C / (B * C) = A / B ∧
    a * b + a * c = a * (b + c) ∧ a ^ 2 - b ^ 2 = (a - b) * (a + b) :=
  ⟨(krajsanje A B C hB hC).2.2, by ring, by ring⟩

/-- Predpostavki `primer1_obrazci` se dajo izpolniti (10/15 = 2/3). -/
example := primer1_obrazci 2 3 5 7 4 1 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: 3x + 6 = 3(x + 2).
trditev: MAT-SS-1/ulomljeni-izrazi#primer1-stevec
besedilo: »Števec: $3x + 6 = 3(x+2)$.« -/
theorem primer1_stevec (x : ℝ) : 3 * x + 6 = 3 * (x + 2) := by ring

/-- Primer 1, korak 2: x² − 4 = (x − 2)(x + 2).
trditev: MAT-SS-1/ulomljeni-izrazi#primer1-imenovalec
besedilo: »Imenovalec (razlika kvadratov): $x^2 - 4 = (x-2)(x+2)$.« -/
theorem primer1_imenovalec (x : ℝ) : x ^ 2 - 4 = (x - 2) * (x + 2) := by ring

/-- Primer 1, korak 3: imenovalec x² − 4 je različen od 0 (izraz je definiran) natanko pri x ≠ 2 in x ≠ −2.
trditev: MAT-SS-1/ulomljeni-izrazi#primer1-pogoji
besedilo: »Imenovalec ne sme biti $0$, zato je $x \neq 2$ in $x \neq -2$.« -/
theorem primer1_pogoji (x : ℝ) : (x ^ 2 - 4 ≠ 0 ↔ x ≠ 2 ∧ x ≠ -2) ∧
    (Kol (3 * x + 6) (x ^ 2 - 4) ↔ x ≠ 2 ∧ x ≠ -2) := by
  rw [(kol_iff _ _).1]; exact ⟨(razlaga2_pogoji x).2.2.1, (razlaga2_pogoji x).2.2.1⟩

/-- Primer 1, korak 4: 3(x + 2)/((x − 2)(x + 2)) = 3/(x − 2) za x ≠ ±2.
trditev: MAT-SS-1/ulomljeni-izrazi#primer1-krajsanje
besedilo: »Okrajšamo faktor $x+2$: $\dfrac{3(x+2)}{(x-2)(x+2)} = \dfrac{3}{x-2}$.« -/
theorem primer1_krajsanje (x : ℝ) (_h2 : x ≠ 2) (hm2 : x ≠ -2) :
    3 * (x + 2) / ((x - 2) * (x + 2)) = 3 / (x - 2) := by
  rw [← primer1_stevec, ← primer1_imenovalec]
  calc (3 * x + 6) / (x ^ 2 - 4) = 3 * (x + 2) / ((x - 2) * (x + 2)) := by ring
    _ = 3 / (x - 2) := mul_div_mul_right _ _ fun h => hm2 (by linarith)

/-- Predpostavki `primer1_krajsanje` se dajo izpolniti (x = 3). -/
example := primer1_krajsanje 3 (by norm_num) (by norm_num)

/-- Primer 1: 3x + 6 = 3(x + 2), x² − 4 = (x − 2)(x + 2); za x ≠ ±2 je (3x + 6)/(x² − 4) = 3(x + 2)/((x − 2)(x + 2))
= 3/(x − 2).
trditev: MAT-SS-1/ulomljeni-izrazi#primer1
besedilo: »Odgovor: $\dfrac{3x+6}{x^2-4} = \dfrac{3}{x-2}$ za $x \neq 2$ in $x \neq -2$.« -/
theorem primer1 (x : ℝ) (_h2 : x ≠ 2) (hm2 : x ≠ -2) :
    3 * x + 6 = 3 * (x + 2) ∧ (3 * x + 6) / (x ^ 2 - 4) = 3 / (x - 2) := by
  have hm2' : x + 2 ≠ 0 := by intro h; apply hm2; linarith
  refine ⟨by ring, ?_⟩
  calc (3 * x + 6) / (x ^ 2 - 4) = 3 * (x + 2) / ((x - 2) * (x + 2)) := by ring
    _ = 3 / (x - 2) := mul_div_mul_right _ _ hm2'

/-- Predpostavki `primer1` se dajo izpolniti (x = 3). -/
example : 3 * (3 : ℝ) + 6 = 3 * (3 + 2) ∧ (3 * (3 : ℝ) + 6) / (3 ^ 2 - 4) = 3 / (3 - 2) :=
  primer1 3 (by norm_num) (by norm_num)

/-- Primer 1, preizkus pri x = 3: (9 + 6)/(9 − 4) = 15/5 = 3 in 3/(3 − 2) = 3.
trditev: MAT-SS-1/ulomljeni-izrazi#primer1-preizkus
besedilo: »Preizkus pri $x = 3$: $\dfrac{9+6}{9-4} = \dfrac{15}{5} = 3$ in $\dfrac{3}{3-2} = 3$.« -/
theorem primer1_preizkus : ((9 + 6) / (9 - 4) : ℝ) = 15 / 5 ∧ (15 / 5 : ℝ) = 3 ∧ (3 / (3 - 2) : ℝ) = 3 := by
  norm_num

/-- Primer 2, obrazec: A/C − B/C = (A − B)/C (C ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#primer2-obrazec
besedilo: »$\dfrac{A}{C} - \dfrac{B}{C} = \dfrac{A - B}{C}$« -/
theorem primer2_obrazec (A B C : ℝ) (hC : C ≠ 0) : A / C - B / C = (A - B) / C := (enak_imenovalec A B C hC).2

/-- Predpostavka `primer2_obrazec` se da izpolniti (C = 7). -/
example := primer2_obrazec 5 3 7 (by norm_num)

/-- Primer 2, korak 1: x² − 9 = (x − 3)(x + 3); oba ulomka sta definirana natanko pri x ≠ 3 in x ≠ −3.
trditev: MAT-SS-1/ulomljeni-izrazi#primer2-pogoja
besedilo: »Razstavimo: $x^2 - 9 = (x-3)(x+3)$. Pogoja: $x \neq 3$ in $x \neq -3$.« -/
theorem primer2_pogoja (x : ℝ) : x ^ 2 - 9 = (x - 3) * (x + 3) ∧
    (Kol x (x ^ 2 - 9) ∧ Kol 2 (x + 3) ↔ x ≠ 3 ∧ x ≠ -3) := by
  refine ⟨by ring, ?_⟩
  rw [(kol_iff _ _).1, (kol_iff _ _).1, show x ^ 2 - 9 = 1 * ((x - 3) * (x - -3)) by ring,
    dva_faktorja _ _ _ _ one_ne_zero, show x + 3 = x - -3 by ring, sub_ne_zero]
  tauto

/-- Primer 2, korak 2: x/(x² − 9) = x/((x − 3)(x + 3)) in 2/(x + 3) = 2(x − 3)/((x − 3)(x + 3)) za x ≠ ±3.
trditev: MAT-SS-1/ulomljeni-izrazi#primer2-razsiritev
besedilo: »Prvi ulomek ostane, drugega razširimo z $x-3$: $\dfrac{2}{x+3} = \dfrac{2(x-3)}{(x-3)(x+3)}$.« -/
theorem primer2_razsiritev (x : ℝ) (h3 : x ≠ 3) (_hm3 : x ≠ -3) :
    x / (x ^ 2 - 9) = x / ((x - 3) * (x + 3)) ∧ 2 / (x + 3) = 2 * (x - 3) / ((x - 3) * (x + 3)) := by
  refine ⟨by rw [(primer2_pogoja x).1], ?_⟩
  rw [mul_comm (x - 3) (x + 3), mul_div_mul_right _ _ (sub_ne_zero.mpr h3)]

/-- Predpostavki `primer2_razsiritev` se dajo izpolniti (x = 1). -/
example := primer2_razsiritev 1 (by norm_num) (by norm_num)

/-- Primer 2, korak 4: x − 2(x − 3) = x − 2x + 6 = 6 − x.
trditev: MAT-SS-1/ulomljeni-izrazi#primer2-stevec
besedilo: »Števec: $x - 2(x-3) = x - 2x + 6 = 6 - x$.« -/
theorem primer2_stevec (x : ℝ) : x - 2 * (x - 3) = x - 2 * x + 6 ∧ x - 2 * x + 6 = 6 - x := by
  constructor <;> ring

open Polynomial in
/-- Primer 2, korak 5: števec 6 − x in imenovalec (x − 3)(x + 3) sta tuja polinoma (nimata skupnega nekonstantnega
faktorja), zato krajšanje ni mogoče; 6 − x ni večkratnik ne x − 3 ne x + 3.
trditev: MAT-SS-1/ulomljeni-izrazi#primer2-ni-krajsanja
besedilo: »Rezultata $\dfrac{6-x}{(x-3)(x+3)}$ ni mogoče krajšati, ker števec $6 - x$ ni večkratnik nobenega od faktorjev imenovalca.« -/
theorem primer2_ni_krajsanja : IsCoprime (6 - X : ℝ[X]) ((X - 3) * (X + 3)) ∧
    (¬ (X - 3 : ℝ[X]) ∣ 6 - X ∧ ¬ (X + 3 : ℝ[X]) ∣ 6 - X) := by
  have hc : (C (1 / 27) : ℝ[X]) * 27 = 1 := by
    rw [show (27 : ℝ[X]) = C 27 from rfl, ← C_mul]; norm_num
  refine ⟨⟨C (1 / 27) * (X + 6), C (1 / 27), by linear_combination hc⟩, ?_, ?_⟩ <;> rintro ⟨q, h⟩
  · have := congrArg (eval 3) h; norm_num at this
  · have := congrArg (eval (-3)) h; norm_num at this

/-- Primer 2: za x ≠ ±3 je x/(x² − 9) − 2/(x + 3) = x/((x − 3)(x + 3)) − 2(x − 3)/((x − 3)(x + 3))
= (x − 2(x − 3))/((x − 3)(x + 3)) = (6 − x)/((x − 3)(x + 3)); števec x − 2(x − 3) = x − 2x + 6 = 6 − x.
trditev: MAT-SS-1/ulomljeni-izrazi#primer2
besedilo: »Odgovor: izraz je enak $\dfrac{6-x}{(x-3)(x+3)}$ za $x \neq 3$ in $x \neq -3$.« -/
theorem primer2 (x : ℝ) (h3 : x ≠ 3) (hm3 : x ≠ -3) :
    x - 2 * (x - 3) = 6 - x ∧ x / (x ^ 2 - 9) - 2 / (x + 3) = (6 - x) / ((x - 3) * (x + 3)) := by
  have h3' : x - 3 ≠ 0 := sub_ne_zero.mpr h3
  have hm3' : x + 3 ≠ 0 := by intro h; apply hm3; linarith
  refine ⟨by ring, ?_⟩
  calc x / (x ^ 2 - 9) - 2 / (x + 3)
      = x / ((x - 3) * (x + 3)) - 2 * (x - 3) / ((x - 3) * (x + 3)) := by
        rw [show x ^ 2 - 9 = (x - 3) * (x + 3) by ring, mul_comm (x - 3) (x + 3),
          mul_div_mul_right _ _ h3']
    _ = (x - 2 * (x - 3)) / ((x - 3) * (x + 3)) := (sub_div _ _ _).symm
    _ = (6 - x) / ((x - 3) * (x + 3)) := by ring

/-- Predpostavki `primer2` se dajo izpolniti (x = 1). -/
example : (1 : ℝ) - 2 * (1 - 3) = 6 - 1 ∧ (1 : ℝ) / (1 ^ 2 - 9) - 2 / (1 + 3) = (6 - 1) / ((1 - 3) * (1 + 3)) :=
  primer2 1 (by norm_num) (by norm_num)

/-- Primer 2, preizkus pri x = 1: 1/(1 − 9) − 2/4 = −1/8 − 4/8 = −5/8 in (6 − 1)/((1 − 3)(1 + 3)) = 5/(−8) = −5/8.
trditev: MAT-SS-1/ulomljeni-izrazi#primer2-preizkus
besedilo: »Preizkus pri $x = 1$: $\dfrac{1}{1-9} - \dfrac{2}{4} = -\dfrac{1}{8} - \dfrac{4}{8} = -\dfrac{5}{8}$ in $\dfrac{6-1}{(1-3)(1+3)} = \dfrac{5}{-8} = -\dfrac{5}{8}$.« -/
theorem primer2_preizkus : (1 / (1 - 9) - 2 / 4 : ℝ) = -1 / 8 - 4 / 8 ∧ (-1 / 8 - 4 / 8 : ℝ) = -5 / 8 ∧
    ((6 - 1) / ((1 - 3) * (1 + 3)) : ℝ) = 5 / (-8) ∧ (5 / (-8) : ℝ) = -5 / 8 := by norm_num

/-- Primer 3, obrazci: A/B · C/D = AC/(BD) (B, D ≠ 0); a² − b² = (a − b)(a + b); a² ± 2ab + b² = (a ± b)².
trditev: MAT-SS-1/ulomljeni-izrazi#primer3-obrazci
besedilo: »$\dfrac{A}{B} \cdot \dfrac{C}{D} = \dfrac{A \cdot C}{B \cdot D}$; $\quad a^2 - b^2 = (a-b)(a+b)$; $\quad a^2 \pm 2ab + b^2 = (a \pm b)^2$« -/
theorem primer3_obrazci (A B C D a b : ℝ) (hB : B ≠ 0) (hD : D ≠ 0) : A / B * (C / D) = A * C / (B * D) ∧
    a ^ 2 - b ^ 2 = (a - b) * (a + b) ∧ a ^ 2 + 2 * a * b + b ^ 2 = (a + b) ^ 2 ∧
    a ^ 2 - 2 * a * b + b ^ 2 = (a - b) ^ 2 :=
  ⟨mnozenje A B C D hB hD, by ring, by ring, by ring⟩

/-- Predpostavki `primer3_obrazci` se dajo izpolniti (B = 3, D = 7). -/
example := primer3_obrazci 2 3 5 7 4 1 (by norm_num) (by norm_num)

/-- Primer 3, pogoji: x² − 2x = x(x − 2), x² − 4x + 4 = (x − 2)², x² + 4x + 4 = (x + 2)²; imenovalci x − 2,
x² − 2x, x² + 4x + 4 so različni od 0 natanko pri x ≠ 0, x ≠ 2, x ≠ −2.
trditev: MAT-SS-1/ulomljeni-izrazi#primer3-pogoji
besedilo: »1. Razstavimo imenovalce in števce: $x^2 - 2x = x(x-2)$, $x^2 - 4x + 4 = (x-2)^2$, $x^2 + 4x + 4 = (x+2)^2$. 2. Pogoji: $x \neq 0$, $x \neq 2$ (iz $x(x-2)$) in $x \neq -2$ (iz $(x+2)^2$).« -/
theorem primer3_pogoji (x : ℝ) : x ^ 2 - 2 * x = x * (x - 2) ∧ x ^ 2 - 4 * x + 4 = (x - 2) ^ 2 ∧
    x ^ 2 + 4 * x + 4 = (x + 2) ^ 2 ∧
    (x - 2 ≠ 0 ∧ x ^ 2 - 2 * x ≠ 0 ∧ x ^ 2 + 4 * x + 4 ≠ 0 ↔ x ≠ 0 ∧ x ≠ 2 ∧ x ≠ -2) := by
  refine ⟨by ring, by ring, by ring, ?_⟩
  rw [show x ^ 2 - 2 * x = 1 * ((x - 0) * (x - 2)) by ring, dva_faktorja _ _ _ _ one_ne_zero,
    show x ^ 2 + 4 * x + 4 = 1 * ((x - -2) * (x - -2)) by ring, dva_faktorja _ _ _ _ one_ne_zero,
    sub_ne_zero]
  tauto

/-- Primer 3, korak 1: x² − 2x = x(x − 2), x² − 4x + 4 = (x − 2)², x² + 4x + 4 = (x + 2)².
trditev: MAT-SS-1/ulomljeni-izrazi#primer3-razcep
besedilo: »Razstavimo imenovalce in števce: $x^2 - 2x = x(x-2)$, $x^2 - 4x + 4 = (x-2)^2$, $x^2 + 4x + 4 = (x+2)^2$.« -/
theorem primer3_razcep (x : ℝ) : x ^ 2 - 2 * x = x * (x - 2) ∧ x ^ 2 - 4 * x + 4 = (x - 2) ^ 2 ∧
    x ^ 2 + 4 * x + 4 = (x + 2) ^ 2 := ⟨by ring, by ring, by ring⟩

/-- Primer 3, korak 2: x(x − 2) ≠ 0 natanko pri x ≠ 0 in x ≠ 2, (x + 2)² ≠ 0 natanko pri x ≠ −2; vsi trije ulomki so
definirani natanko pri x ≠ 0, x ≠ 2 in x ≠ −2.
trditev: MAT-SS-1/ulomljeni-izrazi#primer3-pogoji-iz
besedilo: »Pogoji: $x \neq 0$, $x \neq 2$ (iz $x(x-2)$) in $x \neq -2$ (iz $(x+2)^2$).« -/
theorem primer3_pogoji_iz (x : ℝ) : (x * (x - 2) ≠ 0 ↔ x ≠ 0 ∧ x ≠ 2) ∧ ((x + 2) ^ 2 ≠ 0 ↔ x ≠ -2) ∧
    (Kol x (x - 2) ∧ Kol 4 (x ^ 2 - 2 * x) ∧ Kol (x ^ 2 - 4 * x + 4) (x ^ 2 + 4 * x + 4) ↔
      x ≠ 0 ∧ x ≠ 2 ∧ x ≠ -2) := by
  refine ⟨by rw [mul_ne_zero_iff, sub_ne_zero], ?_, ?_⟩
  · rw [Ne, sq_eq_zero_iff, ← eq_neg_iff_add_eq_zero]
  · rw [(kol_iff _ _).1, (kol_iff _ _).1, (kol_iff _ _).1]; exact (primer3_pogoji x).2.2.2

/-- Primer 3, korak 3: x/(x − 2) = x²/(x(x − 2)), zato je oklepaj x/(x − 2) − 4/(x² − 2x) = (x² − 4)/(x(x − 2))
(x ≠ 0, x ≠ 2).
trditev: MAT-SS-1/ulomljeni-izrazi#primer3-oklepaj
besedilo: »Prvi ulomek razširimo z $x$: $\dfrac{x}{x-2} = \dfrac{x^2}{x(x-2)}$. Torej $\dfrac{x^2 - 4}{x(x-2)}$.« -/
theorem primer3_oklepaj (x : ℝ) (h0 : x ≠ 0) (h2 : x ≠ 2) : x / (x - 2) = x ^ 2 / (x * (x - 2)) ∧
    x / (x - 2) - 4 / (x ^ 2 - 2 * x) = (x ^ 2 - 4) / (x * (x - 2)) := by
  have h2' : x - 2 ≠ 0 := sub_ne_zero.mpr h2
  have e : x / (x - 2) = x ^ 2 / (x * (x - 2)) := by field_simp
  exact ⟨e, by rw [e, (primer3_razcep x).1, sub_div]⟩

/-- Predpostavki `primer3_oklepaj` se dajo izpolniti (x = 3). -/
example := primer3_oklepaj 3 (by norm_num) (by norm_num)

/-- Primer 3, korak 4: x² − 4 = (x − 2)(x + 2) in (x − 2)(x + 2)/(x(x − 2)) = (x + 2)/x (x ≠ 0, x ≠ 2).
trditev: MAT-SS-1/ulomljeni-izrazi#primer3-krajsanje
besedilo: »Števec je razlika kvadratov: $x^2 - 4 = (x-2)(x+2)$. Okrajšamo faktor $x-2$: $\dfrac{(x-2)(x+2)}{x(x-2)} = \dfrac{x+2}{x}$.« -/
theorem primer3_krajsanje (x : ℝ) (h0 : x ≠ 0) (h2 : x ≠ 2) : x ^ 2 - 4 = (x - 2) * (x + 2) ∧
    (x - 2) * (x + 2) / (x * (x - 2)) = (x + 2) / x := by
  have h2' : x - 2 ≠ 0 := sub_ne_zero.mpr h2
  exact ⟨by ring, by field_simp⟩

/-- Predpostavki `primer3_krajsanje` se dajo izpolniti (x = 3). -/
example := primer3_krajsanje 3 (by norm_num) (by norm_num)

/-- Primer 3: za x ≠ 0, 2, −2 je (x/(x − 2) − 4/(x² − 2x))·(x² − 4x + 4)/(x² + 4x + 4)
= (x² − 4)/(x(x − 2)) · (x − 2)²/(x + 2)² = (x + 2)/x · (x − 2)²/(x + 2)² = (x − 2)²/(x(x + 2)); oklepaj
x/(x − 2) = x²/(x(x − 2)) in (x − 2)(x + 2)/(x(x − 2)) = (x + 2)/x.
trditev: MAT-SS-1/ulomljeni-izrazi#primer3
besedilo: »Odgovor: izraz je enak $\dfrac{(x-2)^2}{x(x+2)}$ za $x \neq 0$, $x \neq 2$ in $x \neq -2$.« -/
theorem primer3 (x : ℝ) (h0 : x ≠ 0) (h2 : x ≠ 2) (hm2 : x ≠ -2) :
    x / (x - 2) = x ^ 2 / (x * (x - 2)) ∧
    x / (x - 2) - 4 / (x ^ 2 - 2 * x) = (x + 2) / x ∧
    (x / (x - 2) - 4 / (x ^ 2 - 2 * x)) * ((x ^ 2 - 4 * x + 4) / (x ^ 2 + 4 * x + 4)) =
      (x - 2) ^ 2 / (x * (x + 2)) := by
  have h2' : x - 2 ≠ 0 := sub_ne_zero.mpr h2
  have hm2' : x + 2 ≠ 0 := by intro h; apply hm2; linarith
  have hok : x / (x - 2) - 4 / (x ^ 2 - 2 * x) = (x + 2) / x := by
    calc x / (x - 2) - 4 / (x ^ 2 - 2 * x) = x ^ 2 / (x * (x - 2)) - 4 / (x * (x - 2)) := by
          rw [show x ^ 2 - 2 * x = x * (x - 2) by ring]; field_simp
      _ = (x ^ 2 - 4) / (x * (x - 2)) := (sub_div _ _ _).symm
      _ = (x - 2) * (x + 2) / (x * (x - 2)) := by ring
      _ = (x + 2) / x := by field_simp
  refine ⟨by field_simp, hok, ?_⟩
  calc (x / (x - 2) - 4 / (x ^ 2 - 2 * x)) * ((x ^ 2 - 4 * x + 4) / (x ^ 2 + 4 * x + 4))
      = (x + 2) / x * ((x - 2) ^ 2 / (x + 2) ^ 2) := by
        rw [hok, show x ^ 2 - 4 * x + 4 = (x - 2) ^ 2 by ring, show x ^ 2 + 4 * x + 4 = (x + 2) ^ 2 by ring]
    _ = (x - 2) ^ 2 / (x * (x + 2)) := by field_simp

/-- Predpostavke `primer3` se dajo izpolniti (x = 3). -/
example : (3 : ℝ) / (3 - 2) - 4 / (3 ^ 2 - 2 * 3) = (3 + 2) / 3 :=
  (primer3 3 (by norm_num) (by norm_num) (by norm_num)).2.1

/-- Primer 3, preizkus pri x = 3: oklepaj 3 − 4/3 = 5/3, drugi ulomek 1/25, produkt 5/75 = 1/15 in
(3 − 2)²/(3·5) = 1/15.
trditev: MAT-SS-1/ulomljeni-izrazi#primer3-preizkus
besedilo: »Preizkus pri $x = 3$: oklepaj je $3 - \dfrac{4}{3} = \dfrac{5}{3}$, drugi ulomek je $\dfrac{1}{25}$, produkt $\dfrac{5}{75} = \dfrac{1}{15}$. Rezultat: $\dfrac{(3-2)^2}{3 \cdot 5} = \dfrac{1}{15}$.« -/
theorem primer3_preizkus : ((3 : ℝ) / (3 - 2) - 4 / (3 ^ 2 - 2 * 3)) = 3 - 4 / 3 ∧ (3 - 4 / 3 : ℝ) = 5 / 3 ∧
    (((3 : ℝ) ^ 2 - 4 * 3 + 4) / (3 ^ 2 + 4 * 3 + 4)) = 1 / 25 ∧ (5 / 3 * (1 / 25) : ℝ) = 5 / 75 ∧
    (5 / 75 : ℝ) = 1 / 15 ∧ ((3 - 2) ^ 2 / (3 * 5) : ℝ) = 1 / 15 := by norm_num

/-- Primer 4, obrazec: A/B + C/D = (AD + CB)/(BD) (B, D ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#primer4-obrazec
besedilo: »$\dfrac{A}{B} + \dfrac{C}{D} = \dfrac{A \cdot D + C \cdot B}{B \cdot D}$« -/
theorem primer4_obrazec (A B C D : ℝ) (hB : B ≠ 0) (hD : D ≠ 0) :
    A / B + C / D = (A * D + C * B) / (B * D) := by
  rw [(razlicna_imenovalca A B C D hB hD).2, mul_comm B C]

/-- Predpostavki `primer4_obrazec` se dajo izpolniti (1/3 + 1/4). -/
example := primer4_obrazec 1 3 1 4 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: 40 udarcev v tempu t traja 40 · 60/t = 2400/t, en udarec v tempu t + 20 traja 60/(t + 20),
40 udarcev pa 2400/(t + 20) (sekund, t > 0).
trditev: MAT-SS-1/ulomljeni-izrazi#primer4-casa
besedilo: »Uvod traja $40 \cdot \dfrac{60}{t} = \dfrac{2400}{t}$ sekund. En udarec v tempu $t + 20$ traja $\dfrac{60}{t+20}\,\text{s}$, zato refren traja $\dfrac{2400}{t+20}$ sekund.« -/
theorem primer4_casa (t : ℝ) (_ht : 0 < t) : cas 40 t = 40 * (60 / t) ∧ 40 * (60 / t) = 2400 / t ∧
    cas 1 (t + 20) = 60 / (t + 20) ∧ cas 40 (t + 20) = 2400 / (t + 20) := by
  refine ⟨rfl, by ring, by rw [cas, one_mul], by rw [cas]; ring⟩

/-- Predpostavka `primer4_casa` se da izpolniti (t = 100). -/
example := primer4_casa 100 (by norm_num)

/-- Primer 4, korak 3: skupni čas 2400/t + 2400/(t + 20) = (2400(t + 20) + 2400t)/(t(t + 20)) za t ≠ 0, t ≠ −20.
trditev: MAT-SS-1/ulomljeni-izrazi#primer4-skupni
besedilo: »$\dfrac{2400}{t} + \dfrac{2400}{t+20} = \dfrac{2400(t+20) + 2400t}{t(t+20)}$.« -/
theorem primer4_skupni (t : ℝ) (h0 : t ≠ 0) (h20 : t ≠ -20) : cas 40 t + cas 40 (t + 20) = 2400 / t + 2400 / (t + 20) ∧
    2400 / t + 2400 / (t + 20) = (2400 * (t + 20) + 2400 * t) / (t * (t + 20)) := by
  have h20' : t + 20 ≠ 0 := fun h => h20 (by linarith)
  exact ⟨by rw [cas, cas]; ring, primer4_obrazec 2400 t 2400 (t + 20) h0 h20'⟩

/-- Predpostavki `primer4_skupni` se dajo izpolniti (t = 100). -/
example := primer4_skupni 100 (by norm_num) (by norm_num)

/-- Primer 4: 40·60/t = 2400/t, 40·60/(t + 20) = 2400/(t + 20); za t ≠ 0, t ≠ −20 je
2400/t + 2400/(t + 20) = (2400(t + 20) + 2400t)/(t(t + 20)) = (4800t + 48000)/(t(t + 20)) = 4800(t + 10)/(t(t + 20)).
trditev: MAT-SS-1/ulomljeni-izrazi#primer4
besedilo: »Števec je $2400t + 48000 + 2400t = 4800t + 48000 = 4800(t+10)$, torej je skupni čas $\dfrac{4800(t+10)}{t(t+20)}$ sekund.« -/
theorem primer4 (t : ℝ) (h0 : t ≠ 0) (h20 : t ≠ -20) :
    40 * (60 / t) = 2400 / t ∧ 40 * (60 / (t + 20)) = 2400 / (t + 20) ∧
    2400 / t + 2400 / (t + 20) = 4800 * (t + 10) / (t * (t + 20)) := by
  have h20' : t + 20 ≠ 0 := by intro h; apply h20; linarith
  refine ⟨by ring, by ring, ?_⟩
  calc 2400 / t + 2400 / (t + 20) = (2400 * (t + 20) + 2400 * t) / (t * (t + 20)) := by
        rw [div_add_div _ _ h0 h20']; ring
    _ = (4800 * t + 48000) / (t * (t + 20)) := by ring
    _ = 4800 * (t + 10) / (t * (t + 20)) := by ring

/-- Primer 4: tempo je pozitiven, zato sta pogoja t ≠ 0 in t ≠ −20 izpolnjena.
trditev: MAT-SS-1/ulomljeni-izrazi#primer4-pogoj
besedilo: »Tempo je pozitiven, zato sta v glasbi izpolnjena sama od sebe.« -/
theorem primer4_pogoj (t : ℝ) (ht : 0 < t) : t ≠ 0 ∧ t ≠ -20 := ⟨ht.ne', by intro h; linarith⟩

/-- Predpostavke `primer4` in `primer4_pogoj` se dajo izpolniti (t = 100). -/
example : (2400 : ℝ) / 100 + 2400 / (100 + 20) = 4800 * (100 + 10) / (100 * (100 + 20)) ∧
    (100 : ℝ) ≠ 0 ∧ (100 : ℝ) ≠ -20 :=
  ⟨(primer4 100 (by norm_num) (by norm_num)).2.2, primer4_pogoj 100 (by norm_num)⟩

/-- Primer 4, Premisli: pri t = 100 je 4800·110/(100·120) = 528000/12000 = 44 s; uvod 2400/100 = 24 s,
refren 2400/120 = 20 s, skupaj 44 s.
trditev: MAT-SS-1/ulomljeni-izrazi#primer4-vrednost
besedilo: »Pri $t = 100$ je to $\dfrac{4800 \cdot 110}{100 \cdot 120} = \dfrac{528000}{12000} = 44$ sekund. Preizkus: uvod traja $\dfrac{2400}{100} = 24\,\text{s}$, refren $\dfrac{2400}{120} = 20\,\text{s}$, skupaj $44\,\text{s}$.« -/
theorem primer4_vrednost : (4800 * (100 + 10) / (100 * (100 + 20)) : ℝ) = 528000 / 12000 ∧
    (528000 / 12000 : ℝ) = 44 ∧ (2400 / 100 : ℝ) = 24 ∧ (2400 / 120 : ℝ) = 20 ∧ (24 + 20 : ℝ) = 44 := by
  norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1, Ponovitev: (x + 3)/3 ni x (pri x = 3 je 2), (x² + 5)/(x² + 3) ni 5/3 (pri x = 1 je 3/2);
(x² + 2x)/x = x(x + 2)/x = x + 2 za x ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#napaka-cleni
besedilo: »Pravilno: razstavi in krajšaj faktorje, na primer $\dfrac{x^2+2x}{x} = \dfrac{x(x+2)}{x} = x+2$ za $x \neq 0$. Izraz $\dfrac{x+3}{3}$ pri $x = 3$ da $2$, ne $3$.« -/
theorem napaka_cleni : ((3 : ℝ) + 3) / 3 = 2 ∧ (¬ ∀ x : ℝ, (x + 3) / 3 = x) ∧
    (¬ ∀ x : ℝ, (x ^ 2 + 5) / (x ^ 2 + 3) = 5 / 3) ∧
    (∀ x : ℝ, x ≠ 0 → (x ^ 2 + 2 * x) / x = x + 2) := by
  refine ⟨by norm_num, fun h => ?_, fun h => ?_, fun x hx => ?_⟩
  · have := h 3; norm_num at this
  · have := h 1; norm_num at this
  · calc (x ^ 2 + 2 * x) / x = x * (x + 2) / x := by ring
      _ = x + 2 := by field_simp

/-- Predpostavka `napaka_cleni` se da izpolniti (x = 5). -/
example := napaka_cleni.2.2.2 5 (by norm_num)

/-- Pogoste napake 2, Ponovitev, Analogija: za x, y ≠ 0 je 1/x + 1/y = y/(xy) + x/(xy) = (x + y)/(xy); pri
x = y = 2 je vsota 1, napačni 2/(x + y) pa 1/2.
trditev: MAT-SS-1/ulomljeni-izrazi#napaka-sestevanje
besedilo: »Pravilno: $\dfrac{1}{x} + \dfrac{1}{y} = \dfrac{y}{xy} + \dfrac{x}{xy} = \dfrac{x+y}{xy}$. Pri $x = y = 2$ je vsota $1$, napačni izraz pa da $\dfrac{1}{2}$.« -/
theorem napaka_sestevanje (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    1 / x + 1 / y = y / (x * y) + x / (x * y) ∧ 1 / x + 1 / y = (x + y) / (x * y) ∧
    (1 / 2 + 1 / 2 : ℝ) = 1 ∧ (2 / (2 + 2) : ℝ) = 1 / 2 := by
  refine ⟨by field_simp, by field_simp; ring, by norm_num, by norm_num⟩

/-- Predpostavki `napaka_sestevanje` se dajo izpolniti (x = y = 2). -/
example : (1 : ℝ) / 2 + 1 / 2 = (2 + 2) / (2 * 2) := (napaka_sestevanje 2 2 two_ne_zero two_ne_zero).2.1

/-- Pogoste napake 3: za x ≠ −1 je 5x/(x + 1) − (2x − 3)/(x + 1) = (5x − (2x − 3))/(x + 1) = (3x + 3)/(x + 1)
= 3(x + 1)/(x + 1) = 3; napačni (5x − 2x − 3)/(x + 1) ni vedno 3.
trditev: MAT-SS-1/ulomljeni-izrazi#napaka-oklepaj
besedilo: »Pravilno: $\dfrac{5x - (2x-3)}{x+1} = \dfrac{3x+3}{x+1} = \dfrac{3(x+1)}{x+1} = 3$ za $x \neq -1$.« -/
theorem napaka_oklepaj : (∀ x : ℝ, x ≠ -1 → 5 * x / (x + 1) - (2 * x - 3) / (x + 1) = 3) ∧
    ¬ ∀ x : ℝ, x ≠ -1 → (5 * x - 2 * x - 3) / (x + 1) = 3 := by
  refine ⟨fun x hx => ?_, fun h => ?_⟩
  · have h1 : x + 1 ≠ 0 := by intro h; apply hx; linarith
    calc 5 * x / (x + 1) - (2 * x - 3) / (x + 1) = (5 * x - (2 * x - 3)) / (x + 1) := (sub_div _ _ _).symm
      _ = (3 * x + 3) / (x + 1) := by ring
      _ = 3 * (x + 1) / (x + 1) := by ring
      _ = 3 := by field_simp
  · have := h 0 (by norm_num); norm_num at this

/-- Predpostavka `napaka_oklepaj` se da izpolniti (x = 2). -/
example := napaka_oklepaj.1 2 (by norm_num)

/-- Pogoste napake 4: (x² − x)/x = x(x − 1)/x = x − 1 za x ≠ 0; pri x = 0 je imenovalec 0.
trditev: MAT-SS-1/ulomljeni-izrazi#napaka-pogoji
besedilo: »Pravilno: $\dfrac{x(x-1)}{x} = x - 1$ za $x \neq 0$.« -/
theorem napaka_pogoji (x : ℝ) (hx : x ≠ 0) : (x ^ 2 - x) / x = x - 1 := by
  calc (x ^ 2 - x) / x = x * (x - 1) / x := by ring
    _ = x - 1 := by field_simp

/-- Predpostavka `napaka_pogoji` se da izpolniti (x = 2). -/
example : ((2 : ℝ) ^ 2 - 2) / 2 = 2 - 1 := napaka_pogoji 2 two_ne_zero

/-- Pogoste napake 5 in Preveri se 3: za x ≠ 3 je (x − 3)/(3 − x) = (x − 3)/(−(x − 3)) = −1 (ne 1); prav tako
(x − 5)/(5 − x) = −1 za x ≠ 5 (pri x = 7: x − 5 = 2, 5 − x = −2).
trditev: MAT-SS-1/ulomljeni-izrazi#napaka-nasprotna
besedilo: »Pravilno: $\dfrac{x-3}{3-x} = \dfrac{x-3}{-(x-3)} = -1$ za $x \neq 3$.« -/
theorem napaka_nasprotna : (∀ x : ℝ, x ≠ 3 → (x - 3) / (3 - x) = -1) ∧
    (∀ x : ℝ, x ≠ 5 → (x - 5) / (5 - x) = -1) ∧ (7 - 5 : ℝ) = 2 ∧ (5 - 7 : ℝ) = -2 ∧ (-1 : ℝ) ≠ 1 ∧
    (-1 : ℝ) ≠ 0 := by
  refine ⟨fun x hx => (nasprotna x 3 hx).2, fun x hx => (nasprotna x 5 hx).2, by norm_num, by norm_num,
    by norm_num, by norm_num⟩

/-- Predpostavki `napaka_nasprotna` se dajo izpolniti (x = 4). -/
example := And.intro (napaka_nasprotna.1 4 (by norm_num)) (napaka_nasprotna.2.1 4 (by norm_num))

/-! ## Povzetek in ponovitev -/

/-- Povzetek: A/B je definiran natanko tedaj, ko B ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#povzetek-definiran
besedilo: »$\dfrac{A}{B}$ je definiran samo, kadar je $B \neq 0$.« -/
theorem povzetek_definiran (A B : ℝ) : Kol A B ↔ B ≠ 0 := (kol_iff A B).1

/-- Povzetek, krajšanje: AC/(BC) je definiran natanko pri B ≠ 0 in C ≠ 0, in takrat je AC/(BC) = A/B.
trditev: MAT-SS-1/ulomljeni-izrazi#povzetek-krajsanje
besedilo: »$$\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B}$$« -/
theorem povzetek_krajsanje (A B C : ℝ) : (Kol (A * C) (B * C) ↔ B ≠ 0 ∧ C ≠ 0) ∧
    (B ≠ 0 → C ≠ 0 → A * C / (B * C) = A / B) :=
  ⟨by rw [(kol_iff _ _).1, mul_ne_zero_iff], krajsanje_obrazec A B C⟩

/-- Predpostavki `povzetek_krajsanje` se dajo izpolniti (10/15 = 2/3). -/
example := (povzetek_krajsanje 2 3 5).2 (by norm_num) (by norm_num)

/-- Povzetek, množenje: A/B · C/D = AC/(BD) (B, D ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#povzetek-mnozenje
besedilo: »$$\dfrac{A}{B} \cdot \dfrac{C}{D} = \dfrac{A \cdot C}{B \cdot D}$$« -/
theorem povzetek_mnozenje (A B C D : ℝ) (hB : B ≠ 0) (hD : D ≠ 0) : A / B * (C / D) = A * C / (B * D) :=
  mnozenje A B C D hB hD

/-- Predpostavki `povzetek_mnozenje` se dajo izpolniti (2/3 · 5/7). -/
example := povzetek_mnozenje 2 3 5 7 (by norm_num) (by norm_num)

/-- Povzetek, pogoj pri deljenju: količnik A/B : C/D je pri B, D ≠ 0 definiran natanko pri C ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#povzetek-pogoj-deljenja
besedilo: »**Deljenje** ($C \neq 0$):« -/
theorem povzetek_pogoj_deljenja (A B C D : ℝ) (_hB : B ≠ 0) (hD : D ≠ 0) : Kol (A / B) (C / D) ↔ C ≠ 0 := by
  rw [(kol_iff _ _).1, delitelj_ni_nic C D hD]

/-- Predpostavki `povzetek_pogoj_deljenja` se dajo izpolniti (2/3 : 5/7). -/
example := povzetek_pogoj_deljenja 2 3 5 7 (by norm_num) (by norm_num)

/-- Povzetek, deljenje: A/B : C/D = A/B · D/C (B, C, D ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#povzetek-deljenje
besedilo: »$$\dfrac{A}{B} : \dfrac{C}{D} = \dfrac{A}{B} \cdot \dfrac{D}{C}$$« -/
theorem povzetek_deljenje (A B C D : ℝ) (hB : B ≠ 0) (hC : C ≠ 0) (hD : D ≠ 0) :
    A / B / (C / D) = A / B * (D / C) := (deljenje A B C D hB hC hD).2

/-- Predpostavke `povzetek_deljenje` se dajo izpolniti (2/3 : 5/7). -/
example := povzetek_deljenje 2 3 5 7 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek, seštevanje in odštevanje: A/C ± B/C = (A ± B)/C (C ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#povzetek-sestevanje
besedilo: »$$\dfrac{A}{C} \pm \dfrac{B}{C} = \dfrac{A \pm B}{C}$$« -/
theorem povzetek_sestevanje (A B C : ℝ) (hC : C ≠ 0) : A / C + B / C = (A + B) / C ∧ A / C - B / C = (A - B) / C :=
  enak_imenovalec A B C hC

/-- Predpostavka `povzetek_sestevanje` se da izpolniti (5/7 ± 3/7). -/
example := povzetek_sestevanje 5 3 7 (by norm_num)

/-- Povzetek: b − a = −(a − b).
trditev: MAT-SS-1/ulomljeni-izrazi#povzetek-nasprotna
besedilo: »Faktorja $a - b$ in $b - a$ sta nasprotna: $b - a = -(a - b)$.« -/
theorem povzetek_nasprotna (a b : ℝ) : b - a = -(a - b) := by ring

/-- Ponovitev: AC/(BC) = A/B za B ≠ 0, C ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#ponovitev-krajsanje
besedilo: »$\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B}$, $B \neq 0$, $C \neq 0$« -/
theorem ponovitev_krajsanje (A B C : ℝ) (hB : B ≠ 0) (hC : C ≠ 0) : A * C / (B * C) = A / B :=
  krajsanje_obrazec A B C hB hC

/-- Predpostavki `ponovitev_krajsanje` se dajo izpolniti (14/21 = 2/3). -/
example := ponovitev_krajsanje 2 3 7 (by norm_num) (by norm_num)

/-- Ponovitev: A/B · C/D = AC/(BD) (B, D ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#ponovitev-mnozenje
besedilo: »$\dfrac{A}{B} \cdot \dfrac{C}{D} = \dfrac{A \cdot C}{B \cdot D}$« -/
theorem ponovitev_mnozenje (A B C D : ℝ) (hB : B ≠ 0) (hD : D ≠ 0) : A / B * (C / D) = A * C / (B * D) :=
  mnozenje A B C D hB hD

/-- Predpostavki `ponovitev_mnozenje` se dajo izpolniti (4/5 · 2/3). -/
example := ponovitev_mnozenje 4 5 2 3 (by norm_num) (by norm_num)

/-- Ponovitev: A/B : C/D = A/B · D/C za C ≠ 0 (in B, D ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#ponovitev-deljenje
besedilo: »$\dfrac{A}{B} : \dfrac{C}{D} = \dfrac{A}{B} \cdot \dfrac{D}{C}$, $C \neq 0$« -/
theorem ponovitev_deljenje (A B C D : ℝ) (hB : B ≠ 0) (hC : C ≠ 0) (hD : D ≠ 0) :
    A / B / (C / D) = A / B * (D / C) := (deljenje A B C D hB hC hD).2

/-- Predpostavke `ponovitev_deljenje` se dajo izpolniti (4/5 : 2/3). -/
example := ponovitev_deljenje 4 5 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Ponovitev: A/C ± B/C = (A ± B)/C (C ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#ponovitev-sestevanje
besedilo: »$\dfrac{A}{C} \pm \dfrac{B}{C} = \dfrac{A \pm B}{C}$« -/
theorem ponovitev_sestevanje (A B C : ℝ) (hC : C ≠ 0) : A / C + B / C = (A + B) / C ∧
    A / C - B / C = (A - B) / C := enak_imenovalec A B C hC

/-- Predpostavka `ponovitev_sestevanje` se da izpolniti (4/9 ± 1/9). -/
example := ponovitev_sestevanje 4 1 9 (by norm_num)

/-- Ponovitev: b − a = −(a − b).
trditev: MAT-SS-1/ulomljeni-izrazi#ponovitev-nasprotna
besedilo: »$b - a = -(a-b)$ (na pamet)« -/
theorem ponovitev_nasprotna (a b : ℝ) : b - a = -(a - b) := by ring

/-- Ponovitev: (x + 3)/3 ni x: enakost velja samo pri x = 3/2, pri vsakem drugem x pa ne.
trditev: MAT-SS-1/ulomljeni-izrazi#ponovitev-cleni
besedilo: »$\dfrac{x+3}{3} \neq x$« -/
theorem ponovitev_cleni (x : ℝ) : ((x + 3) / 3 = x ↔ x = 3 / 2) ∧ ¬ ∀ x : ℝ, (x + 3) / 3 = x := by
  refine ⟨by constructor <;> intro h <;> linarith, fun h => ?_⟩
  have := h 0; norm_num at this

/-- Ponovitev: za x, y ≠ 0 je 1/x + 1/y = (x + y)/(xy); to nikoli ni 2/(x + y) (če je x + y ≠ 0, da izraz sploh je
definiran), ker bi bilo x² + y² = 0.
trditev: MAT-SS-1/ulomljeni-izrazi#ponovitev-razlicna
besedilo: »$\dfrac{1}{x} + \dfrac{1}{y} = \dfrac{x+y}{xy}$, ne $\dfrac{2}{x+y}$.« -/
theorem ponovitev_razlicna (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) : 1 / x + 1 / y = (x + y) / (x * y) ∧
    (x + y ≠ 0 → 1 / x + 1 / y ≠ 2 / (x + y)) := by
  have e := (napaka_sestevanje x y hx hy).2.1
  refine ⟨e, fun hs h => ?_⟩
  rw [e, div_eq_div_iff (mul_ne_zero hx hy) hs] at h
  have : 0 < x ^ 2 := by positivity
  nlinarith [sq_nonneg y]

/-- Predpostavke `ponovitev_razlicna` se dajo izpolniti (x = y = 2). -/
example := (ponovitev_razlicna 2 2 two_ne_zero two_ne_zero).2 (by norm_num)

/-! ## Za maturo -/

/-- Naloga 1: x² − 5x + 6 = (x − 2)(x − 3); 18 − 2x² = 2(9 − x²) = 2(3 − x)(3 + x); imenovalec je 0 natanko pri
x = 3 ali x = −3.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga1-razcep
besedilo: »1. Števec razstavimo po Vietovem pravilu: $x^2 - 5x + 6 = (x - 2)(x - 3)$. 2. Imenovalec: $18 - 2x^2 = 2(9 - x^2) = 2(3 - x)(3 + x)$. Imenovalec je enak $0$ pri $x = 3$ in pri $x = -3$, zato mora veljati $x \neq 3$ in $x \neq -3$.« -/
theorem naloga1_razcep (x : ℝ) : x ^ 2 - 5 * x + 6 = (x - 2) * (x - 3) ∧ 18 - 2 * x ^ 2 = 2 * (9 - x ^ 2) ∧
    2 * (9 - x ^ 2) = 2 * (3 - x) * (3 + x) ∧ (18 - 2 * x ^ 2 ≠ 0 ↔ x ≠ 3 ∧ x ≠ -3) := by
  refine ⟨by ring, by ring, by ring, ?_⟩
  rw [show 18 - 2 * x ^ 2 = (-2) * ((x - 3) * (x - -3)) by ring, dva_faktorja _ _ _ _ (by norm_num)]

/-- Naloga 1, korak 1: x² − 5x + 6 = (x − 2)(x − 3).
trditev: MAT-SS-1/ulomljeni-izrazi#naloga1-stevec
besedilo: »$x^2 - 5x + 6 = (x - 2)(x - 3)$.« -/
theorem naloga1_stevec (x : ℝ) : x ^ 2 - 5 * x + 6 = (x - 2) * (x - 3) := by ring

/-- Naloga 1, korak 2: 18 − 2x² = 2(9 − x²) = 2(3 − x)(3 + x); imenovalec je 0 natanko pri x = 3 ali x = −3, različen
od 0 pa natanko pri x ≠ 3 in x ≠ −3.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga1-imenovalec
besedilo: »Imenovalec: $18 - 2x^2 = 2(9 - x^2) = 2(3 - x)(3 + x)$. Imenovalec je enak $0$ pri $x = 3$ in pri $x = -3$, zato mora veljati $x \neq 3$ in $x \neq -3$.« -/
theorem naloga1_imenovalec (x : ℝ) : 18 - 2 * x ^ 2 = 2 * (9 - x ^ 2) ∧ 2 * (9 - x ^ 2) = 2 * (3 - x) * (3 + x) ∧
    (18 - 2 * x ^ 2 = 0 ↔ x = 3 ∨ x = -3) ∧ (18 - 2 * x ^ 2 ≠ 0 ↔ x ≠ 3 ∧ x ≠ -3) := by
  have h := naloga1_razcep x
  exact ⟨h.2.1, h.2.2.1, by have := h.2.2.2; tauto, h.2.2.2⟩

/-- Naloga 1, korak 3: 3 − x = −(x − 3), zato je (x − 2)(x − 3)/(2(3 − x)(3 + x)) = (x − 2)(x − 3)/(−2(x − 3)(x + 3))
= −(x − 2)/(2(x + 3)) = (2 − x)/(2(x + 3)) za x ≠ ±3.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga1-krajsanje
besedilo: »Faktorja $x - 3$ in $3 - x$ sta nasprotna, saj je $3 - x = -(x - 3)$. Zato je $\dfrac{(x - 2)(x - 3)}{2(3 - x)(3 + x)} = \dfrac{(x - 2)(x - 3)}{-2(x - 3)(x + 3)} = -\dfrac{x - 2}{2(x + 3)} = \dfrac{2 - x}{2(x + 3)}$.« -/
theorem naloga1_krajsanje (x : ℝ) (h3 : x ≠ 3) (hm3 : x ≠ -3) : 3 - x = -(x - 3) ∧
    (x - 2) * (x - 3) / (2 * (3 - x) * (3 + x)) = (x - 2) * (x - 3) / (-2 * (x - 3) * (x + 3)) ∧
    (x - 2) * (x - 3) / (-2 * (x - 3) * (x + 3)) = -((x - 2) / (2 * (x + 3))) ∧
    -((x - 2) / (2 * (x + 3))) = (2 - x) / (2 * (x + 3)) := by
  have h3' : x - 3 ≠ 0 := sub_ne_zero.mpr h3
  have hm3' : x + 3 ≠ 0 := fun h => hm3 (by linarith)
  exact ⟨by ring, by ring, by field_simp, by ring⟩

/-- Predpostavki `naloga1_krajsanje` se dajo izpolniti (x = 1). -/
example := naloga1_krajsanje 1 (by norm_num) (by norm_num)

/-- Naloga 1: za x ≠ ±3 je (x² − 5x + 6)/(18 − 2x²) = (x − 2)(x − 3)/(−2(x − 3)(x + 3)) = −(x − 2)/(2(x + 3))
= (2 − x)/(2(x + 3)).
trditev: MAT-SS-1/ulomljeni-izrazi#naloga1
besedilo: »Odgovor: $\dfrac{x^2 - 5x + 6}{18 - 2x^2} = \dfrac{2 - x}{2(x + 3)}$ za $x \neq 3$ in $x \neq -3$.« -/
theorem naloga1 (x : ℝ) (h3 : x ≠ 3) (hm3 : x ≠ -3) :
    (x ^ 2 - 5 * x + 6) / (18 - 2 * x ^ 2) = (2 - x) / (2 * (x + 3)) := by
  have h3' : x - 3 ≠ 0 := sub_ne_zero.mpr h3
  have hm3' : x + 3 ≠ 0 := by intro h; apply hm3; linarith
  calc (x ^ 2 - 5 * x + 6) / (18 - 2 * x ^ 2) = (x - 2) * (x - 3) / (-2 * (x - 3) * (x + 3)) := by ring
    _ = -((x - 2) / (2 * (x + 3))) := by field_simp
    _ = (2 - x) / (2 * (x + 3)) := by ring

/-- Predpostavki `naloga1` se dajo izpolniti (x = 0). -/
example : ((0 : ℝ) ^ 2 - 5 * 0 + 6) / (18 - 2 * 0 ^ 2) = (2 - 0) / (2 * (0 + 3)) :=
  naloga1 0 (by norm_num) (by norm_num)

/-- Naloga 1, preizkus pri x = 0: 6/18 = 1/3 in 2/6 = 1/3.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga1-preizkus
besedilo: »Preizkus pri $x = 0$: $\dfrac{6}{18} = \dfrac{1}{3}$ in $\dfrac{2}{6} = \dfrac{1}{3}$.« -/
theorem naloga1_preizkus : (6 / 18 : ℝ) = 1 / 3 ∧ (2 / 6 : ℝ) = 1 / 3 := by norm_num

/-- Naloga 2 a), korak 1: x² − 1 = (x − 1)(x + 1); imenovalci x − 1, x + 1 in x² − 1 so vsi različni od 0 natanko pri
x ≠ 1 in x ≠ −1.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga2a-imenovalci
besedilo: »Imenovalci $x - 1$, $x + 1$ in $x^2 - 1 = (x - 1)(x + 1)$ ne smejo biti enaki $0$, zato je $x \neq 1$ in $x \neq -1$.« -/
theorem naloga2a_imenovalci (x : ℝ) : x ^ 2 - 1 = (x - 1) * (x + 1) ∧
    (x - 1 ≠ 0 ∧ x + 1 ≠ 0 ∧ x ^ 2 - 1 ≠ 0 ↔ x ≠ 1 ∧ x ≠ -1) := by
  refine ⟨by ring, ?_⟩
  rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring, mul_ne_zero_iff, sub_ne_zero, Ne, Ne, ← eq_neg_iff_add_eq_zero]
  tauto

/-- Naloga 2 a): vsi imenovalci (x − 1, x + 1, x² − 1) in delitelj 2x/(x² − 1) so različni od 0 natanko tedaj, ko
x ≠ 1, x ≠ −1 in x ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga2a
besedilo: »Izraz ni definiran pri $x = 1$, $x = -1$ in $x = 0$.« -/
theorem naloga2a (x : ℝ) : (x - 1 ≠ 0 ∧ x + 1 ≠ 0 ∧ x ^ 2 - 1 ≠ 0 ∧ 2 * x / (x ^ 2 - 1) ≠ 0) ↔
    x ≠ 1 ∧ x ≠ -1 ∧ x ≠ 0 := by
  have e : x ^ 2 - 1 = 1 * ((x - 1) * (x - -1)) := by ring
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨sub_ne_zero.mp h1, fun h => h2 (by rw [h]; norm_num), fun h => h4 (by rw [h]; norm_num)⟩
  · rintro ⟨h1, h2, h0⟩
    have h3 : x ^ 2 - 1 ≠ 0 := by rw [e, dva_faktorja _ _ _ _ one_ne_zero]; exact ⟨h1, h2⟩
    refine ⟨sub_ne_zero.mpr h1, fun h => h2 (by linarith), h3, div_ne_zero (by simpa using h0) h3⟩

/-- Naloga 2 b): (x² + 2x + 1) − (x² − 2x + 1) = 4x in za x ≠ ±1 je
(x + 1)/(x − 1) − (x − 1)/(x + 1) = ((x + 1)² − (x − 1)²)/((x − 1)(x + 1)) = 4x/((x − 1)(x + 1)).
trditev: MAT-SS-1/ulomljeni-izrazi#naloga2b
besedilo: »Števec: $(x^2 + 2x + 1) - (x^2 - 2x + 1) = 4x$. Razlika v oklepaju je $\dfrac{4x}{(x - 1)(x + 1)}$.« -/
theorem naloga2b (x : ℝ) (h1 : x ≠ 1) (hm1 : x ≠ -1) :
    (x ^ 2 + 2 * x + 1) - (x ^ 2 - 2 * x + 1) = 4 * x ∧
    (x + 1) / (x - 1) - (x - 1) / (x + 1) = 4 * x / ((x - 1) * (x + 1)) := by
  have h1' : x - 1 ≠ 0 := sub_ne_zero.mpr h1
  have hm1' : x + 1 ≠ 0 := by intro h; apply hm1; linarith
  refine ⟨by ring, ?_⟩
  calc (x + 1) / (x - 1) - (x - 1) / (x + 1) = ((x + 1) ^ 2 - (x - 1) ^ 2) / ((x - 1) * (x + 1)) := by
        rw [div_sub_div _ _ h1' hm1']; ring
    _ = 4 * x / ((x - 1) * (x + 1)) := by ring

/-- Predpostavki `naloga2b` se dajo izpolniti (x = 2). -/
example : ((2 : ℝ) + 1) / (2 - 1) - (2 - 1) / (2 + 1) = 4 * 2 / ((2 - 1) * (2 + 1)) :=
  (naloga2b 2 (by norm_num) (by norm_num)).2

/-- Naloga 2 c): za x ≠ 1, −1, 0 je izraz 4x/((x − 1)(x + 1)) · (x − 1)(x + 1)/(2x) = 2, neodvisno od x.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga2c
besedilo: »izraz je za vse dopustne $x$ enak $2$, njegova vrednost ni odvisna od $x$.« -/
theorem naloga2c (x : ℝ) (h1 : x ≠ 1) (hm1 : x ≠ -1) (h0 : x ≠ 0) :
    ((x + 1) / (x - 1) - (x - 1) / (x + 1)) / (2 * x / (x ^ 2 - 1)) = 2 := by
  have h1' : x - 1 ≠ 0 := sub_ne_zero.mpr h1
  have hm1' : x + 1 ≠ 0 := by intro h; apply hm1; linarith
  calc ((x + 1) / (x - 1) - (x - 1) / (x + 1)) / (2 * x / (x ^ 2 - 1))
      = 4 * x / ((x - 1) * (x + 1)) * ((x - 1) * (x + 1) / (2 * x)) := by
        rw [(naloga2b x h1 hm1).2, show x ^ 2 - 1 = (x - 1) * (x + 1) by ring, div_div_eq_mul_div,
          mul_div_assoc]
    _ = 2 := by field_simp; ring

/-- Predpostavke `naloga2c` se dajo izpolniti (x = 2). -/
example : (((2 : ℝ) + 1) / (2 - 1) - (2 - 1) / (2 + 1)) / (2 * 2 / (2 ^ 2 - 1)) = 2 :=
  naloga2c 2 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2 c), preizkus pri x = 2: (3 − 1/3) : 4/3 = 8/3 · 3/4 = 2.
trditev: MAT-SS-1/ulomljeni-izrazi#naloga2c-preizkus
besedilo: »Preizkus pri $x = 2$: $\left(3 - \dfrac{1}{3}\right) : \dfrac{4}{3} = \dfrac{8}{3} \cdot \dfrac{3}{4} = 2$.« -/
theorem naloga2c_preizkus : ((3 - 1 / 3) / (4 / 3) : ℝ) = 8 / 3 * (3 / 4) ∧ (8 / 3 * (3 / 4) : ℝ) = 2 := by
  norm_num

/-! ## Ustno vprašanje 3 in »Drugače« -/

/-- Ustno vprašanje 3: razširjanje s K ≠ 0 je množenje s K/K = 1 in ne spremeni vrednosti (B ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#ustno3-splosno
besedilo: »Števec in imenovalec pomnožimo z istim neničelnim izrazom, kar je množenje ulomka z $1$, zato se njegova vrednost ne spremeni« -/
theorem ustno3_splosno (A B K : ℝ) (hB : B ≠ 0) (hK : K ≠ 0) : K / K = 1 ∧ A * K / (B * K) = A / B * 1 ∧
    A * K / (B * K) = A / B := by
  have h := krajsanje A B K hB hK
  exact ⟨h.1, by rw [h.2.2, mul_one], h.2.2⟩

/-- Predpostavki `ustno3_splosno` se dajo izpolniti (3/4 razširimo s 5). -/
example := ustno3_splosno 3 4 5 (by norm_num) (by norm_num)

/-- Analogija (mreža): 1/3 = 4/12, 1/4 = 3/12, 1/3 + 1/4 = 7/12.
trditev: MAT-SS-1/ulomljeni-izrazi#mreza
besedilo: »Mreža dvanajstin ustreza obema: triolska osminka zasede $4$ kvadratke, šestnajstinka $3$. Skupaj je to $7$ kvadratkov od $12$, torej $\dfrac{1}{3} + \dfrac{1}{4} = \dfrac{7}{12}$ udarca.« -/
theorem mreza : (1 / 3 : ℝ) = 4 / 12 ∧ (1 / 4 : ℝ) = 3 / 12 ∧ (1 / 3 + 1 / 4 : ℝ) = 7 / 12 := by norm_num

/-- Bolj natančno: x²/x = x za x ≠ 0.
trditev: MAT-SS-1/ulomljeni-izrazi#x2-x
besedilo: »Pravimo, da sta enaka na skupnem definicijskem območju, to je za vse $x \neq 0$.« -/
theorem x2_x (x : ℝ) (hx : x ≠ 0) : x ^ 2 / x = x := by field_simp

/-- Predpostavka `x2_x` se da izpolniti (x = 2). -/
example : (2 : ℝ) ^ 2 / 2 = 2 := x2_x 2 two_ne_zero

/-- Bolj natančno: za x ≠ ±3 je (x² − x − 6)/(x² − 9) = (x + 2)(x − 3)/((x − 3)(x + 3)) = (x + 2)/(x + 3).
trditev: MAT-SS-1/ulomljeni-izrazi#bolj-natancno
besedilo: »$\dfrac{x^2-x-6}{x^2-9} = \dfrac{(x+2)(x-3)}{(x-3)(x+3)} = \dfrac{x+2}{x+3}$ za $x \neq 3$ in $x \neq -3$« -/
theorem bolj_natancno (x : ℝ) (h3 : x ≠ 3) (_hm3 : x ≠ -3) :
    (x ^ 2 - x - 6) / (x ^ 2 - 9) = (x + 2) / (x + 3) := by
  have h3' : x - 3 ≠ 0 := sub_ne_zero.mpr h3
  calc (x ^ 2 - x - 6) / (x ^ 2 - 9) = ((x + 2) * (x - 3)) / ((x + 3) * (x - 3)) := by ring
    _ = (x + 2) / (x + 3) := mul_div_mul_right _ _ h3'

/-- Predpostavki `bolj_natancno` se dajo izpolniti (x = 0). -/
example : ((0 : ℝ) ^ 2 - 0 - 6) / (0 ^ 2 - 9) = (0 + 2) / (0 + 3) := bolj_natancno 0 (by norm_num) (by norm_num)

/-- Bolj natančno, tabela, x = 0: prvotni ulomek −6/−9 = 2/3, okrajšani 2/3.
trditev: MAT-SS-1/ulomljeni-izrazi#tabela-nic
besedilo: »| $0$ | $\dfrac{-6}{-9} = \dfrac{2}{3}$ | $\dfrac{2}{3}$ |« -/
theorem tabela_nic : ((0 : ℝ) ^ 2 - 0 - 6) / (0 ^ 2 - 9) = -6 / -9 ∧ (-6 / -9 : ℝ) = 2 / 3 ∧
    ((0 : ℝ) + 2) / (0 + 3) = 2 / 3 := by norm_num

/-- Bolj natančno, tabela, x = 2: prvotni ulomek −4/−5 = 4/5, okrajšani 4/5.
trditev: MAT-SS-1/ulomljeni-izrazi#tabela-dva
besedilo: »| $2$ | $\dfrac{-4}{-5} = \dfrac{4}{5}$ | $\dfrac{4}{5}$ |« -/
theorem tabela_dva : ((2 : ℝ) ^ 2 - 2 - 6) / (2 ^ 2 - 9) = -4 / -5 ∧ (-4 / -5 : ℝ) = 4 / 5 ∧
    ((2 : ℝ) + 2) / (2 + 3) = 4 / 5 := by norm_num

/-- Bolj natančno, tabela, x = 3: števec in imenovalec prvotnega ulomka sta 0, zato ni definiran; okrajšani je 5/6.
trditev: MAT-SS-1/ulomljeni-izrazi#tabela-tri
besedilo: »| $3$ | $\dfrac{0}{0}$, ni definiran | $\dfrac{5}{6}$ |« -/
theorem tabela_tri : (3 : ℝ) ^ 2 - 3 - 6 = 0 ∧ (3 : ℝ) ^ 2 - 9 = 0 ∧ ¬ Kol (3 ^ 2 - 3 - 6) (3 ^ 2 - 9) ∧
    ((3 : ℝ) + 2) / (3 + 3) = 5 / 6 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  rw [(kol_iff _ _).1]; norm_num

/-- Bolj natančno: kjer je prvotni izraz definiran, je definiran tudi okrajšani in vrednosti se ujemata; okrajšani
izraz je definiran, prvotni pa ne, natanko pri x = 3; nobeden ni definiran natanko pri x = −3.
trditev: MAT-SS-1/ulomljeni-izrazi#ujemanje
besedilo: »Vrednosti se ujemajo povsod, kjer sta oba izraza definirana. Pri $x = 3$ prvotni izraz ni definiran, okrajšani pa je; pri $x = -3$ ni definiran nobeden.« -/
theorem ujemanje (x : ℝ) : (Kol (x ^ 2 - x - 6) (x ^ 2 - 9) →
      Kol (x + 2) (x + 3) ∧ (x ^ 2 - x - 6) / (x ^ 2 - 9) = (x + 2) / (x + 3)) ∧
    (Kol (x + 2) (x + 3) ∧ ¬ Kol (x ^ 2 - x - 6) (x ^ 2 - 9) ↔ x = 3) ∧
    (¬ Kol (x + 2) (x + 3) ∧ ¬ Kol (x ^ 2 - x - 6) (x ^ 2 - 9) ↔ x = -3) := by
  have e : x ^ 2 - 9 ≠ 0 ↔ x ≠ 3 ∧ x ≠ -3 := by
    rw [show x ^ 2 - 9 = 1 * ((x - 3) * (x - -3)) by ring, dva_faktorja _ _ _ _ one_ne_zero]
  have e3 : x + 3 ≠ 0 ↔ x ≠ -3 := by rw [Ne, ← eq_neg_iff_add_eq_zero]
  rw [(kol_iff _ _).1, (kol_iff _ _).1, e, e3]
  refine ⟨fun h => ⟨h.2, bolj_natancno x h.1 h.2⟩, ⟨fun h => by by_contra hx; exact h.2 ⟨hx, h.1⟩, ?_⟩,
    fun h => not_not.mp h.1, fun h => ⟨not_not.mpr h, fun h' => h'.2 h⟩⟩
  rintro rfl
  exact ⟨by norm_num, fun h => h.1 rfl⟩

/-- Predpostavka `ujemanje` se da izpolniti (x = 0). -/
example := (ujemanje 0).1 ((kol_iff _ _).1.mpr (by norm_num))

/-- Bolj natančno: ker je C/C = 1, je AC/(BC) = A/B · C/C = A/B · 1 = A/B (B, C ≠ 0).
trditev: MAT-SS-1/ulomljeni-izrazi#zakaj-krajsanje
besedilo: »Ker je $\dfrac{C}{C} = 1$ za $C \neq 0$, velja $\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B} \cdot \dfrac{C}{C} = \dfrac{A}{B} \cdot 1 = \dfrac{A}{B}$.« -/
theorem zakaj_krajsanje (A B C : ℝ) (hB : B ≠ 0) (hC : C ≠ 0) : C / C = 1 ∧
    A * C / (B * C) = A / B * (C / C) ∧ A / B * (C / C) = A / B * 1 ∧ A / B * 1 = A / B := by
  have h := krajsanje A B C hB hC
  exact ⟨h.1, h.2.1, by rw [h.1], mul_one _⟩

/-- Predpostavki `zakaj_krajsanje` se dajo izpolniti (10/15 = 2/3). -/
example := zakaj_krajsanje 2 3 5 (by norm_num) (by norm_num)

/-- Bolj natančno, tabela: pri x = 0: −6/−9 = 2/3 = 2/3; pri x = 2: −4/−5 = 4/5; pri x = 3 sta števec in
imenovalec prvotnega ulomka 0, okrajšani pa da 5/6.
trditev: MAT-SS-1/ulomljeni-izrazi#bolj-natancno-tabela
besedilo: »| $0$ | $\dfrac{-6}{-9} = \dfrac{2}{3}$ | $\dfrac{2}{3}$ | | $2$ | $\dfrac{-4}{-5} = \dfrac{4}{5}$ | $\dfrac{4}{5}$ | | $3$ | $\dfrac{0}{0}$, ni definiran | $\dfrac{5}{6}$ |« -/
theorem bolj_natancno_tabela : ((-6) / (-9) : ℝ) = 2 / 3 ∧ ((0 + 2) / (0 + 3) : ℝ) = 2 / 3 ∧
    ((-4) / (-5) : ℝ) = 4 / 5 ∧ ((2 + 2) / (2 + 3) : ℝ) = 4 / 5 ∧ (3 : ℝ) ^ 2 - 3 - 6 = 0 ∧
    (3 : ℝ) ^ 2 - 9 = 0 ∧ ((3 + 2) / (3 + 3) : ℝ) = 5 / 6 ∧ (0 : ℝ) ^ 2 - 0 - 6 = -6 ∧
    (0 : ℝ) ^ 2 - 9 = -9 ∧ (2 : ℝ) ^ 2 - 2 - 6 = -4 ∧ (2 : ℝ) ^ 2 - 9 = -5 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 1: pri 60/t je imenovalec t enak 0 le pri t = 0, zato izločimo samo t = 0; za vsak t ≠ 0 je
60/t res število s (60/t)·t = 60; napačni odgovor: rezultat 0 da 0/t, ne 60/t (60/t ≠ 0 za t ≠ 0); pri 0 < t < 60
je 60/t > 1 (udarec traja dlje kot 1 s), izraz pa je še vedno definiran.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri1
besedilo: »Pri $\dfrac{60}{t}$ izločimo samo $t = 0$.« -/
theorem preveri1 : (∀ t : ℝ, Kol 60 t ↔ t ≠ 0) ∧ (∀ t : ℝ, t ≠ 0 → 60 / t * t = 60) ∧
    (∀ t : ℝ, t ≠ 0 → (0 : ℝ) / t = 0 ∧ 60 / t ≠ 0) ∧ (∀ t : ℝ, 0 < t → t < 60 → 1 < 60 / t) := by
  refine ⟨fun t => (kol_iff 60 t).1, fun t ht => div_mul_cancel₀ 60 ht, fun t ht => ⟨zero_div t, div_ne_zero (by norm_num) ht⟩,
    fun t h0 h60 => ?_⟩
  rw [lt_div_iff₀ h0]; linarith

/-- Predpostavke `preveri1` se dajo izpolniti (t = 40). -/
example : (60 : ℝ) / 40 * 40 = 60 ∧ 1 < (60 : ℝ) / 40 :=
  ⟨preveri1.2.1 40 (by norm_num), preveri1.2.2.2 40 (by norm_num) (by norm_num)⟩

/-- Preveri se 1, napačni odgovor: 60/t je definiran za vsak t ≠ 0; pri tempu 0 < t < 60 udarec traja dlje kot 1 s.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri1-pocasi
besedilo: »Izraz je definiran za vsak $t \neq 0$. Pri $t < 60$ udarec le traja dlje kot $1\,\text{s}$.« -/
theorem preveri1_pocasi (t : ℝ) : (t ≠ 0 → Kol 60 t) ∧ (0 < t → t < 60 → 1 < cas 1 t) := by
  refine ⟨(kol_iff 60 t).1.mpr, fun h h60 => ?_⟩
  rw [cas, one_mul]; exact preveri1.2.2.2 t h h60

/-- Predpostavke `preveri1_pocasi` se dajo izpolniti (t = 40). -/
example := And.intro ((preveri1_pocasi 40).1 (by norm_num)) ((preveri1_pocasi 40).2 (by norm_num) (by norm_num))

/-- Preveri se 2, napačna pot: okrajšani (x − 3)/x je definiran natanko pri x ≠ 0, prvotni ulomek pa natanko pri x ≠ 0 in
x ≠ −3; pogoj, ki se izgubi, je zato natanko x ≠ −3.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri2-izgubljen
besedilo: »Tako izgubiš pogoj $x \neq -3$« -/
theorem preveri2_izgubljen (x : ℝ) : (Kol (x - 3) x ↔ x ≠ 0) ∧ (Kol (x ^ 2 - 9) (x ^ 2 + 3 * x) ↔ x ≠ 0 ∧ x ≠ -3) ∧
    (Kol (x - 3) x ∧ ¬ Kol (x ^ 2 - 9) (x ^ 2 + 3 * x) ↔ x = -3) := by
  rw [(kol_iff _ _).1, (kol_iff _ _).1, razlaga3_pogoji]
  refine ⟨Iff.rfl, Iff.rfl, ⟨fun h => by by_contra hx; exact h.2 ⟨h.1, hx⟩, ?_⟩⟩
  rintro rfl
  exact ⟨by norm_num, fun h => h.2 rfl⟩

/-- Preveri se 2: (x − 3)(x + 3)/(x(x + 3)) = (x − 3)/x za x ≠ 0 in x ≠ −3.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri2-odgovor
besedilo: »$\dfrac{(x-3)(x+3)}{x(x+3)} = \dfrac{x-3}{x}$ za $x \neq 0$ in $x \neq -3$« -/
theorem preveri2_odgovor (x : ℝ) (h0 : x ≠ 0) (h3 : x ≠ -3) :
    (x - 3) * (x + 3) / (x * (x + 3)) = (x - 3) / x :=
  krajsanje_obrazec _ _ _ h0 fun h => h3 (by linarith)

/-- Predpostavki `preveri2_odgovor` se dajo izpolniti (x = 100). -/
example := preveri2_odgovor 100 (by norm_num) (by norm_num)

/-- Preveri se 3, napačni odgovor 1: 5 − x = −(x − 5); pri x = 7 je x − 5 = 2 in 5 − x = −2; vrednost ulomka ni 1 za noben
x ≠ 5.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri3-enaka
besedilo: »Sta nasprotna: pri $x = 7$ je $x - 5 = 2$, a $5 - x = -2$.« -/
theorem preveri3_enaka (x : ℝ) (hx : x ≠ 5) : 5 - x = -(x - 5) ∧ (7 - 5 : ℝ) = 2 ∧ (5 - 7 : ℝ) = -2 ∧
    (x - 5) / (5 - x) ≠ 1 := by
  refine ⟨by ring, by norm_num, by norm_num, ?_⟩
  rw [napaka_nasprotna.2.1 x hx]; norm_num

/-- Predpostavka `preveri3_enaka` se da izpolniti (x = 7). -/
example := preveri3_enaka 7 (by norm_num)

/-- Preveri se 3, napačni odgovor 0: C/C = 1 ≠ 0 za C ≠ 0; vrednost ulomka (x − 5)/(5 − x) ni 0 za noben x ≠ 5.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri3-nic
besedilo: »$\dfrac{C}{C} = 1$, ne $0$« -/
theorem preveri3_nic (C x : ℝ) (hC : C ≠ 0) (hx : x ≠ 5) : C / C = 1 ∧ C / C ≠ 0 ∧ (x - 5) / (5 - x) ≠ 0 := by
  rw [napaka_nasprotna.2.1 x hx, div_self hC]; norm_num

/-- Predpostavki `preveri3_nic` se dajo izpolniti (C = 2, x = 7). -/
example := preveri3_nic 2 7 (by norm_num) (by norm_num)

/-- Preveri se 3: 5 − x = −(x − 5), zato je (x − 5)/(5 − x) = (x − 5)/(−(x − 5)) = −1 za x ≠ 5.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri3-odgovor
besedilo: »Ker je $5 - x = -(x-5)$, je $\dfrac{x-5}{5-x} = \dfrac{x-5}{-(x-5)} = -1$ za $x \neq 5$.« -/
theorem preveri3_odgovor (x : ℝ) (hx : x ≠ 5) : 5 - x = -(x - 5) ∧ (x - 5) / (5 - x) = (x - 5) / -(x - 5) ∧
    (x - 5) / -(x - 5) = -1 := by
  have e : 5 - x = -(x - 5) := by ring
  exact ⟨e, by rw [e], by rw [← e]; exact napaka_nasprotna.2.1 x hx⟩

/-- Predpostavka `preveri3_odgovor` se da izpolniti (x = 7). -/
example := preveri3_odgovor 7 (by norm_num)

/-- Preveri se 4, napačna pot: −2(x − 1) = −2x + 2 in nikoli −2x − 2; števec bi bil x + 1 namesto x + 5.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri4-oklepaj
besedilo: »$-2(x-1)$ je $-2x + 2$, ne $-2x - 2$.« -/
theorem preveri4_oklepaj (x : ℝ) : -2 * (x - 1) = -2 * x + 2 ∧ -2 * (x - 1) ≠ -2 * x - 2 ∧
    3 * x + 3 - 2 * x - 2 = x + 1 := by
  refine ⟨by ring, fun h => ?_, by ring⟩
  linarith

/-- Preveri se 4, napačna pot: zmnožek imenovalcev je (x − 1)(x + 1) = x² − 1, vsota 2x; ulomek (x + 5)/(2x) ni enak
izrazu (pri x = 2 je 7/4 namesto 7/3).
trditev: MAT-SS-1/ulomljeni-izrazi#preveri4-vsota
besedilo: »zmnožek $(x-1)(x+1) = x^2 - 1$, ne vsota $2x$.« -/
theorem preveri4_vsota (x : ℝ) : (x - 1) * (x + 1) = x ^ 2 - 1 ∧ (x - 1) + (x + 1) = 2 * x ∧
    (3 / (2 - 1) - 2 / (2 + 1) : ℝ) = 7 / 3 ∧ (3 / (2 - 1) - 2 / (2 + 1) : ℝ) ≠ (2 + 5) / (2 * 2) := by
  refine ⟨by ring, by ring, by norm_num, by norm_num⟩

/-- Preveri se 4: za x ≠ ±1 je 3/(x − 1) − 2/(x + 1) = (3(x + 1) − 2(x − 1))/((x − 1)(x + 1)) = (x + 5)/(x² − 1);
3(x + 1) − 2(x − 1) = 3x + 3 − 2x + 2 = x + 5; napačna odgovora pri x = 2 data 1 in 7/4 namesto 7/3.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri4
besedilo: »Skupni imenovalec je $(x-1)(x+1) = x^2 - 1$. Števec je $3(x+1) - 2(x-1) = 3x + 3 - 2x + 2 = x + 5$.« -/
theorem preveri4 (x : ℝ) (h1 : x ≠ 1) (hm1 : x ≠ -1) :
    3 * (x + 1) - 2 * (x - 1) = 3 * x + 3 - 2 * x + 2 ∧ 3 * x + 3 - 2 * x + 2 = x + 5 ∧
    3 / (x - 1) - 2 / (x + 1) = (x + 5) / (x ^ 2 - 1) ∧
    ((2 + 5) / (2 ^ 2 - 1) : ℝ) = 7 / 3 ∧ ((2 + 1) / (2 ^ 2 - 1) : ℝ) = 1 ∧ ((2 + 5) / (2 * 2) : ℝ) = 7 / 4 := by
  have h1' : x - 1 ≠ 0 := sub_ne_zero.mpr h1
  have hm1' : x + 1 ≠ 0 := by intro h; apply hm1; linarith
  refine ⟨by ring, by ring, ?_, by norm_num, by norm_num, by norm_num⟩
  calc 3 / (x - 1) - 2 / (x + 1) = (3 * (x + 1) - 2 * (x - 1)) / ((x - 1) * (x + 1)) := by
        rw [div_sub_div _ _ h1' hm1']; ring
    _ = (x + 5) / (x ^ 2 - 1) := by ring

/-- Predpostavki `preveri4` se dajo izpolniti (x = 2). -/
example : (3 : ℝ) / (2 - 1) - 2 / (2 + 1) = (2 + 5) / (2 ^ 2 - 1) :=
  (preveri4 2 (by norm_num) (by norm_num)).2.2.1

/-- Preveri se 5: za x ≠ 2, 0, −1 je (x + 1)/(x − 2) · (x² − 4)/(x² + x) = (x + 1)/(x − 2) · (x − 2)(x + 2)/(x(x + 1))
= (x + 2)/x; napačni odgovori pri x = 1 dajo −1, 3/2, 6 namesto 3.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri5
besedilo: »Razstavimo: $\dfrac{x+1}{x-2} \cdot \dfrac{(x-2)(x+2)}{x(x+1)}$. Okrajšamo $x+1$ in $x-2$, ostane $\dfrac{x+2}{x}$.« -/
theorem preveri5 (x : ℝ) (h2 : x ≠ 2) (h0 : x ≠ 0) (hm1 : x ≠ -1) :
    (x + 1) / (x - 2) * ((x ^ 2 - 4) / (x ^ 2 + x)) = (x + 2) / x ∧
    ((1 + 2) / 1 : ℝ) = 3 ∧ ((1 - 2) / 1 : ℝ) = -1 ∧ ((1 + 2) / (1 + 1) : ℝ) = 3 / 2 ∧
    ((1 + 1) * (1 + 2) / 1 : ℝ) = 6 := by
  have h2' : x - 2 ≠ 0 := sub_ne_zero.mpr h2
  have hm1' : x + 1 ≠ 0 := by intro h; apply hm1; linarith
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  calc (x + 1) / (x - 2) * ((x ^ 2 - 4) / (x ^ 2 + x))
      = (x + 1) / (x - 2) * ((x - 2) * (x + 2) / (x * (x + 1))) := by ring
    _ = (x + 2) / x := by field_simp

/-- Predpostavke `preveri5` se dajo izpolniti (x = 1). -/
example : ((1 : ℝ) + 1) / (1 - 2) * ((1 ^ 2 - 4) / (1 ^ 2 + 1)) = (1 + 2) / 1 :=
  (preveri5 1 (by norm_num) (by norm_num) (by norm_num)).1

/-- Preveri se 5, napačna pot (x + 2)/(x + 1): x² + x = x(x + 1), zato je (x + 1)/(x² + x) = 1/x; napačni
odgovor je od (x + 2)/x različen za vsak x ≠ 0, −1, −2.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri5-x
besedilo: »Okrajša se $x+1$, saj je $x^2 + x = x(x+1)$.« -/
theorem preveri5_x (x : ℝ) (h0 : x ≠ 0) (h1 : x ≠ -1) : x ^ 2 + x = x * (x + 1) ∧ (x + 1) / (x ^ 2 + x) = 1 / x ∧
    (x ≠ -2 → (x + 2) / (x + 1) ≠ (x + 2) / x) := by
  have h1' : x + 1 ≠ 0 := fun h => h1 (by linarith)
  have e : x ^ 2 + x = x * (x + 1) := by ring
  refine ⟨e, by rw [e]; field_simp, fun h2 h => ?_⟩
  rw [div_eq_div_iff h1' h0] at h
  exact h2 (by linarith)

/-- Predpostavke `preveri5_x` se dajo izpolniti (x = 1). -/
example := (preveri5_x 1 (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Preveri se 5, napačna pot (x + 1)(x + 2)/x: x² + x = x(x + 1), faktor x + 1 se okrajša s števcem x + 1:
(x + 1)/(x(x + 1)) = 1/x; napačni odgovor je pri x = 1 enak 6 namesto 3.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri5-faktor
besedilo: »Imenovalec $x^2 + x = x(x+1)$ vsebuje faktor $x+1$, ki se okrajša s števcem.« -/
theorem preveri5_faktor (x : ℝ) (h0 : x ≠ 0) (h1 : x ≠ -1) : x ^ 2 + x = x * (x + 1) ∧
    (x + 1) / (x * (x + 1)) = 1 / x ∧ ((1 + 1) * (1 + 2) / 1 : ℝ) = 6 ∧ ((1 + 2) / 1 : ℝ) = 3 := by
  have h := preveri5_x x h0 h1
  exact ⟨h.1, by rw [← h.1]; exact h.2.1, by norm_num, by norm_num⟩

/-- Predpostavki `preveri5_faktor` se dajo izpolniti (x = 1). -/
example := preveri5_faktor 1 (by norm_num) (by norm_num)

/-- Preveri se 6: pri x = 100 je (x − 3)/x = 97/100 = 0,97 in (10000 − 9)/(10000 + 300) = 9991/10300 = 0,97;
napačna 103/100 in −9/300 nista 0,97.
trditev: MAT-SS-1/ulomljeni-izrazi#preveri6
besedilo: »pri $x = 100$ je to $\dfrac{97}{100} = 0{,}97$. Preizkus brez krajšanja: $\dfrac{10\,000 - 9}{10\,000 + 300} = \dfrac{9\,991}{10\,300} = 0{,}97$.« -/
theorem preveri6 : ((100 : ℝ) - 3) / 100 = 97 / 100 ∧ ((100 : ℝ) ^ 2 - 9) / (100 ^ 2 + 3 * 100) = 97 / 100 ∧
    ((10000 - 9) / (10000 + 300) : ℝ) = 9991 / 10300 ∧ (9991 / 10300 : ℝ) = 97 / 100 ∧
    ((100 : ℝ) + 3) / 100 ≠ 97 / 100 ∧ (-9 : ℝ) / (3 * 100) ≠ 97 / 100 := by norm_num

/-! ## RACUN -/

/-- Blok RACUN: vrstice vrednost in razcepi brez ulomkov; vrstice z ulomki so dokazane s pogoji v `primer1`,
`primer2`, `primer3`, `primer4`, `preveri4`, `preveri5`, `naloga1`, `naloga2b`, `naloga2c`, `razlicna_imenovalca`.
pomozno – zbirka vrednosti iz skritega bloka RACUN -/
theorem racun :
    ((4800*(100+10)/(100*(100+20)) : ℝ) = 44) ∧ (((100:ℝ)-3)/100 = 0.97) ∧
    (∀ x : ℝ, x^2-5*x+6 = (x-2)*(x-3)) ∧ (∀ x : ℝ, 18-2*x^2 = 2*(3-x)*(3+x)) ∧
    (((0:ℝ)^2-5*0+6)/(18-2*0^2) = 1/3) ∧ (∀ x : ℝ, (x+1)^2-(x-1)^2 = 4*x) ∧
    (((3:ℝ)-1/3)/(4/3) = 2) := by
  refine ⟨by norm_num, by norm_num, fun x => by ring, fun x => by ring, by norm_num, fun x => by ring,
    by norm_num⟩

end Evklid.Lekcije.MAT_SS_1.UlomljeniIzrazi
