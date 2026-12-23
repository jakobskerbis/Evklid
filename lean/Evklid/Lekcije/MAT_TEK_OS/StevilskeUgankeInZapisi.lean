/-
vir: content/lessons/MAT-TEK-OS/stevilske-uganke-in-zapisi.md
sha256: afeb3dac0f01d7c27a1abb86552cb97a6d00da2c58675ec2b5836c8ef97317bb
Model: zapis s števkami je `Nat.ofDigits 10` (seznam števk od enic naprej): `st2 a b` je dvomestni, `st3 a b c` trimestni
zapis; da so to res števke števila, je dokazano z `Nat.digits` (`zapis_stevk`). Razlike so v ℤ, da so lahko negativne.
Število napisanih števk je vsota dolžin zapisov števil 1, …, n. Mesto n-tega člena v krogu dolžine k je ostanek n pri
deljenju s k, pri ostanku 0 pa k (`mesto`). Enota cm je izpuščena.
Ni v Leanu: zgodbe, navodila (»preveri cel račun«), besedilo naloge s kriptogramom (rešitev je dokazana kot ↔), vrstice s
ponujenimi odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.StevilskeUgankeInZapisi

open Finset

/-! ## Mestna vrednost -/

/-- Dvomestni zapis: desetice a, enice b. -/
def st2 (a b : ℕ) : ℕ := Nat.ofDigits 10 [b, a]

/-- Trimestni zapis: stotice a, desetice b, enice c. -/
def st3 (a b c : ℕ) : ℕ := Nat.ofDigits 10 [c, b, a]

/-- Pomožno: st2 a b = 10a + b.
pomozno -/
theorem st2_vrednost (a b : ℕ) : st2 a b = 10 * a + b := by
  simp [st2, Nat.ofDigits_cons]; ring

/-- Pomožno: st3 a b c = 100a + 10b + c.
pomozno -/
theorem st3_vrednost (a b c : ℕ) : st3 a b c = 100 * a + 10 * b + c := by
  simp [st3, Nat.ofDigits_cons]; ring

/-- Pomožno: če so a, b, c števke in prva ni 0, so to res števke števila st2 a b oziroma st3 a b c.
pomozno -/
theorem zapis_stevk (a b c : ℕ) (ha : 1 ≤ a) (ha' : a ≤ 9) (hb : b ≤ 9) (hc : c ≤ 9) :
    Nat.digits 10 (st2 a b) = [b, a] ∧ Nat.digits 10 (st3 a b c) = [c, b, a] := by
  constructor
  · refine Nat.digits_ofDigits 10 (by norm_num) _ ?_ ?_
    · simp; omega
    · simp; omega
  · refine Nat.digits_ofDigits 10 (by norm_num) _ ?_ ?_
    · simp; omega
    · simp; omega

/-- Uvod: 31 − 13 = 18, deljivo z 9.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#uvod-31
besedilo: »$31 - 13 = 18$,«
besedilo-kratko: cela vrstica seznama je krajša od 15 znakov -/
theorem uvod_31 : st2 3 1 = 31 ∧ st2 1 3 = 13 ∧ 31 - 13 = 18 ∧ 9 ∣ 18 := by decide

/-- Uvod: 72 − 27 = 45, deljivo z 9.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#uvod-27
besedilo: »$72 - 27 = 45$,«
besedilo-kratko: cela vrstica seznama je krajša od 15 znakov -/
theorem uvod_27 : st2 7 2 = 72 ∧ st2 2 7 = 27 ∧ 72 - 27 = 45 ∧ 9 ∣ 45 := by decide

/-- Uvod: 42 − 24 = 18, deljivo z 9.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#uvod-42
besedilo: »$42 - 24 = 18$.«
besedilo-kratko: cela vrstica seznama je krajša od 15 znakov -/
theorem uvod_42 : st2 4 2 = 42 ∧ st2 2 4 = 24 ∧ 42 - 24 = 18 ∧ 9 ∣ 18 := by decide

/-- Razlaga 1: vrednost dvo- in trimestnega zapisa.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#mestna-vrednost
besedilo: »$$\overline{ab} = 10a + b, \qquad \overline{abc} = 100a + 10b + c.$$« -/
theorem mestna_vrednost (a b c : ℕ) : st2 a b = 10 * a + b ∧ st3 a b c = 100 * a + 10 * b + c :=
  ⟨st2_vrednost a b, st3_vrednost a b c⟩

/-- Razlaga 1: 47 = 40 + 7, ne 4 · 7 in ne 4 + 7.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#sedeminstirideset
besedilo: »Tako je $\overline{47} = 40 + 7$, ne $4 \cdot 7$ in ne $4 + 7$.« -/
theorem sedeminstirideset : st2 4 7 = 40 + 7 ∧ st2 4 7 ≠ 4 * 7 ∧ st2 4 7 ≠ 4 + 7 := by decide

/-! ## Obrnjene števke -/

/-- Razlaga 2: z zamenjanima števkama dobimo 10b + a.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#zamenjani-stevki
besedilo: »Če števki zamenjaš, dobiš $\overline{ba} = 10b + a$.« -/
theorem zamenjani_stevki (a b : ℕ) : st2 b a = 10 * b + a := st2_vrednost b a

/-- Razlaga 2: razlika je (10a + b) − (10b + a) = 9a − 9b = 9(a − b).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#razlika-9
besedilo: »$$\overline{ab} - \overline{ba} = (10a + b) - (10b + a) = 9a - 9b = 9(a - b).$$« -/
theorem razlika_9 (a b : ℕ) : (st2 a b : ℤ) - st2 b a = (10 * a + b) - (10 * b + a) ∧
    ((10 * a + b) - (10 * b + a) : ℤ) = 9 * a - 9 * b ∧ (9 * a - 9 * b : ℤ) = 9 * (a - b) := by
  rw [st2_vrednost, st2_vrednost]; push_cast
  exact ⟨rfl, by ring, by ring⟩

/-- Razlaga 2: razlika je devetkratnik razlike števk; pri razliki 45 je a − b = 5.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#razlika-45
besedilo: »Razlika je torej vedno devetkratnik razlike števk. Iz nje lahko celo razbereš, za koliko se števki razlikujeta: pri $45$ je $a - b = 5$.« -/
theorem razlika_45 (a b : ℕ) : (st2 a b : ℤ) - st2 b a = 9 * ((a : ℤ) - b) ∧
    ((st2 a b : ℤ) - st2 b a = 45 ↔ (a : ℤ) - b = 5) := by
  rw [st2_vrednost, st2_vrednost]; push_cast
  exact ⟨by ring, by omega⟩

/-- Razlaga 1 (hitri preizkus): zapis x5 ima vrednost 10x + 5.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#hitri-x5
besedilo: »zapiši $\overline{x5}$ z mestnimi vrednostmi. *(Odgovor: $10x + 5$.)*« -/
theorem hitri_x5 (x : ℕ) : st2 x 5 = 10 * x + 5 := st2_vrednost x 5

/-- Razlaga 2 (hitri preizkus): razlika 63 pomeni a − b = 7.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#hitri-63
besedilo: »razlika števila in obrnjenega števila je $63$. Za koliko se števki razlikujeta? *(Odgovor: za $7$.)*« -/
theorem hitri_63 (a b : ℕ) : (st2 a b : ℤ) - st2 b a = 63 ↔ (a : ℤ) - b = 7 := by
  rw [(razlika_45 a b).1]; omega

/-- Razlaga 2 (premisli): pri trimestnih je razlika 99a − 99c = 99(a − c); 852 − 258 = 594 = 99 · 6.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#razlika-99
besedilo: »Deljiva je z $99$. Velja $\overline{abc} - \overline{cba} = 99a - 99c = 99(a - c)$, ker se srednja števka odšteje. Primer: $852 - 258 = 594$, kar je $99 \cdot 6$.« -/
theorem razlika_99 (a b c : ℕ) : (99 : ℤ) ∣ (st3 a b c : ℤ) - st3 c b a ∧
    (st3 a b c : ℤ) - st3 c b a = 99 * a - 99 * c ∧ (99 * a - 99 * c : ℤ) = 99 * (a - c) ∧
    st3 8 5 2 = 852 ∧ st3 2 5 8 = 258 ∧ 852 - 258 = 594 ∧ 594 = 99 * 6 := by
  have h : (st3 a b c : ℤ) - st3 c b a = 99 * (a - c) := by
    rw [st3_vrednost, st3_vrednost]; push_cast; ring
  exact ⟨⟨_, h⟩, by rw [h]; ring, by ring, by decide, by decide, rfl, rfl⟩

/-! ## Kriptogrami -/

/-- Razlaga 3: pri seštevanju dveh števil je prenos (p ≤ 1 iz desnega stolpca) v naslednji stolpec največ 1; 9 + 9 + 1 = 19.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#prenos
besedilo: »Pri seštevanju dveh števil je **prenos** v naslednji stolpec največ $1$, saj je $9 + 9 + 1 = 19$.« -/
theorem prenos (x y p : ℕ) (hx : x ≤ 9) (hy : y ≤ 9) (hp : p ≤ 1) :
    x + y + p ≤ 19 ∧ (x + y + p) / 10 ≤ 1 ∧ 9 + 9 + 1 = 19 := by omega

example := prenos 9 9 1 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: če imata seštevanca največ n mest, vsota pa n + 1 mest, je prva števka vsote 1.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#prva-stevka-1
besedilo: »Če ima vsota eno mesto več kot seštevanca, je njena prva števka $1$.« -/
theorem prva_stevka_1 (n x y : ℕ) (hx : x < 10 ^ n) (hy : y < 10 ^ n) (h : 10 ^ n ≤ x + y) :
    (x + y) / 10 ^ n = 1 := by
  rw [Nat.div_eq_iff (by positivity)]; omega

example := prva_stevka_1 2 29 92 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3 (hitri preizkus): če je A + A = BC dvomestno, je B = 1, ker je A + A ≤ 18.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#a-plus-a
besedilo: »*(Odgovor: $1$, ker je $\mathrm{A} + \mathrm{A}$ največ $18$.)*« -/
theorem a_plus_a (A B C : ℕ) (hA : A ≤ 9) (hB : 1 ≤ B) (h : A + A = st2 B C) : A + A ≤ 18 ∧ B = 1 := by
  rw [st2_vrednost] at h; omega

example := a_plus_a 7 1 4 (by norm_num) (by norm_num) (by decide)

/-! ## Zaporedja -/

/-- Sneg po n dodajanjih: 12 cm, nato vsak dan 3 cm več. -/
def poDodajanjih : ℕ → ℕ
  | 0 => 12
  | n + 1 => poDodajanjih n + 3

/-- Višina snega n-tega dne (n ≥ 1): zgodilo se je n − 1 dodajanj. -/
def sneg (n : ℕ) : ℕ := poDodajanjih (n - 1)

/-- Razlaga 4: n-ti člen je 12 + 3(n − 1); tabela 12, 15, 18, 21.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#sneg
besedilo: »zato je $n$-ti člen $12 + 3(n - 1)$. Pozor: dodajanj je $n - 1$, ne $n$, saj prvi dan še ni bilo nobenega.« -/
theorem sneg_clen : (∀ n, sneg n = 12 + 3 * (n - 1)) ∧ sneg 1 = 12 ∧ sneg 2 = 15 ∧ sneg 3 = 18 ∧ sneg 4 = 21 := by
  refine ⟨fun n => ?_, rfl, rfl, rfl, rfl⟩
  have h : ∀ m, poDodajanjih m = 12 + 3 * m := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih => rw [poDodajanjih, ih]; ring
  exact h (n - 1)

/-- Razlaga 4 (hitri preizkus): deseti dan je 12 + 27 = 39.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#sneg-10
besedilo: »*(Odgovor: $12 + 27 = 39\,\mathrm{cm}$.)*« -/
theorem sneg_10 : sneg 10 = 12 + 27 ∧ 12 + 27 = 39 := ⟨rfl, rfl⟩

/-- Razlaga 4 (premisli): vsi členi so 12 plus večkratnik 3 in imajo ostanek 0; 100 − 12 = 88 ni deljivo s 3, zato 100 ni člen;
30. dan je 99, 31. dan 102.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#sneg-100
besedilo: »Vsi členi so $12$ plus večkratnik $3$, torej dajo pri deljenju s $3$ ostanek $0$. Ker je $100 - 12 = 88$ in $88$ ni deljivo s $3$, tudi $100$ ni člen zaporedja.« -/
theorem sneg_100 : (∀ n, (∃ k, sneg n = 12 + 3 * k) ∧ sneg n % 3 = 0) ∧ 100 - 12 = 88 ∧ ¬ 3 ∣ 88 ∧
    (∀ n, sneg n ≠ 100) ∧ sneg 30 = 99 ∧ sneg 31 = 102 := by
  refine ⟨fun n => ⟨⟨_, sneg_clen.1 n⟩, ?_⟩, rfl, by decide, fun n => ?_, by rw [sneg_clen.1], by rw [sneg_clen.1]⟩ <;>
  · rw [sneg_clen.1]; omega

/-! ## Ponavljajoči se vzorci -/

/-- Mesto n-tega člena v krogu dolžine k: ostanek n pri deljenju s k, ostanek 0 pomeni zadnje mesto k. -/
def mesto (k n : ℕ) : ℕ := if n % k = 0 then k else n % k

/-- Pomožno: v vzorcu dolžine k je n-ti člen (n ≥ 1) enak členu na mestu `mesto k n`.
pomozno -/
theorem clen_na_mestu {α : Type*} (k : ℕ) (hk : 0 < k) (f : ℕ → α) (h : ∀ n, 1 ≤ n → f (n + k) = f n) (n : ℕ)
    (hn : 1 ≤ n) : f n = f (mesto k n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases lt_trichotomy n k with h1 | rfl | h1
    · have : n % k = n := Nat.mod_eq_of_lt h1
      rw [mesto, this, ite_eq_right (by omega)]
    · simp [mesto]
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt h1
      have e : k + m + 1 = (m + 1) + k := by ring
      rw [e, h (m + 1) (by omega), ih (m + 1) (by omega) (by omega)]
      simp [mesto]

/-- Razlaga 5: n-ti člen vzorca dolžine k določa ostanek; ostanek 0 pomeni zadnje mesto, ker ga da že k-ti člen.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#vzorec
besedilo: »Če ima vzorec dolžino $k$, je $n$-ti člen enak členu na mestu, ki ga pove ostanek $n$ pri deljenju s $k$. Pozor: ostanek $0$ pomeni **zadnje** mesto v krogu, ne prvega, saj ga da že $k$-ti člen.« -/
theorem vzorec {α : Type*} (k : ℕ) (hk : 0 < k) (f : ℕ → α) (h : ∀ n, 1 ≤ n → f (n + k) = f n) (n : ℕ)
    (hn : 1 ≤ n) : (n % k ≠ 0 → f n = f (n % k)) ∧ (n % k = 0 → f n = f k) ∧ k % k = 0 := by
  have := clen_na_mestu k hk f h n hn
  refine ⟨fun h0 => ?_, fun h0 => ?_, Nat.mod_self k⟩
  · rwa [mesto, ite_eq_right h0] at this
  · rwa [mesto, ite_eq_left h0] at this

example := (vzorec 3 (by norm_num) (fun n => n % 3) (fun n _ => by simp) 30 (by norm_num)).2.1 (by norm_num)
example := (vzorec 3 (by norm_num) (fun n => n % 3) (fun n _ => by simp) 31 (by norm_num)).1 (by norm_num)

/-- Razlaga 5 (hitri preizkus): 30 je deljivo s 3, zato je 30. člen na 3. mestu (zelen).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#trideseti
besedilo: »*(Odgovor: $30$ je deljivo s $3$, ostanek $0$, zato je zelen.)*« -/
theorem trideseti : 3 ∣ 30 ∧ 30 % 3 = 0 ∧ mesto 3 30 = 3 ∧
    ["rdeč", "moder", "zelen"][mesto 3 30 - 1]? = some "zelen" := by decide

/-- Vremenski krog: 1 in 2 sonce, 3 oblačno, 4 dež. -/
inductive Vreme | sonce | oblacno | dez
  deriving DecidableEq

/-- Vreme na danem mestu kroga. -/
def naMestu : ℕ → Vreme
  | 3 => .oblacno
  | 4 => .dez
  | _ => .sonce

/-- Vreme n-tega maja. -/
def vreme (n : ℕ) : Vreme := naMestu (mesto 4 n)

/-- Primer 1 (formula in korak 1): 1. maj je na 1., 2. maj na 2. mestu, dan n na mestu ostanka pri deljenju s 4 (0 je 4. mesto).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#mesto-dneva
besedilo: »Mesto dneva $n$ v krogu je ostanek $n$ pri deljenju s $4$ (ostanek $0$ pomeni 4. mesto).« -/
theorem mesto_dneva : (∀ n, (n % 4 ≠ 0 → mesto 4 n = n % 4) ∧ (n % 4 = 0 → mesto 4 n = 4)) ∧ mesto 4 1 = 1 ∧
    mesto 4 2 = 2 ∧ mesto 4 3 = 3 ∧ mesto 4 4 = 4 ∧ ∀ n, mesto 4 (n + 4) = mesto 4 n :=
  ⟨fun n => ⟨fun h => ite_eq_right h, fun h => ite_eq_left h⟩, rfl, rfl, rfl, rfl, fun n => by simp [mesto]⟩

example := (mesto_dneva.1 31).1 (by norm_num)
example := (mesto_dneva.1 28).2 (by norm_num)

/-- Primer 1, korak 2: 31 = 7 · 4 + 3, 3. mesto je oblačno.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#maj-31
besedilo: »$31 = 7 \cdot 4 + 3$, ostanek je $3$, torej 3. mesto: oblačno.« -/
theorem maj_31 : 31 = 7 * 4 + 3 ∧ 31 % 4 = 3 ∧ mesto 4 31 = 3 ∧ vreme 31 = .oblacno := by decide

/-- Primer 1, korak 3: deževni dnevi maja so 4, 8, …, 28.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#dezevni-dnevi
besedilo: »Dež je na 4. mestu, to je pri ostanku $0$. Deževni dnevi so večkratniki $4$: $4, 8, \dots, 28$.« -/
theorem dezevni_dnevi : (Icc 1 31).filter (fun n => vreme n = .dez) = (Icc 1 31).filter (fun n => n % 4 = 0) ∧
    (Icc 1 31).filter (fun n => vreme n = .dez) = {4, 8, 12, 16, 20, 24, 28} := by decide

/-- Primer 1, korak 4: takih dni je 28 : 4 = 7; 32 > 31.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#dezevnih-7
besedilo: »Takih dni je $28 : 4 = 7$; naslednji večkratnik $32$ je večji od $31$, torej že v juniju.« -/
theorem dezevnih_7 : #((Icc 1 31).filter fun n => vreme n = .dez) = 28 / 4 ∧ 28 / 4 = 7 ∧ 28 + 4 = 32 ∧ 32 > 31 := by
  decide

/-- Primer 1, odgovor.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#primer-1
besedilo: »Odgovor: 31. maja bo oblačno; maja bo $7$ deževnih dni.« -/
theorem primer1 : vreme 31 = .oblacno ∧ #((Icc 1 31).filter fun n => vreme n = .dez) = 7 := by decide

/-! ## Primer 2: jata -/

/-- Primer 2 (formula): razlika obrnjenega in prvotnega števila je 9(b − a).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#jata-formula
besedilo: »$\overline{ba} - \overline{ab} = 9(b - a)$« -/
theorem jata_formula (a b : ℕ) : (st2 b a : ℤ) - st2 a b = 9 * ((b : ℤ) - a) := (razlika_45 b a).1

/-- Primer 2, korak 1: 9(b − a) = 27 natanko tedaj, ko je b − a = 3.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#jata-1
besedilo: »Z mestnimi vrednostmi: $\overline{ba} - \overline{ab} = 9(b - a) = 27$, zato je $b - a = 3$.« -/
theorem jata_1 (a b : ℕ) : (st2 b a : ℤ) - st2 a b = 9 * ((b : ℤ) - a) ∧
    ((st2 b a : ℤ) - st2 a b = 27 ↔ (b : ℤ) - a = 3) := by
  rw [jata_formula]; exact ⟨rfl, by omega⟩

/-- Primer 2, korak 2: iz a + b = 11 in b − a = 3 sledi 2b = 14, b = 7.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#jata-2
besedilo: »Iz $a + b = 11$ in $b - a = 3$: če obe enačbi seštejemo, dobimo $2b = 14$, torej $b = 7$.« -/
theorem jata_2 (a b : ℤ) (h1 : a + b = 11) (h2 : b - a = 3) : 2 * b = 14 ∧ b = 7 := by omega

example := jata_2 4 7 (by norm_num) (by norm_num)

/-- Primer 2, korak 3: a = 11 − 7 = 4.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#jata-3
besedilo: »Potem je $a = 11 - 7 = 4$.« -/
theorem jata_3 (a : ℤ) : (a + 7 = 11 ↔ a = 11 - 7) ∧ (11 - 7 : ℤ) = 4 := by omega

/-- Primer 2, korak 4: preizkus.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#jata-4
besedilo: »Preverimo: $74 - 47 = 27$, vsota števk $4 + 7 = 11$.« -/
theorem jata_4 : st2 7 4 = 74 ∧ st2 4 7 = 47 ∧ 74 - 47 = 27 ∧ 4 + 7 = 11 := by decide

/-- Primer 2, odgovor: pogojema ustreza natanko število 47.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#jata
besedilo: »Odgovor: v jati je $47$ ptic.« -/
theorem jata (a b : ℕ) : (st2 b a = st2 a b + 27 ∧ a + b = 11 ↔ a = 4 ∧ b = 7) ∧ st2 4 7 = 47 := by
  rw [st2_vrednost, st2_vrednost]; exact ⟨by omega, by decide⟩

/-! ## Primer 3: kriptogram LE + EL = DLD -/

/-- Pogoji kriptograma: neničelne različne števke in LE + EL = DLD. -/
def Kripto (L E D : ℕ) : Prop :=
  (1 ≤ L ∧ L ≤ 9) ∧ (1 ≤ E ∧ E ≤ 9) ∧ (1 ≤ D ∧ D ≤ 9) ∧ L ≠ E ∧ E ≠ D ∧ L ≠ D ∧ st2 L E + st2 E L = st3 D L D

/-- Primer 3 (formula): vrednost zapisov in največja vsota dveh različnih dvomestnih števil.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-formula
besedilo: »$\overline{xy} = 10x + y$, $\overline{xyz} = 100x + 10y + z$; vsota dveh različnih dvomestnih števil je največ $99 + 98$.« -/
theorem kripto_formula (x y z : ℕ) : st2 x y = 10 * x + y ∧ st3 x y z = 100 * x + 10 * y + z ∧
    IsGreatest {s : ℕ | ∃ u v : ℕ, (10 ≤ u ∧ u ≤ 99) ∧ (10 ≤ v ∧ v ≤ 99) ∧ u ≠ v ∧ s = u + v} (99 + 98) := by
  refine ⟨(mestna_vrednost x y z).1, (mestna_vrednost x y z).2, ⟨99, 98, by norm_num⟩, ?_⟩
  rintro s ⟨u, v, h⟩; omega

/-- Primer 3, korak 1: seštevanca LE in EL sta različna; vsota različnih dvomestnih števil je največ 99 + 98 = 197, zato je D = 1.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-1
besedilo: »Ker je $\mathrm{L} \neq \mathrm{E}$, sta seštevanca različna. Vsota dveh različnih dvomestnih števil je največ $99 + 98 = 197$. Trimestna vsota se zato začne z $1$: $\mathrm{D} = 1$.« -/
theorem kripto_1 : (∀ x y : ℕ, x ≤ 99 → y ≤ 99 → x ≠ y → x + y ≤ 99 + 98) ∧ 99 + 98 = 197 ∧
    ∀ L E D, Kripto L E D → st2 L E ≠ st2 E L ∧ st2 L E + st2 E L ≤ 197 ∧ D = 1 := by
  refine ⟨by omega, rfl, fun L E D h => ?_⟩
  simp only [Kripto, st2_vrednost, st3_vrednost] at h ⊢; omega

/-- Pomožno: 2, 9, 1 rešijo kriptogram.
pomozno -/
theorem kripto_resitev : Kripto 2 9 1 := by unfold Kripto; decide

example := kripto_1.1 99 98 (by norm_num) (by norm_num) (by norm_num)
example := kripto_1.2.2 2 9 1 kripto_resitev

/-- Primer 3, korak 2: leva stran je 11L + 11E.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-2
besedilo: »Leva stran z mestnimi vrednostmi: $(10\mathrm{L} + \mathrm{E}) + (10\mathrm{E} + \mathrm{L}) = 11\mathrm{L} + 11\mathrm{E}$.« -/
theorem kripto_2 (L E : ℕ) : st2 L E + st2 E L = (10 * L + E) + (10 * E + L) ∧
    (10 * L + E) + (10 * E + L) = 11 * L + 11 * E := by
  rw [st2_vrednost, st2_vrednost]; exact ⟨rfl, by ring⟩

/-- Primer 3, korak 3: desna stran je 101 + 10L.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-3
besedilo: »Desna stran: $\overline{1\mathrm{L}1} = 100 + 10\mathrm{L} + 1 = 101 + 10\mathrm{L}$.« -/
theorem kripto_3 (L : ℕ) : st3 1 L 1 = 100 + 10 * L + 1 ∧ 100 + 10 * L + 1 = 101 + 10 * L := by
  rw [st3_vrednost]; omega

/-- Primer 3, korak 4: enačba je enakovredna L + 11E = 101.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-4
besedilo: »Ostane: vsota $\mathrm{L} + 11\mathrm{E}$ mora biti $101$.« -/
theorem kripto_4 (L E : ℕ) : st2 L E + st2 E L = st3 1 L 1 ↔ L + 11 * E = 101 := by
  rw [st2_vrednost, st2_vrednost, st3_vrednost]; omega

/-- Primer 3, korak 5: ker je L ≤ 9, je 11E ≥ 92, zato je E = 9 (11 · 9 = 99, 11 · 8 = 88 < 92).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-5
besedilo: »Ker je $\mathrm{L}$ števka (največ $9$), mora biti $11\mathrm{E}$ vsaj $92$. Edina možnost je $\mathrm{E} = 9$, saj je $11 \cdot 9 = 99$, $11 \cdot 8 = 88$ pa premalo.« -/
theorem kripto_5 (L E : ℕ) (hL : L ≤ 9) (h : L + 11 * E = 101) :
    11 * E ≥ 92 ∧ E = 9 ∧ 11 * 9 = 99 ∧ 11 * 8 = 88 ∧ 88 < 92 := by omega

example := kripto_5 2 9 (by norm_num) (by norm_num)

/-- Primer 3, korak 6: L = 101 − 99 = 2.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-6
besedilo: »Torej $\mathrm{L} = 101 - 99 = 2$.« -/
theorem kripto_6 (L : ℕ) : (L + 11 * 9 = 101 ↔ L = 101 - 99) ∧ 101 - 99 = 2 := by omega

/-- Primer 3, korak 7: preizkus.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto-7
besedilo: »Preverimo: $29 + 92 = 121$, števke $2$, $9$, $1$ so različne.« -/
theorem kripto_7 : 29 + 92 = 121 ∧ st2 2 9 = 29 ∧ st2 9 2 = 92 ∧ st3 1 2 1 = 121 ∧ [2, 9, 1].Nodup := by decide

/-- Primer 3, odgovor: edina rešitev je L = 2, E = 9, D = 1.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kripto
besedilo: »Odgovor: $\mathrm{L} = 2$, $\mathrm{E} = 9$, $\mathrm{D} = 1$; račun je $29 + 92 = 121$.« -/
theorem kripto (L E D : ℕ) : (Kripto L E D ↔ L = 2 ∧ E = 9 ∧ D = 1) ∧ 29 + 92 = 121 := by
  refine ⟨⟨fun h => ?_, ?_⟩, rfl⟩
  · obtain rfl := (kripto_1.2.2 L E D h).2.2
    simp only [Kripto, st2_vrednost, st3_vrednost] at h; omega
  · rintro ⟨rfl, rfl, rfl⟩; exact kripto_resitev

/-! ## Primer 4: strani dnevnika -/

/-- Število števk, napisanih pri zapisu števil od m do n. -/
def napisanih (m n : ℕ) : ℕ := ∑ k ∈ Icc m n, (Nat.digits 10 k).length

/-- Primer 4 (formula): enomestnih števil je 9, dvomestnih 90 (od 10 do 99), trimestno porabi 3 števke.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#strani-formula
besedilo: »Enomestnih strani je $9$, dvomestnih $90$ (od $10$ do $99$); vsaka trimestna stran porabi $3$ števke.« -/
theorem strani_formula : #(Icc 1 9) = 9 ∧ (∀ k ∈ Icc 1 9, (Nat.digits 10 k).length = 1) ∧ #(Icc 10 99) = 90 ∧
    (∀ k ∈ Icc 10 99, (Nat.digits 10 k).length = 2) ∧ ∀ k ∈ Icc 100 999, (Nat.digits 10 k).length = 3 := by
  refine ⟨rfl, by decide +kernel, rfl, by decide +kernel, by decide +kernel⟩

example := strani_formula.2.1 5 (by decide)
example := strani_formula.2.2.2.1 47 (by simp)
example := strani_formula.2.2.2.2 126 (by simp)

/-- Primer 4, korak 1: strani 1–9 porabijo 9 števk.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#strani-1-9
besedilo: »Strani od $1$ do $9$ porabijo $9$ števk.« -/
theorem strani_1_9 : napisanih 1 9 = 9 := by decide +kernel

/-- Primer 4, korak 2: strani 10–99 je 90, porabijo 180 števk, do strani 99 je 189 števk.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#strani-10-99
besedilo: »Strani od $10$ do $99$ so $90$, porabijo $90 \cdot 2 = 180$ števk. Do strani $99$ je skupaj $9 + 180 = 189$ števk.« -/
theorem strani_10_99 : #(Icc 10 99) = 90 ∧ napisanih 10 99 = 90 * 2 ∧ 90 * 2 = 180 ∧ napisanih 1 99 = 9 + 180 ∧
    9 + 180 = 189 := by decide +kernel

/-- Primer 4, korak 3: za trimestne strani ostane 270 − 189 = 81 števk.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#strani-ostanek
besedilo: »Ostane $270 - 189 = 81$ števk za trimestne strani.« -/
theorem strani_ostanek : 270 - 189 = 81 ∧ napisanih 1 99 = 189 ∧ napisanih 100 126 = 81 := by decide +kernel

/-- Primer 4, odgovor: 81 : 3 = 27 trimestnih strani, zadnja je 99 + 27 = 126; 270 števk ima natanko dnevnik s 126 stranmi.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#strani
besedilo: »$81 : 3 = 27$ trimestnih strani. Prva je $100$, zato je zadnja $99 + 27 = 126$ (ne $100 + 27$). Dnevnik ima $126$ strani.« -/
theorem strani : 81 / 3 = 27 ∧ #(Icc 100 126) = 27 ∧ 99 + 27 = 126 ∧ 100 + 27 ≠ 126 ∧
    ∀ n, napisanih 1 n = 270 ↔ n = 126 := by
  refine ⟨rfl, rfl, rfl, by decide, fun n => ?_⟩
  have h126 : napisanih 1 126 = 270 := by decide +kernel
  have hm : StrictMono (napisanih 1) := by
    refine strictMono_nat_of_lt_succ fun k => ?_
    rw [napisanih, napisanih, sum_Icc_succ_top (by omega)]
    have : 0 < (Nat.digits 10 (k + 1)).length :=
      List.length_pos_iff.mpr (Nat.digits_ne_nil_iff_ne_zero.mpr (by omega))
    omega
  exact ⟨fun h => hm.injective (h.trans h126.symm), fun h => h ▸ h126⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: števka desetic je vredna desetkrat več, zapis ni zmnožek ne vsota (npr. 47).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#napaka-zapis
besedilo: »Števka desetic je vredna desetkrat več: $\overline{ab} = 10a + b$.« -/
theorem napaka_zapis : (∀ a b : ℕ, st2 a b = 10 * a + b) ∧ st2 4 7 ≠ 4 * 7 ∧ st2 4 7 ≠ 4 + 7 :=
  ⟨st2_vrednost, by decide, by decide⟩

/-- Pogoste napake 2: ostanek 0 dobimo pri 4, 8, 12, …; ti dnevi so na 4. mestu kroga dolžine 4.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#napaka-ostanek-0
besedilo: »Ostanek $0$ dobiš pri $4$, $8$, $12$ …, ti dnevi pa so zadnji v krogu dolžine $4$.« -/
theorem napaka_ostanek_0 : (∀ n, n % 4 = 0 ↔ ∃ m, n = 4 * m) ∧ ∀ m, mesto 4 (4 * m) = 4 :=
  ⟨fun n => by constructor
               · intro h; exact ⟨n / 4, by omega⟩
               · rintro ⟨m, rfl⟩; omega,
   fun m => by simp [mesto]⟩

/-- Pogoste napake 3: pri seštevanju dveh števil je prenos iz stolpca 0 ali 1 in oboje se zgodi.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#napaka-prenos
besedilo: »Vsak stolpec ima lahko prenos $0$ ali $1$; obe možnosti preveri.« -/
theorem napaka_prenos : (∀ x y p : ℕ, x ≤ 9 → y ≤ 9 → p ≤ 1 → (x + y + p) / 10 = 0 ∨ (x + y + p) / 10 = 1) ∧
    (2 + 3 + 0) / 10 = 0 ∧ (9 + 2 + 0) / 10 = 1 := by
  refine ⟨by omega, rfl, rfl⟩

example := napaka_prenos.1 9 2 0 (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake 4: od 100 do 126 je 126 − 100 + 1 = 27 števil, ne 26.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#napaka-stetje
besedilo: »Od $100$ do $126$ ni $26$ števil, ampak $126 - 100 + 1 = 27$. Krajišči štejeta obe.« -/
theorem napaka_stetje : #(Icc 100 126) = 126 - 100 + 1 ∧ 126 - 100 + 1 = 27 ∧ #(Icc 100 126) ≠ 26 ∧
    100 ∈ Icc 100 126 ∧ 126 ∈ Icc 100 126 := by decide

/-! ## Povzetek -/

/-- Povzetek: mestna vrednost; zapis ni zmnožek.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#povzetek-zapis
besedilo: »$\overline{ab} = 10a + b$, $\overline{abc} = 100a + 10b + c$; črta pomeni zapis, ne zmnožek.« -/
theorem povzetek_zapis : (∀ a b c : ℕ, st2 a b = 10 * a + b ∧ st3 a b c = 100 * a + 10 * b + c) ∧
    st2 4 7 ≠ 4 * 7 ∧ st3 8 5 2 ≠ 8 * 5 * 2 := ⟨mestna_vrednost, by decide, by decide⟩

/-- Povzetek: razliki obrnjenih števil.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#povzetek-razliki
besedilo: »$\overline{ab} - \overline{ba} = 9(a - b)$ in $\overline{abc} - \overline{cba} = 99(a - c)$.« -/
theorem povzetek_razliki (a b c : ℕ) : (st2 a b : ℤ) - st2 b a = 9 * ((a : ℤ) - b) ∧
    (st3 a b c : ℤ) - st3 c b a = 99 * ((a : ℤ) - c) :=
  ⟨(razlika_45 a b).1, by rw [st3_vrednost, st3_vrednost]; push_cast; ring⟩

/-- Povzetek: prenos je največ 1, daljša vsota se začne z 1.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#povzetek-prenos
besedilo: »Prenos pri vsoti dveh števil je največ $1$; daljša vsota se začne z $1$.« -/
theorem povzetek_prenos (n x y : ℕ) (hx : x < 10 ^ n) (hy : y < 10 ^ n) :
    (x + y) / 10 ^ n ≤ 1 ∧ (10 ^ n ≤ x + y → (x + y) / 10 ^ n = 1) := by
  refine ⟨?_, prva_stevka_1 n x y hx hy⟩
  have : (x + y) / 10 ^ n < 2 := by rw [Nat.div_lt_iff_lt_mul (by positivity)]; omega
  omega

example := (povzetek_prenos 2 29 92 (by norm_num) (by norm_num)).2 (by norm_num)

/-- Povzetek: zaporedje s stalno razliko d ima n-ti člen (n ≥ 1) prvi člen + (n − 1)d.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#povzetek-zaporedje
besedilo: »Zaporedje s stalno razliko $d$: $n$-ti člen je prvi člen $+ (n - 1)d$.« -/
theorem povzetek_zaporedje (a : ℕ → ℝ) (d : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n + d) (n : ℕ) (hn : 1 ≤ n) :
    a n = a 1 + (n - 1) * d := by
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n hn ih => rw [h n hn, ih]; push_cast; ring

example := povzetek_zaporedje (fun n => 12 + 3 * ((n : ℝ) - 1)) 3 (fun n _ => by push_cast; ring) 10 (by norm_num)

/-- Povzetek: mesto v vzorcu dolžine k določa ostanek, ostanek 0 je zadnje mesto k.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#povzetek-vzorec
besedilo: »Ponavljajoči vzorec dolžine $k$: mesto dobiš z ostankom pri deljenju s $k$; ostanek $0$ je zadnje mesto.« -/
theorem povzetek_vzorec {α : Type*} (k : ℕ) (hk : 0 < k) (f : ℕ → α) (h : ∀ n, 1 ≤ n → f (n + k) = f n) (n : ℕ)
    (hn : 1 ≤ n) : f n = f (if n % k = 0 then k else n % k) := clen_na_mestu k hk f h n hn

example := povzetek_vzorec 3 (by norm_num) (fun n => n % 3) (fun n _ => by simp) 30 (by norm_num)

/-- Povzetek: števil od m do n (m ≤ n) je n − m + 1.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#povzetek-od-do
besedilo: »Števila od $m$ do $n$: teh je $n - m + 1$.« -/
theorem povzetek_od_do (m n : ℕ) (h : m ≤ n) : #(Icc m n) = n - m + 1 := by
  rw [Nat.card_Icc]; omega

example := povzetek_od_do 100 126 (by norm_num)

/-! ## Drugače -/

/-- Na sliki: 7 − 4 = 3 enote se preselijo iz enic v desetice, vsaka pridobi 10 − 1 = 9: 74 − 47 = 3 · 9 = 27.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#predalcki
besedilo: »Vsaka taka enota se preseli iz enic v desetice in zraste z $1$ na $10$, torej pridobi $9$. Zato je $74 - 47 = 3 \cdot 9 = 27$.« -/
theorem predalcki : 7 - 4 = 3 ∧ 10 - 1 = 9 ∧ st2 7 4 - st2 4 7 = 3 * (10 - 1) ∧ 74 - 47 = 3 * 9 ∧ 3 * 9 = 27 := by decide

/-- Na sliki: v skrajnem levem stolpcu je le prenos, (LE + EL)/100 ≤ 1, zato je D = 1.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#levi-stolpec
besedilo: »kaj je v skrajnem levem stolpcu: tja pade le prenos, zato je $\mathrm{D} = 1$.« -/
theorem levi_stolpec (L E D : ℕ) (h : Kripto L E D) : (st2 L E + st2 E L) / 100 = D ∧
    (st2 L E + st2 E L) / 100 ≤ 1 ∧ D = 1 := by
  simp only [Kripto, st2_vrednost, st3_vrednost] at h ⊢; omega

example := levi_stolpec 2 9 1 kripto_resitev

/-- Bolj natančno: vsako naravno število je vsota svojih števk, pomnoženih s potencami 10 (števka na mestu i s 10ⁱ).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#zapis-splosno
besedilo: »$$\overline{a_k \dots a_1 a_0} = a_k \cdot 10^k + \dots + a_1 \cdot 10 + a_0.$$« -/
theorem zapis_splosno : (∀ (k : ℕ) (a : ℕ → ℕ),
      Nat.ofDigits 10 ((List.range (k + 1)).map a) = ∑ i ∈ range (k + 1), a i * 10 ^ i) ∧
    ∀ n : ℕ, (∀ d ∈ Nat.digits 10 n, d < 10) ∧ Nat.ofDigits 10 (Nat.digits 10 n) = n := by
  refine ⟨fun k a => ?_, fun n => ⟨fun d hd => Nat.digits_lt_base (by norm_num) hd, Nat.ofDigits_digits 10 n⟩⟩
  induction k + 1 with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.map_append, Nat.ofDigits_append, ih, sum_range_succ]
    simp [mul_comm]

example := (zapis_splosno.2 47).1 7 (by simp)

/-- Bolj natančno: 10ⁱ ima pri deljenju z 9 ostanek 1, zato imata število in vsota njegovih števk enak ostanek.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#ostanek-9
besedilo: »Ker je $10 = 9 + 1$, da vsaka potenca $10$ pri deljenju z $9$ ostanek $1$. Število in njegova vsota števk dasta zato pri deljenju z $9$ enak ostanek.« -/
theorem ostanek_9 : 10 = 9 + 1 ∧ (∀ i : ℕ, 10 ^ i % 9 = 1) ∧ ∀ n : ℕ, n % 9 = (Nat.digits 10 n).sum % 9 :=
  ⟨rfl, fun i => by rw [Nat.pow_mod]; simp, Nat.modEq_nine_digits_sum⟩

/-- Bolj natančno: če števke števila premešamo, je razlika deljiva z 9.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#premesane-stevke
besedilo: »vsako premešanje števk ohrani ostanek pri $9$, zato je razlika števila in premešanega števila vedno deljiva z $9$« -/
theorem premesane_stevke (l l' : List ℕ) (h : l.Perm l') : Nat.ofDigits 10 l % 9 = Nat.ofDigits 10 l' % 9 ∧
    (9 : ℤ) ∣ (Nat.ofDigits 10 l : ℕ) - (Nat.ofDigits 10 l' : ℕ) := by
  have key : ∀ t : List ℕ, Nat.ofDigits 10 t % 9 = t.sum % 9 := fun t =>
    (Nat.ofDigits_modEq' 10 1 9 rfl t).trans (by rw [Nat.ofDigits_one])
  have e : Nat.ofDigits 10 l % 9 = Nat.ofDigits 10 l' % 9 := by rw [key, key, h.sum_eq]
  exact ⟨e, by omega⟩

example := premesane_stevke [2, 5, 8] [5, 8, 2] (by decide)

/-- Bolj natančno: n-ti člen zaporedja; m je člen natanko tedaj, ko je m − a₁ nenegativen večkratnik d (k · d, k = 0, 1, …);
n-ti člen vzorca dolžine k je enak r-temu, r ostanek (oziroma k pri ostanku 0).
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#zaporedje-natancno
besedilo: »Zaporedje s stalno razliko $d$ in prvim členom $a_1$ ima $n$-ti člen $a_n = a_1 + (n - 1)d$. Število $m$ je člen takega zaporedja natanko tedaj, ko je $m - a_1$ nenegativen večkratnik $d$. Pri vzorcu dolžine $k$ je $n$-ti člen enak $r$-temu, kjer je $r$ ostanek $n$ pri deljenju s $k$ (in $r = k$, če je ostanek $0$).« -/
theorem zaporedje_natancno (a : ℕ → ℝ) (d : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n + d) (f : ℕ → ℝ) (k : ℕ) (hk : 0 < k)
    (hf : ∀ n, 1 ≤ n → f (n + k) = f n) : (∀ n, 1 ≤ n → a n = a 1 + (n - 1) * d) ∧
    (∀ m : ℝ, (∃ n, 1 ≤ n ∧ a n = m) ↔ ∃ j : ℕ, m - a 1 = j * d) ∧
    ∀ n, 1 ≤ n → f n = f (if n % k = 0 then k else n % k) := by
  have ha := povzetek_zaporedje a d h
  refine ⟨ha, fun m => ⟨?_, ?_⟩, clen_na_mestu k hk f hf⟩
  · rintro ⟨n, hn, rfl⟩
    refine ⟨n - 1, ?_⟩
    rw [ha n hn, Nat.cast_sub hn]; push_cast; ring
  · rintro ⟨j, hj⟩
    refine ⟨j + 1, by omega, ?_⟩
    rw [ha (j + 1) (by omega)]; push_cast; linarith

example := (zaporedje_natancno (fun n => 12 + 3 * ((n : ℝ) - 1)) 3 (fun n _ => by push_cast; ring)
  (fun n => ((n % 3 : ℕ) : ℝ)) 3 (by norm_num) (fun n _ => by simp)).2.2 30 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: za števila od 1 do 1000 napišemo 9 + 180 + 2700 + 4 = 2893 števk; trimestnih števil je 900.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-2893
besedilo: »Natančno: $9 + 180 + 2700 + 4 = 2893$. Ker je $900$ od $1000$ števil trimestnih« -/
theorem kviz_2893 : napisanih 1 9 = 9 ∧ napisanih 10 99 = 180 ∧ napisanih 100 999 = 2700 ∧ napisanih 1000 1000 = 4 ∧
    9 + 180 + 2700 + 4 = 2893 ∧ napisanih 1 1000 = 2893 ∧
    #((Icc 1 1000).filter fun k => (Nat.digits 10 k).length = 3) = 900 := by decide +kernel

/-- Kviz 3: 31 + 13 = 44 ni deljivo z 9; vsota je 11(a + b), razlika pa je deljiva z 9.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-vsota-11
besedilo: »Ne drži: $31 + 13 = 44$ ni deljivo z $9$. Vsota je $11(a + b)$, deljiva z $11$; z $9$ je deljiva razlika.« -/
theorem kviz_vsota_11 : 31 + 13 = 44 ∧ ¬ 9 ∣ 44 ∧ ∀ a b : ℕ, st2 a b + st2 b a = 11 * (a + b) ∧
    11 ∣ st2 a b + st2 b a ∧ (9 : ℤ) ∣ (st2 a b : ℤ) - st2 b a := by
  refine ⟨rfl, by decide, fun a b => ?_⟩
  have h : st2 a b + st2 b a = 11 * (a + b) := by rw [st2_vrednost, st2_vrednost]; ring
  exact ⟨h, ⟨_, h⟩, ⟨_, (razlika_45 a b).1⟩⟩

/-- Kviz 3: 31 ni deljivo z 9, razlika 31 − 13 = 18 pa je.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-31
besedilo: »Število $31$ ni deljivo z $9$, pa je $31 - 13 = 18$ vseeno deljivo.« -/
theorem kviz_31 : ¬ 9 ∣ 31 ∧ 31 - 13 = 18 ∧ 9 ∣ 18 := by decide

/-- Tulipani v krogu: rdeč, rumen, bel. -/
inductive Tulipan | rdec | rumen | bel
  deriving DecidableEq

/-- Barva n-tega tulipana. -/
def tulipan (n : ℕ) : Tulipan := if mesto 3 n = 1 then .rdec else if mesto 3 n = 2 then .rumen else .bel

/-- Kviz 4: 100 = 33 · 3 + 1, rdeč.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-tulipan-100
besedilo: »$100 = 33 \cdot 3 + 1$, ostanek $1$ je prvo mesto, rdeč tulipan.« -/
theorem kviz_tulipan_100 : 100 = 33 * 3 + 1 ∧ 100 % 3 = 1 ∧ mesto 3 100 = 1 ∧ tulipan 100 = .rdec := by decide

/-- Kviz 4: 101 ima ostanek 2, rumen; ostanek 0 pomeni zadnje mesto.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-tulipan-101
besedilo: »Ostanek $2$ je drugo mesto, rumen. Ostanek $0$ pomeni zadnje mesto v krogu, ne prvega.« -/
theorem kviz_tulipan_101 : 101 % 3 = 2 ∧ tulipan 101 = .rumen ∧ ∀ n, n % 3 = 0 → mesto 3 n = 3 :=
  ⟨rfl, by decide, fun _ h => ite_eq_left h⟩

example := kviz_tulipan_101.2.2 102 (by norm_num)

/-- Kviz 4: 103 = 34 · 3 + 1, rdeč.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-tulipan-103
besedilo: »$103 = 34 \cdot 3 + 1$, ostanek $1$, rdeč tulipan.« -/
theorem kviz_tulipan_103 : 103 = 34 * 3 + 1 ∧ 103 % 3 = 1 ∧ tulipan 103 = .rdec := by decide

/-- Kviz 4: bel je natanko pri ostanku 0; 102 = 34 · 3.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-tulipan-102
besedilo: »Bel je na 3. mestu kroga, torej pri ostanku $0$: $102 = 34 \cdot 3$.« -/
theorem kviz_tulipan_102 : (∀ n, tulipan n = .bel ↔ n % 3 = 0) ∧ 102 = 34 * 3 ∧ tulipan 102 = .bel := by
  refine ⟨fun n => ?_, rfl, by decide⟩
  have h : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by omega
  rcases h with h | h | h <;> simp [tulipan, mesto, h]

/-- Kviz 5: 6 + 6 + 6 = 18, ne 16.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-ba-6
besedilo: »$6 + 6 + 6 = 18$: prva števka se ujema, zadnja pa je $8$, ne $6$.« -/
theorem kviz_ba_6 : 6 + 6 + 6 = 18 ∧ 18 / 10 = 1 ∧ 18 % 10 = 8 ∧ 8 ≠ 6 ∧ 6 + 6 + 6 ≠ st2 1 6 := by decide

/-- Kviz 5: 3 + 3 + 3 = 9 je enomestno.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-ba-3
besedilo: »$3 + 3 + 3 = 9$ je enomestno, $\overline{\mathrm{BA}}$ pa je dvomestno število.« -/
theorem kviz_ba_3 : 3 + 3 + 3 = 9 ∧ (Nat.digits 10 9).length = 1 ∧
    ∀ B A : ℕ, 1 ≤ B → B ≤ 9 → A ≤ 9 → (Nat.digits 10 (st2 B A)).length = 2 := by
  refine ⟨rfl, by simp, fun B A h1 h2 h3 => ?_⟩
  rw [(zapis_stevk B A 0 h1 h2 h3 (by norm_num)).1]; rfl

example := kviz_ba_3.2.2 9 3 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5: 3A = 10B + A je 2A = 10B, A = 5B; edini števki (B ≠ 0) sta A = 5, B = 1: 5 + 5 + 5 = 15.
trditev: MAT-TEK-OS/stevilske-uganke-in-zapisi#kviz-ba
besedilo: »Z mestnimi vrednostmi: $3\mathrm{A} = 10\mathrm{B} + \mathrm{A}$, torej $2\mathrm{A} = 10\mathrm{B}$ in $\mathrm{A} = 5\mathrm{B}$. Edina števka je $\mathrm{A} = 5$ pri $\mathrm{B} = 1$: $5 + 5 + 5 = 15$.« -/
theorem kviz_ba (A B : ℕ) : (A + A + A = st2 B A ↔ 3 * A = 10 * B + A) ∧ (3 * A = 10 * B + A ↔ 2 * A = 10 * B) ∧
    (2 * A = 10 * B ↔ A = 5 * B) ∧ (A ≤ 9 ∧ 1 ≤ B ∧ A + A + A = st2 B A ↔ A = 5 ∧ B = 1) ∧ 5 + 5 + 5 = 15 := by
  rw [st2_vrednost]; omega

end Evklid.Lekcije.MAT_TEK_OS.StevilskeUgankeInZapisi
