/-
vir: content/lessons/MAT-OS-7/prastevila-in-razcep.md
sha256: ef307fd95bed714787d86ddf4c3dc92c5ba133a81e5e8962608cc0aed3f379ac
Model: pravilo za 3 je Mathlibov `Nat.three_dvd_iff` (vsota števk v desetiškem zapisu). Razcep je
seznam `Nat.primeFactorsList` (naraščajoč); »do vrstnega reda« je permutacija seznamov (`List.Perm`).
Najmanjše praštevilo, ki deli n ≥ 2, je `Nat.minFac n`; zmnožki »nekaterih prafaktorjev« so zmnožki podseznamov.
Deljenje v ℕ je celoštevilsko (n / p), zato je ob vsakem deljenju dokazano še, da je ostanek 0.
Ni v Leanu: zgodbe (športni dan, tekma, tek, žoge, šah, igra s kartami) so dokazane samo kot račun s
števili; simulacija »Razcep na prafaktorje« (drevo za 360) kot slika, dokazano je, da ima vsako tako drevo
iste liste (2, 2, 2, 3, 3, 5);
»za 7 preprostega pravila ni« ni matematična trditev (dokazano je le, da se z 7 deli z ostankom/brez);
navodila (»napovej«, »nadaljuj sam«, »vedno preveri z množenjem«) kot besedilo; vprašanja in ponujeni odgovori.
Napačni odgovori kvizov: dokazano je, da napačne trditve ne veljajo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.PrastevilaInRazcep

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: velikosti ekip od 5 do 15, ki razdelijo 84 učencev brez ostanka, so natanko
6, 7, 12 in 14 (delitelji 84 med 5 in 15).
trditev: MAT-OS-7/prastevila-in-razcep#ekipe-84
besedilo: »Iz $2, 2, 3, 7$ sestavi velikosti med $5$ in $15$: $2 \cdot 3 = 6$, $7$, $2 \cdot 2 \cdot 3 = 12$ in $2 \cdot 7 = 14$.« -/
theorem ekipe_84 :
    (Nat.divisors 84).filter (fun d => 5 ≤ d ∧ d ≤ 15) = {6, 7, 12, 14} := by decide

/-- Zakaj se tega učimo: 89 učencev se da razdeliti le v eno ekipo z vsemi ali v »ekipe« po enega:
delitelja 89 sta samo 1 in 89.
trditev: MAT-OS-7/prastevila-in-razcep#ekipe-89
besedilo: »Število $89$ pa je praštevilo, zato ima samo delitelja $1$ in $89$.« -/
theorem ekipe_89 : Nat.divisors 89 = {1, 89} := Nat.Prime.divisors (by norm_num)

/-! ## Razlaga: lihost in praštevila -/

/-- Razlaga (mamljiva zmota): 9 = 3·3, 15 = 3·5 in 21 = 3·7 so liha števila, ki niso praštevila.
trditev: MAT-OS-7/prastevila-in-razcep#lihe-sestavljene
besedilo: »Število $9$ je liho, pa je $9 = 3 \cdot 3$. Tudi $15 = 3 \cdot 5$ in $21 = 3 \cdot 7$ sta lihi števili, ki se dasta deliti.« -/
theorem lihe_sestavljene :
    (9 = 3 * 3 ∧ Odd 9 ∧ ¬ Nat.Prime 9) ∧ (15 = 3 * 5 ∧ Odd 15 ∧ ¬ Nat.Prime 15) ∧
      (21 = 3 * 7 ∧ Odd 21 ∧ ¬ Nat.Prime 21) := by
  refine ⟨⟨rfl, by decide, by norm_num⟩, ⟨rfl, by decide, by norm_num⟩, ⟨rfl, by decide, by norm_num⟩⟩

/-- Razlaga in Povzetek: »liho število je praštevilo« ne velja (liho število, večje od 1, ni nujno
praštevilo; protiprimer 9).
trditev: MAT-OS-7/prastevila-in-razcep#liho-ni-nujno
besedilo: »Liho število ni nujno praštevilo.« -/
theorem liho_ni_nujno_prastevilo : ¬ ∀ n : ℕ, Odd n → 1 < n → Nat.Prime n := by
  intro h
  exact (by norm_num : ¬ Nat.Prime 9) (h 9 (by decide) (by norm_num))

/-- Razlaga: lihost pove le, da število ni deljivo z 2 (n je liho natanko tedaj, ko 2 ne deli n).
trditev: MAT-OS-7/prastevila-in-razcep#lihost
besedilo: »Lihost pove le, da število ni deljivo z $2$.« -/
theorem liho_iff_ni_deljivo_z_2 (n : ℕ) : Odd n ↔ ¬ 2 ∣ n := by
  rw [Nat.odd_iff, Nat.dvd_iff_mod_eq_zero]
  omega

/-- Razlaga: naravno število je praštevilo natanko tedaj, ko je večje od 1 in sta njegova delitelja
natanko 1 in ono samo.
trditev: MAT-OS-7/prastevila-in-razcep#definicija-prastevila
besedilo: »Naravno število, večje od $1$, je **praštevilo**, če ima natanko dva delitelja: $1$ in samo sebe.« -/
theorem prastevilo_iff (n : ℕ) : Nat.Prime n ↔ 1 < n ∧ Nat.divisors n = {1, n} := by
  constructor
  · intro hp
    exact ⟨hp.one_lt, hp.divisors⟩
  · rintro ⟨h1, hd⟩
    rw [Nat.prime_def]
    refine ⟨h1, fun m hm => ?_⟩
    have : m ∈ Nat.divisors n := Nat.mem_divisors.mpr ⟨hm, by omega⟩
    rw [hd] at this
    simpa using this

/-- Razlaga: praštevilo ima natanko dva delitelja.
trditev: MAT-OS-7/prastevila-in-razcep#dva-delitelja
besedilo: »praštevilo pa jih ima natanko dva« -/
theorem prastevilo_dva_delitelja (p : ℕ) (hp : Nat.Prime p) : (Nat.divisors p).card = 2 := by
  rw [hp.divisors]
  exact Finset.card_pair (Nat.ne_of_lt hp.one_lt)
/-- Predpostavka trditve `prastevilo_dva_delitelja` se da izpolniti (p = 2). -/
example := prastevilo_dva_delitelja 2 Nat.prime_two

/-- Razlaga in Povzetek: praštevila, manjša od 30, so natanko 2, 3, 5, 7, 11, 13, 17, 19, 23, 29
(prva praštevila).
trditev: MAT-OS-7/prastevila-in-razcep#prva-prastevila
besedilo: »Prva praštevila so $2, 3, 5, 7, 11, 13, 17, 19, 23, 29$.« -/
theorem prva_prastevila :
    (Finset.range 30).filter Nat.Prime = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29} := by decide

/-- Razlaga in Povzetek: 2 je edino sodo praštevilo.
trditev: MAT-OS-7/prastevila-in-razcep#edino-sodo
besedilo: »Število $2$ je edino sodo praštevilo.« -/
theorem edino_sodo (p : ℕ) (hp : Nat.Prime p) : Even p ↔ p = 2 := hp.even_iff
/-- Predpostavka trditve `edino_sodo` se da izpolniti (p = 3), 2 pa je sodo praštevilo. -/
example := edino_sodo 3 Nat.prime_three

/-- Razlaga: sestavljeno število (večje od 1, ni praštevilo) ima vsaj tri delitelje.
trditev: MAT-OS-7/prastevila-in-razcep#sestavljeno-vsaj-tri
besedilo: »Število, večje od $1$, ki ni praštevilo, je **sestavljeno število**. Ima vsaj tri delitelje.« -/
theorem sestavljeno_vsaj_tri (n : ℕ) (h1 : 1 < n) (hn : ¬ Nat.Prime n) :
    3 ≤ (Nat.divisors n).card := by
  have hn0 : n ≠ 0 := by omega
  have hm1 : Nat.minFac n ≠ 1 := by
    rw [Ne, Nat.minFac_eq_one_iff]; omega
  have hmn : Nat.minFac n ≠ n := by
    intro h
    exact hn (Nat.prime_def_minFac.mpr ⟨h1, h⟩)
  have hsub : ({1, Nat.minFac n, n} : Finset ℕ) ⊆ Nat.divisors n := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl
    · exact Nat.mem_divisors.mpr ⟨one_dvd _, hn0⟩
    · exact Nat.mem_divisors.mpr ⟨Nat.minFac_dvd n, hn0⟩
    · exact Nat.mem_divisors.mpr ⟨dvd_rfl, hn0⟩
  have hc : ({1, Nat.minFac n, n} : Finset ℕ).card = 3 :=
    Finset.card_eq_three.mpr ⟨1, Nat.minFac n, n, hm1.symm, by omega, hmn, rfl⟩
  exact hc ▸ Finset.card_le_card hsub
/-- Predpostavke trditve `sestavljeno_vsaj_tri` se dajo izpolniti (n = 4). -/
example := sestavljeno_vsaj_tri 4 (by norm_num) (by norm_num)

/-- Razlaga, Pogoste napake in Povzetek: 1 ni praštevilo in ima en sam delitelj (zato tudi ni
sestavljeno število, ki je po definiciji večje od 1).
trditev: MAT-OS-7/prastevila-in-razcep#ena
besedilo: »Število $1$ ni ne praštevilo ne sestavljeno število, saj ima en sam delitelj.« -/
theorem ena : ¬ Nat.Prime 1 ∧ Nat.divisors 1 = {1} ∧ (Nat.divisors 1).card = 1 :=
  ⟨Nat.not_prime_one, Nat.divisors_one, by rw [Nat.divisors_one]; rfl⟩

/-- Razlaga (premisli): 51 ni praštevilo; vsota števk 5 + 1 = 6 je deljiva s 3, zato 3 ∣ 51 in
51 = 3·17.
trditev: MAT-OS-7/prastevila-in-razcep#stevilo-51
besedilo: »Vsota števk je $5 + 1 = 6$, kar je deljivo s $3$. Zato je tudi $51$ deljivo s $3$: $51 = 3 \cdot 17$.« -/
theorem stevilo_51 :
    (Nat.digits 10 51).sum = 5 + 1 ∧ 5 + 1 = 6 ∧ 3 ∣ 6 ∧ 3 ∣ 51 ∧ 51 = 3 * 17 ∧ ¬ Nat.Prime 51 := by
  refine ⟨by norm_num, rfl, by norm_num, by norm_num, rfl, by norm_num⟩

/-! ## Razlaga: pravila deljivosti in preverjanje praštevil -/

/-- Razlaga: število je deljivo z 2 natanko tedaj, ko je deljiva z 2 njegova zadnja števka.
trditev: MAT-OS-7/prastevila-in-razcep#deljivost-2
besedilo: »z $2$, če je zadnja števka soda« -/
theorem deljivost_2 (n : ℕ) : 2 ∣ n ↔ 2 ∣ n % 10 := by
  simp only [Nat.dvd_iff_mod_eq_zero]; omega

/-- Razlaga: število je deljivo s 3 natanko tedaj, ko je vsota njegovih števk deljiva s 3.
trditev: MAT-OS-7/prastevila-in-razcep#deljivost-3
besedilo: »s $3$, če je vsota števk deljiva s $3$« -/
theorem deljivost_3 (n : ℕ) : 3 ∣ n ↔ 3 ∣ (Nat.digits 10 n).sum := Nat.three_dvd_iff n

/-- Razlaga: število je deljivo s 5 natanko tedaj, ko je njegova zadnja števka 0 ali 5.
trditev: MAT-OS-7/prastevila-in-razcep#deljivost-5
besedilo: »s $5$, če je zadnja števka $0$ ali $5$« -/
theorem deljivost_5 (n : ℕ) : 5 ∣ n ↔ n % 10 = 0 ∨ n % 10 = 5 := by
  rw [Nat.dvd_iff_mod_eq_zero]; omega

/-- Razlaga: 89 ni sodo, vsota števk 17 ni deljiva s 3, ne konča se z 0 ali 5, pri deljenju s 7 ostane 5.
trditev: MAT-OS-7/prastevila-in-razcep#stevilo-89-preizkus
besedilo: »Za $89$: ni sodo, vsota števk $17$ ni deljiva s $3$, ne konča se z $0$ ali $5$, pri deljenju s $7$ pa ostane ostanek $5$.« -/
theorem stevilo_89_preizkus :
    ¬ 2 ∣ 89 ∧ (Nat.digits 10 89).sum = 17 ∧ ¬ 3 ∣ 17 ∧ ¬ 3 ∣ 89 ∧ (89 % 10 ≠ 0 ∧ 89 % 10 ≠ 5) ∧
      89 % 7 = 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Razlaga (premisli): če bi bilo 89 = a·b z a, b ≥ 11, bi bil zmnožek vsaj 11·11 = 121 > 89; zato je
vsaj en faktor manjši od 11.
trditev: MAT-OS-7/prastevila-in-razcep#stevilo-89-faktor
besedilo: »Zato bi moral biti vsaj en faktor manjši od $11$, te pa smo že preizkusili.« -/
theorem stevilo_89_faktor (a b : ℕ) (h : a * b = 89) : a < 11 ∨ b < 11 := by
  by_contra hc
  rw [not_or, not_lt, not_lt] at hc
  have : 11 * 11 ≤ a * b := Nat.mul_le_mul hc.1 hc.2
  omega
/-- Predpostavka trditve `stevilo_89_faktor` se da izpolniti (a = 1, b = 89). -/
example := stevilo_89_faktor 1 89 rfl

/-- Razlaga (premisli): 11·11 = 121 > 89, in 89 je praštevilo.
trditev: MAT-OS-7/prastevila-in-razcep#stevilo-89
besedilo: »Torej je $89$ praštevilo.« -/
theorem stevilo_89 : 11 * 11 = 121 ∧ 121 > 89 ∧ Nat.Prime 89 := ⟨rfl, by norm_num, by norm_num⟩

/-- Razlaga, Primer 2 (formula) in Povzetek: število n ≥ 2 je praštevilo natanko tedaj, ko ga ne deli
nobeno praštevilo p s p·p ≤ n (deliti poskušamo samo s takimi p).
trditev: MAT-OS-7/prastevila-in-razcep#preizkus-prastevila
besedilo: »Pravilo za vsa števila: deliti poskušamo samo s praštevili $p$, pri katerih je $p \cdot p$ največ toliko kot število.« -/
theorem preizkus_prastevila (n : ℕ) (hn : 2 ≤ n) :
    Nat.Prime n ↔ ∀ p, Nat.Prime p → p * p ≤ n → ¬ p ∣ n := by
  constructor
  · intro hpn p hp hpp hdvd
    have := (Nat.prime_dvd_prime_iff_eq hp hpn).mp hdvd
    subst this
    have : p * 2 ≤ p * p := Nat.mul_le_mul_left p hp.two_le
    omega
  · intro h
    by_contra hnp
    have hm : Nat.Prime (Nat.minFac n) := Nat.minFac_prime (by omega)
    have hsq := Nat.minFac_sq_le_self (by omega) hnp
    exact h _ hm (by rw [← pow_two]; exact hsq) (Nat.minFac_dvd n)
/-- Predpostavka trditve `preizkus_prastevila` se da izpolniti (n = 89). -/
example := preizkus_prastevila 89 (by norm_num)

/-! ## Razlaga: razcep na prafaktorje -/

/-- Razlaga (druga zmota) in Pogoste napake: 84 = 4·21 je pravilen račun, ni pa razcep, ker 4 in 21 nista
praštevili.
trditev: MAT-OS-7/prastevila-in-razcep#nedokoncan-razcep
besedilo: »Zapis $84 = 4 \cdot 21$ ni razcep na prafaktorje, ker $4$ in $21$ nista praštevili.« -/
theorem nedokoncan_razcep : 84 = 4 * 21 ∧ ¬ Nat.Prime 4 ∧ ¬ Nat.Prime 21 :=
  ⟨rfl, by norm_num, by norm_num⟩

/-- Razlaga: vsako število n ≥ 1 (torej tudi vsako sestavljeno) je zmnožek seznama samih praštevil.
trditev: MAT-OS-7/prastevila-in-razcep#obstoj-razcepa
besedilo: »Vsako sestavljeno število ima razcep.« -/
theorem obstoj_razcepa (n : ℕ) (hn : n ≠ 0) :
    (Nat.primeFactorsList n).prod = n ∧ ∀ p ∈ Nat.primeFactorsList n, Nat.Prime p :=
  ⟨Nat.prod_primeFactorsList hn, fun _ hp => Nat.prime_of_mem_primeFactorsList hp⟩
/-- Predpostavka trditve `obstoj_razcepa` se da izpolniti (n = 84). -/
example := obstoj_razcepa 84 (by norm_num)

/-- Razlaga (postopek za 84): 84 : 2 = 42, 42 : 2 = 21, 21 : 3 = 7, 7 : 7 = 1 (vsakič brez ostanka).
trditev: MAT-OS-7/prastevila-in-razcep#postopek-84
besedilo: »| $21$ | $3$ | $7$ |« -/
theorem postopek_84 :
    (84 / 2 = 42 ∧ 84 % 2 = 0) ∧ (42 / 2 = 21 ∧ 42 % 2 = 0) ∧ (21 / 3 = 7 ∧ 21 % 3 = 0) ∧
      (7 / 7 = 1 ∧ 7 % 7 = 0) := by decide

/-- Razlaga: 84 = 2·2·3·7 = 2²·3·7, prafaktorji so 2, 2, 3, 7.
trditev: MAT-OS-7/prastevila-in-razcep#razcep-84
besedilo: »Enake faktorje zapišemo krajše s **potenco**: $2 \cdot 2 = 2^2$, torej $84 = 2^2 \cdot 3 \cdot 7$.« -/
theorem razcep_84 :
    (84 : ℕ) = 2 * 2 * 3 * 7 ∧ (2 * 2 * 3 * 7 : ℕ) = 2 ^ 2 * 3 * 7 ∧
      Nat.primeFactorsList 84 = [2, 2, 3, 7] := by
  refine ⟨rfl, rfl, by simp⟩

/-- Razlaga (razcep je en sam) in Povzetek: vsak seznam praštevil z zmnožkom n je permutacija razcepa
`Nat.primeFactorsList n` (enolično do vrstnega reda).
trditev: MAT-OS-7/prastevila-in-razcep#razcep-enolicen
besedilo: »Ne glede na začetek je razcep (do vrstnega reda) vedno enak.« -/
theorem razcep_enolicen (n : ℕ) (l : List ℕ) (hprod : l.prod = n) (hp : ∀ p ∈ l, Nat.Prime p) :
    l.Perm (Nat.primeFactorsList n) := Nat.primeFactorsList_unique hprod hp
/-- Predpostavke trditve `razcep_enolicen` se dajo izpolniti (Mihin seznam 2, 3, 2, 7 za 84). -/
example := razcep_enolicen 84 [2, 3, 2, 7] rfl (by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> norm_num)

/-- Razlaga (Miha): 84 = 6·14, 6 = 2·3, 14 = 2·7; dobljeni prafaktorji 2, 3, 2, 7 so isti kot 2, 2, 3, 7,
le v drugem vrstnem redu.
trditev: MAT-OS-7/prastevila-in-razcep#miha-84
besedilo: »Dobi iste prafaktorje $2, 2, 3, 7$, le v drugem vrstnem redu.« -/
theorem miha_84 :
    84 = 6 * 14 ∧ 6 = 2 * 3 ∧ 14 = 2 * 7 ∧ [2, 3, 2, 7].Perm [2, 2, 3, 7] := by
  refine ⟨rfl, rfl, rfl, by decide⟩

/-- Razlaga (simulacija): razcep števila 360 je 2·2·2·3·3·5 = 2³·3²·5; vsak seznam praštevil z zmnožkom 360 (konec
vej kateregakoli drevesa) ima ista praštevila, le v drugem vrstnem redu.
trditev: MAT-OS-7/prastevila-in-razcep#razcep-360
besedilo: »obarvani krogi na koncu vej pa so vedno ista praštevila« -/
theorem razcep_360 : Nat.primeFactorsList 360 = [2, 2, 2, 3, 3, 5] ∧ (360 : ℕ) = 2 ^ 3 * 3 ^ 2 * 5 ∧
    ∀ l : List ℕ, l.prod = 360 → (∀ p ∈ l, Nat.Prime p) → l.Perm [2, 2, 2, 3, 3, 5] := by
  have h : Nat.primeFactorsList 360 = [2, 2, 2, 3, 3, 5] := by simp
  exact ⟨h, rfl, fun l h1 h2 => h ▸ Nat.primeFactorsList_unique h1 h2⟩
/-- Predpostavki trditve `razcep_360` se dasta izpolniti (drevo 360 = 5·72 = 5·8·9 da 5, 2, 2, 2, 3, 3). -/
example := razcep_360.2.2 [5, 2, 2, 2, 3, 3] rfl (by decide)

/-- Razlaga in Povzetek: vsak delitelj števila n ≠ 0 je zmnožek nekaterih njegovih prafaktorjev (podseznama
razcepa; delitelju 1 pripada prazen podseznam, lekcija ga izpusti), in vsak tak zmnožek je delitelj.
trditev: MAT-OS-7/prastevila-in-razcep#delitelj-iz-prafaktorjev
besedilo: »Vsak delitelj števila, večji od $1$, je zmnožek nekaterih njegovih prafaktorjev.« -/
theorem delitelj_iff (n d : ℕ) (hn : n ≠ 0) :
    d ∣ n ↔ ∃ l : List ℕ, l.Sublist (Nat.primeFactorsList n) ∧ l.prod = d := by
  constructor
  · intro hd
    have hd0 : d ≠ 0 := by rintro rfl; exact hn (Nat.eq_zero_of_zero_dvd hd)
    exact ⟨Nat.primeFactorsList d, Nat.primeFactorsList_sublist_of_dvd hd hn,
      Nat.prod_primeFactorsList hd0⟩
  · rintro ⟨l, hl, rfl⟩
    have := hl.prod_dvd_prod
    rwa [Nat.prod_primeFactorsList hn] at this
/-- Predpostavka trditve `delitelj_iff` se da izpolniti (n = 84). -/
example := delitelj_iff 84 6 (by norm_num)

/-- Razlaga (kaj Tjaši pove razcep): iz 2, 2, 3, 7 dobimo 2·3 = 6, 7, 2·2·3 = 12 in 2·7 = 14; vsi delijo 84.
trditev: MAT-OS-7/prastevila-in-razcep#tjasa-84
besedilo: »Iz $2, 2, 3, 7$ sestavi velikosti med $5$ in $15$: $2 \cdot 3 = 6$, $7$, $2 \cdot 2 \cdot 3 = 12$ in $2 \cdot 7 = 14$.« -/
theorem tjasa_84 :
    2 * 3 = 6 ∧ 2 * 2 * 3 = 12 ∧ 2 * 7 = 14 ∧ 6 ∣ 84 ∧ 7 ∣ 84 ∧ 12 ∣ 84 ∧ 14 ∣ 84 := by decide

/-! ## Primer 1: 90 -/

/-- Primer 1, obrazec, in Povzetek: za n ≥ 2 razcep dobimo tako, da zapišemo najmanjše praštevilo, ki deli n
(`Nat.minFac n`), in nadaljujemo s količnikom n : p, ki je manjši od n; pri 1 se ustavimo (razcep je prazen).
trditev: MAT-OS-7/prastevila-in-razcep#postopek-splosno
besedilo: »Deli z najmanjšim praštevilom, s katerim je število deljivo, dokler ne dobiš $1$. Prafaktorji so vsa števila, s katerimi si delil.« -/
theorem postopek_splosno (n : ℕ) (hn : 2 ≤ n) :
    (Nat.Prime (Nat.minFac n) ∧ Nat.minFac n ∣ n ∧ ∀ p, Nat.Prime p → p ∣ n → Nat.minFac n ≤ p) ∧
      Nat.primeFactorsList n = Nat.minFac n :: Nat.primeFactorsList (n / Nat.minFac n) ∧
      n / Nat.minFac n < n ∧ Nat.primeFactorsList 1 = [] := by
  have hp : Nat.Prime (Nat.minFac n) := Nat.minFac_prime (by omega)
  refine ⟨⟨hp, Nat.minFac_dvd n, fun p h1 h2 => Nat.minFac_le_of_dvd h1.two_le h2⟩, ?_,
    Nat.div_lt_self (by omega) hp.one_lt, Nat.primeFactorsList_one⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact Nat.primeFactorsList_add_two k
/-- Predpostavka trditve `postopek_splosno` se da izpolniti (n = 90). -/
example := postopek_splosno 90 (by norm_num)

/-- Primer 1, korak 1: 90 je sodo, najmanjše praštevilo, ki ga deli, je 2; 90 : 2 = 45 brez ostanka.
trditev: MAT-OS-7/prastevila-in-razcep#primer1-korak1
besedilo: »$90$ je sodo, zato delimo z $2$: $90 : 2 = 45$.« -/
theorem primer1_korak1 : Even 90 ∧ Nat.minFac 90 = 2 ∧ 90 / 2 = 45 ∧ 90 % 2 = 0 :=
  ⟨by decide, by norm_num, rfl, rfl⟩

/-- Primer 1, koraki 1–4: 90 : 2 = 45; 4 + 5 = 9 (deljivo s 3), 45 : 3 = 15; 1 + 5 = 6, 15 : 3 = 5;
5 : 5 = 1 (vsakič brez ostanka).
trditev: MAT-OS-7/prastevila-in-razcep#primer1-koraki
besedilo: »$45$ je liho; vsota števk $4 + 5 = 9$ je deljiva s $3$: $45 : 3 = 15$.« -/
theorem primer1_koraki :
    (90 / 2 = 45 ∧ 90 % 2 = 0) ∧ (4 + 5 = 9 ∧ 3 ∣ 9 ∧ 45 / 3 = 15 ∧ 45 % 3 = 0) ∧
      (1 + 5 = 6 ∧ 3 ∣ 6 ∧ 15 / 3 = 5 ∧ 15 % 3 = 0) ∧ (Nat.Prime 5 ∧ 5 / 5 = 1 ∧ 5 % 5 = 0) := by
  refine ⟨by decide, by decide, by decide, ⟨by norm_num, by decide, by decide⟩⟩

/-- Primer 1, korak 3: vsota števk 15 je 1 + 5 = 6 (deljivo s 3), zato 3 ∣ 15 (najmanjše praštevilo); 15 : 3 = 5.
trditev: MAT-OS-7/prastevila-in-razcep#primer1-korak3
besedilo: »Tudi $15$ je deljivo s $3$, ker je $1 + 5 = 6$: $15 : 3 = 5$.« -/
theorem primer1_korak3 : (Nat.digits 10 15).sum = 1 + 5 ∧ 1 + 5 = 6 ∧ 3 ∣ 6 ∧ 3 ∣ 15 ∧ Nat.minFac 15 = 3 ∧
    15 / 3 = 5 ∧ 15 % 3 = 0 :=
  ⟨by norm_num, rfl, by decide, by decide, by norm_num, rfl, rfl⟩

/-- Primer 1, korak 4: 5 je praštevilo in 5 : 5 = 1; razcep števila 1 je prazen, zato se tu postopek konča.
trditev: MAT-OS-7/prastevila-in-razcep#primer1-korak4
besedilo: »$5$ je praštevilo: $5 : 5 = 1$. Tu se ustavimo.« -/
theorem primer1_korak4 : Nat.Prime 5 ∧ 5 / 5 = 1 ∧ 5 % 5 = 0 ∧ Nat.primeFactorsList 1 = [] :=
  ⟨by norm_num, rfl, rfl, Nat.primeFactorsList_one⟩

/-- Primer 1, korak 5: preizkus: zmnožek dobljenih prafaktorjev 2, 3, 3, 5 je 90.
trditev: MAT-OS-7/prastevila-in-razcep#primer1-korak5
besedilo: »Preverimo z množenjem: $2 \cdot 3 \cdot 3 \cdot 5 = 90$.« -/
theorem primer1_korak5 : 2 * 3 * 3 * 5 = 90 ∧ (Nat.primeFactorsList 90).prod = 90 ∧
    (∀ p ∈ [2, 3, 3, 5], Nat.Prime p) :=
  ⟨rfl, Nat.prod_primeFactorsList (by norm_num), by decide⟩
/-- Predpostavka trditve `primer1_korak5` se da izpolniti (p = 3). -/
example := primer1_korak5.2.2 3 (by decide)

/-- Primer 1: 90 = 2·45 = 2·3·15 = 2·3·3·5 = 2·3²·5, preizkus 2·3·3·5 = 90, razcep 2, 3, 3, 5.
trditev: MAT-OS-7/prastevila-in-razcep#primer1
besedilo: »Razcep je $90 = 2 \cdot 3^2 \cdot 5$.« -/
theorem primer1 : (90 : ℕ) = 2 * 3 ^ 2 * 5 ∧ Nat.primeFactorsList 90 = [2, 3, 3, 5] := by
  refine ⟨?_, by simp⟩
  calc (90 : ℕ) = 2 * 45 := by norm_num
    _ = 2 * 3 * 15 := by norm_num
    _ = 2 * 3 * 3 * 5 := by norm_num
    _ = 2 * 3 ^ 2 * 5 := by norm_num

/-! ## Primer 2: 119 -/

/-- Primer 2, korak 1: 11·11 = 121 > 119, zato je dovolj preizkusiti 2, 3, 5 in 7 (vsa praštevila p
s p·p ≤ 119).
trditev: MAT-OS-7/prastevila-in-razcep#primer2-meja
besedilo: »$11 \cdot 11 = 121$, kar je več kot $119$. Dovolj je preizkusiti $2$, $3$, $5$ in $7$.« -/
theorem primer2_meja :
    11 * 11 = 121 ∧ 121 > 119 ∧
      (Finset.range 120).filter (fun p => Nat.Prime p ∧ p * p ≤ 119) = {2, 3, 5, 7} := by
  refine ⟨rfl, by norm_num, by decide⟩

/-- Primer 2, korak 2: 2, 3 in 5 ne delijo 119; vsota števk je 1 + 1 + 9 = 11 in 3 ne deli 11.
trditev: MAT-OS-7/prastevila-in-razcep#primer2-korak2
besedilo: »Z $2$, $3$ in $5$ število ni deljivo; vsota števk je $1 + 1 + 9 = 11$, zato res ne s $3$.« -/
theorem primer2_korak2 : (¬ 2 ∣ 119 ∧ ¬ 3 ∣ 119 ∧ ¬ 5 ∣ 119) ∧ (Nat.digits 10 119).sum = 1 + 1 + 9 ∧
    1 + 1 + 9 = 11 ∧ ¬ 3 ∣ 11 := ⟨by decide, by norm_num, rfl, by decide⟩

/-- Primer 2, korak 3: 119 : 7 = 17, ostanek 0.
trditev: MAT-OS-7/prastevila-in-razcep#primer2-korak3
besedilo: »delimo: $119 : 7 = 17$. Deljenje gre brez ostanka.« -/
theorem primer2_korak3 : 119 / 7 = 17 ∧ 119 % 7 = 0 ∧ 7 ∣ 119 := by decide

/-- Primer 2, korak 4: 7 in 17 sta praštevili in 7·17 = 119, zato je 7, 17 razcep števila 119.
trditev: MAT-OS-7/prastevila-in-razcep#primer2-korak4
besedilo: »$17$ je praštevilo, zato je razcep končan: $7 \cdot 17 = 119$.« -/
theorem primer2_korak4 : Nat.Prime 17 ∧ Nat.Prime 7 ∧ 7 * 17 = 119 ∧ Nat.primeFactorsList 119 = [7, 17] :=
  ⟨by norm_num, by norm_num, rfl, by simp⟩

/-- Primer 2, koraki 2–4: 119 ni deljivo z 2, 3, 5 (vsota števk 1 + 1 + 9 = 11); 119 : 7 = 17 brez
ostanka; 17 je praštevilo in 7·17 = 119; zato 119 ni praštevilo (Ema nima prav).
trditev: MAT-OS-7/prastevila-in-razcep#primer2
besedilo: »Ema nima prav. Število $119$ je sestavljeno, njegov razcep je $119 = 7 \cdot 17$.« -/
theorem primer2 :
    ¬ 2 ∣ 119 ∧ (Nat.digits 10 119).sum = 1 + 1 + 9 ∧ 1 + 1 + 9 = 11 ∧ ¬ 3 ∣ 119 ∧ ¬ 5 ∣ 119 ∧
      (119 / 7 = 17 ∧ 119 % 7 = 0) ∧ Nat.Prime 17 ∧ 7 * 17 = 119 ∧ ¬ Nat.Prime 119 ∧
      Nat.primeFactorsList 119 = [7, 17] := by
  refine ⟨by norm_num, by norm_num, rfl, by norm_num, by norm_num, by decide, by norm_num, rfl,
    by norm_num, by simp⟩

/-! ## Primer 3: 126 žog -/

/-- Primer 3, korak 1: zaporedna deljenja z najmanjšim praštevilom (vsakič brez ostanka) pripeljejo 126 do 1.
trditev: MAT-OS-7/prastevila-in-razcep#primer3-korak1
besedilo: »Razcepimo $126$: $126 : 2 = 63$, $63 : 3 = 21$, $21 : 3 = 7$, $7 : 7 = 1$.« -/
theorem primer3_korak1 :
    (Nat.minFac 126 = 2 ∧ 126 / 2 = 63 ∧ 126 % 2 = 0) ∧ (Nat.minFac 63 = 3 ∧ 63 / 3 = 21 ∧ 63 % 3 = 0) ∧
      (Nat.minFac 21 = 3 ∧ 21 / 3 = 7 ∧ 21 % 3 = 0) ∧ (Nat.minFac 7 = 7 ∧ 7 / 7 = 1 ∧ 7 % 7 = 0) :=
  ⟨⟨by norm_num, rfl, rfl⟩, ⟨by norm_num, rfl, rfl⟩, ⟨by norm_num, rfl, rfl⟩, ⟨by norm_num, rfl, rfl⟩⟩

/-- Primer 3, koraka 1–2: 126 : 2 = 63, 63 : 3 = 21, 21 : 3 = 7, 7 : 7 = 1; torej 126 = 2·3²·7.
trditev: MAT-OS-7/prastevila-in-razcep#primer3-razcep
besedilo: »Torej je $126 = 2 \cdot 3^2 \cdot 7$, prafaktorji so $2, 3, 3, 7$.« -/
theorem primer3_razcep :
    (126 / 2 = 63 ∧ 126 % 2 = 0) ∧ (63 / 3 = 21 ∧ 63 % 3 = 0) ∧ (21 / 3 = 7 ∧ 21 % 3 = 0) ∧
      (7 / 7 = 1 ∧ 7 % 7 = 0) ∧ (126 : ℕ) = 2 * 3 ^ 2 * 7 ∧ Nat.primeFactorsList 126 = [2, 3, 3, 7] := by
  refine ⟨by decide, by decide, by decide, by decide, rfl, by simp⟩

/-- Primer 3, korak 3: med zmnožki nekaterih prafaktorjev 2, 3, 3, 7 sta med 10 in 20 natanko 2·7 = 14 in
2·3·3 = 18; vsi drugi so manjši od 10 (npr. 3·3 = 9) ali večji od 20 (npr. 3·7 = 21).
trditev: MAT-OS-7/prastevila-in-razcep#primer3-korak3
besedilo: »Iz njih sestavimo zmnožke med $10$ in $20$: $2 \cdot 7 = 14$ in $2 \cdot 3 \cdot 3 = 18$. Drugi zmnožki so premajhni (na primer $3 \cdot 3 = 9$) ali preveliki ($3 \cdot 7 = 21$).« -/
theorem primer3_korak3 :
    (2 * 7 = 14 ∧ 2 * 3 * 3 = 18 ∧ 3 * 3 = 9 ∧ 3 * 7 = 21) ∧
      (∀ m ∈ ([2, 3, 3, 7].sublists.map List.prod), (10 ≤ m ∧ m ≤ 20) ↔ (m = 14 ∨ m = 18)) ∧
      (14 ∈ [2, 3, 3, 7].sublists.map List.prod ∧ 18 ∈ [2, 3, 3, 7].sublists.map List.prod) ∧
      (∀ m ∈ ([2, 3, 3, 7].sublists.map List.prod), m ≠ 14 → m ≠ 18 → m < 10 ∨ 20 < m) := by decide
/-- Predpostavke trditve `primer3_korak3` se dajo izpolniti (m = 9 je premajhen, m = 21 prevelik). -/
example := And.intro (primer3_korak3.2.2.2 9 (by decide) (by decide) (by decide))
  (primer3_korak3.2.2.2 21 (by decide) (by decide) (by decide))

/-- Primer 3, koraki 3–4: 2·7 = 14 in 2·3·3 = 18; 3·3 = 9 je premajhno, 3·7 = 21 preveliko;
126 : 14 = 9 in 126 : 18 = 7.
trditev: MAT-OS-7/prastevila-in-razcep#primer3-koraki
besedilo: »Preverimo: $126 : 14 = 9$ in $126 : 18 = 7$.« -/
theorem primer3_koraki :
    2 * 7 = 14 ∧ 2 * 3 * 3 = 18 ∧ 3 * 3 = 9 ∧ 9 < 10 ∧ 3 * 7 = 21 ∧ 21 > 20 ∧
      (126 / 14 = 9 ∧ 126 % 14 = 0) ∧ (126 / 18 = 7 ∧ 126 % 18 = 0) := by decide

/-- Primer 3 (odgovor): število žog v mreži (od 10 do 20, brez ostanka) je natanko 14 ali 18.
trditev: MAT-OS-7/prastevila-in-razcep#primer3
besedilo: »V eni mreži je lahko $14$ žog (potrebuje $9$ mrež) ali $18$ žog (potrebuje $7$ mrež).« -/
theorem primer3 : (Nat.divisors 126).filter (fun d => 10 ≤ d ∧ d ≤ 20) = {14, 18} := by decide

/-! ## Primer 4: 168 -/

/-- Primer 4, korak 1: 168 je sodo in 168 : 2 = 84.
trditev: MAT-OS-7/prastevila-in-razcep#primer4-korak1
besedilo: »$168 : 2 = 84$, ker je $168$ sodo.« -/
theorem primer4_korak1 : Even 168 ∧ Nat.minFac 168 = 2 ∧ 168 / 2 = 84 ∧ 168 % 2 = 0 :=
  ⟨by decide, by norm_num, rfl, rfl⟩

/-- Primer 4, korak 2: 84 in 42 sta sodi, 84 : 2 = 42 in 42 : 2 = 21; dobljeno 21 je liho.
trditev: MAT-OS-7/prastevila-in-razcep#primer4-korak2
besedilo: »$84 : 2 = 42$ in $42 : 2 = 21$; obe števili sta sodi.« -/
theorem primer4_korak2 : (Even 84 ∧ 84 / 2 = 42 ∧ 84 % 2 = 0) ∧ (Even 42 ∧ 42 / 2 = 21 ∧ 42 % 2 = 0) ∧ Odd 21 := by
  decide

/-- Primer 4 in rešitev v premisli: 168 : 2 = 84, 84 : 2 = 42, 42 : 2 = 21, 21 : 3 = 7, 7 : 7 = 1;
168 = 2³·3·7, preizkus 8·3·7 = 168.
trditev: MAT-OS-7/prastevila-in-razcep#primer4
besedilo: »zato je $168 = 2^3 \cdot 3 \cdot 7$. Preizkus: $8 \cdot 3 \cdot 7 = 168$.« -/
theorem primer4 :
    (168 / 2 = 84 ∧ 168 % 2 = 0) ∧ (84 / 2 = 42 ∧ 42 / 2 = 21 ∧ 84 % 2 = 0 ∧ 42 % 2 = 0) ∧
      (21 / 3 = 7 ∧ 21 % 3 = 0) ∧ (7 / 7 = 1 ∧ 7 % 7 = 0) ∧ (168 : ℕ) = 2 ^ 3 * 3 * 7 ∧ 8 * 3 * 7 = 168 ∧
      Nat.primeFactorsList 168 = [2, 2, 2, 3, 7] := by
  refine ⟨by decide, by decide, by decide, by decide, rfl, rfl, by simp⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: 21 = 3·7 ni praštevilo, čeprav je liho.
trditev: MAT-OS-7/prastevila-in-razcep#napaka-21
besedilo: »Preizkusi še $3$, $5$, $7$: $21 = 3 \cdot 7$.« -/
theorem napaka_21 : Odd 21 ∧ 21 = 3 * 7 ∧ ¬ Nat.Prime 21 := ⟨by decide, rfl, by norm_num⟩

/-- Pogoste napake (prehitro ustavljanje) in Preveri se 4: 91 ni deljivo z 2, 3, 5 (za 119 glej `primer2`),
a 7·7 = 49 ≤ 91, in 91 = 7·13, zato 91 ni praštevilo.
trditev: MAT-OS-7/prastevila-in-razcep#napaka-91
besedilo: »Preizkušati moraš vsa praštevila $p$, pri katerih je $p \cdot p$ največ toliko kot število, torej tudi $7$: $91 = 7 \cdot 13$.« -/
theorem napaka_91 :
    ¬ 2 ∣ 91 ∧ ¬ 3 ∣ 91 ∧ ¬ 5 ∣ 91 ∧ 7 * 7 = 49 ∧ 49 ≤ 91 ∧ 91 = 7 * 13 ∧ ¬ Nat.Prime 91 := by
  refine ⟨by norm_num, by norm_num, by norm_num, rfl, by norm_num, rfl, by norm_num⟩

/-- Pogoste napake (branje potence): 2³ = 2·2·2 = 8, ne 2·3 = 6.
trditev: MAT-OS-7/prastevila-in-razcep#napaka-potenca
besedilo: »Potenca $2^3$ pomeni $2 \cdot 2 \cdot 2 = 8$.« -/
theorem napaka_potenca : (2 : ℕ) ^ 3 = 2 * 2 * 2 ∧ 2 * 2 * 2 = 8 ∧ (2 : ℕ) ^ 3 ≠ 2 * 3 := by decide

/-! ## Povzetek -/

/-- Povzetek: vsako n ≥ 1 je zmnožek potenc svojih različnih prafaktorjev (eksponent = število ponovitev v
razcepu); pri 84 so ponovitve 2 (dvakrat), 3 in 7 (enkrat), torej 84 = 2²·3·7.
trditev: MAT-OS-7/prastevila-in-razcep#povzetek-potenca
besedilo: »Enake faktorje zapišemo s potenco: $84 = 2^2 \cdot 3 \cdot 7$.« -/
theorem povzetek_potenca :
    (∀ n : ℕ, n ≠ 0 → ∏ p ∈ n.primeFactors, p ^ (Nat.primeFactorsList n).count p = n) ∧
      ((Nat.primeFactorsList 84).count 2 = 2 ∧ (Nat.primeFactorsList 84).count 3 = 1 ∧
        (Nat.primeFactorsList 84).count 7 = 1) ∧ 84 = 2 ^ 2 * 3 * 7 := by
  refine ⟨fun n hn => ?_, by simp, rfl⟩
  simp only [Nat.primeFactorsList_count_eq]
  exact Nat.prod_factorization_pow_eq_self hn
/-- Predpostavka trditve `povzetek_potenca` se da izpolniti (n = 84). -/
example := povzetek_potenca.1 84 (by norm_num)

/-! ## Drugače: Kot zgodba -/

/-- Kot zgodba: 60 = 2·30, 30 ni praštevilo; 2·2·3·5 = 60; Jan: 60 = 3·20, 20 = 2·2·5; obe roki sta
2, 2, 3, 5; 1·1·2·2·3·5 = 60 (zato karte 1 ni); 13 je praštevilo.
trditev: MAT-OS-7/prastevila-in-razcep#zgodba
besedilo: »Na mizi so zdaj $2, 2, 3, 5$, in res: $2 \cdot 2 \cdot 3 \cdot 5 = 60$.« -/
theorem zgodba :
    60 = 2 * 30 ∧ ¬ Nat.Prime 30 ∧ 2 * 2 * 3 * 5 = 60 ∧ 60 = 3 * 20 ∧ 20 = 2 * 2 * 5 ∧
      Nat.primeFactorsList 60 = [2, 2, 3, 5] ∧ [3, 2, 2, 5].Perm [2, 2, 3, 5] ∧
      1 * 1 * 2 * 2 * 3 * 5 = 60 ∧ Nat.Prime 13 := by
  refine ⟨rfl, by norm_num, rfl, rfl, rfl, by simp, by decide, rfl, by norm_num⟩

/-! ## Drugače: Korak za korakom (1260) -/

/-- Korak za korakom: 1260 : 2 = 630, 630 : 2 = 315, 315 : 3 = 105 (3 + 1 + 5 = 9), 105 : 3 = 35
(1 + 0 + 5 = 6), 35 : 5 = 7, 7 : 7 = 1.
trditev: MAT-OS-7/prastevila-in-razcep#korak-1260-deljenja
besedilo: »| $315$ | $3$ | $105$ | $3 + 1 + 5 = 9$ |« -/
theorem korak_1260_deljenja :
    (1260 / 2 = 630 ∧ 1260 % 2 = 0) ∧ (630 / 2 = 315 ∧ 630 % 2 = 0) ∧
      (3 + 1 + 5 = 9 ∧ 315 / 3 = 105 ∧ 315 % 3 = 0) ∧ (1 + 0 + 5 = 6 ∧ 105 / 3 = 35 ∧ 105 % 3 = 0) ∧
      (35 / 5 = 7 ∧ 35 % 5 = 0) ∧ (7 / 7 = 1 ∧ 7 % 7 = 0) := by decide

/-- Korak za korakom, četrta vrstica: vsota števk 105 je 1 + 0 + 5 = 6 (deljivo s 3), 105 : 3 = 35 brez ostanka;
3 je najmanjše praštevilo, ki deli 105.
trditev: MAT-OS-7/prastevila-in-razcep#korak-1260-105
besedilo: »| $105$ | $3$ | $35$ | $1 + 0 + 5 = 6$ |« -/
theorem korak_1260_105 : (Nat.digits 10 105).sum = 1 + 0 + 5 ∧ 1 + 0 + 5 = 6 ∧ 3 ∣ 6 ∧ Nat.minFac 105 = 3 ∧
    105 / 3 = 35 ∧ 105 % 3 = 0 := ⟨by norm_num, rfl, by decide, by norm_num, rfl, rfl⟩

/-- Korak za korakom: 1260 = 2²·3²·5·7, preizkus 4·9 = 36, 36·5 = 180, 180·7 = 1260; prafaktorji
2, 2, 3, 3, 5, 7.
trditev: MAT-OS-7/prastevila-in-razcep#korak-1260
besedilo: »Enake faktorje združi s potenco: $1\,260 = 2^2 \cdot 3^2 \cdot 5 \cdot 7$.« -/
theorem korak_1260 :
    Nat.primeFactorsList 1260 = [2, 2, 3, 3, 5, 7] ∧ (1260 : ℕ) = 2 ^ 2 * 3 ^ 2 * 5 * 7 := by
  refine ⟨by simp, ?_⟩
  calc (1260 : ℕ) = 180 * 7 := by norm_num
    _ = 36 * 5 * 7 := by norm_num
    _ = 4 * 9 * 5 * 7 := by norm_num
    _ = 2 ^ 2 * 3 ^ 2 * 5 * 7 := by norm_num

/-- Korak za korakom, korak 3: 2²·3² = 4·9 = 36, 36·5 = 180, 180·7 = 1260, torej je zmnožek razcepa res 1260.
trditev: MAT-OS-7/prastevila-in-razcep#korak-1260-preizkus
besedilo: »Preizkus z množenjem: $4 \cdot 9 = 36$, $36 \cdot 5 = 180$, $180 \cdot 7 = 1\,260$.« -/
theorem korak_1260_preizkus : (2 ^ 2 = 4 ∧ 3 ^ 2 = 9) ∧ 4 * 9 = 36 ∧ 36 * 5 = 180 ∧ 180 * 7 = 1260 ∧
    2 ^ 2 * 3 ^ 2 * 5 * 7 = 1260 := by decide

/-! ## Preveri se -/

/-- Preveri se 1: 2, 17 in 23 so praštevila (5·5 = 25 > 23), 27 = 3·3·3 pa ne.
trditev: MAT-OS-7/prastevila-in-razcep#kviz1
besedilo: »$27 = 3 \cdot 3 \cdot 3$ je sestavljeno število. Ostala tri so praštevila.« -/
theorem kviz1 :
    Nat.Prime 2 ∧ Nat.Prime 17 ∧ Nat.Prime 23 ∧ 5 * 5 = 25 ∧ 25 > 23 ∧ 27 = 3 * 3 * 3 ∧
      ¬ Nat.Prime 27 := by
  refine ⟨Nat.prime_two, by norm_num, by norm_num, rfl, by norm_num, rfl, by norm_num⟩

/-- Preveri se 1, 23: 2, 3 in 5 ne delijo 23, 5·5 = 25 > 23, zato (pravilo o p·p) je 23 praštevilo.
trditev: MAT-OS-7/prastevila-in-razcep#kviz1-23
besedilo: »$23$ ni deljivo z $2$, $3$ ali $5$, in $5 \cdot 5 = 25$ je že več kot $23$. Zato je praštevilo.« -/
theorem kviz1_23 : (¬ 2 ∣ 23 ∧ ¬ 3 ∣ 23 ∧ ¬ 5 ∣ 23) ∧ 5 * 5 = 25 ∧ 23 < 25 ∧ Nat.Prime 23 := by
  refine ⟨by decide, rfl, by norm_num, (preizkus_prastevila 23 (by norm_num)).mpr fun p hp hpp => ?_⟩
  have h5 : p < 5 := by nlinarith
  interval_cases p <;> revert hp <;> decide

/-- Preveri se 2: 150 : 2 = 75, 75 : 3 = 25, 25 : 5 = 5, 5 : 5 = 1; razcep je 2·3·5²; 2·75 in 2·3·25 nista
razcepa (75 = 3·5·5 in 25 = 5·5 nista praštevili); 2·3²·5 = 90 ≠ 150.
trditev: MAT-OS-7/prastevila-in-razcep#kviz2
besedilo: »$150 : 2 = 75$, $75 : 3 = 25$, $25 : 5 = 5$, $5 : 5 = 1$. Torej $150 = 2 \cdot 3 \cdot 5^2$.« -/
theorem kviz2 :
    (150 / 2 = 75 ∧ 75 / 3 = 25 ∧ 25 / 5 = 5 ∧ 5 / 5 = 1 ∧
      150 % 2 = 0 ∧ 75 % 3 = 0 ∧ 25 % 5 = 0 ∧ 5 % 5 = 0) ∧ (150 : ℕ) = 2 * 3 * 5 ^ 2 ∧
      Nat.primeFactorsList 150 = [2, 3, 5, 5] ∧ 75 = 3 * 5 * 5 ∧ ¬ Nat.Prime 75 ∧ 25 = 5 * 5 ∧
      ¬ Nat.Prime 25 ∧ (2 * 3 ^ 2 * 5 : ℕ) = 90 ∧ (90 : ℕ) ≠ 150 := by
  refine ⟨by decide, rfl, by simp, rfl, by norm_num, rfl, by norm_num, rfl, by norm_num⟩

/-- Preveri se 2, napačni odgovor 2·75: 75 = 3·5·5 ni praštevilo, zato 2, 75 ni seznam samih praštevil.
trditev: MAT-OS-7/prastevila-in-razcep#kviz2-75
besedilo: »$75$ ni praštevilo ($75 = 3 \cdot 5 \cdot 5$), zato razcep še ni končan.« -/
theorem kviz2_75 : 75 = 3 * 5 * 5 ∧ ¬ Nat.Prime 75 ∧ 2 * 75 = 150 ∧ ¬ ∀ p ∈ [2, 75], Nat.Prime p := by
  have h : ¬ Nat.Prime 75 := by norm_num
  exact ⟨rfl, h, rfl, fun hp => h (hp 75 (by simp))⟩

/-- Preveri se 2, napačni odgovor 2·3·25: 25 = 5·5 ni praštevilo, zato 2, 3, 25 ni razcep; v razcepu vsakega
števila so sama praštevila.
trditev: MAT-OS-7/prastevila-in-razcep#kviz2-25
besedilo: »$25 = 5 \cdot 5$ ni praštevilo. Razcep mora vsebovati same prafaktorje.« -/
theorem kviz2_25 : 25 = 5 * 5 ∧ ¬ Nat.Prime 25 ∧ (¬ ∀ p ∈ [2, 3, 25], Nat.Prime p) ∧
    ∀ n : ℕ, ∀ p ∈ Nat.primeFactorsList n, Nat.Prime p := by
  have h : ¬ Nat.Prime 25 := by norm_num
  exact ⟨rfl, h, fun hp => h (hp 25 (by simp)), fun _ _ hp => Nat.prime_of_mem_primeFactorsList hp⟩
/-- Predpostavka trditve `kviz2_25` se da izpolniti (n = 150, p = 5). -/
example := kviz2_25.2.2.2 150 5 (by simp)

/-- Preveri se 2, napačni odgovor 2·3²·5: vrednost je 2·9·5 = 90, ne 150; s potenco pri 5 pa je 2·3·5² = 150.
trditev: MAT-OS-7/prastevila-in-razcep#kviz2-90
besedilo: »Ta zapis da $2 \cdot 9 \cdot 5 = 90$. Potenco si dal napačnemu faktorju« -/
theorem kviz2_90 : 2 * 3 ^ 2 * 5 = 2 * 9 * 5 ∧ 2 * 9 * 5 = 90 ∧ 2 * 3 ^ 2 * 5 ≠ 150 ∧ 2 * 3 * 5 ^ 2 = 150 := by
  decide

/-- Preveri se 3: če so prafaktorji števila 2, 3, 3 in 5, je število 90; zato je sodo, ni deljivo s 4,
je deljivo z 18 (90 : 18 = 5) in ni deljivo s 7.
trditev: MAT-OS-7/prastevila-in-razcep#kviz3
besedilo: »$18 = 2 \cdot 3 \cdot 3$, vsi ti faktorji so v razcepu. Število je $90$, in $90 : 18 = 5$.« -/
theorem kviz3 (n : ℕ) (h : Nat.primeFactorsList n = [2, 3, 3, 5]) :
    n = 90 ∧ Even n ∧ ¬ 4 ∣ n ∧ 18 ∣ n ∧ 90 / 18 = 5 ∧ 90 % 18 = 0 ∧ ¬ 7 ∣ n := by
  have hn : n ≠ 0 := by rintro rfl; simp at h
  have h90 : n = 90 := by
    have := Nat.prod_primeFactorsList hn
    rw [h] at this
    simpa using this.symm
  subst h90
  refine ⟨rfl, by decide, by decide, by decide, rfl, rfl, by decide⟩
/-- Predpostavka trditve `kviz3` se da izpolniti (n = 90). -/
example := kviz3 90 (by simp)

/-- Preveri se 3, napačni odgovor »deljivo s 4«: n ≥ 1 je deljivo s 4 = 2·2 natanko tedaj, ko je v razcepu faktor 2
vsaj dvakrat; v razcepu 2, 3, 3, 5 je enkrat, zato število ni deljivo s 4.
trditev: MAT-OS-7/prastevila-in-razcep#kviz3-stiri
besedilo: »Za deljivost s $4 = 2 \cdot 2$ bi potreboval dva faktorja $2$, v razcepu pa je samo eden.« -/
theorem kviz3_stiri : 4 = 2 * 2 ∧ (∀ n : ℕ, n ≠ 0 → (4 ∣ n ↔ 2 ≤ (Nat.primeFactorsList n).count 2)) ∧
    [2, 3, 3, 5].count 2 = 1 ∧ ∀ n : ℕ, Nat.primeFactorsList n = [2, 3, 3, 5] → ¬ 4 ∣ n := by
  have h : ∀ n : ℕ, n ≠ 0 → (4 ∣ n ↔ 2 ≤ (Nat.primeFactorsList n).count 2) := fun n hn => by
    rw [Nat.primeFactorsList_count_eq, ← Nat.prime_two.pow_dvd_iff_le_factorization hn]; norm_num
  refine ⟨rfl, h, by decide, fun n hl => ?_⟩
  have hn : n ≠ 0 := by rintro rfl; simp at hl
  rw [h n hn, hl]; decide
/-- Predpostavke trditve `kviz3_stiri` se dajo izpolniti (n = 84 je deljivo s 4, n = 90 ima razcep 2, 3, 3, 5). -/
example := And.intro (kviz3_stiri.2.1 84 (by norm_num)) (kviz3_stiri.2.2.2 90 (by simp))

/-- Preveri se 4: Žanovi koraki (1)–(3) držijo, korak (4) ne: 7·7 = 49 < 91 in 91 = 7·13.
trditev: MAT-OS-7/prastevila-in-razcep#kviz4
besedilo: »In res: $91 = 7 \cdot 13$, zato $91$ ni praštevilo.« -/
theorem kviz4 :
    (Odd 91 ∧ ¬ 2 ∣ 91) ∧ ((Nat.digits 10 91).sum = 10 ∧ ¬ 3 ∣ 10 ∧ ¬ 3 ∣ 91) ∧
      (91 % 10 ≠ 0 ∧ 91 % 10 ≠ 5 ∧ ¬ 5 ∣ 91) ∧ 7 * 7 = 49 ∧ 49 < 91 ∧ 91 = 7 * 13 ∧
      ¬ Nat.Prime 91 := by
  refine ⟨⟨by decide, by norm_num⟩, ⟨by norm_num, by norm_num, by norm_num⟩, by norm_num, rfl,
    by norm_num, rfl, by norm_num⟩

/-- Preveri se 5, napačni odgovor »samo 6 in 9«: 2³ = 2·2·2 = 8 je zmnožek treh dvojk iz razcepa 72 in deli 72, zato
velikosti med 6 in 10 niso samo 6 in 9.
trditev: MAT-OS-7/prastevila-in-razcep#kviz5-osem
besedilo: »$2 \cdot 2 \cdot 2 = 8$. Potenca $2^3$ pomeni tri faktorje $2$.« -/
theorem kviz5_osem : 2 * 2 * 2 = 8 ∧ (∀ a : ℕ, a ^ 3 = a * a * a) ∧ 2 ^ 3 = 2 * 2 * 2 ∧ (6 ≤ 8 ∧ 8 ≤ 10 ∧ 8 ∣ 72) ∧
    (Nat.divisors 72).filter (fun d => 6 ≤ d ∧ d ≤ 10) ≠ {6, 9} :=
  ⟨rfl, fun a => by ring, rfl, by decide, by decide⟩

/-- Preveri se 5, napačni odgovor s 7 in 10: noben zmnožek nekaterih prafaktorjev 2, 2, 2, 3, 3 števila 72 ni 7 ali
10 = 2·5; pri deljenju 72 s 7 in z 10 ostane ostanek 2.
trditev: MAT-OS-7/prastevila-in-razcep#kviz5-sedem-deset
besedilo: »$7$ in $10 = 2 \cdot 5$ nista zmnožka prafaktorjev števila $72$, zato pri deljenju ostane ostanek.« -/
theorem kviz5_sedem_deset : 10 = 2 * 5 ∧ Nat.primeFactorsList 72 = [2, 2, 2, 3, 3] ∧
    (∀ l ∈ [2, 2, 2, 3, 3].sublists, l.prod ≠ 7 ∧ l.prod ≠ 10) ∧ 72 % 7 = 2 ∧ 72 % 10 = 2 :=
  ⟨rfl, by simp, by decide, rfl, rfl⟩
/-- Predpostavka trditve `kviz5_sedem_deset` se da izpolniti (podseznam 2, 2, 2). -/
example := kviz5_sedem_deset.2.2.1 [2, 2, 2] (by decide)

/-- Preveri se 5: 72 = 2³·3²; velikosti ekip od 6 do 10 brez ostanka so natanko 6, 8 in 9
(72 : 6 = 12, 72 : 8 = 9, 72 : 9 = 8); 7 in 10 ne delita 72.
trditev: MAT-OS-7/prastevila-in-razcep#kviz5
besedilo: »Res: $72 : 6 = 12$, $72 : 8 = 9$, $72 : 9 = 8$.« -/
theorem kviz5 :
    (72 : ℕ) = 2 ^ 3 * 3 ^ 2 ∧ (Nat.divisors 72).filter (fun d => 6 ≤ d ∧ d ≤ 10) = {6, 8, 9} ∧
      2 * 3 = 6 ∧ 2 * 2 * 2 = 8 ∧ 3 * 3 = 9 ∧ 72 / 6 = 12 ∧ 72 / 8 = 9 ∧ 72 / 9 = 8 ∧
      72 % 6 = 0 ∧ 72 % 8 = 0 ∧ 72 % 9 = 0 ∧ ¬ 7 ∣ 72 ∧ ¬ 10 ∣ 72 := by
  refine ⟨rfl, by decide, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by decide, by decide⟩

end Evklid.Lekcije.MAT_OS_7.PrastevilaInRazcep
