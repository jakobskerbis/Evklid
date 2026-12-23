/-
vir: content/lessons/UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi.md
sha256: e18006f81357dbfa65c4615b2db49ecc5e049ea8ec40fce0d67c59cf37504862
Model: `ℤ_n` je `ZMod n`, polinomi so `R[X]`, `f(a)` je `f.eval a`, stopnja je `degree` (ničelni polinom ima stopnjo −∞) ali
`natDegree`. »Ostanek pri deljenju f z g je r« pomeni, da za neki q velja f = qg + r in deg r < deg g. Največji skupni
delitelj h je podan z: d deli f in g natanko tedaj, ko d deli h (h normiran). `ℤ₃[x]/(p)` je `AdjoinRoot p`. Toni so ostanki
po modulu 12 (C = 0, F = 5, E = 4, G♯ = 8), ure prav tako. V kolobarjih `ℤ₅[x]`, `ℤ₃[x]`, `ℤ₁₂[x]` je `=` enakost po modulu.
Ni v Leanu: zgodba o tonih in kodah, zgodovina, tabela intervalov (dokazana je splošna formula 12/gcd(k, 12)),
da se Evklidov algoritem vedno ustavi (dokazan je sklep o deliteljih za poljubno število korakov), Hornerjev algoritem v
splošnem, naloge brez trditve, risbe, nasveti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ALGEBRA2.KolobarjiInPolinomi

open Polynomial

/-- Ura in klavir.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#ura
besedilo: »Ura kaže $10$. Koliko bo kazala čez $5$ ur? Ne $15$, ampak $3$. Na klavirju igraš ton C in se dvigneš za $17$ poltonov. Pristaneš na tonu F, le oktavo višje, ker je $17 = 1 \cdot 12 + 5$ in je F pet poltonov nad C.« -/
theorem ura : (10 + 5 = 15 ∧ (15 : ZMod 12) = 3) ∧ 17 = 1 * 12 + 5 ∧ (0 + 17 : ZMod 12) = 0 + 5 := by decide

/-- Krog kvint obišče vse tone, velike terce le tri.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#terce
besedilo: »Če se iz C vzpenjaš po kvintah ($7$ poltonov), obiščeš vseh $12$ tonov, preden se vrneš (krog kvint). Če pa se vzpenjaš po velikih tercah ($4$ poltone), se po treh korakih vrneš na C: C, E, G$\sharp$, C. Tri terce so »nič«: $3 \cdot 4 \equiv 0 \pmod{12}$, čeprav niti $3$ niti $4$ ni nič.« -/
theorem terce : (Finset.range 12).image (fun k : ℕ => (7 * k : ZMod 12)) = Finset.univ ∧
    (∀ k : ℕ, k < 12 → 0 < k → (7 * k : ZMod 12) ≠ 0) ∧ (7 * 12 : ZMod 12) = 0 ∧
    ((0 + 4 : ZMod 12) = 4 ∧ (4 + 4 : ZMod 12) = 8 ∧ (8 + 4 : ZMod 12) = 0) ∧
    (3 * 4 : ZMod 12) = 0 ∧ (3 : ZMod 12) ≠ 0 ∧ (4 : ZMod 12) ≠ 0 := by decide

example := terce.2.1 1 (by norm_num) (by norm_num)

/-- Rešitve x² ≡ 1 (mod 12) so ničle polinoma x² − 1; to so 1, 5, 7, 11.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#nicle-12
besedilo: »$x^2 \equiv 1 \pmod{12}$, torej ničle polinoma $x^2 - 1$« -/
theorem nicle_12 : (∀ x : ZMod 12, x ^ 2 = 1 ↔ (X ^ 2 - 1 : (ZMod 12)[X]).eval x = 0) ∧
    Finset.univ.filter (fun x : ZMod 12 => x ^ 2 = 1) = {1, 5, 7, 11} := by
  refine ⟨fun x => ?_, by decide⟩
  simp [sub_eq_zero]

/-- Kvadrat 5.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kvadrat-5
besedilo: »$5^2 = 25 = 2 \cdot 12 + 1$,« -/
theorem kvadrat_5 : 5 ^ 2 = 25 ∧ 25 = 2 * 12 + 1 := by norm_num

/-- Kvadrat 7.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kvadrat-7
besedilo: »$7^2 = 49 = 4 \cdot 12 + 1$,« -/
theorem kvadrat_7 : 7 ^ 2 = 49 ∧ 49 = 4 * 12 + 1 := by norm_num

/-- Kvadrat 11.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kvadrat-11
besedilo: »$11^2 = 121 = 10 \cdot 12 + 1$.« -/
theorem kvadrat_11 : 11 ^ 2 = 121 ∧ 121 = 10 * 12 + 1 := by norm_num

/-- Kolobar: zakoni in primeri.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kolobar
besedilo: »**2. Kolobar.** **Kolobar** je množica $R$ z dvema operacijama, $+$ in $\cdot$, pri čemer je $(R, +)$ Abelova grupa, množenje je asociativno in velja distributivnost $a(b + c) = ab + ac$, $(a + b)c = ac + bc$. Večinoma bomo delali s **komutativnimi kolobarji z enico** ($ab = ba$, obstaja $1$). Primeri: cela števila $\mathbb{Z}$; ostanki $\mathbb{Z}_n = \{0, 1, \dots, n-1\}$ z računanjem po modulu $n$; polinomi $R[x]$ s koeficienti iz $R$. Kvadratne matrike tvorijo kolobar, ki ni komutativen.« -/
theorem kolobar : (∀ (R : Type) [Ring R] (a b c : R), a + b = b + a ∧ (a + b) + c = a + (b + c) ∧ a + 0 = a ∧ a + -a = 0 ∧
      (a * b) * c = a * (b * c) ∧ a * (b + c) = a * b + a * c ∧ (a + b) * c = a * c + b * c) ∧
    (∀ (R : Type) [CommRing R] (a b : R) (p q : R[X]), a * b = b * a ∧ 1 * a = a ∧ p * q = q * p) ∧
    (∀ a b : ℤ, a * b = b * a) ∧
    (∀ (n : ℕ) (a b : Fin (n + 1)), ((a + b : Fin (n + 1)) : ℕ) = (a + b) % (n + 1) ∧
      ((a * b : Fin (n + 1)) : ℕ) = a * b % (n + 1)) ∧
    ∃ A B : Matrix (Fin 2) (Fin 2) ℤ, A * B ≠ B * A :=
  ⟨fun R _ a b c => ⟨add_comm a b, add_assoc a b c, add_zero a, add_neg_cancel a, mul_assoc a b c, mul_add a b c,
    add_mul a b c⟩, fun R _ a b p q => ⟨mul_comm a b, one_mul a, mul_comm p q⟩, mul_comm,
    fun n a b => ⟨Fin.val_add a b, Fin.val_mul a b⟩, !![0, 1; 0, 0], !![0, 0; 1, 0], by decide⟩

/-- Delitelj niča, cel kolobar, obrnljiv element.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delitelj-nica
besedilo: »Element $a \neq 0$ je **delitelj niča**, če obstaja $b \neq 0$ z $ab = 0$. V $\mathbb{Z}_{12}$ sta to na primer $3$ in $4$ (tri velike terce). Komutativen kolobar brez deliteljev niča (in z $1 \neq 0$) je **cel kolobar**. Element $a$ je **obrnljiv** (enota), če obstaja $b$ z $ab = 1$.« -/
theorem delitelj_nica : ((3 : ZMod 12) ≠ 0 ∧ (4 : ZMod 12) ≠ 0 ∧ (3 * 4 : ZMod 12) = 0) ∧
    ∀ (R : Type) [CommRing R], (IsDomain R ↔ (1 : R) ≠ 0 ∧ ¬ ∃ a : R, a ≠ 0 ∧ ∃ b : R, b ≠ 0 ∧ a * b = 0) ∧
      ∀ a : R, IsUnit a ↔ ∃ b, a * b = 1 := by
  refine ⟨by decide, fun R _ => ⟨⟨fun h => ⟨one_ne_zero, ?_⟩, fun ⟨h1, h⟩ => ?_⟩, fun a => isUnit_iff_exists_inv⟩⟩
  · rintro ⟨a, ha, b, hb, hab⟩
    exact (mul_ne_zero ha hb) hab
  · have : Nontrivial R := ⟨1, 0, h1⟩
    have : NoZeroDivisors R := ⟨fun {a b} hab => by
      by_contra hc
      rw [not_or] at hc
      exact h ⟨a, hc.1, b, hc.2, hab⟩⟩
    exact NoZeroDivisors.to_isDomain R

/-- Obrnljivost po modulu n; sicer delitelj niča.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#obrnljivost
besedilo: »V splošnem je $k$ obrnljiv v $\mathbb{Z}_n$ natanko tedaj, ko je $\gcd(k, n) = 1$. Sicer je (pri $k \not\equiv 0$) delitelj niča.« -/
theorem obrnljivost (n k : ℕ) (hn : 0 < n) : (IsUnit (k : ZMod n) ↔ Nat.gcd k n = 1) ∧
    (Nat.gcd k n ≠ 1 → (k : ZMod n) ≠ 0 → ∃ b : ZMod n, b ≠ 0 ∧ (k : ZMod n) * b = 0) := by
  refine ⟨ZMod.isUnit_iff_coprime k n, fun hd _ => ?_⟩
  have hg : 0 < Nat.gcd k n := Nat.gcd_pos_of_pos_right k hn
  obtain ⟨a, ha⟩ := Nat.gcd_dvd_left k n
  obtain ⟨b, hb⟩ := Nat.gcd_dvd_right k n
  have hb0 : 0 < b := Nat.pos_of_ne_zero fun h => by rw [h, mul_zero] at hb; omega
  refine ⟨(b : ZMod n), fun h => ?_, ?_⟩
  · have h1 := Nat.le_of_dvd hb0 ((ZMod.natCast_eq_zero_iff b n).1 h)
    have h2 : 2 * b ≤ Nat.gcd k n * b := Nat.mul_le_mul_right b (by omega)
    omega
  · rw [← Nat.cast_mul, ZMod.natCast_eq_zero_iff]
    exact ⟨a, by conv_lhs => rw [ha]
                 conv_rhs => rw [hb]
                 ring⟩

example := (obrnljivost 12 3 (by norm_num)).2 (by norm_num) (by decide)

/-- Razstavitev razlike kvadratov.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#razlika-kvadratov
besedilo: »$x^2 - 1 = (x - 1)(x + 1)$.« -/
theorem razlika_kvadratov {R : Type*} [CommRing R] (x : R) : x ^ 2 - 1 = (x - 1) * (x + 1) := by ring

/-- Sklep iz produkta velja le brez deliteljev niča.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#sklep-nic
besedilo: »Iz $(x - 1)(x + 1) = 0$ bi radi sklepali $x - 1 = 0$ ali $x + 1 = 0$. To sme le kolobar brez deliteljev niča. Pri $x = 5$ je $(5 - 1)(5 + 1) = 4 \cdot 6 = 24 \equiv 0 \pmod{12}$, čeprav nobeden od faktorjev ni nič.« -/
theorem sklep_nic : (∀ (R : Type) [CommRing R], (∀ a b : R, a * b = 0 → a = 0 ∨ b = 0) →
      ∀ x : R, (x - 1) * (x + 1) = 0 → x - 1 = 0 ∨ x + 1 = 0) ∧
    (5 - 1 : ZMod 12) * (5 + 1) = 4 * 6 ∧ 4 * 6 = 24 ∧ (24 : ZMod 12) = 0 ∧ (5 - 1 : ZMod 12) ≠ 0 ∧ (5 + 1 : ZMod 12) ≠ 0 :=
  ⟨fun _ _ h x hx => h _ _ hx, by decide, by decide, by decide, by decide, by decide⟩

example := sklep_nic.1 ℤ (fun _ _ h => mul_eq_zero.1 h) 1 (by norm_num)

/-- Pomožno: ℤ_n je polje natanko za praštevilo n.
pomozno -/
theorem polje_iff (n : ℕ) : IsField (ZMod n) ↔ n.Prime := by
  constructor
  · intro hF
    by_contra hp
    rcases Nat.lt_or_ge n 2 with h | h
    · interval_cases n
      · exact Int.not_isField hF
      · obtain ⟨x, y, hxy⟩ := hF.exists_pair_ne
        exact hxy (Subsingleton.elim (α := ZMod 1) x y)
    · obtain ⟨m, ⟨k, hk⟩, h2, hm⟩ := Nat.exists_dvd_of_not_prime2 h hp
      have hm0 : (m : ZMod n) ≠ 0 := fun h0 => by
        have := Nat.le_of_dvd (by omega) ((ZMod.natCast_eq_zero_iff m n).1 h0); omega
      have hk1 : 0 < k := Nat.pos_of_ne_zero fun h0 => by rw [h0] at hk; omega
      obtain ⟨b, hb⟩ := hF.mul_inv_cancel hm0
      have h0 : (m : ZMod n) * k = 0 := by rw [← Nat.cast_mul, ← hk]; simp
      have h3 : (k : ZMod n) = 0 := by
        calc (k : ZMod n) = (m * b) * k := by rw [hb, one_mul]
          _ = b * (m * k) := by ring
          _ = 0 := by rw [h0, mul_zero]
      have h4 := Nat.le_of_dvd hk1 ((ZMod.natCast_eq_zero_iff k n).1 h3)
      have h5 : 2 * k ≤ m * k := Nat.mul_le_mul_right k h2
      omega
  · intro hp
    have : Fact n.Prime := ⟨hp⟩
    exact Field.toIsField _

/-- Polje je cel kolobar; ℤ_n je polje natanko pri praštevilu.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#polje
besedilo: »**4. Polje.** **Polje** je komutativen kolobar z $1 \neq 0$, v katerem je **vsak** neničelen element obrnljiv. Primeri: $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{C}$ in $\mathbb{Z}_p$ za praštevilo $p$. Vsako polje je cel kolobar: iz $ab = 0$ in $a \neq 0$ dobiš $b = a^{-1}ab = 0$. Kolobar $\mathbb{Z}_n$ je polje natanko tedaj, ko je $n$ praštevilo; $\mathbb{Z}_{12}$ ni polje, $\mathbb{Z}_{13}$ je.« -/
theorem polje : (∀ (R : Type) [CommRing R], IsField R ↔ (1 : R) ≠ 0 ∧ ∀ a : R, a ≠ 0 → IsUnit a) ∧
    (IsField ℚ ∧ IsField ℝ ∧ IsField ℂ) ∧
    (∀ (F : Type) [Field F] (a b : F), a * b = 0 → a ≠ 0 → b = a⁻¹ * (a * b) ∧ a⁻¹ * (a * b) = 0) ∧
    (∀ n : ℕ, IsField (ZMod n) ↔ n.Prime) ∧ ¬ IsField (ZMod 12) ∧ IsField (ZMod 13) := by
  refine ⟨fun R _ => ⟨fun h => ?_, fun ⟨h1, h⟩ => ?_⟩, ⟨Field.toIsField _, Field.toIsField _, Field.toIsField _⟩,
    fun F _ a b h ha => ⟨by field_simp, by rw [h, mul_zero]⟩, polje_iff, fun h => ?_, (polje_iff 13).2 (by norm_num)⟩
  · refine ⟨fun h10 => ?_, fun a ha => isUnit_iff_exists_inv.2 (h.mul_inv_cancel ha)⟩
    obtain ⟨x, y, hxy⟩ := h.exists_pair_ne
    exact hxy (by rw [← one_mul x, ← one_mul y, h10, zero_mul, zero_mul])
  · exact ⟨⟨1, 0, h1⟩, mul_comm, fun {a} ha => isUnit_iff_exists_inv.1 (h a ha)⟩
  · exact absurd ((polje_iff 12).1 h) (by norm_num)

example := polje.2.2.1 ℚ 1 0 (by norm_num) (by norm_num)

/-- Pomožno: enoličnost kvocienta in ostanka nad celim kolobarjem.
pomozno -/
theorem enolicno {R : Type*} [CommRing R] [IsDomain R] {f g q₀ r₀ : R[X]} (h : f = q₀ * g + r₀)
    (hd : r₀.degree < g.degree) (q r : R[X]) : (f = q * g + r ∧ r.degree < g.degree) ↔ q = q₀ ∧ r = r₀ := by
  constructor
  · rintro ⟨h1, h2⟩
    have e : (q - q₀) * g = r₀ - r := by linear_combination h1.symm.trans h
    have hq : q - q₀ = 0 := by
      by_contra hne
      have h3 : g.degree ≤ ((q - q₀) * g).degree := by
        rw [mul_comm]; exact degree_le_mul_left g hne
      rw [e] at h3
      exact absurd (h3.trans_lt ((degree_sub_le _ _).trans_lt (max_lt hd h2))) (lt_irrefl _)
    have hq := sub_eq_zero.1 hq
    exact ⟨hq, by rw [hq] at h1; exact add_left_cancel (h1.symm.trans h)⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨h, hd⟩

/-- Pomožno: obstoj in enoličnost deljenja nad poljem.
pomozno -/
theorem deljenje_eno {F : Type*} [Field F] (f g : F[X]) (hg : g ≠ 0) :
    ∃! p : F[X] × F[X], f = p.1 * g + p.2 ∧ p.2.degree < g.degree := by
  have h : f = f / g * g + f % g := by rw [mul_comm]; exact (EuclideanDomain.div_add_mod f g).symm
  have hd : (f % g).degree < g.degree := EuclideanDomain.mod_lt f hg
  exact ⟨(f / g, f % g), ⟨h, hd⟩, fun p hp => Prod.ext_iff.2 ((enolicno h hd p.1 p.2).1 hp)⟩

/-- Deljenje polinomov z ostankom: q in r obstajata in sta enolična.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#deljenje
besedilo: »Naj bo $F$ polje in $f, g \in F[x]$, $g \neq 0$. Potem obstajata **enolično** določena $q, r \in F[x]$, da je« -/
theorem deljenje {F : Type*} [Field F] (f g : F[X]) (hg : g ≠ 0) :
    ∃! p : F[X] × F[X], f = p.1 * g + p.2 ∧ p.2.degree < g.degree := deljenje_eno f g hg

example := deljenje (X : ℚ[X]) 1 one_ne_zero

/-- Zapis deljenja z ostankom; pri danih f, g določa kvocient in ostanek.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#deljenje-zapis
besedilo: »$$f = q\,g + r, \qquad \deg r < \deg g.$$« -/
theorem deljenje_zapis {F : Type*} [Field F] (f g q r : F[X]) (hg : g ≠ 0) :
    (f = q * g + r ∧ r.degree < g.degree) ↔ q = f / g ∧ r = f % g :=
  enolicno (by rw [mul_comm]; exact (EuclideanDomain.div_add_mod f g).symm) (EuclideanDomain.mod_lt f hg) q r

example := deljenje_zapis (X : ℚ[X]) 1 0 0 one_ne_zero

/-- V ℤ[x] deljenje x² z 2x ne gre; g deli f natanko pri ostanku 0.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#deljenje-z
besedilo: »V $\mathbb{Z}[x]$ na primer $x^2$ z $2x$ ne gre, ker $\tfrac12 \notin \mathbb{Z}$. Pravimo, da $g$ **deli** $f$ ($g \mid f$), če je $r = 0$.« -/
theorem deljenje_z : (¬ ∃ q r : ℤ[X], X ^ 2 = q * (2 * X) + r ∧ r.degree < (2 * X : ℤ[X]).degree) ∧
    (¬ ∃ z : ℤ, (z : ℚ) = 1 / 2) ∧
    ∀ (F : Type) [Field F] (f g q r : F[X]), f = q * g + r → r.degree < g.degree → (g ∣ f ↔ r = 0) := by
  refine ⟨?_, ?_, fun F _ f g q r h hd => ⟨fun ⟨k, hk⟩ => ?_, fun h0 => ⟨q, by rw [h, h0]; ring⟩⟩⟩
  · rintro ⟨q, r, h, hd⟩
    have h1 : (2 * X : ℤ[X]).degree = 1 := by compute_degree!
    rw [h1] at hd
    have hr : r.coeff 2 = 0 := coeff_eq_zero_of_degree_lt (hd.trans (by norm_num))
    have h2 := congrArg (fun p : ℤ[X] => p.coeff 2) h
    rw [show q * (2 * X) = C 2 * (q * X) by rw [show (C 2 : ℤ[X]) = 2 from rfl]; ring] at h2
    simp only [coeff_add, coeff_C_mul, coeff_mul_X, hr, coeff_X_pow_self] at h2
    omega
  · rintro ⟨z, hz⟩
    have : (2 * z : ℚ) = 1 := by rw [hz]; norm_num
    have : 2 * z = 1 := by exact_mod_cast this
    omega
  · exact ((enolicno (q₀ := k) (r₀ := 0) (by rw [hk]; ring) (by
      rw [degree_zero]; exact lt_of_le_of_lt bot_le hd) q r).1 ⟨h, hd⟩).2

example := deljenje_z.2.2 ℚ X 1 X 0 (by ring) (by simp)

/-- Stopnja produkta nad celim kolobarjem; v ℤ₁₂[x] ne velja.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#stopnja-produkta
besedilo: »Nad celim kolobarjem velja $\deg(fg) = \deg f + \deg g$, ker se vodilna koeficienta ne moreta zmnožiti v nič. V $\mathbb{Z}_{12}[x]$ to ne drži: $(2x)(6x) = 12x^2 \equiv 0$.« -/
theorem stopnja_produkta : (∀ (R : Type) [CommRing R] [IsDomain R] (f g : R[X]), (f * g).degree = f.degree + g.degree ∧
      (f * g).leadingCoeff = f.leadingCoeff * g.leadingCoeff) ∧
    (2 * X : (ZMod 12)[X]) * (6 * X) = 12 * X ^ 2 ∧ (12 * X ^ 2 : (ZMod 12)[X]) = 0 := by
  have h : (12 : (ZMod 12)[X]) = 0 := by exact_mod_cast CharP.cast_eq_zero (ZMod 12)[X] 12
  exact ⟨fun _ _ _ f g => ⟨degree_mul, leadingCoeff_mul f g⟩, by ring, by rw [h, zero_mul]⟩

/-- Pomožno: stopnja ostanka pri deljenju z x − a.
pomozno -/
theorem st_konst {R : Type*} [CommRing R] [Nontrivial R] (a c : R) : (C c : R[X]).degree < (X - C a).degree := by
  rw [degree_X_sub_C]; exact degree_C_le.trans_lt (by norm_num)

/-- Izrek o ostanku in posledica.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izrek-o-ostanku
besedilo: »**Izrek o ostanku:** ostanek pri deljenju $f$ z $x - a$ je število $f(a)$. Dokaz: $f = q(x)(x - a) + r$ s konstanto $r$; vstavi $x = a$. Posledica: $a$ je ničla $f$ natanko tedaj, ko $(x - a) \mid f$.« -/
theorem izrek_o_ostanku {F : Type*} [Field F] (f : F[X]) (a : F) :
    (∀ q r : F[X], f = q * (X - C a) + r → r.degree < (X - C a).degree → r = C (f.eval a)) ∧
    (∀ (q : F[X]) (r : F), f = q * (X - C a) + C r → f.eval a = q.eval a * 0 + r) ∧
    (∃ q : F[X], f = q * (X - C a) + C (f.eval a)) ∧ (f.eval a = 0 ↔ X - C a ∣ f) := by
  have h : f = f /ₘ (X - C a) * (X - C a) + C (f.eval a) := by
    rw [mul_comm, ← modByMonic_X_sub_C_eq_C_eval, add_comm]; exact (modByMonic_add_div f _).symm
  refine ⟨fun q r h1 h2 => ((enolicno h (st_konst a _) q r).1 ⟨h1, h2⟩).2, fun q r h1 => ?_, ⟨_, h⟩, dvd_iff_isRoot.symm⟩
  conv_lhs => rw [h1]
  simp

example := (izrek_o_ostanku (X : ℚ[X]) 0).1 1 0 (by simp) (by simp)

/-- Pomožno: število ničel nad celim kolobarjem.
pomozno -/
theorem st_nicel {R : Type*} [CommRing R] [IsDomain R] (f : R[X]) (hf : f ≠ 0) (S : Finset R)
    (hS : ∀ x ∈ S, f.eval x = 0) : S.card ≤ f.natDegree := by
  classical
  have h : S ⊆ f.roots.toFinset := fun x hx => by simpa [hf] using hS x hx
  exact (Finset.card_le_card h).trans ((Multiset.toFinset_card_le _).trans (card_roots' f))

/-- Pomožno: druga ničla je ničla kvocienta.
pomozno -/
theorem druga_nicla {R : Type*} [CommRing R] [IsDomain R] (f q : R[X]) (a b : R) (h : f = q * (X - C a))
    (hb : b ≠ a) (h0 : f.eval b = 0) : 0 = q.eval b * (b - a) ∧ b - a ≠ 0 ∧ q.eval b = 0 := by
  have h1 : q.eval b * (b - a) = 0 := by rw [← h0, h]; simp
  exact ⟨h1.symm, sub_ne_zero.2 hb, (mul_eq_zero.1 h1).resolve_right (sub_ne_zero.2 hb)⟩

/-- Pomožno: ničla odcepi faktor, stopnja pade za 1.
pomozno -/
theorem odcepi {R : Type*} [CommRing R] [IsDomain R] (f : R[X]) (hf : f ≠ 0) (a : R) (h : f.eval a = 0) :
    ∃ q : R[X], f = q * (X - C a) ∧ q.natDegree = f.natDegree - 1 ∧ q ≠ 0 := by
  obtain ⟨q, hq⟩ := dvd_iff_isRoot.2 h
  have hq0 : q ≠ 0 := fun h0 => hf (by rw [hq, h0, mul_zero])
  refine ⟨q, by rw [hq]; ring, ?_, hq0⟩
  rw [hq, natDegree_mul (X_sub_C_ne_zero a) hq0, natDegree_X_sub_C]; omega

/-- Največ n ničel nad celim kolobarjem, s korakom dokaza; v ℤ₁₂ sklep odpove.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#najvec-nicel
besedilo: »Če je $F$ polje (ali cel kolobar) in $f \neq 0$ stopnje $n$, ima $f$ **največ $n$ ničel**. Vsaka ničla $a$ odcepi faktor $x - a$ in stopnja pade za $1$. Pišimo $f = q\,(x - a)$. Za drugo ničlo $b \neq a$ velja $0 = f(b) = q(b)(b - a)$. Ker je $b - a \neq 0$ in deliteljev niča ni, je $q(b) = 0$: vse ostale ničle $f$ so ničle $q$, ki ima stopnjo $n - 1$. V $\mathbb{Z}_{12}$ prav ta korak odpove.« -/
theorem najvec_nicel : (∀ (R : Type) [CommRing R] [IsDomain R] (f : R[X]), f ≠ 0 →
      (∀ S : Finset R, (∀ x ∈ S, f.eval x = 0) → S.card ≤ f.natDegree) ∧
      ∀ a, f.eval a = 0 → ∃ q : R[X], f = q * (X - C a) ∧ q.natDegree = f.natDegree - 1 ∧
        ∀ b, b ≠ a → f.eval b = 0 → 0 = q.eval b * (b - a) ∧ b - a ≠ 0 ∧ q.eval b = 0) ∧
    ((X ^ 2 - 1 : (ZMod 12)[X]) = (X + 1) * (X - C 1) ∧ ((5 + 1) * (5 - 1) : ZMod 12) = 0 ∧ (5 - 1 : ZMod 12) ≠ 0 ∧
      (X + 1 : (ZMod 12)[X]).eval 5 ≠ 0) := by
  refine ⟨fun R _ _ f hf => ⟨st_nicel f hf, fun a ha => ?_⟩, by rw [C_1]; ring, by decide, by decide, ?_⟩
  · obtain ⟨q, h1, h2, -⟩ := odcepi f hf a ha
    exact ⟨q, h1, h2, fun b hb h0 => druga_nicla f q a b h1 hb h0⟩
  · rw [eval_add, eval_X, eval_one]; decide

example := ((najvec_nicel.1 ℚ X X_ne_zero).2 0 (by simp))

/-- V ℤ₁₃ ima x² − 1 natanko dve ničli.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#trinajst
besedilo: »Natanko dve, $1$ in $12$. $\mathbb{Z}_{13}$ je polje, zato ima polinom stopnje $2$ največ dve ničli, in $1$ ter $12 \equiv -1$ sta očitno ničli.« -/
theorem trinajst : Finset.univ.filter (fun x : ZMod 13 => x ^ 2 = 1) = {1, 12} ∧ IsField (ZMod 13) ∧
    (12 : ZMod 13) = -1 := ⟨by decide, (polje_iff 13).2 (by norm_num), by decide⟩

/-- Obrnljivost in inverz s kongruenco.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#inverz-kongruenca
besedilo: »$a$ je obrnljiv v $\mathbb{Z}_n \iff \gcd(a, n) = 1$; inverz: $ab \equiv 1 \pmod n$« -/
theorem inverz_kongruenca (a n : ℕ) : (IsUnit (a : ZMod n) ↔ Nat.gcd a n = 1) ∧
    ∀ b : ℕ, (a : ZMod n) * b = 1 ↔ a * b ≡ 1 [MOD n] := by
  refine ⟨ZMod.isUnit_iff_coprime a n, fun b => ?_⟩
  rw [← ZMod.natCast_eq_natCast_iff]; push_cast; rfl

/-- 7 je obrnljiv v ℤ₁₂.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#sedem-1
besedilo: »$\gcd(7, 12) = 1$, zato inverz obstaja.« -/
theorem sedem_1 : Nat.gcd 7 12 = 1 ∧ ∃ b : ZMod 12, 7 * b = 1 := by decide

/-- Kandidat 5 ne ustreza.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#sedem-2
besedilo: »Preizkusimo kandidate med obrnljivimi elementi $1, 5, 7, 11$: $7 \cdot 5 = 35 = 2 \cdot 12 + 11$, ne ustreza.« -/
theorem sedem_2 : Finset.univ.filter (fun a : ZMod 12 => ∃ b, a * b = 1) = {1, 5, 7, 11} ∧ 7 * 5 = 35 ∧
    35 = 2 * 12 + 11 ∧ (7 * 5 : ZMod 12) ≠ 1 := by decide

/-- 7 je sam sebi inverz.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#sedem-3
besedilo: »$7 \cdot 7 = 49 = 4 \cdot 12 + 1$, torej $7 \cdot 7 \equiv 1 \pmod{12}$.« -/
theorem sedem_3 : 7 * 7 = 49 ∧ 49 = 4 * 12 + 1 ∧ 7 * 7 ≡ 1 [MOD 12] := by decide

local notation "f₁" => (X ^ 4 - 3 * X ^ 3 + 2 * X + 5 : ℝ[X])
local notation "g₁" => (X ^ 2 - X + 1 : ℝ[X])

/-- Zapis deljenja in ostanek pri x − a.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#zapis-deljenja
besedilo: »$f = q\,g + r$, $\deg r < \deg g$; ostanek pri deljenju z $x - a$ je $f(a)$« -/
theorem zapis_deljenja (f g : ℝ[X]) (hg : g ≠ 0) (a : ℝ) : (∃ q r : ℝ[X], f = q * g + r ∧ r.degree < g.degree) ∧
    ∀ q r : ℝ[X], f = q * (X - C a) + r → r.degree < (X - C a).degree → r = C (f.eval a) :=
  ⟨by obtain ⟨p, hp, -⟩ := deljenje_eno f g hg; exact ⟨p.1, p.2, hp⟩, (izrek_o_ostanku f a).1⟩

example := (zapis_deljenja X 1 one_ne_zero 0).2 1 0 (by simp) (by simp)

/-- Pomožno: stopnji ostanka in delitelja.
pomozno -/
theorem st_g1 : (X + 8 : ℝ[X]).natDegree = 1 ∧ (g₁).natDegree = 2 := ⟨by compute_degree!, by compute_degree!⟩

/-- Prvi korak deljenja.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delj-1
besedilo: »$x^4 : x^2 = x^2$. Odštejemo $x^2 g = x^4 - x^3 + x^2$; ostane $-2x^3 - x^2 + 2x + 5$.« -/
theorem delj_1 : (X ^ 2 * X ^ 2 : ℝ[X]) = X ^ 4 ∧ X ^ 2 * g₁ = X ^ 4 - X ^ 3 + X ^ 2 ∧
    f₁ - X ^ 2 * g₁ = -2 * X ^ 3 - X ^ 2 + 2 * X + 5 := ⟨by ring, by ring, by ring⟩

/-- Drugi korak deljenja.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delj-2
besedilo: »$-2x^3 : x^2 = -2x$. Odštejemo $-2x\,g = -2x^3 + 2x^2 - 2x$; ostane $-3x^2 + 4x + 5$.« -/
theorem delj_2 : (-2 * X * X ^ 2 : ℝ[X]) = -2 * X ^ 3 ∧ -2 * X * g₁ = -2 * X ^ 3 + 2 * X ^ 2 - 2 * X ∧
    (-2 * X ^ 3 - X ^ 2 + 2 * X + 5) - -2 * X * g₁ = -3 * X ^ 2 + 4 * X + 5 := ⟨by ring, by ring, by ring⟩

/-- Tretji korak deljenja.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delj-3
besedilo: »$-3x^2 : x^2 = -3$. Odštejemo $-3g = -3x^2 + 3x - 3$; ostane $x + 8$. Stopnja $1 < 2$, zato končamo.« -/
theorem delj_3 : (-3 * X ^ 2 : ℝ[X]) = -3 * X ^ 2 ∧ -3 * g₁ = -3 * X ^ 2 + 3 * X - 3 ∧
    (-3 * X ^ 2 + 4 * X + 5) - -3 * g₁ = X + 8 ∧ (X + 8 : ℝ[X]).natDegree = 1 ∧ (g₁).natDegree = 2 ∧ 1 < 2 :=
  ⟨rfl, by ring, by ring, st_g1.1, st_g1.2, by norm_num⟩

/-- Pomožno: kvocient in ostanek sta natanko ta.
pomozno -/
theorem delj_eno (q r : ℝ[X]) : (f₁ = q * g₁ + r ∧ r.degree < (g₁).degree) ↔ q = X ^ 2 - 2 * X - 3 ∧ r = X + 8 :=
  enolicno (by ring) (degree_lt_degree (by rw [st_g1.1, st_g1.2]; norm_num)) q r

/-- Kvocient in ostanek.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delj-4
besedilo: »Torej $q = x^2 - 2x - 3$, $r = x + 8$.« -/
theorem delj_4 : ∀ q r : ℝ[X], (f₁ = q * g₁ + r ∧ r.degree < (g₁).degree) ↔ q = X ^ 2 - 2 * X - 3 ∧ r = X + 8 := delj_eno

/-- Ostanek pri deljenju z x − 2.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delj-5
besedilo: »Ostanek pri deljenju z $x - 2$: $f(2) = 16 - 24 + 4 + 5 = 1$.« -/
theorem delj_5 : (∀ q r : ℝ[X], f₁ = q * (X - C 2) + r → r.degree < (X - C 2 : ℝ[X]).degree → r = C 1) ∧
    (f₁).eval 2 = 16 - 24 + 4 + 5 ∧ (16 - 24 + 4 + 5 : ℝ) = 1 := by
  have h : (f₁).eval 2 = 16 - 24 + 4 + 5 := by simp; norm_num
  have h1 : (16 - 24 + 4 + 5 : ℝ) = 1 := by norm_num
  refine ⟨fun q r a b => ?_, h, h1⟩
  rw [(izrek_o_ostanku f₁ 2).1 q r a b, h, h1]

example := delj_5.1 (X ^ 3 - X ^ 2 - 2 * X - 2) (C 1) (by simp only [map_ofNat, map_one]; ring) (st_konst 2 1)

/-- Preizkus pri x = 2.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delj-6
besedilo: »Preizkus pri $x = 2$: $q(2) = -3$, $g(2) = 3$, $r(2) = 10$, in $(-3) \cdot 3 + 10 = 1 = f(2)$.« -/
theorem delj_6 : (X ^ 2 - 2 * X - 3 : ℝ[X]).eval 2 = -3 ∧ (g₁).eval 2 = 3 ∧ (X + 8 : ℝ[X]).eval 2 = 10 ∧
    (-3 * 3 + 10 : ℝ) = 1 ∧ (f₁).eval 2 = 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp <;> norm_num

/-- Odgovor deljenja.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#delj-7
besedilo: »Odgovor: $f = (x^2 - 2x - 3)(x^2 - x + 1) + (x + 8)$; pri deljenju z $x - 2$ je ostanek $1$.« -/
theorem delj_7 : f₁ = (X ^ 2 - 2 * X - 3) * (X ^ 2 - X + 1) + (X + 8) ∧
    f₁ = (X ^ 3 - X ^ 2 - 2 * X - 2) * (X - C 2) + C 1 ∧ (C 1 : ℝ[X]).degree < (X - C 2 : ℝ[X]).degree :=
  ⟨by ring, by simp only [map_ofNat, map_one]; ring, st_konst 2 1⟩

/-- Razstavitev in sklep v polju.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#podatki-nicle
besedilo: »$x^2 - 1 = (x - 1)(x + 1)$; v polju iz $ab = 0$ sledi $a = 0$ ali $b = 0$« -/
theorem podatki_nicle (F : Type) [Field F] : (∀ x : F, x ^ 2 - 1 = (x - 1) * (x + 1)) ∧
    ∀ a b : F, a * b = 0 → a = 0 ∨ b = 0 := ⟨fun x => by ring, fun _ _ h => mul_eq_zero.1 h⟩

example := (podatki_nicle ℚ).2 0 0 (by norm_num)

/-- Ničle v ℤ₁₅.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#petnajst-1
besedilo: »V $\mathbb{Z}_{15}$ iščemo $x$, da $15 \mid (x - 1)(x + 1)$. Ker je $15 = 3 \cdot 5$, mora $3$ deliti enega od faktorjev, $5$ pa tudi enega, ne nujno istega. Ustrezajo $x = 1, 4, 11, 14$: na primer $(4 - 1)(4 + 1) = 3 \cdot 5 = 15$.« -/
theorem petnajst_1 : (∀ x : ℤ, 15 ∣ (x - 1) * (x + 1) ↔ (3 ∣ x - 1 ∨ 3 ∣ x + 1) ∧ (5 ∣ x - 1 ∨ 5 ∣ x + 1)) ∧ 15 = 3 * 5 ∧
    Finset.univ.filter (fun x : ZMod 15 => (x - 1) * (x + 1) = 0) = {1, 4, 11, 14} ∧
    (4 - 1) * (4 + 1) = 3 * 5 ∧ 3 * 5 = 15 := by
  refine ⟨fun x => ?_, by norm_num, by decide, by norm_num, by norm_num⟩
  have h3 : Prime (3 : ℤ) := Int.prime_three
  have h5 : Prime (5 : ℤ) := by norm_num
  rw [← h3.dvd_mul, ← h5.dvd_mul]
  generalize (x - 1) * (x + 1) = y
  omega

/-- Delitelja niča v ℤ₁₅.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#petnajst-2
besedilo: »Pri $x = 4$ in $x = 11$ noben faktor ni deljiv s $15$; produkt je nič zaradi deliteljev niča ($3 \cdot 5$ oz. $10 \cdot 12 = 120 = 8 \cdot 15$).« -/
theorem petnajst_2 : (∀ x ∈ ({4, 11} : Finset (ZMod 15)), x - 1 ≠ 0 ∧ x + 1 ≠ 0 ∧ (x - 1) * (x + 1) = 0) ∧
    (4 - 1 = 3 ∧ 4 + 1 = 5) ∧ (11 - 1 = 10 ∧ 11 + 1 = 12) ∧ 10 * 12 = 120 ∧ 120 = 8 * 15 := by decide

example := petnajst_2.1 4 (by decide)

/-- V ℤ₁₇ sta le dve ničli.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#sedemnajst
besedilo: »$\mathbb{Z}_{17}$ je polje, ker je $17$ praštevilo. Iz $(x - 1)(x + 1) \equiv 0$ sledi $x \equiv 1$ ali $x \equiv -1 \equiv 16$.« -/
theorem sedemnajst : Nat.Prime 17 ∧ IsField (ZMod 17) ∧
    (∀ x : ZMod 17, (x - 1) * (x + 1) = 0 ↔ x = 1 ∨ x = -1) ∧ (-1 : ZMod 17) = 16 :=
  ⟨by norm_num, (polje_iff 17).2 (by norm_num), by decide, by decide⟩

/-- Odgovor o ničlah v ℤ₁₅ in ℤ₁₇.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#petnajst-odgovor
besedilo: »Odgovor: v $\mathbb{Z}_{15}$ ima polinom štiri ničle ($1, 4, 11, 14$), v $\mathbb{Z}_{17}$ natanko dve ($1, 16$). Trditev je zagotovljena le v celem kolobarju (z $1 \neq -1$), $\mathbb{Z}_{15}$ pa to ni.« -/
theorem petnajst_odgovor : Finset.univ.filter (fun x : ZMod 15 => x ^ 2 - 1 = 0) = {1, 4, 11, 14} ∧
    Finset.univ.filter (fun x : ZMod 17 => x ^ 2 - 1 = 0) = {1, 16} ∧
    (∀ (R : Type) [CommRing R] [IsDomain R], (1 : R) ≠ -1 → ∀ x : R, x ^ 2 - 1 = 0 ↔ x = 1 ∨ x = -1) ∧
    ¬ IsDomain (ZMod 15) := by
  refine ⟨by decide, by decide, fun R _ _ _ x => by rw [sub_eq_zero, sq_eq_one_iff], fun h => ?_⟩
  exact absurd (mul_ne_zero (show (3 : ZMod 15) ≠ 0 by decide) (show (5 : ZMod 15) ≠ 0 by decide)) (by decide)

example := petnajst_odgovor.2.2.1 ℚ (by norm_num) 1

/-- Poljubno število korakov: r₀ = f, r₁ = g, rᵢ = qᵢ rᵢ₊₁ + rᵢ₊₂. Skupni delitelji se ohranjajo, zato ima zadnji
neničelni ostanek natanko skupne delitelje f in g.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#evklid
besedilo: »Evklidov algoritem: $f = q_1 g + r_1$, $g = q_2 r_1 + r_2$, …; zadnji neničelni ostanek je $\gcd$« -/
theorem evklid {F : Type*} [Field F] (n : ℕ) (f g : F[X]) (r q : ℕ → F[X]) (hf : r 0 = f) (hg : r 1 = g)
    (h : ∀ i ≤ n, r i = q i * r (i + 1) + r (i + 2)) (hz : r (n + 2) = 0) (d : F[X]) :
    (∀ i ≤ n + 1, ((d ∣ f ∧ d ∣ g) ↔ (d ∣ r i ∧ d ∣ r (i + 1)))) ∧ ((d ∣ f ∧ d ∣ g) ↔ d ∣ r (n + 1)) := by
  have k : ∀ i ≤ n + 1, ((d ∣ f ∧ d ∣ g) ↔ (d ∣ r i ∧ d ∣ r (i + 1))) := by
    intro i
    induction i with
    | zero => intro _; rw [hf, hg]
    | succ i ih =>
      intro hi
      rw [ih (by omega), h i (by omega)]
      exact ⟨fun ⟨x, y⟩ => ⟨y, (dvd_add_right (y.mul_left _)).1 x⟩, fun ⟨x, y⟩ => ⟨(x.mul_left _).add y, x⟩⟩
  refine ⟨k, ?_⟩
  rw [k (n + 1) le_rfl, show n + 1 + 1 = n + 2 from rfl, hz]
  simp

example := evklid 1 (X ^ 3 - 1 : ℚ[X]) (X ^ 2 - 1) (fun i => [X ^ 3 - 1, X ^ 2 - 1, X - 1].getD i 0) (fun i => [X, X + 1].getD i 0)
  rfl rfl (fun i hi => by interval_cases i <;> simp <;> ring) rfl (X - 1)

/-- Prvo deljenje v Evklidovem algoritmu.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#gcd-1
besedilo: »$x^3 : x^2 = x$. Odštejemo $x \cdot g = x^3 - x$; ostane $x - 1$. Torej $x^3 - 1 = x(x^2 - 1) + (x - 1)$.« -/
theorem gcd_1 : (X * X ^ 2 : ℚ[X]) = X ^ 3 ∧ (X * (X ^ 2 - 1) : ℚ[X]) = X ^ 3 - X ∧
    (X ^ 3 - 1 - (X ^ 3 - X) : ℚ[X]) = X - 1 ∧ (X ^ 3 - 1 : ℚ[X]) = X * (X ^ 2 - 1) + (X - 1) :=
  ⟨by ring, by ring, by ring, by ring⟩

/-- Največji skupni delitelj x³ − 1 in x² − 1.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#gcd-2
besedilo: »$x^2 - 1 = (x + 1)(x - 1) + 0$. Ostanek je $0$, zato je zadnji neničelni ostanek $x - 1$ in $\gcd(f, g) = x - 1$. Res: $x - 1$ deli oba, ker je $1$ skupna ničla, druge skupne ničle pa ni.« -/
theorem gcd_2 : (X ^ 2 - 1 : ℚ[X]) = (X + 1) * (X - 1) + 0 ∧
    (∀ d : ℚ[X], (d ∣ X ^ 3 - 1 ∧ d ∣ X ^ 2 - 1) ↔ d ∣ X - 1) ∧ (X - 1 : ℚ[X]).Monic ∧
    ((X - 1 : ℚ[X]) ∣ X ^ 3 - 1 ∧ (X - 1 : ℚ[X]) ∣ X ^ 2 - 1) ∧
    ∀ x : ℚ, ((X ^ 3 - 1 : ℚ[X]).eval x = 0 ∧ (X ^ 2 - 1 : ℚ[X]).eval x = 0) ↔ x = 1 := by
  have h : ∀ d : ℚ[X], (d ∣ X ^ 3 - 1 ∧ d ∣ X ^ 2 - 1) ↔ d ∣ X - 1 := fun d =>
    ⟨fun ⟨a, b⟩ => by
      have := dvd_sub a (b.mul_left X)
      rwa [show (X ^ 3 - 1 - X * (X ^ 2 - 1) : ℚ[X]) = X - 1 by ring] at this,
     fun a => ⟨a.trans ⟨X ^ 2 + X + 1, by ring⟩, a.trans ⟨X + 1, by ring⟩⟩⟩
  refine ⟨by ring, h, monic_X_sub_C 1, (h _).2 dvd_rfl, fun x => ?_⟩
  simp only [eval_sub, eval_pow, eval_X, eval_one]
  constructor
  · rintro ⟨a, b⟩
    linear_combination a - x * b
  · rintro rfl; norm_num

/-- Produkt neničelnih je lahko nič; ℤ_n je polje le pri praštevilu.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#napaka-produkt
besedilo: »V $\mathbb{Z}_{12}$ je $3 \cdot 4 \equiv 0$. Popravek: najprej preveri, ali je struktura cel kolobar; $\mathbb{Z}_n$ je polje le pri praštevilskem $n$.« -/
theorem napaka_produkt : ((3 * 4 : ZMod 12) = 0 ∧ (3 : ZMod 12) ≠ 0 ∧ (4 : ZMod 12) ≠ 0) ∧
    ∀ n : ℕ, IsField (ZMod n) → n.Prime := ⟨by decide, fun n => (polje_iff n).1⟩

example := napaka_produkt.2 2 ((polje_iff 2).2 (by norm_num))

/-- Pomožno: 12 = 0 v ℤ₁₂[x].
pomozno -/
theorem nic12 : (12 : (ZMod 12)[X]) = 0 := by exact_mod_cast CharP.cast_eq_zero (ZMod 12)[X] 12

/-- Pomožno: produkt v ℤ₁₂[x].
pomozno -/
theorem produkt12 : ((4 * X ^ 2 + 1) * (3 * X + 5) : (ZMod 12)[X]) = 8 * X ^ 2 + 3 * X + 5 := by
  linear_combination (X ^ 3 + X ^ 2) * nic12

/-- Pomožno: stopnja produkta v ℤ₁₂[x].
pomozno -/
theorem st12 : (8 * X ^ 2 + 3 * X + 5 : (ZMod 12)[X]).natDegree = 2 := by
  compute_degree
  · decide
  · norm_num

/-- Stopnja produkta ni vsota stopenj.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#napaka-stopnja
besedilo: »Drži le, če se vodilna koeficienta ne zmnožita v nič. V $\mathbb{Z}_{12}[x]$ je $(4x^2 + 1)(3x + 5) = 8x^2 + 3x + 5$, stopnje $2$, ne $3$.« -/
theorem napaka_stopnja : (∀ (R : Type) [CommRing R] (f g : R[X]), f.leadingCoeff * g.leadingCoeff ≠ 0 →
      (f * g).natDegree = f.natDegree + g.natDegree) ∧
    ((4 * X ^ 2 + 1) * (3 * X + 5) : (ZMod 12)[X]) = 8 * X ^ 2 + 3 * X + 5 ∧
    ((4 * X ^ 2 + 1) * (3 * X + 5) : (ZMod 12)[X]).natDegree = 2 :=
  ⟨fun R _ f g h => natDegree_mul' h, produkt12, by rw [produkt12]; exact st12⟩

example := napaka_stopnja.1 ℚ X X (by simp)

/-- Ostanek pri deljenju z x + 2 je f(−2).
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#napaka-predznak
besedilo: »Ostanek pri deljenju z $x + 2$ ni $f(2)$, ampak $f(-2)$, ker je $x + 2 = x - (-2)$.« -/
theorem napaka_predznak {F : Type*} [Field F] (f : F[X]) : (X + C 2 : F[X]) = X - C (-2) ∧
    (∀ q r : F[X], f = q * (X + C 2) + r → r.degree < (X + C 2 : F[X]).degree → r = C (f.eval (-2))) := by
  have h : (X + C 2 : F[X]) = X - C (-2) := by rw [C_neg]; ring
  refine ⟨h, fun q r a b => (izrek_o_ostanku f (-2)).1 q r (by rw [← h]; exact a) (by rw [← h]; exact b)⟩

example := (napaka_predznak (0 : ℚ[X])).2 0 0 (by simp) (by rw [degree_X_add_C]; simp)

/-- Ostanek je pravi natanko tedaj, ko ima manjšo stopnjo od delitelja.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#napaka-konec
besedilo: »Deljenje se ustavi natanko takrat, ko je $\deg r < \deg g$, ne prej in ne pozneje. Ostanek stopnje $1$ pri delitelju stopnje $2$ je pravilen končni rezultat.« -/
theorem napaka_konec {F : Type*} [Field F] (f g q r : F[X]) (hg : g ≠ 0) (h : f = q * g + r) :
    (r.degree < g.degree ↔ r = f % g) ∧ (r.natDegree = 1 → g.natDegree = 2 → r = f % g) := by
  have h1 : f = f / g * g + f % g := by rw [mul_comm]; exact (EuclideanDomain.div_add_mod f g).symm
  have hd : (f % g).degree < g.degree := EuclideanDomain.mod_lt f hg
  have hh : r.degree < g.degree ↔ r = f % g :=
    ⟨fun a => ((enolicno h1 hd q r).1 ⟨h, a⟩).2, fun a => a ▸ hd⟩
  exact ⟨hh, fun a b => hh.1 (degree_lt_degree (by omega))⟩

example := (napaka_konec (X : ℚ[X]) (X ^ 2) 0 X (by simp) (by ring)).2 (by simp) (by simp)

/-- Povzetek: delitelj niča in obrnljivost.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#povzetek-1
besedilo: »Delitelj niča: $a \neq 0$ z $ab = 0$ za neki $b \neq 0$. Cel kolobar jih nima. V $\mathbb{Z}_n$ je $k$ obrnljiv natanko pri $\gcd(k, n) = 1$.« -/
theorem povzetek_1 : (∀ (R : Type) [CommRing R] [IsDomain R], ¬ ∃ a : R, a ≠ 0 ∧ ∃ b : R, b ≠ 0 ∧ a * b = 0) ∧
    ∀ n k : ℕ, IsUnit (k : ZMod n) ↔ Nat.gcd k n = 1 :=
  ⟨fun _ _ _ ⟨_, ha, _, hb, h⟩ => mul_ne_zero ha hb h, fun n k => ZMod.isUnit_iff_coprime k n⟩

/-- Povzetek: deljenje in največji skupni delitelj.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#povzetek-2
besedilo: »Nad poljem: $f = qg + r$, $\deg r < \deg g$, $q$ in $r$ enolična; $\gcd$ z Evklidovim algoritmom.« -/
theorem povzetek_2 {F : Type*} [Field F] (f g : F[X]) (hg : g ≠ 0) :
    (∃! p : F[X] × F[X], f = p.1 * g + p.2 ∧ p.2.degree < g.degree) ∧
    ∀ q r d : F[X], f = q * g + r → ((d ∣ f ∧ d ∣ g) ↔ (d ∣ g ∧ d ∣ r)) :=
  ⟨deljenje_eno f g hg, fun q _ _ h => ⟨fun ⟨x, y⟩ => ⟨y, (dvd_add_right (y.mul_left q)).1 (h ▸ x)⟩,
    fun ⟨x, y⟩ => ⟨h ▸ (x.mul_left q).add y, x⟩⟩⟩

example := (povzetek_2 (X : ℚ[X]) 1 one_ne_zero).2 X 0 1 (by ring)

/-- Povzetek: izrek o ostanku.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#povzetek-3
besedilo: »Izrek o ostanku: ostanek pri deljenju z $x - a$ je $f(a)$; $a$ je ničla $\iff (x - a) \mid f$.« -/
theorem povzetek_3 {F : Type*} [Field F] (f : F[X]) (a : F) :
    (∀ q r : F[X], f = q * (X - C a) + r → r.degree < (X - C a).degree → r = C (f.eval a)) ∧
    (f.eval a = 0 ↔ X - C a ∣ f) := ⟨(izrek_o_ostanku f a).1, dvd_iff_isRoot.symm⟩

example := (povzetek_3 (X : ℚ[X]) 0).1 1 0 (by simp) (by simp)

/-- Posledica izreka o ostanku.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#posledica-izpit
besedilo: »$f(a) = 0 \iff (x - a) \mid f$« -/
theorem posledica_izpit {F : Type*} [Field F] (f : F[X]) (a : F) : f.eval a = 0 ↔ X - C a ∣ f := dvd_iff_isRoot.symm

local notation "f₅" => (X ^ 4 + X ^ 3 + 3 * X ^ 2 + 2 * X + 2 : (ZMod 5)[X])
local notation "g₅" => (X ^ 3 + 3 * X ^ 2 + 2 * X + 1 : (ZMod 5)[X])

/-- Pomožno: 5 = 0 v ℤ₅[x].
pomozno -/
theorem nic5 : (5 : (ZMod 5)[X]) = 0 := by exact_mod_cast CharP.cast_eq_zero (ZMod 5)[X] 5

/-- Prvi korak v ℤ₅[x].
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-1
besedilo: »Prvo deljenje, $f$ z $g$. $x^4 : x^3 = x$; odštejemo $x\,g = x^4 + 3x^3 + 2x^2 + x$ in ostane $-2x^3 + x^2 + x + 2 \equiv 3x^3 + x^2 + x + 2$.« -/
theorem z5_1 : (X * X ^ 3 : (ZMod 5)[X]) = X ^ 4 ∧ X * g₅ = X ^ 4 + 3 * X ^ 3 + 2 * X ^ 2 + X ∧
    f₅ - X * g₅ = -2 * X ^ 3 + X ^ 2 + X + 2 ∧ (-2 * X ^ 3 + X ^ 2 + X + 2 : (ZMod 5)[X]) = 3 * X ^ 3 + X ^ 2 + X + 2 :=
  ⟨by ring, by ring, by ring, by linear_combination (-X ^ 3) * nic5⟩

/-- Drugi korak v ℤ₅[x].
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-2
besedilo: »$3x^3 : x^3 = 3$; odštejemo $3g = 3x^3 + 9x^2 + 6x + 3 \equiv 3x^3 + 4x^2 + x + 3$ in ostane $-3x^2 - 1 \equiv 2x^2 + 4$. Torej $f = (x + 3)\,g + (2x^2 + 4)$.« -/
theorem z5_2 : 3 * g₅ = 3 * X ^ 3 + 9 * X ^ 2 + 6 * X + 3 ∧
    (3 * X ^ 3 + 9 * X ^ 2 + 6 * X + 3 : (ZMod 5)[X]) = 3 * X ^ 3 + 4 * X ^ 2 + X + 3 ∧
    (3 * X ^ 3 + X ^ 2 + X + 2 - (3 * X ^ 3 + 4 * X ^ 2 + X + 3) : (ZMod 5)[X]) = -3 * X ^ 2 - 1 ∧
    (-3 * X ^ 2 - 1 : (ZMod 5)[X]) = 2 * X ^ 2 + 4 ∧ f₅ = (X + 3) * g₅ + (2 * X ^ 2 + 4) :=
  ⟨by ring, by linear_combination (X ^ 2 + X) * nic5, by ring, by linear_combination (-X ^ 2 - 1) * nic5,
    by linear_combination (-(X ^ 3 + 2 * X ^ 2 + X + 1)) * nic5⟩

/-- Drugo deljenje: prvi člen kvocienta.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-3
besedilo: »Drugo deljenje, $g$ z $r_1 = 2x^2 + 4$. Delimo z vodilnim koeficientom $2$, njegov inverz v $\mathbb{Z}_5$ je $3$, ker je $2 \cdot 3 = 6 \equiv 1$. Zato je prvi člen kvocienta $3x$ (ker je $3x \cdot 2x^2 = 6x^3 \equiv x^3$); odštejemo $3x\,r_1 = 6x^3 + 12x \equiv x^3 + 2x$ in ostane $3x^2 + 1$.« -/
theorem z5_3 : (2 * 3 = 6 ∧ (6 : ZMod 5) = 1) ∧ (3 * X * (2 * X ^ 2) : (ZMod 5)[X]) = 6 * X ^ 3 ∧
    (6 * X ^ 3 : (ZMod 5)[X]) = X ^ 3 ∧ (3 * X * (2 * X ^ 2 + 4) : (ZMod 5)[X]) = 6 * X ^ 3 + 12 * X ∧
    (6 * X ^ 3 + 12 * X : (ZMod 5)[X]) = X ^ 3 + 2 * X ∧ g₅ - (X ^ 3 + 2 * X) = 3 * X ^ 2 + 1 :=
  ⟨by decide, by ring, by linear_combination (X ^ 3) * nic5, by ring, by linear_combination (X ^ 3 + 2 * X) * nic5,
    by ring⟩

/-- Drugo deljenje: drugi člen kvocienta in ostanek 0.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-4
besedilo: »Drugi člen kvocienta je $3 \cdot 3 = 9 \equiv 4$ (vodilni koeficient $3$ krat inverz $3$); odštejemo $4r_1 = 8x^2 + 16 \equiv 3x^2 + 1$ in ostane $0$. Torej $g = (3x + 4)\,r_1$.« -/
theorem z5_4 : (3 * 3 = 9 ∧ (9 : ZMod 5) = 4) ∧ (4 * (2 * X ^ 2 + 4) : (ZMod 5)[X]) = 8 * X ^ 2 + 16 ∧
    (8 * X ^ 2 + 16 : (ZMod 5)[X]) = 3 * X ^ 2 + 1 ∧ (3 * X ^ 2 + 1 - (3 * X ^ 2 + 1) : (ZMod 5)[X]) = 0 ∧
    g₅ = (3 * X + 4) * (2 * X ^ 2 + 4) :=
  ⟨by decide, by ring, by linear_combination (X ^ 2 + 3) * nic5, by ring,
    by linear_combination (-(X ^ 3 + X ^ 2 + 2 * X + 3)) * nic5⟩

/-- Pomožno: razcepa f in g nad ℤ₅.
pomozno -/
theorem razcepa5 : f₅ = (X ^ 2 + X + 1) * (X ^ 2 + 2) ∧ g₅ = (X + 3) * (X ^ 2 + 2) :=
  ⟨by ring, by linear_combination (-1) * nic5⟩

/-- Pomožno: skupni delitelji f in g so natanko delitelji x² + 2.
pomozno -/
theorem gcd5 (d : (ZMod 5)[X]) : (d ∣ f₅ ∧ d ∣ g₅) ↔ d ∣ X ^ 2 + 2 := by
  constructor
  · rintro ⟨a, b⟩
    have h := (dvd_sub a (b.mul_left (X + 3))).mul_left 3
    rwa [show (3 * (f₅ - (X + 3) * g₅) : (ZMod 5)[X]) = X ^ 2 + 2 by
      linear_combination (-(3 * X ^ 3 + 5 * X ^ 2 + 3 * X + 1)) * nic5] at h
  · intro h
    rw [razcepa5.1, razcepa5.2]
    exact ⟨h.mul_left _, h.mul_left _⟩

/-- Pomožno: x² + 2 je normiran stopnje 2.
pomozno -/
theorem normiran5 : (X ^ 2 + 2 : (ZMod 5)[X]).Monic := by monicity!

/-- Normiran največji skupni delitelj.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-5
besedilo: »Zadnji neničelni ostanek je $2x^2 + 4$. Normiramo ga z množenjem s $3$: $3(2x^2 + 4) = 6x^2 + 12 \equiv x^2 + 2$. Torej $\gcd(f, g) = x^2 + 2$.« -/
theorem z5_5 : (3 * (2 * X ^ 2 + 4) : (ZMod 5)[X]) = 6 * X ^ 2 + 12 ∧ (6 * X ^ 2 + 12 : (ZMod 5)[X]) = X ^ 2 + 2 ∧
    (X ^ 2 + 2 : (ZMod 5)[X]).Monic ∧ ∀ d : (ZMod 5)[X], (d ∣ f₅ ∧ d ∣ g₅) ↔ d ∣ X ^ 2 + 2 :=
  ⟨by ring, by linear_combination (X ^ 2 + 2) * nic5, normiran5, gcd5⟩

/-- Razcep g.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-6
besedilo: »(b) Iz koraka 4: $g = (3x + 4) \cdot 2\,(x^2 + 2) = (6x + 8)(x^2 + 2) \equiv (x + 3)(x^2 + 2)$.« -/
theorem z5_6 : g₅ = (3 * X + 4) * (2 * (X ^ 2 + 2)) ∧
    ((3 * X + 4) * (2 * (X ^ 2 + 2)) : (ZMod 5)[X]) = (6 * X + 8) * (X ^ 2 + 2) ∧
    ((6 * X + 8) * (X ^ 2 + 2) : (ZMod 5)[X]) = (X + 3) * (X ^ 2 + 2) :=
  ⟨by linear_combination (-(X ^ 3 + X ^ 2 + 2 * X + 3)) * nic5, by ring,
    by linear_combination ((X + 1) * (X ^ 2 + 2)) * nic5⟩

/-- Razcep f z deljenjem.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-7
besedilo: »Delimo $f$ z $x^2 + 2$: $x^4 : x^2 = x^2$, ostane $x^3 + x^2 + 2x + 2$; $x^3 : x^2 = x$, ostane $x^2 + 2$; $x^2 : x^2 = 1$, ostane $0$. Torej $f = (x^2 + x + 1)(x^2 + 2)$.« -/
theorem z5_7 : f₅ - X ^ 2 * (X ^ 2 + 2) = X ^ 3 + X ^ 2 + 2 * X + 2 ∧
    (X ^ 3 + X ^ 2 + 2 * X + 2 - X * (X ^ 2 + 2) : (ZMod 5)[X]) = X ^ 2 + 2 ∧
    (X ^ 2 + 2 - 1 * (X ^ 2 + 2) : (ZMod 5)[X]) = 0 ∧ f₅ = (X ^ 2 + X + 1) * (X ^ 2 + 2) :=
  ⟨by ring, by ring, by ring, razcepa5.1⟩

/-- Pomožno: praštevili 5 in 3.
pomozno -/
instance p5 : Fact (Nat.Prime 5) := ⟨by norm_num⟩

/-- Pomožno: kvadratna faktorja nimata ničel in sta nerazcepna.
pomozno -/
theorem nerazcepna5 : (∀ x : ZMod 5, (X ^ 2 + 2 : (ZMod 5)[X]).eval x ≠ 0 ∧ (X ^ 2 + X + 1 : (ZMod 5)[X]).eval x ≠ 0) ∧
    Irreducible (X ^ 2 + 2 : (ZMod 5)[X]) ∧ Irreducible (X ^ 2 + X + 1 : (ZMod 5)[X]) := by
  have h : ∀ x : ZMod 5, (X ^ 2 + 2 : (ZMod 5)[X]).eval x ≠ 0 ∧ (X ^ 2 + X + 1 : (ZMod 5)[X]).eval x ≠ 0 := by
    intro x
    simp only [eval_add, eval_pow, eval_X, eval_one, eval_ofNat]
    revert x; decide
  have d1 : (X ^ 2 + 2 : (ZMod 5)[X]).natDegree = 2 := by compute_degree!
  have d2 : (X ^ 2 + X + 1 : (ZMod 5)[X]).natDegree = 2 := by compute_degree!
  refine ⟨h, ?_, ?_⟩
  · rw [irreducible_iff_roots_eq_zero_of_degree_le_three (by rw [d1]) (by rw [d1]; norm_num)]
    exact Multiset.eq_zero_of_forall_notMem fun x hx => (h x).1 (isRoot_of_mem_roots hx)
  · rw [irreducible_iff_roots_eq_zero_of_degree_le_three (by rw [d2]) (by rw [d2]; norm_num)]
    exact Multiset.eq_zero_of_forall_notMem fun x hx => (h x).2 (isRoot_of_mem_roots hx)

/-- Vrednosti kvadratnih faktorjev in nerazcepnost.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-8
besedilo: »Nerazcepnost kvadratnih faktorjev preverimo z ničlami. Vrednosti $x^2 + 2$ pri $x = 0, 1, 2, 3, 4$ so $2, 3, 1, 1, 3$ (po modulu $5$), vrednosti $x^2 + x + 1$ pa $1, 3, 2, 3, 1$. Nobena ni $0$, zato sta oba faktorja stopnje $2$ nerazcepna.« -/
theorem z5_8 : ([0, 1, 2, 3, 4].map fun x : ZMod 5 => (X ^ 2 + 2 : (ZMod 5)[X]).eval x) = [2, 3, 1, 1, 3] ∧
    ([0, 1, 2, 3, 4].map fun x : ZMod 5 => (X ^ 2 + X + 1 : (ZMod 5)[X]).eval x) = [1, 3, 2, 3, 1] ∧
    (∀ x : ZMod 5, (X ^ 2 + 2 : (ZMod 5)[X]).eval x ≠ 0 ∧ (X ^ 2 + X + 1 : (ZMod 5)[X]).eval x ≠ 0) ∧
    Irreducible (X ^ 2 + 2 : (ZMod 5)[X]) ∧ Irreducible (X ^ 2 + X + 1 : (ZMod 5)[X]) := by
  refine ⟨?_, ?_, nerazcepna5⟩ <;> simp only [eval_add, eval_pow, eval_X, eval_one, eval_ofNat] <;> decide

/-- Pomožno: ničle f in g v ℤ₅.
pomozno -/
theorem nicle5 : (∀ x : ZMod 5, (f₅).eval x ≠ 0) ∧ ∀ x : ZMod 5, (g₅).eval x = 0 ↔ x = 2 := by
  simp only [eval_add, eval_mul, eval_pow, eval_X, eval_one, eval_ofNat]
  decide

/-- Ničle f in g v ℤ₅.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-9
besedilo: »(c) Ker je $\mathbb{Z}_5$ polje, je produkt nič le, če je nič eden od faktorjev. $f$ je produkt dveh faktorjev brez ničel, zato nima nobene ničle. $g$ ima natanko eno: $x + 3 = 0$, torej $x = -3 \equiv 2$.« -/
theorem z5_9 : (∀ a b : ZMod 5, a * b = 0 ↔ a = 0 ∨ b = 0) ∧ (∀ x : ZMod 5, (f₅).eval x ≠ 0) ∧
    (∀ x : ZMod 5, (g₅).eval x = 0 ↔ x + 3 = 0) ∧ (∀ x : ZMod 5, x + 3 = 0 ↔ x = -3) ∧ (-3 : ZMod 5) = 2 :=
  ⟨by decide, nicle5.1, fun x => (nicle5.2 x).trans (by revert x; decide), by decide, by decide⟩

/-- Odgovor naloge nad ℤ₅.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z5-10
besedilo: »Odgovor: $\gcd(f, g) = x^2 + 2$; $f = (x^2 + 2)(x^2 + x + 1)$, $g = (x^2 + 2)(x + 3)$; $f$ nima ničel v $\mathbb{Z}_5$, $g$ ima eno, $x = 2$.« -/
theorem z5_10 : (∀ d : (ZMod 5)[X], (d ∣ f₅ ∧ d ∣ g₅) ↔ d ∣ X ^ 2 + 2) ∧ f₅ = (X ^ 2 + 2) * (X ^ 2 + X + 1) ∧
    g₅ = (X ^ 2 + 2) * (X + 3) ∧ (∀ x : ZMod 5, (f₅).eval x ≠ 0) ∧ ∀ x : ZMod 5, (g₅).eval x = 0 ↔ x = 2 :=
  ⟨gcd5, by rw [razcepa5.1, mul_comm], by rw [razcepa5.2, mul_comm], nicle5⟩

local notation "p₃" => (X ^ 3 + 2 * X + 1 : (ZMod 3)[X])
local notation "h₃" => (X ^ 4 + 1 : (ZMod 3)[X])

/-- Pomožno: 3 = 0 v ℤ₃[x].
pomozno -/
theorem nic3 : (3 : (ZMod 3)[X]) = 0 := by exact_mod_cast CharP.cast_eq_zero (ZMod 3)[X] 3

/-- Pomožno: vrednosti p v ℤ₃.
pomozno -/
theorem vred_p : ∀ x : ZMod 3, (p₃).eval x = 1 := by
  simp only [eval_add, eval_mul, eval_pow, eval_X, eval_one, eval_ofNat]
  decide

/-- Pomožno: stopnja p je 3, p je normiran.
pomozno -/
theorem st_p : (p₃).natDegree = 3 ∧ (p₃).Monic := ⟨by compute_degree!, by monicity!⟩

/-- Vrednosti p v ℤ₃.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-1
besedilo: »(a) $p(0) = 1$, $p(1) = 1 + 2 + 1 = 4 \equiv 1$, $p(2) = 8 + 4 + 1 = 13 \equiv 1$. Polinom $p$ nima ničle v $\mathbb{Z}_3$.« -/
theorem z3_1 : (p₃).eval 0 = 1 ∧ ((p₃).eval 1 = 1 + 2 + 1 ∧ 1 + 2 + 1 = 4 ∧ (4 : ZMod 3) = 1) ∧
    ((p₃).eval 2 = 8 + 4 + 1 ∧ 8 + 4 + 1 = 13 ∧ (13 : ZMod 3) = 1) ∧ ∀ x : ZMod 3, (p₃).eval x ≠ 0 :=
  ⟨vred_p 0, ⟨(vred_p 1).trans (by decide), by norm_num, by decide⟩, ⟨(vred_p 2).trans (by decide), by norm_num, by decide⟩,
    fun x => by rw [vred_p]; decide⟩

/-- Pomožno: p je nerazcepen.
pomozno -/
theorem nerazcepen_p : Irreducible p₃ := by
  rw [irreducible_iff_roots_eq_zero_of_degree_le_three (by rw [st_p.1]; norm_num) (by rw [st_p.1])]
  exact Multiset.eq_zero_of_forall_notMem fun x hx => z3_1.2.2.2 x (isRoot_of_mem_roots hx)

/-- Razcep polinoma stopnje 3 bi dal ničlo; zato je p nerazcepen.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-2
besedilo: »Če bi bil $p$ produkt dveh polinomov nižje stopnje, bi bil eden stopnje $1$ (ker je $3 = 1 + 2$) in bi dal ničlo. Zato je $p$ nerazcepen.« -/
theorem z3_2 : (∀ (F : Type) [Field F] (p a b : F[X]), p.natDegree = 3 → p = a * b → a.natDegree < 3 → b.natDegree < 3 →
      (a.natDegree = 1 ∨ b.natDegree = 1) ∧ ∃ x, p.eval x = 0) ∧ Irreducible p₃ := by
  refine ⟨fun F _ p a b hp hab ha hb => ?_, nerazcepen_p⟩
  have hp0 : p ≠ 0 := fun h => by rw [h, natDegree_zero] at hp; omega
  have ha0 : a ≠ 0 := fun h => hp0 (by rw [hab, h, zero_mul])
  have hb0 : b ≠ 0 := fun h => hp0 (by rw [hab, h, mul_zero])
  have hs : a.natDegree + b.natDegree = 3 := by rw [← natDegree_mul ha0 hb0, ← hab, hp]
  have h1 : a.natDegree = 1 ∨ b.natDegree = 1 := by omega
  refine ⟨h1, ?_⟩
  rcases h1 with h | h
  · obtain ⟨x, hx⟩ := exists_root_of_degree_eq_one ((degree_eq_iff_natDegree_eq_of_pos one_pos).2 h)
    exact ⟨x, by rw [hab, eval_mul, hx.eq_zero, zero_mul]⟩
  · obtain ⟨x, hx⟩ := exists_root_of_degree_eq_one ((degree_eq_iff_natDegree_eq_of_pos one_pos).2 h)
    exact ⟨x, by rw [hab, eval_mul, hx.eq_zero, mul_zero]⟩

example := z3_2.1 ℚ (X ^ 3) X (X ^ 2) (by simp) (by ring) (by simp) (by simp)

/-- Pomožno: vrednosti h v ℤ₃.
pomozno -/
theorem vred_h : ∀ x : ZMod 3, (h₃).eval x = x ^ 4 + 1 := by
  intro x; simp

/-- Pomožno: razcep h.
pomozno -/
theorem razcep_h : h₃ = (X ^ 2 + X + 2) * (X ^ 2 + 2 * X + 2) := by
  linear_combination (-(X ^ 3 + 2 * X ^ 2 + 2 * X + 1)) * nic3

/-- h nima ničel, torej nima linearnega faktorja; razcepi na dva kvadratna faktorja.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-3
besedilo: »(b) $h(0) = 1$, $h(1) = 2$, $h(2) = 16 + 1 = 17 \equiv 2$. Ničle ni, torej $h$ nima linearnega faktorja. Pri stopnji $4$ to še ne pomeni nerazcepnosti: možen je razcep na dva kvadratna faktorja.« -/
theorem z3_3 : (h₃).eval 0 = 1 ∧ (h₃).eval 1 = 2 ∧ ((h₃).eval 2 = 16 + 1 ∧ 16 + 1 = 17 ∧ (17 : ZMod 3) = 2) ∧
    (∀ x : ZMod 3, (h₃).eval x ≠ 0 ∧ ¬ (X - C x) ∣ h₃) ∧ ∃ a b : (ZMod 3)[X], a.natDegree = 2 ∧ b.natDegree = 2 ∧ h₃ = a * b := by
  have h0 : ∀ x : ZMod 3, (h₃).eval x ≠ 0 := fun x => by rw [vred_h]; revert x; decide
  refine ⟨(vred_h 0).trans (by decide), (vred_h 1).trans (by decide),
    ⟨(vred_h 2).trans (by decide), by norm_num, by decide⟩, fun x => ⟨h0 x, fun h => h0 x (dvd_iff_isRoot.1 h)⟩,
    X ^ 2 + X + 2, X ^ 2 + 2 * X + 2, by compute_degree!, by compute_degree!, razcep_h⟩

/-- Nastavek z dvema normiranima kvadratnima faktorjema.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-4
besedilo: »Nastavek z normiranima faktorjema: $(x^2 + ax + b)(x^2 + cx + d) = x^4 + (a + c)x^3 + (b + d + ac)x^2 + (ad + bc)x + bd$. Primerjamo z $x^4 + 1$: $a + c = 0$, $b + d + ac = 0$, $ad + bc = 0$, $bd = 1$.« -/
theorem z3_4 (a b c d : ZMod 3) : (X ^ 2 + C a * X + C b) * (X ^ 2 + C c * X + C d) =
      X ^ 4 + C (a + c) * X ^ 3 + C (b + d + a * c) * X ^ 2 + C (a * d + b * c) * X + C (b * d) ∧
    ((X ^ 2 + C a * X + C b) * (X ^ 2 + C c * X + C d) = h₃ ↔
      a + c = 0 ∧ b + d + a * c = 0 ∧ a * d + b * c = 0 ∧ b * d = 1) := by
  have h : (X ^ 2 + C a * X + C b) * (X ^ 2 + C c * X + C d) =
      X ^ 4 + C (a + c) * X ^ 3 + C (b + d + a * c) * X ^ 2 + C (a * d + b * c) * X + C (b * d) := by
    simp only [C_add, C_mul]; ring
  refine ⟨h, ?_⟩
  rw [h]
  constructor
  · intro e
    have k := fun n : ℕ => congrArg (fun q : (ZMod 3)[X] => q.coeff n) e
    have k0 := k 0
    have k1 := k 1
    have k2 := k 2
    have k3 := k 3
    simp only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C, coeff_one] at k0 k1 k2 k3
    norm_num at k0 k1 k2 k3
    exact ⟨k3, k2, k1, k0⟩
  · rintro ⟨e1, e2, e3, e4⟩
    rw [e1, e2, e3, e4]; simp

set_option synthInstance.maxSize 2000 in
set_option synthInstance.maxHeartbeats 200000 in
/-- Sklepanje iz sistema: a ≠ 0 in d = b.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-5
besedilo: »Iz $c = -a$ dobimo $a(d - b) = 0$ in $b + d = a^2$. Če je $a = 0$, je $d = -b$ in $bd = -b^2 = 1$, torej $b^2 = 2$; to v $\mathbb{Z}_3$ ni mogoče, ker sta kvadrata le $0$ in $1$. Torej $a \neq 0$ in $d = b$.« -/
theorem z3_5 : (∀ a b c d : ZMod 3, a + c = 0 ∧ b + d + a * c = 0 ∧ a * d + b * c = 0 ∧ b * d = 1 →
      c = -a ∧ a * (d - b) = 0 ∧ b + d = a ^ 2 ∧ (a = 0 → d = -b ∧ b * d = -b ^ 2 ∧ b ^ 2 = 2) ∧ a ≠ 0 ∧ d = b) ∧
    (∀ x : ZMod 3, x ^ 2 = 0 ∨ x ^ 2 = 1) ∧ ¬ ∃ x : ZMod 3, x ^ 2 = 2 :=
  ⟨by decide, by decide, by decide⟩

example := z3_5.1 1 2 2 2 (by decide)

/-- Nadaljevanje: b = 2, izbira a = 1, c = 2.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-6
besedilo: »Potem je $b^2 = 1$ in $2b = a^2 = 1$ (kvadrat neničelnega elementa v $\mathbb{Z}_3$ je $1$). Iz $2b = 1$ sledi $b = 2$, in res $b^2 = 4 \equiv 1$. Vzamemo $a = 1$, $c = 2$.« -/
theorem z3_6 : (∀ a b c d : ZMod 3, a + c = 0 ∧ b + d + a * c = 0 ∧ a * d + b * c = 0 ∧ b * d = 1 →
      b ^ 2 = 1 ∧ 2 * b = a ^ 2 ∧ a ^ 2 = 1 ∧ b = 2) ∧ (∀ x : ZMod 3, x ≠ 0 → x ^ 2 = 1) ∧
    (∀ b : ZMod 3, 2 * b = 1 → b = 2) ∧ (2 ^ 2 : ZMod 3) = 4 ∧ (4 : ZMod 3) = 1 ∧
    ((1 + 2 : ZMod 3) = 0 ∧ (2 + 2 + 1 * 2 : ZMod 3) = 0 ∧ (1 * 2 + 2 * 2 : ZMod 3) = 0 ∧ (2 * 2 : ZMod 3) = 1) := by decide

example := z3_6.1 1 2 2 2 (by decide)

/-- Preizkus razcepa h; h nima ničle.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-7
besedilo: »Preizkus: $(x^2 + x + 2)(x^2 + 2x + 2) = x^4 + 3x^3 + 6x^2 + 6x + 4 \equiv x^4 + 1$. Polinom $h$ je torej razcepen, čeprav nima ničle.« -/
theorem z3_7 : ((X ^ 2 + X + 2) * (X ^ 2 + 2 * X + 2) : (ZMod 3)[X]) = X ^ 4 + 3 * X ^ 3 + 6 * X ^ 2 + 6 * X + 4 ∧
    (X ^ 4 + 3 * X ^ 3 + 6 * X ^ 2 + 6 * X + 4 : (ZMod 3)[X]) = h₃ ∧ ¬ Irreducible h₃ ∧ ∀ x : ZMod 3, (h₃).eval x ≠ 0 := by
  refine ⟨by ring, by linear_combination (X ^ 3 + 2 * X ^ 2 + 2 * X + 1) * nic3, fun h => ?_, fun x => (z3_3.2.2.2.1 x).1⟩
  have d1 : (X ^ 2 + X + 2 : (ZMod 3)[X]).natDegree = 2 := by compute_degree!
  have d2 : (X ^ 2 + 2 * X + 2 : (ZMod 3)[X]).natDegree = 2 := by compute_degree!
  rcases h.isUnit_or_isUnit razcep_h with hu | hu
  · have := natDegree_eq_zero_of_isUnit hu; omega
  · have := natDegree_eq_zero_of_isUnit hu; omega

/-- Pomožno: kolobar ostankov po p ima 27 elementov.
pomozno -/
theorem moc27 : Nat.card (AdjoinRoot p₃) = 27 := by
  have hf : (p₃) ≠ 0 := st_p.2.ne_zero
  have := (AdjoinRoot.powerBasis hf).finrank
  rw [AdjoinRoot.powerBasis_dim, st_p.1] at this
  have hfin : Module.Finite (ZMod 3) (AdjoinRoot p₃) := (AdjoinRoot.powerBasis hf).finite
  rw [Module.natCard_eq_pow_finrank (K := ZMod 3), this, Nat.card_zmod]
  norm_num

/-- Elementi kvocienta so enolično ostanki stopnje največ 2; teh je 27, kvocient je polje.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-8
besedilo: »(c) Elementi $\mathbb{Z}_3[x]/(p)$ so ostanki $a_0 + a_1x + a_2x^2$ s koeficienti iz $\mathbb{Z}_3$; teh je $3^3 = 27$. Ker je $p$ nerazcepen, je to polje.« -/
theorem z3_8 : (∀ z : AdjoinRoot p₃, ∃! a : ZMod 3 × ZMod 3 × ZMod 3,
      z = AdjoinRoot.mk p₃ (C a.1 + C a.2.1 * X + C a.2.2 * X ^ 2)) ∧
    Nat.card (AdjoinRoot p₃) = 3 ^ 3 ∧ 3 ^ 3 = 27 ∧ Irreducible p₃ ∧ IsField (AdjoinRoot p₃) := by
  have hi : Fact (Irreducible p₃) := ⟨nerazcepen_p⟩
  refine ⟨?_, moc27, by norm_num, nerazcepen_p, Field.toIsField _⟩
  have hs : Function.Surjective fun a : ZMod 3 × ZMod 3 × ZMod 3 =>
      AdjoinRoot.mk p₃ (C a.1 + C a.2.1 * X + C a.2.2 * X ^ 2) := by
    intro z
    obtain ⟨q, rfl⟩ := AdjoinRoot.mk_surjective z
    have hd : (q %ₘ p₃).natDegree < 3 := by
      have := natDegree_modByMonic_lt q st_p.2 (fun h => by simpa [h] using st_p.1)
      rwa [st_p.1] at this
    refine ⟨((q %ₘ p₃).coeff 0, (q %ₘ p₃).coeff 1, (q %ₘ p₃).coeff 2), ?_⟩
    have h1 : q %ₘ p₃ = C ((q %ₘ p₃).coeff 0) + C ((q %ₘ p₃).coeff 1) * X + C ((q %ₘ p₃).coeff 2) * X ^ 2 := by
      conv_lhs => rw [as_sum_range_C_mul_X_pow' _ hd]
      simp [Finset.sum_range_succ]
    show AdjoinRoot.mk p₃ _ = _
    rw [← h1, AdjoinRoot.mk_eq_mk]
    exact ⟨-(q /ₘ p₃), by linear_combination modByMonic_add_div q p₃⟩
  have hfin : Finite (AdjoinRoot p₃) := Nat.finite_of_card_ne_zero (by rw [moc27]; norm_num)
  have hb := hs.bijective_of_nat_card_le (by rw [moc27]; simp)
  intro z
  obtain ⟨a, ha, hu⟩ := hb.existsUnique z
  exact ⟨a, ha.symm, fun b h => hu b h.symm⟩

/-- Inverz razreda x.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-9
besedilo: »V njem je $x^3 + 2x \equiv -1$, torej $x(x^2 + 2) \equiv -1$ in $x \cdot \bigl(-(x^2 + 2)\bigr) \equiv 1$. Inverz je $-(x^2 + 2) = -x^2 - 2 \equiv 2x^2 + 1$.« -/
theorem z3_9 (x : AdjoinRoot p₃) (hx : x = AdjoinRoot.root p₃) : x ^ 3 + 2 * x = -1 ∧ x * (x ^ 2 + 2) = -1 ∧
    x * (-(x ^ 2 + 2)) = 1 ∧ -(x ^ 2 + 2) = -x ^ 2 - 2 ∧ -x ^ 2 - 2 = 2 * x ^ 2 + 1 := by
  have h : x ^ 3 + 2 * x + 1 = 0 := by
    have h0 : AdjoinRoot.mk p₃ p₃ = 0 := AdjoinRoot.mk_self
    simp only [map_add, map_mul, map_pow, map_one, map_ofNat, AdjoinRoot.mk_X] at h0
    rw [← hx] at h0; exact h0
  have h3 : (3 : AdjoinRoot p₃) = 0 := by
    simpa only [map_ofNat, map_zero] using congrArg (AdjoinRoot.mk p₃) nic3
  exact ⟨by linear_combination h, by linear_combination h, by linear_combination -h, by ring,
    by linear_combination (-(x ^ 2 + 1)) * h3⟩

example := z3_9 _ rfl

/-- Pomožno: kvocient po h ni polje.
pomozno -/
theorem ni_polje_h : AdjoinRoot.mk h₃ (X ^ 2 + X + 2) ≠ 0 ∧ AdjoinRoot.mk h₃ (X ^ 2 + 2 * X + 2) ≠ 0 ∧
    AdjoinRoot.mk h₃ (X ^ 2 + X + 2) * AdjoinRoot.mk h₃ (X ^ 2 + 2 * X + 2) = AdjoinRoot.mk h₃ h₃ ∧
    AdjoinRoot.mk h₃ h₃ = 0 ∧ ¬ IsField (AdjoinRoot h₃) := by
  have hm : (h₃).Monic := by monicity!
  have d : (h₃).natDegree = 4 := by compute_degree!
  have d1 : (X ^ 2 + X + 2 : (ZMod 3)[X]).natDegree = 2 := by compute_degree!
  have d2 : (X ^ 2 + 2 * X + 2 : (ZMod 3)[X]).natDegree = 2 := by compute_degree!
  have n1 : AdjoinRoot.mk h₃ (X ^ 2 + X + 2) ≠ 0 := AdjoinRoot.mk_ne_zero_of_degree_lt hm
    (fun h => by rw [h, natDegree_zero] at d1; omega) (degree_lt_degree (by omega))
  have n2 : AdjoinRoot.mk h₃ (X ^ 2 + 2 * X + 2) ≠ 0 := AdjoinRoot.mk_ne_zero_of_degree_lt hm
    (fun h => by rw [h, natDegree_zero] at d2; omega) (degree_lt_degree (by omega))
  have hp : AdjoinRoot.mk h₃ (X ^ 2 + X + 2) * AdjoinRoot.mk h₃ (X ^ 2 + 2 * X + 2) = AdjoinRoot.mk h₃ h₃ := by
    rw [← map_mul, ← razcep_h]
  refine ⟨n1, n2, hp, AdjoinRoot.mk_self, fun hF => ?_⟩
  obtain ⟨b, hb⟩ := hF.mul_inv_cancel n1
  exact n2 (by linear_combination (-AdjoinRoot.mk h₃ (X ^ 2 + 2 * X + 2)) * hb + b * (hp.trans AdjoinRoot.mk_self))

/-- Kvocient po h ima delitelja niča.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-10
besedilo: »$\mathbb{Z}_3[x]/(h)$ ni polje: ostanka $x^2 + x + 2$ in $x^2 + 2x + 2$ sta neničelna, njun produkt pa je $h \equiv 0$. To sta delitelja niča, enako kot $3$ in $4$ v $\mathbb{Z}_{12}$.« -/
theorem z3_10 : ¬ IsField (AdjoinRoot h₃) ∧ (AdjoinRoot.mk h₃ (X ^ 2 + X + 2) ≠ 0 ∧
    AdjoinRoot.mk h₃ (X ^ 2 + 2 * X + 2) ≠ 0) ∧
    AdjoinRoot.mk h₃ (X ^ 2 + X + 2) * AdjoinRoot.mk h₃ (X ^ 2 + 2 * X + 2) = AdjoinRoot.mk h₃ h₃ ∧
    AdjoinRoot.mk h₃ h₃ = 0 ∧ ((3 : ZMod 12) ≠ 0 ∧ (4 : ZMod 12) ≠ 0 ∧ (3 * 4 : ZMod 12) = 0) :=
  ⟨ni_polje_h.2.2.2.2, ⟨ni_polje_h.1, ni_polje_h.2.1⟩, ni_polje_h.2.2.1, ni_polje_h.2.2.2.1, by decide⟩

/-- Odgovor naloge nad ℤ₃.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#z3-11
besedilo: »Odgovor: $p$ je nerazcepen; $h = (x^2 + x + 2)(x^2 + 2x + 2)$ je razcepen brez ničel; $\mathbb{Z}_3[x]/(p)$ je polje s $27$ elementi, inverz elementa $x$ je $2x^2 + 1$; $\mathbb{Z}_3[x]/(h)$ ni polje.« -/
theorem z3_11 : Irreducible p₃ ∧ h₃ = (X ^ 2 + X + 2) * (X ^ 2 + 2 * X + 2) ∧ (∀ x : ZMod 3, (h₃).eval x ≠ 0) ∧
    IsField (AdjoinRoot p₃) ∧ Nat.card (AdjoinRoot p₃) = 27 ∧
    AdjoinRoot.root p₃ * (2 * AdjoinRoot.root p₃ ^ 2 + 1) = 1 ∧ ¬ IsField (AdjoinRoot h₃) := by
  have h := z3_9 _ rfl
  refine ⟨nerazcepen_p, razcep_h, z3_7.2.2.2, z3_8.2.2.2.2, moc27, ?_, ni_polje_h.2.2.2.2⟩
  rw [← h.2.2.2.2, ← h.2.2.2.1]; exact h.2.2.1

/-- Izrek o deljenju (izpit).
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-1
besedilo: »Izrek: naj bo $F$ polje in $f, g \in F[x]$, $g \neq 0$. Potem obstajata enolično določena $q, r \in F[x]$ z $f = qg + r$ in $\deg r < \deg g$ (ali $r = 0$).« -/
theorem izpit_1 {F : Type*} [Field F] (f g : F[X]) (hg : g ≠ 0) :
    ∃! p : F[X] × F[X], f = p.1 * g + p.2 ∧ (p.2.natDegree < g.natDegree ∨ p.2 = 0) := by
  obtain ⟨p, ⟨h1, h2⟩, h3⟩ := deljenje_eno f g hg
  have e : ∀ r : F[X], r.degree < g.degree ↔ (r.natDegree < g.natDegree ∨ r = 0) := fun r => by
    by_cases hr : r = 0
    · simp [hr, bot_lt_iff_ne_bot, hg]
    · rw [degree_eq_natDegree hr, degree_eq_natDegree hg]; simp [hr]
  exact ⟨p, ⟨h1, (e _).1 h2⟩, fun q hq => h3 q ⟨hq.1, (e _).2 hq.2⟩⟩

example := izpit_1 (X : ℚ[X]) 1 one_ne_zero

/-- Razlika dveh zapisov.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-2
besedilo: »Enoličnost: naj bo $f = q_1g + r_1 = q_2g + r_2$, oba ostanka stopnje manj kot $\deg g$. Potem je $(q_1 - q_2)\,g = r_2 - r_1$.« -/
theorem izpit_2 {F : Type*} [Field F] (f g q₁ q₂ r₁ r₂ : F[X]) (h₁ : f = q₁ * g + r₁) (h₂ : f = q₂ * g + r₂) :
    (q₁ - q₂) * g = r₂ - r₁ := by linear_combination h₂ - h₁

example := izpit_2 (X : ℚ[X]) X 1 1 0 0 (by ring) (by ring)

/-- Enoličnost iz stopenj.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-3
besedilo: »Če bi bil $q_1 \neq q_2$, bi imela leva stran stopnjo $\deg(q_1 - q_2) + \deg g \geq \deg g$, ker v polju ni deliteljev niča in se stopnji seštejeta. Desna stran ima stopnjo manj kot $\deg g$. Protislovje, zato $q_1 = q_2$ in potem $r_1 = r_2$.« -/
theorem izpit_3 {F : Type*} [Field F] (g q₁ q₂ r₁ r₂ : F[X]) (hg : g ≠ 0) (h : (q₁ - q₂) * g = r₂ - r₁)
    (d₁ : r₁.degree < g.degree) (d₂ : r₂.degree < g.degree) :
    (q₁ ≠ q₂ → ((q₁ - q₂) * g).natDegree = (q₁ - q₂).natDegree + g.natDegree ∧
      g.natDegree ≤ (q₁ - q₂).natDegree + g.natDegree) ∧ (r₂ - r₁).degree < g.degree ∧ q₁ = q₂ ∧ r₁ = r₂ := by
  have e := (enolicno (f := q₂ * g + r₂) rfl d₂ q₁ r₁).1 ⟨by linear_combination -h, d₁⟩
  exact ⟨fun hq => ⟨natDegree_mul (sub_ne_zero.2 hq) hg, Nat.le_add_left _ _⟩,
    (degree_sub_le _ _).trans_lt (max_lt d₂ d₁), e⟩

example := izpit_3 (1 : ℚ[X]) 0 0 0 0 one_ne_zero (by simp) (by simp) (by simp)

/-- Izrek o ostanku z dokazom.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-4
besedilo: »Izrek o ostanku: ostanek pri deljenju $f$ z $x - a$ je $f(a)$. Dokaz: $f = q\,(x - a) + r$ z $\deg r < 1$, torej je $r$ konstanta. Vstavimo $x = a$: $f(a) = q(a) \cdot 0 + r = r$.« -/
theorem izpit_4 {F : Type*} [Field F] (f q r : F[X]) (a : F) (h : f = q * (X - C a) + r)
    (hd : r.degree < (X - C a).degree) : r.degree < 1 ∧ (∃ c, r = C c) ∧ f.eval a = q.eval a * 0 + r.eval a ∧
    r = C (f.eval a) := by
  have h1 : r.degree < 1 := by rwa [degree_X_sub_C] at hd
  have h2 := (izrek_o_ostanku f a).1 q r h hd
  exact ⟨h1, ⟨_, h2⟩, by conv_lhs => rw [h]
                         simp, h2⟩

example := izpit_4 (X : ℚ[X]) 1 0 0 (by simp) (by simp)

/-- Ničla natanko pri ostanku 0.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-5
besedilo: »Posledica: $f(a) = 0$ natanko tedaj, ko je $r = 0$, torej ko $(x - a) \mid f$.« -/
theorem izpit_5 {F : Type*} [Field F] (f q r : F[X]) (a : F) (h : f = q * (X - C a) + r)
    (hd : r.degree < (X - C a).degree) : (f.eval a = 0 ↔ r = 0) ∧ (r = 0 ↔ X - C a ∣ f) := by
  have h2 := (izrek_o_ostanku f a).1 q r h hd
  have h3 : f.eval a = 0 ↔ r = 0 := by rw [h2, C_eq_zero]
  exact ⟨h3, h3.symm.trans dvd_iff_isRoot.symm⟩

example := izpit_5 (X : ℚ[X]) 1 0 0 (by simp) (by simp)

/-- Število ničel; pri stopnji 0 jih ni.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-6
besedilo: »Trditev: neničelni polinom stopnje $n$ nad poljem (ali celim kolobarjem) ima največ $n$ ničel. Dokaz z indukcijo po $n$. Pri $n = 0$ je $f$ neničelna konstanta in nima ničel.« -/
theorem izpit_6 {R : Type*} [CommRing R] [IsDomain R] (f : R[X]) (hf : f ≠ 0) :
    (∀ S : Finset R, (∀ x ∈ S, f.eval x = 0) → S.card ≤ f.natDegree) ∧
    (f.natDegree = 0 → (∃ c, c ≠ 0 ∧ f = C c) ∧ ∀ x, f.eval x ≠ 0) := by
  refine ⟨st_nicel f hf, fun h => ?_⟩
  have e := eq_C_of_natDegree_eq_zero h
  have h0 : f.coeff 0 ≠ 0 := fun h1 => hf (by rw [e, h1, C_0])
  exact ⟨⟨_, h0, e⟩, fun x => by rw [e, eval_C]; exact h0⟩

example := (izpit_6 (1 : ℚ[X]) one_ne_zero).2 (by simp)

/-- Ničla odcepi linearni faktor.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-7
besedilo: »Korak: naj bo $\deg f = n \geq 1$. Če $f$ nima ničle, ni kaj dokazovati. Sicer naj bo $a$ ničla; po koraku 5 je $f = q\,(x - a)$ z $\deg q = n - 1$.« -/
theorem izpit_7 {R : Type*} [CommRing R] [IsDomain R] (f : R[X]) (n : ℕ) (hn : 1 ≤ n) (hf : f.natDegree = n) (a : R)
    (ha : f.eval a = 0) : ∃ q : R[X], f = q * (X - C a) ∧ q.natDegree = n - 1 := by
  obtain ⟨q, h1, h2, -⟩ := odcepi f (fun h => by rw [h, natDegree_zero] at hf; omega) a ha
  exact ⟨q, h1, by rw [h2, hf]⟩

example := izpit_7 (X : ℚ[X]) 1 le_rfl (by simp) 0 (by simp)

/-- Indukcijski korak: ostale ničle so ničle q, skupaj jih je največ n.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-8
besedilo: »Za vsako drugo ničlo $b \neq a$ je $0 = f(b) = q(b)(b - a)$. Ker je $b - a \neq 0$ in deliteljev niča ni, je $q(b) = 0$. Vse ničle razen $a$ so torej ničle $q$, teh je po indukcijski predpostavki največ $n - 1$. Skupaj jih je največ $n$.« -/
theorem izpit_8 {R : Type*} [CommRing R] [IsDomain R] (f q : R[X]) (a : R) (n : ℕ) (hn : 1 ≤ n)
    (h : f = q * (X - C a)) (hq : q ≠ 0) (hd : q.natDegree = n - 1) :
    (∀ b, b ≠ a → f.eval b = 0 → 0 = q.eval b * (b - a) ∧ b - a ≠ 0 ∧ q.eval b = 0) ∧
    (∀ S : Finset R, (∀ x ∈ S, x ≠ a ∧ f.eval x = 0) → S.card ≤ n - 1) ∧
    ∀ S : Finset R, (∀ x ∈ S, f.eval x = 0) → S.card ≤ n := by
  have hf : f ≠ 0 := by rw [h]; exact mul_ne_zero hq (X_sub_C_ne_zero a)
  refine ⟨fun b hb h0 => druga_nicla f q a b h hb h0, fun S hS => ?_, fun S hS => ?_⟩
  · rw [← hd]
    exact st_nicel q hq S fun x hx => (druga_nicla f q a x h (hS x hx).1 (hS x hx).2).2.2
  · refine (st_nicel f hf S hS).trans ?_
    rw [h, natDegree_mul hq (X_sub_C_ne_zero a), natDegree_X_sub_C]; omega

example := (izpit_8 (X : ℚ[X]) 1 0 1 le_rfl (by simp) one_ne_zero (by simp)).1 0

/-- V ℤ₁₂ sklep odpove.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#izpit-9
besedilo: »V $\mathbb{Z}_{12}$ odpove sklep v koraku 8: iz $q(b)(b - a) = 0$ ne sledi $q(b) = 0$. Za $f = x^2 - 1$, $a = 1$, $q = x + 1$ in $b = 5$ je $q(5)(5 - 1) = 6 \cdot 4 = 24 \equiv 0$, čeprav $q(5) = 6 \neq 0$. Zato ima $x^2 - 1$ tam štiri ničle: $1, 5, 7, 11$.« -/
theorem izpit_9 : (X ^ 2 - 1 : (ZMod 12)[X]) = (X + 1) * (X - C 1) ∧
    ((X + 1 : (ZMod 12)[X]).eval 5 * (5 - 1) = 6 * 4 ∧ 6 * 4 = 24 ∧ (24 : ZMod 12) = 0) ∧
    ((X + 1 : (ZMod 12)[X]).eval 5 = 6 ∧ (6 : ZMod 12) ≠ 0) ∧
    ∀ x : ZMod 12, (X ^ 2 - 1 : (ZMod 12)[X]).eval x = 0 ↔ x ∈ ({1, 5, 7, 11} : Finset (ZMod 12)) := by
  have h : (X + 1 : (ZMod 12)[X]).eval 5 = 6 := by rw [eval_add, eval_X, eval_one]; decide
  refine ⟨by rw [C_1]; ring, ⟨by rw [h]; decide, by norm_num, by decide⟩, ⟨h, by decide⟩, fun x => ?_⟩
  rw [eval_sub, eval_pow, eval_X, eval_one]
  revert x; decide

/-- Računanje po modulu x² + 1 je množenje kompleksnih števil.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kompleksna
besedilo: »Množenje: $(a + bx)(c + dx) = ac + (ad + bc)x + bd\,x^2$, in ker je $x^2 \equiv -1$, dobiš $(ac - bd) + (ad + bc)x$. To je natanko množenje kompleksnih števil, $x$ igra vlogo $i$.« -/
theorem kompleksna (a b c d : ℝ) : (C a + C b * X) * (C c + C d * X) = C (a * c) + C (a * d + b * c) * X + C (b * d) * X ^ 2 ∧
    (X ^ 2 + 1 : ℝ[X]) ∣ X ^ 2 - -1 ∧
    (X ^ 2 + 1 : ℝ[X]) ∣ (C a + C b * X) * (C c + C d * X) - (C (a * c - b * d) + C (a * d + b * c) * X) ∧
    (⟨a, b⟩ * ⟨c, d⟩ : ℂ) = ⟨a * c - b * d, a * d + b * c⟩ ∧ Complex.I ^ 2 = -1 := by
  refine ⟨by simp only [C_add, C_mul]; ring, ⟨1, by ring⟩, ⟨C (b * d), by simp only [C_add, C_sub, C_mul]; ring⟩,
    Complex.ext (by simp) (by simp), Complex.I_sq⟩

/-- Horner, prvi korak.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#horner-1
besedilo: »Pomnoži z $a$ in prištej naslednjega: $1 \cdot 2 - 3 = -1$.« -/
theorem horner_1 : (1 * 2 - 3 : ℤ) = -1 := by norm_num

/-- Horner, drugi korak.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#horner-2
besedilo: »Ponovi: $-1 \cdot 2 + 0 = -2$.« -/
theorem horner_2 : (-1 * 2 + 0 : ℤ) = -2 := by norm_num

/-- Horner, tretji korak.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#horner-3
besedilo: »Ponovi: $-2 \cdot 2 + 2 = -2$.« -/
theorem horner_3 : (-2 * 2 + 2 : ℤ) = -2 := by norm_num

/-- Horner, zadnji korak je vrednost f(2).
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#horner-4
besedilo: »Zadnjič: $-2 \cdot 2 + 5 = 1$. To je ostanek, $f(2) = 1$.« -/
theorem horner_4 : (-2 * 2 + 5 : ℤ) = 1 ∧ (f₁).eval 2 = 1 := ⟨by norm_num, delj_6.2.2.2.2⟩

/-- Kvocient iz Hornerjevega algoritma.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#horner-5
besedilo: »Prejšnja števila $1, -1, -2, -2$ so koeficienti kvocienta: $f = (x^3 - x^2 - 2x - 2)(x - 2) + 1$.« -/
theorem horner_5 : f₁ = (X ^ 3 - X ^ 2 - 2 * X - 2) * (X - 2) + 1 := by ring

/-- 3 v ℤ₁₂ ni obrnljiv.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-tri-1
besedilo: »Obrnljiv bi bil, če bi obstajal $b$ s $3b \equiv 1$. Ker je $\gcd(3, 12) = 3$, takega $b$ ni.« -/
theorem kviz_tri_1 : (IsUnit (3 : ZMod 12) ↔ ∃ b : ZMod 12, 3 * b = 1) ∧ Nat.gcd 3 12 = 3 ∧ ¬ ∃ b : ZMod 12, 3 * b = 1 :=
  ⟨isUnit_iff_exists_inv, by decide, by decide⟩

/-- 3 je praštevilo v ℤ, v ℤ₁₂ pa delitelj niča.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-tri-2
besedilo: »Da je $3$ praštevilo v $\mathbb{Z}$, ne pove nič o njegovi vlogi v $\mathbb{Z}_{12}$, kjer je $3 \cdot 4 \equiv 0$.« -/
theorem kviz_tri_2 : Prime (3 : ℤ) ∧ (3 * 4 : ZMod 12) = 0 ∧ (3 : ZMod 12) ≠ 0 ∧ (4 : ZMod 12) ≠ 0 :=
  ⟨Int.prime_three, by decide, by decide, by decide⟩

/-- Delitelj niča 3 s pričo b = 4.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-tri-3
besedilo: »Element $a \neq 0$ je delitelj niča, če obstaja $b \neq 0$ z $ab = 0$. Tu je $b = 4$.« -/
theorem kviz_tri_3 : (3 : ZMod 12) ≠ 0 ∧ (∃ b : ZMod 12, b ≠ 0 ∧ 3 * b = 0) ∧ (4 : ZMod 12) ≠ 0 ∧ (3 * 4 : ZMod 12) = 0 := by
  decide

/-- Vsota stopenj velja natanko tedaj, ko produkt vodilnih koeficientov ni nič.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-stopnja-1
besedilo: »Vsota stopenj velja le, če produkt vodilnih koeficientov ni nič. Tu je $4 \cdot 3 \equiv 0$.« -/
theorem kviz_stopnja_1 : (∀ (R : Type) [CommRing R] (f g : R[X]), f ≠ 0 → g ≠ 0 →
      ((f * g).degree = f.degree + g.degree ↔ f.leadingCoeff * g.leadingCoeff ≠ 0)) ∧
    (4 * 3 : ZMod 12) = 0 := by
  refine ⟨fun R _ f g hf hg => ⟨fun h h0 => ?_, fun h => degree_mul' h⟩, by decide⟩
  rw [degree_eq_natDegree hf, degree_eq_natDegree hg, ← Nat.cast_add] at h
  have := coeff_ne_zero_of_eq_degree h
  rw [coeff_mul_degree_add_degree] at this
  exact this h0

example := kviz_stopnja_1.1 ℚ X X X_ne_zero X_ne_zero

/-- Produkt ni ničelni.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-stopnja-2
besedilo: »Ničelni bi bil, če bi vsi koeficienti postali nič. Konstantni člen je $1 \cdot 5 = 5$.« -/
theorem kviz_stopnja_2 : (∀ f : (ZMod 12)[X], f = 0 ↔ ∀ n, f.coeff n = 0) ∧
    ((4 * X ^ 2 + 1) * (3 * X + 5) : (ZMod 12)[X]).coeff 0 = 1 * 5 ∧ 1 * 5 = 5 ∧
    ((4 * X ^ 2 + 1) * (3 * X + 5) : (ZMod 12)[X]) ≠ 0 := by
  have h : ((4 * X ^ 2 + 1) * (3 * X + 5) : (ZMod 12)[X]).coeff 0 = 1 * 5 := by simp [coeff_zero_eq_eval_zero]
  refine ⟨fun f => ⟨fun h n => by rw [h, coeff_zero], fun h => leadingCoeff_eq_zero.1 (h _)⟩, h, by norm_num, fun h0 => ?_⟩
  rw [h0, coeff_zero] at h
  exact absurd h (by decide)

/-- Izračun produkta v ℤ₁₂[x].
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-stopnja-3
besedilo: »$(4x^2 + 1)(3x + 5) = 12x^3 + 20x^2 + 3x + 5 \equiv 8x^2 + 3x + 5$. Člen $12x^3$ izgine, ker je $4$ delitelj niča.« -/
theorem kviz_stopnja_3 : ((4 * X ^ 2 + 1) * (3 * X + 5) : (ZMod 12)[X]) = 12 * X ^ 3 + 20 * X ^ 2 + 3 * X + 5 ∧
    (12 * X ^ 3 + 20 * X ^ 2 + 3 * X + 5 : (ZMod 12)[X]) = 8 * X ^ 2 + 3 * X + 5 ∧ (12 * X ^ 3 : (ZMod 12)[X]) = 0 ∧
    (4 : ZMod 12) ≠ 0 ∧ ∃ b : ZMod 12, b ≠ 0 ∧ 4 * b = 0 :=
  ⟨by ring, by linear_combination (X ^ 3 + X ^ 2) * nic12, by rw [nic12, zero_mul], by decide, by decide⟩

/-- Vrednost v −1.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-ostanek
besedilo: »Po izreku o ostanku: $f(-1) = -1 - 2 - 4 + 1 = -6$.« -/
theorem kviz_ostanek : (∀ q r : ℚ[X], (X ^ 3 - 2 * X ^ 2 + 4 * X + 1 : ℚ[X]) = q * (X - C (-1)) + r →
      r.degree < (X - C (-1) : ℚ[X]).degree → r = C ((X ^ 3 - 2 * X ^ 2 + 4 * X + 1 : ℚ[X]).eval (-1))) ∧
    (X ^ 3 - 2 * X ^ 2 + 4 * X + 1 : ℚ[X]).eval (-1) = -1 - 2 - 4 + 1 ∧ (-1 - 2 - 4 + 1 : ℚ) = -6 :=
  ⟨(izrek_o_ostanku _ _).1, by simp; norm_num, by norm_num⟩

example := kviz_ostanek.1 (X ^ 2 - 3 * X + 7) (C (-6)) (by simp only [map_neg, map_one, map_ofNat]; ring) (st_konst _ _)

/-- Ostanek ni 0.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-ostanek-ne
besedilo: »Ostanek bi bil $0$, če bi bil $-1$ ničla. Tu $f(-1) \neq 0$.« -/
theorem kviz_ostanek_ne : (X - C (-1) ∣ (X ^ 3 - 2 * X ^ 2 + 4 * X + 1 : ℚ[X]) ↔
      (X ^ 3 - 2 * X ^ 2 + 4 * X + 1 : ℚ[X]).eval (-1) = 0) ∧ (X ^ 3 - 2 * X ^ 2 + 4 * X + 1 : ℚ[X]).eval (-1) ≠ 0 :=
  ⟨dvd_iff_isRoot, by rw [kviz_ostanek.2.1]; norm_num⟩

/-- 2 je nasprotni, ne obratni element 5 v ℤ₇.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-inverz-1
besedilo: »$2$ je nasprotni element, ker $5 + 2 \equiv 0$. Inverz za množenje mora dati $5b \equiv 1$; $5 \cdot 2 = 10 \equiv 3$.« -/
theorem kviz_inverz_1 : (5 + 2 : ZMod 7) = 0 ∧ 5 * 2 = 10 ∧ (10 : ZMod 7) = 3 ∧ (5 * 2 : ZMod 7) ≠ 1 := by decide

/-- 5 ni inverz 5 v ℤ₇.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-inverz-2
besedilo: »$5 \cdot 5 = 25 \equiv 4 \pmod 7$, ne $1$.« -/
theorem kviz_inverz_2 : 5 * 5 = 25 ∧ 25 ≡ 4 [MOD 7] ∧ ¬ 5 * 5 ≡ 1 [MOD 7] := by decide

/-- 3 je inverz 5 v ℤ₇.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-inverz-3
besedilo: »$5 \cdot 3 = 15 = 2 \cdot 7 + 1$, torej $5 \cdot 3 \equiv 1 \pmod 7$.« -/
theorem kviz_inverz_3 : 5 * 3 = 15 ∧ 15 = 2 * 7 + 1 ∧ 5 * 3 ≡ 1 [MOD 7] := by decide

/-- Korak k obišče 12/gcd(k, 12) tonov.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#tonov
besedilo: »Korak $k$ obišče $12/\gcd(k, 12)$ različnih tonov« -/
theorem tonov (k : ℕ) : Nat.card (AddSubgroup.zmultiples (k : ZMod 12)) = 12 / Nat.gcd k 12 := by
  rw [Nat.card_zmultiples, ZMod.addOrderOf_coe k (by norm_num), Nat.gcd_comm]

/-- Pomožno: nerazcepen pomeni, da ni produkt dveh polinomov nižje stopnje.
pomozno -/
theorem nerazcepen_iff {F : Type*} [Field F] (p : F[X]) (h1 : 1 ≤ p.natDegree) :
    Irreducible p ↔ ¬ ∃ a b : F[X], p = a * b ∧ a.natDegree < p.natDegree ∧ b.natDegree < p.natDegree := by
  have h0 : p ≠ 0 := fun h => by simp [h] at h1
  constructor
  · rintro hp ⟨a, b, h, ha, hb⟩
    have hd : p.natDegree = a.natDegree + b.natDegree := by
      rw [h] at h0; rw [h, natDegree_mul (left_ne_zero_of_mul h0) (right_ne_zero_of_mul h0)]
    rcases hp.isUnit_or_isUnit h with u | u <;> have := natDegree_eq_zero_of_isUnit u <;> omega
  · intro h
    refine ⟨fun u => by have := natDegree_eq_zero_of_isUnit u; omega, fun a b e => ?_⟩
    by_contra hc
    push Not at hc
    have ha0 : a ≠ 0 := by rintro rfl; exact h0 (by simp [e])
    have hb0 : b ≠ 0 := by rintro rfl; exact h0 (by simp [e])
    have hd : p.natDegree = a.natDegree + b.natDegree := by rw [e, natDegree_mul ha0 hb0]
    have ha : a.natDegree ≠ 0 := fun k => hc.1 (isUnit_iff_degree_eq_zero.2 (by rw [degree_eq_natDegree ha0, k]; rfl))
    have hb : b.natDegree ≠ 0 := fun k => hc.2 (isUnit_iff_degree_eq_zero.2 (by rw [degree_eq_natDegree hb0, k]; rfl))
    exact h ⟨a, b, e, by omega, by omega⟩

example := nerazcepen_iff (X : ℚ[X]) (by simp)

/-- Kriterij: stopnja 2 ali 3 je nerazcepna natanko tedaj, ko ni ničle.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kriterij
besedilo: »Polinom stopnje $2$ ali $3$ je nerazcepen natanko tedaj, ko nima ničle.« -/
theorem kriterij {F : Type*} [Field F] (p : F[X]) (h2 : 2 ≤ p.natDegree) (h3 : p.natDegree ≤ 3) :
    Irreducible p ↔ ∀ x, p.eval x ≠ 0 := by
  have h0 : p ≠ 0 := fun h => by simp [h] at h2
  rw [Polynomial.irreducible_iff_roots_eq_zero_of_degree_le_three h2 h3, Multiset.eq_zero_iff_forall_notMem]
  simp [Polynomial.mem_roots h0, Polynomial.IsRoot]

example := kriterij (X ^ 2 : ℚ[X]) (by simp) (by simp)

/-- Definicija nerazcepnosti, kriterij z ničlami in x² + 1 nad ℝ in ℂ.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#nerazcepni
besedilo: »Polinom stopnje vsaj $1$ je **nerazcepen** nad $F$, če ni produkt dveh polinomov nižje stopnje. Polinom stopnje $2$ ali $3$ je nerazcepen natanko tedaj, ko nima ničle v $F$ (vsak razcep bi imel linearen faktor). Primer: $x^2 + 1$ je nerazcepen nad $\mathbb{R}$, nad $\mathbb{C}$ pa je $(x - i)(x + i)$.« -/
theorem nerazcepni : (∀ (F : Type) [Field F] (p : F[X]), 1 ≤ p.natDegree →
      (Irreducible p ↔ ¬ ∃ a b : F[X], p = a * b ∧ a.natDegree < p.natDegree ∧ b.natDegree < p.natDegree)) ∧
    (∀ (F : Type) [Field F] (p : F[X]), 2 ≤ p.natDegree → p.natDegree ≤ 3 → (Irreducible p ↔ ∀ x, p.eval x ≠ 0) ∧
      ∀ a b : F[X], p = a * b → a.natDegree < p.natDegree → b.natDegree < p.natDegree →
        a.natDegree = 1 ∨ b.natDegree = 1) ∧
    Irreducible (X ^ 2 + 1 : ℝ[X]) ∧ (X ^ 2 + 1 : ℂ[X]) = (X - C Complex.I) * (X + C Complex.I) ∧
    ¬ Irreducible (X ^ 2 + 1 : ℂ[X]) := by
  have hC : (X ^ 2 + 1 : ℂ[X]) = (X - C Complex.I) * (X + C Complex.I) := by
    have : (C Complex.I * C Complex.I : ℂ[X]) = -1 := by rw [← C_mul, Complex.I_mul_I, C_neg, C_1]
    linear_combination this
  refine ⟨fun F _ p => nerazcepen_iff p, fun F _ p h2 h3 => ⟨kriterij p h2 h3, fun a b h ha hb => ?_⟩, ?_, hC, ?_⟩
  · have h0 : p ≠ 0 := fun h => by simp [h] at h2
    have hd : p.natDegree = a.natDegree + b.natDegree := by
      rw [h] at h0; rw [h, natDegree_mul (left_ne_zero_of_mul h0) (right_ne_zero_of_mul h0)]
    omega
  · have hd : (X ^ 2 + 1 : ℝ[X]).natDegree = 2 := by compute_degree!
    refine (kriterij _ hd.ge (by omega)).2 fun x => ?_
    simp only [eval_add, eval_pow, eval_X, eval_one]
    positivity
  · have hd : (X ^ 2 + 1 : ℂ[X]).natDegree = 2 := by compute_degree!
    rw [kriterij _ hd.ge (by omega)]
    exact fun h => h Complex.I (by simp)

example := nerazcepni.2.1 ℚ (X ^ 2) (by simp) (by simp)

/-- Izrek o ostanku nad poljubnim komutativnim kolobarjem.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#ostanek-kolobar
besedilo: »Izrek o ostanku sam velja nad vsakim komutativnim kolobarjem, ker je $x - a$ normiran.« -/
theorem ostanek_kolobar {R : Type*} [CommRing R] (f : R[X]) (a : R) : (X - C a).Monic ∧
    (∃ q : R[X], f = q * (X - C a) + C (f.eval a)) ∧
    (∀ q r : R[X], f = q * (X - C a) + r → r.degree < (X - C a).degree → r = C (f.eval a)) ∧
    (f.eval a = 0 ↔ X - C a ∣ f) := by
  refine ⟨monic_X_sub_C a, ⟨f /ₘ (X - C a), ?_⟩, fun q r h hr => ?_, dvd_iff_isRoot.symm⟩
  · rw [mul_comm, ← modByMonic_X_sub_C_eq_C_eval, add_comm]; exact (modByMonic_add_div f _).symm
  · rcases subsingleton_or_nontrivial R with _ | _
    · exact Subsingleton.elim _ _
    · rw [degree_X_sub_C] at hr
      have hc : r = C (r.coeff 0) := eq_C_of_degree_le_zero (Nat.WithBot.lt_one_iff_le_zero.1 hr)
      rw [h, hc]; simp

example := (ostanek_kolobar (X : ℤ[X]) 0).2.2.1 1 0 (by simp) (by rw [degree_X_sub_C]; simp)

/-- F[x]/(p) je polje natanko tedaj, ko je p nerazcepen (tudi pri p = 0 ali konstanti p).
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kvocient
besedilo: »V splošnem je $F[x]/(p)$ (polinomi nad $F$, računani po modulu $p$) polje natanko tedaj, ko je $p$ nerazcepen.« -/
theorem kvocient {F : Type*} [Field F] (p : F[X]) : IsField (F[X] ⧸ Ideal.span {p}) ↔ Irreducible p := by
  rw [← Ideal.Quotient.maximal_ideal_iff_isField_quotient]
  refine ⟨fun h => ?_, fun h => PrincipalIdealRing.isMaximal_of_irreducible h⟩
  by_cases h0 : p = 0
  · subst h0
    have := h.eq_of_le (J := Ideal.span {(X : F[X])})
      (fun e => not_isUnit_X (Ideal.span_singleton_eq_top.1 e)) (by simp)
    rw [Ideal.span_singleton_eq_span_singleton] at this
    exact absurd (zero_dvd_iff.1 this.dvd) X_ne_zero
  · exact ((Ideal.span_singleton_prime h0).1 h.isPrime).irreducible

/-- Polinom x² + x + 1 nad ℤ₂. -/
local notation "p₂" => (X ^ 2 + X + 1 : (ZMod 2)[X])

/-- Polje s štirimi elementi; x je razred spremenljivke.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#polje-4
besedilo: »Isti trik v $\mathbb{Z}_2$ s polinomom $x^2 + x + 1$ (nima ničle, saj sta vrednosti pri $0$ in $1$ obe $1$) da polje s štirimi elementi $0, 1, x, x + 1$.« -/
theorem polje_4 : ((p₂).eval 0 = 1 ∧ (p₂).eval 1 = 1) ∧ (∀ x : ZMod 2, (p₂).eval x ≠ 0) ∧ Irreducible p₂ ∧
    IsField (AdjoinRoot p₂) ∧ Nat.card (AdjoinRoot p₂) = 4 ∧
    ∀ z : AdjoinRoot p₂, z = 0 ∨ z = 1 ∨ z = AdjoinRoot.root p₂ ∨ z = AdjoinRoot.root p₂ + 1 := by
  have hd : (p₂).natDegree = 2 := by compute_degree!
  have hm : (p₂).Monic := by monicity!
  have hv : ∀ x : ZMod 2, (p₂).eval x = 1 := by
    intro x
    simp only [eval_add, eval_pow, eval_X, eval_one]
    revert x; decide
  have hn : ∀ x : ZMod 2, (p₂).eval x ≠ 0 := fun x => by rw [hv]; decide
  have hi : Irreducible p₂ := (kriterij _ hd.ge (by omega)).2 hn
  have hf : Fact (Irreducible p₂) := ⟨hi⟩
  refine ⟨⟨hv 0, hv 1⟩, hn, hi, Field.toIsField _, ?_, fun z => ?_⟩
  · have := (AdjoinRoot.powerBasis hm.ne_zero).finrank
    rw [AdjoinRoot.powerBasis_dim, hd] at this
    have hfin : Module.Finite (ZMod 2) (AdjoinRoot p₂) := (AdjoinRoot.powerBasis hm.ne_zero).finite
    rw [Module.natCard_eq_pow_finrank (K := ZMod 2), this, Nat.card_zmod]
    norm_num
  · obtain ⟨q, rfl⟩ := AdjoinRoot.mk_surjective z
    have hq : (q %ₘ p₂).natDegree < 2 := by
      have := natDegree_modByMonic_lt q hm (fun h => by simp [h] at hd)
      rwa [hd] at this
    have h1 : q %ₘ p₂ = C ((q %ₘ p₂).coeff 0) + C ((q %ₘ p₂).coeff 1) * X := by
      conv_lhs => rw [as_sum_range_C_mul_X_pow' _ hq]
      simp [Finset.sum_range_succ]
    have h2 : AdjoinRoot.mk p₂ q = AdjoinRoot.mk p₂ (q %ₘ p₂) :=
      AdjoinRoot.mk_eq_mk.2 ⟨q /ₘ p₂, by linear_combination -(modByMonic_add_div q p₂)⟩
    rw [h2, h1]
    have hc : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
    rcases hc ((q %ₘ p₂).coeff 0) with a | a <;> rcases hc ((q %ₘ p₂).coeff 1) with b | b <;>
      simp only [a, b, map_zero, map_one, zero_mul, one_mul, add_zero, zero_add, map_add, AdjoinRoot.mk_X, true_or, or_true]
    exact Or.inr (Or.inr (Or.inr (add_comm _ _)))

/-- Rešitve x² = 1 v ℤ₇, ℤ₁₂ in ℤ₂₄; teh je 2, 4 in 8.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kviz-resitve
besedilo: »$\mathbb{Z}_7$ je polje: le $1$ in $6$. V $\mathbb{Z}_{12}$: $1, 5, 7, 11$. V $\mathbb{Z}_{24}$: $1, 5, 7, 11, 13, 17, 19, 23$.« -/
theorem kviz_resitve : IsField (ZMod 7) ∧ (Finset.univ.filter fun x : ZMod 7 => x ^ 2 = 1) = {1, 6} ∧
    (Finset.univ.filter fun x : ZMod 12 => x ^ 2 = 1) = {1, 5, 7, 11} ∧
    (Finset.univ.filter fun x : ZMod 24 => x ^ 2 = 1) = {1, 5, 7, 11, 13, 17, 19, 23} ∧
    (Finset.univ.filter fun x : ZMod 7 => x ^ 2 = 1).card = 2 ∧
    (Finset.univ.filter fun x : ZMod 12 => x ^ 2 = 1).card = 4 ∧
    (Finset.univ.filter fun x : ZMod 24 => x ^ 2 = 1).card = 8 :=
  ⟨(polje_iff 7).2 (by norm_num), by decide⟩

/-- Kvadrati v ℤ₂₄.
trditev: UNI-ULFMF-ALGEBRA2/kolobarji-in-polinomi#kvadrati-24
besedilo: »v $\mathbb{Z}_{24}$ je kvadrat vsakega lihega števila, ki ni deljivo s $3$, enak $1$.« -/
theorem kvadrati_24 (n : ℕ) (h : Odd n) (h3 : ¬ 3 ∣ n) : (n : ZMod 24) ^ 2 = 1 := by
  have k : ∀ m < 24, m % 2 = 1 → m % 3 ≠ 0 → m ^ 2 % 24 = 1 := by decide
  have := k (n % 24) (Nat.mod_lt _ (by norm_num)) (by rw [Nat.odd_iff] at h; omega) (by omega)
  rw [← Nat.pow_mod] at this
  have h2 : ((n ^ 2 : ℕ) : ZMod 24) = ((1 : ℕ) : ZMod 24) := (ZMod.natCast_eq_natCast_iff _ _ _).2 this
  exact_mod_cast h2

example := kvadrati_24 5 (by decide) (by decide)

end Evklid.Lekcije.UNI_ULFMF_ALGEBRA2.KolobarjiInPolinomi
