/-
vir: content/lessons/MAT-OS-9/linearne-enacbe-z-ulomki.md
sha256: 50c9a107b89820b88b899e3b9ee53ac73596dfce03c33422b7c0d4dfa41f3db4
Model: neznanka x je realno število, enote (€, milijoni km, litri) so izpuščene. Vsak korak rešitve je dokazan kot ↔
(prejšnja in nova enačba imata natanko iste rešitve). Najmanjši skupni večkratnik je najmanjši element množice pozitivnih
skupnih večkratnikov (`IsLeast`).
Ni v Leanu: simulacija s tehtnico in risba traku kot sliki (dokazan je račun traku: 1 − ½ − ⅓ = ⅙,
3 + 2 + 1 = 6, x/6 = 40 ⇔ x = 240); postopek v šestih korakih in nasveti (»hitro se zmotiš«, »najmanj
priložnosti za napako«, »preizkus je kontrola postopka«, »napaka v predznaku se pokaže šele pri preizkusu«)
kot navodila; Premisli »zakaj preizkus v prvotni enačbi« je dokazan na Matičevem primeru (napačna enačba
x + 3 = 5 ima rešitev 2, ki prvotni ne ustreza); besedilne naloge (teleskop, sonda, voda) kot modeli: dokazana
je enačba, ki jo lekcija zapiše; ocena v Preveri se 2 je dokazana kot konkretne neenakosti (2/3 + 2/4 = 7/6,
50/3 > 16 > 7, x/3 + x/4 = 7x/12 > x/2, rešitev 12 < 14); vprašanja in ponujeni odgovori kviza (dokazano je, da
napačne vrednosti niso pravilne).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.LinearneEnacbeZUlomki

/-! ## Zakaj se tega učimo in Razlaga 5: teleskop -/

/-- Zakaj se tega učimo: pri ceni x manjka 40 €, ko odštejemo polovico in tretjino cene, natanko tedaj, ko polovica, tretjina
in 40 € skupaj dajo celo ceno.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#teleskop-enacba
besedilo: »$$\frac{x}{2}+\frac{x}{3}+40=x$$« -/
theorem teleskop_enacba (x : ℝ) : x - 1 / 2 * x - 1 / 3 * x = 40 ↔ x / 2 + x / 3 + 40 = x :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Zakaj se tega učimo in Razlaga 5: x/2 + x/3 + 40 = x ⇔ (·6) 3x + 2x + 240 = 6x ⇔ 5x + 240 = 6x ⇔
x = 240 (teleskop stane 240 €, edina rešitev).
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#teleskop
besedilo: »Za teleskop: množimo s $6$, dobimo $3x+2x+240=6x$, torej $5x+240=6x$ in $x=240$.« -/
theorem teleskop (x : ℝ) : x / 2 + x / 3 + 40 = x ↔ x = 240 := by
  calc x / 2 + x / 3 + 40 = x ↔ 3 * x + 2 * x + 240 = 6 * x := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 5 * x + 240 = 6 * x := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 240 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 5 (preizkus): 240/2 + 240/3 + 40 = 120 + 80 + 40 = 240.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#teleskop-preizkus
besedilo: »Preizkus: $\dfrac{240}{2}+\dfrac{240}{3}+40=120+80+40=240$.« -/
theorem teleskop_preizkus : (240:ℝ) / 2 + 240 / 3 + 40 = 240 := by
  calc (240:ℝ) / 2 + 240 / 3 + 40 = 120 + 80 + 40 := by norm_num
    _ = 240 := by norm_num

/-- Na sliki: množenje enačbe s 6 da namesto polovice 3 in namesto tretjine 2 cela dela od 6: x/2 + x/3 + 40 = x ima iste
rešitve kot 3x + 2x + 240 = 6x.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#trak-mnozenje
besedilo: »Množenje enačbe s $6$ naredi isto: namesto »polovice« in »tretjine« šteješ cele dele, $3x+2x+240=6x$« -/
theorem trak_mnozenje (x : ℝ) : 6 * (x / 2) = 3 * x ∧ 6 * (x / 3) = 2 * x ∧ (6:ℝ) * 40 = 240 ∧
    (x / 2 + x / 3 + 40 = x ↔ 3 * x + 2 * x + 240 = 6 * x) :=
  ⟨by ring, by ring, by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Na sliki: polovica so 3 deli, tretjina 2 dela od 6; ostane 1 − ½ − ⅓ = ⅙ (1 del); en del je 40 €, zato
x/6 = 40 ⇔ x = 6·40 = 240.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#trak
besedilo: »Polovica so $3$ deli, tretjina $2$ dela. Ostane natanko $1$ del, ki je vreden $40\,€$. Ves trak ima $6$ delov, torej je cena $6\cdot 40=240\,€$.« -/
theorem trak (x : ℝ) :
    (1:ℝ) / 2 = 3 / 6 ∧ (1:ℝ) / 3 = 2 / 6 ∧ (1:ℝ) - 1 / 2 - 1 / 3 = 1 / 6 ∧ (3:ℕ) + 2 + 1 = 6 ∧
      (x / 6 = 40 ↔ x = 6 * 40) ∧ (6:ℝ) * 40 = 240 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-! ## Razlaga 1 in Bolj natančno: ekvivalentna enačba -/

/-- Razlaga 1 in Bolj natančno: pri k ≠ 0 je A = B ⇔ kA = kB (enačbi imata natanko iste rešitve).
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#mnozenje-ekvivalentno
besedilo: »Če obe strani enačbe pomnožimo z istim številom, ki ni $0$, dobimo ekvivalentno enačbo.« -/
theorem mnozenje_ekvivalentno (k A B : ℝ) (hk : k ≠ 0) : A = B ↔ k * A = k * B :=
  (mul_right_inj' hk).symm

/-- Predpostavka `mnozenje_ekvivalentno` se da izpolniti (k = 6). -/
example := mnozenje_ekvivalentno 6 (12 / 3 + 12 / 6) 6 (by norm_num)

/-- Bolj natančno: iz A = B sledi kA = kB za vsak k.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#mnozenje
besedilo: »Če je $A=B$, je tudi $k\cdot A=k\cdot B$ za vsako število $k$.« -/
theorem mnozenje (k A B : ℝ) (h : A = B) : k * A = k * B := by rw [h]

/-- Predpostavka `mnozenje` se da izpolniti (A = B = 1). -/
example := mnozenje 6 (4 / 2) 2 (by norm_num)

/-- Bolj natančno: pri k = 0 dobimo 0 = 0 za vsak x (tudi tam, kjer A ≠ B): informacija se izgubi.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#mnozenje-z-0
besedilo: »z $0$ bi dobili $0=0$, kar velja za vsak $x$, in izgubili bi vso informacijo« -/
theorem mnozenje_z_0 : (∀ A B : ℝ, 0 * A = 0 * B) ∧ (0:ℝ) * 1 = 0 * 2 ∧ (1:ℝ) ≠ 2 := by
  refine ⟨fun A B => by ring, by norm_num, by norm_num⟩

/-- Razlaga 1: x/2 = 4 ⇔ (·2) x = 8.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#razlaga1
besedilo: »Enačba $\dfrac{x}{2}=4$ ima rešitev $8$. Ko obe strani pomnožimo z $2$, dobimo $x=8$: rešitev je ista.« -/
theorem razlaga1 (x : ℝ) : x / 2 = 4 ↔ x = 8 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 1, hitro preverjanje: 10x = 30 ima isto (edino) rešitev kot x = 3.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#razlaga1-preverjanje
besedilo: »Da: prva je druga, pomnožena z $10$.« -/
theorem razlaga1_preverjanje (x : ℝ) : 10 * x = 30 ↔ x = 3 := ⟨fun h => by linarith, fun h => by linarith⟩

/-! ## Razlaga 2 in Bolj natančno: najmanjši skupni večkratnik -/

/-- Razlaga 2 in primeri: lcm(2, 3) = 6, lcm(2, 3, 4) = 12, lcm(4, 6) = 12, lcm(3, 5) = 15,
lcm(4, 6, 2, 3) = 12.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#nsv
besedilo: »Za imenovalca $2$ in $3$ v enačbi s teleskopom je to $6$. Za imenovalce $2$, $3$ in $4$ je to $12$.« -/
theorem nsv :
    Nat.lcm 2 3 = 6 ∧ Nat.lcm (Nat.lcm 2 3) 4 = 12 ∧ Nat.lcm 4 6 = 12 ∧ Nat.lcm 3 5 = 15 ∧
      Nat.lcm (Nat.lcm (Nat.lcm 4 6) 2) 3 = 12 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Razlaga 2: tudi 24 je skupni večkratnik 2, 3 in 4 (deluje), a ni najmanjši (12 < 24); pri 4 in 6
je 12 deljivo s 4 in 6.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#nsv-24
besedilo: »Deloval bi tudi večji skupni večkratnik, na primer $24$, a bi dobili večja števila.« -/
theorem nsv_24 : 2 ∣ 24 ∧ 3 ∣ 24 ∧ 4 ∣ 24 ∧ 12 < 24 ∧ 4 ∣ 12 ∧ 6 ∣ 12 := by decide

/-- Razlaga 2 in Bolj natančno: lcm(a, b) je najmanjši pozitiven skupni večkratnik (deli vsakega).
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#nsv-najmanjsi
besedilo: »Vzamemo najmanjše tako število, **najmanjši skupni večkratnik**.« -/
theorem nsv_najmanjsi (a b c : ℕ) (hc : 0 < c) (ha : a ∣ c) (hb : b ∣ c) : Nat.lcm a b ≤ c :=
  Nat.le_of_dvd hc (Nat.lcm_dvd ha hb)

/-- Predpostavke `nsv_najmanjsi` se dajo izpolniti (a = 2, b = 3, c = 24). -/
example := nsv_najmanjsi 2 3 24 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: vsak skupni večkratnik c odpravi ulomek z imenovalcem d (d ∣ c, d ≠ 0): c·(a/d) = m·a
za celo število m = c/d.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#vecekratnik-odpravi
besedilo: »Vsak skupni večkratnik odpravi ulomke, ker se z njim pokrajša vsak imenovalec.« -/
theorem vecekratnik_odpravi (c d : ℕ) (hd : d ≠ 0) (h : d ∣ c) (a : ℝ) :
    ∃ m : ℕ, (c:ℝ) * (a / d) = m * a := by
  obtain ⟨m, rfl⟩ := h
  refine ⟨m, ?_⟩
  have : (d:ℝ) ≠ 0 := by exact_mod_cast hd
  push_cast
  field_simp

/-- Predpostavki `vecekratnik_odpravi` se dasta izpolniti (d = 4, c = 12). -/
example := vecekratnik_odpravi 12 4 (by norm_num) (by norm_num) 5

/-! ## Razlaga 3 in 4: vsak člen, oklepaji -/

/-- Razlaga 3 (tabela): 12·(x/4) = 3x, 12·((x + 1)/3) = 4(x + 1), 12·5 = 60.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#tabela
besedilo: »| $\dfrac{x}{4}$ | $12\cdot\dfrac{x}{4}$ | $3x$ | | $\dfrac{x+1}{3}$ | $12\cdot\dfrac{x+1}{3}$ | $4(x+1)$ | | $5$ | $12\cdot 5$ | $60$ |« -/
theorem tabela (x : ℝ) : 12 * (x / 4) = 3 * x ∧ 12 * ((x + 1) / 3) = 4 * (x + 1) ∧ (12:ℝ) * 5 = 60 := by
  refine ⟨by ring, by ring, by norm_num⟩

/-- Razlaga 4: 12·((x − 2)/6) = 2(x − 2) = 2x − 4 in −2(x − 2) = −2x + 4.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#razlaga4
besedilo: »Iz $12\cdot\dfrac{x-2}{6}$ dobimo $2(x-2)$, nato oklepaj odpravimo: $2x-4$. Oklepaj je posebej pomemben, kadar je pred ulomkom minus. Takrat minus spremeni predznak **vsakemu** členu v oklepaju: $-2(x-2)=-2x+4$.« -/
theorem razlaga4 (x : ℝ) : 12 * ((x - 2) / 6) = 2 * (x - 2) ∧ 2 * (x - 2) = 2 * x - 4 ∧
    -2 * (x - 2) = -2 * x + 4 := by
  refine ⟨by ring, by ring, by ring⟩

/-- Razlaga 4, hitro preverjanje: −6·((x + 1)/3) = −2(x + 1) = −2x − 2.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#razlaga4-preverjanje
besedilo: »Nastane $-2(x+1)=-2x-2$.« -/
theorem razlaga4_preverjanje (x : ℝ) : -6 * ((x + 1) / 3) = -2 * (x + 1) ∧ -2 * (x + 1) = -2 * x - 2 := by
  refine ⟨by ring, by ring⟩

/-- Razlaga 3, Premisli; Pogoste napake 1; Preveri se 3: x/2 + 3 = 5 ⇔ (·2, vsak člen) x + 6 = 10 ⇔ x = 4;
preizkus 4/2 + 3 = 5. Matičev x = 2 ni rešitev (2/2 + 3 = 4 ≠ 5), čeprav reši napačno enačbo x + 3 = 5.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#matic
besedilo: »Pri $x=2$ je leva stran $\dfrac{2}{2}+3=4$, ne $5$. Matic je pozabil pomnožiti člena $3$ in $5$. Pravilno je $x+6=10$, torej $x=4$; preizkus: $\dfrac{4}{2}+3=5$.« -/
theorem matic (x : ℝ) :
    (x / 2 + 3 = 5 ↔ x + 6 = 10) ∧ (x + 6 = 10 ↔ x = 4) ∧ (4:ℝ) / 2 + 3 = 5 ∧
      (2:ℝ) / 2 + 3 = 4 ∧ (4:ℝ) ≠ 5 ∧ (x + 3 = 5 ↔ x = 2) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num, by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Razlaga 3, Premisli: Matic pomnoži z 2 samo ulomek; dobi x + 3 = 5 z rešitvijo x = 2, ki prvotne enačbe ne reši.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#matic-napaka
besedilo: »Matic je enačbo $\dfrac{x}{2}+3=5$ pomnožil z $2$ in dobil $x+3=5$, torej $x=2$« -/
theorem matic_napaka (x : ℝ) : (2 * (x / 2) + 3 = 5 ↔ x + 3 = 5) ∧ (x + 3 = 5 ↔ x = 2) ∧ ¬ ((2:ℝ) / 2 + 3 = 5) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Pogoste napake 1: x + 3 = 5 ni ekvivalentna enačbi x/2 + 3 = 5 (rešitvi 2 in 4); pravilno pomnožena z 2 (tudi 3 in 5)
da x + 6 = 10, ki ima isto rešitev.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#napaka-pozabljen-clen
besedilo: »Pri $\dfrac{x}{2}+3=5$ tako dobi $x+3=5$. To ni ekvivalentna enačba, ker leva in desna stran nista pomnoženi celi. Pravilno: z $2$ pomnoži tudi $3$ in $5$, torej $x+6=10$.« -/
theorem napaka_pozabljen_clen : {x : ℝ | x / 2 + 3 = 5} = {4} ∧ {x : ℝ | x + 3 = 5} = {2} ∧
    ({x : ℝ | x / 2 + 3 = 5} ≠ {x : ℝ | x + 3 = 5}) ∧ {x : ℝ | x + 6 = 10} = {x : ℝ | x / 2 + 3 = 5} := by
  have h1 : {x : ℝ | x / 2 + 3 = 5} = {4} := by
    ext x; exact ((matic x).1.trans (matic x).2.1)
  have h2 : {x : ℝ | x + 3 = 5} = {2} := by
    ext x; exact (matic x).2.2.2.2.2
  refine ⟨h1, h2, ?_, by ext x; exact (matic x).1.symm⟩
  rw [h1, h2]
  intro h
  have h4 : (4:ℝ) ∈ ({2} : Set ℝ) := h ▸ rfl
  norm_num at h4

/-- Pogoste napake 2: −(x − 2) = −x + 2, nikoli −x − 2.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#napaka-minus
besedilo: »Minus pa velja za cel števec, ne le za $x$. Pravilno: $-(x-2)=-x+2$.« -/
theorem napaka_minus (x : ℝ) : -(x - 2) = -x + 2 ∧ -(x - 2) ≠ -x - 2 := by
  refine ⟨by ring, fun h => by linarith⟩

/-- Pogoste napake 3: 12·((3x − 1)/4) = 3(3x − 1) = 9x − 3, nikoli 9x − 1.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#napaka-krajsanje
besedilo: »S $3$ pa je treba pomnožiti cel števec. Pravilno: $3(3x-1)=9x-3$.« -/
theorem napaka_krajsanje (x : ℝ) :
    12 * ((3 * x - 1) / 4) = 3 * (3 * x - 1) ∧ 3 * (3 * x - 1) = 9 * x - 3 ∧ 9 * x - 3 ≠ 9 * x - 1 := by
  refine ⟨by ring, by ring, fun h => by linarith⟩

/-- Pogoste napake 4 (množenje samo ene strani): pri x/3 + x/2 = 5 bi 6·(x/3 + x/2) = 5 dalo x = 1, ki ni
rešitev prvotne enačbe (1/3 + 1/2 ≠ 5).
pomozno – lekcija napako opiše splošno; enačbe x/3 + x/2 = 5 z napačno rešitvijo x = 1 ne zapiše -/
theorem napaka_ena_stran (x : ℝ) : (6 * (x / 3 + x / 2) = 5 ↔ x = 1) ∧ (1:ℝ) / 3 + 1 / 2 ≠ 5 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-! ## Bolj natančno: distributivnost -/

/-- Bolj natančno: 6(x/3 + x/2) = 6·(x/3) + 6·(x/2) = 2x + 3x.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#distributivnost
besedilo: »6\left(\frac{x}{3}+\frac{x}{2}\right)=6\cdot\frac{x}{3}+6\cdot\frac{x}{2}=2x+3x« -/
theorem distributivnost (x : ℝ) : 6 * (x / 3 + x / 2) = 2 * x + 3 * x := by
  calc 6 * (x / 3 + x / 2) = 6 * (x / 3) + 6 * (x / 2) := by ring
    _ = 2 * x + 3 * x := by ring

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: 6 je najmanjše pozitivno število, deljivo s 3 in z 2.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer1-nsv
besedilo: »Najmanjši skupni večkratnik števil $3$ in $2$ je $6$, ker je to najmanjše število, deljivo z obema.« -/
theorem primer1_nsv : Nat.lcm 3 2 = 6 ∧ IsLeast {n : ℕ | 0 < n ∧ 3 ∣ n ∧ 2 ∣ n} 6 :=
  ⟨by norm_num, ⟨by norm_num, by norm_num, by norm_num⟩, fun n ⟨h0, h1, h2⟩ => by omega⟩

/-- Primer 1, korak 2: pomnožena s 6 (vsak člen) ima enačba iste rešitve kot prvotna.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer1-korak2
besedilo: »$$6\cdot\frac{x}{3}+6\cdot\frac{x}{2}=6\cdot 5$$« -/
theorem primer1_korak2 (x : ℝ) : x / 3 + x / 2 = 5 ↔ 6 * (x / 3) + 6 * (x / 2) = 6 * 5 := by
  rw [mnozenje_ekvivalentno 6 _ _ (by norm_num), mul_add]

/-- Primer 1, korak 3: po krajšanju je 2x + 3x = 30.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer1-korak3
besedilo: »Pokrajšamo: $2x+3x=30$.« -/
theorem primer1_korak3 (x : ℝ) : 6 * (x / 3) + 6 * (x / 2) = 6 * 5 ↔ 2 * x + 3 * x = 30 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 1, korak 4: združena člena dasta 5x = 30.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer1-korak4
besedilo: »Združimo člene z $x$: $5x=30$.« -/
theorem primer1_korak4 (x : ℝ) : 2 * x + 3 * x = 30 ↔ 5 * x = 30 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 1, korak 5: delimo s 5: 5x = 30 natanko pri x = 6.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer1-korak5
besedilo: »Delimo s $5$, da ostane $x$ sam: $x=6$.« -/
theorem primer1_korak5 (x : ℝ) : 5 * x = 30 ↔ x = 6 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 1: x/3 + x/2 = 5 ⇔ 6·(x/3) + 6·(x/2) = 6·5 ⇔ 2x + 3x = 30 ⇔ 5x = 30 ⇔ x = 6.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer1
besedilo: »Odgovor: rešitev enačbe je $x=6$.« -/
theorem primer1 (x : ℝ) : x / 3 + x / 2 = 5 ↔ x = 6 := by
  calc x / 3 + x / 2 = 5 ↔ 6 * (x / 3) + 6 * (x / 2) = 6 * 5 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 2 * x + 3 * x = 30 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 5 * x = 30 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 6 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 1, korak 6 (preizkus): 6/3 + 6/2 = 2 + 3 = 5.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer1-preizkus
besedilo: »leva stran je $\dfrac{6}{3}+\dfrac{6}{2}=2+3=5$, desna stran je $5$« -/
theorem primer1_preizkus : (6:ℝ) / 3 + 6 / 2 = 5 := by
  calc (6:ℝ) / 3 + 6 / 2 = 2 + 3 := by norm_num
    _ = 5 := by norm_num

/-- Primer 2, korak 1: 6 je najmanjše pozitivno število, deljivo z 2 in s 3.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer2-nsv
besedilo: »Najmanjši skupni večkratnik števil $2$ in $3$ je $6$.« -/
theorem primer2_nsv : IsLeast {n : ℕ | 0 < n ∧ 2 ∣ n ∧ 3 ∣ n} 6 :=
  ⟨⟨by norm_num, by norm_num, by norm_num⟩, fun n ⟨h0, h1, h2⟩ => by omega⟩

/-- Primer 2, korak 2: množenje vsakega člena s 6 (tudi 1 na desni) ne spremeni rešitev.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer2-korak2
besedilo: »$$6\cdot\frac{x+1}{2}-6\cdot\frac{2x-1}{3}=6\cdot 1$$« -/
theorem primer2_korak2 (x : ℝ) :
    (x + 1) / 2 - (2 * x - 1) / 3 = 1 ↔ 6 * ((x + 1) / 2) - 6 * ((2 * x - 1) / 3) = 6 * 1 := by
  rw [mnozenje_ekvivalentno 6 _ _ (by norm_num), mul_sub]

/-- Primer 2, korak 3: krajšanje s števcema v oklepaju: 6·(x + 1)/2 = 3(x + 1), 6·(2x − 1)/3 = 2(2x − 1).
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer2-korak3
besedilo: »Pokrajšamo in števce zapišemo v oklepaj, ker sta vsoti oziroma razliki: $3(x+1)-2(2x-1)=6$.« -/
theorem primer2_korak3 (x : ℝ) : 6 * ((x + 1) / 2) = 3 * (x + 1) ∧ 6 * ((2 * x - 1) / 3) = 2 * (2 * x - 1) ∧
    ((x + 1) / 2 - (2 * x - 1) / 3 = 1 ↔ 3 * (x + 1) - 2 * (2 * x - 1) = 6) :=
  ⟨by ring, by ring, fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, korak 4: −2 pred oklepajem spremeni predznak obema členoma: −2(2x − 1) = −4x + 2, dobimo 3x + 3 − 4x + 2 = 6.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer2-korak4
besedilo: »Odpravimo oklepaje. Pred drugim oklepajem je $-2$, zato se predznak spremeni obema členoma v njem: $3x+3-4x+2=6$.« -/
theorem primer2_korak4 (x : ℝ) : -2 * (2 * x - 1) = -4 * x + 2 ∧
    (3 * (x + 1) - 2 * (2 * x - 1) = 6 ↔ 3 * x + 3 - 4 * x + 2 = 6) :=
  ⟨by ring, fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, korak 5: 3x + 3 − 4x + 2 = 6 ↔ −x + 5 = 6 ↔ −x = 1 ↔ x = −1.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer2-korak5
besedilo: »Združimo: $-x+5=6$, torej $-x=1$ in $x=-1$.« -/
theorem primer2_korak5 (x : ℝ) : (3 * x + 3 - 4 * x + 2 = 6 ↔ -x + 5 = 6) ∧ (-x + 5 = 6 ↔ -x = 1) ∧ (-x = 1 ↔ x = -1) := by
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2: (x + 1)/2 − (2x − 1)/3 = 1 ⇔ 6·(x + 1)/2 − 6·(2x − 1)/3 = 6·1 ⇔ 3(x + 1) − 2(2x − 1) = 6 ⇔
3x + 3 − 4x + 2 = 6 ⇔ −x + 5 = 6 ⇔ −x = 1 ⇔ x = −1.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer2
besedilo: »Odgovor: rešitev enačbe je $x=-1$.« -/
theorem primer2 (x : ℝ) : (x + 1) / 2 - (2 * x - 1) / 3 = 1 ↔ x = -1 := by
  calc (x + 1) / 2 - (2 * x - 1) / 3 = 1 ↔ 6 * ((x + 1) / 2) - 6 * ((2 * x - 1) / 3) = 6 * 1 :=
        ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 3 * (x + 1) - 2 * (2 * x - 1) = 6 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 3 * x + 3 - 4 * x + 2 = 6 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ -x + 5 = 6 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ -x = 1 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = -1 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, korak 6 (preizkus): (−1 + 1)/2 − (2·(−1) − 1)/3 = 0/2 − (−3)/3 = 0 − (−1) = 1.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer2-preizkus
besedilo: »leva stran je $\dfrac{-1+1}{2}-\dfrac{2\cdot(-1)-1}{3}=\dfrac{0}{2}-\dfrac{-3}{3}=0-(-1)=1$, desna stran je $1$« -/
theorem primer2_preizkus : ((-1:ℝ) + 1) / 2 - (2 * (-1) - 1) / 3 = 1 := by
  calc ((-1:ℝ) + 1) / 2 - (2 * (-1) - 1) / 3 = 0 / 2 - (-3) / 3 := by norm_num
    _ = 0 - (-1) := by norm_num
    _ = 1 := by norm_num

/-- Primer 3, obrazec: tretjina poti, dve petini poti in ostanek 120 so skupaj vsa pot x natanko tedaj, ko velja
x/3 + 2x/5 + 120 = x.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-obrazec
besedilo: »Prvi del, drugi del in ostanek skupaj dajo vso pot: $\dfrac{x}{3}+\dfrac{2x}{5}+120=x$« -/
theorem primer3_obrazec (x : ℝ) : 1 / 3 * x + 2 / 5 * x + 120 = x ↔ x / 3 + 2 * x / 5 + 120 = x :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 1: po odštetih delih prvega in drugega leta ostane 120 natanko tedaj, ko deli skupaj dajo celoto.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-korak1
besedilo: »Zapišemo enačbo, ker deli skupaj dajo celoto: $\dfrac{x}{3}+\dfrac{2x}{5}+120=x$.« -/
theorem primer3_korak1 (x : ℝ) : x - 1 / 3 * x - 2 / 5 * x = 120 ↔ x / 3 + 2 * x / 5 + 120 = x :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 2: 15 je najmanjše pozitivno število, deljivo s 3 in s 5.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-nsv
besedilo: »Najmanjši skupni večkratnik števil $3$ in $5$ je $15$.« -/
theorem primer3_nsv : IsLeast {n : ℕ | 0 < n ∧ 3 ∣ n ∧ 5 ∣ n} 15 :=
  ⟨⟨by norm_num, by norm_num, by norm_num⟩, fun n ⟨h0, h1, h2⟩ => by omega⟩

/-- Primer 3, korak 3: vsak člen, pomnožen s 15: 5x, 6x, 1800 in 15x; enačba ima iste rešitve.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-korak3
besedilo: »Vsak člen pomnožimo s $15$, tudi $120$ in $x$ na desni: $5x+6x+1800=15x$.« -/
theorem primer3_korak3 (x : ℝ) : 15 * (x / 3) = 5 * x ∧ 15 * (2 * x / 5) = 6 * x ∧ (15:ℝ) * 120 = 1800 ∧
    (x / 3 + 2 * x / 5 + 120 = x ↔ 5 * x + 6 * x + 1800 = 15 * x) :=
  ⟨by ring, by ring, by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 4: združena člena dasta 11x + 1800 = 15x.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-korak4
besedilo: »Združimo: $11x+1800=15x$.« -/
theorem primer3_korak4 (x : ℝ) : 5 * x + 6 * x + 1800 = 15 * x ↔ 11 * x + 1800 = 15 * x :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 5: odštejemo 11x na obeh straneh: 1800 = 4x.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-korak5
besedilo: »Odštejemo $11x$ na obeh straneh, da so členi z $x$ samo na eni strani: $1800=4x$.« -/
theorem primer3_korak5 (x : ℝ) : 11 * x + 1800 = 15 * x ↔ 1800 = 4 * x :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 6: delimo s 4: 1800 = 4x natanko pri x = 450.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-korak6
besedilo: »Delimo s $4$: $x=450$.« -/
theorem primer3_korak6 (x : ℝ) : 1800 = 4 * x ↔ x = 450 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3: x/3 + 2x/5 + 120 = x ⇔ (·15) 5x + 6x + 1800 = 15x ⇔ 11x + 1800 = 15x ⇔ 1800 = 4x ⇔ x = 450
(vsa pot je 450 milijonov km, edina rešitev).
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3
besedilo: »Odgovor: vsa pot sonde je dolga $450$ milijonov kilometrov.« -/
theorem primer3 (x : ℝ) : x / 3 + 2 * x / 5 + 120 = x ↔ x = 450 := by
  calc x / 3 + 2 * x / 5 + 120 = x ↔ 5 * x + 6 * x + 1800 = 15 * x :=
        ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 11 * x + 1800 = 15 * x := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 1800 = 4 * x := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 450 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 7 (preizkus): 450/3 = 150, 2·450/5 = 180, 150 + 180 + 120 = 450.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer3-preizkus
besedilo: »Preizkus: $\dfrac{450}{3}=150$, $\dfrac{2\cdot 450}{5}=180$ in $150+180+120=450$.« -/
theorem primer3_preizkus : (450:ℝ) / 3 = 150 ∧ 2 * (450:ℝ) / 5 = 180 ∧ (150:ℝ) + 180 + 120 = 450 := by
  norm_num

/-- Primer 4, korak 1: 12 je najmanjše pozitivno število, deljivo s 4, 6, 2 in 3.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer4-nsv
besedilo: »Najmanjši skupni večkratnik števil $4$, $6$, $2$ in $3$ je $12$.« -/
theorem primer4_nsv : IsLeast {n : ℕ | 0 < n ∧ 4 ∣ n ∧ 6 ∣ n ∧ 2 ∣ n ∧ 3 ∣ n} 12 :=
  ⟨⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩, fun n ⟨h0, h1, h2, _, _⟩ => by omega⟩

/-- Primer 4, korak 2: množenje vsakega člena z 12 in krajšanje da enačbo z istimi rešitvami 3(3x − 1) − 2(x − 2) = 6x + 4.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer4-korak2
besedilo: »Vsak člen pomnožimo z $12$ in pokrajšamo: $3(3x-1)-2(x-2)=6x+4$.« -/
theorem primer4_korak2 (x : ℝ) : 12 * ((3 * x - 1) / 4) = 3 * (3 * x - 1) ∧ 12 * ((x - 2) / 6) = 2 * (x - 2) ∧
    12 * (x / 2) = 6 * x ∧ (12:ℝ) * (1 / 3) = 4 ∧
    ((3 * x - 1) / 4 - (x - 2) / 6 = x / 2 + 1 / 3 ↔ 3 * (3 * x - 1) - 2 * (x - 2) = 6 * x + 4) :=
  ⟨by ring, by ring, by ring, by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Primer 4, korak 3: −2(x − 2) = −2x + 4 (oba predznaka se spremenita), dobimo 9x − 3 − 2x + 4 = 6x + 4.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer4-korak3
besedilo: »Odpravimo oklepaje; minus pred drugim oklepajem spremeni oba predznaka: $9x-3-2x+4=6x+4$.« -/
theorem primer4_korak3 (x : ℝ) : -2 * (x - 2) = -2 * x + 4 ∧
    (3 * (3 * x - 1) - 2 * (x - 2) = 6 * x + 4 ↔ 9 * x - 3 - 2 * x + 4 = 6 * x + 4) :=
  ⟨by ring, fun h => by linarith, fun h => by linarith⟩

/-- Primer 4, korak 4: leva stran 9x − 3 − 2x + 4 je 7x + 1, zato dobimo 7x + 1 = 6x + 4.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer4-korak4
besedilo: »Poenostavimo levo stran: $7x+1=6x+4$.« -/
theorem primer4_korak4 (x : ℝ) : 9 * x - 3 - 2 * x + 4 = 7 * x + 1 ∧
    (9 * x - 3 - 2 * x + 4 = 6 * x + 4 ↔ 7 * x + 1 = 6 * x + 4) :=
  ⟨by ring, fun h => by linarith, fun h => by linarith⟩

/-- Primer 4 in Premisli: (3x − 1)/4 − (x − 2)/6 = x/2 + 1/3 ⇔ (·12) 3(3x − 1) − 2(x − 2) = 6x + 4 ⇔
9x − 3 − 2x + 4 = 6x + 4 ⇔ 7x + 1 = 6x + 4 ⇔ 7x − 6x = 4 − 1 ⇔ x = 3.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer4
besedilo: »$7x-6x=4-1$, torej $x=3$.« -/
theorem primer4 (x : ℝ) : (3 * x - 1) / 4 - (x - 2) / 6 = x / 2 + 1 / 3 ↔ x = 3 := by
  calc (3 * x - 1) / 4 - (x - 2) / 6 = x / 2 + 1 / 3 ↔ 3 * (3 * x - 1) - 2 * (x - 2) = 6 * x + 4 :=
        ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 9 * x - 3 - 2 * x + 4 = 6 * x + 4 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 7 * x + 1 = 6 * x + 4 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 7 * x - 6 * x = 4 - 1 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 3 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 4, Premisli (preizkus): leva (3·3 − 1)/4 − (3 − 2)/6 = 2 − 1/6 = 11/6, desna 3/2 + 1/3 =
9/6 + 2/6 = 11/6.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#primer4-preizkus
besedilo: »leva stran je $\dfrac{3\cdot 3-1}{4}-\dfrac{3-2}{6}=2-\dfrac{1}{6}=\dfrac{11}{6}$, desna stran je $\dfrac{3}{2}+\dfrac{1}{3}=\dfrac{9}{6}+\dfrac{2}{6}=\dfrac{11}{6}$« -/
theorem primer4_preizkus :
    ((3:ℝ) * 3 - 1) / 4 - (3 - 2) / 6 = 11 / 6 ∧ (3:ℝ) / 2 + 1 / 3 = 11 / 6 := by
  constructor
  · calc ((3:ℝ) * 3 - 1) / 4 - (3 - 2) / 6 = 2 - 1 / 6 := by norm_num
      _ = 11 / 6 := by norm_num
  · calc (3:ℝ) / 2 + 1 / 3 = 9 / 6 + 2 / 6 := by norm_num
      _ = 11 / 6 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 1: 6·(x/2) = 3x, 6·(2/3) = 4, 6·(5/6) = 5, zato je pravilna C (3x + 4 = 5); A ima 2 ≠ 4,
B ima desno 5/6 ≠ 5. Enačba je ekvivalentna C.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri1
besedilo: »$6\cdot\dfrac{x}{2}=3x$, $6\cdot\dfrac{2}{3}=4$ in $6\cdot\dfrac{5}{6}=5$, torej $3x+4=5$.« -/
theorem preveri1 (x : ℝ) :
    6 * (x / 2) = 3 * x ∧ (6:ℝ) * (2 / 3) = 4 ∧ (6:ℝ) * (5 / 6) = 5 ∧ (2:ℝ) ≠ 4 ∧ (5:ℝ) / 6 ≠ 5 ∧
      (x / 2 + 2 / 3 = 5 / 6 ↔ 3 * x + 4 = 5) := by
  refine ⟨by ring, by norm_num, by norm_num, by norm_num, by norm_num,
    ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Preveri se 1, napačni zapis A: 6 · (2/3) = 2 · 2 = 4, ne 6 : 3 = 2; enačba 3x + 2 = 5 ima zato drugo rešitev.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri1-a
besedilo: »Pri členu $\dfrac{2}{3}$ si $6$ le delil s $3$ in pozabil še pomnožiti s števcem $2$: $6\cdot\dfrac{2}{3}=2\cdot 2=4$.« -/
theorem preveri1_A : (6:ℝ) * (2 / 3) = 2 * 2 ∧ (2:ℝ) * 2 = 4 ∧ (6:ℝ) / 3 ≠ 4 ∧
    (∀ x : ℝ, x / 2 + 2 / 3 = 5 / 6 → 3 * x + 2 ≠ 5) :=
  ⟨by norm_num, by norm_num, by norm_num, fun x h h' => by linarith⟩

/-- Predpostavka v trditvi `preveri1_A` se da izpolniti (rešitev x = 1/3). -/
example := preveri1_A.2.2.2 (1 / 3) (by norm_num)

/-- Preveri se 2: x/3 + x/4 = 7 ⇔ 4x + 3x = 84 ⇔ 7x = 84 ⇔ x = 12; preizkus 12/3 + 12/4 = 4 + 3 = 7.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri2
besedilo: »množimo z $12$, $4x+3x=84$, $7x=84$, $x=12$; preizkus $4+3=7$.« -/
theorem preveri2 (x : ℝ) : x / 3 + x / 4 = 7 ↔ x = 12 := by
  calc x / 3 + x / 4 = 7 ↔ 4 * x + 3 * x = 84 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 7 * x = 84 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 12 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Preveri se 2 (preizkus in ocena): 12/3 + 12/4 = 4 + 3 = 7; tretjina in četrtina sta 7/12 > ½ števila
(pri x > 0); pri x = 2 je vsota 7/6 (≈ 1); 50/3 > 16 > 7; rešitev 12 < 14.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri2-ocena
besedilo: »Tretjina in četrtina skupaj sta malo več kot polovica števila. Polovica števila je malo manj kot $7$, torej je $x$ malo manj kot $14$.« -/
theorem preveri2_ocena :
    (12:ℝ) / 3 + 12 / 4 = 4 + 3 ∧ (4:ℝ) + 3 = 7 ∧ (∀ x : ℝ, x / 3 + x / 4 = 7 / 12 * x) ∧
      (1:ℝ) / 2 < 7 / 12 ∧ (2:ℝ) / 3 + 2 / 4 = 7 / 6 ∧ (16:ℝ) < 50 / 3 ∧ (7:ℝ) < 16 ∧ (12:ℝ) < 14 := by
  refine ⟨by norm_num, by norm_num, fun x => by ring, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-- Preveri se 3: vsak člen, pomnožen z 2: x/2 + 3 = 5 ↔ x + 6 = 10 ↔ x = 4; brez množenja 3 in 5 dobimo x + 3 = 5 in
x = 2, kar ni rešitev prvotne enačbe.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri3
besedilo: »Z $2$ pomnožimo vsak člen: $x+6=10$, $x=4$. Če $3$ in $5$ ne pomnožiš, dobiš $x+3=5$ in napačni $x=2$.« -/
theorem preveri3 (x : ℝ) : (x / 2 + 3 = 5 ↔ x + 6 = 10) ∧ (x + 6 = 10 ↔ x = 4) ∧ (x + 3 = 5 ↔ x = 2) ∧
    ¬ ((2:ℝ) / 2 + 3 = 5) :=
  ⟨(matic x).1, (matic x).2.1, (matic x).2.2.2.2.2, by norm_num⟩

/-- Preveri se 4: Nikina enačba x/2 − (x − 1)/3 = 2, pomnožena s 6, je 3x − 2(x − 1) = 12 (6·(x/2) = 3x,
6·((x − 1)/3) = 2(x − 1), 6·2 = 12); pri desni 12 bi dobili 72; 6·(x/3) = 2x ≠ 3x (pri x ≠ 0).
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri4
besedilo: »$6\cdot\dfrac{x}{2}=3x$, $6\cdot\dfrac{x-1}{3}=2(x-1)$ in $6\cdot 2=12$.« -/
theorem preveri4 (x : ℝ) :
    6 * (x / 2 - (x - 1) / 3) = 3 * x - 2 * (x - 1) ∧ (6:ℝ) * 2 = 12 ∧ (6:ℝ) * 12 = 72 ∧
      6 * (x / 3) = 2 * x ∧ (x ≠ 0 → 2 * x ≠ 3 * x) ∧
      (x / 2 - (x - 1) / 3 = 2 ↔ 3 * x - 2 * (x - 1) = 12) := by
  refine ⟨by ring, by norm_num, by norm_num, by ring, fun hx h => hx (by linarith),
    ⟨fun h => by linarith, fun h => by linarith⟩⟩
/-- Predpostavke trditve `preveri4` se dajo izpolniti. -/
example := (preveri4 10).2.2.2.2.1 (by norm_num)

/-- Preveri se 4, zamenjana imenovalca: 6 · (x/3) = 2x, kar je 3x le pri x = 0; enačba x/3 − (x − 1)/2 = 2, pomnožena s 6, je
2x − 3(x − 1) = 12.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri4-zamenjana
besedilo: »Imenovalca sta zamenjana: $6\cdot\dfrac{x}{3}=2x$, ne $3x$.« -/
theorem preveri4_zamenjana (x : ℝ) : 6 * (x / 3) = 2 * x ∧ (6 * (x / 3) = 3 * x ↔ x = 0) ∧
    (x / 3 - (x - 1) / 2 = 2 ↔ 2 * x - 3 * (x - 1) = 12) := by
  refine ⟨by ring, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Preveri se 5: x/2 + x/3 + 30 = x ⇔ 3x + 2x + 180 = 6x ⇔ x = 180; preizkus 90 + 60 + 30 = 180. Napačno
3x + 2x + 30 = 6x da x = 30; 30 l je šestina od 180, pet šestin od 36 pa je 30 (napačen odgovor 36).
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri5
besedilo: »$\dfrac{x}{2}+\dfrac{x}{3}+30=x$; množimo s $6$: $3x+2x+180=6x$, torej $x=180$. Preizkus: $90+60+30=180$.« -/
theorem preveri5 (x : ℝ) :
    (x / 2 + x / 3 + 30 = x ↔ 3 * x + 2 * x + 180 = 6 * x) ∧ (3 * x + 2 * x + 180 = 6 * x ↔ x = 180) ∧
      (180:ℝ) / 2 + 180 / 3 + 30 = 180 ∧ (90:ℝ) + 60 + 30 = 180 ∧ (3 * x + 2 * x + 30 = 6 * x ↔ x = 30) ∧
      (180:ℝ) / 6 = 30 ∧ (5:ℝ) / 6 * 36 = 30 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Preveri se 5, napačnih 30 litrov: brez množenja člena 30 dobimo 3x + 2x + 30 = 6x z rešitvijo x = 30, ki prvotne enačbe ne
reši; pravilno pomnožen člen je 6 · 30 = 180.
trditev: MAT-OS-9/linearne-enacbe-z-ulomki#preveri5-pozabljen
besedilo: »Pri množenju s $6$ si pozabil pomnožiti člen $30$: iz $3x+2x+30=6x$ dobiš napačni $x=30$.« -/
theorem preveri5_pozabljen (x : ℝ) : (3 * x + 2 * x + 30 = 6 * x ↔ x = 30) ∧ ¬ ((30:ℝ) / 2 + 30 / 3 + 30 = 30) ∧
    (6:ℝ) * 30 = 180 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_OS_9.LinearneEnacbeZUlomki
