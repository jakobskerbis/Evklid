/-
vir: content/lessons/MAT-TEK-OS/prastevila-in-delitelji-v-nalogah.md
sha256: ed693455437d3c647a0f3d805e57144602536f12bb3c51663854ebc30d688e0c
Model: števila so naravna (ℕ), D(a, b) = `Nat.gcd a b`, v(a, b) = `Nat.lcm a b`, število deliteljev je `st n` (moč množice
`Nat.divisors n`), praštevilo je `Nat.Prime`, potenca prafaktorja p v n je `n.factorization p`. Pravokotnik iz n
kvadratkov je par (x, y) z x ≤ y in x · y = n. Skupni dogodek (sateliti, planeta, avtobus in vlak, zobnika) je najmanjši
pozitiven skupni večkratnik; planeta krožita v isto smer, zato je poravnava čas, ko je razlika obhodov celo število
(dokazano tudi za realni čas). Enote (min, dan, cm, °) so izpuščene.
Ni v Leanu: zgodbe; simulaciji »Razcep na prafaktorje« in »Delitelji kot pravokotniki«; slika s krogi in kroglicami
(dokazana sta računa za presek in vse kroglice); opisi (»veliko različnih prafaktorjev prinese več deliteljev« je dokazano
na primeru); vprašanja in ponujeni odgovori kviza; tabela simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.PrastevilaInDeliteljiVNalogah

/-- Število deliteljev števila n. -/
def st (n : ℕ) : ℕ := n.divisors.card

/-- Najmanjši pozitiven skupni večkratnik je v(a, b).
pomozno -/
theorem najmanjsi {a b : ℕ} (ha : 0 < a) (hb : 0 < b) : IsLeast {t : ℕ | 0 < t ∧ a ∣ t ∧ b ∣ t} (Nat.lcm a b) :=
  ⟨⟨Nat.lcm_pos ha hb, Nat.dvd_lcm_left a b, Nat.dvd_lcm_right a b⟩,
    fun _ ht => Nat.le_of_dvd ht.1 (Nat.lcm_dvd ht.2.1 ht.2.2)⟩

/-! ## Naštevanje in razcep -/

/-- Satelita: prvi skupni večkratnik 90 in 120 je 360; 360 min = 6 h, od 20. ure do 2. ure.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#satelita
besedilo: »Prvi skupni je $360$. Satelita bosta spet zapiskala skupaj čez $360$ minut, to je čez $6$ ur, ob $2.00$ ponoči.« -/
theorem satelita : IsLeast {t : ℕ | 0 < t ∧ 90 ∣ t ∧ 120 ∣ t} 360 ∧ 360 = 6 * 60 ∧ (20 + 6) % 24 = 2 :=
  ⟨najmanjsi (a := 90) (b := 120) (by norm_num) (by norm_num), by norm_num, by norm_num⟩

/-- Planeta: prvi večkratnik števila 84, ki je deljiv z 90, je petnajsti.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#petnajst-veckratnikov
besedilo: »Pri planetih s $84$ in $90$ dnevi pa bi morali našteti $15$ večkratnikov števila $84$, preden bi prišli do skupnega.« -/
theorem petnajst_veckratnikov : IsLeast {k : ℕ | 0 < k ∧ 90 ∣ 84 * k} 15 :=
  ⟨by norm_num, fun k hk => by have h : 0 < k ∧ 90 ∣ 84 * k := hk; omega⟩

/-- Praštevilo ima natanko dva delitelja, 1 in samega sebe; 1 ima en delitelj in ni praštevilo.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#prastevilo
besedilo: »je naravno število z natanko dvema deliteljema, z $1$ in s samim seboj: $2, 3, 5, 7, 11, 13, \dots$ Število $1$ ima samo en delitelj, zato **ni** praštevilo.« -/
theorem prastevilo : (∀ n : ℕ, n.Prime ↔ n ≠ 1 ∧ n.divisors = {1, n}) ∧
    (Finset.range 14).filter Nat.Prime = {2, 3, 5, 7, 11, 13} ∧ st 1 = 1 ∧ ¬ Nat.Prime 1 := by
  refine ⟨fun n => ⟨fun h => ⟨h.one_lt.ne', h.divisors⟩, ?_⟩, by decide, by decide, Nat.not_prime_one⟩
  rintro ⟨h1, h⟩
  have h0 : n ≠ 0 := by
    rintro rfl
    have : (1 : ℕ) ∈ (∅ : Finset ℕ) := by rw [← Nat.divisors_zero, h]; simp
    simp at this
  refine Nat.prime_def.2 ⟨by omega, fun m hm => ?_⟩
  have : m ∈ n.divisors := Nat.mem_divisors.2 ⟨hm, h0⟩
  rw [h] at this
  simpa using this

/-- Osnovni izrek aritmetike: vsako število, večje od 1, ima razcep na praštevila, enoličen do vrstnega reda.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#enolicen-razcep
besedilo: »Vsako naravno število, večje od $1$, lahko zapišemo kot produkt praštevil na en sam način (vrstni red ne šteje).« -/
theorem enolicen_razcep (n : ℕ) (hn : 1 < n) : ∃ l : List ℕ, (∀ p ∈ l, p.Prime) ∧ l.prod = n ∧
    ∀ l' : List ℕ, ((∀ p ∈ l', p.Prime) ∧ l'.prod = n) → l'.Perm l :=
  ⟨n.primeFactorsList, fun _ hp => Nat.prime_of_mem_primeFactorsList hp, Nat.prod_primeFactorsList (by omega),
    fun _ h => Nat.primeFactorsList_unique h.2 h.1⟩

example := enolicen_razcep 90 (by norm_num)

/-- Razcep 90.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#razcep-90
besedilo: »$90 = 2 \cdot 45 = 2 \cdot 3 \cdot 15 = 2 \cdot 3^2 \cdot 5$« -/
theorem razcep_90 : 90 = 2 * 45 ∧ 2 * 45 = 2 * 3 * 15 ∧ 2 * 3 * 15 = 2 * 3 ^ 2 * 5 ∧
    Nat.Prime 2 ∧ Nat.Prime 3 ∧ Nat.Prime 5 := by norm_num

/-- Razcep 120.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#razcep-120
besedilo: »$120 = 2 \cdot 60 = 2^2 \cdot 30 = 2^3 \cdot 3 \cdot 5$« -/
theorem razcep_120 : 120 = 2 * 60 ∧ 2 * 60 = 2 ^ 2 * 30 ∧ 2 ^ 2 * 30 = 2 ^ 3 * 3 * 5 := by norm_num

/-- Prafaktorji števila 360 (razcep je vedno isti).
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#razcep-360-vedno
besedilo: »na koncu pa so vedno isti prafaktorji: $2^3 \cdot 3^2 \cdot 5$.« -/
theorem razcep_360_vedno : 2 ^ 3 * 3 ^ 2 * 5 = 360 ∧
    ∀ l : List ℕ, ((∀ p ∈ l, p.Prime) ∧ l.prod = 360) → l.Perm [2, 2, 2, 3, 3, 5] := by
  refine ⟨by norm_num, fun l h => ?_⟩
  have h2 := Nat.primeFactorsList_unique (n := 360) (l := [2, 2, 2, 3, 3, 5]) (by norm_num) (by norm_num)
  exact (Nat.primeFactorsList_unique h.2 h.1).trans h2.symm

example := razcep_360_vedno.2 [5, 2, 3, 2, 3, 2] (by norm_num)

/-! ## D in v iz razcepov -/

/-- Potenca prafaktorja p v D je manjša, v v pa večja od potenc v a in b.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#okvir-potence
besedilo: »$D$: vsak skupni prafaktor z manjšo potenco. $v$: vsak prafaktor z večjo potenco. Preizkus: $D \cdot v = a \cdot b$.« -/
theorem okvir_potence (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (∀ p, (Nat.gcd a b).factorization p = min (a.factorization p) (b.factorization p)) ∧
    (∀ p, (Nat.lcm a b).factorization p = max (a.factorization p) (b.factorization p)) ∧
    Nat.gcd a b * Nat.lcm a b = a * b :=
  ⟨fun p => by rw [Nat.factorization_gcd ha hb]; rfl, fun p => by rw [Nat.factorization_lcm ha hb]; rfl,
    Nat.gcd_mul_lcm a b⟩

example := okvir_potence 90 120 (by norm_num) (by norm_num)

/-- Tabela, vrstica D: manjše potence dajo 2 · 3 · 5.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#tabela-d
besedilo: »$D$: manjša potenca | $2^1$ | $3^1$ | $5^1$« -/
theorem tabela_d : min 1 3 = 1 ∧ min 2 1 = 1 ∧ min 1 1 = 1 ∧ 90 = 2 ^ 1 * 3 ^ 2 * 5 ^ 1 ∧ 120 = 2 ^ 3 * 3 ^ 1 * 5 ^ 1 ∧
    Nat.gcd 90 120 = 2 ^ 1 * 3 ^ 1 * 5 ^ 1 := by norm_num

/-- Tabela, vrstica v: večje potence dajo 2³ · 3² · 5.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#tabela-v
besedilo: »$v$: večja potenca | $2^3$ | $3^2$ | $5^1$« -/
theorem tabela_v : max 1 3 = 3 ∧ max 2 1 = 2 ∧ max 1 1 = 1 ∧ Nat.lcm 90 120 = 2 ^ 3 * 3 ^ 2 * 5 ^ 1 := by norm_num

/-- D(90, 120) = 30 in v(90, 120) = 360.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#d-in-v-90-120
besedilo: »zato vzamemo manjšo potenco: $D(90, 120) = 2 \cdot 3 \cdot 5 = 30$. Skupni večkratnik mora vsebovati dovolj dvojk za **vsako** od števil, zato vzamemo večjo: $v(90, 120) = 2^3 \cdot 3^2 \cdot 5 = 360$.« -/
theorem d_in_v_90_120 : Nat.gcd 90 120 = 2 * 3 * 5 ∧ 2 * 3 * 5 = 30 ∧ Nat.lcm 90 120 = 2 ^ 3 * 3 ^ 2 * 5 ∧
    2 ^ 3 * 3 ^ 2 * 5 = 360 ∧ (∀ d, (d ∣ 90 ∧ d ∣ 120) ↔ d ∣ 30) ∧ ∀ m, (90 ∣ m ∧ 120 ∣ m) ↔ 360 ∣ m :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun d => (Nat.dvd_gcd_iff (m := 90) (n := 120)).symm,
    fun m => by omega⟩

/-- D · v = a · b; za tuji števili je D = 1 in v = a · b.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#produkt-d-v
besedilo: »Zato velja $D \cdot v = a \cdot b$. Res: $30 \cdot 360 = 10800$ in $90 \cdot 120 = 10800$. Če števili nimata skupnih prafaktorjev, jima pravimo **tuji** števili. Takrat je $D = 1$ in $v = a \cdot b$.« -/
theorem produkt_d_v (a b : ℕ) (h : ∀ p : ℕ, p.Prime → ¬ (p ∣ a ∧ p ∣ b)) :
    (∀ m n : ℕ, Nat.gcd m n * Nat.lcm m n = m * n) ∧ 30 * 360 = 10800 ∧ 90 * 120 = 10800 ∧
    Nat.gcd a b = 1 ∧ Nat.lcm a b = a * b := by
  have hc : Nat.Coprime a b := Nat.coprime_of_dvd fun p hp h1 h2 => h p hp ⟨h1, h2⟩
  exact ⟨Nat.gcd_mul_lcm, by norm_num, by norm_num, hc, hc.lcm_eq_mul⟩

example := produkt_d_v 4 9 (fun _ hp h => hp.one_lt.ne' (Nat.dvd_one.1
  ((by norm_num : Nat.gcd 4 9 = 1) ▸ Nat.dvd_gcd h.1 h.2)))

/-! ## Število deliteljev -/

/-- Delitelji števila 36 v parih; teh je 9.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#delitelji-36
besedilo: »Delitelji števila $36$ so v parih, ki dajo zmnožek $36$: $1 \cdot 36$, $2 \cdot 18$, $3 \cdot 12$, $4 \cdot 9$ in $6 \cdot 6$. Vsak par je pravokotnik iz $36$ kvadratkov. Deliteljev je $9$.« -/
theorem delitelji_36 : (Nat.divisorsAntidiagonal 36).filter (fun p => p.1 ≤ p.2) =
    {(1, 36), (2, 18), (3, 12), (4, 9), (6, 6)} ∧ st 36 = 9 := by decide +kernel

/-- Splošno: za n > 0 je deliteljev liho mnogo natanko tedaj, ko je n popolni kvadrat.
pomozno -/
theorem liho_kvadrat (n : ℕ) (hn : n ≠ 0) : Odd (st n) ↔ IsSquare n := by
  have inv (s : Finset ℕ) (hs : ∀ d ∈ s, d ∣ n ∧ n / d ∈ s ∧ n / d ≠ d) : Even s.card := by
    have h : ∑ _d ∈ s, (1 : ZMod 2) = 0 := by
      refine Finset.sum_involution (fun d _ => n / d) (fun _ _ => by decide) (fun d hd _ => (hs d hd).2.2)
        (fun d hd => (hs d hd).2.1) (fun d hd => Nat.div_div_self (hs d hd).1 hn)
    rw [Finset.sum_const, nsmul_one, ZMod.natCast_eq_zero_iff] at h
    exact even_iff_two_dvd.2 h
  have hdiv (d : ℕ) (hd : d ∣ n) : n / d ∈ n.divisors := Nat.mem_divisors.2 ⟨Nat.div_dvd_of_dvd hd, hn⟩
  constructor
  · intro h
    by_contra hs
    refine Nat.not_even_iff_odd.2 h (inv n.divisors fun d hd => ?_)
    have hd' := (Nat.mem_divisors.1 hd).1
    refine ⟨hd', hdiv d hd', fun he => hs ⟨d, ?_⟩⟩
    have := Nat.div_mul_cancel hd'
    rw [he] at this
    exact this.symm
  · rintro ⟨k, hk⟩
    have hk0 : 0 < k := by
      rcases Nat.eq_zero_or_pos k with rfl | h
      · simp at hk; omega
      · exact h
    have hmem : k ∈ n.divisors := Nat.mem_divisors.2 ⟨⟨k, hk⟩, hn⟩
    have h := inv (n.divisors.erase k) fun d hd => by
      obtain ⟨hdk, hd⟩ := Finset.mem_erase.1 hd
      have hd' := (Nat.mem_divisors.1 hd).1
      have hmul := Nat.div_mul_cancel hd'
      refine ⟨hd', Finset.mem_erase.2 ⟨fun he => ?_, hdiv d hd'⟩, fun he => ?_⟩
      · rw [he, hk] at hmul
        exact hdk (Nat.eq_of_mul_eq_mul_left hk0 hmul)
      · rw [he, hk] at hmul
        exact hdk (Nat.mul_self_inj.1 hmul)
    rw [Finset.card_erase_of_mem hmem] at h
    have hpos : 0 < n.divisors.card := Finset.card_pos.2 ⟨k, hmem⟩
    unfold st
    rw [Nat.odd_iff]
    rw [Nat.even_iff] at h
    omega

/-- Premisli: 36 ima liho, 35 sodo število deliteljev; liho mnogo jih imajo natanko popolni kvadrati (n > 0).
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#liho-deliteljev
besedilo: »Pri $36$ je en par $6 \cdot 6$, ki da samo en delitelj, zato je deliteljev liho mnogo. Pri $35$ ($1 \cdot 35$, $5 \cdot 7$) so vsi pari iz dveh različnih števil. Liho število deliteljev imajo natanko popolni kvadrati.« -/
theorem liho_deliteljev (n : ℕ) (hn : n ≠ 0) : 36 = 6 * 6 ∧ Odd (st 36) ∧
    (Nat.divisorsAntidiagonal 35).filter (fun p => p.1 ≤ p.2) = {(1, 35), (5, 7)} ∧ Even (st 35) ∧
    (Odd (st n) ↔ IsSquare n) :=
  ⟨by norm_num, by decide +kernel, by decide +kernel, by decide +kernel, liho_kvadrat n hn⟩

example := liho_deliteljev 49 (by norm_num)

/-- Delitelji števila 72 so natanko 2^i · 3^j z i ≤ 3, j ≤ 2.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#delitelji-72
besedilo: »Vzemimo $72 = 2^3 \cdot 3^2$. Vsak delitelj je oblike $2^i \cdot 3^j$, kjer je $i$ eno od števil $0, 1, 2, 3$ in $j$ eno od števil $0, 1, 2$.« -/
theorem delitelji_72 : 72 = 2 ^ 3 * 3 ^ 2 ∧
    Nat.divisors 72 = (Finset.range 4 ×ˢ Finset.range 3).image fun p => 2 ^ p.1 * 3 ^ p.2 := by decide +kernel

/-- Število deliteljev za n = p^a · q^b · r^c z različnimi praštevili p, q, r.
pomozno -/
theorem formula {p q r : ℕ} (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (a b c : ℕ) : st (p ^ a * q ^ b * r ^ c) = (a + 1) * (b + 1) * (c + 1) := by
  have h1 : Nat.Coprime (p ^ a) (q ^ b) := Nat.Coprime.pow a b ((Nat.coprime_primes hp hq).2 hpq)
  have h2 : Nat.Coprime (p ^ a) (r ^ c) := Nat.Coprime.pow a c ((Nat.coprime_primes hp hr).2 hpr)
  have h3 : Nat.Coprime (q ^ b) (r ^ c) := Nat.Coprime.pow b c ((Nat.coprime_primes hq hr).2 hqr)
  have hk {s : ℕ} (hs : s.Prime) (k : ℕ) : (s ^ k).divisors.card = k + 1 := by
    rw [Nat.divisors_prime_pow hs, Finset.card_map, Finset.card_range]
  rw [st, Nat.Coprime.card_divisors_mul (Nat.Coprime.mul_left h2 h3), Nat.Coprime.card_divisors_mul h1, hk hp, hk hq,
    hk hr]

/-- 72 ima 4 · 3 = 12 deliteljev; splošna formula (p, q, r različna praštevila).
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#stevilo-deliteljev
besedilo: »Deliteljev je $4 \cdot 3 = 12$. Splošno: če je $n = p^a \cdot q^b \cdot r^c$, ima $n$ natanko $(a + 1)(b + 1)(c + 1)$ deliteljev.« -/
theorem stevilo_deliteljev (n p q r a b c : ℕ) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hpq : p ≠ q) (hpr : p ≠ r)
    (hqr : q ≠ r) (hn : n = p ^ a * q ^ b * r ^ c) :
    st 72 = 4 * 3 ∧ 4 * 3 = 12 ∧ st n = (a + 1) * (b + 1) * (c + 1) :=
  ⟨by decide +kernel, by norm_num, hn ▸ formula hp hq hr hpq hpr hqr a b c⟩

example := stevilo_deliteljev 360 2 3 5 3 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Premisli: 128 ima 8 deliteljev, 210 pa 16.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#sto-osemindvajset
besedilo: »Več jih ima $210$. Število $128$ ima $7 + 1 = 8$ deliteljev, $210$ pa $2 \cdot 2 \cdot 2 \cdot 2 = 16$.« -/
theorem sto_osemindvajset : 128 = 2 ^ 7 ∧ 210 = 2 * 3 * 5 * 7 ∧ st 128 = 7 + 1 ∧ 7 + 1 = 8 ∧ st 210 = 2 * 2 * 2 * 2 ∧
    2 * 2 * 2 * 2 = 16 ∧ st 128 < st 210 := by decide +kernel

/-! ## Preizkus praštevilskosti -/

/-- n ≥ 2 je praštevilo natanko tedaj, ko ga ne deli nobeno praštevilo p ≤ √n.
pomozno -/
theorem preizkus (n : ℕ) (hn : 2 ≤ n) : n.Prime ↔ ∀ p : ℕ, p.Prime → (p : ℝ) ≤ √n → ¬ p ∣ n := by
  constructor
  · intro h p hp hle hd
    have : p = n := ((Nat.dvd_prime h).1 hd).resolve_left hp.one_lt.ne'
    subst this
    have h1 := Real.sq_sqrt (Nat.cast_nonneg (α := ℝ) p)
    have h2 : (2 : ℝ) ≤ p := by exact_mod_cast hn
    nlinarith
  · intro h
    by_contra hc
    have h1 := Nat.minFac_sq_le_self (by omega) hc
    refine h n.minFac (Nat.minFac_prime (by omega)) (Real.le_sqrt_of_sq_le (by exact_mod_cast h1)) (Nat.minFac_dvd n)

/-- V paru deliteljev a · b = n je manjši največ √n; zato zadošča preizkus praštevil do √n; 91 = 7 · 13.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#do-korena
besedilo: »Delitelji pa so v parih in v vsakem paru je manjši delitelj največ $\sqrt{n}$. Zato zadošča preizkusiti praštevila do $\sqrt{n}$. Pri $91$ je $\sqrt{91} \approx 9{,}5$, preizkusimo $2$, $3$, $5$ in $7$. Ker je $91 = 7 \cdot 13$, $91$ ni praštevilo« -/
theorem do_korena : (∀ a b : ℕ, ((min a b : ℕ) : ℝ) ≤ √((a * b : ℕ) : ℝ)) ∧
    (∀ n : ℕ, 2 ≤ n → (n.Prime ↔ ∀ p : ℕ, p.Prime → (p : ℝ) ≤ √n → ¬ p ∣ n)) ∧ |√(91 : ℝ) - 9.5| ≤ 0.05 ∧
    (Finset.range 10).filter Nat.Prime = {2, 3, 5, 7} ∧ 91 = 7 * 13 ∧ ¬ Nat.Prime 91 := by
  refine ⟨fun a b => Real.le_sqrt_of_sq_le ?_, preizkus, ?_, by decide, by norm_num, by norm_num⟩
  · have : (min a b) ^ 2 ≤ a * b := by
      rw [sq]; exact Nat.mul_le_mul (min_le_left a b) (min_le_right a b)
    exact_mod_cast this
  · rw [abs_le]
    constructor
    · have : (9.45 : ℝ) ≤ √91 := Real.le_sqrt_of_sq_le (by norm_num)
      linarith
    · have : √(91 : ℝ) ≤ 9.55 := Real.sqrt_le_iff.2 (by norm_num)
      linarith

example := do_korena.2.1 91 (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, okvir: formula za število deliteljev.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p1-okvir
besedilo: »Če je $n = p^a \cdot q^b \cdot r^c$, ima $n$ natanko $(a + 1)(b + 1)(c + 1)$ deliteljev.« -/
theorem p1_okvir (n p q r a b c : ℕ) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hpq : p ≠ q) (hpr : p ≠ r)
    (hqr : q ≠ r) (hn : n = p ^ a * q ^ b * r ^ c) : n.divisors.card = (a + 1) * (b + 1) * (c + 1) :=
  hn ▸ formula hp hq hr hpq hpr hqr a b c

example := p1_okvir 360 2 3 5 3 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Primer 1, korak 2.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p1-razcep
besedilo: »Razcep: $360 = 2^3 \cdot 3^2 \cdot 5$.« -/
theorem p1_razcep : 360 = 2 ^ 3 * 3 ^ 2 * 5 := by norm_num

/-- Primer 1, korak 3.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p1-stevilo
besedilo: »Za vsak prafaktor prištejemo $1$, ker je eksponent v delitelju lahko tudi $0$: $(3 + 1)(2 + 1)(1 + 1) = 24$.« -/
theorem p1_stevilo : (3 + 1) * (2 + 1) * (1 + 1) = 24 ∧ st 360 = (3 + 1) * (2 + 1) * (1 + 1) ∧
    Nat.divisors 360 = (Finset.range 4 ×ˢ Finset.range 3 ×ˢ Finset.range 2).image fun p => 2 ^ p.1 * 3 ^ p.2.1 * 5 ^ p.2.2 :=
  ⟨by norm_num, by decide +kernel, by decide +kernel⟩

/-- Primer 1, odgovor.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p1-odgovor
besedilo: »Odgovor: astronomka ima $24$ možnosti, od enega dela s $360°$ do $360$ delov po $1°$.« -/
theorem p1_odgovor : ((Finset.Icc 1 360).filter fun k => ∃ m ∈ Finset.Icc 1 360, k * m = 360).card = 24 ∧
    1 * 360 = 360 ∧ 360 * 1 = 360 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  have : ((Finset.Icc 1 360).filter fun k => ∃ m ∈ Finset.Icc 1 360, k * m = 360) = Nat.divisors 360 := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_Icc, Nat.mem_divisors]
    constructor
    · rintro ⟨_, m, _, h⟩
      exact ⟨⟨m, h.symm⟩, by norm_num⟩
    · rintro ⟨⟨m, h⟩, _⟩
      have hk : 0 < k := by rcases Nat.eq_zero_or_pos k with rfl | h' <;> omega
      have hm : 0 < m := by rcases Nat.eq_zero_or_pos m with rfl | h' <;> omega
      exact ⟨⟨hk, by nlinarith⟩, m, ⟨hm, by nlinarith⟩, h.symm⟩
  rw [this]
  decide +kernel

/-! ## Primer 2 -/

/-- Primer 2, korak 1.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p2-razcepa
besedilo: »Razcepa: $84 = 2^2 \cdot 3 \cdot 7$ in $90 = 2 \cdot 3^2 \cdot 5$.« -/
theorem p2_razcepa : 84 = 2 ^ 2 * 3 * 7 ∧ 90 = 2 * 3 ^ 2 * 5 ∧ Nat.Prime 7 := by norm_num

/-- Primer 2, korak 2.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p2-d
besedilo: »$D$ vzame le skupna prafaktorja $2$ in $3$ z manjšima potencama: $D = 2 \cdot 3 = 6$.« -/
theorem p2_d : Nat.gcd 84 90 = 2 * 3 ∧ 2 * 3 = 6 := by norm_num

/-- Primer 2, korak 3.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p2-v
besedilo: »$v$ vzame vse prafaktorje z večjimi potencami: $v = 2^2 \cdot 3^2 \cdot 5 \cdot 7 = 1260$.« -/
theorem p2_v : Nat.lcm 84 90 = 2 ^ 2 * 3 ^ 2 * 5 * 7 ∧ 2 ^ 2 * 3 ^ 2 * 5 * 7 = 1260 := by norm_num

/-- Primer 2, korak 4.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p2-preizkus
besedilo: »Preizkus: $6 \cdot 1260 = 7560$ in $84 \cdot 90 = 7560$. Ujema se.« -/
theorem p2_preizkus : 6 * 1260 = 7560 ∧ 84 * 90 = 7560 := by norm_num

/-- Primer 2, korak 5.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p2-obhodi
besedilo: »Prvi planet do takrat naredi $1260 : 84 = 15$ obhodov, drugi $1260 : 90 = 14$.« -/
theorem p2_obhodi : (1260 : ℚ) / 84 = 15 ∧ (1260 : ℚ) / 90 = 14 := by norm_num

/-- Realni čas: v isto smer je prva poravnava pri 1260 dneh, v nasprotnih smereh že pri 1260/29 ≈ 43,4 dneva;
zato je pogoj »v isto smer« potreben. Čas t je tu poljubno pozitivno realno število.
pomozno -/
theorem p2_realno : IsLeast {t : ℝ | 0 < t ∧ ∃ k : ℤ, t / 84 - t / 90 = k} 1260 ∧
    IsLeast {t : ℝ | 0 < t ∧ ∃ k : ℤ, t / 84 + t / 90 = k} (1260 / 29) := by
  refine ⟨⟨⟨by norm_num, 1, by norm_num⟩, ?_⟩, ⟨⟨by norm_num, 1, by norm_num⟩, ?_⟩⟩
  · rintro t ⟨ht, k, hk⟩
    have h : t = 1260 * k := by linarith
    have hk0 : (0 : ℝ) < k := by linarith
    have : (1 : ℝ) ≤ k := by exact_mod_cast (Int.add_one_le_iff.2 (by exact_mod_cast hk0) : (0 : ℤ) + 1 ≤ k)
    linarith
  · rintro t ⟨ht, k, hk⟩
    have h : t = 1260 / 29 * k := by linarith
    have hk0 : (0 : ℝ) < k := by linarith
    have : (1 : ℝ) ≤ k := by exact_mod_cast (Int.add_one_le_iff.2 (by exact_mod_cast hk0) : (0 : ℤ) + 1 ≤ k)
    linarith

/-- Primer 2, odgovor: prvi skupni večkratnik je 1260; tudi prvi dan t > 0, ko je razlika obhodov t/84 − t/90 celo
število (planeta, ki krožita v isto smer, sta na isti strani na isti premici z zvezdo), je 1260, tudi med realnimi t.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p2-odgovor
besedilo: »Odgovor: planeta bosta spet poravnana čez $1260$ dni. Velja $D(84, 90) = 6$.« -/
theorem p2_odgovor : IsLeast {t : ℕ | 0 < t ∧ 84 ∣ t ∧ 90 ∣ t} 1260 ∧
    IsLeast {t : ℕ | 0 < t ∧ ∃ k : ℤ, (t : ℚ) / 84 - t / 90 = k} 1260 ∧ Nat.gcd 84 90 = 6 ∧
    IsLeast {t : ℝ | 0 < t ∧ ∃ k : ℤ, t / 84 - t / 90 = k} 1260 := by
  refine ⟨najmanjsi (a := 84) (b := 90) (by norm_num) (by norm_num), ⟨⟨by norm_num, 1, by norm_num⟩, ?_⟩, by norm_num,
    p2_realno.1⟩
  rintro t ⟨ht, k, hk⟩
  have h : (t : ℚ) = 1260 * k := by linarith
  have h' : (t : ℤ) = 1260 * k := by exact_mod_cast h
  omega

/-! ## Primer 3 -/

/-- Primer 3, korak 1: 12 kot produkt padajočih faktorjev (faktorji 1 so izpuščeni; štirje faktorji > 1 dajo vsaj 16).
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-faktorji
besedilo: »$12$ zapišemo kot produkt faktorjev, večjih od $1$. Možnosti so $12$, $6 \cdot 2$, $4 \cdot 3$ in $3 \cdot 2 \cdot 2$.« -/
theorem p3_faktorji : (∀ a b c : ℕ, (c ≤ b ∧ b ≤ a ∧ a * b * c = 12) ↔ (a = 12 ∧ b = 1 ∧ c = 1) ∨
      (a = 6 ∧ b = 2 ∧ c = 1) ∨ (a = 4 ∧ b = 3 ∧ c = 1) ∨ (a = 3 ∧ b = 2 ∧ c = 2)) ∧
    ∀ l : List ℕ, ((∀ x ∈ l, 1 < x) ∧ l.prod = 12) → l.length ≤ 3 := by
  constructor
  · intro a b c
    constructor
    · rintro ⟨h1, h2, h3⟩
      have ha : a ∣ 12 := ⟨b * c, by rw [← h3]; ring⟩
      have hb : b ∣ 12 := ⟨a * c, by rw [← h3]; ring⟩
      have ha' : a ≤ 12 := Nat.le_of_dvd (by norm_num) ha
      have hb' : b ≤ 12 := Nat.le_of_dvd (by norm_num) hb
      interval_cases a <;> interval_cases b <;> omega
    · rintro (⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩) <;> norm_num
  · rintro l ⟨h1, h2⟩
    have key : ∀ l : List ℕ, (∀ x ∈ l, 1 < x) → 2 ^ l.length ≤ l.prod := by
      intro l
      induction l with
      | nil => simp
      | cons a l ih =>
        intro h
        rw [List.length_cons, List.prod_cons, pow_succ, mul_comm]
        exact Nat.mul_le_mul (h a (by simp)) (ih fun x hx => h x (by simp [hx]))
    have h3 := key l h1
    rw [h2] at h3
    by_contra hc
    have : 2 ^ 4 ≤ 2 ^ l.length := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega

example := p3_faktorji.2 [3, 2, 2] (by norm_num)

/-- Primer 3, okvir: če ima manjše praštevilo p manjši eksponent kot večje praštevilo q, zamenjava eksponentov ohrani število
deliteljev in število zmanjša (m je preostali del razcepa, brez p in q). Večji eksponent zato sodi k manjšemu praštevilu.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-vecji-eksponent
besedilo: »Večje eksponente damo manjšim praštevilom.« -/
theorem vecji_eksponent (p q a b m : ℕ) (hp : p.Prime) (hq : q.Prime) (hpq : p < q) (hab : a < b) (hm : 0 < m)
    (hpm : Nat.Coprime p m) (hqm : Nat.Coprime q m) :
    st (p ^ b * q ^ a * m) = st (p ^ a * q ^ b * m) ∧ p ^ b * q ^ a * m < p ^ a * q ^ b * m := by
  have hk (x y : ℕ) : st (p ^ x * q ^ y * m) = (x + 1) * (y + 1) * st m := by
    have h1 : Nat.Coprime (p ^ x) (q ^ y) := Nat.Coprime.pow x y ((Nat.coprime_primes hp hq).2 hpq.ne)
    have h2 : Nat.Coprime (p ^ x * q ^ y) m := Nat.Coprime.mul_left (hpm.pow_left x) (hqm.pow_left y)
    rw [st, st, h2.card_divisors_mul, h1.card_divisors_mul, Nat.divisors_prime_pow hp, Nat.divisors_prime_pow hq,
      Finset.card_map, Finset.card_map, Finset.card_range, Finset.card_range]
  refine ⟨by rw [hk, hk]; ring, Nat.mul_lt_mul_of_pos_right ?_ hm⟩
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt hab
  have h3 : p ^ (c + 1) < q ^ (c + 1) := Nat.pow_lt_pow_left hpq (Nat.succ_ne_zero c)
  have h4 : 0 < p ^ a * q ^ a := Nat.mul_pos (Nat.pow_pos hp.pos) (Nat.pow_pos hq.pos)
  calc p ^ (a + c + 1) * q ^ a = p ^ a * q ^ a * p ^ (c + 1) := by ring
    _ < p ^ a * q ^ a * q ^ (c + 1) := Nat.mul_lt_mul_of_pos_left h3 h4
    _ = p ^ a * q ^ (a + c + 1) := by ring

example := vecji_eksponent 2 3 1 2 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Primer 3, korak 3.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-enajst
besedilo: »$12$: eksponent $11$, število $2^{11} = 2048$.« -/
theorem p3_enajst : 11 + 1 = 12 ∧ 2 ^ 11 = 2048 := by norm_num

/-- Primer 3, korak 4.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-pet-ena
besedilo: »$6 \cdot 2$: eksponenta $5$ in $1$, število $2^5 \cdot 3 = 96$.« -/
theorem p3_pet_ena : (5 + 1) * (1 + 1) = 6 * 2 ∧ 2 ^ 5 * 3 = 96 ∧ st 96 = 12 := by decide +kernel

/-- Primer 3, korak 5.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-tri-dva
besedilo: »$4 \cdot 3$: eksponenta $3$ in $2$, število $2^3 \cdot 3^2 = 72$.« -/
theorem p3_tri_dva : (3 + 1) * (2 + 1) = 4 * 3 ∧ 2 ^ 3 * 3 ^ 2 = 72 ∧ st 72 = 12 := by decide +kernel

/-- Primer 3, korak 6.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-dva-ena-ena
besedilo: »$3 \cdot 2 \cdot 2$: eksponenti $2$, $1$, $1$, število $2^2 \cdot 3 \cdot 5 = 60$.« -/
theorem p3_dva_ena_ena : (2 + 1) * (1 + 1) * (1 + 1) = 3 * 2 * 2 ∧ 2 ^ 2 * 3 * 5 = 60 ∧ st 60 = 12 := by decide +kernel

/-- Primer 3, korak 7.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-najmanjse
besedilo: »Najmanjše med njimi je $60$. Preizkus: $(2 + 1)(1 + 1)(1 + 1) = 12$.« -/
theorem p3_najmanjse : min 2048 (min 96 (min 72 60)) = 60 ∧ (2 + 1) * (1 + 1) * (1 + 1) = 12 := by norm_num

/-- Primer 3, odgovor: 60 je najmanjše naravno število z natanko 12 delitelji.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p3-odgovor
besedilo: »Odgovor: posadka mora imeti najmanj $60$ ljudi.« -/
theorem p3_odgovor : IsLeast {n : ℕ | n.divisors.card = 12} 60 := by
  refine ⟨by decide +kernel, fun n hn => ?_⟩
  by_contra hc
  have h : ∀ m ∈ Finset.range 60, m.divisors.card ≠ 12 := by decide +kernel
  exact h n (Finset.mem_range.2 (by omega)) hn

/-! ## Primer 4 -/

/-- Primer 4, korak 1.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p4-razcepa
besedilo: »Razcepa: $12 = 2^2 \cdot 3$ in $72 = 2^3 \cdot 3^2$.« -/
theorem p4_razcepa : 12 = 2 ^ 2 * 3 ∧ 72 = 2 ^ 3 * 3 ^ 2 := by norm_num

/-- Primer 4: vsi pari z D = 12 in v = 72, brez 12 in 72 ostaneta le 24 in 36.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#p4-odgovor
besedilo: »Eno število dobi $2^2$ in $3^2$, drugo $2^3$ in $3^1$: to sta $36$ in $24$. Preizkus: $D(24, 36) = 12$, $v(24, 36) = 72$ in $24 \cdot 36 = 12 \cdot 72$.« -/
theorem p4_odgovor : 2 ^ 2 * 3 ^ 2 = 36 ∧ 2 ^ 3 * 3 ^ 1 = 24 ∧ Nat.gcd 24 36 = 12 ∧ Nat.lcm 24 36 = 72 ∧
    24 * 36 = 12 * 72 ∧ ∀ a b : ℕ, (Nat.gcd a b = 12 ∧ Nat.lcm a b = 72 ∧ a ≠ 12 ∧ a ≠ 72 ∧ b ≠ 12 ∧ b ≠ 72) ↔
      (a = 24 ∧ b = 36) ∨ (a = 36 ∧ b = 24) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun a b => ⟨?_, ?_⟩⟩
  · rintro ⟨h1, h2, h3⟩
    have ha : a ∈ Nat.divisors 72 := Nat.mem_divisors.2 ⟨h2 ▸ Nat.dvd_lcm_left a b, by norm_num⟩
    have hb : b ∈ Nat.divisors 72 := Nat.mem_divisors.2 ⟨h2 ▸ Nat.dvd_lcm_right a b, by norm_num⟩
    have h : ∀ a ∈ Nat.divisors 72, ∀ b ∈ Nat.divisors 72,
        (Nat.gcd a b = 12 ∧ Nat.lcm a b = 72 ∧ a ≠ 12 ∧ a ≠ 72 ∧ b ≠ 12 ∧ b ≠ 72) →
          (a = 24 ∧ b = 36) ∨ (a = 36 ∧ b = 24) := by decide +kernel
    exact h a ha b hb ⟨h1, h2, h3⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-! ## Pogoste napake -/

/-- Pozabljeni +1: 72 ima 4 · 3 = 12 deliteljev, ne 6.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#pozabljeni-ena
besedilo: »Eksponent v delitelju je lahko tudi $0$ (delitelj $1$ nima nobene dvojke), zato ima dvojka $4$ možnosti, ne $3$. Pravilno: $4 \cdot 3 = 12$.« -/
theorem pozabljeni_ena : 1 = 2 ^ 0 * 3 ^ 0 ∧ 1 ∣ 72 ∧ (Finset.range (3 + 1)).card = 4 ∧ st 72 = 4 * 3 ∧ 4 * 3 = 12 ∧
    st 72 ≠ 3 * 2 := by decide +kernel

/-- Možnosti za dvojko in trojko tvorijo tabelo 4 × 3, ne vrste s 7 polji.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#mnozenje
besedilo: »Vsako možnost za dvojko lahko združiš z vsako možnostjo za trojko, zato je to tabela s $4$ vrsticami in $3$ stolpci, ne vrsta s $7$ polji.« -/
theorem mnozenje : (Finset.range 4 ×ˢ Finset.range 3).card = 4 * 3 ∧ (3 + 1) + (2 + 1) = 7 ∧ st 72 = 4 * 3 ∧
    st 72 ≠ 7 := by decide +kernel

/-- 1 ima en delitelj in ni praštevilo.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#ena-ni
besedilo: »Število $1$ ima en sam delitelj, zato ni praštevilo in ga v razcep ne pišemo.« -/
theorem ena_ni : Nat.divisors 1 = {1} ∧ ¬ Nat.Prime 1 ∧ ∀ n : ℕ, 1 ∉ n.primeFactorsList :=
  ⟨by decide, Nat.not_prime_one, fun _ h => Nat.not_prime_one (Nat.prime_of_mem_primeFactorsList h)⟩

/-- Produkt je v le pri tujih številih; sicer v = ab/D; pri 84 in 90 je 7560/6 = 1260.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#v-ni-produkt
besedilo: »To je skupni večkratnik, a ne najmanjši. Produkt je enak $v$ le pri tujih številih. Sicer velja $v = \dfrac{a \cdot b}{D}$, pri nas $1260$.« -/
theorem v_ni_produkt (a b : ℕ) (ha : 0 < a) (hb : 0 < b) : 84 ∣ 84 * 90 ∧ 90 ∣ 84 * 90 ∧ Nat.lcm 84 90 < 84 * 90 ∧
    (Nat.lcm a b = a * b ↔ Nat.Coprime a b) ∧ (Nat.lcm a b : ℚ) = (a * b : ℚ) / Nat.gcd a b ∧ Nat.lcm 84 90 = 1260 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ⟨fun h => ?_, fun h => h.lcm_eq_mul⟩, ?_, by norm_num⟩
  · have h1 := Nat.gcd_mul_lcm a b
    rw [h] at h1
    exact Nat.eq_of_mul_eq_mul_right (Nat.mul_pos ha hb) (by rw [h1, one_mul])
  · have hg : (Nat.gcd a b : ℚ) ≠ 0 := by exact_mod_cast (Nat.gcd_pos_of_pos_left b ha).ne'
    rw [eq_div_iff hg, mul_comm]
    exact_mod_cast Nat.gcd_mul_lcm a b

example := v_ni_produkt 84 90 (by norm_num) (by norm_num)

/-- 91: praštevila do √91 so 2, 3, 5, 7; 7 je delitelj.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#enaindevetdeset
besedilo: »Preizkusiti moraš vsa praštevila do $\sqrt{91}$, torej tudi $7$, in res je $91 = 7 \cdot 13$.« -/
theorem enaindevetdeset : (7 : ℝ) ≤ √91 ∧ ¬ (11 : ℝ) ≤ √91 ∧ 91 = 7 * 13 ∧ ¬ 2 ∣ 91 ∧ ¬ 3 ∣ 91 ∧ ¬ 5 ∣ 91 ∧ 7 ∣ 91 := by
  refine ⟨Real.le_sqrt_of_sq_le (by norm_num), ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [not_le]
  exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: praštevilo in enolični razcep.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#povzetek-prastevilo
besedilo: »Praštevilo ima natanko dva delitelja. $1$ ni praštevilo. Vsako število, večje od $1$, ima en sam razcep na prafaktorje.« -/
theorem povzetek_prastevilo (n : ℕ) (hn : 1 < n) : (n.Prime ↔ n.divisors = {1, n}) ∧ ¬ Nat.Prime 1 ∧
    ∃ l : List ℕ, (∀ p ∈ l, p.Prime) ∧ l.prod = n ∧
      ∀ l' : List ℕ, ((∀ p ∈ l', p.Prime) ∧ l'.prod = n) → l'.Perm l :=
  ⟨(prastevilo.1 n).trans ⟨fun h => h.2, fun h => ⟨hn.ne', h⟩⟩, Nat.not_prime_one, enolicen_razcep n hn⟩

example := povzetek_prastevilo 13 (by norm_num)

/-- Povzetek: D, v in produkt.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#povzetek-d-v
besedilo: »$D$: skupni prafaktorji z manjšo potenco. $v$: vsi prafaktorji z večjo potenco. Velja $D \cdot v = a \cdot b$; za tuji števili je $D = 1$ in $v = a \cdot b$.« -/
theorem povzetek_d_v (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (∀ p, (Nat.gcd a b).factorization p = min (a.factorization p) (b.factorization p)) ∧
    (∀ p, (Nat.lcm a b).factorization p = max (a.factorization p) (b.factorization p)) ∧
    Nat.gcd a b * Nat.lcm a b = a * b ∧ (Nat.Coprime a b → Nat.gcd a b = 1 ∧ Nat.lcm a b = a * b) :=
  ⟨(okvir_potence a b ha hb).1, (okvir_potence a b ha hb).2.1, Nat.gcd_mul_lcm a b, fun h => ⟨h, h.lcm_eq_mul⟩⟩

example := (povzetek_d_v 4 9 (by norm_num) (by norm_num)).2.2.2 (by norm_num)

/-- Povzetek: delitelji so v parih z zmnožkom n; liho mnogo jih imajo le popolni kvadrati.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#povzetek-pari
besedilo: »Delitelji so v parih z zmnožkom $n$; liho število deliteljev imajo le popolni kvadrati.« -/
theorem povzetek_pari (n : ℕ) (hn : n ≠ 0) : (∀ d : ℕ, d ∣ n ↔ d * (n / d) = n) ∧ (Odd (st n) ↔ IsSquare n) :=
  ⟨fun d => ⟨Nat.mul_div_cancel', fun h => ⟨n / d, h.symm⟩⟩, liho_kvadrat n hn⟩

example := povzetek_pari 36 (by norm_num)

/-- Povzetek: preizkus praštevil do √n (n ≥ 2).
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#povzetek-preizkus
besedilo: »Ali je $n$ praštevilo: preizkusi praštevila do $\sqrt{n}$.« -/
theorem povzetek_preizkus (n : ℕ) (hn : 2 ≤ n) : n.Prime ↔ ∀ p : ℕ, p.Prime → (p : ℝ) ≤ √n → ¬ p ∣ n := preizkus n hn

example := povzetek_preizkus 91 (by norm_num)

/-! ## Drugače -/

/-- Presek vrečk s kroglicami 2, 3, 3, 5 in 2, 2, 2, 3, 5 je D.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#presek
besedilo: »**Presek** je $D$: $2 \cdot 3 \cdot 5 = 30$.« -/
theorem presek : ({2, 3, 3, 5} ∩ {2, 2, 2, 3, 5} : Multiset ℕ) = {2, 3, 5} ∧ 2 * 3 * 5 = 30 ∧ Nat.gcd 90 120 = 30 := by
  decide

/-- Unija vrečk je v.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#unija
besedilo: »**Vse kroglice na sliki** (presek in oba ostanka) so $v$: $2 \cdot 3 \cdot 5 \cdot 3 \cdot 2 \cdot 2 = 360$.« -/
theorem unija : ({2, 3, 3, 5} ∪ {2, 2, 2, 3, 5} : Multiset ℕ) = {2, 3, 5, 3, 2, 2} ∧ 2 * 3 * 5 * 3 * 2 * 2 = 360 ∧
    Nat.lcm 90 120 = 360 := by decide

/-- Avtobus in vlak.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#avtobus
besedilo: »Spet skupaj odpeljeta čez $v(12, 18) = 36$ minut. Razcepa $2^2 \cdot 3$ in $2 \cdot 3^2$ povesta odgovor brez naštevanja.« -/
theorem avtobus : IsLeast {t : ℕ | 0 < t ∧ 12 ∣ t ∧ 18 ∣ t} 36 ∧ Nat.lcm 12 18 = 36 ∧ 12 = 2 ^ 2 * 3 ∧ 18 = 2 * 3 ^ 2 ∧
    2 ^ 2 * 3 ^ 2 = 36 :=
  ⟨najmanjsi (a := 12) (b := 18) (by norm_num) (by norm_num), by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Rezanje traku: največji skupni delitelj 90 in 120 je 30.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#trak
besedilo: »Oba razrežeš na enako dolge kose brez ostanka. Najdaljši možni kos je dolg $D(90, 120) = 30\,\text{cm}$.« -/
theorem trak : IsGreatest {d : ℕ | d ∣ 90 ∧ d ∣ 120} 30 ∧ Nat.gcd 90 120 = 30 :=
  ⟨⟨by norm_num, fun d hd => Nat.le_of_dvd (by norm_num) ((d_in_v_90_120.2.2.2.2.1 d).1 hd)⟩, by norm_num⟩

/-- Fotografija: 24 učencev ima 4 pravokotnike, 23 le vrsto.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#fotografija
besedilo: »Če je v razredu $24$ učencev ($2^3 \cdot 3$, torej $4 \cdot 2 = 8$ deliteljev), je razporedov pravokotnika $4$: $1 \times 24$, $2 \times 12$, $3 \times 8$, $4 \times 6$. Pri $23$ učencih (praštevilo) ostane le ena dolga vrsta.« -/
theorem fotografija : 24 = 2 ^ 3 * 3 ∧ st 24 = 4 * 2 ∧ 4 * 2 = 8 ∧
    (Nat.divisorsAntidiagonal 24).filter (fun p => p.1 ≤ p.2) = {(1, 24), (2, 12), (3, 8), (4, 6)} ∧ Nat.Prime 23 ∧
    (Nat.divisorsAntidiagonal 23).filter (fun p => p.1 ≤ p.2) = {(1, 23)} :=
  ⟨by norm_num, by decide +kernel, by norm_num, by decide +kernel, by norm_num, by decide +kernel⟩

/-! ## Preveri se -/

/-- Kviz 1: 1 in 20 sta delitelja števila 20, pravokotnik 1 × 20.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-ena-dvajset
besedilo: »Manjka pravokotnik $1 \times 20$. Tudi $1$ in $20$ sta delitelja števila $20$.« -/
theorem kviz_ena_dvajset : 1 * 20 = 20 ∧ 1 ∣ 20 ∧ 20 ∣ 20 := by norm_num

/-- Kviz 1: 4 · 5, eksponent dvojke je tudi 2.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-stiri-pet
besedilo: »Manjka $4 \times 5$. Pri $20 = 2^2 \cdot 5$ je lahko eksponent dvojke tudi $2$, ne le $0$ ali $1$.« -/
theorem kviz_stiri_pet : 4 * 5 = 20 ∧ 20 = 2 ^ 2 * 5 ∧ 2 ^ 0 ∣ 20 ∧ 2 ^ 1 ∣ 20 ∧ 2 ^ 2 ∣ 20 := by norm_num

/-- Kviz 1: 6 deliteljev, 3 pari.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-dvajset
besedilo: »Število $20 = 2^2 \cdot 5$ ima $3 \cdot 2 = 6$ deliteljev, ki tvorijo $3$ pare: $1 \cdot 20$, $2 \cdot 10$ in $4 \cdot 5$. Vsak par je en pravokotnik.« -/
theorem kviz_dvajset : 20 = 2 ^ 2 * 5 ∧ st 20 = 3 * 2 ∧ 3 * 2 = 6 ∧
    (Nat.divisorsAntidiagonal 20).filter (fun p => p.1 ≤ p.2) = {(1, 20), (2, 10), (4, 5)} := by decide +kernel

/-- Kviz 2: pri vsakem n > 0 ima delitelj, večji od √n, par, manjši od √n; pri n = 221 je tak par največ 14.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-par
besedilo: »Če bi imelo $221$ delitelj, večji od $\sqrt{221}$, bi bil njegov par manjši od $\sqrt{221}$ in bi ga že našel.« -/
theorem kviz_par : (∀ n a b : ℕ, (0 < n ∧ a * b = n ∧ √(n : ℝ) < (a : ℝ)) → (b : ℝ) < √(n : ℝ)) ∧
    ∀ a b : ℕ, (a * b = 221 ∧ √221 < (a : ℝ)) → (b : ℝ) < √221 ∧ b ≤ 14 := by
  have key : ∀ n a b : ℕ, (0 < n ∧ a * b = n ∧ √(n : ℝ) < (a : ℝ)) → (b : ℝ) < √(n : ℝ) := by
    rintro n a b ⟨hn, hab, ha⟩
    have h0 : (0 : ℝ) < n := by exact_mod_cast hn
    have h1 : (a : ℝ) * b = n := by exact_mod_cast hab
    have h2 : √(n : ℝ) * √n = n := Real.mul_self_sqrt h0.le
    have h3 : 0 < √(n : ℝ) := Real.sqrt_pos.2 h0
    by_contra hc
    push Not at hc
    nlinarith
  refine ⟨key, fun a b h => ?_⟩
  have h1 : (b : ℝ) < √221 := by simpa using key 221 a b ⟨by norm_num, h.1, by simpa using h.2⟩
  have h2 : √(221 : ℝ) < 15 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h3 : b < 15 := by exact_mod_cast h1.trans h2
  exact ⟨h1, by omega⟩

example := kviz_par.1 6 3 2 ⟨by norm_num, by norm_num, (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

example := kviz_par.2 17 13 ⟨by norm_num, (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Kviz 2: 221 = 13 · 17, čeprav ni deljivo z 2, 3, 5.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-221-pravila
besedilo: »Pravila deljivosti so priročna, a ne zadoščajo. Res je $221 = 13 \cdot 17$.« -/
theorem kviz_221_pravila : ¬ 2 ∣ 221 ∧ ¬ 3 ∣ 221 ∧ ¬ 5 ∣ 221 ∧ 221 = 13 * 17 ∧ ¬ Nat.Prime 221 := by norm_num

/-- Kviz 2: √221 je med 14 in 15; praštevila do √221 so 2, 3, 5, 7, 11, 13.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-221
besedilo: »Ker je $14^2 = 196$ in $15^2 = 225$, je $\sqrt{221}$ med $14$ in $15$. Preizkusiti moraš praštevila do $13$. Pri $13$ najdeš $221 = 13 \cdot 17$.« -/
theorem kviz_221 : 14 ^ 2 = 196 ∧ 15 ^ 2 = 225 ∧ (14 : ℝ) < √221 ∧ √(221 : ℝ) < 15 ∧
    (Finset.range 15).filter Nat.Prime = {2, 3, 5, 7, 11, 13} ∧
    (∀ p ∈ ([2, 3, 5, 7, 11] : List ℕ), ¬ p ∣ 221) ∧ 221 = 13 * 17 :=
  ⟨by norm_num, by norm_num, Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num),
    by decide, by decide, by norm_num⟩

example := kviz_221.2.2.2.2.2.1 7 (by decide)

/-- Kviz 3: 15 je liho in ima 4 delitelje.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-petnajst
besedilo: »Lihost števila ni pomembna: $15$ je liho, a ima $4$ delitelje ($1$, $3$, $5$, $15$).« -/
theorem kviz_petnajst : Odd 15 ∧ st 15 = 4 ∧ Nat.divisors 15 = {1, 3, 5, 15} := by decide +kernel

/-- Kviz 3: 35 = 5 · 7 ima 4 delitelje; odloča, ali je število kvadrat.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-petintrideset
besedilo: »Tudi $35 = 5 \cdot 7$ ima samo praštevilske faktorje, pa ima $4$ delitelje. Odloča to, ali je število kvadrat.« -/
theorem kviz_petintrideset : 35 = 5 * 7 ∧ Nat.Prime 5 ∧ Nat.Prime 7 ∧ st 35 = 4 ∧
    ∀ n : ℕ, Odd (st (n + 1)) ↔ IsSquare (n + 1) :=
  ⟨by norm_num, by norm_num, by norm_num, by decide +kernel, fun n => liho_kvadrat (n + 1) (Nat.succ_ne_zero n)⟩

/-- Kviz 3: delitelji 49 so 1, 7, 49; liho mnogo deliteljev imajo natanko popolni kvadrati (števila n + 1 > 0).
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-49
besedilo: »Delitelji so v parih z zmnožkom $49$: $1 \cdot 49$ in $7 \cdot 7$. Drugi par prinese le $7$, zato so delitelji $1$, $7$ in $49$. Liho število deliteljev imajo natanko popolni kvadrati.« -/
theorem kviz_49 : (Nat.divisorsAntidiagonal 49).filter (fun p => p.1 ≤ p.2) = {(1, 49), (7, 7)} ∧
    Nat.divisors 49 = {1, 7, 49} ∧ ∀ n : ℕ, Odd (st (n + 1)) ↔ IsSquare (n + 1) :=
  ⟨by decide +kernel, by decide +kernel, kviz_petintrideset.2.2.2.2⟩

/-- Kviz 4: 48 ima 10 deliteljev.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-48
besedilo: »Pri $48 = 2^4 \cdot 3$ je deliteljev $(4 + 1)(1 + 1) = 10$.« -/
theorem kviz_48 : 48 = 2 ^ 4 * 3 ∧ st 48 = (4 + 1) * (1 + 1) ∧ (4 + 1) * (1 + 1) = 10 := by decide +kernel

/-- Kviz 4: 96 ima 12 deliteljev, vsota eksponentov s +1 je 8.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-96
besedilo: »Tako dobiš, če eksponenta seštevaš: $(5 + 1) + (1 + 1) = 8$. Pravilno se množi, $96$ ima $12$ deliteljev.« -/
theorem kviz_96 : 96 = 2 ^ 5 * 3 ∧ (5 + 1) + (1 + 1) = 8 ∧ (5 + 1) * (1 + 1) = 12 ∧ st 96 = 12 := by decide +kernel

/-- Kviz 4: 2^a · 3 ima natanko 8 deliteljev le pri a = 3; to je 24.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-24
besedilo: »Velja $(a + 1)(1 + 1) = 8$, torej $a + 1 = 4$ in $a = 3$. Število je $2^3 \cdot 3 = 24$, delitelji so $1, 2, 3, 4, 6, 8, 12, 24$.« -/
theorem kviz_24 : (∀ a : ℕ, st (2 ^ a * 3) = (a + 1) * (1 + 1)) ∧ (∀ a : ℕ, (a + 1) * (1 + 1) = 8 ↔ a + 1 = 4) ∧
    (∀ a : ℕ, st (2 ^ a * 3) = 8 ↔ a = 3) ∧ 2 ^ 3 * 3 = 24 ∧ Nat.divisors 24 = {1, 2, 3, 4, 6, 8, 12, 24} := by
  have h (a : ℕ) : st (2 ^ a * 3) = (a + 1) * (1 + 1) := by
    have := formula (p := 2) (q := 3) (r := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) a 1 0
    simpa using this
  exact ⟨h, fun a => by omega, fun a => by rw [h]; omega, by norm_num, by decide +kernel⟩

/-- Kviz 5: 12 in 18 nista tuji, zato je v manjši od produkta 216.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-216
besedilo: »Za skupni večkratnik si vzel produkt $12 \cdot 18 = 216$. Števili nista tuji, zato je $v$ manjši.« -/
theorem kviz_216 : 12 * 18 = 216 ∧ ¬ Nat.Coprime 12 18 ∧ Nat.lcm 12 18 < 216 := by norm_num

/-- Kviz 5: zobnika z 12 in 18 zobmi.
trditev: MAT-TEK-OS/prastevila-in-delitelji-v-nalogah#kviz-zobnika
besedilo: »Mimo stičišča mora iti $v(12, 18) = 36$ zob. Manjši zobnik se zavrti $36 : 12 = 3$-krat, večji pa $36 : 18 = 2$-krat.« -/
theorem kviz_zobnika : IsLeast {t : ℕ | 0 < t ∧ 12 ∣ t ∧ 18 ∣ t} 36 ∧ Nat.lcm 12 18 = 36 ∧ (36 : ℚ) / 12 = 3 ∧
    (36 : ℚ) / 18 = 2 := ⟨avtobus.1, by norm_num, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_TEK_OS.PrastevilaInDeliteljiVNalogah
