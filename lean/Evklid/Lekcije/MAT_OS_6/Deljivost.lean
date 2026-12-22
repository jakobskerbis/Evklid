/-
vir: content/lessons/MAT-OS-6/deljivost.md
sha256: 5e44da3f3b3d17172ca6a5cef0d6ea13ab5d4242ed462e14941afdcf5f0aec34
Model: števila so naravna (ℕ, z 0). »a je deljivo z b« je `b ∣ a` (dokazano enakovredno ostanku 0), deljenje a : b je
celi količnik `a / b` z ostankom `a % b`. Zadnja števka števila n je `n % 10`, vsota števk `vsota n` je vsota
desetiških števk (`Nat.digits 10 n`). Neznana števka * je `d : Fin 10` (0, …, 9): 47* = 470 + d, 3*5 = 305 + 10·d,
52* = 520 + d. »Sodo« je `Even`, »liho« `Odd`.
Ni v Leanu: zgodbe (slive, jajca, piškoti, krofi) kot besedilo; navodila in simulacija »Pravila deljivosti v stotičnem
kvadratu«; risba prvih treh vrstic stotičnega kvadrata in lega večkratnikov v stolpcih in poševnih črtah (dokazana je
le vsota števk večkratnikov števila 9 do 90); napačni sklepi učencev so dokazani le kot neresnični na navedenem številu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.Deljivost

/-- Vsota (desetiških) števk števila n. -/
def vsota (n : ℕ) : ℕ := (Nat.digits 10 n).sum

/-- Uganka: vsota števk števila 738 je 7 + 3 + 8 = 18, 738 je deljivo z 9, v vsak kozarec gre 82 sliv.
trditev: MAT-OS-6/deljivost#uganka-slive
besedilo: »Poskusi uganiti samo z enim namigom: $7 + 3 + 8 = 18$.« -/
theorem uganka_slive : vsota 738 = 7 + 3 + 8 ∧ 7 + 3 + 8 = 18 ∧ 9 ∣ 738 ∧ 738 / 9 = 82 := by
  norm_num [vsota]

/-! ## Razlaga -/

/-- Razlaga 1: a je deljivo z b natanko tedaj, ko je ostanek 0, to je natanko tedaj, ko je a večkratnik b;
18 : 6 = 3 brez ostanka, 20 : 6 = 3, ostane 2.
trditev: MAT-OS-6/deljivost#deljivo-veckratnik
besedilo: »Število $a$ je **deljivo** s številom $b$, če pri deljenju $a : b$ ni ostanka. Primer: $18 : 6 = 3$, ostanka ni, zato je $18$ deljivo s $6$. Pravimo tudi, da je $18$ **večkratnik** števila $6$. Pri $20 : 6 = 3$ pa ostaneta $2$, zato $20$ ni deljivo s $6$.« -/
theorem deljivo_veckratnik :
    (∀ a b : ℕ, (b ∣ a ↔ a % b = 0) ∧ (b ∣ a ↔ ∃ k, a = b * k)) ∧
      18 / 6 = 3 ∧ 18 % 6 = 0 ∧ 6 ∣ 18 ∧ (∃ k, 18 = 6 * k) ∧ 20 / 6 = 3 ∧ 20 % 6 = 2 ∧ ¬ 6 ∣ 20 :=
  ⟨fun _ _ => ⟨Nat.dvd_iff_mod_eq_zero, Iff.rfl⟩, by norm_num, by norm_num, by norm_num, ⟨3, by norm_num⟩,
    by norm_num, by norm_num, by norm_num⟩

/-- Preizkus 1: 24 : 6 = 4 brez ostanka.
trditev: MAT-OS-6/deljivost#jajca
besedilo: »ne, $24 : 6 = 4$, torej je $24$ deljivo s $6$.« -/
theorem jajca : 24 / 6 = 4 ∧ 24 % 6 = 0 ∧ 6 ∣ 24 := by norm_num

/-- Razlaga 2: 8 predmetov so 4 pari, pri 7 eden ostane; soda števila so natanko deljiva z 2, liha ostala; soda do 10
so 0, 2, 4, 6, 8, 10, liha do 10 so 1, 3, 5, 7, 9; 0 : 2 = 0 brez ostanka, 0 je sodo.
trditev: MAT-OS-6/deljivost#soda-liha
besedilo: »Če je predmetov $8$, dobiš $4$ pare. Pri $7$ predmetih eden ostane sam. Števila, ki jih lahko razdelimo v pare (so deljiva z $2$), so **soda**: $0, 2, 4, 6, 8, 10, \dots$ Ostala so **liha**: $1, 3, 5, 7, 9, \dots$ Tudi $0$ je sodo, ker je $0 : 2 = 0$ brez ostanka.« -/
theorem soda_liha :
    (8 / 2 = 4 ∧ 8 % 2 = 0 ∧ 7 % 2 = 1) ∧ (∀ n : ℕ, (Even n ↔ 2 ∣ n) ∧ (Odd n ↔ ¬ 2 ∣ n)) ∧
      (Finset.range 11).filter Even = {0, 2, 4, 6, 8, 10} ∧ (Finset.range 11).filter Odd = {1, 3, 5, 7, 9} ∧
      0 / 2 = 0 ∧ 0 % 2 = 0 ∧ Even 0 := by
  refine ⟨by norm_num, fun n => ⟨even_iff_two_dvd, ?_⟩, by decide, by decide, by norm_num, by norm_num, by decide⟩
  rw [← even_iff_two_dvd, Nat.not_even_iff_odd]

/-- Preizkus 2: 15 je liho, pri delitvi v pare ostane 1.
trditev: MAT-OS-6/deljivost#petnajst-liho
besedilo: »Odgovor: liho, en predmet ostane brez para.« -/
theorem petnajst_liho : Odd 15 ∧ 15 % 2 = 1 := by decide

/-- Razlaga 3: vsaka desetica, stotica in tisočica je deljiva z 10; 4370 = 4000 + 300 + 70 je deljivo z 10, pri 4373
ostanejo 3; število je deljivo z 10 natanko tedaj, ko se konča na 0.
trditev: MAT-OS-6/deljivost#pravilo-10
besedilo: »Pravilo: število je deljivo z $10$, če se **konča na $0$**.« -/
theorem pravilo_10 :
    (∀ k : ℕ, 10 ∣ 10 * k ∧ 10 ∣ 100 * k ∧ 10 ∣ 1000 * k) ∧ 4370 = 4000 + 300 + 70 ∧ 10 ∣ 4370 ∧ 4373 % 10 = 3 ∧
      ∀ n : ℕ, 10 ∣ n ↔ n % 10 = 0 := by
  refine ⟨fun k => ⟨?_, ?_, ?_⟩, by norm_num, by norm_num, by norm_num, fun n => ?_⟩ <;> omega

/-- Razlaga 4: 10 = 2·5, zato so desetice deljive z 2 in s 5; o deljivosti z 2, 5 in 10 odloča le zadnja števka.
trditev: MAT-OS-6/deljivost#zadnja-stevka
besedilo: »Ker je $10 = 2 \cdot 5$, so vse desetice deljive tudi s $5$ in z $2$. O deljivosti odloča samo še **zadnja števka**« -/
theorem zadnja_stevka :
    10 = 2 * 5 ∧ (∀ k : ℕ, 5 ∣ 10 * k ∧ 2 ∣ 10 * k) ∧
      ∀ n : ℕ, (2 ∣ n ↔ 2 ∣ n % 10) ∧ (5 ∣ n ↔ 5 ∣ n % 10) ∧ (10 ∣ n ↔ 10 ∣ n % 10) := by
  refine ⟨by norm_num, fun k => ⟨?_, ?_⟩, fun n => ⟨?_, ?_, ?_⟩⟩ <;> omega

/-- Tabela, vrstica 10: zadnja števka 0; 570.
trditev: MAT-OS-6/deljivost#tabela-10
besedilo: »| $10$ | $0$ | $570$ |« -/
theorem tabela_10 : (∀ n : ℕ, 10 ∣ n ↔ n % 10 = 0) ∧ 10 ∣ 570 := ⟨fun n => by omega, by norm_num⟩

/-- Tabela, vrstica 5: zadnja števka 0 ali 5; 265 in 340.
trditev: MAT-OS-6/deljivost#tabela-5
besedilo: »| $5$ | $0$ ali $5$ | $265$, $340$ |« -/
theorem tabela_5 : (∀ n : ℕ, 5 ∣ n ↔ n % 10 = 0 ∨ n % 10 = 5) ∧ 5 ∣ 265 ∧ 5 ∣ 340 :=
  ⟨fun n => by omega, by norm_num, by norm_num⟩

/-- Tabela, vrstica 2: zadnja števka 0, 2, 4, 6 ali 8; 3478.
trditev: MAT-OS-6/deljivost#tabela-2
besedilo: »| $2$ | $0, 2, 4, 6$ ali $8$ (soda) | $3\,478$ |« -/
theorem tabela_2 : (∀ n : ℕ, 2 ∣ n ↔ n % 10 ∈ ({0, 2, 4, 6, 8} : Finset ℕ)) ∧ 2 ∣ 3478 := by
  refine ⟨fun n => ?_, by norm_num⟩
  simp only [Finset.mem_insert, Finset.mem_singleton]
  omega

/-- Preizkus 4: 575 je deljivo s 5 (konča se na 5), z 10 ne.
trditev: MAT-OS-6/deljivost#preizkus-575
besedilo: »s $5$ da (konča se na $5$), z $10$ ne.« -/
theorem preizkus_575 : 575 % 10 = 5 ∧ 5 ∣ 575 ∧ ¬ 10 ∣ 575 := by norm_num

/-- Premisli: deljivo z 2 in s 5 natanko tedaj, ko je zadnja števka 0, to je natanko tedaj, ko je deljivo z 10.
trditev: MAT-OS-6/deljivost#dva-in-pet
besedilo: »Obema pogojema hkrati ustreza le $0$, to pa je ravno pravilo za $10$.« -/
theorem dva_in_pet (n : ℕ) : ((2 ∣ n ∧ 5 ∣ n) ↔ n % 10 = 0) ∧ (n % 10 = 0 ↔ 10 ∣ n) := by
  constructor <;> omega

/-- Razlaga 5: zadnja števka pri 3 ne odloča (13 in 33 se končata na 3, le 33 je deljivo s 3); število je deljivo s 3
natanko tedaj, ko je vsota števk deljiva s 3; 1245 ima vsoto 12.
trditev: MAT-OS-6/deljivost#pravilo-3
besedilo: »Tu zadnja števka ne pomaga: $13$ ni deljivo s $3$, $33$ pa je, čeprav se obe končata na $3$. Pomaga **vsota števk**, to je vsota vseh števk števila. Pravilo: število je deljivo s $3$, če je vsota njegovih števk deljiva s $3$.« -/
theorem pravilo_3 :
    (¬ 3 ∣ 13 ∧ 3 ∣ 33 ∧ 13 % 10 = 3 ∧ 33 % 10 = 3) ∧ (∀ n : ℕ, 3 ∣ n ↔ 3 ∣ vsota n) ∧
      vsota 1245 = 1 + 2 + 4 + 5 ∧ 1 + 2 + 4 + 5 = 12 ∧ 3 ∣ 12 ∧ 3 ∣ 1245 :=
  ⟨by norm_num, fun n => Nat.three_dvd_iff n, by norm_num [vsota], by norm_num, by norm_num, by norm_num⟩

/-- Preizkus 5: 72 ima vsoto števk 9, ki je deljiva s 3.
trditev: MAT-OS-6/deljivost#preizkus-72
besedilo: »da, $7 + 2 = 9$, $9$ pa je deljivo s $3$.« -/
theorem preizkus_72 : vsota 72 = 7 + 2 ∧ 7 + 2 = 9 ∧ 3 ∣ 9 ∧ 3 ∣ 72 := by norm_num [vsota]

/-- Premisli: 10 ni deljivo s 3, ena desetica pusti ostanek 1, d desetic pusti isti ostanek kot d.
trditev: MAT-OS-6/deljivost#desetice-pri-3
besedilo: »Ker $10$ ni deljivo s $3$. Desetice zato niso »varne«: vsaka pri deljenju s $3$ pusti ostanek $1$.« -/
theorem desetice_pri_3 : ¬ 3 ∣ 10 ∧ 10 % 3 = 1 ∧ ∀ d : ℕ, 10 * d % 3 = d % 3 :=
  ⟨by norm_num, by norm_num, fun d => by omega⟩

/-- Razlaga 6: število je deljivo z 9 natanko tedaj, ko je vsota števk deljiva z 9; 738: 7 + 3 + 8 = 18 = 2·9.
trditev: MAT-OS-6/deljivost#pravilo-9
besedilo: »število je deljivo z $9$, če je vsota števk deljiva z $9$. Pri babičinih slivah je $7 + 3 + 8 = 18 = 2 \cdot 9$, zato je $738$ deljivo z $9$.« -/
theorem pravilo_9 :
    (∀ n : ℕ, 9 ∣ n ↔ 9 ∣ vsota n) ∧ vsota 738 = 7 + 3 + 8 ∧ 7 + 3 + 8 = 18 ∧ 18 = 2 * 9 ∧ 9 ∣ 738 :=
  ⟨fun n => Nat.nine_dvd_iff n, by norm_num [vsota], by norm_num, by norm_num, by norm_num⟩

/-- Razlaga 6: iz deljivosti z 9 sledi deljivost s 3 (9 = 3·3), obratno ne: 12.
trditev: MAT-OS-6/deljivost#iz-9-sledi-3
besedilo: »Vsako število, deljivo z $9$, je deljivo tudi s $3$, ker je $9 = 3 \cdot 3$. Obratno ne velja: $12$ je deljivo s $3$, z $9$ pa ne.« -/
theorem iz_9_sledi_3 (n : ℕ) (h : 9 ∣ n) : 3 ∣ n ∧ 9 = 3 * 3 ∧ 3 ∣ 12 ∧ ¬ 9 ∣ 12 :=
  ⟨by omega, by norm_num, by norm_num, by norm_num⟩

example := iz_9_sledi_3 738 (by norm_num)

/-- Preizkus 6: 1236 ima vsoto števk 12, ni deljivo z 9, je pa s 3.
trditev: MAT-OS-6/deljivost#preizkus-1236
besedilo: »vsota je $12$, ki ni deljiva z $9$, zato ne. S $3$ pa je deljivo.« -/
theorem preizkus_1236 : vsota 1236 = 12 ∧ ¬ 9 ∣ 12 ∧ ¬ 9 ∣ 1236 ∧ 3 ∣ 1236 := by norm_num [vsota]

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: 348.
trditev: MAT-OS-6/deljivost#primer-1-348
besedilo: »$348$ se konča na $8$, ki je soda. Deljivo je z $2$, s $5$ in z $10$ pa ne, ker se ne konča na $0$ ali $5$.« -/
theorem primer1_348 : 348 % 10 = 8 ∧ Even 8 ∧ 2 ∣ 348 ∧ ¬ 5 ∣ 348 ∧ ¬ 10 ∣ 348 := by decide

/-- Primer 1, korak 2: 1275.
trditev: MAT-OS-6/deljivost#primer-1-1275
besedilo: »$1\,275$ se konča na $5$. Deljivo je s $5$, z $2$ ne (zadnja števka je liha), z $10$ ne (ni $0$).« -/
theorem primer1_1275 : 1275 % 10 = 5 ∧ 5 ∣ 1275 ∧ Odd 5 ∧ ¬ 2 ∣ 1275 ∧ ¬ 10 ∣ 1275 := by decide

/-- Primer 1, korak 3: 4090.
trditev: MAT-OS-6/deljivost#primer-1-4090
besedilo: »$4\,090$ se konča na $0$, zato je deljivo z $2$, s $5$ in z $10$.« -/
theorem primer1_4090 : 4090 % 10 = 0 ∧ 2 ∣ 4090 ∧ 5 ∣ 4090 ∧ 10 ∣ 4090 := by decide

/-- Primer 1, odgovor: velikosti vrečk (med 2, 5, 10), ki se izidejo, so {2} za 348, {5} za 1275 in {2, 5, 10} za 4090.
trditev: MAT-OS-6/deljivost#primer-1-odgovor
besedilo: »Odgovor: jabolka gredo v vrečke po $2$, orehi v vrečke po $5$, lešniki v vrečke po $2$, $5$ ali $10$.« -/
theorem primer1_odgovor :
    ({2, 5, 10} : Finset ℕ).filter (· ∣ 348) = {2} ∧ ({2, 5, 10} : Finset ℕ).filter (· ∣ 1275) = {5} ∧
      ({2, 5, 10} : Finset ℕ).filter (· ∣ 4090) = {2, 5, 10} := by decide

/-- Primer 2, korak 1: 5241 ima vsoto števk 12.
trditev: MAT-OS-6/deljivost#primer-2-5241
besedilo: »$5 + 2 + 4 + 1 = 12$. $12$ je deljivo s $3$, z $9$ ne. Serija gre v škatle po $3$, ne po $9$.« -/
theorem primer2_5241 :
    vsota 5241 = 5 + 2 + 4 + 1 ∧ 5 + 2 + 4 + 1 = 12 ∧ 3 ∣ 12 ∧ ¬ 9 ∣ 12 ∧ 3 ∣ 5241 ∧ ¬ 9 ∣ 5241 := by
  norm_num [vsota]

/-- Primer 2, korak 2: 7326 ima vsoto števk 18.
trditev: MAT-OS-6/deljivost#primer-2-7326
besedilo: »$7 + 3 + 2 + 6 = 18$. $18$ je deljivo s $3$ in z $9$. Serija gre v obe vrsti škatel.« -/
theorem primer2_7326 :
    vsota 7326 = 7 + 3 + 2 + 6 ∧ 7 + 3 + 2 + 6 = 18 ∧ 3 ∣ 18 ∧ 9 ∣ 18 ∧ 3 ∣ 7326 ∧ 9 ∣ 7326 := by
  norm_num [vsota]

/-- Primer 2, korak 3: 4805 ima vsoto števk 17.
trditev: MAT-OS-6/deljivost#primer-2-4805
besedilo: »$4 + 8 + 0 + 5 = 17$. $17$ ni deljivo ne s $3$ ne z $9$.« -/
theorem primer2_4805 :
    vsota 4805 = 4 + 8 + 0 + 5 ∧ 4 + 8 + 0 + 5 = 17 ∧ ¬ 3 ∣ 17 ∧ ¬ 9 ∣ 17 ∧ ¬ 3 ∣ 4805 ∧ ¬ 9 ∣ 4805 := by
  norm_num [vsota]

/-- Primer 2, korak 4 (preizkus).
trditev: MAT-OS-6/deljivost#primer-2-preizkus
besedilo: »$9 \cdot 814 = 7\,326$, torej se deljenje $7\,326 : 9 = 814$ res izide.« -/
theorem primer2_preizkus : 9 * 814 = 7326 ∧ 7326 / 9 = 814 ∧ 7326 % 9 = 0 := by norm_num

/-- Primer 2, odgovor: s 3 sta deljivi 5241 in 7326, z 9 samo 7326.
trditev: MAT-OS-6/deljivost#primer-2-odgovor
besedilo: »v škatle po $3$ gresta prva in druga serija, v škatle po $9$ samo druga.« -/
theorem primer2_odgovor :
    ({5241, 7326, 4805} : Finset ℕ).filter (3 ∣ ·) = {5241, 7326} ∧
      ({5241, 7326, 4805} : Finset ℕ).filter (9 ∣ ·) = {7326} := by decide

/-- Primer 3, korak 1: število 47* = 470 + d ima vsoto števk 4 + 7 + d = 11 + d.
trditev: MAT-OS-6/deljivost#primer-3-vsota
besedilo: »Vsota znanih števk: $4 + 7 = 11$. Vsa vsota je $11 + *$.« -/
theorem primer3_vsota : 4 + 7 = 11 ∧ ∀ d : Fin 10, vsota (470 + d) = 11 + d := by
  refine ⟨by norm_num, fun d => ?_⟩
  fin_cases d <;> norm_num [vsota]

/-- Primer 3, korak 2: večkratniki števila 3 od 11 do 20 so 12, 15, 18; vsota 11 + d je največ 20.
trditev: MAT-OS-6/deljivost#primer-3-veckratniki
besedilo: »Večkratniki števila $3$ med $11$ in $20$ so $12$, $15$ in $18$. Večje vsote ne pridejo v poštev, ker je $*$ ena sama števka (največ $9$).« -/
theorem primer3_veckratniki :
    (Finset.Icc 11 20).filter (3 ∣ ·) = {12, 15, 18} ∧ ∀ d : Fin 10, (d : ℕ) ≤ 9 ∧ 11 + (d : ℕ) ≤ 20 :=
  ⟨by decide, fun d => by omega⟩

/-- Primer 3, korak 3: 47* je deljivo s 3 natanko za * = 1, 4, 7.
trditev: MAT-OS-6/deljivost#primer-3-kandidati
besedilo: »Zato je $*$ lahko $1$, $4$ ali $7$, saj $11 + 1 = 12$, $11 + 4 = 15$ in $11 + 7 = 18$.« -/
theorem primer3_kandidati :
    (∀ d : Fin 10, 3 ∣ 470 + (d : ℕ) ↔ d = 1 ∨ d = 4 ∨ d = 7) ∧ 11 + 1 = 12 ∧ 11 + 4 = 15 ∧ 11 + 7 = 18 := by
  decide

/-- Primer 3, korak 4: od 1, 4, 7 je soda samo 4.
trditev: MAT-OS-6/deljivost#primer-3-soda
besedilo: »Od števk $1$, $4$ in $7$ je soda samo $4$.« -/
theorem primer3_soda : ({1, 4, 7} : Finset ℕ).filter Even = {4} := by decide

/-- Primer 3, korak 5 (preizkus).
trditev: MAT-OS-6/deljivost#primer-3-preizkus
besedilo: »Preizkus: $3 \cdot 158 = 474$, torej je $474$ res deljivo s $3$.« -/
theorem primer3_preizkus : 3 * 158 = 474 ∧ 3 ∣ 474 := by norm_num

/-- Primer 3, odgovor: edino sodo število oblike 47*, deljivo s 3, je 474.
trditev: MAT-OS-6/deljivost#primer-3-odgovor
besedilo: »Odgovor: naročili so $474$ krofov.« -/
theorem primer3_odgovor (n : ℕ) : (n / 10 = 47 ∧ 3 ∣ n ∧ Even n) ↔ n = 474 := by
  rw [even_iff_two_dvd]; omega

/-- Primer 4, korak 1: število 3*5 = 305 + 10·d ima vsoto števk 3 + 5 + d = 8 + d.
trditev: MAT-OS-6/deljivost#primer-4-vsota
besedilo: »Vsota znanih števk: $3 + 5 = 8$. Vsa vsota je $8 + *$.« -/
theorem primer4_vsota : 3 + 5 = 8 ∧ ∀ d : Fin 10, vsota (305 + 10 * d) = 8 + d := by
  refine ⟨by norm_num, fun d => ?_⟩
  fin_cases d <;> norm_num [vsota]

/-- Primer 4, korak 2: večkratnika števila 9 od 8 naprej sta 9 in nato 18; 8 + * = 18 da * = 10, kar ni števka.
trditev: MAT-OS-6/deljivost#primer-4-veckratnik
besedilo: »Najbližji večkratnik števila $9$ je $9$; naslednji, $18$, bi zahteval $* = 10$, kar ni števka.« -/
theorem primer4_veckratnik :
    (Finset.Icc 8 18).filter (9 ∣ ·) = {9, 18} ∧ (∀ x : ℕ, 8 + x = 18 ↔ x = 10) ∧ ∀ d : Fin 10, (d : ℕ) ≠ 10 :=
  ⟨by decide, fun x => by omega, fun d => by omega⟩

/-- Primer 4, odgovor: 3*5 je deljivo z 9 natanko za * = 1; 315 : 9 = 35.
trditev: MAT-OS-6/deljivost#primer-4-odgovor
besedilo: »$* = 1$, ker je $8 + 1 = 9$. Kock je $315$ in $315 : 9 = 35$, saj je $9 \cdot 35 = 315$. V vsako skodelico gre $35$ kock.« -/
theorem primer4_odgovor :
    (∀ d : Fin 10, 9 ∣ 305 + 10 * (d : ℕ) ↔ d = 1) ∧ 8 + 1 = 9 ∧ 305 + 10 * 1 = 315 ∧ 315 / 9 = 35 ∧ 315 % 9 = 0 ∧
      9 * 35 = 315 := by decide

/-! ## Pogoste napake -/

/-- Napaka 1: 25 ima vsoto števk 7, ki ni deljiva s 5, 25 pa je deljivo s 5; pri 2, 5 in 10 odloča zadnja števka, ker so
desetice deljive.
trditev: MAT-OS-6/deljivost#napaka-25
besedilo: »Kdor pri $25$ sešteje $2 + 5 = 7$ in sklepa, da $25$ ni deljivo s $5$, se zmoti. Pri teh deliteljih šteje le zadnja števka, ker so desetice že deljive.« -/
theorem napaka_25 :
    vsota 25 = 2 + 5 ∧ 2 + 5 = 7 ∧ ¬ 5 ∣ 7 ∧ 5 ∣ 25 ∧
      ∀ b ∈ ({2, 5, 10} : Finset ℕ), ∀ t e : ℕ, b ∣ 10 * t ∧ (b ∣ 10 * t + e ↔ b ∣ e) := by
  refine ⟨by norm_num [vsota], by norm_num, by norm_num, by norm_num, fun b hb t e => ?_⟩
  simp only [Finset.mem_insert, Finset.mem_singleton] at hb
  rcases hb with rfl | rfl | rfl <;> constructor <;> omega

example := napaka_25.2.2.2.2 5 (by decide) 2 5

/-- Napaka 2: 1243 ima vsoto števk 10, ni deljivo s 3.
trditev: MAT-OS-6/deljivost#napaka-1243
besedilo: »Ni: vsota števk je $10$, ta ni deljiva s $3$.« -/
theorem napaka_1243 : 1243 % 10 = 3 ∧ vsota 1243 = 10 ∧ ¬ 3 ∣ 10 ∧ ¬ 3 ∣ 1243 := by norm_num [vsota]

/-- Napaka 3: 45 je deljivo s 5, z 10 ne.
trditev: MAT-OS-6/deljivost#napaka-45
besedilo: »$45$ se konča na $5$, zato je deljivo s $5$, z $10$ pa ne. Za $10$ mora biti zadnja števka $0$.« -/
theorem napaka_45 : 45 % 10 = 5 ∧ 5 ∣ 45 ∧ ¬ 10 ∣ 45 ∧ ∀ n : ℕ, 10 ∣ n ↔ n % 10 = 0 :=
  ⟨by norm_num, by norm_num, by norm_num, fun n => by omega⟩

/-- Napaka 5: 0 je sodo.
trditev: MAT-OS-6/deljivost#nic-je-sodo
besedilo: »Število $0$ je sodo, ker je $0 : 2 = 0$ brez ostanka.« -/
theorem nic_je_sodo : Even 0 ∧ 0 / 2 = 0 ∧ 0 % 2 = 0 := by decide

/-! ## Povzetek in Drugače -/

/-- Povzetek: soda števila so natanko deljiva z 2 in natanko tista z zadnjo števko 0, 2, 4, 6, 8; liha natanko tista z zadnjo
števko 1, 3, 5, 7, 9; 0 je sodo.
trditev: MAT-OS-6/deljivost#povzetek-soda-liha
besedilo: »Soda števila so deljiva z $2$ in se končajo na $0, 2, 4, 6, 8$; liha se končajo na $1, 3, 5, 7, 9$. Tudi $0$ je sodo.« -/
theorem povzetek_soda_liha :
    (∀ n : ℕ, (Even n ↔ 2 ∣ n) ∧ (Even n ↔ n % 10 ∈ ({0, 2, 4, 6, 8} : Finset ℕ)) ∧
      (Odd n ↔ n % 10 ∈ ({1, 3, 5, 7, 9} : Finset ℕ))) ∧ Even 0 := by
  refine ⟨fun n => ⟨even_iff_two_dvd, ?_⟩, by decide⟩
  rw [Nat.even_iff, Nat.odd_iff]
  simp only [Finset.mem_insert, Finset.mem_singleton]
  omega

/-- Povzetek: iz 9 sledi 3, iz 10 sledita 2 in 5; obratno ne vedno: 12 (3, ne 9), 2 (2, ne 10), 5 (5, ne 10).
trditev: MAT-OS-6/deljivost#povzetek-posledice
besedilo: »Deljivo z $9$ pomeni tudi deljivo s $3$; deljivo z $10$ pomeni tudi deljivo z $2$ in s $5$. Obratno ne velja vedno.« -/
theorem povzetek_posledice :
    (∀ n : ℕ, 9 ∣ n → 3 ∣ n) ∧ (∀ n : ℕ, 10 ∣ n → 2 ∣ n ∧ 5 ∣ n) ∧ (3 ∣ 12 ∧ ¬ 9 ∣ 12) ∧ (2 ∣ 2 ∧ ¬ 10 ∣ 2) ∧
      (5 ∣ 5 ∧ ¬ 10 ∣ 5) :=
  ⟨fun n h => by omega, fun n h => by omega, by norm_num, by norm_num, by norm_num⟩

example := And.intro (povzetek_posledice.1 18 (by norm_num)) (povzetek_posledice.2.1 20 (by norm_num))

/-- Na sliki: večkratniki 9, 18, …, 90 imajo vsoto števk 9.
trditev: MAT-OS-6/deljivost#veckratniki-9-do-90
besedilo: »Do $90$ je pri vseh vsota števk $9$.« -/
theorem veckratniki_9_do_90 : ∀ k : Fin 10, vsota (9 * (k + 1)) = 9 := by
  intro k
  fin_cases k <;> norm_num [vsota]

/-- Bolj natančno: vsako število je desetice + enice; 3478 = 3470 + 8, 3470 je deljivo z 10, 2 in 5, zato pri 3470 + e
odloča samo e (za 3478 je to števka 8).
trditev: MAT-OS-6/deljivost#desetice-in-enice
besedilo: »zato je deljiv z $2$, s $5$ in z $10$. Odloča samo še zadnja števka $8$.« -/
theorem desetice_in_enice :
    (∀ n : ℕ, n = 10 * (n / 10) + n % 10) ∧ 3478 = 3470 + 8 ∧ (∃ k, 3470 = 10 * k) ∧
      (2 ∣ 3470 ∧ 5 ∣ 3470 ∧ 10 ∣ 3470) ∧
      ∀ b ∈ ({2, 5, 10} : Finset ℕ), (∀ e : ℕ, b ∣ 3470 + e ↔ b ∣ e) ∧ (b ∣ 3478 ↔ b ∣ 8) := by
  refine ⟨fun n => by omega, by norm_num, ⟨347, by norm_num⟩, by norm_num, fun b hb => ?_⟩
  simp only [Finset.mem_insert, Finset.mem_singleton] at hb
  rcases hb with rfl | rfl | rfl <;> exact ⟨fun e => by omega, by norm_num⟩

example := (desetice_in_enice.2.2.2.2 2 (by decide)).1 8

/-- Bolj natančno: 10, 100, 1000 so za 1 večja od 9, 99, 999, ki so deljiva z 9 in s 3 (splošno 10ᵏ − 1).
trditev: MAT-OS-6/deljivost#devetice
besedilo: »Števila $10$, $100$, $1\,000$ so za $1$ večja od $9$, $99$, $999$, ki so vsa deljiva z $9$ (in s $3$).« -/
theorem devetice :
    (10 = 9 + 1 ∧ 100 = 99 + 1 ∧ 1000 = 999 + 1) ∧ (9 ∣ 9 ∧ 9 ∣ 99 ∧ 9 ∣ 999) ∧ (3 ∣ 9 ∧ 3 ∣ 99 ∧ 3 ∣ 999) ∧
      ∀ k : ℕ, 9 ∣ 10 ^ k - 1 :=
  ⟨by norm_num, by norm_num, by norm_num, fun k => by simpa using Nat.sub_dvd_pow_sub_pow 10 1 k⟩

/-- Bolj natančno, vrstica 1.
trditev: MAT-OS-6/deljivost#zapis-348
besedilo: »$$348 = 3 \cdot 100 + 4 \cdot 10 + 8$$« -/
theorem zapis_348 : 348 = 3 * 100 + 4 * 10 + 8 := by norm_num

/-- Bolj natančno, vrstica 2: 100 = 99 + 1, 10 = 9 + 1.
trditev: MAT-OS-6/deljivost#zapis-348-devetice
besedilo: »$$= 3 \cdot (99 + 1) + 4 \cdot (9 + 1) + 8$$« -/
theorem zapis_348_devetice :
    348 = 3 * (99 + 1) + 4 * (9 + 1) + 8 ∧
      3 * 100 + 4 * 10 + 8 = 3 * (99 + 1) + 4 * (9 + 1) + 8 := by norm_num

/-- Bolj natančno, vrstica 3, splošno za števke a, b, c: 100a + 10b + c = (99a + 9b) + (a + b + c), prvi del je deljiv
z 9, drugi je vsota števk.
trditev: MAT-OS-6/deljivost#razcep-na-vsoto-stevk
besedilo: »$$= \underbrace{3 \cdot 99 + 4 \cdot 9}_{\text{deljivo z } 9} + \underbrace{(3 + 4 + 8)}_{\text{vsota števk}}$$« -/
theorem razcep_na_vsoto_stevk :
    348 = 3 * 99 + 4 * 9 + (3 + 4 + 8) ∧ 9 ∣ 3 * 99 + 4 * 9 ∧ vsota 348 = 3 + 4 + 8 ∧
      ∀ a b c : ℕ, a * 100 + b * 10 + c = a * 99 + b * 9 + (a + b + c) ∧ 9 ∣ a * 99 + b * 9 := by
  refine ⟨by norm_num, by norm_num, by norm_num [vsota], fun a b c => ⟨?_, ?_⟩⟩ <;> omega

/-- Bolj natančno: 348 = 333 + 15; 333 = 297 + 36 je deljivo z 9 (in s 3), zato pri 333 + v odloča le v; vsota števk je 15: deljivo s 3 (348 : 3 = 116), z 9 ne.
trditev: MAT-OS-6/deljivost#sklep-348
besedilo: »Prvi del je $297 + 36 = 333$ in je deljiv z $9$. O deljivosti z $9$ (ali s $3$) zato odloča le vsota števk $3 + 4 + 8 = 15$. Ker je $15$ deljivo s $3$, z $9$ pa ne, je $348$ deljivo s $3$ ($348 : 3 = 116$), z $9$ pa ne.« -/
theorem sklep_348 :
    (3 * 99 = 297 ∧ 4 * 9 = 36 ∧ 297 + 36 = 333 ∧ 9 ∣ 333) ∧ 348 = 333 + (3 + 4 + 8) ∧
      (∀ v : ℕ, (9 ∣ 333 + v ↔ 9 ∣ v) ∧ (3 ∣ 333 + v ↔ 3 ∣ v)) ∧ 3 + 4 + 8 = 15 ∧
      ((9 ∣ 348 ↔ 9 ∣ 15) ∧ (3 ∣ 348 ↔ 3 ∣ 15)) ∧ 3 ∣ 15 ∧ ¬ 9 ∣ 15 ∧ 3 ∣ 348 ∧ 348 / 3 = 116 ∧ ¬ 9 ∣ 348 := by
  refine ⟨by norm_num, by norm_num, fun v => ⟨by omega, by omega⟩, ?_⟩
  norm_num

/-! ## Preveri se -/

/-- Kviz 1 (povratna informacija): 0 je sodo.
trditev: MAT-OS-6/deljivost#kviz-1-nic
besedilo: »$0 : 2 = 0$ brez ostanka, zato je $0$ sodo.« -/
theorem kviz1_nic : 0 / 2 = 0 ∧ 0 % 2 = 0 ∧ Even 0 := by decide

/-- Kviz 1: število, ki se konča na 0, je večkratnik 10; 10 je deljivo z 2 in s 5 (zato tudi število).
trditev: MAT-OS-6/deljivost#kviz-1
besedilo: »Če se število konča na $0$, je večkratnik števila $10$, $10$ pa je deljivo z $2$ in s $5$.« -/
theorem kviz1 (n : ℕ) (h : n % 10 = 0) : (∃ k, n = 10 * k) ∧ 2 ∣ 10 ∧ 5 ∣ 10 ∧ 2 ∣ n ∧ 5 ∣ n :=
  ⟨⟨n / 10, by omega⟩, by norm_num, by norm_num, by omega, by omega⟩

example := kviz1 570 (by norm_num)

/-- Kviz 2 (napačni odgovor 9): 529 ima vsoto 16.
trditev: MAT-OS-6/deljivost#kviz-2-devet
besedilo: »Vsota $5 + 2 + 9 = 16$ ni deljiva z $9$.« -/
theorem kviz2_devet : 5 + 2 + 9 = 16 ∧ ¬ 9 ∣ 16 ∧ ¬ 9 ∣ 529 := by norm_num

/-- Kviz 2 (napačni odgovor 5): 525 ima vsoto 12.
trditev: MAT-OS-6/deljivost#kviz-2-pet
besedilo: »Vsota $5 + 2 + 5 = 12$ je deljiva s $3$, z $9$ pa ne.« -/
theorem kviz2_pet : 5 + 2 + 5 = 12 ∧ 3 ∣ 12 ∧ ¬ 9 ∣ 12 ∧ ¬ 9 ∣ 525 := by norm_num

/-- Kviz 2: 52* je deljivo z 9 natanko za * = 2; 9·58 = 522.
trditev: MAT-OS-6/deljivost#kviz-2
besedilo: »Vsota znanih števk je $5 + 2 = 7$. Do $9$ manjkata $2$, zato je $* = 2$. Preizkus: $9 \cdot 58 = 522$.« -/
theorem kviz2 :
    5 + 2 = 7 ∧ 7 + 2 = 9 ∧ (∀ d : Fin 10, 9 ∣ 520 + (d : ℕ) ↔ d = 2) ∧ 9 * 58 = 522 := by decide

/-- Kviz 3 (povratna informacija): vsota števk števila 1243.
trditev: MAT-OS-6/deljivost#kviz-3-vsota
besedilo: »$1 + 2 + 4 + 3 = 10$, kar ni deljivo s $3$.« -/
theorem kviz3_vsota : vsota 1243 = 1 + 2 + 4 + 3 ∧ 1 + 2 + 4 + 3 = 10 ∧ ¬ 3 ∣ 10 := by norm_num [vsota]

/-- Kviz 3: 1243 ni deljivo s 3 (sklep iz vsote števk, pravilo za 3).
trditev: MAT-OS-6/deljivost#kviz-3
besedilo: »Za $3$ seštejemo vse števke: $1 + 2 + 4 + 3 = 10$.« -/
theorem kviz3 : vsota 1243 = 1 + 2 + 4 + 3 ∧ 1 + 2 + 4 + 3 = 10 ∧ ¬ 3 ∣ 10 ∧ (3 ∣ 1243 ↔ 3 ∣ vsota 1243) ∧ ¬ 3 ∣ 1243 :=
  ⟨by norm_num [vsota], by norm_num, by norm_num, pravilo_3.2.1 1243, by norm_num⟩

/-- Kviz 4: 2340 in 2345 sta deljivi s 5, z 10 samo 2340.
trditev: MAT-OS-6/deljivost#kviz-4
besedilo: »Obe se končata na $0$ ali $5$, zato sta deljivi s $5$. Za $10$ potrebuješ zadnjo števko $0$, kar ima le $2\,340$.« -/
theorem kviz4 :
    2340 % 10 = 0 ∧ 2345 % 10 = 5 ∧ 5 ∣ 2340 ∧ 5 ∣ 2345 ∧ 10 ∣ 2340 ∧ ¬ 10 ∣ 2345 := by norm_num

/-- Kviz 5: 135 ima vsoto števk 9, 135 : 9 = 15.
trditev: MAT-OS-6/deljivost#kviz-5
besedilo: »Vsota števk je $1 + 3 + 5 = 9$, zato je $135$ deljivo z $9$: $135 : 9 = 15$.« -/
theorem kviz5 : vsota 135 = 1 + 3 + 5 ∧ 1 + 3 + 5 = 9 ∧ 9 ∣ 135 ∧ 135 / 9 = 15 ∧ 135 % 9 = 0 := by
  norm_num [vsota]

end Evklid.Lekcije.MAT_OS_6.Deljivost
