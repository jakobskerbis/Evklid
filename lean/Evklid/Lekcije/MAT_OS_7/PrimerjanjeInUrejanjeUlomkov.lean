/-
vir: content/lessons/MAT-OS-7/primerjanje-in-urejanje-ulomkov.md
sha256: e4828fcc309300d35fcee9e60dacd818fb27572c62dc80f7b46bead57a74ff76
Model: ulomki so racionalna števila (`ℚ`); števci in imenovalci v splošnih pravilih so racionalna števila,
imenovalci pozitivni (b > 0, d > 0), pri pravilu enakih števcev tudi števec a > 0 (pri a = 0 sta ulomka enaka).
Najmanjši skupni večkratnik v(m, n) je `Nat.lcm` na naravnih številih; neznanki x v Preveri se 3 in 4 sta
naravni števili (`ℕ`). Urejenost in »leži bolj desno na premici« sta Leanova urejenost `<` na ℚ.
Ni v Leanu: risbe (trakova, številska premica), simulacija in kosi pice kot slika (dokazani so računi v njih, npr.
5/6 = 15/18, 7/9 = 14/18, razlika 1/18); postopek v štirih korakih in »odgovor zapišemo s prvotnima ulomkoma«
(navodilo; dokazane so primerjave prvotnih ulomkov); »najugodnejši je najmanjši skupni večkratnik, ker so števila
najmanjša« je dokazano kot v(b, d) ≤ n za vsak pozitiven skupni večkratnik n; zgodbe (tehtnica na Luni, Marsu,
Veneri …, knjigi, pice, testi) kot besedilo in »približno« pri teži (podatki); utemeljitve s kosi (»več delov,
manjši del«) kot razlaga (dokazana so pravila in 1/8 < 1/5); vprašanja, ponujeni odgovori in tabela simbolov.
Del celote: b-ti del je 1/b, a takih delov je a · (1/b); k-ta črtica premice od 0 do 1 z 12 deli je k/12.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.PrimerjanjeInUrejanjeUlomkov

/-! ## Splošna pravila -/

/-- Razlaga 1, Primer 1 (formula), Povzetek: pri enakem imenovalcu b > 0 je a/b < c/b natanko tedaj, ko je
a < c, in a/b = c/b natanko tedaj, ko je a = c.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#enaka-imenovalca
besedilo: »Enaka imenovalca: večji je ulomek z večjim števcem, $\dfrac{2}{7} < \dfrac{5}{7}$.« -/
theorem enaka_imenovalca (a b c : ℚ) (hb : 0 < b) : (a / b < c / b ↔ a < c) ∧ (a / b = c / b ↔ a = c) :=
  ⟨div_lt_div_iff_of_pos_right hb, div_left_inj₀ hb.ne'⟩

/-- Predpostavka `enaka_imenovalca` se da izpolniti (b = 7). -/
example := enaka_imenovalca 2 7 5 (by norm_num)

/-- Razlaga 2, Primer 1 (formula), Povzetek, Pogoste napake 1: pri enakem števcu a > 0 in imenovalcih b, d > 0
je a/b < a/d natanko tedaj, ko je b > d (večji imenovalec, manjši ulomek).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#enaka-stevca
besedilo: »Enaka števca: večji je ulomek z manjšim imenovalcem, $\dfrac{3}{8} < \dfrac{3}{5}$.« -/
theorem enaka_stevca (a b d : ℚ) (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) : a / b < a / d ↔ d < b :=
  div_lt_div_iff_of_pos_left ha hb hd

/-- Predpostavke `enaka_stevca` se dajo izpolniti (a = 3, b = 8, d = 5). -/
example := enaka_stevca 3 8 5 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3 in 5, Bolj natančno, Pogoste napake 3: razširjanje ne spremeni vrednosti: a/b = (a · k)/(b · k) za
k ≠ 0; razširjen samo imenovalec pa vrednost spremeni (2/3 ≠ 2/12).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#razsirjanje
besedilo: »Razširjanje ne spremeni vrednosti ulomka.« -/
theorem razsirjanje (a b k : ℚ) (hk : k ≠ 0) : a / b = (a * k) / (b * k) ∧ (2:ℚ) / 3 = 8 / 12 ∧
    (2:ℚ) / 3 ≠ 2 / 12 :=
  ⟨(mul_div_mul_right a b hk).symm, by norm_num, by norm_num⟩

/-- Predpostavka `razsirjanje` se da izpolniti (k = 4). -/
example := razsirjanje 2 3 4 (by norm_num)

/-- Bolj natančno: skupni imenovalec b · d: a/b = (a · d)/(b · d), c/d = (c · b)/(b · d), zato je (b, d > 0)
a/b < c/d natanko tedaj, ko je a · d < c · b (navzkrižno množenje).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#navzkrizno
besedilo: »\frac{a}{b} < \frac{c}{d} \quad \text{natanko takrat, ko je} \quad a \cdot d < c \cdot b.« -/
theorem navzkrizno (a b c d : ℚ) (hb : 0 < b) (hd : 0 < d) :
    a / b = (a * d) / (b * d) ∧ c / d = (c * b) / (b * d) ∧ (a / b < c / d ↔ a * d < c * b) := by
  refine ⟨by field_simp, by field_simp, div_lt_div_iff₀ hb hd⟩

/-- Predpostavki `navzkrizno` se dajo izpolniti (b = 6, d = 9). -/
example := navzkrizno 5 6 7 9 (by norm_num) (by norm_num)

/-- Razlaga 4 (preglednica), Povzetek: za b > 0 je a/b < 1 ⇔ a < b, a/b = 1 ⇔ a = b, a/b > 1 ⇔ a > b.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primerjava-z-ena
besedilo: »Ulomek je manjši od $1$, če je števec manjši od imenovalca, in večji od $1$, če je števec večji.« -/
theorem primerjava_z_ena (a b : ℚ) (hb : 0 < b) :
    (a / b < 1 ↔ a < b) ∧ (a / b = 1 ↔ a = b) ∧ (1 < a / b ↔ b < a) :=
  ⟨div_lt_one hb, div_eq_one_iff_eq hb.ne', one_lt_div hb⟩

/-- Predpostavka `primerjava_z_ena` se da izpolniti (b = 9). -/
example := primerjava_z_ena 7 9 (by norm_num)

/-- Razlaga 4 (preglednica), Povzetek: za b > 0 je a/b < 1/2 ⇔ 2a < b in a/b > 1/2 ⇔ 2a > b.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primerjava-s-polovico
besedilo: »Hitra primerjava s polovico: $\dfrac{a}{b} > \dfrac{1}{2}$, če je $2a > b$.« -/
theorem primerjava_s_polovico (a b : ℚ) (hb : 0 < b) : (a / b < 1 / 2 ↔ 2 * a < b) ∧ (1 / 2 < a / b ↔ b < 2 * a) := by
  constructor
  · rw [div_lt_div_iff₀ hb (by norm_num)]; constructor <;> intro h <;> linarith
  · rw [div_lt_div_iff₀ (by norm_num) hb]; constructor <;> intro h <;> linarith

/-- Predpostavka `primerjava_s_polovico` se da izpolniti (b = 8). -/
example := primerjava_s_polovico 3 8 (by norm_num)

/-- Razlaga 4: če je en ulomek manjši od 1/2, drugi pa večji, je prvi manjši od drugega.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#prek-polovice
besedilo: »Če je en ulomek manjši od $\dfrac{1}{2}$, drugi pa večji, je primerjava že končana:« -/
theorem prek_polovice (x y : ℚ) (hx : x < 1 / 2) (hy : 1 / 2 < y) : x < y := hx.trans hy

/-- Predpostavki `prek_polovice` se dajo izpolniti (x = 3/8, y = 5/9). -/
example := prek_polovice (3 / 8) (5 / 9) (by norm_num) (by norm_num)

/-- Razlaga 3: najmanjši skupni večkratnik je najmanjši skupni imenovalec: vsak pozitiven skupni večkratnik n
imenovalcev b in d je vsaj v(b, d).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#nsv-najmanjsi
besedilo: »Za skupni imenovalec je najugodnejši **najmanjši skupni večkratnik** imenovalcev, ker so tako števila najmanjša.« -/
theorem nsv_najmanjsi (b d n : ℕ) (hn : 0 < n) (hb : b ∣ n) (hd : d ∣ n) : Nat.lcm b d ≤ n :=
  Nat.le_of_dvd hn (Nat.lcm_dvd hb hd)

/-- Predpostavke `nsv_najmanjsi` se dajo izpolniti (b = 6, d = 9, n = 18). -/
example := nsv_najmanjsi 6 9 18 (by decide) (by decide) (by decide)

/-- Bolj natančno: med dvema različnima ulomkoma x < y vedno leži še kak ulomek (npr. (x + y)/2), in teh je
neskončno mnogo (»brez konca«).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#gostost
besedilo: »Zanimivo je še to: med dvema različnima ulomkoma vedno leži še kak ulomek.« -/
theorem gostost (x y : ℚ) (h : x < y) : (x < (x + y) / 2 ∧ (x + y) / 2 < y) ∧ (Set.Ioo x y).Infinite :=
  ⟨⟨by linarith, by linarith⟩, Set.Ioo_infinite h⟩

/-- Predpostavka `gostost` se da izpolniti (x = 1/3, y = 1/2). -/
example := gostost (1 / 3) (1 / 2) (by norm_num)

/-! ## Razlaga: primeri -/

/-- Razlaga, uvod: če celoto (1) razdelimo na b > 0 enakih delov, je vsak del 1/b (b takih delov da celoto) in a
delov je a/b.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#pomen-ulomka
besedilo: »ulomek $\dfrac{a}{b}$ pomeni, da celoto razdelimo na $b$ enakih delov (imenovalec) in vzamemo $a$ delov (števec).« -/
theorem pomen_ulomka (a b : ℕ) (hb : 0 < b) :
    (∀ x : ℚ, (b : ℚ) * x = 1 ↔ x = 1 / b) ∧ (a : ℚ) / b = a * (1 / b) := by
  have h : (b : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
  exact ⟨fun x => by rw [eq_div_iff h, mul_comm], by ring⟩

/-- Predpostavka `pomen_ulomka` se da izpolniti (3/8). -/
example := pomen_ulomka 3 8 (by norm_num)

/-- Razlaga 1: 2/7 < 5/7 (2 < 5); preizkus 6/11 > 4/11. Razlaga 2: 3/5 > 3/8; premisli: 2/9 < 2/5.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#razlaga-1-2
besedilo: »\frac{2}{7} < \frac{5}{7}, \text{ ker je } 2 < 5.« -/
theorem razlaga_1_2 : (2:ℚ) / 7 < 5 / 7 ∧ (4:ℚ) / 11 < 6 / 11 ∧ (3:ℚ) / 8 < 3 / 5 ∧ (2:ℚ) / 9 < 2 / 5 := by
  norm_num

/-- Razlaga 1, preizkus: pri enakem imenovalcu 11 odločata števca: 6 > 4, zato je 6/11 več kot 4/11.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preizkus-enajstine
besedilo: »(Več je $\dfrac{6}{11}$, ker je $6 > 4$.)« -/
theorem preizkus_enajstine : ((4 : ℚ) / 11 < 6 / 11 ↔ (4 : ℚ) < 6) ∧ (4 : ℚ) < 6 ∧ (4 : ℚ) / 11 < 6 / 11 :=
  ⟨(enaka_imenovalca 4 11 6 (by norm_num)).1, by norm_num, by norm_num⟩

/-- Razlaga 2: 3/5 so 3 petine, 3/8 so 3 osmine; petina je večja od osmine, zato je 3/5 > 3/8.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#petina-osmina
besedilo: »$$\frac{3}{5} > \frac{3}{8}, \text{ ker je petina večja od osmine.}$$« -/
theorem petina_osmina : (3 : ℚ) / 5 = 3 * (1 / 5) ∧ (3 : ℚ) / 8 = 3 * (1 / 8) ∧ (1 : ℚ) / 5 > 1 / 8 ∧
    (3 : ℚ) / 5 > 3 / 8 := by norm_num

/-- Razlaga 3: v(4, 6) = 12, 3/4 = 9/12, 5/6 = 10/12, 9 < 10, zato 3/4 < 5/6.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#razlaga-3
besedilo: »Ker je $9 < 10$, je $\dfrac{3}{4} < \dfrac{5}{6}$.« -/
theorem razlaga_3 : Nat.lcm 4 6 = 12 ∧ (3:ℚ) / 4 = 9 / 12 ∧ (5:ℚ) / 6 = 10 / 12 ∧ (9:ℚ) / 12 < 10 / 12 ∧
    (3:ℚ) / 4 < 5 / 6 := by norm_num

/-- Razlaga 3, preizkus (uvod): v(6, 8) = 24, 1/6 = 4/24 < 9/24 = 3/8 (na Luni lažji); v(20, 25) = 100,
17/20 = 85/100 > 84/100 = 21/25 (matematika boljša).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#uvod-luna-testi
besedilo: »torej $\dfrac{1}{6} < \dfrac{3}{8}$: na Luni si lažji.« -/
theorem uvod : Nat.lcm 6 8 = 24 ∧ (1:ℚ) / 6 = 4 / 24 ∧ (3:ℚ) / 8 = 9 / 24 ∧ (1:ℚ) / 6 < 3 / 8 ∧
    Nat.lcm 20 25 = 100 ∧ (17:ℚ) / 20 = 85 / 100 ∧ (21:ℚ) / 25 = 84 / 100 ∧ (21:ℚ) / 25 < 17 / 20 := by
  norm_num

/-- Razlaga 4, preglednica: a/b < 1 natanko tedaj, ko je a < b (b > 0); 7/9 < 1.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#manjsi-od-1
besedilo: »| manjši od $1$ | števec je manjši od imenovalca | $\dfrac{7}{9} < 1$ |« -/
theorem manjsi_od_1 : (∀ a b : ℚ, 0 < b → (a / b < 1 ↔ a < b)) ∧ (7 : ℚ) < 9 ∧ (7 : ℚ) / 9 < 1 :=
  ⟨fun a b hb => (primerjava_z_ena a b hb).1, by norm_num, by norm_num⟩

example := manjsi_od_1.1 7 9 (by norm_num)

/-- Razlaga 4, preglednica: a/b = 1 natanko tedaj, ko je a = b (b > 0); 6/6 = 1.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#enak-1
besedilo: »| enak $1$ | števec je enak imenovalcu | $\dfrac{6}{6} = 1$ |« -/
theorem enak_1 : (∀ a b : ℚ, 0 < b → (a / b = 1 ↔ a = b)) ∧ (6 : ℚ) / 6 = 1 :=
  ⟨fun a b hb => (primerjava_z_ena a b hb).2.1, by norm_num⟩

example := enak_1.1 6 6 (by norm_num)

/-- Razlaga 4, preglednica: a/b > 1 natanko tedaj, ko je a > b (b > 0); 9/7 > 1.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#vecji-od-1
besedilo: »| večji od $1$ | števec je večji od imenovalca | $\dfrac{9}{7} > 1$ |« -/
theorem vecji_od_1 : (∀ a b : ℚ, 0 < b → (a / b > 1 ↔ a > b)) ∧ (9 : ℚ) > 7 ∧ (9 : ℚ) / 7 > 1 :=
  ⟨fun a b hb => (primerjava_z_ena a b hb).2.2, by norm_num, by norm_num⟩

example := vecji_od_1.1 9 7 (by norm_num)

/-- Razlaga 4, preglednica: a/b < 1/2 natanko tedaj, ko je 2a < b (b > 0); 2 · 3 = 6 < 8, zato 3/8 < 1/2.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#manjsi-od-polovice
besedilo: »| manjši od $\dfrac{1}{2}$ | dvakratnik števca je manjši od imenovalca | $\dfrac{3}{8} < \dfrac{1}{2}$, ker je $6 < 8$ |« -/
theorem manjsi_od_polovice : (∀ a b : ℚ, 0 < b → (a / b < 1 / 2 ↔ 2 * a < b)) ∧ (2 * 3 = 6 ∧ 6 < 8) ∧
    (3 : ℚ) / 8 < 1 / 2 :=
  ⟨fun a b hb => (primerjava_s_polovico a b hb).1, by norm_num, by norm_num⟩

example := manjsi_od_polovice.1 3 8 (by norm_num)

/-- Razlaga 4, preglednica: a/b > 1/2 natanko tedaj, ko je 2a > b (b > 0); 2 · 5 = 10 > 9, zato 5/9 > 1/2.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#vecji-od-polovice
besedilo: »| večji od $\dfrac{1}{2}$ | dvakratnik števca je večji od imenovalca | $\dfrac{5}{9} > \dfrac{1}{2}$, ker je $10 > 9$ |« -/
theorem vecji_od_polovice : (∀ a b : ℚ, 0 < b → (a / b > 1 / 2 ↔ 2 * a > b)) ∧ (2 * 5 = 10 ∧ 10 > 9) ∧
    (5 : ℚ) / 9 > 1 / 2 :=
  ⟨fun a b hb => (primerjava_s_polovico a b hb).2, by norm_num, by norm_num⟩

example := vecji_od_polovice.1 5 9 (by norm_num)

/-- Razlaga 4 (preglednica): 7/9 < 1, 6/6 = 1, 9/7 > 1, 3/8 < 1/2 (6 < 8), 5/9 > 1/2 (10 > 9), zato
3/8 < 5/9.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#razlaga-4
besedilo: »primerjava že končana: $\dfrac{3}{8} < \dfrac{5}{9}$.« -/
theorem razlaga_4 : (7:ℚ) / 9 < 1 ∧ (6:ℚ) / 6 = 1 ∧ (1:ℚ) < 9 / 7 ∧ (2 * 3 : ℚ) = 6 ∧ (3:ℚ) / 8 < 1 / 2 ∧
    (2 * 5 : ℚ) = 10 ∧ (1:ℚ) / 2 < 5 / 9 ∧ (3:ℚ) / 8 < 5 / 9 := by norm_num

/-- Razlaga 4, premisli: 2 · 5 = 10 < 12, zato 5/12 < 1/2; 2 · 4 = 8 > 7, zato 4/7 > 1/2; torej 5/12 < 4/7;
s skupnim imenovalcem 84: 35/84 < 48/84.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#razlaga-4-premisli
besedilo: »Torej je $\dfrac{5}{12} < \dfrac{4}{7}$. Skupni imenovalec $84$ da isto: $\dfrac{35}{84} < \dfrac{48}{84}$.« -/
theorem razlaga_4_premisli : (2 * 5 : ℚ) < 12 ∧ (5:ℚ) / 12 < 1 / 2 ∧ (7 : ℚ) < 2 * 4 ∧ (1:ℚ) / 2 < 4 / 7 ∧
    (5:ℚ) / 12 < 4 / 7 ∧ Nat.lcm 12 7 = 84 ∧ (5:ℚ) / 12 = 35 / 84 ∧ (4:ℚ) / 7 = 48 / 84 ∧
    (35:ℚ) / 84 < 48 / 84 := by norm_num

/-- Razlaga 5: 4/6 = 12/18 = 6/9; preizkus 6/8 = 18/24 = 9/12.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#enakovredni
besedilo: »$\dfrac{4}{6} = \dfrac{6}{9}$, ker sta oba enaka $\dfrac{12}{18}$.« -/
theorem enakovredni : (4:ℚ) / 6 = 12 / 18 ∧ (6:ℚ) / 9 = 12 / 18 ∧ (4:ℚ) / 6 = 6 / 9 ∧ (6:ℚ) / 8 = 18 / 24 ∧
    (9:ℚ) / 12 = 18 / 24 ∧ (6:ℚ) / 8 = 9 / 12 := by norm_num

/-- Razlaga 5, preizkus: 6/8 = (6 · 3)/(8 · 3) = 18/24 in 9/12 = (9 · 2)/(12 · 2) = 18/24, zato 6/8 = 9/12.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preizkus-enakovredna
besedilo: »(Da, oba sta enaka $\dfrac{18}{24}$.)« -/
theorem preizkus_enakovredna : ((6 : ℚ) / 8 = (6 * 3) / (8 * 3) ∧ ((6 : ℚ) * 3) / (8 * 3) = 18 / 24) ∧
    ((9 : ℚ) / 12 = (9 * 2) / (12 * 2) ∧ ((9 : ℚ) * 2) / (12 * 2) = 18 / 24) ∧ (6 : ℚ) / 8 = 9 / 12 := by norm_num

/-- Razlaga 6: ko imajo vsi ulomki skupni imenovalec n > 0, so naraščajoče (<) oziroma padajoče (>) urejeni natanko
tedaj, ko so tako urejeni njihovi števci (l je seznam števcev).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#urejanje-ulomkov
besedilo: »Več ulomkov uredimo po velikosti tako, da jih razširimo na **skupni imenovalec vseh** ulomkov, uredimo števce in ulomke zapišemo z znaki $<$ (naraščajoče, od najmanjšega) ali $>$ (padajoče, od največjega).« -/
theorem urejanje_ulomkov (l : List ℚ) (n : ℚ) (hn : 0 < n) :
    ((l.map (· / n)).Pairwise (· < ·) ↔ l.Pairwise (· < ·)) ∧
      ((l.map (· / n)).Pairwise (· > ·) ↔ l.Pairwise (· > ·)) := by
  simp only [List.pairwise_map, gt_iff_lt, div_lt_div_iff_of_pos_right hn, and_self]

/-- Predpostavka `urejanje_ulomkov` se da izpolniti (števci 14, 15, 16, 18 pri imenovalcu 24). -/
example := urejanje_ulomkov [14, 15, 16, 18] 24 (by norm_num)

/-- Razlaga 6, preizkus: 1/4 < 1/3 < 1/2.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#urejanje-polovic
besedilo: »$\dfrac{1}{4} < \dfrac{1}{3} < \dfrac{1}{2}$: števci so enaki, večji imenovalec da manjši ulomek.« -/
theorem urejanje_polovic : (1:ℚ) / 4 < 1 / 3 ∧ (1:ℚ) / 3 < 1 / 2 := by norm_num

/-- Razlaga 7 (simulacija), Na sliki: 5/6 = 15/18, 7/9 = 14/18; 5/6 je za en košček 1/18 večji (bolj desno).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#simulacija
besedilo: »točka za $\dfrac{5}{6}$ pa leži na premici en košček desno od točke za $\dfrac{7}{9}$.« -/
theorem simulacija : (5:ℚ) / 6 = 15 / 18 ∧ (7:ℚ) / 9 = 14 / 18 ∧ (5:ℚ) / 6 - 7 / 9 = 1 / 18 ∧
    (7:ℚ) / 9 < 5 / 6 := by norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec za enaka imenovalca b > 0: iz a < c sledi a/b < c/b.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer1-obrazec-imenovalca
besedilo: »Enaka imenovalca: $\dfrac{a}{b} < \dfrac{c}{b}$, če je $a < c$.« -/
theorem primer1_obrazec_imenovalca (a b c : ℚ) (hb : 0 < b) (h : a < c) : a / b < c / b :=
  (enaka_imenovalca a b c hb).1.mpr h

/-- Predpostavki `primer1_obrazec_imenovalca` se dasta izpolniti (5/9 in 7/9). -/
example := primer1_obrazec_imenovalca 5 9 7 (by norm_num) (by norm_num)

/-- Primer 1, obrazec za enaka števca a > 0 (imenovalca b, d > 0): iz b > d sledi 1/b < 1/d in a/b < a/d.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer1-obrazec-stevca
besedilo: »Enaka števca: $\dfrac{a}{b} < \dfrac{a}{d}$, če je $b > d$ (večji imenovalec pomeni manjše dele).« -/
theorem primer1_obrazec_stevca (a b d : ℚ) (ha : 0 < a) (hd : 0 < d) (h : b > d) : 1 / b < 1 / d ∧ a / b < a / d :=
  ⟨(enaka_stevca 1 b d one_pos (hd.trans h) hd).mpr h, (enaka_stevca a b d ha (hd.trans h) hd).mpr h⟩

/-- Predpostavke `primer1_obrazec_stevca` se dajo izpolniti (3/8 in 3/5). -/
example := primer1_obrazec_stevca 3 8 5 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: 5/9 je 5 devetin, 7/9 je 7 devetin, 5 < 7.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer1-korak1
besedilo: »a) Imenovalca sta enaka, oba ulomka štejeta devetine. Primerjamo števca: $5 < 7$.« -/
theorem primer1_korak1 : (5 : ℚ) / 9 = 5 * (1 / 9) ∧ (7 : ℚ) / 9 = 7 * (1 / 9) ∧ (5 : ℚ) < 7 := by norm_num

/-- Primer 1, korak 2: po pravilu za enaka imenovalca je 5/9 < 7/9.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer1-korak2
besedilo: »Zato velja $\dfrac{5}{9} < \dfrac{7}{9}$.« -/
theorem primer1_korak2 : (5 : ℚ) / 9 < 7 / 9 := primer1_obrazec_imenovalca 5 9 7 (by norm_num) (by norm_num)

/-- Primer 1, korak 3: 3/8 so 3 osmine, 3/5 so 3 petine; 8 > 5 in zato je osmina manjša od petine.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer1-korak3
besedilo: »b) Števca sta enaka, v obeh primerih vzamemo $3$ dele. Osmina je manjša od petine, ker je celota razdeljena na več delov ($8 > 5$).« -/
theorem primer1_korak3 : (3 : ℚ) / 8 = 3 * (1 / 8) ∧ (3 : ℚ) / 5 = 3 * (1 / 5) ∧ (8 : ℚ) > 5 ∧ (1 : ℚ) / 8 < 1 / 5 := by
  norm_num

/-- Primer 1, korak 4: po pravilu za enaka števca je 3/8 < 3/5.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer1-korak4
besedilo: »Zato velja $\dfrac{3}{8} < \dfrac{3}{5}$.« -/
theorem primer1_korak4 : (3 : ℚ) / 8 < 3 / 5 :=
  (primer1_obrazec_stevca 3 8 5 (by norm_num) (by norm_num) (by norm_num)).2

/-- Primer 1: a) 5 < 7, zato 5/9 < 7/9; b) 8 > 5, zato 3/8 < 3/5.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer1
besedilo: »Odgovor: a) $\dfrac{5}{9} < \dfrac{7}{9}$, b) $\dfrac{3}{8} < \dfrac{3}{5}$.« -/
theorem primer1 : ((5:ℚ) < 7 ∧ (5:ℚ) / 9 < 7 / 9) ∧ ((5:ℚ) < 8 ∧ (3:ℚ) / 8 < 3 / 5) := by norm_num

/-- Primer 2, korak 1: večkratniki 6 so 6, 12, 18, 24, večkratniki 9 so 9, 18, 27; v(6, 9) = 18 in noben manjši
pozitiven skupni večkratnik ne obstaja.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer2-nsv
besedilo: »Prvi skupni je $18$, torej $v(6, 9) = 18$.« -/
theorem primer2_nsv : Nat.lcm 6 9 = 18 ∧ (∀ n : ℕ, 0 < n → 6 ∣ n → 9 ∣ n → 18 ≤ n) := by
  refine ⟨by norm_num, fun n hn h6 h9 => ?_⟩
  have := nsv_najmanjsi 6 9 n hn h6 h9
  rwa [show Nat.lcm 6 9 = 18 by norm_num] at this

/-- Predpostavke v sklepu `primer2_nsv` se dajo izpolniti (n = 18). -/
example := primer2_nsv.2 18 (by norm_num) (by decide) (by decide)

/-- Primer 2, korak 2: 5/6 razširimo s 3 na osemnajstine.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer2-korak2
besedilo: »Razširimo prvi ulomek s $3$: $\dfrac{5}{6} = \dfrac{5 \cdot 3}{6 \cdot 3} = \dfrac{15}{18}$.« -/
theorem primer2_korak2 : (5 : ℚ) / 6 = (5 * 3) / (6 * 3) ∧ ((5 : ℚ) * 3) / (6 * 3) = 15 / 18 := by norm_num

/-- Primer 2, korak 3: 7/9 razširimo z 2 na osemnajstine.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer2-korak3
besedilo: »Razširimo drugi ulomek z $2$: $\dfrac{7}{9} = \dfrac{7 \cdot 2}{9 \cdot 2} = \dfrac{14}{18}$.« -/
theorem primer2_korak3 : (7 : ℚ) / 9 = (7 * 2) / (9 * 2) ∧ ((7 : ℚ) * 2) / (9 * 2) = 14 / 18 := by norm_num

/-- Primer 2, korak 4: pri imenovalcu 18 odločata števca: 15 > 14, zato 15/18 > 14/18.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer2-korak4
besedilo: »Primerjamo števca: $15 > 14$, zato je $\dfrac{15}{18} > \dfrac{14}{18}$.« -/
theorem primer2_korak4 : ((15 : ℚ) / 18 > 14 / 18 ↔ (15 : ℚ) > 14) ∧ (15 : ℚ) > 14 ∧ (15 : ℚ) / 18 > 14 / 18 :=
  ⟨(enaka_imenovalca 14 18 15 (by norm_num)).1, by norm_num, by norm_num⟩

/-- Primer 2, korak 5: ker je 5/6 = 15/18 in 7/9 = 14/18, je 5/6 > 7/9.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer2-korak5
besedilo: »Vrnemo se k prvotnima ulomkoma: $\dfrac{5}{6} > \dfrac{7}{9}$.« -/
theorem primer2_korak5 : (5 : ℚ) / 6 > 7 / 9 := by
  rw [primer2_korak2.1, primer2_korak2.2, primer2_korak3.1, primer2_korak3.2]; exact primer2_korak4.2.2

/-- Primer 2, koraki 2–6: 5/6 = (5 · 3)/(6 · 3) = 15/18, 7/9 = (7 · 2)/(9 · 2) = 14/18, 15/18 > 14/18, zato
5/6 > 7/9; Tina je prebrala več, za 1/18 knjige.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer2
besedilo: »Odgovor: Tina je prebrala več, in sicer za eno osemnajstino knjige.« -/
theorem primer2 : (5:ℚ) / 6 = (5 * 3) / (6 * 3) ∧ ((5:ℚ) * 3) / (6 * 3) = 15 / 18 ∧
    (7:ℚ) / 9 = (7 * 2) / (9 * 2) ∧ ((7:ℚ) * 2) / (9 * 2) = 14 / 18 ∧ (14:ℚ) / 18 < 15 / 18 ∧
    (7:ℚ) / 9 < 5 / 6 ∧ (5:ℚ) / 6 - 7 / 9 = 1 / 18 := by norm_num

/-- Primer 3, korak 1: 12 ni deljivo z 8, 24 je deljivo s 3, 4, 8 in 12; v(3, 4, 8, 12) = 24, in vsak pozitiven
skupni večkratnik je vsaj 24.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-nsv
besedilo: »Torej je $v(3, 4, 8, 12) = 24$.« -/
theorem primer3_nsv : ¬ 8 ∣ 12 ∧ 3 ∣ 24 ∧ 4 ∣ 24 ∧ 8 ∣ 24 ∧ 12 ∣ 24 ∧
    Nat.lcm (Nat.lcm (Nat.lcm 3 4) 8) 12 = 24 ∧
    (∀ n : ℕ, 0 < n → 3 ∣ n → 4 ∣ n → 8 ∣ n → 12 ∣ n → 24 ≤ n) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by norm_num, fun n hn _ _ h8 h12 => ?_⟩
  have := nsv_najmanjsi 8 12 n hn h8 h12
  rwa [show Nat.lcm 8 12 = 24 by norm_num] at this

/-- Predpostavke v sklepu `primer3_nsv` se dajo izpolniti (n = 24). -/
example := primer3_nsv.2.2.2.2.2.2 24 (by norm_num) (by decide) (by decide) (by decide) (by decide)

/-- Primer 3, korak 2 (Jan): 2/3 razširimo z 8.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-jan
besedilo: »$\dfrac{2}{3} = \dfrac{2 \cdot 8}{3 \cdot 8} = \dfrac{16}{24}$« -/
theorem primer3_jan : (2 : ℚ) / 3 = (2 * 8) / (3 * 8) ∧ ((2 : ℚ) * 8) / (3 * 8) = 16 / 24 := by norm_num

/-- Primer 3, korak 2 (Lara): 3/4 razširimo s 6.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-lara
besedilo: »$\dfrac{3}{4} = \dfrac{3 \cdot 6}{4 \cdot 6} = \dfrac{18}{24}$« -/
theorem primer3_lara : (3 : ℚ) / 4 = (3 * 6) / (4 * 6) ∧ ((3 : ℚ) * 6) / (4 * 6) = 18 / 24 := by norm_num

/-- Primer 3, korak 2 (Miha): 5/8 razširimo s 3.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-miha
besedilo: »$\dfrac{5}{8} = \dfrac{5 \cdot 3}{8 \cdot 3} = \dfrac{15}{24}$« -/
theorem primer3_miha : (5 : ℚ) / 8 = (5 * 3) / (8 * 3) ∧ ((5 : ℚ) * 3) / (8 * 3) = 15 / 24 := by norm_num

/-- Primer 3, korak 2 (Ula): 7/12 razširimo z 2.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-ula
besedilo: »$\dfrac{7}{12} = \dfrac{7 \cdot 2}{12 \cdot 2} = \dfrac{14}{24}$« -/
theorem primer3_ula : (7 : ℚ) / 12 = (7 * 2) / (12 * 2) ∧ ((7 : ℚ) * 2) / (12 * 2) = 14 / 24 := by norm_num

/-- Primer 3, korak 3: števci 14, 15, 16, 18 so urejeni naraščajoče, zato so tako urejeni tudi ulomki z
imenovalcem 24.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-korak3
besedilo: »Uredimo števce: $14 < 15 < 16 < 18$.« -/
theorem primer3_korak3 : ((14 : ℚ) < 15 ∧ (15 : ℚ) < 16 ∧ (16 : ℚ) < 18) ∧
    ([14, 15, 16, 18].map (· / (24 : ℚ))).Pairwise (· < ·) :=
  ⟨by norm_num, (urejanje_ulomkov [14, 15, 16, 18] 24 (by norm_num)).1.mpr (by norm_num)⟩

/-- Primer 3, koraki 2–4: 2/3 = (2 · 8)/(3 · 8) = 16/24, 3/4 = (3 · 6)/(4 · 6) = 18/24,
5/8 = (5 · 3)/(8 · 3) = 15/24, 7/12 = (7 · 2)/(12 · 2) = 14/24; 14 < 15 < 16 < 18, zato
7/12 < 5/8 < 2/3 < 3/4 (največ Lara, najmanj Ula).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3
besedilo: »Zapišemo s prvotnimi ulomki: $\dfrac{7}{12} < \dfrac{5}{8} < \dfrac{2}{3} < \dfrac{3}{4}$.« -/
theorem primer3 : (2:ℚ) / 3 = (2 * 8) / (3 * 8) ∧ ((2:ℚ) * 8) / (3 * 8) = 16 / 24 ∧
    (3:ℚ) / 4 = (3 * 6) / (4 * 6) ∧ ((3:ℚ) * 6) / (4 * 6) = 18 / 24 ∧
    (5:ℚ) / 8 = (5 * 3) / (8 * 3) ∧ ((5:ℚ) * 3) / (8 * 3) = 15 / 24 ∧
    (7:ℚ) / 12 = (7 * 2) / (12 * 2) ∧ ((7:ℚ) * 2) / (12 * 2) = 14 / 24 ∧
    ((14:ℕ) < 15 ∧ (15:ℕ) < 16 ∧ (16:ℕ) < 18) ∧
    ((7:ℚ) / 12 < 5 / 8 ∧ (5:ℚ) / 8 < 2 / 3 ∧ (2:ℚ) / 3 < 3 / 4) := by norm_num

/-- Primer 3, korak 5: vsi štirje ulomki so med 1/2 = 12/24 in 1.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-smiselnost
besedilo: »vsi ulomki so večji od $\dfrac{1}{2} = \dfrac{12}{24}$ in manjši od $1$« -/
theorem primer3_smiselnost : (1:ℚ) / 2 = 12 / 24 ∧
    ∀ x ∈ ({2 / 3, 3 / 4, 5 / 8, 7 / 12} : Set ℚ), 1 / 2 < x ∧ x < 1 := by
  refine ⟨by norm_num, ?_⟩
  intro x hx
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  rcases hx with rfl | rfl | rfl | rfl <;> norm_num

/-- Predpostavka v sklepu `primer3_smiselnost` se da izpolniti (x = 2/3). -/
example := primer3_smiselnost.2 (2 / 3) (by simp)

/-- Primer 3, odgovor: 7/12 < 5/8 < 2/3 < 3/4; med štirimi deleži je največji 3/4 (Lara), najmanjši 7/12 (Ula).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer3-odgovor
besedilo: »Odgovor: po velikosti je $\dfrac{7}{12} < \dfrac{5}{8} < \dfrac{2}{3} < \dfrac{3}{4}$; največ je pojedla Lara ($\dfrac{3}{4}$ pice), najmanj Ula.« -/
theorem primer3_odgovor : ((7 : ℚ) / 12 < 5 / 8 ∧ (5 : ℚ) / 8 < 2 / 3 ∧ (2 : ℚ) / 3 < 3 / 4) ∧
    IsGreatest ({2 / 3, 3 / 4, 5 / 8, 7 / 12} : Set ℚ) (3 / 4) ∧
    IsLeast ({2 / 3, 3 / 4, 5 / 8, 7 / 12} : Set ℚ) (7 / 12) := by
  refine ⟨by norm_num, ⟨by simp, ?_⟩, ⟨by simp, ?_⟩⟩ <;>
  · rintro x (rfl | rfl | rfl | rfl) <;> norm_num

/-- Primer 4, korak 2: 10 in 9 nimata skupnega delitelja razen 1, zato je v(10, 9) kar zmnožek 90 (za vsaki tuji
števili je v zmnožek).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer4-korak2
besedilo: »Števili $10$ in $9$ sta tuji, zato je $v(10, 9) = 10 \cdot 9 = 90$.« -/
theorem primer4_korak2 : (∀ m n : ℕ, Nat.Coprime m n → Nat.lcm m n = m * n) ∧ Nat.Coprime 10 9 ∧
    Nat.lcm 10 9 = 10 * 9 ∧ 10 * 9 = 90 := ⟨fun _ _ h => h.lcm_eq_mul, by decide, by decide, rfl⟩

example := primer4_korak2.1 10 9 (by decide)

/-- Primer 4, korak 3: 9/10 razširimo z 9, 8/9 z 10 na imenovalec 90.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer4-korak3
besedilo: »Razširimo: $\dfrac{9}{10} = \dfrac{81}{90}$ in $\dfrac{8}{9} = \dfrac{80}{90}$.« -/
theorem primer4_korak3 : ((9 : ℚ) / 10 = (9 * 9) / (10 * 9) ∧ (9 : ℚ) / 10 = 81 / 90) ∧
    ((8 : ℚ) / 9 = (8 * 10) / (9 * 10) ∧ (8 : ℚ) / 9 = 80 / 90) := by norm_num

/-- Primer 4: oba ulomka sta med 1/2 in 1; 10 in 9 sta tuji, v(10, 9) = 10 · 9 = 90; 9/10 = 81/90, 8/9 = 80/90,
81 > 80, zato 9/10 > 8/9 (na Veneri več); do 1 manjka 1/10 oz. 1/9, 1/10 < 1/9.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#primer4
besedilo: »$81 > 80$, zato je $\dfrac{9}{10} > \dfrac{8}{9}$: na Veneri pokaže malo več.« -/
theorem primer4 : ((1:ℚ) / 2 < 9 / 10 ∧ (9:ℚ) / 10 < 1 ∧ (1:ℚ) / 2 < 8 / 9 ∧ (8:ℚ) / 9 < 1) ∧
    Nat.Coprime 10 9 ∧ Nat.lcm 10 9 = 10 * 9 ∧ 10 * 9 = 90 ∧ (9:ℚ) / 10 = 81 / 90 ∧ (8:ℚ) / 9 = 80 / 90 ∧
    (8:ℚ) / 9 < 9 / 10 ∧ 1 - (9:ℚ) / 10 = 1 / 10 ∧ 1 - (8:ℚ) / 9 = 1 / 9 ∧ (1:ℚ) / 10 < 1 / 9 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1, Preveri se 1: 1/8 < 1/5, čeprav je 8 > 5.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#osmina-petina
besedilo: »*Pravilno:* pri enakih števcih je večji ulomek z manjšim imenovalcem, torej $\dfrac{1}{8} < \dfrac{1}{5}$.« -/
theorem osmina_petina : (5:ℕ) < 8 ∧ (1:ℚ) / 8 < 1 / 5 := by norm_num

/-- Pogoste napake 2: 3/4 = 21/28 > 16/28 = 4/7 (v(4, 7) = 28), čeprav je 3 < 4.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#napaka-stevci
besedilo: »razširi na skupni imenovalec $28$: $\dfrac{21}{28} > \dfrac{16}{28}$, torej $\dfrac{3}{4} > \dfrac{4}{7}$.« -/
theorem napaka_stevci : Nat.lcm 4 7 = 28 ∧ (3:ℚ) / 4 = 21 / 28 ∧ (4:ℚ) / 7 = 16 / 28 ∧ (4:ℚ) / 7 < 3 / 4 := by
  norm_num

/-- Pogoste napake 4: 3/4 manjka do 1 ena četrtina, 6/7 le ena sedmina, zato 3/4 < 6/7.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#napaka-razlike
besedilo: »Napačno: $\dfrac{3}{4}$ manjka do $1$ ena četrtina, $\dfrac{6}{7}$ pa le ena sedmina, zato je $\dfrac{3}{4} < \dfrac{6}{7}$.« -/
theorem napaka_razlike : 1 - (3:ℚ) / 4 = 1 / 4 ∧ 1 - (6:ℚ) / 7 = 1 / 7 ∧ (3:ℚ) / 4 < 6 / 7 := by norm_num

/-- Pogoste napake 5: obe primerjavi sta pravilni in enakovredni, ker je 15/18 = 5/6 in 14/18 = 7/9; vprašanje pa
sprašuje po prvi.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#napaka-razsirjena
besedilo: »$\dfrac{5}{6} > \dfrac{7}{9}$, ne le $\dfrac{15}{18} > \dfrac{14}{18}$« -/
theorem napaka_razsirjena : (5 : ℚ) / 6 > 7 / 9 ∧ (15 : ℚ) / 18 > 14 / 18 ∧ (15 : ℚ) / 18 = 5 / 6 ∧
    (14 : ℚ) / 18 = 7 / 9 := by norm_num

/-! ## Bolj natančno -/

/-- Bolj natančno: zmnožek b · d je skupni imenovalec: prvi ulomek razširimo z d, drugega z b (b, d ≠ 0).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#zmnozek-imenovalcev
besedilo: »Za skupni imenovalec bi lahko vzeli kar zmnožek imenovalcev $b \cdot d$: $\dfrac{a}{b} = \dfrac{a \cdot d}{b \cdot d}$ in $\dfrac{c}{d} = \dfrac{c \cdot b}{b \cdot d}$.« -/
theorem zmnozek_imenovalcev (a b c d : ℚ) (hb : b ≠ 0) (hd : d ≠ 0) :
    b * d ≠ 0 ∧ a / b = (a * d) / (b * d) ∧ c / d = (c * b) / (b * d) := by
  refine ⟨mul_ne_zero hb hd, (mul_div_mul_right a b hd).symm, ?_⟩
  rw [mul_comm b d]; exact (mul_div_mul_right c d hb).symm

/-- Predpostavki `zmnozek_imenovalcev` se dasta izpolniti (5/6 in 7/9). -/
example := zmnozek_imenovalcev 5 6 7 9 (by norm_num) (by norm_num)

/-- Bolj natančno: navzkrižno 5 · 9 = 45 > 42 = 7 · 6, zato 5/6 > 7/9 (in `<<RACUN`: 5 · 9 − 7 · 6 = 3).
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#navzkrizno-primer
besedilo: »Ker je $45 > 42$, je $\dfrac{5}{6} > \dfrac{7}{9}$.« -/
theorem navzkrizno_primer : (5:ℚ) * 9 = 45 ∧ (7:ℚ) * 6 = 42 ∧ (7:ℚ) / 9 < 5 / 6 ∧ (5:ℤ) * 9 - 7 * 6 = 3 := by
  norm_num

/-- Bolj natančno: 1/3 = 4/12, 1/2 = 6/12, vmes 5/12; 4/12 = 8/24, 5/12 = 10/24, vmes 9/24.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#vmesni
besedilo: »Če bi iskal ulomek med $\dfrac{4}{12}$ in $\dfrac{5}{12}$, bi razširil še enkrat, na $\dfrac{8}{24}$ in $\dfrac{10}{24}$, in vmes je $\dfrac{9}{24}$.« -/
theorem vmesni : (1:ℚ) / 3 = 4 / 12 ∧ (1:ℚ) / 2 = 6 / 12 ∧ (4:ℚ) / 12 < 5 / 12 ∧ (5:ℚ) / 12 < 6 / 12 ∧
    (4:ℚ) / 12 = 8 / 24 ∧ (5:ℚ) / 12 = 10 / 24 ∧ (8:ℚ) / 24 < 9 / 24 ∧ (9:ℚ) / 24 < 10 / 24 := by norm_num

/-- Bolj natančno: razširitev na enak števec: 1/7 = 2/14 > 2/15.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#enak-stevec
besedilo: »$\dfrac{2}{14} > \dfrac{2}{15}$, torej $\dfrac{1}{7} > \dfrac{2}{15}$.« -/
theorem enak_stevec : (1:ℚ) / 7 = 2 / 14 ∧ (2:ℚ) / 15 < 2 / 14 ∧ (2:ℚ) / 15 < 1 / 7 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 2: A = 7/12, B = 9/12 = 3/4; med njima je 2/3 = 8/12; 1/2 = 6/12 leži levo od A,
7/9 = 28/36 > 27/36 = 3/4 in 4/5 = 16/20 > 15/20 = 3/4 ležita desno od B.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri2
besedilo: »Ulomek $\dfrac{2}{3} = \dfrac{8}{12}$ leži na osmi črtici, med $A$ in $B$.« -/
theorem preveri2 : (9:ℚ) / 12 = 3 / 4 ∧ (2:ℚ) / 3 = 8 / 12 ∧ (2:ℚ) / 3 ∈ Set.Ioo (7 / 12) (9 / 12) ∧
    (1:ℚ) / 2 = 6 / 12 ∧ (1:ℚ) / 2 < 7 / 12 ∧ (7:ℚ) / 9 = 28 / 36 ∧ (3:ℚ) / 4 = 27 / 36 ∧ (3:ℚ) / 4 < 7 / 9 ∧
    (4:ℚ) / 5 = 16 / 20 ∧ (3:ℚ) / 4 = 15 / 20 ∧ (3:ℚ) / 4 < 4 / 5 := by
  refine ⟨by norm_num, by norm_num, ⟨by norm_num, by norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 2, napačni odgovor 1/2: 1/2 = 6/12 je šesta črtica (6 korakov po 1/12), levo od A = 7/12.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri2-polovica
besedilo: »$\dfrac{1}{2} = \dfrac{6}{12}$ leži pri šesti črtici, levo od $A$.« -/
theorem preveri2_polovica : (1 : ℚ) / 2 = 6 / 12 ∧ (1 : ℚ) / 2 = 6 * (1 / 12) ∧ (1 : ℚ) / 2 < 7 / 12 ∧
    (1 : ℚ) / 2 ∉ Set.Ioo (7 / 12 : ℚ) (9 / 12) :=
  ⟨by norm_num, by norm_num, by norm_num, fun h => absurd h.1 (by norm_num)⟩

/-- Preveri se 2, napačni odgovor 7/9: 7/9 = 28/36 > 27/36 = 3/4 = 9/12 = B, zato leži desno od B; enak števec 7
kot pri A = 7/12, a drugačna vrednost.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri2-sedem-devetin
besedilo: »$\dfrac{7}{9} = \dfrac{28}{36}$ je več kot $\dfrac{3}{4} = \dfrac{27}{36}$, zato leži desno od $B$.« -/
theorem preveri2_sedem_devetin : (7 : ℚ) / 9 = 28 / 36 ∧ (3 : ℚ) / 4 = 27 / 36 ∧ (28 : ℚ) / 36 > 27 / 36 ∧
    (7 : ℚ) / 9 > 9 / 12 ∧ (9 : ℚ) / 12 = 3 / 4 ∧ (7 : ℚ) / 9 ≠ 7 / 12 ∧ (7 : ℚ) / 9 ∉ Set.Ioo (7 / 12 : ℚ) (9 / 12) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun h => absurd h.2 (by norm_num)⟩

/-- Preveri se 2, napačni odgovor 4/5: do 1 manjka 4/5 petina, 3/4 pa četrtina (ni enako); 4/5 = 16/20 > 15/20 = 3/4
= B, zato leži desno od B.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri2-stiri-petine
besedilo: »$\dfrac{4}{5}$ in $\dfrac{3}{4}$ nista enako daleč od $1$: prvemu manjka le petina. $\dfrac{4}{5} = \dfrac{16}{20} > \dfrac{15}{20} = \dfrac{3}{4}$, zato leži desno od $B$.« -/
theorem preveri2_stiri_petine : (1 - (4 : ℚ) / 5 = 1 / 5 ∧ 1 - (3 : ℚ) / 4 = 1 / 4 ∧ (1 : ℚ) / 5 < 1 / 4) ∧
    (4 : ℚ) / 5 = 16 / 20 ∧ (16 : ℚ) / 20 > 15 / 20 ∧ (15 : ℚ) / 20 = 3 / 4 ∧ (4 : ℚ) / 5 > 9 / 12 ∧
    (4 : ℚ) / 5 ∉ Set.Ioo (7 / 12 : ℚ) (9 / 12) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun h => absurd h.2 (by norm_num)⟩

/-- Preveri se 3: za naravno število x velja 5/8 < x/24 < 3/4 natanko pri x = 16 ali x = 17 (5/8 = 15/24,
3/4 = 18/24); najmanjši je x = 16. Napačni: 15/24 = 5/8, 18/24 = 3/4, 4/24 < 5/8.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri3
besedilo: »zato je najmanjši $x = 16$ (ustreza tudi $17$).« -/
theorem preveri3 (x : ℕ) : ((5:ℚ) / 8 < x / 24 ∧ (x:ℚ) / 24 < 3 / 4) ↔ x = 16 ∨ x = 17 := by
  constructor
  · rintro ⟨h1, h2⟩
    have a : (15:ℚ) < x := by linarith
    have b : (x:ℚ) < 18 := by linarith
    have a' : 15 < x := by exact_mod_cast a
    have b' : x < 18 := by exact_mod_cast b
    omega
  · rintro (rfl | rfl) <;> norm_num

/-- Preveri se 3: razširjena ulomka in napačni odgovori.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri3-koraki
besedilo: »Razširimo na $24$: $\dfrac{5}{8} = \dfrac{15}{24}$ in $\dfrac{3}{4} = \dfrac{18}{24}$.« -/
theorem preveri3_koraki : (5:ℚ) / 8 = 15 / 24 ∧ (3:ℚ) / 4 = 18 / 24 ∧ (4:ℚ) / 24 < 5 / 8 := by norm_num

/-- Preveri se 3, napačni odgovor 15: 15/24 je enak 5/8, ne večji.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri3-petnajst
besedilo: »$\dfrac{15}{24} = \dfrac{5}{8}$. Ulomek mora biti večji od $\dfrac{5}{8}$, ne enak.« -/
theorem preveri3_petnajst : (15 : ℚ) / 24 = 5 / 8 ∧ ¬ (5 : ℚ) / 8 < 15 / 24 := by norm_num

/-- Preveri se 3, napačni odgovor 18: 18/24 je enak 3/4, ne manjši.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri3-osemnajst
besedilo: »$\dfrac{18}{24} = \dfrac{3}{4}$. Ulomek mora biti manjši od $\dfrac{3}{4}$, ne enak.« -/
theorem preveri3_osemnajst : (18 : ℚ) / 24 = 3 / 4 ∧ ¬ (18 : ℚ) / 24 < 3 / 4 := by norm_num

/-- Preveri se 3, napačni odgovor 4: 3 < 4 < 5, a iz vrstnega reda števcev pri različnih imenovalcih ne sledi vrstni
red ulomkov (3 < 4, a 3/4 > 4/7); 4/24 < 15/24 = 5/8.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri3-stiri
besedilo: »$4$ leži med števcema $3$ in $5$, a števcev ulomkov z različnimi imenovalci ne smeš primerjati. $\dfrac{4}{24}$ je celo manjši od $\dfrac{5}{8} = \dfrac{15}{24}$.« -/
theorem preveri3_stiri : (3 < 4 ∧ 4 < 5) ∧
    (¬ ∀ a b c d : ℕ, 0 < b → 0 < d → a < c → (a : ℚ) / b < c / d) ∧
    (4 : ℚ) / 24 < 5 / 8 ∧ (5 : ℚ) / 8 = 15 / 24 := by
  refine ⟨by decide, fun h => ?_, by norm_num, by norm_num⟩
  have := h 3 4 4 7 (by norm_num) (by norm_num) (by norm_num)
  norm_num at this

/-- Preveri se 4: za naravni števec x je x/6 < 5/9 natanko pri x ≤ 3 (3x < 10), največji je 3:
3/6 = 9/18 < 10/18 = 5/9; napačna: 4/6 = 12/18 > 10/18, 5/6 > 5/9.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri4
besedilo: »Ta mora biti manjši od $10$, zato je največ $x = 3$: $\dfrac{3}{6} = \dfrac{9}{18} < \dfrac{10}{18}$.« -/
theorem preveri4 (x : ℕ) : (x:ℚ) / 6 < 5 / 9 ↔ x ≤ 3 := by
  constructor
  · intro h
    have a : (3:ℚ) * x < 10 := by linarith
    have a' : 3 * x < 10 := by exact_mod_cast a
    omega
  · intro h
    have : (x:ℚ) ≤ 3 := by exact_mod_cast h
    linarith

/-- Preveri se 4: koraki in napačni odgovori.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri4-koraki
besedilo: »$v(6, 9) = 18$ in $\dfrac{5}{9} = \dfrac{10}{18}$.« -/
theorem preveri4_koraki : Nat.lcm 6 9 = 18 ∧ (5:ℚ) / 9 = 10 / 18 ∧ (3:ℚ) / 6 = 9 / 18 ∧ (4:ℚ) / 6 = 12 / 18 ∧
    (5:ℚ) / 9 < 4 / 6 ∧ (5:ℚ) / 9 < 5 / 6 := by norm_num

/-- Preveri se 4, napačni odgovor 4: 4/6 = 12/18 je več kot 10/18 = 5/9.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri4-stiri
besedilo: »$\dfrac{4}{6} = \dfrac{12}{18}$ je več kot $\dfrac{5}{9} = \dfrac{10}{18}$.« -/
theorem preveri4_stiri : (4 : ℚ) / 6 = 12 / 18 ∧ (5 : ℚ) / 9 = 10 / 18 ∧ (4 : ℚ) / 6 > 5 / 9 ∧
    ¬ (4 : ℚ) / 6 < 5 / 9 := by norm_num

/-- Preveri se 4, napačni odgovor 5: pri enakem števcu a > 0 je a/b > a/d natanko tedaj, ko je b < d (b, d > 0);
zato je 5/6 > 5/9.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri4-pet
besedilo: »Pri enakih števcih je večji ulomek z manjšim imenovalcem: $\dfrac{5}{6} > \dfrac{5}{9}$.« -/
theorem preveri4_pet : (∀ a b d : ℚ, 0 < a → 0 < b → 0 < d → (a / b > a / d ↔ b < d)) ∧ (5 : ℚ) / 6 > 5 / 9 :=
  ⟨fun a b d ha hb hd => enaka_stevca a d b ha hd hb, by norm_num⟩

example := preveri4_pet.1 5 6 9 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 5: 1/7 = 2/14, 1/6 = 2/12; 2/15 < 2/14 < 2/12 < 2/11: Evropa, Titan, Luna, Io.
trditev: MAT-OS-7/primerjanje-in-urejanje-ulomkov#preveri5
besedilo: »$\dfrac{2}{15} < \dfrac{2}{14} < \dfrac{2}{12} < \dfrac{2}{11}$.« -/
theorem preveri5 : (1:ℚ) / 7 = 2 / 14 ∧ (1:ℚ) / 6 = 2 / 12 ∧ (2:ℚ) / 15 < 1 / 7 ∧ (1:ℚ) / 7 < 1 / 6 ∧
    (1:ℚ) / 6 < 2 / 11 := by norm_num

/-- `<<RACUN`: vse vrstice »enako«.
pomozno – strojni preizkus vrstic <<RACUN (vsaka enakost je citirana pri izreku svoje razlage) -/
theorem racun : (1:ℚ) / 6 = 4 / 24 ∧ (3:ℚ) / 8 = 9 / 24 ∧ (17:ℚ) / 20 = 85 / 100 ∧ (21:ℚ) / 25 = 84 / 100 ∧
    (5:ℚ) / 12 = 35 / 84 ∧ (4:ℚ) / 7 = 48 / 84 ∧ (5:ℚ) / 6 = 15 / 18 ∧ (7:ℚ) / 9 = 14 / 18 ∧
    (2:ℚ) / 3 = 16 / 24 ∧ (3:ℚ) / 4 = 18 / 24 ∧ (5:ℚ) / 8 = 15 / 24 ∧ (7:ℚ) / 12 = 14 / 24 ∧
    (9:ℚ) / 10 = 81 / 90 ∧ (8:ℚ) / 9 = 80 / 90 ∧ (2:ℚ) / 3 = 8 / 12 ∧ (5:ℚ) / 9 = 10 / 18 ∧
    (1:ℚ) / 7 = 2 / 14 ∧ (1:ℚ) / 6 = 2 / 12 := by norm_num

end Evklid.Lekcije.MAT_OS_7.PrimerjanjeInUrejanjeUlomkov
