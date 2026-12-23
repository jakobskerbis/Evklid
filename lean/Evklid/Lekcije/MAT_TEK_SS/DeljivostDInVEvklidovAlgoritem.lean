/-
vir: content/lessons/MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem.md
sha256: b4f71b2b43cf3762c8cb911cd43a8fa936bb8e5e5604962b6bf42d5e77073d13
Model: D(a, b) je `Nat.gcd a b` za naravni oziroma `Int.gcd a b` za celi števili, v(a, b) je `Nat.lcm a b`; da je D
največji skupni delitelj in v najmanjši (pozitiven) skupni večkratnik, dokaže `D_in_v` (za D tudi pri celih številih).
Korak Evklidovega algoritma je `korak (a, b) = (b, a % b)`, algoritem je njegovo ponavljanje do prvega para z drugim
členom 0. Enačbe so v celih številih; b/d in a/d sta celoštevilska količnika (deljenje se izide). Dobe, frekvence (Hz)
in poltoni so števila brez enot. Zadnji neničelni ostanek je drugi člen para tik pred parom z ničlo;
če je že prvi ostanek 0, je to b.
Ni v Leanu: zgodbe (bobnar, strune, skladba, klaviatura) kot besedilo; trditev o zaznavi tona; risbi in simulacija kot
slika; vprašanja in ponujeni odgovori kviza ter vrstni red korakov; tabela simbolov; navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.DeljivostDInVEvklidovAlgoritem

/-- Korak Evklidovega algoritma: par (a, b) zamenjamo s parom (b, r), kjer je r ostanek pri deljenju a z b. -/
def korak (p : ℕ × ℕ) : ℕ × ℕ := (p.2, p.1 % p.2)

/-- Množica S iz dokaza Bézoutove enakosti: pozitivna števila oblike ax + by. -/
def S (a b : ℤ) : Set ℤ := {s | 0 < s ∧ ∃ x y : ℤ, s = a * x + b * y}

/-! ## Zakaj se tega učimo -/

/-- Bobnar in basist: 36 je najmanjše pozitivno število, ki je večkratnik 12 in 18.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#bobnar
besedilo: »Po $36$ dobah, ker je $36$ najmanjše število, ki je večkratnik obeh dolžin.« -/
theorem bobnar : IsLeast {m : ℕ | 0 < m ∧ 12 ∣ m ∧ 18 ∣ m} 36 := by
  refine ⟨by norm_num, ?_⟩
  rintro m ⟨h1, h2, h3⟩
  omega

/-- Struni: 220 je največje število, ki deli 440 = 2·220 in 660 = 3·220.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#struni
besedilo: »to je največje število, ki deli obe frekvenci ($440 = 2 \cdot 220$, $660 = 3 \cdot 220$).« -/
theorem struni : IsGreatest {d : ℕ | d ∣ 440 ∧ d ∣ 660} 220 ∧ 440 = 2 * 220 ∧ 660 = 3 * 220 := by
  refine ⟨⟨by norm_num, ?_⟩, by norm_num, by norm_num⟩
  rintro d ⟨h1, h2⟩
  have h : d ∣ 220 := by simpa using Nat.dvd_sub h2 h1
  exact Nat.le_of_dvd (by norm_num) h

/-! ## Razlaga 1: oznake -/

/-- a ∣ b natanko tedaj, ko je b = k·a za neko celo število k; 7 ∣ 21, 7 ∤ 20.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#deli
besedilo: »Celo število $a$ **deli** celo število $b$ (pišemo $a \mid b$), če je $b = k \cdot a$ za neko celo število $k$. Tako $7 \mid 21$, ne pa $7 \mid 20$.« -/
theorem deli : (∀ a b : ℤ, a ∣ b ↔ ∃ k : ℤ, b = k * a) ∧ (7 : ℤ) ∣ 21 ∧ ¬ (7 : ℤ) ∣ 20 :=
  ⟨fun _ _ => dvd_iff_exists_eq_mul_left, by norm_num, by norm_num⟩

/-- D(a, b) je največji skupni delitelj, v(a, b) najmanjši pozitivni skupni večkratnik naravnih števil a, b; števili
sta tuji (ax + by = 1 za neka cela x, y) natanko tedaj, ko je D(a, b) = 1. Tudi za celi števili, ki nista obe 0, je D
največje naravno število, ki deli obe.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#d-in-v
besedilo: »**Največji skupni delitelj** $D(a, b)$ je največje naravno število, ki deli $a$ in $b$. **Najmanjši skupni večkratnik** $v(a, b)$ je najmanjše naravno število, ki je deljivo z $a$ in $b$. Števili sta **tuji**, če je $D(a, b) = 1$.« -/
theorem D_in_v {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    IsGreatest {d : ℕ | d ∣ a ∧ d ∣ b} (Nat.gcd a b) ∧
      IsLeast {m : ℕ | 0 < m ∧ a ∣ m ∧ b ∣ m} (Nat.lcm a b) ∧
      (IsCoprime (a : ℤ) (b : ℤ) ↔ Nat.gcd a b = 1) ∧
      ∀ c e : ℤ, c ≠ 0 ∨ e ≠ 0 → IsGreatest {d : ℕ | (d : ℤ) ∣ c ∧ (d : ℤ) ∣ e} (Int.gcd c e) := by
  refine ⟨⟨⟨Nat.gcd_dvd_left a b, Nat.gcd_dvd_right a b⟩, ?_⟩,
    ⟨⟨Nat.lcm_pos ha hb, Nat.dvd_lcm_left a b, Nat.dvd_lcm_right a b⟩, ?_⟩, Nat.isCoprime_iff_coprime,
    fun c e h => ⟨⟨Int.gcd_dvd_left c e, Int.gcd_dvd_right c e⟩, fun _ hd =>
      Nat.le_of_dvd (Int.gcd_pos_iff.2 h) (Int.natCast_dvd_natCast.1 (Int.dvd_coe_gcd hd.1 hd.2))⟩⟩
  · rintro d ⟨h1, h2⟩
    exact Nat.le_of_dvd (Nat.gcd_pos_of_pos_left b ha) (Nat.dvd_gcd h1 h2)
  · rintro m ⟨h0, h1, h2⟩
    exact Nat.le_of_dvd h0 (Nat.lcm_dvd h1 h2)

example := (D_in_v (a := 18) (b := 24) (by norm_num) (by norm_num)).2.2.2 (-18) 24 (by norm_num)

example := D_in_v (a := 18) (b := 24) (by norm_num) (by norm_num)

/-- Če d ∣ a in d ∣ b, d deli vsak ax + by: a = dk, b = dl, ax + by = d(kx + ly).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#linearna-kombinacija
besedilo: »če $d \mid a$ in $d \mid b$, potem $d$ deli tudi vsako število oblike $ax + by$ s celima $x$ in $y$. Razlog: $a = d \cdot k$ in $b = d \cdot l$ za neki celi števili $k$ in $l$, zato je $ax + by = d(kx + ly)$.« -/
theorem linearna_kombinacija {a b d : ℤ} (ha : d ∣ a) (hb : d ∣ b) :
    (∀ x y : ℤ, d ∣ a * x + b * y) ∧
      ∃ k l : ℤ, a = d * k ∧ b = d * l ∧ ∀ x y : ℤ, a * x + b * y = d * (k * x + l * y) := by
  obtain ⟨k, rfl⟩ := ha
  obtain ⟨l, rfl⟩ := hb
  exact ⟨fun x y => ⟨k * x + l * y, by ring⟩, k, l, rfl, rfl, fun x y => by ring⟩

example := linearna_kombinacija (a := 1071) (b := 462) (d := 21) (by norm_num) (by norm_num)

/-! ## Razlaga 2: primer 1071 in 462 -/

/-- Pri a = qb + r imata para (a, b) in (b, r) iste skupne delitelje.
pomozno -/
theorem isti_delitelji (q b r d : ℤ) : (d ∣ q * b + r ∧ d ∣ b) ↔ (d ∣ b ∧ d ∣ r) := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h2, (Int.dvd_add_right (h2.mul_left q)).1 h1⟩
  · rintro ⟨h1, h2⟩
    exact ⟨dvd_add (h1.mul_left q) h2, h1⟩

/-- Prvo deljenje z ostankom (ostanek 147 < 462).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#prvo-deljenje
besedilo: »$$1071 = 2 \cdot 462 + 147$$« -/
theorem prvo_deljenje : 1071 = 2 * 462 + 147 ∧ 1071 / 462 = 2 ∧ 1071 % 462 = 147 := by norm_num

/-- Para (1071, 462) in (462, 147) imata iste skupne delitelje in zato isti D.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#isti-skupni-delitelji
besedilo: »Vsak skupni delitelj števil $1071$ in $462$ deli tudi $147 = 1071 - 2 \cdot 462$. Velja tudi obratno: vsak skupni delitelj števil $462$ in $147$ deli $1071 = 2 \cdot 462 + 147$. Par $(1071, 462)$ ima torej natanko iste skupne delitelje kot par $(462, 147)$, zato tudi isti $D$.« -/
theorem isti_skupni_delitelji :
    (147 : ℤ) = 1071 - 2 * 462 ∧ (1071 : ℤ) = 2 * 462 + 147 ∧
      (∀ d : ℤ, (d ∣ 1071 ∧ d ∣ 462) ↔ (d ∣ 462 ∧ d ∣ 147)) ∧ Nat.gcd 1071 462 = Nat.gcd 462 147 :=
  ⟨by norm_num, by norm_num, fun d => isti_delitelji 2 462 147 d, by norm_num⟩

/-- Tabela: 1071 = 2·462 + 147, 462 = 3·147 + 21, 147 = 7·21 + 0; 21 ∣ 147, D(147, 21) = 21, D(1071, 462) = 21.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#konec-primera
besedilo: »Ko je ostanek $0$, velja $21 \mid 147$, zato je $D(147, 21) = 21$. Torej je $D(1071, 462) = 21$.« -/
theorem konec_primera :
    1071 = 2 * 462 + 147 ∧ 462 = 3 * 147 + 21 ∧ 147 = 7 * 21 + 0 ∧ 21 ∣ 147 ∧ Nat.gcd 147 21 = 21 ∧
      Nat.gcd 1071 462 = 21 := by norm_num

/-- Ponavljanje koraka po končno mnogo korakih da par (D(a, b), 0); pred tem drugi člen para ni bil 0.
pomozno -/
theorem algoritem_se_konca :
    ∀ b a : ℕ, ∃ n : ℕ, korak^[n] (a, b) = (Nat.gcd a b, 0) ∧ ∀ m < n, (korak^[m] (a, b)).2 ≠ 0 := by
  intro b
  induction b using Nat.strong_induction_on with
  | _ b ih =>
    intro a
    rcases Nat.eq_zero_or_pos b with rfl | hb
    · exact ⟨0, by simp, by simp⟩
    · obtain ⟨n, hn, h⟩ := ih (a % b) (Nat.mod_lt a hb) b
      refine ⟨n + 1, ?_, ?_⟩
      · rw [Function.iterate_succ_apply, korak, hn, Nat.gcd_comm b, ← Nat.gcd_rec, Nat.gcd_comm]
      · rintro (_ | m) hm
        · exact hb.ne'
        · rw [Function.iterate_succ_apply]
          exact h m (by omega)

/-- Premisli: ostanek je manjši od delitelja, 147 > 21 > 0; neskončnega strogo padajočega zaporedja naravnih števil
ni; algoritem po končno mnogo korakih pride do ostanka 0.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#konca-se
besedilo: »Vsak ostanek je manjši od svojega delitelja, zato ostanki strogo padajo ($147 > 21 > 0$). Strogo padajoče zaporedje nenegativnih celih števil ne more biti neskončno, zato po končno mnogo korakih pridemo do ostanka $0$.« -/
theorem konca_se (a b : ℕ) (hb : 0 < b) :
    a % b < b ∧ 147 > 21 ∧ 21 > 0 ∧ (¬ ∃ f : ℕ → ℕ, StrictAnti f) ∧ ∃ n : ℕ, (korak^[n] (a, b)).2 = 0 := by
  refine ⟨Nat.mod_lt a hb, by norm_num, by norm_num, ?_, ?_⟩
  · rintro ⟨f, hf⟩
    have h : ∀ n, f n + n ≤ f 0 := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        have := hf (Nat.lt_succ_self n)
        simp only [Nat.succ_eq_add_one] at this
        omega
    have := h (f 0 + 1)
    omega
  · obtain ⟨n, hn, -⟩ := algoritem_se_konca b a
    exact ⟨n, by rw [hn]⟩

example := konca_se 1071 462 (by norm_num)

/-! ## Razlaga 3: Evklidov algoritem -/

/-- Deljenje z ostankom: a = qb + r z 0 ≤ r < b; količnik in ostanek sta enolična (b > 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#deljenje-z-ostankom
besedilo: »Za naravni števili $a \geq b$ zapišemo $a = qb + r$, kjer je $q$ **količnik** in $r$ **ostanek**, $0 \leq r < b$.« -/
theorem deljenje_z_ostankom (a b : ℕ) (hb : 0 < b) :
    ∃! p : ℕ × ℕ, a = p.1 * b + p.2 ∧ 0 ≤ p.2 ∧ p.2 < b := by
  refine ⟨(a / b, a % b), ⟨(Nat.div_add_mod' a b).symm, Nat.zero_le _, Nat.mod_lt a hb⟩, ?_⟩
  rintro ⟨q, r⟩ ⟨h1, -, h2⟩
  simp only at h1 h2
  have h := (Nat.div_mod_unique (a := a) (c := r) (d := q) hb).2 ⟨by rw [h1]; ring, h2⟩
  rw [h.1, h.2]

example := deljenje_z_ostankom 1071 462 (by norm_num)

/-- Pri a = qb + r je D(a, b) = D(b, r).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#korak-ohranja-d
besedilo: »$$D(a, b) = D(b, r)$$« -/
theorem korak_ohranja_D (q b r : ℕ) : Nat.gcd (q * b + r) b = Nat.gcd b r := by
  rw [Nat.gcd_comm, mul_comm q b, Nat.gcd_mul_left_add_right]

/-- Ponavljanje (a, b) ↦ (b, r) se konča s parom (D(a, b), 0), pred njim pa drugi člen še ni bil 0: 0 se pojavi
prvič in člen tik pred njo, zadnji neničelni, je D(a, b). Če je že a mod b = 0, je D(a, b) = b.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#evklidov-algoritem
besedilo: »Par $(a, b)$ zamenjamo s parom $(b, r)$ in ponavljamo. **Zadnji neničelni ostanek** je $D(a, b)$. Če je že prvi ostanek $0$, je $D(a, b) = b$.« -/
theorem evklidov_algoritem (a b : ℕ) :
    (∃ n : ℕ, korak^[n] (a, b) = (Nat.gcd a b, 0) ∧ ∀ m < n, (korak^[m] (a, b)).2 ≠ 0) ∧
      (a % b = 0 → Nat.gcd a b = b) :=
  ⟨algoritem_se_konca b a, fun h => Nat.gcd_eq_right (Nat.dvd_of_mod_eq_zero h)⟩

example := (evklidov_algoritem 147 21).2 (by norm_num)

/-- Simulacija 55 × 34: osem korakov, količniki 1, 1, 1, 1, 1, 1, 1, 2, zadnji par (1, 0), D(55, 34) = 1.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#simulacija
besedilo: »skoraj vsi količniki so $1$, zato je takih korakov veliko, čeprav sta števili majhni.« -/
theorem simulacija :
    List.iterate korak (55, 34) 9 =
      [(55, 34), (34, 21), (21, 13), (13, 8), (8, 5), (5, 3), (3, 2), (2, 1), (1, 0)] ∧
      (List.iterate korak (55, 34) 8).map (fun p => p.1 / p.2) = [1, 1, 1, 1, 1, 1, 1, 2] ∧
      Nat.gcd 55 34 = 1 := by
  refine ⟨by decide, by decide, by norm_num⟩

/-! ## Razlaga 4: Bézoutova enakost -/

/-- Ostanek 21, izražen iz druge vrstice.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#nazaj-enaindvajset
besedilo: »$$21 = 462 - 3 \cdot 147$$« -/
theorem nazaj_enaindvajset : (21 : ℤ) = 462 - 3 * 147 := by norm_num

/-- Ostanek 147, izražen iz prve vrstice.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#nazaj-stosedeminstirideset
besedilo: »$$147 = 1071 - 2 \cdot 462$$« -/
theorem nazaj_stosedeminstirideset : (147 : ℤ) = 1071 - 2 * 462 := by norm_num

/-- Vstavljanje: 21 = 462 − 3(1071 − 2·462) = 7·462 − 3·1071.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#vstavljanje
besedilo: »$$21 = 462 - 3 \cdot (1071 - 2 \cdot 462) = 7 \cdot 462 - 3 \cdot 1071$$« -/
theorem vstavljanje :
    (21 : ℤ) = 462 - 3 * (1071 - 2 * 462) ∧ (462 : ℤ) - 3 * (1071 - 2 * 462) = 7 * 462 - 3 * 1071 := by
  norm_num

/-- 21 = 1071x + 462y pri x = −3, y = 7.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#koeficienta
besedilo: »Število $21$ smo zapisali kot $1071x + 462y$ s celima $x = -3$ in $y = 7$.« -/
theorem koeficienta : (1071 : ℤ) * (-3) + 462 * 7 = 21 := by norm_num

/-- Bézoutova enakost: za celi a, b obstajata celi x, y z ax + by = D(a, b).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#bezout
besedilo: »$$ax + by = D(a, b)$$« -/
theorem bezout (a b : ℤ) : ∃ x y : ℤ, a * x + b * y = Int.gcd a b :=
  ⟨Int.gcdA a b, Int.gcdB a b, (Int.gcd_eq_gcd_ab a b).symm⟩

/-- Premisli: 1071x + 462y je vedno deljivo z 21, zato 10 ne gre; 42 = 2·21 da x = −6, y = 14.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#deset-in-dvainstirideset
besedilo: »Za $10$ ne: po točki 1 je leva stran vedno deljiva z $21$, $10$ pa ni. Za $42$ da: enakost $1071 \cdot (-3) + 462 \cdot 7 = 21$ pomnožimo z $2$ in dobimo $x = -6$, $y = 14$.« -/
theorem deset_in_dvainstirideset :
    (∀ x y : ℤ, 21 ∣ 1071 * x + 462 * y) ∧ ¬ (21 : ℤ) ∣ 10 ∧ (¬ ∃ x y : ℤ, 1071 * x + 462 * y = 10) ∧
      (1071 : ℤ) * (-3) + 462 * 7 = 21 ∧ (-6 : ℤ) = 2 * (-3) ∧ (14 : ℤ) = 2 * 7 ∧
      (1071 : ℤ) * (-6) + 462 * 14 = 42 := by
  refine ⟨fun x y => ⟨51 * x + 22 * y, by ring⟩, by norm_num, ?_, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  rintro ⟨x, y, h⟩
  omega

/-! ## Razlaga 5: lastnosti -/

/-- Enačba ax + by = c je v celih številih rešljiva natanko tedaj, ko D(a, b) ∣ c.
pomozno -/
theorem resljivost (a b c : ℤ) : (∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c := by
  constructor
  · rintro ⟨x, y, rfl⟩
    exact (linearna_kombinacija (Int.gcd_dvd_left a b) (Int.gcd_dvd_right a b)).1 x y
  · rintro ⟨k, rfl⟩
    obtain ⟨x, y, h⟩ := bezout a b
    exact ⟨x * k, y * k, by rw [← h]; ring⟩

/-- Števila oblike ax + by so natanko večkratniki D(a, b); ax + by = c je rešljiva natanko tedaj, ko D(a, b) ∣ c.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#veckratniki
besedilo: »Celoštevilske linearne kombinacije števil $a$ in $b$ so natanko večkratniki števila $D(a, b)$. Enačba $ax + by = c$ ima cele rešitve natanko tedaj, ko $D(a, b) \mid c$.« -/
theorem veckratniki (a b : ℤ) :
    {c : ℤ | ∃ x y : ℤ, a * x + b * y = c} = {c : ℤ | ∃ k : ℤ, c = k * Int.gcd a b} ∧
      ∀ c : ℤ, (∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c := by
  refine ⟨?_, resljivost a b⟩
  ext c
  exact (resljivost a b c).trans dvd_iff_exists_eq_mul_left

/-- Vsak skupni delitelj deli D(a, b).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#skupni-delitelj-deli-d
besedilo: »Vsak skupni delitelj števil $a$ in $b$ deli $D(a, b)$.« -/
theorem skupni_delitelj_deli_D {a b d : ℤ} (ha : d ∣ a) (hb : d ∣ b) : d ∣ Int.gcd a b :=
  Int.dvd_coe_gcd ha hb

example := skupni_delitelj_deli_D (a := 1071) (b := 462) (d := 7) (by norm_num) (by norm_num)

/-- D(ka, kb) = k·D(a, b) za naravni k; a/D in b/D sta tuji (a, b celi, nista obe 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#skupni-faktor
besedilo: »Za naravni $k$ je $D(ka, kb) = k \cdot D(a, b)$. Števili $\frac{a}{D(a, b)}$ in $\frac{b}{D(a, b)}$ sta tuji.« -/
theorem skupni_faktor {a b : ℤ} (h : a ≠ 0 ∨ b ≠ 0) (k : ℕ) :
    Int.gcd (k * a) (k * b) = k * Int.gcd a b ∧ Int.gcd (a / Int.gcd a b) (b / Int.gcd a b) = 1 :=
  ⟨by rw [Int.gcd_mul_left, Int.natAbs_natCast], Int.gcd_div_gcd_div_gcd (Int.gcd_pos_iff.2 h)⟩

example := skupni_faktor (a := 18) (b := 24) (by norm_num) 5

/-- Evklidova lema z razlago: ax + by = 1 pomnožimo s c, c = acx + bcy, oba člena sta deljiva z a.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#evklidova-lema
besedilo: »če $a \mid bc$ in je $D(a, b) = 1$, potem $a \mid c$. Enakost $ax + by = 1$ pomnožimo s $c$: $c = acx + bcy$. Prvi člen je očitno deljiv z $a$, drugi pa zato, ker $a \mid bc$.« -/
theorem evklidova_lema {a b c : ℤ} (h : a ∣ b * c) (h1 : Int.gcd a b = 1) :
    a ∣ c ∧ ∃ x y : ℤ, a * x + b * y = 1 ∧ c = a * c * x + b * c * y ∧ a ∣ a * c * x ∧ a ∣ b * c * y := by
  obtain ⟨x, y, hxy⟩ := bezout a b
  rw [h1, Nat.cast_one] at hxy
  have hc : c = a * c * x + b * c * y := by linear_combination (-c) * hxy
  have h2 : a ∣ a * c * x := ⟨c * x, by ring⟩
  have h3 : a ∣ b * c * y := h.mul_right y
  exact ⟨by rw [hc]; exact dvd_add h2 h3, x, y, hxy, hc, h2, h3⟩

example := evklidova_lema (a := 4) (b := 9) (c := 8) (by norm_num) (by decide)

/-- D(a, b)·v(a, b) = a·b; od tod v = ab/D brez razcepa.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#d-krat-v
besedilo: »Za naravni $a$ in $b$ velja $D(a, b) \cdot v(a, b) = a \cdot b$. Tako dobimo $v$ brez razcepa.« -/
theorem D_krat_v (a b : ℕ) :
    Nat.gcd a b * Nat.lcm a b = a * b ∧ Nat.lcm a b = a * b / Nat.gcd a b := ⟨Nat.gcd_mul_lcm a b, rfl⟩

/-! ## Primer 1 -/

/-- Primer 1, formula; algoritem se ustavi pri prvem paru z drugim členom 0, ta je (D(a, b), 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-1-formula
besedilo: »$D(a, b) \cdot v(a, b) = a \cdot b$, $D$ pa z Evklidovim algoritmom.« -/
theorem primer1_formula (a b : ℕ) :
    Nat.gcd a b * Nat.lcm a b = a * b ∧
      ∃ n : ℕ, korak^[n] (a, b) = (Nat.gcd a b, 0) ∧ ∀ m < n, (korak^[m] (a, b)).2 ≠ 0 :=
  ⟨Nat.gcd_mul_lcm a b, algoritem_se_konca b a⟩

example := primer1_formula 18 24

/-- Primer 1, 1. korak.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-1-d
besedilo: »Evklidov algoritem: $24 = 1 \cdot 18 + 6$ in $18 = 3 \cdot 6 + 0$, zato je $D(18, 24) = 6$.« -/
theorem primer1_D : 24 = 1 * 18 + 6 ∧ 18 = 3 * 6 + 0 ∧ Nat.gcd 18 24 = 6 := by norm_num

/-- Primer 1, 2. korak: najmanjši skupni večkratnik 18 in 24 je 18·24/6 = 72.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-1-v
besedilo: »Skupne dobe so skupni večkratniki obeh razmikov. Najmanjši je $v(18, 24) = \dfrac{18 \cdot 24}{6} = 72$.« -/
theorem primer1_v :
    IsLeast {m : ℕ | 0 < m ∧ 18 ∣ m ∧ 24 ∣ m} (Nat.lcm 18 24) ∧ Nat.lcm 18 24 = 18 * 24 / 6 ∧
      18 * 24 / 6 = 72 :=
  ⟨(D_in_v (by norm_num) (by norm_num)).2.1, by norm_num, by norm_num⟩

/-- Primer 1, 3. korak: skupne dobe med 1 in 360 so 72, 144, 216, 288, 360, teh je 5 = 360/72.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-1-udarci
besedilo: »Skupni udarci so na dobah $72, 144, 216, 288, 360$. Teh je $\dfrac{360}{72} = 5$.« -/
theorem primer1_udarci :
    ((Finset.Icc 1 360).filter fun m => 18 ∣ m ∧ 24 ∣ m) = {72, 144, 216, 288, 360} ∧
      ((Finset.Icc 1 360).filter fun m => 18 ∣ m ∧ 24 ∣ m).card = 5 ∧ 360 / 72 = 5 := by
  have h : ((Finset.Icc 1 360).filter fun m => 18 ∣ m ∧ 24 ∣ m) = {72, 144, 216, 288, 360} := by
    ext m
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_insert, Finset.mem_singleton]
    omega
  exact ⟨h, by rw [h]; rfl, by norm_num⟩

/-- Primer 1, odgovor: prvič na dobi 72, v dobah od 1 do 360 petkrat.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-1
besedilo: »Odgovor: prvič spet udarita hkrati na dobi $72$, v dobah od $1$ do $360$ pa petkrat.« -/
theorem primer1 :
    IsLeast {m : ℕ | 0 < m ∧ 18 ∣ m ∧ 24 ∣ m} 72 ∧
      ((Finset.Icc 1 360).filter fun m => 18 ∣ m ∧ 24 ∣ m).card = 5 :=
  ⟨primer1_v.2.2 ▸ primer1_v.2.1 ▸ primer1_v.1, primer1_udarci.2.1⟩

/-! ## Primer 2 -/

/-- Primer 2, formula: a = qb + r (q količnik, r ostanek) in D(a, b) = D(b, r).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-formula
besedilo: »$a = qb + r$, $D(a, b) = D(b, r)$« -/
theorem primer2_formula (a b q r : ℕ) (h : a = q * b + r) : Nat.gcd a b = Nat.gcd b r := by
  rw [h, korak_ohranja_D]

example := primer2_formula 252 198 1 54 (by norm_num)

/-- Primer 2, 1. korak.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-prvi
besedilo: »$252 = 1 \cdot 198 + 54$« -/
theorem primer2_prvi : 252 = 1 * 198 + 54 ∧ 54 < 198 := by norm_num

/-- Primer 2, 2. korak.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-drugi
besedilo: »$198 = 3 \cdot 54 + 36$« -/
theorem primer2_drugi : 198 = 3 * 54 + 36 ∧ 36 < 54 := by norm_num

/-- Primer 2, 3. korak.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-tretji
besedilo: »$54 = 1 \cdot 36 + 18$« -/
theorem primer2_tretji : 54 = 1 * 36 + 18 ∧ 18 < 36 := by norm_num

/-- Primer 2, 4. korak: D(252, 198) = 18.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-d
besedilo: »$36 = 2 \cdot 18 + 0$, zato je $D(252, 198) = 18$ (zadnji neničelni ostanek).« -/
theorem primer2_D :
    36 = 2 * 18 + 0 ∧ Nat.gcd 252 198 = 18 ∧
      List.iterate korak (252, 198) 5 = [(252, 198), (198, 54), (54, 36), (36, 18), (18, 0)] :=
  ⟨by norm_num, by norm_num, by decide⟩

/-- Primer 2, 5. korak: 18 = 54 − 36, 36 = 198 − 3·54, 18 = 4·54 − 198.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-nazaj
besedilo: »Iz koraka 3: $18 = 54 - 36$. Iz koraka 2 vstavimo $36 = 198 - 3 \cdot 54$, da ostaneta le $54$ in $198$: $18 = 4 \cdot 54 - 198$.« -/
theorem primer2_nazaj :
    (18 : ℤ) = 54 - 36 ∧ (36 : ℤ) = 198 - 3 * 54 ∧ (54 : ℤ) - (198 - 3 * 54) = 4 * 54 - 198 ∧
      (18 : ℤ) = 4 * 54 - 198 := by norm_num

/-- Primer 2, 6. korak: 54 = 252 − 198, 18 = 4·252 − 5·198.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-koeficienta
besedilo: »Iz koraka 1 vstavimo $54 = 252 - 198$: $18 = 4 \cdot 252 - 5 \cdot 198$.« -/
theorem primer2_koeficienta :
    (54 : ℤ) = 252 - 198 ∧ 4 * ((252 : ℤ) - 198) - 198 = 4 * 252 - 5 * 198 ∧ (18 : ℤ) = 4 * 252 - 5 * 198 := by
  norm_num

/-- Primer 2, preizkus.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2-preizkus
besedilo: »Preizkus: $4 \cdot 252 - 5 \cdot 198 = 1008 - 990 = 18$.« -/
theorem primer2_preizkus : (4 : ℤ) * 252 - 5 * 198 = 1008 - 990 ∧ (1008 : ℤ) - 990 = 18 := by norm_num

/-- Primer 2, odgovor: D(252, 198) = 18 = 252·4 + 198·(−5).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-2
besedilo: »Odgovor: $D(252, 198) = 18$, na primer $x = 4$ in $y = -5$.« -/
theorem primer2 : Int.gcd 252 198 = 18 ∧ (252 : ℤ) * 4 + 198 * (-5) = Int.gcd 252 198 := by decide

/-! ## Primer 3 -/

/-- Primer 3, formula: če je (x₀, y₀) rešitev enačbe 7x + 12y = 100, so vse rešitve x = x₀ + 12t, y = y₀ − 7t.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3-formula
besedilo: »$7x + 12y = 100$; najprej Bézout za $7$ in $12$, nato vse rešitve $x = x_0 + 12t$, $y = y_0 - 7t$.« -/
theorem primer3_formula {x0 y0 : ℤ} (h0 : 7 * x0 + 12 * y0 = 100) (x y : ℤ) :
    7 * x + 12 * y = 100 ↔ ∃ t : ℤ, x = x0 + 12 * t ∧ y = y0 - 7 * t := by
  constructor
  · intro h
    exact ⟨(x - x0) / 12, by omega, by omega⟩
  · rintro ⟨t, rfl, rfl⟩
    linarith

example := primer3_formula (x0 := 4) (y0 := 6) (by norm_num) (-8) 13

/-- Primer 3, 1. korak: D(7, 12) = 1 ∣ 100, zato rešitve obstajajo.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3-d
besedilo: »Evklidov algoritem: $12 = 1 \cdot 7 + 5$, $7 = 1 \cdot 5 + 2$, $5 = 2 \cdot 2 + 1$. Torej $D(7, 12) = 1$ in $1 \mid 100$, zato rešitve obstajajo.« -/
theorem primer3_D :
    12 = 1 * 7 + 5 ∧ 7 = 1 * 5 + 2 ∧ 5 = 2 * 2 + 1 ∧ Int.gcd 7 12 = 1 ∧ (1 : ℤ) ∣ 100 ∧
      ∃ x y : ℤ, 7 * x + 12 * y = 100 :=
  ⟨by norm_num, by norm_num, by norm_num, by decide, one_dvd _, 4, 6, by norm_num⟩

/-- Primer 3, 2. korak.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3-nazaj
besedilo: »Nazaj: $1 = 5 - 2 \cdot 2 = 5 - 2 \cdot (7 - 5) = 3 \cdot 5 - 2 \cdot 7 = 3 \cdot (12 - 7) - 2 \cdot 7$, torej $7 \cdot (-5) + 12 \cdot 3 = 1$.« -/
theorem primer3_nazaj :
    (1 : ℤ) = 5 - 2 * 2 ∧ (5 : ℤ) - 2 * 2 = 5 - 2 * (7 - 5) ∧ (5 : ℤ) - 2 * (7 - 5) = 3 * 5 - 2 * 7 ∧
      (3 : ℤ) * 5 - 2 * 7 = 3 * (12 - 7) - 2 * 7 ∧ (7 : ℤ) * (-5) + 12 * 3 = 1 := by norm_num

/-- Primer 3, 3. korak: rešitev (−500, 300), x je negativen.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3-ena-resitev
besedilo: »Pomnožimo s $100$: $7 \cdot (-500) + 12 \cdot 300 = 100$. To je ena celoštevilska rešitev, a ni smiselna, ker je $x$ negativen.« -/
theorem primer3_ena_resitev :
    (100 : ℤ) * (-5) = -500 ∧ (100 : ℤ) * 3 = 300 ∧ (7 : ℤ) * (-500) + 12 * 300 = 100 ∧ (-500 : ℤ) < 0 := by
  norm_num

/-- Primer 3, 4. korak: vse rešitve so x = −500 + 12t, y = 300 − 7t; vsota se pri koraku ne spremeni; za vsako
rešitev je 7(x + 500) = 12(300 − y) in 12 ∣ x + 500.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3-vse-resitve
besedilo: »Če $x$ povečamo za $12$ in $y$ zmanjšamo za $7$, se vsota ne spremeni ($7 \cdot 12 = 12 \cdot 7$). Zato so rešitve tudi $x = -500 + 12t$, $y = 300 - 7t$ za vsak celi $t$. Drugih ni: če od $7x + 12y = 100$ odštejemo $7 \cdot (-500) + 12 \cdot 300 = 100$, dobimo $7(x + 500) = 12(300 - y)$; iz tega in $D(7, 12) = 1$ po Evklidovi lemi sledi $12 \mid x + 500$.« -/
theorem primer3_vse_resitve (x y : ℤ) :
    7 * (x + 12) + 12 * (y - 7) = 7 * x + 12 * y ∧ 7 * 12 = 12 * 7 ∧
      (7 * x + 12 * y = 100 ↔ ∃ t : ℤ, x = -500 + 12 * t ∧ y = 300 - 7 * t) ∧
      (7 * x + 12 * y = 100 ↔ 7 * (x + 500) = 12 * (300 - y)) ∧ Int.gcd 7 12 = 1 ∧
      ((∃ z : ℤ, 7 * (x + 500) = 12 * (300 - z)) ↔ 12 ∣ x + 500) := by
  refine ⟨by ring, by norm_num, primer3_formula (by norm_num) x y,
    ⟨fun h => by linarith, fun h => by linarith⟩, by decide, ⟨?_, ?_⟩⟩
  · rintro ⟨z, h⟩
    omega
  · rintro ⟨k, hk⟩
    exact ⟨300 - 7 * k, by rw [hk]; ring⟩

/-- Primer 3, 5. korak: x ≥ 0 pomeni t ≥ 500/12 ≈ 41,7, y ≥ 0 pomeni t ≤ 300/7 ≈ 42,9; edini celi t je 42.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3-parameter
besedilo: »Pogoja $x \geq 0$ in $y \geq 0$ dasta $t \geq \frac{500}{12} \approx 41{,}7$ in $t \leq \frac{300}{7} \approx 42{,}9$. Edini celi $t$ je $42$.« -/
theorem primer3_parameter :
    (∀ t : ℚ, (0 ≤ -500 + 12 * t ↔ 500 / 12 ≤ t) ∧ (0 ≤ 300 - 7 * t ↔ t ≤ 300 / 7)) ∧
      |(500 : ℚ) / 12 - 417 / 10| < 5 / 100 ∧ |(300 : ℚ) / 7 - 429 / 10| < 5 / 100 ∧
      ∀ t : ℤ, (0 ≤ -500 + 12 * t ∧ 0 ≤ 300 - 7 * t) ↔ t = 42 := by
  refine ⟨fun t => ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩,
    by norm_num [abs_lt], by norm_num [abs_lt], fun t => by omega⟩

/-- Primer 3, 6. korak.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3-preizkus
besedilo: »$x = -500 + 12 \cdot 42 = 4$ in $y = 300 - 7 \cdot 42 = 6$. Preizkus: $7 \cdot 4 + 12 \cdot 6 = 28 + 72 = 100$.« -/
theorem primer3_preizkus :
    (-500 : ℤ) + 12 * 42 = 4 ∧ (300 : ℤ) - 7 * 42 = 6 ∧ (7 : ℤ) * 4 + 12 * 6 = 28 + 72 ∧ (28 : ℤ) + 72 = 100 := by
  norm_num

/-- Primer 3, odgovor: edina nenegativna rešitev je x = 4, y = 6.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-3
besedilo: »Odgovor: skladatelj uporabi $4$ fraze po $7$ dob in $6$ fraz po $12$ dob; druge možnosti ni.« -/
theorem primer3 (x y : ℕ) : 7 * x + 12 * y = 100 ↔ x = 4 ∧ y = 6 := by omega

/-! ## Primer 4 -/

/-- Primer 4: 3(5n + 3) − 5(3n + 2) = −1, zato vsak skupni delitelj deli −1 in D(5n + 3, 3n + 2) = 1.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#primer-4
besedilo: »$3(5n + 3) - 5(3n + 2) = 15n + 9 - 15n - 10 = -1$. Torej $d \mid -1$, zato je $d = 1$. Števec in imenovalec sta tuja, ulomek je okrajšan.« -/
theorem primer4 (n : ℕ) :
    3 * (5 * (n : ℤ) + 3) - 5 * (3 * n + 2) = 15 * n + 9 - 15 * n - 10 ∧
      15 * (n : ℤ) + 9 - 15 * n - 10 = -1 ∧
      (∀ d : ℕ, (d ∣ 5 * n + 3 ∧ d ∣ 3 * n + 2) ↔ d = 1) ∧ Nat.gcd (5 * n + 3) (3 * n + 2) = 1 := by
  have h : ∀ d : ℕ, (d ∣ 5 * n + 3 ∧ d ∣ 3 * n + 2) → d = 1 := by
    rintro d ⟨h1, h2⟩
    have h3 : (d : ℤ) ∣ 5 * (n : ℤ) + 3 := by exact_mod_cast h1
    have h4 : (d : ℤ) ∣ 3 * (n : ℤ) + 2 := by exact_mod_cast h2
    have h5 : (d : ℤ) ∣ -1 := by
      have := dvd_sub (h3.mul_left 3) (h4.mul_left 5)
      rwa [show 3 * (5 * (n : ℤ) + 3) - 5 * (3 * n + 2) = -1 by ring] at this
    have h6 : (d : ℤ) ∣ 1 := (dvd_neg.1 h5)
    exact Nat.dvd_one.1 (by exact_mod_cast h6)
  refine ⟨by ring, by ring, fun d => ⟨h d, fun hd => by subst hd; exact ⟨one_dvd _, one_dvd _⟩⟩, ?_⟩
  exact h _ ⟨Nat.gcd_dvd_left _ _, Nat.gcd_dvd_right _ _⟩

/-! ## Pogoste napake -/

/-- 147 = 7·21 + 0: D(147, 21) = 21 (zadnji neničelni ostanek), ne 0 in ne 7.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#napaka-zadnji-ostanek
besedilo: »Ostanek $0$ samo pove, da se je algoritem končal. $D$ je zadnji **neničelni** ostanek, tukaj $21$.« -/
theorem napaka_zadnji_ostanek :
    147 = 7 * 21 + 0 ∧ List.iterate korak (1071, 462) 4 = [(1071, 462), (462, 147), (147, 21), (21, 0)] ∧
      Nat.gcd 1071 462 = 21 ∧ Nat.gcd 147 21 ≠ 0 ∧ Nat.gcd 147 21 ≠ 7 :=
  ⟨by norm_num, by decide, by norm_num, by norm_num, by norm_num⟩

/-- Koeficienta nista enolična: 7(−5 + 12t) + 12(3 − 7t) = 1 za vsak t. Za naravna a, b > 0 je pri pozitivnih x, y
ax + by ≥ a + b > D(a, b), zato je pri ax + by = D(a, b) vsaj en koeficient ≤ 0.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#napaka-koeficienta
besedilo: »Iz $7 \cdot (-5) + 12 \cdot 3 = 1$ dobimo neskončno parov: $x$ povečamo za $12$, $y$ zmanjšamo za $7$. Pri naravnih $a$ in $b$ je vsaj en koeficient negativen ali $0$, sicer bi bilo $ax + by \geq a + b > D(a, b)$.« -/
theorem napaka_koeficienta {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    (7 : ℤ) * (-5) + 12 * 3 = 1 ∧ (∀ t : ℤ, 7 * (-5 + 12 * t) + 12 * (3 - 7 * t) = 1) ∧
      {p : ℤ × ℤ | 7 * p.1 + 12 * p.2 = 1}.Infinite ∧
      (∀ x y : ℤ, 0 < x → 0 < y → (a : ℤ) + b ≤ a * x + b * y) ∧ Nat.gcd a b < a + b ∧
      ∀ x y : ℤ, a * x + b * y = Nat.gcd a b → x ≤ 0 ∨ y ≤ 0 := by
  have ha' : (0 : ℤ) < a := by exact_mod_cast ha
  have hb' : (0 : ℤ) < b := by exact_mod_cast hb
  have h1 : ∀ x y : ℤ, 0 < x → 0 < y → (a : ℤ) + b ≤ a * x + b * y := by
    intro x y hx hy
    nlinarith
  have h2 : Nat.gcd a b < a + b := by
    have := Nat.le_of_dvd ha (Nat.gcd_dvd_left a b)
    omega
  refine ⟨by norm_num, fun t => by ring, ?_, h1, h2, ?_⟩
  · refine Set.infinite_of_injective_forall_mem (f := fun t : ℤ => (-5 + 12 * t, 3 - 7 * t)) ?_ ?_
    · intro s t h
      have := congrArg Prod.fst h
      simp only at this
      omega
    · intro t
      change 7 * (-5 + 12 * t) + 12 * (3 - 7 * t) = 1
      ring
  · intro x y h
    by_contra hc
    push Not at hc
    have h3 := h1 x y hc.1 hc.2
    rw [h] at h3
    omega

example := (napaka_koeficienta (a := 7) (b := 12) (by norm_num) (by norm_num)).2.2.2.1 1 1 (by norm_num)
  (by norm_num)

/-- »d ∣ ab ⇒ d ∣ a ali d ∣ b« velja (pri d ≥ 2) natanko za praštevila; 6 ∣ 4·9, 6 ∤ 4, 6 ∤ 9; pravilna je
Evklidova lema z D(d, a) = 1.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#napaka-sestavljen-delitelj
besedilo: »Med števili $d > 1$ to vedno velja le za praštevila. Protiprimer: $6 \mid 4 \cdot 9$, a $6 \nmid 4$ in $6 \nmid 9$. Pravilno: Evklidova lema zahteva $D(d, a) = 1$.« -/
theorem napaka_sestavljen_delitelj {d : ℕ} (hd : 2 ≤ d) :
    ((∀ a b : ℕ, d ∣ a * b → d ∣ a ∨ d ∣ b) ↔ d.Prime) ∧ 6 ∣ 4 * 9 ∧ ¬ 6 ∣ 4 ∧ ¬ 6 ∣ 9 ∧
      ∀ a b : ℕ, Nat.gcd d a = 1 → d ∣ a * b → d ∣ b := by
  refine ⟨⟨fun h => Nat.prime_iff.2 ⟨by omega, ?_, h⟩, fun h a b => (Nat.Prime.dvd_mul h).1⟩, by norm_num,
    by norm_num, by norm_num, fun a b h1 h2 => Nat.Coprime.dvd_of_dvd_mul_left h1 h2⟩
  rw [Nat.isUnit_iff]
  omega

example := (napaka_sestavljen_delitelj (d := 5) (by norm_num)).2.2.2.2 4 10 (by norm_num) (by norm_num)

/-- 2, 4, 6: D = 2, v = 12, D·v = 24, produkt je 48; za dve števili zveza velja vedno.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#napaka-tri-stevila
besedilo: »Za $2$, $4$, $6$ je $D = 2$ in $v = 12$, torej $D \cdot v = 24$, produkt pa je $48$. V splošnem velja zveza le za dve števili.« -/
theorem napaka_tri_stevila :
    Nat.gcd (Nat.gcd 2 4) 6 = 2 ∧ Nat.lcm (Nat.lcm 2 4) 6 = 12 ∧ 2 * 12 = 24 ∧ 2 * 4 * 6 = 48 ∧
      ∀ a b : ℕ, Nat.gcd a b * Nat.lcm a b = a * b :=
  ⟨by norm_num, by decide, by norm_num, by norm_num, Nat.gcd_mul_lcm⟩

/-- 6x + 9y = 10: leva stran je deljiva s 3, desna ne; splošno je treba preveriti D(a, b) ∣ c.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#napaka-nima-resitev
besedilo: »Pri $6x + 9y = 10$ je leva stran vedno deljiva s $3$, desna pa ne. Najprej preveri, ali $D(a, b) \mid c$.« -/
theorem napaka_nima_resitev :
    (∀ x y : ℤ, 3 ∣ 6 * x + 9 * y) ∧ ¬ (3 : ℤ) ∣ 10 ∧ (¬ ∃ x y : ℤ, 6 * x + 9 * y = 10) ∧
      ∀ a b c : ℤ, (∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c := by
  refine ⟨fun x y => ⟨2 * x + 3 * y, by ring⟩, by norm_num, ?_, resljivost⟩
  rintro ⟨x, y, h⟩
  omega

/-! ## Vse rešitve in povzetek -/

/-- Vse rešitve: če je (x₀, y₀) rešitev enačbe ax + by = c in d = D(a, b) ≠ 0, so rešitve natanko
x = x₀ + (b/d)t, y = y₀ − (a/d)t.
pomozno -/
theorem vse {a b c x0 y0 : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (h0 : a * x0 + b * y0 = c) (x y : ℤ) :
    a * x + b * y = c ↔ ∃ t : ℤ, x = x0 + b / Int.gcd a b * t ∧ y = y0 - a / Int.gcd a b * t := by
  have hd : 0 < Int.gcd a b := Int.gcd_pos_iff.2 hab
  have hd' : (Int.gcd a b : ℤ) ≠ 0 := by exact_mod_cast hd.ne'
  have ha := Int.mul_ediv_cancel' (Int.gcd_dvd_left a b)
  have hb := Int.mul_ediv_cancel' (Int.gcd_dvd_right a b)
  have hg := Int.gcd_div_gcd_div_gcd hd
  generalize a / (Int.gcd a b : ℤ) = a' at ha hg ⊢
  generalize b / (Int.gcd a b : ℤ) = b' at hb hg ⊢
  generalize (Int.gcd a b : ℤ) = d at ha hb hd'
  subst ha hb
  obtain ⟨u, v, huv⟩ := bezout a' b'
  rw [hg, Nat.cast_one] at huv
  constructor
  · intro h
    have h1 : a' * (x - x0) + b' * (y - y0) = 0 := by
      have h2 : d * (a' * (x - x0) + b' * (y - y0)) = 0 := by linear_combination h - h0
      exact (mul_eq_zero.1 h2).resolve_left hd'
    refine ⟨v * (x - x0) - u * (y - y0), ?_, ?_⟩
    · linear_combination (-(x - x0)) * huv + u * h1
    · linear_combination (-(y - y0)) * huv + v * h1
  · rintro ⟨t, rfl, rfl⟩
    linear_combination h0

/-- Povzetek: a ∣ b pomeni b = ka; če d deli a in b, deli vsak ax + by.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#povzetek-deljivost
besedilo: »$a \mid b$ pomeni $b = ka$ za celi $k$. Če $d$ deli $a$ in $b$, deli tudi vsako $ax + by$.« -/
theorem povzetek_deljivost {a b d : ℤ} (ha : d ∣ a) (hb : d ∣ b) :
    (∀ m n : ℤ, m ∣ n ↔ ∃ k : ℤ, n = k * m) ∧ ∀ x y : ℤ, d ∣ a * x + b * y :=
  ⟨deli.1, (linearna_kombinacija ha hb).1⟩

example := povzetek_deljivost (a := 6) (b := 9) (d := 3) (by norm_num) (by norm_num)

/-- Povzetek: a = qb + r, D(a, b) = D(b, r); algoritem se konča s parom (D(a, b), 0), prvim z drugim členom 0; če je
že prvi ostanek 0, je D(a, b) = b.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#povzetek-algoritem
besedilo: »Evklidov algoritem: $a = qb + r$, $D(a, b) = D(b, r)$; zadnji neničelni ostanek je $D(a, b)$ (če je že prvi ostanek $0$, je $D(a, b) = b$).« -/
theorem povzetek_algoritem (a b : ℕ) :
    a = a / b * b + a % b ∧ Nat.gcd a b = Nat.gcd b (a % b) ∧
      (∃ n : ℕ, korak^[n] (a, b) = (Nat.gcd a b, 0) ∧ ∀ m < n, (korak^[m] (a, b)).2 ≠ 0) ∧
      (a % b = 0 → Nat.gcd a b = b) :=
  ⟨(Nat.div_add_mod' a b).symm, by rw [Nat.gcd_comm, Nat.gcd_rec, Nat.gcd_comm], evklidov_algoritem a b⟩

example := (povzetek_algoritem 147 21).2.2.2 (by norm_num)

/-- Povzetek: Bézout.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#povzetek-bezout
besedilo: »Bézout: obstajata celi $x$, $y$ z $ax + by = D(a, b)$« -/
theorem povzetek_bezout (a b : ℤ) : ∃ x y : ℤ, a * x + b * y = Int.gcd a b := bezout a b

/-- Povzetek: rešljivost in vse rešitve enačbe ax + by = c (a, b nista obe 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#povzetek-vse-resitve
besedilo: »$ax + by = c$ ima cele rešitve natanko tedaj, ko $D(a, b) \mid c$; vse rešitve: $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$, kjer je $d = D(a, b)$.« -/
theorem povzetek_vse_resitve {a b c x0 y0 : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (h0 : a * x0 + b * y0 = c) :
    (∀ e : ℤ, (∃ x y : ℤ, a * x + b * y = e) ↔ (Int.gcd a b : ℤ) ∣ e) ∧
      ∀ x y : ℤ, a * x + b * y = c ↔
        ∃ t : ℤ, x = x0 + b / Int.gcd a b * t ∧ y = y0 - a / Int.gcd a b * t :=
  ⟨resljivost a b, vse hab h0⟩

example := povzetek_vse_resitve (a := 6) (b := 9) (c := 21) (x0 := 2) (y0 := 1) (by norm_num) (by norm_num)

/-- Povzetek: Evklidova lema in D·v = a·b.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#povzetek-lema
besedilo: »Evklidova lema: $a \mid bc$ in $D(a, b) = 1$ da $a \mid c$. Za dve naravni števili $D \cdot v = a \cdot b$.« -/
theorem povzetek_lema {a b c : ℤ} (h : a ∣ b * c) (h1 : Int.gcd a b = 1) :
    a ∣ c ∧ ∀ m n : ℕ, Nat.gcd m n * Nat.lcm m n = m * n := ⟨(evklidova_lema h h1).1, Nat.gcd_mul_lcm⟩

example := povzetek_lema (a := 4) (b := 9) (c := 8) (by norm_num) (by decide)

/-! ## Z analogijo -/

/-- 7·7 − 12·4 = 1, D(7, 12) = 1; s kvintami in oktavami dosežemo vsak premik n.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kvinte
besedilo: »Lahko: $7$ kvint gor in $4$ oktave dol da $7 \cdot 7 - 12 \cdot 4 = 1$ polton. To je Bézoutova enakost za $7$ in $12$, ker je $D(7, 12) = 1$. S kvintami in oktavami dosežeš vsak ton.« -/
theorem kvinte :
    (7 : ℤ) * 7 - 12 * 4 = 1 ∧ Int.gcd 7 12 = 1 ∧ ∀ n : ℤ, ∃ x y : ℤ, 7 * x + 12 * y = n :=
  ⟨by norm_num, by decide, fun n => ⟨7 * n, -4 * n, by ring⟩⟩

/-- Premiki 4x + 12y so natanko večkratniki D(4, 12) = 4; v oktavi (12) dosežemo le ostanke 0, 4, 8 (C, E, Gis).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#terce
besedilo: »Če bi smel premikati le za veliko terco ($4$ poltone) in oktavo, bi dosegel le premike $4x + 12y$, torej samo večkratnike $D(4, 12) = 4$. Od tona C prideš le do E, Gis in spet C.« -/
theorem terce :
    (∀ n : ℤ, (∃ x y : ℤ, 4 * x + 12 * y = n) ↔ 4 ∣ n) ∧ Int.gcd 4 12 = 4 ∧
      {r : ℤ | ∃ x y : ℤ, (4 * x + 12 * y) % 12 = r} = {0, 4, 8} := by
  refine ⟨fun n => resljivost 4 12 n, by decide, ?_⟩
  ext r
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨x, y, rfl⟩
    omega
  · rintro (rfl | rfl | rfl)
    · exact ⟨0, 0, by norm_num⟩
    · exact ⟨1, 0, by norm_num⟩
    · exact ⟨2, 0, by norm_num⟩

/-! ## Bolj natančno -/

/-- Množica S pozitivnih števil ax + by vsebuje |a| ali |b| in ima najmanjši element s = ax₀ + by₀ (a, b nista
obe 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#dokaz-najmanjsi-element
besedilo: »Naj bo $S$ množica vseh pozitivnih števil oblike $ax + by$ s celima $x$, $y$. Ni prazna (vsebuje $|a|$ ali $|b|$), zato ima najmanjši element $s = ax_0 + by_0$.« -/
theorem dokaz_najmanjsi_element {a b : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) :
    (|a| ∈ S a b ∨ |b| ∈ S a b) ∧ ∃ s x0 y0 : ℤ, IsLeast (S a b) s ∧ s = a * x0 + b * y0 := by
  constructor
  · rcases hab with h | h
    · refine Or.inl ⟨abs_pos.2 h, ?_⟩
      rcases abs_choice a with h1 | h1
      · exact ⟨1, 0, by rw [h1]; ring⟩
      · exact ⟨-1, 0, by rw [h1]; ring⟩
    · refine Or.inr ⟨abs_pos.2 h, ?_⟩
      rcases abs_choice b with h1 | h1
      · exact ⟨0, 1, by rw [h1]; ring⟩
      · exact ⟨0, -1, by rw [h1]; ring⟩
  · obtain ⟨x, y, h⟩ := bezout a b
    have hd : (0 : ℤ) < Int.gcd a b := by exact_mod_cast Int.gcd_pos_iff.2 hab
    refine ⟨Int.gcd a b, x, y, ⟨⟨hd, x, y, h.symm⟩, ?_⟩, h.symm⟩
    rintro s ⟨hs, u, v, rfl⟩
    exact Int.le_of_dvd hs ((resljivost a b _).1 ⟨u, v, rfl⟩)

example := dokaz_najmanjsi_element (a := 6) (b := 9) (by norm_num)

/-- Deljenje a = qs + r: r = a(1 − qx₀) + b(−qy₀); ker je s najmanjši v S, je r = 0, torej s ∣ a.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#dokaz-ostanek
besedilo: »Potem je $r = a(1 - qx_0) + b(-qy_0)$ spet oblike $ax + by$. Če bi bil $r > 0$, bi bil v $S$ in manjši od $s$, kar ni mogoče. Torej $r = 0$ in $s \mid a$.« -/
theorem dokaz_ostanek {a b s x0 y0 q r : ℤ} (hs : IsLeast (S a b) s) (h0 : s = a * x0 + b * y0)
    (ha : a = q * s + r) (hr0 : 0 ≤ r) (hr : r < s) :
    r = a * (1 - q * x0) + b * (-(q * y0)) ∧ r = 0 ∧ s ∣ a := by
  have h1 : r = a * (1 - q * x0) + b * (-(q * y0)) := by linear_combination (-1 : ℤ) * ha + (-q) * h0
  have h2 : r = 0 := by
    by_contra hc
    have := hs.2 (show r ∈ S a b from ⟨by omega, _, _, h1⟩)
    omega
  exact ⟨h1, h2, ⟨q, by rw [ha, h2]; ring⟩⟩

/-- Najmanjši element množice S za a = 6, b = 9 je 3.
pomozno -/
theorem najmanjsi_tri : IsLeast (S 6 9) 3 := by
  refine ⟨⟨by norm_num, -1, 1, by norm_num⟩, ?_⟩
  rintro s ⟨h, x, y, rfl⟩
  omega

example := dokaz_ostanek (a := 6) (b := 9) (s := 3) (x0 := -1) (y0 := 1) (q := 2) (r := 0)
  najmanjsi_tri (by norm_num) (by norm_num) le_rfl (by norm_num)

/-- S je simetrična v a in b (zato »enako« za b).
pomozno -/
theorem S_simetricna (a b : ℤ) : S a b = S b a := by
  ext s
  constructor
  · rintro ⟨h, x, y, hs⟩
    exact ⟨h, y, x, by rw [hs]; ring⟩
  · rintro ⟨h, x, y, hs⟩
    exact ⟨h, y, x, by rw [hs]; ring⟩

/-- Najmanjši element s množice S deli a in b, je ≤ D(a, b), D(a, b) deli s in je ≤ s, torej s = D(a, b).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#dokaz-sklep
besedilo: »Število $s$ je skupni delitelj, zato $s \leq D(a, b)$. Ker $D(a, b)$ deli $a$ in $b$, deli tudi $s$, zato $D(a, b) \leq s$. Sledi $s = D(a, b)$.« -/
theorem dokaz_sklep {a b s : ℤ} (hs : IsLeast (S a b) s) :
    (s ∣ a ∧ s ∣ b) ∧ s ≤ Int.gcd a b ∧ (Int.gcd a b : ℤ) ∣ s ∧ (Int.gcd a b : ℤ) ≤ s ∧ s = Int.gcd a b := by
  obtain ⟨hpos, x0, y0, h0⟩ := hs.1
  have ha : s ∣ a := (dokaz_ostanek (q := a / s) (r := a % s) hs h0 (Int.ediv_mul_add_emod a s).symm
    (Int.emod_nonneg a hpos.ne') (Int.emod_lt_of_pos a hpos)).2.2
  have hb : s ∣ b := by
    rw [S_simetricna] at hs
    exact (dokaz_ostanek (q := b / s) (r := b % s) hs (h0.trans (add_comm _ _))
      (Int.ediv_mul_add_emod b s).symm (Int.emod_nonneg b hpos.ne') (Int.emod_lt_of_pos b hpos)).2.2
  have h1 : (Int.gcd a b : ℤ) ∣ s := (resljivost a b s).1 ⟨x0, y0, h0.symm⟩
  have h2 : (Int.gcd a b : ℤ) ≤ s := Int.le_of_dvd hpos h1
  have h3 : s ∣ Int.gcd a b := Int.dvd_coe_gcd ha hb
  have hg : (0 : ℤ) < Int.gcd a b := by
    rcases (Int.natCast_nonneg (Int.gcd a b)).lt_or_eq with h | h
    · exact h
    · rw [← h, zero_dvd_iff] at h1
      omega
  have h4 : s ≤ Int.gcd a b := Int.le_of_dvd hg h3
  exact ⟨⟨ha, hb⟩, h4, h1, h2, le_antisymm h4 h2⟩

example := dokaz_sklep (a := 6) (b := 9) (s := 3) najmanjsi_tri

/-- Vse rešitve: razlika dveh rešitev da a(x − x₀) = −b(y − y₀); a/d in b/d sta tuji, b/d ∣ x − x₀; rešitve so
natanko x = x₀ + (b/d)t, y = y₀ − (a/d)t (d = D(a, b), a in b nista obe 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#dokaz-vse-resitve
besedilo: »Naj bo $d = D(a, b)$ in $(x_0, y_0)$ ena rešitev enačbe $ax + by = c$. Če je $(x, y)$ druga, odštejemo: $a(x - x_0) = -b(y - y_0)$. Delimo z $d$; števili $\frac{a}{d}$ in $\frac{b}{d}$ sta tuji, zato po Evklidovi lemi $\frac{b}{d} \mid x - x_0$. Dobimo natanko rešitve $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$.« -/
theorem dokaz_vse_resitve {a b c x0 y0 x y : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (h0 : a * x0 + b * y0 = c)
    (h : a * x + b * y = c) :
    a * (x - x0) = -b * (y - y0) ∧ Int.gcd (a / Int.gcd a b) (b / Int.gcd a b) = 1 ∧
      b / Int.gcd a b ∣ x - x0 ∧
      ∀ u v : ℤ, a * u + b * v = c ↔
        ∃ t : ℤ, u = x0 + b / Int.gcd a b * t ∧ v = y0 - a / Int.gcd a b * t := by
  obtain ⟨t, h1, -⟩ := (vse hab h0 x y).1 h
  exact ⟨by linear_combination h - h0, Int.gcd_div_gcd_div_gcd (Int.gcd_pos_iff.2 hab),
    ⟨t, by rw [h1]; ring⟩, vse hab h0⟩

example := dokaz_vse_resitve (a := 6) (b := 9) (c := 21) (x0 := 2) (y0 := 1) (x := 5) (y := -1) (by norm_num)
  (by norm_num) (by norm_num)

/-- Tri števila: D(D(a, b), c) ima za delitelje natanko skupne delitelje a, b, c; Bézoutova enakost
ax + by + cz = D(a, b, c).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#vec-stevil
besedilo: »$D(a, b, c) = D(D(a, b), c)$; Bézoutova enakost velja tudi za tri števila: $ax + by + cz = D(a, b, c)$.« -/
theorem vec_stevil (a b c : ℤ) :
    (∀ d : ℤ, d ∣ Int.gcd (Int.gcd a b) c ↔ d ∣ a ∧ d ∣ b ∧ d ∣ c) ∧
      ∃ x y z : ℤ, a * x + b * y + c * z = Int.gcd (Int.gcd a b) c := by
  constructor
  · intro d
    rw [Int.dvd_coe_gcd_iff, Int.dvd_coe_gcd_iff, and_assoc]
  · obtain ⟨x, y, h1⟩ := bezout a b
    obtain ⟨u, z, h2⟩ := bezout (Int.gcd a b) c
    exact ⟨x * u, y * u, z, by rw [← h2, ← h1]; ring⟩

/-! ## Preveri se -/

/-- Kviz 1: v(4, 9) = 4·9/1 = 36; splošno v(a, b) ≤ ab, enakost velja natanko za tuji števili (a, b > 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-1-najkasneje
besedilo: »Ujameta se, po $v(4, 9) = \frac{4 \cdot 9}{1} = 36$ dobah. Tujost pove le, da je to najkasneje mogoče.« -/
theorem kviz1_najkasneje {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    Nat.lcm 4 9 = 4 * 9 / 1 ∧ 4 * 9 / 1 = 36 ∧ Nat.lcm a b ≤ a * b ∧
      (Nat.lcm a b = a * b ↔ Nat.gcd a b = 1) := by
  have h := Nat.gcd_mul_lcm a b
  have hl := Nat.lcm_pos ha hb
  have hg : 0 < Nat.gcd a b := Nat.gcd_pos_of_pos_left b ha
  refine ⟨by decide, by norm_num, by nlinarith, ⟨fun h1 => ?_, fun h1 => by rwa [h1, one_mul] at h⟩⟩
  rw [h1] at h hl
  nlinarith

example := kviz1_najkasneje (a := 4) (b := 9) (by norm_num) (by norm_num)

/-- Kviz 1: 4 in 9 nista praštevili, edini skupni delitelj je 1.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-1-prastevili
besedilo: »Nobeno od njiju ni praštevilo. Tuji sta, ker nimata skupnega delitelja, večjega od $1$.« -/
theorem kviz1_prastevili :
    ¬ Nat.Prime 4 ∧ ¬ Nat.Prime 9 ∧ ¬ ∃ d : ℕ, 1 < d ∧ d ∣ 4 ∧ d ∣ 9 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rintro ⟨d, h1, h2, h3⟩
  have h4 := Nat.dvd_gcd h2 h3
  norm_num at h4
  omega

/-- Kviz 1, razlaga: D(4, 9) = 1, v(4, 9) = 36.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-1
besedilo: »$D(4, 9) = 1$, zato je $v(4, 9) = 4 \cdot 9 = 36$: ritma se ujameta šele po zmnožku obeh dolžin.« -/
theorem kviz1 :
    Nat.gcd 4 9 = 1 ∧ Nat.lcm 4 9 = 4 * 9 ∧ 4 * 9 = 36 ∧ IsLeast {m : ℕ | 0 < m ∧ 4 ∣ m ∧ 9 ∣ m} 36 := by
  refine ⟨by norm_num, by decide, by norm_num, by norm_num, ?_⟩
  rintro m ⟨h1, h2, h3⟩
  omega

/-- Kviz 3: 5a in 5b imata skupni delitelj 5d, ki je večji od d = D(a, b) (a, b nista obe 0).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-3-petkrat
besedilo: »Novi števili imata skupni delitelj $5d$, ki je večji od $d$. Največji skupni delitelj se poveča.« -/
theorem kviz3_petkrat {a b : ℕ} (h : a ≠ 0 ∨ b ≠ 0) :
    5 * Nat.gcd a b ∣ 5 * a ∧ 5 * Nat.gcd a b ∣ 5 * b ∧ Nat.gcd a b < 5 * Nat.gcd a b ∧
      Nat.gcd a b < Nat.gcd (5 * a) (5 * b) := by
  have hg : 0 < Nat.gcd a b := Nat.pos_of_ne_zero fun h0 => by
    rw [Nat.gcd_eq_zero_iff] at h0
    omega
  exact ⟨Nat.mul_dvd_mul_left 5 (Nat.gcd_dvd_left a b), Nat.mul_dvd_mul_left 5 (Nat.gcd_dvd_right a b),
    by omega, by rw [Nat.gcd_mul_left]; omega⟩

example := kviz3_petkrat (a := 18) (b := 24) (by norm_num)

/-- Kviz 3, razlaga: D(5a, 5b) = 5·D(a, b); vsi pari Evklidovega algoritma se pomnožijo s 5.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-3
besedilo: »$D(5a, 5b) = 5 \cdot D(a, b)$: vsi ostanki v Evklidovem algoritmu se pomnožijo s $5$, tudi zadnji neničelni.« -/
theorem kviz3 (a b : ℕ) :
    Nat.gcd (5 * a) (5 * b) = 5 * Nat.gcd a b ∧
      ∀ n : ℕ, korak^[n] (5 * a, 5 * b) = (5 * (korak^[n] (a, b)).1, 5 * (korak^[n] (a, b)).2) := by
  refine ⟨Nat.gcd_mul_left 5 a b, fun n => ?_⟩
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']
    simp only [korak, Nat.mul_mod_mul_left]

/-- Kviz 4: 10 = 2·4 + 2, ostane trak širine 2 (neničelni ostanek).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-4-prvi-kvadrati
besedilo: »To je stranica prvih kvadratov ($10 = 2 \cdot 4 + 2$). Algoritem se tam še ne konča, ker ostane trak širine $2$.« -/
theorem kviz4_prvi_kvadrati : 10 = 2 * 4 + 2 ∧ 10 % 4 = 2 ∧ 10 % 4 ≠ 0 := by norm_num

/-- Kviz 4, razlaga: D(10, 4) = 2; pravokotnik 10 × 4 pokrijejo dva kvadrata 4 × 4 in dva 2 × 2.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-4
besedilo: »$10 = 2 \cdot 4 + 2$, $4 = 2 \cdot 2 + 0$. Najmanjši kvadrati imajo stranico $2$, zato je $D(10, 4) = 2$.« -/
theorem kviz4 :
    10 = 2 * 4 + 2 ∧ 4 = 2 * 2 + 0 ∧ Nat.gcd 10 4 = 2 ∧ 10 * 4 = 2 * 4 ^ 2 + 2 * 2 ^ 2 := by norm_num

/-- Kviz 5: 10080 = 84·120; števili nista tuji, D(84, 120) = 12, zato 10080 ni v(84, 120).
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-5-zmnozek
besedilo: »To je zmnožek $84 \cdot 120$. Ker števili nista tuji, ga moraš deliti z $D(84, 120) = 12$.« -/
theorem kviz5_zmnozek :
    84 * 120 = 10080 ∧ Nat.gcd 84 120 = 12 ∧ ¬ Nat.Coprime 84 120 ∧ Nat.lcm 84 120 = 84 * 120 / 12 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by decide⟩

/-- Kviz 5, razlaga: 120 = 1·84 + 36, 84 = 2·36 + 12, 36 = 3·12, D = 12, v = 84·120/12 = 840.
trditev: MAT-TEK-SS/deljivost-d-in-v-evklidov-algoritem#kviz-5
besedilo: »$120 = 1 \cdot 84 + 36$, $84 = 2 \cdot 36 + 12$, $36 = 3 \cdot 12$, zato je $D = 12$ in $v = \frac{84 \cdot 120}{12} = 840$.« -/
theorem kviz5 :
    120 = 1 * 84 + 36 ∧ 84 = 2 * 36 + 12 ∧ 36 = 3 * 12 ∧ Nat.gcd 84 120 = 12 ∧
      Nat.lcm 84 120 = 84 * 120 / 12 ∧ 84 * 120 / 12 = 840 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by decide, by norm_num⟩

end Evklid.Lekcije.MAT_TEK_SS.DeljivostDInVEvklidovAlgoritem
