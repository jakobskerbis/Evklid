/-
vir: content/lessons/MAT-TEK-SS/zaporedja-rekurzije-in-indukcija.md
sha256: ccf71c680aafa435d68c2c67227b9b3d3dec84d2d6924c4161a8928191c43c4c
Model: zaporedje je `a : ℕ → ℝ`, rekurzija velja za vse n (pri zdravilu, kjer je prvi člen a₁, za n ≥ 1). Formule so
dokazane z indukcijo iz rekurzije in začetnih členov, konstante A, B kot `↔`. Odmerek je `sestavljiv n`:
n = 3x + 5y z naravnima x, y. Ničli karakteristične enačbe sta realni, dvojna ničla pa r ≠ 0, kot v lekciji (pri r = 0 formula
(A + Bn)rⁿ ne zajame zaporedja 0, 1, 0, 0, …). »Ustali se pri L« pomeni limito L (`Tendsto`). Enote (mg, L) so
izpuščene; ≈ 107 pomeni napako pod 1/2, količniki v tabeli celic napako pod pol enote zadnjega mesta.
Ni v Leanu: risbe in simulacija, zgodbe (zdravilo, posoda, delitev celic) kot besedilo in izbira rekurzije zanje,
da je h_n najmanjše število potez pri Hanojskih stolpih (dokazana je formula iz rekurzije), opis obeh vrst indukcije,
nasveti, vprašanja, ponujeni odgovori in vrstni red korakov v kvizih.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.ZaporedjaRekurzijeInIndukcija

open Filter Topology

/-- Linearna rekurzija prvega reda z začetkom a₀: razdalja do ravnovesja.
pomozno -/
theorem red1 {a : ℕ → ℝ} {q d L : ℝ} (h : ∀ n, a (n + 1) = q * a n + d) (hL : L = q * L + d) (n : ℕ) :
    a n - L = q ^ n * (a 0 - L) := by
  induction n with
  | zero => simp
  | succ n ih => rw [h, pow_succ]; linear_combination q * ih - hL

/-- Pri |q| < 1 zaporedje od člena a₁ naprej konvergira k ravnovesju.
pomozno -/
theorem limita_od_prvega {a : ℕ → ℝ} {q d L : ℝ} (hq : |q| < 1) (h : ∀ n, 1 ≤ n → a (n + 1) = q * a n + d)
    (hL : L = q * L + d) : Tendsto a atTop (𝓝 L) := by
  rw [← tendsto_add_atTop_iff_nat 1]
  have e := red1 (a := fun n => a (n + 1)) (fun n => h (n + 1) (by omega)) hL
  have := ((tendsto_pow_atTop_nhds_zero_of_abs_lt_one hq).mul_const (a (0 + 1) - L)).add_const L
  rw [zero_mul, zero_add (a := L)] at this
  exact this.congr fun n => by rw [← e n]; ring

/-- Zaporedji z enakima začetnima členoma in isto rekurzijo drugega reda sta enaki.
pomozno -/
theorem enolicnost {a u : ℕ → ℝ} {b c : ℝ} (ha : ∀ n, a (n + 2) = b * a (n + 1) + c * a n)
    (hu : ∀ n, u (n + 2) = b * u (n + 1) + c * u n) (h0 : a 0 = u 0) (h1 : a 1 = u 1) (n : ℕ) : a n = u n := by
  have : ∀ n, a n = u n ∧ a (n + 1) = u (n + 1) := by
    intro n
    induction n with
    | zero => exact ⟨h0, h1⟩
    | succ n ih => exact ⟨ih.2, by rw [ha, hu, ih.1, ih.2]⟩
  exact (this n).1

/-- Nastavek A·r₁ⁿ + B·r₂ⁿ izpolni rekurzijo, če sta r₁, r₂ ničli karakteristične enačbe.
pomozno -/
theorem nastavek {b c r₁ r₂ : ℝ} (h1 : r₁ ^ 2 = b * r₁ + c) (h2 : r₂ ^ 2 = b * r₂ + c) (A B : ℝ) (n : ℕ) :
    A * r₁ ^ (n + 2) + B * r₂ ^ (n + 2) =
      b * (A * r₁ ^ (n + 1) + B * r₂ ^ (n + 1)) + c * (A * r₁ ^ n + B * r₂ ^ n) := by
  linear_combination A * r₁ ^ n * h1 + B * r₂ ^ n * h2

/-- Splošna rešitev pri različnih ničlah; A in B sta enolično določena s prvima členoma.
pomozno -/
theorem red2 {a : ℕ → ℝ} {b c r₁ r₂ : ℝ} (ha : ∀ n, a (n + 2) = b * a (n + 1) + c * a n)
    (h1 : r₁ ^ 2 = b * r₁ + c) (h2 : r₂ ^ 2 = b * r₂ + c) (hr : r₁ ≠ r₂) :
    (∃ A B : ℝ, ∀ n, a n = A * r₁ ^ n + B * r₂ ^ n) ∧
      ∀ A B : ℝ, (∀ n, a n = A * r₁ ^ n + B * r₂ ^ n) ↔ (A + B = a 0 ∧ A * r₁ + B * r₂ = a 1) := by
  have key : ∀ A B : ℝ, (∀ n, a n = A * r₁ ^ n + B * r₂ ^ n) ↔ (A + B = a 0 ∧ A * r₁ + B * r₂ = a 1) := by
    intro A B
    constructor
    · intro h; rw [h 0, h 1]; constructor <;> ring
    · rintro ⟨e0, e1⟩ n
      exact enolicnost (u := fun n => A * r₁ ^ n + B * r₂ ^ n) ha (nastavek h1 h2 A B) (by rw [← e0]; ring) (by rw [← e1]; ring) n
  have hd : r₁ - r₂ ≠ 0 := sub_ne_zero.mpr hr
  refine ⟨⟨(a 1 - r₂ * a 0) / (r₁ - r₂), (r₁ * a 0 - a 1) / (r₁ - r₂), ?_⟩, key⟩
  rw [key]
  constructor <;> field_simp <;> ring

/-! ## Slika 1: ravnovesje -/

/-- Slika 1: pet vrstic tabele (količina in razdalja do 200); razdalja se ob vsakem koraku razpolovi.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#tabela-zdravila
besedilo: »Desni stolpec pove vse: razdalja do $200$ se vsak dan razpolovi.« -/
theorem tabela_zdravila {a : ℕ → ℝ} (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) :
    (a 2 = 150 ∧ a 3 = 175 ∧ a 4 = 187.5 ∧ a 5 = 193.75) ∧
      (200 - a 1 = 100 ∧ 200 - a 2 = 50 ∧ 200 - a 3 = 25 ∧ 200 - a 4 = 12.5 ∧ 200 - a 5 = 6.25) ∧
      ∀ n, 1 ≤ n → 200 - a (n + 1) = (200 - a n) / 2 := by
  have h2 : a 2 = 150 := by rw [h 1 le_rfl, h1]; norm_num
  have h3 : a 3 = 175 := by rw [h 2 (by norm_num), h2]; norm_num
  have h4 : a 4 = 187.5 := by rw [h 3 (by norm_num), h3]; norm_num
  have h5 : a 5 = 193.75 := by rw [h 4 (by norm_num), h4]; norm_num
  refine ⟨⟨h2, h3, h4, h5⟩, ?_, fun n hn => by rw [h n hn]; ring⟩
  rw [h1, h2, h3, h4, h5]
  norm_num

example := tabela_zdravila (a := fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num) (fun n _ => by ring)

/-- Slika 1: pri |q| < 1 ima vsako zaporedje aₙ₊₁ = qaₙ + d limito d/(1 − q); količina zdravila raste, ostane pod 200 in ima limito 200.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#zdravilo-se-ustali
besedilo: »Zdravilo se torej ne kopiči brez konca, ampak se ustali pri $200\,\mathrm{mg}$.« -/
theorem zdravilo_se_ustali :
    (∀ (a : ℕ → ℝ) (q d : ℝ), |q| < 1 → (∀ n, 1 ≤ n → a (n + 1) = q * a n + d) →
      Tendsto a atTop (𝓝 (d / (1 - q)))) ∧
    (∀ a : ℕ → ℝ, a 1 = 100 → (∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) →
      (∀ n, 1 ≤ n → a n < 200 ∧ a n < a (n + 1)) ∧ Tendsto a atTop (𝓝 200)) := by
  refine ⟨fun a q d hq h => limita_od_prvega hq h ?_, fun a h1 h => ⟨fun n hn => ?_, ?_⟩⟩
  · have : 1 - q ≠ 0 := by
      have := (abs_lt.mp hq).2
      linarith
    field_simp
    ring
  · have h2 : a n < 200 := by
      induction n, hn using Nat.le_induction with
      | base => rw [h1]; norm_num
      | succ n hn ih => rw [h n hn]; linarith
    exact ⟨h2, by rw [h n hn]; linarith⟩
  · exact limita_od_prvega (q := 1 / 2) (d := 100) (by norm_num [abs_of_pos]) (fun n hn => by rw [h n hn]; ring)
      (by norm_num)

example := zdravilo_se_ustali.1 (fun n => 200 - 200 * (1 / 2) ^ n) (1 / 2) 100 (by norm_num [abs_of_pos])
  (fun n _ => by ring)
example := zdravilo_se_ustali.2 (fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num) (fun n _ => by ring)

/-- Slika 1: ravnovesje rekurzije x ↦ x/2 + 100 je natanko 200.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#negibna-tocka
besedilo: »rečemo **ravnovesje** (negibna točka): $\frac{200}{2} + 100 = 200$.« -/
theorem negibna_tocka : (200 : ℝ) / 2 + 100 = 200 ∧ ∀ x : ℝ, x / 2 + 100 = x ↔ x = 200 := by
  refine ⟨by norm_num, fun x => ?_⟩
  constructor <;> intro h <;> linarith

/-- Premisli: pri a₁ = 300 so členi 300, 250, 225, razdalje do 200 pa 100, 50, 25; vsaka je pol prejšnje. Zaporedje strogo pada in ima limito 200; isto limito ima pri vsakem začetku.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#udarni-odmerek
besedilo: »Zaporedje pada proti istemu ravnovesju: $300$, $250$, $225$. Razdalja do $200$ je $100$, $50$, $25$ in se še vedno razpolavlja; začetek spremeni le pot, ne cilja.« -/
theorem udarni_odmerek {a : ℕ → ℝ} (h1 : a 1 = 300) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) :
    (a 2 = 250 ∧ a 3 = 225) ∧ (a 1 - 200 = 100 ∧ a 2 - 200 = 50 ∧ a 3 - 200 = 25) ∧
      (∀ n, 1 ≤ n → a (n + 1) - 200 = (a n - 200) / 2) ∧ (∀ n, 1 ≤ n → a (n + 1) < a n) ∧
      Tendsto a atTop (𝓝 200) ∧
      ∀ u : ℕ → ℝ, (∀ n, 1 ≤ n → u (n + 1) = u n / 2 + 100) → Tendsto u atTop (𝓝 200) := by
  have h2 : a 2 = 250 := by rw [h 1 le_rfl, h1]; norm_num
  have h3 : a 3 = 225 := by rw [h 2 (by norm_num), h2]; norm_num
  have hl : ∀ u : ℕ → ℝ, (∀ n, 1 ≤ n → u (n + 1) = u n / 2 + 100) → Tendsto u atTop (𝓝 200) := fun u hu =>
    limita_od_prvega (q := 1 / 2) (d := 100) (by norm_num [abs_of_pos]) (fun n hn => by rw [hu n hn]; ring)
      (by norm_num)
  refine ⟨⟨h2, h3⟩, ⟨by rw [h1]; norm_num, by rw [h2]; norm_num, by rw [h3]; norm_num⟩,
    fun n hn => by rw [h n hn]; ring, fun n hn => ?_, hl a h, hl⟩
  have hp : 200 < a n := by
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih => rw [h n hn]; linarith
  rw [h n hn]
  linarith

example := udarni_odmerek (a := fun n => 200 + 200 * (1 / 2) ^ n) (by norm_num) (fun n _ => by ring)

/-- Linearna rekurzija prvega reda: L = qL + d natanko pri L = d/(1 − q), q ≠ 1; razdalja se pomnoži s q.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#ravnovesje
besedilo: »Ravnovesje $L$ reši enačbo $L = qL + d$, zato $L = \frac{d}{1 - q}$ (pri $q \ne 1$). Razdalja do ravnovesja se vsakič pomnoži s $q$« -/
theorem ravnovesje {q : ℝ} (hq : q ≠ 1) (d L : ℝ) : (L = q * L + d ↔ L = d / (1 - q)) ∧
    (L = q * L + d → ∀ x : ℝ, (q * x + d) - L = q * (x - L)) := by
  have h : 1 - q ≠ 0 := sub_ne_zero.mpr hq.symm
  refine ⟨?_, fun hL x => by linear_combination -hL⟩
  rw [eq_div_iff h]
  constructor <;> intro h <;> linarith

example := (ravnovesje (q := 1 / 2) (by norm_num) 100 200).2 (by norm_num)

/-- Formula: aₙ − L = qⁿ⁻¹(a₁ − L) za n ≥ 1.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#razdalja-od-prvega
besedilo: »$$a_n - L = q^{\,n-1}(a_1 - L)$$« -/
theorem razdalja_od_prvega {a : ℕ → ℝ} {q d L : ℝ} (h : ∀ n, 1 ≤ n → a (n + 1) = q * a n + d) (hL : L = q * L + d)
    {n : ℕ} (hn : 1 ≤ n) : a n - L = q ^ (n - 1) * (a 1 - L) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact red1 (a := fun k => a (k + 1)) (fun k => h (k + 1) (by omega)) hL k

example := razdalja_od_prvega (a := fun n => 200 - 200 * (1 / 2) ^ n) (q := 1 / 2) (d := 100) (L := 200)
  (fun n _ => by ring) (by norm_num) (n := 3) (by norm_num)

/-- Formula za zdravilo: a₁ = 100, aₙ₊₁ = aₙ/2 + 100.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#formula-zdravila
besedilo: »Pri zdravilu: $a_n = 200 - 100 \cdot \left(\frac{1}{2}\right)^{n-1}$.« -/
theorem formula_zdravila {a : ℕ → ℝ} (h1 : a 1 = 100) (h : ∀ n, 1 ≤ n → a (n + 1) = a n / 2 + 100) {n : ℕ}
    (hn : 1 ≤ n) : a n = 200 - 100 * (1 / 2) ^ (n - 1) := by
  have := razdalja_od_prvega (a := a) (q := 1 / 2) (d := 100) (L := 200) (fun n hn => by rw [h n hn]; ring) (by norm_num) hn
  rw [h1] at this
  linarith

example := formula_zdravila (a := fun n => 200 - 200 * (1 / 2) ^ n) (by norm_num) (fun n _ => by ring) (n := 1) le_rfl

/-- Hanojski stolpi: iz hₙ₊₁ = 2hₙ + 1 in h₀ = 0 sledi hₙ = 2ⁿ − 1; h₃ = 7, h₄ = 7 + 1 + 7 = 15.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#hanoj
besedilo: »Ravnovesje je $-1$, zato se $h_n + 1$ vsakič podvoji in $h_n = 2^n - 1$.« -/
theorem hanoj {h : ℕ → ℝ} (h0 : h 0 = 0) (hr : ∀ n, h (n + 1) = 2 * h n + 1) :
    (∀ L : ℝ, L = 2 * L + 1 ↔ L = -1) ∧ (∀ n, h (n + 1) + 1 = 2 * (h n + 1)) ∧ (∀ n, h n = 2 ^ n - 1) ∧
      h 3 = 7 ∧ h 4 = 7 + 1 + 7 ∧ h 4 = 15 := by
  have e : ∀ n, h n = 2 ^ n - 1 := fun n => by
    have := red1 (L := -1) hr (by norm_num) n
    rw [h0] at this
    linarith
  refine ⟨fun L => ?_, fun n => by rw [hr]; ring, e, by rw [e]; norm_num, by rw [e]; norm_num, by rw [e]; norm_num⟩
  constructor <;> intro h <;> linarith

example := hanoj (h := fun n => 2 ^ n - 1) (by norm_num) (fun n => by ring)

/-! ## Slika 2: rekurzija drugega reda -/

/-- Slika 2: rⁿ (r ≠ 0) izpolni rekurzijo natanko pri r² = r + 2, torej r = 2 ali r = −1.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#nastavek-potenca
besedilo: »Vstavimo ga v rekurzijo in delimo z $r^n$: dobimo $r^2 = r + 2$, torej $r = 2$ ali $r = -1$.« -/
theorem nastavek_potenca {r : ℝ} (hr : r ≠ 0) :
    ((∀ n : ℕ, r ^ (n + 2) = r ^ (n + 1) + 2 * r ^ n) ↔ r ^ 2 = r + 2) ∧ (r ^ 2 = r + 2 ↔ r = 2 ∨ r = -1) := by
  refine ⟨⟨fun h => by have := h 0; norm_num at this; linarith, fun h n => ?_⟩, fun h => ?_, ?_⟩
  · linear_combination r ^ n * h
  · have : (r - 2) * (r + 1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · rintro (rfl | rfl) <;> norm_num

example := nastavek_potenca (r := 2) (by norm_num)

/-- Slika 2: vsaka vsota večkratnikov obeh potenc izpolni rekurzijo in vsaka rešitev rekurzije je take oblike.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#vsota-potenc
besedilo: »$$a_n = A \cdot 2^n + B \cdot (-1)^n$$« -/
theorem vsota_potenc (a : ℕ → ℝ) : (∀ n, a (n + 2) = a (n + 1) + 2 * a n) ↔
    ∃ A B : ℝ, ∀ n, a n = A * 2 ^ n + B * (-1) ^ n := by
  constructor
  · intro h
    exact (red2 (b := 1) (c := 2) (fun n => by rw [h]; ring) (by norm_num) (by norm_num) (by norm_num)).1
  · rintro ⟨A, B, h⟩ n
    rw [h, h, h]; ring

/-- Slika 2: konstanti in formula za a₀ = a₁ = 1, a₆ = 43.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#formula-celic
besedilo: »Iz $a_0 = 1$ dobimo $A + B = 1$, iz $a_1 = 1$ pa $2A - B = 1$. Torej $A = \frac{2}{3}$, $B = \frac{1}{3}$ in $a_n = \frac{2^{n+1} + (-1)^n}{3}$. Za $n = 6$: $\frac{128 + 1}{3} = 43$, kot v tabeli.« -/
theorem formula_celic {a : ℕ → ℝ} (h0 : a 0 = 1) (h1 : a 1 = 1) (h : ∀ n, a (n + 2) = a (n + 1) + 2 * a n) :
    (∀ A B : ℝ, (∀ n, a n = A * 2 ^ n + B * (-1) ^ n) ↔ A + B = 1 ∧ 2 * A - B = 1) ∧
      (∀ A B : ℝ, A + B = 1 ∧ 2 * A - B = 1 ↔ A = 2 / 3 ∧ B = 1 / 3) ∧
      (∀ n, a n = (2 ^ (n + 1) + (-1) ^ n) / 3) ∧ a 6 = (128 + 1) / 3 ∧ ((128 : ℝ) + 1) / 3 = 43 := by
  have k := (red2 (a := a) (b := 1) (c := 2) (r₁ := 2) (r₂ := -1) (fun n => by rw [h]; ring) (by norm_num)
    (by norm_num) (by norm_num)).2
  have k1 : ∀ A B : ℝ, (∀ n, a n = A * 2 ^ n + B * (-1) ^ n) ↔ A + B = 1 ∧ 2 * A - B = 1 := by
    intro A B
    rw [k, h0, h1]
    refine and_congr_right fun _ => ?_
    constructor <;> intro h <;> linarith
  have k2 : ∀ A B : ℝ, A + B = 1 ∧ 2 * A - B = 1 ↔ A = 2 / 3 ∧ B = 1 / 3 := by
    intro A B
    constructor <;> rintro ⟨e1, e2⟩ <;> constructor <;> linarith
  have k3 : ∀ n, a n = (2 ^ (n + 1) + (-1) ^ n) / 3 := fun n => by
    rw [(k1 (2 / 3) (1 / 3)).mpr ((k2 _ _).mpr ⟨rfl, rfl⟩) n]; ring
  exact ⟨k1, k2, k3, by rw [k3]; norm_num, by norm_num⟩

example := formula_celic (a := fun n => (2 ^ (n + 1) + (-1) ^ n) / 3) (by norm_num) (by norm_num) (fun n => by ring)

/-- Slika 2, tabela: členi 3, 5, 11, 21, 43, 85, količniki na tri decimalke; količnik je 2 − (−1)ⁿ/aₙ, izmenično nad 2 (lihi n) in pod 2 (sodi n), od 2 oddaljen največ 3/2ⁿ; popravek aₙ − (2/3)·2ⁿ = (−1)ⁿ/3 menja predznak.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#tabela-celic
besedilo: »Količnik skače okoli $2$: enkrat nad, enkrat pod. Rast je skoraj geometrijska s količnikom $2$, z majhnim popravkom, ki menja predznak.« -/
theorem tabela_celic {a : ℕ → ℝ} (h0 : a 0 = 1) (h1 : a 1 = 1) (h : ∀ n, a (n + 2) = a (n + 1) + 2 * a n) :
    (a 2 = 3 ∧ a 3 = 5 ∧ a 4 = 11 ∧ a 5 = 21 ∧ a 6 = 43 ∧ a 7 = 85) ∧
      (a 2 / a 1 = 3 ∧ |a 3 / a 2 - 1.667| < 0.0005 ∧ a 4 / a 3 = 2.2 ∧ |a 5 / a 4 - 1.909| < 0.0005 ∧
        |a 6 / a 5 - 2.048| < 0.0005 ∧ |a 7 / a 6 - 1.977| < 0.0005) ∧
      (∀ n, a (n + 1) - 2 * a n = -(-1) ^ n ∧ a (n + 1) / a n = 2 - (-1) ^ n / a n) ∧
      (∀ n, Odd n → 2 < a (n + 1) / a n) ∧ (∀ n, Even n → a (n + 1) / a n < 2) ∧
      (∀ n, |a (n + 1) / a n - 2| ≤ 3 / 2 ^ n) ∧ (∀ n, a n - 2 / 3 * 2 ^ n = (-1) ^ n / 3) := by
  have hf := (formula_celic h0 h1 h).2.2.1
  have hb : ∀ n, (2 : ℝ) ^ n / 3 ≤ a n := fun n => by
    have h2 : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ (by norm_num)
    rw [hf, pow_succ]
    rcases neg_one_pow_eq_or ℝ n with e | e <;> rw [e] <;> linarith
  have hp : ∀ n, 0 < a n := fun n => lt_of_lt_of_le (by positivity) (hb n)
  have hd : ∀ n, a (n + 1) - 2 * a n = -(-1) ^ n := fun n => by rw [hf, hf]; ring
  have hk : ∀ n, a (n + 1) / a n = 2 - (-1) ^ n / a n := fun n => by
    have := (hp n).ne'
    rw [div_eq_iff this, sub_mul, div_mul_cancel₀ _ this]
    linarith [hd n]
  have v2 : a 2 = 3 := by rw [hf]; norm_num
  have v3 : a 3 = 5 := by rw [hf]; norm_num
  have v4 : a 4 = 11 := by rw [hf]; norm_num
  have v5 : a 5 = 21 := by rw [hf]; norm_num
  have v6 : a 6 = 43 := by rw [hf]; norm_num
  have v7 : a 7 = 85 := by rw [hf]; norm_num
  refine ⟨⟨v2, v3, v4, v5, v6, v7⟩, ?_, fun n => ⟨hd n, hk n⟩, fun n hn => ?_, fun n hn => ?_, fun n => ?_,
    fun n => by rw [hf]; ring⟩
  · rw [h1, v2, v3, v4, v5, v6, v7]
    simp only [abs_lt]
    norm_num
  · rw [hk, hn.neg_one_pow, neg_div]
    linarith [one_div_pos.mpr (hp n)]
  · rw [hk, hn.neg_one_pow]
    linarith [one_div_pos.mpr (hp n)]
  · rw [hk, show 2 - (-1) ^ n / a n - 2 = -((-1) ^ n / a n) by ring, abs_neg, abs_div, abs_neg_one_pow,
      abs_of_pos (hp n), div_le_div_iff₀ (hp n) (by positivity)]
    linarith [hb n]

example := tabela_celic (a := fun n => (2 ^ (n + 1) + (-1) ^ n) / 3) (by norm_num) (by norm_num) (fun n => by ring)

/-- Pri dvojni ničli r = 0 (aₙ₊₂ = 0) formula (A + Bn)rⁿ ne zajame vseh rešitev: 0, 1, 0, 0, … ni take oblike.
pomozno -/
theorem dvojna_nicla_nic : ∃ u : ℕ → ℝ, (∀ n, u (n + 2) = 2 * 0 * u (n + 1) + -0 ^ 2 * u n) ∧
    ¬ ∃ A B : ℝ, ∀ n : ℕ, u n = (A + B * n) * 0 ^ n := by
  refine ⟨fun n => if n = 1 then 1 else 0, fun n => by simp, ?_⟩
  rintro ⟨A, B, h⟩
  have := h 1
  norm_num at this

/-- Splošno pravilo: pri različnih realnih ničlah karakteristične enačbe je rešitev A·r₁ⁿ + B·r₂ⁿ, A in B določata prva člena.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#splosno-pravilo
besedilo: »zapišemo **karakteristično enačbo** $r^2 = br + c$. Če ima različni ničli $r_1$ in $r_2$, je $a_n = A r_1^{\,n} + B r_2^{\,n}$; konstanti $A$ in $B$ določita prva dva člena.« -/
theorem splosno_pravilo {a : ℕ → ℝ} {b c r₁ r₂ : ℝ} (ha : ∀ n, a (n + 2) = b * a (n + 1) + c * a n)
    (h1 : r₁ ^ 2 = b * r₁ + c) (h2 : r₂ ^ 2 = b * r₂ + c) (hr : r₁ ≠ r₂) :
    (∃ A B : ℝ, ∀ n, a n = A * r₁ ^ n + B * r₂ ^ n) ∧
      (∀ A B : ℝ, (∀ n, a n = A * r₁ ^ n + B * r₂ ^ n) ↔ (A + B = a 0 ∧ A * r₁ + B * r₂ = a 1)) :=
  red2 ha h1 h2 hr

example := splosno_pravilo (a := fun n => 2 ^ n + 3 ^ n) (b := 5) (c := -6) (r₁ := 2) (r₂ := 3) (fun n => by ring)
  (by norm_num) (by norm_num) (by norm_num)

/-- Splošno pravilo, dvojna ničla: če je r² − br − c kvadrat z dvojno ničlo r ≠ 0, so rešitve rekurzije natanko (A + Bn)rⁿ.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#dvojna-nicla
besedilo: »(Pri dvojni ničli $r \ne 0$ je $a_n = (A + Bn)\,r^n$.)« -/
theorem dvojna_nicla {b c r : ℝ} (hd : ∀ x : ℝ, x ^ 2 - (b * x + c) = (x - r) ^ 2) (hr : r ≠ 0) (a : ℕ → ℝ) :
    (∀ n, a (n + 2) = b * a (n + 1) + c * a n) ↔ ∃ A B : ℝ, ∀ n, a n = (A + B * n) * r ^ n := by
  have hc : c = -r ^ 2 := by linear_combination -(hd 0)
  have hb : b = 2 * r := by linear_combination hd 0 - hd 1
  subst hb hc
  constructor
  · intro ha
    refine ⟨a 0, a 1 / r - a 0, fun n => ?_⟩
    refine enolicnost (u := fun n : ℕ => (a 0 + (a 1 / r - a 0) * n) * r ^ n) ha (fun n => ?_) (by simp) ?_ n
    · push_cast; ring
    · simp; field_simp
  · rintro ⟨A, B, h⟩ n
    rw [h, h, h]; push_cast; ring

example := (dvojna_nicla (b := 4) (c := -4) (r := 2) (fun x => by ring) (by norm_num) (fun n => (1 + 3 * n) * 2 ^ n)).mpr
  ⟨1, 3, fun _ => rfl⟩

/-- Splošno pravilo: rekurzija za sₙ = x₁ⁿ + x₂ⁿ; ničli r² = e₁r − e₂ sta natanko x₁ in x₂.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#potencne-vsote
besedilo: »torej $s_n = e_1 s_{n-1} - e_2 s_{n-2}$ z $e_1 = x_1 + x_2$ in $e_2 = x_1 x_2$, že poznaš iz Vietovih formul: ničli njene karakteristične enačbe sta ravno $x_1$ in $x_2$.« -/
theorem potencne_vsote (x₁ x₂ : ℝ) :
    (∀ n : ℕ, 2 ≤ n → x₁ ^ n + x₂ ^ n =
      (x₁ + x₂) * (x₁ ^ (n - 1) + x₂ ^ (n - 1)) - x₁ * x₂ * (x₁ ^ (n - 2) + x₂ ^ (n - 2))) ∧
      ∀ r : ℝ, r ^ 2 = (x₁ + x₂) * r - x₁ * x₂ ↔ r = x₁ ∨ r = x₂ := by
  refine ⟨fun n hn => ?_, fun r => ?_⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    show x₁ ^ (k + 2) + x₂ ^ (k + 2) = (x₁ + x₂) * (x₁ ^ (k + 1) + x₂ ^ (k + 1)) - x₁ * x₂ * (x₁ ^ k + x₂ ^ k)
    ring
  · rw [← sub_eq_zero, show r ^ 2 - ((x₁ + x₂) * r - x₁ * x₂) = (r - x₁) * (r - x₂) by ring, mul_eq_zero,
      sub_eq_zero, sub_eq_zero]

example := (potencne_vsote 2 3).1 2 le_rfl

/-! ## Slika 3: indukcija -/

/-- Krepka indukcija: formuli za n in n + 1 vstavimo v rekurzijo.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#celice-vstavimo
besedilo: »$$a_{n+2} = \frac{2^{n+2} + (-1)^{n+1}}{3} + \frac{2 \cdot 2^{n+1} + 2 \cdot (-1)^n}{3}$$« -/
theorem celice_vstavimo {a : ℕ → ℝ} {n : ℕ} (h : a (n + 2) = a (n + 1) + 2 * a n)
    (h0 : a n = (2 ^ (n + 1) + (-1) ^ n) / 3) (h1 : a (n + 1) = (2 ^ (n + 2) + (-1) ^ (n + 1)) / 3) :
    a (n + 2) = (2 ^ (n + 2) + (-1) ^ (n + 1)) / 3 + (2 * 2 ^ (n + 1) + 2 * (-1) ^ n) / 3 := by
  rw [h, h0, h1]; ring

example := celice_vstavimo (a := fun n => (2 ^ (n + 1) + (-1) ^ n) / 3) (n := 0) (by norm_num) rfl rfl

/-- Krepka indukcija: seštevek števcev je formula pri n + 2.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#celice-sestejemo
besedilo: »Števca seštejemo: $2^{n+2} + 2 \cdot 2^{n+1} = 2^{n+3}$ in $(-1)^{n+1} + 2 \cdot (-1)^n = (-1)^n$. Dobimo $\frac{2^{n+3} + (-1)^n}{3}$, torej formulo pri $n + 2$, saj je $(-1)^{n+2} = (-1)^n$.« -/
theorem celice_sestejemo (n : ℕ) : (2 : ℝ) ^ (n + 2) + 2 * 2 ^ (n + 1) = 2 ^ (n + 3) ∧
    (-1 : ℝ) ^ (n + 1) + 2 * (-1) ^ n = (-1) ^ n ∧ (-1 : ℝ) ^ (n + 2) = (-1) ^ n ∧
      ((2 : ℝ) ^ (n + 2) + (-1) ^ (n + 1)) / 3 + (2 * 2 ^ (n + 1) + 2 * (-1) ^ n) / 3 =
        (2 ^ (n + 3) + (-1) ^ n) / 3 := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-! ## Primer 1 -/

/-- Primer 1 (formula): razdalja do ravnovesja pri začetku a₀.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer1-formula
besedilo: »Ravnovesje $L = qL + d$; razdalja do ravnovesja se vsakič pomnoži s $q$: $a_n - L = q^n (a_0 - L)$ pri začetku $a_0$.« -/
theorem primer1_formula {a : ℕ → ℝ} {q d L : ℝ} (h : ∀ n, a (n + 1) = q * a n + d) (hL : L = q * L + d) :
    (∀ n, a (n + 1) - L = q * (a n - L)) ∧ ∀ n, a n - L = q ^ n * (a 0 - L) :=
  ⟨fun n => by rw [h]; linear_combination -hL, red1 h hL⟩

example := primer1_formula (a := fun n => 2 + 3 ^ (n + 1)) (q := 3) (d := -4) (L := 2) (fun n => by ring) (by norm_num)

/-- Primer 1, korak 1.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer1-ravnovesje
besedilo: »Ravnovesje: $L = 3L - 4$, torej $L = 2$.« -/
theorem primer1_ravnovesje (L : ℝ) : L = 3 * L - 4 ↔ L = 2 := by constructor <;> intro h <;> linarith

/-- Primer 1, korak 2.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer1-razdalja
besedilo: »Razdalja $a_n - 2$ se vsak korak pomnoži s $3$, ker je $a_{n+1} - 2 = 3(a_n - 2)$.« -/
theorem primer1_razdalja {a : ℕ → ℝ} (h : ∀ n, a (n + 1) = 3 * a n - 4) (n : ℕ) : a (n + 1) - 2 = 3 * (a n - 2) := by
  rw [h]; ring

example := primer1_razdalja (a := fun n => 2 + 3 ^ (n + 1)) (fun n => by ring) 0

/-- Primer 1, korak 3.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer1-resitev
besedilo: »Na začetku je $a_0 - 2 = 3$, zato $a_n - 2 = 3 \cdot 3^n$ in $a_n = 2 + 3^{n+1}$.« -/
theorem primer1_resitev {a : ℕ → ℝ} (h0 : a 0 = 5) (h : ∀ n, a (n + 1) = 3 * a n - 4) :
    a 0 - 2 = 3 ∧ ∀ n, a n - 2 = 3 * 3 ^ n ∧ a n = 2 + 3 ^ (n + 1) := by
  have e : ∀ n, a n - 2 = 3 * 3 ^ n := fun n => by
    have := red1 (a := a) (q := 3) (d := -4) (L := 2) (fun n => by rw [h]; ring) (by norm_num) n
    rw [this, h0]; ring
  exact ⟨by rw [h0]; norm_num, fun n => ⟨e n, by rw [pow_succ]; linarith [e n]⟩⟩

example := primer1_resitev (a := fun n => 2 + 3 ^ (n + 1)) (by norm_num) (fun n => by ring)

/-- Primer 1, korak 4: rekurzija in formula se pri n = 1 ujemata.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer1-kontrola
besedilo: »Kontrola: $a_1 = 3 \cdot 5 - 4 = 11$ in $2 + 3^2 = 11$.« -/
theorem primer1_kontrola {a : ℕ → ℝ} (h0 : a 0 = 5) (h : ∀ n, a (n + 1) = 3 * a n - 4) :
    a 1 = 3 * 5 - 4 ∧ (3 : ℝ) * 5 - 4 = 11 ∧ (2 : ℝ) + 3 ^ 2 = 11 := by
  exact ⟨by rw [h, h0], by norm_num, by norm_num⟩

example := primer1_kontrola (a := fun n => 2 + 3 ^ (n + 1)) (by norm_num) (fun n => by ring)

/-- Primer 1, korak 5.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer1-peti
besedilo: »$a_5 = 2 + 3^6 = 731$.« -/
theorem primer1_peti {a : ℕ → ℝ} (h0 : a 0 = 5) (h : ∀ n, a (n + 1) = 3 * a n - 4) :
    a 5 = 2 + 3 ^ 6 ∧ (2 : ℝ) + 3 ^ 6 = 731 := ⟨((primer1_resitev h0 h).2 5).2, by norm_num⟩

example := primer1_peti (a := fun n => 2 + 3 ^ (n + 1)) (by norm_num) (fun n => by ring)

/-- Primer 1, odgovor: zaporedje je natanko dano s formulo.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer1-odgovor
besedilo: »Odgovor: $a_n = 2 + 3^{n+1}$, zato $a_5 = 731$.« -/
theorem primer1_odgovor (a : ℕ → ℝ) : ((a 0 = 5 ∧ ∀ n, a (n + 1) = 3 * a n - 4) ↔ ∀ n, a n = 2 + 3 ^ (n + 1)) ∧
    ((∀ n, a n = 2 + 3 ^ (n + 1)) → a 5 = 731) := by
  refine ⟨⟨fun ⟨h0, h⟩ n => ((primer1_resitev h0 h).2 n).2, fun h => ⟨by rw [h]; norm_num, fun n => ?_⟩⟩,
    fun h => by rw [h]; norm_num⟩
  rw [h, h]; ring

example := (primer1_odgovor (fun n => 2 + 3 ^ (n + 1))).2 (fun _ => rfl)

/-! ## Primer 2 -/

/-- Primer 2, korak 3.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#deljivost-korak
besedilo: »pri $n + 1$ je izraz $3^{2n+3} + 2^{n+3} = 9 \cdot 3^{2n+1} + 2 \cdot 2^{n+2}$.« -/
theorem deljivost_korak (n : ℕ) : 2 * (n + 1) + 1 = 2 * n + 3 ∧ n + 1 + 2 = n + 3 ∧
    (3 : ℤ) ^ (2 * n + 3) + 2 ^ (n + 3) = 9 * 3 ^ (2 * n + 1) + 2 * 2 ^ (n + 2) := by
  refine ⟨by ring, by ring, by ring⟩

/-- Primer 2, korak 4, z indukcijsko predpostavko 3^(2n+1) + 2^(n+2) = 7m.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#deljivost-razcep
besedilo: »Zapišemo $9 = 2 + 7$: izraz je $2\left(3^{2n+1} + 2^{n+2}\right) + 7 \cdot 3^{2n+1} = 2 \cdot 7m + 7 \cdot 3^{2n+1}$.« -/
theorem deljivost_razcep {n : ℕ} {m : ℤ} (h : (3 : ℤ) ^ (2 * n + 1) + 2 ^ (n + 2) = 7 * m) :
    (9 : ℤ) = 2 + 7 ∧ (9 : ℤ) * 3 ^ (2 * n + 1) + 2 * 2 ^ (n + 2) =
      2 * (3 ^ (2 * n + 1) + 2 ^ (n + 2)) + 7 * 3 ^ (2 * n + 1) ∧
      2 * ((3 : ℤ) ^ (2 * n + 1) + 2 ^ (n + 2)) + 7 * 3 ^ (2 * n + 1) = 2 * (7 * m) + 7 * 3 ^ (2 * n + 1) := by
  exact ⟨by norm_num, by ring, by rw [h]⟩

example := deljivost_razcep (n := 0) (m := 1) (by norm_num)

/-- Primer 2, trditev naloge, dokazana z indukcijo.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#deljivost
besedilo: »$7$ deli $3^{2n+1} + 2^{n+2}$ za vsako celo število $n \ge 0$.« -/
theorem deljivost (n : ℕ) : (7 : ℤ) ∣ 3 ^ (2 * n + 1) + 2 ^ (n + 2) := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨-, h1, h2⟩ := deljivost_razcep hm
    have h3 : (3 : ℤ) ^ (2 * (n + 1) + 1) + 2 ^ (n + 1 + 2) = 9 * 3 ^ (2 * n + 1) + 2 * 2 ^ (n + 2) :=
      (deljivost_korak n).2.2
    exact ⟨2 * m + 3 ^ (2 * n + 1), by rw [h3, h1, h2]; ring⟩

/-- Primer 2, korak 1.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#deljivost-baza
besedilo: »*Baza:* pri $n = 0$ je izraz $3^1 + 2^2 = 7$. Velja.« -/
theorem deljivost_baza : (3 : ℤ) ^ (2 * 0 + 1) + 2 ^ (0 + 2) = 3 ^ 1 + 2 ^ 2 ∧ (3 : ℤ) ^ 1 + 2 ^ 2 = 7 ∧ (7 : ℤ) ∣ 7 := by
  norm_num

/-- Primer 2, korak 5: vsota večkratnikov 7 je večkratnik 7; kontrola pri n = 2.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#deljivost-kontrola
besedilo: »Oba člena sta večkratnika $7$, zato tudi vsota. Kontrola pri $n = 2$: $3^5 + 2^4 = 259 = 7 \cdot 37$.« -/
theorem deljivost_kontrola : (∀ m k : ℤ, (7 : ℤ) ∣ 2 * (7 * m) ∧ (7 : ℤ) ∣ 7 * k ∧ (7 : ℤ) ∣ 2 * (7 * m) + 7 * k) ∧
    (3 : ℤ) ^ 5 + 2 ^ 4 = 259 ∧ (259 : ℤ) = 7 * 37 :=
  ⟨fun m k => ⟨⟨2 * m, by ring⟩, ⟨k, rfl⟩, ⟨2 * m + k, by ring⟩⟩, by norm_num, by norm_num⟩

/-- Primer 2, odgovor.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#deljivost-odgovor
besedilo: »Odgovor: po popolni indukciji $7$ deli $3^{2n+1} + 2^{n+2}$ za vse $n \ge 0$.« -/
theorem deljivost_odgovor : ∀ n : ℕ, (7 : ℤ) ∣ 3 ^ (2 * n + 1) + 2 ^ (n + 2) := deljivost

/-! ## Primer 3 -/

/-- Odmerek n se da sestaviti iz x tablet po 3 in y tablet po 5. -/
def sestavljiv (n : ℕ) : Prop := ∃ x y : ℕ, n = 3 * x + 5 * y

/-- Primer 3, korak 1.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#odmerki-baze
besedilo: »*Baze:* $8 = 3 + 5$, $9 = 3 + 3 + 3$, $10 = 5 + 5$.« -/
theorem odmerki_baze : (8 = 3 + 5 ∧ 9 = 3 + 3 + 3 ∧ 10 = 5 + 5) ∧ sestavljiv 8 ∧ sestavljiv 9 ∧ sestavljiv 10 :=
  ⟨by norm_num, ⟨1, 1, rfl⟩, ⟨3, 0, rfl⟩, ⟨0, 2, rfl⟩⟩

/-- Primer 3, korak 2: iz odmerka n − 3 z eno tableto po 3 dobimo n.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#odmerki-korak
besedilo: »naj bo $n \ge 11$ in naj se da sestaviti vsak odmerek od $8$ do $n - 1$. Ker je $n - 3 \ge 8$, se da sestaviti tudi $n - 3$.« -/
theorem odmerki_korak {n : ℕ} (hn : 11 ≤ n) (h : ∀ k, 8 ≤ k → k ≤ n - 1 → sestavljiv k) :
    n - 3 ≥ 8 ∧ sestavljiv (n - 3) ∧ sestavljiv n := by
  have h1 : 8 ≤ n - 3 := by omega
  obtain ⟨x, y, hxy⟩ := h (n - 3) h1 (by omega)
  exact ⟨h1, ⟨x, y, hxy⟩, ⟨x + 1, y, by omega⟩⟩

/-- Primer 3, odgovor: vsak odmerek od 8 naprej je sestavljiv (krepka indukcija).
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#odmerki-vsi
besedilo: »Odgovor: vsak odmerek od $8\,\mathrm{mg}$ naprej je mogoč« -/
theorem odmerki_vsi (n : ℕ) (hn : 8 ≤ n) : sestavljiv n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases h : 11 ≤ n
    · exact (odmerki_korak h fun k h1 h2 => ih k (by omega) h1).2.2
    · obtain ⟨-, h8, h9, h10⟩ := odmerki_baze
      have : n = 8 ∨ n = 9 ∨ n = 10 := by omega
      rcases this with rfl | rfl | rfl
      · exact h8
      · exact h9
      · exact h10

example := odmerki_vsi 8 le_rfl

example := odmerki_korak (n := 11) le_rfl (fun k h1 _ => odmerki_vsi k h1)

/-- Primer 3, korak 4: 7 ni 3x, 7 − 5 = 2 ni 3x, zato 7 ni sestavljiv; večji so.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#odmerki-sedem
besedilo: »z eno pa ostanek $7 - 5 = 2$; nobeno ni. Vsi večji odmerki pa gredo po dokazanem.« -/
theorem odmerki_sedem : ¬ sestavljiv 7 ∧ ¬ 3 ∣ 7 ∧ 7 - 5 = 2 ∧ ¬ 3 ∣ 2 ∧ ∀ n, 7 < n → sestavljiv n := by
  refine ⟨?_, by decide, rfl, by decide, fun n hn => odmerki_vsi n hn⟩
  rintro ⟨x, y, h⟩
  omega

example := odmerki_sedem.2.2.2.2 8 (by norm_num)

/-- Primer 3, odgovor: 7 je največji nesestavljivi odmerek.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#odmerki-odgovor
besedilo: »največji nedosegljivi je $7« -/
theorem odmerki_odgovor : IsGreatest {n | ¬ sestavljiv n} 7 := by
  refine ⟨odmerki_sedem.1, fun n hn => ?_⟩
  by_contra h
  exact hn (odmerki_vsi n (by omega))

/-! ## Primer 4 -/

/-- Primer 4 (formula): karakteristična enačba in splošna rešitev pri različnih ničlah.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer4-formula
besedilo: »Karakteristična enačba $r^2 = br + c$;« -/
theorem primer4_formula {a : ℕ → ℝ} {b c r₁ r₂ : ℝ} (ha : ∀ n, a (n + 2) = b * a (n + 1) + c * a n)
    (h1 : r₁ ^ 2 = b * r₁ + c) (h2 : r₂ ^ 2 = b * r₂ + c) (hr : r₁ ≠ r₂) :
    ∃ A B : ℝ, ∀ n, a n = A * r₁ ^ n + B * r₂ ^ n := (red2 ha h1 h2 hr).1

example := primer4_formula (a := fun n => 2 ^ n + 3 ^ n) (b := 5) (c := -6) (r₁ := 2) (r₂ := 3) (fun n => by ring)
  (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer4-nicli
besedilo: »Karakteristična enačba je $r^2 = 5r - 6$, ničli sta $r_1 = 2$ in $r_2 = 3$.« -/
theorem primer4_nicli (r : ℝ) : r ^ 2 = 5 * r - 6 ↔ r = 2 ∨ r = 3 := by
  rw [← sub_eq_zero, show r ^ 2 - (5 * r - 6) = (r - 2) * (r - 3) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- Primer 4, korak 2: nastavek velja natanko pri tem sistemu.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer4-sistem
besedilo: »Nastavek $a_n = A \cdot 2^n + B \cdot 3^n$. Iz $a_0$ in $a_1$: $A + B = 2$ in $2A + 3B = 5$.« -/
theorem primer4_sistem {a : ℕ → ℝ} (h0 : a 0 = 2) (h1 : a 1 = 5) (h : ∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n)
    (A B : ℝ) : (∀ n, a n = A * 2 ^ n + B * 3 ^ n) ↔ A + B = 2 ∧ 2 * A + 3 * B = 5 := by
  rw [(red2 (a := a) (b := 5) (c := -6) (r₁ := 2) (r₂ := 3) (fun n => by rw [h]; ring) (by norm_num) (by norm_num)
    (by norm_num)).2, h0, h1, mul_comm A, mul_comm B]

example := primer4_sistem (a := fun n => 2 ^ n + 3 ^ n) (by norm_num) (by norm_num) (fun n => by ring) 1 1

/-- Primer 4, rešitev.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#primer4-resitev
besedilo: »Iz sistema je $B = 1$ in $A = 1$, zato $a_n = 2^n + 3^n$. Kontrola: $a_2 = 5 \cdot 5 - 6 \cdot 2 = 13 = 4 + 9$. Nato $a_6 = 64 + 729 = 793$.« -/
theorem primer4_resitev {a : ℕ → ℝ} (h0 : a 0 = 2) (h1 : a 1 = 5) (h : ∀ n, a (n + 2) = 5 * a (n + 1) - 6 * a n) :
    (∀ A B : ℝ, A + B = 2 ∧ 2 * A + 3 * B = 5 ↔ B = 1 ∧ A = 1) ∧ (∀ n, a n = 2 ^ n + 3 ^ n) ∧
      a 2 = 5 * 5 - 6 * 2 ∧ (5 : ℝ) * 5 - 6 * 2 = 13 ∧ (13 : ℝ) = 4 + 9 ∧ a 6 = 64 + 729 ∧ (64 : ℝ) + 729 = 793 := by
  have k : ∀ n, a n = 2 ^ n + 3 ^ n := fun n => by
    rw [(primer4_sistem h0 h1 h 1 1).mpr (by norm_num) n]; ring
  refine ⟨fun A B => ?_, k, by rw [h 0, h1, h0], by norm_num, by norm_num, by rw [k]; norm_num, by norm_num⟩
  constructor <;> rintro ⟨e1, e2⟩ <;> constructor <;> linarith

example := primer4_resitev (a := fun n => 2 ^ n + 3 ^ n) (by norm_num) (by norm_num) (fun n => by ring)

/-! ## Tipične napake, povzetek, vsakdanji primer -/

/-- Tipična napaka: korak velja (izraz je pri n + 1 lih natanko tedaj, ko je lih pri n), a n² + n je vedno sodo (1² + 1 = 2).
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#napaka-brez-baze
besedilo: »Če je $n^2 + n$ liho, je tudi $(n+1)^2 + (n+1) = n^2 + n + 2(n + 1)$ liho, torej je vedno liho.« Korak je pravilen, a baza ne velja: $1^2 + 1 = 2$ je sodo.« -/
theorem napaka_brez_baze : (∀ n : ℕ, (n + 1) ^ 2 + (n + 1) = n ^ 2 + n + 2 * (n + 1)) ∧
    (∀ n : ℕ, Odd ((n + 1) ^ 2 + (n + 1)) ↔ Odd (n ^ 2 + n)) ∧ (1 ^ 2 + 1 = 2 ∧ Even 2) ∧
      ¬ ∀ n : ℕ, Odd (n ^ 2 + n) := by
  have h : ∀ n : ℕ, (n + 1) ^ 2 + (n + 1) = n ^ 2 + n + 2 * (n + 1) := fun n => by ring
  refine ⟨h, fun n => ?_, by decide, fun hh => absurd (hh 1) (by decide)⟩
  rw [h]
  simp [Nat.odd_add]

/-- Tipična napaka: ravnovesje d/(1 − q) je sorazmerno z d.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#napaka-ravnovesje
besedilo: »Ravnovesje je $L = \frac{d}{1 - q}$, sorazmerno z odmerkom $d$: dvojni odmerek da dvojno ravnovesje.« -/
theorem napaka_ravnovesje {q : ℝ} (hq : q ≠ 1) (d k : ℝ) : (∀ L : ℝ, L = q * L + d ↔ L = d / (1 - q)) ∧
    k * d / (1 - q) = k * (d / (1 - q)) ∧ 2 * d / (1 - q) = 2 * (d / (1 - q)) :=
  ⟨fun L => (ravnovesje hq d L).1, mul_div_assoc _ _ _, mul_div_assoc _ _ _⟩

example := napaka_ravnovesje (q := 1 / 2) (by norm_num) 100 2

/-- Tipična napaka: r² = 5r − 6 je r² − 5r + 6 = 0; r² + 5r − 6 = 0 ima drugo rešitev (r = 1).
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#napaka-predznak
besedilo: »Člene prenesi na levo s spremenjenim predznakom: $r^2 - 5r + 6 = 0$.« -/
theorem napaka_predznak : (∀ r : ℝ, r ^ 2 = 5 * r - 6 ↔ r ^ 2 - 5 * r + 6 = 0) ∧
    (1 : ℝ) ^ 2 + 5 * 1 - 6 = 0 ∧ (1 : ℝ) ^ 2 ≠ 5 * 1 - 6 := by
  refine ⟨fun r => ?_, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Povzetek: linearna rekurzija prvega reda.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#povzetek-prvi-red
besedilo: »Linearna prvega reda $a_{n+1} = q a_n + d$: ravnovesje $L = \frac{d}{1 - q}$, razdalja do $L$ se vsakič pomnoži s $q$.« -/
theorem povzetek_prvi_red {a : ℕ → ℝ} {q d L : ℝ} (hq : q ≠ 1) (h : ∀ n, a (n + 1) = q * a n + d)
    (hL : L = d / (1 - q)) : L = q * L + d ∧ (∀ n, a (n + 1) - L = q * (a n - L)) ∧ ∀ n, a n - L = q ^ n * (a 0 - L) := by
  have e := (ravnovesje hq d L).1.mpr hL
  exact ⟨e, primer1_formula h e⟩

example := povzetek_prvi_red (a := fun n => 2 + 3 ^ (n + 1)) (q := 3) (d := -4) (L := 2) (by norm_num)
  (fun n => by ring) (by norm_num)

/-- Povzetek: linearna rekurzija drugega reda pri različnih ničlah; A in B iz prvih dveh členov.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#povzetek-drugi-red
besedilo: »Linearna drugega reda $a_{n+2} = b a_{n+1} + c a_n$: karakteristična enačba $r^2 = br + c$; pri različnih ničlah« -/
theorem povzetek_drugi_red {a : ℕ → ℝ} {b c r₁ r₂ : ℝ} (ha : ∀ n, a (n + 2) = b * a (n + 1) + c * a n)
    (h1 : r₁ ^ 2 = b * r₁ + c) (h2 : r₂ ^ 2 = b * r₂ + c) (hr : r₁ ≠ r₂) :
    (∃ A B : ℝ, ∀ n, a n = A * r₁ ^ n + B * r₂ ^ n) ∧
      ∀ A B : ℝ, (∀ n, a n = A * r₁ ^ n + B * r₂ ^ n) ↔ (A + B = a 0 ∧ A * r₁ + B * r₂ = a 1) := red2 ha h1 h2 hr

example := povzetek_drugi_red (a := fun n => 2 ^ n + 3 ^ n) (b := 5) (c := -6) (r₁ := 2) (r₂ := 3) (fun n => by ring)
  (by norm_num) (by norm_num) (by norm_num)

/-- Vsakdanji primer: ravnovesje pri kavi je 100/(1 − 1/16) ≈ 107 (na pol enote).
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kava
besedilo: »Ravnovesje je $L = \frac{100}{1 - \frac{1}{16}} \approx 107« -/
theorem kava : (∀ L : ℝ, L = 1 / 16 * L + 100 ↔ L = 100 / (1 - 1 / 16)) ∧ |(100 : ℝ) / (1 - 1 / 16) - 107| < 1 / 2 := by
  refine ⟨fun L => (ravnovesje (by norm_num) 100 L).1, ?_⟩
  rw [abs_lt]
  norm_num

/-! ## Preveri se -/

/-- Preveri se: ravnovesje je sorazmerno z odmerkom; pri dvojnem odmerku ni 100 višje, ampak dvakratno (400).
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kviz-sorazmerno
besedilo: »vsak dan pride več, zato je ravnovesje $L = \frac{d}{1 - q}$ sorazmerno z odmerkom.« -/
theorem kviz_sorazmerno {q : ℝ} (hq : q ≠ 1) (d k : ℝ) : (∀ L : ℝ, L = q * L + d ↔ L = d / (1 - q)) ∧
    k * d / (1 - q) = k * (d / (1 - q)) ∧ (200 : ℝ) / (1 - 0.5) ≠ 100 / (1 - 0.5) + 100 :=
  ⟨fun L => (ravnovesje hq d L).1, mul_div_assoc _ _ _, by norm_num⟩

example := kviz_sorazmerno (q := 1 / 2) (by norm_num) 100 2

/-- Preveri se: pri q = 0,5 se razdalja do ravnovesja razpolavlja za vsak odmerek d.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kviz-razpolavlja
besedilo: »Dokler je $q = 0{,}5 < 1$, se razdalja do ravnovesja razpolavlja, ne glede na velikost odmerka.« -/
theorem kviz_razpolavlja : (0.5 : ℝ) < 1 ∧ ∀ d x : ℝ,
    |0.5 * x + d - d / (1 - 0.5)| = |x - d / (1 - 0.5)| / 2 := by
  refine ⟨by norm_num, fun d x => ?_⟩
  rw [show 0.5 * x + d - d / (1 - 0.5) = (x - d / (1 - 0.5)) / 2 by ring, abs_div, abs_two]

/-- Preveri se: L = 200/(1 − 0,5) = 400, dvakrat toliko kot 100/(1 − 0,5) = 200; vsako zaporedje s to rekurzijo ima limito 400.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kviz-400
besedilo: »$L = \frac{200}{1 - 0{,}5} = 400\,\mathrm{mg}$: dvojni odmerek da dvojno ravnovesje.« -/
theorem kviz_400 : (∀ L : ℝ, L = 0.5 * L + 200 ↔ L = 200 / (1 - 0.5)) ∧ (200 : ℝ) / (1 - 0.5) = 400 ∧
    (200 : ℝ) / (1 - 0.5) = 2 * (100 / (1 - 0.5)) ∧
    ∀ a : ℕ → ℝ, (∀ n, 1 ≤ n → a (n + 1) = 0.5 * a n + 200) → Tendsto a atTop (𝓝 400) :=
  ⟨fun L => (ravnovesje (by norm_num) 200 L).1, by norm_num, by norm_num,
    fun _ h => limita_od_prvega (by norm_num [abs_of_pos]) h (by norm_num)⟩

example := kviz_400.2.2.2 (fun n => 400 - 400 * 0.5 ^ n) (fun n _ => by ring)

/-- Preveri se: naslednji člen je 75; vsota vseh nadaljnjih skokov 5 + 2,5 + … je 10, meja 80.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kviz-75
besedilo: »Skoki se nadaljujejo: $5 + 2{,}5 + \dots = 10$, zato je meja $70 + 10$.« -/
theorem kviz_75 : (0.5 : ℝ) * 70 + 40 = 75 ∧ (5 : ℝ) * (1 / 2) ^ 1 = 2.5 ∧
    HasSum (fun n : ℕ => (5 : ℝ) * (1 / 2) ^ n) 10 ∧ (70 : ℝ) + 10 = 80 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  have := hasSum_geometric_two.mul_left (5 : ℝ)
  rwa [show (5 : ℝ) * 2 = 10 by norm_num] at this

/-- Preveri se: členi 0, 40, 60, 70 dajo natanko q = 0,5, d = 40; ravnovesje 80.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kviz-80
besedilo: »Skoki se razpolavljajo, zato je $q = 0{,}5$ in $d = a_1 - q a_0 = 40$. Ravnovesje $L = \frac{40}{1 - 0{,}5} = 80$.« -/
theorem kviz_80 (q d : ℝ) : ((40 = q * 0 + d ∧ 60 = q * 40 + d ∧ 70 = q * 60 + d) ↔ q = 0.5 ∧ d = 40) ∧
    ((60 : ℝ) - 40 = (40 - 0) / 2 ∧ (70 : ℝ) - 60 = (60 - 40) / 2) ∧ (40 : ℝ) - 0.5 * 0 = 40 ∧
      (∀ L : ℝ, L = 0.5 * L + 40 ↔ L = 40 / (1 - 0.5)) ∧ (40 : ℝ) / (1 - 0.5) = 80 := by
  refine ⟨⟨?_, ?_⟩, by norm_num, by norm_num, fun L => (ravnovesje (by norm_num) 40 L).1, by norm_num⟩
  · rintro ⟨h1, h2, -⟩
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Preveri se: zaporedje je 1 + 2ⁿ, a₁₀ = 1025.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kviz-1025
besedilo: »Karakteristična enačba $r^2 = 3r - 2$ ima ničli $1$ in $2$. Iz $A + B = 2$ in $A + 2B = 3$ je $A = B = 1$, zato $a_n = 1 + 2^n$ in $a_{10} = 1025$.« -/
theorem kviz_1025 {a : ℕ → ℝ} (h0 : a 0 = 2) (h1 : a 1 = 3) (h : ∀ n, a (n + 2) = 3 * a (n + 1) - 2 * a n) :
    (∀ r : ℝ, r ^ 2 = 3 * r - 2 ↔ r = 1 ∨ r = 2) ∧
      (∀ A B : ℝ, A + B = 2 ∧ A + 2 * B = 3 ↔ A = 1 ∧ B = 1) ∧ (∀ n, a n = 1 + 2 ^ n) ∧ a 10 = 1025 := by
  have k : ∀ n, a n = 1 + 2 ^ n := fun n =>
    enolicnost (u := fun n => 1 + 2 ^ n) (b := 3) (c := -2) (fun n => by rw [h]; ring) (fun n => by ring)
      (by rw [h0]; norm_num) (by rw [h1]; norm_num) n
  refine ⟨fun r => ?_, fun A B => ?_, k, by rw [k]; norm_num⟩
  · rw [← sub_eq_zero, show r ^ 2 - (3 * r - 2) = (r - 1) * (r - 2) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · constructor <;> rintro ⟨e1, e2⟩ <;> constructor <;> linarith

example := kviz_1025 (a := fun n => 1 + 2 ^ n) (by norm_num) (by norm_num) (fun n => by ring)

/-- Preveri se: 2¹⁰ = 1024, manjka člen A · 1ⁿ = 1 (A = 1).
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kviz-1024
besedilo: »To je le $2^{10}$. Pozabil si člen $A \cdot 1^n = 1$, ki ga daje ničla $r = 1$.« -/
theorem kviz_1024 : (2 : ℝ) ^ 10 = 1024 ∧ (∀ n : ℕ, (1 : ℝ) * 1 ^ n = 1) ∧ (1 : ℝ) ^ 2 = 3 * 1 - 2 ∧
    (1024 : ℝ) + 1 = 1025 := by
  refine ⟨by norm_num, fun n => by simp, by norm_num, by norm_num⟩

/-- Vsakdanji primer: 24 ur so štiri razpolovitve po 6 ur, ostane 1/16.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#kava-delez
besedilo: »V $24$ urah so to štiri razpolovitve, zato do naslednjega jutra ostane $\frac{1}{16}$ kofeina.« -/
theorem kava_delez : (24 : ℝ) / 6 = 4 ∧ (1 / 2 : ℝ) ^ 4 = 1 / 16 := by norm_num

/-- Vsakdanji primer: po presledku T ostane delež (1/2)^(T/τ) pri razpolovnem času τ. Pri deležu 1/2 je ravnovesje 2d, pri daljšem τ pa je ravnovesje višje.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#razpolovni-cas
besedilo: »Pri zdravilu iz začetka lekcije, kjer ostane polovica, je ravnovesje dvakratni odmerek. Daljši ko je razpolovni čas glede na presledek med odmerki, višje je ravnovesje.« -/
theorem razpolovni_cas {d T : ℝ} (hd : 0 < d) (hT : 0 < T) : (∀ L : ℝ, L = 1 / 2 * L + d ↔ L = 2 * d) ∧
    ∀ τ τ' L L' : ℝ, 0 < τ → τ < τ' → L = (1 / 2 : ℝ) ^ (T / τ) * L + d → L' = (1 / 2 : ℝ) ^ (T / τ') * L' + d →
      L < L' := by
  refine ⟨fun L => by constructor <;> intro h <;> linarith, fun τ τ' L L' h0 h hL hL' => ?_⟩
  have h0' := h0.trans h
  have h1 : (1 / 2 : ℝ) ^ (T / τ) < (1 / 2 : ℝ) ^ (T / τ') :=
    Real.rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num) (div_lt_div_of_pos_left hT h0 h)
  have h2 : (1 / 2 : ℝ) ^ (T / τ') < 1 := Real.rpow_lt_one (by norm_num) (by norm_num) (by positivity)
  rw [show L = d / (1 - (1 / 2 : ℝ) ^ (T / τ)) by rw [eq_div_iff (by linarith)]; linarith,
    show L' = d / (1 - (1 / 2 : ℝ) ^ (T / τ')) by rw [eq_div_iff (by linarith)]; linarith]
  exact div_lt_div_of_pos_left hd (by linarith) (by linarith)

example := (razpolovni_cas (d := 100) (T := 24) (by norm_num) (by norm_num)).2 12 24 (400 / 3) 200 (by norm_num) (by norm_num)
  (by rw [show (24 : ℝ) / 12 = (2 : ℕ) by norm_num, Real.rpow_natCast]; norm_num) (by norm_num)

/-- Krepka indukcija: verige 8 + 3k, 9 + 3k, 10 + 3k pokrijejo natanko števila od 8 naprej, ena sama z začetkom b pa zadene le števila n ≥ b z enakim ostankom pri deljenju s 3 kot b.
trditev: MAT-TEK-SS/zaporedja-rekurzije-in-indukcija#tri-verige
besedilo: »Tri verige skokov skupaj pokrijejo vsa števila od $8$ naprej. Zato potrebujemo tri baze: skok za $3$ iz ene same baze bi zadel le vsako tretje število.« -/
theorem tri_verige : (∀ n : ℕ, 8 ≤ n ↔ ∃ k, n = 8 + 3 * k ∨ n = 9 + 3 * k ∨ n = 10 + 3 * k) ∧
    ∀ b n : ℕ, (∃ k, n = b + 3 * k) ↔ b ≤ n ∧ n % 3 = b % 3 := by
  refine ⟨fun n => ⟨fun h => ⟨(n - 8) / 3, by omega⟩, by rintro ⟨k, h⟩; omega⟩, fun b n => ⟨by rintro ⟨k, h⟩; omega, fun h => ⟨(n - b) / 3, by omega⟩⟩⟩

end Evklid.Lekcije.MAT_TEK_SS.ZaporedjaRekurzijeInIndukcija
