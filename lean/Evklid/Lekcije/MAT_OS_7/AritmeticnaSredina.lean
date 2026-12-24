/-
vir: content/lessons/MAT-OS-7/aritmeticna-sredina.md
sha256: 24ba9281321626cd5f9401ef92a7010df0add0754707050ea20c6948dfb1d8a2
Model: splošne trditve so za podatke x : Fin n → ℝ (`M x` = vsota/n); računi iz lekcije so za sezname realnih
števil (`sr l` = vsota/dolžina), povezava `M_je_sr`. Dodan podatek je `Fin.snoc x a`, zamenjan podatek
`Function.update x i b`, frekvenčna tabela je seznam s ponovitvami (`List.replicate`) oziroma seznam parov (frekvenca, vrednost), ki ga `razpisi`
razpiše v vse podatke. Enote (°C, cm, €, g) so
izpuščene, računa se s števili.
Lean: x/0 = 0; splošne trditve imajo zato pogoj n ≠ 0 (podatkov je vsaj eden, kot v lekciji), razen
`obrazec_frekvence`, ki pri prazni tabeli velja kot 0 = 0.
Ni v Leanu: zgodbe (bonboni, žepnina, košarka, pica, poraba goriva, primerjava dveh razredov) kot besedilo;
risbe (številska premica s palico in utežmi, stolpčni prikaz s plastelinom) in simulacija »Aritmetična sredina
kot ravnovesje« (ravnovesje je dokazano kot vsota odmikov 0 ter enaki vsoti razdalj levo in desno na primerih);
»sredina pove, koliko bi dobil vsak pri enaki delitvi« in »sredina ni izmerjen podatek« (opis; dokazano, da n
enakih deležev x̄ da isto vsoto); »zelo velik ali zelo majhen podatek jo močno premakne« je dokazano kot natančen
premik d/n pri spremembi enega podatka za d in na primeru žepnine, »močno« je opis; navodila (»pri sredini vedno
pogledaj tudi podatke«, »način B je hiter za računanje na pamet«); oznaka x̄ in branje »x s črtico«.
Napačni odgovori kvizov: dokazano je, da napačne vrednosti niso pravilne.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.AritmeticnaSredina

open Finset

/-- Aritmetična sredina podatkov x₁, …, xₙ: x̄ = (x₁ + … + xₙ)/n. -/
noncomputable def M {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, x i) / n

/-- Aritmetična sredina seznama: vsota, deljena s številom podatkov. -/
noncomputable def sr (l : List ℝ) : ℝ := l.sum / l.length

/-- Obe definiciji se ujemata: sredina podatkov x je sredina seznama x₁, …, xₙ.
pomozno -/
theorem M_je_sr {n : ℕ} (x : Fin n → ℝ) : M x = sr (List.ofFn x) := by
  simp [M, sr, List.sum_ofFn]

/-! ## Razlaga 1: izravnava -/

/-- Zakaj se tega učimo in Razlaga 1: 3 + 7 + 4 + 8 + 3 = 25, 25 : 5 = 5; vsak bi imel 5 bonbonov.
trditev: MAT-OS-7/aritmeticna-sredina#bonboni
besedilo: »Razdelimo jih med $5$ prijateljev: $25 : 5 = 5$.« -/
theorem bonboni : sr [3, 7, 4, 8, 3] = 5 := by
  calc sr [3, 7, 4, 8, 3] = (3 + 7 + 4 + 8 + 3) / 5 := by norm_num [sr]
    _ = 25 / 5 := by norm_num
    _ = 5 := by norm_num

/-- Razlaga 1 in Povzetek (»koliko bi dobil vsak«): če vsak od n dobi x̄, je vsota deležev n·x̄ enaka vsoti
podatkov (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#enaka-delitev
besedilo: »Pove, koliko bi dobil vsak, če bi vse razdelili enako.« -/
theorem enaka_delitev {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) : ∑ _i : Fin n, M x = ∑ i, x i := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, M]
  field_simp

example := enaka_delitev (n := 5) (by norm_num) ![3, 7, 4, 8, 3]

/-! ## Razlaga 2: odmiki -/

/-- Razlaga 4: x̄ = (x₁ + … + xₙ)/n je edino število c, pri katerem n enakih deležev c da isto vsoto kot podatki (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#sredina-obrazec
besedilo: »$$\bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}$$« -/
theorem sredina_obrazec {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    c = (∑ i, x i) / n ↔ ∑ _i : Fin n, c = ∑ i, x i := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [eq_div_iff hn', sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_comm]

example := sredina_obrazec (n := 5) (by norm_num) (![3, 7, 4, 8, 3]) 5

/-- Razlaga 2 (tabela): odmiki od 5 so −2, +2, −1, +3, −2; Bor in Dana imata skupaj 5 preveč, Ana, Cene in Eva
5 premalo, vsota odmikov je 0.
trditev: MAT-OS-7/aritmeticna-sredina#odmiki-bonbonov
besedilo: »Bor in Dana imata skupaj $5$ bonbonov preveč, Ana, Cene in Eva pa skupaj $5$ premalo. Vsota odmikov je $0$.« -/
theorem odmiki_bonbonov :
    (3 : ℝ) - 5 = -2 ∧ (7 : ℝ) - 5 = 2 ∧ (4 : ℝ) - 5 = -1 ∧ (8 : ℝ) - 5 = 3 ∧ (3 : ℝ) - 5 = -2 ∧
      (2 : ℝ) + 3 = 5 ∧ (2 : ℝ) + 1 + 2 = 5 ∧ (-2 : ℝ) + 2 + (-1) + 3 + (-2) = 0 := by
  norm_num

/-- Bolj natančno (pomožno): vsota odmikov od poljubnega števila c je n·(x̄ − c) (n ≠ 0).
pomozno -/
theorem vsota_odmikov_od {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    ∑ i, (x i - c) = n * (M x - c) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, M, mul_sub,
    mul_div_cancel₀ _ hn']

/-- Razlaga 2, Povzetek in Bolj natančno: vsota odmikov od sredine je vedno 0:
(x₁ − x̄) + … + (xₙ − x̄) = vsota podatkov − n·x̄ = 0 (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#vsota-odmikov
besedilo: »Ker je $n \cdot \bar{x}$ ravno vsota podatkov, je rezultat $0$.« -/
theorem vsota_odmikov {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) : ∑ i, (x i - M x) = 0 := by
  rw [vsota_odmikov_od hn, sub_self, mul_zero]

example := vsota_odmikov (n := 5) (by norm_num) ![3, 7, 4, 8, 3]

/-- Razlaga 2 (premisli): Eva dobi še 5 bonbonov: vsota je 30, podatkov je 5, 30 : 5 = 6; vsak dobi 1 več
(5 : 5 = 1).
trditev: MAT-OS-7/aritmeticna-sredina#eva-dobi-pet
besedilo: »Vsota je zdaj $30$, podatkov je še vedno $5$, zato $30 : 5 = 6$.« -/
theorem eva_dobi_pet : sr [3, 7, 4, 8, 3 + 5] = 6 ∧ (5 : ℝ) / 5 = 1 := by
  refine ⟨?_, by norm_num⟩
  calc sr [3, 7, 4, 8, 3 + 5] = 30 / 5 := by norm_num [sr]
    _ = 6 := by norm_num

/-! ## Razlaga 3: na številski premici -/

/-- Primer 1 (obrazec): x̄ = (x₁ + … + xₙ)/n je edino število, od katerega je vsota odmikov podatkov 0 (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#sredina-odmiki
besedilo: »$\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$« -/
theorem sredina_odmiki {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    c = (∑ i, x i) / n ↔ ∑ i, (x i - c) = 0 := by
  rw [sredina_obrazec hn, sum_sub_distrib, sub_eq_zero, eq_comm]

example := sredina_odmiki (n := 7) (by norm_num) (![12, 15, 9, 14, 10, 13, 11]) 12

/-- Razlaga 3: pri podatkih 3, 3, 4, 7, 8 so uteži levo od 5 skupaj oddaljene 2 + 1 + 2 = 5, desno 2 + 3 = 5.
trditev: MAT-OS-7/aritmeticna-sredina#ravnovesje-bonbonov
besedilo: »Uteži levo od $5$ so skupaj oddaljene $2 + 1 + 2 = 5$, uteži desno pa $2 + 3 = 5$.« -/
theorem ravnovesje_bonbonov :
    sr [3, 3, 4, 7, 8] = 5 ∧ ((5 : ℝ) - 3) + (5 - 4) + (5 - 3) = 5 ∧ ((7 : ℝ) - 5) + (8 - 5) = 5 := by
  norm_num [sr]

/-- Razlaga 3 (simulacija): pri podatkih 2, 4, 9 je točka ravnovesja 5, čeprav noben podatek ni 5; razdalji
majhnih podatkov do 5 (3 in 1) sta manjši od razdalje velikega (4), razdalje levo in desno sta enaki (3 + 1 = 4).
trditev: MAT-OS-7/aritmeticna-sredina#ravnovesje-2-4-9
besedilo: »je pri $5$, čeprav noben podatek ni $5$.« -/
theorem ravnovesje_2_4_9 :
    sr [2, 4, 9] = 5 ∧ (5 : ℝ) ∉ [2, 4, 9] ∧ (5 : ℝ) - 2 < 9 - 5 ∧ (5 : ℝ) - 4 < 9 - 5 ∧
      ((5 : ℝ) - 2) + (5 - 4) = 9 - 5 := by
  norm_num [sr]

/-! ## Razlaga 4: zapis s simboli -/

/-- Razlaga 4 in Povzetek: vsota podatkov = x̄ · n (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#vsota-je-sredina-krat-n
besedilo: »Če pomnožiš obe strani z $n$, dobiš: **vsota podatkov** $= \bar{x} \cdot n$.« -/
theorem vsota_je_sredina_krat_n {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) : ∑ i, x i = M x * n := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [M, div_mul_cancel₀ _ hn']

example := vsota_je_sredina_krat_n (n := 5) (by norm_num) ![3, 7, 4, 8, 3]

/-! ## Razlaga 5: lastnosti -/

/-- Primer 3 (obrazec): sredina je m natanko tedaj, ko je vsota podatkov m · n (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#vsota-obrazec
besedilo: »vsota podatkov $= \bar{x} \cdot n$« -/
theorem vsota_obrazec {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (m : ℝ) :
    ∑ i, x i = M x * n ∧ (M x = m ↔ ∑ i, x i = m * n) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  exact ⟨vsota_je_sredina_krat_n hn x, by rw [M, div_eq_iff hn']⟩

example := vsota_obrazec (n := 5) (by norm_num) (![3, 7, 4, 8, 3]) 5

/-- Povzetek: za seznam vsaj enega podatka je sredina vsota podatkov, deljena s številom podatkov, to je edino število c,
pri katerem je c · n vsota podatkov.
trditev: MAT-OS-7/aritmeticna-sredina#povzetek-sredina
besedilo: »Aritmetična sredina: $\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$ (vsota podatkov, deljena s številom podatkov).« -/
theorem povzetek_sredina (l : List ℝ) (hl : l ≠ []) (c : ℝ) :
    sr l = l.sum / l.length ∧ (c = sr l ↔ c * l.length = l.sum) := by
  have h : (l.length : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr fun h => hl (List.length_eq_zero_iff.mp h)
  exact ⟨rfl, by rw [sr, eq_div_iff h]⟩

example := povzetek_sredina [3, 7, 4, 8, 3] (by simp) 5

/-- Bolj natančno: če je vsak podatek vsaj m, je vsota vsaj n·m in sredina vsaj m (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#sredina-vsaj
besedilo: »Ko deliš z $n$, je sredina vsaj enaka najmanjšemu podatku.« -/
theorem sredina_vsaj {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (m : ℝ) (h : ∀ i, m ≤ x i) :
    n * m ≤ ∑ i, x i ∧ m ≤ M x := by
  have hs : n * m ≤ ∑ i, x i := by
    have := sum_le_sum (s := univ) (fun i _ => h i)
    simpa [sum_const, card_univ] using this
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  refine ⟨hs, ?_⟩
  rw [M, le_div_iff₀ hn']
  linarith

example := sredina_vsaj (n := 3) (by norm_num) (![2, 4, 9]) 2 (fun i => by fin_cases i <;> norm_num)

/-- Bolj natančno (»enako razmisliš za največjega«) in Razlaga 5 (premisli): če je vsak podatek največ m, je
vsota največ n·m in sredina največ m (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#sredina-najvec
besedilo: »Če bi bil vsak delež večji od največjega podatka, bi bila vsota deležev večja od vsote podatkov, a vsota se pri delitvi ne spremeni.« -/
theorem sredina_najvec {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (m : ℝ) (h : ∀ i, x i ≤ m) :
    ∑ i, x i ≤ n * m ∧ M x ≤ m := by
  have hs : ∑ i, x i ≤ n * m := by
    have := sum_le_sum (s := univ) (fun i _ => h i)
    simpa [sum_const, card_univ] using this
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  refine ⟨hs, ?_⟩
  rw [M, div_le_iff₀ hn']
  linarith

example := sredina_najvec (n := 3) (by norm_num) (![2, 4, 9]) 9 (fun i => by fin_cases i <;> norm_num)

/-- Razlaga 5 in Povzetek: sredina leži med najmanjšim podatkom xᵢ in največjim podatkom xⱼ (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#sredina-med-min-max
besedilo: »Sredina leži med najmanjšim in največjim podatkom.« -/
theorem sredina_med_min_max {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    ∃ i j, (∀ k, x i ≤ x k) ∧ (∀ k, x k ≤ x j) ∧ x i ≤ M x ∧ M x ≤ x j := by
  have hne : (univ : Finset (Fin n)).Nonempty := ⟨⟨0, Nat.pos_of_ne_zero hn⟩, mem_univ _⟩
  obtain ⟨i, -, hi⟩ := exists_min_image univ x hne
  obtain ⟨j, -, hj⟩ := exists_max_image univ x hne
  exact ⟨i, j, fun k => hi k (mem_univ k), fun k => hj k (mem_univ k),
    (sredina_vsaj hn x (x i) (fun k => hi k (mem_univ k))).2,
    (sredina_najvec hn x (x j) (fun k => hj k (mem_univ k))).2⟩

example := sredina_med_min_max (n := 3) (by norm_num) ![2, 4, 9]

/-- Razlaga 5 in Povzetek: sredina ni nujno enaka kateremu od podatkov in je lahko decimalna, čeprav so vsi
podatki celi: pri 2, 4, 9 je 5 (ni podatek), pri ocenah iz Primera 2 je 71/20 = 3,55 (ni celo število).
trditev: MAT-OS-7/aritmeticna-sredina#ni-nujno-podatek
besedilo: »Ni nujno enaka kateremu od podatkov in je lahko decimalno število, tudi če so vsi podatki celi.« -/
theorem ni_nujno_podatek_ne_celo :
    sr [2, 4, 9] = 5 ∧ (5 : ℝ) ∉ [2, 4, 9] ∧ ¬ ∃ k : ℤ, (k : ℝ) = 71 / 20 := by
  refine ⟨by norm_num [sr], by norm_num, ?_⟩
  rintro ⟨k, hk⟩
  have h1 : (3 : ℝ) < k := by rw [hk]; norm_num
  have h2 : (k : ℝ) < 4 := by rw [hk]; norm_num
  have h1' : (3 : ℤ) < k := by exact_mod_cast h1
  have h2' : k < (4 : ℤ) := by exact_mod_cast h2
  omega

/-- Pomožno: vsota po zamenjavi podatka xᵢ z b je stara vsota − xᵢ + b.
pomozno -/
theorem vsota_zamenjava {n : ℕ} (x : Fin n → ℝ) (i : Fin n) (b : ℝ) :
    ∑ j, Function.update x i b j = ∑ j, x j - x i + b := by
  rw [sum_update_of_mem (mem_univ i), sdiff_singleton_eq_erase, ← add_sum_erase univ x (mem_univ i)]
  ring

/-- Razlaga 5 (izstopajoč podatek premakne sredino): če en podatek povečaš za d, se sredina poveča za d/n
(n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#premik-enega-podatka
besedilo: »Zelo velik ali zelo majhen podatek jo močno premakne.« -/
theorem premik_enega_podatka {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (i : Fin n) (d : ℝ) :
    M (Function.update x i (x i + d)) = M x + d / n := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [M, M, vsota_zamenjava]
  field_simp
  ring

example := premik_enega_podatka (n := 5) (by norm_num) ![10, 12, 8, 10, 10] 4 50

/-- Razlaga 6: žepnina 10, 12, 8, 10, 60 €: vsota 100 €, sredina 100 : 5 = 20 €; štirje od petih dobijo največ
12 €.
trditev: MAT-OS-7/aritmeticna-sredina#zepnina
besedilo: »Vsota je $100$ €, sredina $100 : 5 = 20$ €. A štirje od petih dobijo največ $12$ €.« -/
theorem zepnina :
    sr [10, 12, 8, 10, 60] = 20 ∧ (10 : ℝ) + 12 + 8 + 10 + 60 = 100 ∧ (100 : ℝ) / 5 = 20 ∧
      ∀ y ∈ ([10, 12, 8, 10] : List ℝ), y ≤ 12 := by
  norm_num [sr]

example := zepnina.2.2.2 10 (by simp)

/-! ## Rešeni primeri -/

/-- Primer 1: opoldanske temperature v tednu dni. -/
def temperature : List ℝ := [12, 15, 9, 14, 10, 13, 11]

/-- Primer 1, korak 1: vsota vseh sedmih meritev je 84.
trditev: MAT-OS-7/aritmeticna-sredina#primer1-vsota
besedilo: »Seštejemo vse podatke, ker sredina potrebuje vsoto: $12 + 15 + 9 + 14 + 10 + 13 + 11 = 84$.« -/
theorem primer1_vsota : temperature.sum = 12 + 15 + 9 + 14 + 10 + 13 + 11 ∧
    (12 + 15 + 9 + 14 + 10 + 13 + 11 : ℝ) = 84 := by
  norm_num [temperature]

/-- Primer 1, korak 2: meritev je 7, sredina je 84/7 = 12.
trditev: MAT-OS-7/aritmeticna-sredina#primer1-deljenje
besedilo: »Delimo s številom podatkov, ker smo merili $7$ dni: $\bar{x} = \dfrac{84\,^\circ\text{C}}{7} = 12\,^\circ\text{C}$.« -/
theorem primer1_deljenje : temperature.length = 7 ∧ sr temperature = 84 / 7 ∧ (84 : ℝ) / 7 = 12 := by
  norm_num [temperature, sr]

/-- Primer 1: (12 + 15 + 9 + 14 + 10 + 13 + 11)/7 = 84/7 = 12 °C; preverimo: 9 ≤ 12 ≤ 15.
trditev: MAT-OS-7/aritmeticna-sredina#primer-1
besedilo: »Odgovor: povprečna opoldanska temperatura je bila $12\,^\circ\text{C}$.« -/
theorem primer1 : sr [12, 15, 9, 14, 10, 13, 11] = 12 ∧ (9 : ℝ) ≤ 12 ∧ (12 : ℝ) ≤ 15 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc sr [12, 15, 9, 14, 10, 13, 11] = (12 + 15 + 9 + 14 + 10 + 13 + 11) / 7 := by norm_num [sr]
    _ = 84 / 7 := by norm_num
    _ = 12 := by norm_num

/-- Razlaga in Povzetek (frekvenčna tabela): vsota podatkov je vsota vrednosti v, pomnoženih s frekvenco
(kolikokrat se v pojavi), zato x̄ = (∑ frekvenca · vrednost) / n.
trditev: MAT-OS-7/aritmeticna-sredina#frekvence
besedilo: »Pri frekvenčni tabeli vsako vrednost pomnoži s frekvenco, deli s skupnim številom podatkov.« -/
theorem frekvence {n : ℕ} (x : Fin n → ℝ) :
    M x = (∑ v ∈ univ.image x, (#{i | x i = v} : ℝ) * v) / n := by
  have h := sum_comp (s := univ) (fun v : ℝ => v) x
  simp only [nsmul_eq_mul] at h
  rw [M, h]

/-- Podatki, razpisani iz frekvenčne tabele parov (frekvenca, vrednost). -/
def razpisi (t : List (ℕ × ℝ)) : List ℝ := t.flatMap fun p => List.replicate p.1 p.2

/-- Primer 2 (obrazec): sredina razpisanih podatkov je vsota zmnožkov frekvenca · vrednost, deljena z vsoto frekvenc, torej
s številom vseh podatkov.
trditev: MAT-OS-7/aritmeticna-sredina#obrazec-frekvence
besedilo: »$\bar{x} = \dfrac{\text{vsota vseh ocen}}{\text{število učencev}}$; vsako oceno pomnožimo s **frekvenco**, to je s tem, kolikokrat se pojavi.« -/
theorem obrazec_frekvence (t : List (ℕ × ℝ)) :
    (razpisi t).sum = (t.map fun p => (p.1 : ℝ) * p.2).sum ∧ (razpisi t).length = (t.map Prod.fst).sum ∧
      sr (razpisi t) = (t.map fun p => (p.1 : ℝ) * p.2).sum / ((t.map Prod.fst).sum : ℕ) := by
  have h1 : (razpisi t).sum = (t.map fun p => (p.1 : ℝ) * p.2).sum := by
    induction t with
    | nil => simp [razpisi]
    | cons p t ih => simp only [razpisi, List.flatMap_cons, List.sum_append] at *; rw [ih]; simp
  have h2 : (razpisi t).length = (t.map Prod.fst).sum := by
    induction t with
    | nil => simp [razpisi]
    | cons p t ih => simp only [razpisi, List.flatMap_cons, List.length_append] at *; simp [List.length_flatMap]
  exact ⟨h1, h2, by rw [sr, h1, h2]⟩

/-- Primer 2: tabela ocen razreda, pari (število učencev, ocena). -/
def ocene : List (ℕ × ℝ) := [(4, 5), (7, 4), (6, 3), (2, 2), (1, 1)]

/-- Primer 2, korak 1: podatkov je toliko kot učencev, 4 + 7 + 6 + 2 + 1 = 20, različnih ocen pa le 5.
trditev: MAT-OS-7/aritmeticna-sredina#primer2-stevilo
besedilo: »Število podatkov je število učencev, ne število različnih ocen: $n = 4 + 7 + 6 + 2 + 1 = 20$.« -/
theorem primer2_stevilo : (razpisi ocene).length = 4 + 7 + 6 + 2 + 1 ∧ 4 + 7 + 6 + 2 + 1 = 20 ∧ ocene.length = 5 := by
  rw [(obrazec_frekvence ocene).2.1]; simp [ocene]

/-- Primer 2, korak 2: vsota vseh 20 ocen je 5·4 + 4·7 + 3·6 + 2·2 + 1·1 = 20 + 28 + 18 + 4 + 1 = 71.
trditev: MAT-OS-7/aritmeticna-sredina#primer2-vsota
besedilo: »Vsoto dobimo z množenjem, ker se vsaka ocena ponovi večkrat: $5 \cdot 4 + 4 \cdot 7 + 3 \cdot 6 + 2 \cdot 2 + 1 \cdot 1 = 20 + 28 + 18 + 4 + 1 = 71$.« -/
theorem primer2_vsota : (razpisi ocene).sum = 5 * 4 + 4 * 7 + 3 * 6 + 2 * 2 + 1 * 1 ∧
    (5 * 4 + 4 * 7 + 3 * 6 + 2 * 2 + 1 * 1 : ℝ) = 20 + 28 + 18 + 4 + 1 ∧ (20 + 28 + 18 + 4 + 1 : ℝ) = 71 := by
  rw [(obrazec_frekvence ocene).1]; norm_num [ocene]

/-- Primer 2: n = 4 + 7 + 6 + 2 + 1 = 20; vsota 5·4 + 4·7 + 3·6 + 2·2 + 1·1 = 20 + 28 + 18 + 4 + 1 = 71;
x̄ = 71/20 = 3,55 (računano na seznamu vseh 20 ocen).
trditev: MAT-OS-7/aritmeticna-sredina#primer-2
besedilo: »Delimo: $\bar{x} = \dfrac{71}{20} = 3{,}55$.« -/
theorem primer2 :
    sr (List.replicate 4 5 ++ List.replicate 7 4 ++ List.replicate 6 3 ++ List.replicate 2 2 ++
      List.replicate 1 1) = 355 / 100 ∧ 4 + 7 + 6 + 2 + 1 = 20 := by
  refine ⟨?_, by norm_num⟩
  calc sr (List.replicate 4 5 ++ List.replicate 7 4 ++ List.replicate 6 3 ++ List.replicate 2 2 ++
        List.replicate 1 1)
      = (5 * 4 + 4 * 7 + 3 * 6 + 2 * 2 + 1 * 1) / (4 + 7 + 6 + 2 + 1) := by
        simp only [sr, List.sum_append, List.sum_replicate, List.length_append, List.length_replicate,
          nsmul_eq_mul]
        norm_num
    _ = (20 + 28 + 18 + 4 + 1) / 20 := by norm_num
    _ = 71 / 20 := by norm_num
    _ = 355 / 100 := by norm_num

/-- Pomožno: vsota po dodanem podatku a je stara vsota + a.
pomozno -/
theorem vsota_snoc {n : ℕ} (x : Fin n → ℝ) (a : ℝ) :
    ∑ i, (Fin.snoc x a : Fin (n + 1) → ℝ) i = ∑ i, x i + a := by
  rw [Fin.sum_univ_castSucc]
  simp

/-- Povzetek: manjkajoči (dodani) podatek a, pri katerem je sredina n + 1 podatkov enaka m, je natanko m · (n + 1) minus
vsota znanih podatkov.
trditev: MAT-OS-7/aritmeticna-sredina#manjkajoci-podatek
besedilo: »Obratno: vsota podatkov $= \bar{x} \cdot n$; tako poiščeš manjkajoči podatek.« -/
theorem manjkajoci_podatek {n : ℕ} (x : Fin n → ℝ) (a m : ℝ) :
    ∑ i, (Fin.snoc x a : Fin (n + 1) → ℝ) i = M (Fin.snoc x a : Fin (n + 1) → ℝ) * (n + 1 : ℕ) ∧
      (M (Fin.snoc x a : Fin (n + 1) → ℝ) = m ↔ a = m * (n + 1) - ∑ i, x i) := by
  obtain ⟨h1, h2⟩ := vsota_obrazec (Nat.succ_ne_zero n) (Fin.snoc x a : Fin (n + 1) → ℝ) m
  refine ⟨h1, ?_⟩
  rw [h2, vsota_snoc]; push_cast
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 1: povprečje štirih testov je 78 natanko tedaj, ko je vsota točk 78 · 4 = 312.
trditev: MAT-OS-7/aritmeticna-sredina#primer3-prvi-stirje
besedilo: »Vsota točk na prvih štirih testih: $78 \cdot 4 = 312$, ker je sredina vsota, deljena s $4$.« -/
theorem primer3_prvi_stirje (x : Fin 4 → ℝ) : (M x = 78 ↔ ∑ i, x i = 78 * 4) ∧ (78 : ℝ) * 4 = 312 := by
  refine ⟨?_, by norm_num⟩
  rw [(vsota_obrazec (by norm_num) x 78).2]; norm_num

/-- Primer 3, korak 2: povprečje petih testov je 80 natanko tedaj, ko je vsota točk 80 · 5 = 400.
trditev: MAT-OS-7/aritmeticna-sredina#primer3-zeleno
besedilo: »Želena vsota po petih testih: $80 \cdot 5 = 400$, iz istega razloga.« -/
theorem primer3_zeleno (y : Fin 5 → ℝ) : (M y = 80 ↔ ∑ i, y i = 80 * 5) ∧ (80 : ℝ) * 5 = 400 := by
  refine ⟨?_, by norm_num⟩
  rw [(vsota_obrazec (by norm_num) y 80).2]; norm_num

/-- Primer 3 (računski koraki): 78·4 = 312, 80·5 = 400, x₅ = 400 − 312 = 88; preverimo (312 + 88)/5 = 400/5 = 80.
trditev: MAT-OS-7/aritmeticna-sredina#primer-3-koraki
besedilo: »Peti test mora prinesti razliko: $x_5 = 400 - 312 = 88$.« -/
theorem primer3_koraki :
    (78 : ℝ) * 4 = 312 ∧ (80 : ℝ) * 5 = 400 ∧ (400 : ℝ) - 312 = 88 ∧
      ((312 : ℝ) + 88) / 5 = 400 / 5 ∧ (400 : ℝ) / 5 = 80 := by
  norm_num

/-- Primer 3: Nika ima na štirih testih povprečno 78 točk; povprečje po petem testu je 80 natanko tedaj, ko na
petem testu doseže x₅ = 88 točk.
trditev: MAT-OS-7/aritmeticna-sredina#primer-3
besedilo: »Odgovor: Nika mora na petem testu doseči $88$ točk.« -/
theorem primer3 (x : Fin 4 → ℝ) (h : M x = 78) (x5 : ℝ) : M (Fin.snoc x x5 : Fin 5 → ℝ) = 80 ↔ x5 = 88 := by
  have hs : ∑ i, x i = 312 := by
    rw [vsota_je_sredina_krat_n (by norm_num) x, h]; norm_num
  rw [M, vsota_snoc, hs]
  push_cast
  constructor
  · intro h5; linarith
  · rintro rfl; norm_num

example := primer3 (fun _ => 78) (by simp [M]) 88

/-- Primer 3, korak 4 (preizkus): z 88 točkami na petem testu je povprečje (312 + 88)/5 = 400/5 = 80.
trditev: MAT-OS-7/aritmeticna-sredina#primer3-preizkus
besedilo: »Preverimo: $\dfrac{312 + 88}{5} = \dfrac{400}{5} = 80$.« -/
theorem primer3_preizkus (x : Fin 4 → ℝ) (h : M x = 78) :
    M (Fin.snoc x 88 : Fin 5 → ℝ) = (312 + 88) / 5 ∧ ((312 : ℝ) + 88) / 5 = 400 / 5 ∧ (400 : ℝ) / 5 = 80 := by
  have hs := (primer3_prvi_stirje x).1.1 h
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [M, vsota_snoc, hs]; norm_num

example := primer3_preizkus (fun _ => 78) (by simp [M])

/-- Primer 4 (obrazec): ko podatek xᵢ zamenja b, je nova sredina nova vsota x̄ · n − xᵢ + b, deljena z n (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#nova-sredina
besedilo: »vsota podatkov $= \bar{x} \cdot n$, nato $\bar{x}_\text{nova} = \dfrac{\text{nova vsota}}{n}$« -/
theorem nova_sredina {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (i : Fin n) (b : ℝ) :
    ∑ j, x j = M x * n ∧ M (Function.update x i b) = (∑ j, Function.update x i b j) / n ∧
      M (Function.update x i b) = (M x * n - x i + b) / n := by
  refine ⟨vsota_je_sredina_krat_n hn x, rfl, ?_⟩
  rw [← vsota_je_sredina_krat_n hn x, ← vsota_zamenjava, M]

example := nova_sredina (n := 5) (by norm_num) (![178, 188, 188, 188, 188]) 0 193

/-- Primer 4, korak 1: povprečna višina petih igralcev je 186 cm natanko tedaj, ko je vsota višin 186 · 5 = 930 cm.
trditev: MAT-OS-7/aritmeticna-sredina#primer4-vsota-prej
besedilo: »Vsota višin prej: $186\,\text{cm} \cdot 5 = 930\,\text{cm}$.« -/
theorem primer4_vsota_prej (x : Fin 5 → ℝ) : (M x = 186 ↔ ∑ i, x i = 186 * 5) ∧ (186 : ℝ) * 5 = 930 := by
  refine ⟨?_, by norm_num⟩
  rw [(vsota_obrazec (by norm_num) x 186).2]; norm_num

/-- Primer 4, korak 2: po zamenjavi igralca s 178 cm z igralcem s 193 cm je vsota višin 930 − 178 + 193 = 945 cm.
trditev: MAT-OS-7/aritmeticna-sredina#primer4-nova-vsota
besedilo: »Nova vsota: $930\,\text{cm} - 178\,\text{cm} + 193\,\text{cm} = 945\,\text{cm}$, ker en igralec odide in drugi pride.« -/
theorem primer4_nova_vsota (x : Fin 5 → ℝ) (i : Fin 5) (h : M x = 186) (hi : x i = 178) :
    ∑ j, Function.update x i 193 j = 930 - 178 + 193 ∧ (930 : ℝ) - 178 + 193 = 945 := by
  refine ⟨?_, by norm_num⟩
  rw [vsota_zamenjava, (primer4_vsota_prej x).1.1 h, hi]; norm_num

example := primer4_nova_vsota (fun j => if j = 0 then 178 else 188) 0
  (by rw [M, Fin.sum_univ_five]; norm_num) (by simp)

/-- Primer 4: povprečje 5 košarkarjev je 186 cm; igralca s 178 cm zamenja igralec s 193 cm: vsota prej
186·5 = 930, nova vsota 930 − 178 + 193 = 945, nova sredina 945/5 = 189 cm.
trditev: MAT-OS-7/aritmeticna-sredina#primer-4
besedilo: »$\bar{x}_\text{nova} = \dfrac{945\,\text{cm}}{5} = 189\,\text{cm}$.« -/
theorem primer4 (x : Fin 5 → ℝ) (i : Fin 5) (h : M x = 186) (hi : x i = 178) :
    M (Function.update x i 193) = 189 := by
  have hs : ∑ j, x j = 186 * 5 := by
    rw [vsota_je_sredina_krat_n (by norm_num) x, h]; norm_num
  calc M (Function.update x i 193) = (∑ j, x j - x i + 193) / 5 := by rw [M, vsota_zamenjava]; norm_num
    _ = (930 - 178 + 193) / 5 := by rw [hs, hi]; norm_num
    _ = 945 / 5 := by norm_num
    _ = 189 := by norm_num

example := primer4 (fun j => if j = 0 then 178 else 188) 0 (by rw [M, Fin.sum_univ_five]; norm_num) (by simp)

/-- Primer 4 (premisli): novi igralec je za 193 − 178 = 15 cm višji, 15/5 = 3, povprečje je višje za 3 cm.
trditev: MAT-OS-7/aritmeticna-sredina#primer-4-razlika
besedilo: »Novi igralec je za $15\,\text{cm}$ višji, razlika se razdeli med $5$ igralcev, zato je povprečje višje za $3\,\text{cm}$.« -/
theorem primer4_razlika : (193 : ℝ) - 178 = 15 ∧ (15 : ℝ) / 5 = 3 ∧ (189 : ℝ) - 186 = 3 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1: podatki 4, 0, 5, 3: ničla je podatek, sredina je 12 : 4 = 3, ne 12 : 3 = 4.
trditev: MAT-OS-7/aritmeticna-sredina#napaka-nicla
besedilo: »Ničla je pravi podatek (npr. tekma brez gola). Popravek: $12 : 4 = 3$.« -/
theorem napaka_nicla : sr [4, 0, 5, 3] = 3 ∧ (12 : ℝ) / 4 = 3 ∧ (12 : ℝ) / 3 = 4 ∧ (4 : ℝ) ≠ 3 := by
  norm_num [sr]

/-- Pogoste napake 2: seštevanje le različnih vrednosti da (5 + 4 + 3 + 2 + 1) : 5 = 3, kar ni prava sredina 3,55
iz Primera 2.
trditev: MAT-OS-7/aritmeticna-sredina#napaka-tabela
besedilo: »Učenec izračuna $(5 + 4 + 3 + 2 + 1) : 5 = 3$ in pozabi, koliko učencev ima posamezno oceno.« -/
theorem napaka_tabela : ((5 : ℝ) + 4 + 3 + 2 + 1) / 5 = 3 ∧ (3 : ℝ) ≠ 355 / 100 := by norm_num

/-- Pogoste napake 3 in kviz 2: družine z 1, 2, 1, 2 in 2 otrokoma imajo skupaj 8 otrok, 8 : 5 = 1,6, čeprav
nobena družina nima 1,6 otroka (sredina je lahko decimalna).
trditev: MAT-OS-7/aritmeticna-sredina#druzine
besedilo: »Povprečno število otrok v družini je lahko $1{,}6$, čeprav nobena družina nima $1{,}6$ otroka.« -/
theorem druzine : sr [1, 2, 1, 2, 2] = 16 / 10 ∧ (1 + 2 + 1 + 2 + 2 : ℝ) = 8 ∧
    (16 / 10 : ℝ) ∉ [1, 2, 1, 2, 2] := by
  norm_num [sr]

/-- Pogoste napake 4 in kviz 5: po dveh testih s povprečjem 70 in tretjem testu s 85 točkami je novo povprečje
natanko 75: vsota 70·2 = 140, nova vsota 140 + 85 = 225, 225 : 3 = 75; (70 + 85) : 2 = 77,5 je napačno.
trditev: MAT-OS-7/aritmeticna-sredina#povprecje-povprecij
besedilo: »A $70$ predstavlja dva testa. Popravek: $(140 + 85) : 3 = 75$.« -/
theorem povprecje_povprecij (x : Fin 2 → ℝ) (h : M x = 70) :
    M (Fin.snoc x 85 : Fin 3 → ℝ) = 75 ∧ ((70 : ℝ) + 85) / 2 = 775 / 10 ∧ (775 / 10 : ℝ) ≠ 75 := by
  have hs : ∑ i, x i = 70 * 2 := by
    rw [vsota_je_sredina_krat_n (by norm_num) x, h]; norm_num
  refine ⟨?_, by norm_num, by norm_num⟩
  calc M (Fin.snoc x 85 : Fin 3 → ℝ) = (∑ i, x i + 85) / 3 := by rw [M, vsota_snoc]; norm_num
    _ = (140 + 85) / 3 := by rw [hs]; norm_num
    _ = 225 / 3 := by norm_num
    _ = 75 := by norm_num

example := povprecje_povprecij (fun _ => 70) (by simp [M])

/-- Pogoste napake 5: pri podatkih 2, 9, 4 na sredini seznama stoji 9, sredina pa je 15 : 3 = 5.
trditev: MAT-OS-7/aritmeticna-sredina#napaka-sredina-seznama
besedilo: »Pri podatkih $2$, $9$, $4$ na sredini stoji $9$, sredina pa je $15 : 3 = 5$.« -/
theorem napaka_sredina_seznama : sr [2, 9, 4] = 5 ∧ [2, 9, 4].getD 1 0 = (9 : ℝ) ∧ (2 + 9 + 4 : ℝ) / 3 = 5 ∧
    (9 : ℝ) ≠ 5 := by
  norm_num [sr]

/-! ## Drugače -/

/-- Na sliki: pri črti na višini 5 je odrezanega 2 + 3 = 5, lukenj 2 + 1 + 2 = 5; pri črti na 6 je odrezanega
1 + 2 = 3 manj kot lukenj 3 + 2 + 3 = 8, pri 4 odrezanega 3 + 4 = 7 več kot lukenj 1 + 1 = 2.
trditev: MAT-OS-7/aritmeticna-sredina#plastelin
besedilo: »Odrezanega je natanko toliko, kolikor je lukenj.« -/
theorem plastelin :
    ((7 : ℝ) - 5) + (8 - 5) = 5 ∧ ((5 : ℝ) - 3) + (5 - 4) + (5 - 3) = 5 ∧
      ((7 : ℝ) - 6) + (8 - 6) = 3 ∧ ((6 : ℝ) - 3) + (6 - 4) + (6 - 3) = 8 ∧ (3 : ℝ) < 8 ∧
      ((7 : ℝ) - 4) + (8 - 4) = 7 ∧ ((4 : ℝ) - 3) + (4 - 3) = 2 ∧ (2 : ℝ) < 7 := by
  norm_num

/-- Na sliki (splošno): odrezano minus luknje pri črti na višini c je ∑ (xᵢ − c) = n(x̄ − c); to je 0 natanko
pri c = x̄, pri c > x̄ je lukenj več, pri c < x̄ odrezanega več (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#crta-na-visini
besedilo: »Če bi črto postavil na $6$, bi bilo lukenj več kot odrezanega, pri $4$ pa obratno.« -/
theorem crta_na_visini {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    (∑ i, (x i - c) = 0 ↔ c = M x) ∧ (∑ i, (x i - c) < 0 ↔ M x < c) ∧ (0 < ∑ i, (x i - c) ↔ c < M x) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  rw [vsota_odmikov_od hn]
  refine ⟨⟨fun h => ?_, fun h => by rw [h, sub_self, mul_zero]⟩, ⟨fun h => ?_, fun h => ?_⟩,
    ⟨fun h => ?_, fun h => ?_⟩⟩
  · rcases mul_eq_zero.mp h with h0 | h0
    · linarith
    · linarith
  · by_contra hc; have hc' := not_lt.mp hc; nlinarith
  · nlinarith
  · by_contra hc; have hc' := not_lt.mp hc; nlinarith
  · nlinarith

example := crta_na_visini (n := 5) (by norm_num) ![3, 7, 4, 8, 3] 6

/-- Iz vsakdanjega življenja: štirje zneski 9, 6, 12 in 5 € so skupaj 32 €, enak delež vsakega je 32 : 4 = 8 €.
trditev: MAT-OS-7/aritmeticna-sredina#pica-delez
besedilo: »Ana $9$ €, Bor $6$ €, Cene $12$ € in Dana $5$ €. Skupaj $32$ €. Pošteno bi bilo, da vsak plača enako, torej $32 : 4 = 8$ €.« -/
theorem pica_delez : ([9, 6, 12, 5] : List ℝ).sum = 32 ∧ ([9, 6, 12, 5] : List ℝ).length = 4 ∧
    sr [9, 6, 12, 5] = 32 / 4 ∧ (32 : ℝ) / 4 = 8 := by
  norm_num [sr]

/-- Iz vsakdanjega življenja: 9 + 6 + 12 + 5 = 32 €, 32 : 4 = 8 €; odmiki +1, −2, +4, −3; preplačanega
1 + 4 = 5 €, premalo plačanega 2 + 3 = 5 €; Bor in Dana dasta 2 + 3 = 5 €, Ana dobi 1 €, Cene 4 €, nato je vsak
plačal 8 €: 9 − 1 = 6 + 2 = 12 − 4 = 5 + 3 = 8.
trditev: MAT-OS-7/aritmeticna-sredina#pica
besedilo: »Preplačanega je $1 + 4 = 5$ €, premalo plačanega pa $2 + 3 = 5$ €.« -/
theorem pica :
    sr [9, 6, 12, 5] = 8 ∧ (9 : ℝ) + 6 + 12 + 5 = 32 ∧ (32 : ℝ) / 4 = 8 ∧
      (9 : ℝ) - 8 = 1 ∧ (6 : ℝ) - 8 = -2 ∧ (12 : ℝ) - 8 = 4 ∧ (5 : ℝ) - 8 = -3 ∧
      (1 : ℝ) + 4 = 5 ∧ (2 : ℝ) + 3 = 5 ∧
      (9 : ℝ) - 1 = 8 ∧ (6 : ℝ) + 2 = 8 ∧ (12 : ℝ) - 4 = 8 ∧ (5 : ℝ) + 3 = 8 := by
  norm_num [sr]

/-- Korak za korakom: mase štirih jabolk v gramih. -/
def jabolka : List ℝ := [152, 148, 160, 140]

/-- Korak za korakom, način A, korak 1: vsota mas je 600 g.
trditev: MAT-OS-7/aritmeticna-sredina#jabolka-vsota
besedilo: »Seštej: $152 + 148 + 160 + 140 = 600$.« -/
theorem jabolka_vsota : jabolka.sum = 152 + 148 + 160 + 140 ∧ (152 + 148 + 160 + 140 : ℝ) = 600 := by
  norm_num [jabolka]

/-- Korak za korakom, način A, korak 2: podatki so 4.
trditev: MAT-OS-7/aritmeticna-sredina#jabolka-stevilo
besedilo: »Preštej podatke: $n = 4$.« -/
theorem jabolka_stevilo : jabolka.length = 4 := by simp [jabolka]

/-- Korak za korakom, način A: 152 + 148 + 160 + 140 = 600, n = 4, 600 : 4 = 150 g.
trditev: MAT-OS-7/aritmeticna-sredina#jabolka-a
besedilo: »Deli: $600 : 4 = 150$. Povprečna masa je $150\,\text{g}$.« -/
theorem jabolka_A : sr [152, 148, 160, 140] = 150 := by
  calc sr [152, 148, 160, 140] = 600 / 4 := by norm_num [sr]
    _ = 150 := by norm_num

/-- Korak za korakom, način B (splošno): x̄ = c + (vsota odmikov od c)/n za vsako ugibano vrednost c (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#sredina-z-ugibanjem
besedilo: »Prištej k ugibani vrednosti: $150 + 0 = 150\,\text{g}$.« -/
theorem sredina_z_ugibanjem {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    M x = c + (∑ i, (x i - c)) / n := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [vsota_odmikov_od hn, mul_div_cancel_left₀ _ hn']
  ring

example := sredina_z_ugibanjem (n := 4) (by norm_num) ![152, 148, 160, 140] 145

/-- Korak za korakom, način B: ugib 150, odmiki +2, −2, +10, −10, vsota 0, 0 : 4 = 0, 150 + 0 = 150; ugib 145,
odmiki +7, +3, +15, −5, vsota 20, 20 : 4 = 5, 145 + 5 = 150.
trditev: MAT-OS-7/aritmeticna-sredina#jabolka-b
besedilo: »bi bili odmiki $+7$, $+3$, $+15$, $-5$, vsota $20$, deljeno s $4$ je $5$, in $145 + 5 = 150$.« -/
theorem jabolka_B :
    (152 : ℝ) - 150 = 2 ∧ (148 : ℝ) - 150 = -2 ∧ (160 : ℝ) - 150 = 10 ∧ (140 : ℝ) - 150 = -10 ∧
      (2 : ℝ) + (-2) + 10 + (-10) = 0 ∧ (0 : ℝ) / 4 = 0 ∧ (150 : ℝ) + 0 = 150 ∧
      (152 : ℝ) - 145 = 7 ∧ (148 : ℝ) - 145 = 3 ∧ (160 : ℝ) - 145 = 15 ∧ (140 : ℝ) - 145 = -5 ∧
      (7 : ℝ) + 3 + 15 + (-5) = 20 ∧ (20 : ℝ) / 4 = 5 ∧ (145 : ℝ) + 5 = 150 := by
  norm_num

/-- Bolj natančno: če vsakemu podatku prišteješ k, se sredina poveča za k (n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#pristej-vsem
besedilo: »Če vsakemu podatku prišteješ isto število $k$, se sredina poveča za $k$.« -/
theorem pristej_vsem {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (k : ℝ) : M (fun i => x i + k) = M x + k := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  simp only [M, sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [add_div, mul_div_cancel_left₀ _ hn']

example := pristej_vsem (n := 3) (by norm_num) ![2, 4, 9] 1

/-- Bolj natančno (pomožno): po dodanem podatku a je nova sredina x̄ + (a − x̄)/(n + 1) (n ≠ 0).
pomozno -/
theorem dodan_podatek {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (a : ℝ) :
    M (Fin.snoc x a : Fin (n + 1) → ℝ) = M x + (a - M x) / (n + 1) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  have hp : (n : ℝ) + 1 ≠ 0 := by positivity
  rw [M, M, vsota_snoc]
  push_cast
  field_simp
  ring

/-- Bolj natančno in kviz 3: dodan podatek, enak sredini, sredine ne spremeni; večji od sredine jo poveča,
manjši zmanjša (vse kot ↔, n ≠ 0).
trditev: MAT-OS-7/aritmeticna-sredina#dodan-podatek-vpliv
besedilo: »Če dodaš podatek, večji od sredine, se sredina poveča; če manjši, se zmanjša.« -/
theorem dodan_podatek_vpliv {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (a : ℝ) :
    (M (Fin.snoc x a : Fin (n + 1) → ℝ) = M x ↔ a = M x) ∧
      (M x < M (Fin.snoc x a : Fin (n + 1) → ℝ) ↔ M x < a) ∧
      (M (Fin.snoc x a : Fin (n + 1) → ℝ) < M x ↔ a < M x) := by
  have hp : (0 : ℝ) < n + 1 := by positivity
  rw [dodan_podatek hn]
  refine ⟨⟨fun h => ?_, fun h => by rw [h, sub_self, zero_div, add_zero]⟩, ⟨fun h => ?_, fun h => ?_⟩,
    ⟨fun h => ?_, fun h => ?_⟩⟩
  · have h0 : (a - M x) / (n + 1) = 0 := by linarith
    rcases div_eq_zero_iff.mp h0 with h1 | h1
    · linarith
    · linarith
  · have h0 : 0 < (a - M x) / (n + 1) := by linarith
    rw [lt_div_iff₀ hp] at h0; linarith
  · have h0 : 0 < (a - M x) / (n + 1) := div_pos (by linarith) hp
    linarith
  · have h0 : (a - M x) / (n + 1) < 0 := by linarith
    rw [div_lt_iff₀ hp] at h0; linarith
  · have h0 : (a - M x) / (n + 1) < 0 := div_neg_of_neg_of_pos (by linarith) hp
    linarith

example := dodan_podatek_vpliv (n := 3) (by norm_num) ![2, 4, 9] 7

/-! ## Preveri se -/

/-- Kviz 1: sredina je vsota vseh podatkov, deljena s številom podatkov (definicija `sr`); vrstni red v seznamu ni
pomemben (premešan seznam ima isto sredino).
trditev: MAT-OS-7/aritmeticna-sredina#kviz-1-vrstni-red
besedilo: »Položaj v seznamu ni pomemben; seznam lahko zapišeš v poljubnem vrstnem redu.« -/
theorem kviz1_vrstni_red (l l' : List ℝ) (h : l.Perm l') : sr l = sr l' := by
  rw [sr, sr, h.sum_eq, h.length_eq]

example := kviz1_vrstni_red [2, 4, 9] [4, 2, 9] (List.Perm.swap 4 2 [9])

/-- Kviz 1 (napačna odgovora): pri 2, 4, 9 je (najmanjši + največji)/2 = 5,5 in podatek na sredini 4, sredina pa 5.
trditev: MAT-OS-7/aritmeticna-sredina#kviz-1-napacni
besedilo: »Tako upoštevaš le dva podatka. Sredina mora upoštevati vse podatke.« -/
theorem kviz1_napacni : ((2 : ℝ) + 9) / 2 = 55 / 10 ∧ (55 / 10 : ℝ) ≠ sr [2, 4, 9] ∧ (4 : ℝ) ≠ sr [2, 4, 9] := by
  norm_num [sr]

/-- Kviz 2: družine z 1, 2, 1, 2 in 2 otrokoma imajo skupaj 8 otrok; povprečje je 8 : 5 = 1,6.
trditev: MAT-OS-7/aritmeticna-sredina#kviz-2
besedilo: »Npr. družine z $1$, $2$, $1$, $2$ in $2$ otrokoma imajo skupaj $8$ otrok, $8 : 5 = 1{,}6$.« -/
theorem kviz2 : ([1, 2, 1, 2, 2] : List ℝ).sum = 8 ∧ ([1, 2, 1, 2, 2] : List ℝ).length = 5 ∧
    sr [1, 2, 1, 2, 2] = 8 / 5 ∧ (8 : ℝ) / 5 = 1.6 := by
  norm_num [sr]

/-- Kviz 3, številsko: podatkom 2, 4, 9 (sredina 5) dodamo 7 > 5; nova sredina 22/4 = 5,5 je večja.
pomozno – lekcija pri kvizu 3 ne navaja števil; splošno pravilo je `dodan_podatek_vpliv` -/
theorem kviz3_primer : sr [2, 4, 9, 7] = 55 / 10 ∧ sr [2, 4, 9] < sr [2, 4, 9, 7] := by
  norm_num [sr]

/-- Kviz 4: 0·3 + 1·4 + 2·2 + 3·1 = 11 golov na 10 tekmah, 11 : 10 = 1,1 (na seznamu vseh 10 tekem); napačno sta
(0 + 1 + 2 + 3) : 4 = 1,5 in 11 : 7 ≈ 1,6 (tekme brez gola izpuščene).
trditev: MAT-OS-7/aritmeticna-sredina#kviz-4
besedilo: »Vsota golov: $0 \cdot 3 + 1 \cdot 4 + 2 \cdot 2 + 3 \cdot 1 = 11$, tekem je $10$, zato $11 : 10 = 1{,}1$.« -/
theorem kviz4 :
    sr (List.replicate 3 0 ++ List.replicate 4 1 ++ List.replicate 2 2 ++ List.replicate 1 3) = 11 / 10 ∧
      (0 * 3 + 1 * 4 + 2 * 2 + 3 * 1 : ℝ) = 11 ∧ ((0 : ℝ) + 1 + 2 + 3) / 4 = 15 / 10 ∧
      |(11 : ℝ) / 7 - 16 / 10| < 5 / 100 ∧ (15 / 10 : ℝ) ≠ 11 / 10 ∧ (11 / 7 : ℝ) ≠ 11 / 10 := by
  refine ⟨?_, by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  · simp only [sr, List.sum_append, List.sum_replicate, List.length_append, List.length_replicate,
      nsmul_eq_mul]
    norm_num
  · rw [abs_lt]; constructor <;> norm_num

/-- Kviz 5: povprečje dveh testov je 70 natanko tedaj, ko je vsota 70 · 2 = 140; posamezni točki nista določeni (70 in 70
ali 60 in 80), novo povprečje s tretjim testom a pa je pri vseh isto, (140 + a)/3.
trditev: MAT-OS-7/aritmeticna-sredina#kviz-5-vsota
besedilo: »Posameznih točk ne potrebuješ: iz povprečja dobiš vsoto, $70 \cdot 2 = 140$.« -/
theorem kviz5_vsota (x : Fin 2 → ℝ) (a : ℝ) : (M x = 70 ↔ ∑ i, x i = 70 * 2) ∧ (70 : ℝ) * 2 = 140 ∧
    M ![70, 70] = 70 ∧ M ![60, 80] = 70 ∧
    (∑ i, x i = 140 ↔ M (Fin.snoc x a : Fin 3 → ℝ) = (140 + a) / 3) := by
  refine ⟨?_, by norm_num, by norm_num [M], by norm_num [M], ?_⟩
  · rw [(vsota_obrazec (by norm_num) x 70).2]; norm_num
  · rw [M, vsota_snoc]; push_cast
    constructor <;> intro h
    · rw [h]
    · linarith

/-- Kviz 5: dva testa s povprečjem 70 in tretji s 85 točkami: vsota 70 · 2 = 140, nova vsota 140 + 85 = 225, novo
povprečje 225 : 3 = 75.
trditev: MAT-OS-7/aritmeticna-sredina#kviz-5
besedilo: »Vsota prvih dveh testov je $70 \cdot 2 = 140$; nova vsota $140 + 85 = 225$; $225 : 3 = 75$.« -/
theorem kviz5 (x : Fin 2 → ℝ) (h : M x = 70) :
    ∑ i, x i = 70 * 2 ∧ (70 : ℝ) * 2 = 140 ∧ ∑ i, (Fin.snoc x 85 : Fin 3 → ℝ) i = 140 + 85 ∧
      (140 : ℝ) + 85 = 225 ∧ M (Fin.snoc x 85 : Fin 3 → ℝ) = 225 / 3 ∧ (225 : ℝ) / 3 = 75 := by
  have hs := (kviz5_vsota x 85).1.1 h
  have hs' : ∑ i, (Fin.snoc x 85 : Fin 3 → ℝ) i = 140 + 85 := by rw [vsota_snoc, hs]; norm_num
  exact ⟨hs, by norm_num, hs', by norm_num, by rw [M, hs']; norm_num, by norm_num⟩

example := kviz5 (fun _ => 70) (by simp [M])

end Evklid.Lekcije.MAT_OS_7.AritmeticnaSredina
