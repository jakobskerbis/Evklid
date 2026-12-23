/-
vir: content/lessons/MAT-TEK-SS/kongruence.md
sha256: 2d2a04f66ef3672bac0f9e15b63918f509d513044b7bb9d16f1c71e3a474588d
Model: kongruenca a ≡ b (mod m) je `a ≡ b [ZMOD m]` v celih številih (enak evklidski ostanek `a % m`), modul m > 0;
D(a, b) = `Int.gcd a b`. Kvadratni ostanki po modulu m so množica `KO m` vseh ostankov x² % m za cele x. Dan v
tednu je ostanek pri deljenju s 7, šteto od ponedeljka (0 = ponedeljek, 2 = sreda). Točke simulacije so ostanki
v `ZMod m`, obiskane točke so množica vseh a + n·b, število obiskanih točk je `Set.ncard`. Enota € je izpuščena.
Ni v Leanu: zgodbe (blagajna, bankovci in kovanci, ura) kot besedilo; risba in simulacija (število obiskanih točk
je dokazano splošno); vprašanja in ponujeni odgovori kviza; tabela simbolov; navodila (»preden pogledaš rešitev«).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.Kongruence

/-- Kvadratni ostanki po modulu m: ostanki, ki jih dajo kvadrati celih števil. -/
def KO (m : ℤ) : Set ℤ := {r | ∃ x : ℤ, x ^ 2 % m = r}

/-! ## Zakaj se tega učimo -/

/-- Blagajna: zadnja števka vsote je odvisna le od zadnjih števk (splošno za tri seštevance);
7 + 8 + 9 = 24 in 17 + 28 + 39 = 84 se oba končata s 4.
trditev: MAT-TEK-SS/kongruence#blagajna
besedilo: »Sešteje le zadnje števke: $7 + 8 + 9 = 24$. Res, $17 + 28 + 39 = 84$.« -/
theorem blagajna :
    (∀ a b c : ℤ, (a + b + c) % 10 = (a % 10 + b % 10 + c % 10) % 10) ∧
      (17 % 10 = 7 ∧ 28 % 10 = 8 ∧ 39 % 10 = 9) ∧ 7 + 8 + 9 = 24 ∧ 17 + 28 + 39 = 84 ∧
      24 % 10 = 4 ∧ 84 % 10 = 4 := by
  refine ⟨fun a b c => by omega, by norm_num⟩

/-- Obrok čez 100 dni: polni tedni ne spremenijo dneva, 100 = 14·7 + 2, dva dni po ponedeljku je sreda (2).
trditev: MAT-TEK-SS/kongruence#obrok
besedilo: »Polni tedni ne spremenijo dneva, zato šteje le ostanek: $100 = 14 \cdot 7 + 2$. Plačilo bo v sredo.« -/
theorem obrok : (∀ d t : ℕ, (d + 7 * t) % 7 = d % 7) ∧ 100 = 14 * 7 + 2 ∧ (0 + 100) % 7 = 2 := by
  refine ⟨fun d t => by omega, by norm_num, by norm_num⟩

/-! ## Razlaga: definicija in pravila -/

/-- 23·47 = 1081 in 3·7 = 21 se oba končata z 1; 23 = 20 + 3, 47 = 40 + 7.
trditev: MAT-TEK-SS/kongruence#skatle
besedilo: »Znesek je $23 \cdot 47 = 1081$ € in se konča z $1$. Tudi $3 \cdot 7 = 21$ se konča z $1$. To ni naključje. Razstavimo $23 = 20 + 3$ in $47 = 40 + 7$:« -/
theorem skatle :
    23 * 47 = 1081 ∧ 1081 % 10 = 1 ∧ 3 * 7 = 21 ∧ 21 % 10 = 1 ∧ 23 = 20 + 3 ∧ 47 = 40 + 7 := by
  norm_num

/-- Razčlenjen produkt; prvi trije členi so deljivi z 10, zato o zadnji števki odloča 3·7.
trditev: MAT-TEK-SS/kongruence#razclenjen-produkt
besedilo: »$$23 \cdot 47 = 20 \cdot 40 + 20 \cdot 7 + 3 \cdot 40 + 3 \cdot 7$$« -/
theorem razclenjen_produkt :
    23 * 47 = 20 * 40 + 20 * 7 + 3 * 40 + 3 * 7 ∧ 10 ∣ 20 * 40 ∧ 10 ∣ 20 * 7 ∧ 10 ∣ 3 * 40 ∧
      (23 * 47) % 10 = (3 * 7) % 10 := by
  norm_num

/-- Definicija: a ≡ b (mod m) natanko tedaj, ko m deli razliko a − b.
trditev: MAT-TEK-SS/kongruence#definicija
besedilo: »$$a \equiv b \pmod{m}$$« -/
theorem definicija (a b m : ℤ) : a ≡ b [ZMOD m] ↔ m ∣ a - b := by
  rw [Int.modEq_comm, Int.modEq_iff_dvd]

/-- m deli a − b natanko tedaj, ko imata a in b enak ostanek; 47 ≡ 12 (mod 5), ker 5 ∣ 35, ostanek je 2.
trditev: MAT-TEK-SS/kongruence#enak-ostanek
besedilo: »To pomeni isto kot: $a$ in $b$ dasta pri deljenju z $m$ enak ostanek. Primer: $47 \equiv 12 \pmod{5}$, ker $5 \mid 35$; obe števili dasta ostanek $2$.« -/
theorem enak_ostanek :
    (∀ a b m : ℤ, m ∣ a - b ↔ a % m = b % m) ∧ (47 ≡ 12 [ZMOD 5]) ∧ (47 : ℤ) - 12 = 35 ∧ (5 : ℤ) ∣ 35 ∧
      (47 : ℤ) % 5 = 2 ∧ (12 : ℤ) % 5 = 2 := by
  refine ⟨fun a b m => (definicija a b m).symm, by decide, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Ostanek je vedno med 0 in m − 1 (m > 0), tudi pri negativnih številih; −13 = 5·(−3) + 2, −13 ≡ 2 (mod 5).
trditev: MAT-TEK-SS/kongruence#negativna-stevila
besedilo: »Pri negativnih številih je ostanek vedno med $0$ in $m - 1$. Ker je $-13 = 5 \cdot (-3) + 2$, velja $-13 \equiv 2 \pmod{5}$.« -/
theorem negativna_stevila (m : ℤ) (hm : 0 < m) :
    (∀ a : ℤ, 0 ≤ a % m ∧ a % m ≤ m - 1) ∧ (-13 : ℤ) = 5 * (-3) + 2 ∧ -13 ≡ 2 [ZMOD 5] := by
  refine ⟨fun a => ⟨Int.emod_nonneg a hm.ne', ?_⟩, by norm_num, by decide⟩
  have := Int.emod_lt_of_pos a hm
  omega

example := negativna_stevila 5 (by norm_num)

/-- Računska pravila skupaj: kongruenci po istem modulu smemo sešteti, odšteti, zmnožiti in potencirati.
trditev: MAT-TEK-SS/kongruence#racunska-pravila
besedilo: »Iz nakupa posplošimo: če je $a \equiv b \pmod{m}$ in $c \equiv d \pmod{m}$, potem po modulu $m$ velja« -/
theorem racunska_pravila {a b c d m : ℤ} (h1 : a ≡ b [ZMOD m]) (h2 : c ≡ d [ZMOD m]) :
    a + c ≡ b + d [ZMOD m] ∧ a - c ≡ b - d [ZMOD m] ∧ a * c ≡ b * d [ZMOD m] ∧
      ∀ n : ℕ, a ^ n ≡ b ^ n [ZMOD m] :=
  ⟨h1.add h2, h1.sub h2, h1.mul h2, fun n => h1.pow n⟩

example := racunska_pravila (a := 47) (b := 12) (c := 8) (d := 3) (m := 5) (by decide) (by decide)

/-- Pravilo za vsoto.
trditev: MAT-TEK-SS/kongruence#vsota
besedilo: »$$a + c \equiv b + d$$« -/
theorem vsota {a b c d m : ℤ} (h1 : a ≡ b [ZMOD m]) (h2 : c ≡ d [ZMOD m]) : a + c ≡ b + d [ZMOD m] :=
  h1.add h2

example := vsota (a := 47) (b := 12) (c := 8) (d := 3) (m := 5) (by decide) (by decide)

/-- Pravilo za produkt.
trditev: MAT-TEK-SS/kongruence#produkt
besedilo: »$$a \cdot c \equiv b \cdot d$$« -/
theorem produkt {a b c d m : ℤ} (h1 : a ≡ b [ZMOD m]) (h2 : c ≡ d [ZMOD m]) : a * c ≡ b * d [ZMOD m] :=
  h1.mul h2

example := produkt (a := 47) (b := 12) (c := 8) (d := 3) (m := 5) (by decide) (by decide)

/-- Potenca, razlog za produkt (ac − bd = a(c − d) + d(a − b), oba člena deljiva z m) in odštevanje.
trditev: MAT-TEK-SS/kongruence#potenca-in-razlog
besedilo: »in za vsako naravno število $n$ tudi $a^n \equiv b^n$. Razlog za produkt: $ac - bd = a(c - d) + d(a - b)$, oba člena pa sta deljiva z $m$. Velja tudi za odštevanje.« -/
theorem potenca_in_razlog {a b c d m : ℤ} (h1 : a ≡ b [ZMOD m]) (h2 : c ≡ d [ZMOD m]) :
    (∀ n : ℕ, a ^ n ≡ b ^ n [ZMOD m]) ∧ a * c - b * d = a * (c - d) + d * (a - b) ∧
      m ∣ a * (c - d) ∧ m ∣ d * (a - b) ∧ a - c ≡ b - d [ZMOD m] :=
  ⟨fun n => h1.pow n, by ring, ((definicija c d m).1 h2).mul_left a, ((definicija a b m).1 h1).mul_left d,
    h1.sub h2⟩

example := potenca_in_razlog (a := 47) (b := 12) (c := 8) (d := 3) (m := 5) (by decide) (by decide)

/-- Premisli: 2·3 ≡ 2·8 (mod 10), 6 in 16 se končata s 6.
trditev: MAT-TEK-SS/kongruence#sest-in-sestnajst
besedilo: »Velja $2 \cdot 3 \equiv 2 \cdot 8 \pmod{10}$, saj se $6$ in $16$ obe končata s $6$.« -/
theorem sest_in_sestnajst :
    2 * 3 ≡ 2 * 8 [ZMOD 10] ∧ 2 * 3 = 6 ∧ 2 * 8 = 16 ∧ 6 % 10 = 6 ∧ 16 % 10 = 6 := by
  refine ⟨by decide, by norm_num⟩

/-- Iz ka ≡ kb (mod m) sledi a ≡ b (mod m/D(k, m)) (m > 0).
pomozno -/
theorem krajsaj {k m a b : ℤ} (hm : 0 < m) (h : k * a ≡ k * b [ZMOD m]) :
    a ≡ b [ZMOD m / Int.gcd k m] := by
  have := Int.ModEq.cancel_left_div_gcd hm h
  rwa [Int.gcd_comm] at this

/-- Krajšanje s k je pri modulu m > 0 vedno dovoljeno natanko tedaj, ko je D(k, m) = 1.
pomozno -/
theorem krajsanje_natanko {k m : ℤ} (hm : 0 < m) :
    (∀ a b : ℤ, k * a ≡ k * b [ZMOD m] → a ≡ b [ZMOD m]) ↔ Int.gcd k m = 1 := by
  constructor
  · intro h
    obtain ⟨m', hm'⟩ : (Int.gcd k m : ℤ) ∣ m := Int.gcd_dvd_right ..
    obtain ⟨k', hk'⟩ : (Int.gcd k m : ℤ) ∣ k := Int.gcd_dvd_left ..
    have hd : 0 < Int.gcd k m := Int.gcd_pos_of_ne_zero_right _ hm.ne'
    generalize Int.gcd k m = d at hm' hk' hd ⊢
    have h0 := h m' 0 ((definicija _ _ _).2 ⟨k', by rw [hm', hk']; ring⟩)
    have h1 := (definicija _ _ _).1 h0
    rw [sub_zero] at h1
    have hd' : (0 : ℤ) < d := by exact_mod_cast hd
    have hmp : 0 < m' := by
      by_contra hc
      have : m' ≤ 0 := not_lt.1 hc
      nlinarith
    have h2 := Int.le_of_dvd hmp h1
    have h3 : (d : ℤ) ≤ 1 := by
      by_contra hc
      have : (1 : ℤ) < d := not_le.1 hc
      nlinarith
    omega
  · intro hg a b h
    have := krajsaj hm h
    simpa [hg] using this

/-- Krajšanje: 3 ≢ 8 (mod 10); deliti s k smemo (za vse a, b) natanko tedaj, ko je D(k, m) = 1; sicer iz
ka ≡ kb (mod m) sledi a ≡ b (mod m/D(k, m)); tu 3 ≡ 8 (mod 5), ker je 10/D(2, 10) = 5.
trditev: MAT-TEK-SS/kongruence#krajsanje
besedilo: »Ne: $3 \not\equiv 8 \pmod{10}$. Deliti s $k$ smemo le, če je $D(k, m) = 1$. Sicer se deli tudi modul: iz $ka \equiv kb \pmod{m}$ sledi $a \equiv b \pmod{\frac{m}{D(k, m)}}$, tu $3 \equiv 8 \pmod{5}$.« -/
theorem krajsanje {k m a b : ℤ} (hm : 0 < m) (h : k * a ≡ k * b [ZMOD m]) :
    ¬ 3 ≡ 8 [ZMOD 10] ∧ ((∀ x y : ℤ, k * x ≡ k * y [ZMOD m] → x ≡ y [ZMOD m]) ↔ Int.gcd k m = 1) ∧
      a ≡ b [ZMOD m / Int.gcd k m] ∧ (10 : ℤ) / Int.gcd 2 10 = 5 ∧ 3 ≡ 8 [ZMOD 5] :=
  ⟨by decide, krajsanje_natanko hm, krajsaj hm h, by decide, by decide⟩

example := krajsanje (k := 2) (m := 10) (a := 3) (b := 8) (by norm_num) (by decide)

/-! ## Razlaga: ostanki potenc -/

/-- Če je a^p ≡ 1 (mod m), je a^(pk + s) ≡ a^s (mod m).
trditev: MAT-TEK-SS/kongruence#perioda
besedilo: »Če je $a^p \equiv 1 \pmod{m}$, je $a^{pk + s} \equiv a^s \pmod{m}$.« -/
theorem perioda {a m : ℤ} {p : ℕ} (h : a ^ p ≡ 1 [ZMOD m]) (k s : ℕ) :
    a ^ (p * k + s) ≡ a ^ s [ZMOD m] := by
  have := (h.pow k).mul_right (a ^ s)
  rwa [one_pow, one_mul, ← pow_mul, ← pow_add] at this

example := perioda (a := 2) (m := 7) (p := 3) (by decide) 33 1

/-- Tabela potenc števila 7 po modulu 10: potence 7, 49, 343, 2401, 16807 in ostanki 7, 9, 3, 1, 7;
7⁴ ≡ 1, zato 7^(n+4) = 7^n·7⁴ ≡ 7^n; 222 = 4·55 + 2, 7^222 ≡ 7² ≡ 9 (mod 10).
trditev: MAT-TEK-SS/kongruence#potence-sedem
besedilo: »Ker je $7^4 \equiv 1 \pmod{10}$, je $7^{n+4} = 7^n \cdot 7^4 \equiv 7^n$. Ostanki se ponavljajo s **periodo** $4$. Eksponent zato delimo s $4$: $222 = 4 \cdot 55 + 2$, torej $7^{222} \equiv 7^2 \equiv 9 \pmod{10}$.« -/
theorem potence_sedem :
    ((7 : ℤ) ^ 1 = 7 ∧ (7 : ℤ) ^ 2 = 49 ∧ (7 : ℤ) ^ 3 = 343 ∧ (7 : ℤ) ^ 4 = 2401 ∧ (7 : ℤ) ^ 5 = 16807) ∧
      ((7 : ℤ) ^ 1 % 10 = 7 ∧ (7 : ℤ) ^ 2 % 10 = 9 ∧ (7 : ℤ) ^ 3 % 10 = 3 ∧ (7 : ℤ) ^ 4 % 10 = 1 ∧
      (7 : ℤ) ^ 5 % 10 = 7) ∧ 7 ^ 4 ≡ 1 [ZMOD 10] ∧
      (∀ n : ℕ, (7 : ℤ) ^ (n + 4) = 7 ^ n * 7 ^ 4 ∧ 7 ^ (n + 4) ≡ 7 ^ n [ZMOD 10]) ∧
      222 = 4 * 55 + 2 ∧ 7 ^ 222 ≡ 7 ^ 2 [ZMOD 10] ∧ 7 ^ 2 ≡ 9 [ZMOD 10] := by
  have h : 7 ^ 4 ≡ 1 [ZMOD 10] := by decide
  refine ⟨by norm_num, by norm_num, h, fun n => ⟨pow_add _ _ _, ?_⟩, by norm_num, perioda h 55 2, by decide⟩
  have := perioda h 1 n
  rwa [mul_one, add_comm] at this

/-- Ostanki potenc se vedno začnejo ponavljati: za m > 0 obstajata i < j z a^i ≡ a^j, od tam naprej pa se
ponavlja vse (a^(i+n) ≡ a^(j+n) za vsak n).
trditev: MAT-TEK-SS/kongruence#ponavljanje
besedilo: »Prej ali slej se ostanek ponovi in od tam naprej se ponavlja vse.« -/
theorem ponavljanje (a : ℤ) (m : ℕ) (hm : 0 < m) :
    ∃ i j : ℕ, i < j ∧ ∀ n : ℕ, a ^ (i + n) ≡ a ^ (j + n) [ZMOD m] := by
  have : NeZero m := ⟨hm.ne'⟩
  obtain ⟨i, j, hij, h⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ => (a : ZMod m) ^ n)
  have key : ∀ i j : ℕ, (a : ZMod m) ^ i = (a : ZMod m) ^ j →
      ∀ n : ℕ, a ^ (i + n) ≡ a ^ (j + n) [ZMOD m] := by
    intro i j h n
    rw [← ZMod.intCast_eq_intCast_iff]
    push_cast
    rw [pow_add, pow_add, h]
  rcases lt_or_gt_of_ne hij with hlt | hlt
  · exact ⟨i, j, hlt, key i j h⟩
  · exact ⟨j, i, hlt, key j i h.symm⟩

example := ponavljanje 7 10 (by norm_num)

/-- Premisli: 7^100 = (7⁴)^25 ≡ 1^25 = 1 (mod 10), zadnja števka je 1.
trditev: MAT-TEK-SS/kongruence#sedem-na-sto
besedilo: »Zadnja števka je $1$. Ostanku $0$ ustreza zadnji člen periode, ne prvi: $7^{100} = (7^4)^{25} \equiv 1^{25} = 1 \pmod{10}$.« -/
theorem sedem_na_sto :
    (7 : ℤ) ^ 100 = (7 ^ 4) ^ 25 ∧ (7 ^ 4) ^ 25 ≡ 1 ^ 25 [ZMOD 10] ∧ (1 : ℤ) ^ 25 = 1 ∧
      (7 : ℤ) ^ 100 % 10 = 1 ∧ (∀ t : ℕ, 7 ^ (4 * t) ≡ 7 ^ 4 [ZMOD 10]) := by
  have h : 7 ^ 4 ≡ 1 [ZMOD 10] := by decide
  refine ⟨by rw [← pow_mul], h.pow 25, one_pow _, by norm_num, fun t => ?_⟩
  exact (perioda h t 0).trans (by decide)

/-- Simulacija, splošno: če začnemo pri a in vsakič prištejemo b, obiščemo po modulu m natanko m/D(b, m)
ostankov (m > 0).
pomozno -/
theorem obiskani (m : ℕ) (hm : 0 < m) (a : ZMod m) (b : ℕ) :
    (Set.range fun n : ℕ => a + n • (b : ZMod m)).ncard = m / Nat.gcd b m := by
  have : NeZero m := ⟨hm.ne'⟩
  have h1 : (Set.range fun n : ℕ => a + n • (b : ZMod m)) =
      (fun x => a + x) '' (AddSubmonoid.multiples (b : ZMod m) : Set (ZMod m)) := by
    ext x
    simp only [Set.mem_range, Set.mem_image, SetLike.mem_coe, AddSubmonoid.mem_multiples_iff,
      exists_exists_eq_and]
  rw [h1, Set.ncard_image_of_injective _ (add_right_injective a)]
  have h2 : Nat.card (AddSubmonoid.multiples (b : ZMod m)) = addOrderOf (b : ZMod m) :=
    Nat.card_addSubmonoidMultiples
  rw [Nat.gcd_comm, ← ZMod.addOrderOf_coe b hm.ne', ← h2]
  rfl

/-- Simulacija z m = 12: pri koraku 8 obišče 3 točke, ker je D(8, 12) = 4 in 12/4 = 3; pri koraku 5 vseh 12
(za vsak začetek a).
trditev: MAT-TEK-SS/kongruence#simulacija
besedilo: »pri koraku $8$ jih obišče $3$, ker je $D(8, 12) = 4$ in $\frac{12}{4} = 3$; pri koraku $5$ obišče vseh $12$.« -/
theorem simulacija (a : ZMod 12) :
    (Set.range fun n : ℕ => a + n • ((8 : ℕ) : ZMod 12)).ncard = 3 ∧ Nat.gcd 8 12 = 4 ∧ 12 / 4 = 3 ∧
      (Set.range fun n : ℕ => a + n • ((5 : ℕ) : ZMod 12)).ncard = 12 := by
  refine ⟨?_, by norm_num, by norm_num, ?_⟩
  · rw [obiskani 12 (by norm_num)]
    norm_num
  · rw [obiskani 12 (by norm_num)]
    norm_num

/-! ## Razlaga: kvadratni ostanki -/

/-- Kvadratni ostanki po modulu m > 0 so natanko ostanki kvadratov števil 0, 1, …, m − 1.
trditev: MAT-TEK-SS/kongruence#kvadratni-ostanki
besedilo: »Ker iz $x \equiv r$ sledi $x^2 \equiv r^2$, je dovolj kvadrirati ostanke $0, 1, \ldots, m - 1$:« -/
theorem kvadratni_ostanki (m : ℤ) (hm : 0 < m) :
    (∀ x r : ℤ, x ≡ r [ZMOD m] → x ^ 2 ≡ r ^ 2 [ZMOD m]) ∧
      KO m = ((Finset.Ico 0 m).image fun r => r ^ 2 % m : Finset ℤ) := by
  refine ⟨fun x r h => h.pow 2, ?_⟩
  ext r
  simp only [KO, Set.mem_ofPred_eq, Finset.coe_image, Set.mem_image, Finset.coe_Ico, Set.mem_Ico]
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x % m, ⟨Int.emod_nonneg x hm.ne', Int.emod_lt_of_pos x hm⟩, (Int.mod_modEq x m).pow 2⟩
  · rintro ⟨x, -, rfl⟩
    exact ⟨x, rfl⟩

example := (kvadratni_ostanki 5 (by norm_num)).1 6 1 (by decide)

/-- Kvadratni ostanki po modulih 3, 4, 5, 8 in 10.
pomozno -/
theorem tabela_KO :
    KO 3 = {0, 1} ∧ KO 4 = {0, 1} ∧ KO 5 = {0, 1, 4} ∧ KO 8 = {0, 1, 4} ∧ KO 10 = {0, 1, 4, 5, 6, 9} := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [(kvadratni_ostanki 3 (by norm_num)).2,
      show (Finset.Ico (0 : ℤ) 3).image (fun r => r ^ 2 % 3) = {0, 1} by decide]
    simp
  · rw [(kvadratni_ostanki 4 (by norm_num)).2,
      show (Finset.Ico (0 : ℤ) 4).image (fun r => r ^ 2 % 4) = {0, 1} by decide]
    simp
  · rw [(kvadratni_ostanki 5 (by norm_num)).2,
      show (Finset.Ico (0 : ℤ) 5).image (fun r => r ^ 2 % 5) = {0, 1, 4} by decide]
    simp
  · rw [(kvadratni_ostanki 8 (by norm_num)).2,
      show (Finset.Ico (0 : ℤ) 8).image (fun r => r ^ 2 % 8) = {0, 1, 4} by decide]
    simp
  · rw [(kvadratni_ostanki 10 (by norm_num)).2,
      show (Finset.Ico (0 : ℤ) 10).image (fun r => r ^ 2 % 10) = {0, 1, 4, 5, 6, 9} by decide]
    simp

/-- Vrstica tabele za modul 3: kvadratna ostanka sta 0 in 1; od ostankov 0, 1, 2 kvadrat ne da natanko 2.
trditev: MAT-TEK-SS/kongruence#tabela-tri
besedilo: »| $3$ | $0, 1$ | $2$ |« -/
theorem tabela_tri : KO 3 = {0, 1} ∧ Set.Ico 0 3 \ KO 3 = {2} := by
  refine ⟨tabela_KO.1, ?_⟩
  rw [tabela_KO.1]
  ext r
  simp only [Set.mem_sdiff, Set.mem_Ico, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Vrstica tabele za modul 4: kvadratna ostanka sta 0 in 1; od ostankov 0, …, 3 kvadrat ne da natanko 2 in 3.
trditev: MAT-TEK-SS/kongruence#tabela-stiri
besedilo: »| $4$ | $0, 1$ | $2, 3$ |« -/
theorem tabela_stiri : KO 4 = {0, 1} ∧ Set.Ico 0 4 \ KO 4 = {2, 3} := by
  refine ⟨tabela_KO.2.1, ?_⟩
  rw [tabela_KO.2.1]
  ext r
  simp only [Set.mem_sdiff, Set.mem_Ico, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Vrstica tabele za modul 8: kvadratni ostanki so 0, 1, 4; od ostankov 0, …, 7 kvadrat ne da natanko 2, 3, 5, 6, 7.
trditev: MAT-TEK-SS/kongruence#tabela-osem
besedilo: »| $8$ | $0, 1, 4$ | $2, 3, 5, 6, 7$ |« -/
theorem tabela_osem : KO 8 = {0, 1, 4} ∧ Set.Ico 0 8 \ KO 8 = {2, 3, 5, 6, 7} := by
  refine ⟨tabela_KO.2.2.2.1, ?_⟩
  rw [tabela_KO.2.2.2.1]
  ext r
  simp only [Set.mem_sdiff, Set.mem_Ico, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Vrstica tabele za modul 10: kvadratni ostanki so 0, 1, 4, 5, 6, 9; od ostankov 0, …, 9 kvadrat ne da natanko
2, 3, 7, 8.
trditev: MAT-TEK-SS/kongruence#tabela-deset
besedilo: »| $10$ | $0, 1, 4, 5, 6, 9$ | $2, 3, 7, 8$ |« -/
theorem tabela_deset : KO 10 = {0, 1, 4, 5, 6, 9} ∧ Set.Ico 0 10 \ KO 10 = {2, 3, 7, 8} := by
  refine ⟨tabela_KO.2.2.2.2, ?_⟩
  rw [tabela_KO.2.2.2.2]
  ext r
  simp only [Set.mem_sdiff, Set.mem_Ico, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Popoln kvadrat se ne konča z 2, 3, 7 ali 8; vsota dveh kvadratov da po modulu 4 ostanek 0, 1 ali 2 (vsi trije
so mogoči), nikoli 3.
trditev: MAT-TEK-SS/kongruence#zadnja-vrstica
besedilo: »Iz zadnje vrstice: popoln kvadrat se nikoli ne konča z $2$, $3$, $7$ ali $8$. Iz vrstice za $4$: vsota dveh kvadratov da ostanek $0$, $1$ ali $2$, nikoli $3$.« -/
theorem zadnja_vrstica :
    (∀ x : ℤ, x ^ 2 % 10 ≠ 2 ∧ x ^ 2 % 10 ≠ 3 ∧ x ^ 2 % 10 ≠ 7 ∧ x ^ 2 % 10 ≠ 8) ∧
      {r : ℤ | ∃ x y : ℤ, (x ^ 2 + y ^ 2) % 4 = r} = {0, 1, 2} := by
  constructor
  · intro x
    have h : x ^ 2 % 10 ∈ KO 10 := ⟨x, rfl⟩
    rw [tabela_KO.2.2.2.2] at h
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h
    omega
  · ext r
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨x, y, rfl⟩
      have hx : x ^ 2 % 4 ∈ KO 4 := ⟨x, rfl⟩
      have hy : y ^ 2 % 4 ∈ KO 4 := ⟨y, rfl⟩
      rw [tabela_KO.2.1] at hx hy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
      omega
    · rintro (rfl | rfl | rfl)
      · exact ⟨0, 0, by norm_num⟩
      · exact ⟨1, 0, by norm_num⟩
      · exact ⟨1, 1, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Prvi primer, formula: produkt in vsota kongruentnih parov.
trditev: MAT-TEK-SS/kongruence#primer-1-formula
besedilo: »Po modulu $m$: $a \equiv b$, $c \equiv d$ da $ac \equiv bd$ in $a + c \equiv b + d$.« -/
theorem primer1_formula {a b c d m : ℤ} (h1 : a ≡ b [ZMOD m]) (h2 : c ≡ d [ZMOD m]) :
    a * c ≡ b * d [ZMOD m] ∧ a + c ≡ b + d [ZMOD m] := ⟨h1.mul h2, h1.add h2⟩

example := primer1_formula (a := 38) (b := 8) (c := 57) (d := 7) (m := 10) (by decide) (by decide)

/-- Prvi primer, 1. korak: vsako naravno število je po modulu 10 kongruentno svoji zadnji števki.
trditev: MAT-TEK-SS/kongruence#primer-1-stevke
besedilo: »Po modulu $10$ zamenjamo vsako število z njegovo zadnjo števko: $38 \equiv 8$, $57 \equiv 7$, $19 \equiv 9$, $23 \equiv 3$.« -/
theorem primer1_stevke :
    (∀ a : ℤ, a ≡ a % 10 [ZMOD 10]) ∧ 38 ≡ 8 [ZMOD 10] ∧ 57 ≡ 7 [ZMOD 10] ∧ 19 ≡ 9 [ZMOD 10] ∧
      23 ≡ 3 [ZMOD 10] :=
  ⟨fun a => (Int.mod_modEq a 10).symm, by decide, by decide, by decide, by decide⟩

/-- Prvi primer, 2. korak: 38·57 ≡ 8·7 = 56, ostanek 6.
trditev: MAT-TEK-SS/kongruence#primer-1-prvi-produkt
besedilo: »Prvi produkt: $8 \cdot 7 = 56$, ostanek $6$.« -/
theorem primer1_prvi_produkt : 38 * 57 ≡ 8 * 7 [ZMOD 10] ∧ (8 : ℤ) * 7 = 56 ∧ (56 : ℤ) % 10 = 6 := by
  refine ⟨by decide, by norm_num, by norm_num⟩

/-- Prvi primer, 3. korak: 19·23 ≡ 9·3 = 27, ostanek 7.
trditev: MAT-TEK-SS/kongruence#primer-1-drugi-produkt
besedilo: »Drugi produkt: $9 \cdot 3 = 27$, ostanek $7$.« -/
theorem primer1_drugi_produkt : 19 * 23 ≡ 9 * 3 [ZMOD 10] ∧ (9 : ℤ) * 3 = 27 ∧ (27 : ℤ) % 10 = 7 := by
  refine ⟨by decide, by norm_num, by norm_num⟩

/-- Prvi primer, 4. korak: 38·57 + 19·23 ≡ 6 + 7 = 13, ostanek 3.
trditev: MAT-TEK-SS/kongruence#primer-1-vsota
besedilo: »Vsota: $6 + 7 = 13$, ostanek $3$.« -/
theorem primer1_vsota :
    38 * 57 + 19 * 23 ≡ 6 + 7 [ZMOD 10] ∧ (6 : ℤ) + 7 = 13 ∧ (13 : ℤ) % 10 = 3 := by
  refine ⟨by decide, by norm_num, by norm_num⟩

/-- Prvi primer, preizkus: 38·57 + 19·23 = 2166 + 437 = 2603.
trditev: MAT-TEK-SS/kongruence#primer-1-preizkus
besedilo: »Preizkus s celim zneskom: $38 \cdot 57 + 19 \cdot 23 = 2166 + 437 = 2603$.« -/
theorem primer1_preizkus : 38 * 57 + 19 * 23 = 2166 + 437 ∧ 2166 + 437 = 2603 := by norm_num

/-- Prvi primer, odgovor: zadnja števka zneska je 3.
trditev: MAT-TEK-SS/kongruence#primer-1
besedilo: »Odgovor: znesek se konča s $3$.« -/
theorem primer1 : (38 * 57 + 19 * 23) % 10 = 3 := by norm_num

/-- Drugi primer, 1. korak: 2¹ = 2, 2² = 4, 2³ = 8 ≡ 1 (mod 7).
trditev: MAT-TEK-SS/kongruence#primer-2-potence
besedilo: »Prve potence po modulu $7$: $2^1 = 2$, $2^2 = 4$, $2^3 = 8 \equiv 1$.« -/
theorem primer2_potence : (2 : ℤ) ^ 1 = 2 ∧ (2 : ℤ) ^ 2 = 4 ∧ (2 : ℤ) ^ 3 = 8 ∧ 8 ≡ 1 [ZMOD 7] := by
  refine ⟨by norm_num, by norm_num, by norm_num, by decide⟩

/-- Drugi primer, 2. korak: 2³ ≡ 1 (mod 7), zato 2^(n+3) ≡ 2^n; manjše periode ni (2¹, 2² ≢ 1).
trditev: MAT-TEK-SS/kongruence#primer-2-perioda
besedilo: »Perioda je $3$, ker je $2^3 \equiv 1 \pmod{7}$.« -/
theorem primer2_perioda :
    2 ^ 3 ≡ 1 [ZMOD 7] ∧ (∀ n : ℕ, 2 ^ (n + 3) ≡ 2 ^ n [ZMOD 7]) ∧ ¬ 2 ^ 1 ≡ 1 [ZMOD 7] ∧
      ¬ 2 ^ 2 ≡ 1 [ZMOD 7] := by
  have h : 2 ^ 3 ≡ 1 [ZMOD 7] := by decide
  refine ⟨h, fun n => ?_, by decide, by decide⟩
  have := perioda h 1 n
  rwa [mul_one, add_comm] at this

/-- Drugi primer, 3. korak: 100 = 3·33 + 1.
trditev: MAT-TEK-SS/kongruence#primer-2-eksponent
besedilo: »Eksponent delimo s periodo: $100 = 3 \cdot 33 + 1$.« -/
theorem primer2_eksponent : 100 = 3 * 33 + 1 ∧ 100 / 3 = 33 ∧ 100 % 3 = 1 := by norm_num

/-- Drugi primer, 4. korak: 2^100 = (2³)^33·2 ≡ 1^33·2 = 2 (mod 7).
trditev: MAT-TEK-SS/kongruence#primer-2-racun
besedilo: »$2^{100} = (2^3)^{33} \cdot 2 \equiv 1^{33} \cdot 2 = 2 \pmod{7}$.« -/
theorem primer2_racun :
    (2 : ℤ) ^ 100 = (2 ^ 3) ^ 33 * 2 ∧ (2 ^ 3) ^ 33 * 2 ≡ 1 ^ 33 * 2 [ZMOD 7] ∧ (1 : ℤ) ^ 33 * 2 = 2 := by
  have h : 2 ^ 3 ≡ 1 [ZMOD 7] := by decide
  exact ⟨by norm_num, (h.pow 33).mul_right 2, by norm_num⟩

/-- Drugi primer, odgovor: čez 2^100 dni od ponedeljka (0) je dan 2, sreda.
trditev: MAT-TEK-SS/kongruence#primer-2
besedilo: »Odgovor: čez $2^{100}$ dni bo sreda.« -/
theorem primer2 : (0 + 2 ^ 100) % 7 = 2 := by norm_num

/-- Tretji primer, 1. korak: (n − 1)² + n² + (n + 1)² = 3n² + 2.
trditev: MAT-TEK-SS/kongruence#primer-3-vsota
besedilo: »Poenostavimo vsoto (dvojna produkta $-2n$ in $+2n$ se odštejeta): $(n - 1)^2 + n^2 + (n + 1)^2 = 3n^2 + 2$.« -/
theorem primer3_vsota (n : ℤ) :
    (n - 1) ^ 2 + n ^ 2 + (n + 1) ^ 2 = 3 * n ^ 2 + 2 ∧ (n - 1) ^ 2 = n ^ 2 + (-2 * n) + 1 ∧
      (n + 1) ^ 2 = n ^ 2 + 2 * n + 1 ∧ -2 * n + 2 * n = 0 := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Tretji primer, 2. korak: 3n² + 2 ≡ 2 (mod 3) za vsak n.
trditev: MAT-TEK-SS/kongruence#primer-3-modul
besedilo: »$3n^2 + 2 \equiv 2 \pmod{3}$ za vsak $n$.« -/
theorem primer3_modul (n : ℤ) : 3 * n ^ 2 + 2 ≡ 2 [ZMOD 3] :=
  (definicija _ _ _).2 ⟨n ^ 2, by ring⟩

/-- Tretji primer, 3. korak: kvadrat celega števila da po modulu 3 ostanek 0 ali 1.
trditev: MAT-TEK-SS/kongruence#primer-3-kvadrat
besedilo: »Kvadrat celega števila da po modulu $3$ ostanek $0$ ali $1$: $0^2 = 0$, $1^2 = 1$, $2^2 = 4 \equiv 1$.« -/
theorem primer3_kvadrat :
    (∀ x : ℤ, x ^ 2 % 3 = 0 ∨ x ^ 2 % 3 = 1) ∧ (0 : ℤ) ^ 2 = 0 ∧ (1 : ℤ) ^ 2 = 1 ∧ (2 : ℤ) ^ 2 = 4 ∧
      4 ≡ 1 [ZMOD 3] := by
  refine ⟨fun x => ?_, by norm_num, by norm_num, by norm_num, by decide⟩
  have h : x ^ 2 % 3 ∈ KO 3 := ⟨x, rfl⟩
  rw [tabela_KO.1] at h
  simpa using h

/-- Tretji primer, 4. korak: vsota ima po modulu 3 ostanek 2, kvadrat nikoli.
trditev: MAT-TEK-SS/kongruence#primer-3-sklep
besedilo: »Vsota ima ostanek $2$, kvadrat pa nikoli, zato vsota ne more biti kvadrat.« -/
theorem primer3_sklep (n : ℤ) :
    ((n - 1) ^ 2 + n ^ 2 + (n + 1) ^ 2) % 3 = 2 ∧ (∀ x : ℤ, x ^ 2 % 3 ≠ 2) ∧
      ¬ IsSquare ((n - 1) ^ 2 + n ^ 2 + (n + 1) ^ 2) := by
  have h1 : ((n - 1) ^ 2 + n ^ 2 + (n + 1) ^ 2) % 3 = 2 := by
    rw [(primer3_vsota n).1]; omega
  have h2 : ∀ x : ℤ, x ^ 2 % 3 ≠ 2 := fun x => by rcases primer3_kvadrat.1 x with h | h <;> omega
  refine ⟨h1, h2, ?_⟩
  rintro ⟨x, hx⟩
  rw [hx, ← sq] at h1
  exact h2 x h1

/-- Tretji primer, odgovor: vsota kvadratov treh zaporednih celih števil ni nikoli popoln kvadrat; za
n = 1, 2, 3, 4 je 5, 14, 29, 50.
trditev: MAT-TEK-SS/kongruence#primer-3
besedilo: »Odgovor: vsota kvadratov treh zaporednih celih števil ni nikoli popoln kvadrat (za $n = 1, 2, 3, 4$ dobimo $5$, $14$, $29$, $50$).« -/
theorem primer3 :
    (∀ n : ℤ, ¬ IsSquare ((n - 1) ^ 2 + n ^ 2 + (n + 1) ^ 2)) ∧
      ([1, 2, 3, 4] : List ℤ).map (fun n => (n - 1) ^ 2 + n ^ 2 + (n + 1) ^ 2) = [5, 14, 29, 50] :=
  ⟨fun n => (primer3_sklep n).2.2, by norm_num⟩

/-- Četrti primer, 1. korak: x² − 5y = 3 je isto kot x² = 5y + 3; tak y obstaja natanko tedaj, ko je
x² ≡ 3 (mod 5).
trditev: MAT-TEK-SS/kongruence#primer-4-prenos
besedilo: »Prenesemo: $x^2 = 5y + 3$, torej mora veljati $x^2 \equiv 3 \pmod{5}$.« -/
theorem primer4_prenos (x : ℤ) :
    (∀ y : ℤ, x ^ 2 - 5 * y = 3 ↔ x ^ 2 = 5 * y + 3) ∧
      ((∃ y : ℤ, x ^ 2 = 5 * y + 3) ↔ x ^ 2 ≡ 3 [ZMOD 5]) := by
  refine ⟨fun y => ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [definicija]
  exact ⟨fun ⟨y, hy⟩ => ⟨y, by rw [hy]; ring⟩, fun ⟨y, hy⟩ => ⟨y, by linarith⟩⟩

/-- Četrti primer: kvadratni ostanki po modulu 5 so 0, 1, 4; enačba x² − 5y = 3 nima celoštevilskih rešitev.
trditev: MAT-TEK-SS/kongruence#primer-4
besedilo: »$0^2 = 0$, $1^2 = 1$, $2^2 = 4$, $3^2 = 9 \equiv 4$, $4^2 = 16 \equiv 1$. Kvadratni ostanki so $0$, $1$ in $4$; ostanka $3$ ni med njimi. Enačba nima celoštevilskih rešitev.« -/
theorem primer4 :
    ((0 : ℤ) ^ 2 = 0 ∧ (1 : ℤ) ^ 2 = 1 ∧ (2 : ℤ) ^ 2 = 4 ∧ (3 : ℤ) ^ 2 = 9 ∧ (4 : ℤ) ^ 2 = 16) ∧
      9 ≡ 4 [ZMOD 5] ∧ 16 ≡ 1 [ZMOD 5] ∧ KO 5 = {0, 1, 4} ∧ 3 ∉ KO 5 ∧
      ¬ ∃ x y : ℤ, x ^ 2 - 5 * y = 3 := by
  have h3 : (3 : ℤ) ∉ KO 5 := by rw [tabela_KO.2.2.1]; norm_num
  refine ⟨by norm_num, by decide, by decide, tabela_KO.2.2.1, h3, ?_⟩
  rintro ⟨x, y, h⟩
  exact h3 ⟨x, by omega⟩

/-! ## Pogoste napake -/

/-- 6x ≡ 6y (mod 9) je isto kot x ≡ y (mod 3); protiprimer za modul 9 je x = 0, y = 3.
trditev: MAT-TEK-SS/kongruence#napaka-krajsanje
besedilo: »Protiprimer: $x = 0$, $y = 3$ ($6 \cdot 0 = 0$ in $6 \cdot 3 = 18$ sta oba deljiva z $9$, a $0 \not\equiv 3 \pmod{9}$). Ker je $D(6, 9) = 3$, je pravilno $x \equiv y \pmod{3}$.« -/
theorem napaka_krajsanje :
    (6 : ℤ) * 0 = 0 ∧ (6 : ℤ) * 3 = 18 ∧ (9 : ℤ) ∣ 0 ∧ (9 : ℤ) ∣ 18 ∧ 6 * 0 ≡ 6 * 3 [ZMOD 9] ∧
      ¬ 0 ≡ 3 [ZMOD 9] ∧ Int.gcd 6 9 = 3 ∧ ∀ x y : ℤ, 6 * x ≡ 6 * y [ZMOD 9] ↔ x ≡ y [ZMOD 3] := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by decide, by decide, by decide, fun x y => ?_⟩
  simp only [Int.ModEq]
  omega

/-- 2^10 po modulu 7: 10 ≡ 3 (mod 7) bi dalo 2³ ≡ 1, kar je napačno; perioda je 3, 10 = 3·3 + 1, 2^10 ≡ 2,
1024 = 7·146 + 2.
trditev: MAT-TEK-SS/kongruence#napaka-eksponent
besedilo: »Napačno: eksponent zmanjšamo po **periodi** potenc, tu $3$. Ker je $10 = 3 \cdot 3 + 1$, je $2^{10} \equiv 2$; res $1024 = 7 \cdot 146 + 2$.« -/
theorem napaka_eksponent :
    10 ≡ 3 [ZMOD 7] ∧ 2 ^ 3 ≡ 1 [ZMOD 7] ∧ ¬ 2 ^ 10 ≡ 2 ^ 3 [ZMOD 7] ∧ 10 = 3 * 3 + 1 ∧
      2 ^ 10 ≡ 2 [ZMOD 7] ∧ (2 : ℤ) ^ 10 = 1024 ∧ (1024 : ℤ) = 7 * 146 + 2 := by
  refine ⟨by decide, by decide, by decide, by norm_num, by decide, by norm_num, by norm_num⟩

/-- 100 = 4·25 + 0, zato 7^100 ≡ 7⁴ ≡ 1 (mod 10) in ne 7.
trditev: MAT-TEK-SS/kongruence#napaka-ostanek-nic
besedilo: »Ostanku $0$ ustreza zadnji člen periode: $7^{100} \equiv 7^4 \equiv 1$.« -/
theorem napaka_ostanek_nic :
    100 = 4 * 25 + 0 ∧ 7 ^ 100 ≡ 7 ^ 4 [ZMOD 10] ∧ 7 ^ 4 ≡ 1 [ZMOD 10] ∧ ¬ 7 ^ 100 ≡ 7 [ZMOD 10] := by
  have h : 7 ^ 4 ≡ 1 [ZMOD 10] := by decide
  have h1 : 7 ^ 100 ≡ 7 ^ 4 [ZMOD 10] := sedem_na_sto.2.2.2.2 25
  exact ⟨by norm_num, h1, h, fun hc => absurd ((h1.trans h).symm.trans hc) (by decide)⟩

/-- Ostanek −13 pri deljenju s 5 je 2 (edino število r med 0 in 4, za katero je −13 = 5q + r), ne −3 in ne 3.
trditev: MAT-TEK-SS/kongruence#napaka-negativen
besedilo: »Ostanek števila $-13$ pri deljenju s $5$ ni $-3$ in ne $3$, ampak $2$, ker mora biti med $0$ in $4$: $-13 = 5 \cdot (-3) + 2$.« -/
theorem napaka_negativen :
    (-13 : ℤ) % 5 = 2 ∧ (-13 : ℤ) % 5 ≠ -3 ∧ (-13 : ℤ) % 5 ≠ 3 ∧ (-13 : ℤ) = 5 * (-3) + 2 ∧
      ∀ q r : ℤ, (-13 = 5 * q + r ∧ 0 ≤ r ∧ r ≤ 4) ↔ q = -3 ∧ r = 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun q r => by omega⟩

/-- Pregled ostankov 0, …, m − 1 zadošča in je potreben: x² ≡ c (mod m) nima rešitve natanko tedaj, ko je ne da
noben ostanek (m > 0). Pregled le x = 1, 2, 3 ni dokaz: x² ≡ 0 (mod 5) pri 1, 2, 3 ne velja, pri x = 0 pa.
trditev: MAT-TEK-SS/kongruence#napaka-pregled
besedilo: »Dokaz je šele pregled **vseh** ostankov $0, \ldots, m - 1$.« -/
theorem napaka_pregled (m : ℤ) (hm : 0 < m) (c : ℤ) :
    ((∀ x : ℤ, ¬ x ^ 2 ≡ c [ZMOD m]) ↔ ∀ r ∈ Finset.Icc 0 (m - 1), ¬ r ^ 2 ≡ c [ZMOD m]) ∧
      (∀ x ∈ ({1, 2, 3} : Finset ℤ), ¬ x ^ 2 ≡ 0 [ZMOD 5]) ∧ 0 ^ 2 ≡ 0 [ZMOD 5] := by
  refine ⟨⟨fun h r _ => h r, fun h x hx => ?_⟩, by decide, by decide⟩
  have h1 := Int.emod_nonneg x hm.ne'
  have h2 := Int.emod_lt_of_pos x hm
  exact h (x % m) (Finset.mem_Icc.2 ⟨h1, by omega⟩) (((Int.mod_modEq x m).pow 2).trans hx)

example := (napaka_pregled 5 (by norm_num) 3).2.1 1 (by decide)

/-! ## Povzetek -/

/-- a ≡ b (mod m) pomeni m ∣ a − b in enak ostanek; ostanek je med 0 in m − 1 (m > 0).
trditev: MAT-TEK-SS/kongruence#povzetek-definicija
besedilo: »$a \equiv b \pmod{m}$ pomeni $m \mid a - b$, torej enak ostanek pri deljenju z $m$; ostanek je vedno med $0$ in $m - 1$.« -/
theorem povzetek_definicija (m : ℤ) (hm : 0 < m) (a b : ℤ) :
    (a ≡ b [ZMOD m] ↔ m ∣ a - b) ∧ (m ∣ a - b ↔ a % m = b % m) ∧ 0 ≤ a % m ∧ a % m ≤ m - 1 :=
  ⟨definicija a b m, enak_ostanek.1 a b m, (negativna_stevila m hm).1 a⟩

example := povzetek_definicija 5 (by norm_num) 47 12

/-- Kongruence po istem modulu seštevamo, odštevamo, množimo, potenciramo; krajšanje s k je dovoljeno natanko pri
D(k, m) = 1, sicer se modul zmanjša na m/D(k, m) (m > 0).
trditev: MAT-TEK-SS/kongruence#povzetek-pravila
besedilo: »Kongruence po istem modulu seštevamo, odštevamo, množimo in potenciramo. Deliti s $k$ smemo le, če je $D(k, m) = 1$; sicer se modul zmanjša na $\frac{m}{D(k, m)}$.« -/
theorem povzetek_pravila {a b c d k x y m : ℤ} (hm : 0 < m) (h1 : a ≡ b [ZMOD m]) (h2 : c ≡ d [ZMOD m])
    (h3 : k * x ≡ k * y [ZMOD m]) :
    a + c ≡ b + d [ZMOD m] ∧ a - c ≡ b - d [ZMOD m] ∧ a * c ≡ b * d [ZMOD m] ∧
      (∀ n : ℕ, a ^ n ≡ b ^ n [ZMOD m]) ∧
      ((∀ u v : ℤ, k * u ≡ k * v [ZMOD m] → u ≡ v [ZMOD m]) ↔ Int.gcd k m = 1) ∧
      x ≡ y [ZMOD m / Int.gcd k m] :=
  ⟨h1.add h2, h1.sub h2, h1.mul h2, fun n => h1.pow n, krajsanje_natanko hm, krajsaj hm h3⟩

example := povzetek_pravila (a := 13) (b := 3) (c := 17) (d := 7) (k := 2) (x := 3) (y := 8) (m := 10)
  (by norm_num) (by decide) (by decide) (by decide)

/-- Če je a^p ≡ 1 (mod m), je a^n ≡ a^(n mod p), pri ostanku 0 pa a^n ≡ a^p ≡ 1.
trditev: MAT-TEK-SS/kongruence#povzetek-periodicnost
besedilo: »Če je $a^p \equiv 1$, eksponent delimo s $p$; ostanku $0$ ustreza $a^p$.« -/
theorem povzetek_periodicnost {a m : ℤ} {p : ℕ} (h : a ^ p ≡ 1 [ZMOD m]) (n : ℕ) :
    a ^ n ≡ a ^ (n % p) [ZMOD m] ∧ a ^ (p * n) ≡ a ^ p [ZMOD m] := by
  constructor
  · have := perioda h (n / p) (n % p)
    rwa [Nat.div_add_mod] at this
  · have := perioda h n 0
    rw [add_zero, pow_zero] at this
    exact this.trans h.symm

example := povzetek_periodicnost (a := 7) (m := 10) (p := 4) (by decide) 222

/-- Kvadratni ostanki po modulih 3, 4 in 8 ter zadnja števka kvadrata.
trditev: MAT-TEK-SS/kongruence#povzetek-kvadratni-ostanki
besedilo: »Kvadratni ostanki: po modulu $3$ in $4$ le $0, 1$; po modulu $8$ le $0, 1, 4$; kvadrat se ne konča z $2, 3, 7, 8$.« -/
theorem povzetek_kvadratni_ostanki :
    KO 3 = {0, 1} ∧ KO 4 = {0, 1} ∧ KO 8 = {0, 1, 4} ∧
      ∀ x : ℤ, x ^ 2 % 10 ≠ 2 ∧ x ^ 2 % 10 ≠ 3 ∧ x ^ 2 % 10 ≠ 7 ∧ x ^ 2 % 10 ≠ 8 :=
  ⟨tabela_KO.1, tabela_KO.2.1, tabela_KO.2.2.2.1, zadnja_vrstica.1⟩

/-- Enačba f(x) = g(x) (x je lahko tudi par ali trojica neznank) nima rešitve, če strani po nekem modulu m za noben x
ne dasta enakega ostanka; to velja posebej, če množici ostankov obeh strani nimata skupnega elementa.
trditev: MAT-TEK-SS/kongruence#povzetek-ni-resitve
besedilo: »Enačba nima celih rešitev, če po nekem modulu strani nimata skupnega ostanka.« -/
theorem ni_resitve {X : Type*} (f g : X → ℤ) (m : ℤ) :
    ((∀ x, ¬ f x ≡ g x [ZMOD m]) → ¬ ∃ x, f x = g x) ∧
      (Disjoint (Set.range fun x => f x % m) (Set.range fun x => g x % m) → ¬ ∃ x, f x = g x) := by
  refine ⟨?_, ?_⟩
  · rintro h ⟨x, hx⟩
    exact h x (by rw [hx])
  · rintro h ⟨x, hx⟩
    exact Set.disjoint_left.1 h ⟨x, rfl⟩ ⟨x, by simp only [hx]⟩

example := (ni_resitve (fun p : ℤ × ℤ => p.1 ^ 2) (fun p => 5 * p.2 + 3) 5).1 (by
  rintro ⟨x, y⟩ h
  have h1 : x ^ 2 % 5 = (5 * y + 3) % 5 := h
  exact primer4.2.2.2.2.1 ⟨x, by omega⟩)

/-! ## Bolj natančno -/

/-- Kongruenca je ekvivalenčna relacija; vsako celo število je v natanko enem od razredov 0, 1, …, m − 1; vsota in
produkt nista odvisna od izbire predstavnika (m > 0).
trditev: MAT-TEK-SS/kongruence#razredi-ostankov
besedilo: »Relacija $\equiv \pmod{m}$ je refleksivna, simetrična in tranzitivna. Cela števila zato razpadejo na $m$ **razredov ostankov** $\{0, 1, \ldots, m - 1\}$, v vsakem so števila z istim ostankom. Računska pravila povedo, da vsota in produkt nista odvisna od izbire predstavnika razreda.« -/
theorem razredi_ostankov (m : ℕ) (hm : 0 < m) :
    Equivalence (fun a b : ℤ => a ≡ b [ZMOD m]) ∧
      (∀ a : ℤ, ∃! r : ℤ, r ∈ Finset.Icc 0 ((m : ℤ) - 1) ∧ a ≡ r [ZMOD m]) ∧
      (Finset.Icc 0 ((m : ℤ) - 1)).card = m ∧
      ∀ a b c d : ℤ, a ≡ b [ZMOD m] → c ≡ d [ZMOD m] →
        (a + c) % m = (b + d) % m ∧ (a * c) % m = (b * d) % m := by
  have hm' : (0 : ℤ) < m := by exact_mod_cast hm
  refine ⟨⟨fun a => Int.ModEq.refl a, fun h => h.symm, fun h1 h2 => h1.trans h2⟩, fun a => ?_, by simp,
    fun a b c d h1 h2 => ⟨h1.add h2, h1.mul h2⟩⟩
  have h1 := Int.emod_nonneg a hm'.ne'
  have h2 := Int.emod_lt_of_pos a hm'
  refine ⟨a % m, ⟨Finset.mem_Icc.2 ⟨h1, by omega⟩, (Int.mod_modEq a m).symm⟩, ?_⟩
  rintro r ⟨hr, h⟩
  rw [Finset.mem_Icc] at hr
  have h3 : a % m = r % m := h
  rw [h3, Int.emod_eq_of_lt hr.1 (by omega)]

example := (razredi_ostankov 5 (by norm_num)).2.2.2 47 12 8 3 (by decide) (by decide)

/-- Če je D(a, m) = 1, obstajata x, y z ax + my = 1, zato ax ≡ 1 (mod m); iz ak ≡ al sledi k ≡ l.
trditev: MAT-TEK-SS/kongruence#obratni-element
besedilo: »Če je $D(a, m) = 1$, po Bézoutovi enakosti obstajata celi $x$ in $y$, da je $ax + my = 1$. Po modulu $m$ to da $ax \equiv 1$: število $x$ je **obratni element** števila $a$. Z njim kongruenco $ak \equiv al$ pomnožimo in dobimo $k \equiv l$. Zato je krajšanje s številom, tujim modulu, dovoljeno.« -/
theorem obratni_element {a m : ℤ} (h : Int.gcd a m = 1) :
    (∃ x y : ℤ, a * x + m * y = 1 ∧ a * x ≡ 1 [ZMOD m]) ∧
      ∀ k l : ℤ, a * k ≡ a * l [ZMOD m] → k ≡ l [ZMOD m] := by
  have hb := Int.gcd_eq_gcd_ab a m
  rw [h] at hb
  have h1 : a * Int.gcdA a m ≡ 1 [ZMOD m] :=
    (definicija _ _ _).2 ⟨-Int.gcdB a m, by push_cast at hb; linarith⟩
  refine ⟨⟨_, _, by push_cast at hb; exact hb.symm, h1⟩, fun k l hkl => ?_⟩
  calc k = 1 * k := (one_mul k).symm
    _ ≡ a * Int.gcdA a m * k [ZMOD m] := h1.symm.mul_right k
    _ = Int.gcdA a m * (a * k) := by ring
    _ ≡ Int.gcdA a m * (a * l) [ZMOD m] := hkl.mul_left _
    _ = a * Int.gcdA a m * l := by ring
    _ ≡ 1 * l [ZMOD m] := h1.mul_right l
    _ = l := one_mul l

example := (obratni_element (a := 3) (m := 10) (by decide)).2 1 11 (by decide)

/-- Če je D(a, m) = 1 (m > 0), so vse potence tuje z m, obstajata i < j z a^i ≡ a^j in a^(j − i) ≡ 1.
trditev: MAT-TEK-SS/kongruence#periodicnost-potenc
besedilo: »Če je $D(a, m) = 1$, so vse potence $a^n$ tuje z $m$. Ostankov je končno mnogo, zato je $a^i \equiv a^j$ za neka $i < j$. Krajšamo z $a^i$ in dobimo $a^{j - i} \equiv 1$: zaporedje se vrne na $1$.« -/
theorem periodicnost_potenc (a : ℤ) (m : ℕ) (hm : 0 < m) (h : Int.gcd a m = 1) :
    (∀ n : ℕ, Int.gcd (a ^ n) m = 1) ∧
      ∃ i j : ℕ, i < j ∧ a ^ i ≡ a ^ j [ZMOD m] ∧ a ^ (j - i) ≡ 1 [ZMOD m] := by
  have hp : ∀ n : ℕ, Int.gcd (a ^ n) m = 1 := fun n =>
    Int.isCoprime_iff_gcd_eq_one.1 ((Int.isCoprime_iff_gcd_eq_one.2 h).pow_left)
  refine ⟨hp, ?_⟩
  obtain ⟨i, j, hij, hr⟩ := ponavljanje a m hm
  have h0 : a ^ i ≡ a ^ j [ZMOD m] := by simpa using hr 0
  refine ⟨i, j, hij, h0, ?_⟩
  refine ((obratni_element (hp i)).2 1 (a ^ (j - i)) ?_).symm
  rwa [mul_one, ← pow_add, Nat.add_sub_cancel' hij.le]

example := periodicnost_potenc 7 10 (by norm_num) (by decide)

/-- Povzetek: za m > 0 se ostanki potenc od nekega eksponenta i naprej ponavljajo s periodo p > 0; pri D(a, m) = 1 je a^p ≡ 1 za
neki p > 0 in se ponavljajo že od začetka (za vsak n).
trditev: MAT-TEK-SS/kongruence#povzetek-ponavljanje
besedilo: »Ostanki potenc se od nekega člena naprej ponavljajo s **periodo** $p$, pri $D(a, m) = 1$ že od začetka.« -/
theorem povzetek_ponavljanje (a : ℤ) (m : ℕ) (hm : 0 < m) :
    (∃ i p : ℕ, 0 < p ∧ ∀ n, i ≤ n → a ^ (n + p) ≡ a ^ n [ZMOD m]) ∧
      (Int.gcd a m = 1 → ∃ p : ℕ, 0 < p ∧ a ^ p ≡ 1 [ZMOD m] ∧ ∀ n : ℕ, a ^ (n + p) ≡ a ^ n [ZMOD m]) := by
  constructor
  · obtain ⟨i, j, hij, h⟩ := ponavljanje a m hm
    refine ⟨i, j - i, by omega, fun n hn => ?_⟩
    have := h (n - i)
    rw [show i + (n - i) = n by omega, show j + (n - i) = n + (j - i) by omega] at this
    exact this.symm
  · intro hg
    obtain ⟨-, i, j, hij, -, h⟩ := periodicnost_potenc a m hm hg
    refine ⟨j - i, by omega, h, fun n => ?_⟩
    have := perioda h 1 n
    rwa [mul_one, add_comm] at this

example := (povzetek_ponavljanje 7 10 (by norm_num)).2 (by decide)

/-- Po modulu 8 so ostanki potenc 2, 4, 0, 0, … (od tretje naprej vsi 0): ponavljanje se začne kasneje, nikoli se
ne vrne na 1.
trditev: MAT-TEK-SS/kongruence#potence-dva-po-osem
besedilo: »Če $a$ in $m$ nista tuji, se lahko ponavljanje začne šele kasneje (po modulu $8$: $2, 4, 0, 0, \ldots$).« -/
theorem potence_dva_po_osem :
    Int.gcd 2 8 ≠ 1 ∧ (2 : ℤ) ^ 1 % 8 = 2 ∧ (2 : ℤ) ^ 2 % 8 = 4 ∧ ∀ n : ℕ, (2 : ℤ) ^ (n + 3) % 8 = 0 := by
  refine ⟨by decide, by norm_num, by norm_num, fun n => ?_⟩
  rw [pow_add]
  norm_num

/-! ## Preveri se -/

/-- Kviz 1: po definiciji; 47 − 12 = 35 je večkratnik 5, obe ceni dasta ostanek 2.
trditev: MAT-TEK-SS/kongruence#kviz-1
besedilo: »Po definiciji $a \equiv b \pmod{m}$ natanko tedaj, ko $m \mid a - b$. Obe ceni dasta ostanek $2$.« -/
theorem kviz1 :
    (∀ a b m : ℤ, a ≡ b [ZMOD m] ↔ m ∣ a - b) ∧ (5 : ℤ) ∣ 47 - 12 ∧ (47 : ℤ) % 5 = 2 ∧ (12 : ℤ) % 5 = 2 :=
  ⟨definicija, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 1, napačna odgovora: količnika sta 9 in 2; razlika je 35, ne 5.
trditev: MAT-TEK-SS/kongruence#kviz-1-kolicnika
besedilo: »Količnika sta $9$ in $2$. Enak je ostanek, ne količnik.« -/
theorem kviz1_kolicnika : (47 : ℤ) / 5 = 9 ∧ (12 : ℤ) / 5 = 2 ∧ (47 : ℤ) % 5 = 12 % 5 ∧ (47 : ℤ) / 5 ≠ 12 / 5 := by
  norm_num

/-- Kviz 2: x = 0, y = 3 ustrezata 6x ≡ 6y (mod 9), a 0 ≢ 3 (mod 9).
trditev: MAT-TEK-SS/kongruence#kviz-2-protiprimer
besedilo: »Protiprimer: $x = 0$, $y = 3$ ustrezata, a $0 \not\equiv 3 \pmod{9}$. Krajšati smeš le s številom, tujim modulu.« -/
theorem kviz2_protiprimer (k m : ℤ) (hm : 0 < m) :
    6 * 0 ≡ 6 * 3 [ZMOD 9] ∧ ¬ 0 ≡ 3 [ZMOD 9] ∧
      ((∀ a b : ℤ, k * a ≡ k * b [ZMOD m] → a ≡ b [ZMOD m]) ↔ Int.gcd k m = 1) :=
  ⟨by decide, by decide, krajsanje_natanko hm⟩

example := kviz2_protiprimer 6 9 (by norm_num)

/-- Kviz 2: skupni delitelj 6 in 9 je 3, modul se zmanjša na 9/3 = 3.
trditev: MAT-TEK-SS/kongruence#kviz-2-modul
besedilo: »Prav zato, ker imata $6$ in $9$ skupni delitelj $3$, se modul pri krajšanju zmanjša na $\frac{9}{3} = 3$.« -/
theorem kviz2_modul :
    (3 : ℤ) ∣ 6 ∧ (3 : ℤ) ∣ 9 ∧ Int.gcd 6 9 = 3 ∧ (9 : ℤ) / 3 = 3 ∧
      ∀ x y : ℤ, 6 * x ≡ 6 * y [ZMOD 9] ↔ x ≡ y [ZMOD 3] :=
  ⟨by norm_num, by norm_num, by decide, by norm_num, napaka_krajsanje.2.2.2.2.2.2.2⟩

/-- Kviz 2, razlaga: splošno pravilo krajšanja, tu 9/3 = 3.
trditev: MAT-TEK-SS/kongruence#kviz-2
besedilo: »Iz $ka \equiv kb \pmod{m}$ sledi le $a \equiv b \pmod{\frac{m}{D(k, m)}}$, tu $\frac{9}{3} = 3$.« -/
theorem kviz2 {k m a b : ℤ} (hm : 0 < m) (h : k * a ≡ k * b [ZMOD m]) :
    a ≡ b [ZMOD m / Int.gcd k m] ∧ Int.gcd 6 9 = 3 ∧ (9 : ℤ) / 3 = 3 :=
  ⟨krajsaj hm h, by decide, by norm_num⟩

example := kviz2 (k := 6) (m := 9) (a := 0) (b := 3) (by norm_num) (by decide)

/-- Kviz 3: vse ostanke po modulu m obišče korak b natanko tedaj, ko je D(b, m) = 1; tu je D(4, 6) = 2.
trditev: MAT-TEK-SS/kongruence#kviz-3-tuja
besedilo: »Vse ostanke bi obiskali le, če bi bila korak in modul tuja. Tu je $D(4, 6) = 2$.« -/
theorem kviz3_tuja (m : ℕ) (hm : 0 < m) (a : ZMod m) (b : ℕ) :
    ((Set.range fun n : ℕ => a + n • (b : ZMod m)).ncard = m ↔ Nat.gcd b m = 1) ∧ Nat.gcd 4 6 = 2 := by
  refine ⟨?_, by norm_num⟩
  rw [obiskani m hm]
  constructor
  · intro h
    have hd : 0 < Nat.gcd b m := Nat.gcd_pos_of_pos_right b hm
    by_contra hc
    have : m / Nat.gcd b m < m := Nat.div_lt_self hm (by omega)
    omega
  · intro h
    rw [h, Nat.div_one]

example := kviz3_tuja 6 (by norm_num) 0 4

/-- Kviz 3: D(4, 6) = 2, obiščemo 6/2 = 3 ostanke: 0, 4 in 2.
trditev: MAT-TEK-SS/kongruence#kviz-3-ostanki
besedilo: »To je $D(4, 6)$. Obiščemo $\frac{6}{2} = 3$ ostanke: $0$, $4$ in $2$.« -/
theorem kviz3_ostanki :
    Nat.gcd 4 6 = 2 ∧ 6 / 2 = 3 ∧ {r : ℕ | ∃ n : ℕ, (0 + 4 * n) % 6 = r} = {0, 4, 2} := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  ext r
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨n, rfl⟩
    omega
  · rintro (rfl | rfl | rfl)
    · exact ⟨0, by norm_num⟩
    · exact ⟨1, by norm_num⟩
    · exact ⟨2, by norm_num⟩

/-- Kviz 3, razlaga: 0, 4, 8 ≡ 2, 12 ≡ 0; prvič se na začetek vrne po treh korakih, 6/D(4, 6) = 3.
trditev: MAT-TEK-SS/kongruence#kviz-3
besedilo: »Zaporedje $0, 4, 8 \equiv 2, 12 \equiv 0$ se vrne na začetek po treh korakih: $\frac{6}{D(4, 6)} = 3$.« -/
theorem kviz3 :
    8 ≡ 2 [ZMOD 6] ∧ 12 ≡ 0 [ZMOD 6] ∧ IsLeast {n : ℕ | 0 < n ∧ (4 * n) % 6 = 0} 3 ∧ 6 / Nat.gcd 4 6 = 3 := by
  refine ⟨by decide, by decide, ⟨by norm_num, ?_⟩, by norm_num⟩
  rintro n ⟨h1, h2⟩
  omega

/-- Kviz 4: ostanki potenc 3^n po modulu 10 so 3, 9, 7, 1 s periodo 4; 100, 41, 203, 50 dajo pri deljenju s 4
ostanke 0, 1, 3, 2, zadnje števke so 1, 3, 7, 9 (naraščajoče).
trditev: MAT-TEK-SS/kongruence#kviz-4
besedilo: »Ostanki potenc $3^n$ pri deljenju z $10$ so $3, 9, 7, 1$ in se ponavljajo s periodo $4$. Eksponenti $100$, $41$, $203$ in $50$ dajo pri deljenju s $4$ ostanke $0$, $1$, $3$ in $2$, zato so zadnje števke $1$, $3$, $7$ in $9$.« -/
theorem kviz4 :
    ((3 : ℤ) ^ 1 % 10 = 3 ∧ (3 : ℤ) ^ 2 % 10 = 9 ∧ (3 : ℤ) ^ 3 % 10 = 7 ∧ (3 : ℤ) ^ 4 % 10 = 1) ∧
      (∀ n : ℕ, 3 ^ (n + 4) ≡ 3 ^ n [ZMOD 10]) ∧
      (100 % 4 = 0 ∧ 41 % 4 = 1 ∧ 203 % 4 = 3 ∧ 50 % 4 = 2) ∧
      (3 : ℤ) ^ 100 % 10 = 1 ∧ (3 : ℤ) ^ 41 % 10 = 3 ∧ (3 : ℤ) ^ 203 % 10 = 7 ∧ (3 : ℤ) ^ 50 % 10 = 9 := by
  refine ⟨by norm_num, fun n => ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  have := perioda (a := 3) (m := 10) (p := 4) (by decide) 1 n
  rwa [mul_one, add_comm] at this

/-- Kviz 5: ostanek 2 da 1² + 1².
trditev: MAT-TEK-SS/kongruence#kviz-5-dva
besedilo: »Ostanek $2$ je mogoč: $1^2 + 1^2 = 2$.« -/
theorem kviz5_dva : (1 : ℤ) ^ 2 + 1 ^ 2 = 2 ∧ ((1 : ℤ) ^ 2 + 1 ^ 2) % 4 = 2 := by norm_num

/-- Kviz 5: ostanek 1 da 1² + 0².
trditev: MAT-TEK-SS/kongruence#kviz-5-ena
besedilo: »Ostanek $1$ je mogoč: $1^2 + 0^2 = 1$.« -/
theorem kviz5_ena : (1 : ℤ) ^ 2 + 0 ^ 2 = 1 ∧ ((1 : ℤ) ^ 2 + 0 ^ 2) % 4 = 1 := by norm_num

/-- Kviz 5, razlaga: kvadrat da po modulu 4 ostanek 0 ali 1, vsota dveh 0, 1 ali 2, nikoli 3.
trditev: MAT-TEK-SS/kongruence#kviz-5
besedilo: »Kvadrat da po modulu $4$ ostanek $0$ ali $1$, zato vsota dveh da $0$, $1$ ali $2$, nikoli $3$.« -/
theorem kviz5 :
    KO 4 = {0, 1} ∧ {r : ℤ | ∃ x y : ℤ, (x ^ 2 + y ^ 2) % 4 = r} = {0, 1, 2} ∧
      ∀ x y : ℤ, (x ^ 2 + y ^ 2) % 4 ≠ 3 := by
  refine ⟨tabela_KO.2.1, zadnja_vrstica.2, fun x y h => ?_⟩
  have : (3 : ℤ) ∈ {r : ℤ | ∃ x y : ℤ, (x ^ 2 + y ^ 2) % 4 = r} := ⟨x, y, h⟩
  rw [zadnja_vrstica.2] at this
  norm_num at this

end Evklid.Lekcije.MAT_TEK_SS.Kongruence
