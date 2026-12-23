/-
vir: content/lessons/MAT-OS-6/preproste-enacbe.md
sha256: 5975518dbe8d0fcbeea3e358dee69b4805ea894cafca8ebb222ce6e59d95e228
Model: neznanka je realno število (ℝ, zajema naravna in decimalna števila iz lekcije); »rešitev enačbe« je dokazana
kot `↔`, torej cela množica rešitev. Enote (takti, skladbe, €) so izpuščene, računa se s števili.
Ni v Leanu: opis enačbe, neznanke in znaka enakosti (definicije), risba tehtnice (dokazano je, da odvzem istega
števila na obeh straneh ohrani enakost), mamljiva misel »seštej« kot besedilo (dokazano je, da je napačna), simulacija kot orodje, vprašanja za premislek, naslovi in glave tabel,
ponujeni odgovori kvizov; vrstice preglednic poskusov (3·4 + 2 = 14 …) so zajete v izrekih `preizkusanje` in
`recept_preizkusanje`.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.PreprosteEnacbe

/-! ## Uvod -/

/-- Uvod: x : 4 = 8 natanko za x = 32; 32 je večje od 4 in 8.
trditev: MAT-OS-6/preproste-enacbe#kitice
besedilo: »Če z $x$ označimo število taktov, je to $x : 4 = 8$. Odgovor je $32$ taktov, ker je $32 : 4 = 8$.« -/
theorem kitice (x : ℝ) : (x / 4 = 8 ↔ x = 32) ∧ (32 / 4 : ℝ) = 8 ∧ (4 : ℝ) < 32 ∧ (8 : ℝ) < 32 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

/-! ## Razlaga -/

/-- Razlaga (mamljiva misel): »naredi, kar piše« da 5 + 12 = 17, a 17 ni rešitev enačbe x + 5 = 12.
trditev: MAT-OS-6/preproste-enacbe#mamljiva-misel
besedilo: »Misel »naredi, kar piše« je torej napačna.« -/
theorem mamljiva_misel : (5 + 12 : ℝ) = 17 ∧ (17 + 5 : ℝ) ≠ 12 := by norm_num

/-- Razlaga: 17 + 5 = 22 ≠ 12.
trditev: MAT-OS-6/preproste-enacbe#preveri-17
besedilo: »Namesto $x$ vstavi $17$: $17 + 5 = 22$. To ni $12$.« -/
theorem preveri_17 : (17 + 5 : ℝ) = 22 ∧ (22 : ℝ) ≠ 12 := by norm_num

/-- Razlaga (sklepanje): x + 5 = 12 natanko za x = 12 − 5 = 7; odvzem istega števila c na obeh straneh ohrani
enakost; seštevanje in odštevanje sta obratni, prav tako množenje in deljenje (c ≠ 0).
trditev: MAT-OS-6/preproste-enacbe#sklepanje
besedilo: »Če je nekdo prištel $5$ in dobil $12$, mu $5$ odvzemi: $x = 12 - 5 = 7$. Na tehtnici z obeh strani odvzameš $5$ kroglic in ravnovesje ostane. Tako uporabiš **obratno računsko operacijo**: seštevanje in odštevanje sta obratni, prav tako množenje in deljenje.« -/
theorem sklepanje (x a b c : ℝ) (hc : c ≠ 0) :
    (x + 5 = 12 ↔ x = 12 - 5) ∧ (12 - 5 : ℝ) = 7 ∧ (a = b ↔ a - c = b - c) ∧ a + c - c = a ∧ a - c + c = a ∧
      a * c / c = a ∧ a / c * c = a :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, (sub_left_inj).symm, add_sub_cancel_right a c,
    sub_add_cancel a c, mul_div_cancel_right₀ a hc, div_mul_cancel₀ a hc⟩

example := sklepanje 7 (7 + 5) 12 5 (by norm_num)

/-- Tabela, plus: x + a = b natanko za x = b − a; x + 5 = 12 da x = 7.
trditev: MAT-OS-6/preproste-enacbe#tabela-plus
besedilo: »| $+$ | $-$ | $x + 5 = 12$, $x = 12 - 5 = 7$ |« -/
theorem tabela_plus (x a b : ℝ) : (x + a = b ↔ x = b - a) ∧ (x + 5 = 12 ↔ x = 7) ∧ (12 - 5 : ℝ) = 7 :=
  ⟨eq_sub_iff_add_eq.symm, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Tabela, minus: x − a = b natanko za x = b + a; x − 4 = 9 da x = 13.
trditev: MAT-OS-6/preproste-enacbe#tabela-minus
besedilo: »| $-$ | $+$ | $x - 4 = 9$, $x = 9 + 4 = 13$ |« -/
theorem tabela_minus (x a b : ℝ) : (x - a = b ↔ x = b + a) ∧ (x - 4 = 9 ↔ x = 13) ∧ (9 + 4 : ℝ) = 13 :=
  ⟨sub_eq_iff_eq_add, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Tabela, krat: a·x = b natanko za x = b : a (a ≠ 0); 3·x = 18 da x = 6.
trditev: MAT-OS-6/preproste-enacbe#tabela-krat
besedilo: »| $\cdot$ | $:$ | $3 \cdot x = 18$, $x = 18 : 3 = 6$ |« -/
theorem tabela_krat (x a b : ℝ) (ha : a ≠ 0) :
    (a * x = b ↔ x = b / a) ∧ (3 * x = 18 ↔ x = 6) ∧ (18 / 3 : ℝ) = 6 :=
  ⟨by rw [eq_div_iff ha, mul_comm], ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

example := tabela_krat 6 3 18 (by norm_num)

/-- Tabela, deljeno: x : a = b natanko za x = b·a (a ≠ 0); x : 4 = 8 da x = 32.
trditev: MAT-OS-6/preproste-enacbe#tabela-deljeno
besedilo: »| $:$ | $\cdot$ | $x : 4 = 8$, $x = 8 \cdot 4 = 32$ |« -/
theorem tabela_deljeno (x a b : ℝ) (ha : a ≠ 0) :
    (x / a = b ↔ x = b * a) ∧ (x / 4 = 8 ↔ x = 32) ∧ (8 * 4 : ℝ) = 32 :=
  ⟨div_eq_iff ha, (kitice x).1, by norm_num⟩

example := tabela_deljeno 32 4 8 (by norm_num)

/-- Razlaga (premisli): rešitev enačbe x − 4 = 9 je 13, večja od 9.
trditev: MAT-OS-6/preproste-enacbe#vecja-od-9
besedilo: »Večja. Od neznanega števila smo vzeli $4$ in ostalo jih je še $9$, torej jih je bilo prej več: $x = 9 + 4 = 13$.« -/
theorem vecja_od_9 (x : ℝ) : (x - 4 = 9 ↔ x = 9 + 4) ∧ (9 + 4 : ℝ) = 13 ∧ (9 : ℝ) < 13 :=
  ⟨sub_eq_iff_eq_add, by norm_num, by norm_num⟩

/-- Razlaga (preizkus): pri x = 7 je leva stran 7 + 5 = 12, enaka desni; 17 ni rešitev.
trditev: MAT-OS-6/preproste-enacbe#preizkus
besedilo: »Pri $x = 7$: leva stran $7 + 5 = 12$, desna stran $12$. Enaki sta, rešitev je prava. Prav preizkus je razkril, da $17$ ni rešitev.« -/
theorem preizkus : (7 + 5 : ℝ) = 12 ∧ (17 + 5 : ℝ) ≠ 12 := by norm_num

/-- Razlaga (preizkušanje): 3·x + 2 pri 4, 5, 6 da 14, 17, 20; edina rešitev enačbe 3·x + 2 = 20 je 6; premajhna leva
stran pomeni premajhen x, prevelika prevelik x.
trditev: MAT-OS-6/preproste-enacbe#preizkusanje
besedilo: »Rešitev je $x = 6$. Pametno preizkušanje ne ugiba na slepo. Iz vsakega poskusa razbereš, v katero smer naprej.« -/
theorem preizkusanje (x : ℝ) :
    (3 * 4 + 2 : ℝ) = 14 ∧ (3 * 5 + 2 : ℝ) = 17 ∧ (3 * 6 + 2 : ℝ) = 20 ∧ (3 * x + 2 = 20 ↔ x = 6) ∧
      (3 * x + 2 < 20 ↔ x < 6) ∧ (20 < 3 * x + 2 ↔ 6 < x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Razlaga (premisli): 3·4 + 2 = 14 < 20; leva stran 3·x + 2 z x strogo narašča.
trditev: MAT-OS-6/preproste-enacbe#leva-stran-raste
besedilo: »Leva stran ($14$) je premajhna, z večjim $x$ pa leva stran raste, ker $3 \cdot x$ postane večje.« -/
theorem leva_stran_raste : (3 * 4 + 2 : ℝ) = 14 ∧ (14 : ℝ) < 20 ∧ StrictMono (fun x : ℝ => 3 * x) ∧
    StrictMono (fun x : ℝ => 3 * x + 2) := by
  refine ⟨by norm_num, by norm_num, fun x y h => ?_, fun x y h => ?_⟩ <;> dsimp only <;> linarith

/-- Razlaga (simulacija): 2·x + 3 = 11 ostane enakovredna, če z obeh strani odvzamemo 1 (ali katerikoli c); rešitev je 4;
če odvzamemo le z ene strani, pri x = 4 enakosti ni več.
trditev: MAT-OS-6/preproste-enacbe#tehtnica
besedilo: »Nato z obeh strani odvzemi po $1$ in opazuj, da tehtnica ostane v ravnovesju.« -/
theorem tehtnica (x c : ℝ) : (2 * x + 3 = 11 ↔ 2 * x + 3 - 1 = 11 - 1) ∧ (2 * x + 3 = 11 ↔ 2 * x + 3 - c = 11 - c) ∧
    (2 * x + 3 = 11 ↔ x = 4) ∧ (2 * 4 + 3 - 1 : ℝ) ≠ 11 := by
  refine ⟨(sub_left_inj).symm, (sub_left_inj).symm, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1 (formula): x + a = s natanko za x = s − a.
trditev: MAT-OS-6/preproste-enacbe#neznani-sestevanec
besedilo: »neznani seštevanec = vsota $-$ znani seštevanec« -/
theorem neznani_sestevanec (x a s : ℝ) : x + a = s ↔ x = s - a := eq_sub_iff_add_eq.symm

/-- Primer 1, korak 1.
trditev: MAT-OS-6/preproste-enacbe#primer-1-korak-1
besedilo: »Neznanemu številu je bilo prišteto $5$, zato gremo nazaj z odštevanjem: $x = 17 - 5 = 12$.« -/
theorem primer1_korak1 (x : ℝ) : (x + 5 = 17 ↔ x = 17 - 5) ∧ (17 - 5 : ℝ) = 12 :=
  ⟨neznani_sestevanec x 5 17, by norm_num⟩

/-- Primer 1, preizkus.
trditev: MAT-OS-6/preproste-enacbe#primer-1-preizkus
besedilo: »2. Preizkus: $12 + 5 = 17$, drži.« -/
theorem primer1_preizkus : (12 + 5 : ℝ) = 17 := by norm_num

/-- Primer 1: x + 5 = 17 natanko za x = 12.
trditev: MAT-OS-6/preproste-enacbe#primer-1
besedilo: »Odgovor: Maja je imela na začetku $12$ skladb.« -/
theorem primer1 (x : ℝ) : x + 5 = 17 ↔ x = 12 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primera 2 in 4 (formula): a·x = z natanko za x = z : a (a ≠ 0).
trditev: MAT-OS-6/preproste-enacbe#neznani-faktor
besedilo: »neznani faktor = zmnožek $:$ znani faktor« -/
theorem neznani_faktor (x a z : ℝ) (ha : a ≠ 0) : a * x = z ↔ x = z / a := by rw [eq_div_iff ha, mul_comm]

example := neznani_faktor 24 4 96 (by norm_num)

/-- Primer 2, korak 1.
trditev: MAT-OS-6/preproste-enacbe#primer-2-korak-1
besedilo: »Število taktov je bilo pomnoženo s $4$, zato gremo nazaj z deljenjem: $x = 96 : 4 = 24$.« -/
theorem primer2_korak1 (x : ℝ) : (4 * x = 96 ↔ x = 96 / 4) ∧ (96 / 4 : ℝ) = 24 :=
  ⟨neznani_faktor x 4 96 (by norm_num), by norm_num⟩

/-- Primer 2, preizkus.
trditev: MAT-OS-6/preproste-enacbe#primer-2-preizkus
besedilo: »2. Preizkus: $4 \cdot 24 = 96$, drži.« -/
theorem primer2_preizkus : (4 * 24 : ℝ) = 96 := by norm_num

/-- Primer 2: 4·x = 96 natanko za x = 24.
trditev: MAT-OS-6/preproste-enacbe#primer-2
besedilo: »Odgovor: skladba ima $24$ taktov.« -/
theorem primer2 (x : ℝ) : 4 * x = 96 ↔ x = 24 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3 (formula): 2·x + 3 = 27 ↔ 2·x = 27 − 3 ↔ x = (27 − 3) : 2.
trditev: MAT-OS-6/preproste-enacbe#primer-3-nazaj
besedilo: »sklepanje nazaj: najprej $-3$, nato $:2$« -/
theorem primer3_nazaj (x : ℝ) : (2 * x + 3 = 27 ↔ 2 * x = 27 - 3) ∧ (2 * x = 27 - 3 ↔ x = (27 - 3) / 2) :=
  ⟨neznani_sestevanec (2 * x) 3 27, neznani_faktor x 2 (27 - 3) (by norm_num)⟩

/-- Primer 3, korak 1: 2·10 + 3 = 23 < 27; vsaka rešitev je večja od 10.
trditev: MAT-OS-6/preproste-enacbe#primer-3-korak-1
besedilo: »Preizkusimo okroglo število $10$: $2 \cdot 10 + 3 = 23$. Premalo, zato večje.« -/
theorem primer3_korak1 : (2 * 10 + 3 : ℝ) = 23 ∧ (23 : ℝ) < 27 ∧ ∀ x : ℝ, 2 * x + 3 = 27 → 10 < x :=
  ⟨by norm_num, by norm_num, fun x h => by linarith⟩

example := primer3_korak1.2.2 12 (by norm_num)

/-- Primer 3, korak 2.
trditev: MAT-OS-6/preproste-enacbe#primer-3-korak-2
besedilo: »$x = 11$: $2 \cdot 11 + 3 = 25$. Še vedno premalo.« -/
theorem primer3_korak2 : (2 * 11 + 3 : ℝ) = 25 ∧ (25 : ℝ) < 27 := by norm_num

/-- Primer 3, korak 3.
trditev: MAT-OS-6/preproste-enacbe#primer-3-korak-3
besedilo: »$x = 12$: $2 \cdot 12 + 3 = 27$. Drži.« -/
theorem primer3_korak3 : (2 * 12 + 3 : ℝ) = 27 := by norm_num

/-- Primer 3, korak 4.
trditev: MAT-OS-6/preproste-enacbe#primer-3-korak-4
besedilo: »brez rezervacije je $27 - 3 = 24\,\text{€}$ za dve vstopnici, ena pa $24 : 2 = 12\,\text{€}$.« -/
theorem primer3_korak4 : (27 - 3 : ℝ) = 24 ∧ (24 / 2 : ℝ) = 12 := by norm_num

/-- Primer 3: 2·x + 3 = 27 natanko za x = 12.
trditev: MAT-OS-6/preproste-enacbe#primer-3
besedilo: »Odgovor: ena vstopnica stane $12\,\text{€}$.« -/
theorem primer3 (x : ℝ) : 2 * x + 3 = 27 ↔ x = 12 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 4: 6·2 = 12 > 10,8, zato je cena manjša od 2; 6·x = 10,8 natanko za x = 10,8 : 6 = 1,8; preizkus 6·1,8 = 10,8.
trditev: MAT-OS-6/preproste-enacbe#primer-4
besedilo: »Natančno: $x = 10{,}8 : 6 = 1{,}8$« -/
theorem primer4 (x : ℝ) : (6 * 2 : ℝ) = 12 ∧ (12 : ℝ) > 10.8 ∧ (6 * x = 10.8 ↔ x = 10.8 / 6) ∧
    (10.8 / 6 : ℝ) = 1.8 ∧ (1.8 : ℝ) < 2 ∧ (6 * 1.8 : ℝ) = 10.8 :=
  ⟨by norm_num, by norm_num, neznani_faktor x 6 10.8 (by norm_num), by norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: x + 5 = 12 ima rešitev 12 − 5 = 7, ne 17.
trditev: MAT-OS-6/preproste-enacbe#napaka-kar-pise
besedilo: »Pojdi nazaj z obratno operacijo: $12 - 5 = 7$.« -/
theorem napaka_kar_pise (x : ℝ) : (x + 5 = 12 ↔ x = 7) ∧ (12 - 5 : ℝ) = 7 ∧ (17 + 5 : ℝ) ≠ 12 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Pogoste napake 2: 9 − 4 = 5 ni rešitev enačbe x − 4 = 9, rešitev je 9 + 4 = 13.
trditev: MAT-OS-6/preproste-enacbe#napaka-minus
besedilo: »učenec računa $9 - 4 = 5$. Toda od $x$ smo vzeli $4$ in ostalo je $9$, torej je bil $x$ večji: $9 + 4 = 13$.« -/
theorem napaka_minus (x : ℝ) : (9 - 4 : ℝ) = 5 ∧ (5 - 4 : ℝ) ≠ 9 ∧ (x - 4 = 9 ↔ x = 9 + 4) ∧ (9 + 4 : ℝ) = 13 ∧
    (9 : ℝ) < 13 :=
  ⟨by norm_num, by norm_num, sub_eq_iff_eq_add, by norm_num, by norm_num⟩

/-- Pogoste napake 3: 8 : 4 = 2 ni rešitev enačbe x : 4 = 8 (2 : 4 ≠ 8), rešitev je 8·4 = 32.
trditev: MAT-OS-6/preproste-enacbe#napaka-deljenje
besedilo: »učenec računa $8 : 4 = 2$. Preizkus $2 : 4$ ni $8$. Pravilno: $x = 8 \cdot 4 = 32$.« -/
theorem napaka_deljenje (x : ℝ) : (8 / 4 : ℝ) = 2 ∧ (2 / 4 : ℝ) ≠ 8 ∧ (x / 4 = 8 ↔ x = 8 * 4) ∧ (8 * 4 : ℝ) = 32 :=
  ⟨by norm_num, by norm_num, div_eq_iff (by norm_num), by norm_num⟩

/-- Pogoste napake 4: 5·x + 8 = 43 ↔ 5·x = 35 ↔ x = 7; 35 ni rešitev.
trditev: MAT-OS-6/preproste-enacbe#napaka-pol-poti
besedilo: »učenec odšteje $8$ in zapiše $x = 35$. To je šele $5 \cdot x$. Treba je še deliti s $5$: $x = 7$.« -/
theorem napaka_pol_poti (x : ℝ) : (5 * x + 8 = 43 ↔ 5 * x = 35) ∧ (5 * x = 35 ↔ x = 35 / 5) ∧ (35 / 5 : ℝ) = 7 ∧
    (5 * 35 + 8 : ℝ) ≠ 43 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, neznani_faktor x 5 35 (by norm_num), by norm_num, by norm_num⟩

/-- Pogoste napake 5: 17 ni rešitev enačbe x + 5 = 17 (preizkus da 22), rešitev je 12.
trditev: MAT-OS-6/preproste-enacbe#napaka-desna-stran
besedilo: »Rešitev je število, ki ga vstaviš za $x$. Vedno naredi preizkus.« -/
theorem napaka_desna_stran (x : ℝ) : (17 + 5 : ℝ) ≠ 17 ∧ (12 + 5 : ℝ) = 17 ∧ (x + 5 = 17 ↔ x = 12) :=
  ⟨by norm_num, by norm_num, primer1 x⟩

/-! ## Povzetek -/

/-- Povzetek: x − a = b ↔ x = b + a in x : a = b ↔ x = b·a (a ≠ 0); za pozitivna a, b je b + a > b, pri deljenju je
b·a > b natanko tedaj, ko je a > 1.
trditev: MAT-OS-6/preproste-enacbe#povzetek-minus-deljeno
besedilo: »Pri $x - a = b$ je $x = b + a$, pri $x : a = b$ je $x = b \cdot a$. Če so števila večja od $0$, je rešitev tu večja od $b$ (pri deljenju le, če je $a$ večji od $1$).« -/
theorem povzetek_minus_deljeno (x a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (x - a = b ↔ x = b + a) ∧ (x / a = b ↔ x = b * a) ∧ (x - a = b → b < x) ∧ (x / a = b → (b < x ↔ 1 < a)) := by
  refine ⟨sub_eq_iff_eq_add, div_eq_iff ha.ne', fun h => by linarith, fun h => ?_⟩
  rw [(div_eq_iff ha.ne').mp h]
  constructor <;> intro h2 <;> nlinarith

example := (povzetek_minus_deljeno 13 4 9 (by norm_num) (by norm_num)).2.2.1 (by norm_num)
example := (povzetek_minus_deljeno 32 4 8 (by norm_num) (by norm_num)).2.2.2 (by norm_num)

/-- Povzetek: a·x + b = c ↔ a·x = c − b ↔ x = (c − b) : a (a ≠ 0); 2·x + 3 = 27 da x = 12.
trditev: MAT-OS-6/preproste-enacbe#povzetek-dve-operaciji
besedilo: »Pri dveh operacijah ($2 \cdot x + 3 = 27$) gremo nazaj v obratnem vrstnem redu: najprej $-3$, nato $:2$.« -/
theorem povzetek_dve_operaciji (x a b c : ℝ) (ha : a ≠ 0) :
    (a * x + b = c ↔ a * x = c - b) ∧ (a * x = c - b ↔ x = (c - b) / a) ∧
      (2 * x + 3 = 27 ↔ x = (27 - 3) / 2) ∧ ((27 - 3) / 2 : ℝ) = 12 :=
  ⟨neznani_sestevanec (a * x) b c, neznani_faktor x a (c - b) ha,
    (primer3_nazaj x).1.trans (primer3_nazaj x).2, by norm_num⟩

example := povzetek_dve_operaciji 12 2 3 27 (by norm_num)

/-! ## Drugače -/

/-- Kot zgodba: y : 3 = 4 natanko za y = 4·3 = 12.
trditev: MAT-OS-6/preproste-enacbe#zgodba-deljenje
besedilo: »Na koncu je delil s $3$ in dobil $4$. Pred deljenjem je bilo torej $4 \cdot 3 = 12$.« -/
theorem zgodba_deljenje (y : ℝ) : (y / 3 = 4 ↔ y = 4 * 3) ∧ (4 * 3 : ℝ) = 12 :=
  ⟨div_eq_iff (by norm_num), by norm_num⟩

/-- Kot zgodba: x − 5 = 12 natanko za x = 12 + 5 = 17.
trditev: MAT-OS-6/preproste-enacbe#zgodba-odstevanje
besedilo: »Pred tem je odštel $5$. Preden je odštel, je bilo $12 + 5 = 17$.« -/
theorem zgodba_odstevanje (x : ℝ) : (x - 5 = 12 ↔ x = 12 + 5) ∧ (12 + 5 : ℝ) = 17 :=
  ⟨sub_eq_iff_eq_add, by norm_num⟩

/-- Kot zgodba: (x − 5) : 3 = 4 natanko za x = 17; naprej 17 − 5 = 12, 12 : 3 = 4.
trditev: MAT-OS-6/preproste-enacbe#zgodba
besedilo: »Tim si je zamislil $17$. Preveri naprej: $17 - 5 = 12$, $12 : 3 = 4$. Zgodba se ujema.« -/
theorem zgodba (x : ℝ) : ((x - 5) / 3 = 4 ↔ x = 17) ∧ (17 - 5 : ℝ) = 12 ∧ (12 / 3 : ℝ) = 4 :=
  ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num⟩

/-- Korak za korakom, korak 3: x − 6 = 10 natanko za x = 10 + 6 = 16.
trditev: MAT-OS-6/preproste-enacbe#recept-korak-3
besedilo: »| 3 | uporabi jo na desni strani | $10 + 6 = 16$ |« -/
theorem recept_korak3 (x : ℝ) : (x - 6 = 10 ↔ x = 10 + 6) ∧ (10 + 6 : ℝ) = 16 :=
  ⟨sub_eq_iff_eq_add, by norm_num⟩

/-- Korak za korakom, korak 4 (preizkus).
trditev: MAT-OS-6/preproste-enacbe#recept-korak-4
besedilo: »| 4 | preizkus | $16 - 6 = 10$, drži |« -/
theorem recept_korak4 : (16 - 6 : ℝ) = 10 := by norm_num

/-- Korak za korakom (preizkušanje): 3·5 = 15, 3·6 = 18, 3·7 = 21, 3·8 = 24 > 21; edina rešitev 3·x = 21 je 7, večji x dajo
preveč.
trditev: MAT-OS-6/preproste-enacbe#recept-preizkusanje
besedilo: »Rešitev je $x = 7$. Števila $8$ ni treba preizkusiti: dalo bi $24$, kar je že preveč.« -/
theorem recept_preizkusanje (x : ℝ) : (3 * 5 : ℝ) = 15 ∧ (3 * 6 : ℝ) = 18 ∧ (3 * 7 : ℝ) = 21 ∧ (3 * x = 21 ↔ x = 7) ∧
    (3 * 8 : ℝ) = 24 ∧ (21 : ℝ) < 24 ∧ (21 < 3 * x ↔ 7 < x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num,
    by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-! ## Preveri se -/

/-- Kviz 1: 22 + 5 = 27 ≠ 17, zato 22 ni rešitev enačbe x + 5 = 17.
trditev: MAT-OS-6/preproste-enacbe#kviz-1-sestel
besedilo: »Preizkus $22 + 5 = 27$ pokaže, da to ni rešitev.« -/
theorem kviz1_sestel : (22 + 5 : ℝ) = 27 ∧ (22 + 5 : ℝ) ≠ 17 := by norm_num

/-- Kviz 1: edina rešitev enačbe x + 5 = 17 je 12, 12 + 5 = 17.
trditev: MAT-OS-6/preproste-enacbe#kviz-1
besedilo: »Rešitev je število, pri katerem obe strani dasta isto: $12 + 5 = 17$.« -/
theorem kviz1 (x : ℝ) : (x + 5 = 17 ↔ x = 12) ∧ (12 + 5 : ℝ) = 17 := ⟨primer1 x, by norm_num⟩

/-- Kviz 2: »narediti, kar piše« da 10 − 6 = 4 (B), 10 : 2 = 5 (C), 10 + 6 = 16 (A), 10·5 = 50 (D), od tod vrstni red B, C, A, D.
trditev: MAT-OS-6/preproste-enacbe#kviz-2-kar-pise
besedilo: »Tako dobiš, če narediš, kar piše ($10 - 6$, $10 : 2$, $10 + 6$, $10 \cdot 5$).« -/
theorem kviz2_kar_pise : (10 - 6 : ℝ) = 4 ∧ (10 / 2 : ℝ) = 5 ∧ (10 + 6 : ℝ) = 16 ∧ (10 * 5 : ℝ) = 50 ∧
    (10 - 6 : ℝ) < 10 / 2 ∧ (10 / 2 : ℝ) < 10 + 6 ∧ (10 + 6 : ℝ) < 10 * 5 := by norm_num

/-- Kviz 2: rešitve D 2, A 4, B 16, C 20 (vsaka edina), torej je C, B, A, D padajoč vrstni red.
trditev: MAT-OS-6/preproste-enacbe#kviz-2-padajoce
besedilo: »To je vrstni red od največje do najmanjše. Rešitve so D $2$, A $4$, B $16$, C $20$.« -/
theorem kviz2_padajoce (x : ℝ) : (5 * x = 10 ↔ x = 2) ∧ (x + 6 = 10 ↔ x = 4) ∧ (x - 6 = 10 ↔ x = 16) ∧
    (x / 2 = 10 ↔ x = 20) ∧ [20, 16, 4, (2 : ℝ)].Pairwise (· > ·) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Kviz 2: rešitev D je 10 : 5 = 2 < 4.
trditev: MAT-OS-6/preproste-enacbe#kviz-2-d
besedilo: »Pri D je rešitev $10 : 5 = 2$, kar je manj kot $4$ pri A.« -/
theorem kviz2_d (x : ℝ) : (5 * x = 10 ↔ x = 10 / 5) ∧ (10 / 5 : ℝ) = 2 ∧ (2 : ℝ) < 4 ∧ (x + 6 = 10 ↔ x = 4) :=
  ⟨neznani_faktor x 5 10 (by norm_num), by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Kviz 2: rešitve po vrsti D, A, B, C: 2 < 4 < 16 < 20.
trditev: MAT-OS-6/preproste-enacbe#kviz-2
besedilo: »Rešitve: D $x = 10 : 5 = 2$, A $x = 10 - 6 = 4$, B $x = 10 + 6 = 16$, C $x = 10 \cdot 2 = 20$.« -/
theorem kviz2 (x : ℝ) : (5 * x = 10 ↔ x = 10 / 5) ∧ (10 / 5 : ℝ) = 2 ∧ (x + 6 = 10 ↔ x = 10 - 6) ∧
    (10 - 6 : ℝ) = 4 ∧ (x - 6 = 10 ↔ x = 10 + 6) ∧ (10 + 6 : ℝ) = 16 ∧ (x / 2 = 10 ↔ x = 10 * 2) ∧
    (10 * 2 : ℝ) = 20 ∧ [2, 4, 16, (20 : ℝ)].Pairwise (· < ·) :=
  ⟨neznani_faktor x 5 10 (by norm_num), by norm_num, neznani_sestevanec x 6 10, by norm_num, sub_eq_iff_eq_add,
    by norm_num, div_eq_iff (by norm_num), by norm_num, by norm_num⟩

/-- Kviz 3: večja vsota pri istem seštevancu da večji x.
trditev: MAT-OS-6/preproste-enacbe#kviz-3-vecja-vsota
besedilo: »Večja vsota pri istem seštevancu $3$ pomeni večji $x$, ne manjšega.« -/
theorem kviz3_vecja_vsota (x y : ℝ) : x + 3 < y + 3 ↔ x < y := add_lt_add_iff_right 3

/-- Kviz 3: rešitev je odvisna od desne strani: 10 − 3 = 7, 12 − 3 = 9.
trditev: MAT-OS-6/preproste-enacbe#kviz-3-desna
besedilo: »Rešitev je odvisna od desne strani: $10 - 3 = 7$, a $12 - 3 = 9$.« -/
theorem kviz3_desna (x b : ℝ) : (x + 3 = b ↔ x = b - 3) ∧ (10 - 3 : ℝ) = 7 ∧ (12 - 3 : ℝ) = 9 ∧ (7 : ℝ) ≠ 9 :=
  ⟨neznani_sestevanec x 3 b, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 3: če je x rešitev x + a = b in y rešitev y + a = b + d, je y = x + d; pri 3, 10 in 12: 7 in 9, razlika 2.
trditev: MAT-OS-6/preproste-enacbe#kviz-3
besedilo: »Prej $x = 10 - 3 = 7$, zdaj $x = 12 - 3 = 9$. Rešitev se poveča za toliko kot desna stran.« -/
theorem kviz3 (x y a b d : ℝ) (hx : x + a = b) (hy : y + a = b + d) :
    y = x + d ∧ (10 - 3 : ℝ) = 7 ∧ (12 - 3 : ℝ) = 9 ∧ (9 - 7 : ℝ) = 12 - 10 :=
  ⟨by linarith, by norm_num, by norm_num, by norm_num⟩

example := kviz3 7 9 3 10 2 (by norm_num) (by norm_num)

/-- Kviz 4: 7 : 3 je približno 2,3 (napaka manj kot 0,05), preizkus 2,3 : 3 pa ni 7.
trditev: MAT-OS-6/preproste-enacbe#kviz-4-kar-pise
besedilo: »To je $7 : 3$. Naredil si, kar piše; preizkus $2{,}3 : 3$ ni $7$.« -/
theorem kviz4_kar_pise : |(7 / 3 : ℝ) - 2.3| < 0.05 ∧ (2.3 / 3 : ℝ) ≠ 7 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num⟩

/-- Kviz 4: x : 3 = 7 natanko za x = 7·3 = 21; preizkus 21 : 3 = 7.
trditev: MAT-OS-6/preproste-enacbe#kviz-4
besedilo: »$x = 7 \cdot 3 = 21$. Preizkus: $21 : 3 = 7$.« -/
theorem kviz4 (x : ℝ) : (x / 3 = 7 ↔ x = 7 * 3) ∧ (7 * 3 : ℝ) = 21 ∧ (21 / 3 : ℝ) = 7 :=
  ⟨div_eq_iff (by norm_num), by norm_num, by norm_num⟩

/-- Kviz 5: 43 − 8 = 35 je cena petih ur, 35 : 5 ena.
trditev: MAT-OS-6/preproste-enacbe#kviz-5-pet-ur
besedilo: »To je šele cena petih ur ($43 - 8$). Deliti moraš še s $5$.« -/
theorem kviz5_pet_ur (x : ℝ) : (5 * x + 8 = 43 ↔ 5 * x = 43 - 8) ∧ (43 - 8 : ℝ) = 35 ∧
    (5 * x = 35 ↔ x = 35 / 5) :=
  ⟨neznani_sestevanec (5 * x) 8 43, by norm_num, neznani_faktor x 5 35 (by norm_num)⟩

/-- Kviz 5: 43 + 8 = 51, 51 : 5 = 10,2 ni rešitev.
trditev: MAT-OS-6/preproste-enacbe#kviz-5-pristel
besedilo: »Vpisnino si prištel ($43 + 8 = 51$). Vpisnina je bila prišteta, zato jo odštej.« -/
theorem kviz5_pristel : (43 + 8 : ℝ) = 51 ∧ (51 / 5 : ℝ) = 10.2 ∧ (5 * 10.2 + 8 : ℝ) ≠ 43 := by norm_num

/-- Kviz 5: 43 : 5 = 8,6 ni rešitev; najprej −8, nato :5.
trditev: MAT-OS-6/preproste-enacbe#kviz-5-brez-vpisnine
besedilo: »To je $43 : 5$, kot da vpisnine ni. Najprej odštej $8$, nato deli s $5$.« -/
theorem kviz5_brez_vpisnine (x : ℝ) : (43 / 5 : ℝ) = 8.6 ∧ (5 * 8.6 + 8 : ℝ) ≠ 43 ∧
    (5 * x + 8 = 43 ↔ x = (43 - 8) / 5) :=
  ⟨by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Kviz 5: 5·x + 8 = 43 ↔ 5·x = 43 − 8 = 35 ↔ x = 35 : 5 = 7; preizkus 5·7 + 8 = 43.
trditev: MAT-OS-6/preproste-enacbe#kviz-5
besedilo: »$5 \cdot x = 43 - 8 = 35$, $x = 35 : 5 = 7$. Preizkus: $5 \cdot 7 + 8 = 43$.« -/
theorem kviz5 (x : ℝ) : (5 * x + 8 = 43 ↔ 5 * x = 43 - 8) ∧ (43 - 8 : ℝ) = 35 ∧ (5 * x + 8 = 43 ↔ x = 35 / 5) ∧
    (35 / 5 : ℝ) = 7 ∧ (5 * 7 + 8 : ℝ) = 43 :=
  ⟨neznani_sestevanec (5 * x) 8 43, by norm_num, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num,
    by norm_num⟩

end Evklid.Lekcije.MAT_OS_6.PreprosteEnacbe
