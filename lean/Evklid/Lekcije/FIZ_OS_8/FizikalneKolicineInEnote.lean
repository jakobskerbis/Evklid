/-
vir: content/lessons/FIZ-OS-8/fizikalne-kolicine-in-enote.md
sha256: 52fcc5a46115bb34c422caa0a462bb69ca6479512af32292b3981ab4c0fcba7e
Model: količina je realno število v osnovnih enotah SI, enota je faktor (m = kg = sek = 1, minuta = 60 sek,
ura = 60 minuta), predpona je število, s katerim množimo enoto (km = kilo·m, cm = centi·m, ml = mili·l …), liter je
kubični decimeter. »x enote A je y enote B« je enakost x·A = y·B, zato je vsaka pretvorba izpeljana iz teh definicij.
Prostornina kvadra je produkt robov; kockice v veliki kocki so mesta (vrsta, stolpec, plast) v končni množici.
Ni v Leanu: zgodovina mer in metra, opisi pojmov (fizikalna količina, meriti, merilno območje, osnovne in izpeljane enote,
seznam osnovnih enot SI), vrednosti predpon same (so definicije; dokazane so njihove posledice), znak m kot predpona ali meter,
razsežnosti količin (niso modelirane), temperatura, odčitavanje
pravokotno na skalo, simulacija, navodila, zgodbe; »olimpijski bazen je globok 2 m« je podatek naloge.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.FizikalneKolicineInEnote

/-- predpona kilo -/
noncomputable def kilo : ℝ := 1000
/-- predpona hekto -/
noncomputable def hekto : ℝ := 100
/-- predpona deci -/
noncomputable def deci : ℝ := 0.1
/-- predpona centi -/
noncomputable def centi : ℝ := 0.01
/-- predpona mili -/
noncomputable def mili : ℝ := 0.001
/-- meter -/
noncomputable def m : ℝ := 1
/-- decimeter -/
noncomputable def dm : ℝ := deci * m
/-- centimeter -/
noncomputable def cm : ℝ := centi * m
/-- milimeter -/
noncomputable def mm : ℝ := mili * m
/-- kilometer -/
noncomputable def km : ℝ := kilo * m
/-- kilogram (osnovna enota) -/
noncomputable def kg : ℝ := 1
/-- gram je enota, za katero je kilo·g = kg -/
noncomputable def g : ℝ := kg / kilo
/-- sekunda -/
noncomputable def sek : ℝ := 1
/-- minuta -/
noncomputable def minuta : ℝ := 60 * sek
/-- ura -/
noncomputable def ura : ℝ := 60 * minuta
/-- liter -/
noncomputable def l : ℝ := dm ^ 3
/-- mililiter -/
noncomputable def ml : ℝ := mili * l

/-! ## Razlaga -/

/-- Razlaga 1: šest celih metrov in 45 centimetrov je 6,45 m.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#skok
besedilo: »razdalja šest celih metrov in še $45$ centimetrov. Zapiše: dolžina skoka je $6{,}45\,\mathrm{m}$.« -/
theorem skok : 6 * m + 45 * cm = 6.45 * m := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Premisli o traku: tisočinka metra je milimeter, trak kaže večkratnike 1 cm = 0,01 m, 6,453 m ni med njimi.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#trak
besedilo: »Tretja decimalka metra so milimetri, trak pa kaže le cele centimetre ($0{,}01\,\mathrm{m}$).« -/
theorem trak : 6.453 * m = 6 * m + 4 * dm + 5 * cm + 3 * mm ∧ 1 * cm = 0.01 * m ∧
    ¬ ∃ n : ℤ, 6.453 * m = n * cm := by
  refine ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], ?_⟩
  rintro ⟨n, hn⟩
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili] at hn
  have h : (6453 : ℝ) = n * 10 := by linarith
  have h' : (6453 : ℤ) = n * 10 := by exact_mod_cast h
  omega

/-- Razlaga 6: 1 km = 1000 m, zato je 42,195 km = 42,195·1000 m = 42 195 m.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#maraton
besedilo: »Predpona *kilo* pomeni »tisočkrat«, $1\,\mathrm{km} = 1000\,\mathrm{m}$. Zato je proga dolga $42{,}195 \cdot 1000 = 42\,195$ metrov.« -/
theorem maraton : 1 * km = 1000 * m ∧ 42.195 * km = 42.195 * 1000 * m ∧ (42.195 : ℝ) * 1000 = 42195 := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Razlaga 7: posledice predpon.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#predpone
besedilo: »Tako je $1\,\mathrm{cm} = 0{,}01\,\mathrm{m}$; $1\,\mathrm{mm} = 0{,}001\,\mathrm{m}$ in $1\,\mathrm{kg} = 1000\,\mathrm{g}$.« -/
theorem predpone : 1 * cm = 0.01 * m ∧ 1 * mm = 0.001 * m ∧ 1 * kg = 1000 * g := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Razlaga 8: ista količina v manjši enoti B < A ima večje število y, dobimo ga z množenjem x·(A/B).
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#v-manjso
besedilo: »**v manjšo enoto** število postane večje, zato **množimo**,« -/
theorem v_manjso (A B x y : ℝ) (hB : 0 < B) (hAB : B < A) (hx : 0 < x) (h : x * A = y * B) :
    x < y ∧ y = x * (A / B) ∧ 1 < A / B := by
  have h1 : 1 < A / B := by rwa [one_lt_div hB]
  have h2 : y = x * (A / B) := by field_simp; linarith
  exact ⟨by rw [h2]; nlinarith, h2, h1⟩

example := v_manjso km m 42.195 42195 (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])
  (by norm_num) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Razlaga 8: ista količina v večji enoti A > B ima manjše število x, dobimo ga z deljenjem y : (A/B).
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#v-vecjo
besedilo: »**v večjo enoto** število postane manjše, zato **delimo**.« -/
theorem v_vecjo (A B x y : ℝ) (hB : 0 < B) (hAB : B < A) (hy : 0 < y) (h : x * A = y * B) :
    x < y ∧ x = y / (A / B) := by
  have hA : 0 < A := hB.trans hAB
  have h2 : x = y / (A / B) := by field_simp; linarith
  have h1 : 1 < A / B := by rwa [one_lt_div hB]
  exact ⟨by rw [h2]; exact div_lt_self hy h1, h2⟩

example := v_vecjo kg g 0.6 600 (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])
  (by norm_num) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Razlaga 8: pri času pretvarjamo s 60.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#cas
besedilo: »Pri času je drugače: $1\,\mathrm{min} = 60\,\mathrm{s}$ in $1\,\mathrm{h} = 60\,\mathrm{min} = 3600\,\mathrm{s}$. Tu pretvarjamo s $60$, ne z $10$, $100$ ali $1000$.« -/
theorem cas : 1 * minuta = 60 * sek ∧ 1 * ura = 60 * minuta ∧ 60 * minuta = 3600 * sek ∧
    ∀ x : ℝ, x * ura = x * 60 * minuta ∧ x * minuta = x * 60 * sek := by
  refine ⟨?_, ?_, ?_, fun x => ⟨?_, ?_⟩⟩ <;> norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  · ring

/-- Razlaga 9: kocka z robom 1 m ima 1 m³; liter je dm³, mililiter (tisočinka litra) pa cm³.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#prostornina
besedilo: »Velja $1\,\mathrm{l} = 1\,\mathrm{dm^3}$ in $1\,\mathrm{ml} = 1\,\mathrm{cm^3}$.« -/
theorem prostornina : 1 * l = 1 * dm ^ 3 ∧ 1 * ml = 1 * cm ^ 3 := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Mesta kockic z robom 1 v kocki z robom n: (mesto v vrsti, vrsta, plast). -/
def kockice (n : ℕ) : Finset (ℕ × ℕ × ℕ) := Finset.range n ×ˢ Finset.range n ×ˢ Finset.range n

/-- Premisli o kocki: v vrsti 10, v plasti 10·10 = 100, vseh 1000; zato 1 dm³ = 1000 cm³, 1 l = 1000 ml in
1 m³ = 1000 dm³ = 1000 l.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#kocka
besedilo: »$1000$. V eno vrsto jih gre $10$, v eno plast $10 \cdot 10 = 100$, plasti je $10$. Zato je $1\,\mathrm{dm^3} = 1000\,\mathrm{cm^3}$ in $1\,\mathrm{l} = 1000\,\mathrm{ml}$. Pri kubičnih enotah je korak $1000$, ne $10$. Enako je $1\,\mathrm{m^3} = 1000\,\mathrm{dm^3} = 1000\,\mathrm{l}$.« -/
theorem kocka : 1 * dm = 10 * cm ∧ (Finset.range 10).card = 10 ∧
    ((kockice 10).filter fun k => k.2.2 = 0).card = 10 * 10 ∧ (kockice 10).card = 1000 ∧
    1 * dm ^ 3 = 1000 * cm ^ 3 ∧ 1 * l = 1000 * ml ∧ 1 * m ^ 3 = 1000 * dm ^ 3 ∧ 1000 * dm ^ 3 = 1000 * l := by
  refine ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by simp, by decide +kernel, by simp [kockice], ?_, ?_, ?_, ?_⟩ <;>
    norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-! ## Primer 1: skok v centimetrih -/

/-- Primer 1, obrazec.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#formula-1
besedilo: »$1\,\mathrm{m} = 100\,\mathrm{cm}$; v manjšo enoto množimo.« -/
theorem formula_1 : 1 * m = 100 * cm ∧ ∀ x y : ℝ, x * m = y * cm ↔ y = x * 100 := by
  refine ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], fun x y => ?_⟩
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  constructor <;> intro h <;> linarith

/-- Primer 1, 1. korak: centimeter je manjši od metra, zato je število v centimetrih večje.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#skok-1
besedilo: »Centimeter je manjša enota od metra, zato bo število večje.« -/
theorem skok_1 (x y : ℝ) (hx : 0 < x) (h : x * m = y * cm) : cm < m ∧ x < y := by
  have hc : cm < m := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  exact ⟨hc, (v_manjso m cm x y (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]) hc hx h).1⟩

example := skok_1 6.45 645 (by norm_num) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#skok-2
besedilo: »Množimo s $100$: $6{,}45 \cdot 100 = 645$.« -/
theorem skok_2 : 6.45 * m = 6.45 * 100 * cm ∧ (6.45 : ℝ) * 100 = 645 := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 1, odgovor: edino število centimetrov za 6,45 m je 645.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#skok-3
besedilo: »Odgovor: skok je dolg $645\,\mathrm{cm}$.« -/
theorem skok_3 (x : ℝ) : 6.45 * m = x * cm ↔ x = 645 := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]; constructor <;> intro h <;> linarith

/-! ## Primer 2: žoga in četrtina -/

/-- Primer 2, obrazca.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#formula-2
besedilo: »a) $1\,\mathrm{kg} = 1000\,\mathrm{g}$; b) $1\,\mathrm{min} = 60\,\mathrm{s}$« -/
theorem formula_2 : 1 * kg = 1000 * g ∧ 1 * minuta = 60 * sek := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 2 a, 1. korak: kilogram je večji od grama, število gramov delimo s 1000.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#zoga-1
besedilo: »Kilogram je večja enota od grama, zato delimo s $1000$.« -/
theorem zoga_1 : g < kg ∧ ∀ x y : ℝ, y * g = x * kg ↔ x = y / 1000 := by
  refine ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], fun x y => ?_⟩
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  constructor <;> intro h <;> linarith

/-- Primer 2 a, 2. korak.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#zoga-2
besedilo: »$600 : 1000 = 0{,}6$, torej $m = 0{,}6\,\mathrm{kg}$.« -/
theorem zoga_2 (x : ℝ) : (600 : ℝ) / 1000 = 0.6 ∧ (600 * g = x * kg ↔ x = 0.6) := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]; constructor <;> intro h <;> linarith

/-- Primer 2 b, 1. korak.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#cetrtina-1
besedilo: »Sekunda je manjša enota, zato množimo, in to s $60$, ker ima minuta $60$ sekund.« -/
theorem cetrtina_1 : sek < minuta ∧ 1 * minuta = 60 * sek ∧ ∀ x y : ℝ, x * minuta = y * sek ↔ y = x * 60 := by
  refine ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], fun x y => ?_⟩
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  exact eq_comm

/-- Primer 2 b, 2. korak.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#cetrtina-2
besedilo: »$10 \cdot 60 = 600$, torej $t = 600\,\mathrm{s}$.« -/
theorem cetrtina_2 : (10 : ℝ) * 60 = 600 ∧ 10 * minuta = 600 * sek := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 2, odgovor.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#zoga-cetrtina
besedilo: »Odgovor: žoga ima maso $0{,}6\,\mathrm{kg}$, četrtina traja $600\,\mathrm{s}$.« -/
theorem zoga_cetrtina : 600 * g = 0.6 * kg ∧ 10 * minuta = 600 * sek := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-! ## Primer 3: bazen -/

/-- Primer 3, obrazec: a·b·c kubičnih enot; 1 m³ = 1000 dm³ = 1000 l.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#formula-3
besedilo: »$V = a \cdot b \cdot c$; $1\,\mathrm{m^3} = 1000\,\mathrm{dm^3} = 1000\,\mathrm{l}$« -/
theorem formula_3 (a b c V : ℝ) (h : V = a * m * (b * m) * (c * m)) :
    V = a * b * c * m ^ 3 ∧ V = a * b * c * 1000 * l ∧ 1 * m ^ 3 = 1000 * dm ^ 3 ∧ 1000 * dm ^ 3 = 1000 * l := by
  subst h
  refine ⟨by ring, ?_, ?_, ?_⟩ <;> norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  ring

example := formula_3 50 25 2 2500 (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Primer 3, 1. korak.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#bazen-1
besedilo: »Bazen je kvader, zato zmnožimo dolžino, širino in globino: $V = 50\,\mathrm{m} \cdot 25\,\mathrm{m} \cdot 2\,\mathrm{m} = 2500\,\mathrm{m^3}$.« -/
theorem bazen_1 : 50 * m * (25 * m) * (2 * m) = 2500 * m ^ 3 := by ring

/-- Primer 3, 2. korak.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#bazen-2
besedilo: »Liter je $1\,\mathrm{dm^3}$, v kubičnem metru pa je $1000$ kubičnih decimetrov, zato množimo s $1000$: $2500 \cdot 1000 = 2\,500\,000$.« -/
theorem bazen_2 : 1 * l = 1 * dm ^ 3 ∧ 1 * m ^ 3 = 1000 * dm ^ 3 ∧ 2500 * m ^ 3 = 2500 * 1000 * l ∧
    (2500 : ℝ) * 1000 = 2500000 := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 3, odgovor: dva milijona in pol litrov.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#bazen-3
besedilo: »Odgovor: v bazenu je $2\,500\,000\,\mathrm{l}$ vode, kar je dva milijona in pol litrov.« -/
theorem bazen_3 (V x : ℝ) (hV : V = 50 * m * (25 * m) * (2 * m)) :
    (V = x * l ↔ x = 2500000) ∧ (2500000 : ℝ) = 2.5 * 10 ^ 6 := by
  subst hV
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  constructor <;> intro h <;> linarith

example := bazen_3 2500 2500000 (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-! ## Primer 4: kolesarska etapa -/

/-- Primer 4, obrazci.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#formula-4
besedilo: »$1\,\mathrm{km} = 1000\,\mathrm{m}$; $1\,\mathrm{h} = 3600\,\mathrm{s}$; $1\,\mathrm{min} = 60\,\mathrm{s}$« -/
theorem formula_4 : 1 * km = 1000 * m ∧ 1 * ura = 3600 * sek ∧ 1 * minuta = 60 * sek := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 4, pot.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#etapa-1
besedilo: »Pot: $185 \cdot 1000 = 185\,000$, torej $s = 185\,000\,\mathrm{m}$.« -/
theorem etapa_1 : (185 : ℝ) * 1000 = 185000 ∧ 185 * km = 185000 * m := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 4, ure.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#etapa-2
besedilo: »Ure: $4 \cdot 3600 = 14\,400$, torej $4\,\mathrm{h} = 14\,400\,\mathrm{s}$.« -/
theorem etapa_2 : (4 : ℝ) * 3600 = 14400 ∧ 4 * ura = 14400 * sek := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 4, minute.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#etapa-3
besedilo: »Minute: $20 \cdot 60 = 1200$, torej $20\,\mathrm{min} = 1200\,\mathrm{s}$.« -/
theorem etapa_3 : (20 : ℝ) * 60 = 1200 ∧ 20 * minuta = 1200 * sek := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Primer 4: skupaj 15 600 s; 4,20 h je 15 120 s in ni isti čas, saj je 20 minut tretjina ure.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#etapa-4
besedilo: »$14\,400\,\mathrm{s} + 1200\,\mathrm{s} = 15\,600\,\mathrm{s}$. Kdor zapiše $4{,}20\,\mathrm{h}$ in množi s $3600$, dobi napačnih $15\,120\,\mathrm{s}$: $20$ minut ni $0{,}20$ ure, ampak tretjina ure.« -/
theorem etapa_4 : 4 * ura + 20 * minuta = 14400 * sek + 1200 * sek ∧ 14400 * sek + 1200 * sek = 15600 * sek ∧
    (4.20 : ℝ) * 3600 = 15120 ∧ 4.20 * ura = 15120 * sek ∧ 4 * ura + 20 * minuta ≠ 15120 * sek ∧
    20 * minuta ≠ 0.20 * ura ∧ 20 * minuta = 1 / 3 * ura := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-! ## Pogoste napake -/

/-- Isto število x > 0 z enoto kg pomeni tisočkrat večjo maso kot z enoto g; 600 g in 600 kg nista enaka.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#enota-manjka
besedilo: »»Masa žoge je $600$.« Iz tega ne veš, ali gre za grame ali kilograme, razlika pa je tisočkratna.« -/
theorem enota_manjka : (∀ x : ℝ, x * kg = 1000 * (x * g)) ∧ 600 * g ≠ 600 * kg := by
  refine ⟨fun x => ?_, ?_⟩ <;> norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  ring

/-- 6,45 m ni 0,0645 cm; število v centimetrih je večje.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#napacna-smer
besedilo: »»$6{,}45\,\mathrm{m}$ je $0{,}0645\,\mathrm{cm}$.« Centimeter je krajši od metra, zato jih gre v isto dolžino več, ne manj.« -/
theorem napacna_smer : 6.45 * m ≠ 0.0645 * cm ∧ cm < m ∧ ∀ x y : ℝ, 0 < x → x * m = y * cm → x < y :=
  ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], fun x y hx h => (skok_1 x y hx h).2⟩

example := napacna_smer.2.2 6.45 645 (by norm_num) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- 1,5 h je 90 min, ne 150 min; 4 h 20 min ni 4,20 h.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#cas-s-100
besedilo: »»$1{,}5\,\mathrm{h}$ je $150\,\mathrm{min}$.« Ura ima $60$ minut, zato je $1{,}5\,\mathrm{h} = 90\,\mathrm{min}$. Tudi $4\,\mathrm{h}\ 20\,\mathrm{min}$ ni $4{,}20\,\mathrm{h}$.« -/
theorem cas_s_100 : 1.5 * ura ≠ 150 * minuta ∧ 1 * ura = 60 * minuta ∧ 1.5 * ura = 90 * minuta ∧
    4 * ura + 20 * minuta ≠ 4.20 * ura := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- 1 mm je tisočinka metra, ne 1000 m; tisočkrat meter je kilometer.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#mili
besedilo: »»$1\,\mathrm{mm}$ je $1000\,\mathrm{m}$, ker je mili tisoč.« Mili pomeni tisočinko: $1\,\mathrm{mm} = 0{,}001\,\mathrm{m}$. Tisočkrat pomeni kilo.« -/
theorem mili_in_meter : 1 * mm ≠ 1000 * m ∧ 1000 * (1 * mm) = 1 * m ∧ 1 * mm = 0.001 * m ∧ 1 * km = 1000 * m := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kubične enote: rob 1 m je 10-krat rob 1 dm, kockic je 10·10·10 = 1000, ne 10.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#kubicne
besedilo: »»$1\,\mathrm{m^3} = 10\,\mathrm{dm^3}$.« Vsak rob kocke je desetkrat daljši, zato je kockic $10 \cdot 10 \cdot 10 = 1000$.« -/
theorem kubicne : 1 * m ^ 3 ≠ 10 * dm ^ 3 ∧ 1 * m = 10 * dm ∧ (kockice 10).card = 10 * 10 * 10 ∧
    10 * 10 * 10 = 1000 ∧ 1 * m ^ 3 = 10 * 10 * 10 * dm ^ 3 := by
  refine ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by simp [kockice], by norm_num, by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]⟩

/-! ## Povzetek -/

/-- Povzetek: x·A = y·B; v manjšo enoto B množimo z A/B, v večjo delimo; pri min in s, h in min je A/B = 60.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#povzetek-smer
besedilo: »V manjšo enoto množimo, v večjo delimo; čas pretvarjamo s $60$.« -/
theorem povzetek_smer : (∀ A B x y : ℝ, 0 < B → B < A → (x * A = y * B ↔ y = x * (A / B)) ∧
      (x * A = y * B ↔ x = y / (A / B))) ∧ minuta / sek = 60 ∧ ura / minuta = 60 := by
  refine ⟨fun A B x y hB hAB => ?_, by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]⟩
  have hA : 0 < A := hB.trans hAB
  constructor <;> constructor <;> intro h
  · field_simp; linarith
  · rw [h]; field_simp
  · field_simp; linarith
  · rw [h]; field_simp

example := povzetek_smer.1 m cm 6.45 645 (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Povzetek: prostorninske enote.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#povzetek-prostornina
besedilo: »$1\,\mathrm{l} = 1\,\mathrm{dm^3}$, $1\,\mathrm{ml} = 1\,\mathrm{cm^3}$, $1\,\mathrm{m^3} = 1000\,\mathrm{l}$.« -/
theorem povzetek_prostornina : 1 * l = 1 * dm ^ 3 ∧ 1 * ml = 1 * cm ^ 3 ∧ 1 * m ^ 3 = 1000 * l := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-! ## Drugače -/

/-- Analogija: evro je 100 centov; 2 € = 200 centov, kovancev za isti znesek je v centih več.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#denar
besedilo: »$2\,€$ je isti denar kot $200$ centov: številka je drugačna, vrednost ista. Ker je cent majhen, jih potrebuješ veliko. Ker je evro velik, jih potrebuješ malo.« -/
theorem denar (evro cent : ℝ) (hc : 0 < cent) (h : evro = 100 * cent) :
    2 * evro = 200 * cent ∧ ∀ x y : ℝ, 0 < x → x * evro = y * cent → x < y := by
  refine ⟨by rw [h]; ring, fun x y hx he => (v_manjso evro cent x y hc (by linarith) hx he).1⟩

example := (denar 1 0.01 (by norm_num) (by norm_num)).2 2 200 (by norm_num) (by norm_num)

/-- 6,45 m in 645 cm je ista dolžina; manjša enota, večje število.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#kovanci
besedilo: »$6{,}45\,\mathrm{m}$ in $645\,\mathrm{cm}$ sta ista dolžina, le »kovanec« je drugačen. Manjša enota, več kosov; večja enota, manj kosov. Zato pri prehodu v manjšo enoto množiš.« -/
theorem kovanci : 6.45 * m = 645 * cm ∧ ∀ A B x y : ℝ, 0 < B → B < A → 0 < x → x * A = y * B →
    x < y ∧ y = x * (A / B) :=
  ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], fun A B x y hB hAB hx h =>
    ⟨(v_manjso A B x y hB hAB hx h).1, (v_manjso A B x y hB hAB hx h).2.1⟩⟩

example := kovanci.2 m cm 6.45 645 (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])
  (by norm_num) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Prostornina kvadra z robovi a, b, c (v metrih) ima enoto m·m·m = m³; enako velja za vsako dolžinsko enoto e.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#enota-prostornine
besedilo: »Prostornina kvadra je $V = a \cdot b \cdot c$, zato je njena enota $\mathrm{m} \cdot \mathrm{m} \cdot \mathrm{m} = \mathrm{m^3}$.« -/
theorem enota_prostornine (a b c V : ℝ) (h : V = a * m * (b * m) * (c * m)) :
    V = a * b * c * (m * m * m) ∧ m * m * m = m ^ 3 ∧
      ∀ e : ℝ, a * e * (b * e) * (c * e) = a * b * c * (e * e * e) ∧ e * e * e = e ^ 3 := by
  subst h; exact ⟨by ring, by ring, fun e => ⟨by ring, by ring⟩⟩

example := enota_prostornine 50 25 2 2500 (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Ploščina: korak 100; prostornina: 1000; dolžine m–dm–cm–mm: 10.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#koraki
besedilo: »Pri ploščini je korak $100$: $1\,\mathrm{m^2} = 10 \cdot 10\,\mathrm{dm^2} = 100\,\mathrm{dm^2}$. Pri prostornini je $1000$. Pri navadnih dolžinskih enotah je med sosednjimi enotami m–dm–cm–mm korak $10$.« -/
theorem koraki : 1 * m ^ 2 = 10 * 10 * dm ^ 2 ∧ 10 * 10 * dm ^ 2 = 100 * dm ^ 2 ∧ 1 * dm ^ 2 = 100 * cm ^ 2 ∧
    1 * cm ^ 2 = 100 * mm ^ 2 ∧ 1 * m ^ 3 = 1000 * dm ^ 3 ∧ 1 * dm ^ 3 = 1000 * cm ^ 3 ∧
    1 * cm ^ 3 = 1000 * mm ^ 3 ∧ 1 * m = 10 * dm ∧ 1 * dm = 10 * cm ∧ 1 * cm = 10 * mm := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-! ## Preveri se -/

/-- Kviz 2: 2,5·10 = 25, a kilo je 1000; 2,5 km ni 25 m.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#krog-10
besedilo: »To je množenje z $10$. Kilo pomeni $1000$.« -/
theorem krog_10 : (2.5 : ℝ) * 10 = 25 ∧ 2.5 * km ≠ 25 * m ∧ 1 * km = 1000 * m := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 2: 2,5·100 = 250; med km in m je faktor 1000.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#krog-100
besedilo: »To je množenje s $100$. Med km in m je faktor $1000$.« -/
theorem krog_100 : (2.5 : ℝ) * 100 = 250 ∧ 2.5 * km ≠ 250 * m ∧ km / m = 1000 := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 2: 2,5 : 1000 = 0,0025 ni prav; število metrov je večje od števila kilometrov.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#krog-deljeno
besedilo: »Tu je bilo deljeno. Meter je manjša enota, zato mora število zrasti.« -/
theorem krog_deljeno : (2.5 : ℝ) / 1000 = 0.0025 ∧ 2.5 * km ≠ 0.0025 * m ∧ m < km ∧
    ∀ x y : ℝ, 0 < x → x * km = y * m → x < y := by
  have h : m < km := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  exact ⟨by norm_num, by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], h, fun x y hx he =>
    (v_manjso km m x y (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]) h hx he).1⟩

example := krog_deljeno.2.2.2 2.5 2500 (by norm_num) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Kviz 2, razlaga.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#krog
besedilo: »$1\,\mathrm{km} = 1000\,\mathrm{m}$; v manjšo enoto množimo: $2{,}5 \cdot 1000 = 2500\,\mathrm{m}$.« -/
theorem krog : 1 * km = 1000 * m ∧ 2.5 * km = 2.5 * 1000 * m ∧ 2.5 * 1000 * m = 2500 * m := by
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 3: ista dolžina d ima v enotah A in B števili d/A in d/B; d = (d/A)·A = (d/B)·B.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#skok-enako-dolg
besedilo: »Skok je enako dolg ne glede na enoto. Spremeni se le število, ki pove, kolikokrat gre enota vanj.« -/
theorem skok_enako_dolg (d A B : ℝ) (hA : 0 < A) (hB : 0 < B) (hAB : A ≠ B) (hd : 0 < d) :
    d / A * A = d ∧ d / B * B = d ∧ d / A ≠ d / B := by
  refine ⟨by field_simp, by field_simp, fun h => hAB ?_⟩
  rw [div_eq_div_iff hA.ne' hB.ne'] at h
  exact (mul_left_cancel₀ hd.ne' h).symm

example := skok_enako_dolg 6.45 1 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: faktorji med enotami.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#faktor
besedilo: »Faktor je odvisen od enot: med km in m je $1000$, med min in s $60$, v večjo enoto pa delimo.« -/
theorem faktor : km / m = 1000 ∧ minuta / sek = 60 ∧ m / cm = 100 ∧
    ∀ x y : ℝ, x * km = y * m ↔ x = y / 1000 := by
  refine ⟨by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], fun x y => ?_⟩
  norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  constructor <;> intro h <;> linarith

/-- Kviz 3, razlaga: v isto dolžino d gre manjših enot več; 1 m = 100 cm.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#manjsa-enota-vec
besedilo: »Manjša enota pomeni več kosov v isti dolžini: $1\,\mathrm{m} = 100\,\mathrm{cm}$.« -/
theorem manjsa_enota_vec (d A B : ℝ) (hB : 0 < B) (hAB : B < A) (hd : 0 < d) :
    d / A < d / B ∧ 1 * m = 100 * cm :=
  ⟨div_lt_div_of_pos_left hd hB hAB, by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]⟩

example := manjsa_enota_vec 6.45 1 0.01 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: prvi korak je pravilen.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#luka-1
besedilo: »Ura res ima $60$ minut, ta korak je pravilen.« -/
theorem luka_1 : 1 * ura = 60 * minuta := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 4: x minut je x·60 sekund (tretji korak), napačno je število 150 iz drugega.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#luka-3
besedilo: »Množenje minut s $60$ je pravi postopek. Napačno je število minut iz prejšnjega koraka.« -/
theorem luka_3 : (∀ x : ℝ, x * minuta = x * 60 * sek) ∧ (150 : ℝ) * 60 = 9000 ∧ 1.5 * ura ≠ 150 * minuta := by
  refine ⟨fun x => ?_, ?_, ?_⟩ <;> norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 4: 9000 s je 2,5 h, več od 1,5 h.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#luka-rezultat
besedilo: »$9000\,\mathrm{s}$ je $2{,}5\,\mathrm{h}$, kar je več od $1{,}5\,\mathrm{h}$.« -/
theorem luka_rezultat : 9000 * sek = 2.5 * ura ∧ 1.5 * ura < 2.5 * ura := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 4, razlaga: pravilno 90 min = 5400 s; 150 = 1,5·100 dobimo, če uro delimo na 100 minut.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#luka
besedilo: »$1{,}5\,\mathrm{h} = 1{,}5 \cdot 60 = 90\,\mathrm{min}$, nato $90 \cdot 60 = 5400\,\mathrm{s}$. Luka je uro razdelil na $100$ minut.« -/
theorem luka : 1.5 * ura = 1.5 * 60 * minuta ∧ (1.5 : ℝ) * 60 = 90 ∧ 90 * minuta = 90 * 60 * sek ∧
    (90 : ℝ) * 60 = 5400 ∧ 1.5 * ura = 5400 * sek ∧ ∀ n : ℝ, 1.5 * n = 150 ↔ n = 100 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, fun n => ?_⟩ <;> norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  constructor <;> intro h <;> linarith

/-- Kviz 5: 750 : 100 = 7,5 ni prav; mililiter je tisočinka litra.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#steklenica-100
besedilo: »To je deljenje s $100$. Mili pomeni tisočinko, zato deliš s $1000$.« -/
theorem steklenica_100 : (750 : ℝ) / 100 = 7.5 ∧ 750 * ml ≠ 7.5 * l ∧ 1000 * ml = 1 * l ∧
    ∀ x y : ℝ, y * ml = x * l ↔ x = y / 1000 := by
  refine ⟨?_, ?_, ?_, fun x y => ?_⟩ <;> norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  constructor <;> intro h <;> linarith

/-- Kviz 5: 750 : 10 = 75 ni prav; faktor je 1000.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#steklenica-10
besedilo: »To je deljenje z $10$. Med ml in l je faktor $1000$.« -/
theorem steklenica_10 : (750 : ℝ) / 10 = 75 ∧ 750 * ml ≠ 75 * l ∧ l / ml = 1000 := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 5: 750·1000 = 750 000 ni prav; v večji enoti je število manjše.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#steklenica-mnozeno
besedilo: »Tu je bilo množeno. Liter je večja enota, zato mora biti število manjše.« -/
theorem steklenica_mnozeno : (750 : ℝ) * 1000 = 750000 ∧ 750 * ml ≠ 750000 * l ∧ ml < l ∧
    ∀ x y : ℝ, 0 < y → x * l = y * ml → x < y := by
  have h : ml < l := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]
  exact ⟨by norm_num, by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili], h, fun x y hy he =>
    (v_vecjo l ml x y (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]) h hy he).1⟩

example := steklenica_mnozeno.2.2.2 0.75 750 (by norm_num) (by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili])

/-- Kviz 5, razlaga.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#steklenica
besedilo: »$1\,\mathrm{l} = 1000\,\mathrm{ml}$; v večjo enoto delimo: $750 : 1000 = 0{,}75\,\mathrm{l}$.« -/
theorem steklenica : 1 * l = 1000 * ml ∧ (750 : ℝ) / 1000 = 0.75 ∧ 750 * ml = 0.75 * l := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

/-- Kviz 1, razlaga: 1 l = 1 dm³ je tisočinka kubičnega metra.
trditev: FIZ-OS-8/fizikalne-kolicine-in-enote#liter
besedilo: »$1\,\mathrm{l} = 1\,\mathrm{dm^3}$.« -/
theorem liter : 1 * l = 1 * dm ^ 3 ∧ 1 * l = 0.001 * m ^ 3 := by norm_num [m, dm, cm, mm, km, kg, g, sek, minuta, ura, l, ml, kilo, hekto, deci, centi, mili]

end Evklid.Lekcije.FIZ_OS_8.FizikalneKolicineInEnote
