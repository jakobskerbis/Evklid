/-
vir: content/lessons/MAT-OS-6/veckratniki-in-delitelji.md
sha256: 798a6018547b6c52da0d2b3729f1f74866febd7ae17c125560ba8893cb43eaf2
Model: števila so naravna (ℕ), naravno število v lekciji je pozitivno (≥ 1). `V b` so večkratniki b·n z n ≥ 1,
`D a` so pozitivna števila, s katerimi se a deli brez ostanka (a % b = 0); povezava obeh je izrek `veckratnik_delitelj`.
Seznam s »…« je dokazan kot natančen del množice do zadnjega naštetega števila in kot splošni člen b·(k + 1).
Deljenje `:` z ostankom sta količnik `/` in ostanek `%` v ℕ. Potenca je produkt seznama n enakih faktorjev. Enote
(doba, Hz, cm, €) so izpuščene.
Ni v Leanu: risbe in simulacija; zgodbe (ritem, kitara, zbor) kot besedilo; imena (osnova, eksponent, kvadrat, kub,
herc) in branje potenc; dogovor o vrstnem redu operacij (Lean ga ima v zapisu, dokazane so vrednosti); da se ton
za oktavo višje zaniha dvakrat hitreje (fizikalni podatek); navodila »zapiši še količnik«. Korakov kviza za
razvrščanje in tabele simbolov ni mogoče citirati; delitelji števila 30 so dokazani kot pomožna trditev.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.VeckratnikiInDelitelji

/-- Množica večkratnikov števila b: b·1, b·2, b·3, … -/
def V (b : ℕ) : Set ℕ := {a | ∃ n, 0 < n ∧ a = b * n}

/-- Množica deliteljev števila a: pozitivna števila, s katerimi se a deli brez ostanka. -/
def D (a : ℕ) : Set ℕ := {b | 0 < b ∧ a % b = 0}

/-- Večkratnik števila b > 0 je pozitivno število z ostankom 0 pri deljenju z b.
pomozno -/
theorem v_iff {b : ℕ} (hb : 0 < b) (a : ℕ) : a ∈ V b ↔ 0 < a ∧ a % b = 0 := by
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact ⟨Nat.mul_pos hb hn, Nat.mul_mod_right b n⟩
  · rintro ⟨ha, h⟩
    obtain ⟨n, rfl⟩ := Nat.dvd_of_mod_eq_zero h
    exact ⟨n, Nat.pos_of_mul_pos_left ha, rfl⟩

/-- Za a > 0 je D a Mathlibova končna množica deliteljev.
pomozno -/
theorem d_eq {a : ℕ} (ha : 0 < a) : D a = (a.divisors : Set ℕ) := by
  ext b
  simp only [D, Set.mem_ofPred_eq, Finset.mem_coe, Nat.mem_divisors]
  constructor
  · rintro ⟨_, h⟩
    exact ⟨Nat.dvd_of_mod_eq_zero h, ha.ne'⟩
  · rintro ⟨h, _⟩
    exact ⟨Nat.pos_of_dvd_of_pos h ha, Nat.mod_eq_zero_of_dvd h⟩

/-! ## Razlaga 1: večkratniki -/

/-- Razlaga 1: večkratniki števila 4 do 24 so natanko 4, 8, 12, 16, 20, 24.
trditev: MAT-OS-6/veckratniki-in-delitelji#boben
besedilo: »Boben udari na dobah $4, 8, 12, 16, 20, 24$. To so števila iz poštevanke števila $4$: $4 \cdot 1$, $4 \cdot 2$, $4 \cdot 3$ in tako naprej.« -/
theorem boben : V 4 ∩ Set.Iic 24 = {4, 8, 12, 16, 20, 24} ∧ V 4 = Set.range (fun k => 4 * (k + 1)) := by
  constructor
  · ext m
    simp only [Set.mem_inter_iff, v_iff (b := 4) (by norm_num), Set.mem_Iic, Set.mem_insert_iff,
      Set.mem_singleton_iff]
    omega
  · ext m
    simp only [v_iff (b := 4) (by norm_num), Set.mem_range]
    constructor
    · rintro ⟨h0, h⟩
      exact ⟨m / 4 - 1, by omega⟩
    · rintro ⟨k, rfl⟩
      omega

/-- Razlaga 1 in Povzetek: večkratnikov števila b je neskončno mnogo, najmanjši je b sam (b > 0).
trditev: MAT-OS-6/veckratniki-in-delitelji#neskoncno-veckratnikov
besedilo: »Večkratnikov je zato **neskončno mnogo**. Najmanjši večkratnik števila $4$ je $4$ sam.« -/
theorem neskoncno_veckratnikov {b : ℕ} (hb : 0 < b) : (V b).Infinite ∧ IsLeast (V b) b := by
  constructor
  · have hinj : Function.Injective (fun k => b * (k + 1)) := by
      intro x y h
      have := Nat.eq_of_mul_eq_mul_left hb h
      omega
    refine (Set.infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨k, rfl⟩
    exact ⟨k + 1, k.succ_pos, rfl⟩
  · refine ⟨⟨1, one_pos, (mul_one b).symm⟩, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact Nat.le_mul_of_pos_right b hn

example := neskoncno_veckratnikov (b := 4) (by norm_num)

/-- Povzetek: večkratniki števila b so b·1, b·2, b·3, …; neskončno jih je, najmanjši je b (b > 0).
trditev: MAT-OS-6/veckratniki-in-delitelji#povzetek-veckratniki
besedilo: »Večkratniki števila $b$ so $b \cdot 1, b \cdot 2, b \cdot 3, \dots$ (množica $V_b$); neskončno jih je, najmanjši je $b$.« -/
theorem povzetek_veckratniki {b : ℕ} (hb : 0 < b) :
    V b = Set.range (fun k => b * (k + 1)) ∧ (V b).Infinite ∧ IsLeast (V b) b := by
  refine ⟨?_, neskoncno_veckratnikov hb⟩
  ext m
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact ⟨n - 1, by simp only [Nat.sub_add_cancel hn]⟩
  · rintro ⟨k, rfl⟩
    exact ⟨k + 1, k.succ_pos, rfl⟩

example := povzetek_veckratniki (b := 4) (by norm_num)

/-- Razlaga 1 (premisli): 30 : 4 = 7, ostanek 2; med večkratniki 4 sta 28 in 32, 29, 30 in 31 pa ne; pozitivno
število je večkratnik števila 4 natanko tedaj, ko je ostanek pri deljenju s 4 enak 0.
trditev: MAT-OS-6/veckratniki-in-delitelji#doba-30
besedilo: »$30 : 4 = 7$, ostanek $2$. Skoki pristanejo na $28$ in nato na $32$, dobo $30$ preskočijo. Število je večkratnik števila $4$ samo, če se deljenje s $4$ izide brez ostanka.« -/
theorem doba_30 : 30 / 4 = 7 ∧ 30 % 4 = 2 ∧ V 4 ∩ Set.Icc 28 32 = {28, 32} ∧ 30 ∉ V 4 ∧
    ∀ a, a ∈ V 4 ↔ 0 < a ∧ a % 4 = 0 := by
  refine ⟨by norm_num, by norm_num, ?_, ?_, v_iff (by norm_num)⟩
  · ext m
    simp only [Set.mem_inter_iff, v_iff (b := 4) (by norm_num), Set.mem_Icc, Set.mem_insert_iff,
      Set.mem_singleton_iff]
    omega
  · rw [v_iff (by norm_num)]
    norm_num

/-! ## Razlaga 2 in 3: pravokotniki in delitelji -/

/-- Razlaga 2: pravokotniki iz 24 kvadratkov (stolpcev, vrst) so natanko pari s produktom 24; takih parov je 8, med
njimi 4 · 6.
trditev: MAT-OS-6/veckratniki-in-delitelji#pravokotniki-24
besedilo: »Pravokotnik se izide, ker je $24 = 4 \cdot 6$. Iz $24$ kvadratkov lahko sestaviš še druge pravokotnike.« -/
theorem pravokotniki_24 : 24 = 4 * 6 ∧ {p : ℕ × ℕ | p.1 * p.2 = 24} =
    {(1, 24), (24, 1), (2, 12), (12, 2), (3, 8), (8, 3), (4, 6), (6, 4)} ∧
    (Nat.divisorsAntidiagonal 24).card = 8 := by
  have h : Nat.divisorsAntidiagonal 24 =
      {(1, 24), (24, 1), (2, 12), (12, 2), (3, 8), (8, 3), (4, 6), (6, 4)} := by decide
  refine ⟨by norm_num, ?_, by decide⟩
  ext p
  have hp : p ∈ Nat.divisorsAntidiagonal 24 ↔ p.1 * p.2 = 24 := by simp [Nat.mem_divisorsAntidiagonal]
  rw [Set.mem_ofPred_eq, ← hp, h]
  simp

/-- Tabela, 1. vrstica: takt z 1 dobo (24 taktov) ali s 24 dobami (1 takt).
trditev: MAT-OS-6/veckratniki-in-delitelji#tabela-1-24
besedilo: »| $1$ ali $24$ | $24$ ali $1$ | $24 = 1 \cdot 24$ |« -/
theorem tabela_1_24 : 24 = 1 * 24 ∧ 24 / 1 = 24 ∧ 24 / 24 = 1 ∧ 24 % 1 = 0 ∧ 24 % 24 = 0 := by norm_num

/-- Tabela, 2. vrstica: takt z 2 dobama (12 taktov) ali z 12 dobami (2 takta).
trditev: MAT-OS-6/veckratniki-in-delitelji#tabela-2-12
besedilo: »| $2$ ali $12$ | $12$ ali $2$ | $24 = 2 \cdot 12$ |« -/
theorem tabela_2_12 : 24 = 2 * 12 ∧ 24 / 2 = 12 ∧ 24 / 12 = 2 ∧ 24 % 2 = 0 ∧ 24 % 12 = 0 := by norm_num

/-- Tabela, 3. vrstica: takt s 3 dobami (8 taktov) ali z 8 dobami (3 takti).
trditev: MAT-OS-6/veckratniki-in-delitelji#tabela-3-8
besedilo: »| $3$ ali $8$ | $8$ ali $3$ | $24 = 3 \cdot 8$ |« -/
theorem tabela_3_8 : 24 = 3 * 8 ∧ 24 / 3 = 8 ∧ 24 / 8 = 3 ∧ 24 % 3 = 0 ∧ 24 % 8 = 0 := by norm_num

/-- Tabela, 4. vrstica: takt s 4 dobami (6 taktov) ali s 6 dobami (4 takti).
trditev: MAT-OS-6/veckratniki-in-delitelji#tabela-4-6
besedilo: »| $4$ ali $6$ | $6$ ali $4$ | $24 = 4 \cdot 6$ |« -/
theorem tabela_4_6 : 24 = 4 * 6 ∧ 24 / 4 = 6 ∧ 24 / 6 = 4 ∧ 24 % 4 = 0 ∧ 24 % 6 = 0 := by norm_num

/-- Razlaga 2 in Povzetek: deliteljev števila a > 0 je končno mnogo, med njimi sta 1 in a, noben ni večji od a.
trditev: MAT-OS-6/veckratniki-in-delitelji#koncno-deliteljev
besedilo: »Teh je **končno mnogo**: med njimi sta vedno $1$ in število samo, noben pa ni večji od števila.« -/
theorem koncno_deliteljev {a : ℕ} (ha : 0 < a) :
    (D a).Finite ∧ 1 ∈ D a ∧ a ∈ D a ∧ a ∈ upperBounds (D a) := by
  refine ⟨?_, ⟨one_pos, Nat.mod_one a⟩, ⟨ha, Nat.mod_self a⟩, ?_⟩
  · rw [d_eq ha]
    exact Finset.finite_toSet _
  · rintro b ⟨_, h⟩
    exact Nat.le_of_dvd ha (Nat.dvd_of_mod_eq_zero h)

example := koncno_deliteljev (a := 24) (by norm_num)

/-- Razlaga 2: 24 : 5 = 4, ostanek 4, zato 5 ni delitelj števila 24.
trditev: MAT-OS-6/veckratniki-in-delitelji#takt-5
besedilo: »S $5$ dobami v taktu ne gre: $24 : 5 = 4$, ostanek $4$, zadnji takt bi bil nepopoln.« -/
theorem takt_5 : 24 / 5 = 4 ∧ 24 % 5 = 4 ∧ 5 ∉ D 24 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rintro ⟨_, h⟩
  norm_num at h

/-- Razlaga 2 (simulacija): 13 ima le delitelja 1 in 13.
trditev: MAT-OS-6/veckratniki-in-delitelji#delitelji-13
besedilo: »$13$ pa samo v eno vrsto, ker ima le delitelja $1$ in $13$.« -/
theorem delitelji_13 : D 13 = {1, 13} := by
  rw [d_eq (by norm_num), show Nat.divisors 13 = {1, 13} by decide]
  push_cast; rfl

/-- Razlaga 3: 24 = 4 · 6, zato je 24 ∈ V 4 in 4 ∈ D 24; večkratniki (pozitivnega ali poljubnega) b niso manjši od b,
delitelji a > 0 niso večji od a.
trditev: MAT-OS-6/veckratniki-in-delitelji#ena-enakost-dve-imeni
besedilo: »Zapis $24 = 4 \cdot 6$ pove dvoje hkrati: $24$ je večkratnik števila $4$ in $4$ je delitelj števila $24$. Večkratnike dobiš z množenjem, zato niso manjši od števila. Delitelje dobiš z deljenjem, zato niso večji od števila.« -/
theorem ena_enakost_dve_imeni {a : ℕ} (ha : 0 < a) (b : ℕ) :
    24 = 4 * 6 ∧ 24 ∈ V 4 ∧ 4 ∈ D 24 ∧ b ∈ lowerBounds (V b) ∧ a ∈ upperBounds (D a) := by
  refine ⟨by norm_num, ⟨6, by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, ?_,
    (koncno_deliteljev ha).2.2.2⟩
  rintro _ ⟨n, hn, rfl⟩
  exact Nat.le_mul_of_pos_right b hn

example := ena_enakost_dve_imeni (a := 24) (by norm_num) 4

/-! ## Razlaga 4: zapis z znaki -/

/-- Razlaga 4: a je večkratnik b natanko tedaj, ko je a = b·n za neko naravno n; to je natanko tedaj, ko se a deli z b
brez ostanka, torej b ∈ D a (a, b > 0).
trditev: MAT-OS-6/veckratniki-in-delitelji#veckratnik-delitelj
besedilo: »Število $a$ je večkratnik števila $b$, če je $a = b \cdot n$ za neko naravno število $n$. Tedaj je $b$ delitelj števila $a$.« -/
theorem veckratnik_delitelj {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    (a ∈ V b ↔ ∃ n, 0 < n ∧ a = b * n) ∧ (a ∈ V b ↔ b ∈ D a) := by
  refine ⟨Iff.rfl, ?_⟩
  rw [v_iff hb]
  exact ⟨fun h => ⟨hb, h.2⟩, fun h => ⟨ha, h.2⟩⟩

example := veckratnik_delitelj (a := 24) (b := 4) (by norm_num) (by norm_num)

/-- Razlaga 4: V₄ = {4, 8, 12, 16, 20, 24, …}: do 24 natanko ta števila, naprej 4·(k + 1).
trditev: MAT-OS-6/veckratniki-in-delitelji#v4
besedilo: »$$V_4 = \{4, 8, 12, 16, 20, 24, \dots\}$$« -/
theorem v4 : V 4 ∩ Set.Iic 24 = {4, 8, 12, 16, 20, 24} ∧ V 4 = Set.range (fun k => 4 * (k + 1)) := boben

/-- Razlaga 4: vsi delitelji števila 24.
trditev: MAT-OS-6/veckratniki-in-delitelji#d24
besedilo: »$$D_{24} = \{1, 2, 3, 4, 6, 8, 12, 24\}$$« -/
theorem d24 : D 24 = {1, 2, 3, 4, 6, 8, 12, 24} := by
  rw [d_eq (by norm_num), show Nat.divisors 24 = {1, 2, 3, 4, 6, 8, 12, 24} by decide]
  push_cast; rfl

/-! ## Razlaga 5: vsi delitelji števila 36 -/

/-- Razlaga 5: zapisi števila 36 kot produkta dveh faktorjev; do vrstnega reda drugih ni.
trditev: MAT-OS-6/veckratniki-in-delitelji#pari-36
besedilo: »$$36 = 1 \cdot 36 = 2 \cdot 18 = 3 \cdot 12 = 4 \cdot 9 = 6 \cdot 6$$« -/
theorem pari_36 : 36 = 1 * 36 ∧ 1 * 36 = 2 * 18 ∧ 2 * 18 = 3 * 12 ∧ 3 * 12 = 4 * 9 ∧ 4 * 9 = 6 * 6 ∧
    {p ∈ Nat.divisorsAntidiagonal 36 | p.1 ≤ p.2} = {(1, 36), (2, 18), (3, 12), (4, 9), (6, 6)} := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by decide⟩

/-- Pomožno (zakaj lahko končaš, ko se faktorja srečata): če je a = b·c ≤ d·d in b > d, je partner c < d.
pomozno -/
theorem partner_manjsi {b c d : ℕ} (h : b * c ≤ d * d) (hb : d < b) (hd : 0 < d) : c < d := by
  by_contra hc
  have hc' : d ≤ c := not_lt.mp hc
  nlinarith

/-- Vsi delitelji števila 36.
pomozno -/
theorem d36 : D 36 = {1, 2, 3, 4, 6, 9, 12, 18, 36} := by
  rw [d_eq (by norm_num), show Nat.divisors 36 = {1, 2, 3, 4, 6, 9, 12, 18, 36} by decide]
  push_cast; rfl

/-- Razlaga 5: 36 : 5 ima ostanek 1; pri 6·6 končamo, ker ima vsak par s faktorjem, večjim od 6, drugi faktor manjši od 6
(npr. 9 · 4); D₃₆ je cel seznam.
trditev: MAT-OS-6/veckratniki-in-delitelji#d36
besedilo: »Število $5$ ne deli števila $36$ (ostanek $1$). Pri $6 \cdot 6$ se faktorja srečata, zato končaš. Večji kandidati bi dali le pare, ki jih že imaš, na primer $9 \cdot 4$. Torej: $D_{36} = \{1, 2, 3, 4, 6, 9, 12, 18, 36\}$.« -/
theorem d36_koncas (b c : ℕ) (h : 36 = b * c) (hb : 6 < b) :
    5 ∉ D 36 ∧ 36 % 5 = 1 ∧ 6 * 6 = 36 ∧ c < 6 ∧ 9 * 4 = 36 ∧ D 36 = {1, 2, 3, 4, 6, 9, 12, 18, 36} := by
  refine ⟨?_, by norm_num, by norm_num, partner_manjsi (d := 6) h.symm.le hb (by norm_num), by norm_num, d36⟩
  rintro ⟨_, h5⟩
  norm_num at h5

example := d36_koncas 9 4 (by norm_num) (by norm_num)

/-! ## Razlaga 6: potenca -/

/-- Razlaga 6 (tabela oktav): 55·2 = 110, 55·2·2 = 220, 55·2·2·2 = 440 = 55·2³.
trditev: MAT-OS-6/veckratniki-in-delitelji#ton-440
besedilo: »Produkt enakih faktorjev $2 \cdot 2 \cdot 2$ zapišemo krajše kot $2^3$, torej $440 = 55 \cdot 2^3$.« -/
theorem ton_440 : 55 * 2 = 110 ∧ 55 * 2 * 2 = 220 ∧ 55 * 2 * 2 * 2 = 440 ∧ 2 * 2 * 2 = 2 ^ 3 ∧
    440 = 55 * 2 ^ 3 := by norm_num

/-- Razlaga 6: aⁿ je produkt n enakih faktorjev a.
trditev: MAT-OS-6/veckratniki-in-delitelji#potenca
besedilo: »$$a^n = \underbrace{a \cdot a \cdot \ldots \cdot a}_{n \text{ faktorjev}}$$« -/
theorem potenca (a n : ℕ) : a ^ n = (List.replicate n a).prod ∧ (List.replicate n a).length = n := by simp

/-- Razlaga 6: a¹ = a; 10⁶ je milijon, zapisan z enico in šestimi ničlami.
trditev: MAT-OS-6/veckratniki-in-delitelji#eksponent-ena
besedilo: »Velja $a^1 = a$. Milijon, ki ima šest ničel, je $10^6$.« -/
theorem eksponent_ena (a : ℕ) : a ^ 1 = a ∧ 10 ^ 6 = 1000000 ∧
    Nat.digits 10 (10 ^ 6) = List.replicate 6 0 ++ [1] := by
  refine ⟨pow_one a, by norm_num, by norm_num⟩

/-- Razlaga 6: 2³ = 2·2·2 = 8 ni 2·3 = 6; 3·2³ = 3·8 = 24, (3·2)³ = 6³ = 216.
trditev: MAT-OS-6/veckratniki-in-delitelji#eksponent-ni-faktor
besedilo: »Zato je $3 \cdot 2^3 = 3 \cdot 8 = 24$, $(3 \cdot 2)^3$ pa je $6^3 = 216$.« -/
theorem eksponent_ni_faktor : 2 ^ 3 = 2 * 2 * 2 ∧ 2 * 2 * 2 = 8 ∧ 2 * 3 = 6 ∧ 2 ^ 3 ≠ 2 * 3 ∧
    3 * 2 ^ 3 = 3 * 8 ∧ 3 * 8 = 24 ∧ (3 * 2) ^ 3 = 6 ^ 3 ∧ 6 ^ 3 = 216 := by norm_num

/-- Korak za izrek `edini_par`: (b + 1)ᵃ < a·bᵃ za 3 ≤ a ≤ b (ker je (1 + 1/b)ᵃ ≤ e < 3).
pomozno -/
theorem korak_potenc {a b : ℕ} (ha : 3 ≤ a) (hab : a ≤ b) : (b + 1) ^ a < a * b ^ a := by
  have hb : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have h1 : ((b : ℝ) + 1) ^ a = (1 / b + 1) ^ a * (b : ℝ) ^ a := by
    rw [← mul_pow]; congr 1; field_simp; ring
  have h2 : (1 / (b : ℝ) + 1) ^ a ≤ Real.exp 1 := by
    calc (1 / (b : ℝ) + 1) ^ a ≤ (Real.exp (1 / b)) ^ a :=
          pow_le_pow_left₀ (by positivity) (Real.add_one_le_exp _) a
      _ = Real.exp (a * (1 / b)) := (Real.exp_nat_mul _ a).symm
      _ ≤ Real.exp 1 := by
          apply Real.exp_le_exp.mpr
          rw [mul_one_div, div_le_one hb]
          exact_mod_cast hab
  have h3 : Real.exp 1 < a := by
    have : (3 : ℝ) ≤ a := by exact_mod_cast ha
    linarith [Real.exp_one_lt_d9]
  have h4 : ((b : ℝ) + 1) ^ a < a * (b : ℝ) ^ a := by
    rw [h1]
    exact mul_lt_mul_of_pos_right (h2.trans_lt h3) (pow_pos hb a)
  exact_mod_cast h4

/-- Za 3 ≤ a < b je bᵃ < aᵇ.
pomozno -/
theorem zamenjana_potenca {a b : ℕ} (ha : 3 ≤ a) (hab : a < b) : b ^ a < a ^ b := by
  induction b, hab using Nat.le_induction with
  | base => rw [pow_succ' a a]; exact korak_potenc ha le_rfl
  | succ b hb ih =>
    calc (b + 1) ^ a < a * b ^ a := korak_potenc ha (by omega)
      _ ≤ a * a ^ b := Nat.mul_le_mul_left a ih.le
      _ = a ^ (b + 1) := (pow_succ' a b).symm

/-- Za b ≥ 5 je b² < 2ᵇ.
pomozno -/
theorem kvadrat_manj {b : ℕ} (hb : 5 ≤ b) : b ^ 2 < 2 ^ b := by
  induction b, hb using Nat.le_induction with
  | base => norm_num
  | succ b hb ih => rw [pow_succ 2 b]; nlinarith

/-- Razlaga 6 (premisli): 2⁵ = 32 ≠ 25 = 5²; med različnimi naravnimi števili a < b je aᵇ = bᵃ natanko za a = 2, b = 4.
trditev: MAT-OS-6/veckratniki-in-delitelji#edini-par
besedilo: »Med različnimi naravnimi števili se izide le pri enem paru: $2^4 = 4^2 = 16$.« -/
theorem edini_par {a b : ℕ} (ha : 0 < a) (hab : a < b) :
    2 ^ 5 = 32 ∧ 5 ^ 2 = 25 ∧ 2 ^ 4 = 16 ∧ 4 ^ 2 = 16 ∧ (a ^ b = b ^ a ↔ a = 2 ∧ b = 4) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · intro h
    rcases Nat.lt_or_ge a 3 with h3 | h3
    · interval_cases a
      · rw [one_pow, pow_one] at h; omega
      · rcases Nat.lt_or_ge b 5 with h5 | h5
        · interval_cases b <;> simp_all
        · exact absurd h (kvadrat_manj h5).ne'
    · exact absurd h (zamenjana_potenca h3 hab).ne'
  · rintro ⟨rfl, rfl⟩
    norm_num

example := edini_par (a := 2) (b := 5) (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1 (formula): večkratniki b so b·1, b·2, b·3, …; delitelji a > 0 so natanko števila b s parom c, a = b·c.
trditev: MAT-OS-6/veckratniki-in-delitelji#formula-pari
besedilo: »delitelje števila $a$ iščemo kot pare $a = b \cdot c$.« -/
theorem formula_pari {a : ℕ} (ha : 0 < a) (b : ℕ) :
    V b = {m | ∃ n, 0 < n ∧ m = b * n} ∧ (b ∈ D a ↔ ∃ c, a = b * c) := by
  refine ⟨rfl, ?_⟩
  rw [d_eq ha, Finset.mem_coe, Nat.mem_divisors]
  exact ⟨fun h => h.1, fun h => ⟨h, ha.ne'⟩⟩

example := formula_pari (a := 28) (by norm_num) 7

/-- Primer 1, korak 1: 7·1, …, 7·6 so 7, 14, 21, 28, 35, 42.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-1-veckratniki
besedilo: »Število $7$ množimo z $1, 2, 3, 4, 5, 6$, ker so večkratniki števila iz poštevanke: $7, 14, 21, 28, 35, 42$.« -/
theorem primer1_veckratniki : [1, 2, 3, 4, 5, 6].map (7 * ·) = [7, 14, 21, 28, 35, 42] := by decide

/-- Primer 1, korak 2: 28 = 1·28 = 2·14 = 4·7; drugih parov (do vrstnega reda) ni.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-1-pari
besedilo: »Delitelje števila $28$ iščemo v parih: $28 = 1 \cdot 28 = 2 \cdot 14 = 4 \cdot 7$.« -/
theorem primer1_pari : 28 = 1 * 28 ∧ 1 * 28 = 2 * 14 ∧ 2 * 14 = 4 * 7 ∧
    {p ∈ Nat.divisorsAntidiagonal 28 | p.1 ≤ p.2} = {(1, 28), (2, 14), (4, 7)} := by
  refine ⟨by norm_num, by norm_num, by norm_num, by decide⟩

/-- Primer 1, korak 3: ostanka 28 pri deljenju s 3 in 5 sta 1 in 3, tudi 6 ne deli 28; partner delitelja, večjega od 6,
je manjši od 6.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-1-ostanki
besedilo: »Števili $3$ in $5$ ne delita $28$ (ostanka $1$ in $3$), prav tako ne $6$. Delitelji, večji od $6$, imajo partnerja, manjšega od $6$, in te pare že imamo ($7$ s $4$, $14$ z $2$, $28$ z $1$).« -/
theorem primer1_ostanki (b c : ℕ) (h : 28 = b * c) (hb : 6 < b) :
    28 % 3 = 1 ∧ 28 % 5 = 3 ∧ 28 % 6 ≠ 0 ∧ c < 6 ∧ 7 * 4 = 28 ∧ 14 * 2 = 28 ∧ 28 * 1 = 28 :=
  ⟨by norm_num, by norm_num, by norm_num, partner_manjsi (d := 6) (by omega) hb (by norm_num), by norm_num,
    by norm_num, by norm_num⟩

example := primer1_ostanki 7 4 (by norm_num) (by norm_num)

/-- Primer 1, odgovor: V₇ (do 42 natanko našteta števila) in D₂₈; 28 ∈ V₇ in 7 ∈ D₂₈.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-1
besedilo: »Odgovor: $V_7 = \{7, 14, 21, 28, 35, 42, \dots\}$ in $D_{28} = \{1, 2, 4, 7, 14, 28\}$. Število $28$ je hkrati večkratnik števila $7$, $7$ pa delitelj števila $28$.« -/
theorem primer1 : V 7 ∩ Set.Iic 42 = {7, 14, 21, 28, 35, 42} ∧ V 7 = Set.range (fun k => 7 * (k + 1)) ∧
    D 28 = {1, 2, 4, 7, 14, 28} ∧ 28 ∈ V 7 ∧ 7 ∈ D 28 := by
  refine ⟨?_, (povzetek_veckratniki (by norm_num)).1, ?_, ⟨4, by norm_num, by norm_num⟩, by norm_num,
    by norm_num⟩
  · ext m
    simp only [Set.mem_inter_iff, v_iff (b := 7) (by norm_num), Set.mem_Iic, Set.mem_insert_iff,
      Set.mem_singleton_iff]
    omega
  · rw [d_eq (by norm_num), show Nat.divisors 28 = {1, 2, 4, 7, 14, 28} by decide]
    push_cast; rfl

/-- Primer 2 a, korak 1: 7·7·7·7 = 7⁴ (štirje faktorji 7).
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-2-zapis
besedilo: »Faktor $7$ se ponovi štirikrat, zato je osnova $7$ in eksponent $4$: $7 \cdot 7 \cdot 7 \cdot 7 = 7^4$.« -/
theorem primer2_zapis : 7 * 7 * 7 * 7 = 7 ^ 4 ∧ (List.replicate 4 7).prod = 7 ^ 4 := by norm_num

/-- Primer 2 a, korak 2: 7·7 = 49, 49·7 = 343, 343·7 = 2401.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-2-mnozenje
besedilo: »Množimo po korakih: $7 \cdot 7 = 49$, $49 \cdot 7 = 343$« -/
theorem primer2_mnozenje : 7 * 7 = 49 ∧ 49 * 7 = 343 ∧ 343 * 7 = 2401 := by norm_num

/-- Primer 2 b, korak 3: 2⁵ = 2·2·2·2·2 = 32, 5² = 5·5 = 25, zato 2⁵ ≠ 5².
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-2-razlicni
besedilo: »$2^5 = 2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$ in $5^2 = 5 \cdot 5 = 25$, zato $2^5 \ne 5^2$.« -/
theorem primer2_razlicni : 2 ^ 5 = 2 * 2 * 2 * 2 * 2 ∧ 2 * 2 * 2 * 2 * 2 = 32 ∧ 5 ^ 2 = 5 * 5 ∧ 5 * 5 = 25 ∧
    2 ^ 5 ≠ 5 ^ 2 := by norm_num

/-- Primer 2 b, korak 4: 3·2³: 2³ = 8, 3·8 = 24.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-2-potenca-prej
besedilo: »V $3 \cdot 2^3$ je najprej na vrsti potenca: $2^3 = 8$, nato $3 \cdot 8 = 24$.« -/
theorem primer2_potenca_prej : 2 ^ 3 = 8 ∧ 3 * 8 = 24 ∧ 3 * 2 ^ 3 = 24 := by norm_num

/-- Primer 2, odgovor: 7⁴ = 2401, 2⁵ = 32, 5² = 25, 3·2³ = 24.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-2
besedilo: »b) $32$; $25$ in $24$.« -/
theorem primer2 : 7 ^ 4 = 2401 ∧ 2 ^ 5 = 32 ∧ 5 ^ 2 = 25 ∧ 3 * 2 ^ 3 = 24 := by norm_num

/-- Primer 3, korak 2: pari števila 36 in množica D₃₆.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-3-delitelji
besedilo: »Delitelji v parih: $36 = 1 \cdot 36 = 2 \cdot 18 = 3 \cdot 12 = 4 \cdot 9 = 6 \cdot 6$, torej $D_{36} = \{1, 2, 3, 4, 6, 9, 12, 18, 36\}$.« -/
theorem primer3_delitelji : 36 = 1 * 36 ∧ 1 * 36 = 2 * 18 ∧ 2 * 18 = 3 * 12 ∧ 3 * 12 = 4 * 9 ∧ 4 * 9 = 6 * 6 ∧
    D 36 = {1, 2, 3, 4, 6, 9, 12, 18, 36} :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, d36⟩

/-- Primer 3, korak 3: delitelji števila 36 od 3 do 12.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-3-vrste
besedilo: »Med $3$ in $12$ so delitelji $3, 4, 6, 9, 12$.« -/
theorem primer3_vrste : D 36 ∩ Set.Icc 3 12 = {3, 4, 6, 9, 12} := by
  rw [d36]
  ext m
  simp only [Set.mem_inter_iff, Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_Icc]
  omega

/-- Primer 3: p pevcev v vsaki od v vrst, 36 pevcev, 3 ≤ p ≤ 12: natanko pet možnosti; količniki 36 : p.
trditev: MAT-OS-6/veckratniki-in-delitelji#primer-3
besedilo: »$36 : 3 = 12$, $36 : 4 = 9$, $36 : 6 = 6$, $36 : 9 = 4$, $36 : 12 = 3$. Zbor lahko stoji v $12$, $9$, $6$, $4$ ali $3$ vrstah.« -/
theorem primer3 (p v : ℕ) :
    (p * v = 36 ∧ 3 ≤ p ∧ p ≤ 12 ↔
      (p = 3 ∧ v = 12) ∨ (p = 4 ∧ v = 9) ∨ (p = 6 ∧ v = 6) ∨ (p = 9 ∧ v = 4) ∨ (p = 12 ∧ v = 3)) ∧
    36 / 3 = 12 ∧ 36 / 4 = 9 ∧ 36 / 6 = 6 ∧ 36 / 9 = 4 ∧ 36 / 12 = 3 := by
  refine ⟨⟨?_, ?_⟩, by norm_num⟩
  · rintro ⟨h, h1, h2⟩
    interval_cases p <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-! ## Pogoste napake -/

/-- Vsi delitelji števila 20.
pomozno -/
theorem d20 : D 20 = {1, 2, 4, 5, 10, 20} := by
  rw [d_eq (by norm_num), show Nat.divisors 20 = {1, 2, 4, 5, 10, 20} by decide]
  push_cast; rfl

/-- Pogoste napake 1: 20 : 1 = 20 in 20 : 20 = 1 se izideta, zato 1 in 20 spadata v D₂₀.
trditev: MAT-OS-6/veckratniki-in-delitelji#napaka-ena
besedilo: »A $20 : 1 = 20$ in $20 : 20 = 1$ se izideta. Pravilno: $D_{20} = \{1, 2, 4, 5, 10, 20\}$.« -/
theorem napaka_ena : 20 / 1 = 20 ∧ 20 % 1 = 0 ∧ 20 / 20 = 1 ∧ 20 % 20 = 0 ∧ D 20 = {1, 2, 4, 5, 10, 20} :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, d20⟩

/-- Pogoste napake 2: 1, 2, 3, 6 so delitelji števila 6; večkratniki so 6, 12, 18, … in niso manjši od 6.
trditev: MAT-OS-6/veckratniki-in-delitelji#napaka-zamenjava
besedilo: »Večkratnike dobiš z množenjem in niso manjši od števila: $6, 12, 18, \dots$« -/
theorem napaka_zamenjava : D 6 = {1, 2, 3, 6} ∧ V 6 ∩ Set.Iic 18 = {6, 12, 18} ∧ 6 ∈ lowerBounds (V 6) ∧
    V 6 = Set.range (fun k => 6 * (k + 1)) := by
  refine ⟨?_, ?_, (neskoncno_veckratnikov (by norm_num)).2.2, (povzetek_veckratniki (by norm_num)).1⟩
  · rw [d_eq (by norm_num), show Nat.divisors 6 = {1, 2, 3, 6} by decide]
    push_cast; rfl
  · ext m
    simp only [Set.mem_inter_iff, v_iff (b := 6) (by norm_num), Set.mem_Iic, Set.mem_insert_iff,
      Set.mem_singleton_iff]
    omega

/-- Pogoste napake 3: za vsak delitelj b števila a > 0 je tudi količnik a : b delitelj in b·(a : b) = a; 36 = 4·9.
trditev: MAT-OS-6/veckratniki-in-delitelji#napaka-partner
besedilo: »Vsak delitelj ima par: iz $36 = 4 \cdot 9$ je delitelj tudi $9$.« -/
theorem napaka_partner {a b : ℕ} (ha : 0 < a) (hb : b ∈ D a) :
    a / b ∈ D a ∧ b * (a / b) = a ∧ 36 = 4 * 9 ∧ 9 ∈ D 36 := by
  have hd := Nat.dvd_of_mod_eq_zero hb.2
  refine ⟨⟨Nat.div_pos (Nat.le_of_dvd ha hd) hb.1, Nat.mod_eq_zero_of_dvd (Nat.div_dvd_of_dvd hd)⟩,
    Nat.mul_div_cancel' hd, by norm_num, by norm_num, by norm_num⟩

example := napaka_partner (a := 36) (b := 4) (by norm_num) ⟨by norm_num, by norm_num⟩

/-- Pogoste napake 4: 2³ = 2·2·2 = 8 (trije enaki faktorji), ne 2·3 = 6.
trditev: MAT-OS-6/veckratniki-in-delitelji#napaka-eksponent
besedilo: »Eksponent pove, koliko enakih faktorjev pišeš: $2^3 = 2 \cdot 2 \cdot 2 = 8$.« -/
theorem napaka_eksponent : (List.replicate 3 2).prod = 2 ^ 3 ∧ 2 ^ 3 = 2 * 2 * 2 ∧ 2 * 2 * 2 = 8 ∧ 2 ^ 3 ≠ 2 * 3 := by
  norm_num

/-- Pogoste napake 5: 3·2³ = 3·8 = 24, ne 6³ = 216; množenje prej le v (3·2)³ = 6³.
trditev: MAT-OS-6/veckratniki-in-delitelji#napaka-vrstni-red
besedilo: »Potenca je na vrsti pred množenjem: $3 \cdot 2^3 = 3 \cdot 8 = 24$. Najprej množiš le, če je produkt v oklepaju.« -/
theorem napaka_vrstni_red : 3 * 2 ^ 3 = 3 * 8 ∧ 3 * 8 = 24 ∧ 3 * 2 ^ 3 ≠ 6 ^ 3 ∧ (3 * 2) ^ 3 = 6 ^ 3 := by norm_num

/-! ## Povzetek -/

/-- Povzetek: D_a so (pozitivna) števila, ki delijo a brez ostanka; končno jih je, med njimi sta 1 in a (a > 0).
trditev: MAT-OS-6/veckratniki-in-delitelji#povzetek-delitelji
besedilo: »Delitelji števila $a$ so števila, s katerimi se $a$ deli brez ostanka (množica $D_a$); končno jih je, vedno sta med njimi $1$ in $a$.« -/
theorem povzetek_delitelji {a : ℕ} (ha : 0 < a) :
    D a = {b | 0 < b ∧ a % b = 0} ∧ (D a).Finite ∧ 1 ∈ D a ∧ a ∈ D a :=
  ⟨rfl, (koncno_deliteljev ha).1, (koncno_deliteljev ha).2.1, (koncno_deliteljev ha).2.2.1⟩

example := povzetek_delitelji (a := 24) (by norm_num)

/-- Povzetek: iz a = b·n sledi a ∈ V_b in b ∈ D_a (b, n > 0).
trditev: MAT-OS-6/veckratniki-in-delitelji#povzetek-enakost
besedilo: »Iz $a = b \cdot n$ sledi: $a$ je večkratnik števila $b$, $b$ je delitelj števila $a$.« -/
theorem povzetek_enakost {a b n : ℕ} (hb : 0 < b) (hn : 0 < n) (h : a = b * n) : a ∈ V b ∧ b ∈ D a := by
  refine ⟨⟨n, hn, h⟩, hb, ?_⟩
  rw [h, Nat.mul_mod_right]

example := povzetek_enakost (a := 24) (b := 4) (n := 6) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: za 36 zadošča preizkusiti kandidate do 6 = √36: vsak delitelj je manjši ali enak 6 ali partner takega.
trditev: MAT-OS-6/veckratniki-in-delitelji#povzetek-pari
besedilo: »Delitelje iščeš v parih, dokler se faktorja ne srečata: $36 = 1 \cdot 36 = 2 \cdot 18 = 3 \cdot 12 = 4 \cdot 9 = 6 \cdot 6$.« -/
theorem povzetek_pari : 36 = 1 * 36 ∧ 1 * 36 = 2 * 18 ∧ 2 * 18 = 3 * 12 ∧ 3 * 12 = 4 * 9 ∧ 4 * 9 = 6 * 6 ∧
    D 36 = (D 36 ∩ Set.Iic 6) ∪ (fun b => 36 / b) '' (D 36 ∩ Set.Iic 6) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  have h : D 36 ∩ Set.Iic 6 = {1, 2, 3, 4, 6} := by
    rw [d36]
    ext m
    simp only [Set.mem_inter_iff, Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_Iic]
    omega
  rw [h, d36]
  ext m
  simp only [Set.image_insert_eq, Set.image_singleton, Set.mem_union, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Povzetek: potenca kot produkt n faktorjev; 2³ = 8 ≠ 6, 2⁵ ≠ 5².
trditev: MAT-OS-6/veckratniki-in-delitelji#povzetek-potenca
besedilo: »Potenca $a^n$ je produkt $n$ enakih faktorjev $a$ (osnova $a$, eksponent $n$); $2^3 = 8$, ne $6$; $2^5 \ne 5^2$.« -/
theorem povzetek_potenca (a n : ℕ) :
    a ^ n = (List.replicate n a).prod ∧ 2 ^ 3 = 8 ∧ 2 ^ 3 ≠ 6 ∧ 2 ^ 5 ≠ 5 ^ 2 := by
  refine ⟨(potenca a n).1, by norm_num, by norm_num, by norm_num⟩

/-! ## Drugače -/

/-- Z analogijo: večkratniki števila 3 do 12 so 3, 6, 9, 12; 10 ni večkratnik števila 3.
trditev: MAT-OS-6/veckratniki-in-delitelji#ploscice
besedilo: »stopiš na $3, 6, 9, 12, \dots$ Na ploščico $10$ ne stopiš nikoli, ker $10$ ni večkratnik števila $3$.« -/
theorem ploscice : V 3 ∩ Set.Iic 12 = {3, 6, 9, 12} ∧ 10 ∉ V 3 := by
  constructor
  · ext m
    simp only [Set.mem_inter_iff, v_iff (b := 3) (by norm_num), Set.mem_Iic, Set.mem_insert_iff,
      Set.mem_singleton_iff]
    omega
  · rw [v_iff (by norm_num)]
    norm_num

/-- Z analogijo: dolžine kosov traku 24 so delitelji števila 24; pri kosih po 5 ostane 4.
trditev: MAT-OS-6/veckratniki-in-delitelji#trak
besedilo: »Kosi so lahko dolgi $1, 2, 3, 4, 6, 8, 12$ ali $24\,\mathrm{cm}$, to so delitelji števila $24$. S kosi po $5\,\mathrm{cm}$ bi ostalo $4\,\mathrm{cm}$.« -/
theorem trak : D 24 = {1, 2, 3, 4, 6, 8, 12, 24} ∧ 24 % 5 = 4 := ⟨d24, by norm_num⟩

/-- Z analogijo: 2⁵ je pet faktorjev 2, 2·2·2·2·2 = 32.
trditev: MAT-OS-6/veckratniki-in-delitelji#ponavljalni-znak
besedilo: »Eksponent pove, kolikokrat zapišeš isti faktor: $2^5$ pomeni pet faktorjev $2$, torej $2 \cdot 2 \cdot 2 \cdot 2 \cdot 2 = 32$.« -/
theorem ponavljalni_znak : 2 ^ 5 = (List.replicate 5 2).prod ∧ 2 ^ 5 = 2 * 2 * 2 * 2 * 2 ∧
    2 * 2 * 2 * 2 * 2 = 32 := by norm_num

/-- Iz vsakdanjega življenja: večkratniki 20 do 60 so 20, 40, 60; 70 ni večkratnik 20.
trditev: MAT-OS-6/veckratniki-in-delitelji#bankovci
besedilo: »lahko plačaš $20$ €, $40$ €, $60$ € … To so večkratniki števila $20$. Zneska $70$ € z njimi ne plačaš brez vračila.« -/
theorem bankovci : V 20 ∩ Set.Iic 60 = {20, 40, 60} ∧ 70 ∉ V 20 := by
  constructor
  · ext m
    simp only [Set.mem_inter_iff, v_iff (b := 20) (by norm_num), Set.mem_Iic, Set.mem_insert_iff,
      Set.mem_singleton_iff]
    omega
  · rw [v_iff (by norm_num)]
    norm_num

/-- Iz vsakdanjega življenja: med več kot enega otroka gre 24 bonbonov natanko pri 2, 3, 4, 6, 8, 12, 24 otrocih;
24 : 5 = 4, ostanek 4.
trditev: MAT-OS-6/veckratniki-in-delitelji#bonboni
besedilo: »$24$ bonbonov razdeliš brez ostanka med $2, 3, 4, 6, 8, 12$ ali $24$ otrok, ker so to delitelji števila $24$. Med $5$ otrok ne gre: $24 : 5 = 4$, ostanek $4$.« -/
theorem bonboni : D 24 ∩ Set.Ici 2 = {2, 3, 4, 6, 8, 12, 24} ∧ 24 / 5 = 4 ∧ 24 % 5 = 4 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [d24]
  ext m
  simp only [Set.mem_inter_iff, Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_Ici]
  omega

/-- Iz vsakdanjega življenja: vsak pregib podvoji število plasti (začnemo z 1), po n pregibih jih je 2ⁿ: 2, 4, 8, 16 = 2⁴.
trditev: MAT-OS-6/veckratniki-in-delitelji#pregibi
besedilo: »po enem pregibu sta $2$ plasti, po dveh $4$, po treh $8$, po štirih $16 = 2^4$. Šahovnica ima $8$ vrst po $8$ polj, torej $8^2 = 64$ polj.« -/
theorem pregibi : (∀ n : ℕ, (fun p : ℕ => 2 * p)^[n] 1 = 2 ^ n) ∧
    [1, 2, 3, 4].map (fun n => (fun p : ℕ => 2 * p)^[n] 1) = [2, 4, 8, 16] ∧ 16 = 2 ^ 4 ∧
    Fintype.card (Fin 8 × Fin 8) = 8 ^ 2 ∧ 8 ^ 2 = 64 := by
  refine ⟨fun n => ?_, by decide, by norm_num, by simp, by norm_num⟩
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, pow_succ']

/-! ## Preveri se -/

/-- Kviz 1: 20 : 1 = 20 brez ostanka; 1 deli vsako število.
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-1-ena
besedilo: »A $20 : 1 = 20$ brez ostanka; $1$ deli vsako število.« -/
theorem kviz1_ena (a : ℕ) : 20 / 1 = 20 ∧ 20 % 1 = 0 ∧ 1 ∈ D a :=
  ⟨by norm_num, by norm_num, one_pos, Nat.mod_one a⟩

/-- Kviz 1: 5 je liho, 20 sodo, 20 = 5·4, zato 5 deli 20.
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-1-liho
besedilo: »$5$ liho, $20$ pa sodo. Liho število lahko deli sodo: $20 = 5 \cdot 4$.« -/
theorem kviz1_liho : Odd 5 ∧ Even 20 ∧ 20 = 5 * 4 ∧ 5 ∈ D 20 :=
  ⟨by decide, by decide, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 1: vsako (pozitivno) število deli samo sebe; 20 : 20 = 1.
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-1-samo-sebe
besedilo: »Vsako število deli samo sebe: $20 : 20 = 1$.« -/
theorem kviz1_samo_sebe {a : ℕ} (ha : 0 < a) : a ∈ D a ∧ a / a = 1 ∧ 20 / 20 = 1 :=
  ⟨⟨ha, Nat.mod_self a⟩, Nat.div_self ha, by norm_num⟩

example := kviz1_samo_sebe (a := 20) (by norm_num)

/-- Kviz 1: D₂₀; 40 = 20·2 je večkratnik števila 20, ne delitelj.
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-1
besedilo: »$D_{20} = \{1, 2, 4, 5, 10, 20\}$. Število $40 = 20 \cdot 2$ je večkratnik števila $20$, ne delitelj.« -/
theorem kviz1 : D 20 = {1, 2, 4, 5, 10, 20} ∧ 40 = 20 * 2 ∧ 40 ∈ V 20 ∧ 40 ∉ D 20 := by
  refine ⟨d20, by norm_num, ⟨2, by norm_num, by norm_num⟩, ?_⟩
  rw [d20]
  norm_num

/-- Kviz 2: po 9 skokih dolžine 3 z začetkom v 0 smo na 3·9 = 27 (splošno po n skokih na 3·n).
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-2
besedilo: »Skoki so dolgi $3$, udarci so na večkratnikih števila $3$: deveti je na dobi $3 \cdot 9 = 27$.« -/
theorem kviz2 : (∀ n : ℕ, (fun x : ℕ => x + 3)^[n] 0 = 3 * n) ∧ (fun x : ℕ => x + 3)^[9] 0 = 27 ∧ 3 * 9 = 27 ∧
    27 ∈ V 3 := by
  refine ⟨fun n => ?_, by decide, by norm_num, ⟨9, by norm_num, by norm_num⟩⟩
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih]; ring

/-- Kviz 3: 55·2⁴ = 55·16 = 880 = 2·440; en faktor 2 več vedno podvoji vrednost.
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-3
besedilo: »$55 \cdot 2^4 = 55 \cdot 16 = 880$, kar je dvakrat $440$. En faktor $2$ več podvoji vrednost.« -/
theorem kviz3 (c n : ℕ) : 55 * 2 ^ 4 = 55 * 16 ∧ 55 * 16 = 880 ∧ 880 = 2 * 440 ∧ 440 = 55 * 2 ^ 3 ∧
    c * 2 ^ (n + 1) = 2 * (c * 2 ^ n) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring⟩

/-- Kviz 4: 3² = 3·3 = 9, ne 3·2 = 6.
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-4-korak-1
besedilo: »$3^2 = 3 \cdot 3 = 9$ je pravilno. Napačno bi bilo $3 \cdot 2 = 6$.« -/
theorem kviz4_korak1 : 3 ^ 2 = 3 * 3 ∧ 3 * 3 = 9 ∧ 3 * 2 = 6 ∧ 3 ^ 2 ≠ 3 * 2 := by norm_num

/-- Kviz 4: 7·9 = 63 je prav izračunano, a ni vrednost izraza 5 + 2·3² (napaka je v koraku 5 + 2).
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-4-korak-3
besedilo: »$7 \cdot 9 = 63$ je pravilno izračunano, a napaka je nastala korak prej.« -/
theorem kviz4_korak3 : 7 * 9 = 63 ∧ (5 + 2) * 3 ^ 2 = 63 ∧ 5 + 2 * 3 ^ 2 ≠ 63 := by norm_num

/-- Kviz 4: 2·9 = 18, 5 + 18 = 23, zato 5 + 2·3² = 23.
trditev: MAT-OS-6/veckratniki-in-delitelji#kviz-4
besedilo: »Po potenci pride množenje, šele nato seštevanje: $2 \cdot 9 = 18$, nato $5 + 18 = 23$.« -/
theorem kviz4 : 5 + 2 * 3 ^ 2 = 5 + 2 * 9 ∧ 2 * 9 = 18 ∧ 5 + 18 = 23 ∧ 5 + 2 * 3 ^ 2 = 23 := by norm_num

/-- Kviz 5: vsi delitelji števila 30, pari 1·30, 2·15, 3·10, 5·6, ostanek pri 4 je 2.
pomozno – koraki za razvrščanje so ponujeni odgovori, ki se ne citirajo -/
theorem d30 : D 30 = {1, 2, 3, 5, 6, 10, 15, 30} ∧ 30 = 1 * 30 ∧ 30 = 2 * 15 ∧ 30 = 3 * 10 ∧ 30 % 4 = 2 ∧
    30 = 5 * 6 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [d_eq (by norm_num), show Nat.divisors 30 = {1, 2, 3, 5, 6, 10, 15, 30} by decide]
  push_cast; rfl

end Evklid.Lekcije.MAT_OS_6.VeckratnikiInDelitelji
