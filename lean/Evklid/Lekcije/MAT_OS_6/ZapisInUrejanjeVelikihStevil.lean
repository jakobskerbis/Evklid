/-
vir: content/lessons/MAT-OS-6/zapis-in-urejanje-velikih-stevil.md
sha256: d0f2ca59a14f4f4c85de8a82697c594ac516d895d8c28d5696c2b7fbf6e3ee46
Model: števke naravnega števila so `Nat.digits 10 n` (od desne: enice, desetice, stotice, …), razredi po tri števke
`Nat.digits 1000 n` (enice, tisoči, milijoni, …), število mest je dolžina seznama števk. Števka na mestu 10^k je
`stevka k n = n / 10^k % 10`. Zaokroževanje na mesto 10^(k+1) je `zaokrozi k n` natanko po pravilu iz lekcije: odloči
števka na mestu 10^k (0 do 4 navzdol, 5 do 9 navzgor); tisočice so k = 2, desettisočice k = 3, stotisočice k = 4,
milijoni k = 5. Evri so izpuščeni, leto ima največ 366 dni.
Ni v Leanu: izgovorjava in zapis z besedami (dokazani so razredi 5, 20, 8 in 6, 80, 250), risba premice in simulacija,
primerjava z Rimljani in s cenami, angleška beseda billion, dogovor, da se petica zaokroži navzgor (je v definiciji),
»skoraj devetkrat« je dokazano kot med 8- in 9-krat, bližje 9-krat; vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.ZapisInUrejanjeVelikihStevil

open Finset

/-- Števka števila n na mestu 10^k (k = 0 enice, 1 desetice, 2 stotice, 3 tisočice, …). -/
def stevka (k n : ℕ) : ℕ := n / 10 ^ k % 10

/-- Zaokroževanje na mesto 10^(k+1): pogledamo števko na mestu 10^k; 0 do 4 navzdol, 5 do 9 navzgor; desno so ničle. -/
def zaokrozi (k n : ℕ) : ℕ :=
  if stevka k n ≤ 4 then n / 10 ^ (k + 1) * 10 ^ (k + 1) else (n / 10 ^ (k + 1) + 1) * 10 ^ (k + 1)

/-- Pomožno: n = (celi del) · 10^(k+1) + števka · 10^k + ostanek, ostanek < 10^k.
pomozno -/
theorem razcep (k n : ℕ) : ∃ r < 10 ^ k, n = n / 10 ^ (k + 1) * 10 ^ (k + 1) + stevka k n * 10 ^ k + r ∧
    stevka k n < 10 := by
  have hp : 0 < 10 ^ k := by positivity
  refine ⟨n % 10 ^ k, Nat.mod_lt _ hp, ?_, Nat.mod_lt _ (by norm_num)⟩
  have h1 := Nat.div_add_mod n (10 ^ k)
  have h2 := Nat.div_add_mod (n / 10 ^ k) 10
  have h3 : n / 10 ^ (k + 1) = n / 10 ^ k / 10 := by rw [pow_succ, Nat.div_div_eq_div_mul]
  unfold stevka
  rw [h3, pow_succ]
  nlinarith

/-- Pomožno: rezultat zaokroževanja je m · 10^(k+1) natanko za n od m · 10^(k+1) − 5 · 10^k do pod m · 10^(k+1) + 5 · 10^k.
pomozno -/
theorem zaokrozi_iff (k n m : ℕ) : zaokrozi k n = m * 10 ^ (k + 1) ↔
    m * 10 ^ (k + 1) ≤ n + 5 * 10 ^ k ∧ n < m * 10 ^ (k + 1) + 5 * 10 ^ k := by
  obtain ⟨r, hr, hn, hd⟩ := razcep k n
  have hp : 0 < 10 ^ k := by positivity
  have hP : 10 ^ (k + 1) = 10 * 10 ^ k := by rw [pow_succ, mul_comm]
  unfold zaokrozi
  generalize n / 10 ^ (k + 1) = q at *
  generalize stevka k n = d at *
  rw [hP] at *
  generalize 10 ^ k = p at *
  have h10 : 0 < 10 * p := by omega
  split_ifs with h
  · have hdp : d * p ≤ 4 * p := Nat.mul_le_mul_right p h
    constructor
    · intro e; have := Nat.eq_of_mul_eq_mul_right h10 e; subst this; constructor <;> nlinarith
    · rintro ⟨h1, h2⟩
      have a1 : m < q + 1 := by by_contra hc; have := Nat.mul_le_mul_right (10 * p) (not_lt.mp hc); nlinarith
      have a2 : q < m + 1 := by by_contra hc; have := Nat.mul_le_mul_right (10 * p) (not_lt.mp hc); nlinarith
      have : q = m := by omega
      rw [this]
  · have hdp : 5 * p ≤ d * p := Nat.mul_le_mul_right p (by omega)
    have hdp2 : d * p ≤ 9 * p := Nat.mul_le_mul_right p (by omega)
    constructor
    · intro e; have := Nat.eq_of_mul_eq_mul_right h10 e; subst this; constructor <;> nlinarith
    · rintro ⟨h1, h2⟩
      have a1 : m < q + 2 := by by_contra hc; have := Nat.mul_le_mul_right (10 * p) (not_lt.mp hc); nlinarith
      have a2 : q < m := by by_contra hc; have := Nat.mul_le_mul_right (10 * p) (not_lt.mp hc); nlinarith
      have : q + 1 = m := by omega
      rw [this]

/-! ## Zakaj se tega učimo -/

/-- Uvod: milijon po 1000 na dan zadošča za 1000 dni, to je manj kot 3 · 365 dni.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#milijon-dni
besedilo: »Denarja ti zmanjka po $1\,000$ dneh, to je v manj kot treh letih.« -/
theorem milijon_dni : (∀ d : ℕ, 1000 * d = 1000000 ↔ d = 1000) ∧ 1000 < 3 * 365 := by
  refine ⟨fun d => ?_, by norm_num⟩; omega

/-- Uvod: milijarda po 1000 na dan zadošča za več kot 2700 let (tudi če bi imelo vsako leto 366 dni).
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#milijarda-let
besedilo: »Z milijardo evrov in enakim zapravljanjem pa bi zdržal več kot $2\,700$ let.« -/
theorem milijarda_let (d : ℕ) (h : 1000 * d = 1000000000) : 2700 * 366 < d := by omega

example := milijarda_let 1000000 (by norm_num)

/-- Uvod: milijon je enica s šestimi ničlami, milijarda z devetimi; tri ničle več so tisočkrat več.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#nicle
besedilo: »milijon ima šest ničel, milijarda devet. Tri ničle več pomenijo tisočkrat več.« -/
theorem nicle : Nat.digits 10 1000000 = List.replicate 6 0 ++ [1] ∧
    Nat.digits 10 1000000000 = List.replicate 9 0 ++ [1] ∧ 9 = 6 + 3 ∧
    ∀ n : ℕ, 10 ^ (n + 3) = 1000 * 10 ^ n := by
  refine ⟨by norm_num, by norm_num, rfl, fun n => ?_⟩
  rw [pow_add]; ring

/-! ## Razlaga -/

/-- Razlaga: 6080250 v skupinah po tri števke je 6 | 080 | 250.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#skupine-po-tri
besedilo: »Zato ga od desne proti levi razdelimo v skupine po tri števke in med njimi pustimo presledek: $6\,080\,250$.« -/
theorem skupine_po_tri : Nat.digits 1000 6080250 = [250, 80, 6] ∧ 6080250 = 6 * 1000000 + 80 * 1000 + 250 ∧
    Nat.digits 10 6080250 = [0, 5, 2] ++ [0, 8, 0] ++ [6] := by norm_num

/-- Razlaga: vsak razred (število pod 1000) je na en sam način zapisan s stoticami, deseticami in enicami.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#tri-mesta
besedilo: »V vsakem razredu so tri mesta: stotice, desetice in enice.« -/
theorem tri_mesta (r : ℕ) (hr : r < 1000) :
    ∃! t : Fin 10 × Fin 10 × Fin 10, r = 100 * t.1.val + 10 * t.2.1.val + t.2.2.val := by
  refine ⟨(⟨r / 100, by omega⟩, ⟨r / 10 % 10, by omega⟩, ⟨r % 10, by omega⟩), by simp only; omega, ?_⟩
  rintro ⟨a, b, c⟩ h
  simp only at h
  ext <;> simp only <;> omega

example := tri_mesta 80 (by norm_num)

/-- Razlaga: če je levo od razreda r še kaj (m > 0), ima razred v zapisu natanko tri števke, tudi vodilne ničle.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#natanko-tri-stevke
besedilo: »Vsak razred, razen skrajno levega, mora imeti natanko tri števke. Prazna mesta zapolnimo z ničlami.« -/
theorem natanko_tri_stevke (m r : ℕ) (hm : 0 < m) (hr : r < 1000) :
    Nat.digits 10 (1000 * m + r) = [r % 10, r / 10 % 10, r / 100] ++ Nat.digits 10 m := by
  rw [Nat.digits_def' (by norm_num) (by omega), Nat.digits_def' (by norm_num) (by omega),
    Nat.digits_def' (by norm_num) (by omega)]
  have h1 : (1000 * m + r) % 10 = r % 10 := by omega
  have h2 : (1000 * m + r) / 10 % 10 = r / 10 % 10 := by omega
  have h3 : (1000 * m + r) / 10 / 10 % 10 = r / 100 := by omega
  have h4 : (1000 * m + r) / 10 / 10 / 10 = m := by omega
  rw [h1, h2, h3, h4]; rfl

example := natanko_tri_stevke 5020 8 (by norm_num) (by norm_num)

/-- Razlaga: v 6 080 250 osmica pomeni 80 000, petica 50; vsako mesto je desetkrat vredno mesto desno od njega.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#mestna-vrednost
besedilo: »V številu $6\,080\,250$ pomeni osmica $80\,000$, petica pa le $50$. Vsako mesto je **desetkrat** vredno toliko kot mesto desno od njega.« -/
theorem mestna_vrednost : stevka 4 6080250 = 8 ∧ 8 * 10 ^ 4 = 80000 ∧ stevka 1 6080250 = 5 ∧ 5 * 10 ^ 1 = 50 ∧
    ∀ k : ℕ, 10 ^ (k + 1) = 10 * 10 ^ k :=
  ⟨by norm_num [stevka], by norm_num, by norm_num [stevka], by norm_num, fun k => by rw [pow_succ, mul_comm]⟩

/-- Razlaga: števili se razlikujeta za eno ničlo (števka na petem indeksu), prvo je med 8- in 9-krat večje, bližje 9-krat.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#ena-nicla
besedilo: »$6\,080\,250$ in $680\,250$ se razlikujeta samo za eno ničlo, prvo število pa je skoraj devetkrat večje.« -/
theorem ena_nicla : (Nat.digits 10 6080250).eraseIdx 5 = Nat.digits 10 680250 ∧ stevka 5 6080250 = 0 ∧
    (89 : ℚ) / 10 < 6080250 / 680250 ∧ (6080250 : ℚ) / 680250 < 9 := by
  refine ⟨by norm_num, by norm_num [stevka], by norm_num, by norm_num⟩

/-- Razlaga: tisoč tisočev je milijon, tisoč milijonov milijarda (enica in devet ničel).
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#milijon-in-milijarda
besedilo: »Tisoč tisočev je milijon: $1\,000 \cdot 1\,000 = 1\,000\,000$. Tisoč milijonov je milijarda, zapišemo jo z enico in devetimi ničlami.« -/
theorem milijon_in_milijarda : 1000 * 1000 = 1000000 ∧ 1000 * 1000000 = 1000000000 ∧
    Nat.digits 10 (1000 * 1000000) = List.replicate 9 0 ++ [1] := by norm_num

/-- Razlaga (premisli): 999 999 + 1 = 1 000 000 ima sedem mest, 999 999 šest; milijon je večji.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#sest-devetic
besedilo: »Večji je milijon, in sicer za $1$. Ko devetici na mestu enic prišteješ ena, nastane prenos skozi vsa mesta in dobiš sedemmestno število.« -/
theorem sest_devetic : 999999 + 1 = 1000000 ∧ 999999 < 1000000 ∧ Nat.digits 10 999999 = List.replicate 6 9 ∧
    (Nat.digits 10 (999999 + 1)).length = 7 := by norm_num

/-- Pomožno: število z več mesti je večje.
pomozno -/
theorem vec_mest_pomozno (a b : ℕ) (h : (Nat.digits 10 a).length < (Nat.digits 10 b).length) : a < b := by
  have hb : b ≠ 0 := by rintro rfl; simp at h
  have h1 := Nat.lt_base_pow_length_digits (b := 10) (m := a) (by norm_num)
  have h2 := Nat.base_pow_length_digits_le 10 b (by norm_num) hb
  have h3 : 10 ^ ((Nat.digits 10 a).length + 1) ≤ 10 ^ (Nat.digits 10 b).length :=
    Nat.pow_le_pow_right (by norm_num) h
  rw [pow_succ] at h3
  omega

/-- Pomožno: pri enakih delih levo odloči prva različna števka.
pomozno -/
theorem prva_razlicna (a b k : ℕ) (hl : a / 10 ^ (k + 1) = b / 10 ^ (k + 1)) (hk : stevka k a < stevka k b) : a < b := by
  obtain ⟨r, hr, ha, -⟩ := razcep k a
  obtain ⟨s, -, hb, -⟩ := razcep k b
  rw [← hl] at hb
  have := Nat.mul_le_mul_right (10 ^ k) (Nat.succ_le_of_lt hk)
  rw [Nat.succ_mul] at this
  omega

/-- Pomožno: števili z enakimi števkami na vseh mestih sta enaki.
pomozno -/
theorem enake_stevke (N : ℕ) : ∀ x y : ℕ, x + y ≤ N → (∀ i, x / 10 ^ i % 10 = y / 10 ^ i % 10) → x = y := by
  induction N with
  | zero => intro x y h _; omega
  | succ N ih =>
    intro x y h hi
    have h0 := hi 0
    simp only [pow_zero, Nat.div_one] at h0
    by_cases hz : x + y = 0
    · omega
    · have := ih (x / 10) (y / 10) (by omega) fun i => by
        have := hi (i + 1)
        rwa [pow_succ', ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul] at this
      omega

/-- Razlaga: 285 400 in 258 900 imata šest mest, stotisočici 2 in 2, desettisočici 8 > 5, zato je A dražje.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#stanovanji
besedilo: »Obe števili imata šest mest. Zato primerjamo števke od leve: stotisočici sta pri obeh $2$, desettisočici pa $8$ in $5$. Ker je $8 > 5$, je A dražje: $285\,400 > 258\,900$.« -/
theorem stanovanji : (Nat.digits 10 285400).length = 6 ∧ (Nat.digits 10 258900).length = 6 ∧
    stevka 5 285400 = 2 ∧ stevka 5 258900 = 2 ∧ stevka 4 285400 = 8 ∧ stevka 4 258900 = 5 ∧ 8 > 5 ∧
    285400 > 258900 := by
  refine ⟨by norm_num, by norm_num, by norm_num [stevka], by norm_num [stevka], by norm_num [stevka],
    by norm_num [stevka], by norm_num, prva_razlicna _ _ 4 (by norm_num) (by norm_num [stevka])⟩

/-- Razlaga (splošno pravilo): število z več mesti je večje.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#vec-mest
besedilo: »- Število z več mesti je večje.« -/
theorem vec_mest (a b : ℕ) (h : (Nat.digits 10 a).length < (Nat.digits 10 b).length) : a < b := vec_mest_pomozno a b h

example := vec_mest 98900 312500 (by norm_num)

/-- Razlaga (splošno pravilo): pri enakem številu mest odloči prva različna števka z leve; na mestih levo od 10^k se
števke ujemajo.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#prva-razlicna
besedilo: »Če imata števili enako mest, primerjamo od leve proti desni. Prva števka, ki se razlikuje, odloči.« -/
theorem prva_razlicna_odloci (a b k : ℕ) (hd : (Nat.digits 10 a).length = (Nat.digits 10 b).length)
    (hl : ∀ j, k < j → stevka j a = stevka j b) (hk : stevka k a ≠ stevka k b) :
    k < (Nat.digits 10 a).length ∧ (a < b ↔ stevka k a < stevka k b) := by
  have e : a / 10 ^ (k + 1) = b / 10 ^ (k + 1) := by
    refine enake_stevke _ _ _ le_rfl fun i => ?_
    have := hl (k + 1 + i) (by omega)
    simpa only [stevka, pow_add 10 (k + 1) i, ← Nat.div_div_eq_div_mul] using this
  have nic (c : ℕ) (h : (Nat.digits 10 c).length ≤ k) : stevka k c = 0 := by
    have h1 := Nat.lt_base_pow_length_digits (b := 10) (m := c) (by norm_num)
    have h2 : 10 ^ (Nat.digits 10 c).length ≤ 10 ^ k := Nat.pow_le_pow_right (by norm_num) h
    rw [stevka, Nat.div_eq_of_lt (by omega)]
  constructor
  · by_contra h
    exact hk (by rw [nic a (by omega), nic b (by omega)])
  · constructor
    · intro h
      by_contra hc
      exact absurd (prva_razlicna b a k e.symm (by omega)) (by omega)
    · exact prva_razlicna a b k e

/-- Pomožno: pogoji pravila za 312 050 in 312 500 (prva različna števka z leve so stotice).
pomozno -/
theorem prva_razlicna_zgled : ∀ j, 2 < j → stevka j 312050 = stevka j 312500 := by
  intro j hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_lt hj
  have e : 2 + i + 1 = 3 + i := by omega
  simp only [stevka, e, pow_add 10 3 i, ← Nat.div_div_eq_div_mul]
  norm_num

example := prva_razlicna_odloci 312050 312500 2 (by norm_num) prva_razlicna_zgled (by norm_num [stevka])

/-- Razlaga: različna naravna števila lahko vedno uredimo naraščajoče (<) in v obratnem redu padajoče (>).
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#urejanje
besedilo: »Števila lahko uredimo **naraščajoče** (od najmanjšega) z znakom $<$ ali **padajoče** (od največjega) z znakom $>$.« -/
theorem urejanje (s : Finset ℕ) : ∃ l : List ℕ, l.toFinset = s ∧ l.Pairwise (· < ·) ∧ l.reverse.Pairwise (· > ·) := by
  have h : (s.sort (· ≤ ·)).Pairwise (· < ·) := (s.sortedLT_sort).pairwise
  exact ⟨_, s.sort_toFinset (· ≤ ·), h, List.pairwise_reverse.mpr h⟩

/-- Razlaga: 23 680 leži med 23 000 in 24 000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#avto-lega
besedilo: »Na številski premici leži $23\,680$ med $23\,000$ in $24\,000$:« -/
theorem avto_lega : 23000 < 23680 ∧ 23680 < 24000 := by norm_num

/-- Razlaga: 23 680 je desno od sredine 23 500, bližje 24 000, in se zaokroži na 24 000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#avto
besedilo: »Število je desno od sredine, zato je bližje $24\,000$. Zapišemo $23\,680 \approx 24\,000$.« -/
theorem avto : 2 * 23500 = 23000 + 24000 ∧ 23500 < 23680 ∧ 24000 - 23680 < 23680 - 23000 ∧
    zaokrozi 2 23680 = 24000 := by norm_num [zaokrozi, stevka]

/-- Razlaga (pravilo): pri števki 0 do 4 izbrano mesto (število enot 10^(k+1)) ostane, pri 5 do 9 se poveča za 1; pravilo
da najbližji večkratnik: razdalja je največ 5 · 10^k.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#pravilo-zaokrozevanja
besedilo: »Če je ta števka $0$, $1$, $2$, $3$ ali $4$, izbrano mesto ostane enako. Če je $5$, $6$, $7$, $8$ ali $9$, se poveča za $1$.« -/
theorem pravilo_zaokrozevanja (k n : ℕ) :
    (stevka k n ∈ Icc 0 4 → zaokrozi k n / 10 ^ (k + 1) = n / 10 ^ (k + 1)) ∧
    (stevka k n ∈ Icc 5 9 → zaokrozi k n / 10 ^ (k + 1) = n / 10 ^ (k + 1) + 1) ∧
    zaokrozi k n ≤ n + 5 * 10 ^ k ∧ n < zaokrozi k n + 5 * 10 ^ k := by
  have hp : 0 < 10 ^ (k + 1) := by positivity
  refine ⟨fun h => ?_, fun h => ?_, ?_⟩
  · rw [mem_Icc] at h
    rw [zaokrozi, ite_eq_left h.2, Nat.mul_div_cancel _ hp]
  · rw [mem_Icc] at h
    rw [zaokrozi, ite_eq_right (by omega), Nat.mul_div_cancel _ hp]
  · have : ∃ m, zaokrozi k n = m * 10 ^ (k + 1) := by
      unfold zaokrozi; split_ifs <;> exact ⟨_, rfl⟩
    obtain ⟨m, hm⟩ := this
    rw [hm]; exact (zaokrozi_iff k n m).mp hm

example := (pravilo_zaokrozevanja 2 23680).2.1 (by norm_num [stevka])

/-- Razlaga (pravilo): po zaokrožitvi so na vseh mestih desno od izbranega (10^0 do 10^k) ničle.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#desno-nicle
besedilo: »Vse števke desno od izbranega mesta postanejo ničle.« -/
theorem desno_nicle (k n j : ℕ) (hj : j ≤ k) : stevka j (zaokrozi k n) = 0 := by
  have : ∃ m, zaokrozi k n = m * 10 ^ (k + 1) := by
    unfold zaokrozi; split_ifs <;> exact ⟨_, rfl⟩
  obtain ⟨m, hm⟩ := this
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
  have e : m * 10 ^ (j + i + 1) = m * 10 ^ i * 10 * 10 ^ j := by ring
  rw [hm, stevka, e, Nat.mul_div_cancel _ (by positivity), Nat.mul_mod_left]

example := desno_nicle 2 23680 1 (by norm_num)

/-- Razlaga (premisli): na 24 000 se zaokrožijo natanko cene od 23 500 do 24 499; 24 500 se zaokroži na 25 000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#cena-24000
besedilo: »Najnižja je $23\,500$ €, saj se že petica na mestu stotic zaokroži navzgor. Najvišja je $24\,499$ €, ker se $24\,500$ zaokroži že na $25\,000$.« -/
theorem cena_24000 (n : ℕ) : (zaokrozi 2 n = 24000 ↔ 23500 ≤ n ∧ n ≤ 24499) ∧ stevka 2 23500 = 5 ∧
    zaokrozi 2 24500 = 25000 := by
  refine ⟨?_, by norm_num [stevka], by norm_num [zaokrozi, stevka]⟩
  have := zaokrozi_iff 2 n 24
  norm_num at this
  rw [this]; omega

/-! ## Primer 1 -/

/-- Primer 1 (pravilo): vsak razred razen prvega z leve ima tri števke, manjkajoče so ničle.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-1-pravilo
besedilo: »vsak razred razen prvega ima tri števke, prazna mesta so ničle« -/
theorem primer1_pravilo (m t e : ℕ) (hm : 0 < m) (ht : t < 1000) (he : e < 1000) :
    Nat.digits 10 (m * 1000000 + t * 1000 + e) =
      [e % 10, e / 10 % 10, e / 100] ++ ([t % 10, t / 10 % 10, t / 100] ++ Nat.digits 10 m) := by
  rw [← natanko_tri_stevke m t hm ht, ← natanko_tri_stevke (1000 * m + t) e (by omega) he]
  congr 1; ring

example := primer1_pravilo 5 20 8 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 2: v 5 020 008 ima razred tisočic števke 0, 2, 0.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-1-tisoci
besedilo: »Razred tisočic: »dvajset tisoč« da $20$. Ker potrebujemo tri števke, pišemo $020$.« -/
theorem primer1_tisoci : 5020008 / 1000 % 1000 = 20 ∧ stevka 5 5020008 = 0 ∧ stevka 4 5020008 = 2 ∧
    stevka 3 5020008 = 0 := by norm_num [stevka]

/-- Primer 1, korak 3: razred enic ima števke 0, 0, 8.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-1-enice
besedilo: »Razred enic: »osem« da $8$, s tremi števkami $008$.« -/
theorem primer1_enice : 5020008 % 1000 = 8 ∧ stevka 2 5020008 = 0 ∧ stevka 1 5020008 = 0 ∧ stevka 0 5020008 = 8 := by
  norm_num [stevka]

/-- Primer 1, korak 4: 5 milijonov, 20 tisoč in 8 je 5 020 008.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-1-zlozi
besedilo: »Skupine zložimo: $5\,020\,008$.« -/
theorem primer1_zlozi : 5 * 1000000 + 20 * 1000 + 8 = 5020008 ∧
    Nat.digits 10 5020008 = [8, 0, 0] ++ [0, 2, 0] ++ [5] := by norm_num

/-- Primer 1, korak 5 (preizkus): razredi števila so 5, 20, 8.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-1-preizkus
besedilo: »Preizkus z branjem: pet milijonov, dvajset tisoč, osem. Ujema se.« -/
theorem primer1_preizkus : Nat.digits 1000 5020008 = [8, 20, 5] := by norm_num

/-! ## Primer 2 -/

/-- Primer 2, korak 1: 98 900 ima pet mest, druga števila šest, zato je najmanjše.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-2-najmanjse
besedilo: »Število $98\,900$ ima pet mest, ostala tri šest. Zato je najmanjše, čeprav se začne z $9$.« -/
theorem primer2_najmanjse : (Nat.digits 10 98900).length = 5 ∧ stevka 4 98900 = 9 ∧
    ∀ x ∈ ({312500, 321050, 312050} : Finset ℕ), (Nat.digits 10 x).length = 6 ∧ 98900 < x := by
  refine ⟨by norm_num, by norm_num [stevka], fun x hx => ?_⟩
  simp only [mem_insert, mem_singleton] at hx
  rcases hx with rfl | rfl | rfl <;> exact ⟨by norm_num, vec_mest_pomozno _ _ (by norm_num)⟩

example := primer2_najmanjse.2.2 312500 (by simp)

/-- Primer 2, korak 2: stotisočice so povsod 3, desettisočice 2, 1, 1, zato je 321 050 največja.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-2-najvecja
besedilo: »Ostale tri cene imajo pri stotisočicah $3$. Na mestu desettisočic ima $321\,050$ dvojko, drugi dve enico. Zato je $321\,050$ največja.« -/
theorem primer2_najvecja : stevka 5 312500 = 3 ∧ stevka 5 321050 = 3 ∧ stevka 5 312050 = 3 ∧
    stevka 4 321050 = 2 ∧ stevka 4 312500 = 1 ∧ stevka 4 312050 = 1 ∧ 312500 < 321050 ∧ 312050 < 321050 := by
  refine ⟨by norm_num [stevka], by norm_num [stevka], by norm_num [stevka], by norm_num [stevka],
    by norm_num [stevka], by norm_num [stevka], prva_razlicna _ _ 4 (by norm_num) (by norm_num [stevka]),
    prva_razlicna _ _ 4 (by norm_num) (by norm_num [stevka])⟩

/-- Primer 2, korak 3: do tisočic enaki, stotice 5 > 0.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-2-stotice
besedilo: »Ostaneta $312\,500$ in $312\,050$. Do tisočic sta enaki, na mestu stotic pa je $5 > 0$. Zato je $312\,500$ večja.« -/
theorem primer2_stotice : 312500 / 1000 = 312050 / 1000 ∧ stevka 2 312500 = 5 ∧ stevka 2 312050 = 0 ∧ 5 > 0 ∧
    312500 > 312050 :=
  ⟨by norm_num, by norm_num [stevka], by norm_num [stevka], by norm_num,
    prva_razlicna _ _ 2 (by norm_num) (by norm_num [stevka])⟩

/-- Primer 2, korak 4.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-2-zapis
besedilo: »Zapis: $98\,900 < 312\,050 < 312\,500 < 321\,050$.« -/
theorem primer2_zapis : 98900 < 312050 ∧ 312050 < 312500 ∧ 312500 < 321050 := by norm_num

/-- Primer 2, odgovor.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-2-odgovor
besedilo: »Najcenejše stanovanje stane $98\,900$ €, najdražje $321\,050$ €.« -/
theorem primer2_odgovor : ({312500, 98900, 321050, 312050} : Finset ℕ).min' (by simp) = 98900 ∧
    ({312500, 98900, 321050, 312050} : Finset ℕ).max' (by simp) = 321050 := by decide +kernel

/-! ## Primer 3 -/

/-- Primer 3 (pravilo): pri tisočicah odloči števka stotic.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-3-pravilo
besedilo: »pri zaokroževanju na tisočice odloča števka stotic: $0$ do $4$ navzdol, $5$ do $9$ navzgor« -/
theorem primer3_pravilo (n : ℕ) : (n / 100 % 10 ≤ 4 → zaokrozi 2 n = n / 1000 * 1000 ∧ zaokrozi 2 n ≤ n) ∧
    (5 ≤ n / 100 % 10 → zaokrozi 2 n = (n / 1000 + 1) * 1000 ∧ n < zaokrozi 2 n) := by
  have e : zaokrozi 2 n = if n / 100 % 10 ≤ 4 then n / 1000 * 1000 else (n / 1000 + 1) * 1000 := by
    norm_num [zaokrozi, stevka]
  rw [e]
  split_ifs <;> omega

example := (primer3_pravilo 14457).1 (by norm_num)

/-- Primer 3, korak 1: med 14 000 in 14 999 se navzgor na 15 000 zaokrožijo cene s stoticami vsaj 5, to so cene od 14 500.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-3-navzgor
besedilo: »Navzgor na $15\,000$ se zaokrožijo cene od $14\,000$ naprej, pri katerih je števka stotic vsaj $5$. Najnižja taka je $14\,500$.« -/
theorem primer3_navzgor (n : ℕ) (h : 14000 ≤ n ∧ n < 15000) :
    (zaokrozi 2 n = 15000 ↔ 5 ≤ stevka 2 n) ∧ (5 ≤ stevka 2 n ↔ 14500 ≤ n) := by
  have := zaokrozi_iff 2 n 15
  norm_num at this
  rw [this]; unfold stevka; norm_num
  omega

example := primer3_navzgor 14500 (by norm_num)

/-- Primer 3, korak 2: med 15 000 in 15 999 se navzdol na 15 000 zaokrožijo cene s stoticami največ 4, to so cene do
15 499.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-3-navzdol
besedilo: »Navzdol na $15\,000$ se zaokrožijo cene od $15\,000$ naprej, pri katerih je števka stotic največ $4$. Najvišja taka je $15\,499$.« -/
theorem primer3_navzdol (n : ℕ) (h : 15000 ≤ n ∧ n < 16000) :
    (zaokrozi 2 n = 15000 ↔ stevka 2 n ≤ 4) ∧ (stevka 2 n ≤ 4 ↔ n ≤ 15499) := by
  have := zaokrozi_iff 2 n 15
  norm_num at this
  rw [this]; unfold stevka; norm_num
  omega

example := primer3_navzdol 15499 (by norm_num)

/-- Primer 3, korak 3: sosednji ceni sta že zunaj.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-3-meji
besedilo: »Preizkus mej: $14\,499 \approx 14\,000$ in $15\,500 \approx 16\,000$, zato sta ti ceni že zunaj.« -/
theorem primer3_meji : zaokrozi 2 14499 = 14000 ∧ zaokrozi 2 15500 = 16000 := by norm_num [zaokrozi, stevka]

/-- Primer 3, odgovor: vse možne cene.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-3-odgovor
besedilo: »Prava cena je lahko od $14\,500$ € do $15\,499$ €.« -/
theorem primer3_odgovor (n : ℕ) : zaokrozi 2 n = 15000 ↔ 14500 ≤ n ∧ n ≤ 15499 := by
  have := zaokrozi_iff 2 n 15
  norm_num at this
  rw [this]; omega

/-! ## Primer 4 -/

/-- Primer 4 (pravilo): po eni števki desno od izbranega mesta.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-4-pravilo
besedilo: »pogledamo eno števko desno od izbranega mesta: $0$ do $4$ navzdol, $5$ do $9$ navzgor« -/
theorem primer4_pravilo (k n : ℕ) : (stevka k n ≤ 4 → zaokrozi k n = n / 10 ^ (k + 1) * 10 ^ (k + 1)) ∧
    (5 ≤ stevka k n → zaokrozi k n = (n / 10 ^ (k + 1) + 1) * 10 ^ (k + 1)) :=
  ⟨fun h => ite_eq_left h, fun h => ite_eq_right (by omega)⟩

example := (primer4_pravilo 4 2349950).1 (by norm_num [stevka])

/-- Primer 4, korak 1: tisočice 9, stotice 9; 9 + 1 = 10 tisočic, zato se desettisočice povečajo s 4 na 5.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-4-tisocice
besedilo: »Na tisočice: števka tisočic je $9$, desno od nje so stotice s števko $9$. Zaokrožimo navzgor. $9$ tisočic in še $1$ je $10$ tisočic, zato se poveča tudi mesto desettisočic.« -/
theorem primer4_tisocice : stevka 3 2349950 = 9 ∧ stevka 2 2349950 = 9 ∧ 2349950 < zaokrozi 2 2349950 ∧ 9 + 1 = 10 ∧
    stevka 4 2349950 = 4 ∧ stevka 4 (zaokrozi 2 2349950) = 5 := by norm_num [zaokrozi, stevka]

/-- Primer 4, korak 2.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-4-stotisocice
besedilo: »Na stotisočice: števka stotisočic je $3$, desno od nje so desettisočice s števko $4$.« -/
theorem primer4_stotisocice : stevka 5 2349950 = 3 ∧ stevka 4 2349950 = 4 := by norm_num [stevka]

/-- Primer 4, rešitev: na tisočice 2 350 000, na stotisočice 2 300 000; pri stotisočicah odloči samo desettisočica: vsa
števila z istim delom do desettisočic dajo isto.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#primer-4-resitev
besedilo: »Na tisočice $2\,350\,000$ €, na stotisočice $2\,300\,000$ €. Pri drugem ne gledamo devetic desno, ker odloča samo števka $4$.« -/
theorem primer4_resitev : zaokrozi 2 2349950 = 2350000 ∧ zaokrozi 4 2349950 = 2300000 ∧
    ∀ r < 10000, zaokrozi 4 (2340000 + r) = 2300000 := by
  refine ⟨by norm_num [zaokrozi, stevka], by norm_num [zaokrozi, stevka], fun r hr => ?_⟩
  have := zaokrozi_iff 4 (2340000 + r) 23
  norm_num at this
  rw [this]; omega

example := primer4_resitev.2.2 9950 (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 98 900 ni večje od 312 500, čeprav je 9 > 3; šestmestno število je vedno večje od petmestnega.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#napaka-prva-stevka
besedilo: »Kdor misli, da je $98\,900 > 312\,500$, ker je $9 > 3$, pozabi na število mest. Šestmestno število je vedno večje od petmestnega.« -/
theorem napaka_prva_stevka : ¬ 98900 > 312500 ∧ 9 > 3 ∧
    ∀ a b : ℕ, (Nat.digits 10 a).length = 5 → (Nat.digits 10 b).length = 6 → a < b :=
  ⟨by norm_num, by norm_num, fun a b ha hb => vec_mest_pomozno a b (by omega)⟩

example := napaka_prva_stevka.2.2 98900 312500 (by norm_num) (by norm_num)

/-- Pogoste napake 2: 5 208 in 520 008 nista 5 milijonov 20 tisoč 8; pravilno je 5 020 008.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#napaka-nicle
besedilo: »»Pet milijonov dvajset tisoč osem« nekateri zapišejo kot $5\,208$ ali $520\,008$. Števke se premaknejo na napačna mesta. Vsak razred razen prvega mora imeti tri števke, zato $5\,020\,008$.« -/
theorem napaka_nicle : 5 * 1000000 + 20 * 1000 + 8 = 5020008 ∧ 5208 ≠ 5020008 ∧ 520008 ≠ 5020008 ∧
    stevka 6 5020008 = 5 ∧ stevka 3 5208 = 5 ∧ stevka 5 520008 = 5 := by norm_num [stevka]

/-- Pogoste napake 3: 14 457 po korakih (desetice, stotice, tisočice) da 15 000, pravilno pa 14 000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#napaka-po-korakih
besedilo: »Število $14\,457$ nekdo zaokroži na tisočice tako: $14\,460$, nato $14\,500$, nato $15\,000$. Vsak korak prinese novo napako. Pravilno je pogledati samo stotice: $4$ pomeni navzdol, torej $14\,000$.« -/
theorem napaka_po_korakih : zaokrozi 0 14457 = 14460 ∧ zaokrozi 1 14460 = 14500 ∧ zaokrozi 2 14500 = 15000 ∧
    14457 < 14460 ∧ 14460 < 14500 ∧ 14500 < 15000 ∧
    stevka 2 14457 = 4 ∧ zaokrozi 2 14457 = 14000 := by norm_num [zaokrozi, stevka]

/-- Pogoste napake 4: 199 600 na tisočice: 10 tisočic = 1 desettisočica, 10 desettisočic = 1 stotisočica, rezultat 200 000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#napaka-prenos
besedilo: »Na enem mestu je lahko le ena števka: deset tisočic je ena desettisočica več, deset desettisočic pa ena stotisočica več. Zato $199\,600 \approx 200\,000$.« -/
theorem napaka_prenos : (∀ k n, stevka k n ≤ 9) ∧ 10 * 1000 = 10000 ∧ 10 * 10000 = 100000 ∧
    zaokrozi 2 199600 = 200000 := by
  refine ⟨fun k n => ?_, by norm_num, by norm_num, by norm_num [zaokrozi, stevka]⟩
  unfold stevka; omega

/-! ## Povzetek -/

/-- Povzetek: vsako mesto je desetkrat vredno mesto desno; vrinjena ničla premakne števke levo od sebe.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#povzetek-mesto
besedilo: »Vsako mesto je desetkrat vredno toliko kot mesto desno od njega. Ničle držijo števke na pravih mestih.« -/
theorem povzetek_mesto (k a r : ℕ) (hr : r < 10 ^ k) : 10 ^ (k + 1) = 10 * 10 ^ k ∧
    stevka (k + 1) (a * 10 ^ (k + 1) + r) = a % 10 ∧ stevka k (a * 10 ^ (k + 1) + r) = 0 ∧
    stevka k (a * 10 ^ k + r) = a % 10 := by
  have hp : 0 < 10 ^ k := by positivity
  have e1 : (a * 10 ^ (k + 1) + r) / 10 ^ (k + 1) = a := by
    rw [mul_comm, Nat.mul_add_div (by positivity), Nat.div_eq_of_lt (by rw [pow_succ]; omega), add_zero]
  have e2 : (a * 10 ^ (k + 1) + r) / 10 ^ k = a * 10 := by
    rw [show a * 10 ^ (k + 1) + r = 10 ^ k * (a * 10) + r by ring, Nat.mul_add_div hp, Nat.div_eq_of_lt hr, add_zero]
  have e3 : (a * 10 ^ k + r) / 10 ^ k = a := by
    rw [mul_comm, Nat.mul_add_div hp, Nat.div_eq_of_lt hr, add_zero]
  refine ⟨by rw [pow_succ, mul_comm], by rw [stevka, e1], by rw [stevka, e2, Nat.mul_mod_left], by rw [stevka, e3]⟩

example := povzetek_mesto 5 6 80250 (by norm_num)

/-- Povzetek: milijon 6 ničel, milijarda 9; milijarda je tisoč milijonov.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#povzetek-milijarda
besedilo: »Milijon ima šest ničel, milijarda devet; milijarda je tisoč milijonov.« -/
theorem povzetek_milijarda : (Nat.digits 10 1000000).count 0 = 6 ∧ (Nat.digits 10 1000000000).count 0 = 9 ∧
    1000000000 = 1000 * 1000000 := by
  refine ⟨by norm_num, by norm_num, by norm_num⟩

/-! ## Drugače -/

/-- Analogija: 10 · 1 = 10.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kovanci
besedilo: »Deset kovancev po $1$ € zamenjaš za bankovec za $10$ €.« -/
theorem kovanci : ∑ _i : Fin 10, 1 = 10 := by decide

/-- Analogija: 10 · 10 = 100.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#bankovci-deset
besedilo: »Deset bankovcev po $10$ € je en bankovec za $100$ €.« -/
theorem bankovci_deset : ∑ _i : Fin 10, 10 = 100 := by decide

/-- Analogija: 10 · 100 = 1000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kuverta
besedilo: »Deset bankovcev po $100$ € zložijo v kuverto s $1\,000$ €.« -/
theorem kuverta : ∑ _i : Fin 10, 100 = 1000 := by decide

/-- Analogija: deset zabojev po deset škatlic po deset kuvert po 1000 € je milijon.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#velik-zaboj
besedilo: »Deset kuvert gre v škatlico, deset škatlic v zaboj, deset zabojev v velik zaboj z milijonom evrov.« -/
theorem velik_zaboj : 10 * (10 * (10 * 1000)) = 1000000 := by norm_num

/-- Analogija: števka je največ 9; prenos pri 999 999 + 1 in pri 199 600.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#najvec-devet
besedilo: »Nikoli jih ni več kot devet: deseti sveženj že zamenjaš za enega večje vrste. Prav to je prenos pri $999\,999 + 1$ in pri zaokroževanju $199\,600$ navzgor.« -/
theorem najvec_devet : (∀ n, ∀ d ∈ Nat.digits 10 n, d ≤ 9) ∧ (∀ k : ℕ, 10 * 10 ^ k = 10 ^ (k + 1)) ∧
    999999 + 1 = 1000000 ∧ zaokrozi 2 199600 = 200000 := by
  refine ⟨fun n d hd => ?_, fun k => by rw [pow_succ, mul_comm], by norm_num, by norm_num [zaokrozi, stevka]⟩
  have := Nat.digits_lt_base (b := 10) (by norm_num) hd
  omega

example := najvec_devet.1 98 9 (by norm_num)

/-- Bolj natančno: tisoč.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#tisoc
besedilo: »- tisoč: $10 \cdot 10 \cdot 10 = 1\,000$,« -/
theorem tisoc : 10 * 10 * 10 = 1000 := by norm_num

/-- Bolj natančno: milijon je zmnožek šestih desetic.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#milijon
besedilo: »- milijon: šest desetic zmnoženih, $1\,000\,000$,« -/
theorem milijon : (List.replicate 6 10).prod = 1000000 := by norm_num

/-- Bolj natančno: milijarda je zmnožek devetih desetic.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#milijarda
besedilo: »- milijarda: devet desetic zmnoženih, $1\,000\,000\,000$.« -/
theorem milijarda : (List.replicate 9 10).prod = 1000000000 := by norm_num

/-- Bolj natančno: bilijon = 1000 · 10^9 = 10^12, enica z dvanajstimi ničlami.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#bilijon
besedilo: »Za milijardo sledi **bilijon** (tisoč milijard, dvanajst ničel).« -/
theorem bilijon : 1000 * 1000000000 = 10 ^ 12 ∧ Nat.digits 10 (1000 * 1000000000) = List.replicate 12 0 ++ [1] := by
  norm_num

/-- Bolj natančno: števila z istim zaokroženim rezultatom m · 1000 so natanko tista od m · 1000 − 500 do
m · 1000 + 499; za 24 000 od 23 500 do 24 499.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#razmik
besedilo: »Pri zaokroževanju na tisočice je vsako število z istim zaokroženim rezultatom v natanko določenem razmiku. Na $24\,000$ se zaokrožijo vsa naravna števila od $23\,500$ do vključno $24\,499$.« -/
theorem razmik (n m : ℕ) : (zaokrozi 2 n = m * 1000 ↔ m * 1000 ≤ n + 500 ∧ n < m * 1000 + 500) ∧
    (zaokrozi 2 n = 24000 ↔ n ∈ Icc 23500 24499) := by
  have h1 := zaokrozi_iff 2 n m
  have h2 := zaokrozi_iff 2 n 24
  norm_num at h1 h2
  refine ⟨h1, ?_⟩
  rw [h2, mem_Icc]; omega

/-- Bolj natančno: levo od 24 000 je 500 števil, od 24 000 naprej prav tako 500.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#petsto
besedilo: »Levo od $24\,000$ so to števila od $23\,500$ do $23\,999$, desno od $24\,000$ do $24\,499$: na vsaki strani po $500$ števil.« -/
theorem petsto : #(Icc 23500 23999) = 500 ∧ #(Icc 24000 24499) = 500 ∧
    Icc 23500 23999 ∪ Icc 24000 24499 = Icc 23500 24499 := by
  refine ⟨by simp, by simp, ?_⟩
  ext x; simp only [mem_union, mem_Icc]; omega

/-! ## Preveri se -/

/-- Kviz 1 (razlaga): števke števila 245 300 od desne.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-stirica
besedilo: »Od desne: enice $0$, desetice $0$, stotice $3$, tisočice $5$, desettisočice $4$. Štirica pomeni $40\,000$ €.« -/
theorem kviz_stirica : stevka 0 245300 = 0 ∧ stevka 1 245300 = 0 ∧ stevka 2 245300 = 3 ∧ stevka 3 245300 = 5 ∧
    stevka 4 245300 = 4 ∧ 4 * 10 ^ 4 = 40000 := by norm_num [stevka]

/-- Kviz 1: na mestu tisočic je 5, 4 je eno mesto levo.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-tisocice
besedilo: »Mesto tisočic zaseda petica. Štirica je eno mesto bolj levo.« -/
theorem kviz_tisocice : stevka 3 245300 = 5 ∧ stevka (3 + 1) 245300 = 4 := by norm_num [stevka]

/-- Kviz 1: na mestu stotisočic je 2, na mestu desettisočic 4.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-stotisocice
besedilo: »Na mestu stotisočic stoji dvojka. Štirica je na mestu desettisočic.« -/
theorem kviz_stotisocice : stevka 5 245300 = 2 ∧ stevka 4 245300 = 4 := by norm_num [stevka]

/-- Kviz 2: šestmestno 105 000 je večje od vsakega petmestnega, zato 105 000 < 99 500 ni res.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-pred
besedilo: »Tu je $105\,000$ pred $99\,500$, čeprav je šestmestno število večje od vsakega petmestnega.« -/
theorem kviz_pred : ¬ 105000 < 99500 ∧ ∀ a, (Nat.digits 10 a).length = 5 → a < 105000 :=
  ⟨by norm_num, fun a ha => vec_mest_pomozno a 105000 (by rw [ha]; norm_num)⟩

example := kviz_pred.2 99500 (by norm_num)

/-- Kviz 2: 120 000, 105 000, 99 500, 97 000 je padajoča razvrstitev, naraščajoča ni.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-padajoca
besedilo: »To je vrstni red od največje cene proti najmanjši, torej padajoča razvrstitev. Z znakom $<$ zapis ni resničen.« -/
theorem kviz_padajoca : [120000, 105000, 99500, 97000].Pairwise (· > ·) ∧
    ¬ [120000, 105000, 99500, 97000].Pairwise (· < ·) := by norm_num

/-- Kviz 2: po prvi števki (1 < 9) bi bilo 120 000 pred 97 000, a je 120 000 večje, ker ima več mest.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-prva-stevka
besedilo: »Tu je primerjano samo po prvi števki ($1 < 9$), število mest pa ni upoštevano.« -/
theorem kviz_prva_stevka : stevka 5 120000 = 1 ∧ stevka 4 97000 = 9 ∧ 1 < 9 ∧
    (Nat.digits 10 97000).length < (Nat.digits 10 120000).length ∧ ¬ 120000 < 97000 := by norm_num [stevka]

/-- Kviz 2 (razlaga).
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-razvrstitev
besedilo: »Petmestni števili sta manjši od šestmestnih. Med petmestnima odloči tisočica ($97\,000 < 99\,500$), med šestmestnima desettisočica ($105\,000 < 120\,000$).« -/
theorem kviz_razvrstitev : 99500 < 105000 ∧ stevka 4 97000 = stevka 4 99500 ∧ stevka 3 97000 < stevka 3 99500 ∧
    97000 < 99500 ∧ stevka 5 105000 = stevka 5 120000 ∧ stevka 4 105000 < stevka 4 120000 ∧ 105000 < 120000 := by
  norm_num [stevka]

/-- Kviz 3 (napaka): dopisana ničla premakne vse števke za eno mesto v levo.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-premik
besedilo: »Ničla sama nima vrednosti, a vse ostale števke premakne za eno mesto v levo.« -/
theorem kviz_premik (n : ℕ) (hn : 0 < n) : Nat.digits 10 (10 * n) = 0 :: Nat.digits 10 n ∧
    ∀ k, stevka (k + 1) (10 * n) = stevka k n := by
  refine ⟨?_, fun k => ?_⟩
  · rw [Nat.digits_def' (by norm_num) (by omega), Nat.mul_mod_right, Nat.mul_div_cancel_left _ (by norm_num)]
  · rw [stevka, stevka, pow_succ', Nat.mul_div_mul_left _ _ (by norm_num)]

example := kviz_premik 52000 (by norm_num)

/-- Kviz 3 (napaka): tri dopisane ničle dajo tisočkrat večje število.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-tri-nicle
besedilo: »Tisočkrat večje bi bilo, če bi dopisali tri ničle.« -/
theorem kviz_tri_nicle (n : ℕ) : Nat.ofDigits 10 (0 :: 0 :: 0 :: Nat.digits 10 n) = 1000 * n := by
  simp only [Nat.ofDigits_cons, Nat.ofDigits_digits]; ring

/-- Kviz 3 (razlaga): 52 000 z dopisano ničlo je 520 000, desetkrat več.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-desetkrat
besedilo: »Vsaka števka se premakne za eno mesto v levo, vsako mesto je desetkrat več vredno, zato je cena desetkrat večja: $520\,000$ €.« -/
theorem kviz_desetkrat : Nat.digits 10 520000 = 0 :: Nat.digits 10 52000 ∧ 520000 = 10 * 52000 ∧
    ∀ k n, stevka (k + 1) (10 * n) = stevka k n := by
  refine ⟨by norm_num, by norm_num, fun k n => ?_⟩
  rw [stevka, stevka, pow_succ', Nat.mul_div_mul_left _ _ (by norm_num)]

/-- Kviz 4 (napaka): po korakih 2 650 000, nato 2 700 000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-po-korakih
besedilo: »To dobiš z zaokroževanjem po korakih ($2\,650\,000$, nato $2\,700\,000$).« -/
theorem kviz_po_korakih : zaokrozi 3 2649500 = 2650000 ∧ zaokrozi 4 2650000 = 2700000 := by
  norm_num [zaokrozi, stevka]

/-- Kviz 4 (napaka): 2 650 000 je rezultat na desettisočice, ne na stotisočice.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-desettisocice
besedilo: »To je zaokroženo na desettisočice, ne na stotisočice.« -/
theorem kviz_desettisocice : zaokrozi 3 2649500 = 2650000 ∧ zaokrozi 4 2649500 ≠ 2650000 := by
  norm_num [zaokrozi, stevka]

/-- Kviz 4 (napaka): 3 000 000 je rezultat na milijone.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-milijone
besedilo: »To je zaokroženo na milijone.« -/
theorem kviz_milijone : zaokrozi 5 2649500 = 3000000 := by norm_num [zaokrozi, stevka]

/-- Kviz 4 (razlaga).
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-zaokrozi
besedilo: »Števka stotisočic je $6$, desno od nje je $4$. Zaokrožimo navzdol: $2\,600\,000$ €.« -/
theorem kviz_zaokrozi : stevka 5 2649500 = 6 ∧ stevka 4 2649500 = 4 ∧ zaokrozi 4 2649500 = 2600000 := by
  norm_num [zaokrozi, stevka]

/-- Kviz 5 (napaka): 1000 · 100 = 100 000 = desetina milijona.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-tisoc-bankovcev
besedilo: »$1\,000$ bankovcev po $100$ € je le $100\,000$ €, desetina milijona.« -/
theorem kviz_tisoc_bankovcev : 1000 * 100 = 100000 ∧ 10 * 100000 = 1000000 := by norm_num

/-- Kviz 5 (napaka): 100 000 · 100 = 10 000 000, desetkrat preveč; milijon ima 6 ničel, sto 2.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-desetkrat-prevec
besedilo: »To bi bilo $10\,000\,000$ €, desetkrat preveč. Preštej ničle: milijon jih ima šest, sto dve.« -/
theorem kviz_desetkrat_prevec : 100000 * 100 = 10000000 ∧ 10000000 = 10 * 1000000 ∧
    (Nat.digits 10 1000000).count 0 = 6 ∧ (Nat.digits 10 100).count 0 = 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 5 (napaka): 100 · 100 = 10 000.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-sto-bankovcev
besedilo: »Sto bankovcev po $100$ € je le $10\,000$ €.« -/
theorem kviz_sto_bankovcev : 100 * 100 = 10000 := by norm_num

/-- Kviz 5 (razlaga): b bankovcev po 100 € je milijon natanko za b = 1 000 000 : 100 = 10 000; brez dveh ničel.
trditev: MAT-OS-6/zapis-in-urejanje-velikih-stevil#kviz-bankovci
besedilo: »$1\,000\,000 : 100 = 10\,000$. Milijonu odvzameš dve ničli, ker ima sto dve ničli.« -/
theorem kviz_bankovci : 1000000 / 100 = 10000 ∧ (∀ b : ℕ, 100 * b = 1000000 ↔ b = 10000) ∧
    Nat.digits 10 100 = [0, 0, 1] ∧ (Nat.digits 10 1000000).drop 2 = Nat.digits 10 10000 := by
  refine ⟨by norm_num, fun b => by omega, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_OS_6.ZapisInUrejanjeVelikihStevil
