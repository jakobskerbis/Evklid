/-
vir: content/lessons/MAT-SS-1/razstavljanje-izrazov.md
sha256: f2e75c3bddddd92c732439b5c293b2151adba5465af6776cec720c575cb0ee5b
Model: izrazi so realne funkcije ali mnogočleniki ℝ[X] (obrazci v Povzetku in Ponovitvi veljajo v vsakem komutativnem
kolobarju). Pravokotnik je množica točk (`pravokotnik`), ploščina njena mera. Enote (m, m², evri) so izpuščene.
Ni v Leanu: definicije in poimenovanja (razstaviti, faktor, popoln razcep, tričlenik, prosti člen, razcepna
enačba) ter postopki in nasveti (poišči največji skupni delitelj in najmanjši eksponent, vrstni red korakov v
Razlagi 5, Povzetku in Ponovitvi, »množiti znaš vedno, pri razstavljanju iščemo vzorec«, »enačbe ne deli z x«
kot navodilo); trditvi »razcep ni popoln« pri 3(2x² − 3x) in (x² − 4)(x² + 4) ter »popoln razcep« na splošno,
ker pojem nerazstavljivosti s celimi števili ni formaliziran (dokazane so enakosti razcepov, da x² + b² pri
b ≠ 0 in x² + c pri c > 0 nimata realnega razcepa (x + m)(x + n) in da je x² + b² nerazcepen v ℝ[X], da x² − 2 nima razcepa (x + a)(x + b) s
celima a, b, in da X³ ne deli X²); »če takega para ni, tričlenika s celimi števili ne moremo razstaviti«
je dokazano kot: iz (x + a)(x + b) = x² + px + q za vse x sledi a + b = p in ab = q; risbe in simulacija
(dokazane so ustrezne enakosti ploščin); zasuk spodnjega kosa črke L kot premik (dokazan je razrez črke L na dva kosa,
enaka ploščina kosa z zamenjanima stranicama in sestavljeni pravokotnik); besedila nalog, vprašanja in točkovanje; ponujeni
odgovori v Preveri se (dokazano je, da so napačne vrednosti oz. razcepi res napačni). Deljenja členov v Primeru 1
(12a²b : 6ab = 2a …) so dokazana za a, b ≠ 0, česar lekcija ne zapiše. Pari števil pri Vietovem pravilu so dokazani v ℝ
kot edina rešitev sistema a + b = p, ab = q.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.RazstavljanjeIzrazov

open Polynomial MeasureTheory

/-! ## Pomožne trditve -/

/-- Pomožno (Razlaga 6): enačbi a = b in c = d sta enakovredni, če je a − b = c − d (prenos členov).
pomozno – pomožna lema o prenosu členov, ki jo uporabljajo drugi izreki; lekcija je ne izreče -/
theorem iff_of_sub {a b c d : ℝ} (h : a - b = c - d) : a = b ↔ c = d := by
  constructor <;> intro h' <;> linarith

/-- Predpostavka `iff_of_sub` se da izpolniti. -/
example : (2 : ℝ) = 2 ↔ (0 : ℝ) = 0 := iff_of_sub (by norm_num)

/-- Razlaga 4, Ustno vprašanje 2, Bolj natančno: če r₁ + r₂ = p in r₁r₂ = q, sta r₁, r₂ (v poljubnem vrstnem
redu) edini števili a, b z a + b = p in ab = q.
pomozno – pomožna lema o enoličnosti para z dano vsoto in produktom, uporabljena v primerih; lekcija je splošno ne izreče -/
theorem par (p q a b r₁ r₂ : ℝ) (hs : r₁ + r₂ = p) (hp : r₁ * r₂ = q) :
    a + b = p ∧ a * b = q ↔ (a = r₁ ∧ b = r₂) ∨ (a = r₂ ∧ b = r₁) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hb : b = p - a := by linarith
    subst hb
    have h : (a - r₁) * (a - r₂) = 0 := by linear_combination -h2 - a * hs + hp
    rcases mul_eq_zero.mp h with h | h
    · left; constructor <;> linarith
    · right; constructor <;> linarith
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact ⟨hs, hp⟩
    · exact ⟨by linarith, by rw [mul_comm]; exact hp⟩

/-- Predpostavki `par` se dajo izpolniti (p = 7, q = 12, r₁ = 3, r₂ = 4). -/
example : (3 : ℝ) + 4 = 7 ∧ (3 : ℝ) * 4 = 12 ↔ ((3 : ℝ) = 3 ∧ (4 : ℝ) = 4) ∨ ((3 : ℝ) = 4 ∧ (4 : ℝ) = 3) :=
  par 7 12 3 4 3 4 (by norm_num) (by norm_num)

/-! ## Model: pravokotnik kot množica točk -/

/-- Pravokotnik v ravnini: točke (x, y) z x₁ < x ≤ x₂ in y₁ < y ≤ y₂. -/
def pravokotnik (x₁ x₂ y₁ y₂ : ℝ) : Set (ℝ × ℝ) := Set.Ioc x₁ x₂ ×ˢ Set.Ioc y₁ y₂

/-- Ploščina pravokotnika (mera množice točk) je zmnožek dolžin stranic.
pomozno -/
theorem ploscina {x₁ x₂ y₁ y₂ : ℝ} (hx : x₁ ≤ x₂) (hy : y₁ ≤ y₂) :
    volume.real (pravokotnik x₁ x₂ y₁ y₂) = (x₂ - x₁) * (y₂ - y₁) := by
  rw [pravokotnik, Measure.volume_eq_prod, measureReal_prod_prod, Real.volume_real_Ioc_of_le hx,
    Real.volume_real_Ioc_of_le hy]

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: 52² = 2704, 48² = 2304, razlika 400; na pamet (52 − 48)(52 + 48) = 4·100 = 400;
pri 50 m² na vrečo je to 400 / 50 = 8 vreč.
trditev: MAT-SS-1/razstavljanje-izrazov#travnik
besedilo: »$52^2 = 2704$ in $48^2 = 2304$, razlika je $400\,\mathrm{m}^2$. Druga gre na pamet: $52^2 - 48^2 = (52 - 48)(52 + 48) = 4 \cdot 100 = 400$. Kupiš $8$ vreč.« -/
theorem travnik : (52 : ℝ) ^ 2 = 2704 ∧ (48 : ℝ) ^ 2 = 2304 ∧ (2704 : ℝ) - 2304 = 400 ∧
    (52 : ℝ) ^ 2 - 48 ^ 2 = (52 - 48) * (52 + 48) ∧ ((52 - 48) * (52 + 48) : ℝ) = 4 * 100 ∧
    (4 * 100 : ℝ) = 400 ∧ (400 : ℝ) / 50 = 8 := by
  norm_num

/-- Zakaj se tega učimo, Razlaga 6, Povzetek: produkt je 0 natanko tedaj, ko je vsaj en faktor 0.
trditev: MAT-SS-1/razstavljanje-izrazov#produkt-nic
besedilo: »Produkt je $0$ natanko tedaj, ko je $0$ vsaj en faktor.« -/
theorem produkt_nic (A B : ℝ) : A * B = 0 ↔ A = 0 ∨ B = 0 := mul_eq_zero

/-! ## Razlaga 1 in 2: izpostavljanje -/

/-- Razlaga 1: 7·13 = 91 in 3x(x + 2) = 3x² + 6x (oz. obratno, razcep).
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga1
besedilo: »pri številih $7 \cdot 13 = 91$, pri izrazih $3x(x + 2) = 3x^2 + 6x$« -/
theorem razlaga1 (x : ℝ) : (7 * 13 : ℝ) = 91 ∧ 3 * x * (x + 2) = 3 * x ^ 2 + 6 * x := by
  constructor
  · norm_num
  · ring

/-- Razlaga 1: razstavljanje je ista enakost v nasprotno smer: 91 = 7·13 (7 in 13 sta praštevili) in 3x² + 6x = 3x(x + 2).
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga1-obratno
besedilo: »pri številih $91 = 7 \cdot 13$, pri izrazih $3x^2 + 6x = 3x(x + 2)$« -/
theorem razlaga1_obratno : (91 = 7 * 13 ∧ Nat.Prime 7 ∧ Nat.Prime 13) ∧
    ∀ x : ℝ, 3 * x ^ 2 + 6 * x = 3 * x * (x + 2) :=
  ⟨by norm_num, fun x => by ring⟩

/-- Razlaga 2, Povzetek: ab + ac = a(b + c).
trditev: MAT-SS-1/razstavljanje-izrazov#izpostavljanje
besedilo: »Distributivnostni zakon $ab + ac = a(b + c)$ preberemo v obratni smeri.« -/
theorem izpostavljanje (a b c : ℝ) : a * b + a * c = a * (b + c) := (mul_add a b c).symm

/-- Primer 1 (formula): ab + ac + ad = a(b + c + d).
trditev: MAT-SS-1/razstavljanje-izrazov#izpostavljanje3
besedilo: »$ab + ac + ad = a(b + c + d)$« -/
theorem izpostavljanje3 (a b c d : ℝ) : a * b + a * c + a * d = a * (b + c + d) := by ring

/-- Razlaga 2: D(12, 18) = 6 in 12x³y − 18x²y² = 6x²y(2x − 3y).
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga2-primer
besedilo: »velja $12x^3y - 18x^2y^2 = 6x^2y(2x - 3y)$« -/
theorem razlaga2_primer (x y : ℝ) : Nat.gcd 12 18 = 6 ∧
    12 * x ^ 3 * y - 18 * x ^ 2 * y ^ 2 = 6 * x ^ 2 * y * (2 * x - 3 * y) := by
  constructor
  · norm_num
  · ring

/-- Razlaga 2: cel oklepaj kot skupni faktor: a(x + 1) + b(x + 1) = (a + b)(x + 1).
trditev: MAT-SS-1/razstavljanje-izrazov#oklepaj-faktor
besedilo: »$a(x+1) + b(x+1) = (a+b)(x+1)$« -/
theorem oklepaj_faktor (a b x : ℝ) : a * (x + 1) + b * (x + 1) = (a + b) * (x + 1) := by ring

/-- Razlaga 2, Premisli: x³ ne deli x² (kot mnogočlenika), zato x³ ni skupni faktor.
trditev: MAT-SS-1/razstavljanje-izrazov#x3-ne-deli
besedilo: »Če bi ga delili z $x^3$, ne bi dobili mnogočlenika, ampak ulomek.« -/
theorem x3_ne_deli : ¬ ((X : ℝ[X]) ^ 3 ∣ X ^ 2) := by
  intro h
  have := Polynomial.natDegree_le_of_dvd h (pow_ne_zero 2 X_ne_zero)
  simp at this

/-- Razlaga 2, Povzetek: po skupinah ax + ay + bx + by = a(x + y) + b(x + y) = (a + b)(x + y).
trditev: MAT-SS-1/razstavljanje-izrazov#po-skupinah
besedilo: »ax + ay + bx + by = a(x+y) + b(x+y) = (a+b)(x+y)« -/
theorem po_skupinah (a b x y : ℝ) : a * x + a * y + b * x + b * y = (a + b) * (x + y) := by
  calc a * x + a * y + b * x + b * y = a * (x + y) + b * (x + y) := by ring
    _ = (a + b) * (x + y) := by ring

/-- Razlaga 2: izpostavljanje negativnega faktorja: −a − b = −(a + b) in b − a = −(a − b).
trditev: MAT-SS-1/razstavljanje-izrazov#minus-izpostavi
besedilo: »$-a - b = -(a+b)$ in $b - a = -(a - b)$« -/
theorem minus_izpostavi (a b : ℝ) : -a - b = -(a + b) ∧ b - a = -(a - b) := by
  constructor <;> ring

/-! ## Razlaga 3: obrazci -/

/-- Razlaga 3, Povzetek: a² − b² = (a − b)(a + b).
trditev: MAT-SS-1/razstavljanje-izrazov#razlika-kvadratov
besedilo: »dva člena, med njima minus, oba kvadrata: $a^2 - b^2 = (a-b)(a+b)$« -/
theorem razlika_kvadratov (a b : ℝ) : a ^ 2 - b ^ 2 = (a - b) * (a + b) := by ring

/-- Razlaga 3, Povzetek: a² + 2ab + b² = (a + b)² in a² − 2ab + b² = (a − b)².
trditev: MAT-SS-1/razstavljanje-izrazov#popolni-kvadrat
besedilo: »$$a^2 \pm 2ab + b^2 = (a \pm b)^2$$« -/
theorem popolni_kvadrat (a b : ℝ) : a ^ 2 + 2 * a * b + b ^ 2 = (a + b) ^ 2 ∧
    a ^ 2 - 2 * a * b + b ^ 2 = (a - b) ^ 2 := by
  constructor <;> ring

/-- Razlaga 3: kvadrat vsote a² + 2ab + b² = (a + b)²; pri x² + 10x + 25 je a = x, b = 5 (2·x·5 = 10x, 5² = 25).
trditev: MAT-SS-1/razstavljanje-izrazov#kvadrat-vsote
besedilo: »trije členi, kvadrat vsote: $a^2 + 2ab + b^2 = (a+b)^2$, npr. $x^2 + 10x + 25 = (x+5)^2$;« -/
theorem kvadrat_vsote : (∀ a b : ℝ, a ^ 2 + 2 * a * b + b ^ 2 = (a + b) ^ 2) ∧
    ∀ x : ℝ, x ^ 2 + 10 * x + 25 = x ^ 2 + 2 * x * 5 + 5 ^ 2 ∧ x ^ 2 + 10 * x + 25 = (x + 5) ^ 2 :=
  ⟨fun a b => by ring, fun x => ⟨by ring, by ring⟩⟩

/-- Razlaga 3: kvadrat razlike a² − 2ab + b² = (a − b)²; pri 4x² − 12x + 9 je a = 2x, b = 3.
trditev: MAT-SS-1/razstavljanje-izrazov#kvadrat-razlike
besedilo: »trije členi, kvadrat razlike: $a^2 - 2ab + b^2 = (a-b)^2$, npr. $4x^2 - 12x + 9 = (2x-3)^2$.« -/
theorem kvadrat_razlike : (∀ a b : ℝ, a ^ 2 - 2 * a * b + b ^ 2 = (a - b) ^ 2) ∧
    ∀ x : ℝ, 4 * x ^ 2 - 12 * x + 9 = (2 * x) ^ 2 - 2 * (2 * x) * 3 + 3 ^ 2 ∧
      4 * x ^ 2 - 12 * x + 9 = (2 * x - 3) ^ 2 :=
  ⟨fun a b => by ring, fun x => ⟨by ring, by ring⟩⟩

/-- Razlaga 3: 9x² = (3x)², 16 = 4², 9x² − 16 = (3x − 4)(3x + 4); x² + 10x + 25 = (x + 5)²;
4x² − 12x + 9 = (2x − 3)².
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga3-primeri
besedilo: »npr. $9x^2 - 16 = (3x-4)(3x+4)$« -/
theorem razlaga3_primeri (x : ℝ) : 9 * x ^ 2 = (3 * x) ^ 2 ∧ (16 : ℝ) = 4 ^ 2 ∧
    9 * x ^ 2 - 16 = (3 * x - 4) * (3 * x + 4) ∧ x ^ 2 + 10 * x + 25 = (x + 5) ^ 2 ∧
    4 * x ^ 2 - 12 * x + 9 = (2 * x - 3) ^ 2 := by
  refine ⟨by ring, by norm_num, by ring, by ring, by ring⟩

/-- Razlaga 3, Povzetek: vsote kvadratov x² + b² (b ≠ 0) ni mogoče zapisati kot (x + m)(x + n) z realnima
m, n.
trditev: MAT-SS-1/razstavljanje-izrazov#vsota-kvadratov
besedilo: »Vsote kvadratov $x^2 + b^2$ (z znakom plus, $b \neq 0$) ni mogoče razstaviti v produkt $(x + m)(x + n)$ z realnima številoma $m$ in $n$.« -/
theorem vsota_kvadratov (b : ℝ) (hb : b ≠ 0) :
    ¬ ∃ m n : ℝ, ∀ x : ℝ, x ^ 2 + b ^ 2 = (x + m) * (x + n) := by
  rintro ⟨m, n, h⟩
  have h0 := h (-m)
  rw [show -m + m = 0 by ring, zero_mul] at h0
  have hb2 : b ^ 2 = 0 := by linarith [neg_sq m, sq_nonneg m, sq_nonneg b]
  exact hb (pow_eq_zero_iff two_ne_zero |>.mp hb2)

/-- Predpostavka `vsota_kvadratov` se da izpolniti (b = 3, x² + 9). -/
example : ¬ ∃ m n : ℝ, ∀ x : ℝ, x ^ 2 + 3 ^ 2 = (x + m) * (x + n) := vsota_kvadratov 3 (by norm_num)

/-- Ustno vprašanje 3 in Bolj natančno: za c > 0 izraza x² + c ni mogoče zapisati kot (x + a)(x + b) z
realnima a, b (pri x = −a je desna stran 0, leva a² + c > 0).
trditev: MAT-SS-1/razstavljanje-izrazov#x2-plus-c
besedilo: »To je protislovje, zato takega razcepa z realnima številoma ni.« -/
theorem x2_plus_c (c : ℝ) (hc : 0 < c) : ¬ ∃ a b : ℝ, ∀ x : ℝ, x ^ 2 + c = (x + a) * (x + b) := by
  rintro ⟨a, b, h⟩
  have h0 := h (-a)
  rw [show -a + a = 0 by ring, zero_mul] at h0
  nlinarith [neg_sq a, sq_nonneg a]

/-- Predpostavka `x2_plus_c` se da izpolniti (c = 1, x² + 1 iz Bolj natančno). -/
example : ¬ ∃ a b : ℝ, ∀ x : ℝ, x ^ 2 + 1 = (x + a) * (x + b) := x2_plus_c 1 one_pos

/-! ## Razlaga 4: Vietovo pravilo -/

/-- Razlaga 4: zmnožek (x + a)(x + b) je tričlenik s koeficientom a + b pri x in prostim členom a·b (kot mnogočlenika).
trditev: MAT-SS-1/razstavljanje-izrazov#zmnozek-triclenik
besedilo: »$$(x+a)(x+b) = x^2 + (a+b)\,x + a\cdot b.$$« -/
theorem zmnozek_triclenik (a b : ℝ) :
    ((X + C a) * (X + C b) : ℝ[X]) = X ^ 2 + C (a + b) * X + C (a * b) ∧
    ((X + C a) * (X + C b) : ℝ[X]).coeff 1 = a + b ∧ ((X + C a) * (X + C b) : ℝ[X]).coeff 0 = a * b := by
  have h : ((X + C a) * (X + C b) : ℝ[X]) = X ^ 2 + C (a + b) * X + C (a * b) := by
    rw [C_add, C_mul]; ring
  refine ⟨h, ?_, ?_⟩
  · rw [h]; simp [coeff_X_pow, coeff_C]
  · simp

/-- Razlaga 4, Bolj natančno: (x + a)(x + b) = x² + bx + ax + ab = x² + (a + b)x + ab.
trditev: MAT-SS-1/razstavljanje-izrazov#zmnozek-dvoclenikov
besedilo: »$(x+a)(x+b) = x^2 + bx + ax + ab = x^2 + (a+b)x + ab$« -/
theorem zmnozek_dvoclenikov (x a b : ℝ) : (x + a) * (x + b) = x ^ 2 + (a + b) * x + a * b := by
  calc (x + a) * (x + b) = x ^ 2 + b * x + a * x + a * b := by ring
    _ = x ^ 2 + (a + b) * x + a * b := by ring

/-- Razlaga 4, Povzetek: če je a + b = p in ab = q, je x² + px + q = (x + a)(x + b).
trditev: MAT-SS-1/razstavljanje-izrazov#vieta
besedilo: »Tričlenik $x^2 + px + q$ je zato enak $(x + a)(x + b)$, če velja $a + b = p$ in $a \cdot b = q$.« -/
theorem vieta (x p q a b : ℝ) (hp : a + b = p) (hq : a * b = q) :
    x ^ 2 + p * x + q = (x + a) * (x + b) := by
  rw [zmnozek_dvoclenikov, hp, hq]

/-- Predpostavki `vieta` se dajo izpolniti (x² + 7x + 12, a = 3, b = 4). -/
example (x : ℝ) : x ^ 2 + 7 * x + 12 = (x + 3) * (x + 4) := vieta x 7 12 3 4 (by norm_num) (by norm_num)

/-- Bolj natančno: primerjava koeficientov; če (x + a)(x + b) = x² + px + q velja za vse x, je a + b = p in
ab = q (če takega para ni, razcepa (x + a)(x + b) ni).
trditev: MAT-SS-1/razstavljanje-izrazov#vieta-obrat
besedilo: »Primerjava z $x^2 + px + q$ da natanko pogoja $a + b = p$ in $a \cdot b = q$.« -/
theorem vieta_obrat (p q a b : ℝ) (h : ∀ x : ℝ, x ^ 2 + p * x + q = (x + a) * (x + b)) :
    a + b = p ∧ a * b = q := by
  have h0 := h 0
  have h1 := h 1
  constructor
  · nlinarith
  · linarith

/-- Predpostavka `vieta_obrat` se da izpolniti (x² + 7x + 12 = (x + 3)(x + 4)). -/
example : (3 : ℝ) + 4 = 7 ∧ (3 : ℝ) * 4 = 12 :=
  vieta_obrat 7 12 3 4 (fun x => by ring)

/-- Razlaga 4: enakost x² + px + q = (x + a)(x + b) velja za vse x natanko tedaj, ko je a + b = p in ab = q.
trditev: MAT-SS-1/razstavljanje-izrazov#vieta-pogoja
besedilo: »$$a + b = p \qquad \text{in} \qquad a \cdot b = q,$$« -/
theorem vieta_pogoja (p q a b : ℝ) :
    (∀ x : ℝ, x ^ 2 + p * x + q = (x + a) * (x + b)) ↔ a + b = p ∧ a * b = q :=
  ⟨vieta_obrat p q a b, fun h x => vieta x p q a b h.1 h.2⟩

/-- Razlaga 4: za cela števila a, b, p, q z a + b = p in ab = q je x² + px + q = (x + a)(x + b) za vsak realni x.
trditev: MAT-SS-1/razstavljanje-izrazov#vieta-potem
besedilo: »in potem je $x^2 + px + q = (x+a)(x+b)$« -/
theorem vieta_potem (p q a b : ℤ) (hp : a + b = p) (hq : a * b = q) (x : ℝ) :
    x ^ 2 + p * x + q = (x + a) * (x + b) := by
  subst hp hq
  push_cast
  ring
/-- Predpostavki trditve `vieta_potem` se dasta izpolniti (x² + 7x + 12). -/
example := vieta_potem 7 12 3 4 (by norm_num) (by norm_num) 1

/-- Razlaga 4: če je ab = q > 0 in a + b = p > 0, sta obe števili pozitivni.
trditev: MAT-SS-1/razstavljanje-izrazov#predznaka-plus-plus
besedilo: »$q > 0$ in $p > 0$: obe števili sta pozitivni;« -/
theorem predznaka_plus_plus (a b p q : ℝ) (hp : a + b = p) (hq : a * b = q) (h1 : 0 < q) (h2 : 0 < p) :
    0 < a ∧ 0 < b := by
  subst hp hq
  rcases pos_and_pos_or_neg_and_neg_of_mul_pos h1 with h | h
  · exact h
  · exact absurd h2 (by linarith)
/-- Predpostavke trditve `predznaka_plus_plus` se dajo izpolniti (3 in 4, p = 7, q = 12). -/
example := predznaka_plus_plus 3 4 7 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: če je ab = q > 0 in a + b = p < 0, sta obe števili negativni.
trditev: MAT-SS-1/razstavljanje-izrazov#predznaka-plus-minus
besedilo: »$q > 0$ in $p < 0$: obe števili sta negativni;« -/
theorem predznaka_plus_minus (a b p q : ℝ) (hp : a + b = p) (hq : a * b = q) (h1 : 0 < q) (h2 : p < 0) :
    a < 0 ∧ b < 0 := by
  subst hp hq
  rcases pos_and_pos_or_neg_and_neg_of_mul_pos h1 with h | h
  · exact absurd h2 (by linarith)
  · exact h
/-- Predpostavke trditve `predznaka_plus_minus` se dajo izpolniti (−3 in −4, p = −7, q = 12). -/
example := predznaka_plus_minus (-3) (-4) (-7) 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: če je ab = q < 0, imata a in b različna predznaka; če je še a + b = p ≠ 0, je eno po absolutni vrednosti
večje in to ima enak predznak kot p.
trditev: MAT-SS-1/razstavljanje-izrazov#predznaka-minus
besedilo: »$q < 0$ (pri poljubnem $p$): števili imata različna predznaka; če je $p \neq 0$, ima večje po absolutni vrednosti enak predznak kot $p$.« -/
theorem predznaka_minus (a b p q : ℝ) (hp : a + b = p) (hq : a * b = q) (h : q < 0) :
    ((0 < a ∧ b < 0) ∨ (a < 0 ∧ 0 < b)) ∧
    (p ≠ 0 → (|b| < |a| ∧ SignType.sign a = SignType.sign p) ∨ (|a| < |b| ∧ SignType.sign b = SignType.sign p)) := by
  subst hp hq
  refine ⟨mul_neg_iff.mp h, fun h' => ?_⟩
  rcases mul_neg_iff.mp h with ⟨ha, hb⟩ | ⟨ha, hb⟩ <;> rcases lt_or_gt_of_ne h' with hs | hs
  · right; rw [abs_of_pos ha, abs_of_neg hb, sign_neg hb, sign_neg hs]; exact ⟨by linarith, rfl⟩
  · left; rw [abs_of_pos ha, abs_of_neg hb, sign_pos ha, sign_pos hs]; exact ⟨by linarith, rfl⟩
  · left; rw [abs_of_neg ha, abs_of_pos hb, sign_neg ha, sign_neg hs]; exact ⟨by linarith, rfl⟩
  · right; rw [abs_of_neg ha, abs_of_pos hb, sign_pos hb, sign_pos hs]; exact ⟨by linarith, rfl⟩
/-- Predpostavke trditve `predznaka_minus` se dajo izpolniti (2 in −7, p = −5, q = −14). -/
example := (predznaka_minus 2 (-7) (-5) (-14) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Razlaga 4, Ustno vprašanje 2: predznaki pri a + b = p, ab = q: pri q > 0 imata a in b isti predznak, in
sicer predznak p; pri q < 0 imata različna predznaka; pri q < 0 in p ≠ 0 nista enako velika po absolutni
vrednosti in tisto, ki je po absolutni vrednosti večje, ima predznak p.
trditev: MAT-SS-1/razstavljanje-izrazov#vieta-predznaki
besedilo: »Če je $q > 0$, imata števili enak predznak, in sicer predznak števila $p$. Če je $q < 0$, imata števili različna predznaka, in če je $p \neq 0$, ima predznak števila $p$ tisto, ki je po absolutni vrednosti večje.« -/
theorem vieta_predznaki (a b p q : ℝ) (hp : a + b = p) (hq : a * b = q) :
    (0 < q → 0 < p → 0 < a ∧ 0 < b) ∧ (0 < q → p < 0 → a < 0 ∧ b < 0) ∧
    (0 < q → (0 < a ∧ 0 < b ∧ 0 < p) ∨ (a < 0 ∧ b < 0 ∧ p < 0)) ∧
    (q < 0 → (0 < a ∧ b < 0) ∨ (a < 0 ∧ 0 < b)) ∧ (q < 0 → p ≠ 0 → |a| ≠ |b|) ∧
    (q < 0 → |b| < |a| → (0 < a ↔ 0 < p)) ∧ (q < 0 → |a| < |b| → (0 < b ↔ 0 < p)) := by
  subst hp hq
  refine ⟨fun h h' => ?_, fun h h' => ?_, fun h => ?_, fun h => mul_neg_iff.mp h, fun h h' => ?_,
    fun h h' => ?_, fun h h' => ?_⟩
  · rcases pos_and_pos_or_neg_and_neg_of_mul_pos h with h2 | h2
    · exact h2
    · exact absurd h' (by linarith)
  · rcases pos_and_pos_or_neg_and_neg_of_mul_pos h with h2 | h2
    · exact absurd h' (by linarith)
    · exact h2
  · rcases pos_and_pos_or_neg_and_neg_of_mul_pos h with h2 | h2
    · exact Or.inl ⟨h2.1, h2.2, by linarith⟩
    · exact Or.inr ⟨h2.1, h2.2, by linarith⟩
  · rcases mul_neg_iff.mp h with ⟨ha, hb⟩ | ⟨ha, hb⟩
    · rw [abs_of_pos ha, abs_of_neg hb]; intro e; exact h' (by linarith)
    · rw [abs_of_neg ha, abs_of_pos hb]; intro e; exact h' (by linarith)
  · rcases mul_neg_iff.mp h with ⟨ha, hb⟩ | ⟨ha, hb⟩
    · rw [abs_of_pos ha, abs_of_neg hb] at h'; constructor <;> intro <;> linarith
    · rw [abs_of_neg ha, abs_of_pos hb] at h'; constructor <;> intro <;> linarith
  · rcases mul_neg_iff.mp h with ⟨ha, hb⟩ | ⟨ha, hb⟩
    · rw [abs_of_pos ha, abs_of_neg hb] at h'; constructor <;> intro <;> linarith
    · rw [abs_of_neg ha, abs_of_pos hb] at h'; constructor <;> intro <;> linarith

/-- Predpostavki `vieta_predznaki` se dajo izpolniti (a = 2, b = −7, p = −5, q = −14 iz Primera 2). -/
example : (-14 : ℝ) < 0 → (0 < (2 : ℝ) ∧ (-7 : ℝ) < 0) ∨ ((2 : ℝ) < 0 ∧ 0 < (-7 : ℝ)) :=
  (vieta_predznaki 2 (-7) (-5) (-14) (by norm_num) (by norm_num)).2.2.2.1

/-- Tudi pogoji v sklepu trditve `vieta_predznaki` se dajo izpolniti (a = 3, b = 4, p = 7, q = 12). -/
example := (vieta_predznaki 3 4 7 12 (by norm_num) (by norm_num)).1 (by norm_num) (by norm_num)

/-- Razlaga 4: x² + 7x + 12: pari 1·12, 2·6, 3·4 z vsotami 13, 8, 7; edini števili z vsoto 7 in produktom 12
sta 3 in 4; x² + 7x + 12 = (x + 3)(x + 4).
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga4-primer
besedilo: »Vsoto $7$ ima par $3$ in $4$, zato je $x^2 + 7x + 12 = (x+3)(x+4)$.« -/
theorem razlaga4_primer (x a b : ℝ) : (1 + 12 : ℝ) = 13 ∧ (2 + 6 : ℝ) = 8 ∧ (3 + 4 : ℝ) = 7 ∧
    (a + b = 7 ∧ a * b = 12 ↔ (a = 3 ∧ b = 4) ∨ (a = 4 ∧ b = 3)) ∧
    x ^ 2 + 7 * x + 12 = (x + 3) * (x + 4) := by
  exact ⟨by norm_num, by norm_num, by norm_num, par 7 12 a b 3 4 (by norm_num) (by norm_num),
    by ring⟩

/-- Razlaga 4, simulacija: pri drsnikih 3 in 3 pravokotnik postane kvadrat (x + 3)(x + 3) = (x + 3)².
trditev: MAT-SS-1/razstavljanje-izrazov#simulacija
besedilo: »Nato nastavi oba drsnika na $3$ in opazuj, da pravokotnik postane kvadrat $(x + 3)^2$.« -/
theorem simulacija (x : ℝ) : (x + 3) * (x + 3) = (x + 3) ^ 2 := (sq (x + 3)).symm

/-- Razlaga 4, Premisli: za x² − 7x + 12 sta števili negativni, −3 in −4 (vsota −7, produkt 12);
x² − 7x + 12 = (x − 3)(x − 4).
trditev: MAT-SS-1/razstavljanje-izrazov#premisli-vieta
besedilo: »zato sta obe negativni: $-3$ in $-4$, torej $x^2 - 7x + 12 = (x-3)(x-4)$.« -/
theorem premisli_vieta (x : ℝ) : (-3 : ℝ) + -4 = -7 ∧ (-3 : ℝ) * -4 = 12 ∧
    x ^ 2 - 7 * x + 12 = (x - 3) * (x - 4) := by
  refine ⟨by norm_num, by norm_num, by ring⟩

/-- Razlaga 4: 2x² − 10x + 12 = 2(x² − 5x + 6) = 2(x − 2)(x − 3).
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga4-koeficient
besedilo: »$2x^2 - 10x + 12 = 2(x^2 - 5x + 6) = 2(x-2)(x-3)$« -/
theorem razlaga4_koeficient (x : ℝ) : 2 * x ^ 2 - 10 * x + 12 = 2 * (x - 2) * (x - 3) := by
  calc 2 * x ^ 2 - 10 * x + 12 = 2 * (x ^ 2 - 5 * x + 6) := by ring
    _ = 2 * (x - 2) * (x - 3) := by ring

/-! ## Razlaga 6: razcepna enačba -/

/-- Razlaga 6: iz A·B = 0 sledi A = 0 ali B = 0; enako velja za produkt poljubno mnogo faktorjev: enak je 0 natanko tedaj,
ko je 0 vsaj en faktor.
trditev: MAT-SS-1/razstavljanje-izrazov#iz-produkta
besedilo: »iz $A \cdot B = 0$ sledi $A = 0$ ali $B = 0$« -/
theorem iz_produkta : (∀ A B : ℝ, A * B = 0 → A = 0 ∨ B = 0) ∧
    ∀ f : List ℝ, f.prod = 0 ↔ ∃ y ∈ f, y = 0 :=
  ⟨fun _ _ h => mul_eq_zero.mp h, fun f => by rw [List.prod_eq_zero_iff]; simp⟩
/-- Predpostavka trditve `iz_produkta` se da izpolniti (A = 0, B = 5). -/
example := iz_produkta.1 0 5 (by norm_num)

/-- Razlaga 6: x³ = x² + 6x ⇔ x³ − x² − 6x = 0 ⇔ x(x² − x − 6) = 0 ⇔ x(x + 2)(x − 3) = 0 ⇔
x = 0 ali x = −2 ali x = 3 (2 + (−3) = −1, 2·(−3) = −6).
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga6
besedilo: »Rešitve so $x_1 = 0$, $x_2 = -2$ in $x_3 = 3$.« -/
theorem razlaga6 (x : ℝ) : x ^ 3 = x ^ 2 + 6 * x ↔ x = 0 ∨ x = -2 ∨ x = 3 := by
  calc x ^ 3 = x ^ 2 + 6 * x ↔ x ^ 3 - x ^ 2 - 6 * x = 0 := iff_of_sub (by ring)
    _ ↔ x * (x ^ 2 - x - 6) = 0 := iff_of_sub (by ring)
    _ ↔ x * (x + 2) * (x - 3) = 0 := iff_of_sub (by ring)
    _ ↔ x = 0 ∨ x = -2 ∨ x = 3 := by
      rw [mul_eq_zero, mul_eq_zero, add_eq_zero_iff_eq_neg, sub_eq_zero, or_assoc]

/-- Razlaga 6: števili z vsoto −1 in produktom −6 sta 2 in −3; preizkus pri x = 3: 27 = 9 + 18.
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga6-preizkus
besedilo: »Preizkus pri $x = 3$: leva stran je $27$, desna $9 + 18 = 27$.« -/
theorem razlaga6_preizkus : (2 : ℝ) + -3 = -1 ∧ (2 : ℝ) * -3 = -6 ∧ (3 : ℝ) ^ 3 = 27 ∧
    (3 : ℝ) ^ 2 + 6 * 3 = 9 + 18 ∧ (9 + 18 : ℝ) = 27 := by
  norm_num

/-- Razlaga 6: z deljenjem z x bi izgubili rešitev x = 0 (je rešitev x³ = x² + 6x, ni pa rešitev x² = x + 6).
trditev: MAT-SS-1/razstavljanje-izrazov#deljenje-z-x
besedilo: »Enačbe ne deli z $x$, ker bi izgubil rešitev $x = 0$.« -/
theorem deljenje_z_x : (0 : ℝ) ^ 3 = 0 ^ 2 + 6 * 0 ∧ (0 : ℝ) ^ 2 ≠ 0 + 6 := by norm_num

/-- Razlaga 6: x(x + 2) = 15 ⇔ x² + 2x − 15 = 0 ⇔ (x + 5)(x − 3) = 0 ⇔ x = −5 ali x = 3; x = 15 ni rešitev.
trditev: MAT-SS-1/razstavljanje-izrazov#razlaga6-past
besedilo: »iz $x(x + 2) = 15$ ne sledi $x = 15$. Najprej zapiši $x^2 + 2x - 15 = 0$, torej $(x + 5)(x - 3) = 0$ in $x_1 = -5$, $x_2 = 3$.« -/
theorem razlaga6_past (x : ℝ) : (x * (x + 2) = 15 ↔ x = -5 ∨ x = 3) ∧ (15 : ℝ) * (15 + 2) ≠ 15 := by
  refine ⟨?_, by norm_num⟩
  calc x * (x + 2) = 15 ↔ x ^ 2 + 2 * x - 15 = 0 := iff_of_sub (by ring)
    _ ↔ (x + 5) * (x - 3) = 0 := iff_of_sub (by ring)
    _ ↔ x = -5 ∨ x = 3 := by rw [mul_eq_zero, add_eq_zero_iff_eq_neg, sub_eq_zero]

/-! ## Rešeni primeri -/

/-- Primer 1, korak 3: deljenje členov s skupnim faktorjem 6ab za a, b ≠ 0: 12a²b : 6ab = 2a, 18ab² : 6ab = 3b in
6ab : 6ab = 1.
trditev: MAT-SS-1/razstavljanje-izrazov#primer1-deljenje
besedilo: »Delimo posamezne člene: $12a^2b : 6ab = 2a$, $18ab^2 : 6ab = 3b$, $6ab : 6ab = 1$.« -/
theorem primer1_deljenje (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    12 * a ^ 2 * b / (6 * a * b) = 2 * a ∧ 18 * a * b ^ 2 / (6 * a * b) = 3 * b ∧ 6 * a * b / (6 * a * b) = 1 := by
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring
/-- Predpostavki trditve `primer1_deljenje` se dasta izpolniti (a = 2, b = 3). -/
example := primer1_deljenje 2 3 (by norm_num) (by norm_num)

/-- Primer 1, korak 4: 12a²b − 18ab² + 6ab = 6ab·2a − 6ab·3b + 6ab·1 = 6ab(2a − 3b + 1).
trditev: MAT-SS-1/razstavljanje-izrazov#primer1-zapis
besedilo: »Zapišemo: $12a^2b - 18ab^2 + 6ab = 6ab(2a - 3b + 1)$.« -/
theorem primer1_zapis (a b : ℝ) :
    12 * a ^ 2 * b - 18 * a * b ^ 2 + 6 * a * b =
      6 * a * b * (2 * a) - 6 * a * b * (3 * b) + 6 * a * b * 1 ∧
    12 * a ^ 2 * b - 18 * a * b ^ 2 + 6 * a * b = 6 * a * b * (2 * a - 3 * b + 1) := by
  constructor <;> ring

/-- Primer 1, korak 5: preizkus z množenjem: 6ab·2a = 12a²b, 6ab·3b = 18ab², 6ab·1 = 6ab.
trditev: MAT-SS-1/razstavljanje-izrazov#primer1-preizkus
besedilo: »Preizkus: $6ab \cdot 2a = 12a^2b$, $6ab \cdot 3b = 18ab^2$, $6ab \cdot 1 = 6ab$. Ujema se.« -/
theorem primer1_preizkus (a b : ℝ) : 6 * a * b * (2 * a) = 12 * a ^ 2 * b ∧
    6 * a * b * (3 * b) = 18 * a * b ^ 2 ∧ 6 * a * b * 1 = 6 * a * b := by
  refine ⟨by ring, by ring, by ring⟩

/-- Primer 1: D(12, 18, 6) = 6; preizkus 6ab·2a = 12a²b, 6ab·3b = 18ab², 6ab·1 = 6ab;
12a²b − 18ab² + 6ab = 6ab(2a − 3b + 1).
trditev: MAT-SS-1/razstavljanje-izrazov#primer1
besedilo: »Odgovor: $12a^2b - 18ab^2 + 6ab = 6ab(2a - 3b + 1)$.« -/
theorem primer1 (a b : ℝ) : Nat.gcd (Nat.gcd 12 18) 6 = 6 ∧ 6 * a * b * (2 * a) = 12 * a ^ 2 * b ∧
    6 * a * b * (3 * b) = 18 * a * b ^ 2 ∧ 6 * a * b * 1 = 6 * a * b ∧
    12 * a ^ 2 * b - 18 * a * b ^ 2 + 6 * a * b = 6 * a * b * (2 * a - 3 * b + 1) := by
  refine ⟨by norm_num, by ring, by ring, by ring, by ring⟩

/-- Primer 2 (obrazec): če je a + b = p in ab = q, sta x² + px + q in (x + a)(x + b) ista mnogočlenika; velja tudi obratno.
trditev: MAT-SS-1/razstavljanje-izrazov#vieta-obrazec
besedilo: »Vietovo pravilo: $x^2 + px + q = (x+a)(x+b)$, če je $a + b = p$ in $a \cdot b = q$.« -/
theorem vieta_obrazec (p q a b : ℝ) :
    (X ^ 2 + C p * X + C q : ℝ[X]) = (X + C a) * (X + C b) ↔ a + b = p ∧ a * b = q := by
  rw [(zmnozek_triclenik a b).1]
  constructor
  · intro h
    have h1 := congrArg (fun r : ℝ[X] => r.coeff 1) h
    have h0 := congrArg (fun r : ℝ[X] => r.coeff 0) h
    simp [coeff_X_pow, coeff_C] at h1 h0
    exact ⟨h1.symm, h0.symm⟩
  · rintro ⟨rfl, rfl⟩; rfl

/-- Primer 2, korak 3: pari naravnih faktorjev števila 14 so 1·14 in 2·7 (in zamenjana); vsoti 1 + (−14) = −13 in
2 + (−7) = −5; med celimi števili imata produkt −14 in vsoto −5 le 2 in −7.
trditev: MAT-SS-1/razstavljanje-izrazov#primer2-pari
besedilo: »Pari faktorjev števila $14$ so $1 \cdot 14$ in $2 \cdot 7$. Pri paru $1$ in $-14$ je vsota $-13$, pri paru $2$ in $-7$ pa $2 + (-7) = -5$. Drugi par ustreza.« -/
theorem primer2_pari : Nat.divisorsAntidiagonal 14 = {(1, 14), (2, 7), (7, 2), (14, 1)} ∧
    (1 : ℤ) + -14 = -13 ∧ (2 : ℤ) + -7 = -5 ∧
    ∀ a b : ℤ, a + b = -5 ∧ a * b = -14 ↔ (a = 2 ∧ b = -7) ∨ (a = -7 ∧ b = 2) := by
  refine ⟨by decide, by norm_num, by norm_num, fun a b => ?_⟩
  have := par (-5) (-14) a b 2 (-7) (by norm_num) (by norm_num)
  exact_mod_cast this

/-- Primer 2: edini števili z vsoto −5 in produktom −14 sta 2 in −7 (par 1, −14 ima vsoto −13);
x² − 5x − 14 = (x + 2)(x − 7) = x² − 7x + 2x − 14.
trditev: MAT-SS-1/razstavljanje-izrazov#primer2
besedilo: »Zapišemo $a = 2$ in $b = -7$: $x^2 - 5x - 14 = (x+2)(x-7)$.« -/
theorem primer2 (x a b : ℝ) : (1 : ℝ) + -14 = -13 ∧ (2 : ℝ) + -7 = -5 ∧
    (a + b = -5 ∧ a * b = -14 ↔ (a = 2 ∧ b = -7) ∨ (a = -7 ∧ b = 2)) ∧
    (x + 2) * (x - 7) = x ^ 2 - 7 * x + 2 * x - 14 ∧ x ^ 2 - 7 * x + 2 * x - 14 = x ^ 2 - 5 * x - 14 := by
  exact ⟨by norm_num, by norm_num, par (-5) (-14) a b 2 (-7) (by norm_num) (by norm_num), by ring, by ring⟩

/-- Primer 2, korak 5: preizkus (x + 2)(x − 7) = x² − 7x + 2x − 14 = x² − 5x − 14.
trditev: MAT-SS-1/razstavljanje-izrazov#primer2-preizkus
besedilo: »Preizkus: $(x+2)(x-7) = x^2 - 7x + 2x - 14 = x^2 - 5x - 14$« -/
theorem primer2_preizkus (x : ℝ) : (x + 2) * (x - 7) = x ^ 2 - 7 * x + 2 * x - 14 ∧
    x ^ 2 - 7 * x + 2 * x - 14 = x ^ 2 - 5 * x - 14 := by
  constructor <;> ring

/-- Primer 2: pri x > 7 sta obe stranici x + 2 in x − 7 pozitivni.
trditev: MAT-SS-1/razstavljanje-izrazov#primer2-pogoj
besedilo: »Pogoj $x > 7$ poskrbi, da je tudi $x - 7$ pozitivna dolžina.« -/
theorem primer2_pogoj (x : ℝ) (hx : 7 < x) : 0 < x + 2 ∧ 0 < x - 7 := by
  constructor <;> linarith

/-- Predpostavka `primer2_pogoj` se da izpolniti (x = 17). -/
example : 0 < (17 : ℝ) + 2 ∧ 0 < (17 : ℝ) - 7 := primer2_pogoj 17 (by norm_num)

/-- Primer 2: pri x = 17 je x + 2 = 19, x − 7 = 10, 19·10 = 190 = 17² − 5·17 − 14.
trditev: MAT-SS-1/razstavljanje-izrazov#primer2-vrednost
besedilo: »Pri $x = 17$: $x + 2 = 19$ in $x - 7 = 10$.« -/
theorem primer2_vrednost : (17 + 2 : ℝ) = 19 ∧ (17 - 7 : ℝ) = 10 ∧ (19 * 10 : ℝ) = 190 ∧
    (17 : ℝ) ^ 2 - 5 * 17 - 14 = 190 := by
  norm_num

/-- Primer 2, korak 7: pri x = 17 je zmnožek stranic x + 2 in x − 7 enak 19·10 = 190, toliko je tudi x² − 5x − 14.
trditev: MAT-SS-1/razstavljanje-izrazov#primer2-preverba
besedilo: »Preverba: $19 \cdot 10 = 190$ in $17^2 - 5 \cdot 17 - 14 = 190$.« -/
theorem primer2_preverba :
    let f : ℝ → ℝ := fun x => x ^ 2 - 5 * x - 14
    ((17 + 2) * (17 - 7) : ℝ) = 19 * 10 ∧ (19 * 10 : ℝ) = 190 ∧ f 17 = 17 ^ 2 - 5 * 17 - 14 ∧ f 17 = 190 := by
  intro f
  refine ⟨by norm_num, by norm_num, rfl, by simp only [f]; norm_num⟩

/-- Primer 2, odgovor: celi števili a, b, za kateri je x² − 5x − 14 = (x + a)(x + b) za vse x, sta le 2 in −7; jasa s
stranicama x + 2 in x − 7 ima za x > 7 ploščino x² − 5x − 14, pri x = 17 pa merita stranici 19 in 10.
trditev: MAT-SS-1/razstavljanje-izrazov#primer2-odgovor
besedilo: »Odgovor: stranici jase sta $(x + 2)\,\mathrm{m}$ in $(x - 7)\,\mathrm{m}$, pri $x = 17$ merita $19\,\mathrm{m}$ in $10\,\mathrm{m}$.« -/
theorem primer2_odgovor :
    (∀ a b : ℤ, (∀ x : ℝ, x ^ 2 - 5 * x - 14 = (x + a) * (x + b)) ↔ (a = 2 ∧ b = -7) ∨ (a = -7 ∧ b = 2)) ∧
    (∀ x : ℝ, 7 < x → volume.real (pravokotnik 0 (x + 2) 0 (x - 7)) = x ^ 2 - 5 * x - 14) ∧
    (17 + 2 : ℝ) = 19 ∧ (17 - 7 : ℝ) = 10 := by
  refine ⟨fun a b => ?_, fun x hx => ?_, by norm_num, by norm_num⟩
  · rw [← primer2_pari.2.2.2 a b]
    have h := vieta_pogoja (-5) (-14) a b
    have e : (∀ x : ℝ, x ^ 2 - 5 * x - 14 = (x + a) * (x + b)) ↔
        ∀ x : ℝ, x ^ 2 + -5 * x + -14 = (x + a) * (x + b) := by
      refine forall_congr' fun x => ?_
      rw [show x ^ 2 - 5 * x - 14 = x ^ 2 + -5 * x + -14 by ring]
    rw [e, h]
    exact_mod_cast Iff.rfl
  · rw [ploscina (by linarith) (by linarith)]; ring
/-- Predpostavka trditve `primer2_odgovor` se da izpolniti (x = 17). -/
example := primer2_odgovor.2.1 17 (by norm_num)

/-- Primer 3 (obrazci): izpostavljanje, po skupinah in razlika kvadratov, v vsakem komutativnem kolobarju (tudi za izraze).
trditev: MAT-SS-1/razstavljanje-izrazov#primer3-obrazci
besedilo: »$ab + ac = a(b + c)$, $\quad ax + ay + bx + by = (a+b)(x+y)$, $\quad a^2 - b^2 = (a-b)(a+b)$« -/
theorem primer3_obrazci {R : Type*} [CommRing R] (a b c x y : R) : a * b + a * c = a * (b + c) ∧
    a * x + a * y + b * x + b * y = (a + b) * (x + y) ∧ a ^ 2 - b ^ 2 = (a - b) * (a + b) := by
  refine ⟨by ring, by ring, by ring⟩

/-- Primer 3, korak 1: koeficienti 2, 4, 18 in 36 so deljivi z 2; 2x³ + 4x² − 18x − 36 = 2(x³ + 2x² − 9x − 18).
trditev: MAT-SS-1/razstavljanje-izrazov#primer3-izpostavi
besedilo: »Vsi koeficienti so deljivi z $2$, zato izpostavimo $2$: $2x^3 + 4x^2 - 18x - 36 = 2(x^3 + 2x^2 - 9x - 18)$.« -/
theorem primer3_izpostavi : (∀ k ∈ [(2 : ℤ), 4, -18, -36], 2 ∣ k) ∧
    ∀ x : ℝ, 2 * x ^ 3 + 4 * x ^ 2 - 18 * x - 36 = 2 * (x ^ 3 + 2 * x ^ 2 - 9 * x - 18) :=
  ⟨by decide, fun x => by ring⟩
/-- Predpostavka trditve `primer3_izpostavi` (koeficient izraza) se da izpolniti: −18. -/
example := primer3_izpostavi.1 (-18) (by decide)

/-- Primer 3, korak 4: x² − 9 = x² − 3² = (x − 3)(x + 3).
trditev: MAT-SS-1/razstavljanje-izrazov#primer3-kvadrata
besedilo: »Drugi faktor je razlika kvadratov, $x^2 - 9 = (x-3)(x+3)$.« -/
theorem primer3_kvadrata (x : ℝ) : x ^ 2 - 9 = x ^ 2 - 3 ^ 2 ∧ x ^ 2 - 9 = (x - 3) * (x + 3) := by
  constructor <;> ring

/-- Primer 3: 2x³ + 4x² − 18x − 36 = 2(x³ + 2x² − 9x − 18) = 2(x²(x + 2) − 9(x + 2)) = 2(x + 2)(x² − 9)
= 2(x + 2)(x − 3)(x + 3).
trditev: MAT-SS-1/razstavljanje-izrazov#primer3
besedilo: »Odgovor: $2x^3 + 4x^2 - 18x - 36 = 2(x+2)(x-3)(x+3)$.« -/
theorem primer3 (x : ℝ) : 2 * x ^ 3 + 4 * x ^ 2 - 18 * x - 36 = 2 * (x + 2) * (x - 3) * (x + 3) := by
  calc 2 * x ^ 3 + 4 * x ^ 2 - 18 * x - 36 = 2 * (x ^ 3 + 2 * x ^ 2 - 9 * x - 18) := by ring
    _ = 2 * (x ^ 2 * (x + 2) - 9 * (x + 2)) := by ring
    _ = 2 * ((x + 2) * (x ^ 2 - 9)) := by ring
    _ = 2 * (x + 2) * (x - 3) * (x + 3) := by ring

/-- Primer 3, preizkus: (x − 3)(x + 3) = x² − 9, (x + 2)(x² − 9) = x³ + 2x² − 9x − 18; pri x = 1:
2 + 4 − 18 − 36 = −48 in 2·3·(−2)·4 = −48.
trditev: MAT-SS-1/razstavljanje-izrazov#primer3-preizkus
besedilo: »Preverimo še pri $x = 1$: prvotni izraz je $2 + 4 - 18 - 36 = -48$, razcep pa $2 \cdot 3 \cdot (-2) \cdot 4 = -48$.« -/
theorem primer3_preizkus (x : ℝ) : (x - 3) * (x + 3) = x ^ 2 - 9 ∧
    (x + 2) * (x ^ 2 - 9) = x ^ 3 + 2 * x ^ 2 - 9 * x - 18 ∧
    (2 + 4 - 18 - 36 : ℝ) = -48 ∧ (2 * 3 * (-2) * 4 : ℝ) = -48 := by
  refine ⟨by ring, by ring, by norm_num, by norm_num⟩

/-- Primer 4 (obrazec): a² − b² = (a − b)(a + b) z a = x + 3 in b = x − 3; oklepaja sta tedaj 6 in 2x.
trditev: MAT-SS-1/razstavljanje-izrazov#primer4-obrazec
besedilo: »$a^2 - b^2 = (a - b)(a + b)$, kjer sta $a = x + 3$ in $b = x - 3$« -/
theorem primer4_obrazec : (∀ a b : ℝ, a ^ 2 - b ^ 2 = (a - b) * (a + b)) ∧
    ∀ x a b : ℝ, a = x + 3 → b = x - 3 → a - b = 6 ∧ a + b = 2 * x ∧ a ^ 2 - b ^ 2 = 6 * (2 * x) := by
  refine ⟨fun a b => by ring, ?_⟩
  rintro x a b rfl rfl
  refine ⟨by ring, by ring, by ring⟩
/-- Predpostavki trditve `primer4_obrazec` se dasta izpolniti (x = 10, a = 13, b = 7). -/
example := primer4_obrazec.2 10 13 7 (by norm_num) (by norm_num)

/-- Primer 4, korak 2: razlika ploščin kvadratov s stranicama x + 3 in x − 3 (x > 3) je
(x + 3)² − (x − 3)² = [(x + 3) − (x − 3)][(x + 3) + (x − 3)].
trditev: MAT-SS-1/razstavljanje-izrazov#primer4-zapis
besedilo: »Zapišemo: $(x + 3)^2 - (x - 3)^2 = \big[(x + 3) - (x - 3)\big]\big[(x + 3) + (x - 3)\big]$.« -/
theorem primer4_zapis (x : ℝ) (hx : 3 < x) :
    volume.real (pravokotnik 0 (x + 3) 0 (x + 3)) - volume.real (pravokotnik 0 (x - 3) 0 (x - 3)) =
      (x + 3) ^ 2 - (x - 3) ^ 2 ∧
    (x + 3) ^ 2 - (x - 3) ^ 2 = ((x + 3) - (x - 3)) * ((x + 3) + (x - 3)) := by
  rw [ploscina (by linarith) (by linarith), ploscina (by linarith) (by linarith)]
  constructor <;> ring
/-- Predpostavka trditve `primer4_zapis` se da izpolniti (x = 10). -/
example := primer4_zapis 10 (by norm_num)

/-- Primer 4: (x + 3)² − (x − 3)² = [(x + 3) − (x − 3)][(x + 3) + (x − 3)] = 6·2x = 12x; pri x = 10:
13² − 7² = 169 − 49 = 120 = 12·10.
trditev: MAT-SS-1/razstavljanje-izrazov#primer4
besedilo: »zato je razlika $6 \cdot 2x = 12x\,\mathrm{m}^2$. Pri $x = 10$: $13^2 - 7^2 = 169 - 49 = 120$ in $12 \cdot 10 = 120$.« -/
theorem primer4 (x : ℝ) : (x + 3) ^ 2 - (x - 3) ^ 2 = 12 * x ∧ (13 : ℝ) ^ 2 - 7 ^ 2 = 169 - 49 ∧
    (169 - 49 : ℝ) = 120 ∧ (12 * 10 : ℝ) = 120 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  calc (x + 3) ^ 2 - (x - 3) ^ 2 = ((x + 3) - (x - 3)) * ((x + 3) + (x - 3)) := by ring
    _ = 6 * (2 * x) := by ring
    _ = 12 * x := by ring

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 4x² + 4x = 4x(x + 1), ne 4x·x.
trditev: MAT-SS-1/razstavljanje-izrazov#napaka-enica
besedilo: »Pravilno: $4x^2 + 4x = 4x(x + 1)$.« -/
theorem napaka_enica : (∀ x : ℝ, 4 * x ^ 2 + 4 * x = 4 * x * (x + 1)) ∧
    (¬ ∀ x : ℝ, 4 * x ^ 2 + 4 * x = 4 * x * x) := by
  refine ⟨fun x => by ring, fun h => ?_⟩
  have := h 1; norm_num at this

/-- Pogoste napake 2: 6x² − 9x = 3x(2x − 3) (tudi = 3(2x² − 3x)); x⁴ − 16 = (x² − 4)(x² + 4)
= (x − 2)(x + 2)(x² + 4), kjer x² + 4 nima realnega razcepa.
trditev: MAT-SS-1/razstavljanje-izrazov#napaka-popoln
besedilo: »Pravilno: $6x^2 - 9x = 3x(2x - 3)$ in $x^4 - 16 = (x-2)(x+2)(x^2+4)$.« -/
theorem napaka_popoln (x : ℝ) : 6 * x ^ 2 - 9 * x = 3 * x * (2 * x - 3) ∧
    6 * x ^ 2 - 9 * x = 3 * (2 * x ^ 2 - 3 * x) ∧ x ^ 4 - 16 = (x ^ 2 - 4) * (x ^ 2 + 4) ∧
    x ^ 4 - 16 = (x - 2) * (x + 2) * (x ^ 2 + 4) ∧
    ¬ ∃ m n : ℝ, ∀ x : ℝ, x ^ 2 + 2 ^ 2 = (x + m) * (x + n) := by
  exact ⟨by ring, by ring, by ring, by ring, vsota_kvadratov 2 (by norm_num)⟩

/-- Pogoste napake 3 in Ponovitev: −x² + 4x = −x(x − 4), ne −x(x + 4).
trditev: MAT-SS-1/razstavljanje-izrazov#napaka-minus
besedilo: »Pravilno: $-x^2 + 4x = -x(x - 4)$.« -/
theorem napaka_minus : (∀ x : ℝ, -x ^ 2 + 4 * x = -x * (x - 4)) ∧
    (¬ ∀ x : ℝ, -x ^ 2 + 4 * x = -x * (x + 4)) := by
  refine ⟨fun x => by ring, fun h => ?_⟩
  have := h 1; norm_num at this

/-- Pogoste napake 4: x² + 9 ≠ (x + 3)², x² − 9 ≠ (x − 3)², (x + 3)² = x² + 6x + 9, x² − 9 = (x − 3)(x + 3),
x² + 9 ni razstavljiv (z realnimi m, n).
trditev: MAT-SS-1/razstavljanje-izrazov#napaka-obrazci
besedilo: »Pravilno: $x^2 - 9 = (x-3)(x+3)$, izraz $x^2 + 9$ ostane nerazstavljen.« -/
theorem napaka_obrazci : (¬ ∀ x : ℝ, x ^ 2 + 9 = (x + 3) ^ 2) ∧ (¬ ∀ x : ℝ, x ^ 2 - 9 = (x - 3) ^ 2) ∧
    (∀ x : ℝ, (x + 3) ^ 2 = x ^ 2 + 6 * x + 9) ∧ (∀ x : ℝ, x ^ 2 - 9 = (x - 3) * (x + 3)) ∧
    ¬ ∃ m n : ℝ, ∀ x : ℝ, x ^ 2 + 9 = (x + m) * (x + n) := by
  refine ⟨fun h => ?_, fun h => ?_, fun x => by ring, fun x => by ring, ?_⟩
  · have := h 1; norm_num at this
  · have := h 0; norm_num at this
  · exact x2_plus_c 9 (by norm_num)

/-- Pogoste napake 5 in Ponovitev: x² − 5x + 6 ≠ (x + 2)(x + 3) (2 + 3 = 5 ≠ −5); edini števili z vsoto −5 in
produktom 6 sta −2 in −3; x² − 5x + 6 = (x − 2)(x − 3).
trditev: MAT-SS-1/razstavljanje-izrazov#napaka-vieta
besedilo: »iščeš števili z vsoto $-5$ in produktom $6$, to sta $-2$ in $-3$, zato je $x^2 - 5x + 6 = (x-2)(x-3)$.« -/
theorem napaka_vieta (a b : ℝ) : (¬ ∀ x : ℝ, x ^ 2 - 5 * x + 6 = (x + 2) * (x + 3)) ∧ (2 + 3 : ℝ) ≠ -5 ∧
    (a + b = -5 ∧ a * b = 6 ↔ (a = -2 ∧ b = -3) ∨ (a = -3 ∧ b = -2)) ∧
    (∀ x : ℝ, x ^ 2 - 5 * x + 6 = (x - 2) * (x - 3)) := by
  refine ⟨fun h => ?_, by norm_num, par (-5) 6 a b (-2) (-3) (by norm_num) (by norm_num),
    fun x => by ring⟩
  have := h 1; norm_num at this

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: ab + ac = a(b + c); enako izpostavimo skupni faktor iz vsote poljubno mnogo členov.
trditev: MAT-SS-1/razstavljanje-izrazov#povzetek-skupni-faktor
besedilo: »$$ab + ac = a(b + c)$$« -/
theorem povzetek_skupni_faktor : (∀ a b c : ℝ, a * b + a * c = a * (b + c)) ∧
    ∀ (a : ℝ) (cleni : List ℝ), (cleni.map fun b => a * b).sum = a * cleni.sum :=
  ⟨fun a b c => by ring, fun a cleni => by
    have h := List.sum_map_mul_left cleni (fun b => b) a
    rwa [List.map_id'] at h⟩

/-- Ponovitev: ab + ac = a(b + c), v vsakem komutativnem kolobarju (tudi za izraze).
trditev: MAT-SS-1/razstavljanje-izrazov#povzetek-izpostavljanje
besedilo: »$ab + ac = a(b + c)$ (na pamet)« -/
theorem povzetek_izpostavljanje {R : Type*} [CommRing R] (a b c : R) : a * b + a * c = a * (b + c) := by ring

/-- Povzetek in Ponovitev: ax + ay + bx + by = (a + b)(x + y), v vsakem komutativnem kolobarju.
trditev: MAT-SS-1/razstavljanje-izrazov#povzetek-skupine
besedilo: »$ax + ay + bx + by = (a + b)(x + y)$« -/
theorem povzetek_skupine {R : Type*} [CommRing R] (a b x y : R) :
    a * x + a * y + b * x + b * y = (a + b) * (x + y) := by ring

/-- Povzetek in Ponovitev: a² − b² = (a − b)(a + b), v vsakem komutativnem kolobarju.
trditev: MAT-SS-1/razstavljanje-izrazov#povzetek-razlika
besedilo: »$a^2 - b^2 = (a - b)(a + b)$« -/
theorem povzetek_razlika {R : Type*} [CommRing R] (a b : R) : a ^ 2 - b ^ 2 = (a - b) * (a + b) := by ring

/-- Povzetek: x² + b² (b ≠ 0) je kot mnogočlenik z realnimi koeficienti nerazcepen, torej ga ne razstavimo na noben
način (ne le v obliki (x + m)(x + n)).
trditev: MAT-SS-1/razstavljanje-izrazov#povzetek-vsota-kvadratov
besedilo: »Vsote $x^2 + b^2$ ($b \neq 0$) z realnimi števili ne razstaviš.« -/
theorem povzetek_vsota_kvadratov (b : ℝ) (hb : b ≠ 0) : Irreducible (X ^ 2 + C (b ^ 2) : ℝ[X]) := by
  have hd : (X ^ 2 + C (b ^ 2) : ℝ[X]).natDegree = 2 := by compute_degree!
  refine irreducible_of_degree_le_three_of_not_isRoot (by rw [hd]; decide) fun x hx => ?_
  have h : x ^ 2 + b ^ 2 = 0 := by simpa [IsRoot] using hx
  have : 0 < b ^ 2 := by positivity
  linarith [sq_nonneg x]
/-- Predpostavka trditve `povzetek_vsota_kvadratov` se da izpolniti (x² + 9, b = 3). -/
example := povzetek_vsota_kvadratov 3 (by norm_num)

/-- Povzetek: x² + px + q = (x + a)(x + b), če je a + b = p in ab = q, v vsakem komutativnem kolobarju.
trditev: MAT-SS-1/razstavljanje-izrazov#povzetek-vieta
besedilo: »$$x^2 + px + q = (x + a)(x + b)$$« -/
theorem povzetek_vieta {R : Type*} [CommRing R] (x p q a b : R) (hp : a + b = p) (hq : a * b = q) :
    x ^ 2 + p * x + q = (x + a) * (x + b) := by
  subst hp hq; ring
/-- Predpostavki trditve `povzetek_vieta` se dasta izpolniti (p = 7, q = 12). -/
example := povzetek_vieta (1 : ℝ) 7 12 3 4 (by norm_num) (by norm_num)

/-- Ponovitev: a² ± 2ab + b² = (a ± b)² (oba predznaka), v vsakem komutativnem kolobarju.
trditev: MAT-SS-1/razstavljanje-izrazov#ponovitev-kvadrat
besedilo: »$a^2 \pm 2ab + b^2 = (a \pm b)^2$« -/
theorem ponovitev_kvadrat {R : Type*} [CommRing R] (a b : R) :
    a ^ 2 + 2 * a * b + b ^ 2 = (a + b) ^ 2 ∧ a ^ 2 - 2 * a * b + b ^ 2 = (a - b) ^ 2 := by
  constructor <;> ring

/-- Ponovitev: če je x² + px + q = (x + a)(x + b) za vse x, a + b = p, ab = q, sta −a in −b natanko ničli tričlenika.
trditev: MAT-SS-1/razstavljanje-izrazov#ponovitev-vieta
besedilo: »$x^2 + px + q = (x + a)(x + b)$, $a + b = p$, $a \cdot b = q$« -/
theorem ponovitev_vieta (p q a b : ℝ) (hp : a + b = p) (hq : a * b = q) :
    (∀ x : ℝ, x ^ 2 + p * x + q = (x + a) * (x + b)) ∧ ∀ x : ℝ, x ^ 2 + p * x + q = 0 ↔ x = -a ∨ x = -b := by
  have h : ∀ x : ℝ, x ^ 2 + p * x + q = (x + a) * (x + b) := fun x => vieta x p q a b hp hq
  exact ⟨h, fun x => by rw [h x, mul_eq_zero, add_eq_zero_iff_eq_neg, add_eq_zero_iff_eq_neg]⟩
/-- Predpostavki trditve `ponovitev_vieta` se dasta izpolniti (p = 7, q = 12). -/
example := ponovitev_vieta 7 12 3 4 (by norm_num) (by norm_num)

/-- Ponovitev: 4x² + 4x = 4x·x + 4x·1 = 4x(x + 1); brez enice bi dobili 4x·x, kar je pravilno le pri x = 0.
trditev: MAT-SS-1/razstavljanje-izrazov#ponovitev-enica
besedilo: »Pri izpostavljanju ostane $1$: $4x^2 + 4x = 4x(x + 1)$.« -/
theorem ponovitev_enica (x : ℝ) : 4 * x ^ 2 + 4 * x = 4 * x * x + 4 * x * 1 ∧
    4 * x ^ 2 + 4 * x = 4 * x * (x + 1) ∧ (4 * x ^ 2 + 4 * x = 4 * x * x ↔ x = 0) := by
  refine ⟨by ring, by ring, fun h => by linarith, fun h => by rw [h]; ring⟩

/-- Ponovitev: −x² + 4x = −x(x − 4); z neobrnjenim predznakom, −x(x + 4), bi bilo pravilno le pri x = 0.
trditev: MAT-SS-1/razstavljanje-izrazov#ponovitev-minus
besedilo: »Ko izpostaviš $-x$, obrni predznake: $-x^2 + 4x = -x(x - 4)$.« -/
theorem ponovitev_minus (x : ℝ) : -x ^ 2 + 4 * x = -x * (x - 4) ∧
    (-x ^ 2 + 4 * x = -x * (x + 4) ↔ x = 0) := by
  refine ⟨by ring, fun h => by linarith, fun h => by rw [h]; ring⟩

/-- Ponovitev: pri x² − 5x + 6 = (x − 2)(x − 3) je vsota −2 + (−3) = −5 in produkt (−2)(−3) = 6; pri (x + 2)(x + 3) je
produkt pravi, vsota pa ne.
trditev: MAT-SS-1/razstavljanje-izrazov#ponovitev-vsota-produkt
besedilo: »Pri Vieti preveri vsoto in produkt: $x^2 - 5x + 6 = (x - 2)(x - 3)$.« -/
theorem ponovitev_vsota_produkt : (-2 : ℝ) + -3 = -5 ∧ (-2 : ℝ) * -3 = 6 ∧
    (∀ x : ℝ, x ^ 2 - 5 * x + 6 = (x - 2) * (x - 3)) ∧ (2 * 3 : ℝ) = 6 ∧ (2 + 3 : ℝ) ≠ -5 := by
  refine ⟨by norm_num, by norm_num, fun x => by ring, by norm_num, by norm_num⟩

/-! ## Za maturo -/

/-- Naloga 1, korak 1: edini števili z vsoto −13 in zmnožkom 36 sta −4 in −9, zato je x⁴ − 13x² + 36 = (x² − 4)(x² − 9).
trditev: MAT-SS-1/razstavljanje-izrazov#naloga1-vieta
besedilo: »Izraz je tričlenik v $x^2$: iščemo števili z vsoto $-13$ in zmnožkom $36$. To sta $-4$ in $-9$, zato je $x^4 - 13x^2 + 36 = (x^2 - 4)(x^2 - 9)$.« -/
theorem naloga1_vieta : (∀ a b : ℝ, a + b = -13 ∧ a * b = 36 ↔ (a = -4 ∧ b = -9) ∨ (a = -9 ∧ b = -4)) ∧
    ∀ x : ℝ, x ^ 4 - 13 * x ^ 2 + 36 = (x ^ 2) ^ 2 + -13 * x ^ 2 + 36 ∧
      x ^ 4 - 13 * x ^ 2 + 36 = (x ^ 2 - 4) * (x ^ 2 - 9) :=
  ⟨fun a b => par (-13) 36 a b (-4) (-9) (by norm_num) (by norm_num), fun x => ⟨by ring, by ring⟩⟩

/-- Naloga 1, korak 2: x² − 4 = (x − 2)(x + 2) in x² − 9 = (x − 3)(x + 3).
trditev: MAT-SS-1/razstavljanje-izrazov#naloga1-kvadrata
besedilo: »Oba faktorja sta razliki kvadratov: $x^2 - 4 = (x - 2)(x + 2)$ in $x^2 - 9 = (x - 3)(x + 3)$.« -/
theorem naloga1_kvadrata (x : ℝ) : x ^ 2 - 4 = (x - 2) * (x + 2) ∧ x ^ 2 - 9 = (x - 3) * (x + 3) := by
  constructor <;> ring

/-- Naloga 1: −4 + (−9) = −13, (−4)(−9) = 36; x⁴ − 13x² + 36 = (x² − 4)(x² − 9) = (x − 2)(x + 2)(x − 3)(x + 3).
trditev: MAT-SS-1/razstavljanje-izrazov#naloga1
besedilo: »Odgovor: $x^4 - 13x^2 + 36 = (x - 2)(x + 2)(x - 3)(x + 3)$.« -/
theorem naloga1 (x : ℝ) : (-4 : ℝ) + -9 = -13 ∧ (-4 : ℝ) * -9 = 36 ∧
    x ^ 4 - 13 * x ^ 2 + 36 = (x ^ 2 - 4) * (x ^ 2 - 9) ∧
    (x ^ 2 - 4) * (x ^ 2 - 9) = (x - 2) * (x + 2) * (x - 3) * (x + 3) := by
  refine ⟨by norm_num, by norm_num, by ring, by ring⟩

/-- Naloga 1, preizkus pri x = 1: 1 − 13 + 36 = 24 in (−1)·3·(−2)·4 = 24.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga1-preizkus
besedilo: »Preizkus pri $x = 1$: izvirni izraz je $1 - 13 + 36 = 24$, razcep pa $(-1) \cdot 3 \cdot (-2) \cdot 4 = 24$.« -/
theorem naloga1_preizkus : (1 - 13 + 36 : ℝ) = 24 ∧ ((-1) * 3 * (-2) * 4 : ℝ) = 24 ∧
    (1 : ℝ) ^ 4 - 13 * 1 ^ 2 + 36 = 1 - 13 + 36 := by
  norm_num

/-- Naloga 2 a): x³ − 2x² − 4x + 8 = x²(x − 2) − 4(x − 2) = (x − 2)(x² − 4) = (x − 2)(x − 2)(x + 2)
= (x − 2)²(x + 2).
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2a
besedilo: »zato je izraz enak $(x - 2)(x - 2)(x + 2) = (x - 2)^2(x + 2)$.« -/
theorem naloga2a (x : ℝ) : x ^ 3 - 2 * x ^ 2 - 4 * x + 8 = (x - 2) ^ 2 * (x + 2) := by
  calc x ^ 3 - 2 * x ^ 2 - 4 * x + 8 = x ^ 2 * (x - 2) - 4 * (x - 2) := by ring
    _ = (x - 2) * (x ^ 2 - 4) := by ring
    _ = (x - 2) * (x - 2) * (x + 2) := by ring
    _ = (x - 2) ^ 2 * (x + 2) := by ring

/-- Naloga 2 a), preizkus pri x = 1: 1 − 2 − 4 + 8 = 3 in (−1)²·3 = 3.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2a-preizkus
besedilo: »Preizkus pri $x = 1$: $1 - 2 - 4 + 8 = 3$ in $(-1)^2 \cdot 3 = 3$.« -/
theorem naloga2a_preizkus : (1 - 2 - 4 + 8 : ℝ) = 3 ∧ (-1 : ℝ) ^ 2 * 3 = 3 := by norm_num

/-- Naloga 2 b), korak 4: enačba x³ − 2x² − 4x + 8 = 0 je (x − 2)²(x + 2) = 0, kar velja natanko tedaj, ko je vsaj en
faktor enak 0.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2b-produkt
besedilo: »Enačba je $(x - 2)^2(x + 2) = 0$. Produkt je enak $0$ natanko takrat, ko je vsaj en faktor enak $0$.« -/
theorem naloga2b_produkt (x : ℝ) : (x ^ 3 - 2 * x ^ 2 - 4 * x + 8 = 0 ↔ (x - 2) ^ 2 * (x + 2) = 0) ∧
    ((x - 2) ^ 2 * (x + 2) = 0 ↔ x - 2 = 0 ∨ x + 2 = 0) := by
  rw [naloga2a, mul_eq_zero, pow_eq_zero_iff two_ne_zero]
  exact ⟨Iff.rfl, Iff.rfl⟩

/-- Naloga 2 b), korak 5: x − 2 = 0 ⇔ x = 2 (tudi (x − 2)² = 0 ⇔ x = 2: dvakratni faktor da isto rešitev), x + 2 = 0 ⇔
x = −2; 2 je dvojna, −2 enojna ničla mnogočlenika (x − 2)²(x + 2).
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2b-resitvi
besedilo: »Iz $x - 2 = 0$ dobimo $x_1 = 2$ (faktor $x - 2$ nastopa dvakrat, a da isto rešitev), iz $x + 2 = 0$ pa $x_2 = -2$.« -/
theorem naloga2b_resitvi : (∀ x : ℝ, x - 2 = 0 ↔ x = 2) ∧ (∀ x : ℝ, (x - 2) ^ 2 = 0 ↔ x = 2) ∧
    (∀ x : ℝ, x + 2 = 0 ↔ x = -2) ∧ ((X - C 2) ^ 2 * (X - C (-2)) : ℝ[X]).roots = {2, 2, -2} := by
  refine ⟨fun x => sub_eq_zero, fun x => by rw [pow_eq_zero_iff two_ne_zero, sub_eq_zero],
    fun x => add_eq_zero_iff_eq_neg, ?_⟩
  rw [roots_mul (mul_ne_zero (pow_ne_zero 2 (X_sub_C_ne_zero 2)) (X_sub_C_ne_zero (-2))), roots_pow,
    roots_X_sub_C, roots_X_sub_C]
  rfl

/-- Naloga 2 b): x³ − 2x² − 4x + 8 = 0 ⇔ (x − 2)²(x + 2) = 0 ⇔ x = 2 ali x = −2.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2b
besedilo: »rešitvi enačbe sta $2$ in $-2$« -/
theorem naloga2b (x : ℝ) : x ^ 3 - 2 * x ^ 2 - 4 * x + 8 = 0 ↔ x = 2 ∨ x = -2 := by
  rw [naloga2a, mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Naloga 2 c): pri x = 52 je x − 2 = 50, x + 2 = 54, vrednost 50²·54 = 2500·54 = 2500·50 + 2500·4
= 125000 + 10000 = 135000.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2c
besedilo: »pri $x = 52$ je vrednost izraza $135\,000$« -/
theorem naloga2c : (52 - 2 : ℝ) = 50 ∧ (52 + 2 : ℝ) = 54 ∧
    (52 : ℝ) ^ 3 - 2 * 52 ^ 2 - 4 * 52 + 8 = 135000 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  calc (52 : ℝ) ^ 3 - 2 * 52 ^ 2 - 4 * 52 + 8 = (52 - 2) ^ 2 * (52 + 2) := naloga2a 52
    _ = 50 ^ 2 * 54 := by norm_num
    _ = 2500 * 54 := by norm_num
    _ = 2500 * 50 + 2500 * 4 := by norm_num
    _ = 125000 + 10000 := by norm_num
    _ = 135000 := by norm_num

/-- Naloga 2 c), korak 6: pri x = 52 je x − 2 = 50, x + 2 = 54, vrednost razcepa (x − 2)²(x + 2) pa 50²·54 = 2500·54; to je
tudi vrednost izraza x³ − 2x² − 4x + 8.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2c-vstavi
besedilo: »Pri $x = 52$ je $x - 2 = 50$ in $x + 2 = 54$, zato je vrednost $50^2 \cdot 54 = 2500 \cdot 54$.« -/
theorem naloga2c_vstavi (x : ℝ) (hx : x = 52) : x - 2 = 50 ∧ x + 2 = 54 ∧
    x ^ 3 - 2 * x ^ 2 - 4 * x + 8 = 50 ^ 2 * 54 ∧ (50 ^ 2 * 54 : ℝ) = 2500 * 54 := by
  subst hx
  rw [naloga2a]
  norm_num
/-- Predpostavka trditve `naloga2c_vstavi` se da izpolniti. -/
example := naloga2c_vstavi 52 rfl

/-- Naloga 2 c), korak 7: 2500·54 = 2500·50 + 2500·4 = 125 000 + 10 000 = 135 000 (razčlenjevalni zakon).
trditev: MAT-SS-1/razstavljanje-izrazov#naloga2c-racun
besedilo: »$2500 \cdot 54 = 2500 \cdot 50 + 2500 \cdot 4 = 125\,000 + 10\,000 = 135\,000$.« -/
theorem naloga2c_racun : (2500 * 54 : ℕ) = 2500 * 50 + 2500 * 4 ∧ 2500 * 50 + 2500 * 4 = 125000 + 10000 ∧
    125000 + 10000 = 135000 := by
  norm_num

/-! ## Drugače -/

/-- Na sliki: a(b + c) = ab + ac; razlika kvadratov kot lik L: a² − b² = a(a − b) + b(a − b) = (a − b)(a + b);
Vieta: (x + 3)(x + 4) = x² + 4x + 3x + 12 = x² + 7x + 12.
trditev: MAT-SS-1/razstavljanje-izrazov#na-sliki
besedilo: »Vsota ploščin je $x^2 + 4x + 3x + 12 = x^2 + 7x + 12$.« -/
theorem na_sliki (a b c x : ℝ) : a * (b + c) = a * b + a * c ∧
    a ^ 2 - b ^ 2 = a * (a - b) + b * (a - b) ∧ a * (a - b) + b * (a - b) = (a - b) * (a + b) ∧
    (x + 3) * (x + 4) = x ^ 2 + 4 * x + 3 * x + 12 ∧ x ^ 2 + 4 * x + 3 * x + 12 = x ^ 2 + 7 * x + 12 := by
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Na sliki: iz kvadrata s stranico a izrežemo kvadrat s stranico b (0 < b < a) v spodnjem desnem kotu. Ostanek (črka L) ima
ploščino a² − b² in je brez prekrivanja sestavljen iz zgornjega traku (širina a, višina a − b) in spodnjega levega kosa
(širina a − b, višina b). Kos z zamenjanima stranicama (širina b, višina a − b) ima isto ploščino; desno ob traku nastane
pravokotnik s širino a + b in višino a − b, zato je a² − b² = (a − b)(a + b).
trditev: MAT-SS-1/razstavljanje-izrazov#lik-l
besedilo: »Iz kvadrata s stranico $a$ izreži kvadrat s stranico $b$ v spodnjem desnem kotu. Ostane lik v obliki črke L s ploščino $a^2 - b^2$. Razreži ga na zgornji trak (višina $a-b$, širina $a$) in spodnji levi kos (višina $b$, širina $a-b$). Drugi kos zasukaj in ga prilepi desno k prvemu. Nastane pravokotnik z višino $a-b$ in širino $a+b$, torej $a^2 - b^2 = (a-b)(a+b)$.« -/
theorem lik_L (a b : ℝ) (hb : 0 < b) (hab : b < a) :
    let L := pravokotnik 0 a 0 a \ pravokotnik (a - b) a 0 b
    volume.real L = a ^ 2 - b ^ 2 ∧
    (L = pravokotnik 0 a b a ∪ pravokotnik 0 (a - b) 0 b ∧
      Disjoint (pravokotnik 0 a b a) (pravokotnik 0 (a - b) 0 b)) ∧
    volume.real (pravokotnik 0 (a - b) 0 b) = volume.real (pravokotnik a (a + b) b a) ∧
    (pravokotnik 0 a b a ∪ pravokotnik a (a + b) b a = pravokotnik 0 (a + b) b a ∧
      Disjoint (pravokotnik 0 a b a) (pravokotnik a (a + b) b a)) ∧
    volume.real (pravokotnik 0 (a + b) b a) = (a - b) * (a + b) ∧ a ^ 2 - b ^ 2 = (a - b) * (a + b) := by
  intro L
  refine ⟨?_, ⟨?_, ?_⟩, ?_, ⟨?_, ?_⟩, ?_, by ring⟩
  · have hs : pravokotnik (a - b) a 0 b ⊆ pravokotnik 0 a 0 a :=
      Set.prod_mono (Set.Ioc_subset_Ioc (by linarith) le_rfl) (Set.Ioc_subset_Ioc le_rfl hab.le)
    have hf : volume (pravokotnik 0 a 0 a) ≠ ⊤ :=
      ((Metric.isBounded_Ioc _ _).prod (Metric.isBounded_Ioc _ _)).measure_lt_top.ne
    simp only [L]
    rw [measureReal_sdiff hs (measurableSet_Ioc.prod measurableSet_Ioc) hf, ploscina (by linarith) (by linarith),
      ploscina (by linarith) (by linarith)]
    ring
  · ext ⟨x, y⟩
    simp only [L, pravokotnik, Set.mem_sdiff, Set.mem_union, Set.mem_prod, Set.mem_Ioc]
    constructor
    · rintro ⟨⟨⟨h1, h2⟩, h3, h4⟩, h⟩
      rcases le_or_gt y b with hy | hy
      · right
        refine ⟨⟨h1, ?_⟩, h3, hy⟩
        by_contra hx
        exact h ⟨⟨not_le.1 hx, h2⟩, h3, hy⟩
      · exact Or.inl ⟨⟨h1, h2⟩, hy, h4⟩
    · rintro (⟨⟨h1, h2⟩, h3, h4⟩ | ⟨⟨h1, h2⟩, h3, h4⟩)
      · exact ⟨⟨⟨h1, h2⟩, by linarith, h4⟩, fun h => by linarith [h.2.2]⟩
      · exact ⟨⟨⟨h1, by linarith⟩, h3, by linarith⟩, fun h => by linarith [h.1.1]⟩
  · rw [Set.disjoint_left]
    rintro ⟨x, y⟩ ⟨-, h1, -⟩ ⟨-, -, h2⟩
    exact absurd h1 (not_lt.2 h2)
  · rw [ploscina (by linarith) (by linarith), ploscina (by linarith) (by linarith)]; ring
  · rw [pravokotnik, pravokotnik, pravokotnik, ← Set.union_prod,
      Set.Ioc_union_Ioc_eq_Ioc (by linarith) (by linarith)]
  · rw [Set.disjoint_left]
    rintro ⟨x, y⟩ ⟨⟨-, h1⟩, -⟩ ⟨⟨h2, -⟩, -⟩
    exact absurd h2 (not_lt.2 h1)
  · rw [ploscina (by linarith) (by linarith)]; ring
/-- Predpostavki trditve `lik_L` se dasta izpolniti (a = 52, b = 48 iz uvoda). -/
example := lik_L 52 48 (by norm_num) (by norm_num)

/-- Nakup: 12 zvezkov po z in 12 svinčnikov po s stane 12z + 12s, kar je enako kot 12 kompletov po z + s: 12(z + s).
trditev: MAT-SS-1/razstavljanje-izrazov#nakup
besedilo: »Kupiš $12$ zvezkov po $z$ evrov in $12$ svinčnikov po $s$ evrov. Plačilo je $12z + 12s$. Lažje je najprej izračunati ceno enega kompleta in jo pomnožiti: $12(z + s)$« -/
theorem nakup (z s : ℝ) : (∑ _i : Fin 12, z) + ∑ _i : Fin 12, s = 12 * z + 12 * s ∧
    ∑ _i : Fin 12, (z + s) = 12 * (z + s) ∧ 12 * z + 12 * s = 12 * (z + s) := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  refine ⟨by norm_num, by norm_num, by ring⟩

/-- Iz vsakdanjega življenja: 12z + 12s = 12(z + s); 37·8 + 37·2 = 37·10 = 370;
98·102 = (100 − 2)(100 + 2) = 100² − 2² = 10000 − 4 = 9996; 47·53 = (50 − 3)(50 + 3) = 50² − 3² = 2491;
terasa pri x = 2: (2 + 3)(2 + 4) = 5·6 = 30 = 4 + 14 + 12.
trditev: MAT-SS-1/razstavljanje-izrazov#vsakdan
besedilo: »$98 \cdot 102 = (100-2)(100+2) = 100^2 - 2^2 = 10\,000 - 4 = 9\,996$« -/
theorem vsakdan (z s : ℝ) : 12 * z + 12 * s = 12 * (z + s) ∧ (37 * 8 + 37 * 2 : ℝ) = 37 * 10 ∧
    (37 * 10 : ℝ) = 370 ∧ (98 * 102 : ℝ) = (100 - 2) * (100 + 2) ∧
    ((100 - 2) * (100 + 2) : ℝ) = 100 ^ 2 - 2 ^ 2 ∧ (100 ^ 2 - 2 ^ 2 : ℝ) = 10000 - 4 ∧ (10000 - 4 : ℝ) = 9996 ∧
    (47 * 53 : ℝ) = (50 - 3) * (50 + 3) ∧ ((50 - 3) * (50 + 3) : ℝ) = 50 ^ 2 - 3 ^ 2 ∧
    (50 ^ 2 - 3 ^ 2 : ℝ) = 2491 ∧ ((2 + 3) * (2 + 4) : ℝ) = 5 * 6 ∧ (5 * 6 : ℝ) = 30 ∧
    (2 : ℝ) ^ 2 + 7 * 2 + 12 = 4 + 14 + 12 ∧ (4 + 14 + 12 : ℝ) = 30 := by
  refine ⟨by ring, ?_⟩
  norm_num

/-- Terasa: pravokotnik s stranicama x + 3 in x + 4 (x > 0) ima ploščino x² + 7x + 12; pri x = 2 sta stranici 5 in 6, ploščina
30, tričlenik pa da 4 + 14 + 12 = 30.
trditev: MAT-SS-1/razstavljanje-izrazov#terasa
besedilo: »Razcep $(x+3)(x+4)$ pove, da sta stranici dolgi $x+3$ in $x+4$ metra. Za $x = 2$ je to pravokotnik $5\,\text{m} \times 6\,\text{m}$ s ploščino $30\,\text{m}^2$, kar se ujema s $4 + 14 + 12 = 30$.« -/
theorem terasa :
    (∀ x : ℝ, 0 < x → volume.real (pravokotnik 0 (x + 3) 0 (x + 4)) = x ^ 2 + 7 * x + 12) ∧
    (2 + 3 : ℝ) = 5 ∧ (2 + 4 : ℝ) = 6 ∧ volume.real (pravokotnik 0 5 0 6) = 30 ∧
    (2 : ℝ) ^ 2 + 7 * 2 + 12 = 4 + 14 + 12 ∧ (4 + 14 + 12 : ℝ) = 30 := by
  refine ⟨fun x hx => ?_, by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  · rw [ploscina (by linarith) (by linarith)]; ring
  · rw [ploscina (by norm_num) (by norm_num)]; norm_num
/-- Predpostavka trditve `terasa` se da izpolniti (x = 2). -/
example := terasa.1 2 (by norm_num)

/-- Korak za korakom, naloga A, korak 1: D(4, 36) = 4, zato je 4x³ − 36x = 4x(x² − 9).
trditev: MAT-SS-1/razstavljanje-izrazov#naloga-a-izpostavi
besedilo: »| 1 | Izpostavimo $4x$ (koeficienta sta $4$ in $36$, $D(4, 36) = 4$; $x$ z najmanjšim eksponentom $1$) | $4x(x^2 - 9)$ |« -/
theorem naloga_A_izpostavi : Nat.gcd 4 36 = 4 ∧ ∀ x : ℝ, 4 * x ^ 3 - 36 * x = 4 * x * (x ^ 2 - 9) :=
  ⟨by norm_num, fun x => by ring⟩

/-- Korak za korakom, naloga A, preizkus pri x = 2: izraz 4x³ − 36x ima vrednost 4·8 − 72 = −40, razcep
4x(x − 3)(x + 3) pa 4·2·(−1)·5 = −40.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga-a-preizkus-2
besedilo: »| 3 | Preizkus pri $x = 2$: prvotni izraz $4 \cdot 8 - 72 = -40$, razcep $4 \cdot 2 \cdot (-1) \cdot 5 = -40$ | enako |« -/
theorem naloga_A_preizkus_2 (x : ℝ) (hx : x = 2) : 4 * x ^ 3 - 36 * x = 4 * 8 - 72 ∧ (4 * 8 - 72 : ℝ) = -40 ∧
    4 * x * (x - 3) * (x + 3) = 4 * 2 * (-1) * 5 ∧ (4 * 2 * (-1) * 5 : ℝ) = -40 := by
  subst hx; norm_num
/-- Predpostavka trditve `naloga_A_preizkus_2` se da izpolniti. -/
example := naloga_A_preizkus_2 2 rfl

/-- Korak za korakom, naloga A, preizkus pri x = 3: izraz ima vrednost 4·27 − 108 = 0, v razcepu je faktor x − 3 = 0, zato
je produkt 0.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga-a-preizkus-3
besedilo: »Preizkus pri $x = 3$ je še zanimivejši: prvotni izraz je $4 \cdot 27 - 108 = 0$, v razcepu pa je faktor $x - 3 = 0$, zato je produkt $0$.« -/
theorem naloga_A_preizkus_3 (x : ℝ) (hx : x = 3) : 4 * x ^ 3 - 36 * x = 4 * 27 - 108 ∧ (4 * 27 - 108 : ℝ) = 0 ∧
    x - 3 = 0 ∧ 4 * x * (x - 3) * (x + 3) = 0 := by
  subst hx; norm_num
/-- Predpostavka trditve `naloga_A_preizkus_3` se da izpolniti. -/
example := naloga_A_preizkus_3 3 rfl

/-- Korak za korakom, naloga A: D(4, 36) = 4; 4x³ − 36x = 4x(x² − 9) = 4x(x − 3)(x + 3); preizkus pri x = 2:
4·8 − 72 = −40 = 4·2·(−1)·5; pri x = 3: 4·27 − 108 = 0 in faktor x − 3 = 0.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga-a
besedilo: »| 2 | Drugi faktor je razlika kvadratov $x^2 - 3^2$ | $4x(x-3)(x+3)$ |« -/
theorem naloga_A (x : ℝ) : Nat.gcd 4 36 = 4 ∧ 4 * x ^ 3 - 36 * x = 4 * x * (x ^ 2 - 9) ∧
    4 * x * (x ^ 2 - 9) = 4 * x * (x - 3) * (x + 3) ∧ (4 * 8 - 72 : ℝ) = -40 ∧
    (4 * 2 * (-1) * 5 : ℝ) = -40 ∧ (4 * 27 - 108 : ℝ) = 0 ∧ (3 - 3 : ℝ) = 0 := by
  refine ⟨by norm_num, by ring, by ring, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Korak za korakom, naloga B: pari s produktom −24: vsote 23, 10, 5, 2; edini števili z vsoto 2 in produktom
−24 sta −4 in 6; x² + 2x − 24 = (x − 4)(x + 6); preizkus pri x = 1: 1 + 2 − 24 = −21 = (−3)·7.
trditev: MAT-SS-1/razstavljanje-izrazov#naloga-b
besedilo: »Vsoto $2$ ima zadnji par, zato je $x^2 + 2x - 24 = (x-4)(x+6)$.« -/
theorem naloga_B (x a b : ℝ) : (-1 : ℝ) + 24 = 23 ∧ (-2 : ℝ) + 12 = 10 ∧ (-3 : ℝ) + 8 = 5 ∧
    (-4 : ℝ) + 6 = 2 ∧ (a + b = 2 ∧ a * b = -24 ↔ (a = -4 ∧ b = 6) ∨ (a = 6 ∧ b = -4)) ∧
    x ^ 2 + 2 * x - 24 = (x - 4) * (x + 6) ∧ (1 + 2 - 24 : ℝ) = -21 ∧ ((-3) * 7 : ℝ) = -21 := by
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num,
    par 2 (-24) a b (-4) 6 (by norm_num) (by norm_num), by ring, by norm_num, by norm_num⟩

/-- Bolj natančno: pri x = −a je (x + a)(x + b) = 0, leva stran pa a² + 1 ≥ 1, zato x² + 1 = (x + a)(x + b) ne velja za vse x;
enako za x² + c pri vsakem c > 0 (tam je a² + c > 0).
trditev: MAT-SS-1/razstavljanje-izrazov#vsota-protislovje
besedilo: »Denimo, da bi veljalo $x^2 + 1 = (x+a)(x+b)$ za vse $x$. Pri $x = -a$ bi bila desna stran enaka $0$, leva pa $a^2 + 1 \ge 1$. To je protislovje. Enako velja za $x^2 + c$ pri vsakem $c > 0$.« -/
theorem vsota_protislovje : (∀ a b : ℝ, (-a + a) * (-a + b) = 0 ∧ (-a) ^ 2 + 1 = a ^ 2 + 1 ∧ 1 ≤ a ^ 2 + 1) ∧
    (¬ ∃ a b : ℝ, ∀ x : ℝ, x ^ 2 + 1 = (x + a) * (x + b)) ∧
    ∀ c > (0 : ℝ), ¬ ∃ a b : ℝ, ∀ x : ℝ, x ^ 2 + c = (x + a) * (x + b) :=
  ⟨fun a b => ⟨by ring, by ring, by linarith [sq_nonneg a]⟩, x2_plus_c 1 one_pos, fun c hc => x2_plus_c c hc⟩
/-- Predpostavka trditve `vsota_protislovje` se da izpolniti (c = 9). -/
example := vsota_protislovje.2.2 9 (by norm_num)

/-- Bolj natančno: x² − 2 nima razcepa (x + a)(x + b) s celima a, b, z realnimi pa je x² − 2 = (x − √2)(x + √2).
trditev: MAT-SS-1/razstavljanje-izrazov#x2-minus-2
besedilo: »Izraz $x^2 - 2$ ni razstavljiv s celimi števili, z realnimi števili pa je $x^2 - 2 = (x - \sqrt{2})(x + \sqrt{2})$.« -/
theorem x2_minus_2 : (¬ ∃ a b : ℤ, ∀ x : ℝ, x ^ 2 - 2 = (x + a) * (x + b)) ∧
    ∀ x : ℝ, x ^ 2 - 2 = (x - Real.sqrt 2) * (x + Real.sqrt 2) := by
  constructor
  · rintro ⟨a, b, h⟩
    obtain ⟨hs, hp⟩ := vieta_obrat 0 (-2) a b (fun x => by rw [← h x]; ring)
    have hs' : a + b = 0 := by exact_mod_cast hs
    have hp' : a * b = -2 := by exact_mod_cast hp
    have hb : b = -a := by linarith
    subst hb
    have h1 : a ≤ 1 := by nlinarith
    have h2 : -1 ≤ a := by nlinarith
    interval_cases a <;> norm_num at hp'
  · intro x
    have := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    linear_combination this

/-- Bolj natančno: 2x² + 7x + 3: 1 + 6 = 7, 1·6 = 2·3; 2x² + 7x + 3 = 2x² + x + 6x + 3 = x(2x + 1) + 3(2x + 1)
= (2x + 1)(x + 3); preizkus (2x + 1)(x + 3) = 2x² + 6x + x + 3.
trditev: MAT-SS-1/razstavljanje-izrazov#koeficient-2
besedilo: »$2x^2 + x + 6x + 3 = x(2x+1) + 3(2x+1) = (2x+1)(x+3)$« -/
theorem koeficient_2 (x : ℝ) : (1 + 6 : ℝ) = 7 ∧ (1 * 6 : ℝ) = 2 * 3 ∧
    2 * x ^ 2 + 7 * x + 3 = (2 * x + 1) * (x + 3) ∧
    (2 * x + 1) * (x + 3) = 2 * x ^ 2 + 6 * x + x + 3 := by
  refine ⟨by norm_num, by norm_num, ?_, by ring⟩
  calc 2 * x ^ 2 + 7 * x + 3 = 2 * x ^ 2 + x + 6 * x + 3 := by ring
    _ = x * (2 * x + 1) + 3 * (2 * x + 1) := by ring
    _ = (2 * x + 1) * (x + 3) := by ring

/-! ## Preveri se -/

/-- Preveri se 1: x² + 7x + 10 = (x + 2)(x + 5) = x² + 2x + 5x + 10; edini števili z vsoto 7 in produktom 10
sta 2 in 5; (x + 3)(x + 4) in (x + 1)(x + 10) nista enaka x² + 7x + 10.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri1
besedilo: »Iščemo števili z vsoto $7$ in produktom $10$: to sta $2$ in $5$.« -/
theorem preveri1 (a b : ℝ) : (∀ x : ℝ, x ^ 2 + 7 * x + 10 = x ^ 2 + 2 * x + 5 * x + 10) ∧
    (∀ x : ℝ, x ^ 2 + 2 * x + 5 * x + 10 = (x + 2) * (x + 5)) ∧
    (a + b = 7 ∧ a * b = 10 ↔ (a = 2 ∧ b = 5) ∨ (a = 5 ∧ b = 2)) ∧
    (¬ ∀ x : ℝ, x ^ 2 + 7 * x + 10 = (x + 3) * (x + 4)) ∧
    (¬ ∀ x : ℝ, x ^ 2 + 7 * x + 10 = (x + 1) * (x + 10)) := by
  refine ⟨fun x => by ring, fun x => by ring, par 7 10 a b 2 5 (by norm_num) (by norm_num),
    fun h => ?_, fun h => ?_⟩
  · have := h 0; norm_num at this
  · have := h 1; norm_num at this

/-- Preveri se 1, povratna informacija: 3 + 4 = 7 je prava vsota, produkt 3·4 = 12 pa ni 10, zato (x + 3)(x + 4) ni
x² + 7x + 10 (za noben x).
trditev: MAT-SS-1/razstavljanje-izrazov#preveri1-produkt
besedilo: »Vsota $3 + 4 = 7$ je prava, produkt pa je $12$, ne $10$. Preveriti moraš oba pogoja.« -/
theorem preveri1_produkt : (3 + 4 : ℝ) = 7 ∧ (3 * 4 : ℝ) = 12 ∧ (3 * 4 : ℝ) ≠ 10 ∧
    ∀ x : ℝ, (x + 3) * (x + 4) ≠ x ^ 2 + 7 * x + 10 :=
  ⟨by norm_num, by norm_num, by norm_num, fun x h => by linarith⟩

/-- Preveri se 1, povratna informacija: 1·10 = 10 je pravi produkt, vsota 1 + 10 = 11 pa ni 7; srednji del (x + 1)(x + 10) je
11x.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri1-vsota
besedilo: »Produkt $1 \cdot 10 = 10$ je pravi, vsota pa je $11$. Srednji del bi bil $11x$.« -/
theorem preveri1_vsota : (1 * 10 : ℝ) = 10 ∧ (1 + 10 : ℝ) = 11 ∧ (1 + 10 : ℝ) ≠ 7 ∧
    ∀ x : ℝ, (x + 1) * (x + 10) = x ^ 2 + 11 * x + 10 ∧ x + 10 * x = 11 * x :=
  ⟨by norm_num, by norm_num, by norm_num, fun x => ⟨by ring, by ring⟩⟩

/-- Preveri se 2: x² + 4x + 4 = (x + 2)², pri x = 98 je to 100² = 10000 (ne 9608, 9600, 9604).
trditev: MAT-SS-1/razstavljanje-izrazov#preveri2
besedilo: »pri $x = 98$ je to $100^2 = 10\,000$.« -/
theorem preveri2 : (98 : ℝ) ^ 2 + 4 * 98 + 4 = (98 + 2) ^ 2 ∧ ((98 + 2) ^ 2 : ℝ) = 100 ^ 2 ∧
    (100 : ℝ) ^ 2 = 10000 ∧ (10000 : ℝ) ≠ 9608 ∧ (10000 : ℝ) ≠ 9600 ∧ (10000 : ℝ) ≠ 9604 := by
  norm_num

/-- Preveri se 3, povratna informacija: 9 = 3² je kvadrat in x² − 3² se razstavi, x² + 3² pa ne; ovira je znak plus.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri3-znak
besedilo: »$9 = 3^2$ je kvadrat. Ovira je znak plus med členoma, ne število $9$.« -/
theorem preveri3_znak : (9 : ℝ) = 3 ^ 2 ∧ (∃ a b : ℝ, ∀ x : ℝ, x ^ 2 - 9 = (x + a) * (x + b)) ∧
    ¬ ∃ a b : ℝ, ∀ x : ℝ, x ^ 2 + 9 = (x + a) * (x + b) :=
  ⟨by norm_num, ⟨-3, 3, fun x => by ring⟩, x2_plus_c 9 (by norm_num)⟩

/-- Preveri se 3, povratna informacija: (x + 3)² = x² + 6x + 9 ima srednji člen 6x, x² + 9 ga nima; ujemata se le pri x = 0.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri3-srednji-clen
besedilo: »$(x + 3)^2 = x^2 + 6x + 9$ ima srednji člen $6x$, ki ga v $x^2 + 9$ ni.« -/
theorem preveri3_srednji_clen (x : ℝ) : (x + 3) ^ 2 = x ^ 2 + 6 * x + 9 ∧
    (x + 3) ^ 2 - (x ^ 2 + 9) = 6 * x ∧ (x ^ 2 + 9 = (x + 3) ^ 2 ↔ x = 0) := by
  refine ⟨by ring, by ring, fun h => by linarith, fun h => by rw [h]; norm_num⟩

/-- Preveri se 3: ni realnih a, b z a + b = 0 in ab = 9, ker iz a + b = 0 sledi ab = −a² ≤ 0.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri3
besedilo: »Iz $a + b = 0$ sledi $b = -a$ in $a \cdot b = -a^2 \le 0$, kar ne more biti $9$.« -/
theorem preveri3 : (∀ a b : ℝ, a + b = 0 → a * b = -a ^ 2 ∧ a * b ≤ 0) ∧
    ¬ ∃ a b : ℝ, a + b = 0 ∧ a * b = 9 := by
  have key : ∀ a b : ℝ, a + b = 0 → a * b = -a ^ 2 ∧ a * b ≤ 0 := by
    intro a b h
    have hb : b = -a := by linarith
    subst hb
    exact ⟨by ring, by nlinarith [sq_nonneg a]⟩
  refine ⟨key, ?_⟩
  rintro ⟨a, b, h1, h2⟩
  have := (key a b h1).2
  linarith
/-- Predpostavka trditve `preveri3` se da izpolniti (a = 3, b = −3). -/
example := preveri3.1 3 (-3) (by norm_num)

/-- Preveri se 4, povratna informacija: pri (x − 3)(x + 5) je vsota −3 + 5 = 2, ne −2, zato je srednji člen +2x.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri4-predznak
besedilo: »Vsota je $-3 + 5 = 2$, ne $-2$. Predznaka sta zamenjana.« -/
theorem preveri4_predznak : (-3 + 5 : ℝ) = 2 ∧ (-3 + 5 : ℝ) ≠ -2 ∧
    ((X - 3) * (X + 5) : ℝ[X]).coeff 1 = 2 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [show ((X - 3) * (X + 5) : ℝ[X]) = X ^ 2 + C 2 * X - C 15 by
    rw [show (C 2 : ℝ[X]) = 2 from rfl, show (C 15 : ℝ[X]) = 15 from rfl]; ring]
  simp [coeff_X_pow, coeff_C]

/-- Preveri se 4, povratna informacija: števili seštejemo s predznakoma, −3 + 5 = 2; 3 + 5 = 8 ni koeficient pri x, saj
(x − 3)(x + 5) in x² + 8x − 15 sovpadata le pri x = 0.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri4-sestej
besedilo: »Sešteti moraš števili s predznakoma, $-3 + 5 = 2$, ne $3 + 5$.« -/
theorem preveri4_sestej : (-3 + 5 : ℝ) = 2 ∧ (3 + 5 : ℝ) ≠ 2 ∧
    ∀ x : ℝ, (x - 3) * (x + 5) = x ^ 2 + 8 * x - 15 ↔ x = 0 :=
  ⟨by norm_num, by norm_num, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Preveri se 4: (x − 3)(x + 5) = x² + 5x − 3x − 15 = x² + 2x − 15; ni x² − 2x − 15, x² + 2x + 15, x² + 8x − 15.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri4
besedilo: »$(x - 3)(x + 5) = x^2 + 5x - 3x - 15 = x^2 + 2x - 15$.« -/
theorem preveri4 : (∀ x : ℝ, (x - 3) * (x + 5) = x ^ 2 + 5 * x - 3 * x - 15) ∧
    (∀ x : ℝ, x ^ 2 + 5 * x - 3 * x - 15 = x ^ 2 + 2 * x - 15) ∧
    (¬ ∀ x : ℝ, (x - 3) * (x + 5) = x ^ 2 - 2 * x - 15) ∧
    (¬ ∀ x : ℝ, (x - 3) * (x + 5) = x ^ 2 + 2 * x + 15) ∧
    (¬ ∀ x : ℝ, (x - 3) * (x + 5) = x ^ 2 + 8 * x - 15) := by
  refine ⟨fun x => by ring, fun x => by ring, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have := h 1; norm_num at this
  · have := h 0; norm_num at this
  · have := h 1; norm_num at this

/-- Preveri se 5, povratna informacija: 3·4 = 12, a prosti člen je −12; (x + 3)(x + 4) = x² + 7x + 12 za x > 4 ni ploščina
x² − x − 12.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri5-brez-predznaka
besedilo: »Preveril si le $3 \cdot 4 = 12$ brez predznaka. $(x + 3)(x + 4) = x^2 + 7x + 12$.« -/
theorem preveri5_brez_predznaka : (3 * 4 : ℝ) = 12 ∧ (3 * 4 : ℝ) ≠ -12 ∧
    (∀ x : ℝ, (x + 3) * (x + 4) = x ^ 2 + 7 * x + 12) ∧ ∀ x : ℝ, 4 < x → (x + 3) * (x + 4) ≠ x ^ 2 - x - 12 :=
  ⟨by norm_num, by norm_num, fun x => by ring, fun x hx h => by linarith⟩
/-- Predpostavka trditve `preveri5_brez_predznaka` se da izpolniti (x = 5). -/
example := preveri5_brez_predznaka.2.2.2 5 (by norm_num)

/-- Preveri se 5, povratna informacija: 3 + (−2) = 1 ni −1 in 3·(−2) = −6 ni −12; (x + 3)(x − 2) = x² + x − 6 za x > 4 ni
x² − x − 12.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri5-le-vsota
besedilo: »Iskal si le vsoto, in to s $p = 1$ namesto $-1$: $3 + (-2) = 1$. Produkt pa je $3 \cdot (-2) = -6$, ne $-12$: $(x + 3)(x - 2) = x^2 + x - 6$.« -/
theorem preveri5_le_vsota : (3 + -2 : ℝ) = 1 ∧ (3 + -2 : ℝ) ≠ -1 ∧ (3 * -2 : ℝ) = -6 ∧ (3 * -2 : ℝ) ≠ -12 ∧
    (∀ x : ℝ, (x + 3) * (x - 2) = x ^ 2 + x - 6) ∧ ∀ x : ℝ, 4 < x → (x + 3) * (x - 2) ≠ x ^ 2 - x - 12 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x => by ring, fun x hx h => by linarith⟩
/-- Predpostavka trditve `preveri5_le_vsota` se da izpolniti (x = 5). -/
example := preveri5_le_vsota.2.2.2.2.2 5 (by norm_num)

/-- Preveri se 5: 3 + b = −1 in 3b = −12 ⇔ b = −4; za x > 4 je druga stranica y z (x + 3)y = x² − x − 12
natanko y = x − 4; (x + 3)(x + 4) = x² + 7x + 12 in (x + 3)(x − 2) = x² + x − 6.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri5
besedilo: »Iščemo $b$ s $3 + b = -1$ in $3 \cdot b = -12$, torej $b = -4$.« -/
theorem preveri5 (b : ℝ) : (3 + b = -1 ∧ 3 * b = -12 ↔ b = -4) ∧
    (∀ x y : ℝ, 4 < x → ((x + 3) * y = x ^ 2 - x - 12 ↔ y = x - 4)) ∧
    (∀ x : ℝ, (x + 3) * (x + 4) = x ^ 2 + 7 * x + 12) ∧ (∀ x : ℝ, (x + 3) * (x - 2) = x ^ 2 + x - 6) := by
  refine ⟨⟨fun h => by linarith [h.1], fun h => by subst h; norm_num⟩, fun x y hx => ?_,
    fun x => by ring, fun x => by ring⟩
  have h3 : x + 3 ≠ 0 := by linarith
  rw [show x ^ 2 - x - 12 = (x + 3) * (x - 4) by ring]
  exact ⟨fun h => mul_left_cancel₀ h3 h, fun h => by rw [h]⟩

/-- Predpostavka x > 4 v `preveri5` se da izpolniti (x = 5, y = 1). -/
example : ((5 : ℝ) + 3) * 1 = 5 ^ 2 - 5 - 12 ↔ (1 : ℝ) = 5 - 4 := (preveri5 0).2.1 5 1 (by norm_num)

/-- Preveri se 6, povratna informacija: iz x(x − 3) = 28 ne sledi x = 28 ali x − 3 = 28 (niti 28 niti 31 ni rešitev); sklep o
faktorjih velja, ko je na desni 0, pri vsakem c ≠ 0 pa odpove.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri6-sklep
besedilo: »Iz $x(x - 3) = 28$ si sklepal $x = 28$ ali $x - 3 = 28$. Sklep »vsaj en faktor je $0$« velja le, ko je na desni $0$.« -/
theorem preveri6_sklep : (28 * (28 - 3) : ℝ) ≠ 28 ∧ (31 - 3 : ℝ) = 28 ∧ (31 * (31 - 3) : ℝ) ≠ 28 ∧
    (∀ A B : ℝ, A * B = 0 → A = 0 ∨ B = 0) ∧ ∀ c : ℝ, c ≠ 0 → ∃ A B : ℝ, A * B = c ∧ ¬ (A = c ∨ B = c) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun _ _ h => mul_eq_zero.mp h, fun c hc => ?_⟩
  by_cases h2 : c = 2
  · exact ⟨4, 1 / 2, by rw [h2]; norm_num, by rw [h2]; norm_num⟩
  · refine ⟨2, c / 2, by ring, ?_⟩
    rintro (h | h)
    · exact h2 h.symm
    · exact hc (by linarith)
/-- Predpostavki trditve `preveri6_sklep` se dasta izpolniti (A = 0, B = 5; c = 28). -/
example := And.intro (preveri6_sklep.2.2.2.1 0 5 (by norm_num)) (preveri6_sklep.2.2.2.2 28 (by norm_num))

/-- Preveri se 6, povratna informacija: −4 + 7 = 3, ne −3; edini števili z vsoto −3 in produktom −28 sta 4 in −7, zato je
x² − 3x − 28 = (x + 4)(x − 7), 4 pa ni rešitev.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri6-predznaka
besedilo: »Števili $-4$ in $7$ imata vsoto $3$, ne $-3$. Pravi sta $4$ in $-7$, zato je $(x + 4)(x - 7) = 0$.« -/
theorem preveri6_predznaka : (-4 + 7 : ℝ) = 3 ∧ (-4 + 7 : ℝ) ≠ -3 ∧
    (∀ a b : ℝ, a + b = -3 ∧ a * b = -28 ↔ (a = 4 ∧ b = -7) ∨ (a = -7 ∧ b = 4)) ∧
    (∀ x : ℝ, x ^ 2 - 3 * x = 28 ↔ (x + 4) * (x - 7) = 0) ∧ (4 : ℝ) ^ 2 - 3 * 4 ≠ 28 :=
  ⟨by norm_num, by norm_num, fun a b => par (-3) (-28) a b 4 (-7) (by norm_num) (by norm_num),
    fun x => iff_of_sub (by ring), by norm_num⟩

/-- Preveri se 6: x² − 3x = 28 ⇔ x² − 3x − 28 = 0 ⇔ (x + 4)(x − 7) = 0 ⇔ x = −4 ali x = 7; največja rešitev
je 7; 31 in 4 nista rešitvi.
trditev: MAT-SS-1/razstavljanje-izrazov#preveri6
besedilo: »Rešitvi sta $-4$ in $7$, večja je $7$.« -/
theorem preveri6 : (∀ x : ℝ, x ^ 2 - 3 * x = 28 ↔ x = -4 ∨ x = 7) ∧
    IsGreatest {x : ℝ | x ^ 2 - 3 * x = 28} 7 ∧ (31 : ℝ) ^ 2 - 3 * 31 ≠ 28 ∧ (4 : ℝ) ^ 2 - 3 * 4 ≠ 28 := by
  have h : ∀ x : ℝ, x ^ 2 - 3 * x = 28 ↔ x = -4 ∨ x = 7 := by
    intro x
    calc x ^ 2 - 3 * x = 28 ↔ x ^ 2 - 3 * x - 28 = 0 := iff_of_sub (by ring)
      _ ↔ (x + 4) * (x - 7) = 0 := iff_of_sub (by ring)
      _ ↔ x = -4 ∨ x = 7 := by rw [mul_eq_zero, add_eq_zero_iff_eq_neg, sub_eq_zero]
  refine ⟨h, ⟨by norm_num, fun x hx => ?_⟩, by norm_num, by norm_num⟩
  rcases (h x).mp hx with rfl | rfl <;> norm_num

/-! ## RACUN -/

/-- Blok RACUN: vrstice enako in vrednost (vrstice resi so `naloga2b`, `razlaga6`, `razlaga6_past`,
`preveri6`).
pomozno – preverja vrstice bloka RACUN, ki ni vidno besedilo lekcije -/
theorem racun :
    (∀ x : ℝ, x^4-13*x^2+36 = (x^2-4)*(x^2-9)) ∧
    (∀ x : ℝ, x^4-13*x^2+36 = (x-2)*(x+2)*(x-3)*(x+3)) ∧ ((1:ℝ)-13+36 = 24) ∧
    (∀ x : ℝ, x^3-2*x^2-4*x+8 = (x-2)*(x^2-4)) ∧ (∀ x : ℝ, x^3-2*x^2-4*x+8 = (x-2)^2*(x+2)) ∧
    ((1:ℝ)-2-4+8 = 3) ∧ ((2500:ℝ)*54 = 135000) ∧ ((52:ℝ)^3-2*52^2-4*52+8 = 135000) ∧
    ((50:ℝ)^2*54 = 135000) ∧ (∀ x : ℝ, x^3-x^2-6*x = x*(x+2)*(x-3)) ∧ ((3:ℝ)^2+6*3 = 27) ∧
    (∀ x : ℝ, x^2+2*x-15 = (x+5)*(x-3)) ∧ (∀ x : ℝ, x^2-3*x-28 = (x+4)*(x-7)) ∧
    ((7:ℝ)*(7-3) = 28) ∧ ((28:ℝ)+3 = 31) ∧ ((-4:ℝ)+7 = 3) := by
  refine ⟨fun x => by ring, fun x => by ring, by norm_num, fun x => by ring, fun x => by ring,
    by norm_num, by norm_num, by norm_num, by norm_num, fun x => by ring, by norm_num,
    fun x => by ring, fun x => by ring, by norm_num, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_SS_1.RazstavljanjeIzrazov
