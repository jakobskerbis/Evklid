/-
vir: content/lessons/MAT-OS-8/kvadratni-koren.md
sha256: 688dceb0cb439b046bce2bd82ed18c88d88159083d8d8481922931018b23b002
Model: koren je `Real.sqrt` (√) v ℝ; decimalna števila so točni ulomki (0,49 = 49/100, 7,1 = 71/10); enote
(km², m) so le v docstringih. »Ni popolnega kvadrata, večjega od 1, za faktor« je zapisano kot
∀ k, 1 < k² → ¬ k² ∣ c v ℕ. »x ima natanko k decimalk« (`Decimalk x k`): x = m/10ᵏ z naravnim m, ki se pri k > 0 ne konča na 0;
»koren se izide« pomeni, da ima √a tak zapis. Obseg kvadrata je vsota razdalj med zaporednimi oglišči v ravnini (ℂ).
Lean: √a je definiran tudi za a < 0 (takrat √a = 0). Trditev »koren negativnega števila ne obstaja« je zato
dokazana v obliki lekcije: nobeno realno število na kvadrat ne da negativnega števila (`ni_korena_negativnega`).
Ni v Leanu: risbi (mreža 4 × 4, dve številski premici) in simulacija »Kvadratni koren in približki« (dokazane so
le številske trditve, ki jih kažejo, npr. 7 < √50 < 7,1; ne pa »odsek se skrči na desetino«); zgodba o
zemljevidu in štetju kvadratkov; analogija »vožnja tja in nazaj« in igra »više–niže« kot pripoved (dokazano je
(√49)² = 49, √(7²) = 7 in poskusi 7, 8, 7,1); »poznaj na pamet«; besede »tik ob«, »le malo nad«, »malo čez« (dokazane
so le ocene, ki jih podpirajo, npr. 7 < √50 < 7,1 in 14 < √200 < 15); »ploščina raste veliko hitreje kot
stranica« (dokazan je le primer 4 → 400, 2 → 20); »približno 7,7«, »približno 9,5«, »približno 1,4« so dokazani kot
ocene na desetinko z zaokrožitvijo (sredinski kvadrat); razlage, zakaj se je učenec zmotil (»pozabil si«, »zmotilo te je«);
vprašanja in ponujeni odgovori kviza; goli obrazec a = √S pri Primeru 1 je prekratek za citat (glej `stranica_ocena`).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.KvadratniKoren

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: 7 · 7 = 49, zato je stranica rezervata √49 = 7 in pot naokoli 4 · 7 = 28.
trditev: MAT-OS-8/kvadratni-koren#rezervat49
besedilo: »$7 \cdot 7 = 49$. Pot naokoli je dolga $4 \cdot 7 = 28$ kilometrov.« -/
theorem rezervat49 : (7 : ℝ) * 7 = 49 ∧ Real.sqrt 49 = 7 ∧ (4 : ℝ) * 7 = 28 :=
  ⟨by norm_num, (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num), by norm_num⟩

/-- Zakaj se tega učimo: noben kvadrat iz celih kvadratkov nima točno 50 kvadratkov (50 ni n · n za noben
n ∈ ℕ).
trditev: MAT-OS-8/kvadratni-koren#ni-kvadrat-50
besedilo: »noben kvadrat iz celih kvadratkov nima točno $50$ kvadratkov« -/
theorem ni_kvadrat_50 : ¬ ∃ n : ℕ, n * n = 50 := by
  rintro ⟨n, hn⟩
  have : n ≤ 7 := by nlinarith
  interval_cases n <;> omega

/-! ## Razlaga -/

/-- Razlaga 1: iz 16 kvadratkov zložiš kvadrat le na en način, n · n = 16 natanko za n = 4.
trditev: MAT-OS-8/kvadratni-koren#kvadrat16
besedilo: »Iz $16$ enakih kvadratkov lahko zložiš kvadrat le na en način: $4$ vrste po $4$.« -/
theorem kvadrat16 (n : ℕ) : n * n = 16 ↔ n = 4 := by
  constructor
  · intro h
    have : n ≤ 4 := by nlinarith
    interval_cases n <;> omega
  · rintro rfl; rfl

/-- Razlaga 1: stranica kvadrata iz 16 kvadratkov je edino pozitivno število s, za katero je s · s = 16, to je 4 (4 · 4 = 16).
trditev: MAT-OS-8/kvadratni-koren#stranica-stiri
besedilo: »Stranica je dolga $4$ kvadratke, ker je $4 \cdot 4 = 16$« -/
theorem stranica_stiri : (∀ s : ℝ, 0 < s → (s * s = 16 ↔ s = 4)) ∧ (4 : ℝ) * 4 = 16 := by
  refine ⟨fun s hs => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  have : (s - 4) * (s + 4) = 0 := by linarith
  rcases mul_eq_zero.1 this with h | h <;> linarith
/-- Predpostavka trditve `stranica_stiri` se da izpolniti (s = 4). -/
example := stranica_stiri.1 4 (by norm_num)

/-- Razlaga 2 (tabela): kvadrati števil 1, …, 15 so 1, 4, 9, …, 225.
trditev: MAT-OS-8/kvadratni-koren#tabela-kvadratov
besedilo: »| 1 | 1 | 81 | 9 | | 4 | 2 | 100 | 10 | | 9 | 3 | 121 | 11 | | 16 | 4 | 144 | 12 | | 25 | 5 | 169 | 13 | | 36 | 6 | 196 | 14 | | 49 | 7 | 225 | 15 | | 64 | 8 | | |« -/
theorem tabela_kvadratov :
    (List.range 15).map (fun k => (k + 1) ^ 2) =
      [1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144, 169, 196, 225] := by decide

/-- Razlaga 2 (tabela, brana od ploščine proti stranici): za k ≥ 0 je √(k²) = k; zato ima vsak popoln kvadrat
iz tabele naraven koren.
trditev: MAT-OS-8/kvadratni-koren#koren-kvadrata
besedilo: »Števila v stolpcih »ploščina« so **popolni kvadrati**: njihova stranica je naravno število.« -/
theorem koren_kvadrata (k : ℝ) (hk : 0 ≤ k) : Real.sqrt (k ^ 2) = k := Real.sqrt_sq hk

/-- Predpostavka `koren_kvadrata` se da izpolniti (k = 15). -/
example := koren_kvadrata 15 (by norm_num)

/-- Razlaga 2, Premisli: √4 = 2, √400 = 20 (20 · 20 = 400); ploščina je 100-krat večja, stranica le
10-krat (10 · 10 = 100).
trditev: MAT-OS-8/kvadratni-koren#premisli400
besedilo: »Stranica je $20$, ker je $20 \cdot 20 = 400$. Povečala se je le $10$-krat, saj je $10 \cdot 10 = 100$.« -/
theorem premisli400 :
    Real.sqrt 4 = 2 ∧ Real.sqrt 400 = 20 ∧ (400 : ℝ) = 100 * 4 ∧ (20 : ℝ) = 10 * 2 ∧ (10 : ℝ) * 10 = 100 :=
  ⟨(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num),
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num), by norm_num, by norm_num,
    by norm_num⟩

/-- Razlaga 3 in Povzetek (definicija): za a ≥ 0 in b ≥ 0 je √a = b natanko tedaj, ko b² = a.
trditev: MAT-OS-8/kvadratni-koren#koren-def
besedilo: »$\sqrt{a} = b$ pomeni $b^2 = a$, pri čemer $a \ge 0$ in $b \ge 0$« -/
theorem koren_def (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : Real.sqrt a = b ↔ b ^ 2 = a := by
  rw [Real.sqrt_eq_iff_eq_sq ha hb, eq_comm]

/-- Predpostavki `koren_def` se dajo izpolniti (a = 49, b = 7). -/
example := koren_def 49 7 (by norm_num) (by norm_num)

/-- Razlaga 3, definicija: za a ≥ 0 obstaja natanko eno število b ≥ 0 z b² = a; to število je √a.
trditev: MAT-OS-8/kvadratni-koren#koren-definicija
besedilo: »$$\sqrt{a} = b \ \text{ pomeni } \ b^2 = a, \quad a \ge 0,\ b \ge 0$$« -/
theorem koren_definicija (a : ℝ) (ha : 0 ≤ a) :
    (∃! b : ℝ, 0 ≤ b ∧ b ^ 2 = a) ∧ ∀ b : ℝ, 0 ≤ b → (Real.sqrt a = b ↔ b ^ 2 = a) := by
  refine ⟨⟨Real.sqrt a, ⟨Real.sqrt_nonneg a, Real.sq_sqrt ha⟩, fun b ⟨hb, h⟩ => ?_⟩, fun b hb => koren_def a b ha hb⟩
  exact ((koren_def a b ha hb).2 h).symm
/-- Predpostavki trditve `koren_definicija` se dasta izpolniti (a = 49, b = 7). -/
example := (koren_definicija 49 (by norm_num)).2 7 (by norm_num)

/-- Orodje: iz y ≥ 0 in y² = x sledi √x = y.
pomozno -/
theorem kor (x y : ℝ) (hy : 0 ≤ y) (h : y ^ 2 = x) : Real.sqrt x = y := h ▸ Real.sqrt_sq hy

/-- Razlaga 3: √49 = 7, ker je 7² = 49.
trditev: MAT-OS-8/kvadratni-koren#koren49
besedilo: »Tako je $\sqrt{49} = 7$, ker je $7^2 = 49$.« -/
theorem koren49 : Real.sqrt 49 = 7 ∧ (7 : ℝ) ^ 2 = 49 := by
  refine ⟨?_, by norm_num⟩
  rw [koren_def 49 7 (by norm_num) (by norm_num)]; norm_num

/-- Razlaga 3: korenjenje in kvadriranje se razveljavita, (√a)² = a za a ≥ 0.
trditev: MAT-OS-8/kvadratni-koren#koren-na-kvadrat
besedilo: »Korenjenje in kvadriranje se razveljavita: $\left(\sqrt{a}\right)^2 = a$.« -/
theorem koren_na_kvadrat (a : ℝ) (ha : 0 ≤ a) : Real.sqrt a ^ 2 = a := Real.sq_sqrt ha

/-- Predpostavka `koren_na_kvadrat` se da izpolniti (a = 49). -/
example := koren_na_kvadrat 49 (by norm_num)

/-- Razlaga 3, Pogoste napake in Povzetek: koren negativnega števila ne obstaja: za a < 0 ni realnega b z
b² = a, ker je kvadrat vsakega števila ≥ 0.
trditev: MAT-OS-8/kvadratni-koren#ni-korena-negativnega
besedilo: »Koren negativnega števila ne obstaja. Kvadrat vsakega števila je $\ge 0$« -/
theorem ni_korena_negativnega (a : ℝ) (ha : a < 0) : ¬ ∃ b : ℝ, b ^ 2 = a := by
  rintro ⟨b, hb⟩
  have := sq_nonneg b
  linarith

/-- Predpostavka `ni_korena_negativnega` se da izpolniti (a = −9, a = −16). -/
example := ni_korena_negativnega (-9) (by norm_num)

/-- Razlaga 3, Pogoste napake in Povzetek: √16 = 4 in ne ±4; res je (−4)² = 16, a √16 ≠ −4, ker √ vedno da
nenegativno število.
trditev: MAT-OS-8/kvadratni-koren#koren16
besedilo: »$\sqrt{16}$ je samo $4$, ne »$\pm 4$«. Res je $(-4)^2 = 16$, a znak $\sqrt{\ }$ vedno pomeni nenegativno število« -/
theorem koren16 : Real.sqrt 16 = 4 ∧ (-4 : ℝ) ^ 2 = 16 ∧ Real.sqrt 16 ≠ -4 ∧ ∀ a : ℝ, 0 ≤ Real.sqrt a := by
  have h : Real.sqrt 16 = 4 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  exact ⟨h, by norm_num, by rw [h]; norm_num, fun a => Real.sqrt_nonneg a⟩

/-- Razlaga 4, Pogoste napake, Povzetek in Preveri se 2: √0,25 = 0,5 (0,5 · 0,5 = 0,25), √0,49 = 0,7 in ne 0,07,
ker je 0,07² = 0,0049.
trditev: MAT-OS-8/kvadratni-koren#decimalke
besedilo: »$\sqrt{0{,}25} = 0{,}5$, ker je $0{,}5 \cdot 0{,}5 = 0{,}25$. Korenjenec ima dve decimalki, koren eno. Zato je $\sqrt{0{,}49} = 0{,}7$ in ne $0{,}07$.« -/
theorem decimalke :
    Real.sqrt (25 / 100) = 5 / 10 ∧ Real.sqrt (49 / 100) = 7 / 10 ∧ Real.sqrt (49 / 100) ≠ 7 / 100 ∧
      ((7 : ℝ) / 100) ^ 2 = 49 / 10000 := by
  have h : Real.sqrt (49 / 100) = 7 / 10 :=
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  exact ⟨(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num), h, by rw [h]; norm_num,
    by norm_num⟩

/-- Število x ima natanko k decimalk: x = m/10ᵏ, pri čemer se naravno število m (zapis brez vejice) ne konča na 0; pri k = 0
(celo število, npr. 10) zadnja števka ni omejena. -/
def Decimalk (x : ℝ) (k : ℕ) : Prop := ∃ m : ℕ, (k = 0 ∨ ¬ 10 ∣ m) ∧ x = m / 10 ^ k

/-- Kvadrat naravnega števila, ki se ne konča na 0, se ne konča na 0.
pomozno -/
theorem kvadrat_brez_nicle (m : ℕ) (hm : ¬ 10 ∣ m) : ¬ 10 ∣ m ^ 2 := fun h => hm <|
  Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 2 5)
    (Nat.prime_two.dvd_of_dvd_pow (Nat.dvd_trans (by norm_num) h))
    ((by norm_num : Nat.Prime 5).dvd_of_dvd_pow (Nat.dvd_trans (by norm_num) h))

/-- Število decimalk je enolično.
pomozno -/
theorem decimalk_enolicno (x : ℝ) (k l : ℕ) (hk : Decimalk x k) (hl : Decimalk x l) : k = l := by
  wlog h : k ≤ l generalizing k l
  · exact (this l k hl hk (by omega)).symm
  obtain ⟨m, hm, e⟩ := hk
  obtain ⟨n, hn, f⟩ := hl
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h
  rcases j with _ | j
  · rfl
  · exfalso; apply hn.resolve_left (by omega)
    have : (n : ℝ) = m * 10 ^ (j + 1) := by
      rw [e, pow_add] at f; field_simp at f; linarith
    have : n = m * 10 ^ (j + 1) := by exact_mod_cast this
    exact ⟨m * 10 ^ j, by rw [this, pow_succ]; ring⟩

/-- Povzetek: √0,49 = 0,7; če se koren izide in ima natanko k decimalk, jih ima korenjenec a ≥ 0 natanko 2k (koren jih ima
torej pol toliko).
trditev: MAT-OS-8/kvadratni-koren#pol-decimalk
besedilo: »Decimalke: $\sqrt{0{,}49} = 0{,}7$; koren, ki se izide, ima pol toliko decimalk kot korenjenec.« -/
theorem pol_decimalk : Real.sqrt 0.49 = 0.7 ∧ ∀ (a : ℝ) (k n : ℕ), 0 ≤ a → Decimalk (Real.sqrt a) k → Decimalk a n →
    n = 2 * k := by
  refine ⟨kor _ _ (by norm_num) (by norm_num), fun a k n ha ⟨m, hm, e⟩ hn => ?_⟩
  refine decimalk_enolicno a _ _ hn ⟨m ^ 2, hm.imp (by omega) (kvadrat_brez_nicle m), ?_⟩
  rw [← Real.sq_sqrt ha, e, div_pow, ← pow_mul, mul_comm k 2]; push_cast; rfl
/-- Predpostavke trditve `pol_decimalk` se dajo izpolniti (√0,49 = 0,7: ena in dve decimalki). -/
example := pol_decimalk.2 0.49 1 2 (by norm_num) ⟨7, by norm_num, by rw [pol_decimalk.1]; norm_num⟩
  ⟨49, by norm_num, by norm_num⟩

/-- Razlaga 5, Primer 3, Primer 4, Povzetek in Bolj natančno (ocena brez računala): če je n² < a < (n + 1)²
(n naravno), je n < √a < n + 1.
trditev: MAT-OS-8/kvadratni-koren#ocena
besedilo: »Splošno: če je $n^2 < a < (n+1)^2$, je $n < \sqrt{a} < n + 1$.« -/
theorem ocena (n : ℕ) (a : ℝ) (h1 : (n : ℝ) ^ 2 < a) (h2 : a < ((n : ℝ) + 1) ^ 2) :
    (n : ℝ) < Real.sqrt a ∧ Real.sqrt a < n + 1 :=
  ⟨(Real.lt_sqrt (Nat.cast_nonneg n)).mpr h1, (Real.sqrt_lt' (by positivity)).mpr h2⟩

/-- Predpostavki `ocena` se dajo izpolniti (n = 7, a = 50). -/
example := ocena 7 50 (by norm_num) (by norm_num)

/-- Bolj natančno: za nenegativna števila večje število da večji kvadrat (0 ≤ x < y ⇒ x² < y²).
trditev: MAT-OS-8/kvadratni-koren#vecji-kvadrat
besedilo: »Za nenegativna števila večje število da večji kvadrat.« -/
theorem vecji_kvadrat (x y : ℝ) (hx : 0 ≤ x) (h : x < y) : x ^ 2 < y ^ 2 := by nlinarith

/-- Predpostavki `vecji_kvadrat` se dajo izpolniti (x = 7, y = 7,1). -/
example := vecji_kvadrat 7 (71 / 10) (by norm_num) (by norm_num)

/-- Razlaga 5 in Primer 3, korak 1–2: 49 < 50 < 64, zato 7 < √50 < 8; 7,1² = 50,41 > 50, zato 7 < √50 < 7,1.
trditev: MAT-OS-8/kvadratni-koren#koren50-ocena
besedilo: »$7{,}1^2 = 50{,}41$ je že preveč, $7^2 = 49$ premalo, zato je $7 < \sqrt{50} < 7{,}1$« -/
theorem koren50_ocena :
    (49 : ℝ) < 50 ∧ (50 : ℝ) < 64 ∧ 7 < Real.sqrt 50 ∧ Real.sqrt 50 < 8 ∧ ((71 : ℝ) / 10) ^ 2 = 5041 / 100 ∧
      Real.sqrt 50 < 71 / 10 := by
  refine ⟨by norm_num, by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num), by norm_num, (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Razlaga 5: decimalke √50 se nikoli ne končajo: √50 je iracionalen in zato ni enak nobenemu končnemu
decimalnemu številu m/10ᵏ.
trditev: MAT-OS-8/kvadratni-koren#koren50-iracionalen
besedilo: »Decimalke korena $\sqrt{50}$ se nikoli ne končajo« -/
theorem koren50_iracionalen : Irrational (Real.sqrt 50) ∧ ¬ ∃ (m : ℤ) (k : ℕ), Real.sqrt 50 = m / 10 ^ k := by
  have hi : Irrational (Real.sqrt 50) := by
    have h := irrational_sqrt_natCast_iff (n := 50)
    push_cast at h
    refine h.mpr ?_
    rintro ⟨r, hr⟩
    have : r ≤ 7 := by nlinarith
    interval_cases r <;> omega
  refine ⟨hi, ?_⟩
  rintro ⟨m, k, h⟩
  exact hi ⟨(m : ℚ) / 10 ^ k, by push_cast; exact h.symm⟩

/-- Razlaga 5, Premisli: 7,5² = 56,25 < 60, zato √60 > 7,5; »približno 7,7«: 7,7² = 59,29 < 60 < 60,0625 = 7,75²,
zato 7,7 < √60 < 7,75 in je √60 na eno decimalko 7,7.
trditev: MAT-OS-8/kvadratni-koren#koren60
besedilo: »$7{,}5^2 = 56{,}25$, kar je manj od $60$. Kvadrat s stranico $7{,}5$ je premajhen, zato je $\sqrt{60} > 7{,}5$ (približno $7{,}7$).« -/
theorem koren60 :
    ((75 : ℝ) / 10) ^ 2 = 5625 / 100 ∧ (75 : ℝ) / 10 < Real.sqrt 60 ∧ (77 : ℝ) / 10 < Real.sqrt 60 ∧
      Real.sqrt 60 < 775 / 100 := by
  refine ⟨by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Razlaga 6, Primer 2, Povzetek in Bolj natančno (delno korenjenje): za a, b ≥ 0 je √(a · b) = √a · √b
(dokaz iz lekcije: x = √a, y = √b, x · y ≥ 0 in (x · y)² = x² · y² = a · b).
trditev: MAT-OS-8/kvadratni-koren#koren-produkta
besedilo: »Pravilo je $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ za $a, b \ge 0$.« -/
theorem koren_produkta (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    Real.sqrt (a * b) = Real.sqrt a * Real.sqrt b := by
  rw [koren_def (a * b) _ (mul_nonneg ha hb) (mul_nonneg (Real.sqrt_nonneg a) (Real.sqrt_nonneg b))]
  calc (Real.sqrt a * Real.sqrt b) ^ 2 = Real.sqrt a ^ 2 * Real.sqrt b ^ 2 := by ring
    _ = a * b := by rw [Real.sq_sqrt ha, Real.sq_sqrt hb]

/-- Predpostavki `koren_produkta` se dajo izpolniti (a = 25, b = 2). -/
example := koren_produkta 25 2 (by norm_num) (by norm_num)

/-- Razlaga 6: kvadrat s ploščino 50 razrežemo v 5 × 5 = 25 manjših; vsak ima ploščino 50 : 25 = 2 in stranico √2 (edini s ≥ 0
s 25·s² = 50), stranica velikega je 5 takih: 5 · √2 = √50.
trditev: MAT-OS-8/kvadratni-koren#razrez-50
besedilo: »Rezervat s ploščino $50\,\text{km}^2$ razreži v mrežo $5 \times 5$ manjših kvadratov. Vsak ima ploščino $50 : 25 = 2$, torej stranico $\sqrt{2}$. Stranica velikega kvadrata je sestavljena iz $5$ takih stranic:« -/
theorem razrez_50 : (5 : ℝ) * 5 = 25 ∧ (50 : ℝ) / 25 = 2 ∧ (∀ s : ℝ, 0 ≤ s → (25 * s ^ 2 = 50 ↔ s = Real.sqrt 2)) ∧
    Real.sqrt 2 + Real.sqrt 2 + Real.sqrt 2 + Real.sqrt 2 + Real.sqrt 2 = Real.sqrt 50 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨by norm_num, by norm_num, fun s hs => ⟨fun h => ?_, fun h => by rw [h, h2]; norm_num⟩, ?_⟩
  · exact (kor 2 s hs (by linarith)).symm
  · exact (kor 50 _ (by positivity) (by linear_combination 25 * h2)).symm
/-- Predpostavka trditve `razrez_50` se da izpolniti (s = √2). -/
example := razrez_50.2.2.1 (Real.sqrt 2) (Real.sqrt_nonneg 2)

/-- Razlaga 6: 50 : 25 = 2 in √50 = √(25 · 2) = √25 · √2 = 5√2.
trditev: MAT-OS-8/kvadratni-koren#koren50
besedilo: »\sqrt{50} = \sqrt{25 \cdot 2} = \sqrt{25} \cdot \sqrt{2} = 5\sqrt{2}« -/
theorem koren50 : (50 : ℝ) / 25 = 2 ∧ Real.sqrt 50 = 5 * Real.sqrt 2 := by
  refine ⟨by norm_num, ?_⟩
  calc Real.sqrt 50 = Real.sqrt (25 * 2) := by norm_num
    _ = Real.sqrt 25 * Real.sqrt 2 := koren_produkta 25 2 (by norm_num) (by norm_num)
    _ = 5 * Real.sqrt 2 := by
        rw [(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 5)).mpr (by norm_num)]

/-- Razlaga 6 in Povzetek: za vsoto pravilo ne velja: √(9 + 16) = √25 = 5, √9 + √16 = 3 + 4 = 7.
trditev: MAT-OS-8/kvadratni-koren#koren-vsote
besedilo: »Za vsoto takega pravila ni: $\sqrt{9 + 16} = \sqrt{25} = 5$, $\sqrt{9} + \sqrt{16}$ pa je $7$.« -/
theorem koren_vsote :
    Real.sqrt (9 + 16) = 5 ∧ Real.sqrt 9 + Real.sqrt 16 = 7 ∧ Real.sqrt (9 + 16) ≠ Real.sqrt 9 + Real.sqrt 16 := by
  have h1 : Real.sqrt (9 + 16) = 5 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  have h2 : Real.sqrt 9 = 3 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  have h3 : Real.sqrt 16 = 4 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  refine ⟨h1, by rw [h2, h3]; norm_num, by rw [h1, h2, h3]; norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1 (park, 2500 m²): 2500 = 25 · 100, √2500 = 5 · 10 = 50; preizkus 50 · 50 = 2500.
trditev: MAT-OS-8/kvadratni-koren#primer1
besedilo: »$2500 = 25 \cdot 100$. Zato je $\sqrt{2500} = 5 \cdot 10 = 50$. 2. Preverimo s kvadriranjem: $50 \cdot 50 = 2500$.« -/
theorem primer1 : (2500 : ℝ) = 25 * 100 ∧ Real.sqrt 2500 = 50 ∧ (50 : ℝ) * 50 = 2500 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  calc Real.sqrt 2500 = Real.sqrt (25 * 100) := by norm_num
    _ = Real.sqrt 25 * Real.sqrt 100 := koren_produkta 25 100 (by norm_num) (by norm_num)
    _ = 5 * 10 := by
        rw [(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 5)).mpr (by norm_num),
          (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 10)).mpr (by norm_num)]
    _ = 50 := by norm_num

/-- Primer 1, korak 1: 2500 = 25 · 100, zato je √2500 = √25 · √100 = 5 · 10 = 50.
trditev: MAT-OS-8/kvadratni-koren#primer1-razstavimo
besedilo: »Razstavimo na popolna kvadrata: $2500 = 25 \cdot 100$. Zato je $\sqrt{2500} = 5 \cdot 10 = 50$.« -/
theorem primer1_razstavimo : (2500 : ℝ) = 25 * 100 ∧ Real.sqrt 2500 = Real.sqrt 25 * Real.sqrt 100 ∧
    Real.sqrt 25 * Real.sqrt 100 = 5 * 10 ∧ Real.sqrt 2500 = 50 := by
  have a : Real.sqrt 25 = 5 := kor _ _ (by norm_num) (by norm_num)
  have b : Real.sqrt 100 = 10 := kor _ _ (by norm_num) (by norm_num)
  exact ⟨by norm_num, by rw [a, b, primer1.2.1]; norm_num, by rw [a, b], primer1.2.1⟩

/-- Primer 1, korak 2: 50 · 50 = 2500, in 50 je edina pozitivna stranica s to ploščino.
trditev: MAT-OS-8/kvadratni-koren#primer1-preverimo
besedilo: »Preverimo s kvadriranjem: $50 \cdot 50 = 2500$. ✓« -/
theorem primer1_preverimo : (50 : ℝ) * 50 = 2500 ∧ ∀ a : ℝ, 0 < a → (a * a = 2500 ↔ a = 50) := by
  refine ⟨by norm_num, fun a ha => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩
  rw [← primer1.2.1]; exact (kor _ _ ha.le (by rw [sq, h])).symm
/-- Predpostavka trditve `primer1_preverimo` se da izpolniti (a = 50). -/
example := primer1_preverimo.2 50 (by norm_num)

/-- Primer 2, obrazec: za a, b ≥ 0 je √(a · b) = √a · √b; brez pogoja √a · √b ne bi bil definiran.
trditev: MAT-OS-8/kvadratni-koren#koren-produkta-obrazec
besedilo: »$\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ za $a, b \ge 0$« -/
theorem koren_produkta_obrazec : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.sqrt (a * b) = Real.sqrt a * Real.sqrt b := koren_produkta
/-- Predpostavki trditve `koren_produkta_obrazec` se dasta izpolniti (a = 36, b = 2). -/
example := koren_produkta_obrazec 36 2 (by norm_num) (by norm_num)

/-- Primer 2, korak 1: popolni kvadrati, večji od 1, ki delijo 72, so natanko 4, 9 in 36 (k = 2, 3, 6);
največji je 36.
trditev: MAT-OS-8/kvadratni-koren#primer2-kvadrati
besedilo: »Popolni kvadrati, večji od $1$, ki delijo $72$, so $4$, $9$ in $36$.« -/
theorem primer2_kvadrati (k : ℕ) : (1 < k ^ 2 ∧ k ^ 2 ∣ 72) ↔ k = 2 ∨ k = 3 ∨ k = 6 := by
  constructor
  · rintro ⟨h1, h2⟩
    have hle : k ^ 2 ≤ 72 := Nat.le_of_dvd (by norm_num) h2
    have : k ≤ 8 := by nlinarith
    interval_cases k <;> simp_all
  · rintro (rfl | rfl | rfl) <;> norm_num

/-- Primer 2 (delno korenjenje √72): √72 = √36 · √2 = 6√2 (72 = 36 · 2); preizkus 6² · 2 = 36 · 2 = 72.
trditev: MAT-OS-8/kvadratni-koren#primer2
besedilo: »Preverimo s kvadriranjem: $6^2 \cdot 2 = 36 \cdot 2 = 72$. ✓ 5. Odgovor: $\sqrt{72} = 6\sqrt{2}$.« -/
theorem primer2 : Real.sqrt 72 = 6 * Real.sqrt 2 ∧ (6 : ℝ) ^ 2 * 2 = 36 * 2 ∧ (36 : ℝ) * 2 = 72 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc Real.sqrt 72 = Real.sqrt (36 * 2) := by norm_num
    _ = Real.sqrt 36 * Real.sqrt 2 := koren_produkta 36 2 (by norm_num) (by norm_num)
    _ = 6 * Real.sqrt 2 := by
        rw [(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 6)).mpr (by norm_num)]

/-- Primer 2: pod korenom ostane 2, ki nima več popolnega kvadrata, večjega od 1, za faktor.
pomozno – lekcija ne trdi izrecno, da 2 nima kvadratnega faktorja (pove le »Iščemo«) -/
theorem primer2_dokoncano (k : ℕ) (hk : 1 < k ^ 2) : ¬ k ^ 2 ∣ 2 := by
  intro h
  have := Nat.le_of_dvd (by norm_num) h
  have : k ≤ 1 := by nlinarith
  interval_cases k <;> omega

/-- Predpostavka `primer2_dokoncano` se da izpolniti (k = 2). -/
example : 1 < (2 : ℕ) ^ 2 := by norm_num

/-- Primer 2, korak 2: 72 = 36 · 2, zato √72 = √36 · √2.
trditev: MAT-OS-8/kvadratni-koren#primer2-razbijemo
besedilo: »Razbijemo koren na dva korena: $\sqrt{72} = \sqrt{36} \cdot \sqrt{2}$.« -/
theorem primer2_razbijemo : (72 : ℝ) = 36 * 2 ∧ Real.sqrt 72 = Real.sqrt 36 * Real.sqrt 2 :=
  ⟨by norm_num, by rw [← koren_produkta 36 2 (by norm_num) (by norm_num)]; norm_num⟩

/-- Primer 2, korak 3: √36 = 6 (36 je popolni kvadrat), zato √72 = 6√2.
trditev: MAT-OS-8/kvadratni-koren#primer2-korenimo
besedilo: »Popolni kvadrat korenimo: $\sqrt{36} = 6$, zato je $\sqrt{72} = 6\sqrt{2}$.« -/
theorem primer2_korenimo : (36 : ℝ) = 6 ^ 2 ∧ Real.sqrt 36 = 6 ∧ Real.sqrt 72 = 6 * Real.sqrt 2 :=
  ⟨by norm_num, kor _ _ (by norm_num) (by norm_num), primer2.1⟩

/-- Primer 2, korak 4: (6√2)² = 6² · 2 = 36 · 2 = 72.
trditev: MAT-OS-8/kvadratni-koren#primer2-preverimo
besedilo: »Preverimo s kvadriranjem: $6^2 \cdot 2 = 36 \cdot 2 = 72$. ✓« -/
theorem primer2_preverimo : (6 * Real.sqrt 2) ^ 2 = 6 ^ 2 * 2 ∧ (6 : ℝ) ^ 2 * 2 = 36 * 2 ∧ (36 : ℝ) * 2 = 72 :=
  ⟨by rw [mul_pow, Real.sq_sqrt (by norm_num)], by norm_num, by norm_num⟩

/-- Primer 2, odgovor: √72 = 6√2; med zapisi √72 = b√c z naravnima b, c, kjer c nima kvadratnega faktorja, je to edini.
trditev: MAT-OS-8/kvadratni-koren#primer2-odgovor
besedilo: »Odgovor: $\sqrt{72} = 6\sqrt{2}$.« -/
theorem primer2_odgovor : Real.sqrt 72 = 6 * Real.sqrt 2 ∧ ∀ b c : ℕ, Real.sqrt 72 = b * Real.sqrt c →
    (∀ k : ℕ, 1 < k ^ 2 → ¬ k ^ 2 ∣ c) → b = 6 ∧ c = 2 := by
  refine ⟨primer2.1, fun b c h hc => ?_⟩
  have e : (b : ℝ) ^ 2 * c = 72 := by
    have := congrArg (· ^ 2) h
    simp only [mul_pow, Real.sq_sqrt (Nat.cast_nonneg c), Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 72)] at this
    exact this.symm
  have e' : b ^ 2 * c = 72 := by exact_mod_cast e
  have hb : b ≤ 8 := by
    by_contra hb
    have h1 : 9 ≤ b := by omega
    have h2 : 0 < c := Nat.pos_of_ne_zero fun h0 => by simp [h0] at e'
    nlinarith
  interval_cases b
  · omega
  · exact absurd ⟨2, by omega⟩ (hc 6 (by norm_num))
  · exact absurd ⟨2, by omega⟩ (hc 3 (by norm_num))
  · exact absurd ⟨2, by omega⟩ (hc 2 (by norm_num))
  · omega
  · omega
  · exact ⟨rfl, by omega⟩
  · omega
  · omega
/-- Predpostavki trditve `primer2_odgovor` se dasta izpolniti (b = 6, c = 2). -/
example := primer2_odgovor.2 6 2 (by push_cast; exact primer2.1) primer2_dokoncano

/-- Primer 2: z manjšim kvadratom √72 = 2√18; to ni napačno (2√18 = 6√2), a 18 = 9 · 2 ima še faktor 9.
trditev: MAT-OS-8/kvadratni-koren#primer2-nedokoncano
besedilo: »Z manjšim kvadratom bi dobil $\sqrt{72} = 2\sqrt{18}$. To ni napačno, a ni dokončano: $18$ ima še faktor $9$.« -/
theorem primer2_nedokoncano :
    Real.sqrt 72 = 2 * Real.sqrt 18 ∧ 2 * Real.sqrt 18 = 6 * Real.sqrt 2 ∧ (9 : ℕ) ∣ 18 := by
  have h18 : Real.sqrt 18 = 3 * Real.sqrt 2 := by
    calc Real.sqrt 18 = Real.sqrt (9 * 2) := by norm_num
      _ = Real.sqrt 9 * Real.sqrt 2 := koren_produkta 9 2 (by norm_num) (by norm_num)
      _ = 3 * Real.sqrt 2 := by
          rw [(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 3)).mpr (by norm_num)]
  refine ⟨?_, by rw [h18]; ring, by norm_num⟩
  calc Real.sqrt 72 = Real.sqrt (4 * 18) := by norm_num
    _ = Real.sqrt 4 * Real.sqrt 18 := koren_produkta 4 18 (by norm_num) (by norm_num)
    _ = 2 * Real.sqrt 18 := by
        rw [(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 2)).mpr (by norm_num)]

/-- Primera 3 in 4, obrazec: stranica a > 0 kvadrata s ploščino S = a² je √S; če je n² < S < (n + 1)², je n < √S < n + 1.
trditev: MAT-OS-8/kvadratni-koren#stranica-ocena
besedilo: »$a = \sqrt{S}$; če je $n^2 < S < (n+1)^2$, je $n < \sqrt{S} < n+1$« -/
theorem stranica_ocena (a S : ℝ) (n : ℕ) (ha : 0 < a) (hS : a ^ 2 = S) :
    a = Real.sqrt S ∧ ((n : ℝ) ^ 2 < S → S < ((n : ℝ) + 1) ^ 2 → n < Real.sqrt S ∧ Real.sqrt S < n + 1) :=
  ⟨(kor S a ha.le hS).symm, ocena n S⟩
/-- Predpostavke trditve `stranica_ocena` se dajo izpolniti (S = 50, n = 7, a = √50). -/
example := (stranica_ocena (Real.sqrt 50) 50 7 (by positivity) (Real.sq_sqrt (by norm_num))).2 (by norm_num) (by norm_num)

/-- Primer 3, obrazec: obseg kvadrata z oglišči 0, a, a + ai, ai (vsota dolžin štirih stranic) je 4a.
trditev: MAT-OS-8/kvadratni-koren#obseg-kvadrata
besedilo: »Obseg kvadrata: $o = 4a$« -/
theorem obseg_kvadrata (a : ℝ) (ha : 0 ≤ a) :
    dist (0 : ℂ) a + dist (a : ℂ) (a + a * Complex.I) + dist (a + a * Complex.I) (a * Complex.I) +
      dist (a * Complex.I) 0 = 4 * a := by
  simp only [dist_eq_norm, zero_sub, sub_zero, sub_add_cancel_left, add_sub_cancel_right, norm_neg, norm_mul,
    Complex.norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg ha]
  ring
/-- Predpostavka trditve `obseg_kvadrata` se da izpolniti (stranica 7). -/
example := obseg_kvadrata 7 (by norm_num)

/-- Primer 3, korak 1: 7² = 49 < 50 < 64 = 8², zato za stranico a > 0 z a² = 50 velja 7 < a < 8.
trditev: MAT-OS-8/kvadratni-koren#primer3-sosednja
besedilo: »Sosednja popolna kvadrata sta $7^2 = 49$ in $8^2 = 64$. Ker je $49 < 50 < 64$, je $7 < a < 8$.« -/
theorem primer3_sosednja (a : ℝ) (ha : 0 < a) (h : a ^ 2 = 50) : (7 : ℝ) ^ 2 = 49 ∧ (8 : ℝ) ^ 2 = 64 ∧ (49 : ℝ) < 50 ∧
    (50 : ℝ) < 64 ∧ 7 < a ∧ a < 8 := by
  rw [(stranica_ocena a 50 7 ha h).1]
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, koren50_ocena.2.2.1, koren50_ocena.2.2.2.1⟩
/-- Predpostavki trditve `primer3_sosednja` se dasta izpolniti (a = √50). -/
example := primer3_sosednja (Real.sqrt 50) (by positivity) (Real.sq_sqrt (by norm_num))

/-- Primer 3, korak 2: 7,1² = 50,41 > 50, zato 7 < a < 7,1.
trditev: MAT-OS-8/kvadratni-koren#primer3-poskus
besedilo: »$50$ je zelo blizu $49$, zato poskusimo $7{,}1$: $7{,}1^2 = 50{,}41$, kar je več od $50$. Torej je $7 < a < 7{,}1$.« -/
theorem primer3_poskus (a : ℝ) (ha : 0 < a) (h : a ^ 2 = 50) : (7.1 : ℝ) ^ 2 = 50.41 ∧ (50.41 : ℝ) > 50 ∧ 7 < a ∧ a < 7.1 := by
  refine ⟨by norm_num, by norm_num, (primer3_sosednja a ha h).2.2.2.2.1, ?_⟩
  rw [(stranica_ocena a 50 7 ha h).1]; exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
/-- Predpostavki trditve `primer3_poskus` se dasta izpolniti (a = √50). -/
example := primer3_poskus (Real.sqrt 50) (by positivity) (Real.sq_sqrt (by norm_num))

/-- Primer 3 (rezervat 50 km²), korak 3: 7,05² = 49,7025 < 50, zato 7,05 < √50 < 7,1 in je √50 ≈ 7,1.
trditev: MAT-OS-8/kvadratni-koren#primer3-zaokrozitev
besedilo: »$7{,}05^2 = 49{,}7025$, kar je manj od $50$. Stranica je daljša od $7{,}05$, zato je $a \approx 7{,}1\,\text{km}$.« -/
theorem primer3_zaokrozitev :
    ((705 : ℝ) / 100) ^ 2 = 497025 / 10000 ∧ (705 : ℝ) / 100 < Real.sqrt 50 ∧ Real.sqrt 50 < 71 / 10 :=
  ⟨by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Primer 3, korak 4: 4 · 7,05 = 28,2 in 4 · 7,1 = 28,4, zato je obseg 4√50 med 28,2 in 28,4 (približno 28).
trditev: MAT-OS-8/kvadratni-koren#primer3-obseg
besedilo: »Obseg je med $4 \cdot 7{,}05 = 28{,}2$ in $4 \cdot 7{,}1 = 28{,}4$ kilometra.« -/
theorem primer3_obseg :
    (4 : ℝ) * (705 / 100) = 282 / 10 ∧ (4 : ℝ) * (71 / 10) = 284 / 10 ∧
      (282 : ℝ) / 10 < 4 * Real.sqrt 50 ∧ 4 * Real.sqrt 50 < 284 / 10 := by
  obtain ⟨-, h1, h2⟩ := primer3_zaokrozitev
  refine ⟨by norm_num, by norm_num, by linarith, by linarith⟩

/-- Primer 4, korak 1: 17² = 289 < 300 < 324 = 18², zato 17 < a < 18, bližje 17.
trditev: MAT-OS-8/kvadratni-koren#primer4-sosednja
besedilo: »$17^2 = 289$ in $18^2 = 324$. Ker je $289 < 300 < 324$, je $17 < a < 18$, bližje $17$.« -/
theorem primer4_sosednja (a : ℝ) (ha : 0 < a) (h : a ^ 2 = 300) : (17 : ℝ) ^ 2 = 289 ∧ (18 : ℝ) ^ 2 = 324 ∧
    (289 : ℝ) < 300 ∧ (300 : ℝ) < 324 ∧ (17 < a ∧ a < 18) ∧ |a - 17| < |a - 18| := by
  have e := (stranica_ocena a 300 17 ha h).1
  have h1 : 17 < a := by rw [e]; exact (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have h2 : a < 17.35 := by rw [e]; exact (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ⟨h1, by linarith⟩, ?_⟩
  rw [abs_of_pos (by linarith), abs_of_neg (by linarith)]; linarith
/-- Predpostavki trditve `primer4_sosednja` se dasta izpolniti (a = √300). -/
example := primer4_sosednja (Real.sqrt 300) (by positivity) (Real.sq_sqrt (by norm_num))

/-- Primer 4 (počivališče 300 m²): 17² = 289 < 300 < 324 = 18²; 17,3² = 299,29 < 300 < 302,76 = 17,4² in
17,35² = 301,0225 > 300, zato 17,3 < √300 < 17,35 (bližje 17 kot 18) in √300 ≈ 17,3.
trditev: MAT-OS-8/kvadratni-koren#primer4
besedilo: »$17{,}3^2 = 299{,}29 < 300$ in $17{,}4^2 = 302{,}76 > 300$, zato je $17{,}3 < a < 17{,}4$. Ker je $17{,}35^2 = 301{,}0225 > 300$, je $a$ manjši od $17{,}35$, torej $a \approx 17{,}3\,\text{m}$.« -/
theorem primer4 :
    (17 : ℝ) ^ 2 = 289 ∧ (18 : ℝ) ^ 2 = 324 ∧ ((173 : ℝ) / 10) ^ 2 = 29929 / 100 ∧
      ((174 : ℝ) / 10) ^ 2 = 30276 / 100 ∧ ((1735 : ℝ) / 100) ^ 2 = 3010225 / 10000 ∧
      (17 : ℝ) < Real.sqrt 300 ∧ Real.sqrt 300 < 18 ∧ Real.sqrt 300 - 17 < 18 - Real.sqrt 300 ∧
      (173 : ℝ) / 10 < Real.sqrt 300 ∧ Real.sqrt 300 < 174 / 10 ∧ Real.sqrt 300 < 1735 / 100 := by
  have h1 : (173 : ℝ) / 10 < Real.sqrt 300 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have h2 : Real.sqrt 300 < 1735 / 100 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by linarith, by linarith,
    by linarith, h1, by linarith, h2⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: √36 = 6 in ne 18 (36 : 2).
trditev: MAT-OS-8/kvadratni-koren#koren36
besedilo: »$\sqrt{36}$ ni $18$. Iščeš število, ki **samo s seboj** pomnoženo da $36$: to je $6$.« -/
theorem koren36 : Real.sqrt 36 = 6 ∧ Real.sqrt 36 ≠ 36 / 2 := by
  have h : Real.sqrt 36 = 6 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  exact ⟨h, by rw [h]; norm_num⟩

/-- Pogoste napake in Preveri se 3: če se ploščina S ≥ 0 poveča 4-krat, se stranica poveča 2-krat:
√(4S) = 2√S.
trditev: MAT-OS-8/kvadratni-koren#stirikrat-ploscina
besedilo: »če se ploščina poveča $4$-krat, se stranica ne poveča $4$-krat, ampak $2$-krat.« -/
theorem stirikrat_ploscina (S : ℝ) (hS : 0 ≤ S) : Real.sqrt (4 * S) = 2 * Real.sqrt S := by
  rw [koren_produkta 4 S (by norm_num) hS,
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 2)).mpr (by norm_num)]

/-- Predpostavka `stirikrat_ploscina` se da izpolniti (S = 25). -/
example := stirikrat_ploscina 25 (by norm_num)

/-- Pogoste napake in Preveri se 4: √(36 + 64) = √100 = 10, ne 6 + 8 = 14 (14² = 196 ≠ 100).
trditev: MAT-OS-8/kvadratni-koren#koren-36-64
besedilo: »$\sqrt{36 + 64}$ ni $6 + 8$. Pravilo $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ velja za produkt, ne za vsoto. Najprej seštej: $\sqrt{100} = 10$.« -/
theorem koren_36_64 :
    Real.sqrt (36 + 64) = 10 ∧ Real.sqrt 36 + Real.sqrt 64 = 14 ∧ (14 : ℝ) ^ 2 = 196 ∧
      Real.sqrt (36 + 64) ≠ Real.sqrt 36 + Real.sqrt 64 := by
  have h1 : Real.sqrt (36 + 64) = 10 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  have h2 : Real.sqrt 36 = 6 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  have h3 : Real.sqrt 64 = 8 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)
  refine ⟨h1, by rw [h2, h3]; norm_num, by norm_num, by rw [h1, h2, h3]; norm_num⟩

/-- Pogoste napake: 0,07² = 0,0049, zato √0,49 ni 0,07; koren, ki se izide, ima pol toliko decimalk: 0,7 eno, 0,49 dve.
trditev: MAT-OS-8/kvadratni-koren#napaka-decimalke
besedilo: »$\sqrt{0{,}49}$ ni $0{,}07$, ker je $0{,}07^2 = 0{,}0049$. Če se koren izide, ima pol toliko decimalk kot korenjenec: $0{,}7$.« -/
theorem napaka_decimalke : Real.sqrt 0.49 ≠ 0.07 ∧ (0.07 : ℝ) ^ 2 = 0.0049 ∧ Real.sqrt 0.49 = 0.7 ∧
    Decimalk 0.7 1 ∧ Decimalk 0.49 2 ∧ ∀ (a : ℝ) (k n : ℕ), 0 ≤ a → Decimalk (Real.sqrt a) k → Decimalk a n → n = 2 * k :=
  ⟨by rw [pol_decimalk.1]; norm_num, by norm_num, pol_decimalk.1, ⟨7, by norm_num, by norm_num⟩,
    ⟨49, by norm_num, by norm_num⟩, pol_decimalk.2⟩
/-- Predpostavke trditve `napaka_decimalke` se dajo izpolniti (√0,49 = 0,7). -/
example := napaka_decimalke.2.2.2.2.2 0.49 1 2 (by norm_num) ⟨7, by norm_num, by rw [pol_decimalk.1]; norm_num⟩
  ⟨49, by norm_num, by norm_num⟩

/-- Pogoste napake: √48 = 2√12 še ni končni zapis, ker je 12 = 4 · 3; √48 = √(16 · 3) = 4√3, in pod korenom
ostane 3 brez popolnega kvadrata, večjega od 1.
trditev: MAT-OS-8/kvadratni-koren#koren48
besedilo: »$\sqrt{48} = 2\sqrt{12}$ še ni končni zapis, ker je $12 = 4 \cdot 3$. Takoj izlušči največji popolni kvadrat: $\sqrt{48} = \sqrt{16 \cdot 3} = 4\sqrt{3}$.« -/
theorem koren48 :
    Real.sqrt 48 = 2 * Real.sqrt 12 ∧ (12 : ℕ) = 4 * 3 ∧ Real.sqrt 48 = 4 * Real.sqrt 3 ∧
      ∀ k : ℕ, 1 < k ^ 2 → ¬ k ^ 2 ∣ 3 := by
  refine ⟨?_, by norm_num, ?_, ?_⟩
  · calc Real.sqrt 48 = Real.sqrt (4 * 12) := by norm_num
      _ = Real.sqrt 4 * Real.sqrt 12 := koren_produkta 4 12 (by norm_num) (by norm_num)
      _ = 2 * Real.sqrt 12 := by
          rw [(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 2)).mpr (by norm_num)]
  · calc Real.sqrt 48 = Real.sqrt (16 * 3) := by norm_num
      _ = Real.sqrt 16 * Real.sqrt 3 := koren_produkta 16 3 (by norm_num) (by norm_num)
      _ = 4 * Real.sqrt 3 := by
          rw [(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num : (0 : ℝ) < 4)).mpr (by norm_num)]
  · intro k hk h
    have := Nat.le_of_dvd (by norm_num) h
    have : k ≤ 1 := by nlinarith
    interval_cases k <;> omega
/-- Predpostavke trditve `koren48` se dajo izpolniti. -/
example := koren48.2.2.2 2 (by norm_num)

/-- Pogoste napake: √16 = 4, ne −4; √−16 ne obstaja, ker ni realnega b z b² = −16 (kvadrat ni nikoli negativen).
trditev: MAT-OS-8/kvadratni-koren#napaka-znak
besedilo: »$\sqrt{16} = 4$, ne $\pm 4$. $\sqrt{-16}$ pa ne obstaja, ker noben kvadrat ni negativen.« -/
theorem napaka_znak : Real.sqrt 16 = 4 ∧ Real.sqrt 16 ≠ -4 ∧ (¬ ∃ b : ℝ, b ^ 2 = -16) ∧ ∀ b : ℝ, ¬ b ^ 2 < 0 :=
  ⟨koren16.1, koren16.2.2.1, ni_korena_negativnega (-16) (by norm_num), fun b => not_lt.2 (sq_nonneg b)⟩

/-- Povzetek: popolni kvadrati 1², 2², …, 15² = 225 imajo naravne korene 1, 2, …, 15.
trditev: MAT-OS-8/kvadratni-koren#povzetek-kvadrati
besedilo: »Popolni kvadrati do $15^2 = 225$ imajo naravne korene« -/
theorem povzetek_kvadrati : (15 : ℕ) ^ 2 = 225 ∧ ∀ k ∈ Finset.Icc 1 15, Real.sqrt ((k ^ 2 : ℕ) : ℝ) = (k : ℕ) :=
  ⟨by norm_num, fun k _ => by push_cast; exact koren_kvadrata k (Nat.cast_nonneg k)⟩
/-- Predpostavka trditve `povzetek_kvadrati` se da izpolniti (k = 15). -/
example := povzetek_kvadrati.2 15 (by decide)

/-- Povzetek: za a < 0 ni realnega b z b² = a; √16 = 4, ne −4.
trditev: MAT-OS-8/kvadratni-koren#povzetek-negativni
besedilo: »Koren negativnega števila ne obstaja. $\sqrt{16} = 4$, ne $\pm 4$.« -/
theorem povzetek_negativni : (∀ a : ℝ, a < 0 → ¬ ∃ b : ℝ, b ^ 2 = a) ∧ Real.sqrt 16 = 4 ∧ Real.sqrt 16 ≠ -4 :=
  ⟨ni_korena_negativnega, koren16.1, koren16.2.2.1⟩
/-- Predpostavka trditve `povzetek_negativni` se da izpolniti (a = −9). -/
example := povzetek_negativni.1 (-9) (by norm_num)

/-- Povzetek: ocena korena med n in n + 1 in isto z decimalnimi poskusi u, v ≥ 0: iz u² < a < v² sledi u < √a < v.
trditev: MAT-OS-8/kvadratni-koren#povzetek-ocena
besedilo: »Ocena brez računala: če je $n^2 < a < (n+1)^2$, je $n < \sqrt{a} < n+1$. Decimalke poiščeš s kvadriranjem poskusov.« -/
theorem povzetek_ocena (a : ℝ) : (∀ n : ℕ, (n : ℝ) ^ 2 < a → a < ((n : ℝ) + 1) ^ 2 → n < Real.sqrt a ∧ Real.sqrt a < n + 1) ∧
    ∀ u v : ℝ, 0 ≤ u → 0 ≤ v → u ^ 2 < a → a < v ^ 2 → u < Real.sqrt a ∧ Real.sqrt a < v :=
  ⟨fun n => ocena n a, fun u _ hu hv h1 h2 => ⟨(Real.lt_sqrt hu).2 h1, (Real.sqrt_lt ((sq_nonneg u).trans h1.le) hv).2 h2⟩⟩
/-- Predpostavke trditve `povzetek_ocena` se dajo izpolniti (a = 50, poskusa 7 in 7,1). -/
example := (povzetek_ocena 50).2 7 7.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: √(a · b) = √a · √b za a, b ≥ 0 (pogoj pove razlaga); 36 je največji popolni kvadrat, ki deli 72, zato
√72 = 6√2.
trditev: MAT-OS-8/kvadratni-koren#povzetek-delno
besedilo: »Delno korenjenje: $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$; izlušči največji popolni kvadrat, npr. $\sqrt{72} = 6\sqrt{2}$.« -/
theorem povzetek_delno : (∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.sqrt (a * b) = Real.sqrt a * Real.sqrt b) ∧
    (6 ^ 2 ∣ 72 ∧ ∀ k : ℕ, k ^ 2 ∣ 72 → k ^ 2 ≤ 6 ^ 2) ∧ Real.sqrt 72 = 6 * Real.sqrt 2 := by
  refine ⟨koren_produkta, ⟨by norm_num, fun k hk => ?_⟩, primer2.1⟩
  by_cases h : 1 < k ^ 2
  · rcases (primer2_kvadrati k).1 ⟨h, hk⟩ with rfl | rfl | rfl <;> norm_num
  · omega
/-- Predpostavke trditve `povzetek_delno` se dajo izpolniti (36 · 2). -/
example : Real.sqrt (36 * 2) = Real.sqrt 36 * Real.sqrt 2 ∧ 3 ^ 2 ≤ 6 ^ 2 :=
  ⟨povzetek_delno.1 36 2 (by norm_num) (by norm_num), povzetek_delno.2.1.2 3 (by norm_num)⟩

/-- Povzetek: √(9 + 16) = 5, vsota √9 + √16 pa je 7; pravilo √(a + b) = √a + √b torej ne velja za vse a, b ≥ 0.
trditev: MAT-OS-8/kvadratni-koren#povzetek-vsota
besedilo: »Za vsoto pravilo ne velja: $\sqrt{9 + 16} = 5$, ne $7$.« -/
theorem povzetek_vsota : Real.sqrt (9 + 16) = 5 ∧ Real.sqrt (9 + 16) ≠ 7 ∧ Real.sqrt 9 + Real.sqrt 16 = 7 ∧
    ¬ ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.sqrt (a + b) = Real.sqrt a + Real.sqrt b :=
  ⟨koren_vsote.1, by rw [koren_vsote.1]; norm_num, koren_vsote.2.1,
    fun h => koren_vsote.2.2 (h 9 16 (by norm_num) (by norm_num))⟩

/-! ## Drugače -/

/-- Z analogijo: kvadriranje in korenjenje se razveljavita (√(7²) = 7, (√49)² = 49), tako kot odštevanje
razveljavi seštevanje ((x + a) − a = x).
trditev: MAT-OS-8/kvadratni-koren#tja-in-nazaj
besedilo: »Korenjenje je vožnja nazaj: iz $49$ se vrneš v $7$. Tako tudi odštevanje razveljavi seštevanje.« -/
theorem tja_in_nazaj (x a : ℝ) : Real.sqrt (7 ^ 2) = 7 ∧ Real.sqrt 49 ^ 2 = 49 ∧ x + a - a = x :=
  ⟨Real.sqrt_sq (by norm_num), Real.sq_sqrt (by norm_num), by ring⟩

/-- Z analogijo (više–niže): 7² = 49 < 50 (više), 8² = 64 > 50 (niže), 7,1² = 50,41 > 50 (niže).
trditev: MAT-OS-8/kvadratni-koren#vise-nize
besedilo: »Rečeš »$7$?« in odgovori: »Više, $7^2 = 49$ je premalo.« Rečeš »$8$?«: »Niže, $64$ je preveč.« Nato poskusiš $7{,}1$: »Niže, $50{,}41$ je preveč.«« -/
theorem vise_nize : (7 : ℝ) ^ 2 = 49 ∧ (49 : ℝ) < 50 ∧ (8 : ℝ) ^ 2 = 64 ∧ (50 : ℝ) < 64 ∧
    ((71 : ℝ) / 10) ^ 2 = 5041 / 100 ∧ (50 : ℝ) < 5041 / 100 := by norm_num

/-- Iz vsakdanjega življenja: terasa 64 m² ima stranico √64 = 8.
trditev: MAT-OS-8/kvadratni-koren#terasa
besedilo: »Iščeš $\sqrt{64} = 8\,\text{m}$.« -/
theorem terasa : Real.sqrt 64 = 8 := (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num)

/-- Iz vsakdanjega življenja (vrt 200 m²): 14² = 196 < 200 < 225 = 15², zato 14 < √200 < 15 in je obseg
4√200 več kot 4 · 14 = 56.
trditev: MAT-OS-8/kvadratni-koren#vrt
besedilo: »$14^2 = 196$ in $15^2 = 225$, zato je stranica malo čez $14\,\text{m}$. To zadošča, da veš, koliko ograje kupiti: obseg je nekaj več kot $4 \cdot 14 = 56\,\text{m}$.« -/
theorem vrt :
    (14 : ℝ) ^ 2 = 196 ∧ (15 : ℝ) ^ 2 = 225 ∧ (14 : ℝ) < Real.sqrt 200 ∧ Real.sqrt 200 < 15 ∧
      (4 : ℝ) * 14 = 56 ∧ (56 : ℝ) < 4 * Real.sqrt 200 := by
  have h : (14 : ℝ) < Real.sqrt 200 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  exact ⟨by norm_num, by norm_num, h, (Real.sqrt_lt' (by norm_num)).mpr (by norm_num), by norm_num,
    by linarith⟩

/-- Iz vsakdanjega življenja: ko se ploščina S ≥ 0 podvoji, se stranica poveča √2-krat (√(2S) = √2 · √S), in
√2 ≈ 1,4: 1,4² = 1,96 < 2 < 2,1025 = 1,45², zato 1,4 < √2 < 1,45.
trditev: MAT-OS-8/kvadratni-koren#podvojena-greda
besedilo: »Stranica se poveča le približno $1{,}4$-krat, ker je $1{,}4^2 = 1{,}96$, kar je skoraj $2$.« -/
theorem podvojena_greda (S : ℝ) (hS : 0 ≤ S) :
    Real.sqrt (2 * S) = Real.sqrt 2 * Real.sqrt S ∧ ((14 : ℝ) / 10) ^ 2 = 196 / 100 ∧
      (14 : ℝ) / 10 < Real.sqrt 2 ∧ Real.sqrt 2 < 145 / 100 :=
  ⟨koren_produkta 2 S (by norm_num) hS, by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Predpostavka `podvojena_greda` se da izpolniti (S = 25). -/
example := podvojena_greda 25 (by norm_num)

/-- Korak za korakom (√180), korak 1: prafaktorji 180 so 2, 2, 3, 3, 5 in 180 = 2² · 3² · 5.
trditev: MAT-OS-8/kvadratni-koren#razcep180
besedilo: »$180 = 2 \cdot 2 \cdot 3 \cdot 3 \cdot 5 = 2^2 \cdot 3^2 \cdot 5$« -/
theorem razcep180 : Nat.primeFactorsList 180 = [2, 2, 3, 3, 5] ∧ 180 = 2 ^ 2 * 3 ^ 2 * 5 := by
  constructor
  · simp
  · norm_num

/-- Korak za korakom: √180 = √(2² · 3² · 5) = 2 · 3 · √5 = 6√5; preizkus 6² · 5 = 36 · 5 = 180.
trditev: MAT-OS-8/kvadratni-koren#koren180
besedilo: »Rezultat: $\sqrt{180} = 6\sqrt{5}$. 6. Preveri: $6^2 \cdot 5 = 36 \cdot 5 = 180$.« -/
theorem koren180 : Real.sqrt 180 = 6 * Real.sqrt 5 ∧ (6 : ℝ) ^ 2 * 5 = 36 * 5 ∧ (36 : ℝ) * 5 = 180 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc Real.sqrt 180 = Real.sqrt ((2 * 3) ^ 2 * 5) := by norm_num
    _ = Real.sqrt ((2 * 3) ^ 2) * Real.sqrt 5 := koren_produkta _ 5 (by norm_num) (by norm_num)
    _ = 2 * 3 * Real.sqrt 5 := by rw [Real.sqrt_sq (by norm_num)]
    _ = 6 * Real.sqrt 5 := by norm_num

/-- Korak za korakom: pod korenom ostane 5, ki nima popolnega kvadrata, večjega od 1, za faktor.
trditev: MAT-OS-8/kvadratni-koren#koren180-dokoncano
besedilo: »Faktor $5$ nima para. 4. Zmnoži, kar je prišlo ven: $2 \cdot 3 = 6$. Pod korenom ostane $5$.« -/
theorem koren180_dokoncano (k : ℕ) (hk : 1 < k ^ 2) : ¬ k ^ 2 ∣ 5 := by
  intro h
  have := Nat.le_of_dvd (by norm_num) h
  have : k ≤ 2 := by nlinarith
  interval_cases k <;> omega

/-- Predpostavka `koren180_dokoncano` se da izpolniti (k = 2). -/
example := koren180_dokoncano 2 (by norm_num)

/-- Korak za korakom, korak 4: 180 = (2·3)² · 5, izpod korena pride 2 · 3 = 6, ostane 5.
trditev: MAT-OS-8/kvadratni-koren#korak4-180
besedilo: »Zmnoži, kar je prišlo ven: $2 \cdot 3 = 6$. Pod korenom ostane $5$.« -/
theorem korak4_180 : (2 : ℕ) * 3 = 6 ∧ 180 = (2 * 3) ^ 2 * 5 ∧
    Real.sqrt ((2 * 3) ^ 2 * 5) = 2 * 3 * Real.sqrt 5 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [koren_produkta _ _ (by norm_num) (by norm_num), koren_kvadrata _ (by norm_num)]

/-- Korak za korakom, korak 5: √180 = 6√5, pod korenom ostane 5 brez kvadratnega faktorja, večjega od 1.
trditev: MAT-OS-8/kvadratni-koren#korak5-180
besedilo: »Rezultat: $\sqrt{180} = 6\sqrt{5}$.« -/
theorem korak5_180 : Real.sqrt 180 = 6 * Real.sqrt 5 ∧ ¬ ∃ k : ℕ, 1 < k ^ 2 ∧ k ^ 2 ∣ 5 :=
  ⟨koren180.1, fun ⟨k, h, h'⟩ => koren180_dokoncano k h h'⟩

/-- Korak za korakom, korak 6: (6√5)² = 6² · 5 = 36 · 5 = 180.
trditev: MAT-OS-8/kvadratni-koren#korak6-180
besedilo: »Preveri: $6^2 \cdot 5 = 36 \cdot 5 = 180$. ✓« -/
theorem korak6_180 : (6 * Real.sqrt 5) ^ 2 = 6 ^ 2 * 5 ∧ (6 : ℝ) ^ 2 * 5 = 36 * 5 ∧ (36 : ℝ) * 5 = 180 :=
  ⟨by rw [mul_pow, Real.sq_sqrt (by norm_num)], by norm_num, by norm_num⟩

/-- Bolj natančno: pravilo za a, b ≥ 0 sledi iz definicije: x = √a in y = √b sta natanko nenegativni števili z x² = a in
y² = b.
trditev: MAT-OS-8/kvadratni-koren#definicija-pravilo
besedilo: »Pravilo $\sqrt{a \cdot b} = \sqrt{a} \cdot \sqrt{b}$ za $a, b \ge 0$ izhaja iz definicije korena. Označimo $x = \sqrt{a}$ in $y = \sqrt{b}$, torej $x^2 = a$ in $y^2 = b$. Potem je« -/
theorem definicija_pravilo (a b x y : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (x = Real.sqrt a ↔ x ^ 2 = a) ∧ (y = Real.sqrt b ↔ y ^ 2 = b) ∧
      (x ^ 2 = a → y ^ 2 = b → Real.sqrt (a * b) = x * y) := by
  refine ⟨by rw [eq_comm]; exact koren_def a x ha hx, by rw [eq_comm]; exact koren_def b y hb hy, fun h1 h2 => ?_⟩
  exact kor _ _ (mul_nonneg hx hy) (by rw [mul_pow, h1, h2])
/-- Predpostavke trditve `definicija_pravilo` se dajo izpolniti (a = 25, b = 4). -/
example := (definicija_pravilo 25 4 5 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 (by norm_num) (by norm_num)

/-- Bolj natančno: iz x² = a in y² = b sledi (x · y)² = x² · y² = a · b.
trditev: MAT-OS-8/kvadratni-koren#kvadrat-produkta
besedilo: »$$(x \cdot y)^2 = x^2 \cdot y^2 = a \cdot b.$$« -/
theorem kvadrat_produkta (a b x y : ℝ) (hx : x ^ 2 = a) (hy : y ^ 2 = b) :
    (x * y) ^ 2 = x ^ 2 * y ^ 2 ∧ x ^ 2 * y ^ 2 = a * b := ⟨mul_pow x y 2, by rw [hx, hy]⟩
/-- Predpostavki trditve `kvadrat_produkta` se dasta izpolniti (x = 5, y = 2). -/
example := kvadrat_produkta 25 4 5 2 (by norm_num) (by norm_num)

/-- Bolj natančno, sklep: x · y ≥ 0 in (x · y)² = a · b, zato je po definiciji x · y = √(a · b).
trditev: MAT-OS-8/kvadratni-koren#sklep-produkt
besedilo: »Število $x \cdot y$ je nenegativno in njegov kvadrat je $a \cdot b$, zato je po definiciji $x \cdot y = \sqrt{a \cdot b}$.« -/
theorem sklep_produkt (a b x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (h1 : x ^ 2 = a) (h2 : y ^ 2 = b) :
    0 ≤ x * y ∧ (x * y) ^ 2 = a * b ∧ x * y = Real.sqrt (a * b) := by
  have h : (x * y) ^ 2 = a * b := by rw [mul_pow, h1, h2]
  exact ⟨mul_nonneg hx hy, h, (kor _ _ (mul_nonneg hx hy) h).symm⟩
/-- Predpostavke trditve `sklep_produkt` se dajo izpolniti (x = 5, y = 2). -/
example := sklep_produkt 25 4 5 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: 121 = 11 · 11, 169 = 13 · 13, 196 = 14 · 14 so popolni kvadrati, 128 pa ne
(11² = 121 < 128 < 144 = 12²).
trditev: MAT-OS-8/kvadratni-koren#kviz1
besedilo: »$11^2 = 121$ in $12^2 = 144$, zato $128$ leži med zaporednima kvadratoma in ni popoln kvadrat.« -/
theorem kviz1 :
    (121 : ℕ) = 11 * 11 ∧ (169 : ℕ) = 13 * 13 ∧ (196 : ℕ) = 14 * 14 ∧ 11 ^ 2 < 128 ∧ 128 < 12 ^ 2 ∧
      ¬ ∃ n : ℕ, n * n = 128 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rintro ⟨n, hn⟩
  have : n ≤ 12 := by nlinarith
  interval_cases n <;> omega

/-- Preveri se 1: 121 = 11 · 11, torej je 121 popolni kvadrat (in to liho število).
trditev: MAT-OS-8/kvadratni-koren#kviz1-121
besedilo: »$121 = 11 \cdot 11$, torej je popoln kvadrat« -/
theorem kviz1_121 : (121 : ℕ) = 11 * 11 ∧ IsSquare 121 ∧ Odd 121 := ⟨by norm_num, ⟨11, by norm_num⟩, by decide⟩

/-- Preveri se 1: 169 = 13 · 13, kvadrat iz tabele do 15² (13 ≤ 15).
trditev: MAT-OS-8/kvadratni-koren#kviz1-169
besedilo: »$169 = 13 \cdot 13$. Popolne kvadrate do $15^2$ najdeš v tabeli v razlagi.« -/
theorem kviz1_169 : (169 : ℕ) = 13 * 13 ∧ 169 ∈ (List.range 15).map (fun k => (k + 1) ^ 2) := by
  rw [tabela_kvadratov]; decide

/-- Preveri se 1: 196 = 14 · 14, torej je 196 popolni kvadrat.
trditev: MAT-OS-8/kvadratni-koren#kviz1-196
besedilo: »$196 = 14 \cdot 14$, torej je popoln kvadrat.« -/
theorem kviz1_196 : (196 : ℕ) = 14 * 14 ∧ IsSquare 196 := ⟨by norm_num, ⟨14, by norm_num⟩⟩

/-- Preveri se 1 (hiter znak): kvadrat naravnega števila se nikoli ne konča na 8.
trditev: MAT-OS-8/kvadratni-koren#kvadrat-ni-8
besedilo: »Hiter znak: popolni kvadrat se nikoli ne konča na $8$.« -/
theorem kvadrat_ni_8 (n : ℕ) : n ^ 2 % 10 ≠ 8 := by
  rw [Nat.pow_mod]
  have : n % 10 < 10 := Nat.mod_lt n (by norm_num)
  interval_cases n % 10 <;> norm_num

/-- Preveri se 2, napačni odgovori: 0,49 : 2 = 0,245 in 7² = 49, ne 0,49.
trditev: MAT-OS-8/kvadratni-koren#kviz2
besedilo: »$7^2 = 49$, ne $0{,}49$« -/
theorem kviz2 : (49 : ℝ) / 100 / 2 = 245 / 1000 ∧ (7 : ℝ) ^ 2 ≠ 49 / 100 := by norm_num

/-- Preveri se 2, razlaga odgovora 0,07: 0,07² = 0,0049 ≠ 0,49; korenjenec 0,49 ima dve decimalki, zato ima koren, ki se izide,
eno.
trditev: MAT-OS-8/kvadratni-koren#kviz2-decimalke
besedilo: »$0{,}07^2 = 0{,}0049$. Koren, ki se izide, ima pol toliko decimalk kot korenjenec, torej eno.« -/
theorem kviz2_decimalke : (0.07 : ℝ) ^ 2 = 0.0049 ∧ (0.0049 : ℝ) ≠ 0.49 ∧ ∀ k : ℕ, Decimalk (Real.sqrt 0.49) k ↔ k = 1 := by
  have h1 : Decimalk (Real.sqrt 0.49) 1 := ⟨7, by norm_num, by rw [pol_decimalk.1]; norm_num⟩
  exact ⟨by norm_num, by norm_num, fun k => ⟨fun h => decimalk_enolicno _ _ _ h h1, fun h => h ▸ h1⟩⟩

/-- Preveri se 2, razlaga odgovora 0,245: 0,49 : 2 = 0,245, a 0,245² ≠ 0,49, zato korenjenje ni deljenje z 2.
trditev: MAT-OS-8/kvadratni-koren#kviz2-polovica
besedilo: »To je $0{,}49 : 2$. Korenjenje ni deljenje z $2$.« -/
theorem kviz2_polovica : (0.49 : ℝ) / 2 = 0.245 ∧ (0.245 : ℝ) ^ 2 ≠ 0.49 ∧ Real.sqrt 0.49 ≠ 0.49 / 2 := by
  rw [pol_decimalk.1]; norm_num

/-- Preveri se 2: 0,7 · 0,7 = 0,49, zato √0,49 = 0,7.
trditev: MAT-OS-8/kvadratni-koren#kviz2-resitev
besedilo: »$0{,}7 \cdot 0{,}7 = 0{,}49$, zato je $\sqrt{0{,}49} = 0{,}7$.« -/
theorem kviz2_resitev : (0.7 : ℝ) * 0.7 = 0.49 ∧ Real.sqrt 0.49 = 0.7 := ⟨by norm_num, pol_decimalk.1⟩

/-- Preveri se 3: √25 = 5, √100 = 10, √4 = 2 (stranica se poveča 2-krat); razlika ploščin je 100 − 25 = 75,
stranica pa zraste s 5 na 10; 4² = 16.
trditev: MAT-OS-8/kvadratni-koren#kviz3
besedilo: »$\sqrt{25} = 5$ in $\sqrt{100} = 10$. Stranica se poveča $\sqrt{4} = 2$-krat.« -/
theorem kviz3 :
    Real.sqrt 25 = 5 ∧ Real.sqrt 100 = 10 ∧ Real.sqrt 4 = 2 ∧ (10 : ℝ) = 2 * 5 ∧ (100 : ℝ) - 25 = 75 ∧
      (4 : ℝ) ^ 2 = 16 :=
  ⟨(Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num),
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num),
    (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).mpr (by norm_num), by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 3, razlaga odgovora 16: 16 = 4² je kvadrat faktorja 4, pravilni faktor stranice pa je √4 = 2.
trditev: MAT-OS-8/kvadratni-koren#kviz3-sestnajst
besedilo: »$16 = 4^2$: faktor si kvadriral, namesto da bi ga korenil.« -/
theorem kviz3_sestnajst : (16 : ℝ) = 4 ^ 2 ∧ Real.sqrt 4 = 2 ∧ Real.sqrt 100 = 2 * Real.sqrt 25 ∧
    Real.sqrt 100 ≠ 16 * Real.sqrt 25 := by
  rw [kviz3.1, kviz3.2.1]; exact ⟨by norm_num, kviz3.2.2.1, by norm_num, by norm_num⟩

/-- Preveri se 4, korak (2): √36 = 6 in √64 = 8.
trditev: MAT-OS-8/kvadratni-koren#kviz4-korena
besedilo: »$\sqrt{36} = 6$ in $\sqrt{64} = 8$ sta pravilna korena.« -/
theorem kviz4_korena : Real.sqrt 36 = 6 ∧ Real.sqrt 64 = 8 := ⟨koren36.1, terasa⟩

/-- Preveri se 4, korak (3): 6 + 8 = 14 drži; napaka je v koraku (1), ker √(36 + 64) ≠ √36 + √64.
trditev: MAT-OS-8/kvadratni-koren#kviz4-sestevek
besedilo: »$6 + 8 = 14$ je pravilen seštevek. Napaka je prej.« -/
theorem kviz4_sestevek : (6 : ℝ) + 8 = 14 ∧ Real.sqrt (36 + 64) ≠ Real.sqrt 36 + Real.sqrt 64 :=
  ⟨by norm_num, koren_36_64.2.2.2⟩

/-- Preveri se 4: 14² = 196 ≠ 100 = 36 + 64, zato √(36 + 64) ni 14.
trditev: MAT-OS-8/kvadratni-koren#kviz4-preizkus
besedilo: »Preizkus s kvadriranjem: $14^2 = 196$, ne $100$. Rezultat ne more biti pravilen.« -/
theorem kviz4_preizkus : (14 : ℝ) ^ 2 = 196 ∧ (36 : ℝ) + 64 = 100 ∧ (196 : ℝ) ≠ 100 ∧ Real.sqrt (36 + 64) ≠ 14 :=
  ⟨by norm_num, by norm_num, by norm_num, by rw [koren_36_64.1]; norm_num⟩

/-- Preveri se 4, razlaga: √(a + b) = √a + √b velja (za a, b ≥ 0) le, če je a = 0 ali b = 0; √100 = 10. Za produkt pravilo velja.
trditev: MAT-OS-8/kvadratni-koren#kviz4-razlaga
besedilo: »Korena vsote ne smeš razbiti na vsoto korenov. Najprej seštej: $\sqrt{100} = 10$. Razbijanje velja le za produkt.« -/
theorem kviz4_razlaga : (∀ a b : ℝ, 0 ≤ a → 0 ≤ b → (Real.sqrt (a + b) = Real.sqrt a + Real.sqrt b ↔ a = 0 ∨ b = 0)) ∧
    Real.sqrt 100 = 10 ∧ ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.sqrt (a * b) = Real.sqrt a * Real.sqrt b := by
  refine ⟨fun a b ha hb => ⟨fun h => ?_, ?_⟩, kviz3.2.1, koren_produkta⟩
  · have h1 := congrArg (· ^ 2) h
    simp only [add_sq, Real.sq_sqrt ha, Real.sq_sqrt hb, Real.sq_sqrt (add_nonneg ha hb)] at h1
    have h2 : Real.sqrt a * Real.sqrt b = 0 := by linarith
    rcases mul_eq_zero.1 h2 with h3 | h3
    · exact Or.inl ((Real.sqrt_eq_zero ha).1 h3)
    · exact Or.inr ((Real.sqrt_eq_zero hb).1 h3)
  · rintro (rfl | rfl) <;> simp
/-- Predpostavke trditve `kviz4_razlaga` se dajo izpolniti (a = 36, b = 64). -/
example : (Real.sqrt (36 + 64) = Real.sqrt 36 + Real.sqrt 64 ↔ (36 : ℝ) = 0 ∨ (64 : ℝ) = 0) ∧
    Real.sqrt (36 * 64) = Real.sqrt 36 * Real.sqrt 64 :=
  ⟨kviz4_razlaga.1 36 64 (by norm_num) (by norm_num), kviz4_razlaga.2.2 36 64 (by norm_num) (by norm_num)⟩

/-- Preveri se 5 (parcela 90 m²): 9² = 81 < 90 < 100 = 10², zato 9 < √90 < 10 (ne 8–9, ne 22–23, ne 45–46;
90 : 4 = 22,5, 90 : 2 = 45); »približno 9,5«: 9,45² = 89,3025 < 90 < 90,25 = 9,5², zato 9,45 < √90 < 9,5.
trditev: MAT-OS-8/kvadratni-koren#kviz5
besedilo: »$9^2 = 81 < 90 < 100 = 10^2$, zato je stranica med $9\,\text{m}$ in $10\,\text{m}$ (približno $9{,}5\,\text{m}$).« -/
theorem kviz5 :
    (9 : ℝ) ^ 2 = 81 ∧ (10 : ℝ) ^ 2 = 100 ∧ (9 : ℝ) < Real.sqrt 90 ∧ Real.sqrt 90 < 10 ∧
      (90 : ℝ) / 4 = 225 / 10 ∧ (90 : ℝ) / 2 = 45 ∧
      (945 : ℝ) / 100 < Real.sqrt 90 ∧ Real.sqrt 90 < 95 / 10 :=
  ⟨by norm_num, by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num), by norm_num, by norm_num,
    (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Preveri se 5: 9² = 81 < 90, zato je stranica a > 0 z a² = 90 daljša od 9.
trditev: MAT-OS-8/kvadratni-koren#kviz5-devet
besedilo: »$9^2 = 81$ je še manj kot $90$, zato je stranica daljša od $9\,\text{m}$.« -/
theorem kviz5_devet (a : ℝ) (ha : 0 < a) (h : a ^ 2 = 90) : (9 : ℝ) ^ 2 = 81 ∧ (81 : ℝ) < 90 ∧ 9 < a :=
  ⟨by norm_num, by norm_num, by rw [← kor 90 a ha.le h]; exact kviz5.2.2.1⟩
/-- Predpostavki trditve `kviz5_devet` se dasta izpolniti (a = √90). -/
example := kviz5_devet (Real.sqrt 90) (by positivity) (Real.sq_sqrt (by norm_num))

/-- Preveri se 5: 90 : 4 = 22,5 bi bila stranica kvadrata z obsegom 90 (4a = 90), ne s ploščino 90.
trditev: MAT-OS-8/kvadratni-koren#kviz5-cetrtina
besedilo: »$90 : 4 = 22{,}5$: ploščino si delil s $4$, kot da bi iz obsega računal stranico. Tu potrebuješ koren.« -/
theorem kviz5_cetrtina : (90 : ℝ) / 4 = 22.5 ∧ (∀ a : ℝ, 4 * a = 90 ↔ a = 22.5) ∧ (22.5 : ℝ) ^ 2 ≠ 90 ∧ Real.sqrt 90 ≠ 22.5 := by
  refine ⟨by norm_num, fun a => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, ?_⟩
  have := kviz5.2.2.2.1
  intro h; linarith

/-- Preveri se 5: 90 : 2 = 45, a 45² ≠ 90, zato to ni koren.
trditev: MAT-OS-8/kvadratni-koren#kviz5-polovica
besedilo: »$90 : 2 = 45$: koren si zamenjal z deljenjem z $2$.« -/
theorem kviz5_polovica : (90 : ℝ) / 2 = 45 ∧ (45 : ℝ) ^ 2 ≠ 90 ∧ Real.sqrt 90 ≠ 45 := by
  have := kviz5.2.2.2.1
  exact ⟨by norm_num, by norm_num, fun h => by linarith⟩

end Evklid.Lekcije.MAT_OS_8.KvadratniKoren
