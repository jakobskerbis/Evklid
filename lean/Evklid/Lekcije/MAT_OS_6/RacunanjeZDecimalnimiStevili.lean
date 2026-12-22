/-
vir: content/lessons/MAT-OS-6/racunanje-z-decimalnimi-stevili.md
sha256: 3008a3f61cb2f2eee60ea8ce382d8f5c8486b355c0b8e4d45a23aff9d77274a3
Model: števila so realna, decimalni zapis je dobesedni zapis v Leanu (0.45 = 45/100). `D a n` je število, ki ima števke
naravnega števila a in n decimalk, torej a : 10ⁿ (npr. `D 324 2` = 3,24); pravila o vejici so dokazana splošno za `D`.
Deljenje »a : b« je a / b; koraki pisnega deljenja (»7 : 4 = 1, ostane 3«) so celoštevilsko deljenje z ostankom v ℕ.
Enote (kg, l, dl, €) so izpuščene, cent je stotinka evra. Lean: x/0 = 0, zato imajo pravila o količniku pogoj ≠ 0;
izjema je (a · k) : (b · k) = a : b, ki v Leanu velja tudi pri b = 0 (0 = 0, brez vsebine). Zato je enak količnik povedan še brez
deljenja (`isti_kolicnik`): q · (b · k) = a · k natanko tedaj, ko je q · b = a.
Ni v Leanu: zgodbe (recept, vrč, juha, trgovina), slike in simulacija; podpisovanje na papirju (dokazano je, da so
vsote stotink vsota števk pri enakem številu decimalk); navodila (»vedno ocenimo rezultat«); vprašanja in možnosti kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.RacunanjeZDecimalnimiStevili

/-- Decimalno število s števkami naravnega števila `a` in `n` decimalkami: a : 10ⁿ. -/
noncomputable def D (a n : ℕ) : ℝ := (a : ℝ) / 10 ^ n

/-! ## Razlaga: pravila za vejico -/

/-- Razlaga 1 in Povzetek: pri istem številu decimalk seštejemo in odštejemo kot naravni števili (vejica pod vejico);
dopisane ničle vrednosti ne spremenijo.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#vejica-pod-vejico
besedilo: »Decimalna števila seštevamo in odštevamo **vejica pod vejico**, manjkajoča mesta dopolnimo z ničlami.« -/
theorem vejica_pod_vejico (a b n k : ℕ) :
    D a n + D b n = D (a + b) n ∧ (b ≤ a → D a n - D b n = D (a - b) n) ∧ D (a * 10 ^ k) (n + k) = D a n := by
  refine ⟨?_, fun h => ?_, ?_⟩
  · simp only [D, Nat.cast_add]; ring
  · simp only [D, Nat.cast_sub h]; ring
  · simp only [D, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, pow_add]
    field_simp

example := (vejica_pod_vejico 200 185 2 1).2.1 (by norm_num)

/-- Razlaga 1: manjkajoča mesta dopolnimo z ničlami, ki vrednosti ne spremenijo: 2,5 + 0,75 = 2,50 + 0,75 = 3,25.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#krompir
besedilo: »V skledi je $3{,}25\,\text{kg}$ krompirja.« -/
theorem krompir : (2.5 : ℝ) = D 250 2 ∧ (0.75 : ℝ) = D 75 2 ∧ 250 + 75 = 325 ∧ (2.5 : ℝ) + 0.75 = 3.25 := by
  norm_num [D]

/-- Razlaga 2 in Povzetek: zmnožek števil z m in n decimalkami dobimo iz zmnožka naravnih števil z m + n decimalkami.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#decimalke-zmnozka
besedilo: »Pri množenju množimo kot naravni števili, v zmnožku ima število toliko decimalk, kot jih imata faktorja skupaj.« -/
theorem decimalke_zmnozka (a b m n : ℕ) : D a m * D b n = D (a * b) (m + n) := by
  simp only [D, Nat.cast_mul, pow_add]
  field_simp

/-- Razlaga 2: desetinka od desetinke je stotinka; 3 · 2 = 6, zato 0,3 · 0,2 = 0,06.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#desetinka-od-desetinke
besedilo: »Ena desetinka od ene desetinke je stotinka. Pri $0{,}3 \cdot 0{,}2$ zmnožimo $3 \cdot 2 = 6$, vsak del pa je stotinka, zato je $0{,}3 \cdot 0{,}2 = 0{,}06$.« -/
theorem desetinka_od_desetinke :
    (1 / 10 : ℝ) * (1 / 10) = 1 / 100 ∧ 3 * 2 = 6 ∧ (0.3 : ℝ) * 0.2 = 6 * (1 / 100) ∧ (0.3 : ℝ) * 0.2 = 0.06 := by
  norm_num

/-- Razlaga 2 (uganka): 4 · 5 = 20, decimalki sta dve, 0,4 · 0,5 = 0,20 = 0,2.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#uganka
besedilo: »Zdaj lahko rešiš uganko: $4 \cdot 5 = 20$, decimalki sta dve, torej $0{,}4 \cdot 0{,}5 = 0{,}20 = 0{,}2$.« -/
theorem uganka :
    4 * 5 = 20 ∧ (0.4 : ℝ) = D 4 1 ∧ (0.5 : ℝ) = D 5 1 ∧ (0.4 : ℝ) * 0.5 = D 20 (1 + 1) ∧
      D 20 (1 + 1) = 0.20 ∧ (0.20 : ℝ) = 0.2 := by
  norm_num [D]

/-- Zakaj se tega učimo: polovica od 0,4 je manj kot 0,4, zato 2 ni možen odgovor (brat je v zmoti); pravilna
vrednost je 0,4 · 0,5 = 0,2 (mama), ne 2 (brat) in ne 0,02 (sestra).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#brat-v-zmoti
besedilo: »polovica od $0{,}4\,\text{kg}$ mora biti manj kot $0{,}4\,\text{kg}$. Brat je zato zagotovo v zmoti. Med mamo in sestro pa odloči pravilo za vejico. Prav ima mama.« -/
theorem brat_v_zmoti : (0.4 : ℝ) / 2 < 0.4 ∧ (0.4 : ℝ) * 0.5 = 0.4 / 2 ∧ ¬ (2 : ℝ) < 0.4 ∧
    (0.4 : ℝ) * 0.5 = 0.2 ∧ (0.4 : ℝ) * 0.5 ≠ 2 ∧ (0.4 : ℝ) * 0.5 ≠ 0.02 := by norm_num

/-- Razlaga (premisli): 8 · 0,5 = 4; množenje pozitivnega števila s številom med 0 in 1 vzame le del števila.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#krat-pol
besedilo: »Manj: $8 \cdot 0{,}5 = 4$. Če množiš s številom med $0$ in $1$, vzameš le del števila.« -/
theorem krat_pol {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h1 : b < 1) :
    (8 : ℝ) * 0.5 = 4 ∧ (4 : ℝ) < 8 ∧ 0 < a * b ∧ a * b < a :=
  ⟨by norm_num, by norm_num, by positivity, by nlinarith⟩

example := krat_pol (a := 8) (b := 0.5) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: za pozitivni števili a in b množenje z b število a zmanjša natanko tedaj, ko je b < 1, in deljenje z b ga
poveča natanko tedaj, ko je b < 1.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#pod-ena
besedilo: »Pri pozitivnih številih množenje s številom, manjšim od $1$, zmanjša, deljenje z njim poveča.« -/
theorem pod_ena {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : (a * b < a ↔ b < 1) ∧ (a < a / b ↔ b < 1) := by
  refine ⟨⟨fun h => by nlinarith, fun h => by nlinarith⟩, ?_⟩
  rw [lt_div_iff₀ hb]
  exact ⟨fun h => by nlinarith, fun h => by nlinarith⟩

example := pod_ena (a := 3) (b := 0.5) (by norm_num) (by norm_num)

/-- Razlaga 3 in Povzetek: množenje z 10ᵏ premakne vejico za k mest v desno (k decimalk manj), deljenje z 10ᵏ za k
mest v levo (k decimalk več).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#premik-vejice
besedilo: »Množenje z $10$, $100$, $1000$ premakne vejico v desno, deljenje v levo.« -/
theorem premik_vejice (a n k : ℕ) : D a (n + k) * 10 ^ k = D a n ∧ D a n / 10 ^ k = D a (n + k) := by
  simp only [D, pow_add]
  constructor <;> field_simp

/-- Razlaga 3: 3,47 · 100 = 347 (dve mesti v desno) in 45,6 : 10 = 4,56 (eno mesto v levo).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#premik-zgleda
besedilo: »Pri množenju se vejica premakne v desno za toliko mest, kolikor ničel ima množitelj: $3{,}47 \cdot 100 = 347$. Pri deljenju se premakne v levo: $45{,}6 : 10 = 4{,}56$.« -/
theorem premik_zgleda (a n k : ℕ) :
    D a (n + k) * 10 ^ k = D a n ∧ (3.47 : ℝ) * 100 = 347 ∧ D a n / 10 ^ k = D a (n + k) ∧
      (45.6 : ℝ) / 10 = 4.56 :=
  ⟨(premik_vejice a n k).1, by norm_num, (premik_vejice a n k).2, by norm_num⟩

/-- Razlaga 4: ostanku dopišemo ničlo in delimo naprej: a : b = q + (10 · r : b) : 10, kjer je q količnik in r ostanek.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#dopisemo-niclo
besedilo: »Ko nam ostane ostanek, se ne ustavimo, ampak deljencu dopišemo ničlo in delimo naprej.« -/
theorem dopisemo_niclo (a b : ℕ) (hb : b ≠ 0) :
    (a : ℝ) / b = (a / b : ℕ) + ((10 * (a % b) : ℕ) : ℝ) / b / 10 := by
  have hb' : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hb
  have h : (a : ℝ) = b * (a / b : ℕ) + (a % b : ℕ) := by exact_mod_cast (Nat.div_add_mod a b).symm
  push_cast
  field_simp
  linarith

example := dopisemo_niclo 27 6 (by norm_num)

/-- Povzetek: deljenec s števkami a in n decimalkami delimo z naravnim b ≠ 0 kot naravno število a, količnik ima vejico na
istem mestu (n decimalk): splošno (a : b) : 10ⁿ, pri a deljivem z b pa kar število s števkami a : b in n decimalkami.
Celi del količnika je celi del deljenca (števke pred vejico), deljen z b, zato vejico zapišemo, ko jo prečkamo.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#vejica-v-kolicnik
besedilo: »Pri deljenju z naravnim številom delimo kot običajno in vejico zapišemo v količnik, ko jo prečkamo« -/
theorem vejica_v_kolicnik (a n : ℕ) {b : ℕ} (hb : b ≠ 0) :
    D a n / b = (a : ℝ) / b / 10 ^ n ∧ (b ∣ a → D a n / b = D (a / b) n) ∧ ⌊D a n / b⌋₊ = a / 10 ^ n / b := by
  have hb' : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hb
  refine ⟨by simp only [D]; ring, fun h => ?_, ?_⟩
  · simp only [D, Nat.cast_div h hb']; ring
  · rw [Nat.div_div_eq_div_mul, ← Nat.floor_div_eq_div (K := ℝ), D, div_div]
    push_cast
    rfl

example := (vejica_v_kolicnik 756 2 (b := 4) (by norm_num)).2.1 (by norm_num)

/-- Enak količnik brez deljenja (zato tudi brez dogovora x/0 = 0): q je količnik za a · k in b · k natanko tedaj, ko je količnik
za a in b (k ≠ 0).
pomozno -/
theorem isti_kolicnik {a b k : ℝ} (hk : k ≠ 0) (q : ℝ) : q * (b * k) = a * k ↔ q * b = a := by
  rw [← mul_assoc, mul_left_inj' hk]

example := isti_kolicnik (a := 4.8) (b := 0.6) (k := 10) (by norm_num) 8

/-- Razlaga 5 in Povzetek: količnik se ne spremeni, če deljenec in delitelj pomnožimo z istim neničelnim številom;
4,8 : 0,6 = 48 : 6 = 8.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kozarci
besedilo: »Zato deljenec in delitelj **pomnožimo z istim številom** ($10$, $100$ ali $1000$), da delitelj postane naravno število. Količnik se pri tem ne spremeni. Primer iz kuhinje: koliko kozarcev po $0{,}6\,\text{l}$ napolniš iz $4{,}8\,\text{l}$? V decilitrih je to $48\,\text{dl} : 6\,\text{dl}$, torej $4{,}8 : 0{,}6 = 48 : 6 = 8$ kozarcev.« -/
theorem kozarci {a b k : ℝ} (hk : k ≠ 0) :
    (∀ q : ℝ, q * (b * k) = a * k ↔ q * b = a) ∧ (a * k) / (b * k) = a / b ∧ (4.8 : ℝ) / 0.6 = (4.8 * 10) / (0.6 * 10) ∧ (4.8 * 10 : ℝ) / (0.6 * 10) = 48 / 6 ∧
      (48 : ℝ) / 6 = 8 := by
  refine ⟨isti_kolicnik hk, mul_div_mul_right a b hk, ?_⟩
  norm_num

example := kozarci (a := 4.8) (b := 0.6) (k := 10) (by norm_num)

/-- Razlaga 5 (premisli): v vsako celo gresta dve polovici, 3 : 0,5 = 30 : 5 = 6 = 3 · 2; deljenje s številom med 0 in 1
pozitivno število poveča.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#deljenje-s-polovico
besedilo: »V vsako celo gresta dve polovici, zato $3 : 0{,}5 = 30 : 5 = 6$. Deljenje s številom med $0$ in $1$ rezultat poveča.« -/
theorem deljenje_s_polovico {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h1 : b < 1) :
    (1 : ℝ) = 2 * 0.5 ∧ (3 : ℝ) / 0.5 = 30 / 5 ∧ (30 : ℝ) / 5 = 6 ∧ a < a / b :=
  ⟨by norm_num, by norm_num, by norm_num, (pod_ena ha hb).2.mpr h1⟩

example := deljenje_s_polovico (a := 3) (b := 0.5) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6 in Povzetek: rezultat preverimo z obratno operacijo: a − b = c ↔ c + b = a in (b ≠ 0) a : b = c ↔ c · b = a.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#preizkus
besedilo: »Po računu ga preveri z obratno operacijo: odštevanje s seštevanjem, deljenje z množenjem.« -/
theorem preizkus (a c : ℝ) {b : ℝ} (hb : b ≠ 0) : (a - b = c ↔ c + b = a) ∧ (a / b = c ↔ c * b = a) := by
  refine ⟨sub_eq_iff_eq_add.trans eq_comm, (div_eq_iff hb).trans eq_comm⟩

example := preizkus 7.56 1.89 (b := 4) (by norm_num)

/-- Razlaga 6 (simulacija): 7 in 5 desetink je 12 desetink, zato 0,7 + 0,5 = 1,2 in ne 0,12.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#sedem-in-pet-desetink
besedilo: »Opazi, zakaj je rezultat $1{,}2$ in ne $0{,}12$.« -/
theorem sedem_in_pet_desetink :
    (0.7 : ℝ) + 0.5 = (7 + 5) * 0.1 ∧ (0.7 : ℝ) + 0.5 = 1.2 ∧ (0.7 : ℝ) + 0.5 ≠ 0.12 := by norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, korak 2: 1,25 + 0,60 = 1,85; ocena 1 + 1 = 2.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-1-vsota
besedilo: »Seštejemo: $1{,}25 + 0{,}6 = 1{,}85$. Ocena $1 + 1 = 2$ se ujema.« -/
theorem primer1_vsota :
    (1.25 : ℝ) + 0.6 = D 125 2 + D 60 2 ∧ (1.25 : ℝ) + 0.6 = 1.85 ∧ (1 : ℝ) + 1 = 2 ∧ |(1.85 : ℝ) - 2| < 0.5 := by
  norm_num [D, abs_lt]

/-- Primer 1, korak 4: 2 − 1,85 = 0,15, preizkus 1,85 + 0,15 = 2.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-1-ostanek
besedilo: »Odštejemo: $2 - 1{,}85 = 0{,}15$. Preizkus: $1{,}85 + 0{,}15 = 2$.« -/
theorem primer1_ostanek :
    (2 : ℝ) = D 200 2 ∧ (2 : ℝ) - 1.85 = 0.15 ∧ (1.85 : ℝ) + 0.15 = 2 := by norm_num [D]

/-- Primer 1, odgovor: porabljena moka x = 1,25 + 0,6 in ostanek y = 2 − x sta natanko 1,85 in 0,15.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-1-odgovor
besedilo: »Odgovor: porabiš $1{,}85\,\text{kg}$ moke, ostane je $0{,}15\,\text{kg}$.« -/
theorem primer1_odgovor (x y : ℝ) : (x = 1.25 + 0.6 ∧ x + y = 2) ↔ (x = 1.85 ∧ y = 0.15) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨h1, h2⟩; constructor <;> linarith

/-- Primer 2, korak 1: 24 · 15 = 360.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-2-naravni
besedilo: »Vejici spregledamo: $24 \cdot 15 = 360$.« -/
theorem primer2_naravni : 24 * 15 = 360 := by norm_num

/-- Primer 2, korak 2: 2,4 in 1,5 imata skupaj dve decimalki, 2,4 · 1,5 = 3,60 = 3,6; ocena 2 · 1,5 = 3 < 3,6.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-2-zmnozek
besedilo: »Faktorja imata skupaj dve decimalki, zato je $2{,}4 \cdot 1{,}5 = 3{,}60 = 3{,}6$. Ocena: $2 \cdot 1{,}5 = 3$, malo več je $3{,}6$.« -/
theorem primer2_zmnozek :
    (2.4 : ℝ) = D 24 1 ∧ (1.5 : ℝ) = D 15 1 ∧ 1 + 1 = 2 ∧ (2.4 : ℝ) * 1.5 = D 360 2 ∧ D 360 2 = 3.60 ∧
      (3.60 : ℝ) = 3.6 ∧ (2 : ℝ) * 1.5 = 3 ∧ (3 : ℝ) < 3.6 := by
  norm_num [D]

/-- Primer 2, korak 3: 7 : 4 = 1, ostane 3.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-2-enice
besedilo: »Deljenje: $7 : 4 = 1$, ostane $3$. Prečkamo vejico in jo zapišemo v količnik.« -/
theorem primer2_enice : 7 / 4 = 1 ∧ 7 % 4 = 3 := by decide

/-- Primer 2, korak 4: 35 : 4 = 8, ostane 3; 36 : 4 = 9, ostane 0 (35 je ostanek 3 s pripisano števko 5, 36 ostanek 3
s pripisano števko 6).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-2-decimalke
besedilo: »Spustimo $5$: $35 : 4 = 8$, ostane $3$. Spustimo $6$: $36 : 4 = 9$, ostane $0$.« -/
theorem primer2_decimalke :
    10 * (7 % 4) + 5 = 35 ∧ 35 / 4 = 8 ∧ 35 % 4 = 3 ∧ 10 * (35 % 4) + 6 = 36 ∧ 36 / 4 = 9 ∧ 36 % 4 = 0 := by decide

/-- Primer 2, odgovor: 2,4 · 1,5 = 3,6 in 7,56 : 4 = 1,89; preizkus 1,89 · 4 = 7,56.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-2-odgovor
besedilo: »Odgovor: $2{,}4 \cdot 1{,}5 = 3{,}6$ in $7{,}56 : 4 = 1{,}89$. Preizkus: $1{,}89 \cdot 4 = 7{,}56$.« -/
theorem primer2_odgovor : (2.4 : ℝ) * 1.5 = 3.6 ∧ (7.56 : ℝ) / 4 = 1.89 ∧ (1.89 : ℝ) * 4 = 7.56 := by norm_num

/-- Primer 3, formula: n kozarcev po 0,15 je 1,8 natanko tedaj, ko je n = 1,8 : 0,15; pri n kozarcih (n ≠ 0) je cena c
enega določena s c = 3,60 : n.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-3-formula
besedilo: »Število kozarcev $= 1{,}8 : 0{,}15$, cena kozarca $= 3{,}60 : \text{število kozarcev}$« -/
theorem primer3_formula {n : ℝ} (hn : n ≠ 0) (c : ℝ) :
    (n * 0.15 = 1.8 ↔ n = 1.8 / 0.15) ∧ (c * n = 3.60 ↔ c = 3.60 / n) :=
  ⟨(eq_div_iff (by norm_num)).symm, (eq_div_iff hn).symm⟩

example := primer3_formula (n := 12) (by norm_num) 0.3

/-- Primer 3, korak 1: delitelj 0,15 ima dve decimalki, zato oba člena pomnožimo s 100: 1,8 : 0,15 = 180 : 15.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-3-krat-sto
besedilo: »Delitelj $0{,}15$ ima dve decimalki, zato oba člena pomnožimo s $100$: $180 : 15$.« -/
theorem primer3_krat_sto :
    (0.15 : ℝ) = D 15 2 ∧ (1.8 : ℝ) / 0.15 = (1.8 * 100) / (0.15 * 100) ∧ (1.8 * 100 : ℝ) = 180 ∧
      (0.15 * 100 : ℝ) = 15 := by
  norm_num [D]

/-- Primer 3, korak 2: 180 : 15 = 12, preizkus 0,15 · 12 = 1,8.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-3-kozarci
besedilo: »Delimo: $180 : 15 = 12$. Preizkus: $0{,}15 \cdot 12 = 1{,}8$.« -/
theorem primer3_kozarci : (1.8 : ℝ) / 0.15 = 180 / 15 ∧ (180 : ℝ) / 15 = 12 ∧ (0.15 : ℝ) * 12 = 1.8 := by norm_num

/-- Primer 3, korak 3: 3 : 12 = 0 (ostane 3), zato se količnik 3,6 : 12 začne z 0.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-3-nicla
besedilo: »Cena enega kozarca: $3{,}6 : 12$. Ker je $3 : 12 = 0$, ostane $3$, v količnik zapišemo $0$ in vejico.« -/
theorem primer3_nicla : 3 / 12 = 0 ∧ 3 % 12 = 3 ∧ ⌊(3.6 : ℝ) / 12⌋ = 0 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [Int.floor_eq_iff]; norm_num

/-- Primer 3, korak 4: 36 : 12 = 3, torej 3,6 : 12 = 0,3.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-3-cena
besedilo: »Spustimo $6$: $36 : 12 = 3$, torej $3{,}6 : 12 = 0{,}3$.« -/
theorem primer3_cena : 36 / 12 = 3 ∧ 36 % 12 = 0 ∧ (3.6 : ℝ) / 12 = 0.3 := by norm_num

/-- Primer 3, odgovor: število kozarcev n in cena c sta natanko 12 in 0,30.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-3-odgovor
besedilo: »Odgovor: napolniš $12$ kozarcev, en kozarec soka stane $0{,}30\,€$.« -/
theorem primer3_odgovor (n c : ℝ) : (n * 0.15 = 1.8 ∧ c * n = 3.60) ↔ (n = 12 ∧ c = 0.30) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hn : n = 12 := by linarith
    subst hn
    exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 4, korak 1: ocena 3 : 6 = 0,5.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-4-ocena
besedilo: »Ocena: $3 : 6$ je pol, rezultat bo okoli $0{,}5\,\text{l}$.« -/
theorem primer4_ocena : (3 : ℝ) / 6 = 1 / 2 ∧ (1 / 2 : ℝ) = 0.5 ∧ |(2.7 : ℝ) / 6 - 0.5| < 0.1 := by
  norm_num [abs_lt]

/-- Primer 4, korak 2: 2 : 6 = 0 (ostane 2), količnik 2,7 : 6 se začne z 0.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-4-nicla
besedilo: »$2 : 6 = 0$, ostane $2$, zato v količnik zapišemo $0$, nato vejico.« -/
theorem primer4_nicla : 2 / 6 = 0 ∧ 2 % 6 = 2 ∧ ⌊(2.7 : ℝ) / 6⌋ = 0 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [Int.floor_eq_iff]; norm_num

/-- Primer 4, korak 3: 27 : 6 = 4, ostane 3.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-4-sedem
besedilo: »Spustimo $7$: $27 : 6 = 4$, ostane $3$.« -/
theorem primer4_sedem : 10 * (2 % 6) + 7 = 27 ∧ 27 / 6 = 4 ∧ 27 % 6 = 3 := by decide

/-- Primer 4, konec: 30 : 6 = 5, ostane 0; 2,7 : 6 = 0,45; preizkus 0,45 · 6 = 2,7.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#primer-4-konec
besedilo: »Deljencu dopišemo ničlo: $30 : 6 = 5$, ostane $0$. V krožniku je $2{,}7 : 6 = 0{,}45\,\text{l}$ juhe. Preizkus: $0{,}45 \cdot 6 = 2{,}7$.« -/
theorem primer4_konec :
    10 * (27 % 6) = 30 ∧ 30 / 6 = 5 ∧ 30 % 6 = 0 ∧ (2.7 : ℝ) / 6 = 0.45 ∧ (0.45 : ℝ) * 6 = 2.7 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake: poravnava po desnem robu sešteje 1275 + 34 = 1309 (13,09), pravilno je 12,75 + 3,40 = 16,15.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#napaka-poravnava
besedilo: »Tako je seštel stotinke z desetinkami. Pravilno: $12{,}75 + 3{,}40 = 16{,}15$, vejica pod vejico.« -/
theorem napaka_poravnava :
    D (1275 + 34) 2 = 13.09 ∧ (12.75 : ℝ) + 3.40 = D (1275 + 340) 2 ∧ (12.75 : ℝ) + 3.40 = 16.15 ∧
      (13.09 : ℝ) ≠ 16.15 := by
  norm_num [D]

/-- Pogoste napake: decimalke se seštejejo, 1 + 1 = 2, 0,4 · 0,3 = 0,12.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#napaka-decimalke
besedilo: »Decimalke se seštejejo: $1 + 1 = 2$, torej $0{,}12$.« -/
theorem napaka_decimalke : D 4 1 * D 3 1 = D (4 * 3) (1 + 1) ∧ 1 + 1 = 2 ∧ (0.4 : ℝ) * 0.3 = 0.12 := by
  norm_num [D]

/-- Pogoste napake: zmnožek dveh pozitivnih števil pod 1 je manjši od 1 (celo manjši od obeh faktorjev).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#napaka-ocena
besedilo: »Ocena pomaga: oba faktorja sta manjša od $1$, zato mora biti tudi zmnožek manjši od $1$.« -/
theorem napaka_ocena {a b : ℝ} (ha : 0 < a) (ha1 : a < 1) (hb : 0 < b) (hb1 : b < 1) :
    a * b < 1 ∧ a * b < a ∧ a * b < b := by
  refine ⟨?_, ?_, ?_⟩ <;> nlinarith

example := napaka_ocena (a := 0.4) (b := 0.3) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake (»množenje vedno poveča«): ne drži že pri naravnih številih (8 · 1 = 8; za k ≥ 1 zmnožek n · k le ni manjši
od n), pri decimalnih pa je a · b < a za a > 0 in 0 < b < 1: 8 · 0,5 = 4; deljenje s takim številom poveča.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#napaka-vedno-poveca
besedilo: »Ne drži: $8 \cdot 1 = 8$, pri decimalnih številih pa je zmnožek lahko celo manjši. Pomnožiti s številom med $0$ in $1$ pomeni vzeti del: $8 \cdot 0{,}5 = 4$. Podobno deljenje s številom med $0$ in $1$ rezultat poveča.« -/
theorem napaka_vedno_poveca {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h1 : b < 1) (n k : ℕ) (hk : 1 ≤ k) :
    8 * 1 = 8 ∧ (¬ ∀ i j : ℕ, i < i * j) ∧ n ≤ n * k ∧ 0 < a * b ∧ a * b < a ∧ (8 : ℝ) * 0.5 = 4 ∧ (4 : ℝ) < 8 ∧ a < a / b :=
  ⟨by norm_num, fun h => absurd (h 8 1) (by norm_num), Nat.le_mul_of_pos_right n hk, by positivity, (pod_ena ha hb).1.mpr h1,
    by norm_num, by norm_num, (pod_ena ha hb).2.mpr h1⟩

example := napaka_vedno_poveca (a := 8) (b := 0.5) (by norm_num) (by norm_num) (by norm_num) 8 2 (by norm_num)

/-- Pogoste napake: 6 gre v 2 ničkrat, 2,7 : 6 = 0,45; 4,5 je 27 : 6 in preizkus 4,5 · 6 = 27 ≠ 2,7 napako pokaže.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#napaka-nicla
besedilo: »Ker gre $6$ v $2$ ničkrat, se mora količnik začeti z $0{,}$, torej $0{,}45$. Preizkus z množenjem napako takoj pokaže.« -/
theorem napaka_nicla :
    2 / 6 = 0 ∧ (2.7 : ℝ) / 6 = 0.45 ∧ (27 : ℝ) / 6 = 4.5 ∧ (4.5 : ℝ) * 6 ≠ 2.7 ∧ (0.45 : ℝ) * 6 = 2.7 := by norm_num

/-- Pogoste napake: 6,3 : 7 = 0,9 je napačno, količnik ostane enak le, če pomnožimo oba člena: 6,3 : 0,7 = 63 : 7 = 9.
Splošno (a ≠ 0, b ≠ 0, k ≠ 0): če deljenec pomnožimo s k in delitelj z l, ostane količnik enak natanko tedaj, ko je k = l.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#napaka-le-delitelj
besedilo: »Količnik ostane enak le, če oba člena pomnožimo z istim številom: $63 : 7 = 9$.« -/
theorem napaka_le_delitelj {a b k l : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) (hl : l ≠ 0) :
    ((a * k) / (b * l) = a / b ↔ k = l) ∧ (6.3 : ℝ) / 7 = 0.9 ∧ (6.3 : ℝ) / 0.7 = 63 / 7 ∧ (63 : ℝ) / 7 = 9 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [div_eq_div_iff (mul_ne_zero hb hl) hb]
  constructor
  · intro h
    have : a * b * (k - l) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 (mul_ne_zero ha hb)
    · linarith
  · rintro rfl; ring

example := napaka_le_delitelj (a := 6.3) (b := 0.7) (k := 10) (l := 10) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: delitelj z n decimalkami postane pri množenju z 10ⁿ naravno število, količnik pa ostane enak.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#povzetek-deljenje
besedilo: »Pri deljenju z decimalnim številom deljenec in delitelj pomnožimo z istim številom ($10$, $100$ ali $1000$), da je delitelj naravno število.« -/
theorem povzetek_deljenje (a : ℝ) (b n : ℕ) : D b n * 10 ^ n = b ∧ a / D b n = (a * 10 ^ n) / b := by
  simp only [D]
  constructor
  · field_simp
  · rw [div_div_eq_mul_div]

/-! ## Drugače -/

/-- Na sliki: enotski kvadrat ima 10 · 10 = 100 kvadratkov po 0,01; presek 3 stolpcev in 2 vrstic ima 3 · 2 = 6
kvadratkov, zato 0,3 · 0,2 = 6 · 0,01 = 0,06.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#slika-presek
besedilo: »V preseku je $3 \cdot 2 = 6$ kvadratkov, vsak je velik $0{,}01$. Torej je $0{,}3 \cdot 0{,}2 = 0{,}06$.« -/
theorem slika_presek :
    (((Finset.range 10 ×ˢ Finset.range 10).filter (fun q => q.1 < 3 ∧ q.2 < 2)).card = 3 * 2) ∧ 3 * 2 = 6 ∧
      (Finset.range 10 ×ˢ Finset.range 10).card * (0.01 : ℝ) = 1 ∧ (6 : ℝ) * 0.01 = 0.06 ∧
      (0.3 : ℝ) * 0.2 = 0.06 := by
  refine ⟨by decide, by norm_num, ?_⟩
  norm_num

/-- Na sliki: 0,3 · 0,2 je manj od obeh faktorjev.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#slika-manjsi
besedilo: »Pokaže tudi, zakaj je zmnožek manjši od obeh faktorjev: presek je le majhen del kvadrata.« -/
theorem slika_manjsi : (0.3 : ℝ) * 0.2 < 0.3 ∧ (0.3 : ℝ) * 0.2 < 0.2 := by norm_num

/-- Na sliki: skok od 3,4 za sedem korakov po 0,1 pristane pri 4,1.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#slika-premica
besedilo: »$3{,}4 + 0{,}7$ pomeni skok od $3{,}4$ za sedem malih korakov. Pristanemo pri $4{,}1$.« -/
theorem slika_premica : (3.4 : ℝ) + 0.7 = 3.4 + 7 * 0.1 ∧ (3.4 : ℝ) + 0.7 = 4.1 := by norm_num

/-- Iz vsakdanjega življenja: 1,35 + 0,89 = 2,24 (135 + 89 = 224 centov).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kruh-mleko
besedilo: »$$1{,}35 + 0{,}89 = 2{,}24$$« -/
theorem kruh_mleko : (1.35 : ℝ) + 0.89 = 2.24 ∧ 135 + 89 = 224 := by norm_num

/-- Iz vsakdanjega življenja: 5,00 − 2,24 = 2,76.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#vracilo
besedilo: »Če plačaš s $5\,€$, ti vrnejo $5{,}00 - 2{,}24 = 2{,}76\,€$.« -/
theorem vracilo : (5.00 : ℝ) - 2.24 = 2.76 := by norm_num

/-- Iz vsakdanjega življenja: 3 · 1,80 = 5,40, saj je 3 · 180 centov 540 centov.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#sladoled
besedilo: »Trije enaki sladoledi po $1{,}80\,€$ stanejo $3 \cdot 1{,}80 = 5{,}40\,€$. Pomisli: $3 \cdot 180$ centov je $540$ centov.« -/
theorem sladoled : (3 : ℝ) * 1.80 = 5.40 ∧ 3 * 180 = 540 ∧ 3 * D 180 2 = D 540 2 := by norm_num [D]

/-- Iz vsakdanjega življenja: 9,60 : 4 = 2,40 in štirje enaki deli dajo spet 9,60.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#pica
besedilo: »Vsak da $9{,}60 : 4 = 2{,}40\,€$.« -/
theorem pica : (9.60 : ℝ) / 4 = 2.40 ∧ (4 : ℝ) * 2.40 = 9.60 := by norm_num

/-- Bolj natančno: 0,3 · 0,07 = 3/10 · 7/100 = 21/1000 = 0,021; 10 · 100 = 1000.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#ulomki-mnozenje
besedilo: »$0{,}3 \cdot 0{,}07 = \dfrac{3}{10} \cdot \dfrac{7}{100} = \dfrac{21}{1000} = 0{,}021$. Imenovalca se zmnožita: $10 \cdot 100 = 1000$, to pomeni tri decimalke.« -/
theorem ulomki_mnozenje :
    (0.3 : ℝ) * 0.07 = 3 / 10 * (7 / 100) ∧ (3 / 10 * (7 / 100) : ℝ) = 21 / 1000 ∧ (21 / 1000 : ℝ) = 0.021 ∧
      10 * 100 = 1000 ∧ D 21 3 = 0.021 := by
  norm_num [D]

/-- Bolj natančno: 0,4 + 0,25 = 40/100 + 25/100 = 65/100 = 0,65.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#ulomki-sestevanje
besedilo: »$0{,}4 + 0{,}25 = \dfrac{40}{100} + \dfrac{25}{100} = \dfrac{65}{100} = 0{,}65$.« -/
theorem ulomki_sestevanje :
    (0.4 : ℝ) + 0.25 = 40 / 100 + 25 / 100 ∧ (40 / 100 + 25 / 100 : ℝ) = 65 / 100 ∧ (65 / 100 : ℝ) = 0.65 := by
  norm_num

/-- Bolj natančno: (a · k) : (b · k) = a : b za k ≠ 0; 4,8 : 0,6 = 48 : 6 = 8; če pomnožimo z 10 le delitelj, je količnik
desetkrat manjši.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#ulomki-deljenje
besedilo: »Količnik se ne spremeni, če deljenec in delitelj pomnožimo z istim neničelnim številom: $4{,}8 : 0{,}6 = 48 : 6 = 8$. Če bi pomnožili le delitelj, bi delili z desetkrat večjim številom in dobili desetkrat manjši rezultat.« -/
theorem ulomki_deljenje {a b k : ℝ} (hk : k ≠ 0) :
    (∀ q : ℝ, q * (b * k) = a * k ↔ q * b = a) ∧ (a * k) / (b * k) = a / b ∧ (4.8 : ℝ) / 0.6 = 48 / 6 ∧ (48 : ℝ) / 6 = 8 ∧ a / (10 * b) = a / b / 10 :=
  ⟨isti_kolicnik hk, mul_div_mul_right a b hk, by norm_num, by norm_num, by rw [div_div, mul_comm]⟩

example := ulomki_deljenje (a := 4.8) (b := 0.6) (k := 10) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: decimalke se seštejejo, 0,4 · 0,3 = 0,12 (dve decimalki).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-dve-decimalki
besedilo: »Decimalke obeh faktorjev se seštejejo: $0{,}4 \cdot 0{,}3 = 0{,}12$ ima dve.« -/
theorem kviz_dve_decimalki :
    (0.4 : ℝ) = D 4 1 ∧ (0.3 : ℝ) = D 3 1 ∧ D 4 1 * D 3 1 = D 12 (1 + 1) ∧ (0.4 : ℝ) * 0.3 = 0.12 := by
  norm_num [D]

/-- Kviz 2: zmnožek dveh pozitivnih števil pod 1 ne more biti večji od 1.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-pod-ena
besedilo: »Zmnožek dveh števil pod $1$ ne more biti večji od $1$.« -/
theorem kviz_pod_ena {a b : ℝ} (ha : 0 < a) (ha1 : a < 1) (hb1 : b < 1) : ¬ 1 < a * b := by
  nlinarith

example := kviz_pod_ena (a := 0.4) (b := 0.3) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2: 0,7 je vsota 0,4 + 0,3, ne zmnožek.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-vsota
besedilo: »$0{,}7$ je vsota $0{,}4 + 0{,}3$, ne zmnožek.« -/
theorem kviz_vsota : (0.4 : ℝ) + 0.3 = 0.7 ∧ (0.4 : ℝ) * 0.3 ≠ 0.7 := by norm_num

/-- Kviz 2: 1 + 1 = 2 decimalki; s tremi (0,012) bi bil zmnožek napačen.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-ne-tri
besedilo: »Faktorja imata skupaj $1 + 1 = 2$ decimalki, ne tri.« -/
theorem kviz_ne_tri : 1 + 1 = 2 ∧ D 4 1 * D 3 1 = D (4 * 3) (1 + 1) ∧ D 4 1 * D 3 1 ≠ D (4 * 3) 3 := by
  norm_num [D]

/-- Kviz 2: 4 · 3 = 12, dve decimalki, 0,4 · 0,3 = 0,12.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-lan
besedilo: »$4 \cdot 3 = 12$, decimalki sta skupaj dve, zato $0{,}4 \cdot 0{,}3 = 0{,}12$.« -/
theorem kviz_lan : 4 * 3 = 12 ∧ (0.4 : ℝ) * 0.3 = D 12 2 ∧ (0.4 : ℝ) * 0.3 = 0.12 ∧ (0.4 : ℝ) * 0.3 ≠ 1.2 := by
  norm_num [D]

/-- Kviz 3: množenje s številom b med 0 in 1 pozitivno število a zmanjša (0 < a · b < a); 5 · 0,8 = 4 < 5.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-krat
besedilo: »Množenje s številom med $0$ in $1$ zmanjša: $5 \cdot 0{,}8 = 4$.« -/
theorem kviz_krat {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h1 : b < 1) :
    0 < a * b ∧ a * b < a ∧ (5 : ℝ) * 0.8 = 4 ∧ (4 : ℝ) < 5 :=
  ⟨by positivity, (pod_ena ha hb).1.mpr h1, by norm_num, by norm_num⟩

example := kviz_krat (a := 5) (b := 0.8) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: 5 + 0,8 = 5,8 > 5, a 5 : 0,8 je še več.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-plus
besedilo: »Vsota je $5{,}8$, kar je res več kot $5$, a deljenje z $0{,}8$ da še več.« -/
theorem kviz_plus : (5 : ℝ) + 0.8 = 5.8 ∧ (5.8 : ℝ) > 5 ∧ (5 : ℝ) / 0.8 > 5.8 := by norm_num

/-- Kviz 3: 5 − 0,8 = 4,2 < 5.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-minus
besedilo: »Razlika je $4{,}2$, manj kot $5$.« -/
theorem kviz_minus : (5 : ℝ) - 0.8 = 4.2 ∧ (4.2 : ℝ) < 5 := by norm_num

/-- Kviz 3: 5 : 0,8 = 50 : 8 = 6,25 je največji od štirih rezultatov; deljenje s številom med 0 in 1 vsako pozitivno število
poveča.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-najvec
besedilo: »$5 : 0{,}8 = 50 : 8 = 6{,}25$. Deljenje s številom med $0$ in $1$ rezultat poveča, zato je to največ.« -/
theorem kviz_najvec :
    (5 : ℝ) / 0.8 = 50 / 8 ∧ (50 : ℝ) / 8 = 6.25 ∧ (∀ a b : ℝ, 0 < a → 0 < b → b < 1 → a < a / b) ∧ (5 : ℝ) < 5 / 0.8 ∧
      ∀ x ∈ ([5 * 0.8, 5 + 0.8, 5 - 0.8] : List ℝ), x < 5 / 0.8 := by
  refine ⟨by norm_num, by norm_num, fun a b ha hb h1 => (pod_ena ha hb).2.mpr h1, by norm_num, ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro x (rfl | rfl | rfl) <;> norm_num

example := kviz_najvec.2.2.2.2 (5 + 0.8) (by simp)

/-- Kviz 4: 6,3 : 7 = 0,9 nastane, če pomnožimo le delitelj; prava vrednost 6,3 : 0,7 ni 0,9.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-le-delitelj
besedilo: »Pomnožil si le delitelj: $6{,}3 : 7 = 0{,}9$. Pomnožiti moraš oba člena.« -/
theorem kviz_le_delitelj : (0.7 : ℝ) * 10 = 7 ∧ (6.3 : ℝ) / 7 = 0.9 ∧ (6.3 : ℝ) / 0.7 ≠ 0.9 := by norm_num

/-- Kviz 4: deljenec · 100, delitelj · 10 da 630 : 7 = 90, kar ni pravi količnik.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-sto-deset
besedilo: »Deljenec si pomnožil s $100$, delitelj pa z $10$. Oba moraš pomnožiti z istim številom.« -/
theorem kviz_sto_deset : (6.3 * 100 : ℝ) / (0.7 * 10) = 90 ∧ (6.3 : ℝ) / 0.7 ≠ 90 := by norm_num

/-- Kviz 4: 6,3 : 0,7 = 63 : 7 = 9, preizkus 9 · 0,7 = 6,3.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-devet
besedilo: »Deljenec in delitelj pomnožimo z $10$: $63 : 7 = 9$. Preizkus: $9 \cdot 0{,}7 = 6{,}3$.« -/
theorem kviz_devet :
    (6.3 : ℝ) / 0.7 = (6.3 * 10) / (0.7 * 10) ∧ (6.3 * 10 : ℝ) / (0.7 * 10) = 63 / 7 ∧ (63 : ℝ) / 7 = 9 ∧
      (9 : ℝ) * 0.7 = 6.3 := by norm_num

/-- Kviz 5: 4,10 je vsota 1,6 + 2,5, ne zmnožek.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-vsota-cene
besedilo: »To je vsota $1{,}6 + 2{,}5$. Ceno za več kilogramov dobiš z množenjem.« -/
theorem kviz_vsota_cene : (1.6 : ℝ) + 2.5 = 4.10 ∧ (1.6 : ℝ) * 2.5 ≠ 4.10 := by norm_num

/-- Kviz 5: 16 · 25 = 400; faktorja 1,6 in 2,5 imata skupaj dve decimalki, zato zmnožek ni 40 (ena decimalka).
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-premalo-decimalk
besedilo: »Zmnožek $16 \cdot 25 = 400$ ima premalo decimalk. Faktorja imata skupaj dve.« -/
theorem kviz_premalo_decimalk :
    16 * 25 = 400 ∧ (1.6 : ℝ) = D 16 1 ∧ (2.5 : ℝ) = D 25 1 ∧ 1 + 1 = 2 ∧ (1.6 : ℝ) * 2.5 = D 400 2 ∧
      D 400 1 = 40 ∧ D 400 2 ≠ 40 := by
  norm_num [D]

/-- Kviz 5: tri decimalke bi dale 0,40; za več kot 2 kg po 1,6 plačaš več kot 3.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-ocena-cene
besedilo: »Zapisal si tri decimalke namesto dveh. Ocena: več kot $2\,\text{kg}$ po $1{,}6\,€$ mora stati več kot $3\,€$.« -/
theorem kviz_ocena_cene {x : ℝ} (hx : 2 < x) : D 400 3 = 0.40 ∧ 3 < x * 1.6 := by
  refine ⟨by norm_num [D], by linarith⟩

example := kviz_ocena_cene (x := 2.5) (by norm_num)

/-- Kviz 5: 16 · 25 = 400, dve decimalki, 1,6 · 2,5 = 4,00 = 4.
trditev: MAT-OS-6/racunanje-z-decimalnimi-stevili#kviz-jabolka
besedilo: »$16 \cdot 25 = 400$, dve decimalki: $1{,}6 \cdot 2{,}5 = 4{,}00 = 4$. Plačaš $4\,€$.« -/
theorem kviz_jabolka : 16 * 25 = 400 ∧ (1.6 : ℝ) * 2.5 = D 400 2 ∧ D 400 2 = 4.00 ∧ (4.00 : ℝ) = 4 := by
  norm_num [D]

end Evklid.Lekcije.MAT_OS_6.RacunanjeZDecimalnimiStevili
