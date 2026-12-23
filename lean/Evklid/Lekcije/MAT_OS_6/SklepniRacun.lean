/-
vir: content/lessons/MAT-OS-6/sklepni-racun.md
sha256: 6a41aa534f547cdf62a3e21160de44edf59d19e39db77e7389e4f2cd5e6dcb5f
Model: dve vrsti nalog. »Več kosov, višja cena«: vsak kos stane isto, c, zato n kosov stane n · c; podatek »n kosov stane S«
je enačba n · c = S. »Stalni znesek«: znesek si n ljudi razdeli enakomerno, vsak plača d, podatek je n · d = S, pri k
ljudeh pa k · e = S. Rešitev naloge je izrek, da podatki natanko določajo iskano število (↔ ali sklep iz podatkov). Cene
in mase so realna števila, € in kg sta izpuščena. Deljenje »a : b« je a / b; pogoj števila kosov ≠ 0 je zapisan.
Ni v Leanu: zgodovina (Fibonacci, Benetke) in zgodbe kot besedilo; predpostavka, da vsi kosi stanejo enako in da se cena
najema ne spremeni, je podatek naloge; simulacija; navodila (»pred računom se vprašaj«); vprašanja in možnosti kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.SklepniRacun

/-! ## Splošna pravila -/

/-- Povzetek (več kosov, višja cena): iz n · c = S (n ≠ 0) dobimo ceno kosa c = S : n in ceno k kosov k · (S : n).
trditev: MAT-OS-6/sklepni-racun#najprej-delimo
besedilo: »Če se z več kosi poveča tudi cena: najprej delimo (cena enega kosa), nato množimo.« -/
theorem najprej_delimo {n c S : ℝ} (hn : n ≠ 0) (h : n * c = S) (k : ℝ) : c = S / n ∧ k * c = k * (S / n) := by
  have hc : c = S / n := by rw [eq_div_iff hn, mul_comm]; exact h
  exact ⟨hc, by rw [← hc]⟩

example := najprej_delimo (n := 3) (c := 1.5) (S := 4.5) (by norm_num) (by norm_num) 5

/-- Povzetek (stalni znesek): cel znesek je n · d; k ljudi (k ≠ 0) plača vsak e = (n · d) : k.
trditev: MAT-OS-6/sklepni-racun#najprej-mnozimo
besedilo: »Če si stalni znesek deli več ljudi: najprej množimo (cel znesek), nato delimo.« -/
theorem najprej_mnozimo {k : ℝ} (hk : k ≠ 0) (n d e : ℝ) : k * e = n * d ↔ e = n * d / k := by
  rw [eq_div_iff hk, mul_comm]

example := najprej_mnozimo (k := 6) (by norm_num) 4 9 6

/-- Razlaga in Povzetek: če obe strani vrstice (n, S) pomnožimo ali delimo z istim k ≠ 0, dobimo enakovredno vrstico: nova je
pravilna natanko tedaj, ko je pravilna prvotna (pri množenju z 0 bi se podatek izgubil).
trditev: MAT-OS-6/sklepni-racun#obe-strani
besedilo: »Kar naredimo z eno stranjo vrstice, naredimo tudi z drugo.« -/
theorem obe_strani (n c S : ℝ) {k : ℝ} (hk : k ≠ 0) :
    (n * c = S ↔ (n * k) * c = S * k) ∧ (n * c = S ↔ (n / k) * c = S / k) := by
  constructor
  · rw [mul_right_comm, mul_left_inj' hk]
  · rw [div_mul_eq_mul_div, div_left_inj₀ hk]

example := obe_strani 3 1.5 4.5 (k := 3) (by norm_num)

/-- Pogoste napake: cena se poveča tolikokrat, kolikokrat se poveča število kosov (k-krat kosov, k-krat cena); za
toliko (m ≠ 0 kosov več, m evrov več) se poveča natanko tedaj, ko kos stane 1 evro.
trditev: MAT-OS-6/sklepni-racun#tolikokrat
besedilo: »Tako sklepaš, kot da vsak kos stane natanko en evro. Cena se poveča *tolikokrat*, kolikokrat se poveča število kosov, ne *za toliko*.« -/
theorem tolikokrat (n c k : ℝ) {m : ℝ} (hm : m ≠ 0) :
    (k * n) * c = k * (n * c) ∧ ((n + m) * c = n * c + m ↔ c = 1) := by
  refine ⟨by ring, fun h => ?_, fun h => by rw [h]; ring⟩
  have h0 : m * (c - 1) = 0 := by linear_combination h
  linarith [(mul_eq_zero.mp h0).resolve_left hm]

example := tolikokrat 3 1.5 2 (m := 2) (by norm_num)

/-- Razlaga (pred računom): pri stalni ceni kosa c > 0 več kosov stane več; pri stalnem znesku S > 0 več ljudi pomeni manjši
delež (0 < n < k).
trditev: MAT-OS-6/sklepni-racun#vec-ali-manj
besedilo: »Več ljudi pomeni manjši delež za vsakega.« -/
theorem vec_ali_manj {n k c S : ℝ} (hn : 0 < n) (hk : n < k) (hc : 0 < c) (hS : 0 < S) :
    n * c < k * c ∧ S / k < S / n :=
  ⟨mul_lt_mul_of_pos_right hk hc, div_lt_div_of_pos_left hS hn hk⟩

example := vec_ali_manj (n := 4) (k := 6) (c := 1.5) (S := 36) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga: zvezki in darilo -/

/-- Razlaga (premisli): po Mojčinem pravilu (evro za vsak dodatni zvezek) bi 6 zvezkov stalo 4,50 + 3 = 7,50, dva paketa pa
staneta 2 · 4,50 = 9; ceni nista enaki, pravilna je 9.
trditev: MAT-OS-6/sklepni-racun#mojca-sest
besedilo: »Po Mojčinem pravilu bi šest zvezkov stalo $4{,}50 + 3 = 7{,}50$ €. Dva paketa po tri zvezke pa staneta $2 \cdot 4{,}50 = 9$ €. Isti nakup ne more imeti dveh cen, zato je pravilo napačno. Pravilna cena je $9$ €.« -/
theorem mojca_sest {c : ℝ} (h : 3 * c = 4.50) :
    (4.50 : ℝ) + 3 = 7.50 ∧ (2 : ℝ) * 4.50 = 9 ∧ (7.50 : ℝ) ≠ 9 ∧ 6 * c = 9 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by linarith⟩

example := mojca_sest (c := 1.5) (by norm_num)

/-- Razlaga (Mojčino pravilo ne velja): cena c, pri kateri 3 zvezki stanejo 4,50 in vsak dodatni zvezek doda 1, ne obstaja.
pomozno -/
theorem mojca_napacno : ¬ ∃ c : ℝ, 3 * c = 4.50 ∧ c = 1 := by
  rintro ⟨c, h1, rfl⟩; norm_num at h1

/-- Razlaga (sklep na enoto): 3 zvezki stanejo 4,50 natanko tedaj, ko en stane 4,50 : 3 = 1,5; pet jih stane
5 · 1,5 = 7,5, več kot Mojčinih 6,50.
trditev: MAT-OS-6/sklepni-racun#sklep-na-enoto
besedilo: »Tri zvezke plačamo $4{,}50$ €, zato en stane $4{,}50 : 3 = 1{,}5$ €. Pet zvezkov stane petkrat toliko: $5 \cdot 1{,}5 = 7{,}5$ €. Mojca bi torej plačala premalo.« -/
theorem sklep_na_enoto (c : ℝ) :
    (3 * c = 4.50 ↔ c = 4.50 / 3) ∧ (4.50 : ℝ) / 3 = 1.5 ∧ (5 : ℝ) * 1.5 = 7.5 ∧ (3 * c = 4.50 ↔ 5 * c = 7.5) ∧
      (6.50 : ℝ) < 7.5 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Tabela, 2. vrstica: 3 : 3 = 1, 4,50 : 3 = 1,50.
trditev: MAT-OS-6/sklepni-racun#tabela-enota
besedilo: »| 1 | 1,50 | obe strani delimo s 3 |« -/
theorem tabela_enota : (3 : ℝ) / 3 = 1 ∧ (4.50 : ℝ) / 3 = 1.50 := by norm_num

/-- Tabela, 3. vrstica: 1 · 5 = 5, 1,50 · 5 = 7,50.
trditev: MAT-OS-6/sklepni-racun#tabela-pet
besedilo: »| 5 | 7,50 | obe strani pomnožimo s 5 |« -/
theorem tabela_pet : (1 : ℝ) * 5 = 5 ∧ (1.50 : ℝ) * 5 = 7.50 := by norm_num

/-- Bližnjica: šest je dvakrat tri, zato je cena dvakrat 4,50, torej 9.
trditev: MAT-OS-6/sklepni-racun#bliznjica
besedilo: »Šest je dvakrat tri, zato je cena dvakrat $4{,}50$ €, torej $9$ €.« -/
theorem bliznjica {c : ℝ} (h : 3 * c = 4.50) :
    (6 : ℝ) = 2 * 3 ∧ 6 * c = 2 * (3 * c) ∧ 6 * c = 2 * 4.50 ∧ (2 : ℝ) * 4.50 = 9 := by
  refine ⟨by norm_num, by ring, by linarith, by norm_num⟩

example := bliznjica (c := 1.5) (by norm_num)

/-- Razlaga (simulacija): če se število kilogramov podvoji (z 2 na 4), se cena podvoji, cena za 1 kg ostane enaka.
trditev: MAT-OS-6/sklepni-racun#podvojitev
besedilo: »Opazuj tabelo pod grafom: cena se podvoji, cena za 1 kg pa ostane enaka.« -/
theorem podvojitev {n : ℝ} (hn : n ≠ 0) (c : ℝ) :
    (2 * n) * c = 2 * (n * c) ∧ ((2 * n) * c) / (2 * n) = (n * c) / n ∧ (4 : ℝ) = 2 * 2 := by
  refine ⟨by ring, ?_, by norm_num⟩
  field_simp

example := podvojitev (n := 2) (by norm_num) 1.4

/-- Druga past: darilo za 36 € delijo 4 (36 : 4 = 9), nato 6 prijateljev; delež je natanko 36 : 6 = 6, manj kot 9.
trditev: MAT-OS-6/sklepni-racun#darilo
besedilo: »Zdaj ga deli šest ljudi, zato vsak plača $36 : 6 = 6$ €. Več ljudi pomeni manjši delež za vsakega.« -/
theorem darilo (e : ℝ) : (6 * e = 36 ↔ e = 36 / 6) ∧ (36 : ℝ) / 6 = 6 ∧ (36 : ℝ) / 4 = 9 ∧ (6 : ℝ) < 9 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩

/-- Druga past: en sam človek bi plačal celo ceno darila, 4 · 9 = 36 (1 · e = 4 · 9 ↔ e = 36).
trditev: MAT-OS-6/sklepni-racun#darilo-en-sam
besedilo: »Pri takih nalogah je »sklep na enoto« drugačen: ugotovimo, koliko bi plačal **en sam** človek. To je cela cena darila, $4 \cdot 9 = 36$ €.« -/
theorem darilo_en_sam (e : ℝ) : (1 * e = 4 * 9 ↔ e = 36) ∧ (4 : ℝ) * 9 = 36 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Razlaga (premisli): 12 prijateljev plača vsak 36 : 12 = 3, manj kot 6.
trditev: MAT-OS-6/sklepni-racun#darilo-dvanajst
besedilo: »Manj, ker je ljudi več kot šest, darilo pa stane enako. Vsak plača $36 : 12 = 3$ €.« -/
theorem darilo_dvanajst (e : ℝ) :
    (12 * e = 36 ↔ e = 36 / 12) ∧ (36 : ℝ) / 12 = 3 ∧ (3 : ℝ) < 6 ∧ (6 : ℝ) < 12 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1, korak 2: 4 čokolade stanejo 6 natanko tedaj, ko ena stane 6 : 4 = 1,5.
trditev: MAT-OS-6/sklepni-racun#cokolade-ena
besedilo: »Ena čokolada: $6 : 4 = 1{,}5$ €, ker ceno razdelimo na štiri enake dele.« -/
theorem cokolade_ena (c : ℝ) : (4 * c = 6 ↔ c = 6 / 4) ∧ (6 : ℝ) / 4 = 1.5 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 1, korak 3: deset čokolad stane 10 · 1,5 = 15.
trditev: MAT-OS-6/sklepni-racun#cokolade-deset
besedilo: »Deset čokolad: $10 \cdot 1{,}5 = 15$ €, ker kupimo desetkrat po eno.« -/
theorem cokolade_deset : ∑ _i : Fin 10, (1.5 : ℝ) = 10 * 1.5 ∧ (10 : ℝ) * 1.5 = 15 := by norm_num

/-- Primer 1, korak 4: deset je več kot štiri, cena mora biti večja od 6 (velja za vsako ceno kosa s 4c = 6).
trditev: MAT-OS-6/sklepni-racun#cokolade-preizkus
besedilo: »Preizkus: deset je več kot štiri, zato mora biti cena večja od $6$ €. Res je.« -/
theorem cokolade_preizkus {c : ℝ} (h : 4 * c = 6) : (4 : ℝ) < 10 ∧ 6 < 10 * c ∧ (6 : ℝ) < 15 :=
  ⟨by norm_num, by linarith, by norm_num⟩

example := cokolade_preizkus (c := 1.5) (by norm_num)

/-- Primer 1, odgovor: če 4 enake čokolade stanejo 6, jih deset stane 15.
trditev: MAT-OS-6/sklepni-racun#cokolade-odgovor
besedilo: »Deset čokolad stane $15$ €.« -/
theorem cokolade_odgovor {c : ℝ} (h : 4 * c = 6) : 10 * c = 15 := by linarith

example := cokolade_odgovor (c := 1.5) (by norm_num)

/-- Primer 2, korak 1: 3 kg stane 4,2 natanko tedaj, ko 1 kg stane 4,2 : 3 = 1,4.
trditev: MAT-OS-6/sklepni-racun#jabolka-kilogram
besedilo: »Cena za 1 kg: $4{,}2 : 3 = 1{,}4$ €. Delimo, ker trije kilogrami stanejo trikrat toliko kot eden.« -/
theorem jabolka_kilogram (c : ℝ) : (3 * c = 4.2 ↔ c = 4.2 / 3) ∧ (4.2 : ℝ) / 3 = 1.4 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 2, korak 2: 2,5 · 1,4 = 3,5.
trditev: MAT-OS-6/sklepni-racun#jabolka-cena
besedilo: »Cena za $2{,}5$ kg: $2{,}5 \cdot 1{,}4 = 3{,}5$ €. Množimo z decimalnim številom tako kot z naravnim.« -/
theorem jabolka_cena : (2.5 : ℝ) * 1.4 = 3.5 := by norm_num

/-- Primer 2, korak 3: 2,5 kg je manj kot 3 kg, zato je cena manjša od 4,20 (velja za vsako ceno s 3c = 4,20).
trditev: MAT-OS-6/sklepni-racun#jabolka-preizkus
besedilo: »Preizkus: $2{,}5$ kg je manj kot $3$ kg, zato mora biti cena manjša od $4{,}20$ €. Res je.« -/
theorem jabolka_preizkus {c : ℝ} (h : 3 * c = 4.20) : (2.5 : ℝ) < 3 ∧ 2.5 * c < 4.20 ∧ (3.5 : ℝ) < 4.20 :=
  ⟨by norm_num, by linarith, by norm_num⟩

example := jabolka_preizkus (c := 1.4) (by norm_num)

/-- Primer 2, odgovor: če 3 kg stanejo 4,20, stane 2,5 kg 3,50.
trditev: MAT-OS-6/sklepni-racun#jabolka-odgovor
besedilo: »Za $2{,}5$ kg jabolk plačaš $3{,}50$ €.« -/
theorem jabolka_odgovor {c : ℝ} (h : 3 * c = 4.20) : 2.5 * c = 3.50 := by linarith

example := jabolka_odgovor (c := 1.4) (by norm_num)

/-- Primer 3, korak 1: 24 − 4 = 20.
trditev: MAT-OS-6/sklepni-racun#avtobus-ucenci
besedilo: »Preostalih učencev je $24 - 4 = 20$.« -/
theorem avtobus_ucenci : 24 - 4 = 20 := by norm_num

/-- Primer 3, korak 2: cela cena je 24 · 15 = 360; manj učencev pomeni večji delež od 15.
trditev: MAT-OS-6/sklepni-racun#avtobus-cena
besedilo: »Manj učencev, večji delež, zato ne delimo $15$ €. Najprej izračunamo celo ceno avtobusa: $24 \cdot 15 = 360$ €.« -/
theorem avtobus_cena {e : ℝ} (h : 20 * e = 24 * 15) : (24 : ℝ) * 15 = 360 ∧ 15 < e := ⟨by norm_num, by linarith⟩

example := avtobus_cena (e := 18) (by norm_num)

/-- Primer 3, korak 3: 20 učencev plača skupaj 360 natanko tedaj, ko vsak plača 360 : 20 = 18.
trditev: MAT-OS-6/sklepni-racun#avtobus-delez
besedilo: »Ceno razdelimo med $20$ učencev: $360 : 20 = 18$ €.« -/
theorem avtobus_delez (e : ℝ) : (20 * e = 360 ↔ e = 360 / 20) ∧ (360 : ℝ) / 20 = 18 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 3, korak 4: 20 · 18 = 360 = 24 · 15, 18 > 15.
trditev: MAT-OS-6/sklepni-racun#avtobus-preizkus
besedilo: »Preizkus: $20 \cdot 18 = 360$ €, kar je cena avtobusa. Delež je večji od $15$ €, kot smo pričakovali.« -/
theorem avtobus_preizkus : (20 : ℝ) * 18 = 360 ∧ (20 : ℝ) * 18 = 24 * 15 ∧ (18 : ℝ) > 15 := by norm_num

/-- Primer 3, odgovor: pri nespremenjeni ceni avtobusa plača vsak od 24 − 4 učencev natanko 18.
trditev: MAT-OS-6/sklepni-racun#avtobus-odgovor
besedilo: »Vsak od dvajsetih učencev plača $18$ €.« -/
theorem avtobus_odgovor (e : ℝ) : (24 - 4) * e = 24 * 15 ↔ e = 18 := by
  constructor <;> intro h <;> linarith

/-- Primer 4, korak 1: 1,5 kg stane 2,7 natanko tedaj, ko 1 kg stane 2,7 : 1,5 = 1,8.
trditev: MAT-OS-6/sklepni-racun#banane-kilogram
besedilo: »Cena za 1 kg: $2{,}7 : 1{,}5 = 1{,}8$ €.« -/
theorem banane_kilogram (c : ℝ) : (1.5 * c = 2.7 ↔ c = 2.7 / 1.5) ∧ (2.7 : ℝ) / 1.5 = 1.8 := by
  refine ⟨?_, by norm_num⟩
  norm_num
  constructor <;> intro h <;> linarith

/-- Primer 4, rešitev: iz podatka, da 1,5 kg stane 2,70 (1,5 · c = 2,7), sledi cena kilograma c = 1,8; za 4,5 dobiš x kg
(x · c = 4,5) natanko pri x = 4,5 : 1,8 = 2,5; več denarja (4,5 > 2,7), več kilogramov (2,5 > 1,5).
trditev: MAT-OS-6/sklepni-racun#banane-resitev
besedilo: »$4{,}5 : 1{,}8 = 2{,}5$, torej $2{,}5$ kg. Imaš več denarja kot $2{,}70$ €, zato dobiš več kot $1{,}5$ kg.« -/
theorem banane_resitev {c : ℝ} (h : 1.5 * c = 2.7) (x : ℝ) :
    c = 1.8 ∧ (x * c = 4.5 ↔ x = 2.5) ∧ (4.5 : ℝ) / 1.8 = 2.5 ∧ (2.70 : ℝ) < 4.5 ∧ (1.5 : ℝ) < 2.5 := by
  have hc : c = 1.8 := by linarith
  subst hc
  refine ⟨rfl, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩

example := banane_resitev (c := 1.8) (by norm_num) 2.5

/-! ## Pogoste napake -/

/-- Pogoste napake: če 3 kg stanejo 2,40 (cena kilograma c), je 3 : 2,40 = 1,25 število kilogramov za en evro
(1,25 · c = 1) in ne cena kilograma; ta je 2,40 : 3.
trditev: MAT-OS-6/sklepni-racun#napacna-smer
besedilo: »$3$ kg stanejo $2{,}40$ €, učenec pa računa $3 : 2{,}40 = 1{,}25$. To ni cena enega kilograma, ampak koliko kilogramov dobiš za en evro.« -/
theorem napacna_smer {c : ℝ} (h : 3 * c = 2.40) :
    (3 : ℝ) / 2.40 = 1.25 ∧ 1.25 * c = 1 ∧ c ≠ 1.25 ∧ c = 2.40 / 3 := by
  have hc : c = 0.8 := by linarith
  subst hc
  norm_num

example := napacna_smer (c := 0.8) (by norm_num)

/-- Pogoste napake (mešane enote): 500 g = 0,5 kg, ker je 1 kg = 1000 g.
trditev: MAT-OS-6/sklepni-racun#mesane-enote
besedilo: »($500$ g namesto $0{,}5$ kg). Popravek: pred računanjem vse zapiši v isti enoti.« -/
theorem mesane_enote {kg g : ℝ} (h : kg = 1000 * g) : 500 * g = 0.5 * kg := by rw [h]; ring

example := mesane_enote (kg := 1) (g := 0.001) (by norm_num)

/-! ## Drugače -/

/-- Kot zgodba: prištevanje razlike da 21 + 3 = 24, pravilna cena desetih laktov pa je večja (30).
pomozno -/
theorem vajenec_napacno {c : ℝ} (h : 7 * c = 21) : (21 : ℝ) + 3 = 24 ∧ 24 < 10 * c := ⟨by norm_num, by linarith⟩

example := vajenec_napacno (c := 3) (by norm_num)

/-- Kot zgodba: 21 zlatnikov na 7 enakih kupčkov je po 3 (7 · c = 21 ↔ c = 3), 10 · 3 = 30.
trditev: MAT-OS-6/sklepni-racun#vajenec
besedilo: »Vajenec razdeli $21$ zlatnikov na sedem enakih kupčkov: v vsakem so trije zlatniki. »En laket, trije zlatniki.« Nato postavi deset kupčkov po tri: $10 \cdot 3 = 30$ zlatnikov.« -/
theorem vajenec (c : ℕ) : (7 * c = 21 ↔ c = 3) ∧ 21 / 7 = 3 ∧ 21 % 7 = 0 ∧ 10 * 3 = 30 := by
  refine ⟨by omega, by norm_num, by norm_num, by norm_num⟩

/-- Kot zgodba (pravilo treh): iz 7, 21 in 10 dobimo četrto število 30: 10 · (21 : 7) = 30.
trditev: MAT-OS-6/sklepni-racun#pravilo-treh
besedilo: »Prav to je pravilo treh iz Fibonaccijeve knjige: tri števila poznaš ($7$, $21$ in $10$), četrto ($30$) izračunaš.« -/
theorem pravilo_treh {c : ℝ} (h : 7 * c = 21) : 10 * c = 10 * (21 / 7) ∧ (10 : ℝ) * (21 / 7) = 30 :=
  ⟨(najprej_delimo (by norm_num) h 10).2, by norm_num⟩

example := pravilo_treh (c := 3) (by norm_num)

/-- Korak za korakom, korak 4: 5 svinčnikov stane 4 natanko tedaj, ko eden stane 4 : 5 = 0,8.
trditev: MAT-OS-6/sklepni-racun#svincnik-en
besedilo: »En svinčnik: $4 : 5 = 0{,}8$ €.« -/
theorem svincnik_en (c : ℝ) : (5 * c = 4 ↔ c = 4 / 5) ∧ (4 : ℝ) / 5 = 0.8 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Korak za korakom, korak 5: 8 · 0,8 = 6,4.
trditev: MAT-OS-6/sklepni-racun#svincnik-osem
besedilo: »Osem svinčnikov: $8 \cdot 0{,}8 = 6{,}4$ €.« -/
theorem svincnik_osem : (8 : ℝ) * 0.8 = 6.4 := by norm_num

/-- Korak za korakom, korak 6: 8 < 2 · 5, zato je cena manjša od 2 · 4 = 8; 6,40 < 8.
trditev: MAT-OS-6/sklepni-racun#svincnik-preizkus
besedilo: »Preizkus z ocenjevanjem: osem je malo manj kot dvakrat pet, zato je cena malo manj kot $2 \cdot 4 = 8$ €. $6{,}40$ € se ujema.« -/
theorem svincnik_preizkus {c : ℝ} (h : 5 * c = 4) :
    (8 : ℝ) < 2 * 5 ∧ 8 * c < 2 * 4 ∧ (2 : ℝ) * 4 = 8 ∧ 8 * c = 6.40 := by
  refine ⟨by norm_num, by linarith, by norm_num, by linarith⟩

example := svincnik_preizkus (c := 0.8) (by norm_num)

/-- Korak za korakom, odgovor: če 5 enakih svinčnikov stane 4, jih osem stane 6,40.
trditev: MAT-OS-6/sklepni-racun#svincnik-odgovor
besedilo: »Odgovor: osem svinčnikov stane $6{,}40$ €.« -/
theorem svincnik_odgovor {c : ℝ} (h : 5 * c = 4) : 8 * c = 6.40 := by linarith

example := svincnik_odgovor (c := 0.8) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: stalni račun S deli dvakrat več prijateljev (n ≠ 0), vsak plača polovico; dvakrat več le pri S = 0.
trditev: MAT-OS-6/sklepni-racun#kviz-racun-stalen
besedilo: »Račun je stalen. Če ga deli dvakrat več prijateljev, plača vsak polovico, ne dvakrat več.« -/
theorem kviz_racun_stalen {n : ℝ} (hn : n ≠ 0) (S : ℝ) :
    S / (2 * n) = S / n / 2 ∧ (S / (2 * n) = 2 * (S / n) ↔ S = 0) := by
  have h1 : S / (2 * n) = S / n / 2 := by field_simp
  refine ⟨h1, ?_⟩
  rw [h1]
  constructor
  · intro h
    have h0 : S / n = 0 := by linarith
    exact (div_eq_zero_iff.mp h0).resolve_right hn
  · rintro rfl; simp

example := kviz_racun_stalen (n := 4) (by norm_num) 36

/-- Kviz 2: 7 + 3 = 10 je prišteta razlika v številu zvezkov (8 − 5 = 3), prava cena osmih je 11,20.
trditev: MAT-OS-6/sklepni-racun#kviz-zvezki-razlika
besedilo: »To je $7 + 3$: prišteta razlika v številu zvezkov. Cena se ne poveča za tri evre, ampak tolikokrat, kolikokrat več zvezkov kupiš.« -/
theorem kviz_zvezki_razlika {c : ℝ} (h : 5 * c = 7) : (7 : ℝ) + (8 - 5) = 10 ∧ 8 * c = 8 / 5 * 7 ∧ 8 * c ≠ 10 := by
  refine ⟨by norm_num, by linarith, fun h8 => by linarith⟩

example := kviz_zvezki_razlika (c := 1.4) (by norm_num)

/-- Kviz 2: en zvezek 7 : 5 = 1,40, osem 8 · 1,40 = 11,20.
trditev: MAT-OS-6/sklepni-racun#kviz-zvezki
besedilo: »En zvezek stane $7 : 5 = 1{,}40$ €, osem zvezkov pa $8 \cdot 1{,}40 = 11{,}20$ €.« -/
theorem kviz_zvezki (c : ℝ) :
    (5 * c = 7 ↔ c = 7 / 5) ∧ (7 : ℝ) / 5 = 1.40 ∧ (8 : ℝ) * 1.40 = 11.20 ∧ (5 * c = 7 → 8 * c = 11.20) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, fun h => by linarith⟩

example := (kviz_zvezki 1.4).2.2.2 (by norm_num)

/-- Kviz 3: trikrat več vstopnic po isti ceni stane trikrat več.
trditev: MAT-OS-6/sklepni-racun#kviz-vstopnice
besedilo: »Vsaka vstopnica stane enako, zato trikrat več vstopnic stane trikrat več.« -/
theorem kviz_vstopnice (n c : ℝ) : (3 * n) * c = 3 * (n * c) := by ring

/-- Kviz 4: če 3 kg stanejo 2,40, stane 6 kg 4,80, zato 5 kg ne more stati 6,25 (5 kg stane manj kot 6 kg).
trditev: MAT-OS-6/sklepni-racun#kviz-moka-prevec
besedilo: »Če $3$ kg stanejo $2{,}40$ €, stane $6$ kg $4{,}80$ €. Manj kilogramov ne more stati več, zato je $6{,}25$ € za $5$ kg preveč.« -/
theorem kviz_moka_prevec {c : ℝ} (h : 3 * c = 2.40) : 6 * c = 4.80 ∧ 5 * c < 6 * c ∧ 5 * c < 6.25 :=
  ⟨by linarith, by linarith, by linarith⟩

example := kviz_moka_prevec (c := 0.8) (by norm_num)

/-- Kviz 4: cena 1 kg je 2,40 : 3 = 0,80, 5 kg stane 5 · 0,80 = 4.
trditev: MAT-OS-6/sklepni-racun#kviz-moka
besedilo: »Luka je delil v napačni smeri. Cena 1 kg je $2{,}40 : 3 = 0{,}80$ €, torej $5$ kg stane $5 \cdot 0{,}80 = 4$ €.« -/
theorem kviz_moka (c : ℝ) :
    (3 * c = 2.40 ↔ c = 2.40 / 3) ∧ (2.40 : ℝ) / 3 = 0.80 ∧ (5 : ℝ) * 0.80 = 4 ∧ (3 : ℝ) / 2.40 ≠ 2.40 / 3 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 5: 120 : 20 = 6 je delež prvih dvajsetih učencev.
trditev: MAT-OS-6/sklepni-racun#kviz-dvorana-prej
besedilo: »To je delež, ko je bilo učencev $20$. Novi učenci niso upoštevani.« -/
theorem kviz_dvorana_prej (e : ℝ) : 20 * e = 120 ↔ e = 6 := by
  constructor <;> intro h <;> linarith

/-- Kviz 5: učencev je 20 + 4 = 24, vsak plača 120 : 24 = 5.
trditev: MAT-OS-6/sklepni-racun#kviz-dvorana
besedilo: »Vseh učencev je $24$, zato vsak plača $120 : 24 = 5$ €.« -/
theorem kviz_dvorana (e : ℝ) : 20 + 4 = 24 ∧ ((20 + 4) * e = 120 ↔ e = 120 / 24) ∧ (120 : ℝ) / 24 = 5 := by
  refine ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

end Evklid.Lekcije.MAT_OS_6.SklepniRacun
