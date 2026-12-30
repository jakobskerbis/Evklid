/-
vir: content/lessons/FIZ-SS-1/fizikalne-kolicine-in-enote.md
sha256: 57dc5c4f608c883efbae796c80d6caf288f29b16e34bb9bfb4b0bcfe92a87279
Model: enota je algebrski faktor (»Bolj natančno«): osnovne enote meter m, sekunda s in kilogram kg so poljubna realna
števila (kjer se krajšajo ali primerjajo, neničelna oziroma pozitivna), količina je zmnožek števila in enote. Predpone so
preslikave enot: `kilo u` = 10³·u, `centi u` = 10⁻²·u, `mili`, `mega`, `deci`, `deka` enako (preglednica v lekciji);
gram je `gram kg` = 10⁻³·kg, minuta 60·s, ura 3600·s, liter (deci m)³. Enakost »4,5 km = 4500 m« torej velja za vsako
vrednost metra. Vprašanje »koliko m² je …« je enačba a·enota = x·enota ↔ x = …. Zemljevid: razdalja v naravi je drugo število
merila krat razdalja na zemljevidu. »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: sedem osnovnih enot SI in njihova zgodovina, pomeni predpon in izpeljanih enot kot dogovori (tudi preglednica,
newton, 1 min = 60 s), sonda Mars Climate Orbiter in faktor 4,45, risbe in simulacija, menjava denarja, svetovni rekord in
drugi izmerjeni podatki, splošno načelo, da morata obe strani enačbe imeti isto enoto (dokazan je primer s = v·t),
kartografsko poimenovanje »manjše merilo«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.FizikalneKolicineInEnote

/-- mega = 10⁶ -/
noncomputable def mega (u : ℝ) : ℝ := 10 ^ 6 * u
/-- kilo = 10³ -/
noncomputable def kilo (u : ℝ) : ℝ := 10 ^ 3 * u
/-- deka = 10¹ -/
noncomputable def deka (u : ℝ) : ℝ := 10 ^ 1 * u
/-- deci = 10⁻¹ -/
noncomputable def deci (u : ℝ) : ℝ := 10 ^ (-1 : ℤ) * u
/-- centi = 10⁻² -/
noncomputable def centi (u : ℝ) : ℝ := 10 ^ (-2 : ℤ) * u
/-- mili = 10⁻³ -/
noncomputable def mili (u : ℝ) : ℝ := 10 ^ (-3 : ℤ) * u
/-- Gram: tisočina osnovne enote kilogram. -/
noncomputable def gram (kg : ℝ) : ℝ := 10 ^ (-3 : ℤ) * kg
/-- Liter: kubični decimeter. -/
noncomputable def liter (m : ℝ) : ℝ := deci m ^ 3
/-- Minuta. -/
noncomputable def minuta (s : ℝ) : ℝ := 60 * s
/-- Ura. -/
noncomputable def ura (s : ℝ) : ℝ := 3600 * s

set_option linter.unusedSimpArgs false

local macro "enote" : tactic =>
  `(tactic| first
    | (simp only [mega, kilo, deka, deci, centi, mili, gram, liter, minuta, ura]; done)
    | (simp only [mega, kilo, deka, deci, centi, mili, gram, liter, minuta, ura]; ring))

/-- Količina a·e je x enot e natanko tedaj, ko je x = a (e ≠ 0).
pomozno -/
theorem mera {q e : ℝ} (a x : ℝ) (he : e ≠ 0) (h : q = a * e) : q = x * e ↔ x = a := by
  rw [h, mul_left_inj' he, eq_comm]

/-! ## Uvod in predpone -/

/-- Uvod: tabla in navigacija kažeta isto razdaljo; 8 cm v merilu 1 : 25 000.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#uvod
besedilo: »izmeriš pot do koče: $8\,\text{cm}$. V naravi je to $200\,000\,\text{cm}$ ali $2\,\text{km}$.« -/
theorem uvod (m : ℝ) : 25000 * (8 * centi m) = 200000 * centi m ∧ 200000 * centi m = 2 * kilo m ∧
    800 * m = 0.8 * kilo m := by
  refine ⟨by ring, by enote, by enote⟩

/-- 4. Enota brez predpone in dekagram.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#dekagram
besedilo: »saj je $10^0 = 1$. Pri $1$ je deka: v trgovini srečaš dekagram, $1\,\text{dag} = 10\,\text{g}$.« -/
theorem dekagram (kg : ℝ) : (10 : ℝ) ^ 0 = 1 ∧ deka (gram kg) = 10 * gram kg := ⟨by norm_num, by enote⟩

/-- 4. Korak na premici eksponentov: iz 10ⁿ v 10ⁿ⁺¹; od mili (−3) do kilo (3) je šest korakov.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#koraki
besedilo: »Vsak korak v desno pomeni desetkrat večjo enoto. Med mili in kilo je šest korakov, zato je kilometer $10^6$-krat daljši od milimetra.« -/
theorem koraki (m : ℝ) : (∀ n : ℤ, (10 : ℝ) ^ (n + 1) = 10 * 10 ^ n) ∧ (3 : ℤ) - (-3) = 6 ∧ kilo m = 10 ^ 6 * mili m := by
  refine ⟨fun n => ?_, by norm_num, by enote⟩
  rw [zpow_add₀ (by norm_num), zpow_one, mul_comm]

/-- Premisli: od centi (−2) do kilo (3) je pet korakov.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#centimetri-v-kilometru
besedilo: »Med $-2$ in $3$ je pet korakov, torej $1\,\text{km} = 10^5\,\text{cm} = 100\,000\,\text{cm}$. Zato je $8\,\text{cm}$ na zemljevidu $1 : 25\,000$ enako $200\,000\,\text{cm} = 2\,\text{km}$.« -/
theorem centimetri_v_kilometru (m : ℝ) : (3 : ℤ) - (-2) = 5 ∧ 1 * kilo m = 10 ^ 5 * centi m ∧
    10 ^ 5 * centi m = 100000 * centi m ∧ 25000 * (8 * centi m) = 200000 * centi m ∧ 200000 * centi m = 2 * kilo m := by
  refine ⟨by norm_num, by enote, by ring, by ring, by enote⟩

/-- 4. Merilo 1 : 50 000 namesto 1 : 25 000: dvakratna razdalja za vsako dolžino x na zemljevidu; 1 cm in 8 cm.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#merilo
besedilo: »premica postane dvakrat strmejša: en centimeter zdaj pomeni $500\,\text{m}$ namesto $250\,\text{m}$, zato istih $8\,\text{cm}$ pomeni $4\,\text{km}$.« -/
theorem merilo (m : ℝ) : (∀ x : ℝ, 50000 * x = 2 * (25000 * x)) ∧ 50000 * (1 * centi m) = 500 * m ∧
    25000 * (1 * centi m) = 250 * m ∧ 50000 * (8 * centi m) = 4 * kilo m := by
  refine ⟨fun x => by ring, by enote, by enote, by enote⟩

/-- 4. Primer s kilometrom in milimetrom.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#km-mm
besedilo: »$1\,\text{km} = 10^3\,\text{m} = 1000\,\text{m}$ in $1\,\text{mm} = 10^{-3}\,\text{m} = 0{,}001\,\text{m}$.« -/
theorem km_mm (m : ℝ) : 1 * kilo m = 10 ^ 3 * m ∧ 10 ^ 3 * m = 1000 * m ∧ 1 * mili m = 10 ^ (-3 : ℤ) * m ∧
    10 ^ (-3 : ℤ) * m = 0.001 * m := by
  refine ⟨by enote, by ring, by enote, by ring⟩

/-- 5. Zgled pretvorbe.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#mm-250
besedilo: »$$250\,\text{mm} = 250 \cdot 10^{-3}\,\text{m} = 0{,}25\,\text{m}$$« -/
theorem mm_250 (m : ℝ) : 250 * mili m = 250 * 10 ^ (-3 : ℤ) * m ∧ 250 * 10 ^ (-3 : ℤ) * m = 0.25 * m := by
  refine ⟨by enote, by ring⟩

/-- 5. Desetiška potenca in predpona.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#potenca
besedilo: »$0{,}0025\,\text{m} = 2{,}5 \cdot 10^{-3}\,\text{m}$. Potenco $10^{-3}$ lahko nato zamenjaš s predpono: $2{,}5\,\text{mm}$.« -/
theorem potenca (m : ℝ) : 0.0025 * m = 2.5 * 10 ^ (-3 : ℤ) * m ∧ 2.5 * 10 ^ (-3 : ℤ) * m = 2.5 * mili m := by
  refine ⟨by ring, by enote⟩

/-! ## Ploščine in prostornine -/

/-- 6. Kvadratki so pari (vrsta, stolpec): 10 vrst po 10, skupaj 100; 1 dm² = 100 cm², čeprav 1 dm = 10 cm.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#kvadratni-dm
besedilo: »V vsaki vrsti je $10$ kvadratkov, vrst je $10$, skupaj $100$. Torej $1\,\text{dm}^2 = 100\,\text{cm}^2$, čeprav je $1\,\text{dm}$ le $10\,\text{cm}$. Pri kocki s stranico $1\,\text{dm}$ zložiš $10$ takih plasti eno na drugo:« -/
theorem kvadratni_dm (m : ℝ) : (∀ i : Fin 10, (Finset.univ.filter fun p : Fin 10 × Fin 10 => p.1 = i).card = 10) ∧
    Fintype.card (Fin 10 × Fin 10) = 100 ∧ 1 * deci m ^ 2 = 100 * centi m ^ 2 ∧ 1 * deci m = 10 * centi m := by
  refine ⟨by decide, by simp, by enote, by enote⟩

/-- 6. Kockice so trojice: 10 plasti po 100.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#plasti
besedilo: »| $10$ plasti | $10 \cdot 100 = 1000$ |« -/
theorem plasti : Fintype.card (Fin 10 × (Fin 10 × Fin 10)) = 10 * Fintype.card (Fin 10 × Fin 10) ∧
    10 * Fintype.card (Fin 10 × Fin 10) = 10 * 100 ∧ 10 * 100 = 1000 := by
  simp

/-- 6. Kubični decimeter; faktor 10 za vsako stranico.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#kubicni-dm
besedilo: »Torej $1\,\text{dm}^3 = 1000\,\text{cm}^3$: vsaka od treh stranic prinese faktor $10$.« -/
theorem kubicni_dm (m : ℝ) : 1 * deci m ^ 3 = 1000 * centi m ^ 3 ∧ deci m = 10 * centi m ∧
    ∀ a b c : ℝ, (10 * a) * (10 * b) * (10 * c) = 10 * 10 * 10 * (a * b * c) := by
  refine ⟨by enote, by enote, fun a b c => by ring⟩

/-- Premisli: koliko cm² je 1 m² (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#kvadratni-m
besedilo: »$10\,000\,\text{cm}^2$. Stranica $1\,\text{m}$ meri $100\,\text{cm}$, kvadrat ima $100$ vrst po $100$ kvadratkov, in $100 \cdot 100 = 10\,000$.« -/
theorem kvadratni_m (m : ℝ) (hm : m ≠ 0) (x : ℝ) : (1 * m ^ 2 = x * centi m ^ 2 ↔ x = 10000) ∧ 1 * m = 100 * centi m ∧
    Fintype.card (Fin 100 × Fin 100) = 100 * 100 ∧ 100 * 100 = 10000 := by
  refine ⟨mera _ _ ?_ (by enote), by enote, by simp, by norm_num⟩
  unfold centi; positivity

example := kvadratni_m 1 (by norm_num) 10000

/-- 6. Stopnica (deci na enoto, centi na deci) pri ploščini pomeni faktor 100, pri dolžini 10.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#stopnica
besedilo: »vsaka stopnica pomeni faktor $100$, ne $10$.« -/
theorem stopnica (m : ℝ) : m ^ 2 = 100 * deci m ^ 2 ∧ deci m ^ 2 = 100 * centi m ^ 2 ∧ centi m ^ 2 = 100 * mili m ^ 2 ∧
    ∀ u : ℝ, (10 * u) ^ 2 = 100 * u ^ 2 := by
  refine ⟨by enote, by enote, by enote, fun u => by ring⟩

/-- 6. Kvadratni centimeter.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#cm2
besedilo: »$$1\,\text{cm}^2 = (10^{-2}\,\text{m})^2 = 10^{-4}\,\text{m}^2$$« -/
theorem cm2 (m : ℝ) : 1 * centi m ^ 2 = (10 ^ (-2 : ℤ) * m) ^ 2 ∧ (10 ^ (-2 : ℤ) * m) ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 := by
  refine ⟨by enote, by ring⟩

/-- 6. Kubični centimeter.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#cm3
besedilo: »$$1\,\text{cm}^3 = (10^{-2}\,\text{m})^3 = 10^{-6}\,\text{m}^3$$« -/
theorem cm3 (m : ℝ) : 1 * centi m ^ 3 = (10 ^ (-2 : ℤ) * m) ^ 3 ∧ (10 ^ (-2 : ℤ) * m) ^ 3 = 10 ^ (-6 : ℤ) * m ^ 3 := by
  refine ⟨by enote, by ring⟩

/-! ## Čas, hitrost, gostota -/

/-- 8. Kilometer na uro; pretvorba hitrosti x km/h v y m/s v obe smeri (m, s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#kmh
besedilo: »**8. Pretvarjanje hitrosti.** Velja $1\,\dfrac{\text{km}}{\text{h}} = \dfrac{1000\,\text{m}}{3600\,\text{s}} = \dfrac{1}{3{,}6}\,\dfrac{\text{m}}{\text{s}}$. Torej iz $\text{km/h}$ v $\text{m/s}$ **delimo** s $3{,}6$, v obratno smer **množimo** s $3{,}6$.« -/
theorem kmh (m s : ℝ) (hm : m ≠ 0) (hs : s ≠ 0) (x y : ℝ) : kilo m / ura s = 1000 * m / (3600 * s) ∧
    1000 * m / (3600 * s) = 1 / 3.6 * (m / s) ∧ (x * (kilo m / ura s) = y * (m / s) ↔ y = x / 3.6) ∧
    (x * (kilo m / ura s) = y * (m / s) ↔ x = y * 3.6) := by
  have h : x * (kilo m / ura s) = y * (m / s) ↔ y = x / 3.6 := mera _ _ (div_ne_zero hm hs) (by enote)
  refine ⟨by enote, by ring, h, h.trans ⟨fun e => by rw [e]; ring, fun e => by rw [e]; ring⟩⟩

example := kmh 1 1 (by norm_num) (by norm_num) 72 20

/-- 8. Slika: 72 in 36 km/h.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#hitrost-72
besedilo: »Pri $36\,\text{km/h}$ (polovica od $72\,\text{km/h}$) je tudi hitrost v $\text{m/s}$ polovična: $10\,\text{m/s}$, saj je pretvorba sorazmerje.« -/
theorem hitrost_72 (m s : ℝ) : 36 * (kilo m / ura s) = 10 * (m / s) ∧ 72 * (kilo m / ura s) = 20 * (m / s) ∧
    (36 : ℝ) = 72 / 2 ∧ (10 : ℝ) = 20 / 2 ∧ ∀ c x : ℝ, (c * x) / 3.6 = c * (x / 3.6) := by
  refine ⟨by enote, by enote, by norm_num, by norm_num, fun c x => by ring⟩

/-- 9. Gram in kubični centimeter v osnovnih enotah.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#gostota-enoti
besedilo: »Ker je $1\,\text{g} = 10^{-3}\,\text{kg}$ in $1\,\text{cm}^3 = 10^{-6}\,\text{m}^3$« -/
theorem gostota_enoti (m kg : ℝ) : 1 * gram kg = 10 ^ (-3 : ℤ) * kg ∧ 1 * centi m ^ 3 = 10 ^ (-6 : ℤ) * m ^ 3 := by
  refine ⟨by enote, by enote⟩

/-- 9. Gostota vode (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#gostota
besedilo: »$$1\,\frac{\text{g}}{\text{cm}^3} = \frac{10^{-3}\,\text{kg}}{10^{-6}\,\text{m}^3} = 1000\,\frac{\text{kg}}{\text{m}^3}$$« -/
theorem gostota (m kg : ℝ) (hm : m ≠ 0) : 1 * (gram kg / centi m ^ 3) = 10 ^ (-3 : ℤ) * kg / (10 ^ (-6 : ℤ) * m ^ 3) ∧
    10 ^ (-3 : ℤ) * kg / (10 ^ (-6 : ℤ) * m ^ 3) = 1000 * (kg / m ^ 3) := by
  have h := (cm3 m).1.trans (cm3 m).2
  rw [one_mul] at h
  refine ⟨by rw [h, gram, one_mul], ?_⟩
  field_simp; norm_num [mul_comm]

example := gostota 1 1 (by norm_num)

/-- 9. Kilogram je 10³ gramov, kubični meter pa 10⁶ kubičnih centimetrov.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#gostota-razlaga
besedilo: »Število se poveča, čeprav je kilogram večji od grama: kubični meter je namreč še veliko večji od kubičnega centimetra.« -/
theorem gostota_razlaga (m kg : ℝ) : kg = 1000 * gram kg ∧ m ^ 3 = 1000000 * centi m ^ 3 ∧ (1000 : ℝ) < 1000000 ∧
    (1000000 / 1000 : ℝ) = 1000 := by
  refine ⟨by enote, by enote, by norm_num, by norm_num⟩

/-! ## Primer 1 -/

/-- Primer 1, obrazca.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p1-obrazec
besedilo: »$1\,\text{km} = 10^3\,\text{m}$, $1\,\text{g} = 10^{-3}\,\text{kg}$« -/
theorem p1_obrazec (m kg : ℝ) : 1 * kilo m = 10 ^ 3 * m ∧ 1 * gram kg = 10 ^ (-3 : ℤ) * kg := by
  refine ⟨by enote, by enote⟩

/-- Primer 1, 1. korak.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p1-1
besedilo: »Predpona $\text{k}$ pomeni $10^3$: $4{,}5\,\text{km} = 4{,}5 \cdot 10^3\,\text{m} = 4500\,\text{m}$.« -/
theorem p1_1 (m : ℝ) : 4.5 * kilo m = 4.5 * 10 ^ 3 * m ∧ 4.5 * 10 ^ 3 * m = 4500 * m := by
  refine ⟨by enote, by ring⟩

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p1-2
besedilo: »Ker je $1\,\text{g} = 10^{-3}\,\text{kg}$, velja $730\,\text{g} = 730 \cdot 10^{-3}\,\text{kg} = 0{,}73\,\text{kg}$.« -/
theorem p1_2 (kg : ℝ) : 1 * gram kg = 10 ^ (-3 : ℤ) * kg ∧ 730 * gram kg = 730 * 10 ^ (-3 : ℤ) * kg ∧
    730 * 10 ^ (-3 : ℤ) * kg = 0.73 * kg := by
  refine ⟨by enote, by enote, by ring⟩

/-- Primer 1, 3. korak: ista pozitivna količina q ima v metrih večje število kot v kilometrih, v kilogramih manjše kot v
gramih.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p1-3
besedilo: »kilometer je veliko več kot meter, zato mora biti število v metrih večje. Gram je manj kot kilogram, zato mora biti število v kilogramih manjše.« -/
theorem p1_3 (m kg : ℝ) (hm : 0 < m) (hkg : 0 < kg) : m < kilo m ∧ gram kg < kg ∧
    (∀ x y : ℝ, 0 < x → x * kilo m = y * m → x < y) ∧ ∀ x y : ℝ, 0 < x → x * gram kg = y * kg → y < x := by
  have hk : kilo m = 1000 * m := by enote
  have hg : gram kg = kg / 1000 := by enote
  rw [hk, hg]
  refine ⟨by linarith, by linarith, fun x y hx h => ?_, fun x y hx h => ?_⟩
  · have : y = 1000 * x := mul_right_cancel₀ hm.ne' (by linarith)
    linarith
  · have : y = x / 1000 := mul_right_cancel₀ hkg.ne' (by linarith)
    linarith

example := (p1_3 1 1 (by norm_num) (by norm_num)).2.2.1 4.5 4500 (by norm_num) (by enote)
example := (p1_3 1 1 (by norm_num) (by norm_num)).2.2.2 730 0.73 (by norm_num) (by enote)

/-- Primer 1, odgovor: števili sta natanko določeni (m, kg ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p1-4
besedilo: »$4{,}5\,\text{km} = 4500\,\text{m}$ in $730\,\text{g} = 0{,}73\,\text{kg}$.« -/
theorem p1_4 (m kg x y : ℝ) (hm : m ≠ 0) (hkg : kg ≠ 0) : (4.5 * kilo m = x * m ↔ x = 4500) ∧
    (730 * gram kg = y * kg ↔ y = 0.73) := ⟨mera _ _ hm (by enote), mera _ _ hkg (by enote)⟩

example := p1_4 1 1 4500 0.73 (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Primer 2, obrazca.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p2-obrazec
besedilo: »$1\,\text{cm}^2 = (10^{-2}\,\text{m})^2 = 10^{-4}\,\text{m}^2$, $1\,\text{L} = 1\,\text{dm}^3 = (10^{-1}\,\text{m})^3 = 10^{-3}\,\text{m}^3$« -/
theorem p2_obrazec (m : ℝ) : 1 * centi m ^ 2 = (10 ^ (-2 : ℤ) * m) ^ 2 ∧ (10 ^ (-2 : ℤ) * m) ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 ∧
    1 * liter m = 1 * deci m ^ 3 ∧ 1 * deci m ^ 3 = (10 ^ (-1 : ℤ) * m) ^ 3 ∧
    (10 ^ (-1 : ℤ) * m) ^ 3 = 10 ^ (-3 : ℤ) * m ^ 3 := by
  refine ⟨by enote, by ring, by enote, by enote, by ring⟩

/-- Primer 2, 1. korak.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p2-1
besedilo: »faktor $10^{-2}$ velja za vsako od obeh stranic: $(10^{-2})^2 = 10^{-4}$. Torej $350\,\text{cm}^2 = 350 \cdot 10^{-4}\,\text{m}^2 = 0{,}035\,\text{m}^2$.« -/
theorem p2_1 (m : ℝ) : (∀ a b : ℝ, (10 ^ (-2 : ℤ) * a) * (10 ^ (-2 : ℤ) * b) = (10 ^ (-2 : ℤ)) ^ 2 * (a * b)) ∧
    ((10 : ℝ) ^ (-2 : ℤ)) ^ 2 = 10 ^ (-4 : ℤ) ∧ 350 * centi m ^ 2 = 350 * 10 ^ (-4 : ℤ) * m ^ 2 ∧
    350 * 10 ^ (-4 : ℤ) * m ^ 2 = 0.035 * m ^ 2 := by
  refine ⟨fun a b => by ring, by norm_num, by enote, by ring⟩

/-- Primer 2, 2. korak.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p2-2
besedilo: »Ker je $1\,\text{dm} = 10^{-1}\,\text{m}$, je $1\,\text{dm}^3 = (10^{-1}\,\text{m})^3 = 10^{-3}\,\text{m}^3$.« -/
theorem p2_2 (m : ℝ) : 1 * deci m = 10 ^ (-1 : ℤ) * m ∧ 1 * deci m ^ 3 = (10 ^ (-1 : ℤ) * m) ^ 3 ∧
    (10 ^ (-1 : ℤ) * m) ^ 3 = 10 ^ (-3 : ℤ) * m ^ 3 := by
  refine ⟨by enote, by enote, by ring⟩

/-- Primer 2, 3. korak.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p2-3
besedilo: »$2{,}5\,\text{L} = 2{,}5 \cdot 10^{-3}\,\text{m}^3 = 0{,}0025\,\text{m}^3$.« -/
theorem p2_3 (m : ℝ) : 2.5 * liter m = 2.5 * 10 ^ (-3 : ℤ) * m ^ 3 ∧ 2.5 * 10 ^ (-3 : ℤ) * m ^ 3 = 0.0025 * m ^ 3 := by
  refine ⟨by enote, by ring⟩

/-- Primer 2, odgovor (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p2-4
besedilo: »$350\,\text{cm}^2 = 0{,}035\,\text{m}^2$ in $2{,}5\,\text{L} = 0{,}0025\,\text{m}^3$.« -/
theorem p2_4 (m x y : ℝ) (hm : m ≠ 0) : (350 * centi m ^ 2 = x * m ^ 2 ↔ x = 0.035) ∧
    (2.5 * liter m = y * m ^ 3 ↔ y = 0.0025) :=
  ⟨mera _ _ (pow_ne_zero 2 hm) (by enote), mera _ _ (pow_ne_zero 3 hm) (by enote)⟩

example := p2_4 1 0.035 0.0025 (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazci: iz v = s/t (t ≠ 0, v ≠ 0) sledita pot in čas.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p3-obrazec
besedilo: »$1\,\dfrac{\text{km}}{\text{h}} = \dfrac{1000\,\text{m}}{3600\,\text{s}}$, $s = v \cdot t$, $t = \dfrac{s}{v}$, $1\,\text{h} = 60\,\text{min}$« -/
theorem p3_obrazec (m s : ℝ) (v d t : ℝ) (ht : t ≠ 0) (hv : v ≠ 0) (h : v = d / t) :
    1 * (kilo m / ura s) = 1000 * m / (3600 * s) ∧ d = v * t ∧ t = d / v ∧ 1 * ura s = 60 * minuta s := by
  have e : d = v * t := by rw [h]; field_simp
  exact ⟨by enote, e, by rw [e]; field_simp, by enote⟩

example := p3_obrazec 1 1 30 60 2 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p3-1
besedilo: »hitrost pretvorimo v $\text{m/s}$ (delimo s $3{,}6$): $v = 130 : 3{,}6\,\dfrac{\text{m}}{\text{s}} \approx 36{,}1\,\dfrac{\text{m}}{\text{s}}$.« -/
theorem p3_1 (m s : ℝ) : 130 * (kilo m / ura s) = 130 / 3.6 * (m / s) ∧ |(130 / 3.6 : ℝ) - 36.1| < 0.05 := by
  refine ⟨by enote, by rw [abs_lt]; norm_num⟩

/-- Primer 3, 2. korak: pot v 2 s s hitrostjo 130 km/h (s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p3-2
besedilo: »Pot je hitrost krat čas (iz osnovne šole): $s_1 = v \cdot t_1 = 130 \cdot 2 : 3{,}6\,\text{m} \approx 72{,}2\,\text{m}$. Računamo z nezaokroženim količnikom, rezultat pa zaokrožimo na cel meter: približno $72\,\text{m}$.« -/
theorem p3_2 (m s : ℝ) (hs : s ≠ 0) : 130 * (kilo m / ura s) * (2 * s) = 130 * 2 / 3.6 * m ∧
    |(130 * 2 / 3.6 : ℝ) - 72.2| < 0.05 ∧ |(130 * 2 / 3.6 : ℝ) - 72| < 0.5 := by
  refine ⟨?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩
  rw [(p3_1 m s).1]; field_simp

example := p3_2 1 1 (by norm_num)

/-- Primer 3, 3. korak: krajšanje enot (s ≠ 0); 72,2 m je med 2,8 in 3 dolžinami bazena.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p3-3
besedilo: »$\dfrac{\text{m}}{\text{s}} \cdot \text{s} = \text{m}$. To so skoraj tri dolžine $25$-metrskega bazena.« -/
theorem p3_3 (m s : ℝ) (hs : s ≠ 0) : m / s * s = m ∧ 2.8 < (130 * 2 / 3.6 / 25 : ℝ) ∧ (130 * 2 / 3.6 / 25 : ℝ) < 3 :=
  ⟨by field_simp, by norm_num, by norm_num⟩

example := p3_3 1 1 (by norm_num)

/-- Primer 3, 4. korak (m, s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p3-4
besedilo: »$t_2 = \dfrac{s_2}{v} = \dfrac{195\,\text{km}}{130\,\text{km/h}} = 1{,}5\,\text{h}$.« -/
theorem p3_4 (m s : ℝ) (hm : m ≠ 0) (hs : s ≠ 0) : 195 * kilo m / (130 * (kilo m / ura s)) = 1.5 * ura s := by
  unfold kilo ura; field_simp; norm_num

example := p3_4 1 1 (by norm_num) (by norm_num)

/-- Primer 3, 5. korak: ura ima 60 in ne 100 minut (s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p3-5
besedilo: »Ura ima $60$ minut, ne $100$: $1{,}5\,\text{h} = 1{,}5 \cdot 60\,\text{min} = 90\,\text{min}$.« -/
theorem p3_5 (s : ℝ) (hs : s ≠ 0) : (∀ x, ura s = x * minuta s ↔ x = 60) ∧ 1.5 * ura s = 1.5 * 60 * minuta s ∧
    1.5 * 60 * minuta s = 90 * minuta s := by
  refine ⟨fun x => mera _ _ (by unfold minuta; positivity) (by enote), by enote, by ring⟩

example := p3_5 1 (by norm_num)

/-- Primer 3, odgovor (m, s ≠ 0): pot je x metrov, x se zaokroži na 72; čas vožnje je 90 minut.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p3-6
besedilo: »v dveh sekundah avto prevozi približno $72\,\text{m}$ na slepo, vožnja po $195\,\text{km}$ pa traja $90\,\text{min}$.« -/
theorem p3_6 (m s x y : ℝ) (hm : m ≠ 0) (hs : s ≠ 0) (h₁ : 130 * (kilo m / ura s) * (2 * s) = x * m)
    (h₂ : 195 * kilo m = 130 * (kilo m / ura s) * (y * minuta s)) : |x - 72| < 0.5 ∧ y = 90 := by
  rw [(p3_2 m s hs).1] at h₁
  have hx := mul_right_cancel₀ hm h₁
  refine ⟨by rw [← hx]; exact (p3_2 m s hs).2.2, ?_⟩
  unfold kilo ura minuta at h₂
  field_simp at h₂
  linarith

example := p3_6 1 1 (130 * 2 / 3.6) 90 (by norm_num) (by norm_num) (by enote) (by enote)

/-! ## Primer 4: zemljevid -/

/-- Primer 4, obrazci: merilo 1 : 50 000 in enote.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p4-obrazec
besedilo: »$s_n = 50\,000 \cdot s_z$, nato $1\,\text{cm} = 10^{-2}\,\text{m}$ in $1\,\text{m} = 10^{-3}\,\text{km}$« -/
theorem p4_obrazec (m sz sn : ℝ) (h : sz / sn = 1 / 50000) (hn : sn ≠ 0) : sn = 50000 * sz ∧
    1 * centi m = 10 ^ (-2 : ℤ) * m ∧ 1 * m = 10 ^ (-3 : ℤ) * kilo m := by
  refine ⟨?_, by enote, by enote⟩
  rw [div_eq_div_iff hn (by norm_num)] at h; linarith

example := p4_obrazec 1 6.4 320000 (by norm_num) (by norm_num)

/-- Primer 4, 1. korak.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p4-1
besedilo: »$s_n = 50\,000 \cdot 6{,}4\,\text{cm} = 320\,000\,\text{cm}$.« -/
theorem p4_1 (m : ℝ) : 50000 * (6.4 * centi m) = 320000 * centi m := by ring

/-- Primer 4, odgovor (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#p4-2
besedilo: »$320\,000 \cdot 10^{-2}\,\text{m} = 3200\,\text{m}$ in $3200 \cdot 10^{-3}\,\text{km} = 3{,}2\,\text{km}$. Koči sta $3{,}2\,\text{km}$ narazen.« -/
theorem p4_2 (m : ℝ) (hm : m ≠ 0) : 320000 * centi m = 320000 * 10 ^ (-2 : ℤ) * m ∧
    320000 * 10 ^ (-2 : ℤ) * m = 3200 * m ∧ 3200 * m = 3200 * 10 ^ (-3 : ℤ) * kilo m ∧
    3200 * 10 ^ (-3 : ℤ) * kilo m = 3.2 * kilo m ∧ ∀ x, 50000 * (6.4 * centi m) = x * kilo m ↔ x = 3.2 := by
  refine ⟨by enote, by ring, by enote, by ring, fun x => mera _ _ (by unfold kilo; positivity) (by enote)⟩

example := p4_2 1 (by norm_num)

/-! ## Pogoste napake -/

/-- Napaka 1: kilogram je že osnovna enota, 1000 gramov.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#n-gram
besedilo: »osnovna enota SI je že kilogram. Pravilno: v formule vstavljaj maso v $\text{kg}$, npr. $730\,\text{g} = 0{,}73\,\text{kg}$.« -/
theorem n_gram (kg : ℝ) : kilo (gram kg) = kg ∧ 730 * gram kg = 0.73 * kg := by refine ⟨by enote, by enote⟩

/-- Napaka 2: 500 · 1000 = 500 000 je napačno število kilometrov, pravo je 0,5 (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#n-smer
besedilo: »Tako dobiš $500\,000\,\text{km}$, kar je absurdno. Večja enota pomeni manj enot, zato mora biti število manjše: $500\,\text{m} = 0{,}5\,\text{km}$.« -/
theorem n_smer (m : ℝ) (hm : m ≠ 0) : (500 * 1000 : ℝ) = 500000 ∧ 500 * m ≠ 500000 * kilo m ∧ 500 * m = 0.5 * kilo m ∧
    (0.5 : ℝ) < 500 := by
  have h := mera (q := 500 * m) (e := kilo m) 0.5 500000 (by unfold kilo; positivity) (by enote)
  exact ⟨by norm_num, fun e => by have := h.1 e; norm_num at this, by enote, by norm_num⟩

example := n_smer 1 (by norm_num)

/-- Napaka 3: 1 cm² ni 10⁻² m² (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#n-ploscina
besedilo: »Kvadrat ima dve stranici in pretvoriti moraš obe, kot kaže mreža zgoraj. Pravilno: $(10^{-2})^2 = 10^{-4}$, torej $1\,\text{cm}^2 = 10^{-4}\,\text{m}^2$.« -/
theorem n_ploscina (m : ℝ) (hm : m ≠ 0) : ((10 : ℝ) ^ (-2 : ℤ)) ^ 2 = 10 ^ (-4 : ℤ) ∧
    1 * centi m ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 ∧ 1 * centi m ^ 2 ≠ 10 ^ (-2 : ℤ) * m ^ 2 := by
  have h := mera (q := 1 * centi m ^ 2) (e := m ^ 2) (10 ^ (-4 : ℤ)) (10 ^ (-2 : ℤ)) (pow_ne_zero 2 hm) (by enote)
  exact ⟨by norm_num, by enote, fun e => by have := h.1 e; norm_num at this⟩

example := n_ploscina 1 (by norm_num)

/-- Napaka 4: 1,5 h ni 150 min (s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#n-cas
besedilo: »**Čas pretvarjaš s $100$.** »$1{,}5\,\text{h}$ je $150\,\text{min}$.« Ura nima $100$ minut, ampak $60$; minute in ure niso desetiške. Pravilno: $1{,}5 \cdot 60 = 90\,\text{min}$.« -/
theorem n_cas (s : ℝ) (hs : s ≠ 0) : ura s = 60 * minuta s ∧ (1.5 * 60 : ℝ) = 90 ∧ 1.5 * ura s = 90 * minuta s ∧
    1.5 * ura s ≠ 150 * minuta s := by
  have h := mera (q := 1.5 * ura s) (e := minuta s) 90 150 (by unfold minuta; positivity) (by enote)
  exact ⟨by enote, by norm_num, by enote, fun e => by have := h.1 e; norm_num at this⟩

example := n_cas 1 (by norm_num)

/-- Napaka 5: 5 Mm je 5·10⁶ m, 5 mm je 5·10⁻³ m; razlikujeta se za faktor 10⁹.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#n-mega
besedilo: »Velika črka $\text{M}$ pomeni mega ($10^6$), mala $\text{m}$ mili ($10^{-3}$).« -/
theorem n_mega (m : ℝ) (hm : m ≠ 0) : 5 * mega m = 5 * 10 ^ 6 * m ∧ 5 * mili m = 5 * 10 ^ (-3 : ℤ) * m ∧
    5 * mega m = 10 ^ 9 * (5 * mili m) ∧ 5 * mega m ≠ 5 * mili m := by
  refine ⟨by enote, by enote, by enote, fun e => hm ?_⟩
  unfold mega mili at e; norm_num at e; linarith

example := n_mega 1 (by norm_num)

/-! ## Povzetek in drugače -/

/-- Povzetek: predpona se potencira skupaj z enoto.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#pov-potence
besedilo: »Pri ploščinah in prostorninah potenco predpone potenciramo ($\text{cm}^2 \to 10^{-4}$, $\text{cm}^3 \to 10^{-6}$).« -/
theorem pov_potence (m : ℝ) : centi m ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 ∧ centi m ^ 3 = 10 ^ (-6 : ℤ) * m ^ 3 ∧
    ∀ (p u : ℝ) (n : ℕ), (p * u) ^ n = p ^ n * u ^ n := by
  refine ⟨by enote, by enote, fun p u n => mul_pow p u n⟩

/-- Povzetek: hitrost x km/h (m, s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#pov-hitrost
besedilo: »Iz $\text{km/h}$ v $\text{m/s}$ delimo s $3{,}6$.« -/
theorem pov_hitrost (m s x y : ℝ) (hm : m ≠ 0) (hs : s ≠ 0) : x * (kilo m / ura s) = y * (m / s) ↔ y = x / 3.6 :=
  (kmh m s hm hs x y).2.2.1

example := pov_hitrost 1 1 72 20 (by norm_num) (by norm_num)

/-- Analogija: ploščina, menjava za vsako stranico.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#tecaj-ploscine
besedilo: »tečaj med $\text{m}^2$ in $\text{cm}^2$ enak $100 \cdot 100 = 10\,000$.« -/
theorem tecaj_ploscine (m : ℝ) : m ^ 2 = (100 * 100) * centi m ^ 2 ∧ (100 * 100 : ℝ) = 10000 := by
  refine ⟨by enote, by norm_num⟩

/-- Vsakdanje: liter.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#mleko
besedilo: »$1\,\text{L}$ je $1\,\text{dm}^3$, torej $0{,}001\,\text{m}^3$.« -/
theorem mleko (m : ℝ) : 1 * liter m = 1 * deci m ^ 3 ∧ 1 * liter m = 0.001 * m ^ 3 := by refine ⟨by enote, by enote⟩

/-- Vsakdanje: povprečna hitrost na 100 m v 9,58 s v m/s in km/h.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#bolt
besedilo: »Njegova povprečna hitrost je $100 : 9{,}58 \approx 10{,}44\,\dfrac{\text{m}}{\text{s}}$, kar je $10{,}44 \cdot 3{,}6 \approx 37{,}6\,\dfrac{\text{km}}{\text{h}}$.« -/
theorem bolt (m s : ℝ) : |(100 / 9.58 : ℝ) - 10.44| < 0.005 ∧ |(10.44 * 3.6 : ℝ) - 37.6| < 0.05 ∧
    10.44 * (m / s) = 10.44 * 3.6 * (kilo m / ura s) := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by enote⟩

/-- Kuhinja: 250 g.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#moka
besedilo: »recept zahteva $250\,\text{g}$ moke. V SI je to $0{,}25\,\text{kg}$.« -/
theorem moka (kg : ℝ) : 250 * gram kg = 0.25 * kg := by enote

/-- Bolj natančno: kilometer v metrih; enota se v računu obnaša kot faktor (distributivnost, krajšanje).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#enota-faktor
besedilo: »Enota se obnaša kot algebrski faktor. Zato lahko z njo računamo kot s spremenljivko. Na primer pretvorba z »enico«: ker je $1\,\text{km} = 1000\,\text{m}$, je« -/
theorem enota_faktor (m : ℝ) : (∀ a b u : ℝ, a * u + b * u = (a + b) * u ∧ a * (b * u) = (a * b) * u) ∧
    (∀ a b u : ℝ, u ≠ 0 → a * u / (b * u) = a / b) ∧ 1 * kilo m = 1000 * m := by
  refine ⟨fun a b u => ⟨by ring, by ring⟩, fun a b u hu => mul_div_mul_right a b hu, by enote⟩

example := (enota_faktor 1).2.1 4500 1000 1 (by norm_num)

/-- Bolj natančno: količnik enakih količin je 1 (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#enica
besedilo: »$$\frac{1000\,\text{m}}{1\,\text{km}} = 1.$$« -/
theorem enica (m : ℝ) (hm : m ≠ 0) : 1000 * m / (1 * kilo m) = 1 := by
  unfold kilo; field_simp; norm_num

example := enica 1 (by norm_num)

/-- Bolj natančno: množenje z enico spremeni enoto, ne vrednosti (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#mnozenje-z-enico
besedilo: »$$4{,}5\,\text{km} \cdot \frac{1000\,\text{m}}{1\,\text{km}} = 4500\,\text{m}.$$« -/
theorem mnozenje_z_enico (m : ℝ) (hm : m ≠ 0) : 4.5 * kilo m * (1000 * m / (1 * kilo m)) = 4500 * m := by
  rw [enica m hm]; enote

example := mnozenje_z_enico 1 (by norm_num)

/-- Bolj natančno: krajšanje enote km (km ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#krajsanje
besedilo: »Enota $\text{km}$ se pokrajša, ostane $\text{m}$.« -/
theorem krajsanje (a b m km : ℝ) (h : km ≠ 0) : a * km * (b * m / (1 * km)) = a * b * m := by field_simp

example := krajsanje 4.5 1000 1 1000 (by norm_num)

/-- Bolj natančno: v m/s krat t s je dolžina v metrih (s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#dimenzije
besedilo: »Če je $s = v \cdot t$, je desna stran $\dfrac{\text{m}}{\text{s}} \cdot \text{s} = \text{m}$, kar ustreza levi.« -/
theorem dimenzije (m s v t : ℝ) (hs : s ≠ 0) : m / s * s = m ∧ v * (m / s) * (t * s) = v * t * m := by
  constructor <;> field_simp

example := dimenzije 1 1 3 2 (by norm_num)

/-- Bolj natančno: k-kratna stranica, k²-kratna ploščina; 1 cm².
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#kvadratna
besedilo: »Če vsako stranico kvadrata pomnožimo s $k$, se ploščina pomnoži s $k^2$. Zato iz $1\,\text{cm} = 10^{-2}\,\text{m}$ sledi $1\,\text{cm}^2 = (10^{-2})^2\,\text{m}^2 = 10^{-4}\,\text{m}^2$.« -/
theorem kvadratna (m : ℝ) : (∀ k a : ℝ, (k * a) ^ 2 = k ^ 2 * a ^ 2) ∧ 1 * centi m = 10 ^ (-2 : ℤ) * m ∧
    1 * centi m ^ 2 = (10 ^ (-2 : ℤ)) ^ 2 * m ^ 2 ∧ (10 ^ (-2 : ℤ)) ^ 2 * m ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 := by
  refine ⟨fun k a => by ring, by enote, by enote, by ring⟩

/-! ## Preveri se -/

/-- Kviz 2: 20 mm je 0,00002 km; Mm in mm se razlikujeta za 10⁹.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k2-mili
besedilo: »Prebral si $\text{Mm}$ kot milimetre. Velika črka $\text{M}$ je mega ($10^6$), mala $\text{m}$ bi bila mili.« -/
theorem k2_mili (m : ℝ) : 20 * mili m = 0.00002 * kilo m ∧ mega m = 10 ^ 6 * m ∧ mili m = 10 ^ (-3 : ℤ) * m ∧
    mega m = 10 ^ 9 * mili m := by
  refine ⟨by enote, by enote, by enote, by enote⟩

/-- Kviz 2: mega je tisoč kilo, zato 20 Mm ni 20 km (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k2-kilo
besedilo: »Mega si zamenjal s kilo. Mega je $10^6$, kilo le $10^3$.« -/
theorem k2_kilo (m : ℝ) (hm : m ≠ 0) : mega m = 10 ^ 6 * m ∧ kilo m = 10 ^ 3 * m ∧ 20 * mega m ≠ 20 * kilo m := by
  refine ⟨by enote, by enote, fun e => hm ?_⟩
  unfold mega kilo at e; linarith

example := k2_kilo 1 (by norm_num)

/-- Kviz 2: 20 000 000 je število metrov; deljeno s 1000 da kilometre.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k2-metri
besedilo: »To je število metrov: $20 \cdot 10^6\,\text{m}$. Do kilometrov moraš še deliti s $1000$.« -/
theorem k2_metri (m : ℝ) : 20 * mega m = 20 * 10 ^ 6 * m ∧ (20 * 10 ^ 6 : ℝ) = 20000000 ∧
    ∀ x : ℝ, x * m = x / 1000 * kilo m := by
  refine ⟨by enote, by norm_num, fun x => by enote⟩

/-- Kviz 2, odgovor (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k2
besedilo: »$20\,\text{Mm} = 20 \cdot 10^6\,\text{m} = 20\,000\,000\,\text{m} = 20\,000\,\text{km}$. Na premici so med M ($6$) in k ($3$) trije koraki, torej faktor $10^3$.« -/
theorem k2 (m : ℝ) (hm : m ≠ 0) : 20 * mega m = 20 * 10 ^ 6 * m ∧ 20 * 10 ^ 6 * m = 20000000 * m ∧
    20000000 * m = 20000 * kilo m ∧ (∀ x, 20 * mega m = x * kilo m ↔ x = 20000) ∧ 6 - 3 = 3 ∧
    mega m = 10 ^ 3 * kilo m := by
  refine ⟨by enote, by ring, by enote, fun x => mera _ _ (by unfold kilo; positivity) (by enote), by norm_num, by enote⟩

example := k2 1 (by norm_num)

/-- Kviz 3: 6500 je število gramov, ne kilogramov (kg ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k3-gram
besedilo: »To je masa v gramih. Osnovna enota SI za maso je kilogram, ne gram.« -/
theorem k3_gram (kg : ℝ) (h : kg ≠ 0) : kg = 1000 * gram kg ∧ 6500 * gram kg ≠ 6500 * kg := by
  refine ⟨by enote, fun e => h ?_⟩
  unfold gram at e; norm_num at e; linarith

example := k3_gram 1 (by norm_num)

/-- Kviz 3: množenje s 1000 da 6 500 000; pravilno število x je manjše od 6500 (kg > 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k3-smer
besedilo: »Napačna smer: kilogram je večja enota, zato mora biti število manjše, ne večje.« -/
theorem k3_smer (kg x : ℝ) (h : 0 < kg) (hx : 6500 * gram kg = x * kg) : (6500 * 1000 : ℝ) = 6500000 ∧ gram kg < kg ∧
    x < 6500 := by
  have e := (mera (q := 6500 * gram kg) 6.5 x h.ne' (by enote)).1 hx
  have hg : gram kg = kg / 1000 := by enote
  exact ⟨by norm_num, by rw [hg]; linarith, by rw [e]; norm_num⟩

example := k3_smer 1 6.5 (by norm_num) (by enote)

/-- Kviz 3: faktor 10⁻² da 65; pravilno je deljenje s 1000.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k3-centi
besedilo: »Uporabil si faktor $10^{-2}$ (centi). Kilo pomeni $10^3$, zato deliš s $1000$.« -/
theorem k3_centi (kg : ℝ) : (6500 * 10 ^ (-2 : ℤ) : ℝ) = 65 ∧ kg = 10 ^ 3 * gram kg ∧
    6500 * gram kg = 6500 / 1000 * kg ∧ (6500 / 1000 : ℝ) ≠ 65 := by
  refine ⟨by norm_num, by enote, by enote, by norm_num⟩

/-- Kviz 3, odgovor.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k3
besedilo: »$6500\,\text{g} = 6500 \cdot 10^{-3}\,\text{kg} = 6{,}5\,\text{kg}$.« -/
theorem k3 (kg : ℝ) : 6500 * gram kg = 6500 * 10 ^ (-3 : ℤ) * kg ∧ 6500 * 10 ^ (-3 : ℤ) * kg = 6.5 * kg := by
  refine ⟨by enote, by ring⟩

/-- Kviz 4: razdalje v metrih in vrstni red (m > 0); števila brez enot so v obratnem vrstnem redu.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k4
besedilo: »V metrih: Dana $4000 \cdot 10^{-3} = 4\,\text{m}$, Bor $1500 \cdot 10^{-2} = 15\,\text{m}$, Cene $30\,\text{m}$, Ana $0{,}2 \cdot 1000 = 200\,\text{m}$. Kdor primerja samo števila brez enot, dobi ravno obraten vrstni red.« -/
theorem k4 (m : ℝ) (hm : 0 < m) : 4000 * mili m = 4000 * 10 ^ (-3 : ℤ) * m ∧ 4000 * mili m = 4 * m ∧
    1500 * centi m = 1500 * 10 ^ (-2 : ℤ) * m ∧ 1500 * centi m = 15 * m ∧ 0.2 * kilo m = 0.2 * 1000 * m ∧
    0.2 * kilo m = 200 * m ∧ 4000 * mili m < 1500 * centi m ∧ 1500 * centi m < 30 * m ∧ 30 * m < 0.2 * kilo m ∧
    (4000 : ℝ) > 1500 ∧ (1500 : ℝ) > 30 ∧ (30 : ℝ) > 0.2 := by
  have a : 4000 * mili m = 4 * m := by enote
  have b : 1500 * centi m = 15 * m := by enote
  have c : 0.2 * kilo m = 200 * m := by enote
  refine ⟨by enote, a, by enote, b, by enote, c, by rw [a, b]; linarith, by rw [b]; linarith, by rw [c]; linarith,
    by norm_num, by norm_num, by norm_num⟩

example := k4 1 (by norm_num)

/-- Kviz 5: s faktorjem 100 dobimo 225 namesto pravega števila minut (s ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k5-sto
besedilo: »Pretvarjal si s $100$, kot da ima ura $100$ minut. Ura ima $60$ minut.« -/
theorem k5_sto (s : ℝ) (hs : s ≠ 0) : (2.25 * 100 : ℝ) = 225 ∧ ura s = 60 * minuta s ∧
    2.25 * ura s ≠ 225 * minuta s := by
  have h := mera (q := 2.25 * ura s) (e := minuta s) 135 225 (by unfold minuta; positivity) (by enote)
  exact ⟨by norm_num, by enote, fun e => by have := h.1 e; norm_num at this⟩

example := k5_sto 1 (by norm_num)

/-- Kviz 5: 8100 je število sekund.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k5-sekunde
besedilo: »To je število sekund: $2{,}25 \cdot 3600$.« -/
theorem k5_sekunde (s : ℝ) : 2.25 * ura s = 2.25 * 3600 * s ∧ (2.25 * 3600 : ℝ) = 8100 := by
  refine ⟨by enote, by norm_num⟩

/-- Kviz 5: deljenje s 60 da 0,0375; minuta je manjša od ure (s > 0) in število minut x je večje od 2,25.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k5-deljenje
besedilo: »Delil si s $60$. Minuta je manjša enota od ure, zato mora biti število večje.« -/
theorem k5_deljenje (s x : ℝ) (hs : 0 < s) (hx : 2.25 * ura s = x * minuta s) : (2.25 / 60 : ℝ) = 0.0375 ∧
    minuta s < ura s ∧ 2.25 < x := by
  have h := (mera (q := 2.25 * ura s) (e := minuta s) 135 x (by unfold minuta; positivity) (by enote)).1 hx
  exact ⟨by norm_num, by unfold minuta ura; linarith, by rw [h]; norm_num⟩

example := k5_deljenje 1 135 (by norm_num) (by enote)

/-- Kviz 5, odgovor.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k5
besedilo: »$2{,}25\,\text{h} = 2{,}25 \cdot 60\,\text{min} = 135\,\text{min}$, torej $2\,\text{h}$ in $15\,\text{min}$.« -/
theorem k5 (s : ℝ) : 2.25 * ura s = 2.25 * 60 * minuta s ∧ 2.25 * 60 * minuta s = 135 * minuta s ∧
    135 * minuta s = 2 * ura s + 15 * minuta s := by
  refine ⟨by enote, by ring, by enote⟩

/-- Kviz 6: s faktorjem 10⁻² dobimo 5; pravi faktor je 10⁻⁴.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k6-centi
besedilo: »Uporabil si faktor $10^{-2}$ kot pri dolžini. Pri ploščini se pretvorita obe stranici: $10^{-4}$.« -/
theorem k6_centi (m : ℝ) : (500 * 10 ^ (-2 : ℤ) : ℝ) = 5 ∧ centi m ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 ∧
    centi m * centi m = (10 ^ (-2 : ℤ) * 10 ^ (-2 : ℤ)) * m ^ 2 := by
  refine ⟨by norm_num, by enote, by enote⟩

/-- Kviz 6: množenje z 10⁴ da 5 000 000; m² je večja enota (m > 0), zato je število x manjše od 500.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k6-smer
besedilo: »Napačna smer: $\text{m}^2$ je večja enota, zato mora biti število manjše od $500$.« -/
theorem k6_smer (m x : ℝ) (hm : 0 < m) (hx : 500 * centi m ^ 2 = x * m ^ 2) : (500 * 10 ^ 4 : ℝ) = 5000000 ∧
    centi m ^ 2 < m ^ 2 ∧ x < 500 := by
  have e := (mera (q := 500 * centi m ^ 2) 0.05 x (pow_ne_zero 2 hm.ne') (by enote)).1 hx
  have hc : centi m ^ 2 = m ^ 2 / 10000 := by enote
  have : 0 < m ^ 2 := by positivity
  exact ⟨by norm_num, by rw [hc]; linarith, by rw [e]; norm_num⟩

example := k6_smer 1 0.05 (by norm_num) (by enote)

/-- Kviz 6: faktor 10⁻³ da 0,5; velja za milimetre, za cm² pa 10⁻⁴.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k6-mili
besedilo: »To je faktor $10^{-3}$, ki velja za mili pri dolžini. Za $\text{cm}^2$ je faktor $10^{-4}$.« -/
theorem k6_mili (m : ℝ) : (500 * 10 ^ (-3 : ℤ) : ℝ) = 0.5 ∧ mili m = 10 ^ (-3 : ℤ) * m ∧
    centi m ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 := by
  refine ⟨by norm_num, by enote, by enote⟩

/-- Kviz 6, odgovor (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k6
besedilo: »$1\,\text{cm}^2 = 10^{-4}\,\text{m}^2$, zato $500 \cdot 10^{-4} = 0{,}05\,\text{m}^2$.« -/
theorem k6 (m x : ℝ) (hm : m ≠ 0) : 1 * centi m ^ 2 = 10 ^ (-4 : ℤ) * m ^ 2 ∧ (500 * 10 ^ (-4 : ℤ) : ℝ) = 0.05 ∧
    (500 * centi m ^ 2 = x * m ^ 2 ↔ x = 0.05) :=
  ⟨by enote, by norm_num, mera _ _ (pow_ne_zero 2 hm) (by enote)⟩

example := k6 1 0.05 (by norm_num)

/-- Kviz 7: 54 · 3,6 ≈ 194; m/s je večja enota kot km/h (m, s > 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k7-krat
besedilo: »Množil si s $3{,}6$. Na grafu je pri $54\,\text{km/h}$ veliko manjše število: $\text{m/s}$ je večja enota.« -/
theorem k7_krat (m s : ℝ) (hm : 0 < m) (hs : 0 < s) : |(54 * 3.6 : ℝ) - 194| < 0.5 ∧ (54 / 3.6 : ℝ) < 54 ∧
    kilo m / ura s < m / s := by
  have h : kilo m / ura s = m / s / 3.6 := by enote
  have : 0 < m / s := by positivity
  exact ⟨by rw [abs_lt]; norm_num, by norm_num, by rw [h, div_lt_iff₀ (by norm_num)]; linarith⟩

example := k7_krat 1 1 (by norm_num) (by norm_num)

/-- Kviz 7: 54/10 = 5,4; pravi faktor je 3600/1000 = 3,6.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k7-deset
besedilo: »Delil si z $10$. Ura ima $3600\,\text{s}$, kilometer $1000\,\text{m}$, zato je faktor $3{,}6$.« -/
theorem k7_deset (m s : ℝ) : (54 / 10 : ℝ) = 5.4 ∧ ura s = 3600 * s ∧ kilo m = 1000 * m ∧ (3600 / 1000 : ℝ) = 3.6 := by
  refine ⟨by norm_num, by enote, by enote, by norm_num⟩

/-- Kviz 7, odgovor.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k7
besedilo: »Točka A leži pri $54\,\text{km/h}$ in $15\,\text{m/s}$. Račun to potrdi: $54 : 3{,}6 = 15$.« -/
theorem k7 (m s : ℝ) : (54 : ℝ) / 3.6 = 15 ∧ 54 * (kilo m / ura s) = 15 * (m / s) := by refine ⟨by norm_num, by enote⟩

/-- Kviz 8: ista pot d > 0 v naravi meri x na zemljevidu 1 : 25 000 in y na zemljevidu 1 : 50 000: y je krajša.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k8-krajsa
besedilo: »En centimeter pokrije več pokrajine, zato je ista pot na zemljevidu krajša.« -/
theorem k8_krajsa (d x y : ℝ) (hd : 0 < d) (hx : d = 25000 * x) (hy : d = 50000 * y) :
    (∀ c : ℝ, 0 < c → 25000 * c < 50000 * c) ∧ y < x := ⟨fun c hc => by linarith, by linarith⟩

example := k8_krajsa 300000 12 6 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 8: deljenje z 10⁴ da 30, pravilno z 10⁵ pa 3.
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k8-deset
besedilo: »$300\,000\,\text{cm}$ si delil z $10^4$. Do kilometrov je $10^5$: $1\,\text{km} = 100\,000\,\text{cm}$.« -/
theorem k8_deset (m : ℝ) : (300000 / 10 ^ 4 : ℝ) = 30 ∧ (300000 / 10 ^ 5 : ℝ) = 3 ∧ kilo m = 10 ^ 5 * centi m ∧
    1 * kilo m = 100000 * centi m := by
  refine ⟨by norm_num, by norm_num, by enote, by enote⟩

/-- Kviz 8, odgovor: pot v naravi in dolžina y na zemljevidu 1 : 50 000 (m ≠ 0).
trditev: FIZ-SS-1/fizikalne-kolicine-in-enote#k8
besedilo: »V naravi je pot $12 \cdot 25\,000 = 300\,000\,\text{cm} = 3\,\text{km}$. Na zemljevidu $1 : 50\,000$ je $300\,000 : 50\,000 = 6\,\text{cm}$.« -/
theorem k8 (m y : ℝ) (hm : m ≠ 0) : 25000 * (12 * centi m) = 300000 * centi m ∧ 300000 * centi m = 3 * kilo m ∧
    (25000 * (12 * centi m) = 50000 * (y * centi m) ↔ y = 6) ∧ (300000 / 50000 : ℝ) = 6 := by
  have hc : 50000 * centi m ≠ 0 := by unfold centi; positivity
  refine ⟨by ring, by enote, ?_, by norm_num⟩
  rw [show 50000 * (y * centi m) = y * (50000 * centi m) by ring]
  exact mera _ _ hc (by ring)

example := k8 1 6 (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.FizikalneKolicineInEnote
