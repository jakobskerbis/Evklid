/-
vir: content/lessons/MAT-TEK-SS/diofantske-enacbe.md
sha256: 7b4794b12eed8381a8ddff0ff5b25561ec95cfd8bab5978c0280b9bb8b7b02ba
Model: enačbe so v celih številih (ℤ), naloge o »naravnih številih« v ℕ (s pogojem > 0, kjer je potreben); »vse
rešitve« so dokazane kot ↔. D(a, b) = `Int.gcd a b`, b/d in a/d sta celoštevilska količnika (deljenje se izide).
Ulomki pri štafeti so v ℚ. Cene (€, tolarji) in dolžine (km) so števila brez enot. Spust je dokazan z indukcijo
(najmanjši protiprimer), korak spusta posebej.
Ni v Leanu: zgodbe (Diofant, Fermat, popotnica, štafeta) kot besedilo; risbi grafov in simulacija kot slika;
besedila nalog, vprašanja in ponujeni odgovori kviza ter vrstni red korakov; tabela simbolov; splošna navodila o
metodah (razcep, omejevanje, spust), ki so dokazana le na nalogah lekcije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.DiofantskeEnacbe

/-! ## Linearna enačba -/

/-- Vozovnice 6x + 9y = 20: pri x = 1 je y = 14/9, pri x = 2 je y = 8/9; celega y ni nikoli, ker je leva stran
deljiva s 3, 20 pa ne.
trditev: MAT-TEK-SS/diofantske-enacbe#vozovnice
besedilo: »Pri $x = 1$ dobiš $y = \frac{14}{9}$, pri $x = 2$ pa $y = \frac{8}{9}$. Celega $y$ ne dobiš nikoli. Razlog: leva stran je vedno deljiva s $3$, desna ni.« -/
theorem vozovnice :
    (∀ y : ℚ, 6 * 1 + 9 * y = 20 ↔ y = 14 / 9) ∧ (∀ y : ℚ, 6 * 2 + 9 * y = 20 ↔ y = 8 / 9) ∧
      (¬ ∃ x y : ℤ, 6 * x + 9 * y = 20) ∧ (∀ x y : ℤ, 3 ∣ 6 * x + 9 * y) ∧ ¬ (3 : ℤ) ∣ 20 := by
  refine ⟨fun y => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun y => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ?_, fun x y => ⟨2 * x + 3 * y, by ring⟩,
    by norm_num⟩
  rintro ⟨x, y, h⟩
  omega

/-- Bézoutova enakost: d = ax' + by'.
pomozno -/
theorem bezout (a b : ℤ) : ∃ x y : ℤ, a * x + b * y = Int.gcd a b :=
  ⟨Int.gcdA a b, Int.gcdB a b, (Int.gcd_eq_gcd_ab a b).symm⟩

/-- d = D(a, b) deli levo stran ax + by.
pomozno -/
theorem deli_levo (a b x y : ℤ) : (Int.gcd a b : ℤ) ∣ a * x + b * y :=
  dvd_add ((Int.gcd_dvd_left a b).mul_right x) ((Int.gcd_dvd_right a b).mul_right y)

/-- Pogoj za rešljivost.
pomozno -/
theorem resljivost (a b c : ℤ) : (∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c := by
  constructor
  · rintro ⟨x, y, rfl⟩
    exact deli_levo a b x y
  · rintro ⟨k, rfl⟩
    obtain ⟨x, y, h⟩ := bezout a b
    exact ⟨x * k, y * k, by rw [← h]; ring⟩

/-- Pogoj za rešljivost: ax + by = c ima celoštevilske rešitve natanko tedaj, ko d ∣ c; d deli levo stran; iz
d = ax' + by' dobimo rešitev z množenjem s c/d.
trditev: MAT-TEK-SS/diofantske-enacbe#pogoj-za-resljivost
besedilo: »ima celoštevilske rešitve natanko takrat, ko $d \mid c$. Če $d \nmid c$, rešitev ni, ker $d$ deli levo stran. Če $d \mid c$, z Evklidovim algoritmom nazaj zapišeš $d = ax' + by'$ in pomnožiš s $\frac{c}{d}$.« -/
theorem pogoj_za_resljivost (a b c : ℤ) :
    ((∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c) ∧ (∀ x y : ℤ, (Int.gcd a b : ℤ) ∣ a * x + b * y) ∧
      ∃ x' y' : ℤ, a * x' + b * y' = Int.gcd a b ∧
        ((Int.gcd a b : ℤ) ∣ c → a * (x' * (c / Int.gcd a b)) + b * (y' * (c / Int.gcd a b)) = c) := by
  refine ⟨resljivost a b c, deli_levo a b, ?_⟩
  obtain ⟨x, y, h⟩ := bezout a b
  refine ⟨x, y, h, fun hc => ?_⟩
  calc a * (x * (c / Int.gcd a b)) + b * (y * (c / Int.gcd a b))
      = (a * x + b * y) * (c / Int.gcd a b) := by ring
    _ = c := by rw [h, Int.mul_ediv_cancel' hc]

example := (pogoj_za_resljivost 6 9 21).2.2.choose_spec.choose_spec.2 (by decide)

/-- Simulacija: 6x + 9y = c ima celoštevilske točke natanko pri c, deljivem s 3.
trditev: MAT-TEK-SS/diofantske-enacbe#simulacija
besedilo: »celoštevilske točke pojavijo samo pri $c$, deljivem s $3$.« -/
theorem simulacija (c : ℤ) : (∃ x y : ℤ, 6 * x + 9 * y = c) ↔ 3 ∣ c := resljivost 6 9 c

/-- 7x + 4y = 50: (2, 9) je rešitev; za vsako rešitev je 7(x − 2) = 4(9 − y) in 4 ∣ x − 2; vse rešitve so
x = 2 + 4t, y = 9 − 7t.
trditev: MAT-TEK-SS/diofantske-enacbe#vlak-in-avtobus
besedilo: »Ena rešitev je $x = 2$, $y = 9$. Naj bo $(x; y)$ katerakoli druga. Odštejemo enačbi in dobimo $7(x - 2) = 4(9 - y)$. Ker sta $7$ in $4$ tuji, mora $4$ deliti $x - 2$. Torej je $x = 2 + 4t$, in ko to vstavimo, dobimo $y = 9 - 7t$ za celo število $t$.« -/
theorem vlak_in_avtobus (x y : ℤ) :
    (7 : ℤ) * 2 + 4 * 9 = 50 ∧ (7 * x + 4 * y = 50 ↔ 7 * (x - 2) = 4 * (9 - y)) ∧ Int.gcd 7 4 = 1 ∧
      ((∃ z : ℤ, 7 * (x - 2) = 4 * (9 - z)) ↔ 4 ∣ x - 2) ∧
      (7 * x + 4 * y = 50 ↔ ∃ t : ℤ, x = 2 + 4 * t ∧ y = 9 - 7 * t) := by
  refine ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by decide, ⟨?_, ?_⟩, ⟨fun h => ?_, ?_⟩⟩
  · rintro ⟨z, h⟩
    omega
  · rintro ⟨k, hk⟩
    exact ⟨9 - 7 * k, by rw [hk]; ring⟩
  · exact ⟨(x - 2) / 4, by omega, by omega⟩
  · rintro ⟨t, rfl, rfl⟩
    ring

/-- Nenegativni rešitvi enačbe 7x + 4y = 50 sta natanko (2, 9) in (6, 2).
trditev: MAT-TEK-SS/diofantske-enacbe#samo-dve
besedilo: »Z $x \geq 0$ in $y \geq 0$ sta samo dve: dve vožnji z vlakom in devet z avtobusom ali šest z vlakom in dve z avtobusom.« -/
theorem samo_dve (x y : ℤ) :
    (7 * x + 4 * y = 50 ∧ 0 ≤ x ∧ 0 ≤ y) ↔ (x = 2 ∧ y = 9) ∨ (x = 6 ∧ y = 2) := by omega

/-- Vse rešitve: če je (x₀, y₀) rešitev enačbe ax + by = c in d = D(a, b) (a, b nista obe 0), so rešitve natanko
x = x₀ + (b/d)t, y = y₀ − (a/d)t za cele t.
trditev: MAT-TEK-SS/diofantske-enacbe#vse-resitve
besedilo: »$$x = x_0 + \frac{b}{d}\,t, \quad y = y_0 - \frac{a}{d}\,t$$« -/
theorem vse_resitve {a b c x0 y0 : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (h0 : a * x0 + b * y0 = c) (x y : ℤ) :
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

example := vse_resitve (a := 6) (b := 9) (c := 21) (x0 := 2) (y0 := 1) (by norm_num) (by norm_num) 5 (-1)

/-- Vse rešitve, z besedami lekcije (isti izrek, za vsako znano rešitev).
trditev: MAT-TEK-SS/diofantske-enacbe#vse-resitve-splosno
besedilo: »V splošnem, če je $(x_0; y_0)$ ena rešitev, so vse rešitve« -/
theorem vse_resitve_splosno {a b x0 y0 : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (x y : ℤ) :
    a * x + b * y = a * x0 + b * y0 ↔
      ∃ t : ℤ, x = x0 + b / Int.gcd a b * t ∧ y = y0 - a / Int.gcd a b * t := vse_resitve hab rfl x y

example := vse_resitve_splosno (a := 7) (b := 4) (x0 := 2) (y0 := 9) (by norm_num) 6 2

/-- (2, 1) reši 6x + 9y = 21.
trditev: MAT-TEK-SS/diofantske-enacbe#dve-ena
besedilo: »Pri enačbi $6x + 9y = 21$ je $(2; 1)$ rešitev.« -/
theorem dve_ena : (6 : ℤ) * 2 + 9 * 1 = 21 := by norm_num

/-- Tudi (5, −1) reši 6x + 9y = 21; korak za x je 9/3 = 3 (ne 9), ker je D(6, 9) = 3: vse rešitve so x = 2 + 3t,
y = 1 − 2t.
trditev: MAT-TEK-SS/diofantske-enacbe#pet-minus-ena
besedilo: »Je: $6 \cdot 5 + 9 \cdot (-1) = 21$. Korak za $x$ je $3 = \frac{9}{3}$, ne $9$. Ker imata $6$ in $9$ skupni delitelj $3$, se ta pri koraku pokrajša.« -/
theorem pet_minus_ena :
    (6 : ℤ) * 5 + 9 * (-1) = 21 ∧ (3 : ℤ) = 9 / 3 ∧ Int.gcd 6 9 = 3 ∧
      ∀ x y : ℤ, 6 * x + 9 * y = 21 ↔ ∃ t : ℤ, x = 2 + 3 * t ∧ y = 1 - 2 * t :=
  ⟨by norm_num, by norm_num, by decide,
    fun x y => vse_resitve (a := 6) (b := 9) (x0 := 2) (y0 := 1) (by norm_num) (by norm_num) x y⟩

/-! ## Razcep, omejevanje, spust -/

/-- Razcep: x² − y² = 45 v naravnih številih; (x − y)(x + y) = 45; pari deliteljev z manjšim prvim faktorjem so
1·45, 3·15, 5·9; rešitve so natanko (23, 22), (9, 6), (7, 2).
trditev: MAT-TEK-SS/diofantske-enacbe#razcep
besedilo: »Pri $x^2 - y^2 = 45$ v naravnih številih velja $(x - y)(x + y) = 45$. Faktorja sta delitelja števila $45$, manjši je $x - y$. Pari $1 \cdot 45$, $3 \cdot 15$ in $5 \cdot 9$ dajo rešitve $(23; 22)$, $(9; 6)$ in $(7; 2)$. Drugih ni, ker smo pregledali vse pare deliteljev.« -/
theorem razcep (x y : ℕ) :
    ((x : ℤ) ^ 2 - (y : ℤ) ^ 2 = 45 ↔ ((x : ℤ) - y) * (x + y) = 45) ∧ (x : ℤ) - y ≤ x + y ∧
      (Nat.divisorsAntidiagonal 45).filter (fun p => p.1 ≤ p.2) = {(1, 45), (3, 15), (5, 9)} ∧
      ((x : ℤ) ^ 2 - (y : ℤ) ^ 2 = 45 ↔ (x = 23 ∧ y = 22) ∨ (x = 9 ∧ y = 6) ∨ (x = 7 ∧ y = 2)) := by
  refine ⟨by rw [show ((x : ℤ) - y) * (x + y) = (x : ℤ) ^ 2 - (y : ℤ) ^ 2 by ring], by omega, by decide,
    ⟨fun h => ?_, ?_⟩⟩
  · have hyx : y ≤ x := by
      by_contra hc
      have hc' : x < y := not_le.1 hc
      zify at hc'
      nlinarith
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hyx
    push_cast at h
    have h1 : (k : ℤ) * (2 * y + k) = 45 := by linear_combination h
    have hk : k ≤ 6 := by
      by_contra hc
      have hc' : 7 ≤ k := by omega
      zify at hc'
      nlinarith [Int.natCast_nonneg y]
    interval_cases k <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Ostanek kvadrata po modulu 4.
pomozno -/
theorem kvadrat_mod_4 (x : ℤ) : x ^ 2 % 4 = 0 ∨ x ^ 2 % 4 = 1 := by
  rcases Int.even_or_odd' x with ⟨k, rfl | rfl⟩
  · left
    have h : (2 * k) ^ 2 = 4 * k ^ 2 := by ring
    omega
  · right
    have h : (2 * k + 1) ^ 2 = 4 * (k ^ 2 + k) + 1 := by ring
    omega

/-- Omejevanje z ostanki: (2k)² = 4k², (2k + 1)² = 4k² + 4k + 1; kvadrat da po modulu 4 ostanek 0 ali 1, vsota dveh
0, 1 ali 2; 2027 ≡ 3 (mod 4), zato x² + y² = 2027 nima rešitve.
trditev: MAT-TEK-SS/diofantske-enacbe#omejevanje
besedilo: »kvadrat da pri deljenju s $4$ ostanek $0$ ali $1$ (sodo število na kvadrat je $4k^2$, liho $4k^2 + 4k + 1$), zato je vsota dveh kvadratov $0$, $1$ ali $2$ po modulu $4$. Enačba $x^2 + y^2 = 2027$ nima rešitve, ker je $2027 \equiv 3 \pmod 4$.« -/
theorem omejevanje :
    (∀ x : ℤ, x ^ 2 % 4 = 0 ∨ x ^ 2 % 4 = 1) ∧
      (∀ k : ℤ, (2 * k) ^ 2 = 4 * k ^ 2 ∧ (2 * k + 1) ^ 2 = 4 * k ^ 2 + 4 * k + 1) ∧
      (∀ x y : ℤ, (x ^ 2 + y ^ 2) % 4 = 0 ∨ (x ^ 2 + y ^ 2) % 4 = 1 ∨ (x ^ 2 + y ^ 2) % 4 = 2) ∧
      2027 ≡ 3 [ZMOD 4] ∧ ¬ ∃ x y : ℤ, x ^ 2 + y ^ 2 = 2027 := by
  refine ⟨kvadrat_mod_4, fun k => ⟨by ring, by ring⟩, fun x y => ?_, by decide, ?_⟩
  · rcases kvadrat_mod_4 x with h1 | h1 <;> rcases kvadrat_mod_4 y with h2 | h2 <;> omega
  · rintro ⟨x, y, h⟩
    rcases kvadrat_mod_4 x with h1 | h1 <;> rcases kvadrat_mod_4 y with h2 | h2 <;> omega

/-- Korak spusta: iz rešitve x² = 2y² (y > 0) sledi x = 2u, 4u² = 2y², y² = 2u², x² < 4y², x < 2y in 0 < u < y.
pomozno -/
theorem korak_spusta_resitev {x y : ℕ} (hy : 0 < y) (h : x ^ 2 = 2 * y ^ 2) :
    ∃ u : ℕ, x = 2 * u ∧ 4 * u ^ 2 = 2 * y ^ 2 ∧ y ^ 2 = 2 * u ^ 2 ∧ x ^ 2 < 4 * y ^ 2 ∧ x < 2 * y ∧ 0 < u ∧
      u < y := by
  have h2 : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow (h ▸ dvd_mul_right 2 (y ^ 2))
  obtain ⟨u, rfl⟩ := h2
  have hy2 : 0 < y ^ 2 := pow_pos hy 2
  have h3 : 4 * u ^ 2 = 2 * y ^ 2 := by rw [← h]; ring
  have h4 : u ^ 2 < y ^ 2 := by omega
  have h5 : u < y := lt_of_pow_lt_pow_left₀ 2 (Nat.zero_le y) h4
  have h6 : 0 < u := by
    rcases Nat.eq_zero_or_pos u with rfl | h6
    · omega
    · exact h6
  exact ⟨u, rfl, h3, by omega, by omega, by omega, h6, h5⟩

/-- Korak spusta: če je x² sod, je x = 2u; pri x = 2u je x² = 2y² isto kot 4u² = 2y² in isto kot y² = 2u², torej je (y; u) spet
rešitev; za y > 0 je 2y² < 4y²; x² < 4y² je isto kot x < 2y; iz rešitve (x; y) z y > 0 dobimo rešitev (y; u) z 0 < u < y.
trditev: MAT-TEK-SS/diofantske-enacbe#korak-spusta
besedilo: »Ker je $x^2$ sod, je $x$ sod, $x = 2u$. Sledi $4u^2 = 2y^2$ oziroma $y^2 = 2u^2$. Tudi $(y; u)$ je rešitev. Ker je $x^2 = 2y^2 < 4y^2$, je $x < 2y$ in zato $u < y$.« -/
theorem korak_spusta :
    (∀ x : ℕ, Even (x ^ 2) → ∃ u : ℕ, x = 2 * u) ∧
      (∀ u y : ℕ, ((2 * u) ^ 2 = 2 * y ^ 2 ↔ 4 * u ^ 2 = 2 * y ^ 2) ∧ (4 * u ^ 2 = 2 * y ^ 2 ↔ y ^ 2 = 2 * u ^ 2)) ∧
      (∀ y : ℕ, 0 < y → 2 * y ^ 2 < 4 * y ^ 2) ∧ (∀ x y : ℕ, x ^ 2 < 4 * y ^ 2 ↔ x < 2 * y) ∧
      ∀ x y : ℕ, 0 < y → x ^ 2 = 2 * y ^ 2 → ∃ u : ℕ, x = 2 * u ∧ y ^ 2 = 2 * u ^ 2 ∧ 0 < u ∧ u < y := by
  refine ⟨fun x h => ?_, fun u y => ⟨?_, ?_⟩, fun y hy => ?_, fun x y => ?_, fun x y hy h => ?_⟩
  · exact Nat.prime_two.dvd_of_dvd_pow h.two_dvd
  · rw [show (2 * u) ^ 2 = 4 * u ^ 2 by ring]
  · omega
  · have : 0 < y ^ 2 := pow_pos hy 2
    omega
  · rw [show 4 * y ^ 2 = (2 * y) ^ 2 by ring]
    exact Nat.pow_lt_pow_iff_left two_ne_zero
  · obtain ⟨u, h1, -, h3, -, -, h6, h7⟩ := korak_spusta_resitev hy h
    exact ⟨u, h1, h3, h6, h7⟩

example := korak_spusta.1 6 (by decide)

/-- Neskončni spust: x² = 2y² nima rešitve v naravnih številih (y > 0).
trditev: MAT-TEK-SS/diofantske-enacbe#spust
besedilo: »Pokažimo, da $x^2 = 2y^2$ nima rešitve v naravnih številih.« -/
theorem spust : ¬ ∃ x y : ℕ, 0 < y ∧ x ^ 2 = 2 * y ^ 2 := by
  have h : ∀ y : ℕ, 0 < y → ∀ x : ℕ, x ^ 2 ≠ 2 * y ^ 2 := by
    intro y
    induction y using Nat.strong_induction_on with
    | _ y ih =>
      intro hy x hx
      obtain ⟨u, -, -, h3, -, -, h6, h7⟩ := korak_spusta_resitev hy hx
      exact ih u h7 h6 y h3
  rintro ⟨x, y, hy, hx⟩
  exact h y hy x hx

/-- Strogo padajoče zaporedje naravnih števil se ustavi najpozneje po f(0) korakih; »ne večje« ne zadošča
(konstantno zaporedje se ne ustavi).
trditev: MAT-TEK-SS/diofantske-enacbe#strogo-padanje
besedilo: »Le strogo padajoče zaporedje naravnih števil se mora ustaviti, najpozneje po toliko korakih, kolikor je začetno število.« -/
theorem strogo_padanje (f : ℕ → ℕ) (n : ℕ) (h : ∀ i, i < n → f (i + 1) < f i) :
    n ≤ f 0 ∧ ∃ g : ℕ → ℕ, ∀ i, g (i + 1) ≤ g i := by
  refine ⟨?_, fun _ => 1, fun _ => le_rfl⟩
  have key : ∀ k, k ≤ n → f k + k ≤ f 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      have h1 := ih (by omega)
      have h2 := h k (by omega)
      omega
  have := key n le_rfl
  omega

example := strogo_padanje (fun i => 3 - i) 3 (fun i hi => by omega)

/-! ## Primer 1: 11x + 7y = 3 -/

/-- Primer 1, formula: x = x₀ + (b/d)t, y = y₀ − (a/d)t.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-1-formula
besedilo: »nato $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$« -/
theorem primer1_formula {a b c x0 y0 : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (h0 : a * x0 + b * y0 = c) (x y : ℤ) :
    a * x + b * y = c ↔ ∃ t : ℤ, x = x0 + b / Int.gcd a b * t ∧ y = y0 - a / Int.gcd a b * t :=
  vse_resitve hab h0 x y

example := primer1_formula (a := 11) (b := 7) (c := 3) (x0 := 6) (y0 := -9) (by norm_num) (by norm_num) 13 (-20)

/-- Primer 1, 1. korak: d = D(11, 7) = 1 ∣ 3, zato rešitve obstajajo.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-1-d
besedilo: »Evklidov algoritem: $11 = 1 \cdot 7 + 4$, $7 = 1 \cdot 4 + 3$, $4 = 1 \cdot 3 + 1$. Torej je $d = D(11, 7) = 1$, ki deli $3$, zato rešitve obstajajo.« -/
theorem primer1_d :
    11 = 1 * 7 + 4 ∧ 7 = 1 * 4 + 3 ∧ 4 = 1 * 3 + 1 ∧ Int.gcd 11 7 = 1 ∧ (1 : ℤ) ∣ 3 ∧
      ∃ x y : ℤ, 11 * x + 7 * y = 3 :=
  ⟨by norm_num, by norm_num, by norm_num, by decide, one_dvd _, 6, -9, by norm_num⟩

/-- Primer 1, 2. korak: veriga nazaj.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-1-nazaj
besedilo: »Nazaj: $1 = 4 - 3 = 4 - (7 - 4) = 2 \cdot 4 - 7 = 2(11 - 7) - 7 = 2 \cdot 11 - 3 \cdot 7$.« -/
theorem primer1_nazaj : (1 : ℤ) = 2 * 11 - 3 * 7 :=
  calc (1 : ℤ) = 4 - 3 := by norm_num
    _ = 4 - (7 - 4) := by norm_num
    _ = 2 * 4 - 7 := by norm_num
    _ = 2 * (11 - 7) - 7 := by norm_num
    _ = 2 * 11 - 3 * 7 := by norm_num

/-- Primer 1, 3. korak: rešitev (6, −9).
trditev: MAT-TEK-SS/diofantske-enacbe#primer-1-ena
besedilo: »Pomnožimo s $3$: $11 \cdot 6 + 7 \cdot (-9) = 3$. Ena rešitev je $x_0 = 6$, $y_0 = -9$.« -/
theorem primer1_ena : (3 : ℤ) * 2 = 6 ∧ (3 : ℤ) * (-3) = -9 ∧ (11 : ℤ) * 6 + 7 * (-9) = 3 := by norm_num

/-- Primer 1, 4. korak: d = 1, koraka sta 7/1 = 7 in 11/1 = 11.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-1-korak
besedilo: »Ker je $d = 1$, je korak za $x$ enak $7$, za $y$ pa $11$.« -/
theorem primer1_korak : (7 : ℤ) / Int.gcd 11 7 = 7 ∧ (11 : ℤ) / Int.gcd 11 7 = 11 := by decide

/-- Primer 1, odgovor: vse rešitve so x = 6 + 7t, y = −9 − 11t.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-1
besedilo: »Odgovor: vse rešitve so $x = 6 + 7t$, $y = -9 - 11t$, kjer je $t$ celo število.« -/
theorem primer1 (x y : ℤ) : 11 * x + 7 * y = 3 ↔ ∃ t : ℤ, x = 6 + 7 * t ∧ y = -9 - 11 * t :=
  vse_resitve (a := 11) (b := 7) (x0 := 6) (y0 := -9) (by norm_num) (by norm_num) x y

/-! ## Primer 2: xy = 2x + 2y -/

/-- Primer 2, 1. korak.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-2-preoblikovana
besedilo: »Enačba $xy = 2x + 2y$ preoblikovana: $xy - 2x - 2y + 4 = 4$.« -/
theorem primer2_preoblikovana (x y : ℤ) : x * y = 2 * x + 2 * y ↔ x * y - 2 * x - 2 * y + 4 = 4 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, 2. korak: razcep leve strani.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-2-razcep
besedilo: »Leva stran se razcepi: $(x - 2)(y - 2) = 4$.« -/
theorem primer2_razcep (x y : ℤ) :
    x * y - 2 * x - 2 * y + 4 = (x - 2) * (y - 2) ∧ (x * y = 2 * x + 2 * y ↔ (x - 2) * (y - 2) = 4) := by
  refine ⟨by ring, ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩⟩

/-- Primer 2, 3. korak: pri x, y ≥ 1 sta faktorja vsaj −1; če je njun produkt 4, sta oba pozitivna, ker je
(−1)·(−1) = 1 ≠ 4.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-2-predznak
besedilo: »Ker sta $x, y \geq 1$, sta faktorja vsaj $-1$. Produkt $4$ je pozitiven, zato imata faktorja isti predznak. Negativna bi morala biti oba, a $(-1) \cdot (-1) = 1 \neq 4$. Zato sta oba pozitivna.« -/
theorem primer2_predznak {x y : ℤ} (hx : 1 ≤ x) (hy : 1 ≤ y) (h : (x - 2) * (y - 2) = 4) :
    -1 ≤ x - 2 ∧ -1 ≤ y - 2 ∧ (0 < x - 2 ↔ 0 < y - 2) ∧ (-1 : ℤ) * -1 = 1 ∧ (1 : ℤ) ≠ 4 ∧ 0 < x - 2 ∧
      0 < y - 2 := by
  have h1 : 0 < x - 2 := by
    by_contra hc
    have hc' : x - 2 ≤ 0 := not_lt.1 hc
    nlinarith
  have h2 : 0 < y - 2 := by
    by_contra hc
    have hc' : y - 2 ≤ 0 := not_lt.1 hc
    nlinarith
  exact ⟨by omega, by omega, ⟨fun _ => h2, fun _ => h1⟩, by norm_num, by norm_num, h1, h2⟩

example := primer2_predznak (x := 3) (y := 6) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, 4. korak: pozitivna para z manjšim prvim faktorjem in produktom 4 sta 1·4 in 2·2, kar da (3, 6) in
(4, 4).
trditev: MAT-TEK-SS/diofantske-enacbe#primer-2-para
besedilo: »Ostaneta pozitivna para z $x - 2 \leq y - 2$: $1 \cdot 4$ da $(3; 6)$, $2 \cdot 2$ da $(4; 4)$.« -/
theorem primer2_para :
    (Nat.divisorsAntidiagonal 4).filter (fun p => p.1 ≤ p.2) = {(1, 4), (2, 2)} ∧
      ∀ x y : ℤ, (x - 2 = 1 ∧ y - 2 = 4 ↔ x = 3 ∧ y = 6) ∧ (x - 2 = 2 ∧ y - 2 = 2 ↔ x = 4 ∧ y = 4) :=
  ⟨by decide, fun x y => by omega⟩

/-- Primer 2, preizkus.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-2-preizkus
besedilo: »Preizkus: $3 \cdot 6 = 18 = 2 \cdot 3 + 2 \cdot 6$ in $4 \cdot 4 = 16 = 2 \cdot 4 + 2 \cdot 4$.« -/
theorem primer2_preizkus :
    3 * 6 = 18 ∧ 18 = 2 * 3 + 2 * 6 ∧ 4 * 4 = 16 ∧ 16 = 2 * 4 + 2 * 4 := by norm_num

/-- Primer 2, odgovor: v naravnih številih x ≤ y (x ≥ 1) ima xy = 2x + 2y natanko rešitvi (3, 6) in (4, 4).
trditev: MAT-TEK-SS/diofantske-enacbe#primer-2
besedilo: »Odgovor: območje meri $3\,\mathrm{km} \times 6\,\mathrm{km}$ ali $4\,\mathrm{km} \times 4\,\mathrm{km}$.« -/
theorem primer2 (x y : ℕ) :
    (1 ≤ x ∧ x ≤ y ∧ x * y = 2 * x + 2 * y) ↔ (x = 3 ∧ y = 6) ∨ (x = 4 ∧ y = 4) := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hx : x ≤ 4 := by
      by_contra hc
      have hc' : 5 ≤ x := by omega
      nlinarith
    interval_cases x <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-! ## Primer 3: 1/x + 1/y + 1/z = 1 -/

/-- Primer 3, formula: iz 0 < x ≤ y ≤ z sledi 1/x + 1/y + 1/z ≤ 3/x.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-3-formula
besedilo: »iz $x \leq y \leq z$ sledi $\frac{1}{x} + \frac{1}{y} + \frac{1}{z} \leq \frac{3}{x}$« -/
theorem primer3_formula {x y z : ℕ} (hx : 0 < x) (hxy : x ≤ y) (hyz : y ≤ z) :
    (1 : ℚ) / x + 1 / y + 1 / z ≤ 3 / x := by
  have hx' : (0 : ℚ) < x := by exact_mod_cast hx
  have h1 : (1 : ℚ) / y ≤ 1 / x := one_div_le_one_div_of_le hx' (by exact_mod_cast hxy)
  have h2 : (1 : ℚ) / z ≤ 1 / x := one_div_le_one_div_of_le hx' (by exact_mod_cast hxy.trans hyz)
  have h3 : (3 : ℚ) / x = 1 / x + 1 / x + 1 / x := by ring
  linarith

example := primer3_formula (x := 2) (y := 3) (z := 6) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: 1 ≤ 3/x, zato x ≤ 3; ostala deleža sta pozitivna, zato x ≥ 2.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-3-omejitev-x
besedilo: »Najmanjši imenovalec da največji ulomek: $1 \leq \frac{3}{x}$, zato $x \leq 3$. Ker morata ostali dve ekipi tudi voziti, je $x \geq 2$.« -/
theorem primer3_omejitev_x {x y z : ℕ} (hx : 0 < x) (hxy : x ≤ y) (hyz : y ≤ z)
    (h : (1 : ℚ) / x + 1 / y + 1 / z = 1) :
    (1 : ℚ) / z ≤ 1 / x ∧ (1 : ℚ) / y ≤ 1 / x ∧ (1 : ℚ) ≤ 3 / x ∧ x ≤ 3 ∧ 2 ≤ x := by
  have hx' : (0 : ℚ) < x := by exact_mod_cast hx
  have hy' : (0 : ℚ) < y := by exact_mod_cast lt_of_lt_of_le hx hxy
  have hz' : (0 : ℚ) < z := by exact_mod_cast lt_of_lt_of_le hx (hxy.trans hyz)
  have h1 : (1 : ℚ) ≤ 3 / x := h ▸ primer3_formula hx hxy hyz
  refine ⟨one_div_le_one_div_of_le hx' (by exact_mod_cast hxy.trans hyz),
    one_div_le_one_div_of_le hx' (by exact_mod_cast hxy), h1, ?_, ?_⟩
  · rw [le_div_iff₀ hx', one_mul] at h1
    exact_mod_cast h1
  · by_contra hc
    have hx1 : x = 1 := by omega
    subst hx1
    have h2 := one_div_pos.2 hy'
    have h3 := one_div_pos.2 hz'
    rw [Nat.cast_one, div_one] at h
    linarith

example := primer3_omejitev_x (x := 2) (y := 3) (z := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 2. korak (x = 2): 1/y + 1/z = 1/2, 2/y ≥ 1/2, torej y ≤ 4; 1/y < 1/2, zato y ≥ 3.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-3-x-dva
besedilo: »Primer $x = 2$: ostane $\frac{1}{y} + \frac{1}{z} = \frac{1}{2}$ in enako kot zgoraj $\frac{2}{y} \geq \frac{1}{2}$, torej $y \leq 4$. Ker je $\frac{1}{y} < \frac{1}{2}$, je $y \geq 3$.« -/
theorem primer3_x_dva {y z : ℕ} (hy : 0 < y) (hyz : y ≤ z) (h : (1 : ℚ) / 2 + 1 / y + 1 / z = 1) :
    (1 : ℚ) / y + 1 / z = 1 / 2 ∧ (2 : ℚ) / y ≥ 1 / 2 ∧ y ≤ 4 ∧ (1 : ℚ) / y < 1 / 2 ∧ 3 ≤ y := by
  have hy' : (0 : ℚ) < y := by exact_mod_cast hy
  have hz' : (0 : ℚ) < z := by exact_mod_cast lt_of_lt_of_le hy hyz
  have h1 : (1 : ℚ) / z ≤ 1 / y := one_div_le_one_div_of_le hy' (by exact_mod_cast hyz)
  have h2 : (2 : ℚ) / y = 1 / y + 1 / y := by ring
  have h3 : (1 : ℚ) / 2 ≤ 2 / y := by linarith
  have h4 := one_div_pos.2 hz'
  have h5 : (1 : ℚ) / y < 1 / 2 := by linarith
  refine ⟨by linarith, h3, ?_, h5, ?_⟩
  · rw [le_div_iff₀ hy'] at h3
    have : (y : ℚ) ≤ 4 := by linarith
    exact_mod_cast this
  · have : (2 : ℚ) < y := lt_of_one_div_lt_one_div hy' h5
    have : 2 < y := by exact_mod_cast this
    omega

example := primer3_x_dva (y := 3) (z := 6) (by norm_num) (by norm_num) (by norm_num)

/-- Enačba 1/z = 1/n za naravni n > 0 ima natanko rešitev z = n.
pomozno -/
theorem obratna (z n : ℕ) : (1 : ℚ) / z = 1 / n ↔ z = n := by
  rw [one_div, one_div, inv_inj, Nat.cast_inj]

/-- Primer 3, 3. korak: y = 3 da 1/z = 1/6, z = 6; y = 4 da z = 4.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-3-y-tri-stiri
besedilo: »$y = 3$ da $\frac{1}{z} = \frac{1}{6}$, $z = 6$. $y = 4$ da $z = 4$.« -/
theorem primer3_y_tri_stiri (z : ℕ) :
    ((1 : ℚ) / 3 + 1 / z = 1 / 2 ↔ (1 : ℚ) / z = 1 / 6) ∧ ((1 : ℚ) / 3 + 1 / z = 1 / 2 ↔ z = 6) ∧
      ((1 : ℚ) / 4 + 1 / z = 1 / 2 ↔ z = 4) := by
  have h6 := obratna z 6
  have h4 := obratna z 4
  push_cast at h6 h4
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, ?_⟩
  · rw [← h6]
    exact ⟨fun h => by linarith, fun h => by linarith⟩
  · rw [← h4]
    exact ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, 4. korak (x = 3): 1/y + 1/z = 2/3, 2/y ≥ 2/3, y ≤ 3; iz y ≥ 3 sledi y = 3 in z = 3.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-3-x-tri
besedilo: »Primer $x = 3$: $\frac{1}{y} + \frac{1}{z} = \frac{2}{3}$ in $\frac{2}{y} \geq \frac{2}{3}$, torej $y \leq 3$. Ker je $y \geq x = 3$, je $y = 3$ in $z = 3$.« -/
theorem primer3_x_tri {y z : ℕ} (hy : 3 ≤ y) (hyz : y ≤ z) (h : (1 : ℚ) / 3 + 1 / y + 1 / z = 1) :
    (1 : ℚ) / y + 1 / z = 2 / 3 ∧ (2 : ℚ) / y ≥ 2 / 3 ∧ y ≤ 3 ∧ y = 3 ∧ z = 3 := by
  have hy' : (0 : ℚ) < y := by exact_mod_cast (show 0 < y by omega)
  have h1 : (1 : ℚ) / z ≤ 1 / y := one_div_le_one_div_of_le hy' (by exact_mod_cast hyz)
  have h2 : (2 : ℚ) / y = 1 / y + 1 / y := by ring
  have h3 : (2 : ℚ) / 3 ≤ 2 / y := by linarith
  have h4 : y ≤ 3 := by
    have h5 := h3
    rw [le_div_iff₀ hy'] at h5
    have : (y : ℚ) ≤ 3 := by linarith
    exact_mod_cast this
  have h5 : y = 3 := le_antisymm h4 hy
  refine ⟨by linarith, h3, h4, h5, ?_⟩
  subst h5
  have h6 := obratna z 3
  push_cast at h6 h
  exact h6.1 (by linarith)

example := primer3_x_tri (y := 3) (z := 3) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, odgovor: naravne trojice 0 < x ≤ y ≤ z z 1/x + 1/y + 1/z = 1 so natanko (2, 3, 6), (2, 4, 4), (3, 3, 3).
trditev: MAT-TEK-SS/diofantske-enacbe#primer-3
besedilo: »Odgovor: trojice so $(2; 3; 6)$, $(2; 4; 4)$ in $(3; 3; 3)$.« -/
theorem primer3 (x y z : ℕ) :
    (0 < x ∧ x ≤ y ∧ y ≤ z ∧ (1 : ℚ) / x + 1 / y + 1 / z = 1) ↔
      (x = 2 ∧ y = 3 ∧ z = 6) ∨ (x = 2 ∧ y = 4 ∧ z = 4) ∨ (x = 3 ∧ y = 3 ∧ z = 3) := by
  constructor
  · rintro ⟨hx, hxy, hyz, h⟩
    obtain ⟨-, -, -, h3, h2⟩ := primer3_omejitev_x hx hxy hyz h
    interval_cases x
    · push_cast at h
      obtain ⟨hs, -, h4, -, h3⟩ := primer3_x_dva (by omega) hyz h
      interval_cases y
      · push_cast at hs
        exact Or.inl ⟨rfl, rfl, (primer3_y_tri_stiri z).2.1.1 hs⟩
      · push_cast at hs
        exact Or.inr (Or.inl ⟨rfl, rfl, (primer3_y_tri_stiri z).2.2.1 hs⟩)
    · push_cast at h
      obtain ⟨-, -, -, h4, h5⟩ := primer3_x_tri hxy hyz h
      exact Or.inr (Or.inr ⟨rfl, h4, h5⟩)
  · rintro (⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩) <;> norm_num

/-! ## Primer 4: x² + y² = 3z² -/

/-- Primer 4, 1. korak: x² + y² je deljivo s 3 natanko tedaj, ko sta oba kvadrata (in zato x, y) deljiva s 3.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-4-deljivost
besedilo: »Vsota dveh ostankov iz $\{0, 1\}$ je deljiva s $3$ samo, če sta oba $0$. Zato $3 \mid x$ in $3 \mid y$.« -/
theorem primer4_deljivost (x y : ℤ) :
    (∀ r ∈ ({0, 1} : Finset ℤ), ∀ s ∈ ({0, 1} : Finset ℤ), 3 ∣ r + s ↔ r = 0 ∧ s = 0) ∧
      (x ^ 2 % 3 = 0 ∨ x ^ 2 % 3 = 1) ∧ (3 ∣ x ^ 2 + y ^ 2 ↔ 3 ∣ x ∧ 3 ∣ y) := by
  have h : ∀ t : ℤ, (t % 3 = 0 ∧ t ^ 2 % 3 = 0) ∨ (t % 3 ≠ 0 ∧ t ^ 2 % 3 = 1) := by
    intro t
    have h1 : t ^ 2 % 3 = (t % 3) ^ 2 % 3 := ((Int.mod_modEq t 3).pow 2).symm
    have h2 : t % 3 = 0 ∨ t % 3 = 1 ∨ t % 3 = 2 := by omega
    rcases h2 with h2 | h2 | h2 <;> rw [h1, h2] <;> norm_num
  refine ⟨by decide, ?_, ?_⟩
  · rcases h x with h1 | h1
    · exact Or.inl h1.2
    · exact Or.inr h1.2
  · have hx := h x
    have hy := h y
    omega

example := (primer4_deljivost 3 6).1 0 (by decide) 1 (by decide)

/-- Iz (3x₁)² + (3y₁)² = 3z² sledi z² = 3(x₁² + y₁²), 3 ∣ z in z = 3z₁ (orodje za spust).
pomozno -/
theorem primer4_vstavimo_resitev {x1 y1 z : ℤ} (h : (3 * x1) ^ 2 + (3 * y1) ^ 2 = 3 * z ^ 2) :
    9 * x1 ^ 2 + 9 * y1 ^ 2 = 3 * z ^ 2 ∧ z ^ 2 = 3 * (x1 ^ 2 + y1 ^ 2) ∧ 3 ∣ z ∧ ∃ z1 : ℤ, z = 3 * z1 := by
  have h1 : z ^ 2 = 3 * (x1 ^ 2 + y1 ^ 2) := by linarith
  have h2 : (3 : ℤ) ∣ z := Int.prime_three.dvd_of_dvd_pow (h1 ▸ dvd_mul_right 3 _)
  exact ⟨by linarith, h1, h2, h2⟩

example := primer4_vstavimo_resitev (x1 := 0) (y1 := 0) (z := 0) (by norm_num)

/-- Primer 4, 2. korak: pri x = 3x₁, y = 3y₁ je enačba ista kot 9x₁² + 9y₁² = 3z² in ista kot z² = 3(x₁² + y₁²); kadar je kvadrat
t² večkratnik 3, je 3 ∣ t in t = 3t₁.
trditev: MAT-TEK-SS/diofantske-enacbe#primer-4-vstavimo
besedilo: »Vstavimo $x = 3x_1$, $y = 3y_1$: $9x_1^2 + 9y_1^2 = 3z^2$, torej $z^2 = 3(x_1^2 + y_1^2)$ in zato $3 \mid z$, $z = 3z_1$.« -/
theorem primer4_vstavimo (x1 y1 z : ℤ) :
    ((3 * x1) ^ 2 + (3 * y1) ^ 2 = 3 * z ^ 2 ↔ 9 * x1 ^ 2 + 9 * y1 ^ 2 = 3 * z ^ 2) ∧
      (9 * x1 ^ 2 + 9 * y1 ^ 2 = 3 * z ^ 2 ↔ z ^ 2 = 3 * (x1 ^ 2 + y1 ^ 2)) ∧
      ∀ w t : ℤ, t ^ 2 = 3 * w → 3 ∣ t ∧ ∃ t1 : ℤ, t = 3 * t1 := by
  refine ⟨by rw [show (3 * x1) ^ 2 + (3 * y1) ^ 2 = 9 * x1 ^ 2 + 9 * y1 ^ 2 by ring],
    ⟨fun h => by linarith, fun h => by linarith⟩, fun w t h => ?_⟩
  have h2 : (3 : ℤ) ∣ t := Int.prime_three.dvd_of_dvd_pow (h ▸ dvd_mul_right 3 _)
  exact ⟨h2, h2⟩

example := (primer4_vstavimo 1 2 6).2.2 12 6 (by norm_num)

/-- Primer 4, 3. korak: trojica (3x₁, 3y₁, 3z₁) reši enačbo natanko tedaj, ko jo reši (x₁, y₁, z₁).
trditev: MAT-TEK-SS/diofantske-enacbe#primer-4-krajsanje
besedilo: »Po krajšanju dobimo $x_1^2 + y_1^2 = 3z_1^2$.« -/
theorem primer4_krajsanje (x1 y1 z1 : ℤ) :
    (3 * x1) ^ 2 + (3 * y1) ^ 2 = 3 * (3 * z1) ^ 2 ↔ x1 ^ 2 + y1 ^ 2 = 3 * z1 ^ 2 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Spust: v vsaki celoštevilski rešitvi x² + y² = 3z² je z = 0.
pomozno -/
theorem spust_z : ∀ n : ℕ, ∀ x y z : ℤ, z.natAbs = n → x ^ 2 + y ^ 2 = 3 * z ^ 2 → z = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro x y z hn h
    by_contra hz
    obtain ⟨⟨x1, rfl⟩, ⟨y1, rfl⟩⟩ := (primer4_deljivost x y).2.2.1 ⟨z ^ 2, h⟩
    obtain ⟨-, -, -, z1, rfl⟩ := primer4_vstavimo_resitev h
    have := ih z1.natAbs (by omega) x1 y1 z1 rfl ((primer4_krajsanje x1 y1 z1).1 h)
    omega

/-- Primer 4: pri z = 3z₁ ≠ 0 je |z₁| = |z|/3 naravno število, manjše od |z|; spust da z = 0, nato x² + y² = 0 in
x = y = 0; enačba x² + y² = 3z² ima samo rešitev (0, 0, 0).
trditev: MAT-TEK-SS/diofantske-enacbe#primer-4
besedilo: »Če bi bil $z \neq 0$, bi bil $|z_1| = \frac{|z|}{3}$ naravno število, manjše od $|z|$, postopek pa bi se ponavljal brez konca. Neskončno strogo padajoče zaporedje naravnih števil ne obstaja, zato je $z = 0$. Tedaj je $x^2 + y^2 = 0$, torej $x = y = 0$.« -/
theorem primer4 :
    (∀ z1 : ℤ, 3 * z1 ≠ 0 → |z1| = |3 * z1| / 3 ∧ 0 < |z1| ∧ |z1| < |3 * z1|) ∧ (¬ ∃ f : ℕ → ℕ, StrictAnti f) ∧
      (∀ x y : ℤ, x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0) ∧
      ∀ x y z : ℤ, x ^ 2 + y ^ 2 = 3 * z ^ 2 ↔ x = 0 ∧ y = 0 ∧ z = 0 := by
  have h0 : ∀ x y : ℤ, x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0 := by
    intro x y
    constructor
    · intro h
      have hx : x ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
      have hy : y ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
      exact ⟨pow_eq_zero_iff (two_ne_zero) |>.1 hx, pow_eq_zero_iff (two_ne_zero) |>.1 hy⟩
    · rintro ⟨rfl, rfl⟩
      norm_num
  refine ⟨fun z1 hz => ?_, ?_, h0, fun x y z => ⟨fun h => ?_, ?_⟩⟩
  · have h1 : |3 * z1| = 3 * |z1| := by rw [abs_mul]; norm_num
    have h2 : 0 < |z1| := abs_pos.2 (by omega)
    omega
  · rintro ⟨f, hf⟩
    have := (strogo_padanje f (f 0 + 1) (fun i _ => hf (Nat.lt_succ_self i))).1
    omega
  · have hz := spust_z _ x y z rfl h
    subst hz
    obtain ⟨h1, h2⟩ := (h0 x y).1 (by linarith)
    exact ⟨h1, h2, rfl⟩
  · rintro ⟨rfl, rfl, rfl⟩
    norm_num

example := primer4.1 2 (by norm_num)

/-! ## Pogoste napake -/

/-- 6x + 9y = 20 nima celih rešitev, ker D(6, 9) = 3 ∤ 20.
trditev: MAT-TEK-SS/diofantske-enacbe#napaka-pogoj
besedilo: »Pri $6x + 9y = 20$ jih ni, ker $D(6, 9) = 3$ ne deli $20$.« -/
theorem napaka_pogoj : (¬ ∃ x y : ℤ, 6 * x + 9 * y = 20) ∧ Int.gcd 6 9 = 3 ∧ ¬ (3 : ℤ) ∣ 20 :=
  ⟨vozovnice.2.2.1, by decide, by norm_num⟩

/-- Pri 6x + 9y = 21 so vse rešitve x = 2 + 3t; oblika 2 + 9t zajame le vsako tretjo (t = 3s), izpusti t = 3s + 1 in
t = 3s + 2, npr. (5, −1); korak je 9/3 = 3.
trditev: MAT-TEK-SS/diofantske-enacbe#napaka-korak
besedilo: »Kdor pri $6x + 9y = 21$ piše $x = 2 + 9t$, izpusti dve tretjini rešitev, na primer $(5; -1)$. Korak je $\frac{b}{d} = 3$.« -/
theorem napaka_korak :
    (∀ s : ℤ, (∃ t : ℤ, 2 + 3 * (3 * s) = 2 + 9 * t) ∧ (¬ ∃ t : ℤ, 2 + 3 * (3 * s + 1) = 2 + 9 * t) ∧
      ¬ ∃ t : ℤ, 2 + 3 * (3 * s + 2) = 2 + 9 * t) ∧
      (∀ x y : ℤ, 6 * x + 9 * y = 21 ↔ ∃ t : ℤ, x = 2 + 3 * t ∧ y = 1 - 2 * t) ∧
      ((6 : ℤ) * 5 + 9 * (-1) = 21 ∧ ¬ ∃ t : ℤ, 5 = 2 + 9 * t) ∧ (9 : ℤ) / Int.gcd 6 9 = 3 := by
  refine ⟨fun s => ⟨⟨s, by ring⟩, ?_, ?_⟩, pet_minus_ena.2.2.2, ⟨by norm_num, ?_⟩, by decide⟩ <;>
    · rintro ⟨t, h⟩
      omega

/-- x² − y² = 12: par 3·4 ne da rešitve, 2·6 da (4, 2); v naravnih številih je to edina rešitev, v celih (z
negativnimi pari) so (±4, ±2); x − y in x + y imata vedno isto parnost.
trditev: MAT-TEK-SS/diofantske-enacbe#napaka-en-razcep
besedilo: »Ta par ne da rešitve, par $2 \cdot 6$ pa da $(4; 2)$. Pregledati moraš vse pare deliteljev, pri celih številih tudi negativne. Faktorja $x - y$ in $x + y$ imata vedno isto parnost.« -/
theorem napaka_en_razcep :
    (¬ ∃ x y : ℤ, x - y = 3 ∧ x + y = 4) ∧ (∀ x y : ℤ, x - y = 2 ∧ x + y = 6 ↔ x = 4 ∧ y = 2) ∧
      (∀ x y : ℤ, x ^ 2 - y ^ 2 = 12 ↔ (x = 4 ∨ x = -4) ∧ (y = 2 ∨ y = -2)) ∧
      ((-4 : ℤ) - (-2) = -2 ∧ (-4 : ℤ) + (-2) = -6 ∧ (-2 : ℤ) * (-6) = 12) ∧
      ∀ x y : ℤ, (x - y) % 2 = (x + y) % 2 := by
  refine ⟨?_, fun x y => by omega, fun x y => ⟨fun h => ?_, ?_⟩, by norm_num, fun x y => by omega⟩
  · rintro ⟨x, y, h1, h2⟩
    omega
  · have hx : x ^ 2 = (x.natAbs : ℤ) ^ 2 := by rw [Int.natCast_natAbs, sq_abs]
    have hy : y ^ 2 = (y.natAbs : ℤ) ^ 2 := by rw [Int.natCast_natAbs, sq_abs]
    rw [hx, hy] at h
    have hyx : y.natAbs ≤ x.natAbs := by
      by_contra hc
      have hc' : x.natAbs < y.natAbs := not_le.1 hc
      zify at hc'
      nlinarith [abs_nonneg x, abs_nonneg y, sq_abs x, sq_abs y]
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hyx
    rw [hk] at h
    push_cast at h
    have h1 : (k : ℤ) * (2 * (y.natAbs : ℤ) + k) = 12 := by push_cast; linear_combination h
    have hk3 : k ≤ 3 := by
      by_contra hc
      have hc' : 4 ≤ k := by omega
      zify at hc'
      nlinarith [Int.natCast_nonneg y.natAbs]
    generalize hY : y.natAbs = Y at *
    interval_cases k <;> omega
  · rintro ⟨rfl | rfl, rfl | rfl⟩ <;> norm_num

/-- (2, 3, 6) in (3, 3, 3) rešita 1/x + 1/y + 1/z = 1, a to nista edini: tudi (2, 4, 4) jo reši.
trditev: MAT-TEK-SS/diofantske-enacbe#napaka-nekaj-primerov
besedilo: »Če najdeš $(2; 3; 6)$ in $(3; 3; 3)$, to še ne pomeni, da drugih ni.« -/
theorem napaka_nekaj_primerov :
    (1 : ℚ) / 2 + 1 / 3 + 1 / 6 = 1 ∧ (1 : ℚ) / 3 + 1 / 3 + 1 / 3 = 1 ∧ (1 : ℚ) / 2 + 1 / 4 + 1 / 4 = 1 := by
  norm_num

/-! ## Povzetek -/

/-- Povzetek: pogoj za rešljivost.
trditev: MAT-TEK-SS/diofantske-enacbe#povzetek-pogoj
besedilo: »$ax + by = c$ je rešljiva natanko tedaj, ko $d = D(a, b)$ deli $c$.« -/
theorem povzetek_pogoj (a b c : ℤ) : (∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c := resljivost a b c

/-- Povzetek: vse rešitve.
trditev: MAT-TEK-SS/diofantske-enacbe#povzetek-vse-resitve
besedilo: »Vse rešitve: $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$, $t$ celo število.« -/
theorem povzetek_vse_resitve {a b c x0 y0 : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (h0 : a * x0 + b * y0 = c) :
    {p : ℤ × ℤ | a * p.1 + b * p.2 = c} =
      Set.range fun t : ℤ => (x0 + b / Int.gcd a b * t, y0 - a / Int.gcd a b * t) := by
  ext ⟨x, y⟩
  refine (vse_resitve hab h0 x y).trans ⟨?_, ?_⟩
  · rintro ⟨t, h1, h2⟩
    exact ⟨t, by rw [h1, h2]⟩
  · rintro ⟨t, h⟩
    exact ⟨t, (congrArg Prod.fst h).symm, (congrArg Prod.snd h).symm⟩

example := povzetek_vse_resitve (a := 6) (b := 9) (c := 21) (x0 := 2) (y0 := 1) (by norm_num) (by norm_num)

/-! ## Kot zgodba -/

/-- Kovanci za 6 in 9: vsota 6x + 9y je vedno večkratnik 3; 20 ni mogoče plačati, 21 je.
trditev: MAT-TEK-SS/diofantske-enacbe#kovanci-sest-devet
besedilo: »karkoli da in karkoli dobi nazaj, vsota je večkratnik $3$. Plačati točno $20$ je nemogoče, plačati $21$ pa je lahko.« -/
theorem kovanci_sest_devet :
    (∀ x y : ℤ, 3 ∣ 6 * x + 9 * y) ∧ (¬ ∃ x y : ℤ, 6 * x + 9 * y = 20) ∧ ∃ x y : ℤ, 6 * x + 9 * y = 21 :=
  ⟨vozovnice.2.2.2.1, vozovnice.2.2.1, 2, 1, by norm_num⟩

/-- Kovanci za 7 in 4: vsak znesek je mogoč (D(7, 4) = 1); 50 brez vračanja natanko (2, 9) ali (6, 2); štiri sedmice
so vredne toliko kot sedem štiric, 28.
trditev: MAT-TEK-SS/diofantske-enacbe#kovanci-sedem-stiri
besedilo: »Tam lahko plača vsak znesek, saj je $D(7, 4) = 1$. Za $50$ tolarjev ima brez vračanja natanko dve možnosti: $2$ sedmici in $9$ štiric ali $6$ sedmic in $2$ štirici. Od prve možnosti do druge pride tako, da doda štiri sedmice in vzame sedem štiric stran: oboje je vredno $28$ tolarjev, zato se vsota ne spremeni.« -/
theorem kovanci_sedem_stiri :
    (∀ n : ℤ, ∃ x y : ℤ, 7 * x + 4 * y = n) ∧ Int.gcd 7 4 = 1 ∧
      (∀ x y : ℕ, 7 * x + 4 * y = 50 ↔ (x = 2 ∧ y = 9) ∨ (x = 6 ∧ y = 2)) ∧ 2 + 4 = 6 ∧ 9 - 7 = 2 ∧
      4 * 7 = 28 ∧ 7 * 4 = 28 :=
  ⟨fun n => ⟨-n, 2 * n, by ring⟩, by decide, fun x y => by omega, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-! ## Korak za korakom: 19x + 8y = 5 -/

/-- 1. korak: d = 1 ∣ 5.
trditev: MAT-TEK-SS/diofantske-enacbe#postopek-d
besedilo: »Evklidov algoritem: $19 = 2 \cdot 8 + 3$, $8 = 2 \cdot 3 + 2$, $3 = 1 \cdot 2 + 1$. Torej $d = 1$, ki deli $5$.« -/
theorem postopek_d :
    19 = 2 * 8 + 3 ∧ 8 = 2 * 3 + 2 ∧ 3 = 1 * 2 + 1 ∧ Int.gcd 19 8 = 1 ∧ (1 : ℤ) ∣ 5 :=
  ⟨by norm_num, by norm_num, by norm_num, by decide, one_dvd _⟩

/-- 2. korak.
trditev: MAT-TEK-SS/diofantske-enacbe#postopek-nazaj
besedilo: »Nazaj: $1 = 3 - 2 = 3 - (8 - 2 \cdot 3) = 3 \cdot 3 - 8$.« -/
theorem postopek_nazaj :
    (1 : ℤ) = 3 - 2 ∧ (3 : ℤ) - 2 = 3 - (8 - 2 * 3) ∧ (3 : ℤ) - (8 - 2 * 3) = 3 * 3 - 8 := by norm_num

/-- 3. korak.
trditev: MAT-TEK-SS/diofantske-enacbe#postopek-vstavi
besedilo: »Vstavi $3 = 19 - 2 \cdot 8$: $1 = 3 \cdot 19 - 7 \cdot 8$.« -/
theorem postopek_vstavi :
    (3 : ℤ) = 19 - 2 * 8 ∧ 3 * ((19 : ℤ) - 2 * 8) - 8 = 3 * 19 - 7 * 8 ∧ (1 : ℤ) = 3 * 19 - 7 * 8 := by norm_num

/-- 4. korak.
trditev: MAT-TEK-SS/diofantske-enacbe#postopek-pomnozi
besedilo: »Pomnoži s $5$: $19 \cdot 15 + 8 \cdot (-35) = 5$.« -/
theorem postopek_pomnozi : (5 : ℤ) * 3 = 15 ∧ (5 : ℤ) * (-7) = -35 ∧ (19 : ℤ) * 15 + 8 * (-35) = 5 := by
  norm_num

/-- 5. korak: vse rešitve enačbe 19x + 8y = 5.
trditev: MAT-TEK-SS/diofantske-enacbe#postopek-vse
besedilo: »Vse rešitve: $x = 15 + 8t$, $y = -35 - 19t$.« -/
theorem postopek_vse (x y : ℤ) : 19 * x + 8 * y = 5 ↔ ∃ t : ℤ, x = 15 + 8 * t ∧ y = -35 - 19 * t :=
  vse_resitve (a := 19) (b := 8) (x0 := 15) (y0 := -35) (by norm_num) (by norm_num) x y

/-- 6. korak: t = −1 da (7, −16), 133 − 128 = 5.
trditev: MAT-TEK-SS/diofantske-enacbe#postopek-manjsa
besedilo: »Pri $t = -1$ dobiš rešitev z manjšimi števili: $x = 7$, $y = -16$. Preizkus: $133 - 128 = 5$.« -/
theorem postopek_manjsa :
    (15 : ℤ) + 8 * (-1) = 7 ∧ (-35 : ℤ) - 19 * (-1) = -16 ∧ (19 : ℤ) * 7 + 8 * (-16) = 133 - 128 ∧
      (133 : ℤ) - 128 = 5 := by norm_num

/-! ## Preveri se -/

/-- Kviz 1: 6x + 9y = 21 je rešljiva, npr. (2, 1).
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-1-prva
besedilo: »$D(6, 9) = 3$ deli $21$; rešitev je na primer $(2; 1)$.« -/
theorem kviz1_prva : Int.gcd 6 9 = 3 ∧ (3 : ℤ) ∣ 21 ∧ (6 : ℤ) * 2 + 9 * 1 = 21 := by
  refine ⟨by decide, by norm_num, by norm_num⟩

/-- Kviz 1: 4x + 10y = 14 je rešljiva, (1, 1).
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-1-druga
besedilo: »Oba koeficienta sta soda, a tudi $14$ je sodo: $D(4, 10) = 2$ deli $14$, rešitev je $(1; 1)$.« -/
theorem kviz1_druga :
    Even 4 ∧ Even 10 ∧ Even 14 ∧ Int.gcd 4 10 = 2 ∧ (2 : ℤ) ∣ 14 ∧ (4 : ℤ) * 1 + 10 * 1 = 14 := by
  refine ⟨by decide, by decide, by decide, by decide, by norm_num, by norm_num⟩

/-- Kviz 1: 5x + 7y = 1 je rešljiva, (3, −2); brez negativnih števil rešitve ni.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-1-tretja
besedilo: »Desna stran je majhna, a negativne rešitve so dovoljene: $(3; -2)$.« -/
theorem kviz1_tretja : (5 : ℤ) * 3 + 7 * (-2) = 1 ∧ ¬ ∃ x y : ℕ, 5 * x + 7 * y = 1 := by
  refine ⟨by norm_num, ?_⟩
  rintro ⟨x, y, h⟩
  omega

/-- Kviz 1, razlaga: D(6, 15) = 3 ∤ 20, enačba 6x + 15y = 20 nima celih rešitev; pri ostalih treh d deli desno stran.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-1
besedilo: »$D(6, 15) = 3$, število $20$ pa ni deljivo s $3$. Pri ostalih treh $d$ deli desno stran.« -/
theorem kviz1 :
    Int.gcd 6 15 = 3 ∧ ¬ (3 : ℤ) ∣ 20 ∧ (¬ ∃ x y : ℤ, 6 * x + 15 * y = 20) ∧ (Int.gcd 6 9 : ℤ) ∣ 21 ∧
      (Int.gcd 4 10 : ℤ) ∣ 14 ∧ (Int.gcd 5 7 : ℤ) ∣ 1 := by
  refine ⟨by decide, by norm_num, ?_, by decide, by decide, by decide⟩
  rintro ⟨x, y, h⟩
  omega

/-- Kviz 2: točki na oseh (0, 6) in (10, 0) sta rešitvi 3x + 5y = 30.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-2-osi
besedilo: »Pozabil si točki na oseh: $(0; 6)$ in $(10; 0)$ sta tudi rešitvi, saj je $0$ nenegativno.« -/
theorem kviz2_osi : 3 * 0 + 5 * 6 = 30 ∧ 3 * 10 + 5 * 0 = 30 ∧ 0 ≤ 0 := by norm_num

/-- Kviz 2: y je cel natanko tedaj, ko 5 ∣ 30 − 3x; x od 0 do 10 je 11.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-2-crte
besedilo: »Celi morata biti obe koordinati, $y$ pa je cel samo, če $5 \mid 30 - 3x$.« -/
theorem kviz2_crte (x : ℤ) :
    ((∃ y : ℤ, 3 * x + 5 * y = 30) ↔ 5 ∣ 30 - 3 * x) ∧ (Finset.Icc 0 10).card = 11 := by
  refine ⟨⟨?_, ?_⟩, by decide⟩
  · rintro ⟨y, h⟩
    omega
  · rintro ⟨k, h⟩
    exact ⟨k, by omega⟩

/-- Kviz 2, razlaga: nenegativne rešitve enačbe 3x + 5y = 30 so natanko (0, 6), (5, 3), (10, 0); korak je (5, −3).
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-2
besedilo: »Točke so $(0; 6)$, $(5; 3)$ in $(10; 0)$. Korak med njimi je $(5; -3)$, kot napove formula $\frac{b}{d} = 5$, $\frac{a}{d} = 3$.« -/
theorem kviz2 :
    (∀ x y : ℕ, 3 * x + 5 * y = 30 ↔ (x = 0 ∧ y = 6) ∨ (x = 5 ∧ y = 3) ∨ (x = 10 ∧ y = 0)) ∧
      ((0 : ℤ) + 5 = 5 ∧ (6 : ℤ) + -3 = 3 ∧ (5 : ℤ) + 5 = 10 ∧ (3 : ℤ) + -3 = 0) ∧
      (5 : ℤ) / Int.gcd 3 5 = 5 ∧ (3 : ℤ) / Int.gcd 3 5 = 3 :=
  ⟨fun x y => by omega, by norm_num, by decide, by decide⟩

/-- Kviz 3: korak ni b = 6, ampak 6/2 = 3.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-3-korak-b
besedilo: »Vzel si korak $b$. Skupni delitelj $2$ se pokrajša, korak je $\frac{6}{2}$.« -/
theorem kviz3_korak_b : Int.gcd 4 6 = 2 ∧ (6 : ℤ) / Int.gcd 4 6 = 6 / 2 ∧ (6 : ℤ) / 2 ≠ 6 := by decide

/-- Kviz 3: 2 je D(4, 6), korak za x je b/d = 3.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-3-delitelj
besedilo: »$2$ je $D(4, 6)$, ne korak. Korak za $x$ je $\frac{b}{d} = 3$.« -/
theorem kviz3_delitelj : Int.gcd 4 6 = 2 ∧ (6 : ℤ) / Int.gcd 4 6 = 3 := by decide

/-- Kviz 3, razlaga: vse rešitve enačbe 4x + 6y = 6 so x = 3 + 3t, y = −1 − 2t; b/d = 3, a/d = 2.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-3
besedilo: »Vse rešitve so $x = 3 + 3t$, $y = -1 - 2t$, ker sta $\frac{b}{d} = 3$ in $\frac{a}{d} = 2$.« -/
theorem kviz3 :
    (∀ x y : ℤ, 4 * x + 6 * y = 6 ↔ ∃ t : ℤ, x = 3 + 3 * t ∧ y = -1 - 2 * t) ∧
      (6 : ℤ) / Int.gcd 4 6 = 3 ∧ (4 : ℤ) / Int.gcd 4 6 = 2 :=
  ⟨fun x y => vse_resitve (a := 4) (b := 6) (x0 := 3) (y0 := -1) (by norm_num) (by norm_num) x y, by decide,
    by decide⟩

/-- Kviz 3: linearna enačba z rešitvijo (a, b nista obe 0) jih ima neskončno; pri 4x + 6y = 6 je rešitev tudi (0, 1).
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-3-neskoncno
besedilo: »Linearna enačba z rešitvijo jih ima neskončno: na primer $(0; 1)$.« -/
theorem kviz3_neskoncno {a b c x0 y0 : ℤ} (hab : a ≠ 0 ∨ b ≠ 0) (h0 : a * x0 + b * y0 = c) :
    {p : ℤ × ℤ | a * p.1 + b * p.2 = c}.Infinite ∧ (4 : ℤ) * 0 + 6 * 1 = 6 := by
  refine ⟨?_, by norm_num⟩
  refine Set.infinite_of_injective_forall_mem (f := fun t : ℤ => (x0 + b * t, y0 - a * t)) ?_ ?_
  · intro s t h
    have h1 : x0 + b * s = x0 + b * t := congrArg Prod.fst h
    have h2 : y0 - a * s = y0 - a * t := congrArg Prod.snd h
    rcases hab with h3 | h3
    · exact mul_left_cancel₀ h3 (by linarith)
    · exact mul_left_cancel₀ h3 (by linarith)
  · intro t
    change a * (x0 + b * t) + b * (y0 - a * t) = c
    linear_combination h0

example := kviz3_neskoncno (a := 4) (b := 6) (c := 6) (x0 := 3) (y0 := -1) (by norm_num) (by norm_num)

/-- Kviz 4: iz x − y = 3, x + y = 4 sledi 2x = 7, x = 3,5, kar ni naravno število.
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-4-par
besedilo: »Za izbrani par je račun pravilen: $x = 3{,}5$ ni naravno.« -/
theorem kviz4_par :
    (∀ x y : ℚ, x - y = 3 ∧ x + y = 4 ↔ x = 35 / 10 ∧ y = 5 / 10) ∧ ¬ ∃ n : ℕ, (n : ℚ) = 35 / 10 := by
  constructor
  · intro x y
    constructor
    · rintro ⟨h1, h2⟩
      constructor <;> linarith
    · rintro ⟨rfl, rfl⟩
      norm_num
  · rintro ⟨n, h⟩
    have h1 : (2 * n : ℚ) = 7 := by rw [h]; norm_num
    have h2 : 2 * n = 7 := by exact_mod_cast h1
    omega

/-- Kviz 4, razlaga: pari deliteljev 12 so 1·12, 2·6, 3·4; isto parnost ima le 2·6; edina rešitev x² − y² = 12 v
naravnih številih je (4, 2).
trditev: MAT-TEK-SS/diofantske-enacbe#kviz-4
besedilo: »Pregledati je treba vse pare deliteljev: $1 \cdot 12$, $2 \cdot 6$, $3 \cdot 4$. Faktorja morata imeti isto parnost, ustreza le $2 \cdot 6$, ki da $x = 4$, $y = 2$.« -/
theorem kviz4 :
    (Nat.divisorsAntidiagonal 12).filter (fun p => p.1 ≤ p.2) = {(1, 12), (2, 6), (3, 4)} ∧
      (Nat.divisorsAntidiagonal 12).filter (fun p => p.1 ≤ p.2 ∧ p.1 % 2 = p.2 % 2) = {(2, 6)} ∧
      ∀ x y : ℕ, (x : ℤ) ^ 2 - (y : ℤ) ^ 2 = 12 ↔ x = 4 ∧ y = 2 := by
  refine ⟨by decide, by decide, fun x y => ?_⟩
  rw [napaka_en_razcep.2.2.1]
  omega

end Evklid.Lekcije.MAT_TEK_SS.DiofantskeEnacbe
