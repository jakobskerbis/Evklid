/-
vir: content/lessons/MAT-TEK-OS/deljivost-in-ostanki.md
sha256: bc54b1ae2be86b0fd524eca0ea9a7bae31377017720fff6a93a60b416fed87e7
Model: števila so naravna (ℕ), le zapis a ≡ b (mod m) je dokazan tudi za cela (ℤ); ostanek števila n pri
deljenju z d je `n % d`, »deljivo« je `d ∣ n`, vsota števk je `vs n` (vsota seznama `Nat.digits 10 n`), zadnja števka je `n % 10`. Zneski so v centih oziroma celih evrih, enote
(€, cent, kos) so izpuščene. Neznani števki sta `Fin 10`. Dan v tednu je ostanek pri 7 (ponedeljek = 0, torek = 1,
sreda = 2 …).
Ni v Leanu: zgodbe (Luka, Ana, blagajna) kot besedilo; risba številske premice; simulacija »Ostanki potenc in zadnja
števka« (dokazani so krogi, ki jih pokaže); nasveti (»vedno najprej izpiši nekaj potenc«, »preveri na majhnem
primeru«); vprašanja in ponujeni odgovori kviza; tabela simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.DeljivostInOstanki

/-- Vsota števk števila n v desetiškem zapisu. -/
def vs (n : ℕ) : ℕ := (Nat.digits 10 n).sum

/-! ## Uvod in ostanek -/

/-- Uvod: 9 enakih zvezkov ima ceno, deljivo z 9; 4735 ima vsoto števk 19 in ni deljivo z 9; 4734 = 9 · 526.
trditev: MAT-TEK-OS/deljivost-in-ostanki#luka
besedilo: »Luka je seštel števke: $4 + 7 + 3 + 5 = 19$. Vsota $19$ ni deljiva z $9$, zato tudi $4735$ ni. Pravilni znesek bi bil na primer $47{,}34$ €, kar je $9$ zvezkov po $5{,}26$ €.« -/
theorem luka : vs 4735 = 4 + 7 + 3 + 5 ∧ 4 + 7 + 3 + 5 = 19 ∧ ¬ 9 ∣ 19 ∧ ¬ 9 ∣ 4735 ∧ (∀ c : ℕ, 9 ∣ 9 * c) ∧
    4734 = 9 * 526 := by
  refine ⟨by norm_num [vs], by norm_num, by norm_num, by norm_num, fun c => dvd_mul_right 9 c, by norm_num⟩

/-- Razlaga: 23 = q · 5 + r z r < 5 velja natanko za q = 4 in r = 3.
trditev: MAT-TEK-OS/deljivost-in-ostanki#zavitki
besedilo: »Polnih zavitkov je $4$, od $20$ do $23$ pa ostanejo še $3$ kovanci. Zapišemo $23 = 4 \cdot 5 + 3$.« -/
theorem zavitki (q r : ℕ) : (23 = q * 5 + r ∧ r < 5) ↔ q = 4 ∧ r = 3 := by omega

/-- Razlaga: za d > 0 je ostanek manjši od d; količnik in ostanek sta s pogojem r < d enolična.
trditev: MAT-TEK-OS/deljivost-in-ostanki#ostanek-manjsi
besedilo: »Ostanek je vedno manjši od delitelja« -/
theorem ostanek_manjsi (n d : ℕ) (hd : 0 < d) :
    n % d < d ∧ ∀ q r : ℕ, (n = d * q + r ∧ r < d) ↔ (n / d = q ∧ n % d = r) := by
  refine ⟨Nat.mod_lt n hd, fun q r => ?_⟩
  rw [Nat.div_mod_unique hd]
  constructor <;> rintro ⟨h, h'⟩ <;> exact ⟨by omega, h'⟩

example := ostanek_manjsi 23 5 (by norm_num)

/-- Razlaga: d deli n natanko tedaj, ko je ostanek 0; 5 deli 20, ne pa 23.
trditev: MAT-TEK-OS/deljivost-in-ostanki#deljivo
besedilo: »Če je ostanek $0$, pravimo, da je število **deljivo** z deliteljem. Število $20$ je deljivo s $5$, število $23$ pa ne.« -/
theorem deljivo : (∀ n d : ℕ, d ∣ n ↔ n % d = 0) ∧ 5 ∣ 20 ∧ ¬ 5 ∣ 23 :=
  ⟨fun _ _ => Nat.dvd_iff_mod_eq_zero, by norm_num, by norm_num⟩

/-- Razlaga (tabela): prištevanje 4 ne spremeni ostanka pri 4; možni so le ostanki 0, 1, 2, 3 in v krogu
nastopijo pri 4k, 4k+1, 4k+2, 4k+3.
trditev: MAT-TEK-OS/deljivost-in-ostanki#krog-ostankov
besedilo: »Ko gremo v stolpcu za vrstico niže, prištejemo $4$ in ostanek se ne spremeni. Pri deljenju s $4$ so torej možni le štirje ostanki, $0$, $1$, $2$ in $3$, ki se ponavljajo v krogu.« -/
theorem krog_ostankov (n : ℕ) : (n + 4) % 4 = n % 4 ∧
    (n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3) ∧
    (4 * n % 4 = 0 ∧ (4 * n + 1) % 4 = 1 ∧ (4 * n + 2) % 4 = 2 ∧ (4 * n + 3) % 4 = 3) := by omega

/-! ## Ostanek vsote in produkta -/

/-- Razlaga: ostanki cen 17, 23, 38 pri deljenju s 5 in ostanek vsote.
trditev: MAT-TEK-OS/deljivost-in-ostanki#cene
besedilo: »Vsaka cena ima svoj ostanek: $17$ da $2$, $23$ da $3$, $38$ da $3$. Ostanki skupaj: $2 + 3 + 3 = 8$, kar da pri deljenju s $5$ ostanek $3$. Res: $17 + 23 + 38 = 78$ in $78 = 15 \cdot 5 + 3$.« -/
theorem cene : 17 % 5 = 2 ∧ 23 % 5 = 3 ∧ 38 % 5 = 3 ∧ 2 + 3 + 3 = 8 ∧ 8 % 5 = 3 ∧ 17 + 23 + 38 = 78 ∧
    78 = 15 * 5 + 3 ∧ (17 + 23 + 38) % 5 = 3 := by norm_num

/-- Razlaga: 13 stvari po 27 €, ostanek produkta pri deljenju s 5.
trditev: MAT-TEK-OS/deljivost-in-ostanki#produkt-13-27
besedilo: »Za $13$ stvari po $27$ € vzamemo ostanka $3$ in $2$: $3 \cdot 2 = 6$, to pa da ostanek $1$. Preverimo: $13 \cdot 27 = 351$ in $351 = 70 \cdot 5 + 1$.« -/
theorem produkt_13_27 : 13 % 5 = 3 ∧ 27 % 5 = 2 ∧ 3 * 2 = 6 ∧ 6 % 5 = 1 ∧ 13 * 27 = 351 ∧ 351 = 70 * 5 + 1 ∧
    (13 * 27) % 5 = 1 := by norm_num

/-- Razlaga: ostanek vsote in produkta je odvisen le od ostankov.
trditev: MAT-TEK-OS/deljivost-in-ostanki#pravilo-zamenjave
besedilo: »v vsoti in produktu smeš vsako število zamenjati z njegovim ostankom.« -/
theorem pravilo_zamenjave (a b m : ℕ) :
    (a + b) % m = (a % m + b % m) % m ∧ (a * b) % m = ((a % m) * (b % m)) % m :=
  ⟨Nat.add_mod a b m, Nat.mul_mod a b m⟩

/-- Premisli: zadnja števka produkta 99 · 101 je 9.
trditev: MAT-TEK-OS/deljivost-in-ostanki#zadnja-99-101
besedilo: »Z $9$. Ostanka pri deljenju z $10$ sta $9$ in $1$, $9 \cdot 1 = 9$. Res je $99 \cdot 101 = 9999$.« -/
theorem zadnja_99_101 : 99 % 10 = 9 ∧ 101 % 10 = 1 ∧ 9 * 1 = 9 ∧ 99 * 101 = 9999 ∧ (99 * 101) % 10 = 9 := by
  norm_num

/-! ## Pravila deljivosti -/

/-- Razlaga: 4735 po mestih.
trditev: MAT-TEK-OS/deljivost-in-ostanki#mesta
besedilo: »Število razstavimo po mestih: $4735 = 4 \cdot 1000 + 7 \cdot 100 + 3 \cdot 10 + 5$.« -/
theorem mesta : 4735 = 4 * 1000 + 7 * 100 + 3 * 10 + 5 ∧ Nat.digits 10 4735 = [5, 3, 7, 4] := by norm_num

/-- Razlaga: ostanek pri 2, 5 in 10 je enak ostanku zadnje števke.
trditev: MAT-TEK-OS/deljivost-in-ostanki#zadnja-stevka
besedilo: »Ostanek pri $2$, $5$ in $10$ je zato odvisen le od **zadnje števke**.« -/
theorem zadnja_stevka (n : ℕ) : n % 2 = n % 10 % 2 ∧ n % 5 = n % 10 % 5 ∧ n % 10 = n % 10 % 10 := by omega

/-- Razlaga: 100 je deljivo s 4 in 25, 1000 z 8; ostanek določata zadnji dve oziroma zadnje tri števke.
trditev: MAT-TEK-OS/deljivost-in-ostanki#zadnji-dve-tri
besedilo: »Število $100$ je deljivo s $4$ in s $25$, zato pri teh dveh deliteljih štejeta **zadnji dve števki**. Število $1000$ je deljivo z $8$, zato pri $8$ štejejo **zadnje tri števke**.« -/
theorem zadnji_dve_tri : 4 ∣ 100 ∧ 25 ∣ 100 ∧ 8 ∣ 1000 ∧
    ∀ n : ℕ, n % 4 = n % 100 % 4 ∧ n % 25 = n % 100 % 25 ∧ n % 8 = n % 1000 % 8 :=
  ⟨by norm_num, by norm_num, by norm_num, fun n => by omega⟩

/-- Tabela: tisočica da pri 9 ostanek 1.
trditev: MAT-TEK-OS/deljivost-in-ostanki#tisocica
besedilo: »tisočice | $1000 = 999 + 1$ | $1$« -/
theorem tisocica : 1000 = 999 + 1 ∧ 9 ∣ 999 ∧ 1000 % 9 = 1 := by norm_num

/-- Tabela: stotica da pri 9 ostanek 1.
trditev: MAT-TEK-OS/deljivost-in-ostanki#stotica
besedilo: »stotice | $100 = 99 + 1$ | $1$« -/
theorem stotica : 100 = 99 + 1 ∧ 9 ∣ 99 ∧ 100 % 9 = 1 := by norm_num

/-- Tabela: desetica da pri 9 ostanek 1.
trditev: MAT-TEK-OS/deljivost-in-ostanki#desetica
besedilo: »desetice | $10 = 9 + 1$ | $1$« -/
theorem desetica : 10 = 9 + 1 ∧ 9 ∣ 9 ∧ 10 % 9 = 1 := by norm_num

/-- Razlaga: ostanek pri 9 in pri 3 je enak ostanku vsote števk, za vsako naravno število.
trditev: MAT-TEK-OS/deljivost-in-ostanki#vsota-stevk
besedilo: »Ostanek števila pri deljenju z $9$ je enak ostanku njegove **vsote števk**. Ker je $9$ deljivo s $3$, isto velja tudi za $3$.« -/
theorem vsota_stevk (n : ℕ) : n % 9 = vs n % 9 ∧ 3 ∣ 9 ∧ n % 3 = vs n % 3 :=
  ⟨Nat.modEq_nine_digits_sum n, by norm_num, Nat.modEq_three_digits_sum n⟩

/-- Razlaga: pravilo za 11 z izmenično vsoto števk od zadnje proti prvi (splošno) in primer 9284.
trditev: MAT-TEK-OS/deljivost-in-ostanki#enajst
besedilo: »Za $11$ velja $10 = 11 - 1$: desetica je za $1$ manjša od večkratnika števila $11$, stotica $100 = 99 + 1$ za $1$ večja, tisočica $1000 = 1001 - 1$ spet za $1$ manjša. Števke zato izmenično prištevamo in odštevamo, od zadnje proti prvi. Pri $9284$: $4 - 8 + 2 - 9 = -11$, kar je deljivo z $11$. Res je $9284 = 844 \cdot 11$.« -/
theorem enajst : (10 : ℤ) = 11 - 1 ∧ (100 : ℤ) = 99 + 1 ∧ (11 : ℤ) ∣ 99 ∧ (1000 : ℤ) = 1001 - 1 ∧ (11 : ℤ) ∣ 1001 ∧
    (∀ n : ℕ, 11 ∣ n ↔ (11 : ℤ) ∣ ((Nat.digits 10 n).map fun c : ℕ => (c : ℤ)).alternatingSum) ∧
    ((Nat.digits 10 9284).map fun c : ℕ => (c : ℤ)).alternatingSum = 4 - 8 + 2 - 9 ∧
    (4 : ℤ) - 8 + 2 - 9 = -11 ∧ (11 : ℤ) ∣ -11 ∧ 9284 = 844 * 11 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun n => Nat.eleven_dvd_iff, ?_,
    by norm_num, by norm_num, by norm_num⟩
  norm_num [List.alternatingSum]

/-- Razlaga: deljivost s 6 in 36; splošno za tuja delitelja a in b.
trditev: MAT-TEK-OS/deljivost-in-ostanki#sestavljeni
besedilo: »Število je deljivo s $6$, če je deljivo z $2$ in s $3$. Deljivo s $36$ je, če je deljivo s $4$ in z $9$. Pri tem morata biti delitelja **tuji** števili« -/
theorem sestavljeni (n a b : ℕ) (hab : Nat.Coprime a b) : (6 ∣ n ↔ 2 ∣ n ∧ 3 ∣ n) ∧ (36 ∣ n ↔ 4 ∣ n ∧ 9 ∣ n) ∧
    (a * b ∣ n ↔ a ∣ n ∧ b ∣ n) :=
  ⟨by omega, by omega, fun h => ⟨dvd_of_mul_right_dvd h, dvd_of_mul_left_dvd h⟩,
    fun h => hab.mul_dvd_of_dvd_of_dvd h.1 h.2⟩

example := sestavljeni 72 8 9 (by norm_num)

/-- Premisli: 12 je deljivo z 2 in 4, z 8 ne; 2 in 4 nista tuji; pogoj »deljivo z 2« je pri večkratnikih 4 odveč.
trditev: MAT-TEK-OS/deljivost-in-ostanki#dvanajst
besedilo: »Primer je $12$: deljivo je z $2$ in s $4$, z $8$ pa ne. Števili $2$ in $4$ nista tuji. Vsak večkratnik števila $4$ je že sam po sebi sod, zato pogoj »deljivo z $2$« ne doda ničesar novega.« -/
theorem dvanajst : 2 ∣ 12 ∧ 4 ∣ 12 ∧ ¬ 8 ∣ 12 ∧ ¬ Nat.Coprime 2 4 ∧ ∀ n : ℕ, (2 ∣ n ∧ 4 ∣ n) ↔ 4 ∣ n :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun n => by omega⟩

/-! ## Krogi zadnjih števk potenc -/

/-- Zadnja števka potence je odvisna le od zadnje števke osnove.
trditev: MAT-TEK-OS/deljivost-in-ostanki#osnova
besedilo: »Po pravilu za produkt je zadnja števka potence odvisna samo od zadnje števke osnove.« -/
theorem osnova (a n : ℕ) : a ^ n % 10 = (a % 10) ^ n % 10 := Nat.pow_mod a n 10

/-- Krog za osnovo 7: 7, 9, 3, 1.
pomozno -/
theorem krog7 (k : ℕ) : 7 ^ (4 * k + 1) % 10 = 7 ∧ 7 ^ (4 * k + 2) % 10 = 9 ∧ 7 ^ (4 * k + 3) % 10 = 3 ∧
    7 ^ (4 * k + 4) % 10 = 1 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    have h (r : ℕ) : 7 ^ (4 * (k + 1) + r) = 2401 * 7 ^ (4 * k + r) := by ring
    rw [h, h, h, h]; omega

/-- Krog za osnovo 2: 2, 4, 8, 6.
pomozno -/
theorem krog2 (k : ℕ) : 2 ^ (4 * k + 1) % 10 = 2 ∧ 2 ^ (4 * k + 2) % 10 = 4 ∧ 2 ^ (4 * k + 3) % 10 = 8 ∧
    2 ^ (4 * k + 4) % 10 = 6 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    have h (r : ℕ) : 2 ^ (4 * (k + 1) + r) = 16 * 2 ^ (4 * k + r) := by ring
    rw [h, h, h, h]; omega

/-- Krog za osnovo 3: 3, 9, 7, 1.
pomozno -/
theorem krog3 (k : ℕ) : 3 ^ (4 * k + 1) % 10 = 3 ∧ 3 ^ (4 * k + 2) % 10 = 9 ∧ 3 ^ (4 * k + 3) % 10 = 7 ∧
    3 ^ (4 * k + 4) % 10 = 1 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    have h (r : ℕ) : 3 ^ (4 * (k + 1) + r) = 81 * 3 ^ (4 * k + r) := by ring
    rw [h, h, h, h]; omega

/-- Krog za osnovo 8: 8, 4, 2, 6.
pomozno -/
theorem krog8 (k : ℕ) : 8 ^ (4 * k + 1) % 10 = 8 ∧ 8 ^ (4 * k + 2) % 10 = 4 ∧ 8 ^ (4 * k + 3) % 10 = 2 ∧
    8 ^ (4 * k + 4) % 10 = 6 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    have h (r : ℕ) : 8 ^ (4 * (k + 1) + r) = 4096 * 8 ^ (4 * k + r) := by ring
    rw [h, h, h, h]; omega

/-- Eksponent z ostankom 2 pri deljenju s 4 je na drugem mestu kroga.
pomozno -/
theorem drugo_mesto (n : ℕ) (hn : n % 4 = 2) : 2 ^ n % 10 = 4 ∧ 3 ^ n % 10 = 9 ∧ 7 ^ n % 10 = 9 := by
  obtain ⟨k, rfl⟩ : ∃ k, n = 4 * k + 2 := ⟨n / 4, by omega⟩
  exact ⟨(krog2 k).2.1, (krog3 k).2.1, (krog7 k).2.1⟩

/-- Krog za osnovo 4 ima dolžino 2 (4, 6), pri osnovi 5 je zadnja števka vedno 5.
trditev: MAT-TEK-OS/deljivost-in-ostanki#osnovi-4-in-5
besedilo: »Pri $4$ je krog dolg samo $2$, pri $5$ pa se zadnja števka sploh ne spremeni.« -/
theorem osnovi_4_in_5 (k : ℕ) : 4 ^ (2 * k + 1) % 10 = 4 ∧ 4 ^ (2 * k + 2) % 10 = 6 ∧ 5 ^ (k + 1) % 10 = 5 := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    have h (r : ℕ) : 4 ^ (2 * (k + 1) + r) = 16 * 4 ^ (2 * k + r) := by ring
    have h5 : 5 ^ (k + 1 + 1) = 5 * 5 ^ (k + 1) := by ring
    rw [h, h, h5]; omega

/-- Tabela potenc števila 7, vrstica n = 4.
trditev: MAT-TEK-OS/deljivost-in-ostanki#sedem-na-4
besedilo: »$4$ | $2401$ | $1$« -/
theorem sedem_na_4 : 7 ^ 4 = 2401 ∧ 7 ^ 4 % 10 = 1 := by norm_num

/-- Tabela potenc števila 7, vrstica n = 5.
trditev: MAT-TEK-OS/deljivost-in-ostanki#sedem-na-5
besedilo: »$5$ | $16807$ | $7$« -/
theorem sedem_na_5 : 7 ^ 5 = 16807 ∧ 7 ^ 5 % 10 = 7 := by norm_num

/-- Razlaga: zadnje števke potenc števila 7 so po vrsti 7, 9, 3, 1 in se ponavljajo s periodo 4.
trditev: MAT-TEK-OS/deljivost-in-ostanki#krog-sedem
besedilo: »Zadnje števke tečejo v krogu dolžine $4$: $7, 9, 3, 1$.« -/
theorem krog_sedem (k : ℕ) : 7 ^ (4 * k + 1) % 10 = 7 ∧ 7 ^ (4 * k + 2) % 10 = 9 ∧ 7 ^ (4 * k + 3) % 10 = 3 ∧
    7 ^ (4 * k + 4) % 10 = 1 := krog7 k

/-- Razlaga: kongruenca pomeni enak ostanek (za naravna in za cela števila); 23 ≡ 3 (mod 5), 7⁵ ≡ 7 (mod 10).
trditev: MAT-TEK-OS/deljivost-in-ostanki#kongruenca
besedilo: »To pomeni le, da dasta $a$ in $b$ pri deljenju z $m$ enak ostanek. Na primer $23 \equiv 3 \pmod{5}$ in $7^5 \equiv 7 \pmod{10}$.« -/
theorem kongruenca : (∀ a b m : ℕ, a ≡ b [MOD m] ↔ a % m = b % m) ∧ (∀ a b m : ℤ, a ≡ b [ZMOD m] ↔ a % m = b % m) ∧
    23 ≡ 3 [MOD 5] ∧ 7 ^ 5 ≡ 7 [MOD 10] :=
  ⟨fun _ _ _ => Iff.rfl, fun _ _ _ => Iff.rfl, by decide, by decide⟩

/-! ## Primer 1 -/

/-- Pravilo v okvirju primera 1.
trditev: MAT-TEK-OS/deljivost-in-ostanki#pravilo-devet
besedilo: »Ostanek pri deljenju z $9$ je enak ostanku vsote števk pri deljenju z $9$.« -/
theorem pravilo_devet (n : ℕ) : n % 9 = vs n % 9 := (vsota_stevk n).1

/-- Primer 1, korak 1.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p1-vsota
besedilo: »Seštejemo števke, ker vsako mesto prispeva samo svojo števko: $4 + 5 + 2 + 8 = 19$.« -/
theorem p1_vsota : vs 4528 = 4 + 5 + 2 + 8 ∧ 4 + 5 + 2 + 8 = 19 ∧ 4528 % 9 = 19 % 9 := by norm_num [vs]

/-- Primer 1, korak 2.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p1-ponovi
besedilo: »Postopek ponovimo na $19$: $1 + 9 = 10$, in še enkrat: $1 + 0 = 1$.« -/
theorem p1_ponovi : vs 19 = 1 + 9 ∧ 1 + 9 = 10 ∧ vs 10 = 1 + 0 ∧ 1 + 0 = 1 := by norm_num [vs]

/-- Primer 1, korak 3.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p1-preizkus
besedilo: »Preverimo z množenjem: $9 \cdot 503 = 4527$, do $4528$ manjka še $1$.« -/
theorem p1_preizkus : 9 * 503 = 4527 ∧ 4527 + 1 = 4528 := by norm_num

/-- Primer 1, odgovor.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p1-odgovor
besedilo: »Odgovor: ostane $1$ kovanec.« -/
theorem p1_odgovor : 4528 % 9 = 1 := by norm_num

/-! ## Primer 2 -/

/-- Primer 2, korak 1.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p2-krog-dva
besedilo: »Zadnje števke potenc števila $2$: $2, 4, 8, 6$, potem spet $2$. Krog ima dolžino $4$.« -/
theorem p2_krog_dva (k : ℕ) : 2 ^ (4 * k + 1) % 10 = 2 ∧ 2 ^ (4 * k + 2) % 10 = 4 ∧ 2 ^ (4 * k + 3) % 10 = 8 ∧
    2 ^ (4 * k + 4) % 10 = 6 := krog2 k

/-- Primer 2, korak 2.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p2-krog-tri
besedilo: »Zadnje števke potenc števila $3$: $3, 9, 7, 1$, potem spet $3$. Tudi ta krog ima dolžino $4$.« -/
theorem p2_krog_tri (k : ℕ) : 3 ^ (4 * k + 1) % 10 = 3 ∧ 3 ^ (4 * k + 2) % 10 = 9 ∧ 3 ^ (4 * k + 3) % 10 = 7 ∧
    3 ^ (4 * k + 4) % 10 = 1 := krog3 k

/-- Primer 2, korak 3.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p2-eksponent
besedilo: »Eksponent razdelimo na cele kroge: $2026 = 4 \cdot 506 + 2$.« -/
theorem p2_eksponent : 2026 = 4 * 506 + 2 ∧ 2026 / 4 = 506 ∧ 2026 % 4 = 2 := by norm_num

/-- Primer 2, korak 4.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p2-drugo-mesto
besedilo: »Na drugem mestu je pri $2^n$ števka $4$, pri $3^n$ pa števka $9$.« -/
theorem p2_drugo_mesto : (∀ k : ℕ, 2 ^ (4 * k + 2) % 10 = 4 ∧ 3 ^ (4 * k + 2) % 10 = 9) ∧
    2 ^ 2026 % 10 = 4 ∧ 3 ^ 2026 % 10 = 9 :=
  ⟨fun k => ⟨(krog2 k).2.1, (krog3 k).2.1⟩, (drugo_mesto 2026 (by norm_num)).1,
    (drugo_mesto 2026 (by norm_num)).2.1⟩

/-- Primer 2, korak 5.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p2-vsota
besedilo: »Zadnja števka vsote je zadnja števka števila $4 + 9 = 13$, torej $3$.« -/
theorem p2_vsota : (2 ^ 2026 + 3 ^ 2026) % 10 = (4 + 9) % 10 ∧ 4 + 9 = 13 ∧ 13 % 10 = 3 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [Nat.add_mod, p2_drugo_mesto.2.1, p2_drugo_mesto.2.2]

/-- Primer 2, odgovor.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p2-odgovor
besedilo: »število $2^{2026} + 3^{2026}$ se konča s $3$.« -/
theorem p2_odgovor : (2 ^ 2026 + 3 ^ 2026) % 10 = 3 := p2_vsota.1

/-! ## Primer 3 -/

/-- Primer 3, pravilo: 36 = 4 · 9, 4 in 9 sta tuji; n je deljiv s 36 natanko tedaj, ko sta zadnji dve števki deljivi
s 4 in vsota števk z 9.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p3-pravilo
besedilo: »$36 = 4 \cdot 9$, števili $4$ in $9$ sta tuji. Znesek mora biti deljiv s $4$ (zadnji dve števki) in z $9$ (vsota števk).« -/
theorem p3_pravilo : 36 = 4 * 9 ∧ Nat.Coprime 4 9 ∧ ∀ n : ℕ, 36 ∣ n ↔ 4 ∣ n % 100 ∧ 9 ∣ vs n := by
  refine ⟨by norm_num, by norm_num, fun n => ?_⟩
  have h := pravilo_devet n
  omega

/-- Primer 3, korak 1: b je števka; 7b je deljivo s 4 natanko pri b = 2 ali b = 6.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p3-stevka-b
besedilo: »$\overline{7b}$ mora biti deljivo s $4$. Med števili od $70$ do $79$ sta to le $72$ in $76$, torej je $b = 2$ ali $b = 6$.« -/
theorem p3_stevka_b : (∀ a b : Fin 10, 4 ∣ 2000 + 100 * (a : ℕ) + 70 + (b : ℕ) ↔ 4 ∣ 70 + (b : ℕ)) ∧
    ∀ b : Fin 10, 4 ∣ 70 + (b : ℕ) ↔ b = 2 ∨ b = 6 := by
  refine ⟨fun a b => by omega, by decide⟩

/-- Primer 3, korak 2.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p3-b-dva
besedilo: »Pri $b = 2$ je vsota števk $2 + a + 7 + 2 = 11 + a$. Deljiva z $9$ je le pri $a = 7$. Znesek je $2772$ €.« -/
theorem p3_b_dva : (∀ a : ℕ, 2 + a + 7 + 2 = 11 + a) ∧ (∀ a : Fin 10, 9 ∣ 11 + (a : ℕ) ↔ a = 7) ∧
    2000 + 100 * 7 + 70 + 2 = 2772 := ⟨fun a => by ring, by decide, by norm_num⟩

/-- Primer 3, korak 3.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p3-b-sest
besedilo: »Pri $b = 6$ je vsota števk $2 + a + 7 + 6 = 15 + a$. Deljiva z $9$ je le pri $a = 3$. Znesek je $2376$ €.« -/
theorem p3_b_sest : (∀ a : ℕ, 2 + a + 7 + 6 = 15 + a) ∧ (∀ a : Fin 10, 9 ∣ 15 + (a : ℕ) ↔ a = 3) ∧
    2000 + 100 * 3 + 70 + 6 = 2376 := ⟨fun a => by ring, by decide, by norm_num⟩

/-- Primer 3, korak 4.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p3-ceni
besedilo: »Ceni: $2772 : 36 = 77$ in $2376 : 36 = 66$.« -/
theorem p3_ceni : (2772 : ℚ) / 36 = 77 ∧ (2376 : ℚ) / 36 = 66 := by norm_num

/-- Primer 3, odgovor: znesek 2a7b je deljiv s 36 in cena večja od 70 natanko pri a = 7, b = 2; cena je 77.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p3-odgovor
besedilo: »Odgovor: na računu je $2772$ €, en nahrbtnik stane $77$ €.« -/
theorem p3_odgovor (a b : Fin 10) (c : ℕ) :
    (2000 + 100 * (a : ℕ) + 70 + (b : ℕ) = 36 * c ∧ 70 < c) ↔ a = 7 ∧ b = 2 ∧ c = 77 := by
  constructor
  · rintro ⟨h, hc⟩
    have : c ≤ 82 := by omega
    interval_cases c <;> omega
  · rintro ⟨rfl, rfl, rfl⟩
    decide

/-! ## Primer 4 -/

/-- Primer 4, korak 1.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p4-2026
besedilo: »Vsota števk števila $2026$ je $10$, ostanek je $1$.« -/
theorem p4_2026 : vs 2026 = 10 ∧ 2026 % 9 = 1 := by norm_num [vs]

/-- Primer 4, korak 2.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p4-2027
besedilo: »Pri $2027$ je vsota števk $11$, ostanek $2$. Pri $2028$ je vsota $12$, ostanek $3$.« -/
theorem p4_2027 : vs 2027 = 11 ∧ 2027 % 9 = 2 ∧ vs 2028 = 12 ∧ 2028 % 9 = 3 := by norm_num [vs]

/-- Primer 4, odgovor.
trditev: MAT-TEK-OS/deljivost-in-ostanki#p4-odgovor
besedilo: »$1 \cdot 2 \cdot 3 = 6$, ker je $6$ manjše od $9$, je to že ostanek. Ostanek je $6$.« -/
theorem p4_odgovor : 1 * 2 * 3 = 6 ∧ 6 < 9 ∧ (2026 * 2027 * 2028) % 9 = (1 * 2 * 3) % 9 ∧
    (2026 * 2027 * 2028) % 9 = 6 := by norm_num

/-! ## Pogoste napake -/

/-- Vsota števk da isti ostanek pri vseh številih natanko pri deliteljih 3 in 9 (d > 1), prav tam ima 10 ostanek 1;
protiprimer za 4 je 13.
trditev: MAT-TEK-OS/deljivost-in-ostanki#samo-tri-in-devet
besedilo: »Trik z vsoto števk deluje samo za $3$ in $9$, ker le pri njiju da $10$ ostanek $1$.« -/
theorem samo_tri_in_devet (d : ℕ) (hd : 1 < d) : ((∀ n : ℕ, n % d = vs n % d) ↔ d = 3 ∨ d = 9) ∧
    (10 % d = 1 ↔ d = 3 ∨ d = 9) ∧ vs 13 = 4 ∧ ¬ 4 ∣ 13 := by
  have key : 10 % d = 1 → d = 3 ∨ d = 9 := by
    intro h
    have h9 : d ∣ 9 := by
      have := Nat.dvd_sub_mod (n := d) 10
      rwa [h] at this
    have hle : d ≤ 9 := Nat.le_of_dvd (by norm_num) h9
    interval_cases d <;> simp_all
  refine ⟨⟨fun h => key ?_, ?_⟩, ⟨key, ?_⟩, by norm_num [vs], by norm_num⟩
  · rw [h 10]
    have : vs 10 = 1 := by norm_num [vs]
    rw [this, Nat.mod_eq_of_lt hd]
  · rintro (rfl | rfl) n
    · exact (vsota_stevk n).2.2
    · exact (vsota_stevk n).1
  · rintro (rfl | rfl) <;> norm_num

example := samo_tri_in_devet 4 (by norm_num)

/-- Pri 4 odločata zadnji dve števki: 14 in 114 nista deljivi s 4, 124 je.
trditev: MAT-TEK-OS/deljivost-in-ostanki#stirinajst
besedilo: »Pri $4$ odloča število iz zadnjih dveh števk: $14$ ni deljivo s $4$, $114$ tudi ne, $124$ pa je.« -/
theorem stirinajst : (∀ n : ℕ, 4 ∣ n ↔ 4 ∣ n % 100) ∧ ¬ 4 ∣ 14 ∧ ¬ 4 ∣ 114 ∧ 4 ∣ 124 :=
  ⟨fun n => by omega, by norm_num, by norm_num, by norm_num⟩

/-- 12 je deljivo s 4 in 6, s 24 ne (4 in 6 nista tuji); za tuja 3 in 8 pravilo velja.
trditev: MAT-TEK-OS/deljivost-in-ostanki#stiri-in-sest
besedilo: »Število $12$ je deljivo s $4$ in s $6$, s $24$ pa ne. Pravilo »deljivo z obema, torej s produktom« velja samo za tuja delitelja, na primer $3$ in $8$.« -/
theorem stiri_in_sest : 4 ∣ 12 ∧ 6 ∣ 12 ∧ ¬ 24 ∣ 12 ∧ Nat.Coprime 3 8 ∧ (∀ n : ℕ, 3 * 8 ∣ n ↔ 3 ∣ n ∧ 8 ∣ n) ∧
    ∀ a b : ℕ, (∀ n : ℕ, a * b ∣ n ↔ a ∣ n ∧ b ∣ n) ↔ (Nat.Coprime a b ∨ a = 0 ∨ b = 0) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun n => by omega, fun a b => ⟨fun h => ?_, ?_⟩⟩
  · have h1 : a * b ∣ Nat.lcm a b := (h _).2 ⟨Nat.dvd_lcm_left a b, Nat.dvd_lcm_right a b⟩
    rcases Nat.eq_zero_or_pos a with ha | ha
    · exact Or.inr (Or.inl ha)
    rcases Nat.eq_zero_or_pos b with hb | hb
    · exact Or.inr (Or.inr hb)
    left
    have hl : 0 < Nat.lcm a b := Nat.lcm_pos ha hb
    have h2 : a * b ≤ Nat.lcm a b := Nat.le_of_dvd hl h1
    have h3 := Nat.gcd_mul_lcm a b
    have hg : 0 < Nat.gcd a b := Nat.gcd_pos_of_pos_left b ha
    have : Nat.gcd a b ≤ 1 := by
      by_contra hc
      nlinarith
    exact le_antisymm this hg
  · rintro (hc | rfl | rfl) n
    · exact (sestavljeni n a b hc).2.2
    · simp only [zero_mul, zero_dvd_iff]
      exact ⟨fun h => ⟨h, h ▸ dvd_zero b⟩, fun h => h.1⟩
    · simp only [mul_zero, zero_dvd_iff]
      exact ⟨fun h => ⟨h ▸ dvd_zero a, h⟩, fun h => h.2⟩

/-- Ostanek eksponenta 0: pri eksponentih 4(k+1) je zadnja števka potence števila 2 enaka 6, torej tudi pri 2¹⁰⁰.
trditev: MAT-TEK-OS/deljivost-in-ostanki#ostanek-nic
besedilo: »Ostanek $0$ pomeni, da smo končali cel krog in stojimo na **zadnjem** mestu. Pravilna zadnja števka je $6$.« -/
theorem ostanek_nic : 100 = 4 * 25 + 0 ∧ (∀ k : ℕ, 2 ^ (4 * (k + 1)) % 10 = 6) ∧ 2 ^ 100 % 10 = 6 :=
  ⟨by norm_num, fun k => (krog2 k).2.2.2, by norm_num⟩

/-- Dolžina kroga: pri osnovi 7 je najmanjša perioda zadnjih števk 4, pri osnovi 4 pa 2.
trditev: MAT-TEK-OS/deljivost-in-ostanki#dolzina-kroga
besedilo: »Dolžina kroga je odvisna od osnove (pri $7$ je $4$, pri $4$ je $2$).« -/
theorem dolzina_kroga :
    IsLeast {p : ℕ | 0 < p ∧ ∀ n : ℕ, 7 ^ (n + 1 + p) % 10 = 7 ^ (n + 1) % 10} 4 ∧
    IsLeast {p : ℕ | 0 < p ∧ ∀ n : ℕ, 4 ^ (n + 1 + p) % 10 = 4 ^ (n + 1) % 10} 2 := by
  refine ⟨⟨⟨by norm_num, fun n => ?_⟩, ?_⟩, ⟨⟨by norm_num, fun n => ?_⟩, ?_⟩⟩
  · have : 7 ^ (n + 1 + 4) = 2401 * 7 ^ (n + 1) := by ring
    omega
  · rintro p ⟨hp, h⟩
    by_contra hc
    have h0 := h 0
    have : p < 4 := by omega
    interval_cases p <;> simp_all
  · have h1 : 4 ^ (n + 1 + 2) = 16 * (4 * 4 ^ n) := by ring
    have h2 : 4 ^ (n + 1) = 4 * 4 ^ n := by ring
    omega
  · rintro p ⟨hp, h⟩
    by_contra hc
    have h0 := h 0
    have : p < 2 := by omega
    interval_cases p
    simp_all

/-! ## Povzetek -/

/-- Povzetek: možni ostanki pri d > 0 so natanko 0, …, d − 1; deljivost je ostanek 0.
trditev: MAT-TEK-OS/deljivost-in-ostanki#povzetek-ostanki
besedilo: »Pri deljenju z $d$ je ostanek eno od števil $0, 1, \dots, d - 1$. Število je deljivo z $d$, če je ostanek $0$.« -/
theorem povzetek_ostanki (d : ℕ) (hd : 0 < d) : Set.range (fun n : ℕ => n % d) = {r | r < d} ∧
    ∀ n : ℕ, d ∣ n ↔ n % d = 0 := by
  refine ⟨Set.ext fun r => ⟨?_, fun h => ⟨r, Nat.mod_eq_of_lt h⟩⟩, fun n => Nat.dvd_iff_mod_eq_zero⟩
  rintro ⟨n, rfl⟩
  exact Nat.mod_lt n hd

example := povzetek_ostanki 5 (by norm_num)

/-- Povzetek: zamenjava v vsoti in produktu (tudi pri več členih).
trditev: MAT-TEK-OS/deljivost-in-ostanki#povzetek-zamenjava
besedilo: »V vsoti in produktu smeš vsako število zamenjati z njegovim ostankom.« -/
theorem povzetek_zamenjava (l : List ℕ) (m : ℕ) : l.sum % m = (l.map (· % m)).sum % m ∧
    l.prod % m = (l.map (· % m)).prod % m := ⟨List.sum_nat_mod l m, List.prod_nat_mod l m⟩

/-- Povzetek: vsa pravila deljivosti za poljubno naravno število.
trditev: MAT-TEK-OS/deljivost-in-ostanki#povzetek-pravila
besedilo: »Pravila: $2$, $5$, $10$ zadnja števka; $4$, $25$ zadnji dve; $8$ zadnje tri; $3$, $9$ vsota števk (da tudi ostanek); $11$ izmenična vsota števk.« -/
theorem povzetek_pravila (n : ℕ) : (2 ∣ n ↔ 2 ∣ n % 10) ∧ (5 ∣ n ↔ 5 ∣ n % 10) ∧ (10 ∣ n ↔ n % 10 = 0) ∧
    (4 ∣ n ↔ 4 ∣ n % 100) ∧ (25 ∣ n ↔ 25 ∣ n % 100) ∧ (8 ∣ n ↔ 8 ∣ n % 1000) ∧
    n % 3 = vs n % 3 ∧ n % 9 = vs n % 9 ∧
    (11 ∣ n ↔ (11 : ℤ) ∣ ((Nat.digits 10 n).map fun c : ℕ => (c : ℤ)).alternatingSum) :=
  ⟨by omega, by omega, by omega, by omega, by omega, by omega, (vsota_stevk n).2.2, (vsota_stevk n).1,
    Nat.eleven_dvd_iff⟩

/-- Povzetek: tuji razcepi 6, 36 in 72.
trditev: MAT-TEK-OS/deljivost-in-ostanki#povzetek-sestavljeni
besedilo: »Deljivost s sestavljenim številom preveri s tujima faktorjema: $6 = 2 \cdot 3$, $36 = 4 \cdot 9$, $72 = 8 \cdot 9$.« -/
theorem povzetek_sestavljeni : 6 = 2 * 3 ∧ 36 = 4 * 9 ∧ 72 = 8 * 9 ∧
    Nat.Coprime 2 3 ∧ Nat.Coprime 4 9 ∧ Nat.Coprime 8 9 ∧
    ∀ n : ℕ, (6 ∣ n ↔ 2 ∣ n ∧ 3 ∣ n) ∧ (36 ∣ n ↔ 4 ∣ n ∧ 9 ∣ n) ∧ (72 ∣ n ↔ 8 ∣ n ∧ 9 ∣ n) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun n => by omega⟩

/-- Povzetek: krogi pri osnovah 2, 3, 7, 8 imajo dolžino 4.
trditev: MAT-TEK-OS/deljivost-in-ostanki#povzetek-krogi
besedilo: »Zadnje števke potenc tečejo v krogu (pri $2$, $3$, $7$, $8$ dolžine $4$).« -/
theorem povzetek_krogi (k : ℕ) :
    (2 ^ (4 * k + 1) % 10 = 2 ∧ 2 ^ (4 * k + 2) % 10 = 4 ∧ 2 ^ (4 * k + 3) % 10 = 8 ∧ 2 ^ (4 * k + 4) % 10 = 6) ∧
    (3 ^ (4 * k + 1) % 10 = 3 ∧ 3 ^ (4 * k + 2) % 10 = 9 ∧ 3 ^ (4 * k + 3) % 10 = 7 ∧ 3 ^ (4 * k + 4) % 10 = 1) ∧
    (7 ^ (4 * k + 1) % 10 = 7 ∧ 7 ^ (4 * k + 2) % 10 = 9 ∧ 7 ^ (4 * k + 3) % 10 = 3 ∧ 7 ^ (4 * k + 4) % 10 = 1) ∧
    (8 ^ (4 * k + 1) % 10 = 8 ∧ 8 ^ (4 * k + 2) % 10 = 4 ∧ 8 ^ (4 * k + 3) % 10 = 2 ∧ 8 ^ (4 * k + 4) % 10 = 6) :=
  ⟨krog2 k, krog3 k, krog7 k, krog8 k⟩

/-- Povzetek: pomen zapisa a ≡ b (mod m) za naravna in za cela števila.
trditev: MAT-TEK-OS/deljivost-in-ostanki#povzetek-zapis
besedilo: »Zapis $a \equiv b \pmod{m}$ pomeni: $a$ in $b$ dasta pri deljenju z $m$ enak ostanek.« -/
theorem povzetek_zapis : (∀ a b m : ℕ, a ≡ b [MOD m] ↔ a % m = b % m) ∧ ∀ a b m : ℤ, a ≡ b [ZMOD m] ↔ a % m = b % m :=
  ⟨fun _ _ _ => Iff.rfl, fun _ _ _ => Iff.rfl⟩

/-! ## Drugače -/

/-- Analogija: čez 100 dni je isti dan kot čez 2 dni (za vsak začetni dan d); od ponedeljka (0) je to sreda (2).
trditev: MAT-TEK-OS/deljivost-in-ostanki#sto-dni
besedilo: »Vsakih $7$ dni je spet ponedeljek, zato polni tedni ne štejejo. Ker je $100 = 14 \cdot 7 + 2$, je dan isti kot čez $2$ dni: sreda.« -/
theorem sto_dni : 100 = 14 * 7 + 2 ∧ (∀ d t : ℕ, (d + t * 7) % 7 = d % 7) ∧
    (∀ d : ℕ, (d + 100) % 7 = (d + 2) % 7) ∧ (0 + 100) % 7 = 2 :=
  ⟨by norm_num, fun d t => by omega, fun d => by omega, by norm_num⟩

/-- Plačilo z bankovci: 87 = 8 · 10 + 7, ostanek pri 10 je zadnja števka (prva v seznamu `digits`).
trditev: MAT-TEK-OS/deljivost-in-ostanki#bankovci
besedilo: »Za znesek $87$ € daš $8$ bankovcev, ostanek $7$ € pa v kovancih. Ta ostanek je ravno zadnja števka.« -/
theorem bankovci : 87 = 8 * 10 + 7 ∧ 87 / 10 = 8 ∧ 87 % 10 = 7 ∧ Nat.digits 10 87 = [7, 8] := by norm_num

/-- Jajca po 6: ostanek 500 pri deljenju s 6 sklepamo iz ostankov pri 3 in 2.
trditev: MAT-TEK-OS/deljivost-in-ostanki#jajca
besedilo: »Vsota števk $5 + 0 + 0 = 5$ da pri $3$ ostanek $2$. Ostanek pri $6$ mora pri $3$ dati isto, zato je $2$ ali $5$. Sodo število $500$ ne more dati lihega ostanka $5$, torej ostaneta $2$ jajci. Res: $6 \cdot 83 = 498$.« -/
theorem jajca : vs 500 = 5 + 0 + 0 ∧ 5 + 0 + 0 = 5 ∧ 5 % 3 = 2 ∧
    (∀ n : ℕ, n % 3 = 2 ↔ n % 6 = 2 ∨ n % 6 = 5) ∧ (∀ n : ℕ, ¬ (Even n ∧ n % 6 = 5)) ∧ Even 500 ∧
    500 % 6 = 2 ∧ 6 * 83 = 498 ∧ 498 + 2 = 500 := by
  refine ⟨by norm_num [vs], by norm_num, by norm_num, fun n => by omega, ?_, by decide, by norm_num, by norm_num,
    by norm_num⟩
  rintro n ⟨⟨k, hk⟩, h⟩
  omega

/-- Kontrola računa: ostanek vsote pri 9 je ostanek vsote ostankov (oziroma vsot števk) posameznih cen.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kontrola
besedilo: »lahko ostanek vsote pri $9$ primerjaš z ostankom, ki ga dobiš iz posameznih cen.« -/
theorem kontrola (l : List ℕ) : l.sum % 9 = (l.map (· % 9)).sum % 9 := List.sum_nat_mod l 9

/-! ## Preveri se -/

/-- Kviz 1: desetice, stotice … so deljive z 2, zato pri 2 zadošča zadnja števka.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-dva
besedilo: »Pri $2$ zadošča zadnja števka, ker so desetice, stotice … vse deljive z $2$.« -/
theorem kviz_dva : (∀ n : ℕ, 2 ∣ 10 ^ (n + 1)) ∧ ∀ n : ℕ, 2 ∣ n ↔ 2 ∣ n % 10 :=
  ⟨fun n => Dvd.dvd.trans (by norm_num) (dvd_pow_self 10 (Nat.succ_ne_zero n)), fun n => by omega⟩

/-- Kviz 1: pri 5 zadošča zadnja števka 0 ali 5.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-pet
besedilo: »Pri $5$ zadošča zadnja števka ($0$ ali $5$), ker je $10$ deljivo s $5$.« -/
theorem kviz_pet : 5 ∣ 10 ∧ ∀ n : ℕ, 5 ∣ n ↔ n % 10 = 0 ∨ n % 10 = 5 := ⟨by norm_num, fun n => by omega⟩

/-- Kviz 1: pri 10 mora biti zadnja števka 0.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-deset
besedilo: »Pri $10$ odloča samo zadnja števka: biti mora $0$.« -/
theorem kviz_deset (n : ℕ) : 10 ∣ n ↔ n % 10 = 0 := by omega

/-- Kviz 1: 4 ne deli 10, deli pa 100; zadnja števka pri 4 ne zadošča (4 in 14), zadnji dve zadoščata.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-stiri
besedilo: »Število $10$ ni deljivo s $4$, $100$ pa je. Zato pri $4$ odloča število iz zadnjih dveh števk. Pri $2$, $5$ in $10$ zadošča zadnja.« -/
theorem kviz_stiri : ¬ 4 ∣ 10 ∧ 4 ∣ 100 ∧ (∀ n : ℕ, 4 ∣ n ↔ 4 ∣ n % 100) ∧ (4 % 10 = 14 % 10 ∧ 4 ∣ 4 ∧ ¬ 4 ∣ 14) ∧
    ∀ n : ℕ, (2 ∣ n ↔ 2 ∣ n % 10) ∧ (5 ∣ n ↔ 5 ∣ n % 10) ∧ (10 ∣ n ↔ 10 ∣ n % 10) :=
  ⟨by norm_num, by norm_num, fun n => by omega, by norm_num, fun n => by omega⟩

/-- Kviz 2: zadnja števka 7²⁰²⁶ je 9.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-sedem
besedilo: »Zadnje števke potenc števila $7$ tečejo v krogu $7, 9, 3, 1$. Ker je $2026 = 4 \cdot 506 + 2$, smo na drugem mestu: zadnja števka je $9$.« -/
theorem kviz_sedem : (∀ k : ℕ, 7 ^ (4 * k + 1) % 10 = 7 ∧ 7 ^ (4 * k + 2) % 10 = 9 ∧ 7 ^ (4 * k + 3) % 10 = 3 ∧
    7 ^ (4 * k + 4) % 10 = 1) ∧ 2026 = 4 * 506 + 2 ∧ 7 ^ 2026 % 10 = 9 :=
  ⟨krog7, by norm_num, (drugo_mesto 2026 (by norm_num)).2.2⟩

/-- Kviz 3: vsota števk 5381 in 1835 je 17.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-vsota-17
besedilo: »Število je drugačno, vsota števk pa ostane $17$. Prav vsota števk določa ostanek pri $9$.« -/
theorem kviz_vsota_17 : 5381 ≠ 1835 ∧ vs 5381 = 17 ∧ vs 1835 = 17 ∧ ∀ n : ℕ, n % 9 = vs n % 9 :=
  ⟨by norm_num, by norm_num [vs], by norm_num [vs], pravilo_devet⟩

/-- Kviz 3: ostanka pri 4 se spremenita.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-ostanek-stiri
besedilo: »$5381$ da pri $4$ ostanek $1$, $1835$ pa $3$.« -/
theorem kviz_ostanek_stiri : 5381 % 4 = 1 ∧ 1835 % 4 = 3 := by norm_num

/-- Kviz 3: števili z istimi števkami v drugem vrstnem redu imata isti ostanek pri 9; pri 5381 in 1835 je 8.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-premesane
besedilo: »Vsako mesto prispeva k ostanku pri $9$ le svojo števko, zato vrstni red števk ne vpliva na ostanek. Obe števili dasta ostanek $8$.« -/
theorem kviz_premesane (m n : ℕ) (h : (Nat.digits 10 m).Perm (Nat.digits 10 n)) : m % 9 = n % 9 ∧
    5381 % 9 = 8 ∧ 1835 % 9 = 8 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [pravilo_devet m, pravilo_devet n, vs, vs, h.sum_eq]

example := kviz_premesane 5381 1835 (by norm_num; decide)

/-- Kviz 4: 100 je deljivo s 4.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-sto
besedilo: »Račun je pravilen: $100$ je deljivo s $4$.« -/
theorem kviz_sto : 4 ∣ 100 ∧ 100 = 4 * 25 := by norm_num

/-- Kviz 4: 2⁴ = 16, eksponent 4 ima ostanek 0, zadnja števka je 6.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-sestnajst
besedilo: »$2^4 = 16$. Eksponent $4$ da ostanek $0$, zadnja števka pa je $6$, ne $2$.« -/
theorem kviz_sestnajst : 2 ^ 4 = 16 ∧ 4 % 4 = 0 ∧ 2 ^ 4 % 10 = 6 := by norm_num

/-- Kviz 4: zadnja števka 2¹⁰⁰ je 6.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-dva-na-sto
besedilo: »Zadnja števka števila $2^{100}$ je $6$.« -/
theorem kviz_dva_na_sto : 2 ^ 100 % 10 = 6 := ostanek_nic.2.2

/-- Kviz 5: 3626 ni deljivo s 3, zato tudi ne s 6.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-3626
besedilo: »Vsota števk $3 + 6 + 2 + 6 = 17$ ni deljiva s $3$.« -/
theorem kviz_3626 : vs 3626 = 3 + 6 + 2 + 6 ∧ 3 + 6 + 2 + 6 = 17 ∧ ¬ 3 ∣ 17 ∧ ¬ 6 ∣ 3626 := by norm_num [vs]

/-- Kviz 5: 3333 je deljivo s 3, ne pa z 2.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-3333
besedilo: »Vsota števk $12$ je deljiva s $3$, vendar je $3333$ liho število, zato ni deljivo z $2$.« -/
theorem kviz_3333 : vs 3333 = 12 ∧ 3 ∣ 12 ∧ Odd 3333 ∧ ¬ 2 ∣ 3333 :=
  ⟨by norm_num [vs], by norm_num, by decide, by norm_num⟩

/-- Kviz 5: 2345 ni deljivo ne z 2 ne s 3.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-2345
besedilo: »Število $2345$ je liho, vsota števk $14$ pa ni deljiva s $3$. Ne izpolni nobenega od pogojev.« -/
theorem kviz_2345 : Odd 2345 ∧ vs 2345 = 14 ∧ ¬ 3 ∣ 14 ∧ ¬ 2 ∣ 2345 ∧ ¬ 3 ∣ 2345 :=
  ⟨by decide, by norm_num [vs], by norm_num, by norm_num, by norm_num⟩

/-- Kviz 5: 2736 je sodo, vsota števk 18, deljivo s 6; cena majice je 456 centov.
trditev: MAT-TEK-OS/deljivost-in-ostanki#kviz-2736
besedilo: »Znesek v centih mora biti deljiv s $6$, torej z $2$ in s $3$. Število $2736$ je sodo, vsota števk je $18$. Ena majica stane $4{,}56$ €.« -/
theorem kviz_2736 : (∀ n : ℕ, 6 ∣ n ↔ 2 ∣ n ∧ 3 ∣ n) ∧ Even 2736 ∧ vs 2736 = 18 ∧ 3 ∣ 18 ∧ 6 ∣ 2736 ∧
    2736 = 6 * 456 :=
  ⟨fun n => by omega, by decide, by norm_num [vs], by norm_num, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_TEK_OS.DeljivostInOstanki
