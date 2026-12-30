/-
vir: content/lessons/MAT-OS-9/linearne-neenacbe.md
sha256: 607dd163ea335deb3c74cf25f56cfa16754108b863afbbf128a2de09dd1c0160
Model: števila so realna števila brez enot (€, km, L, %, h so le v docstringih); decimalna števila so točni
ulomki v ℝ (0,5 = 1/2, 0,06 = 6/100, 3,9 = 39/10). Reševanje neenačbe je veriga `calc` ekvivalenc (↔) z vmesnimi
neenačbami iz lekcije, zato je dokazana celotna množica rešitev (obe smeri). Preizkusi so posebni računi.
Slika na premici je množica rešitev v ℝ: `Set.Ioi a` = vse desno od a brez a, `Set.Ici a` z a, `Set.Iio a` in `Set.Iic a`
levo od a; meja je edina točka roba (`frontier`), krogec je prazen, če meja ni v množici, in poln, če je. Cena, gorivo in
baterija so v dokazih zapisa neenačbe funkcije celega števila kilometrov z enako spremembo na kilometer.
Ni v Leanu: risbe številske premice kot slike; simulacija »Linearne neenačbe«; vprašanja in ponujeni odgovori kviza;
poimenovanja (stroga/nestroga, linearna neenačba, interval (−3, ∞)) in postopek v 5 korakih kot navodilo
(odpravljanje ulomkov z najmanjšim skupnim večkratnikom je dokazano kot množenje s pozitivnim številom);
pomen besed »vsaj« (ne manj kot) in »največ« (ne več kot) je privzet; smiselnost rešitev (»razdalja ne more biti negativna«: dokazana
je le množica 0 ≤ x ≤ 600 za x ≥ 0 oziroma 0 ≤ x ≤ 12); »prezrcali čez 0 na premici« kot slika (dokazano
−2 > −5); zemljevid v merilu 1 : 100 000 je dokazan le kot račun 100 000 cm = 1 km in razdalja 10 km → 10 cm
(»po zračni črti, cesta je daljša« je opis); »Neenačba ima običajno neskončno mnogo rešitev« je dokazana za
x < 4 (množica rešitev je neskončna); vrstni red korakov v kvizu 2 je dokazan kot pravilnost vsakega koraka.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.LinearneNeenacbe

/-! ## Zakaj se tega učimo in razlaga 1–3 -/

/-- Količina, ki se na vsako enoto spremeni za d, je po x enotah A + d·x.
pomozno -/
theorem enakomerno (c : ℕ → ℝ) (A d : ℝ) (h0 : c 0 = A) (h : ∀ x, c (x + 1) = c x + d) (x : ℕ) : c x = A + d * x := by
  induction x with
  | zero => simp [h0]
  | succ x ih => rw [h, ih]; push_cast; ring

/-- Razlaga 1 (avtobus): če vstop stane 2 € in vsak kilometer še 0,5 €, je cena c(x) največ 8 € natanko tedaj, ko velja
2 + 0,5x ≤ 8.
trditev: MAT-OS-9/linearne-neenacbe#avtobus-neenacba
besedilo: »cena vožnje mora biti manjša ali enaka $8\,€$. Če z $x$ označimo število kilometrov, je to **linearna neenačba** $2+0{,}5x \le 8$.« -/
theorem avtobus_neenacba (c : ℕ → ℝ) (h0 : c 0 = 2) (h : ∀ x, c (x + 1) = c x + 0.5) (x : ℕ) :
    c x ≤ 8 ↔ 2 + 0.5 * (x:ℝ) ≤ 8 := by rw [enakomerno c 2 0.5 h0 h x]
/-- Predpostavki trditve `avtobus_neenacba` se dasta izpolniti (cena 2 + 0,5x, 10 km). -/
example := avtobus_neenacba (fun x => 2 + 0.5 * (x:ℝ)) (by norm_num) (fun x => by push_cast; ring) 10

/-- Razlaga 2: rešitve neenačbe x < 4 so med drugim 3, 0, −5 in 3,9; število 4 ni rešitev, ker 4 < 4 ne drži.
trditev: MAT-OS-9/linearne-neenacbe#resitve-x-lt-4
besedilo: »Neenačba $x<4$ ima rešitve $3$; $0$; $-5$; $3{,}9$« -/
theorem resitve_x_lt_4 :
    (3:ℝ) < 4 ∧ (0:ℝ) < 4 ∧ (-5:ℝ) < 4 ∧ (39/10:ℝ) < 4 ∧ ¬ ((4:ℝ) < 4) := by norm_num

/-- Razlaga 2 in Povzetek (»neenačba ima običajno neskončno mnogo rešitev«): množica rešitev x < 4 je
neskončna.
trditev: MAT-OS-9/linearne-neenacbe#resitve-neskoncno
besedilo: »in še neskončno mnogo drugih.« -/
theorem resitve_x_lt_4_neskoncno : {x : ℝ | x < 4}.Infinite := Set.Iio_infinite 4

/-- Razlaga 3 (avtobus): 2 + 0,5x ≤ 8 ima rešitve natanko x ≤ 12, po korakih lekcije: odštejemo 2
(0,5x ≤ 6), delimo z 0,5 (x ≤ 12).
trditev: MAT-OS-9/linearne-neenacbe#avtobus
besedilo: »Pelješ se lahko največ $12\,\text{km}$.« -/
theorem avtobus (x : ℝ) : 2 + 1/2 * x ≤ 8 ↔ x ≤ 12 := by
  calc 2 + 1/2 * x ≤ 8 ↔ 1/2 * x ≤ 6 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ 12 := by constructor <;> intro h <;> linarith

/-- Razlaga 3, preizkus: pri x = 10 je cena 2 + 5 = 7 ≤ 8, pri x = 14 je 2 + 7 = 9 > 8.
trditev: MAT-OS-9/linearne-neenacbe#avtobus-preizkus
besedilo: »Preizkus: pri $x=10$ je cena $2+5=7$, kar ne presega $8$. Pri $x=14$ je cena $2+7=9$, kar je preveč.« -/
theorem avtobus_preizkus :
    (2:ℝ) + 1/2 * 10 = 2 + 5 ∧ (2:ℝ) + 5 = 7 ∧ (7:ℝ) ≤ 8 ∧
    (2:ℝ) + 1/2 * 14 = 2 + 7 ∧ (2:ℝ) + 7 = 9 ∧ ¬ ((9:ℝ) ≤ 8) := by norm_num

/-- Razlaga 5, premisli: pri x = 12 km je cena točno 8 € (meja je rešitev, poln krogec); če je x ≥ 0 (razdalja),
so rešitve natanko 0 ≤ x ≤ 12.
trditev: MAT-OS-9/linearne-neenacbe#avtobus-meja
besedilo: »Poln krogec, ker je znak nestrog: pri $12\,\text{km}$ plačaš točno $8\,€$, kar še gre. Pobarvaš levo od $12$, ker so rešitve manjše razdalje. V resnici razdalja ne more biti negativna, zato pri avtobusu pobarvamo samo od $0$ do $12$.« -/
theorem avtobus_meja (x : ℝ) (hx : 0 ≤ x) : (2:ℝ) + 1/2 * 12 = 8 ∧ (2 + 1/2 * x ≤ 8 ↔ 0 ≤ x ∧ x ≤ 12) := by
  refine ⟨by norm_num, ?_⟩
  rw [avtobus]
  exact ⟨fun h => ⟨hx, h⟩, fun h => h.2⟩

/-- Predpostavka `avtobus_meja` se da izpolniti (x = 5). -/
example := avtobus_meja 5 (by norm_num)

/-- Razlaga 3 (pravilo): prištevanje ali odštevanje istega števila na obeh straneh ne spremeni rešitev
(za <, ≤ in za odštevanje).
trditev: MAT-OS-9/linearne-neenacbe#pristevanje
besedilo: »Rešitve se res ne spremenijo, če na obeh straneh **prištejemo ali odštejemo** isto število« -/
theorem pristevanje (a b c : ℝ) :
    (a < b ↔ a + c < b + c) ∧ (a ≤ b ↔ a + c ≤ b + c) ∧ (a < b ↔ a - c < b - c) ∧ (a ≤ b ↔ a - c ≤ b - c) :=
  ⟨(add_lt_add_iff_right c).symm, (add_le_add_iff_right c).symm, (sub_lt_sub_iff_right c).symm,
    (sub_le_sub_iff_right c).symm⟩

/-- Razlaga 3 (pravilo): množenje ali deljenje obeh strani z istim pozitivnim številom ne spremeni rešitev.
trditev: MAT-OS-9/linearne-neenacbe#mnozenje-pozitivno
besedilo: »ali če obe strani **pomnožimo ali delimo z istim pozitivnim številom**.« -/
theorem mnozenje_pozitivno (a b c : ℝ) (hc : 0 < c) :
    (a < b ↔ a * c < b * c) ∧ (a ≤ b ↔ a * c ≤ b * c) ∧ (a < b ↔ a / c < b / c) ∧ (a ≤ b ↔ a / c ≤ b / c) :=
  ⟨(mul_lt_mul_iff_left₀ hc).symm, (mul_le_mul_iff_left₀ hc).symm, (div_lt_div_iff_of_pos_right hc).symm,
    (div_le_div_iff_of_pos_right hc).symm⟩

/-- Predpostavka `mnozenje_pozitivno` se da izpolniti (c = 2). -/
example := mnozenje_pozitivno 2 5 2 (by norm_num)

/-! ## Razlaga 4: množenje z negativnim številom -/

/-- Razlaga 4: »reševanje kot pri enačbi brez obrata« da x < −3, kar je napačno: −4 bi bilo po tem rešitev,
a −2·(−4) = 8 in 8 < 6 ne drži.
trditev: MAT-OS-9/linearne-neenacbe#skusnjava
besedilo: »Preverimo s številom $-4$, ki naj bi bilo rešitev: $-2\cdot(-4)=8$, $8<6$ pa ne drži.« -/
theorem skusnjava : (-4:ℝ) < -3 ∧ (-2:ℝ) * (-4) = 8 ∧ ¬ ((8:ℝ) < 6) := by norm_num

/-- Razlaga 4, premisli: 0 je rešitev −2x < 6 (−2·0 = 0 < 6), ni pa manjše od −3.
trditev: MAT-OS-9/linearne-neenacbe#skusnjava-nic
besedilo: »Je: $-2\cdot 0=0$ in $0<6$ drži. Število $0$ pa ni manjše od $-3$, zato odgovor $x<-3$ ne more biti pravilen.« -/
theorem skusnjava_nic : (-2:ℝ) * 0 = 0 ∧ (0:ℝ) < 6 ∧ ¬ ((0:ℝ) < -3) := by norm_num

/-- Razlaga 4 (popravek): −2x < 6 ima rešitve natanko x > −3.
trditev: MAT-OS-9/linearne-neenacbe#minus-2x
besedilo: »Popravek: pravilna rešitev je $x>-3$.« -/
theorem minus_2x (x : ℝ) : -2 * x < 6 ↔ x > -3 := by
  constructor <;> intro h <;> linarith

/-- Razlaga 4 (pravilo): pri množenju ali deljenju z negativnim številom se znak obrne (< postane >,
≤ postane ≥ in obratno).
trditev: MAT-OS-9/linearne-neenacbe#mnozenje-negativno
besedilo: »**če obe strani pomnožimo ali delimo z negativnim številom, se znak neenačbe obrne.** Znak $<$ postane $>$, $\le$ postane $\ge$ in obratno.« -/
theorem mnozenje_negativno (a b c : ℝ) (hc : c < 0) :
    (a < b ↔ a * c > b * c) ∧ (a ≤ b ↔ a * c ≥ b * c) ∧ (a < b ↔ a / c > b / c) ∧ (a ≤ b ↔ a / c ≥ b / c) :=
  ⟨(mul_lt_mul_right_of_neg hc).symm, (mul_le_mul_right_of_neg hc).symm, (div_lt_div_right_of_neg hc).symm,
    (div_le_div_right_of_neg hc).symm⟩

/-- Predpostavka `mnozenje_negativno` se da izpolniti (c = −1). -/
example := mnozenje_negativno 2 5 (-1) (by norm_num)

/-- Razlaga 4 (zakaj): iz 2 < 5 po množenju z −1 dobimo −2 in −5, in velja −2 > −5.
trditev: MAT-OS-9/linearne-neenacbe#obrat-primer
besedilo: »$-5$ je zdaj levo od $-2$, torej $-2>-5$.« -/
theorem obrat_primer : (2:ℝ) < 5 ∧ (2:ℝ) * (-1) = -2 ∧ (5:ℝ) * (-1) = -5 ∧ (-2:ℝ) > -5 := by norm_num

/-! ## Razlaga 5 in 6: zapis na premici, ulomki -/

/-- Razlaga 5: pri strogi neenakosti x > a meja a ni rešitev (prazen krogec), pri nestrogi x ≥ a je (poln
krogec); enako za < in ≤.
trditev: MAT-OS-9/linearne-neenacbe#meja
besedilo: »Pri **strogi** neenakosti ($<$, $>$) je na meji **prazen krogec**: meja ni rešitev. - Pri **nestrogi** neenakosti ($\le$, $\ge$) je na meji **poln krogec**: meja je rešitev.« -/
theorem meja (a : ℝ) : ¬ (a > a) ∧ a ≥ a ∧ ¬ (a < a) ∧ a ≤ a := by
  exact ⟨lt_irrefl a, le_refl a, lt_irrefl a, le_refl a⟩

/-- Razlaga 5: pri x > a in x < a je meja a edina točka roba množice rešitev in ni rešitev (prazen krogec).
trditev: MAT-OS-9/linearne-neenacbe#prazen-krogec
besedilo: »Pri **strogi** neenakosti ($<$, $>$) je na meji **prazen krogec**: meja ni rešitev.« -/
theorem prazen_krogec (a : ℝ) : (frontier {x : ℝ | x > a} = {a} ∧ a ∉ {x : ℝ | x > a}) ∧
    (frontier {x : ℝ | x < a} = {a} ∧ a ∉ {x : ℝ | x < a}) :=
  ⟨⟨frontier_Ioi, lt_irrefl a⟩, ⟨frontier_Iio, lt_irrefl a⟩⟩

/-- Razlaga 5: pri x ≤ a in x ≥ a je meja a edina točka roba množice rešitev in je rešitev (poln krogec).
trditev: MAT-OS-9/linearne-neenacbe#poln-krogec
besedilo: »Pri **nestrogi** neenakosti ($\le$, $\ge$) je na meji **poln krogec**: meja je rešitev.« -/
theorem poln_krogec (a : ℝ) : (frontier {x : ℝ | x ≤ a} = {a} ∧ a ∈ {x : ℝ | x ≤ a}) ∧
    (frontier {x : ℝ | x ≥ a} = {a} ∧ a ∈ {x : ℝ | x ≥ a}) :=
  ⟨⟨frontier_Iic, le_refl a⟩, ⟨frontier_Ici, le_refl a⟩⟩

/-- Razlaga 5: pri x > a so rešitve desno od a (a + h za vsak h > 0 je rešitev, a − h ni).
trditev: MAT-OS-9/linearne-neenacbe#smer-barvanja
besedilo: »Pobarvamo del premice, kjer so rešitve: pri $x>a$ desno od $a$, pri $x<a$ levo od $a$.« -/
theorem smer_barvanja (a h : ℝ) (hh : 0 < h) : a + h > a ∧ ¬ (a - h > a) ∧ a - h < a ∧ ¬ (a + h < a) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> [linarith; (intro h'; linarith); linarith; (intro h'; linarith)]

/-- Predpostavka `smer_barvanja` se da izpolniti (h = 1). -/
example := smer_barvanja (-3) 1 (by norm_num)

/-- Razlaga 6, korak 1: najmanjši skupni večkratnik imenovalcev je pozitiven, zato množenje z njim znaka ne
obrne (npr. lcm(2, 3) = 6 > 0).
trditev: MAT-OS-9/linearne-neenacbe#nsv-pozitiven
besedilo: »z najmanjšim skupnim večkratnikom imenovalcev, ki je pozitiven, zato se znak ne obrne« -/
theorem nsv_pozitiven (m n : ℕ) (hm : 0 < m) (hn : 0 < n) : 0 < Nat.lcm m n := Nat.lcm_pos hm hn

/-- Predpostavki `nsv_pozitiven` se dasta izpolniti (m = 2, n = 3, lcm = 6). -/
example := nsv_pozitiven 2 3 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: odštevanje 5 na obeh straneh ohrani znak in pusti x sam: x + 5 − 5 = x, 9 − 5 = 4.
trditev: MAT-OS-9/linearne-neenacbe#primer1-korak1
besedilo: »Na obeh straneh odštejemo $5$, da ostane $x$ sam: $x+5-5>9-5$.« -/
theorem primer1_korak1 (x : ℝ) : (x + 5 > 9 ↔ x + 5 - 5 > 9 - 5) ∧ x + 5 - 5 = x ∧ (9:ℝ) - 5 = 4 :=
  ⟨(sub_lt_sub_iff_right 5).symm, by ring, by norm_num⟩

/-- Primer 1: x + 5 > 9 ima rešitve natanko x > 4, po korakih: x + 5 − 5 > 9 − 5, x > 4.
trditev: MAT-OS-9/linearne-neenacbe#primer1
besedilo: »Odgovor: rešitve so vsa števila, večja od $4$.« -/
theorem primer1 (x : ℝ) : x + 5 > 9 ↔ x > 4 := by
  calc x + 5 > 9 ↔ x + 5 - 5 > 9 - 5 := by constructor <;> intro h <;> linarith
    _ ↔ x > 4 := by constructor <;> intro h <;> linarith

/-- Primer 1, korak 3: množica rešitev je vse desno od 4, na robu je le 4, ki ni rešitev (prazen krogec).
trditev: MAT-OS-9/linearne-neenacbe#primer1-premica
besedilo: »Na premici: prazen krogec pri $4$, ker je znak strog; pobarvano desno, ker so rešitve večje od $4$.« -/
theorem primer1_premica : {x : ℝ | x + 5 > 9} = Set.Ioi 4 ∧ frontier {x : ℝ | x + 5 > 9} = {4} ∧
    (4:ℝ) ∉ {x : ℝ | x + 5 > 9} := by
  have h : {x : ℝ | x + 5 > 9} = Set.Ioi 4 := by ext x; exact primer1 x
  rw [h]; exact ⟨rfl, frontier_Ioi, lt_irrefl _⟩

/-- Primer 1, preizkus: pri x = 5 je 5 + 5 = 10 > 9; pri x = 4 je 9 > 9 napačno.
trditev: MAT-OS-9/linearne-neenacbe#primer1-preizkus
besedilo: »Preizkus: pri $x=5$ je $5+5=10>9$, drži. Pri $x=4$ dobimo $9>9$, kar ne drži, zato je krogec prazen.« -/
theorem primer1_preizkus : (5:ℝ) + 5 = 10 ∧ (10:ℝ) > 9 ∧ (4:ℝ) + 5 = 9 ∧ ¬ ((9:ℝ) > 9) := by norm_num

/-- Primer 2, korak 1: prištejemo 7 na obeh straneh: 3x − 7 ≤ 8 ↔ 3x ≤ 15.
trditev: MAT-OS-9/linearne-neenacbe#primer2-korak1
besedilo: »Prištejemo $7$, da se znebimo $-7$ ob členu z $x$: $3x \le 15$.« -/
theorem primer2_korak1 (x : ℝ) : 3 * x - 7 + 7 = 3 * x ∧ (8:ℝ) + 7 = 15 ∧ (3 * x - 7 ≤ 8 ↔ 3 * x ≤ 15) :=
  ⟨by ring, by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, korak 2: 3 > 0, zato deljenje s 3 ohrani znak: 3x ≤ 15 ↔ 3x/3 ≤ 15/3 ↔ x ≤ 5.
trditev: MAT-OS-9/linearne-neenacbe#primer2-korak2
besedilo: »Delimo s $3$. Ker je $3$ pozitivno, se znak ne obrne: $x \le 5$.« -/
theorem primer2_korak2 (x : ℝ) : (3:ℝ) > 0 ∧ (3 * x ≤ 15 ↔ 3 * x / 3 ≤ 15 / 3) ∧ (3 * x / 3 ≤ 15 / 3 ↔ x ≤ 5) :=
  ⟨by norm_num, (mnozenje_pozitivno _ _ 3 (by norm_num)).2.2.2, fun h => by linarith, fun h => by linarith⟩

/-- Primer 2: 3x − 7 ≤ 8 ima rešitve natanko x ≤ 5, po korakih: 3x ≤ 15, x ≤ 5.
trditev: MAT-OS-9/linearne-neenacbe#primer2
besedilo: »Odgovor: rešitve so vsa števila, manjša ali enaka $5$.« -/
theorem primer2 (x : ℝ) : 3 * x - 7 ≤ 8 ↔ x ≤ 5 := by
  calc 3 * x - 7 ≤ 8 ↔ 3 * x ≤ 15 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ 5 := by constructor <;> intro h <;> linarith

/-- Primer 2, korak 3: množica rešitev je vse levo od 5 skupaj s 5, na robu je le 5, ki je rešitev (poln krogec).
trditev: MAT-OS-9/linearne-neenacbe#primer2-premica
besedilo: »Na premici: poln krogec pri $5$, ker je znak nestrog; pobarvano levo.« -/
theorem primer2_premica : {x : ℝ | 3 * x - 7 ≤ 8} = Set.Iic 5 ∧ frontier {x : ℝ | 3 * x - 7 ≤ 8} = {5} ∧
    (5:ℝ) ∈ {x : ℝ | 3 * x - 7 ≤ 8} := by
  have h : {x : ℝ | 3 * x - 7 ≤ 8} = Set.Iic 5 := by ext x; exact primer2 x
  rw [h]; exact ⟨rfl, frontier_Iic, le_refl _⟩

/-- Primer 2, preizkus: 3·5 − 7 = 8 ≤ 8; pri 0 je −7 ≤ 8; pri 6 je 11 ≤ 8 napačno.
trditev: MAT-OS-9/linearne-neenacbe#primer2-preizkus
besedilo: »Preizkus: pri $x=5$ je $3\cdot 5-7=8 \le 8$, drži. Pri $x=0$ je $-7 \le 8$, drži. Pri $x=6$ je $11 \le 8$, ne drži.« -/
theorem primer2_preizkus :
    (3:ℝ) * 5 - 7 = 8 ∧ (8:ℝ) ≤ 8 ∧ (3:ℝ) * 0 - 7 = -7 ∧ (-7:ℝ) ≤ 8 ∧ (3:ℝ) * 6 - 7 = 11 ∧ ¬ ((11:ℝ) ≤ 8) := by
  norm_num

/-- Primer 3, obrazec: pri 45 litrih na začetku in porabi 0,06 litra na kilometer je po x kilometrih ostanek g(x) = 45 − 0,06x,
ta pa je vsaj 9 natanko tedaj, ko velja 45 − 0,06x ≥ 9.
trditev: MAT-OS-9/linearne-neenacbe#primer3-obrazec
besedilo: »Ostanek goriva je $45-0{,}06x$ litrov in mora biti vsaj $9$: $45-0{,}06x \ge 9$« -/
theorem primer3_obrazec (g : ℕ → ℝ) (h0 : g 0 = 45) (h : ∀ x, g (x + 1) = g x - 0.06) (x : ℕ) :
    g x = 45 - 0.06 * x ∧ (g x ≥ 9 ↔ 45 - 0.06 * (x:ℝ) ≥ 9) := by
  have e : g x = 45 - 0.06 * x := by
    rw [enakomerno g 45 (-0.06) h0 (fun y => by rw [h]; ring) x]; ring
  exact ⟨e, by rw [e]⟩
/-- Predpostavki trditve `primer3_obrazec` se dasta izpolniti (g(x) = 45 − 0,06x, 100 km). -/
example := primer3_obrazec (fun x => 45 - 0.06 * (x:ℝ)) (by norm_num) (fun x => by push_cast; ring) 100

/-- Primer 3, korak 1: ostanek ni manjši od 9 (»vsaj 9«) natanko tedaj, ko je 45 − 0,06x ≥ 9.
trditev: MAT-OS-9/linearne-neenacbe#primer3-korak1
besedilo: »Zapišemo neenačbo, ker mora biti ostanek »vsaj« $9$, torej $\ge 9$: $45-0{,}06x \ge 9$.« -/
theorem primer3_korak1 (x : ℝ) : ¬ (45 - 0.06 * x < 9) ↔ 45 - 0.06 * x ≥ 9 := not_lt

/-- Primer 3, korak 2: odštejemo 45 na obeh straneh: −0,06x ≥ −36.
trditev: MAT-OS-9/linearne-neenacbe#primer3-korak2
besedilo: »Odštejemo $45$ na obeh straneh: $-0{,}06x \ge -36$.« -/
theorem primer3_korak2 (x : ℝ) : (9:ℝ) - 45 = -36 ∧ (45 - 0.06 * x ≥ 9 ↔ -0.06 * x ≥ -36) :=
  ⟨by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Primer 3 (gorivo): 45 − 0,06x ≥ 9 ima rešitve natanko x ≤ 600, po korakih: −0,06x ≥ −36, x ≤ 600.
trditev: MAT-OS-9/linearne-neenacbe#primer3
besedilo: »Delimo z $-0{,}06$. Število je negativno, zato se znak obrne: $x \le 600$.« -/
theorem primer3 (x : ℝ) : 45 - 6/100 * x ≥ 9 ↔ x ≤ 600 := by
  calc 45 - 6/100 * x ≥ 9 ↔ -(6/100) * x ≥ -36 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ 600 := by constructor <;> intro h <;> linarith

/-- Primer 3, korak 4: za pot x ≥ 0 so rešitve natanko 0 ≤ x ≤ 600.
trditev: MAT-OS-9/linearne-neenacbe#primer3-pot
besedilo: »Pot ne more biti negativna, zato velja $0 \le x \le 600$.« -/
theorem primer3_pot (x : ℝ) (hx : 0 ≤ x) : 45 - 6/100 * x ≥ 9 ↔ 0 ≤ x ∧ x ≤ 600 := by
  rw [primer3]
  exact ⟨fun h => ⟨hx, h⟩, fun h => h.2⟩

/-- Predpostavka `primer3_pot` se da izpolniti (x = 100). -/
example := primer3_pot 100 (by norm_num)

/-- Primer 3, preizkus: pri 600 km ostane 45 − 36 = 9 L, pri 700 km samo 3 L (premalo).
trditev: MAT-OS-9/linearne-neenacbe#primer3-preizkus
besedilo: »Preizkus: pri $x=600$ ostane $45-36=9$ litrov, točno dovolj. Pri $x=700$ ostanejo samo $3$ litri, premalo.« -/
theorem primer3_preizkus :
    (45:ℝ) - 6/100 * 600 = 45 - 36 ∧ (45:ℝ) - 36 = 9 ∧ (45:ℝ) - 6/100 * 700 = 3 ∧ ¬ ((3:ℝ) ≥ 9) := by norm_num

/-- Primer 3 (pozabljen obrat): x ≥ 600 ni pravilna množica rešitev: x = 0 je rešitev neenačbe, ne izpolni pa
x ≥ 600 (da x = 700 ni rešitev, je v `primer3_preizkus`).
trditev: MAT-OS-9/linearne-neenacbe#primer3-brez-obrata
besedilo: »Če bi pozabil obrniti znak, bi dobil $x \ge 600$. To bi pomenilo, da je kratka pot prepovedana, dolga pa dovoljena, kar je očitno nesmiselno.« -/
theorem primer3_brez_obrata : ¬ ∀ x : ℝ, (45 - 6/100 * x ≥ 9 ↔ x ≥ 600) := by
  intro h
  have := (h 0).mp (by norm_num)
  norm_num at this

/-- Primer 4: 5 − 2x < 3x + 15 ima rešitve natanko x > −2, po korakih: 5 − 5x < 15, −5x < 10, x > −2.
trditev: MAT-OS-9/linearne-neenacbe#primer4
besedilo: »Delimo z $-5$, ki je negativno, zato obrnemo znak: $x>-2$.« -/
theorem primer4 (x : ℝ) : 5 - 2 * x < 3 * x + 15 ↔ x > -2 := by
  calc 5 - 2 * x < 3 * x + 15 ↔ 5 - 5 * x < 15 := by constructor <;> intro h <;> linarith
    _ ↔ -5 * x < 10 := by constructor <;> intro h <;> linarith
    _ ↔ x > -2 := by constructor <;> intro h <;> linarith

/-- Primer 4, korak 1: odštejemo 3x na obeh straneh: 5 − 2x < 3x + 15 ↔ 5 − 5x < 15.
trditev: MAT-OS-9/linearne-neenacbe#primer4-korak1
besedilo: »Člene z $x$ zberemo na levi, zato na obeh straneh odštejemo $3x$: $5-5x<15$.« -/
theorem primer4_korak1 (x : ℝ) : 5 - 2 * x < 3 * x + 15 ↔ 5 - 5 * x < 15 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 4, korak 2: odštejemo 5 na obeh straneh: 5 − 5x < 15 ↔ −5x < 10.
trditev: MAT-OS-9/linearne-neenacbe#primer4-korak2
besedilo: »Odštejemo $5$ na obeh straneh: $-5x<10$.« -/
theorem primer4_korak2 (x : ℝ) : 5 - 5 * x < 15 ↔ -5 * x < 10 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 4, preizkus: pri x = 0 je 5 < 15; pri x = −3 je levo 11, desno 6, in 11 < 6 ne drži.
trditev: MAT-OS-9/linearne-neenacbe#primer4-preizkus
besedilo: »Preizkus: pri $x=0$ je $5<15$, drži; pri $x=-3$ je levo $11$, desno $6$, in $11<6$ ne drži.« -/
theorem primer4_preizkus :
    (5:ℝ) - 2 * 0 = 5 ∧ (3:ℝ) * 0 + 15 = 15 ∧ (5:ℝ) < 15 ∧
    (5:ℝ) - 2 * (-3) = 11 ∧ (3:ℝ) * (-3) + 15 = 6 ∧ ¬ ((11:ℝ) < 6) := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1: −3x > 12 ima rešitve natanko x < −4; x > −4 je napačno (0 > −4, a 0 > 12 ne drži).
trditev: MAT-OS-9/linearne-neenacbe#napaka-obrat
besedilo: »Preizkus z $x=0$ pokaže napako: $0>12$ ne drži, $0$ pa je večje od $-4$. Pravilno: delimo z $-3$ in obrnemo znak, $x<-4$.« -/
theorem napaka_obrat (x : ℝ) : (-3 * x > 12 ↔ x < -4) ∧ ((0:ℝ) > -4 ∧ ¬ ((-3:ℝ) * 0 > 12)) := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Pogoste napake 2: 2x > −6 ima rešitve natanko x > −3 (delimo s pozitivnim 2, znak ostane).
trditev: MAT-OS-9/linearne-neenacbe#napaka-minus
besedilo: »Tu delimo s pozitivnim $2$, zato je $x>-3$.« -/
theorem napaka_minus (x : ℝ) : 2 * x > -6 ↔ x > -3 := by
  constructor <;> intro h <;> linarith

/-- Pogoste napake 3: 5 je rešitev x ≤ 5, ker 5 ≤ 5 drži (poln krogec).
trditev: MAT-OS-9/linearne-neenacbe#napaka-krogec
besedilo: »Število $5$ pa je rešitev, saj $5 \le 5$ drži.« -/
theorem napaka_krogec : (5:ℝ) ≤ 5 := le_refl 5

/-- Pogoste napake 4 in 5: −2 < x je isto kot x > −2 (ne x < −2); rešitve so desno od −2, npr. 0.
trditev: MAT-OS-9/linearne-neenacbe#napaka-strani
besedilo: »Zamenjati strani pomeni tudi zamenjati smer znaka: $-2<x$ je isto kot $x>-2$.« -/
theorem napaka_strani (x : ℝ) : (-2 < x ↔ x > -2) ∧ ((-2:ℝ) < 0) ∧ ¬ ((-2 < (0:ℝ)) ↔ (0:ℝ) < -2) := by
  refine ⟨Iff.rfl, by norm_num, by norm_num⟩

/-- Pogoste napake 4: rešitve −2 < x so natanko števila, večja od −2, torej desno; 0 je med njimi, v levi množici x < −2 pa ga
ni.
trditev: MAT-OS-9/linearne-neenacbe#napaka-smer
besedilo: »Rešitve so števila, večja od $-2$, torej desno. Preveri z enim številom, na primer $0$.« -/
theorem napaka_smer : {x : ℝ | -2 < x} = Set.Ioi (-2) ∧ (0:ℝ) ∈ {x : ℝ | -2 < x} ∧ (0:ℝ) ∉ Set.Iio (-2:ℝ) := by
  refine ⟨rfl, ?_, ?_⟩
  · show (-2:ℝ) < 0; norm_num
  · show ¬ ((0:ℝ) < -2); norm_num

/-! ## Povzetek -/

/-- Povzetek: prištevanje, odštevanje ter množenje in deljenje s pozitivnim c ohranijo znak (za < in ≤).
trditev: MAT-OS-9/linearne-neenacbe#povzetek-znak-ostane
besedilo: »Prištevanje, odštevanje ter množenje in deljenje s pozitivnim številom ne spremenijo znaka.« -/
theorem povzetek_znak_ostane (a b : ℝ) : (∀ d, (a < b ↔ a + d < b + d) ∧ (a ≤ b ↔ a + d ≤ b + d) ∧
      (a < b ↔ a - d < b - d) ∧ (a ≤ b ↔ a - d ≤ b - d)) ∧
    (∀ c > 0, (a < b ↔ a * c < b * c) ∧ (a ≤ b ↔ a * c ≤ b * c) ∧ (a < b ↔ a / c < b / c) ∧ (a ≤ b ↔ a / c ≤ b / c)) :=
  ⟨fun d => pristevanje a b d, fun c hc => mnozenje_pozitivno a b c hc⟩

/-- Predpostavka v trditvi `povzetek_znak_ostane` se da izpolniti (2 in 5, c = 3). -/
example := (povzetek_znak_ostane 2 5).2 3 (by norm_num)

/-- Povzetek: množenje in deljenje z negativnim c obrneta znak: a < b ↔ ac > bc, a > b ↔ ac < bc, enako pri deljenju.
trditev: MAT-OS-9/linearne-neenacbe#povzetek-znak-obrne
besedilo: »Množenje ali deljenje z **negativnim** številom **obrne** znak.« -/
theorem povzetek_znak_obrne (a b c : ℝ) (hc : c < 0) : (a < b ↔ a * c > b * c) ∧ (a > b ↔ a * c < b * c) ∧
    (a < b ↔ a / c > b / c) ∧ (a > b ↔ a / c < b / c) :=
  ⟨(mnozenje_negativno a b c hc).1, (mnozenje_negativno b a c hc).1, (mnozenje_negativno a b c hc).2.2.1,
    (mnozenje_negativno b a c hc).2.2.1⟩
/-- Predpostavka trditve `povzetek_znak_obrne` se da izpolniti (2 in 5, c = −1). -/
example := povzetek_znak_obrne 2 5 (-1) (by norm_num)

/-- Povzetek: pri strogih znakih nobena točka roba ni rešitev (prazen krogec), pri nestrogih je vsaka (poln krogec).
trditev: MAT-OS-9/linearne-neenacbe#povzetek-krogci
besedilo: »Strogi znaki ($<$, $>$): na premici prazen krogec. Nestrogi znaki ($\le$, $\ge$): poln krogec.« -/
theorem povzetek_krogci (a : ℝ) :
    ({x : ℝ | x < a} ∩ frontier {x : ℝ | x < a} = ∅ ∧ {x : ℝ | x > a} ∩ frontier {x : ℝ | x > a} = ∅) ∧
    ({x : ℝ | x ≤ a} ∩ frontier {x : ℝ | x ≤ a} = {a} ∧ {x : ℝ | x ≥ a} ∩ frontier {x : ℝ | x ≥ a} = {a}) := by
  obtain ⟨⟨h1, h1'⟩, h2, h2'⟩ := prazen_krogec a
  obtain ⟨⟨h3, h3'⟩, h4, h4'⟩ := poln_krogec a
  rw [h1, h2, h3, h4]
  exact ⟨⟨Set.inter_singleton_eq_empty.2 h2', Set.inter_singleton_eq_empty.2 h1'⟩,
    Set.inter_eq_right.2 (Set.singleton_subset_iff.2 h3'), Set.inter_eq_right.2 (Set.singleton_subset_iff.2 h4')⟩

/-! ## Drugače: Kot zgodba, korak za korakom, bolj natančno -/

/-- Kot zgodba: če je baterija na začetku 100 % in na vsak kilometer porabi 4 %, ostane po x kilometrih vsaj 20 % natanko
tedaj, ko velja 100 − 4x ≥ 20.
trditev: MAT-OS-9/linearne-neenacbe#kolo-neenacba
besedilo: »$$100-4x \ge 20$$« -/
theorem kolo_neenacba (b : ℕ → ℝ) (h0 : b 0 = 100) (h : ∀ x, b (x + 1) = b x - 4) (x : ℕ) :
    b x ≥ 20 ↔ 100 - 4 * (x:ℝ) ≥ 20 := by
  rw [enakomerno b 100 (-4) h0 (fun y => by rw [h]; ring) x, neg_mul, ← sub_eq_add_neg]
/-- Predpostavki trditve `kolo_neenacba` se dasta izpolniti (100 − 4x, 5 km). -/
example := kolo_neenacba (fun x => 100 - 4 * (x:ℝ)) (by norm_num) (fun x => by push_cast; ring) 5

/-- Kot zgodba: 100 − 4x ≥ 20 ima rešitve natanko x ≤ 20, po korakih: −4x ≥ −80, x ≤ 20.
trditev: MAT-OS-9/linearne-neenacbe#kolo
besedilo: »Spomni se: delila je z negativnim številom, znak se obrne. Pravilno je $x \le 20$.« -/
theorem kolo (x : ℝ) : 100 - 4 * x ≥ 20 ↔ x ≤ 20 := by
  calc 100 - 4 * x ≥ 20 ↔ -4 * x ≥ -80 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ 20 := by constructor <;> intro h <;> linarith

/-- Kot zgodba: Majin zapis x ≥ 20 je napačen: pri x = 5 ostane 100 − 20 = 80 % ≥ 20 %, a 5 ≥ 20 ne drži.
trditev: MAT-OS-9/linearne-neenacbe#kolo-napaka
besedilo: »Maja preizkusi $x=5$: ostane $100-20=80\,\%$, kar je več kot $20\,\%$. Pet kilometrov je torej rešitev, njen zapis pa pravi, da ni.« -/
theorem kolo_napaka : (100:ℝ) - 4 * 5 = 100 - 20 ∧ (100:ℝ) - 20 = 80 ∧ (80:ℝ) ≥ 20 ∧ ¬ ((5:ℝ) ≥ 20) := by
  norm_num

/-- Kot zgodba: pot tja in nazaj (2x) največ 20 km pomeni koča največ 10 km daleč (2x ≤ 20 ↔ x ≤ 10).
trditev: MAT-OS-9/linearne-neenacbe#kolo-tja-nazaj
besedilo: »Pot tja in nazaj je dvakrat daljša, zato je koča lahko oddaljena največ $10\,\text{km}$.« -/
theorem kolo_tja_nazaj (x : ℝ) : 2 * x ≤ 20 ↔ x ≤ 10 := by
  constructor <;> intro h <;> linarith

/-- Kot zgodba: v merilu 1 : 100 000 je 1 cm na zemljevidu 100 000 cm = 1 km v naravi (1 km = 1000 m,
1 m = 100 cm), zato je 10 km na zemljevidu 10 cm.
trditev: MAT-OS-9/linearne-neenacbe#merilo
besedilo: »Na zemljevidu v merilu $1 : 100\,000$ je $1\,\text{cm}$ enak $1\,\text{km}$, zato z ravnilom išče koče največ $10\,\text{cm}$ od izposojevalnice« -/
theorem merilo : (1:ℝ) * 100000 = 1000 * 100 ∧ (10:ℝ) * 100000 / 100000 = 10 := by norm_num

/-- Korak za korakom, vrstica 2: odštejemo 6, znak ostane: −4x + 6 ≥ 18 ↔ −4x ≥ 12.
trditev: MAT-OS-9/linearne-neenacbe#korak2
besedilo: »| 2 | $-4x \ge 12$ | odštejemo $6$, znak ostane |« -/
theorem korak2 (x : ℝ) : (18:ℝ) - 6 = 12 ∧ (-4 * x + 6 ≥ 18 ↔ -4 * x ≥ 12) :=
  ⟨by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Korak za korakom: −4x + 6 ≥ 18 ima rešitve natanko x ≤ −3, po korakih: −4x ≥ 12, x ≤ −3.
trditev: MAT-OS-9/linearne-neenacbe#korak
besedilo: »| 3 | $x \le -3$ | delimo z $-4$, znak se obrne |« -/
theorem korak (x : ℝ) : -4 * x + 6 ≥ 18 ↔ x ≤ -3 := by
  calc -4 * x + 6 ≥ 18 ↔ -4 * x ≥ 12 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ -3 := by constructor <;> intro h <;> linarith

/-- Korak za korakom, vrstica 4: množica rešitev je vse levo od −3 skupaj z −3; −3 je edina točka roba in je rešitev (poln
krogec).
trditev: MAT-OS-9/linearne-neenacbe#korak4
besedilo: »| 4 | poln krogec pri $-3$ | znak je nestrog, pobarvamo levo |« -/
theorem korak4 : {x : ℝ | -4 * x + 6 ≥ 18} = Set.Iic (-3) ∧ frontier {x : ℝ | -4 * x + 6 ≥ 18} = {-3} ∧
    (-3:ℝ) ∈ {x : ℝ | -4 * x + 6 ≥ 18} := by
  have h : {x : ℝ | -4 * x + 6 ≥ 18} = Set.Iic (-3) := by ext x; exact korak x
  rw [h]; exact ⟨rfl, frontier_Iic, le_refl _⟩

/-- Korak za korakom: −5 in −3 izpolnita x ≤ −3, 0 pa ne; enako odloči prvotna neenačba −4x + 6 ≥ 18.
trditev: MAT-OS-9/linearne-neenacbe#korak-ujemanje
besedilo: »Števili $-5$ in $-3$ sta v rešitvi $x \le -3$, število $0$ pa ne. Vse se ujema.« -/
theorem korak_ujemanje : ((-5:ℝ) ≤ -3 ∧ (-3:ℝ) ≤ -3 ∧ ¬ ((0:ℝ) ≤ -3)) ∧
    ((-4:ℝ) * (-5) + 6 ≥ 18 ∧ (-4:ℝ) * (-3) + 6 ≥ 18 ∧ ¬ ((-4:ℝ) * 0 + 6 ≥ 18)) := by norm_num

/-- Korak za korakom, preizkus s tremi števili: −5 → 26 (≥ 18), −3 → 18 (≥ 18), 0 → 6 (ni ≥ 18).
trditev: MAT-OS-9/linearne-neenacbe#korak-preizkus
besedilo: »| $-5$ | $26$ | da | | $-3$ | $18$ | da | | $0$ | $6$ | ne |« -/
theorem korak_preizkus :
    (-4:ℝ) * (-5) + 6 = 26 ∧ (26:ℝ) ≥ 18 ∧ (-4:ℝ) * (-3) + 6 = 18 ∧ (18:ℝ) ≥ 18 ∧
    (-4:ℝ) * 0 + 6 = 6 ∧ ¬ ((6:ℝ) ≥ 18) := by norm_num

/-- Bolj natančno: bc − ac = (b − a)·c.
trditev: MAT-OS-9/linearne-neenacbe#razlika-produkt
besedilo: »$$bc-ac=(b-a)\cdot c$$« -/
theorem razlika_produkt (a b c : ℝ) : b * c - a * c = (b - a) * c := by ring

/-- Bolj natančno: iz a < b in c < 0 sledi bc < ac, torej ac > bc (znak se obrne), po korakih: b − a > 0,
(b − a)c < 0, bc − ac < 0.
trditev: MAT-OS-9/linearne-neenacbe#obrat-dokaz
besedilo: »Iz $a<b$ torej sledi $ac>bc$: znak se je obrnil.« -/
theorem obrat_dokaz (a b c : ℝ) (hab : a < b) (hc : c < 0) : a * c > b * c := by
  have h1 : 0 < b - a := by linarith
  have h2 : (b - a) * c < 0 := mul_neg_of_pos_of_neg h1 hc
  have h3 : b * c - a * c < 0 := by rw [razlika_produkt]; exact h2
  linarith

/-- Predpostavki `obrat_dokaz` se dasta izpolniti (a = 2, b = 5, c = −1). -/
example := obrat_dokaz 2 5 (-1) (by norm_num) (by norm_num)

/-- Bolj natančno: (b + c) − (a + c) = b − a, zato iz a < b sledi a + c < b + c za vsak c (pozitiven ali
negativen).
trditev: MAT-OS-9/linearne-neenacbe#pristevanje-dokaz
besedilo: »Pri prištevanju je drugače: $(b+c)-(a+c)=b-a>0$, zato ostane $a+c<b+c$, ne glede na to, ali je $c$ pozitiven ali negativen.« -/
theorem pristevanje_dokaz (a b c : ℝ) (hab : a < b) : (b + c) - (a + c) = b - a ∧ a + c < b + c :=
  ⟨by ring, by linarith⟩

/-- Predpostavka `pristevanje_dokaz` se da izpolniti (a = 2, b = 5). -/
example := pristevanje_dokaz 2 5 (-7) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: »največ 12« je d ≤ 12: 12 izpolni d ≤ 12, ne pa d < 12; 11 izpolni d ≤ 12, ne pa d ≥ 12.
trditev: MAT-OS-9/linearne-neenacbe#kviz1
besedilo: »»Največ $12$« pomeni, da je tudi točno $12\,\text{km}$ dovoljeno. Strogi znak $<$ bi $12$ izključil.« -/
theorem kviz1 : (12:ℝ) ≤ 12 ∧ ¬ ((12:ℝ) < 12) ∧ (11:ℝ) ≤ 12 ∧ ¬ ((11:ℝ) ≥ 12) := by norm_num

/-- Preveri se 1, napačni d ≥ 12: »vsaj 12« (ne manj kot 12) je d ≥ 12, »največ 12« (ne več kot 12) pa d ≤ 12; obema ustreza
le 12.
trditev: MAT-OS-9/linearne-neenacbe#kviz1-vsaj
besedilo: »$d \ge 12$ pomeni »vsaj $12$«, torej $12$ ali več. Mi pa želimo $12$ ali manj.« -/
theorem kviz1_vsaj (d : ℝ) : (¬ (d < 12) ↔ d ≥ 12) ∧ (¬ (d > 12) ↔ d ≤ 12) ∧ (d ≥ 12 ∧ d ≤ 12 ↔ d = 12) :=
  ⟨not_lt, not_lt, fun h => le_antisymm h.2 h.1, fun h => ⟨h.ge, h.le⟩⟩

/-- Preveri se 1: »največ 12« je d < 12 ali d = 12, torej d ≤ 12; 12 je edina točka roba in je rešitev (poln krogec).
trditev: MAT-OS-9/linearne-neenacbe#kviz1-najvec
besedilo: »»Največ $12$« pomeni »manjše ali enako $12$«: $d \le 12$. Na premici je pri $12$ poln krogec.« -/
theorem kviz1_najvec : (∀ d : ℝ, (d < 12 ∨ d = 12) ↔ d ≤ 12) ∧ frontier {d : ℝ | d ≤ 12} = {12} ∧
    (12:ℝ) ∈ {d : ℝ | d ≤ 12} := ⟨fun _ => le_iff_lt_or_eq.symm, (poln_krogec 12).1⟩

/-- Preveri se 2: 4 − 2x ≥ 10 ima rešitve natanko x ≤ −3, po korakih: −2x ≥ 6, x ≤ −3.
trditev: MAT-OS-9/linearne-neenacbe#kviz2
besedilo: »Odštejemo $4$: $-2x \ge 6$. Delimo z negativnim $-2$ in obrnemo znak: $x \le -3$.« -/
theorem kviz2 (x : ℝ) : 4 - 2 * x ≥ 10 ↔ x ≤ -3 := by
  calc 4 - 2 * x ≥ 10 ↔ -2 * x ≥ 6 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ -3 := by constructor <;> intro h <;> linarith

/-- Preveri se 2, neobrnjen znak: −2x ≥ 6 ↔ x ≤ −3; 0 ustreza napačnemu x ≥ −3, neenačbi 4 − 2x ≥ 10 pa ne (4 ≥ 10 ne drži).
trditev: MAT-OS-9/linearne-neenacbe#kviz2-neobrnjen
besedilo: »Pri deljenju z negativnim številom $-2$ je treba znak obrniti. Preizkus z $x=0$: $4 \ge 10$ ne drži, $0$ pa je večje od $-3$.« -/
theorem kviz2_neobrnjen (x : ℝ) : (-2 * x ≥ 6 ↔ x ≤ -3) ∧ (4:ℝ) - 2 * 0 = 4 ∧ ¬ ((4:ℝ) ≥ 10) ∧ (0:ℝ) > -3 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 2, tretji (napačni) postopek: koraki 4 ≥ 10 + 2x, −6 ≥ 2x so pravilni, iz −6 ≥ 2x pa sledi
x ≤ −3 (delimo s pozitivnim 2), ne x ≥ −3. Preizkus z x = 0 izloči x ≥ −3, preizkus z x = −3: 4 + 6 = 10 ≥ 10.
trditev: MAT-OS-9/linearne-neenacbe#kviz2-koraki
besedilo: »Delimo s pozitivnim $2$, zato znaka ne obrnemo. Iz $-6 \ge 2x$ sledi $-3 \ge x$, torej $x \le -3$.« -/
theorem kviz2_koraki (x : ℝ) :
    (4 - 2 * x ≥ 10 ↔ 4 ≥ 10 + 2 * x) ∧ (4 ≥ 10 + 2 * x ↔ -6 ≥ 2 * x) ∧ (-6 ≥ 2 * x ↔ x ≤ -3) ∧
    ((0:ℝ) ≥ -3 ∧ ¬ ((4:ℝ) - 2 * 0 ≥ 10)) ∧ (4:ℝ) - 2 * (-3) = 4 + 6 ∧ (4:ℝ) + 6 ≥ 10 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Preveri se 3: 3x > −12 ima rešitve natanko x > −4 (delimo s pozitivnim 3); preizkus x = 0: 0 > −12.
trditev: MAT-OS-9/linearne-neenacbe#kviz3
besedilo: »Delimo s pozitivnim številom $3$, zato znak ostane: $x>-4$. Preizkus z $x=0$: $0>-12$, drži.« -/
theorem kviz3 (x : ℝ) : (3 * x > -12 ↔ x > -4) ∧ (3:ℝ) * 0 > -12 := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Preveri se 3: množenje ali deljenje obrne znak natanko pri negativnem številu c, ohrani ga natanko pri pozitivnem.
trditev: MAT-OS-9/linearne-neenacbe#kviz3-obrat
besedilo: »Znak se obrne samo pri množenju ali deljenju z negativnim številom.« -/
theorem kviz3_obrat (c : ℝ) : ((∀ a b : ℝ, a < b ↔ a * c > b * c) ↔ c < 0) ∧ ((∀ a b : ℝ, a < b ↔ a / c > b / c) ↔ c < 0) ∧
    ((∀ a b : ℝ, a < b ↔ a * c < b * c) ↔ c > 0) := by
  refine ⟨⟨fun h => ?_, fun h a b => (mnozenje_negativno a b c h).1⟩,
    ⟨fun h => ?_, fun h a b => (mnozenje_negativno a b c h).2.2.1⟩, ⟨fun h => ?_, fun h a b => (mnozenje_pozitivno a b c h).1⟩⟩
  · have := (h 0 1).1 one_pos; linarith
  · have := (h 0 1).1 one_pos
    rw [zero_div, one_div] at this; exact inv_lt_zero.1 this
  · have := (h 0 1).1 one_pos; linarith

/-- Preveri se 4: −3x < 12 ima rešitve natanko x > −4 (prazen krogec pri −4: −3·(−4) = 12 in 12 < 12 ne drži;
12/(−3) = −4).
trditev: MAT-OS-9/linearne-neenacbe#kviz4
besedilo: »Delimo z $-3$ in obrnemo znak: $x>-4$.« -/
theorem kviz4 (x : ℝ) : (-3 * x < 12 ↔ x > -4) ∧ (-3:ℝ) * (-4) = 12 ∧ ¬ ((12:ℝ) < 12) ∧ (12:ℝ) / (-3) = -4 := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 3, napačni odgovor x < −4: množica rešitev ni x < −4 (x = 0 je rešitev 3x > −12, ni pa < −4).
pomozno – razlaga in povratni informaciji pri vprašanju 3 ne povesta, da x = 0 izloči odgovor x < −4 -/
theorem kviz3_napaka : ¬ ∀ x : ℝ, (3 * x > -12 ↔ x < -4) := by
  intro h
  have := (h 0).mp (by norm_num)
  norm_num at this

/-- Preveri se 4, napačni odgovori: rešitve −3x < 12 niso x < −4 (pobarvano levo) in niso x > 4 (krogec pri 4),
ker je x = 0 rešitev; 12/(−3) = −4, ne 4; meja −4 ni rešitev (−3·(−4) = 12 < 12 ne drži), zato krogec ni poln.
trditev: MAT-OS-9/linearne-neenacbe#kviz4-napake
besedilo: »Pri deljenju se je izgubil predznak: $\dfrac{12}{-3}=-4$, ne $4$.« -/
theorem kviz4_napake : ¬ (∀ x : ℝ, (-3 * x < 12 ↔ x < -4)) ∧ ¬ (∀ x : ℝ, (-3 * x < 12 ↔ x > 4)) ∧
    (12:ℝ) / (-3) ≠ 4 ∧ ¬ ((-3:ℝ) * (-4) < 12) := by
  refine ⟨fun h => ?_, fun h => ?_, by norm_num, by norm_num⟩
  · have := (h 0).mp (by norm_num)
    norm_num at this
  · have := (h 0).mp (by norm_num)
    norm_num at this

/-- Preveri se 4, »pobarvano levo«: množica rešitev −3x < 12 je vse desno od −4, slika »levo« pa je množica x < −4, ki je druga.
trditev: MAT-OS-9/linearne-neenacbe#kviz4-levo
besedilo: »To je slika za $x<-4$: pri deljenju z $-3$ znak ni bil obrnjen.« -/
theorem kviz4_levo : {x : ℝ | -3 * x < 12} = Set.Ioi (-4) ∧ {x : ℝ | -3 * x < 12} ≠ {x : ℝ | x < -4} := by
  have h : {x : ℝ | -3 * x < 12} = Set.Ioi (-4) := by ext x; exact (kviz4 x).1
  refine ⟨h, fun e => ?_⟩
  have h0 : (0:ℝ) ∈ {x : ℝ | -3 * x < 12} := by show (-3:ℝ) * 0 < 12; norm_num
  rw [e] at h0
  have h1 : (0:ℝ) < -4 := h0
  norm_num at h1

/-- Preveri se 4, »poln krogec«: −4 je edina točka roba množice rešitev, a ni rešitev, ker je −3 · (−4) = 12 in 12 < 12 ne drži.
trditev: MAT-OS-9/linearne-neenacbe#kviz4-poln
besedilo: »Znak je strog, zato $-4$ ni rešitev in krogec je prazen. Preveri: $-3\cdot(-4)=12$, $12<12$ ne drži.« -/
theorem kviz4_poln : (-3:ℝ) * (-4) = 12 ∧ ¬ ((12:ℝ) < 12) ∧ (-4:ℝ) ∉ {x : ℝ | -3 * x < 12} ∧
    frontier {x : ℝ | -3 * x < 12} = {-4} := by
  rw [kviz4_levo.1]
  exact ⟨by norm_num, by norm_num, lt_irrefl _, frontier_Ioi⟩

/-- Preveri se 5: 40 − 16t ≤ 8 ima rešitve natanko t ≥ 2, po korakih: −16t ≤ −32, t ≥ 2. Po 2 urah ostane
točno 8 km, po 1 uri še 24 km.
trditev: MAT-OS-9/linearne-neenacbe#kviz5
besedilo: »$40-16t \le 8$; odštejemo $40$: $-16t \le -32$; delimo z $-16$ in obrnemo znak: $t \ge 2$. Po $2$ urah mu ostane točno $8\,\text{km}$.« -/
theorem kviz5 (t : ℝ) : (40 - 16 * t ≤ 8 ↔ t ≥ 2) ∧ (40:ℝ) - 16 * 2 = 8 ∧ (40:ℝ) - 16 * 1 = 24 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc 40 - 16 * t ≤ 8 ↔ -16 * t ≤ -32 := by constructor <;> intro h <;> linarith
    _ ↔ t ≥ 2 := by constructor <;> intro h <;> linarith

/-- Preveri se 5, napačni odgovor t ≥ 3: dobiš ga iz napačnega 40 + 8 ≤ 16t (16t ≥ 48); pravilno je
40 − 8 ≤ 16t (16t ≥ 32).
trditev: MAT-OS-9/linearne-neenacbe#kviz5-napaka
besedilo: »Število $8$ je prešlo na levo stran brez spremembe predznaka: $40+8 \le 16t$, torej $16t \ge 48$. Pravilno je $40-8 \le 16t$, torej $16t \ge 32$.« -/
theorem kviz5_napaka (t : ℝ) : (40 + 8 ≤ 16 * t ↔ t ≥ 3) ∧ (40 - 8 ≤ 16 * t ↔ 16 * t ≥ 32) ∧
    (40 - 16 * t ≤ 8 ↔ 40 - 8 ≤ 16 * t) := by
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

end Evklid.Lekcije.MAT_OS_9.LinearneNeenacbe
