/-
vir: content/lessons/MAT-OS-6/ulomek-kot-del-celote.md
sha256: 48dc1ef9838d4a028eae32487e0b3080e9f14a90e72e6ddff65da36d8aed7957
Model: `del a b c` je a delov od celote c, razdeljene na b enakih delov: a · (c : b). Ulomek a/b je `del a b 1` (celota 1,
enota na številski premici), kar je realno število a / b (`ulomek_je_del`). Mešano število c a/b je `mesano c a b` = c + a/b.
Lik z b enakimi deli je množica {0, …, b − 1}, pobarvani del njena podmnožica. Lega na premici se meri v kvadratkih:
točka a/b je pri a/b · (dolžina enote). Računi »7 : 4 = 1, ostanek 3« so deljenje z ostankom v ℕ. Enote (€, kvadratki, kocke)
so izpuščene. Lean: x/0 = 0, zato imajo splošne trditve pogoj, da imenovalec ni 0.
Ni v Leanu: zgodovina (Rhindov papirus), zgodbe in simulacija; imena delov (polovica, petina …) in branje ulomkov so
poimenovanja; risanje na liku in premici kot navodilo; »deli morajo biti enaki« je del definicije
(c : b); vprašanja in možnosti kviza (tudi Mihovi koraki), tabela simbolov (b ≠ 0 je pogoj izrekov).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.UlomekKotDelCelote

/-- a delov od celote c, razdeljene na b enakih delov. -/
noncomputable def del (a b c : ℝ) : ℝ := a * (c / b)

/-- Mešano število: c celih in a b-in. -/
noncomputable def mesano (c a b : ℝ) : ℝ := c + a / b

/-- Oznake (pomožno): izračun `del` je c · a : b.
pomozno -/
theorem del_racun (a b c : ℝ) : del a b c = a * c / b := by rw [del, mul_div_assoc]

/-! ## Razlaga -/

/-- Povzetek: b enakih delov velikosti 1/b sestavi celoto (b ≠ 0), ulomek a/b je a takih delov.
trditev: MAT-OS-6/ulomek-kot-del-celote#ulomek-je-del
besedilo: »Ulomek $\dfrac{a}{b}$ pomeni $a$ delov celote, razdeljene na $b$ enakih delov. Deli morajo biti enaki.« -/
theorem ulomek_je_del (a : ℕ) {b : ℕ} (hb : b ≠ 0) :
    ∑ _i : Fin b, (1 / b : ℝ) = 1 ∧ ∑ _i : Fin a, (1 / b : ℝ) = a / b ∧ del a b 1 = a / b := by
  have hb' : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hb
  refine ⟨?_, ?_, ?_⟩
  · simp [hb']
  · simp [div_eq_mul_inv]
  · rw [del]; ring

example := ulomek_je_del 3 (b := 5) (by norm_num)

/-- Razlaga 1: če je eden od štirih kosov pite večji od vsakega od drugih, je večji od četrtine, najmanjši od drugih treh pa
manjši od četrtine; vsi trije so zanesljivo manjši le, če so med seboj enaki (sicer ne nujno: 0,3 + 0,28 + 0,26 + 0,16).
trditev: MAT-OS-6/ulomek-kot-del-celote#veliki-kos
besedilo: »veliki kos je več kot četrtina, najmanjši pa manj« -/
theorem veliki_kos {x y z v : ℝ} (h : x + y + z + v = 1) (h1 : y < x) (h2 : z < x) (h3 : v < x) :
    1 / 4 < x ∧ min y (min z v) < 1 / 4 ∧ (y = z → z = v → y < 1 / 4) := by
  refine ⟨by linarith, ?_, fun _ _ => by linarith⟩
  rw [min_lt_iff, min_lt_iff]
  by_contra hc
  push Not at hc
  linarith [hc.1, hc.2.1, hc.2.2]

example := (veliki_kos (x := 0.4) (y := 0.2) (z := 0.2) (v := 0.2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).2.2 rfl rfl

/-- Manjši kosi niso nujno vsi manjši od četrtine: 0,3 + 0,28 + 0,26 + 0,16 = 1, a 0,28 ni manj kot 1/4. -/
example : (0.3 : ℝ) + 0.28 + 0.26 + 0.16 = 1 ∧ (0.28 : ℝ) < 0.3 ∧ (0.26 : ℝ) < 0.3 ∧ (0.16 : ℝ) < 0.3 ∧
    ¬ (0.28 : ℝ) < 1 / 4 := by norm_num

/-- Razlaga (premisli) in Pogoste napake: 1/4 > 1/8; splošno je pri enakem števcu a > 0 večji ulomek tisti z manjšim
imenovalcem, čeprav je 8 večje od 4.
trditev: MAT-OS-6/ulomek-kot-del-celote#vecji-imenovalec
besedilo: »Večji imenovalec pomeni več delov, zato je vsak manjši. Pravilno: pri enakem števcu je večji ulomek tisti z manjšim imenovalcem.« -/
theorem vecji_imenovalec {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a / b < a / c ↔ c < b) ∧ (1 / 8 : ℝ) < 1 / 4 ∧ (8 : ℝ) > 4 :=
  ⟨div_lt_div_iff_of_pos_left ha hb hc, by norm_num, by norm_num⟩

example := vecji_imenovalec (a := 1) (b := 8) (c := 4) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 2 (premisli): večji kos je 1/4, ker je delov manj; splošno je 1/b < 1/c za b > c > 0, čeprav je 8 > 4.
trditev: MAT-OS-6/ulomek-kot-del-celote#cetrtina-osmina
besedilo: »Večji je $\dfrac{1}{4}$. Pico razdelimo na manj delov, zato je vsak del večji. Večji imenovalec pomeni več delov in zato manjše kose, čeprav je $8$ večje od $4$.« -/
theorem cetrtina_osmina {b c : ℝ} (hc : 0 < c) (h : c < b) :
    (1 / 8 : ℝ) < 1 / 4 ∧ 1 / b < 1 / c ∧ (4 : ℝ) < 8 :=
  ⟨by norm_num, one_div_lt_one_div_of_lt hc h, by norm_num⟩

example := cetrtina_osmina (b := 8) (c := 4) (by norm_num) (by norm_num)

/-- Povzetek: večji imenovalec pomeni manjše dele (1/b < 1/c za b > c > 0); 1/8 < 1/4.
trditev: MAT-OS-6/ulomek-kot-del-celote#povzetek-manjsi-deli
besedilo: »Večji imenovalec pomeni manjše dele: $\dfrac{1}{8}$ je manj kot $\dfrac{1}{4}$.« -/
theorem povzetek_manjsi_deli {b c : ℝ} (hc : 0 < c) (h : c < b) : 1 / b < 1 / c ∧ (1 / 8 : ℝ) < 1 / 4 :=
  ⟨one_div_lt_one_div_of_lt hc h, by norm_num⟩

example := povzetek_manjsi_deli (b := 8) (c := 4) (by norm_num) (by norm_num)

/-- Razlaga 3 (risba): splošno, če je od b enakih delov lika pobarvana množica delov S, je pobarvanega |S| / b celote
(števec: pobarvani deli, imenovalec: vsi deli), pobarvani in prazni del pa skupaj dasta celoto. Od 6 delov so pobarvani 4 in
prazna 2: pobarvane je 4/6 celote, prazne 2/6.
trditev: MAT-OS-6/ulomek-kot-del-celote#pobarvan-pravokotnik
besedilo: »Pobarvane so torej $\dfrac{4}{6}$ celote, prazna sta $2$ dela, to je $\dfrac{2}{6}$. Ulomek z lika pa preberemo obratno: preštejemo vse enake dele (imenovalec) in med njimi pobarvane (števec).« -/
theorem pobarvan_pravokotnik {b : ℕ} (hb : b ≠ 0) (S : Finset (Fin b)) :
    ∑ _i ∈ S, (1 / b : ℝ) = S.card / Fintype.card (Fin b) ∧ del S.card b 1 = S.card / Fintype.card (Fin b) ∧
      (S.card / b : ℝ) + Sᶜ.card / b = 1 ∧
      ((Finset.univ : Finset (Fin 6)).filter (· < 4)).card = 4 ∧
      ((Finset.univ : Finset (Fin 6)).filter (· < 4))ᶜ.card = 2 ∧
      del 4 6 1 = 4 / 6 ∧ del 2 6 1 = 2 / 6 ∧ (4 / 6 : ℝ) + 2 / 6 = 1 := by
  have hb' : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hb
  refine ⟨?_, ?_, ?_, by decide, by decide, by norm_num [del], by norm_num [del], by norm_num⟩
  · rw [Finset.sum_const, nsmul_eq_mul, Fintype.card_fin, mul_one_div]
  · rw [del_racun, mul_one, Fintype.card_fin]
  · have h : (S.card : ℝ) + Sᶜ.card = b := by
      have := Finset.card_add_card_compl S
      rw [Fintype.card_fin] at this
      exact_mod_cast this
    rw [← add_div, h, div_self hb']

example := pobarvan_pravokotnik (b := 6) (by norm_num) (Finset.univ.filter (· < 4))

/-- Razlaga 4 in Primer 2 (formula, b ≠ 0): b delov dolžine enota : b sestavi enoto, točka a/b leži a takih delov desno
od 0.
trditev: MAT-OS-6/ulomek-kot-del-celote#lega-na-premici
besedilo: »Ena $b$-ina enote je $\text{enota} : b$. Ulomek $\dfrac{a}{b}$ leži $a$ takih delov desno od $0$.« -/
theorem lega_na_premici (a e : ℝ) {b : ℝ} (hb : b ≠ 0) :
    1 / b * e = e / b ∧ a / b * e = a * (e / b) ∧ b * (e / b) = e :=
  ⟨by ring, by ring, mul_div_cancel₀ e hb⟩

example := lega_na_premici 3 8 (b := 4) (by norm_num)

/-- Razlaga 4: pri enoti 8 kvadratkov je četrtina 8 : 4 = 2 kvadratka, 3/4 leži 3 · 2 = 6 kvadratkov od 0; 8 je deljivo s 4.
trditev: MAT-OS-6/ulomek-kot-del-celote#tri-cetrtine-na-premici
besedilo: »Za $\dfrac{3}{4}$ vzemimo enoto, dolgo $8$ kvadratkov v zvezku. Ena četrtina je $8 : 4 = 2$ kvadratka, torej $\dfrac{3}{4}$ leži $3 \cdot 2 = 6$ kvadratkov desno od $0$.« -/
theorem tri_cetrtine_na_premici :
    4 ∣ 8 ∧ (8 : ℝ) / 4 = 2 ∧ (3 / 4 : ℝ) * 8 = 3 * 2 ∧ (3 : ℝ) * 2 = 6 := by norm_num

/-- Razlaga 4 in Povzetek: med 0 in 1 leži natanko b − 1 vmesnih črtic k/b (b > 0).
trditev: MAT-OS-6/ulomek-kot-del-celote#vmesne-crtice
besedilo: »Na številski premici: enoto od $0$ do $1$ razdelimo na $b$ delov (to je $b - 1$ vmesnih črtic) in od $0$ preštejemo $a$ delov.« -/
theorem vmesne_crtice {b : ℕ} (hb : 0 < b) (a : ℕ) :
    (∀ k : ℕ, (0 < (k / b : ℝ) ∧ (k / b : ℝ) < 1) ↔ k ∈ Finset.Ioo 0 b) ∧ (Finset.Ioo 0 b).card = b - 1 ∧
      (a / b : ℝ) = 0 + a * (1 / b) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  refine ⟨fun k => ?_, by simp, by ring⟩
  rw [div_lt_one hb', div_pos_iff_of_pos_right hb', Finset.mem_Ioo]
  norm_cast

example := vmesne_crtice (b := 5) (by norm_num) 3

/-- Razlaga 4 in Pogoste napake: enota, razdeljena na 4 dele, ima med 0 in 1 le tri vmesne črtice 1/4, 2/4, 3/4.
trditev: MAT-OS-6/ulomek-kot-del-celote#tri-crtice
besedilo: »Enota, razdeljena na $4$ dele, ima med $0$ in $1$ le tri vmesne črtice.« -/
theorem tri_crtice (k : ℕ) :
    ((0 < (k / 4 : ℝ) ∧ (k / 4 : ℝ) < 1) ↔ k ∈ ({1, 2, 3} : Finset ℕ)) ∧ ({1, 2, 3} : Finset ℕ).card = 3 := by
  refine ⟨?_, by decide⟩
  have h := (vmesne_crtice (b := 4) (by norm_num) 0).1 k
  rw [show ({1, 2, 3} : Finset ℕ) = Finset.Ioo 0 4 by decide, ← h]
  norm_num

/-- Razlaga (premisli o Tini): za petine so vmesne črtice k/5 natanko pri k = 1, 2, 3, 4 (štiri, ena manj kot delov); od 0 do
3/5 so črtice 1/5, 2/5, 3/5, zato je 3/5 pri tretji.
trditev: MAT-OS-6/ulomek-kot-del-celote#tina
besedilo: »Tina nima prav: vmesne črtice so $4$, ena manj kot delov. Točka $\dfrac{3}{5}$ leži pri tretji vmesni črtici, ker od $0$ preštejemo $3$ dele.« -/
theorem tina :
    (∀ k : ℕ, (0 < (k / 5 : ℝ) ∧ (k / 5 : ℝ) < 1) ↔ k ∈ ({1, 2, 3, 4} : Finset ℕ)) ∧
      ({1, 2, 3, 4} : Finset ℕ).card = 4 ∧ 4 = 5 - 1 ∧
      (∀ k : ℕ, (0 < (k / 5 : ℝ) ∧ (k / 5 : ℝ) ≤ 3 / 5) ↔ k ∈ ({1, 2, 3} : Finset ℕ)) ∧
      ({1, 2, 3} : Finset ℕ).card = 3 ∧ (3 / 5 : ℝ) = 3 * (1 / 5) := by
  refine ⟨fun k => ?_, by decide, by norm_num, fun k => ?_, by decide, by norm_num⟩
  · rw [div_lt_one (by norm_num), div_pos_iff_of_pos_right (by norm_num)]
    have h : ((0 : ℝ) < k ∧ (k : ℝ) < 5) ↔ (0 < k ∧ k < 5) := by norm_cast
    rw [h]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    omega
  · rw [div_le_div_iff_of_pos_right (by norm_num), div_pos_iff_of_pos_right (by norm_num)]
    have h : ((0 : ℝ) < k ∧ (k : ℝ) ≤ 3) ↔ (0 < k ∧ k ≤ 3) := by norm_cast
    rw [h]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    omega

/-- Razlaga 5: pravi ulomek (0 < a < b) je med 0 in 1; 3/5 je pravi.
trditev: MAT-OS-6/ulomek-kot-del-celote#pravi-ulomek
besedilo: »Je manjši od $1$ in leži med $0$ in $1$.« -/
theorem pravi_ulomek {a b : ℝ} (ha : 0 < a) (hab : a < b) : 0 < a / b ∧ a / b < 1 ∧ (3 / 5 : ℝ) < 1 :=
  ⟨div_pos ha (ha.trans hab), (div_lt_one (ha.trans hab)).mpr hab, by norm_num⟩

example := pravi_ulomek (a := 3) (b := 5) (by norm_num) (by norm_num)

/-- Razlaga 5: nepravi ulomek (a ≥ b > 0) leži pri 1 ali desno od njega; 7/4 > 1.
trditev: MAT-OS-6/ulomek-kot-del-celote#nepravi-ulomek
besedilo: »Leži pri $1$ ali desno od njega.« -/
theorem nepravi_ulomek {a b : ℝ} (hb : 0 < b) (hab : b ≤ a) : 1 ≤ a / b ∧ (1 : ℝ) < 7 / 4 :=
  ⟨(one_le_div hb).mpr hab, by norm_num⟩

example := nepravi_ulomek (a := 7) (b := 4) (by norm_num) (by norm_num)

/-- Razlaga 5: a/b = 1 natanko tedaj, ko je a = b (b ≠ 0); 5/5 = 1.
trditev: MAT-OS-6/ulomek-kot-del-celote#vsi-deli
besedilo: »Če je števec enak imenovalcu, vzamemo vse dele: $\dfrac{5}{5} = 1$.« -/
theorem vsi_deli {a b : ℝ} (hb : b ≠ 0) : (a / b = 1 ↔ a = b) ∧ (5 / 5 : ℝ) = 1 :=
  ⟨div_eq_one_iff_eq hb, by norm_num⟩

example := vsi_deli (a := 5) (b := 5) (by norm_num)

/-- Razlaga 5: sedem četrtin so štiri četrtine (ena cela) in še tri četrtine, 7/4 = 1 3/4.
trditev: MAT-OS-6/ulomek-kot-del-celote#sedem-cetrtin
besedilo: »Štiri četrtine so ena cela, ostanejo še tri četrtine, zato je $\dfrac{7}{4} = 1\dfrac{3}{4}$. Takemu zapisu rečemo **mešano število** (»ena cela in tri četrtine«).« -/
theorem sedem_cetrtin :
    (7 / 4 : ℝ) = 4 / 4 + 3 / 4 ∧ (4 / 4 : ℝ) = 1 ∧ (7 / 4 : ℝ) = mesano 1 3 4 := by norm_num [mesano]

/-- Razlaga 5 (splošno, b ≠ 0): celi del je količnik a : b, števec ostanek (manjši od b), imenovalec ostane b;
7 : 4 = 1, ostanek 3, 7/4 = 1 3/4.
trditev: MAT-OS-6/ulomek-kot-del-celote#v-mesano
besedilo: »Nepravi ulomek v mešano število: števec delimo z imenovalcem. Količnik je celi del, ostanek je števec, imenovalec ostane isti. Za $\dfrac{7}{4}$: $7 : 4 = 1$, ostanek $3$, torej $1\dfrac{3}{4}$.« -/
theorem v_mesano (a : ℕ) {b : ℕ} (hb : b ≠ 0) :
    (a / b : ℝ) = mesano (a / b : ℕ) (a % b : ℕ) b ∧ a % b < b ∧ 7 / 4 = 1 ∧ 7 % 4 = 3 ∧
      (7 / 4 : ℝ) = mesano 1 3 4 := by
  have hb' : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hb
  refine ⟨?_, Nat.mod_lt _ (Nat.pos_of_ne_zero hb), by norm_num, by norm_num, by norm_num [mesano]⟩
  have h : (a : ℝ) = b * (a / b : ℕ) + (a % b : ℕ) := by exact_mod_cast (Nat.div_add_mod a b).symm
  rw [mesano]
  field_simp
  linarith

example := v_mesano 7 (b := 4) (by norm_num)

/-- Razlaga 5 (splošno, b ≠ 0): c a/b = (c · b + a)/b; 2 · 5 + 3 = 13, 2 3/5 = 13/5.
trditev: MAT-OS-6/ulomek-kot-del-celote#v-nepravi
besedilo: »Mešano število v nepravi ulomek: celi del pomnožimo z imenovalcem in prištejemo števec. Za $2\dfrac{3}{5}$: $2 \cdot 5 + 3 = 13$, torej $\dfrac{13}{5}$.« -/
theorem v_nepravi (c a : ℝ) {b : ℝ} (hb : b ≠ 0) :
    mesano c a b = (c * b + a) / b ∧ 2 * 5 + 3 = 13 ∧ mesano 2 3 5 = 13 / 5 := by
  refine ⟨?_, by norm_num, by norm_num [mesano]⟩
  rw [mesano]; field_simp

example := v_nepravi 2 3 (b := 5) (by norm_num)

/-- Razlaga 6, korak 1: 20 : 4 = 5, ena četrtina od 20 je 5.
trditev: MAT-OS-6/ulomek-kot-del-celote#cetrtina-od-dvajset
besedilo: »Celoto delimo z imenovalcem: $20 : 4 = 5$, ena četrtina je $5\,€$.« -/
theorem cetrtina_od_dvajset : (20 : ℝ) / 4 = 5 ∧ del 1 4 20 = 5 := by norm_num [del]

/-- Razlaga 6, korak 2: 5 · 3 = 15.
trditev: MAT-OS-6/ulomek-kot-del-celote#krat-stevec
besedilo: »Rezultat pomnožimo s števcem: $5 \cdot 3 = 15$.« -/
theorem krat_stevec : (5 : ℝ) * 3 = 15 ∧ 20 / 4 * 3 = (15 : ℝ) := by norm_num

/-- Razlaga 6 in Povzetek (b ≠ 0): a/b od c je (c : b) · a, pri čemer b delov po c : b sestavi c; 3/4 od 20 je 15.
trditev: MAT-OS-6/ulomek-kot-del-celote#ulomek-kolicine
besedilo: »Torej so $\dfrac{3}{4}$ od $20\,€$ enake $15\,€$. Pravilo: delimo z imenovalcem, množimo s števcem.« -/
theorem ulomek_kolicine (a c : ℝ) {b : ℝ} (hb : b ≠ 0) :
    del a b c = c / b * a ∧ del a b c = a / b * c ∧ b * (c / b) = c ∧ del 3 4 20 = 15 :=
  ⟨by rw [del]; ring, by rw [del]; ring, mul_div_cancel₀ c hb, by norm_num [del]⟩

example := ulomek_kolicine 3 20 (b := 4) (by norm_num)

/-- Razlaga 6: n članov razdelimo na b enakih skupin natanko tedaj, ko b deli n; 12 učencev ne na 5 skupin.
trditev: MAT-OS-6/ulomek-kot-del-celote#enake-skupine
besedilo: »Skupino lahko pošteno razdelimo le, če je število njenih članov deljivo z imenovalcem: $12$ učencev ne moreš razdeliti na $5$ enakih skupin.« -/
theorem enake_skupine (n b : ℕ) : ((∃ s, b * s = n) ↔ b ∣ n) ∧ ¬ ∃ s, 5 * s = 12 := by
  refine ⟨⟨fun ⟨s, h⟩ => ⟨s, h.symm⟩, fun ⟨s, h⟩ => ⟨s, h.symm⟩⟩, ?_⟩
  rintro ⟨s, h⟩; omega

/-- Razlaga 7: 2/3 celote c je 12 natanko tedaj, ko je c = 18: tretjina 12 : 2 = 6, celota 6 · 3 = 18; splošno
(a ≠ 0, b ≠ 0) delimo s števcem in množimo z imenovalcem.
trditev: MAT-OS-6/ulomek-kot-del-celote#iz-dela-celota
besedilo: »Če sta $\dfrac{2}{3}$ celote enaki $12$, najprej poiščemo eno tretjino ($12 : 2 = 6$), nato celoto s tremi tretjinami ($6 \cdot 3 = 18$). Najprej delimo s števcem, potem množimo z imenovalcem.« -/
theorem iz_dela_celota {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) (c k : ℝ) :
    (del a b c = k ↔ c = k / a * b) ∧ (del 2 3 c = 12 ↔ c = 18) ∧ (12 : ℝ) / 2 = 6 ∧ (6 : ℝ) * 3 = 18 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · rw [del]
    constructor
    · rintro rfl; field_simp
    · rintro rfl; field_simp
  · rw [del]; constructor <;> intro h <;> linarith

example := iz_dela_celota (a := 2) (b := 3) (by norm_num) (by norm_num) 18 12

/-- Povzetek: ulomek količine (c : b) · a, 3/4 od 20 je 15; iz dela k do celote (k : a) · b (a ≠ 0, b ≠ 0).
trditev: MAT-OS-6/ulomek-kot-del-celote#povzetek-kolicina
besedilo: »Ulomek količine: delimo z imenovalcem, množimo s števcem ($\dfrac{3}{4}$ od $20\,€$ je $15\,€$). Iz dela do celote: delimo s števcem, množimo z imenovalcem.« -/
theorem povzetek_kolicina {a b : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) (c : ℝ) :
    del a b c = c / b * a ∧ del 3 4 20 = 15 ∧ del a b c / a * b = c :=
  ⟨(ulomek_kolicine a c hb).1, (ulomek_kolicine a c hb).2.2.2, ((iz_dela_celota ha hb c _).1.mp rfl).symm⟩

example := povzetek_kolicina (a := 3) (b := 4) (by norm_num) (by norm_num) 20

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: 3 vrstice po 4 kocke so 12 kock.
trditev: MAT-OS-6/ulomek-kot-del-celote#cokolada-kocke
besedilo: »Celota je cela čokolada, razdeljena na $12$ enakih delov (kock), zato je imenovalec $12$.« -/
theorem cokolada_kocke : Fintype.card (Fin 3 × Fin 4) = 12 := by decide

/-- Primer 1, korak 2: 5 pojedenih od 12 kock je 5/12.
trditev: MAT-OS-6/ulomek-kot-del-celote#cokolada-pojedeno
besedilo: »Maja je pojedla $5$ kock, zato je števec $5$. Pojeden del je $\dfrac{5}{12}$, beremo »pet dvanajstin«.« -/
theorem cokolada_pojedeno (S : Finset (Fin 3 × Fin 4)) (h : S.card = 5) :
    (S.card / Fintype.card (Fin 3 × Fin 4) : ℝ) = 5 / 12 := by
  rw [h, cokolada_kocke]; norm_num

example := cokolada_pojedeno ((Finset.univ.erase (0, 0)).filter (fun q => q.1 = 0 ∨ (q.1 = 1 ∧ q.2 < 2))) (by decide)

/-- Primer 1, korak 3: ostalo je 12 − 5 = 7 kock, to je 7/12.
trditev: MAT-OS-6/ulomek-kot-del-celote#cokolada-ostanek
besedilo: »Ostalo je $12 - 5 = 7$ kock, zato je ostanek $\dfrac{7}{12}$, beremo »sedem dvanajstin«.« -/
theorem cokolada_ostanek (S : Finset (Fin 3 × Fin 4)) (h : S.card = 5) :
    12 - 5 = 7 ∧ Sᶜ.card = 7 ∧ (Sᶜ.card / Fintype.card (Fin 3 × Fin 4) : ℝ) = 7 / 12 := by
  have h7 : Sᶜ.card = 7 := by rw [Finset.card_compl, h, cokolada_kocke]
  refine ⟨by norm_num, h7, ?_⟩
  rw [h7, cokolada_kocke]; norm_num

example := cokolada_ostanek ((Finset.univ.erase (0, 0)).filter (fun q => q.1 = 0 ∨ (q.1 = 1 ∧ q.2 < 2))) (by decide)

/-- Primer 1, korak 4: 5 + 7 = 12, 5/12 in 7/12 sta skupaj cela čokolada.
trditev: MAT-OS-6/ulomek-kot-del-celote#cokolada-preizkus
besedilo: »Preverimo: pojedenih in ostalih kock je skupaj $5 + 7 = 12$, to je vsa čokolada.« -/
theorem cokolada_preizkus : 5 + 7 = 12 ∧ (5 / 12 : ℝ) + 7 / 12 = 1 := by norm_num

/-- Primer 1, odgovor: pojedenih 5/12 čokolade, ostane 1 − 5/12 = 7/12.
trditev: MAT-OS-6/ulomek-kot-del-celote#cokolada-odgovor
besedilo: »Odgovor: Maja je pojedla $\dfrac{5}{12}$ čokolade, ostalo je $\dfrac{7}{12}$.« -/
theorem cokolada_odgovor (x : ℝ) : 5 / 12 + x = 1 ↔ x = 7 / 12 := by
  constructor <;> intro h <;> linarith

/-- Primer 2, formula (b ≠ 0): količnik a : b da celi del, ostanek je števec, imenovalec ostane b.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-2-mesano-formula
besedilo: »Mešano število: $a : b$ da celi del, ostanek je števec, imenovalec ostane $b$.« -/
theorem primer2_mesano_formula (a : ℕ) {b : ℕ} (hb : b ≠ 0) : (a / b : ℝ) = mesano (a / b : ℕ) (a % b : ℕ) b :=
  (v_mesano a hb).1

example := primer2_mesano_formula 7 (b := 5) (by norm_num)

/-- Primer 2, korak 1: 10 : 5 = 2, ena petina enote je 2 kvadratka.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-2-petina
besedilo: »Imenovalec je $5$, zato enoto razdelimo na $5$ enakih delov. Ker je $10 : 5 = 2$, je ena petina dolga $2$ kvadratka.« -/
theorem primer2_petina : (10 : ℝ) / 5 = 2 ∧ (1 / 5 : ℝ) * 10 = 2 := by norm_num

/-- Primer 2, korak 2: 3/5 leži pri 3 · 2 = 6 kvadratkih, med 0 in 1 (med 0 in 10 kvadratki).
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-2-tri-petine
besedilo: »Točka $\dfrac{3}{5}$ leži $3 \cdot 2 = 6$ kvadratkov desno od $0$ (med $0$ in $1$).« -/
theorem primer2_tri_petine :
    (3 / 5 : ℝ) * 10 = 3 * 2 ∧ (3 : ℝ) * 2 = 6 ∧ (0 : ℝ) < 3 / 5 ∧ (3 / 5 : ℝ) < 1 := by norm_num

/-- Primer 2, korak 3: 5/5 leži pri 5 · 2 = 10 kvadratkih, to je točka 1.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-2-pet-petin
besedilo: »Točka $\dfrac{5}{5}$ leži $5 \cdot 2 = 10$ kvadratkov desno od $0$. To je točka $1$.« -/
theorem primer2_pet_petin : (5 / 5 : ℝ) * 10 = 5 * 2 ∧ (5 : ℝ) * 2 = 10 ∧ (5 / 5 : ℝ) = 1 := by norm_num

/-- Primer 2, korak 4: 7/5 leži pri 7 · 2 = 14 kvadratkih, 14 − 10 = 4 kvadratke desno od 1, med 1 in 2.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-2-sedem-petin
besedilo: »Točka $\dfrac{7}{5}$ leži $7 \cdot 2 = 14$ kvadratkov desno od $0$, torej $4$ kvadratke desno od točke $1$, v drugi enoti.« -/
theorem primer2_sedem_petin :
    (7 / 5 : ℝ) * 10 = 7 * 2 ∧ (7 : ℝ) * 2 = 14 ∧ (7 / 5 : ℝ) * 10 - 1 * 10 = 4 ∧ (1 : ℝ) < 7 / 5 ∧
      (7 / 5 : ℝ) < 2 := by norm_num

/-- Primer 2, korak 5: 7 : 5 = 1, ostanek 2, 7/5 = 1 2/5; cela enota 10 kvadratkov in 2 · 2 = 4 so skupaj 14.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-2-mesano
besedilo: »Mešano število: $7 : 5 = 1$, ostanek $2$, zato je $\dfrac{7}{5} = 1\dfrac{2}{5}$. Preverimo: ena cela enota ima $10$ kvadratkov, dve petini pa $2 \cdot 2 = 4$ kvadratke, skupaj $14$ kvadratkov.« -/
theorem primer2_mesano :
    7 / 5 = 1 ∧ 7 % 5 = 2 ∧ (7 / 5 : ℝ) = mesano 1 2 5 ∧ 2 * 2 = 4 ∧ 10 + 4 = 14 ∧
      mesano 1 2 5 * 10 = 10 + 2 * 2 := by norm_num [mesano]

/-- Primer 2, odgovor: lege 6, 10 in 14 kvadratkov, 7/5 = 1 2/5.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-2-odgovor
besedilo: »Odgovor: točke ležijo $6$, $10$ in $14$ kvadratkov desno od $0$, $\dfrac{7}{5} = 1\dfrac{2}{5}$.« -/
theorem primer2_odgovor :
    (3 / 5 : ℝ) * 10 = 6 ∧ (5 / 5 : ℝ) * 10 = 10 ∧ (7 / 5 : ℝ) * 10 = 14 ∧ (7 / 5 : ℝ) = mesano 1 2 5 := by
  norm_num [mesano]

/-- Primer 3, formula: če je a/b celote c enako k (a ≠ 0, b ≠ 0), je ena b-ina c : b = k : a in celota c = b · (k : a).
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-3-formula
besedilo: »Če je $\dfrac{a}{b}$ celote enako $k$, je ena $b$-ina enaka $k : a$, celota pa $b \cdot (k : a)$.« -/
theorem primer3_formula {a b c k : ℝ} (ha : a ≠ 0) (hb : b ≠ 0) (h : del a b c = k) :
    c / b = k / a ∧ c = b * (k / a) := by
  have hc := (iz_dela_celota ha hb c k).1.mp h
  refine ⟨?_, by rw [hc]; ring⟩
  rw [hc]; field_simp

example := primer3_formula (a := 3) (b := 5) (c := 25) (k := 15) (by norm_num) (by norm_num) (by norm_num [del])

/-- Primer 3, korak 2: trije enaki deli p so skupaj 15 natanko tedaj, ko je p = 15 : 3 = 5.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-3-petina
besedilo: »Ena petina: $15 : 3 = 5$, torej $5\,€$, ker so trije enaki deli skupaj $15\,€$.« -/
theorem primer3_petina (p : ℝ) : (15 : ℝ) / 3 = 5 ∧ (p + p + p = 15 ↔ p = 5) :=
  ⟨by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 3: pet petin je 5 · 5 = 25; 3/5 prihrankov c je 15 natanko tedaj, ko je c = 25.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-3-prihranki
besedilo: »Vsi prihranki so pet petin: $5 \cdot 5 = 25$, torej $25\,€$.« -/
theorem primer3_prihranki (c : ℝ) : (5 : ℝ) * 5 = 25 ∧ (del 3 5 c = 15 ↔ c = 25) := by
  refine ⟨by norm_num, ?_⟩
  rw [del]; constructor <;> intro h <;> linarith

/-- Primer 3, rešitev: če je 3/5 prihrankov c enako 15, je c = 25, ostaneta 2 od 5 delov, 2/5 od 25 je 2 · 5 = 10 in
25 − 15 = 10.
trditev: MAT-OS-6/ulomek-kot-del-celote#primer-3-ostanek
besedilo: »Ostala sta $2$ od $5$ delov, to je $\dfrac{2}{5}$ prihrankov, in $2 \cdot 5 = 10$, torej $10\,€$. Preizkus: $25 - 15 = 10$. Odgovor: Lana je imela $25\,€$, ostalo ji je $10\,€$, to sta $\dfrac{2}{5}$ prihrankov.« -/
theorem primer3_ostanek {c : ℝ} (h : del 3 5 c = 15) :
    c = 25 ∧ c - 15 = 10 ∧ del 2 5 c = c - 15 ∧ 5 - 3 = 2 ∧ (2 : ℝ) * 5 = 10 ∧ (25 : ℝ) - 15 = 10 := by
  have hc := (primer3_prihranki c).2.mp h
  subst hc
  norm_num [del]

example := primer3_ostanek (c := 25) (by norm_num [del])

/-! ## Pogoste napake in Povzetek -/

/-- Pogoste napake: 3/4 od 20 je 20 : 4 = 5, 5 · 3 = 15; deljenje s števcem (20 : 3) ne da četrtine.
trditev: MAT-OS-6/ulomek-kot-del-celote#napaka-s-stevcem
besedilo: »Pravilno: delimo z imenovalcem ($20 : 4 = 5$), nato množimo s števcem ($5 \cdot 3 = 15$).« -/
theorem napaka_s_stevcem :
    (20 : ℝ) / 4 = 5 ∧ (5 : ℝ) * 3 = 15 ∧ del 3 4 20 = 15 ∧ (20 : ℝ) / 3 ≠ del 1 4 20 := by norm_num [del]

/-- Pogoste napake: 7/4 = 1 3/4, 4/7 < 1.
trditev: MAT-OS-6/ulomek-kot-del-celote#napaka-manjsi-od-ena
besedilo: »Pravilno: $\dfrac{7}{4} = 1\dfrac{3}{4}$, ulomek $\dfrac{4}{7}$ pa je manjši od $1$.« -/
theorem napaka_manjsi_od_ena : (7 / 4 : ℝ) = mesano 1 3 4 ∧ (4 / 7 : ℝ) < 1 ∧ (1 : ℝ) < 7 / 4 := by
  norm_num [mesano]

/-- Povzetek (b > 0): a/b < 1 natanko pri a < b, a/b ≥ 1 natanko pri a ≥ b; 7/4 = 1 3/4.
trditev: MAT-OS-6/ulomek-kot-del-celote#povzetek-pravi-nepravi
besedilo: »Pravi ulomek ($a < b$) je manjši od $1$; nepravi ($a \ge b$) je večji ali enak $1$ in ga zapišemo kot mešano število, npr. $\dfrac{7}{4} = 1\dfrac{3}{4}$.« -/
theorem povzetek_pravi_nepravi {a b : ℝ} (hb : 0 < b) :
    (a / b < 1 ↔ a < b) ∧ (1 ≤ a / b ↔ b ≤ a) ∧ (7 / 4 : ℝ) = mesano 1 3 4 :=
  ⟨div_lt_one hb, one_le_div hb, by norm_num [mesano]⟩

example := povzetek_pravi_nepravi (a := 7) (b := 4) (by norm_num)

/-! ## Drugače -/

/-- Kot zgodba: 3 hlebci po 4 četrtine so 12 četrtin, 12 : 4 = 3 četrtine vsakemu, 3/4 hlebca; štirje deleži dajo 3 hlebce.
trditev: MAT-OS-6/ulomek-kot-del-celote#hlebci
besedilo: »Iz treh hlebcev dobi $3 \cdot 4 = 12$ četrtin. Vsak delavec vzame $12 : 4 = 3$ četrtine, to je $\dfrac{3}{4}$ hlebca. Vsi dobijo enako in nič ne ostane.« -/
theorem hlebci :
    Fintype.card (Fin 3 × Fin 4) = 3 * 4 ∧ 3 * 4 = 12 ∧ 12 / 4 = 3 ∧ 12 % 4 = 0 ∧ 3 * (1 / 4 : ℝ) = 3 / 4 ∧
      4 * (3 / 4 : ℝ) = 3 := by
  refine ⟨by decide, ?_⟩
  norm_num

/-- Kot zgodba: 3/4 je 3 : 4 (delež x štirih delavcev s 4 · x = 3), zapisano kot polovica in četrtina.
trditev: MAT-OS-6/ulomek-kot-del-celote#crta-je-deljenje
besedilo: »Svoj delež bi pisar zapisal kot »polovica in četrtina hlebca«, mi pa pišemo krajše: $\dfrac{3}{4}$.« -/
theorem crta_je_deljenje (x : ℝ) : (4 * x = 3 ↔ x = 3 / 4) ∧ (3 / 4 : ℝ) = 1 / 2 + 1 / 4 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Postopek A, korak 2: 42 : 6 = 7 brez ostanka.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-a-sestina
besedilo: »Izračunaš eno šestino: $42 : 6 = 7$ (deljenje gre brez ostanka, ker je $42$ večkratnik števila $6$).« -/
theorem postopekA_sestina : 42 / 6 = 7 ∧ 42 % 6 = 0 ∧ 6 ∣ 42 ∧ del 1 6 42 = 7 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [del]⟩

/-- Postopek A, korak 3: 5 · 7 = 35.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-a-pet
besedilo: »Vzameš toliko delov, kot pove števec: $5 \cdot 7 = 35$.« -/
theorem postopekA_pet : 5 * 7 = 35 ∧ del 5 6 42 = 5 * 7 := by norm_num [del]

/-- Postopek A, odgovor: 5/6 od 42 je 35.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-a-odgovor
besedilo: »Odgovor: $\dfrac{5}{6}$ od $42\,€$ je $35\,€$.« -/
theorem postopekA_odgovor : del 5 6 42 = 35 := by norm_num [del]

/-- Postopek B: 12 : 4 = 3, 3/4 leži pri 3 · 3 = 9 kvadratkih.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-b-tri-cetrtine
besedilo: »| $\dfrac{3}{4}$ | $12 : 4 = 3$ | 3 | $3 \cdot 3 = 9$ |« -/
theorem postopekB_tri_cetrtine : (12 : ℝ) / 4 = 3 ∧ (3 / 4 : ℝ) * 12 = 3 * 3 ∧ (3 : ℝ) * 3 = 9 := by norm_num

/-- Postopek B: 12 : 6 = 2, 5/6 leži pri 5 · 2 = 10 kvadratkih.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-b-pet-sestin
besedilo: »| $\dfrac{5}{6}$ | $12 : 6 = 2$ | 5 | $5 \cdot 2 = 10$ |« -/
theorem postopekB_pet_sestin : (12 : ℝ) / 6 = 2 ∧ (5 / 6 : ℝ) * 12 = 5 * 2 ∧ (5 : ℝ) * 2 = 10 := by norm_num

/-- Postopek B: 12 : 3 = 4, 7/3 leži pri 7 · 4 = 28 kvadratkih.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-b-sedem-tretjin
besedilo: »| $\dfrac{7}{3}$ | $12 : 3 = 4$ | 7 | $7 \cdot 4 = 28$ |« -/
theorem postopekB_sedem_tretjin : (12 : ℝ) / 3 = 4 ∧ (7 / 3 : ℝ) * 12 = 7 * 4 ∧ (7 : ℝ) * 4 = 28 := by norm_num

/-- Postopek B: točka 2 je pri 24 kvadratkih, 28 − 24 = 4, 7/3 je v tretji enoti (med 2 in 3); 7 : 3 = 2, ostanek 1,
7/3 = 2 1/3.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-b-mesano
besedilo: »Točka $\dfrac{7}{3}$ je za $28 - 24 = 4$ kvadratke desno od točke $2$ (ki je pri $24$ kvadratkih), v tretji enoti. Res je $7 : 3 = 2$, ostanek $1$, torej $\dfrac{7}{3} = 2\dfrac{1}{3}$.« -/
theorem postopekB_mesano :
    (2 : ℝ) * 12 = 24 ∧ (7 / 3 : ℝ) * 12 - 2 * 12 = 28 - 24 ∧ (28 : ℝ) - 24 = 4 ∧ (2 : ℝ) < 7 / 3 ∧ (7 / 3 : ℝ) < 3 ∧
      7 / 3 = 2 ∧ 7 % 3 = 1 ∧ (7 / 3 : ℝ) = mesano 2 1 3 := by norm_num [mesano]

/-- Postopek C, 1: 17 : 5 = 3, ostanek 2, 17/5 = 3 2/5.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-c-v-mesano
besedilo: »$\dfrac{17}{5}$ v mešano število: $17 : 5 = 3$, ostanek $2$, torej $3\dfrac{2}{5}$.« -/
theorem postopekC_v_mesano : 17 / 5 = 3 ∧ 17 % 5 = 2 ∧ (17 / 5 : ℝ) = mesano 3 2 5 := by norm_num [mesano]

/-- Postopek C, 2: 3 · 5 + 2 = 17, torej 17/5.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-c-nazaj
besedilo: »Preverimo nazaj: $3 \cdot 5 + 2 = 17$, torej $\dfrac{17}{5}$.« -/
theorem postopekC_nazaj : 3 * 5 + 2 = 17 ∧ mesano 3 2 5 = 17 / 5 := by norm_num [mesano]

/-- Postopek C, 3: 4 · 3 + 2 = 14, 4 2/3 = 14/3.
trditev: MAT-OS-6/ulomek-kot-del-celote#postopek-c-v-nepravi
besedilo: »$4\dfrac{2}{3}$ v nepravi ulomek: $4 \cdot 3 + 2 = 14$, torej $\dfrac{14}{3}$.« -/
theorem postopekC_v_nepravi : 4 * 3 + 2 = 14 ∧ mesano 4 2 3 = 14 / 3 := by norm_num [mesano]

/-! ## Preveri se -/

/-- Kviz 2: ena cela so 4 četrtine, s tremi je to 4 + 3 = 7 četrtin, 1 3/4 = 7/4.
trditev: MAT-OS-6/ulomek-kot-del-celote#kviz-sedem-cetrtin
besedilo: »Ena cela ima $4$ četrtine, skupaj s tremi je to $7$ četrtin, torej $\dfrac{7}{4}$.« -/
theorem kviz_sedem_cetrtin : (1 : ℝ) = 4 * (1 / 4) ∧ 4 + 3 = 7 ∧ mesano 1 3 4 = 7 / 4 := by norm_num [mesano]

/-- Kviz 2: 4/7 < 1, 7/4 = 1 3/4 > 1, zato zapisa nista enaka.
trditev: MAT-OS-6/ulomek-kot-del-celote#kviz-vsiljivec
besedilo: »$\dfrac{4}{7}$ so štiri sedmine in so manj kot $1$. Ostali trije zapisi pomenijo $\dfrac{7}{4} = 1\dfrac{3}{4}$, kar je več kot $1$.« -/
theorem kviz_vsiljivec :
    (4 / 7 : ℝ) = 4 * (1 / 7) ∧ (4 / 7 : ℝ) < 1 ∧ (7 / 4 : ℝ) = mesano 1 3 4 ∧ (1 : ℝ) < 7 / 4 ∧
      (4 / 7 : ℝ) ≠ 7 / 4 := by norm_num [mesano]

/-- Kviz 3: 1/8 je manj kot 1/4.
trditev: MAT-OS-6/ulomek-kot-del-celote#kviz-osmina
besedilo: »Zato je $\dfrac{1}{8}$ manj kot $\dfrac{1}{4}$.« -/
theorem kviz_osmina : (1 / 8 : ℝ) < 1 / 4 := by norm_num

/-- Kviz 4: 28 : 4 = 7, 7 · 3 = 21, 3/4 od 28 je 21.
trditev: MAT-OS-6/ulomek-kot-del-celote#kviz-jakna
besedilo: »Ena četrtina: $28 : 4 = 7$, torej $7\,€$. Tri četrtine: $7 \cdot 3 = 21$, torej $21\,€$.« -/
theorem kviz_jakna : (28 : ℝ) / 4 = 7 ∧ (7 : ℝ) * 3 = 21 ∧ del 3 4 28 = 21 := by norm_num [del]

/-- Kviz 4: 7 je ena četrtina od 28, to je popust (28 − 21).
trditev: MAT-OS-6/ulomek-kot-del-celote#kviz-jakna-popust
besedilo: »To je ena četrtina cene, torej popust. Vzeti moraš tri četrtine.« -/
theorem kviz_jakna_popust : del 1 4 28 = 7 ∧ 28 - del 3 4 28 = 7 := by norm_num [del]

/-- Kviz 5: račun 3/3 = 1 je pravilen, rezultat za točko 3/4 pa napačen.
trditev: MAT-OS-6/ulomek-kot-del-celote#kviz-miha-racun
besedilo: »Račun $\dfrac{3}{3} = 1$ je pravilen; napačen rezultat izhaja iz koraka 2.« -/
theorem kviz_miha_racun : (3 / 3 : ℝ) = 1 ∧ (3 / 4 : ℝ) ≠ 3 / 3 := by norm_num

/-- Kviz 5: enoto, v kateri so natanko tri vmesne črtice, razdelimo na b = 4 dele; točka je 3/4, ne 1.
trditev: MAT-OS-6/ulomek-kot-del-celote#kviz-miha
besedilo: »Tri vmesne črtice razdelijo enoto na $4$ dele, zato je imenovalec $4$. Točka je $\dfrac{3}{4}$, ne $1$.« -/
theorem kviz_miha (b : ℕ) : ((Finset.Ioo 0 b).card = 3 ↔ b = 4) ∧ (3 / 4 : ℝ) ≠ 1 := by
  refine ⟨?_, by norm_num⟩
  rw [Nat.card_Ioo]; omega

end Evklid.Lekcije.MAT_OS_6.UlomekKotDelCelote
