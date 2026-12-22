/-
vir: content/lessons/MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek.md
sha256: 373a1229036d0698fb7a5436d10007f6fa74fde9175c41055c87d3bbe4c87129
Model: kongruenca a ≡ b (mod n) je `a ≡ b [ZMOD n]` v celih številih; D(a, n) = `Int.gcd a n`; φ(n) = `Nat.totient n`
(povezava s štetjem tujih števil od 1 do n je `eulerjeva_funkcija`); red ord_n(a) je `red a n` = red ostanka a v `ZMod
n` (povezava z najmanjšim k > 0, za katerega je a^k ≡ 1, je `red_je_najmanjsi`; če a in n nista tuji, je `red a n` =
0). Dan v tednu je ostanek pri deljenju s 7, šteto od ponedeljka (0 = ponedeljek, 2 = sreda, 5 = sobota). Produkt v
formuli za φ teče po `n.primeFactors` in je zapisan v racionalnih številih.
Žaba s pravilom »pomnoži z a« je preslikava r ↦ a·r mod 7, n skokov je njena n-ta iteracija.
Eulerjev izrek je izpeljan iz `ZMod.pow_totient` (Mathlib), mali Fermatov izrek iz njega; dokaz iz lekcije z množenjem
ostankov 1, …, p − 1 je za praštevilo p posebej izveden v `zakaj_velja` (brez Eulerjevega izreka).
Ni v Leanu: dokaz Eulerjevega izreka z množenjem tujih ostankov po sestavljenem modulu; zgodbe (vremenska aplikacija,
bakterije, lokvanji) kot besedilo; risba cikla in simulacija kot slika; vprašanja in ponujeni odgovori kviza; tabela
simbolov; navodila (»dokončaj sam«, »napovej, nato preveri«).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.MaliFermatovInEulerjevIzrek

open Finset

/-- Red števila a po modulu n. -/
noncomputable def red (a : ℤ) (n : ℕ) : ℕ := orderOf (a : ZMod n)

/-- Prevod kongruence potence v `ZMod n`.
pomozno -/
theorem potenca_ena (a : ℤ) (n m : ℕ) : a ^ m ≡ 1 [ZMOD n] ↔ (a : ZMod n) ^ m = 1 := by
  rw [← ZMod.intCast_eq_intCast_iff]
  push_cast
  rfl

/-- a^m ≡ 1 (mod n) natanko tedaj, ko red deli m.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#red-deli-eksponent
besedilo: »Zato je $a^m \equiv 1 \pmod n$ natanko takrat, ko red deli $m$.« -/
theorem red_deli_eksponent (a : ℤ) (n m : ℕ) : a ^ m ≡ 1 [ZMOD n] ↔ red a n ∣ m := by
  rw [potenca_ena, red, orderOf_dvd_iff_pow_eq_one]

/-- Red je natanko k > 0, če je a^k ≡ 1 in noben manjši pozitivni eksponent ne da 1 (za računanje redov).
pomozno -/
theorem red_je (a : ℤ) (n k : ℕ) (hk : 0 < k) :
    red a n = k ↔ a ^ k ≡ 1 [ZMOD n] ∧ ∀ m, m < k → 0 < m → ¬ a ^ m ≡ 1 [ZMOD n] := by
  rw [red, orderOf_eq_iff hk]
  simp only [potenca_ena, ne_eq]

/-- Redi, ki jih računa lekcija.
pomozno -/
theorem redi :
    red 2 7 = 3 ∧ red 3 7 = 6 ∧ red 6 7 = 2 ∧ red 7 12 = 2 ∧ red 5 13 = 4 ∧ red 3 13 = 3 ∧ red 2 13 = 12 ∧
      red 4 13 = 6 ∧ red 3 100 = 20 := by
  refine ⟨(red_je _ _ _ (by norm_num)).2 (by decide), (red_je _ _ _ (by norm_num)).2 (by decide),
    (red_je _ _ _ (by norm_num)).2 (by decide), (red_je _ _ _ (by norm_num)).2 (by decide),
    (red_je _ _ _ (by norm_num)).2 (by decide), (red_je _ _ _ (by norm_num)).2 (by decide),
    (red_je _ _ _ (by norm_num)).2 (by decide), (red_je _ _ _ (by norm_num)).2 (by decide),
    (red_je _ _ _ (by norm_num)).2 (by decide)⟩

/-- Eksponent smemo zamenjati z ostankom pri deljenju s periodo k (a^k ≡ 1).
pomozno -/
theorem zmanjsaj {a n : ℤ} {k : ℕ} (h : a ^ k ≡ 1 [ZMOD n]) (m : ℕ) : a ^ m ≡ a ^ (m % k) [ZMOD n] := by
  have h1 := (h.pow (m / k)).mul_right (a ^ (m % k))
  rwa [one_pow, one_mul, ← pow_mul, ← pow_add, Nat.div_add_mod] at h1

/-- Tujost z modulom je isto kot obrnljivost v `ZMod n`.
pomozno -/
theorem obrnljiv (a : ℤ) (n : ℕ) : IsUnit (a : ZMod n) ↔ Int.gcd a n = 1 := by
  rw [ZMod.isUnit_intCast_iff_isCoprime, isCoprime_comm, Int.isCoprime_iff_gcd_eq_one]

/-- Za praštevilo p je p ∤ a isto kot D(a, p) = 1.
pomozno -/
theorem tuj_prastevilu {p : ℕ} (hp : p.Prime) (a : ℤ) : ¬ (p : ℤ) ∣ a ↔ Int.gcd a p = 1 := by
  rw [← Int.isCoprime_iff_gcd_eq_one, isCoprime_comm, (Nat.prime_iff_prime_int.1 hp).coprime_iff_not_dvd]

/-! ## Izreka -/

/-- Eulerjev izrek: za D(a, n) = 1 je a^φ(n) ≡ 1 (mod n).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#eulerjev-izrek
besedilo: »$$a^{\varphi(n)} \equiv 1 \pmod{n}$$« -/
theorem eulerjev_izrek {a : ℤ} {n : ℕ} (h : Int.gcd a n = 1) : a ^ n.totient ≡ 1 [ZMOD n] := by
  obtain ⟨u, hu⟩ := (obrnljiv a n).2 h
  rw [potenca_ena, ← hu, ← Units.val_pow_eq_pow_val, ZMod.pow_totient, Units.val_one]

example := eulerjev_izrek (a := 3) (n := 100) (by decide)

/-- Eulerjev izrek z besedami: sta a in n tuji, velja izrek.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#eulerjev-izrek-pogoj
besedilo: »**Eulerjev izrek.** Če sta $a$ in $n$ tuji, torej $D(a, n) = 1$, potem je« -/
theorem eulerjev_izrek_pogoj {a : ℤ} {n : ℕ} (h : IsCoprime a n) :
    Int.gcd a n = 1 ∧ a ^ n.totient ≡ 1 [ZMOD n] :=
  have h1 := Int.isCoprime_iff_gcd_eq_one.1 h
  ⟨h1, eulerjev_izrek h1⟩

example := eulerjev_izrek_pogoj (a := 3) (n := 100) (Int.isCoprime_iff_gcd_eq_one.2 (by decide))

/-- Mali Fermatov izrek: p praštevilo, p ∤ a, potem a^(p−1) ≡ 1 (mod p).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#mali-fermatov-izrek
besedilo: »$$a^{p-1} \equiv 1 \pmod{p}$$« -/
theorem mali_fermatov_izrek {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) :
    a ^ (p - 1) ≡ 1 [ZMOD p] := by
  have := eulerjev_izrek ((tuj_prastevilu hp a).1 ha)
  rwa [Nat.totient_prime hp] at this

example := mali_fermatov_izrek (p := 7) (by norm_num) (a := 3) (by norm_num)

/-- Različica za vsako celo število a: a^p ≡ a (mod p).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#mali-fermatov-za-vsak-a
besedilo: »$$a^{p} \equiv a \pmod{p}$$« -/
theorem mali_fermatov_za_vsak_a {p : ℕ} (hp : p.Prime) (a : ℤ) : a ^ p ≡ a [ZMOD p] := by
  have : Fact p.Prime := ⟨hp⟩
  rw [← ZMod.intCast_eq_intCast_iff]
  push_cast
  exact ZMod.pow_card _

example := mali_fermatov_za_vsak_a (p := 7) (by norm_num) 14

/-! ## Zakaj se tega učimo in vzorec -/

/-- Število 3^100 ima 48 števk.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#stevke
besedilo: »Število $3^{100}$ ima $48$ števk.« -/
theorem stevke : (Nat.digits 10 (3 ^ 100)).length = 48 := by
  rw [Nat.length_digits 10 _ (by norm_num) (by norm_num),
    (Nat.log_eq_iff (m := 47) (by norm_num)).2 (by norm_num)]

/-- Tabela ostankov 2^k, 3^k, 6^k po modulu 7 za k = 1, …, 6; v zadnji vrstici so enice; ko je a^k ≡ 1, se
zaporedje ponovi; pri 3 so ostanki pred enico (skupaj z njo) vsi od 1 do 6.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#tabela
besedilo: »V zadnji vrstici so same enice. Ko ostanek doseže $1$, se zaporedje začne znova.« -/
theorem tabela {a n : ℤ} {k : ℕ} (h : a ^ k ≡ 1 [ZMOD n]) (j : ℕ) :
    [1, 2, 3, 4, 5, 6].map (fun k => (2 : ℤ) ^ k % 7) = [2, 4, 1, 2, 4, 1] ∧
      [1, 2, 3, 4, 5, 6].map (fun k => (3 : ℤ) ^ k % 7) = [3, 2, 6, 4, 5, 1] ∧
      [1, 2, 3, 4, 5, 6].map (fun k => (6 : ℤ) ^ k % 7) = [6, 1, 6, 1, 6, 1] ∧
      a ^ (k + j) ≡ a ^ j [ZMOD n] := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  rw [pow_add]
  simpa using h.mul_right (a ^ j)

example := tabela (a := 3) (n := 7) (k := 6) (by decide) 4

/-- Premisli: 3^6 ≡ 1 (mod 7), 100 = 16·6 + 4, 3^100 ≡ 3^4 ≡ 4; od sobote (5) štirje dnevi: sreda (2).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#sobota
besedilo: »Ker je $3^6 \equiv 1 \pmod 7$, se ostanki ponavljajo s periodo $6$. Velja $100 = 16 \cdot 6 + 4$, zato je $3^{100} \equiv 3^4 \equiv 4 \pmod 7$. Od sobote naprej štirje dnevi: bo sreda.« -/
theorem sobota :
    3 ^ 6 ≡ 1 [ZMOD 7] ∧ (∀ j : ℕ, 3 ^ (6 + j) ≡ 3 ^ j [ZMOD 7]) ∧ 100 = 16 * 6 + 4 ∧
      3 ^ 100 ≡ 3 ^ 4 [ZMOD 7] ∧ 3 ^ 4 ≡ 4 [ZMOD 7] ∧ (5 + 4) % 7 = 2 ∧ (5 + 3 ^ 100) % 7 = 2 := by
  have h : 3 ^ 6 ≡ 1 [ZMOD 7] := by decide
  exact ⟨h, fun j => (tabela h j).2.2.2, by norm_num, zmanjsaj h 100, by decide, by norm_num, by norm_num⟩

/-- Simulacija po modulu 11: pri vsaki osnovi od 2 do 10 je deseta potenca kongruentna 1, prvi povratek na 1 je
torej najpozneje pri desetem koraku.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#simulacija-enajst
besedilo: »se vsako zaporedje vrne na $1$ najpozneje pri desetem koraku.« -/
theorem simulacija_enajst :
    ∀ a ∈ Finset.Icc (2 : ℤ) 10, a ^ 10 ≡ 1 [ZMOD 11] ∧ ∃ k ∈ Finset.Icc 1 10, a ^ k ≡ 1 [ZMOD 11] := by
  decide

example := simulacija_enajst 2 (by decide)

/-- Množenje z a (p ∤ a) le premeša ostanke 1, …, p − 1 (p praštevilo).
pomozno -/
theorem premesani_ostanki {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) :
    ((Ico (1 : ℤ) p).image fun r => a * r % p) = Ico (1 : ℤ) p := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp.pos
  have hpp := Nat.prime_iff_prime_int.1 hp
  apply Finset.eq_of_subset_of_card_le
  · intro s hs
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.1 hs
    rw [Finset.mem_Ico] at hr ⊢
    have h0 := Int.emod_nonneg (a * r) hp0.ne'
    have h1 := Int.emod_lt_of_pos (a * r) hp0
    refine ⟨?_, h1⟩
    by_contra hc
    have h2 : a * r % p = 0 := by omega
    rcases hpp.dvd_or_dvd (Int.dvd_of_emod_eq_zero h2) with h3 | h3
    · exact ha h3
    · have := Int.le_of_dvd (by omega) h3
      omega
  · rw [Finset.card_image_of_injOn]
    intro r hr s hs h
    rw [Finset.coe_Ico, Set.mem_Ico] at hr hs
    have h1 : a * r ≡ a * s [ZMOD p] := h
    have h2 := Int.ModEq.cancel_left_div_gcd hp0 h1
    rw [Int.gcd_comm, (tuj_prastevilu hp a).1 ha, Nat.cast_one, Int.ediv_one] at h2
    have h3 : r % p = s % p := h2
    rwa [Int.emod_eq_of_lt (by omega) hr.2, Int.emod_eq_of_lt (by omega) hs.2] at h3

/-- Produkta ostankov 1, …, p − 1 pred množenjem z a in po njem sta enaka po modulu p: a^(p−1)·∏ r ≡ ∏ r.
pomozno -/
theorem premesan_produkt {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) :
    a ^ (p - 1) * ∏ r ∈ Ico (1 : ℤ) p, r ≡ ∏ r ∈ Ico (1 : ℤ) p, r [ZMOD p] := by
  have hi := premesani_ostanki hp ha
  have hinj : Set.InjOn (fun r => a * r % p) (Ico (1 : ℤ) p) := Finset.card_image_iff.1 (by rw [hi])
  have h1 : ∏ r ∈ Ico (1 : ℤ) p, a * r % p = ∏ r ∈ Ico (1 : ℤ) p, r := by
    conv_rhs => rw [← hi, Finset.prod_image hinj]
  have h2 : ∏ r ∈ Ico (1 : ℤ) p, a * r = a ^ (p - 1) * ∏ r ∈ Ico (1 : ℤ) p, r := by
    rw [Finset.prod_mul_distrib, Finset.prod_const, Int.card_Ico]
    congr 2
    have := hp.pos
    omega
  rw [← h2]
  change (∏ r ∈ Ico (1 : ℤ) p, a * r) % p = (∏ r ∈ Ico (1 : ℤ) p, r) % p
  rw [Finset.prod_int_mod, h1]

/-- Krajšanje s produktom 1·2·…·(p − 1), ki je tuj s p, da a^(p−1) ≡ 1 (dokaz iz lekcije, brez Eulerjevega izreka).
pomozno -/
theorem fermat_z_mnozenjem {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) :
    ¬ (p : ℤ) ∣ ∏ r ∈ Ico (1 : ℤ) p, r ∧ a ^ (p - 1) ≡ 1 [ZMOD p] := by
  have hpp := Nat.prime_iff_prime_int.1 hp
  have h1 : ¬ (p : ℤ) ∣ ∏ r ∈ Ico (1 : ℤ) p, r := by
    intro h
    obtain ⟨r, hr, h2⟩ := hpp.exists_mem_finset_dvd h
    rw [Finset.mem_Ico] at hr
    have := Int.le_of_dvd (by omega) h2
    omega
  refine ⟨h1, (Int.modEq_iff_dvd.2 ?_).symm⟩
  have h3 := Int.modEq_iff_dvd.1 (premesan_produkt hp ha).symm
  rw [← sub_one_mul] at h3
  exact (hpp.dvd_or_dvd h3).resolve_right h1

/-- Zakaj izrek velja: 3·(1, …, 6) po modulu 7 so 3, 6, 2, 5, 1, 4, zato 3^6·6! ≡ 6!; 6! je tuje s 7, ostane
3^6 ≡ 1. Splošno za praštevilo p in p ∤ a: množenje premeša ostanke 1, …, p − 1, zato sta produkta enaka po modulu p;
p ne deli produkta 1·2·…·(p − 1), po krajšanju ostane a^(p−1) ≡ 1.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#zakaj-velja
besedilo: »Dobiš $3, 6, 2, 5, 1, 4$: isti ostanki v drugem vrstnem redu. Zato sta produkta enaka po modulu $7$: $3^6 \cdot 6! \equiv 6! \pmod 7$. Število $6!$ je tuje s $7$, zato smemo z njim krajšati in ostane $3^6 \equiv 1$. Enak premislek deluje za vsako praštevilo $p$ in vsak $a$, ki ga $p$ ne deli.« -/
theorem zakaj_velja {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) :
    [1, 2, 3, 4, 5, 6].map (fun r => 3 * r % 7) = [3, 6, 2, 5, 1, 4] ∧
      [3, 6, 2, 5, 1, 4].Perm [1, 2, 3, 4, 5, 6] ∧
      3 ^ 6 * (Nat.factorial 6 : ℤ) ≡ (Nat.factorial 6 : ℤ) [ZMOD 7] ∧ Nat.Coprime (Nat.factorial 6) 7 ∧
      3 ^ 6 ≡ 1 [ZMOD 7] ∧ ((Ico (1 : ℤ) p).image fun r => a * r % p) = Ico (1 : ℤ) p ∧
      a ^ (p - 1) * ∏ r ∈ Ico (1 : ℤ) p, r ≡ ∏ r ∈ Ico (1 : ℤ) p, r [ZMOD p] ∧
      ¬ (p : ℤ) ∣ ∏ r ∈ Ico (1 : ℤ) p, r ∧ a ^ (p - 1) ≡ 1 [ZMOD p] :=
  ⟨by decide, by decide, by decide, by decide, by decide, premesani_ostanki hp ha, premesan_produkt hp ha,
    fermat_z_mnozenjem hp ha⟩

example := zakaj_velja (p := 7) (by norm_num) (a := 3) (by norm_num)

/-! ## Red števila -/

/-- Red je najmanjši naravni k, za katerega je a^k ≡ 1 (mod n) (a tuj z n > 0); po modulu 7 imajo 2, 3, 6 rede
3, 6, 2.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#red-je-najmanjsi
besedilo: »Naj bosta $a$ in $n$ tuji števili. Najmanjši naravni $k$, za katerega je $a^k \equiv 1 \pmod n$, imenujemo **red** števila $a$ po modulu $n$. Pišemo $\mathrm{ord}_n(a)$. Po modulu $7$ je red števila $2$ enak $3$, red števila $3$ je $6$, red števila $6$ je $2$.« -/
theorem red_je_najmanjsi {a : ℤ} {n : ℕ} (hn : 0 < n) (h : Int.gcd a n = 1) :
    IsLeast {k : ℕ | 0 < k ∧ a ^ k ≡ 1 [ZMOD n]} (red a n) ∧ red 2 7 = 3 ∧ red 3 7 = 6 ∧ red 6 7 = 2 := by
  refine ⟨⟨⟨?_, (red_deli_eksponent a n _).2 dvd_rfl⟩, ?_⟩, redi.1, redi.2.1, redi.2.2.1⟩
  · exact Nat.pos_of_dvd_of_pos ((red_deli_eksponent a n _).1 (eulerjev_izrek h)) (Nat.totient_pos.2 hn)
  · rintro k ⟨hk, h1⟩
    exact Nat.le_of_dvd hk ((red_deli_eksponent a n k).1 h1)

example := red_je_najmanjsi (a := 3) (n := 7) (by norm_num) (by decide)

/-- Če je p praštevilo in p ∤ a, red a po modulu p deli p − 1.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#red-deli-p-minus-1
besedilo: »Iz malega Fermatovega izreka sledi: če je $p$ praštevilo in $p \nmid a$, red števila $a$ po modulu $p$ deli $p - 1$.« -/
theorem red_deli_p_minus_1 {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) : red a p ∣ p - 1 :=
  (red_deli_eksponent a p _).1 (mali_fermatov_izrek hp ha)

example := red_deli_p_minus_1 (p := 7) (by norm_num) (a := 2) (by norm_num)

/-- Če ima a po praštevilskem modulu p red k > 0, k deli p − 1.
pomozno -/
theorem mozni_red {p k : ℕ} (hp : p.Prime) (hk : 0 < k) {a : ℤ} (h : red a p = k) : k ∣ p - 1 := by
  rw [← h]
  apply red_deli_p_minus_1 hp
  intro hd
  have h1 := (red_deli_eksponent a p k).2 (by rw [h])
  have h2 := (Int.modEq_iff_dvd.1 h1)
  have h3 : (p : ℤ) ∣ 1 := by
    have := dvd_add h2 (dvd_pow hd hk.ne')
    simpa using this
  have := Int.le_of_dvd one_pos h3
  have := hp.two_le
  omega

/-- Premisli: po modulu 11 noben red ni 4; red deli 10, delitelji 10 so 1, 2, 5, 10.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#red-stiri
besedilo: »Ne. Red deli $11 - 1 = 10$, delitelji števila $10$ pa so $1$, $2$, $5$ in $10$. Število $4$ ni med njimi.« -/
theorem red_stiri :
    (¬ ∃ a : ℤ, red a 11 = 4) ∧ 11 - 1 = 10 ∧ Nat.divisors 10 = {1, 2, 5, 10} ∧ 4 ∉ Nat.divisors 10 := by
  refine ⟨?_, by norm_num, by decide, by decide⟩
  rintro ⟨a, h⟩
  have := mozni_red (by norm_num) (by norm_num) h
  norm_num at this

/-! ## Eulerjeva funkcija -/

/-- Modul 10: 3⁴ = 81 ≡ 1, eksponent 9 ne deluje (3⁹ ≡ 3 ≢ 1); tuji ostanki so 1, 3, 7, 9, torej štirje.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#modul-deset
besedilo: »Velja $3^4 = 81 \equiv 1 \pmod{10}$, eksponent $9 = 10 - 1$ pa ne deluje: $3^9 \equiv 3 \pmod{10}$. Pravi eksponent je število ostankov, ki so tuji z modulom. Pri $10$ so to $1, 3, 7, 9$, torej štirje.« -/
theorem modul_deset :
    (3 : ℤ) ^ 4 = 81 ∧ 81 ≡ 1 [ZMOD 10] ∧ 9 = 10 - 1 ∧ 3 ^ 9 ≡ 3 [ZMOD 10] ∧ ¬ 3 ^ 9 ≡ 1 [ZMOD 10] ∧
      ((range 10).filter fun r => Nat.Coprime 10 r) = {1, 3, 7, 9} ∧
      ((range 10).filter fun r => Nat.Coprime 10 r).card = 4 ∧ Nat.totient 10 = 4 := by
  refine ⟨by norm_num, by decide, by norm_num, by decide, by decide, by decide, by decide, by decide⟩

/-- φ(n) šteje števila od 1 do n, tuja z n; φ(p) = p − 1; φ(p^k) = p^k − p^(k−1) (k ≥ 1).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#eulerjeva-funkcija
besedilo: »**Eulerjeva funkcija** $\varphi(n)$ pove, koliko števil med $1$ in $n$ je tujih z $n$. Za praštevilo je $\varphi(p) = p - 1$. Za potenco praštevila velja $\varphi(p^k) = p^k - p^{k-1}$« -/
theorem eulerjeva_funkcija {p k : ℕ} (hp : p.Prime) (hk : 0 < k) :
    (∀ n : ℕ, Nat.totient n = ((Icc 1 n).filter fun x => Nat.Coprime n x).card) ∧
      Nat.totient p = p - 1 ∧ Nat.totient (p ^ k) = p ^ k - p ^ (k - 1) := by
  refine ⟨fun n => ?_, Nat.totient_prime hp, ?_⟩
  · rw [← Nat.filter_coprime_Ico_eq_totient n 1]
    congr 2
    ext x
    simp only [mem_Ico, mem_Icc]
    omega
  · rw [Nat.totient_prime_pow hp hk, Nat.mul_sub, mul_one, ← pow_succ, Nat.sub_add_cancel hk]

example := eulerjeva_funkcija (p := 5) (k := 2) (by norm_num) (by norm_num)

/-- φ(mn) = φ(m)φ(n) za tuji m, n.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#phi-mnozilnost
besedilo: »za tuji števili $m$ in $n$ pa $\varphi(mn) = \varphi(m)\,\varphi(n)$.« -/
theorem phi_mnozilnost {m n : ℕ} (hmn : Nat.Coprime m n) :
    Nat.totient (m * n) = Nat.totient m * Nat.totient n := Nat.totient_mul hmn

example := phi_mnozilnost (m := 4) (n := 25) (by norm_num)

/-- Splošno pravilo: φ(n) = n·∏(1 − 1/q) po praštevilih q ∣ n.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#phi-produkt
besedilo: »$$\varphi(n) = n \prod_{q \mid n} \left(1 - \frac{1}{q}\right)$$« -/
theorem phi_produkt (n : ℕ) : (Nat.totient n : ℚ) = n * ∏ q ∈ n.primeFactors, (1 - 1 / (q : ℚ)) := by
  simpa only [one_div] using Nat.totient_eq_mul_prod_factors n

/-- φ(100) = 40.
pomozno -/
theorem phi_sto : Nat.totient 100 = 40 := by decide +kernel

/-- 100 = 2²·5², φ(100) = 100·(1/2)·(4/5) = 40.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#phi-sto
besedilo: »Na primer $100 = 2^2 \cdot 5^2$, zato je $\varphi(100) = 100 \cdot \frac{1}{2} \cdot \frac{4}{5} = 40$.« -/
theorem phi_sto_racun :
    100 = 2 ^ 2 * 5 ^ 2 ∧ (Nat.totient 100 : ℚ) = 100 * (1 / 2) * (4 / 5) ∧
      (100 : ℚ) * (1 / 2) * (4 / 5) = 40 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [phi_sto]
  norm_num

/-- Mali Fermatov izrek je Eulerjev izrek pri n = p: φ(p) = p − 1 in p ∤ a pomeni D(a, p) = 1.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#poseben-primer
besedilo: »Mali Fermatov izrek je poseben primer za $n = p$.« -/
theorem poseben_primer {p : ℕ} (hp : p.Prime) (a : ℤ) :
    Nat.totient p = p - 1 ∧ (¬ (p : ℤ) ∣ a ↔ Int.gcd a p = 1) ∧
      (a ^ Nat.totient p ≡ 1 [ZMOD p] ↔ a ^ (p - 1) ≡ 1 [ZMOD p]) :=
  ⟨Nat.totient_prime hp, tuj_prastevilu hp a, by rw [Nat.totient_prime hp]⟩

example := poseben_primer (p := 7) (by norm_num) 3

/-- Uporaba: pri D(a, n) = 1 smemo eksponentu odšteti večkratnik φ(n) ali reda; eksponent zamenjamo z ostankom pri
deljenju s φ(n) ali z redom.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#uporaba
besedilo: »Pri $D(a, n) = 1$ smeš eksponentu odšteti poljuben večkratnik $\varphi(n)$, še bolje reda. Ogromen eksponent tako zamenjaš z njegovim majhnim ostankom pri deljenju s $\varphi(n)$ ali z redom.« -/
theorem uporaba {a : ℤ} {n : ℕ} (h : Int.gcd a n = 1) (m t : ℕ) :
    a ^ (m + n.totient * t) ≡ a ^ m [ZMOD n] ∧ a ^ (m + red a n * t) ≡ a ^ m [ZMOD n] ∧
      a ^ m ≡ a ^ (m % n.totient) [ZMOD n] ∧ a ^ m ≡ a ^ (m % red a n) [ZMOD n] := by
  have h1 := eulerjev_izrek h
  have h2 := (red_deli_eksponent a n _).2 (dvd_refl (red a n))
  have key : ∀ k : ℕ, a ^ k ≡ 1 [ZMOD n] → a ^ (m + k * t) ≡ a ^ m [ZMOD n] := fun k hk => by
    rw [pow_add, pow_mul]
    simpa using (hk.pow t).mul_left (a ^ m)
  exact ⟨key _ h1, key _ h2, zmanjsaj h1 m, zmanjsaj h2 m⟩

example := uporaba (a := 3) (n := 100) (by decide) 26 50

/-! ## Rešeni primeri -/

/-- Primer 1, formula.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-1-formula
besedilo: »Mali Fermatov izrek: $a^{p-1} \equiv 1 \pmod p$, če $p \nmid a$« -/
theorem primer1_formula {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) : a ^ (p - 1) ≡ 1 [ZMOD p] :=
  mali_fermatov_izrek hp ha

example := primer1_formula (p := 11) (by norm_num) (a := 2) (by norm_num)

/-- Primer 1, 1. korak.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-1-fermat
besedilo: »Število $11$ je praštevilo in ne deli $2$, zato velja $2^{10} \equiv 1 \pmod{11}$.« -/
theorem primer1_fermat : Nat.Prime 11 ∧ ¬ (11 : ℤ) ∣ 2 ∧ 2 ^ 10 ≡ 1 [ZMOD 11] :=
  ⟨by norm_num, by norm_num, by decide⟩

/-- Primer 1, 2. korak.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-1-eksponent
besedilo: »Eksponent delimo z $10$: $2025 = 202 \cdot 10 + 5$.« -/
theorem primer1_eksponent : 2025 = 202 * 10 + 5 ∧ 2025 / 10 = 202 ∧ 2025 % 10 = 5 := by norm_num

/-- Primer 1, 3. korak: 2^2025 = (2^10)^202·2^5 ≡ 1·32 (mod 11).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-1-racun
besedilo: »Zato je $2^{2025} = (2^{10})^{202} \cdot 2^5 \equiv 1 \cdot 32 \pmod{11}$.« -/
theorem primer1_racun :
    (2 : ℤ) ^ 2025 = (2 ^ 10) ^ 202 * 2 ^ 5 ∧ (2 ^ 10) ^ 202 * 2 ^ 5 ≡ 1 * 32 [ZMOD 11] := by
  refine ⟨by rw [← pow_mul, ← pow_add], ?_⟩
  have h : 2 ^ 10 ≡ 1 [ZMOD 11] := by decide
  have h1 := (h.pow 202).mul_right (2 ^ 5)
  rw [one_pow] at h1
  exact h1

/-- Primer 1, 4. korak.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-1-ostanek
besedilo: »$32 = 2 \cdot 11 + 10$, ostanek je $10$.« -/
theorem primer1_ostanek : 32 = 2 * 11 + 10 ∧ 32 % 11 = 10 := by norm_num

/-- Primer 1, odgovor: 2^2025 da pri deljenju z 11 ostanek 10.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-1
besedilo: »Odgovor: $2^{2025}$ da pri deljenju z $11$ ostanek $10$.« -/
theorem primer1 : (2 : ℤ) ^ 2025 % 11 = 10 := by
  have h := primer1_racun.2
  rw [← primer1_racun.1] at h
  exact h.trans (show 1 * 32 ≡ 10 [ZMOD 11] by decide)

/-- Primer 2, formula: Eulerjev izrek in φ(100) = 40.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-2-formula
besedilo: »Eulerjev izrek: $a^{\varphi(n)} \equiv 1 \pmod n$, če $D(a, n) = 1$; $\varphi(100) = 40$« -/
theorem primer2_formula {a : ℤ} {n : ℕ} (h : Int.gcd a n = 1) :
    a ^ n.totient ≡ 1 [ZMOD n] ∧ Nat.totient 100 = 40 := ⟨eulerjev_izrek h, phi_sto⟩

example := primer2_formula (a := 3) (n := 100) (by decide)

/-- Primer 2, 1. korak: D(3, 100) = 1, φ(100) = 40, 3^40 ≡ 1 (mod 100).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-2-euler
besedilo: »$D(3, 100) = 1$, zato smemo uporabiti Eulerjev izrek. Ker je $\varphi(100) = 40$, je $3^{40} \equiv 1 \pmod{100}$.« -/
theorem primer2_euler : Int.gcd 3 100 = 1 ∧ Nat.totient 100 = 40 ∧ 3 ^ 40 ≡ 1 [ZMOD 100] :=
  ⟨by decide, phi_sto, by decide⟩

/-- Primer 2, 2. korak: 2026 = 50·40 + 26, 3^2026 ≡ 3^26.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-2-eksponent
besedilo: »$2026 = 50 \cdot 40 + 26$, torej $3^{2026} \equiv 3^{26} \pmod{100}$.« -/
theorem primer2_eksponent : 2026 = 50 * 40 + 26 ∧ 3 ^ 2026 ≡ 3 ^ 26 [ZMOD 100] :=
  ⟨by norm_num, zmanjsaj primer2_euler.2.2 2026⟩

/-- Primer 2, 3. korak.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-2-deseta
besedilo: »$3^{10} = 59049 \equiv 49 \pmod{100}$.« -/
theorem primer2_deseta : (3 : ℤ) ^ 10 = 59049 ∧ 59049 ≡ 49 [ZMOD 100] := ⟨by norm_num, by decide⟩

/-- Primer 2, 4. korak: 3^20 ≡ 49² = 2401 ≡ 1; red deli 20; vsak manjši delitelj 20 deli 4 ali 10; 3⁴ = 81 in 3^10
ne dasta 1; red je 20 < 40.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-2-red
besedilo: »$3^{20} \equiv 49^2 = 2401 \equiv 1 \pmod{100}$. Red števila $3$ torej deli $20$. Vsak manjši delitelj števila $20$ deli $4$ ali $10$, a $3^4 = 81$ in $3^{10}$ ne dasta ostanka $1$. Zato je red enak $20$, torej manjši od $\varphi(100) = 40$.« -/
theorem primer2_red :
    3 ^ 20 ≡ 49 ^ 2 [ZMOD 100] ∧ (49 : ℤ) ^ 2 = 2401 ∧ 2401 ≡ 1 [ZMOD 100] ∧ red 3 100 ∣ 20 ∧
      (Nat.divisors 20).erase 20 ⊆ Nat.divisors 4 ∪ Nat.divisors 10 ∧ (3 : ℤ) ^ 4 = 81 ∧
      ¬ 3 ^ 4 ≡ 1 [ZMOD 100] ∧ ¬ 3 ^ 10 ≡ 1 [ZMOD 100] ∧ red 3 100 = 20 ∧ 20 < Nat.totient 100 ∧
      Nat.totient 100 = 40 := by
  have hr : red 3 100 = 20 := redi.2.2.2.2.2.2.2.2
  refine ⟨by decide, by norm_num, by decide, by rw [hr], by decide, by norm_num, by decide, by decide, hr,
    by rw [phi_sto]; norm_num, phi_sto⟩

/-- Primer 2, 5. korak: 3^26 = 3^20·3^6 ≡ 3^6 = 729 ≡ 29.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-2-racun
besedilo: »$3^{26} = 3^{20} \cdot 3^6 \equiv 3^6 = 729 \equiv 29 \pmod{100}$.« -/
theorem primer2_racun :
    (3 : ℤ) ^ 26 = 3 ^ 20 * 3 ^ 6 ∧ 3 ^ 20 * 3 ^ 6 ≡ 3 ^ 6 [ZMOD 100] ∧ (3 : ℤ) ^ 6 = 729 ∧
      729 ≡ 29 [ZMOD 100] := by
  refine ⟨by norm_num, by decide, by norm_num, by decide⟩

/-- Primer 2, odgovor: zadnji dve števki 3^2026 sta 29.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-2
besedilo: »Odgovor: število bakterij bi se končalo na $29$.« -/
theorem primer2 : (3 : ℤ) ^ 2026 % 100 = 29 :=
  primer2_eksponent.2.trans (show 3 ^ 26 ≡ 29 [ZMOD 100] by decide)

/-- Primer 3, formula: a^(p−1) ≡ 1 za p ∤ a; iz (p−1) ∣ 12 sledi n^12 ≡ 1 (mod p) (za p ∤ n).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-3-formula
besedilo: »$a^{p-1} \equiv 1 \pmod p$, če $p \nmid a$; iz $(p-1) \mid 12$ sledi $n^{12} \equiv 1 \pmod p$« -/
theorem primer3_formula {p : ℕ} (hp : p.Prime) {n : ℤ} (hn : ¬ (p : ℤ) ∣ n) (h12 : (p - 1) ∣ 12) :
    n ^ (p - 1) ≡ 1 [ZMOD p] ∧ n ^ 12 ≡ 1 [ZMOD p] := by
  have h := mali_fermatov_izrek hp hn
  refine ⟨h, ?_⟩
  rw [red_deli_eksponent] at h ⊢
  exact h.trans h12

example := primer3_formula (p := 7) (by norm_num) (n := 2) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: 2730 = 2·3·5·7·13; x je deljiv z 2730 natanko tedaj, ko je deljiv z vsemi petimi
praštevili.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-3-razcep
besedilo: »Razcep: $2730 = 2 \cdot 3 \cdot 5 \cdot 7 \cdot 13$. Ta praštevila so različna, zato je dovolj pokazati, da vsako od njih deli $n^{13} - n$.« -/
theorem primer3_razcep :
    2730 = 2 * 3 * 5 * 7 * 13 ∧ (Nat.Prime 2 ∧ Nat.Prime 3 ∧ Nat.Prime 5 ∧ Nat.Prime 7 ∧ Nat.Prime 13) ∧
      ∀ n : ℤ, 2730 ∣ n ^ 13 - n ↔
        2 ∣ n ^ 13 - n ∧ 3 ∣ n ^ 13 - n ∧ 5 ∣ n ^ 13 - n ∧ 7 ∣ n ^ 13 - n ∧ 13 ∣ n ^ 13 - n := by
  refine ⟨by norm_num, by norm_num, fun n => ?_⟩
  generalize n ^ 13 - n = x
  omega

/-- Primer 3, 2. korak: p − 1 je po vrsti 1, 2, 4, 6, 12, vsa delijo 12.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-3-delitelji
besedilo: »Za ta praštevila je $p - 1$ po vrsti $1, 2, 4, 6, 12$. Vsa ta števila delijo $12$.« -/
theorem primer3_delitelji :
    [2, 3, 5, 7, 13].map (fun p => p - 1) = [1, 2, 4, 6, 12] ∧ 1 ∣ 12 ∧ 2 ∣ 12 ∧ 4 ∣ 12 ∧ 6 ∣ 12 ∧ 12 ∣ 12 := by
  decide

/-- Primer 3, 3. korak: za p ∤ n in (p−1) ∣ 12 je n^12 ≡ 1 in n^13 ≡ n (mod p).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-3-prvi-primer
besedilo: »Če $p \nmid n$, je $n^{p-1} \equiv 1 \pmod p$. Ker $(p - 1) \mid 12$, sledi $n^{12} \equiv 1$ in zato $n^{13} \equiv n \pmod p$.« -/
theorem primer3_prvi_primer {p : ℕ} (hp : p.Prime) {n : ℤ} (hn : ¬ (p : ℤ) ∣ n) (h12 : (p - 1) ∣ 12) :
    n ^ (p - 1) ≡ 1 [ZMOD p] ∧ n ^ 12 ≡ 1 [ZMOD p] ∧ n ^ 13 ≡ n [ZMOD p] := by
  obtain ⟨h1, h2⟩ := primer3_formula hp hn h12
  refine ⟨h1, h2, ?_⟩
  have := h2.mul_right n
  rwa [one_mul, ← pow_succ] at this

example := primer3_prvi_primer (p := 7) (by norm_num) (n := 2) (by norm_num) (by norm_num)

/-- Primer 3, 4. korak: če p ∣ n, p deli n^13 in n, zato tudi n^13 − n.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-3-drugi-primer
besedilo: »Če $p \mid n$, sta $n^{13}$ in $n$ oba deljiva s $p$, zato $p \mid n^{13} - n$.« -/
theorem primer3_drugi_primer {p n : ℤ} (h : p ∣ n) : p ∣ n ^ 13 ∧ p ∣ n ∧ p ∣ n ^ 13 - n :=
  ⟨dvd_pow h (by norm_num), h, dvd_sub (dvd_pow h (by norm_num)) h⟩

example := primer3_drugi_primer (p := 7) (n := 14) (by norm_num)

/-- Praštevilo p z (p−1) ∣ 12 deli n^13 − n za vsak n.
pomozno -/
theorem primer3_p {p : ℕ} (hp : p.Prime) (h12 : (p - 1) ∣ 12) (n : ℤ) : (p : ℤ) ∣ n ^ 13 - n := by
  by_cases hn : (p : ℤ) ∣ n
  · exact (primer3_drugi_primer hn).2.2
  · exact Int.modEq_iff_dvd.1 (primer3_prvi_primer hp hn h12).2.2.symm

/-- Primer 3, 5. korak: vseh pet praštevil deli n^13 − n, zato tudi 2730; pri n = 2: 2^13 − 2 = 8190 = 3·2730.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-3-produkt
besedilo: »Vseh pet praštevil deli $n^{13} - n$. Ker so različna, deli tudi njihov produkt $2730$. Preizkus pri $n = 2$: $2^{13} - 2 = 8190 = 3 \cdot 2730$.« -/
theorem primer3_produkt (n : ℤ) :
    (2 ∣ n ^ 13 - n ∧ 3 ∣ n ^ 13 - n ∧ 5 ∣ n ^ 13 - n ∧ 7 ∣ n ^ 13 - n ∧ 13 ∣ n ^ 13 - n) ∧
      2730 ∣ n ^ 13 - n ∧ (2 : ℤ) ^ 13 - 2 = 8190 ∧ (8190 : ℤ) = 3 * 2730 := by
  have h : 2 ∣ n ^ 13 - n ∧ 3 ∣ n ^ 13 - n ∧ 5 ∣ n ^ 13 - n ∧ 7 ∣ n ^ 13 - n ∧ 13 ∣ n ^ 13 - n :=
    ⟨primer3_p (p := 2) (by norm_num) (by norm_num) n, primer3_p (p := 3) (by norm_num) (by norm_num) n,
      primer3_p (p := 5) (by norm_num) (by norm_num) n, primer3_p (p := 7) (by norm_num) (by norm_num) n,
      primer3_p (p := 13) (by norm_num) (by norm_num) n⟩
  exact ⟨h, (primer3_razcep.2.2 n).2 h, by norm_num, by norm_num⟩

/-- Primer 3, odgovor: 2730 ∣ n^13 − n za vsako celo število n.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-3
besedilo: »Odgovor: $2730 \mid n^{13} - n$ za vsako celo število $n$.« -/
theorem primer3 (n : ℤ) : 2730 ∣ n ^ 13 - n := (primer3_produkt n).2.1

/-- Primer 4, formula: a^m ≡ 1 (mod p) natanko tedaj, ko ord_p(a) ∣ m.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-4-formula
besedilo: »$a^m \equiv 1 \pmod p$ natanko takrat, ko $\mathrm{ord}_p(a) \mid m$« -/
theorem primer4_formula (a : ℤ) (p m : ℕ) : a ^ m ≡ 1 [ZMOD p] ↔ red a p ∣ m := red_deli_eksponent a p m

/-- Ostanki 2^n po modulu 7 so odvisni le od n mod 3.
pomozno -/
theorem dva_po_sedem (n : ℕ) : (2 : ℤ) ^ n % 7 = [1, 2, 4].getD (n % 3) 0 := by
  have h : (2 : ℤ) ^ n % 7 = 2 ^ (n % 3) % 7 := zmanjsaj (a := 2) (n := 7) (k := 3) (by decide) n
  rw [h]
  have : n % 3 < 3 := Nat.mod_lt _ (by norm_num)
  interval_cases n % 3 <;> rfl

/-- Primer 4, 1. korak: ostanki 2^n po modulu 7 so 2, 4, 1, 2, 4, 1, … (perioda 3), ord₇(2) = 3.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-4-red
besedilo: »Ostanki potenc števila $2$ pri deljenju s $7$ so $2, 4, 1, 2, 4, 1, \ldots$, zato je $\mathrm{ord}_7(2) = 3$.« -/
theorem primer4_red :
    (∀ t : ℕ, (2 : ℤ) ^ (3 * t + 1) % 7 = 2 ∧ (2 : ℤ) ^ (3 * t + 2) % 7 = 4 ∧ (2 : ℤ) ^ (3 * t + 3) % 7 = 1) ∧
      red 2 7 = 3 := by
  refine ⟨fun t => ?_, redi.1⟩
  rw [dva_po_sedem, dva_po_sedem, dva_po_sedem, show (3 * t + 1) % 3 = 1 by omega,
    show (3 * t + 2) % 3 = 2 by omega, show (3 * t + 3) % 3 = 0 by omega]
  decide

/-- Primer 4, 2. korak: 7 ∣ 2^n − 1 je isto kot 2^n ≡ 1 (mod 7).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-4-prevod
besedilo: »$7 \mid 2^n - 1$ pomeni $2^n \equiv 1 \pmod 7$.« -/
theorem primer4_prevod (n : ℕ) : (7 : ℤ) ∣ 2 ^ n - 1 ↔ 2 ^ n ≡ 1 [ZMOD 7] := by
  rw [Int.modEq_comm, Int.modEq_iff_dvd]

/-- Primer 4: 7 ∣ 2^n − 1 natanko tedaj, ko 3 ∣ n; ostanki 2^n so le 1, 2, 4, zato 7 nikoli ne deli 2^n + 1.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#primer-4
besedilo: »Prvi pogoj velja natanko takrat, ko $3 \mid n$. Za $7 \mid 2^n + 1$ bi potrebovali $2^n \equiv 6 \pmod 7$, a ostanki so le $1$, $2$ in $4$. Zato $2^n + 1$ nikoli ni deljivo s $7$.« -/
theorem primer4 (n : ℕ) :
    ((7 : ℤ) ∣ 2 ^ n - 1 ↔ 3 ∣ n) ∧ ((7 : ℤ) ∣ 2 ^ n + 1 ↔ 2 ^ n ≡ 6 [ZMOD 7]) ∧
      ((2 : ℤ) ^ n % 7 = 1 ∨ (2 : ℤ) ^ n % 7 = 2 ∨ (2 : ℤ) ^ n % 7 = 4) ∧ ¬ (7 : ℤ) ∣ 2 ^ n + 1 := by
  have h : (2 : ℤ) ^ n % 7 = 1 ∨ (2 : ℤ) ^ n % 7 = 2 ∨ (2 : ℤ) ^ n % 7 = 4 := by
    rw [dva_po_sedem]
    have : n % 3 < 3 := Nat.mod_lt _ (by norm_num)
    interval_cases n % 3 <;> decide
  refine ⟨?_, ?_, h, by omega⟩
  · rw [primer4_prevod]
    have := red_deli_eksponent 2 7 n
    rwa [redi.1] at this
  · simp only [Int.ModEq]
    omega

/-! ## Pogoste napake -/

/-- a^(n−1) ≡ 1 (mod n) za vse a, ki jih n ne deli, velja (pri n ≥ 2) natanko za praštevila n.
pomozno -/
theorem fermat_samo_za_prastevila {n : ℕ} (hn : 2 ≤ n) :
    (∀ a : ℤ, ¬ (n : ℤ) ∣ a → a ^ (n - 1) ≡ 1 [ZMOD n]) ↔ n.Prime := by
  refine ⟨fun h => ?_, fun hp a ha => mali_fermatov_izrek hp ha⟩
  by_contra hc
  have hd := Nat.minFac_dvd n
  have hlt : n.minFac < n := (Nat.not_prime_iff_minFac_lt hn).1 hc
  have hpr : n.minFac.Prime := Nat.minFac_prime (by omega)
  have h1 := h n.minFac (fun hx => by
    have := Nat.le_of_dvd hpr.pos (Int.natCast_dvd_natCast.1 hx)
    omega)
  have h2 : (n.minFac : ℤ) ∣ 1 - (n.minFac : ℤ) ^ (n - 1) :=
    (Int.natCast_dvd_natCast.2 hd).trans (Int.modEq_iff_dvd.1 h1)
  have h3 : (n.minFac : ℤ) ∣ 1 := by
    have := dvd_add h2 (dvd_pow_self (n.minFac : ℤ) (show n - 1 ≠ 0 by omega))
    simpa using this
  have h4 := Int.le_of_dvd one_pos h3
  have := hpr.two_le
  omega

/-- 2^8 = 256 ≡ 4 (mod 9), ne 1; eksponent n − 1 je za vse a, ki jih n ne deli,
zagotovljen natanko pri praštevilu n; φ(9) = 6 in
2^6 = 64 ≡ 1 (mod 9).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#napaka-sestavljen-modul
besedilo: »V resnici je $2^8 = 256 \equiv 4 \pmod 9$. Izrek zagotavlja eksponent $p - 1$ samo pri praštevilu $p$. Pri modulu $9$ uporabi $\varphi(9) = 6$: $2^6 = 64 \equiv 1 \pmod 9$.« -/
theorem napaka_sestavljen_modul (n : ℕ) (hn : 2 ≤ n) :
    (2 : ℤ) ^ 8 = 256 ∧ 256 ≡ 4 [ZMOD 9] ∧ ¬ 2 ^ 8 ≡ 1 [ZMOD 9] ∧
      ((∀ a : ℤ, ¬ (n : ℤ) ∣ a → a ^ (n - 1) ≡ 1 [ZMOD n]) ↔ n.Prime) ∧ Nat.totient 9 = 6 ∧
      (2 : ℤ) ^ 6 = 64 ∧ 64 ≡ 1 [ZMOD 9] :=
  ⟨by norm_num, by decide, by decide, fermat_samo_za_prastevila hn, by decide, by norm_num, by decide⟩

example := napaka_sestavljen_modul 9 (by norm_num)

/-- 3^100 mod 7: 100 mod 7 = 2 bi dalo 3² ≡ 2; pravilno je 100 mod 6 = 4, ostanek 4. Perioda je 6 (red je 6), 7 ni
perioda.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#napaka-napacen-modul
besedilo: »Pri $3^{100} \bmod 7$ nekdo vzame $100 \bmod 7 = 2$ in dobi $3^2 \equiv 2$. Eksponent se ponavlja s periodo $p - 1 = 6$ (oziroma redom), ne s periodo $7$. Pravilno: $100 \bmod 6 = 4$, rezultat $4$.« -/
theorem napaka_napacen_modul :
    100 % 7 = 2 ∧ 3 ^ 2 ≡ 2 [ZMOD 7] ∧ 7 - 1 = 6 ∧ (∀ j : ℕ, 3 ^ (6 + j) ≡ 3 ^ j [ZMOD 7]) ∧ red 3 7 = 6 ∧
      (¬ ∀ j : ℕ, 3 ^ (7 + j) ≡ 3 ^ j [ZMOD 7]) ∧ 100 % 6 = 4 ∧ (3 : ℤ) ^ 100 % 7 = 4 ∧
      (3 : ℤ) ^ 100 % 7 ≠ 2 := by
  refine ⟨by norm_num, by decide, by norm_num, sobota.2.1, redi.2.1, fun h => absurd (h 0) (by decide),
    by norm_num, by norm_num, by norm_num⟩

/-- Pogoj o tujosti: vsaka potenca 14^(k+1) da pri deljenju s 7 ostanek 0, nikoli 1; splošno a^k ≡ 1 za kakšen k > 0
velja natanko tedaj, ko je D(a, n) = 1 (n > 0).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#napaka-tujost
besedilo: »Za $a = 14$ in $p = 7$ je vsaka potenca $14$ deljiva s $7$, ostanek je $0$, nikoli $1$. Izrek zahteva $p \nmid a$ oziroma $D(a, n) = 1$.« -/
theorem napaka_tujost (a : ℤ) (n : ℕ) (hn : 0 < n) :
    (∀ k : ℕ, (7 : ℤ) ∣ 14 ^ (k + 1) ∧ (14 : ℤ) ^ (k + 1) % 7 = 0 ∧ (14 : ℤ) ^ (k + 1) % 7 ≠ 1) ∧
      ((∃ k : ℕ, 0 < k ∧ a ^ k ≡ 1 [ZMOD n]) ↔ Int.gcd a n = 1) := by
  refine ⟨fun k => ?_, ?_, fun h => ⟨_, Nat.totient_pos.2 hn, eulerjev_izrek h⟩⟩
  · have h : (7 : ℤ) ∣ 14 ^ (k + 1) := dvd_pow (by norm_num) (by omega)
    omega
  · rintro ⟨k, hk, h⟩
    rw [← obrnljiv]
    exact IsUnit.of_pow_eq_one ((potenca_ena a n k).1 h) hk.ne'

example := napaka_tujost 14 7 (by norm_num)

/-- Red le deli p − 1: po modulu 7 ima 2 red 3, 6 pa red 2 (oba različna od 6).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#napaka-red
besedilo: »Red le deli $p - 1$. Po modulu $7$ ima $2$ red $3$, število $6$ pa red $2$.« -/
theorem napaka_red {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) :
    red a p ∣ p - 1 ∧ red 2 7 = 3 ∧ red 6 7 = 2 ∧ 3 ≠ 7 - 1 ∧ 2 ≠ 7 - 1 :=
  ⟨red_deli_p_minus_1 hp ha, redi.1, redi.2.2.1, by norm_num, by norm_num⟩

example := napaka_red (p := 7) (by norm_num) (a := 2) (by norm_num)

/-- φ(n) = n − 1 velja (za n > 0) natanko za praštevila; φ(4) = 2 ≠ φ(2)·φ(2), ker 2 in 2 nista tuji.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#napaka-phi
besedilo: »$\varphi(n) = n - 1$ velja samo za praštevila. Tudi $\varphi(4) \neq \varphi(2) \cdot \varphi(2)$, ker $2$ in $2$ nista tuji: pravilno je $\varphi(4) = 2$.« -/
theorem napaka_phi (n : ℕ) (hn : 0 < n) :
    (n.totient = n - 1 ↔ n.Prime) ∧ Nat.totient 4 ≠ Nat.totient 2 * Nat.totient 2 ∧ ¬ Nat.Coprime 2 2 ∧
      Nat.totient 4 = 2 :=
  ⟨Nat.totient_eq_iff_prime hn, by decide, by decide, by decide⟩

example := napaka_phi 4 (by norm_num)

/-! ## Povzetek -/

/-- Mali Fermatov izrek v obeh oblikah.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#povzetek-fermat
besedilo: »Mali Fermatov izrek: če je $p$ praštevilo in $p \nmid a$, je $a^{p-1} \equiv 1 \pmod p$; za vsak $a$ velja $a^p \equiv a \pmod p$.« -/
theorem povzetek_fermat {p : ℕ} (hp : p.Prime) {a : ℤ} (ha : ¬ (p : ℤ) ∣ a) (b : ℤ) :
    a ^ (p - 1) ≡ 1 [ZMOD p] ∧ b ^ p ≡ b [ZMOD p] :=
  ⟨mali_fermatov_izrek hp ha, mali_fermatov_za_vsak_a hp b⟩

example := povzetek_fermat (p := 7) (by norm_num) (a := 3) (by norm_num) 14

/-- φ(n) šteje števila od 1 do n, tuja z n, in je n·∏(1 − 1/q).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#povzetek-phi
besedilo: »Eulerjeva funkcija $\varphi(n)$ šteje števila od $1$ do $n$, tuja z $n$; $\varphi(n) = n \prod (1 - 1/q)$ po praštevilih $q \mid n$.« -/
theorem povzetek_phi (n : ℕ) :
    Nat.totient n = ((Icc 1 n).filter fun x => Nat.Coprime n x).card ∧
      (Nat.totient n : ℚ) = n * ∏ q ∈ n.primeFactors, (1 - 1 / (q : ℚ)) :=
  ⟨(eulerjeva_funkcija (p := 2) (k := 1) (by norm_num) (by norm_num)).1 n,
    phi_produkt n⟩

/-- Eulerjev izrek.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#povzetek-euler
besedilo: »Eulerjev izrek: pri $D(a, n) = 1$ je $a^{\varphi(n)} \equiv 1 \pmod n$.« -/
theorem povzetek_euler {a : ℤ} {n : ℕ} (h : Int.gcd a n = 1) : a ^ n.totient ≡ 1 [ZMOD n] := eulerjev_izrek h

example := povzetek_euler (a := 7) (n := 12) (by decide)

/-- Red je najmanjši k > 0 z a^k ≡ 1; a^m ≡ 1 natanko tedaj, ko red deli m; red deli φ(n) (a tuj z n > 0).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#povzetek-red
besedilo: »Pri $D(a, n) = 1$ je red $\mathrm{ord}_n(a)$ najmanjši $k > 0$ z $a^k \equiv 1$. Velja $a^m \equiv 1$ natanko tedaj, ko red deli $m$; red deli $\varphi(n)$.« -/
theorem povzetek_red {a : ℤ} {n : ℕ} (hn : 0 < n) (h : Int.gcd a n = 1) :
    IsLeast {k : ℕ | 0 < k ∧ a ^ k ≡ 1 [ZMOD n]} (red a n) ∧
      (∀ m : ℕ, a ^ m ≡ 1 [ZMOD n] ↔ red a n ∣ m) ∧ red a n ∣ n.totient :=
  ⟨(red_je_najmanjsi hn h).1, red_deli_eksponent a n, (red_deli_eksponent a n _).1 (eulerjev_izrek h)⟩

example := povzetek_red (a := 3) (n := 100) (by norm_num) (by decide)

/-- Povzetek: pri D(a, n) = 1 smemo eksponent zamenjati z ostankom pri deljenju z redom ali s φ(n); z modulom ne: po modulu 7
je 100 mod 7 = 2, a 3^100 ≢ 3² (mod 7).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#povzetek-eksponent
besedilo: »Pri $D(a, n) = 1$ velik eksponent zamenjaj z njegovim ostankom pri deljenju z redom ali s $\varphi(n)$, nikoli z modulom.« -/
theorem povzetek_eksponent {a : ℤ} {n : ℕ} (h : Int.gcd a n = 1) (m : ℕ) :
    a ^ m ≡ a ^ (m % red a n) [ZMOD n] ∧ a ^ m ≡ a ^ (m % n.totient) [ZMOD n] ∧
      Int.gcd 3 7 = 1 ∧ ¬ 3 ^ 100 ≡ 3 ^ (100 % 7) [ZMOD 7] :=
  ⟨(uporaba h m 0).2.2.2, (uporaba h m 0).2.2.1, by decide, by decide⟩

example := povzetek_eksponent (a := 3) (n := 100) (by decide) 2026

/-! ## Korak za korakom: 7^2026 po modulu 12 -/

/-- 1. korak: D(7, 12) = 1, zato Eulerjev izrek velja.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#recept-tujost
besedilo: »Preveri tujost: $D(7, 12) = 1$, izrek smemo uporabiti.« -/
theorem recept_tujost : Int.gcd 7 12 = 1 ∧ 7 ^ Nat.totient 12 ≡ 1 [ZMOD 12] :=
  ⟨by decide, eulerjev_izrek (a := 7) (n := 12) (by decide)⟩

/-- 2. korak: φ(12) = 12·(1/2)·(2/3) = 4, tuji ostanki so 1, 5, 7, 11.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#recept-phi
besedilo: »Izračunaj $\varphi(12) = 12 \cdot \frac{1}{2} \cdot \frac{2}{3} = 4$. Tuji ostanki so $1, 5, 7, 11$.« -/
theorem recept_phi :
    (Nat.totient 12 : ℚ) = 12 * (1 / 2) * (2 / 3) ∧ (12 : ℚ) * (1 / 2) * (2 / 3) = 4 ∧
      ((range 12).filter fun r => Nat.Coprime 12 r) = {1, 5, 7, 11} := by
  refine ⟨?_, by norm_num, by decide⟩
  rw [show Nat.totient 12 = 4 by decide]
  norm_num

/-- 3. korak: 7² = 49 = 4·12 + 1, ord₁₂(7) = 2.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#recept-red
besedilo: »Poišči red, ker je lahko manjši: $7^2 = 49 = 4 \cdot 12 + 1$, torej $\mathrm{ord}_{12}(7) = 2$.« -/
theorem recept_red : (7 : ℤ) ^ 2 = 49 ∧ (49 : ℤ) = 4 * 12 + 1 ∧ red 7 12 = 2 ∧ 2 < Nat.totient 12 :=
  ⟨by norm_num, by norm_num, redi.2.2.2.1, by decide⟩

/-- 4. korak: 2026 je sod, 7^2026 = (7²)^1013 ≡ 1.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#recept-eksponent
besedilo: »Zmanjšaj eksponent: $2026$ je sod, zato $7^{2026} = (7^2)^{1013} \equiv 1$.« -/
theorem recept_eksponent :
    Even 2026 ∧ (7 : ℤ) ^ 2026 = (7 ^ 2) ^ 1013 ∧ (7 ^ 2) ^ 1013 ≡ 1 [ZMOD 12] := by
  refine ⟨by decide, by rw [← pow_mul], ?_⟩
  have h : 7 ^ 2 ≡ 1 [ZMOD 12] := by decide
  have := h.pow 1013
  rwa [one_pow] at this

/-- 5. korak: ostanek je 1; preizkus 7⁴ = 2401 = 200·12 + 1.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#recept
besedilo: »Ostanek je $1$. Preizkus z manjšim sodim eksponentom: $7^4 = 2401 = 200 \cdot 12 + 1$.« -/
theorem recept : (7 : ℤ) ^ 2026 % 12 = 1 ∧ (7 : ℤ) ^ 4 = 2401 ∧ (2401 : ℤ) = 200 * 12 + 1 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [recept_eksponent.2.1]
  exact recept_eksponent.2.2

/-! ## Kot zgodba -/

/-- Žaba, ki začne na s in množi z a, je po n skokih na a^n·s mod 7.
pomozno -/
theorem zaba_potenca (a s : ℤ) (hs : s ∈ Finset.Icc (1 : ℤ) 6) (n : ℕ) :
    (fun r => a * r % 7)^[n] s = a ^ n * s % 7 := by
  induction n with
  | zero =>
    rw [Finset.mem_Icc] at hs
    simp only [Function.iterate_zero, id, pow_zero, one_mul]
    omega
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    rw [pow_succ', mul_assoc]
    exact (Int.mod_modEq (a ^ n * s) 7).mul_left a

/-- Žabi: r ↦ 3r mod 7 da 1 → 3 → 2 → 6 → 4 → 5 → 1 (vsi lokvanji), r ↦ 2r mod 7 da 1 → 2 → 4 → 1;
druga žaba po nobenem številu skokov ni na 3, 5 ali 6.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#zabi
besedilo: »Začne na $1$ in skače: $1 \to 3 \to 2 \to 6 \to 4 \to 5 \to 1$. Po šestih skokih je doma in je obiskala vse lokvanje. Druga žaba množi z $2$: $1 \to 2 \to 4 \to 1$. Domov pride že po treh skokih, lokvanjev $3$, $5$ in $6$ pa ne obišče nikoli.« -/
theorem zabi :
    List.iterate (fun r : ℤ => 3 * r % 7) 1 7 = [1, 3, 2, 6, 4, 5, 1] ∧
      [1, 3, 2, 6, 4, 5].Perm [1, 2, 3, 4, 5, 6] ∧
      List.iterate (fun r : ℤ => 2 * r % 7) 1 4 = [1, 2, 4, 1] ∧
      ∀ n : ℕ, (fun r : ℤ => 2 * r % 7)^[n] 1 ∉ ({3, 5, 6} : Finset ℤ) := by
  refine ⟨by decide, by decide, by decide, fun n => ?_⟩
  rw [zaba_potenca 2 1 (by decide) n, mul_one]
  have := (primer4 n).2.2.1
  simp only [Finset.mem_insert, Finset.mem_singleton]
  omega

/-- Vsaka žaba (skok r ↦ a·r mod 7, 7 ∤ a) z začetnega lokvanja s ∈ {1, …, 6} pride prvič domov po ord₇(a) skokih; to število
deli 6, zato je po šestih skokih spet na s (a^6 ≡ 1).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#zabe-doma
besedilo: »pride vsaka žaba domov po številu skokov, ki deli $6$. Po šestih skokih so zato vse doma: to je mali Fermatov izrek.« -/
theorem zabe_doma {a : ℤ} (ha : ¬ (7 : ℤ) ∣ a) :
    (∀ s ∈ Finset.Icc (1 : ℤ) 6,
      IsLeast {n : ℕ | 0 < n ∧ (fun r => a * r % 7)^[n] s = s} (red a 7) ∧ (fun r => a * r % 7)^[6] s = s) ∧
      red a 7 ∣ 6 ∧ a ^ 6 ≡ 1 [ZMOD 7] := by
  have h6 : a ^ 6 ≡ 1 [ZMOD 7] := mali_fermatov_izrek (p := 7) (by norm_num) ha
  have hg : Int.gcd a (7 : ℕ) = 1 := (tuj_prastevilu (p := 7) (by norm_num) a).1 ha
  have key : ∀ s ∈ Finset.Icc (1 : ℤ) 6, ∀ n : ℕ,
      (fun r => a * r % 7)^[n] s = s ↔ a ^ n ≡ 1 [ZMOD 7] := by
    intro s hs n
    rw [zaba_potenca a s hs n]
    rw [Finset.mem_Icc] at hs
    have h7 : (a ^ n * s) % 7 = (a ^ n % 7) * s % 7 :=
      ((Int.mod_modEq (a ^ n) 7).mul_right s).symm
    have h0 := Int.emod_nonneg (a ^ n) (show (7 : ℤ) ≠ 0 by norm_num)
    have h1 := Int.emod_lt_of_pos (a ^ n) (show (0 : ℤ) < 7 by norm_num)
    rw [h7]
    simp only [Int.ModEq]
    generalize a ^ n % 7 = t at *
    obtain ⟨hs1, hs2⟩ := hs
    interval_cases s <;> omega
  refine ⟨fun s hs => ⟨?_, (key s hs 6).2 h6⟩, red_deli_p_minus_1 (p := 7) (by norm_num) ha, h6⟩
  have hr := (red_je_najmanjsi (a := a) (n := 7) (by norm_num) hg).1
  refine ⟨⟨hr.1.1, (key s hs _).2 hr.1.2⟩, fun n hn => hr.2 ⟨hn.1, (key s hs n).1 hn.2⟩⟩

example := zabe_doma (a := 3) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: 15 ≡ 1 in 15^6 ≡ 1 (mod 7), čeprav je 15 > 7.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-1-velikost
besedilo: »Velikost osnove ne igra vloge: $15^6 \equiv 1 \pmod 7$, ker je $15 \equiv 1$.« -/
theorem kviz1_velikost : 15 ^ 6 ≡ 1 [ZMOD 7] ∧ 15 ≡ 1 [ZMOD 7] ∧ (7 : ℤ) < 15 := ⟨by decide, by decide, by norm_num⟩

/-- Kviz 1, razlaga: za praštevilo p je a^(p−1) ≡ 1 natanko tedaj, ko p ∤ a; 14 ≡ 0, 14^6 ≡ 0 (mod 7).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-1
besedilo: »Izrek zahteva $p \nmid a$. Pri $14 \equiv 0 \pmod 7$ je $14^6 \equiv 0$.« -/
theorem kviz1 {p : ℕ} (hp : p.Prime) (a : ℤ) :
    (a ^ (p - 1) ≡ 1 [ZMOD p] ↔ ¬ (p : ℤ) ∣ a) ∧ 14 ≡ 0 [ZMOD 7] ∧ 14 ^ 6 ≡ 0 [ZMOD 7] := by
  refine ⟨⟨fun h => ?_, mali_fermatov_izrek hp⟩, by decide, by decide⟩
  rw [tuj_prastevilu hp, ← (napaka_tujost a p hp.pos).2]
  exact ⟨p - 1, by have := hp.two_le; omega, h⟩

example := kviz1 (p := 7) (by norm_num) 14

/-- Kviz 2: 2027 ≡ 12 (mod 13) bi dalo 5^12 ≡ 1; cikel ima dolžino 4, 2027 mod 4 = 3.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-2-ena
besedilo: »Eksponent si zmanjšal po modulu $13$ ($2027 \equiv 12$). Cikel ima dolžino $4$, zato vzemi $2027 \bmod 4$.« -/
theorem kviz2_ena : 2027 ≡ 12 [ZMOD 13] ∧ 5 ^ 12 ≡ 1 [ZMOD 13] ∧ red 5 13 = 4 ∧ 2027 % 4 = 3 :=
  ⟨by decide, by decide, redi.2.2.2.2.1, by norm_num⟩

/-- Kviz 2: 5¹ = 5 je prvi ostanek, 5³ ≡ 8 tretji.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-2-dvanajst
besedilo: »Zamaknil si štetje: $5^1 = 5$ je prvi korak, $5^3$ je tretji ostanek v ciklu.« -/
theorem kviz2_dvanajst :
    (5 : ℤ) ^ 1 = 5 ∧ [1, 2, 3, 4].map (fun k => (5 : ℤ) ^ k % 13) = [5, 12, 8, 1] ∧ (5 : ℤ) ^ 3 % 13 = 8 :=
  ⟨by norm_num, by decide, by decide⟩

/-- Kviz 2, razlaga: cikel 5 → 12 → 8 → 1 dolžine 4, ord₁₃(5) = 4, 2027 = 506·4 + 3, 5^2027 ≡ 5³ ≡ 8.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-2
besedilo: »Cikel $5 \to 12 \to 8 \to 1$ ima dolžino $4$, torej $\mathrm{ord}_{13}(5) = 4$. Ker je $2027 = 506 \cdot 4 + 3$, je $5^{2027} \equiv 5^3 \equiv 8 \pmod{13}$.« -/
theorem kviz2 :
    List.iterate (fun r => 5 * r % 13) 5 5 = [5, 12, 8, 1, 5] ∧ red 5 13 = 4 ∧ 2027 = 506 * 4 + 3 ∧
      5 ^ 2027 ≡ 5 ^ 3 [ZMOD 13] ∧ 5 ^ 3 ≡ 8 [ZMOD 13] :=
  ⟨by decide, redi.2.2.2.2.1, by norm_num, zmanjsaj (a := 5) (n := 13) (k := 4) (by decide) 2027, by decide⟩

/-- Kviz 3: 3 ∣ 12, 3³ = 27 ≡ 1 (mod 13), red števila 3 je 3.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-3-tri
besedilo: »$3$ deli $12$; tak red ima na primer število $3$, saj je $3^3 = 27 \equiv 1 \pmod{13}$.« -/
theorem kviz3_tri : 3 ∣ 12 ∧ red 3 13 = 3 ∧ (3 : ℤ) ^ 3 = 27 ∧ 27 ≡ 1 [ZMOD 13] :=
  ⟨by norm_num, redi.2.2.2.2.2.1, by norm_num, by decide⟩

/-- Kviz 3: noben red po modulu 13 ni večji od 12, 2 ima red 12.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-3-dvanajst
besedilo: »$12 = p - 1$ je največji možni red; ima ga na primer število $2$.« -/
theorem kviz3_dvanajst : 12 = 13 - 1 ∧ (∀ a : ℤ, red a 13 ≤ 12) ∧ red 2 13 = 12 := by
  refine ⟨by norm_num, fun a => ?_, redi.2.2.2.2.2.2.1⟩
  rcases Nat.eq_zero_or_pos (red a 13) with h | h
  · omega
  · exact Nat.le_of_dvd (by norm_num) (mozni_red (p := 13) (by norm_num) h rfl)

/-- Kviz 3: 6 ∣ 12, red števila 4 po modulu 13 je 6.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-3-sest
besedilo: »$6$ deli $12$; tak red ima na primer število $4$.« -/
theorem kviz3_sest : 6 ∣ 12 ∧ red 4 13 = 6 := ⟨by norm_num, redi.2.2.2.2.2.2.2.1⟩

/-- Kviz 3, razlaga: red deli φ(13) = 12, delitelji 12 so 1, 2, 3, 4, 6, 12; reda 5 ni.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-3
besedilo: »Red deli $\varphi(13) = 12$. Delitelji števila $12$ so $1, 2, 3, 4, 6, 12$; števila $5$ ni med njimi.« -/
theorem kviz3 {a : ℤ} (ha : ¬ (13 : ℤ) ∣ a) :
    red a 13 ∣ Nat.totient 13 ∧ Nat.totient 13 = 12 ∧ Nat.divisors 12 = {1, 2, 3, 4, 6, 12} ∧
      5 ∉ Nat.divisors 12 ∧ ¬ ∃ b : ℤ, red b 13 = 5 := by
  have hf : Nat.totient 13 = 12 := by decide
  refine ⟨?_, hf, by decide, by decide, ?_⟩
  · rw [hf]
    exact red_deli_p_minus_1 (p := 13) (by norm_num) ha
  · rintro ⟨b, h⟩
    have := mozni_red (by norm_num) (by norm_num) h
    norm_num at this

example := kviz3 (a := 5) (by norm_num)

/-- Kviz 4: φ(n) = n − 1 velja (za n > 0) natanko za praštevila; 30 ni praštevilo in φ(30) ≠ 29; 29/30 ≈ 96,7 %.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-4-napaka
besedilo: »Uporabil si $\varphi(30) = 29$, kot da bi bilo $30$ praštevilo.« -/
theorem kviz4_napaka :
    ¬ Nat.Prime 30 ∧ Nat.totient 30 ≠ 29 ∧ (∀ n : ℕ, 0 < n → (n.totient = n - 1 ↔ n.Prime)) ∧
      |(29 : ℚ) / 30 * 100 - 967 / 10| < 5 / 100 :=
  ⟨by norm_num, by decide, fun _ hn => Nat.totient_eq_iff_prime hn, by norm_num [abs_lt]⟩

example := kviz4_napaka.2.2.1 7 (by norm_num)

/-- Kviz 4, razlaga: φ(30) = 30·(1/2)·(2/3)·(4/5) = 8; v vsakem bloku 30 zaporednih števil je 8 tujih s 30.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-4
besedilo: »$\varphi(30) = 30 \cdot \frac{1}{2} \cdot \frac{2}{3} \cdot \frac{4}{5} = 8$. V vsakem bloku $30$ zaporednih števil je $8$ tujih s $30$« -/
theorem kviz4 :
    (Nat.totient 30 : ℚ) = 30 * (1 / 2) * (2 / 3) * (4 / 5) ∧ (30 : ℚ) * (1 / 2) * (2 / 3) * (4 / 5) = 8 ∧
      ∀ n : ℕ, ((Ico n (n + 30)).filter fun x => Nat.Coprime 30 x).card = 8 := by
  have hf : Nat.totient 30 = 8 := by decide
  refine ⟨by rw [hf]; norm_num, by norm_num, fun n => ?_⟩
  rw [Nat.filter_coprime_Ico_eq_totient, hf]

/-- V prvih k blokih po 30 števil je 8k števil, tujih s 30.
pomozno -/
theorem tuja_v_blokih (k : ℕ) : ((Ico 1 (1 + 30 * k)).filter fun x => Nat.Coprime 30 x).card = 8 * k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 : Ico 1 (1 + 30 * (k + 1)) = Ico 1 (1 + 30 * k) ∪ Ico (1 + 30 * k) (1 + 30 * k + 30) := by
      rw [Finset.Ico_union_Ico_eq_Ico (by omega) (by omega)]
      rfl
    rw [h1, Finset.filter_union, Finset.card_union_of_disjoint, ih, kviz4.2.2]
    · ring
    · exact Finset.disjoint_filter_filter (Finset.Ico_disjoint_Ico_consecutive _ _ _)

/-- V prvih k blokih po 30 števil je 22k števil, ki s 30 niso tuja.
pomozno -/
theorem netuja_v_blokih (k : ℕ) : ((Ico 1 (1 + 30 * k)).filter fun x => ¬ Nat.Coprime 30 x).card = 22 * k := by
  have h := Finset.card_filter_add_card_filter_not (s := Ico 1 (1 + 30 * k)) (fun x => Nat.Coprime 30 x)
  rw [tuja_v_blokih, Nat.card_Ico] at h
  omega

/-- Kviz 4: med 1 in 3 000 000 (100 000 blokov po 30) je 800 000 števil, tujih s 30, delež je 8/30, na eno decimalko
26,7 %.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-4-delez
besedilo: »delež je $\frac{8}{30} \approx 26{,}7\,\%$.« -/
theorem kviz4_delez :
    ((Ico 1 (1 + 30 * 100000)).filter fun x => Nat.Coprime 30 x).card = 800000 ∧
      (800000 : ℚ) / 3000000 = 8 / 30 ∧ |(8 : ℚ) / 30 * 100 - 267 / 10| < 5 / 100 :=
  ⟨tuja_v_blokih 100000, by norm_num, by norm_num [abs_lt]⟩

/-- Kviz 4: med 1 in 3 000 000 je 2 200 000 števil, ki s 30 niso tuja; delež je 22/30, na eno decimalko 73,3 %.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-4-niso-tuja
besedilo: »To je delež števil, ki s $30$ niso tuja.« -/
theorem kviz4_niso_tuja :
    ((Ico 1 (1 + 30 * 100000)).filter fun x => ¬ Nat.Coprime 30 x).card = 2200000 ∧
      (2200000 : ℚ) / 3000000 = 22 / 30 ∧ |(22 : ℚ) / 30 * 100 - 733 / 10| < 5 / 100 :=
  ⟨netuja_v_blokih 100000, by norm_num, by norm_num [abs_lt]⟩

/-- Kviz 5: 2^100 ≡ 4 in ne 1 (mod 6); 2 in 6 nista tuji.
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-5-tri
besedilo: »Uporabil si $2^{100} \equiv 1 \pmod 6$, kot da bi veljal Eulerjev izrek, a $2$ in $6$ nista tuji.« -/
theorem kviz5_tri : Int.gcd 2 6 = 2 ∧ (2 : ℤ) ^ 100 % 6 = 4 ∧ (2 : ℤ) ^ 100 % 6 ≠ 1 :=
  ⟨by decide, by norm_num, by norm_num⟩

/-- Kviz 5, razlaga: ord₇(3) = 6; 2^100 je sodo in ≡ 1 (mod 3), zato ≡ 4 (mod 6); 3^(2^100) ≡ 3⁴ = 81 ≡ 4 (mod 7).
trditev: MAT-TEK-SS/mali-fermatov-in-eulerjev-izrek#kviz-5
besedilo: »$\mathrm{ord}_7(3) = 6$, zato potrebujemo $2^{100} \bmod 6$. Število $2^{100}$ je sodo in da pri deljenju s $3$ ostanek $1$ (sodi eksponent), zato je $2^{100} \equiv 4 \pmod 6$. Sledi $3^{2^{100}} \equiv 3^4 = 81 \equiv 4 \pmod 7$.« -/
theorem kviz5 :
    red 3 7 = 6 ∧ 2 ^ 100 % 2 = 0 ∧ 2 ^ 100 % 3 = 1 ∧ 2 ^ 100 % 6 = 4 ∧
      (3 : ℤ) ^ (2 ^ 100) ≡ 3 ^ 4 [ZMOD 7] ∧ (3 : ℤ) ^ 4 = 81 ∧ 81 ≡ 4 [ZMOD 7] := by
  have h6 : 2 ^ 100 % 6 = 4 := by norm_num
  refine ⟨redi.2.1, by norm_num, by norm_num, h6, ?_, by norm_num, by decide⟩
  have := zmanjsaj (a := 3) (n := 7) (k := 6) (by decide) (2 ^ 100)
  rwa [h6] at this

end Evklid.Lekcije.MAT_TEK_SS.MaliFermatovInEulerjevIzrek
